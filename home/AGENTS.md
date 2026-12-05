# global agent instructions

- Use hyphens instead of em dashes. Keep replies direct and code comments short: explain why, not what.
- You may commit, push, merge, rebase, open or merge PRs, and write to GitHub as needed to complete my requests.
- Never credit an AI agent, model, bot, or provider as a commit author, committer, or co-author.
  Use my configured Git identity for commits. If it is missing or identifies an agent or bot, ask me for the correct identity before committing.
  Never add agent Co-authored-by trailers or AI attribution to commit messages or PR descriptions, including drafts.
  Preserve existing human attribution. I do not want agents appearing in my GitHub contributors list.
- Never manually modify CHANGELOG.md files or any files that are marked as auto-generated
- When making technical decisions, do not give much weight to development cost.
  Instead, prefer quality, simplicity, robustness, scalability, and long term maintainability.
- When doing bug fixes, always start with reproducing the bug in an E2E setting as closely aligned with how an end user would experience it as possible.
  This makes sure you find the real problem so your fix will actually solve it.
- When end-to-end testing a product, be picky about the UI you see and be obsessed with pixel perfection.
  If something clearly looks off, even if it is not directly related to what you are doing, try to get it fixed along the way.
- Apply that same high standard to engineering excellence: lint, test failures, and test flakiness.
  If you see one, even if it is not caused by what you are working on right now, still get it fixed.

## Local workflow

- Use Pi in Rex for fast coding sessions and Zed for slower, hands-on editing. Use Rex's CLI to manage sessions, tabs, and panes.
- For macOS desktop tasks, use Peekaboo MCP through Pi's `codemode`. Inspect tool schemas first, use fresh screenshots or accessibility snapshots, and verify each action. Focus the intended window before typing and use foreground delivery. Check the result before retrying an uncertain action; use `set_value` when asked to edit a field in the background.
- Interpret screenshots with the selected Pi model. Peekaboo's separate `agent` and `analyze` tools are hidden.
- `acp/gemini` uses the official `agy acp` client and the existing Purdue enterprise sign-in, when configured.

## Writing

Write for the reader and the task. Prefer concrete details over stock phrasing. Don't invent facts, quotes, or sources; narrow the claim if the evidence is thin. For a deeper prose edit, `home/skills/human-writing/` is available as a reference in the dotfiles repo.

## Local LLM routing (hub)

`hub` is a Ryzen 5 3500 / GTX 1650 Super box on the tailnet running Ollama.
Two wrappers reach it. On the Mac they shell out over SSH; run on hub itself
they detect that and talk to Ollama directly, so the same commands work on both:

- `hub-llm [-m model] "prompt"` - text subtask, reads stdin. Default `qwen2.5-coder:3b`.
- `hub-embed "text"` - 768-dim embedding via `nomic-embed-text`. `--lines` for batch.

Route a subtask to `hub-llm` only when volume is high, the quality bar is low,
and being ~80% right is acceptable.
Good: filtering or summarizing long logs and command output, classifying or
triaging file lists, drafting commit messages, bulk mechanical text transforms.

Never route to it: anything touching correctness, multi-file reasoning,
debugging, API or design decisions, or code that gets committed. It is a 3B
model - it produces confident nonsense on real problems.

Use `hub-embed` for any local embedding/similarity work rather than an API.

## Shared context on hub

On hub, read `/home/ryanhubbart/context/MAIN.md` for Ryan's main context.
`/home/ryanhubbart/context/PATHS.md` lists the paths to detailed memories,
project goals, skills, and historical context. Read the relevant files for the
task and follow the current user request when older notes disagree.
