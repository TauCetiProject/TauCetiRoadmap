module

public import Mathlib
public import TauCeti.Computability.TuringDegree
public import TauCeti.Computability.Join
public import TauCeti.Computability.Jump.Basic
public import TauCeti.Computability.Jump.Low
public import TauCeti.Computability.SingleOracle.Code
public import TauCetiRoadmap.SecondOrderArithmetic.Suggested

/-!
# Reverse mathematics: target signatures

`README.md` is the definitive specification. This file builds on `SecondOrderArithmetic`
and states suggested target signatures for the external problem/reducibility framework (Layer 0)
and core internal/external milestones across combinatorics (Layer 1), countable algebra (Layer 2
§§2.2–2.3), real analysis (Layer 3 §§3.1, 3.3), and the Zoo separations (Layer 4). It is not an
exhaustive checklist, and discharging every declaration here finishes neither a layer nor the
roadmap. Every definition below has a real body, and `sorry` marks target theorems only (with
`wkl_isTotal`, `kl_isTotal`, `rt_isTotal`, `srt2_isTotal`, and `coh_isTotal` included as totality
sanity checks on the benchmark problem definitions).

Why `TauCetiRoadmap.SecondOrderArithmetic.Suggested` is imported: `SecondOrderArithmetic` owns
`SecondOrder.Model`, `CodedSet`, `CodedReal`, `RCA0`/`WKL0`/`ACA0`, `IsTuringIdeal`, and the coded
tree/sequence carriers on which Layers 1–4 and `≤_ω` are built; Tau Ceti does not implement them
at the pin.

Several README headlines are omitted from this file where intermediate carriers or predicates are
not declared here:
- the full `WKL₀` and `ACA₀` Big Three `List.TFAE` bundles (§4.1: lacking coded first-order syntax
  and derivations of §2.1, coded continuous functions of §3.4, and the least-upper-bound and
  Cauchy-completeness predicates of §3.1);
- propositional and Gödel first-order completeness/compactness (§2.1: lacking coded first-order
  syntax and derivations);
- IVT, uniform continuity, boundedness, and Extreme Value Theorem (§§3.2, 3.4: lacking coded
  continuous functions);
- finite-iteration reducibilities, `IPHP`, `PART`, `D²_k`, and the Jockusch–Stephan `COH`
  characterization (§§0.2, 1.2, 1.4).

All internal definitions are universe-polymorphic over `SecondOrder.Model N` (`N : Type w`,
`[L2.Structure N]`), `SecondOrder.CodedSet`, `SecondOrder.CodedReal`, and
`SecondOrder.CodedRealSeq`, `[M ⊨ RCA0]`, `M ⊨ T`, with coded algebraic carriers
(`CodedCommRing`, `CodedField`, `CodedVectorSpace`, `CodedField.IsCodedRatField`, and
`ModelsRatVectorSpaceBasis`). Layer 0 defines instance–solution problems on `Set (Set ℕ)`, the
compositional product (`Problem.compProd`, `encodeCompProdInst`), and the five reducibilities
(`≤_c`, `≤_sc`, `≤_W`, `≤_sW`, `≤_ω`) over `TauCeti.Oracle.Single.Code`, including
`KL ≡_sW WKL * TJ`. Layer 1 pairs non-entailments with explicit `ω`-model witnesses
(`not_modelsProblem_rec_rt2_2`, `exists_turingIdeal_models_rt2_not_jump`) and external↔internal
`omegaModel` bridges (`modelsProblem_*_iff_models*`), feeding Layer 4's `WKL`/`COH` and
`Id <_ω RT²₂ <_ω TJ` `ω`-model separations.

References:
- [S] S. G. Simpson, *Subsystems of Second Order Arithmetic*, 2nd ed., Cambridge University Press,
  2009.
- [DM] D. D. Dzhafarov and C. Mummert, *Reverse Mathematics: Problems, Reductions, and Proofs*,
  Springer, 2022.
- [BR] V. Brattka and T. Rakotoniaina, "On the uniform computational content of Ramsey's theorem",
  *J. Symbolic Logic* 82 (2017), no. 4, 1278–1316.
- [BP] V. Brattka and A. Pauly, "On the algebraic structure of Weihrauch degrees", *Log. Methods
  Comput. Sci.* 14 (2018), no. 4, 4:1–4:36.
- [BGP] V. Brattka, G. Gherardi, and A. Pauly, "Weihrauch complexity in computable analysis", in
  *Handbook of Computability and Complexity in Analysis*, Springer, 2021, 367–417.
-/

@[expose] public section

universe w

open TauCetiRoadmap.SecondOrderArithmetic
open TauCetiRoadmap.SecondOrderArithmetic.SecondOrder
open scoped SecondOrder

namespace TauCetiRoadmap.ReverseMathematics

/-! ## Layer 0: Instance–solution problems and reducibilities -/

/-- An extensional **instance–solution problem** on `Set ℕ` [DM, §3.1]: `instances` are valid
inputs and `solutions X = ∅` off `instances` so no unconstrained off-domain data breaks
extensionality. Totality (`Problem.IsTotal`) is proved separately as theorems on each problem. -/
structure Problem where
  /-- The collection of valid problem instances in `Set ℕ`. -/
  instances : Set (Set ℕ)
  /-- The set of valid solutions for each instance (empty off `instances`). -/
  solutions : Set ℕ → Set (Set ℕ)
  solutions_dom : ∀ {X}, X ∉ instances → solutions X = ∅

/-- Encode `f : ℕ → ℕ` by its paired graph `{Nat.pair n (f n) | n : ℕ}`. -/
def encodeNatPath (f : ℕ → ℕ) : Set ℕ :=
  { p | ∃ n : ℕ, p = Nat.pair n (f n) }

/-- Strictly increasing `n`-tuple in `ℕ`. -/
def IsIncreasingTuple (n : ℕ) (s : List ℕ) : Prop :=
  s.length = n ∧ s.Pairwise (· < ·)

/-- `C : Set ℕ` canonically codes a `k`-coloring of `[ℕ]^n` via pairs `(encode s, color)`. -/
def IsColoringSet (n k : ℕ) (C : Set ℕ) : Prop :=
  1 ≤ n ∧ 1 ≤ k ∧
  (∀ s : List ℕ, IsIncreasingTuple n s → ∃! c : ℕ, c < k ∧ Nat.pair (Encodable.encode s) c ∈ C) ∧
  (∀ x ∈ C, ∃ c : ℕ, ∃ l : List ℕ,
    IsIncreasingTuple n l ∧ c < k ∧ x = Nat.pair (Encodable.encode l) c)

