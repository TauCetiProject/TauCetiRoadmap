import Mathlib
import TauCeti.QuantumGroups.QuantumInteger.Chebyshev
import TauCeti.Combinatorics.PlanarMatching.Basic
import TauCeti.Algebra.TemperleyLieb.Trace
import TauCeti.Algebra.TemperleyLieb.MarkovTrace
import TauCeti.Algebra.TemperleyLieb.JonesWenzl
import TauCeti.Algebra.Cellular.Basic
import TauCeti.Algebra.AlgebraicGroup.SpecialLinear.BinaryForm.Basic
import TauCeti.Algebra.Coalgebra.Subcomodule.Induced
import TauCeti.Algebra.Coalgebra.Comodule.Finite.Abelian
import TauCeti.Algebra.Coalgebra.Comodule.Finite.Monoidal

/-!
# Temperley–Lieb diagrams, categories and algebras: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, each with `sorry`, the
roadmap's headline theorems that are statable against the pinned Mathlib and Tau Ceti and that
the pins do not prove. The algebraic headlines are stated on Tau Ceti's presented algebra
`TauCeti.TemperleyLieb R δ n` on `n` strands, which Layer 4 of the README identifies with the
diagram algebra; through that identification they are the README's statements about the diagram
algebra. Every carrier used here is Tau Ceti's or Mathlib's: the quantum integer `TauCeti.qInt`,
the planar matchings `TauCeti.PlanarMatching`, the Markov-trace predicate
`TauCeti.TemperleyLieb.IsMarkovTrace` and the cellular bases `TauCeti.CellularBasis`.

Headline theorems of the README that the Tau Ceti pin already proves, and which are therefore not
restated here: the root-of-unity dictionary `TauCeti.exists_qInt_eq_zero_iff` (Layer 0), the
Catalan count `TauCeti.PlanarMatching.card_planarMatching` (Layer 1), the uniqueness of the Markov
trace `TauCeti.TemperleyLieb.IsMarkovTrace.unique` (Layer 4), existence and uniqueness of the
Jones–Wenzl projection `TauCeti.TemperleyLieb.existsUnique_jonesWenzl` and its quantum dimension
`TauCeti.TemperleyLieb.IsMarkovTrace.apply_jonesWenzl` (Layer 6).

Headline theorems of the README that are not statable at the pins, with the missing carrier:

