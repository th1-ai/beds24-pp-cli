---
name: pp-beds24
description: "Printing Press CLI for Beds24. For more information see [wiki.beds24.com/index.php/API_V2.0](https://wiki.beds24.com/index.php/API_V2.0)"
author: "DigiGrowthAgency"
license: "Apache-2.0"
argument-hint: "<command> [args] | install cli|mcp"
allowed-tools: "Read Bash"
metadata:
  openclaw:
    requires:
      bins:
        - beds24-pp-cli
---

# Beds24 — Printing Press CLI

## Prerequisites: Install the CLI

This skill drives the `beds24-pp-cli` binary. **You must verify the CLI is installed before invoking any command from this skill.** If it is missing, install it first:

1. Install via the Printing Press installer. It defaults binaries to `$HOME/.local/bin` on macOS/Linux and `%LOCALAPPDATA%\Programs\PrintingPress\bin` on Windows:
   ```bash
   npx -y @mvanhorn/printing-press-library install beds24 --cli-only
   ```
2. Verify: `beds24-pp-cli --version`
3. Ensure the reported install directory is on `$PATH` for the agent/runtime that will invoke this skill.

If the `npx` install fails before this CLI has a public-library category, install Node or use the category-specific Go fallback after publish.

If `--version` reports "command not found" after install, the runtime cannot see the binary directory on `$PATH`. Do not proceed with skill commands until verification succeeds.

