import Mathlib
import TauCeti.Combinatorics.NonintersectingPaths.Basic
import TauCeti.Combinatorics.SimpleGraph.Matching.Polynomial

/-!
# Sieve methods, rook theory and the involution principle: target signatures

These signatures are suggested forms, not an exhaustive checklist. `README.md` is the definitive
specification; discharging these statements finishes neither a layer nor the roadmap.

Stated here, against the pinned Mathlib and Tau Ceti, each with `sorry`: the property counts and
the sieve formulas with their polynomial forms (§1.1); the symmetric case and Proposition 2.2.2
(§1.2); the expansion of a unit Hessenberg determinant and Proposition 2.2.6 (§1.3); the two
binomial determinants for permutations with a given descent set (§1.4); sign-reversing
involutions and the involution `τ` of the combinatorial sieve (§2.1); the involution principle and
sieve equivalence (§2.2); rook numbers with the bridge to matchings, the cell recurrence and the
rectangle (§3.1); Theorem 2.3.1 (§3.2); Lemma 2.3.4, the ménage board and Touchard's formula
(§3.3); Theorem 2.4.1 and Corollaries 2.4.2–2.4.3 (§3.4); Theorem 2.4.4 and Corollary 2.4.5
(§3.5); the unimodality predicates with the valley criterion and log-concavity (§4.1); the counts
and series of unimodal sequences, double partitions and V-partitions (§§4.2–4.3); the weighted
right/down grid, its path generating function, the crossing lemma, Theorem 2.7.1 with the
monotone criterion, and Example 2.7.2 (§§5.1–5.3).

Not statable at the pins, and therefore not stated: the `q`-analogues of §1.4 (the descent-set
counts weighted by inversions are stated with the `q`-multinomial coefficients of the roadmap
PermutationStatistics §5.1, which exist in neither Mathlib nor Tau Ceti at the pins); the
statement of §1.4 through `β_n(S)` by name (PermutationStatistics §2.1), which is written out
below as a count of permutations instead, with `stanleyDescentSet` standing in for the descent set
of PermutationStatistics §1.1.
-/

noncomputable section

open Finset Polynomial

namespace TauCetiRoadmap.SieveMethodsAndRookTheory

/-! ## Layer 1: inclusion–exclusion -/

section PropertyCounts

variable {A S G : Type*} [Fintype A] [DecidableEq S]

/-- `f_=(T)`: the total weight of the objects whose set of properties is exactly `T` (§1.1). -/
def weightExact [AddCommMonoid G] (P : A → Finset S) (w : A → G) (T : Finset S) : G :=
  ∑ x ∈ univ.filter (fun x => P x = T), w x

/-- `f_≥(T)`: the total weight of the objects having at least the properties in `T` (§1.1). -/
def weightAtLeast [AddCommMonoid G] (P : A → Finset S) (w : A → G) (T : Finset S) : G :=
  ∑ x ∈ univ.filter (fun x => T ⊆ P x), w x

/-- `f_≤(T)`: the total weight of the objects having at most the properties in `T` (§1.1). -/
def weightAtMost [AddCommMonoid G] (P : A → Finset S) (w : A → G) (T : Finset S) : G :=
  ∑ x ∈ univ.filter (fun x => P x ⊆ T), w x

/-- **(2.4)** (§1.1): `f_=(T) = Σ_{Y ⊇ T} (-1)^{#(Y \ T)} f_≥(Y)`. -/
theorem weightExact_eq_sum_superset [Fintype S] [AddCommGroup G] (P : A → Finset S) (w : A → G)
    (T : Finset S) :
    weightExact P w T =
      ∑ Y ∈ univ.filter (fun Y => T ⊆ Y), (-1 : ℤ) ^ #(Y \ T) • weightAtLeast P w Y := by
  sorry

/-- **(2.8), second part** (§1.1): `f_=(T) = Σ_{Y ⊆ T} (-1)^{#(T \ Y)} f_≤(Y)`. -/
theorem weightExact_eq_sum_subset [AddCommGroup G] (P : A → Finset S) (w : A → G)
    (T : Finset S) :
    weightExact P w T = ∑ Y ∈ T.powerset, (-1 : ℤ) ^ #(T \ Y) • weightAtMost P w Y := by
  sorry

