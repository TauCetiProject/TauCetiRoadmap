import Mathlib

/-!
# The transfer-matrix method: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's targets against
the pinned Mathlib, each with `sorry`, together with the definitions they need. The headlines are
`cyclicAvoidSeries_coeff_eq_trace` (cyclic words avoiding a set of factors are counted by the
traces of the powers of a transfer matrix), `avoidSeries_mul_charpolyRev` (the generating
function of words avoiding a set of factors is rational, with denominator `det(1 − X A)`),
`avoidSeries_mul_sub_clusterSeries` (the Goulden–Jackson cluster theorem),
`isVeryPure_iff` (a characterisation of very pure free submonoids) and
`conjugateSeries_eq` (the generating function of the cyclic shifts of a very pure free
submonoid).

Words are lists over a finite alphabet with weights `w : α → R` in a commutative ring `R`; the
weight of a word is the product of the weights of its letters. Generating functions are
Mathlib's `PowerSeries R`, and `det(1 − X A)` is Mathlib's `Matrix.charpolyRev`. The walk
generating function of a matrix (README 1.1) is not a target: Tau Ceti has it in coefficient form.
-/

namespace TauCetiRoadmap.TransferMatrixMethod

open PowerSeries Matrix

/-! ## Layer 1: word series -/

section Words

variable {R α : Type*} [CommRing R] [Fintype α] [DecidableEq α]

open scoped Classical in
/-- 1.2 The weighted generating function of a set `C` of words over a finite alphabet: the
coefficient of `Xⁿ` is the sum, over the words of `C` of length `n`, of the product of the
weights of their letters. -/
noncomputable def wordSeries (C : Set (List α)) (w : α → R) : PowerSeries R :=
  PowerSeries.mk fun n => ∑ u : Fin n → α, if List.ofFn u ∈ C then ∏ i, w (u i) else 0

/-! ## Layer 2: words avoiding a set of factors -/

/-- 2.1 A word avoids a set `F` of words when no word of `F` is a factor (a block of
consecutive letters) of it. -/
def Avoids (F : Set (List α)) (u : List α) : Prop :=
  ∀ v ∈ F, ¬ v <:+: u

/-- 2.1 `v` is a cyclic factor of `u` when `u` is nonempty and `v` can be read in consecutive
positions of `u` around a circle, starting at some position and wrapping around as often as
needed. -/
def IsCyclicFactor (v u : List α) : Prop :=
  ∃ i < u.length, v <+: ((List.replicate (v.length + 1) u).flatten).drop i

/-- 2.1 A word avoids `F` cyclically when no word of `F` is a cyclic factor of it. The empty
word avoids every set cyclically. -/
def CyclicAvoids (F : Set (List α)) (u : List α) : Prop :=
  ∀ v ∈ F, ¬ IsCyclicFactor v u

open scoped Classical in
/-- 2.1 The transfer matrix of `F` on the words of length `m`: the entry at `(u, v)` is the sum
of `w b` over the letters `b` such that `u b` avoids `F` and `v` is `u b` with its first letter
removed. -/
noncomputable def factorMatrix (F : Set (List α)) (w : α → R) (m : ℕ) :
    Matrix (Fin m → α) (Fin m → α) R :=
  fun u v => ∑ b : α,
    if Avoids F (List.ofFn u ++ [b]) ∧ List.ofFn v = (List.ofFn u ++ [b]).tail then w b else 0

/-- 2.1 Cyclic words and closed walks. If every word of `F` has length at most `m + 1`, then for
every `n ≥ 1` the weighted number of words of length `n` that avoid `F` cyclically is the trace
of the `n`-th power of the transfer matrix of `F` on the words of length `m`. -/
theorem cyclicAvoidSeries_coeff_eq_trace (F : Set (List α)) (w : α → R) (m : ℕ)
    (hF : ∀ v ∈ F, v.length ≤ m + 1) {n : ℕ} (hn : 1 ≤ n) :
    PowerSeries.coeff n (wordSeries {u | CyclicAvoids F u} w) =
      (factorMatrix F w m ^ n).trace := by
  sorry

open scoped Classical in
/-- 2.2 The transfer-matrix count of words avoiding `F`. If every word of `F` has length at most
`m + 1`, then for every `n ≥ m` the weighted number of words of length `n` avoiding `F` is the sum
over pairs of states `(u, v)` of the weight of `u`, counted only when `u` avoids `F`, times the
`(u, v)` entry of the `(n − m)`-th power of the transfer matrix. -/
theorem avoidSeries_coeff_eq_sum_pow (F : Set (List α)) (w : α → R) (m : ℕ)
    (hF : ∀ v ∈ F, v.length ≤ m + 1) {n : ℕ} (hn : m ≤ n) :
    PowerSeries.coeff n (wordSeries {u | Avoids F u} w) =
      ∑ u : Fin m → α, ∑ v : Fin m → α,
        (if Avoids F (List.ofFn u) then ∏ i, w (u i) else 0) *
          (factorMatrix F w m ^ (n - m)) u v := by
  sorry

