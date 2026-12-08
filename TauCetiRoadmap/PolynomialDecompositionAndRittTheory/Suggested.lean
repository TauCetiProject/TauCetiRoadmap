import Mathlib

/-!
# Polynomial decomposition and Ritt theory: suggested statements

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states, against the pinned Mathlib, the targets of the README that carry a Lean
name, each with every conclusion the README attaches to it, together with the definitions their
statements need.

The headline theorems are the correspondence `bijOn_adjoin_rightComponents` with
`indecomposable_iff_forall_le`, Engstrom's theorem `engstrom`, absolute indecomposability
`Indecomposable.map`, Ritt's first theorem `ritt_first`, Ritt's second theorem `ritt_second`, the
commutants `comp_X_pow_eq_iff` and `comp_chebyshev_T_eq_iff`, the chains `exists_chain_eq`, Ritt's
classification of commuting pairs `ritt_commuting_map`, the theorems of Schur and Burnside
`isMultiplyPretransitive_two_of_isCycle` and `exists_affine_of_not_isMultiplyPretransitive`,
Fried's theorem `fried`, and uniqueness and computation of normal decompositions
`IsNormalDecomposition.unique` and `kozenLandau_eq_some_iff`. All of them carry `sorry` except
`ritt_second`, the assembly of Ritt's second theorem, which is proved here from the three admitted
targets `IsRittSolution.comp_eq` (sufficiency), `IsRittSolution.of_comp_eq_of_isAlgClosed` (the
algebraically closed case) and `isRittSolution_of_map` (descent). The other statements with
`sorry` are the lemmas these theorems rest on: Lüroth's theorem for polynomials, the Dickson
identities, the normal forms and their descent, the monodromy lemmas and the lemmas of the
decomposition procedure.

Seven statements have short proofs from Mathlib and are proved here; they are API of the owned
definitions, not targets: `natDegree_compList`, `comp_right_cancel`, `compList_append`, the
existence of complete decompositions `exists_isCompleteDecomposition`, `sub_mul_dicksonCoeff`,
`dickson_one_one_comp_two_mul_X` and `separatedDifference_mul`.

