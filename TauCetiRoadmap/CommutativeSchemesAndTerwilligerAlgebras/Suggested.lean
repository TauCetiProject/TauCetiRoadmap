import Mathlib
import TauCeti.Combinatorics.AssociationScheme.Basic

/-!
# Commutative association schemes, Terwilliger algebras and Leonard pairs: target signatures

**This file is not the roadmap.** The roadmap is `README.md`, which is definitive. This file gives
suggested forms of its definitions and headline theorems, the theorems with `sorry`; every
definition has a real body. It is not an exhaustive checklist: the README has further targets, API
lists, routes and Checks that are not restated here.

A commutative scheme with `d` classes is a class function `rel : X → X → Fin (d + 1)`. Matrices
are complex, `P` has rows indexed by idempotents and columns by classes, and `Q` the reverse.
Tridiagonal systems and Leonard systems live on a vector space over an arbitrary field.
The split sequences `φ` and `ϕ` are indexed from `0`.
-/

noncomputable section

open Finset Matrix Module

namespace TauCetiRoadmap.CommutativeSchemesAndTerwilligerAlgebras

variable {X : Type*} [Fintype X] [DecidableEq X] {d : ℕ}

/-! ## Layer 1: commutative schemes -/

/-- 1.1 A commutative association scheme with `d` classes, given by its class function: class `0`
is the diagonal, every class is nonempty, the converse of a class is a class, the number of `z`
with `rel x z = i` and `rel z y = j` depends only on `rel x y`, and it is symmetric in `i, j`. -/
structure IsCommScheme (rel : X → X → Fin (d + 1)) : Prop where
  rel_eq_zero_iff : ∀ x y, rel x y = 0 ↔ x = y
  exists_rel_eq : ∀ i, ∃ x y, rel x y = i
  exists_converse : ∀ i, ∃ i', ∀ x y, rel x y = i ↔ rel y x = i'
  card_eq : ∀ i j x y x' y', rel x y = rel x' y' →
    #{z | rel x z = i ∧ rel z y = j} = #{z | rel x' z = i ∧ rel z y' = j}
  card_comm : ∀ i j x y,
    #{z | rel x z = i ∧ rel z y = j} = #{z | rel x z = j ∧ rel z y = i}

/-- 1.1 The complex `0/1` matrix `A_i` of class `i`. -/
def adj (rel : X → X → Fin (d + 1)) (i : Fin (d + 1)) : Matrix X X ℂ :=
  Matrix.of fun x y => if rel x y = i then 1 else 0

/-- 1.1 The complex Bose–Mesner algebra, as a space of matrices. -/
def bmSpan (rel : X → X → Fin (d + 1)) : Submodule ℂ (Matrix X X ℂ) :=
  Submodule.span ℂ (Set.range (adj rel))

