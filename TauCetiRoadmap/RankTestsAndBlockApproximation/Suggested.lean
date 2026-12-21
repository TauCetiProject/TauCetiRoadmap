module

public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.SpecialFunctions.Log.Base
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.LinearAlgebra.Matrix.Kronecker
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.PiTensorProduct.Basic
public import TauCeti.LinearAlgebra.CoordTensor.Basic
public import TauCeti.LinearAlgebra.Matrix.Kronecker.Pi

/-!
# Rank tests and block approximation: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the few definitions they
need.

Stated here:

* the normal form: approximable tuples are stable (README 3.3, `Approx.stable`), and a property of
  letters that holds for packed letters and passes from punctured lines to their centres holds at
  every depth (README 3.5, `AtDepth.propagate`);
* the recipe exclusion (README 6.2, the proposition `RecipeExclusion`): it holds over an infinite
  field carrying a price system on the Euclidean plane (`recipeExclusion_of_hasEuclideanPriceSystem`),
  it passes down field extensions (`RecipeExclusion.of_algebra`), and it holds over every field of
  characteristic `0` (`recipeExclusion_of_charZero`);
* rank cannot read messages through approximable letters (README 6.3, `not_forall_readsWith`);
* there is no tester with light letters (README 7.3, `not_isTester`);
* the detector exclusion over an algebraically closed field (README 8.7(a),
  `not_works_of_isAlgClosed`) and over any field whose algebraic closure has the recipe exclusion
  (README 8.7(b), `exists_forall_not_works`). Its form over fields of characteristic `0` or whose
  algebraic closure carries a Euclidean price system (README 8.7(c)) is not restated: it is
  README 8.7(b) with README 6.2(a) and 6.2(c).

Every headline theorem of the README is statable at the pins. Tuples are bundled
finite-dimensional vector spaces with one endomorphism per letter; a repertoire is a family of
tuples indexed by `Fin m`; the extra letter `∗` of an alphabet `Λ` is `none : Option Λ`. Price
systems are those of SpectralPointsOfPlacedTensors, restated here under their names there
(`IsNonzero`, `label`, `pad`, `IsPrice`, `PriceSystem`), on Tau Ceti's coordinate tensors
`TauCeti.CoordTensor`. The costs of matrices of README Layers 4 and 5 and the excess bound of
README 6.1(d) are steps towards the recipe exclusion and are not restated. A cost places the row
and column registers of a matrix at sites of the plane; a general layout of README 4.2 may put
several registers at one site, and grouping several legs at one site
(SpectralPointsOfPlacedTensors §1.1) is in neither library, while the excess of README 5.1, on
which README 5.4 and 6.1(d) rest, puts its four registers one at each of four distinct points.
Their consequence, the recipe exclusion under a price system, is stated.
-/

@[expose] public section

noncomputable section

open TauCeti Module
open scoped Kronecker TensorProduct

namespace TauCetiRoadmap.RankTestsAndBlockApproximation

/-! ## Layer 1: Tuples and approximation over a repertoire -/

section Tuples

/-- README 1.1: a tuple on the alphabet `Λ` over `k`: a finite-dimensional `k`-vector space with an
endomorphism for each letter. -/
structure Tuple (k : Type) [Field k] (Λ : Type) : Type 1 where
  /-- The space of the tuple. -/
  V : Type
  [instAddCommGroup : AddCommGroup V]
  [instModule : Module k V]
  [instFiniteDimensional : FiniteDimensional k V]
  /-- The operator of each letter. -/
  op : Λ → V →ₗ[k] V

variable {k : Type} [Field k] {Λ : Type}

namespace Tuple

/-- The space of a tuple is an additive group. -/
instance (t : Tuple k Λ) : AddCommGroup t.V := t.instAddCommGroup

/-- The space of a tuple is a `k`-vector space. -/
instance (t : Tuple k Λ) : Module k t.V := t.instModule

/-- The space of a tuple is finite-dimensional. -/
instance (t : Tuple k Λ) : FiniteDimensional k t.V := t.instFiniteDimensional

/-- README 1.1: the tuple of letters `L : Λ → Matrix M M k` on a finite set `M`: the space `M → k`
with the operators `L a`. -/
def ofMatrices {M : Type} [Fintype M] (L : Λ → Matrix M M k) : Tuple k Λ where
  V := M → k
  op a := (L a).mulVecLin

/-- README 1.1: the product of a finite family of tuples, the operators acting coordinatewise. -/
def pi {ι : Type} [Fintype ι] (t : ι → Tuple k Λ) : Tuple k Λ where
  V := (i : ι) → (t i).V
  op a := LinearMap.pi fun i => (t i).op a ∘ₗ LinearMap.proj i

/-- README 1.1: the product `t × u` of two tuples. -/
def prod (t u : Tuple k Λ) : Tuple k Λ where
  V := t.V × u.V
  op a := (t.op a).prodMap (u.op a)

/-- README 1.1: the product `t^I` of copies of `t` over a finite set `I`. -/
def copies (t : Tuple k Λ) (I : Type) [Fintype I] : Tuple k Λ :=
  pi fun _ : I => t

