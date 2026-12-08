module

public import Mathlib
public import TauCeti.Analysis.Sobolev.Wkp.Zero
public import TauCetiRoadmap.PDE.Suggested

/-!
# Elliptic systems and linear elasticity: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, against the pinned Mathlib
and Tau Ceti and each with `sorry`, the headline theorems of the roadmap, with the few definitions
their statements need. Everything else the roadmap plans, including every API bullet and every
Check, lives in the README.

The conventions are the README's. Coordinates are indexed by a finite type `ι` and components by a
finite type `κ`; `EuclideanSpace ℝ ι` carries Lebesgue measure, and on domains with a boundary
`ι = Fin (n + 1)`, as in the PDE roadmap, whose Lipschitz-domain predicate
`TauCetiRoadmap.PDE.IsLipschitzDomain` and space `TauCetiRoadmap.PDE.w1pVanishingOnSubmodule` are
imported. A map with values in `ℝ^N` is a family `κ → W1p volume Ω p` of Tau Ceti's scalar Sobolev
functions. A coefficient tensor is `A : E → Matrix (κ × ι) (κ × ι) ℝ` with
`A x (i, α) (j, β) = A^{αβ}_{ij}(x)`, acting on the gradient matrix `(i, α) ↦ ∂_α u^i`
(`gradMatrix`); the Legendre condition with constant `λ` is `λ (ξ ⬝ᵥ ξ) ≤ ξ ⬝ᵥ (A x *ᵥ ξ)` and the
Legendre–Hadamard condition is the same inequality for the rank-one matrices
`ξ = fun q ↦ ζ q.1 * η q.2`, with `λ |ζ|²|η|²` on the left. Both are written inline.

Stated here, with the README section of each: Hadamard's necessary condition (§1.2); Gårding's
inequality for constant coefficients with the optimality of its constant, for uniformly continuous
coefficients and under the Legendre condition (§1.3); the Fredholm alternative for systems, which
states the solvability criterion (§1.4); the divergence identity of Bogovskiĭ's formula, its
`W^{k,p}` bounds on star-shaped domains, and the right inverse of the divergence on bounded
connected Lipschitz domains in `Lᵖ → W^{1,p}_0` and on test functions with `W^{k,p}_0` bounds for
every `k` and `p` (§2.1–§2.3); Nečas' inequality and de Rham's theorem in `W^{−1,p}` (§3.1);
Korn's first inequality (§3.2); the rigid motions as the kernel of the strain, Korn's second
inequality, Korn's inequality modulo rigid motions and on functions vanishing on a boundary part
(§3.3); the displacement and mixed problems and the solvability criterion of the traction problem
(§4.2); the symmetry behind Betti's theorem (§4.3); Kelvin's fundamental solution as a
distributional identity (§4.4); Kolosov's formulas as solutions and the existence part of the
completeness of the Kolosov–Muskhelishvili representation (§5.3); Caccioppoli's inequality for
constant coefficients, and interior `H²` and Schauder regularity without their bounds
(§6.1–§6.3); the constant-coefficient `Lᵖ` estimate and the interior `Lᵖ` regularity of the
gradient for continuous coefficients without its bound (§8.1–§8.2); De Giorgi's counterexample
for its explicit `u` and some coefficients, Meyers' theorem for `F = 0` without the bound, and
Hölder continuity in the plane (§9.1–§9.3); the well-posedness of the stationary Stokes system and
the pressure in `Lᵖ` (§10.1), the Stokeslet as a distributional identity (§10.2), and the interior
`H²` regularity of the Stokes system without its bound (§10.3).

Stated in the README only, with what a statement would need where this file cannot state it: the
algebra of the Legendre–Hadamard condition (§1.1); the boundedness of the form, the coercive case
of the Dirichlet problem, the equality of the dimensions of the kernel and the adjoint kernel and
the reduction of boundary data (§1.4); the support of Bogovskiĭ's field and its derivative formula
(§2.1); the extension of Bogovskiĭ's operator to `W^{k,p}_0 ∩ L^p_0` (§2.2–§2.3); the two-sided
form of Nečas' inequality (§3.1); the `p = 2` identity of Korn's first inequality (§3.2) and the
dimension of the rigid motions (§3.3); elasticity tensors (§4.1); the uniqueness and bound of the
traction problem, its compatibility as vanishing total force and torque, the minimum-energy
principle and the displacement problem under the Legendre–Hadamard condition for constant
coefficients (§4.2); Betti's identity for loads and Clapeyron's theorem (§4.3); the smoothness,
symmetry and homogeneity of Kelvin's matrix and the formula `u = Γ * f` (§4.4); Cosserat
elasticity (§5.1), which needs an energy form on pairs `(u, φ)` of displacements and
microrotations; plane strain, plane stress and Airy's stress function (§5.2), which need the
embedding of plane fields `ℂ → ℂ` into displacement fields on `ℝ³` and stress fields with their
divergence; the stress formulas and the uniqueness of the Kolosov–Muskhelishvili pair (§5.3);
Caccioppoli's inequality under the Legendre condition (§6.1), the Campanato decay (§6.3), the
gradient estimate of §8.1's second item, and the bounds and the higher-order and
continuous-coefficient forms of Layers 6 and 8; the boundary regularity of Layer 7, which needs
PDE §9.1's `C^{1,1}`-domain predicate, which the PDE roadmap's `Suggested.lean` does not define;
the interpolation inequality and the interior estimate of §8.1 and the nondivergence estimates of
§8.2; the bound of Meyers' theorem with a right side (§9.2); Leray's formulation (§10.1); the
solution formulas of the Stokeslet and the limit of Kelvin's matrix (§10.2); and the higher-order
interior regularity of the Stokes system with its estimate (§10.3). The constant-coefficient
Gårding inequality holds for every real `λ`, and is stated so.
-/

@[expose] public section

open MeasureTheory TauCeti TopologicalSpace Metric Filter Set Complex
open scoped ENNReal NNReal InnerProductSpace Matrix ContDiff Distributions ComplexConjugate

noncomputable section

namespace TauCetiRoadmap.EllipticSystemsAndElasticity

/-! ## Conventions: gradient matrices, strains and the energy form -/

section Conventions

variable {ι κ : Type*} [Fintype ι] [Fintype κ] {Ω : Opens (EuclideanSpace ℝ ι)} {p : ℝ≥0∞}
  [Fact (1 ≤ p)]

/-- The open ball `B(x, R)` as an open set. -/
def openBall (x : EuclideanSpace ℝ ι) (R : ℝ) : Opens (EuclideanSpace ℝ ι) :=
  ⟨ball x R, isOpen_ball⟩

variable (ι) in
/-- The open unit ball `B₁` of `EuclideanSpace ℝ ι`. -/
def unitBall : Opens (EuclideanSpace ℝ ι) :=
  openBall 0 1

/-- The gradient matrix `(i, α) ↦ ∂_α u^i(x)` of a map `u : Ω → ℝ^N`, read pointwise from the
weak gradients of its components. -/
def gradMatrix (u : κ → W1p volume Ω p) (x : EuclideanSpace ℝ ι) : κ × ι → ℝ :=
  fun q => W1p.gradient (u q.1) x q.2

/-- The value vector `i ↦ u^i(x)` of a map `u : Ω → ℝ^N`. -/
def valueVec (u : κ → W1p volume Ω p) (x : EuclideanSpace ℝ ι) : κ → ℝ :=
  fun i => W1p.value (u i) x

/-- The divergence `∂_α v^α` of a vector field `v ∈ W^{1,p}(Ω)^d`. It generalizes the `w1pDiv` of
MixedAndNonconformingFiniteElements, on `Fin d → W1p volume Ω 2`, to every `p` and index type, and
is restated to keep this file self-contained. -/
def w1pDiv (v : ι → W1p volume Ω p) (x : EuclideanSpace ℝ ι) : ℝ :=
  ∑ α, W1p.gradient (v α) x α

/-- The partial derivative `∂_α u` of `u ∈ W^{1,p}(Ω)` as an element of `Lᵖ(Ω)`. -/
def partialLp (u : W1p volume Ω p) (α : ι) :
    Lp ℝ p (volume.restrict (Ω : Set (EuclideanSpace ℝ ι))) :=
  (EuclideanSpace.proj α : EuclideanSpace ℝ ι →L[ℝ] ℝ).compLp (W1p.gradient u)

/-- The strain `e(u)_{ij} = (∂_j u^i + ∂_i u^j)/2` of `u ∈ W^{1,p}(Ω)^d`, entrywise in `Lᵖ(Ω)`. -/
def strainLp (u : ι → W1p volume Ω p) (i j : ι) :
    Lp ℝ p (volume.restrict (Ω : Set (EuclideanSpace ℝ ι))) :=
  (1 / 2 : ℝ) • (partialLp (u i) j + partialLp (u j) i)

/-- **The energy form of a system** (Conventions):
`B(u, v) = ∫_Ω (A∇u : ∇v + b^β_{ij} ∂_β u^j v^i + c_{ij} u^j v^i)`, with
`A∇u : ∇v = A^{αβ}_{ij} ∂_β u^j ∂_α v^i`. -/
def systemEnergyForm (Ω : Opens (EuclideanSpace ℝ ι))
    (A : EuclideanSpace ℝ ι → Matrix (κ × ι) (κ × ι) ℝ)
    (b : EuclideanSpace ℝ ι → Matrix κ (κ × ι) ℝ) (c : EuclideanSpace ℝ ι → Matrix κ κ ℝ)
    (u v : κ → W1p volume Ω 2) : ℝ :=
  ∫ x in (Ω : Set (EuclideanSpace ℝ ι)),
    (gradMatrix v x ⬝ᵥ (A x *ᵥ gradMatrix u x) + valueVec v x ⬝ᵥ (b x *ᵥ gradMatrix u x) +
      valueVec v x ⬝ᵥ (c x *ᵥ valueVec u x))

end Conventions

/-! ## Layer 1: ellipticity and Gårding's inequality -/

section Layer1

variable {ι κ : Type*} [Fintype ι] [Fintype κ]

