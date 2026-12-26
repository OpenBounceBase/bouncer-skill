# Bouncer API

Base URL: `https://openbounce.xyz`. JSON in, JSON out. No API key.

## Shake a contract

Read-only bytecode read: mint, pause, blacklist, tax setters,
proxy/upgrade, live owner, pool depth. Verdict: `CLEARED`, `FLAGGED` or
`TURNED AWAY`. A heuristic, not an audit.

```sh
curl -s https://openbounce.xyz/api/shake \
  -H 'content-type: application/json' \
  -d '{"address":"0x833589fCD6eDb6E08f4c7C32D4f71b54bdA02913"}'
```

Trending Base tokens, already shaken (cached 10 minutes):

```sh
curl -s https://openbounce.xyz/api/trending
```

Share card for a shake verdict (`.svg` also works, `?download=1` to
download):

```sh
curl -s "https://openbounce.xyz/api/shake/card.png?address=0x..." -o card.png
```

## Build with the checker

Check quota first — 3 builds per visitor, at most 3 model calls per
build, budget caps checked before every call:

```sh
curl -s https://openbounce.xyz/api/builder/status
```

Build streams newline-delimited JSON progress events (`writing`,
`checking`, `checked`, `repairing`) and a final `done` event with the
draft, checker result and receipt. Every counterexample goes back for
repair.

```sh
curl -sN https://openbounce.xyz/api/builder/build \
  -H 'content-type: application/json' \
  -d '{"idea":"a fee split that never loses a wei"}'
```

## Check your own code

Source uses `requires` / `ensures` contracts. Cases are clamped to
65,536. Same source + same seed = same verdict, on any machine.

```sh
curl -s https://openbounce.xyz/api/check \
  -H 'content-type: application/json' \
  -d '{"title":"Fee split that holds","seed":42,"cases":10000,"source":"#[total]\npub fn split_fee(amount: u32, creator_bps: u32) -> u32 requires { creator_bps <= 10000 } ensures { result <= amount } { ((amount as u64) * (creator_bps as u64) / 10000) as u32 }"}'
```

Add `"dryRun": true` to check without storing a receipt.

## Receipts

```sh
curl -s https://openbounce.xyz/api/receipts
curl -s https://openbounce.xyz/api/receipt/<id>
curl -s -X POST https://openbounce.xyz/api/receipt/<id>/recheck
curl -s https://openbounce.xyz/api/receipt/<id>/card.png -o card.png
```

L1 means a reproducible checker receipt. L2 means the receipt hash is
anchored in the on-chain registry on Base (registry deployment pending;
until then receipts are L1).

## Launch gate

Only a PASS receipt opens the door. Prepare returns the launch terms
(Clanker v5, tax 3/3, creator keeps 60% of the creator allocation,
Bouncer 40%). The actual launch signs from the creator's own wallet in
the browser at https://openbounce.xyz/launch — agents never hold keys
and never launch for someone else.

```sh
curl -s https://openbounce.xyz/api/launch/prepare \
  -H 'content-type: application/json' \
  -d '{"receiptId":"<id>"}'
```

## Explore and config

```sh
curl -s https://openbounce.xyz/api/explore   # verified launches + First 100 Receipts
curl -s https://openbounce.xyz/api/config    # door terms and status
curl -s https://openbounce.xyz/healthz
```

## Offline checker

The same checker runs locally, zero install, same receipt format:
https://github.com/OpenBounceBase/bouncer-checker

Full docs with live examples: https://openbounce.xyz/docs
