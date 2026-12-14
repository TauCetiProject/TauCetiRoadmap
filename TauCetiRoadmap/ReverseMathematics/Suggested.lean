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

`README.md` is the definitive specification. This file states suggested signatures for the external
problem/reducibility framework (Layer 0) and core internal/external milestones across combinatorics
(Layer 1), countable algebra (Layer 2 §§2.2–2.3), real analysis (Layer 3 §§3.1, 3.3), and the Big
Three / Zoo syntheses (Layer 4). It is not an exhaustive checklist, and discharging every
declaration here finishes neither a layer nor the roadmap. Every definition below has a real body,
and `sorry` marks target theorems only.

All internal definitions are universe-polymorphic over `SecondOrder.Model N` (`N : Type w`,
`[L2.Structure N]`), `SecondOrder.CodedSet`, `SecondOrder.CodedReal`, and
`SecondOrder.CodedRealSeq` (`ModelsKL M`, `ModelsPrimeIdeal M`, `R.IsPrimeIdeal`, `V.IsBasis`),
`[M ⊨ RCA0]`, `M ⊨ T`, with derived `CoeSort` `CommRing` / `Field` / `AddCommGroup` / `Module`
instances and `RingEquiv`/`LinearEquiv` bridges (`ofCommRingEquiv`, `ofFieldEquiv`,
`ofModuleEquiv`) on coded algebraic structures (`CodedCommRing`, `CodedField`, `CodedVectorSpace`),
while Layer 0 problem reducibilities follow `Mathlib.Computability.TuringDegree` and `Reduce`
(`IsPreorder`, `Trans`, `AntisymmRel`, `.equivalence`, `.refl`, `.symm`, `.trans`).

References:
- [S] S. G. Simpson, *Subsystems of Second Order Arithmetic*, 2nd ed., Cambridge University Press,
  2009.
- [DM] D. D. Dzhafarov and C. Mummert, *Reverse Mathematics: Problems, Reductions, and Proofs*,
  Springer, 2022.
-/

@[expose] public section

set_option autoImplicit false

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

@[simp] theorem of_instances (I : Set (Set ℕ)) (S : Set ℕ → Set (Set ℕ)) :
    (Problem.of I S).instances = I :=
  rfl

@[simp] theorem mem_of_solutions {I : Set (Set ℕ)} {S : Set ℕ → Set (Set ℕ)}
    {X Y : Set ℕ} : Y ∈ (Problem.of I S).solutions X ↔ X ∈ I ∧ Y ∈ S X :=
  Iff.rfl

@[ext] theorem ext {P Q : Problem} (hI : P.instances = Q.instances)
    (hS : ∀ X ∈ P.instances, P.solutions X = Q.solutions X) : P = Q := by
  rcases P with ⟨I₁, S₁, hd₁⟩
  rcases Q with ⟨I₂, S₂, hd₂⟩
  dsimp at hI hS
  subst hI
  have hfun : S₁ = S₂ := by
    funext X
    by_cases hX : X ∈ I₁
    · exact hS X hX
    · simp [hd₁ hX, hd₂ hX]
  subst hfun
  rfl

theorem mem_instances_of_mem_solutions {P : Problem} {X Y : Set ℕ} (h : Y ∈ P.solutions X) :
    X ∈ P.instances := by
  by_contra hX
  rw [P.solutions_dom hX] at h
  exact h

/-- `P` is a **total** problem when every instance has at least one solution [DM, §3.1]. -/
def IsTotal (P : Problem) : Prop :=
  ∀ X ∈ P.instances, (P.solutions X).Nonempty

/-- External computability of solutions to instances of `P` [DM, §3.6]. -/
def AdmitsComputableSolutions (P : Problem) : Prop :=
  ∀ X ∈ P.instances, ∃ Y ∈ P.solutions X, TuringReducible Y.oracle X.oracle

/-- `P` admits cone avoidance [DM, Def. 3.6.7]. -/
def AdmitsConeAvoidance (P : Problem) : Prop :=
  ∀ C X : Set ℕ, ¬ TuringReducible C.oracle X.oracle → X ∈ P.instances →
    ∃ Y ∈ P.solutions X, ¬ TuringReducible C.oracle (Y.join X).oracle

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

theorem srt2_isTotal (k : ℕ) : (Problem.srt2 k).IsTotal := by
  sorry

/-- Cohesiveness problem `COH` [DM, §8.4]. -/
def coh : Problem :=
  Problem.of Set.univ fun R => { G | IsCohesiveFor G R }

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

theorem computesCharFun_iff {O : ℕ →. ℕ} {Φ : TauCeti.Oracle.Single.Code} {Y : Set ℕ} :
    ComputesCharFun O Φ Y ↔ ∀ n : ℕ, TauCeti.Oracle.Single.Code.eval O Φ n = Y.oracle n :=
  funext_iff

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

@[refl]
protected theorem ComputableReducible.refl (P : Problem) : ComputableReducible P P := by
  intro X hX
  refine ⟨X, hX, TuringReducible.refl _, fun Y hY => ⟨Y, hY, ?_⟩⟩
  exact Set.turingReducible_join_right

protected theorem ComputableReducible.rfl {P : Problem} : ComputableReducible P P :=
  ComputableReducible.refl P

