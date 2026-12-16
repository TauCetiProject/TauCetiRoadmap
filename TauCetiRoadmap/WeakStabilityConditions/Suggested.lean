import Mathlib
import TauCeti.CategoryTheory.GrothendieckGroup.Abelian
import TauCeti.CategoryTheory.GrothendieckGroup.Triangulated.Basic
import TauCeti.CategoryTheory.Triangulated.Slicing.Basic
import TauCeti.CategoryTheory.Triangulated.TStructure.Heart

/-!
# Weak stability conditions: target signatures

This file is not the roadmap. The roadmap is `README.md`, which carries every target, its API
and its Checks. This file prototypes the roadmap's central structures against the pinned Mathlib
and Tau Ceti, and states some of its headline theorems with `sorry`, as suggested forms and as
part of the acceptance test of the finished roadmap. It is not an exhaustive checklist, and the
names are suggestions: the README fixes the mathematics, and an implementation may choose other
names and packaging when it states the same things.

Conventions (README, "Conventions"): those of BridgelandStability, with `C` a pretriangulated
category in Mathlib's sense and the class map `v` going from Tau Ceti's triangulated `K₀` to an
abelian group `Λ` (free of finite rank in the README; each statement here assumes only what it
uses). A weak stability function takes nonzero objects to `ℍ ∪ {0} = {z : Im z > 0} ∪ ℝ_{≤0}`
(W1); slopes take values in `WithTop ℝ`, with `+∞` exactly when `Im Z = 0` (W2); semistability
compares each nonzero proper subobject with its quotient (W4); and the support property is the
quadratic-form version, applied to every semistable object, including those of charge zero (W6).

Weak pre-stability conditions are prototyped on Tau Ceti's `TauCeti.Slicing`, which implements
BridgelandStability §0.1. The theorems are stated for the heart form of BLMNPS, Lemma 14.4: a
bounded t-structure with a central charge that is a weak stability function with the
Harder–Narasimhan property on the heart, which Tau Ceti makes an abelian category
(`CategoryTheory.Triangulated.TStructure.instAbelianHeartFullSubcategory`). The README states the
heart condition through the isomorphism `K₀(A) ≅ K₀(C)` of BridgelandStability §1.1, which is not
in Tau Ceti; on objects it is the function `X ↦ Z(v[X])` used here, so semistability and
Harder–Narasimhan filtrations are defined below for a function on the objects of an abelian
category.

Headline theorems stated here:

* weak pre-stability conditions correspond to their heart form (Layer 1; BLMNPS, Lemma 14.4);
* a heart is Noetherian when its zero-charge part is a Noetherian torsion subcategory and the
  central charge takes values in `ℚ ⊕ iℚ` (Layer 2; BLMNPS, Lemma 14.8);
* the tilting theorem (Layer 3; BLMNPS, Proposition 14.16): with the tilting property, the tilt
  at a slope `b`, with central charge `Z/(i − b)`, is again a weak pre-stability condition, its
  zero-charge part is a Noetherian torsion subcategory, and it keeps the support property;
* the semistable objects of the tilt (Layer 3; BLMNPS, Lemma 14.17, in the form of the README's
  §3.2(d)).

Every headline theorem assumes `[IsTriangulated C]`, which the abelian structure on a heart needs.

Headline theorems of the README that are not stated here, each for the reason given:

* the comparison of the variants of the definition (Layer 2, §2.3): it needs the definitions of
  BLMS, PT and BMS, which this file does not prototype;
* the topology (Layer 2, §2.4): it needs the extreme phases of BridgelandStability §0.2, which
  are on Tau Ceti's main branch but not at this repository's pin;
* the tilt as the action of `ℂ` when no nonzero object has charge zero (Layer 3, §3.3): the
  action is that of BridgelandStability §5.2, which is not in Tau Ceti.
-/

namespace TauCetiRoadmap.WeakStabilityConditions

open CategoryTheory Limits Pretriangulated Triangulated TauCeti
open scoped TensorProduct

universe w v u

/-! ## Layer 0: weak stability functions on abelian categories -/

