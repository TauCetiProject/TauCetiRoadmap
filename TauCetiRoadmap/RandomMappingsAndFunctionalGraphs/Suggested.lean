import Mathlib
import TauCeti.Dynamics.ForwardOrbit

/-!
# Random mappings and functional graphs: suggested statements

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states, against the pinned Mathlib and Tau Ceti and each with `sorry`, the theorems
of the README, together with the definitions their statements need. The definitions carry no
`sorry`.

The headlines are the count of maps with a prescribed set of cyclic points
`mul_card_periodicPts_eq`, the count of connected maps `card_connected`, the law of the rho length
`card_lt_rhoLength`, the Joyal correspondence `exists_equiv_isTree_prod`, the generating functions
`egf_connected_and_components` and `egf_sum_periodicPts_and_components`, and the asymptotics
`ramanujanQ_isEquivalent` and `sum_numComponents_isEquivalent`.

A map is a function `f : α → α` on a finite type; `Function.periodicPts f` is its set of cyclic
points, `Function.forwardOrbit f x` (Tau Ceti) the orbit `{x, f x, f (f x), …}`. Three definitions
are verbatim local copies of definitions of other roadmaps, each marked: `treeFunction`
(FormalLagrangeInversion §7.2), `egf` (ExponentialFormulaAndLabelledStructures §1.1),
`deltaDomain` and `deltaDomainAt` (AnalyticCombinatoricsSingularityAnalysis §1.1). The
declarations live in the namespace `TauCetiRoadmap.RandomMappingsAndFunctionalGraphs`; in Tau Ceti
they belong to the namespace `TauCeti`.
-/

noncomputable section

open Filter Asymptotics PowerSeries
open scoped Topology Real

namespace TauCetiRoadmap.RandomMappingsAndFunctionalGraphs

/-! ## Local copies of definitions owned by other roadmaps -/

namespace FormalLagrangeInversion

namespace PowerSeries

variable (A : Type*) [CommRing A] [Algebra ℚ A]

-- Verbatim copy of FormalLagrangeInversion §7.2; to be replaced by that declaration.
/-- Verbatim copy of FormalLagrangeInversion 7.2: the tree function
`T = ∑_{n ≥ 1} n^(n-1) Xⁿ / n!`. -/
def treeFunction : A⟦X⟧ :=
  mk fun n ↦ if n = 0 then 0 else algebraMap ℚ A ((n : ℚ) ^ (n - 1) / n.factorial)

end PowerSeries

end FormalLagrangeInversion

namespace ExponentialFormulaAndLabelledStructures

-- Verbatim copy of ExponentialFormulaAndLabelledStructures §1.1; to be replaced by that
-- declaration.
/-- Verbatim copy of ExponentialFormulaAndLabelledStructures 1.1: the exponential generating
function `∑ aₙ Xⁿ / n!` of a sequence `a` with values in a `ℚ`-algebra. -/
noncomputable def egf {R : Type*} [CommRing R] [Algebra ℚ R] (a : ℕ → R) : PowerSeries R :=
  PowerSeries.mk fun n => algebraMap ℚ R (1 / (n.factorial : ℚ)) * a n

end ExponentialFormulaAndLabelledStructures

namespace AnalyticCombinatoricsSingularityAnalysis

open Complex

-- Verbatim copy of AnalyticCombinatoricsSingularityAnalysis §1.1; to be replaced by that
-- declaration.
/-- Verbatim copy of AnalyticCombinatoricsSingularityAnalysis 1.1: the Δ-domain
`Δ(φ, R) = {z : |z| < R, z ≠ 1, |arg(z − 1)| > φ}` at `1`. -/
def deltaDomain (φ R : ℝ) : Set ℂ :=
  {z | ‖z‖ < R ∧ z ≠ 1 ∧ φ < |arg (z - 1)|}

