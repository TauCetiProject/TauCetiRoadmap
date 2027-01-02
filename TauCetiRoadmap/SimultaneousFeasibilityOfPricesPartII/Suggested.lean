module

public import Mathlib.Algebra.BigOperators.Expect
public import Mathlib.Basic.Real.Basic

/-!
# Simultaneous feasibility of prices, part II: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with only the simple
definitions they need.

Not statable at the pins. The four headline theorems of the README's Summary, and the two further
results of Layer 0 on which they rest, are statements about the objects of README Layer 0. Their
queries carry tests in the sense of PressureLawsAndTaggedPackets §1.6, whose objects neither
Mathlib nor Tau Ceti has at the pins, and palettes, tables, wallets and wallet banks are built on
those tests through a long chain of definitions; writing that chain here would be a long encoding,
not a simple definition. The headline theorems:

* *The inventory theorem* (README 5.17(e)): for every palette, every extra and every wallet bank,
  the contract of the palette and the extra holds. It lacks palettes (a scale, catalogs of shapes
  and tokens, a clock, rolls and coupons), tables on queries with Blanket, Prices, Cut and Adds,
  extras, tickets and the contract (README 0.1–0.7), and wallets with the twelve wallet laws and
  wallet banks (README 0.11 and 0.12).
* *Seals* (README 2.7(e)): every wallet bank has a seal for every book. Besides wallet banks it
  lacks masks, books and their atoms (README 0.11, 0.14 and 0.15), and the states, potentials and
  forward balls of README 1.2, which are built on them.
* *Seal against threat* (README 5.17(d)): a seal of a wallet bank for a book and a threatening
  play of the book cannot both exist. Besides seals it lacks plays and threats (README 0.17).
* *Doubling schedules* (README 4.12(f)): every play of a book has a schedule. It lacks tokens and
  the plays of a book with their pools and bulk (README 0.2, 0.14 and 0.17), on which cargos,
  cargo routes, credit and the deficit are defined.

The two further results of Layer 0:

* *Reduction to books* (README 0.14(d)): if every book of a palette and an extra is solved, their
  contract holds. It lacks the contract (README 0.7) and books with Quoted and Solved (README 0.14).
* *The threat of an unsolved book* (README 0.17(d)): a book that is not solved has a threatening
  play. It lacks books, quoted tables, capped heights, plays and threats (README 0.7, 0.14 and
  0.17).

Stated here: the smoothing lemma of README 3.9(c), with its companion along the ray, which the
README's Summary names, after the four headline theorems, in its guide to Layer 3. Its objects (a
finite type, a real function on its multisets and a uniform average) all exist at the pins, and it
is the roadmap's one substantial result over them. Averaging over backgrounds of box-uniform
multiplicities makes the marginal of a function with bounded increments nearly additive
(`abs_smoothedMarginal_sub_sum_le`) and nearly linear along a ray
(`abs_nsmul_sum_smoothedMarginal_sub_le`). The two other general forms of the README, the settling
of a bounded score on graded relations (1.3(b)) and the catalyst on commutative monoids (4.11(f)),
are also free of those carriers, but they are elementary lemmas and stay in the README.
-/

@[expose] public section

noncomputable section

open scoped BigOperators

namespace TauCetiRoadmap.SimultaneousFeasibilityOfPricesPartII

/-! ## Layer 3: Quoted tables near a seal -/

/-- README 3.9: the background of the spin `(m, β)` for the ray `ρ`, the multiset
`back(m, β) = Σ_i β(i)·{i} + m·ρ` of `ι`; `β` takes values in `{0, …, N − 1}`. -/
def spinBackground {ι : Type*} [Fintype ι] {N : ℕ} (ρ : Multiset ι) (m : ℕ) (β : ι → Fin N) :
    Multiset ι :=
  ∑ i, (β i : ℕ) • ({i} : Multiset ι) + m • ρ

