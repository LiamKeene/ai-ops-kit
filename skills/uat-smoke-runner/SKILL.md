---
name: uat-smoke-runner
description: >-
  Run short headless browser smoke checks against a user-supplied UAT or test
  URL using playwright-cli, then return observable outcomes with screenshots
  and failure notes. Use when the user wants lightweight QA automation for a
  live environment, such as "smoke test this UAT URL", "validate this change in
  UAT", "click through this form in headless mode", or "check whether this page
  still works after the change". Do not use for repo discovery, existing test
  suite selection, code generation, long exploratory crawls, or framework setup.
---

# UAT Smoke Runner

## Execution Contract

Accept these inputs:

1. A target URL.
2. A short objective tied to the change or scenario.
3. Optional credentials, environment notes, or constraints.

Treat this skill as live-environment browser orchestration only.

- Use `playwright-cli` in headless mode.
- Treat `playwright-cli` as the required automation interface for this skill.
- If `playwright-cli` is unavailable, stop and report that prerequisite instead of switching to another tool.
- Perform only short, focused interactions that map directly to the requested scenario.
- Prefer one clear path over broad coverage.
- Capture evidence for each meaningful step.

Do not:

- Search the repository for Playwright tests.
- Generate Playwright specs or framework files.
- Add new application code.
- Substitute other browser automation tools or ad hoc frameworks for `playwright-cli`.
- Run broad site crawls or open-ended exploration.
- Guess hidden credentials or bypass access controls.

## Workflow

1. Confirm the URL and the exact smoke objective from the user request.
2. Check that `playwright-cli` is available in the environment before attempting execution.
3. Reduce the scenario to the smallest useful interaction path, usually 1 to 5 browser actions.
4. Run the smoke flow with `playwright-cli` in headless mode against the supplied URL.
5. Capture screenshots and note visible outcomes, navigation results, blocking errors, and obvious console or network failures when available from the runner.
6. Return a QA-style summary with pass/fail status, evidence, and any blockers.

If the runner command is missing, stop and report the missing prerequisite clearly.
If the environment requires credentials the user did not provide, stop and ask only for the minimum missing detail.

## Scenario Design Rules

Keep scenarios intentionally small.

- Focus on the specific changed behavior, not adjacent flows.
- Prefer deterministic steps such as page load, button click, field entry, submit, modal open, or confirmation message.
- Stop once the requested outcome is observed or the flow is blocked.
- If the request is too broad, narrow it to a smoke check and state the assumption.

Good examples:

- Open a UAT landing page and confirm the hero CTA is visible.
- Complete a short form and verify the success state appears.
- Open a quote flow, advance one or two steps, and verify the changed field behavior.
- Confirm a regression fix is observable after a click or submit action.

Bad examples:

- Crawl the entire site.
- Reverse engineer all app behavior from the URL.
- Build a reusable E2E suite.

## Evidence Contract

Always capture enough evidence for QA handoff.

- Save at least one screenshot for the initial page state.
- Save a screenshot for the final observed state or blocking failure.
- Include the exact URL used.
- Include the smoke objective used to scope the run.
- Record whether the flow passed, failed, or was blocked.

Use [evidence-contract.md](./references/evidence-contract.md) for the minimum evidence set and reporting shape.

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
- `EVIDENCE`: screenshots captured, key observed UI states, and any notable browser errors surfaced by the runner.
- `BLOCKERS`: missing credentials, environment outages, ambiguous instructions, or tool availability issues. Use `None` when there are no blockers.

## Resources

- Use [evidence-contract.md](./references/evidence-contract.md) to keep evidence collection and result reporting consistent.
