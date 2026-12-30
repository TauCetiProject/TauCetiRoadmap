import Mathlib
import TauCeti.Analysis.Semigroups.GrowthBound
import TauCeti.Analysis.Semigroups.Restrict
import TauCeti.Analysis.InnerProductSpace.LinearPMap.AdjointComp
import TauCeti.Probability.Concentration.Poincare.LogSobolev

/-!
# Kinetic hypocoercivity: target signatures

`README.md` is the roadmap; this file is not, and it is not an exhaustive checklist. It states
the headline theorems of the roadmap, and the numbered theorem targets that can be stated, against
the pinned APIs: Tau Ceti's strongly continuous semigroups
(`TauCeti.Semigroups.StronglyContinuousSemigroup`, its `generator`, `HasGrowthBound` and
`restrict`), Mathlib's unbounded operators (`LinearPMap`, `LinearPMap.HasCore`,
`LinearPMap.adjoint`), Tau Ceti's `LinearPMap.adjointComp`, Mathlib's orthogonal projections
(`Submodule.starProjection`) and Tau Ceti's `MeasureTheory.Measure.PoincareInequality`.

Every numbered theorem target of the README is stated. The two analytic hypotheses of the
roadmap are explicit binders: the Langevin operator on compactly supported smooth functions has
a closure that generates the semigroup (`GeneratesLangevin`, §4.4), and in Layer 3 the twisted
norm is studied on a subspace invariant under the operators. Villani's decay statement in `H¹`,
which needs a semigroup on `H¹` as a further hypothesis, is a remark of the README (§3.2) and is
not stated.

Copied definition: `gibbsMeasure` is copied verbatim from the roadmap MarkovDiffusionOperators
(Layer 9); the copy is to be replaced by that declaration.
-/

open MeasureTheory Filter TauCeti.Semigroups
open scoped InnerProductSpace Topology NNReal ENNReal

namespace TauCetiRoadmap.KineticHypocoercivity

/-! ## Layer 1: the auxiliary operator -/

section Abstract

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] [CompleteSpace H]

/-- §1.1. The composite `A ∘ P` of an unbounded operator `A` with a bounded operator `P`, on its
natural domain `{x | P x ∈ D(A)}`. -/
noncomputable def compRight (A : H →ₗ.[ℝ] H) (P : H →L[ℝ] H) : H →ₗ.[ℝ] H where
  domain := A.domain.comap (P : H →ₗ[ℝ] H)
  toFun := A.toFun ∘ₗ (P : H →ₗ[ℝ] H).restrict (fun _ hx => hx)

/-- §1.1. `B` is an auxiliary operator of `T`: for every `h`, the vector `B h` lies in the domain
of `T` and solves `⟪B h, g⟫ + ⟪T (B h), T g⟫ = ⟪h, T g⟫` for every `g` in the domain of `T`. -/
def IsAuxiliaryOperator (T : H →ₗ.[ℝ] H) (B : H →L[ℝ] H) : Prop :=
  ∀ h : H, ∃ hB : B h ∈ T.domain, ∀ g : T.domain,
    ⟪B h, (g : H)⟫_ℝ + ⟪T ⟨B h, hB⟩, T g⟫_ℝ = ⟪h, T g⟫_ℝ

/-- §1.1. A closed operator has exactly one bounded auxiliary operator. -/
theorem existsUnique_isAuxiliaryOperator (T : H →ₗ.[ℝ] H) (hT : T.IsClosed) :
    ∃! B : H →L[ℝ] H, IsAuxiliaryOperator T B := by
  sorry

/-- §1.1. For a densely defined `T`, the auxiliary operator is `(1 + T†T)⁻¹ T†` on the domain of
`T†`: `B h` lies in the domain of `T†T` and `B h + T†T (B h) = T† h`. -/
theorem IsAuxiliaryOperator.mem_graph_adjointComp {T : H →ₗ.[ℝ] H} {B : H →L[ℝ] H}
    (hd : Dense (T.domain : Set H)) (hB : IsAuxiliaryOperator T B) (h : T.adjoint.domain) :
    (B h, T.adjoint h - B h) ∈ T.adjointComp.graph := by
  sorry

/-- §1.2. The auxiliary operator of `A ∘ P`, for `A` antisymmetric and `P` the orthogonal
projection onto `K`, takes values in `K`; if `P (D) ⊆ D(A)` and `P A P = 0` on a dense subspace
`D`, then `‖B h‖ ≤ ‖h - P h‖ / 2` for every `h`, and `‖A (B x)‖ ≤ ‖x - P x‖` for `x ∈ D`. -/
theorem IsAuxiliaryOperator.norm_le (A : H →ₗ.[ℝ] H)
    (hA : ∀ x y : A.domain, ⟪A x, (y : H)⟫_ℝ = -⟪(x : H), A y⟫_ℝ)
    (K : Submodule ℝ H) [K.HasOrthogonalProjection] (D : Submodule ℝ H)
    (hD : Dense (D : Set H)) (hPD : ∀ x ∈ D, K.starProjection x ∈ A.domain)
    (hPAP : ∀ x ∈ D, ∀ y, (K.starProjection x, y) ∈ A.graph → K.starProjection y = 0)
    {B : H →L[ℝ] H} (hB : IsAuxiliaryOperator (compRight A K.starProjection) B) :
    (∀ h, B h ∈ K) ∧ (∀ h, ‖B h‖ ≤ ‖h - K.starProjection h‖ / 2) ∧
      ∀ x ∈ D, ∀ y, (B x, y) ∈ A.graph → ‖y‖ ≤ ‖x - K.starProjection x‖ := by
  sorry

