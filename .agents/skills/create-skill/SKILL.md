---
name: create-skill
description: Create or revise an agent skill, or adopt a named skill from an upstream repository or registry.
---

# Create a skill

Decide whether the user wants the upstream skill, a skill we maintain, or research on a reference.

## Adopt an upstream skill

Use the supplied source and ref. Check for an existing install in the intended scope. If the source URL points to a skill directory, use that URL so the installer selects that copy.

Run `bunx skills add <source> --skill <name>` from the repository that manages the skills. Let the installer detect the agent. If you need to select a target, use the requested or current harness. Use `--global` for a requested personal install outside a managed skills repository. Verify the installed name, path, and lockfile entry when present. Read the installed `SKILL.md` and use it for the task. If installation fails, diagnose the error and report any remaining blocker.

## Write or revise a local skill

Follow the project's skill conventions and the [Agent Skills specification](https://agentskills.io/specification). Use any authoring or validation tools available in the current harness. Start with a real task the skill should handle and check the existing skills for overlap. Keep project-specific instructions in the project. When adapting a reference, carry over the useful decisions and checks. Validate the skill and resolve any links it relies on.

[Authoring playbook](https://github.com/cursor/plugins/blob/main/pstack/skills/poteto-mode/playbooks/authoring-a-skill.md) · [Skills CLI commands](https://github.com/vercel-labs/skills/blob/main/docs/commands.md)
