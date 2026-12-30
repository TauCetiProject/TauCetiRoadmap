import Mathlib
import TauCeti.Combinatorics.Matroid.TuttePolynomial
import TauCeti.Combinatorics.SimpleGraph.Coloring.ChromaticPolynomial.Basic
import TauCeti.RepresentationTheory.Quiver.Acyclic.Basic
import TauCeti.RepresentationTheory.Quiver.Zigzag.Orientation

/-!
# The Tutte polynomial and hyperplane arrangements: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
few definitions they need; every definition has a real body. Every headline theorem of the README
is statable at the pins and is stated here. The README's remaining targets, API lists and Checks
are not restated. The suggested forms are not an exhaustive checklist. The definition and
recursions of the Tutte polynomial (1.1, 1.2), the number of components (4.1) and the chromatic
polynomial with its count of colourings (4.2) are Tau Ceti's `Matroid.tuttePolynomial`,
`SimpleGraph.numComponents` and `SimpleGraph.chromaticPolynomial`, and are used here rather than
restated.

Matroids are Mathlib's `Matroid α` with a finite ground set (`[M.Finite]`); the rank of a set `A`
is the natural number `(M.eRk A).toNat`, deletion and contraction of an element `e` are
`M ＼ {e}` and `M ／ {e}`, and loops, coloops and circuits are Mathlib's. The Tutte polynomial is
an element of `MvPolynomial (Fin 2) ℤ`, with `X 0` the variable `x` and `X 1` the variable `y`.
Graphs are Mathlib's `SimpleGraph V`, on a finite vertex type except in the existence of the cycle
matroid; the number of connected components of the spanning subgraph with edge set `A` is
`SimpleGraph.numComponents A`. Orientations of a graph are Tau
Ceti's `TauCeti.DoubledQuiver.Orientation`, acyclic when their quiver is `TauCeti.Quiver.IsAcyclic`.
A hyperplane arrangement over a field `K` is a finite family of affine hyperplanes
`{x | a i ⬝ᵥ x = c i}` in `d → K` with nonzero normals `a i`; repeated hyperplanes are allowed.
Regions and Zaslavsky's theorem are stated for `K = ℝ`; an arrangement over `ℤ` is an
`Arrangement ℤ ι d`, with base change `Arrangement.map`.
-/

noncomputable section

open Finset MvPolynomial
open scoped Matroid

namespace TauCetiRoadmap.TuttePolynomialAndArrangements

/-! ## Layer 1: the Tutte polynomial of a finite matroid -/

section Tutte

variable {α : Type*}

/-- 1.3 Duality: `T_(M✶)(x, y) = T_M(y, x)`. -/
theorem tuttePolynomial_dual (M : Matroid α) [M.Finite] :
    M✶.tuttePolynomial = rename (Equiv.swap (0 : Fin 2) 1) M.tuttePolynomial := by
  sorry

