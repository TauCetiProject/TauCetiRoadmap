import TauCeti.Algebra.Module.GradedModule.Internal
import TauCeti.Algebra.Lie.GeneralLinear.HighestWeight
import Mathlib.Algebra.RingQuot
import Mathlib.FieldTheory.IsAlgClosed.Basic
import Mathlib.LinearAlgebra.TensorAlgebra.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.Data.Finset.Sort

/-!
# Lie superalgebras and their finite-dimensional representations

The roadmap is `README.md`, which is definitive. This file suggests forms for selected targets.
It is not an exhaustive checklist. Statements with `sorry` are goals.

The first part concerns general Lie superalgebras, on a space with an internal grading by `ZMod 2`.
The second and third parts describe modules of `gl(m|n)` and `osp(2|2n)` by operators on a space with a
parity involution, as in §3.2 and §3.5. Their theorems are over an algebraically closed field of
characteristic zero. Indices within each block start at zero.
-/

namespace LieSuperalgebras

/-! ## Lie superalgebras and the Poincaré–Birkhoff–Witt theorem -/

section General

variable {K L : Type*} [Field K] [AddCommGroup L] [Module K L]

/-- The sign `(-1)^(pq)` of two parities. -/
def sign (K : Type*) [Field K] (p q : ZMod 2) : K := if p = 1 ∧ q = 1 then -1 else 1

/-- A Lie superalgebra structure on a graded space (§1.1). -/
structure SuperBracket (G : TauCeti.InternalGrading K L (ZMod 2)) where
  br : L →ₗ[K] L →ₗ[K] L
  br_mem : ∀ {p q x y}, x ∈ G.piece p → y ∈ G.piece q → br x y ∈ G.piece (p + q)
  skew : ∀ {p q x y}, x ∈ G.piece p → y ∈ G.piece q → br x y = -(sign K p q • br y x)
  jacobi : ∀ {p q x y} (z : L), x ∈ G.piece p → y ∈ G.piece q →
    br x (br y z) = br (br x y) z + sign K p q • br y (br x z)

variable {G : TauCeti.InternalGrading K L (ZMod 2)}

/-- The condition on three equal odd elements in §1.1. -/
theorem SuperBracket.br_self_br_self (h3 : (3 : K) ≠ 0) (B : SuperBracket G) {q : L}
    (hq : q ∈ G.piece 1) : B.br (B.br q q) q = 0 := by
  sorry

/-- The defining relations of the enveloping algebra (§2.1). -/
inductive SuperBracket.EnvelopingRel (B : SuperBracket G) :
    TensorAlgebra K L → TensorAlgebra K L → Prop
  | of {p q x y} (hx : x ∈ G.piece p) (hy : y ∈ G.piece q) :
      B.EnvelopingRel
        (TensorAlgebra.ι K x * TensorAlgebra.ι K y -
          sign K p q • (TensorAlgebra.ι K y * TensorAlgebra.ι K x))
        (TensorAlgebra.ι K (B.br x y))

/-- The enveloping algebra (§2.1). -/
abbrev SuperBracket.Enveloping (B : SuperBracket G) : Type _ := RingQuot B.EnvelopingRel

/-- The canonical map to the enveloping algebra. -/
noncomputable def SuperBracket.ι (B : SuperBracket G) : L →ₗ[K] B.Enveloping :=
  (RingQuot.mkAlgHom K B.EnvelopingRel).toLinearMap ∘ₗ TensorAlgebra.ι K

