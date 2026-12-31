module

public import Mathlib.RingTheory.Henselian
public import TauCeti.AlgebraicGeometry.AbelianScheme.Product
public import TauCeti.AlgebraicGeometry.Cohomology.Module.Base
public import TauCeti.AlgebraicGeometry.LineBundle.RelativelyAmple
public import TauCeti.AlgebraicGeometry.Morphisms.Projective.Basic

/-!
# Abelian duality and lifting, part II: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems that are statable against the pinned Mathlib and Tau Ceti, each with `sorry`, together
with the few definitions they need: the class `δ_x(z) = (x + z)^*L − x^*L` of the README's
Conventions, the separation of `p`-torsion by a line-bundle class (README 2.4(c)), its fibrewise
form (README 3.5(a)), and the structure of a scheme over the base carried by an abelian scheme.

Abelian schemes are Tau Ceti's `TauCeti.AlgebraicGeometry.AbelianScheme`, line-bundle classes
are `TauCeti.AlgebraicGeometry.LineBundleClass`, projectivity of a morphism is
`TauCeti.AlgebraicGeometry.IsProjective` (over an affine base, a closed immersion into some
`ℙ^N` of the base), and `H¹(B, O_B)` is `Scheme.Modules.Cohomology` of the structure sheaf with
its module structure over the base ring. The README's sections 1.1–3.5 are stated, as the formal
library states them, for the commutative groups and abelian schemes of AbelianDualityAndLifting;
the theorems here are stated for the Tau Ceti objects, as README 3.5(b) and 3.8 describe.

The headline theorems stated here are:

* README 3.5(b), (H1): over a Noetherian ring `R` with a surjection `π : R → S` onto a principal
  ideal domain whose kernel is henselian, and `p > 0` zero in `S`, a projective abelian scheme over
  `S` with a line-bundle class separating `p`-torsion on the fibres is the reduction of a
  projective abelian scheme over `R`
  (`exists_lift_of_separatesTorsionOnFibres_of_isPrincipalIdealRing`);
* README 3.8: the same along every henselian pair `(R, I)` with `R/I` Noetherian, for an abelian
  scheme over `R/I` with a relatively ample class (`exists_lift_of_separatesTorsionOnFibres`);
* README 3.9: models over a henselian pair `(R, pR)` with `R/pR` Noetherian and every finite
  projective `R/pR`-module free: for abelian schemes `A`, `D` over `R/pR` with relatively ample
  classes and a class on `A × D` separating `p`-torsion on the fibres, there is a projective
  abelian scheme `B` over `R` with `H¹(B, O_B)` free such that `A` is a retract of the reduction
  `B_(R/pR)`, by homomorphisms `i : A → B_(R/pR)` and `r : B_(R/pR) → A` with `r ∘ i = id_A`
  (`exists_model_of_separatesTorsionOnFibres`).

The headline theorems not statable at the pins:

* README 1.6 and the class (UV) of 1.2: an abelian scheme over a ring `K` has a
  universal vector extension in cocycle form exactly when `H¹(A, O_A)` is free. The pins have no
  vector extension with coordinates and no universal vector extension of an abelian scheme; the
  cocycle form quantifies, for every ring map out of `K`, over the normalised cocycles and the
  splittings on all rings under it, a construction this roadmap specifies in its README.
* README 3.5(e), (H2), and the class (Mod): models over weakly complete rings. A model carries a
  universal vector extension of the lifted abelian scheme, which the pins lack, as above.
* README 3.5(c): the lifting of `A × D` for a dual pair `(A, D, P)`. Dual pairs, with their
  fibrewise duality by a biadditive class, are the objects of AbelianDualityAndLifting §1.1,
  which the pins do not have.
* README 3.7: polarised abelian schemes whose polarisation has degree invertible on the base lift
  along every henselian pair. The pins have no dual abelian scheme, so no polarisation and no
  degree of one.
-/

@[expose] public section

universe u

namespace TauCetiRoadmap.AbelianDualityAndLiftingPartII