/-- **Hadamard's necessary condition** (§1.2). If `F : ℝ^{N×d} → ℝ` is `C²` and the `C¹` map `u`
satisfies `∫_K F(∇u) ≤ ∫_K F(∇u + ∇φ)` for every smooth `φ` with compact support `K = supp φ` in the
open set `Ω`, then `D²F(∇u(x))(ζ⊗η, ζ⊗η) ≥ 0` for every `x ∈ Ω`, `ζ ∈ ℝ^N` and `η ∈ ℝ^d`
(Giaquinta–Martinazzi, Chapter 3). -/
theorem hadamard_legendreHadamard [DecidableEq ι] {Ω : Set (EuclideanSpace ℝ ι)}
    (hΩ : IsOpen Ω) {F : (κ × ι → ℝ) → ℝ} (hF : ContDiff ℝ 2 F)
    {u : EuclideanSpace ℝ ι → κ → ℝ} (hu : ContDiffOn ℝ 1 u Ω)
    (hmin : ∀ φ : EuclideanSpace ℝ ι → κ → ℝ, ContDiff ℝ ∞ φ → HasCompactSupport φ →
      tsupport φ ⊆ Ω →
      ∫ x in tsupport φ, F (fun q => fderiv ℝ u x (EuclideanSpace.single q.2 1) q.1) ≤
        ∫ x in tsupport φ, F (fun q => fderiv ℝ u x (EuclideanSpace.single q.2 1) q.1 +
          fderiv ℝ φ x (EuclideanSpace.single q.2 1) q.1))
    {x : EuclideanSpace ℝ ι} (hx : x ∈ Ω) (ζ : κ → ℝ) (η : ι → ℝ) :
    0 ≤ iteratedFDeriv ℝ 2 F (fun q => fderiv ℝ u x (EuclideanSpace.single q.2 1) q.1)
      ![fun q => ζ q.1 * η q.2, fun q => ζ q.1 * η q.2] := by
  sorry

/-- **Gårding's inequality for constant coefficients** (§1.3). If the constant tensor `A`
satisfies the Legendre–Hadamard condition with constant `λ`, then
`∫_Ω A∇u : ∇u ≥ λ ‖∇u‖²_{L²}` for every `u ∈ H¹₀(Ω)^N`, on every open set `Ω`
(Giaquinta–Martinazzi, Chapter 3). -/
theorem garding_of_constant (Ω : Opens (EuclideanSpace ℝ ι)) (A : Matrix (κ × ι) (κ × ι) ℝ)
    {lam : ℝ}
    (hA : ∀ (ζ : κ → ℝ) (η : ι → ℝ), lam * (∑ i, ζ i ^ 2) * (∑ α, η α ^ 2) ≤
      (fun q : κ × ι => ζ q.1 * η q.2) ⬝ᵥ (A *ᵥ fun q : κ × ι => ζ q.1 * η q.2))
    (u : κ → W1p0 volume Ω 2) :
    lam * ∑ i, ‖W1p.gradient (u i : W1p volume Ω 2)‖ ^ 2 ≤
      systemEnergyForm Ω (fun _ => A) 0 0 (fun i => (u i : W1p volume Ω 2))
        (fun i => (u i : W1p volume Ω 2)) := by
  sorry

/-- **Gårding's inequality for uniformly continuous coefficients** (§1.3). On a bounded open set,
if `A` is uniformly continuous and satisfies the Legendre–Hadamard condition with constant `λ`,
and `b`, `c` are measurable and bounded by `M`, then for every `ε > 0` there is `β` with
`B(u, u) ≥ (λ − ε)‖∇u‖²_{L²} − β‖u‖²_{L²}` on `H¹₀(Ω)^N` (Giaquinta–Martinazzi, Chapter 3;
McLean, Theorem 4.6). -/
theorem exists_garding_of_uniformContinuousOn {Ω : Opens (EuclideanSpace ℝ ι)}
    (hΩ : Bornology.IsBounded (Ω : Set (EuclideanSpace ℝ ι)))
    {A : EuclideanSpace ℝ ι → Matrix (κ × ι) (κ × ι) ℝ}
    {b : EuclideanSpace ℝ ι → Matrix κ (κ × ι) ℝ} {c : EuclideanSpace ℝ ι → Matrix κ κ ℝ}
    {lam M : ℝ} (hAc : UniformContinuousOn A Ω)
    (hA : ∀ x ∈ (Ω : Set (EuclideanSpace ℝ ι)), ∀ (ζ : κ → ℝ) (η : ι → ℝ),
      lam * (∑ i, ζ i ^ 2) * (∑ α, η α ^ 2) ≤
        (fun q : κ × ι => ζ q.1 * η q.2) ⬝ᵥ (A x *ᵥ fun q : κ × ι => ζ q.1 * η q.2))
    (hbm : AEStronglyMeasurable b (volume.restrict (Ω : Set (EuclideanSpace ℝ ι))))
    (hcm : AEStronglyMeasurable c (volume.restrict (Ω : Set (EuclideanSpace ℝ ι))))
    (hb : ∀ x i q, |b x i q| ≤ M) (hc : ∀ x i j, |c x i j| ≤ M) {ε : ℝ} (hε : 0 < ε) :
    ∃ β : ℝ, ∀ u : κ → W1p0 volume Ω 2,
      (lam - ε) * ∑ i, ‖W1p.gradient (u i : W1p volume Ω 2)‖ ^ 2 -
          β * ∑ i, ‖W1p.value (u i : W1p volume Ω 2)‖ ^ 2 ≤
        systemEnergyForm Ω A b c (fun i => (u i : W1p volume Ω 2))
          (fun i => (u i : W1p volume Ω 2)) := by
  sorry

/-- **The constant in Gårding's inequality is optimal** (§1.3). If the constant tensor `A`
satisfies `∫_Ω A∇u : ∇u ≥ λ ‖∇u‖²_{L²}` on `H¹₀(Ω)^N` for a nonempty open set `Ω`, then `A`
satisfies the Legendre–Hadamard condition with constant `λ`. -/
theorem legendreHadamard_of_garding (Ω : Opens (EuclideanSpace ℝ ι))
    (hΩ : (Ω : Set (EuclideanSpace ℝ ι)).Nonempty) (A : Matrix (κ × ι) (κ × ι) ℝ) {lam : ℝ}
    (h : ∀ u : κ → W1p0 volume Ω 2,
      lam * ∑ i, ‖W1p.gradient (u i : W1p volume Ω 2)‖ ^ 2 ≤
        systemEnergyForm Ω (fun _ => A) 0 0 (fun i => (u i : W1p volume Ω 2))
          (fun i => (u i : W1p volume Ω 2)))
    (ζ : κ → ℝ) (η : ι → ℝ) :
    lam * (∑ i, ζ i ^ 2) * (∑ α, η α ^ 2) ≤
      (fun q : κ × ι => ζ q.1 * η q.2) ⬝ᵥ (A *ᵥ fun q : κ × ι => ζ q.1 * η q.2) := by
  sorry

/-- **Gårding's inequality under the Legendre condition** (§1.3). For `λ > 0` and `M` there is
`β` such that, on every open set, if `A` is measurable, bounded and satisfies the Legendre
condition with constant `λ` almost everywhere, and `b`, `c` are measurable and bounded by `M`, then
`B(u, u) ≥ (λ/2)‖∇u‖²_{L²} − β‖u‖²_{L²}` for every `u ∈ H¹(Ω)^N`, not only on `H¹₀`. -/
theorem exists_garding_of_legendre {lam M : ℝ} (hlam : 0 < lam) :
    ∃ β : ℝ, ∀ (Ω : Opens (EuclideanSpace ℝ ι))
      (A : EuclideanSpace ℝ ι → Matrix (κ × ι) (κ × ι) ℝ)
      (b : EuclideanSpace ℝ ι → Matrix κ (κ × ι) ℝ) (c : EuclideanSpace ℝ ι → Matrix κ κ ℝ),
      AEStronglyMeasurable A (volume.restrict (Ω : Set (EuclideanSpace ℝ ι))) →
      AEStronglyMeasurable b (volume.restrict (Ω : Set (EuclideanSpace ℝ ι))) →
      AEStronglyMeasurable c (volume.restrict (Ω : Set (EuclideanSpace ℝ ι))) →
      (∃ Λ : ℝ, ∀ x q q', |A x q q'| ≤ Λ) → (∀ x i q, |b x i q| ≤ M) →
      (∀ x i j, |c x i j| ≤ M) →
      (∀ᵐ x ∂(volume.restrict (Ω : Set (EuclideanSpace ℝ ι))), ∀ ξ : κ × ι → ℝ,
        lam * (ξ ⬝ᵥ ξ) ≤ ξ ⬝ᵥ (A x *ᵥ ξ)) →
      ∀ u : κ → W1p volume Ω 2,
        lam / 2 * ∑ i, ‖W1p.gradient (u i)‖ ^ 2 - β * ∑ i, ‖W1p.value (u i)‖ ^ 2 ≤
          systemEnergyForm Ω A b c u u := by
  sorry

