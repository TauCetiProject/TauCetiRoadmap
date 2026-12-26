module

public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.LinearAlgebra.AffineSpace.Combination
public import Mathlib.LinearAlgebra.AffineSpace.Midpoint

/-!
# Activation of projected products, part III: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline theorems
that are statable against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the few
definitions they need, all with real bodies. The README's API lemmas, Checks and worked examples are
not restated here.

Stated here:

* averaging under two spins (README 1.3(d)): `exists_le_of_two_spins`;
* the multinomial loss (README 1.5(b)): `eventually_exp_neg_le_registerMult`;
* the storm estimate (README 2.10(b)): `storm_estimate`.

Not statable at the pins:

* the hydro theorem (README 3.16), that the engine of a representative of a nominal inner datum is a
  hydro engine: it lacks scenes, frames and the measure Λ on momentum spaces
  (PressureLawsAndTaggedPackets §§1.1 and 1.2), configurations, signals, tapes, splits, engines,
  inner data, their states and representatives (PressureLawsAndTaggedPacketsPartII §§1.2, 1.5, 2.6
  and 3.10); none of these is a carrier of the pinned Mathlib or Tau Ceti;
* the yield estimate (README 3.14(f)): it lacks prices at a width, sector prices, devices, readers
  and bills (ArithmeticTensorProductFormulaPartII Layers 3, 5 and 6).

Both also use fleets with the condition Wet and their payoffs, which are simple definitions of this
roadmap (README 2.18) and are not stated here, since no statable headline theorem uses them.
-/

@[expose] public section

noncomputable section

universe u

open scoped Matrix

namespace TauCetiRoadmap.ActivationOfProjectedProductsPartIII

/-! ## Layer 1: leading terms, registers and pivot steps -/

section Pivot

variable {K : Type*} [Field K]

/-- 1.3 A vector `x ∈ K^ι` is **bounded at depth `t`** for `p ∈ ℝ^ι` and the absolute value `v`
if `v (x i) ≤ exp (p i - t)` for every `i`. -/
def IsBoundedAtDepth {ι : Type*} (v : AbsoluteValue K ℝ) (p : ι → ℝ) (t : ℝ) (x : ι → K) : Prop :=
  ∀ i, v (x i) ≤ Real.exp (p i - t)

/-- 1.3 A **spin** for the absolute value `v` on `K`: square matrices `A`, `B` on a finite set `ι`
with `A * B = 1` and all entries of absolute value at most `1`, together with an injective map
`wt` from `ι` into a linear order `O`. -/
structure Spin (v : AbsoluteValue K ℝ) (ι : Type*) [Fintype ι] [DecidableEq ι] (O : Type*)
    [LinearOrder O] where
  /-- The first matrix of the spin. -/
  A : Matrix ι ι K
  /-- The second matrix of the spin, inverse to the first. -/
  B : Matrix ι ι K
  mul_eq_one : A * B = 1
  abv_A_le_one : ∀ i j, v (A i j) ≤ 1
  abv_B_le_one : ∀ i j, v (B i j) ≤ 1
  /-- The order of the indices. -/
  wt : ι → O
  wt_injective : Function.Injective wt

namespace Spin

variable {v : AbsoluteValue K ℝ} {ι : Type*} [Fintype ι] [DecidableEq ι] {O : Type*}
  [LinearOrder O]

/-- 1.3 A vector `x` **leads at `i`** for the spin `s` if `(A x) i = 1` and `(A x) j = 0` for every
`j` with `wt j < wt i`. -/
def Leads (s : Spin v ι O) (i : ι) (x : ι → K) : Prop :=
  (s.A *ᵥ x) i = 1 ∧ ∀ j, s.wt j < s.wt i → (s.A *ᵥ x) j = 0

/-- 1.3 A **pivot step** from `p` to `q` for the spin `s`: a matrix `C` whose column `i`, for every
`i`, leads at `i`, is bounded at depth `q i` for `p`, and has the greatest such depth: `t ≤ q i`
whenever some vector leading at `i` is bounded at depth `t` for `p`. -/
def IsPivotStep (s : Spin v ι O) (p q : ι → ℝ) (C : Matrix ι ι K) : Prop :=
  ∀ i, s.Leads i (fun j ↦ C j i) ∧ IsBoundedAtDepth v p (q i) (fun j ↦ C j i) ∧
    ∀ (x : ι → K) (t : ℝ), s.Leads i x → IsBoundedAtDepth v p t x → t ≤ q i

/-- 1.3 A set `u ⊆ ℝ^ι` is **stable** under the spin `s` if every pivot step from a point of `u`
goes to a point of `u`. -/
def IsStable (s : Spin v ι O) (u : Set (ι → ℝ)) : Prop :=
  ∀ p ∈ u, ∀ (q : ι → ℝ) (C : Matrix ι ι K), s.IsPivotStep p q C → q ∈ u

