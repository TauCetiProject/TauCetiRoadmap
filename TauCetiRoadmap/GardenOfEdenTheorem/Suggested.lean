import Mathlib
import TauCeti.GroupTheory.Amenable.Foelner

/-!
# The Garden of Eden theorem: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti: the Curtis–Hedlund–Lyndon theorem over an
arbitrary group, the pattern entropy of sets of configurations along a right Følner sequence and
its three properties, the theorems of Moore and Myhill over countable amenable groups with two
strengthenings (injectivity on one asymptotic class, and the balance property), and the failure
of both implications over groups containing a free subgroup of rank two.

Configurations are functions `G → A`; the shift is Mathlib's `mulShift`,
`(mulShift g x) h = x (g * h)`; a cellular automaton with memory set `S` and local rule `μ` maps
`x` to `g ↦ μ (s ↦ x (g * s))`. Amenability is Tau Ceti's `HasFoelnerSets` (left Følner sets);
the entropy statements take a right Følner sequence as a hypothesis. Every headline theorem of the
README is stated here.
-/

namespace TauCetiRoadmap.GardenOfEdenTheorem

open Filter Topology Pointwise SymbolicDynamics.FullShift

/-! ## Layer 1: Cellular automata over a group -/

section Layer1

variable {G : Type*} [Group G]

/-- 1.1: `τ` is a cellular automaton: there are a finite memory set `S` and a local rule
`μ : (S → A) → B` with `τ x g = μ (s ↦ x (g * s))` for every configuration `x` and every `g`. -/
def IsCellularAutomaton {A B : Type*} (τ : (G → A) → (G → B)) : Prop :=
  ∃ (S : Finset G) (μ : (S → A) → B), ∀ (x : G → A) (g : G), τ x g = μ fun s => x (g * s)

/-- 1.1: `τ` is pre-injective: two configurations that differ at finitely many places and have
the same image are equal. -/
def IsPreInjective {A B : Type*} (τ : (G → A) → (G → B)) : Prop :=
  ∀ x y : G → A, {g | x g ≠ y g}.Finite → τ x = τ y → x = y

/-- 1.1 (Curtis–Hedlund–Lyndon over an arbitrary group): for a finite discrete alphabet `A` and a
discrete alphabet `B`, a map `(G → A) → (G → B)` is a cellular automaton exactly when it is
continuous for the product topologies and commutes with every shift. -/
theorem isCellularAutomaton_iff {A B : Type*} [Finite A] [TopologicalSpace A]
    [DiscreteTopology A] [TopologicalSpace B] [DiscreteTopology B] (τ : (G → A) → (G → B)) :
    IsCellularAutomaton τ ↔
      Continuous τ ∧ ∀ (g : G) (x : G → A), τ (mulShift g x) = mulShift g (τ x) := by
  sorry

end Layer1

/-! ## Layer 2: Pattern entropy along a right Følner sequence -/

section Layer2

variable {G : Type*} [Group G]

/-- 2.1: a right Følner sequence: nonempty finite sets `F n` with
`|{h ∈ F n : h * g ∉ F n}| / |F n| → 0` for every `g`. -/
def IsRightFoelnerSeq (F : ℕ → Finset G) : Prop :=
  (∀ n, (F n).Nonempty) ∧ ∀ g : G,
    Tendsto (fun n => (({h | h ∈ F n ∧ h * g ∉ F n} : Set G).ncard : ℝ) / (F n).card)
      atTop (𝓝 0)

/-- 2.1: the pattern entropy of a set `X` of configurations along `F`: the `limsup` of
`log |X_(F n)| / |F n|`, where `X_(F n)` is the set of restrictions to `F n` of the elements
of `X`. -/
noncomputable def patternEntropy {A : Type*} (F : ℕ → Finset G) (X : Set (G → A)) : ℝ :=
  limsup (fun n => Real.log (((fun (x : G → A) (i : F n) => x i) '' X).ncard) / (F n).card)
    atTop

