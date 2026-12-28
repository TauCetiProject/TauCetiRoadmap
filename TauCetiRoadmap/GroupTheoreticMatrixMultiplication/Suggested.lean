import Mathlib
import TauCeti.LinearAlgebra.CoordTensor.Basic
import TauCeti.RepresentationTheory.CharacterTable.BlockRepresentation
import TauCeti.RepresentationTheory.Irreducible.FiniteIndex

/-!
# Group-theoretic matrix multiplication: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need; every definition has a real body. Every headline theorem of the README is
statable at the pins and is stated here. The README's Checks and remarks are not restated. The
square form of 2.2 is a consequence of its rectangular form, and the statements of 3.1 and 3.2
are consequences of Tau Ceti (3.1 of `Representation.IsIrreducible.finrank_le_index`); these
three are not targets and are given with their short proofs.

Subsets `S`, `T`, `U` of a group satisfy the triple product property when
`s' s⁻¹ · t' t⁻¹ · u' u⁻¹ = 1` forces `s' = s`, `t' = t` and `u' = u`; a group realizes `⟨n, m, p⟩`
when it has such subsets of sizes `n`, `m`, `p`. Tensors are Tau Ceti's coordinate tensors
`TauCeti.CoordTensor`, with their sum, Kronecker product, restriction `restrictLE` and tensor rank
`tensorRank`. The matrix multiplication tensor `mmTensor` and the exponent `matMulExponent` are
copied verbatim from AsymptoticSpectra 3.3, and the rectangular matrix multiplication tensor
`mmRect` from BilinearComplexityAndBorderRank 1.1, because a roadmap cannot import another; there
they are stated on AsymptoticSpectra's copies of the tensor definitions, which agree
definitionally with Tau Ceti's. By AsymptoticSpectra's `matMulExponent_spec`, `2 ≤ ω ≤ log₂ 7`
over every field, so the infimum defining `ω` is not a junk value. The group algebra enters
through a Wedderburn presentation `MonoidAlgebra F G ≃ₐ[F] Π i, Matrix (Fin (d i)) (Fin (d i)) F`,
taken as a hypothesis; Tau Ceti's `TauCeti.exists_algEquiv_pi_matrix` provides one over an
algebraically closed field whose characteristic does not divide the order of the group.
-/

noncomputable section

namespace TauCetiRoadmap.GroupTheoreticMatrixMultiplication

open TauCeti
open TauCeti.CoordTensor (restrictLE tensorRank)

/-! ## Layer 1: the triple product property -/

section TripleProduct

