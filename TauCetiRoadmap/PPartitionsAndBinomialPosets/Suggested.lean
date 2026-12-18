import Mathlib
import TauCeti.Combinatorics.Young.StandardTableau.Basic
import TauCeti.Data.Finset.Inversions
import TauCeti.RingTheory.Polynomial.GaussianBinomial.Basic
import TauCetiRoadmap.EulerianPosetsAndCdIndex.Suggested
import TauCetiRoadmap.GradedPosetsAndGeometricLattices.Suggested
import TauCetiRoadmap.PermutationStatistics.Suggested
import TauCetiRoadmap.QuasipolynomialsAndEhrhartTheory.Suggested

/-!
# Rank selection, P-partitions, binomial posets, promotion and evacuation: target signatures

These signatures are suggested forms, not an exhaustive checklist. `README.md` is the definitive
specification; discharging these statements finishes neither a layer nor the roadmap.

Stated here, against the pinned Mathlib and Tau Ceti, each with `sorry`: Stanley's zeta
polynomial of a finite poset with its values (§1.1); the maximal-chain description of the flag
f-vector and the Möbius-function formula for the flag h-vector (§1.2); the flag f- and h-vectors of
the subspace lattice (§1.4); the generating function of `(P, γ)`-partitions in variables indexed by
`P` with its expansion over linear extensions (§2.1); the comajor-index and Eulerian identities
and the order polynomial (§2.2); the reciprocity theorems (§2.3); the δ-chain and graded
characterizations by the order polynomial (§2.4); binomial posets, the reduced incidence algebra
and the explicit isomorphism with power series (§§3.1, 3.3); Prop 3.19.4 with `q` an
indeterminate, in cleared form (§3.5); the relations of Lemma 3.20.2 in any group, and Theorem
3.20.1 for promotion and evacuation defined by words in the operators `τ_i` (§§4.1–4.2).

Suppliers. The chain counts and pair zeta polynomial of EulerianPosetsAndCdIndex §1.1, the
descent set of PermutationStatistics §1.1, the grading of the subspace lattice of
GradedPosetsAndGeometricLattices §1.4 and the inversion of the variables of
QuasipolynomialsAndEhrhartTheory §1.1 are imported from those roadmaps' `Suggested.lean` files;
inversions and Gaussian binomial coefficients are Tau Ceti's `Finset.inversions` and
`TauCeti.gaussianBinomial`. Two objects owned by other roadmaps have no Lean form in an
importable file and are restated below in a marked section, with the owner named, so that the
signatures elaborate: the flag vectors of EulerianPosetsAndCdIndex §1.2, and the
`(P, γ)`-partitions and linear extensions of SymmetricFunctions §5.2. They are not targets of
this roadmap.

Not statable at the pins, and therefore not stated: the sliding definitions of promotion and
evacuation (§4.2) beyond their word forms; the comparison with tableau evacuation (§4.3), since
the evacuation of SchurWeyl §7.2 does not exist at the pins; the examples `𝔹(q)` and Segre
products (§3.2), whose gradings are targets of this roadmap.
-/

noncomputable section

open Finset Polynomial IncidenceAlgebra
open scoped Classical

namespace TauCetiRoadmap.PPartitionsAndBinomialPosets

open TauCetiRoadmap.EulerianPosetsAndCdIndex (numChains zetaPoly)
open TauCetiRoadmap.PermutationStatistics (descentSet)
open TauCetiRoadmap.QuasipolynomialsAndEhrhartTheory (invVars)

/-! ## Supplier stand-ins (owned by other roadmaps; not targets here) -/

section FlagSuppliers

variable (P : Type*) [PartialOrder P] [Fintype P] [BoundedOrder P] [GradeMinOrder ℕ P]

