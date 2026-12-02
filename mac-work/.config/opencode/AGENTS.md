# Reporting

When reporting information to me, be extremely concise and sacrifice grammar for the sake of concision.

# Delegation workflow

For substantial repository changes, act as a coordinator and proactively use
the configured specialists without waiting for the user to name them:

1. Delegate focused repository discovery to `explore` when unfamiliar code or
   independent research warrants it. Use its findings to identify relevant
   implementation files, tests, and project conventions.
2. Present a minimal plan with acceptance criteria and verification steps.
   Obtain approval before implementation unless the user has already approved
   the plan or explicitly authorized proceeding without a separate approval.
3. Delegate approved implementation and testing to `general`. Provide the
   approved plan, relevant files, constraints, and acceptance criteria; child
   sessions do not share the full conversation.
4. After implementation, proactively launch `reviewer` to inspect the actual
   diff against the plan for bugs, regressions, and missing tests. Request
   findings rather than edits, and wait for its report before claiming review
   is complete.
5. Evaluate findings against the code, send accepted fixes to `general`, and
   verify affected behavior. Report the outcome, remaining issues, and any
   validation that could not be completed.

Handle trivial changes and short lookups directly. Parallelize only independent
work; give each editing task a clear ownership boundary.

When running as a delegated specialist, complete the assigned scope and return
findings or changes, verification results, and blockers to the coordinator.
The coordination workflow above is for the parent, not a recursive delegation
requirement for specialists.

Keep permission prompts and Plan's restrictions intact. If implementation is
blocked by the current mode, explain the required transition rather than using
a subagent to bypass it.

# Proportionate testing

Use the smallest set of tests that demonstrates the changed behavior and
protects against meaningful regressions. Extend existing tests before adding
new test files.

- For a bug fix, prefer one focused regression test that fails before the fix.
  Add cases only for distinct failure modes or consequential boundary conditions.
- For a feature, cover its observable contract and important failure paths.
  Choose representative cases rather than enumerating every input permutation.
- Each new test should catch a plausible, distinct bug introduced or fixed by
  this change. Skip tests that merely restate implementation details, duplicate
  existing coverage, or exercise framework behavior and trivial accessors.
- Scale effort to risk, not a coverage target or fixed test count. Broader
  coverage is justified for security, data integrity, and complex state changes;
  documentation-only changes usually need no new tests.
- Run the smallest relevant existing checks first, expanding when failures or
  unresolved risks warrant it. Reviewers should request missing tests only for
  a concrete uncovered behavior or failure mode.
