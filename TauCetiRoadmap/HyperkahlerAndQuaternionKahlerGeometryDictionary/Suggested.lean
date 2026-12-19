module

import Mathlib.Geometry.Manifold.Instances.Sphere
import TauCeti.Geometry.Manifold.FiberBundle.Principal.Connection
import TauCeti.Geometry.Manifold.Riemannian.AlmostComplex
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Ricci
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Hom

/-!
# Hyperkähler and quaternion-Kähler geometry, a dictionary: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, against the pinned Mathlib and
Tau Ceti, the headline theorems of the roadmap that are statable at the pins, each with `sorry`,
together with the few definitions their statements need.

## Headline theorems

1. **Closed triples** (README §1.1). On a smooth Riemannian manifold, three metric-orthogonal
   smooth almost complex structures `J₁, J₂, J₃` with `J₁J₂ = J₃` are Levi-Civita parallel, that
   is form a hyperkähler structure (`IsHyperkahler`), exactly when their Kähler forms
   `ω_a(u, v) = g(J_a u, v)` are closed (`isHyperkahler_iff_isClosed_kahlerTwoForm`). The form of
   the criterion that starts from three 2-forms alone, standard at every point, is this statement
   read through the linear algebra of README §0.1, which recovers the metric and the three
   complex structures from the forms.
2. **Ricci-flatness** (README §1.1). A hyperkähler metric is Ricci-flat
   (`IsHyperkahler.ricciTensor_eq_zero`).
3. **Gibbons–Hawking closedness** (README §3.1). Over an oriented Riemannian 3-manifold with closed
   1-forms `α₀, α₁, α₂` forming a positively oriented orthonormal coframe, a smooth function `V`
   and a connection form `θ` on a smooth principal circle bundle, the three forms
   `α_a ∧ θ + V α_(a+1) ∧ α_(a+2)` (indices mod 3) on the total space are closed exactly when
   `dθ = ∗dV` (`gibbonsHawking_isClosed_iff`); `θ` is read in `ℝ` through any linear functional on
   the Lie algebra of `Circle`. The equivalence holds for every real 1-form on the total space in
   place of `θ`; it is stated for connection forms, the object of README §3.1.
4. **Freeness of the ADHM action** (README §7.1). For `t ≠ 0` the unitary group `U(n)` acts freely
   on the level `μ_ℝ = (t/2i)·1` of the real moment map on the ADHM data space `ADHMData n r`
   (`ADHMData.eq_one_of_unitaryAction_eq`), hence on the ADHM level and on its centred version.

Headline theorems of the README that are not statable at the pins, and what each lacks:

* the **hyperkähler quotient** (README §2.2), and with it the statement that the ADHM quotient at
  `t ≠ 0` is a hyperkähler manifold of dimension `4nr` (README §7.1): the pins have the quotient
  manifold theorem for a free proper smooth action on a boundaryless manifold
  (`ProperSMul.orbitRelQuotientChartedSpace`) and apply it to the level of a single equivariant
  moment map (`TauCeti.SmoothTwoForm.IsEquivariantMomentMap.orbitRelQuotientChartedSpace`), with a
  charted structure built from regularity proofs; the level of a triple of moment maps carries no
  smooth action of the group at the pins, so its quotient and the forms on it cannot be named;
* the **hyperkähler metric of the Gibbons–Hawking construction** (README §3.1), the statement that
  the closed triple of headline 3 is the Kähler triple of a hyperkähler structure for the metric
  `V g + V⁻¹θ²` on the total space: that metric would be a Riemannian metric built on the
  total space from the forms, whose positive definiteness and smoothness are theorems of their own
  (through the splitting of each tangent space by `θ`), a construction rather than a simple
  definition, and the pins have no metric determined by a definite triple (README §0.2, §1.2);
