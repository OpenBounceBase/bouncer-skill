#!/bin/sh
# The Bouncer loop, copy-ready. No API key needed.
set -e
DOOR=https://openbounce.xyz

# 1. Shake a contract (USDC on Base — watch it get turned away)
curl -s "$DOOR/api/shake" -H 'content-type: application/json' \
  -d '{"address":"0x833589fCD6eDb6E08f4c7C32D4f71b54bdA02913"}'
echo

# 2. Builder quota before you build
curl -s "$DOOR/api/builder/status"
echo

# 3. Check your own code (dry run, nothing stored)
curl -s "$DOOR/api/check" -H 'content-type: application/json' \
  -d '{"title":"Fee split that holds","seed":42,"cases":10000,"dryRun":true,"source":"#[total]\npub fn split_fee(amount: u32, creator_bps: u32) -> u32 requires { creator_bps <= 10000 } ensures { result <= amount } { ((amount as u64) * (creator_bps as u64) / 10000) as u32 }"}'
echo

# 4. Trending tokens, already shaken
curl -s "$DOOR/api/trending"
echo

# 5. MCP: list the door tools
curl -s "$DOOR/mcp" -H 'content-type: application/json' \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/list"}'
echo