/-- 1.4 Universality of the Tutte polynomial (Brylawski's recipe theorem), in a form without
division. Let `f` assign to every matroid on a finite type `α` a value in a commutative ring, with
`f M = 1` when the ground set is empty, `f M = y₀ · f (M ＼ e)` for a loop `e`,
`f M = x₀ · f (M ／ e)` for a coloop `e`, and `f M = a · f (M ＼ e) + b · f (M ／ e)` for an
element `e` that is neither. Then
`f M = ∑_{A ⊆ E} a^((|E| - |A|) - (r(E) - r(A))) b^(r(A)) (x₀ - b)^(r(E) - r(A))
(y₀ - a)^(|A| - r(A))`,
which is `a^(|E| - r(E)) b^(r(E)) T_M(x₀ / b, y₀ / a)` when `a` and `b` are units. -/
theorem eq_sum_of_tutteGrothendieck [Finite α] {R : Type*} [CommRing R]
    (f : Matroid α → R) (a b x₀ y₀ : R)
    (h_empty : ∀ M : Matroid α, M.E = ∅ → f M = 1)
    (h_loop : ∀ (M : Matroid α) (e : α), M.IsLoop e → f M = y₀ * f (M ＼ {e}))
    (h_coloop : ∀ (M : Matroid α) (e : α), M.IsColoop e → f M = x₀ * f (M ／ {e}))
    (h_dc : ∀ (M : Matroid α) (e : α), e ∈ M.E → ¬M.IsLoop e → ¬M.IsColoop e →
      f M = a * f (M ＼ {e}) + b * f (M ／ {e}))
    (M : Matroid α) :
    f M = ∑ A ∈ M.ground_finite.toFinset.powerset,
      a ^ ((M.ground_finite.toFinset.card - #A) - ((M.eRk M.E).toNat - (M.eRk A).toNat)) *
        b ^ (M.eRk A).toNat * (x₀ - b) ^ ((M.eRk M.E).toNat - (M.eRk A).toNat) *
          (y₀ - a) ^ (#A - (M.eRk A).toNat) := by
  sorry

/-- 1.5 `T_M(1, 1)` is the number of bases of `M`. -/
theorem eval_tuttePolynomial_one_one (M : Matroid α) [M.Finite] :
    eval ![1, 1] M.tuttePolynomial = ({B | M.IsBase B}.ncard : ℤ) := by
  sorry

/-- 1.5 `T_M(2, 1)` is the number of independent sets of `M`. -/
theorem eval_tuttePolynomial_two_one (M : Matroid α) [M.Finite] :
    eval ![2, 1] M.tuttePolynomial = ({I | M.Indep I}.ncard : ℤ) := by
  sorry

end Tutte

/-! ## Layer 2: the characteristic polynomial and broken circuits -/

section Characteristic

variable {α : Type*}

/-- 2.1 The characteristic polynomial of a finite matroid in Whitney's form,
`χ_M(q) = ∑_{A ⊆ E} (-1)^|A| q^(r(E) - r(A))`. -/
def characteristicPolynomial (M : Matroid α) [M.Finite] : Polynomial ℤ :=
  ∑ A ∈ M.ground_finite.toFinset.powerset,
    (-1) ^ #A * Polynomial.X ^ ((M.eRk M.E).toNat - (M.eRk A).toNat)

/-- 2.2 For a linear order on `α`, a broken circuit of `M` is a circuit with its largest element
removed. -/
def IsBrokenCircuit [LinearOrder α] (M : Matroid α) (S : Finset α) : Prop :=
  ∃ C : Finset α, M.IsCircuit C ∧ ∃ h : C.Nonempty, S = C.erase (C.max' h)

open Classical in
/-- 2.2 Whitney's broken circuit theorem for matroids: `χ_M(q) = ∑_S (-1)^|S| q^(r(E) - |S|)`, the
sum over the subsets `S` of the ground set that contain no broken circuit. So
`(-1)^i` times the coefficient of `q^(r(E) - i)` is the number of such sets with `i` elements. -/
theorem characteristicPolynomial_eq_sum_noBrokenCircuit [LinearOrder α] (M : Matroid α)
    [M.Finite] :
    characteristicPolynomial M =
      ∑ S ∈ M.ground_finite.toFinset.powerset with ∀ T ⊆ S, ¬IsBrokenCircuit M T,
        (-1) ^ #S * Polynomial.X ^ ((M.eRk M.E).toNat - #S) := by
  sorry

end Characteristic

/-! ## Layer 3: hyperplane arrangements -/

section Arrangements

/-- 3.1 A hyperplane arrangement in `d → K`: hyperplanes `{x | normal i ⬝ᵥ x = offset i}` indexed
by `ι`, with nonzero normals. The coefficients need only a zero; the geometry below is over a
field, and an arrangement over `ℤ` is an `Arrangement ℤ ι d`. -/
structure Arrangement (K ι d : Type*) [Zero K] where
  /-- The normal vector of the `i`-th hyperplane. -/
  normal : ι → d → K
  /-- The right-hand side of the equation of the `i`-th hyperplane. -/
  offset : ι → K
  /-- Every normal vector is nonzero. -/
  normal_ne_zero : ∀ i, normal i ≠ 0

namespace Arrangement

section Field

variable {K ι d : Type*} [Field K] [Fintype ι] [Fintype d] (A : Arrangement K ι d)

/-- 3.1 The intersection of the hyperplanes indexed by `B`; the whole space when `B = ∅`. -/
def flat (B : Finset ι) : Set (d → K) :=
  {x | ∀ i ∈ B, A.normal i ⬝ᵥ x = A.offset i}

/-- 3.1 The complement of the union of the hyperplanes. -/
def complement : Set (d → K) :=
  {x | ∀ i, A.normal i ⬝ᵥ x ≠ A.offset i}

/-- 3.1 The intersection poset `L(A)`: the nonempty intersections of hyperplanes of `A`,
ordered by reverse inclusion, so that the whole space is its least element. -/
def IntersectionPoset : Set (Set (d → K))ᵒᵈ :=
  Set.range fun B : {B : Finset ι // (A.flat B).Nonempty} ↦ OrderDual.toDual (A.flat B.1)

instance : Finite A.IntersectionPoset := (Set.finite_range _).to_subtype

instance : Fintype A.IntersectionPoset := Fintype.ofFinite _

instance : LocallyFiniteOrder A.IntersectionPoset := by
  classical
  exact Fintype.toLocallyFiniteOrder

/-- 3.1 The whole space as the least element of the intersection poset. -/
def IntersectionPoset.space : A.IntersectionPoset :=
  ⟨OrderDual.toDual (A.flat ∅), ⟨∅, by simp [flat]⟩, rfl⟩

open Classical in
/-- 3.1 The characteristic polynomial `χ_A(q) = ∑_{X ∈ L(A)} μ(K^d, X) q^(dim X)`. -/
def charPoly : Polynomial ℤ :=
  ∑ X : A.IntersectionPoset,
    Polynomial.C (IncidenceAlgebra.mu ℤ (IntersectionPoset.space A) X) *
      Polynomial.X ^ Module.finrank K (vectorSpan K (OrderDual.ofDual X.1))

/-- 3.1 The rank: the dimension of the span of the normals. -/
def rank : ℕ := Module.finrank K (Submodule.span K (Set.range A.normal))

/-- 3.1 Deletion of the hyperplane `i₀`. -/
def delete (i₀ : ι) : Arrangement K {i // i ≠ i₀} d where
  normal i := A.normal i
  offset i := A.offset i
  normal_ne_zero i := A.normal_ne_zero i

/-- 3.1 The normal of the trace of `H_i` on `H_{i₀}`, in the coordinates other than `j`. -/
def traceNormal (i₀ : ι) (j : d) (i : ι) : {k // k ≠ j} → K :=
  fun k ↦ A.normal i k - A.normal i j * A.normal i₀ k / A.normal i₀ j

/-- 3.1 The restriction of `A` to `H_{i₀}`, in the coordinates `{k // k ≠ j}` obtained by solving
the equation of `H_{i₀}` for `x_j`: the traces of the hyperplanes that meet `H_{i₀}` without
containing it. -/
def restrict (i₀ : ι) (j : d) (_h : A.normal i₀ j ≠ 0) :
    Arrangement K {i // i ≠ i₀ ∧ A.traceNormal i₀ j i ≠ 0} {k // k ≠ j} where
  normal i := A.traceNormal i₀ j i
  offset i := A.offset i - A.normal i j * A.offset i₀ / A.normal i₀ j
  normal_ne_zero i := i.2.2

open Classical in
/-- 3.2 Whitney's theorem for arrangements: `χ_A(q) = ∑_B (-1)^|B| q^(dim ∩B)`, the sum over the
subfamilies `B` whose hyperplanes have a common point. -/
theorem charPoly_eq_sum (A : Arrangement K ι d) :
    A.charPoly = ∑ B ∈ (univ : Finset (Finset ι)) with (A.flat B).Nonempty,
      (-1) ^ #B * Polynomial.X ^ Module.finrank K (vectorSpan K (A.flat B)) := by
  sorry

open Classical in
/-- 3.2 Deletion–restriction: if no other hyperplane equals `H_{i₀}`, then
`χ_A = χ_(A ∖ i₀) − χ_(A^(i₀))`. -/
theorem charPoly_eq_charPoly_delete_sub (i₀ : ι) (j : d) (h : A.normal i₀ j ≠ 0)
    (hrep : ∀ i ≠ i₀, A.flat {i} ≠ A.flat {i₀}) :
    A.charPoly = (A.delete i₀).charPoly - (A.restrict i₀ j h).charPoly := by
  sorry

/-- 3.4 General position: every `k ≤ n` hyperplanes meet in a flat of dimension `n - k`, and
more than `n` hyperplanes have no common point. -/
def InGeneralPosition : Prop :=
  ∀ B : Finset ι, (#B ≤ Fintype.card d → (A.flat B).Nonempty ∧
      Module.finrank K (vectorSpan K (A.flat B)) = Fintype.card d - #B) ∧
    (Fintype.card d < #B → A.flat B = ∅)

/-- 3.4 Prop. 3.11.8: the characteristic polynomial of an arrangement in general position. -/
theorem charPoly_of_inGeneralPosition (hA : A.InGeneralPosition) :
    A.charPoly = ∑ k ∈ range (Fintype.card d + 1),
      (-1) ^ k * ((Fintype.card ι).choose k : Polynomial ℤ) *
        Polynomial.X ^ (Fintype.card d - k) := by
  sorry

/-- 3.5 Every flat is the least upper bound of the hyperplanes that contain it, the covers of the
whole space below it. -/
theorem isLUB_covBy_space (X : A.IntersectionPoset) :
    IsLUB {H | IntersectionPoset.space A ⋖ H ∧ H ≤ X} X := by
  sorry

/-- 3.5 Height in the intersection poset is codimension. -/
theorem height_add_finrank (X : A.IntersectionPoset) :
    Order.height X + Module.finrank K (vectorSpan K (OrderDual.ofDual X.1)) = Fintype.card d := by
  sorry

/-- 3.5 The characteristic polynomial depends only on the intersection poset and the dimension of
the space, not on the field. -/
theorem charPoly_eq_of_orderIso {K' ι' d' : Type*} [Field K'] [Fintype ι'] [Fintype d']
    (A' : Arrangement K' ι' d') (hd : Fintype.card d = Fintype.card d')
    (e : A.IntersectionPoset ≃o A'.IntersectionPoset) : A.charPoly = A'.charPoly := by
  sorry

/-- 3.5 The intersection poset of a central arrangement is an upper semimodular lattice whose join
is the intersection of flats. With `isLUB_covBy_space` it is a geometric lattice. -/
theorem exists_lattice (hA : (A.flat univ).Nonempty) :
    ∃ L : Lattice A.IntersectionPoset,
      L.toPartialOrder = (inferInstance : PartialOrder A.IntersectionPoset) ∧
      (∀ X Y : A.IntersectionPoset, OrderDual.ofDual (L.sup X Y).1 =
        OrderDual.ofDual X.1 ∩ OrderDual.ofDual Y.1) ∧
      @IsUpperModularLattice A.IntersectionPoset L := by
  sorry

/-- 3.5 For a central arrangement of rank `r` in a space of dimension `n` and the matroid `M` of its
normals, `χ_A = q^(n - r) χ_M`. -/
theorem charPoly_eq_X_pow_mul_characteristicPolynomial (hA : (A.flat univ).Nonempty)
    (M : Matroid ι) [M.Finite] (hE : M.E = Set.univ)
    (hM : ∀ I, M.Indep I ↔ LinearIndependent K fun i : I ↦ A.normal i) :
    A.charPoly =
      Polynomial.X ^ (Fintype.card d - A.rank) * characteristicPolynomial M := by
  sorry

open Classical in
/-- 3.5 The Möbius value of a flat of codimension `k` is nonzero of sign `(-1)^k`. -/
theorem neg_one_pow_mul_mu_pos (X : A.IntersectionPoset) :
    0 < (-1) ^ (Fintype.card d - Module.finrank K (vectorSpan K (OrderDual.ofDual X.1))) *
      IncidenceAlgebra.mu ℤ (IntersectionPoset.space A) X := by
  sorry

/-- 3.6 The finite field method over a finite field with `q` elements. -/
theorem card_complement_eq_eval_charPoly [Finite K] :
    (Nat.card A.complement : ℤ) = A.charPoly.eval (Nat.card K : ℤ) := by
  sorry

end Field

/-- 3.6 Base change along a ring homomorphism, when the normals stay nonzero. -/
def map {R K ι d : Type*} [Semiring R] [Semiring K] (f : R →+* K) (A : Arrangement R ι d)
    (h : ∀ i, (fun k ↦ f (A.normal i k)) ≠ 0) : Arrangement K ι d where
  normal i k := f (A.normal i k)
  offset i := f (A.offset i)
  normal_ne_zero := h

/-- 3.6 Over a field of characteristic zero the normals of an integral arrangement stay
nonzero. -/
theorem map_intCast_ne_zero {ι d : Type*} (K : Type*) [Field K] [CharZero K]
    (A : Arrangement ℤ ι d) (i : ι) : (fun k ↦ Int.castRingHom K (A.normal i k)) ≠ 0 := by
  sorry

/-- 3.6 The rational arrangement of an integral arrangement. -/
def toRat {ι d : Type*} (A : Arrangement ℤ ι d) : Arrangement ℚ ι d :=
  A.map (Int.castRingHom ℚ) (map_intCast_ne_zero ℚ A)

/-- 3.6 Over a field of characteristic zero the intersection poset is that over `ℚ`. -/
theorem nonempty_orderIso_toRat {ι d : Type*} [Fintype ι] [Fintype d] (K : Type*) [Field K]
    [CharZero K] (A : Arrangement ℤ ι d) :
    Nonempty ((A.map (Int.castRingHom K) (map_intCast_ne_zero K A)).IntersectionPoset ≃o
      A.toRat.IntersectionPoset) := by
  sorry

/-- 3.6 Good reduction (Prop. 3.11.9): over a field of large characteristic the normals stay nonzero
and the intersection poset is that over `ℚ`. -/
theorem eventually_hasGoodReduction {ι d : Type*} [Fintype ι] [Fintype d]
    (A : Arrangement ℤ ι d) :
    ∃ N : ℕ, ∀ p : ℕ, N < p → ∀ (F : Type*) [Field F] [CharP F p], p.Prime →
      ∃ h : ∀ i, (fun k ↦ Int.castRingHom F (A.normal i k)) ≠ 0,
        Nonempty ((A.map (Int.castRingHom F) h).IntersectionPoset ≃o
          A.toRat.IntersectionPoset) := by
  sorry

/-- 3.6 Thm. 3.11.10: for all large primes `p`, the normals stay nonzero mod `p` and
`χ_(A_ℚ)(p)` counts the points of `(ℤ/p)^d` on no hyperplane. -/
theorem eventually_card_complement_zmod {ι d : Type*} [Fintype ι] [Fintype d]
    (A : Arrangement ℤ ι d) :
    ∃ N : ℕ, ∀ (p : ℕ) [Fact p.Prime], N < p →
      ∃ h : ∀ i, (fun k ↦ Int.castRingHom (ZMod p) (A.normal i k)) ≠ 0,
        (Nat.card (A.map (Int.castRingHom (ZMod p)) h).complement : ℤ) =
          A.toRat.charPoly.eval (p : ℤ) := by
  sorry

/-- 3.7 The braid arrangement: the hyperplanes `x_i = x_j`, `i < j`. -/
def braidArrangement (K : Type*) [Ring K] [Nontrivial K] (n : ℕ) :
    Arrangement K {p : Fin n × Fin n // p.1 < p.2} (Fin n) where
  normal p := Pi.single p.1.1 1 - Pi.single p.1.2 1
  offset _ := 0
  normal_ne_zero p h := by
    have := congrFun h p.1.1
    simp [p.2.ne] at this

/-- 3.7 The intersection poset of the braid arrangement is the lattice of equivalence relations on
the coordinates, finer below coarser, over every field. -/
theorem nonempty_orderIso_setoid (K : Type*) [Field K] (n : ℕ) :
    Nonempty ((braidArrangement K n).IntersectionPoset ≃o Setoid (Fin n)) := by
  sorry

/-- 3.7 The characteristic polynomial of the braid arrangement is the falling factorial. -/
theorem charPoly_braidArrangement (K : Type*) [Field K] (n : ℕ) :
    (braidArrangement K n).charPoly = descPochhammer ℤ n := by
  sorry

/-- 3.8 The Shi arrangement: the hyperplanes `x_i - x_j = 0` and `x_i - x_j = 1`, `i < j`. -/
def shiArrangement (K : Type*) [Ring K] [Nontrivial K] (n : ℕ) :
    Arrangement K ({p : Fin n × Fin n // p.1 < p.2} × Fin 2) (Fin n) where
  normal p := Pi.single p.1.1.1 1 - Pi.single p.1.1.2 1
  offset p := if p.2 = 0 then 0 else 1
  normal_ne_zero p h := by
    have := congrFun h p.1.1.1
    simp [p.1.2.ne] at this

/-- 3.8 Thm. 3.11.13: `χ = q (q - n)^(n - 1)` over a field of characteristic zero. -/
theorem charPoly_shiArrangement (K : Type*) [Field K] [CharZero K] (n : ℕ) (hn : 1 ≤ n) :
    (shiArrangement K n).charPoly =
      Polynomial.X * (Polynomial.X - (n : Polynomial ℤ)) ^ (n - 1) := by
  sorry

section Real

variable {ι d : Type*} [Fintype ι] [Fintype d] (A : Arrangement ℝ ι d)

/-- 3.1 The regions: the connected components of the complement. -/
def regions : Set (Set (d → ℝ)) :=
  {R | ∃ x ∈ A.complement, R = connectedComponentIn A.complement x}

/-- 3.3 Zaslavsky's theorem: an arrangement in `ℝ^n` has finitely many regions, and
`(-1)^n χ_A(-1)` of them. -/
theorem regions_finite_and_ncard :
    A.regions.Finite ∧ (A.regions.ncard : ℤ) = (-1) ^ Fintype.card d * A.charPoly.eval (-1) := by
  sorry

/-- 3.1 The relatively bounded regions: the regions whose intersection with the span of the normals
is bounded. -/
def relativelyBoundedRegions : Set (Set (d → ℝ)) :=
  {R ∈ A.regions |
    Bornology.IsBounded (R ∩ (Submodule.span ℝ (Set.range A.normal) : Set (d → ℝ)))}

/-- 3.3 Zaslavsky's theorem for relatively bounded regions: if `W` is the span of the normals and
`r` its dimension, the rank of `A`, then exactly `(-1)^r χ_A(1)` regions `R` have `R ∩ W`
bounded. When `A` is essential (`W` is the whole space) these are the bounded regions. -/
theorem ncard_relativelyBounded_regions :
    (A.relativelyBoundedRegions.ncard : ℤ) = (-1) ^ A.rank * A.charPoly.eval 1 := by
  sorry

open Classical in
/-- 3.3 Lemma 3.11.6: the regions satisfy deletion–restriction. -/
theorem ncard_regions_eq_add (i₀ : ι) (j : d) (h : A.normal i₀ j ≠ 0)
    (hrep : ∀ i ≠ i₀, A.flat {i} ≠ A.flat {i₀}) :
    A.regions.ncard = (A.delete i₀).regions.ncard + (A.restrict i₀ j h).regions.ncard := by
  sorry

open Classical in
/-- 3.3 Lemma 3.11.6: if deleting `i₀` does not lower the rank, the relatively bounded regions
satisfy deletion–restriction. -/
theorem ncard_relativelyBounded_eq_add (i₀ : ι) (j : d) (h : A.normal i₀ j ≠ 0)
    (hrep : ∀ i ≠ i₀, A.flat {i} ≠ A.flat {i₀}) (hrank : (A.delete i₀).rank = A.rank) :
    A.relativelyBoundedRegions.ncard = (A.delete i₀).relativelyBoundedRegions.ncard +
      (A.restrict i₀ j h).relativelyBoundedRegions.ncard := by
  sorry

end Real

end Arrangement

end Arrangements

/-! ## Layer 4: graphs: colourings, acyclic orientations and flows -/

section Graphs

open SimpleGraph (numComponents)

variable {V : Type*}

/-- 4.1 `M` is the cycle matroid of `G`: its ground set is the edge set of `G` and its independent
sets are the edge sets of the forests of `G`. -/
def IsGraphicMatroid (M : Matroid (Sym2 V)) (G : SimpleGraph V) : Prop :=
  M.E = G.edgeSet ∧ ∀ I, M.Indep I ↔ I ⊆ G.edgeSet ∧ (SimpleGraph.fromEdgeSet I).IsAcyclic

/-- 4.1 Every simple graph has a cycle matroid. -/
theorem exists_isGraphicMatroid (G : SimpleGraph V) :
    ∃ M : Matroid (Sym2 V), IsGraphicMatroid M G := by
  sorry

variable [Fintype V]

/-- 4.1 The rank of a set `A` of edges in the cycle matroid is `|V| - c(A)`. -/
theorem IsGraphicMatroid.eRk_add_numComponents {M : Matroid (Sym2 V)} {G : SimpleGraph V}
    (hM : IsGraphicMatroid M G) {A : Set (Sym2 V)} (hA : A ⊆ G.edgeSet) :
    M.eRk A + numComponents A = Fintype.card V := by
  sorry

/-- 4.2 The chromatic polynomial as an evaluation of the Tutte polynomial of the cycle matroid:
`P_G(q) = (-1)^(|V| - c(G)) q^(c(G)) T_M(1 - q, 0)`. -/
theorem chromaticPolynomial_eq_tuttePolynomial {G : SimpleGraph V} [DecidableRel G.Adj]
    {M : Matroid (Sym2 V)} (hM : IsGraphicMatroid M G) :
    G.chromaticPolynomial =
      (-1) ^ (Fintype.card V - numComponents G.edgeSet) *
        Polynomial.X ^ numComponents G.edgeSet *
          aeval ![1 - Polynomial.X, 0] M.tuttePolynomial := by
  sorry

section Graphic

variable [LinearOrder V]

/-- 4.3 The graphic arrangement of `G`: the hyperplanes `x u = x v`, one for each edge `uv` with
`u < v`. -/
def graphicArrangement (G : SimpleGraph V) :
    Arrangement ℝ {p : V × V // p.1 < p.2 ∧ G.Adj p.1 p.2} V where
  normal p := Pi.single p.1.1 1 - Pi.single p.1.2 1
  offset _ := 0
  normal_ne_zero p h := by
    have := congrFun h p.1.1
    simp [p.2.1.ne] at this

/-- 4.3 The characteristic polynomial of the graphic arrangement is the chromatic polynomial. -/
theorem charPoly_graphicArrangement (G : SimpleGraph V) [DecidableRel G.Adj] :
    (graphicArrangement G).charPoly = G.chromaticPolynomial := by
  sorry

end Graphic

/-- 4.4 Stanley's theorem: the number of acyclic orientations of `G` is `(-1)^|V| P_G(-1)`. -/
theorem ncard_isAcyclic_orientation (G : SimpleGraph V) [DecidableRel G.Adj] :
    ({o : TauCeti.DoubledQuiver.Orientation G |
        TauCeti.Quiver.IsAcyclic (TauCeti.DoubledQuiver.OrientedQuiver G o)}.ncard : ℤ) =
      (-1) ^ Fintype.card V * G.chromaticPolynomial.eval (-1) := by
  sorry

/-- 4.5 A nowhere-zero `ℤ/k`-flow of `G`, written without choosing an orientation: a function
`f` on ordered pairs of vertices that vanishes off the edges, is skew-symmetric, is nonzero on
every edge and sums to zero around every vertex. Fixing an orientation and keeping the values on
the chosen direction of each edge identifies these with the nowhere-zero flows of that
orientation. -/
def IsNowhereZeroFlow (G : SimpleGraph V) (k : ℕ) (f : V → V → ZMod k) : Prop :=
  (∀ u v, ¬G.Adj u v → f u v = 0) ∧ (∀ u v, f v u = -f u v) ∧
    (∀ u v, G.Adj u v → f u v ≠ 0) ∧ ∀ u, ∑ v, f u v = 0

/-- 4.5 The flow polynomial: for `k ≥ 1`, the number of nowhere-zero `ℤ/k`-flows of `G` is
`(-1)^(|E| - |V| + c(G)) T_M(0, 1 - k)`. -/
theorem card_isNowhereZeroFlow {G : SimpleGraph V} [DecidableRel G.Adj]
    {M : Matroid (Sym2 V)} (hM : IsGraphicMatroid M G) {k : ℕ} (hk : 1 ≤ k) :
    (Nat.card {f : V → V → ZMod k // IsNowhereZeroFlow G k f} : ℤ) =
      (-1) ^ (#G.edgeFinset + numComponents G.edgeSet - Fintype.card V) *
        eval ![0, 1 - (k : ℤ)] M.tuttePolynomial := by
  sorry

end Graphs

end TauCetiRoadmap.TuttePolynomialAndArrangements