* the **quaternion-Kähler structure** of quaternionic hyperbolic space and of its quotients
  (README §6.1–§6.2): the pins have no quaternionic hyperbolic space as a Riemannian manifold,
  neither the unit ball of `ℍ^m` with the metric of the ball model nor the symmetric space
  `Sp(m, 1)/(Sp(m) × Sp(1))` (Tau Ceti has the Lie algebra `TauCeti.quaternionicUnitaryLieAlgebra`
  of `Sp(p, q)`, not the group or its symmetric space); this space is the object of
  RealSemisimpleLieGroups §5.8. The predicate of README §6.1 itself can be written at the pins,
  with `TauCeti.HasLocalContMDiffSubbundleFrames` for the family of subspaces of `End(TM)` and
  `CovariantDerivative.hom` for parallelism.

The smooth extension of the multi-centre metrics over their centres (README §3.2) and the
remaining layers, which are definitions (definite triples, gravitational instantons and their
model ends, special Kähler structures, monopole moduli spaces) whose theorems are the facts that
make them meaningful, stay in the README as targets.
-/

open Bundle Matrix
open scoped Manifold ContDiff

noncomputable section

namespace TauCetiRoadmap.HyperkahlerAndQuaternionKahlerGeometryDictionary

/-! ## Layer 1: hyperkähler structures -/

section Hyperkahler

variable {E H M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace H] {I : ModelWithCorners ℝ E H} [TopologicalSpace M] [ChartedSpace H M]
  [IsManifold I ∞ M]

