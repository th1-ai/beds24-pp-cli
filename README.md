# Beds24 CLI

For more information see [wiki.beds24.com/index.php/API_V2.0](https://wiki.beds24.com/index.php/API_V2.0)

Created by [@PiersThackray](https://github.com/PiersThackray) (DigiGrowthAgency).

## Install

The recommended path installs both the `beds24-pp-cli` binary and the `pp-beds24` agent skill (Claude Code, Codex, Cursor, Gemini CLI, GitHub Copilot, and other agents supported by the upstream [`skills`](https://github.com/vercel-labs/skills) CLI) in one shot:

```bash
npx -y @mvanhorn/printing-press-library install beds24
```

For CLI only (no skill):

```bash
npx -y @mvanhorn/printing-press-library install beds24 --cli-only
```

For skill only — installs the skill into the same agents as the default command above, but skips the CLI binary (use this to update or reinstall just the skill):

```bash
npx -y @mvanhorn/printing-press-library install beds24 --skill-only
```

To constrain the skill install to one or more specific agents (repeatable — agent names match the [`skills`](https://github.com/vercel-labs/skills) CLI):

```bash
npx -y @mvanhorn/printing-press-library install beds24 --agent claude-code
npx -y @mvanhorn/printing-press-library install beds24 --agent claude-code --agent codex
```

### Without Node

The generated install path is category-agnostic until this CLI is published. If `npx` is not available before publish, install Node or use the category-specific Go fallback from the public-library entry after publish.

### Pre-built binary

Download a pre-built binary for your platform from the [latest release](https://github.com/mvanhorn/printing-press-library/releases/tag/beds24-current). On macOS, clear the Gatekeeper quarantine: `xattr -d com.apple.quarantine <binary>`. On Unix, mark it executable: `chmod +x <binary>`.

<!-- pp-hermes-install-anchor -->
## Install for Hermes

Install the CLI binary first. The installer writes binaries to a per-user managed bin directory by default: `$HOME/.local/bin` on macOS/Linux and `%LOCALAPPDATA%\Programs\PrintingPress\bin` on Windows.

```bash
npx -y @mvanhorn/printing-press-library install beds24 --cli-only
```

Then install the focused Hermes skill.

From the Hermes CLI:

```bash
hermes skills install mvanhorn/printing-press-library/cli-skills/pp-beds24 --force
```

Inside a Hermes chat session:

```bash
/skills install mvanhorn/printing-press-library/cli-skills/pp-beds24 --force
```

Restart the Hermes session or gateway if the newly installed skill is not visible immediately.

## Install for OpenClaw
Install both the CLI binary and the focused OpenClaw skill. The installer defaults binaries to a per-user bin directory (`$HOME/.local/bin` on macOS/Linux, `%LOCALAPPDATA%\Programs\PrintingPress\bin` on Windows):

```bash
npx -y @mvanhorn/printing-press-library install beds24 --agent openclaw
```

Restart the OpenClaw session or gateway if the newly installed skill is not visible immediately.

## Use with Claude Desktop

This CLI ships an [MCPB](https://github.com/modelcontextprotocol/mcpb) bundle — Claude Desktop's standard format for one-click MCP extension installs (no JSON config required).

To install:

1. Download the `.mcpb` for your platform from the [latest release](https://github.com/mvanhorn/printing-press-library/releases/tag/beds24-current).
2. Double-click the `.mcpb` file. Claude Desktop opens and walks you through the install.
3. Fill in `API_ORGANIZATION` when Claude Desktop prompts you.

Requires Claude Desktop 1.0.0 or later. Pre-built bundles ship for macOS Apple Silicon (`darwin-arm64`) and Windows (`amd64`, `arm64`); for other platforms, use the manual config below.

<details>
<summary>Manual JSON config (advanced)</summary>

If you can't use the MCPB bundle (older Claude Desktop, unsupported platform), install the MCP binary and configure it manually.


Install the MCP binary from this CLI's published public-library entry or pre-built release.

Add to your Claude Desktop config (`~/Library/Application Support/Claude/claude_desktop_config.json`):

```json
{
  "mcpServers": {
    "beds24": {
      "command": "beds24-pp-mcp",
      "env": {
        "API_ORGANIZATION": "<your-key>"
      }
    }
  }
}
```

</details>

## Quick Start

### 1. Install

See [Install](#install) above.

### 2. Set Up Credentials

Get your API key from your API provider's developer portal. The key typically looks like a long alphanumeric string.

```bash
export API_ORGANIZATION="<paste-your-key>"
```

You can also persist this in your config file at `~/.config/api-pp-cli/config.toml`.

### 3. Verify Setup

```bash
beds24-pp-cli doctor
```

This checks your configuration and credentials.

### 4. Try Your First Command

```bash
beds24-pp-cli accounts list
```

## Usage

Run `beds24-pp-cli --help` for the full command reference and flag list.

## Commands

### accounts

Manage accounts

- **`beds24-pp-cli accounts create`** - Alpha - Create or modify accounts
- **`beds24-pp-cli accounts list`** - Alpha - Get accounts

### authentication

Manage authentication

- **`beds24-pp-cli authentication delete`** - Delete a refresh token
- **`beds24-pp-cli authentication list`** - Get information about a token and diagnostics
- **`beds24-pp-cli authentication list-setup`** - Note: Refresh tokens do not expire so long as they have been used within the past 30 days

Codes can be generated here [https://beds24.com/control3.php?pagetype=apiv2](https://beds24.com/control3.php?pagetype=apiv2)

Possible scopes are:
bookings
bookings-personal
bookings-financial
inventory
properties
accounts
channels
- **`beds24-pp-cli authentication list-token`** - Note: Refresh tokens do not expire so long as they have been used within the past 30 days

### bookings

Manage bookings

- **`beds24-pp-cli bookings create`** - To add a new info item to a booking, include it without an info item id
To modify an info item, include the info item id with the code and/or text fields
To delete an info item, include only the info item id
- **`beds24-pp-cli bookings create-messages`** - Send messages or mark them as read
- **`beds24-pp-cli bookings delete`** - Delete bookings by id
- **`beds24-pp-cli bookings list`** - By default only upcoming bookings will be returned
- **`beds24-pp-cli bookings list-invoices`** - Alpha - Get invoices
- **`beds24-pp-cli bookings list-messages`** - Get messages
- **`beds24-pp-cli bookings update`** - Make changes in all messages in a selection.

### channels

Manage channels

- **`beds24-pp-cli channels create`** - Alpha - Perform actions at Airbnb
- **`beds24-pp-cli channels create-booking`** - Alpha - Perform actions at Booking.com
- **`beds24-pp-cli channels create-settings`** - Alpha - Set channel settings
- **`beds24-pp-cli channels create-stripe`** - Alpha - Perform actions at Stripe
- **`beds24-pp-cli channels list`** - Alpha - Get channel settings
- **`beds24-pp-cli channels list-airbnb`** - Note: the response will include additional data from Airbnb's API that is not specified in the example.
- **`beds24-pp-cli channels list-airbnb-2`** - Maxiumum of 100 reviews will be returned at once
- **`beds24-pp-cli channels list-airbnb-3`** - Beta - Get all Airbnb user ids connected to an account
- **`beds24-pp-cli channels list-booking`** - Maxiumum of 100 reviews will be returned at once
- **`beds24-pp-cli channels list-stripe`** - Note: the response will include additional data from Stripe's API that is not specified in the example.
- **`beds24-pp-cli channels list-stripe-2`** - Note: the response will include additional data from Stripe's API that is not specified in the example.

### inventory

Manage inventory

- **`beds24-pp-cli inventory create`** - For fixed prices only, daily prices can be set in /inventory/rooms/calendar

To create a new fixed price, do not include the id field.

Note that there is a maximum of 100 fixed prices per room.
- **`beds24-pp-cli inventory create-rooms`** - Values that are set in other places, such as per room, are not modified here - only values that you can see in the calendar.
- **`beds24-pp-cli inventory list`** - Note: fixed price linking is not yet supported
- **`beds24-pp-cli inventory list-rooms`** - Get the availability status of dates
- **`beds24-pp-cli inventory list-rooms-2`** - Values that are set in other places, such as per room, are not returned here - only values that you can see in the calendar (there is an exception with minStay and maxStay, if these are not set in the calendar then the minimum/maximum restrictions from the room will be returned). By default no data will be returned. You should include at least one includeX parameter.
- **`beds24-pp-cli inventory list-rooms-3`** - Get offer based on specified criteria
- **`beds24-pp-cli inventory list-rooms-4`** - Beta - Get information about which dates units have bookings

### organizations

Manage organizations

- **`beds24-pp-cli organizations`** - Coming soon

### properties

Manage properties

- **`beds24-pp-cli properties create`** - Beta - Create or modify properties
- **`beds24-pp-cli properties delete`** - Coming soon - Delete properties by id
- **`beds24-pp-cli properties delete-rooms`** - Coming soon - Delete rooms by id
- **`beds24-pp-cli properties list`** - Beta - Get properties matching specified criteria
- **`beds24-pp-cli properties list-rooms`** - Coming soon - Get rooms matching specified criteria

### webhooks-bookings

Manage webhooks bookings

- **`beds24-pp-cli webhooks-bookings`** - Configure under Settings -> Properties -> Access -> Booking Webhook


## Output Formats

```bash
# Human-readable table (default in terminal, JSON when piped)
beds24-pp-cli accounts list

# JSON for scripting and agents
beds24-pp-cli accounts list --json

# Filter to specific fields
beds24-pp-cli accounts list --json --select id,name,status

# Dry run — show the request without sending
beds24-pp-cli accounts list --dry-run

# Agent mode — JSON + compact + no prompts in one flag
beds24-pp-cli accounts list --agent
```

## Agent Usage

This CLI is designed for AI agent consumption:

- **Non-interactive** - never prompts, every input is a flag
- **Pipeable** - `--json` output to stdout, errors to stderr
- **Filterable** - `--select id,name` returns only fields you need
- **Previewable** - `--dry-run` shows the request without sending
- **Explicit retries** - add `--idempotent` to create retries and `--ignore-missing` to delete retries when a no-op success is acceptable
- **Confirmable** - `--yes` for explicit confirmation of destructive actions
- **Piped input** - write commands can accept structured input when their help lists `--stdin`
- **Offline-friendly** - sync/search commands can use the local SQLite store when available
- **Agent-safe by default** - no colors or formatting unless `--human-friendly` is set

Exit codes: `0` success, `2` usage error, `3` not found, `4` auth error, `5` API error, `7` rate limited, `10` config error.

## Health Check

```bash
beds24-pp-cli doctor
```

Verifies configuration, credentials, and connectivity to the API.

## Configuration

Config file: `~/.config/api-pp-cli/config.toml`

Static request headers can be configured under `headers`; per-command header overrides take precedence.

Environment variables:

| Name | Kind | Required | Description |
| --- | --- | --- | --- |
| `API_ORGANIZATION` | per_call | Yes | Set to your API credential. |

### agentcookie (optional)

If you use agentcookie to sync secrets across machines, this CLI auto-adopts agentcookie-managed credentials with no extra setup. When the daemon writes to this CLI's config, `beds24-pp-cli doctor` reports `agentcookie: detected` and `auth-status` labels the source as `agentcookie`. Skip this section if you don't use agentcookie - the CLI works the same as any other.

## Troubleshooting
**Authentication errors (exit code 4)**
- Run `beds24-pp-cli doctor` to check credentials
- Verify the environment variable is set: `echo $API_ORGANIZATION`
**Not found errors (exit code 3)**
- Check the resource ID is correct
- Run the `list` command to see available items

---

Generated by [CLI Printing Press](https://github.com/mvanhorn/cli-printing-press)
