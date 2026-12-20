import Mathlib
import TauCeti.Combinatorics.Digraph.Arborescence
import TauCeti.Combinatorics.SimpleGraph.RootedForest
import TauCeti.Combinatorics.WeightedDigraph.MatrixTree
import TauCeti.RingTheory.LaurentSeries.Derivative
import TauCeti.RingTheory.LaurentSeries.Substitution.Basic
import TauCeti.RingTheory.MvPowerSeries.Primitive.Basic
import TauCeti.RingTheory.PowerSeries.Hensel
import TauCeti.RingTheory.PowerSeries.Log.Basic
import TauCeti.RingTheory.PowerSeries.Subst.Inv

/-!
# Formal Lagrange inversion: suggested statements

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states, against the pinned Mathlib and Tau Ceti, the headlines of the README that
carry a Lean name, each with every conclusion the README attaches to it, together with the
definitions their statements need.

The headline theorems, each with `sorry`, are the Lagrange inversion formula
`natCast_mul_coeff_subst_lagrangeSolution` with existence and uniqueness of the solution
(`lagrangeSolution_eq`, `eq_lagrangeSolution`), its second form
`coeff_subst_lagrangeSolution_mul_invOfUnit`, its Laurent form
`zsmul_coeff_substOfIsUnit_lagrangeSolution`, the residue forms
`zsmul_coeff_substAlgHom_substInvOfIsUnit` and `zsmul_coeff_substOfIsUnit_substInvOfIsUnit`, Good's
formula `MvPowerSeries.coeff_subst_lagrangeSolution`, the inverse and implicit function theorems
`existsUnique_subst_inverse_iff` and `existsUnique_subst_eq_zero`, Raney's cycle lemma
`List.card_filter_sum_take_rotate_pos`, the forest expansion
`coeff_pow_lagrangeSolution_eq_finsum` with its word form
`coeff_pow_lagrangeSolution_eq_finsum_isForestCode`, the weighted cycle lemma
`nsmul_finsum_prod_map_isForestCode` and the forest polynomial
`sum_prod_pow_numChildren_of_rootSet_eq`; the other statements with `sorry` are the laws of `powOf`,
the differential equations, the API of the Laurent substitution, the tree series, and the bridges,
counts and generating functions of rooted forests.

Thirteen statements are short compositions of supplier lemmas and are proved here; they are API
of the owned definitions and sanity checks of them, not targets: `constantCoeff_powOf`,
`logOf_powOf`, `powOf_zero`, `powOf_one`, `jacobianAtZero_X`, `constantCoeff_lagrangeSolution`,
`coeff_one_lagrangeSolution`, `lagrangeSolution_C`, `substInvOfIsUnit_ne_zero`,
`LaurentSeries.isUnit_coe_of_isUnit_coeff_one`, `isUnit_coe_lagrangeSolution`,
`isUnit_coe_substInvOfIsUnit` and `MvPowerSeries.constantCoeff_lagrangeSolution`.

