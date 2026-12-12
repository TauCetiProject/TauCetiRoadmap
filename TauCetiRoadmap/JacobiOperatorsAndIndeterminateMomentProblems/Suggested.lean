module

public import Mathlib
public import TauCeti.Probability.Moments.Determinacy
public import TauCeti.Probability.Moments.CompactDeterminacy
public import TauCeti.Probability.Distributions.LogNormal.MomentIndeterminacy
public import TauCeti.MeasureTheory.Measure.ResolventTransform.Inversion
public import TauCeti.MeasureTheory.Measure.ResolventTransform.Expansion
public import TauCeti.MeasureTheory.Measure.ResolventTransform.Atoms
public import TauCeti.Analysis.Complex.Pick.Nevanlinna
public import TauCeti.Analysis.InnerProductSpace.LinearPMap.SelfAdjoint

/-!
# Jacobi operators and indeterminate moment problems: target signatures

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states, against the pinned Mathlib and Tau Ceti and each with `sorry`, the headlines
of the README that carry a Lean name, each with every conclusion the README attaches to it, together
with the definitions their statements need. The README's other headlines are targets of the same
standing, stated there in prose with their locators or proof routes, and are not stated here. They
are of two kinds. Corollaries kept in prose, each a short step from a stated theorem or from a
target of SpecialFunctionsOrthogonalPolynomialsGeneral: the Wronskian identity
`aₙ (pₙ qₙ₊₁ − pₙ₊₁ qₙ) = 1` (1.2, from General's Casoratian), Schmüdgen's identities for the four
polynomials `Aₙ, Bₙ, Cₙ, Dₙ` with `Aₙ Dₙ − Bₙ Cₙ = 1` (1.3, from the Green sum), the existence of a
solution and the moment bound `s₂ₙ ≥ (a₀ ⋯ aₙ₋₁)²` (1.4, from General's Favard theorem and monic
extremal property), the forms "for one `z`" of the criteria of 2.4 and the criterion
"`p_z, q_z ∈ ℓ²` at `z = 0`" for indeterminacy (3.2, from 2.4), the transform identity of a von
Neumann solution at a general base point (4.4, a step of its route), the disjointness of the
supports of the von Neumann solutions (4.5, from the atom statement), the asymptotic expansion of
the transform of a solution (4.6, from Tau Ceti's expansion of resolvent transforms) and the
injectivity of the Nevanlinna parametrization (4.7, algebra). Targets whose carrier is not in the
pinned libraries: the deficiency indices `(0, 0)` or `(1, 1)` of the minimal operator (2.3,
deficiency indices of UnboundedOperators), the representation of every solution by a self-adjoint
extension in a larger Hilbert space (3.1; `IsSpectralMeasureAt` is defined on `ℓ²(ℕ, ℂ)` only),
and the decomposition of the maximal domain with the self-adjoint extensions in `ℓ²` as a
one-parameter family (4.4, the extension theory of UnboundedOperators). The existence and
uniqueness of the spectral measure of a self-adjoint operator at a vector (3.1) is not a target:
it is SelfAdjointSpectralTheory SA-E05 with SA-E44 read through the resolvent, and is consumed.

The conventions of the README are used throughout. A Jacobi matrix is a pair of real sequences
`a, b : ℕ → ℝ` with `a n > 0`; the Jacobi expression acts on complex sequences by
`(τ u)₀ = a₀ u₁ + b₀ u₀` and `(τ u)ₙ₊₁ = aₙ₊₁ uₙ₊₂ + bₙ₊₁ uₙ₊₁ + aₙ uₙ` (Schmüdgen 2017, (5.24)).
The Hilbert space is Mathlib's `ℓ²(ℕ, ℂ)`, whose inner product is conjugate-linear in the first
argument. The resolvent transform of a measure is Mathlib's `resolventTransform μ z`, equal to
`∫ (x − z)⁻¹ dμ(x)`, which is Schmüdgen's `I_μ(z)`. The moment sequence of the Jacobi matrix is
normalized by `s₀ = 1`, so its solutions are probability measures. The four Nevanlinna functions are
`tsum`s; outside the indeterminate case the series need not converge, and where one does not the
function takes a junk value, so every statement about them carries the indeterminacy hypothesis.
Carleman's conditions are divergence of sums in `ℝ≥0∞`, where a vanishing moment gives the term `⊤`.
Moment determinacy of a single measure is a verbatim local copy of Tau Ceti's
`MeasureTheory.Measure.IsMomentDeterminate`, which is not at the pinned Tau Ceti revision; the
three-term recurrence polynomials are verbatim local copies from
SpecialFunctionsOrthogonalPolynomialsGeneral §§1.1–1.2. The definitions carry no `sorry`. The
implementation namespace of the README is `TauCeti`; the prototypes live in this roadmap's
namespace. -/

@[expose] public section

noncomputable section

open MeasureTheory Filter Set Finset Topology Polynomial Complex
open scoped ENNReal NNReal InnerProductSpace lp ComplexConjugate

namespace TauCetiRoadmap.JacobiOperatorsAndIndeterminateMomentProblems

/-! ## Local copies -/

/-- The monic polynomials of a three-term recurrence (DLMF 18.2.11_5): `p₀ = 1`, `p₁ = X − α₀`,
`p_{n+2} = (X − α_{n+1}) p_{n+1} − β_{n+1} p_n`.

Verbatim local copy of `monicThreeTerm` of the roadmap
SpecialFunctionsOrthogonalPolynomialsGeneral, §1.1, which owns it. -/
def monicThreeTerm {R : Type*} [CommRing R] (α β : ℕ → R) : ℕ → R[X]
  | 0 => 1
  | 1 => X - C (α 0)
  | n + 2 => (X - C (α (n + 1))) * monicThreeTerm α β (n + 1) - C (β (n + 1)) * monicThreeTerm α β n

/-- The corecursive polynomials `p_n^{(0)}` (DLMF 18.2.32): `p₀ = 0`, `p₁ = 1`.

Verbatim local copy of `corecursive` of the roadmap
SpecialFunctionsOrthogonalPolynomialsGeneral, §1.2, which owns it. -/
def corecursive {R : Type*} [CommRing R] (α β : ℕ → R) : ℕ → R[X]
  | 0 => 0
  | 1 => 1
  | n + 2 => (X - C (α (n + 1))) * corecursive α β (n + 1) - C (β (n + 1)) * corecursive α β n

/-- A measure `μ` on `ℝ` is *moment-determinate* if all of its polynomial moments `∫ xⁿ dμ` are
finite and `μ` is the only measure on `ℝ` with these moments: every measure `ν` with finite
moments `∫ xⁿ dν = ∫ xⁿ dμ` is `μ`. Taking `n = 0` shows that such `ν` are finite.

Verbatim local copy of `MeasureTheory.Measure.IsMomentDeterminate`
(`TauCeti/Probability/Moments/Determinacy.lean`), which is not at the pinned Tau Ceti revision. -/
structure IsMomentDeterminate (μ : Measure ℝ) : Prop where
  /-- Every polynomial moment of `μ` is finite. -/
  integrable_pow (n : ℕ) : Integrable (fun x : ℝ ↦ x ^ n) μ
  /-- A measure whose polynomial moments are finite and equal to those of `μ` is `μ`. -/
  eq_of_forall_integral_pow_eq {ν : Measure ℝ} (hν : ∀ n : ℕ, Integrable (fun x : ℝ ↦ x ^ n) ν)
    (h : ∀ n : ℕ, ∫ x, x ^ n ∂ν = ∫ x, x ^ n ∂μ) : ν = μ

/-! ## Layer 1: polynomials of the first and second kind and the moment sequence -/

section Algebra

/-- The Jacobi difference expression on complex sequences:
`(τ u)₀ = a₀ u₁ + b₀ u₀`, `(τ u)ₙ₊₁ = aₙ₊₁ uₙ₊₂ + bₙ₊₁ uₙ₊₁ + aₙ uₙ`. -/
def jacobiSeq (a b : ℕ → ℝ) (u : ℕ → ℂ) : ℕ → ℂ
  | 0 => a 0 * u 1 + b 0 * u 0
  | n + 1 => a (n + 1) * u (n + 2) + b (n + 1) * u (n + 1) + a n * u n

/-- 1.1: the Jacobi expression as a linear map of the space of all complex sequences. -/
def jacobiExpr (a b : ℕ → ℝ) : (ℕ → ℂ) →ₗ[ℂ] (ℕ → ℂ) where
  toFun := jacobiSeq a b
  map_add' u v := by
    funext n
    cases n <;> simp only [jacobiSeq, Pi.add_apply] <;> ring
  map_smul' c u := by
    funext n
    cases n <;> simp only [jacobiSeq, Pi.smul_apply, smul_eq_mul, RingHom.id_apply] <;> ring

/-- 1.1: the orthonormal polynomials of the first kind, `p₀ = 1`, `p₁ = (X − b₀)/a₀`,
`p_{n+2} = ((X − b_{n+1}) p_{n+1} − aₙ pₙ)/a_{n+1}` (Schmüdgen 2017, Proposition 5.6). -/
def firstKind (a b : ℕ → ℝ) : ℕ → ℝ[X]
  | 0 => 1
  | 1 => C (a 0)⁻¹ * (X - C (b 0))
  | n + 2 => C (a (n + 1))⁻¹ *
      ((X - C (b (n + 1))) * firstKind a b (n + 1) - C (a n) * firstKind a b n)

/-- 1.1: the polynomials of the second kind, `q₀ = 0`, `q₁ = 1/a₀`, with the recurrence of the
first kind (Schmüdgen 2017, §5.4, with `s₀ = 1`). -/
def secondKind (a b : ℕ → ℝ) : ℕ → ℝ[X]
  | 0 => 0
  | 1 => C (a 0)⁻¹
  | n + 2 => C (a (n + 1))⁻¹ *
      ((X - C (b (n + 1))) * secondKind a b (n + 1) - C (a n) * secondKind a b n)

/-- The sequence `p_z = (pₙ(z))ₙ`. -/
def firstKindSeq (a b : ℕ → ℝ) (z : ℂ) : ℕ → ℂ := fun n ↦ aeval z (firstKind a b n)

/-- The sequence `q_z = (qₙ(z))ₙ`. -/
def secondKindSeq (a b : ℕ → ℝ) (z : ℂ) : ℕ → ℂ := fun n ↦ aeval z (secondKind a b n)

/-- 1.2: the Wronskian `W(γ, β)ₙ = aₙ (γₙ₊₁ βₙ − γₙ βₙ₊₁)` (Schmüdgen 2017, §5.5). -/
def wronskian (a : ℕ → ℝ) (γ β : ℕ → ℂ) (n : ℕ) : ℂ :=
  a n * (γ (n + 1) * β n - γ n * β (n + 1))

/-- 1.4: the moment sequence of the Jacobi matrix, `sₙ = (τⁿ e₀)₀`, with `s₀ = 1`
(Schmüdgen 2017, §5.3, p. 103). -/
def jacobiMoment (a b : ℕ → ℝ) (n : ℕ) : ℝ :=
  ((jacobiExpr a b)^[n] (Pi.single 0 1) 0).re

/-- 1.4: the solutions of the moment problem of the Jacobi matrix: probability measures on `ℝ`
with finite moments `∫ xⁿ dμ = sₙ`. -/
def jacobiMeasures (a b : ℕ → ℝ) : Set (Measure ℝ) :=
  {μ | IsProbabilityMeasure μ ∧
    ∀ n : ℕ, Integrable (fun x : ℝ ↦ x ^ n) μ ∧ ∫ x, x ^ n ∂μ = jacobiMoment a b n}

/-- 1.1: the orthonormal polynomials are the monic recurrence polynomials of
SpecialFunctionsOrthogonalPolynomialsGeneral §1.1 with `α = b` and `β_{n+1} = aₙ²`, divided by
`a₀ ⋯ a_{n−1}`, and the polynomials of the second kind are the corecursive polynomials
divided by the same product. This holds for every real sequence `a`. -/
theorem firstKind_eq_monicThreeTerm (a b : ℕ → ℝ) (n : ℕ) :
    firstKind a b n =
        C (∏ k ∈ range n, a k)⁻¹ * monicThreeTerm b (fun k ↦ a (k - 1) ^ 2) n ∧
      secondKind a b n =
        C (∏ k ∈ range n, a k)⁻¹ * corecursive b (fun k ↦ a (k - 1) ^ 2) n := by
  sorry

/-- 1.1: `p_z` and `q_z` solve the recurrence: `τ p_z = z p_z` and `τ q_z = e₀ + z q_z` for every
complex `z` (Schmüdgen 2017, Lemma 5.16). -/
theorem jacobiExpr_firstKindSeq {a : ℕ → ℝ} (ha : ∀ n, 0 < a n) (b : ℕ → ℝ) (z : ℂ) :
    jacobiExpr a b (firstKindSeq a b z) = z • firstKindSeq a b z ∧
      jacobiExpr a b (secondKindSeq a b z) = Pi.single 0 1 + z • secondKindSeq a b z := by
  sorry

/-- 1.2: the Green sum `∑_{k ≤ n} ((τγ)ₖ βₖ − γₖ (τβ)ₖ) = W(γ, β)ₙ` (Schmüdgen 2017,
Lemma 5.23). -/
theorem sum_jacobiExpr_mul_sub (a b : ℕ → ℝ) (γ β : ℕ → ℂ) (n : ℕ) :
    ∑ k ∈ range (n + 1), (jacobiExpr a b γ k * β k - γ k * jacobiExpr a b β k) =
      wronskian a γ β n := by
  sorry

/-- 1.4: a probability measure with finite moments solves the moment problem of the Jacobi
matrix exactly when the polynomials of the first kind are orthonormal in `L²(μ)`
(Schmüdgen 2017, Theorem 5.14 and Proposition 5.6). -/
theorem mem_jacobiMeasures_iff {a : ℕ → ℝ} (ha : ∀ n, 0 < a n) (b : ℕ → ℝ) {μ : Measure ℝ}
    [IsProbabilityMeasure μ] (hμ : ∀ n : ℕ, Integrable (fun x : ℝ ↦ x ^ n) μ) :
    μ ∈ jacobiMeasures a b ↔ ∀ m n : ℕ,
      ∫ x, (firstKind a b m).eval x * (firstKind a b n).eval x ∂μ = if m = n then 1 else 0 := by
  sorry

end Algebra

/-! ## Layer 2: the Jacobi operators on `ℓ²` -/

section Operators

/-- 2.1: the domain of the maximal operator, `{u ∈ ℓ² : τ u ∈ ℓ²}`. -/
def jacobiMaxDomain (a b : ℕ → ℝ) : Submodule ℂ ℓ²(ℕ, ℂ) where
  carrier := {u | Memℓp (jacobiExpr a b ⇑u) 2}
  add_mem' {u v} hu hv := by
    change Memℓp (jacobiExpr a b ⇑(u + v)) 2
    rw [lp.coeFn_add, map_add]
    exact hu.add hv
  zero_mem' := by
    change Memℓp (jacobiExpr a b ⇑(0 : ℓ²(ℕ, ℂ))) 2
    rw [lp.coeFn_zero, map_zero]
    exact zero_memℓp
  smul_mem' c u hu := by
    change Memℓp (jacobiExpr a b ⇑(c • u)) 2
    rw [lp.coeFn_smul, map_smul]
    exact hu.const_smul c

/-- 2.1: the maximal Jacobi operator `T_max u = τ u` on `{u ∈ ℓ² : τ u ∈ ℓ²}`. -/
def jacobiMax (a b : ℕ → ℝ) : ℓ²(ℕ, ℂ) →ₗ.[ℂ] ℓ²(ℕ, ℂ) where
  domain := jacobiMaxDomain a b
  toFun :=
    { toFun := fun u ↦ ⟨jacobiExpr a b ⇑(u : ℓ²(ℕ, ℂ)), u.2⟩
      map_add' u v := lp.ext <| by
        change jacobiExpr a b ⇑((u : ℓ²(ℕ, ℂ)) + v) =
          jacobiExpr a b ⇑(u : ℓ²(ℕ, ℂ)) + jacobiExpr a b ⇑(v : ℓ²(ℕ, ℂ))
        rw [lp.coeFn_add, map_add]
      map_smul' c u := lp.ext <| by
        change jacobiExpr a b ⇑(c • (u : ℓ²(ℕ, ℂ))) = c • jacobiExpr a b ⇑(u : ℓ²(ℕ, ℂ))
        rw [lp.coeFn_smul, map_smul] }

/-- 2.1: the minimal Jacobi operator: the restriction of `T_max` to the finitely supported
sequences, the span of the unit vectors `eₙ` (Schmüdgen 2017, (6.4), p. 123). -/
def jacobiMin (a b : ℕ → ℝ) : ℓ²(ℕ, ℂ) →ₗ.[ℂ] ℓ²(ℕ, ℂ) :=
  (jacobiMax a b).domRestrict (Submodule.span ℂ (Set.range fun n : ℕ ↦ lp.single 2 n (1 : ℂ)))

/-- 2.1: the finitely supported sequences lie in the maximal domain, so the minimal operator is
defined on all of them, and it is symmetric. -/
theorem jacobiMin_domain (a b : ℕ → ℝ) :
    (jacobiMin a b).domain = Submodule.span ℂ (Set.range fun n : ℕ ↦ lp.single 2 n (1 : ℂ)) ∧
      (jacobiMin a b).IsFormalAdjoint (jacobiMin a b) := by
  sorry

/-- 2.2: the adjoint of the minimal operator is the maximal operator (Schmüdgen 2017,
Proposition 6.5; Schmüdgen 2012, Proposition 16.7). -/
theorem adjoint_jacobiMin (a b : ℕ → ℝ) : (jacobiMin a b).adjoint = jacobiMax a b := by
  sorry

/-- 2.2: Green's formula: for `u, v` in the maximal domain,
`⟪T_max u, v⟫ − ⟪u, T_max v⟫ = lim W(ū, v)ₙ` (Schmüdgen 2017, Proposition 6.5). -/
theorem tendsto_wronskian (a b : ℕ → ℝ) (u v : (jacobiMax a b).domain) :
    Tendsto (wronskian a (fun n ↦ conj ((u : ℓ²(ℕ, ℂ)) n)) ((v : ℓ²(ℕ, ℂ)) ·)) atTop
      (𝓝 (⟪jacobiMax a b u, (v : ℓ²(ℕ, ℂ))⟫_ℂ - ⟪(u : ℓ²(ℕ, ℂ)), jacobiMax a b v⟫_ℂ)) := by
  sorry

/-- 2.3: every solution of `T_max u = z u` in `ℓ²` is `u₀ p_z` (Schmüdgen 2017,
Proposition 6.6). -/
theorem eq_smul_firstKindSeq {a : ℕ → ℝ} (ha : ∀ n, 0 < a n) (b : ℕ → ℝ) (z : ℂ)
    (u : (jacobiMax a b).domain) (hu : jacobiMax a b u = z • (u : ℓ²(ℕ, ℂ))) :
    ⇑(u : ℓ²(ℕ, ℂ)) = (u : ℓ²(ℕ, ℂ)) 0 • firstKindSeq a b z := by
  sorry

/-- 2.5: bounded coefficients give an everywhere defined, bounded, self-adjoint maximal operator
with `‖T‖ ≤ sup |bₙ| + 2 sup aₙ` (adaptation of Schmüdgen 2017, Proposition 6.21). -/
theorem jacobiMax_bounded {a b : ℕ → ℝ} (ha : ∀ n, 0 < a n) {α β : ℝ} (hα : ∀ n, a n ≤ α)
    (hβ : ∀ n, |b n| ≤ β) :
    (jacobiMax a b).domain = ⊤ ∧
      (∀ u : (jacobiMax a b).domain, ‖jacobiMax a b u‖ ≤ (β + 2 * α) * ‖(u : ℓ²(ℕ, ℂ))‖) ∧
      IsSelfAdjoint (jacobiMax a b) := by
  sorry

/-- 2.5: a bounded minimal operator has bounded coefficients (Schmüdgen 2017,
Proposition 6.21). This holds for every real sequence `a`. -/
theorem abs_le_of_norm_jacobiMin_le (a b : ℕ → ℝ) {c : ℝ}
    (hc : ∀ u : (jacobiMin a b).domain, ‖jacobiMin a b u‖ ≤ c * ‖(u : ℓ²(ℕ, ℂ))‖) (n : ℕ) :
    |b n| ≤ c ∧ a n ≤ c := by
  sorry

/-- 2.4: the limit-point/limit-circle alternative: if `p_z ∈ ℓ²` or `q_z ∈ ℓ²` for one nonreal
`z`, or `p_x, q_x ∈ ℓ²` for one real `x`, then `p_z, q_z ∈ ℓ²` for every complex `z`
(Schmüdgen 2017, Theorem 6.16 (iii)–(vi)). -/
theorem memℓp_firstKindSeq_iff {a : ℕ → ℝ} (ha : ∀ n, 0 < a n) (b : ℕ → ℝ) :
    ((∃ z : ℂ, z.im ≠ 0 ∧ Memℓp (firstKindSeq a b z) 2) ↔
        ∀ z : ℂ, Memℓp (firstKindSeq a b z) 2 ∧ Memℓp (secondKindSeq a b z) 2) ∧
      ((∃ z : ℂ, z.im ≠ 0 ∧ Memℓp (secondKindSeq a b z) 2) ↔
        ∀ z : ℂ, Memℓp (firstKindSeq a b z) 2 ∧ Memℓp (secondKindSeq a b z) 2) ∧
      ((∃ x : ℝ, Memℓp (firstKindSeq a b x) 2 ∧ Memℓp (secondKindSeq a b x) 2) ↔
        ∀ z : ℂ, Memℓp (firstKindSeq a b z) 2 ∧ Memℓp (secondKindSeq a b z) 2) := by
  sorry

/-- 2.4: the minimal operator is essentially self-adjoint exactly when `p_z ∉ ℓ²` for nonreal
`z` (Schmüdgen 2017, Corollary 6.7). -/
theorem isSelfAdjoint_closure_jacobiMin_iff {a : ℕ → ℝ} (ha : ∀ n, 0 < a n) (b : ℕ → ℝ) :
    IsSelfAdjoint (jacobiMin a b).closure ↔
      ∀ z : ℂ, z.im ≠ 0 → ¬ Memℓp (firstKindSeq a b z) 2 := by
  sorry

end Operators

/-! ## Layer 3: self-adjoint extensions and determinacy -/

section Determinacy

/-- 3.1: `ν` is the spectral measure of `A` at `ξ`, characterized through the resolvent: `ν` is
finite and `⟪ξ, u⟫ = ∫ (x − z)⁻¹ dν(x)` whenever `z` is nonreal and `A u − z u = ξ`. It is the
diagonal measure at `ξ` of the spectral measure of SelfAdjointSpectralTheory SA-E05, stated
through the resolvent alone. -/
def IsSpectralMeasureAt (A : ℓ²(ℕ, ℂ) →ₗ.[ℂ] ℓ²(ℕ, ℂ)) (ξ : ℓ²(ℕ, ℂ)) (ν : Measure ℝ) : Prop :=
  IsFiniteMeasure ν ∧ ∀ z : ℂ, z.im ≠ 0 → ∀ u : A.domain, A u - z • (u : ℓ²(ℕ, ℂ)) = ξ →
    ⟪ξ, (u : ℓ²(ℕ, ℂ))⟫_ℂ = resolventTransform ν z

/-- 3.3: the polynomials are dense in `L²(μ)`, stated for functions: every `f ∈ L²(μ)` is within
any `ε > 0` of a polynomial with complex coefficients. -/
def PolynomialsDense (μ : Measure ℝ) : Prop :=
  ∀ f : ℝ → ℂ, MemLp f 2 μ → ∀ ε : ℝ≥0∞, 0 < ε →
    ∃ p : ℂ[X], eLpNorm (fun x ↦ f x - p.eval (x : ℂ)) 2 μ < ε

/-- 3.1: the spectral measure at `e₀` of a self-adjoint extension of the minimal operator in
`ℓ²` solves the moment problem, and the polynomials are dense in its `L²` (Schmüdgen 2017,
Theorem 6.1, Corollary 6.3 and Definition 6.4). -/
theorem mem_jacobiMeasures_of_isSpectralMeasureAt {a : ℕ → ℝ} (ha : ∀ n, 0 < a n) (b : ℕ → ℝ)
    {A : ℓ²(ℕ, ℂ) →ₗ.[ℂ] ℓ²(ℕ, ℂ)} (hA : jacobiMin a b ≤ A) (hsa : IsSelfAdjoint A)
    {ν : Measure ℝ} (hν : IsSpectralMeasureAt A (lp.single 2 0 1) ν) :
    ν ∈ jacobiMeasures a b ∧ PolynomialsDense ν := by
  sorry

/-- 3.2: the moment problem is determinate exactly when the minimal operator is essentially
self-adjoint (Schmüdgen 2017, Theorem 6.10; Schmüdgen 2012, Theorem 16.11). -/
theorem jacobiMeasures_subsingleton_iff {a : ℕ → ℝ} (ha : ∀ n, 0 < a n) (b : ℕ → ℝ) :
    (jacobiMeasures a b).Subsingleton ↔ IsSelfAdjoint (jacobiMin a b).closure := by
  sorry

/-- 3.3: M. Riesz: in the determinate case the polynomials are dense in `L²(μ)` (Schmüdgen 2017,
Theorem 6.10). -/
theorem polynomialsDense_of_subsingleton {a : ℕ → ℝ} (ha : ∀ n, 0 < a n) (b : ℕ → ℝ)
    (h : (jacobiMeasures a b).Subsingleton) {μ : Measure ℝ} (hμ : μ ∈ jacobiMeasures a b) :
    PolynomialsDense μ := by
  sorry

/-- 3.3: M. Riesz: a measure with finite moments is moment-determinate exactly when the
polynomials are dense in `L²((1 + x²) μ)` (Schmüdgen 2017, Corollary 6.11). -/
theorem isMomentDeterminate_iff_polynomialsDense {μ : Measure ℝ}
    (hμ : ∀ n : ℕ, Integrable (fun x : ℝ ↦ x ^ n) μ) :
    IsMomentDeterminate μ ↔
      PolynomialsDense (μ.withDensity fun x ↦ ENNReal.ofReal (1 + x ^ 2)) := by
  sorry

/-- 3.4: Carleman's condition for Jacobi matrices: if `∑ 1/aₙ = ∞`, the minimal operator is
essentially self-adjoint and the moment problem is determinate (Schmüdgen 2017,
Corollary 6.19). -/
theorem determinate_of_tsum_inv_eq_top {a : ℕ → ℝ} (ha : ∀ n, 0 < a n) (b : ℕ → ℝ)
    (h : ∑' n, (ENNReal.ofReal (a n))⁻¹ = ∞) :
    IsSelfAdjoint (jacobiMin a b).closure ∧ (jacobiMeasures a b).Subsingleton := by
  sorry

/-- 3.5: `∑_{n=1}^{N} s_{2n}^{−1/(2n)} ≤ 2e ∑_{k<N} 1/aₖ` (Schmüdgen 2017, p. 133). -/
theorem sum_jacobiMoment_rpow_le {a : ℕ → ℝ} (ha : ∀ n, 0 < a n) (b : ℕ → ℝ) (N : ℕ) :
    ∑ n ∈ Icc 1 N, jacobiMoment a b (2 * n) ^ (-(1 / (2 * n : ℝ))) ≤
      2 * Real.exp 1 * ∑ k ∈ range N, (a k)⁻¹ := by
  sorry

/-- 3.5: Carleman's theorem for the Hamburger moment problem: if
`∑_{n ≥ 1} s_{2n}^{−1/(2n)} = ∞` in `ℝ≥0∞`, the measure is moment-determinate (Schmüdgen 2017,
Theorem 4.3 (i)). -/
theorem isMomentDeterminate_of_tsum_eq_top {μ : Measure ℝ}
    (hμ : ∀ n : ℕ, Integrable (fun x : ℝ ↦ x ^ n) μ)
    (h : ∑' n : ℕ, ENNReal.ofReal (∫ x, x ^ (2 * (n + 1)) ∂μ) ^ (-(1 / (2 * (n + 1) : ℝ))) = ∞) :
    IsMomentDeterminate μ := by
  sorry

/-- 3.5: Carleman's theorem for the Stieltjes moment problem: for `μ` on `[0, ∞)`, if
`∑_{n ≥ 1} sₙ^{−1/(2n)} = ∞` in `ℝ≥0∞`, then `μ` is the only measure on `[0, ∞)` with its
moments (Schmüdgen 2017, Theorem 4.3 (ii)). -/
theorem eq_of_tsum_eq_top_stieltjes {μ ν : Measure ℝ} (hμ0 : μ (Iio 0) = 0)
    (hν0 : ν (Iio 0) = 0) (hμ : ∀ n : ℕ, Integrable (fun x : ℝ ↦ x ^ n) μ)
    (hν : ∀ n : ℕ, Integrable (fun x : ℝ ↦ x ^ n) ν)
    (h : ∑' n : ℕ, ENNReal.ofReal (∫ x, x ^ (n + 1) ∂μ) ^ (-(1 / (2 * (n + 1) : ℝ))) = ∞)
    (hmom : ∀ n : ℕ, ∫ x, x ^ n ∂ν = ∫ x, x ^ n ∂μ) : ν = μ := by
  sorry

end Determinacy

/-! ## Layer 4: the indeterminate case -/

section Indeterminate

/-- 4.1: the Nevanlinna function `A(z) = z ∑ qₙ(z) qₙ(0)` (Schmüdgen 2017, §7.1, p. 147). -/
def nevA (a b : ℕ → ℝ) (z : ℂ) : ℂ :=
  z * ∑' n, secondKindSeq a b z n * secondKindSeq a b 0 n

/-- 4.1: the Nevanlinna function `B(z) = −1 + z ∑ pₙ(z) qₙ(0)`. -/
def nevB (a b : ℕ → ℝ) (z : ℂ) : ℂ :=
  -1 + z * ∑' n, firstKindSeq a b z n * secondKindSeq a b 0 n

/-- 4.1: the Nevanlinna function `C(z) = 1 + z ∑ qₙ(z) pₙ(0)`. -/
def nevC (a b : ℕ → ℝ) (z : ℂ) : ℂ :=
  1 + z * ∑' n, secondKindSeq a b z n * firstKindSeq a b 0 n

/-- 4.1: the Nevanlinna function `D(z) = z ∑ pₙ(z) pₙ(0)`. -/
def nevD (a b : ℕ → ℝ) (z : ℂ) : ℂ :=
  z * ∑' n, firstKindSeq a b z n * firstKindSeq a b 0 n

/-- 4.4: the numerator `A + t C` of the von Neumann solution with parameter `t`, and `C` for
`t = ∞` (encoded as `none`). -/
def nevNum (a b : ℕ → ℝ) : Option ℝ → ℂ → ℂ
  | none => nevC a b
  | some t => fun z ↦ nevA a b z + t * nevC a b z

/-- 4.4: the denominator `B + t D` of the von Neumann solution with parameter `t`, and `D` for
`t = ∞` (encoded as `none`). -/
def nevDenom (a b : ℕ → ℝ) : Option ℝ → ℂ → ℂ
  | none => nevD a b
  | some t => fun z ↦ nevB a b z + t * nevD a b z

/-- 4.1: in the indeterminate case the four Nevanlinna functions are entire and
`A D − B C = 1` (Schmüdgen 2017, Lemma 7.2 and (7.2), p. 147). -/
theorem nevanlinna_entire {a : ℕ → ℝ} (ha : ∀ n, 0 < a n) (b : ℕ → ℝ)
    (hind : ¬ (jacobiMeasures a b).Subsingleton) :
    Differentiable ℂ (nevA a b) ∧ Differentiable ℂ (nevB a b) ∧ Differentiable ℂ (nevC a b) ∧
      Differentiable ℂ (nevD a b) ∧
      ∀ z, nevA a b z * nevD a b z - nevB a b z * nevC a b z = 1 := by
  sorry

/-- 4.2: `B D̄ − B̄ D = (z − z̄) ‖p_z‖²`; `D` and `B + t D` (`t` real) have no nonreal zeros; and
`D ζ + B ≠ 0` for `Im z > 0` and `Im ζ ≥ 0` (Schmüdgen 2017, Proposition 7.4 (iii)–(v)). -/
theorem nevD_ne_zero {a : ℕ → ℝ} (ha : ∀ n, 0 < a n) (b : ℕ → ℝ)
    (hind : ¬ (jacobiMeasures a b).Subsingleton) :
    (∀ z : ℂ, nevB a b z * conj (nevD a b z) - conj (nevB a b z) * nevD a b z =
        (z - conj z) * ∑' n, ‖firstKindSeq a b z n‖ ^ 2) ∧
      (∀ z : ℂ, z.im ≠ 0 → nevD a b z ≠ 0 ∧ ∀ t : ℝ, nevB a b z + t * nevD a b z ≠ 0) ∧
      ∀ z : ℂ, 0 < z.im → ∀ ζ : ℂ, 0 ≤ ζ.im → nevD a b z * ζ + nevB a b z ≠ 0 := by
  sorry

/-- 4.3: the Weyl inequality `∑ |qₙ(z) + I_μ(z) pₙ(z)|² ≤ Im I_μ(z) / Im z` for every solution
(Schmüdgen 2017, Proposition 5.21, (5.39)). -/
theorem tsum_norm_sq_le {a : ℕ → ℝ} (ha : ∀ n, 0 < a n) (b : ℕ → ℝ) {μ : Measure ℝ}
    (hμ : μ ∈ jacobiMeasures a b) {z : ℂ} (hz : z.im ≠ 0) :
    Summable (fun n ↦
        ‖secondKindSeq a b z n + resolventTransform μ z * firstKindSeq a b z n‖ ^ 2) ∧
      ∑' n, ‖secondKindSeq a b z n + resolventTransform μ z * firstKindSeq a b z n‖ ^ 2 ≤
        (resolventTransform μ z : ℂ).im / z.im := by
  sorry

/-- 4.3: a solution is a von Neumann solution exactly when equality holds in the Weyl inequality,
and exactly when `(x − z)⁻¹` is an `L²(μ)` limit of polynomials, for any one nonreal `z`
(Schmüdgen 2017, Theorem 6.13 and Proposition 7.10). -/
theorem polynomialsDense_iff {a : ℕ → ℝ} (ha : ∀ n, 0 < a n) (b : ℕ → ℝ) {μ : Measure ℝ}
    (hμ : μ ∈ jacobiMeasures a b) {z : ℂ} (hz : z.im ≠ 0) :
    (PolynomialsDense μ ↔
        ∑' n, ‖secondKindSeq a b z n + resolventTransform μ z * firstKindSeq a b z n‖ ^ 2 =
          (resolventTransform μ z : ℂ).im / z.im) ∧
      (PolynomialsDense μ ↔ ∃ g : ℕ → ℂ[X], Tendsto
        (fun k ↦ eLpNorm (fun x : ℝ ↦ ((x : ℂ) - z)⁻¹ - (g k).eval (x : ℂ)) 2 μ) atTop (𝓝 0)) := by
  sorry

/-- 4.4: the von Neumann solutions: for each `t ∈ ℝ ∪ {∞}` there is a self-adjoint extension of
the minimal operator in `ℓ²` whose spectral measure `μ_t` at `e₀` solves the moment problem and
has transform `−(A + t C)/(B + t D)` (`−C/D` for `t = ∞`); and a solution is a von Neumann
solution exactly when its transform is one of these (Schmüdgen 2017, Theorems 6.23 and 7.6;
Schmüdgen 2012, Theorem 16.28). -/
theorem vonNeumann_solutions {a : ℕ → ℝ} (ha : ∀ n, 0 < a n) (b : ℕ → ℝ)
    (hind : ¬ (jacobiMeasures a b).Subsingleton) :
    (∀ t : Option ℝ, ∃ (A : ℓ²(ℕ, ℂ) →ₗ.[ℂ] ℓ²(ℕ, ℂ)) (ν : Measure ℝ),
      jacobiMin a b ≤ A ∧ A ≤ jacobiMax a b ∧ IsSelfAdjoint A ∧
        IsSpectralMeasureAt A (lp.single 2 0 1) ν ∧ ν ∈ jacobiMeasures a b ∧
        ∀ z : ℂ, z.im ≠ 0 → resolventTransform ν z = -(nevNum a b t z / nevDenom a b t z)) ∧
      ∀ μ ∈ jacobiMeasures a b, PolynomialsDense μ ↔ ∃ t : Option ℝ,
        ∀ z : ℂ, z.im ≠ 0 → resolventTransform μ z = -(nevNum a b t z / nevDenom a b t z) := by
  sorry

/-- 4.5: a von Neumann solution `μ_t` is carried by the zeros of `B + t D` (of `D` for `t = ∞`),
a set with finitely many points in every bounded interval; every zero is an atom, of mass
`(∑ pₙ(x)²)⁻¹` (Schmüdgen 2017, Theorem 7.7 (i), (iii)). -/
theorem vonNeumann_atoms {a : ℕ → ℝ} (ha : ∀ n, 0 < a n) (b : ℕ → ℝ)
    (hind : ¬ (jacobiMeasures a b).Subsingleton) {t : Option ℝ} {μ : Measure ℝ}
    (hμ : μ ∈ jacobiMeasures a b)
    (ht : ∀ z : ℂ, z.im ≠ 0 → resolventTransform μ z = -(nevNum a b t z / nevDenom a b t z)) :
    (∀ x : ℝ, μ {x} ≠ 0 ↔ nevDenom a b t x = 0) ∧
      (∀ x : ℝ, μ {x} ≠ 0 → μ.real {x} = (∑' n, ‖firstKindSeq a b x n‖ ^ 2)⁻¹) ∧
      μ {x : ℝ | nevDenom a b t x ≠ 0} = 0 ∧
      ∀ R : ℝ, {x : ℝ | |x| ≤ R ∧ nevDenom a b t x = 0}.Finite := by
  sorry

/-- 4.5: maximal point masses: every solution satisfies `μ{x} ≤ (∑ pₙ(x)²)⁻¹`, with equality
exactly for the von Neumann solution carrying `x` (Schmüdgen 2017, Theorem 7.15 and
Corollary 7.17). -/
theorem measureReal_singleton_le {a : ℕ → ℝ} (ha : ∀ n, 0 < a n) (b : ℕ → ℝ)
    (hind : ¬ (jacobiMeasures a b).Subsingleton) {μ : Measure ℝ} (hμ : μ ∈ jacobiMeasures a b)
    (x : ℝ) :
    μ.real {x} ≤ (∑' n, ‖firstKindSeq a b x n‖ ^ 2)⁻¹ ∧
      (μ.real {x} = (∑' n, ‖firstKindSeq a b x n‖ ^ 2)⁻¹ ↔ PolynomialsDense μ ∧ μ {x} ≠ 0) := by
  sorry

/-- 4.5: removing one atom from a von Neumann solution leaves a moment-determinate measure
(Schmüdgen 2017, Corollary 7.18). -/
theorem isMomentDeterminate_restrict_compl_singleton {a : ℕ → ℝ} (ha : ∀ n, 0 < a n)
    (b : ℕ → ℝ) (hind : ¬ (jacobiMeasures a b).Subsingleton) {μ : Measure ℝ}
    (hμ : μ ∈ jacobiMeasures a b) (hvN : PolynomialsDense μ) {x : ℝ} (hx : μ {x} ≠ 0) :
    IsMomentDeterminate (μ.restrict {x}ᶜ) := by
  sorry

/-- 4.6: Hamburger–Nevanlinna: a Pick function with the asymptotic expansion
`F(iy) = −∑_{k ≤ n} sₖ (iy)^{−(k+1)} + o(y^{−(n+1)})` for every `n` is the transform of a finite
measure with moments `sₖ` (Schmüdgen 2017, Proposition 7.12 (ii)). -/
theorem exists_measure_of_tendsto {F : ℂ → ℂ}
    (hF : DifferentiableOn ℂ F UpperHalfPlane.upperHalfPlaneSet)
    (him : ∀ z ∈ UpperHalfPlane.upperHalfPlaneSet, 0 ≤ (F z).im) (s : ℕ → ℝ)
    (hs : ∀ n : ℕ, Tendsto (fun y : ℝ ↦ (y : ℂ) ^ (n + 1) *
      (F (y * I) + ∑ k ∈ range (n + 1), (s k : ℂ) * (y * I)⁻¹ ^ (k + 1))) atTop (𝓝 0)) :
    ∃ μ : Measure ℝ, IsFiniteMeasure μ ∧
      (∀ n : ℕ, Integrable (fun x : ℝ ↦ x ^ n) μ ∧ ∫ x, x ^ n ∂μ = s n) ∧
      ∀ z ∈ UpperHalfPlane.upperHalfPlaneSet, F z = resolventTransform μ z := by
  sorry

/-- 4.7: the Nevanlinna parametrization: in the indeterminate case every Pick function `φ` gives a
solution with transform `−(A + φ C)/(B + φ D)` on the upper half-plane, and every solution is of
this form or is the von Neumann solution `−C/D` (Schmüdgen 2017, Theorem 7.13; Schmüdgen 2012,
Theorem 16.34). -/
theorem nevanlinna_parametrization {a : ℕ → ℝ} (ha : ∀ n, 0 < a n) (b : ℕ → ℝ)
    (hind : ¬ (jacobiMeasures a b).Subsingleton) :
    (∀ φ : ℂ → ℂ, DifferentiableOn ℂ φ UpperHalfPlane.upperHalfPlaneSet →
      (∀ z ∈ UpperHalfPlane.upperHalfPlaneSet, 0 ≤ (φ z).im) →
      ∃ μ ∈ jacobiMeasures a b, ∀ z ∈ UpperHalfPlane.upperHalfPlaneSet,
        resolventTransform μ z =
          -((nevA a b z + φ z * nevC a b z) / (nevB a b z + φ z * nevD a b z))) ∧
      ∀ μ ∈ jacobiMeasures a b,
        (∀ z ∈ UpperHalfPlane.upperHalfPlaneSet,
            resolventTransform μ z = -(nevC a b z / nevD a b z)) ∨
          ∃ φ : ℂ → ℂ, DifferentiableOn ℂ φ UpperHalfPlane.upperHalfPlaneSet ∧
            (∀ z ∈ UpperHalfPlane.upperHalfPlaneSet, 0 ≤ (φ z).im) ∧
            ∀ z ∈ UpperHalfPlane.upperHalfPlaneSet, resolventTransform μ z =
              -((nevA a b z + φ z * nevC a b z) / (nevB a b z + φ z * nevD a b z)) := by
  sorry

end Indeterminate

/-! ## Supplier contracts -/

#check @LinearPMap.adjoint
#check @LinearPMap.closure
#check @LinearPMap.domRestrict
#check @LinearPMap.IsFormalAdjoint
#check @MeasureTheory.resolventTransform
#check @MeasureTheory.eLpNorm
#check @MeasureTheory.MemLp
#check @MeasureTheory.Measure.withDensity
#check @Polynomial.aeval
#check @lp.coeFn_add
#check @lp.coeFn_smul
#check @Real.geom_mean_le_arith_mean_weighted
#check @Stirling.le_factorial_stirling
#check @Orthonormal.tsum_inner_products_le

/-! Tau Ceti contracts. -/

#check @MeasureTheory.tendsto_mul_im_resolventTransform
#check @TauCeti.Probability.logNormalMomentPerturbation
#check @TauCeti.Measure.ext_of_forall_integral_pow_eq_of_exists_integrable_exp
#check @TauCeti.Measure.ext_of_forall_integral_pow_eq_of_support
#check @TauCeti.Probability.integral_pow_logNormalMomentPerturbation
#check @TauCeti.Probability.injOn_logNormalMomentPerturbation
#check @MeasureTheory.Measure.ext_of_resolventTransform
#check @MeasureTheory.tendsto_mul_I_pow_mul_resolventTransform_add_sum
#check @TauCeti.exists_isFiniteMeasure_eq_nevanlinnaKernel_add
#check @LinearPMap.isSelfAdjoint_of_surjective_addSub

end TauCetiRoadmap.JacobiOperatorsAndIndeterminateMomentProblems
