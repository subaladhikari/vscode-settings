# Writing tests

## Choose coverage

- Use the project's runner, helpers and naming conventions. Read adjacent tests first.
- Cover critical user flows across real components. Unit-test complex decisions and boundary
  conditions. For a bug fix, reproduce the failure before verifying the fix when possible.
- Select relevant cases such as empty input, limits, denied access, failed requests, retries
  and stale responses. For configuration, check that referenced files resolve and parse.

## Write reliable tests

- Name each test for the condition and expected outcome. Arrange inputs, perform the action
  and assert the observable result. Keep each failure easy to diagnose.
- With React Testing Library, prefer role and accessible name. Exercise user interactions and
  assert visible loading, error and success states. Avoid component internals.
- Use small fixtures or existing factories. Mock external boundaries only where needed.
  Control time and randomness, await observable outcomes and restore shared state after tests.
- Run focused tests, then the relevant suite. Report failures and skipped checks accurately.
  Never weaken assertions or update snapshots solely to make a test pass.
