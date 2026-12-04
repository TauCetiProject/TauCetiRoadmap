import Mathlib
import TauCeti.RingTheory.GradedAlgebra.Quotient

/-!
# Macaulay's theorem on Hilbert functions: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the definitions they
need: the Macaulay coefficients of a natural number and the two Macaulay operators, lex segments
of monomials and their upper shadows, the Hilbert function of a quotient of a polynomial ring,
lex ideals and O-sequences. Every headline theorem of the README is stated here, except
Macaulay's bound `H(d + 1) ≤ H(d)^⟨d⟩` on its own, which is not a target of the roadmap (it is
formalised elsewhere, see the README) and is the forward half of 3.3.

Monomials in `n` variables are `Fin n →₀ ℕ`; the lexicographic order is Mathlib's order on
`Lex (Fin n →₀ ℕ)`, in which the variable `X 0` is the largest. The polynomial ring is graded by
total degree through Mathlib's `MvPolynomial.gradedAlgebra`, made a local instance as Mathlib
recommends, and the degree-`d` piece of a quotient is Tau Ceti's
`TauCeti.GradedAlgebra.quotientPiece`.
-/

namespace TauCetiRoadmap.MacaulayHilbertFunctions

open MvPolynomial

attribute [local instance] MvPolynomial.gradedAlgebra

/-! ## Layer 1: Macaulay expansions -/

/-- 1.1 The Macaulay coefficients of `a` in degree `d`, by the greedy rule: for `d ≥ 1` and
`a ≥ 1`, `m` is the largest number with `m.choose d ≤ a`, followed by the coefficients of
`a - m.choose d` in degree `d - 1`. The list is empty when `d = 0` or `a = 0`. -/
def macaulayCoeffs : ℕ → ℕ → List ℕ
  | 0, _ => []
  | d + 1, a =>
    if a = 0 then []
    else
      let m := Nat.findGreatest (fun m => m.choose (d + 1) ≤ a) (a + d)
      m :: macaulayCoeffs d (a - m.choose (d + 1))

/-- 1.1 The upper Macaulay operator `a ↦ a^⟨d⟩`: if `a = ∑ₖ (mₖ choose (d - k))` is the
Macaulay expansion, then `a^⟨d⟩ = ∑ₖ ((mₖ + 1) choose (d - k + 1))`; `0^⟨d⟩ = 0`. -/
def macaulayUpper (d a : ℕ) : ℕ :=
  ((macaulayCoeffs d a).mapIdx fun k m => (m + 1).choose (d - k + 1)).sum

/-- 1.1 The lower Macaulay operator `a ↦ a_⟨d⟩` of Green's theorem: if
`a = ∑ₖ (mₖ choose (d - k))` is the Macaulay expansion, then `a_⟨d⟩ = ∑ₖ ((mₖ - 1) choose (d - k))`;
`0_⟨d⟩ = 0`. -/
def macaulayLower (d a : ℕ) : ℕ :=
  ((macaulayCoeffs d a).mapIdx fun k m => (m - 1).choose (d - k)).sum

/-- 1.1 `s` is a Macaulay expansion of `a` in degree `d`: `s = [m_d, m_{d-1}, …, m_δ]` is strictly
decreasing, has at most `d` entries, its entry in position `k` is at least `d - k`, and
`a = ∑ₖ (s[k] choose (d - k))`. -/
def IsMacaulayExpansion (d a : ℕ) (s : List ℕ) : Prop :=
  s.length ≤ d ∧ s.Pairwise (· > ·) ∧ (∀ k (hk : k < s.length), d - k ≤ s[k]) ∧
    a = ∑ k : Fin s.length, (s[k]).choose (d - k)

/-- 1.1 Existence and uniqueness of the Macaulay expansion: for `d ≥ 1` and `a ≥ 1` the expansion
exists, is unique, and is the greedy list `macaulayCoeffs d a`. -/
theorem isMacaulayExpansion_iff {d a : ℕ} (hd : 1 ≤ d) (ha : 1 ≤ a) (s : List ℕ) :
    IsMacaulayExpansion d a s ↔ s = macaulayCoeffs d a := by
  sorry

/-! ## Layer 2: lex segments of monomials -/