* the universal properties of the free self-duality and of the diagram category (Layer 2): the
  pins have no monoidal category presented by generators and relations and no Temperley–Lieb
  diagram category with gluing composition (Tau Ceti's `TauCeti.TLDiagram` has no composition);
* the `R`-linear universal property, the pivotal, spherical, braided and ribbon structures and the
  evaluation representation (Layer 3): no linear Temperley–Lieb category;
* the classification of the simple modules of a cellular algebra over a field (Layer 5): the pins
  have the cell representations only as the matrix representations
  `TauCeti.CellularBasis.cellRep`, with no cell module or its radical quotient as a module;
* the Gram determinant formula and the nondegeneracy of the closure pairings
  `Hom(n, m) × Hom(m, n) → R` (Layer 5): no cellular basis of the Temperley–Lieb algebras, no cell
  forms of them, and no hom-modules of a linear Temperley–Lieb category;
* the coefficient formula for the Jones–Wenzl projections and their partial trace (Layer 6): no
  diagram basis of the algebra and no conditional expectation;
* Goodman–Wenzl, the uniqueness of the proper nonzero tensor ideal at a root of unity (Layer 6):
  no linear Temperley–Lieb category whose tensor ideals `TauCeti.MonoidalIdeal` it would classify;
* the generic classification of the Karoubi envelope, Clebsch–Gordan, and the root-of-unity
  fusion quotients (Layer 7): no linear Temperley–Lieb category, hence no envelope of it, and no
  rigid structure on Tau Ceti's quotient `TauCeti.MonoidalQuotient`;
* the monoidal equivalences of the Karoubi envelope at `δ = −2` with tilting `SL₂`-modules (and,
  in characteristic zero, with `Rep(SL₂)`), at `δ = +2` with the twisted `Rep(SL₂)`, and, at every
  `q`, of the determinant-graded category with tilting `U_q(GL₂)`-modules and of the even part with
  tilting `U_q(PGL₂)`-modules, with their `q = 1` forms for the algebraic groups `GL₂` and `PGL₂`
  (Layer 8): no linear Temperley–Lieb category, no `Linear` instance on Tau Ceti's comodule
  categories `TauCeti.FGComoduleCat`, no monoidal extension of functors along `Mat_` and
  `Karoubi`, and no divided-power quantum group of a root datum for the comparisons of
  QuantumGroupsAtRootsOfUnity 10.2–10.3 from which they are derived.

The Layer 8 statements below are stated on Tau Ceti's spin model
`TauCeti.TemperleyLieb.spinRep` at `q = 1`, which is the evaluation representation at `δ = −2` on
`(K²)^⊗n`: with `false` the first basis vector, its cap is `−ω` and its cup `e₀ ⊗ e₁ − e₁ ⊗ e₀`,
for `ω(x, y) = x₀ y₁ − x₁ y₀` the determinant form, so each generator acts as the README's
`η ∘ ω`. The last two, the Clebsch–Gordan rule and the classification of the simple objects of
`Rep(SL₂)` (README §8.8), are stated in Tau Ceti's `TauCeti.FGComoduleCat` on the binary forms
`TauCeti.SpecialLinear.binaryForms`, through `TauCeti.FGComoduleCat.of`; they need no linear
Temperley–Lieb category.

Conventions (see `README.md`): the loop parameter is `δ = q + q⁻¹`, a closed circle evaluates to
`δ`; the Markov trace is unnormalized, `tr 1 = δ ^ n` on `n` strands. Tau Ceti's spin-model trace
`TauCeti.TemperleyLieb.markovTrace` is stated for `δ = -(q + q⁻¹)`, the case `q ↦ -q` of this
convention.
-/

universe u

open CategoryTheory MonoidalCategory Limits

namespace TauCetiRoadmap.TemperleyLieb

/-! ## Layer 4: the algebras, the tower, and the Markov trace -/

/-- **The presentation theorem, as a basis.** Over every commutative ring `R` and for every `δ`,
Tau Ceti's presented algebra on `n` strands is a free `R`-module with a basis indexed by the planar
matchings of `2n` points, the diagrams `n → n`. Bijectivity of the comparison with the diagram
algebra (Jones normal form plus the diagram basis) gives it; in particular the rank is
`catalan n` (`TauCeti.PlanarMatching.card_planarMatching`). -/
theorem exists_basis_planarMatching (R : Type*) [CommRing R] (δ : R) (n : ℕ) :
    Nonempty (Module.Basis (TauCeti.PlanarMatching (2 * n)) R (TauCeti.TemperleyLieb R δ n)) :=
  sorry

/-- **Existence and uniqueness of the Markov trace**, at every loop parameter over every
commutative ring: exactly one family of linear forms on the Temperley–Lieb tower satisfies Tau
Ceti's `TauCeti.TemperleyLieb.IsMarkovTrace` (`tr 1 = δ ^ n`, traciality, multiplication by `δ`
along `strandIncl`, and the Markov property for the last generator). Uniqueness is Tau Ceti's
`TauCeti.TemperleyLieb.IsMarkovTrace.unique`; existence is the diagrammatic trace (close to the
right and evaluate circles), transported along the comparison with the diagram algebra. For
`δ = -(q + q⁻¹)` the trace is Tau Ceti's `TauCeti.TemperleyLieb.markovTrace`. -/
theorem existsUnique_isMarkovTrace (R : Type*) [CommRing R] (δ : R) :
    ∃! tr : ∀ n : ℕ, TauCeti.TemperleyLieb R δ n →ₗ[R] R,
      TauCeti.TemperleyLieb.IsMarkovTrace R δ tr :=
  sorry

/-! ## Layer 5: cellular algebras, Gram determinants, semisimplicity -/

