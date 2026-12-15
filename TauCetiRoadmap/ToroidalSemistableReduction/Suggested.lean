module

import Mathlib.AlgebraicGeometry.Geometrically.Integral
import Mathlib.AlgebraicGeometry.Morphisms.Finite
import Mathlib.AlgebraicGeometry.Morphisms.Smooth
import Mathlib.AlgebraicGeometry.Morphisms.Separated
import Mathlib.AlgebraicGeometry.Morphisms.FiniteType
import Mathlib.AlgebraicGeometry.Morphisms.UnderlyingMap
import Mathlib.FieldTheory.IsAlgClosed.Basic
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.Ideal.Cotangent
import Mathlib.Topology.KrullDimension
import TauCeti.AlgebraicGeometry.Blowup.IdealSheaf
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.ProjectiveOver.Basic
import TauCeti.AlgebraicGeometry.Scheme.Regular.Scheme

/-!
# Toroidal semistable reduction: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems that are statable against the pinned Mathlib and Tau Ceti, each with `sorry`, so that the
finished roadmap is tested against them.

Stated below, through one definition, `HasSemistableCoordinatesAt` (the coordinate form of a
semistable morphism at a point, README §4.4, in the local rings of the two schemes):

* the theorem of Kempf, Knudsen, Mumford and Saint-Donat (README §6.4): a family over a
  nonsingular curve over an algebraically closed field of characteristic zero, smooth away from one
  closed point `o`, becomes, after a finite base change totally ramified over `o` and the blow-up of
  an ideal sheaf supported on the fibre over `o`, a regular variety with semistable coordinates at
  every point over `o`; this is `semistableReduction_curve`;
* Karu's semistable reduction in relative dimension at most three (README §8.5), with projective
  `B′` and `X′` (Karu asks for proper morphisms; the projective form is that of Abramovich–Karu,
  Conjecture 0.2) and semistable coordinates in the local rings at every point; this is
  `semistableReduction_relDim_le_three`.

Headline theorems that are not statable at the pins, and what each lacks:

* Log smooth families over a discrete valuation ring (README §6.1, after T. Saito) and weak
  semistable reduction for quasi-excellent schemes (README §8.3, after Illusie–Temkin) lack log
  structures: fine saturated log schemes, log smooth and integral morphisms, log regular pairs and
  fine saturated fibre products (CrystallineCohomology CR.5:log-algebra), hence toroidal schemes and
  their toroidal blow-ups (ToroidalEmbeddings).
* Semistable reduction over a discrete valuation ring of residue characteristic zero (README §6.2)
  and its global form over a regular one-dimensional base (README §6.3) lack a predicate of
  projective morphisms to a scheme that is not affine: the only predicate of projectivity at the
  pins is `AlgebraicGeometry.Scheme.IsProjectiveOver`, over an affine base, and the morphism
  `X′ → X ×_R R′` of the conclusion has a target of finite type over `R′`, not proper. Both are
  stated in the README with an arbitrary projective morphism, not a blow-up (`X ×_R R′` need not be
  integral, README §6.2, Checks), so the device used for §6.4, the blow-up of an ideal sheaf, which
  the pinned Tau Ceti constructs over any scheme, does not apply.
* The theorem of Abramovich and Karu (README §8.4) lacks toroidal embeddings and toroidal morphisms
  (classical or log), which its conclusion asserts.
* Combinatorial weak semistable reduction and Karu's combinatorial theorem (README §§2.2, 2.3) lack
  cone complexes with integral structure, their subdivisions and lattice alterations, the carriers
  of ConeComplexesAndSubdivisions.
-/

namespace TauCetiRoadmap.ToroidalSemistableReduction

open IsLocalRing CategoryTheory Limits AlgebraicGeometry TauCeti.AlgebraicGeometry

universe u

/-! ## Layer 4: Weakly semistable morphisms -/

/-- A morphism of schemes `f : X ⟶ Y` has *semistable coordinates* at the point `x` of `X` when the
local rings `O_{Y, f x}` and `O_{X, x}` are regular and there are a regular system of parameters
`t₀, …, t_{m−1}` of `O_{Y, f x}`, elements `y₀, …, y_{l−1}` of the maximal ideal of `O_{X, x}`
with linearly independent images in its cotangent space (part of a regular system of parameters),
and pairwise disjoint nonempty sets `c i` of indices such that `f^♯(t_i) = ∏_{j ∈ c i} y_j`.
This is Karu's definition of a semistable morphism (Karu, Conjecture 1.3), stated in the local
rings of `X` and `Y` instead of formal coordinates at closed points (README §4.4). -/
def HasSemistableCoordinatesAt {X Y : Scheme.{u}} (f : X ⟶ Y) (x : X) : Prop :=
  IsRegularLocalRing (Y.presheaf.stalk (f x)) ∧ IsRegularLocalRing (X.presheaf.stalk x) ∧
    ∃ (m l : ℕ) (t : Fin m → maximalIdeal (Y.presheaf.stalk (f x)))
      (y : Fin l → maximalIdeal (X.presheaf.stalk x)) (c : Fin m → Finset (Fin l)),
      Ideal.span (Set.range fun i ↦ (t i : Y.presheaf.stalk (f x))) =
          maximalIdeal (Y.presheaf.stalk (f x)) ∧
        (m : WithBot ℕ∞) = ringKrullDim (Y.presheaf.stalk (f x)) ∧
        LinearIndependent (ResidueField (X.presheaf.stalk x))
          (fun j ↦ (maximalIdeal (X.presheaf.stalk x)).toCotangent (y j) :
            Fin l → CotangentSpace (X.presheaf.stalk x)) ∧
        (∀ i, (c i).Nonempty) ∧ Pairwise (fun i i' ↦ Disjoint (c i) (c i')) ∧
        ∀ i, (f.stalkMap x).hom (t i) = ∏ j ∈ c i, (y j : X.presheaf.stalk x)

