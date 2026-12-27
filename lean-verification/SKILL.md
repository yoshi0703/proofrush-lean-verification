---
name: lean-verification
description: Research open mathematical problems from discovery or a supplied statement through proof, Lean 4 verification, and a reproducible manuscript. Also use for focused Lean formalization, proof audits, and independent replay.
---

# Mathematical research with Lean

Use [the research workflow](references/research-workflow.md) when asked to find a problem, investigate an open question, or turn a verified result into a paper. Start at the requested stage and use the evidence already available. For a Lean-only request, use the checks below.

When the active ProofRush checkout contains `scripts/research_run.py`, use [the ProofRush runner](references/proofrush-runner.md) for local orchestration and resume. Apply the same research and evidence requirements when coordinating a project manually.

## Lean verification

1. **Fix the claim before proving it.** Record the source and exact claim, including the domain, quantifiers, conventions, and exceptions. In an existing project, locate its canonical statement and preserve it. When formalizing a new claim, put the statement in a separate module or define it as a named proposition. Keep the proof in a separate module.
2. **Audit the translation.** Compare each hypothesis and conclusion against the source. Check empty types, impossible hypotheses, natural-number subtraction, division by zero, implicit coercions, and vacuous quantification where relevant. For a conditional theorem, try a meaningful instance satisfying its hypotheses. For a counterexample, verify every hypothesis and the negated conclusion for the same witness.
3. **Develop against the fixed statement.** Use the project's pinned Lean and Mathlib versions. Build the target with `lake build <Module>` or check the source with `lake env lean <path.lean>` from the package root. Use a small calculation or search to guide the proof when helpful. Formalize the result against the original statement, or label the weaker result and list what remains. For an audit-only request, keep the source read-only and put any probes in a scratch directory.
4. **Check the exact theorem and its dependencies.** In a separate audit module, use `#check` against the expected type and `#print axioms <theorem>`. Compare the expected type independently with the source wording. Inspect the full transitive axiom list against the project's trust policy. A typical classical Mathlib proof may use `propext`, `Quot.sound`, and `Classical.choice`. Treat `sorryAx`, unreviewed custom axioms and compiler-trusting proof steps such as `native_decide` as outside that baseline. Inspect trusted-code escape hatches when independent replay is required.
5. **Reproduce and report.** Rebuild the target from its source with the pinned dependencies. For a release or an explicit independent verification request, replay the built module with a compatible `leanchecker`, then export the named theorem and its dependencies and validate the export with a compatible independent checker such as nanoda. Confirm that the checker actually checked the requested declaration. Record the statement, theorem name, tool and dependency versions, commands, axiom list, checks that ran and any remaining gaps. State whether the result proves the original claim, refutes it, or establishes a partial result.

For a minimal test of theorem matching and axiom auditing, use [the three small examples](examples/). For a full example with pinned versions, clean compilation, kernel replay, proof export and nanoda, see [the ProofRush reproduction procedure](https://github.com/yoshi0703/ProofRush/blob/641ea49218eeb0ec865b9b8519f0a0d129d40c2a/lean/README.md).