/-- §1.3. First criterion for the auxiliary bounds: if `S (D) ⊆ D(A)` and `P A S = c • P A` on
`D`, then `‖B (S x)‖ ≤ |c| / 2 · ‖x - P x‖` for `x ∈ D`. -/
theorem IsAuxiliaryOperator.norm_comp_sym_le (A S : H →ₗ.[ℝ] H)
    (hA : ∀ x y : A.domain, ⟪A x, (y : H)⟫_ℝ = -⟪(x : H), A y⟫_ℝ)
    (K : Submodule ℝ H) [K.HasOrthogonalProjection] (D : Submodule ℝ H)
    (hDA : D ≤ A.domain) (hPD : ∀ x ∈ D, K.starProjection x ∈ A.domain)
    (hPAP : ∀ x ∈ D, ∀ y, (K.starProjection x, y) ∈ A.graph → K.starProjection y = 0)
    (hSA : ∀ x ∈ D, ∀ y, (x, y) ∈ S.graph → y ∈ A.domain) (c : ℝ)
    (hPAS : ∀ x ∈ D, ∀ y z w, (x, y) ∈ S.graph → (y, z) ∈ A.graph → (x, w) ∈ A.graph →
      K.starProjection z = c • K.starProjection w)
    {B : H →L[ℝ] H} (hB : IsAuxiliaryOperator (compRight A K.starProjection) B) :
    ∀ x ∈ D, ∀ y, (x, y) ∈ S.graph → ‖B y‖ ≤ |c| / 2 * ‖x - K.starProjection x‖ := by
  sorry

/-- §1.3. Second criterion for the auxiliary bounds: if the vectors `x - P A² P x`, `x ∈ D`, are
dense (essential self-adjointness of `P A² P` on `D`) and `‖A² P x‖ ≤ c ‖x - P A² P x‖` on `D`,
then `‖B (A (1 - P) x)‖ ≤ c ‖x - P x‖` for every `x` with `x, P x ∈ D(A)`. -/
theorem IsAuxiliaryOperator.norm_comp_anti_le (A : H →ₗ.[ℝ] H)
    (hA : ∀ x y : A.domain, ⟪A x, (y : H)⟫_ℝ = -⟪(x : H), A y⟫_ℝ)
    (K : Submodule ℝ H) [K.HasOrthogonalProjection] (D : Submodule ℝ H)
    (hess : Dense {w : H | ∃ x ∈ D, ∃ y z, (K.starProjection x, y) ∈ A.graph ∧
      (y, z) ∈ A.graph ∧ w = x - K.starProjection z})
    (c : ℝ) (hc : ∀ x ∈ D, ∀ y z, (K.starProjection x, y) ∈ A.graph → (y, z) ∈ A.graph →
      ‖z‖ ≤ c * ‖x - K.starProjection z‖)
    {B : H →L[ℝ] H} (hB : IsAuxiliaryOperator (compRight A K.starProjection) B) :
    ∀ x y z, (x, y) ∈ A.graph → (K.starProjection x, z) ∈ A.graph →
      ‖B (y - z)‖ ≤ c * ‖x - K.starProjection x‖ := by
  sorry

/-- §1.4. Macroscopic coercivity on the core, `Λ_M ‖P x‖² ≤ ‖A P x‖²` for `x ∈ D`, together with
the essential self-adjointness of `P A² P` on `D`, gives
`Λ_M / (1 + Λ_M) · ‖P x‖² ≤ ⟪B (A P x), P x⟫` for every `x` with `P x ∈ D(A)`. -/
theorem IsAuxiliaryOperator.inner_comp_anti_proj_ge (A : H →ₗ.[ℝ] H) (hAc : A.IsClosed)
    (hA : ∀ x y : A.domain, ⟪A x, (y : H)⟫_ℝ = -⟪(x : H), A y⟫_ℝ)
    (K : Submodule ℝ H) [K.HasOrthogonalProjection] (D : Submodule ℝ H)
    (hess : Dense {w : H | ∃ x ∈ D, ∃ y z, (K.starProjection x, y) ∈ A.graph ∧
      (y, z) ∈ A.graph ∧ w = x - K.starProjection z})
    {ΛM : ℝ} (hΛM : 0 < ΛM)
    (hmacro : ∀ x ∈ D, ∀ y, (K.starProjection x, y) ∈ A.graph →
      ΛM * ‖K.starProjection x‖ ^ 2 ≤ ‖y‖ ^ 2)
    {B : H →L[ℝ] H} (hB : IsAuxiliaryOperator (compRight A K.starProjection) B) :
    ∀ x y, (K.starProjection x, y) ∈ A.graph →
      ΛM / (1 + ΛM) * ‖K.starProjection x‖ ^ 2 ≤ ⟪B y, K.starProjection x⟫_ℝ := by
  sorry