/-- 2.3 Rationality of the generating function of words avoiding `F`. If every word of `F` has
length at most `m + 1`, then the generating function times `det(1 − X A)`, with `A` the transfer
matrix on the words of length `m`, is a polynomial of degree less than `m + |α|^m`. -/
theorem avoidSeries_mul_charpolyRev (F : Set (List α)) (w : α → R) (m : ℕ)
    (hF : ∀ v ∈ F, v.length ≤ m + 1) :
    ∃ P : Polynomial R, P.natDegree < m + Fintype.card α ^ m ∧
      wordSeries {u | Avoids F u} w * ((factorMatrix F w m).charpolyRev : PowerSeries R) =
        (P : PowerSeries R) := by
  sorry

/-! ## Layer 3: the Goulden–Jackson cluster method -/

/-- 3.1 The block of `u` from position `i` to position `j`, both included (positions from `0`). -/
def wordBlock (u : List α) (i j : ℕ) : List α :=
  (u.drop i).take (j + 1 - i)

/-- 3.1 A cluster of `F` on a word `u` of length `n` is a nonempty set `M` of marked intervals
`[i, j]` (`i ≤ j`) whose blocks lie in `F`, such that some marked interval starts at position `0`,
some marked interval ends at position `n − 1`, and every boundary between two consecutive
positions lies strictly inside some marked interval. -/
def IsCluster (F : Set (List α)) {n : ℕ} (u : Fin n → α) (M : Finset (Fin n × Fin n)) : Prop :=
  M.Nonempty ∧ (∀ p ∈ M, p.1 ≤ p.2 ∧ wordBlock (List.ofFn u) p.1 p.2 ∈ F) ∧
    (∃ p ∈ M, (p.1 : ℕ) = 0) ∧ (∃ p ∈ M, (p.2 : ℕ) = n - 1) ∧
    ∀ k : ℕ, 0 < k → k < n → ∃ p ∈ M, (p.1 : ℕ) < k ∧ k ≤ (p.2 : ℕ)

open scoped Classical in
/-- 3.1 The cluster generating function of `F`: the coefficient of `Xⁿ` is the sum over the
clusters `(u, M)` with `u` of length `n` of `(−1)^|M|` times the weight of `u`. -/
noncomputable def clusterSeries (F : Set (List α)) (w : α → R) : PowerSeries R :=
  PowerSeries.mk fun n => ∑ u : Fin n → α,
    ∑ M ∈ (Finset.univ : Finset (Finset (Fin n × Fin n))).filter (IsCluster F u),
      (-1 : R) ^ M.card * ∏ i, w (u i)

/-- 3.1 The Goulden–Jackson cluster theorem. For a set `F` of nonempty words, the generating
function `f` of the words avoiding `F` satisfies `f · (1 − (∑ₐ w a) X − C) = 1`, where `C` is the
cluster generating function of `F`. -/
theorem avoidSeries_mul_sub_clusterSeries (F : Set (List α)) (w : α → R) (hF : [] ∉ F) :
    wordSeries {u | Avoids F u} w *
        (1 - PowerSeries.C (∑ a, w a) * PowerSeries.X - clusterSeries F w) = 1 := by
  sorry

open scoped Classical in
/-- 3.2 The clusters of `F` whose marked interval ending at the last position has block `v`. -/
noncomputable def clusterSeriesEnding (F : Set (List α)) (w : α → R) (v : List α) :
    PowerSeries R :=
  PowerSeries.mk fun n => ∑ u : Fin n → α,
    ∑ M ∈ (Finset.univ : Finset (Finset (Fin n × Fin n))).filter
        (fun M => IsCluster F u M ∧
          ∃ p ∈ M, (p.2 : ℕ) = n - 1 ∧ wordBlock (List.ofFn u) p.1 p.2 = v),
      (-1 : R) ^ M.card * ∏ i, w (u i)

open scoped Classical in
/-- 3.2 The overlap polynomial `u : v`: the sum, over the lengths `L` with `0 < L`, `L < |u|` and
`L < |v|` for which the last `L` letters of `u` are the first `L` letters of `v`, of the weight of
the rest of `v` times `X` to its length. -/
noncomputable def overlapPoly (w : α → R) (u v : List α) : Polynomial R :=
  ∑ L ∈ Finset.Ioo 0 (min u.length v.length),
    if u.drop (u.length - L) = v.take L then
      Polynomial.C ((v.drop L).map w).prod * Polynomial.X ^ (v.length - L)
    else 0