/-- **The Fredholm alternative for systems** (§1.4). On a bounded open set, for measurable bounded
coefficients whose energy form satisfies a Gårding inequality
`C₀ Σ‖w_i‖²_{H¹} ≤ B(w, w) + β Σ‖w_i‖²_{L²}`, the weak Dirichlet problem `B(u, ·) = ℓ` is solvable
in `H¹₀(Ω)^N` exactly when `ℓ` annihilates the adjoint kernel `{w | ∀ v, B(v, w) = 0}`. -/
theorem fredholm_compatibility_system {Ω : Opens (EuclideanSpace ℝ ι)}
    (hΩ : Bornology.IsBounded (Ω : Set (EuclideanSpace ℝ ι)))
    {A : EuclideanSpace ℝ ι → Matrix (κ × ι) (κ × ι) ℝ}
    {b : EuclideanSpace ℝ ι → Matrix κ (κ × ι) ℝ} {c : EuclideanSpace ℝ ι → Matrix κ κ ℝ}
    {Λ : ℝ} (hAm : AEStronglyMeasurable A (volume.restrict (Ω : Set (EuclideanSpace ℝ ι))))
    (hbm : AEStronglyMeasurable b (volume.restrict (Ω : Set (EuclideanSpace ℝ ι))))
    (hcm : AEStronglyMeasurable c (volume.restrict (Ω : Set (EuclideanSpace ℝ ι))))
    (hA : ∀ x q q', |A x q q'| ≤ Λ) (hb : ∀ x i q, |b x i q| ≤ Λ) (hc : ∀ x i j, |c x i j| ≤ Λ)
    {C₀ β : ℝ} (hC₀ : 0 < C₀)
    (hgarding : ∀ w : κ → W1p0 volume Ω 2,
      C₀ * ∑ i, ‖w i‖ ^ 2 ≤ systemEnergyForm Ω A b c (fun i => (w i : W1p volume Ω 2))
        (fun i => (w i : W1p volume Ω 2)) + β * ∑ i, ‖W1p.value (w i : W1p volume Ω 2)‖ ^ 2)
    (ℓ : StrongDual ℝ (κ → W1p0 volume Ω 2)) :
    (∃ u : κ → W1p0 volume Ω 2, ∀ v : κ → W1p0 volume Ω 2,
        systemEnergyForm Ω A b c (fun i => (u i : W1p volume Ω 2))
          (fun i => (v i : W1p volume Ω 2)) = ℓ v) ↔
      ∀ w : κ → W1p0 volume Ω 2, (∀ v : κ → W1p0 volume Ω 2,
        systemEnergyForm Ω A b c (fun i => (v i : W1p volume Ω 2))
          (fun i => (w i : W1p volume Ω 2)) = 0) → ℓ w = 0 := by
  sorry

end Layer1

/-! ## Layer 2: Bogovskiĭ's operator -/

section Layer2

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- **Bogovskiĭ's field** (§2.1):
`B_w f(x) = ∫ f(y) (x − y) ∫_1^∞ w(y + s(x − y)) s^{d−1} ds dy`, for a weight `w` and a function
`f` on `ℝ^d`, `d = card ι`. -/
def bogovskiiField (w f : EuclideanSpace ℝ ι → ℝ) (x : EuclideanSpace ℝ ι) :
    EuclideanSpace ℝ ι :=
  ∫ y, (f y * ∫ s in Ioi (1 : ℝ), w (y + s • (x - y)) * s ^ (Fintype.card ι - 1)) • (x - y)

/-- **The divergence of Bogovskiĭ's field** (§2.1). For smooth compactly supported `w` and `f`
with `∫ w = 1` and `∫ f = 0`, `div B_w f = f` everywhere (Galdi, Lemma III.3.1). -/
theorem bogovskiiField_div {w f : EuclideanSpace ℝ ι → ℝ} (hw : ContDiff ℝ ∞ w)
    (hwc : HasCompactSupport w) (hf : ContDiff ℝ ∞ f) (hfc : HasCompactSupport f)
    (hw1 : ∫ x, w x = 1) (hf0 : ∫ x, f x = 0) (x : EuclideanSpace ℝ ι) :
    ∑ α, fderiv ℝ (fun z => bogovskiiField w f z α) x (EuclideanSpace.single α 1) = f x := by
  sorry

/-- **Bogovskiĭ's estimates on star-shaped domains** (§2.2). Let `Ω` be a bounded open set that is
star-shaped with respect to every point of an open ball `D` with `closure D ⊆ Ω`, and let `w` be
smooth with `tsupport w ⊆ D`. Then `f ↦ B_w f` maps test functions on `Ω` linearly to test vector
fields on `Ω`, with `‖(B_w f)_α‖_{W^{k+1,p}} ≤ C‖f‖_{W^{k,p}}` for every `k ≥ 0` and `1 < p < ∞`
(Galdi, §III.3). -/
theorem exists_bogovskiiField_wkp0 (Ω : Opens (EuclideanSpace ℝ ι))
    (hb : Bornology.IsBounded (Ω : Set (EuclideanSpace ℝ ι))) {y₀ : EuclideanSpace ℝ ι} {r : ℝ}
    (hD : closedBall y₀ r ⊆ (Ω : Set (EuclideanSpace ℝ ι)))
    (hstar : ∀ y ∈ ball y₀ r, StarConvex ℝ y (Ω : Set (EuclideanSpace ℝ ι)))
    {w : EuclideanSpace ℝ ι → ℝ} (hw : ContDiff ℝ ∞ w) (hws : tsupport w ⊆ ball y₀ r) :
    ∃ B : 𝓓(Ω, ℝ) →ₗ[ℝ] (ι → 𝓓(Ω, ℝ)),
      (∀ (f : 𝓓(Ω, ℝ)) α x, B f α x = bogovskiiField w f x α) ∧
      ∀ (k : ℕ) (p : ℝ≥0∞) [Fact (1 ≤ p)], 1 < p → p ≠ ⊤ → ∃ C : ℝ, ∀ (f : 𝓓(Ω, ℝ)) α,
        ‖Wkp0.ofTestFunctionₗ (mu := volume) (p := p) (k + 1) (B f α)‖ ≤
          C * ‖Wkp0.ofTestFunctionₗ (mu := volume) (p := p) k f‖ := by
  sorry

variable {n : ℕ}

/-- **The right inverse of the divergence in `Lᵖ`** (§2.3). On a bounded connected Lipschitz
domain and for `1 < p < ∞` there is a bounded operator `B : Lᵖ(Ω) → W^{1,p}_0(Ω)^d` with
`div Bf = f` for every `f` of mean zero (Galdi, §III.3). -/
theorem exists_bogovskii_rightInverse (Ω : Opens (EuclideanSpace ℝ (Fin (n + 1))))
    (hΩ : PDE.IsLipschitzDomain (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))
    (hb : Bornology.IsBounded (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))
    (hc : IsConnected (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))
    {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp1 : 1 < p) (hp : p ≠ ⊤) :
    ∃ B : Lp ℝ p (volume.restrict (Ω : Set (EuclideanSpace ℝ (Fin (n + 1))))) →L[ℝ]
        (Fin (n + 1) → W1p0 volume Ω p),
      ∀ f : Lp ℝ p (volume.restrict (Ω : Set (EuclideanSpace ℝ (Fin (n + 1))))),
        ∫ x in (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))), f x = 0 →
          w1pDiv (fun α => (B f α : W1p volume Ω p))
            =ᵐ[volume.restrict (Ω : Set (EuclideanSpace ℝ (Fin (n + 1))))] f := by
  sorry

/-- **Bogovskiĭ's operator in `W^{k,p}_0`** (§2.3). On a bounded connected Lipschitz domain there
is a linear map `B` from test functions to test vector fields with `div Bf = f` for every `f` of
mean zero and `‖(Bf)_α‖_{W^{k+1,p}} ≤ C_{k,p}‖f‖_{W^{k,p}}` for every `k ≥ 0` and `1 < p < ∞`:
one operator for every order and exponent (Galdi, §III.3). -/
theorem exists_bogovskii_wkp0 (Ω : Opens (EuclideanSpace ℝ (Fin (n + 1))))
    (hΩ : PDE.IsLipschitzDomain (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))
    (hb : Bornology.IsBounded (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))
    (hc : IsConnected (Ω : Set (EuclideanSpace ℝ (Fin (n + 1))))) :
    ∃ B : 𝓓(Ω, ℝ) →ₗ[ℝ] (Fin (n + 1) → 𝓓(Ω, ℝ)),
      (∀ f : 𝓓(Ω, ℝ), ∫ x, f x = 0 → ∀ x,
        ∑ α, fderiv ℝ (B f α) x (EuclideanSpace.single α 1) = f x) ∧
      ∀ (k : ℕ) (p : ℝ≥0∞) [Fact (1 ≤ p)], 1 < p → p ≠ ⊤ → ∃ C : ℝ, ∀ (f : 𝓓(Ω, ℝ)) α,
        ‖Wkp0.ofTestFunctionₗ (mu := volume) (p := p) (k + 1) (B f α)‖ ≤
          C * ‖Wkp0.ofTestFunctionₗ (mu := volume) (p := p) k f‖ := by
  sorry

end Layer2

/-! ## Layer 3: Nečas' inequality, de Rham's theorem and Korn's inequalities -/

section Layer3

variable {n : ℕ}

/-- **Nečas' inequality** (§3.1). On a bounded connected Lipschitz domain, for `1 < p < ∞` and
`1/p + 1/p′ = 1`, `‖q − q_Ω‖_p ≤ C sup{∫ q div v : Σ_α ‖∇v^α‖_{p′} ≤ 1}` for `q ∈ Lᵖ(Ω)`
(Nečas, Chapter 3; Galdi, §III.3). -/
theorem necas_inequality (Ω : Opens (EuclideanSpace ℝ (Fin (n + 1))))
    (hΩ : PDE.IsLipschitzDomain (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))
    (hb : Bornology.IsBounded (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))
    (hc : IsConnected (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))
    {p p' : ℝ≥0∞} [Fact (1 ≤ p)] [Fact (1 ≤ p')] (hp1 : 1 < p) (hp : p ≠ ⊤)
    (hpp' : p⁻¹ + p'⁻¹ = 1) :
    ∃ C : ℝ≥0, ∀ q : Lp ℝ p (volume.restrict (Ω : Set (EuclideanSpace ℝ (Fin (n + 1))))),
      eLpNorm (fun x => q x - ⨍ y in (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))), q y) p
          (volume.restrict (Ω : Set (EuclideanSpace ℝ (Fin (n + 1))))) ≤
        C * ⨆ (v : Fin (n + 1) → W1p0 volume Ω p')
            (_ : ∑ α, ‖W1p.gradient (v α : W1p volume Ω p')‖ ≤ 1),
          ‖∫ x in (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))),
            q x * w1pDiv (fun α => (v α : W1p volume Ω p')) x‖ₑ := by
  sorry

/-- **De Rham's theorem in `W^{−1,p}`** (§3.1). On a bounded connected Lipschitz domain, for
`1 < p < ∞` and `1/p + 1/p′ = 1`, every `ℓ ∈ W^{−1,p}(Ω)^d` that vanishes on the divergence-free
fields of `W^{1,p′}_0(Ω)^d` is `ℓ(v) = ∫ q div v` for exactly one `q ∈ Lᵖ(Ω)` of mean zero, with
`‖q‖_p ≤ C‖ℓ‖` (Amrouche–Girault (1994); Galdi, §III.5). -/
theorem exists_pressure_of_forall_div_eq_zero (Ω : Opens (EuclideanSpace ℝ (Fin (n + 1))))
    (hΩ : PDE.IsLipschitzDomain (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))
    (hb : Bornology.IsBounded (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))
    (hc : IsConnected (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))
    {p p' : ℝ≥0∞} [Fact (1 ≤ p)] [Fact (1 ≤ p')] (hp1 : 1 < p) (hp : p ≠ ⊤)
    (hpp' : p⁻¹ + p'⁻¹ = 1) :
    ∃ C : ℝ, ∀ ℓ : StrongDual ℝ (Fin (n + 1) → W1p0 volume Ω p'),
      (∀ v : Fin (n + 1) → W1p0 volume Ω p',
        w1pDiv (fun α => (v α : W1p volume Ω p'))
          =ᵐ[volume.restrict (Ω : Set (EuclideanSpace ℝ (Fin (n + 1))))] 0 → ℓ v = 0) →
      ∃ q : Lp ℝ p (volume.restrict (Ω : Set (EuclideanSpace ℝ (Fin (n + 1))))),
        ((∫ x in (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))), q x = 0 ∧
          ∀ v : Fin (n + 1) → W1p0 volume Ω p', ℓ v =
            ∫ x in (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))),
              q x * w1pDiv (fun α => (v α : W1p volume Ω p')) x) ∧ ‖q‖ ≤ C * ‖ℓ‖) ∧
        ∀ q' : Lp ℝ p (volume.restrict (Ω : Set (EuclideanSpace ℝ (Fin (n + 1))))),
          (∫ x in (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))), q' x = 0 ∧
            ∀ v : Fin (n + 1) → W1p0 volume Ω p', ℓ v =
              ∫ x in (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))),
                q' x * w1pDiv (fun α => (v α : W1p volume Ω p')) x) → q' = q := by
  sorry

