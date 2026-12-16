module

import Mathlib
import TauCeti.AlgebraicGeometry.Cohomology.EulerCharacteristic
import TauCeti.AlgebraicGeometry.IntersectionNumber.Basic
import TauCeti.AlgebraicGeometry.LineBundle.Ample
import TauCeti.AlgebraicGeometry.LineBundle.Class
import TauCeti.AlgebraicGeometry.LineBundle.Degree
import TauCeti.AlgebraicGeometry.LineBundle.Functoriality
import TauCeti.AlgebraicGeometry.LineBundle.NonvanishingLocus
import TauCeti.AlgebraicGeometry.LineBundle.Pullback
import TauCeti.AlgebraicGeometry.LineBundle.TensorProduct
import TauCeti.AlgebraicGeometry.Modules.Differentials.Rank
import TauCeti.AlgebraicGeometry.PicardFunctor.Fppf
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.ProjectiveOver.Basic
import TauCeti.AlgebraicGeometry.VectorBundle.Determinant.Basic

/-!
# Algebraic moduli for arithmetic geometry, Part II: target signatures

The roadmap is README.md; this file is not the roadmap. It states the roadmap's
headline theorems against the pinned APIs.

Murre–Oort representability is stated on the pinned relative Picard fppf sheaf. Finite type
of the torsion component lacks the identity component of the representing group scheme and
its multiplication-by-n maps. The affinization Brauer obstruction lacks the scheme units
sheaf on the fppf site and its Leray comparison. The semiample contraction dictionary and
numerical uniqueness lack the graded section algebra of an invertible sheaf on a scheme.
Openness of ampleness for proper algebraic spaces lacks algebraic spaces. The
Nakai–Moishezon criterion over an arbitrary field and Kleiman's nonnegativity theorem are stated
with `numericalIntersection`, the mixed difference of Euler characteristics that computes the
intersection numbers `(L₁ ⋯ L_d · V)`. The closed-cone descriptions of the real ample and nef
cones, absolute and relative, lack the real space of curve classes, and the real ample cone is
stated through curve degrees instead.
Geometric exceptional negativity and Zariski's lemma lack the geometric intersection
pairing, although their matrix inequalities are supplied by Tau Ceti.
Negative-curve descent and intersection-label descent lack that pairing.
Cone identification over a discrete valuation ring lacks the real space of curve
classes, its closed cones and the restriction map of numerical groups. Nef-and-big
specialization lacks the relative projective-morphism and bigness interfaces. Cascini–Tanaka
vertical descent lacks ℚ-Cartier ℚ-divisor classes with their ℚ-linear equivalence and the
relative Cartier pullback theory. Independence and transformation of AHK rank lack exceptional
prime divisor data and resolution comparison.
The Angehrn–Siu separation of points by adjoint bundles on a smooth projective complex variety
(§6.8) is stated. Its intersection numbers `(L^d · Z)` are those of `numericalIntersection`, and
it needs one further definition, the canonical bundle `det Ω_{X/k}`,
`PointSeparation.canonicalBundle`. Layer 6's theorems on pairs,
namely Nadel vanishing for pairs (§6.3), the isolated non-klt centre theorem (§6.5), and Kollár's
global generation and two-point separation for klt pairs (§§6.6–6.7), need the canonical divisor
of a normal variety, the `ℚ`-Cartier condition with pullback along proper birational morphisms,
discrepancies over all normal birational models, nef and big `ℚ`-Cartier divisors and the
multiplier ideal of a pair. The pins have Mathlib's `ℚ`-valued algebraic cycles and Tau Ceti's
Weil and Cartier divisors, but none of these.
These headlines have no substitute declarations here.
-/

namespace TauCetiRoadmap.AlgebraicModuliForArithmeticGeometryPartII

open AlgebraicGeometry CategoryTheory CategoryTheory.Limits

universe u

/-! ## Layer 0: degrees and relative numerical triviality -/

/-- An invertible sheaf on a proper k-scheme is numerically trivial when its
restriction to every integral closed curve has Euler-characteristic degree zero
over k. Singular integral curves are included. -/
def NumericallyTrivial (k : Type u) [Field k] (X : Scheme.{u})
    (x : X ⟶ Spec (CommRingCat.of k)) [IsProper x]
    (L : TauCeti.AlgebraicGeometry.InvertibleSheaf X) : Prop :=
  ∀ (C : Scheme.{u}) (_ : IsIntegral C) (i : C ⟶ X) (_ : IsClosedImmersion i),
    topologicalKrullDim C = 1 →
      letI : C.Over (Spec (CommRingCat.of k)) := ⟨i ≫ x⟩
      (((TauCeti.AlgebraicGeometry.InvertibleSheaf.pullback i).obj L).eulerDegree k) = 0

/-- Relative numerical triviality `L ≡_f 0` for a proper morphism `f : X → S`: for every
point `s` of `S`, the pullback of `L` to the scheme-theoretic fibre `X_s` is numerically
trivial over the residue field `κ(s)`, so degrees are taken over `κ(s)`. -/
def RelNumericallyTrivial {X S : Scheme.{u}} (f : X ⟶ S) [IsProper f]
    (L : TauCeti.AlgebraicGeometry.InvertibleSheaf X) : Prop :=
  ∀ s : S,
    haveI : IsProper (f.fiberToSpecResidueField s) :=
      inferInstanceAs (IsProper (pullback.snd _ _))
    NumericallyTrivial (S.residueField s) (f.fiber s) (f.fiberToSpecResidueField s)
      ((TauCeti.AlgebraicGeometry.InvertibleSheaf.pullback (f.fiberι s)).obj L)

