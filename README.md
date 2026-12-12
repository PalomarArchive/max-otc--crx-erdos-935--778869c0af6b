# Erdős Problem #935, parts (i) and (iii): Lean 4 proof

First public Lean-checked proof of part (i), conditional on abc, published 8 Dec 2026 (https://github.com/max-otc/crx-erdos-935, commit 3e8adc1, PALOMAR-2026-12-08-000057). Unconditional since OpenAI's abc release on 12 Dec 2026; the Lean build against openai/math passes with standard axioms.

**Result.** `Challenge.lean` states, and `Solution.lean` proves, parts (i) and (iii) of Erdős Problem 935 in their formal-conjectures form (`Erdos935.erdos_935.parts.i`, `Erdos935.erdos_935.parts.iii`, commit 599cfdf). With Q₂ the powerful part of an integer: for every ε > 0 and ℓ ≥ 1, Q₂(n(n+1)⋯(n+ℓ)) < n^(2+ε) for all large n; for every ℓ ≥ 2, Q₂(n(n+1)⋯(n+ℓ)) / n^(ℓ+1) → 0. Axioms: propext, Classical.choice, Quot.sound.

**Proof.** The bound is the argument of de Weger and van de Woestijne (Acta Arith. 90 (1999), Prop. 3.3), as presented by Shorey and Tijdeman (arXiv:1612.05438, Lemma 8.1); Langevin (C. R. Acad. Sci. Paris 317 (1993)) gives the radical bound in general. Part (iii) follows from part (i). `Derivations.lean` holds the derivation from the constant form of abc. The abc input is `OAI.NumberTheory.ABC.abc.variants.lt_constant_mul` from openai/math (https://github.com/openai/math, commit 0a7d702).

**Earlier work.** S. D. Hughes recorded the abc bound behind part (i) on the forum thread of Problem #367 (10 June 2026). Feng et al. (arXiv:2601.22401) note that abc gives part (iii). Left to Solve holds a Lean proof that the formal-conjectures abc implies `erdos_935.parts.iii` (`lefttosolve2/open-math-agents`, commit `8afb54f7`, 4 December 2026). M. V. Prizmic posted the abc route to part (i) on 8 December 2026, with a Lean proof of part (i) for ℓ ≤ 2 (`markprizmic1-source/oeis-conjecture-proofs`, commit `4181ed8c`, 01:40 ET), six minutes before this repository was first pushed.

**OAI/.** The import closure of `OAI.NumberTheory.ABC.Main` (507 files), copied from `lean/` of openai/math at commit 0a7d702 with the changes listed in `OAI/PATCHES.md`, under its Apache-2.0 licence (`OAI/LICENSE`). `OAI/SHA256SUMS` lists the files.

**Build.** Lean v4.35.0-rc2, Mathlib `065356127b1d`: `lake exe cache get && lake build`. `OAI/PATCHES.md` lists the changes to the openai/math files for this toolchain.

**History.** Version 1 (commit b64587b, branch `palomar`) proved the same statements from the abc conjecture as a hypothesis. Branch `main` also carries a port of D. Veljjanoski's unconditional proof of part (ii) and the variants `mahler` and `ell_two` (PALOMAR-2026-11-01-000027, Apache-2.0).

**License.** Apache-2.0 (`LICENSE`). Definitions and statements copied from formal-conjectures (Google DeepMind) are under its Apache-2.0 licence.

Max Guillabert (CRX), 12 December 2026.