/-- README 3.9: the smoothed marginal `marg(s)` of a real function `c` on the multisets of `ι`,
for the ray `ρ`, the width `N` and the length `k`: the uniform average, over the spins `(m, β)`
with `m < k` and `β : ι → {0, …, N − 1}`, of `c(back(m, β) + s) − c(back(m, β))`. -/
def smoothedMarginal {ι : Type*} [Fintype ι] [DecidableEq ι] (c : Multiset ι → ℝ)
    (ρ : Multiset ι) (N k : ℕ) (s : Multiset ι) : ℝ :=
  𝔼 p : Fin k × (ι → Fin N),
    (c (spinBackground ρ (p.1 : ℕ) p.2 + s) - c (spinBackground ρ (p.1 : ℕ) p.2))

/-- README 3.9(c)(i), the smoothing lemma: near additivity of the smoothed marginal. Let `ι` be a
finite type, `N, k ≥ 1`, and let `c` have increments `|c(s + {i}) − c(s)| ≤ K` on multisets `s`
with at most `Z` members. Put `D = #ι·(N − 1) + (k − 1)·#ρ`, which bounds the size of every
background. For a multiset `s` with `D + #s ≤ Z + 1`, the smoothed marginal at `s` differs from
the sum of the smoothed marginals of its members by at most `K·#s·(#s − 1)/N`. OAI26lib,
Quote/Smooth.lean (`Window.additive`), proves the instance README 3.9(a) by this route. -/
theorem abs_smoothedMarginal_sub_sum_le {ι : Type*} [Fintype ι] [DecidableEq ι] {K : ℝ}
    {N k Z : ℕ} (hN : 0 < N) (hk : 0 < k) (ρ : Multiset ι) (c : Multiset ι → ℝ)
    (hc : ∀ (s : Multiset ι) (i : ι), Multiset.card s ≤ Z → |c (s + {i}) - c s| ≤ K)
    (s : Multiset ι)
    (hs : Fintype.card ι * (N - 1) + (k - 1) * Multiset.card ρ + Multiset.card s ≤ Z + 1) :
    |smoothedMarginal c ρ N k s - (s.map fun i => smoothedMarginal c ρ N k {i}).sum| ≤
      K * (Multiset.card s : ℝ) * ((Multiset.card s : ℝ) - 1) / N := by
  sorry

/-- README 3.9(c)(ii), the smoothing lemma along the ray: with `ι`, `N, k ≥ 1`, `K`, `Z` and `c`
as in `abs_smoothedMarginal_sub_sum_le`, if moreover `c(0) = 0` and
`#ι·(N − 1) + k·#ρ ≤ Z`, then `k` times the sum of the smoothed marginals of the members of `ρ`
is within `k·K·#ρ·(#ρ − 1)/N + 2·#ι·(N − 1)·K` of `c(k·ρ)`. OAI26lib, Quote/Smooth.lean
(`Window.batch`), proves the instance README 3.9(b) by this route. -/
theorem abs_nsmul_sum_smoothedMarginal_sub_le {ι : Type*} [Fintype ι] [DecidableEq ι] {K : ℝ}
    {N k Z : ℕ} (hN : 0 < N) (hk : 0 < k) (ρ : Multiset ι) (c : Multiset ι → ℝ) (h0 : c 0 = 0)
    (hc : ∀ (s : Multiset ι) (i : ι), Multiset.card s ≤ Z → |c (s + {i}) - c s| ≤ K)
    (hρ : Fintype.card ι * (N - 1) + k * Multiset.card ρ ≤ Z) :
    |(k : ℝ) * (ρ.map fun i => smoothedMarginal c ρ N k {i}).sum - c (k • ρ)| ≤
      k * K * (Multiset.card ρ : ℝ) * ((Multiset.card ρ : ℝ) - 1) / N +
        2 * (Fintype.card ι : ℝ) * ((N : ℝ) - 1) * K := by
  sorry

end TauCetiRoadmap.SimultaneousFeasibilityOfPricesPartII