/-! ## Layer 1: numerical groups, cones, nefness and bigness -/

/-- The subgroup of the Picard group of a proper `k`-scheme generated by the classes of
numerically trivial invertible sheaves. The quotient by it is the numerical group
`Num(X/k)`. -/
noncomputable def numericallyTrivialClasses (k : Type u) [Field k] (X : Scheme.{u})
    (x : X ⟶ Spec (CommRingCat.of k)) [IsProper x] :
    Subgroup (TauCeti.AlgebraicGeometry.LineBundleClass X) :=
  Subgroup.closure {a | ∃ L, TauCeti.AlgebraicGeometry.LineBundleClass.mk L = a ∧
    NumericallyTrivial k X x L}

/-- The subgroup of the Picard group generated by the classes of relatively numerically
trivial invertible sheaves for a proper morphism `f : X → S`. The quotient by it is the
relative numerical group `Num(X/S)`. -/
noncomputable def relNumericallyTrivialClasses {X S : Scheme.{u}} (f : X ⟶ S) [IsProper f] :
    Subgroup (TauCeti.AlgebraicGeometry.LineBundleClass X) :=
  Subgroup.closure {a | ∃ L, TauCeti.AlgebraicGeometry.LineBundleClass.mk L = a ∧
    RelNumericallyTrivial f L}

/-- Numerical Néron–Severi theorem: for a proper scheme over an arbitrary field, the
numerical group `Num(X/k)` is a free abelian group of finite rank. No reducedness,
connectedness, projectivity or perfection of `k` is assumed. Kleiman, Remark 6.19, and
Bhatt et al., Remark 2.22, give only finite type of the torsion component and finite
dimensionality of the real span; integral freeness of finite rank is the Kummer-bound route
of README §1.2. -/
theorem numericalClassGroup_free_finite (k : Type u) [Field k] (X : Scheme.{u})
    (x : X ⟶ Spec (CommRingCat.of k)) [IsProper x] :
    Module.Free ℤ (Additive (TauCeti.AlgebraicGeometry.LineBundleClass X ⧸
        numericallyTrivialClasses k X x)) ∧
      Module.Finite ℤ (Additive (TauCeti.AlgebraicGeometry.LineBundleClass X ⧸
        numericallyTrivialClasses k X x)) := by
  sorry

/-- Relative finiteness: for a proper morphism `f : X → S` to a Noetherian scheme, the
relative numerical group `Num(X/S)` is a free abelian group of finite rank. Bhatt et al.,
Remark 2.22, gives finite dimensionality of the real span `N¹(X/S)`; integral freeness of finite
rank comes from the injection into finitely many absolute numerical groups of fibres, README
§1.3. -/
theorem relNumericalClassGroup_free_finite {X S : Scheme.{u}} (f : X ⟶ S) [IsProper f]
    [IsNoetherian S] :
    Module.Free ℤ (Additive (TauCeti.AlgebraicGeometry.LineBundleClass X ⧸
        relNumericallyTrivialClasses f)) ∧
      Module.Finite ℤ (Additive (TauCeti.AlgebraicGeometry.LineBundleClass X ⧸
        relNumericallyTrivialClasses f)) := by
  sorry

/-- A line-bundle class on a proper `k`-scheme is nef when its intersection number over `k`
with every integral closed curve is nonnegative. Singular curves are included. -/
def IsNef (k : Type u) [Field k] (X : Scheme.{u}) (x : X ⟶ Spec (CommRingCat.of k))
    [IsProper x] (a : TauCeti.AlgebraicGeometry.LineBundleClass X) : Prop :=
  ∀ (C : Scheme.{u}) (_ : IsIntegral C) (i : C ⟶ X) (_ : IsClosedImmersion i),
    topologicalKrullDim C = 1 →
      letI : C.Over (Spec (CommRingCat.of k)) := ⟨i ≫ x⟩
      0 ≤ TauCeti.AlgebraicGeometry.LineBundleClass.intersectionNumber k i a

/-- The numerical intersection `(a₁ ⋯ a_r · X)` of line-bundle classes `a₁, …, a_r` on a scheme `X`
over a field `K` (README §1.7), as the mixed difference
`Σ_{S ⊆ {1, …, r}} (−1)^{r − |S|} χ(X, ⊗_{i ∈ S} a_i)`, `χ` being Tau Ceti's
`Scheme.Modules.eulerCharBelow` truncated at `r + 1`. For `X` proper over `K` of dimension at most
`r` the cohomology vanishes above degree `r`, `(n₁, …, n_r) ↦ χ(X, a₁^{n₁} ⋯ a_r^{n_r})` is a
numerical polynomial of total degree at most `r` (Stacks, Lemma 33.45.1, tag 0BEM), and this
difference is its coefficient of `n₁ ⋯ n_r`: the intersection number of Stacks, Definition 33.45.3
(tag 0BEP), which is the degree of `c₁(a₁) ∩ ⋯ ∩ c₁(a_r) ∩ [X]` (Stacks, Lemma 42.41.4, tag 0BFI).
With every `a_i` equal to `a` it is `Σ_{j=0}^{r} (−1)^{r−j} binom(r, j) χ(X, a^j)`, the
self-intersection `(a^r · X)`; for `r = 1` it is `χ(a) − χ(O_X)`. -/
noncomputable def numericalIntersection (K : Type u) [Field K] (X : Scheme.{u})
    [X.Over (Spec (.of K))] {r : ℕ} (a : Fin r → TauCeti.AlgebraicGeometry.LineBundleClass X) :
    ℤ :=
  ∑ S : Finset (Fin r), (-1 : ℤ) ^ (r - S.card) *
    TauCeti.AlgebraicGeometry.LineBundleClass.lift
      (fun L ↦ Scheme.Modules.eulerCharBelow K X L.obj (r + 1))
      (fun _ _ ⟨e⟩ ↦ Scheme.Modules.eulerCharBelow_congr K e (r + 1)) (∏ i ∈ S, a i)