/-- `H` is an infinite homogeneous set for the `n`-tuple coloring `C`. -/
def IsHomogeneousFor (n : ℕ) (H C : Set ℕ) : Prop :=
  H.Infinite ∧ ∃ c : ℕ, ∀ s : List ℕ,
    IsIncreasingTuple n s → (∀ x ∈ s, x ∈ H) → Nat.pair (Encodable.encode s) c ∈ C

/-- Stability for a `k`-coloring of `[ℕ]^2`: `lim_{y → ∞} c(x, y)` exists for each `x`
[DM, §8.4]. -/
def IsStableColoringSet (k : ℕ) (C : Set ℕ) : Prop :=
  IsColoringSet 2 k C ∧
  ∀ x : ℕ, ∃ s c : ℕ, ∀ y : ℕ, s < y → x < y → Nat.pair (Encodable.encode [x, y]) c ∈ C

/-- `G` is cohesive for the sequence `R_i := { x | Nat.pair i x ∈ R }` [DM, §8.4]. -/
def IsCohesiveFor (G R : Set ℕ) : Prop :=
  G.Infinite ∧ ∀ i : ℕ,
    { x ∈ G | Nat.pair i x ∈ R }.Finite ∨ { x ∈ G | Nat.pair i x ∉ R }.Finite

namespace Problem

/-- Smart constructor for an extensional `Problem`, restricting `solutions` to `instances`. -/
def of (instances : Set (Set ℕ)) (solutions : Set ℕ → Set (Set ℕ)) : Problem where
  instances := instances
  solutions X := { Y | X ∈ instances ∧ Y ∈ solutions X }
  solutions_dom {X} hX := by
    ext Y
    simp [hX]

/-- `P` is a **total** problem when every instance has at least one solution [DM, §3.1]. -/
def IsTotal (P : Problem) : Prop :=
  ∀ X ∈ P.instances, (P.solutions X).Nonempty

/-- External computability of solutions to instances of `P` [DM, §3.6]. -/
def AdmitsComputableSolutions (P : Problem) : Prop :=
  ∀ X ∈ P.instances, ∃ Y ∈ P.solutions X, TuringReducible Y.oracle X.oracle

/-- `P` admits cone avoidance (relativized to any base oracle `A`) [DM, Def. 3.6.7]. -/
def AdmitsConeAvoidance (P : Problem) : Prop :=
  ∀ A C X : Set ℕ, ¬ TuringReducible C.oracle A.oracle → X ∈ P.instances →
    TuringReducible X.oracle A.oracle →
    ∃ Y ∈ P.solutions X, ¬ TuringReducible C.oracle (Y.join A).oracle

/-- Identity problem `Id` on `2^ω`: every `X` has unique solution `X` [DM, §3.1]. -/
def id : Problem :=
  Problem.of Set.univ fun X => {X}

/-- Turing jump problem `TJ`: every `X` has unique solution `X.jump` [DM, §3.1]. -/
def tj : Problem :=
  Problem.of Set.univ fun X => {X.jump}

/-- Weak König's Lemma as a problem `WKL`: instances encode infinite binary trees `T ⊆ 2^{<ω}`,
solutions encode infinite paths `pathSet f` through `T` [DM, §3.1]. -/
def wkl : Problem :=
  Problem.of
    { X | ∃ T : Set (List Bool), IsInfiniteBinaryTree T ∧ X = encodeTree T }
    fun X => { Y | ∃ T : Set (List Bool), IsInfiniteBinaryTree T ∧ X = encodeTree T ∧
        ∃ f : ℕ → Bool, IsPath f T ∧ Y = pathSet f }

/-- Weak König's Lemma holds externally in `(ℕ, P(ℕ))` [DM, §3.1]. -/
theorem wkl_isTotal : Problem.wkl.IsTotal := by
  sorry

/-- König's Lemma as a problem `KL`: infinite finitely branching trees on `ℕ` [DM, Prop. 3.6.10]. -/
def kl : Problem :=
  Problem.of
    { X | ∃ T : Set (List ℕ), IsInfiniteTree T ∧ IsFinitelyBranching T ∧ X = encodeNatTree T }
    fun X => { Y | ∃ T : Set (List ℕ), IsInfiniteTree T ∧ IsFinitelyBranching T ∧
        X = encodeNatTree T ∧ ∃ f : ℕ → ℕ, IsNatPath f T ∧ Y = encodeNatPath f }

/-- König's Lemma holds externally in `(ℕ, P(ℕ))`. -/
theorem kl_isTotal : Problem.kl.IsTotal := by
  sorry

/-- Ramsey's theorem `RT^n_k` as a problem (`n, k ≥ 1`; at `n = 0` or `k = 0`, `instances = ∅` so
`IsTotal` holds vacuously) [DM, §8.1]. -/
def rt (n k : ℕ) : Problem :=
  Problem.of { C | IsColoringSet n k C } fun C => { H | IsHomogeneousFor n H C }

/-- Ramsey's theorem holds externally in `(ℕ, P(ℕ))` [DM, §8.1]. -/
theorem rt_isTotal (n k : ℕ) : (Problem.rt n k).IsTotal := by
  sorry

/-- Stable Ramsey's theorem for pairs `SRT²_k` as a problem (`k ≥ 1`; at `k = 0`, `instances = ∅`
so `IsTotal` holds vacuously) [DM, §8.4]. -/
def srt2 (k : ℕ) : Problem :=
  Problem.of { C | IsStableColoringSet k C } fun C => { H | IsHomogeneousFor 2 H C }

/-- Stable Ramsey's theorem for pairs holds externally in `(ℕ, P(ℕ))` [DM, §8.4]. -/
theorem srt2_isTotal (k : ℕ) : (Problem.srt2 k).IsTotal := by
  sorry

/-- Cohesiveness problem `COH` [DM, §8.4]. -/
def coh : Problem :=
  Problem.of Set.univ fun R => { G | IsCohesiveFor G R }

/-- Cohesiveness holds externally in `(ℕ, P(ℕ))` [DM, §8.4]. -/
theorem coh_isTotal : Problem.coh.IsTotal := by
  sorry

end Problem

/-- An `ω`-model (Turing ideal) `S` satisfies a problem `P` [DM, Def. 4.6.2]. -/
def ModelsProblem (S : Set (Set ℕ)) (P : Problem) : Prop :=
  ∀ X ∈ P.instances, X ∈ S → ∃ Y ∈ P.solutions X, Y ∈ S

