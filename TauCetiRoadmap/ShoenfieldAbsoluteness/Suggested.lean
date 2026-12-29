module

public import Mathlib
public import TauCeti.ModelTheory.SetTheory.DeltaZero
public import TauCeti.ModelTheory.SetTheory.Function
public import TauCeti.ModelTheory.SetTheory.ZFC
public import TauCeti.ModelTheory.SetTheory.ZFSet
public import TauCeti.SetTheory.Forcing.CodedPreorder.Generic
public import TauCeti.SetTheory.Forcing.CodedPreorder.Name
public import TauCeti.SetTheory.Forcing.PName.Extension
public import TauCetiRoadmap.TransitiveModelsAndAbsoluteness.Suggested
public import TauCetiRoadmap.SecondOrderArithmetic.Suggested

/-!
# Mostowski, Shoenfield, and Lévy absoluteness and forcing invariance: target signatures

The roadmap is `README.md` in this folder; this file is not the roadmap. It states the roadmap's
principal definitions and headline theorems against the pinned Mathlib and Tau Ceti, each with
`sorry`. Every definition has a real body; every other target, with its API and its Checks, is
specified in `README.md` only.
-/

@[expose] public section

universe u

namespace TauCetiRoadmap.ShoenfieldAbsoluteness

open FirstOrder FirstOrder.Language Order Cardinal ZFSet
open TauCeti.Forcing
open TauCetiRoadmap.TransitiveModelsAndAbsoluteness
open TauCetiRoadmap.SecondOrderArithmetic

/-! ## Layer 0: `ω`-arithmetic, well-foundedness, and tree-branch absoluteness -/

/-- The `n`-th von Neumann natural number inside `ZFSet.{u}` (README 0.1). -/
noncomputable def natToZF (n : ℕ) : ZFSet.{u} :=
  (n : Ordinal.{u}).toZFSet

/-- The graph `{(n, f n) | n ∈ ω}` of a Baire-space real `f : ℕ → ℕ` inside `ZFSet.{u}`
(README 0.1). -/
noncomputable def realGraph (f : ℕ → ℕ) : ZFSet.{u} :=
  ZFSet.range fun n : ℕ ↦ ZFSet.pair (natToZF.{u} n) (natToZF.{u} (f n))

/-- A real `f : ℕ → ℕ` belongs to a class `C : ZFClass.{u}` when its graph lies in `C`
(README 0.1). -/
def MemReal (C : ZFClass.{u}) (f : ℕ → ℕ) : Prop :=
  realGraph.{u} f ∈ C

