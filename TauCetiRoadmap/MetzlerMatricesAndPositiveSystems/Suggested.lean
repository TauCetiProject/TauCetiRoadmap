import Mathlib
import TauCeti.Combinatorics.Quiver.StronglyConnectedComponent

/-!
# Metzler matrices and positive systems: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need; every definition has a real body.

The headlines are the Perron–Frobenius theorem for Metzler matrices, the Metzler–Hurwitz theorem
(seven equivalent forms of stability), its discrete-time counterpart for nonnegative matrices,
the Schur-complement and leading-minor tests, the positivity criterion for linear systems with
inputs, the domination of the transfer matrix of a positive system by its value at zero, the
Kamke–Müller comparison theorem, and the theorem on traps of compartmental matrices: such a
matrix is Hurwitz exactly when every compartment drains to one with outflow, and otherwise `0` is
a semisimple eigenvalue whose multiplicity is the number of simple traps.

Matrices are real square matrices on a finite index type, possibly empty. Vectors are functions
`n → ℝ` with the pointwise order; `M *ᵥ x` is the column vector `M x` and `w ᵥ* M` the row vector
`wᵀ M`. Stability is that of LinearSystemsAndControl 5.1: every complex eigenvalue of the
complexified matrix has negative real part (Hurwitz) or modulus less than one (Schur stable).
-/

noncomputable section

open Matrix Filter Topology

namespace TauCetiRoadmap.MetzlerMatricesAndPositiveSystems

/-! ## Definitions copied from other roadmaps -/

section FromContinuousTimeMarkovChains

variable {S : Type*} [Fintype S] [DecidableEq S]

/-- 1.1 A real square matrix is **Metzler** when its off-diagonal entries are nonnegative.
(Copied verbatim from ContinuousTimeMarkovChains 1.1.) -/
def IsMetzler {S : Type*} (B : Matrix S S ℝ) : Prop :=
  ∀ i j, i ≠ j → 0 ≤ B i j

/-- 1.1 State `i` **leads to** state `j` for the matrix `B` when `j` is reached from `i` by a
finite chain of steps `a → b` with `a ≠ b` and `0 < B a b`; every state leads to itself.
(Copied verbatim from ContinuousTimeMarkovChains 1.1.) -/
def LeadsTo {S : Type*} (B : Matrix S S ℝ) (i j : S) : Prop :=
  Relation.ReflTransGen (fun a b => a ≠ b ∧ 0 < B a b) i j

/-- 1.1 A matrix is an **irreducible generator** when every state leads to every state.
(Copied verbatim from ContinuousTimeMarkovChains 1.1.) -/
def IsIrreducibleGenerator {S : Type*} (B : Matrix S S ℝ) : Prop :=
  ∀ i j, LeadsTo B i j

end FromContinuousTimeMarkovChains

section FromLinearSystemsAndControl

variable {K : Type*} [Field K] {n m p : Type*} [Fintype n] [DecidableEq n] [Fintype m]
  [Fintype p]

/-- 2.1 `A` is Hurwitz when every complex eigenvalue of `A` has negative real part.
(Copied verbatim from LinearSystemsAndControl 5.1.) -/
def IsHurwitz (A : Matrix n n ℝ) : Prop :=
  ∀ μ ∈ spectrum ℂ (A.map (algebraMap ℝ ℂ)), μ.re < 0

/-- 2.3 `A` is Schur stable when every complex eigenvalue of `A` has modulus less than one.
(Copied verbatim from LinearSystemsAndControl 5.1.) -/
def IsSchurStable (A : Matrix n n ℝ) : Prop :=
  ∀ μ ∈ spectrum ℂ (A.map (algebraMap ℝ ℂ)), ‖μ‖ < 1

end FromLinearSystemsAndControl

section FromReducibleNonnegativeMatrices

variable {n : Type*} [Fintype n] [DecidableEq n]

/-- 5.1 The classes of `A`: the strongly connected components of the quiver of positive
entries `Matrix.toQuiver A`. (Copied verbatim from ReducibleNonnegativeMatrices, Conventions.) -/
def Class (A : Matrix n n ℝ) : Type _ :=
  @Quiver.StronglyConnectedComponent n A.toQuiver

