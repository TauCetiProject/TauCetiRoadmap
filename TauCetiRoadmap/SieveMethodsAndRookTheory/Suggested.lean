import Mathlib
import TauCeti.Combinatorics.SimpleGraph.Matching.Polynomial
import TauCeti.Data.Finset.Inversions
import TauCeti.RingTheory.Polynomial.GaussianBinomial.Basic

/-!
# Sieve methods, rook theory and the involution principle: target signatures

These signatures are suggested forms, not an exhaustive checklist. `README.md` is the definitive
specification; discharging these statements finishes neither a layer nor the roadmap.

Stated here, against the pinned Mathlib and Tau Ceti, the definitions complete and each theorem with
`sorry`: the property counts and
the sieve formulas with their polynomial forms (§1.1); the symmetric case and Proposition 2.2.2
(§1.2); the expansion of a unit Hessenberg determinant and Proposition 2.2.6 (§1.3); the binomial
determinants for permutations with a given descent set, their `q`-analogues (2.21) against Tau
Ceti's Gaussian binomial coefficients `TauCeti.gaussianBinomial` and inversion sets
`Finset.inversions`, and (2.20) as a product of Gaussian binomial coefficients (§1.4);
sign-reversing involutions and the involution of the combinatorial sieve (§2.1); the first-exit
iteration, the involution principle and sieve equivalence (§2.2); rook numbers with the bridge to
matchings, the cell recurrence and the rectangle (§3.1); the marked-hit count and Theorem 2.3.1
(§3.2); Lemma 2.3.4, the ménage board and Touchard's formula (§3.3); the factorization of Ferrers
boards in the falling-factorial basis, for Young diagrams and for weakly increasing column heights,
and Corollaries 2.4.2–2.4.3 (§3.4); Theorem 2.4.4 and Corollary 2.4.5 (§3.5).