-- Verbatim copy of AnalyticCombinatoricsSingularityAnalysis §1.1; to be replaced by that
-- declaration.
/-- Verbatim copy of AnalyticCombinatoricsSingularityAnalysis 1.1: the Δ-domain at `ζ`, the
image of `Δ(φ, R)` under `z ↦ ζ z` for `ζ ≠ 0`. -/
def deltaDomainAt (ζ : ℂ) (φ R : ℝ) : Set ℂ :=
  {z | z / ζ ∈ deltaDomain φ R}

end AnalyticCombinatoricsSingularityAnalysis

open FormalLagrangeInversion.PowerSeries ExponentialFormulaAndLabelledStructures
  AnalyticCombinatoricsSingularityAnalysis

/-! ## Owned definitions -/

section Definitions

variable {α : Type*}

/-- Conventions: the functional graph of `f`, the simple graph joining `x` and `f x` whenever
they differ. -/
def functionalGraph (f : α → α) : SimpleGraph α :=
  SimpleGraph.fromRel fun x y ↦ f x = y

/-- Conventions: the number of connected components of the functional graph of `f`. -/
def numComponents (f : α → α) : ℕ :=
  Nat.card (functionalGraph f).ConnectedComponent

/-- Conventions: the rho length of `x`, the number of distinct points `x, f x, f (f x), …`. -/
def rhoLength (f : α → α) (x : α) : ℕ :=
  (Function.forwardOrbit f x).ncard

/-- Conventions: the cycle length of `x`, the number of cyclic points on the orbit of `x`. -/
def cycleLength (f : α → α) (x : α) : ℕ :=
  (Function.forwardOrbit f x ∩ Function.periodicPts f).ncard

/-- Conventions: the tail length of `x`, the number of non-cyclic points on the orbit of `x`. -/
def tailLength (f : α → α) (x : α) : ℕ :=
  (Function.forwardOrbit f x \ Function.periodicPts f).ncard

end Definitions

/-- Conventions: Ramanujan's function `Q(n) = ∑_{k=1}^{n} n (n − 1) ⋯ (n − k + 1) / nᵏ`, with
`Q(0) = 0`. -/
def ramanujanQ (n : ℕ) : ℚ :=
  ∑ k ∈ Finset.Icc 1 n, (n.descFactorial k : ℚ) / (n : ℚ) ^ k

/-! ## Layer 1: exact counts -/

section ExactCounts

variable {α : Type*} [Fintype α] [DecidableEq α]

