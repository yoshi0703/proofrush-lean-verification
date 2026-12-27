# From an open problem to a manuscript

Start with the supplied problem if there is one. For a discovery request, use the user's field, time and budget constraints to narrow the search. This workflow is for benign mathematical research. Exclude work that seeks to weaken cryptographic protections, assess the hardness of their foundations, or advance cryptanalysis.

## 1. Find and document a tractable question

- Look in primary papers' open-problems sections, maintained problem lists and literature linked from those sources. Read the original statement and record its locator, date, definitions and scope. Preserve distinctions such as finite versus countable and exact versus asymptotic.
- Search for the exact question and equivalent formulations, including later papers citing the source and subsequent author updates. Record search terms, dates, source sections read and what each source establishes. Describe status as unresolved in the sources reviewed when the search cannot settle it.
- Compare candidates by the clarity of the statement, strength of known results, opportunities for small exact examples, and cost of proof and formalization. Choose a target with an achievable first milestone. Record why it was chosen and what would justify a change of direction. When a prize or venue affects the assignment, read its current eligibility and AI-use terms.

## 2. Develop and test a candidate result

- Record the original statement and a specific research target. If the whole conjecture stalls, try a bounded case, new lemma, sharper bound or counterexample to a stated variant. Record the exact relationship to the original question.
- Test boundary cases and small witnesses. Prefer exact arithmetic and deterministic commands for claims that can be computed exactly. If a search finds a witness, retain the input and write a small independent check of its claimed properties. Record which statements are experiments, conjectures, or proved results.
- Give a mathematical proof with enough detail to review independently. Recheck the hard cases, hypotheses of cited lemmas, and the direction of inequalities. If a check fails, fix the formulation or proof with a recorded reason and reassess affected claims. An honest partial result or a documented dead end is a valid research outcome.

## 3. Formalize and verify

Apply the Lean procedure in [SKILL.md](../SKILL.md). Maintain a short table mapping each main mathematical claim to its Lean declaration, an exact computational certificate, or a proof only in the manuscript. Record any gap between the statement in Lean and the result written in prose. A finite experiment can motivate a conjecture and support claims about the tested cases.

## 4. Review novelty and write the paper

- Revisit prior work once the final result is clear. Compare the precise statements, constructions and proofs against the nearest sources. Credit earlier witnesses and methods even when they appeared under different terminology. Record which full texts and sections were available, and qualify novelty to match the evidence.
- Write a manuscript with the question and source, definitions, precise contribution, proofs, relation to prior work, verification and remaining cases. Check that the title, abstract, theorems and conclusion claim the same scope. Include relevant tool and AI-use disclosures based on the recorded work.
- Deliver editable manuscript source, a built PDF where possible, the proof and experiment files, and reproduction instructions with pinned versions and expected outputs. Run the build and verification commands from a fresh working directory where practical. Review the PDF and reconcile each principal claim with its verification record.
- Report manuscript readiness, independent rereads and formal checks at the levels actually reached. Record any publication or submission separately, when the user asks for it and the venue prerequisites are satisfied.

## Worked example

The ProofRush graph study started with candidate selection and an exact finite search. Its theorem covers the original numerical assertion and separately its connected evaluation domain. The comparison with previous literature changed the attribution of the graph itself. Use the [research record](https://github.com/yoshi0703/ProofRush/blob/641ea49218eeb0ec865b9b8519f0a0d129d40c2a/DISCOVERY.md), [candidate comparison](https://github.com/yoshi0703/ProofRush/blob/641ea49218eeb0ec865b9b8519f0a0d129d40c2a/research-logs/candidates.md), [attribution review](https://github.com/yoshi0703/ProofRush/blob/641ea49218eeb0ec865b9b8519f0a0d129d40c2a/research-logs/priority.md), and [reproduction instructions](https://github.com/yoshi0703/ProofRush/blob/641ea49218eeb0ec865b9b8519f0a0d129d40c2a/REPRODUCE.md) to see what evidence was retained at each stage.