/-- Super PBW (§2.2). The homogeneous basis is indexed by any linear order, and the exponents of odd
basis vectors are at most one. -/
theorem SuperBracket.exists_pbwBasis (h2 : (2 : K) ≠ 0) (h3 : (3 : K) ≠ 0) (B : SuperBracket G)
    {ι : Type*} [LinearOrder ι] (b : Module.Basis ι K L) (d : ι → ZMod 2)
    (hb : ∀ j, b j ∈ G.piece (d j)) :
    ∃ e : Module.Basis {k : ι →₀ ℕ // ∀ j, d j = 1 → k j ≤ 1} K B.Enveloping,
      ∀ k, e k = ((k.1.support.sort (· ≤ ·)).map fun j => B.ι (b j) ^ k.1 j).prod := by
  sorry

theorem SuperBracket.ι_injective (h2 : (2 : K) ≠ 0) (h3 : (3 : K) ≠ 0) (B : SuperBracket G) :
    Function.Injective B.ι := by
  sorry

end General

/-- A homogeneous vector for a parity involution. The value `true` means odd. -/
def Homogeneous {K V : Type*} [Field K] [AddCommGroup V] [Module K V] (P : Module.End K V) (p : Bool)
    (x : V) : Prop :=
  P x = if p then -x else x

/-! ## Modules of the general linear Lie superalgebra -/

section GeneralLinear

/-- The even indices followed by the odd ones. -/
abbrev Idx (m n : ℕ) := Fin m ⊕ Fin n

variable {K : Type*} [Field K] {m n : ℕ} {V W : Type*}
  [AddCommGroup V] [Module K V] [AddCommGroup W] [Module K W]

/-- Whether a matrix unit is odd. -/
def oddUnit (i j : Idx m n) : Bool := i.isLeft != j.isLeft

/-- A module of `gl(m|n)`, given by the images of the matrix units and the parity (§3.2). -/
structure GlAction (K : Type*) [Field K] (m n : ℕ) (V : Type*) [AddCommGroup V] [Module K V] where
  P : Module.End K V
  invol : ∀ x, P (P x) = x
  X : Idx m n → Idx m n → Module.End K V
  parity : ∀ i j x, P (X i j x) = if oddUnit i j then -X i j (P x) else X i j (P x)
  bracket : ∀ i j k l x,
    X i j (X k l x) - (if oddUnit i j && oddUnit k l then -X k l (X i j x)
                       else X k l (X i j x)) =
    (if j = k then X i l x else 0) - (if i = l then
      (if oddUnit i j && oddUnit k l then -X k j x else X k j x) else 0)

/-- Simplicity with respect to graded submodules. -/
def GlAction.Simple (A : GlAction K m n V) : Prop :=
  Nontrivial V ∧ ∀ S : Submodule K V, (∀ x ∈ S, A.P x ∈ S) →
    (∀ i j, ∀ x ∈ S, A.X i j x ∈ S) → S = ⊥ ∨ S = ⊤

/-- Existence of an even isomorphism. -/
def GlAction.Iso (A : GlAction K m n V) (B : GlAction K m n W) : Prop :=
  ∃ e : V ≃ₗ[K] W, (∀ x, e (A.P x) = B.P (e x)) ∧ ∀ i j x, e (A.X i j x) = B.X i j (e x)

/-- A highest weight vector of weight `(a | b)` and parity `p`. -/
def GlAction.Highest (A : GlAction K m n V) (a : Fin m → K) (b : Fin n → K) (p : Bool)
    (v : V) : Prop :=
  v ≠ 0 ∧ Homogeneous A.P p v ∧
    (∀ i, A.X (.inl i) (.inl i) v = a i • v) ∧
    (∀ j, A.X (.inr j) (.inr j) v = b j • v) ∧
    (∀ i j, i < j → A.X (.inl i) (.inl j) v = 0) ∧
    (∀ i j, i < j → A.X (.inr i) (.inr j) v = 0) ∧
    (∀ i j, A.X (.inl i) (.inr j) v = 0)

/-- The vectors killed by the odd raising operators, which form the highest component of a simple
module (§4.5). -/
def GlAction.top (A : GlAction K m n V) : Submodule K V :=
  ⨅ (i : Fin m) (j : Fin n), LinearMap.ker (A.X (.inl i) (.inr j))

/-- `(Λ + ρ, ε_i - δ_j)`, with both indices starting at zero (§3.6). -/
def glAtypicality (a : Fin m → K) (b : Fin n → K) (i : Fin m) (j : Fin n) : K :=
  a i + b j + m - 1 - (i : ℕ) - (j : ℕ)

variable [IsAlgClosed K] [CharZero K] (a : Fin m → K) (b : Fin n → K) (p : Bool)

/-- Existence in the classification (§4.4), with prescribed parity of the highest weight vector. -/
theorem exists_gl_simple [NeZero m] [NeZero n] (ha : TauCeti.IsGlDominantIntegral a)
    (hb : TauCeti.IsGlDominantIntegral b) :
    ∃ d : ℕ, ∃ A : GlAction K m n (Fin d → K), A.Simple ∧ ∃ v, A.Highest a b p v := by
  sorry

theorem GlAction.Simple.exists_highest [NeZero m] [NeZero n] [FiniteDimensional K V]
    {A : GlAction K m n V} (hA : A.Simple) :
    ∃ (a : Fin m → K) (b : Fin n → K) (p : Bool) (v : V),
      TauCeti.IsGlDominantIntegral a ∧ TauCeti.IsGlDominantIntegral b ∧ A.Highest a b p v := by
  sorry

theorem GlAction.Simple.iso_of_highest [NeZero m] [NeZero n] [FiniteDimensional K V]
    [FiniteDimensional K W] {A : GlAction K m n V} {B : GlAction K m n W}
    (hA : A.Simple) (hB : B.Simple) {v : V} {w : W}
    (hv : A.Highest a b p v) (hw : B.Highest a b p w) : A.Iso B := by
  sorry

/-- The simplicity criterion for Kac modules, in terms of the dimension of the simple quotient
(§5.2). -/
theorem GlAction.Simple.finrank_eq_iff [NeZero m] [NeZero n] [FiniteDimensional K V]
    {A : GlAction K m n V} (hA : A.Simple) {v : V} (hv : A.Highest a b p v) :
    Module.finrank K V = 2 ^ (m * n) * Module.finrank K A.top ↔
      ∀ i j, glAtypicality a b i j ≠ 0 := by
  sorry

end GeneralLinear

/-! ## Modules of the orthosymplectic Lie superalgebra with one hyperbolic plane -/

section Orthosymplectic

/-- The index `i` of §3.5 is `inl` of `i - 1` for `i ≤ n`, and `inr k` stands for the bar of `inl k`. -/
abbrev SpIdx (n : ℕ) := Fin n ⊕ Fin n

/-- The sign `η`. -/
def eta (K : Type*) [Field K] {n : ℕ} (i : SpIdx n) : K := if i.isLeft then 1 else -1

variable {K : Type*} [Field K] {n : ℕ} {V : Type*} [AddCommGroup V] [Module K V]

/-- A module of `osp(2|2n)`, given by operators for the generators of §3.5. -/
structure OspAction (K : Type*) [Field K] (n : ℕ) (V : Type*) [AddCommGroup V] [Module K V] where
  P : Module.End K V
  invol : ∀ x, P (P x) = x
  a : SpIdx n → SpIdx n → Module.End K V
  Ω : Module.End K V
  ψ : SpIdx n → Module.End K V
  φ : SpIdx n → Module.End K V
  a_parity : ∀ i j x, P (a i j x) = a i j (P x)
  Ω_parity : ∀ x, P (Ω x) = Ω (P x)
  ψ_parity : ∀ i x, P (ψ i x) = -ψ i (P x)
  φ_parity : ∀ i x, P (φ i x) = -φ i (P x)
  a_swap : ∀ i j x, a i j x = -((eta K i * eta K j) • a j.swap i.swap x)
  a_a : ∀ i j k l x, a i j (a k l x) - a k l (a i j x) =
    (if j = k then a i l x else 0) - (if i = l then a k j x else 0) -
      (eta K i * eta K j) • ((if k = i.swap then a j.swap l x else 0) -
        (if j.swap = l then a k i.swap x else 0))
  Ω_a : ∀ i j x, Ω (a i j x) = a i j (Ω x)
  a_ψ : ∀ i j k x, a i j (ψ k x) - ψ k (a i j x) =
    (if j = k then ψ i x else 0) - (eta K i * eta K j) • (if k = i.swap then ψ j.swap x else 0)
  a_φ : ∀ i j k x, a i j (φ k x) - φ k (a i j x) =
    -(if i = k then φ j x else 0) + (eta K i * eta K j) • (if k = j.swap then φ i.swap x else 0)
  Ω_ψ : ∀ k x, Ω (ψ k x) - ψ k (Ω x) = ψ k x
  Ω_φ : ∀ k x, Ω (φ k x) - φ k (Ω x) = -φ k x
  ψ_φ : ∀ i j x, ψ i (φ j x) + φ j (ψ i x) = a i j x - (if i = j then Ω x else 0)
  ψ_ψ : ∀ i j x, ψ i (ψ j x) + ψ j (ψ i x) = 0
  φ_φ : ∀ i j x, φ i (φ j x) + φ j (φ i x) = 0

/-- Simplicity with respect to graded submodules. -/
def OspAction.Simple (A : OspAction K n V) : Prop :=
  Nontrivial V ∧ ∀ S : Submodule K V, (∀ x ∈ S, A.P x ∈ S) → (∀ i j, ∀ x ∈ S, A.a i j x ∈ S) →
    (∀ x ∈ S, A.Ω x ∈ S) → (∀ i, ∀ x ∈ S, A.ψ i x ∈ S) → (∀ i, ∀ x ∈ S, A.φ i x ∈ S) →
    S = ⊥ ∨ S = ⊤

/-- A highest weight vector of weight `(l | w)`. The operators `a (inl i) (inr j)` belong to the roots
`ε_i + ε_j`. -/
def OspAction.Highest (A : OspAction K n V) (l : Fin n → K) (w : K) (p : Bool) (v : V) : Prop :=
  v ≠ 0 ∧ Homogeneous A.P p v ∧
    (∀ i, A.a (.inl i) (.inl i) v = l i • v) ∧ A.Ω v = w • v ∧
    (∀ i j, i < j → A.a (.inl i) (.inl j) v = 0) ∧
    (∀ i j, A.a (.inl i) (.inr j) v = 0) ∧ ∀ i, A.ψ i v = 0

/-- The vectors killed by the odd raising operators. -/
def OspAction.top (A : OspAction K n V) : Submodule K V :=
  ⨅ i : SpIdx n, LinearMap.ker (A.ψ i)

variable [IsAlgClosed K] [CharZero K]

theorem exists_osp_simple [NeZero n] (l : Fin n → ℕ) (hl : Antitone l) (w : K) (p : Bool) :
    ∃ d : ℕ, ∃ A : OspAction K n (Fin d → K), A.Simple ∧
      ∃ v, A.Highest (fun i => (l i : K)) w p v := by
  sorry

theorem OspAction.Simple.exists_highest [NeZero n] [FiniteDimensional K V] {A : OspAction K n V}
    (hA : A.Simple) :
    ∃ (l : Fin n → ℕ) (w : K) (p : Bool) (v : V),
      Antitone l ∧ A.Highest (fun i => (l i : K)) w p v := by
  sorry

/-- The simplicity criterion for Kac modules (§5.2). The two factors are
`(Λ + ρ, δ + ε_i)` and `(Λ + ρ, δ - ε_i)`. -/
theorem OspAction.Simple.finrank_eq_iff [NeZero n] [FiniteDimensional K V] {A : OspAction K n V}
    (hA : A.Simple) {l : Fin n → K} {w : K} {p : Bool} {v : V} (hv : A.Highest l w p v) :
    Module.finrank K V = 2 ^ (2 * n) * Module.finrank K A.top ↔
      ∀ i : Fin n, l i - w + 2 * n - (i : ℕ) ≠ 0 ∧ (i : ℕ) - l i - w ≠ 0 := by
  sorry

end Orthosymplectic

end LieSuperalgebras