/-- **The Graham–Lehrer semisimplicity criterion.** A cellular algebra over a field, with a finite
poset of cells, is semisimple iff the bilinear form of every cell is nondegenerate, that is, iff
the Gram matrix `TauCeti.CellularBasis.gramMatrix` of every cell has nonzero determinant
(Graham–Lehrer, *Cellular algebras*, §3). The field is needed: `ℤ` is cellular with
one cell, one basis vector and Gram matrix `1`, and is not a semisimple ring. -/
theorem isSemisimpleRing_iff_forall_det_gramMatrix_ne_zero {K A Λ : Type*} [Field K] [Ring A]
    [Algebra K A] [PartialOrder Λ] [Finite Λ] {M : Λ → Type*} [∀ μ, Fintype (M μ)]
    [∀ μ, DecidableEq (M μ)] (c : TauCeti.CellularBasis K A M) :
    IsSemisimpleRing A ↔ ∀ μ, (c.gramMatrix μ).det ≠ 0 :=
  sorry

/-- **Generic semisimplicity**, over any field: if `[1], …, [n]` are nonzero then the
Temperley–Lieb algebra on `n` strands is semisimple. This is not an iff: on three strands at
`δ = 0` the algebra is semisimple although `[2] = 0`. -/
theorem isSemisimpleRing_of_qInt_ne_zero (K : Type*) [Field K] (δ : K) (n : ℕ)
    (h : ∀ k ∈ Finset.Icc 1 n, TauCeti.qInt K δ k ≠ 0) :
    IsSemisimpleRing (TauCeti.TemperleyLieb K δ n) :=
  sorry

/-- **The semisimplicity classification** over a field of characteristic zero: the algebra on `n`
strands is semisimple iff `[1], …, [n]` are nonzero (the quantum order of `δ` exceeds `n`), or
`δ = 0` and `n` is odd (over `ℂ`: Ridout–Saint-Aubin, arXiv:1204.4505, Theorem 4.7 for the Gram
determinants and the remarks after Corollary 4.8 for `δ = 0`, with the Graham–Lehrer criterion
that a cellular algebra over a field is semisimple iff every cell form is nondegenerate). The
characteristic hypothesis is needed: on five strands at `δ = 0` a Gram determinant is `-2`, so the
algebra is semisimple in characteristic zero and not in characteristic two. -/
theorem isSemisimpleRing_iff_of_charZero (K : Type*) [Field K] [CharZero K] (δ : K) (n : ℕ) :
    IsSemisimpleRing (TauCeti.TemperleyLieb K δ n) ↔
      (∀ k ∈ Finset.Icc 1 n, TauCeti.qInt K δ k ≠ 0) ∨ (δ = 0 ∧ Odd n) :=
  sorry

/-! ## Layer 8: the classical case `δ = ±2` and representations of `SL₂` -/

/-- **Faithfulness at `δ = −2`.** Over every field, the spin model at `q = 1`, the representation
of the algebra on `n` strands at `δ = −2` on `(K²)^⊗n`, is injective. README §8.5: a corollary of
QuantumGroupsAtRootsOfUnity 10.2 at `q = 1`, which identifies the algebra with
`End_SL₂((K²)^⊗n)` in every characteristic. -/
theorem injective_spinRep_one (K : Type*) [Field K] {δ : K}
    (hδ : δ = -(((1 : Kˣ) : K) + (((1 : Kˣ)⁻¹ : Kˣ) : K))) (n : ℕ) :
    Function.Injective (TauCeti.TemperleyLieb.spinRep (n := n) (1 : Kˣ) hδ) :=
  sorry

