import Mathlib
import TauCeti.RingTheory.WordSeries.Basic
import TauCeti.RingTheory.WordSeries.Filtration
import TauCeti.RingTheory.WordSeries.PowerSeries
import TauCeti.Combinatorics.Tree.Plane.Address

/-!
# Algebraic and noncommutative generating functions: target signatures

These signatures are suggested forms, not an exhaustive checklist. `README.md` is the definitive
specification; discharging these statements finishes neither a layer nor the roadmap.

Stated here, against the pinned Mathlib and Tau Ceti, each with `sorry`: the coding of plane
`S`-trees by Łukasiewicz words, paths below the diagonal and bracketings (§§1.1–1.2); the
functional equations of the bivariate tree series and of the series by leaves (§1.3); the count of `S`-dissections of a
polygon and of all dissections (§1.4); the walk generating functions (§2.1); units and the geometric series of word series
(§3.1); polynomials, support, characteristic series and the Hadamard product of word series
(§3.2); the abelianization (§3.3); rational series (§3.4); linear representations and recognizable
series with the Hankel criterion (§3.5); triangular systems, Schützenberger's theorem with its
finite-alphabet hypothesis, the infinite-alphabet counterexample and the characteristic series of
regular languages (§3.6); proper algebraic systems and algebraic series (§§4.1–4.2), Stanley's
rational and algebraic languages (§4.2), the free-group identity language (§4.3), the Jacobian
criterion (§4.4), the abelianization of algebraic series (§4.5) and rational ⊙ algebraic (§4.6);
the specialization at `1` of an algebraic series (§5.1), Laurent specialization (§5.2), Theorem
6.7.1 (§5.3), Corollary 6.7.2 and the diagonal as a noncommutative diagonal (§5.4).

Not stated here: the step sequences of §1.1 and the dissection tree of §1.4 (the README specifies
both maps; for §1.4 this file states the equality of cardinalities they induce); the inverse maps
of §§1.1–1.2; the side count of §1.4; the subalgebra `WordSeries.algebraicSubalgebra` of
§4.2 (its closure properties are stated).

Copies: `PlaneTree.degrees`, `lukasiewiczPath` and `IsForestCode` are copies of the definitions
of BienaymeGaltonWatsonTrees §2.1, written for Tau Ceti's labelled `TauCeti.PlaneTree`;
`Polygon.IsDiagonal` and `Polygon.Crosses` are verbatim copies of
SymbolicMethodAndCombinatorialClasses §6.1; `Sequences.IsRational` and `MvPowerSeries.IsRational`
are verbatim copies of ClassicalArithmeticCompletion §2.26 and HadamardProductsAndDFiniteSeries
§2.3. Definitions carry no `sorry`.
-/

noncomputable section

open scoped Polynomial PowerSeries LaurentSeries RatFunc

namespace TauCetiRoadmap.NoncommutativeRationalAndAlgebraicSeries

open Classical Matrix

/-! ## Layer 1: plane `S`-trees and Catalan families -/

namespace PlaneTree

variable {α : Type*}

mutual
/-- Copy of BienaymeGaltonWatsonTrees §2.1: the numbers of children in depth-first order. -/
def degrees : TauCeti.PlaneTree α → List ℕ
  | .node _ ts => ts.length :: forestDegrees ts
/-- Copy of BienaymeGaltonWatsonTrees §2.1: the depth-first numbers of children of a forest. -/
def forestDegrees : List (TauCeti.PlaneTree α) → List ℕ
  | [] => []
  | t :: ts => degrees t ++ forestDegrees ts
end

/-- 1.1: the number of leaves (vertices with no children). -/
def leafCount (t : TauCeti.PlaneTree α) : ℕ :=
  t.vertices.countP fun u => t.degreeAt u = 0

/-- 1.1: a plane `S`-tree: every vertex with children has its number of children in `S`.
Whether `0 ∈ S` is irrelevant. -/
def IsSTree (S : Set ℕ) (t : TauCeti.PlaneTree α) : Prop :=
  ∀ u ∈ t.vertices, t.degreeAt u = 0 ∨ t.degreeAt u ∈ S

/-- 1.1: the plane `S`-trees with `n` vertices and `m` leaves (Stanley's `T_S(m, n)` counts
them; note the order of the arguments). -/
def sTrees (S : Set ℕ) (n m : ℕ) : Set (TauCeti.PlaneTree Unit) :=
  {t | IsSTree S t ∧ t.size = n ∧ leafCount t = m}

end PlaneTree

/-- Copy of BienaymeGaltonWatsonTrees §2.1: `W_k = ∑_{i < k} (w_i - 1)`. -/
def lukasiewiczPath (w : List ℕ) (k : ℕ) : ℤ :=
  ((w.take k).map fun a ↦ (a : ℤ) - 1).sum

/-- Copy of BienaymeGaltonWatsonTrees §2.1. -/
def IsForestCode (r : ℕ) (w : List ℕ) : Prop :=
  (∀ k : ℕ, k < w.length → -(r : ℤ) < lukasiewiczPath w k) ∧ lukasiewiczPath w w.length = -(r : ℤ)

/-- 1.1: Łukasiewicz words of `S`-trees with `n` vertices and `m` leaves. -/
def sCodes (S : Set ℕ) (n m : ℕ) : Set (List ℕ) :=
  {w | IsForestCode 1 w ∧ w.length = n ∧ w.count 0 = m ∧ ∀ k ∈ w, k = 0 ∨ k ∈ S}