/-- 2.1 The monomials of degree `d` in `n` variables whose exponent of `X i` is below `e i`
(`e i = ⊤` imposes no bound): the monomials that survive in `k[X]/(X i ^ e i)`. -/
def boxMonomials {n : ℕ} (e : Fin n → ℕ∞) (d : ℕ) : Set (Fin n →₀ ℕ) :=
  {u | u.degree = d ∧ ∀ i, (u i : ℕ∞) < e i}

/-- 2.1 `A` is a lex segment of `boxMonomials e d`: a set of such monomials containing, with each
of its members, every such monomial that is lexicographically larger. -/
def IsLexSegment {n : ℕ} (e : Fin n → ℕ∞) (d : ℕ) (A : Finset (Fin n →₀ ℕ)) : Prop :=
  (A : Set (Fin n →₀ ℕ)) ⊆ boxMonomials e d ∧
    ∀ u ∈ A, ∀ v ∈ boxMonomials e d, toLex u ≤ toLex v → v ∈ A

/-- 2.1 The upper shadow of a set of monomials: all products `X i * u` with `u ∈ A`. -/
noncomputable def upperShadow {n : ℕ} (A : Finset (Fin n →₀ ℕ)) : Finset (Fin n →₀ ℕ) :=
  Finset.univ.biUnion fun i => A.image (· + Finsupp.single i 1)

/-- 2.1 Lex segments grow into lex segments, and the number of monomials of degree `d + 1` outside
the upper shadow of a lex segment of degree `d ≥ 1` is `a^⟨d⟩`, where `a` is the number of monomials
of degree `d` outside the segment. (There are `n multichoose d` monomials of degree `d`.) -/
theorem lexSegment_upperShadow {n d : ℕ} (hd : 1 ≤ d) {L : Finset (Fin n →₀ ℕ)}
    (hL : IsLexSegment (fun _ => ⊤) d L) :
    IsLexSegment (fun _ => ⊤) (d + 1) (upperShadow L) ∧
      n.multichoose (d + 1) - (upperShadow L).card =
        macaulayUpper d (n.multichoose d - L.card) := by
  sorry

/-- 2.2 The Clements–Lindström theorem: if `e` is monotone (`e 0 ≤ e 1 ≤ ⋯`, entries `⊤`
allowed), then among the sets of monomials of `boxMonomials e d` of a given size, a lex segment has
the fewest products with the variables inside `boxMonomials e (d + 1)`. With every `e i = ⊤` this is
Macaulay's combinatorial theorem. -/
theorem card_upperShadow_lexSegment_le {n d : ℕ} {e : Fin n → ℕ∞} (he : Monotone e)
    {A L : Finset (Fin n →₀ ℕ)} (hA : (A : Set (Fin n →₀ ℕ)) ⊆ boxMonomials e d)
    (hL : IsLexSegment e d L) (hcard : L.card = A.card) :
    ((upperShadow L).filter fun u => ∀ i, (u i : ℕ∞) < e i).card ≤
      ((upperShadow A).filter fun u => ∀ i, (u i : ℕ∞) < e i).card := by
  sorry

/-! ## Layer 3: Hilbert functions of graded quotients -/

variable {k : Type*} [Field k] {n : ℕ}

/-- 3.1 The Hilbert function of `k[X 0, …, X (n-1)] ⧸ I`: the dimension of the image of the
homogeneous polynomials of degree `d` in the quotient. -/
noncomputable def hilbertFunction (I : Ideal (MvPolynomial (Fin n) k)) (d : ℕ) : ℕ :=
  Module.finrank k (TauCeti.GradedAlgebra.quotientPiece (homogeneousSubmodule (Fin n) k) I d)

/-- 3.1 A lex ideal: an ideal spanned by monomials (it contains every monomial of each of its
elements) that contains, with each monomial, every lexicographically larger monomial of the same
degree. -/
def IsLexIdeal (L : Ideal (MvPolynomial (Fin n) k)) : Prop :=
  (∀ p ∈ L, ∀ s ∈ p.support, monomial s (1 : k) ∈ L) ∧
    ∀ t : Fin n →₀ ℕ, monomial t (1 : k) ∈ L →
      ∀ s : Fin n →₀ ℕ, s.degree = t.degree → toLex t ≤ toLex s → monomial s (1 : k) ∈ L

