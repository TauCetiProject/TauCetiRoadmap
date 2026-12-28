import Mathlib

/-!
# Right equivalence of formal power series

Germs are formal power series `f ∈ K⟦x_σ⟧` over a field `K`, in finitely many variables, up to
right equivalence (`IsRightEquiv`: `g = φ f` for a `K`-algebra automorphism `φ`). The headline
results are the determinacy criterion of Boubakri, Greuel and Markwig
(`isDetermined_of_pow_le_mul_jacobianIdeal`), the splitting lemma with the uniqueness of the
residual part (`exists_splitting`, `residual_unique`), the completeness of the unfolding
`f + ∑ gᵢ sᵢ` (`exists_inducing_of_span`), and the normal forms in corank at most one and in
corank two with Milnor number at most four (`classification_corank_le_one`,
`classification_corank_two`, with the real umbilics `classification_corank_two_real`). The
roadmap is `README.md`; this file is not the roadmap and not an exhaustive checklist. It states,
against the pinned Mathlib and Tau Ceti, every headline result (all are statable at the pins)
and the numbered targets their routes use. Target 0.2 consists of identities between integer
polynomials in the coefficients, proved by expanding both sides, and is not stated here. The
Jacobian matrix at the origin is a verbatim copy of the definition of FormalLagrangeInversion
§3.1, whose inverse function theorem the route of 1.2 consumes.
-/

open MvPowerSeries

namespace TauCetiRoadmap.RightEquivalenceOfFormalPowerSeries

section Definitions

variable {σ K : Type*} [Field K]

/-- (Conventions) `g` is right equivalent to `f` when `g = φ f` for a `K`-algebra automorphism
`φ` of `K⟦x_σ⟧`. -/
def IsRightEquiv (f g : MvPowerSeries σ K) : Prop :=
  ∃ φ : MvPowerSeries σ K ≃ₐ[K] MvPowerSeries σ K, φ f = g

/-- (Conventions) The Jacobian ideal `(∂₁ f, …, ∂ₙ f)`. -/
noncomputable def jacobianIdeal (f : MvPowerSeries σ K) : Ideal (MvPowerSeries σ K) :=
  Ideal.span (Set.range fun i ↦ pderiv i f)

/-- (Conventions) The Milnor number `μ(f)`: the length, that is the `K`-dimension, of
`K⟦x⟧ / J(f)`, in `ℕ∞`. -/
noncomputable def milnorNumber (f : MvPowerSeries σ K) : ℕ∞ :=
  Module.length K (MvPowerSeries σ K ⧸ jacobianIdeal f)

/-- (Conventions) `f` is `k`-determined when every `g` with `f - g ∈ 𝔪^(k+1)` is right
equivalent to `f`. -/
def IsDetermined (k : ℕ) (f : MvPowerSeries σ K) : Prop :=
  ∀ g, f - g ∈ IsLocalRing.maximalIdeal (MvPowerSeries σ K) ^ (k + 1) → IsRightEquiv f g

/-- (Conventions) The Hessian matrix at the origin, `H_{ij} = (∂ᵢ ∂ⱼ f)(0)`. -/
noncomputable def hessian (f : MvPowerSeries σ K) : Matrix σ σ K :=
  fun i j ↦ constantCoeff (pderiv i (pderiv j f))

/-- (Conventions) The corank `n - rank H(f)`. -/
noncomputable def corank [Fintype σ] (f : MvPowerSeries σ K) : ℕ :=
  Fintype.card σ - (hessian f).rank

/-- (Conventions) `g` involves none of the variables in `S`. -/
def IsFreeOf (S : Set σ) (g : MvPowerSeries σ K) : Prop :=
  ∀ d, coeff d g ≠ 0 → ∀ i ∈ S, d i = 0

/-- (Conventions) The binary cubic form `a u³ + b u² v + c u v² + d v³` of a cubic
`P = a X³ + b X² + c X + d`; its discriminant is Mathlib's `Cubic.discr P`. -/
noncomputable def cubicForm (P : Cubic K) (u v : MvPowerSeries σ K) : MvPowerSeries σ K :=
  P.a • u ^ 3 + P.b • (u ^ 2 * v) + P.c • (u * v ^ 2) + P.d • v ^ 3

