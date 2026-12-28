import TauCeti.Analysis.Analytic.Submanifold.Basic
import TauCeti.Geometry.RealAlgebraic.Projection.Collins
import TauCeti.Geometry.RealAlgebraic.Projection.Lazard.Basic
import TauCeti.Geometry.RealAlgebraic.Projection.McCallum.Basic
import TauCeti.Geometry.RealAlgebraic.Semialgebraic.Basic
import TauCeti.Geometry.RealAlgebraic.SignInvariant
import TauCeti.Geometry.RealAlgebraic.Stack.Delineation
import TauCeti.RingTheory.MvPolynomial.Lazard.Evaluation
import TauCeti.RingTheory.MvPolynomial.Lazard.Valuation
import TauCeti.RingTheory.MvPolynomial.OrderAt
import TauCeti.RingTheory.Polynomial.IrreducibleBasis.Basic
import TauCeti.RingTheory.Polynomial.SquarefreeBasis

/-!
# Real algebraic geometry, part II — cell descriptions by indexed roots: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
two definitions their statements need; the README carries every other target, its API and its
Checks.

As in the README, the distinct real roots of `p : ℝ[X]` are `p.roots.toFinset`, and the indexed
root expression `root(p, b)` is `p.roots.toFinset.orderEmbOfFin h b`, where `h` proves that the
number of distinct real roots is the length of the index type. The root data of a polynomial at a
height `t` are whether `t` is one of its distinct real roots and how many of them lie below `t`.

The headline theorems, all statable at the pins and all stated below:

* `orderEmbOfFin_roots` (README 1.1): over a delineation, the `b`-th distinct real root of a
  member is the same section of the stack at every point of the base.
* `mem_sectorSet_iff` and `sign_eval_of_mem_sectorSet` (README 1.2): a sector is cut out by root
  counts of the members, and on it every member has the sign of its leading coefficient times `-1`
  raised to the multiplicities of its roots above.
* `exists_forall_compare_eq` (README 1.4): every pattern of comparisons of a height with the
  indexed root expressions that occurs over one point of the base occurs over every point.
* `collins_cell` (README 1.3): over a connected base on which the Collins projection is
  sign-invariant, the cell of a point, described by the root data of the fibre over its base
  point, is connected, sign-invariant for the family, and semialgebraic when the base is.
* `mcCallum_cell` (README 2.1) and `lazard_cell` (README 2.2): the same description of cells over
  McCallum's order-invariant lifting and over Lazard's valuation-invariant lifting on an analytic
  submanifold of the base.
-/

namespace TauCetiRoadmap.RealAlgebraicGeometryPartII

open Polynomial Finset

/-! ## Layer 1: Indexed roots over a delineation -/

section Delineation

variable {X ι : Type*} [TopologicalSpace X] {P : ι → X → ℝ[X]}

/-- The root positions of the member `k` of a delineated family: the sections `i` of the stack
in which `P k` has positive multiplicity. -/
noncomputable def rootIndices (D : TauCeti.Delineation P) (k : ι) : Finset (Fin D.count) :=
  {i | 0 < D.multiplicity k i}

/-- The increasing enumeration of the root positions of the member `k`. -/
noncomputable def rootOrderEmb (D : TauCeti.Delineation P) (k : ι) :
    Fin #(rootIndices D k) ↪o Fin D.count :=
  (rootIndices D k).orderEmbOfFin rfl

/-- At every point of the base, a member of a delineated family has as many distinct real roots
as root positions (README 1.1). No hypothesis that the member is nonzero is needed. -/
theorem card_roots_toFinset (D : TauCeti.Delineation P) (k : ι) (x : X) :
    #(P k x).roots.toFinset = #(rootIndices D k) := by
  sorry