/-- **(2.25)** (§1.1), over any commutative semiring: `Σ_X f_=(X) (y+1)^{#X} = Σ_Y f_≥(Y) y^{#Y}`. -/
theorem sum_weightExact_mul_X_add_one_pow [Fintype S] {R : Type*} [CommSemiring R]
    (P : A → Finset S) (w : A → R) :
    ∑ X ∈ (univ : Finset (Finset S)), Polynomial.C (weightExact P w X) * (Polynomial.X + 1) ^ #X =
      ∑ Y ∈ (univ : Finset (Finset S)), Polynomial.C (weightAtLeast P w Y) * Polynomial.X ^ #Y := by
  sorry

/-- **(2.24)** (§1.1): `Σ_X f_=(X) x^{#X} = Σ_Y f_≥(Y) (x-1)^{#Y}`. -/
theorem sum_weightExact_mul_X_pow [Fintype S] {R : Type*} [CommRing R]
    (P : A → Finset S) (w : A → R) :
    ∑ X ∈ (univ : Finset (Finset S)), Polynomial.C (weightExact P w X) * Polynomial.X ^ #X =
      ∑ Y ∈ (univ : Finset (Finset S)),
        Polynomial.C (weightAtLeast P w Y) * (Polynomial.X - 1) ^ #Y := by
  sorry

/-- The bridge to Mathlib's set-family form (§1.1): for a family `s` of subsets of `A`, with
`P x = {i | x ∈ s i}`, `f_≥(T)` is the weight of `⋂_{i ∈ T} s i` (all of `A` when `T = ∅`). -/
theorem weightAtLeast_setFamily [Fintype S] [AddCommMonoid G] (s : S → Finset A) (w : A → G)
    (T : Finset S) [DecidableEq A] :
    weightAtLeast (fun x => univ.filter fun i => x ∈ s i) w T = ∑ x ∈ T.inf s, w x := by
  sorry

