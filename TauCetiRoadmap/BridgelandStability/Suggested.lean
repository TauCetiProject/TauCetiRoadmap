import Mathlib
import TauCeti.CategoryTheory.GrothendieckGroup.Triangulated

/-!
# Bridgeland stability conditions: target signatures

This file is not the roadmap. The roadmap is `README.md`, which carries every target, its API
and its Checks. This file prototypes the roadmap's central structures against the pinned Mathlib
and Tau Ceti, and states some of its headline theorems with `sorry`, as suggested forms and as
part of the acceptance test of the finished roadmap. It is not an exhaustive checklist, and the
names are suggestions: the README fixes the mathematics, and an implementation may choose other
names and packaging when it states the same things.

Conventions (README, "Conventions"): `C` is a pretriangulated category in Mathlib's sense;
phases are real numbers; `P (φ + 1)` is `P φ` shifted by `1`; a Harder–Narasimhan filtration has
nonzero factors with strictly decreasing phases; the class map `v` goes from Tau Ceti's
triangulated `K₀` to a finitely generated free abelian group `Λ`; a central charge is an additive
map `Λ →+ ℂ`, and a nonzero semistable object of phase `φ` has central charge on the open ray
`ℝ_{>0} · exp (iπφ)`; the support property is the quadratic-form version (Bayer–Macrì–Stellari,
Definition A.3).

Headline theorems stated here:

* every slicing has, at each `a`, a t-structure with aisle `P((a, ∞))`, coaisle `P((-∞, a + 1])`
  and heart `P((a, a + 1])` (Layer 1; Bridgeland, the paragraphs after Lemma 3.4, with the
  proof of Proposition 5.3 for boundedness);
* Bridgeland's deformation theorem in its support-property form (Layer 5; Bridgeland,
  Theorem 1.2, and Bayer, Theorem 1.2, in the support-property form; for the effective form,
  Bayer–Macrì–Stellari, Proposition A.5): the central charge map
  `Stab_Λ(C) → Hom(Λ, ℂ)` is a local homeomorphism, and, more effectively, restricted to the
  component of a preimage it is a covering of the component of central charges whose kernel is
  `Q`-negative definite;
* the action of `ℂ` on `Stab_Λ(C)`, characterized by its formulas (Layer 6).

Every headline theorem but the action of `ℂ` assumes `[IsTriangulated C]`, as the README's
Convention 1 requires from §0.3 on; the structures themselves, and the action of `ℂ`, need only a
pretriangulated category.

Headline theorems of the README that are not stated here, each for the reason given:

* the equivalence of pre-stability conditions with pairs of a bounded heart and a stability
  function with the HN property (Layer 2): it needs the abelian structure on a heart, which is on
  Tau Ceti's main branch but not at this repository's pin (`TauCeti.AbelianK0` is at the pin);
* local finiteness (Layer 3): it needs the finite-length interval categories, which this file does
  not prototype; the equivalence of the norm and quadratic-form support properties needs only a
  norm on `ℝ ⊗[ℤ] Λ`, and is a README target that is not among the headline theorems;
* the comparison with Bridgeland's mass metric (Layer 4): it needs the phases `φ±` of §0.2 and
  the masses of §2.2, which this file does not prototype;
* the complex-manifold structure (Layer 5) and the action of the universal cover of `GL⁺(2, ℝ)`
  and of autoequivalences (Layer 6): these are data (a charted space, a group and its actions),
  which this file states only through `exists_` theorems where their characterizing properties
  pin them, as for `exists_complexAddAction`;
* the tilt and the wall-and-chamber theorem (Layer 7): the tilt is EtaleDualityAndPerverseSheaves
  §2.3's, which is not yet in Tau Ceti, and the walls need the masses of §2.2;
* the worked examples (Layer 8): §8.1 needs `D^b` of vector spaces as an essentially small
  category with its `K₀`, which this file does not set up, and §8.2 needs stability functions on
  a heart, which need the abelian structure on hearts, not at this repository's pin.
-/

namespace TauCetiRoadmap.BridgelandStability

open CategoryTheory Limits Pretriangulated Triangulated TauCeti
open scoped TensorProduct ENNReal NNReal

universe w v u

