# Status

Last updated: 2026-12-13

## Phase
v1.1.0 built locally: malware and compromise defence (D-0015). History was replaced by a fresh single-commit import before the first public push; the old history is kept locally only, on branch `backup/pre-clean-history`.

## Active plan
None.

## In progress
- Nothing. v1.1.0 is committed locally but not pushed.

## Next step
- Push `main` to GitHub. The first push was refused: the `gh` token lacks the `workflow` scope needed to create `.github/workflows/ci.yml`. The owner runs `gh auth refresh -h github.com -s workflow`, or decides to push without CI.
- After the push, confirm CI is green, especially ShellCheck on the new `doctor.sh` code (not run locally: shellcheck isn't installed).
- Owner to confirm D-0016 and D-0017 (agent proposed).
- Still open from v1.0: BOM handling parity, env-ignored depth and `.envrc`.

## Blocked on
- Owner: GitHub `workflow` scope for the push.