The README states further consequences in prose, each one step from a Lean-named statement or a
supplier: indecomposability of polynomials of prime degree (1.1, from
`Polynomial.natDegree_comp`); the degree `[F(x) : F(f)] = deg f` (2.1, from
`RatFunc.finrank_eq_max_natDegree`); the field-degree form of Engstrom's theorem (3.1, with the
tower law); `D_n(x, 0) = x^n` and the commuting of Dickson polynomials with parameter `0`, `1`
(4.1, from `dickson_one_eq_sum` and the composition law consumed in 4.2); the converse of
Ritt's first theorem, that the moves preserve the composite (3.2, by definition); the
irreducibility of `f(Y) - t` (7.2, Gauss's lemma, linear in `t`); the reducibility of the
separated difference of a decomposable polynomial (7.1, from `separatedDifference_comp`); and the
failure answer of the decomposition procedure (8.2, from `kozenLandau_eq_some_iff`).

No declaration of this file uses a Tau Ceti module, so none is imported. The Tau Ceti lemmas that
the README names as suppliers of its routes are
`Polynomial.eq_of_comp_eq_comp_of_monic` and `Polynomial.eq_C_mul_add_C_of_comp_eq_comp`
(`TauCeti/Algebra/Polynomial/Decomposition.lean`), `Polynomial.dickson_one_eval₂_add`
(`TauCeti/Algebra/Polynomial/Dickson.lean`), `Polynomial.dickson_sq_mul_eval_mul`
(`TauCeti/RingTheory/Polynomial/Dickson.lean`),
`RatFunc.exists_algebraMap_eq_of_aeval_eq_algebraMap` and
`TauCeti.nonempty_algEquiv_iff_exists_comp_eq` (`TauCeti/FieldTheory/RatFunc/Substitution.lean`),
`TauCeti.isPreprimitive_iff_isAtom_adjoin_simple` (`TauCeti/FieldTheory/GaloisGroups/Blocks.lean`)
and `TauCeti.is_two_pretransitive_iff_irreducible_divByMonic`
(`TauCeti/FieldTheory/GaloisGroups/MultipleTransitivity.lean`). The Mathlib lemmas on whose exact
form a route of the README depends, and that no proof here uses, are listed at the end by
`#check`.

The roadmap has no local copies: the Dickson composition law it consumes from ArithmeticDynamics
§6.25 is stated there for Mathlib's `Polynomial.dickson`. The declarations live in the namespace
`TauCetiRoadmap.PolynomialDecompositionAndRittTheory`; in Tau Ceti they belong to the namespace
`TauCeti`.
-/

noncomputable section

namespace TauCetiRoadmap.PolynomialDecompositionAndRittTheory

open Polynomial MulAction
open scoped IntermediateField

/-! ## Layer 1: composition and complete decompositions -/

section Basic

variable {R : Type*} [CommRing R]

/-- A polynomial is **indecomposable** if it has degree at least `2` and in every decomposition
`f = g ∘ h` one of `g`, `h` has degree at most `1`. -/
def Indecomposable (f : R[X]) : Prop :=
  2 ≤ f.natDegree ∧ ∀ g h : R[X], f = g.comp h → g.natDegree ≤ 1 ∨ h.natDegree ≤ 1

/-- The composite `g₁ ∘ g₂ ∘ ⋯ ∘ gᵣ` of a list of polynomials; the empty composite is `X`. -/
def compList (l : List R[X]) : R[X] :=
  l.foldr Polynomial.comp X

/-- `l` is a **complete decomposition** of `f`: its entries are indecomposable and their composite
is `f`. -/
def IsCompleteDecomposition (f : R[X]) (l : List R[X]) : Prop :=
  (∀ g ∈ l, Indecomposable g) ∧ compList l = f

/-- The degree of a composite is the product of the degrees (proved API). -/
theorem natDegree_compList [IsDomain R] (l : List R[X]) :
    (compList l).natDegree = (l.map natDegree).prod := by
  induction l with
  | nil => simp [compList]
  | cons g l ih =>
    simp only [compList, List.foldr_cons, List.map_cons, List.prod_cons] at ih ⊢
    rw [natDegree_comp, ih]

/-- **Right cancellation**: composition on the right with a nonconstant polynomial is
injective (proved API). -/
theorem comp_right_cancel [IsDomain R] {p q h : R[X]} (hpq : p.comp h = q.comp h)
    (hh : 0 < h.natDegree) : p = q := by
  have key : (p - q).comp h = 0 := by rw [sub_comp, hpq, sub_self]
  rcases comp_eq_zero_iff.mp key with h0 | h0
  · exact sub_eq_zero.mp h0
  · rw [h0.2, natDegree_C] at hh
    exact absurd hh (lt_irrefl 0)

/-- The composite of a concatenation is the composite of the composites (proved API). -/
theorem compList_append (l₁ l₂ : List R[X]) :
    compList (l₁ ++ l₂) = (compList l₁).comp (compList l₂) := by
  induction l₁ with
  | nil => simp [compList]
  | cons g l ih =>
    simp only [compList, List.cons_append, List.foldr_cons] at ih ⊢
    rw [ih, comp_assoc]

/-- Every polynomial of degree at least `2` over a domain has a complete decomposition (proved
API, by strong induction on the degree). -/
theorem exists_isCompleteDecomposition [IsDomain R] {f : R[X]} (hf : 2 ≤ f.natDegree) :
    ∃ l, IsCompleteDecomposition f l := by
  induction hn : f.natDegree using Nat.strong_induction_on generalizing f with
  | _ n ih =>
    by_cases hi : Indecomposable f
    · exact ⟨[f], by simpa using hi, by simp [compList]⟩
    · simp only [Indecomposable, hf, true_and, not_forall, not_or, not_le] at hi
      obtain ⟨g, h, rfl, hg, hh⟩ := hi
      rw [natDegree_comp] at hn
      obtain ⟨lg, hlg, rfl⟩ := ih g.natDegree (by subst hn; nlinarith) hg rfl
      obtain ⟨lh, hlh, rfl⟩ := ih h.natDegree (by subst hn; nlinarith) hh rfl
      exact ⟨lg ++ lh, fun p hp ↦ (List.mem_append.mp hp).elim (hlg p) (hlh p),
        compList_append lg lh⟩

/-- The coefficient of `x^(de - 1)` in `A ∘ B`, for `deg B ≥ 2` and `d = deg A`, `e = deg B`;
for constant `A` both sides are `0`. -/
theorem nextCoeff_comp [IsDomain R] (A : R[X]) {B : R[X]} (hB : 2 ≤ B.natDegree) :
    (A.comp B).nextCoeff =
      A.leadingCoeff * A.natDegree * B.leadingCoeff ^ (A.natDegree - 1) * B.nextCoeff := by
  sorry

end Basic

section Linear

variable {F : Type*} [Field F]

/-- Indecomposability is invariant under composition with linear polynomials on either side
(Schinzel, §1.3, Corollary 2, p. 20). -/
theorem indecomposable_comp_iff {f l : F[X]} (hl : l.natDegree = 1) :
    (Indecomposable (f.comp l) ↔ Indecomposable f) ∧
      (Indecomposable (l.comp f) ↔ Indecomposable f) := by
  sorry

end Linear

/-! ## Layer 2: Lüroth's theorem for polynomials -/

section Luroth

variable {F : Type*} [Field F]

/-- **Polynomial generators** (Schinzel, §1.2, Theorem 4, p. 16): an intermediate field of
`F(x)/F` containing a nonconstant polynomial is generated by a polynomial. -/
theorem exists_polynomial_eq_adjoin {K : IntermediateField F (RatFunc F)}
    (hK : ∃ p : F[X], 0 < p.natDegree ∧ algebraMap F[X] (RatFunc F) p ∈ K) :
    ∃ u : F[X], 0 < u.natDegree ∧ K = F⟮algebraMap F[X] (RatFunc F) u⟯ := by
  sorry

/-- A polynomial in `F(f)` is a polynomial in `f` (Schinzel, §1.3, Lemma 1, p. 18, for
nonconstant `f`; for constant `f` both sides say that `p` is constant). -/
theorem mem_adjoin_polynomial_iff (f p : F[X]) :
    algebraMap F[X] (RatFunc F) p ∈ F⟮algebraMap F[X] (RatFunc F) f⟯ ↔
      ∃ g : F[X], p = g.comp f := by
  sorry

/-- The fields between `F(f)` and `F(x)` are the fields `F(h)` of right components `h` of `f`. -/
theorem adjoin_le_iff_exists_comp_eq {f : F[X]} (hf : 0 < f.natDegree)
    (K : IntermediateField F (RatFunc F)) :
    F⟮algebraMap F[X] (RatFunc F) f⟯ ≤ K ↔
      ∃ g h : F[X], f = g.comp h ∧ K = F⟮algebraMap F[X] (RatFunc F) h⟯ := by
  sorry

/-- Two polynomials generate the same field exactly when they differ by a linear polynomial. -/
theorem adjoin_polynomial_eq_iff (h h' : F[X]) :
    F⟮algebraMap F[X] (RatFunc F) h⟯ = F⟮algebraMap F[X] (RatFunc F) h'⟯ ↔
      ∃ l : F[X], l.natDegree = 1 ∧ h' = l.comp h := by
  sorry

/-- The **normalized right components** of `f`: monic `h` with `h(0) = 0` and `f = g ∘ h`. -/
def rightComponents (f : F[X]) : Set F[X] :=
  {h | h.Monic ∧ h.coeff 0 = 0 ∧ ∃ g : F[X], f = g.comp h}

/-- **The correspondence**: `h ↦ F(h)` is a bijection from the normalized right components of `f`
onto the intermediate fields of `F(x)/F(f)`. -/
theorem bijOn_adjoin_rightComponents {f : F[X]} (hf : 0 < f.natDegree) :
    Set.BijOn (fun h : F[X] ↦ F⟮algebraMap F[X] (RatFunc F) h⟯) (rightComponents f)
      (Set.Ici F⟮algebraMap F[X] (RatFunc F) f⟯) := by
  sorry

/-- `f` is indecomposable exactly when `F(x)/F(f)` has no intermediate field
(Schinzel, §1.3, Corollary 3, p. 20). -/
theorem indecomposable_iff_forall_le {f : F[X]} (hf : 2 ≤ f.natDegree) :
    Indecomposable f ↔
      ∀ K : IntermediateField F (RatFunc F), F⟮algebraMap F[X] (RatFunc F) f⟯ ≤ K →
        K = F⟮algebraMap F[X] (RatFunc F) f⟯ ∨ K = ⊤ := by
  sorry

end Luroth

/-! ## Layer 3: Engstrom's theorem and Ritt's first theorem -/

section RittFirst

variable {F : Type*} [Field F]

/-- **Engstrom's theorem** (Schinzel, §1.3, Theorem 5, p. 18). The hypothesis makes `G`, `H`
and the polynomial `P` nonconstant, since `deg P` is nonzero in `F`. -/
theorem engstrom {G H : F[X]}
    (hP : ∃ P : F[X], (P.natDegree : F) ≠ 0 ∧
      algebraMap F[X] (RatFunc F) P ∈
        F⟮algebraMap F[X] (RatFunc F) G⟯ ⊓ F⟮algebraMap F[X] (RatFunc F) H⟯) :
    ∃ A B : F[X],
      F⟮algebraMap F[X] (RatFunc F) G⟯ ⊓ F⟮algebraMap F[X] (RatFunc F) H⟯ =
          F⟮algebraMap F[X] (RatFunc F) A⟯ ∧
        F⟮algebraMap F[X] (RatFunc F) G, algebraMap F[X] (RatFunc F) H⟯ =
          F⟮algebraMap F[X] (RatFunc F) B⟯ ∧
        A.natDegree = Nat.lcm G.natDegree H.natDegree ∧
        B.natDegree = Nat.gcd G.natDegree H.natDegree := by
  sorry

/-- **Indecomposability is absolute** when `char F ∤ deg f` (Schinzel, §1.3, Theorem 6,
p. 20). -/
theorem Indecomposable.map {f : F[X]} (hf : Indecomposable f) (hdeg : (f.natDegree : F) ≠ 0)
    (K : Type*) [Field K] [Algebra F K] :
    Indecomposable (f.map (algebraMap F K)) := by
  sorry

/-- The two **Ritt moves** on decompositions: inserting a linear polynomial and its inverse
between adjacent factors, and replacing adjacent factors `a, b` of coprime degrees by `c, d` with
`a ∘ b = c ∘ d`, `deg a = deg d`, `deg b = deg c`. -/
inductive RittMove : List F[X] → List F[X] → Prop
  | linear (l₁ l₂ : List F[X]) (a b c d : F[X]) (hc : c.natDegree = 1) (hd : c.comp d = b) :
      RittMove (l₁ ++ a :: b :: l₂) (l₁ ++ a.comp c :: d :: l₂)
  | swap (l₁ l₂ : List F[X]) (a b c d : F[X]) (h : a.comp b = c.comp d)
      (had : a.natDegree = d.natDegree) (hbc : b.natDegree = c.natDegree)
      (hcop : Nat.Coprime a.natDegree b.natDegree) :
      RittMove (l₁ ++ a :: b :: l₂) (l₁ ++ c :: d :: l₂)

/-- **Ritt's first theorem** (Schinzel, §1.3, Theorem 7, p. 21). -/
theorem ritt_first {f : F[X]} (hf : (f.natDegree : F) ≠ 0) {gs hs : List F[X]}
    (hg : IsCompleteDecomposition f gs) (hh : IsCompleteDecomposition f hs) :
    gs.length = hs.length ∧ (gs.map natDegree).Perm (hs.map natDegree) ∧
      Relation.ReflTransGen RittMove gs hs := by
  sorry

end RittFirst

/-! ## Layer 4: Dickson polynomials -/

section Dickson

/-- The coefficient `n/(n - i) · C(n - i, i)` of `(-a)^i x^(n - 2i)` in `D_n(x, a)`, as a natural
number quotient (exact for `2i ≤ n`, by `sub_mul_dicksonCoeff`). -/
def dicksonCoeff (n i : ℕ) : ℕ :=
  n * (n - i).choose i / (n - i)

/-- The Dickson coefficients are integers (proved API). -/
theorem sub_mul_dicksonCoeff {n i : ℕ} (hi : 2 * i ≤ n) :
    (n - i) * dicksonCoeff n i = n * (n - i).choose i := by
  refine Nat.mul_div_cancel' ?_
  rcases i with _ | i
  · simp
  obtain ⟨m, rfl⟩ : ∃ m, n = m + (i + 1) + 1 := ⟨n - (i + 1) - 1, by omega⟩
  have h := Nat.add_one_mul_choose_eq m i
  rw [show m + (i + 1) + 1 - (i + 1) = m + 1 by omega]
  exact ⟨(m + 1).choose (i + 1) + m.choose i, by rw [mul_add, h]; ring⟩

variable {R : Type*} [CommRing R]

/-- **The explicit formula** for `D_n(x, a)` (Schinzel, §1.4, Corollary 1, p. 24;
Lidl–Niederreiter, (7.6), p. 355). -/
theorem dickson_one_eq_sum (a : R) {n : ℕ} (hn : n ≠ 0) :
    dickson 1 a n = ∑ i ∈ Finset.range (n / 2 + 1),
      C ((dicksonCoeff n i : R) * (-a) ^ i) * X ^ (n - 2 * i) := by
  sorry

/-- `D_n(2x, 1) = 2 T_n(x)` over every commutative ring (Lidl–Niederreiter, (7.7), p. 355);
proved API, from Mathlib's Chebyshev polynomials `C_n` with `D_n(x, 1) = C_n(x)`. -/
theorem dickson_one_one_comp_two_mul_X (n : ℕ) :
    (dickson 1 (1 : R) n).comp (2 * X) = 2 * Chebyshev.T R n := by
  rw [dickson_one_one_eq_chebyshev_C, Chebyshev.C_comp_two_mul_X]

variable {F : Type*} [Field F]

/-- **Rigidity of `D_n`** under linear changes (Schinzel, §1.4, Lemma 5, p. 28, in the form
with `c = a^n` in both cases). -/
theorem eq_of_dickson_one_one_comp_add_C_eq {n : ℕ} (hn : 1 < n) (hnF : (n : F) ≠ 0)
    {a b c d : F} (ha : a ≠ 0)
    (h : (dickson 1 (1 : F) n).comp (C a * X + C b) + C d = C c * dickson 1 (1 : F) n) :
    b = 0 ∧ c = a ^ n ∧ (n = 2 ∨ (d = 0 ∧ (a = 1 ∨ a = -1))) := by
  sorry

/-- **The polynomial Pell equation** (Schinzel, §1.4, Lemma 4, p. 27, over an algebraically
closed field; the sign `ε` lies in every field, so the statement holds over every field with
`2 ≠ 0`). -/
theorem exists_eq_dickson_of_sub_C_mul_sub_C_eq (h2 : (2 : F) ≠ 0)
    {Q S : F[X]} {q₁ q₂ ξ₁ ξ₂ : F} (hq : q₁ ≠ q₂) (hξ : ξ₁ ≠ ξ₂)
    (h : (Q - C q₁) * (Q - C q₂) = (X - C ξ₁) * (X - C ξ₂) * S ^ 2) :
    ∃ ε : F, (ε = 1 ∨ ε = -1) ∧
      Q = (C (ε * (q₁ - q₂) / 4) * X + C ((q₁ + q₂) / 2)).comp
        ((dickson 1 (1 : F) Q.natDegree).comp
          (C (4 / (ξ₁ - ξ₂)) * (X - C ((ξ₁ + ξ₂) / 2)))) := by
  sorry

/-- **Odd Dickson polynomials in characteristic `2`** (Schinzel, §1.4, Lemma 18, p. 44). -/
theorem exists_X_mul_sq_eq_dickson [IsAlgClosed F] [CharP F 2] {S : F[X]} {lam : F}
    (hsimple : ∃ t₀, S.IsRoot t₀ ∧ ¬ (derivative S).IsRoot t₀) (h0 : S.eval 0 ≠ 0)
    (hlam : ∀ t₀, S.IsRoot t₀ → t₀ ^ 3 * (derivative S).eval t₀ ^ 2 = lam) :
    ∃ γ : F, γ ≠ 0 ∧
      X * S ^ 2 = C lam * (dickson 1 (1 : F) (2 * S.natDegree + 1)).comp (C γ⁻¹ * X) := by
  sorry

end Dickson

/-! ## Layer 5: Ritt's second theorem -/

section RittSecond

variable {F : Type*} [Field F]

/-- The **normal forms of Ritt's second theorem** for `G ∘ A = H ∘ B` with
`deg G = deg B = m`, `deg A = deg H = n`: up to linear maps, either
`(G, A, H, B) = (x^r P(x)^n, x^n, x^n, x^r P(x^n))` with `r + n deg P = m`, or
`(D_m(x, a^n), D_n(x, a), D_n(x, a^m), D_m(x, a))`. -/
def IsRittSolution (m n : ℕ) (G A H B : F[X]) : Prop :=
  ∃ l₁ l₂ μ ν : F[X], l₁.natDegree = 1 ∧ l₂.natDegree = 1 ∧ μ.natDegree = 1 ∧
    ν.natDegree = 1 ∧ ∃ G₀ A₀ H₀ B₀ : F[X],
      G = l₁.comp (G₀.comp μ) ∧ μ.comp A = A₀.comp l₂ ∧ H = l₁.comp (H₀.comp ν) ∧
      ν.comp B = B₀.comp l₂ ∧
      ((∃ (P : F[X]) (r : ℕ), r + n * P.natDegree = m ∧ G₀ = X ^ r * P ^ n ∧ A₀ = X ^ n ∧
          H₀ = X ^ n ∧ B₀ = X ^ r * P.comp (X ^ n)) ∨
        ∃ a : F, G₀ = dickson 1 (a ^ n) m ∧ A₀ = dickson 1 a n ∧
          H₀ = dickson 1 (a ^ m) n ∧ B₀ = dickson 1 a m)

/-- The normal forms are solutions (Schinzel, §1.4, Lemma 1, pp. 24–25). -/
theorem IsRittSolution.comp_eq {m n : ℕ} {G A H B : F[X]} (h : IsRittSolution m n G A H B) :
    G.comp A = H.comp B := by
  sorry

/-- **Descent** (Schinzel, §1.4, Lemma 2, pp. 25–27, for the algebraic closure and coprime
`m`, `n`): a normal form of the images over an extension field gives a normal form over `F`.
Coprimality and the degrees of `G`, `A`, `H` are not assumed. -/
theorem isRittSolution_of_map {L : Type*} [Field L] (φ : F →+* L) {m n : ℕ} (hmn : n < m)
    (hn : 1 < n) {G A H B : F[X]} (hB : B.natDegree = m) (hG' : derivative G ≠ 0)
    (hH' : derivative H ≠ 0)
    (hL : IsRittSolution m n (G.map φ) (A.map φ) (H.map φ) (B.map φ)) :
    IsRittSolution m n G A H B := by
  sorry

/-- `G(y) - H(x)` is irreducible for coprime degrees (Schinzel, §1.4, Lemma 3, p. 27); the outer
variable is `y`. -/
theorem irreducible_map_C_sub_C {G H : F[X]} (hG : 0 < G.natDegree) (hH : 0 < H.natDegree)
    (hcop : Nat.Coprime G.natDegree H.natDegree) :
    Irreducible (G.map C - C H) := by
  sorry

/-- **Ritt's second theorem over an algebraically closed field**, in every characteristic
(Schinzel, §1.4, Lemma 20, pp. 45–49, and the proof of Theorem 8, pp. 49–50). -/
theorem IsRittSolution.of_comp_eq_of_isAlgClosed [IsAlgClosed F] {m n : ℕ} (hmn : n < m)
    (hn : 1 < n) (hcop : Nat.Coprime m n) {G A H B : F[X]} (hG : G.natDegree = m)
    (hB : B.natDegree = m) (hA : A.natDegree = n) (hH : H.natDegree = n)
    (hG' : derivative G ≠ 0) (hH' : derivative H ≠ 0) (h : G.comp A = H.comp B) :
    IsRittSolution m n G A H B := by
  sorry

/-- **Ritt's second theorem** (Schinzel, §1.4, Theorem 8, p. 24), proved here from its three
parts: sufficiency, the algebraically closed case over `AlgebraicClosure F`, and descent. -/
theorem ritt_second {m n : ℕ} (hmn : n < m) (hn : 1 < n) (hcop : Nat.Coprime m n)
    {G A H B : F[X]} (hG : G.natDegree = m) (hB : B.natDegree = m) (hA : A.natDegree = n)
    (hH : H.natDegree = n) (hG' : derivative G ≠ 0) (hH' : derivative H ≠ 0) :
    G.comp A = H.comp B ↔ IsRittSolution m n G A H B := by
  refine ⟨fun h ↦ ?_, IsRittSolution.comp_eq⟩
  have hφ := (algebraMap F (AlgebraicClosure F)).injective
  refine isRittSolution_of_map (algebraMap F (AlgebraicClosure F)) hmn hn hB hG' hH'
    (IsRittSolution.of_comp_eq_of_isAlgClosed hmn hn hcop ?_ ?_ ?_ ?_ ?_ ?_ ?_)
  · rw [natDegree_map, hG]
  · rw [natDegree_map, hB]
  · rw [natDegree_map, hA]
  · rw [natDegree_map, hH]
  · rw [derivative_map]
    exact (Polynomial.map_ne_zero_iff hφ).2 hG'
  · rw [derivative_map]
    exact (Polynomial.map_ne_zero_iff hφ).2 hH'
  · rw [← map_comp, ← map_comp, h]

/-- The hypothesis `G' H' ≠ 0` cannot be dropped: `x^p ∘ (x^(p-1) + x) = (x^(p-1) + x) ∘ x^p` in
characteristic `p ≥ 5` fits neither normal form. -/
theorem ritt_second_counterexample {p : ℕ} (h5 : 5 ≤ p) [CharP F p] :
    (X ^ p : F[X]).comp (X ^ (p - 1) + X) = (X ^ (p - 1) + X).comp (X ^ p) ∧
      derivative (X ^ p : F[X]) = 0 ∧
      ¬ IsRittSolution p (p - 1) (X ^ p : F[X]) (X ^ (p - 1) + X) (X ^ (p - 1) + X) (X ^ p) := by
  sorry

end RittSecond

/-! ## Layer 6: commuting polynomials -/

section Commuting

variable {K : Type*} [Field K]

/-- `(f, g)` is **conjugate** to `(f₀, g₀)`: some linear `l` has `l ∘ f = f₀ ∘ l` and
`l ∘ g = g₀ ∘ l`. -/
def IsConjugate (f g f₀ g₀ : K[X]) : Prop :=
  ∃ l : K[X], l.natDegree = 1 ∧ l.comp f = f₀.comp l ∧ l.comp g = g₀.comp l

/-- **Ritt's normal forms of commuting pairs**, with `m = deg f`, `n = deg g`: conjugate to
`(x^m, ε x^n)` with `ε^(m - 1) = 1`, to `(σ T_m, τ T_n)` with `σ, τ = ±1` and
`σ^(n - 1) = τ^(m - 1)`, or to `(ε₁ R^∘k, ε₂ R^∘l)` with `R = x P(x^q)`, `q ≥ 1` and
`ε₁^q = ε₂^q = 1`. -/
def RittCommutingNormalForm (f g : K[X]) : Prop :=
  (∃ ε : K, ε ^ (f.natDegree - 1) = 1 ∧
      IsConjugate f g (X ^ f.natDegree) (C ε * X ^ g.natDegree)) ∨
    (∃ σ τ : K, (σ = 1 ∨ σ = -1) ∧ (τ = 1 ∨ τ = -1) ∧
      σ ^ (g.natDegree - 1) = τ ^ (f.natDegree - 1) ∧
      IsConjugate f g (C σ * Chebyshev.T K f.natDegree) (C τ * Chebyshev.T K g.natDegree)) ∨
    ∃ (P : K[X]) (q k l : ℕ) (ε₁ ε₂ : K), 1 ≤ q ∧ ε₁ ^ q = 1 ∧ ε₂ ^ q = 1 ∧
      IsConjugate f g (C ε₁ * (fun h : K[X] ↦ h.comp (X * P.comp (X ^ q)))^[k] X)
        (C ε₂ * (fun h : K[X] ↦ h.comp (X * P.comp (X ^ q)))^[l] X)

/-- **The commutant of `x^n`** (Rivlin, Theorem 4.2, p. 194, over `ℝ`). -/
theorem comp_X_pow_eq_iff [CharZero K] {n k : ℕ} (hn : 2 ≤ n) (hk : 1 ≤ k) {g : K[X]}
    (hg : g.natDegree = k) :
    g.comp (X ^ n) = (X ^ n).comp g ↔ ∃ ε : K, ε ^ (n - 1) = 1 ∧ g = C ε * X ^ k := by
  sorry

/-- **The commutant of `T_n`** (Rivlin, Theorem 4.1, p. 193, over `ℝ`). -/
theorem comp_chebyshev_T_eq_iff [CharZero K] {n k : ℕ} (hn : 2 ≤ n) (hk : 1 ≤ k) {g : K[X]}
    (hg : g.natDegree = k) :
    g.comp (Chebyshev.T K n) = (Chebyshev.T K n).comp g ↔
      g = Chebyshev.T K k ∨ (Odd n ∧ g = -Chebyshev.T K k) := by
  sorry

/-- At most one polynomial of each degree commutes with a given quadratic (Rivlin, Theorem 4.3,
pp. 194–195, over `ℝ`). -/
theorem eq_of_comp_comm_of_natDegree_eq_two (h2 : (2 : K) ≠ 0) {s p q : K[X]}
    (hs : s.natDegree = 2) (hpq : p.natDegree = q.natDegree) (hp : 1 ≤ p.natDegree)
    (hps : p.comp s = s.comp p) (hqs : q.comp s = s.comp q) : p = q := by
  sorry

/-- **Chains** (Rivlin, Theorem 4.4, pp. 195–196, over `ℝ`). -/
theorem exists_chain_eq [CharZero K] {p : ℕ → K[X]} (hdeg : ∀ j, 1 ≤ j → (p j).natDegree = j)
    (hcomm : ∀ i j, 1 ≤ i → 1 ≤ j → (p i).comp (p j) = (p j).comp (p i)) :
    ∃ l : K[X], l.natDegree = 1 ∧ ((∀ j, 1 ≤ j → l.comp (p j) = (X ^ j).comp l) ∨
      ∀ j, 1 ≤ j → l.comp (p j) = (Chebyshev.T K j).comp l) := by
  sorry

/-- **Ritt's theorem on commuting polynomials** (Prasolov, Theorem 3.4.4, p. 103, over `ℂ`),
over every field of characteristic `0` after an embedding into an algebraically closed field. -/
theorem ritt_commuting_map [IsAlgClosed K] [CharZero K] {F : Type*} [Field F] (φ : F →+* K)
    {f g : F[X]} (hf : 2 ≤ f.natDegree) (hg : 2 ≤ g.natDegree) :
    f.comp g = g.comp f ↔ RittCommutingNormalForm (f.map φ) (g.map φ) := by
  sorry

end Commuting

/-! ## Layer 7: Fried's theorem -/

section SeparatedDifference

variable {R : Type*} [CommRing R]

/-- The **separated difference** `(f(x) - f(y)) / (x - y)`, with `x = X 0`, `y = X 1`. -/
def separatedDifference (f : R[X]) : MvPolynomial (Fin 2) R :=
  f.sum fun i a ↦ MvPolynomial.C a *
    ∑ j ∈ Finset.range i, MvPolynomial.X 0 ^ j * MvPolynomial.X 1 ^ (i - 1 - j)

/-- The defining identity of the separated difference (proved API). -/
theorem separatedDifference_mul (f : R[X]) :
    separatedDifference f * (MvPolynomial.X 0 - MvPolynomial.X 1) =
      f.eval₂ MvPolynomial.C (MvPolynomial.X 0) - f.eval₂ MvPolynomial.C (MvPolynomial.X 1) := by
  rw [separatedDifference, Polynomial.sum_def, eval₂_eq_sum, eval₂_eq_sum, Polynomial.sum_def,
    Polynomial.sum_def, Finset.sum_mul, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  rw [mul_assoc, (Commute.all (MvPolynomial.X 0) (MvPolynomial.X 1)).geom_sum₂_mul, mul_sub]

/-- The **chain rule** for separated differences. -/
theorem separatedDifference_comp (g h : R[X]) :
    separatedDifference (g.comp h) =
      MvPolynomial.aeval (fun i ↦ h.eval₂ MvPolynomial.C (MvPolynomial.X i))
        (separatedDifference g) * separatedDifference h := by
  sorry

/-- The quadratic `x² - (c + c⁻¹) x y + y² + (c - c⁻¹)² a`. -/
def dicksonQuadratic {K : Type*} [Field K] (a c : K) : MvPolynomial (Fin 2) K :=
  MvPolynomial.X 0 ^ 2 - MvPolynomial.C (c + c⁻¹) * MvPolynomial.X 0 * MvPolynomial.X 1 +
    MvPolynomial.X 1 ^ 2 + MvPolynomial.C ((c - c⁻¹) ^ 2 * a)

/-- **Factorization of `D_n(x, a) - D_n(y, a)`** for odd `n` (Schinzel, §1.5, Lemma 1, p. 52). -/
theorem separatedDifference_dickson_one {K : Type*} [Field K] {ζ : K} {m : ℕ}
    (hζ : IsPrimitiveRoot ζ (2 * m + 1)) (a : K) :
    separatedDifference (dickson 1 a (2 * m + 1)) =
      ∏ k ∈ Finset.Icc 1 m, dicksonQuadratic a (ζ ^ k) := by
  sorry

end SeparatedDifference

section Monodromy

variable {L : Type*} [Field L]

/-- The polynomial `f(Y) - t` over `L(t)`, whose Galois group is the **monodromy group** of `f`. -/
def monodromyPoly (f : L[X]) : (RatFunc L)[X] :=
  f.map (algebraMap L (RatFunc L)) - C RatFunc.X

/-- The monodromy group is primitive exactly when `f` is indecomposable (Schinzel, §1.5,
Lemma 4, p. 55). -/
theorem isPreprimitive_gal_monodromyPoly_iff {f : L[X]} (hf : 2 ≤ f.natDegree)
    (hsep : derivative f ≠ 0) :
    IsPreprimitive (monodromyPoly f).Gal
        ((monodromyPoly f).rootSet (monodromyPoly f).SplittingField) ↔
      Indecomposable f := by
  sorry

/-- The monodromy group is doubly transitive exactly when the separated difference is
irreducible (Schinzel, §1.5, Lemma 5, p. 55). -/
theorem isMultiplyPretransitive_gal_monodromyPoly_iff {f : L[X]} (hf : 2 ≤ f.natDegree)
    (hsep : derivative f ≠ 0) :
    IsMultiplyPretransitive (monodromyPoly f).Gal
        ((monodromyPoly f).rootSet (monodromyPoly f).SplittingField) 2 ↔
      Irreducible (separatedDifference f) := by
  sorry

open Classical in
/-- The monodromy group contains an `n`-cycle when `char L ∤ n` (Schinzel, §1.5, Lemma 6,
p. 55). -/
theorem exists_isCycle_gal_monodromyPoly {f : L[X]} (hf : 2 ≤ f.natDegree)
    (hn : (f.natDegree : L) ≠ 0) :
    ∃ σ : (monodromyPoly f).Gal,
      (MulAction.toPermHom (monodromyPoly f).Gal
        ((monodromyPoly f).rootSet (monodromyPoly f).SplittingField) σ).IsCycle ∧
        (MulAction.toPermHom (monodromyPoly f).Gal
          ((monodromyPoly f).rootSet (monodromyPoly f).SplittingField) σ).support.card =
          f.natDegree := by
  sorry

/-- **Polynomials with two critical values of a Dickson shape** (Schinzel, §1.5, Lemma 3,
p. 54). -/
theorem exists_dickson_of_rootMultiplicity [IsAlgClosed L] {f : L[X]} (hm : f.Monic)
    (hn : 3 ≤ f.natDegree) (hnL : (f.natDegree : L) ≠ 0)
    (h : ∀ η : L, (∃ x, 2 ≤ rootMultiplicity x (f - C η)) →
      ∃ ξ, rootMultiplicity ξ (f - C η) = 1 ∧ ∃ r : ℕ, (r : L) ≠ 0 ∧
        ∀ x, (f - C η).IsRoot x → x ≠ ξ → rootMultiplicity x (f - C η) = r) :
    Odd f.natDegree ∧ ∃ a b c : L, f = (dickson 1 a f.natDegree).comp (X + C b) + C c := by
  sorry

/-- **The prime-degree case**: the monodromy group is doubly transitive or `f` is a linear
transform of a Dickson polynomial (Schinzel, §1.5, proof of Theorem 10, pp. 56–57). -/
theorem isMultiplyPretransitive_or_exists_dickson [IsAlgClosed L] {f : L[X]}
    (hp : f.natDegree.Prime) (hchar : ringChar L = 0 ∨ f.natDegree < ringChar L) :
    IsMultiplyPretransitive (monodromyPoly f).Gal
        ((monodromyPoly f).rootSet (monodromyPoly f).SplittingField) 2 ∨
      ∃ α a b c : L, α ≠ 0 ∧ (f.natDegree = 3 → a = 0) ∧
        f = C α * (dickson 1 a f.natDegree).comp (X + C b) + C c := by
  sorry

end Monodromy

section PermutationGroups

variable {α : Type*} [Fintype α] [DecidableEq α]

/-- **Schur's theorem** (Schinzel, Appendix C, Theorem 4, p. 496): a primitive group of composite
degree `n` containing an `n`-cycle is doubly transitive. -/
theorem isMultiplyPretransitive_two_of_isCycle (G : Subgroup (Equiv.Perm α))
    [IsPreprimitive G α] {σ : Equiv.Perm α} (hσ : σ ∈ G) (hcyc : σ.IsCycle)
    (hsupp : σ.support.card = Fintype.card α) (hn : ¬ (Fintype.card α).Prime) :
    IsMultiplyPretransitive G α 2 := by
  sorry

/-- **Burnside's theorem on groups of prime degree** (Schinzel, Appendix C, Theorems 1 and 2 and
the proof of Corollary 5, p. 496): a group of prime degree `p` containing a `p`-cycle and not
doubly transitive acts by affine maps of `𝔽_p`. -/
theorem exists_affine_of_not_isMultiplyPretransitive {p : ℕ} (hp : p.Prime)
    (hcard : Fintype.card α = p) (G : Subgroup (Equiv.Perm α)) {σ : Equiv.Perm α} (hσ : σ ∈ G)
    (hcyc : σ.IsCycle) (hsupp : σ.support.card = p) (hG : ¬ IsMultiplyPretransitive G α 2) :
    ∃ e : α ≃ ZMod p, ∀ g ∈ G, ∃ a b : ZMod p, a ≠ 0 ∧ ∀ x, e (g x) = a * e x + b := by
  sorry

end PermutationGroups

section Fried

/-- **Fried's theorem** (Schinzel, §1.5, Theorem 10, p. 52). -/
theorem fried {F : Type*} [Field F] {f : F[X]} (hf : 2 ≤ f.natDegree)
    (hchar : ringChar F = 0 ∨ f.natDegree < ringChar F)
    (K : Type*) [Field K] [Algebra F K] [IsCyclotomicExtension {f.natDegree} F K] :
    List.TFAE
      [Irreducible ((separatedDifference f).map (algebraMap F (AlgebraicClosure F))),
        Irreducible ((separatedDifference f).map (algebraMap F K)),
        Indecomposable f ∧
          (f.natDegree.Prime → Odd f.natDegree →
            ¬ ∃ α a b c : F, α ≠ 0 ∧ (f.natDegree = 3 → a = 0) ∧
              f = C α * (dickson 1 a f.natDegree).comp (X + C b) + C c)] := by
  sorry

end Fried

/-! ## Layer 8: computing decompositions -/

section KozenLandau

variable {R : Type*} [CommRing R]

/-- A **normal decomposition** `f = g ∘ h`: `g`, `h` monic, `deg g = r`, `h(0) = 0`. -/
def IsNormalDecomposition (f : R[X]) (r : ℕ) (g h : R[X]) : Prop :=
  g.Monic ∧ h.Monic ∧ g.natDegree = r ∧ h.coeff 0 = 0 ∧ f = g.comp h

/-- The `i`-th digit of the `h`-adic expansion of `f`, by `Polynomial.divByMonic` and
`Polynomial.modByMonic`. -/
def adicDigit (h f : R[X]) (i : ℕ) : R[X] :=
  (f /ₘ h ^ i) %ₘ h

/-- The Newton approximation of the `r`-th root of `u`, correct modulo `X^(j + 1)`. -/
def powRootApprox (u : R[X]) (r : ℕ) : ℕ → R[X]
  | 0 => 1
  | j + 1 =>
    powRootApprox u r j + C (Ring.inverse (r : R) *
      (u.coeff (j + 1) - (powRootApprox u r j ^ r).coeff (j + 1))) * X ^ (j + 1)

open Classical in
/-- The **Kozen–Landau procedure**: the candidate `h` from the `r`-th root of the reversal of `f`,
the candidate `g` from the constant terms of the `h`-adic digits, and a final test. -/
def kozenLandau (f : R[X]) (r : ℕ) : Option (R[X] × R[X]) :=
  let s := f.natDegree / r
  let h := (powRootApprox f.reverse r (s - 1)).reflect s
  let g := ∑ i ∈ Finset.range (r + 1), C ((adicDigit h f i).coeff 0) * X ^ i
  if IsNormalDecomposition f r g h then some (g, h) else none

/-- Every decomposition over a field normalizes (von zur Gathen–Gerhard, Exercise 20.3(i),
p. 581). -/
theorem exists_isNormalDecomposition {F : Type*} [Field F] {f g h : F[X]} (hf0 : f ≠ 0)
    (hfgh : f = g.comp h) (hh : 1 ≤ h.natDegree) :
    ∃ g' h' : F[X], IsNormalDecomposition (C f.leadingCoeff⁻¹ * f) g.natDegree g' h' := by
  sorry

/-- The `h`-adic expansion has constant digits exactly when `f` is a polynomial in `h`. -/
theorem eq_comp_iff_adicDigit_eq {h : R[X]} (hh : h.Monic) (hdeg : 0 < h.natDegree)
    (f g : R[X]) : f = g.comp h ↔ ∀ i, adicDigit h f i = C (g.coeff i) := by
  sorry

/-- **The reversal congruence** (von zur Gathen–Gerhard, Exercise 20.3(ii), p. 581). -/
theorem IsNormalDecomposition.dvd_pow_sub_reverse_iff {f : R[X]} {r : ℕ} (hr : IsUnit (r : R))
    {g h : R[X]} (H : IsNormalDecomposition f r g h) {k : R[X]}
    (hk : k.natDegree < f.natDegree / r) (hk₀ : k.coeff 0 = 1) :
    X ^ (f.natDegree / r) ∣ k ^ r - f.reverse ↔ k = h.reverse := by
  sorry

/-- **Uniqueness of normal decompositions** (von zur Gathen–Gerhard, Exercise 20.3(iii),
p. 581). -/
theorem IsNormalDecomposition.unique {f : R[X]} {r : ℕ} (hr : IsUnit (r : R))
    {g h g' h' : R[X]} (H : IsNormalDecomposition f r g h)
    (H' : IsNormalDecomposition f r g' h') : g = g' ∧ h = h' := by
  sorry

/-- **Newton iteration for `r`-th roots** of power series with constant term `1`. -/
theorem powRootApprox_spec {u : R[X]} {r : ℕ} (hr : IsUnit (r : R)) (hu : u.coeff 0 = 1)
    (j : ℕ) :
    (powRootApprox u r j).natDegree ≤ j ∧ (powRootApprox u r j).coeff 0 = 1 ∧
      X ^ (j + 1) ∣ powRootApprox u r j ^ r - u := by
  sorry

/-- **Correctness of the Kozen–Landau procedure** (von zur Gathen–Gerhard, Exercise 20.3(iv) and
Algorithm 20.4, pp. 581–582, for monic `f`; here both sides force `f` to be monic). -/
theorem kozenLandau_eq_some_iff {f : R[X]} {r : ℕ} (hr : IsUnit (r : R))
    (g h : R[X]) : kozenLandau f r = some (g, h) ↔ IsNormalDecomposition f r g h := by
  sorry

end KozenLandau

end TauCetiRoadmap.PolynomialDecompositionAndRittTheory

-- Mathlib lemmas on whose exact form a route of the README depends.
#check @RatFunc.Luroth.eq_adjoin_generator
#check @RatFunc.finrank_eq_max_natDegree
#check @PowerSeries.subst_substInvOfIsUnit_right
#check @Polynomial.dickson_add_two
#check @Polynomial.dickson_one_one_mul
#check @Polynomial.dickson_one_one_comp_comm
#check @Polynomial.map_dickson
#check @Polynomial.Chebyshev.T_mul
