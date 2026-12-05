import Mathlib
import TauCeti.AlgebraicGeometry.Cohomology.Genus
import TauCeti.AlgebraicGeometry.LineBundle.TensorProduct
import TauCeti.AlgebraicGeometry.Modules.Differentials.LocallyFree
import TauCeti.AlgebraicGeometry.VectorBundle.Determinant.LocallyConstantRank
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.ProjectiveLine
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.ProjectiveOver

/-!
# Elliptic surfaces and uniruledness: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is
`README.md`. The statements here are the roadmap's headline theorems, stated against the pinned
Mathlib and Tau Ceti; discharging them finishes neither a layer nor the roadmap.

Stated here:

* the surface hypotheses `IsSmoothProjectiveSurface` and the invariants of README §0.1: the
  canonical sheaf `canonicalSheaf = det Ω¹`, its tensor powers, the plurigenera `P_n`, the
  geometric genus `p_g = P_1`, the irregularity `q = h¹(O)`, `h^(1,0) = h⁰(Ω¹)` and `χ(O)`;
* the inequalities `P_n(S) ≤ P_n(X)` and `h^(1,0)(S) ≤ h^(1,0)(X)` along a dominant separable
  rational map `X ⇢ S`, which say that pluricanonical forms and one-forms pull back injectively
  (README §1.2);
* birational invariance of the plurigenera, of `h^(1,0)`, of `q` and of `χ(O)` (README §§1.2–1.4);
* uniruled and separably uniruled schemes (README §2.1), their agreement in characteristic
  zero for integral schemes locally of finite type (README §2.2), and non-uniruledness from a
  positive plurigenus (README §2.3);
* the generic-point rigidity theorem (README §2.4): in characteristic zero, a morphism from
  `ℙ¹_K` to a surface with `p_g > 0` sending a `K`-point to a point over the generic point is
  constant;
* the weight bound for Weierstrass equations over `k[t]` and the degree bound
  `deg j ≤ 12 d` for the functional `j`-invariant (README §§3.2, 3.6);
* the second headline theorem (README §4.1) for surfaces birational to a Jacobian elliptic
  surface over `ℙ¹`: if the function field of `S` is the function field over `k` of an elliptic
  Weierstrass curve over `k(t)` whose `j`-invariant has map degree greater than `12m`, then
  `χ(O_S) ≥ m + 1` and `p_g(S) ≥ m`. Since `χ(O)` and `p_g` are birational invariants, no
  relative minimality hypothesis is needed.

The statements of README §§3.1, 3.3–3.5 and 3.7 and the fibrations without a section in
README §4.1 are specified in the README only: they need the genus-one fibration carrier of
NeronModelsAndSemistableAbelianVarietiesPartII §2.1, with its relative minimality (which needs
intersection numbers on a surface), and the functional `j`-invariant of a fibration without a
section, which needs the Jacobian of its generic fibre. Neither is in the pinned libraries.
-/

universe u

namespace TauCetiRoadmap.EllipticSurfacesAndUniruledness

open CategoryTheory AlgebraicGeometry TauCeti.AlgebraicGeometry Polynomial

noncomputable section

variable (k : Type u) [Field k] (S : Scheme.{u}) [S.Over (Spec (.of k))]

/-! ## Layer 0: surfaces and their invariants -/

/-- A smooth projective surface over `k`: smooth of relative dimension two, projective and
geometrically integral over `Spec k` (README, Conventions). -/
class IsSmoothProjectiveSurface : Prop where
  smooth : SmoothOfRelativeDimension 2 (S ↘ Spec (.of k))
  projective : S.IsProjectiveOver k
  geometricallyIntegral : GeometricallyIntegral (S ↘ Spec (.of k))

/-- The canonical sheaf `ω_S = det Ω¹_{S/k}` of a scheme smooth over `k` (README §0.1). -/
def canonicalSheaf [Smooth (S ↘ Spec (.of k))] : InvertibleSheaf S :=
  FiniteLocallyFreeSheaf.det (FiniteLocallyFreeSheaf.relativeDifferentials k S)