/-! ## Layer 2: exponential decay in the abstract setting -/

/-- §2.1. Lyapunov lemma: a bounded operator `M` whose quadratic form is comparable to `‖x‖²`
(`a ‖x‖² ≤ ⟪M x, x⟫ ≤ b ‖x‖²`, `0 < a ≤ b`) and decreases along the generator `L`
(`⟪M (L x), x⟫ + ⟪M x, L x⟫ ≤ -2 λ ⟪M x, x⟫` on the domain of `L`) gives the growth bound
`‖T t‖ ≤ √(b / a) e^{-λ t}`. -/
theorem hasGrowthBound_of_form_dissipation (T : StronglyContinuousSemigroup H) (M : H →L[ℝ] H)
    {a b lam : ℝ} (ha : 0 < a) (hab : a ≤ b) (hlow : ∀ x, a * ‖x‖ ^ 2 ≤ ⟪M x, x⟫_ℝ)
    (hup : ∀ x, ⟪M x, x⟫_ℝ ≤ b * ‖x‖ ^ 2)
    (hdiss : ∀ x : T.generator.domain,
      ⟪M (T.generator x), (x : H)⟫_ℝ + ⟪M x, T.generator x⟫_ℝ ≤ -2 * lam * ⟪M x, (x : H)⟫_ℝ) :
    T.HasGrowthBound (-lam) (Real.sqrt (b / a)) := by
  sorry

/-- §2.2. The standing hypotheses of the abstract theorem, for a semigroup `T` with generator
`L`, operators `S` and `A`, the orthogonal projection `P` onto `K`, a core `D` and a bounded
operator `B`: `D` is a core of `L` with `L = S - A` on `D`; `S` symmetric, `A` closed and
antisymmetric; `S = 0` on `K` (so `K ⊆ D(S)`); `P (D) ⊆ D(A)`;
`P A P = 0` on `D`; microscopic coercivity with constant `Λm`; macroscopic coercivity on `D`
with constant `ΛM` and essential self-adjointness of `P A² P` on `D`; `B` the auxiliary operator
of `A ∘ P`; the auxiliary bounds with constants `c₁` and `c₂`. -/
structure HypocoercivityHypotheses (T : StronglyContinuousSemigroup H) (S A : H →ₗ.[ℝ] H)
    (K : Submodule ℝ H) [K.HasOrthogonalProjection] (D : Submodule ℝ H) (B : H →L[ℝ] H)
    (Λm ΛM c₁ c₂ : ℝ) : Prop where
  hasCore : T.generator.HasCore D
  le_sym : D ≤ S.domain
  le_anti : D ≤ A.domain
  generator_eq : ∀ x ∈ D, ∀ y z, (x, y) ∈ S.graph → (x, z) ∈ A.graph →
    (x, y - z) ∈ T.generator.graph
  sym : ∀ x y : S.domain, ⟪S x, (y : H)⟫_ℝ = ⟪(x : H), S y⟫_ℝ
  anti : ∀ x y : A.domain, ⟪A x, (y : H)⟫_ℝ = -⟪(x : H), A y⟫_ℝ
  closed_anti : A.IsClosed
  sym_proj : ∀ x ∈ K, ((x, 0) : H × H) ∈ S.graph
  proj_core : ∀ x ∈ D, K.starProjection x ∈ A.domain
  algebraic : ∀ x ∈ D, ∀ y, (K.starProjection x, y) ∈ A.graph → K.starProjection y = 0
  microscopic : ∀ x ∈ D, ∀ y, (x, y) ∈ S.graph → Λm * ‖x - K.starProjection x‖ ^ 2 ≤ -⟪y, x⟫_ℝ
  macroscopic : ∀ x ∈ D, ∀ y, (K.starProjection x, y) ∈ A.graph →
    ΛM * ‖K.starProjection x‖ ^ 2 ≤ ‖y‖ ^ 2
  essSelfAdjoint : Dense {w : H | ∃ x ∈ D, ∃ y z, (K.starProjection x, y) ∈ A.graph ∧
    (y, z) ∈ A.graph ∧ w = x - K.starProjection z}
  aux : IsAuxiliaryOperator (compRight A K.starProjection) B
  bound_sym : ∀ x ∈ D, ∀ y, (x, y) ∈ S.graph → ‖B y‖ ≤ c₁ * ‖x - K.starProjection x‖
  bound_anti : ∀ x ∈ D, ∀ y z, (x, y) ∈ A.graph → (K.starProjection x, z) ∈ A.graph →
    ‖B (y - z)‖ ≤ c₂ * ‖x - K.starProjection x‖

/-- §2.2. The largest admissible weight of the auxiliary term:
`ε₀ = Λm / (2 (1 + c) (1 + (1 + c) / (2 μ)))` with `μ = ΛM / (1 + ΛM)`. -/
noncomputable def admissibleWeight (Λm ΛM c : ℝ) : ℝ :=
  Λm / (2 * (1 + c) * (1 + (1 + c) / (2 * (ΛM / (1 + ΛM)))))