@[trans]
theorem ComputableReducible.trans {P Q R : Problem}
    (h₁ : ComputableReducible P Q) (h₂ : ComputableReducible Q R) :
    ComputableReducible P R := by
  intro X hX
  obtain ⟨X', hX'Mem, hX'Red, hback₁⟩ := h₁ X hX
  obtain ⟨X'', hX''Mem, hX''Red, hback₂⟩ := h₂ X' hX'Mem
  refine ⟨X'', hX''Mem, hX''Red.trans hX'Red, fun Y'' hY'' => ?_⟩
  obtain ⟨Y', hY'Mem, hY'Red⟩ := hback₂ Y'' hY''
  obtain ⟨Y, hYMem, hYRed⟩ := hback₁ Y' hY'Mem
  have hjoin' : TuringReducible (X'.join Y'').oracle (X.join Y'').oracle :=
    Set.join_turingReducible
      (hX'Red.trans Set.turingReducible_join_left)
      Set.turingReducible_join_right
  have hjoin : TuringReducible (X.join Y').oracle (X.join Y'').oracle :=
    Set.join_turingReducible
      Set.turingReducible_join_left
      (hY'Red.trans hjoin')
  exact ⟨Y, hYMem, hYRed.trans hjoin⟩

instance instIsPreorderComputableReducible : IsPreorder Problem ComputableReducible where
  refl := ComputableReducible.refl
  trans _ _ _ := ComputableReducible.trans

instance : Trans ComputableReducible ComputableReducible ComputableReducible where
  trans := ComputableReducible.trans

@[refl]
protected theorem StrongComputableReducible.refl (P : Problem) : StrongComputableReducible P P :=
  fun X hX => ⟨X, hX, TuringReducible.refl _, fun Y hY => ⟨Y, hY, TuringReducible.refl _⟩⟩

protected theorem StrongComputableReducible.rfl {P : Problem} :
    StrongComputableReducible P P :=
  StrongComputableReducible.refl P

@[trans]
theorem StrongComputableReducible.trans {P Q R : Problem}
    (h₁ : StrongComputableReducible P Q) (h₂ : StrongComputableReducible Q R) :
    StrongComputableReducible P R := by
  intro X hX
  obtain ⟨X', hX'Mem, hX'Red, hback₁⟩ := h₁ X hX
  obtain ⟨X'', hX''Mem, hX''Red, hback₂⟩ := h₂ X' hX'Mem
  refine ⟨X'', hX''Mem, hX''Red.trans hX'Red, fun Y'' hY'' => ?_⟩
  obtain ⟨Y', hY'Mem, hY'Red⟩ := hback₂ Y'' hY''
  obtain ⟨Y, hYMem, hYRed⟩ := hback₁ Y' hY'Mem
  exact ⟨Y, hYMem, hYRed.trans hY'Red⟩

instance instIsPreorderStrongComputableReducible :
    IsPreorder Problem StrongComputableReducible where
  refl := StrongComputableReducible.refl
  trans _ _ _ := StrongComputableReducible.trans

instance : Trans StrongComputableReducible StrongComputableReducible StrongComputableReducible where
  trans := StrongComputableReducible.trans

@[refl]
protected theorem OmegaModelReducible.refl (P : Problem) : OmegaModelReducible P P :=
  fun _ _ h => h

protected theorem OmegaModelReducible.rfl {P : Problem} : OmegaModelReducible P P :=
  OmegaModelReducible.refl P

@[trans]
theorem OmegaModelReducible.trans {P Q R : Problem}
    (h₁ : OmegaModelReducible P Q) (h₂ : OmegaModelReducible Q R) :
    OmegaModelReducible P R :=
  fun S hS hR => h₁ S hS (h₂ S hS hR)

instance instIsPreorderOmegaModelReducible : IsPreorder Problem OmegaModelReducible where
  refl := OmegaModelReducible.refl
  trans _ _ _ := OmegaModelReducible.trans

instance : Trans OmegaModelReducible OmegaModelReducible OmegaModelReducible where
  trans := OmegaModelReducible.trans

theorem StrongComputableReducible.toComputable {P Q : Problem}
    (h : StrongComputableReducible P Q) : ComputableReducible P Q := by
  intro X hX
  obtain ⟨X', hX'Mem, hX'Red, hback⟩ := h X hX
  refine ⟨X', hX'Mem, hX'Red, fun Y' hY' => ?_⟩
  obtain ⟨Y, hYMem, hYRed⟩ := hback Y' hY'
  exact ⟨Y, hYMem, hYRed.trans Set.turingReducible_join_right⟩

theorem ComputableReducible.toOmegaModel {P Q : Problem}
    (h : ComputableReducible P Q) : OmegaModelReducible P Q := by
  intro S hS hQ X hX hXS
  obtain ⟨X', hX'Mem, hX'Red, hback⟩ := h X hX
  have hX'S : X' ∈ S := hS.downward hXS hX'Red
  obtain ⟨Y', hY'Mem, hY'S⟩ := hQ X' hX'Mem hX'S
  obtain ⟨Y, hYMem, hYRed⟩ := hback Y' hY'Mem
  exact ⟨Y, hYMem, hS.downward (hS.join_mem hXS hY'S) hYRed⟩

/-- Substitute oracle queries `.oracle` inside `c` with the subprogram `sub`. -/
private def substOracle (sub : TauCeti.Oracle.Single.Code) :
    TauCeti.Oracle.Single.Code → TauCeti.Oracle.Single.Code
  | .zero => .zero
  | .succ => .succ
  | .left => .left
  | .right => .right
  | .oracle => sub
  | .pair cf cg => .pair (substOracle sub cf) (substOracle sub cg)
  | .comp cf cg => .comp (substOracle sub cf) (substOracle sub cg)
  | .prec cf cg => .prec (substOracle sub cf) (substOracle sub cg)
  | .rfind' cf => .rfind' (substOracle sub cf)

private theorem eval_substOracle (O : ℕ →. ℕ) (sub c : TauCeti.Oracle.Single.Code) :
    TauCeti.Oracle.Single.Code.eval O (substOracle sub c) =
      TauCeti.Oracle.Single.Code.eval (TauCeti.Oracle.Single.Code.eval O sub) c := by
  induction c with
  | zero | succ | left | right =>
    funext n
    simp [substOracle]
  | oracle =>
    simp [substOracle, TauCeti.Oracle.Single.Code.eval_oracle]
  | pair cf cg ihf ihg =>
    funext n
    simp [substOracle, ihf, ihg]
  | comp cf cg ihf ihg =>
    funext n
    simp [substOracle, ihf, ihg]
  | prec cf cg ihf ihg =>
    funext n
    have hpair : ∀ a k : ℕ,
        TauCeti.Oracle.Single.Code.eval O ((substOracle sub cf).prec (substOracle sub cg))
            (Nat.pair a k) =
          TauCeti.Oracle.Single.Code.eval (TauCeti.Oracle.Single.Code.eval O sub) (cf.prec cg)
            (Nat.pair a k) := by
      intro a k
      induction k with
      | zero =>
        rw [TauCeti.Oracle.Single.Code.eval_prec_zero,
          TauCeti.Oracle.Single.Code.eval_prec_zero, ihf]
      | succ k ihk =>
        rw [TauCeti.Oracle.Single.Code.eval_prec_succ, ihk, ihg,
          TauCeti.Oracle.Single.Code.eval_prec_succ]
    rw [← Nat.pair_unpair n, substOracle]
    exact hpair n.unpair.1 n.unpair.2
  | rfind' cf ih =>
    funext n
    rcases h : n.unpair with ⟨a, m⟩
    rw [← Nat.pair_unpair n, h, substOracle, TauCeti.Oracle.Single.Code.eval_rfind',
      TauCeti.Oracle.Single.Code.eval_rfind', ih]

private theorem exists_code_eval_join_left :
    ∃ cEven : TauCeti.Oracle.Single.Code, ∀ A B : Set ℕ,
      TauCeti.Oracle.Single.Code.eval (A.join B).oracle cEven = A.oracle := by
  obtain ⟨cTwoMul, hcTwoMul⟩ := TauCeti.Oracle.Single.Code.exists_forall_eval_eq_of_partrec
    (Primrec.nat_mul.comp (Primrec.const 2) Primrec.id).to_comp.partrec
  refine ⟨.comp .oracle cTwoMul, fun A B => funext fun n => ?_⟩
  have hc : TauCeti.Oracle.Single.Code.eval (A.join B).oracle cTwoMul n = Part.some (2 * n) := by
    simpa using congrFun (hcTwoMul (A.join B).oracle) n
  rw [TauCeti.Oracle.Single.Code.eval_comp, hc]
  simp only [TauCeti.Oracle.Single.Code.eval_oracle]
  let f : ℕ → Part ℕ := (A.join B).oracle
  refine (Part.bind_some (2 * n) f).trans ?_
  change (A.join B).oracle (2 * n) = A.oracle n
  classical
  simp only [Set.oracle_apply, Set.indicator]
  by_cases hn : n ∈ A <;> simp [hn]

private theorem exists_code_eval_join_right :
    ∃ cOdd : TauCeti.Oracle.Single.Code, ∀ A B : Set ℕ,
      TauCeti.Oracle.Single.Code.eval (A.join B).oracle cOdd = B.oracle := by
  obtain ⟨cTwoMulAddOne, hcTwoMulAddOne⟩ :=
    TauCeti.Oracle.Single.Code.exists_forall_eval_eq_of_partrec
      (Primrec.succ.comp (Primrec.nat_mul.comp (Primrec.const 2) Primrec.id)).to_comp.partrec
  refine ⟨.comp .oracle cTwoMulAddOne, fun A B => funext fun n => ?_⟩
  have hc :
      TauCeti.Oracle.Single.Code.eval (A.join B).oracle cTwoMulAddOne n =
        Part.some (2 * n + 1) := by
    simpa using congrFun (hcTwoMulAddOne (A.join B).oracle) n
  rw [TauCeti.Oracle.Single.Code.eval_comp, hc]
  simp only [TauCeti.Oracle.Single.Code.eval_oracle]
  let f : ℕ → Part ℕ := (A.join B).oracle
  refine (Part.bind_some (2 * n + 1) f).trans ?_
  change (A.join B).oracle (2 * n + 1) = B.oracle n
  classical
  simp only [Set.oracle_apply, Set.indicator]
  by_cases hn : n ∈ B <;> simp [hn]

private theorem exists_joinCode (c₀ c₁ : TauCeti.Oracle.Single.Code) :
    ∃ c : TauCeti.Oracle.Single.Code, ∀ (O : ℕ →. ℕ) (A B : Set ℕ),
      TauCeti.Oracle.Single.Code.eval O c₀ = A.oracle →
      TauCeti.Oracle.Single.Code.eval O c₁ = B.oracle →
      TauCeti.Oracle.Single.Code.eval O c = (A.join B).oracle := by
  obtain ⟨cId, hcId⟩ := TauCeti.Oracle.Single.Code.exists_forall_eval_eq_of_partrec
    (Primrec.id (α := ℕ)).to_comp.partrec
  obtain ⟨cHalf, hcHalf⟩ := TauCeti.Oracle.Single.Code.exists_forall_eval_eq_of_partrec
    (Primrec.nat_div.comp Primrec.id (Primrec.const 2)).to_comp.partrec
  have hsel : Primrec fun p : ℕ =>
      if p.unpair.1 % 2 = 0 then p.unpair.2.unpair.1 else p.unpair.2.unpair.2 :=
    Primrec.ite
      (Primrec.eq.comp (Primrec.nat_mod.comp (Primrec.fst.comp Primrec.unpair) (Primrec.const 2))
        (Primrec.const 0))
      (Primrec.fst.comp <| Primrec.unpair.comp <| Primrec.snd.comp Primrec.unpair)
      (Primrec.snd.comp <| Primrec.unpair.comp <| Primrec.snd.comp Primrec.unpair)
  obtain ⟨cSel, hcSel⟩ := TauCeti.Oracle.Single.Code.exists_forall_eval_eq_of_partrec
    hsel.to_comp.partrec
  refine ⟨.comp cSel (.pair cId (.pair (.comp c₀ cHalf) (.comp c₁ cHalf))),
    fun O A B h₀ h₁ => funext fun n => ?_⟩
  classical
  have hIdn : TauCeti.Oracle.Single.Code.eval O cId n = Part.some n := by
    simpa using congrFun (hcId O) n
  have hHalfn : TauCeti.Oracle.Single.Code.eval O cHalf n = Part.some (n / 2) := by
    simpa using congrFun (hcHalf O) n
  have hc0 : TauCeti.Oracle.Single.Code.eval O (.comp c₀ cHalf) n =
      Part.some (A.indicator 1 (n / 2)) := by
    rw [TauCeti.Oracle.Single.Code.eval_comp, hHalfn, h₀]
    let f : ℕ → Part ℕ := A.oracle
    refine (Part.bind_some (n / 2) f).trans ?_
    exact Set.oracle_apply A (n / 2)
  have hc1 : TauCeti.Oracle.Single.Code.eval O (.comp c₁ cHalf) n =
      Part.some (B.indicator 1 (n / 2)) := by
    rw [TauCeti.Oracle.Single.Code.eval_comp, hHalfn, h₁]
    let f : ℕ → Part ℕ := B.oracle
    refine (Part.bind_some (n / 2) f).trans ?_
    exact Set.oracle_apply B (n / 2)
  have hpair₁ : TauCeti.Oracle.Single.Code.eval O
      (.pair (.comp c₀ cHalf) (.comp c₁ cHalf)) n =
      Part.some (Nat.pair (A.indicator 1 (n / 2)) (B.indicator 1 (n / 2))) := by
    simp only [TauCeti.Oracle.Single.Code.eval_pair, hc0, hc1, Seq.seq, Part.map_eq_map,
      Part.map_some, Part.bind_some]
  have hpair₂ : TauCeti.Oracle.Single.Code.eval O
      (.pair cId (.pair (.comp c₀ cHalf) (.comp c₁ cHalf))) n =
      Part.some (Nat.pair n (Nat.pair (A.indicator 1 (n / 2)) (B.indicator 1 (n / 2)))) := by
    simp only [TauCeti.Oracle.Single.Code.eval_pair, hIdn, hpair₁, Seq.seq, Part.map_eq_map,
      Part.map_some, Part.bind_some]
  rw [TauCeti.Oracle.Single.Code.eval_comp, hpair₂]
  let f : ℕ → Part ℕ := TauCeti.Oracle.Single.Code.eval O cSel
  refine (Part.bind_some
    (Nat.pair n (Nat.pair (A.indicator 1 (n / 2)) (B.indicator 1 (n / 2)))) f).trans ?_
  dsimp only [f]
  have hseln : TauCeti.Oracle.Single.Code.eval O cSel
      (Nat.pair n (Nat.pair (A.indicator 1 (n / 2)) (B.indicator 1 (n / 2)))) =
      Part.some (if n % 2 = 0 then A.indicator 1 (n / 2) else B.indicator 1 (n / 2)) := by
    simpa [Nat.unpair_pair] using congrFun (hcSel O)
      (Nat.pair n (Nat.pair (A.indicator 1 (n / 2)) (B.indicator 1 (n / 2))))
  rw [hseln, Set.oracle_apply]
  congr 1
  rcases Nat.mod_two_eq_zero_or_one n with hn | hn <;>
    simp [Set.mem_join, Set.indicator_apply, hn]

@[refl]
protected theorem WeihrauchReducible.refl (P : Problem) : WeihrauchReducible P P := by
  obtain ⟨cOdd, hcOdd⟩ := exists_code_eval_join_right
  exact ⟨.oracle, cOdd, fun X hX =>
    ⟨X, hX, TauCeti.Oracle.Single.Code.eval_oracle, fun Y hY => ⟨Y, hY, hcOdd X Y⟩⟩⟩

protected theorem WeihrauchReducible.rfl {P : Problem} : WeihrauchReducible P P :=
  WeihrauchReducible.refl P

@[trans]
theorem WeihrauchReducible.trans {P Q R : Problem}
    (h₁ : WeihrauchReducible P Q) (h₂ : WeihrauchReducible Q R) :
    WeihrauchReducible P R := by
  obtain ⟨Φ₁, Ψ₁, h₁'⟩ := h₁
  obtain ⟨Φ₂, Ψ₂, h₂'⟩ := h₂
  obtain ⟨cEven, hcEven⟩ := exists_code_eval_join_left
  obtain ⟨cOdd, hcOdd⟩ := exists_code_eval_join_right
  obtain ⟨cX'Y'', hcX'Y''⟩ := exists_joinCode (substOracle cEven Φ₁) cOdd
  obtain ⟨cXY', hcXY'⟩ := exists_joinCode cEven (substOracle cX'Y'' Ψ₂)
  refine ⟨substOracle Φ₁ Φ₂, substOracle cXY' Ψ₁, fun X hX => ?_⟩
  obtain ⟨X', hX'Mem, hΦ₁, hback₁⟩ := h₁' X hX
  obtain ⟨X'', hX''Mem, hΦ₂, hback₂⟩ := h₂' X' hX'Mem
  refine ⟨X'', hX''Mem, ?_, fun Y'' hY'' => ?_⟩
  · dsimp only [ComputesCharFun]
    rw [eval_substOracle, hΦ₁, hΦ₂]
  · obtain ⟨Y', hY'Mem, hΨ₂⟩ := hback₂ Y'' hY''
    obtain ⟨Y, hYMem, hΨ₁⟩ := hback₁ Y' hY'Mem
    refine ⟨Y, hYMem, ?_⟩
    dsimp only [ComputesCharFun]
    have hc1 : TauCeti.Oracle.Single.Code.eval (X.join Y'').oracle (substOracle cEven Φ₁) =
        X'.oracle := by
      rw [eval_substOracle, hcEven, hΦ₁]
    have hc2 : TauCeti.Oracle.Single.Code.eval (X.join Y'').oracle cX'Y'' =
        (X'.join Y'').oracle :=
      hcX'Y'' (X.join Y'').oracle X' Y'' hc1 (hcOdd X Y'')
    have hc3 : TauCeti.Oracle.Single.Code.eval (X.join Y'').oracle (substOracle cX'Y'' Ψ₂) =
        Y'.oracle := by
      rw [eval_substOracle, hc2, hΨ₂]
    have hc4 : TauCeti.Oracle.Single.Code.eval (X.join Y'').oracle cXY' =
        (X.join Y').oracle :=
      hcXY' (X.join Y'').oracle X Y' (hcEven X Y'') hc3
    rw [eval_substOracle, hc4, hΨ₁]

instance instIsPreorderWeihrauchReducible : IsPreorder Problem WeihrauchReducible where
  refl := WeihrauchReducible.refl
  trans _ _ _ := WeihrauchReducible.trans

instance : Trans WeihrauchReducible WeihrauchReducible WeihrauchReducible where
  trans := WeihrauchReducible.trans

@[refl]
protected theorem StrongWeihrauchReducible.refl (P : Problem) : StrongWeihrauchReducible P P :=
  ⟨.oracle, .oracle, fun X hX =>
    ⟨X, hX, TauCeti.Oracle.Single.Code.eval_oracle,
      fun Y hY => ⟨Y, hY, TauCeti.Oracle.Single.Code.eval_oracle⟩⟩⟩

protected theorem StrongWeihrauchReducible.rfl {P : Problem} :
    StrongWeihrauchReducible P P :=
  StrongWeihrauchReducible.refl P

@[trans]
theorem StrongWeihrauchReducible.trans {P Q R : Problem}
    (h₁ : StrongWeihrauchReducible P Q) (h₂ : StrongWeihrauchReducible Q R) :
    StrongWeihrauchReducible P R := by
  obtain ⟨Φ₁, Ψ₁, h₁'⟩ := h₁
  obtain ⟨Φ₂, Ψ₂, h₂'⟩ := h₂
  refine ⟨substOracle Φ₁ Φ₂, substOracle Ψ₂ Ψ₁, fun X hX => ?_⟩
  obtain ⟨X', hX'Mem, hΦ₁, hback₁⟩ := h₁' X hX
  obtain ⟨X'', hX''Mem, hΦ₂, hback₂⟩ := h₂' X' hX'Mem
  refine ⟨X'', hX''Mem, ?_, fun Y'' hY'' => ?_⟩
  · dsimp only [ComputesCharFun]
    rw [eval_substOracle, hΦ₁, hΦ₂]
  · obtain ⟨Y', hY'Mem, hΨ₂⟩ := hback₂ Y'' hY''
    obtain ⟨Y, hYMem, hΨ₁⟩ := hback₁ Y' hY'Mem
    refine ⟨Y, hYMem, ?_⟩
    dsimp only [ComputesCharFun]
    rw [eval_substOracle, hΨ₂, hΨ₁]

instance instIsPreorderStrongWeihrauchReducible :
    IsPreorder Problem StrongWeihrauchReducible where
  refl := StrongWeihrauchReducible.refl
  trans _ _ _ := StrongWeihrauchReducible.trans

instance : Trans StrongWeihrauchReducible StrongWeihrauchReducible StrongWeihrauchReducible where
  trans := StrongWeihrauchReducible.trans

namespace ComputableEquivalent

theorem equivalence : Equivalence ComputableEquivalent :=
  (AntisymmRel.setoid Problem ComputableReducible).iseqv

@[refl] protected theorem refl (P : Problem) : ComputableEquivalent P P := equivalence.refl P
protected theorem rfl {P : Problem} : ComputableEquivalent P P := equivalence.refl P
@[symm] theorem symm {P Q : Problem} (h : ComputableEquivalent P Q) :
    ComputableEquivalent Q P := equivalence.symm h
@[trans] theorem trans {P Q R : Problem} (h₁ : ComputableEquivalent P Q)
    (h₂ : ComputableEquivalent Q R) : ComputableEquivalent P R := equivalence.trans h₁ h₂

end ComputableEquivalent

namespace StrongComputableEquivalent

theorem equivalence : Equivalence StrongComputableEquivalent :=
  (AntisymmRel.setoid Problem StrongComputableReducible).iseqv

@[refl] protected theorem refl (P : Problem) : StrongComputableEquivalent P P :=
  equivalence.refl P
protected theorem rfl {P : Problem} : StrongComputableEquivalent P P := equivalence.refl P
@[symm] theorem symm {P Q : Problem} (h : StrongComputableEquivalent P Q) :
    StrongComputableEquivalent Q P := equivalence.symm h
@[trans] theorem trans {P Q R : Problem} (h₁ : StrongComputableEquivalent P Q)
    (h₂ : StrongComputableEquivalent Q R) : StrongComputableEquivalent P R :=
  equivalence.trans h₁ h₂

end StrongComputableEquivalent

namespace OmegaModelEquivalent

theorem equivalence : Equivalence OmegaModelEquivalent :=
  (AntisymmRel.setoid Problem OmegaModelReducible).iseqv

@[refl] protected theorem refl (P : Problem) : OmegaModelEquivalent P P := equivalence.refl P
protected theorem rfl {P : Problem} : OmegaModelEquivalent P P := equivalence.refl P
@[symm] theorem symm {P Q : Problem} (h : OmegaModelEquivalent P Q) :
    OmegaModelEquivalent Q P := equivalence.symm h
@[trans] theorem trans {P Q R : Problem} (h₁ : OmegaModelEquivalent P Q)
    (h₂ : OmegaModelEquivalent Q R) : OmegaModelEquivalent P R := equivalence.trans h₁ h₂

end OmegaModelEquivalent

namespace WeihrauchEquivalent

theorem equivalence : Equivalence WeihrauchEquivalent :=
  (AntisymmRel.setoid Problem WeihrauchReducible).iseqv

@[refl] protected theorem refl (P : Problem) : WeihrauchEquivalent P P := equivalence.refl P
protected theorem rfl {P : Problem} : WeihrauchEquivalent P P := equivalence.refl P
@[symm] theorem symm {P Q : Problem} (h : WeihrauchEquivalent P Q) :
    WeihrauchEquivalent Q P := equivalence.symm h
@[trans] theorem trans {P Q R : Problem} (h₁ : WeihrauchEquivalent P Q)
    (h₂ : WeihrauchEquivalent Q R) : WeihrauchEquivalent P R := equivalence.trans h₁ h₂

end WeihrauchEquivalent

namespace StrongWeihrauchEquivalent

theorem equivalence : Equivalence StrongWeihrauchEquivalent :=
  (AntisymmRel.setoid Problem StrongWeihrauchReducible).iseqv

@[refl] protected theorem refl (P : Problem) : StrongWeihrauchEquivalent P P :=
  equivalence.refl P
protected theorem rfl {P : Problem} : StrongWeihrauchEquivalent P P := equivalence.refl P
@[symm] theorem symm {P Q : Problem} (h : StrongWeihrauchEquivalent P Q) :
    StrongWeihrauchEquivalent Q P := equivalence.symm h
@[trans] theorem trans {P Q R : Problem} (h₁ : StrongWeihrauchEquivalent P Q)
    (h₂ : StrongWeihrauchEquivalent Q R) : StrongWeihrauchEquivalent P R :=
  equivalence.trans h₁ h₂

end StrongWeihrauchEquivalent

theorem StrongWeihrauchReducible.toWeihrauch {P Q : Problem}
    (h : StrongWeihrauchReducible P Q) : WeihrauchReducible P Q := by
  obtain ⟨Φ, Ψ, hΦΨ⟩ := h
  obtain ⟨cOdd, hcOdd⟩ := exists_code_eval_join_right
  refine ⟨Φ, substOracle cOdd Ψ, fun X hX => ?_⟩
  obtain ⟨X', hX'Mem, hΦ, hback⟩ := hΦΨ X hX
  refine ⟨X', hX'Mem, hΦ, fun Y' hY' => ?_⟩
  obtain ⟨Y, hYMem, hΨ⟩ := hback Y' hY'
  refine ⟨Y, hYMem, ?_⟩
  dsimp only [ComputesCharFun]
  rw [eval_substOracle, hcOdd, hΨ]

theorem StrongWeihrauchReducible.toStrongComputable {P Q : Problem}
    (h : StrongWeihrauchReducible P Q) : StrongComputableReducible P Q := by
  obtain ⟨Φ, Ψ, hΦΨ⟩ := h
  intro X hX
  obtain ⟨X', hX'Mem, hΦ, hback⟩ := hΦΨ X hX
  refine ⟨X', hX'Mem, TauCeti.Oracle.Single.Code.turingReducible_iff_exists_code.mpr ⟨Φ, hΦ⟩,
    fun Y' hY' => ?_⟩
  obtain ⟨Y, hYMem, hΨ⟩ := hback Y' hY'
  exact ⟨Y, hYMem, TauCeti.Oracle.Single.Code.turingReducible_iff_exists_code.mpr ⟨Ψ, hΨ⟩⟩

theorem WeihrauchReducible.toComputable {P Q : Problem}
    (h : WeihrauchReducible P Q) : ComputableReducible P Q := by
  obtain ⟨Φ, Ψ, hΦΨ⟩ := h
  intro X hX
  obtain ⟨X', hX'Mem, hΦ, hback⟩ := hΦΨ X hX
  refine ⟨X', hX'Mem, TauCeti.Oracle.Single.Code.turingReducible_iff_exists_code.mpr ⟨Φ, hΦ⟩,
    fun Y' hY' => ?_⟩
  obtain ⟨Y, hYMem, hΨ⟩ := hback Y' hY'
  exact ⟨Y, hYMem, TauCeti.Oracle.Single.Code.turingReducible_iff_exists_code.mpr ⟨Ψ, hΨ⟩⟩

-- Cross-hierarchy `Trans` instances across the five problem reducibilities (`calc` chains).
instance : Trans StrongWeihrauchReducible WeihrauchReducible WeihrauchReducible where
  trans h₁ h₂ := _root_.trans h₁.toWeihrauch h₂

instance : Trans WeihrauchReducible StrongWeihrauchReducible WeihrauchReducible where
  trans h₁ h₂ := _root_.trans h₁ h₂.toWeihrauch

instance : Trans StrongWeihrauchReducible StrongComputableReducible StrongComputableReducible
    where
  trans h₁ h₂ := _root_.trans h₁.toStrongComputable h₂

instance : Trans StrongComputableReducible StrongWeihrauchReducible StrongComputableReducible
    where
  trans h₁ h₂ := _root_.trans h₁ h₂.toStrongComputable

instance : Trans StrongWeihrauchReducible ComputableReducible ComputableReducible where
  trans h₁ h₂ := _root_.trans h₁.toWeihrauch.toComputable h₂

instance : Trans ComputableReducible StrongWeihrauchReducible ComputableReducible where
  trans h₁ h₂ := _root_.trans h₁ h₂.toWeihrauch.toComputable

instance : Trans StrongWeihrauchReducible OmegaModelReducible OmegaModelReducible where
  trans h₁ h₂ := _root_.trans h₁.toWeihrauch.toComputable.toOmegaModel h₂

instance : Trans OmegaModelReducible StrongWeihrauchReducible OmegaModelReducible where
  trans h₁ h₂ := _root_.trans h₁ h₂.toWeihrauch.toComputable.toOmegaModel

instance : Trans WeihrauchReducible StrongComputableReducible ComputableReducible where
  trans h₁ h₂ := _root_.trans h₁.toComputable h₂.toComputable

instance : Trans StrongComputableReducible WeihrauchReducible ComputableReducible where
  trans h₁ h₂ := _root_.trans h₁.toComputable h₂.toComputable

instance : Trans WeihrauchReducible ComputableReducible ComputableReducible where
  trans h₁ h₂ := _root_.trans h₁.toComputable h₂

instance : Trans ComputableReducible WeihrauchReducible ComputableReducible where
  trans h₁ h₂ := _root_.trans h₁ h₂.toComputable

instance : Trans WeihrauchReducible OmegaModelReducible OmegaModelReducible where
  trans h₁ h₂ := _root_.trans h₁.toComputable.toOmegaModel h₂

instance : Trans OmegaModelReducible WeihrauchReducible OmegaModelReducible where
  trans h₁ h₂ := _root_.trans h₁ h₂.toComputable.toOmegaModel

instance : Trans StrongComputableReducible ComputableReducible ComputableReducible where
  trans h₁ h₂ := _root_.trans h₁.toComputable h₂

instance : Trans ComputableReducible StrongComputableReducible ComputableReducible where
  trans h₁ h₂ := _root_.trans h₁ h₂.toComputable

instance : Trans StrongComputableReducible OmegaModelReducible OmegaModelReducible where
  trans h₁ h₂ := _root_.trans h₁.toComputable.toOmegaModel h₂

instance : Trans OmegaModelReducible StrongComputableReducible OmegaModelReducible where
  trans h₁ h₂ := _root_.trans h₁ h₂.toComputable.toOmegaModel

instance : Trans ComputableReducible OmegaModelReducible OmegaModelReducible where
  trans h₁ h₂ := _root_.trans h₁.toOmegaModel h₂

instance : Trans OmegaModelReducible ComputableReducible OmegaModelReducible where
  trans h₁ h₂ := _root_.trans h₁ h₂.toOmegaModel

-- Diamond-free `AntisymmRel` `Trans` instances completing all 100 ordered pairs across
-- reducibilities and equivalences (same-level and cross-hierarchy `calc` chains).
instance {R₁ R₃ : Problem → Problem → Prop} [Trans R₁ ComputableReducible R₃] :
    Trans (AntisymmRel R₁) ComputableReducible R₃ where
  trans h₁ h₂ := Trans.trans h₁.1 h₂

instance {R₁ R₃ : Problem → Problem → Prop} [Trans R₁ StrongComputableReducible R₃] :
    Trans (AntisymmRel R₁) StrongComputableReducible R₃ where
  trans h₁ h₂ := Trans.trans h₁.1 h₂

instance {R₁ R₃ : Problem → Problem → Prop} [Trans R₁ WeihrauchReducible R₃] :
    Trans (AntisymmRel R₁) WeihrauchReducible R₃ where
  trans h₁ h₂ := Trans.trans h₁.1 h₂

instance {R₁ R₃ : Problem → Problem → Prop} [Trans R₁ StrongWeihrauchReducible R₃] :
    Trans (AntisymmRel R₁) StrongWeihrauchReducible R₃ where
  trans h₁ h₂ := Trans.trans h₁.1 h₂

instance {R₁ R₃ : Problem → Problem → Prop} [Trans R₁ OmegaModelReducible R₃] :
    Trans (AntisymmRel R₁) OmegaModelReducible R₃ where
  trans h₁ h₂ := Trans.trans h₁.1 h₂

instance {R₂ R₃ : Problem → Problem → Prop} [Trans ComputableReducible R₂ R₃] :
    Trans ComputableReducible (AntisymmRel R₂) R₃ where
  trans h₁ h₂ := Trans.trans h₁ h₂.1

instance {R₂ R₃ : Problem → Problem → Prop} [Trans StrongComputableReducible R₂ R₃] :
    Trans StrongComputableReducible (AntisymmRel R₂) R₃ where
  trans h₁ h₂ := Trans.trans h₁ h₂.1

instance {R₂ R₃ : Problem → Problem → Prop} [Trans WeihrauchReducible R₂ R₃] :
    Trans WeihrauchReducible (AntisymmRel R₂) R₃ where
  trans h₁ h₂ := Trans.trans h₁ h₂.1

instance {R₂ R₃ : Problem → Problem → Prop} [Trans StrongWeihrauchReducible R₂ R₃] :
    Trans StrongWeihrauchReducible (AntisymmRel R₂) R₃ where
  trans h₁ h₂ := Trans.trans h₁ h₂.1

instance {R₂ R₃ : Problem → Problem → Prop} [Trans OmegaModelReducible R₂ R₃] :
    Trans OmegaModelReducible (AntisymmRel R₂) R₃ where
  trans h₁ h₂ := Trans.trans h₁ h₂.1

instance {R₁ R₂ R₃ : Problem → Problem → Prop} [Trans R₁ R₂ R₃] [Trans R₂ R₁ R₃] :
    Trans (AntisymmRel R₁) (AntisymmRel R₂) (AntisymmRel R₃) where
  trans h₁ h₂ := ⟨Trans.trans h₁.1 h₂.1, Trans.trans h₂.2 h₁.2⟩

/-- `TJ ≤_sW KL`, `KL ≰_c TJ`, and `KL ≡_ω TJ` [DM, Prop. 3.6.10, Prop. 4.2.9, Prop. 4.6.8]. -/
theorem tj_strongWeihrauchReducible_kl : Problem.tj ≤_sW Problem.kl := by
  sorry

theorem kl_not_computableReducible_tj : ¬ (Problem.kl ≤_c Problem.tj) := by
  sorry

theorem kl_omegaModelEquivalent_tj : Problem.kl ≡_ω Problem.tj := by
  sorry

/-- `WKL` and `COH` are `≤_c`/`≤_ω`-incomparable [DM, Cor. 4.2.7, Cor. 4.5.6]. -/
theorem wkl_not_computableReducible_coh :
    ¬ (Problem.wkl ≤_c Problem.coh) := by
  sorry

theorem coh_not_omegaModelReducible_wkl :
    ¬ (Problem.coh ≤_ω Problem.wkl) := by
  sorry

/-- Color-count hierarchy for singleton Ramsey's theorem separating `≤_c`, `≤_sc`, and `≤_W`
[DM, Props. 4.2.10, 4.3.7, 4.4.6]. -/
theorem rt1_computableReducible {j k : ℕ} (hj : 1 ≤ j) (hk : 1 ≤ k) :
    Problem.rt 1 k ≤_c Problem.rt 1 j := by
  sorry

theorem rt1_not_strongComputableReducible_of_lt {j k : ℕ} (hj : 1 ≤ j) (hjk : j < k) :
    ¬ (Problem.rt 1 k ≤_sc Problem.rt 1 j) := by
  sorry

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

/-- **Chong–Lempp–Yang**: `RCA₀ ⊢ SRT²_k → BΣ⁰₂` for any `k ≥ 2` [DM, §6.5.8, Thm. 8.4.9,
Rem. 8.4.10]. -/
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

/-- `RCA₀ ⊬ RT²₂` (via Jockusch's diagonalization) [DM, Cor. 8.2.3]. -/
theorem not_RCA0_entails_RT2_2 :
    ¬ ∀ (N : Type) [L2.Structure N] (M : SecondOrder.Model N),
      M ⊨ RCA0 → ModelsRT M (L2.numOfNat 2) (L2.numOfNat 2) := by
  sorry

/-- **Seetapun's theorem**: `RT²_k` admits cone avoidance (`k ≥ 1`) [DM, Thm. 8.3.1]. -/
theorem rt2_admits_cone_avoidance {k : ℕ} (hk : 1 ≤ k) :
    (Problem.rt 2 k).AdmitsConeAvoidance := by
  sorry

/-- Over `RCA₀`, `∀ k, RT²_k` does not entail `ACA₀` [DM, Cor. 8.3.2]. -/
theorem not_RCA0_RT2_entails_ACA0 :
    ¬ ∀ (N : Type) [L2.Structure N] (M : SecondOrder.Model N), M ⊨ RCA0 →
      (∀ k : N, L2.lt L2.zero k → ModelsRT M (L2.numOfNat 2) k) → M ⊨ ACA0 := by
  sorry

/-! ## Layer 2 (§§2.2–2.3): Countable rings and countable vector spaces -/

private theorem extend_prod_map {α β γ δ τ : Type*} (f : α ↪ γ) (g : β ↪ δ)
    (φ : α × β → τ) (ψ : γ × δ → τ) (a : α) (b : β) :
    Function.extend (Prod.map f g) φ ψ (f a, g b) = φ (a, b) :=
  (f.injective.prodMap g.injective).extend_apply φ ψ (a, b)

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

@[ext] theorem ext {N : Type w} [L2.Structure N] {M : Model N} {R₁ R₂ : CodedCommRing M}
    (hcarrier : R₁.carrier = R₂.carrier) (hzero : R₁.zero = R₂.zero)
    (hone : R₁.one = R₂.one)
    (hadd : ∀ x ∈ R₁.carrier, ∀ y ∈ R₁.carrier, R₁.add x y = R₂.add x y)
    (hneg : ∀ x ∈ R₁.carrier, R₁.neg x = R₂.neg x)
    (hmul : ∀ x ∈ R₁.carrier, ∀ y ∈ R₁.carrier, R₁.mul x y = R₂.mul x y) :
    R₁ = R₂ := by
  rcases R₁ with ⟨c₁, z₁, o₁, a₁, n₁, m₁, zm₁, om₁, zn₁, am₁, nm₁, mm₁,
    ac₁, nc₁, mc₁, ad₁, nd₁, md₁, aa₁, acm₁, az₁, aln₁, ma₁, mcm₁, mo₁, ld₁⟩
  rcases R₂ with ⟨c₂, z₂, o₂, a₂, n₂, m₂, zm₂, om₂, zn₂, am₂, nm₂, mm₂,
    ac₂, nc₂, mc₂, ad₂, nd₂, md₂, aa₂, acm₂, az₂, aln₂, ma₂, mcm₂, mo₂, ld₂⟩
  dsimp at hcarrier hzero hone hadd hneg hmul
  subst hcarrier hzero hone
  have ha : a₁ = a₂ := by
    funext x y
    by_cases h : x ∈ c₁ ∧ y ∈ c₁
    · exact hadd x h.1 y h.2
    · rw [not_and_or] at h
      rw [ad₁ h, ad₂ h]
  have hn : n₁ = n₂ := by
    funext x
    by_cases h : x ∈ c₁
    · exact hneg x h
    · rw [nd₁ h, nd₂ h]
  have hm : m₁ = m₂ := by
    funext x y
    by_cases h : x ∈ c₁ ∧ y ∈ c₁
    · exact hmul x h.1 y h.2
    · rw [not_and_or] at h
      rw [md₁ h, md₂ h]
  subst ha hn hm
  rfl

/-- Elements of a coded commutative ring `R`, carrying a derived Mathlib `CommRing` instance. -/
@[ext]
structure Elem {N : Type w} [L2.Structure N] {M : Model N} (R : CodedCommRing M) where
  /-- Underlying element in `N`. -/
  val : N
  /-- Proof that `val ∈ R.carrier`. -/
  mem : val ∈ R.carrier

instance {N : Type w} [L2.Structure N] {M : Model N} :
    CoeSort (CodedCommRing M) (Type w) :=
  ⟨Elem⟩

section Instances

variable {N : Type w} [L2.Structure N] {M : Model N} (R : CodedCommRing M)

instance instZero : Zero R := ⟨⟨R.zero, R.zero_mem⟩⟩
instance instOne : One R := ⟨⟨R.one, R.one_mem⟩⟩
instance instAdd : Add R := ⟨fun a b => ⟨R.add a.val b.val, R.add_mem a.mem b.mem⟩⟩
instance instNeg : Neg R := ⟨fun a => ⟨R.neg a.val, R.neg_mem a.mem⟩⟩
instance instMul : Mul R := ⟨fun a b => ⟨R.mul a.val b.val, R.mul_mem a.mem b.mem⟩⟩

@[simp] theorem val_zero : (0 : R).val = R.zero := rfl
@[simp] theorem val_one : (1 : R).val = R.one := rfl
@[simp] theorem val_add (a b : R) : (a + b).val = R.add a.val b.val := rfl
@[simp] theorem val_neg (a : R) : (-a).val = R.neg a.val := rfl
@[simp] theorem val_mul (a b : R) : (a * b).val = R.mul a.val b.val := rfl

instance instNontrivial : Nontrivial R :=
  ⟨⟨0, 1, fun h => R.zero_ne_one (congrArg Elem.val h)⟩⟩

instance instCommRing : CommRing R :=
  CommRing.ofMinimalAxioms
    (fun a b c => Elem.ext (R.add_assoc a.mem b.mem c.mem))
    (fun a => Elem.ext (by
      simp only [val_add, val_zero]
      rw [R.add_comm R.zero_mem a.mem, R.add_zero a.mem]))
    (fun a => Elem.ext (R.add_left_neg a.mem))
    (fun a b c => Elem.ext (R.mul_assoc a.mem b.mem c.mem))
    (fun a b => Elem.ext (R.mul_comm a.mem b.mem))
    (fun a => Elem.ext (by
      simp only [val_mul, val_one]
      rw [R.mul_comm R.one_mem a.mem, R.mul_one a.mem]))
    (fun a b c => Elem.ext (R.left_distrib a.mem b.mem c.mem))

@[simp] theorem val_sub (a b : R) : (a - b).val = R.add a.val (R.neg b.val) := by
  rw [sub_eq_add_neg]
  rfl

end Instances

section Ops

variable {N : Type w} [L2.Structure N] {M : Model N}

/-- Graph `{pair (pair x y) (R.add x y) | x, y ∈ R.carrier}` as a coded set in `M`. -/
def addGraph (R : CodedCommRing M) : CodedSet M :=
  ⟨_, R.add_coded⟩

/-- Graph `{pair x (R.neg x) | x ∈ R.carrier}` as a coded set in `M`. -/
def negGraph (R : CodedCommRing M) : CodedSet M :=
  ⟨_, R.neg_coded⟩

/-- Graph `{pair (pair x y) (R.mul x y) | x, y ∈ R.carrier}` as a coded set in `M`. -/
def mulGraph (R : CodedCommRing M) : CodedSet M :=
  ⟨_, R.mul_coded⟩

@[simp] theorem mem_addGraph (R : CodedCommRing M) (p : N) :
    p ∈ R.addGraph ↔ ∃ x ∈ R.carrier, ∃ y ∈ R.carrier, p = L2.pair (L2.pair x y) (R.add x y) :=
  Iff.rfl

@[simp] theorem mem_negGraph (R : CodedCommRing M) (p : N) :
    p ∈ R.negGraph ↔ ∃ x ∈ R.carrier, p = L2.pair x (R.neg x) :=
  Iff.rfl

@[simp] theorem mem_mulGraph (R : CodedCommRing M) (p : N) :
    p ∈ R.mulGraph ↔ ∃ x ∈ R.carrier, ∃ y ∈ R.carrier, p = L2.pair (L2.pair x y) (R.mul x y) :=
  Iff.rfl

/-- An ideal `I ⊆ R.carrier` in `M` [S, Def. III.5.2]. -/
def IsIdeal (R : CodedCommRing M) (I : CodedSet M) : Prop :=
  (I : Set N) ⊆ R.carrier ∧ R.zero ∈ I ∧
  (∀ a ∈ I, ∀ b ∈ I, R.add a b ∈ I) ∧
  (∀ r ∈ R.carrier, ∀ a ∈ I, R.mul r a ∈ I)

/-- A proper ideal `I ⊆ R.carrier` in `M` [S, Def. III.5.2]. -/
def IsProperIdeal (R : CodedCommRing M) (I : CodedSet M) : Prop :=
  R.IsIdeal I ∧ R.one ∉ I

/-- View a coded ideal `I` of `R` as a Mathlib `Ideal R`. -/
def toIdeal (R : CodedCommRing M) (I : CodedSet M) (hI : R.IsIdeal I) : Ideal R where
  carrier := { x : R | x.val ∈ I }
  zero_mem' := hI.2.1
  add_mem' := fun ha hb => hI.2.2.1 _ ha _ hb
  smul_mem' r _ hx := hI.2.2.2 r.val r.mem _ hx

@[simp] theorem mem_toIdeal (R : CodedCommRing M) (I : CodedSet M) (hI : R.IsIdeal I)
    (x : R) :
    x ∈ R.toIdeal I hI ↔ x.val ∈ I :=
  Iff.rfl

theorem toIdeal_ne_top (R : CodedCommRing M) (I : CodedSet M) (hI : R.IsProperIdeal I) :
    R.toIdeal I hI.1 ≠ ⊤ := by
  intro htop
  have h1 : (1 : R) ∈ R.toIdeal I hI.1 := htop ▸ Submodule.mem_top
  exact hI.2 h1

/-- A prime ideal in `R` [S, Def. III.5.3, IV.6.1]. -/
def IsPrimeIdeal (R : CodedCommRing M) (P : CodedSet M) : Prop :=
  R.IsProperIdeal P ∧ ∀ a ∈ R.carrier, ∀ b ∈ R.carrier, R.mul a b ∈ P → a ∈ P ∨ b ∈ P

theorem isPrimeIdeal_iff (R : CodedCommRing M) {P : CodedSet M} (hP : R.IsIdeal P) :
    R.IsPrimeIdeal P ↔ (R.toIdeal P hP).IsPrime := by
  rw [Ideal.isPrime_iff]
  constructor
  · rintro ⟨⟨_, h1⟩, hmul⟩
    refine ⟨?_, fun {x y} hxy => hmul x.val x.mem y.val y.mem hxy⟩
    intro htop
    have hmem : (1 : R) ∈ R.toIdeal P hP := htop ▸ Submodule.mem_top
    exact h1 hmem
  · rintro ⟨hne, hmul⟩
    refine ⟨⟨hP, fun h1 => hne ((Ideal.eq_top_iff_one (R.toIdeal P hP)).mpr h1)⟩,
      fun a ha b hb hab => hmul (x := ⟨a, ha⟩) (y := ⟨b, hb⟩) hab⟩

/-- A maximal ideal in `R` [S, Def. III.5.3]. -/
def IsMaximalIdeal (R : CodedCommRing M) (Max : CodedSet M) : Prop :=
  R.IsProperIdeal Max ∧ ∀ r ∈ R.carrier, r ∉ Max →
    ∃ s ∈ R.carrier, R.add (R.mul r s) (R.neg R.one) ∈ Max

theorem isMaximalIdeal_iff (R : CodedCommRing M) {Max : CodedSet M}
    (hMax : R.IsIdeal Max) :
    R.IsMaximalIdeal Max ↔ (R.toIdeal Max hMax).IsMaximal := by
  rw [Ideal.isMaximal_iff]
  constructor
  · refine fun ⟨⟨_, h1⟩, hinv⟩ => ⟨h1, fun J x hIJ hxMax hxJ => ?_⟩
    obtain ⟨s, hs, hmem⟩ := hinv x.val x.mem hxMax
    have hsub : x * ⟨s, hs⟩ - (x * ⟨s, hs⟩ - 1) = (1 : R) := by ring
    rw [← hsub]
    exact J.sub_mem (J.mul_mem_right ⟨s, hs⟩ hxJ) (hIJ hmem)
  · refine fun ⟨h1, hmax⟩ => ⟨⟨hMax, h1⟩, fun r hr hrMax => ?_⟩
    let x : R := ⟨r, hr⟩
    have h1 : (1 : R) ∈ R.toIdeal Max hMax ⊔ Ideal.span {x} :=
      hmax (R.toIdeal Max hMax ⊔ Ideal.span {x}) x le_sup_left hrMax
        (Ideal.mem_sup_right (Ideal.mem_span_singleton_self x))
    rw [Submodule.mem_sup] at h1
    obtain ⟨m, hm, t, ht, hsum⟩ := h1
    rw [Ideal.mem_span_singleton] at ht
    obtain ⟨s, rfl⟩ := ht
    refine ⟨s.val, s.mem, ?_⟩
    have heq : x * s - 1 = -m := by
      rw [← hsum]
      ring
    have hneg : x * s - 1 ∈ R.toIdeal Max hMax := by
      rw [heq]
      exact (R.toIdeal Max hMax).neg_mem hm
    exact hneg

/-- `R` is a coded integral domain inside `M` [S, III.5.5]. -/
def IsIntegralDomain (R : CodedCommRing M) : Prop :=
  ∀ x ∈ R.carrier, ∀ y ∈ R.carrier, R.mul x y = R.zero → x = R.zero ∨ y = R.zero

theorem isIntegralDomain_iff_isDomain (R : CodedCommRing M) :
    R.IsIntegralDomain ↔ IsDomain R := by
  constructor
  · intro h
    have : NoZeroDivisors R := ⟨fun {a b} hab => by
      rcases h a.val a.mem b.val b.mem (congrArg Elem.val hab) with ha | hb
      · exact Or.inl (Elem.ext ha)
      · exact Or.inr (Elem.ext hb)⟩
    exact NoZeroDivisors.to_isDomain R
  · intro h x hx y hy hxy
    rcases mul_eq_zero.mp (Elem.ext hxy : (⟨x, hx⟩ * ⟨y, hy⟩ : R) = 0) with hx0 | hy0
    · exact Or.inl (congrArg Elem.val hx0)
    · exact Or.inr (congrArg Elem.val hy0)

section OfCommRing

variable {R : Type*} [CommRing R] [Nontrivial R] (e : R ↪ N)
  (hcarrier : Set.range e ∈ M.sets)
  (hadd : { p : N | ∃ a b : R, p = L2.pair (L2.pair (e a) (e b)) (e (a + b)) } ∈ M.sets)
  (hneg : { p : N | ∃ a : R, p = L2.pair (e a) (e (-a)) } ∈ M.sets)
  (hmul : { p : N | ∃ a b : R, p = L2.pair (L2.pair (e a) (e b)) (e (a * b)) } ∈ M.sets)

/-- Embed a Mathlib `CommRing R` into `M` as a `CodedCommRing M` via `e : R ↪ N`, given coded
carrier and operation graphs inside `M.sets`. -/
noncomputable def ofCommRing : CodedCommRing M where
  carrier := ⟨Set.range e, hcarrier⟩
  zero := e 0
  one := e 1
  add x y := Function.extend (Prod.map e e) (fun p => e (p.1 + p.2)) (fun _ => e 0) (x, y)
  neg x := Function.extend e (fun a => e (-a)) (fun _ => e 0) x
  mul x y := Function.extend (Prod.map e e) (fun p => e (p.1 * p.2)) (fun _ => e 0) (x, y)
  zero_mem := ⟨0, rfl⟩
  one_mem := ⟨1, rfl⟩
  zero_ne_one h := _root_.zero_ne_one (e.injective h)
  add_mem {x y} hx hy := by
    obtain ⟨a, rfl⟩ := (hx : x ∈ Set.range e)
    obtain ⟨b, rfl⟩ := (hy : y ∈ Set.range e)
    rw [extend_prod_map]
    exact ⟨a + b, rfl⟩
  neg_mem {x} hx := by
    obtain ⟨a, rfl⟩ := (hx : x ∈ Set.range e)
    rw [e.injective.extend_apply]
    exact ⟨-a, rfl⟩
  mul_mem {x y} hx hy := by
    obtain ⟨a, rfl⟩ := (hx : x ∈ Set.range e)
    obtain ⟨b, rfl⟩ := (hy : y ∈ Set.range e)
    rw [extend_prod_map]
    exact ⟨a * b, rfl⟩
  add_coded := by
    dsimp only [Model.IsCodedFun2]
    convert hadd using 1
    ext p
    simp only [Set.mem_ofPred_eq]
    constructor
    · rintro ⟨x, ⟨a, rfl⟩, y, ⟨b, rfl⟩, rfl⟩
      exact ⟨a, b, by rw [extend_prod_map]⟩
    · rintro ⟨a, b, rfl⟩
      exact ⟨e a, ⟨a, rfl⟩, e b, ⟨b, rfl⟩, by rw [extend_prod_map]⟩
  neg_coded := by
    dsimp only [Model.IsCodedFun]
    convert hneg using 1
    ext p
    simp only [Set.mem_ofPred_eq]
    constructor
    · rintro ⟨x, ⟨a, rfl⟩, rfl⟩
      exact ⟨a, by rw [e.injective.extend_apply]⟩
    · rintro ⟨a, rfl⟩
      exact ⟨e a, ⟨a, rfl⟩, by rw [e.injective.extend_apply]⟩
  mul_coded := by
    dsimp only [Model.IsCodedFun2]
    convert hmul using 1
    ext p
    simp only [Set.mem_ofPred_eq]
    constructor
    · rintro ⟨x, ⟨a, rfl⟩, y, ⟨b, rfl⟩, rfl⟩
      exact ⟨a, b, by rw [extend_prod_map]⟩
    · rintro ⟨a, b, rfl⟩
      exact ⟨e a, ⟨a, rfl⟩, e b, ⟨b, rfl⟩, by rw [extend_prod_map]⟩
  add_dom {x y} h := Function.extend_apply' _ _ _ fun ⟨⟨a, b⟩, hab⟩ =>
    h.elim (fun hx => hx ⟨a, congrArg Prod.fst hab⟩) (fun hy => hy ⟨b, congrArg Prod.snd hab⟩)
  neg_dom {x} hx := Function.extend_apply' _ _ _ hx
  mul_dom {x y} h := Function.extend_apply' _ _ _ fun ⟨⟨a, b⟩, hab⟩ =>
    h.elim (fun hx => hx ⟨a, congrArg Prod.fst hab⟩) (fun hy => hy ⟨b, congrArg Prod.snd hab⟩)
  add_assoc {x y z} hx hy hz := by
    obtain ⟨a, rfl⟩ := (hx : x ∈ Set.range e)
    obtain ⟨b, rfl⟩ := (hy : y ∈ Set.range e)
    obtain ⟨c, rfl⟩ := (hz : z ∈ Set.range e)
    simp only [extend_prod_map, _root_.add_assoc]
  add_comm {x y} hx hy := by
    obtain ⟨a, rfl⟩ := (hx : x ∈ Set.range e)
    obtain ⟨b, rfl⟩ := (hy : y ∈ Set.range e)
    simp only [extend_prod_map, _root_.add_comm]
  add_zero {x} hx := by
    obtain ⟨a, rfl⟩ := (hx : x ∈ Set.range e)
    simp only [extend_prod_map, _root_.add_zero]
  add_left_neg {x} hx := by
    obtain ⟨a, rfl⟩ := (hx : x ∈ Set.range e)
    simp only [e.injective.extend_apply, extend_prod_map, neg_add_cancel]
  mul_assoc {x y z} hx hy hz := by
    obtain ⟨a, rfl⟩ := (hx : x ∈ Set.range e)
    obtain ⟨b, rfl⟩ := (hy : y ∈ Set.range e)
    obtain ⟨c, rfl⟩ := (hz : z ∈ Set.range e)
    simp only [extend_prod_map, _root_.mul_assoc]
  mul_comm {x y} hx hy := by
    obtain ⟨a, rfl⟩ := (hx : x ∈ Set.range e)
    obtain ⟨b, rfl⟩ := (hy : y ∈ Set.range e)
    simp only [extend_prod_map, _root_.mul_comm]
  mul_one {x} hx := by
    obtain ⟨a, rfl⟩ := (hx : x ∈ Set.range e)
    simp only [extend_prod_map, _root_.mul_one]
  left_distrib {x y z} hx hy hz := by
    obtain ⟨a, rfl⟩ := (hx : x ∈ Set.range e)
    obtain ⟨b, rfl⟩ := (hy : y ∈ Set.range e)
    obtain ⟨c, rfl⟩ := (hz : z ∈ Set.range e)
    simp only [extend_prod_map, mul_add]

@[simp] theorem ofCommRing_carrier :
    (ofCommRing e hcarrier hadd hneg hmul).carrier = ⟨Set.range e, hcarrier⟩ :=
  rfl

@[simp] theorem ofCommRing_zero :
    (ofCommRing e hcarrier hadd hneg hmul).zero = e 0 :=
  rfl

@[simp] theorem ofCommRing_one :
    (ofCommRing e hcarrier hadd hneg hmul).one = e 1 :=
  rfl

@[simp] theorem ofCommRing_add (a b : R) :
    (ofCommRing e hcarrier hadd hneg hmul).add (e a) (e b) = e (a + b) := by
  dsimp only [ofCommRing]
  exact extend_prod_map e e _ _ a b

@[simp] theorem ofCommRing_neg (a : R) :
    (ofCommRing e hcarrier hadd hneg hmul).neg (e a) = e (-a) := by
  dsimp only [ofCommRing]
  exact e.injective.extend_apply _ _ a

@[simp] theorem ofCommRing_mul (a b : R) :
    (ofCommRing e hcarrier hadd hneg hmul).mul (e a) (e b) = e (a * b) := by
  dsimp only [ofCommRing]
  exact extend_prod_map e e _ _ a b

/-- Ring isomorphism `R ≃+* ofCommRing e ...` transporting algebraic properties cleanly. -/
noncomputable def ofCommRingEquiv :
    R ≃+* ofCommRing e hcarrier hadd hneg hmul where
  toFun a := ⟨e a, ⟨a, rfl⟩⟩
  invFun x := (x.mem : x.val ∈ Set.range e).choose
  left_inv a := e.injective (Exists.choose_spec (p := fun y => e y = e a) ⟨a, rfl⟩)
  right_inv x := Elem.ext (x.mem : x.val ∈ Set.range e).choose_spec
  map_mul' a b := Elem.ext (ofCommRing_mul e hcarrier hadd hneg hmul a b).symm
  map_add' a b := Elem.ext (ofCommRing_add e hcarrier hadd hneg hmul a b).symm

@[simp] theorem ofCommRingEquiv_apply (a : R) :
    ((ofCommRingEquiv e hcarrier hadd hneg hmul a).val : N) = e a :=
  rfl

@[simp] theorem ofCommRingEquiv_symm_apply (a : R) :
    (ofCommRingEquiv e hcarrier hadd hneg hmul).symm ⟨e a, ⟨a, rfl⟩⟩ = a :=
  (ofCommRingEquiv e hcarrier hadd hneg hmul).symm_apply_apply a

@[simp] theorem apply_ofCommRingEquiv_symm (x : ofCommRing e hcarrier hadd hneg hmul) :
    e ((ofCommRingEquiv e hcarrier hadd hneg hmul).symm x) = x.val :=
  congrArg Elem.val ((ofCommRingEquiv e hcarrier hadd hneg hmul).apply_symm_apply x)

end OfCommRing

theorem ofCommRing_isIntegralDomain {R : Type*} [CommRing R] [IsDomain R]
    (e : R ↪ N) (hcarrier : Set.range e ∈ M.sets)
    (hadd : { p : N | ∃ a b : R, p = L2.pair (L2.pair (e a) (e b)) (e (a + b)) } ∈ M.sets)
    (hneg : { p : N | ∃ a : R, p = L2.pair (e a) (e (-a)) } ∈ M.sets)
    (hmul : { p : N | ∃ a b : R, p = L2.pair (L2.pair (e a) (e b)) (e (a * b)) } ∈ M.sets) :
    (ofCommRing e hcarrier hadd hneg hmul).IsIntegralDomain := by
  intro x hx y hy hxy
  simp only [ofCommRing_carrier, CodedSet.mem_mk] at hx hy
  obtain ⟨a, rfl⟩ := hx
  obtain ⟨b, rfl⟩ := hy
  simp only [ofCommRing_mul, ofCommRing_zero] at hxy
  rcases mul_eq_zero.mp (e.injective hxy) with rfl | rfl <;> simp

end Ops

end CodedCommRing

/-- A coded countable field in `M` [S, Def. II.9.1]. -/
structure CodedField {N : Type w} [L2.Structure N] (M : Model N) extends CodedCommRing M where
  inv_exists : ∀ {x}, x ∈ carrier → x ≠ zero → ∃ y ∈ carrier, mul x y = one

namespace CodedField

@[ext] theorem ext {N : Type w} [L2.Structure N] {M : Model N} {K₁ K₂ : CodedField M}
    (h : K₁.toCodedCommRing = K₂.toCodedCommRing) : K₁ = K₂ := by
  cases K₁; cases K₂; cases h; rfl

instance {N : Type w} [L2.Structure N] {M : Model N} :
    CoeSort (CodedField M) (Type w) :=
  ⟨fun K => CodedCommRing.Elem K.toCodedCommRing⟩

section Instances

variable {N : Type w} [L2.Structure N] {M : Model N} (K : CodedField M)

open Classical in
/-- Chosen multiplicative inverse on a coded field `K`, mapping `0 ↦ 0`. -/
noncomputable instance instInv : Inv K :=
  ⟨fun a =>
    if h : a = 0 then 0
    else
      ⟨(K.inv_exists a.mem fun hv => h (CodedCommRing.Elem.ext hv)).choose,
        (K.inv_exists a.mem fun hv => h (CodedCommRing.Elem.ext hv)).choose_spec.1⟩⟩

open Classical in
/-- Derived `Field` instance on `↥K`, reusing the `CommRing` instance from `K.toCodedCommRing`. -/
noncomputable instance instField : Field K where
  __ := (inferInstance : CommRing K.toCodedCommRing)
  inv := Inv.inv
  mul_inv_cancel a ha := by
    apply CodedCommRing.Elem.ext
    change K.mul a.val (a⁻¹).val = K.one
    dsimp [Inv.inv]
    split_ifs with h
    · exact absurd h ha
    · exact (K.inv_exists a.mem fun hv => ha (CodedCommRing.Elem.ext hv)).choose_spec.2
  inv_zero := by
    apply CodedCommRing.Elem.ext
    dsimp [Inv.inv]
    simp
  nnqsmul := _
  qsmul := _

end Instances

section Ops

variable {N : Type w} [L2.Structure N] {M : Model N}

section OfField

variable {K : Type*} [Field K] (e : K ↪ N)
  (hcarrier : Set.range e ∈ M.sets)
  (hadd : { p : N | ∃ a b : K, p = L2.pair (L2.pair (e a) (e b)) (e (a + b)) } ∈ M.sets)
  (hneg : { p : N | ∃ a : K, p = L2.pair (e a) (e (-a)) } ∈ M.sets)
  (hmul : { p : N | ∃ a b : K, p = L2.pair (L2.pair (e a) (e b)) (e (a * b)) } ∈ M.sets)

/-- Embed a Mathlib `Field K` into `M` as a `CodedField M` via `e : K ↪ N`, given coded carrier
and operation graphs inside `M.sets`. -/
noncomputable def ofField : CodedField M where
  toCodedCommRing := CodedCommRing.ofCommRing e hcarrier hadd hneg hmul
  inv_exists {x} hx hne := by
    simp only [CodedCommRing.ofCommRing_carrier, CodedSet.mem_mk] at hx
    obtain ⟨a, rfl⟩ := hx
    have ha : a ≠ 0 := fun h0 => hne (by simp [h0])
    refine ⟨e a⁻¹, ?_, ?_⟩
    · simp only [CodedCommRing.ofCommRing_carrier, CodedSet.mem_mk]
      exact ⟨a⁻¹, rfl⟩
    · simp [mul_inv_cancel₀ ha]

theorem ofField_toCodedCommRing :
    (ofField e hcarrier hadd hneg hmul).toCodedCommRing =
      CodedCommRing.ofCommRing e hcarrier hadd hneg hmul :=
  rfl

/-- Ring isomorphism `K ≃+* ofField e ...` transporting field properties cleanly. -/
noncomputable def ofFieldEquiv : K ≃+* ofField e hcarrier hadd hneg hmul :=
  CodedCommRing.ofCommRingEquiv e hcarrier hadd hneg hmul

@[simp] theorem ofFieldEquiv_apply (a : K) :
    ((ofFieldEquiv e hcarrier hadd hneg hmul a).val : N) = e a :=
  rfl

@[simp] theorem ofFieldEquiv_symm_apply (a : K) :
    (ofFieldEquiv e hcarrier hadd hneg hmul).symm ⟨e a, ⟨a, rfl⟩⟩ = a :=
  (ofFieldEquiv e hcarrier hadd hneg hmul).symm_apply_apply a

@[simp] theorem apply_ofFieldEquiv_symm (x : ofField e hcarrier hadd hneg hmul) :
    e ((ofFieldEquiv e hcarrier hadd hneg hmul).symm x) = x.val :=
  congrArg CodedCommRing.Elem.val ((ofFieldEquiv e hcarrier hadd hneg hmul).apply_symm_apply x)

end OfField

/-- Every coded field is a coded integral domain, derived from `Field K`. -/
theorem isIntegralDomain (K : CodedField M) : K.toCodedCommRing.IsIntegralDomain := by
  intro x hx y hy hmul
  have h : (⟨x, hx⟩ * ⟨y, hy⟩ : K) = 0 := CodedCommRing.Elem.ext hmul
  rcases _root_.mul_eq_zero.mp h with hx0 | hy0
  · exact Or.inl (congrArg CodedCommRing.Elem.val hx0)
  · exact Or.inr (congrArg CodedCommRing.Elem.val hy0)

end Ops

end CodedField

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

/-- View a coded field `K` as a 1-dimensional `CodedVectorSpace K` over itself. -/
def CodedField.toVectorSpace {N : Type w} [L2.Structure N] {M : Model N}
    (K : CodedField M) : CodedVectorSpace K where
  carrier := K.carrier
  zero := K.zero
  add := K.add
  neg := K.neg
  smul := K.mul
  zero_mem := K.zero_mem
  add_mem := K.add_mem
  neg_mem := K.neg_mem
  smul_mem := K.mul_mem
  add_coded := K.add_coded
  neg_coded := K.neg_coded
  smul_coded := K.mul_coded
  add_dom := K.add_dom
  neg_dom := K.neg_dom
  smul_dom := K.mul_dom
  add_assoc := K.add_assoc
  add_comm := K.add_comm
  add_zero := K.add_zero
  add_left_neg := K.add_left_neg
  smul_add := K.left_distrib
  add_smul {a b v} ha hb hv := by
    rw [K.mul_comm (K.add_mem ha hb) hv, K.left_distrib hv ha hb, K.mul_comm hv ha,
      K.mul_comm hv hb]
  mul_smul := K.mul_assoc
  one_smul {v} hv := by
    rw [K.mul_comm K.one_mem hv, K.mul_one hv]

@[simp] theorem CodedField.toVectorSpace_carrier {N : Type w} [L2.Structure N] {M : Model N}
    (K : CodedField M) : K.toVectorSpace.carrier = K.carrier :=
  rfl

@[simp] theorem CodedField.toVectorSpace_zero {N : Type w} [L2.Structure N] {M : Model N}
    (K : CodedField M) : K.toVectorSpace.zero = K.zero :=
  rfl

@[simp] theorem CodedField.toVectorSpace_add {N : Type w} [L2.Structure N] {M : Model N}
    (K : CodedField M) (x y : N) : K.toVectorSpace.add x y = K.add x y :=
  rfl

@[simp] theorem CodedField.toVectorSpace_neg {N : Type w} [L2.Structure N] {M : Model N}
    (K : CodedField M) (x : N) : K.toVectorSpace.neg x = K.neg x :=
  rfl

@[simp] theorem CodedField.toVectorSpace_smul {N : Type w} [L2.Structure N] {M : Model N}
    (K : CodedField M) (a x : N) : K.toVectorSpace.smul a x = K.mul a x :=
  rfl

namespace CodedVectorSpace

@[ext] theorem ext {N : Type w} [L2.Structure N] {M : Model N} {K : CodedField M}
    {V₁ V₂ : CodedVectorSpace K}
    (hcarrier : V₁.carrier = V₂.carrier) (hzero : V₁.zero = V₂.zero)
    (hadd : ∀ u ∈ V₁.carrier, ∀ v ∈ V₁.carrier, V₁.add u v = V₂.add u v)
    (hneg : ∀ u ∈ V₁.carrier, V₁.neg u = V₂.neg u)
    (hsmul : ∀ a ∈ K.carrier, ∀ v ∈ V₁.carrier, V₁.smul a v = V₂.smul a v) :
    V₁ = V₂ := by
  rcases V₁ with ⟨c₁, z₁, a₁, n₁, s₁, zm₁, am₁, nm₁, sm₁,
    ac₁, nc₁, sc₁, ad₁, nd₁, sd₁, aa₁, acm₁, az₁, aln₁, sa₁, as₁, ms₁, os₁⟩
  rcases V₂ with ⟨c₂, z₂, a₂, n₂, s₂, zm₂, am₂, nm₂, sm₂,
    ac₂, nc₂, sc₂, ad₂, nd₂, sd₂, aa₂, acm₂, az₂, aln₂, sa₂, as₂, ms₂, os₂⟩
  dsimp at hcarrier hzero hadd hneg hsmul
  subst hcarrier hzero
  have ha : a₁ = a₂ := by
    funext u v
    by_cases h : u ∈ c₁ ∧ v ∈ c₁
    · exact hadd u h.1 v h.2
    · rw [not_and_or] at h
      rw [ad₁ h, ad₂ h]
  have hn : n₁ = n₂ := by
    funext u
    by_cases h : u ∈ c₁
    · exact hneg u h
    · rw [nd₁ h, nd₂ h]
  have hs : s₁ = s₂ := by
    funext a v
    by_cases h : a ∈ K.carrier ∧ v ∈ c₁
    · exact hsmul a h.1 v h.2
    · rw [not_and_or] at h
      rw [sd₁ h, sd₂ h]
  subst ha hn hs
  rfl

/-- Elements of a coded vector space `V`, distinct from scalar carriers to avoid diamonds. -/
@[ext]
structure Elem {N : Type w} [L2.Structure N] {M : Model N} {K : CodedField M}
    (V : CodedVectorSpace K) where
  /-- Underlying vector element in `N`. -/
  val : N
  /-- Proof that `val ∈ V.carrier`. -/
  mem : val ∈ V.carrier

instance {N : Type w} [L2.Structure N] {M : Model N} {K : CodedField M} :
    CoeSort (CodedVectorSpace K) (Type w) :=
  ⟨Elem⟩

section Instances

variable {N : Type w} [L2.Structure N] {M : Model N} {K : CodedField M} (V : CodedVectorSpace K)

instance instZero : Zero V := ⟨⟨V.zero, V.zero_mem⟩⟩
instance instAdd : Add V := ⟨fun u v => ⟨V.add u.val v.val, V.add_mem u.mem v.mem⟩⟩
instance instNeg : Neg V := ⟨fun u => ⟨V.neg u.val, V.neg_mem u.mem⟩⟩
instance instSMul : SMul K V := ⟨fun a v => ⟨V.smul a.val v.val, V.smul_mem a.mem v.mem⟩⟩

@[simp] theorem val_zero : (0 : V).val = V.zero := rfl
@[simp] theorem val_add (u v : V) : (u + v).val = V.add u.val v.val := rfl
@[simp] theorem val_neg (u : V) : (-u).val = V.neg u.val := rfl
@[simp] theorem val_smul (a : K) (v : V) : (a • v).val = V.smul a.val v.val := rfl

instance instAddCommGroup : AddCommGroup V :=
  { AddGroup.ofLeftAxioms
      (fun u v w => Elem.ext (V.add_assoc u.mem v.mem w.mem))
      (fun u => Elem.ext (by
        simp only [val_add, val_zero]
        rw [V.add_comm V.zero_mem u.mem, V.add_zero u.mem]))
      (fun u => Elem.ext (V.add_left_neg u.mem)) with
    add_comm := fun u v => Elem.ext (V.add_comm u.mem v.mem) }

@[simp] theorem val_sub (u v : V) : (u - v).val = V.add u.val (V.neg v.val) := by
  rw [sub_eq_add_neg]
  rfl

noncomputable instance instModule : Module K V :=
  Module.ofMinimalAxioms
    (fun r u v => Elem.ext (V.smul_add r.mem u.mem v.mem))
    (fun r s v => Elem.ext (V.add_smul r.mem s.mem v.mem))
    (fun r s v => Elem.ext (V.mul_smul r.mem s.mem v.mem))
    (fun v => Elem.ext (V.one_smul v.mem))

end Instances

section Ops

variable {N : Type w} [L2.Structure N] {M : Model N} {K : CodedField M}

/-- Graph `{pair (pair u v) (V.add u v) | u, v ∈ V.carrier}` as a coded set in `M`. -/
def addGraph (V : CodedVectorSpace K) : CodedSet M :=
  ⟨_, V.add_coded⟩

/-- Graph `{pair u (V.neg u) | u ∈ V.carrier}` as a coded set in `M`. -/
def negGraph (V : CodedVectorSpace K) : CodedSet M :=
  ⟨_, V.neg_coded⟩

/-- Graph `{pair (pair a v) (V.smul a v) | a ∈ K.carrier, v ∈ V.carrier}` as a coded set in `M`.
-/
def smulGraph (V : CodedVectorSpace K) : CodedSet M :=
  ⟨_, V.smul_coded⟩

@[simp] theorem mem_addGraph (V : CodedVectorSpace K) (p : N) :
    p ∈ V.addGraph ↔ ∃ u ∈ V.carrier, ∃ v ∈ V.carrier, p = L2.pair (L2.pair u v) (V.add u v) :=
  Iff.rfl

@[simp] theorem mem_negGraph (V : CodedVectorSpace K) (p : N) :
    p ∈ V.negGraph ↔ ∃ u ∈ V.carrier, p = L2.pair u (V.neg u) :=
  Iff.rfl

@[simp] theorem mem_smulGraph (V : CodedVectorSpace K) (p : N) :
    p ∈ V.smulGraph ↔
      ∃ a ∈ K.carrier, ∃ v ∈ V.carrier, p = L2.pair (L2.pair a v) (V.smul a v) :=
  Iff.rfl

section OfModule

variable {V : Type*} [AddCommGroup V] [Module K V] (e : V ↪ N)
  (hcarrier : Set.range e ∈ M.sets)
  (hadd : { p : N | ∃ u v : V, p = L2.pair (L2.pair (e u) (e v)) (e (u + v)) } ∈ M.sets)
  (hneg : { p : N | ∃ u : V, p = L2.pair (e u) (e (-u)) } ∈ M.sets)
  (hsmul : { p : N | ∃ (a : K) (v : V),
    p = L2.pair (L2.pair a.val (e v)) (e (a • v)) } ∈ M.sets)

/-- Embed a Mathlib `Module K V` into `M` as a `CodedVectorSpace K` via `e : V ↪ N`. -/
noncomputable def ofModule : CodedVectorSpace K :=
  let eK : K ↪ N := ⟨CodedCommRing.Elem.val, fun _ _ h => CodedCommRing.Elem.ext h⟩
  { carrier := ⟨Set.range e, hcarrier⟩
    zero := e 0
    add := fun x y => Function.extend (Prod.map e e) (fun p => e (p.1 + p.2)) (fun _ => e 0) (x, y)
    neg := fun x => Function.extend e (fun u => e (-u)) (fun _ => e 0) x
    smul := fun a v =>
      Function.extend (Prod.map eK e) (fun p => e (p.1 • p.2)) (fun _ => e 0) (a, v)
    zero_mem := ⟨0, rfl⟩
    add_mem := fun {x y} hx hy => by
      obtain ⟨u, rfl⟩ := (hx : x ∈ Set.range e)
      obtain ⟨v, rfl⟩ := (hy : y ∈ Set.range e)
      rw [extend_prod_map]
      exact ⟨u + v, rfl⟩
    neg_mem := fun {x} hx => by
      obtain ⟨u, rfl⟩ := (hx : x ∈ Set.range e)
      rw [e.injective.extend_apply]
      exact ⟨-u, rfl⟩
    smul_mem := fun {a v} ha hv => by
      obtain ⟨u, rfl⟩ := (hv : v ∈ Set.range e)
      change Function.extend (Prod.map eK e) _ _ (eK ⟨a, ha⟩, e u) ∈ Set.range e
      rw [extend_prod_map]
      exact ⟨({ val := a, mem := ha } : K) • u, rfl⟩
    add_coded := by
      dsimp only [Model.IsCodedFun2]
      convert hadd using 1
      ext p
      simp only [Set.mem_ofPred_eq]
      constructor
      · rintro ⟨x, ⟨u, rfl⟩, y, ⟨v, rfl⟩, rfl⟩
        exact ⟨u, v, by rw [extend_prod_map]⟩
      · rintro ⟨u, v, rfl⟩
        exact ⟨e u, ⟨u, rfl⟩, e v, ⟨v, rfl⟩, by rw [extend_prod_map]⟩
    neg_coded := by
      dsimp only [Model.IsCodedFun]
      convert hneg using 1
      ext p
      simp only [Set.mem_ofPred_eq]
      constructor
      · rintro ⟨x, ⟨u, rfl⟩, rfl⟩
        exact ⟨u, by rw [e.injective.extend_apply]⟩
      · rintro ⟨u, rfl⟩
        exact ⟨e u, ⟨u, rfl⟩, by rw [e.injective.extend_apply]⟩
    smul_coded := by
      dsimp only [Model.IsCodedFun2]
      convert hsmul using 1
      ext p
      simp only [Set.mem_ofPred_eq]
      constructor
      · rintro ⟨a, ha, y, ⟨v, rfl⟩, rfl⟩
        exact ⟨⟨a, ha⟩, v, congrArg (L2.pair _) (extend_prod_map eK e _ _ ⟨a, ha⟩ v)⟩
      · rintro ⟨a, v, rfl⟩
        refine ⟨a.val, a.mem, e v, ⟨v, rfl⟩, ?_⟩
        rw [show (a.val, e v) = (eK a, e v) from rfl, extend_prod_map]
    add_dom := fun {u v} h => Function.extend_apply' _ _ _ fun ⟨⟨x, y⟩, hxy⟩ =>
      h.elim (fun hu => hu ⟨x, congrArg Prod.fst hxy⟩) (fun hv => hv ⟨y, congrArg Prod.snd hxy⟩)
    neg_dom := fun {u} hu => Function.extend_apply' _ _ _ hu
    smul_dom := fun {a v} h => Function.extend_apply' _ _ _ fun ⟨⟨c, x⟩, hcx⟩ => by
      have hca : c.val = a := congrArg Prod.fst hcx
      exact h.elim (fun ha => ha (hca ▸ c.mem)) (fun hv => hv ⟨x, congrArg Prod.snd hcx⟩)
    add_assoc := fun {u v w} hu hv hw => by
      obtain ⟨x, rfl⟩ := (hu : u ∈ Set.range e)
      obtain ⟨y, rfl⟩ := (hv : v ∈ Set.range e)
      obtain ⟨z, rfl⟩ := (hw : w ∈ Set.range e)
      simp only [extend_prod_map, _root_.add_assoc]
    add_comm := fun {u v} hu hv => by
      obtain ⟨x, rfl⟩ := (hu : u ∈ Set.range e)
      obtain ⟨y, rfl⟩ := (hv : v ∈ Set.range e)
      simp only [extend_prod_map, _root_.add_comm]
    add_zero := fun {u} hu => by
      obtain ⟨x, rfl⟩ := (hu : u ∈ Set.range e)
      simp only [extend_prod_map, _root_.add_zero]
    add_left_neg := fun {u} hu => by
      obtain ⟨x, rfl⟩ := (hu : u ∈ Set.range e)
      simp only [e.injective.extend_apply, extend_prod_map, neg_add_cancel]
    smul_add := fun {a u v} ha hu hv => by
      obtain ⟨x, rfl⟩ := (hu : u ∈ Set.range e)
      obtain ⟨y, rfl⟩ := (hv : v ∈ Set.range e)
      change Function.extend (Prod.map eK e) _ _
          (eK ⟨a, ha⟩, Function.extend (Prod.map e e) _ _ (e x, e y)) =
        Function.extend (Prod.map e e) _ _
          (Function.extend (Prod.map eK e) _ _ (eK ⟨a, ha⟩, e x),
           Function.extend (Prod.map eK e) _ _ (eK ⟨a, ha⟩, e y))
      simp only [extend_prod_map, _root_.smul_add]
    add_smul := fun {a b v} ha hb hv => by
      obtain ⟨x, rfl⟩ := (hv : v ∈ Set.range e)
      change Function.extend (Prod.map eK e) _ _ (eK (⟨a, ha⟩ + ⟨b, hb⟩), e x) =
        Function.extend (Prod.map e e) _ _
          (Function.extend (Prod.map eK e) _ _ (eK ⟨a, ha⟩, e x),
           Function.extend (Prod.map eK e) _ _ (eK ⟨b, hb⟩, e x))
      simp only [extend_prod_map, _root_.add_smul]
    mul_smul := fun {a b v} ha hb hv => by
      obtain ⟨x, rfl⟩ := (hv : v ∈ Set.range e)
      change Function.extend (Prod.map eK e) _ _ (eK (⟨a, ha⟩ * ⟨b, hb⟩), e x) =
        Function.extend (Prod.map eK e) _ _
          (eK ⟨a, ha⟩, Function.extend (Prod.map eK e) _ _ (eK ⟨b, hb⟩, e x))
      simp only [extend_prod_map, _root_.smul_smul]
    one_smul := fun {v} hv => by
      obtain ⟨x, rfl⟩ := (hv : v ∈ Set.range e)
      change Function.extend (Prod.map eK e) _ _ (eK 1, e x) = e x
      simp only [extend_prod_map, _root_.one_smul] }

@[simp] theorem ofModule_carrier :
    (ofModule e hcarrier hadd hneg hsmul).carrier = ⟨Set.range e, hcarrier⟩ :=
  rfl

@[simp] theorem ofModule_zero :
    (ofModule e hcarrier hadd hneg hsmul).zero = e 0 :=
  rfl

@[simp] theorem ofModule_add (u v : V) :
    (ofModule e hcarrier hadd hneg hsmul).add (e u) (e v) = e (u + v) := by
  dsimp only [ofModule]
  exact extend_prod_map e e _ _ u v

@[simp] theorem ofModule_neg (u : V) :
    (ofModule e hcarrier hadd hneg hsmul).neg (e u) = e (-u) := by
  dsimp only [ofModule]
  exact e.injective.extend_apply _ _ u

@[simp] theorem ofModule_smul (a : K) (v : V) :
    (ofModule e hcarrier hadd hneg hsmul).smul a.val (e v) = e (a • v) := by
  dsimp only [ofModule]
  let eK : K ↪ N := ⟨CodedCommRing.Elem.val, fun _ _ h => CodedCommRing.Elem.ext h⟩
  change Function.extend (Prod.map eK e) _ _ (eK a, e v) = _
  exact extend_prod_map eK e _ _ a v

/-- `K`-linear equivalence `V ≃ₗ[K] ofModule e ...` transporting module properties cleanly. -/
noncomputable def ofModuleEquiv :
    V ≃ₗ[K] ofModule e hcarrier hadd hneg hsmul where
  toFun u := ⟨e u, ⟨u, rfl⟩⟩
  invFun x := (x.mem : x.val ∈ Set.range e).choose
  left_inv u := e.injective (Exists.choose_spec (p := fun y => e y = e u) ⟨u, rfl⟩)
  right_inv x := Elem.ext (x.mem : x.val ∈ Set.range e).choose_spec
  map_add' u v := Elem.ext (ofModule_add e hcarrier hadd hneg hsmul u v).symm
  map_smul' a u := Elem.ext (ofModule_smul e hcarrier hadd hneg hsmul a u).symm

@[simp] theorem ofModuleEquiv_apply (u : V) :
    ((ofModuleEquiv e hcarrier hadd hneg hsmul u).val : N) = e u :=
  rfl

@[simp] theorem ofModuleEquiv_symm_apply (u : V) :
    (ofModuleEquiv e hcarrier hadd hneg hsmul).symm ⟨e u, ⟨u, rfl⟩⟩ = u :=
  (ofModuleEquiv e hcarrier hadd hneg hsmul).symm_apply_apply u

@[simp] theorem apply_ofModuleEquiv_symm (x : ofModule e hcarrier hadd hneg hsmul) :
    e ((ofModuleEquiv e hcarrier hadd hneg hsmul).symm x) = x.val :=
  congrArg Elem.val ((ofModuleEquiv e hcarrier hadd hneg hsmul).apply_symm_apply x)

end OfModule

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

end Ops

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

/-! ## Layer 4: Big Three bundles and the Zoo -/

/-- Partial Big Three bundle for `WKL₀` over `RCA₀` (those formalized in `Suggested.lean`; the
full Layer 4 list adds completeness [2.1] and boundedness/EVT/uniform continuity [3.4]). -/
theorem bigThree_WKL0_bundle {N : Type w} [L2.Structure N] {M : SecondOrder.Model N}
    [M ⊨ RCA0] :
    List.TFAE
      [ M ⊨ WKL0
      , ModelsPrimeIdeal M
      , ModelsHeineBorel M ] := by
  sorry

/-- Big Three bundle for `ACA₀` over `RCA₀` across combinatorics, algebra, and analysis. -/
theorem bigThree_ACA0_bundle {N : Type w} [L2.Structure N] {M : SecondOrder.Model N}
    [M ⊨ RCA0] :
    List.TFAE
      [ M ⊨ ACA0
      , M ⊨ sigma0kCA 1
      , ModelsKL M
      , ModelsRT M (L2.numOfNat 3) (L2.numOfNat 2)
      , ModelsMaximalIdeal M
      , ModelsIntegralDomainMaximalIdeal M
      , ModelsVectorSpaceBasis M
      , ModelsMCT M
      , ModelsBW M ] := by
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