/-- 3.2 The cluster linear system. If `F` is a finite set of nonempty words none of which is a
factor of another, the cluster generating function is the sum of the series `C[v]`, `v ∈ F`, and
`C[v] = −w(v) X^|v| − ∑_{u ∈ F} (u : v) C[u]`. -/
theorem clusterSeries_linear_system (F : Finset (List α)) (w : α → R) (hF : [] ∉ F)
    (hred : ∀ u ∈ F, ∀ v ∈ F, u <:+: v → u = v) :
    clusterSeries (F : Set (List α)) w = ∑ v ∈ F, clusterSeriesEnding (F : Set (List α)) w v ∧
      ∀ v ∈ F, clusterSeriesEnding (F : Set (List α)) w v =
        -(PowerSeries.C (v.map w).prod * PowerSeries.X ^ v.length) -
          ∑ u ∈ F, (overlapPoly w u v : PowerSeries R) *
            clusterSeriesEnding (F : Set (List α)) w u := by
  sorry

/-! ## Layer 4: free submonoids and circular factorisation -/

/-- 4.1 The submonoid `B*` of words that are products of words of `B`. -/
def freeHull (B : Set (List α)) : Set (List α) :=
  {u | ∃ L : List (List α), (∀ b ∈ L, b ∈ B) ∧ L.flatten = u}

/-- 4.1 If `B` freely generates `B*` (Mathlib's `IsUniquelyDecodable`), then
`B*(X) · (1 − B(X)) = 1`. -/
theorem wordSeries_freeHull_mul (B : Set (List α)) (w : α → R)
    (hB : InformationTheory.IsUniquelyDecodable B) :
    wordSeries (freeHull B) w * (1 - wordSeries B w) = 1 := by
  sorry

/-- 4.2 `B*` is very pure: `B` freely generates it, and it has unique circular factorisation —
whenever a cyclic shift of a product `b₁ ⋯ b_k` of words of `B` by `i` letters lies in `B*`,
the shift point `i` is one of the cut points `|b₁ ⋯ b_j|`. -/
def IsVeryPure (B : Set (List α)) : Prop :=
  InformationTheory.IsUniquelyDecodable B ∧
    ∀ L : List (List α), (∀ b ∈ L, b ∈ B) → ∀ i < L.flatten.length,
      L.flatten.rotate i ∈ freeHull B → ∃ j ≤ L.length, (L.take j).flatten.length = i

/-- 4.2 Characterisation of very pure free submonoids: if `B` freely generates `B*`, then `B*` is
very pure if and only if `uv ∈ B*` and `vu ∈ B*` imply `u ∈ B*` and `v ∈ B*`. -/
theorem isVeryPure_iff (B : Set (List α)) (hB : InformationTheory.IsUniquelyDecodable B) :
    IsVeryPure B ↔ ∀ u v : List α, u ++ v ∈ freeHull B → v ++ u ∈ freeHull B →
      u ∈ freeHull B ∧ v ∈ freeHull B := by
  sorry

/-- 4.3 The cyclic shifts (conjugates) of the words of a set `C`. -/
def conjugateHull (C : Set (List α)) : Set (List α) :=
  {v | ∃ u ∈ C, ∃ i : ℕ, v = u.rotate i}

/-- 4.3 The words that are products of exactly `k` words of `B`. -/
def productsOf (B : Set (List α)) (k : ℕ) : Set (List α) :=
  {u | ∃ L : List (List α), L.length = k ∧ (∀ b ∈ L, b ∈ B) ∧ L.flatten = u}

/-- 4.3 Counting conjugates by number of factors. If `B*` is very pure, then
`n f_k(n) = k g_k(n)`, where `f_k(n)` is the weighted number of words of length `n` that are
products of `k` words of `B` and `g_k(n)` that of their distinct cyclic shifts. -/
theorem natCast_mul_coeff_productsOf (B : Set (List α)) (w : α → R) (hB : IsVeryPure B)
    (k n : ℕ) :
    (n : R) * PowerSeries.coeff n (wordSeries (productsOf B k) w) =
      (k : R) * PowerSeries.coeff n (wordSeries (conjugateHull (productsOf B k)) w) := by
  sorry

/-- 4.4 The generating function of the conjugates of a very pure free submonoid. With
`B̃ = ∑_{n ≥ 1} g(n) Xⁿ`, `g(n)` the weighted number of distinct cyclic shifts of words of `B*` of
length `n`, one has `B̃ = X · B* · B′` and `X · (B*)′ = B* · B̃`. -/
theorem conjugateSeries_eq (B : Set (List α)) (w : α → R) (hB : IsVeryPure B) :
    wordSeries (conjugateHull (freeHull B)) w - 1 =
        PowerSeries.X * wordSeries (freeHull B) w * d⁄dX (wordSeries B w) ∧
      PowerSeries.X * d⁄dX (wordSeries (freeHull B) w) =
        wordSeries (freeHull B) w * (wordSeries (conjugateHull (freeHull B)) w - 1) := by
  sorry

end Words

end TauCetiRoadmap.TransferMatrixMethod
