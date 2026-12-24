import Mathlib
import TauCeti.Combinatorics.Enumerative.IncidenceAlgebra
import TauCeti.AlgebraicTopology.SimplicialComplex.OrderComplex
import TauCeti.Algebra.Ring.QPochhammer.Basic
import TauCeti.RingTheory.Polynomial.GaussianBinomial.Basic
import TauCeti.Data.Finset.Inversions

/-!
# Incidence algebras and binomial posets: target signatures

These signatures are suggested forms, not an exhaustive checklist. `README.md` is the definitive
specification; discharging these statements finishes neither a layer nor the roadmap.

Stated here, against the pinned Mathlib and Tau Ceti, each with `sorry`: restriction of incidence
functions to order-convex subsets and transport along order isomorphisms (§1.1); units of the
incidence algebra (§1.2); powers of `ζ - 1`, the total number of chains and chains with prescribed
steps (§1.3); the Möbius functions of linear orders and of finite subsets (§1.4); the reduced
Euler characteristic of Tau Ceti's order complex and Philip Hall's theorem in simplicial form
(§2.1); Stanley's zeta polynomial of a finite poset and its values (§2.2); the Möbius algebra,
the crosscut theorem in its three forms and the vanishing theorem (§§3.1–3.2); the falling
factorial identity for set partitions (§3.3); characteristic polynomials (§3.4); binomial posets,
the count of elements of a given rank, the reduced incidence algebra and its isomorphism with
power series (§§4.1–4.3); chain enumeration in binomial posets (§4.4); Proposition 3.19.4 with
`q` an indeterminate, in cleared form (§4.5).

Every definition below has a complete body; no definition contains `sorry`. Where a construction
would carry a proof obligation that is itself a target (the subalgebra of reduced functions, the
isomorphism of the Möbius algebra with a product of copies of the ring), its existence is stated
as a theorem.

Suppliers. This file imports Mathlib and Tau Ceti modules only, so the chain count `numChains` and
the pair zeta polynomial `zetaPoly` of EulerianPosetsAndCdIndex §1.1 are written out below under the
names they have there; they are not targets of this roadmap. The order
complex is Tau Ceti's `TauCeti.AbstractSimplicialComplex.orderComplex`; Gaussian binomial
coefficients and `q`-factorials are Tau Ceti's; inversions are Tau Ceti's `Finset.inversions`.

Not stated here: the lattice of set partitions on `Finpartition` and its grading
(GradedPosetsAndGeometricLattices §1.2) are not at the pins, so §§3.3–3.4 are stated on Mathlib's
`Setoid` lattice, with the grading of a partition lattice taken as an instance argument; the
binomial posets `𝔹(q)`, Segre and Veronese posets of §4.2 need gradings that are targets of §4.2
and are not stated; the rank-selected Möbius function of §4.5 is stated only through its
consequence, Proposition 3.19.4.
-/

noncomputable section

open Finset Polynomial IncidenceAlgebra
open scoped Classical

namespace TauCetiRoadmap.IncidenceAlgebrasAndBinomialPosets

/-! ## Objects of EulerianPosetsAndCdIndex §1.1 (not targets here) -/

section Suppliers

variable (P : Type*) [PartialOrder P] [Fintype P] [LocallyFiniteOrder P]

/-- EulerianPosetsAndCdIndex §1.1: the number `c_k(a, b)` of chains of length `k` from `a` to `b`,
counted as sets. -/
def numChains (k : ℕ) (a b : P) : ℕ :=
  Nat.card {C : Finset P //
    IsChain (· ≤ ·) (C : Set P) ∧ a ∈ C ∧ b ∈ C ∧ C ⊆ Finset.Icc a b ∧ C.card = k + 1}

/-- EulerianPosetsAndCdIndex §1.1: the zeta polynomial of the pair `a, b`. -/
def zetaPoly (a b : P) : ℚ[X] :=
  ∑ k ∈ range (Fintype.card P), (numChains P k a b : ℚ[X]) * Ring.choose (X : ℚ[X]) k

end Suppliers

/-! ## Layer 1: the incidence algebra -/

section Restriction

variable {R P Q : Type*} [PartialOrder P] [LocallyFiniteOrder P]
  [PartialOrder Q] [LocallyFiniteOrder Q]