/-- 1.1: lattice paths from `(0, 0)` to `(m - 1, m - 1)` with `n - 1` steps `(0, 1)` or
`(k - 1, 0)`, `k ∈ S`, `k ≥ 1`, never above the diagonal. -/
def diagPaths (S : Set ℕ) (n m : ℕ) : Set (List (ℕ × ℕ)) :=
  {p | p.length + 1 = n ∧ (∀ s ∈ p, s = (0, 1) ∨ ∃ k ∈ S, 1 ≤ k ∧ s = (k - 1, 0)) ∧
    p.sum = (m - 1, m - 1) ∧ ∀ j ≤ p.length, ((p.take j).sum).2 ≤ ((p.take j).sum).1}

/-- 1.1: the step map from Łukasiewicz words to paths below the diagonal. -/
def codeToDiagPath (w : List ℕ) : List (ℕ × ℕ) :=
  w.dropLast.map fun k => if k = 0 then (0, 1) else (k - 1, 0)

/-- 1.1: finitely many plane trees have `n` vertices. -/
theorem finite_setOf_size_eq (n : ℕ) : {t : TauCeti.PlaneTree Unit | t.size = n}.Finite := by
  sorry

/-- 1.1, Proposition 6.2.1 (i)–(ii): the Łukasiewicz word is a bijection from `S`-trees onto
`S`-words. -/
theorem bijOn_degrees_sTrees (S : Set ℕ) (n m : ℕ) :
    Set.BijOn PlaneTree.degrees (PlaneTree.sTrees S n m) (sCodes S n m) := by
  sorry

/-- 1.1, Proposition 6.2.1 (iv)–(v): Łukasiewicz words and paths below the diagonal. -/
theorem bijOn_codeToDiagPath (S : Set ℕ) {n m : ℕ} (hn : 1 ≤ n) (hm : 1 ≤ m) :
    Set.BijOn codeToDiagPath (sCodes S n m) (diagPaths S n m) := by
  sorry

/-- 1.2: the three letters of bracketings. -/
inductive Bracket
  | x
  | lp
  | rp
  deriving DecidableEq

/-- 1.2: `S`-bracketings: the letter `x`, and `( W₁ ⋯ W_k )` for `k ∈ S`, `k ≥ 1`. -/
inductive IsSBracketing (S : Set ℕ) : List Bracket → Prop
  | letter : IsSBracketing S [.x]
  | node (ws : List (List Bracket)) (hk : ws.length ∈ S) (hne : ws ≠ [])
      (h : ∀ w ∈ ws, IsSBracketing S w) : IsSBracketing S (.lp :: ws.flatten ++ [.rp])

namespace PlaneTree

variable {α : Type*}

mutual
/-- 1.2: the bracketing of a plane tree: `x` at a leaf, parentheses around the children. -/
def bracketing : TauCeti.PlaneTree α → List Bracket
  | .node _ [] => [.x]
  | .node _ (t :: ts) => .lp :: forestBracketing (t :: ts) ++ [.rp]
/-- 1.2: the concatenated bracketings of a forest. -/
def forestBracketing : List (TauCeti.PlaneTree α) → List Bracket
  | [] => []
  | t :: ts => bracketing t ++ forestBracketing ts
end

end PlaneTree