/-- **§1.1. Hyperkähler structures.** Three smooth almost complex structures `J₁, J₂, J₃` on a
smooth Riemannian manifold `(M, g)` form a hyperkähler structure when each is orthogonal for `g`,
`J₁J₂ = J₃`, and each is parallel for the Levi-Civita connection of `g`, that is its covariant
derivative as a section of `End(TM)` vanishes (CVZ24, Definition 1.1; Hit92 §1.1). By Tau Ceti's
`TauCeti.SmoothAlmostComplexStructure.hom_eq_zero_iff_isClosed_and_nijenhuis_eq_zero`, for this
metric and its Levi-Civita connection, each `J_a` then has closed Kähler form and vanishing
Nijenhuis tensor, so each `(g, J_a)` is Kähler
(`TauCeti.SmoothTwoForm.Compatible.isKahler_iff_leviCivita_hom_eq_zero`). -/
structure IsHyperkahler [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
    [IsContMDiffRiemannianBundle I ∞ E (fun x : M ↦ TangentSpace I x)]
    (J₁ J₂ J₃ : TauCeti.SmoothAlmostComplexStructure I M) : Prop where
  /-- `J₁` is orthogonal for the metric. -/
  inner_apply_apply₁ : ∀ (x : M) (u v : TangentSpace I x), inner ℝ (J₁ x u) (J₁ x v) = inner ℝ u v
  /-- `J₂` is orthogonal for the metric. -/
  inner_apply_apply₂ : ∀ (x : M) (u v : TangentSpace I x), inner ℝ (J₂ x u) (J₂ x v) = inner ℝ u v
  /-- `J₃` is orthogonal for the metric. -/
  inner_apply_apply₃ : ∀ (x : M) (u v : TangentSpace I x), inner ℝ (J₃ x u) (J₃ x v) = inner ℝ u v
  /-- The quaternion relation `J₁J₂ = J₃`. -/
  apply_apply : ∀ (x : M) (v : TangentSpace I x), J₁ x (J₂ x v) = J₃ x v
  /-- `J₁` is parallel for the Levi-Civita connection. -/
  parallel₁ : ∀ x : M, (CovariantDerivative.leviCivitaConnection I M).hom
    (CovariantDerivative.leviCivitaConnection I M) J₁.toEndomorphism x = 0
  /-- `J₂` is parallel for the Levi-Civita connection. -/
  parallel₂ : ∀ x : M, (CovariantDerivative.leviCivitaConnection I M).hom
    (CovariantDerivative.leviCivitaConnection I M) J₂.toEndomorphism x = 0
  /-- `J₃` is parallel for the Levi-Civita connection. -/
  parallel₃ : ∀ x : M, (CovariantDerivative.leviCivitaConnection I M).hom
    (CovariantDerivative.leviCivitaConnection I M) J₃.toEndomorphism x = 0

/-- **§1.1. The closed-triple criterion**, in its metric form (Hit92, Theorem 2, states it for the
forms alone, which determine the metric and the structures by README §0.1). Three metric-orthogonal
smooth almost complex structures with `J₁J₂ = J₃` form a hyperkähler structure exactly when their
three Kähler forms `ω_a(u, v) = g(J_a u, v)` are closed. Route: `σ = ω₂ + iω₃` is of type
`(2, 0)` for `J₁` with kernel the `−i`-eigenbundle, so its closedness makes that eigenbundle
involutive and the Nijenhuis tensor of `J₁` vanish (Tau Ceti's
`TauCeti.SmoothAlmostComplexStructure.isInvolutiveComplexDistribution_eigenspace_neg_I_iff`); with
`ω₁` closed, `J₁` is parallel by
`TauCeti.SmoothAlmostComplexStructure.hom_eq_zero_iff_isClosed_and_nijenhuis_eq_zero` for the
Levi-Civita connection, and likewise for the cyclic permutations. The converse is the other
direction of the same theorem. -/
theorem isHyperkahler_iff_isClosed_kahlerTwoForm
    [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
    [IsContMDiffRiemannianBundle I ∞ E (fun x : M ↦ TangentSpace I x)]
    (J₁ J₂ J₃ : TauCeti.SmoothAlmostComplexStructure I M)
    (h₁ : ∀ (x : M) (u v : TangentSpace I x), inner ℝ (J₁ x u) (J₁ x v) = inner ℝ u v)
    (h₂ : ∀ (x : M) (u v : TangentSpace I x), inner ℝ (J₂ x u) (J₂ x v) = inner ℝ u v)
    (h₃ : ∀ (x : M) (u v : TangentSpace I x), inner ℝ (J₃ x u) (J₃ x v) = inner ℝ u v)
    (h₁₂ : ∀ (x : M) (v : TangentSpace I x), J₁ x (J₂ x v) = J₃ x v) :
    IsHyperkahler J₁ J₂ J₃ ↔
      (J₁.kahlerTwoForm h₁).IsClosed ∧ (J₂.kahlerTwoForm h₂).IsClosed ∧
        (J₃.kahlerTwoForm h₃).IsClosed := by
  sorry

/-- **§1.1. Ricci-flatness.** The Ricci tensor of a hyperkähler metric vanishes. Route: on a Kähler
manifold the Ricci form is `ρ(X, Y) = −½ Σ_l ⟨R(X, Y)e_l, J₁e_l⟩` (first Bianchi identity and
`∇J₁ = 0`); each `R(X, Y)` commutes with `J₁`, `J₂` and `J₃`, and the trace of `J₁ ∘ A` vanishes
for every `A` commuting with `J₂`, because `J₂⁻¹J₁J₂ = −J₁`. -/
theorem IsHyperkahler.ricciTensor_eq_zero [T2Space M]
    [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
    [IsContMDiffRiemannianBundle I ∞ E (fun x : M ↦ TangentSpace I x)]
    {J₁ J₂ J₃ : TauCeti.SmoothAlmostComplexStructure I M} (h : IsHyperkahler J₁ J₂ J₃) (x : M) :
    (CovariantDerivative.leviCivitaConnection I M).ricciTensor x = 0 := by
  sorry

end Hyperkahler

/-! ## Layer 3: the Gibbons–Hawking construction -/

section GibbonsHawking

open TauCeti TauCeti.SmoothForm

/-- **§3.1. The Gibbons–Hawking closedness criterion** (SZ24 §3.1.1; CVZ24 (2.6)–(2.10)). Let `B`
be an oriented Riemannian 3-manifold with closed 1-forms `α₀, α₁, α₂` forming a positively
oriented orthonormal coframe at every point (a flat 3-manifold with parallel coordinate forms,
such as an open subset of `ℝ³/Λ` with `dx₁, dx₂, dx₃`), `V` a smooth function on `B`, and `θ` a
connection form on a smooth principal `Circle`-bundle `π : P → B`, read in `ℝ` through a linear
functional `ℓ` on the Lie algebra of `Circle`. Then the three 2-forms
`ω_a = π*α_a ∧ ℓθ + π*(V α_(a+1) ∧ α_(a+2))` on the total space (indices mod 3) are closed exactly
when `d(ℓθ) = π*(∗dV)`. Route: as the `α_a` are closed, `dω_a = π*α_a ∧ (π*(∗dV) − d(ℓθ))`, since
`dV ∧ α_(a+1) ∧ α_(a+2) = α_a ∧ ∗dV` in the orthonormal coframe; the three `π*α_a` are linearly
independent at every point, `dπ` being onto, and on a 4-dimensional tangent space of the total
space a 2-form whose wedge with three independent covectors vanishes is zero. The equivalence holds
with any real 1-form on the total space in place of `ℓθ`; it is stated for the connection forms
that are the object of README §3.1, whose metric `V g + V⁻¹(ℓθ)²` needs `ℓ ≠ 0`. -/
theorem gibbonsHawking_isClosed_iff
    {EB HB B : Type*} [NormedAddCommGroup EB] [NormedSpace ℝ EB] [FiniteDimensional ℝ EB]
    [TopologicalSpace HB] {IB : ModelWithCorners ℝ EB HB} [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB ∞ B]
    [RiemannianBundle (fun b : B ↦ TangentSpace IB b)]
    [IsContMDiffRiemannianBundle IB ∞ EB (fun b : B ↦ TangentSpace IB b)]
    (o : Manifold.Orientation IB B (Fin 3))
    (α : Fin 3 → SmoothForm IB B ℝ 1) (hα : ∀ a, (α a).IsClosed)
    (horth : ∀ (b : B) (a c : Fin 3),
      alternatingFormInner (TangentSpace IB b) 1 ((α a).val b) ((α c).val b) =
        if a = c then 1 else 0)
    (hvol : ∀ b : B, (wedge (wedge (α 0) (α 1)) (α 2)).val b = riemannianVolumeForm o b)
    {P : B → Type*} [TopologicalSpace (TotalSpace Circle P)] [∀ b, TopologicalSpace (P b)]
    [FiberBundle Circle P] [∀ b, MulAction Circleᵐᵒᵖ (P b)] [PrincipalBundle Circle P]
    [ContMDiffFiberBundle ∞ Circle P IB (𝓡 1)]
    {θ : SmoothForm (IB.prod (𝓡 1)) (ManifoldTotalSpace Circle P) (EuclideanSpace ℝ (Fin 1)) 1}
    (hθ : PrincipalBundle.IsConnectionForm θ)
    (ℓ : EuclideanSpace ℝ (Fin 1) →L[ℝ] ℝ) (V : C^∞⟮IB, B; ℝ⟯) :
    (∀ a : Fin 3,
      (wedge (mpullback (ManifoldTotalSpace.proj Circle P)
          (ManifoldTotalSpace.contMDiff_proj ∞ Circle P IB (𝓡 1)) (α a)) (mapCoeff ℓ θ) +
        mpullback (ManifoldTotalSpace.proj Circle P)
          (ManifoldTotalSpace.contMDiff_proj ∞ Circle P IB (𝓡 1))
          (funSMulₗ V (wedge (α (a + 1)) (α (a + 2))))).IsClosed) ↔
      mextDerivₗ (IB.prod (𝓡 1)) 1 (mapCoeff ℓ θ) =
        mpullback (ManifoldTotalSpace.proj Circle P)
          (ManifoldTotalSpace.contMDiff_proj ∞ Circle P IB (𝓡 1))
          (hodgeStar o (by norm_num : 0 + 1 + 2 = 3) (mextDerivₗ IB 0 (ofFunction V))) := by
  sorry

end GibbonsHawking

/-! ## Layer 7: the ADHM quotient -/

section ADHM

/-- **§7.1. The ADHM data space** `M(n, r) = End(ℂⁿ)² ⊕ Hom(ℂ^r, ℂⁿ) ⊕ Hom(ℂⁿ, ℂ^r)` of tuples
`(B₁, B₂, i, j)`, with `n` and `r` the index types of `ℂⁿ` and `ℂ^r`. -/
@[ext]
structure ADHMData (n r : Type*) [Fintype n] [Fintype r] where
  /-- The first endomorphism of `ℂⁿ`. -/
  B₁ : Matrix n n ℂ
  /-- The second endomorphism of `ℂⁿ`. -/
  B₂ : Matrix n n ℂ
  /-- The map `ℂ^r → ℂⁿ`. -/
  i : Matrix n r ℂ
  /-- The map `ℂⁿ → ℂ^r`. -/
  j : Matrix r n ℂ

namespace ADHMData

/-- **§7.1.** The action of the unitary group `U(n)` on the ADHM data space:
`g·(B₁, B₂, i, j) = (gB₁g⁻¹, gB₂g⁻¹, gi, jg⁻¹)`, where `g⁻¹ = g*`. -/
def unitaryAction {n r : Type*} [Fintype n] [DecidableEq n] [Fintype r]
    (g : Matrix.unitaryGroup n ℂ) (x : ADHMData n r) : ADHMData n r where
  B₁ := (g : Matrix n n ℂ) * x.B₁ * star (g : Matrix n n ℂ)
  B₂ := (g : Matrix n n ℂ) * x.B₂ * star (g : Matrix n n ℂ)
  i := (g : Matrix n n ℂ) * x.i
  j := x.j * star (g : Matrix n n ℂ)

/-- **§7.1.** The real moment map of the `U(n)` action,
`μ_ℝ = (1/2i)([B₁, B₁*] + [B₂, B₂*] + ii* − j*j)`, a skew-Hermitian matrix, that is an element
of `𝔲(n)` (Car11 §2). -/
def realMoment {n r : Type*} [Fintype n] [Fintype r] (x : ADHMData n r) : Matrix n n ℂ :=
  (2 * Complex.I)⁻¹ • (x.B₁ * x.B₁ᴴ - x.B₁ᴴ * x.B₁ + (x.B₂ * x.B₂ᴴ - x.B₂ᴴ * x.B₂) +
    x.i * x.iᴴ - x.jᴴ * x.j)

/-- **§7.1. Freeness of the ADHM action.** For a real `t ≠ 0`, an element of `U(n)` that fixes a
point of the level `μ_ℝ = (t/2i)·1` of the real moment map is the identity. The complex moment map
plays no part, so the action is free on the ADHM level `μ_ℝ = (t/2i)·1, μ_ℂ = 0` and on its centred
version. Route: `g` fixes `(B₁, B₂, i, j)`, so `B₁`, `B₂`, `B₁*`, `B₂*` preserve `V' = im(g − 1)`
and its orthogonal complement `ker(g − 1)`, `im i ⊆ ker(g − 1)` and `j` vanishes on `V'`;
compressing the moment-map equation to `V'` and taking traces gives `0 = t·dim V'`. -/
theorem eq_one_of_unitaryAction_eq {n r : Type*} [Fintype n] [DecidableEq n] [Fintype r]
    {t : ℝ} (ht : t ≠ 0) {x : ADHMData n r}
    (hx : x.realMoment = ((t : ℂ) / (2 * Complex.I)) • (1 : Matrix n n ℂ))
    {g : Matrix.unitaryGroup n ℂ} (hg : unitaryAction g x = x) : g = 1 := by
  sorry

end ADHMData

end ADHM

end TauCetiRoadmap.HyperkahlerAndQuaternionKahlerGeometryDictionary