variable {C : Type u} [Category.{v} C] [Preadditive C] [HasZeroObject C] [HasShift C ℤ]
  [∀ n : ℤ, (shiftFunctor C n).Additive] [Pretriangulated C]

/-! ## Layer 0: Harder–Narasimhan filtrations and slicings -/

/-- A Harder–Narasimhan filtration of `E` with respect to a family `P : ℝ → ObjectProperty C`
of phase slices: a chain `0 = E₀ → E₁ → ⋯ → Eₙ ≅ E` in which each map `Eᵢ → Eᵢ₊₁` extends to a
distinguished triangle `Eᵢ → Eᵢ₊₁ → Aᵢ → Eᵢ⟦1⟧` whose third vertex `Aᵢ` is nonzero and lies in
`P (phase i)`, with strictly decreasing phases (Bridgeland, Definition 3.3(c); Bayer,
Definition 2.1(3)). The zero object has the filtration with `n = 0`. -/
structure HNFiltration (P : ℝ → ObjectProperty C) (E : C) where
  /-- The number of factors. -/
  n : ℕ
  /-- The filtration steps `E₀, …, Eₙ`. -/
  obj : Fin (n + 1) → C
  isZero_obj_zero : IsZero (obj 0)
  /-- The last step is `E`. -/
  isoTop : obj (Fin.last n) ≅ E
  /-- The maps `Eᵢ → Eᵢ₊₁`. -/
  mor : ∀ i : Fin n, obj i.castSucc ⟶ obj i.succ
  /-- The factors `Aᵢ`, the third vertices of the triangles. -/
  factor : Fin n → C
  /-- The phase of the `i`-th factor. -/
  phase : Fin n → ℝ
  phase_strictAnti : StrictAnti phase
  exists_distTriang : ∀ i : Fin n, ∃ (g : obj i.succ ⟶ factor i)
    (h : factor i ⟶ (obj i.castSucc)⟦(1 : ℤ)⟧), Triangle.mk (mor i) g h ∈ distTriang C
  not_isZero_factor : ∀ i : Fin n, ¬ IsZero (factor i)
  mem_factor : ∀ i : Fin n, P (phase i) (factor i)

variable (C) in
/-- A slicing of `C` (Bridgeland, Definition 3.3): isomorphism-closed phase slices containing the
zero objects, with `P (φ + 1) = P φ ⟦1⟧`, no nonzero maps from a higher to a lower phase, and a
Harder–Narasimhan filtration of every object. -/
structure Slicing where
  /-- The semistable objects of phase `φ`, together with the zero objects. -/
  P : ℝ → ObjectProperty C
  isClosedUnderIsomorphisms : ∀ φ, (P φ).IsClosedUnderIsomorphisms
  containsZero : ∀ φ, (P φ).ContainsZero
  shift_iff : ∀ (φ : ℝ) (X : C), P (φ + 1) (X⟦(1 : ℤ)⟧) ↔ P φ X
  hom_eq_zero : ∀ ⦃φ₁ φ₂ : ℝ⦄, φ₂ < φ₁ → ∀ ⦃A B : C⦄, P φ₁ A → P φ₂ B → ∀ f : A ⟶ B, f = 0
  nonempty_hnFiltration : ∀ E : C, Nonempty (HNFiltration P E)

namespace Slicing

/-- The interval subcategory `P(I)`: the objects having a Harder–Narasimhan filtration all of
whose phases lie in `I`. The README proves that, for a nonempty interval `I`, it is the
extension closure of the slices `P φ` with `φ ∈ I` (Bridgeland, the paragraph before Lemma 3.4). -/
def interval (s : Slicing C) (I : Set ℝ) : ObjectProperty C :=
  fun E => ∃ F : HNFiltration s.P E, ∀ i, F.phase i ∈ I

/-- Bridgeland's generalised distance between slicings, in the form of his Lemma 6.1, made
symmetric: the infimum of `ε ≥ 0` such that each slice of either slicing lies in the interval
subcategory `[φ - ε, φ + ε]` of the other. The README proves that it equals
`sup_{E ≠ 0} max (|φ⁺_s E - φ⁺_t E|, |φ⁻_s E - φ⁻_t E|)` (Bridgeland, §6). -/
noncomputable def edist (s t : Slicing C) : ℝ≥0∞ :=
  ⨅ (ε : ℝ≥0) (_ : (∀ (φ : ℝ) (X : C), t.P φ X → s.interval (Set.Icc (φ - ε) (φ + ε)) X) ∧
      ∀ (φ : ℝ) (X : C), s.P φ X → t.interval (Set.Icc (φ - ε) (φ + ε)) X), (ε : ℝ≥0∞)

