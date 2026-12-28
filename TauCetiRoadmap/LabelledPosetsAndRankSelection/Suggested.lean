import Mathlib
import TauCeti.Data.Finset.Inversions

/-!
# Labelled posets, P-partitions and rank selection: target signatures

These signatures are suggested forms, not an exhaustive checklist. `README.md` is the definitive
specification; discharging these statements finishes neither a layer nor the roadmap.

Stated here, against the pinned Mathlib and Tau Ceti, each with `sorry`: the translation of
`(P, γ)`-partitions from order-reversing `(P, ω)`-partitions, the complementary labelling and its
descent sets, and the dependence on cover pairs only (§1.1); the cone of a linear extension by
consecutive positions and its parametrization (§1.2);
the series in variables indexed by `P` with its expansion (§2.1); the principal specialization,
the bounded order polynomial and the Eulerian polynomial (§2.2); reciprocity, including the
order-polynomial reciprocity with the same target chain on both sides (§2.3); the natural-labelling
chain criteria (§2.4); rank-selected subposets and the subset transform of the flag vectors
(§3.1); the Boolean and subspace lattices (§§3.2–3.3).

Suppliers. Inversions are Tau Ceti's `Finset.inversions`. This file imports Mathlib and Tau Ceti
modules only, so the objects of other roadmaps are written out in a marked section with their owners
named; they are not targets of this roadmap: linear extensions, `(P, γ)`-partitions and
`(w, γ)`-partitions (SymmetricFunctions §5.2); the descent set of a word
(WordAndPermutationStatistics §1.1, `descentSet` in its `Suggested.lean`); the flag vectors
`flagF`, `flagH` (EulerianPosetsAndCdIndex §1.2, under the same names there); and the involution
`x_t ↦ x_t⁻¹` of the field of rational functions (SymbolicMethodAndCombinatorialClasses §2.4,
`invVars` with `injective_aeval_inv_X` there). The grading of the subspace lattice
(GradedPosetsAndGeometricLattices §1.4) enters §3.3 as an instance argument with the hypothesis
that the grade is the dimension.
-/

noncomputable section

open Finset Polynomial IncidenceAlgebra
open scoped Classical

namespace TauCetiRoadmap.LabelledPosetsAndRankSelection

/-! ## Supplier stand-ins (owned by other roadmaps; not targets here) -/

section Suppliers

/-- WordAndPermutationStatistics §1.1: the zero-indexed descent set of a word, the positions `j`
with `j + 1 < n` and `u (j + 1) < u j`. -/
def descents {α : Type*} [LinearOrder α] {n : ℕ} (u : Fin n → α) : Finset ℕ :=
  (range (n - 1)).filter fun j => ∃ h : j + 1 < n, u ⟨j + 1, h⟩ < u ⟨j, by omega⟩

section FlagVectors

variable (P : Type*) [PartialOrder P] [GradeMinOrder ℕ P]

