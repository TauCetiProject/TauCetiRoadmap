import Mathlib
import TauCeti.GroupTheory.Perm.WreathProduct.Basic

/-!
# Positive self-adjoint Hopf algebras: target signatures

These signatures are suggested forms, not an exhaustive checklist. `README.md` is the definitive
specification; this file is not the roadmap. It states the abstract PSH-algebra structure on top of
Mathlib's `Bialgebra ℤ H` and `Module.Basis Ω ℤ H`, together with:
- Layer 1: automatic commutativity and cocommutativity (§1.1), the primitive derivation and
  Heisenberg/Weyl relations (§1.2), and the degree-layer basis-decomposition bijection of
  Zelevinsky's decomposition theorem (§1.3);
- Layer 2: unique canonical generating sequences up to swap (§2.1), partition enumeration of layers
  in a universal PSH-algebra (§2.2), abstract rigidity via `BialgEquiv` (§2.3), and the combined
  general layer-cardinality corollary (§2.3);
- Layer 3: the conjugacy-class / irreducible-character count for `TauCeti.WreathProduct G (Fin n)`
  (§3.3).

Not statable here without introducing separate carriers, and therefore left to `README.md`:
- the antipode of §1.1(2) (no separate `HopfAlgebra ℤ H` instance construction here);
- the tensor-product isomorphism form of §1.3 (`⊗_{ρ ∈ 𝒞} H(ρ) ≃ H`, which needs a restricted
  tensor-product carrier);
- polynomial generation `H = ℤ[x_1, x_2, …]` (§2.1(4)) and the Jacobi–Trudi determinantal
  classification `Ω_n = {s_λ}` (§2.2(2)) (which need a `CommRing` carrier for `MvPolynomial` and
  `Matrix.det`, whereas `PSHAlgebra` is formulated over `[Semiring H]`;
  `card_layer_eq_card_partition` states only the layer-count consequence of §2.2(2));
- the explicit comparison isomorphism with `Λ_ℤ` (§2.3(2)) and the consistency check with
  `SchurWeyl` §7.6 (§3.1(3)) (which need the stable ring `Λ_ℤ`);
- the character-ring PSH structures on `R(S_*)` and `R(G ≀ S_*)` (§§3.1–3.3) and the wreath-product
  degree formula of §3.3(3) (which need the graded `Semiring` and `Bialgebra ℤ` instances on
  `⨁ n : ℕ, TauCeti.virtualCharacters ℂ (G_n)` built in Layer 3).
-/

namespace TauCetiRoadmap.PSHAlgebras

open Finset TensorProduct

/-! ## Layer 1: PSH-algebra structure over Mathlib's `Bialgebra` and `Module.Basis` -/

/-- A positive self-adjoint Hopf algebra (PSH-algebra) over `ℤ`: a `Bialgebra ℤ H` equipped with a
distinguished homogeneous `ℤ`-basis `basis : Module.Basis Ω ℤ H` of finite degree layers,
connected at degree `0`, whose multiplication structure constants are nonnegative integers and
agree with the comultiplication structure constants (self-adjointness with respect to the bilinear
form making `basis` orthonormal). -/
structure PSHAlgebra (H : Type*) (Ω : Type*) [Semiring H] [Bialgebra ℤ H] where
  /-- The distinguished orthonormal homogeneous `ℤ`-basis `Ω` of `H`. -/
  basis : Module.Basis Ω ℤ H
  /-- Degree of each basis element. -/
  deg : Ω → ℕ
  /-- Finite set of basis elements of each degree `n`. -/
  layer : ℕ → Finset Ω
  /-- Membership in `layer n` is exact equality of degree. -/
  mem_layer : ∀ {n : ℕ} {α : Ω}, α ∈ layer n ↔ deg α = n
  /-- The unique basis element of degree `0`, equal to `1 : H`. -/
  one : Ω
  /-- `basis one = 1`. -/
  basis_one : basis one = 1
  /-- `one` has degree `0`. -/
  deg_one : deg one = 0
  /-- Connectedness: `one` is the unique basis element of degree `0`. -/
  eq_one_of_deg_zero : ∀ {α : Ω}, deg α = 0 → α = one
  /-- Homogeneity of multiplication: `basis α * basis β` is supported in degree
  `deg α + deg β`. -/
  mul_repr_eq_zero_of_deg_ne : ∀ {α β γ : Ω},
    deg α + deg β ≠ deg γ → basis.repr (basis α * basis β) γ = 0
  /-- Positivity: multiplication structure constants in `basis` are nonnegative. -/
  mul_repr_nonneg : ∀ α β γ : Ω, 0 ≤ basis.repr (basis α * basis β) γ
  /-- Self-adjointness: comultiplication structure constants in `basis ⊗ basis` coincide with
  multiplication structure constants in `basis`. -/
  comul_repr : ∀ α β γ : Ω,
    (basis.tensorProduct basis).repr (Coalgebra.comul (R := ℤ) (basis γ)) (α, β) =
      basis.repr (basis α * basis β) γ