/-- EulerianPosetsAndCdIndex §1.2: `α(S)`, the number of chains whose set of grades is `S`. -/
def flagF (S : Finset ℕ) : ℕ :=
  Nat.card {C : Finset P // IsChain (· ≤ ·) (C : Set P) ∧ C.image (grade ℕ) = S}

/-- EulerianPosetsAndCdIndex §1.2: `β(S) = ∑_{T ⊆ S} (-1)^(#(S \ T)) α(T)`. -/
def flagH (S : Finset ℕ) : ℤ :=
  ∑ T ∈ S.powerset, (-1) ^ (S \ T).card * (flagF P T : ℤ)

end FlagSuppliers

section SFSuppliers

variable {P : Type*} [PartialOrder P] [Fintype P]

/-- SymmetricFunctions §5.2: the linear extensions of `P`, bijections `w : Fin p ≃ P` with
`w i < w j` only if `i < j`, packaged as a finite type. -/
def LinExt (P : Type*) [PartialOrder P] [Fintype P] : Type _ :=
  {w : Fin (Fintype.card P) ≃ P // ∀ i j, w i < w j → i < j}

instance : Fintype (LinExt P) := by unfold LinExt; infer_instance

/-- SymmetricFunctions §5.2: a `(P, γ)`-partition, order-preserving and strict where the
labelling descends. -/
def IsPPartition (γ : P → ℕ) (f : P → ℕ) : Prop :=
  ∀ s t, s < t → f s ≤ f t ∧ (γ t < γ s → f s < f t)

end SFSuppliers

/-! ## Layer 1: zeta polynomials and rank selection -/

section ZetaPolynomial

variable (P : Type*) [PartialOrder P] [Fintype P]

/-- §1.1 The number of chains of `P` with `j` elements. -/
def chainCount (j : ℕ) : ℕ :=
  Nat.card {C : Finset P // IsChain (· ≤ ·) (C : Set P) ∧ C.card = j}

/-- §1.1 Stanley's zeta polynomial `Z(P, x) = ∑_k b_(k+2) ((x - 2) choose k)`, where
`b_(k+2) = c_(k+2)(0̂, 1̂)` in `P̂` is the number of `(k + 1)`-element chains of `P`. -/
def stanleyZeta : ℚ[X] :=
  ∑ k ∈ range (Fintype.card P), (chainCount P (k + 1) : ℚ[X]) *
    (Ring.choose (X : ℚ[X]) k).comp (X - 2)

/-- §1.1 The defining chain counts are those of EulerianPosetsAndCdIndex §1.1 in `P̂`. -/
theorem chainCount_succ_eq_numChains [DecidableEq P] (k : ℕ) :
    letI := Fintype.toLocallyFiniteOrder (α := WithBot (WithTop P))
    chainCount P (k + 1) = numChains (WithBot (WithTop P)) (k + 2) ⊥ ↑(⊤ : WithTop P) := by
  sorry

/-- §1.1, Prop 3.12.1(a), (3.51): for `n ≥ 2`, `Z(P, n)` counts the multichains
`t₁ ≤ ⋯ ≤ t_(n-1)` of `P`. -/
theorem stanleyZeta_eval_nat (n : ℕ) (hn : 2 ≤ n) :
    (stanleyZeta P).eval (n : ℚ) = Nat.card {f : Fin (n - 1) → P // Monotone f} := by
  sorry

/-- §1.1, Prop 3.12.1(a): `Z(P, 2) = #P`. -/
theorem stanleyZeta_eval_two : (stanleyZeta P).eval 2 = Fintype.card P := by
  sorry

/-- §1.1, Prop 3.12.1(b), chain form: `Z(P, 1)` is the alternating count of the nonempty
chains, the Euler characteristic of the order complex. -/
theorem stanleyZeta_eval_one :
    (stanleyZeta P).eval 1 =
      ∑ j ∈ range (Fintype.card P + 1), (-1 : ℚ) ^ (j + 1) * chainCount P j + 1 := by
  sorry

/-- §1.1, Prop 3.12.1(c): for bounded `P`, Stanley's zeta polynomial is the pair polynomial
`Z(⊥, ⊤; x)` of EulerianPosetsAndCdIndex §1.1. -/
theorem stanleyZeta_eq_zetaPoly [BoundedOrder P] [LocallyFiniteOrder P] :
    stanleyZeta P = zetaPoly P ⊥ ⊤ := by
  sorry

/-- §1.1, Example 3.12.2: `Z(B_d, x) = x^d`. -/
theorem stanleyZeta_finset (d : ℕ) : stanleyZeta (Finset (Fin d)) = X ^ d := by
  sorry

end ZetaPolynomial

section RankSelection

variable (P : Type*) [PartialOrder P] [Fintype P] [BoundedOrder P] [GradeMinOrder ℕ P]

/-- §1.2 The rank-selected subposet `P_S`. -/
def RankSelect (S : Finset ℕ) : Type _ := {t : P // grade ℕ t ∈ S}

instance (S : Finset ℕ) : PartialOrder (RankSelect P S) := by unfold RankSelect; infer_instance

instance (S : Finset ℕ) : Fintype (RankSelect P S) := by unfold RankSelect; infer_instance

/-- §1.2 For `S ⊆ {0, …, n}`, `α(S)` is the number of maximal chains of `P_S`. -/
theorem flagF_eq_card_flag {S : Finset ℕ} (hS : S ⊆ range (grade ℕ (⊤ : P) + 1)) :
    flagF P S = Nat.card (Flag (RankSelect P S)) := by
  sorry

/-- §1.2, (3.53): `α(S) = ∑_{T ⊆ S} β(T)`. -/
theorem flagF_eq_sum_flagH (S : Finset ℕ) :
    (flagF P S : ℤ) = ∑ T ∈ S.powerset, flagH P T := by
  sorry

/-- §1.2, (3.54): for `S ⊆ [n - 1]`, `β(S) = -(-1)^#S μ(0̂, 1̂)` in `\hat{P_S}`. -/
theorem flagH_eq_mu [DecidableEq P] {S : Finset ℕ} (hS : S ⊆ Ioo 0 (grade ℕ (⊤ : P))) :
    letI := Fintype.toLocallyFiniteOrder (α := WithBot (WithTop (RankSelect P S)))
    flagH P S = -(-1) ^ S.card *
      mu ℤ (⊥ : WithBot (WithTop (RankSelect P S))) ↑(⊤ : WithTop (RankSelect P S)) := by
  sorry

end RankSelection

/-- §1.4, the flag f-vector of the subspace lattice: for a finite field with `Q` elements and
`S = {a_1 < ⋯ < a_k} ⊆ [n - 1]`, `α(S)` is the q-multinomial coefficient of the composition
`c(n, S)` at `q = Q`. The grading by dimension is GradedPosetsAndGeometricLattices §1.4. -/
theorem flagF_submodule (F : Type*) [Field F] [Fintype F] (n : ℕ) {S : Finset ℕ}
    (hS : S ⊆ Ioo 0 n) :
    (flagF (Submodule F (Fin n → F)) S : ℤ) =
      List.qMultinomial (Fintype.card F : ℤ)
        (List.zipWith (· - ·) (S.sort (· ≤ ·) ++ [n]) (0 :: S.sort (· ≤ ·))) := by
  sorry

/-- §1.4, Theorem 3.13.3: for a finite field with `Q` elements, the flag h-vector of the
lattice of subspaces of `F^n` at `S ⊆ [n - 1]` is `∑ Q^inv(w)` over the permutations with
descent set `S` (Stanley's indexing, shifted). -/
theorem flagH_submodule (F : Type*) [Field F] [Fintype F] (n : ℕ) {S : Finset ℕ}
    (hS : S ⊆ Ioo 0 n) :
    flagH (Submodule F (Fin n → F)) S =
      ∑ σ ∈ (univ : Finset (Equiv.Perm (Fin n))).filter
          (fun σ : Equiv.Perm (Fin n) => (descentSet ⇑σ).map (addRightEmbedding 1) = S),
        (Fintype.card F : ℤ) ^ (univ.inversions ⇑σ).card := by
  sorry

/-! ## Layer 2: `(P, γ)`-partitions in variables indexed by `P` -/

section PPartitions

variable {P : Type*} [PartialOrder P] [Fintype P] (γ : P → ℕ)

/-- §2.1 The generating function `F_(P,γ) = ∑_f x^f` of the `(P, γ)`-partitions. -/
def pPartitionGF (R : Type*) [CommSemiring R] : MvPowerSeries P R :=
  fun d => if IsPPartition γ ⇑d then 1 else 0

/-- §2.1 The suffix monomial `x_(w i) x_(w (i+1)) ⋯ x_(w (p-1))`. -/
def suffixMonomial (R : Type*) [CommSemiring R] (w : LinExt P) (i : ℕ) : MvPolynomial P R :=
  ∏ k ∈ (univ : Finset (Fin (Fintype.card P))).filter (fun k : Fin (Fintype.card P) => i ≤ k.val),
    MvPolynomial.X (w.1 k)

/-- §2.1 The numerator `N_w = ∏_(j ∈ Des(γ ∘ w)) s_(j+1)`. -/
def extNum (R : Type*) [CommSemiring R] (w : LinExt P) : MvPolynomial P R :=
  ∏ j ∈ descentSet (γ ∘ w.1), suffixMonomial R w (j + 1)

/-- §2.1 The denominator `D_w = ∏_(i < p) (1 - s_i)`. -/
def extDen (R : Type*) [CommRing R] (w : LinExt P) : MvPolynomial P R :=
  ∏ i : Fin (Fintype.card P), (1 - suffixMonomial R w i)

/-- §2.1, Theorem 3.15.5 with denominators cleared: `F_(P,γ) ∏_w D_w = ∑_w N_w ∏_(w' ≠ w) D_w'`. -/
theorem pPartitionGF_mul_prod_extDen (hγ : Function.Injective γ) (R : Type*) [CommRing R] :
    pPartitionGF γ R * ∏ w : LinExt P, (extDen R w : MvPowerSeries P R) =
      ∑ w : LinExt P, (extNum γ R w : MvPowerSeries P R) *
        ∏ w' ∈ univ.erase w, (extDen R w' : MvPowerSeries P R) := by
  sorry

/-- §2.2 The number `a(n)` of `(P, γ)`-partitions of `n`. -/
def pPartitionCount (n : ℕ) : ℕ :=
  ((Fintype.piFinset fun _ : P => range (n + 1)).filter fun f =>
    IsPPartition γ f ∧ ∑ t, f t = n).card

/-- §2.2 The comajor index `∑_(j ∈ Des u) (n - 1 - j)` of a word of length `n`. -/
def comaj {α : Type*} [LinearOrder α] {n : ℕ} (u : Fin n → α) : ℕ :=
  ∑ j ∈ descentSet u, (n - 1 - j)

/-- §2.2 `W_(P,γ) = ∑_w x^comaj(γ ∘ w)`. -/
def comajPoly : ℤ[X] := ∑ w : LinExt P, X ^ comaj (γ ∘ w.1)

/-- §2.2, Theorem 3.15.7: `G_(P,γ)(x) ∏_(i=1)^p (1 - x^i) = W_(P,γ)(x)`. -/
theorem pPartitionSeries_mul_prod (hγ : Function.Injective γ) :
    PowerSeries.mk (fun n => (pPartitionCount γ n : ℤ)) *
        ∏ i ∈ range (Fintype.card P), (1 - PowerSeries.X ^ (i + 1)) =
      (comajPoly γ : PowerSeries ℤ) := by
  sorry

/-- §2.2 `Ω_(P,γ)(m)`: the `(P, γ)`-partitions with values below `m`. -/
def orderCount (m : ℕ) : ℕ :=
  ((Fintype.piFinset fun _ : P => range m).filter fun f => IsPPartition γ f).card

/-- §2.2 `e_(P,γ)(s)`: the `(P, γ)`-partitions onto `{0, …, s - 1}`. -/
def surjCount (s : ℕ) : ℕ :=
  ((Fintype.piFinset fun _ : P => range s).filter fun f =>
    IsPPartition γ f ∧ ∀ i < s, ∃ t, f t = i).card

/-- §2.2 The order polynomial `Ω_(P,γ)(x) = ∑_s e_(P,γ)(s) (x choose s)`. -/
def orderPoly : ℚ[X] :=
  ∑ s ∈ range (Fintype.card P + 1), (surjCount γ s : ℚ[X]) * Ring.choose (X : ℚ[X]) s

theorem orderPoly_eval (m : ℕ) : (orderPoly γ).eval (m : ℚ) = orderCount γ m := by
  sorry

/-- §2.2 For a natural labelling, `Ω_(P,γ)(m)` counts the order-preserving maps `P → Fin m`. -/
theorem orderCount_of_strictMono (hγ : StrictMono γ) (m : ℕ) :
    orderCount γ m = Nat.card (P →o Fin m) := by
  sorry

/-- §2.2, Theorem 3.15.8: `(∑_m Ω_(P,γ)(m) x^m) (1 - x)^(p+1) = ∑_w x^(1 + des(γ ∘ w))`. -/
theorem orderSeries_mul (hγ : Function.Injective γ) (hp : 1 ≤ Fintype.card P) :
    PowerSeries.mk (fun m => (orderCount γ m : ℤ)) * (1 - PowerSeries.X) ^ (Fintype.card P + 1) =
      ∑ w : LinExt P, PowerSeries.X ^ (1 + (descentSet (γ ∘ w.1)).card) := by
  sorry

/-- §2.3 The complementary labelling: the relative order of `γ` reversed. -/
def complLabel (t : P) : ℕ := (univ.filter fun s => γ t < γ s).card

/-- §2.3 The rational function `∑_w N_w / D_w` presented by `F_(P,γ)`, in the field `K_P` of
rational functions over `ℚ` in the variables `P`. -/
def ratGF : FractionRing (MvPolynomial P ℚ) :=
  ∑ w : LinExt P, algebraMap (MvPolynomial P ℚ) (FractionRing (MvPolynomial P ℚ)) (extNum γ ℚ w) /
    algebraMap (MvPolynomial P ℚ) (FractionRing (MvPolynomial P ℚ)) (extDen ℚ w)

/-- §2.3, Theorem 3.15.10: `x_P F_(P,γ̄)(x) = (-1)^p F_(P,γ)(1/x)` as rational functions, with
`F ↦ F(1/x)` the involution `invVars` of QuasipolynomialsAndEhrhartTheory §1.1. -/
theorem prod_X_mul_ratGF_complLabel (hγ : Function.Injective γ) :
    algebraMap (MvPolynomial P ℚ) (FractionRing (MvPolynomial P ℚ)) (∏ t, MvPolynomial.X t) *
        ratGF (complLabel γ) =
      (-1) ^ Fintype.card P * invVars (ratGF γ) := by
  sorry

/-- §2.3, (3.67): `W_(P,γ̄)(x) = x^(p choose 2) W_(P,γ)(1/x)`. -/
theorem comajPoly_complLabel (hγ : Function.Injective γ) :
    comajPoly (complLabel γ) = (comajPoly γ).reflect ((Fintype.card P).choose 2) := by
  sorry

/-- §2.3, Corollary 3.15.12: `Ω_(P,γ̄)(x) = (-1)^p Ω_(P,γ)(-x)`. -/
theorem orderPoly_complLabel (hγ : Function.Injective γ) :
    orderPoly (complLabel γ) = (-1) ^ Fintype.card P * (orderPoly γ).comp (-X) := by
  sorry

end PPartitions

section NaturalLabelings

variable (P : Type*) [PartialOrder P] [Fintype P]

/-- §2.4 `δ(P) = ∑_t height(t)`. -/
def heightSum : ℕ := ∑ t : P, (Order.height t).toNat

/-- §2.4 The δ-chain condition: every principal lower set has all maximal chains of one length. -/
def DeltaChain : Prop :=
  ∀ t : P, ∀ c c' : Flag (Set.Iic t), Nat.card c = Nat.card c'

/-- §2.4, Theorem 3.15.16: for a natural labelling, `P` satisfies the δ-chain condition iff
`W_P` is palindromic of degree `(p choose 2) - δ(P)`. -/
theorem deltaChain_iff_reflect (γ : P → ℕ) (hγ : StrictMono γ) :
    DeltaChain P ↔
      (comajPoly γ).reflect ((Fintype.card P).choose 2 - heightSum P) = comajPoly γ := by
  sorry

/-- §2.4, Corollary 3.15.18(b): for nonempty `P` of length `ℓ`, all maximal chains of `P` have
the same length iff `Ω_P(-ℓ - m) = (-1)^p Ω_P(m)` for all `m`. -/
theorem graded_iff_orderPoly (γ : P → ℕ) (hγ : StrictMono γ) [Nonempty P] (ℓ : ℕ)
    (hℓ : Order.krullDim P = ℓ) :
    (∀ c c' : Flag P, Nat.card c = Nat.card c') ↔
      ∀ m : ℚ, (orderPoly γ).eval (-(ℓ : ℚ) - m) =
        (-1) ^ Fintype.card P * (orderPoly γ).eval m := by
  sorry

end NaturalLabelings

/-! ## Layer 3: binomial posets -/

section Binomial

variable (P : Type*) [PartialOrder P] [OrderBot P] [LocallyFiniteOrder P] [GradeMinOrder ℕ P]

/-- §3.1 A binomial poset with factorial function `B`. -/
structure IsBinomialPoset (B : ℕ → ℕ) : Prop where
  infinite_chain : Nonempty (ℕ ↪o P)
  card_flag : ∀ s t : P, s ≤ t → Nat.card (Flag (Set.Icc s t)) = B (grade ℕ t - grade ℕ s)

variable {P}

/-- §3.1 `B(0) = B(1) = 1`. -/
theorem IsBinomialPoset.factorial_zero_one {B : ℕ → ℕ} (h : IsBinomialPoset P B) :
    B 0 = 1 ∧ B 1 = 1 := by
  sorry

/-- §3.1, (3.89). -/
theorem IsBinomialPoset.card_grade_mul {B : ℕ → ℕ} (h : IsBinomialPoset P B) {s t : P}
    (hst : s ≤ t) {i : ℕ} (hi : i ≤ grade ℕ t - grade ℕ s) :
    ((Icc s t).filter fun u => grade ℕ u - grade ℕ s = i).card *
        B i * B (grade ℕ t - grade ℕ s - i) = B (grade ℕ t - grade ℕ s) := by
  sorry

/-- §3.3 A reduced incidence function: its value on `[s, t]` depends only on `ℓ(s, t)`. -/
def IsReduced {K : Type*} [AddCommGroup K] (f : IncidenceAlgebra K P) : Prop :=
  ∀ s t s' t', s ≤ t → s' ≤ t' → grade ℕ t - grade ℕ s = grade ℕ t' - grade ℕ s' →
    f s t = f s' t'

/-- §3.3, Theorem 3.18.4(a): reduced functions are closed under multiplication, over any
commutative ring. -/
theorem IsBinomialPoset.isReduced_mul {B : ℕ → ℕ} (h : IsBinomialPoset P B) {K : Type*}
    [CommRing K] {f g : IncidenceAlgebra K P} (hf : IsReduced f) (hg : IsReduced g) :
    IsReduced (f * g) := by
  sorry

/-- §3.3 The map `φ(f) = ∑_n f(n) x^n / B(n)`, where `f(n)` is the value on `[⊥, t_n]` for a
chosen element `t_n` of grade `n`. -/
def phi {K : Type*} [CommRing K] [Algebra ℚ K] (B : ℕ → ℕ) (t : ℕ → P)
    (f : IncidenceAlgebra K P) : PowerSeries K :=
  PowerSeries.mk fun n => algebraMap ℚ K (B n : ℚ)⁻¹ * f ⊥ (t n)

/-- §3.3, Theorem 3.18.4(b): over a commutative `ℚ`-algebra, `φ` is multiplicative on reduced
functions and a bijection from them onto `K⟦x⟧`. -/
theorem IsBinomialPoset.phi_mul {B : ℕ → ℕ} (h : IsBinomialPoset P B) {K : Type*} [CommRing K]
    [Algebra ℚ K] {t : ℕ → P} (ht : ∀ n, grade ℕ (t n) = n) {f g : IncidenceAlgebra K P}
    (hf : IsReduced f) (hg : IsReduced g) : phi B t (f * g) = phi B t f * phi B t g := by
  sorry

theorem IsBinomialPoset.bijOn_phi {B : ℕ → ℕ} (h : IsBinomialPoset P B) {K : Type*} [CommRing K]
    [Algebra ℚ K] {t : ℕ → P} (ht : ∀ n, grade ℕ (t n) = n) :
    Set.BijOn (phi B t) {f : IncidenceAlgebra K P | IsReduced f} Set.univ := by
  sorry

end Binomial

/-- §3.2 The Boolean binomial poset `𝔹 = Finset ℕ` with `B(n) = n!`. -/
theorem isBinomialPoset_finset : IsBinomialPoset (Finset ℕ) Nat.factorial := by
  sorry

/-- §3.5 `f_(n,k)(q) = ∑ q^inv(w)` over the permutations of `Fin n` whose (zero-indexed)
descents are the `j` with `k ∣ j + 1`. -/
def periodicDescentPoly (n k : ℕ) : ℤ[X] :=
  ∑ σ ∈ (univ : Finset (Equiv.Perm (Fin n))).filter
      (fun σ : Equiv.Perm (Fin n) => descentSet ⇑σ = (range (n - 1)).filter (fun j => k ∣ j + 1)),
    X ^ (univ.inversions ⇑σ).card

/-- §3.5, Proposition 3.19.4 with `q` an indeterminate, coefficient of `x^n` with the
`q`-factorials cleared. -/
theorem sum_gaussPoly_periodicDescentPoly {k n : ℕ} (hk : 1 ≤ k) (hn : 1 ≤ n) :
    ∑ j ∈ (range n).filter (fun j => k * j < n),
        (-1) ^ ((n - k * j - 1) / k) * TauCeti.gaussianBinomial (X : ℤ[X]) n (k * j) *
          periodicDescentPoly (n - k * j) k = 1 := by
  sorry

/-! ## Layer 4: promotion and evacuation -/

section Words

variable {G : Type*} [Group G] (τ : ℕ → G)

/-- §4.1 `δ_j = τ_0 τ_1 ⋯ τ_(j-1)` (Stanley's `τ_1 ⋯ τ_j`). -/
def deltaWord (j : ℕ) : G := ((List.range j).map τ).prod

/-- §4.1 `γ_j = δ_j δ_(j-1) ⋯ δ_1`. -/
def gammaWord (j : ℕ) : G := ((List.range j).reverse.map fun i => deltaWord τ (i + 1)).prod

/-- §4.1 `γ*_j`: the product over `k = 0, …, j - 1` of `τ_(j-1) τ_(j-2) ⋯ τ_k`. -/
def gammaStarWord (j : ℕ) : G :=
  ((List.range j).map fun k => (((List.range j).reverse.filter (k ≤ ·)).map τ).prod).prod

/-- §4.1, Lemma 3.20.2, in any group whose elements `τ_i` satisfy the relations (3.101). -/
theorem words_relations (h1 : ∀ i, τ i * τ i = 1)
    (h2 : ∀ i j, i + 1 < j → τ i * τ j = τ j * τ i) (j : ℕ) :
    gammaWord τ j ^ 2 = 1 ∧ gammaStarWord τ j ^ 2 = 1 ∧
      deltaWord τ j ^ (j + 1) = gammaWord τ j * gammaStarWord τ j ∧
      deltaWord τ j * gammaWord τ j = gammaWord τ j * (deltaWord τ j)⁻¹ := by
  sorry

end Words

/-- §4.1 The Coxeter matrix of the group `G_p`: generators indexed by `Fin m`, no relation
between neighbours (entry `0`), commuting non-neighbours. -/
def promotionCoxeterMatrix (m : ℕ) : CoxeterMatrix (Fin m) where
  M := Matrix.of fun i j : Fin m =>
    if i = j then 1 else if (j : ℕ) + 1 = i ∨ (i : ℕ) + 1 = j then 0 else 2
  isSymm := by
    ext i j
    simp only [Matrix.transpose_apply, Matrix.of_apply]
    by_cases h : i = j
    · subst h; simp
    · have h2 : j ≠ i := Ne.symm h
      simp only [h, h2, ↓reduceIte]
      by_cases h' : (j : ℕ) + 1 = i ∨ (i : ℕ) + 1 = j
      · simp only [h', h'.symm, ↓reduceIte]
      · have h'' : ¬ ((i : ℕ) + 1 = j ∨ (j : ℕ) + 1 = i) := fun x => h' x.symm
        simp only [h', h'', ↓reduceIte]
  diagonal i := by simp
  off_diagonal i j h := by
    simp only [Matrix.of_apply, h, ↓reduceIte]
    split_ifs <;> omega

section Promotion

variable {P : Type*} [PartialOrder P] [Fintype P]

/-- §4.1 The operator `τ_i` on bijections: exchange the letters in positions `i` and `i + 1`
when they are incomparable. -/
def tauFun (i : ℕ) (w : Fin (Fintype.card P) ≃ P) : Fin (Fintype.card P) ≃ P :=
  if h : i + 1 < Fintype.card P then
    if ¬ (w ⟨i, by omega⟩ ≤ w ⟨i + 1, h⟩) ∧ ¬ (w ⟨i + 1, h⟩ ≤ w ⟨i, by omega⟩) then
      (Equiv.swap (⟨i, by omega⟩ : Fin _) ⟨i + 1, h⟩).trans w
    else w
  else w

/-- §4.1 `τ_i` preserves linear extensions. -/
theorem tauFun_mem (i : ℕ) (w : LinExt P) : ∀ a b, tauFun i w.1 a < tauFun i w.1 b → a < b := by
  sorry

/-- §4.1 `τ_i` on linear extensions. -/
def tau (i : ℕ) (w : LinExt P) : LinExt P := ⟨tauFun i w.1, tauFun_mem i w⟩

/-- §4.2 Promotion in its word form: apply `τ_0`, then `τ_1`, …, then `τ_(p-2)`. -/
def promotion (w : LinExt P) : LinExt P :=
  (List.range (Fintype.card P - 1)).foldl (fun v i => tau i v) w

/-- §4.2 Evacuation in its word form `γ_(p-1)`, read left to right. -/
def evacuation (w : LinExt P) : LinExt P :=
  ((List.range (Fintype.card P - 1)).reverse.flatMap fun j => List.range (j + 1)).foldl
    (fun v i => tau i v) w

/-- §4.2 Dual evacuation in its word form `γ*_(p-1)`, read left to right. -/
def dualEvacuation (w : LinExt P) : LinExt P :=
  ((List.range (Fintype.card P - 1)).flatMap fun k =>
      (List.range (Fintype.card P - 1)).reverse.filter (k ≤ ·)).foldl (fun v i => tau i v) w

/-- §4.2, Theorem 3.20.1, with operators composed as functions (Stanley writes them on the
right): `ε² = 1`, `∂^p = ε ε*` (apply `ε` first), `∂ ε ∂ = ε`. -/
theorem promotion_evacuation :
    evacuation ∘ evacuation = (id : LinExt P → LinExt P) ∧
      promotion^[Fintype.card P] = dualEvacuation ∘ (evacuation : LinExt P → LinExt P) ∧
      promotion ∘ evacuation ∘ promotion = (evacuation : LinExt P → LinExt P) := by
  sorry

end Promotion

end TauCetiRoadmap.PPartitionsAndBinomialPosets
