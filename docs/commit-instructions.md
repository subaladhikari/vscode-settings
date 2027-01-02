# Commit messages

Return only the plain-text message for the changes being committed. No code fences, commentary
or placeholders. Separate the subject, body and footer block with one blank line.

- **Subject** — Use Conventional Commits `type(scope): summary`. Choose the type that best fits
  the main change (`feat`, `fix`, `refactor`, `perf`, `docs`, `style`, `test`, `build`, `ci`, `chore`
  or `revert`). Name the affected feature or component in a short lowercase scope. Start the
  summary with an imperative verb, use at most 50 characters and omit the final period.
- **Body** — Explain why the change matters and what it affects in up to four short bullets
  totaling under 300 characters. End each with one relevant emoji. Avoid file lists, trivial
  details and unsupported claims. Cite test results or performance gains only with evidence.
  Omit the body if it only repeats the subject.
- **Footers** — Include only those that apply, one per line, in this order.
  - `Branch: <name>` — Copy this repository's current local branch name exactly, preserving case
    and slashes. Omit if unknown or HEAD is detached. Never guess or use the merge target.
  - `Closes #123` — Use the actual issue number only when this change resolves the issue.
  - `BREAKING CHANGE:` — For incompatible changes, describe the impact and required migration steps.
