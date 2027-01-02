module

public import Mathlib.Data.Fintype.Pi
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.LinearAlgebra.Pi
public import Mathlib.Logic.Equiv.Fintype
public import Mathlib.Probability.Distributions.Gaussian.Real

/-!
# Extraction of Gaussian flags, part V: target signatures

This file is not the roadmap: the roadmap is `README.md`. This file states, against the pinned
Mathlib and each with `sorry`, the roadmap's headline theorems that are statable at the pins,
together with the few definitions their statements need.

The headline theorems of the roadmap are these four.

* *A short menu* (README 1.3): for finite `I` and `U`, a finite set `ℱ` of permutations of the
  bit strings on `I` and `m` with `|ℱ|·2^|I| ≤ 2^m` and `m(m + 1) + |I| ≤ |U|`, one set of at most
  `L + 1` permutations of the bit strings on `U`, `L = 4|I|(m + 1)(2m + 1)`, realises the copy of
  every `g ∈ ℱ` along every injection `e : I → U`, on every read set `r` of at least
  `m(m + 1) + |I|` positions such that `g` descends to the set of `i` with `e(i) ∈ r`, as a word of
  `L` letters acting within `σ(r)` for a relabelling `σ` of `U`. Stated below as `short_menu`.
* *The rank of a random 0/1 map* (README 2.7(b), with its general form 2.7(d)): for a family `T`
  of subobjects semistable at `ε`, a uniform 0/1 matrix with `2m` columns and `m = b + b²` rows
  sends a product of `2m` independent uniform members of `T` to a subobject of expected dimension
  at least `m(dim V − 4ε) − 4b·dim V`, at expected cost at most `8b·dim V + 10m·ε`. The form
  2.7(d), over a division ring with finite uniform averages, is stated below as
  `expected_rank_zeroOneMap` and `expected_cost_zeroOneMap`.
* *The wall* (README 3.12(a)): the cuts of an ensemble modulo `p`-tiny leakage form a bounded
  modular lattice.
* *One-step Gaussian expansions* (README 4.24): the second-order expansion of the Gaussian
  squared hinge `φ_s(x) = E max(sZ + x, 0)²` with remainder `min(1, 2|y|/s)·y²`, the heat identity
  `φ_u(x) = E φ_s(x + tZ)` for `t² + s² = u²`, and the heat step with remainder
  `2E|Z|³·(|t|/s)·t²`. Stated below as `hingeSq_expansion`, `hingeSq_heat` and
  `hingeSq_heat_step`.

Not statable at the pins: the rank of a random 0/1 map in the form 2.7(b) at a scale, and the
wall 3.12(a), with every statement of README 1.4 and of Layers 2 and 3 at a scale. Their
carriers are the hyperfinite universe of the HyperfiniteLengthCategories family: internal types,
transfer, testable types and legal families; scales, the residue field `R_G` of a scale with its
orders of magnitude, residue sums and averages; length categories at a scale, with the modular
lattice of subobjects of an object and its `R_G`-valued dimension; flags of an object with their
pairing, distance and hinge statistics; and the packets, tapes, menus and sectors built on them.
Mathlib's `Hyperreal`, an ultrapower of `ℝ`, has no internal types, scales, residue fields at a
scale, length categories or flags, and Tau Ceti has none of them at the pins either; ensembles,
rays, walls, calibrated systems, waves, cables, trays and projectors are defined from them.
-/

@[expose] public section

noncomputable section

open MeasureTheory ProbabilityTheory Module

namespace TauCetiRoadmap.ExtractionOfGaussianFlagsPartV

/-! ## Layer 1: tables of permutations as short gate words -/

/-- README 1.2: the padded word length `hlength(m, n) = 4n(m + 1)(2m + 1)` of a table of
permutations of `2^n` data with addresses of `m` bits. -/
def hlength (m n : ℕ) : ℕ :=
  4 * n * (m + 1) * (2 * m + 1)

/-- README 1.3 (ControlledPermutationNetworks §1.4): a permutation `g` of the bit strings on `W`
*descends* to `s ⊆ W` if `g x` and `g y` agree on `s` exactly when `x` and `y` agree on `s`. -/
def DescendsTo {W : Type*} (g : Equiv.Perm (W → Bool)) (s : Set W) : Prop :=
  ∀ x y : W → Bool, (∀ i ∈ s, g x i = g y i) ↔ (∀ i ∈ s, x i = y i)

