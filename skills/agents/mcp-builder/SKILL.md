---
name: mcp-builder
description: Build Model Context Protocol (MCP) servers to expose tools, resources, and prompts to AI agents
version: 1.0.0
category: agents
---

# MCP Server Builder

## When to Use

- Creating tool servers for AI agents
- Exposing APIs, databases, or services to Claude
- Building reusable tool packages
- Integrating external systems with agent workflows

## Installation

```bash
# TypeScript
npm install @modelcontextprotocol/sdk

# Python
pip install mcp
```

## Core Patterns

### Minimal TypeScript Server

```typescript
import { Server } from "@modelcontextprotocol/sdk/server/index.js"
import { StdioServerTransport } from "@modelcontextprotocol/sdk/server/stdio.js"

const server = new Server(
  { name: "my-server", version: "1.0.0" },
  { capabilities: { tools: {} } }
)

// Define a tool
server.setRequestHandler("tools/list", async () => ({
  tools: [{
    name: "greet",
    description: "Greet someone by name",
    inputSchema: {
      type: "object",
      properties: {
        name: { type: "string", description: "Name to greet" }
      },
      required: ["name"]
    }
  }]
}))

// Handle tool calls
server.setRequestHandler("tools/call", async (request) => {
  if (request.params.name === "greet") {
    const { name } = request.params.arguments
    return { content: [{ type: "text", text: `Hello, ${name}!` }] }
  }
  throw new Error(`Unknown tool: ${request.params.name}`)
})

// Start server
const transport = new StdioServerTransport()
await server.connect(transport)
```

### Python Server

```python
from mcp.server import Server
from mcp.server.stdio import stdio_server
from mcp.types import Tool, TextContent

server = Server("my-server")

@server.list_tools()
async def list_tools():
    return [
        Tool(
            name="greet",
            description="Greet someone by name",
            inputSchema={
                "type": "object",
                "properties": {
                    "name": {"type": "string", "description": "Name to greet"}
                },
                "required": ["name"]
            }
        )
    ]

@server.call_tool()
async def call_tool(name: str, arguments: dict):
    if name == "greet":
        return [TextContent(type="text", text=f"Hello, {arguments['name']}!")]
    raise ValueError(f"Unknown tool: {name}")

async def main():
    async with stdio_server() as (read_stream, write_stream):
        await server.run(read_stream, write_stream)
```

### Resources (Read-Only Data)

```typescript
server.setRequestHandler("resources/list", async () => ({
  resources: [{
    uri: "file:///config.json",
    name: "Configuration",
    mimeType: "application/json"
  }]
}))

server.setRequestHandler("resources/read", async (request) => {
  if (request.params.uri === "file:///config.json") {
    return {
      contents: [{
        uri: "file:///config.json",
        mimeType: "application/json",
        text: JSON.stringify({ key: "value" })
      }]
    }
  }
})
```

### Prompts (Reusable Templates)

```typescript
server.setRequestHandler("prompts/list", async () => ({
  prompts: [{
    name: "analyze-code",
    description: "Analyze code for issues",
    arguments: [
      { name: "language", description: "Programming language", required: true }
    ]
  }]
}))

server.setRequestHandler("prompts/get", async (request) => {
  if (request.params.name === "analyze-code") {
    return {
      messages: [{
        role: "user",
        content: {
          type: "text",
          text: `Analyze this ${request.params.arguments.language} code for bugs...`
        }
      }]
    }
  }
})
```

## Server Capabilities

```typescript
const server = new Server(
  { name: "full-server", version: "1.0.0" },
  {
    capabilities: {
      tools: {},        // Enable tool support
      resources: {},    // Enable resource support
      prompts: {},      // Enable prompt support
      logging: {}       // Enable logging
    }
  }
)
```

## Quick Reference

| Handler | Purpose |
|---------|---------|
| `tools/list` | Return available tools |
| `tools/call` | Execute a tool |
| `resources/list` | Return available resources |
| `resources/read` | Read a resource |
| `prompts/list` | Return available prompts |
| `prompts/get` | Get prompt template |

## Transport Types

| Transport | Use Case |
|-----------|----------|
| `StdioServerTransport` | Local CLI tools |
| `SSEServerTransport` | Web-based servers |
| Custom | HTTP, WebSocket, etc. |

## Input Schema Patterns

```typescript
// String with validation
{ type: "string", minLength: 1, maxLength: 100 }

// Enum choices
{ type: "string", enum: ["option1", "option2"] }

// Number with range
{ type: "number", minimum: 0, maximum: 100 }

// Array of items
{ type: "array", items: { type: "string" } }

// Nested object
{
  type: "object",
  properties: {
    nested: { type: "string" }
  }
}
```

## Common Pitfalls

- Always validate inputs before processing
- Return proper MCP content types (TextContent, ImageContent, etc.)
- Handle errors gracefully with descriptive messages
- Use stdio transport for CLI tools, SSE for web
- Test with MCP Inspector: `npx @modelcontextprotocol/inspector`

## Testing

```bash
# Run with MCP Inspector
npx @modelcontextprotocol/inspector node dist/server.js

# Or test manually with stdio
echo '{"jsonrpc":"2.0","method":"tools/list","id":1}' | node dist/server.js
```

## Package.json for Publishing

```json
{
  "name": "@yourorg/mcp-server-name",
  "version": "1.0.0",
  "bin": {
    "mcp-server-name": "./dist/index.js"
  },
  "files": ["dist"]
}
```

## Related Skills

- `strands-mcp` - Using MCP with Strands agents
- `strands-agents` - Agent framework integration
- `claude-agent-sdk` - Claude API integration
