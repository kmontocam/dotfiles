---
name: no-prose
description: Audit agent instructions for duplication and rules that the project could enforce with code or checks. Use when asked to prune or verify agent guidance.
---

# No prose

Read the agent instructions in scope and the code or checks each rule refers to. For each rule, decide what already enforces it, what could enforce it, or what still requires judgment.

If the existing check fully covers the rule, remove the duplicate instruction. If a rule needs a new check, add it only when implementation is in scope. Prefer the narrowest existing place to enforce it. Run the check against a real violation and a valid case before removing the prose. Keep operational and safety constraints until a verified replacement covers them.

Keep rules that depend on judgment close to the task that needs them. If you cannot tell whether substantial guidance helps, compare shorter and fuller versions on the same representative tasks. Choose the grading criteria before running the comparison and grade the outputs without knowing which version produced them. For an audit, report what you found and which proposed checks or comparisons still need to run.

[Upstream no-prose skill](https://github.com/cursor/plugins/blob/main/pstack/skills/no-prose/SKILL.md)