/-- 3.1 Macaulay's theorem, first part: every homogeneous ideal has the Hilbert function of exactly
one lex ideal. -/
theorem existsUnique_isLexIdeal_hilbertFunction {I : Ideal (MvPolynomial (Fin n) k)}
    (hI : I.IsHomogeneous (homogeneousSubmodule (Fin n) k)) :
    ∃! L : Ideal (MvPolynomial (Fin n) k),
      IsLexIdeal L ∧ ∀ d, hilbertFunction L d = hilbertFunction I d := by
  sorry

/-- 3.3 An O-sequence: `h 0 = 1` and `h (i + 1) ≤ (h i)^⟨i⟩` for every `i ≥ 1`. -/
def IsOSequence (h : ℕ → ℕ) : Prop :=
  h 0 = 1 ∧ ∀ i, 1 ≤ i → h (i + 1) ≤ macaulayUpper i (h i)

/-- 3.3 Macaulay's characterisation: a function `h : ℕ → ℕ` is the Hilbert function of
`k[X 0, …, X (n-1)] ⧸ I` for a proper homogeneous ideal `I` if and only if it is an O-sequence with
`h 1 ≤ n`. -/
theorem exists_hilbertFunction_eq_iff (h : ℕ → ℕ) :
    (∃ I : Ideal (MvPolynomial (Fin n) k), I.IsHomogeneous (homogeneousSubmodule (Fin n) k) ∧
        I ≠ ⊤ ∧ ∀ d, hilbertFunction I d = h d) ↔
      IsOSequence h ∧ h 1 ≤ n := by
  sorry

/-- 3.4 Green's hyperplane restriction theorem: over an infinite field, for a homogeneous ideal
`I` and `d ≥ 1`, every linear form `∑ᵢ cᵢ X i` with coefficients off a hypersurface `F = 0`
satisfies `H_{I + (ℓ)}(d) ≤ H_I(d)_⟨d⟩`. -/
theorem exists_hilbertFunction_sup_linearForm_le [Infinite k]
    {I : Ideal (MvPolynomial (Fin n) k)}
    (hI : I.IsHomogeneous (homogeneousSubmodule (Fin n) k)) {d : ℕ} (hd : 1 ≤ d) :
    ∃ F : MvPolynomial (Fin n) k, F ≠ 0 ∧ ∀ c : Fin n → k, eval c F ≠ 0 →
      hilbertFunction (I ⊔ Ideal.span {∑ i, C (c i) * X i}) d ≤
        macaulayLower d (hilbertFunction I d) := by
  sorry

/-- 3.5 Gotzmann's persistence theorem: if `I` is generated by a set of homogeneous polynomials
of degrees at most `d`, where `d ≥ 1`, and `H(d + 1) = H(d)^⟨d⟩`, then `H(j + 1) = H(j)^⟨j⟩` for
every `j ≥ d`. -/
theorem gotzmann_persistence {I : Ideal (MvPolynomial (Fin n) k)} {d : ℕ} (hd : 1 ≤ d)
    (hgen : ∃ G : Set (MvPolynomial (Fin n) k),
      (∀ g ∈ G, ∃ j ≤ d, g.IsHomogeneous j) ∧ I = Ideal.span G)
    (hmax : hilbertFunction I (d + 1) = macaulayUpper d (hilbertFunction I d)) :
    ∀ j, d ≤ j → hilbertFunction I (j + 1) = macaulayUpper j (hilbertFunction I j) := by
  sorry

/-- 3.6 The Gotzmann representation: for a homogeneous ideal there is exactly one weakly
decreasing list `a₀ ≥ a₁ ≥ ⋯` with `H(d) = ∑ᵢ ((d + aᵢ - i) choose aᵢ)` for all large `d`. -/
theorem existsUnique_gotzmannRepresentation {I : Ideal (MvPolynomial (Fin n) k)}
    (hI : I.IsHomogeneous (homogeneousSubmodule (Fin n) k)) :
    ∃! a : List ℕ, a.Pairwise (· ≥ ·) ∧ ∃ N, ∀ d, N ≤ d →
      hilbertFunction I d = ∑ i : Fin a.length, (d + a[i] - i).choose a[i] := by
  sorry

end TauCetiRoadmap.MacaulayHilbertFunctions