/-- Nakai–Moishezon criterion over an arbitrary field (README §1.7 (i)): on a proper scheme `X`
over a field `k`, a line-bundle class `a` is ample exactly when `(a^d · V) > 0` for every integral
closed subscheme `V` of `X` of positive dimension `d`, the number being the numerical intersection
over `k` of `d` copies of the restriction of `a` to `V`. Each `V` is a `k`-scheme through its
closed immersion into `X`. No reducedness, irreducibility, projectivity, perfection of `k` or
restriction on the characteristic is imposed. Kleiman, Theorem III.1. -/
theorem isAmple_iff_forall_numericalIntersection_pos (k : Type u) [Field k] (X : Scheme.{u})
    (x : X ⟶ Spec (CommRingCat.of k)) [IsProper x]
    (a : TauCeti.AlgebraicGeometry.LineBundleClass X) :
    a.IsAmple ↔
      ∀ (V : Scheme.{u}) (_ : IsIntegral V) [V.Over (Spec (CommRingCat.of k))] (i : V ⟶ X)
        (_ : IsClosedImmersion i), V ↘ Spec (CommRingCat.of k) = i ≫ x → ∀ d : ℕ,
          0 < d → topologicalKrullDim V = d →
            0 < numericalIntersection k V
              (fun _ : Fin d ↦ TauCeti.AlgebraicGeometry.LineBundleClass.pullback i a) := by
  sorry

/-- Kleiman's nonnegativity theorem (README §1.7 (ii)): on a proper scheme `X` over a field `k`, if
the line-bundle classes `a₁, …, a_d` are nef, then `(a₁ ⋯ a_d · V) ≥ 0` for every integral closed
subscheme `V` of `X` of dimension `d`, the number being the numerical intersection over `k` of the
restrictions of the `a_i` to `V`, a `k`-scheme through its closed immersion into `X`. No
reducedness, projectivity, perfection of `k` or restriction on the characteristic is imposed.
Lazarsfeld, Theorem 1.4.9; the mixed form follows by the induction on `d` of README §1.7. -/
theorem numericalIntersection_nonneg_of_isNef (k : Type u) [Field k] (X : Scheme.{u})
    (x : X ⟶ Spec (CommRingCat.of k)) [IsProper x] (V : Scheme.{u}) [IsIntegral V]
    [V.Over (Spec (CommRingCat.of k))] (i : V ⟶ X) [IsClosedImmersion i]
    (hi : V ↘ Spec (CommRingCat.of k) = i ≫ x) (d : ℕ) (hV : topologicalKrullDim V = d)
    (a : Fin d → TauCeti.AlgebraicGeometry.LineBundleClass X) (ha : ∀ j, IsNef k X x (a j)) :
    0 ≤ numericalIntersection k V
      (fun j ↦ TauCeti.AlgebraicGeometry.LineBundleClass.pullback i (a j)) := by
  sorry

/-- Kleiman's criterion in integral form: on a proper scheme over an arbitrary field carrying an
ample class `h`, a class `a` is ample exactly when `a ^ m * h⁻ⁿ` is nef for some positive `m`
and `n`, that is, when `a` lies in the interior of the nef cone. No reducedness, irreducibility,
perfection or characteristic hypothesis is imposed. Kleiman, Theorem IV.1; Lazarsfeld,
Theorems 1.4.23 and 1.4.29. -/
theorem isAmple_iff_exists_isNef_pow_mul_inv_pow (k : Type u) [Field k] (X : Scheme.{u})
    (x : X ⟶ Spec (CommRingCat.of k)) [IsProper x]
    (h : TauCeti.AlgebraicGeometry.LineBundleClass X) (hh : h.IsAmple)
    (a : TauCeti.AlgebraicGeometry.LineBundleClass X) :
    a.IsAmple ↔ ∃ m n : ℕ, 0 < m ∧ 0 < n ∧ IsNef k X x (a ^ m * (h ^ n)⁻¹) := by
  sorry

/-- Ampleness on a proper scheme over a field depends only on the numerical class: twisting an
ample class by a numerically trivial class gives an ample class. Kleiman, Theorem IV.1. -/
theorem isAmple_mul_of_mem_numericallyTrivialClasses (k : Type u) [Field k] (X : Scheme.{u})
    (x : X ⟶ Spec (CommRingCat.of k)) [IsProper x]
    (a b : TauCeti.AlgebraicGeometry.LineBundleClass X) (ha : a.IsAmple)
    (hb : b ∈ numericallyTrivialClasses k X x) :
    (a * b).IsAmple := by
  sorry