/-- 5.1 The reachability order on the classes: `C ≤ D` when a vertex of `C` has a path
of positive entries to a vertex of `D` (Tau Ceti's order on strongly connected components).
(Copied verbatim from ReducibleNonnegativeMatrices, Conventions.) -/
instance (A : Matrix n n ℝ) : PartialOrder (Class A) :=
  @Quiver.StronglyConnectedComponent.instPartialOrder n A.toQuiver

/-- 5.1 The class of the index `i`. (Copied verbatim from ReducibleNonnegativeMatrices,
Conventions.) -/
def classOf (A : Matrix n n ℝ) (i : n) : Class A :=
  @Quiver.StronglyConnectedComponent.mk n A.toQuiver i

end FromReducibleNonnegativeMatrices

variable {n : Type*} [Fintype n] [DecidableEq n]

/-! ## Layer 1: the Perron–Frobenius theorem for Metzler matrices -/

/-- 1.1 **Perron–Frobenius for Metzler matrices.** A Metzler matrix on a nonempty index type has
a real eigenvalue `r` with a nonzero nonnegative right eigenvector and a nonzero nonnegative left
eigenvector, and every other complex eigenvalue has real part less than `r`. -/
theorem IsMetzler.exists_dominant_eigenvalue [Nonempty n] {M : Matrix n n ℝ}
    (hM : IsMetzler M) :
    ∃ r : ℝ, (∃ v : n → ℝ, 0 ≤ v ∧ v ≠ 0 ∧ M *ᵥ v = r • v) ∧
      (∃ w : n → ℝ, 0 ≤ w ∧ w ≠ 0 ∧ w ᵥ* M = r • w) ∧
      ∀ μ ∈ spectrum ℂ (M.map (algebraMap ℝ ℂ)), μ ≠ (r : ℂ) → μ.re < r := by
  sorry

/-- 1.2 **Perron–Frobenius for irreducible Metzler matrices.** If every index leads to every
index, the dominant eigenvalue `r` is a simple root of the characteristic polynomial, it has
right and left eigenvectors with positive entries, and every nonzero nonnegative eigenvector,
for any real eigenvalue, belongs to `r` and is a positive multiple of the right one. -/
theorem IsMetzler.exists_perron_of_isIrreducibleGenerator [Nonempty n] {M : Matrix n n ℝ}
    (hM : IsMetzler M) (hirr : IsIrreducibleGenerator M) :
    ∃ r : ℝ, ∃ v w : n → ℝ, (∀ i, 0 < v i) ∧ (∀ i, 0 < w i) ∧ M *ᵥ v = r • v ∧
      w ᵥ* M = r • w ∧ M.charpoly.rootMultiplicity r = 1 ∧
      ∀ (μ : ℝ) (x : n → ℝ), 0 ≤ x → x ≠ 0 → M *ᵥ x = μ • x →
        μ = r ∧ ∃ c : ℝ, 0 < c ∧ x = c • v := by
  sorry

/-! ## Layer 2: stability of Metzler and nonnegative matrices -/

/-- 2.1 **The Metzler–Hurwitz theorem.** For a Metzler matrix `M` the following are equivalent:
`M` is Hurwitz; `M` is invertible with `-M⁻¹ ≥ 0`; for every `b ≥ 0` there is exactly one
`x ≥ 0` with `M x + b = 0`; some `ξ > 0` has `M ξ < 0`; some `η > 0` has `ηᵀ M < 0`; some
positive diagonal `P` makes `Mᵀ P + P M` negative definite; for every nonzero `ζ ≥ 0` some
entry of `M ζ` is negative. -/
theorem IsMetzler.tfae_isHurwitz {M : Matrix n n ℝ} (hM : IsMetzler M) :
    List.TFAE [IsHurwitz M,
      IsUnit M ∧ ∀ i j, 0 ≤ (-M⁻¹) i j,
      ∀ b : n → ℝ, 0 ≤ b → ∃! x : n → ℝ, 0 ≤ x ∧ M *ᵥ x + b = 0,
      ∃ ξ : n → ℝ, (∀ i, 0 < ξ i) ∧ ∀ i, (M *ᵥ ξ) i < 0,
      ∃ η : n → ℝ, (∀ i, 0 < η i) ∧ ∀ i, (η ᵥ* M) i < 0,
      ∃ d : n → ℝ, (∀ i, 0 < d i) ∧ (-(Mᵀ * diagonal d + diagonal d * M)).PosDef,
      ∀ ζ : n → ℝ, 0 ≤ ζ → ζ ≠ 0 → ∃ i, (M *ᵥ ζ) i < 0] := by
  sorry

/-- 2.2 **The sign pattern of `-M⁻¹`.** For a Hurwitz Metzler matrix `M`, the entry `(i, j)` of
`-M⁻¹` is positive exactly when `i` leads to `j` for `M`, and zero otherwise. -/
theorem IsMetzler.neg_inv_apply_pos_iff {M : Matrix n n ℝ} (hM : IsMetzler M)
    (hH : IsHurwitz M) (i j : n) :
    0 < (-M⁻¹) i j ↔ LeadsTo M i j := by
  sorry

/-- 2.3 **Stability of nonnegative matrices.** For an entrywise nonnegative `A` the following are
equivalent: `A` is Schur stable; some `ξ > 0` has `A ξ < ξ`; some `η > 0` has `ηᵀ A < ηᵀ`; some
positive diagonal `P` makes `P - Aᵀ P A` positive definite. -/
theorem tfae_isSchurStable_of_nonneg {A : Matrix n n ℝ} (hA : ∀ i j, 0 ≤ A i j) :
    List.TFAE [IsSchurStable A,
      ∃ ξ : n → ℝ, (∀ i, 0 < ξ i) ∧ ∀ i, (A *ᵥ ξ) i < ξ i,
      ∃ η : n → ℝ, (∀ i, 0 < η i) ∧ ∀ i, (η ᵥ* A) i < η i,
      ∃ d : n → ℝ, (∀ i, 0 < d i) ∧ (diagonal d - Aᵀ * diagonal d * A).PosDef] := by
  sorry

/-- 2.4 **The Schur-complement test.** A Metzler block matrix `[[A, B], [C, D]]` is Hurwitz
exactly when `D` is Hurwitz and so is the Schur complement `A - B D⁻¹ C`. -/
theorem isHurwitz_fromBlocks_iff {m p : Type*} [Fintype m] [DecidableEq m] [Fintype p]
    [DecidableEq p] {A : Matrix m m ℝ} {B : Matrix m p ℝ} {C : Matrix p m ℝ} {D : Matrix p p ℝ}
    (hM : IsMetzler (fromBlocks A B C D)) :
    IsHurwitz (fromBlocks A B C D) ↔ IsHurwitz D ∧ IsHurwitz (A - B * D⁻¹ * C) := by
  sorry

/-- 2.5 **The leading-minor test.** A Metzler matrix of size `k` is Hurwitz exactly when every
leading principal minor of `-M` is positive. -/
theorem IsMetzler.isHurwitz_iff_leadingMinors_pos {k : ℕ} {M : Matrix (Fin k) (Fin k) ℝ}
    (hM : IsMetzler M) :
    IsHurwitz M ↔
      ∀ (j : ℕ) (hj : j ≤ k), 0 < ((-M).submatrix (Fin.castLE hj) (Fin.castLE hj)).det := by
  sorry

/-! ## Layer 3: positive linear systems -/

/-- 3.1 **Positive linear systems.** Every solution on `[0, ∞)` of `x' = M x + B u` with a
continuous nonnegative input `u` and a nonnegative initial state stays nonnegative, if and only
if `M` is Metzler and `B` is entrywise nonnegative. -/
theorem forall_nonneg_solution_iff {m : Type*} [Fintype m] (M : Matrix n n ℝ)
    (B : Matrix n m ℝ) :
    (∀ (u : ℝ → m → ℝ) (x : ℝ → n → ℝ), Continuous u → (∀ t, 0 ≤ t → 0 ≤ u t) → 0 ≤ x 0 →
        (∀ t, 0 ≤ t → HasDerivWithinAt x (M *ᵥ x t + B *ᵥ u t) (Set.Ici 0) t) →
        ∀ t, 0 ≤ t → 0 ≤ x t) ↔
      IsMetzler M ∧ ∀ i k, 0 ≤ B i k := by
  sorry

/-- 3.2 **Positive systems are dominated at zero frequency.** Let `A` be a Hurwitz Metzler
matrix and `B`, `C`, `D` entrywise nonnegative. For every complex `s` with `Re s ≥ 0` the matrix
`s - A` is invertible, and every entry of the transfer matrix `C (s - A)⁻¹ B + D` has modulus at
most the corresponding entry of its value `C (-A⁻¹) B + D` at `s = 0`. -/
theorem norm_transfer_apply_le {m p : Type*} [Fintype m] [Fintype p] {A : Matrix n n ℝ}
    (hA : IsMetzler A) (hH : IsHurwitz A) {B : Matrix n m ℝ} {C : Matrix p n ℝ}
    {D : Matrix p m ℝ} (hB : ∀ i k, 0 ≤ B i k) (hC : ∀ i k, 0 ≤ C i k) (hD : ∀ i k, 0 ≤ D i k)
    {s : ℂ} (hs : 0 ≤ s.re) :
    IsUnit (s • (1 : Matrix n n ℂ) - A.map (algebraMap ℝ ℂ)) ∧
      ∀ i k, ‖(C.map (algebraMap ℝ ℂ) * (s • (1 : Matrix n n ℂ) - A.map (algebraMap ℝ ℂ))⁻¹ *
          B.map (algebraMap ℝ ℂ) + D.map (algebraMap ℝ ℂ)) i k‖ ≤
        (C * (-A⁻¹) * B + D) i k := by
  sorry

/-! ## Layer 4: the Kamke–Müller comparison theorem -/

/-- 4.1 **The Kamke–Müller comparison theorem.** Let `D` be closed under the coordinatewise
maximum, and let the time-dependent field `f t` be, for every `t ∈ [0, T)`, Lipschitz on `D` with
a constant `L` independent of `t` and quasimonotone there: `a ≤ b` with `a i = b i` gives
`f t a i ≤ f t b i`. If `x` and `y` are continuous curves in `D` on `[0, T]` with right
derivatives `x' t ≤ f t (x t)` and `f t (y t) ≤ y' t` on `[0, T)`, then `x 0 ≤ y 0` implies
`x t ≤ y t` on `[0, T]`. -/
theorem kamke_muller_comparison {D : Set (n → ℝ)} (hD : ∀ a ∈ D, ∀ b ∈ D, a ⊔ b ∈ D)
    {f : ℝ → (n → ℝ) → n → ℝ} {L : NNReal} {T : ℝ}
    (hf : ∀ t ∈ Set.Ico 0 T, LipschitzOnWith L (f t) D)
    (hq : ∀ t ∈ Set.Ico 0 T, ∀ a ∈ D, ∀ b ∈ D, a ≤ b → ∀ i, a i = b i → f t a i ≤ f t b i)
    {x y x' y' : ℝ → n → ℝ} (hx : ContinuousOn x (Set.Icc 0 T))
    (hy : ContinuousOn y (Set.Icc 0 T)) (hxD : ∀ t ∈ Set.Icc 0 T, x t ∈ D)
    (hyD : ∀ t ∈ Set.Icc 0 T, y t ∈ D)
    (hx' : ∀ t ∈ Set.Ico 0 T, HasDerivWithinAt x (x' t) (Set.Ici t) t)
    (hy' : ∀ t ∈ Set.Ico 0 T, HasDerivWithinAt y (y' t) (Set.Ici t) t)
    (hxf : ∀ t ∈ Set.Ico 0 T, x' t ≤ f t (x t)) (hyf : ∀ t ∈ Set.Ico 0 T, f t (y t) ≤ y' t)
    (h0 : x 0 ≤ y 0) :
    ∀ t ∈ Set.Icc 0 T, x t ≤ y t := by
  sorry

