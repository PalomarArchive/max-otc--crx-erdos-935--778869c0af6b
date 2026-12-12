module

public import Mathlib
import Derivations
import OAI.NumberTheory.ABC.Main

/-!
# Proof of the theorems of `Challenge.lean`

`OAI.NumberTheory.ABC.abc.variants.lt_constant_mul` is the abc theorem of openai/math
(https://github.com/openai/math, commit `0a7d702`), in the constant form `AbcCond.MasserOesterle`.
The files under `OAI/` are copied verbatim from `lean/` of that commit: the import closure of
`OAI.NumberTheory.ABC.Main`. `AbcCond.Erdos935.erdos_935_parts_i_of_abc` and
`AbcCond.Erdos935.erdos_935_parts_iii_of_abc` (`Derivations.lean`) derive parts (i) and (iii) of
Erdős Problem 935 from it.
-/

@[expose] public section

open Filter

namespace Erdos367

/--
`B r n` is the $r$-full part of $n$: the product of prime powers $p^a \| n$ with $a \geq r$.
-/
def B (r n : ℕ) : ℕ :=
  ∏ i ∈ n.factorization.support with r ≤ n.factorization i, i ^ n.factorization i

end Erdos367

namespace Erdos935

/-- For every $\varepsilon > 0$ and $\ell \geq 1$, the powerful part $Q_2$ of
$n(n+1)\cdots(n+\ell)$ is less than $n^{2+\varepsilon}$ for all sufficiently large $n$. -/
theorem erdos_935.parts.i :
    ∀ ε : ℝ, 0 < ε → ∀ ℓ : ℕ, 1 ≤ ℓ → ∀ᶠ n : ℕ in atTop,
      ((Erdos367.B 2 (∏ m ∈ Finset.Icc n (n + ℓ), m) : ℕ) : ℝ) < (n : ℝ) ^ (2 + ε) :=
  AbcCond.Erdos935.erdos_935_parts_i_of_abc OAI.NumberTheory.ABC.abc.variants.lt_constant_mul

/-- For every $\ell \geq 2$, $Q_2(n(n+1)\cdots(n+\ell)) / n^{\ell+1} \to 0$. -/
theorem erdos_935.parts.iii :
    ∀ ℓ : ℕ, 2 ≤ ℓ → Tendsto
      (fun n : ℕ ↦ ((Erdos367.B 2 (∏ m ∈ Finset.Icc n (n + ℓ), m) : ℕ) : ℝ) / (n : ℝ) ^ (ℓ + 1))
      atTop (nhds 0) :=
  AbcCond.Erdos935.erdos_935_parts_iii_of_abc OAI.NumberTheory.ABC.abc.variants.lt_constant_mul

end Erdos935