/-- (Conventions) The cubic part of a series in two variables: the coefficients of
`x³, x²y, xy², y³`. -/
noncomputable def cubicPart (f : MvPowerSeries (Fin 2) K) : Cubic K :=
  ⟨coeff (Finsupp.single 0 3) f, coeff (Finsupp.single 0 2 + Finsupp.single 1 1) f,
    coeff (Finsupp.single 0 1 + Finsupp.single 1 2) f, coeff (Finsupp.single 1 3) f⟩

end Definitions

noncomputable section InverseFunction

variable {σ τ υ R : Type*} [CommRing R]

/-- (Conventions) The linear part `L(g)`: the Jacobian matrix at `0` of a family `g`, with
entries the linear coefficients `[xⱼ] gᵢ` (copied verbatim from FormalLagrangeInversion §3.1). -/
def jacobianAtZero (g : σ → MvPowerSeries τ R) : Matrix σ τ R :=
  Matrix.of fun i j ↦ MvPowerSeries.coeff (Finsupp.single j 1) (g i)

end InverseFunction

/-! ## Layer 0: powers of the maximal ideal and binary cubics -/

section Layer0

variable {σ K : Type*} [Field K] [Fintype σ]

/-- 0.1 A series lies in `𝔪^k` exactly when its coefficients of total degree `< k` vanish. -/
theorem mem_maximalIdeal_pow_iff (f : MvPowerSeries σ K) (k : ℕ) :
    f ∈ IsLocalRing.maximalIdeal (MvPowerSeries σ K) ^ k ↔
      ∀ d : σ →₀ ℕ, d.degree < k → coeff d f = 0 := by
  sorry

end Layer0

/-! ## Layer 1: automorphisms and invariants -/

section Layer1

variable {σ K : Type*} [Field K] [Fintype σ]

/-- 1.1 Every `K`-algebra automorphism of `K⟦x_σ⟧` sends each variable into the maximal ideal and
is the substitution of the images of the variables. -/
theorem algEquiv_eq_subst (φ : MvPowerSeries σ K ≃ₐ[K] MvPowerSeries σ K) :
    (∀ i, constantCoeff (φ (X i)) = 0) ∧ ∀ f, φ f = subst (fun i ↦ φ (X i)) f := by
  sorry

/-- 1.2 Automorphisms with prescribed images of the variables: a family `a` with zero constant
terms is the family of images of the variables under an automorphism exactly when its linear
part is invertible. -/
theorem exists_algEquiv_iff_det_ne_zero [DecidableEq σ] (a : σ → MvPowerSeries σ K)
    (ha : ∀ i, constantCoeff (a i) = 0) :
    (∃ φ : MvPowerSeries σ K ≃ₐ[K] MvPowerSeries σ K, ∀ i, φ (X i) = a i) ↔
      (jacobianAtZero a).det ≠ 0 := by
  sorry

/-- 1.3 The Jacobian ideal is carried along by automorphisms; the Milnor number is a right
invariant. -/
theorem map_jacobianIdeal (φ : MvPowerSeries σ K ≃ₐ[K] MvPowerSeries σ K)
    (f : MvPowerSeries σ K) :
    (jacobianIdeal f).map φ = jacobianIdeal (φ f) ∧ milnorNumber (φ f) = milnorNumber f := by
  sorry

/-- 1.4 Roots of units in several variables: if `(m : K) ≠ 0`, `c ≠ 0` and the constant
coefficient of `w` is `cᵐ`, then `w = vᵐ` for a series `v` with constant coefficient `c`. -/
theorem exists_pow_eq_of_constantCoeff_eq_pow {m : ℕ} (hm : (m : K) ≠ 0)
    {w : MvPowerSeries σ K} {c : K} (hc : c ≠ 0) (hw : constantCoeff w = c ^ m) :
    ∃ v : MvPowerSeries σ K, v ^ m = w ∧ constantCoeff v = c := by
  sorry

/-- 1.5 An ideal `I` with `dim_K K⟦x⟧ / I ≤ d` contains `𝔪^d`; for `I = J(f)` and
`d = μ(f)` this is `𝔪^μ ⊆ J(f)`. -/
theorem maximalIdeal_pow_le_of_length_le {I : Ideal (MvPowerSeries σ K)} {d : ℕ}
    (hI : Module.length K (MvPowerSeries σ K ⧸ I) ≤ d) :
    IsLocalRing.maximalIdeal (MvPowerSeries σ K) ^ d ≤ I := by
  sorry

/-- 1.6 Series in fewer variables: for an embedding `e : τ ↪ σ`, the series free of the
variables outside the range of `e` are exactly the renamed series `rename e g`. -/
theorem isFreeOf_compl_range_iff {τ : Type*} (e : τ ↪ σ) (g : MvPowerSeries σ K) :
    IsFreeOf (Set.range e)ᶜ g ↔ g ∈ Set.range (rename e) := by
  sorry