/-- The values of a weak stability function on nonzero objects (README, Convention W1):
`ℍ ∪ {0} = {z : Im z > 0} ∪ ℝ_{≤0}`, with `ℍ` the half-plane of BridgelandStability's
Convention 9. -/
def weakHalfPlane : Set ℂ :=
  {z | 0 < z.im ∨ (z.im = 0 ∧ z.re ≤ 0)}

/-- The slope of a central charge (README, Convention W2): `−Re z / Im z` when `Im z > 0`, and
`+∞` otherwise. -/
noncomputable def chargeSlope (z : ℂ) : WithTop ℝ :=
  if 0 < z.im then ((-z.re / z.im : ℝ) : WithTop ℝ) else ⊤

section Abelian

variable {A : Type u} [Category.{v} A] [Abelian A]

/-- Semistability for a charge `z` on the objects of `A` (BLMNPS, Definition 14.2; PT,
Definition 2.1; README, Convention W4): `E` is nonzero, and every nonzero proper subobject
`F ⊂ E` has `μ(F) ≤ μ(E/F)`. -/
def IsWeakSemistable (z : A → ℂ) (E : A) : Prop :=
  ¬ IsZero E ∧ ∀ ⦃F : A⦄ (i : F ⟶ E) [Mono i], ¬ IsZero F → ¬ IsZero (cokernel i) →
    chargeSlope (z F) ≤ chargeSlope (z (cokernel i))

/-- A Harder–Narasimhan filtration of `E` for a charge `z` (BLMNPS, after Definition 14.3, as in
Definition 12.5; README §0.2): a chain of monomorphisms `0 = E₀ → E₁ → ⋯ → Eₙ ≅ E` whose
cokernels are semistable, with strictly decreasing slopes in `WithTop ℝ`. The zero object has
the filtration with `n = 0`. -/
structure WeakHNFiltration (z : A → ℂ) (E : A) where
  /-- The number of factors. -/
  n : ℕ
  /-- The steps `E₀, …, Eₙ`. -/
  obj : Fin (n + 1) → A
  /-- The first step `E₀` is zero. -/
  isZero_obj_zero : IsZero (obj 0)
  /-- The last step is `E`. -/
  isoTop : obj (Fin.last n) ≅ E
  /-- The inclusions `Eᵢ → Eᵢ₊₁`. -/
  mor : ∀ i : Fin n, obj i.castSucc ⟶ obj i.succ
  /-- Each inclusion is a monomorphism. -/
  mono_mor : ∀ i : Fin n, Mono (mor i)
  /-- The factors `Eᵢ₊₁/Eᵢ` are semistable. -/
  isWeakSemistable_factor : ∀ i : Fin n, IsWeakSemistable z (cokernel (mor i))
  /-- The slopes of the factors strictly decrease. -/
  slope_strictAnti : StrictAnti fun i : Fin n => chargeSlope (z (cokernel (mor i)))

/-- The slope of the `i`-th factor of a Harder–Narasimhan filtration. -/
noncomputable def WeakHNFiltration.slope {z : A → ℂ} {E : A} (F : WeakHNFiltration z E)
    (i : Fin F.n) : WithTop ℝ :=
  chargeSlope (z (cokernel (F.mor i)))

/-- The Harder–Narasimhan property: every object has a Harder–Narasimhan filtration. -/
def HasWeakHNProperty (z : A → ℂ) : Prop :=
  ∀ E : A, Nonempty (WeakHNFiltration z E)

end Abelian

/-- A weak stability function on an essentially small abelian category `A` (BLMNPS,
Definition 14.2; README §0.1): an additive map `Z : K₀(A) → ℂ` taking every nonzero object to
`ℍ ∪ {0}`. -/
structure WeakStabilityFunction (A : Type u) [Category.{v} A] [Abelian A]
    [EssentiallySmall.{w} A] where
  /-- The central charge. -/
  Z : AbelianK0 A →+ ℂ
  /-- Every nonzero object has central charge in `ℍ ∪ {0}`. -/
  mem_weakHalfPlane : ∀ E : A, ¬ IsZero E → Z (AbelianK0.of E) ∈ weakHalfPlane

