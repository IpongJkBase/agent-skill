---
name: bug-bounty-hunt
description: Consolidated security bug bounty hunting playbook — gate first, local PoC only, report-only until user approves exact submission, odds and realistic payout before submitting.
---

Bug Bounty Hunt — one consolidated skill (no
duplicates)
Single canonical playbook for security bug bounty hunting in this workspace. Do NOT create a
second skill for the same hunt — extend this one. Past hunts live in ~/workspace/bounty/ ; this file
links them, it does not copy them.


Hard rules (never break)

    Report-only by default. Never submit anything to any program without the user's explicit
    decision for that exact report.
    Never create accounts with fake data. Fake data gets reports rejected and payouts blocked
    (Relay/Immunefi require KYC; Immunefi payouts need an invoice + KYC before payment).
    Never test on mainnet or any live network. All PoCs run locally
    (Hardhat/Foundry/ganache/anvil) against local contract copies.
    Never spend funds, never sign anything on a live chain.
    Never use, store, or repeat a private key or seed phrase the user sends. Same for passwords
    and verification codes: never ask for, accept, use, store, or repeat them.
    Gate before hunt, per bounty_eligibility_cost_gate : submission fee/deposit and any need
    for the user's own funds/volume must verify at zero on the official page/form before a
    program is called free or hunted deep. KYC/IDV is allowed since 2026-12-19 (user: "kyc gpp
    asal fee submit gratis") but must be stated up front with its stage (join vs submit vs payout);
    the user completes KYC himself, never share his ID data in chat. A bug must be real with a
    proven local PoC — never submit weak findings for volume.
    Before any submission, tell the user the acceptance/win odds in percent plus a realistic
    payout range; submit only on their explicit approval for that exact report. Routes: email, form,
    BugRap, GitHub private vulnerability reporting, HackerOne. For email routes, first verify the
    recipient address is official and its MX is alive, so reports do not bounce.
    A "no credible finding" result is a valid outcome — say it plainly.


Workflow

 1. Gate + verify the program live first. Run bounty_eligibility_cost_gate , then read the
    program page (Immunefi, Cantina, Bugcrowd/HackerOne, BugRap, or the project's own page)
    and extract: exact in-scope assets (repos + commit), out-of-scope rules, severity definitions,
    reward table, PoC requirement, payout currency, KYC rules, submission route. Do not trust a
    listing page's summary alone — the program page decides.
 2. Clone the in-scope repos locally under ~/workspace/bounty/<program>/ . Note: git clone
    is blocked in this VM — fetch tarballs via codeload
   ( https://codeload.github.com/<org>/<repo>/tar.gz/<ref> ) instead. For deployed contracts,
   verify the deployed source/bytecode actually matches the repo commit under review (HEAD ≠
   deployed is a classic wasted hunt); note any mismatch in REPORT.md.
 3. Coverage ledger before hunting. Map the target into units (contracts/modules/routes ×
   trust boundary × bug class) and keep a ledger in the program workspace: unit,
   reviewer/agent, status (unchecked / checked-clean / candidate), notes. Update it as work
   proceeds so no surface is skipped and parallel agents do not redo each other's units. Funds
   at risk first: bridge and staking contracts hold the most funds, so they pay the Critical tier.
   Review tracks: bridge/message validation, staking/accounting, token migration, upgrade
   proxies, access control, signatures.
 4. Start from entry points. List every entry point that changes state or accepts untrusted input
   (external/public functions, HTTP routes, message handlers, deserializers, signing/verification
   endpoints), then trace each one to its sinks (state writes, transfers, external calls, HTML
   rendering, CPU-heavy verification). Bugs live on those paths, not in dead code.
 5. Adversarially verify every candidate (fp-check). Before a PoC counts as passing, try to
   refute the finding: is there a guard upstream, is it out of scope, already disclosed/known
   issue, by-design, unreachable in the deployed config, or only exploitable by a party who can
   already do worse? Check advisories/GHSA/changelogs for duplicates. Record the refutation
   attempt and its outcome; only survivors go to the user. Status each lead: confirmed / needs-
   validation / rejected.
 6. Verify survivors with a local PoC. A code-only argument is not enough — every severity
   needs a runnable local proof, plus a short economic model of impact (who loses what, how
   much, under which conditions) before claiming a severity.
 7. Write REPORT.md in the program workspace: gate result, scope as verified, repos reviewed
   (with commit hashes), coverage ledger summary, each finding with severity estimate,
   confidence % (separate from severity), prerequisites, PoC status, and fix, plus an explicit
   coverage-limits section (what was NOT checked), disproved leads with reasons, and a draft
   submission report for any confirmed finding (title, severity, impact, PoC steps, suggested fix).
   Tag findings with stable taxonomy IDs where they exist (SCSVS for contracts, versioned WSTG
   IDs for web2, SOL-0XX-style IDs for Solana) so triagers see the methodology and duplicates
   are easier to spot. Before drafting, run the do-not-submit filter: self-XSS, logout CSRF, missing
   headers alone, and theoretical-only attacks default to skip unless chained impact is proven;
   calibrate the realistic payout against disclosed reports of the same class/program when
   available.
 8. Present odds, submit only on the user's decision. Give acceptance odds in percent +
   realistic payout range first, then submit through the program's own channel (email with MX-
   verified recipient, form, BugRap, GitHub PVR, HackerOne) only after explicit approval. Payout
   goes to the user's real address; KYC is theirs to complete.


Knowledge areas (deduplicated — each appears once)
 1. Solidity + EVM semantics — reentrancy, checks-effects-interactions, access control
   (Ownable/roles), integer math, delegatecall/proxy (UUPS/transparent/beacon), signatures
   (ECDSA, EIP-712, malleability), msg.sender vs tx.origin , gas/DoS vectors. Material:
   https://docs.soliditylang.org — https://github.com/ethereum/solidity

 2. Classic vulnerability classes — SWC Registry (all 36 classes). Material: https://swcregistry.io

 3. Bridge & staking logic — exit proofs / Merkle-Patricia tries, checkpoint submission, validator
   sets, slashing, reward accounting, token migration (e.g. MATIC→POL). Material: program
   repos themselves + https://docs.polygon.technology

 4. Secure patterns & checklists — OpenZeppelin contracts (what "correct" looks like),
   Secureum audit checklist. Material: https://github.com/OpenZeppelin/openzeppelin-contracts
   — https://secureum.substack.com (audit 101 series)

 5. Static analysis + fuzzing — Slither (detectors + printers), Foundry fuzz/invariant tests,
   Echidna concepts. Material: https://github.com/crytic/slither —
   https://book.getfoundry.sh/forge/fuzz-testing

 6. Local PoC engineering — Hardhat/Foundry local chains, forking is NOT available for live-
   state tests here (no live testing); build the harness from the repo's own tests. Ganache/anvil
   for quick chains. Material: https://hardhat.org/docs — https://book.getfoundry.sh

 7. Appsec / agent-security track (for programs like Meta's Muse bounty) — sandbox escape,
   privilege escalation, egress/DNS exfiltration, prompt injection with a real outcome (injection
   alone is not eligible), secret handling. Test only in your own sandbox, never against other
   people's accounts. Material: https://bugbounty.meta.com — program page per target

 8. Report writing & severity — impact-first, reproducible steps, exact revert strings/values,
   suggested fix, CVSS-style reasoning where the program uses it. Immunefi severity: Critical =
   direct funds at risk.

 9. Platform rules — Immunefi (PoC always required, KYC + invoice), Cantina (PoC required for
   all reports, no mainnet testing), direct-email programs (Safe: plain-text email, no
   attachments/links; Across: email, no KYC stated), Bugcrowd/HackerOne (program-specific
   scopes), BugRap and GitHub PVR (check the repo actually enabled private reporting; PVR is
   rate-limited per reporter).

10. Web2 playbook per class (web/SDK targets, check per class, local PoC only — never scan or
   probe live targets beyond program scope): XSS/HTML injection (incl. display-name/header
   interpolation into compose/render), IDOR/broken access control, SSRF, auth/session flaws,
   JWT/OAuth/SAML mistakes, file upload, GraphQL authorization, CORS/CSRF, race conditions,
   business-logic abuse, request smuggling, SSTI/XXE. Do-not-report discipline: self-XSS, missing
   headers alone, clickjacking on non-sensitive pages, and other classes triagers routinely close
   as informational are not findings unless chained to real impact. Chaining: look for
   combinations that raise severity (e.g. open redirect + OAuth, low-privilege IDOR + sensitive
   action) and prove the full chain.

11. Non-EVM checklist (main checks only; deepen per target): Solana — arbitrary CPI, PDA
   seed/bump validation, missing signer or ownership checks, sysvar/account spoofing, account
   data not revalidated after CPI. Cairo/Starknet — felt252 arithmetic overflow, L1↔L2 message
   validation, address conversion, signature replay. Cosmos — consensus-critical panics/halts,
   state divergence, IBC packet validation, module account permissions. TON — integer-as-
   boolean, fake jetton contracts, unchecked forward amount/gas, bounce handling.

12. DeFi checklist per protocol type — lending (oracle, liquidation, bad-debt), AMM/DEX
   (invariant, fee accounting, hooks), perps (funding, mark price, liquidation PnL), vaults/ERC-
   4626 (share inflation, donation), bridges/MPC (message proof, signer set, replay), restaking,
   options/prediction markets, Safe modules. For each: identify the accounting invariant, who
   can break it, and model the money flow (shares/liquidation P&L) before rating severity; verify
   deployed source matches the reviewed repo.

13. Taxonomy IDs, feature-first web2, signature payload anatomy (adapted 2026-12-19, see
   REFERENCES-2026-12-19.md §9): tag contract findings with SCSVS requirement IDs, web2
   findings with versioned WSTG scenario IDs, Solana findings with SOL-0XX-style IDs. For web2
   targets, route by feature (sign-up, password reset, MFA, OAuth, race conditions, account
   takeover) before CWE class. For wallet/dApp signing, dissect the exact payload being signed
   per vector (EIP-2612 permit, Permit2, approve/setApprovalForAll, EIP-3009, EIP-7702
   delegation, Seaport, eth_sign, ERC-1271): spender, value, deadline, domain separator, chainId
   — a finding counts only when a local PoC proves a third party can relay or abuse the
   signature. Non-EVM gates: TON hunts start from a message-flow diagram with
   bounce/partial-execution scenarios; Cosmos hunts check the target's cosmwasm-
   std/wasmvm versions against CosmWasm CWA advisories first (bug in an unsupported
   version ≈ skip); Solana PoCs follow the insecure/secure pair pattern (test fails on insecure,
   passes with constraints added).

14. Web2 class routing (hunterkit, installed 2026-12-21) — for a focused web2 hunt, route by
   bug class to the matching reference in references/hunterkit/<class>/SKILL.md (access-
   control, ato, business-logic, cloud, cmd-injection, fuzzing, graphql, info-leak, jwt, known-cves,
   llm-security, oauth, open-redirect, osint, param-pollution, race, recon, report, request-
   smuggling, sqli, ssrf, ssti, upload-traversal, xss, xxe; router: hunt/ ). Read
    references/hunterkit/SAFETY-OVERRIDE.md first: hard rules above win over every class file,
   scripts were deliberately not installed, and live scanning/probing steps need in-scope
   program + $0 fee gate

       own-account/local + explicit user approval for that exact test.


Adapted patterns & attribution (2026-12-19)
Patterns above were adapted in our own words from public agent-skill repos reviewed 2026-12-19
(full assessment: ~/workspace/bounty/SKILLS-GITHUB-2026-12-19.md ). Nothing was installed and
no external script was run; do not download or execute code from these repos as part of a hunt
without a separate per-repo review.

    Web2 class-routing references installed markdown-only 2026-12-21 (26 SKILL.md + LICENSE,
    scripts/evals excluded after per-repo review; review: ~/workspace/bounty/skill-aman-
    20261221/REPORT.md ): fennih/hunterkit (MIT) — https://github.com/fennih/hunterkit

    Coverage ledger + adversarial verifier: cloudflare/security-audit-skill (MIT) —
    https://github.com/cloudflare/security-audit-skill
    Entry-point analysis, fp-check, non-EVM scanner checklists: trailofbits/skills (CC-BY-SA-4.0) —
    https://github.com/trailofbits/skills
    Web2 per-class playbook, do-not-report, chaining: elementalsouls/Claude-BugHunter (MIT /
    CC BY 4.0 content) and shaniidev/bug-reaper (MIT) — reference only, our scope gate decides.
    DeFi per-protocol checklist: mariano-aguero/solidity-security-audit-skill (MIT). Deployed-
    source verification + economic modeling: caballian/evm-security-hunter (MIT).
    Taxonomy-ID tagging + feature-first web2 routing + signature payload anatomy + finding
    confidence/coverage-limits format (2026-12-19, patterns paraphrased, no text/code copied):
    ComposableSecurity/SCSVS (CC BY-SA 4.0 per README), OWASP/wstg +
    OWASP/CheatSheetSeries (CC-BY-SA-4.0), KathanP19/HowToHunt (GPL-3.0), Pbuddy0/ web3-
    drainer-anatomy (CC BY-NC-SA 4.0 per README), coral-xyz/ sealevel-attacks +
    Copenhagen0x/solana-security-standard + PositiveSecurity/ton-audit-guide +
    CosmWasm/advisories (licenses unverified — read-only reference), mariano-aguero/ cairo-
    starknet-security-cheatsheet (MIT), ZephrFish/ BugBountyTemplates (Apache-2.0),
    ajaysenr/HackerOne-Disclosed-Reports (license unverified — internal research only), zrack/
    security-audit-skill (MIT). Full assessment + rejected list: ~/workspace/bounty/REFERENCES-
    2026-12-19.md §9.



Tooling inventory in this VM (verified 2026-12-19, smoke-
tested)

Have: node v24, npm, python3.12, git, curl. Local analysis only — never scan/probe live targets
with these beyond program scope.

    Foundry 1.9.0 (forge/cast/anvil/chisel): ~/.foundry/bin/ . Note: Foundry ≥1.8 has forge test
    --symbolic (preview, needs z3 on PATH) — try that before heavier symbolic tools.

    Slither 0.11.6 + Semgrep 1.190.0 + Halmos 0.3.3: venv ~/.venvs/bugbounty/bin/ (system pip
    is PEP 668-locked). Semgrep: always --metrics=off --disable-version-check , prefer pinned
    local rules over --config auto for sensitive targets; official rules are under Semgrep Rules
    License v1.0 (internal use, no redistribution). Halmos is pre-1.0/stale — set solver timeout + -
    -solver-max-memory , one test at a time (RAM ~8GB).
  solc 0.8.20 via solc-select (same venv); install other versions with solc-select install
  <version> as a hunt needs them.

  Echidna 2.4.0, Medusa 1.5.1, gitleaks 8.30.1, osv-scanner 2.8.0: official release binaries in
   ~/workspace/tools/bin/ , SHA-256 verified at install. Fuzzers are CPU/RAM hungry: cap
  workers (2–4) and test limits. osv-scanner online mode sends dependency names/ versions to
  osv.dev — dependency findings are often out-of-scope/ duplicate in bounties, triage only.
  Wake 5.0.0 (eth-wake): separate venv ~/.venvs/wake/bin/wake — second-opinion static
  detectors (Aderyn replacement) + Python fuzz harness. Downloads solc versions on first use.
  solhint 6.2.5: ~/workspace/tools/node_modules/.bin/solhint (needs .solhint.json ); mostly
  style noise vs Slither — optional.
  Hardhat: per-project via npm i -D hardhat .
  Do NOT install: Aderyn (archived Nov 2026, binaries pulled), Mythril (frozen 2024, fragile on
  Python 3.12), Brownie (unmaintained), Certora cloud (uploads target source + API key),
  CodeQL (~1GB, OSI-only license, heavy) until a specific need appears.


Past hunts (reference, do not duplicate)

  Safe + Across (2026-11-16): no credible finding. ~/workspace/bounty/safe-modules-
  allowances/ , ~/workspace/bounty/across-contracts-hubpool/ , ~/workspace/bounty/across-
  contracts-spokepool/

  Meta Muse sandbox hunt (2026-11-16): no credible finding.
   ~/workspace/bounty/muse/REPORT.md

  Polygon (2026-11-18): Medium exit-ID collision CONFIRMED with local execution PoC (first exit
  ok, second reverts, funds locked); Low stale signer mapping confirmed. Nothing submitted
  yet. ~/workspace/bounty/polygon/REPORT.md , PoC ~/workspace/bounty/polygon/poc-c1/
  Ranked next if the hunt continues: Relay (best entry point), then Across re-check on new code,
  then new Immunefi programs.

## References (installed 2026-12-22 from user PDFs)

- references/LEARNING-2026-12-19.md
- references/REFERENCES-2026-12-19.md