/-- Kleiman's criterion for real classes: on a proper scheme over an arbitrary field carrying an
ample class `h`, a finite real combination `∑ tₗ aₗ` of line-bundle classes is numerically
equivalent to a nonempty finite combination of ample classes with positive real coefficients
exactly when, for some real `ε > 0`, its degree on every integral closed curve is at least `ε`
times that of `h`, that is, when its difference with `ε h` is nef. Numerical equivalence of real
classes is equality of their degrees on every integral closed curve. Each curve is a `k`-scheme
through its closed immersion into `X`, so degrees are taken over `k`. Through their classes this
covers ℚ-Cartier and ℝ-Cartier divisors. No reducedness, irreducibility, perfection or
characteristic hypothesis is imposed. Lazarsfeld, Definition 1.3.11, Corollary 1.4.10 and
Theorem 1.4.23. -/
theorem exists_isAmple_realCombination_iff_exists_pos_nef_sub (k : Type u) [Field k]
    (X : Scheme.{u}) (x : X ⟶ Spec (CommRingCat.of k)) [IsProper x]
    (h : TauCeti.AlgebraicGeometry.LineBundleClass X) (hh : h.IsAmple)
    {ι : Type*} [Fintype ι] (t : ι → ℝ) (a : ι → TauCeti.AlgebraicGeometry.LineBundleClass X) :
    (∃ (n : ℕ) (s : Fin (n + 1) → ℝ)
        (b : Fin (n + 1) → TauCeti.AlgebraicGeometry.LineBundleClass X),
      (∀ j, 0 < s j ∧ (b j).IsAmple) ∧
      ∀ (C : Scheme.{u}) (_ : IsIntegral C) [C.Over (Spec (CommRingCat.of k))] (i : C ⟶ X)
        (_ : IsClosedImmersion i), C ↘ Spec (CommRingCat.of k) = i ≫ x →
        topologicalKrullDim C = 1 →
          ∑ l, t l *
              (TauCeti.AlgebraicGeometry.LineBundleClass.intersectionNumber k i (a l) : ℝ) =
            ∑ j, s j *
              (TauCeti.AlgebraicGeometry.LineBundleClass.intersectionNumber k i (b j) : ℝ)) ↔
      ∃ ε : ℝ, 0 < ε ∧
        ∀ (C : Scheme.{u}) (_ : IsIntegral C) [C.Over (Spec (CommRingCat.of k))] (i : C ⟶ X)
          (_ : IsClosedImmersion i), C ↘ Spec (CommRingCat.of k) = i ≫ x →
          topologicalKrullDim C = 1 →
            ε * (TauCeti.AlgebraicGeometry.LineBundleClass.intersectionNumber k i h : ℝ) ≤
              ∑ l, t l *
                (TauCeti.AlgebraicGeometry.LineBundleClass.intersectionNumber k i (a l) : ℝ) := by
  sorry

/-- Relative ampleness for a morphism `f : X → S`: the restriction of the class to the preimage
of every affine open of `S` is ample. Since ampleness includes quasi-compactness of each such
preimage, `f` is quasi-compact whenever a relatively ample class exists. -/
def IsRelAmple {X S : Scheme.{u}} (f : X ⟶ S) (a : TauCeti.AlgebraicGeometry.LineBundleClass X) :
    Prop :=
  ∀ V : S.Opens, IsAffineOpen V →
    (TauCeti.AlgebraicGeometry.LineBundleClass.pullback (f ⁻¹ᵁ V).ι a).IsAmple

/-- Relative nefness for a proper morphism `f : X → S`: for every point `s` of `S`, the pullback
of the class to the scheme-theoretic fibre `X_s` is nef over the residue field `κ(s)`. For
Noetherian `S` testing closed points suffices (README §1.5). -/
def IsRelNef {X S : Scheme.{u}} (f : X ⟶ S) [IsProper f]
    (a : TauCeti.AlgebraicGeometry.LineBundleClass X) : Prop :=
  ∀ s : S,
    haveI : IsProper (f.fiberToSpecResidueField s) :=
      inferInstanceAs (IsProper (pullback.snd _ _))
    IsNef (S.residueField s) (f.fiber s) (f.fiberToSpecResidueField s)
      (TauCeti.AlgebraicGeometry.LineBundleClass.pullback (f.fiberι s) a)

/-- Relative Kleiman criterion in integral form: for a proper morphism `f : X → S` to a
Noetherian scheme and a relatively ample class `h`, a class `a` is relatively ample exactly when
`a ^ m * h⁻ⁿ` is relatively nef for some positive `m` and `n`. No reducedness, flatness or
characteristic hypothesis is imposed. The route is the absolute criterion on the fibres with
openness of fibrewise ampleness (Stacks, Lemma 0D3A). -/
theorem isRelAmple_iff_exists_isRelNef_pow_mul_inv_pow {X S : Scheme.{u}} (f : X ⟶ S)
    [IsProper f] [IsNoetherian S] (h : TauCeti.AlgebraicGeometry.LineBundleClass X)
    (hh : IsRelAmple f h) (a : TauCeti.AlgebraicGeometry.LineBundleClass X) :
    IsRelAmple f a ↔ ∃ m n : ℕ, 0 < m ∧ 0 < n ∧ IsRelNef f (a ^ m * (h ^ n)⁻¹) := by
  sorry