/-- The tuple with the space of `t` and the operators `op'`. -/
def withOps (t : Tuple k Λ) (op' : Λ → t.V →ₗ[k] t.V) : Tuple k Λ where
  V := t.V
  op := op'

/-- README 1.2: `t` is `δ`-near `u` when a linear isomorphism `f` intertwines the operators on a
subspace `S`, not necessarily invariant, with `dim t ≤ dim S + δ · dim t`. -/
def Near (t u : Tuple k Λ) (δ : ℝ) : Prop :=
  ∃ (f : t.V ≃ₗ[k] u.V) (S : Submodule k t.V),
    (∀ a, ∀ v ∈ S, f (t.op a v) = u.op a (f v)) ∧
      (finrank k t.V : ℝ) ≤ finrank k S + δ * finrank k t.V

/-- README 1.1: a short exact sequence `t → u → v` of tuples: maps of tuples `f` injective and `g`
surjective with the kernel of `g` the image of `f`. -/
def ShortExact (t u v : Tuple k Λ) : Prop :=
  ∃ (f : t.V →ₗ[k] u.V) (g : u.V →ₗ[k] v.V),
    (∀ a, f ∘ₗ t.op a = u.op a ∘ₗ f) ∧ (∀ a, g ∘ₗ u.op a = v.op a ∘ₗ g) ∧
      Function.Injective f ∧ Function.Surjective g ∧ Function.Exact f g

end Tuple

/-- README 1.1: a repertoire on `Λ`, a finite family of tuples, its templates. -/
structure Repertoire (k : Type) [Field k] (Λ : Type) : Type 1 where
  /-- The number of templates. -/
  card : ℕ
  /-- The templates. -/
  template : Fin card → Tuple k Λ

/-- README 1.1: the size of a repertoire, the sum of the dimensions of its templates. -/
def Repertoire.size (C : Repertoire k Λ) : ℕ :=
  ∑ i, finrank k (C.template i).V

/-- README 1.3: approximability over a repertoire `C` with error `e`, the least relation closed under
the five rules: templates with error `0`, finite products, passing from copies `t^I` (`I` nonempty)
to `t`, nearness (adding the error of the nearness), and degeneration of a short exact sequence to
the product of its ends. -/
inductive Approx (C : Repertoire k Λ) : Tuple k Λ → ℝ → Prop
  | template (i : Fin C.card) : Approx C (C.template i) 0
  | pi {ι : Type} [Fintype ι] {t : ι → Tuple k Λ} {e : ℝ} (h : ∀ i, Approx C (t i) e) :
      Approx C (Tuple.pi t) e
  | of_copies {I : Type} [Fintype I] [Nonempty I] {t : Tuple k Λ} {e : ℝ}
      (h : Approx C (t.copies I) e) : Approx C t e
  | near {t u : Tuple k Λ} {e δ e' : ℝ} (h : Approx C t e) (hn : t.Near u δ) (he : e + δ ≤ e') :
      Approx C u e'
  | ses {t u v : Tuple k Λ} {e : ℝ} (hs : Tuple.ShortExact t u v) (h : Approx C u e) :
      Approx C (t.prod v) e

/-- README 1.7: letters `L : ℤ → Λ → Matrix M M k` are light at `(K₀, n)`: one repertoire of size at
most `n ^ K₀` and one ring automorphism `σ` of `k` such that, for every `z`, the tuple of the
letters `σ (L z a)` is approximable with error `n ^ (-30)`. -/
def IsLight {M : Type} [Fintype M] (K₀ n : ℕ) (L : ℤ → Λ → Matrix M M k) : Prop :=
  ∃ (C : Repertoire k Λ) (σ : k ≃+* k), C.size ≤ n ^ K₀ ∧
    ∀ z, Approx C (Tuple.ofMatrices fun a => (L z a).map σ) ((n : ℝ) ^ 30)⁻¹

end Tuples

/-! ## Layer 2: Programs that read each cell once -/

section Programs

variable {k : Type} [Field k] {Λ : Type}

/-- README 2.1: a gate on the cells `C`: a multilinear form taking at each cell a vector indexed by
`Λ*`, here `Option Λ`, whose extra letter `none` stands for the identity. -/
abbrev Gate (k : Type) [Field k] (C Λ : Type) :=
  MultilinearMap (RingHom.id k) (fun _ : C => Option Λ → k) k

/-- README 2.1: the signal of the letters `L` at indices `x`, `y`: the entries `L a x y`, and the
entry of the identity at the extra letter. -/
def signal {M : Type} [DecidableEq M] (L : Λ → Matrix M M k) (x y : M) : Option Λ → k
  | none => (1 : Matrix M M k) x y
  | some a => L a x y

/-- README 2.1: the run of the program `g` (a `W × W` array of gates on the cells `C`) on letters
`L` at the cells, all on one finite set `M`: the matrix on `W × (C → M)` whose entry at
`((w, x), (w', y))` is the gate `g w w'` at the signals of the cells. -/
def run {C W M : Type} [DecidableEq M] (g : W → W → Gate k C Λ) (L : C → Λ → Matrix M M k) :
    Matrix (W × (C → M)) (W × (C → M)) k :=
  Matrix.of fun p p' => g p.1 p'.1 fun i => signal (L i) (p.2 i) (p'.2 i)

/-- README, Conventions: the rank fraction `rank m / #X`, with value `0` when `X` is empty. -/
def rankFrac {X : Type} [Fintype X] (m : Matrix X X k) : ℝ :=
  m.rank / Fintype.card X

end Programs

/-! ## Layer 3: Line closure and packing -/

section LineClosure

variable {k : Type} [Field k] {Λ : Type}

/-- README 3.2: depth over the repertoire `C` with error `e`. A tuple is at depth `0` when some
finite product of templates is `e`-near it, and at depth `m + 1` when there are directions `d` such
that the tuple with operators `op a + x • d a` is at depth `m` for every nonzero `x`. -/
def AtDepth (C : Repertoire k Λ) (e : ℝ) : ℕ → Tuple k Λ → Prop
  | 0, t => ∃ (ι : Type) (_ : Fintype ι) (f : ι → Fin C.card),
      (Tuple.pi fun i => C.template (f i)).Near t e
  | m + 1, t => ∃ d : Λ → t.V →ₗ[k] t.V, ∀ x : k, x ≠ 0 →
      AtDepth C e m (t.withOps fun a => t.op a + x • d a)

/-- README 3.2: `t` is stable over `C` with error `e` when some product of finitely many copies of
`t`, at least one, is at some depth. -/
def Stable (C : Repertoire k Λ) (e : ℝ) (t : Tuple k Λ) : Prop :=
  ∃ (I : Type) (_ : Fintype I) (_ : Nonempty I) (m : ℕ), AtDepth C e m (t.copies I)

/-- README 3.4: letters `L` on `A` are packed at `(s, δ)`: letters `G` on `Fin b` with `b ≤ 3 s`,
`r` copies of them with `r b ≤ 2 #A`, and matrices `F`, `T`, `P` with `F T = 1`, `p ≤ δ #A` and
`L a F - F (1_r ⊗ G a) = E_a P` for every letter. -/
def Packed {A : Type} [Fintype A] [DecidableEq A] (s : ℕ) (δ : ℝ) (L : Λ → Matrix A A k) : Prop :=
  ∃ (r b p : ℕ) (G : Λ → Matrix (Fin b) (Fin b) k) (F : Matrix A (Fin r × Fin b) k)
    (T : Matrix (Fin r × Fin b) A k) (P : Matrix (Fin p) (Fin r × Fin b) k),
    b ≤ 3 * s ∧ r * b ≤ 2 * Fintype.card A ∧ (p : ℝ) ≤ δ * Fintype.card A ∧ F * T = 1 ∧
      ∀ a, ∃ E : Matrix A (Fin p) k, L a * F - F * ((1 : Matrix (Fin r) (Fin r) k) ⊗ₖ G a) = E * P

/-- README 3.3: every tuple approximable over `C` with error `e` is stable over `C` with error `e`. -/
theorem Approx.stable {C : Repertoire k Λ} {t : Tuple k Λ} {e : ℝ} (h : Approx C t e) :
    Stable C e t := by
  sorry

/-- README 3.5, propagation: let `s ≥ 1`, `C` a repertoire of size at most `s` and `P` a property of
letters on a finite set `A` that holds for letters packed at `(s, δ)` and holds at `L` whenever it
holds at `L + x • D` for every nonzero `x`. Then `P` holds for all letters whose tuple is at some
depth over `C` with error `δ`. -/
theorem AtDepth.propagate {C : Repertoire k Λ} {s : ℕ} (hs : 1 ≤ s) (hC : C.size ≤ s) {δ : ℝ}
    {A : Type} [Fintype A] [DecidableEq A] (P : (Λ → Matrix A A k) → Prop)
    (hpack : ∀ L, Packed s δ L → P L)
    (hline : ∀ L D : Λ → Matrix A A k, (∀ x : k, x ≠ 0 → P (L + x • D)) → P L)
    {L : Λ → Matrix A A k} {m : ℕ} (hL : AtDepth C δ m (Tuple.ofMatrices L)) : P L := by
  sorry

end LineClosure

/-! ## Layer 4: Costs of matrices under a price system -/

section PriceSystems

section Tensors

variable {K : Type*} [Field K] {ι : Type*}

/-- SpectralPointsOfPlacedTensors, Conventions: a tensor is nonzero when some coordinate is
nonzero. -/
def IsNonzero (T : CoordTensor K ι) : Prop :=
  ∃ x, T.coeff x ≠ 0

/-- SpectralPointsOfPlacedTensors §1.2: the label `Δ_S(q)`, of dimension `q` at the parties of `S` and
`1` elsewhere, with coordinate `1` where the indices at the parties of `S` agree and `0` elsewhere.
-/
def label [DecidableEq ι] (S : Finset ι) (q : ℕ) : CoordTensor K ι where
  dim i := if i ∈ S then q else 1
  coeff x := if ∀ i ∈ S, ∀ j ∈ S, (x i : ℕ) = x j then 1 else 0

end Tensors

section Sites

variable {K : Type*} {X : Type*} [DecidableEq X]

/-- SpectralPointsOfPlacedTensors §1.1: padding a tensor on a finite set `S` of sites to a larger
finite set `S'`, the new sites getting dimension `1`; it uses no structure on the coefficients. -/
def pad {S S' : Finset X} (h : S ⊆ S') (T : CoordTensor K S) : CoordTensor K S' where
  dim s := if hs : (s : X) ∈ S then T.dim ⟨s, hs⟩ else 1
  coeff x := T.coeff fun s => Fin.cast (by simp [s.2]) (x ⟨s, h s.2⟩)

end Sites

variable {K : Type*} [Field K] {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- SpectralPointsOfPlacedTensors §4.1: a price on the parties `ι`, monotone under restriction and
additive under the Kronecker product on nonzero tensors, with a sum constant `c ≥ 0`. -/
structure IsPrice (H : CoordTensor K ι → ℝ) : Prop where
  /-- Monotone under restriction on nonzero tensors. -/
  mono : ∀ {U T : CoordTensor K ι}, IsNonzero U → IsNonzero T → U.restrictLE T → H U ≤ H T
  /-- Additive under the Kronecker product on nonzero tensors. -/
  map_mul : ∀ {T U : CoordTensor K ι}, IsNonzero T → IsNonzero U → H (T * U) = H T + H U
  /-- A sum constant for ordinary sums of nonzero tensors of one format. -/
  exists_sum_const : ∃ c : ℝ, 0 ≤ c ∧ ∀ (n : ι → ℕ) (f g : (∀ i, Fin (n i)) → K),
    IsNonzero (⟨n, f⟩ : CoordTensor K ι) → IsNonzero (⟨n, g⟩ : CoordTensor K ι) →
      IsNonzero (⟨n, f + g⟩ : CoordTensor K ι) →
        H ⟨n, f + g⟩ ≤ max (H ⟨n, f⟩) (H ⟨n, g⟩) + c

/-- SpectralPointsOfPlacedTensors §5.1: a price system on a pseudometric space `X` over `K`: a price
on every finite set of at least two points, zero on sets of at most one point and at zero tensors,
unchanged by padding on nonzero tensors, with the binary wire between distinct points `a`, `b`
priced at `dist a b`. -/
structure PriceSystem (K : Type*) [Field K] (X : Type*) [PseudoMetricSpace X] [DecidableEq X]
    where
  /-- The price on each finite set of sites. -/
  price : (S : Finset X) → CoordTensor K S → ℝ
  /-- On at least two points it is a price. -/
  isPrice : ∀ S : Finset X, 2 ≤ S.card → IsPrice (price S)
  /-- On at most one point it is zero. -/
  price_eq_zero_of_card_le_one : ∀ S : Finset X, S.card ≤ 1 → price S = 0
  /-- It vanishes at zero tensors. -/
  price_eq_zero_of_not_isNonzero : ∀ (S : Finset X) (T : CoordTensor K S),
    ¬ IsNonzero T → price S T = 0
  /-- Padding does not change the price of a nonzero tensor. -/
  price_pad : ∀ {S S' : Finset X} (h : S ⊆ S') (T : CoordTensor K S),
    IsNonzero T → price S' (pad h T) = price S T
  /-- The binary wire between distinct points costs their distance. -/
  price_wire : ∀ a b : X, a ≠ b →
    price {a, b} (label (Finset.univ : Finset ({a, b} : Finset X)) 2) = dist a b

/-- README 4.1: `K` satisfies Euc(K): there is a price system on the Euclidean plane over `K`. -/
def HasEuclideanPriceSystem (K : Type*) [Field K] : Prop :=
  Nonempty (PriceSystem K (EuclideanSpace ℝ (Fin 2)))

end PriceSystems

/-! ## Layer 6: Recipes and messages -/

section Recipes

variable {k : Type} [Field k]

/-- README, Conventions: the tolerance `τ = 2 ^ (-2000)`. -/
def tolerance : ℝ := ((2 : ℝ) ^ 2000)⁻¹

/-- README, Conventions: `bits X = log₂ #X`, with value `0` for `X` empty. -/
def bits (X : Type) [Fintype X] : ℝ := Real.logb 2 (Fintype.card X)

/-- README 6.1: the stage at `i`, the matrix `Σ_j M (i, j) ⊗ T (i, j)` on `A × B`. -/
def stage {I J A B : Type} [Fintype J] (M : I × J → Matrix A A k) (T : I × J → Matrix B B k)
    (i : I) : Matrix (A × B) (A × B) k :=
  ∑ j, M (i, j) ⊗ₖ T (i, j)

/-- README 6.1: the recipe of a list of elements of `I`, the product of the stages in the order of
the list, the identity for the empty list. -/
def recipe {I J A B : Type} [Fintype J] [Fintype A] [DecidableEq A] [Fintype B] [DecidableEq B]
    (M : I × J → Matrix A A k) (T : I × J → Matrix B B k) (l : List I) :
    Matrix (A × B) (A × B) k :=
  (l.map (stage M T)).prod

/-- README 5.3 and 6.2: the shear of `G` with `S` joined to its first register, `1_S ⊗ sh`: the
matrix on `(S × G) × G` of the map `((s, x), y) ↦ ((s, x), x + y)`, whose entry at `(p, p')` is `1`
exactly when `p` is the image of `p'`. -/
def shearMatrix (S G : Type) [AddCommGroup G] [DecidableEq S] [DecidableEq G] :
    Matrix ((S × G) × G) ((S × G) × G) k :=
  Matrix.of fun p p' => if p = (p'.1, p'.1.2 + p'.2) then 1 else 0

/-- README 6.2: the recipe exclusion over `k`. For every finite abelian group `G` with
`bits G ≥ 1000`, nonempty finite `S`, set `I`, finite `J`, letters `T` on `G` and `M` on `S × G`
indexed by `I × J`, matrix `R` on `S × G`, `w ≥ 1` with `3 w ≤ 2 ^ (bits G / 1000)`, repertoire `C`
of size at most `w`, real `δ` and list of length `ℓ` with `ℓ δ ≤ τ`: if the tuple of `M` is
approximable over `C` with error `δ`, then `1_S ⊗ sh - recipe · (R ⊗ 1_G)` has rank more than
`τ · #S · #G²`. -/
def RecipeExclusion (k : Type) [Field k] : Prop :=
  ∀ (G : Type) [AddCommGroup G] [Fintype G] [DecidableEq G] (S : Type) [Fintype S]
    [DecidableEq S] [Nonempty S] (I J : Type) [Fintype J] (T : I × J → Matrix G G k)
    (M : I × J → Matrix (S × G) (S × G) k) (R : Matrix (S × G) (S × G) k) (w : ℕ)
    (C : Repertoire k (I × J)) (δ : ℝ) (l : List I),
    1000 ≤ bits G → 1 ≤ w → 3 * (w : ℝ) ≤ 2 ^ (bits G / 1000) → C.size ≤ w →
      l.length * δ ≤ tolerance → Approx C (Tuple.ofMatrices M) δ →
        tolerance * Fintype.card S * Fintype.card G ^ 2 <
          ((shearMatrix S G - recipe M T l * (R ⊗ₖ (1 : Matrix G G k))).rank : ℝ)

/-- README 6.2(a): over an infinite field carrying a price system on the Euclidean plane, the recipe
exclusion holds. -/
theorem recipeExclusion_of_hasEuclideanPriceSystem [Infinite k] (h : HasEuclideanPriceSystem k) :
    RecipeExclusion k := by
  sorry

/-- README 6.2(b): the recipe exclusion passes from an extension field `K` of `k` down to `k`. -/
theorem RecipeExclusion.of_algebra {K : Type} [Field K] [Algebra k K] (h : RecipeExclusion K) :
    RecipeExclusion k := by
  sorry

/-- README 6.2(c): the recipe exclusion holds over every field of characteristic `0` (through the
Euclidean price system of ArithmeticTensorPricesPartII §9.3(b) and README 6.2(a)). -/
theorem recipeExclusion_of_charZero [CharZero k] : RecipeExclusion k := by
  sorry

/-- README 6.3: a family `A` of matrices on `S` reads `j₀` with errors `(b, e)`: `A j₀` has rank at
least `(1 - b) #S` and every other member rank at most `e #S`. -/
def ReadsWith {S J : Type} [Fintype S] (A : J → Matrix S S k) (j₀ : J) (b e : ℝ) : Prop :=
  (1 - b) * Fintype.card S ≤ (A j₀).rank ∧ ∀ j, j ≠ j₀ → ((A j).rank : ℝ) ≤ e * Fintype.card S

/-- README 6.3, reading messages by rank: suppose the recipe exclusion holds over `k`. Let `J` be a
finite abelian group, `I` a finite set with `bits (I → J) ≥ 1000`, `S` nonempty and finite,
`e ≥ 0` and `b` with `#I (b + #J e) ≤ τ`, `w ≥ 1` with `3 w ≤ 2 ^ (bits (I → J) / 1000)`, `C` a
repertoire of size at most `w` and `δ` with `#I δ ≤ τ`. If for every message `g : I → J` the letters
`M g` on `S` are approximable over `C` with error `δ`, then they do not all read the message: for
some `g` and `i`, the family `j ↦ M g (i, j)` does not read `g i` with errors `(b, e)`. -/
theorem not_forall_readsWith (hk : RecipeExclusion k) {J I S : Type} [AddCommGroup J] [Fintype J]
    [DecidableEq J] [Fintype I] [DecidableEq I] [Fintype S] [DecidableEq S] [Nonempty S]
    (hG : 1000 ≤ bits (I → J)) {b e δ : ℝ} (he : 0 ≤ e)
    (hbe : Fintype.card I * (b + Fintype.card J * e) ≤ tolerance) {w : ℕ} (hw : 1 ≤ w)
    (hw' : 3 * (w : ℝ) ≤ 2 ^ (bits (I → J) / 1000)) (C : Repertoire k (I × J))
    (hC : C.size ≤ w) (hδ : Fintype.card I * δ ≤ tolerance) (M : (I → J) → I × J → Matrix S S k)
    (hM : ∀ g, Approx C (Tuple.ofMatrices (M g)) δ) :
    ¬ ∀ g i, ReadsWith (fun j => M g (i, j)) (g i) b e := by
  sorry

end Recipes

/-! ## Layer 7: Testers on the book of an affine plane -/

section Testers

variable {k : Type} [Field k]

/-- README 7.2: the program `g` on the cells `R × [n²]` is a tester with gap `α` for `(s, L)`: its
run on the letters `L (w c)` has rank fraction at least `1 - n ^ (-10)` for every array `w` whose
rows sum to `0`, and at most `α` for every array whose row `r` sums to `s r · d` for an integer `d`
with `0 < |d| < 2 ^ n`. -/
def IsTester {R Λ W M : Type} [Fintype R] [DecidableEq R] [Fintype W] [Fintype M] [DecidableEq M]
    (n : ℕ) (g : W → W → Gate k (R × Fin (n ^ 2)) Λ) (s : R → ℤ) (L : ℤ → Λ → Matrix M M k)
    (α : ℝ) : Prop :=
  (∀ w : R × Fin (n ^ 2) → ℤ, (∀ r, ∑ j, w (r, j) = 0) →
      1 - ((n : ℝ) ^ 10)⁻¹ ≤ rankFrac (run g fun c => L (w c))) ∧
    ∀ (w : R × Fin (n ^ 2) → ℤ) (d : ℤ), d ≠ 0 → |d| < 2 ^ n →
      (∀ r, ∑ j, w (r, j) = s r * d) → rankFrac (run g fun c => L (w c)) ≤ α

/-- README 7.2: `cap(D, K₀, r, n) = (n ^ D) ^ (n²) · (n ^ K₀) ^ (3 r n⁴)`. -/
def cap (D K₀ r n : ℕ) : ℕ := (n ^ D) ^ (n ^ 2) * (n ^ K₀) ^ (3 * r * n ^ 4)

/-- README 7.2: `n` is large for `(α, D, K₀, r)`. -/
def IsLarge (α : ℝ) (D K₀ r n : ℕ) : Prop :=
  1 < n ∧ (1000 : ℝ) ≤ (n : ℝ) ^ 5 ∧
    (n : ℝ) ^ 4 * ((n : ℝ) ^ 2 * ((n : ℝ) ^ 10)⁻¹ + 2 ^ n * α ^ (n ^ 2)) ≤ tolerance ∧
    3 * (cap D K₀ r n : ℝ) ≤ 2 ^ ((n : ℝ) ^ 5 / 1000) ∧
    (n : ℝ) ^ 4 * (3 * r * (n : ℝ) ^ 4 * ((n : ℝ) ^ 30)⁻¹) ≤ tolerance

/-- README 7.3, no tester: suppose the recipe exclusion holds over `k`. Let `R`, `Λ`, `W` and `M`
be finite, `α ≥ 0`, and `n` large for `(α, D, K₀, #R)` with a field of `n²` elements. Then no program
`g` on the cells `R × [n²]` with `#W ≤ n ^ D` is a tester with gap `α` for `(s, L)` with letters `L`
light at `(K₀, n)`. -/
theorem not_isTester (hk : RecipeExclusion k) {R Λ W M : Type} [Fintype R] [DecidableEq R]
    [Fintype Λ] [Fintype W] [Fintype M] [DecidableEq M] (s : R → ℤ)
    {D K₀ n : ℕ} {α : ℝ} (hα : 0 ≤ α) (hn : IsLarge α D K₀ (Fintype.card R) n)
    (hF : ∃ (F : Type) (_ : Field F) (_ : Fintype F), Fintype.card F = n ^ 2)
    (g : W → W → Gate k (R × Fin (n ^ 2)) Λ) (L : ℤ → Λ → Matrix M M k)
    (hW : Fintype.card W ≤ n ^ D) (hL : IsLight K₀ n L) : ¬ IsTester n g s L α := by
  sorry

end Testers

/-! ## Layer 8: Detectors -/

section Detectors

/-- README 8.1: the positions `0, …, q` of a detector test. -/
abbrev Pos (q : ℕ) := Fin (q + 1)

/-- README 8.1: a slot on `ι`, three `k`-subspaces `H`, `V`, `H⁺` of `ι → C`. -/
structure Slot (k C ι : Type) [Field k] [CommRing C] [Algebra k C] where
  /-- The subspace `H`. -/
  H : Submodule k (ι → C)
  /-- The subspace `V`. -/
  V : Submodule k (ι → C)
  /-- The subspace `H⁺`. -/
  Hplus : Submodule k (ι → C)

/-- README 8.1: the tags full, `H`, `V` and `H⁺`. -/
inductive Tag
  | full
  | H
  | V
  | Hplus

variable {k : Type} [Field k] {C : Type} [CommRing C] [Algebra k C]

/-- README 8.1: the space of a slot at a tag: all of `ι → C` for full, the named subspace
otherwise. -/
def Slot.space {ι : Type} (S : Slot k C ι) : Tag → Submodule k (ι → C)
  | .full => ⊤
  | .H => S.H
  | .V => S.V
  | .Hplus => S.Hplus

/-- README 8.1: a detector test over `C` on the positions `Pos q`: finite sets of rows, columns and
terms, a tag at each column and position, and coefficients in `C`. -/
structure DetectorTest (C : Type) (q : ℕ) where
  /-- The rows. -/
  Row : Type
  /-- The columns. -/
  Col : Type
  /-- The terms. -/
  Term : Type
  [instRow : Fintype Row]
  [instCol : Fintype Col]
  [instTerm : Fintype Term]
  /-- The tag of each column at each position. -/
  tag : Col → Pos q → Tag
  /-- The coefficients. -/
  coeff : Row → Col → Term → Pos q → C

namespace DetectorTest

variable {q : ℕ}

/-- The rows of a detector test form a finite set. -/
instance (D : DetectorTest C q) : Fintype D.Row := D.instRow

/-- The columns of a detector test form a finite set. -/
instance (D : DetectorTest C q) : Fintype D.Col := D.instCol

/-- The terms of a detector test form a finite set. -/
instance (D : DetectorTest C q) : Fintype D.Term := D.instTerm

/-- README 8.1: the output of `D` at slots `S` on `ι`: the `k`-span, in the maps from the rows to
the tensor power `⨂_i (ι → C)` over `k`, of the vectors `r ↦ Σ_t ⨂_i coeff r j t i • v i` over all
columns `j` and all families `v` with `v i` in the space of `S i` at the tag of `j` at `i`. -/
def output {ι : Type} (D : DetectorTest C q) (S : Pos q → Slot k C ι) :
    Submodule k (D.Row → ⨂[k] _ : Pos q, ι → C) :=
  Submodule.span k {x | ∃ (j : D.Col) (v : Pos q → ι → C),
    (∀ i, v i ∈ (S i).space (D.tag j i)) ∧ x = fun r => ∑ t, ⨂ₜ[k] i, D.coeff r j t i • v i}

/-- README 8.1: the score `rank_D(S) / #ι ^ (q + 1)`, with value `0` for `ι` empty. -/
def score {ι : Type} [Fintype ι] (D : DetectorTest C q) (S : Pos q → Slot k C ι) : ℝ :=
  finrank k (D.output S) / (Fintype.card ι : ℝ) ^ (q + 1)

variable (k) in
/-- README 8.6: the constant `b(D) = 1 + #Col · (2 (dim C + 1)) ^ (q + 1)`. -/
def bound (D : DetectorTest C q) : ℕ :=
  1 + Fintype.card D.Col * (2 * (finrank k C + 1)) ^ (q + 1)

end DetectorTest

/-- README 8.2: a vault over `(k, C, R, I)`: a `k`-algebra map `act : C → R`, a `k`-linear
isomorphism `chart : R ≃ (I → C)`, a slot `vac` on `I`, subspaces `N`, `N⁺` of `R` and an element
`e` of `R`. -/
structure Vault (k C R I : Type) [Field k] [CommRing C] [Algebra k C] [CommRing R]
    [Algebra k R] where
  /-- The action of `C` on `R`. -/
  act : C →ₐ[k] R
  /-- The chart of `R`. -/
  chart : R ≃ₗ[k] (I → C)
  /-- The vacuum slot. -/
  vac : Slot k C I
  /-- The negative space `N`. -/
  N : Submodule k R
  /-- The negative space `N⁺`. -/
  Nplus : Submodule k R
  /-- The idempotent `e`. -/
  e : R

namespace Vault

variable {R I : Type} [CommRing R] [Algebra k R]

/-- README 8.2: the vault is good at `n`. -/
def IsGood [Fintype I] (v : Vault k C R I) (n : ℕ) : Prop :=
  (∀ c x, v.chart (v.act c * x) = c • v.chart x) ∧ v.e * v.e = v.e ∧
    (∀ x ∈ v.N, v.e * x = 0 → x = 0) ∧ (∀ x ∈ v.Nplus, v.e * x = 0 → x = 0) ∧
    (finrank k v.vac.H : ℝ) ≤ finrank k v.N + Fintype.card I / (n : ℝ) ^ 20 ∧
    (finrank k v.vac.Hplus : ℝ) ≤ finrank k v.Nplus + Fintype.card I / (n : ℝ) ^ 20

/-- README 8.2: the vault corrects the matrix `T` on `B'` over `R`: an invertible `S` whose entries
keep the preimage of `vac.V`, with the entries of `S T` sending `N` into the preimage of `vac.H` and
`N⁺` into that of `vac.H⁺`. -/
def Corrects (v : Vault k C R I) {B : Type} [Fintype B] [DecidableEq B] (T : Matrix B B R) :
    Prop :=
  ∃ S : Matrix B B R, IsUnit S ∧ ∀ a b,
    (∀ x, v.chart x ∈ v.vac.V → v.chart (S a b * x) ∈ v.vac.V) ∧
      (∀ x ∈ v.N, v.chart ((S * T) a b * x) ∈ v.vac.H) ∧
        (∀ x ∈ v.Nplus, v.chart ((S * T) a b * x) ∈ v.vac.Hplus)

/-- README 8.2: the vault has gap `δ` at the matrices `T i` on `B'` for the detector test `D`. -/
def HasGap [Fintype I] (v : Vault k C R I) {q : ℕ} (D : DetectorTest C q) (δ : ℝ) {B : Type}
    [Fintype B] [DecidableEq B] (T : Pos q → Matrix B B R) : Prop :=
  ∃ (ι : Type) (_ : Fintype ι) (f : (B → R) ≃ₗ[k] (ι → C)) (S : Pos q → Slot k C ι),
    Fintype.card ι = Fintype.card I * Fintype.card B ∧ (∀ c x, f (v.act c • x) = c • f x) ∧
      (∀ i b x, v.chart x ∈ v.vac.V → f (Pi.single b x) ∈ (S i).V) ∧
      (∀ i b, ∀ x ∈ v.N, f (fun a => T i a b * x) ∈ (S i).H) ∧
      (∀ i b, ∀ x ∈ v.Nplus, f (fun a => T i a b * x) ∈ (S i).Hplus) ∧
      D.score S + δ ≤ D.score fun _ => v.vac

end Vault

/-- README 8.2: the word of the letters `G` at `w : [n²] → ℤ`, the Kronecker product of the
matrices `G (w m)` (Tau Ceti `Matrix.kroneckerPi`). -/
def word {R M : Type} [CommRing R] {n : ℕ} (G : ℤ → Matrix M M R) (w : Fin (n ^ 2) → ℤ) :
    Matrix (Fin (n ^ 2) → M) (Fin (n ^ 2) → M) R :=
  Matrix.kroneckerPi fun m => G (w m)

/-- README 8.2: `G` reads the letters `L` affinely: `G z = u · 1 + Σ_a v a · L z a` for one `u`
and one `v`. -/
def ReadsAffinely {R M Λ : Type} [CommRing R] [Algebra k R] [DecidableEq M] [Fintype Λ]
    (G : ℤ → Matrix M M R) (L : ℤ → Λ → Matrix M M k) : Prop :=
  ∃ (u : R) (v : Λ → R), ∀ z, G z = u • 1 + ∑ a, v a • (L z a).map (algebraMap k R)

/-- README 8.2: a working detector at `(δ, K₀, n, sign)` for `D`: the vault `v` with the letters `G`
over `R` and `L` over `k`. -/
def Works {q : ℕ} (D : DetectorTest C q) (δ : ℝ) (K₀ n : ℕ) (sign : Pos q → ℤ) {R I : Type}
    [CommRing R] [Algebra k R] [Fintype I] (v : Vault k C R I) {M Λ : Type} [Fintype M]
    [DecidableEq M] [Fintype Λ] (G : ℤ → Matrix M M R) (L : ℤ → Λ → Matrix M M k) : Prop :=
  Fintype.card I ≤ n ^ K₀ ∧ v.IsGood n ∧ (∀ z, IsUnit (v.e • G z + (1 - v.e) • 1)) ∧
    ReadsAffinely G L ∧ IsLight K₀ n L ∧
    (∀ w : Fin (n ^ 2) → ℤ, ∑ m, w m = 0 → v.Corrects (word G w)) ∧
    ∀ d : ℤ, d ≠ 0 → |d| < 2 ^ n → ∀ w : Pos q → Fin (n ^ 2) → ℤ,
      (∀ i, ∑ m, w i m = sign i * d) → v.HasGap D δ fun i => word G (w i)

/-- README 8.7(a): let `k` be algebraically closed with the recipe exclusion, `C` a
finite-dimensional commutative `k`-algebra, `D` a detector test over `C`, `δ > 0`, `b = b(D)` and
`α = max(0, 1 - δ / b)`. For a prime `n` large for `(α, 1 + K₀ (q + 1), K₀, q + 1)` with `b ≤ n` and
`b / δ ≤ n ^ 10`, no working detector at `(δ, K₀, n, sign)` exists, for any vault on a finite `I`
and letters on a finite nonempty `M`. -/
theorem not_works_of_isAlgClosed [IsAlgClosed k] (hk : RecipeExclusion k) [FiniteDimensional k C]
    {q : ℕ} (D : DetectorTest C q) {δ : ℝ} (hδ : 0 < δ) {K₀ n : ℕ} (hn : n.Prime)
    (hlarge : IsLarge (max 0 (1 - δ / D.bound k)) (1 + K₀ * (q + 1)) K₀ (q + 1) n)
    (hb : D.bound k ≤ n) (hbδ : (D.bound k : ℝ) / δ ≤ (n : ℝ) ^ 10) (sign : Pos q → ℤ)
    {R I : Type} [CommRing R] [Algebra k R] [Fintype I] (v : Vault k C R I)
    {M Λ : Type} [Fintype M] [DecidableEq M] [Nonempty M] [Fintype Λ] (G : ℤ → Matrix M M R)
    (L : ℤ → Λ → Matrix M M k) : ¬ Works D δ K₀ n sign v G L := by
  sorry

/-- README 8.7(b): if the recipe exclusion holds over the algebraic closure of `k`, then for all
`q`, `c`, `d`, `K₀`, `n₀` and `δ > 0` there is `n ≥ n₀` such that no working detector at
`(δ, K₀, n, sign)` exists over `k`, for any finite-dimensional commutative `k`-algebra `C` of
dimension `d`, detector test over `C` on `Pos q` with `c` columns, sign, vault on a finite `I`, and
letters on a finite nonempty `M`. -/
theorem exists_forall_not_works (hk : RecipeExclusion (AlgebraicClosure k)) (q c d K₀ n₀ : ℕ)
    {δ : ℝ} (hδ : 0 < δ) :
    ∃ n ≥ n₀, ∀ (C : Type) [CommRing C] [Algebra k C] [FiniteDimensional k C],
      finrank k C = d → ∀ D : DetectorTest C q, Fintype.card D.Col = c →
        ∀ (sign : Pos q → ℤ) {R I : Type} [CommRing R] [Algebra k R] [Fintype I]
          (v : Vault k C R I) {M Λ : Type} [Fintype M] [DecidableEq M] [Nonempty M] [Fintype Λ]
          (G : ℤ → Matrix M M R) (L : ℤ → Λ → Matrix M M k), ¬ Works D δ K₀ n sign v G L := by
  sorry

end Detectors

end TauCetiRoadmap.RankTestsAndBlockApproximation
