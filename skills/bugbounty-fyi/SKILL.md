---
name: bugbounty-fyi
description: Directory of 21,890 bug bounty and vulnerability disclosure programs at bugbounty.fyi — search programs, rewards, scope, policies, contacts, and recent changes. Use to find free/small programs before hunting.
---

# bugbounty.fyi

Installed 2026-12-23 at user request ("Instal https://bugbounty.fyi/").

- Site: https://bugbounty.fyi/ — all bug bounty programs: payouts, scope & changes.
- Programs search: https://bugbounty.fyi/programs (filters e.g. `?oss=1&kind=bounty&on[0]=hackerone`)
- Free REST API (no key): https://bugbounty.fyi/api — rewards, scope, changes, policies, contacts as JSON for 21,890 programs.
- Free MCP server (no key): https://bugbounty.fyi/mcp — search programs, check scope, read policies.
- Changes feed: https://bugbounty.fyi/changes and https://bugbounty.fyi/changes.rss

## How to use for hunts
1. Search/filter programs here to build a candidate list (prefer small/quiet, free submission).
2. Always verify fee, KYC stage, PoC requirement, AI-report rules, and contact mailbox on the program's official page before hunting or submitting (see bounty-eligibility-cost-gate).
3. Skip targets already in ~/workspace/bounty/ (already hunted).
