import Mathlib
import TauCeti.LinearAlgebra.IntegralLattice.RootLattice.TypeE.Basic

/-!
# Barnes–Wall lattices: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need; every definition has a real body. Every headline theorem of the README is
statable at the pins and stated here. The README's routes and Checks are not restated.

The Barnes–Wall lattice of index `n` lives in the Gaussian-integer vectors indexed by
`𝔽₂ⁿ = Fin n → ZMod 2`, a set of `N = 2ⁿ` points. It is the `ℤ[i]`-span of the vectors
`bwGenerator n S`, `S ⊆ Fin n`, equal to `φ^|S|` at the points `x` with `x i = 1` for every
`i ∈ S` and `0` elsewhere, where `φ = 1 + i`. These are the values on `{0, φ}ⁿ` of the
multilinear monomials, and the span is the lattice of Grigorescu–Peikert, Definition 1.1 (1.1).
As a real lattice it has rank `2N = 2ⁿ⁺¹`, with the real inner product `Re Σₓ w(x) conj(z(x))`
and the squared norm `Σₓ Zsqrtd.norm (w x)`; up to similarity it is the real Barnes–Wall lattice
of dimension `2ⁿ⁺¹`, so `BW_2` is `E₈`.

`bwList n r η` is the list of lattice vectors within relative squared distance `η` of a received
word `r : 𝔽₂ⁿ → ℂ`, i.e. within squared Euclidean distance `η · 2ⁿ`.
-/

noncomputable section

namespace TauCetiRoadmap.BarnesWallLattices

open Complex

/-- 1.1 The Gaussian integer `φ = 1 + i`. -/
def bwPhi : GaussianInt := ⟨1, 1⟩

/-- 1.1 The generator indexed by `S ⊆ Fin n`: the value `φ^|S|` at the points `x` of `𝔽₂ⁿ`
with `x i = 1` for all `i ∈ S`, and `0` at the other points. -/
def bwGenerator (n : ℕ) (S : Finset (Fin n)) : (Fin n → ZMod 2) → GaussianInt :=
  fun x => if ∀ i ∈ S, x i = 1 then bwPhi ^ S.card else 0

/-- 1.1 The Barnes–Wall lattice of index `n`: the `ℤ[i]`-span of the generators. -/
def barnesWall (n : ℕ) : Submodule GaussianInt ((Fin n → ZMod 2) → GaussianInt) :=
  Submodule.span GaussianInt (Set.range (bwGenerator n))

/-- 3.1 The list of Barnes–Wall vectors within squared distance `η · 2ⁿ` of `r`. -/
def bwList (n : ℕ) (r : (Fin n → ZMod 2) → ℂ) (η : ℝ) :
    Set ((Fin n → ZMod 2) → GaussianInt) :=
  {w | w ∈ barnesWall n ∧ ∑ x, ‖r x - GaussianInt.toComplex (w x)‖ ^ 2 ≤ η * 2 ^ n}

/-! ## Layer 1: the lattice and its invariants -/

/-- 1.1 The squaring construction: splitting `𝔽₂ⁿ⁺¹` by the first coordinate, the vectors of
`BW_{n+1}` are exactly the pairs `(u, u + φ v)` with `u, v ∈ BW_n`. -/
theorem mem_barnesWall_succ_iff (n : ℕ) (w : (Fin (n + 1) → ZMod 2) → GaussianInt) :
    w ∈ barnesWall (n + 1) ↔
      ∃ u ∈ barnesWall n, ∃ v ∈ barnesWall n, ∀ y : Fin n → ZMod 2,
        w (Fin.cons 0 y) = u y ∧ w (Fin.cons 1 y) = u y + bwPhi * v y := by
  sorry

/-- 1.2 The `2^(n+1)` vectors `iᵉ · bwGenerator n S` form a `ℤ`-basis of `BW_n`, and the
determinant of their real Gram matrix is `2^(n · 2ⁿ)`. -/
theorem basis_and_det_barnesWall (n : ℕ) :
    LinearIndependent ℤ (fun p : Finset (Fin n) × Fin 2 =>
        fun x => (⟨0, 1⟩ : GaussianInt) ^ p.2.val * bwGenerator n p.1 x) ∧
      Submodule.span ℤ (Set.range fun p : Finset (Fin n) × Fin 2 =>
        fun x => (⟨0, 1⟩ : GaussianInt) ^ p.2.val * bwGenerator n p.1 x) =
        (barnesWall n).restrictScalars ℤ ∧
      (Matrix.of fun p q : Finset (Fin n) × Fin 2 =>
        (∑ x, ((⟨0, 1⟩ : GaussianInt) ^ p.2.val * bwGenerator n p.1 x) *
          star ((⟨0, 1⟩ : GaussianInt) ^ q.2.val * bwGenerator n q.1 x)).re).det =
        2 ^ (n * 2 ^ n) := by
  sorry

/-- 1.3 Hermitian products of vectors of `BW_n` are divisible by `φⁿ`, and for `n ≥ 1` squared
norms are divisible by `2^(⌊n/2⌋ + 1)`. -/
theorem dvd_inner_and_norm_barnesWall (n : ℕ) {w z : (Fin n → ZMod 2) → GaussianInt}
    (hw : w ∈ barnesWall n) (hz : z ∈ barnesWall n) :
    bwPhi ^ n ∣ ∑ x, w x * star (z x) ∧
      (1 ≤ n → (2 : ℤ) ^ (n / 2 + 1) ∣ ∑ x, Zsqrtd.norm (w x)) := by
  sorry