/-- 1.1 The triple product property of three subsets of a group: whenever `s, s' ∈ S`,
`t, t' ∈ T` and `u, u' ∈ U` satisfy `s' s⁻¹ · t' t⁻¹ · u' u⁻¹ = 1`, all three right quotients are
trivial, that is `s' = s`, `t' = t` and `u' = u`. -/
def IsTPP {G : Type*} [Group G] (S T U : Set G) : Prop :=
  ∀ s ∈ S, ∀ s' ∈ S, ∀ t ∈ T, ∀ t' ∈ T, ∀ u ∈ U, ∀ u' ∈ U,
    s' * s⁻¹ * (t' * t⁻¹) * (u' * u⁻¹) = 1 → s' = s ∧ t' = t ∧ u' = u

/-- 1.1 A group `G` realizes `⟨n, m, p⟩` when it has finite subsets of sizes `n`, `m` and `p` with
the triple product property. -/
def Realizes (G : Type*) [Group G] (n m p : ℕ) : Prop :=
  ∃ S T U : Finset G, S.card = n ∧ T.card = m ∧ U.card = p ∧ IsTPP (S : Set G) T U

/-- 1.1 Realizations are invariant under permuting `n, m, p` (a rotation and a transposition
generate all permutations), multiply under direct products, satisfy `(nmp)² < |G|³` when
`nmp > 1`, and satisfy `nmp ≤ |G|` when `G` is abelian. -/
theorem realizes_spec {G H : Type*} [Group G] [Group H] [Fintype G] {n m p n' m' p' : ℕ}
    (h : Realizes G n m p) (h' : Realizes H n' m' p') :
    Realizes G m p n ∧ Realizes G p m n ∧ Realizes (G × H) (n * n') (m * m') (p * p') ∧
      (1 < n * m * p → (n * m * p) ^ 2 < Fintype.card G ^ 3) ∧
      ((∀ a b : G, a * b = b * a) → n * m * p ≤ Fintype.card G) := by
  sorry

/-- 1.1 Cohn and Umans' extension lemma: if a normal subgroup `N` of `G` realizes `⟨n, m, p⟩` and
the quotient `G ⧸ N` realizes `⟨n', m', p'⟩`, then `G` realizes `⟨n n', m m', p p'⟩`. -/
theorem realizes_of_normal {G : Type*} [Group G] (N : Subgroup G) [N.Normal]
    {n m p n' m' p' : ℕ} (h : Realizes N n m p) (h' : Realizes (G ⧸ N) n' m' p') :
    Realizes G (n * n') (m * m') (p * p') := by
  sorry

/-- 1.2 The triangular array of side `n`: the triples `(a, b, c)` of natural numbers with
`a + b + c = n - 1`, written `a + b + c + 1 = n` (empty for `n = 0`). -/
abbrev triangularArray (n : ℕ) : Type := {x : Fin 3 → ℕ // x 0 + x 1 + x 2 + 1 = n}

/-- 1.2 The subgroup of the permutations of the triangular array that preserve the `i`-th
coordinate of every point. -/
def fixCoord (n : ℕ) (i : Fin 3) : Subgroup (Equiv.Perm (triangularArray n)) where
  carrier := {π | ∀ x, (π x).1 i = x.1 i}
  mul_mem' := by intro a b ha hb x; simp_all [Equiv.Perm.mul_apply]
  one_mem' := by intro x; rfl
  inv_mem' := by
    intro a ha x
    have h := ha (a⁻¹ x)
    rw [show a (a⁻¹ x) = x from a.apply_symm_apply x] at h
    exact h.symm

/-- 1.2 Cohn and Umans' triangle construction: the three coordinate-preserving subgroups of the
permutations of the triangular array of side `n` have the triple product property, and each has
order `1! 2! ⋯ n!`. -/
theorem fixCoord_isTPP (n : ℕ) :
    IsTPP (fixCoord n 0 : Set (Equiv.Perm (triangularArray n))) (fixCoord n 1) (fixCoord n 2) ∧
      ∀ i, Nat.card (fixCoord n i) = ∏ j ∈ Finset.range n, (j + 1).factorial := by
  sorry

/-- 1.3 The action of `ℤˣ = {1, -1}` on `A × A` in which `-1` swaps the two factors. -/
def swapAction (A : Type*) [Group A] : ℤˣ →* MulAut (A × A) where
  toFun u := if u = 1 then 1 else MulEquiv.prodComm
  map_one' := by simp
  map_mul' u v := by
    rcases Int.units_eq_one_or u with rfl | rfl <;>
      rcases Int.units_eq_one_or v with rfl | rfl <;> simp
    ext x <;> rfl

/-- 1.3 The group `(H × H) ⋊ C₂` of Cohn, Kleinberg, Szegedy and Umans, with
`H = (ℤ/n)³` written multiplicatively and `C₂ = ℤˣ` swapping the two factors. -/
abbrev cksuGroup (n : ℕ) : Type :=
  (Multiplicative (Fin 3 → ZMod n) × Multiplicative (Fin 3 → ZMod n)) ⋊[swapAction _] ℤˣ

/-- 1.3 The set `Sᵢ = {(a, b) zʲ : a ∈ Hᵢ ∖ {0}, b ∈ Hᵢ₊₁}`, where `Hᵢ` is the `i`-th coordinate
copy of `ℤ/n` in `H = (ℤ/n)³` (indices modulo `3`) and `z` is the swap. -/
def cksuSet (n : ℕ) (i : Fin 3) : Set (cksuGroup n) :=
  {g | (∀ j, j ≠ i → Multiplicative.toAdd g.left.1 j = 0) ∧ g.left.1 ≠ 1 ∧
    ∀ j, j ≠ i + 1 → Multiplicative.toAdd g.left.2 j = 0}

/-- 1.3 The construction of Cohn, Kleinberg, Szegedy and Umans: the three sets `Sᵢ` have the
triple product property, each has `2n(n - 1)` elements, and the group has order `2n⁶`. -/
theorem cksuSet_isTPP (n : ℕ) :
    IsTPP (cksuSet n 0) (cksuSet n 1) (cksuSet n 2) ∧
      (∀ i, (cksuSet n i).ncard = 2 * n * (n - 1)) ∧ Nat.card (cksuGroup n) = 2 * n ^ 6 := by
  sorry

end TripleProduct

/-! ## Layer 2: matrix multiplication in the group algebra -/

section MatrixMultiplication

variable (F : Type*) [Field F]

/-- 2.1 (copied verbatim from AsymptoticSpectra 3.3) The matrix multiplication tensor
`⟨n, n, n⟩` on three parties of dimension `n * n`, an index being read as a pair `(i, j)` by
`Fin.divNat` and `Fin.modNat`: the coordinate at `((i, j), (j', k), (k', i'))` is `1` when
`j = j'`, `k = k'` and `i = i'`, and `0` otherwise. -/
def mmTensor (n : ℕ) : CoordTensor F (Fin 3) :=
  ⟨fun _ => n * n, fun x =>
    if (x 0).modNat = (x 1).divNat ∧ (x 1).modNat = (x 2).divNat ∧ (x 2).modNat = (x 0).divNat
    then 1 else 0⟩

/-- 2.1 (copied verbatim from AsymptoticSpectra 3.3) The exponent of matrix multiplication: the
infimum of the `τ` with `R(⟨n, n, n⟩) ≤ C nᵗ` for some `C` and every `n ≥ 1`. -/
def matMulExponent : ℝ :=
  sInf {τ : ℝ | ∃ C : ℝ, ∀ n : ℕ, 1 ≤ n → (tensorRank (mmTensor F n) : ℝ) ≤ C * (n : ℝ) ^ τ}

/-- 2.1 (copied verbatim from BilinearComplexityAndBorderRank 1.1) The rectangular matrix
multiplication tensor `⟨a, b, c⟩`, of `a × b` by `b × c` matrices, in the cyclic convention of
`mmTensor`: dimensions `a * b`, `b * c`, `c * a`, each index read as a pair by `Fin.divNat` and
`Fin.modNat`, and coordinate `1` exactly at `((i, j), (j, k), (k, i))`. -/
def mmRect (a b c : ℕ) : CoordTensor F (Fin 3) :=
  ⟨![a * b, b * c, c * a], fun x =>
    if (x 0).modNat = (x 1).divNat ∧ (x 1).modNat = (x 2).divNat ∧ (x 2).modNat = (x 0).divNat
    then 1 else 0⟩

end MatrixMultiplication

section GroupAlgebra

/-- 2.1 The group tensor of a finite group `G`: three parties of dimension `|G|`, an index being
read as a group element through `Fintype.equivFin G`, with coordinate `1` at `(a, b, c)` when
`a b c = 1` and `0` otherwise. It is the structure tensor of `MonoidAlgebra F G` in the basis of
group elements, `[a b = c]`, with the third party relabelled by inversion. -/
def groupTensor (F : Type*) [Field F] (G : Type*) [Group G] [Fintype G] [DecidableEq G] :
    CoordTensor F (Fin 3) :=
  ⟨fun _ => Fintype.card G, fun x =>
    if (Fintype.equivFin G).symm (x 0) * (Fintype.equivFin G).symm (x 1) *
      (Fintype.equivFin G).symm (x 2) = 1 then 1 else 0⟩

/-- 2.2 Cohn and Umans' embedding, over every field: if `G` realizes `⟨n, m, p⟩`, the
rectangular matrix multiplication tensor `⟨n, m, p⟩` is a restriction of the group tensor of
`G`. -/
theorem restrictLE_mmRect_groupTensor (F : Type*) [Field F] {G : Type*} [Group G] [Fintype G]
    [DecidableEq G] {n m p : ℕ} (h : Realizes G n m p) :
    restrictLE (mmRect F n m p) (groupTensor F G) := by
  sorry

/-- 2.2 The square form of the embedding: if `G` realizes `⟨n, n, n⟩`, the matrix multiplication
tensor `⟨n, n, n⟩` is a restriction of the group tensor of `G`. It follows from the rectangular
form, as `mmTensor F n` and `mmRect F n n n` have the same dimensions and coordinates, and is
proved here. -/
theorem restrictLE_mmTensor_groupTensor (F : Type*) [Field F] {G : Type*} [Group G] [Fintype G]
    [DecidableEq G] {n : ℕ} (h : Realizes G n n n) :
    restrictLE (mmTensor F n) (groupTensor F G) :=
  (CoordTensor.restrictLE_of_coeff_eq (s := mmTensor F n) (t := mmRect F n n n)
    (fun p i => Fin.cast (by fin_cases p <;> rfl) i) fun _ => rfl).trans
    (restrictLE_mmRect_groupTensor F h)

/-- 2.3 A Wedderburn presentation `F[G] ≃ₐ[F] Π i, Mat_{d i}(F)` makes the group tensor of `G`
equivalent, under restriction both ways, to the direct sum of the matrix multiplication tensors
`⟨d i, d i, d i⟩`, over every field. -/
theorem groupTensor_equiv_sum (F : Type*) [Field F] {G : Type*} [Group G] [Fintype G]
    [DecidableEq G] {q : ℕ} (d : Fin q → ℕ)
    (e : MonoidAlgebra F G ≃ₐ[F] Π i, Matrix (Fin (d i)) (Fin (d i)) F) :
    restrictLE (groupTensor F G) (List.ofFn fun i => mmTensor F (d i)).sum ∧
      restrictLE (List.ofFn fun i => mmTensor F (d i)).sum (groupTensor F G) := by
  sorry

/-- 2.4 The Cohn–Umans bound, over every field with a Wedderburn presentation of `F[G]`: if `G`
realizes `⟨n, m, p⟩`, then `(n m p)^(ω/3) ≤ ∑ i, (d i)^ω`, where `ω` is the exponent of matrix
multiplication over `F`. -/
theorem rpow_le_sum_rpow (F : Type*) [Field F] {G : Type*} [Group G] {q : ℕ} (d : Fin q → ℕ)
    (e : MonoidAlgebra F G ≃ₐ[F] Π i, Matrix (Fin (d i)) (Fin (d i)) F) {n m p : ℕ}
    (h : Realizes G n m p) :
    ((n * m * p : ℕ) : ℝ) ^ (matMulExponent F / 3) ≤ ∑ i, (d i : ℝ) ^ matMulExponent F := by
  sorry

end GroupAlgebra

/-! ## Layer 3: block sizes -/

/-- 3.1 Over an algebraically closed field, every block of a Wedderburn presentation of `F[G]`
has size at most the index of any abelian subgroup of `G`. This is a consequence of Tau Ceti's
`Representation.IsIrreducible.finrank_le_index` applied to the block representations, and is proved
here. -/
theorem le_index_of_isMulCommutative (F : Type*) [Field F] [IsAlgClosed F] {G : Type*} [Group G]
    (A : Subgroup G) [IsMulCommutative A] {q : ℕ} (d : Fin q → ℕ)
    (e : MonoidAlgebra F G ≃ₐ[F] Π i, Matrix (Fin (d i)) (Fin (d i)) F) (i : Fin q) :
    d i ≤ A.index := by
  rcases Nat.eq_zero_or_pos (d i) with h | h
  · simp [h]
  have : NeZero (d i) := ⟨h.ne'⟩
  have : Module.Finite F (MonoidAlgebra F G) := Module.Finite.equiv e.symm.toLinearEquiv
  have : Finite G := Module.Finite.finite_basis (MonoidAlgebra.basis G F)
  simpa using (TauCeti.isIrreducible_blockRepresentation e i).finrank_le_index A

/-- 3.2 The cube sum of the block sizes for the construction of Cohn, Kleinberg, Szegedy and
Umans: over an algebraically closed field, every block of a Wedderburn presentation of the group
algebra of `cksuGroup n` has size at most `2`, the cubes of the block sizes sum to at most `4 n⁶`,
and for `n ≥ 5` this sum is less than `(2n(n - 1))³`, the product of the sizes of the three sets
of 1.3. A consequence of 3.1 and Tau Ceti's `AlgEquiv.sum_sq_eq_card_of_pi_matrix`, proved here. -/
theorem sum_cube_lt (F : Type*) [Field F] [IsAlgClosed F] (n : ℕ) {q : ℕ} (d : Fin q → ℕ)
    (e : MonoidAlgebra F (cksuGroup n) ≃ₐ[F] Π i, Matrix (Fin (d i)) (Fin (d i)) F) :
    (∀ i, d i ≤ 2) ∧ ∑ i, d i ^ 3 ≤ 4 * n ^ 6 ∧
      (5 ≤ n → ∑ i, d i ^ 3 < (2 * n * (n - 1)) ^ 3) := by
  classical
  have : Module.Finite F (MonoidAlgebra F (cksuGroup n)) := Module.Finite.equiv e.symm.toLinearEquiv
  have : Finite (cksuGroup n) := Module.Finite.finite_basis (MonoidAlgebra.basis _ F)
  let A : Subgroup (cksuGroup n) := (SemidirectProduct.inl).range
  have : IsMulCommutative A := ⟨⟨fun a b => Subtype.ext <| by
    obtain ⟨x, hx⟩ := a.2; obtain ⟨y, hy⟩ := b.2
    simp only [Subgroup.coe_mul, ← hx, ← hy, ← map_mul, mul_comm x y]⟩⟩
  have hidx : A.index = 2 := by
    rw [show A = _ from SemidirectProduct.range_inl_eq_ker_rightHom, Subgroup.index_ker,
      MonoidHom.range_eq_top.2 SemidirectProduct.rightHom_surjective, Subgroup.card_top,
      Nat.card_eq_fintype_card, Fintype.card_units_int]
  have hd : ∀ i, d i ≤ 2 := fun i => hidx ▸ le_index_of_isMulCommutative F A d e i
  have hcard : Nat.card (cksuGroup n) = 2 * n ^ 6 := by
    rw [SemidirectProduct.card, Nat.card_prod, Nat.card_eq_fintype_card (α := ℤˣ),
      Fintype.card_units_int]
    have h3 : Nat.card (Multiplicative (Fin 3 → ZMod n)) = n ^ 3 := by
      rw [Nat.card_congr Multiplicative.toAdd, Nat.card_pi]; simp [Nat.card_zmod]
    rw [h3]; ring
  have hsq := AlgEquiv.sum_sq_eq_card_of_pi_matrix e
  have hle : ∑ i, d i ^ 3 ≤ 4 * n ^ 6 := by
    calc ∑ i, d i ^ 3 ≤ ∑ i, 2 * d i ^ 2 :=
          Finset.sum_le_sum fun i _ => by nlinarith [hd i, Nat.zero_le (d i)]
      _ = 4 * n ^ 6 := by rw [← Finset.mul_sum, hsq, hcard]; ring
  refine ⟨hd, hle, fun hn => hle.trans_lt ?_⟩
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hn
  rw [show 5 + m - 1 = m + 4 by omega]
  ring_nf; nlinarith [Nat.zero_le m, pow_pos (show 0 < m + 1 by omega) 9]

end TauCetiRoadmap.GroupTheoreticMatrixMultiplication