open CategoryTheory Limits MonoidalCategory AlgebraicGeometry TauCeti.AlgebraicGeometry
open scoped MonObj

noncomputable section

/-! ## Layer 2: Embedded lifting -/

/-- For a group `G` over a scheme `S`, a line-bundle class `L` on `G` and sections `x`, `z` of `G`
over an `S`-scheme `X`, the class `δ_x(z) = (x + z)^*L − x^*L` in the Picard group of `X`
(README, Conventions and 2.4(c)); the group law of `G` is written multiplicatively. -/
def translationDifference {S : Scheme.{u}} {G : Over S} [GrpObj G] (L : LineBundleClass G.left)
    {X : Over S} (x z : X ⟶ G) : LineBundleClass X.left :=
  LineBundleClass.pullback (x * z).left L / LineBundleClass.pullback x.left L

/-- A line-bundle class `L` on a group `G` over `S` *separates `p`-torsion* (README 2.4(c)) if every
section `z` of `G` over an `S`-scheme `T` with `p·z = 0`, for which `δ_x(z) = δ_y(z)` for every
`T`-scheme `X` and all sections `x`, `y` of `G` over `X` (with `z` pulled back to `X`), is zero. For
an abelian variety this says that the `p`-torsion of the kernel `K(L)` of the Mumford map of `L` is
trivial as a group scheme. -/
def SeparatesTorsion {S : Scheme.{u}} {G : Over S} [GrpObj G] (L : LineBundleClass G.left)
    (p : ℕ) : Prop :=
  ∀ (T : Over S) (z : T ⟶ G), z ^ p = 1 →
    (∀ (X : Over S) (g : X ⟶ T) (x y : X ⟶ G),
      translationDifference L x (g ≫ z) = translationDifference L y (g ≫ z)) → z = 1

/-! ## Layer 3: Lifting with a separating class, and models -/

/-- A line-bundle class `P` on an abelian scheme `G` over `S` *separates `p`-torsion on the fibres*
(README 3.5(a)) if for every field `K` and every morphism `a : Spec K → S`, the pullback of `P` to
the base change `G_K` separates `p`-torsion on `G_K`. -/
def SeparatesTorsionOnFibres {S : Scheme.{u}} (G : AbelianScheme S)
    (P : LineBundleClass G.toScheme) (p : ℕ) : Prop :=
  ∀ (K : Type u) [Field K] (a : Spec (.of K) ⟶ S),
    SeparatesTorsion (G := (G.baseChange a).toOver)
      (LineBundleClass.pullback (pullback.fst G.toOver.hom a) P) p

/-- **(H1), README 3.5(b).** Let `R` be a Noetherian ring, `S` a principal ideal domain,
`π : R → S` a surjection whose kernel makes `(R, ker π)` a henselian pair, and `p > 0` an integer
that is zero in `S`. A projective abelian scheme `G` over `S` with a line-bundle class `P` that
separates `p`-torsion on the fibres is the base change along `π` of a projective abelian scheme
over `R`. The formal library OAI26lib proves the corresponding statement for its own groups and
line classes, in universe `0`, given four named classes; for the Tau Ceti objects stated here it
follows from README 3.8. -/
theorem exists_lift_of_separatesTorsionOnFibres_of_isPrincipalIdealRing
    {R S : Type u} [CommRing R] [IsNoetherianRing R] [CommRing S] [IsDomain S]
    [IsPrincipalIdealRing S] (π : R →+* S) (hπ : Function.Surjective π)
    [HenselianRing R (RingHom.ker π)] (p : ℕ) (hp : 0 < p) (hpS : (p : S) = 0)
    (G : AbelianScheme (Spec (.of S))) [IsProjective G.toOver.hom]
    (P : LineBundleClass G.toScheme) (hP : SeparatesTorsionOnFibres G P p) :
    ∃ H : AbelianScheme (Spec (.of R)), IsProjective H.toOver.hom ∧
      Nonempty (H.baseChange (Spec.map (CommRingCat.ofHom π)) ≅ G) := by
  sorry

