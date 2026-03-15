# Evidence Contract

Use this file to keep smoke-run outputs consistent and useful for QA handoff.

## Minimum Capture

Collect these artifacts unless blocked by the runner or environment:

1. Initial page screenshot after the first stable render.
2. Final state screenshot after the requested action path completes or fails.
3. The exact URL used for the run.
4. The exact smoke objective used to scope the run.

## What To Note

Record only observable outcomes:

- Page loaded or failed to load.
- Expected control was visible or missing.
- Click, input, or submit action succeeded or failed.
- Expected confirmation, navigation, or changed UI state appeared or did not appear.
- Any obvious browser-side error exposed by the runner, such as navigation failure, script crash, or repeated request failure.

Avoid speculative root-cause analysis unless the failure is directly evident.

## Result Labels

Use exactly one label:

- `PASS`: The requested smoke objective completed and the expected observable state appeared.
- `FAIL`: The flow executed far enough to verify that the expected outcome did not occur.
- `BLOCKED`: The run could not meaningfully proceed because of missing credentials, missing tooling, environment outage, access restrictions, or ambiguous instructions.

## Reporting Style

Keep the report short and concrete.

- Describe the action path in plain language.
- Mention the last confirmed successful step before a failure.
- Mention the screenshot names or locations if they were saved locally.
- If blocked, name the blocker and the minimum next input needed.
