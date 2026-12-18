import Mathlib
import TauCeti.CategoryTheory.DG.Twisted.OneSided
import TauCeti.CategoryTheory.DG.Twisted.Pretriangulated
import TauCeti.CategoryTheory.DG.QuasiEquivalence
import TauCeti.CategoryTheory.DG.FullSubcategory
import TauCeti.CategoryTheory.DG.Functor.Basic
import TauCeti.CategoryTheory.DG.CochainComplex.Basic
import TauCeti.AlgebraicTopology.DGNerve.Functor
import TauCeti.AlgebraicTopology.DGNerve.Quasicategory
import TauCeti.AlgebraicTopology.Quasicategory.Stable
import TauCeti.AlgebraicTopology.Quasicategory.FullyFaithful

/-!
# DG categories and stable ∞-categories: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
It fixes, against the pinned Mathlib and Tau Ceti, the dg-side predicates of Layer 1 and the
dg-nerve statements of Layer 2, on Tau Ceti's carriers: `TauCeti.DGCategory`,
`TauCeti.DGTwistedObject` with its one-sided objects `TauCeti.DGTwistedObject.oneSided`,
`CategoryTheory.EnrichedFunctor.IsQuasiEquivalence`, `TauCeti.dgNerve` with
`CategoryTheory.EnrichedFunctor.mapDGNerve`, `SSet.IsStable` and `SSet.IsFullyFaithful`.

Declared here:

* `envelopeEmbedding`: the DG embedding `X ↦ X[0]` of `C` into the twisted objects of the additive
  closure of its shift closure (README §1.4).
* `PretrEnvelope`: the full DG subcategory of one-sided twisted objects, the pretriangulated
  envelope `pretr(C)` of DGAInfinity §5.4, spelled out so that the statements below compile.
* `IsPretriangulated`: every one-sided twisted complex is homotopy equivalent to an object of `C`
  (README §1.4).
* `IsMoritaFibrant`: pretriangulated with idempotent-complete `H⁰` (README §1.5).

Theorems (README §§1.4, 2.2, 2.3): invariance of `IsPretriangulated` under quasi-equivalence; the
envelope and the DG category of complexes are pretriangulated; quasi-equivalences between
pretriangulated DG categories are detected on `H⁰`; the dg nerve of a pretriangulated DG category
is stable; a quasi-equivalence gives a fully faithful and essentially surjective map of dg nerves,
and conversely between pretriangulated DG categories.

Not stated, for lack of carriers at the pins, and nothing is stated in their place: the projective
and Dwyer–Kan model structures (§§1.1–1.3, no model structure on `CochainComplex (ModuleCat k) ℤ`
or on small DG categories at the pins); the Morita model structure (§1.5); the ∞-categories
`Cat^perf_∞`, its symmetric monoidal structure and its modules (Layer 3, supplied by
EnhancedDerivedSheaves and GeneralizedCohomology as roadmap targets); `Hk`-module spectra and
spectral categories (Layer 4, no model structure on symmetric spectra at the pins); the comparison
theorem (Layer 5); the comparison of the Drinfeld quotient with the ∞-categorical Verdier quotient
(Layer 6, no DG quotient at the pins); the compatibility statements of Layer 7.
-/

namespace TauCetiRoadmap.DGAndStableInfinityCategories

open CategoryTheory TauCeti

universe u w

variable (k : Type u) [CommRing k]

/-- The DG embedding `X ↦ X[0]` of `C` into the twisted objects of the additive closure of the
shift closure of `C`, the composite of the three embeddings of Tau Ceti. It is an isomorphism on
Hom complexes, and its image generates `H⁰(pretr C)` as a triangulated category
(`TauCeti.DGTwistedObject.isLeast_isoClosure_oneSided`). -/
noncomputable abbrev envelopeEmbedding (C : Type w) [DGCategory k C] :
    EnrichedFunctor (CochainComplex (ModuleCat.{u} k) ℤ) C
      (DGTwistedObject k (DGAdditiveClosure (DGShiftClosure C))) :=
  EnrichedFunctor.comp _
    (EnrichedFunctor.comp _ (DGShiftClosure.ι k) (DGAdditiveClosure.embedding k))
    (DGTwistedObject.embedding k)

/-- The pretriangulated envelope `pretr(C)` (DGAInfinity §5.4): the full DG subcategory of the
twisted objects of the additive closure of the shift closure of `C` on the one-sided ones. -/
abbrev PretrEnvelope (C : Type w) [DGCategory k C] :=
  DGFullSubcategory
    (fun T : DGTwistedObject k (DGAdditiveClosure (DGShiftClosure C)) ↦ T.IsOneSided)

