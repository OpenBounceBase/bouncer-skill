# Bouncer MCP

Endpoint: `POST https://openbounce.xyz/mcp` (JSON-RPC 2.0). No API key.

Tools follow the door loop:

| Tool | What it does |
| --- | --- |
| `shake_contract` | Read a Base contract, verdict CLEARED / FLAGGED / TURNED AWAY |
| `check_code` | Attack `requires`/`ensures` code with generated inputs |
| `make_receipt` | Issue a reproducible receipt for checked code |
| `get_receipt` | Fetch a receipt by id |
| `list_receipts` | Recent receipts at the door |
| `door_status` | Builder, launch gate and registry status |
| `prepare_launch` | Preview launch terms for a PASS receipt — gate only, never sends a transaction |

## Config

```json
{
  "mcpServers": {
    "bouncer": {
      "url": "https://openbounce.xyz/mcp"
    }
  }
}
```

## Try it

```sh
curl -s https://openbounce.xyz/mcp \
  -H 'content-type: application/json' \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/list"}'

curl -s https://openbounce.xyz/mcp \
  -H 'content-type: application/json' \
  -d '{"jsonrpc":"2.0","id":2,"method":"tools/call","params":{"name":"door_status","arguments":{}}}'
```

## Rules for agents

- Never claim a PASS receipt means a token is safe. Say what was checked,
  how many inputs ran, and that it is not an audit.
- Never ask for a private key or seed phrase. Launches sign in the
  creator's wallet.
- Quote verdicts exactly: CLEARED / FLAGGED / TURNED AWAY for shake,
  PASS / FAIL for the checker.
