---
name: strands-agents
description: Build AI agents with Strands Agents TypeScript SDK - model-driven agents with tools, streaming, and MCP support
version: 1.0.0
category: agents
---

# Strands Agents SDK

## When to Use

- Building AI agents in TypeScript/JavaScript
- Creating tool-calling agents with type-safe definitions
- Implementing streaming responses for real-time UX
- Integrating with Amazon Bedrock or OpenAI models
- Using MCP (Model Context Protocol) for external tools

## Installation

```bash
npm install @strands-agents/sdk

# Optional: For OpenAI models
npm install openai
```

## Core Patterns

### Basic Agent (Zero Config)

```typescript
import { Agent } from '@strands-agents/sdk'

const agent = new Agent()  // Defaults to Bedrock Claude 3.5 Sonnet
const result = await agent.invoke('What is 2 + 2?')
console.log(result)
```

### Agent with Custom Model

```typescript
import { Agent, BedrockModel } from '@strands-agents/sdk'

const model = new BedrockModel({
  region: 'us-east-1',
  modelId: 'anthropic.claude-3-5-sonnet-20240620-v1:0',
  maxTokens: 4096,
  temperature: 0.7
})

const agent = new Agent({ model })
```

### OpenAI Model

```typescript
import { Agent } from '@strands-agents/sdk'
import { OpenAIModel } from '@strands-agents/sdk/openai'

const model = new OpenAIModel()  // Uses OPENAI_API_KEY env var
const agent = new Agent({ model })
```

## Tool Definition (Type-Safe with Zod)

```typescript
import { Agent, tool } from '@strands-agents/sdk'
import { z } from 'zod'

const weatherTool = tool({
  name: 'get_weather',
  description: 'Get the current weather for a location.',
  inputSchema: z.object({
    location: z.string().describe('City and state, e.g., San Francisco, CA'),
    unit: z.enum(['celsius', 'fahrenheit']).optional()
  }),
  callback: async (input) => {
    // Your implementation
    return `Weather in ${input.location} is 72°F and sunny.`
  }
})

const agent = new Agent({ tools: [weatherTool] })
```

## Streaming Responses

```typescript
for await (const event of agent.stream('Tell me a story')) {
  switch (event.type) {
    case 'ModelMessageStartEvent':
      console.log('Model starting response...')
      break
    case 'ModelContentBlockDeltaEvent':
      process.stdout.write(event.delta.text || '')
      break
    case 'ToolCallEvent':
      console.log(`Calling tool: ${event.toolName}`)
      break
  }
}
```

## Lifecycle Hooks

```typescript
const agent = new Agent({
  model,
  tools,
  hooks: {
    beforeInvocation: ({ input, tools }) => {
      console.log('Invoking with:', input)
    },
    afterToolCall: ({ tool, input, result }) => {
      console.log(`Tool ${tool.name} returned:`, result)
    },
    onError: (error) => {
      console.error('Agent error:', error)
    }
  }
})
```

## Agent Configuration

```typescript
const agent = new Agent({
  model: BedrockModel | OpenAIModel,  // Model instance
  tools: Tool[],                       // Available tools
  mcpClients: McpClient[],            // MCP server connections
  messages: Message[],                 // Initial conversation history
  systemPrompt: string,                // System instruction
  hooks: HooksConfig,                  // Lifecycle hooks
  conversationManager: ConversationManager,  // Context strategy
  agentState: Record<string, unknown>  // Application state
})
```

## Quick Reference

| Method | Purpose |
|--------|---------|
| `agent.invoke(prompt)` | Simple invoke, returns final result |
| `agent.stream(prompt)` | Streaming, yields AgentStreamEvent |
| `tool({...})` | Define type-safe tool with Zod |
| `agent.executeTools()` | Manual tool execution |

## Common Pitfalls

- Don't throw from tool callbacks - return error objects instead
- Always dispose of MCP clients: `await mcpClient.disconnect()`
- Use `z.describe()` on Zod fields for better LLM understanding
- Bedrock requires AWS credentials configured
- OpenAI requires `OPENAI_API_KEY` environment variable

## Event Types

| Event | When |
|-------|------|
| `ModelMessageStartEvent` | Model begins response |
| `ModelContentBlockDeltaEvent` | Content arrives |
| `ToolCallEvent` | Tool is requested |
| `AfterToolCallEvent` | Tool execution completes |
| `AgentCompleteEvent` | Agent finishes |

## Related Skills

- `strands-mcp` - MCP integration with Strands
- `prompt-engineer` - Prompt design patterns
- `claude-agent-sdk` - Claude-specific agent patterns
