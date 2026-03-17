# Form Submission Smoke

Use this scenario when the user asks to fill fields, submit a form, or advance through a short transactional flow.

## Scope

- Keep the path to roughly 3 to 5 actions where possible.
- Fill only the minimum required fields for the requested flow.
- Prefer deterministic input values and visible form controls.
- Stop when the expected post-submit state appears or the flow is blocked.

## Good Fits

- Complete a short quote or contact form and verify the next step appears.
- Populate required fields, submit, and confirm either success or the blocking state.

## Execution Notes

- Treat validation messages, anti-bot controls, credential prompts, and access restrictions as legitimate blockers.
- Do not turn the run into a full end-to-end walkthrough.
- If the user request is broad, reduce it to one narrow fill-and-submit path and state that assumption in the result.