Not stated through its owner: the descent set of WordAndPermutationStatistics §1.1, for which
`stanleyDescentSet` below stands in (it is that section's descent set shifted by one), and the
counts `β_n(S)` and the `q`-multinomial coefficient of WordAndPermutationStatistics §§2.1 and 1.3,
which the statements of §1.4 write out as a count of permutations and as a product of Gaussian
binomial coefficients.
-/

noncomputable section

open Finset Polynomial

namespace TauCetiRoadmap.SieveMethodsAndRookTheory

/-! ## Layer 1: inclusion–exclusion -/

section PropertyCounts

variable {A S G : Type*} [Fintype A] [DecidableEq S]

/-- `f_=(T)`: the total weight of the objects whose set of properties is exactly `T` (§1.1). -/
def exactWeight [AddCommMonoid G] (P : A → Finset S) (w : A → G) (T : Finset S) : G :=
  (univ.filter fun x => P x = T).sum w

/-- `f_≥(T)`: the total weight of the objects having at least the properties in `T` (§1.1). -/
def atLeastWeight [AddCommMonoid G] (P : A → Finset S) (w : A → G) (T : Finset S) : G :=
  (univ.filter fun x => T ⊆ P x).sum w

/-- `f_≤(T)`: the total weight of the objects having at most the properties in `T` (§1.1). -/
def atMostWeight [AddCommMonoid G] (P : A → Finset S) (w : A → G) (T : Finset S) : G :=
  (univ.filter fun x => P x ⊆ T).sum w

/-- **(2.4)** (§1.1): `f_=(T) = Σ_{Y ⊇ T} (-1)^{#(Y \ T)} f_≥(Y)`. -/
theorem exactWeight_eq_sum_superset [Fintype S] [AddCommGroup G] (P : A → Finset S) (w : A → G)
    (T : Finset S) :
    exactWeight P w T =
      ∑ Y ∈ univ.filter (fun Y => T ⊆ Y), (-1 : ℤ) ^ #(Y \ T) • atLeastWeight P w Y := by
  sorry

/-- **(2.8), second part** (§1.1): `f_=(T) = Σ_{Y ⊆ T} (-1)^{#(T \ Y)} f_≤(Y)`. -/
theorem exactWeight_eq_sum_subset [AddCommGroup G] (P : A → Finset S) (w : A → G)
    (T : Finset S) :
    exactWeight P w T = ∑ Y ∈ T.powerset, (-1 : ℤ) ^ #(T \ Y) • atMostWeight P w Y := by
  sorry

/-- **(2.25)** (§1.1), over any commutative semiring: `Σ_X f_=(X) (y+1)^{#X} = Σ_Y f_≥(Y) y^{#Y}`. -/
theorem sum_exactWeight_mul_X_add_one_pow [Fintype S] {R : Type*} [CommSemiring R]
    (P : A → Finset S) (w : A → R) :
    ∑ X ∈ (univ : Finset (Finset S)), Polynomial.C (exactWeight P w X) * (Polynomial.X + 1) ^ #X =
      ∑ Y ∈ (univ : Finset (Finset S)), Polynomial.C (atLeastWeight P w Y) * Polynomial.X ^ #Y := by
  sorry

/-- **(2.24)** (§1.1): `Σ_X f_=(X) x^{#X} = Σ_Y f_≥(Y) (x-1)^{#Y}`. -/
theorem sum_exactWeight_mul_X_pow [Fintype S] {R : Type*} [CommRing R]
    (P : A → Finset S) (w : A → R) :
    ∑ X ∈ (univ : Finset (Finset S)), Polynomial.C (exactWeight P w X) * Polynomial.X ^ #X =
      ∑ Y ∈ (univ : Finset (Finset S)),
        Polynomial.C (atLeastWeight P w Y) * (Polynomial.X - 1) ^ #Y := by
  sorry

/-- The bridge to Mathlib's set-family form (§1.1): for a family `s` of subsets of `A`, with
`P x = {i | x ∈ s i}`, `f_≥(T)` is the weight of `⋂_{i ∈ T} s i` (all of `A` when `T = ∅`). -/
theorem atLeastWeight_setFamily [Fintype S] [AddCommMonoid G] (s : S → Finset A) (w : A → G)
    (T : Finset S) [DecidableEq A] :
    atLeastWeight (fun x => univ.filter fun i => x ∈ s i) w T = ∑ x ∈ T.inf s, w x := by
  sorry

/-- **The symmetric case** (§1.2): if `f_≥(T) = b(#S - #T)` for every `T`, then
`f_=(T) = Σ_i (-1)^{m-i} C(m,i) b(i)` with `m = #S - #T`. -/
theorem exactWeight_of_symmetric [Fintype S] [AddCommGroup G] (P : A → Finset S) (w : A → G)
    (b : ℕ → G) (hb : ∀ T, atLeastWeight P w T = b (Fintype.card S - #T)) (T : Finset S) :
    exactWeight P w T =
      ∑ i ∈ range (Fintype.card S - #T + 1),
        ((-1 : ℤ) ^ (Fintype.card S - #T - i) * (Fintype.card S - #T).choose i) • b i := by
  sorry

/-- **Proposition 2.2.2** (§1.2), for one `n = #S`: if the number of objects lacking at most the
properties in `T` is `g(#T)` for every `T ⊆ S`, then the number of objects with none of the
properties is `Δⁿ g (0)`. -/
theorem card_none_eq_fwdDiff_iter [Fintype S] (P : A → Finset S) (g : ℕ → ℤ)
    (hg : ∀ T : Finset S, (#(univ.filter fun x => Tᶜ ⊆ P x) : ℤ) = g #T) :
    (#(univ.filter fun x => P x = ∅) : ℤ) = (fwdDiff 1)^[Fintype.card S] g 0 := by
  sorry

end PropertyCounts

/-- The cut sequence `(s₀, s₁, …, s_k, s_{k+1}) = (0, t₁, …, t_k, n)` of a finite set
`T = {t₁ < ⋯ < t_k}` of natural numbers (§1.3). -/
def cutSeq (T : Finset ℕ) (n : ℕ) : Fin (#T + 2) → ℕ :=
  Fin.cons 0 (Fin.snoc (α := fun _ => ℕ) (fun i => T.orderEmbOfFin rfl i) n)

/-- **The expansion of a unit Hessenberg determinant** (§1.3): if `f(i,i) = 1` for `1 ≤ i ≤ k`
and `f(i,j) = 0` for `j < i ≤ k`, then `det [f(i, j+1)]_{0 ≤ i,j ≤ k}` is
`Σ_{Y ⊆ [1,k]} (-1)^{k - #Y} f(t₀,t₁) f(t₁,t₂) ⋯ f(t_{#Y}, k+1)`, `t` the cut sequence of `Y`. -/
theorem det_unitHessenberg {R : Type*} [CommRing R] (k : ℕ) (f : ℕ → ℕ → R)
    (h1 : ∀ i, 1 ≤ i → i ≤ k → f i i = 1) (h0 : ∀ i j, j < i → i ≤ k → f i j = 0) :
    (Matrix.of fun i j : Fin (k + 1) => f i (j + 1)).det =
      ∑ Y ∈ (Icc 1 k).powerset, (-1 : R) ^ (k - #Y) *
        ∏ i : Fin (#Y + 1), f (cutSeq Y (k + 1) i.castSucc) (cutSeq Y (k + 1) i.succ) := by
  sorry

/-- **Proposition 2.2.6** (§1.3). -/
theorem exactWeight_eq_mul_det {A R : Type*} [Fintype A] [CommRing R] (n : ℕ)
    (P : A → Finset ℕ) (hP : ∀ x, P x ⊆ Icc 1 n) (w : A → R) (c : R) (e : ℕ → ℕ → R)
    (he1 : ∀ i, e i i = 1) (he0 : ∀ i j, j < i → e i j = 0)
    (hf : ∀ T ⊆ Icc 1 n, atMostWeight P w T =
      c * ∏ i : Fin (#T + 1), e (cutSeq T n i.castSucc) (cutSeq T n i.succ))
    (T : Finset ℕ) (hT : T ⊆ Icc 1 n) :
    exactWeight P w T =
      c * (Matrix.of fun i j : Fin (#T + 1) => e (cutSeq T n i.castSucc) (cutSeq T n j.succ)).det := by
  sorry

/-- Stand-in for the descent set of WordAndPermutationStatistics §1.1, in Stanley's indexing: the
`j + 1` such that `w (j + 1) < w j`, for a permutation of `Fin n` read as the word
`w 0 ⋯ w (n-1)`. -/
def stanleyDescentSet {n : ℕ} (w : Equiv.Perm (Fin n)) : Finset ℕ :=
  ((univ : Finset (Fin n)).filter fun j : Fin n => ∃ h : (j : ℕ) + 1 < n, w ⟨j + 1, h⟩ < w j).image
    fun j : Fin n => (j : ℕ) + 1

/-- **(2.17)** (§1.4): `β_n(S) = det [C(n - s_i, s_{j+1} - s_i)]`, with the entry `0` when
`s_{j+1} < s_i`. -/
theorem card_descentSet_eq_det_choose (n : ℕ) (S : Finset ℕ) (hS : S ⊆ Ico 1 n) :
    (#(univ.filter fun w : Equiv.Perm (Fin n) => stanleyDescentSet w = S) : ℤ) =
      (Matrix.of fun i j : Fin (#S + 1) =>
        if cutSeq S n i.castSucc ≤ cutSeq S n j.succ then
          ((n - cutSeq S n i.castSucc).choose (cutSeq S n j.succ - cutSeq S n i.castSucc) : ℤ)
        else 0).det := by
  sorry

/-- **(2.16) with the factorials cleared** (§1.4): `β_n(S) = det [C(s_{j+1}, s_i)]`. -/
theorem card_descentSet_eq_det_choose' (n : ℕ) (S : Finset ℕ) (hS : S ⊆ Ico 1 n) :
    (#(univ.filter fun w : Equiv.Perm (Fin n) => stanleyDescentSet w = S) : ℤ) =
      (Matrix.of fun i j : Fin (#S + 1) =>
        ((cutSeq S n j.succ).choose (cutSeq S n i.castSucc) : ℤ)).det := by
  sorry

/-- **(2.20)** (§1.4), as a product of Gaussian binomial coefficients:
`Σ_{D(w) ⊆ S} q^{inv(w)} = ∏_i [s_{i+1}, s_i]_q`, for `q` in any commutative semiring. -/
theorem sum_pow_inv_descentSet_subset_eq_prod {R : Type*} [CommSemiring R] (q : R) (n : ℕ)
    (S : Finset ℕ) (hS : S ⊆ Ico 1 n) :
    ∑ w ∈ univ.filter (fun w : Equiv.Perm (Fin n) => stanleyDescentSet w ⊆ S),
        q ^ #((univ : Finset (Fin n)).inversions w) =
      ∏ i : Fin (#S + 1),
        TauCeti.gaussianBinomial q (cutSeq S n i.succ) (cutSeq S n i.castSucc) := by
  sorry

/-- **(2.21)** (§1.4): `β_n(S, q) = det [[n - s_i, s_{j+1} - s_i]_q]`, with the entry `0` when
`s_{j+1} < s_i`, for `q` in any commutative ring. -/
theorem sum_pow_inv_descentSet_eq_det {R : Type*} [CommRing R] (q : R) (n : ℕ) (S : Finset ℕ)
    (hS : S ⊆ Ico 1 n) :
    ∑ w ∈ univ.filter (fun w : Equiv.Perm (Fin n) => stanleyDescentSet w = S),
        q ^ #((univ : Finset (Fin n)).inversions w) =
      (Matrix.of fun i j : Fin (#S + 1) =>
        if cutSeq S n i.castSucc ≤ cutSeq S n j.succ then
          TauCeti.gaussianBinomial q (n - cutSeq S n i.castSucc)
            (cutSeq S n j.succ - cutSeq S n i.castSucc)
        else 0).det := by
  sorry

/-- **(2.21), second form** (§1.4): `β_n(S, q) = det [[s_{j+1}, s_i]_q]`. -/
theorem sum_pow_inv_descentSet_eq_det' {R : Type*} [CommRing R] (q : R) (n : ℕ) (S : Finset ℕ)
    (hS : S ⊆ Ico 1 n) :
    ∑ w ∈ univ.filter (fun w : Equiv.Perm (Fin n) => stanleyDescentSet w = S),
        q ^ #((univ : Finset (Fin n)).inversions w) =
      (Matrix.of fun i j : Fin (#S + 1) =>
        TauCeti.gaussianBinomial q (cutSeq S n j.succ) (cutSeq S n i.castSucc)).det := by
  sorry

/-! ## Layer 2: involutions -/

/-- A sign-reversing involution of a finite set `X` with signs `ε` (§2.1): an involution of `X`
that reverses the sign of each point it moves and whose fixed points are positive. -/
structure SignReversingInvolution {ι : Type*} (X : Finset ι) (ε : ι → ℤˣ) where
  /-- The involution. -/
  toFun : ι → ι
  mapsTo : ∀ x ∈ X, toFun x ∈ X
  involutive : ∀ x ∈ X, toFun (toFun x) = x
  sign_toFun : ∀ x ∈ X, toFun x ≠ x → ε (toFun x) = -ε x
  sign_fixed : ∀ x ∈ X, toFun x = x → ε x = 1

/-- Weighted cancellation (§2.1): an involution that negates the weights of the points it moves
leaves the sum of the weights over its fixed points. -/
theorem sum_eq_sum_fixed_of_involution {ι G : Type*} [DecidableEq ι] [AddCommGroup G]
    (X : Finset ι) (τ : ι → ι) (f : ι → G) (hmaps : ∀ x ∈ X, τ x ∈ X)
    (hinv : ∀ x ∈ X, τ (τ x) = x) (hf : ∀ x ∈ X, τ x ≠ x → f (τ x) = -f x) :
    ∑ x ∈ X, f x = ∑ x ∈ X.filter (fun x => τ x = x), f x := by
  sorry

/-- **(2.31)** (§2.1): the number of fixed points is the signed size of `X`. -/
theorem SignReversingInvolution.card_fixed {ι : Type*} [DecidableEq ι] {X : Finset ι}
    {ε : ι → ℤˣ} (τ : SignReversingInvolution X ε) :
    (#(X.filter fun x => τ.toFun x = x) : ℤ) = ∑ x ∈ X, (ε x : ℤ) := by
  sorry

/-- The involution of the combinatorial sieve (§2.1): on the pairs `(x, Y)` with `Y ⊆ P x`,
signed by the parity of `#Y`, toggle the least property of `x` in `Y` (and fix `(x, ∅)` when
`P x = ∅`). -/
def sieveInvolution {A S : Type*} [Fintype A] [DecidableEq A] [Fintype S] [LinearOrder S]
    (P : A → Finset S) :
    SignReversingInvolution ((univ : Finset (A × Finset S)).filter fun p => p.2 ⊆ P p.1)
      (fun p => (-1) ^ #p.2) where
  toFun p := if h : (P p.1).Nonempty then (p.1, symmDiff p.2 {(P p.1).min' h}) else p
  mapsTo p hp := by
    simp only [mem_filter, mem_univ, true_and] at hp ⊢
    split_ifs with h
    · intro a ha
      rcases mem_symmDiff.mp ha with ha | ha
      · exact hp ha.1
      · exact mem_singleton.mp ha.1 ▸ min'_mem _ h
    · exact hp
  involutive p _ := by
    by_cases h : (P p.1).Nonempty
    · simp [h]
    · simp [h]
  sign_toFun p _ hne := by
    by_cases h : (P p.1).Nonempty
    · simp only [h, ↓reduceDIte]
      by_cases hm : (P p.1).min' h ∈ p.2
      · have hs : symmDiff p.2 {(P p.1).min' h} = p.2.erase ((P p.1).min' h) := by
          ext a; simp only [mem_symmDiff, mem_singleton, mem_erase]; grind
        rw [hs, ← card_erase_add_one hm, pow_succ]
        simp
      · have hs : symmDiff p.2 {(P p.1).min' h} = insert ((P p.1).min' h) p.2 := by
          ext a; simp only [mem_symmDiff, mem_singleton, mem_insert]; grind
        rw [hs, card_insert_of_notMem hm, pow_succ]
        simp
    · simp [h] at hne
  sign_fixed p hp hfix := by
    simp only [mem_filter, mem_univ, true_and] at hp
    by_cases h : (P p.1).Nonempty
    · simp only [h, ↓reduceDIte, Prod.ext_iff, true_and] at hfix
      have := congrArg ((P p.1).min' h ∈ ·) hfix
      simp [mem_symmDiff] at this
    · rw [not_nonempty_iff_eq_empty.mp h, subset_empty] at hp
      simp [hp]

/-- The fixed points of the sieve involution are the `(x, ∅)` with `P x = ∅` (§2.1). -/
theorem sieveInvolution_eq_self_iff {A S : Type*} [Fintype A] [DecidableEq A] [Fintype S]
    [LinearOrder S] (P : A → Finset S) (p : A × Finset S) (hp : p.2 ⊆ P p.1) :
    (sieveInvolution P).toFun p = p ↔ P p.1 = ∅ ∧ p.2 = ∅ := by
  sorry

/-- **(2.30)** (§2.1), with weights in a commutative monoid. -/
theorem exactWeight_empty_add_sum_odd {A S G : Type*} [Fintype A] [Fintype S] [DecidableEq S]
    [AddCommMonoid G] (P : A → Finset S) (w : A → G) :
    exactWeight P w ∅ + ∑ Y ∈ univ.filter (fun Y : Finset S => Odd #Y), atLeastWeight P w Y =
      ∑ Y ∈ univ.filter (fun Y : Finset S => Even #Y), atLeastWeight P w Y := by
  sorry

section FirstExit

variable {X X' : Type*}

/-- The first point of the forward orbit of `a` under `φ` that satisfies `p`, and `a` itself if
there is none (§2.2). -/
def firstExit (φ : X' → X') (p : X' → Prop) (a : X') : X' :=
  open Classical in
  if h : ∃ n, p (φ^[n] a) then φ^[Nat.find h] a else a

/-- **The involution principle** (§2.2): for sign-reversing involutions `τ`, `τ'` of finite
types and a sign-preserving bijection `f`, the first exit of `f x` from the orbit of
`f ∘ τ ∘ f⁻¹ ∘ τ'` into the fixed points of `τ'` is a bijection `Fix τ → Fix τ'`. -/
theorem bijOn_firstExit_involution [Fintype X] [Fintype X'] [DecidableEq X] [DecidableEq X']
    {ε : X → ℤˣ} {ε' : X' → ℤˣ} (τ : SignReversingInvolution (univ : Finset X) ε)
    (τ' : SignReversingInvolution (univ : Finset X') ε') (f : X ≃ X')
    (hf : ∀ x, ε' (f x) = ε x) :
    Set.BijOn (fun x => firstExit (f ∘ τ.toFun ∘ f.symm ∘ τ'.toFun)
        (fun y => τ'.toFun y = y) (f x))
      (Function.fixedPoints τ.toFun) (Function.fixedPoints τ'.toFun) := by
  sorry

/-- The return map of sieve equivalence on `X'` (§2.2): `y ↦ f (g⁻¹ y)` on `Y'`, the identity
elsewhere. -/
def sieveReturn {Y : Set X} {Y' : Set X'} (f : X ≃ X') (g : Y ≃ Y') (y : X') : X' :=
  open Classical in
  if h : y ∈ Y' then f (g.symm ⟨y, h⟩) else y

/-- **Sieve equivalence** (§2.2): for finite `X`, the first exit of `f x` from `Y'` under the
return map is a bijection `X \ Y → X' \ Y'`. -/
theorem bijOn_firstExit_sieveReturn [Finite X] (Y : Set X) (Y' : Set X') (f : X ≃ X')
    (g : Y ≃ Y') :
    Set.BijOn (fun x => firstExit (sieveReturn f g) (· ∉ Y') (f x)) Yᶜ Y'ᶜ := by
  sorry

/-- **(2.34)** (§2.2): for disjoint `Y`, `Y'` in one finite set and `f = id`, the bijection is
`g⁻¹` on `Y'` and the identity elsewhere. -/
theorem firstExit_sieveReturn_of_disjoint [Finite X] (Y Y' : Set X) (hY : Disjoint Y Y')
    (g : Y ≃ Y') (x : X) (hx : x ∉ Y) :
    firstExit (sieveReturn (Equiv.refl X) g) (· ∉ Y') x =
      open Classical in if h : x ∈ Y' then (g.symm ⟨x, h⟩ : X) else x := by
  sorry

end FirstExit

/-! ## Layer 3: rook theory -/

section Rooks

variable {α β : Type*} [DecidableEq α] [DecidableEq β]

/-- A set of cells is nonattacking when both projections are injective on it (§3.1). -/
def IsNonattacking (C : Finset (α × β)) : Prop :=
  Set.InjOn Prod.fst (C : Set (α × β)) ∧ Set.InjOn Prod.snd (C : Set (α × β))

/-- The rook number `r_k(B)`: the number of nonattacking `k`-sets of cells of `B` (§3.1). -/
def rookNumber (B : Finset (α × β)) (k : ℕ) : ℕ :=
  Nat.card {C : Finset (α × β) // C ⊆ B ∧ #C = k ∧ IsNonattacking C}

/-- The rook polynomial `Σ_k r_k(B) xᵏ` (§3.1). -/
def rookPolynomial (R : Type*) [CommSemiring R] (B : Finset (α × β)) : R[X] :=
  ∑ k ∈ range (#B + 1), (rookNumber B k : R[X]) * X ^ k

/-- The bipartite graph of a board on the rows `α` and columns `β` (§3.1). -/
def boardGraph (B : Finset (α × β)) : SimpleGraph (α ⊕ β) :=
  SimpleGraph.fromRel fun u v => ∃ a b, u = Sum.inl a ∧ v = Sum.inr b ∧ (a, b) ∈ B

/-- Rook numbers are matching numbers of the bipartite graph (§3.1). -/
theorem rookNumber_eq_matchingCount (B : Finset (α × β)) (k : ℕ) :
    rookNumber B k = (boardGraph B).matchingCount k := by
  sorry

/-- The cell recurrence (§3.1). -/
theorem rookNumber_succ_eq (B : Finset (α × β)) {c : α × β} (hc : c ∈ B) (k : ℕ) :
    rookNumber B (k + 1) =
      rookNumber (B.erase c) (k + 1) +
        rookNumber (B.filter fun d => d.1 ≠ c.1 ∧ d.2 ≠ c.2) k := by
  sorry

/-- Rook numbers of a rectangle (§3.1). -/
theorem rookNumber_product (s : Finset α) (t : Finset β) (k : ℕ) :
    rookNumber (s ×ˢ t) k = (#s).choose k * (#t).choose k * k.factorial := by
  sorry

/-- Multiplicativity for boards with disjoint rows and disjoint columns (§3.1). -/
theorem rookPolynomial_union (R : Type*) [CommSemiring R] (B₁ B₂ : Finset (α × β))
    (hrow : Disjoint (B₁.image Prod.fst) (B₂.image Prod.fst))
    (hcol : Disjoint (B₁.image Prod.snd) (B₂.image Prod.snd)) :
    rookPolynomial R (B₁ ∪ B₂) = rookPolynomial R B₁ * rookPolynomial R B₂ := by
  sorry

/-- The hit number `N_j(B)`: the number of permutations whose graph meets `B` in exactly `j`
cells (§3.2). -/
def hitNumber [Fintype α] (B : Finset (α × α)) (j : ℕ) : ℕ :=
  #(univ.filter fun w : Equiv.Perm α => #(B.filter fun c => w c.1 = c.2) = j)

/-- The hit polynomial `Σ_j N_j xʲ` (§3.2). -/
def hitPolynomial (R : Type*) [CommSemiring R] [Fintype α] (B : Finset (α × α)) : R[X] :=
  ∑ j ∈ range (Fintype.card α + 1), (hitNumber B j : R[X]) * X ^ j

/-- **Marked hits** (§3.2): counting permutations with a marked `k`-set of hits in two ways,
`Σ_j C(j, k) N_j = r_k (n - k)!`. -/
theorem sum_choose_mul_hitNumber [Fintype α] (B : Finset (α × α)) (k : ℕ) :
    ∑ j ∈ range (Fintype.card α + 1), j.choose k * hitNumber B j =
      rookNumber B k * (Fintype.card α - k).factorial := by
  sorry

/-- **Theorem 2.3.1, (2.22)** (§3.2): `Σ_j N_j xʲ = Σ_k r_k (n - k)! (x - 1)ᵏ`. -/
theorem hitPolynomial_eq_sum_rook_mul_factorial (R : Type*) [CommRing R] [Fintype α]
    (B : Finset (α × α)) :
    hitPolynomial R B =
      ∑ k ∈ range (Fintype.card α + 1),
        ((rookNumber B k * (Fintype.card α - k).factorial : ℕ) : R[X]) * (X - 1) ^ k := by
  sorry

end Rooks

/-- The ménage board: the cells `(i, i)` and `(i, i + 1 mod n)` (§3.3). -/
def menageBoard (n : ℕ) : Finset (Fin n × Fin n) :=
  univ.filter fun c => c.2 = c.1 ∨ c.2 = finRotate n c.1

/-- The `k`-subsets of `m` points on a circle with no two consecutive points (§3.3). -/
def circularNonconsecutive (m k : ℕ) : Finset (Finset (Fin m)) :=
  ((univ : Finset (Fin m)).powersetCard k).filter fun T =>
    Disjoint T (T.map (finRotate m).toEmbedding)

/-- **Lemma 2.3.4** (§3.3), for all `m` and `k`, with natural-number subtraction. -/
theorem sub_mul_card_circularNonconsecutive (m k : ℕ) :
    (m - k) * #(circularNonconsecutive m k) = m * (m - k).choose k := by
  sorry

/-- **Example 2.3.3** (§3.3). -/
theorem rookNumber_menageBoard {n : ℕ} (hn : 2 ≤ n) (k : ℕ) :
    rookNumber (menageBoard n) k = #(circularNonconsecutive (2 * n) k) := by
  sorry

/-- **Touchard's formula, Corollary 2.3.5** (§3.3); the division is exact by Lemma 2.3.4. -/
theorem hitNumber_menageBoard_zero {n : ℕ} (hn : 2 ≤ n) :
    (hitNumber (menageBoard n) 0 : ℤ) =
      ∑ k ∈ range (n + 1),
        (-1) ^ k * ((2 * n * (2 * n - k).choose k / (2 * n - k) : ℕ) : ℤ) * (n - k).factorial := by
  sorry

/-- The board with `m` columns of heights `b 0, …, b (m-1)`: the cells `(r, i)` with `r < b i`
(§3.4). For weakly increasing `b` it is a Ferrers board. -/
def columnBoard {m : ℕ} (b : Fin m → ℕ) : Finset (ℕ × Fin m) :=
  univ.biUnion fun i => (range (b i)).image fun r => (r, i)

/-- **The Ferrers factorization in the falling-factorial basis** (§3.4): for weakly increasing
column heights, `Σ_k r_k (x)_{m-k} = ∏_i (x + b_i - i)` (columns indexed from `0`). -/
theorem sum_rookNumber_mul_descPochhammer_columnBoard {m : ℕ} (b : Fin m → ℕ)
    (hb : Monotone b) :
    ∑ k ∈ range (m + 1), (rookNumber (columnBoard b) k : ℤ[X]) * descPochhammer ℤ (m - k) =
      ∏ i : Fin m, (X + C ((b i : ℤ) - i)) := by
  sorry

/-- **Theorem 2.4.1** (§3.4) for the board `μ.cells` of a Young diagram and any `m` at least its
number of rows. -/
theorem sum_rookNumber_mul_descPochhammer_cells (μ : YoungDiagram) (m : ℕ)
    (hm : μ.colLen 0 ≤ m) :
    ∑ k ∈ range (m + 1), (rookNumber μ.cells k : ℤ[X]) * descPochhammer ℤ (m - k) =
      ∏ j ∈ range m, (X + C ((μ.rowLen j + j + 1 : ℤ) - m)) := by
  sorry

/-- **Corollary 2.4.2** (§3.4): the staircase with rows of lengths `m - 1, …, 1, 0`. -/
theorem rookNumber_staircase (m k : ℕ) (hk : k ≤ m) :
    rookNumber ((range m ×ˢ range m).filter fun c : ℕ × ℕ => c.1 + c.2 + 2 ≤ m) k =
      Nat.stirlingSecond m (m - k) := by
  sorry

/-- **Corollary 2.4.3** (§3.4). -/
theorem rookNumber_cells_eq_iff (μ ν : YoungDiagram) (m : ℕ) (hμ : μ.colLen 0 ≤ m)
    (hν : ν.colLen 0 ≤ m) :
    (∀ k, rookNumber μ.cells k = rookNumber ν.cells k) ↔
      (range m).val.map (fun j => μ.rowLen j + j) = (range m).val.map (fun j => ν.rowLen j + j) := by
  sorry

/-- **Theorem 2.4.4** (§3.5). -/
theorem ncard_rookEquivalent (μ : YoungDiagram) (m : ℕ)
    (hm : ∀ j < μ.colLen 0, μ.rowLen j + j + 2 ≤ m) :
    {ν : YoungDiagram | ∀ k, rookNumber ν.cells k = rookNumber μ.cells k}.ncard =
      ∏ i ∈ Icc 1 m,
        Nat.multichoose (#((range m).filter fun j => μ.rowLen j + j + 1 + i = m))
          (#((range m).filter fun j => μ.rowLen j + j + 1 + (i + 1) = m)) := by
  sorry

/-- **Corollary 2.4.5** (§3.5). -/
theorem existsUnique_rookEquivalent_strictAnti (μ : YoungDiagram) :
    ∃! ν : YoungDiagram, (∀ k, rookNumber ν.cells k = rookNumber μ.cells k) ∧
      ∀ i j, i < j → j < ν.colLen 0 → ν.rowLen j < ν.rowLen i := by
  sorry

end TauCetiRoadmap.SieveMethodsAndRookTheory