end Spin

/-- 1.3(d) **Averaging under two spins.** Let `K` be a field with a nonarchimedean absolute value
`v`, `ι` a finite set and `u ⊆ ℝ^ι` closed, closed under midpoints and containing `p`. Let `u` be
stable under two spins `s` and `t`, with values in any linear orders, and let `o ∈ ι` come first
for `s`, with row `o` of `A_s` all ones, and last for `t`, with `exp (-e) ≤ v (B_t j o)` for every
`j`. Then some `r ∈ u` has every coordinate at least the average of `p` minus `e`. -/
theorem exists_le_of_two_spins (v : AbsoluteValue K ℝ) (hv : IsNonarchimedean v)
    {ι : Type*} [Fintype ι] [DecidableEq ι] {O₁ O₂ : Type*} [LinearOrder O₁] [LinearOrder O₂]
    (u : Set (ι → ℝ)) (hu : IsClosed u) (hmid : ∀ x ∈ u, ∀ y ∈ u, midpoint ℝ x y ∈ u)
    {p : ι → ℝ} (hp : p ∈ u) (s : Spin v ι O₁) (t : Spin v ι O₂) (hs : s.IsStable u)
    (ht : t.IsStable u) (o : ι) (hso : ∀ j, s.wt o ≤ s.wt j) (hrow : ∀ j, s.A o j = 1)
    (hto : ∀ j, t.wt j ≤ t.wt o) (e : ℝ) (hcol : ∀ j, Real.exp (-e) ≤ v (t.B j o)) :
    ∃ r ∈ u, ∀ j, (∑ i, p i) / Fintype.card ι - e ≤ r j :=
  sorry

end Pivot

section Loss

/-- 1.2 The **register** `Reg(I, D)` of the copies `I` and the totals `D : σ → ℕ`: the families
`m = (m s)_s` of weak compositions `m s : I → ℕ` with `∑ i, m s i = D s` for every slot `s`. -/
def register {σ : Type*} (I : Type*) [Fintype I] (D : σ → ℕ) : Set (σ → I → ℕ) :=
  {m | ∀ s, ∑ i, m s i = D s}

/-- 1.2 The product of multinomial coefficients `mult(m) = ∏_s D(s)! / ∏_i m_s(i)!` of a member
`m` of a register, with `D(s) = ∑ i, m s i`. -/
def registerMult {σ : Type*} [Fintype σ] {I : Type*} [Fintype I] (m : σ → I → ℕ) : ℕ :=
  ∏ s, Nat.multinomial Finset.univ (m s)