For more information see [wiki.beds24.com/index.php/API_V2.0](https://wiki.beds24.com/index.php/API_V2.0)

## Command Reference

**accounts** — Manage accounts

- `beds24-pp-cli accounts create` — Alpha - Create or modify accounts
- `beds24-pp-cli accounts list` — Alpha - Get accounts

**authentication** — Manage authentication

- `beds24-pp-cli authentication delete` — Delete a refresh token
- `beds24-pp-cli authentication list` — Get information about a token and diagnostics
- `beds24-pp-cli authentication list-setup` — Note
- `beds24-pp-cli authentication list-token` — Note: Refresh tokens do not expire so long as they have been used within the past 30 days

**bookings** — Manage bookings

- `beds24-pp-cli bookings create` — To add a new info item to a booking, include it without an info item id To modify an info item
- `beds24-pp-cli bookings create-messages` — Send messages or mark them as read
- `beds24-pp-cli bookings delete` — Delete bookings by id
- `beds24-pp-cli bookings list` — By default only upcoming bookings will be returned
- `beds24-pp-cli bookings list-invoices` — Alpha - Get invoices
- `beds24-pp-cli bookings list-messages` — Get messages
- `beds24-pp-cli bookings update` — Make changes in all messages in a selection.

**channels** — Manage channels

- `beds24-pp-cli channels create` — Alpha - Perform actions at Airbnb
- `beds24-pp-cli channels create-booking` — Alpha - Perform actions at Booking.com
- `beds24-pp-cli channels create-settings` — Alpha - Set channel settings
- `beds24-pp-cli channels create-stripe` — Alpha - Perform actions at Stripe
- `beds24-pp-cli channels list` — Alpha - Get channel settings
- `beds24-pp-cli channels list-airbnb` — Note: the response will include additional data from Airbnb's API that is not specified in the example.
- `beds24-pp-cli channels list-airbnb-2` — Maxiumum of 100 reviews will be returned at once
- `beds24-pp-cli channels list-airbnb-3` — Beta - Get all Airbnb user ids connected to an account
- `beds24-pp-cli channels list-booking` — Maxiumum of 100 reviews will be returned at once
- `beds24-pp-cli channels list-stripe` — Note: the response will include additional data from Stripe's API that is not specified in the example.
- `beds24-pp-cli channels list-stripe-2` — Note: the response will include additional data from Stripe's API that is not specified in the example.

**inventory** — Manage inventory

- `beds24-pp-cli inventory create` — For fixed prices only, daily prices can be set in /inventory/rooms/calendar To create a new fixed price
- `beds24-pp-cli inventory create-rooms` — Values that are set in other places, such as per room
- `beds24-pp-cli inventory list` — Note: fixed price linking is not yet supported
- `beds24-pp-cli inventory list-rooms` — Get the availability status of dates
- `beds24-pp-cli inventory list-rooms-2` — Values that are set in other places, such as per room
- `beds24-pp-cli inventory list-rooms-3` — Get offer based on specified criteria
- `beds24-pp-cli inventory list-rooms-4` — Beta - Get information about which dates units have bookings

**organizations** — Manage organizations

- `beds24-pp-cli organizations` — Coming soon

**properties** — Manage properties

- `beds24-pp-cli properties create` — Beta - Create or modify properties
- `beds24-pp-cli properties delete` — Coming soon - Delete properties by id
- `beds24-pp-cli properties delete-rooms` — Coming soon - Delete rooms by id
- `beds24-pp-cli properties list` — Beta - Get properties matching specified criteria
- `beds24-pp-cli properties list-rooms` — Coming soon - Get rooms matching specified criteria

**webhooks-bookings** — Manage webhooks bookings

- `beds24-pp-cli webhooks-bookings` — Configure under Settings -> Properties -> Access -> Booking Webhook


### Finding the right command

When you know what you want to do but not which command does it, ask the CLI directly:

```bash
beds24-pp-cli which "<capability in your own words>"
```

`which` resolves a natural-language capability query to the best matching command from this CLI's curated feature index. Exit code `0` means at least one match; exit code `2` means no confident match — fall back to `--help` or use a narrower query.

## Auth Setup
Run `beds24-pp-cli auth setup` to print the URL and steps for getting a key (add `--launch` to open the URL). Then set:

```bash
export API_ORGANIZATION="<your-key>"
```

Or persist it in `~/.config/api-pp-cli/config.toml`.

Run `beds24-pp-cli doctor` to verify setup.

## Agent Mode

Add `--agent` to any command. Expands to: `--json --compact --no-input --no-color --yes`.

- **Pipeable** — JSON on stdout, errors on stderr
- **Filterable** — `--select` keeps a subset of fields. Dotted paths descend into nested structures; arrays traverse element-wise. Critical for keeping context small on verbose APIs:

  ```bash
  beds24-pp-cli accounts list --agent --select id,name,status
  ```
- **Previewable** — `--dry-run` shows the request without sending
- **Offline-friendly** — sync/search commands can use the local SQLite store when available
- **Non-interactive** — never prompts, every input is a flag
- **Explicit retries** — use `--idempotent` only when an already-existing create should count as success, and `--ignore-missing` only when a missing delete target should count as success

### Response envelope

Commands that read from the local store or the API wrap output in a provenance envelope:

```json
{
  "meta": {"source": "live" | "local", "synced_at": "...", "reason": "..."},
  "results": <data>
}
```

Parse `.results` for data and `.meta.source` to know whether it's live or local. A human-readable `N results (live)` summary is printed to stderr only when stdout is a terminal AND no machine-format flag (`--json`, `--csv`, `--compact`, `--quiet`, `--plain`, `--select`) is set — piped/agent consumers and explicit-format runs get pure JSON on stdout.

## Agent Feedback

When you (or the agent) notice something off about this CLI, record it:

```
beds24-pp-cli feedback "the --since flag is inclusive but docs say exclusive"
beds24-pp-cli feedback --stdin < notes.txt
beds24-pp-cli feedback list --json --limit 10
```

Entries are stored locally at `~/.local/share/beds24-pp-cli/feedback.jsonl`. They are never POSTed unless `BEDS24_FEEDBACK_ENDPOINT` is set AND either `--send` is passed or `BEDS24_FEEDBACK_AUTO_SEND=true`. Default behavior is local-only.

Write what *surprised* you, not a bug report. Short, specific, one line: that is the part that compounds.

## Output Delivery

Every command accepts `--deliver <sink>`. The output goes to the named sink in addition to (or instead of) stdout, so agents can route command results without hand-piping. Three sinks are supported:

| Sink | Effect |
|------|--------|
| `stdout` | Default; write to stdout only |
| `file:<path>` | Atomically write output to `<path>` (tmp + rename) |
| `webhook:<url>` | POST the output body to the URL (`application/json` or `application/x-ndjson` when `--compact`) |

Unknown schemes are refused with a structured error naming the supported set. Webhook failures return non-zero and log the URL + HTTP status on stderr.

## Named Profiles

A profile is a saved set of flag values, reused across invocations. Use it when a scheduled agent calls the same command every run with the same configuration - HeyGen's "Beacon" pattern.

```
beds24-pp-cli profile save briefing --json
beds24-pp-cli --profile briefing accounts list
beds24-pp-cli profile list --json
beds24-pp-cli profile show briefing
beds24-pp-cli profile delete briefing --yes
```

Explicit flags always win over profile values; profile values win over defaults. `agent-context` lists all available profiles under `available_profiles` so introspecting agents discover them at runtime.

## Exit Codes

| Code | Meaning |
|------|---------|
| 0 | Success |
| 2 | Usage error (wrong arguments) |
| 3 | Resource not found |
| 4 | Authentication required |
| 5 | API error (upstream issue) |
| 7 | Rate limited (wait and retry) |
| 10 | Config error |

## Argument Parsing

Parse `$ARGUMENTS`:

1. **Empty, `help`, or `--help`** → show `beds24-pp-cli --help` output
2. **Starts with `install`** → ends with `mcp` → MCP installation; otherwise → see Prerequisites above
3. **Anything else** → Direct Use (execute as CLI command with `--agent`)

## MCP Server Installation

Install the MCP binary from this CLI's published public-library entry or pre-built release, then register it:

```bash
claude mcp add beds24-pp-mcp -- beds24-pp-mcp
```

Verify: `claude mcp list`

## Direct Use

1. Check if installed: `which beds24-pp-cli`
   If not found, offer to install (see Prerequisites at the top of this skill).
2. Match the user query to the best command from the Unique Capabilities and Command Reference above.
3. Execute with the `--agent` flag:
   ```bash
   beds24-pp-cli <command> [subcommand] [args] --agent
   ```
4. If ambiguous, drill into subcommand help: `beds24-pp-cli <command> --help`.
