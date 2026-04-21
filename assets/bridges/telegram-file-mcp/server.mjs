import { access, readFile } from 'node:fs/promises';
import { constants as fsConstants } from 'node:fs';
import { basename, resolve } from 'node:path';
import { Server } from '@modelcontextprotocol/sdk/server/index.js';
import { StdioServerTransport } from '@modelcontextprotocol/sdk/server/stdio.js';
import {
  CallToolRequestSchema,
  ListToolsRequestSchema,
} from '@modelcontextprotocol/sdk/types.js';

const token = process.env.TELEGRAM_BOT_TOKEN;
if (!token) {
  console.error('Missing TELEGRAM_BOT_TOKEN');
  process.exit(1);
}

const apiBase = `https://api.telegram.org/bot${token}`;

async function sendMessage({ chat_id, text, parse_mode }) {
  const body = { chat_id, text };
  if (parse_mode) body.parse_mode = parse_mode;
  const res = await fetch(`${apiBase}/sendMessage`, {
    method: 'POST',
    headers: { 'content-type': 'application/json' },
    body: JSON.stringify(body),
  });
  const json = await res.json();
  if (!json.ok) throw new Error(json.description || 'Telegram sendMessage failed');
  return json.result;
}

async function sendDocument({ chat_id, file_path, caption }) {
  const absPath = resolve(file_path);
  await access(absPath, fsConstants.R_OK);

  const form = new FormData();
  form.set('chat_id', String(chat_id));
  if (caption) form.set('caption', caption);
  const bytes = await readFile(absPath);
  form.set('document', new Blob([bytes]), basename(absPath));

  const res = await fetch(`${apiBase}/sendDocument`, {
    method: 'POST',
    body: form,
  });
  const json = await res.json();
  if (!json.ok) throw new Error(json.description || 'Telegram sendDocument failed');
  return json.result;
}

const server = new Server(
  { name: 'telegram-file-mcp', version: '0.1.0' },
  { capabilities: { tools: {} } }
);

server.setRequestHandler(ListToolsRequestSchema, async () => ({
  tools: [
    {
      name: 'send_message',
      description: 'Send a Telegram text message via Bot API',
      inputSchema: {
        type: 'object',
        properties: {
          chat_id: { anyOf: [{ type: 'string' }, { type: 'number' }] },
          text: { type: 'string' },
          parse_mode: { type: 'string' },
        },
        required: ['chat_id', 'text'],
      },
    },
    {
      name: 'send_document',
      description: 'Send a local file as a Telegram document via Bot API',
      inputSchema: {
        type: 'object',
        properties: {
          chat_id: { anyOf: [{ type: 'string' }, { type: 'number' }] },
          file_path: { type: 'string' },
          caption: { type: 'string' },
        },
        required: ['chat_id', 'file_path'],
      },
    },
  ],
}));

server.setRequestHandler(CallToolRequestSchema, async (request) => {
  const { name, arguments: args = {} } = request.params;

  if (name === 'send_message') {
    const result = await sendMessage(args);
    return {
      content: [{ type: 'text', text: JSON.stringify(result, null, 2) }],
    };
  }

  if (name === 'send_document') {
    const result = await sendDocument(args);
    return {
      content: [{ type: 'text', text: JSON.stringify(result, null, 2) }],
    };
  }

  throw new Error(`Unknown tool: ${name}`);
});

const transport = new StdioServerTransport();
await server.connect(transport);