/-- `s` is a finite sequence of length `n` in `X` (README 0.1). -/
def IsFinSeqOfLen (X : ZFSet.{u}) (n : ℕ) (s : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc (natToZF.{u} n) X s

/-- The length-`n` prefix graph of a sequence `f : ℕ → ZFSet.{u}` (README 0.1). -/
noncomputable def prefixGraph (f : ℕ → ZFSet.{u}) (n : ℕ) : ZFSet.{u} :=
  ZFSet.range fun k : Fin n ↦ ZFSet.pair (natToZF.{u} k.1) (f k.1)

/-- `R` is well-founded on `A` in the sense of a class `C` (README 0.2). -/
def IsWellFoundedIn (C : ZFClass.{u}) (A R : ZFSet.{u}) : Prop :=
  ∀ S ∈ C, S ⊆ A → S.Nonempty → ∃ m ∈ S, ∀ x ∈ S, ZFSet.pair x m ∉ R

/-- `ρ` is a strictly order-preserving rank function from `(A, R)` into `o` (README 0.2). -/
def IsRankFunc (A R o ρ : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc A o ρ ∧
    ∀ x ∈ A, ∀ y ∈ A, ZFSet.pair x y ∈ R →
      ∀ rx ry, ZFSet.pair x rx ∈ ρ → ZFSet.pair y ry ∈ ρ → rx ∈ ry

/-- Carrier-indexed absoluteness of well-foundedness between `V` and a transitive class `C ⊨ ZF`
(README 0.2). -/
theorem wellFounded_iff_internal {C : ZFClass.{u}} {A R : ZFSet.{u}}
    (hC : ZFClass.IsTransitive C) [C ⊨ Theory.zf] (hA : A ∈ C) (hR : R ∈ C) :
    WellFounded (fun x y : A ↦ ZFSet.pair (x : ZFSet.{u}) y ∈ R) ↔ IsWellFoundedIn C A R :=
  sorry

/-- Exact surjective rank function inside a transitive class `C ⊨ ZF` with zero Choice
(README 0.2). -/
theorem exists_exact_rank_surj {C : ZFClass.{u}} {A R : ZFSet.{u}}
    (hC : ZFClass.IsTransitive C) [C ⊨ Theory.zf] (hA : A ∈ C) (hR : R ∈ C)
    (hwf : IsWellFoundedIn C A R) :
    ∃ γ : Ordinal.{u}, γ.toZFSet ∈ C ∧ ∃ ρ ∈ C,
      ZFSet.IsSurjFunc A γ.toZFSet ρ ∧ IsRankFunc A R γ.toZFSet ρ :=
  sorry

/-- A `ZFSet`-tree on `X`: a set of finite sequences in `X` closed under prefixes (README 0.3). -/
def IsZFTree (X T : ZFSet.{u}) : Prop :=
  (∀ s ∈ T, ∃ n : ℕ, IsFinSeqOfLen X n s) ∧
  (∀ s ∈ T, ∀ (n m : ℕ), IsFinSeqOfLen X n s → m ≤ n →
    ZFSet.sep (fun p ↦ ∃ k : ℕ, k < m ∧ ∃ x ∈ X, p = ZFSet.pair (natToZF.{u} k) x) s ∈ T)

/-- `T` has an infinite branch in `V` (README 0.3). -/
def HasBranch (X T : ZFSet.{u}) : Prop :=
  ∃ f : ℕ → ZFSet.{u}, (∀ n, f n ∈ X) ∧ ∀ n, prefixGraph f n ∈ T

/-- `T` has an infinite branch belonging to a class `C` (README 0.3). -/
def HasBranchIn (C : ZFClass.{u}) (X T : ZFSet.{u}) : Prop :=
  ∃ f : ℕ → ZFSet.{u}, (∀ n, f n ∈ X) ∧
    (ZFSet.range fun n : ℕ ↦ ZFSet.pair (natToZF.{u} n) (f n)) ∈ C ∧
    ∀ n, prefixGraph f n ∈ T

/-- `W` is a strict well-order on `X` (README 0.3). -/
def IsWellOrderOn (X W : ZFSet.{u}) : Prop :=
  W ⊆ ZFSet.prod X X ∧
  (∀ x ∈ X, ZFSet.pair x x ∉ W) ∧
  (∀ x ∈ X, ∀ y ∈ X, ∀ z ∈ X,
    ZFSet.pair x y ∈ W → ZFSet.pair y z ∈ W → ZFSet.pair x z ∈ W) ∧
  (∀ x ∈ X, ∀ y ∈ X, x = y ∨ ZFSet.pair x y ∈ W ∨ ZFSet.pair y x ∈ W) ∧
  WellFounded (fun x y : X ↦ ZFSet.pair (x : ZFSet.{u}) y ∈ W)

/-- Absoluteness of infinite tree branches on any well-ordered carrier in a transitive class
`C ⊨ ZF` (README 0.3). -/
theorem tree_hasBranch_iff_hasBranchIn {C : ZFClass.{u}} {X W T : ZFSet.{u}}
    (hC : ZFClass.IsTransitive C) [C ⊨ Theory.zf] (hX : X ∈ C) (hW : W ∈ C) (hWO : IsWellOrderOn X W)
    (hT : T ∈ C) (hTree : IsZFTree X T) :
    HasBranch X T ↔ HasBranchIn C X T :=
  sorry

/-! ## Layer 1: uniform projective hierarchy and bridges -/

/-- Arithmetic terms with `r` real variables and `n` natural-number variables (README 1.1). -/
inductive Term (r n : ℕ) : Type
  | zero : Term r n
  | one : Term r n
  | var : Fin n → Term r n
  | add : Term r n → Term r n → Term r n
  | mul : Term r n → Term r n → Term r n
  | pair : Term r n → Term r n → Term r n
  | unpair1 : Term r n → Term r n
  | unpair2 : Term r n → Term r n
  | app : Fin r → Term r n → Term r n

/-- Evaluation of an arithmetic term at real parameters `a` and number assignment `env`
(README 1.1). -/
def Term.eval {r n : ℕ} (a : Fin r → ℕ → ℕ) (env : Fin n → ℕ) : Term r n → ℕ
  | .zero => 0
  | .one => 1
  | .var i => env i
  | .add t₁ t₂ => t₁.eval a env + t₂.eval a env
  | .mul t₁ t₂ => t₁.eval a env * t₂.eval a env
  | .pair t₁ t₂ => Nat.pair (t₁.eval a env) (t₂.eval a env)
  | .unpair1 t => (t.eval a env).unpair.1
  | .unpair2 t => (t.eval a env).unpair.2
  | .app i t => a i (t.eval a env)

/-- First-order arithmetic (`Δ¹₀`) formulas with `r` real parameters and `n` number variables
(README 1.1). -/
inductive ArithFormula (r : ℕ) : ℕ → Type
  | eq {n : ℕ} : Term r n → Term r n → ArithFormula r n
  | lt {n : ℕ} : Term r n → Term r n → ArithFormula r n
  | not {n : ℕ} : ArithFormula r n → ArithFormula r n
  | and {n : ℕ} : ArithFormula r n → ArithFormula r n → ArithFormula r n
  | or {n : ℕ} : ArithFormula r n → ArithFormula r n → ArithFormula r n
  | imp {n : ℕ} : ArithFormula r n → ArithFormula r n → ArithFormula r n
  | all {n : ℕ} : ArithFormula r (n + 1) → ArithFormula r n
  | ex {n : ℕ} : ArithFormula r (n + 1) → ArithFormula r n

/-- Standard realization of an `ArithFormula` (README 1.1). -/
def ArithFormula.Realize {r : ℕ} (a : Fin r → ℕ → ℕ) :
    ∀ {n : ℕ}, ArithFormula r n → (Fin n → ℕ) → Prop
  | _, .eq t₁ t₂, env => t₁.eval a env = t₂.eval a env
  | _, .lt t₁ t₂, env => t₁.eval a env < t₂.eval a env
  | _, .not φ, env => ¬ φ.Realize a env
  | _, .and φ ψ, env => φ.Realize a env ∧ ψ.Realize a env
  | _, .or φ ψ, env => φ.Realize a env ∨ ψ.Realize a env
  | _, .imp φ ψ, env => φ.Realize a env → ψ.Realize a env
  | _, .all φ, env => ∀ k : ℕ, φ.Realize a (Fin.cons k env)
  | _, .ex φ, env => ∃ k : ℕ, φ.Realize a (Fin.cons k env)

/-- Polarity (`Σ` vs. `Π`) in the projective hierarchy (README 1.1). -/
inductive Polarity : Type
  | sigma : Polarity
  | pi : Polarity

/-- Dual polarity (README 1.1). -/
def Polarity.flip : Polarity → Polarity
  | .sigma => .pi
  | .pi => .sigma

/-- Uniform inductive projective hierarchy `Σ¹_k` / `Π¹_k` with `r` free real variables and `n` free
natural-number variables (README 1.1). -/
inductive ProjectiveFormula : Polarity → ℕ → ℕ → ℕ → Type
  | arith {pol : Polarity} {r n : ℕ} : ArithFormula r n → ProjectiveFormula pol 0 r n
  | exReal {k r n : ℕ} : ProjectiveFormula .pi k (r + 1) n → ProjectiveFormula .sigma (k + 1) r n
  | allReal {k r n : ℕ} : ProjectiveFormula .sigma k (r + 1) n → ProjectiveFormula .pi (k + 1) r n

/-- `Σ¹_k` formulas (README 1.1). -/
abbrev Sigma1 (k r n : ℕ) := ProjectiveFormula .sigma k r n
/-- `Π¹_k` formulas (README 1.1). -/
abbrev Pi1 (k r n : ℕ) := ProjectiveFormula .pi k r n

abbrev Sigma11 (r n : ℕ) := Sigma1 1 r n
abbrev Pi11 (r n : ℕ) := Pi1 1 r n
abbrev Sigma12 (r n : ℕ) := Sigma1 2 r n
abbrev Pi12 (r n : ℕ) := Pi1 2 r n
abbrev Sigma13 (r n : ℕ) := Sigma1 3 r n
abbrev Pi13 (r n : ℕ) := Pi1 3 r n

/-- Syntactic negation exchanging `Σ¹_k` and `Π¹_k` at every level `k` (README 1.1). -/
def ProjectiveFormula.neg : ∀ {pol : Polarity} {k r n : ℕ},
    ProjectiveFormula pol k r n → ProjectiveFormula pol.flip k r n
  | _, _, _, _, .arith φ => .arith (.not φ)
  | _, _, _, _, .exReal ψ => .allReal ψ.neg
  | _, _, _, _, .allReal φ => .exReal φ.neg

/-- External semantics of a projective formula in `V` (README 1.1). -/
def ProjectiveFormula.RealizeV : ∀ {pol : Polarity} {k r n : ℕ},
    ProjectiveFormula pol k r n → (Fin r → ℕ → ℕ) → (Fin n → ℕ) → Prop
  | _, _, _, _, .arith φ, a, env => φ.Realize a env
  | _, _, _, _, .exReal ψ, a, env => ∃ x : ℕ → ℕ, ψ.RealizeV (Fin.cons x a) env
  | _, _, _, _, .allReal φ, a, env => ∀ x : ℕ → ℕ, φ.RealizeV (Fin.cons x a) env

/-- Class-relativized semantics of a projective formula inside `C : ZFClass.{u}` (README 1.1). -/
def ProjectiveFormula.RealizeC (C : ZFClass.{u}) : ∀ {pol : Polarity} {k r n : ℕ},
    ProjectiveFormula pol k r n → (Fin r → ℕ → ℕ) → (Fin n → ℕ) → Prop
  | _, _, _, _, .arith φ, a, env => φ.Realize a env
  | _, _, _, _, .exReal ψ, a, env => ∃ x : ℕ → ℕ, MemReal C x ∧ ψ.RealizeC C (Fin.cons x a) env
  | _, _, _, _, .allReal φ, a, env => ∀ x : ℕ → ℕ, MemReal C x → φ.RealizeC C (Fin.cons x a) env

/-- Set-model specialization of `ProjectiveFormula.RealizeC` (README 1.1). -/
abbrev ProjectiveFormula.RealizeM (M : ZFSet.{u}) {pol : Polarity} {k r n : ℕ}
    (φ : ProjectiveFormula pol k r n) (a : Fin r → ℕ → ℕ) (env : Fin n → ℕ) : Prop :=
  φ.RealizeC (M : Set ZFSet.{u}) a env

/-- Canonical variable assignment in `ZFSet.{u}` for translated projective formulas (README 1.3). -/
noncomputable def setAssignV {r n : ℕ} (a : Fin r → ℕ → ℕ) (env : Fin n → ℕ) :
    Fin r ⊕ Fin n → ZFSet.{u} :=
  Sum.elim (fun i ↦ realGraph.{u} (a i)) (fun j ↦ natToZF.{u} (env j))

/-- Canonical variable assignment inside a class `C` containing `(a i)` and `ω` (README 1.3). -/
noncomputable def setAssignC {C : ZFClass.{u}} {r n : ℕ}
    {a : Fin r → ℕ → ℕ} (ha : ∀ i, MemReal C (a i))
    {env : Fin n → ℕ} (henv : ∀ j, natToZF.{u} (env j) ∈ C) :
    Fin r ⊕ Fin n → C :=
  Sum.elim (fun i ↦ ⟨realGraph.{u} (a i), ha i⟩) (fun j ↦ ⟨natToZF.{u} (env j), henv j⟩)

/-- Boldface `Σ¹₁` subsets of Baire space are precisely the analytic sets (README 1.4). -/
theorem sigma11_realizeV_iff_analyticSet (A : Set (ℕ → ℕ)) :
    MeasureTheory.AnalyticSet A ↔
      ∃ (r : ℕ) (φ : Sigma11 (r + 1) 0) (a : Fin r → ℕ → ℕ),
        ∀ x : ℕ → ℕ, x ∈ A ↔ φ.RealizeV (Fin.cons x a) Fin.elim0 :=
  sorry

/-- The `ω`-model of second-order arithmetic induced by a transitive class `C` containing at least
one real (e.g., any transitive `C ⊨ ZF`) (README 1.4). -/
def omegaModelOfClass (C : ZFClass.{u})
    (hne : ({S : Set ℕ | MemReal C (S.indicator 1)} : Set (Set ℕ)).Nonempty) :
    SecondOrder.Model ℕ :=
  omegaModel {S : Set ℕ | MemReal C (S.indicator 1)} hne

/-! ## Layer 2: Mostowski, Shoenfield, and Lévy absoluteness -/

/-- **Mostowski's absoluteness theorem for `Σ¹₁`** on transitive classes `C ⊨ ZF` (README 2.1). -/
theorem mostowski_sigma11_absoluteness {C : ZFClass.{u}} (hC : ZFClass.IsTransitive C) [C ⊨ Theory.zf]
    {r n : ℕ} (φ : Sigma11 r n) {a : Fin r → ℕ → ℕ} (ha : ∀ i, MemReal C (a i))
    (env : Fin n → ℕ) :
    φ.RealizeC C a env ↔ φ.RealizeV a env :=
  sorry

/-- **Mostowski's absoluteness theorem for `Π¹₁`** on transitive classes `C ⊨ ZF` (README 2.1). -/
theorem mostowski_pi11_absoluteness {C : ZFClass.{u}} (hC : ZFClass.IsTransitive C) [C ⊨ Theory.zf]
    {r n : ℕ} (φ : Pi11 r n) {a : Fin r → ℕ → ℕ} (ha : ∀ i, MemReal C (a i))
    (env : Fin n → ℕ) :
    φ.RealizeC C a env ↔ φ.RealizeV a env :=
  sorry

/-- A subset `A ⊆ ℕ → ℕ` is `κ`-Suslin when it is the first-coordinate projection of a `ZFSet`-tree
on `ω × κ` (README 2.2). -/
def IsKappaSuslin (κ : Cardinal.{u}) (A : Set (ℕ → ℕ)) : Prop :=
  ∃ T : ZFSet.{u}, IsZFTree (ZFSet.prod ZFSet.omega κ.ord.toZFSet) T ∧
    ∀ x : ℕ → ℕ, x ∈ A ↔
      ∃ g : ℕ → Ordinal.{u}, (∀ n, g n < κ.ord) ∧
        ∀ n, prefixGraph (fun k ↦ ZFSet.pair (natToZF.{u} (x k)) (g k).toZFSet) n ∈ T

/-- **Shoenfield's `ℵ₁`-Suslin theorem:** every boldface `Σ¹₂` subset of Baire space is
`ℵ₁`-Suslin (README 2.2). -/
theorem sigma12_isAlephOneSuslin {r : ℕ} (φ : Sigma12 (r + 1) 0) (a : Fin r → ℕ → ℕ) :
    IsKappaSuslin (Cardinal.aleph.{u} 1)
      {x : ℕ → ℕ | φ.RealizeV (Fin.cons x a) Fin.elim0} :=
  sorry

/-- **Shoenfield's absoluteness theorem for `Σ¹₂`** between a transitive class `C ⊨ ZF` containing
all countable ordinals and `V` (README 2.3). -/
theorem shoenfield_sigma12_absoluteness {C : ZFClass.{u}} (hC : ZFClass.IsTransitive C) [C ⊨ Theory.zf]
    (hω₁ : ∀ γ : Ordinal.{u}, γ < (Cardinal.aleph.{u} 1).ord → γ.toZFSet ∈ C)
    {r n : ℕ} (φ : Sigma12 r n) {a : Fin r → ℕ → ℕ} (ha : ∀ i, MemReal C (a i))
    (env : Fin n → ℕ) :
    φ.RealizeC C a env ↔ φ.RealizeV a env :=
  sorry

/-- **Shoenfield's absoluteness theorem for `Π¹₂`** between a transitive class `C ⊨ ZF` containing
all countable ordinals and `V` (README 2.3). -/
theorem shoenfield_pi12_absoluteness {C : ZFClass.{u}} (hC : ZFClass.IsTransitive C) [C ⊨ Theory.zf]
    (hω₁ : ∀ γ : Ordinal.{u}, γ < (Cardinal.aleph.{u} 1).ord → γ.toZFSet ∈ C)
    {r n : ℕ} (φ : Pi12 r n) {a : Fin r → ℕ → ℕ} (ha : ∀ i, MemReal C (a i))
    (env : Fin n → ℕ) :
    φ.RealizeC C a env ↔ φ.RealizeV a env :=
  sorry

/-- **Relative Shoenfield absoluteness** for nested transitive classes `C ⊆ D` of `ZF` sharing all
`D`-countable ordinals (README 2.3). -/
theorem shoenfield_sigma12_rel {C D : ZFClass.{u}}
    (hC : ZFClass.IsTransitive C) [C ⊨ Theory.zf]
    (hD : ZFClass.IsTransitive D) [D ⊨ Theory.zf]
    (hCD : C ⊆ D)
    (hOrd : ∀ γ : Ordinal.{u}, γ.toZFSet ∈ D →
      (∃ f ∈ D, ZFSet.IsSurjFunc ZFSet.omega γ.toZFSet f) → γ.toZFSet ∈ C)
    {r n : ℕ} (φ : Sigma12 r n) {a : Fin r → ℕ → ℕ} (ha : ∀ i, MemReal C (a i))
    (env : Fin n → ℕ) :
    φ.RealizeC C a env ↔ φ.RealizeC D a env :=
  sorry

/-- **Same-rank Shoenfield absoluteness** for nested transitive sets `M ⊆ N` of `ZF` with
`rank N ≤ rank M`, applicable to countable transitive models (README 2.3). -/
theorem shoenfield_same_rank_models {M N : ZFSet.{u}}
    (hM : M.IsTransitive) [M ⊨ Theory.zf]
    (hN : N.IsTransitive) [N ⊨ Theory.zf]
    (hMN : M ⊆ N) (hrank : ZFSet.rank N ≤ ZFSet.rank M)
    {r n : ℕ} {a : Fin r → ℕ → ℕ} (ha : ∀ i, MemReal (M : Set ZFSet.{u}) (a i))
    (env : Fin n → ℕ) :
    (∀ φ : Sigma12 r n, φ.RealizeM M a env ↔ φ.RealizeM N a env) ∧
    (∀ ψ : Pi12 r n, ψ.RealizeM M a env ↔ ψ.RealizeM N a env) :=
  sorry

/-- **Lévy's `Σ₁`-absoluteness theorem:** for every uncountable cardinal `κ` (regular or singular),
`H_κ ≺_{Σ₁} V` (README 2.4). -/
theorem levy_sigma1_absoluteness {κ : Cardinal.{u}} (hunc : ℵ₀ < κ)
    {k m : ℕ} (φ : Language.set.Formula (Fin k ⊕ Fin m)) (hφ : φ.IsDeltaZero)
    (v : Fin k → hereditarilyLT κ) :
    (∃ w : Fin m → ZFSet.{u}, φ.Realize (Sum.elim (Subtype.val ∘ v) w)) ↔
      (∃ w : Fin m → hereditarilyLT κ, φ.Realize (Sum.elim v w)) :=
  sorry

/-! ## Layer 3: forcing invariance and sharpness -/

/-- Parameter-free translation of the full projective hierarchy into
`FirstOrder.Language.set.Formula`, faithfully realizing every projective level across all
transitive classes `C ⊨ ZF` and giving Shoenfield forcing invariance in `PName.extension`
(README 1.3, 3.1). -/
theorem exists_projective_toSetFormula_forcing_invariant :
    ∃ (tr : ∀ {pol : Polarity} {k r n : ℕ},
        ProjectiveFormula pol k r n → Language.set.Formula (Fin r ⊕ Fin n)),
      (∀ {C : ZFClass.{u}} (hC : ZFClass.IsTransitive C) [C ⊨ Theory.zf]
          {pol : Polarity} {k r n : ℕ} (φ : ProjectiveFormula pol k r n)
          {a : Fin r → ℕ → ℕ} (ha : ∀ i, MemReal C (a i))
          {env : Fin n → ℕ} (henv : ∀ j, natToZF.{u} (env j) ∈ C),
        (tr φ).Realize (setAssignC ha henv) ↔ φ.RealizeC C a env) ∧
      (∀ {M : ZFSet.{u}} (hM : M.IsTransitive) [M ⊨ Theory.zf]
        (P : CodedPreorder M) (G : PFilter P.Cond) (hG : G.IsGeneric P.codedDenseSets)
        {r n : ℕ} (φ : Sigma12 r n) {a : Fin r → ℕ → ℕ}
        (ha : ∀ i, MemReal (M : Set ZFSet.{u}) (a i))
        {env : Fin n → ℕ} (henv : ∀ j, natToZF.{u} (env j) ∈ (M : Set ZFSet.{u})),
        ∃ (ext : ZFSet.{u}) (hsub : M ⊆ ext),
          ext.IsTransitive ∧ ZFSet.rank ext ≤ ZFSet.rank M ∧
          (∀ x : ZFSet.{u}, x ∈ ext ↔ x ∈ PName.extension P.groundNames G) ∧
          ((tr φ).Realize (setAssignC (C := (M : Set ZFSet.{u})) ha henv) ↔
            (tr φ).Realize (setAssignC (C := (ext : Set ZFSet.{u}))
              (fun i ↦ hsub (ha i)) (fun j ↦ hsub (henv j))))) :=
  sorry

/-- Over any countable transitive `M ⊨ ZF`, Cohen forcing `Fn(ω, 2)` adds a new binary real in a
same-rank extension while keeping every `Σ¹₂` and `Π¹₂` formula with ground real parameters
invariant (README 3.2). -/
theorem exists_cohen_extension_adding_real_preserving_sigma12 {M : ZFSet.{u}}
    (hM : M.IsTransitive) [M ⊨ Theory.zf] [Countable M] :
    ∃ (N : ZFSet.{u}) (_ : N.IsTransitive) (_ : N ⊨ Theory.zf),
      M ⊆ N ∧ ZFSet.rank N ≤ ZFSet.rank M ∧
      (∃ c : ℕ → ℕ, (∀ n, c n < 2) ∧
        MemReal (N : Set ZFSet.{u}) c ∧ ¬ MemReal (M : Set ZFSet.{u}) c) ∧
      (∀ {r n : ℕ} {a : Fin r → ℕ → ℕ}
        (_ : ∀ i, MemReal (M : Set ZFSet.{u}) (a i)) (env : Fin n → ℕ),
        (∀ φ : Sigma12 r n, φ.RealizeM M a env ↔ φ.RealizeM N a env) ∧
        (∀ ψ : Pi12 r n, ψ.RealizeM M a env ↔ ψ.RealizeM N a env)) :=
  sorry

/-- Over any countable transitive `M ⊨ ZF`, collapse forcing `Fn(ω, κ)` makes an `M`-uncountable
nonempty `κ ∈ M` countable in a same-rank extension while keeping every `Σ¹₂` and `Π¹₂` formula
with ground real parameters invariant (README 3.2). -/
theorem exists_collapse_extension_flipping_uncountability_preserving_sigma12 {M κ : ZFSet.{u}}
    (hM : M.IsTransitive) [M ⊨ Theory.zf] [Countable M]
    (hκ : κ ∈ M) (hne : κ.Nonempty) (huncount : ¬ ∃ f ∈ M, ZFSet.IsSurjFunc ZFSet.omega κ f) :
    ∃ (N : ZFSet.{u}) (_ : N.IsTransitive) (_ : N ⊨ Theory.zf),
      M ⊆ N ∧ ZFSet.rank N ≤ ZFSet.rank M ∧
      (∃ f ∈ N, ZFSet.IsSurjFunc ZFSet.omega κ f) ∧
      (∀ {r n : ℕ} {a : Fin r → ℕ → ℕ}
        (_ : ∀ i, MemReal (M : Set ZFSet.{u}) (a i)) (env : Fin n → ℕ),
        (∀ φ : Sigma12 r n, φ.RealizeM M a env ↔ φ.RealizeM N a env) ∧
        (∀ ψ : Pi12 r n, ψ.RealizeM M a env ↔ ψ.RealizeM N a env)) :=
  sorry

/-- One-way level-3 absoluteness at the `Σ¹₃` / `Π¹₃` boundary: between same-rank transitive
models `M ⊆ N` of `ZF`, `Σ¹₃` formulas are upward absolute and `Π¹₃` formulas are downward
absolute (README 3.2). -/
theorem sigma13_upward_and_pi13_downward_same_rank {M N : ZFSet.{u}}
    (hM : M.IsTransitive) [M ⊨ Theory.zf] (hN : N.IsTransitive) [N ⊨ Theory.zf]
    (hMN : M ⊆ N) (hrank : ZFSet.rank N ≤ ZFSet.rank M)
    {r n : ℕ} {a : Fin r → ℕ → ℕ} (ha : ∀ i, MemReal (M : Set ZFSet.{u}) (a i))
    (env : Fin n → ℕ) :
    (∀ φ : Sigma13 r n, φ.RealizeM M a env → φ.RealizeM N a env) ∧
    (∀ ψ : Pi13 r n, ψ.RealizeM N a env → ψ.RealizeM M a env) :=
  sorry

end TauCetiRoadmap.ShoenfieldAbsoluteness
