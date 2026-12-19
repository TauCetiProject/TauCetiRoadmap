import Mathlib
import TauCeti.Combinatorics.BooleanFunction.Degree
import TauCeti.Combinatorics.DecisionTree.Sensitivity

/-!
# Decision tree complexity, part II: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the definitions
they need; every definition has a real body. It is read as suggested forms, not as an exhaustive
checklist.

A Boolean function on `n` variables is a map `f : (Fin n → Bool) → Bool`. The measures `D(f)`,
`C(f)`, `s(f)`, `bs(f)` and `deg(f)` are Tau Ceti's `TauCeti.decisionTreeDepth`,
`TauCeti.certComplexity`, `TauCeti.sensitivity`, `TauCeti.blockSensitivity` and
`TauCeti.exactDegree`, the definitions of the roadmap DecisionTreeComplexity. New here are the
block composition of two functions, the largest degree of an induced subgraph of the cube and the
separating functions of Layer 4.

The routes of the README use these theorems of Tau Ceti, which are not restated here:
`TauCeti.sensitivity_le_blockSensitivity`, `TauCeti.blockSensitivity_le_certComplexity`,
`TauCeti.certComplexity_le_decisionTreeDepth`, `TauCeti.decisionTreeDepth_le`,
`TauCeti.existsUnique_exactlyRepresents`, `TauCeti.totalDegree_eq_exactDegree`,
`TauCeti.exactDegree_eq_zero_iff` and `TauCeti.exactDegree_le_decisionTreeDepth`.

Five results on these measures are not stated here because the outside development
`cslib-community/cslib-frontier` proves them (README, Scope and ownership):
Nisan's theorem for monotone functions
(`Cslib.QueryComplexity.certificateComplexity_eq_sensitivity_of_monotone`,
`Cslib.QueryComplexity.blockSensitivity_eq_sensitivity_of_monotone`,
`Cslib.DecisionTree.complexity_le_sensitivity_sq_of_monotone`), the evasiveness of nonconstant
symmetric functions (`Cslib.DecisionTree.complexity_eq_card_of_isSymmetric`), the inequality of
Nisan and Szegedy (`Cslib.QueryComplexity.one_sub_two_mul_mul_blockSensitivity_le`), the
approximate degree of `OR` (`Cslib.QueryComplexity.approxDegree_threshold_one_right_le_sqrt` and
`Cslib.QueryComplexity.card_le_six_mul_approxDegree_threshold_one_right_sq`) and Midrijānis's
bound (`Cslib.DecisionTree.complexity_le_degree_mul_blockSensitivity`,
`Cslib.DecisionTree.complexity_le_two_mul_degree_pow_three`).
-/

noncomputable section

open Finset TauCeti
open scoped Classical Polynomial

namespace TauCetiRoadmap.DecisionTreeComplexityPartII

variable {n : ℕ}

/-! ## Layer 1: full degree and composition -/

/-- 1.1 The lemma of Shi and Yao: for `n ≥ 1`, `f` has degree `n` exactly when it takes the
value true on different numbers of inputs of even and of odd weight. -/
theorem exactDegree_eq_iff_card_even_ne_card_odd (hn : 0 < n) (f : (Fin n → Bool) → Bool) :
    exactDegree f = n ↔
      #{x | f x = true ∧ Even #{i | x i = true}} ≠ #{x | f x = true ∧ Odd #{i | x i = true}} := by
  sorry

/-- 1.2 The block composition `f ∘ g` of `f` on `m` variables with `g` on `k` variables: a
function on `m * k` variables, the variable `(i, j)` being `finProdFinEquiv (i, j)`, whose value
is `f` applied to the values of `g` on the `m` blocks. -/
def blockCompose {m k : ℕ} (f : (Fin m → Bool) → Bool) (g : (Fin k → Bool) → Bool) :
    (Fin (m * k) → Bool) → Bool :=
  fun x => f fun i => g fun j => x (finProdFinEquiv (i, j))

/-- 1.2 The degree is multiplicative under block composition. -/
theorem exactDegree_blockCompose {m k : ℕ} (f : (Fin m → Bool) → Bool) (g : (Fin k → Bool) → Bool) :
    exactDegree (blockCompose f g) = exactDegree f * exactDegree g := by
  sorry

/-! ## Layer 2: monotone and symmetric functions -/

/-- 2.1 A monotone function has sensitivity at most its degree. -/
theorem sensitivity_le_exactDegree_of_monotone {f : (Fin n → Bool) → Bool} (hf : Monotone f) :
    sensitivity f ≤ exactDegree f := by
  sorry