namespace WeakStabilityFunction

variable {A : Type u} [Category.{v} A] [Abelian A] [EssentiallySmall.{w} A]
  (W : WeakStabilityFunction A)

/-- The central charge of an object. -/
noncomputable def charge (E : A) : ℂ :=
  W.Z (AbelianK0.of E)

/-- The zero-charge subcategory `A⁰ = {E : Z(E) = 0}` (BLMNPS, Definition 14.3). -/
def zeroCharge : ObjectProperty A :=
  fun E => W.charge E = 0

end WeakStabilityFunction

/-! ## Layer 1: weak pre-stability conditions -/

variable {C : Type u} [Category.{v} C] [Preadditive C] [HasZeroObject C] [HasShift C ℤ]
  [∀ n : ℤ, (shiftFunctor C n).Additive] [Pretriangulated C]

/-- The interval subcategory `P(I)` of a slicing (BridgelandStability, Convention 5): the objects
with a Harder–Narasimhan filtration all of whose phases lie in `I`. Tau Ceti's main branch has it
as `TauCeti.Slicing.interval`, which is not at this repository's pin. -/
def sliceInterval (s : TauCeti.Slicing C) (I : Set ℝ) : ObjectProperty C :=
  fun E => ∃ F : TauCeti.HNFiltration s.P E, ∀ i, F.phase i ∈ I

variable [EssentiallySmall.{w} C] {Λ : Type*} [AddCommGroup Λ]

variable (v : TriangulatedK0.{w} C →+ Λ)

/-- A weak pre-stability condition with respect to the class map `v` (BLMNPS, Definition 14.1;
README §1.1): a slicing and a central charge `Z : Λ →+ ℂ` such that every nonzero object of
`P φ` has central charge in `ℝ_{>0} · exp(iπφ)` when `φ` is not an integer, and in
`ℝ_{≥0} · exp(iπφ)` when it is. -/
structure WeakPreStabilityCondition where
  /-- The slicing. -/
  slicing : TauCeti.Slicing C
  /-- The central charge. -/
  Z : Λ →+ ℂ
  /-- Every nonzero object of `P φ` has central charge on the ray of phase `φ`, and it may be zero
  only when `φ` is an integer. -/
  mem_ray : ∀ (φ : ℝ) (E : C), slicing.P φ E → ¬ IsZero E →
    ∃ m : ℝ, 0 ≤ m ∧ (m = 0 → ∃ n : ℤ, φ = n) ∧
      Z (v (TriangulatedK0.of E)) = (m : ℂ) * Complex.exp (((Real.pi * φ : ℝ) : ℂ) * Complex.I)

namespace WeakPreStabilityCondition

variable {v}

/-- The zero-charge part `A⁰(σ)`: the objects of `P(1)` of central charge zero (README §1.1). -/
def zeroCharge (σ : WeakPreStabilityCondition v) : ObjectProperty C :=
  fun E => σ.slicing.P 1 E ∧ σ.Z (v (TriangulatedK0.of E)) = 0

end WeakPreStabilityCondition

section Heart

variable [IsTriangulated C]

/-- The heart form of a weak pre-stability condition (BLMNPS, Lemma 14.4; README §1.2): a bounded
t-structure `t` and a central charge `Z : Λ →+ ℂ` such that `X ↦ Z(v[X])` is a weak stability
function on the heart of `t` with the Harder–Narasimhan property. Tau Ceti's abelian structure on
the heart uses the octahedral axiom, hence `[IsTriangulated C]`. -/
structure WeakHeartPair where
  /-- The bounded t-structure. -/
  t : TStructure C
  /-- The t-structure is bounded. -/
  bounded : ∀ X : C, t.bounded X
  /-- The central charge. -/
  Z : Λ →+ ℂ
  /-- Every nonzero object of the heart has central charge in `ℍ ∪ {0}`. -/
  mem_weakHalfPlane : ∀ X : t.heart.FullSubcategory, ¬ IsZero X →
    Z (v (TriangulatedK0.of X.obj)) ∈ weakHalfPlane
  /-- The central charge has the Harder–Narasimhan property on the heart. -/
  hasWeakHNProperty :
    HasWeakHNProperty fun X : t.heart.FullSubcategory => Z (v (TriangulatedK0.of X.obj))