/-- **Korn's first inequality** (§3.2). For `1 < p < ∞` there is `C = C(d, p)` with
`‖∂_j u^i‖_p ≤ C Σ_{k,l} ‖e(u)_{kl}‖_p` for every `u ∈ W^{1,p}_0(Ω)^d` and every open `Ω`
(Ciarlet, §6.3). The `p = 2` identity `‖∇u‖² = 2‖e(u)‖² − ‖div u‖²` is in the README. -/
theorem korn_first {ι : Type*} [Fintype ι] {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp1 : 1 < p)
    (hp : p ≠ ⊤) :
    ∃ C : ℝ, ∀ (Ω : Opens (EuclideanSpace ℝ ι)) (u : ι → W1p0 volume Ω p) (i j : ι),
      ‖partialLp (u i : W1p volume Ω p) j‖ ≤
        C * ∑ k, ∑ l, ‖strainLp (fun m => (u m : W1p volume Ω p)) k l‖ := by
  sorry

/-- **Korn's second inequality** (§3.3). On a bounded Lipschitz domain, connected or not, and for
`1 < p < ∞`, `‖u‖_{W^{1,p}} ≤ C(‖u‖_p + ‖e(u)‖_p)` for every `u ∈ W^{1,p}(Ω)^d` (Ciarlet, §6.3;
Nitsche (1981)). -/
theorem korn_second (Ω : Opens (EuclideanSpace ℝ (Fin (n + 1))))
    (hΩ : PDE.IsLipschitzDomain (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))
    (hb : Bornology.IsBounded (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))
    {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp1 : 1 < p) (hp : p ≠ ⊤) :
    ∃ C : ℝ, ∀ u : Fin (n + 1) → W1p volume Ω p,
      ∑ i, ‖u i‖ ≤ C * (∑ i, ‖W1p.value (u i)‖ + ∑ i, ∑ j, ‖strainLp u i j‖) := by
  sorry

/-- **The kernel of the strain is the rigid motions** (§3.3). On a connected open set,
`e(u) = 0` for `u ∈ W^{1,p}(Ω)^d` exactly when `u` agrees almost everywhere with a rigid motion
`x ↦ a + Wx`, `Wᵀ = −W`. -/
theorem strainLp_eq_zero_iff {ι : Type*} [Fintype ι] {Ω : Opens (EuclideanSpace ℝ ι)}
    (hc : IsConnected (Ω : Set (EuclideanSpace ℝ ι))) {p : ℝ≥0∞} [Fact (1 ≤ p)]
    (u : ι → W1p volume Ω p) :
    (∀ i j, strainLp u i j = 0) ↔ ∃ (a : ι → ℝ) (W : Matrix ι ι ℝ), Wᵀ = -W ∧
      ∀ i, (W1p.value (u i) : EuclideanSpace ℝ ι → ℝ)
        =ᵐ[volume.restrict (Ω : Set (EuclideanSpace ℝ ι))] fun x => a i + ∑ β, W i β * x β := by
  sorry

/-- **Korn's inequality modulo rigid motions** (§3.3). On a bounded connected Lipschitz domain and
for `1 < p < ∞`, every `u ∈ W^{1,p}(Ω)^d` has a rigid motion `r`, a field with zero strain, with
`‖u − r‖_{W^{1,p}} ≤ C‖e(u)‖_p`. -/
theorem korn_rigid (Ω : Opens (EuclideanSpace ℝ (Fin (n + 1))))
    (hΩ : PDE.IsLipschitzDomain (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))
    (hb : Bornology.IsBounded (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))
    (hc : IsConnected (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))
    {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp1 : 1 < p) (hp : p ≠ ⊤) :
    ∃ C : ℝ, ∀ u : Fin (n + 1) → W1p volume Ω p, ∃ r : Fin (n + 1) → W1p volume Ω p,
      (∀ i j, strainLp r i j = 0) ∧ ∑ i, ‖u i - r i‖ ≤ C * ∑ i, ∑ j, ‖strainLp u i j‖ := by
  sorry

/-- **Korn's inequality with displacement on a boundary part** (§3.3). On a bounded connected
Lipschitz domain, for `Γ ⊆ ∂Ω` of positive `H^{d−1}` measure and `1 < p < ∞`,
`‖u‖_{W^{1,p}} ≤ C‖e(u)‖_p` on `W^{1,p}_Γ(Ω)^d` (PDE §1.8's `w1pVanishingOnSubmodule`). -/
theorem korn_vanishingOn (Ω : Opens (EuclideanSpace ℝ (Fin (n + 1))))
    (hΩ : PDE.IsLipschitzDomain (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))
    (hb : Bornology.IsBounded (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))
    (hc : IsConnected (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))
    {Γ : Set (EuclideanSpace ℝ (Fin (n + 1)))}
    (hΓ : Γ ⊆ frontier (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))
    (hΓpos : (μHE[n] : Measure (EuclideanSpace ℝ (Fin (n + 1)))) Γ ≠ 0)
    {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp1 : 1 < p) (hp : p ≠ ⊤) :
    ∃ C : ℝ, ∀ u : Fin (n + 1) → W1p volume Ω p,
      (∀ i, u i ∈ PDE.w1pVanishingOnSubmodule volume Ω p Γ) →
        ∑ i, ‖u i‖ ≤ C * ∑ i, ∑ j, ‖strainLp u i j‖ := by
  sorry

end Layer3

/-! ## Layer 4: linear elasticity -/

section Layer4

variable {n : ℕ}

/-- **The traction problem** (§4.2). On a bounded connected Lipschitz domain, let the
elasticity tensor `C` be measurable and bounded, with the minor symmetries, and positive definite
on symmetric matrices with constant `c > 0`. Then `∫ C e(u) : e(v) = ℓ(v)` for all
`v ∈ H¹(Ω)^d` has a solution `u ∈ H¹(Ω)^d` exactly when `ℓ` vanishes on the rigid motions, the
fields with zero strain (Ciarlet, Chapter 6). -/
theorem traction_solvable_iff (Ω : Opens (EuclideanSpace ℝ (Fin (n + 1))))
    (hΩ : PDE.IsLipschitzDomain (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))
    (hb : Bornology.IsBounded (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))
    (hconn : IsConnected (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))
    {C : EuclideanSpace ℝ (Fin (n + 1)) →
      Matrix (Fin (n + 1) × Fin (n + 1)) (Fin (n + 1) × Fin (n + 1)) ℝ} {c Λ : ℝ}
    (hCm : AEStronglyMeasurable C (volume.restrict (Ω : Set (EuclideanSpace ℝ (Fin (n + 1))))))
    (hCb : ∀ x q q', |C x q q'| ≤ Λ)
    (hminor₁ : ∀ x i α j β, C x (i, α) (j, β) = C x (α, i) (j, β))
    (hminor₂ : ∀ x i α j β, C x (i, α) (j, β) = C x (i, α) (β, j)) (hc : 0 < c)
    (hpos : ∀ x ∈ (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))),
      ∀ S : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ, Sᵀ = S →
        c * ∑ i, ∑ j, S i j ^ 2 ≤
          (fun q : Fin (n + 1) × Fin (n + 1) => S q.1 q.2) ⬝ᵥ
            (C x *ᵥ fun q : Fin (n + 1) × Fin (n + 1) => S q.1 q.2))
    (ℓ : StrongDual ℝ (Fin (n + 1) → W1p volume Ω 2)) :
    (∃ u : Fin (n + 1) → W1p volume Ω 2, ∀ v, systemEnergyForm Ω C 0 0 u v = ℓ v) ↔
      ∀ r : Fin (n + 1) → W1p volume Ω 2, (∀ i j, strainLp r i j = 0) → ℓ r = 0 := by
  sorry