/-- 1.1 The valency `k_i`: the number of pairs of class `i` divided by `|X|`. -/
def val (rel : X → X → Fin (d + 1)) (i : Fin (d + 1)) : ℂ :=
  (#{p : X × X | rel p.1 p.2 = i} : ℂ) / Fintype.card X

/-- 1.1 The intersection number `p^k_ij`: the number of `(x, z, y)` with `rel x z = i`,
`rel z y = j` and `rel x y = k`, divided by the number of pairs of class `k`. -/
def inter (rel : X → X → Fin (d + 1)) (i j k : Fin (d + 1)) : ℂ :=
  (∑ x, ∑ y, if rel x y = k then (#{z | rel x z = i ∧ rel z y = j} : ℂ) else 0) /
    #{p : X × X | rel p.1 p.2 = k}

/-- 1.2 A family of primitive idempotents, with `E_0 = J / |X|`. -/
structure IsPrimitiveFamily (rel : X → X → Fin (d + 1)) (E : Fin (d + 1) → Matrix X X ℂ) :
    Prop where
  complete : CompleteOrthogonalIdempotents E
  ne_zero : ∀ i, E i ≠ 0
  mem_bmSpan : ∀ i, E i ∈ bmSpan rel
  zero_eq : E 0 = (Fintype.card X : ℂ)⁻¹ • Matrix.of fun _ _ => 1

/-- 1.2 Every commutative scheme has a family of primitive idempotents. -/
theorem exists_isPrimitiveFamily {rel : X → X → Fin (d + 1)} (h : IsCommScheme rel) :
    ∃ E, IsPrimitiveFamily rel E := by
  sorry

/-- 1.3 The first eigenmatrix: `A_j E_i = P i j • E_i`. -/
def eigP (rel : X → X → Fin (d + 1)) (E : Fin (d + 1) → Matrix X X ℂ) :
    Matrix (Fin (d + 1)) (Fin (d + 1)) ℂ :=
  Matrix.of fun i j => (adj rel j * E i).trace / (E i).trace

/-- 1.3 The second eigenmatrix: `E_j = |X|⁻¹ ∑ i, Q i j • A_i`. -/
def eigQ (rel : X → X → Fin (d + 1)) (E : Fin (d + 1) → Matrix X X ℂ) :
    Matrix (Fin (d + 1)) (Fin (d + 1)) ℂ :=
  Matrix.of fun i j => (∑ x, ∑ y, adj rel i x y * E j x y) / val rel i

/-- 1.3 `PQ = QP = |X| I`, and `Q_ij / m_j` is the conjugate of `P_ji / k_i`. -/
theorem eigP_mul_eigQ {rel : X → X → Fin (d + 1)} (h : IsCommScheme rel)
    {E : Fin (d + 1) → Matrix X X ℂ} (hE : IsPrimitiveFamily rel E) :
    eigP rel E * eigQ rel E = (Fintype.card X : ℂ) • 1 ∧
      eigQ rel E * eigP rel E = (Fintype.card X : ℂ) • 1 ∧
      ∀ i j, eigQ rel E i j / (E j).trace = star (eigP rel E j i / val rel i) := by
  sorry

/-- 1.4 The Krein number `q^k_ij`, normalised by `E_i ⊙ E_j = |X|⁻¹ ∑ k, q^k_ij • E_k`. -/
def krein (E : Fin (d + 1) → Matrix X X ℂ) (i j k : Fin (d + 1)) : ℂ :=
  (Fintype.card X : ℂ) * ((E i ⊙ E j) * E k).trace / (E k).trace

/-- 1.4 The Krein expansion, and the Krein condition: every `q^k_ij` is a nonnegative real. -/
theorem krein_conditions {rel : X → X → Fin (d + 1)} (h : IsCommScheme rel)
    {E : Fin (d + 1) → Matrix X X ℂ} (hE : IsPrimitiveFamily rel E) (i j : Fin (d + 1)) :
    E i ⊙ E j = (Fintype.card X : ℂ)⁻¹ • ∑ k, krein E i j k • E k ∧
      ∀ k, ∃ r : ℝ, 0 ≤ r ∧ krein E i j k = r := by
  sorry

/-- 1.5 The conjugacy classes of a finite group, numbered by `cl` with the class of `1` first,
give a commutative scheme with class function `cl (y * x⁻¹)`. -/
theorem isCommScheme_conjClasses {G : Type*} [Group G] [Fintype G] [DecidableEq G]
    (cl : G → Fin (d + 1)) (hcl : ∀ g g', cl g = cl g' ↔ IsConj g g') (h1 : cl 1 = 0)
    (hs : Function.Surjective cl) : IsCommScheme fun x y : G => cl (y * x⁻¹) := by
  sorry

/-- 1.6 A symmetric association scheme of Tau Ceti is a commutative scheme. -/
theorem isCommScheme_of_isAssocScheme {rel : X → X → Fin (d + 1)}
    (h : TauCeti.IsAssocScheme rel) : IsCommScheme rel := by
  sorry

/-! ## Layer 2: duality, fusion and imprimitivity -/

/-- 2.1 **Self-duality.** The Bose–Mesner algebra has a linear automorphism `Ψ` with
`Ψ (M N) = Ψ M ⊙ Ψ N` and `Ψ (Ψ M) = |X| Mᵀ` exactly when `P` is the conjugate of `Q` for some
order of the primitive idempotents. -/
theorem exists_duality_iff {rel : X → X → Fin (d + 1)} (h : IsCommScheme rel) :
    (∃ Ψ : bmSpan rel ≃ₗ[ℂ] bmSpan rel,
      (∀ M N L : bmSpan rel, (L : Matrix X X ℂ) = M * N →
        (Ψ L : Matrix X X ℂ) = (Ψ M : Matrix X X ℂ) ⊙ (Ψ N : Matrix X X ℂ)) ∧
      ∀ M : bmSpan rel, (Ψ (Ψ M) : Matrix X X ℂ) = (Fintype.card X : ℂ) • (M : Matrix X X ℂ)ᵀ) ↔
      ∃ E, IsPrimitiveFamily rel E ∧ eigP rel E = (eigQ rel E).map star := by
  sorry

/-- 2.2 **The Bannai–Muzychuk criterion.** Merging the classes of a commutative scheme by a
surjection `π` with `π i = 0 ↔ i = 0` gives a commutative scheme exactly when merged classes are
closed under converse and the idempotents can be merged by a surjection `ρ` with `ρ i = 0 ↔ i = 0`
so that the row sums of `P` over the blocks of `π` are constant on the blocks of `ρ`. -/
theorem isCommScheme_fusion_iff {rel : X → X → Fin (d + 1)} (h : IsCommScheme rel)
    {E : Fin (d + 1) → Matrix X X ℂ} (hE : IsPrimitiveFamily rel E) {e : ℕ}
    (π : Fin (d + 1) → Fin (e + 1)) (hπ : Function.Surjective π) (hπ0 : ∀ i, π i = 0 ↔ i = 0) :
    IsCommScheme (fun x y => π (rel x y)) ↔
      (∀ x y x' y', π (rel x y) = π (rel x' y') → π (rel y x) = π (rel y' x')) ∧
      ∃ ρ : Fin (d + 1) → Fin (e + 1), Function.Surjective ρ ∧ (∀ i, ρ i = 0 ↔ i = 0) ∧
        ∀ i i' l, ρ i = ρ i' →
          ∑ j with π j = l, eigP rel E i j = ∑ j with π j = l, eigP rel E i' j := by
  sorry

/-- 2.3 A set of classes is closed when their union is an equivalence relation. -/
def IsClosedSet (rel : X → X → Fin (d + 1)) (Ω : Finset (Fin (d + 1))) : Prop :=
  Equivalence fun x y => rel x y ∈ Ω

/-- 2.3 A scheme is primitive when its only closed sets are `{0}` and the set of all classes. -/
def IsPrimitive (rel : X → X → Fin (d + 1)) : Prop :=
  ∀ Ω, IsClosedSet rel Ω → Ω = {0} ∨ Ω = univ

/-- 2.3 **Primitivity, through classes and through idempotents.** A scheme is primitive exactly
when the graph of every nondiagonal class is connected, and exactly when `Q i j ≠ Q 0 j` for all
`i, j ≠ 0`. -/
theorem isPrimitive_iff {rel : X → X → Fin (d + 1)} (h : IsCommScheme rel)
    {E : Fin (d + 1) → Matrix X X ℂ} (hE : IsPrimitiveFamily rel E) :
    (IsPrimitive rel ↔ ∀ i, i ≠ 0 → (SimpleGraph.fromRel fun x y => rel x y = i).Connected) ∧
      (IsPrimitive rel ↔ ∀ i j, i ≠ 0 → j ≠ 0 → eigQ rel E i j ≠ eigQ rel E 0 j) := by
  sorry

/-! ## Layer 3: the Terwilliger algebra -/

/-- 3.1 The dual idempotent `E*_i`: the diagonal matrix of the points in class `i` from `x₀`. -/
def dualIdem (rel : X → X → Fin (d + 1)) (x₀ : X) (i : Fin (d + 1)) : Matrix X X ℂ :=
  Matrix.diagonal fun x => if rel x x₀ = i then 1 else 0

/-- 3.1 The dual adjacency matrix `A*_i`: the diagonal matrix with entries `|X| (E_i)_(x x₀)`. -/
def dualAdj (E : Fin (d + 1) → Matrix X X ℂ) (x₀ : X) (i : Fin (d + 1)) : Matrix X X ℂ :=
  Matrix.diagonal fun x => (Fintype.card X : ℂ) * E i x x₀

/-- 3.2 The Terwilliger algebra with base point `x₀`. -/
def terwilliger (rel : X → X → Fin (d + 1)) (x₀ : X) : Subalgebra ℂ (Matrix X X ℂ) :=
  Algebra.adjoin ℂ (Set.range (adj rel) ∪ Set.range (dualIdem rel x₀))

/-- 3.1 **The triple products.** `E*_i A_j E*_k = 0` exactly when `p^i_jk = 0`, and
`E_i A*_j E_k = 0` exactly when `q^i_jk = 0`. -/
theorem triple_product_eq_zero_iff {rel : X → X → Fin (d + 1)} (h : IsCommScheme rel)
    {E : Fin (d + 1) → Matrix X X ℂ} (hE : IsPrimitiveFamily rel E) (x₀ : X)
    (i j k : Fin (d + 1)) :
    (dualIdem rel x₀ i * adj rel j * dualIdem rel x₀ k = 0 ↔ inter rel j k i = 0) ∧
      (E i * dualAdj E x₀ j * E k = 0 ↔ krein E j k i = 0) := by
  sorry

/-- 3.2 The Terwilliger algebra is semisimple. -/
theorem isSemisimpleRing_terwilliger {rel : X → X → Fin (d + 1)} (h : IsCommScheme rel) (x₀ : X) :
    IsSemisimpleRing (terwilliger rel x₀) := by
  sorry

/-! ## Layer 4: tridiagonal pairs -/

section Tridiagonal

variable {K V : Type*} [Field K] [AddCommGroup V] [Module K V]

/-- 4.1 A tridiagonal system: `A` and `B` (the literature's `A*`) are diagonalizable with the
distinct eigenvalues `θ_0, …, θ_d` and `θ*_0, …, θ*_e`, each acts tridiagonally on the eigenspaces
of the other, and no proper nonzero subspace is invariant under both. -/
structure IsTridiagonalSystem {d e : ℕ} (A B : End K V) (θ : Fin (d + 1) → K)
    (θs : Fin (e + 1) → K) : Prop where
  injective : Function.Injective θ
  injective_star : Function.Injective θs
  eigenspace_ne_bot : ∀ i, A.eigenspace (θ i) ≠ ⊥
  eigenspace_star_ne_bot : ∀ i, B.eigenspace (θs i) ≠ ⊥
  iSup_eigenspace : ⨆ i, A.eigenspace (θ i) = ⊤
  iSup_eigenspace_star : ⨆ i, B.eigenspace (θs i) = ⊤
  map_eigenspace_star_le : ∀ i, (B.eigenspace (θs i)).map A ≤
    ⨆ j : Fin (e + 1), ⨆ _ : (j : ℕ) ≤ i + 1 ∧ (i : ℕ) ≤ j + 1, B.eigenspace (θs j)
  map_eigenspace_le : ∀ i, (A.eigenspace (θ i)).map B ≤
    ⨆ j : Fin (d + 1), ⨆ _ : (j : ℕ) ≤ i + 1 ∧ (i : ℕ) ≤ j + 1, A.eigenspace (θ j)
  irreducible : ∀ W : Submodule K V, W.map A ≤ W → W.map B ≤ W → W = ⊥ ∨ W = ⊤

/-- 4.2 The two diameters of a tridiagonal system are equal. -/
theorem IsTridiagonalSystem.diam_eq [FiniteDimensional K V] {d e : ℕ} {A B : End K V}
    {θ : Fin (d + 1) → K} {θs : Fin (e + 1) → K} (h : IsTridiagonalSystem A B θ θs) : d = e := by
  sorry

/-- 4.2 The weight space `U_i = (V*_0 + ⋯ + V*_i) ∩ (V_i + ⋯ + V_d)`. -/
def weightSpace {d : ℕ} (A B : End K V) (θ θs : Fin (d + 1) → K) (i : Fin (d + 1)) :
    Submodule K V :=
  (⨆ j : Fin (d + 1), ⨆ _ : j ≤ i, B.eigenspace (θs j)) ⊓
    ⨆ j : Fin (d + 1), ⨆ _ : i ≤ j, A.eigenspace (θ j)

/-- 4.2 **The split decomposition.** -/
theorem IsTridiagonalSystem.isInternal_weightSpace [FiniteDimensional K V] {d : ℕ} {A B : End K V}
    {θ θs : Fin (d + 1) → K} (h : IsTridiagonalSystem A B θ θs) :
    DirectSum.IsInternal (weightSpace A B θ θs) := by
  sorry

/-- 4.3 **The shape** is the same for both decompositions, symmetric and unimodal. -/
theorem IsTridiagonalSystem.finrank_eigenspace [FiniteDimensional K V] {d : ℕ} {A B : End K V}
    {θ θs : Fin (d + 1) → K} (h : IsTridiagonalSystem A B θ θs) :
    (∀ i, finrank K (A.eigenspace (θ i)) = finrank K (B.eigenspace (θs i))) ∧
      (∀ i, finrank K (A.eigenspace (θ i)) = finrank K (A.eigenspace (θ i.rev))) ∧
      ∀ i j : Fin (d + 1), i ≤ j → (i : ℕ) + j ≤ d →
        finrank K (A.eigenspace (θ i)) ≤ finrank K (A.eigenspace (θ j)) := by
  sorry

/-- 4.4 **The tridiagonal relations** and the recurrences of the eigenvalues. -/
theorem IsTridiagonalSystem.exists_relations [FiniteDimensional K V] {d : ℕ} {A B : End K V}
    {θ θs : Fin (d + 1) → K} (h : IsTridiagonalSystem A B θ θs) :
    ∃ β γ γs δ δs : K,
      A ^ 3 * B - (β + 1) • (A ^ 2 * B * A - A * B * A ^ 2) - B * A ^ 3 =
          γ • (A ^ 2 * B - B * A ^ 2) + δ • (A * B - B * A) ∧
        B ^ 3 * A - (β + 1) • (B ^ 2 * A * B - B * A * B ^ 2) - A * B ^ 3 =
          γs • (B ^ 2 * A - A * B ^ 2) + δs • (B * A - A * B) ∧
        (∀ i j : Fin (d + 1), (j : ℕ) = i + 1 →
          θ j ^ 2 - β * θ j * θ i + θ i ^ 2 - γ * (θ j + θ i) = δ ∧
            θs j ^ 2 - β * θs j * θs i + θs i ^ 2 - γs * (θs j + θs i) = δs) ∧
        ∀ i j k : Fin (d + 1), (j : ℕ) = i + 1 → (k : ℕ) = j + 1 →
          θ k - β * θ j + θ i = γ ∧ θs k - β * θs j + θs i = γs := by
  sorry

/-! ## Layer 5: Leonard pairs -/

/-- 5.1 A Leonard system: a tridiagonal system with one-dimensional eigenspaces. -/
structure IsLeonardSystem {d : ℕ} (A B : End K V) (θ θs : Fin (d + 1) → K) : Prop
    extends IsTridiagonalSystem A B θ θs where
  finrank_eigenspace_eq_one : ∀ i, finrank K (A.eigenspace (θ i)) = 1
  finrank_eigenspace_star_eq_one : ∀ i, finrank K (B.eigenspace (θs i)) = 1

/-- 5.2 The lower bidiagonal matrix with diagonal `θ` and subdiagonal `1`. -/
def splitA {d : ℕ} (θ : Fin (d + 1) → K) : Matrix (Fin (d + 1)) (Fin (d + 1)) K :=
  Matrix.of fun i j => if i = j then θ i else if (i : ℕ) = j + 1 then 1 else 0

/-- 5.2 The upper bidiagonal matrix with diagonal `θ*` and superdiagonal `φ`. -/
def splitB {d : ℕ} (θs : Fin (d + 1) → K) (φ : Fin d → K) :
    Matrix (Fin (d + 1)) (Fin (d + 1)) K :=
  Matrix.of fun i j => if i = j then θs i else
    if h : (j : ℕ) = i + 1 then φ ⟨i, by omega⟩ else 0

/-- 5.3 The number `ϑ_i = (∑ h ≤ i, (θ_h - θ_(d-h))) / (θ_0 - θ_d)`. -/
def vartheta {d : ℕ} (θ : Fin (d + 1) → K) (i : Fin d) : K :=
  (∑ h with h ≤ i.castSucc, (θ h - θ h.rev)) / (θ 0 - θ (Fin.last d))

/-- 5.3 A parameter array over `K` with first split sequence `φ` and second split sequence `ϕ`. -/
structure IsParameterArray {d : ℕ} (θ θs : Fin (d + 1) → K) (φ ϕ : Fin d → K) : Prop where
  injective : Function.Injective θ
  injective_star : Function.Injective θs
  first_ne_zero : ∀ i, φ i ≠ 0
  second_ne_zero : ∀ i, ϕ i ≠ 0
  first_eq : ∀ i i₀ : Fin d, (i₀ : ℕ) = 0 →
    φ i = ϕ i₀ * vartheta θ i + (θs i.succ - θs 0) * (θ i.castSucc - θ (Fin.last d))
  second_eq : ∀ i i₀ : Fin d, (i₀ : ℕ) = 0 →
    ϕ i = φ i₀ * vartheta θ i + (θs i.succ - θs 0) * (θ i.castSucc.rev - θ 0)
  exists_beta : ∃ β : K, ∀ i j k l : Fin (d + 1),
    (j : ℕ) = i + 1 → (k : ℕ) = j + 1 → (l : ℕ) = k + 1 →
      θ i - θ l = (β + 1) * (θ j - θ k) ∧ θs i - θs l = (β + 1) * (θs j - θs k)

/-- 5.3 **Classification, existence.** The split matrices of `θ, θ*, φ` form a Leonard system
exactly when `θ, θ*, φ` extend to a parameter array. -/
theorem isLeonardSystem_split_iff {d : ℕ} (θ θs : Fin (d + 1) → K) (φ : Fin d → K) :
    IsLeonardSystem (splitA θ).mulVecLin (splitB θs φ).mulVecLin θ θs ↔
      ∃ ϕ, IsParameterArray θ θs φ ϕ := by
  sorry

/-- 5.3 **Classification, completeness and uniqueness.** Every Leonard system is given in some
basis by the split matrices, for exactly one sequence `φ`. -/
theorem IsLeonardSystem.existsUnique_split [FiniteDimensional K V] {d : ℕ} {A B : End K V}
    {θ θs : Fin (d + 1) → K} (h : IsLeonardSystem A B θ θs) :
    ∃! φ : Fin d → K, ∃ b : Basis (Fin (d + 1)) K V,
      LinearMap.toMatrix b b A = splitA θ ∧ LinearMap.toMatrix b b B = splitB θs φ := by
  sorry

/-- 5.4 **The Askey–Wilson relations.** -/
theorem IsLeonardSystem.exists_askeyWilson [FiniteDimensional K V] {d : ℕ} {A B : End K V}
    {θ θs : Fin (d + 1) → K} (h : IsLeonardSystem A B θ θs) :
    ∃ β γ γs δ δs ω η ηs : K,
      A ^ 2 * B - β • (A * B * A) + B * A ^ 2 =
          γ • (A * B + B * A) + δ • B + γs • A ^ 2 + ω • A + ηs • 1 ∧
        B ^ 2 * A - β • (B * A * B) + A * B ^ 2 =
          γs • (A * B + B * A) + δs • A + γ • B ^ 2 + ω • B + η • 1 := by
  sorry

/-- 5.5 The value `u_i(θ_j)` of the polynomials of a parameter array. -/
def polyValue {d : ℕ} (θ θs : Fin (d + 1) → K) (φ : Fin d → K) (i j : Fin (d + 1)) : K :=
  ∑ n : Fin (d + 1), ∏ h : Fin d with h.castSucc < n,
    (θs i - θs h.castSucc) * (θ j - θ h.castSucc) / φ h

/-- 5.5 **Orthogonality** of the polynomials of a parameter array and of their duals. -/
theorem IsParameterArray.orthogonality {d : ℕ} {θ θs : Fin (d + 1) → K} {φ ϕ : Fin d → K}
    (h : IsParameterArray θ θs φ ϕ) :
    ∃ (k m : Fin (d + 1) → K) (ν : K), k 0 = 1 ∧ m 0 = 1 ∧ ν ≠ 0 ∧
      (∀ i, k i ≠ 0) ∧ (∀ i, m i ≠ 0) ∧
      (∀ j l, ∑ i, k i * polyValue θ θs φ i j * polyValue θ θs φ i l =
        if j = l then ν / m j else 0) ∧
      ∀ i l, ∑ j, m j * polyValue θ θs φ i j * polyValue θ θs φ l j =
        if i = l then ν / k i else 0 := by
  sorry

end Tridiagonal

/-! ## Layer 6: metric and cometric schemes -/

/-- 6.1 The scheme is metric for its class `1` and the given order of the classes. -/
def IsMetricOrder (rel : X → X → Fin (d + 1)) : Prop :=
  (∀ j k : Fin (d + 1), (j : ℕ) + 1 < k → inter rel 1 j k = 0) ∧
    ∀ j k : Fin (d + 1), (k : ℕ) = j + 1 → inter rel 1 j k ≠ 0

/-- 6.1 The scheme is cometric for the given order of the idempotents. -/
def IsCometricOrder (E : Fin (d + 1) → Matrix X X ℂ) : Prop :=
  (∀ j k : Fin (d + 1), (j : ℕ) + 1 < k → krein E 1 j k = 0) ∧
    ∀ j k : Fin (d + 1), (k : ℕ) = j + 1 → krein E 1 j k ≠ 0

/-- 6.1 **Irreducible modules are tridiagonal pairs.** On an irreducible module of the Terwilliger
algebra of a symmetric metric and cometric scheme, `A_1` and `A*_1` form a tridiagonal system whose
eigenvalues are consecutive entries of the first columns of `P` and `Q`. -/
theorem exists_isTridiagonalSystem_restrict {rel : X → X → Fin (d + 1)} (h : IsCommScheme rel)
    (hs : ∀ x y, rel x y = rel y x) {E : Fin (d + 1) → Matrix X X ℂ}
    (hE : IsPrimitiveFamily rel E) (hP : IsMetricOrder rel) (hQ : IsCometricOrder E) (x₀ : X)
    (W : Submodule ℂ (X → ℂ)) (hW : W ≠ ⊥)
    (hinv : ∀ M ∈ terwilliger rel x₀, ∀ v ∈ W, M *ᵥ v ∈ W)
    (hirr : ∀ W' ≤ W, (∀ M ∈ terwilliger rel x₀, ∀ v ∈ W', M *ᵥ v ∈ W') → W' = ⊥ ∨ W' = W)
    (hA : ∀ v ∈ W, (adj rel 1).mulVecLin v ∈ W)
    (hB : ∀ v ∈ W, (dualAdj E x₀ 1).mulVecLin v ∈ W) :
    ∃ (n r t : ℕ) (hr : r + n ≤ d) (ht : t + n ≤ d),
      IsTridiagonalSystem ((adj rel 1).mulVecLin.restrict hA)
        ((dualAdj E x₀ 1).mulVecLin.restrict hB)
        (fun i : Fin (n + 1) => eigP rel E ⟨t + i, by omega⟩ 1)
        (fun i : Fin (n + 1) => eigQ rel E ⟨r + i, by omega⟩ 1) := by
  sorry

/-- 6.2 **Leonard's theorem.** The first columns of `P` and `Q` of a symmetric metric and cometric
scheme are the eigenvalue sequences of a parameter array, and all entries of `P` and `Q` are the
values of its polynomials. -/
theorem exists_isParameterArray {rel : X → X → Fin (d + 1)} (h : IsCommScheme rel)
    (hs : ∀ x y, rel x y = rel y x) {E : Fin (d + 1) → Matrix X X ℂ}
    (hE : IsPrimitiveFamily rel E) (hP : IsMetricOrder rel) (hQ : IsCometricOrder E) :
    ∃ φ ϕ : Fin d → ℂ,
      IsParameterArray (fun i => eigP rel E i 1) (fun i => eigQ rel E i 1) φ ϕ ∧
        ∀ i j, eigP rel E j i / val rel i =
            polyValue (fun i => eigP rel E i 1) (fun i => eigQ rel E i 1) φ i j ∧
          eigQ rel E i j / (E j).trace =
            polyValue (fun i => eigP rel E i 1) (fun i => eigQ rel E i 1) φ i j := by
  sorry

/-- 6.3 The representation graph of `E_e`: two indices are joined when `q^k_ej ≠ 0`. -/
def reprGraph (E : Fin (d + 1) → Matrix X X ℂ) (e : Fin (d + 1)) : SimpleGraph (Fin (d + 1)) :=
  SimpleGraph.fromRel fun j k => krein E e j k ≠ 0

/-- 6.3 The balanced set condition for `F` and the classes `i, j`: for distinct `x, y`, the
difference of the sums of the columns `F z` over the two sets is a multiple of `F x - F y`. -/
def IsBalancedFor (rel : X → X → Fin (d + 1)) (F : Matrix X X ℂ) (i j : Fin (d + 1)) : Prop :=
  ∀ x y, x ≠ y → ∃ a : ℂ,
    ∑ z with rel x z = i ∧ rel y z = j, F.col z - ∑ z with rel x z = j ∧ rel y z = i, F.col z =
      a • (F.col x - F.col y)

/-- 6.3 **Terwilliger's balanced set theorem.** -/
theorem isTree_reprGraph_iff_balanced {rel : X → X → Fin (d + 1)} (h : IsCommScheme rel)
    (hs : ∀ x y, rel x y = rel y x) {E : Fin (d + 1) → Matrix X X ℂ}
    (hE : IsPrimitiveFamily rel E) (e : Fin (d + 1))
    (hnd : ∀ i, i ≠ 0 → eigQ rel E i e ≠ eigQ rel E 0 e) :
    (reprGraph E e).IsTree ↔ ∀ i j, IsBalancedFor rel (E e) i j := by
  sorry

/-- 6.4 **Terwilliger's characterization of cometric distance-regular graphs.** -/
theorem exists_isCometricOrder_of_balanced {rel : X → X → Fin (d + 1)} (h : IsCommScheme rel)
    (hs : ∀ x y, rel x y = rel y x) (hd : 3 ≤ d) (hP : IsMetricOrder rel)
    {E : Fin (d + 1) → Matrix X X ℂ} (hE : IsPrimitiveFamily rel E) (e : Fin (d + 1))
    (hnd : ∀ i, i ≠ 0 → eigQ rel E i e ≠ eigQ rel E 0 e)
    (hb : ∀ i j : Fin (d + 1), (i : ℕ) = 1 → (j : ℕ) = 2 → IsBalancedFor rel (E e) i j) :
    ∃ σ : Equiv.Perm (Fin (d + 1)), σ 0 = 0 ∧ σ 1 = e ∧ IsCometricOrder fun i => E (σ i) := by
  sorry

/-! ## Layer 7: designs relative to a point and designs on the sphere -/

/-- 7.1 `χ` is a `t`-design: `E_j χ = 0` for `1 ≤ j ≤ t`. -/
def IsWeightedDesign (E : Fin (d + 1) → Matrix X X ℂ) (t : ℕ) (χ : X → ℂ) : Prop :=
  ∀ j : Fin (d + 1), 1 ≤ (j : ℕ) → (j : ℕ) ≤ t → E j *ᵥ χ = 0

/-- 7.1 `χ` is a `t`-design relative to `x₀`: `E_j χ` is a multiple of `E_j x₀`, `1 ≤ j ≤ t`. -/
def IsRelativeDesign (E : Fin (d + 1) → Matrix X X ℂ) (x₀ : X) (t : ℕ) (χ : X → ℂ) : Prop :=
  ∀ j : Fin (d + 1), 1 ≤ (j : ℕ) → (j : ℕ) ≤ t → ∃ a : ℂ, E j *ᵥ χ = a • (E j).col x₀

/-- 7.2 **Delsarte's Assmus–Mattson theorem.** If a `τ`-design `χ` meets `s ≥ 1` nondiagonal
classes from `x₀`, its part in each class is a relative `(τ + 1 - s)`-design. -/
theorem isRelativeDesign_restrict {rel : X → X → Fin (d + 1)} (h : IsCommScheme rel)
    (hs : ∀ x y, rel x y = rel y x) {E : Fin (d + 1) → Matrix X X ℂ}
    (hE : IsPrimitiveFamily rel E) (hQ : IsCometricOrder E) (x₀ : X) {τ t : ℕ} {χ : X → ℂ}
    (hχ : IsWeightedDesign E τ χ)
    (ht : t + #{i | i ≠ 0 ∧ dualIdem rel x₀ i *ᵥ χ ≠ 0} ≤ τ + 1)
    (hpos : ∃ i, i ≠ 0 ∧ dualIdem rel x₀ i *ᵥ χ ≠ 0) (i : Fin (d + 1)) :
    IsRelativeDesign E x₀ t (dualIdem rel x₀ i *ᵥ χ) := by
  sorry

open scoped Classical in
/-- 7.3 The supports of the words of weight `m` of a binary code. -/
def supportsOfWeight {n : ℕ} (C : Submodule (ZMod 2) (Fin n → ZMod 2)) (m : ℕ) :
    Finset (Finset (Fin n)) :=
  {S | #S = m ∧ (fun i => if i ∈ S then (1 : ZMod 2) else 0) ∈ C}

/-- 7.3 A family of sets is a `t`-design when every `t`-set lies in the same number of members. -/
def IsSetDesign {n : ℕ} (t : ℕ) (𝓑 : Finset (Finset (Fin n))) : Prop :=
  ∃ c : ℕ, ∀ T : Finset (Fin n), #T = t → #{B ∈ 𝓑 | T ⊆ B} = c

open scoped Classical in
/-- 7.3 **The Assmus–Mattson theorem**, binary case. If every nonzero word of `C` has weight at
least `δ`, `t < δ`, and the words of the dual code `D` have at most `δ - t` weights in `[1, n - t]`,
then the supports of each weight in `C` and in `D` form `t`-designs. -/
theorem assmus_mattson {n t δ : ℕ} (C D : Submodule (ZMod 2) (Fin n → ZMod 2))
    (hD : ∀ y, y ∈ D ↔ ∀ x ∈ C, x ⬝ᵥ y = 0) (hδ : ∀ x ∈ C, x ≠ 0 → δ ≤ hammingNorm x)
    (ht : t < δ)
    (hw : #{w ∈ Finset.Icc 1 (n - t) | ∃ y ∈ D, hammingNorm y = w} ≤ δ - t) (m : ℕ) :
    IsSetDesign t (supportsOfWeight C m) ∧ IsSetDesign t (supportsOfWeight D m) := by
  sorry

section Sphere

open MeasureTheory

variable {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F] [FiniteDimensional ℝ F]
  [MeasurableSpace F] [BorelSpace F]

/-- 7.4 (copied from LatticePackingsAndPerfectForms 5.1) Polynomial functions of degree `≤ t`. -/
def polynomialsOfDegreeLE (F : Type*) [NormedAddCommGroup F] [InnerProductSpace ℝ F] (t : ℕ) :
    Submodule ℝ (F → ℝ) :=
  Submodule.span ℝ {f | ∃ (a : F) (k : ℕ), k ≤ t ∧ f = fun x => inner ℝ a x ^ k}

/-- 7.4 (copied from LatticePackingsAndPerfectForms 5.1) Spherical `t`-designs of radius `r`. -/
def IsSphericalDesign (t : ℕ) (Y : Finset F) (r : ℝ) : Prop :=
  Y.Nonempty ∧ (∀ x ∈ Y, ‖x‖ = r) ∧
    ∀ f ∈ polynomialsOfDegreeLE F t,
      (∑ x ∈ Y, f x) / Y.card =
        (∫ y, f (r • Subtype.val y) ∂((volume : Measure F).toSphere)) /
          ((volume : Measure F).toSphere).real Set.univ

open scoped Classical in
/-- 7.4 **The scheme of a spherical design with few distances** (Delsarte–Goethals–Seidel). If the
inner products of a spherical `t`-design `Y` are the `s + 1` distinct numbers `α_0 = 1, …, α_s`,
each attained, and `2s ≤ t + 2`, then `Y` with the classes given by the inner product is a
cometric scheme whose idempotent `E_1` is `(dim F / |Y|)` times the Gram matrix. -/
theorem isCometric_of_isSphericalDesign {t s : ℕ} {Y : Finset F} (hY : IsSphericalDesign t Y 1)
    (hs : 1 ≤ s) (hst : 2 * s ≤ t + 2) (α : Fin (s + 1) → ℝ) (hα : Function.Injective α)
    (hα0 : α 0 = 1) (rel : Y → Y → Fin (s + 1)) (hrel : ∀ x y, α (rel x y) = inner ℝ x.1 y.1)
    (hsurj : ∀ i, ∃ x y, rel x y = i) :
    IsCommScheme rel ∧ ∃ E, IsPrimitiveFamily rel E ∧ IsCometricOrder E ∧
      (2 ≤ s → E 1 = Matrix.of fun x y : Y =>
        ((finrank ℝ F : ℝ) / #Y * inner ℝ x.1 y.1 : ℂ)) := by
  sorry

end Sphere

end TauCetiRoadmap.CommutativeSchemesAndTerwilligerAlgebras
