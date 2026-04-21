# telegram-file-mcp

Minimal local MCP server for sending Telegram messages and documents through the Telegram Bot API.

## What it does

This bridge exposes two MCP tools:

- `send_message`
- `send_document`

It was created as a fallback for cases where the normal OpenClaw `MEDIA:` attachment path does not successfully upload files to Telegram.

## Files

- `server.mjs` — MCP server implementation
- `package.json` — dependencies and start script

## Setup

Install dependencies:

```bash
cd telegram-file-mcp
npm install
```

Set your bot token in the environment when running it:

```bash
TELEGRAM_BOT_TOKEN='YOUR_BOT_TOKEN' node server.mjs
```

## Using it with mcporter

Example: send a local file as a Telegram document

```bash
TELEGRAM_BOT_TOKEN='YOUR_BOT_TOKEN' mcporter call --stdio 'node /path/to/telegram-file-mcp/server.mjs' send_document chat_id=5668846829 file_path=/absolute/path/to/file caption='optional caption'
```

Example: send a text message

```bash
TELEGRAM_BOT_TOKEN='YOUR_BOT_TOKEN' mcporter call --stdio 'node /path/to/telegram-file-mcp/server.mjs' send_message chat_id=5668846829 text='hello'
```

## Backup notes

This project backup should contain:

- `server.mjs`
- `package.json`
- `README.md`

It should **not** contain your bot token. Keep the token separate and inject it through environment variables.