/-- 1.2: unique readability of concatenations of `S`-bracketings. -/
theorem eq_of_flatten_eq_of_isSBracketing (S : Set ℕ) {ws ws' : List (List Bracket)}
    (h : ∀ w ∈ ws, IsSBracketing S w) (h' : ∀ w ∈ ws', IsSBracketing S w)
    (heq : ws.flatten = ws'.flatten) : ws = ws' := by
  sorry

/-- 1.2, Proposition 6.2.1 (iii): bracketing is a bijection from `S`-trees with `n` vertices and
`m` leaves onto `S`-bracketings with `m` letters `x` and `n - m` opening parentheses. -/
theorem bijOn_bracketing_sTrees (S : Set ℕ) (n m : ℕ) :
    Set.BijOn PlaneTree.bracketing (PlaneTree.sTrees S n m)
      {w | IsSBracketing S w ∧ w.count .x = m ∧ w.count .lp = n - m} := by
  sorry

/-- 1.3: the bivariate series `∑ T_S(m, n) tᵐ xⁿ`, `t` the polynomial variable. -/
def sTreeSeries (R : Type*) [CommRing R] (S : Set ℕ) : PowerSeries R[X] :=
  PowerSeries.mk fun n =>
    ∑ m ∈ Finset.range (n + 1), (Nat.card (PlaneTree.sTrees S n m) : R[X]) * Polynomial.X ^ m

/-- 1.3: `P_S(y) = ∑_{k ∈ S, k ≥ 1} yᵏ`. -/
def stepPowerSeries (R : Type*) [CommRing R] (S : Set ℕ) : PowerSeries R :=
  PowerSeries.mk fun k => if k ∈ S ∧ k ≠ 0 then 1 else 0

/-- 1.3, Proposition 6.2.4, (6.15): `u = t x + x P_S(u)`. -/
theorem sTreeSeries_eq (R : Type*) [CommRing R] (S : Set ℕ) :
    sTreeSeries R S = PowerSeries.X * (PowerSeries.C Polynomial.X +
      (stepPowerSeries R[X] S).subst (sTreeSeries R S)) := by
  sorry

/-- 1.3: for `S ⊆ {2, 3, …}`, the series `∑ₘ #{S-trees with m leaves} tᵐ`. -/
def sTreeLeafSeries (R : Type*) [CommRing R] (S : Set ℕ) : PowerSeries R :=
  PowerSeries.mk fun m =>
    (Nat.card {t : TauCeti.PlaneTree Unit // PlaneTree.IsSTree S t ∧ PlaneTree.leafCount t = m} : R)

/-- 1.3: `v = t + P_S(v)` for `S ⊆ {2, 3, …}`. -/
theorem sTreeLeafSeries_eq (R : Type*) [CommRing R] (S : Set ℕ) (hS : ∀ k ∈ S, 2 ≤ k) :
    sTreeLeafSeries R S = PowerSeries.X + (stepPowerSeries R S).subst (sTreeLeafSeries R S) := by
  sorry

/-- Verbatim copy of SymbolicMethodAndCombinatorialClasses §6.1. -/
def Polygon.IsDiagonal (N : ℕ) (d : Fin N × Fin N) : Prop :=
  d.1.val + 2 ≤ d.2.val ∧ ¬(d.1.val = 0 ∧ d.2.val + 1 = N)

/-- Verbatim copy of SymbolicMethodAndCombinatorialClasses §6.1. -/
def Polygon.Crosses {N : ℕ} (d e : Fin N × Fin N) : Prop :=
  (d.1 < e.1 ∧ e.1 < d.2 ∧ d.2 < e.2) ∨ (e.1 < d.1 ∧ d.1 < e.2 ∧ e.2 < d.2)

/-- 1.4: a dissection: a set of pairwise noncrossing diagonals. -/
def Polygon.IsDissection (N : ℕ) (D : Finset (Fin N × Fin N)) : Prop :=
  (∀ d ∈ D, Polygon.IsDiagonal N d) ∧ ∀ d ∈ D, ∀ e ∈ D, ¬Polygon.Crosses d e

/-- 1.4: the number of sides of the region directly below the chord `c`: the vertices between
the endpoints of `c` that no other chord of `D` under `c` hides. -/
def Polygon.regionSides {N : ℕ} (D : Finset (Fin N × Fin N)) (c : Fin N × Fin N) : ℕ :=
  (Finset.univ.filter fun v : Fin N => c.1 ≤ v ∧ v ≤ c.2 ∧
    ¬∃ d ∈ D, d ≠ c ∧ c.1 ≤ d.1 ∧ d.2 ≤ c.2 ∧ d.1 < v ∧ v < d.2).card

/-- 1.4: the root side `(0, N - 1)` of the `(n + 3)`-gon. -/
def Polygon.rootSide (n : ℕ) : Fin (n + 3) × Fin (n + 3) := (0, Fin.last _)

/-- 1.4: an `S`-dissection: every region has `k + 1` sides with `k ∈ S`. -/
def Polygon.IsSDissection (S : Set ℕ) (n : ℕ) (D : Finset (Fin (n + 3) × Fin (n + 3))) :
    Prop :=
  Polygon.IsDissection (n + 3) D ∧
    ∀ c ∈ insert (Polygon.rootSide n) D, Polygon.regionSides D c - 1 ∈ S

/-- 1.4, Proposition 6.2.1 (vi) for `S ⊆ {2, 3, …}`: `S`-dissections of the `(n + 3)`-gon into
`r` regions are equinumerous with `S`-trees with `n + 2` leaves and `r` internal vertices. -/
theorem card_sDissections (S : Set ℕ) (hS : ∀ k ∈ S, 2 ≤ k) (n r : ℕ) :
    Nat.card {D // Polygon.IsSDissection S n D ∧ D.card + 1 = r} =
      Nat.card (PlaneTree.sTrees S (n + 2 + r) (n + 2)) := by
  sorry

/-- 1.4: the convex `(n + 3)`-gon has `smallSchroder (n + 2)` dissections. -/
theorem card_dissections (n : ℕ) :
    Nat.card {D // Polygon.IsDissection (n + 3) D} = Nat.smallSchroder (n + 2) := by
  sorry

/-! ## Layer 2: walks with a set of steps -/

section Walks

variable {σ : Type*}

/-- 2.1: walks of length `l` with steps in `S` from `0` to `a`. -/
def walks (S : Set (σ →₀ ℕ)) (l : ℕ) (a : σ →₀ ℕ) : Set (Fin l → σ →₀ ℕ) :=
  {w | (∀ i, w i ∈ S) ∧ ∑ i, w i = a}

/-- 2.1: there are finitely many walks of a given length and endpoint. -/
theorem finite_walks (S : Set (σ →₀ ℕ)) (l : ℕ) (a : σ →₀ ℕ) : (walks S l a).Finite := by
  sorry

/-- 2.1: the step series `∑_{s ∈ S} xˢ`. -/
def stepSeries (R : Type*) [CommRing R] (S : Set (σ →₀ ℕ)) : MvPowerSeries σ R :=
  fun a => if a ∈ S then 1 else 0

/-- 2.1: `F_S = ∑_{l, a} N_S(a; l) xᵃ zˡ`, with `z` the outer variable. -/
def walkSeries (R : Type*) [CommRing R] (S : Set (σ →₀ ℕ)) : PowerSeries (MvPowerSeries σ R) :=
  PowerSeries.mk fun l => fun a => (Nat.card (walks S l a) : R)

/-- 2.1, Proposition 6.3.7: `F_S = 1/(1 - z ∑_{s ∈ S} xˢ)`. -/
theorem walkSeries_mul (R : Type*) [CommRing R] (S : Set (σ →₀ ℕ)) :
    walkSeries R S * (1 - PowerSeries.X * PowerSeries.C (stepSeries R S)) = 1 := by
  sorry

/-- 2.1: `G_S = ∑_a N_S(a) xᵃ`, all lengths together. -/
def totalWalkSeries (R : Type*) [CommRing R] (S : Set (σ →₀ ℕ)) : MvPowerSeries σ R :=
  fun a => (Nat.card (Σ l, walks S l a) : R)

/-- 2.1, Proposition 6.3.7: for `0 ∉ S`, `G_S = 1/(1 - ∑_{s ∈ S} xˢ)`. -/
theorem totalWalkSeries_mul (R : Type*) [CommRing R] (S : Set (σ →₀ ℕ)) (h0 : 0 ∉ S) :
    totalWalkSeries R S * (1 - stepSeries R S) = 1 := by
  sorry

end Walks

/-! ## Layer 3: noncommutative series -/

namespace WordSeries

open TauCeti TauCeti.WordSeries

variable {ι R : Type*}

/-- 3.1: a word series is a unit exactly when its constant coefficient is. -/
theorem isUnit_iff_isUnit_constantCoeff [Ring R] {f : TauCeti.WordSeries ι R} :
    IsUnit f ↔ IsUnit (constantCoeff f) := by
  sorry

/-- 3.1: the geometric series: `(1 - f)⁻¹ = ∑ fⁿ` for `f` without constant term. -/
theorem inverse_one_sub [Ring R] {f : TauCeti.WordSeries ι R} (hf : constantCoeff f = 0) :
    Ring.inverse (1 - f) =
      mk fun w => ∑ n ∈ Finset.range (w.toList.length + 1), coeff w (f ^ n) := by
  sorry

/-- 3.2: noncommutative polynomials as word series. -/
def ofFreeAlgebra (R ι : Type*) [CommSemiring R] :
    FreeAlgebra R ι →ₐ[R] TauCeti.WordSeries ι R :=
  FreeAlgebra.lift R TauCeti.WordSeries.X

/-- 3.2: the coefficients of a polynomial are its coordinates in the word basis. -/
theorem coeff_ofFreeAlgebra [CommSemiring R] (p : FreeAlgebra R ι) (w : FreeMonoid ι) :
    coeff w (ofFreeAlgebra R ι p) = (FreeAlgebra.basisFreeMonoid R ι).repr p w := by
  sorry

/-- 3.2: the polynomials are the word series of finite support. -/
theorem mem_range_ofFreeAlgebra_iff [CommSemiring R] {f : TauCeti.WordSeries ι R} :
    f ∈ (ofFreeAlgebra R ι).range ↔ (Function.support fun w => coeff w f).Finite := by
  sorry

/-- 3.2: the support, a language. -/
def support [Zero R] (f : TauCeti.WordSeries ι R) : Language ι :=
  ({l | coeff (FreeMonoid.ofList l) f ≠ 0} : Set (List ι))

/-- 3.2: the characteristic series of a language. -/
def ofLanguage (R : Type*) [Zero R] [One R] (L : Language ι) : TauCeti.WordSeries ι R :=
  mk fun w => if w.toList ∈ L then 1 else 0

/-- 3.2: the Hadamard product of word series. -/
def hadamard [Mul R] (f g : TauCeti.WordSeries ι R) : TauCeti.WordSeries ι R :=
  mk fun w => coeff w f * coeff w g

/-- 3.2: the Hadamard product of characteristic series is the characteristic series of the
intersection. -/
theorem hadamard_ofLanguage [Semiring R] (L M : Language ι) :
    hadamard (ofLanguage R L) (ofLanguage R M) = ofLanguage R (L ⊓ M) := by
  sorry

/-- 3.3: the content of a word: the number of occurrences of each letter. -/
def content (ι : Type*) : FreeMonoid ι →* Multiplicative (ι →₀ ℕ) :=
  FreeMonoid.lift fun i => Multiplicative.ofAdd (Finsupp.single i 1)

/-- 3.3: the abelianization: the coefficient of `xⁿ` is the sum of the coefficients of the words
of content `n`. -/
def abelianize [CommSemiring R] (f : TauCeti.WordSeries ι R) : MvPowerSeries ι R :=
  fun n => ∑ᶠ (w : FreeMonoid ι) (_ : content ι w = Multiplicative.ofAdd n), coeff w f

/-- 3.3: the abelianization is an `R`-algebra homomorphism sending each letter to its
variable. -/
theorem exists_algHom_abelianize [CommSemiring R] :
    ∃ φ : TauCeti.WordSeries ι R →ₐ[R] MvPowerSeries ι R,
      (∀ f, φ f = abelianize f) ∧ ∀ i, φ (TauCeti.WordSeries.X i) = MvPowerSeries.X i := by
  sorry

/-- 3.3: the abelianization of a polynomial is the commutative image of the polynomial. -/
theorem abelianize_ofFreeAlgebra [CommSemiring R] (p : FreeAlgebra R ι) :
    abelianize (ofFreeAlgebra R ι p) =
      ((FreeAlgebra.lift R (MvPolynomial.X : ι → MvPolynomial ι R) p : MvPolynomial ι R) :
        MvPowerSeries ι R) := by
  sorry

/-- 3.3: the abelianization commutes with inverses. -/
theorem abelianize_inverse [CommRing R] (f : TauCeti.WordSeries ι R) :
    abelianize (Ring.inverse f) = Ring.inverse (abelianize f) := by
  sorry

/-- 3.4: the rational series: the smallest subalgebra containing the polynomials and closed
under inverses (Mathlib's `Ring.inverse`, `0` off the units). -/
def rationalSubalgebra (R ι : Type*) [CommRing R] : Subalgebra R (TauCeti.WordSeries ι R) :=
  sInf {A | (ofFreeAlgebra R ι).range ≤ A ∧ ∀ f ∈ A, Ring.inverse f ∈ A}

/-- 3.4: rationality of a word series. -/
def IsRational [CommRing R] (f : TauCeti.WordSeries ι R) : Prop :=
  f ∈ rationalSubalgebra R ι

/-- 3.4: the rational series are generated by the letters under the algebra operations and
inverses. -/
theorem rationalSubalgebra_eq [CommRing R] :
    rationalSubalgebra R ι =
      sInf {A | (∀ i, TauCeti.WordSeries.X i ∈ A) ∧ ∀ f ∈ A, Ring.inverse f ∈ A} := by
  sorry

/-- 3.4: a rational series involves finitely many letters. -/
theorem IsRational.exists_finset [CommRing R] {f : TauCeti.WordSeries ι R} (hf : IsRational f) :
    ∃ s : Finset ι, ∀ w, coeff w f ≠ 0 → ∀ i ∈ w.toList, i ∈ s := by
  sorry

/-- Verbatim copy of HadamardProductsAndDFiniteSeries §2.3. -/
def MvIsRational {σ K : Type*} [Field K] (F : MvPowerSeries σ K) : Prop :=
  ∃ P Q : MvPolynomial σ K, Q ≠ 0 ∧ (Q : MvPowerSeries σ K) * F = P

/-- Verbatim copy of `Sequences.IsRational` of ClassicalArithmeticCompletion §2.26. -/
def SequencesIsRational {K : Type*} [Field K] (f : PowerSeries K) : Prop :=
  ∃ P Q : Polynomial K, Q.coeff 0 ≠ 0 ∧ f * (Q : PowerSeries K) = (P : PowerSeries K)

/-- 3.4: over a field, the abelianization of a rational series is rational. -/
theorem IsRational.abelianize {K : Type*} [Field K] {f : TauCeti.WordSeries ι K}
    (hf : IsRational f) : MvIsRational (abelianize f) := by
  sorry

/-- 3.4: over one letter, rationality is that of the power series. -/
theorem isRational_powerSeriesEquiv_iff {K : Type*} [Field K] [Unique ι] (g : PowerSeries K) :
    IsRational (powerSeriesEquiv (ι := ι) g) ↔ SequencesIsRational g := by
  sorry

/-- 3.5: a linear representation with a finite type of states. -/
structure LinearRepresentation (ι R σ : Type*) [Semiring R] [Fintype σ] [DecidableEq σ] where
  /-- the transition matrices -/
  μ : FreeMonoid ι →* Matrix σ σ R
  /-- the initial row vector -/
  row : σ → R
  /-- the final column vector -/
  col : σ → R

/-- 3.5: the series `∑_w (λ μ(w) γ) w` of a representation. -/
def LinearRepresentation.toSeries {σ : Type*} [CommSemiring R] [Fintype σ] [DecidableEq σ]
    (L : LinearRepresentation ι R σ) : TauCeti.WordSeries ι R :=
  TauCeti.WordSeries.mk fun w => L.row ⬝ᵥ (L.μ w *ᵥ L.col)

/-- 3.5: recognizable series: those of some linear representation. -/
def IsRecognizable [CommRing R] (f : TauCeti.WordSeries ι R) : Prop :=
  ∃ (σ : Type) (_ : Fintype σ) (_ : DecidableEq σ) (L : LinearRepresentation ι R σ),
    L.toSeries = f

/-- 3.5: Stanley's Definition 6.5.3 only constrains the nonempty words. -/
theorem isRecognizable_iff_forall_ne_one [CommRing R] {f : TauCeti.WordSeries ι R} :
    IsRecognizable f ↔ ∃ (σ : Type) (_ : Fintype σ) (_ : DecidableEq σ)
      (L : LinearRepresentation ι R σ), ∀ w ≠ 1, coeff w L.toSeries = coeff w f := by
  sorry

/-- 3.5: recognizable series form a subalgebra. -/
theorem IsRecognizable.mul [CommRing R] {f g : TauCeti.WordSeries ι R} (hf : IsRecognizable f)
    (hg : IsRecognizable g) : IsRecognizable (f * g) := by
  sorry

/-- 3.5: inverses of recognizable series are recognizable. -/
theorem IsRecognizable.inverse [CommRing R] {f : TauCeti.WordSeries ι R} (hf : IsRecognizable f) :
    IsRecognizable (Ring.inverse f) := by
  sorry

/-- 3.5: Hadamard products of recognizable series are recognizable. -/
theorem IsRecognizable.hadamard [CommRing R] {f g : TauCeti.WordSeries ι R}
    (hf : IsRecognizable f) (hg : IsRecognizable g) : IsRecognizable (hadamard f g) := by
  sorry

/-- 3.5: the left quotient `u⁻¹ f`, with coefficients `v ↦ ⟨f, u v⟩`. -/
def leftQuotient [Zero R] (u : FreeMonoid ι) (f : TauCeti.WordSeries ι R) :
    TauCeti.WordSeries ι R :=
  mk fun v => coeff (u * v) f

/-- 3.5: over a field, recognizable means finitely many independent left quotients (finite
Hankel rank). -/
theorem isRecognizable_iff_finiteDimensional {K : Type*} [Field K]
    {f : TauCeti.WordSeries ι K} :
    IsRecognizable f ↔
      FiniteDimensional K (Submodule.span K (Set.range fun u => leftQuotient u f)) := by
  sorry

/-- 3.6, Lemma 6.5.6: triangular systems with proper rational coefficients have rational
solutions. -/
theorem isRational_of_linear_system [CommRing R] {n : Type*} [Fintype n] [DecidableEq n]
    (c : n → n → TauCeti.WordSeries ι R) (d B : n → TauCeti.WordSeries ι R)
    (hc : ∀ i j, IsRational (c i j) ∧ constantCoeff (c i j) = 0) (hd : ∀ i, IsRational (d i))
    (hB : ∀ i, ∑ j, B j * ((if i = j then 1 else 0) + c i j) = d i) (j : n) :
    IsRational (B j) := by
  sorry

/-- 3.6, Lemma 6.5.6: uniqueness of the solution. -/
theorem linear_system_unique [CommRing R] {n : Type*} [Fintype n] [DecidableEq n]
    (c : n → n → TauCeti.WordSeries ι R) (d B B' : n → TauCeti.WordSeries ι R)
    (hc : ∀ i j, constantCoeff (c i j) = 0)
    (hB : ∀ i, ∑ j, B j * ((if i = j then 1 else 0) + c i j) = d i)
    (hB' : ∀ i, ∑ j, B' j * ((if i = j then 1 else 0) + c i j) = d i) : B = B' := by
  sorry

/-- 3.6: rational series are recognizable, over every alphabet. -/
theorem IsRational.isRecognizable [CommRing R] {f : TauCeti.WordSeries ι R}
    (hf : IsRational f) : IsRecognizable f := by
  sorry

/-- 3.6, **Schützenberger's theorem** (Theorem 6.5.7) over a finite alphabet. -/
theorem isRational_iff_isRecognizable [CommRing R] [Finite ι] {f : TauCeti.WordSeries ι R} :
    IsRational f ↔ IsRecognizable f := by
  sorry

/-- 3.6: over an infinite alphabet, `∑_i xᵢ` is recognizable but not rational. -/
theorem isRecognizable_and_not_isRational_sum_X [CommRing R] [Nontrivial R] [Infinite ι] :
    IsRecognizable (mk fun w : FreeMonoid ι => if w.toList.length = 1 then (1 : R) else 0) ∧
      ¬IsRational (mk fun w : FreeMonoid ι => if w.toList.length = 1 then (1 : R) else 0) := by
  sorry

/-- 3.6: Hadamard products of rational series are rational. -/
theorem IsRational.hadamard [CommRing R] [Finite ι] {f g : TauCeti.WordSeries ι R}
    (hf : IsRational f) (hg : IsRational g) : IsRational (hadamard f g) := by
  sorry

/-- 3.6: the characteristic series of a regular language is rational. -/
theorem isRational_ofLanguage_of_isRegular [CommRing R] [Finite ι] {L : Language ι}
    (hL : L.IsRegular) : IsRational (ofLanguage R L) := by
  sorry

/-! ## Layer 4: algebraic noncommutative series -/

/-- 4.1: the coefficient of a word in a noncommutative polynomial. -/
def polyCoeff [CommSemiring R] {α : Type*} (p : FreeAlgebra R α) (w : FreeMonoid α) : R :=
  (FreeAlgebra.basisFreeMonoid R α).repr p w

/-- 4.1: a proper algebraic system `zᵢ = pᵢ(x, z)`: no constant terms and no terms `c zⱼ`. -/
def IsProperSystem [CommSemiring R] {κ : Type*} (p : κ → FreeAlgebra R (ι ⊕ κ)) : Prop :=
  ∀ i, polyCoeff (p i) 1 = 0 ∧ ∀ j, polyCoeff (p i) (FreeMonoid.of (Sum.inr j)) = 0

/-- 4.1: substitution of series for the unknowns. -/
def substSystem [CommSemiring R] {κ : Type*} (r : κ → TauCeti.WordSeries ι R) :
    FreeAlgebra R (ι ⊕ κ) →ₐ[R] TauCeti.WordSeries ι R :=
  FreeAlgebra.lift R (Sum.elim TauCeti.WordSeries.X r)

/-- 4.1: a (strong) solution: components without constant term satisfying the system. -/
def IsSolution [CommSemiring R] {κ : Type*} (p : κ → FreeAlgebra R (ι ⊕ κ))
    (r : κ → TauCeti.WordSeries ι R) : Prop :=
  ∀ i, constantCoeff (r i) = 0 ∧ r i = substSystem r (p i)

/-- 4.1, Proposition 6.6.3: a proper system has exactly one solution, for any set of unknowns. -/
theorem existsUnique_isSolution [CommRing R] {κ : Type*} {p : κ → FreeAlgebra R (ι ⊕ κ)}
    (hp : IsProperSystem p) : ∃! r, IsSolution p r := by
  sorry

/-- 4.2: algebraic series: `f - f(1)` is a component of a proper system with finitely many
unknowns. -/
def IsAlgebraicSeries [CommRing R] (f : TauCeti.WordSeries ι R) : Prop :=
  ∃ (κ : Type) (_ : Finite κ) (p : κ → FreeAlgebra R (ι ⊕ κ)) (r : κ → TauCeti.WordSeries ι R)
    (i : κ), IsProperSystem p ∧ IsSolution p r ∧ r i = f - C (constantCoeff f)

/-- 4.2: algebraic series are closed under products. -/
theorem IsAlgebraicSeries.mul [CommRing R] {f g : TauCeti.WordSeries ι R}
    (hf : IsAlgebraicSeries f) (hg : IsAlgebraicSeries g) : IsAlgebraicSeries (f * g) := by
  sorry

/-- 4.2: algebraic series are closed under inverses. -/
theorem IsAlgebraicSeries.inverse [CommRing R] {f : TauCeti.WordSeries ι R}
    (hf : IsAlgebraicSeries f) : IsAlgebraicSeries (Ring.inverse f) := by
  sorry

/-- 4.2: rational series are algebraic. -/
theorem IsRational.isAlgebraicSeries [CommRing R] {f : TauCeti.WordSeries ι R}
    (hf : IsRational f) : IsAlgebraicSeries f := by
  sorry

end WordSeries

/-- 3.6: Stanley's rational languages over `R`: supports of rational series. This is not
Mathlib's `Language.IsRegular`. -/
def Language.IsRationalSupport (R : Type*) [CommRing R] {ι : Type*} (L : Language ι) : Prop :=
  ∃ f : TauCeti.WordSeries ι R, WordSeries.IsRational f ∧ WordSeries.support f = L

/-- 4.2: Stanley's algebraic languages over `R`: supports of algebraic series. This is not
Mathlib's `Language.IsContextFree`. -/
def Language.IsAlgebraicSupport (R : Type*) [CommRing R] {ι : Type*} (L : Language ι) : Prop :=
  ∃ f : TauCeti.WordSeries ι R, WordSeries.IsAlgebraicSeries f ∧ WordSeries.support f = L

/-- 3.6: the words in `true`, `false` with unequal numbers of the two letters. -/
def unequalCounts : Language Bool :=
  ({l | l.count true ≠ l.count false} : Set (List Bool))

/-- 3.6: over `ℚ`, `{w : |w|ₐ ≠ |w|_b}` is a rational language in Stanley's sense but is not
regular. -/
theorem isRationalSupport_and_not_isRegular :
    Language.IsRationalSupport ℚ unequalCounts ∧ ¬unequalCounts.IsRegular := by
  sorry

/-- 4.3: `xₐ ↦ a`, `yₐ ↦ a⁻¹`. -/
def toFreeGroup (A : Type*) : FreeMonoid (A ⊕ A) →* FreeGroup A :=
  FreeMonoid.lift (Sum.elim FreeGroup.of fun a => (FreeGroup.of a)⁻¹)

/-- 4.3: the words reducing to the identity of the free group. -/
def freeGroupIdentityLanguage (A : Type*) : Language (A ⊕ A) :=
  ({l | toFreeGroup A (FreeMonoid.ofList l) = 1} : Set (List (A ⊕ A)))

/-- 4.3, Example 6.6.8: the characteristic series of the identity language is algebraic. -/
theorem isAlgebraicSeries_ofLanguage_freeGroupIdentityLanguage (R : Type*) [CommRing R]
    (A : Type*) [Finite A] :
    WordSeries.IsAlgebraicSeries (WordSeries.ofLanguage R (freeGroupIdentityLanguage A)) := by
  sorry

/-- 4.4, **the Jacobian criterion** (Lemma 6.6.9): a common zero of `n` polynomials in `n`
variables with nonzero Jacobian determinant has separable algebraic coordinates. -/
theorem isSeparable_of_aeval_eq_zero_of_det_ne_zero {F L : Type*} [Field F] [Field L]
    [Algebra F L] {n : Type*} [Fintype n] [DecidableEq n] (f : n → MvPolynomial n F)
    (a : n → L) (hf : ∀ i, MvPolynomial.aeval a (f i) = 0)
    (hdet : (Matrix.of fun i j => MvPolynomial.aeval a (MvPolynomial.pderiv j (f i))).det ≠ 0)
    (i : n) : IsSeparable F (a i) := by
  sorry

/-- 4.5, Theorem 6.6.10: the abelianization of an algebraic series is algebraic. -/
theorem isAlgebraic_abelianize {K ι : Type*} [Field K] [Fintype ι]
    {f : TauCeti.WordSeries ι K} (hf : WordSeries.IsAlgebraicSeries f) :
    IsAlgebraic (MvPolynomial ι K) (WordSeries.abelianize f) := by
  sorry

/-- 4.6, Proposition 6.6.12: rational ⊙ algebraic is algebraic. -/
theorem isAlgebraicSeries_hadamard {R ι : Type*} [CommRing R] {f g : TauCeti.WordSeries ι R}
    (hf : WordSeries.IsRational f) (hg : WordSeries.IsAlgebraicSeries g) :
    WordSeries.IsAlgebraicSeries (WordSeries.hadamard f g) := by
  sorry

/-! ## Layer 5: specialization and noncommutative diagonals -/

/-- 5.1: `y(1, …, 1)` is well defined and equals `z`: the coefficients of `y`, read in `K⸨X⸩`,
form a summable family with sum `z`. -/
def HasSumAtOne {σ K : Type*} [Field K] (y : MvPowerSeries σ (RatFunc K)) (z : K⸨X⸩) : Prop :=
  ∃ s : HahnSeries.SummableFamily ℤ K (σ →₀ ℕ),
    (∀ a, s a = ((MvPowerSeries.coeff a y : RatFunc K) : K⸨X⸩)) ∧ s.hsum = z

/-- 5.1, Proposition 6.1.12: specializing an algebraic series at `1` gives an algebraic
Laurent series. -/
theorem isAlgebraic_of_hasSumAtOne {σ K : Type*} [Field K] [Fintype σ]
    {y : MvPowerSeries σ (RatFunc K)} {z : K⸨X⸩}
    (hy : IsAlgebraic (MvPolynomial σ (RatFunc K)) y) (h : HasSumAtOne y z) :
    IsAlgebraic (RatFunc K) z := by
  sorry

/-- 5.2: the coefficient of the free-group element `u` in `S(X, X⁻¹)` is defined and equals
`z`. -/
def HasLaurentCoeff {A K : Type*} [Field K] (S : TauCeti.WordSeries (A ⊕ A) (RatFunc K))
    (u : FreeGroup A) (z : K⸨X⸩) : Prop :=
  ∃ s : HahnSeries.SummableFamily ℤ K {w : FreeMonoid (A ⊕ A) // toFreeGroup A w = u},
    (∀ w, s w = ((TauCeti.WordSeries.coeff w.1 S : RatFunc K) : K⸨X⸩)) ∧ s.hsum = z

/-- 5.2: polynomials always specialize. -/
theorem exists_hasLaurentCoeff_ofFreeAlgebra {A K : Type*} [Field K]
    (p : FreeAlgebra (RatFunc K) (A ⊕ A)) (u : FreeGroup A) :
    ∃ z, HasLaurentCoeff (WordSeries.ofFreeAlgebra (RatFunc K) (A ⊕ A) p) u z := by
  sorry

/-- 5.3, Theorem 6.7.1: the Laurent coefficients of a rational series are algebraic. -/
theorem isAlgebraic_of_hasLaurentCoeff {A K : Type*} [Field K] [Finite A]
    {S : TauCeti.WordSeries (A ⊕ A) (RatFunc K)} {u : FreeGroup A} {z : K⸨X⸩}
    (hS : WordSeries.IsRational S) (h : HasLaurentCoeff S u z) : IsAlgebraic (RatFunc K) z := by
  sorry

/-- 5.4, Corollary 6.7.2: `∑ₙ [u] Pⁿ tⁿ` is algebraic for a Laurent polynomial `P` in
noncommuting variables. -/
theorem isAlgebraic_mk_pow_apply {A K : Type*} [Field K] [Finite A]
    (P : MonoidAlgebra K (FreeGroup A)) (u : FreeGroup A) :
    IsAlgebraic K[X] (PowerSeries.mk fun n => (P ^ n).coeff u) := by
  sorry

/-- The two-variable case of the diagonal `MvPowerSeries.diagonal` of
HadamardProductsAndDFiniteSeries §1.2. -/
def diagonalTwo {K : Type*} [CommSemiring K] (F : MvPowerSeries (Fin 2) K) : PowerSeries K :=
  PowerSeries.mk fun n => MvPowerSeries.coeff (Finsupp.single 0 n + Finsupp.single 1 n) F

/-- 5.4: `s̃ ↦ x`, `t̃ ↦ X · y`, from polynomials over `K` in two letters to polynomials over
`K(X)` in the letters `x = inl ()`, `y = inr ()`. -/
def diagonalLift (K : Type*) [Field K] :
    FreeAlgebra K (Fin 2) →ₐ[K] FreeAlgebra (RatFunc K) (Unit ⊕ Unit) :=
  FreeAlgebra.lift K fun i =>
    if i = 0 then FreeAlgebra.ι (RatFunc K) (Sum.inl ())
    else algebraMap (RatFunc K) _ RatFunc.X * FreeAlgebra.ι (RatFunc K) (Sum.inr ())

/-- 5.4: the diagonal of a bivariate rational series as a noncommutative diagonal. -/
theorem hasLaurentCoeff_one_diagonal {K : Type*} [Field K] (F : MvPowerSeries (Fin 2) K)
    (P Q : MvPolynomial (Fin 2) K) (hQ : MvPolynomial.constantCoeff Q ≠ 0)
    (hF : (Q : MvPowerSeries (Fin 2) K) * F = P) (P' Q' : FreeAlgebra K (Fin 2))
    (hP' : FreeAlgebra.lift K MvPolynomial.X P' = P) (hQ' : FreeAlgebra.lift K MvPolynomial.X Q' = Q) :
    WordSeries.IsRational
        (WordSeries.ofFreeAlgebra (RatFunc K) (Unit ⊕ Unit) (diagonalLift K P') *
          Ring.inverse (WordSeries.ofFreeAlgebra (RatFunc K) (Unit ⊕ Unit) (diagonalLift K Q'))) ∧
      HasLaurentCoeff
        (WordSeries.ofFreeAlgebra (RatFunc K) (Unit ⊕ Unit) (diagonalLift K P') *
          Ring.inverse (WordSeries.ofFreeAlgebra (RatFunc K) (Unit ⊕ Unit) (diagonalLift K Q')))
        1 ((diagonalTwo F : PowerSeries K) : K⸨X⸩) := by
  sorry

-- Names of the pinned Tau Ceti that the README cites.

#check @TauCeti.WordSeries
#check @TauCeti.WordSeries.coeff_mul
#check @TauCeti.WordSeries.constantCoeff
#check @TauCeti.WordSeries.filtration
#check @TauCeti.WordSeries.coeff_pow_eq_zero_of_length_lt
#check @TauCeti.WordSeries.powerSeriesEquiv
#check @TauCeti.PlaneTree
#check @TauCeti.PlaneTree.vertices
#check @TauCeti.PlaneTree.degreeAt
#check @TauCeti.PlaneTree.size
#check @TauCeti.PlaneTree.sum_map_degreeAt_vertices_add_one

-- Names of the pinned Mathlib that the README cites.

#check @FreeAlgebra.lift
#check @FreeAlgebra.basisFreeMonoid
#check @FreeMonoid.lift
#check @FreeMonoid.toList
#check @FreeGroup.of
#check @Language
#check @Language.IsRegular
#check @Language.IsContextFree
#check @DFA
#check @Ring.inverse
#check @Matrix.fromBlocks
#check @Matrix.kroneckerMap
#check @MvPolynomial.pderiv
#check @IsSeparable
#check @Algebra.PreSubmersivePresentation
#check @Algebra.Etale.iff_exists_algEquiv_prod
#check @IsFractionRing.isAlgebraic_iff
#check @HahnSeries.SummableFamily
#check @HahnSeries.SummableFamily.hsum
#check @RatFunc.coeToLaurentSeries
#check @RatFunc.liftAlgebra
#check @Algebra.IsStandardSmoothOfRelativeDimension
#check @Algebra.Etale
#check @DyckWord.card_dyckWord_semilength_eq_catalan
#check @FreeMonoid.ofList
#check @FreeGroup
#check @MonoidAlgebra
#check @Nat.smallSchroder
#check @catalan
#check @DyckWord
#check @PowerSeries.subst
#check @MvPowerSeries.X
#check @Algebra.PreSubmersivePresentation.naive
#check @Algebra.PreSubmersivePresentation.jacobiMatrix_naive
#check @Algebra.PreSubmersivePresentation.localizationAway
#check @Algebra.PreSubmersivePresentation.comp
#check @Algebra.PreSubmersivePresentation.comp_jacobian_eq_jacobian_smul_jacobian
#check @Algebra.SubmersivePresentation.isStandardSmoothOfRelativeDimension
#check @isAlgebraic_algHom_iff
#check @Nat.largeSchroder
#check @Nat.largeSchroder_succ
#check @Nat.two_mul_smallSchroder_succ

end TauCetiRoadmap.NoncommutativeRationalAndAlgebraicSeries
