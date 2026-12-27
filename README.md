# ProofRush Research Workflow

An agent skill drawn from the [ProofRush](https://github.com/yoshi0703/ProofRush) workflow. It takes an open mathematics project from selecting a problem and reviewing prior work through proof or counterexample search, Lean verification, and a reproducible manuscript. It also works for a standalone proof audit.

## Install in Codex

Clone this repository and copy the skill into your personal skills directory.

```sh
git clone https://github.com/yoshi0703/proofrush-lean-verification.git
mkdir -p "${CODEX_HOME:-$HOME/.codex}/skills"
cp -R proofrush-lean-verification/lean-verification "${CODEX_HOME:-$HOME/.codex}/skills/"
```

Start a new Codex session in your Lean project and try:

> $lean-verification Find a well-scoped open problem in finite graph theory. Check prior work, pursue a provable result, verify it in Lean, and prepare a manuscript and reproduction instructions. Keep the work local.

If you already have a problem, include its source link or statement. For a focused check:

> $lean-verification Compare this theorem with the original problem statement. Check the proof and report which axioms it depends on.

The skill uses the Lean toolchain and dependencies of the project you ask it to check. To try the included examples, run each file with Lean 4 from the cloned repository:

```sh
lean lean-verification/examples/Verified.lean
lean lean-verification/examples/Mismatched.lean
lean lean-verification/examples/Unfinished.lean
```

The first succeeds with no axioms. The second fails with a type mismatch. The third matches the expected type and reports `sorryAx` in its axiom list.

## Worked example

ProofRush's graph counterexample includes the [candidate and discovery record](https://github.com/yoshi0703/ProofRush/blob/641ea49218eeb0ec865b9b8519f0a0d129d40c2a/DISCOVERY.md), [prior-work review](https://github.com/yoshi0703/ProofRush/blob/641ea49218eeb0ec865b9b8519f0a0d129d40c2a/research-logs/priority.md), and [reproduction procedure](https://github.com/yoshi0703/ProofRush/blob/641ea49218eeb0ec865b9b8519f0a0d129d40c2a/REPRODUCE.md) for the experiment, kernel checks and manuscript. The [research workflow](lean-verification/references/research-workflow.md) explains how to use those stages for a new problem.
