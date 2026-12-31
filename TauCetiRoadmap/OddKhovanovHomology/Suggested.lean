import Mathlib
import TauCeti.KnotTheory.Khovanov.CircleTensor
import TauCeti.KnotTheory.Khovanov.Reduced
import TauCeti.KnotTheory.PDCode.Jones.Basic
import TauCeti.KnotTheory.PDCode.VertexResolution
import TauCeti.KnotTheory.PDCode.Oriented.Reidemeister.Equivalence

/-!
# Odd and unified Khovanov homology: target signatures

This file is not the roadmap: the roadmap is `README.md`. This file states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`.

The statements made here are these.

* Layer 1, the vertex algebra of the unified theory: the covering ring
  `CoveringRing = ℤ[π]/(π² − 1)` (README §1.1), as Mathlib's `AdjoinRoot`, with its even and odd
  specializations `CoveringRing.toEven` and `CoveringRing.toOdd` and its description as the
  subring `{(a, b) : a ≡ b mod 2}` of `ℤ × ℤ`; the skew exterior algebra
  `SkewExteriorAlgebra R p S` on a type `S` of circles over a commutative ring `R` with a parameter
  `p` (README §1.2), a quotient of Mathlib's `FreeAlgebra` by `RingQuot`, with its generators
  `SkewExteriorAlgebra.gen`, and for `p² = 1` its monomial basis indexed by `Finset S`, its
  `p`-commutation law, base change, and the comparisons with Mathlib's `ExteriorAlgebra` at
  `p = −1` and with Tau Ceti's circle tensor `TauCeti.Khovanov.CircleTensor` at `p = 1`.
* Layer 5, the even half of the quasi-alternating theorem (README §5.3): with the determinant
  `determinant` and the class `IsQuasiAlternating`, Manolescu–Ozsváth's theorem that the marked
  reduced Khovanov homology `TauCeti.OrientedPDCode.reducedKhovanovComplex` of a quasi-alternating
  diagram is free of total rank the determinant, in one class of `j − 2i` modulo `4`.

The remaining headlines are not statable at the pins, and nothing is stated in their place.

* The unified complex of a planar oriented PD-code with arrows and a sign assignment over
  `ℤ[π]/(π² − 1)`, its specializations to the odd complex and to Tau Ceti's
  `TauCeti.OrientedPDCode.khovanovComplex`, and their common reduction mod two (README Layer 2):
  the pins have no face classification of the cube of a PD-code into the commuting,
  `π`-commuting and ladybug types, which README §2.2 constructs.
* Reidemeister invariance of the unified and odd complexes and the independence of the type
  `X`/type `Y` choice (README Layer 3), and the skein, reduced, mirror and quasi-alternating
  theorems for odd Khovanov homology in Layers 4 and 5: all are statements about the odd complex,
  which is built from the unified complex of Layer 2.
* The odd arc algebras and their quasi-associativity (README Layer 6): the pins have no circles of
  the closed diagrams `W(b)a` as a type, with the circle through each boundary point, and no
  contraction choices on them; Tau Ceti's `TauCeti.TLDiagram` records only the number of closed
  circles.
* Functoriality up to `{±1, ±π}` under link cobordisms in `ℝ³ × [0, 1]` (README Layer 7): the pins
  have neither the unified complex nor the movie presentation of KhovanovHomology §7.5.
* The Ozsváth–Szabó spectral sequence from the reduced Khovanov homology of the mirror over `𝔽₂`
  to the Heegaard Floer homology of the branched double cover (README Layer 8): the pins have no
  branched double covers of links and no Heegaard Floer homology.
-/

namespace TauCetiRoadmap.OddKhovanovHomology

open Polynomial
open scoped TensorProduct

/-! ## Layer 1: the covering ring and the skew exterior algebra -/

/-- The **covering ring** `ℤ_π = ℤ[π]/(π² − 1)`. -/
abbrev CoveringRing : Type := AdjoinRoot (X ^ 2 - 1 : ℤ[X])

namespace CoveringRing

/-- The **even specialization** `π ↦ 1`. -/
noncomputable def toEven : CoveringRing →+* ℤ :=
  AdjoinRoot.lift (RingHom.id ℤ) 1 (by simp)

/-- The **odd specialization** `π ↦ −1`. -/
noncomputable def toOdd : CoveringRing →+* ℤ :=
  AdjoinRoot.lift (RingHom.id ℤ) (-1) (by simp)

/-- The covering ring embeds into `ℤ × ℤ` by the two specializations (Putyra–Shumakovitch,
Lemma 2.1). -/
theorem injective_toEven_prod_toOdd :
    Function.Injective fun x : CoveringRing ↦ (toEven x, toOdd x) := by
  sorry

/-- The image of the covering ring in `ℤ × ℤ` is the pairs congruent mod two (Putyra–Shumakovitch,
Lemma 2.1). -/
theorem exists_toEven_toOdd_iff (a b : ℤ) :
    (∃ x : CoveringRing, toEven x = a ∧ toOdd x = b) ↔ a ≡ b [ZMOD 2] := by
  sorry

end CoveringRing

variable (R : Type*) [CommRing R] (p : R) (S : Type*)

/-- The relations of the skew exterior algebra: every generator squares to zero, and two distinct
generators `p`-commute. -/
inductive SkewRel : FreeAlgebra R S → FreeAlgebra R S → Prop
  | sq (i : S) : SkewRel (FreeAlgebra.ι R i * FreeAlgebra.ι R i) 0
  | comm (i j : S) (h : i ≠ j) :
      SkewRel (FreeAlgebra.ι R i * FreeAlgebra.ι R j) (p • (FreeAlgebra.ι R j * FreeAlgebra.ι R i))

/-- The **skew exterior algebra** on the circles `S`: the free `R`-algebra on `S` modulo
`s * s = 0` and `s * t = p • (t * s)` for `s ≠ t` (Migdail–Wehrli, §3.3, with `p = π`). -/
abbrev SkewExteriorAlgebra : Type _ := RingQuot (SkewRel R p S)

namespace SkewExteriorAlgebra

/-- The generator of the skew exterior algebra at the circle `i`. -/
noncomputable def gen (i : S) : SkewExteriorAlgebra R p S :=
  RingQuot.mkAlgHom R (SkewRel R p S) (FreeAlgebra.ι R i)

/-- Monomials `p`-commute with the sign `p ^ (length · length)` (README §1.2). -/
theorem prod_mul_prod (hp : p ^ 2 = 1) (l m : List S) :
    (l.map (gen R p S)).prod * (m.map (gen R p S)).prod =
      p ^ (l.length * m.length) • ((m.map (gen R p S)).prod * (l.map (gen R p S)).prod) := by
  sorry

/-- For `p² = 1` the ordered monomials form a basis indexed by the finite sets of circles
(README §1.2). -/
theorem exists_basis [LinearOrder S] (hp : p ^ 2 = 1) :
    ∃ b : Module.Basis (Finset S) R (SkewExteriorAlgebra R p S),
      ∀ s, b s = ((s.sort).map (gen R p S)).prod := by
  sorry

/-- Base change of the skew exterior algebra along a ring map (README §1.2). -/
theorem nonempty_baseChange (R' : Type*) [CommRing R'] [Algebra R R'] :
    Nonempty (R' ⊗[R] SkewExteriorAlgebra R p S ≃ₐ[R']
      SkewExteriorAlgebra R' (algebraMap R R' p) S) := by
  sorry

/-- At `p = −1` the skew exterior algebra is the exterior algebra of the free module on the
circles (README §1.4). -/
theorem exists_algEquiv_exteriorAlgebra :
    ∃ e : SkewExteriorAlgebra R (-1) S ≃ₐ[R] ExteriorAlgebra R (S →₀ R),
      ∀ i, e (gen R (-1) S i) = ExteriorAlgebra.ι R (Finsupp.single i 1) := by
  sorry

/-- For finite `S`, at `p = 1` the skew exterior algebra is Tau Ceti's circle tensor, the generator
at `i` going to `X` on the circle `i` (README §1.4). -/
theorem exists_algEquiv_circleTensor [Finite S] [DecidableEq S] :
    ∃ e : SkewExteriorAlgebra R 1 S ≃ₐ[R] TauCeti.Khovanov.CircleTensor R S,
      ∀ i, e (gen R 1 S i) =
        PiTensorProduct.tprod R fun j ↦ if j = i then DualNumber.eps else 1 := by
  sorry

end SkewExteriorAlgebra

/-! ## Layer 5: computations and quasi-alternating links -/

/-- The **determinant** `det(D)` of an oriented PD-code: the absolute value of its Jones polynomial,
a Laurent polynomial in `T = t^(1/2)`, at `T = i`, that is `|V_D(−1)|` (README §5.2). -/
noncomputable def determinant {n : ℕ} (D : TauCeti.OrientedPDCode n) : ℝ :=
  ‖LaurentPolynomial.eval₂ (Int.castRingHom ℂ) (Units.mk0 Complex.I Complex.I_ne_zero)
    D.jonesPolynomial‖

/-- **Quasi-alternating diagrams** (Ozsváth–Szabó, *On the Heegaard Floer homology of branched
double-covers*, Definition 3.1): the least class of planar oriented PD-codes, closed under
Reidemeister equivalence, that contains the crossing-free unknot and contains `D` whenever `D` has a
crossing whose two vertex resolutions, oriented arbitrarily, are in the class with nonzero
determinants adding up to the determinant of `D` (README §5.3). -/
inductive IsQuasiAlternating : (Σ n, TauCeti.OrientedPDCode n) → Prop
  | unknot (b : Bool) : IsQuasiAlternating ⟨0, TauCeti.OrientedPDCode.unknot b⟩
  | equiv {n m : ℕ} {D : TauCeti.OrientedPDCode n} {D' : TauCeti.OrientedPDCode m}
      (h : D.ReidemeisterEquiv D') (hD' : D'.toPDCode.IsPlanar) :
      IsQuasiAlternating ⟨n, D⟩ → IsQuasiAlternating ⟨m, D'⟩
  | resolve {n : ℕ} (D : TauCeti.OrientedPDCode (n + 1)) (hD : D.toPDCode.IsPlanar)
      (c : Fin (n + 1)) (D₀ D₁ : TauCeti.OrientedPDCode n)
      (h₀ : D₀.toPDCode = D.toPDCode.resolveCrossing c true)
      (h₁ : D₁.toPDCode = D.toPDCode.resolveCrossing c false)
      (q₀ : IsQuasiAlternating ⟨n, D₀⟩) (q₁ : IsQuasiAlternating ⟨n, D₁⟩)
      (d₀ : determinant D₀ ≠ 0) (d₁ : determinant D₁ ≠ 0)
      (hdet : determinant D = determinant D₀ + determinant D₁) :
      IsQuasiAlternating ⟨n + 1, D⟩

/-- **Manolescu–Ozsváth**: for a planar quasi-alternating diagram and every mark, reduced
Khovanov homology over `ℤ` is free in every bidegree, of total rank the determinant, and all its
nonzero bidegrees `(i, j)` have the same `j − 2i` modulo `4` (README §5.3; Manolescu–Ozsváth,
Theorem 1). -/
theorem free_reducedKhovanovHomology_of_isQuasiAlternating {n : ℕ}
    (D : TauCeti.OrientedPDCode n) (hD : D.toPDCode.IsPlanar) (x : D.toPDCode.Mark)
    (hQA : IsQuasiAlternating ⟨n, D⟩) :
    (∀ i j : ℤ, Module.Free ℤ ((D.reducedKhovanovComplex x hD ℤ j).homology i)) ∧
      ∑ᶠ (i : ℤ) (j : ℤ),
          (Module.finrank ℤ ((D.reducedKhovanovComplex x hD ℤ j).homology i) : ℝ) =
        determinant D ∧
      ∃ r : ZMod 4, ∀ i j : ℤ, Nontrivial ((D.reducedKhovanovComplex x hD ℤ j).homology i) →
        ((j - 2 * i : ℤ) : ZMod 4) = r := by
  sorry

end TauCetiRoadmap.OddKhovanovHomology
