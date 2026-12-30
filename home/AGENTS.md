# AGENTS

- Use hyphens instead of em dashes. Keep replies direct and code comments short (why, not what).
- Never credit an AI agent, model, or bot as commit author, committer, or co-author; use my configured Git identity (`hub-ry`).
- Never manually edit `CHANGELOG.md` or auto-generated files.
- Prefer quality, simplicity, and maintainability over speed. Delete superseded prototypes and dead code as you add.
- Keep commits small and single-purpose. For bugs and invariants, write a failing test through the real boundary (HTTP/UI/CLI) first, watch it fail, then fix it.
- Verify every doc or README claim end-to-end before writing it.
- Localhost `POST` endpoints that mutate state or call paid APIs must check localhost `Host`, matching `Origin`, and `Content-Type: application/json`.
- Fix lint, test failures, and obvious UI issues when you see them.
- Workflow: Rex with whichever native LLM CLI fits (`claude`, `codex`, `agy`); Zed for hands-on editing.
- Web UI: use my `ry-components` skill (`~/github/components`, local registry at `http://127.0.0.1:4321`) so sites match my Plain HTML style.
- Writing: concrete details over stock phrasing; never invent facts, numbers, or sources. See `home/skills/human-writing/` for deeper edits.