/-- Computable reducibility `P ≤_c Q` [DM, Def. 4.2.1]. -/
def ComputableReducible (P Q : Problem) : Prop :=
  ∀ X ∈ P.instances, ∃ X' ∈ Q.instances, TuringReducible X'.oracle X.oracle ∧
    ∀ Y' ∈ Q.solutions X', ∃ Y ∈ P.solutions X, TuringReducible Y.oracle (X.join Y').oracle

/-- Strong computable reducibility `P ≤_sc Q` [DM, Def. 4.4.1]. -/
def StrongComputableReducible (P Q : Problem) : Prop :=
  ∀ X ∈ P.instances, ∃ X' ∈ Q.instances, TuringReducible X'.oracle X.oracle ∧
    ∀ Y' ∈ Q.solutions X', ∃ Y ∈ P.solutions X, TuringReducible Y.oracle Y'.oracle

/-- Program `Φ` computes the characteristic oracle `Y.oracle` relative to oracle `O`. -/
def ComputesCharFun (O : ℕ →. ℕ) (Φ : TauCeti.Oracle.Single.Code) (Y : Set ℕ) : Prop :=
  TauCeti.Oracle.Single.Code.eval O Φ = Y.oracle

/-- Weihrauch reducibility `P ≤_W Q` via uniform Tau Ceti oracle codes [DM, Def. 4.3.1]. -/
def WeihrauchReducible (P Q : Problem) : Prop :=
  ∃ Φ Ψ : TauCeti.Oracle.Single.Code, ∀ X ∈ P.instances, ∃ X' ∈ Q.instances,
    ComputesCharFun X.oracle Φ X' ∧
    ∀ Y' ∈ Q.solutions X', ∃ Y ∈ P.solutions X, ComputesCharFun (X.join Y').oracle Ψ Y

/-- Strong Weihrauch reducibility `P ≤_sW Q` [DM, Def. 4.4.1]. -/
def StrongWeihrauchReducible (P Q : Problem) : Prop :=
  ∃ Φ Ψ : TauCeti.Oracle.Single.Code, ∀ X ∈ P.instances, ∃ X' ∈ Q.instances,
    ComputesCharFun X.oracle Φ X' ∧
    ∀ Y' ∈ Q.solutions X', ∃ Y ∈ P.solutions X, ComputesCharFun Y'.oracle Ψ Y

/-- `ω`-model reducibility `P ≤_ω Q` [DM, Def. 4.6.4]. -/
def OmegaModelReducible (P Q : Problem) : Prop :=
  ∀ S : Set (Set ℕ), IsTuringIdeal S → ModelsProblem S Q → ModelsProblem S P

/-- Computable equivalence `P ≡_c Q` [DM, §4.2]. -/
abbrev ComputableEquivalent (P Q : Problem) : Prop :=
  AntisymmRel ComputableReducible P Q

/-- Strong computable equivalence `P ≡_sc Q` [DM, §4.4]. -/
abbrev StrongComputableEquivalent (P Q : Problem) : Prop :=
  AntisymmRel StrongComputableReducible P Q

/-- Weihrauch equivalence `P ≡_W Q` [DM, §4.3]. -/
abbrev WeihrauchEquivalent (P Q : Problem) : Prop :=
  AntisymmRel WeihrauchReducible P Q

/-- Strong Weihrauch equivalence `P ≡_sW Q` [DM, §4.4]. -/
abbrev StrongWeihrauchEquivalent (P Q : Problem) : Prop :=
  AntisymmRel StrongWeihrauchReducible P Q

/-- `ω`-model equivalence `P ≡_ω Q` [DM, §4.6]. -/
abbrev OmegaModelEquivalent (P Q : Problem) : Prop :=
  AntisymmRel OmegaModelReducible P Q

@[inherit_doc] scoped infix:50 " ≤_c " => ComputableReducible
@[inherit_doc] scoped infix:50 " ≡_c " => ComputableEquivalent
@[inherit_doc] scoped infix:50 " ≤_sc " => StrongComputableReducible
@[inherit_doc] scoped infix:50 " ≡_sc " => StrongComputableEquivalent
@[inherit_doc] scoped infix:50 " ≤_W " => WeihrauchReducible
@[inherit_doc] scoped infix:50 " ≡_W " => WeihrauchEquivalent
@[inherit_doc] scoped infix:50 " ≤_sW " => StrongWeihrauchReducible
@[inherit_doc] scoped infix:50 " ≡_sW " => StrongWeihrauchEquivalent
@[inherit_doc] scoped infix:50 " ≤_ω " => OmegaModelReducible
@[inherit_doc] scoped infix:50 " ≡_ω " => OmegaModelEquivalent

/-- Encode a compositional-product instance `(Z, U, e)` as `(Z ⊕ U) ⊕ {e.encodeCode}`. -/
def encodeCompProdInst (Z U : Set ℕ) (e : TauCeti.Oracle.Single.Code) : Set ℕ :=
  (Z.join U).join {e.encodeCode}

/-- Compositional product `Q * P` of two problems, carrying an auxiliary oracle `Z` so the
second query `Φ_e(Z ⊕ U ⊕ Y)` retains the original input and returning both answers `Y ⊕ V`
(cf. [DM, Def. 4.5.7, Def. 4.5.11]; [BP]). -/
def Problem.compProd (Q P : Problem) : Problem :=
  Problem.of
    { X | ∃ (Z U : Set ℕ) (e : TauCeti.Oracle.Single.Code),
        X = encodeCompProdInst Z U e ∧ U ∈ P.instances ∧
        ∀ Y ∈ P.solutions U, ∃ W ∈ Q.instances,
          ComputesCharFun ((Z.join U).join Y).oracle e W }
    fun X =>
      { S | ∃ (Z U : Set ℕ) (e : TauCeti.Oracle.Single.Code),
          X = encodeCompProdInst Z U e ∧ U ∈ P.instances ∧
          (∀ Y ∈ P.solutions U, ∃ W ∈ Q.instances,
            ComputesCharFun ((Z.join U).join Y).oracle e W) ∧
          ∃ Y ∈ P.solutions U, ∃ W ∈ Q.instances,
            ComputesCharFun ((Z.join U).join Y).oracle e W ∧
            ∃ V ∈ Q.solutions W, S = Y.join V }

/-- Multiplicative notation `Q * P` for `Problem.compProd Q P`. -/
instance : Mul Problem := ⟨Problem.compProd⟩

/-- The Turing jump is strongly Weihrauch reducible to König's lemma
[DM, Prop. 3.6.10; cf. S, III.7.2(3)]. -/
theorem tj_strongWeihrauchReducible_kl : Problem.tj ≤_sW Problem.kl := by
  sorry

/-- Exact strong Weihrauch degree of König's lemma: `KL ≡_sW WKL * TJ` (cf. `KL ≡_sW WKL'`
and `C'_{2^ℕ}` [BR; BGP] and `f' ≡_W f * lim` [BP], realized directly under `≡_sW` for our
two-answer `Problem.compProd`). -/
theorem kl_strongWeihrauchEquivalent_wkl_compProd_tj :
    Problem.kl ≡_sW Problem.wkl * Problem.tj := by
  sorry

/-- König's lemma is not computably reducible to the Turing jump (via a computable finitely
branching tree with no `∅'`-computable path, or `KL ≡_sW WKL * TJ`). -/
theorem kl_not_computableReducible_tj : ¬ (Problem.kl ≤_c Problem.tj) := by
  sorry

/-- König's lemma and the Turing jump are `ω`-model equivalent: in every jump ideal, `T''`
computes the leftmost extendible path of a finitely branching tree `T`. -/
theorem kl_omegaModelEquivalent_tj : Problem.kl ≡_ω Problem.tj := by
  sorry

/-- Weak König's lemma is not computably reducible to cohesiveness [DM, Cor. 4.2.7]. -/
theorem wkl_not_computableReducible_coh :
    ¬ (Problem.wkl ≤_c Problem.coh) := by
  sorry

/-- `RT¹_k` is computably reducible to `RT¹_j` for all `j, k ≥ 1` [DM, Prop. 4.2.10]. -/
theorem rt1_computableReducible {j k : ℕ} (hj : 1 ≤ j) (hk : 1 ≤ k) :
    Problem.rt 1 k ≤_c Problem.rt 1 j := by
  sorry

/-- `RT¹_k` is not strongly computably reducible to `RT¹_j` for `j < k` [DM, Prop. 4.4.6]. -/
theorem rt1_not_strongComputableReducible_of_lt {j k : ℕ} (hj : 1 ≤ j) (hjk : j < k) :
    ¬ (Problem.rt 1 k ≤_sc Problem.rt 1 j) := by
  sorry

/-- `RT¹_k` is not Weihrauch reducible to `RT¹_j` for `j < k` [DM, Prop. 4.3.7]. -/
theorem rt1_not_weihrauchReducible_of_lt {j k : ℕ} (hj : 1 ≤ j) (hjk : j < k) :
    ¬ (Problem.rt 1 k ≤_W Problem.rt 1 j) := by
  sorry

/-! ## Layer 1: Combinatorial reversals (`KL`, `BΣ⁰₂`, `RT¹`, `RT³`, `RT²`, `COH`, `SRT²₂`) -/

section Combinatorics

variable {N : Type w} [L2.Structure N]

/-- `c : CodedSet M` canonically codes a `k`-coloring of `[N]^n` via pairs `(s, color)`
(`color < k`). -/
def IsColoring {M : Model N} (c : CodedSet M) (n k : N) : Prop :=
  L2.lt L2.zero n ∧ L2.lt L2.zero k ∧
  (∀ s : N, L2.IsIncSeq s n → ∃! col : N, L2.lt col k ∧ L2.pair s col ∈ c) ∧
  ∀ p ∈ c, ∃ s col : N, L2.IsIncSeq s n ∧ L2.lt col k ∧ p = L2.pair s col

/-- `H : CodedSet M` is an infinite homogeneous set for the coded `k`-coloring `c` of `[N]^n`. -/
def IsHomogeneous {M : Model N} (H c : CodedSet M) (n k : N) : Prop :=
  H.Infinite ∧
  ∃ col : N, L2.lt col k ∧ ∀ s : N, L2.IsIncSeq s n →
    (∀ i y : N, L2.lt i n → L2.SeqAt s i y → y ∈ H) →
    L2.pair s col ∈ c

/-- Stable `k`-coloring of pairs inside `M` [DM, §8.4]. -/
def IsStablePairColoring {M : Model N} (c : CodedSet M) (k : N) : Prop :=
  IsColoring c (L2.numOfNat 2) k ∧
  ∀ x : N, ∃ s col : N, L2.lt col k ∧ ∀ y s2 : N,
    L2.lt s y → L2.lt x y →
    L2.IsSeqCode s2 (L2.numOfNat 2) →
    L2.SeqAt s2 L2.zero x → L2.SeqAt s2 L2.one y →
    L2.pair s2 col ∈ c

/-- König's lemma inside an `L₂`-model `M` [S, III.7.1]. -/
def ModelsKL (M : Model N) : Prop :=
  ∀ T : CodedSet M, T.IsInfiniteNatTree → T.IsFinitelyBranchingTree →
    ∃ f : CodedSet M, f.IsNatPath T

/-- Ramsey's theorem `RT^n_k` inside `M` (for internal `n, k : N`) [S, III.7.3]. -/
def ModelsRT (M : Model N) (n k : N) : Prop :=
  ∀ c : CodedSet M, IsColoring c n k → ∃ H : CodedSet M, IsHomogeneous H c n k

/-- Quantified singleton Ramsey's theorem `RT¹ = ∀ k ≥ 1, RT¹_k` inside `M` [DM, §6.5]. -/
def ModelsRT1 (M : Model N) : Prop :=
  ∀ k : N, L2.lt L2.zero k → ModelsRT M L2.one k

/-- Stable Ramsey's theorem `SRT²_k` inside `M` [DM, §8.4]. -/
def ModelsSRT2 (M : Model N) (k : N) : Prop :=
  ∀ c : CodedSet M, IsStablePairColoring c k →
    ∃ H : CodedSet M, IsHomogeneous H c (L2.numOfNat 2) k

/-- Cohesiveness `COH` inside `M` [DM, §8.4]: for any `R : CodedSet M` coding slices `R_i`, there
is an infinite `G : CodedSet M` boundedly meeting or avoiding each slice. -/
def ModelsCOH (M : Model N) : Prop :=
  ∀ R : CodedSet M, ∃ G : CodedSet M, G.Infinite ∧
    ∀ i : N, ∃ b : N,
      (∀ x ∈ G, L2.lt b x → L2.pair i x ∈ R) ∨ (∀ x ∈ G, L2.lt b x → L2.pair i x ∉ R)

end Combinatorics

section OmegaModelBridges

open scoped L2

/-- External `Problem.kl` satisfaction in a Turing ideal `S` agrees with internal `ModelsKL` in
`omegaModel S`. -/
theorem modelsProblem_kl_iff_modelsKL {S : Set (Set ℕ)} (hS : IsTuringIdeal S) :
    ModelsProblem S Problem.kl ↔ ModelsKL (omegaModel S hS.nonempty) := by
  sorry

/-- External `Problem.rt n k` satisfaction in a Turing ideal `S` agrees with internal `ModelsRT`
in `omegaModel S` for standard `n, k ≥ 1`. -/
theorem modelsProblem_rt_iff_modelsRT {S : Set (Set ℕ)} (hS : IsTuringIdeal S) {n k : ℕ}
    (hn : 1 ≤ n) (hk : 1 ≤ k) :
    ModelsProblem S (Problem.rt n k) ↔
      ModelsRT (omegaModel S hS.nonempty) (L2.numOfNat n) (L2.numOfNat k) := by
  sorry

/-- External `Problem.srt2 k` satisfaction in a Turing ideal `S` agrees with internal
`ModelsSRT2` in `omegaModel S` for standard `k ≥ 1`. -/
theorem modelsProblem_srt2_iff_modelsSRT2 {S : Set (Set ℕ)} (hS : IsTuringIdeal S) {k : ℕ}
    (hk : 1 ≤ k) :
    ModelsProblem S (Problem.srt2 k) ↔
      ModelsSRT2 (omegaModel S hS.nonempty) (L2.numOfNat k) := by
  sorry

/-- External `Problem.coh` satisfaction in a Turing ideal `S` agrees with internal `ModelsCOH`
in `omegaModel S`. -/
theorem modelsProblem_coh_iff_modelsCOH {S : Set (Set ℕ)} (hS : IsTuringIdeal S) :
    ModelsProblem S Problem.coh ↔ ModelsCOH (omegaModel S hS.nonempty) := by
  sorry

end OmegaModelBridges

/-- `RCA₀ ⊢ KL ↔ ACA₀` [S, Thm. III.7.2]. -/
theorem modelsKL_iff_models_ACA0 {N : Type w} [L2.Structure N] {M : SecondOrder.Model N}
    [M ⊨ RCA0] : ModelsKL M ↔ M ⊨ ACA0 := by
  sorry

/-- **Hirst's theorem**: `RCA₀ ⊢ RT¹ ↔ BΣ⁰₂` [DM, Thm. 6.5.1]. -/
theorem modelsRT1_iff_models_BSigma02 {N : Type w} [L2.Structure N] {M : SecondOrder.Model N}
    [M ⊨ RCA0] : ModelsRT1 M ↔ M ⊨ sigma0kBound 2 := by
  sorry

/-- **Jockusch–Simpson**: `RCA₀ ⊢ RT^n_k ↔ ACA₀` for all `n ≥ 3` and `k ≥ 2`
[S, Thm. III.7.6; DM, Cor. 8.2.6]. -/
theorem modelsRT_iff_models_ACA0 {N : Type w} [L2.Structure N] {M : SecondOrder.Model N}
    [M ⊨ RCA0] {n k : ℕ} (hn : 3 ≤ n) (hk : 2 ≤ k) :
    ModelsRT M (L2.numOfNat n) (L2.numOfNat k) ↔ M ⊨ ACA0 := by
  sorry

/-- **Cholak–Jockusch–Slaman** (`SRT²₂ → BΣ⁰₂`; Chong–Lempp–Yang for `D²₂ → BΣ⁰₂` and
`PART ↔ BΣ⁰₂`): `RCA₀ ⊢ SRT²_k → BΣ⁰₂` for any `k ≥ 2` [DM, Thm. 6.5.8, Thm. 8.4.9,
Rem. 8.4.10, Ex. 8.10.3]. -/
theorem models_BSigma02_of_modelsSRT2 {N : Type w} [L2.Structure N] {M : SecondOrder.Model N}
    [M ⊨ RCA0] {k : N} (hk : L2.lt L2.one k) (hSRT : ModelsSRT2 M k) :
    M ⊨ sigma0kBound 2 := by
  sorry

/-- **Cholak–Jockusch–Slaman decomposition**: over `RCA₀`, `RT²_k ↔ SRT²_k ∧ COH` (`k ≥ 2`)
[DM, Thm. 8.5.1]. -/
theorem modelsRT2_iff_modelsSRT2_and_COH {N : Type w} [L2.Structure N] {M : SecondOrder.Model N}
    [M ⊨ RCA0] {k : N} (hk : L2.lt L2.one k) :
    ModelsRT M (L2.numOfNat 2) k ↔ ModelsSRT2 M k ∧ ModelsCOH M := by
  sorry

/-- **Jockusch's `ω`-model witness**: `REC` does not satisfy `RT²₂`
[DM, Thm. 8.2.2, Cor. 8.2.3]. -/
theorem not_modelsProblem_rec_rt2_2 : ¬ ModelsProblem REC (Problem.rt 2 2) := by
  sorry

/-- `RCA₀ ⊬ RT²₂` (via Jockusch's diagonalization) [DM, Cor. 8.2.3]. -/
theorem not_RCA0_entails_RT2_2 :
    ¬ ∀ (N : Type) [L2.Structure N] (M : SecondOrder.Model N),
      M ⊨ RCA0 → ModelsRT M (L2.numOfNat 2) (L2.numOfNat 2) := by
  sorry

/-- **Seetapun's theorem**: `RT²_k` admits cone avoidance (`k ≥ 1`) [DM, Thm. 8.3.1]. -/
theorem rt2_admits_cone_avoidance {k : ℕ} (hk : 1 ≤ k) :
    (Problem.rt 2 k).AdmitsConeAvoidance := by
  sorry

/-- **Seetapun's `ω`-model witness**: there is a Turing ideal omitting `∅'` that satisfies
`RT²_k` for all standard `k ≥ 1` simultaneously [DM, Thm. 8.3.1, Cor. 8.3.2, §§4.6.12–4.6.14]. -/
theorem exists_turingIdeal_models_rt2_not_jump :
    ∃ S : Set (Set ℕ), IsTuringIdeal S ∧ (∅ : Set ℕ).jump ∉ S ∧
      ∀ k : ℕ, 1 ≤ k → ModelsProblem S (Problem.rt 2 k) := by
  sorry

/-- Over `RCA₀`, `∀ k, RT²_k` does not entail `ACA₀` [DM, Cor. 8.3.2]. -/
theorem not_RCA0_RT2_entails_ACA0 :
    ¬ ∀ (N : Type) [L2.Structure N] (M : SecondOrder.Model N), M ⊨ RCA0 →
      (∀ k : N, L2.lt L2.zero k → ModelsRT M (L2.numOfNat 2) k) → M ⊨ ACA0 := by
  sorry

/-! ## Layer 2 (§§2.2–2.3): Countable rings and countable vector spaces -/

/-- A coded nontrivial countable commutative ring with unity inside `M` [S, Def. III.5.1].
Operations normalize to `zero` off `carrier` so the bundle is extensional on its carrier/ops. -/
structure CodedCommRing {N : Type w} [L2.Structure N] (M : Model N) where
  /-- The coded underlying set of ring elements. -/
  carrier : CodedSet M
  /-- The coded additive identity `0`. -/
  zero : N
  /-- The coded multiplicative identity `1`. -/
  one : N
  /-- The ring addition operation on `N` (normalized to `zero` off `carrier`). -/
  add : N → N → N
  /-- The ring negation operation on `N` (normalized to `zero` off `carrier`). -/
  neg : N → N
  /-- The ring multiplication operation on `N` (normalized to `zero` off `carrier`). -/
  mul : N → N → N
  zero_mem : zero ∈ carrier
  one_mem : one ∈ carrier
  zero_ne_one : zero ≠ one
  add_mem : ∀ {x y}, x ∈ carrier → y ∈ carrier → add x y ∈ carrier
  neg_mem : ∀ {x}, x ∈ carrier → neg x ∈ carrier
  mul_mem : ∀ {x y}, x ∈ carrier → y ∈ carrier → mul x y ∈ carrier
  add_coded : M.IsCodedFun2 carrier carrier add
  neg_coded : M.IsCodedFun carrier neg
  mul_coded : M.IsCodedFun2 carrier carrier mul
  add_dom : ∀ {x y}, (x ∉ carrier ∨ y ∉ carrier) → add x y = zero
  neg_dom : ∀ {x}, x ∉ carrier → neg x = zero
  mul_dom : ∀ {x y}, (x ∉ carrier ∨ y ∉ carrier) → mul x y = zero
  add_assoc : ∀ {x y z}, x ∈ carrier → y ∈ carrier → z ∈ carrier →
    add (add x y) z = add x (add y z)
  add_comm : ∀ {x y}, x ∈ carrier → y ∈ carrier → add x y = add y x
  add_zero : ∀ {x}, x ∈ carrier → add x zero = x
  add_left_neg : ∀ {x}, x ∈ carrier → add (neg x) x = zero
  mul_assoc : ∀ {x y z}, x ∈ carrier → y ∈ carrier → z ∈ carrier →
    mul (mul x y) z = mul x (mul y z)
  mul_comm : ∀ {x y}, x ∈ carrier → y ∈ carrier → mul x y = mul y x
  mul_one : ∀ {x}, x ∈ carrier → mul x one = x
  left_distrib : ∀ {x y z}, x ∈ carrier → y ∈ carrier → z ∈ carrier →
    mul x (add y z) = add (mul x y) (mul x z)

namespace CodedCommRing

section Ideals

variable {N : Type w} [L2.Structure N] {M : Model N}

/-- An ideal `I ⊆ R.carrier` in `M` [S, Def. III.5.2]. -/
def IsIdeal (R : CodedCommRing M) (I : CodedSet M) : Prop :=
  (I : Set N) ⊆ R.carrier ∧ R.zero ∈ I ∧
  (∀ a ∈ I, ∀ b ∈ I, R.add a b ∈ I) ∧
  (∀ r ∈ R.carrier, ∀ a ∈ I, R.mul r a ∈ I)

/-- A proper ideal `I ⊆ R.carrier` in `M` [S, Def. III.5.2]. -/
def IsProperIdeal (R : CodedCommRing M) (I : CodedSet M) : Prop :=
  R.IsIdeal I ∧ R.one ∉ I

/-- A prime ideal in `R` [S, Def. III.5.3, IV.6.1]. -/
def IsPrimeIdeal (R : CodedCommRing M) (P : CodedSet M) : Prop :=
  R.IsProperIdeal P ∧ ∀ a ∈ R.carrier, ∀ b ∈ R.carrier, R.mul a b ∈ P → a ∈ P ∨ b ∈ P

/-- A maximal ideal in `R` [S, Def. III.5.3]. -/
def IsMaximalIdeal (R : CodedCommRing M) (Max : CodedSet M) : Prop :=
  R.IsProperIdeal Max ∧ ∀ r ∈ R.carrier, r ∉ Max →
    ∃ s ∈ R.carrier, R.add (R.mul r s) (R.neg R.one) ∈ Max

/-- `R` is a coded integral domain inside `M` [S, III.5.5]. -/
def IsIntegralDomain (R : CodedCommRing M) : Prop :=
  ∀ x ∈ R.carrier, ∀ y ∈ R.carrier, R.mul x y = R.zero → x = R.zero ∨ y = R.zero

end Ideals

end CodedCommRing

/-- A coded countable field in `M` [S, Def. II.9.1]. -/
structure CodedField {N : Type w} [L2.Structure N] (M : Model N) extends CodedCommRing M where
  inv_exists : ∀ {x}, x ∈ carrier → x ≠ zero → ∃ y ∈ carrier, mul x y = one

/-- `K : CodedField M` is the canonical coded rational field `ℚ` of `M`, whose carrier is
`L2.IsCodedRat` and whose `0, 1, +, -, ·` agree with signed rational arithmetic `L2.RatEq`
[S, II.4.2, III.4.3]. -/
def CodedField.IsCodedRatField {N : Type w} [L2.Structure N] {M : Model N}
    (K : CodedField M) : Prop :=
  (∀ q : N, q ∈ K.carrier ↔ L2.IsCodedRat q) ∧
  (∀ a b d : N, L2.RatRep K.zero a b d → L2.RatEq a b d L2.zero L2.zero L2.one) ∧
  (∀ a b d : N, L2.RatRep K.one a b d → L2.RatEq a b d L2.one L2.zero L2.one) ∧
  (∀ q₁ q₂ a₁ b₁ d₁ a₂ b₂ d₂ a₃ b₃ d₃ : N, q₁ ∈ K.carrier → q₂ ∈ K.carrier →
    L2.RatRep q₁ a₁ b₁ d₁ → L2.RatRep q₂ a₂ b₂ d₂ → L2.RatRep (K.add q₁ q₂) a₃ b₃ d₃ →
    L2.RatEq a₃ b₃ d₃ (L2.add (L2.mul a₁ d₂) (L2.mul a₂ d₁))
      (L2.add (L2.mul b₁ d₂) (L2.mul b₂ d₁)) (L2.mul d₁ d₂)) ∧
  (∀ q a b d a' b' d' : N, q ∈ K.carrier →
    L2.RatRep q a b d → L2.RatRep (K.neg q) a' b' d' → L2.RatEq a' b' d' b a d) ∧
  (∀ q₁ q₂ a₁ b₁ d₁ a₂ b₂ d₂ a₃ b₃ d₃ : N, q₁ ∈ K.carrier → q₂ ∈ K.carrier →
    L2.RatRep q₁ a₁ b₁ d₁ → L2.RatRep q₂ a₂ b₂ d₂ → L2.RatRep (K.mul q₁ q₂) a₃ b₃ d₃ →
    L2.RatEq a₃ b₃ d₃ (L2.add (L2.mul a₁ a₂) (L2.mul b₁ b₂))
      (L2.add (L2.mul a₁ b₂) (L2.mul b₁ a₂)) (L2.mul d₁ d₂))

/-- A coded countable vector space over a coded field `K` in `M` [S, Def. III.4.1]. -/
structure CodedVectorSpace {N : Type w} [L2.Structure N] {M : Model N}
    (K : CodedField M) where
  /-- The coded underlying set of vectors. -/
  carrier : CodedSet M
  /-- The coded zero vector. -/
  zero : N
  /-- Vector addition on `N` (normalized to `zero` off `carrier`). -/
  add : N → N → N
  /-- Vector negation on `N` (normalized to `zero` off `carrier`). -/
  neg : N → N
  /-- Scalar multiplication `a • v` (normalized to `zero` off `K` or `carrier`). -/
  smul : N → N → N
  zero_mem : zero ∈ carrier
  add_mem : ∀ {u v}, u ∈ carrier → v ∈ carrier → add u v ∈ carrier
  neg_mem : ∀ {u}, u ∈ carrier → neg u ∈ carrier
  smul_mem : ∀ {a v}, a ∈ K.carrier → v ∈ carrier → smul a v ∈ carrier
  add_coded : M.IsCodedFun2 carrier carrier add
  neg_coded : M.IsCodedFun carrier neg
  smul_coded : M.IsCodedFun2 K.carrier carrier smul
  add_dom : ∀ {u v}, (u ∉ carrier ∨ v ∉ carrier) → add u v = zero
  neg_dom : ∀ {u}, u ∉ carrier → neg u = zero
  smul_dom : ∀ {a v}, (a ∉ K.carrier ∨ v ∉ carrier) → smul a v = zero
  add_assoc : ∀ {u v w}, u ∈ carrier → v ∈ carrier → w ∈ carrier →
    add (add u v) w = add u (add v w)
  add_comm : ∀ {u v}, u ∈ carrier → v ∈ carrier → add u v = add v u
  add_zero : ∀ {u}, u ∈ carrier → add u zero = u
  add_left_neg : ∀ {u}, u ∈ carrier → add (neg u) u = zero
  smul_add : ∀ {a u v}, a ∈ K.carrier → u ∈ carrier → v ∈ carrier →
    smul a (add u v) = add (smul a u) (smul a v)
  add_smul : ∀ {a b v}, a ∈ K.carrier → b ∈ K.carrier → v ∈ carrier →
    smul (K.add a b) v = add (smul a v) (smul b v)
  mul_smul : ∀ {a b v}, a ∈ K.carrier → b ∈ K.carrier → v ∈ carrier →
    smul (K.mul a b) v = smul a (smul b v)
  one_smul : ∀ {v}, v ∈ carrier → smul K.one v = v

namespace CodedVectorSpace

variable {N : Type w} [L2.Structure N] {M : Model N} {K : CodedField M}

/-- Coded partial sum in `V` evaluating to `v` along a coded finite sequence of scalar-vector
pairs `((a_i, e_i))_{i < l}` inside `M`. -/
def CodesLinearCombination (V : CodedVectorSpace K) (l cs vs ps v : N) (E : CodedSet M) : Prop :=
  L2.IsSeqCode cs l ∧ L2.IsSeqCode vs l ∧ L2.IsSeqCode ps (L2.add l L2.one) ∧
  L2.SeqAt ps L2.zero V.zero ∧ L2.SeqAt ps l v ∧
  ∀ i a e s : N, L2.lt i l → L2.SeqAt cs i a → L2.SeqAt vs i e → L2.SeqAt ps i s →
    a ∈ K.carrier ∧ a ≠ K.zero ∧ e ∈ E ∧ L2.SeqAt ps (L2.add i L2.one) (V.add s (V.smul a e))

/-- `E : CodedSet M` is a coded basis of `V` over `K`: every vector has a unique finite linear
combination with distinct basis elements and nonzero scalars (up to ordered tuple codes). -/
def IsBasis (V : CodedVectorSpace K) (E : CodedSet M) : Prop :=
  (E : Set N) ⊆ V.carrier ∧
  ∀ v ∈ V.carrier,
    (∃ l cs vs ps : N, V.CodesLinearCombination l cs vs ps v E ∧ L2.IsIncSeq vs l) ∧
    (∀ l₁ cs₁ vs₁ ps₁ l₂ cs₂ vs₂ ps₂ : N,
      V.CodesLinearCombination l₁ cs₁ vs₁ ps₁ v E → L2.IsIncSeq vs₁ l₁ →
      V.CodesLinearCombination l₂ cs₂ vs₂ ps₂ v E → L2.IsIncSeq vs₂ l₂ →
      l₁ = l₂ ∧ cs₁ = cs₂ ∧ vs₁ = vs₂)

end CodedVectorSpace

section Algebra

variable {N : Type w} [L2.Structure N]

/-- Every nontrivial coded commutative ring in `M` has a prime ideal [S, IV.6.4]. -/
def ModelsPrimeIdeal (M : Model N) : Prop :=
  ∀ R : CodedCommRing M, ∃ P : CodedSet M, R.IsPrimeIdeal P

/-- Every nontrivial coded commutative ring in `M` has a maximal ideal [S, III.5.5]. -/
def ModelsMaximalIdeal (M : Model N) : Prop :=
  ∀ R : CodedCommRing M, ∃ Max : CodedSet M, R.IsMaximalIdeal Max

/-- Every nontrivial coded integral domain in `M` has a maximal ideal [S, III.5.5]. -/
def ModelsIntegralDomainMaximalIdeal (M : Model N) : Prop :=
  ∀ R : CodedCommRing M, R.IsIntegralDomain → ∃ Max : CodedSet M, R.IsMaximalIdeal Max

/-- Every coded vector space over a coded field in `M` has a basis [S, III.4.3]. -/
def ModelsVectorSpaceBasis (M : Model N) : Prop :=
  ∀ (K : CodedField M) (V : CodedVectorSpace K), ∃ E : CodedSet M, V.IsBasis E

/-- Every coded vector space over the coded rationals `ℚ` in `M` has a basis [S, III.4.3]. -/
def ModelsRatVectorSpaceBasis (M : Model N) : Prop :=
  ∀ (K : CodedField M), K.IsCodedRatField →
    ∀ (V : CodedVectorSpace K), ∃ E : CodedSet M, V.IsBasis E

end Algebra

/-- `RCA₀ ⊢ WKL₀ ↔` every countable commutative ring has a prime ideal [S, Thm. IV.6.4]. -/
theorem modelsPrimeIdeal_iff_models_WKL0 {N : Type w} [L2.Structure N] {M : SecondOrder.Model N}
    [M ⊨ RCA0] : ModelsPrimeIdeal M ↔ M ⊨ WKL0 := by
  sorry

/-- `RCA₀ ⊢ ACA₀ ↔` every countable commutative ring has a maximal ideal [S, Thm. III.5.5]. -/
theorem modelsMaximalIdeal_iff_models_ACA0 {N : Type w} [L2.Structure N]
    {M : SecondOrder.Model N} [M ⊨ RCA0] :
    ModelsMaximalIdeal M ↔ M ⊨ ACA0 := by
  sorry

/-- `RCA₀ ⊢ ACA₀ ↔` every countable integral domain has a maximal ideal [S, Thm. III.5.5]. -/
theorem modelsIntegralDomainMaximalIdeal_iff_models_ACA0 {N : Type w} [L2.Structure N]
    {M : SecondOrder.Model N} [M ⊨ RCA0] :
    ModelsIntegralDomainMaximalIdeal M ↔ M ⊨ ACA0 := by
  sorry

/-- `RCA₀ ⊢ ACA₀ ↔` every countable vector space over a countable field has a basis
[S, Thm. III.4.3]. -/
theorem modelsVectorSpaceBasis_iff_models_ACA0 {N : Type w} [L2.Structure N]
    {M : SecondOrder.Model N} [M ⊨ RCA0] :
    ModelsVectorSpaceBasis M ↔ M ⊨ ACA0 := by
  sorry

/-- `RCA₀ ⊢ ACA₀ ↔` every countable vector space over the coded rationals `ℚ` has a basis
[S, Thm. III.4.3]. -/
theorem modelsRatVectorSpaceBasis_iff_models_ACA0 {N : Type w} [L2.Structure N]
    {M : SecondOrder.Model N} [M ⊨ RCA0] :
    ModelsRatVectorSpaceBasis M ↔ M ⊨ ACA0 := by
  sorry

/-! ## Layer 3 (§§3.1, 3.3): Monotone convergence, Bolzano–Weierstrass, and Heine–Borel -/

section Analysis

variable {N : Type w} [L2.Structure N]

/-- **Monotone convergence** inside `M`: every bounded monotone increasing coded sequence of reals
converges to a coded real [S, III.2.2; DM, Thm. 10.2.4]. -/
def ModelsMCT (M : Model N) : Prop :=
  ∀ xs : CodedRealSeq M,
    (∀ n : N, xs.nth n ≤ xs.nth (L2.add n L2.one)) →
    (∃ B : CodedReal M, ∀ n : N, xs.nth n ≤ B) →
    ∃ x : CodedReal M, xs.ConvergesTo x

/-- **Bolzano–Weierstrass theorem** inside `M`: every bounded coded sequence of reals has a
coded strictly increasing convergent subsequence [S, III.2.2; DM, Thm. 10.5.2]. -/
def ModelsBW (M : Model N) : Prop :=
  ∀ xs : CodedRealSeq M,
    (∃ A B : CodedReal M, ∀ n : N, A ≤ xs.nth n ∧ xs.nth n ≤ B) →
    ∃ (g : CodedSet M) (x : CodedReal M), g.IsNatSeq ∧
      (∀ i₁ i₂ k₁ k₂ : N, L2.lt i₁ i₂ → L2.pair i₁ k₁ ∈ g → L2.pair i₂ k₂ ∈ g → L2.lt k₁ k₂) ∧
      ∀ p : N, L2.lt L2.zero p → ∃ n : N, ∀ i k : N,
        L2.pair (L2.add n i) k ∈ g → (xs.nth k).DistLeInv x p

/-- **Heine–Borel covering theorem** for closed bounded intervals `[a, b]` inside `M`: every
coded covering by open real intervals `(cs_i, ds_i)` has a finite initial subcover `i < n`
[S, IV.1.1–IV.1.2]. -/
def ModelsHeineBorel (M : Model N) : Prop :=
  ∀ (a b : CodedReal M) (cs ds : CodedRealSeq M), a ≤ b →
    (∀ x : CodedReal M, a ≤ x → x ≤ b →
      ∃ i : N, cs.nth i < x ∧ x < ds.nth i) →
    ∃ n : N, ∀ x : CodedReal M, a ≤ x → x ≤ b →
      ∃ i : N, L2.lt i n ∧ cs.nth i < x ∧ x < ds.nth i

end Analysis

/-- `RCA₀ ⊢ ACA₀ ↔` Monotone Convergence Theorem [S, Thm. III.2.2; DM, Thm. 10.2.4]. -/
theorem modelsMCT_iff_models_ACA0 {N : Type w} [L2.Structure N] {M : SecondOrder.Model N}
    [M ⊨ RCA0] : ModelsMCT M ↔ M ⊨ ACA0 := by
  sorry

/-- `RCA₀ ⊢ ACA₀ ↔` Bolzano–Weierstrass theorem [S, Thm. III.2.2; DM, Thm. 10.5.2]. -/
theorem modelsBW_iff_models_ACA0 {N : Type w} [L2.Structure N] {M : SecondOrder.Model N}
    [M ⊨ RCA0] : ModelsBW M ↔ M ⊨ ACA0 := by
  sorry

/-- `RCA₀ ⊢ WKL₀ ↔` Heine–Borel covering theorem for closed bounded intervals `[a, b]`
[S, Thm. IV.1.2; DM, Thm. 10.5.5]. -/
theorem modelsHeineBorel_iff_models_WKL0 {N : Type w} [L2.Structure N] {M : SecondOrder.Model N}
    [M ⊨ RCA0] : ModelsHeineBorel M ↔ M ⊨ WKL0 := by
  sorry

/-! ## Layer 4: Zoo separations -/

/-- Weak König's lemma is not `ω`-model reducible to cohesiveness (via PA avoidance of `COH`)
[DM, Prop. 8.6.3, Cor. 4.6.15]. -/
theorem wkl_not_omegaModelReducible_coh : ¬ (Problem.wkl ≤_ω Problem.coh) := by
  sorry

/-- Cohesiveness is not `ω`-model reducible to Weak König's lemma (via a low Scott set
`exists_low_scottSet` and universal `COH` instances) [DM, Thm. 8.4.13, Cor. 8.4.14]. -/
theorem coh_not_omegaModelReducible_wkl : ¬ (Problem.coh ≤_ω Problem.wkl) := by
  sorry

/-- Strict `ω`-model / zoo separations below `ACA₀`: `Id <_ω WKL <_ω TJ` and
`Id <_ω RT²₂ <_ω TJ` [DM, §§4.6, 8.2–8.3, 9.12]. -/
theorem zoo_omegaModel_separations :
    (Problem.id ≤_ω Problem.wkl ∧ ¬ (Problem.wkl ≤_ω Problem.id)) ∧
    (Problem.wkl ≤_ω Problem.tj ∧ ¬ (Problem.tj ≤_ω Problem.wkl)) ∧
    (Problem.id ≤_ω Problem.rt 2 2 ∧ ¬ (Problem.rt 2 2 ≤_ω Problem.id)) ∧
    (Problem.rt 2 2 ≤_ω Problem.tj ∧ ¬ (Problem.tj ≤_ω Problem.rt 2 2)) := by
  sorry

end TauCetiRoadmap.ReverseMathematics
