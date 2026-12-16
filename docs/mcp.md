# MCP server

The same tender data as a [Model Context Protocol](https://modelcontextprotocol.io) (MCP) server, so an AI assistant can search tenders and open one inside a conversation.

- One endpoint: `POST https://metadani.com/v1/mcp`
- JSON-RPC 2.0 over the Streamable HTTP transport
- The organisation's key, the same as the REST API: `Authorization: Bearer rdr_live_…`
- The same subscription and limits as the REST API

## Tools

| Tool | Description |
|---|---|
| `search_tenders` | Search tenders by text, CPV, country, status and value; returns the most recently updated matches with buyer, value, deadline and links. |
| `get_tender` | Fetch one tender by its Radar id. |

## Connect a client

Add the server to any MCP client that lets you set a request header, and pass your key in the `Authorization` header.

For a client that reads a JSON config, the `mcp-remote` bridge carries the header. The ready file is [mcp/mcp-config.json](../mcp/mcp-config.json):

```json
{
  "mcpServers": {
    "metadani-radar": {
      "command": "npx",
      "args": ["-y", "mcp-remote", "https://metadani.com/v1/mcp", "--header", "Authorization: Bearer rdr_live_…"]
    }
  }
}
```

A client that speaks Streamable HTTP directly needs no bridge: send JSON-RPC 2.0 by `POST` to the endpoint with the `Authorization` header and `Accept: application/json`.

```bash
curl -s https://metadani.com/v1/mcp \
  -H "Authorization: Bearer $RADAR_API_KEY" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/list"}'
```

Hosted web connectors that require OAuth are not supported yet — use a client that takes a header, or [write to us](https://metadani.com/en/contact?product=api).

## What to ask an assistant

Once the server is connected:

- «Find open tenders for roofing works in Ukraine above 1 million hryvnias.»
- «Which tenders for medical equipment in Poland close this week?»
- «Open this tender and tell me the deadline and the buyer.»