/-- **The displacement problem** (§4.2). On a bounded open set, let the elasticity tensor `C` be
measurable and bounded, with the minor symmetries, and positive definite on symmetric matrices
with constant `c > 0`. For `g ∈ H¹(Ω)^d` and `ℓ ∈ (H¹₀(Ω)^d)*` there is exactly one `u ∈ H¹(Ω)^d`
with `u − g ∈ H¹₀(Ω)^d` and `∫ C e(u) : e(v) = ℓ(v)` for every `v ∈ H¹₀(Ω)^d` (Ciarlet,
Chapter 6). -/
theorem existsUnique_displacement {ι : Type*} [Fintype ι] (Ω : Opens (EuclideanSpace ℝ ι))
    (hb : Bornology.IsBounded (Ω : Set (EuclideanSpace ℝ ι)))
    {C : EuclideanSpace ℝ ι →
      Matrix (ι × ι) (ι × ι) ℝ} {c Λ : ℝ}
    (hCm : AEStronglyMeasurable C (volume.restrict (Ω : Set (EuclideanSpace ℝ ι))))
    (hCb : ∀ x q q', |C x q q'| ≤ Λ)
    (hminor₁ : ∀ x i α j β, C x (i, α) (j, β) = C x (α, i) (j, β))
    (hminor₂ : ∀ x i α j β, C x (i, α) (j, β) = C x (i, α) (β, j)) (hc : 0 < c)
    (hpos : ∀ x ∈ (Ω : Set (EuclideanSpace ℝ ι)),
      ∀ S : Matrix ι ι ℝ, Sᵀ = S →
        c * ∑ i, ∑ j, S i j ^ 2 ≤
          (fun q : ι × ι => S q.1 q.2) ⬝ᵥ
            (C x *ᵥ fun q : ι × ι => S q.1 q.2))
    (g : ι → W1p volume Ω 2) (ℓ : StrongDual ℝ (ι → W1p0 volume Ω 2)) :
    ∃! u : ι → W1p volume Ω 2, (∀ i, u i - g i ∈ w1p0Submodule volume Ω 2) ∧
      ∀ v : ι → W1p0 volume Ω 2,
        systemEnergyForm Ω C 0 0 u (fun i => (v i : W1p volume Ω 2)) = ℓ v := by
  sorry

/-- **The mixed problem** (§4.2). On a bounded connected Lipschitz domain, for `Γ ⊆ ∂Ω` of
positive `H^{d−1}` measure and the elasticity tensors of `traction_solvable_iff`, for every
`ℓ ∈ (H¹(Ω)^d)*` there is exactly one `u ∈ H¹_Γ(Ω)^d` with `∫ C e(u) : e(v) = ℓ(v)` for every
`v ∈ H¹_Γ(Ω)^d` (PDE §1.8's `w1pVanishingOnSubmodule`). -/
theorem existsUnique_mixed (Ω : Opens (EuclideanSpace ℝ (Fin (n + 1))))
    (hΩ : PDE.IsLipschitzDomain (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))
    (hb : Bornology.IsBounded (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))
    (hconn : IsConnected (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))
    {Γ : Set (EuclideanSpace ℝ (Fin (n + 1)))}
    (hΓ : Γ ⊆ frontier (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))
    (hΓpos : (μHE[n] : Measure (EuclideanSpace ℝ (Fin (n + 1)))) Γ ≠ 0)
    {C : EuclideanSpace ℝ (Fin (n + 1)) →
      Matrix (Fin (n + 1) × Fin (n + 1)) (Fin (n + 1) × Fin (n + 1)) ℝ} {c Λ : ℝ}
    (hCm : AEStronglyMeasurable C (volume.restrict (Ω : Set (EuclideanSpace ℝ (Fin (n + 1))))))
    (hCb : ∀ x q q', |C x q q'| ≤ Λ)
    (hminor₁ : ∀ x i α j β, C x (i, α) (j, β) = C x (α, i) (j, β))
    (hminor₂ : ∀ x i α j β, C x (i, α) (j, β) = C x (i, α) (β, j)) (hc : 0 < c)
    (hpos : ∀ x ∈ (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))),
      ∀ S : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ, Sᵀ = S →
        c * ∑ i, ∑ j, S i j ^ 2 ≤
          (fun q : Fin (n + 1) × Fin (n + 1) => S q.1 q.2) ⬝ᵥ
            (C x *ᵥ fun q : Fin (n + 1) × Fin (n + 1) => S q.1 q.2))
    (ℓ : StrongDual ℝ (Fin (n + 1) → W1p volume Ω 2)) :
    ∃! u : Fin (n + 1) → W1p volume Ω 2,
      (∀ i, u i ∈ PDE.w1pVanishingOnSubmodule volume Ω 2 Γ) ∧
        ∀ v : Fin (n + 1) → W1p volume Ω 2,
          (∀ i, v i ∈ PDE.w1pVanishingOnSubmodule volume Ω 2 Γ) →
            systemEnergyForm Ω C 0 0 u v = ℓ v := by
  sorry

/-- **Betti's reciprocity theorem** (§4.3). With the major symmetry `C_{iαjβ} = C_{jβiα}`,
`∫ C∇u : ∇v = ∫ C∇v : ∇u`, which under the minor symmetries is
`∫ C e(u) : e(v) = ∫ C e(v) : e(u)`; so if `u` and `v` solve a problem with loads `ℓ` and `m`,
then `ℓ(v) = m(u)`. This is a check on the definition of `systemEnergyForm` rather than a target:
it holds by unfolding the definition and using the major symmetry pointwise. -/
theorem systemEnergyForm_comm {ι : Type*} [Fintype ι] (Ω : Opens (EuclideanSpace ℝ ι))
    {C : EuclideanSpace ℝ ι → Matrix (ι × ι) (ι × ι) ℝ} (hmajor : ∀ x, (C x)ᵀ = C x)
    (u v : ι → W1p volume Ω 2) :
    systemEnergyForm Ω C 0 0 u v = systemEnergyForm Ω C 0 0 v u := by
  sorry

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The area `ω_d = d · vol(B₁)` of the unit sphere of `ℝ^d`, `d = card ι`. -/
def sphereArea (ι : Type*) [Fintype ι] : ℝ :=
  Fintype.card ι * (volume (ball (0 : EuclideanSpace ℝ ι) 1)).toReal

/-- **Kelvin's matrix** (§4.4): the fundamental solution of the isotropic Lamé operator
`Lu = μΔu + (λ + μ)∇ div u`,
`Γ_ij(x) = ((λ + 3μ)δ_ij |x|^{2−d}/(d − 2) + (λ + μ) x_i x_j |x|^{−d}) / (2μ(λ + 2μ)ω_d)`
for `d ≥ 3`, and
`Γ_ij(x) = (−(λ + 3μ)δ_ij log|x| + (λ + μ) x_i x_j |x|^{−2}) / (4πμ(λ + 2μ))` for `d = 2`. -/
def kelvinMatrix (lam mu : ℝ) (x : EuclideanSpace ℝ ι) : Matrix ι ι ℝ :=
  fun i j =>
    if Fintype.card ι = 2 then
      (-(lam + 3 * mu) * (1 : Matrix ι ι ℝ) i j * Real.log ‖x‖ +
          (lam + mu) * x i * x j / ‖x‖ ^ 2) / (4 * Real.pi * mu * (lam + 2 * mu))
    else
      ((lam + 3 * mu) * (1 : Matrix ι ι ℝ) i j * ‖x‖ ^ (2 - (Fintype.card ι : ℝ)) /
            ((Fintype.card ι : ℝ) - 2) +
          (lam + mu) * x i * x j / ‖x‖ ^ Fintype.card ι) /
        (2 * mu * (lam + 2 * mu) * sphereArea ι)

/-- The isotropic Lamé operator `Lφ = μΔφ + (λ + μ)∇ div φ` on a `C²` field, componentwise. -/
def lameOperator (lam mu : ℝ) (φ : EuclideanSpace ℝ ι → EuclideanSpace ℝ ι)
    (x : EuclideanSpace ℝ ι) (i : ι) : ℝ :=
  mu * ∑ α, iteratedFDeriv ℝ 2 φ x ![EuclideanSpace.single α 1, EuclideanSpace.single α 1] i +
    (lam + mu) *
      ∑ β, iteratedFDeriv ℝ 2 φ x ![EuclideanSpace.single i 1, EuclideanSpace.single β 1] β

/-- **Kelvin's fundamental solution** (§4.4). For `d ≥ 2`, `μ ≠ 0` and `λ + 2μ ≠ 0`,
`−L(Γe_j) = δ₀e_j` in the sense of distributions: `∫ Γe_j · Lφ = −φ_j(0)` for every smooth
compactly supported field `φ` (McLean, Chapter 10; Love, §§130–132). This is the distributional
identity only; the smoothness, symmetry and homogeneity of `Γ` and the solution formula
`u = Γ * f` are in the README. -/
theorem kelvin_fundamentalSolution (hd : 2 ≤ Fintype.card ι) {lam mu : ℝ} (hmu : mu ≠ 0)
    (hlam : lam + 2 * mu ≠ 0) {φ : EuclideanSpace ℝ ι → EuclideanSpace ℝ ι}
    (hφ : ContDiff ℝ ∞ φ) (hφc : HasCompactSupport φ) (j : ι) :
    ∫ x, ∑ i, kelvinMatrix lam mu x i j * lameOperator lam mu φ x i = -φ 0 j := by
  sorry

end Layer4

/-! ## Layer 5: plane elasticity -/

section Layer5

/-- The divergence `∂₁u₁ + ∂₂u₂` of a plane displacement `u = u₁ + iu₂ : ℂ → ℂ`. -/
def planeDiv (u : ℂ → ℂ) (z : ℂ) : ℝ :=
  (fderiv ℝ u z 1).re + (fderiv ℝ u z I).im

/-- The plane Lamé operator `μΔu + (λ + μ)∇ div u` of `u = u₁ + iu₂ : ℂ → ℂ`, with values in
`ℂ = ℝ²`. -/
def planeLameOperator (lam mu : ℝ) (u : ℂ → ℂ) (z : ℂ) : ℂ :=
  mu * (iteratedFDeriv ℝ 2 u z ![1, 1] + iteratedFDeriv ℝ 2 u z ![I, I]) +
    (lam + mu) * ((fderiv ℝ (planeDiv u) z 1 : ℂ) + I * (fderiv ℝ (planeDiv u) z I : ℂ))

