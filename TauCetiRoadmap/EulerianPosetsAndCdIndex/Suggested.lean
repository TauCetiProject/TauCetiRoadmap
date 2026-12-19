import Mathlib

/-!
# Eulerian posets and the cd-index: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib, each with `sorry`; every headline of the README is statable
at the pins and is stated here. Posets are finite, with
Mathlib's `IncidenceAlgebra` supplying the zeta and Möbius functions; graded posets carry a
`GradeMinOrder ℕ` instance, so the bottom element has grade `0` and the rank of a bounded poset
is the grade of `⊤`. Noncommutative polynomials in two letters are `FreeAlgebra ℚ (Fin 2)`.
-/

namespace TauCetiRoadmap.EulerianPosetsAndCdIndex

open Finset Polynomial IncidenceAlgebra

section Chains

variable (P : Type*) [PartialOrder P] [Fintype P] [DecidableEq P] [LocallyFiniteOrder P]

/-- 1.1 The number `c_k(a, b)` of chains `a = t₀ < t₁ < ⋯ < t_k = b` of length `k` from `a` to
`b`, each counted as its set of elements: a chain of `P` with `k + 1` elements, containing `a` and
`b` and contained in the interval `[a, b]`. -/
noncomputable def numChains (k : ℕ) (a b : P) : ℕ :=
  Nat.card {C : Finset P //
    IsChain (· ≤ ·) (C : Set P) ∧ a ∈ C ∧ b ∈ C ∧ C ⊆ Icc a b ∧ C.card = k + 1}