/-- README 1.3, *a short menu*. Let `I` and `U` be finite, `ℱ` a finite set of permutations of
the bit strings on `I`, and `m` a natural number with `|ℱ|·2^|I| ≤ 2^m` and
`m(m + 1) + |I| ≤ |U|`; put `L = hlength m |I|`. There is a set `Γ` of at most `L + 1`
permutations of the bit strings on `U` such that for every `g ∈ ℱ`, every injection
`e : I → U`, every `r ⊆ U` with at least `m(m + 1) + |I|` elements and every `s ⊆ I` with
`e(i) ∈ r` exactly when `i ∈ s` and `g` descending to `s`, some permutation `σ` of `U` and some
letters `w_0, …, w_(L−1)` of `Γ`, each descending to `σ(r)` and fixing every bit outside `σ(r)`,
satisfy `(w_0 ⋯ w_(L−1))(x ∘ σ⁻¹)(σ u) = e_*(g)(x)(u)` for every bit string `x` on `U` and every
`u ∈ r`. Here `e_*(g)(x)` is `g (x ∘ e)` on the image of `e` and `x` elsewhere (the copy along
`e`, ControlledPermutationNetworks §1.3), and products of permutations act last factor first. -/
theorem short_menu {I U : Type*} [Fintype I] [Fintype U]
    (ℱ : Finset (Equiv.Perm (I → Bool))) (m : ℕ)
    (hℱ : ℱ.card * 2 ^ Fintype.card I ≤ 2 ^ m)
    (hU : m * (m + 1) + Fintype.card I ≤ Fintype.card U) :
    ∃ Γ : Finset (Equiv.Perm (U → Bool)),
      Γ.card ≤ hlength m (Fintype.card I) + 1 ∧
      ∀ g ∈ ℱ, ∀ (e : I ↪ U) (r : Finset U) (s : Set I),
        (∀ i, e i ∈ r ↔ i ∈ s) →
        m * (m + 1) + Fintype.card I ≤ r.card →
        DescendsTo g s →
        ∃ (σ : Equiv.Perm U) (w : Fin (hlength m (Fintype.card I)) → Equiv.Perm (U → Bool)),
          (∀ j, w j ∈ Γ ∧ DescendsTo (w j) (σ '' (r : Set U)) ∧
            ∀ (x : U → Bool) (u : U), u ∉ σ '' (r : Set U) → w j x u = x u) ∧
          ∀ (x : U → Bool) (u : U), u ∈ r →
            (List.ofFn w).prod (x ∘ σ.symm) (σ u) = Function.extend e (g (x ∘ e)) x u := by
  sorry

/-! ## Layer 2: ranks of random 0/1 maps on semistable families -/

/-- README 2.7(d): the linear map `V^c → V^r` of a 0/1 matrix `A : [c] → [r] → {0, 1}`,
sending `(v_j)_j` to `(∑_(j : A j i = 1) v_j)_i`. -/
def zeroOneMap (k : Type*) {V : Type*} [Semiring k] [AddCommMonoid V] [Module k V] {c r : ℕ}
    (A : Fin c → Fin r → Bool) : (Fin c → V) →ₗ[k] (Fin r → V) :=
  LinearMap.pi fun i => ∑ j, if A j i then LinearMap.proj j else 0

/-- README 2.7(d): a family `T` of subspaces of `V` over a finite nonempty `Ω` is *semistable at
`ε`* if its mean dimension is at least `dim V/2 − ε` and, for every subspace `Z`, the mean
dimension of `T ⊓ Z` is at most `dim Z/2 + ε`, the means uniform over `Ω`. -/
def SemistableAt {k V Ω : Type*} [DivisionRing k] [AddCommGroup V] [Module k V] [Fintype Ω]
    (T : Ω → Submodule k V) (ε : ℝ) : Prop :=
  (finrank k V : ℝ) / 2 - ε ≤ (∑ ω, (finrank k (T ω) : ℝ)) / Fintype.card Ω ∧
    ∀ Z : Submodule k V,
      (∑ ω, (finrank k ↥(T ω ⊓ Z) : ℝ)) / Fintype.card Ω ≤ (finrank k Z : ℝ) / 2 + ε

/-- README 2.7: the cost of a linear map `f : M → N` on a subspace `U`,
`(dim U − dim f(U)) + (dim N − dim f(U))`. -/
def cost {k M N : Type*} [DivisionRing k] [AddCommGroup M] [Module k M] [AddCommGroup N]
    [Module k N] (f : M →ₗ[k] N) (U : Submodule k M) : ℝ :=
  ((finrank k U : ℝ) - finrank k (U.map f)) + ((finrank k N : ℝ) - finrank k (U.map f))

