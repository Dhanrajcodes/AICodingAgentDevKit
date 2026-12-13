# Changelog

All notable changes to the kit. Versions follow [Semantic Versioning](https://semver.org): a major bump means an update may need manual steps (see `docs/updating.md`).

## [1.1.0] - 2026-12-13

Malware and compromise defence. Agents now look for malicious code before trusting it, stop on what they find, and the doctor notices tampering.

- **Rulebook:** new hard rules SR-21 to SR-24. Outside code is untrusted until read. Code showing an indicator of compromise is quarantined, never run. Changes to execution surfaces (install scripts, hooks, CI, editor tasks, agent settings, instruction files) are read line by line. Suspected compromise follows incident steps. New stop-and-ask triggers and a seventh release-gate item.
- **New checklist** `security/checklists/malware-indicators.md`: auto-run surfaces, obfuscation, network reach-outs, credential and wallet theft, persistence, suspicious dependencies and attacks aimed at the agent, drawn from recent real incidents.
- **New playbook** `playbooks/threat-scan.md`: when to scan, ready-to-run search commands for POSIX shell and PowerShell, dependency checks, triage, quarantine, reporting and an incident procedure.
- **Doctor:** new `kit-integrity` check (every `.agentkit/` file against the shipped `MANIFEST.sha256`, ignoring line endings) and `autorun-tasks` check (VS Code tasks that run on folder open). `no-hidden-unicode` now covers agent instruction files anywhere up to four levels deep: nested `AGENTS.md`/`CLAUDE.md`/`GEMINI.md`, `.cursor/`, `.claude/`, `.github/`, `.vscode/`, `.devcontainer/`, `.cursorrules`, `.windsurfrules`, `.clinerules`, `*.mdc`.
- **Entry file:** the kit block gains a short "treat code from outside as possibly hostile" section and a rule against turning on auto-run or auto-approve modes unasked. Ring 0 grows from about 5.7 KB to 6.7 KB.
- Session start, review, security review, supply-chain and AI-workflow guidance now point at the threat scan.

## [1.0.0] - 2026-11-10

First release.

- **Entry and memory:** `AGENTS.md` with a managed kit block plus a project section; `CLAUDE.md` and `GEMINI.md` import stubs; project memory in `docs/agent/` (STATUS, append-only LOG, decisions index plus records, open questions, plans with trackers, research).
- **Rules:** working, context economy, truthfulness, research, engineering, frontend/UI, backend, security and privacy, writing.
- **Playbooks:** session start, handoff, plan and track (quick, small and feature tiers), log a decision, research, definition of done, edge cases, bugfix, review, adopt, compact, security review.
- **Security rulebook:** hard rules SR-01 to SR-20, owner-only waivers, a production release gate, and 13 checklists covering classic web security and AI-era risks.
- **Installers:** `install.sh` (POSIX) and `install.ps1` (PowerShell 5.1 and 7) with identical behaviour, plus `INSTALL.md` for agent-run installs. Re-running is the update.
- **Doctor** (`doctor.sh`, `doctor.ps1`): token budgets, stale status, tracker discipline, stubs and markers, secrets, unignored `.env` files, hidden Unicode.
- **Docs:** README, architecture, getting started, security, customizing, updating, adopting, token budget, tool support, FAQ, sample workspace.
- **CI:** bash on Ubuntu and macOS, ShellCheck, PowerShell 5.1 and 7 on Windows, fresh-install doctor gate.
