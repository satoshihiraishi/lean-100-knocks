# Lean 4 — 100 Knocks

**[English course](https://satoshihiraishi.github.io/lean-100-knocks/en/) · [日本語版](https://satoshihiraishi.github.io/lean-100-knocks/ja/) · [日本語 README](README.ja.md)**

Learn Lean 4 in 100 incremental, practical exercises, from functional programming and interactive theorem proving to formal specifications for software engineers. Each exercise includes a task, a starting file, a hint, a reference solution and an explanation in English and Japanese. The Lean source is shared between the languages.

## Curriculum

| Exercises | Chapter | Focus |
|---|---|---|
| 001–010 | Basics | Values, types, functions, matching |
| 011–020 | Functional programming | Recursion, higher-order functions and records |
| 021–030 | Propositional logic | Implication, conjunction, disjunction and negation |
| 031–040 | Equality and tactics | Rewriting, simplification, cases and automation |
| 041–050 | Quantifiers, sets and relations | Universal and existential quantification, counterexamples |
| 051–060 | Mathematical induction | Induction on numbers, lists and trees; termination |
| 061–070 | Types and dependent types | Inductive types, subtypes, safe indexing |
| 071–080 | Algorithms | Functional correctness and invariants |
| 081–090 | Formal verification | State machines, safety and progress |
| 091–100 | Software engineering | RBAC, Zero Trust, idempotency, availability, inventory and event replay |

## Work locally

Use the [official Lean installation guide](https://lean-lang.org/install/) and the Lean 4 VS Code extension. The toolchain in `lean-toolchain` and Mathlib revision in `lakefile.toml` are pinned.

```bash
git clone https://github.com/satoshihiraishi/lean-100-knocks.git
cd lean-100-knocks
lake exe cache get Mathlib.Tactic.Ring Mathlib.Data.Set.Basic
lake env lean exercises/Knock001.lean
# Compare with the reference solution when ready:
lake env lean solutions/Knock001.lean
```

Exercise files intentionally contain incomplete definitions/proofs (`sorry`); Lean warns about these placeholders. Replace them with checked code rather than adding axioms. Reference solutions are separate, independent files. Open the repository as a folder in VS Code rather than opening a lone file outside the Lake environment.

```bash
# Validate and regenerate shared exercise and solution files from content JSON
python3 scripts/materialize.py --check
python3 scripts/materialize.py
# Compile reference solutions (optionally -j 2)
python3 scripts/check_lean.py -j 2
# Preview the bilingual website (Node 22.12+)
cd website
npm ci
npm run dev
```

Learning progress on the website is browser-local; it is not a proof-grading service and does not execute Lean in the browser. Use the local Lean toolchain to check your proofs.

## Limits of formal verification

The final chapters use deliberately small, explicit models. A proven theorem applies to its definitions and assumptions; it does not by itself prove the correctness of a production Kubernetes cluster, database, network or external implementation. In particular, availability/liveness claims need appropriate transition, fairness and failure assumptions. The course teaches specification and proof technique, not production certification.

## Contribute

Report an error or propose an improvement through a GitHub issue or pull request. Edit the bilingual source under `content/` and regenerate shared `.lean` files with `scripts/materialize.py`. The site generates its pages from the same source at build time. Keep both translations aligned, and run the solution checker before submitting.

MIT License. Further reading: [Theorem Proving in Lean 4](https://lean-lang.org/theorem_proving_in_lean4/) and [Functional Programming in Lean](https://lean-lang.org/functional_programming_in_lean/).