/-- A DG category is **pretriangulated** (Bondal–Kapranov) when every one-sided twisted complex
over it is isomorphic in `H⁰` of the twisted objects to the image `X[0]` of an object `X` of `C`.
Since `envelopeEmbedding` is an isomorphism on Hom complexes, this says that `C ⥤ pretr(C)` is a
quasi-equivalence. -/
def IsPretriangulated (C : Type w) [DGCategory k C] : Prop :=
  ∀ T, DGTwistedObject.oneSided k C T →
    ∃ X : C, Nonempty (DGHomotopyCategory.of k ((envelopeEmbedding k C).obj X) ≅ T)

/-- A DG category is **Morita fibrant** when it is pretriangulated and its homotopy category is
idempotent complete: the fibrant objects of Tabuada's Morita model structure. -/
def IsMoritaFibrant (C : Type w) [DGCategory k C] : Prop :=
  IsPretriangulated k C ∧ IsIdempotentComplete (DGHomotopyCategory k C)

variable {k}

/-- Being pretriangulated is invariant under quasi-equivalence. -/
theorem IsPretriangulated.of_isQuasiEquivalence {C D : Type w} [DGCategory k C] [DGCategory k D]
    (F : EnrichedFunctor (CochainComplex (ModuleCat.{u} k) ℤ) C D) (hF : F.IsQuasiEquivalence)
    (hC : IsPretriangulated k C) : IsPretriangulated k D := by
  sorry

/-- The pretriangulated envelope is pretriangulated: a one-sided twisted complex of one-sided
twisted complexes totalizes to a one-sided twisted complex. -/
theorem isPretriangulated_pretrEnvelope (C : Type w) [DGCategory k C] :
    IsPretriangulated k (PretrEnvelope k C) := by
  sorry

/-- The DG category of cochain complexes of `k`-modules is pretriangulated, with shifts and mapping
cones as the twisted complexes' totalizations. -/
theorem isPretriangulated_cochainComplex :
    IsPretriangulated k (CochainComplex (ModuleCat.{u} k) ℤ) := by
  sorry

/-- Between pretriangulated DG categories, a DG functor inducing an equivalence of homotopy
categories is a quasi-equivalence: `Hⁿ Hom(X, Y) = H⁰ Hom(X, Y[n])`. The converse holds for all DG
categories (`CategoryTheory.EnrichedFunctor.IsQuasiEquivalence.isEquivalence_mapDGHomotopyCategory`). -/
theorem isQuasiEquivalence_of_isEquivalence_mapDGHomotopyCategory {C D : Type w}
    [DGCategory k C] [DGCategory k D]
    (F : EnrichedFunctor (CochainComplex (ModuleCat.{u} k) ℤ) C D)
    (hC : IsPretriangulated k C) (hD : IsPretriangulated k D)
    [F.mapDGHomotopyCategory.IsEquivalence] : F.IsQuasiEquivalence := by
  sorry

/-- **The dg nerve of a pretriangulated DG category is stable** (Faonte, Theorem 4.3.1, for the
strict notion; README §2.2 transfers it along `C ⥤ pretr(C)`). -/
theorem isStable_dgNerve (C : Type w) [DGCategory k C] (hC : IsPretriangulated k C) :
    (dgNerve k C).IsStable := by
  sorry

/-- A quasi-equivalence induces a fully faithful map of dg nerves (Lurie, *Higher Algebra*,
proof of Proposition 1.3.1.20). -/
theorem isFullyFaithful_mapDGNerve {C D : Type w} [DGCategory k C] [DGCategory k D]
    (F : EnrichedFunctor (CochainComplex (ModuleCat.{u} k) ℤ) C D)
    (hF : F.IsQuasiEquivalence) : SSet.IsFullyFaithful F.mapDGNerve := by
  sorry

/-- **The dg nerve detects quasi-equivalences between pretriangulated DG categories**: `F` is a
quasi-equivalence exactly when `N_dg(F)` is fully faithful and essentially surjective on homotopy
categories. Without the hypotheses this fails: the inclusion of `k` into `k ⊕ kε` with `ε` in
cohomological degree `1` and `d = 0` is not a quasi-equivalence, but its dg nerve is an
isomorphism (README §2.3, Checks). -/
theorem isQuasiEquivalence_iff_mapDGNerve {C D : Type w} [DGCategory k C] [DGCategory k D]
    (F : EnrichedFunctor (CochainComplex (ModuleCat.{u} k) ℤ) C D)
    (hC : IsPretriangulated k C) (hD : IsPretriangulated k D) :
    F.IsQuasiEquivalence ↔
      SSet.IsFullyFaithful F.mapDGNerve ∧ (SSet.mapHomotopyCategory F.mapDGNerve).EssSurj := by
  sorry

end TauCetiRoadmap.DGAndStableInfinityCategories