/-- 2.2: an `E`-tiling: the translates `t E`, `t ∈ T`, are pairwise disjoint, and for some finite
`E'` the translates `t E'`, `t ∈ T`, cover `G`. -/
def IsTiling (E : Finset G) (T : Set G) : Prop :=
  T.PairwiseDisjoint (fun t => t • (E : Set G)) ∧
    ∃ E' : Finset G, ∀ g : G, ∃ t ∈ T, g ∈ t • (E' : Set G)

/-- 2.1: a cellular automaton does not increase pattern entropy along a right Følner
sequence. -/
theorem patternEntropy_image_le {A B : Type*} [Finite A] {τ : (G → A) → (G → B)}
    (hτ : IsCellularAutomaton τ) {F : ℕ → Finset G} (hF : IsRightFoelnerSeq F)
    (X : Set (G → A)) :
    patternEntropy F (τ '' X) ≤ patternEntropy F X := by
  sorry

/-- 2.2: a nonempty set of configurations that misses a pattern on every tile of a tiling has
pattern entropy strictly below `log |A|`. -/
theorem patternEntropy_lt_log_card {A : Type*} [Finite A] {F : ℕ → Finset G}
    (hF : IsRightFoelnerSeq F) {X : Set (G → A)} (hX : X.Nonempty) {E : Finset G} {T : Set G}
    (hT : IsTiling E T) (hmiss : ∀ t ∈ T, ∃ p : E → A, ∀ x ∈ X, ∃ e : E, x (t * e) ≠ p e) :
    patternEntropy F X < Real.log (Nat.card A) := by
  sorry

/-- 2.3: a cellular automaton `A^G → A^G` is surjective exactly when its image has pattern
entropy `log |A|` along a right Følner sequence. -/
theorem surjective_iff_patternEntropy_range {A : Type*} [Finite A] {τ : (G → A) → (G → A)}
    (hτ : IsCellularAutomaton τ) {F : ℕ → Finset G} (hF : IsRightFoelnerSeq F) :
    Function.Surjective τ ↔ patternEntropy F (Set.range τ) = Real.log (Nat.card A) := by
  sorry

end Layer2

/-! ## Layer 3: The Garden of Eden theorem over amenable groups -/

section Layer3

variable {G : Type*} [Group G]

/-- 3.1 (Moore): over a countable group with Følner sets, a surjective cellular automaton
`A^G → A^G` with finite alphabet is pre-injective. -/
theorem isPreInjective_of_surjective [Countable G] (hG : TauCeti.HasFoelnerSets G)
    {A : Type*} [Finite A] {τ : (G → A) → (G → A)} (hτ : IsCellularAutomaton τ)
    (hs : Function.Surjective τ) : IsPreInjective τ := by
  sorry

/-- 3.2 (Myhill): over a countable group with Følner sets, a pre-injective cellular automaton
`A^G → A^G` with finite alphabet is surjective. -/
theorem surjective_of_isPreInjective [Countable G] (hG : TauCeti.HasFoelnerSets G)
    {A : Type*} [Finite A] {τ : (G → A) → (G → A)} (hτ : IsCellularAutomaton τ)
    (hp : IsPreInjective τ) : Function.Surjective τ := by
  sorry

/-- 3.3: over a countable group with Følner sets, a cellular automaton `A^G → A^G` with finite
alphabet is pre-injective exactly when it is injective on the configurations that differ from a
given configuration `c` at finitely many places, for any one `c`. -/
theorem isPreInjective_iff_injOn [Countable G] (hG : TauCeti.HasFoelnerSets G) {A : Type*}
    [Finite A] {τ : (G → A) → (G → A)} (hτ : IsCellularAutomaton τ) (c : G → A) :
    IsPreInjective τ ↔ Set.InjOn τ {x | {g | x g ≠ c g}.Finite} := by
  sorry

