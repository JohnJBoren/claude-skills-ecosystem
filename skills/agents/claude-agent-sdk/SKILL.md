---
name: claude-agent-sdk
description: Build AI agents using Claude API with tool use, streaming, and multi-turn conversations
version: 1.0.0
category: agents
---

# Claude Agent SDK

## When to Use

- Building agents directly with Anthropic's Claude API
- Implementing tool use with Claude models
- Creating multi-turn conversational agents
- Streaming responses for real-time interactions
- Building computer use or file manipulation agents

## Installation

```bash
npm install @anthropic-ai/sdk
# or
pip install anthropic
```

## Core Patterns

### Basic Agent Setup (TypeScript)

```typescript
import Anthropic from '@anthropic-ai/sdk'

const client = new Anthropic()  // Uses ANTHROPIC_API_KEY env var

const response = await client.messages.create({
  model: 'claude-sonnet-4-20250514',
  max_tokens: 4096,
  messages: [
    { role: 'user', content: 'Hello, Claude!' }
  ]
})

console.log(response.content[0].text)
```

### Tool Definition

```typescript
const tools = [
  {
    name: 'get_weather',
    description: 'Get the current weather for a location',
    input_schema: {
      type: 'object',
      properties: {
        location: {
          type: 'string',
          description: 'City and state, e.g., San Francisco, CA'
        },
        unit: {
          type: 'string',
          enum: ['celsius', 'fahrenheit'],
          description: 'Temperature unit'
        }
      },
      required: ['location']
    }
  }
]
```

### Agentic Loop with Tool Use

```typescript
async function runAgent(prompt: string) {
  let messages = [{ role: 'user', content: prompt }]

  while (true) {
    const response = await client.messages.create({
      model: 'claude-sonnet-4-20250514',
      max_tokens: 4096,
      tools,
      messages
    })

    // Check if done
    if (response.stop_reason === 'end_turn') {
      return response.content.find(b => b.type === 'text')?.text
    }

    // Handle tool use
    if (response.stop_reason === 'tool_use') {
      const toolUseBlocks = response.content.filter(b => b.type === 'tool_use')

      // Add assistant response
      messages.push({ role: 'assistant', content: response.content })

      // Execute tools and add results
      const toolResults = await Promise.all(
        toolUseBlocks.map(async (block) => ({
          type: 'tool_result',
          tool_use_id: block.id,
          content: await executeToolCall(block.name, block.input)
        }))
      )

      messages.push({ role: 'user', content: toolResults })
    }
  }
}
```

### Streaming Responses

```typescript
const stream = await client.messages.stream({
  model: 'claude-sonnet-4-20250514',
  max_tokens: 4096,
  messages: [{ role: 'user', content: 'Tell me a story' }]
})

for await (const event of stream) {
  if (event.type === 'content_block_delta') {
    process.stdout.write(event.delta.text || '')
  }
}
```

### Python Implementation

```python
import anthropic

client = anthropic.Anthropic()

def run_agent(prompt: str):
    messages = [{"role": "user", "content": prompt}]

    while True:
        response = client.messages.create(
            model="claude-sonnet-4-20250514",
            max_tokens=4096,
            tools=tools,
            messages=messages
        )

        if response.stop_reason == "end_turn":
            return response.content[0].text

        if response.stop_reason == "tool_use":
            # Process tool calls
            messages.append({"role": "assistant", "content": response.content})
            tool_results = process_tool_calls(response.content)
            messages.append({"role": "user", "content": tool_results})
```

## System Prompts

```typescript
const response = await client.messages.create({
  model: 'claude-sonnet-4-20250514',
  max_tokens: 4096,
  system: `You are a helpful assistant that always uses the available tools
           to provide accurate information. Be concise and factual.`,
  tools,
  messages
})
```

## Quick Reference

| Parameter | Purpose |
|-----------|---------|
| `model` | Model ID (claude-sonnet-4, opus, haiku) |
| `max_tokens` | Maximum response tokens |
| `tools` | Array of tool definitions |
| `system` | System prompt |
| `messages` | Conversation history |
| `stop_reason` | Why response ended (end_turn, tool_use) |

## Content Block Types

| Type | Description |
|------|-------------|
| `text` | Text response |
| `tool_use` | Tool invocation request |
| `tool_result` | Tool execution result |

## Common Pitfalls

- Always include tool_use_id when returning tool results
- Handle both `end_turn` and `tool_use` stop reasons
- Messages must alternate user/assistant roles
- Tool results go in a user message, not assistant
- Set appropriate max_tokens for expected response length
- Use streaming for long responses to improve UX

## Error Handling

```typescript
try {
  const response = await client.messages.create({ ... })
} catch (error) {
  if (error instanceof Anthropic.APIError) {
    console.error('API Error:', error.status, error.message)
  } else if (error instanceof Anthropic.RateLimitError) {
    console.error('Rate limited, retrying...')
    await sleep(1000)
  }
}
```

## Related Skills

- `strands-agents` - Higher-level agent framework
- `prompt-engineer` - Prompt design patterns
- `mcp-builder` - MCP server development
