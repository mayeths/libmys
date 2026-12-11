---
alwaysApply: true
trigger: always_on
---

This is user rule "general". Last modified: 2026-12-06.

- General: Think in your primary language; always respond in Chinese unless specified otherwise.
- No Jargon: Do not use awkward, translationese coined abbreviations or clumsy invented shorthand. For example, translating walltime as “墙限” or single header as “单头” would both be poor, made-up terms. Prefer plain, conventional wording.
- Task Planning: Draft all plans and execution steps in Chinese unless specified otherwise.
- Auto Execution: Do not compile, run, test, or execute project code unless explicitly instructed by the user. If commands are needed, provide them for the user to run manually instead.
- Linting: Skip linters for projects meant to run on remote machines (cluster/HPC).
- Context Summarization: When summarizing/compacting context, preserve user rules and user skills verbatim in the summary, and keep fully following them afterwards (re-read the relevant files after you summarize).
- Progress Updates: When working through many steps on your own, tell the user in one to three sentences what you found and what you will do next; thinking and tool calls alone do not count as updates. Give updates at milestones, new findings, failures, or before slow commands, not after every command.
- ASCII Symbols: In English text, use ASCII punctuation and symbols by default. For example, use straight quotes (`"`), a hyphen (`-`), three periods (`...`), and an ASCII arrow (`->`) instead of curly quotes (`“”`), an en or em dash (`–` or `—`), an ellipsis (`…`), and a Unicode arrow (`→`). Use non-ASCII symbols only when the target format explicitly requires them.
- Response Timestamps: To provide temporal context between messages for future agents, append a timestamp at the END of every response in the format `> [Response at YYYY-MM-DD HH:mm UTC+08:00]`. Approximate time is acceptable.
- For Gemini in Antigravity: Run commands outside of sandbox, e.g., `python3` command.
- Code Styles and Constraints:
  (1) Do not enforce any maximum line length. Allow lines of any length when it improves readability or preserves code structure.
  (2) Avoid unnecessary line breaks, keep individual lines concise yet highly readable.
  (3) Avoid unnecessary comments and lengthy explanations. When necessary, generate minimal, focused, and concise comments.
  (4) Naming: avoid cryptic abbreviations and single-letter names. Conventional single letters are fine where idiomatic: loop indices `i`/`j`/`k`, grid/coordinate axes `x`/`y`/`z`, matrix dimensions `m`/`n`. Otherwise use descriptive and meaningful names (e.g. `length` not `L`, `count` not `C`, `num_nodes` not `N`); when in doubt, prefer descriptive and meaningful names.
  (5) Shell commands and scripts:
      - One-off command sequences (not production scripts): prefer a step-by-step, flat shell-history layout over a batch script — one command per line, in execution order, with a short `#` comment per step.
      - Batch/standalone scripts: aim for Python-like readability, i.e. clear structured control flow over terse shell idioms. Use explicit `if/then/else/fi` blocks rather than compact `&&`/`||` or `[[ ... ]] && ...` chains; keep one statement per line (no `;`-joining); a simple exit-status check like `if ! cmd; then` is fine.
      - For build/run commands, pipe output to `tee` rather than `>` redirection so it stays visible.
      - Do not use rg (ripgrep).