/-! ## Layer 5: compartmental matrices and traps -/

/-- 5.1 A **compartmental matrix**: Metzler, with every column sum nonpositive. The entry
`C i j`, `i ≠ j`, is the rate of flow from compartment `j` to compartment `i`, and
`-∑ i, C i j` is the rate of outflow from `j` to the environment. -/
def IsCompartmental (C : Matrix n n ℝ) : Prop :=
  IsMetzler C ∧ ∀ j, ∑ i, C i j ≤ 0

/-- 5.1 `C` is **outflow-connected** when from every compartment a chain of positive flows,
possibly empty, leads to a compartment with positive outflow. -/
def IsOutflowConnected (C : Matrix n n ℝ) : Prop :=
  ∀ i, ∃ k, LeadsTo Cᵀ i k ∧ ∑ l, C l k < 0

/-- 5.1 A **simple trap** of `C`: a class of the flow graph (the quiver of `Cᵀ`, with an arrow
`i ⟶ j` when there is a positive flow from `i` to `j`) from which no flow leaves and no
compartment of which has outflow. -/
def IsSimpleTrap (C : Matrix n n ℝ) (K : Class Cᵀ) : Prop :=
  IsMax K ∧ ∀ j, classOf Cᵀ j = K → ∑ i, C i j = 0

