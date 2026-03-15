---
name: qa-context-pack
description: >-
  Investigate one software change for QA and produce a short validation brief:
  behavior summary, top test focus areas, regression risks, and existing
  Jira/PR/CI evidence. Use when the user asks how QA should test a specific
  commit, PR, ticket, or repo-qualified SHA; what should be validated for a
  change; what regression risks exist; or what review, Jira, or CI evidence
  matters to QA. Trigger on prompts such as "how should QA test 55d3e726",
  "QA impact for LDOS-971", "what should I validate for this PR", or "test
  scenarios for this commit". Do not use for generic repo history or purely
  code-level developer investigation.
---

# QA Context Pack

## Input Resolution Contract

Accept any of these anchors:

1. Commit SHA or git ref.
2. Pull request number or URL.
3. File path with optional line number.
4. Ticket key when commit linkage is available.
5. Conversational reference to a previously discussed change when context is clear.

Before building the QA pack, resolve the request to exactly one commit.
Prefer a direct SHA or ref when available; use other anchors only to resolve the commit.
Apply precedence and ambiguity handling from `references/input-resolution.md`.

- If multiple commits match, ask the user to choose.
- If no commit can be resolved, ask for one concrete anchor.

## Workflow

1. Resolve and validate the target commit from the provided anchor.
2. Collect raw commit, diff, issue, PR, and CI context using `scripts/commit_context_pack.sh`.
3. Translate implementation details into behavior changes and QA-impact language.
4. Identify impacted surfaces, dependencies, brands, environments, and edge conditions.
5. Build a short QA brief that explains what changed, why it matters, what QA should test first, and any important caveats.
6. Surface missing evidence and unresolved questions explicitly, but keep the final output compact.
7. Before finalizing, remove implementation references and rewrite every point in tester-facing language unless the user explicitly asked for code detail.

## Output Contract

Return sections in this exact order:

1. `CHANGE`
2. `QA FOCUS`
3. `WATCHOUTS`
4. `EVIDENCE`

Do not rename these sections.
Do not add extra sections.
Do not omit a section unless the user explicitly asks for a different format.
Do not add introductory or closing prose outside these four sections.
If information is missing, write `Unavailable: <reason>` inside the relevant section rather than creating a new section.

Required fields:

- `CHANGE`: resolved commit SHA, plain-language summary of what changed and why.
- `QA FOCUS`: the 3-5 highest-value validation checks, written as concrete scenarios.
- `WATCHOUTS`: caveats, unchanged areas, edge cases, or subtle implementation details QA should not miss.
- `EVIDENCE`: Jira status/summary, PR review signals, CI/build outcomes, and any explicit `Unavailable: <reason>` placeholders.

Expected content by section:

- `QA FOCUS`: prefer executable pass/fail checks over generic advice.
- `WATCHOUTS`: include important non-obvious details such as implicit assumptions in code, intentionally unchanged behavior, or missing guards.

Language rules for all sections:

- Do not mention function names, parameter lists, variable names, files, or line-level implementation details unless the user explicitly asks for code details.
- Rewrite technical causes as observable behavior or test risk.
- Prefer "start-date options stop at 29 March" over code-centric explanations.
- Do not include code symbols or identifiers such as `()`, `brandId`, file extensions, paths, or line numbers in normal QA output.
- Prefer business or tester terms like "RSPCA flow", "PrimePet journey", "policy start-date options", and "payment date step".
- If a technical detail only helps explain implementation and not test behavior, omit it.
- Good: "PrimePet should follow the same cutoff behavior as RSPCA."
- Bad: "brandId 10 is handled in petStpController.js:13."
- Good: "Shared date-selection behavior may affect payment-date options."
- Bad: "The helper signature changed and parameter order could break callers."
- Never include file paths, internal ids, globals, function names, signatures, parameter order, or line numbers in normal QA output.
- If a risk is only explainable through code structure, restate it as an observable failure mode or user-facing test risk.
- Perform a final wording pass: replace implementation references with tester language before answering.

When evidence is unavailable, continue and state that clearly.
Keep the final answer concise. Prefer 4 sections total and avoid exhaustive matrices unless the user explicitly asks for depth.

Use this exact output shape:

```text
CHANGE
<1 short paragraph explaining what changed and why>

QA FOCUS
- <check 1>
- <check 2>
- <check 3>

WATCHOUTS
- <watchout 1>
- <watchout 2>

EVIDENCE
- Jira: <status or Unavailable: reason>
- PR: <status or Unavailable: reason>
- CI: <status or Unavailable: reason>
```

Formatting rules:

- Use plain section headers exactly as written above, not markdown headings like `## CHANGE`.
- Keep `CHANGE` to one short paragraph.
- Keep `QA FOCUS` to 3-5 bullets.
- Keep `WATCHOUTS` to 2-4 bullets.
- Keep `EVIDENCE` to 2-4 bullets.
- Do not create sections such as `QA SUMMARY`, `IMPACTED AREAS`, `TEST SCENARIOS`, `REGRESSION RISKS`, `KNOWN EVIDENCE`, or `OPEN QUESTIONS`.

## QA Heuristics

Use `references/qa-test-heuristics.md` to expand code changes into QA coverage ideas.
Bias toward concrete checks the tester can execute quickly.

- Prefer boundary conditions when dates, counts, limits, feature flags, or eligibility rules change.
- Prefer brand, product, environment, or role segmentation when the diff branches on ids or config.
- Prefer regression checks around reused helper functions or shared validation logic.
- Convert technical conditions into observable outcomes wherever possible.
- Default to the smallest useful set of scenarios for demos: usually 3-5 checks.
- Preserve the "why" behind the change when Jira, PR, or commit message context makes it clear.
- Avoid code-level phrasing in the final QA brief unless the user explicitly asks for implementation detail.

## Resources

- Use `scripts/commit_context_pack.sh` as the raw context collector.
- Use `scripts/providers/` for issue, PR, and CI enrichment.
- Use `references/input-resolution.md` for exact anchor precedence and fallback prompts.
- Use `references/provider-adapters.md` for provider selection and contract details.
- Use `references/jira-mcp-integration.md` when configuring Jira enrichment.
- Use `references/pr-ci-mcp-integration.md` when configuring PR and CI enrichment.
- Use `references/qa-test-heuristics.md` when building test focus, risks, and evidence.