/-- §1.1 Restriction of an incidence function to a subset `S` of `P` (with the induced order and
`LocallyFiniteOrder` structure); for order-convex `S` it is multiplicative. -/
def restrict [Zero R] (S : Set P) (f : IncidenceAlgebra R P) : IncidenceAlgebra R S :=
  ⟨fun x y => f x y, fun x y h => apply_eq_zero_of_not_le (by exact_mod_cast h) f⟩

/-- §1.1 Restriction to an order-convex subset is a ring homomorphism. -/
theorem restrict_mul [Semiring R] {S : Set P} (hS : S.OrdConnected)
    (f g : IncidenceAlgebra R P) : restrict S (f * g) = restrict S f * restrict S g := by
  sorry

/-- §1.1 Part of the interface of `restrict`: it sends `1` to `1`, by unfolding. -/
theorem restrict_one [Semiring R] (S : Set P) :
    restrict S (1 : IncidenceAlgebra R P) = 1 := by
  sorry

/-- §1.1 Part of the interface of `restrict`: it sends `ζ` to `ζ`, by unfolding. -/
theorem restrict_zeta [Semiring R] (S : Set P) :
    restrict S (zeta R : IncidenceAlgebra R P) = zeta R := by
  sorry

/-- §1.1 Restriction to an order-convex subset sends `μ` to `μ` (Rota 1964, §3, Prop. 4). -/
theorem restrict_mu [Ring R] {S : Set P} (hS : S.OrdConnected) :
    restrict S (mu R : IncidenceAlgebra R P) = mu R := by
  sorry

/-- §1.1 Transport of incidence functions along an order isomorphism. -/
def transport [Zero R] (e : P ≃o Q) (f : IncidenceAlgebra R P) : IncidenceAlgebra R Q :=
  ⟨fun x y => f (e.symm x) (e.symm y), fun x y h =>
    apply_eq_zero_of_not_le (by simpa using h) f⟩

/-- §1.1 Transport is multiplicative. -/
theorem transport_mul [Semiring R] (e : P ≃o Q) (f g : IncidenceAlgebra R P) :
    transport e (f * g) = transport e f * transport e g := by
  sorry

/-- §1.1 Part of the interface of `transport`: it sends `ζ` to `ζ`, by unfolding. -/
theorem transport_zeta [Semiring R] (e : P ≃o Q) :
    transport e (zeta R : IncidenceAlgebra R P) = zeta R := by
  sorry

/-- §1.1 Locality of inverses: the value of a two-sided inverse at `(s, u)` depends only on the
values on pairs inside `[s, u]`. -/
theorem inv_apply_eq_of_eqOn_Icc [Ring R] {f g f' g' : IncidenceAlgebra R P}
    (hf : f * f' = 1) (hf' : f' * f = 1) (hg : g * g' = 1) (hg' : g' * g = 1) {s u : P}
    (h : ∀ x y, s ≤ x → x ≤ y → y ≤ u → f x y = g x y) : f' s u = g' s u := by
  sorry