/-- The tensor power `ω_S^(⊗n)`, with `ω_S^(⊗0) = O_S` (README §0.1). -/
def canonicalPower [Smooth (S ↘ Spec (.of k))] : ℕ → InvertibleSheaf S
  | 0 => InvertibleSheaf.trivial S
  | n + 1 => (canonicalPower n).tensorProduct (canonicalSheaf k S)

/-- The `n`-th plurigenus `P_n(S) = h⁰(S, ω_S^{⊗n})` (README §0.1). -/
def plurigenus [Smooth (S ↘ Spec (.of k))] (n : ℕ) : ℕ :=
  Module.finrank k (Scheme.Modules.Cohomology (canonicalPower k S n).obj 0)

/-- The geometric genus `p_g(S) = P_1(S) = h⁰(S, ω_S)` (README §0.1). -/
def geometricGenus [Smooth (S ↘ Spec (.of k))] : ℕ :=
  plurigenus k S 1

/-- The irregularity `q(S) = h¹(S, O_S)` (README §0.1). -/
def irregularity : ℕ :=
  Module.finrank k (Scheme.Modules.Cohomology (InvertibleSheaf.trivial S).obj 1)

/-- The Hodge number `h^(1,0)(S) = h⁰(S, Ω¹_(S/k))`, kept distinct from `q` (README §0.1). -/
def hodgeOneZero : ℕ :=
  Module.finrank k (Scheme.Modules.Cohomology (S.relativeDifferentials k) 0)

/-- The Euler characteristic `χ(O_S) = h⁰ − h¹ + h²` of the structure sheaf (README §0.1). -/
def eulerCharStructureSheaf : ℤ :=
  Scheme.Modules.eulerCharBelow k S (InvertibleSheaf.trivial S).obj 3

/-- Serre duality and the definition give `χ(O_S) = 1 − q + p_g` on a smooth projective
surface over an algebraically closed field (README §0.2). -/
theorem eulerCharStructureSheaf_eq [IsAlgClosed k] [IsSmoothProjectiveSurface k S]
    [Smooth (S ↘ Spec (.of k))] :
    eulerCharStructureSheaf k S = 1 - irregularity k S + geometricGenus k S := by
  sorry

/-- Hodge symmetry in characteristic zero: `h^(1,0) = q` (README §0.3). -/
theorem hodgeOneZero_eq_irregularity [IsAlgClosed k] [CharZero k]
    [IsSmoothProjectiveSurface k S] : hodgeOneZero k S = irregularity k S := by
  sorry

/-! ## Layer 1: birational invariance -/