/-- 1.1: **maps with prescribed cyclic points.** On a set of `n` elements, the maps whose set of
cyclic points is a given set `C` of `k` elements number `k! · k · nⁿ⁻ᵏ⁻¹`, in the division-free
form `n · # = k! · k · nⁿ⁻ᵏ`; the maps with exactly `k` cyclic points satisfy
`n · # = n (n − 1) ⋯ (n − k + 1) · k · nⁿ⁻ᵏ`. -/
theorem mul_card_periodicPts_eq :
    (∀ C : Finset α, Fintype.card α * Nat.card {f : α → α // Function.periodicPts f = ↑C} =
      C.card.factorial * C.card * Fintype.card α ^ (Fintype.card α - C.card)) ∧
    ∀ k : ℕ, Fintype.card α * Nat.card {f : α → α // (Function.periodicPts f).ncard = k} =
      (Fintype.card α).descFactorial k * k * Fintype.card α ^ (Fintype.card α - k) := by
  sorry

/-- 1.2: **connected maps** (Katz; Flajolet–Sedgewick, (50)): the maps of a set of `n` elements
with connected functional graph number `nⁿ⁻¹ Q(n) = (n − 1)! ∑_{j < n} nʲ / j!`. -/
theorem card_connected :
    (Nat.card {f : α → α // (functionalGraph f).Connected} : ℚ) =
        (Fintype.card α : ℚ) ^ (Fintype.card α - 1) * ramanujanQ (Fintype.card α) ∧
    (Nat.card {f : α → α // (functionalGraph f).Connected} : ℚ) =
        ((Fintype.card α - 1).factorial : ℚ) *
          ∑ j ∈ Finset.range (Fintype.card α), (Fintype.card α : ℚ) ^ j / j.factorial := by
  sorry

/-- 1.3: **the total number of cyclic points** over all maps of a set of `n` elements is
`nⁿ Q(n)`, which is `n` times the number of connected maps. -/
theorem sum_ncard_periodicPts :
    ((∑ f : α → α, (Function.periodicPts f).ncard : ℕ) : ℚ) =
        (Fintype.card α : ℚ) ^ Fintype.card α * ramanujanQ (Fintype.card α) ∧
    ∑ f : α → α, (Function.periodicPts f).ncard =
        Fintype.card α * Nat.card {f : α → α // (functionalGraph f).Connected} := by
  sorry

/-- 1.3: **the total number of components** over all maps of a set of `n` elements is
`∑_{k=1}^{n} C(n, k) (k − 1)! nⁿ⁻ᵏ`. -/
theorem sum_numComponents :
    ∑ f : α → α, numComponents f =
      ∑ k ∈ Finset.Icc 1 (Fintype.card α),
        (Fintype.card α).choose k * (k - 1).factorial * Fintype.card α ^ (Fintype.card α - k) := by
  sorry

/-- 1.4: **the law of the rho length**: for a point `x` of a set of `n` elements, the maps whose
orbit from `x` has more than `k` distinct points number `(n − 1)(n − 2) ⋯ (n − k) · nⁿ⁻ᵏ`. -/
theorem card_lt_rhoLength (x : α) (k : ℕ) :
    Nat.card {f : α → α // k < rhoLength f x} =
      (Fintype.card α - 1).descFactorial k * Fintype.card α ^ (Fintype.card α - k) := by
  sorry

/-- 1.4: **totals of the rho, cycle and tail lengths** at a point `x`: `∑ ρ = nⁿ Q(n)`,
`2 ∑ μ = ∑ ρ + nⁿ` for the cycle length `μ` and `2 ∑ λ + nⁿ = ∑ ρ` for the tail
length `λ`. -/
theorem sum_rhoLength (x : α) :
    ((∑ f : α → α, rhoLength f x : ℕ) : ℚ) =
        (Fintype.card α : ℚ) ^ Fintype.card α * ramanujanQ (Fintype.card α) ∧
    2 * ∑ f : α → α, cycleLength f x =
        ∑ f : α → α, rhoLength f x + Fintype.card α ^ Fintype.card α ∧
    2 * ∑ f : α → α, tailLength f x + Fintype.card α ^ Fintype.card α =
        ∑ f : α → α, rhoLength f x := by
  sorry

/-- 1.5: **points of in-degree `r`**: summed over all maps of a set of `n` elements, the number
of points with exactly `r` preimages is `n C(n, r) (n − 1)ⁿ⁻ʳ`; `r = 0` counts the terminal
points. -/
theorem sum_card_inDegree_eq (r : ℕ) :
    ∑ f : α → α, (Finset.univ.filter fun y ↦ (Finset.univ.filter fun x ↦ f x = y).card = r).card =
      Fintype.card α * (Fintype.card α).choose r * (Fintype.card α - 1) ^ (Fintype.card α - r) := by
  sorry

end ExactCounts

/-- 1.5: **the in-degree profile**: the mean proportion of points with exactly `r` preimages in
a random map of `Fin n` tends to `e⁻¹ / r!`. -/
theorem tendsto_sum_card_inDegree_eq (r : ℕ) :
    Tendsto (fun n : ℕ ↦ ((∑ f : Fin n → Fin n,
        (Finset.univ.filter fun y ↦ (Finset.univ.filter fun x ↦ f x = y).card = r).card : ℕ) : ℝ) /
          (n : ℝ) ^ (n + 1)) atTop (𝓝 (Real.exp (-1) / r.factorial)) := by
  sorry

section Joyal

variable {α : Type*} [Fintype α]

/-- 1.6: **idempotent maps** (Flajolet–Sedgewick, §II.5.2): a set of `n` elements carries
`∑_{k=0}^{n} C(n, k) kⁿ⁻ᵏ` maps with `f ∘ f = f`. -/
theorem card_idempotent :
    Nat.card {f : α → α // f ∘ f = f} =
      ∑ k ∈ Finset.range (Fintype.card α + 1),
        (Fintype.card α).choose k * k ^ (Fintype.card α - k) := by
  sorry

/-- 1.7: **Joyal's correspondence** (Cameron, §10.2): on a nonempty finite set the maps
correspond bijectively to the trees with two marked vertices `a`, `b`, so that the cyclic points
of `f` are the vertices of the path from `a` to `b`, and every non-cyclic point `x` is joined to
`f x` by an edge of the tree. -/
theorem exists_equiv_isTree_prod [Nonempty α] :
    ∃ e : (α → α) ≃ {T : SimpleGraph α // T.IsTree} × α × α, ∀ f : α → α,
      (∀ v : α, v ∈ Function.periodicPts f ↔
        ∃ p : (e f).1.1.Walk (e f).2.1 (e f).2.2, p.IsPath ∧ v ∈ p.support) ∧
      ∀ x : α, x ∉ Function.periodicPts f → (e f).1.1.Adj x (f x) := by
  sorry

end Joyal

/-! ## Layer 2: exponential generating functions -/

/-- 2.1: **sets of cycles of trees** (Flajolet–Sedgewick, (48)–(50)): with `T` the tree function
and `K = log (1/(1 − T))`, the connected maps have exponential generating function `K`, the maps
with exactly `k` components have `K^k / k!`, and all maps have `exp K`. -/
theorem egf_connected_and_components :
    egf (fun n ↦ (Nat.card {f : Fin n → Fin n // (functionalGraph f).Connected} : ℚ)) =
        -logOf (1 - treeFunction ℚ) ∧
    (∀ k : ℕ, (k.factorial : ℚ) • egf (fun n ↦ (Nat.card {f : Fin n → Fin n //
        numComponents f = k} : ℚ)) = (-logOf (1 - treeFunction ℚ)) ^ k) ∧
    egf (fun n ↦ ((n : ℚ) ^ n)) = (exp ℚ).subst (-logOf (1 - treeFunction ℚ)) := by
  sorry

/-- 2.2: **generating functions of the totals** (Flajolet–Sedgewick, (36); Flajolet–Odlyzko,
(25)): the totals of cyclic points have generating function `T / (1 − T)²`, and the totals of
components `K / (1 − T)`, written without division. -/
theorem egf_sum_periodicPts_and_components :
    egf (fun n ↦ ((∑ f : Fin n → Fin n, (Function.periodicPts f).ncard : ℕ) : ℚ)) *
        (1 - treeFunction ℚ) ^ 2 = treeFunction ℚ ∧
    egf (fun n ↦ ((∑ f : Fin n → Fin n, numComponents f : ℕ) : ℚ)) * (1 - treeFunction ℚ) =
        -logOf (1 - treeFunction ℚ) := by
  sorry

/-! ## Layer 3: asymptotics -/

/-- 3.1: **the generating functions near `1/e`**: the tree function continues to a Δ-domain at
`ρ = e⁻¹`, where `1 − T` has positive real part and `T = 1 − √2 (1 − z/ρ)^(1/2) + O(|1 − z/ρ|)`;
on the disc `|z| < ρ` the series of the tree function and of the totals of 2.2 converge to `T`,
`T / (1 − T)²` and `log (1/(1 − T)) / (1 − T)`. -/
theorem exists_deltaDomain_treeFunction :
    ∃ φ₀ R₀ : ℝ, 0 < φ₀ ∧ φ₀ < π / 2 ∧ 1 < R₀ ∧ ∃ y : ℂ → ℂ,
      DifferentiableOn ℂ y (deltaDomainAt (Real.exp (-1)) φ₀ R₀) ∧
      (∀ z ∈ deltaDomainAt (Real.exp (-1)) φ₀ R₀, 0 < (1 - y z).re) ∧
      (fun z ↦ y z - (1 - (Real.sqrt 2 : ℂ) * (1 - z / (Real.exp (-1) : ℂ)) ^ (1 / 2 : ℂ)))
        =O[𝓝[deltaDomainAt (Real.exp (-1)) φ₀ R₀] (Real.exp (-1) : ℂ)]
          (fun z ↦ ‖1 - z / (Real.exp (-1) : ℂ)‖) ∧
      ∀ z ∈ Metric.ball (0 : ℂ) (Real.exp (-1)),
        HasSum (fun n ↦ ((coeff n (treeFunction ℚ) : ℚ) : ℂ) * z ^ n) (y z) ∧
        HasSum (fun n ↦ ((∑ f : Fin n → Fin n, (Function.periodicPts f).ncard : ℕ) : ℂ) /
          (n.factorial : ℂ) * z ^ n) (y z / (1 - y z) ^ 2) ∧
        HasSum (fun n ↦ ((∑ f : Fin n → Fin n, numComponents f : ℕ) : ℂ) /
          (n.factorial : ℂ) * z ^ n) (-Complex.log (1 - y z) / (1 - y z)) := by
  sorry

/-- 3.2: **Ramanujan's function and the square-root laws** (Flajolet–Sedgewick, (36) and
Example VII.3; Flajolet–Odlyzko, Theorem 3): `Q(n) ∼ √(πn/2)`; the probability that a random map
of `Fin n` is connected is `∼ √(π/(2n))`; and the mean cycle length and mean tail length of a
random point under a random map are each `∼ √(πn/8)`. -/
theorem ramanujanQ_isEquivalent :
    (fun n : ℕ ↦ (ramanujanQ n : ℝ)) ~[atTop] (fun n ↦ Real.sqrt (π * n / 2)) ∧
    (fun n : ℕ ↦ (Nat.card {f : Fin n → Fin n // (functionalGraph f).Connected} : ℝ) /
        (n : ℝ) ^ n) ~[atTop] (fun n ↦ Real.sqrt (π / (2 * n))) ∧
    (fun n : ℕ ↦ ((∑ f : Fin n → Fin n, ∑ x, cycleLength f x : ℕ) : ℝ) / (n : ℝ) ^ (n + 1))
        ~[atTop] (fun n ↦ Real.sqrt (π * n / 8)) ∧
    (fun n : ℕ ↦ ((∑ f : Fin n → Fin n, ∑ x, tailLength f x : ℕ) : ℝ) / (n : ℝ) ^ (n + 1))
        ~[atTop] (fun n ↦ Real.sqrt (π * n / 8)) := by
  sorry

/-- 3.3: **the number of components** (Flajolet–Odlyzko, Theorem 2 (i); Flajolet–Sedgewick,
Example VII.3): the mean number of components of a random map of `Fin n` is `∼ (log n)/2`. -/
theorem sum_numComponents_isEquivalent :
    (fun n : ℕ ↦ ((∑ f : Fin n → Fin n, numComponents f : ℕ) : ℝ) / (n : ℝ) ^ n)
      ~[atTop] (fun n ↦ Real.log n / 2) := by
  sorry

end TauCetiRoadmap.RandomMappingsAndFunctionalGraphs

/-! Supplier declarations named in the README, not restated here:
FormalLagrangeInversion §7.2 `treeFunction_eq`, §7.3 `mul_card_rootedForests_top`;
AnalyticCombinatoricsSingularityAnalysis §5.2 `treeFunction_exists`,
`treeFunction_singularExpansion`, §3.3
`coeff_sub_isBigO_of_singularExpansions`, §2.2 `standardCoeff_expansion`;
ExponentialFormulaAndLabelledStructures §1.1 `exponential_formula`;
Tau Ceti `PowerSeries.natCast_mul_coeff_subst_eq_coeff_derivative_mul_pow_of_eq_X_mul_subst` and
`PowerSeries.mk_coeff_mul_pow_mul_one_sub_eq_subst_of_eq_X_mul_subst`
(`TauCeti.RingTheory.PowerSeries.LagrangeBurmann`);
Mathlib `PowerSeries.coeff_exp`, `PowerSeries.coeff_subst'`,
`PowerSeries.subst_comp_subst_apply`,
`PowerSeries.derivative_subst`. -/