/-- §1.1 Transport of two-sided inverses along an isomorphism of intervals. -/
theorem inv_apply_eq_of_orderIso_Icc [Ring R] {f f' : IncidenceAlgebra R P}
    {g g' : IncidenceAlgebra R Q} (hf : f * f' = 1) (hf' : f' * f = 1) (hg : g * g' = 1)
    (hg' : g' * g = 1) {s u : P} {s' u' : Q}
    (e : Set.Icc s u ≃o Set.Icc s' u') (h : ∀ x y : Set.Icc s u, f x y = g (e x) (e y))
    (hs : s ≤ u) : f' s u = g' s' u' := by
  sorry

end Restriction

section Units

variable {R P : Type*} [PartialOrder P] [LocallyFiniteOrder P]

/-- §1.2 Over a ring, the units are the functions with unit diagonal values. -/
theorem isUnit_iff_forall_isUnit_apply_self [Ring R] (f : IncidenceAlgebra R P) :
    IsUnit f ↔ ∀ t, IsUnit (f t t) := by
  sorry

/-- §1.2 EC1 Prop. 3.6.2 over a division ring. -/
theorem tfae_isUnit [DivisionRing R] (f : IncidenceAlgebra R P) :
    [∃ g, g * f = 1, ∃ g, f * g = 1, IsUnit f, ∀ t, f t t ≠ 0].TFAE := by
  sorry

/-- §1.2 The recursion (3.13) for a right inverse. -/
theorem mul_eq_one_iff [Ring R] (f g : IncidenceAlgebra R P) :
    f * g = 1 ↔ (∀ s, f s s * g s s = 1) ∧
      ∀ s u, s < u → f s s * g s u = -∑ t ∈ Finset.Ioc s u, f s t * g t u := by
  sorry

end Units

section Chains

variable {R P : Type*} [PartialOrder P] [LocallyFiniteOrder P]

/-- The number of chains of length `k` from `s` to `t`, computed in the finite interval
`[s, t]` by EulerianPosetsAndCdIndex §1.1. -/
def chainsIcc (k : ℕ) (s t : P) : ℕ :=
  if h : s ≤ t then numChains (Set.Icc s t) k ⟨s, le_rfl, h⟩ ⟨t, h, le_rfl⟩ else 0

/-- §1.3 `(ζ - 1)^k(s, t) = c_k(s, t)`. -/
theorem zeta_sub_one_pow_apply [Ring R] (k : ℕ) (s t : P) :
    ((zeta R - 1) ^ k : IncidenceAlgebra R P) s t = chainsIcc k s t := by
  sorry

/-- §1.3 `(ζ - 1)^k(s, t) = 0` when `k` exceeds the length of `[s, t]`. -/
theorem zeta_sub_one_pow_apply_eq_zero [Ring R] {k : ℕ} {s t : P}
    (hk : Order.krullDim (Set.Icc s t) < k) :
    ((zeta R - 1) ^ k : IncidenceAlgebra R P) s t = 0 := by
  sorry

/-- §1.3 `2 - ζ` is invertible and its inverse counts all chains from `s` to `t`. -/
theorem two_sub_zeta_mul_eq_one [Ring R] :
    ∃ g : IncidenceAlgebra R P, (2 - zeta R) * g = 1 ∧ g * (2 - zeta R) = 1 ∧
      ∀ s t, s ≤ t → g s t = ∑ k ∈ range (#(Finset.Icc s t)), (chainsIcc k s t : R) := by
  sorry

/-- §1.3 The indicator of a relation contained in `<`. -/
def indicator [Zero R] [One R] (r : P → P → Prop) (hr : ∀ x y, r x y → x < y) :
    IncidenceAlgebra R P :=
  ⟨fun x y => if r x y then 1 else 0, fun x y h => by
    simp only [ite_eq_right_iff]; exact fun hxy => absurd (hr x y hxy).le h⟩

/-- §1.3 `κ_r^k(s, t)` counts the `r`-paths of `k` steps from `s` to `t`. -/
theorem indicator_pow_apply [Semiring R] (r : P → P → Prop) (hr : ∀ x y, r x y → x < y)
    (k : ℕ) (s t : P) :
    ((indicator r hr) ^ k : IncidenceAlgebra R P) s t =
      Nat.card {x : Fin (k + 1) → P //
        x 0 = s ∧ x (Fin.last k) = t ∧ ∀ i : Fin k, r (x i.castSucc) (x i.succ)} := by
  sorry

/-- §1.3 `1 - κ_r` is invertible and its inverse counts the `r`-paths of every length. -/
theorem one_sub_indicator_mul_eq_one [Ring R] (r : P → P → Prop) (hr : ∀ x y, r x y → x < y) :
    ∃ g : IncidenceAlgebra R P, (1 - indicator r hr) * g = 1 ∧ g * (1 - indicator r hr) = 1 ∧
      ∀ s t, g s t = ∑ k ∈ range (#(Finset.Icc s t)),
        (Nat.card {x : Fin (k + 1) → P //
          x 0 = s ∧ x (Fin.last k) = t ∧ ∀ i : Fin k, r (x i.castSucc) (x i.succ)} : R) := by
  sorry

end Chains

/-- §1.4 The Möbius function of a locally finite linear order. -/
theorem mu_linearOrder {P : Type*} [LinearOrder P] [LocallyFiniteOrder P] (s t : P) :
    mu ℤ s t = if s = t then 1 else if s ⋖ t then -1 else 0 := by
  sorry

/-- §1.4 The finite subsets of any type (EC1 Example 3.8.3). -/
theorem mu_finset {α : Type*} (A B : Finset α) :
    mu ℤ A B = if A ⊆ B then (-1) ^ (B \ A).card else 0 := by
  sorry

/-- §1.4 (3.18): an interval isomorphic to a boolean algebra of rank `k` has `μ = (-1)^k`. -/
theorem mu_eq_neg_one_pow_of_orderIso {P : Type*} [PartialOrder P] [LocallyFiniteOrder P]
    {s t : P} {k : ℕ} (e : Set.Icc s t ≃o Finset (Fin k)) : mu ℤ s t = (-1) ^ k := by
  sorry

/-! ## Layer 2: order complexes and the zeta polynomial -/

section OrderComplex

open TauCeti.AbstractSimplicialComplex

/-- §2.1 The reduced Euler characteristic, the empty face counted with sign `-1`. For a
complex with infinitely many faces the `finsum` is `0`; statements assume finitely many faces. -/
def reducedEulerChar {ι : Type*} (K : AbstractSimplicialComplex ι) : ℤ :=
  -1 + ∑ᶠ (F : Finset ι) (_ : F ∈ K.faces), (-1) ^ (F.card + 1)

/-- §2.1 Philip Hall's theorem, simplicial form: `μ_(P̂)(0̂, 1̂) = χ̃(Δ(P))`. -/
theorem mu_withBot_withTop_eq_reducedEulerChar (P : Type*) [PartialOrder P] [Fintype P]
    [LocallyFiniteOrder (WithBot (WithTop P))] :
    mu ℤ (⊥ : WithBot (WithTop P)) ⊤ = reducedEulerChar (orderComplex P) := by
  sorry

/-- §2.1 The interval form: `μ(s, t) = χ̃(Δ((s, t)))` for `s < t`. -/
theorem mu_eq_reducedEulerChar_Ioo {P : Type*} [PartialOrder P] [LocallyFiniteOrder P]
    {s t : P} (h : s < t) : mu ℤ s t = reducedEulerChar (orderComplex (Set.Ioo s t)) := by
  sorry

end OrderComplex

section ZetaPolynomial

variable (P : Type*) [PartialOrder P] [Fintype P]

/-- §2.2 The number of chains of `P` with `j` elements. -/
def chainCount (j : ℕ) : ℕ :=
  Nat.card {C : Finset P // IsChain (· ≤ ·) (C : Set P) ∧ C.card = j}

/-- §2.2 Stanley's zeta polynomial `Z(P, x) = Σ_k b_(k+2) ((x - 2) choose k)`, with
`b_(k+2)` the number of `(k + 1)`-element chains of `P`. -/
def stanleyZeta : ℚ[X] :=
  ∑ k ∈ range (Fintype.card P), (chainCount P (k + 1) : ℚ[X]) *
    (Ring.choose (X : ℚ[X]) k).comp (X - 2)

/-- §2.2 (3.51): for `n ≥ 2`, `Z(P, n)` counts the multichains `t₁ ≤ ⋯ ≤ t_(n-1)` of `P`. -/
theorem stanleyZeta_eval_nat (n : ℕ) (hn : 2 ≤ n) :
    (stanleyZeta P).eval (n : ℚ) = Nat.card {f : Fin (n - 1) → P // Monotone f} := by
  sorry

/-- §2.2 `Z(P, 2) = #P`; a sanity check of the definition, a special case of
`stanleyZeta_eval_nat`. -/
theorem stanleyZeta_eval_two : (stanleyZeta P).eval 2 = Fintype.card P := by
  sorry

/-- §2.2 `Z(P, 1) = 1 + μ_(P̂)(0̂, 1̂)`. -/
theorem stanleyZeta_eval_one [LocallyFiniteOrder (WithBot (WithTop P))] :
    (stanleyZeta P).eval 1 = 1 + (mu ℚ (⊥ : WithBot (WithTop P)) ⊤) := by
  sorry

/-- §2.2 `Z(P, x) = 0` exactly when `P` is empty. -/
theorem stanleyZeta_eq_zero_iff : stanleyZeta P = 0 ↔ IsEmpty P := by
  sorry

/-- §2.2 Prop. 3.12.1(a): for nonempty `P`, `Z(P, x)` has degree `ℓ(P)`, the length of the
longest chain. -/
theorem stanleyZeta_degree [Nonempty P] :
    (stanleyZeta P).degree.map (fun n : ℕ => (n : ℕ∞)) = Order.krullDim P := by
  sorry

/-- §2.2 Prop. 3.12.1(c): for bounded `P`, Stanley's zeta polynomial is the pair polynomial
`Z(⊥, ⊤; x)` of EulerianPosetsAndCdIndex §1.1. -/
theorem stanleyZeta_eq_zetaPoly [BoundedOrder P] [LocallyFiniteOrder P] :
    stanleyZeta P = zetaPoly P ⊥ ⊤ := by
  sorry

/-- §2.2 For bounded `P`, `Z(P, n) = ζ^n(⊥, ⊤)` for every integer `n`, `ζ` as a unit. -/
theorem stanleyZeta_eval_int [BoundedOrder P] [LocallyFiniteOrder P] (n : ℤ) :
    (stanleyZeta P).eval (n : ℚ) =
      ((⟨zeta ℚ, mu ℚ, zeta_mul_mu, mu_mul_zeta ℚ P⟩ : (IncidenceAlgebra ℚ P)ˣ) ^ n :
        (IncidenceAlgebra ℚ P)ˣ).1 ⊥ ⊤ := by
  sorry

/-- §2.2 Example 3.12.2: `Z(B_d, x) = x^d`. -/
theorem stanleyZeta_finset (d : ℕ) : stanleyZeta (Finset (Fin d)) = X ^ d := by
  sorry

end ZetaPolynomial

/-! ## Layer 3: the Möbius algebra, crosscuts and characteristic polynomials -/

/-- §3.1 The meet monoid of a meet-semilattice with a top element. -/
def MeetMonoid (L : Type*) : Type _ := L

instance (L : Type*) [SemilatticeInf L] [OrderTop L] : CommMonoid (MeetMonoid L) where
  mul a b := @Min.min L _ a b
  one := @Top.top L _
  mul_assoc a b c := @inf_assoc L _ a b c
  one_mul a := @top_inf_eq L _ _ a
  mul_one a := @inf_top_eq L _ _ a
  mul_comm a b := @inf_comm L _ a b

/-- §3.1 Def. 3.9.1: the Möbius algebra `A(L, K)`, the semigroup algebra of `(L, ⊓)`. -/
abbrev MoebiusAlgebra (K L : Type*) [CommRing K] [SemilatticeInf L] [OrderTop L] :=
  MonoidAlgebra K (MeetMonoid L)

section Moebius

variable (K : Type*) {L : Type*} [CommRing K] [SemilatticeInf L] [OrderTop L] [Fintype L]
  [LocallyFiniteOrder L]

/-- §3.1 `δ_t = Σ_(s ≤ t) μ(s, t) s`. -/
def moebiusDelta (t : L) : MoebiusAlgebra K L :=
  ∑ s : L with s ≤ t, MonoidAlgebra.single (show MeetMonoid L from s) (mu K s t)

/-- §3.1 (3.29): `s = Σ_(t ≤ s) δ_t`. -/
theorem single_eq_sum_moebiusDelta (s : L) :
    MonoidAlgebra.single (show MeetMonoid L from s) (1 : K) =
      ∑ t : L with t ≤ s, moebiusDelta K t := by
  sorry

/-- §3.1 Thm. 3.9.2: the Möbius algebra is a product of copies of `K`, `s` going to the
indicator of `{t | t ≤ s}` and `δ_t` to the indicator of `t`. -/
theorem exists_algEquiv_moebiusAlgebra :
    ∃ θ : MoebiusAlgebra K L ≃ₐ[K] (L → K),
      (∀ s, θ (MonoidAlgebra.single (show MeetMonoid L from s) 1) =
        fun t : L => if t ≤ (show L from s) then 1 else 0) ∧
      ∀ t, θ (moebiusDelta K t) = Pi.single t 1 := by
  sorry

end Moebius

section Crosscut

variable {L : Type*} [Lattice L] [BoundedOrder L] [Fintype L] [LocallyFiniteOrder L]

/-- §3.2 Cor. 3.9.4, the crosscut theorem (lower form). -/
theorem mu_bot_top_eq_sum_crosscut (X : Finset L) (hX : ⊤ ∉ X)
    (hcov : ∀ s : L, s ≠ ⊤ → ∃ t ∈ X, s ≤ t) :
    mu ℤ (⊥ : L) ⊤ = ∑ Y ∈ X.powerset with Y.inf id = ⊥, (-1) ^ Y.card := by
  sorry

/-- §3.2 The dual (upper) form. -/
theorem mu_bot_top_eq_sum_crosscut_dual (X : Finset L) (hX : ⊥ ∉ X)
    (hcov : ∀ s : L, s ≠ ⊥ → ∃ t ∈ X, t ≤ s) :
    mu ℤ (⊥ : L) ⊤ = ∑ Y ∈ X.powerset with Y.sup id = ⊤, (-1) ^ Y.card := by
  sorry

/-- §3.2 For `⊤ ∉ X`, the covering condition holds exactly when `X` contains every coatom. -/
theorem crosscut_iff_coatoms_subset (X : Finset L) (hX : ⊤ ∉ X) :
    (∀ s : L, s ≠ ⊤ → ∃ t ∈ X, s ≤ t) ↔ ∀ c, IsCoatom c → c ∈ X := by
  sorry

/-- §3.2 Cor. 3.9.5: if the coatoms do not meet in `⊥`, then `μ(⊥, ⊤) = 0`. -/
theorem mu_bot_top_eq_zero_of_inf_coatoms_ne_bot
    (h : ({c | IsCoatom c} : Finset L).inf id ≠ ⊥) : mu ℤ (⊥ : L) ⊤ = 0 := by
  sorry

end Crosscut

/-- §3.2 The interval form: in a locally finite lattice, `μ(s, t)` is the signed count of the sets
of coatoms of `[s, t]` whose meet with `t` is `s`. -/
theorem mu_eq_sum_coatoms_Icc {L : Type*} [Lattice L] [LocallyFiniteOrder L] {s t : L}
    (hst : s ≤ t) :
    mu ℤ s t = ∑ Y ∈ (Finset.Icc s t).powerset with
        (∀ c ∈ Y, s ≤ c ∧ c ⋖ t) ∧ Y.fold (· ⊓ ·) t id = s, (-1) ^ Y.card := by
  sorry

/-- §3.3 (3.38): `Σ_π μ(⊥, π) X^(#blocks π)` is the falling factorial. -/
theorem sum_mu_mul_X_pow_card {β : Type*} [Fintype β] [Fintype (Setoid β)]
    [LocallyFiniteOrder (Setoid β)] :
    ∑ π : Setoid β, C (mu ℤ ⊥ π) * X ^ Nat.card (Quotient π) =
      descPochhammer ℤ (Fintype.card β) := by
  sorry

/-- §3.4 (3.39): the characteristic polynomial of a finite bounded graded poset. -/
def charPoly (P : Type*) [PartialOrder P] [BoundedOrder P] [Fintype P]
    [LocallyFiniteOrder P] [GradeMinOrder ℕ P] : ℤ[X] :=
  ∑ t : P, C (mu ℤ ⊥ t) * X ^ (grade ℕ (⊤ : P) - grade ℕ t)

/-- §3.4 `χ(1) = 0` when `⊥ ≠ ⊤`. -/
theorem eval_one_charPoly (P : Type*) [PartialOrder P] [BoundedOrder P] [Fintype P]
    [LocallyFiniteOrder P] [GradeMinOrder ℕ P] (h : (⊥ : P) ≠ ⊤) :
    (charPoly P).eval 1 = 0 := by
  sorry

/-- §3.4 `χ` of the boolean algebra. -/
theorem charPoly_finset (n : ℕ) [LocallyFiniteOrder (Finset (Fin n))] :
    charPoly (Finset (Fin n)) = (X - 1) ^ n := by
  sorry

/-- §3.4 `χ` of the subspace lattice of `F^n` for a finite field with `q` elements. -/
theorem charPoly_submodule (F : Type*) [Field F] [Finite F] (n : ℕ)
    [Fintype (Submodule F (Fin n → F))]
    [LocallyFiniteOrder (Submodule F (Fin n → F))] [GradeMinOrder ℕ (Submodule F (Fin n → F))] :
    charPoly (Submodule F (Fin n → F)) = ∏ i ∈ range n, (X - C ((Nat.card F : ℤ) ^ i)) := by
  sorry

/-- §3.4 `X · χ(Π_n)` is the falling factorial, for any grading of the partition lattice. -/
theorem X_mul_charPoly_setoid (n : ℕ) (hn : 1 ≤ n) [Fintype (Setoid (Fin n))]
    [LocallyFiniteOrder (Setoid (Fin n))]
    [GradeMinOrder ℕ (Setoid (Fin n))] :
    X * charPoly (Setoid (Fin n)) = descPochhammer ℤ n := by
  sorry

/-! ## Layer 4: binomial posets -/

section Binomial

/-- §4.1 A binomial poset with factorial function `B`: a locally finite graded poset with a least
element, an infinite chain, and `B n` maximal chains in every `n`-interval. -/
structure IsBinomialPoset (P : Type*) [PartialOrder P] [OrderBot P] [LocallyFiniteOrder P]
    [GradeMinOrder ℕ P] (B : ℕ → ℕ) : Prop where
  infinite_chain : Nonempty (ℕ ↪o P)
  card_flag : ∀ s t : P, s ≤ t → Nat.card (Flag (Set.Icc s t)) = B (grade ℕ t - grade ℕ s)

variable {P : Type*} [PartialOrder P] [OrderBot P] [LocallyFiniteOrder P] [GradeMinOrder ℕ P]

/-- §4.1 `B(0) = B(1) = 1`; a sanity check of the definition. -/
theorem IsBinomialPoset.factorial_zero_one {B : ℕ → ℕ} (h : IsBinomialPoset P B) :
    B 0 = 1 ∧ B 1 = 1 := by
  sorry

/-- §4.1 (3.89): an `n`-interval has `B(n) / (B(i) B(n - i))` elements of rank `i` above `s`. -/
theorem IsBinomialPoset.card_grade_mul {B : ℕ → ℕ} (h : IsBinomialPoset P B) {s t : P}
    (hst : s ≤ t) {i : ℕ} (hi : i ≤ grade ℕ t - grade ℕ s) :
    #((Finset.Icc s t).filter fun u => grade ℕ u - grade ℕ s = i) *
        B i * B (grade ℕ t - grade ℕ s - i) = B (grade ℕ t - grade ℕ s) := by
  sorry

/-- §4.1 `B(n) = A(n) A(n - 1) ⋯ A(1)` with `A(i)` the number of atoms of an `i`-interval. -/
theorem IsBinomialPoset.factorial_eq_prod_atoms {B : ℕ → ℕ} (h : IsBinomialPoset P B) {s t : P}
    (hst : s ≤ t) :
    B (grade ℕ t - grade ℕ s) = ∏ i ∈ Finset.Icc 1 (grade ℕ t - grade ℕ s),
      B i / B (i - 1) := by
  sorry

/-- §4.3 A reduced incidence function: its value on `[s, t]` depends only on `ℓ(s, t)`. -/
def IsReducedFun {K : Type*} [Zero K] (f : IncidenceAlgebra K P) : Prop :=
  ∀ s t s' t', s ≤ t → s' ≤ t' → grade ℕ t - grade ℕ s = grade ℕ t' - grade ℕ s' →
    f s t = f s' t'

/-- §4.3 (3.90) and Thm. 3.18.4(a): over a commutative semiring the reduced functions form a
subalgebra containing `ζ`. -/
theorem IsBinomialPoset.exists_subalgebra {B : ℕ → ℕ} (h : IsBinomialPoset P B) (K : Type*)
    [CommSemiring K] :
    ∃ A : Subalgebra K (IncidenceAlgebra K P), (∀ f, f ∈ A ↔ IsReducedFun f) ∧ zeta K ∈ A := by
  sorry

/-- §4.3 (3.90) at a chosen reference interval `[⊥, t m]`, `grade (t m) = m`. -/
theorem IsBinomialPoset.mul_apply_eq_sum {B : ℕ → ℕ} (h : IsBinomialPoset P B) {K : Type*}
    [CommSemiring K] {t : ℕ → P} (ht : ∀ n, grade ℕ (t n) = n) {f g : IncidenceAlgebra K P}
    (hf : IsReducedFun f) (hg : IsReducedFun g) (n : ℕ) :
    (f * g) ⊥ (t n) = ∑ i ∈ range (n + 1),
      ((B n / (B i * B (n - i)) : ℕ) : K) * f ⊥ (t i) * g ⊥ (t (n - i)) := by
  sorry

/-- §4.3 The map `φ(f) = Σ_n f(n) xⁿ / B(n)`, `f(n)` read on `[⊥, t n]`. -/
def phi {K : Type*} [CommRing K] [Algebra ℚ K] (B : ℕ → ℕ) (t : ℕ → P)
    (f : IncidenceAlgebra K P) : PowerSeries K :=
  PowerSeries.mk fun n => algebraMap ℚ K (B n : ℚ)⁻¹ * f ⊥ (t n)

/-- §4.3 Thm. 3.18.4(b), first half: `φ` is multiplicative on reduced functions. -/
theorem IsBinomialPoset.phi_mul {B : ℕ → ℕ} (h : IsBinomialPoset P B) {K : Type*} [CommRing K]
    [Algebra ℚ K] {t : ℕ → P} (ht : ∀ n, grade ℕ (t n) = n) {f g : IncidenceAlgebra K P}
    (hf : IsReducedFun f) (hg : IsReducedFun g) : phi B t (f * g) = phi B t f * phi B t g := by
  sorry

/-- §4.3 Thm. 3.18.4(b), second half: `φ` is a bijection from the reduced functions onto `K⟦x⟧`. -/
theorem IsBinomialPoset.bijOn_phi {B : ℕ → ℕ} (h : IsBinomialPoset P B) {K : Type*} [CommRing K]
    [Algebra ℚ K] {t : ℕ → P} (ht : ∀ n, grade ℕ (t n) = n) :
    Set.BijOn (phi B t) {f : IncidenceAlgebra K P | IsReducedFun f} Set.univ := by
  sorry

/-- §4.3 Prop. 3.18.5: the inverse of an invertible reduced function is reduced. -/
theorem IsBinomialPoset.isReducedFun_of_mul_eq_one {B : ℕ → ℕ} (h : IsBinomialPoset P B)
    {K : Type*} [CommRing K] {f g : IncidenceAlgebra K P} (hf : IsReducedFun f) (hfg : f * g = 1)
    (hgf : g * f = 1) : IsReducedFun g := by
  sorry

/-- §4.3 The Möbius function of a binomial poset is reduced, by Prop. 3.18.5. -/
theorem IsBinomialPoset.isReducedFun_mu {B : ℕ → ℕ} (h : IsBinomialPoset P B) (K : Type*)
    [CommRing K] : IsReducedFun (mu K : IncidenceAlgebra K P) := by
  sorry

/-- §4.4 Example 3.18.10: `Σ_n c(n) xⁿ / B(n) = (2 - F)⁻¹`, in cleared form. -/
theorem IsBinomialPoset.phi_totalChains {B : ℕ → ℕ} (h : IsBinomialPoset P B) {t : ℕ → P}
    (ht : ∀ n, grade ℕ (t n) = n) :
    (2 - PowerSeries.mk fun n => ((B n : ℚ))⁻¹) *
        PowerSeries.mk (fun n => ((∑ k ∈ range (n + 1), chainsIcc k ⊥ (t n) : ℕ) : ℚ) /
          (B n : ℚ)) = 1 := by
  sorry

end Binomial

/-- §4.2(b) The boolean binomial poset `𝔹 = Finset α`, `α` infinite, with `B(n) = n!`. -/
theorem isBinomialPoset_finset (α : Type*) [Infinite α] :
    IsBinomialPoset (Finset α) Nat.factorial := by
  sorry

/-- §4.2(a) `ℕ` with `B(n) = 1`. -/
theorem isBinomialPoset_nat : IsBinomialPoset ℕ fun _ => 1 := by
  sorry

/-- §4.5 `f_(n,k)(q) = Σ q^inv(w)` over the permutations of `Fin n` whose (zero-indexed)
descents are the `j` with `k ∣ j + 1`. -/
def periodicDescentPoly (n k : ℕ) : ℤ[X] :=
  ∑ σ ∈ (univ : Finset (Equiv.Perm (Fin n))).filter
      (fun σ => ∀ j : Fin n, ∀ h : j.val + 1 < n,
        (σ ⟨j.val + 1, h⟩ < σ j ↔ k ∣ j.val + 1)),
    X ^ (univ.inversions ⇑σ).card

/-- §4.5 Proposition 3.19.4 with `q` an indeterminate, coefficient of `xⁿ` with the
`q`-factorials cleared. -/
theorem sum_gaussianBinomial_periodicDescentPoly {k n : ℕ} (hk : 1 ≤ k) (hn : 1 ≤ n) :
    ∑ j ∈ (range n).filter (fun j => k * j < n),
        (-1) ^ ((n - k * j - 1) / k) * TauCeti.gaussianBinomial (X : ℤ[X]) n (k * j) *
          periodicDescentPoly (n - k * j) k = 1 := by
  sorry

end TauCetiRoadmap.IncidenceAlgebrasAndBinomialPosets