namespace PSHAlgebra

variable {H : Type*} {Ω : Type*} [Semiring H] [Bialgebra ℤ H]

/-- The inner product `⟨x, y⟩` making `P.basis` an orthonormal `ℤ`-basis of `H`. -/
noncomputable def inner (P : PSHAlgebra H Ω) (x y : H) : ℤ :=
  (P.basis.repr x).sum fun α c => c * P.basis.repr y α

/-- The adjoint operator `x* : H →ₗ[ℤ] H` of left multiplication by `x`, satisfying
`⟨x* y, z⟩ = ⟨y, x * z⟩`. -/
noncomputable def mulAdjoint (P : PSHAlgebra H Ω) (x : H) : H →ₗ[ℤ] H :=
  letI := Classical.decEq Ω
  P.basis.constr ℤ fun γ =>
    ∑ β ∈ (Finset.range (P.deg γ + 1)).biUnion P.layer,
      P.inner (x * P.basis β) (P.basis γ) • P.basis β

/-- 1.2 A basis element `ρ ∈ Ω` is *primitive* (cuspidal) if `deg ρ > 0` and
`Δ(ρ) = ρ ⊗ 1 + 1 ⊗ ρ`. -/
def IsPrimitive (P : PSHAlgebra H Ω) (ρ : Ω) : Prop :=
  0 < P.deg ρ ∧
    Coalgebra.comul (R := ℤ) (P.basis ρ) =
      P.basis ρ ⊗ₜ[ℤ] (1 : H) + (1 : H) ⊗ₜ[ℤ] P.basis ρ

/-- The finite set of primitive basis elements of degree at most `n`. -/
noncomputable def primitivesLe (P : PSHAlgebra H Ω) (n : ℕ) : Finset Ω :=
  letI := Classical.decEq Ω
  letI := Classical.decPred P.IsPrimitive
  ((Finset.range (n + 1)).biUnion P.layer).filter P.IsPrimitive

/-- 1.3 The `ρ`-primary basis `Ω(ρ) = {α ∈ Ω | (ρ')* α = 0 for all ρ' ∈ 𝒞 \ {ρ}}`. -/
def primaryBasis (P : PSHAlgebra H Ω) (ρ : Ω) : Set Ω :=
  { α : Ω | ∀ ρ' : Ω, P.IsPrimitive ρ' → ρ' ≠ ρ → P.mulAdjoint (P.basis ρ') (P.basis α) = 0 }

/-- A PSH-algebra is *universal* (atomic) if it has a unique primitive basis element. -/
def IsUniversal (P : PSHAlgebra H Ω) : Prop :=
  ∃! ρ : Ω, P.IsPrimitive ρ

/-- A PSH-algebra isomorphism: a `BialgEquiv ℤ H₁ H₂` that maps `P₁.basis` bijectively onto
`P₂.basis` while preserving degrees. -/
structure PSHEquiv {H₁ H₂ Ω₁ Ω₂ : Type*} [Semiring H₁] [Semiring H₂] [Bialgebra ℤ H₁] [Bialgebra ℤ H₂]
    (P₁ : PSHAlgebra H₁ Ω₁) (P₂ : PSHAlgebra H₂ Ω₂) where
  toBialgEquiv : H₁ ≃ₐc[ℤ] H₂
  basisEquiv : Ω₁ ≃ Ω₂
  map_basis : ∀ α : Ω₁, toBialgEquiv (P₁.basis α) = P₂.basis (basisEquiv α)
  deg_map : ∀ α : Ω₁, P₂.deg (basisEquiv α) = P₁.deg α

