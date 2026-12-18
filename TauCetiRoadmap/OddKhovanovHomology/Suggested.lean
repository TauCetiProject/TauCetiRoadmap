import Mathlib
import TauCeti.KnotTheory.Khovanov.CircleTensor

/-!
# Odd and unified Khovanov homology: target signatures

This file is not the roadmap: the roadmap is `README.md`. This file states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`.

The carriers stated here are those of Layer 1, the vertex algebra of the unified theory:

* the covering ring `CoveringRing = ℤ[π]/(π² − 1)` (README §1.1), as Mathlib's `AdjoinRoot`, with
  its generator `CoveringRing.pi`, its even, odd and mod-two specializations
  `CoveringRing.toEven`, `CoveringRing.toOdd` and `CoveringRing.toZModTwo`, and the description of
  `CoveringRing` as the subring `{(a, b) : a ≡ b mod 2}` of `ℤ × ℤ`;
* the skew exterior algebra `SkewExteriorAlgebra R p S` on a type `S` of circles over a commutative
  ring `R` with a parameter `p` (README §1.2), a quotient of Mathlib's `FreeAlgebra` by
  `RingQuot`, with its generators `SkewExteriorAlgebra.gen`; for `p² = 1` its monomial basis
  indexed by `Finset S`, its `p`-commutation law, base change, the comparison with Mathlib's
  `ExteriorAlgebra` at `p = −1` and with Tau Ceti's circle tensor
  `TauCeti.Khovanov.CircleTensor` at `p = 1`;
* the split element `SkewExteriorAlgebra.splitElement` and its behaviour under reversal of the
  arrow (README §1.3), and the arrow data `CrossingArrows` of a diagram (README §2.1).

The remaining headlines are not statable at the pins, and nothing is stated in their place.

* The unified complex of a planar oriented PD-code with arrows and a sign assignment over
  `ℤ[π]/(π² − 1)`, its specializations to the odd complex and to Tau Ceti's
  `TauCeti.OrientedPDCode.khovanovComplex`, and their common reduction mod two (README Layer 2):
  the pins have no face classification of the cube of a PD-code into the commuting,
  `π`-commuting and ladybug types, which README §2.2 constructs.
* Reidemeister invariance of the unified and odd complexes and the independence of the type
  `X`/type `Y` choice (README Layer 3), and the skein, reduced, mirror and quasi-alternating
  theorems of Layers 4 and 5: all are statements about the complex of Layer 2.
* The odd arc algebras and their quasi-associativity (README Layer 6): the pins have no
  chronological cobordisms.
* Functoriality up to `{±1, ±π}` under link cobordisms in `ℝ³ × [0, 1]` (README Layer 7): the pins
  have neither the unified complex nor the movie presentation of KhovanovHomology §7.5.
* The Ozsváth–Szabó spectral sequence from the reduced Khovanov homology of the mirror over `𝔽₂`
  to the Heegaard Floer homology of the branched double cover (README Layer 8): the pins have no
  branched double covers of links and no Heegaard Floer homology.
-/

namespace TauCetiRoadmap.OddKhovanovHomology

open Polynomial
open scoped TensorProduct

/-! ### Layer 1: the covering ring -/

/-- The **covering ring** `ℤ_π = ℤ[π]/(π² − 1)`. -/
abbrev CoveringRing : Type := AdjoinRoot (X ^ 2 - 1 : ℤ[X])

namespace CoveringRing

/-- The generator `π` of the covering ring. -/
noncomputable def pi : CoveringRing := AdjoinRoot.root _

theorem pi_sq : pi ^ 2 = 1 := by
  sorry

/-- The **even specialization** `π ↦ 1`. -/
noncomputable def toEven : CoveringRing →+* ℤ :=
  AdjoinRoot.lift (RingHom.id ℤ) 1 (by simp)

/-- The **odd specialization** `π ↦ −1`. -/
noncomputable def toOdd : CoveringRing →+* ℤ :=
  AdjoinRoot.lift (RingHom.id ℤ) (-1) (by simp)

/-- The **mod-two specialization** `π ↦ 1` in `𝔽₂`. -/
noncomputable def toZModTwo : CoveringRing →+* ZMod 2 :=
  AdjoinRoot.lift (Int.castRingHom (ZMod 2)) 1 (by simp)

/-- The even and odd specializations agree after reduction mod two (README §1.1). -/
theorem castHom_comp_toEven :
    (Int.castRingHom (ZMod 2)).comp toEven = toZModTwo := by
  sorry

theorem castHom_comp_toOdd :
    (Int.castRingHom (ZMod 2)).comp toOdd = toZModTwo := by
  sorry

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

/-! ### Layer 1: the skew exterior algebra -/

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

theorem gen_mul_self (i : S) : gen R p S i * gen R p S i = 0 := by
  sorry

theorem gen_mul_gen_of_ne {i j : S} (h : i ≠ j) :
    gen R p S i * gen R p S j = p • (gen R p S j * gen R p S i) := by
  sorry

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

/-- The **split element** of an arrow from the circle `a` to the circle `b`: left multiplication
by it is the split map (README §1.3). -/
noncomputable def splitElement (a b : S) : SkewExteriorAlgebra R p S :=
  gen R p S a + p • gen R p S b

/-- The split element identifies its two circles (Migdail–Wehrli, §3.3). -/
theorem splitElement_mul_gen {a b : S} (h : a ≠ b) :
    splitElement R p S a b * gen R p S a = splitElement R p S a b * gen R p S b := by
  sorry

/-- Reversing the arrow multiplies the split element by `p` (README §1.3). -/
theorem splitElement_swap (hp : p ^ 2 = 1) (a b : S) :
    splitElement R p S b a = p • splitElement R p S a b := by
  sorry

end SkewExteriorAlgebra

/-- **Arrows** at the crossings of a diagram with `n` crossings: `true` at `c` means the arrow
has its tail on the arc of the `1`-resolution through slot `0` of `c`, `false` that its head is
there (README §2.1). -/
abbrev CrossingArrows (n : ℕ) : Type := Fin n → Bool

end TauCetiRoadmap.OddKhovanovHomology