/-- §2.2. Entropy dissipation on the whole generator domain: for `0 < ε ≤ ε₀`,
`ε μ / 2 · ‖x‖² ≤ -⟪L x, x⟫ - ε ⟪B (L x), x⟫ - ε ⟪B x, L x⟫`, `μ = ΛM / (1 + ΛM)`. -/
theorem HypocoercivityHypotheses.dissipation_ge {T : StronglyContinuousSemigroup H}
    {S A : H →ₗ.[ℝ] H} {K : Submodule ℝ H} [K.HasOrthogonalProjection] {D : Submodule ℝ H}
    {B : H →L[ℝ] H} {Λm ΛM c₁ c₂ : ℝ} (hyp : HypocoercivityHypotheses T S A K D B Λm ΛM c₁ c₂)
    (hΛm : 0 < Λm) (hΛM : 0 < ΛM) (hc₁ : 0 ≤ c₁) (hc₂ : 0 ≤ c₂) {ε : ℝ} (hε : 0 < ε)
    (hε₀ : ε ≤ admissibleWeight Λm ΛM (c₁ + c₂)) (x : T.generator.domain) :
    ε * (ΛM / (1 + ΛM)) / 2 * ‖(x : H)‖ ^ 2 ≤
      -⟪T.generator x, (x : H)⟫_ℝ - ε * ⟪B (T.generator x), (x : H)⟫_ℝ -
        ε * ⟪B x, T.generator x⟫_ℝ := by
  sorry

/-- §2.3. Abstract `L²` hypocoercivity: for `0 < ε ≤ ε₀` and `ε < 1`, the semigroup has the
growth bound `‖T t‖ ≤ √((1 + ε) / (1 - ε)) · e^{-ε μ t / (2 (1 + ε))}`, `μ = ΛM / (1 + ΛM)`. -/
theorem HypocoercivityHypotheses.hasGrowthBound {T : StronglyContinuousSemigroup H}
    {S A : H →ₗ.[ℝ] H} {K : Submodule ℝ H} [K.HasOrthogonalProjection] {D : Submodule ℝ H}
    {B : H →L[ℝ] H} {Λm ΛM c₁ c₂ : ℝ} (hyp : HypocoercivityHypotheses T S A K D B Λm ΛM c₁ c₂)
    (hΛm : 0 < Λm) (hΛM : 0 < ΛM) (hc₁ : 0 ≤ c₁) (hc₂ : 0 ≤ c₂) {ε : ℝ} (hε : 0 < ε)
    (hε₀ : ε ≤ admissibleWeight Λm ΛM (c₁ + c₂)) (hε₁ : ε < 1) :
    T.HasGrowthBound (-(ε * (ΛM / (1 + ΛM)) / (2 * (1 + ε))))
      (Real.sqrt ((1 + ε) / (1 - ε))) := by
  sorry

end Abstract

/-! ## Layer 3: Villani's twisted norm -/

section Villani

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] {S : Submodule ℝ H} {m : ℕ}

/-- §3.1. The length `(∑ᵢ ‖vᵢ‖²)^{1/2}` of a finite family of vectors. -/
noncomputable def familyNorm {ι : Type*} [Fintype ι] (v : ι → H) : ℝ :=
  Real.sqrt (∑ i, ‖v i‖ ^ 2)

/-- §3.1. The commutators `Cᵢ = Aᵢ B - B Aᵢ`. -/
def villaniC (A : Fin m → Module.End ℝ S) (B : Module.End ℝ S) (i : Fin m) : Module.End ℝ S :=
  A i * B - B * A i

/-- §3.1. The twisted bilinear form
`((h, k)) = ⟪h, k⟫ + a ⟪A h, A k⟫ + b (⟪A h, C k⟫ + ⟪A k, C h⟫) + c ⟪C h, C k⟫`. -/
noncomputable def twistedForm (A : Fin m → Module.End ℝ S) (B : Module.End ℝ S) (a b c : ℝ)
    (h k : S) : ℝ :=
  ⟪(h : H), (k : H)⟫_ℝ + a * ∑ i, ⟪(A i h : H), (A i k : H)⟫_ℝ +
    b * ∑ i, (⟪(A i h : H), (villaniC A B i k : H)⟫_ℝ + ⟪(A i k : H), (villaniC A B i h : H)⟫_ℝ) +
    c * ∑ i, ⟪(villaniC A B i h : H), (villaniC A B i k : H)⟫_ℝ

/-- §3.1. The scale `s = 1 / (18 M²)`, `M = max(1, α, β)`, of the weights `a = s⁴`, `b = s⁶`,
`c = s⁷`. -/
noncomputable def villaniScale (α β : ℝ) : ℝ :=
  1 / (18 * max 1 (max α β) ^ 2)