/-- 1.1 The number of multichains `a = t₀ ≤ t₁ ≤ ⋯ ≤ t_m = b` with `m` steps from `a` to `b`. -/
noncomputable def numMultichains (m : ℕ) (a b : P) : ℕ :=
  Nat.card {f : Fin (m + 1) → P // Monotone f ∧ f 0 = a ∧ f (Fin.last m) = b}

/-- 1.1 The zeta polynomial of the pair `a, b`: the sum over `k` of `c_k(a, b)` times the
binomial polynomial `(x choose k) = x (x - 1) ⋯ (x - k + 1) / k!`, where `c_k(a, b)` counts
chains of length `k` from `a` to `b`. For `a = ⊥`, `b = ⊤` it is the zeta polynomial of the
poset. -/
noncomputable def zetaPoly (a b : P) : ℚ[X] :=
  ∑ k ∈ range (Fintype.card P), (numChains P k a b : ℚ[X]) * Ring.choose (X : ℚ[X]) k

/-- 1.1 The zeta polynomial evaluates at `m` to the number of `m`-step multichains and to
`ζ^m(a, b)`, and at `-m` to `μ^m(a, b)`. The case `m = 1` of the last identity is Philip Hall's
theorem. -/
theorem eval_zetaPoly [DecidableLE P] (a b : P) (m : ℕ) :
    (zetaPoly P a b).eval (m : ℚ) = numMultichains P m a b ∧
      (zetaPoly P a b).eval (m : ℚ) = (zeta ℚ ^ m : IncidenceAlgebra ℚ P) a b ∧
      (zetaPoly P a b).eval (-(m : ℚ)) = (mu ℚ ^ m : IncidenceAlgebra ℚ P) a b := by
  sorry

end Chains

section Eulerian

variable (P : Type*) [PartialOrder P] [Fintype P] [DecidableEq P] [LocallyFiniteOrder P]
  [BoundedOrder P] [GradeMinOrder ℕ P]

/-- 2.1 A finite bounded graded poset is Eulerian when `μ(s, t) = (-1)^(ρ(t) - ρ(s))` for all
`s ≤ t`. -/
def IsEulerian : Prop :=
  ∀ s t : P, s ≤ t → mu ℤ s t = (-1) ^ (grade ℕ t - grade ℕ s)

/-- 2.1 Reciprocity of the zeta polynomial: for an Eulerian poset of rank `n`,
`Z(P, -x) = (-1)^n Z(P, x)`. -/
theorem zetaPoly_comp_neg (hP : IsEulerian P) :
    (zetaPoly P ⊥ ⊤).comp (-X) = (-1) ^ grade ℕ (⊤ : P) * zetaPoly P ⊥ ⊤ := by
  sorry

/-- 2.2 The Dehn–Sommerville equations: if `P` is Eulerian of rank `n` and every lower interval
`[⊥, t]` with `t ≠ ⊤` is a boolean algebra, and `W_i` is the number of elements of rank `i`, then
`∑_{i < n} W_i (x - 1)^i = ∑_{i < n} (-1)^(n - 1 - i) W_i x^i`. -/
theorem dehnSommerville (hP : IsEulerian P)
    (hsimp : ∀ t : P, t ≠ ⊤ → Nonempty (Set.Icc (⊥ : P) t ≃o Finset (Fin (grade ℕ t)))) :
    ∑ i ∈ range (grade ℕ (⊤ : P)), (#{t : P | grade ℕ t = i} : ℤ[X]) * (X - 1) ^ i =
      ∑ i ∈ range (grade ℕ (⊤ : P)),
        (-1) ^ (grade ℕ (⊤ : P) - 1 - i) * (#{t : P | grade ℕ t = i} : ℤ[X]) * X ^ i := by
  sorry

/-- 2.3 Complementation of subposets: if `P` is Eulerian of rank `n ≥ 1` and `Q` contains `⊥`
and `⊤`, then the Möbius functions of `Q` and of `(P \ Q) ∪ {⊥, ⊤}` (with the induced orders)
satisfy `μ_Q(⊥, ⊤) = (-1)^(n + 1) μ_{Q'}(⊥, ⊤)`. -/
theorem mu_subposet_compl (hP : IsEulerian P) (hne : (⊥ : P) ≠ ⊤) (Q : Finset P)
    (h0 : ⊥ ∈ Q) (h1 : ⊤ ∈ Q) :
    mu ℤ (⟨⊥, h0⟩ : Q) ⟨⊤, h1⟩ =
      (-1) ^ (grade ℕ (⊤ : P) + 1) *
        mu ℤ (⟨⊥, by simp⟩ : (Qᶜ ∪ {⊥, ⊤} : Finset P)) ⟨⊤, by simp⟩ := by
  sorry

open Classical in
/-- 2.4 The toric h- and g-polynomials of the lower intervals `[⊥, t]`, by recursion on `t`:
both are `1` at `t = ⊥`; for `ρ(t) = r + 1 ≥ 1`, `f(t) = ∑_{s < t} g(s) (x - 1)^(r - ρ(s))`
and `g(t)` is the truncation of `(1 - x) f(t)` to degree at most `⌊r / 2⌋`. -/
noncomputable def toricHG : P → ℤ[X] × ℤ[X] :=
  WellFoundedLT.fix fun t rec =>
    if t = ⊥ then (1, 1) else
      let f : ℤ[X] := ∑ s : {s : P // s < t},
        (rec s.1 s.2).2 * (X - 1) ^ (grade ℕ t - 1 - grade ℕ s.1)
      (f, ∑ i ∈ range ((grade ℕ t - 1) / 2 + 1), C (((1 - X) * f).coeff i) * X ^ i)

/-- 2.4 The toric h-polynomial `f([⊥, t], x)`. -/
noncomputable def toricH (t : P) : ℤ[X] := (toricHG P t).1

/-- 2.4 The generalized Dehn–Sommerville equations: for an Eulerian poset of rank `n + 1`, the
toric h-polynomial has degree at most `n` and symmetric coefficients `h_i = h_(n - i)`. -/
theorem toricH_symm (hP : IsEulerian P) :
    (toricH P ⊤).natDegree ≤ grade ℕ (⊤ : P) - 1 ∧
      ∀ i ≤ grade ℕ (⊤ : P) - 1,
        (toricH P ⊤).coeff i = (toricH P ⊤).coeff (grade ℕ (⊤ : P) - 1 - i) := by
  sorry

/-- 3.1 The flag f-vector: `α(S)` is the number of chains of `P` whose set of ranks is `S`. -/
noncomputable def flagF (S : Finset ℕ) : ℕ :=
  Nat.card {C : Finset P // IsChain (· ≤ ·) (C : Set P) ∧ C.image (grade ℕ) = S}

/-- 3.1 The flag h-vector `β(S) = ∑_{T ⊆ S} (-1)^(#(S \ T)) α(T)`. -/
noncomputable def flagH (S : Finset ℕ) : ℤ :=
  ∑ T ∈ S.powerset, (-1) ^ (S \ T).card * (flagF P T : ℤ)

end Eulerian

/-- 3.1 The word `u_S = e_1 e_2 ⋯ e_(n-1)` in the letters `a = ι 0` and `b = ι 1`, with
`e_i = b` for `i ∈ S` and `e_i = a` otherwise. -/
noncomputable def abWord (n : ℕ) (S : Finset ℕ) : FreeAlgebra ℚ (Fin 2) :=
  ((List.range' 1 (n - 1)).map fun i =>
    if i ∈ S then FreeAlgebra.ι ℚ (1 : Fin 2) else FreeAlgebra.ι ℚ (0 : Fin 2)).prod

/-- 3.1 The substitution `c ↦ a + b`, `d ↦ ab + ba` from noncommutative polynomials in
`c = ι 0`, `d = ι 1` to noncommutative polynomials in `a = ι 0`, `b = ι 1`. -/
noncomputable def cdSubst : FreeAlgebra ℚ (Fin 2) →ₐ[ℚ] FreeAlgebra ℚ (Fin 2) :=
  FreeAlgebra.lift ℚ ![FreeAlgebra.ι ℚ 0 + FreeAlgebra.ι ℚ 1,
    FreeAlgebra.ι ℚ 0 * FreeAlgebra.ι ℚ 1 + FreeAlgebra.ι ℚ 1 * FreeAlgebra.ι ℚ 0]

section CdIndex

variable (P : Type*) [PartialOrder P] [Fintype P] [DecidableEq P] [LocallyFiniteOrder P]
  [BoundedOrder P] [GradeMinOrder ℕ P]

/-- 3.1 The ab-index `Ψ_P = ∑_{S ⊆ [n - 1]} β(S) u_S` of a bounded graded poset of rank `n`. -/
noncomputable def abIndex : FreeAlgebra ℚ (Fin 2) :=
  ∑ S ∈ (Ioo 0 (grade ℕ (⊤ : P))).powerset, (flagH P S : ℚ) • abWord (grade ℕ (⊤ : P)) S

/-- 3.1 Existence of the cd-index (Bayer–Klapper): the ab-index of an Eulerian poset is a
noncommutative polynomial in `c = a + b` and `d = ab + ba`. -/
theorem exists_cdIndex (hP : IsEulerian P) : ∃ Φ, cdSubst Φ = abIndex P := by
  sorry

/-- 3.3 The flag h-vector of an Eulerian poset of rank `n` is invariant under complementation
in `[n - 1] = {1, …, n - 1}`. -/
theorem flagH_compl (hP : IsEulerian P) {S : Finset ℕ} (hS : S ⊆ Ioo 0 (grade ℕ (⊤ : P))) :
    flagH P (Ioo 0 (grade ℕ (⊤ : P)) \ S) = flagH P S := by
  sorry

end CdIndex

/-- 3.2 Uniqueness of the cd-index: `a + b` and `ab + ba` generate a free subalgebra, that is,
the substitution `c ↦ a + b`, `d ↦ ab + ba` is injective. -/
theorem cdSubst_injective : Function.Injective cdSubst := by
  sorry

/-- 3.4 The flag h-vectors of the Eulerian posets of rank `n`, as functions on finite sets of
naturals, extended by zero outside the subsets of `[n - 1]`. -/
def eulerianFlagHVectors (n : ℕ) : Set (Finset ℕ → ℚ) :=
  {v | ∃ (P : Type) (_ : PartialOrder P) (_ : Fintype P) (_ : DecidableEq P)
      (_ : LocallyFiniteOrder P) (_ : BoundedOrder P) (_ : GradeMinOrder ℕ P),
      IsEulerian P ∧ grade ℕ (⊤ : P) = n ∧
        v = fun S => if S ⊆ Ioo 0 n then (flagH P S : ℚ) else 0}

/-- 3.4 The linear span of the flag h-vectors of Eulerian posets of rank `n ≥ 1` has dimension
the Fibonacci number `F_n` (with `F_1 = F_2 = 1`). -/
theorem finrank_span_eulerianFlagHVectors {n : ℕ} (hn : 1 ≤ n) :
    Module.finrank ℚ (Submodule.span ℚ (eulerianFlagHVectors n)) = Nat.fib n := by
  sorry

end TauCetiRoadmap.EulerianPosetsAndCdIndex