/-- **The symmetric case** (§1.2): if `f_≥(T) = b(#S - #T)` for every `T`, then
`f_=(T) = Σ_i (-1)^{m-i} C(m,i) b(i)` with `m = #S - #T`. -/
theorem weightExact_of_symmetric [Fintype S] [AddCommGroup G] (P : A → Finset S) (w : A → G)
    (b : ℕ → G) (hb : ∀ T, weightAtLeast P w T = b (Fintype.card S - #T)) (T : Finset S) :
    weightExact P w T =
      ∑ i ∈ range (Fintype.card S - #T + 1),
        ((-1 : ℤ) ^ (Fintype.card S - #T - i) * (Fintype.card S - #T).choose i) • b i := by
  sorry

end PropertyCounts

/-- **Proposition 2.2.2** (§1.2): if, for every `n` and every set `T` of properties among the `n`
properties of `B_n`, the number of objects lacking at most the properties in `T` is `g(#T)`,
then the number of objects with none of the properties is `Δⁿ g (0)`. -/
theorem card_none_eq_fwdDiff_iter (B S : ℕ → Type*) [∀ n, Fintype (B n)] [∀ n, Fintype (S n)]
    [∀ n, DecidableEq (S n)] (hS : ∀ n, Fintype.card (S n) = n) (P : ∀ n, B n → Finset (S n))
    (g : ℕ → ℤ) (hg : ∀ n (T : Finset (S n)), (#(univ.filter fun x => Tᶜ ⊆ P n x) : ℤ) = g #T)
    (n : ℕ) :
    (#(univ.filter fun x => P n x = ∅) : ℤ) = (fwdDiff 1)^[n] g 0 := by
  sorry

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
theorem weightExact_eq_mul_det {A R : Type*} [Fintype A] [CommRing R] (n : ℕ)
    (P : A → Finset ℕ) (hP : ∀ x, P x ⊆ Icc 1 n) (w : A → R) (c : R) (e : ℕ → ℕ → R)
    (he1 : ∀ i, e i i = 1) (he0 : ∀ i j, j < i → e i j = 0)
    (hf : ∀ T ⊆ Icc 1 n, weightAtMost P w T =
      c * ∏ i : Fin (#T + 1), e (cutSeq T n i.castSucc) (cutSeq T n i.succ))
    (T : Finset ℕ) (hT : T ⊆ Icc 1 n) :
    weightExact P w T =
      c * (Matrix.of fun i j : Fin (#T + 1) => e (cutSeq T n i.castSucc) (cutSeq T n j.succ)).det := by
  sorry

/-- Stanley's descent set of a permutation of `Fin n` read as the word `w 0 ⋯ w (n-1)`: the
`j + 1` such that `w (j + 1) < w j`. -/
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

/-! ## Layer 2: involutions -/

/-- Stanley's sign-reversing involution (§2.1): `τ` is an involution of `X`, the positive part
is `X ∩ Xp`, a non-fixed point and its image have opposite signs, and fixed points are positive. -/
structure IsSignReversingInvolution {ι : Type*} (X Xp : Finset ι) (τ : ι → ι) : Prop where
  mapsTo : ∀ x ∈ X, τ x ∈ X
  involutive : ∀ x ∈ X, τ (τ x) = x
  sign_reversing : ∀ x ∈ X, τ x ≠ x → (x ∈ Xp ↔ τ x ∉ Xp)
  fixed_pos : ∀ x ∈ X, τ x = x → x ∈ Xp

/-- **(2.31)** (§2.1): `#Fix τ = #X⁺ - #X⁻`. -/
theorem IsSignReversingInvolution.card_fixed {ι : Type*} [DecidableEq ι] {X Xp : Finset ι}
    {τ : ι → ι} (h : IsSignReversingInvolution X Xp τ) :
    (#(X.filter fun x => τ x = x) : ℤ) = #(X ∩ Xp) - #(X \ Xp) := by
  sorry

/-- Weighted cancellation (§2.1). -/
theorem sum_eq_sum_fixed_of_involution {ι G : Type*} [DecidableEq ι] [AddCommGroup G]
    (X : Finset ι)
    (τ : ι → ι) (f : ι → G) (hmaps : ∀ x ∈ X, τ x ∈ X) (hinv : ∀ x ∈ X, τ (τ x) = x)
    (hf : ∀ x ∈ X, τ x ≠ x → f (τ x) = -f x) :
    ∑ x ∈ X, f x = ∑ x ∈ X.filter (fun x => τ x = x), f x := by
  sorry

/-- Toggle the least element of `Z` in `Y` (the identity when `Z = ∅`) (§2.1). -/
def toggleMin {S : Type*} [LinearOrder S] (Y Z : Finset S) : Finset S :=
  if h : Z.Nonempty then symmDiff Y {Z.min' h} else Y

/-- The involution `τ` of the combinatorial sieve (§2.1): on the pairs `(x, Y)` with
`Y ⊆ P x`, toggling the least property of `x` is a sign-reversing involution, positive part the
pairs with `#Y` even. -/
theorem isSignReversingInvolution_toggleMin {A S : Type*} [Fintype A] [DecidableEq A]
    [Fintype S] [LinearOrder S] (P : A → Finset S) :
    IsSignReversingInvolution ((univ : Finset (A × Finset S)).filter fun p => p.2 ⊆ P p.1)
      ((univ : Finset (A × Finset S)).filter fun p => Even #p.2)
      (fun p => (p.1, toggleMin p.2 (P p.1))) := by
  sorry

/-- **(2.30)** (§2.1), with weights in a commutative monoid. -/
theorem weightExact_empty_add_sum_odd {A S G : Type*} [Fintype A] [Fintype S] [DecidableEq S]
    [AddCommMonoid G] (P : A → Finset S) (w : A → G) :
    weightExact P w ∅ + ∑ Y ∈ univ.filter (fun Y : Finset S => Odd #Y), weightAtLeast P w Y =
      ∑ Y ∈ univ.filter (fun Y : Finset S => Even #Y), weightAtLeast P w Y := by
  sorry

section InvolutionPrinciple

variable {X X' : Type*}

/-- The involution-principle map (§2.2): `g x = f ((τ f⁻¹ τ' f)ⁿ x)` for the least `n` with this
point fixed by `τ'`. -/
def involutionPrincipleMap (τ : X → X) (τ' : X' → X') (f : X ≃ X') (x : X) : X' :=
  open Classical in
  if h : ∃ n, f ((τ ∘ f.symm ∘ τ' ∘ f)^[n] x) ∈ Function.fixedPoints τ' then
    f ((τ ∘ f.symm ∘ τ' ∘ f)^[Nat.find h] x)
  else f x

/-- **The involution principle** (§2.2). -/
theorem bijOn_involutionPrincipleMap [Fintype X] [Fintype X'] [DecidableEq X] [DecidableEq X']
    (Xp : Finset X) (Xp' : Finset X') (τ : X → X) (τ' : X' → X')
    (hτ : IsSignReversingInvolution univ Xp τ) (hτ' : IsSignReversingInvolution univ Xp' τ')
    (f : X ≃ X') (hf : ∀ x, f x ∈ Xp' ↔ x ∈ Xp) :
    Set.BijOn (involutionPrincipleMap τ τ' f) (Function.fixedPoints τ)
      (Function.fixedPoints τ') := by
  sorry

/-- One step `g⁻¹ ∘ f` of sieve equivalence, the identity where it is undefined (§2.2). -/
def sieveStep (Y : Set X) (Y' : Set X') (f : X ≃ X') (g : Y ≃ Y') (x : X) : X :=
  open Classical in
  if h : f x ∈ Y' then (g.symm ⟨f x, h⟩ : X) else x

/-- The sieve-equivalence map `h x = f ((g⁻¹ f)ⁿ x)`, `n` least with this point outside `Y'`
(§2.2). -/
def sieveEquivalenceMap (Y : Set X) (Y' : Set X') (f : X ≃ X') (g : Y ≃ Y') (x : X) : X' :=
  open Classical in
  if h : ∃ n, f ((sieveStep Y Y' f g)^[n] x) ∉ Y' then
    f ((sieveStep Y Y' f g)^[Nat.find h] x)
  else f x

/-- **Sieve equivalence** (§2.2). -/
theorem bijOn_sieveEquivalenceMap [Finite X] (Y : Set X) (Y' : Set X') (f : X ≃ X')
    (g : Y ≃ Y') : Set.BijOn (sieveEquivalenceMap Y Y' f g) Yᶜ Y'ᶜ := by
  sorry

/-- **(2.34)** (§2.2): for disjoint `Y`, `Y'` in one finite set and `f = id`, `h` is `g⁻¹` on
`Y'` and the identity elsewhere. -/
theorem sieveEquivalenceMap_of_disjoint [Finite X] (Y Y' : Set X) (hY : Disjoint Y Y')
    (g : Y ≃ Y') (x : X) (hx : x ∉ Y) :
    sieveEquivalenceMap Y Y' (Equiv.refl X) g x =
      open Classical in if h : x ∈ Y' then (g.symm ⟨x, h⟩ : X) else x := by
  sorry

end InvolutionPrinciple

/-! ## Layer 3: rook theory -/

section Rooks

variable {α β : Type*} [DecidableEq α] [DecidableEq β]

/-- A set of cells is nonattacking when no two of its cells share a row or a column (§3.1). -/
def IsNonattacking (C : Finset (α × β)) : Prop :=
  Set.InjOn Prod.fst (C : Set (α × β)) ∧ Set.InjOn Prod.snd (C : Set (α × β))

/-- The rook number `r_k(B)` (§3.1). -/
def rookNumber (B : Finset (α × β)) (k : ℕ) : ℕ :=
  open Classical in #((B.powersetCard k).filter IsNonattacking)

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

/-- The hit number `N_j(B)` (§3.2). -/
def hitNumber [Fintype α] (B : Finset (α × α)) (j : ℕ) : ℕ :=
  #(univ.filter fun w : Equiv.Perm α => #(B.filter fun c => w c.1 = c.2) = j)

/-- The hit polynomial `Σ_j N_j xʲ` (§3.2). -/
def hitPolynomial (R : Type*) [CommSemiring R] [Fintype α] (B : Finset (α × α)) : R[X] :=
  ∑ j ∈ range (Fintype.card α + 1), (hitNumber B j : R[X]) * X ^ j

/-- **Theorem 2.3.1, (2.22)** (§3.2). -/
theorem hitPolynomial_eq_sum_rookNumber (R : Type*) [CommRing R] [Fintype α]
    (B : Finset (α × α)) :
    hitPolynomial R B =
      ∑ k ∈ range (Fintype.card α + 1),
        ((rookNumber B k * (Fintype.card α - k).factorial : ℕ) : R[X]) * (X - 1) ^ k := by
  sorry

end Rooks

/-- The ménage board `{(i,i), (i,i+1 mod n)}` (§3.3). -/
def menageBoard (n : ℕ) : Finset (Fin n × Fin n) :=
  univ.image (fun i => (i, i)) ∪ univ.image (fun i => (i, finRotate n i))

/-- The `k`-subsets of `m` points on a circle with no two consecutive (§3.3). -/
def circularNonconsecutive (m k : ℕ) : Finset (Finset (Fin m)) :=
  ((univ : Finset (Fin m)).powersetCard k).filter fun T => ∀ i ∈ T, finRotate m i ∉ T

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

/-- **Theorem 2.4.1** (§3.4) for the board `μ.cells` of a Young diagram and any `m` at least its
number of rows. -/
theorem sum_rookNumber_mul_descPochhammer (μ : YoungDiagram) (m : ℕ) (hm : μ.colLen 0 ≤ m) :
    ∑ k ∈ range (m + 1), (rookNumber μ.cells k : ℤ[X]) * descPochhammer ℤ (m - k) =
      ∏ j ∈ range m, (X + C ((μ.rowLen j + j + 1 : ℤ) - m)) := by
  sorry

/-- **Corollary 2.4.2** (§3.4): the staircase with rows of lengths `m - 1, …, 1, 0`. -/
theorem rookNumber_staircase (m k : ℕ) (hk : k ≤ m) :
    rookNumber ((range m ×ˢ range m).filter fun c : ℕ × ℕ => c.1 + c.2 + 2 ≤ m) k =
      Nat.stirlingSecond m (m - k) := by
  sorry

/-- **Corollary 2.4.3** (§3.4). -/
theorem rookNumber_eq_iff (μ ν : YoungDiagram) (m : ℕ) (hμ : μ.colLen 0 ≤ m)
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

/-! ## Layer 4: unimodal sequences and V-partitions -/

/-- A list is unimodal when it weakly increases up to some position and weakly decreases after
it; the empty list is unimodal (§4.1). -/
def List.IsUnimodal {α : Type*} [Preorder α] (l : List α) : Prop :=
  ∃ j, (l.take j).SortedLE ∧ (l.drop j).SortedGE

/-- A sequence `ℕ → α` is unimodal when it is monotone up to some index and antitone from it
(§4.1). -/
def IsUnimodal {α : Type*} [Preorder α] (f : ℕ → α) : Prop :=
  ∃ j, MonotoneOn f (Set.Iic j) ∧ AntitoneOn f (Set.Ici j)

/-- The valley criterion (§4.1). -/
theorem List.isUnimodal_iff {α : Type*} [LinearOrder α] (l : List α) :
    List.IsUnimodal l ↔ ∀ i j k (hij : i < j) (hjk : j < k) (hk : k < l.length),
      ¬ (l[j] < l[i] ∧ l[j] < l[k]) := by
  sorry

/-- Padding by zeros (§4.1). -/
theorem List.isUnimodal_iff_getD (l : List ℕ) :
    List.IsUnimodal l ↔ SieveMethodsAndRookTheory.IsUnimodal fun i => l.getD i 0 := by
  sorry

/-- Positive log-concave lists are unimodal (§4.1). -/
theorem List.isUnimodal_of_logConcave {α : Type*} [CommSemiring α] [LinearOrder α]
    [IsStrictOrderedRing α] (l : List α) (hpos : ∀ x ∈ l, 0 < x)
    (hlc : ∀ i (h : i + 2 < l.length), l[i] * l[i + 2] ≤ l[i + 1] ^ 2) :
    List.IsUnimodal l := by
  sorry

/-- The unimodal sequences of weight `n`: nonempty compositions with unimodal parts (§4.2). -/
def unimodalCompositions (n : ℕ) : Finset (Composition n) :=
  open Classical in univ.filter fun c => c.blocks ≠ [] ∧ List.IsUnimodal c.blocks

/-- Double partitions of `n`: pairs of Young diagrams of total size `n` (§4.2). -/
def doublePartitions (n : ℕ) : Set (YoungDiagram × YoungDiagram) :=
  {p | p.1.card + p.2.card = n}

/-- V-partitions of `n`: a root `c` with two Young diagrams whose rows are at most `c`, of total
size `n` (§4.2). -/
def vPartitions (n : ℕ) : Set (ℕ × YoungDiagram × YoungDiagram) :=
  {v | v.2.1.rowLen 0 ≤ v.1 ∧ v.2.2.rowLen 0 ≤ v.1 ∧ v.1 + v.2.1.card + v.2.2.card = n}

/-- The series `Σ_{i ≥ 0} (-1)^i q^{i(i+1)/2}` (§4.2). -/
def triangularSignSeries (R : Type*) [CommRing R] : PowerSeries R :=
  PowerSeries.mk fun m => ∑ i ∈ range (m + 1), if i * (i + 1) / 2 = m then (-1 : R) ^ i else 0

/-- **(2.29)** (§4.2). The partition series `Σ p(n) qⁿ` is Mathlib's
`Nat.Partition.genFun (fun _ _ => 1)`. -/
theorem powerSeries_doublePartitions (R : Type*) [CommSemiring R] :
    PowerSeries.mk (fun n => ((doublePartitions n).ncard : R)) =
      Nat.Partition.genFun (fun _ _ => (1 : R)) ^ 2 := by
  sorry

/-- **The sieve formula for `v(n)`** (§4.2). -/
theorem ncard_vPartitions_eq_sum (n : ℕ) :
    ((vPartitions n).ncard : ℤ) =
      ∑ i ∈ (range (n + 1)).filter (fun i => i * (i + 1) / 2 ≤ n),
        (-1) ^ i * ((doublePartitions (n - i * (i + 1) / 2)).ncard : ℤ) := by
  sorry

/-- **Proposition 2.5.1** (§4.2). -/
theorem powerSeries_vPartitions (R : Type*) [CommRing R] :
    PowerSeries.mk (fun n => ((vPartitions n).ncard : R)) =
      triangularSignSeries R * Nat.Partition.genFun (fun _ _ => (1 : R)) ^ 2 := by
  sorry

/-- **Proposition 2.5.2** (§4.3), coefficientwise. -/
theorem card_unimodal_add_ncard_vPartitions (n : ℕ) :
    #(unimodalCompositions n) + (vPartitions n).ncard = (doublePartitions n).ncard := by
  sorry

/-- **Corollary 2.5.3** (§4.3). -/
theorem powerSeries_unimodal (R : Type*) [CommRing R] :
    PowerSeries.mk (fun n => (#(unimodalCompositions n) : R)) =
      (1 - triangularSignSeries R) * Nat.Partition.genFun (fun _ _ => (1 : R)) ^ 2 := by
  sorry

/-! ## Layer 5: weighted lattice paths and determinants -/

/-- A point `(x, y)` of the quarter plane `ℕ × ℕ`, as a vertex of the grid quiver with right
steps `(i, j) ⟶ (i + 1, j)` and down steps `(i, j + 1) ⟶ (i, j)` (§5.1). A structure rather than
`ℕ × ℕ`, so that no order-theoretic quiver structure on `ℕ × ℕ` interferes. -/
@[ext] structure RightDownGrid where
  /-- The horizontal coordinate. -/
  x : ℕ
  /-- The vertical coordinate. -/
  y : ℕ
  deriving DecidableEq

/-- The steps of the grid (§5.1). -/
inductive RightDownGrid.Step : RightDownGrid → RightDownGrid → Type
  | right (i j : ℕ) : Step ⟨i, j⟩ ⟨i + 1, j⟩
  | down (i j : ℕ) : Step ⟨i, j + 1⟩ ⟨i, j⟩

instance : Quiver RightDownGrid := ⟨RightDownGrid.Step⟩

/-- Stanley's weights: `x_j` on a right step at height `j`, `1` on a down step (§5.1). -/
def gridWeight (R : Type*) [CommSemiring R] :
    ∀ {u v : RightDownGrid}, (u ⟶ v) → MvPolynomial ℕ R
  | _, _, .right _ j => MvPolynomial.X j
  | _, _, .down _ _ => 1

/-- Finitely many paths join two points of the grid (§5.1). -/
theorem finite_path (u v : RightDownGrid) : Finite (Quiver.Path u v) := by
  sorry

/-- Stanley's `h(m; γ, δ) = h_m(x_δ, …, x_γ)`, and `0` when `m < 0` or `γ < δ` (§5.1). -/
def stanleyH (R : Type*) [CommSemiring R] (m : ℤ) (γ δ : ℕ) : MvPolynomial ℕ R :=
  if 0 ≤ m ∧ δ ≤ γ then
    MvPolynomial.rename Subtype.val (MvPolynomial.hsymm (Icc δ γ) R m.toNat)
  else 0

/-- **The path generating function** (§5.1): the paths from `(b, c)` to `(a, d)` have total
weight `h(a - b; c, d)`. -/
theorem finsum_path_weight (R : Type*) [CommSemiring R] (a b c d : ℕ) :
    ∑ᶠ p : Quiver.Path (⟨b, c⟩ : RightDownGrid) ⟨a, d⟩, p.weight (gridWeight R) =
      stanleyH R ((a : ℤ) - b) c d := by
  sorry

/-- **The crossing lemma** (§5.2): a path that starts weakly left of and below another, ends
weakly right of and above it, and shares a level `x - y` with it, meets it. -/
theorem exists_mem_vertices_of_cross {u v u' v' : RightDownGrid} (P : Quiver.Path u v)
    (Q : Quiver.Path u' v') (hs : u.x ≤ u'.x ∧ u.y ≤ u'.y) (ht : v'.x ≤ v.x ∧ v'.y ≤ v.y)
    (h₁ : (u'.x : ℤ) - u'.y ≤ (v.x : ℤ) - v.y) (h₂ : (u.x : ℤ) - u.y ≤ (v'.x : ℤ) - v'.y) :
    ∃ z, z ∈ P.vertices ∧ z ∈ Q.vertices := by
  sorry

/-- **Theorem 2.7.1** (§5.3), under Stanley's hypothesis. -/
theorem disjointWeight_eq_det (R : Type*) [CommRing R] {n : ℕ} (α β γ δ : Fin n → ℕ)
    (h : ∀ σ : Equiv.Perm (Fin n), σ ≠ 1 →
      ∀ P : ∀ i, Quiver.Path (⟨β (σ i), γ (σ i)⟩ : RightDownGrid) ⟨α i, δ i⟩,
        ¬ TauCeti.Quiver.IsVertexDisjoint P) :
    TauCeti.Quiver.disjointWeight (gridWeight R)
        (fun i => (⟨β i, γ i⟩ : RightDownGrid)) (fun i => (⟨α i, δ i⟩ : RightDownGrid)) =
      (Matrix.of fun i j => stanleyH R ((α j : ℤ) - β i) (γ i) (δ j)).det := by
  sorry

/-- **The monotone criterion** (§5.3): weakly increasing `α, β, γ, δ` satisfy the hypothesis of
Theorem 2.7.1. -/
theorem not_isVertexDisjoint_of_monotone {n : ℕ} (α β γ δ : Fin n → ℕ) (hα : Monotone α)
    (hβ : Monotone β) (hγ : Monotone γ) (hδ : Monotone δ) (σ : Equiv.Perm (Fin n)) (hσ : σ ≠ 1)
    (P : ∀ i, Quiver.Path (⟨β (σ i), γ (σ i)⟩ : RightDownGrid) ⟨α i, δ i⟩) :
    ¬ TauCeti.Quiver.IsVertexDisjoint P := by
  sorry

/-- The number of right/down lattice paths from `u` to `v` (§5.3). -/
def gridPathCount (u v : ℕ × ℕ) : ℤ :=
  if u.1 ≤ v.1 ∧ v.2 ≤ u.2 then ((v.1 - u.1 + (u.2 - v.2)).choose (v.1 - u.1) : ℤ) else 0

/-- **Example 2.7.2** (§5.3): paths from `(0, r)` to `(s, 0)` avoiding a finite set `S`. -/
theorem card_path_avoiding_eq_det (r s : ℕ) (S : Finset (ℕ × ℕ)) :
    (Nat.card {p : Quiver.Path (⟨0, r⟩ : RightDownGrid) ⟨s, 0⟩ //
        ∀ z ∈ p.vertices, (z.x, z.y) ∉ S} : ℤ) =
      (Matrix.of fun i j : Option S =>
        gridPathCount (i.elim (0, r) Subtype.val) (j.elim (s, 0) Subtype.val)).det := by
  sorry

end TauCetiRoadmap.SieveMethodsAndRookTheory
