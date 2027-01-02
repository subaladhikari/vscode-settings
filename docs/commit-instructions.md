# Commit messages

Write one plain-text commit message without emojis. Use this format even if recent commits differ.

## Subject

`type(branch): summary`

- Copy the exact `Branch name` from the repository details, including case and slashes.
  Never substitute a component, folder or merge target. Only omit `(branch)` when the branch
  is unavailable or HEAD is detached.
- Review all supplied paths, statuses and diffs. Summarize the overall change. Treat matching
  deletions and additions as moves or renames. Mention any edits separately.
- Choose one lowercase type. Use `feat` for new behavior, `fix` for bugs, `docs` for docs alone
  and `chore` for repository maintenance, including editor presets and file moves. Other types
  are `refactor`, `perf`, `style`, `test`, `build`, `ci` and `revert`.
- Start the summary with a lowercase imperative verb. Keep it within 50 characters, with no
  final period.

## Optional body

Separate sections with one blank line. Omit empty sections, headings and placeholders.

- Use up to five `- ` bullets, one short sentence each, under 300 characters total. Explain
  the impact and cover distinct changes the subject misses. Skip introductions, repetition,
  file lists, generic benefits and unsupported claims.

## Optional footers

Use one line per footer. Omit the block unless supported by the change or supplied context.
Never invent issue numbers or add a branch footer.

- `Closes #123` for an issue fully resolved by this commit.
- `Refs: #123` for a related issue that remains open. Use only one of these forms per issue.
- `BREAKING CHANGE:` followed by what breaks and how to migrate.

## Examples

For a repository reorganization on `main` with changes to commit generation:
```text
chore(main): reorganize presets and commit rules

- Group editor and linting presets under tools/.
- Move assistant templates to personalization/.
- Include the current branch in generated commit subjects.
```

For a documentation-only correction on `fix/docs`:
```text
docs(fix/docs): correct the workspace setup path
```
