# Quick Smoke

Use this scenario when the user wants a fast sanity check, visibility confirmation, or readiness signal.

## Scope

- Keep the path to 1 to 3 actions.
- Focus on page load, visible controls, a single click, or one simple state change.
- Stop as soon as the requested control or state is observed.

## Good Fits

- Confirm a CTA, modal, banner, or reCAPTCHA is visible.
- Verify a landing page loads and key content renders.
- Click one control and confirm the expected panel or state appears.

## Execution Notes

- Prefer the smallest deterministic interaction that proves readiness.
- Do not broaden into adjacent flows.
- If the user asks for something broad, reduce it to one quick smoke path and state that assumption in the result.