/-- **The Rumer–Teller–Weyl theorem, on endomorphisms.** Over every infinite field, the image of
the algebra on `n` strands at `δ = −2` in `End((K²)^⊗n)` is exactly the commutant of the diagonal
action of `SL₂(K)`, the matrix of `g` on `(K²)^⊗n` having entries `∏ₗ g (s l) (t l)` at the spin
configurations `s`, `t`. With `injective_spinRep_one`, the planar matchings on `2n` points are a
basis of the `SL₂`-equivariant endomorphisms. README §8.5, a corollary of
QuantumGroupsAtRootsOfUnity 10.2 at `q = 1`; infiniteness is needed for the points of `SL₂` to
detect comodule maps. -/
theorem range_spinRep_one_eq_centralizer (K : Type*) [Field K] [Infinite K] {δ : K}
    (hδ : δ = -(((1 : Kˣ) : K) + (((1 : Kˣ)⁻¹ : Kˣ) : K))) (n : ℕ) :
    (TauCeti.TemperleyLieb.spinRep (n := n) (1 : Kˣ) hδ).range =
      Subalgebra.centralizer K
        (Set.range fun g : Matrix.SpecialLinearGroup Bool K ↦
          Matrix.of fun s t : Fin n → Bool ↦ ∏ l, (g : Matrix Bool Bool K) (s l) (t l)) :=
  sorry

/-- **The Jones–Wenzl projection is the symmetrizer.** Over a field of characteristic zero, at
`δ = −2` the spin model sends the Jones–Wenzl projection on `n` strands to
`(n!)⁻¹ ∑_σ σ`, the projection of `(K²)^⊗n` onto its symmetric tensors `Sym^n K²`. Each generator
acts as `s_i − 1`, with `s_i` the transposition of the factors `i`, `i + 1`. -/
theorem spinRep_one_jonesWenzl (K : Type*) [Field K] [CharZero K] {δ : K}
    (hδ : δ = -(((1 : Kˣ) : K) + (((1 : Kˣ)⁻¹ : Kˣ) : K))) (n : ℕ) :
    TauCeti.TemperleyLieb.spinRep (n := n) (1 : Kˣ) hδ (TauCeti.TemperleyLieb.jonesWenzl δ n) =
      (n.factorial : K)⁻¹ • ∑ σ : Equiv.Perm (Fin n),
        Matrix.of fun s t : Fin n → Bool ↦ if s = t ∘ σ then (1 : K) else 0 :=
  sorry

/-- The binary forms of degree `d`, as an object of Tau Ceti's category `Rep(SL₂)` of
finite-dimensional comodules over `O(SL₂)`: the subcomodule
`TauCeti.SpecialLinear.binaryForms K d` of the polynomial functions on `K²`, with its inherited
coaction. -/
noncomputable abbrev binaryFormsRep (K : Type u) [Field K] (d : ℕ) :
    TauCeti.FGComoduleCat.{u, u, u} K (TauCeti.SpecialLinear.coordinateHopfAlgebra K 2) :=
  letI := TauCeti.SpecialLinear.polynomialComodule K 2
  TauCeti.FGComoduleCat.of (TauCeti.SpecialLinear.binaryForms K d)

/-- **Clebsch–Gordan for `SL₂`.** Over a field of characteristic zero,
`Sym^a V ⊗ Sym^b V ≅ ⊞ Sym^c V` over `c = a + b, a + b − 2, …, |a − b|` in `Rep(SL₂)`, with the
binary forms of degree `c` as `Sym^c V`. README §8.8, transported from §7.4 along §8.7. -/
theorem nonempty_tensor_iso_biproduct_binaryFormsRep (K : Type u) [Field K] [CharZero K]
    (a b : ℕ) :
    Nonempty (binaryFormsRep K a ⊗ binaryFormsRep K b ≅
      ⨁ fun c : Fin (min a b + 1) ↦ binaryFormsRep K (a + b - 2 * (c : ℕ))) :=
  sorry

/-- **The simple objects of `Rep(SL₂)`.** Over a field of characteristic zero, every simple
finite-dimensional `SL₂`-comodule is isomorphic to the binary forms of exactly one degree.
README §8.8. -/
theorem existsUnique_nonempty_iso_binaryFormsRep (K : Type u) [Field K] [CharZero K]
    (X : TauCeti.FGComoduleCat.{u, u, u} K (TauCeti.SpecialLinear.coordinateHopfAlgebra K 2))
    [Simple X] :
    ∃! d : ℕ, Nonempty (X ≅ binaryFormsRep K d) :=
  sorry

end TauCetiRoadmap.TemperleyLieb