/-- **Completeness of the Kolosov–Muskhelishvili representation** (§5.3). Let `μ > 0`,
`λ + μ > 0` and `κ = (λ + 3μ)/(λ + μ)`. On an open set on which every holomorphic function has a
primitive, every `C²` solution of the homogeneous plane Lamé system is
`2μ(u₁ + iu₂) = κφ(z) − z conj(φ′(z)) − conj(ψ(z))` for holomorphic `φ`, `ψ`
(Muskhelishvili, Chapter 5). This states the existence of `φ`, `ψ`; their uniqueness up to
`(φ + a, ψ + κā)` on connected sets is in the README. -/
theorem kolosov_muskhelishvili {Ω : Set ℂ} (hΩ : IsOpen Ω)
    (hprim : ∀ f : ℂ → ℂ, DifferentiableOn ℂ f Ω → IsExactOn f Ω) {lam mu : ℝ} (hmu : 0 < mu)
    (hlam : 0 < lam + mu) {u : ℂ → ℂ} (hu : ContDiffOn ℝ 2 u Ω)
    (hL : ∀ z ∈ Ω, planeLameOperator lam mu u z = 0) :
    ∃ φ ψ : ℂ → ℂ, DifferentiableOn ℂ φ Ω ∧ DifferentiableOn ℂ ψ Ω ∧ ∀ z ∈ Ω,
      2 * (mu : ℂ) * u z =
        ((lam + 3 * mu) / (lam + mu) : ℝ) * φ z - z * conj (deriv φ z) - conj (ψ z) := by
  sorry

/-- **Kolosov's formulas** (§5.3). For `μ > 0`, `λ + μ > 0`, `κ = (λ + 3μ)/(λ + μ)` and holomorphic
`φ`, `ψ` on an open set `Ω ⊆ ℂ`, `2μ(u₁ + iu₂) = κφ(z) − z conj(φ′(z)) − conj(ψ(z))` solves the
homogeneous plane Lamé system on `Ω` (Muskhelishvili, Chapter 5). -/
theorem planeLameOperator_kolosov {Ω : Set ℂ} (hΩ : IsOpen Ω) {lam mu : ℝ} (hmu : 0 < mu)
    (hlam : 0 < lam + mu) {φ ψ : ℂ → ℂ} (hφ : DifferentiableOn ℂ φ Ω)
    (hψ : DifferentiableOn ℂ ψ Ω) {z : ℂ} (hz : z ∈ Ω) :
    planeLameOperator lam mu (fun w => (((lam + 3 * mu) / (lam + mu) : ℝ) * φ w -
      w * conj (deriv φ w) - conj (ψ w)) / (2 * (mu : ℂ))) z = 0 := by
  sorry

end Layer5

/-! ## Layer 6: interior regularity -/

section Layer6

variable {ι κ : Type*} [Fintype ι] [Fintype κ]

/-- **Caccioppoli's inequality for constant coefficients** (§6.1). For `λ > 0` and `Λ` there is
`C = C(d, N, λ, Λ)` such that if the constant tensor `A` satisfies the Legendre–Hadamard condition
with constant `λ` and `|A^{αβ}_{ij}| ≤ Λ`, every weak solution `u ∈ H¹(B_R)^N` of `−div(A∇u) = 0`
satisfies `∫_{B_{R/2}} |∇u|² ≤ C R^{−2} ∫_{B_R} |u − ξ|²` for every `ξ ∈ ℝ^N`
(Giaquinta–Martinazzi, Chapter 4). -/
theorem caccioppoli_of_constant {lam Λ : ℝ} (hlam : 0 < lam) :
    ∃ C : ℝ, ∀ A : Matrix (κ × ι) (κ × ι) ℝ, (∀ q q', |A q q'| ≤ Λ) →
      (∀ (ζ : κ → ℝ) (η : ι → ℝ), lam * (∑ i, ζ i ^ 2) * (∑ α, η α ^ 2) ≤
        (fun q : κ × ι => ζ q.1 * η q.2) ⬝ᵥ (A *ᵥ fun q : κ × ι => ζ q.1 * η q.2)) →
      ∀ (x₀ : EuclideanSpace ℝ ι) (R : ℝ), 0 < R → ∀ u : κ → W1p volume (openBall x₀ R) 2,
        (∀ v : κ → W1p0 volume (openBall x₀ R) 2,
          systemEnergyForm (openBall x₀ R) (fun _ => A) 0 0 u
            (fun i => (v i : W1p volume (openBall x₀ R) 2)) = 0) →
        ∀ ξ : κ → ℝ, (∫ x in ball x₀ (R / 2), ∑ i, ‖W1p.gradient (u i) x‖ ^ 2) ≤
          C / R ^ 2 * ∫ x in ball x₀ R, ∑ i, (W1p.value (u i) x - ξ i) ^ 2 := by
  sorry

/-- **Interior `H²` regularity** (§6.2). If `A` is Lipschitz on `B_R` and satisfies the
Legendre–Hadamard condition there, `f ∈ L²(B_R)^N`, and `u ∈ H¹(B_R)^N` solves `−div(A∇u) = f`
weakly, then every component of `u` agrees on `B_{R/2}` with an element of `H²(B_{R/2})`
(Giaquinta–Martinazzi, Chapter 4). This is the qualitative part of §6.2's estimate. -/
theorem exists_h2_interior {x₀ : EuclideanSpace ℝ ι} {R : ℝ}
    {A : EuclideanSpace ℝ ι → Matrix (κ × ι) (κ × ι) ℝ} {lam : ℝ} {L : ℝ≥0} (hlam : 0 < lam)
    (hA : ∀ q q', LipschitzOnWith L (fun x => A x q q') (ball x₀ R))
    (hLH : ∀ x ∈ ball x₀ R, ∀ (ζ : κ → ℝ) (η : ι → ℝ),
      lam * (∑ i, ζ i ^ 2) * (∑ α, η α ^ 2) ≤
        (fun q : κ × ι => ζ q.1 * η q.2) ⬝ᵥ (A x *ᵥ fun q : κ × ι => ζ q.1 * η q.2))
    (f : κ → Lp ℝ 2 (volume.restrict (ball x₀ R))) (u : κ → W1p volume (openBall x₀ R) 2)
    (hu : ∀ v : κ → W1p0 volume (openBall x₀ R) 2,
      systemEnergyForm (openBall x₀ R) A 0 0 u (fun i => (v i : W1p volume (openBall x₀ R) 2)) =
        ∑ i, ∫ x in ball x₀ R, f i x * W1p.value (v i : W1p volume (openBall x₀ R) 2) x)
    (i : κ) :
    ∃ w : Wkp volume (openBall x₀ (R / 2)) 2 2,
      (Wkp.value 2 w : EuclideanSpace ℝ ι → ℝ) =ᵐ[volume.restrict (ball x₀ (R / 2))]
        W1p.value (u i) := by
  sorry

/-- **Schauder estimates** (§6.3). If `A` is `α`-Hölder on `B_R`, `0 < α < 1`, and satisfies the
Legendre–Hadamard condition there, and `u ∈ H¹(B_R)^N` solves `−div(A∇u) = −div F` weakly with
`α`-Hölder `F`, then `∇u` agrees almost everywhere on `B_{R/2}` with an `α`-Hölder map
(Giaquinta–Martinazzi, Chapter 5). This is the qualitative part of §6.3's estimate. -/
theorem exists_holder_gradient {x₀ : EuclideanSpace ℝ ι} {R : ℝ}
    {A : EuclideanSpace ℝ ι → Matrix (κ × ι) (κ × ι) ℝ} {lam : ℝ} {a CA CF : ℝ≥0}
    (hlam : 0 < lam) (ha0 : 0 < a) (ha1 : a < 1)
    (hA : ∀ q q', HolderOnWith CA a (fun x => A x q q') (ball x₀ R))
    (hLH : ∀ x ∈ ball x₀ R, ∀ (ζ : κ → ℝ) (η : ι → ℝ),
      lam * (∑ i, ζ i ^ 2) * (∑ α, η α ^ 2) ≤
        (fun q : κ × ι => ζ q.1 * η q.2) ⬝ᵥ (A x *ᵥ fun q : κ × ι => ζ q.1 * η q.2))
    {F : κ → ι → EuclideanSpace ℝ ι → ℝ} (hF : ∀ i α, HolderOnWith CF a (F i α) (ball x₀ R))
    (u : κ → W1p volume (openBall x₀ R) 2)
    (hu : ∀ v : κ → W1p0 volume (openBall x₀ R) 2,
      systemEnergyForm (openBall x₀ R) A 0 0 u (fun i => (v i : W1p volume (openBall x₀ R) 2)) =
        ∑ i, ∫ x in ball x₀ R,
          ∑ α, F i α x * W1p.gradient (v i : W1p volume (openBall x₀ R) 2) x α)
    (i : κ) (α : ι) :
    ∃ (C : ℝ≥0) (g : EuclideanSpace ℝ ι → ℝ), HolderOnWith C a g (ball x₀ (R / 2)) ∧
      (fun x => W1p.gradient (u i) x α) =ᵐ[volume.restrict (ball x₀ (R / 2))] g := by
  sorry

end Layer6

/-! ## Layer 8: interior `Lᵖ` theory -/

section Layer8

variable {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq ι]

/-- **`Lᵖ` estimates for constant coefficients** (§8.1). If the constant tensor `A` satisfies the
Legendre–Hadamard condition with constant `λ > 0` and `1 < p < ∞`, then
`‖∂_α∂_β u^i‖_p ≤ C Σ_j ‖div(A∇u)_j‖_p` for every smooth compactly supported `u : ℝ^d → ℝ^N`,
where `div(A∇u)_j = A^{γδ}_{jk} ∂_γ∂_δ u^k` (Giaquinta–Martinazzi, Chapter 7). -/
theorem exists_eLpNorm_secondDeriv_le {lam : ℝ} (hlam : 0 < lam) (A : Matrix (κ × ι) (κ × ι) ℝ)
    (hLH : ∀ (ζ : κ → ℝ) (η : ι → ℝ), lam * (∑ i, ζ i ^ 2) * (∑ α, η α ^ 2) ≤
      (fun q : κ × ι => ζ q.1 * η q.2) ⬝ᵥ (A *ᵥ fun q : κ × ι => ζ q.1 * η q.2))
    {p : ℝ≥0∞} (hp1 : 1 < p) (hp : p ≠ ⊤) :
    ∃ C : ℝ≥0, ∀ u : EuclideanSpace ℝ ι → κ → ℝ, ContDiff ℝ ∞ u → HasCompactSupport u →
      ∀ i α β, eLpNorm (fun x => iteratedFDeriv ℝ 2 u x
          ![EuclideanSpace.single α 1, EuclideanSpace.single β 1] i) p volume ≤
        C * ∑ j, eLpNorm (fun x => ∑ γ, ∑ δ, ∑ k, A (j, γ) (k, δ) *
          iteratedFDeriv ℝ 2 u x ![EuclideanSpace.single γ 1, EuclideanSpace.single δ 1] k)
          p volume := by
  sorry