/-- 3.4: the pattern map on a finite set `Ω` of the cellular automaton with memory set `S` and
local rule `μ`: a pattern `q` on `Ω * S` goes to `ω ↦ μ (s ↦ q (ω * s))` on `Ω`. -/
def patternMap [DecidableEq G] {A : Type*} (S : Finset G) (μ : (S → A) → A) (Ω : Finset G)
    (q : (Ω * S : Finset G) → A) : Ω → A :=
  fun ω => μ fun s => q ⟨ω * s, Finset.mul_mem_mul ω.2 s.2⟩

/-- 3.4 (balance property): over a countable group with Følner sets, the cellular automaton with
memory set `S` and local rule `μ` is surjective exactly when, for every finite `Ω` and every
pattern `p` on `Ω`, the number of patterns on `Ω * S` that it maps to `p`, times `|A| ^ |Ω|`,
is `|A| ^ |Ω * S|`. -/
theorem surjective_iff_balanced [Countable G] [DecidableEq G] (hG : TauCeti.HasFoelnerSets G)
    {A : Type*} [Finite A] (S : Finset G) (μ : (S → A) → A) (τ : (G → A) → (G → A))
    (hτ : ∀ (x : G → A) (g : G), τ x g = μ fun s => x (g * s)) :
    Function.Surjective τ ↔ ∀ (Ω : Finset G) (p : Ω → A),
      Nat.card {q : (Ω * S : Finset G) → A // patternMap S μ Ω q = p} * Nat.card A ^ Ω.card =
        Nat.card A ^ (Ω * S).card := by
  sorry

end Layer3

/-! ## Layer 4: Groups containing a free subgroup -/

section Layer4

variable {G : Type*} [Group G]

/-- 4.1: the majority cellular automaton on `{0, 1}^G` for `a b : G`: the new value at `g` is
`1` exactly when at least three of `x g`, `x (g * a)`, `x (g * a⁻¹)`, `x (g * b)`, `x (g * b⁻¹)`
are `1`. -/
def majorityCA (a b : G) (x : G → Fin 2) : G → Fin 2 := fun g =>
  if (x g).val + (x (g * a)).val + (x (g * a⁻¹)).val + (x (g * b)).val + (x (g * b⁻¹)).val ≤ 2
  then 0 else 1

/-- 4.1: if `a` and `b` generate a free subgroup of rank two, the majority cellular automaton is
surjective and not pre-injective. -/
theorem majorityCA_surjective_not_isPreInjective (a b : G)
    (hab : Function.Injective (FreeGroup.lift ![a, b])) :
    IsCellularAutomaton (majorityCA a b) ∧ Function.Surjective (majorityCA a b) ∧
      ¬ IsPreInjective (majorityCA a b) := by
  sorry

/-- 4.2: the cellular automaton on `(ZMod 2 × ZMod 2)^G` for `a b : G` with
`τ x g = ((x (g * a)).1 + (x (g * a⁻¹)).1 + (x (g * b)).2 + (x (g * b⁻¹)).2, 0)`. -/
def kleinCA (a b : G) (x : G → ZMod 2 × ZMod 2) : G → ZMod 2 × ZMod 2 := fun g =>
  ((x (g * a)).1 + (x (g * a⁻¹)).1 + (x (g * b)).2 + (x (g * b⁻¹)).2, 0)

/-- 4.2: if `a` and `b` generate a free subgroup of rank two, `kleinCA a b` is pre-injective and
not surjective. -/
theorem kleinCA_isPreInjective_not_surjective (a b : G)
    (hab : Function.Injective (FreeGroup.lift ![a, b])) :
    IsCellularAutomaton (kleinCA a b) ∧ IsPreInjective (kleinCA a b) ∧
      ¬ Function.Surjective (kleinCA a b) := by
  sorry

end Layer4

end TauCetiRoadmap.GardenOfEdenTheorem