/-- EulerianPosetsAndCdIndex §1.2: the flag f-vector, the number of chains of `P` whose set of
grades is `S`. -/
def flagF (S : Finset ℕ) : ℕ :=
  Nat.card {C : Finset P // IsChain (· ≤ ·) (C : Set P) ∧ C.image (grade ℕ) = S}

/-- EulerianPosetsAndCdIndex §1.2: the flag h-vector `β(S) = ∑_(T ⊆ S) (-1)^(#(S \ T)) α(T)`. -/
def flagH (S : Finset ℕ) : ℤ :=
  ∑ T ∈ S.powerset, (-1) ^ (S \ T).card * (flagF P T : ℤ)

end FlagVectors

section LabelledPosets

variable (P : Type*) [PartialOrder P] [Fintype P]

/-- SymmetricFunctions §5.2: the linear extensions of `P`, bijections `w : Fin p ≃ P` with
`w i < w j` only if `i < j`. -/
def LinExt : Type _ := {w : Fin (Fintype.card P) ≃ P // ∀ i j, w i < w j → i < j}

instance : Fintype (LinExt P) := by unfold LinExt; infer_instance

variable {P}

/-- SymmetricFunctions §5.2: a `(P, γ)`-partition is order-preserving, and strict across the pairs
`s < t` with `γ t < γ s`. -/
def IsPPartition (γ : P → ℕ) (f : P → ℕ) : Prop :=
  ∀ s t, s < t → f s ≤ f t ∧ (γ t < γ s → f s < f t)

/-- SymmetricFunctions §5.2: a `(w, γ)`-partition is a `(P, γ)`-partition for the chain
`w 0 < ⋯ < w (p - 1)`. -/
def IsCompatible (γ : P → ℕ) (w : LinExt P) (f : P → ℕ) : Prop :=
  IsPPartition (γ ∘ ⇑w.1) (f ∘ ⇑w.1)

end LabelledPosets

variable (σ K : Type*) [Field K]

/-- SymbolicMethodAndCombinatorialClasses §2.4: `x_t ↦ x_t⁻¹` on polynomials, with values in the
field of rational functions. -/
def invVarsAux : MvPolynomial σ K →ₐ[K] FractionRing (MvPolynomial σ K) :=
  MvPolynomial.aeval fun i =>
    (algebraMap (MvPolynomial σ K) (FractionRing (MvPolynomial σ K)) (MvPolynomial.X i))⁻¹

/-- SymbolicMethodAndCombinatorialClasses §2.4: the substitution is injective. -/
theorem invVarsAux_injective : Function.Injective (invVarsAux σ K) := by
  sorry

/-- SymbolicMethodAndCombinatorialClasses §2.4: the involution `F ↦ F(1/x)` of the field of
rational functions in the variables `σ`. -/
def invVars : FractionRing (MvPolynomial σ K) →ₐ[K] FractionRing (MvPolynomial σ K) :=
  IsFractionRing.liftAlgHom (invVarsAux_injective σ K)

end Suppliers

/-! ## Layer 1: labelled posets and the cones of linear extensions -/

section Labelled

variable {P : Type*} [PartialOrder P] [Fintype P]

/-- §1.1 The complementary labelling: `γ̄ t` is the number of `s` with `γ s > γ t`. -/
def complLabel (γ : P → ℕ) (t : P) : ℕ := #{s | γ t < γ s}

/-- §1.1 Translation of [EC1, Def. 3.15.1]: the order-reversing `(P, ω)`-partitions are the
`(Pᵒᵈ, ω̄)`-partitions, with the complementary labelling on the opposite poset. -/
theorem stanley_iff_isPPartition_toDual (ω : P → ℕ) (hω : Function.Injective ω) (f : P → ℕ) :
    ((∀ s t, s ≤ t → f t ≤ f s) ∧ ∀ s t, s < t → ω t < ω s → f t < f s) ↔
      IsPPartition (P := Pᵒᵈ) (fun t => complLabel ω (OrderDual.ofDual t))
        (fun t => f (OrderDual.ofDual t)) := by
  sorry

/-- §1.1 The label words of the complementary labelling have the complementary descent sets. -/
theorem descents_complLabel {γ : P → ℕ} (hγ : Function.Injective γ) (w : LinExt P) :
    descents (complLabel γ ∘ w.1) = range (Fintype.card P - 1) \ descents (γ ∘ w.1) := by
  sorry

/-- §1.1 For an injective labelling, a linear extension is determined by its label word. -/
theorem injective_labelWord {γ : P → ℕ} (hγ : Function.Injective γ) :
    Function.Injective fun w : LinExt P => γ ∘ ⇑w.1 := by
  sorry

/-- §1.1 The `(P, γ)`-partitions depend only on the cover pairs on which the labelling descends. -/
theorem isPPartition_congr {γ γ' : P → ℕ} (hγ : Function.Injective γ)
    (hγ' : Function.Injective γ') (h : ∀ s t, s ⋖ t → (γ t < γ s ↔ γ' t < γ' s)) :
    IsPPartition γ = IsPPartition γ' := by
  sorry

/-- §1.1 For a natural labelling the `(P, γ)`-partitions are the monotone maps. -/
theorem isPPartition_iff_monotone {γ : P → ℕ} (hγ : StrictMono γ) (f : P → ℕ) :
    IsPPartition γ f ↔ Monotone f := by
  sorry

/-- §1.1 For a dual natural labelling the `(P, γ)`-partitions are the strictly monotone maps. -/
theorem isPPartition_iff_strictMono {γ : P → ℕ} (hγ : StrictAnti γ) (f : P → ℕ) :
    IsPPartition γ f ↔ StrictMono f := by
  sorry

/-- §1.2 `f` is a `(w, γ)`-partition exactly when it is weakly increasing along `w`, strictly at
the descents of the label word. -/
theorem isCompatible_iff_succ (γ : P → ℕ) (w : LinExt P) (f : P → ℕ) :
    IsCompatible γ w f ↔ ∀ (i : ℕ) (h : i + 1 < Fintype.card P),
      f (w.1 ⟨i, by omega⟩) ≤ f (w.1 ⟨i + 1, h⟩) ∧
        (γ (w.1 ⟨i + 1, h⟩) < γ (w.1 ⟨i, by omega⟩) →
          f (w.1 ⟨i, by omega⟩) < f (w.1 ⟨i + 1, h⟩)) := by
  sorry

/-- §1.2 The parametrization of a cone by `ℕ^p`. -/
theorem exists_equiv_isCompatible (γ : P → ℕ) (w : LinExt P) :
    ∃ e : (Fin (Fintype.card P) → ℕ) ≃ {f : P → ℕ // IsCompatible γ w f},
      ∀ a k, (e a).1 (w.1 k) =
        #{j ∈ descents (γ ∘ w.1) | j < k.val} + ∑ i ∈ univ.filter (· ≤ k), a i := by
  sorry

end Labelled

/-! ## Layer 2: generating functions -/

section GeneratingFunctions

variable {P : Type*} [PartialOrder P] [Fintype P] (γ : P → ℕ)

/-- §2.1 `F_(P,γ) = ∑_f x^f` over the `(P, γ)`-partitions, in variables indexed by `P`. -/
def pPartitionGF (R : Type*) [CommSemiring R] : MvPowerSeries P R :=
  fun d => if IsPPartition γ ⇑d then 1 else 0

/-- §2.1 The series of the `(w, γ)`-partitions of the chain `w`. -/
def coneGF (R : Type*) [CommSemiring R] (w : LinExt P) : MvPowerSeries P R :=
  fun d => if IsCompatible γ w ⇑d then 1 else 0

/-- §2.1 The suffix monomial `s_i = x_(w i) x_(w (i+1)) ⋯ x_(w (p-1))`. -/
def suffixMonomial (R : Type*) [CommSemiring R] (w : LinExt P) (i : ℕ) : MvPolynomial P R :=
  ∏ k : Fin (Fintype.card P) with i ≤ k.val, MvPolynomial.X (w.1 k)

/-- §2.1 `N_w = ∏_(j ∈ Des(γ ∘ w)) s_(j+1)`. -/
def extNum (R : Type*) [CommSemiring R] (w : LinExt P) : MvPolynomial P R :=
  ∏ j ∈ descents (γ ∘ w.1), suffixMonomial R w (j + 1)

/-- §2.1 `D_w = ∏_(i < p) (1 - s_i)`. -/
def extDen (R : Type*) [CommRing R] (w : LinExt P) : MvPolynomial P R :=
  ∏ i : Fin (Fintype.card P), (1 - suffixMonomial R w i)

/-- §2.1, [EC1, Lemma 3.15.4]: `F_w · D_w = N_w`. -/
theorem coneGF_mul_extDen (R : Type*) [CommRing R] (w : LinExt P) :
    coneGF γ R w * (extDen R w : MvPowerSeries P R) = (extNum γ R w : MvPowerSeries P R) := by
  sorry

/-- §2.1, [EC1, Thm. 3.15.5], denominators cleared. -/
theorem pPartitionGF_mul_prod_extDen (hγ : Function.Injective γ) (R : Type*) [CommRing R] :
    pPartitionGF γ R * ∏ w : LinExt P, (extDen R w : MvPowerSeries P R) =
      ∑ w : LinExt P, (extNum γ R w : MvPowerSeries P R) *
        ∏ w' ∈ univ.erase w, (extDen R w' : MvPowerSeries P R) := by
  sorry

/-- §2.2 The number `a(n)` of `(P, γ)`-partitions with values summing to `n`. -/
def pPartitionCount (n : ℕ) : ℕ :=
  #{f ∈ Fintype.piFinset fun _ : P => range (n + 1) | IsPPartition γ f ∧ ∑ t, f t = n}

/-- §2.2 The comajor index `∑_(j ∈ Des u) (n - 1 - j)` of a word of length `n`. -/
def comaj {α : Type*} [LinearOrder α] {n : ℕ} (u : Fin n → α) : ℕ :=
  ∑ j ∈ descents u, (n - 1 - j)

/-- §2.2 `W_(P,γ) = ∑_w x^comaj(γ ∘ w)`. -/
def comajPoly : ℤ[X] := ∑ w : LinExt P, X ^ comaj (γ ∘ w.1)

/-- §2.2, [EC1, Thm. 3.15.7] in this convention: `G_(P,γ) ∏_(i=1)^p (1 - x^i) = W_(P,γ)`. -/
theorem pPartitionSeries_mul_prod (hγ : Function.Injective γ) :
    PowerSeries.mk (fun n => (pPartitionCount γ n : ℤ)) *
        ∏ i ∈ range (Fintype.card P), (1 - PowerSeries.X ^ (i + 1)) =
      (comajPoly γ : PowerSeries ℤ) := by
  sorry

/-- §2.2 `Ω_(P,γ)(m)`: the `(P, γ)`-partitions with values in `{0, …, m - 1}`. -/
def orderCount (m : ℕ) : ℕ :=
  #{f ∈ Fintype.piFinset fun _ : P => range m | IsPPartition γ f}

/-- §2.2 `e_(P,γ)(s)`: the `(P, γ)`-partitions with image exactly `{0, …, s - 1}`. -/
def surjCount (s : ℕ) : ℕ :=
  #{f ∈ Fintype.piFinset fun _ : P => range s | IsPPartition γ f ∧ ∀ i < s, ∃ t, f t = i}

/-- §2.2 The order polynomial `Ω_(P,γ)(x) = ∑_s e_(P,γ)(s) (x choose s)`. -/
def orderPoly : ℚ[X] :=
  ∑ s ∈ range (Fintype.card P + 1), (surjCount γ s : ℚ[X]) * Ring.choose (X : ℚ[X]) s

/-- §2.2 The order polynomial takes the value `Ω_(P,γ)(m)` at every natural `m`. -/
theorem orderPoly_eval_natCast (m : ℕ) : (orderPoly γ).eval (m : ℚ) = orderCount γ m := by
  sorry

/-- §2.2 For a natural labelling, `Ω_(P,γ)(m)` counts the order-preserving maps `P → Fin m`. -/
theorem orderCount_of_strictMono {γ : P → ℕ} (hγ : StrictMono γ) (m : ℕ) :
    orderCount γ m = Nat.card (P →o Fin m) := by
  sorry

/-- §2.2 The `(P, γ)`-Eulerian polynomial `A_(P,γ) = ∑_w x^(1 + des(γ ∘ w))`. -/
def eulerianPoly : ℤ[X] := ∑ w : LinExt P, X ^ (1 + #(descents (γ ∘ w.1)))

/-- §2.2, [EC1, Thm. 3.15.8], for `p ≥ 1`. -/
theorem orderSeries_mul (hγ : Function.Injective γ) (hp : 1 ≤ Fintype.card P) :
    PowerSeries.mk (fun m => (orderCount γ m : ℤ)) * (1 - PowerSeries.X) ^ (Fintype.card P + 1) =
      (eulerianPoly γ : PowerSeries ℤ) := by
  sorry

/-- §2.3 The rational function `∑_w N_w / D_w` in the field of rational functions over `ℚ` in
the variables `P`. -/
def ratGF : FractionRing (MvPolynomial P ℚ) :=
  ∑ w : LinExt P, algebraMap (MvPolynomial P ℚ) (FractionRing (MvPolynomial P ℚ)) (extNum γ ℚ w) /
    algebraMap (MvPolynomial P ℚ) (FractionRing (MvPolynomial P ℚ)) (extDen ℚ w)

/-- §2.3, [EC1, Thm. 3.15.10]: `x_P F_(P,γ̄)(x) = (-1)^p F_(P,γ)(1/x)`. -/
theorem prod_X_mul_ratGF_complLabel (hγ : Function.Injective γ) :
    algebraMap (MvPolynomial P ℚ) (FractionRing (MvPolynomial P ℚ)) (∏ t, MvPolynomial.X t) *
        ratGF (complLabel γ) =
      (-1) ^ Fintype.card P * invVars P ℚ (ratGF γ) := by
  sorry

/-- §2.3, (3.67): `W_(P,γ̄)(x) = x^(p choose 2) W_(P,γ)(1/x)`. -/
theorem comajPoly_complLabel (hγ : Function.Injective γ) :
    comajPoly (complLabel γ) = (comajPoly γ).reflect ((Fintype.card P).choose 2) := by
  sorry

/-- §2.3, (3.67): `A_(P,γ̄)(x) = x^(p+1) A_(P,γ)(1/x)` for `p ≥ 1`. -/
theorem eulerianPoly_complLabel (hγ : Function.Injective γ) (hp : 1 ≤ Fintype.card P) :
    eulerianPoly (complLabel γ) = (eulerianPoly γ).reflect (Fintype.card P + 1) := by
  sorry

/-- §2.3, [EC1, Cor. 3.15.12], with the same target chain `Fin m` on both sides:
`(-1)^p Ω_(P,γ)(-m)` is the number of `(P, γ̄)`-partitions with values below `m`. -/
theorem orderPoly_eval_neg (hγ : Function.Injective γ) (m : ℕ) :
    (-1) ^ Fintype.card P * (orderPoly γ).eval (-(m : ℚ)) = orderCount (complLabel γ) m := by
  sorry

/-- §2.3 The polynomial form of the reciprocity: `Ω_(P,γ̄)(x) = (-1)^p Ω_(P,γ)(-x)`. -/
theorem orderPoly_complLabel (hγ : Function.Injective γ) :
    orderPoly (complLabel γ) = (-1) ^ Fintype.card P * (orderPoly γ).comp (-X) := by
  sorry

end GeneratingFunctions

section NaturalLabellings

variable (P : Type*) [PartialOrder P] [Fintype P]

/-- §2.4 `δ(P) = ∑_t height(t)`. -/
def heightSum : ℕ := ∑ t : P, (Order.height t).toNat

/-- §2.4 The δ-chain condition: every principal lower set has all maximal chains of one size. -/
def DeltaChain : Prop :=
  ∀ t : P, ∀ c c' : Flag (Set.Iic t), Nat.card c = Nat.card c'

/-- §2.4 All maximal chains of `P` have the same size. -/
def UniformlyGraded : Prop :=
  ∀ c c' : Flag P, Nat.card c = Nat.card c'

/-- §2.4, [EC1, Cor. 3.15.13]: for a natural labelling `W_P` is monic of degree
`(p choose 2) - δ(P)`. -/
theorem comajPoly_monic_natDegree {γ : P → ℕ} (hγ : StrictMono γ) (hγi : Function.Injective γ) :
    (comajPoly γ).Monic ∧ (comajPoly γ).natDegree = (Fintype.card P).choose 2 - heightSum P := by
  sorry

/-- §2.4, [EC1, Thm. 3.15.16]: the δ-chain condition holds iff `W_P` is palindromic. -/
theorem deltaChain_iff_reflect {γ : P → ℕ} (hγ : StrictMono γ) (hγi : Function.Injective γ) :
    DeltaChain P ↔
      (comajPoly γ).reflect ((Fintype.card P).choose 2 - heightSum P) = comajPoly γ := by
  sorry

/-- §2.4, [EC1, Cor. 3.15.18]: for nonempty `P` of length `ℓ`, `P` is uniformly graded iff
`Ω_P(-ℓ - m) = (-1)^p Ω_P(m)` for all `m`. -/
theorem uniformlyGraded_iff_orderPoly {γ : P → ℕ} (hγ : StrictMono γ) [Nonempty P] (ℓ : ℕ)
    (hℓ : Order.krullDim P = ℓ) :
    UniformlyGraded P ↔
      ∀ m : ℚ, (orderPoly γ).eval (-(ℓ : ℚ) - m) = (-1) ^ Fintype.card P * (orderPoly γ).eval m := by
  sorry

end NaturalLabellings

/-! ## Layer 3: rank selection -/

section RankSelection

variable (P : Type*) [PartialOrder P] [Fintype P] [DecidableEq P] [LocallyFiniteOrder P]
  [BoundedOrder P] [GradeMinOrder ℕ P]

/-- §3.1 The rank-selected subposet `P_S`. -/
def RankSelect (S : Finset ℕ) : Type _ := {t : P // grade ℕ t ∈ S}

instance (S : Finset ℕ) : PartialOrder (RankSelect P S) := by unfold RankSelect; infer_instance

instance (S : Finset ℕ) : Fintype (RankSelect P S) := by unfold RankSelect; infer_instance

/-- §3.1 For `S ⊆ {0, …, n}`, `α(S)` is the number of maximal chains of `P_S`. -/
theorem flagF_eq_card_flag {S : Finset ℕ} (hS : S ⊆ range (grade ℕ (⊤ : P) + 1)) :
    flagF P S = Nat.card (Flag (RankSelect P S)) := by
  sorry

/-- §3.1, (3.53): `α(S) = ∑_(T ⊆ S) β(T)`. -/
theorem flagF_eq_sum_flagH (S : Finset ℕ) :
    (flagF P S : ℤ) = ∑ T ∈ S.powerset, flagH P T := by
  sorry

/-- §3.1, (3.54), for every finite `S`: `β(S) = -(-1)^#S μ(0̂, 1̂)` in `P_S` with a new least
and a new greatest element. -/
theorem flagH_eq_neg_mu (S : Finset ℕ)
    [LocallyFiniteOrder (WithBot (WithTop (RankSelect P S)))] :
    flagH P S = -(-1) ^ S.card *
      mu ℤ (⊥ : WithBot (WithTop (RankSelect P S))) ↑(⊤ : WithTop (RankSelect P S)) := by
  sorry

end RankSelection

/-- §3.2, [EC1, Cor. 3.13.2]: in the Boolean lattice `β(S)` counts the permutations of `Fin n`
with Stanley descent set `S ⊆ [n - 1]`. -/
theorem flagH_finset (n : ℕ) {S : Finset ℕ} (hS : S ⊆ Ioo 0 n) :
    flagH (Finset (Fin n)) S =
      #{π : Equiv.Perm (Fin n) | (descents ⇑π).map (addRightEmbedding 1) = S} := by
  sorry

/-- §3.3 The flag f-vector of the subspace lattice: for `S ⊆ [n - 1]`, chains of subspaces with
dimensions exactly `S` are partial flags; their number is `[n]_Q! / ∏ [a_j]_Q!` with `(a_j)` the
composition `c(n, S)`, stated with the `Q`-factorials cleared. -/
theorem flagF_submodule_mul_prod (F : Type*) [Field F] [Finite F] (n : ℕ)
    [GradeMinOrder ℕ (Submodule F (Fin n → F))]
    (hgr : ∀ W : Submodule F (Fin n → F), grade ℕ W = Module.finrank F W)
    {S : Finset ℕ} (hS : S ⊆ Ioo 0 n) :
    (flagF (Submodule F (Fin n → F)) S : ℤ) *
        ((List.zipWith (· - ·) (S.sort (· ≤ ·) ++ [n]) (0 :: S.sort (· ≤ ·))).map
          fun a => ∏ i ∈ range a, ∑ j ∈ range (i + 1), (Nat.card F : ℤ) ^ j).prod =
      ∏ i ∈ range n, ∑ j ∈ range (i + 1), (Nat.card F : ℤ) ^ j := by
  sorry

/-- §3.3, [EC1, Thm. 3.13.3]: `β(S) = ∑ Q^inv(w)` over the permutations with Stanley descent set
`S`. -/
theorem flagH_submodule (F : Type*) [Field F] [Finite F] (n : ℕ)
    [GradeMinOrder ℕ (Submodule F (Fin n → F))]
    (hgr : ∀ W : Submodule F (Fin n → F), grade ℕ W = Module.finrank F W)
    {S : Finset ℕ} (hS : S ⊆ Ioo 0 n) :
    flagH (Submodule F (Fin n → F)) S =
      ∑ π ∈ univ.filter (fun π : Equiv.Perm (Fin n) =>
          (descents ⇑π).map (addRightEmbedding 1) = S),
        (Nat.card F : ℤ) ^ (univ.inversions ⇑π).card := by
  sorry

end TauCetiRoadmap.LabelledPosetsAndRankSelection