/-- 1.6 Extension by the identity: an automorphism `ψ` of `K⟦x_τ⟧` extends, along an embedding
`e : τ ↪ σ`, to an automorphism of `K⟦x_σ⟧` that fixes the variables outside the range of `e`
and commutes with `rename e`. -/
theorem exists_algEquiv_rename_comm {τ : Type*} (e : τ ↪ σ)
    (ψ : MvPowerSeries τ K ≃ₐ[K] MvPowerSeries τ K) :
    ∃ φ : MvPowerSeries σ K ≃ₐ[K] MvPowerSeries σ K,
      (∀ i ∉ Set.range e, φ (X i) = X i) ∧ ∀ g, φ (rename e g) = rename e (ψ g) := by
  sorry

/-- 1.7 The Milnor number of a split sum (`char K ≠ 2`): for `q = ∑_{i ∈ S} aᵢ xᵢ²` with all
`aᵢ ≠ 0` and an embedding `e` onto the complement of `S`, `μ(q + rename e R) = μ(R)`. -/
theorem milnorNumber_add_rename (hK : ringChar K ≠ 2) (S : Finset σ) (a : σ → K)
    (ha : ∀ i ∈ S, a i ≠ 0) {τ : Type*} (e : τ ↪ σ) (he : Set.range e = (↑S : Set σ)ᶜ)
    (R : MvPowerSeries τ K) :
    milnorNumber (∑ i ∈ S, a i • X i ^ 2 + rename e R) = milnorNumber R := by
  sorry

end Layer1

/-! ## Layer 2: finite determinacy -/

section Layer2

variable {σ K : Type*} [Field K] [Fintype σ]

/-- 2.1 Boubakri–Greuel–Markwig, in every characteristic: if `f ∈ 𝔪²` has order `o` (so
`f ≠ 0`) and `𝔪^(k+2) ⊆ 𝔪² J(f)`, then `f` is `(2k + 2 - o)`-determined. -/
theorem isDetermined_of_pow_le_mul_jacobianIdeal {f : MvPowerSeries σ K}
    (hf : f ∈ IsLocalRing.maximalIdeal (MvPowerSeries σ K) ^ 2) {o k : ℕ}
    (ho : f.order = o)
    (hk : IsLocalRing.maximalIdeal (MvPowerSeries σ K) ^ (k + 2) ≤
      IsLocalRing.maximalIdeal (MvPowerSeries σ K) ^ 2 * jacobianIdeal f) :
    IsDetermined (2 * k + 2 - o) f := by
  sorry

end Layer2

/-! ## Layer 3: splitting lemma and normal forms -/

section Layer3

variable {σ K : Type*} [Field K] [Fintype σ]

/-- 3.1 Normal form in one variable: if `(m : K) ≠ 0` and `f ∈ K⟦x⟧` has order `m` with leading
coefficient `c`, then `f` is right equivalent to `c xᵐ`. -/
theorem isRightEquiv_smul_X_pow {f : MvPowerSeries Unit K} {m : ℕ} (hm : (m : K) ≠ 0)
    (hf : f.order = m) :
    IsRightEquiv (coeff (Finsupp.single () m) f • X () ^ m) f := by
  sorry

/-- 3.2 Splitting lemma, existence (`char K ≠ 2`): `f ∈ 𝔪²` is right equivalent to
`∑_{i ∈ S} aᵢ xᵢ² + g` with `|S| = rank H(f)`, all `aᵢ ≠ 0`, and `g ∈ 𝔪³` free of the variables
in `S`. -/
theorem exists_splitting (hK : ringChar K ≠ 2) {f : MvPowerSeries σ K}
    (hf : f ∈ IsLocalRing.maximalIdeal (MvPowerSeries σ K) ^ 2) :
    ∃ (S : Finset σ) (a : σ → K) (g : MvPowerSeries σ K),
      S.card = (hessian f).rank ∧ (∀ i ∈ S, a i ≠ 0) ∧
      g ∈ IsLocalRing.maximalIdeal (MvPowerSeries σ K) ^ 3 ∧ IsFreeOf (↑S : Set σ) g ∧
      IsRightEquiv (∑ i ∈ S, a i • X i ^ 2 + g) f := by
  sorry

