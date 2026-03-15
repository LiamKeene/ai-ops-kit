# QA Test Heuristics

Use this reference when turning a change into a QA validation plan.

## Translate Code Into Testable Behavior

- Identify the user-visible outcome first: what can a tester observe changing?
- Map helper-function changes to every flow that depends on that helper.
- Convert branch conditions into scenario dimensions: brand, channel, role, date, product, state, or feature flag.
- Prefer checks that validate both the changed path and at least one unchanged path.

## Scenario Categories

Always consider these categories and include only the ones that are relevant:

1. Happy path.
2. Boundary conditions.
3. Negative or invalid input.
4. Regression around adjacent logic touched in the diff.
5. Cross-brand, cross-product, or cross-environment behavior.
6. Integration evidence from Jira, PR comments, and CI failures.

## Date And Rules Changes

When the change involves dates, limits, or eligibility:

- Test the day before, the exact cutoff, and the day after.
- Check timezone-sensitive behavior if dates are displayed or persisted.
- Confirm unaffected brands or products still follow the old rule.
- Re-test downstream steps that depend on the selected date or eligibility result.

## Output Guidance

- Write scenarios as actions and expected outcomes.
- Prefer "Validate X by doing Y and expect Z" over abstract advice.
- Call out blockers and assumptions separately from executable tests.
- Keep demo outputs tight: usually one short paragraph for change summary, then 3-5 checks, then only the highest-signal caveats and evidence.
- Preserve intent when known: explain why the change exists, not just what the code now does.
- Do not mention function names, method signatures, variable names, or file paths in the QA brief unless the user explicitly asks for code detail.
- Rewrite implementation facts into tester-facing language such as observable behavior, scope, environment dependence, or pass/fail risk.
- Avoid identifiers and source references in normal QA output: no `brandId`, no file names, no line numbers, no call signatures.
- Prefer tester-facing rewrites:
  - "affected brands" instead of internal ids
  - "date options stop at the cutoff" instead of helper logic
  - "shared date behavior may affect payment dates" instead of refactor details
- Before answering, do a cleanup pass and remove remaining implementation references unless the user explicitly asked for technical detail.
- If you find yourself writing about files, methods, signatures, globals, or ids, rewrite that point as user-visible scope, expected behavior, or regression risk.
- Follow the exact section contract from `SKILL.md`.
- Do not invent replacement headings such as `QA SUMMARY`, `IMPACTED AREAS`, or `REGRESSION RISKS`.
- If a point does not fit one of the four allowed sections, fold it into `WATCHOUTS` or `EVIDENCE`.