The README's other targets are of the same standing as the headlines and are stated there in
prose, each because it is one step from a Lean-named headline:
the root `f^(1/m)` of 1.3 (from `powOf_mul` and `powOf_natCast`); the constants as kernel of `D`
in 2.1 (Mathlib's `PowerSeries.derivative.ext`); the antiderivative laws of 2.1 (each one
lemma of Tau Ceti's `MvPowerSeries.primitive`); the divided form, the powers `fᵏ` and the
inverse-series form of 4.3 (division by `n`, the case `H = Xᵏ`, the reversion of 4.1); the
integer powers of 4.5 (the case `H = Xᵏ`); the general cycle lemma of 5.1 (BienaymeGaltonWatsonTrees
2.4 read backwards); the
power formula of 5.3 (the weighted cycle lemma at `w = coeff · φ`); the one-variable form of 6.2
(one index); the form `r/(sn + r) C(sn + r, n)` and the count of `s`-ary trees in 7.1
(absorption, and BienaymeGaltonWatsonTrees 2.6); the series `e^(aT)` of 7.2 (the case
`H = e^(aX)`); the counts of rooted trees and of forests of `k` trees in 7.3 (sums of the
headline over root sets); and, in 7.4 and 7.5, the relabelling of rooted forests and their number
for a given root set or number of roots (the forest polynomial at `x = 1`).
The supplier declarations named in the README are listed at the end by `#check`.

Conventions. Formal series are Mathlib's `PowerSeries`, `MvPowerSeries` and `LaurentSeries`.
Identities are stated over a commutative ring wherever the proof allows, with natural-number
multiples in place of quotients; a commutative `ℚ`-algebra `A` is assumed where `exp` and `log`
occur. Substitution is Mathlib's `PowerSeries.subst` and `MvPowerSeries.subst`, used only with
substituted series of zero constant coefficient. The definitions carry no `sorry`.

The declarations live in the namespace `TauCetiRoadmap.FormalLagrangeInversion`; in Tau Ceti they
belong to the namespace `TauCeti`. The plane-tree and rooted-forest definitions are verbatim local
copies of those of BienaymeGaltonWatsonTrees (1.1, 2.1) and LaplacianSpectraAndSpanningTrees (2.1).
-/

noncomputable section

open PowerSeries
open scoped LaurentSeries

namespace TauCetiRoadmap.FormalLagrangeInversion

/-! ## Local copies of definitions owned by other roadmaps -/

namespace BienaymeGaltonWatsonTrees

/-- Verbatim copy of BienaymeGaltonWatsonTrees 1.1: finite plane trees, a root together with the
ordered list of the subtrees rooted at its children. -/
inductive PlaneTree : Type
  | node (children : List PlaneTree) : PlaneTree

/-- Verbatim copy of BienaymeGaltonWatsonTrees 1.1: plane forests, ordered lists of plane trees. -/
abbrev PlaneForest : Type := List PlaneTree

mutual
/-- Verbatim copy of BienaymeGaltonWatsonTrees 2.1: the numbers of children of the vertices, in
depth-first order. -/
def PlaneTree.degrees : PlaneTree → List ℕ
  | .node ts => ts.length :: PlaneForest.degrees ts
/-- Verbatim copy of BienaymeGaltonWatsonTrees 2.1: the depth-first list of numbers of children
of a forest, the concatenation of those of its trees. -/
def PlaneForest.degrees : List PlaneTree → List ℕ
  | [] => []
  | t :: ts => t.degrees ++ PlaneForest.degrees ts
end

/-- Verbatim copy of BienaymeGaltonWatsonTrees 1.1: the number of vertices `|t|`. -/
def PlaneTree.size (t : PlaneTree) : ℕ := t.degrees.length

/-- Verbatim copy of BienaymeGaltonWatsonTrees 1.1: the number of vertices of a forest. -/
def PlaneForest.size (f : PlaneForest) : ℕ := (PlaneForest.degrees f).length

/-- Verbatim copy of BienaymeGaltonWatsonTrees 2.1: the Łukasiewicz path
`W_k = ∑_{i < k} (w_i - 1)` of a word of numbers of children. -/
def lukasiewiczPath (w : List ℕ) (k : ℕ) : ℤ :=
  ((w.take k).map fun a ↦ (a : ℤ) - 1).sum

/-- Verbatim copy of BienaymeGaltonWatsonTrees 2.1: `w` codes a forest of `r` trees: its
Łukasiewicz path stays above `-r` before its end and ends at `-r`. -/
def IsForestCode (r : ℕ) (w : List ℕ) : Prop :=
  (∀ k : ℕ, k < w.length → -(r : ℤ) < lukasiewiczPath w k) ∧
    lukasiewiczPath w w.length = -(r : ℤ)

end BienaymeGaltonWatsonTrees

namespace LaplacianSpectraAndSpanningTrees

namespace SimpleGraph

open _root_.SimpleGraph

variable {V : Type*} [Fintype V] [DecidableEq V] (G : _root_.SimpleGraph V) [DecidableRel G.Adj]

open Classical in
/-- Verbatim copy of LaplacianSpectraAndSpanningTrees 2.1: the spanning forests rooted at `R`,
acyclic edge sets in which every vertex is joined to exactly one vertex of `R`. -/
def rootedForests (R : Finset V) : Finset (Finset (Sym2 V)) :=
  G.edgeFinset.powerset.filter fun F ↦ (fromEdgeSet (F : Set (Sym2 V))).IsAcyclic ∧
    ∀ v, ∃! r, r ∈ R ∧ (fromEdgeSet (F : Set (Sym2 V))).Reachable v r

end SimpleGraph

end LaplacianSpectraAndSpanningTrees

/-! ## Layer 1: powers and roots -/

namespace PowerSeries

section Powers

variable {A : Type*} [CommRing A] [Algebra ℚ A]

/-- 1.1: the formal power `f ^ a = exp (a log f)` of a series `f` with constant coefficient `1`,
for an exponent `a` in the coefficient ring. For `constantCoeff f ≠ 1` it is the substitution
of a series whose constant coefficient need not vanish, a junk value that no theorem uses. -/
def powOf (f : A⟦X⟧) (a : A) : A⟦X⟧ :=
  (exp A).subst (a • logOf f)

/-- 1.1: the constant coefficient of `f ^ a` is `1`. -/
theorem constantCoeff_powOf {f : A⟦X⟧} (hf : constantCoeff f = 1) (a : A) :
    constantCoeff (powOf f a) = 1 :=
  PowerSeries.constantCoeff_subst_exp (by simp [constantCoeff_logOf hf])

/-- 1.1: `log (f ^ a) = a log f`, and `f ^ a` is the only series with constant coefficient `1`
and this logarithm. -/
theorem logOf_powOf {f : A⟦X⟧} (hf : constantCoeff f = 1) (a : A) :
    logOf (powOf f a) = a • logOf f :=
  PowerSeries.logOf_subst_exp (by simp [constantCoeff_logOf hf])

/-- 1.1: characterization of `f ^ a` by its logarithm. -/
theorem eq_powOf_iff {f g : A⟦X⟧} (hf : constantCoeff f = 1) (hg : constantCoeff g = 1)
    (a : A) : g = powOf f a ↔ logOf g = a • logOf f := by
  sorry

/-- 1.1: `f ^ 0 = 1`, for every `f`. -/
theorem powOf_zero (f : A⟦X⟧) : powOf f 0 = 1 := by
  simp [powOf, subst_zero_eq_C_constantCoeff]

/-- 1.1: `f ^ 1 = f`. -/
theorem powOf_one {f : A⟦X⟧} (hf : constantCoeff f = 1) : powOf f 1 = f := by
  simpa [powOf] using subst_exp_logOf hf

/-- 1.1: agreement with the monoid power: `f ^ (n : A) = f ^ n`. -/
theorem powOf_natCast {f : A⟦X⟧} (hf : constantCoeff f = 1) (n : ℕ) :
    powOf f (n : A) = f ^ n := by
  sorry

/-- 1.1: `f ^ (a + b) = f ^ a * f ^ b`. -/
theorem powOf_add {f : A⟦X⟧} (hf : constantCoeff f = 1) (a b : A) :
    powOf f (a + b) = powOf f a * powOf f b := by
  sorry

/-- 1.1: `f ^ (-a)` is the inverse of `f ^ a`. -/
theorem powOf_neg_mul_powOf {f : A⟦X⟧} (hf : constantCoeff f = 1) (a : A) :
    powOf f (-a) * powOf f a = 1 := by
  sorry

/-- 1.1: `f ^ (a b) = (f ^ a) ^ b`. -/
theorem powOf_mul {f : A⟦X⟧} (hf : constantCoeff f = 1) (a b : A) :
    powOf f (a * b) = powOf (powOf f a) b := by
  sorry

/-- 1.1: `(f g) ^ a = f ^ a g ^ a`. -/
theorem mul_powOf {f g : A⟦X⟧} (hf : constantCoeff f = 1) (hg : constantCoeff g = 1) (a : A) :
    powOf (f * g) a = powOf f a * powOf g a := by
  sorry

/-- 1.1: the derivative of a power: `f D(f ^ a) = a f ^ a Df`. -/
theorem derivative_powOf {f : A⟦X⟧} (hf : constantCoeff f = 1) (a : A) :
    f * d⁄dX (powOf f a) = a • (powOf f a * d⁄dX f) := by
  sorry

/-- 1.1: powers commute with substitution: `(f ^ a)(g) = (f(g)) ^ a`. -/
theorem subst_powOf {f g : A⟦X⟧} (hf : constantCoeff f = 1) (hg : constantCoeff g = 0) (a : A) :
    (powOf f a).subst g = powOf (f.subst g) a := by
  sorry

/-- 1.2: **the binomial series** (Sambale, Theorem 4.1): the coefficients of
`(1 + X) ^ a = exp (a log (1 + X))` are `a (a - 1) ⋯ (a - n + 1) / n!`. -/
theorem coeff_powOf_one_add_X (a : A) (n : ℕ) :
    coeff n (powOf (1 + X) a) = (n.factorial : ℚ)⁻¹ • (descPochhammer A n).eval a := by
  sorry

/-- 1.2: over a binomial ring, `(1 + X) ^ a` is Mathlib's binomial series. -/
theorem powOf_one_add_X_eq_binomialSeries [BinomialRing A] (a : A) :
    powOf (1 + X) a = binomialSeries A a := by
  sorry

/-- 1.2: over a binomial ring, `f ^ a` is the binomial series evaluated at `f - 1`. -/
theorem powOf_eq_subst_binomialSeries [BinomialRing A] {f : A⟦X⟧} (hf : constantCoeff f = 1)
    (a : A) : powOf f a = (binomialSeries A a).subst (f - 1) := by
  sorry

/-- 1.3: **roots** (Sambale, Definition 3.14; Goulden–Jackson 1.1.9): a series with constant
coefficient `1` has exactly one `m`-th root with constant coefficient `1`, for `m ≥ 1`. -/
theorem existsUnique_pow_eq {f : A⟦X⟧} (hf : constantCoeff f = 1) {m : ℕ} (hm : m ≠ 0) :
    ∃! g : A⟦X⟧, constantCoeff g = 1 ∧ g ^ m = f := by
  sorry

end Powers

/-! ## Layer 2: formal differential equations -/

section ODE

variable {A : Type*} [CommRing A] [Algebra ℚ A]

/-- 2.2: **the linear equation** (Stanley EC1, Example 1.1.11): the solutions of `Dy = a y`
with `y(0) = c` are exactly `c exp (∫ a)`, where `∫ a` is the antiderivative with constant
coefficient `0`, Tau Ceti's `MvPowerSeries.primitive` in its one variable. -/
theorem derivative_eq_mul_iff {a y : A⟦X⟧} {c : A} :
    d⁄dX y = a * y ∧ constantCoeff y = c ↔
      y = C c * (exp A).subst (MvPowerSeries.primitive () a : A⟦X⟧) := by
  sorry

/-- 2.3: **the equation `Dy = F(x, y)`**: for `F ∈ A⟦x, y⟧` (variables `0 ↦ x`, `1 ↦ y`) there is
exactly one `y` with `y(0) = 0` and `Dy = F(x, y)`. -/
theorem existsUnique_derivative_eq_subst (F : MvPowerSeries (Fin 2) A) :
    ∃! y : A⟦X⟧, constantCoeff y = 0 ∧ d⁄dX y = F.subst ![(X : A⟦X⟧), y] := by
  sorry

/-- 2.3: **the equation `Dy = F(x, y)` with `F` polynomial in `y`** (Lando, Theorem 5.10): for
every initial value `c` there is exactly one solution with `y(0) = c`. -/
theorem existsUnique_derivative_eq_eval (F : Polynomial A⟦X⟧) (c : A) :
    ∃! y : A⟦X⟧, constantCoeff y = c ∧ d⁄dX y = F.eval y := by
  sorry

end ODE

/-! ## Layer 3: several variables -/

section ImplicitFunction

variable {R : Type*} [CommRing R]

/-- 3.3: **the implicit function theorem** (Kauers–Paule, Theorem 2.9), over a commutative ring:
if `a(0, 0) = 0` and `∂_y a(0, 0)` is a unit, there is exactly one `f ∈ x R⟦x⟧` with
`a(x, f) = 0` (variables `0 ↦ x`, `1 ↦ y`). -/
theorem existsUnique_subst_eq_zero {a : MvPowerSeries (Fin 2) R}
    (ha : MvPowerSeries.constantCoeff a = 0)
    (ha₁ : IsUnit (MvPowerSeries.coeff (Finsupp.single 1 1) a)) :
    ∃! f : R⟦X⟧, constantCoeff f = 0 ∧ a.subst ![(X : R⟦X⟧), f] = 0 := by
  sorry

end ImplicitFunction

end PowerSeries

namespace MvPowerSeries

section InverseFunction

variable {σ τ υ R : Type*} [CommRing R]

/-- 3.1: the Jacobian matrix at `0` of a family `g`: the linear coefficients
`∂gᵢ/∂xⱼ(0) = [xⱼ] gᵢ`. -/
def jacobianAtZero (g : σ → MvPowerSeries τ R) : Matrix σ τ R :=
  Matrix.of fun i j ↦ MvPowerSeries.coeff (Finsupp.single j 1) (g i)

/-- 3.1: the Jacobian of the identity substitution is `1`. -/
theorem jacobianAtZero_X [DecidableEq σ] :
    jacobianAtZero (MvPowerSeries.X : σ → MvPowerSeries σ R) = 1 := by
  ext i j
  simp [jacobianAtZero, MvPowerSeries.coeff_index_single_X, Matrix.one_apply, eq_comm]

/-- 3.1: **the chain rule at `0`**: `J(g ∘ h)(0) = J(g)(0) J(h)(0)`. -/
theorem jacobianAtZero_subst [Fintype τ] (g : σ → MvPowerSeries τ R)
    {h : τ → MvPowerSeries υ R} (hh : ∀ j, MvPowerSeries.constantCoeff (h j) = 0) :
    jacobianAtZero (fun i ↦ (g i).subst h) = jacobianAtZero g * jacobianAtZero h := by
  sorry

/-- 3.2: **the formal inverse function theorem** (Sambale, Theorem 9.7), in both directions and
over a commutative ring: a substitution of finitely many series with zero constant coefficients
has a two-sided compositional inverse, which is then unique, if and only if its Jacobian matrix
at `0` is invertible. -/
theorem existsUnique_subst_inverse_iff [Fintype σ] [DecidableEq σ] {g : σ → MvPowerSeries σ R}
    (hg : ∀ i, MvPowerSeries.constantCoeff (g i) = 0) :
    (∃! h : σ → MvPowerSeries σ R, (∀ i, MvPowerSeries.constantCoeff (h i) = 0) ∧
        (∀ i, (g i).subst h = MvPowerSeries.X i) ∧ ∀ i, (h i).subst g = MvPowerSeries.X i) ↔
      IsUnit (jacobianAtZero g) := by
  sorry

end InverseFunction

end MvPowerSeries

/-! ## Layer 4: the equation `f = X φ(f)` and Lagrange inversion -/

namespace PowerSeries

section LagrangeSolution

variable {R : Type*} [CommRing R]

/-- 4.1: the unique series `f` with `f(0) = 0` and `f = X φ(f)`, for an arbitrary `φ`. Its
coefficient of `Xⁿ` is that of the `(n + 1)`-st iterate of `f ↦ X φ(f)` from `0`, which agrees
with all later iterates below degree `n + 1`. -/
def lagrangeSolution (φ : R⟦X⟧) : R⟦X⟧ :=
  mk fun n ↦ coeff n ((fun f : R⟦X⟧ ↦ X * φ.subst f)^[n + 1] 0)

/-- 4.1: the solution has constant coefficient `0`. -/
theorem constantCoeff_lagrangeSolution (φ : R⟦X⟧) : constantCoeff (lagrangeSolution φ) = 0 := by
  simp [lagrangeSolution]

/-- 4.1: **existence** (Goulden–Jackson, Theorem 1.2.4; Gessel, Theorem 2.1.1): the solution
satisfies `f = X φ(f)`. -/
theorem lagrangeSolution_eq (φ : R⟦X⟧) :
    lagrangeSolution φ = X * φ.subst (lagrangeSolution φ) := by
  sorry

/-- 4.1: **uniqueness**: every `f` with `f(0) = 0` and `f = X φ(f)` is the solution. -/
theorem eq_lagrangeSolution {φ f : R⟦X⟧} (hf : constantCoeff f = 0) (h : f = X * φ.subst f) :
    f = lagrangeSolution φ := by
  sorry

/-- 4.1: the linear coefficient of the solution is `φ(0)`. -/
theorem coeff_one_lagrangeSolution (φ : R⟦X⟧) : coeff 1 (lagrangeSolution φ) = constantCoeff φ := by
  simp only [lagrangeSolution, coeff_mk, Function.iterate_succ, Function.iterate_zero,
    Function.comp_apply, id]
  rw [show (1 : ℕ) = 0 + 1 from rfl, coeff_succ_X_mul, coeff_zero_eq_constantCoeff_apply]
  exact constantCoeff_subst_of_constantCoeff_zero
    (by rw [map_mul]; exact mul_eq_zero_of_left constantCoeff_X _) φ

/-- 4.1: for a constant `φ = c` the solution is `c X`. -/
theorem lagrangeSolution_C (c : R) : lagrangeSolution (C c) = C c * X := by
  ext n
  simp only [lagrangeSolution, coeff_mk, Function.iterate_succ_apply', subst_C]
  exact congrArg (coeff n) (mul_comm X (C c))

/-- 4.1: the solution commutes with changes of coefficient ring. -/
theorem map_lagrangeSolution {S : Type*} [CommRing S] (g : R →+* S) (φ : R⟦X⟧) :
    map g (lagrangeSolution φ) = lagrangeSolution (map g φ) := by
  sorry

/-- 4.1: **the bridge with reversion**: if `φ ψ = 1`, the solution is the compositional inverse
of `X ψ = X / φ`. -/
theorem lagrangeSolution_eq_substInvOfIsUnit {φ ψ : R⟦X⟧} (h : φ * ψ = 1)
    (hu : IsUnit (coeff 1 (X * ψ))) : lagrangeSolution φ = substInvOfIsUnit (X * ψ) hu := by
  sorry

/-- 4.3: **the Lagrange inversion formula** (Stanley EC2, Corollary 5.4.3, (5.65); Gessel,
Theorem 2.1.1, (2.1.1)), over a commutative ring and for arbitrary `φ`:
`n [Xⁿ] H(f) = [Xⁿ⁻¹] H' φⁿ` for `n ≥ 1`. -/
theorem natCast_mul_coeff_subst_lagrangeSolution (φ H : R⟦X⟧) {n : ℕ} (hn : 1 ≤ n) :
    (n : R) * coeff n (H.subst (lagrangeSolution φ)) = coeff (n - 1) (d⁄dX H * φ ^ n) := by
  sorry

/-- 4.4: **the second form** (Gessel, (2.1.4); Goulden–Jackson, Theorem 1.2.4(2)), over a
commutative ring: `[Xⁿ] H(f) / (1 - X φ'(f)) = [Xⁿ] H φⁿ` for every `n`. The series
`1 - X φ'(f)` has constant coefficient `1`, and `invOfUnit _ 1` is its inverse. -/
theorem coeff_subst_lagrangeSolution_mul_invOfUnit (φ H : R⟦X⟧) (n : ℕ) :
    coeff n (H.subst (lagrangeSolution φ) *
        (1 - X * (d⁄dX φ).subst (lagrangeSolution φ)).invOfUnit 1) =
      coeff n (H * φ ^ n) := by
  sorry

end LagrangeSolution

section ResidueField

/-- 4.2: the compositional inverse of a series with unit linear coefficient is nonzero. -/
theorem substInvOfIsUnit_ne_zero {R : Type*} [CommRing R] [Nontrivial R] (g : R⟦X⟧)
    (hg₁ : IsUnit (coeff 1 g)) : substInvOfIsUnit g hg₁ ≠ 0 := by
  intro h
  have h1 : IsUnit (coeff 1 (substInvOfIsUnit g hg₁)) := by
    rw [coeff_one_substInvOfIsUnit]
    exact Units.isUnit _
  rw [h, map_zero] at h1
  exact not_isUnit_zero h1

/-- 4.2: **Lagrange–Bürmann over a field** (Stanley EC2, Theorem 5.4.2, (5.53), and Corollary
5.4.3, (5.64); Gessel, (2.1.7) and (2.1.9)): if `g(0) = 0` and `[X¹] g ≠ 0`, with compositional
inverse `ḡ`, then for every Laurent series `H` and every integer `n`,
`n [Xⁿ] H(ḡ) = [X⁻¹] H' g⁻ⁿ`, with Tau Ceti's Laurent substitution. -/
theorem zsmul_coeff_substAlgHom_substInvOfIsUnit {K : Type*} [Field K] {g : K⟦X⟧}
    (hg : constantCoeff g = 0) (hg₁ : coeff 1 g ≠ 0) (H : K⸨X⸩) (n : ℤ) :
    n • (TauCeti.LaurentSeries.substAlgHom (constantCoeff_substInvOfIsUnit g hg₁.isUnit)
        (substInvOfIsUnit_ne_zero g hg₁.isUnit) H).coeff n =
      (_root_.LaurentSeries.derivative K H * (g : K⸨X⸩) ^ (-n)).coeff (-1) := by
  sorry

end ResidueField

end PowerSeries

namespace LaurentSeries

section Substitution

variable {R : Type*} [CommRing R]

/-- 4.5: substitution of a power series `f` that is a unit of `R⸨X⸩` into a Laurent series:
`H(f) = f ^ (ord H) · P(f)` where `H = X ^ (ord H) P`. It is meant for `f(0) = 0`. -/
def substOfIsUnit {f : R⟦X⟧} (hf : IsUnit (f : R⸨X⸩)) (H : R⸨X⸩) : R⸨X⸩ :=
  ((hf.unit ^ H.order : R⸨X⸩ˣ) : R⸨X⸩) * ((H.powerSeriesPart.subst f : R⟦X⟧) : R⸨X⸩)

/-- 4.5: a series of order one with unit linear coefficient is a unit of `R⸨X⸩`. -/
theorem isUnit_coe_of_isUnit_coeff_one {f : R⟦X⟧} (h₀ : constantCoeff f = 0)
    (h₁ : IsUnit (coeff 1 f)) : IsUnit (f : R⸨X⸩) := by
  have hf : f = X * PowerSeries.mk fun n ↦ coeff (n + 1) f := by
    simpa [h₀] using PowerSeries.eq_X_mul_shift_add_const f
  rw [hf, PowerSeries.coe_mul, PowerSeries.coe_X]
  exact IsUnit.mul ⟨⟨HahnSeries.single 1 1, HahnSeries.single (-1) 1, by simp, by simp⟩, rfl⟩
    ((PowerSeries.isUnit_iff_constantCoeff.mpr (by simpa using h₁)).map
      (HahnSeries.ofPowerSeries ℤ R))

/-- 4.5: on power series the Laurent substitution is `PowerSeries.subst`. -/
theorem substOfIsUnit_coe {f : R⟦X⟧} (hf : IsUnit (f : R⸨X⸩)) (h₀ : constantCoeff f = 0)
    (P : R⟦X⟧) : substOfIsUnit hf (P : R⸨X⸩) = ((P.subst f : R⟦X⟧) : R⸨X⸩) := by
  sorry

/-- 4.5: the Laurent substitution sends `c Xᵏ` to `c fᵏ`, for every integer `k`. -/
theorem substOfIsUnit_single {f : R⟦X⟧} (hf : IsUnit (f : R⸨X⸩)) (h₀ : constantCoeff f = 0)
    (k : ℤ) (c : R) :
    substOfIsUnit hf (HahnSeries.single k c) = c • ((hf.unit ^ k : R⸨X⸩ˣ) : R⸨X⸩) := by
  sorry

/-- 4.5: the Laurent substitution is additive. -/
theorem substOfIsUnit_add {f : R⟦X⟧} (hf : IsUnit (f : R⸨X⸩)) (h₀ : constantCoeff f = 0)
    (H₁ H₂ : R⸨X⸩) :
    substOfIsUnit hf (H₁ + H₂) = substOfIsUnit hf H₁ + substOfIsUnit hf H₂ := by
  sorry

/-- 4.5: the Laurent substitution is multiplicative. -/
theorem substOfIsUnit_mul {f : R⟦X⟧} (hf : IsUnit (f : R⸨X⸩)) (h₀ : constantCoeff f = 0)
    (H₁ H₂ : R⸨X⸩) :
    substOfIsUnit hf (H₁ * H₂) = substOfIsUnit hf H₁ * substOfIsUnit hf H₂ := by
  sorry

/-- 4.5: over a field it is Tau Ceti's Laurent substitution. -/
theorem substOfIsUnit_eq_substAlgHom {K : Type*} [Field K] {f : K⟦X⟧} (hf : IsUnit (f : K⸨X⸩))
    (h₀ : constantCoeff f = 0) (hf₀ : f ≠ 0) (H : K⸨X⸩) :
    substOfIsUnit hf H = TauCeti.LaurentSeries.substAlgHom h₀ hf₀ H := by
  sorry

/-- 4.5: the Laurent substitution commutes with every ring homomorphism of coefficients,
applied to Laurent series by `HahnSeries.map`. -/
theorem map_substOfIsUnit {S : Type*} [CommRing S] (φ : R →+* S) {f : R⟦X⟧}
    (h₀ : constantCoeff f = 0) (h₁ : IsUnit (coeff 1 f)) (H : R⸨X⸩) :
    (substOfIsUnit (isUnit_coe_of_isUnit_coeff_one h₀ h₁) H).map φ =
      substOfIsUnit
        (isUnit_coe_of_isUnit_coeff_one (f := f.map φ)
          (by rw [← coeff_zero_eq_constantCoeff_apply, coeff_map, coeff_zero_eq_constantCoeff,
            h₀, map_zero])
          (by simpa only [coeff_map] using h₁.map φ))
        (H.map φ) := by
  sorry

end Substitution

end LaurentSeries

namespace PowerSeries

section LaurentLagrange

variable {R : Type*} [CommRing R]

/-- 4.5: if `φ(0)` is a unit, the solution of `f = X φ(f)` is a unit of `R⸨X⸩`. -/
theorem isUnit_coe_lagrangeSolution (u : R⟦X⟧ˣ) :
    IsUnit ((lagrangeSolution (u : R⟦X⟧) : R⟦X⟧) : R⸨X⸩) :=
  LaurentSeries.isUnit_coe_of_isUnit_coeff_one (constantCoeff_lagrangeSolution _)
    (by simpa [coeff_one_lagrangeSolution] using (PowerSeries.isUnit_iff_constantCoeff.mp u.isUnit))

/-- 4.5: **Lagrange inversion for Laurent series** (Stanley EC2, Theorem 5.4.2, (5.55), and
Corollary 5.4.3, (5.65); Gessel, Theorem 2.1.1, (2.1.1)), over a commutative ring: if
`φ = u` is a unit, then for every Laurent series `H` and every integer `n`,
`n [Xⁿ] H(f) = [Xⁿ⁻¹] H' φⁿ`. -/
theorem zsmul_coeff_substOfIsUnit_lagrangeSolution (u : R⟦X⟧ˣ) (H : R⸨X⸩) (n : ℤ) :
    n • (LaurentSeries.substOfIsUnit (isUnit_coe_lagrangeSolution u) H).coeff n =
      (_root_.LaurentSeries.derivative R H * (((u ^ n : R⟦X⟧ˣ) : R⟦X⟧) : R⸨X⸩)).coeff (n - 1) := by
  sorry

/-- 4.6: the compositional inverse of a series with unit linear coefficient is a unit of
`R⸨X⸩`. -/
theorem isUnit_coe_substInvOfIsUnit (g : R⟦X⟧) (hg₁ : IsUnit (coeff 1 g)) :
    IsUnit ((substInvOfIsUnit g hg₁ : R⟦X⟧) : R⸨X⸩) :=
  LaurentSeries.isUnit_coe_of_isUnit_coeff_one (constantCoeff_substInvOfIsUnit g hg₁) (by simp)

/-- 4.6: **the residue form** (Lagrange–Bürmann; Stanley EC2, Theorem 5.4.2, (5.53), and
Corollary 5.4.3, (5.64); Gessel, (2.1.7) and (2.1.9)), over a commutative ring: if `g(0) = 0`
and `[X¹] g` is a unit, with compositional inverse `ḡ`, then for every Laurent series `H` and
every integer `n`, `n [Xⁿ] H(ḡ) = [X⁻¹] H' g⁻ⁿ`. -/
theorem zsmul_coeff_substOfIsUnit_substInvOfIsUnit {g : R⟦X⟧} (hg : constantCoeff g = 0)
    (hg₁ : IsUnit (coeff 1 g)) (H : R⸨X⸩) (n : ℤ) :
    n • (LaurentSeries.substOfIsUnit (isUnit_coe_substInvOfIsUnit g hg₁) H).coeff n =
      (_root_.LaurentSeries.derivative R H *
        (((LaurentSeries.isUnit_coe_of_isUnit_coeff_one hg hg₁).unit ^ (-n) : R⸨X⸩ˣ) :
          R⸨X⸩)).coeff (-1) := by
  sorry

end LaurentLagrange

end PowerSeries

/-! ## Layer 5: the cycle lemma, plane trees and forests -/

namespace List

open Classical in
/-- 5.1: **Raney's cycle lemma** (Graham–Knuth–Patashnik, §7.5, p. 360): if a list of integers
has sum `1`, exactly one of its cyclic shifts, counted by index, has all partial sums positive. -/
theorem card_filter_sum_take_rotate_pos {l : List ℤ} (hl : l.sum = 1) :
    ((Finset.range l.length).filter fun j ↦
        ∀ i ∈ Finset.Icc 1 l.length, 0 < ((l.rotate j).take i).sum).card = 1 := by
  sorry

end List

namespace PowerSeries

section PlaneTrees

open BienaymeGaltonWatsonTrees

variable {R : Type*} [CommRing R]

/-- 5.2: **the plane-tree expansion** (Stanley EC2, §5.4, (5.58)–(5.61)): `[Xⁿ] f` is the sum
over plane trees with `n` vertices of `∏_v φ_{deg⁺ v}`. -/
theorem coeff_lagrangeSolution_eq_finsum (φ : R⟦X⟧) (n : ℕ) :
    coeff n (lagrangeSolution φ) =
      ∑ᶠ t ∈ {t : PlaneTree | t.size = n}, (t.degrees.map fun d ↦ coeff d φ).prod := by
  sorry

/-- 5.2: **the plane-forest expansion** (Stanley EC2, §5.4, (5.62)): `[Xⁿ] fᵏ` is the sum over
plane forests of `k` trees with `n` vertices of `∏_v φ_{deg⁺ v}`, for all `k` and `n`. -/
theorem coeff_pow_lagrangeSolution_eq_finsum (φ : R⟦X⟧) (k n : ℕ) :
    coeff n (lagrangeSolution φ ^ k) =
      ∑ᶠ f ∈ {f : PlaneForest | f.length = k ∧ PlaneForest.size f = n},
        ((PlaneForest.degrees f).map fun d ↦ coeff d φ).prod := by
  sorry

/-- 5.2: **the word expansion**: `[Xⁿ] fᵏ` is the sum, over the words `w` of length `n` that code
a forest of `k` trees, of `∏ᵢ φ_{wᵢ}`. -/
theorem coeff_pow_lagrangeSolution_eq_finsum_isForestCode (φ : R⟦X⟧) (k n : ℕ) :
    coeff n (lagrangeSolution φ ^ k) =
      ∑ᶠ w ∈ {w : List ℕ | w.length = n ∧ IsForestCode k w},
        (w.map fun d ↦ coeff d φ).prod := by
  sorry

end PlaneTrees

end PowerSeries

section WeightedCycle

open BienaymeGaltonWatsonTrees

/-- 5.3: **the weighted cycle lemma** (Gessel, Lemma 4.5.2): for weights `w : ℕ → S` in a
commutative semiring, `n` times the total weight `∏ᵢ w(vᵢ)` of the words `v` of length `n` with
`v.sum + k = n` that code a forest of `k` trees is `k` times the total weight of all such words.
For `k > n` both index sets are empty. -/
theorem nsmul_finsum_prod_map_isForestCode {S : Type*} [CommSemiring S] (w : ℕ → S) (k n : ℕ) :
    n • ∑ᶠ v ∈ {v : List ℕ | v.length = n ∧ v.sum + k = n ∧ IsForestCode k v}, (v.map w).prod =
      k • ∑ᶠ v ∈ {v : List ℕ | v.length = n ∧ v.sum + k = n}, (v.map w).prod := by
  sorry

end WeightedCycle

/-! ## Layer 6: multivariate Lagrange inversion -/

namespace MvPowerSeries

section Good

variable {σ R : Type*} [CommRing R]

/-- 6.1: the family `f` with `fᵢ(0) = 0` and `fᵢ = xᵢ φᵢ(f)`: its coefficient of `xᵉ` is that
of the `(|e| + 1)`-st iterate of `f ↦ (xᵢ φᵢ(f))ᵢ` from `0`. -/
def lagrangeSolution (φ : σ → MvPowerSeries σ R) : σ → MvPowerSeries σ R :=
  fun i e ↦ MvPowerSeries.coeff e
    ((fun f : σ → MvPowerSeries σ R ↦ fun j ↦ MvPowerSeries.X j * (φ j).subst f)^[e.degree + 1]
      0 i)

/-- 6.1: the solution has zero constant coefficients. -/
theorem constantCoeff_lagrangeSolution (φ : σ → MvPowerSeries σ R) (i : σ) :
    MvPowerSeries.constantCoeff (lagrangeSolution φ i) = 0 := by
  rw [← MvPowerSeries.coeff_zero_eq_constantCoeff_apply]
  change MvPowerSeries.coeff 0 ((fun f : σ → MvPowerSeries σ R ↦ fun j ↦
    MvPowerSeries.X j * (φ j).subst f)^[(0 : σ →₀ ℕ).degree + 1] 0 i) = 0
  simp

/-- 6.1: **existence** (Goulden–Jackson, Theorem 1.2.9), for arbitrary `φᵢ` and finite `σ`. -/
theorem lagrangeSolution_eq [Finite σ] (φ : σ → MvPowerSeries σ R) (i : σ) :
    lagrangeSolution φ i = MvPowerSeries.X i * (φ i).subst (lagrangeSolution φ) := by
  sorry

/-- 6.1: **uniqueness**, for finite `σ`. -/
theorem eq_lagrangeSolution [Finite σ] {φ f : σ → MvPowerSeries σ R}
    (hf : ∀ i, MvPowerSeries.constantCoeff (f i) = 0)
    (h : ∀ i, f i = MvPowerSeries.X i * (φ i).subst f) : f = lagrangeSolution φ := by
  sorry

/-- 6.1: the solution commutes with changes of coefficient ring. -/
theorem map_lagrangeSolution {S : Type*} [CommRing S] (g : R →+* S)
    (φ : σ → MvPowerSeries σ R) (i : σ) :
    MvPowerSeries.map g (lagrangeSolution φ i) =
      lagrangeSolution (fun j ↦ MvPowerSeries.map g (φ j)) i := by
  sorry

/-- 6.2: the matrix `δᵢⱼ - (xⱼ / φᵢ) ∂φᵢ/∂xⱼ` of Good's formula, with Mathlib's `Ring.inverse`,
which is the inverse of `φᵢ` when `φᵢ(0)` is a unit. -/
def lagrangeGoodMatrix [DecidableEq σ] (φ : σ → MvPowerSeries σ R) :
    Matrix σ σ (MvPowerSeries σ R) :=
  Matrix.of fun i j ↦ (if i = j then 1 else 0) -
    MvPowerSeries.X j * Ring.inverse (φ i) * MvPowerSeries.pderiv j (φ i)

/-- 6.2: **the Lagrange–Good formula** (Goulden–Jackson, Theorem 1.2.9(1); Good, Theorems 9 and
10), over a commutative ring: if every `φᵢ(0)` is a unit, then for every `H` and every
multi-index `n`, `[xⁿ] H(f) = [xⁿ] H φⁿ det(δᵢⱼ - (xⱼ / φᵢ) ∂φᵢ/∂xⱼ)`. -/
theorem coeff_subst_lagrangeSolution [Fintype σ] [DecidableEq σ] {φ : σ → MvPowerSeries σ R}
    (hφ : ∀ i, IsUnit (MvPowerSeries.constantCoeff (φ i))) (H : MvPowerSeries σ R)
    (n : σ →₀ ℕ) :
    MvPowerSeries.coeff n (H.subst (lagrangeSolution φ)) =
      MvPowerSeries.coeff n (H * (∏ i, φ i ^ n i) * (lagrangeGoodMatrix φ).det) := by
  sorry

end Good

end MvPowerSeries

/-! ## Layer 7: tree series -/

/-- 7.1: the Fuss–Catalan numbers `C(sn + 1, n) / (sn + 1)`; the division is exact. -/
def fussCatalan (s n : ℕ) : ℕ :=
  (s * n + 1).choose n / (s * n + 1)

/-- 7.1: the defining division is exact. -/
theorem mul_fussCatalan (s n : ℕ) : (s * n + 1) * fussCatalan s n = (s * n + 1).choose n := by
  sorry

/-- 7.1: the form `((s - 1) n + 1) C_s(n) = C(sn, n)`, for `s ≥ 1`. -/
theorem mul_fussCatalan_eq_choose {s : ℕ} (hs : 1 ≤ s) (n : ℕ) :
    ((s - 1) * n + 1) * fussCatalan s n = (s * n).choose n := by
  sorry

/-- 7.1: for `s = 2` the Fuss–Catalan numbers are the Catalan numbers. -/
theorem fussCatalan_two (n : ℕ) : fussCatalan 2 n = catalan n := by
  sorry

namespace PowerSeries

/-- 7.1: the Fuss–Catalan series `∑ C_s(n) Xⁿ`. -/
def fussCatalanSeries (R : Type*) [CommRing R] (s : ℕ) : R⟦X⟧ :=
  mk fun n ↦ (fussCatalan s n : R)

/-- 7.1: **the functional equation** (Graham–Knuth–Patashnik, (5.59), p. 200, and (7.69),
p. 362): `C_s = 1 + X C_s ^ s`, for every `s`. -/
theorem fussCatalanSeries_eq (R : Type*) [CommRing R] (s : ℕ) :
    fussCatalanSeries R s = 1 + X * fussCatalanSeries R s ^ s := by
  sorry

/-- 7.1: **uniqueness**: every solution of `C = 1 + X C ^ s` is the Fuss–Catalan series. -/
theorem eq_fussCatalanSeries {R : Type*} [CommRing R] {s : ℕ} {C : R⟦X⟧} (h : C = 1 + X * C ^ s) :
    C = fussCatalanSeries R s := by
  sorry

/-- 7.1: **the powers of the Fuss–Catalan series** (Graham–Knuth–Patashnik, (5.60), p. 201):
over a commutative `ℚ`-algebra that is a binomial ring, for every exponent `r` and `n ≥ 1`,
`n [Xⁿ] C_s ^ r = r C(sn + r - 1, n - 1)`. -/
theorem natCast_mul_coeff_powOf_fussCatalanSeries {A : Type*} [CommRing A] [Algebra ℚ A]
    [BinomialRing A] (s : ℕ) (r : A) {n : ℕ} (hn : 1 ≤ n) :
    (n : A) * coeff n (powOf (fussCatalanSeries A s) r) =
      r * Ring.choose ((s * n : ℕ) + r - 1) (n - 1) := by
  sorry

variable (A : Type*) [CommRing A] [Algebra ℚ A]

/-- 7.2: the tree function `T = ∑_{n ≥ 1} n^(n-1) Xⁿ / n!`. -/
def treeFunction : A⟦X⟧ :=
  mk fun n ↦ if n = 0 then 0 else algebraMap ℚ A ((n : ℚ) ^ (n - 1) / n.factorial)

/-- 7.2: **the tree function** (Stanley EC2, Proposition 5.3.1, p. 24): `T = X e^T`. -/
theorem treeFunction_eq : treeFunction A = X * (exp A).subst (treeFunction A) := by
  sorry

/-- 7.2: **the powers of the tree function** (Stanley EC2, Example 5.4.4, (5.66), p. 44): for
`k ≤ n`, `n [Xⁿ] Tᵏ = k nⁿ⁻ᵏ / (n - k)!`. -/
theorem natCast_mul_coeff_treeFunction_pow {k n : ℕ} (hkn : k ≤ n) :
    (n : A) * coeff n (treeFunction A ^ k) =
      algebraMap ℚ A ((k : ℚ) * (n : ℚ) ^ (n - k) / (n - k).factorial) := by
  sorry

end PowerSeries

section LabelledForests

open LaplacianSpectraAndSpanningTrees.SimpleGraph

/-- 7.3: **forests with prescribed roots** (Stanley EC2, Proposition 5.3.2, p. 26): on the
vertex set `Fin n`, the forests rooted at a set `R` of `k` vertices number `k n^(n-k-1)`, in
the division-free form `n · #forests = k nⁿ⁻ᵏ`, which includes `k = n`. -/
theorem mul_card_rootedForests_top (n : ℕ) (R : Finset (Fin n)) :
    n * (rootedForests (⊤ : SimpleGraph (Fin n)) R).card = R.card * n ^ (n - R.card) := by
  sorry

end LabelledForests

section RootedForests

open Finset

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- 7.4: a rooted forest on `V` is a parent function `p : V → Option V`, with `p v = none` at the
roots, in which every vertex reaches a root: adjoining `none` above the roots gives an arborescence
of `Option V` converging to `none`. -/
def IsRootedForest (p : V → Option V) : Prop :=
  TauCeti.IsArborescence none fun o ↦ o.bind p

/-- 7.4: the roots, the vertices without a parent. -/
def rootSet (p : V → Option V) : Finset V := univ.filter fun v ↦ p v = none

/-- 7.4: the number of children of `v`. -/
def numChildren (p : V → Option V) (v : V) : ℕ := (univ.filter fun u ↦ p u = some v).card

/-- 7.4: the edges `{v, u}` with `p v = some u`. -/
def forestEdges (p : V → Option V) : Finset (Sym2 V) :=
  univ.filter fun e ↦ ∃ v u, p v = some u ∧ e = s(v, u)

/-- 7.4: the edges `{v, p v}` of the tree on `Option V` obtained by adjoining `none`. -/
def treeEdges (p : V → Option V) : Finset (Sym2 (Option V)) :=
  univ.image fun v ↦ s(some v, p v)

/-- 7.4: every vertex is a root or a child of exactly one vertex. No acyclicity is needed. -/
theorem sum_numChildren_add_card_rootSet (p : V → Option V) :
    ∑ v, numChildren p v + (rootSet p).card = Fintype.card V := by
  sorry

/-- 7.4: in a rooted forest every vertex descends from exactly one root. -/
theorem IsRootedForest.existsUnique_root {p : V → Option V} (hp : IsRootedForest p) (v : V) :
    ∃! r, r ∈ rootSet p ∧ Relation.ReflTransGen (fun a b ↦ p a = some b) v r := by
  sorry

/-- 7.4: **parent functions and edge sets**: the rooted forests with root set `R` are the forests
rooted at `R` of 7.3. -/
theorem bijOn_forestEdges (R : Finset V) :
    Set.BijOn forestEdges {p : V → Option V | IsRootedForest p ∧ rootSet p = R}
      (LaplacianSpectraAndSpanningTrees.SimpleGraph.rootedForests (⊤ : SimpleGraph V) R :
        Set (Finset (Sym2 V))) := by
  sorry

/-- 7.4: **adjoining a vertex above the roots**: the rooted forests with root set `R` are the trees
on `Option V` in which the neighbours of `none` are the vertices of `R`. -/
theorem bijOn_treeEdges (R : Finset V) :
    Set.BijOn treeEdges {p : V → Option V | IsRootedForest p ∧ rootSet p = R}
      {T | T ∈ (⊤ : SimpleGraph (Option V)).spanningTrees ∧ ∀ v, s(none, some v) ∈ T ↔ v ∈ R} := by
  sorry

open Classical in
/-- 7.5: **the forest polynomial**: for a root set `R ≠ V`, with weight `x v` for each child of `v`,
`∑_F ∏_v x_v^(#children v) = (∑_{v ∈ R} x_v) (∑_v x_v)^(n - #R - 1)`. -/
theorem sum_prod_pow_numChildren_of_rootSet_eq {S : Type*} [CommSemiring S] (x : V → S)
    {R : Finset V} (hR : R ≠ univ) :
    ∑ p ∈ univ.filter (fun p : V → Option V ↦ IsRootedForest p ∧ rootSet p = R),
        ∏ v, x v ^ numChildren p v =
      (∑ v ∈ R, x v) * (∑ v, x v) ^ (Fintype.card V - R.card - 1) := by
  sorry

open Classical in
/-- 7.5: the forest polynomial at `R = V` is `1`. -/
theorem sum_prod_pow_numChildren_of_rootSet_eq_univ {S : Type*} [CommSemiring S] (x : V → S) :
    ∑ p ∈ univ.filter (fun p : V → Option V ↦ IsRootedForest p ∧ rootSet p = univ),
        ∏ v, x v ^ numChildren p v = 1 := by
  sorry

open Classical in
/-- 7.5: the sum of the forest polynomials over the root sets of size `k`, for `1 ≤ k ≤ n`. -/
theorem sum_prod_pow_numChildren_of_card_rootSet_eq {S : Type*} [CommSemiring S] (x : V → S)
    {k : ℕ} (hk : 1 ≤ k) (hkn : k ≤ Fintype.card V) :
    ∑ p ∈ univ.filter (fun p : V → Option V ↦ IsRootedForest p ∧ (rootSet p).card = k),
        ∏ v, x v ^ numChildren p v =
      ((Fintype.card V - 1).choose (k - 1) : S) * (∑ v, x v) ^ (Fintype.card V - k) := by
  sorry

open Classical in
/-- 7.5: all rooted forests, with a factor `u` for each root, on a nonempty vertex set. -/
theorem sum_pow_card_rootSet_mul_prod_pow_numChildren {S : Type*} [CommSemiring S] [Nonempty V]
    (u : S) (x : V → S) :
    ∑ p ∈ univ.filter (fun p : V → Option V ↦ IsRootedForest p),
        u ^ (rootSet p).card * ∏ v, x v ^ numChildren p v =
      u * (u + ∑ v, x v) ^ (Fintype.card V - 1) := by
  sorry

open Classical in
/-- 7.5: there are `(n + 1)^(n - 1)` rooted forests on `n` vertices, `n = 0` included. -/
theorem card_isRootedForest :
    (univ.filter fun p : V → Option V ↦ IsRootedForest p).card =
      (Fintype.card V + 1) ^ (Fintype.card V - 1) := by
  sorry

open Classical in
/-- 7.5: rooted forests with a given root set `R ≠ V` and given numbers of children. -/
theorem card_rootSet_numChildren_eq_mul {R : Finset V} (hR : R ≠ univ) (δ : V → ℕ)
    (hδ : ∑ v, δ v + R.card = Fintype.card V) :
    (univ.filter fun p : V → Option V ↦
        IsRootedForest p ∧ rootSet p = R ∧ numChildren p = δ).card * ∏ v, (δ v).factorial =
      (∑ v ∈ R, δ v) * (Fintype.card V - R.card - 1).factorial := by
  sorry

open Classical in
/-- 7.5: **ordered degree sequences** (Stanley EC2, Theorem 5.3.4): rooted forests with `k ≥ 1`
roots and given numbers of children. -/
theorem card_numChildren_eq {k : ℕ} (hk : 1 ≤ k) (δ : V → ℕ)
    (hδ : ∑ v, δ v + k = Fintype.card V) :
    (univ.filter fun p : V → Option V ↦
        IsRootedForest p ∧ (rootSet p).card = k ∧ numChildren p = δ).card =
      (Fintype.card V - 1).choose (k - 1) * Nat.multinomial univ δ := by
  sorry

open Classical in
/-- 7.5: **types** (Stanley EC2, Corollary 5.3.5): rooted forests with a given multiset of numbers
of children, denominators cleared. -/
theorem card_numChildren_multiset_eq_mul {k : ℕ} (hk : 1 ≤ k) (m : Multiset ℕ)
    (hcard : m.card = Fintype.card V) (hsum : m.sum + k = Fintype.card V) :
    (univ.filter fun p : V → Option V ↦
        IsRootedForest p ∧ univ.val.map (numChildren p) = m).card *
        ((m.map Nat.factorial).prod * ∏ i ∈ m.toFinset, (m.count i).factorial) =
      (Fintype.card V - 1).choose (k - 1) * (Fintype.card V - k).factorial *
        (Fintype.card V).factorial := by
  sorry

open Classical in
/-- 7.6: the number of rooted forests on `Fin n` with `k` roots. -/
def forestCount (k n : ℕ) : ℕ :=
  (univ.filter fun p : Fin n → Option (Fin n) ↦ IsRootedForest p ∧ (rootSet p).card = k).card

open Classical in
/-- 7.6: the number of rooted forests on `Fin n`. -/
def allForestCount (n : ℕ) : ℕ :=
  (univ.filter fun p : Fin n → Option (Fin n) ↦ IsRootedForest p).card

end RootedForests

namespace PowerSeries

variable (A : Type*) [CommRing A] [Algebra ℚ A]

/-- 7.6: **powers of the tree function count rooted forests** (Stanley EC2, (5.40)):
`Tᵏ = k! ∑ₙ p_k(n) Xⁿ / n!`; for `k = 1`, `T` is the series of rooted trees. -/
theorem treeFunction_pow_eq (k : ℕ) :
    treeFunction A ^ k =
      (k.factorial : A⟦X⟧) * mk fun n ↦ algebraMap ℚ A (forestCount k n / n.factorial) := by
  sorry

/-- 7.6: **all rooted forests** (Stanley EC2, Proposition 5.3.1): `e^T = ∑ₙ p(n) Xⁿ / n!`. -/
theorem exp_subst_treeFunction :
    (exp A).subst (treeFunction A) =
      mk fun n ↦ algebraMap ℚ A (allForestCount n / n.factorial) := by
  sorry

end PowerSeries

end TauCetiRoadmap.FormalLagrangeInversion

-- Supplier declarations named in the README.

#check @HahnSeries.order
#check @LaurentSeries.coeff_neg_one_derivative
#check @LaurentSeries.derivative
#check @LaurentSeries.powerSeriesPart
#check @List.rotate
#check @Matrix.det_one_add_replicateCol_mul_replicateRow
#check @Matrix.det_smul
#check @MvPowerSeries.coeff_subst
#check @MvPowerSeries.isUnit_iff_constantCoeff
#check @MvPowerSeries.primitive
#check @MvPowerSeries.pderiv_primitive
#check @MvPowerSeries.coeff_primitive_pderiv
#check @MvPowerSeries.eq_primitive_iff
#check @Nat.add_one_mul_choose_eq
#check @Polynomial.eval
#check @PowerSeries.HasSubst
#check @PowerSeries.HasSubst.of_constantCoeff_zero'
#check @PowerSeries.binomialSeries
#check @PowerSeries.binomialSeries_coeff
#check @PowerSeries.catalanSeries
#check @PowerSeries.catalanSeries_sq_mul_X_add_one
#check @PowerSeries.coeff_one_substInvOfIsUnit
#check @PowerSeries.coeff_subst_finite'
#check @PowerSeries.constantCoeff_substInvOfIsUnit
#check @PowerSeries.derivative
#check @PowerSeries.derivative.ext
#check @PowerSeries.derivative_exp
#check @PowerSeries.derivative_log_mul_one_add_X
#check @PowerSeries.derivative_subst
#check @PowerSeries.eq_substInvOfIsUnit_of_subst_eq_X
#check @PowerSeries.exists_pow_eq_of_constantCoeff_eq_pow
#check @PowerSeries.exp
#check @PowerSeries.exp_pow_eq_rescale_exp
#check @PowerSeries.invOfUnit
#check @PowerSeries.logOf
#check @PowerSeries.logOf_inj
#check @PowerSeries.logOf_mul
#check @PowerSeries.logOf_subst_exp
#check @PowerSeries.map
#check @PowerSeries.map_substInvOfIsUnit
#check @PowerSeries.map_subst
#check @HahnSeries.map
#check @PowerSeries.substInvOfIsUnit
#check @PowerSeries.subst_comp_subst_apply
#check @PowerSeries.subst_exp_logOf
#check @TauCeti.LaurentSeries.coeff_neg_one_substAlgHom_mul_derivative
#check @Matrix.det
#check @TauCeti.LaurentSeries.substAlgHom_comp_substAlgHom_apply
#check @TauCeti.LaurentSeries.substAlgHom_X
#check @TauCeti.IsArborescence
#check @TauCeti.arborescenceSum
#check @TauCeti.det_submatrix_outLaplacian
#check @SimpleGraph.rootedForests
#check @SimpleGraph.spanningTrees
#check @Nat.multinomial
#check @Finset.sum_pow_eq_sum_piAntidiag
#check @Relation.ReflTransGen
#check @PowerSeries.subst_substInvOfIsUnit_left