/-- **`Lᵖ` estimates for continuous coefficients, divergence form** (§8.2). If `A` is uniformly
continuous on `B_R` and satisfies the Legendre–Hadamard condition there, `2 ≤ p < ∞`,
`F ∈ Lᵖ(B_R)^{N×d}` and `u ∈ H¹(B_R)^N` solves `−div(A∇u) = −div F` weakly, then
`∇u ∈ Lᵖ(B_{R/2})` (Giaquinta–Martinazzi, Chapter 7). This is the qualitative part of §8.2's
estimate. -/
theorem memLp_gradient_of_uniformContinuousOn {x₀ : EuclideanSpace ℝ ι} {R : ℝ}
    {A : EuclideanSpace ℝ ι → Matrix (κ × ι) (κ × ι) ℝ} {lam : ℝ} (hlam : 0 < lam)
    (hAc : UniformContinuousOn A (ball x₀ R))
    (hLH : ∀ x ∈ ball x₀ R, ∀ (ζ : κ → ℝ) (η : ι → ℝ),
      lam * (∑ i, ζ i ^ 2) * (∑ α, η α ^ 2) ≤
        (fun q : κ × ι => ζ q.1 * η q.2) ⬝ᵥ (A x *ᵥ fun q : κ × ι => ζ q.1 * η q.2))
    {p : ℝ≥0∞} (hp2 : 2 ≤ p) (hp : p ≠ ⊤) {F : κ → ι → EuclideanSpace ℝ ι → ℝ}
    (hF : ∀ i α, MemLp (F i α) p (volume.restrict (ball x₀ R)))
    (u : κ → W1p volume (openBall x₀ R) 2)
    (hu : ∀ v : κ → W1p0 volume (openBall x₀ R) 2,
      systemEnergyForm (openBall x₀ R) A 0 0 u (fun i => (v i : W1p volume (openBall x₀ R) 2)) =
        ∑ i, ∫ x in ball x₀ R,
          ∑ α, F i α x * W1p.gradient (v i : W1p volume (openBall x₀ R) 2) x α)
    (i : κ) (α : ι) :
    MemLp (fun x => W1p.gradient (u i) x α) p (volume.restrict (ball x₀ (R / 2))) := by
  sorry

end Layer8

/-! ## Layer 9: what fails for systems and what survives -/

section Layer9

variable {ι κ : Type*} [Fintype ι] [Fintype κ]

/-- **De Giorgi's counterexample** (§9.1). For `d ≥ 3` there are measurable, bounded coefficients
satisfying the Legendre condition with constant `1` and a weak solution `u ∈ H¹(B₁)^d` of
`−div(A∇u) = 0` with `u(x) = x|x|^{−γ}`, `γ = (d/2)(1 − (4(d − 1)² + 1)^{−1/2})`, which is unbounded
on every ball about `0` (De Giorgi (1968)). This states the conclusions for some coefficients; the
explicit coefficients of §9.1, their symmetry and bound, and the minimality of `u` are in the
README. -/
theorem deGiorgi_counterexample (hd : 3 ≤ Fintype.card ι) :
    ∃ (A : EuclideanSpace ℝ ι → Matrix (ι × ι) (ι × ι) ℝ) (u : ι → W1p volume (unitBall ι) 2),
      Measurable A ∧ (∃ Λ : ℝ, ∀ x q q', |A x q q'| ≤ Λ) ∧
      (∀ x (ξ : ι × ι → ℝ), ξ ⬝ᵥ ξ ≤ ξ ⬝ᵥ (A x *ᵥ ξ)) ∧
      (∀ v : ι → W1p0 volume (unitBall ι) 2,
        systemEnergyForm (unitBall ι) A 0 0 u (fun i => (v i : W1p volume (unitBall ι) 2)) = 0) ∧
      (∀ i, (W1p.value (u i) : EuclideanSpace ℝ ι → ℝ)
        =ᵐ[volume.restrict (ball (0 : EuclideanSpace ℝ ι) 1)] fun x => x i * ‖x‖ ^
          (-((Fintype.card ι : ℝ) / 2 *
            (1 - 1 / Real.sqrt (4 * ((Fintype.card ι : ℝ) - 1) ^ 2 + 1))))) ∧
      ∀ r : ℝ, 0 < r → r ≤ 1 → ¬ ∀ i, MemLp (W1p.value (u i)) ⊤
        (volume.restrict (ball (0 : EuclideanSpace ℝ ι) r)) := by
  sorry

/-- **Meyers' theorem for systems** (§9.2). For `0 < λ` and `Λ` there is `ε > 0` such that, for
measurable coefficients satisfying the Legendre condition with constant `λ` and bounded by `Λ`,
every weak solution `u ∈ H¹(B_R)^N` of `−div(A∇u) = 0` has `∇u ∈ L^{2+ε}(B_{R/2})`
(Meyers (1963); Giaquinta–Martinazzi, Chapter 6). -/
theorem meyers_system {lam Λ : ℝ} (hlam : 0 < lam) :
    ∃ ε > 0, ∀ (x₀ : EuclideanSpace ℝ ι) (R : ℝ), 0 < R →
      ∀ A : EuclideanSpace ℝ ι → Matrix (κ × ι) (κ × ι) ℝ,
        AEStronglyMeasurable A (volume.restrict (ball x₀ R)) →
        (∀ x (ξ : κ × ι → ℝ), lam * (ξ ⬝ᵥ ξ) ≤ ξ ⬝ᵥ (A x *ᵥ ξ)) →
        (∀ x q q', |A x q q'| ≤ Λ) →
        ∀ u : κ → W1p volume (openBall x₀ R) 2,
          (∀ v : κ → W1p0 volume (openBall x₀ R) 2,
            systemEnergyForm (openBall x₀ R) A 0 0 u
              (fun i => (v i : W1p volume (openBall x₀ R) 2)) = 0) →
          ∀ i α, MemLp (fun x => W1p.gradient (u i) x α) (ENNReal.ofReal (2 + ε))
            (volume.restrict (ball x₀ (R / 2))) := by
  sorry

/-- **Hölder continuity in the plane** (§9.3). For `d = 2`, every `N`, `0 < λ` and `Λ` there is
an exponent `α > 0` such that weak solutions of `−div(A∇u) = 0` in `B_R`, for coefficients as in
`meyers_system`, agree almost everywhere on `B_{R/2}` with `α`-Hölder continuous maps
(Giaquinta–Martinazzi, Chapter 9). -/
theorem exists_holder_of_plane (hd : Fintype.card ι = 2) {lam Λ : ℝ} (hlam : 0 < lam) :
    ∃ α : ℝ≥0, 0 < α ∧ ∀ (x₀ : EuclideanSpace ℝ ι) (R : ℝ), 0 < R →
      ∀ A : EuclideanSpace ℝ ι → Matrix (κ × ι) (κ × ι) ℝ,
        AEStronglyMeasurable A (volume.restrict (ball x₀ R)) →
        (∀ x (ξ : κ × ι → ℝ), lam * (ξ ⬝ᵥ ξ) ≤ ξ ⬝ᵥ (A x *ᵥ ξ)) →
        (∀ x q q', |A x q q'| ≤ Λ) →
        ∀ u : κ → W1p volume (openBall x₀ R) 2,
          (∀ v : κ → W1p0 volume (openBall x₀ R) 2,
            systemEnergyForm (openBall x₀ R) A 0 0 u
              (fun i => (v i : W1p volume (openBall x₀ R) 2)) = 0) →
          ∀ i, ∃ (C : ℝ≥0) (g : EuclideanSpace ℝ ι → ℝ), HolderOnWith C α g (ball x₀ (R / 2)) ∧
            (W1p.value (u i) : EuclideanSpace ℝ ι → ℝ) =ᵐ[volume.restrict (ball x₀ (R / 2))] g := by
  sorry

end Layer9

/-! ## Layer 10: the stationary Stokes system -/

section Layer10

variable {n : ℕ}

