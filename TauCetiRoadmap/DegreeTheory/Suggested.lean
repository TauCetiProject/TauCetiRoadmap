module

public import Mathlib
public import TauCeti.Computability.SacksSplitting.Degree
public import TauCeti.Computability.Jump.Iterate
public import TauCeti.Computability.Hierarchy.Post
public import TauCeti.Computability.FriedbergMuchnik.Basic
public import TauCeti.Computability.SingleOracle.Substitution.Basic

/-!
# The Turing degrees, minimal degrees and infinite injury: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
This file prototypes the interfaces whose shape decides the rest of the roadmap: the carrier of
set degrees, the global and local degree structures, the true path of a tree of strategies, the
preservation and permanence lemmas of infinite-injury constructions, and the headline theorems.

Substrate: Mathlib's `TuringReducible` and `TuringDegree` (degrees of partial functions), Tau
Ceti's set oracle `Set.oracle`, join `Set.turingJoin`, jump `Set.jump`, the degree lemmas
`TauCeti.turingDegree_le_iff` and `TauCeti.toAntisymmetrization_eq_bot_iff`, and the arithmetical
hierarchy `TauCeti.ArithmeticalHierarchy.IsSigma`.

Definitions:
* `PExt`: extension of partial values (§0.1);
* `zeroOn D`: `0` on `D` and undefined off `D`; `SetDegree`, the degrees of sets, with its join,
  bottom, `SetDegree.of` and `SetDegree.jump` (§0.2);
* `zeroJump`, `IsCE`: the degree `0′` and the c.e. degrees (§0.3);
* `IsExactPair`, `IsMinimal`, `IsMinimalPair` (§0.4);
* `initSeg`, `IsOneGeneric`: initial segments and `1`-generic sets (§1.1);
* `column`, `joinExcept`, `IsVeryIndependent`: columns and very independent sequences (§1.3);
* `TruePath.Visits`, `TruePath.LeftVisits`, `TruePath.IsLiminfOutcome`, `TruePath.HasLiminfs`,
  `TruePath.DecisionStages`, `TruePath.TerminalVisits`, `TruePath.liminfOutcome`,
  `TruePath.truePath`, `TruePath.LeftOf`, `TruePath.InitializedAt`, `TruePath.RestraintChangesAt`,
  `TruePath.InjuredAt` (§3.1);
* `TruePath.MillerOutcome` and Miller's stage guesses `TruePath.Miller.guess` (§3.2);
* `Preservation.Successive`, `Preservation.Hyp` (§3.3);
* `TrueStages.limSet`, `TrueStages.IsTrueStage`, `TrueStages.Survives`, `TrueStages.Permanent`,
  `TrueStages.Commitment`, `TrueStages.Current`, `TrueStages.HatConvention` (§3.4);
* `Normalization.sim`, `Normalization.recUse`, `Normalization.normStage`,
  `Normalization.Converges`: the normalized stage approximation and its recorded uses (§3.6).

Not prototyped: the conditions of §§1.1–1.5 beyond `1`-genericity, the function trees of Layer 2,
the iterated trees of strategies of §3.5, and the constructions of Layer 4.

Proved: oracle extension, the constant simulation and the Check of §0.1; the Checks of §0.2 (no set
degree covers `⊥` among the degrees of partial functions; a partial degree above `⊥` bounding no
nonzero set degree); the join, bottom and jump of `SetDegree`; the Friedberg–Muchnik Check of §0.3;
the corollaries of §1.2 (cone avoidance from its `1`-generic form, a minimal pair below `0′` from a
low one); the corollaries of §1.4 from Spector's theorem; the Check of §2.2 (`SetDegree` is not
densely ordered); the corollaries of §2.3 (a minimal set degree contains no c.e. set; `R ⊊ D(≤0′)`);
everything in §§3.1–3.4; in §3.6 the properties of the normalized stage approximation, not the
index transformation `e ↦ ê`; the corollaries of §§4.2–4.4 from the headline statements.

Admitted, with `sorry`: every other theorem below.
-/

@[expose] public section

open TauCeti

namespace TauCetiRoadmap.DegreeTheory

/-! ### §0.1 Oracle extension -/

/-- `x` is extended by `y`: every value of `x` is a value of `y`. -/
def PExt (x y : Part ℕ) : Prop := ∀ a ∈ x, a ∈ y