/-- §3.1. Villani's twisted-norm inequality: for `L = ∑ⱼ Aⱼ* Aⱼ + B` on an invariant subspace
`S`, `B` antisymmetric, `A` and `A*` commuting with `C`, the `Aᵢ` commuting with each other,
`[A, A*]` `α`-bounded relative to `I` and `A`, and `[C, B]` `β`-bounded relative to `A`, `A²`,
`C` and `CA`, one has `((h, L h)) ≥ (s⁶ / 2) (‖A h‖² + ‖C h‖²)` for the weights
`(s⁴, s⁶, s⁷)`. -/
theorem twistedForm_generator_ge (A A' : Fin m → Module.End ℝ S) (B : Module.End ℝ S)
    {α β : ℝ} (hα0 : 0 ≤ α) (hβ0 : 0 ≤ β)
    (hadj : ∀ i (x y : S), ⟪(A i x : H), (y : H)⟫_ℝ = ⟪(x : H), (A' i y : H)⟫_ℝ)
    (hanti : ∀ x y : S, ⟪(B x : H), (y : H)⟫_ℝ = -⟪(x : H), (B y : H)⟫_ℝ)
    (hAA : ∀ i j, A i * A j = A j * A i)
    (hAC : ∀ i j, A i * villaniC A B j = villaniC A B j * A i)
    (hA'C : ∀ i j, A' i * villaniC A B j = villaniC A B j * A' i)
    (hα : ∀ y : Fin m → S, familyNorm (fun i => (∑ j, (A i * A' j - A' j * A i) (y j) : H)) ≤
      α * (familyNorm (fun j => (y j : H)) +
        familyNorm (fun p : Fin m × Fin m => (A p.1 (y p.2) : H))))
    (hβ : ∀ h : S, familyNorm (fun i => ((villaniC A B i * B - B * villaniC A B i) h : H)) ≤
      β * (familyNorm (fun i => (A i h : H)) +
        familyNorm (fun p : Fin m × Fin m => (A p.1 (A p.2 h) : H)) +
        familyNorm (fun i => (villaniC A B i h : H)) +
        familyNorm (fun p : Fin m × Fin m => (villaniC A B p.1 (A p.2 h) : H))))
    (h : S) :
    villaniScale α β ^ 6 / 2 *
        (familyNorm (fun i => (A i h : H)) ^ 2 + familyNorm (fun i => (villaniC A B i h : H)) ^ 2) ≤
      twistedForm A B (villaniScale α β ^ 4) (villaniScale α β ^ 6) (villaniScale α β ^ 7) h
        ((∑ j, A' j * A j + B) h) := by
  sorry

/-- §3.2. Under the hypotheses of §3.1, at every `h` with `κ ‖h‖² ≤ ‖A h‖² + ‖C h‖²`, `κ > 0`:
`((h, L h)) ≥ λ ((h, h))` with `λ = s⁶ min(1, κ) / (4 (1 + √s))`. -/
theorem twistedForm_generator_ge_coercive (A A' : Fin m → Module.End ℝ S) (B : Module.End ℝ S)
    {α β : ℝ} (hα0 : 0 ≤ α) (hβ0 : 0 ≤ β)
    (hadj : ∀ i (x y : S), ⟪(A i x : H), (y : H)⟫_ℝ = ⟪(x : H), (A' i y : H)⟫_ℝ)
    (hanti : ∀ x y : S, ⟪(B x : H), (y : H)⟫_ℝ = -⟪(x : H), (B y : H)⟫_ℝ)
    (hAA : ∀ i j, A i * A j = A j * A i)
    (hAC : ∀ i j, A i * villaniC A B j = villaniC A B j * A i)
    (hA'C : ∀ i j, A' i * villaniC A B j = villaniC A B j * A' i)
    (hα : ∀ y : Fin m → S, familyNorm (fun i => (∑ j, (A i * A' j - A' j * A i) (y j) : H)) ≤
      α * (familyNorm (fun j => (y j : H)) +
        familyNorm (fun p : Fin m × Fin m => (A p.1 (y p.2) : H))))
    (hβ : ∀ h : S, familyNorm (fun i => ((villaniC A B i * B - B * villaniC A B i) h : H)) ≤
      β * (familyNorm (fun i => (A i h : H)) +
        familyNorm (fun p : Fin m × Fin m => (A p.1 (A p.2 h) : H)) +
        familyNorm (fun i => (villaniC A B i h : H)) +
        familyNorm (fun p : Fin m × Fin m => (villaniC A B p.1 (A p.2 h) : H))))
    {κ : ℝ} (hκ : 0 < κ) (h : S)
    (hcoer : κ * ‖(h : H)‖ ^ 2 ≤
      familyNorm (fun i => (A i h : H)) ^ 2 + familyNorm (fun i => (villaniC A B i h : H)) ^ 2) :
    villaniScale α β ^ 6 * min 1 κ / (4 * (1 + Real.sqrt (villaniScale α β))) *
        twistedForm A B (villaniScale α β ^ 4) (villaniScale α β ^ 6) (villaniScale α β ^ 7) h h ≤
      twistedForm A B (villaniScale α β ^ 4) (villaniScale α β ^ 6) (villaniScale α β ^ 7) h
        ((∑ j, A' j * A j + B) h) := by
  sorry

end Villani

/-! ## Layer 4: the Langevin dynamics -/

section Gibbs

variable {d : ℕ}

/-- Copy of `gibbsMeasure` of the roadmap MarkovDiffusionOperators (Layer 9), the Gibbs
probability measure `e^{-V} dx / Z`; the copy is to be replaced by that declaration. -/
noncomputable def gibbsMeasure (V : EuclideanSpace ℝ (Fin d) → ℝ) :
    Measure (EuclideanSpace ℝ (Fin d)) :=
  volume.tilted (fun x => -V x)

end Gibbs

section Langevin

variable {d : ℕ}

/-- §4.1. The Gaussian law `N(0, β⁻¹ I)` of the velocity, the image of the standard Gaussian
under `v ↦ β^{-1/2} v`. -/
noncomputable def velocityGaussian (d : ℕ) (β : ℝ) : Measure (EuclideanSpace ℝ (Fin d)) :=
  (ProbabilityTheory.stdGaussian (EuclideanSpace ℝ (Fin d))).map fun v => (Real.sqrt β)⁻¹ • v

/-- §4.1. The invariant measure `μ_{Φ,β} = μ_Φ ⊗ N(0, β⁻¹ I)` on phase space. -/
noncomputable def langevinMeasure (Φ : EuclideanSpace ℝ (Fin d) → ℝ) (β : ℝ) :
    Measure (EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d)) :=
  (gibbsMeasure Φ).prod (velocityGaussian d β)

/-- §4.1. The invariant measure is finite: a product of a zero-or-probability measure and a
probability measure. -/
instance (Φ : EuclideanSpace ℝ (Fin d) → ℝ) (β : ℝ) :
    IsFiniteMeasure (langevinMeasure Φ β) := by
  have : IsFiniteMeasure (gibbsMeasure Φ) := by
    unfold gibbsMeasure
    infer_instance
  have : IsProbabilityMeasure (velocityGaussian d β) := by
    unfold velocityGaussian
    infer_instance
  unfold langevinMeasure
  infer_instance

/-- §4.1. The symmetric part `S f = -α ω·∇_ω f + (α / β) Δ_ω f` of the Langevin operator. -/
noncomputable def langevinSym (α β : ℝ)
    (f : EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d) → ℝ)
    (z : EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d)) : ℝ :=
  -α * fderiv ℝ f z (0, z.2) + α / β * ∑ i, fderiv ℝ (fun w => fderiv ℝ f w
    (0, EuclideanSpace.single i 1)) z (0, EuclideanSpace.single i 1)

/-- §4.1. The antisymmetric part `A f = -ω·∇_x f + β⁻¹ ∇Φ·∇_ω f` of the Langevin operator. -/
noncomputable def langevinAnti (Φ : EuclideanSpace ℝ (Fin d) → ℝ) (β : ℝ)
    (f : EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d) → ℝ)
    (z : EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d)) : ℝ :=
  -fderiv ℝ f z (z.2, 0) + β⁻¹ * fderiv ℝ f z (0, gradient Φ z.1)

/-- §4.1. The Langevin operator `L = S - A`, that is
`L f = ω·∇_x f - α ω·∇_ω f - β⁻¹ ∇Φ·∇_ω f + (α / β) Δ_ω f`. -/
noncomputable def langevinOp (Φ : EuclideanSpace ℝ (Fin d) → ℝ) (α β : ℝ)
    (f : EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d) → ℝ)
    (z : EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d)) : ℝ :=
  langevinSym α β f z - langevinAnti Φ β f z

/-- §4.1. The velocity average `f_S(x) = ∫ f(x, v) dN(0, β⁻¹ I)(v)`. -/
noncomputable def velocityAverage (β : ℝ)
    (f : EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d) → ℝ)
    (x : EuclideanSpace ℝ (Fin d)) : ℝ :=
  ∫ v, f (x, v) ∂velocityGaussian d β

/-- §4.2. The Gibbs generator `Δ u - ∇Φ·∇u` on functions of the position. -/
noncomputable def gibbsGenerator (Φ : EuclideanSpace ℝ (Fin d) → ℝ)
    (u : EuclideanSpace ℝ (Fin d) → ℝ) (x : EuclideanSpace ℝ (Fin d)) : ℝ :=
  ∑ i, fderiv ℝ (fun y => fderiv ℝ u y (EuclideanSpace.single i 1)) x
    (EuclideanSpace.single i 1) - fderiv ℝ u x (gradient Φ x)

/-- §4.4. The closed subspace of mean-zero elements of `L²(μ)`, the orthogonal complement of the
constants. -/
noncomputable def meanZero {X : Type*} [MeasurableSpace X] (μ : Measure X) [IsFiniteMeasure μ] :
    Submodule ℝ (Lp ℝ 2 μ) :=
  (ℝ ∙ Lp.const 2 μ (1 : ℝ))ᗮ

/-- §4.4. The generation hypothesis: the generator of `T` is the closure of the Langevin operator
on compactly supported smooth functions. It extends that operator, and every element of its
graph is a graph-norm limit of compactly supported smooth functions. -/
structure GeneratesLangevin (Φ : EuclideanSpace ℝ (Fin d) → ℝ) (α β : ℝ)
    (T : StronglyContinuousSemigroup (Lp ℝ 2 (langevinMeasure Φ β))) : Prop where
  extends_op : ∀ f : EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d) → ℝ,
    ContDiff ℝ (⊤ : ℕ∞) f → HasCompactSupport f →
      ∀ (hf : MemLp f 2 (langevinMeasure Φ β))
        (hLf : MemLp (langevinOp Φ α β f) 2 (langevinMeasure Φ β)),
        (hf.toLp f, hLf.toLp (langevinOp Φ α β f)) ∈ T.generator.graph
  closure_op : ∀ g : T.generator.domain,
    ∃ u : ℕ → EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d) → ℝ,
      (∀ n, ContDiff ℝ (⊤ : ℕ∞) (u n) ∧ HasCompactSupport (u n)) ∧
      Tendsto (fun n => eLpNorm (fun z => u n z - (g : Lp ℝ 2 (langevinMeasure Φ β)) z) 2
        (langevinMeasure Φ β)) atTop (𝓝 0) ∧
      Tendsto (fun n => eLpNorm (fun z => langevinOp Φ α β (u n) z -
        (T.generator g : Lp ℝ 2 (langevinMeasure Φ β)) z) 2 (langevinMeasure Φ β)) atTop (𝓝 0)

/-- §4.1. Microscopic coercivity: for compactly supported smooth `f`,
`α ∫ (f - f_S)² dμ_{Φ,β} ≤ -∫ (S f) f dμ_{Φ,β}`. -/
theorem langevin_microscopic_coercivity (Φ : EuclideanSpace ℝ (Fin d) → ℝ) (hΦ : Measurable Φ)
    {α β : ℝ} (hα : 0 < α) (hβ : 0 < β)
    (f : EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d) → ℝ) (hf : ContDiff ℝ (⊤ : ℕ∞) f)
    (hfc : HasCompactSupport f) :
    α * ∫ z, (f z - velocityAverage β f z.1) ^ 2 ∂langevinMeasure Φ β ≤
      -∫ z, langevinSym α β f z * f z ∂langevinMeasure Φ β := by
  sorry

/-- §4.2. Essential self-adjointness of the Gibbs generator: for `Φ` of class `C¹` and `t ≥ 0`,
the functions `v - t (Δ v - ∇Φ·∇v)`, `v` compactly supported and smooth, are dense in
`L²(μ_Φ)`. -/
theorem gibbsGenerator_range_dense (Φ : EuclideanSpace ℝ (Fin d) → ℝ) (hΦ : ContDiff ℝ 1 Φ)
    {t : ℝ} (ht : 0 ≤ t) :
    Dense {g : Lp ℝ 2 (gibbsMeasure Φ) | ∃ v : EuclideanSpace ℝ (Fin d) → ℝ,
      ContDiff ℝ (⊤ : ℕ∞) v ∧ HasCompactSupport v ∧
        (g : EuclideanSpace ℝ (Fin d) → ℝ) =ᵐ[gibbsMeasure Φ]
          fun x => v x - t * gibbsGenerator Φ v x} := by
  sorry

/-- §4.2. Essential self-adjointness of the macroscopic operator, for `Φ` of class `C¹`: the
functions `f - β⁻¹ (Δ f_S - ∇Φ·∇f_S)`, `f` compactly supported and smooth, are dense in
`L²(μ_{Φ,β})`. -/
theorem langevin_macroscopic_dense (Φ : EuclideanSpace ℝ (Fin d) → ℝ) (hΦ : ContDiff ℝ 1 Φ)
    (hint : Integrable (fun x => Real.exp (-Φ x))) {β : ℝ} (hβ : 0 < β) :
    Dense {g : Lp ℝ 2 (langevinMeasure Φ β) | ∃ f : EuclideanSpace ℝ (Fin d) ×
      EuclideanSpace ℝ (Fin d) → ℝ, ContDiff ℝ (⊤ : ℕ∞) f ∧ HasCompactSupport f ∧
        (g : EuclideanSpace ℝ (Fin d) × EuclideanSpace ℝ (Fin d) → ℝ) =ᵐ[langevinMeasure Φ β]
          fun z => f z - β⁻¹ * gibbsGenerator Φ (velocityAverage β f) z.1} := by
  sorry

/-- §4.3. The weighted elliptic estimate: for `Φ` of class `C²` with `‖∇²Φ‖ ≤ c (1 + ‖∇Φ‖)`
(operator norm), there is `C` with
`‖∇²v‖ + ‖|∇Φ| |∇v|‖ ≤ C ‖v - ∫ v dμ_Φ - β⁻¹ (Δ v - ∇Φ·∇v)‖` in `L²(μ_Φ)` for every compactly
supported smooth `v`. -/
theorem gibbs_elliptic_estimate (Φ : EuclideanSpace ℝ (Fin d) → ℝ) (hΦ : ContDiff ℝ 2 Φ)
    (hint : Integrable (fun x => Real.exp (-Φ x))) {c : ℝ}
    (hHess : ∀ x, ‖fderiv ℝ (fderiv ℝ Φ) x‖ ≤ c * (1 + ‖fderiv ℝ Φ x‖)) {β : ℝ} (hβ : 0 < β) :
    ∃ C : ℝ, ∀ v : EuclideanSpace ℝ (Fin d) → ℝ, ContDiff ℝ (⊤ : ℕ∞) v → HasCompactSupport v →
      Real.sqrt (∫ x, ‖fderiv ℝ (fderiv ℝ v) x‖ ^ 2 ∂gibbsMeasure Φ) +
          Real.sqrt (∫ x, ‖fderiv ℝ Φ x‖ ^ 2 * ‖fderiv ℝ v x‖ ^ 2 ∂gibbsMeasure Φ) ≤
        C * Real.sqrt (∫ x, (v x - ∫ y, v y ∂gibbsMeasure Φ -
          β⁻¹ * gibbsGenerator Φ v x) ^ 2 ∂gibbsMeasure Φ) := by
  sorry

/-- §4.4. Exponential convergence to equilibrium in `L²` for the Langevin dynamics, with the
rate's dependence on the friction, for `Φ` of class `C²`: there are `n₁, n₂, n₃ > 0`, depending
on `Φ` and `β` only,
such that for every friction `α > 0`, every semigroup generated by the closure of the Langevin
operator, and every `ν₁ > 1`, its restriction to the mean-zero subspace has the growth bound
`‖T t‖ ≤ ν₁ e^{-ν₂ t}`, `ν₂ = ((ν₁ - 1) / ν₁) · α / (n₁ + n₂ α + n₃ α²)`. The binder `hK`
(invariance of the mean-zero subspace) holds for every such semigroup (§4.4, route). -/
theorem langevin_hasGrowthBound (Φ : EuclideanSpace ℝ (Fin d) → ℝ) (hΦ : ContDiff ℝ 2 Φ)
    (hbdd : BddBelow (Set.range Φ)) (hint : Integrable (fun x => Real.exp (-Φ x)))
    {Λ : ℝ} (hΛ : 0 < Λ) (hP : (gibbsMeasure Φ).PoincareInequality (1 / Λ)) {c : ℝ}
    (hHess : ∀ x, ‖fderiv ℝ (fderiv ℝ Φ) x‖ ≤ c * (1 + ‖fderiv ℝ Φ x‖)) {β : ℝ} (hβ : 0 < β) :
    ∃ n₁ n₂ n₃ : ℝ, 0 < n₁ ∧ 0 < n₂ ∧ 0 < n₃ ∧
      ∀ α : ℝ, 0 < α → ∀ T : StronglyContinuousSemigroup (Lp ℝ 2 (langevinMeasure Φ β)),
        GeneratesLangevin Φ α β T →
        ∀ hK : ∀ t : ℝ≥0, ∀ g ∈ meanZero (langevinMeasure Φ β),
          T t g ∈ meanZero (langevinMeasure Φ β),
        ∀ ν₁ : ℝ, 1 < ν₁ →
          (T.restrict hK).HasGrowthBound (-((ν₁ - 1) / ν₁ * (α / (n₁ + n₂ * α + n₃ * α ^ 2))))
            ν₁ := by
  sorry

/-! ## Layer 5: the quadratic potential -/

/-- §5.1. The negative of the spectral abscissa of the invariant plane `span {x, ω}` for the
quadratic potential: `r(α) = α / 2` for `α ≤ 2` and `r(α) = α / 2 - √(α² / 4 - 1)` for `α ≥ 2`. -/
noncomputable def frictionRate (α : ℝ) : ℝ :=
  if α ≤ 2 then α / 2 else α / 2 - Real.sqrt (α ^ 2 / 4 - 1)

/-- §5.1. For `d = 1`, `β = 1` and `Φ(x) = |x|² / 2`, every exponential rate of the Langevin
semigroup on the mean-zero subspace is at most `r(α)`. -/
theorem quadratic_rate_le_frictionRate {α : ℝ} (hα : 0 < α)
    (T : StronglyContinuousSemigroup
      (Lp ℝ 2 (langevinMeasure (fun x : EuclideanSpace ℝ (Fin 1) => ‖x‖ ^ 2 / 2) 1)))
    (hT : GeneratesLangevin (fun x : EuclideanSpace ℝ (Fin 1) => ‖x‖ ^ 2 / 2) α 1 T)
    (hK : ∀ t : ℝ≥0, ∀ g ∈ meanZero (langevinMeasure (fun x : EuclideanSpace ℝ (Fin 1) =>
      ‖x‖ ^ 2 / 2) 1), T t g ∈ meanZero (langevinMeasure (fun x : EuclideanSpace ℝ (Fin 1) =>
        ‖x‖ ^ 2 / 2) 1))
    {ν₁ ν₂ : ℝ} (hb : (T.restrict hK).HasGrowthBound (-ν₂) ν₁) :
    ν₂ ≤ frictionRate α := by
  sorry

end Langevin

end TauCetiRoadmap.KineticHypocoercivity
