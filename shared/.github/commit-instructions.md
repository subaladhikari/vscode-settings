# Commit message guidelines

Return only the commit message in plain text. Base it on the changes being committed. Do not include
Markdown fences, commentary or placeholders.

## Subject

- Use the Conventional Commits format `type(scope): summary`.
- Choose a lowercase type from `feat`, `fix`, `refactor`, `perf`, `docs`, `style`, `test`, `build`,
  `ci`, `chore` or `revert`.
- Use a short lowercase scope that names the affected feature or component.
- Start the summary with an imperative verb. Limit the summary to 50 characters and omit the final
  period.

## Body

- Leave a blank line after the subject.
- Explain why the change matters and what it affects. Avoid file lists and trivial implementation
  details.
- Use up to four short bullets. End each bullet with one relevant emoji.
- Keep the entire body under 300 characters. Omit it if it would only repeat the subject.
- Do not claim test results, performance gains or other outcomes without evidence.

## Footers

Leave a blank line before any footers. Include only those supported by the change and available
context.

- Use `Closes #123` only when the change resolves a known issue. Substitute its actual number.
- Use `BREAKING CHANGE:` followed by the impact and any required migration steps for incompatible
  changes.