/-- 1.1 Automatic commutativity of a PSH-algebra (Grinberg–Reiner, Proposition 3.1.2 and
Lemma 3.1.4). -/
theorem isMulCommutative (P : PSHAlgebra H Ω) : IsMulCommutative H := by
  sorry

/-- 1.1 Automatic cocommutativity of a PSH-algebra (from `isMulCommutative` and
self-adjointness; Grinberg–Reiner, Proposition 3.1.2 and Lemma 3.1.4). -/
theorem isCocomm (P : PSHAlgebra H Ω) : Coalgebra.IsCocomm ℤ H := by
  sorry

/-- 1.2 For every primitive basis element `ρ`, `ρ*` is a derivation
(Grinberg–Reiner, Proposition 2.8.2(iv)). -/
theorem mulAdjoint_mul_primitive (P : PSHAlgebra H Ω) {ρ : Ω} (hρ : P.IsPrimitive ρ) (x y : H) :
    P.mulAdjoint (P.basis ρ) (x * y) =
      P.mulAdjoint (P.basis ρ) x * y + x * P.mulAdjoint (P.basis ρ) y := by
  sorry

/-- 1.2 Heisenberg relation for a primitive basis element `ρ` (follows from Grinberg–Reiner,
Proposition 2.8.2(iv)): `ρ*(ρ · x) = ρ · (ρ* x) + x`. -/
theorem primitive_heisenberg (P : PSHAlgebra H Ω) {ρ : Ω} (hρ : P.IsPrimitive ρ) (x : H) :
    P.mulAdjoint (P.basis ρ) (P.basis ρ * x) = P.basis ρ * P.mulAdjoint (P.basis ρ) x + x := by
  sorry