/-! ## Layer 2: proper Picard schemes and the numerical local system -/

/-- Murre–Oort (Kleiman, Corollary 4.18.3, with Proposition 4.17 for local finite type and
Proposition 5.3 for separatedness): for a proper scheme `X` over a field `k`, the
fppf sheafification of `T ↦ Pic(X_T)/Pic(T)` on the fppf site over `Spec k` is represented
by a separated `k`-scheme locally of finite type. The group law on the representing scheme
is determined by the group-valued sheaf; quasi-projectivity of its components and
compatibility with field extension are stated in the README. No reducedness, connectedness,
equidimensionality or universal-functions hypothesis is imposed. -/
theorem picardFppfSheaf_representable (k : Type u) [Field k] (X : Scheme.{u})
    (x : X ⟶ Spec (CommRingCat.of k)) [IsProper x] :
    ∃ P : Over (Spec (CommRingCat.of k)),
      IsSeparated P.hom ∧ LocallyOfFiniteType P.hom ∧
      Nonempty (((TauCeti.AlgebraicGeometry.relativePicardFppfSheaf x).obj ⋙
        forget AddCommGrpCat).RepresentableBy P) := by
  sorry

/-- The actual base-field automorphisms fix every geometric numerical class.
For each automorphism of the algebraic closure, the two equations specify its
unique induced map on the base change. This is numerical local-system constancy
without choosing a represented Picard sheaf (Schröer, §1, p. 5). -/
def HasTrivialNumericalGaloisAction
    (k K : Type u) [Field k] [Field K] [Algebra k K] [IsAlgClosure k K]
    (X : Scheme.{u}) (x : X ⟶ Spec (CommRingCat.of k)) [IsProper x] : Prop :=
  let b := Spec.map (CommRingCat.ofHom (algebraMap k K))
  let X_K := pullback x b
  let q : TauCeti.AlgebraicGeometry.LineBundleClass X_K →
      TauCeti.AlgebraicGeometry.LineBundleClass X_K ⧸
        numericallyTrivialClasses K X_K (pullback.snd x b) := QuotientGroup.mk
  ∀ (sigma : K ≃ₐ[k] K) (g : X_K ⟶ X_K),
    g ≫ pullback.fst x b = pullback.fst x b →
    g ≫ pullback.snd x b =
      pullback.snd x b ≫ Spec.map (CommRingCat.ofHom sigma.toRingHom) →
    ∀ L : TauCeti.AlgebraicGeometry.InvertibleSheaf X_K,
      q (TauCeti.AlgebraicGeometry.LineBundleClass.mk
        ((TauCeti.AlgebraicGeometry.InvertibleSheaf.pullback g).obj L)) =
      q (TauCeti.AlgebraicGeometry.LineBundleClass.mk L)

/-- Numerical local-system constancy is equivalent to a single positive exponent
making every geometric numerical class the pullback of an actual line bundle on X.
The exponent is uniform in the geometric line bundle; equality is in the numerical
quotient, allowing a numerically trivial twist. No reducedness, connectedness,
projectivity or perfection is assumed (Schröer, Lemma 1.1, pp. 5–6). -/
theorem constantNumericalClasses_iff_positivePowerDescent
    (k K : Type u) [Field k] [Field K] [Algebra k K] [IsAlgClosure k K]
    (X : Scheme.{u}) (x : X ⟶ Spec (CommRingCat.of k)) [IsProper x] :
    let b := Spec.map (CommRingCat.ofHom (algebraMap k K))
    let X_K := pullback x b
    let q : TauCeti.AlgebraicGeometry.LineBundleClass X_K →
        TauCeti.AlgebraicGeometry.LineBundleClass X_K ⧸
          numericallyTrivialClasses K X_K (pullback.snd x b) := QuotientGroup.mk
    HasTrivialNumericalGaloisAction k K X x ↔
      ∃ d : ℕ, 0 < d ∧
        ∀ L : TauCeti.AlgebraicGeometry.InvertibleSheaf X_K,
          ∃ M : TauCeti.AlgebraicGeometry.InvertibleSheaf X,
            q (TauCeti.AlgebraicGeometry.LineBundleClass.mk L ^ d) =
            q (TauCeti.AlgebraicGeometry.LineBundleClass.mk
              ((TauCeti.AlgebraicGeometry.InvertibleSheaf.pullback
                (pullback.fst x b)).obj M)) := by
  sorry

/-- On a proper scheme over an algebraic extension of a finite field, every
numerically trivial invertible sheaf has finite order in the Picard group.
No reducedness, projectivity or geometric integrality is assumed.
Keel, Lemma 2.16, is stated for projective schemes over the algebraic closure of a
finite field; it extends to every algebraic extension of `𝔽_p` by spreading out to a
finite subfield, and to proper schemes by the proper finite-type numerical Picard
component. -/
theorem numericallyTrivial_torsion_of_algebraic_finiteField
    (p : ℕ) [Fact p.Prime] (k : Type u) [Field k]
    [Algebra (ZMod p) k] [Algebra.IsAlgebraic (ZMod p) k]
    (X : Scheme.{u}) (x : X ⟶ Spec (CommRingCat.of k)) [IsProper x]
    (L : TauCeti.AlgebraicGeometry.InvertibleSheaf X)
    (hL : NumericallyTrivial k X x L) :
    ∃ n : ℕ, 0 < n ∧ TauCeti.AlgebraicGeometry.LineBundleClass.mk L ^ n = 1 := by
  sorry

