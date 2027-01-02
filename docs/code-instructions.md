# Writing code

## Design

- Read the affected callers, tests and configuration first. Follow local naming, module,
  formatting and linting conventions. Keep unrelated code unchanged.
- Reuse existing utilities. Extract a function when it isolates a decision, clarifies control
  flow or separates computation from I/O. Avoid speculative abstractions and new dependencies.
- Preserve public contracts and defaults. For configuration changes, verify paths from the
  consumer's working directory and keep shared Windows and macOS behavior consistent.

## Correctness

- In TypeScript, treat untrusted input as `unknown` and narrow it at the boundary. Avoid
  `any`, unchecked assertions and suppressions that hide errors.
- Enforce permissions where data is accessed. Keep credentials and personal data out of logs.
  Handle failures explicitly and preserve the original cause when adding context.
- For async UI, handle loading, empty, error and success states. Prevent stale responses from
  overwriting newer results. Use semantic controls with accessible names and keyboard support.

## Performance and documentation

- Check for repeated work, unnecessary renders and unbounded I/O. Choose algorithms for the
  expected data size. Measure before adding caching or claiming a speedup.
- Use TSDoc for public or non-obvious contracts. Explain constraints, side effects and failure
  modes. Add parameter and return details only when the types leave behavior unclear.
- Run relevant formatting, lint, type and behavior checks. Summarize the change and any gaps.
