# Runner Workflow

Use the wrapper script so the skill has one stable command entrypoint:

```powershell
$PWCLI = "C:\Users\LiamK01\Projects\ai-ops-kit\skills\uat-smoke-runner\scripts\playwright_cli.ps1"
```

## Prerequisite Check

Confirm the direct CLI exists before proposing any smoke commands:

```powershell
Get-Command playwright-cli
```

If the command is missing, stop and report the prerequisite instead of improvising another tool path.

## Standard Loop

Use the smallest loop that can prove the requested behavior:

```powershell
& $PWCLI open "<url>"
& $PWCLI snapshot
& $PWCLI click eX
& $PWCLI snapshot
& $PWCLI screenshot --output ".\skills\uat-smoke-runner\.playwright-cli\<run-id>\final.png"
```

Re-snapshot after navigation, modal changes, or any interaction that likely invalidates element refs.

## Session Handling

If the run benefits from a stable browser session, set `PLAYWRIGHT_CLI_SESSION` once before the first command:

```powershell
$env:PLAYWRIGHT_CLI_SESSION = "uat-smoke"
```

The wrapper injects `--session` automatically unless the command already includes it.

## Quick Examples

Initial readiness check:

```powershell
& $PWCLI open "<url>"
& $PWCLI snapshot
& $PWCLI screenshot --output ".\skills\uat-smoke-runner\.playwright-cli\<run-id>\initial.png"
```

Short fill-and-submit path:

```powershell
& $PWCLI open "<url>"
& $PWCLI snapshot
& $PWCLI fill eX "test value"
& $PWCLI click eY
& $PWCLI snapshot
```

## Guardrails

- Use explicit commands, not generated scripts or Playwright test files.
- Keep the path narrow enough that a single failure is easy to explain.
- Save screenshots and logs under one run directory.
- If refs go stale, snapshot again instead of guessing.