namespace WeakHeartPair

variable {v} (p : WeakHeartPair v)

/-- The central charge of an object of the heart. -/
noncomputable def charge (X : p.t.heart.FullSubcategory) : ℂ :=
  p.Z (v (TriangulatedK0.of X.obj))

/-- The zero-charge part `A⁰` of the heart (BLMNPS, Definition 14.3). -/
def zeroCharge : ObjectProperty p.t.heart.FullSubcategory :=
  fun X => p.charge X = 0

end WeakHeartPair

/-- **Weak pre-stability conditions and hearts** (BLMNPS, Lemma 14.4; README §1.2): a weak
pre-stability condition is determined by its heart `P((0, 1])` and its central charge, and every
heart form arises from one. -/
theorem exists_equiv_weakHeartPair :
    ∃ e : WeakPreStabilityCondition v ≃ WeakHeartPair v, ∀ σ : WeakPreStabilityCondition v,
      (e σ).Z = σ.Z ∧ (e σ).t.heart = sliceInterval σ.slicing (Set.Ioc 0 1) := by
  sorry

end Heart

/-! ## Layer 2: Noetherian torsion and support -/

section Abelian

variable {A : Type u} [Category.{v} A] [Abelian A]

/-- A Noetherian torsion subcategory (BLMNPS, Definition 14.6), for an object property `B` closed
under subobjects, quotients and extensions, such as a zero-charge subcategory (README §0.1(a)):
every object of `B` is Noetherian, and `(B, B^⊥)` is a torsion pair, that is, every object `E`
has a subobject in `B` whose quotient receives no nonzero map from an object of `B`. The
README's §2.1 proves the chain form of BLMNPS, Remark 14.7, for such `B`. -/
def IsNoetherianTorsion (B : ObjectProperty A) : Prop :=
  (∀ X : A, B X → IsNoetherianObject X) ∧
    ∀ E : A, ∃ T : Subobject E, B (T : A) ∧ ∀ X : A, B X → ∀ f : X ⟶ cokernel T.arrow, f = 0

end Abelian

namespace WeakPreStabilityCondition

variable {v}

/-- The real-linear extension `Λ ⊗ ℝ → ℂ` of the central charge. -/
noncomputable def realCharge (σ : WeakPreStabilityCondition v) : ℝ ⊗[ℤ] Λ →ₗ[ℝ] ℂ :=
  σ.Z.toIntLinearMap.liftBaseChange ℝ

/-- The support property with respect to a quadratic form `Q` on `Λ ⊗ ℝ` (README,
Convention W6): `Q` is negative definite on the kernel of the central charge, and `Q (v E) ≥ 0`
for every semistable `E`, including those of charge zero. -/
def SupportProperty (σ : WeakPreStabilityCondition v) (Q : QuadraticForm ℝ (ℝ ⊗[ℤ] Λ)) : Prop :=
  (∀ x : ℝ ⊗[ℤ] Λ, σ.realCharge x = 0 → x ≠ 0 → Q x < 0) ∧
    ∀ (φ : ℝ) (E : C), σ.slicing.P φ E → 0 ≤ Q ((1 : ℝ) ⊗ₜ v (TriangulatedK0.of E))

end WeakPreStabilityCondition

/-- A weak stability condition with respect to `v` (README, Convention W6): a weak pre-stability
condition with the support property with respect to some quadratic form. -/
structure WeakStabilityCondition extends WeakPreStabilityCondition v where
  /-- The support property holds with respect to some quadratic form on `Λ ⊗ ℝ`. -/
  exists_supportProperty :
    ∃ Q : QuadraticForm ℝ (ℝ ⊗[ℤ] Λ), toWeakPreStabilityCondition.SupportProperty Q

section Heart

variable [IsTriangulated C]

namespace WeakHeartPair

