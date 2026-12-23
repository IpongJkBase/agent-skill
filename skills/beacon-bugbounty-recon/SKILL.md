---
name: beacon-bugbounty-recon
description: Beacon bug bounty recon toolkit reference — 100 link-checked recon tools across 16 stages, 71 copy-paste commands. Use as a checklist/reference when planning recon for an authorized bug bounty target.
---

# Beacon Bug Bounty Recon Toolkit

Source: https://bugbounty.beacon.host/#list (by @MAXdeg0), saved 2026-12-23 at user's request.
Local copy: `beacon.html` (full page), `links.txt` (106 external tool links extracted).

## What it is
A curated list of 100 bug bounty recon tools across 16 stages: scope, subdomains,
DNS, ports, HTTP probing, crawling, JS analysis/secrets, parameters, fuzzing,
nuclei templates, and more, with 71 copy-paste commands.

## How to use
- Open `beacon.html` locally or the live site for the stage-by-stage tool list and commands.
- Pick tools per stage for the authorized target only. Respect program scope and rules:
  no live testing outside scope, no mainnet exploit execution, local/read-only analysis first.
- Do not install/run unknown binaries blindly; inspect each tool's repo first.
