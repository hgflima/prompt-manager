#!/usr/bin/env node

import { Server } from '@modelcontextprotocol/sdk/server/index.js';
import { StdioServerTransport } from '@modelcontextprotocol/sdk/server/stdio.js';
import {
  CallToolRequestSchema,
  ListToolsRequestSchema,
} from '@modelcontextprotocol/sdk/types.js';
import sqlite3 from 'sqlite3';
import { promisify } from 'util';
import path from 'path';
import os from 'os';

const homeDir = os.homedir();
const dbPath = path.join(homeDir, 'Documents', 'prompts.db');

const db = new sqlite3.Database(dbPath);
const dbGet = promisify(db.get.bind(db));
const dbAll = promisify(db.all.bind(db));
const dbRun = promisify(db.run.bind(db));

async function initDatabase() {
  await dbRun(`
    CREATE TABLE IF NOT EXISTS prompts(
      id TEXT PRIMARY KEY,
      title TEXT NOT NULL,
      content TEXT NOT NULL,
      category TEXT,
      tags TEXT,
      createdAt TEXT NOT NULL,
      updatedAt TEXT NOT NULL,
      isFavorite INTEGER DEFAULT 0,
      metadata TEXT
    )
  `);

  await dbRun(`CREATE INDEX IF NOT EXISTS idx_category ON prompts(category);`);
  await dbRun(`CREATE INDEX IF NOT EXISTS idx_favorite ON prompts(isFavorite);`);
}

const server = new Server(
  {
    name: 'prompt-manager-mcp',
    version: '1.0.0',
  },
  {
    capabilities: {
      tools: {},
    },
  }
);

server.setRequestHandler(ListToolsRequestSchema, async () => {
  return {
    tools: [
      {
        name: 'get_prompt',
        description: 'Get a specific prompt by title or search term',
        inputSchema: {
          type: 'object',
          properties: {
            search: {
              type: 'string',
              description: 'Search term to find prompts',
            },
          },
          required: ['search'],
        },
      },
      {
        name: 'list_prompts',
        description: 'List all available prompts',
        inputSchema: {
          type: 'object',
          properties: {
            category: {
              type: 'string',
              description: 'Filter by category (optional)',
            },
            favorites_only: {
              type: 'boolean',
              description: 'Show only favorite prompts',
            },
          },
        },
      },
      {
        name: 'get_prompt_by_category',
        description: 'Get prompts from a specific category',
        inputSchema: {
          type: 'object',
          properties: {
            category: {
              type: 'string',
              description: 'Category name',
            },
          },
          required: ['category'],
        },
      },
      {
        name: 'search_prompts_by_tag',
        description: 'Search prompts by tag',
        inputSchema: {
          type: 'object',
          properties: {
            tag: {
              type: 'string',
              description: 'Tag to search for',
            },
          },
          required: ['tag'],
        },
      },
    ],
  };
});

server.setRequestHandler(CallToolRequestSchema, async (request) => {
  const { name, arguments: args } = request.params;

  try {
    switch (name) {
      case 'get_prompt': {
        const search = args.search.toLowerCase();
        const prompts = await dbAll(
          `SELECT * FROM prompts 
           WHERE LOWER(title) LIKE ? OR LOWER(content) LIKE ? OR LOWER(tags) LIKE ?
           ORDER BY updatedAt DESC LIMIT 5`,
          [`%${search}%`, `%${search}%`, `%${search}%`]
        );

        if (prompts.length === 0) {
          return {
            content: [
              {
                type: 'text',
                text: 'No prompts found matching your search.',
              },
            ],
          };
        }

        const result = prompts.map(p => ({
          title: p.title,
          content: p.content,
          category: p.category,
          tags: p.tags ? p.tags.split(',') : [],
        }));

        return {
          content: [
            {
              type: 'text',
              text: JSON.stringify(result, null, 2),
            },
          ],
        };
      }

      case 'list_prompts': {
        let query = 'SELECT * FROM prompts';
        const params = [];

        if (args.favorites_only) {
          query += ' WHERE isFavorite = 1';
        }

        if (args.category) {
          query += args.favorites_only ? ' AND' : ' WHERE';
          query += ' category = ?';
          params.push(args.category);
        }

        query += ' ORDER BY updatedAt DESC';

        const prompts = await dbAll(query, params);

        const result = prompts.map(p => ({
          title: p.title,
          category: p.category,
          tags: p.tags ? p.tags.split(',') : [],
        }));

        return {
          content: [
            {
              type: 'text',
              text: JSON.stringify(result, null, 2),
            },
          ],
        };
      }

      case 'get_prompt_by_category': {
        const prompts = await dbAll(
          'SELECT * FROM prompts WHERE category = ? ORDER BY updatedAt DESC',
          [args.category]
        );

        const result = prompts.map(p => ({
          title: p.title,
          content: p.content,
          tags: p.tags ? p.tags.split(',') : [],
        }));

        return {
          content: [
            {
              type: 'text',
              text: JSON.stringify(result, null, 2),
            },
          ],
        };
      }

      case 'search_prompts_by_tag': {
        const tag = args.tag.toLowerCase();
        const prompts = await dbAll(
          `SELECT * FROM prompts WHERE LOWER(tags) LIKE ? ORDER BY updatedAt DESC`,
          [`%${tag}%`]
        );

        const result = prompts.map(p => ({
          title: p.title,
          content: p.content,
          category: p.category,
          tags: p.tags ? p.tags.split(',') : [],
        }));

        return {
          content: [
            {
              type: 'text',
              text: JSON.stringify(result, null, 2),
            },
          ],
        };
      }

      default:
        throw new Error(`Unknown tool: ${name}`);
    }
  } catch (error) {
    return {
      content: [
        {
          type: 'text',
          text: `Error: ${error.message}`,
        },
      ],
    };
  }
});

async function main() {
  await initDatabase();
  
  const transport = new StdioServerTransport();
  await server.connect(transport);
  console.error('Prompt Manager MCP server running');
}

main().catch((error) => {
  console.error('Server error:', error);
  process.exit(1);
});