/-- 1.2 Commutation of distinct primitives `ρ ≠ ρ'` (follows from Grinberg–Reiner, Proposition
2.8.2(iv)): `ρ*(ρ' · x) = ρ' · (ρ* x)`. -/
theorem primitive_comm_ne (P : PSHAlgebra H Ω) {ρ ρ' : Ω}
    (hρ : P.IsPrimitive ρ) (hρ' : P.IsPrimitive ρ') (hne : ρ ≠ ρ') (x : H) :
    P.mulAdjoint (P.basis ρ) (P.basis ρ' * x) = P.basis ρ' * P.mulAdjoint (P.basis ρ) x := by
  sorry

/-- 1.3 Degree-layer bijection form of Zelevinsky's decomposition theorem (Grinberg–Reiner,
Theorem 3.2.3 and Proposition 3.2.8): for every `n`, the basis elements of degree `n` are in
bijection with assignments `ρ ↦ α_ρ ∈ Ω(ρ)` on primitives of degree `≤ n` whose degrees sum to
`n`. -/
theorem nonempty_equiv_layer_primaryBasis (P : PSHAlgebra H Ω) (n : ℕ) :
    Nonempty (P.layer n ≃
      { f : P.primitivesLe n → Ω //
        (∀ ρ, f ρ ∈ P.primaryBasis ρ.1) ∧
        ∑ ρ : P.primitivesLe n, P.deg (f ρ) = n }) := by
  sorry

/-! ## Layer 2: Rigidity of the universal PSH-algebra -/

/-- 2.1 Predicate for the pair of canonical generating sequences `(x, y)` in a universal
PSH-algebra with unique degree-1 primitive `ρ`. -/
def IsCanonicalSequencePair (P : PSHAlgebra H Ω) (ρ : Ω) (x y : ℕ → Ω) : Prop :=
  x 0 = P.one ∧ y 0 = P.one ∧ x 1 = ρ ∧ y 1 = ρ ∧
    (∀ n, P.deg (x n) = n ∧ P.deg (y n) = n) ∧
    (∀ n ≥ 2, x n ≠ y n) ∧
    (∀ n, P.mulAdjoint (P.basis ρ) (P.basis (x (n + 1))) = P.basis (x n)) ∧
    (∀ n, P.mulAdjoint (P.basis ρ) (P.basis (y (n + 1))) = P.basis (y n))

/-- 2.1 Existence and uniqueness (up to swapping `x` and `y`) of the canonical generating sequences
`x_n, y_n ∈ Ω_n` in a universal PSH-algebra with unique degree-1 primitive `ρ`
(Grinberg–Reiner, Theorem 3.3.1). -/
theorem exists_canonical_sequences_unique_up_to_swap (P : PSHAlgebra H Ω) {ρ : Ω}
    (huniv : P.IsUniversal) (hρ : P.IsPrimitive ρ) (hdeg : P.deg ρ = 1) :
    ∃ x y : ℕ → Ω, P.IsCanonicalSequencePair ρ x y ∧
      ∀ x' y' : ℕ → Ω, P.IsCanonicalSequencePair ρ x' y' →
        (x' = x ∧ y' = y) ∨ (x' = y ∧ y' = x) := by
  sorry

/-- 2.2 In a universal PSH-algebra with degree-1 primitive, the number of basis elements of degree
`n` is the number of partitions of `n` (Grinberg–Reiner, Theorem 3.3.3). -/
theorem card_layer_eq_card_partition (P : PSHAlgebra H Ω) {ρ : Ω}
    (huniv : P.IsUniversal) (hρ : P.IsPrimitive ρ) (hdeg : P.deg ρ = 1) (n : ℕ) :
    (P.layer n).card = Fintype.card (Nat.Partition n) := by
  sorry

/-- 2.3 Rigidity of the universal PSH-algebra (Grinberg–Reiner, Theorem 3.3.3(f)–(g)): between any
two universal PSH-algebras with degree-1 primitive, there are exactly two PSH-algebra
isomorphisms. -/
theorem universal_psh_rigidity {H₁ H₂ Ω₁ Ω₂ : Type*}
    [Semiring H₁] [Semiring H₂] [Bialgebra ℤ H₁] [Bialgebra ℤ H₂]
    (P₁ : PSHAlgebra H₁ Ω₁) (P₂ : PSHAlgebra H₂ Ω₂)
    {ρ₁ : Ω₁} {ρ₂ : Ω₂}
    (h₁ : P₁.IsUniversal) (h₂ : P₂.IsUniversal)
    (hp₁ : P₁.IsPrimitive ρ₁) (hp₂ : P₂.IsPrimitive ρ₂)
    (hd₁ : P₁.deg ρ₁ = 1) (hd₂ : P₂.deg ρ₂ = 1) :
    ∃ e₁ e₂ : PSHEquiv P₁ P₂, e₁.basisEquiv ≠ e₂.basisEquiv ∧
      ∀ e : PSHEquiv P₁ P₂, e.basisEquiv = e₁.basisEquiv ∨ e.basisEquiv = e₂.basisEquiv := by
  sorry

/-- 2.3 General layer-cardinality corollary combining §1.3 and §2.2 (Grinberg–Reiner, Theorems
3.2.3 and 3.3.3): for any PSH-algebra `P`, the number of basis elements of degree `n` equals the
number of partition-valued assignments `λ` on primitive basis elements of degree `≤ n` with
`∑ ρ, deg(ρ) · |λ(ρ)| = n`. -/
theorem card_layer_eq_card_primitive_partitions (P : PSHAlgebra H Ω) (n : ℕ) :
    (P.layer n).card =
      Nat.card { f : P.primitivesLe n → Σ k : ℕ, Nat.Partition k //
        ∑ ρ : P.primitivesLe n, P.deg ρ.1 * (f ρ).1 = n } := by
  sorry

end PSHAlgebra

/-! ## Layer 3: Wreath-product conjugacy-class / character count -/

/-- 3.3 Concrete enumeration check for `TauCeti.WreathProduct G (Fin n)` (from Grinberg–Reiner,
Theorem 4.5.2, together with `TauCeti.ClassFunction.exists_basis_ofCharacter` and
`TauCeti.ClassFunction.exists_nonempty_equiv` in
`TauCeti.RepresentationTheory.CharacterTable.Completeness` over `ℂ`): the number of conjugacy
classes (equivalently, irreducible complex characters) of `G ≀ S_n` equals the number of
partition-valued functions on `ConjClasses G` of total size `n`. -/
theorem card_conjClasses_wreathProduct (G : Type*) [Group G] [Fintype G] (n : ℕ) :
    Nat.card (ConjClasses (TauCeti.WreathProduct G (Fin n))) =
      Nat.card { f : ConjClasses G → Σ k : ℕ, Nat.Partition k //
        ∑ᶠ c : ConjClasses G, (f c).1 = n } := by
  sorry

end TauCetiRoadmap.PSHAlgebras
