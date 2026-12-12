module

public import Mathlib

/-!
# Erdős Problem 935, parts (i) and (iii)

The definition `Erdos367.B` and the statements `Erdos935.erdos_935.parts.i` and
`Erdos935.erdos_935.parts.iii` are copied verbatim from formal-conjectures
(https://github.com/google-deepmind/formal-conjectures, commit `599cfdf`, Apache-2.0), files
`FormalConjectures/ErdosProblems/367.lean` and `FormalConjectures/ErdosProblems/935.lean`, with the
same names.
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
  sorry

/-- For every $\ell \geq 2$, $Q_2(n(n+1)\cdots(n+\ell)) / n^{\ell+1} \to 0$. -/
theorem erdos_935.parts.iii :
    ∀ ℓ : ℕ, 2 ≤ ℓ → Tendsto
      (fun n : ℕ ↦ ((Erdos367.B 2 (∏ m ∈ Finset.Icc n (n + ℓ), m) : ℕ) : ℝ) / (n : ℝ) ^ (ℓ + 1))
      atTop (nhds 0) :=
  sorry

end Erdos935