/-! ## Layer 1: slicings and bounded t-structures -/

/-- The t-structure of a slicing at `a ∈ ℝ` (Bridgeland, the paragraphs after Lemma 3.4, with
the proof of Proposition 5.3 for boundedness): a bounded t-structure with `D^{≤ 0} = P((a, ∞))`
and `D^{≥ 0} = P((-∞, a + 1])`, whose heart is `P((a, a + 1])`. These properties determine it;
the README constructs it as `s.tStructure a`. -/
theorem exists_tStructure [IsTriangulated C] (s : Slicing C) (a : ℝ) :
    ∃ t : TStructure C, t.le 0 = s.interval (Set.Ioi a) ∧
      t.ge 0 = s.interval (Set.Iic (a + 1)) ∧ t.heart = s.interval (Set.Ioc a (a + 1)) ∧
        ∀ X : C, t.bounded X := by
  sorry

end Slicing

/-! ## Layers 2 and 3: pre-stability conditions and the support property -/

variable [EssentiallySmall.{w} C] {Λ : Type*} [AddCommGroup Λ]

variable (v : TriangulatedK0.{w} C →+ Λ)

/-- A pre-stability condition with respect to the class map `v` (Bridgeland, Definition 5.1;
Bayer, Definition 2.2): a slicing and a central charge `Z : Λ →+ ℂ` such that every nonzero
object of `P φ` has central charge on the open ray through `exp (iπφ)`. -/
structure PreStabilityCondition where
  /-- The slicing. -/
  slicing : Slicing C
  /-- The central charge. -/
  Z : Λ →+ ℂ
  mem_ray : ∀ (φ : ℝ) (E : C), slicing.P φ E → ¬ IsZero E →
    ∃ m : ℝ, 0 < m ∧
      Z (v (TriangulatedK0.of E)) = (m : ℂ) * Complex.exp (((Real.pi * φ : ℝ) : ℂ) * Complex.I)

namespace PreStabilityCondition

variable {v}

/-- The real-linear extension `Λ ⊗ ℝ → ℂ` of the central charge. -/
noncomputable def realCharge (σ : PreStabilityCondition v) : ℝ ⊗[ℤ] Λ →ₗ[ℝ] ℂ :=
  σ.Z.toIntLinearMap.liftBaseChange ℝ

/-- The support property with respect to a quadratic form `Q` on `Λ ⊗ ℝ`
(Bayer–Macrì–Stellari, Definition A.3; Bayer, Definition 1.1): `Q` is negative definite on the
kernel of the central charge, and `Q (v E) ≥ 0` for every semistable `E`. -/
def SupportProperty (σ : PreStabilityCondition v) (Q : QuadraticForm ℝ (ℝ ⊗[ℤ] Λ)) : Prop :=
  (∀ x : ℝ ⊗[ℤ] Λ, σ.realCharge x = 0 → x ≠ 0 → Q x < 0) ∧
    ∀ (φ : ℝ) (E : C), σ.slicing.P φ E → 0 ≤ Q ((1 : ℝ) ⊗ₜ v (TriangulatedK0.of E))

end PreStabilityCondition

/-- A stability condition with respect to `v`: a pre-stability condition satisfying the support
property with respect to some quadratic form (Bayer, Definition 2.7). -/
structure StabilityCondition extends PreStabilityCondition v where
  exists_supportProperty :
    ∃ Q : QuadraticForm ℝ (ℝ ⊗[ℤ] Λ), toPreStabilityCondition.SupportProperty Q

/-! ## Layer 4: the topology -/

/-- The topology of pointwise convergence on `Hom(Λ, ℂ)`. For `Λ` free of finite rank it is the
topology of a finite-dimensional complex vector space (README, §4.1). -/
@[reducible] noncomputable def chargeTopology (Λ : Type*) [AddCommGroup Λ] :
    TopologicalSpace (Λ →+ ℂ) :=
  TopologicalSpace.induced (fun Z : Λ →+ ℂ => (Z : Λ → ℂ)) inferInstance

