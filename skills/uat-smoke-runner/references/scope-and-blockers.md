# Scope And Blockers

Use this file when the user request is broad or when the UAT flow hits real-world friction.

## Scope Reduction

Reduce broad asks to one observable smoke objective:

- "Smoke test the whole site" becomes one landing-page readiness path.
- "Validate the quote journey" becomes one minimum-required-field submit path.
- "Check whether the form works" becomes fill the required fields and verify either success or the first blocker.

State the narrowed objective in the result instead of silently expanding coverage.

## Legitimate Blockers

Treat these as blockers, not failures:

- Missing credentials or MFA
- CAPTCHA or anti-bot gates
- Environment allowlists or VPN requirements
- Ambiguous success criteria
- Missing `playwright-cli`
- Broken page load that prevents the requested path from starting

## Failure vs Blocked

Use `FAIL` when the flow runs far enough to show the expected outcome did not happen.

Use `BLOCKED` when the flow cannot proceed meaningfully or cannot prove the requested behavior.

## Ask For The Minimum Missing Detail

If blocked, ask only for the missing item that unblocks the run, such as:

- the exact URL
- a test account
- the expected success state
- permission to use a credentialed environment