/-- 3.3 Uniqueness of the residual part (`char K ≠ 2`): if `q + g₀` and `q + g₁` are right
equivalent, with `q = ∑_{i ∈ S} aᵢ xᵢ²` and `g₀, g₁ ∈ 𝔪³` free of `S`, then `g₀` and `g₁` are right
equivalent by an automorphism fixing the variables in `S` and keeping the others free of `S`. -/
theorem residual_unique (hK : ringChar K ≠ 2) (S : Finset σ) (a : σ → K)
    (ha : ∀ i ∈ S, a i ≠ 0) {g₀ g₁ : MvPowerSeries σ K}
    (h₀ : g₀ ∈ IsLocalRing.maximalIdeal (MvPowerSeries σ K) ^ 3)
    (h₁ : g₁ ∈ IsLocalRing.maximalIdeal (MvPowerSeries σ K) ^ 3)
    (hS₀ : IsFreeOf (↑S : Set σ) g₀) (hS₁ : IsFreeOf (↑S : Set σ) g₁)
    (h : IsRightEquiv (∑ i ∈ S, a i • X i ^ 2 + g₀) (∑ i ∈ S, a i • X i ^ 2 + g₁)) :
    ∃ φ : MvPowerSeries σ K ≃ₐ[K] MvPowerSeries σ K,
      (∀ i ∈ S, φ (X i) = X i) ∧ (∀ j ∉ S, IsFreeOf (↑S : Set σ) (φ (X j))) ∧ φ g₀ = g₁ := by
  sorry

/-- 3.4 Umbilics are `3`-determined (`char K ≠ 3`): if `f ∈ 𝔪³ ⊆ K⟦x, y⟧` and the cubic part of
`f` has nonzero discriminant, then `f` is right equivalent to its cubic part. -/
theorem isRightEquiv_cubicPart (h3 : ringChar K ≠ 3)
    {f : MvPowerSeries (Fin 2) K}
    (hf : f ∈ IsLocalRing.maximalIdeal (MvPowerSeries (Fin 2) K) ^ 3)
    (hΔ : (cubicPart f).discr ≠ 0) :
    IsRightEquiv (cubicForm (cubicPart f) (X 0) (X 1)) f := by
  sorry

/-- 3.5 Real umbilics: for `f ∈ 𝔪³ ⊆ ℝ⟦x, y⟧`, a positive discriminant of the cubic part gives the
elliptic umbilic `x³ - 3xy²`, a negative one the hyperbolic umbilic `x³ + y³`. -/
theorem real_umbilics {f : MvPowerSeries (Fin 2) ℝ}
    (hf : f ∈ IsLocalRing.maximalIdeal (MvPowerSeries (Fin 2) ℝ) ^ 3) :
    (0 < (cubicPart f).discr → IsRightEquiv (cubicForm ⟨1, 0, -3, 0⟩ (X 0) (X 1)) f) ∧
      ((cubicPart f).discr < 0 → IsRightEquiv (cubicForm ⟨1, 0, 0, 1⟩ (X 0) (X 1)) f) := by
  sorry

end Layer3

/-! ## Layer 4: unfoldings and normal forms -/

section Layer4

variable {σ K : Type*} [Field K] [Fintype σ]

/-- 4.1 Completeness of the unfolding `F = f + ∑ gᵢ sᵢ` (formal version): if the
`gᵢ` span `𝔪` modulo `J(f)`, every unfolding `G(x, t)` of `f` satisfies
`G(Φ(x, t), t) = F(x, ϕ(t)) + α(t)` for an automorphism `Φ` fixing the parameters and equal to
the identity at `t = 0`, a base change `ϕ` with `ϕ(0) = 0` and a constant `α` with `α(0) = 0`. -/
theorem exists_inducing_of_span {τ κ : Type*} [Fintype τ] [Fintype κ]
    {f : MvPowerSeries σ K} (g : κ → MvPowerSeries σ K)
    (hspan : ∀ h ∈ IsLocalRing.maximalIdeal (MvPowerSeries σ K),
      ∃ c : κ → K, h - ∑ i, c i • g i ∈ jacobianIdeal f)
    (G : MvPowerSeries (σ ⊕ τ) K)
    (hG : subst (Sum.elim (X : σ → MvPowerSeries σ K) 0) G = f) :
    ∃ (Φ : MvPowerSeries (σ ⊕ τ) K ≃ₐ[K] MvPowerSeries (σ ⊕ τ) K)
      (ϕ : κ → MvPowerSeries τ K) (α : MvPowerSeries τ K),
      (∀ j, Φ (X (Sum.inr j)) = X (Sum.inr j)) ∧
      (∀ i, subst (Sum.elim (X : σ → MvPowerSeries σ K) 0) (Φ (X (Sum.inl i))) = X i) ∧
      (∀ i, constantCoeff (ϕ i) = 0) ∧ constantCoeff α = 0 ∧
      Φ G = rename Sum.inl f + ∑ i, rename Sum.inl (g i) * rename Sum.inr (ϕ i) +
        rename Sum.inr α := by
  sorry