/-! ## Layer 6: Semistable reduction over a base of dimension one -/

/-- **The semistable reduction theorem of Kempf, Knudsen, Mumford and Saint-Donat** (README §6.4;
Kempf–Knudsen–Mumford–Saint-Donat, the theorem on p. 53; Karu, Theorem 1.1). Let `k` be an
algebraically closed field of characteristic zero, `B` a nonsingular curve over `k` (integral,
regular, separated and of finite type over `k`, of dimension one), `o` a closed point of `B`, and
`π : X ⟶ B` a surjective, separated morphism of finite type from an integral scheme, smooth over
`B ∖ {o}`. Then there are a finite surjective morphism `f : B′ ⟶ B` from an integral regular
scheme with `f⁻¹(o) = {o′}` and an ideal sheaf `I` on `X ×_B B′`, supported on the fibre over
`o′`, whose blow-up `X′` is integral and regular, and the composite `π′ : X′ ⟶ B′` has
semistable coordinates at every point over `o′`: its fibre over `o′` is reduced with strict normal
crossings support. -/
theorem semistableReduction_curve (k : Type u) [Field k] [IsAlgClosed k] [CharZero k]
    {X B : Scheme.{u}} [B.Over (Spec (.of k))] [IsIntegral B] [IsRegular B]
    [IsSeparated (B ↘ Spec (.of k))] [LocallyOfFiniteType (B ↘ Spec (.of k))]
    [QuasiCompact (B ↘ Spec (.of k))] (hB : topologicalKrullDim B = 1)
    (o : B) (ho : IsClosed ({o} : Set B))
    [IsIntegral X] (π : X ⟶ B) [Surjective π] [IsSeparated π] [LocallyOfFiniteType π]
    [QuasiCompact π] (hπ : Smooth (π ∣_ ⟨{o}ᶜ, ho.isOpen_compl⟩)) :
    ∃ (B' : Scheme.{u}) (f : B' ⟶ B) (o' : B'),
      IsIntegral B' ∧ IsRegular B' ∧ IsFinite f ∧ Surjective f ∧ f ⁻¹' {o} = {o'} ∧
      ∃ I : (pullback π f).IdealSheafData,
        (I.support : Set _) ⊆ pullback.snd π f ⁻¹' {o'} ∧
        IsIntegral I.blowup ∧ IsRegular I.blowup ∧
        ∀ x : I.blowup, (I.blowupToBase ≫ pullback.snd π f) x = o' →
          HasSemistableCoordinatesAt (I.blowupToBase ≫ pullback.snd π f) x := by
  sorry

/-! ## Layer 8: Bases of arbitrary dimension -/

/-- **Karu's semistable reduction in relative dimension at most three** (README §8.5; Karu,
Theorem 1.6 and Conjecture 1.3). Let `k` be an algebraically closed field of characteristic zero and
`f : X ⟶ B` a surjective morphism of integral schemes projective over `k`, with geometrically
integral generic fibre and `dim X ≤ dim B + 3`. Then there are an integral regular scheme `B′`
projective over `k` with a surjective morphism `h : B′ ⟶ B` over `k`, finite over a nonempty open
subscheme of `B` (a projective alteration), and an integral scheme `X′` projective over `k` with a
morphism `g : X′ ⟶ X ×_B B′` over `k`, an isomorphism over a nonempty open subscheme of
`X ×_B B′`, whose composite `f′ : X′ ⟶ B′` is surjective (so that `g` is a projective
modification of the proper transform of `X`), such that `f′` has semistable coordinates at every
point of `X′`. Karu asks for proper `B′ → B` and `X′ → X ×_B B′`; the projective form is that of
Abramovich–Karu, Conjecture 0.2, and is what the route of README §8.5 gives. -/
theorem semistableReduction_relDim_le_three (k : Type u) [Field k] [IsAlgClosed k] [CharZero k]
    {X B : Scheme.{u}} [X.Over (Spec (.of k))] [B.Over (Spec (.of k))]
    [X.IsProjectiveOver k] [B.IsProjectiveOver k] [IsIntegral X] [IsIntegral B]
    (f : X ⟶ B) [f.IsOver (Spec (.of k))] [Surjective f]
    [GeometricallyIntegral (f.fiberToSpecResidueField (genericPoint B))]
    (hdim : topologicalKrullDim X ≤ topologicalKrullDim B + 3) :
    ∃ (B' : Scheme.{u}) (_ : B'.Over (Spec (.of k))) (h : B' ⟶ B),
      B'.IsProjectiveOver k ∧ IsIntegral B' ∧ IsRegular B' ∧ h.IsOver (Spec (.of k)) ∧
        Surjective h ∧ (∃ V : B.Opens, V ≠ ⊥ ∧ IsFinite (h ∣_ V)) ∧
      ∃ (X' : Scheme.{u}) (_ : X'.Over (Spec (.of k))) (g : X' ⟶ pullback f h),
        X'.IsProjectiveOver k ∧ IsIntegral X' ∧ (g ≫ pullback.fst f h).IsOver (Spec (.of k)) ∧
          (∃ W : (pullback f h).Opens, W ≠ ⊥ ∧ IsIso (g ∣_ W)) ∧
          Surjective (g ≫ pullback.snd f h) ∧
          ∀ x : X', HasSemistableCoordinatesAt (g ≫ pullback.snd f h) x := by
  sorry

end TauCetiRoadmap.ToroidalSemistableReduction
