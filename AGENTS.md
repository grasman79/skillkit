# AGENTS.md

## Project Context & Workflow

- Read `.agents/project/rules.md` (if present), `.agents/project/projectbrief.md`, and `.agents/project/dev-context.md` before starting work. Track tasks in `.agents/project/tasks.md` and session history in `.agents/project/changelog.md`.
- If `.agents/project/.setup-complete` does not exist, run `.agents/skills/workflow/project-setup/SKILL.md`.
- Domain playbooks live in `.agents/skills/` (load on demand). Workflow commands: `/branch`, `/log`, `/wrap-up`, `/go-live`.
- Git flow: `feature/*` -> `staging` -> `main` (via PRs; never push directly to `staging` or `main`).