/-- 4.2 Corank at most one (`char K = 0`): a germ `f ∈ 𝔪²` of corank `≤ 1` and finite Milnor
number `μ` is right equivalent to `∑ aᵢ xᵢ²` (then `μ = 1`) or to
`∑_{i ≠ j} aᵢ xᵢ² + c xⱼ^(μ+1)` with `c ≠ 0`. -/
theorem classification_corank_le_one [DecidableEq σ] [CharZero K] {f : MvPowerSeries σ K}
    (hf : f ∈ IsLocalRing.maximalIdeal (MvPowerSeries σ K) ^ 2) (hcr : corank f ≤ 1) {μ : ℕ}
    (hμ : milnorNumber f = μ) :
    ∃ (S : Finset σ) (a : σ → K), (∀ i ∈ S, a i ≠ 0) ∧
      ((S = Finset.univ ∧ μ = 1 ∧ IsRightEquiv (∑ i ∈ S, a i • X i ^ 2) f) ∨
        ∃ (j : σ) (c : K), S = Finset.univ.erase j ∧ c ≠ 0 ∧
          IsRightEquiv (∑ i ∈ S, a i • X i ^ 2 + c • X j ^ (μ + 1)) f) := by
  sorry

/-- 4.3 Corank at least two (`char K = 0`): if `f ∈ 𝔪²` has corank `≥ 2` and `μ(f) ≤ 4`, then
`μ(f) = 4`, the corank is `2`, and `f` is right equivalent to `∑ aᵢ xᵢ² + C(x_j, x_l)` for a binary
cubic `C` with nonzero discriminant. -/
theorem classification_corank_two [DecidableEq σ] [CharZero K] {f : MvPowerSeries σ K}
    (hf : f ∈ IsLocalRing.maximalIdeal (MvPowerSeries σ K) ^ 2) (hcr : 2 ≤ corank f)
    (hμ : milnorNumber f ≤ 4) :
    milnorNumber f = 4 ∧ corank f = 2 ∧
      ∃ (S : Finset σ) (a : σ → K) (j l : σ) (P : Cubic K),
        j ≠ l ∧ S = (Finset.univ.erase j).erase l ∧ (∀ i ∈ S, a i ≠ 0) ∧ P.discr ≠ 0 ∧
        IsRightEquiv (∑ i ∈ S, a i • X i ^ 2 + cubicForm P (X j) (X l)) f := by
  sorry

/-- 4.3 over `ℝ`: in the situation of `classification_corank_two`, the binary cubic can be
replaced by the elliptic umbilic `x³ - 3xy²` when its discriminant is positive and by the
hyperbolic umbilic `x³ + y³` when it is negative. -/
theorem classification_corank_two_real [DecidableEq σ] {f : MvPowerSeries σ ℝ}
    (hf : f ∈ IsLocalRing.maximalIdeal (MvPowerSeries σ ℝ) ^ 2) (hcr : 2 ≤ corank f)
    (hμ : milnorNumber f ≤ 4) :
    ∃ (S : Finset σ) (a : σ → ℝ) (j l : σ) (P : Cubic ℝ),
      j ≠ l ∧ S = (Finset.univ.erase j).erase l ∧ (∀ i ∈ S, a i ≠ 0) ∧ P.discr ≠ 0 ∧
      IsRightEquiv (∑ i ∈ S, a i • X i ^ 2 + cubicForm P (X j) (X l)) f ∧
      (0 < P.discr →
        IsRightEquiv (∑ i ∈ S, a i • X i ^ 2 + cubicForm ⟨1, 0, -3, 0⟩ (X j) (X l)) f) ∧
      (P.discr < 0 →
        IsRightEquiv (∑ i ∈ S, a i • X i ^ 2 + cubicForm ⟨1, 0, 0, 1⟩ (X j) (X l)) f) := by
  sorry

end Layer4

end TauCetiRoadmap.RightEquivalenceOfFormalPowerSeries
