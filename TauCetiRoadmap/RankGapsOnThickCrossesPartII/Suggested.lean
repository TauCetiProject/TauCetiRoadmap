module

public import Mathlib.Algebra.CharP.Defs
public import Mathlib.Basic.Real.Basic
public import Mathlib.LinearAlgebra.FiniteDimensional.Defs
public import Mathlib.LinearAlgebra.PiTensorProduct.Basic

/-!
# Rank gaps on thick crosses, part II: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the few definitions they
need.

Stated here: the detection law (README 12.4, `detection_law`). For a stage over a
finite-dimensional commutative algebra over any field, one detector test, depending on the stage
only, scores every charged family dominated by a slot with a vacuum structure of density `ρ > 0`
at least `ρ ^ (q + 1)` below that slot. Its definitions are those of README Layer 10. The slots,
detector tests, outputs and scores of RankTestsAndBlockApproximation §8.1 are restated here under
their names there (`Pos`, `Slot`, `Tag`, `Slot.space`, `DetectorTest`, `DetectorTest.output`,
`DetectorTest.score`), as a roadmap file cannot import another.

Headline theorems that are not statable at the pins, and what each lacks:

* the expansion law (README 8.3) and the principal law (README 8.5): they are statements about
  the Godement cochain rings `C⁰(D_n)` of the thickenings `D_n` of the curve of a panel, indexed
  by geometric points through strict henselisations, and about the twisted bundles of the cochain
  model of RankGapsOnThickCrosses Layer 2. Neither pinned library has panels (the flags of
  RankGapsOnThickCrosses §1.2), small-étale Godement cochains or twisted bundles in that model;
* the geometric gap law (README 14.1) and the score gap on a board (README 14.3): they need boards,
  their tilts, levels, warps, vacuum bases, evaluation-goodness, charged data and the ahead
  condition (RankGapsOnThickCrosses Layers 1–7), none of which the pins have;
* the push law (README 15.1): it is a statement about neutral twisted bundles of the cochain
  model and their direct images along finite flat morphisms, which the pins do not have;
* bounded exponent (README 15.3): it quantifies over boards, levels and admissible families,
  which are built from twisted bundles, frames and letters (README 15.2), and over the
  repertoires and approximability of RankTestsAndBlockApproximation §§1.1 and 1.3; the first
  three are not in the pins.
-/

@[expose] public section

noncomputable section

open Module
open scoped TensorProduct

namespace TauCetiRoadmap.RankGapsOnThickCrossesPartII

/-! ## Layer 10: The detection interface -/

/-- RankTestsAndBlockApproximation §8.1: the positions `0, …, q` of a detector test. -/
abbrev Pos (q : ℕ) := Fin (q + 1)

/-- RankTestsAndBlockApproximation §8.1: a slot on `ι`, three `k`-subspaces `H`, `V` and `H⁺`
of `ι → C`. -/
structure Slot (k C ι : Type) [Field k] [CommRing C] [Algebra k C] where
  /-- The horizontal side `H`. -/
  H : Submodule k (ι → C)
  /-- The vertical side `V`. -/
  V : Submodule k (ι → C)
  /-- The twisted horizontal side `H⁺`. -/
  Hplus : Submodule k (ι → C)

/-- RankTestsAndBlockApproximation §8.1: the tags full, `H`, `V` and `H⁺` of a column. -/
inductive Tag
  | full
  | H
  | V
  | Hplus

section Detectors

variable {k : Type} [Field k] {C : Type} [CommRing C] [Algebra k C]

/-- RankTestsAndBlockApproximation §8.1: the space of a slot at a tag, all of `ι → C` for the
tag full and the named side otherwise. -/
def Slot.space {ι : Type} (S : Slot k C ι) : Tag → Submodule k (ι → C)
  | .full => ⊤
  | .H => S.H
  | .V => S.V
  | .Hplus => S.Hplus

/-- RankTestsAndBlockApproximation §8.1: a detector test over `C` on the positions `Pos q`,
with finite sets of rows, columns and terms, a tag for each column and position, and a
coefficient in `C` for each row, column, term and position. -/
structure DetectorTest (C : Type) (q : ℕ) where
  /-- The rows. -/
  Row : Type
  /-- The columns. -/
  Col : Type
  /-- The terms. -/
  Term : Type
  [instRow : Fintype Row]
  [instCol : Fintype Col]
  [instTerm : Fintype Term]
  /-- The tag of each column at each position. -/
  tag : Col → Pos q → Tag
  /-- The coefficients. -/
  coeff : Row → Col → Term → Pos q → C