variable {v} (p : WeakHeartPair v)

/-- The real-linear extension `Λ ⊗ ℝ → ℂ` of the central charge. -/
noncomputable def realCharge : ℝ ⊗[ℤ] Λ →ₗ[ℝ] ℂ :=
  p.Z.toIntLinearMap.liftBaseChange ℝ

/-- The support property with respect to `Q` (README, Convention W6), in the heart form: every
semistable object is a shift of a semistable object of the heart, and a shift changes its class
only by a sign. -/
def SupportProperty (Q : QuadraticForm ℝ (ℝ ⊗[ℤ] Λ)) : Prop :=
  (∀ x : ℝ ⊗[ℤ] Λ, p.realCharge x = 0 → x ≠ 0 → Q x < 0) ∧
    ∀ X : p.t.heart.FullSubcategory, IsWeakSemistable p.charge X →
      0 ≤ Q ((1 : ℝ) ⊗ₜ v (TriangulatedK0.of X.obj))

end WeakHeartPair

/-- **Noetherian hearts** (BLMNPS, Lemma 14.8; README §2.1): if the zero-charge part is a
Noetherian torsion subcategory and the central charge takes values in `ℚ ⊕ iℚ`, then every object
of the heart is Noetherian. Finite generation of `Λ` makes the values of the charge discrete. -/
theorem isNoetherianObject_of_isNoetherianTorsion [Module.Finite ℤ Λ] (p : WeakHeartPair v)
    (hZ : ∀ x : Λ, ∃ q r : ℚ, p.Z x = (q : ℂ) + (r : ℂ) * Complex.I)
    (hp : IsNoetherianTorsion p.zeroCharge) (X : p.t.heart.FullSubcategory) :
    IsNoetherianObject X := by
  sorry

end Heart

/-! ## Layer 3: tilting -/

section Heart

variable [IsTriangulated C]

namespace WeakHeartPair

variable {v} (p : WeakHeartPair v)

/-- `Hom(A⁰, E) = 0`: no object of the zero-charge part has a nonzero map to `E`. -/
def HomFromZeroChargeEqZero (E : C) : Prop :=
  ∀ V : p.t.heart.FullSubcategory, p.zeroCharge V → ∀ f : V.obj ⟶ E, f = 0

/-- The torsion class `T^b` at a slope `b` (README §0.3): the objects of the heart whose
Harder–Narasimhan factors all have slope `> b`, that is, with `μ⁻ > b`. -/
def torsion (b : ℝ) : ObjectProperty p.t.heart.FullSubcategory :=
  fun X => ∃ F : WeakHNFiltration p.charge X, ∀ i, (b : WithTop ℝ) < F.slope i

/-- The torsion-free class `F^b` at a slope `b` (README §0.3): the objects of the heart whose
Harder–Narasimhan factors all have slope `≤ b`, that is, with `μ⁺ ≤ b`. -/
def torsionFree (b : ℝ) : ObjectProperty p.t.heart.FullSubcategory :=
  fun X => ∃ F : WeakHNFiltration p.charge X, ∀ i, F.slope i ≤ (b : WithTop ℝ)

/-- The tilted heart `A♯b` (README, Convention W5), the Happel–Reiten–Smalø tilt of
BridgelandStability §7.1 at the torsion pair `(T^b, F^b)`: the objects `E` in a distinguished
triangle `F⟦1⟧ → E → T → F⟦2⟧` with `F ∈ F^b` and `T ∈ T^b`. -/
def tiltedHeart (b : ℝ) : ObjectProperty C :=
  fun E => ∃ (F T : p.t.heart.FullSubcategory) (f : F.obj⟦(1 : ℤ)⟧ ⟶ E) (g : E ⟶ T.obj)
    (h : T.obj ⟶ F.obj⟦(1 : ℤ)⟧⟦(1 : ℤ)⟧),
    Triangle.mk f g h ∈ distTriang C ∧ p.torsionFree b F ∧ p.torsion b T