/-- **Indexed roots are sections.** Over a delineation, the `b`-th distinct real root of a
member, in increasing order and indexed from `0`, is the value at `x` of the root function at the
member's `b`-th root position, for every point `x` of the base (README 1.1). -/
theorem orderEmbOfFin_roots (D : TauCeti.Delineation P) (k : ι) (x : X)
    (b : Fin #(rootIndices D k)) :
    (P k x).roots.toFinset.orderEmbOfFin (card_roots_toFinset D k x) b =
      D.root (rootOrderEmb D k b) x := by
  sorry

/-- **Sectors by root counts.** A point `(x, t)` lies in sector `j` of a delineation exactly
when, for every member `k`, the height `t` is not a distinct real root of `P k x` and `P k x` has
as many distinct real roots below `t` as `k` has root positions below sector `j` (README 1.2). The
empty family and members sharing roots are included. -/
theorem mem_sectorSet_iff (D : TauCeti.Delineation P) (j : Fin (D.count + 1)) (x : X) (t : ℝ) :
    (x, t) ∈ TauCeti.sectorSet D.root j ↔ ∀ k, t ∉ (P k x).roots.toFinset ∧
      #{r ∈ (P k x).roots.toFinset | r < t} = #{i ∈ rootIndices D k | i.castSucc < j} := by
  sorry

/-- **Signs on a sector.** On sector `j` of a delineation every member has the sign of its
leading coefficient times `-1` raised to the sum of its multiplicities at the sections above the
sector (README 1.2). A nullified member has leading coefficient `0`, and both sides vanish. -/
theorem sign_eval_of_mem_sectorSet (D : TauCeti.Delineation P) {j : Fin (D.count + 1)}
    {z : X × ℝ} (hz : z ∈ TauCeti.sectorSet D.root j) (k : ι) :
    SignType.sign ((P k z.1).eval z.2) = SignType.sign (P k z.1).leadingCoeff *
      (-1 : SignType) ^ ∑ i ∈ univ.filter (fun i : Fin D.count ↦ j ≤ i.castSucc),
        D.multiplicity k i := by
  sorry

/-- **Comparison patterns lift along the base.** For points `x` and `y` of the base and a height
`s`, some height `t` compares with every indexed root expression over `x` as `s` compares with
it over `y` (README 1.4). Taking `s` to be an indexed root expression over `y` shows that order
and equality between indexed root expressions at one point of the base hold at every point; and
finitely many regions bounded by indexed root expressions that cover the fibre over `x`, or are
pairwise disjoint on it, cover the cylinder, or are pairwise disjoint on it. -/
theorem exists_forall_compare_eq (D : TauCeti.Delineation P) (x y : X) (s : ℝ) :
    ∃ t : ℝ, ∀ (k : ι) (b : Fin #(rootIndices D k)),
      compare t ((P k x).roots.toFinset.orderEmbOfFin (card_roots_toFinset D k x) b) =
        compare s ((P k y).roots.toFinset.orderEmbOfFin (card_roots_toFinset D k y) b) := by
  sorry

end Delineation

/-- **The cell of a point, Collins form.** Let `F` be a finite family of polynomials in one
distinguished variable over `MvPolynomial (Fin n) A`, let `φ : A →+* ℝ`, and let `S ⊆ ℝⁿ` be
connected with every element of the Collins projection of `F` sign-invariant on `S` after
evaluation along `φ`. For `x ∈ S` and a height `t`, consider the points `v` of `ℝⁿ⁺¹` over `S`,
distinguished coordinate first, at which every member of `F` has the root data it has at
`(x, t)`. This set, the cell of the stack containing `(x, t)`, is connected, every member of `F`
is sign-invariant on it, and it is semialgebraic when `S` is (README 1.3). No delineation appears
in the statement. -/
theorem collins_cell {A : Type*} [CommRing A] {n : ℕ} (φ : A →+* ℝ)
    (F : Finset (MvPolynomial (Fin n) A)[X]) {S : Set (Fin n → ℝ)} (hS : IsConnected S)
    (h : ∀ q ∈ F.collinsProjection, TauCeti.SignInvariant (fun x ↦ MvPolynomial.eval₂ φ x q) S)
    {x : Fin n → ℝ} (hx : x ∈ S) (t : ℝ) :
    let E : Set (Fin (n + 1) → ℝ) := {v | Fin.tail v ∈ S ∧ ∀ p ∈ F,
      (v 0 ∈ (p.map (MvPolynomial.eval₂Hom φ (Fin.tail v))).roots.toFinset ↔
        t ∈ (p.map (MvPolynomial.eval₂Hom φ x)).roots.toFinset) ∧
      #{r ∈ (p.map (MvPolynomial.eval₂Hom φ (Fin.tail v))).roots.toFinset | r < v 0} =
        #{r ∈ (p.map (MvPolynomial.eval₂Hom φ x)).roots.toFinset | r < t}}
    IsConnected E ∧
      (∀ p ∈ F, TauCeti.SignInvariant
        (fun v ↦ (p.map (MvPolynomial.eval₂Hom φ (Fin.tail v))).eval (v 0)) E) ∧
      (TauCeti.IsSemialgebraic S → TauCeti.IsSemialgebraic E) := by
  sorry

/-! ## Layer 2: McCallum and Lazard cells -/

/-- **McCallum cells.** Let `B` be a squarefree basis of a finite family `F` of real polynomials
in one distinguished variable, and let `S ⊆ ℝⁿ` be a preconnected analytic submanifold of
dimension `d` on which every element of the McCallum projection of `F` with respect to `B` has
constant order and no member of `B` has a zero fibre. For `x ∈ S` and a height `t`, the set of
points of `ℝⁿ⁺¹` over `S` at which every member of `B` has the root data it has at `(x, t)` is an
analytic submanifold, of dimension `d` when `t` is a root of some member of `B` over `x` and of
dimension `d + 1` otherwise, and every member of `F` has constant order and constant sign on it
(README 2.1). The root data are those of the basis, not of the family. -/
theorem mcCallum_cell {n d : ℕ} [NormalizedGCDMonoid (MvPolynomial (Fin n) ℝ)]
    {F B : Finset (MvPolynomial (Fin n) ℝ)[X]} (hB : F.IsSquarefreeBasis B)
    {S : Set (Fin n → ℝ)} (hS : TauCeti.IsAnalyticSubmanifold d S) (hconn : IsPreconnected S)
    (hfiber : ∀ b ∈ B, ∀ x ∈ S, b.map (MvPolynomial.eval x) ≠ 0)
    (hproj : ∀ q ∈ F.mcCallumProjection B, ∀ x ∈ S, ∀ y ∈ S, q.orderAt x = q.orderAt y)
    {x : Fin n → ℝ} (hx : x ∈ S) (t : ℝ) :
    let E : Set (Fin (n + 1) → ℝ) := {v | Fin.tail v ∈ S ∧ ∀ b ∈ B,
      (v 0 ∈ (b.map (MvPolynomial.eval (Fin.tail v))).roots.toFinset ↔
        t ∈ (b.map (MvPolynomial.eval x)).roots.toFinset) ∧
      #{r ∈ (b.map (MvPolynomial.eval (Fin.tail v))).roots.toFinset | r < v 0} =
        #{r ∈ (b.map (MvPolynomial.eval x)).roots.toFinset | r < t}}
    ((∃ b ∈ B, t ∈ (b.map (MvPolynomial.eval x)).roots.toFinset) →
        TauCeti.IsAnalyticSubmanifold d E) ∧
      ((∀ b ∈ B, t ∉ (b.map (MvPolynomial.eval x)).roots.toFinset) →
        TauCeti.IsAnalyticSubmanifold (d + 1) E) ∧
      ∀ f ∈ F, (∀ y ∈ E, ∀ y' ∈ E, ((MvPolynomial.finSuccEquiv ℝ n).symm f).orderAt y =
          ((MvPolynomial.finSuccEquiv ℝ n).symm f).orderAt y') ∧
        TauCeti.SignInvariant
          (fun y ↦ MvPolynomial.eval y ((MvPolynomial.finSuccEquiv ℝ n).symm f)) E := by
  sorry

/-- **Lazard cells.** Let `B` be an irreducible basis of a finite family `F` of real polynomials
in one distinguished variable, and let `S ⊆ ℝⁿ` be a preconnected analytic submanifold on which
every element of the Lazard projection of `F` with respect to `B` is valuation-invariant. Write
`L f y` for the Lazard evaluation of `f` over `y`: the univariate polynomial left after
successively dividing out the largest powers of `Xᵢ - yᵢ` and setting `Xᵢ = yᵢ`, nonzero when `f`
is, even where the fibre of `f` over `y` is zero. For a point `x` and a height `t`, every member
of `F` is sign-invariant on the set of `(y, s)` with `y ∈ S` at which every `L f` has the root
data that `L f` has over `x` at `t` (README 2.2; McCallum–Parusiński–Paunescu, Theorem 5.1 and
§5.3). No Lazard delineation appears in the statement. -/
theorem lazard_cell {n d : ℕ} [NormalizedGCDMonoid (MvPolynomial (Fin n) ℝ)]
    {F B : Finset (MvPolynomial (Fin n) ℝ)[X]} (hB : F.IsIrreducibleBasis B)
    {S : Set (Fin n → ℝ)} (hS : TauCeti.IsAnalyticSubmanifold d S) (hconn : IsPreconnected S)
    (hproj : ∀ q ∈ F.lazardProjection B, ∀ x ∈ S, ∀ y ∈ S,
      q.lazardValuation x = q.lazardValuation y)
    (x : Fin n → ℝ) (t : ℝ) :
    let L : (MvPolynomial (Fin n) ℝ)[X] → (Fin n → ℝ) → ℝ[X] := fun f y ↦
      (MvPolynomial.optionEquivRight ℝ (Fin n)
        ((MvPolynomial.optionEquivLeft ℝ (Fin n)).symm f)).lazardEval (Polynomial.C ∘ y)
    let E : Set ((Fin n → ℝ) × ℝ) := {z | z.1 ∈ S ∧ ∀ f ∈ F,
      (z.2 ∈ (L f z.1).roots.toFinset ↔ t ∈ (L f x).roots.toFinset) ∧
      #{r ∈ (L f z.1).roots.toFinset | r < z.2} = #{r ∈ (L f x).roots.toFinset | r < t}}
    ∀ f ∈ F, TauCeti.SignInvariant (fun z ↦ (f.map (MvPolynomial.eval z.1)).eval z.2) E := by
  sorry

end TauCetiRoadmap.RealAlgebraicGeometryPartII
