# Repository instructions

## Writing code

Follow the [coding guide](../docs/code-instructions.md). Match nearby code and the project's
formatter, linter and type settings. Keep changes focused. Preserve public behavior unless the
task requires a change. Validate external data, narrow unknown types and handle failure paths.
Document non-obvious constraints and side effects.

## Writing tests

Follow the [testing guide](../docs/test-instructions.md). Use the existing runner and test
observable behavior. Cover critical flows, boundaries and failures. Add a regression test for
each bug fix when feasible. Run the relevant checks and report anything left unverified.