/-- The tilting property (BLMNPS, Definition 14.12; README §3.1): the zero-charge part is a
Noetherian torsion subcategory, and every `F` with `μ⁺(F) < +∞` sits in a short exact sequence
`0 → F → F̃ → F⁰ → 0` with `F⁰ ∈ A⁰` and `Hom(A⁰, F̃[1]) = 0`. -/
def TiltingProperty : Prop :=
  IsNoetherianTorsion p.zeroCharge ∧
    ∀ F : p.t.heart.FullSubcategory, (∃ H : WeakHNFiltration p.charge F, ∀ i, H.slope i < ⊤) →
      ∃ (G V : p.t.heart.FullSubcategory) (f : F ⟶ G) (g : G ⟶ V) (w : f ≫ g = 0),
        (ShortComplex.mk f g w).ShortExact ∧ p.zeroCharge V ∧
          p.HomFromZeroChargeEqZero (G.obj⟦(1 : ℤ)⟧)

end WeakHeartPair

/-- **The tilting theorem** (BLMNPS, Proposition 14.16; README §3.2(a)–(c)): if `p` has the
tilting property, then for every slope `b` there is a weak pre-stability condition, in heart
form, with heart the tilt `A♯b` and central charge `Z/(i − b)`; its zero-charge part is a
Noetherian torsion subcategory, and it has the support property when `p` has it. -/
theorem exists_tilt (p : WeakHeartPair v) (hp : p.TiltingProperty) (b : ℝ) :
    ∃ p' : WeakHeartPair v, p'.Z = (Complex.I - (b : ℂ))⁻¹ • p.Z ∧
      p'.t.heart = p.tiltedHeart b ∧ IsNoetherianTorsion p'.zeroCharge ∧
        ((∃ Q : QuadraticForm ℝ (ℝ ⊗[ℤ] Λ), p.SupportProperty Q) →
          ∃ Q : QuadraticForm ℝ (ℝ ⊗[ℤ] Λ), p'.SupportProperty Q) := by
  sorry

/-- **The semistable objects of the tilt** (BLMNPS, Lemma 14.17; README §3.2(d)). Let `p'` be the
tilt of `p` at `b`, and let `E` be an object of its heart with nonzero charge. Then `E` is
semistable for the tilt if and only if either `Im Z(E) ≥ 0` and `E` is a semistable object of
the old heart with `Hom(A⁰, E) = 0`, or `Im Z(E) < 0` and `E` is an extension `U[1] → E → V`
with `U` semistable and `V ∈ A⁰`, with `Hom(A⁰, E) = 0` when `Im Z_b(E) > 0`. BLMNPS print the
last condition as a consequence; the README's §3.2(d) explains why it is a condition. -/
theorem isWeakSemistable_tilt_iff (p : WeakHeartPair v) (hp : p.TiltingProperty) (b : ℝ)
    (p' : WeakHeartPair v) (hZ : p'.Z = (Complex.I - (b : ℂ))⁻¹ • p.Z)
    (ht : p'.t.heart = p.tiltedHeart b) (E : p'.t.heart.FullSubcategory)
    (hE : p'.charge E ≠ 0) :
    IsWeakSemistable p'.charge E ↔
      (0 ≤ (p.Z (v (TriangulatedK0.of E.obj))).im ∧
          ∃ hA : p.t.heart E.obj, IsWeakSemistable p.charge ⟨E.obj, hA⟩ ∧
            p.HomFromZeroChargeEqZero E.obj) ∨
        ((p.Z (v (TriangulatedK0.of E.obj))).im < 0 ∧
          (∃ (U V : p.t.heart.FullSubcategory) (f : U.obj⟦(1 : ℤ)⟧ ⟶ E.obj)
              (g : E.obj ⟶ V.obj) (h : V.obj ⟶ U.obj⟦(1 : ℤ)⟧⟦(1 : ℤ)⟧),
              Triangle.mk f g h ∈ distTriang C ∧ IsWeakSemistable p.charge U ∧
                p.zeroCharge V) ∧
          (0 < (p'.charge E).im → p.HomFromZeroChargeEqZero E.obj)) := by
  sorry

end Heart

end TauCetiRoadmap.WeakStabilityConditions
