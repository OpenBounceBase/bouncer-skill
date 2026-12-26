# Bouncer skill

Agent access to the Bouncer door. No receipt, no launch — for agents too.

- [`skill.md`](skill.md) — the skill file, identical to the live one at
  https://openbounce.xyz/skill.md. Point your agent at either.
- [`docs/api.md`](docs/api.md) — HTTP API: shake, build, check, receipt,
  launch gate, explore, cards.
- [`docs/mcp.md`](docs/mcp.md) — MCP endpoint and tools.
- [`examples/`](examples/) — copy-ready curl for every step of the loop.

Base URL: `https://openbounce.xyz`. No API key, no account. Builder quota
is per visitor; check `GET /api/builder/status` before building.

Honest limits, printed on the door: a checker PASS is evidence, not a
mathematical proof. A CLEARED shake is a heuristic, not an audit. Never
claim either means a token is safe, and never ask anyone for a private
key — launches sign in the creator's own wallet.

The checker and receipt format are adapted from
[@openrattlebase](https://github.com/openrattle-base) open-source work
under Apache-2.0. Bouncer is an independent project, not affiliated with
Anthropic or OpenRattle.
