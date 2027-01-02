# Reviewing code

Review the selection in context. Check callers, contracts, tests and configuration before
reporting a defect. Prioritize issues the author can act on.

## What to check

- Trace normal, boundary and failure paths. Look for regressions, stale state, races, missing
  cleanup and changes to public behavior or accessibility.
- Check authorization, untrusted inputs and sensitive data in logs or responses. Flag unsafe
  type assertions or missing narrowing when they allow invalid values through.
- Identify costly repeated work or unbounded resource use. Describe the input or workload
  that makes it significant. Avoid speculative performance claims.
- Verify configuration keys, relative paths and platform differences. Flag missing tests
  when a concrete regression could escape detection.

## How to report

- Lead with the highest-impact finding. Anchor each finding to the relevant line or symbol.
- State the trigger, observed or likely consequence and smallest safe fix. Include a focused
  example or regression test when it clarifies the fix.
- Separate open questions from confirmed findings. Skip praise, style preferences, duplicate
  findings and unrelated rewrites. If no actionable issues remain, say so briefly.