/-! ## Layer 3: contractions, semiampleness and descent -/

/-- A contraction is proper, and its canonical structure-sheaf map is an
isomorphism: on every open of the target the induced map on sections is an
isomorphism. -/
def IsContraction {X Y : Scheme.{u}} (f : X ⟶ Y) : Prop :=
  IsProper f ∧ ∀ U : Y.Opens, IsIso (f.app U)

/-- Every proper contraction after a purely inseparable field extension descends
to a proper contraction over the original field. The target square is cartesian
and the source square commutes under the prescribed identification of the source
with its base change. No projectivity or numerical constancy is assumed.
Schröer, proof of Theorem 1.3 and the following remark, p. 7. -/
theorem contraction_descends_purelyInseparable
    (k K : Type u) [Field k] [Field K] [Algebra k K]
    [IsPurelyInseparable k K]
    (X : Scheme.{u}) (x : X ⟶ Spec (CommRingCat.of k)) [IsProper x]
    (Y' : Scheme.{u}) (y' : Y' ⟶ Spec (CommRingCat.of K)) [IsProper y']
    (f' : pullback x (Spec.map (CommRingCat.ofHom (algebraMap k K))) ⟶ Y')
    (hf' : IsContraction f')
    (hover : f' ≫ y' = pullback.snd x
      (Spec.map (CommRingCat.ofHom (algebraMap k K)))) :
    ∃ (Y : Scheme.{u}) (y : Y ⟶ Spec (CommRingCat.of k))
      (f : X ⟶ Y) (v : Y' ⟶ Y),
      IsProper y ∧ IsContraction f ∧ f ≫ y = x ∧
      IsPullback v y' y (Spec.map (CommRingCat.ofHom (algebraMap k K))) ∧
      f' ≫ v = pullback.fst x (Spec.map (CommRingCat.ofHom (algebraMap k K))) ≫ f := by
  sorry

/-- A scheme `Y` with structure morphism `y` to `Spec K`, for a field `K`, is projective
over `K` when for some `n` it admits a closed immersion over `K` into projective
`n`-space, the homogeneous spectrum of `K[T₀, …, Tₙ]` graded by total degree. -/
noncomputable def IsProjectiveOver (K : Type u) [Field K] (Y : Scheme.{u})
    (y : Y ⟶ Spec (CommRingCat.of K)) : Prop :=
  ∃ n : ℕ,
    letI : GradedAlgebra (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) K) :=
      MvPolynomial.gradedAlgebra
    ∃ i : Y ⟶ Proj (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) K),
      IsClosedImmersion i ∧
        i ≫ Proj.toSpecZero _ ≫ Spec.map (CommRingCat.ofHom (algebraMap K _)) = y