/-- **Well-posedness of the Stokes system** (§10.1). On a bounded connected Lipschitz domain, for
`ν > 0`, `f ∈ (H¹₀(Ω)^d)*` and `g ∈ L²(Ω)` of mean zero there is exactly one
`(u, p) ∈ H¹₀(Ω)^d × L²(Ω)` with `∫ p = 0`, `ν∫∇u : ∇v − ∫ p div v = f(v)` for every
`v ∈ H¹₀(Ω)^d` and `div u = g`, and it has
`Σ‖∇u_i‖_{L²} + ‖p‖_{L²} ≤ C(‖f‖ + ‖g‖_{L²})` (MixedAndNonconformingFiniteElements §1.1 and §1.2
with the inf-sup condition of §2.3 here; Galdi, §IV.1). -/
theorem existsUnique_stokes (Ω : Opens (EuclideanSpace ℝ (Fin (n + 1))))
    (hΩ : PDE.IsLipschitzDomain (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))
    (hb : Bornology.IsBounded (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))
    (hc : IsConnected (Ω : Set (EuclideanSpace ℝ (Fin (n + 1))))) {ν : ℝ} (hν : 0 < ν) :
    ∃ C : ℝ, ∀ (f : StrongDual ℝ (Fin (n + 1) → W1p0 volume Ω 2))
      (g : Lp ℝ 2 (volume.restrict (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))),
      ∫ x in (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))), g x = 0 →
      ∃ up : (Fin (n + 1) → W1p0 volume Ω 2) ×
          Lp ℝ 2 (volume.restrict (Ω : Set (EuclideanSpace ℝ (Fin (n + 1))))),
        ((∫ x in (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))), up.2 x = 0 ∧
          (∀ v : Fin (n + 1) → W1p0 volume Ω 2,
            ν * ∑ i, (∫ x in (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))),
                ⟪W1p.gradient (up.1 i : W1p volume Ω 2) x,
                  W1p.gradient (v i : W1p volume Ω 2) x⟫_ℝ) -
              ∫ x in (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))),
                up.2 x * w1pDiv (fun α => (v α : W1p volume Ω 2)) x = f v) ∧
          w1pDiv (fun α => (up.1 α : W1p volume Ω 2))
            =ᵐ[volume.restrict (Ω : Set (EuclideanSpace ℝ (Fin (n + 1))))] g) ∧
          ∑ i, ‖W1p.gradient (up.1 i : W1p volume Ω 2)‖ + ‖up.2‖ ≤ C * (‖f‖ + ‖g‖)) ∧
        ∀ up' : (Fin (n + 1) → W1p0 volume Ω 2) ×
          Lp ℝ 2 (volume.restrict (Ω : Set (EuclideanSpace ℝ (Fin (n + 1))))),
          (∫ x in (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))), up'.2 x = 0 ∧
            (∀ v : Fin (n + 1) → W1p0 volume Ω 2,
              ν * ∑ i, (∫ x in (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))),
                  ⟪W1p.gradient (up'.1 i : W1p volume Ω 2) x,
                    W1p.gradient (v i : W1p volume Ω 2) x⟫_ℝ) -
                ∫ x in (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))),
                  up'.2 x * w1pDiv (fun α => (v α : W1p volume Ω 2)) x = f v) ∧
            w1pDiv (fun α => (up'.1 α : W1p volume Ω 2))
              =ᵐ[volume.restrict (Ω : Set (EuclideanSpace ℝ (Fin (n + 1))))] g) → up' = up := by
  sorry

/-- **The pressure in `Lᵖ`** (§10.1). On a bounded connected Lipschitz domain, for `ν > 0`,
`1 < p < ∞` and `1/p + 1/p′ = 1`: if `u ∈ W^{1,p}(Ω)^d` and `f ∈ W^{−1,p}(Ω)^d` satisfy
`ν∫∇u : ∇v = f(v)` for every divergence-free `v ∈ W^{1,p′}_0(Ω)^d`, there is exactly one
`q ∈ Lᵖ(Ω)` of mean zero with `ν∫∇u : ∇v − ∫ q div v = f(v)` for every `v ∈ W^{1,p′}_0(Ω)^d`, and
it satisfies `‖q‖_p ≤ C(ν Σ‖∇u_i‖_p + ‖f‖)` (Galdi, §IV.1). -/
theorem exists_stokes_pressure (Ω : Opens (EuclideanSpace ℝ (Fin (n + 1))))
    (hΩ : PDE.IsLipschitzDomain (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))
    (hb : Bornology.IsBounded (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))))
    (hc : IsConnected (Ω : Set (EuclideanSpace ℝ (Fin (n + 1))))) {ν : ℝ} (hν : 0 < ν)
    {p p' : ℝ≥0∞} [Fact (1 ≤ p)] [Fact (1 ≤ p')] (hp1 : 1 < p) (hp : p ≠ ⊤)
    (hpp' : p⁻¹ + p'⁻¹ = 1) :
    ∃ C : ℝ, ∀ (u : Fin (n + 1) → W1p volume Ω p)
      (f : StrongDual ℝ (Fin (n + 1) → W1p0 volume Ω p')),
      (∀ v : Fin (n + 1) → W1p0 volume Ω p',
        w1pDiv (fun α => (v α : W1p volume Ω p'))
          =ᵐ[volume.restrict (Ω : Set (EuclideanSpace ℝ (Fin (n + 1))))] 0 →
        ν * ∑ i, (∫ x in (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))),
          ⟪W1p.gradient (u i) x, W1p.gradient (v i : W1p volume Ω p') x⟫_ℝ) = f v) →
      ∃ q : Lp ℝ p (volume.restrict (Ω : Set (EuclideanSpace ℝ (Fin (n + 1))))),
        ((∫ x in (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))), q x = 0 ∧
          ∀ v : Fin (n + 1) → W1p0 volume Ω p',
            ν * ∑ i, (∫ x in (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))),
                ⟪W1p.gradient (u i) x, W1p.gradient (v i : W1p volume Ω p') x⟫_ℝ) -
              ∫ x in (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))),
                q x * w1pDiv (fun α => (v α : W1p volume Ω p')) x = f v) ∧
          ‖q‖ ≤ C * (ν * ∑ i, ‖W1p.gradient (u i)‖ + ‖f‖)) ∧
        ∀ q' : Lp ℝ p (volume.restrict (Ω : Set (EuclideanSpace ℝ (Fin (n + 1))))),
          (∫ x in (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))), q' x = 0 ∧
          ∀ v : Fin (n + 1) → W1p0 volume Ω p',
            ν * ∑ i, (∫ x in (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))),
                ⟪W1p.gradient (u i) x, W1p.gradient (v i : W1p volume Ω p') x⟫_ℝ) -
              ∫ x in (Ω : Set (EuclideanSpace ℝ (Fin (n + 1)))),
                q' x * w1pDiv (fun α => (v α : W1p volume Ω p')) x = f v) → q' = q := by
  sorry

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- **The Stokeslet velocity** (§10.2):
`U_ij(x) = (δ_ij|x|^{2−d}/(d − 2) + x_ix_j|x|^{−d})/(2νω_d)` for `d ≥ 3` and
`U_ij(x) = (−δ_ij log|x| + x_ix_j|x|^{−2})/(4πν)` for `d = 2`. -/
def stokesletVelocity (ν : ℝ) (x : EuclideanSpace ℝ ι) : Matrix ι ι ℝ :=
  fun i j =>
    if Fintype.card ι = 2 then
      (-(1 : Matrix ι ι ℝ) i j * Real.log ‖x‖ + x i * x j / ‖x‖ ^ 2) / (4 * Real.pi * ν)
    else
      ((1 : Matrix ι ι ℝ) i j * ‖x‖ ^ (2 - (Fintype.card ι : ℝ)) / ((Fintype.card ι : ℝ) - 2) +
          x i * x j / ‖x‖ ^ Fintype.card ι) / (2 * ν * sphereArea ι)

/-- **The Stokeslet pressure** (§10.2): `P_j(x) = x_j|x|^{−d}/ω_d`, for every `d ≥ 2`. -/
def stokesletPressure (x : EuclideanSpace ℝ ι) (j : ι) : ℝ :=
  x j / (‖x‖ ^ Fintype.card ι * sphereArea ι)

/-- **The Stokeslet is the fundamental solution of the Stokes system** (§10.2). For `d ≥ 2` and
`ν ≠ 0`, `−νΔ(Ue_j) + ∇P_j = δ₀e_j` and `div(Ue_j) = 0` in the sense of distributions:
`−ν∫ Ue_j · Δφ − ∫ P_j div φ = φ_j(0)` for smooth compactly supported fields `φ`, and
`∫ Ue_j · ∇ψ = 0` for smooth compactly supported functions `ψ` (Galdi, §IV.2). These are the
distributional identities; the solution formulas `u = Σ_j Ue_j * f_j`, `p = Σ_j P_j * f_j` are in
the README. -/
theorem stokeslet_fundamentalSolution (hd : 2 ≤ Fintype.card ι) {ν : ℝ} (hν : ν ≠ 0) (j : ι) :
    (∀ φ : EuclideanSpace ℝ ι → EuclideanSpace ℝ ι, ContDiff ℝ ∞ φ → HasCompactSupport φ →
      -ν * (∫ x, ∑ i, stokesletVelocity ν x i j *
            ∑ α, iteratedFDeriv ℝ 2 φ x
              ![EuclideanSpace.single α 1, EuclideanSpace.single α 1] i) -
          ∫ x, stokesletPressure x j * ∑ α, fderiv ℝ φ x (EuclideanSpace.single α 1) α =
        φ 0 j) ∧
    ∀ ψ : EuclideanSpace ℝ ι → ℝ, ContDiff ℝ ∞ ψ → HasCompactSupport ψ →
      ∫ x, ∑ i, stokesletVelocity ν x i j * fderiv ℝ ψ x (EuclideanSpace.single i 1) = 0 := by
  sorry

/-- **Interior regularity of the Stokes system** (§10.3). If `(u, p) ∈ H¹(B_R)^d × L²(B_R)` solves
`−νΔu + ∇p = f`, `div u = g` weakly in `B_R`, with `ν > 0`, `f ∈ L²(B_R)^d` and `g ∈ H¹(B_R)`, then
every component of `u` agrees on `B_{R/2}` with an element of `H²(B_{R/2})` and `p` with an element
of `H¹(B_{R/2})` (Galdi, §IV.4). This is the case `k = 0` of §10.3, without the estimate. -/
theorem exists_stokes_h2_interior {x₀ : EuclideanSpace ℝ ι} {R ν : ℝ} (hν : 0 < ν)
    (f : ι → Lp ℝ 2 (volume.restrict (ball x₀ R))) (g : W1p volume (openBall x₀ R) 2)
    (u : ι → W1p volume (openBall x₀ R) 2) (P : Lp ℝ 2 (volume.restrict (ball x₀ R)))
    (hmom : ∀ v : ι → W1p0 volume (openBall x₀ R) 2,
      ν * ∑ i, (∫ x in ball x₀ R,
          ⟪W1p.gradient (u i) x, W1p.gradient (v i : W1p volume (openBall x₀ R) 2) x⟫_ℝ) -
        ∫ x in ball x₀ R, P x * w1pDiv (fun α => (v α : W1p volume (openBall x₀ R) 2)) x =
      ∑ i, ∫ x in ball x₀ R, f i x * W1p.value (v i : W1p volume (openBall x₀ R) 2) x)
    (hdiv : w1pDiv u =ᵐ[volume.restrict (ball x₀ R)] W1p.value g) :
    (∀ i, ∃ w : Wkp volume (openBall x₀ (R / 2)) 2 2,
      (Wkp.value 2 w : EuclideanSpace ℝ ι → ℝ) =ᵐ[volume.restrict (ball x₀ (R / 2))]
        W1p.value (u i)) ∧
    ∃ w : W1p volume (openBall x₀ (R / 2)) 2,
      (W1p.value w : EuclideanSpace ℝ ι → ℝ) =ᵐ[volume.restrict (ball x₀ (R / 2))] P := by
  sorry

end Layer10

end TauCetiRoadmap.EllipticSystemsAndElasticity