/-- **Lifting with a separating class, README 3.8.** Let `(R, I)` be a henselian pair with `R/I`
Noetherian and `p > 0` an integer that is zero in `R/I`. An abelian scheme `G` over `R/I` that has
a relatively ample line-bundle class, with a class `P` separating `p`-torsion on the fibres, is the
base change along `R → R/I` of a projective abelian scheme over `R`. -/
theorem exists_lift_of_separatesTorsionOnFibres {R : Type u} [CommRing R] (I : Ideal R)
    [HenselianRing R I] [IsNoetherianRing (R ⧸ I)] (p : ℕ) (hp : 0 < p)
    (hpI : (p : R ⧸ I) = 0) (G : AbelianScheme (Spec (.of (R ⧸ I))))
    (hG : ∃ a : LineBundleClass G.toScheme, a.IsRelativelyAmple G.toOver.hom)
    (P : LineBundleClass G.toScheme) (hP : SeparatesTorsionOnFibres G P p) :
    ∃ H : AbelianScheme (Spec (.of R)), IsProjective H.toOver.hom ∧
      Nonempty (H.baseChange (Spec.map (CommRingCat.ofHom (Ideal.Quotient.mk I))) ≅ G) := by
  sorry

/-- An abelian scheme over `S` is a scheme over `S` through its structure morphism; over
`S = Spec R` this makes its cohomology groups `R`-modules (README 3.9). -/
instance abelianSchemeOver {S : Scheme.{u}} (B : AbelianScheme S) : B.toScheme.Over S :=
  ⟨B.toOver.hom⟩

/-- **Models over henselian pairs `(R, pR)`, README 3.9.** Let `p > 0` be an integer and `R` a ring
such that `(R, pR)` is a henselian pair and `k = R/pR` is Noetherian with every finite projective
`k`-module free. Let `A`, `D` be abelian schemes over `k` with relatively ample line-bundle classes
and `P` a class on `A × D` separating `p`-torsion on the fibres. Then there are a projective abelian
scheme `B` over `R` whose module `H¹(B, O_B)` over `R` is free and homomorphisms `i : A → B_k`,
`r : B_k → A` with `r ∘ i = id_A`. -/
theorem exists_model_of_separatesTorsionOnFibres {R : Type u} [CommRing R] (p : ℕ) (hp : 0 < p)
    [HenselianRing R (Ideal.span {(p : R)})] [IsNoetherianRing (R ⧸ Ideal.span {(p : R)})]
    (hfree : ∀ (M : Type u) [AddCommGroup M] [Module (R ⧸ Ideal.span {(p : R)}) M],
      Module.Finite (R ⧸ Ideal.span {(p : R)}) M →
        Module.Projective (R ⧸ Ideal.span {(p : R)}) M →
          Module.Free (R ⧸ Ideal.span {(p : R)}) M)
    (A D : AbelianScheme (Spec (.of (R ⧸ Ideal.span {(p : R)}))))
    (hA : ∃ a : LineBundleClass A.toScheme, a.IsRelativelyAmple A.toOver.hom)
    (hD : ∃ a : LineBundleClass D.toScheme, a.IsRelativelyAmple D.toOver.hom)
    (P : LineBundleClass (A.prod D).toScheme) (hP : SeparatesTorsionOnFibres (A.prod D) P p) :
    ∃ B : AbelianScheme (Spec (.of R)), IsProjective B.toOver.hom ∧
      Module.Free R (Scheme.Modules.Cohomology (𝟙_ B.toScheme.Modules) 1) ∧
      ∃ (i : A ⟶ B.baseChange
          (Spec.map (CommRingCat.ofHom (Ideal.Quotient.mk (Ideal.span {(p : R)})))))
        (r : B.baseChange
          (Spec.map (CommRingCat.ofHom (Ideal.Quotient.mk (Ideal.span {(p : R)})))) ⟶ A),
        i ≫ r = 𝟙 A := by
  sorry

end

end TauCetiRoadmap.AbelianDualityAndLiftingPartII