variable {k S} in
/-- Plurigenera are invariant under birational maps over `k` between smooth projective
surfaces (README §1.2). -/
theorem plurigenus_eq_of_partialIso [IsAlgClosed k] {S' : Scheme.{u}} [S'.Over (Spec (.of k))]
    [IsSmoothProjectiveSurface k S] [IsSmoothProjectiveSurface k S']
    [Smooth (S ↘ Spec (.of k))] [Smooth (S' ↘ Spec (.of k))]
    (e : S.PartialIso S') (he : e.IsOver (S ↘ Spec (.of k)) (S' ↘ Spec (.of k))) (n : ℕ) :
    plurigenus k S n = plurigenus k S' n := by
  sorry

variable {k S} in
/-- The Hodge number `h^(1,0)` is a birational invariant (README §1.2). -/
theorem hodgeOneZero_eq_of_partialIso [IsAlgClosed k] {S' : Scheme.{u}}
    [S'.Over (Spec (.of k))] [IsSmoothProjectiveSurface k S] [IsSmoothProjectiveSurface k S']
    (e : S.PartialIso S') (he : e.IsOver (S ↘ Spec (.of k)) (S' ↘ Spec (.of k))) :
    hodgeOneZero k S = hodgeOneZero k S' := by
  sorry

variable {k S} in
/-- The irregularity `q = h¹(O)` is a birational invariant, in every characteristic, by
factorization into point blowups (README §1.4). -/
theorem irregularity_eq_of_partialIso [IsAlgClosed k] {S' : Scheme.{u}}
    [S'.Over (Spec (.of k))] [IsSmoothProjectiveSurface k S] [IsSmoothProjectiveSurface k S']
    (e : S.PartialIso S') (he : e.IsOver (S ↘ Spec (.of k)) (S' ↘ Spec (.of k))) :
    irregularity k S = irregularity k S' := by
  sorry

variable {k S} in
/-- Along a dominant separable rational map `X ⇢ S` of smooth projective surfaces over `k`,
represented by a partial map whose underlying morphism is smooth (README, Conventions),
pluricanonical forms and one-forms pull back injectively, so `P_n(S) ≤ P_n(X)` and
`h^(1,0)(S) ≤ h^(1,0)(X)` (README §1.2). -/
theorem plurigenus_le_and_hodgeOneZero_le_of_isDominant [IsAlgClosed k] {X : Scheme.{u}}
    [X.Over (Spec (.of k))] [IsSmoothProjectiveSurface k S] [IsSmoothProjectiveSurface k X]
    [Smooth (S ↘ Spec (.of k))] [Smooth (X ↘ Spec (.of k))]
    (f : X.PartialMap S) (hdom : IsDominant f.hom) (hsm : Smooth f.hom)
    (hf : f.hom ≫ (S ↘ Spec (.of k)) = f.domain.ι ≫ (X ↘ Spec (.of k))) (n : ℕ) :
    plurigenus k S n ≤ plurigenus k X n ∧ hodgeOneZero k S ≤ hodgeOneZero k X := by
  sorry

variable {k S} in
/-- The Euler characteristic `χ(O)` is a birational invariant, in every characteristic
(README §1.4). -/
theorem eulerCharStructureSheaf_eq_of_partialIso [IsAlgClosed k] {S' : Scheme.{u}}
    [S'.Over (Spec (.of k))] [IsSmoothProjectiveSurface k S] [IsSmoothProjectiveSurface k S']
    (e : S.PartialIso S') (he : e.IsOver (S ↘ Spec (.of k)) (S' ↘ Spec (.of k))) :
    eulerCharStructureSheaf k S = eulerCharStructureSheaf k S' := by
  sorry

/-! ## Layer 2: uniruledness -/

/-- `X` is **uniruled** over `k`: there are an integral scheme `Y` of finite type over `k` with
`dim Y + 1 = dim X` and a partial map `ℙ¹_k ×_k Y ⇢ X` over `k` with dominant underlying
morphism (README §2.1; Kollár, Definition IV.1.1). -/
def IsUniruled (X : Scheme.{u}) [X.Over (Spec (.of k))] : Prop :=
  ∃ (Y : Scheme.{u}) (_ : Y.Over (Spec (.of k))),
    IsIntegral Y ∧ LocallyOfFiniteType (Y ↘ Spec (.of k)) ∧
    topologicalKrullDim Y + 1 = topologicalKrullDim X ∧
    ∃ f : (Limits.pullback (projectiveLine k ↘ Spec (.of k)) (Y ↘ Spec (.of k))).PartialMap X,
      IsDominant f.hom ∧
      f.hom ≫ (X ↘ Spec (.of k)) = f.domain.ι ≫ Limits.pullback.snd _ _ ≫ (Y ↘ Spec (.of k))

/-- `X` is **separably uniruled** over `k`: as in `IsUniruled`, with a representative whose
underlying morphism is moreover smooth, equivalently whose function-field extension is
separable (README §2.1; Kollár, Definition IV.1.1 and Proposition IV.1.3). -/
def IsSeparablyUniruled (X : Scheme.{u}) [X.Over (Spec (.of k))] : Prop :=
  ∃ (Y : Scheme.{u}) (_ : Y.Over (Spec (.of k))),
    IsIntegral Y ∧ LocallyOfFiniteType (Y ↘ Spec (.of k)) ∧
    topologicalKrullDim Y + 1 = topologicalKrullDim X ∧
    ∃ f : (Limits.pullback (projectiveLine k ↘ Spec (.of k)) (Y ↘ Spec (.of k))).PartialMap X,
      IsDominant f.hom ∧ Smooth f.hom ∧
      f.hom ≫ (X ↘ Spec (.of k)) = f.domain.ι ≫ Limits.pullback.snd _ _ ≫ (Y ↘ Spec (.of k))

/-- In characteristic zero, uniruled and separably uniruled agree for an integral scheme
locally of finite type over `k`, by generic smoothness (README §2.2). -/
theorem isUniruled_iff_isSeparablyUniruled [IsAlgClosed k] [CharZero k] (X : Scheme.{u})
    [X.Over (Spec (.of k))] [IsIntegral X] [LocallyOfFiniteType (X ↘ Spec (.of k))] :
    IsUniruled k X ↔ IsSeparablyUniruled k X := by
  sorry

/-- A smooth projective surface with a positive plurigenus is not separably uniruled
(README §2.3). -/
theorem not_isSeparablyUniruled_of_plurigenus_pos [IsAlgClosed k]
    [IsSmoothProjectiveSurface k S] [Smooth (S ↘ Spec (.of k))] {n : ℕ} (hn : 1 ≤ n)
    (h : 0 < plurigenus k S n) : ¬ IsSeparablyUniruled k S := by
  sorry

/-- In characteristic zero, a smooth projective surface with `p_g > 0` is not uniruled
(README §2.3). -/
theorem not_isUniruled_of_geometricGenus_pos [IsAlgClosed k] [CharZero k]
    [IsSmoothProjectiveSurface k S] [Smooth (S ↘ Spec (.of k))]
    (h : 0 < geometricGenus k S) : ¬ IsUniruled k S := by
  sorry

/-- **Generic-point rigidity** (README §2.4). Over an algebraically closed field of
characteristic zero, let `S` be a smooth projective surface with `p_g(S) > 0`, `K ⊇ k` a field,
`x : Spec K → S` a point over the generic point of `S`, and `φ : ℙ¹_K → S` a morphism over `k`
sending some `K`-point `t₀` of `ℙ¹_K` to `x`. Then `φ` is constant with value `x`. -/
theorem eq_const_of_geometricGenus_pos [IsAlgClosed k] [CharZero k]
    [IsSmoothProjectiveSurface k S] [Smooth (S ↘ Spec (.of k))] [IsIntegral S]
    (h : 0 < geometricGenus k S) (K : Type u) [Field K] [Algebra k K]
    (x : Spec (.of K) ⟶ S) (hx : ∀ p, x.base p = genericPoint S)
    (φ : projectiveLine K ⟶ S)
    (hφ : φ ≫ (S ↘ Spec (.of k)) =
      (projectiveLine K ↘ Spec (.of K)) ≫ Spec.map (CommRingCat.ofHom (algebraMap k K)))
    (t₀ : Spec (.of K) ⟶ projectiveLine K)
    (ht₀ : t₀ ≫ (projectiveLine K ↘ Spec (.of K)) = 𝟙 _) (hφx : t₀ ≫ φ = x) :
    φ = (projectiveLine K ↘ Spec (.of K)) ≫ x := by
  sorry

/-! ## Layer 3: Weierstrass equations over `k[t]` and the functional `j`-invariant -/

/-- The degree of the map `ℙ¹ → ℙ¹` given by a rational function in lowest terms:
`max (deg num, deg denom)` (README, Conventions). It is `0` exactly for constants. -/
def ratFuncMapDegree (j : RatFunc k) : ℕ :=
  max j.num.natDegree j.denom.natDegree

/-- A Weierstrass equation over `k[t]` has **weight at most `d`** when `deg aᵢ ≤ i·d`; these
are the Weierstrass data of a fundamental line bundle `O(d)` on `ℙ¹` in the affine chart
(README §3.2; for `d = 1` this is NeronModelsAndSemistableAbelianVarietiesPartII §4.10). -/
def HasWeightAtMost (W : WeierstrassCurve k[X]) (d : ℕ) : Prop :=
  W.a₁.natDegree ≤ d ∧ W.a₂.natDegree ≤ 2 * d ∧ W.a₃.natDegree ≤ 3 * d ∧
    W.a₄.natDegree ≤ 4 * d ∧ W.a₆.natDegree ≤ 6 * d

/-- Weight bounds for the derived quantities: `deg c₄ ≤ 4d` and `deg Δ ≤ 12d` (README §3.2). -/
theorem natDegree_c₄_Δ_le {W : WeierstrassCurve k[X]} {d : ℕ} (hW : HasWeightAtMost k W d) :
    W.c₄.natDegree ≤ 4 * d ∧ W.Δ.natDegree ≤ 12 * d := by
  sorry

/-- The functional `j`-invariant `c₄³/Δ ∈ k(t)` of a weight-`d` Weierstrass equation has map
degree at most `12d` (README §3.6; Miranda, Lecture IV). -/
theorem ratFuncMapDegree_j_le {W : WeierstrassCurve k[X]} {d : ℕ}
    (hW : HasWeightAtMost k W d) :
    ratFuncMapDegree k (algebraMap k[X] (RatFunc k) W.c₄ ^ 3 /
      algebraMap k[X] (RatFunc k) W.Δ) ≤ 12 * d := by
  sorry

/-! ## Layer 4: the degree of the `j`-map and the geometric genus -/

/-- The structure map `k → k(S)` of the function field of an integral scheme over `k`. -/
def functionFieldAlgebraMap [IsIntegral S] : k →+* S.functionField :=
  (S.germToFunctionField ⊤).hom.comp
    ((S ↘ Spec (.of k)).appTop.hom.comp (Scheme.ΓSpecIso (.of k)).inv.hom)

/-- **The second headline theorem, Jacobian case** (README §4.1). Let `k` be algebraically
closed of characteristic not `2` or `3`, and `S` a smooth projective surface over `k` whose
function field is, over `k`, the function field of an elliptic Weierstrass curve `W` over
`k(t)`, so that `S` is birational to the Jacobian elliptic surface over `ℙ¹` defined by `W`. If
the functional `j`-invariant `W.j` has map degree greater than `12m`, then `χ(O_S) ≥ m + 1`
and `p_g(S) ≥ m`. For `m = 2` this is `χ(O_S) ≥ 3` and `p_g(S) ≥ 2`. -/
theorem le_eulerCharStructureSheaf_and_le_geometricGenus_of_j [IsAlgClosed k]
    (h2 : ringChar k ≠ 2) (h3 : ringChar k ≠ 3) [IsSmoothProjectiveSurface k S]
    [Smooth (S ↘ Spec (.of k))] [IsIntegral S]
    (W : WeierstrassCurve (RatFunc k)) [W.IsElliptic]
    (e : S.functionField ≃+* W.toAffine.FunctionField)
    (he : ∀ c : k, e (functionFieldAlgebraMap k S c) =
      algebraMap (RatFunc k) W.toAffine.FunctionField (algebraMap k (RatFunc k) c))
    (m : ℕ) (hj : 12 * m < ratFuncMapDegree k W.j) :
    (m : ℤ) + 1 ≤ eulerCharStructureSheaf k S ∧ m ≤ geometricGenus k S := by
  sorry

end

end TauCetiRoadmap.EllipticSurfacesAndUniruledness
