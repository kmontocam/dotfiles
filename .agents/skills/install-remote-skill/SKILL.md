---
name: install-remote-skill
description: Install and use an upstream skill when the user asks for a named skill from a remote repository or registry.
---

# Install a remote skill

When the user asks to adopt or use a remote skill, use the upstream package. A link supplied for research or inspiration is evidence to read.

1. Identify the skill name, source, and requested scope. Check for an existing installation. Use the project's scope and package conventions when the user leaves scope open. Preserve a ref the user specifies.
2. Run `bunx skills add <source> --skill <name> --agent codex --yes` in the target repository. Use `--global` when the user requests a personal installation that belongs outside a managed skills repository. Keep any lockfile changes the installer produces for the requested skills.
3. Confirm the installer put the skill in the intended scope. Read the installed `SKILL.md` and the resources needed for the task, then apply it. If installation fails, diagnose the error and report any remaining blocker.

Write a local adaptation when the user asks for one. Keep it separate from the installed upstream package.

[Skills CLI commands](https://github.com/vercel-labs/skills/blob/main/docs/commands.md)
