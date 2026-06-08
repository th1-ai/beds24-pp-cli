.PHONY: build test lint install clean

build:
	go build -o bin/beds24-pp-cli ./cmd/beds24-pp-cli

test:
	go test ./...

lint:
	golangci-lint run

install:
	go install ./cmd/beds24-pp-cli

clean:
	rm -rf bin/

build-mcp:
	go build -o bin/beds24-pp-mcp ./cmd/beds24-pp-mcp

install-mcp:
	go install ./cmd/beds24-pp-mcp

build-all: build build-mcp