namespace DetectorTest

variable {q : ℕ}

instance (D : DetectorTest C q) : Fintype D.Row := D.instRow

instance (D : DetectorTest C q) : Fintype D.Col := D.instCol

instance (D : DetectorTest C q) : Fintype D.Term := D.instTerm

/-- RankTestsAndBlockApproximation §8.1: the output of `D` at slots `S` on `ι`, the `k`-span,
inside the maps from the rows to the tensor power `⨂_i (ι → C)` over `k`, of the vectors
`r ↦ Σ_t ⨂_i coeff(r, j, t, i) • v_i`, over the columns `j` and the families `v` whose member at
`i` lies in the space of `S i` at the tag of `j` at `i`. -/
def output {ι : Type} (D : DetectorTest C q) (S : Pos q → Slot k C ι) :
    Submodule k (D.Row → ⨂[k] _ : Pos q, ι → C) :=
  Submodule.span k {y | ∃ (j : D.Col) (v : Pos q → ι → C),
    (∀ i, v i ∈ (S i).space (D.tag j i)) ∧ y = fun r => ∑ t, ⨂ₜ[k] i, D.coeff r j t i • v i}

/-- RankTestsAndBlockApproximation §8.1: the score `rank_D(S) / (#ι) ^ (q + 1)`, which is `0`
for `ι` empty. -/
def score {ι : Type} [Fintype ι] (D : DetectorTest C q) (S : Pos q → Slot k C ι) : ℝ :=
  (finrank k (D.output S) : ℝ) / (Fintype.card ι : ℝ) ^ (q + 1)

end DetectorTest

end Detectors

/-- README 10.1: a stage over the commutative `k`-algebra `C` with parameter `q`: `q ≥ 2` is a
power of a prime `p` that is the characteristic of `k`; an ideal `𝔞` of `C` with `𝔞 ^ q = 0`; a
`k`-algebra endomorphism `F` of `C` killing `𝔞`; a finite set of twists `t` with elements `μ t`
of `C`; and a finite set of symbols `z` with weights `0 < wt z < q` and elements `ζ z ∈ 𝔞 ^ wt z`.
-/
structure Stage (k C : Type) [Field k] [CommRing C] [Algebra k C] (q : ℕ) where
  /-- `q` is at least `2`. -/
  two_le : 2 ≤ q
  /-- `q` is a power of a prime that is the characteristic of `k`. -/
  eq_pow : ∃ p e : ℕ, p.Prime ∧ CharP k p ∧ q = p ^ e
  /-- The ideal `𝔞`. -/
  ideal : Ideal C
  /-- `𝔞 ^ q = 0`. -/
  ideal_pow : ideal ^ q = ⊥
  /-- The endomorphism `F`. -/
  frob : C →ₐ[k] C
  /-- `F` kills `𝔞`. -/
  frob_eq_zero : ∀ x ∈ ideal, frob x = 0
  /-- The twists. -/
  Twist : Type
  [instTwist : Fintype Twist]
  /-- The element `μ t` of a twist `t`. -/
  μ : Twist → C
  /-- The symbols. -/
  Symbol : Type
  [instSymbol : Fintype Symbol]
  /-- The weight of a symbol. -/
  wt : Symbol → ℕ
  /-- Weights are positive. -/
  wt_pos : ∀ z, 0 < wt z
  /-- Weights are below `q`. -/
  wt_lt : ∀ z, wt z < q
  /-- The element `ζ z` of a symbol `z`. -/
  ζ : Symbol → C
  /-- `ζ z` lies in `𝔞 ^ wt z`. -/
  ζ_mem : ∀ z, ζ z ∈ ideal ^ wt z

namespace Stage

variable {k C : Type} [Field k] [CommRing C] [Algebra k C] {q : ℕ} (s : Stage k C q)

instance : Fintype s.Twist := s.instTwist

instance : Fintype s.Symbol := s.instSymbol

