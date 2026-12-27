# ProofRush Lean Verification

An agent skill drawn from the [ProofRush](https://github.com/yoshi0703/ProofRush) workflow. It covers translating the original mathematical claim into Lean, checking for vacuous assumptions, proving against a fixed statement, auditing transitive axioms and replaying published proofs.

## Install in Codex

Clone this repository and copy the skill into your personal skills directory.

```sh
git clone https://github.com/yoshi0703/proofrush-lean-verification.git
mkdir -p "${CODEX_HOME:-$HOME/.codex}/skills"
cp -R proofrush-lean-verification/lean-verification "${CODEX_HOME:-$HOME/.codex}/skills/"
```

Start a new Codex session in your Lean project and try:

> $lean-verification Compare this theorem with the original problem statement. Check the proof and report which axioms it depends on.

The skill uses the Lean toolchain and dependencies of the project you ask it to check. To try the included examples, run each file with Lean 4 from the cloned repository:

```sh
lean lean-verification/examples/Verified.lean
lean lean-verification/examples/Mismatched.lean
lean lean-verification/examples/Unfinished.lean
```

The first succeeds with no axioms. The second fails with a type mismatch. The third matches the expected type and reports `sorryAx` in its axiom list.