/-- 1.4 The minimum squared norm of `BW_n` is `2ⁿ`. -/
theorem isLeast_norm_barnesWall (n : ℕ) :
    IsLeast {m : ℤ | ∃ w ∈ barnesWall n, w ≠ 0 ∧ ∑ x, Zsqrtd.norm (w x) = m} (2 ^ n) := by
  sorry

/-- 1.5 The dual of `BW_n` for the real inner product is `φ⁻ⁿ BW_n`. -/
theorem dual_barnesWall (n : ℕ) (y : (Fin n → ZMod 2) → ℂ) :
    (∀ w ∈ barnesWall n, ∃ k : ℤ,
        (∑ x, y x * (starRingEnd ℂ) (GaussianInt.toComplex (w x))).re = k) ↔
      ∃ w ∈ barnesWall n, ∀ x, (1 + I) ^ n * y x = GaussianInt.toComplex (w x) := by
  sorry

/-! ## Layer 2: symmetries and the `E₈` case -/

/-- 2.1 Affine symmetries of `BW_n`: composing with an affine bijection of `𝔽₂ⁿ` preserves the
lattice. -/
theorem comp_affineEquiv_mem_barnesWall_iff (n : ℕ)
    (α : (Fin n → ZMod 2) ≃ᵃ[ZMod 2] (Fin n → ZMod 2)) (w : (Fin n → ZMod 2) → GaussianInt) :
    w ∘ α ∈ barnesWall n ↔ w ∈ barnesWall n := by
  sorry

/-- 2.2 `BW_2`, with half the real inner product, is isometric to Tau Ceti's `E₈` root
lattice. -/
theorem exists_equiv_typeE₈RootLattice :
    ∃ e : (barnesWall 2).restrictScalars ℤ ≃ₗ[ℤ]
        TauCeti.IntegralLattice.typeE₈RootLattice.carrier,
      ∀ w z : (barnesWall 2).restrictScalars ℤ,
        TauCeti.IntegralLattice.typeE₈RootLattice.form (e w : Fin 8 → ℚ) (e z) =
          ((∑ x, (w : (Fin 2 → ZMod 2) → GaussianInt) x *
            star ((z : (Fin 2 → ZMod 2) → GaussianInt) x)).re : ℚ) / 2 := by
  sorry

/-! ## Layer 3: list decoding -/

/-- 3.1 Johnson-type bounds: for a set of vectors of `ℂ^ι` at pairwise squared distance at
least `d`, at most `4 |ι|` of them lie within squared distance `d / 2` of any point, and, for
`ε > 0` and `d > 0`, at most `1 / (2ε)` lie within squared distance `d (1/2 − ε)`. -/
theorem johnson_bound {ι : Type*} [Fintype ι] [Nonempty ι] (A : Set (ι → ℂ)) (d : ℝ)
    (hA : ∀ a ∈ A, ∀ b ∈ A, a ≠ b → d ≤ ∑ i, ‖a i - b i‖ ^ 2) (r : ι → ℂ) :
    {a ∈ A | ∑ i, ‖r i - a i‖ ^ 2 ≤ d / 2}.encard ≤ 4 * Fintype.card ι ∧
      ∀ ε : ℝ, 0 < ε → 0 < d →
        {a ∈ A | ∑ i, ‖r i - a i‖ ^ 2 ≤ d * (1 / 2 - ε)}.Finite ∧
          ({a ∈ A | ∑ i, ‖r i - a i‖ ^ 2 ≤ d * (1 / 2 - ε)}.ncard : ℝ) ≤ 1 / (2 * ε) := by
  sorry

/-- 3.2 At relative squared distance `1/2`, the list of the received word with all coordinates
`φ / 2` has exactly `4 · 2ⁿ` vectors. -/
theorem encard_bwList_half (n : ℕ) :
    (bwList n (fun _ => (1 + I) / 2) (1 / 2)).encard = 2 ^ (n + 2) := by
  sorry

/-- 3.3 Grigorescu–Peikert's list-size bound: at relative squared distance `1 − ε`, `ε > 0`,
every list is finite with at most `4 (1/ε)^(16 n)` vectors. -/
theorem bwList_one_sub_le (n : ℕ) {ε : ℝ} (hε : 0 < ε) (r : (Fin n → ZMod 2) → ℂ) :
    (bwList n r (1 - ε)).Finite ∧
      ((bwList n r (1 - ε)).ncard : ℝ) ≤ 4 * (1 / ε) ^ (16 * n) := by
  sorry

/-- 3.4 Grigorescu–Peikert's lower bound: for `2⁻ⁿ ≤ ε ≤ 1` some list at relative squared
distance `1 − ε` has at least `2^((n − log₂(1/ε)) · log₂(1/(2ε)))` vectors. -/
theorem exists_bwList_one_sub_ge (n : ℕ) {ε : ℝ} (h₁ : (2 : ℝ) ^ (-(n : ℝ)) ≤ ε)
    (h₂ : ε ≤ 1) :
    ∃ r : (Fin n → ZMod 2) → ℂ,
      (2 : ℝ) ^ (((n : ℝ) - Real.logb 2 (1 / ε)) * Real.logb 2 (1 / (2 * ε))) ≤
        (bwList n r (1 - ε)).ncard := by
  sorry

end TauCetiRoadmap.BarnesWallLattices