/-- 1.5(b) **The multinomial loss.** Let `K` be a field of characteristic `0` with a
nonarchimedean absolute value `v`, `k ≥ 0`, `σ` a finite set, `M : σ → ℝ` and `ε > 0`. For all
sufficiently large real `t`: for every absolute value `w` on `K` with
`log (w x) = k * log (v x) / t` for `x ≠ 0`, every finite set `I`, every `D : σ → ℕ` with
`D s ≤ M s * t * #I` for all `s`, and every `m ∈ Reg(I, D)`, `exp (-(ε * #I)) ≤ w (mult m)`. -/
theorem eventually_exp_neg_le_registerMult {K : Type*} [Field K] [CharZero K]
    (v : AbsoluteValue K ℝ) (hv : IsNonarchimedean v) {k : ℝ} (hk : 0 ≤ k) {σ : Type*}
    [Fintype σ] (M : σ → ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ t in Filter.atTop, ∀ w : AbsoluteValue K ℝ,
      (∀ x, x ≠ 0 → Real.log (w x) = k * Real.log (v x) / t) →
      ∀ (I : Type u) [Fintype I] (D : σ → ℕ),
        (∀ s, (D s : ℝ) ≤ M s * t * Fintype.card I) →
        ∀ m ∈ register I D, Real.exp (-(ε * Fintype.card I)) ≤ w (registerMult m : K) :=
  sorry

end Loss

/-! ## Layer 2: route determinants and a geometric model of route packings -/

section Storm

/-- 2.6 A **route** of shape `(l, m, n)`: nodes `(i, k)` (column `i`, row `k`) and marks `(i, j)`
(column `i`, lane `j`) such that two nodes with `i ≤ i'` and `k' ≤ k` are equal, two marks with
`i ≤ i'` and `j ≤ j'` are equal, the columns carrying nodes form an initial segment, and a marked
column carries a node. -/
structure Route (l m n : ℕ) where
  /-- The nodes of the route. -/
  nodes : Finset (Fin l × Fin m)
  /-- The marks of the route. -/
  marks : Finset (Fin l × Fin n)
  nodes_eq : ∀ a ∈ nodes, ∀ b ∈ nodes, a.1 ≤ b.1 → b.2 ≤ a.2 → a = b
  marks_eq : ∀ a ∈ marks, ∀ b ∈ marks, a.1 ≤ b.1 → a.2 ≤ b.2 → a = b
  nodes_initial : ∀ a ∈ nodes, ∀ i ≤ a.1, ∃ k, (i, k) ∈ nodes
  marks_noded : ∀ a ∈ marks, ∃ k, (a.1, k) ∈ nodes

/-- 2.6 `Packs x y a`: some finite family of routes uses each `(i, j)` as a mark at most `x (i, j)`
times and each `(i, k)` as a node at most `y (i, k)` times, with `a` marks in all. -/
def Packs {l m n : ℕ} (x : Fin l × Fin n → ℕ) (y : Fin l × Fin m → ℕ) (a : ℕ) : Prop :=
  ∃ F : List (Route l m n), (∀ c, F.countP (fun r ↦ decide (c ∈ r.marks)) ≤ x c) ∧
    (∀ c, F.countP (fun r ↦ decide (c ∈ r.nodes)) ≤ y c) ∧
    (F.map fun r ↦ r.marks.card).sum = a

/-- 2.6 The **bonus** of the capacities `x`, `y`: the largest number of marks of a packing. -/
def bonus {l m n : ℕ} (x : Fin l × Fin n → ℕ) (y : Fin l × Fin m → ℕ) : ℕ :=
  sSup {a | Packs x y a}

/-- 2.10 A **patch** of shape `(l, m, n)` in a set `I`: injective maps from the mark slots
`[l] × [n]` and from the node slots `[l] × [m]` into `I`, with disjoint images. -/
structure Patch (I : Type*) (l m n : ℕ) where
  /-- The mark slots. -/
  x : Fin l × Fin n → I
  /-- The node slots. -/
  y : Fin l × Fin m → I
  x_injective : Function.Injective x
  y_injective : Function.Injective y
  x_ne_y : ∀ a b, x a ≠ y b

/-- 2.10 The **win** of a patch at a state `z : I → ℕ`: the bonus of the capacities that `z` puts
on its mark and node slots. -/
def Patch.win {I : Type*} {l m n : ℕ} (P : Patch I l m n) (z : I → ℕ) : ℕ :=
  bonus (fun c ↦ z (P.x c)) (fun c ↦ z (P.y c))

/-- Conventions. The **ratio** `ρ(a) = max(a, 0) / (max(a, 0) + 1)` of the geometric law of mean
`max(a, 0)`. -/
def geomRatio (a : ℝ) : ℝ :=
  max a 0 / (max a 0 + 1)

/-- Conventions. The mass at `z : I → ℕ` of `iid(A)`, the product of the geometric laws
`n ↦ (1 - ρ(A i)) ρ(A i)^n`. -/
def iidMass {I : Type*} [Fintype I] (A : I → ℝ) (z : I → ℕ) : ℝ :=
  ∏ i, (1 - geomRatio (A i)) * geomRatio (A i) ^ z i

/-- 2.10 The **storm condition**: `0 < q ≤ 1/10`, `1 ≤ n ≤ q² l`, `1/q ≤ a`, `0 < b` and
`l (a + b) ≤ m b`. -/
def StormCondition (l m n : ℕ) (a b q : ℝ) : Prop :=
  0 < q ∧ q ≤ 1 / 10 ∧ 1 ≤ n ∧ (n : ℝ) ≤ q ^ 2 * l ∧ 1 / q ≤ a ∧ 0 < b ∧
    (l : ℝ) * (a + b) ≤ m * b

/-- 2.10(b) **The storm estimate.** Let `P` be a patch of shape `(l, m, n)` in a finite set `I` and
`A : I → [0, ∞)` with `A = a` on the mark slots and `A = b` on the node slots. If the storm
condition holds and the win of `P` has mean `p` under `iid(A)`, then `(1 - 20 q) l n a ≤ p`. -/
theorem storm_estimate {I : Type*} [Fintype I] {l m n : ℕ} (P : Patch I l m n) (A : I → ℝ)
    (hA : ∀ i, 0 ≤ A i) {a b q : ℝ} (hx : ∀ c, A (P.x c) = a) (hy : ∀ c, A (P.y c) = b)
    (h : StormCondition l m n a b q) {p : ℝ}
    (hp : HasSum (fun z : I → ℕ ↦ iidMass A z * P.win z) p) :
    (1 - 20 * q) * l * n * a ≤ p :=
  sorry

end Storm

end TauCetiRoadmap.ActivationOfProjectedProductsPartIII