/-- README 10.1: the subspace `𝔞^(n) = (𝔞 ^ n)^ι` of `ι → C`. -/
def fil (ι : Type) (n : ℕ) : Submodule k (ι → C) :=
  Submodule.pi Set.univ fun _ : ι => (s.ideal ^ n).restrictScalars k

/-- README 10.1: a slot is twist-stable if every `μ t` carries `H` into `H⁺` and `V` into `V`.
-/
def IsTwistStable {ι : Type} (S : Slot k C ι) : Prop :=
  ∀ t : s.Twist, (∀ x ∈ S.H, s.μ t • x ∈ S.Hplus) ∧ ∀ x ∈ S.V, s.μ t • x ∈ S.V

end Stage

/-- README 10.2: the pair `pair(x, y)(a, a′) = x a * y a′` of two vectors of `ι → C`. -/
def pair {C ι : Type} [CommRing C] (x y : ι → C) : ι × ι → C :=
  fun a => x a.1 * y a.2

/-- README 10.2: the pair span `Π(S, S′)`, the span of the pairs `pair x y` with `x ∈ S.H⁺` and
`y ∈ S′.H⁺`, plus the span of those with `x ∈ S.V` and `y ∈ S′.V`. -/
def pairSpan {k C ι : Type} [Field k] [CommRing C] [Algebra k C] (S S' : Slot k C ι) :
    Submodule k (ι × ι → C) :=
  Submodule.span k {y | ∃ x₁ ∈ S.Hplus, ∃ x₂ ∈ S'.Hplus, pair x₁ x₂ = y} ⊔
    Submodule.span k {y | ∃ x₁ ∈ S.V, ∃ x₂ ∈ S'.V, pair x₁ x₂ = y}

namespace Stage

variable {k C : Type} [Field k] [CommRing C] [Algebra k C] {q : ℕ} (s : Stage k C q)

/-- README 10.2: the endomorphism at position `i`, `F` at `0` and the identity elsewhere. -/
def frobAt (i : Pos q) : C →ₐ[k] C :=
  if i = 0 then s.frob else AlgHom.id k C

/-- README 10.2: the graph of a family `x : Pos q → ι → C`, the vector of `(Pos q → ι) → C`
whose coordinate at `a` is the product over `i` of `F_i (x i (a i))`. -/
def graph {ι : Type} (x : Pos q → ι → C) : (Pos q → ι) → C :=
  fun a => ∏ i, s.frobAt i (x i (a i))

/-- README 10.2: the graph span `Γ(S)` of a family of slots, the span of the graphs of families
with every member in the `H⁺` of its slot, plus the span of those with every member in the `V`.
-/
def graphSpan {ι : Type} (S : Pos q → Slot k C ι) : Submodule k ((Pos q → ι) → C) :=
  Submodule.span k {y | ∃ x : Pos q → ι → C, (∀ i, x i ∈ (S i).Hplus) ∧ s.graph x = y} ⊔
    Submodule.span k {y | ∃ x : Pos q → ι → C, (∀ i, x i ∈ (S i).V) ∧ s.graph x = y}

end Stage

/-- README 10.3: the sign of a position, `1` at `0` and `-1` elsewhere. -/
def sign (k : Type) [Field k] {q : ℕ} (i : Pos q) : k :=
  if i = 0 then 1 else -1

/-- README 10.3: the positions other than `i`. -/
abbrev Off {q : ℕ} (i : Pos q) := {j : Pos q // j ≠ i}

/-- README 10.3: the restriction `b∖i` of a word `b : Pos q → σ` to the positions other than
`i`. -/
def dropAt {σ : Type} {q : ℕ} (i : Pos q) (b : Pos q → σ) : Off i → σ :=
  fun j => b j.1

namespace Stage

variable {k C : Type} [Field k] [CommRing C] [Algebra k C] {q : ℕ} (s : Stage k C q)

/-- README 10.3: `Recovery(S, v)`. Every family `x`, assigning a vector `x i β` of `ι → C` to a
position `i` and a word `β` on the other positions, that passes the pair test and the graph test
is a combination of shifted sections modulo `H + V`: some `c : Symbol → (Pos q → σ) → k` has
`x i (b∖i) − Σ_z Σ_a c z (b[i ↦ a]) • ζ z • v a ∈ S.H + S.V` for every position `i` and word `b`.
The pair test asks, for `i ≠ 0`, every word `b` and twists `t`, `u`, that
`μ t μ u (Σ_a pair (x 0 (b[i ↦ a]∖0)) (v a) − Σ_a pair (v a) (x i (b[0 ↦ a]∖i)))` lie in
`Π(S, S)`. The graph test asks, for every `t : Pos q → Twist`, that
`(Π_i F_i (μ (t i))) • Σ_i sign i • Σ_β graph(y^{i,β})` lie in `Γ(S, …, S)`, where `y^{i,β}` has
`x i β` at `i` and `v (β j)` at each `j ≠ i`. -/
def Recovery {ι σ : Type} [Fintype σ] (S : Slot k C ι) (v : σ → ι → C) : Prop :=
  ∀ x : (i : Pos q) → (Off i → σ) → ι → C,
    (∀ i : Pos q, i ≠ 0 → ∀ (b : Pos q → σ) (t u : s.Twist),
      (s.μ t * s.μ u) •
          ((∑ a, pair (x 0 (dropAt 0 (Function.update b i a))) (v a)) -
            ∑ a, pair (v a) (x i (dropAt i (Function.update b 0 a)))) ∈ pairSpan S S) →
    (∀ t : Pos q → s.Twist,
      (∏ i, s.frobAt i (s.μ (t i))) •
          (∑ i, sign k i • ∑ β : Off i → σ,
            s.graph (fun j => if h : j = i then x i β else v (β ⟨j, h⟩))) ∈
        s.graphSpan (fun _ => S)) →
    ∃ c : s.Symbol → (Pos q → σ) → k, ∀ (i : Pos q) (b : Pos q → σ),
      x i (dropAt i b) - ∑ z, ∑ a, c z (Function.update b i a) • (s.ζ z • v a) ∈ S.H ⊔ S.V

/-- README 10.4: a vacuum structure on a slot `S` on `ι`: `S` is twist-stable, and vectors
`v a ∈ S.H ∩ S.V`, for `a` in a finite set `σ`, are independent modulo `𝔞^(1)`, span
`(S.H + 𝔞^(n)) ∩ (S.V + 𝔞^(n))` modulo `𝔞^(n)` for `1 ≤ n ≤ q`, satisfy the evaluation clause
(a combination `Σ c z a • ζ z • v a` in `S.H + S.V + 𝔞^(n)` has `c z a = 0` whenever
`wt z < n`), and satisfy `Recovery(S, v)`. -/
structure VacuumStructure {ι : Type} (S : Slot k C ι) where
  /-- `S` is twist-stable. -/
  twistStable : s.IsTwistStable S
  /-- The index set of the sections. -/
  σ : Type
  [instσ : Fintype σ]
  /-- The sections. -/
  v : σ → ι → C
  /-- The sections lie in `S.H ∩ S.V`. -/
  mem : ∀ a, v a ∈ S.H ⊓ S.V
  /-- Independence modulo `𝔞^(1)`. -/
  indep : ∀ c : σ → k, ∑ a, c a • v a ∈ s.fil ι 1 → ∀ a, c a = 0
  /-- The span clause. -/
  span_le : ∀ n, 1 ≤ n → n ≤ q →
    (S.H ⊔ s.fil ι n) ⊓ (S.V ⊔ s.fil ι n) ≤ Submodule.span k (Set.range v) ⊔ s.fil ι n
  /-- The evaluation clause. -/
  eval : ∀ n, 1 ≤ n → n ≤ q → ∀ c : s.Symbol → σ → k,
    ∑ z, ∑ a, c z a • (s.ζ z • v a) ∈ S.H ⊔ S.V ⊔ s.fil ι n →
      ∀ z, s.wt z < n → ∀ a, c z a = 0
  /-- `Recovery(S, v)`. -/
  recovery : s.Recovery S v

/-- README 10.4: the density `#σ / #ι` of a vacuum structure. -/
def VacuumStructure.density {ι : Type} [Fintype ι] {S : Slot k C ι}
    (V : s.VacuumStructure S) : ℝ :=
  (@Fintype.card V.σ V.instσ : ℝ) / Fintype.card ι

/-- README 10.4: a family of slots indexed by the positions is charged if every member is
twist-stable and some member `S i₀` has `(H + 𝔞^(n)) ∩ (V + 𝔞^(n)) ⊆ 𝔞^(n)` for `1 ≤ n ≤ q`. -/
def Charged {ι : Type} (S : Pos q → Slot k C ι) : Prop :=
  (∀ i, s.IsTwistStable (S i)) ∧
    ∃ i₀ : Pos q, ∀ n, 1 ≤ n → n ≤ q →
      ((S i₀).H ⊔ s.fil ι n) ⊓ ((S i₀).V ⊔ s.fil ι n) ≤ s.fil ι n

/-- README 10.5: `dim_n(P)`, the dimension of the image of `P` in `(ι → C) / 𝔞^(n)` divided by
`#ι`. -/
def branchDim {ι : Type} [Fintype ι] (P : Submodule k (ι → C)) (n : ℕ) : ℝ :=
  (finrank k (P.map (s.fil ι n).mkQ) : ℝ) / Fintype.card ι

end Stage

/-- README 10.5: the pair defect `pd(S, S′) = codim Π(S, S′) / (#ι) ^ 2`. -/
def pairDefect {k C ι : Type} [Field k] [CommRing C] [Algebra k C] [Fintype ι]
    (S S' : Slot k C ι) : ℝ :=
  (finrank k ((ι × ι → C) ⧸ pairSpan S S') : ℝ) / (Fintype.card ι : ℝ) ^ 2

namespace Stage

variable {k C : Type} [Field k] [CommRing C] [Algebra k C] {q : ℕ} (s : Stage k C q)

/-- README 10.5: the graph defect `gd(S) = codim Γ(S) / (#ι) ^ (q + 1)`. -/
def graphDefect {ι : Type} [Fintype ι] (S : Pos q → Slot k C ι) : ℝ :=
  (finrank k (((Pos q → ι) → C) ⧸ s.graphSpan S) : ℝ) / (Fintype.card ι : ℝ) ^ (q + 1)

/-- README 10.5: a slot `S₀` on `ι₀` dominates a family `S` on `ι` if, for every position `i` and
`1 ≤ n ≤ q`, `dim_n` of the sides `H` and `V` of `S i` is at most that of `S₀`; the pair defect
of `(S₀, S₀)` is at most that of `(S 0, S i)` for `i ≠ 0`; and the graph defect of the constant
family `S₀` is at most that of `S`. -/
def Dominates {ι₀ ι : Type} [Fintype ι₀] [Fintype ι] (S₀ : Slot k C ι₀)
    (S : Pos q → Slot k C ι) : Prop :=
  (∀ (i : Pos q) (n : ℕ), 1 ≤ n → n ≤ q →
      s.branchDim (S i).H n ≤ s.branchDim S₀.H n ∧ s.branchDim (S i).V n ≤ s.branchDim S₀.V n) ∧
    (∀ i : Pos q, i ≠ 0 → pairDefect S₀ S₀ ≤ pairDefect (S 0) (S i)) ∧
    s.graphDefect (fun _ => S₀) ≤ s.graphDefect S

end Stage

/-! ## Layer 12: Charged and vacuum bounds and the detection law -/

/-- README 12.4, **the detection law**: for every field `k`, every finite-dimensional
commutative `k`-algebra `C` and every stage over `C`, there is one detector test `T`, depending
on the stage only, such that for all nonempty finite `ι₀` and `ι`, every slot `S₀` on `ι₀` with a
vacuum structure `V` of density `ρ > 0`, and every charged family `S` on `ι` dominated by `S₀`,
`score_T(S) + ρ ^ (q + 1) ≤ score_T(S₀, …, S₀)`. -/
theorem detection_law {k C : Type} [Field k] [CommRing C] [Algebra k C] [FiniteDimensional k C]
    {q : ℕ} (s : Stage k C q) :
    ∃ T : DetectorTest C q, ∀ (ι₀ ι : Type) [Fintype ι₀] [Fintype ι] [Nonempty ι₀] [Nonempty ι]
      (S₀ : Slot k C ι₀) (V : s.VacuumStructure S₀) (S : Pos q → Slot k C ι),
      0 < V.density → s.Charged S → s.Dominates S₀ S →
        T.score S + V.density ^ (q + 1) ≤ T.score (fun _ => S₀) := by
  sorry

end TauCetiRoadmap.RankGapsOnThickCrossesPartII