/-- 5.2 **Stability of compartmental matrices.** Every eigenvalue of a compartmental matrix is
`0` or has negative real part, and the following are equivalent: `C` is Hurwitz; `C` is
outflow-connected; every final class of the flow graph contains a compartment with outflow. -/
theorem IsCompartmental.spectrum_and_tfae {C : Matrix n n ℝ} (hC : IsCompartmental C) :
    (∀ μ ∈ spectrum ℂ (C.map (algebraMap ℝ ℂ)), μ = 0 ∨ μ.re < 0) ∧
      List.TFAE [IsHurwitz C, IsOutflowConnected C,
        ∀ K : Class Cᵀ, IsMax K → ∃ k, classOf Cᵀ k = K ∧ ∑ l, C l k < 0] := by
  sorry

/-- 5.3 **Traps.** For a compartmental matrix `C`, the eigenvalue `0` is semisimple (its
generalized eigenspace is its eigenspace) and its algebraic multiplicity is the number of simple
traps. -/
theorem IsCompartmental.rootMultiplicity_zero_eq_card_simpleTrap {C : Matrix n n ℝ}
    (hC : IsCompartmental C) :
    C.charpoly.rootMultiplicity 0 = Nat.card {K : Class Cᵀ // IsSimpleTrap C K} ∧
      Module.End.maxGenEigenspace (toLin' C) 0 = Module.End.eigenspace (toLin' C) 0 := by
  sorry

end TauCetiRoadmap.MetzlerMatricesAndPositiveSystems
