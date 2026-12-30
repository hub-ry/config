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
- Delete as you add. Retire superseded prototypes, dead flags, and unused scripts as soon as a cleaner design wins instead of letting them pile up.
- Keep commits small and single-purpose: one fix, invariant, or refactor per commit rather than giant multi-feature dumps.
- When doing bug fixes or locking down invariants, start red -> green: write a failing test through the real user boundary (HTTP, UI, or CLI - not straight to the DB), watch it fail, then fix it.
- Verify every README or doc claim end-to-end before writing it: never claim a feature, metric, or audit field is logged until the frontend, backend, and storage layers all send and persist it together.
- Protect localhost servers by default: any local `POST` endpoint that mutates state or triggers paid APIs must enforce localhost `Host`, matching `Origin`, and `Content-Type: application/json`.
- Protect data and evaluation hygiene: never mix already-voted training rows into live recommendations, use out-of-fold scores for stacking or archived training rows, use uniform-random presentation order for blind evals, and write generated caches/artifacts atomically (`temp -> fsync -> os.replace`).
- When end-to-end testing a product, be picky about the UI you see and be obsessed with pixel perfection.
  If something clearly looks off, even if it is not directly related to what you are doing, try to get it fixed along the way.
- Apply that same high standard to engineering excellence: lint, test failures, and test flakiness.
  If you see one, even if it is not caused by what you are working on right now, still get it fixed.

## Local workflow

- Use Rex with whichever native LLM CLI fits the task (`claude`, `codex`, `agy`) for fast coding sessions, and Zed for slower, hands-on editing. Use Rex's CLI (`rex`) to manage sessions, tabs, and panes.
- For macOS desktop tasks, inspect tool schemas first, use fresh screenshots or accessibility snapshots, and verify each action. Focus the intended window before typing and use foreground delivery. Check the result before retrying an uncertain action.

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