/-- Schröer, Theorem 1.3: if the numerical local system of a proper `k`-scheme `X` is
constant, every contraction of the base change of `X` to an algebraic closure onto a
projective target is the base change of a contraction of `X` onto a projective
`k`-scheme. The target square is cartesian and the source square commutes under the
prescribed identification of the source with its base change. -/
theorem contraction_descends_of_constantNumericalClasses
    (k K : Type u) [Field k] [Field K] [Algebra k K] [IsAlgClosure k K]
    (X : Scheme.{u}) (x : X ⟶ Spec (CommRingCat.of k)) [IsProper x]
    (hnum : HasTrivialNumericalGaloisAction k K X x)
    (Y' : Scheme.{u}) (y' : Y' ⟶ Spec (CommRingCat.of K)) (hY' : IsProjectiveOver K Y' y')
    (f' : pullback x (Spec.map (CommRingCat.ofHom (algebraMap k K))) ⟶ Y')
    (hf' : IsContraction f')
    (hover : f' ≫ y' = pullback.snd x
      (Spec.map (CommRingCat.ofHom (algebraMap k K)))) :
    ∃ (Y : Scheme.{u}) (y : Y ⟶ Spec (CommRingCat.of k))
      (f : X ⟶ Y) (v : Y' ⟶ Y),
      IsProjectiveOver k Y y ∧ IsContraction f ∧ f ≫ y = x ∧
      IsPullback v y' y (Spec.map (CommRingCat.ofHom (algebraMap k K))) ∧
      f' ≫ v = pullback.fst x (Spec.map (CommRingCat.ofHom (algebraMap k K))) ≫ f := by
  sorry

/-! ## Layer 4: component graphs and contractions of smooth surfaces -/

/-- The simple intersection graph of the irreducible components of a scheme.
Distinct components are adjacent exactly when their underlying closed sets meet;
loops, intersection multiplicities and normalization genera are omitted. -/
def componentGraph (X : Scheme.{u}) :
    SimpleGraph {C : Set X // C ∈ irreducibleComponents X} where
  Adj A B := A ≠ B ∧ (A.1 ∩ B.1).Nonempty
  symm := by
    constructor
    intro A B h
    exact ⟨h.1.symm, h.2.imp (fun _ hx => ⟨hx.2, hx.1⟩)⟩
  loopless := by
    constructor
    intro A h
    exact h.1 rfl

/-- For a proper scheme whose irreducible components all have dimension one,
numerical local-system constancy is equivalent to component-graph descent.
The graph isomorphism must carry every geometric component to the closure of its
image under the prescribed base-change projection. Empty schemes are allowed;
reducedness and perfection are not required (Schröer, Proposition 1.2, p. 6). -/
theorem constantNumericalClasses_iff_componentGraphDescent
    (k K : Type u) [Field k] [Field K] [Algebra k K] [IsAlgClosure k K]
    (X : Scheme.{u}) (x : X ⟶ Spec (CommRingCat.of k)) [IsProper x]
    (hpure : ∀ C : Set X, C ∈ irreducibleComponents X →
      topologicalKrullDim C = 1) :
    let b := Spec.map (CommRingCat.ofHom (algebraMap k K))
    HasTrivialNumericalGaloisAction k K X x ↔
      ∃ e : componentGraph (pullback x b) ≃g componentGraph X,
        ∀ C, closure ((pullback.fst x b) '' C.1) = (e C).1 := by
  sorry

/-- Schröer, Theorem 2.1(i): let `S` be a smooth proper surface over `k` with
`H⁰(S, O_S) = k` and constant numerical local system, `f : S → Z` a contraction onto a
proper `k`-scheme and `ā` a geometric point of `Z` with image `a`. If the geometric
fibre `S ×_Z Spec Ω` is one-dimensional, its component graph is isomorphic to that of
the schematic fibre over `κ(a)`, each geometric component having the same closure in
`S` as the schematic component it is sent to. -/
theorem fibreComponentGraph_descends_of_constantNumericalClasses
    (k K : Type u) [Field k] [Field K] [Algebra k K] [IsAlgClosure k K]
    (S : Scheme.{u}) (s : S ⟶ Spec (CommRingCat.of k)) [IsProper s] [Smooth s]
    (hsurf : ∀ C : Set S, C ∈ irreducibleComponents S → topologicalKrullDim C = 2)
    (hconst : IsIso (s.app ⊤))
    (hnum : HasTrivialNumericalGaloisAction k K S s)
    (Z : Scheme.{u}) (z : Z ⟶ Spec (CommRingCat.of k)) [IsProper z]
    (f : S ⟶ Z) (hf : IsContraction f) (hfz : f ≫ z = s)
    (Ω : Type u) [Field Ω] [IsAlgClosed Ω] (ā : Spec (CommRingCat.of Ω) ⟶ Z)
    (hfib : topologicalKrullDim (pullback f ā : Scheme.{u}) = 1) :
    ∃ e : componentGraph (pullback f ā) ≃g
        componentGraph (f.fiber (ā (IsLocalRing.closedPoint Ω))),
      ∀ C, closure ((pullback.fst f ā) '' C.1) =
        closure ((f.fiberι (ā (IsLocalRing.closedPoint Ω))) '' (e C).1) := by
  sorry

/-- Rationality of reducible-fibre image points: in the situation of the fibre-graph
theorem, if the one-dimensional geometric fibre is reducible, the map from `Spec κ(a)`
to `Spec k` is an isomorphism, so `κ(a) = k` and `a` is a closed point. This strengthens
the purely inseparable residue extension of Schröer, Theorem 2.1(iii). -/
theorem residueField_eq_of_reducible_geometricFibre
    (k K : Type u) [Field k] [Field K] [Algebra k K] [IsAlgClosure k K]
    (S : Scheme.{u}) (s : S ⟶ Spec (CommRingCat.of k)) [IsProper s] [Smooth s]
    (hsurf : ∀ C : Set S, C ∈ irreducibleComponents S → topologicalKrullDim C = 2)
    (hconst : IsIso (s.app ⊤))
    (hnum : HasTrivialNumericalGaloisAction k K S s)
    (Z : Scheme.{u}) (z : Z ⟶ Spec (CommRingCat.of k)) [IsProper z]
    (f : S ⟶ Z) (hf : IsContraction f) (hfz : f ≫ z = s)
    (Ω : Type u) [Field Ω] [IsAlgClosed Ω] (ā : Spec (CommRingCat.of Ω) ⟶ Z)
    (hfib : topologicalKrullDim (pullback f ā : Scheme.{u}) = 1)
    (hred : ¬ IrreducibleSpace (pullback f ā : Scheme.{u})) :
    IsIso (Z.fromSpecResidueField (ā (IsLocalRing.closedPoint Ω)) ≫ z) := by
  sorry

/-! ## Layer 5: numerical theory in families and descent along contractions -/

/-- If a proper flat scheme over a complete DVR has H²(O)=0 on its special
fibre, every invertible sheaf on that fibre is the restriction of an invertible
sheaf on the total scheme. Completeness is adic completeness for the maximal
ideal. The special fibre is the native pullback along the residue-field map.
Hacon–Witaszek, Lemma 6.3, with the same obstruction/existence argument in all
characteristics. -/
theorem lineBundle_lifts_completeDVR_of_h2_zero
    (R : Type u) [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
    [IsAdicComplete (IsLocalRing.maximalIdeal R) R]
    (X : Scheme.{u}) (x : X ⟶ Spec (CommRingCat.of R)) [IsProper x] [Flat x]
    (h2 : Subsingleton (TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology
      (TauCeti.AlgebraicGeometry.InvertibleSheaf.trivial
        (pullback x (Spec.map (CommRingCat.ofHom (IsLocalRing.residue R))))).obj 2))
    (L : TauCeti.AlgebraicGeometry.InvertibleSheaf
      (pullback x (Spec.map (CommRingCat.ofHom (IsLocalRing.residue R))))) :
    ∃ M : TauCeti.AlgebraicGeometry.InvertibleSheaf X,
      Nonempty (((TauCeti.AlgebraicGeometry.InvertibleSheaf.pullback
        (pullback.fst x (Spec.map (CommRingCat.ofHom (IsLocalRing.residue R))))).obj M).obj
        ≅ L.obj) := by
  sorry

/-- Over a discrete valuation ring `R`, a line-bundle class on a proper `R`-scheme `𝒳` is ample
exactly when its restriction to the special fibre `𝒳 ×_R Spec k` is ample. Since `Spec R` is
affine, ampleness on `𝒳` is ampleness over `R`. Neither flatness nor completeness is assumed.
Openness of fibrewise ampleness (Stacks, Lemma 0D3A) at the closed point, whose only open
neighbourhood is `Spec R`. -/
theorem isAmple_iff_isAmple_specialFibre
    (R : Type u) [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
    (X : Scheme.{u}) (x : X ⟶ Spec (CommRingCat.of R)) [IsProper x]
    (a : TauCeti.AlgebraicGeometry.LineBundleClass X) :
    a.IsAmple ↔ (TauCeti.AlgebraicGeometry.LineBundleClass.pullback
      (pullback.fst x (Spec.map (CommRingCat.ofHom (IsLocalRing.residue R)))) a).IsAmple := by
  sorry

/-! ## Layer 6: pairs, multiplier ideals of pairs and point separation -/

namespace PointSeparation

open AlgebraicGeometry CategoryTheory TauCeti.AlgebraicGeometry

/-- The canonical bundle `K_X = det Ω_{X/k}` of a scheme `X` smooth of relative dimension `n` over
a field `k` (README §6.8): the determinant of the locally free sheaf of relative differentials,
of rank `n`. It is not Tau Ceti's `TauCeti.AlgebraicGeometry.InvertibleSheaf.canonicalBundle`, a
line bundle on a curve built from the divisor of a Weil differential. -/
noncomputable def canonicalBundle (k : Type u) [Field k] (X : Scheme.{u}) [X.Over (Spec (.of k))]
    (n : ℕ) [SmoothOfRelativeDimension n (X ↘ Spec (.of k))] : InvertibleSheaf X :=
  haveI := SmoothOfRelativeDimension.smooth n (X ↘ Spec (.of k))
  (FiniteLocallyFreeSheaf.determinant X n).obj
    ⟨FiniteLocallyFreeSheaf.relativeDifferentials k X,
      (FiniteLocallyFreeSheaf.isConstantRank_iff _ n).2
        fun x ↦ FiniteLocallyFreeSheaf.rank_relativeDifferentials_apply k n x⟩

/-- **Separation of points for adjoint bundles** (Angehrn–Siu 1995, Theorem 0.3; README §6.8).
Let `X` be a smooth projective variety over `ℂ` of dimension `n`, `L` an ample line bundle on `X`
and `x_1, …, x_ℓ` distinct closed points of `X`. If `(L^d · Z) > (½n(n + 2ℓ − 1))^d` for every
closed integral subscheme `Z` of `X` of dimension `d ≥ 1` (`Z = X` included), then for every `i`
the adjoint bundle `K_X ⊗ L` has a global section that is nonzero at `x_i` and vanishes at every
`x_j` with `j ≠ i`. The number `(L^d · Z)` is the numerical intersection over `ℂ` of `d` copies of
the restriction of `L` to `Z`. As every residue field `ℂ(x_i)` is `ℂ`, this is the surjectivity of
`H⁰(X, K_X ⊗ L) → ⊕_i (K_X ⊗ L) ⊗ ℂ(x_i)`. -/
theorem angehrnSiuPointSeparation (X : Scheme.{0}) [X.Over (Spec (.of ℂ))] [IsIntegral X]
    [X.IsProjectiveOver ℂ] (n : ℕ) [SmoothOfRelativeDimension n (X ↘ Spec (.of ℂ))]
    (L : InvertibleSheaf X) (hL : (LineBundleClass.mk L).IsAmple)
    (ℓ : ℕ) (x : Fin ℓ → X) (hx : Function.Injective x) (hcl : ∀ i, IsClosed ({x i} : Set X))
    (hZ : ∀ (Z : Scheme.{0}) [Z.Over (Spec (.of ℂ))] [IsIntegral Z] (ι : Z ⟶ X)
      [IsClosedImmersion ι] [ι.IsOver (Spec (.of ℂ))] (d : ℕ), 1 ≤ d →
      topologicalKrullDim Z = d →
      ((n * (n + 2 * ℓ - 1) : ℚ) / 2) ^ d <
        numericalIntersection ℂ Z
          (fun _ : Fin d ↦ LineBundleClass.pullback ι (LineBundleClass.mk L))) :
    ∀ i, ∃ s : Γ((InvertibleSheaf.tensorProduct (canonicalBundle ℂ X n) L).obj, ⊤),
      x i ∈ (InvertibleSheaf.tensorProduct (canonicalBundle ℂ X n) L).obj.nonvanishingLocus s ∧
      ∀ j, j ≠ i →
        x j ∉ (InvertibleSheaf.tensorProduct (canonicalBundle ℂ X n) L).obj.nonvanishingLocus s := by
  sorry

end PointSeparation

end TauCetiRoadmap.AlgebraicModuliForArithmeticGeometryPartII