attribute [local instance] chargeTopology

/-- The topology on `Stab_Λ(C)`: the coarsest one for which the central charge map and the map to
slicings, with the topology of Bridgeland's generalised metric, are continuous (Bayer, §2). -/
noncomputable instance : TopologicalSpace (StabilityCondition v) :=
  TopologicalSpace.induced (fun σ : StabilityCondition v => σ.Z) inferInstance ⊓
    TopologicalSpace.generateFrom
      {U | ∃ (s : Slicing C) (ε : ℝ≥0∞), 0 < ε ∧
        U = {τ : StabilityCondition v | s.edist τ.slicing < ε}}

/-! ## Layer 5: the deformation theorem

`Λ` is free of finite rank, as in the README's Convention 8. The two deformation theorems use only
that `Λ` is finitely generated, since torsion in `Λ` is invisible to `Λ →+ ℂ` and to
`ℝ ⊗[ℤ] Λ`; freeness is kept for the charts of the complex-manifold structure (README, §5.2),
which use a basis of `Λ`. -/

variable [Module.Free ℤ Λ] [Module.Finite ℤ Λ]

/-- **Bridgeland's deformation theorem** (Bridgeland, Theorem 1.2; in the support-property form,
Bayer, Theorem 1.2): the central charge map `Stab_Λ(C) → Hom(Λ, ℂ)` is a
local homeomorphism. -/
theorem isLocalHomeomorph_Z [IsTriangulated C] :
    IsLocalHomeomorph (fun σ : StabilityCondition v => σ.Z) := by
  sorry

/-- The central charges whose kernel is negative definite with respect to `Q`. -/
def negDefKernelCharges (Q : QuadraticForm ℝ (ℝ ⊗[ℤ] Λ)) : Set (Λ →+ ℂ) :=
  {W | ∀ x : ℝ ⊗[ℤ] Λ, W.toIntLinearMap.liftBaseChange ℝ x = 0 → x ≠ 0 → Q x < 0}

/-- **The effective deformation theorem** (Bayer–Macrì–Stellari, Proposition A.5; Bayer,
Theorem 1.2). Let `σ` satisfy the support property with respect to `Q`, let `U` be the connected
component of `σ.Z` in the set of central charges with `Q`-negative definite kernel, and let `𝒰` be
the connected component of `σ` in the preimage of `U`. Then every point of `𝒰` satisfies the
support property with respect to the same `Q`, and the central charge map restricts to a covering
map `𝒰 → U`. -/
theorem isCoveringMap_Z_restrict [IsTriangulated C]
    (σ : StabilityCondition v) (Q : QuadraticForm ℝ (ℝ ⊗[ℤ] Λ)) (hσ : σ.SupportProperty Q) :
    let U := connectedComponentIn (negDefKernelCharges Q) σ.Z
    let 𝒰 := connectedComponentIn ((fun τ : StabilityCondition v => τ.Z) ⁻¹' U) σ
    (∀ τ ∈ 𝒰, τ.SupportProperty Q) ∧
      ∃ h : Set.MapsTo (fun τ : StabilityCondition v => τ.Z) 𝒰 U,
        IsCoveringMap (h.restrict _ 𝒰 U) := by
  sorry

/-! ## Layer 6: group actions -/

omit [Module.Free ℤ Λ] [Module.Finite ℤ Λ] in
/-- The action of `ℂ` on `Stab_Λ(C)` (README, §6.2): an additive action in which `λ` sends
`(Z, P)` to `(exp (-iπλ) Z, P')` with `P' φ = P (φ + Re λ)`. These formulas determine it. It
holds for every `Λ` and every pretriangulated `C`, so this theorem, unlike the other headlines,
assumes neither `[IsTriangulated C]` nor that `Λ` is free of finite rank. -/
theorem exists_complexAddAction :
    ∃ _ : AddAction ℂ (StabilityCondition v), ∀ (l : ℂ) (σ : StabilityCondition v),
      (l +ᵥ σ).Z = Complex.exp (-(Real.pi : ℂ) * l * Complex.I) • σ.Z ∧
        ∀ φ : ℝ, (l +ᵥ σ).slicing.P φ = σ.slicing.P (φ + l.re) := by
  sorry

end TauCetiRoadmap.BridgelandStability