theorem PExt.bind {x y : Part ℕ} {k k' : ℕ → Part ℕ} (hxy : PExt x y)
    (hk : ∀ b, PExt (k b) (k' b)) : PExt (x >>= k) (y >>= k') := by
  intro a ha
  simp only [Part.bind_eq_bind, Part.mem_bind_iff] at ha ⊢
  obtain ⟨b, hb, hab⟩ := ha
  exact ⟨b, hxy b hb, hk b a hab⟩

theorem PExt.seq {x y x' y' : Part ℕ} (hx : PExt x x') (hy : PExt y y') :
    PExt (Nat.pair <$> x <*> y) (Nat.pair <$> x' <*> y') := by
  intro a ha
  simp only [Seq.seq, Part.map_eq_map, Part.mem_bind_iff, Part.mem_map_iff] at ha ⊢
  obtain ⟨g, ⟨b, hb, rfl⟩, c, hc, rfl⟩ := ha
  exact ⟨_, ⟨b, hx b hb, rfl⟩, c, hy c hc, rfl⟩

theorem PExt.rfind {p q : ℕ → Part ℕ} (h : ∀ m, PExt (p m) (q m)) :
    ∀ a ∈ Nat.rfind (fun m => (fun k => decide (k = 0)) <$> p m),
      a ∈ Nat.rfind (fun m => (fun k => decide (k = 0)) <$> q m) := by
  intro a ha
  have ha := Nat.mem_rfind.1 ha
  have hm : ∀ m (bb : Bool), bb ∈ (fun k => decide (k = 0)) <$> p m →
      bb ∈ (fun k => decide (k = 0)) <$> q m := by
    intro m bb hb
    simp only [Part.map_eq_map, Part.mem_map_iff] at hb ⊢
    obtain ⟨c, hc, rfl⟩ := hb
    exact ⟨c, h m c hc, rfl⟩
  exact Nat.mem_rfind.2 ⟨hm a _ ha.1, fun hlt => hm _ _ (ha.2 hlt)⟩

/-- **Oracle extension (§0.1).** If `h` extends `f` pointwise, every function recursive in `f` is
extended by a function recursive in `h`: run the same program with oracle `h`. -/
theorem exists_ext_of_ext {f h : ℕ →. ℕ} (hfh : ∀ n, PExt (f n) (h n)) {g : ℕ →. ℕ}
    (hg : Nat.RecursiveIn {f} g) : ∃ g', Nat.RecursiveIn {h} g' ∧ ∀ n, PExt (g n) (g' n) := by
  induction hg with
  | zero => exact ⟨_, .zero, fun _ _ ha => ha⟩
  | succ => exact ⟨_, .succ, fun _ _ ha => ha⟩
  | left => exact ⟨_, .left, fun _ _ ha => ha⟩
  | right => exact ⟨_, .right, fun _ _ ha => ha⟩
  | oracle g hg =>
    rw [Set.mem_singleton_iff] at hg
    subst hg
    exact ⟨h, .oracle h rfl, hfh⟩
  | pair _ _ ihf ihh =>
    obtain ⟨f', hf', ef⟩ := ihf
    obtain ⟨h', hh', eh⟩ := ihh
    exact ⟨_, .pair hf' hh', fun n => PExt.seq (ef n) (eh n)⟩
  | comp _ _ ihf ihh =>
    obtain ⟨f', hf', ef⟩ := ihf
    obtain ⟨h', hh', eh⟩ := ihh
    exact ⟨_, .comp hf' hh', fun n => PExt.bind (eh n) ef⟩
  | prec _ _ ihf ihh =>
    obtain ⟨f', hf', ef⟩ := ihf
    obtain ⟨h', hh', eh⟩ := ihh
    refine ⟨_, .prec hf' hh', fun p => ?_⟩
    simp only
    induction (Nat.unpair p).2 with
    | zero => exact ef _
    | succ y ih => exact PExt.bind ih fun i => eh _
  | rfind _ ihf =>
    obtain ⟨f', hf', ef⟩ := ihf
    exact ⟨_, .rfind hf', fun a => PExt.rfind fun m => ef _⟩

/-- **Constant simulation (§0.1).** A total function computable from an oracle that is extended by
a constant function is partial computable. -/
theorem turingReducible_partrec_of_le_const {f : ℕ →. ℕ} {s : ℕ}
    (hf : ∀ n, PExt (f n) (Part.some s))
    {g : ℕ → ℕ} (hg : TuringReducible (g : ℕ →. ℕ) f) : Partrec (g : ℕ →. ℕ) := by
  rw [TuringReducible, RecursiveIn.iff_nat] at hg
  obtain ⟨g', hg', e⟩ := exists_ext_of_ext hf hg
  have : (g : ℕ →. ℕ) = g' := funext fun n => (Part.eq_some_iff.2 (e n _ (Part.mem_some _))).symm
  rw [this]
  exact (RecursiveIn.iff_nat.2 hg').partrec_of_const

/-! ### §0.2 Set degrees -/

/-- The degree of a partial function in Mathlib's `TuringDegree`. -/
abbrev toDeg (f : ℕ →. ℕ) : TuringDegree := toAntisymmetrization TuringReducible f

/-- `0` on `D`, undefined off `D`. -/
def zeroOn (D : Set ℕ) : ℕ →. ℕ := fun n => ⟨n ∈ D, fun _ => 0⟩

theorem zeroOn_ext_zero (D : Set ℕ) (n : ℕ) : PExt (zeroOn D n) (Part.some 0) := by
  rintro a ⟨-, rfl⟩
  exact Part.mem_some _

/-- A partial computable `zeroOn D` has c.e. domain. -/
theorem rePred_of_partrec_zeroOn {D : Set ℕ} (h : Partrec (zeroOn D)) : REPred (· ∈ D) := by
  refine (h.map (Computable.const ()).to₂).of_eq fun n => ?_
  ext u
  simp [zeroOn, Part.mem_assert_iff, Part.mem_mk_iff]

/-- **Check (§0.1).** Oracle extension does not give reducibility: the constant `0` extends
`zeroOn X`, but for `X` not c.e., `zeroOn X` is not reducible to it. -/
theorem not_zeroOn_turingReducible_const {X : Set ℕ} (hX : ¬REPred (· ∈ X)) :
    ¬TuringReducible (zeroOn X) (fun _ => Part.some 0) := fun h =>
  hX (rePred_of_partrec_zeroOn (TuringReducible.partrec_of_const h))

/-- `zeroOn D` is computable from the oracle of `D`: search for a witness that `n ∈ D`. -/
theorem zeroOn_turingReducible (D : Set ℕ) : TuringReducible (zeroOn D) D.oracle := by
  classical
  have hc : ComputableIn {D.oracle} fun q : ℕ × ℕ => (D.indicator 1 q.1 == (1 : ℕ)) :=
    ComputableIn.comp
      ((Primrec.beq.comp Primrec.id (Primrec.const (1 : ℕ))).to_comp.computableIn)
      (ComputableIn.comp (Set.computableIn_indicator D) ComputableIn.fst)
  have hr := RecursiveIn.rfind (p := fun n (_ : ℕ) => Part.some (D.indicator 1 n == 1)) hc
  refine hr.of_eq fun n => Eq.symm ?_
  ext a
  constructor
  · rintro ⟨hn, rfl⟩
    have hn : n ∈ D := hn
    exact Nat.mem_rfind.2 ⟨by simp [hn], fun h => absurd h (Nat.not_lt_zero _)⟩
  · intro h
    obtain ⟨h1, h2⟩ := Nat.mem_rfind.1 h
    have hn : n ∈ D := by
      by_contra hn
      simp [hn] at h1
    refine ⟨hn, ?_⟩
    rcases Nat.eq_zero_or_pos a with ha | ha
    · exact ha.symm
    · have := h2 ha
      simp [hn] at this

/-- Every set degree below `deg (zeroOn D)` is `⊥`. -/
theorem eq_bot_of_le_toDeg_zeroOn {D B : Set ℕ} (h : toDeg B.oracle ≤ toDeg (zeroOn D)) :
    toDeg B.oracle = ⊥ := by
  rw [turingDegree_le_iff] at h
  have hp := turingReducible_partrec_of_le_const (zeroOn_ext_zero D)
    (g := B.indicator 1) (by rwa [← Set.oracle_eq_indicator])
  rw [← Set.oracle_eq_indicator] at hp
  exact toAntisymmetrization_eq_bot_iff.2 hp

/-- **Check (§0.2).** For noncomputable `A`, choose `D ∈ {A, Aᶜ}` not c.e.; then
`⊥ < deg (zeroOn D) < deg A` among the degrees of partial functions. -/
theorem toDeg_zeroOn_mem_Ioo {A : Set ℕ} (hA : ¬ComputablePred (· ∈ A)) :
    ∃ D, (D = A ∨ D = Aᶜ) ∧ toDeg (zeroOn D) ∈ Set.Ioo ⊥ (toDeg A.oracle) := by
  classical
  have : ¬REPred (· ∈ A) ∨ ¬REPred (· ∈ Aᶜ) := by
    by_contra! h
    exact hA (ComputablePred.computable_iff_re_compl_re.2 ⟨h.1, h.2⟩)
  obtain ⟨D, hD, hDre⟩ : ∃ D, (D = A ∨ D = Aᶜ) ∧ ¬REPred (· ∈ D) := by
    rcases this with h | h
    · exact ⟨A, .inl rfl, h⟩
    · exact ⟨Aᶜ, .inr rfl, h⟩
  have hDA : TuringReducible D.oracle A.oracle := by
    rcases hD with rfl | rfl
    · exact .rfl
    · exact Set.oracle_compl_turingReducible A
  refine ⟨D, hD, ?_, ?_⟩
  · refine bot_lt_iff_ne_bot.2 fun h => hDre ?_
    exact rePred_of_partrec_zeroOn (toAntisymmetrization_eq_bot_iff.1 h)
  · refine lt_of_le_of_ne (turingDegree_le_iff.2 ((zeroOn_turingReducible D).trans hDA))
      fun h => hA ?_
    have := eq_bot_of_le_toDeg_zeroOn (D := D) (B := A) h.ge
    rw [toAntisymmetrization_eq_bot_iff, Set.partrec_oracle_iff] at this
    exact this

/-- **Check (§0.2).** No set degree covers `⊥` among the degrees of partial functions. -/
theorem not_bot_covBy_toDeg_oracle (A : Set ℕ) : ¬(⊥ : TuringDegree) ⋖ toDeg A.oracle := by
  intro h
  have hA : ¬ComputablePred (· ∈ A) := fun hc => h.lt.ne' <|
    toAntisymmetrization_eq_bot_iff.2 ((Set.partrec_oracle_iff A).2 hc)
  obtain ⟨D, -, h₁, h₂⟩ := toDeg_zeroOn_mem_Ioo hA
  exact h.2 h₁ h₂

/-- **Check (§0.2).** `0` off the halting set: its degree is above `⊥`, and every set degree below
it is `⊥`. -/
theorem halting_compl_check :
    ⊥ < toDeg (zeroOn (∅ : Set ℕ).jumpᶜ) ∧
      ∀ B : Set ℕ, toDeg B.oracle ≤ toDeg (zeroOn (∅ : Set ℕ).jumpᶜ) → toDeg B.oracle = ⊥ := by
  refine ⟨bot_lt_iff_ne_bot.2 fun h => ?_, fun B => eq_bot_of_le_toDeg_zeroOn⟩
  have hre := rePred_of_partrec_zeroOn (toAntisymmetrization_eq_bot_iff.1 h)
  classical
  exact Set.not_computablePred_mem_jump ∅
    (ComputablePred.computable_iff_re_compl_re.2 ⟨Set.rePred_mem_jump_empty, hre⟩)

/-- The degrees of sets, inside Mathlib's degrees of partial functions. -/
def SetDegree : Type := {d : TuringDegree // ∃ A : Set ℕ, toDeg A.oracle = d}

namespace SetDegree

noncomputable instance : SemilatticeSup SetDegree :=
  Subtype.semilatticeSup fun {_ _} ⟨A, hA⟩ ⟨B, hB⟩ =>
    ⟨A.turingJoin B, by
      rw [← hA, ← hB]; exact TuringDegree.toAntisymmetrization_oracle_turingJoin A B⟩

noncomputable instance : OrderBot SetDegree :=
  Subtype.orderBot ⟨∅, toAntisymmetrization_oracle_empty⟩

/-- The degree of a set. -/
noncomputable def of (A : Set ℕ) : SetDegree := ⟨toDeg A.oracle, A, rfl⟩

@[simp] theorem val_of (A : Set ℕ) : (of A).val = toDeg A.oracle := rfl

@[simp] theorem val_bot : (⊥ : SetDegree).val = ⊥ := rfl

theorem of_le_of {A B : Set ℕ} : of A ≤ of B ↔ TuringReducible A.oracle B.oracle :=
  turingDegree_le_iff

theorem of_eq_of {A B : Set ℕ} : of A = of B ↔ TuringEquivalent A.oracle B.oracle :=
  ⟨fun h => ⟨of_le_of.1 h.le, of_le_of.1 h.ge⟩,
    fun h => le_antisymm (of_le_of.2 h.1) (of_le_of.2 h.2)⟩

theorem of_sup (A B : Set ℕ) : of (A.turingJoin B) = of A ⊔ of B :=
  Subtype.ext (TuringDegree.toAntisymmetrization_oracle_turingJoin A B)

theorem of_empty : of ∅ = ⊥ := Subtype.ext toAntisymmetrization_oracle_empty

theorem exists_eq_of (d : SetDegree) : ∃ A, of A = d :=
  let ⟨A, hA⟩ := d.2
  ⟨A, Subtype.ext hA⟩

theorem of_eq_bot_iff {A : Set ℕ} : of A = ⊥ ↔ ComputablePred (· ∈ A) := by
  rw [← Set.partrec_oracle_iff, ← toAntisymmetrization_eq_bot_iff]
  exact Subtype.ext_iff

open Oracle.Single in
/-- For partial functions `f ≤_T g`, the diagonal halting set `{e | Φ_e^f(e)↓}` reduces one-one,
hence Turing, to `{e | Φ_e^g(e)↓}`: substitute a program computing `f` from `g` for the oracle
instruction of `Φ_e`, and fix the input `e`. -/
theorem turingReducible_diagonal {f g : ℕ →. ℕ} (h : TuringReducible f g) :
    TuringReducible {e | (Code.eval f (Denumerable.ofNat Code e) e).Dom}.oracle
      {e | (Code.eval g (Denumerable.ofNat Code e) e).Dom}.oracle := by
  obtain ⟨d, rfl⟩ := Code.exists_code.1 (RecursiveIn.iff_nat.1 h)
  refine ManyOneReducible.turingReducible_oracle
    ⟨fun e => ((Denumerable.ofNat Code e).subst d).haltingIndex e,
      (Code.primrec₂_haltingIndex.comp
        (Code.primrec₂_subst.comp (Primrec.ofNat Code) (Primrec.const d)) Primrec.id).to_comp,
      fun e => ?_⟩
  simp

open Oracle.Single in
/-- The jump of a set degree: the degree of the diagonal halting set `{e | Φ_e^f(e)↓}` relative to
any partial function `f` of the degree, which does not depend on `f` (`turingReducible_diagonal`);
for the oracle of a set `A` this set is `A′`. -/
noncomputable def jump (d : SetDegree) : SetDegree :=
  ⟨Quotient.lift (fun f => toDeg {e | (Code.eval f (Denumerable.ofNat Code e) e).Dom}.oracle)
      (fun _ _ (h : AntisymmRel TuringReducible _ _) =>
        le_antisymm (turingDegree_le_iff.2 (turingReducible_diagonal h.1))
          (turingDegree_le_iff.2 (turingReducible_diagonal h.2))) d.1,
    let ⟨A, hA⟩ := d.2
    ⟨A.jump, by
      rw [← hA, show A.jump = {e | (Code.eval A.oracle (Denumerable.ofNat Code e) e).Dom} from
        Set.ext fun _ => Set.mem_jump]
      rfl⟩⟩

theorem jump_of (A : Set ℕ) : jump (of A) = of A.jump := by
  have e : {e | (Oracle.Single.Code.eval A.oracle (Denumerable.ofNat _ e) e).Dom} = A.jump :=
    Set.ext fun _ => Set.mem_jump.symm
  exact Subtype.ext (congrArg (fun X : Set ℕ => toDeg X.oracle) e)

theorem lt_jump (d : SetDegree) : d < jump d := by
  obtain ⟨A, rfl⟩ := d.exists_eq_of
  rw [jump_of, lt_iff_le_not_ge, of_le_of, of_le_of]
  exact ⟨Set.turingReducible_jump A, Set.not_jump_turingReducible A⟩

theorem jump_mono : Monotone jump := by
  intro d e h
  obtain ⟨A, rfl⟩ := d.exists_eq_of
  obtain ⟨B, rfl⟩ := e.exists_eq_of
  rw [jump_of, jump_of, of_le_of]
  exact Set.turingReducible_jump_jump (of_le_of.1 h)

end SetDegree

open SetDegree

/-! ### §0.3 `0′` and the c.e. degrees -/

/-- The degree `0′` of the halting set. -/
noncomputable def zeroJump : SetDegree := of (∅ : Set ℕ).jump

/-- `d` is a **c.e. degree**: the degree of a c.e. set. -/
def IsCE (d : SetDegree) : Prop := ∃ A : Set ℕ, REPred (· ∈ A) ∧ of A = d

/-- Every c.e. degree lies below `0′`. -/
theorem IsCE.le_zeroJump {d : SetDegree} (hd : IsCE d) : d ≤ zeroJump := by
  obtain ⟨A, hA, rfl⟩ := hd
  exact of_le_of.2 (Set.turingReducible_jump_of_rePred ∅ hA)

/-- The c.e. degrees are closed under joins. -/
theorem IsCE.sup {d e : SetDegree} (hd : IsCE d) (he : IsCE e) : IsCE (d ⊔ e) := by
  sorry

/-- `⊥` and `0′` are c.e. degrees. -/
theorem isCE_bot : IsCE ⊥ :=
  ⟨∅, ((Set.turingReducible_empty_iff ∅).1 .rfl).to_re, of_empty⟩

theorem isCE_zeroJump : IsCE zeroJump := ⟨_, Set.rePred_mem_jump_empty, rfl⟩

/-- **Check (§0.3).** The c.e. degrees are not linearly ordered (Friedberg–Muchnik). -/
theorem exists_isCE_incomparable : ∃ a b : SetDegree, IsCE a ∧ IsCE b ∧ ¬a ≤ b ∧ ¬b ≤ a := by
  obtain ⟨A, B, hA, hB, hAB, hBA⟩ := TauCeti.friedberg_muchnik
  exact ⟨of A, of B, ⟨A, hA, rfl⟩, ⟨B, hB, rfl⟩, fun h => hAB (of_le_of.1 h),
    fun h => hBA (of_le_of.1 h)⟩

/-! ### §0.4 Ideals, exact pairs, minimal degrees and minimal pairs -/

/-- `b, c` is an **exact pair** for the ideal generated by the sequence `a`: the degrees below both
`b` and `c` are exactly the degrees below some `a n`. -/
def IsExactPair (a : ℕ → SetDegree) (b c : SetDegree) : Prop :=
  ∀ x, x ≤ b ∧ x ≤ c ↔ ∃ n, x ≤ a n

/-- A **minimal degree** covers `⊥`. -/
def IsMinimal (d : SetDegree) : Prop := ⊥ ⋖ d

/-- A **minimal pair**: two nonzero degrees whose only common lower bound is `⊥`. -/
def IsMinimalPair (a b : SetDegree) : Prop :=
  ⊥ < a ∧ ⊥ < b ∧ ∀ x, x ≤ a → x ≤ b → x = ⊥

/-! ### §1.1 Finite extensions and `1`-generic sets -/

/-- The initial segment of length `n` of the characteristic function of `G`. -/
noncomputable def initSeg (G : Set ℕ) (n : ℕ) : List Bool := by
  classical exact List.ofFn fun i : Fin n => decide ((i : ℕ) ∈ G)

/-- `G` is **`1`-generic**: for every c.e. set `W` of strings, some initial segment of `G` lies in
`W` or has no extension in `W`. -/
def IsOneGeneric (G : Set ℕ) : Prop :=
  ∀ W : Set (List Bool), REPred (· ∈ W) →
    ∃ n, initSeg G n ∈ W ∨ ∀ σ ∈ W, ¬initSeg G n <+: σ

/-- A `1`-generic set computable from `∅′`. -/
theorem exists_isOneGeneric_le_zeroJump : ∃ G, IsOneGeneric G ∧ of G ≤ zeroJump := by
  sorry

/-- No `1`-generic set is c.e. -/
theorem not_rePred_of_isOneGeneric {G : Set ℕ} (hG : IsOneGeneric G) : ¬REPred (· ∈ G) := by
  sorry

/-! ### §1.2 Cone avoidance and a minimal pair in `D` -/

/-- **Cone avoidance**, `1`-generic form: every noncomputable `A` has an incomparable `B`
computable from `A′` (Shore, Thm 5.2.2), and the construction also meets the `1`-genericity
requirements, so `B` may be taken `1`-generic, hence not c.e. -/
theorem exists_isOneGeneric_incomparable_le_jump {A : Set ℕ} (hA : ¬ComputablePred (· ∈ A)) :
    ∃ B, IsOneGeneric B ∧ of B ≤ of A.jump ∧ ¬of A ≤ of B ∧ ¬of B ≤ of A := by
  sorry

/-- **Cone avoidance** (Shore, Thm 5.2.2): every noncomputable `A` has an incomparable `B`
computable from `A′`. -/
theorem exists_incomparable_le_jump {A : Set ℕ} (hA : ¬ComputablePred (· ∈ A)) :
    ∃ B, of B ≤ of A.jump ∧ ¬of A ≤ of B ∧ ¬of B ≤ of A :=
  (exists_isOneGeneric_incomparable_le_jump hA).imp fun _ h => h.2

/-- A minimal pair of low degrees (Shore, Thm 5.2.9 and Exercise 5.2.11). -/
theorem exists_isMinimalPair_low :
    ∃ a b, IsMinimalPair a b ∧ jump a = zeroJump ∧ jump b = zeroJump := by
  sorry

/-- A minimal pair below `0′`. -/
theorem exists_isMinimalPair_le_zeroJump :
    ∃ a b, IsMinimalPair a b ∧ a ≤ zeroJump ∧ b ≤ zeroJump := by
  obtain ⟨a, b, h, ha, hb⟩ := exists_isMinimalPair_low
  exact ⟨a, b, h, ha ▸ (lt_jump a).le, hb ▸ (lt_jump b).le⟩

/-! ### §1.3 Independent sets and embeddings -/

/-- The column `G^[i] = {x | ⟨i, x⟩ ∈ G}`. -/
def column (G : Set ℕ) (i : ℕ) : Set ℕ := {x | Nat.pair i x ∈ G}

/-- The join `⊕_{j ≠ i} A j` of all members of the sequence but the `i`th. -/
def joinExcept (A : ℕ → Set ℕ) (i : ℕ) : Set ℕ :=
  {n | n.unpair.1 ≠ i ∧ n.unpair.2 ∈ A n.unpair.1}

/-- A sequence of sets is **very independent** (Shore, Def. 5.1.25): no member is computable from
the join of all the others. -/
def IsVeryIndependent (A : ℕ → Set ℕ) : Prop :=
  ∀ i, ¬TuringReducible (A i).oracle (joinExcept A i).oracle

/-- The columns of a `1`-generic set are very independent (Shore, Prop. 6.2.23). -/
theorem isVeryIndependent_column {G : Set ℕ} (hG : IsOneGeneric G) :
    IsVeryIndependent (column G) := by
  sorry

/-- **Every countable partial order embeds into `D(≤0′)`** (Shore, Cor. 5.1.23). -/
theorem exists_orderEmbedding_le_zeroJump (P : Type) [PartialOrder P] [Countable P] :
    ∃ f : P ↪o SetDegree, ∀ p, f p ≤ zeroJump := by
  sorry

/-! ### §1.4 Exact pairs -/

/-- **Spector's exact pair theorem**: every ascending sequence of set degrees has an exact pair for
the ideal it generates. -/
theorem exists_exactPair {a : ℕ → SetDegree} (ha : Monotone a) :
    ∃ b c, IsExactPair a b c := by
  sorry

/-- The members of the sequence lie below both halves of an exact pair. -/
theorem IsExactPair.le {a : ℕ → SetDegree} {b c : SetDegree} (h : IsExactPair a b c) (n : ℕ) :
    a n ≤ b ∧ a n ≤ c :=
  (h (a n)).2 ⟨n, le_rfl⟩

/-- A degree bounding a strictly increasing sequence lies below no single term. -/
theorem not_le_of_forall_le {a : ℕ → SetDegree} (ha : StrictMono a) {u : SetDegree}
    (hu : ∀ n, a n ≤ u) (n : ℕ) : ¬u ≤ a n := fun h =>
  (ha (Nat.lt_succ_self n)).not_ge ((hu _).trans h)

/-- **A strictly increasing sequence of set degrees has no least upper bound.** -/
theorem not_isLUB_range_of_strictMono {a : ℕ → SetDegree} (ha : StrictMono a) (u : SetDegree) :
    ¬IsLUB (Set.range a) u := by
  intro hu
  obtain ⟨b, c, hbc⟩ := exists_exactPair ha.monotone
  have hub : ∀ n, a n ≤ u := fun n => hu.1 ⟨n, rfl⟩
  obtain ⟨n, hn⟩ := (hbc u).1
    ⟨hu.2 (by rintro _ ⟨n, rfl⟩; exact (hbc.le n).1),
      hu.2 (by rintro _ ⟨n, rfl⟩; exact (hbc.le n).2)⟩
  exact not_le_of_forall_le ha hub n hn

/-- The iterated jumps of `∅` form a strictly increasing sequence of set degrees. -/
theorem strictMono_of_iterate_jump : StrictMono fun n => of (Set.jump^[n] ∅) :=
  fun _ _ h => Subtype.coe_lt_coe.1 (Set.strictMono_degree_iterate_jump ∅ h)

/-- **Some pair of set degrees has no greatest lower bound**: an exact pair for the iterated jumps
of `∅`. -/
theorem exists_no_isGLB : ∃ b c : SetDegree, ∀ m, ¬IsGLB {b, c} m := by
  have ha := strictMono_of_iterate_jump
  obtain ⟨b, c, hbc⟩ := exists_exactPair ha.monotone
  refine ⟨b, c, fun m hm => ?_⟩
  have hlow : ∀ n, of (Set.jump^[n] ∅) ≤ m := fun n =>
    hm.2 (by rintro _ (rfl | rfl); exacts [(hbc.le n).1, (hbc.le n).2])
  obtain ⟨n, hn⟩ := (hbc m).1 ⟨hm.1 (Set.mem_insert _ _), hm.1 (by simp)⟩
  exact not_le_of_forall_le ha hlow n hn

/-- **The set degrees are not a lattice**: no binary operation gives greatest lower bounds. -/
theorem not_exists_inf : ¬∃ inf : SetDegree → SetDegree → SetDegree,
    ∀ b c, IsGLB {b, c} (inf b c) := by
  rintro ⟨inf, hinf⟩
  obtain ⟨b, c, h⟩ := exists_no_isGLB
  exact h _ (hinf b c)

/-! ### §1.5 Jump inversion -/

/-- **Friedberg jump inversion** (Shore, Thm 5.3.1): every degree above `0′` is a jump `b′` with
`b ⊔ 0′ = b′`. -/
theorem friedberg_jump_inversion {d : SetDegree} (hd : zeroJump ≤ d) :
    ∃ b, jump b = d ∧ b ⊔ zeroJump = d := by
  sorry

/-- **Shoenfield jump inversion** (Shore, Thm 5.3.5): every set that is `Σ⁰₂` and computes `∅′` is
Turing equivalent to the jump of a set computable from `∅′`. -/
theorem shoenfield_jump_inversion {J : Set ℕ} (hJ : ArithmeticalHierarchy.IsSigma ∅ 2 (· ∈ J))
    (hJ' : zeroJump ≤ of J) : ∃ B, of B ≤ zeroJump ∧ of B.jump = of J := by
  sorry

/-! ### §§2.2–2.3 Minimal degrees -/

/-- **Spector's theorem** (Shore, Thm 9.2.21 and Exercise 9.2.37): every set degree has a minimal
cover computable from its double jump. -/
theorem exists_covBy_le_jump_jump (c : SetDegree) : ∃ d, c ⋖ d ∧ d ≤ jump (jump c) := by
  sorry

/-- `0′` is the jump of `⊥`. -/
theorem jump_bot : jump ⊥ = zeroJump := by
  rw [← of_empty, jump_of]
  rfl

/-- **Spector's minimal degree**, below `0″`. -/
theorem exists_isMinimal_le_jump_zeroJump : ∃ d, IsMinimal d ∧ d ≤ jump zeroJump := by
  obtain ⟨d, hd, hle⟩ := exists_covBy_le_jump_jump ⊥
  exact ⟨d, hd, jump_bot ▸ hle⟩

/-- **Check (§2.2).** The set degrees are not dense: a minimal degree has nothing strictly between
it and `⊥`. -/
theorem not_denselyOrdered : ¬DenselyOrdered SetDegree := by
  intro h
  obtain ⟨d, hd, -⟩ := exists_isMinimal_le_jump_zeroJump
  obtain ⟨c, h₁, h₂⟩ := exists_between hd.lt
  exact hd.2 h₁ h₂

/-- **Sacks's minimal degree below `0′`** (Shore, Thm 9.3.1). -/
theorem exists_isMinimal_le_zeroJump : ∃ d, IsMinimal d ∧ d ≤ zeroJump := by
  sorry

/-- **A minimal set degree contains no c.e. set.** Transfer of Tau Ceti's
`exists_low_degree_mem_Ioo`: the intermediate degree it supplies is the degree of a set. -/
theorem not_rePred_of_isMinimal {B : Set ℕ} (h : IsMinimal (of B)) : ¬REPred (· ∈ B) := by
  intro hB
  have hnc : ¬ComputablePred (· ∈ B) := fun hc => h.lt.ne' (of_eq_bot_iff.2 hc)
  obtain ⟨A, -, -, h₀, h₁⟩ := exists_low_degree_mem_Ioo hB hnc
  exact h.2 (c := of A) (Subtype.coe_lt_coe.1 h₀) (Subtype.coe_lt_coe.1 h₁)

/-- A minimal degree is not c.e. -/
theorem not_isCE_of_isMinimal {d : SetDegree} (h : IsMinimal d) : ¬IsCE d := by
  rintro ⟨B, hB, rfl⟩
  exact not_rePred_of_isMinimal h hB

/-- **`R ⊊ D(≤0′)`**: some degree below `0′` is not c.e. -/
theorem exists_le_zeroJump_not_isCE : ∃ d, d ≤ zeroJump ∧ ¬IsCE d := by
  obtain ⟨d, hd, hle⟩ := exists_isMinimal_le_zeroJump
  exact ⟨d, hle, not_isCE_of_isMinimal hd⟩

end TauCetiRoadmap.DegreeTheory

/-! ### §§3.1–3.2 Trees of strategies, the true path, and Miller's outcome tree -/

namespace TauCetiRoadmap.DegreeTheory.TruePath

open Set

variable {O : Type*} [LinearOrder O]

/-! ### Prefix bookkeeping -/

omit [LinearOrder O] in
theorem eq_of_append_singleton_prefix {β : List O} {a b : O} {l : List O}
    (ha : β ++ [a] <+: l) (hb : β ++ [b] <+: l) : a = b := by
  have hlen : (β ++ [a]).length ≤ (β ++ [b]).length := by simp
  have := (List.prefix_of_prefix_length_le ha hb hlen).eq_of_length (by simp)
  simpa using this

/-! ### Visits, liminf outcomes and the true path -/

variable (δ : ℕ → List O)

/-- The stages whose guess passes through `β`. -/
def Visits (β : List O) : Set ℕ := {s | β <+: δ s}

/-- The stages whose guess passes through `β ⌢ o'` for an outcome `o'` left of `o`. -/
def LeftVisits (β : List O) (o : O) : Set ℕ := {s | ∃ o' < o, β ++ [o'] <+: δ s}

/-- `o` is the (attained) liminf outcome of `β`. -/
def IsLiminfOutcome (β : List O) (o : O) : Prop :=
  (Visits δ (β ++ [o])).Infinite ∧ (LeftVisits δ β o).Finite

/-- **The hypothesis.** Every node visited infinitely often has an attained liminf outcome: an
outcome `o` with `(Visits δ (β ++ [o])).Infinite` and `(LeftVisits δ β o).Finite`. -/
def HasLiminfs : Prop :=
  ∀ β, (Visits δ β).Infinite → ∃ o, IsLiminfOutcome δ β o

/-- The **decision stages** of `β`: visits whose guess extends `β` properly, and so records an
outcome of `β`. -/
def DecisionStages (β : List O) : Set ℕ := {s | β <+: δ s ∧ β.length < (δ s).length}

/-- The **terminal visits** of `β`: stages whose guess is `β` itself, recording no outcome. -/
def TerminalVisits (β : List O) : Set ℕ := {s | δ s = β}

variable {δ} in
omit [LinearOrder O] in
theorem visits_eq_union (β : List O) :
    Visits δ β = DecisionStages δ β ∪ TerminalVisits δ β := by
  ext s
  simp only [Visits, DecisionStages, TerminalVisits, Set.mem_ofPred_eq, Set.mem_union]
  constructor
  · intro hs
    by_cases hl : β.length < (δ s).length
    · exact Or.inl ⟨hs, hl⟩
    · exact Or.inr (hs.eq_of_length (le_antisymm hs.length_le (not_lt.1 hl))).symm
  · rintro (⟨hs, -⟩ | hs)
    · exact hs
    · exact hs ▸ List.prefix_refl _

variable {δ} in
omit [LinearOrder O] in
/-- A node with finitely many terminal visits and infinitely many visits has infinitely many
decision stages. -/
theorem infinite_decisionStages {β : List O} (hV : (Visits δ β).Infinite)
    (hT : (TerminalVisits δ β).Finite) : (DecisionStages δ β).Infinite := by
  rw [visits_eq_union] at hV
  exact fun hD => hV (hD.union hT)

variable {δ} in
omit [LinearOrder O] in
/-- When the guess at stage `s` has length `s`, a node has at most one terminal visit. -/
theorem terminalVisits_subset_of_length (hlen : ∀ s, (δ s).length = s) (β : List O) :
    TerminalVisits δ β ⊆ {β.length} := by
  intro s hs
  simp only [TerminalVisits, Set.mem_ofPred_eq] at hs
  simp [← hs, hlen]

variable {δ} in
omit [LinearOrder O] in
theorem mem_decisionStages_of_prefix {β : List O} {o : O} {s : ℕ} (h : β ++ [o] <+: δ s) :
    s ∈ DecisionStages δ β :=
  ⟨(List.prefix_append _ _).trans h, by have := h.length_le; simp at this; omega⟩

variable {δ}

/-- The liminf outcome is unique. -/
theorem IsLiminfOutcome.unique {β : List O} {o o' : O} (h : IsLiminfOutcome δ β o)
    (h' : IsLiminfOutcome δ β o') : o = o' := by
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hlt
  · exact h.1 (h'.2.subset fun s hs => ⟨o, hlt, hs⟩)
  · exact h'.1 (h.2.subset fun s hs => ⟨o', hlt, hs⟩)

/-- The liminf outcome of a node `β` that has one: the entry at position `|β|` of the guess at the
least stage whose guess passes through `β ⌢ o` for a liminf outcome `o` of `β`. -/
noncomputable def liminfOutcome {β : List O} (hβ : ∃ o, IsLiminfOutcome δ β o) : O :=
  (δ (sInf {s | ∃ o, IsLiminfOutcome δ β o ∧ β ++ [o] <+: δ s}))[β.length]'(by
    obtain ⟨o, ho⟩ := hβ
    obtain ⟨s, hs⟩ := ho.1.nonempty
    obtain ⟨o', -, h'⟩ := Nat.sInf_mem (s := {s | ∃ o, IsLiminfOutcome δ β o ∧ β ++ [o] <+: δ s})
      ⟨s, o, ho, hs⟩
    have := h'.length_le
    simp at this
    omega)

/-- `liminfOutcome` is a liminf outcome: the guess at that least stage passes through `β ⌢ o`, so
its entry at position `|β|` is `o`. -/
theorem isLiminfOutcome_liminfOutcome {β : List O} (hβ : ∃ o, IsLiminfOutcome δ β o) :
    IsLiminfOutcome δ β (liminfOutcome hβ) := by
  obtain ⟨o, ho⟩ := hβ
  obtain ⟨s, hs⟩ := ho.1.nonempty
  obtain ⟨o', ho', h'⟩ := Nat.sInf_mem (s := {s | ∃ o, IsLiminfOutcome δ β o ∧ β ++ [o] <+: δ s})
    ⟨s, o, ho, hs⟩
  have e := h'.getElem (i := β.length) (by simp)
  simp only [List.getElem_append_right le_rfl, List.getElem_singleton, Nat.sub_self] at e
  rw [liminfOutcome, ← e]
  exact ho'

/-- Nodes of the true path, built by recursion and carrying their infinite visits. -/
noncomputable def truePathNode (h : HasLiminfs δ) : ℕ → {β : List O // (Visits δ β).Infinite}
  | 0 => ⟨[], by simpa [Visits] using Set.infinite_univ⟩
  | n + 1 =>
    let β := truePathNode h n
    ⟨β.1 ++ [liminfOutcome (h β.1 β.2)], (isLiminfOutcome_liminfOutcome (h β.1 β.2)).1⟩

/-- The true path: the liminf outcome at its `n`th node. -/
noncomputable def truePath (h : HasLiminfs δ) (n : ℕ) : O :=
  liminfOutcome (h (truePathNode h n).1 (truePathNode h n).2)

variable (h : HasLiminfs δ)

/-- The `n`th node of the true path. -/
noncomputable abbrev node (n : ℕ) : List O := (truePathNode h n).1

theorem node_zero : node h 0 = [] := rfl

theorem node_succ (n : ℕ) : node h (n + 1) = node h n ++ [truePath h n] := rfl

theorem length_node (n : ℕ) : (node h n).length = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [node_succ, ih]

theorem node_prefix_node {m n : ℕ} (hmn : m ≤ n) : node h m <+: node h n := by
  induction n, hmn using Nat.le_induction with
  | base => exact List.prefix_refl _
  | succ n _ ih => exact ih.trans (by rw [node_succ]; exact List.prefix_append _ _)

/-- **True-path nodes are visited infinitely often.** -/
theorem infinite_visits_node (n : ℕ) : (Visits δ (node h n)).Infinite := (truePathNode h n).2

/-- **The true path consists of liminf outcomes.** -/
theorem isLiminfOutcome_truePath (n : ℕ) : IsLiminfOutcome δ (node h n) (truePath h n) :=
  isLiminfOutcome_liminfOutcome _

/-- A prefix of a true-path node is the true-path node of its length. -/
theorem eq_node_of_prefix {β : List O} {n : ℕ} (hβ : β <+: node h n) :
    β = node h β.length := by
  have hle : β.length ≤ n := by simpa [length_node] using hβ.length_le
  have hp := node_prefix_node h hle
  exact (List.prefix_of_prefix_length_le hβ hp (by simp [length_node])).eq_of_length
    (by simp [length_node])

/-! ### Left of a node -/

/-- `γ` lies **strictly left of** `β`: they branch at a common node `η`, `γ` through an outcome
left of `β`'s. -/
def LeftOf (γ β : List O) : Prop :=
  ∃ η o o', o' < o ∧ η ++ [o'] <+: γ ∧ η ++ [o] <+: β

theorem LeftOf.mono {γ γ' β : List O} (h : LeftOf γ β) (hγ : γ <+: γ') : LeftOf γ' β := by
  obtain ⟨η, o, o', hlt, h₁, h₂⟩ := h
  exact ⟨η, o, o', hlt, h₁.trans hγ, h₂⟩

/-- A guess left of a prefix of the true path passes left of some true-path node. -/
theorem mem_leftVisits_of {γ η : List O} {o o' : O} {n : ℕ} {s : ℕ} (hlt : o' < o)
    (hγ : η ++ [o'] <+: γ) (hs : γ <+: δ s) (hβ : η ++ [o] <+: node h n) :
    ∃ k < n, s ∈ LeftVisits δ (node h k) (truePath h k) := by
  have e := eq_node_of_prefix h hβ
  have hk : η.length < n := by
    have := hβ.length_le
    simp [length_node] at this
    omega
  rw [List.length_append, List.length_singleton, node_succ] at e
  obtain ⟨hη, ho⟩ := List.append_inj e (by simp [length_node])
  rw [List.singleton_inj] at ho
  refine ⟨η.length, hk, o', ho ▸ hlt, ?_⟩
  rw [← hη]
  exact hγ.trans hs

/-- The stages at which the guess lies left of the `n`th true-path node are finitely many. -/
theorem finite_leftOf_node (n : ℕ) : {s | LeftOf (δ s) (node h n)}.Finite := by
  refine ((Finset.range n).finite_toSet.biUnion
    fun k _ => (isLiminfOutcome_truePath h k).2).subset ?_
  rintro s ⟨η, o, o', hlt, h₁, h₂⟩
  obtain ⟨k, hk, hs⟩ := mem_leftVisits_of h hlt h₁ (List.prefix_refl _) h₂
  exact Set.mem_biUnion (Finset.mem_coe.2 (Finset.mem_range.2 hk)) hs

/-- `γ` lies strictly left of the true path. -/
def LeftOfPath (γ : List O) : Prop := ∃ n, LeftOf γ (node h n)

/-- **Nodes strictly left of the true path are visited only finitely often.** -/
theorem finite_visits_of_leftOfPath {γ : List O} (hγ : LeftOfPath h γ) :
    (Visits δ γ).Finite := by
  obtain ⟨n, hn⟩ := hγ
  exact (finite_leftOf_node h n).subset fun s hs => hn.mono hs

/-- The true path is the leftmost path visited infinitely often: no node left of it is. -/
theorem not_leftOfPath_of_infinite {γ : List O} (hγ : (Visits δ γ).Infinite) :
    ¬LeftOfPath h γ := fun hl => hγ (finite_visits_of_leftOfPath h hl)

/-! ### Initialization, restraint and injury -/

variable (δ) in
/-- `β` is **initialized** at stage `s` when the guess `δ s` lies strictly left of `β`. -/
def InitializedAt (β : List O) (s : ℕ) : Prop := LeftOf (δ s) β

/-- **A true-path node is initialized only finitely often.** -/
theorem finite_initializedAt (n : ℕ) : {s | InitializedAt δ (node h n) s}.Finite :=
  finite_leftOf_node h n

/-- The restraint `r β` of `β` **changes** at stage `s`. -/
def RestraintChangesAt (r : List O → ℕ → ℕ) (β : List O) (s : ℕ) : Prop := r β (s + 1) ≠ r β s

/-- `β` is **injured** at stage `s`: the action `act s` taken with the guess `δ s` (a node and the
number it enumerates) enumerates a number below the use `β` protects. In Miller's construction the
action taken with `δ s = f_s` is the action of stage `s + 1`, chosen below `f_s`. -/
def InjuredAt (act : ℕ → Option (List O × ℕ)) (use : List O → ℕ → ℕ) (β : List O) (s : ℕ) :
    Prop :=
  ∃ γ x, act s = some (γ, x) ∧ γ ≠ β ∧ x < use β s

omit [LinearOrder O] in
/-- An infinite set of stages has infinitely many stages beyond any bound. -/
theorem infinite_inter_Ici {V : Set ℕ} (hV : V.Infinite) (N : ℕ) : (V ∩ Set.Ici N).Infinite := by
  refine Set.Infinite.mono ?_ (hV.sdiff (Set.finite_Iio N))
  intro s hs
  exact ⟨hs.1, Set.mem_Ici.2 (not_lt.1 hs.2)⟩

omit [LinearOrder O] in
/-- A function changing at finitely many stages is eventually constant. -/
theorem eventually_const_of_finite_changes {r : ℕ → ℕ} (hr : {s | r (s + 1) ≠ r s}.Finite) :
    ∃ N, ∀ s ≥ N, r s = r N := by
  obtain ⟨N, hN⟩ := hr.bddAbove
  refine ⟨N + 1, fun s hs => ?_⟩
  induction s, hs using Nat.le_induction with
  | base => rfl
  | succ s hs ih =>
    rw [← ih]
    by_contra hne
    have := hN hne
    omega

/-- **Restraint stabilizes on the true path** when it changes only at stages that initialize the
node. For Miller's construction, apply this to the *virtual* restraint of `β`: the current maximum
of the uses `u_α` of the nodes `α` left of `β` and of the nodes `α ⊂ β` with `β(|α|) ≠ ∞`. Such a
use grows only at a stage whose guess passes through `α ⌢ ∞`, which lies left of `β`. Miller's
stored `R_β` is recomputed at the visits of `β`, so it changes at visits, and it equals the virtual
restraint there. -/
theorem eventually_const_restraint {r : List O → ℕ → ℕ} (n : ℕ)
    (hr : ∀ s, RestraintChangesAt r (node h n) s → InitializedAt δ (node h n) (s + 1)) :
    ∃ N, ∀ s ≥ N, r (node h n) s = r (node h n) N := by
  refine eventually_const_of_finite_changes ?_
  refine ((finite_initializedAt h n).preimage (Nat.succ_injective.injOn)).subset ?_
  exact fun s hs => hr s hs

/-- **Injuries from the left are finitely many**: the node acting in `act s` lies on the guess
`δ s` the action is taken with (in Miller's construction, the action of stage `s + 1` is chosen
below `f_s`). -/
theorem finite_injuredFromLeft {act : ℕ → Option (List O × ℕ)} {use : List O → ℕ → ℕ}
    (hact : ∀ s γ x, act s = some (γ, x) → γ <+: δ s) (n : ℕ) :
    {s | ∃ γ x, act s = some (γ, x) ∧ x < use (node h n) s ∧ LeftOf γ (node h n)}.Finite :=
  (finite_initializedAt h n).subset fun _ ⟨γ, x, hs, _, hl⟩ => hl.mono (hact _ γ x hs)

end TauCetiRoadmap.DegreeTheory.TruePath

namespace TauCetiRoadmap.DegreeTheory.TruePath

variable {O : Type*} [LinearOrder O]

/-- **Restraint protects against nodes to the right.** If every acting node enumerates above its
own restraint, and a node's restraint bounds the uses of the nodes to its left, then no node to
the right of `β` injures `β`. -/
theorem not_injuredAt_of_restraint {act : ℕ → Option (List O × ℕ)} {use r : List O → ℕ → ℕ}
    (hact : ∀ s γ x, act s = some (γ, x) → r γ s < x)
    (hr : ∀ s β γ, LeftOf β γ → use β s ≤ r γ s) {β : List O} {s : ℕ}
    (hright : ∀ γ x, act s = some (γ, x) → LeftOf β γ) : ¬InjuredAt act use β s := by
  rintro ⟨γ, x, hs, -, hx⟩
  have := hr s β γ (hright γ x hs)
  have := hact s γ x hs
  omega

/-! ### Miller's outcomes -/

/-- Miller's outcomes (§32, pp. 68–69): `act`, `wait` for positive nodes; `∞` and `l < ω` for
negative nodes. -/
inductive MillerOutcome
  | act
  | wait
  | inf
  | fin (l : ℕ)
  deriving DecidableEq

namespace MillerOutcome

/-- The order key: `act < wait < ∞ < ⋯ < fin 2 < fin 1 < fin 0`. Outcomes of the two kinds never
occur at the same node, so only `act < wait` and `∞ < ⋯ < 1 < 0` matter. -/
def key : MillerOutcome → ℕ ×ₗ ℕᵒᵈ
  | act => toLex (0, OrderDual.toDual 0)
  | wait => toLex (1, OrderDual.toDual 0)
  | inf => toLex (2, OrderDual.toDual 0)
  | fin l => toLex (3, OrderDual.toDual l)

theorem key_injective : Function.Injective key := by
  intro a b h
  cases a <;> cases b <;> simp_all [key]

instance : LinearOrder MillerOutcome := LinearOrder.lift' key key_injective

theorem lt_iff (a b : MillerOutcome) : a < b ↔ key a < key b := Iff.rfl

@[simp] theorem act_le (a : MillerOutcome) : act ≤ a := by
  rw [← not_lt, lt_iff]; cases a <;> simp [key, Prod.Lex.toLex_lt_toLex]

@[simp] theorem not_lt_inf_of {a : MillerOutcome} (ha : a = inf ∨ ∃ l, a = fin l) : ¬a < inf := by
  rcases ha with rfl | ⟨l, rfl⟩ <;> simp [lt_iff, key, Prod.Lex.toLex_lt_toLex]

theorem fin_lt_fin {l m : ℕ} : fin l < fin m ↔ m < l := by
  simp [lt_iff, key, Prod.Lex.toLex_lt_toLex]

theorem eq_act_of_lt_wait {a : MillerOutcome} (h : a < wait) : a = act := by
  cases a <;> simp_all [lt_iff, key, Prod.Lex.toLex_lt_toLex]

theorem inf_lt_fin (l : ℕ) : inf < fin l := by simp [lt_iff, key, Prod.Lex.toLex_lt_toLex]

end MillerOutcome

open MillerOutcome

variable {δ : ℕ → List MillerOutcome}

/-- A guess through `β ⌢ o'` is a decision stage of `β`, at which `o'` is the recorded outcome. -/
theorem mem_decisionStages_and_eq {β : List MillerOutcome} {out : ℕ → MillerOutcome}
    (hout : ∀ s ∈ DecisionStages δ β, β ++ [out s] <+: δ s) {s : ℕ} {o' : MillerOutcome}
    (hs : β ++ [o'] <+: δ s) : s ∈ DecisionStages δ β ∧ o' = out s :=
  have hv := mem_decisionStages_of_prefix hs
  ⟨hv, eq_of_append_singleton_prefix hs (hout s hv)⟩

/-- **Negative nodes.** At the decision stages of `β`, the outcome is `∞` or the current value of
the length of agreement `c` (its value after the stage); `c` is monotone and changes only at a
decision stage with outcome `∞` (Miller: `l_α` is incremented exactly when `α` is visited with
outcome `∞`). Then `β` has a liminf outcome: `∞`, or the final value `c N` of `c`. -/
theorem isLiminfOutcome_of_counter {β : List MillerOutcome} (hD : (DecisionStages δ β).Infinite)
    (out : ℕ → MillerOutcome) (hout : ∀ s ∈ DecisionStages δ β, β ++ [out s] <+: δ s)
    (c : ℕ → ℕ) (hc : Monotone c)
    (hval : ∀ s ∈ DecisionStages δ β, out s = inf ∨ out s = fin (c s))
    (hgrow : ∀ s, c (s + 1) ≠ c s → s + 1 ∈ DecisionStages δ β ∧ out (s + 1) = inf) :
    IsLiminfOutcome δ β inf ∨
      ∃ N, (∀ s ≥ N, c s = c N) ∧ IsLiminfOutcome δ β (fin (c N)) := by
  by_cases hI : {s | s ∈ DecisionStages δ β ∧ out s = inf}.Infinite
  · refine Or.inl ⟨Set.Infinite.mono ?_ hI, ?_⟩
    · rintro s ⟨hv, ho⟩
      exact ho ▸ hout s hv
    refine Set.finite_empty.subset ?_
    rintro s ⟨o', hlt, hs⟩
    obtain ⟨hv, rfl⟩ := mem_decisionStages_and_eq hout hs
    exact (not_lt_inf_of ((hval s hv).imp id fun h => ⟨_, h⟩) hlt).elim
  · rw [Set.not_infinite] at hI
    obtain ⟨N, hN⟩ := hI.bddAbove
    have hconst : ∀ s ≥ N, c s = c N := by
      intro s hs
      induction s, hs using Nat.le_induction with
      | base => rfl
      | succ s hs ih =>
        rw [← ih]
        by_contra hne
        have := hN (hgrow s hne)
        omega
    have hle : ∀ s, c s ≤ c N := fun s => by
      rcases le_total s N with h | h
      · exact hc h
      · exact (hconst s h).le
    refine Or.inr ⟨N, hconst, ?_, ?_⟩
    · refine Set.Infinite.mono ?_ (infinite_inter_Ici hD (N + 1))
      rintro s ⟨hv, hs⟩
      simp only [Set.mem_Ici] at hs
      rcases hval s hv with ho | ho
      · have := hN ⟨hv, ho⟩
        omega
      · rw [← hconst s (by omega), ← ho]
        exact hout s hv
    · refine hI.subset ?_
      rintro s ⟨o', hlt, hs⟩
      obtain ⟨hv, rfl⟩ := mem_decisionStages_and_eq hout hs
      refine ⟨hv, ?_⟩
      rcases hval s hv with ho | ho
      · exact ho
      · rw [ho, fin_lt_fin] at hlt
        exact absurd (hle s) (not_le.2 hlt)

/-- **Positive nodes.** At the decision stages of `β`, the outcome is `act` once the requirement
has acted and `wait` before. Then `β` has a liminf outcome. -/
theorem isLiminfOutcome_of_acted {β : List MillerOutcome} (hD : (DecisionStages δ β).Infinite)
    (out : ℕ → MillerOutcome) (hout : ∀ s ∈ DecisionStages δ β, β ++ [out s] <+: δ s)
    (acted : ℕ → Prop) [DecidablePred acted] (hmono : ∀ s, acted s → acted (s + 1))
    (hval : ∀ s ∈ DecisionStages δ β, out s = if acted s then act else wait) :
    ∃ o, IsLiminfOutcome δ β o := by
  by_cases hA : ∃ s₀, acted s₀
  · obtain ⟨s₀, hs₀⟩ := hA
    have hge : ∀ s ≥ s₀, acted s := fun s hs => by
      induction s, hs using Nat.le_induction with
      | base => exact hs₀
      | succ s _ ih => exact hmono s ih
    refine ⟨act, ?_, Set.finite_empty.subset fun s ⟨o', hlt, _⟩ => (not_lt.2 (act_le o') hlt)⟩
    refine Set.Infinite.mono ?_ (infinite_inter_Ici hD s₀)
    rintro s ⟨hv, hs⟩
    have := hval s hv
    simp only [hge s hs, ↓reduceIte] at this
    exact this ▸ hout s hv
  · simp only [not_exists] at hA
    refine ⟨wait, Set.Infinite.mono (fun s hv => ?_) hD, Set.finite_empty.subset ?_⟩
    · have := hval s hv
      simp only [hA s, ↓reduceIte] at this
      exact this ▸ hout s hv
    · rintro s ⟨o', hlt, hs⟩
      obtain ⟨hv, rfl⟩ := mem_decisionStages_and_eq hout hs
      have := hval s hv
      simp only [hA s, ↓reduceIte, eq_act_of_lt_wait hlt] at this
      exact absurd this (by decide)

/-! ### Checks -/

/-- **The hypothesis is needed.** If the root's outcomes are `fin 0, fin 1, fin 2, …`, each once,
no outcome is visited infinitely often: the liminf would be `∞`, which is never visited. -/
theorem not_hasLiminfs_increasing : ¬HasLiminfs (fun s => [fin s]) := by
  intro h
  obtain ⟨o, ho, -⟩ := h [] (by simpa [Visits] using Set.infinite_univ)
  refine ho (Set.Subsingleton.finite ?_)
  intro s hs t ht
  simp only [Visits, List.nil_append, Set.mem_ofPred_eq, List.cons_prefix_cons,
    List.nil_prefix, and_true] at hs ht
  rw [hs] at ht
  exact MillerOutcome.fin.inj ht

/-- **Nodes right of the true path may be initialized infinitely often.** With guesses
alternating between `∞` and `0` at the root, the root's liminf outcome is `∞`, yet the node
`⟨0⟩` to its right is visited and initialized at infinitely many stages. -/
theorem infinite_initializedAt_right :
    let δ : ℕ → List MillerOutcome := fun s => if Even s then [inf] else [fin 0]
    IsLiminfOutcome δ [] inf ∧ (Visits δ [fin 0]).Infinite ∧
      {s | InitializedAt δ [fin 0] s}.Infinite := by
  intro δ
  have hev : {s : ℕ | Even s}.Infinite := Set.infinite_of_forall_exists_gt fun n =>
    ⟨2 * (n + 1), even_two_mul _, by omega⟩
  have hodd : {s : ℕ | ¬Even s}.Infinite := Set.infinite_of_forall_exists_gt fun n =>
    ⟨2 * n + 1, by simp, by omega⟩
  refine ⟨⟨Set.Infinite.mono ?_ hev, Set.finite_empty.subset ?_⟩, Set.Infinite.mono ?_ hodd,
    Set.Infinite.mono ?_ hev⟩
  · intro s (hs : Even s)
    simp [Visits, δ, hs]
  rotate_left
  · intro s (hs : ¬Even s)
    simp [Visits, δ, hs]
  · intro s (hs : Even s)
    exact ⟨[], fin 0, inf, inf_lt_fin 0, by simp [δ, hs], by simp⟩
  rintro s ⟨o', hlt, hs⟩
  by_cases he : Even s
  · simp [δ, he] at hs
    subst hs
    exact absurd hlt (lt_irrefl _)
  · simp [δ, he] at hs
    subst hs
    exact absurd hlt (not_lt.2 (inf_lt_fin 0).le)

/-- **Least recurring outcome is not enough.** With the root's outcomes `0, 1, 0, 2, 0, 3, …` in
Miller's order `∞ < ⋯ < 2 < 1 < 0`, the only outcome taken infinitely often is `0`, but
infinitely many guesses lie left of it, so the root has no liminf outcome in the sense of
`IsLiminfOutcome`. -/
theorem not_hasLiminfs_alternating :
    let δ : ℕ → List MillerOutcome := fun s => if Even s then [fin 0] else [fin (s / 2 + 1)]
    (Visits δ [fin 0]).Infinite ∧ (∀ o ≠ fin 0, (Visits δ [o]).Finite) ∧
      (LeftVisits δ [] (fin 0)).Infinite ∧ ¬HasLiminfs δ := by
  intro δ
  have hev : {s : ℕ | Even s}.Infinite := Set.infinite_of_forall_exists_gt fun n =>
    ⟨2 * (n + 1), even_two_mul _, by omega⟩
  have hodd : {s : ℕ | ¬Even s}.Infinite := Set.infinite_of_forall_exists_gt fun n =>
    ⟨2 * n + 1, by simp, by omega⟩
  have hvis : ∀ o s, s ∈ Visits δ [o] ↔ o = if Even s then fin 0 else fin (s / 2 + 1) := by
    intro o s
    by_cases he : Even s <;> simp [Visits, δ, he]
  have h1 : (Visits δ [fin 0]).Infinite :=
    Set.Infinite.mono (fun s hs => (hvis _ s).2 (by simp [show Even s from hs])) hev
  have h2 : ∀ o ≠ fin 0, (Visits δ [o]).Finite := by
    intro o ho
    refine Set.Subsingleton.finite fun s hs t ht => ?_
    rw [hvis] at hs ht
    by_cases hse : Even s
    · simp [hse] at hs; exact absurd hs ho
    by_cases hte : Even t
    · simp [hte] at ht; exact absurd ht ho
    simp only [hse, hte, ↓reduceIte] at hs ht
    rw [hs] at ht
    have := MillerOutcome.fin.inj ht
    rw [Nat.not_even_iff_odd] at hse hte
    obtain ⟨a, rfl⟩ := hse
    obtain ⟨b, rfl⟩ := hte
    omega
  have h3 : (LeftVisits δ [] (fin 0)).Infinite := by
    refine Set.Infinite.mono (fun s hs =>
      ⟨fin (s / 2 + 1), fin_lt_fin.2 (by omega), by simp [δ, show ¬Even s from hs]⟩) hodd
  refine ⟨h1, h2, h3, fun h => ?_⟩
  obtain ⟨o, ho⟩ := h [] (by simpa [Visits] using Set.infinite_univ)
  by_cases he : o = fin 0
  · subst he; exact h3 ho.2
  · exact ho.1 (by simpa using h2 o he)

/-! ### Miller's stage guesses (§32, pp. 69–70)

Stage `s + 1` builds `f_{s+1} ∈ Λ^{s+1}` level by level. At a node `β` of length `n`:

* if level `n` works on a positive requirement (`pos n`), the outcome is `act` if that requirement
  has acted at some stage `≤ s + 1`, and `wait` otherwise;
* otherwise `β` works on a negative requirement: the outcome is `∞` if the agreement test passes
  for the current length `l_β`, and `l_β` otherwise; `l_β` is incremented exactly when the
  outcome is `∞`.

The level pattern, the stages at which positive requirements act and the agreement test are
arbitrary data here: the liminf hypothesis holds for every choice. -/

namespace Miller

open Classical

variable (pos : ℕ → Prop) (actedAt : ℕ → ℕ → Prop) (agree : List MillerOutcome → ℕ → ℕ → Prop)

/-- The positive requirement at level `n` has acted by stage `t`. -/
def Acted (n t : ℕ) : Prop := ∃ t' ≤ t, actedAt n t'

/-- The outcome of `β` at stage `t`, given the lengths of agreement `L`. -/
noncomputable def outcome (L : List MillerOutcome → ℕ) (t : ℕ) (β : List MillerOutcome) :
    MillerOutcome :=
  if pos β.length then (if Acted actedAt β.length t then act else wait)
  else if agree β t (L β) then inf else fin (L β)

/-- The first `n` levels of the guess at stage `t`, given the lengths of agreement `L`. -/
noncomputable def build (L : List MillerOutcome → ℕ) (t : ℕ) : ℕ → List MillerOutcome
  | 0 => []
  | n + 1 => build L t n ++ [outcome pos actedAt agree L t (build L t n)]

/-- The lengths of agreement after stage `t`: `l_β` grows exactly when `β ⌢ ∞` is on the guess. -/
noncomputable def cnt : ℕ → List MillerOutcome → ℕ
  | 0 => fun _ => 0
  | t + 1 => fun β =>
    if β ++ [inf] <+: build pos actedAt agree (cnt t) (t + 1) (t + 1) then cnt t β + 1
    else cnt t β

/-- Miller's guess `f_t`, of length `t`. -/
noncomputable def guess : ℕ → List MillerOutcome
  | 0 => []
  | t + 1 => build pos actedAt agree (cnt pos actedAt agree t) (t + 1) (t + 1)

variable {pos actedAt agree}

theorem length_build (L : List MillerOutcome → ℕ) (t n : ℕ) :
    (build pos actedAt agree L t n).length = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [build, ih]

theorem build_prefix (L : List MillerOutcome → ℕ) (t : ℕ) {m n : ℕ} (h : m ≤ n) :
    build pos actedAt agree L t m <+: build pos actedAt agree L t n := by
  induction n, h using Nat.le_induction with
  | base => exact List.prefix_refl _
  | succ n _ ih => exact ih.trans (List.prefix_append _ _)

/-- A node on a guess properly is followed on it by its outcome. -/
theorem append_outcome_prefix (L : List MillerOutcome → ℕ) (t : ℕ) {β : List MillerOutcome}
    {n : ℕ} (hβ : β <+: build pos actedAt agree L t n) (hlt : β.length < n) :
    β ++ [outcome pos actedAt agree L t β] <+: build pos actedAt agree L t n := by
  have hb : β = build pos actedAt agree L t β.length :=
    (List.prefix_of_prefix_length_le hβ (build_prefix L t hlt.le) (by simp [length_build])
      ).eq_of_length (by simp [length_build])
  have := build_prefix (pos := pos) (actedAt := actedAt) (agree := agree) L t
    (Nat.succ_le_of_lt hlt)
  rw [build, ← hb] at this
  exact this

theorem length_guess (t : ℕ) : (guess pos actedAt agree t).length = t := by
  cases t with
  | zero => rfl
  | succ t => simp [guess, length_build]

/-- The outcome recorded at stage `s` (meaningful at decision stages, which are positive). -/
noncomputable def out (β : List MillerOutcome) (s : ℕ) : MillerOutcome :=
  outcome pos actedAt agree (cnt pos actedAt agree (s - 1)) s β

theorem hout (β : List MillerOutcome) :
    ∀ s ∈ DecisionStages (guess pos actedAt agree) β,
      β ++ [out (pos := pos) (actedAt := actedAt) (agree := agree) β s] <+:
        guess pos actedAt agree s := by
  rintro (_ | t) ⟨hβ, hlt⟩
  · simp [guess] at hlt
  · simp only [guess, length_build] at hβ hlt ⊢
    exact append_outcome_prefix _ _ hβ hlt

/-- **Miller's guesses satisfy the liminf hypothesis**, for every level pattern, every record of
positive actions and every agreement test. -/
theorem hasLiminfs_guess : HasLiminfs (guess pos actedAt agree) := by
  intro β hV
  have hD := infinite_decisionStages hV
    ((Set.finite_singleton _).subset (terminalVisits_subset_of_length length_guess β))
  by_cases hp : pos β.length
  · refine isLiminfOutcome_of_acted hD (out β) (hout β) (Acted actedAt β.length)
      (fun s ⟨t', ht', h⟩ => ⟨t', by omega, h⟩) ?_
    rintro (_ | t) ⟨-, hlt⟩
    · simp [guess] at hlt
    · simp [out, outcome, hp]
  · refine (isLiminfOutcome_of_counter hD (out β) (hout β) (fun s => cnt pos actedAt agree s β)
      (monotone_nat_of_le_succ fun t => by simp only [cnt]; split_ifs <;> omega) ?_ ?_).elim
      (fun h => ⟨_, h⟩) (fun ⟨_, _, h⟩ => ⟨_, h⟩)
    · rintro (_ | t) hv
      · simp [DecisionStages, guess] at hv
      · have hp' := hout β (t + 1) hv
        simp only [out, outcome, hp, ↓reduceIte, Nat.add_sub_cancel] at hp' ⊢
        split_ifs with ha
        · exact Or.inl rfl
        · refine Or.inr ?_
          simp only [ha, ↓reduceIte] at hp'
          have : ¬β ++ [inf] <+: guess pos actedAt agree (t + 1) := fun hi =>
            MillerOutcome.noConfusion (eq_of_append_singleton_prefix hi hp')
          simp only [guess] at this
          simp [cnt, this]
    · intro t hne
      have hi : β ++ [inf] <+: guess pos actedAt agree (t + 1) := by
        by_contra hi
        simp only [guess] at hi
        simp [cnt, hi] at hne
      have hv := mem_decisionStages_of_prefix hi
      exact ⟨hv, (eq_of_append_singleton_prefix hi (hout β _ hv)).symm⟩

end Miller

end TauCetiRoadmap.DegreeTheory.TruePath

/-! ### §3.3 Two-sided preservation -/

namespace TauCetiRoadmap.DegreeTheory.Preservation

/-- `t` and `t'` are successive elements of `T`. -/
def Successive (T : Set ℕ) (t t' : ℕ) : Prop :=
  t ∈ T ∧ t' ∈ T ∧ t < t' ∧ ∀ s, t < s → s < t' → s ∉ T

/-- What the construction must guarantee at a negative node with outcome `∞`. -/
structure Hyp (A : Fin 2 → ℕ → Set ℕ) (val : Fin 2 → ℕ → ℕ → Option ℕ)
    (use : Fin 2 → ℕ → ℕ → ℕ) (T : Set ℕ) (l U : ℕ → ℕ) : Prop where
  /-- Use principle for stage computations. -/
  pres : ∀ i t t' x v, t ≤ t' → val i t x = some v →
    (∀ y < use i t x, y ∈ A i t' → y ∈ A i t) → val i t' x = some v
  /-- Agreement below the length of agreement at the stages of `T`. -/
  agree : ∀ t ∈ T, ∀ x < l t, ∃ v, val 0 t x = some v ∧ val 1 t x = some v
  /-- The protected use bound covers both sides. -/
  use_le : ∀ t ∈ T, ∀ x < l t, ∀ i, use i t x ≤ U t
  /-- The action right after a stage of `T` touches at most one side below `U t`. -/
  one_side : ∀ t ∈ T, ∃ i, ∀ y < U t, y ∈ A i (t + 1) → y ∈ A i t
  /-- Restraint until the next stage of `T`. -/
  restrain : ∀ t t', Successive T t t' → ∀ i, ∀ y < U t, y ∈ A i t' → y ∈ A i (t + 1)
  /-- The length of agreement does not decrease along `T`. -/
  l_mono : ∀ t t', Successive T t t' → l t ≤ l t'

variable {A : Fin 2 → ℕ → Set ℕ} {val : Fin 2 → ℕ → ℕ → Option ℕ} {use : Fin 2 → ℕ → ℕ → ℕ}
  {T : Set ℕ} {l U : ℕ → ℕ}

/-- **One step.** From a stage of `T` to the next, the agreed value below `l t` survives on both
sides. -/
theorem preserve_step (h : Hyp A val use T l U) {t t' x v : ℕ} (hs : Successive T t t')
    (hx : x < l t) (hv : val 0 t x = some v) : val 0 t' x = some v ∧ val 1 t' x = some v := by
  obtain ⟨w, hw₀, hw₁⟩ := h.agree t hs.1 x hx
  rw [hv] at hw₀
  cases hw₀
  obtain ⟨i, hi⟩ := h.one_side t hs.1
  have hi01 : i = 0 ∨ i = 1 := by fin_cases i <;> simp
  have hsurv : val i t' x = some v := by
    refine h.pres i t t' x v hs.2.2.1.le ?_ fun y hy hy' => ?_
    · rcases hi01 with rfl | rfl
      · exact hv
      · exact hw₁
    · have hyU : y < U t := lt_of_lt_of_le hy (h.use_le t hs.1 x hx i)
      exact hi y hyU (h.restrain t t' hs i y hyU hy')
  obtain ⟨w', h₀, h₁⟩ := h.agree t' hs.2.1 x (lt_of_lt_of_le hx (h.l_mono t t' hs))
  rcases hi01 with rfl | rfl
  · rw [hsurv] at h₀; cases h₀; exact ⟨hsurv, h₁⟩
  · rw [hsurv] at h₁; cases h₁; exact ⟨h₀, hsurv⟩

open Classical in
/-- **Along `T`.** For stages `t ≤ t'` of `T` and `x < l t`, the side-`0` value is kept, and the
length of agreement has not decreased. -/
theorem preserve (h : Hyp A val use T l U) {t x v : ℕ} (ht : t ∈ T) (hx : x < l t)
    (hv : val 0 t x = some v) : ∀ t', t' ∈ T → t ≤ t' → val 0 t' x = some v ∧ l t ≤ l t' := by
  intro t'
  induction t' using Nat.strong_induction_on with
  | _ t' ih =>
    intro ht' hle
    rcases hle.eq_or_lt with rfl | hlt
    · exact ⟨hv, le_rfl⟩
    -- the last stage of `T` before `t'` (at least `t`)
    set P : ℕ → Prop := fun s => s ∈ T ∧ t ≤ s
    set q := Nat.findGreatest P (t' - 1)
    have hq : P q := Nat.findGreatest_spec (m := t) (by omega) ⟨ht, le_rfl⟩
    have hqlt : q < t' := by have := Nat.findGreatest_le (P := P) (t' - 1); omega
    have hsucc : Successive T q t' := by
      refine ⟨hq.1, ht', hqlt, fun s hqs hst hsT => ?_⟩
      exact Nat.findGreatest_is_greatest hqs (by omega) ⟨hsT, by omega⟩
    obtain ⟨hvq, hlq⟩ := ih q hqlt hq.1 hq.2
    exact ⟨(preserve_step h hsucc (lt_of_lt_of_le hx hlq) hvq).1,
      hlq.trans (h.l_mono q t' hsucc)⟩

/-- **The stage values are the limit values.** If `T` is infinite and the side-`0` stage
computations converge to `B`, then at every stage of `T` the value below `l t` is already
`B x`. -/
theorem val_eq_of_tendsto (h : Hyp A val use T l U) (hT : T.Infinite) {B : ℕ → ℕ}
    (hlim : ∀ x, ∃ N, ∀ t ≥ N, val 0 t x = some (B x)) {t x : ℕ} (ht : t ∈ T)
    (hx : x < l t) : val 0 t x = some (B x) := by
  obtain ⟨v, hv, -⟩ := h.agree t ht x hx
  obtain ⟨N, hN⟩ := hlim x
  obtain ⟨t', ht', hgt⟩ := hT.exists_gt (max N t)
  have := (preserve h ht hx hv t' ht' (le_of_max_le_right hgt.le)).1
  rw [hN t' (le_of_max_le_left hgt.le)] at this
  rw [hv, this]

open Classical in
/-- **`B` by search.** `B x` is the side-`0` value at the first stage of `T` at which `x` lies
below the length of agreement. -/
theorem eq_find (h : Hyp A val use T l U) (hT : T.Infinite) {B : ℕ → ℕ}
    (hlim : ∀ x, ∃ N, ∀ t ≥ N, val 0 t x = some (B x)) (hunb : ∀ x, ∃ t, t ∈ T ∧ x < l t)
    (x : ℕ) : val 0 (Nat.find (hunb x)) x = some (B x) :=
  val_eq_of_tendsto h hT hlim (Nat.find_spec (hunb x)).1 (Nat.find_spec (hunb x)).2

/-! ### Check -/

/-- **`one_side` cannot be dropped.** With `T = {0, 2}`, `l = U = 1` and `0` entering both sides at
stage `0` (in `A i 1 ∖ A i 0`), the other hypotheses hold (`l_mono` trivially) and `one_side`
fails, and the agreed value at `0` is replaced by a different agreed value at `2`. -/
theorem not_preserve_without_one_side :
    let A : Fin 2 → ℕ → Set ℕ := fun _ s => if s = 0 then ∅ else {0}
    let val : Fin 2 → ℕ → ℕ → Option ℕ := fun _ s _ => if s = 0 then some 0 else some 1
    let use : Fin 2 → ℕ → ℕ → ℕ := fun _ _ _ => 1
    let T : Set ℕ := {0, 2}
    (∀ i t t' x v, t ≤ t' → val i t x = some v →
      (∀ y < use i t x, y ∈ A i t' → y ∈ A i t) → val i t' x = some v) ∧
    (∀ t ∈ T, ∀ x < 1, ∃ v, val 0 t x = some v ∧ val 1 t x = some v) ∧
    (∀ t ∈ T, ∀ x < 1, ∀ i, use i t x ≤ 1) ∧
    (∀ t t', Successive T t t' → ∀ i, ∀ y < 1, y ∈ A i t' → y ∈ A i (t + 1)) ∧
    ¬(∀ t ∈ T, ∃ i, ∀ y < 1, y ∈ A i (t + 1) → y ∈ A i t) ∧
    val 0 0 0 ≠ val 0 2 0 := by
  intro A val use T
  refine ⟨?_, ?_, fun _ _ _ _ _ => le_rfl, ?_, fun h => ?_, by simp [val]⟩
  · intro i t t' x v htt' hv hA
    by_cases ht : t = 0
    · subst ht
      by_cases ht' : t' = 0
      · subst ht'; exact hv
      · have := hA 0 (by simp [use]) (by simp [A, ht'])
        simp [A] at this
    · have ht' : t' ≠ 0 := by omega
      simpa [val, ht, ht'] using hv
  · intro t _ x _
    exact ⟨if t = 0 then 0 else 1, by simp only [val]; split_ifs <;> rfl,
      by simp only [val]; split_ifs <;> rfl⟩
  · intro t t' _ i y _ hy
    have : t + 1 ≠ 0 := by omega
    by_cases ht' : t' = 0
    · simp [A, ht'] at hy
    · simpa [A, this, ht'] using hy
  · obtain ⟨i, hi⟩ := h 0 (by simp [T])
    simpa [A] using hi 0 one_pos (by simp [A])

/-- **Unboundedness cannot be dropped from the search.** With both sides empty, every value `0` with
use `0`, `T = ℕ` and constant length `1`, all hypotheses hold, `T` is infinite and the stage values
converge, but no stage of `T` has `1 < l t`. -/
theorem not_unbounded_const_length :
    Hyp (fun _ _ => ∅) (fun _ _ _ => some 0) (fun _ _ _ => 0) Set.univ (fun _ => 1) (fun _ => 0) ∧
      (Set.univ : Set ℕ).Infinite ∧
      (∀ x, ∃ N, ∀ t ≥ N, (fun (_ : Fin 2) (_ _ : ℕ) => some 0) 0 t x = some 0) ∧
      ¬∀ x, ∃ t, t ∈ (Set.univ : Set ℕ) ∧ x < (fun _ => 1) t := by
  refine ⟨⟨fun _ _ _ _ _ _ hv _ => hv, fun _ _ _ _ => ⟨0, rfl, rfl⟩, fun _ _ _ _ _ => le_rfl,
    fun _ _ => ⟨0, fun _ _ h => h⟩, fun _ _ _ _ _ _ h => h, fun _ _ _ => le_rfl⟩,
    Set.infinite_univ, fun _ => ⟨0, fun _ _ => rfl⟩, fun h => ?_⟩
  obtain ⟨t, -, ht⟩ := h 1
  exact lt_irrefl 1 ht

end TauCetiRoadmap.DegreeTheory.Preservation

/-! ### §3.4 True stages and permanent commitments -/

namespace TauCetiRoadmap.DegreeTheory.TrueStages

open Set

/-- The set enumerated in the limit. -/
def limSet (A : ℕ → Set ℕ) : Set ℕ := ⋃ s, A s

/-- `s` is a true stage, witnessed by an element `a` entering at `s`: no number `≤ a` enters at
any subsequent stage. -/
def IsTrueStage (A : ℕ → Set ℕ) (s a : ℕ) : Prop :=
  a ∈ A (s + 1) ∧ a ∉ A s ∧ ∀ b ∈ limSet A, b ≤ a → b ∈ A (s + 1)

variable {A : ℕ → Set ℕ}

/-- An infinite set enumerated in finite stages has true stages beyond every stage. The witness is
the least element of the limit not enumerated by stage `t`. -/
theorem exists_isTrueStage_ge (hA : Monotone A) (hfin : ∀ s, (A s).Finite)
    (hinf : (limSet A).Infinite) (t : ℕ) : ∃ s ≥ t, ∃ a, IsTrueStage A s a := by
  classical
  have hne : (limSet A \ A t).Nonempty := (hinf.sdiff (hfin t)).nonempty
  obtain ⟨x, hx, hmin⟩ : ∃ x ∈ limSet A \ A t, ∀ y ∈ limSet A \ A t, x ≤ y :=
    ⟨_, Nat.sInf_mem hne, fun y hy => Nat.sInf_le hy⟩
  have hex : ∃ k, x ∈ A k := Set.mem_iUnion.mp hx.1
  have hk : x ∈ A (Nat.find hex) := Nat.find_spec hex
  have hkt : t < Nat.find hex := by
    by_contra h
    exact hx.2 (hA (not_lt.mp h) hk)
  have hk1 : Nat.find hex - 1 + 1 = Nat.find hex := by omega
  refine ⟨Nat.find hex - 1, by omega, x, ?_, ?_, ?_⟩
  · rw [hk1]; exact hk
  · exact Nat.find_min hex (show Nat.find hex - 1 < Nat.find hex by omega)
  · intro b hb hbx
    rw [hk1]
    by_cases hbt : b ∈ A t
    · exact hA hkt.le hbt
    · have hxb := hmin b ⟨hb, hbt⟩
      rw [le_antisymm hbx hxb]
      exact hk

/-- The witnesses of true stages strictly increase, so along the true stages the hat convention
eventually admits every use. -/
theorem lt_of_isTrueStage (hA : Monotone A) {s a s' a' : ℕ} (h : IsTrueStage A s a)
    (h' : IsTrueStage A s' a') (hs : s < s') : a < a' := by
  by_contra hle
  exact h'.2.1 (hA (show s + 1 ≤ s' by omega)
    (h.2.2 a' (Set.mem_iUnion.mpr ⟨_, h'.1⟩) (not_lt.mp hle)))

/-- A commitment made at the end of stage `t`, protecting the positions below `u`, survives at
stage `s` if no number below `u` has been enumerated since. -/
def Survives (A : ℕ → Set ℕ) (t u s : ℕ) : Prop := A s ∩ Iio u = A (t + 1) ∩ Iio u

/-- A permanent commitment survives at every subsequent stage. -/
def Permanent (A : ℕ → Set ℕ) (t u : ℕ) : Prop := ∀ s ≥ t + 1, Survives A t u s

/-- A commitment made before a true stage and surviving its enumeration has use at most the
witness. -/
theorem use_le_of_survives (hA : Monotone A) {s a t u : ℕ} (h : IsTrueStage A s a)
    (ht : t < s) (hsurv : Survives A t u (s + 1)) : u ≤ a := by
  by_contra hlt
  have ha : a ∈ A (s + 1) ∩ Iio u := ⟨h.1, not_le.mp hlt⟩
  rw [hsurv] at ha
  exact h.2.1 (hA (show t + 1 ≤ s by omega) ha.1)

/-- A commitment surviving a true stage, with use at most the witness plus one, is permanent. -/
theorem permanent_of_use_le (hA : Monotone A) {s a t u : ℕ} (h : IsTrueStage A s a)
    (hsurv : Survives A t u (s + 1)) (hu : u ≤ a + 1) : Permanent A t u := by
  intro r hr
  ext b
  constructor
  · rintro ⟨hb, hbu⟩
    have hbs : b ∈ A (s + 1) ∩ Iio u :=
      ⟨h.2.2 b (Set.mem_iUnion.mpr ⟨r, hb⟩) (by simp only [mem_Iio] at hbu; omega), hbu⟩
    rwa [hsurv] at hbs
  · rintro ⟨hb, hbu⟩
    exact ⟨hA hr hb, hbu⟩

/-- After the enumeration of a true stage, every surviving earlier commitment is permanent. -/
theorem permanent_of_survives_trueStage (hA : Monotone A) {s a t u : ℕ} (h : IsTrueStage A s a)
    (ht : t < s) (hsurv : Survives A t u (s + 1)) : Permanent A t u :=
  permanent_of_use_le hA h hsurv (by have := use_le_of_survives hA h ht hsurv; omega)

/-- A commitment made at a true stage under the hat convention is permanent. -/
theorem permanent_of_hat (hA : Monotone A) {s a u : ℕ} (h : IsTrueStage A s a) (hu : u ≤ a + 1) :
    Permanent A s u :=
  permanent_of_use_le hA h rfl hu

/-- A commitment: the stage at whose end it is made, and its use. -/
structure Commitment where
  stage : ℕ
  use : ℕ

/-- The commitments of a family `K` current at the end of stage `s`. -/
def Current (A : ℕ → Set ℕ) (K : Set Commitment) (s : ℕ) : Set Commitment :=
  {c | c ∈ K ∧ c.stage ≤ s ∧ Survives A c.stage c.use (s + 1)}

/-- The hat convention: a commitment made at stage `t` has use at most `a + 1` for every `a`
entering at `t`. -/
def HatConvention (A : ℕ → Set ℕ) (K : Set Commitment) : Prop :=
  ∀ c ∈ K, ∀ a, a ∈ A (c.stage + 1) → a ∉ A c.stage → c.use ≤ a + 1

/-- Simultaneous window: at a true stage every current commitment of the family is permanent, so
its use is bounded by any bound on the permanent uses. -/
theorem use_le_of_current_trueStage (hA : Monotone A) {K : Set Commitment} {U s a : ℕ}
    (hK : HatConvention A K) (hU : ∀ c ∈ K, Permanent A c.stage c.use → c.use ≤ U)
    (h : IsTrueStage A s a) : ∀ c ∈ Current A K s, c.use ≤ U := by
  rintro c ⟨hcK, hcs, hsurv⟩
  apply hU c hcK
  rcases hcs.lt_or_eq with hlt | heq
  · exact permanent_of_survives_trueStage hA h hlt hsurv
  · refine permanent_of_use_le hA h hsurv (hK c hcK a ?_ ?_)
    · rw [heq]; exact h.1
    · rw [heq]; exact h.2.1

/-- The column lemma. With the waiting coding rule (an element of `B` enters at stage `s + 1`
unless some current commitment protects it), every element of `B` at or above the bound on the
permanent uses is enumerated. -/
theorem mem_limSet_of_le (hA : Monotone A) (hfin : ∀ s, (A s).Finite)
    (hinf : (limSet A).Infinite) {B : ℕ → Set ℕ} (hB : Monotone B) {K : Set Commitment}
    {U : ℕ} (hK : HatConvention A K) (hU : ∀ c ∈ K, Permanent A c.stage c.use → c.use ≤ U)
    (hcode : ∀ s z, z ∈ B s → (∀ c ∈ Current A K s, c.use ≤ z) → z ∈ A (s + 2))
    {z : ℕ} (hz : z ∈ limSet B) (hzU : U ≤ z) : z ∈ limSet A := by
  obtain ⟨s0, hs0⟩ := Set.mem_iUnion.mp hz
  obtain ⟨s, hs, a, h⟩ := exists_isTrueStage_ge hA hfin hinf s0
  exact Set.mem_iUnion.mpr ⟨s + 2, hcode s z (hB hs hs0) fun c hc =>
    (use_le_of_current_trueStage hA hK hU h c hc).trans hzU⟩

/-- **A correct commitment is permanent.** Suppose that, while the commitment survives, numbers
below its use enter only from `H` (the positions that do not respect it). If its segment is
already correct on `H`, it is permanent. -/
theorem permanent_of_correct (hA : Monotone A) {t u : ℕ} {H : Set ℕ}
    (hresp : ∀ s ≥ t + 1, Survives A t u s → A (s + 1) ∩ Iio u ⊆ A s ∪ H)
    (hcorr : ∀ b ∈ limSet A, b ∈ H → b < u → b ∈ A (t + 1)) : Permanent A t u := by
  intro s hs
  induction s, hs using Nat.le_induction with
  | base => rfl
  | succ s hs ih =>
    ext b
    constructor
    · rintro hb
      rcases hresp s hs ih hb with hbs | hbH
      · have : b ∈ A s ∩ Iio u := ⟨hbs, hb.2⟩
        rwa [ih] at this
      · exact ⟨hcorr b (Set.mem_iUnion.mpr ⟨s + 1, hb.1⟩) hbH hb.2, hb.2⟩
    · rintro ⟨hb, hbu⟩
      exact ⟨hA (by omega) hb, hbu⟩

/-- Conversely, a permanent commitment's segment is the final one. -/
theorem correct_of_permanent (hA : Monotone A) {t u : ℕ} (h : Permanent A t u) :
    limSet A ∩ Iio u = A (t + 1) ∩ Iio u := by
  ext b
  constructor
  · rintro ⟨hb, hbu⟩
    obtain ⟨r, hr⟩ := Set.mem_iUnion.mp hb
    have : b ∈ A (max r (t + 1)) ∩ Iio u := ⟨hA (le_max_left _ _) hr, hbu⟩
    rwa [h _ (le_max_right _ _)] at this
  · rintro ⟨hb, hbu⟩
    exact ⟨Set.mem_iUnion.mpr ⟨_, hb⟩, hbu⟩

/-- **Unbounded permanent agreements.** If permanent commitments record agreements
`Φ y = C (stage c) y` for `y < len c`, finitely many are made at each stage, and their lengths are
unbounded, then `Φ` is the limit of the approximations `C s`. -/
theorem eq_lim_of_unbounded {ι α : Type*} (stage len : ι → ℕ) (P : Set ι)
    (hfin : ∀ t, {c | c ∈ P ∧ stage c = t}.Finite)
    (C : ℕ → ℕ → α) (Clim : ℕ → α) (hC : ∀ y, ∀ᶠ s in Filter.atTop, C s y = Clim y)
    (Φ : ℕ → α) (hΦ : ∀ c ∈ P, ∀ y < len c, Φ y = C (stage c) y)
    (hunb : ∀ n, ∃ c ∈ P, n < len c) : Φ = Clim := by
  funext y
  obtain ⟨S, hS⟩ := Filter.eventually_atTop.mp (hC y)
  have hQ : {c | c ∈ P ∧ y < len c}.Infinite := by
    intro hQf
    obtain ⟨M, hM⟩ := (hQf.image len).bddAbove
    obtain ⟨c, hcP, hc⟩ := hunb (max M y)
    have := hM ⟨c, ⟨hcP, by omega⟩, rfl⟩
    omega
  have hlow : {c | c ∈ P ∧ y < len c ∧ stage c < S}.Finite := by
    refine (Set.Finite.biUnion (Set.finite_Iio S) fun t _ => hfin t).subset ?_
    rintro c ⟨hcP, -, hcS⟩
    exact Set.mem_biUnion (x := stage c) hcS ⟨hcP, rfl⟩
  obtain ⟨c, ⟨hcP, hyc⟩, hcL⟩ := (hQ.sdiff hlow).nonempty
  have hcS : S ≤ stage c := by
    by_contra h
    exact hcL ⟨hcP, hyc, not_le.mp h⟩
  rw [hΦ c hcP y hyc, hS _ hcS]

/-- Check: without the hat convention a commitment made at a true stage need not be permanent.
Enumerate `s` at stage `s`; stage `3` is true with witness `3`, but a commitment made there with
use `10` is injured when `4` enters. -/
theorem not_permanent_without_hat :
    IsTrueStage (fun s => Iio s) 3 3 ∧ ¬ Permanent (fun s => Iio s) 3 10 := by
  refine ⟨⟨by simp, by simp, fun b _ hb => by simp only [mem_Iio]; omega⟩, fun h => ?_⟩
  have h5 := h 5 (by norm_num)
  have h4 : (4 : ℕ) ∈ (Iio 5 : Set ℕ) ∩ Iio 10 := by simp
  simp only [Survives] at h5
  rw [h5] at h4
  simp at h4

/-- Check: `eq_lim_of_unbounded` needs finitely many commitments per stage. All commitments made
at stage `0` against a wrong first approximation give unbounded agreement with the wrong value. -/
theorem eq_lim_of_unbounded_needs_finite :
    ∃ (stage len : ℕ → ℕ) (C : ℕ → ℕ → ℕ) (Clim Φ : ℕ → ℕ),
      (∀ y, ∀ᶠ s in Filter.atTop, C s y = Clim y) ∧
      (∀ c, ∀ y < len c, Φ y = C (stage c) y) ∧ (∀ n, ∃ c, n < len c) ∧ Φ ≠ Clim := by
  refine ⟨fun _ => 0, id, fun s _ => if s = 0 then 1 else 0, fun _ => 0, fun _ => 1,
    fun y => Filter.eventually_atTop.mpr ⟨1, fun s hs => by simp; omega⟩,
    fun c y _ => by simp, fun n => ⟨n + 1, by simp⟩, fun h => ?_⟩
  have := congrFun h 0
  simp at this


end TauCetiRoadmap.DegreeTheory.TrueStages

/-! ### §3.6 Normalized uses

A normalized stage approximation built on Tau Ceti's stage evaluation `Code.evalStage`. At stage
`s` the program is simulated with fuel `s / 2` against the stage-`s` answers, so arguments, outputs
and uses of the simulations are below `s / 2`; the recorded use at `(x, s)` is `x + 1` plus the
largest use of these restricted simulations at arguments `y ≤ x` and stages `t ≤ s`. It is at most
`s` at every converging argument, strictly increasing in the argument and nondecreasing in the
stage, and a convergent computation persists while the answers below its recorded use are
unchanged. -/

namespace TauCetiRoadmap.DegreeTheory.Normalization

open TauCeti.Oracle.Single Code

variable (σ : ℕ → ℕ → Option ℕ) (c : Code)

/-- The restricted raw simulation at stage `s`: Tau Ceti's stage evaluation with fuel `s / 2`
against the stage-`s` answers. Its inputs, outputs and uses are below `s / 2`. -/
def sim (s y : ℕ) : Option Halt := evalStage (σ s) (s / 2) c y

/-- The use contributed by argument `y` at stage `t`, or `0` when the simulation fails. -/
def contrib (t y : ℕ) : ℕ := ((sim σ c t y).map Halt.use).getD 0

/-- The historical maximum of the restricted uses at arguments `y ≤ x` and stages `t ≤ s`. -/
def histUse (x s : ℕ) : ℕ :=
  ((Finset.range (s + 1)) ×ˢ (Finset.range (x + 1))).sup fun p => contrib σ c p.1 p.2

/-- The recorded use at `(x, s)`. -/
def recUse (x s : ℕ) : ℕ := x + 1 + histUse σ c x s

/-- The normalized stage computation: it converges at `x` at stage `s` when `x < s / 2` and the
restricted simulations at all `y ≤ x` converge; its value is that of the simulation at `x`. -/
def normStage (s x : ℕ) : Option ℕ :=
  if x < s / 2 ∧ ∀ y ≤ x, (sim σ c s y).isSome then (sim σ c s x).map Halt.output else none

variable {σ c}

theorem contrib_le (t y : ℕ) : contrib σ c t y ≤ t / 2 := by
  unfold contrib
  cases h : sim σ c t y with
  | none => simp
  | some d => simpa using evalStage_use_le h

theorem contrib_le_histUse {x s t y : ℕ} (ht : t ≤ s) (hy : y ≤ x) :
    contrib σ c t y ≤ histUse σ c x s :=
  Finset.le_sup (f := fun p : ℕ × ℕ => contrib σ c p.1 p.2) (b := (t, y))
    (Finset.mem_product.2 ⟨Finset.mem_range.2 (by omega), Finset.mem_range.2 (by omega)⟩)

theorem histUse_le (x s : ℕ) : histUse σ c x s ≤ s / 2 :=
  Finset.sup_le fun _p hp => (contrib_le _ _).trans (Nat.div_le_div_right
    (Nat.lt_succ_iff.1 (Finset.mem_range.1 (Finset.mem_product.1 hp).1)))

/-- The recorded use is bounded by the stage at every argument below `s / 2`. -/
theorem recUse_le {x s : ℕ} (hx : x < s / 2) : recUse σ c x s ≤ s := by
  have := histUse_le (σ := σ) (c := c) x s
  unfold recUse; omega

/-- The recorded use is strictly increasing in the argument. -/
theorem recUse_strictMono (s : ℕ) : StrictMono fun x => recUse σ c x s := by
  intro x x' h
  have : histUse σ c x s ≤ histUse σ c x' s :=
    Finset.sup_mono (Finset.product_subset_product (subset_refl _)
      (Finset.range_mono (by omega)))
  simp only [recUse]; omega

/-- The recorded use is nondecreasing in the stage. -/
theorem recUse_mono_stage (x : ℕ) : Monotone fun s => recUse σ c x s := by
  intro s s' h
  have : histUse σ c x s ≤ histUse σ c x s' :=
    Finset.sup_mono (Finset.product_subset_product (Finset.range_mono (by omega))
      (subset_refl _))
  simp only [recUse]; omega

theorem normStage_eq_some_iff {s x v : ℕ} :
    normStage σ c s x = some v ↔
      x < s / 2 ∧ (∀ y ≤ x, (sim σ c s y).isSome) ∧ (sim σ c s x).map Halt.output = some v := by
  unfold normStage
  split_ifs with h
  · exact ⟨fun hv => ⟨h.1, h.2, hv⟩, fun hv => hv.2.2⟩
  · simp only [false_iff]
    exact fun hv => h ⟨hv.1, hv.2.1⟩

/-- Convergence at `x` implies convergence at every smaller argument, at the same stage. -/
theorem normStage_isSome_of_le {s x y : ℕ} (h : (normStage σ c s x).isSome) (hy : y ≤ x) :
    (normStage σ c s y).isSome := by
  obtain ⟨v, hv⟩ := Option.isSome_iff_exists.1 h
  obtain ⟨hx, hall, -⟩ := normStage_eq_some_iff.1 hv
  obtain ⟨d, hd⟩ := Option.isSome_iff_exists.1 (hall y hy)
  exact Option.isSome_iff_exists.2 ⟨d.output, normStage_eq_some_iff.2
    ⟨by omega, fun z hz => hall z (hz.trans hy), by simp [hd]⟩⟩

/-- **Persistence.** A convergent normalized computation persists, with the same value, at every
subsequent stage whose answers agree with the current ones below the recorded use. -/
theorem normStage_persist {s t x v : ℕ} (h : normStage σ c s x = some v) (hst : s ≤ t)
    (hagree : Set.EqOn (σ s) (σ t) (Set.Iio (recUse σ c x s))) :
    normStage σ c t x = some v := by
  obtain ⟨hx, hall, hv⟩ := normStage_eq_some_iff.1 h
  have hdiv : s / 2 ≤ t / 2 := Nat.div_le_div_right hst
  have key : ∀ y ≤ x, ∀ d, sim σ c s y = some d → sim σ c t y = some d := by
    intro y hy d hd
    have hu : d.use ≤ histUse σ c x s := by
      have := contrib_le_histUse (σ := σ) (c := c) (le_refl s) hy
      simpa [contrib, hd] using this
    exact evalStage_eq_some_of_eqOn hd
      (hagree.mono fun z hz => by simp only [Set.mem_Iio, recUse] at hz ⊢; omega) hdiv
  refine normStage_eq_some_iff.2 ⟨by omega, fun y hy => ?_, ?_⟩
  · obtain ⟨d, hd⟩ := Option.isSome_iff_exists.1 (hall y hy)
    simp [key y hy d hd]
  · obtain ⟨d, hd⟩ := Option.isSome_iff_exists.1 (hall x le_rfl)
    rw [key x le_rfl d hd]; rwa [hd] at hv

/-- While the answers agree with those of stage `s` below the recorded use of a convergent
computation at `x`, the restricted simulations at `y ≤ x` are unchanged. -/
theorem sim_eq_of_eqOn {s t x v : ℕ} (h : normStage σ c s x = some v) (hst : s ≤ t)
    (hagree : Set.EqOn (σ s) (σ t) (Set.Iio (recUse σ c x s))) {y : ℕ} (hy : y ≤ x) :
    sim σ c t y = sim σ c s y := by
  obtain ⟨-, hall, -⟩ := normStage_eq_some_iff.1 h
  obtain ⟨d, hd⟩ := Option.isSome_iff_exists.1 (hall y hy)
  have hu : d.use ≤ histUse σ c x s := by
    have := contrib_le_histUse (σ := σ) (c := c) (le_refl s) hy
    simpa [contrib, hd] using this
  rw [hd]
  exact evalStage_eq_some_of_eqOn hd
    (hagree.mono fun z hz => by simp only [Set.mem_Iio, recUse] at hz ⊢; omega)
    (Nat.div_le_div_right hst)

/-- The recorded use of a convergent computation does not change while the answers agree with
those of stage `s` below it, so it stays bounded by the stage at which the computation first
appears (Lempp–Lerman, p. 2). -/
theorem recUse_eq_of_eqOn {s x v : ℕ} (h : normStage σ c s x = some v) {t : ℕ} (hst : s ≤ t)
    (hagree : ∀ t' ∈ Set.Icc s t, Set.EqOn (σ s) (σ t') (Set.Iio (recUse σ c x s))) :
    recUse σ c x t = recUse σ c x s := by
  induction t, hst using Nat.le_induction with
  | base => rfl
  | succ t hst ih =>
    rw [← ih fun t' ht' => hagree t' ⟨ht'.1, ht'.2.trans (Nat.le_succ t)⟩]
    refine le_antisymm ?_ (recUse_mono_stage x (Nat.le_succ t))
    simp only [recUse, add_le_add_iff_left]
    refine Finset.sup_le fun p hp => ?_
    obtain ⟨hp1, hp2⟩ := Finset.mem_product.1 hp
    rw [Finset.mem_range] at hp1 hp2
    rcases Nat.lt_succ_iff_lt_or_eq.1 hp1 with hp1 | hp1
    · exact contrib_le_histUse (by omega) (by omega)
    · have hc : contrib σ c p.1 p.2 = contrib σ c s p.2 := by
        simp only [contrib, hp1, sim_eq_of_eqOn h (by omega)
          (hagree (t + 1) ⟨by omega, le_rfl⟩) (Nat.lt_succ_iff.1 hp2)]
      rw [hc]; exact contrib_le_histUse (by omega) (by omega)

/-- Pointwise convergence of the answers to `τ`. -/
def Converges (σ : ℕ → ℕ → Option ℕ) (τ : ℕ → Option ℕ) : Prop :=
  ∀ z, ∃ s₀, ∀ s ≥ s₀, σ s z = τ z

theorem Converges.eventually_eqOn {τ : ℕ → Option ℕ} (h : Converges σ τ) (U : ℕ) :
    ∃ s₀, ∀ s ≥ s₀, Set.EqOn τ (σ s) (Set.Iio U) := by
  induction U with
  | zero => exact ⟨0, fun _ _ z hz => absurd hz (by simp)⟩
  | succ U ih =>
    obtain ⟨s₁, h₁⟩ := ih
    obtain ⟨s₂, h₂⟩ := h U
    refine ⟨max s₁ s₂, fun s hs z hz => ?_⟩
    rcases Nat.lt_succ_iff_lt_or_eq.1 hz with hz | rfl
    · exact h₁ s (le_of_max_le_left hs) hz
    · exact (h₂ s (le_of_max_le_right hs)).symm

/-- From some stage on, the restricted simulations at every `y ≤ x` reproduce fixed convergent
stage computations against the limit answers. -/
theorem eventually_sim_eq {τ : ℕ → Option ℕ} (hconv : Converges σ τ) {x : ℕ}
    (hlim : ∀ y ≤ x, ∃ k d, evalStage τ k c y = some d) :
    ∃ D : ℕ → Halt, (∀ y ≤ x, ∃ k, evalStage τ k c y = some (D y)) ∧
      ∃ s₀, x < s₀ / 2 ∧ ∀ s ≥ s₀, ∀ y ≤ x, sim σ c s y = some (D y) := by
  classical
  have hlim' : ∀ y, ∃ k d, y ≤ x → evalStage τ k c y = some d := by
    intro y
    by_cases hy : y ≤ x
    · obtain ⟨k, d, h⟩ := hlim y hy; exact ⟨k, d, fun _ => h⟩
    · exact ⟨0, ⟨0, 0⟩, fun h => absurd h hy⟩
  choose k D hD using hlim'
  set K := (Finset.range (x + 1)).sup k
  set U := (Finset.range (x + 1)).sup fun y => (D y).use
  obtain ⟨s₁, h₁⟩ := hconv.eventually_eqOn U
  refine ⟨D, fun y hy => ⟨k y, hD y hy⟩, max s₁ (2 * (K + x + 1)), by omega, ?_⟩
  intro s hs y hy
  have hyr : y ∈ Finset.range (x + 1) := Finset.mem_range.2 (by omega)
  have hk : k y ≤ K := Finset.le_sup (f := k) hyr
  have hu : (D y).use ≤ U := Finset.le_sup (f := fun y => (D y).use) hyr
  exact evalStage_eq_some_of_eqOn (hD y hy)
    ((h₁ s (le_of_max_le_left hs)).mono fun z hz => lt_of_lt_of_le hz hu |>.trans_le le_rfl)
    (by have := le_of_max_le_right hs; omega)

/-- **Eventual convergence.** If the answers converge pointwise to `τ` and the program converges
against `τ` at every `y ≤ x`, the normalized computations at `x` eventually converge to the value
against `τ`. -/
theorem eventually_normStage {τ : ℕ → Option ℕ} (hconv : Converges σ τ) {x : ℕ}
    (hlim : ∀ y ≤ x, ∃ k d, evalStage τ k c y = some d) :
    ∃ d k, evalStage τ k c x = some d ∧ ∃ s₀, ∀ s ≥ s₀, normStage σ c s x = some d.output := by
  obtain ⟨D, hD, s₀, hx, hs⟩ := eventually_sim_eq hconv hlim
  obtain ⟨k, hk⟩ := hD x le_rfl
  refine ⟨D x, k, hk, s₀, fun s hs' => normStage_eq_some_iff.2 ⟨?_, fun y hy => ?_, ?_⟩⟩
  · have : s₀ / 2 ≤ s / 2 := Nat.div_le_div_right hs'; omega
  · simp [hs s hs' y hy]
  · simp [hs s hs' x le_rfl]

/-- **Stabilization.** Under the same hypotheses the recorded use at `x` is eventually constant. -/
theorem eventually_const_recUse {τ : ℕ → Option ℕ} (hconv : Converges σ τ) {x : ℕ}
    (hlim : ∀ y ≤ x, ∃ k d, evalStage τ k c y = some d) :
    ∃ s₀, ∀ s ≥ s₀, recUse σ c x s = recUse σ c x s₀ := by
  obtain ⟨D, -, s₀, -, hs⟩ := eventually_sim_eq hconv hlim
  have hc : ∀ t ≥ s₀, ∀ y ≤ x, contrib σ c t y = contrib σ c s₀ y := by
    intro t ht y hy; simp [contrib, hs t ht y hy, hs s₀ le_rfl y hy]
  refine ⟨s₀, fun s hs' => ?_⟩
  induction s, hs' using Nat.le_induction with
  | base => rfl
  | succ s hs' ih =>
    rw [← ih]
    refine le_antisymm ?_ (recUse_mono_stage x (Nat.le_succ s))
    simp only [recUse, add_le_add_iff_left]
    refine Finset.sup_le fun p hp => ?_
    obtain ⟨hp1, hp2⟩ := Finset.mem_product.1 hp
    rw [Finset.mem_range] at hp1 hp2
    rcases Nat.lt_succ_iff_lt_or_eq.1 hp1 with hp1 | hp1
    · exact contrib_le_histUse (by omega) (by omega)
    · rw [hp1, hc (s + 1) (by omega) p.2 (by omega)]
      exact contrib_le_histUse (by omega) (by omega)

/-- The answers of a c.e. approximation converge to the answers of its union. -/
theorem converges_setAnswers {A : ℕ → Set ℕ} (hA : Monotone A) :
    Converges (fun s => setAnswers (A s)) (setAnswers (⋃ s, A s)) := by
  intro z
  by_cases hz : z ∈ ⋃ s, A s
  · obtain ⟨s₀, hs₀⟩ := Set.mem_iUnion.1 hz
    exact ⟨s₀, fun s hs => by simp [Set.indicator_of_mem (hA hs hs₀), Set.indicator_of_mem hz]⟩
  · refine ⟨0, fun s _ => ?_⟩
    have : z ∉ A s := fun h => hz (Set.mem_iUnion.2 ⟨s, h⟩)
    simp [Set.indicator_of_notMem this, Set.indicator_of_notMem hz]

/-! ### Check -/

/-- The recorded use `x + 1 + max {u(y, t) : y ≤ x, t ≤ s}` taken over the raw computations of
every earlier stage, with convergence when it is at most `s`, is not persistent. The program
queries `0` and, on answer `1`, also `3` (use `4`; otherwise use `1`). At `x = 2` the computation
converges at stage `4`; the answers change at `0` at stage `5` and are restored at stage `6`, where
the recorded use `7` exceeds the stage, so the computation diverges although the answers agree with
those of stage `4` everywhere. -/
theorem not_persistent_historyUse :
    let X : ℕ → ℕ → Bool := fun t => if t = 5 then fun z => z == 0 else fun _ => false
    let run : (ℕ → Bool) → ℕ → ℕ := fun Y _ => if Y 0 then 4 else 1
    let old : ℕ → ℕ → ℕ := fun x s =>
      x + 1 + ((Finset.range (s + 1)) ×ˢ (Finset.range (x + 1))).sup fun p => run (X p.1) p.2
    old 2 4 ≤ 4 ∧ (∀ z, X 6 z = X 4 z) ∧ 6 < old 2 6 := by
  refine ⟨by decide, fun z => rfl, by decide⟩

end TauCetiRoadmap.DegreeTheory.Normalization

namespace TauCetiRoadmap.DegreeTheory

open SetDegree

/-! ### §4.1 The Sacks jump theorem with `Δ⁰₂` cone avoidance -/

/-- **The Sacks jump theorem with cone avoidance.** For `J` that is `Σ⁰₂` and computes `∅′`, and a
noncomputable `C` computable from `∅′`, there is a c.e. `A` with `A′ ≡_T J` and `C ≰_T A`. -/
theorem sacks_jump_coneAvoiding {J C : Set ℕ} (hJ : ArithmeticalHierarchy.IsSigma ∅ 2 (· ∈ J))
    (hJ' : zeroJump ≤ of J) (hC : of C ≤ zeroJump) (hCnc : ¬ComputablePred (· ∈ C)) :
    ∃ A : Set ℕ, REPred (· ∈ A) ∧ of A.jump = of J ∧ ¬of C ≤ of A := by
  sorry

/-! ### §4.2 Consequences of the jump theorem -/

/-- **The Sacks jump theorem** (Sacks 1963; Lempp–Lerman, p. 9): the case `C = ∅′` of
`sacks_jump_coneAvoiding`. -/
theorem sacks_jump {J : Set ℕ} (hJ : ArithmeticalHierarchy.IsSigma ∅ 2 (· ∈ J))
    (hJ' : zeroJump ≤ of J) : ∃ A : Set ℕ, REPred (· ∈ A) ∧ of A.jump = of J := by
  obtain ⟨A, hA, hAJ, -⟩ := sacks_jump_coneAvoiding hJ hJ' le_rfl
    (Set.not_computablePred_mem_jump ∅)
  exact ⟨A, hA, hAJ⟩

/-- The jump of a c.e. set is `Σ⁰₂` and computes `∅′`. -/
theorem isSigma_two_jump_of_rePred {A : Set ℕ} (hA : REPred (· ∈ A)) :
    ArithmeticalHierarchy.IsSigma ∅ 2 (· ∈ A.jump) ∧ zeroJump ≤ of A.jump := by
  sorry

/-- **A high incomplete c.e. degree**: a c.e. degree `a < 0′` with `a′ = 0″`. -/
theorem exists_isCE_high_lt_zeroJump :
    ∃ a, IsCE a ∧ a < zeroJump ∧ jump a = jump zeroJump := by
  have hJ : ArithmeticalHierarchy.IsSigma ∅ 2 (· ∈ (∅ : Set ℕ).jump.jump) :=
    ArithmeticalHierarchy.isSigma_two_iff_isSigma_one_jump.2 ArithmeticalHierarchy.isSigma_one_jump
  have hjz : jump zeroJump = of (∅ : Set ℕ).jump.jump := jump_of _
  obtain ⟨A, hA, hAJ, hC⟩ := sacks_jump_coneAvoiding hJ (hjz ▸ (lt_jump zeroJump).le) le_rfl
    (Set.not_computablePred_mem_jump ∅)
  refine ⟨of A, ⟨A, hA, rfl⟩,
    lt_of_le_of_ne (IsCE.le_zeroJump ⟨A, hA, rfl⟩) fun h => hC h.ge, ?_⟩
  rw [jump_of, hAJ, hjz]

/-! ### §4.3 Density of the c.e. degrees -/

/-- **Sacks density**, in Lempp–Lerman's form (p. 13): for c.e. `D <_T C` there is a c.e. `A`
with `D <_T A ⊕ D <_T C`. -/
theorem sacks_density {C D : Set ℕ} (hC : REPred (· ∈ C)) (hD : REPred (· ∈ D))
    (hDC : of D < of C) :
    ∃ A : Set ℕ, REPred (· ∈ A) ∧ of D < of (A.turingJoin D) ∧ of (A.turingJoin D) < of C := by
  sorry

/-- **The c.e. degrees are dense.** -/
theorem exists_isCE_mem_Ioo {a b : SetDegree} (ha : IsCE a) (hb : IsCE b) (hab : a < b) :
    ∃ c, IsCE c ∧ a < c ∧ c < b := by
  obtain ⟨D, hD, rfl⟩ := ha
  obtain ⟨C, hC, rfl⟩ := hb
  obtain ⟨A, hA, h₁, h₂⟩ := sacks_density hC hD hab
  refine ⟨of (A.turingJoin D), ?_, h₁, h₂⟩
  rw [of_sup]
  exact IsCE.sup ⟨A, hA, rfl⟩ ⟨D, hD, rfl⟩

/-! ### §4.4 The Lachlan–Yates minimal pair -/

/-- **The Lachlan–Yates minimal pair** (Miller, Thm 32.1): noncomputable c.e. sets `A₀, A₁` such
that every set computable from both is computable. -/
theorem lachlan_yates :
    ∃ A₀ A₁ : Set ℕ, REPred (· ∈ A₀) ∧ REPred (· ∈ A₁) ∧ ¬ComputablePred (· ∈ A₀) ∧
      ¬ComputablePred (· ∈ A₁) ∧
      ∀ B : Set ℕ, of B ≤ of A₀ → of B ≤ of A₁ → ComputablePred (· ∈ B) := by
  sorry

/-- **A minimal pair of c.e. degrees.** -/
theorem exists_isMinimalPair_isCE : ∃ a b, IsMinimalPair a b ∧ IsCE a ∧ IsCE b := by
  obtain ⟨A₀, A₁, h₀, h₁, hn₀, hn₁, hB⟩ := lachlan_yates
  refine ⟨of A₀, of A₁, ⟨?_, ?_, fun x hx₀ hx₁ => ?_⟩, ⟨A₀, h₀, rfl⟩, ⟨A₁, h₁, rfl⟩⟩
  · exact bot_lt_iff_ne_bot.2 fun h => hn₀ (of_eq_bot_iff.1 h)
  · exact bot_lt_iff_ne_bot.2 fun h => hn₁ (of_eq_bot_iff.1 h)
  · obtain ⟨B, rfl⟩ := x.exists_eq_of
    exact of_eq_bot_iff.2 (hB B hx₀ hx₁)

end TauCetiRoadmap.DegreeTheory