/-- README 2.7(d), *the expected rank of a random 0/1 map*. Let `k` be a division ring, `V` a
finite-dimensional `k`-vector space, `Ω` a finite nonempty set and `T : Ω → Sub V` semistable at
`ε`; let `b ≥ 1` and `m = b + b²`. Averaged uniformly over the 0/1 matrices `A` with `2m` columns
and `m` rows and over the hands `x : [2m] → Ω`, the image of `∏_j T(x_j)` under the map
`V^(2m) → V^m` of `A` has dimension at least `m(dim V − 4ε) − 4b·dim V`. -/
theorem expected_rank_zeroOneMap {k V Ω : Type*} [DivisionRing k] [AddCommGroup V] [Module k V]
    [FiniteDimensional k V] [Fintype Ω] [Nonempty Ω] (T : Ω → Submodule k V) (ε : ℝ)
    (hT : SemistableAt T ε) (b m : ℕ) (hb : 1 ≤ b) (hm : m = b + b ^ 2) :
    (m : ℝ) * ((finrank k V : ℝ) - 4 * ε) - 4 * b * finrank k V ≤
      (∑ A : Fin (2 * m) → Fin m → Bool, ∑ x : Fin (2 * m) → Ω,
          (finrank k ((Submodule.pi Set.univ fun j => T (x j)).map (zeroOneMap k A)) : ℝ)) /
        ((Fintype.card (Fin (2 * m) → Fin m → Bool) : ℝ) * Fintype.card (Fin (2 * m) → Ω)) := by
  sorry

/-- README 2.7(d), *the expected cost of a random 0/1 map*. Under the hypotheses of
`expected_rank_zeroOneMap`, the mean over the 0/1 matrices `A` and the hands `x` of the cost of
the map of `A` on `∏_j T(x_j)` is at most `8b·dim V + 10m·ε`. -/
theorem expected_cost_zeroOneMap {k V Ω : Type*} [DivisionRing k] [AddCommGroup V] [Module k V]
    [FiniteDimensional k V] [Fintype Ω] [Nonempty Ω] (T : Ω → Submodule k V) (ε : ℝ)
    (hT : SemistableAt T ε) (b m : ℕ) (hb : 1 ≤ b) (hm : m = b + b ^ 2) :
    (∑ A : Fin (2 * m) → Fin m → Bool, ∑ x : Fin (2 * m) → Ω,
        cost (zeroOneMap k A) (Submodule.pi Set.univ fun j => T (x j))) /
        ((Fintype.card (Fin (2 * m) → Fin m → Bool) : ℝ) * Fintype.card (Fin (2 * m) → Ω)) ≤
      8 * b * finrank k V + 10 * m * ε := by
  sorry

/-! ## Layer 4: one-step Gaussian expansions -/

/-- README 4.24: the Gaussian hinge `owe(s, x) = E max(sZ + x, 0)`, `Z` standard Gaussian
(ExtractionOfGaussianFlags §1.2, where the Lean file of that roadmap names it `gaussOwe`). -/
def owe (s x : ℝ) : ℝ :=
  ∫ z, max (s * z + x) 0 ∂gaussianReal 0 1

/-- README 4.24: the Gaussian squared hinge `φ_s(x) = E max(sZ + x, 0)²`, `Z` standard Gaussian
(`tail(s, x)²` of ExtractionOfGaussianFlags §1.2, the square of `gaussTail` in the Lean file of
that roadmap). -/
def hingeSq (s x : ℝ) : ℝ :=
  ∫ z, max (s * z + x) 0 ^ 2 ∂gaussianReal 0 1

/-- README 4.24: the Gaussian weight `w(s, x) = P(Z ≥ −x/s)`, `Z` standard Gaussian. -/
def gaussWeight (s x : ℝ) : ℝ :=
  (gaussianReal 0 1).real {z | -x / s ≤ z}

/-- README 4.24(a): for `s > 0` and real `x, y`,
`|φ_s(x + y) − φ_s(x) − 2y·owe(s, x) − w(s, x)·y²| ≤ min(1, 2|y|/s)·y²`. -/
theorem hingeSq_expansion {s : ℝ} (hs : 0 < s) (x y : ℝ) :
    |hingeSq s (x + y) - hingeSq s x - 2 * y * owe s x - gaussWeight s x * y ^ 2| ≤
      min 1 (2 * |y| / s) * y ^ 2 := by
  sorry

/-- README 4.24(b), *the heat identity*: if `t² + s² = u²` then `φ_u(x) = E φ_s(x + tZ)`,
`Z` standard Gaussian, for all real `s, t, u, x`. -/
theorem hingeSq_heat {s t u : ℝ} (h : t ^ 2 + s ^ 2 = u ^ 2) (x : ℝ) :
    hingeSq u x = ∫ z, hingeSq s (x + t * z) ∂gaussianReal 0 1 := by
  sorry

/-- README 4.24(c), *the heat step*: if `s > 0` and `t² + s² = u²`, then
`|φ_u(x) − φ_s(x) − w(s, x)·t²| ≤ c₃·(|t|/s)·t²` with `c₃ = 2E|Z|³` (`= 4√(2/π)`). -/
theorem hingeSq_heat_step {s t u : ℝ} (hs : 0 < s) (h : t ^ 2 + s ^ 2 = u ^ 2) (x : ℝ) :
    |hingeSq u x - hingeSq s x - gaussWeight s x * t ^ 2| ≤
      (2 * ∫ z, |z| ^ 3 ∂gaussianReal 0 1) * (|t| / s) * t ^ 2 := by
  sorry

end TauCetiRoadmap.ExtractionOfGaussianFlagsPartV