/-- 2.2 Turán's bound: a nonconstant symmetric function has `s(f) ≥ ⌈(n + 1)/2⌉`. -/
theorem succ_le_two_mul_sensitivity_of_symmetric {f : (Fin n → Bool) → Bool}
    (hsym : ∀ x y : Fin n → Bool, #{i | x i = true} = #{i | y i = true} → f x = f y)
    (hf : ∃ x y, f x ≠ f y) :
    n + 1 ≤ 2 * sensitivity f := by
  sorry

/-! ## Layer 3: the Gotsman–Linial equivalence -/

/-- 3.1 The largest degree of the subgraph of the cube induced on `H`: the largest number of
neighbours in `H` of a vertex of `H` (`0` when `H` is empty). -/
def maxDegreeIn (H : Finset (Fin n → Bool)) : ℕ :=
  H.sup fun x => #{i | flipBlock x {i} ∈ H}

/-- 3.1 The equivalence of Gotsman and Linial, for every function `h : ℕ → ℝ`: the bound
`h(n)` on the larger of the largest degrees of `H` and of its complement, for every set `H` of
vertices of the `n`-cube with `|H| ≠ 2^(n-1)`, holds for all `n` exactly when `s(f) ≥ h(deg f)`
holds for every Boolean function. The condition `|H| ≠ 2^(n-1)` is stated as `2|H| ≠ 2^n`. -/
theorem forall_le_maxDegreeIn_iff_forall_le_sensitivity (h : ℕ → ℝ) :
    (∀ (m : ℕ) (H : Finset (Fin m → Bool)), 2 * #H ≠ 2 ^ m →
        h m ≤ (max (maxDegreeIn H) (maxDegreeIn Hᶜ) : ℕ)) ↔
      ∀ (m : ℕ) (f : (Fin m → Bool) → Bool), h (exactDegree f) ≤ sensitivity f := by
  sorry

/-! ## Layer 4: separating functions -/

/-- 4.1 The function `OR` on `n` variables. -/
def orFun (n : ℕ) : (Fin n → Bool) → Bool :=
  fun x => decide (∃ i, x i = true)

/-- 4.1 The function `AND` on `n` variables. -/
def andFun (n : ℕ) : (Fin n → Bool) → Bool :=
  fun x => decide (∀ i, x i = true)

/-- 4.1 The `AND` of `k` `OR`s of `k` variables each. -/
def andOfOrs (k : ℕ) : (Fin (k * k) → Bool) → Bool :=
  blockCompose (andFun k) (orFun k)

/-- 4.1 `AND` of `OR`s: `s = C = k` and `deg = D = k²`. -/
theorem measures_andOfOrs (k : ℕ) :
    sensitivity (andOfOrs k) = k ∧ certComplexity (andOfOrs k) = k ∧
      exactDegree (andOfOrs k) = k ^ 2 ∧ decisionTreeDepth (andOfOrs k) = k ^ 2 := by
  sorry

/-- 4.2 The function `E₁₂` on three variables, true when one or two of them are true. -/
def e12 : (Fin 3 → Bool) → Bool :=
  fun x => decide (#{i | x i = true} = 1 ∨ #{i | x i = true} = 2)

/-- 4.2 The `k`-fold iterate of `E₁₂` on `3 ^ k` variables: the identity of one variable for
`k = 0`, and `E₁₂` composed with three copies of the `k`-th iterate at the next step. -/
def iterE12 : (k : ℕ) → (Fin (3 ^ k) → Bool) → Bool
  | 0 => fun x => x 0
  | k + 1 => fun x => blockCompose e12 (iterE12 k) (x ∘ Fin.cast (pow_succ' 3 k).symm)

/-- 4.2 The iterated `E₁₂`: `s = D = 3^k` and `deg = 2^k`. -/
theorem measures_iterE12 (k : ℕ) :
    sensitivity (iterE12 k) = 3 ^ k ∧ decisionTreeDepth (iterE12 k) = 3 ^ k ∧
      exactDegree (iterE12 k) = 2 ^ k := by
  sorry

/-- 4.3 Rubinstein's block function on `m` variables: exactly two variables are true, and
they are `2j` and `2j + 1` for some `j`. -/
def rubinsteinBlock (m : ℕ) : (Fin m → Bool) → Bool :=
  fun y => decide (#{i | y i = true} = 2 ∧
    ∃ i j : Fin m, Even i.val ∧ j.val = i.val + 1 ∧ y i = true ∧ y j = true)

/-- 4.3 Rubinstein's function on `(2k)²` variables: the `OR` of `2k` copies of the block
function on `2k` variables. -/
def rubinstein (k : ℕ) : (Fin (2 * k * (2 * k)) → Bool) → Bool :=
  blockCompose (orFun (2 * k)) (rubinsteinBlock (2 * k))

/-- 4.3 Rubinstein's function has `s = 2k` and `bs ≥ 2k²`, so `bs ≥ s²/2`. -/
theorem measures_rubinstein (k : ℕ) :
    sensitivity (rubinstein k) = 2 * k ∧ 2 * k ^ 2 ≤ blockSensitivity (rubinstein k) := by
  sorry

end TauCetiRoadmap.DecisionTreeComplexityPartII
