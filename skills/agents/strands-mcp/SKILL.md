---
name: strands-mcp
description: Integrate MCP (Model Context Protocol) servers with Strands Agents for external tool access
version: 1.0.0
category: agents
---

# Strands MCP Integration

## When to Use

- Connecting Strands agents to external MCP tool servers
- Using stdio transport for local MCP servers
- Combining native tools with MCP-provided tools
- Accessing AWS documentation, file systems, databases via MCP

## Installation

```bash
npm install @strands-agents/sdk
npm install @modelcontextprotocol/sdk
```

## Core Patterns

### Basic MCP Client Setup

```typescript
import { Agent, McpClient } from "@strands-agents/sdk"
import { StdioClientTransport } from "@modelcontextprotocol/sdk/client/stdio.js"

const mcpClient = new McpClient({
  transport: new StdioClientTransport({
    command: "uvx",
    args: ["mcp-server@latest"],
  }),
})

const agent = new Agent({ tools: [mcpClient] })
const result = await agent.invoke("Use the MCP tools to help me")

// Always disconnect when done
await mcpClient.disconnect()
```

### AWS Documentation MCP Server

```typescript
const docsServer = new McpClient({
  transport: new StdioClientTransport({
    command: "uvx",
    args: ["awslabs.aws-documentation-mcp-server@latest"],
  }),
})

const agent = new Agent({ tools: [docsServer] })
await agent.invoke("Look up Lambda best practices")
await docsServer.disconnect()
```

### File System MCP Server

```typescript
const fsServer = new McpClient({
  transport: new StdioClientTransport({
    command: "npx",
    args: ["-y", "@anthropics/mcp-server-filesystem", "/path/to/allowed/dir"],
  }),
})
```

### Combining Native Tools with MCP

```typescript
import { Agent, McpClient, tool } from "@strands-agents/sdk"
import { z } from 'zod'

// Native tool
const calculateTool = tool({
  name: 'calculate',
  description: 'Perform calculations',
  inputSchema: z.object({ expression: z.string() }),
  callback: (input) => eval(input.expression).toString()
})

// MCP client
const mcpClient = new McpClient({
  transport: new StdioClientTransport({
    command: "uvx",
    args: ["some-mcp-server"],
  }),
})

// Combine both
const agent = new Agent({
  tools: [calculateTool, mcpClient]
})
```

### Multiple MCP Servers

```typescript
const docsServer = new McpClient({ /* ... */ })
const fsServer = new McpClient({ /* ... */ })
const dbServer = new McpClient({ /* ... */ })

const agent = new Agent({
  tools: [docsServer, fsServer, dbServer]
})

// Cleanup all
await Promise.all([
  docsServer.disconnect(),
  fsServer.disconnect(),
  dbServer.disconnect()
])
```

## Transport Types

### Stdio Transport (Most Common)

```typescript
import { StdioClientTransport } from "@modelcontextprotocol/sdk/client/stdio.js"

new StdioClientTransport({
  command: "uvx",      // or "npx", "node", etc.
  args: ["server-name"],
  env: { API_KEY: "..." }  // Optional environment
})
```

### SSE Transport (Server-Sent Events)

```typescript
import { SSEClientTransport } from "@modelcontextprotocol/sdk/client/sse.js"

new SSEClientTransport(new URL("http://localhost:3000/sse"))
```

## Quick Reference

| Component | Purpose |
|-----------|---------|
| `McpClient` | Strands wrapper for MCP connections |
| `StdioClientTransport` | Local process communication |
| `SSEClientTransport` | HTTP SSE communication |
| `mcpClient.disconnect()` | Clean shutdown |

## Common MCP Servers

| Server | Purpose | Command |
|--------|---------|---------|
| AWS Docs | Documentation lookup | `uvx awslabs.aws-documentation-mcp-server@latest` |
| Filesystem | File operations | `npx @anthropics/mcp-server-filesystem` |
| Brave Search | Web search | `npx @anthropics/mcp-server-brave-search` |
| SQLite | Database queries | `npx @anthropics/mcp-server-sqlite` |

## Common Pitfalls

- Always call `disconnect()` when done to clean up processes
- Use `uvx` for Python-based MCP servers (uv tool runner)
- Use `npx` for Node.js-based MCP servers
- MCP tools are discovered automatically - no manual registration
- Handle connection errors gracefully with try/catch

## Error Handling

```typescript
try {
  const mcpClient = new McpClient({ transport })
  const agent = new Agent({ tools: [mcpClient] })
  await agent.invoke(prompt)
} catch (error) {
  console.error('MCP error:', error)
} finally {
  await mcpClient?.disconnect()
}
```

## Related Skills

- `strands-agents` - Core Strands SDK patterns
- `mcp-builder` - Building your own MCP servers
- `claude-agent-sdk` - Alternative agent framework
