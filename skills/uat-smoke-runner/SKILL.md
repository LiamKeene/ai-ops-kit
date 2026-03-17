---
name: uat-smoke-runner
description: Run short headless browser smoke checks against a user-supplied UAT or test URL using playwright-cli, then return observable outcomes with screenshots and failure notes. Use when the user wants lightweight QA automation for a live environment, such as "smoke test this UAT URL", "validate this change in UAT", "click through this form in headless mode", or "check whether this page still works after the change". Do not use for repo discovery, existing test suite selection, code generation, long exploratory crawls, or framework setup.
---

# UAT Smoke Runner

Drive UAT smoke runs through the bundled PowerShell wrapper at `scripts/playwright_cli.ps1`.
Use this skill as CLI-first browser orchestration for short live-environment checks.

## Workflow

1. Confirm the URL and the exact smoke objective from the user request.
2. Check that `playwright-cli` is available in the environment before attempting execution.
3. Load only the reference files needed for the request:
   - Use [runner-workflow.md](./references/runner-workflow.md) for the command entrypoint and command patterns.
   - Use [quick-smoke.md](./references/quick-smoke.md) for visibility checks, sanity checks, and readiness checks.
   - Use [form-submission-smoke.md](./references/form-submission-smoke.md) when the user asks to fill fields, submit, or advance a short transactional flow.
   - Use [scope-and-blockers.md](./references/scope-and-blockers.md) when the request is broad or a blocker appears.
   - Use [evidence-contract.md](./references/evidence-contract.md) for artifact and reporting rules.
4. Set a single wrapper path and use it for every CLI call in the run.
5. Run the smoke flow with the wrapper in headless mode against the supplied URL.
6. Collect and report artifacts according to [evidence-contract.md](./references/evidence-contract.md).
7. Return a QA-style summary with pass/fail status, evidence, and blockers.

If the runner command is missing, stop and report the missing prerequisite clearly.
If the environment requires credentials the user did not provide, stop and ask only for the minimum missing detail.

## Non-Negotiables

- Treat this skill as live-environment browser orchestration only.
- Use the bundled wrapper for `playwright-cli` commands.
- Use `playwright-cli` in headless mode.
- If `playwright-cli` is unavailable, stop and report that prerequisite instead of switching to another tool.
- Prefer one clear path over broad coverage.
- Do not search the repository for Playwright tests or generate Playwright specs.
- Do not add application code or substitute other browser automation tools.
- Do not guess hidden credentials or bypass access controls.
- Re-snapshot when refs are stale instead of guessing.
- Keep artifacts for one run under one unique directory.

## Output Contract

Return sections in this order:

1. `TARGET`
2. `OBJECTIVE`
3. `RESULT`
4. `EVIDENCE`
5. `BLOCKERS`

Section requirements:

- `TARGET`: exact URL and any relevant environment notes.
- `OBJECTIVE`: one or two sentences describing the smoke path executed.
- `RESULT`: `PASS`, `FAIL`, or `BLOCKED`, followed by a short explanation of the observed outcome.
- `EVIDENCE`: screenshots, artifact paths, key observed UI states, and any notable browser errors surfaced by the runner.
- `BLOCKERS`: missing credentials, environment outages, ambiguous instructions, or tool availability issues. Use `None` when there are no blockers.

## Resources

- Use [runner-workflow.md](./references/runner-workflow.md) for wrapper usage and command patterns.
- Use [quick-smoke.md](./references/quick-smoke.md) for short visibility and readiness checks.
- Use [form-submission-smoke.md](./references/form-submission-smoke.md) for short fill-and-submit flows.
- Use [scope-and-blockers.md](./references/scope-and-blockers.md) for scoping broad requests and classifying blockers.
- Use [evidence-contract.md](./references/evidence-contract.md) to keep artifact handling and result reporting consistent.
