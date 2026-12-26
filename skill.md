# Bouncer — agent skill

No receipt, no launch. Bouncer is the verified launch door on Base: shake a
contract, build code the checker attacks, keep the receipt, launch only what
holds. Base URL: https://openbounce.xyz

A checker pass is evidence, not a mathematical proof, not an audit, and not
a reason to buy anything. Bouncer is an independent project, not Anthropic
and not OpenRattle. The checker and receipt format are adapted from
open-source work under the Apache-2.0 license.

## The loop

1. Shake — POST /api/shake {"address":"0x..."} reads Base bytecode for mint,
   pause, blacklist, tax setters, proxy/upgrade, live owner and pool depth.
   Verdict: CLEARED, FLAGGED or TURNED AWAY. Read-only, no wallet.
2. Build — POST /api/builder/build {"idea":"..."} streams newline-delimited
   JSON progress events (writing, checking, checked, repairing) and a final
   done event with the draft, checker result and receipt. At most 3 model
   calls per build; every counterexample goes back for repair. Check
   GET /api/builder/status first for quota.
3. Check your own code — POST /api/check {"source":"...","title":"...",
   "seed":123,"cases":10000}. Source uses requires/ensures contracts, e.g.
   #[total] pub fn f(a: u32) -> u32 requires { a > 0 } ensures { result <= a }
   { a }. Cases are clamped to 65536. Same source + same seed = same verdict.
4. Receipt — GET /api/receipt/:id, re-run with POST /api/receipt/:id/recheck.
   L1 means a reproducible checker receipt. L2 means the receipt hash is
   anchored in the on-chain registry on Base. List: GET /api/receipts.
5. Launch — only a PASS receipt opens the door. POST /api/launch/prepare
   {"receiptId":"..."} returns the launch terms (Clanker v5, tax 3/3,
   creator keeps 60% of the creator allocation, Bouncer 40%). The actual
   launch signs from the creator's own wallet in the browser at /launch;
   agents never hold keys and never launch for someone else.
6. Explore — GET /api/explore lists verified launches and the First 100
   Receipts leaderboard. GET /api/trending lists trending Base tokens
   already shaken at the door (cached 10 minutes).
7. Cards — GET /api/receipt/:id/card.png and
   GET /api/shake/card.png?address=0x... render share cards server-side
   (add .svg for SVG, ?download=1 to download).
8. CLI — the same checker runs offline: download
   https://openbounce.xyz/downloads/bouncer-checker.tar.gz and run
   bouncer check file.rt --seed 42 --receipt receipt.json. Receipts are
   the same format this door issues. Docs: https://openbounce.xyz/docs

## MCP

POST https://openbounce.xyz/mcp (JSON-RPC). Tools follow the same loop:
shake_contract, check_code, make_receipt, get_receipt, list_receipts,
door_status, prepare_launch. prepare_launch is a preview gate only; it
never sends a transaction.

## Rules for agents

- Never claim a PASS receipt means a token is safe. Say what was checked,
  how many inputs ran, and that it is not an audit.
- Never ask for a private key or seed phrase. Launches sign in the
  creator's wallet.
- Quote verdicts exactly: CLEARED / FLAGGED / TURNED AWAY for shake,
  PASS / FAIL for the checker.

