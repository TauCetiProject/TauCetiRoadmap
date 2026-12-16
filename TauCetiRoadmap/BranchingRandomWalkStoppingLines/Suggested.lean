import Mathlib
import TauCeti.MeasureTheory.MeasurableSpace.Option
import TauCetiRoadmap.BranchingRandomWalks.Suggested

/-!
# Stopping lines in branching random walks

**This file is not the roadmap.** The README is definitive. These are suggested forms of
the principal interfaces. Theorems with `sorry` are targets.

We import the BranchingRandomWalks prototype to use its field, full generation filtration,
tilted law, marked paths and martingale limit on the same probability space.
-/

noncomputable section

open MeasureTheory ProbabilityTheory Filter Set Topology
open scoped ENNReal Classical
open TauCetiRoadmap.BranchingRandomWalks

namespace TauCetiRoadmap.BranchingRandomWalkStoppingLines

/-- A Borel test at each length, applied to all positions from the root to the endpoint. -/
structure Rule where
  test : (n : ℕ) → Set (Fin (n + 1) → ℝ)
  measurable : ∀ n : ℕ, MeasurableSet (test n)

/-- First acceptance along a single ray. -/
def FirstAt (B : Rule) (s : ℕ → ℝ) (n : ℕ) : Prop :=
  (fun j : Fin (n + 1) ↦ s j) ∈ B.test n ∧
    ∀ k : ℕ, k < n → (fun j : Fin (k + 1) ↦ s j) ∉ B.test k

/-- The antichain of present particles accepted before any of their descendants are tested. -/
def line (B : Rule) (ω : Environment) : Set Address :=
  {u | Present ω u ∧ FirstAt B (fun j ↦ position ω (u.take j)) u.length}

/-- A line particle and all its descendants have their own families hidden.
Unused addresses outside those subtrees are still observed. -/
def observe (B : Rule) (ω : Environment) (v : Address) : Option Family :=
  if ∃ u ∈ line B ω, u <+: v then none else some (ω v)

/-- Information at the line. -/
abbrev past (B : Rule) : MeasurableSpace Environment :=
  MeasurableSpace.comap (observe B) inferInstance

/-- §1.1. The line and the path at each of its members are known from the observations. -/
theorem line_properties (B : Rule) :
    (∀ ω : Environment, ∀ u ∈ line B ω, ∀ v ∈ line B ω, u <+: v → u = v) ∧
    Measurable (observe B) ∧
    (∀ u : Address, MeasurableSet[below u.length] {ω | u ∈ line B ω}) ∧
    (∀ u : Address, MeasurableSet[past B] {ω | u ∈ line B ω}) ∧
    (∀ u : Address, Measurable[past B]
      ({ω | u ∈ line B ω}.indicator (fun ω ↦ path u.length ω u))) := by
  sorry

/-- First contact with the closed upper half-line. -/
def upper (b : ℝ) : Rule where
  test n := {x | b ≤ x (Fin.last n)}
  measurable _ := measurableSet_le measurable_const (measurable_pi_apply _)

/-- First strict descent below a barrier. -/
def lower (b : ℝ) : Rule where
  test n := {x | x (Fin.last n) < b}
  measurable _ := measurableSet_lt (measurable_pi_apply _) measurable_const

/-- Shrinking acceptance sets give successive stopping lines. -/
def Nested (B : ℕ → Rule) : Prop :=
  ∀ i j : ℕ, i ≤ j → ∀ n : ℕ, (B j).test n ⊆ (B i).test n

/-- Every single finite path from zero eventually fails the test at its endpoint. -/
def Escapes (B : ℕ → Rule) : Prop :=
  ∀ (n : ℕ) (x : Fin (n + 1) → ℝ), x 0 = 0 →
    ∀ᶠ k : ℕ in atTop, x ∉ (B k).test n

/-- §1.2. An earlier mask can be read from any later one. -/
theorem past_mono {B : ℕ → Rule} (hn : Nested B) :
    Monotone (fun k : ℕ ↦ past (B k)) := by
  sorry

/-- §1.2. Escape recovers every fixed coordinate, even without nesting. -/
theorem past_exhaustion {B : ℕ → Rule} (he : Escapes B) :
    (⨆ k : ℕ, past (B k)) = (inferInstance : MeasurableSpace Environment) := by
  sorry

/-- Restrict to the event that the specified finite set lies on the line. -/
def onLine (B : Rule) (s : Finset Address) : Set Environment :=
  {ω | ∀ u ∈ s, u ∈ line B ω}

variable (L : Measure Family) [IsProbabilityMeasure L]

/-- §1.3. Conditional law of finitely many fields on a possibly infinite line. -/
theorem branching_line (B : Rule) (s : Finset Address) (A : Set Environment)
    (hA : MeasurableSet[past B] A) :
    ((fieldLaw L).restrict (A ∩ onLine B s)).map
      (fun ω (u : s) ↦ subtree ω u.val) =
      fieldLaw L (A ∩ onLine B s) • Measure.infinitePi (fun _ : s ↦ fieldLaw L) := by
  sorry

/-- Product of factors in [0,1] over a countable set of addresses. -/
def lineProduct (B : Rule) (g : Address → Environment → ℝ≥0∞) (ω : Environment) : ℝ≥0∞ :=
  ⨅ s : Finset Address, ∏ u ∈ s, if u ∈ line B ω then g u ω else 1

/-- §1.3. Branching for functions depending on both the observed field and a fresh subtree. -/
theorem lintegral_lineProduct (B : Rule) (A : Set Environment) (hA : MeasurableSet[past B] A)
    (g : Address → Environment → Environment → ℝ≥0∞)
    (hg : ∀ u : Address, Measurable[(past B).prod inferInstance] (Function.uncurry (g u)))
    (hle : ∀ (u : Address) (ω η : Environment), g u ω η ≤ 1) :
    (∫⁻ ω in A, lineProduct B (fun u η ↦ g u η (subtree η u)) ω ∂fieldLaw L) =
      ∫⁻ ω in A, lineProduct B (fun u η ↦ ∫⁻ ζ, g u η ζ ∂fieldLaw L) ω ∂fieldLaw L := by
  sorry

/-- A weight of an ancestral path, including its initial zero. -/
abbrev PathWeight := (n : ℕ) → (Fin (n + 1) → ℝ) → ℝ≥0∞

/-- Append a displacement to a path of positions. -/
def extend {n : ℕ} (x : Fin (n + 1) → ℝ) (d : ℝ) : Fin (n + 2) → ℝ :=
  Fin.snoc x (x (Fin.last n) + d)

/-- Normalized harmonicity for the offspring intensity. The weight may vanish. -/
def IsWeight (H : PathWeight) : Prop :=
  H 0 0 = 1 ∧ (∀ n : ℕ, Measurable (H n)) ∧
    ∀ (n : ℕ) (x : Fin (n + 1) → ℝ), x 0 = 0 → H n x < ∞ ∧
      (∫⁻ d, H (n + 1) (extend x d) ∂intensity L) = H n x

/-- The spine is specified jointly with all presampled families through each generation. -/
def IsSpine (H : PathWeight) (Q : Measure (Environment × (ℕ → ℕ))) : Prop :=
  IsProbabilityMeasure Q ∧
    ∀ (n : ℕ) (A : Set Environment), MeasurableSet[below n] A → ∀ u : Address,
      Q {z | z.1 ∈ A ∧ spineAddress z.2 n = u} =
        ∫⁻ ω in A, if u ∈ generation n ω then H n (path n ω u) else 0 ∂fieldLaw L

/-- §2.1. Consistency and uniqueness including the selected slots. -/
theorem existsUnique_spine {H : PathWeight} (hH : IsWeight L H) :
    ∃! Q, IsSpine L H Q := by
  sorry

/-- The mass assigned to one member of a line. -/
def atom (B : Rule) (H : PathWeight) (ω : Environment) (u : Address) : ℝ≥0∞ :=
  if u ∈ line B ω then H u.length (path u.length ω u) else 0

/-- Full line mass, including all multiplicities. -/
def mass (B : Rule) (H : PathWeight) (ω : Environment) : ℝ≥0∞ :=
  ∑' u : Address, atom B H ω u

/-- Event in the marked space. Missing the line is allowed. -/
def hits (B : Rule) : Set (Environment × (ℕ → ℕ)) :=
  {z | ∃ n : ℕ, spineAddress z.2 n ∈ line B z.1}

/-- Positions along the selected ray. -/
def ray (z : Environment × (ℕ → ℕ)) (n : ℕ) : ℝ :=
  position z.1 (spineAddress z.2 n)

variable {L} {H : PathWeight} {Q : Measure (Environment × (ℕ → ℕ))}

/-- All field coordinates outside the subtree rooted at a specified address. -/
abbrev exterior (u : Address) : MeasurableSpace Environment :=
  ⨆ v : Address, ⨆ (_ : ¬ u <+: v),
    MeasurableSpace.comap (fun ω : Environment ↦ ω v) inferInstance

/-- §2.2. Once the spine prefix is fixed, every coordinate outside that subtree
can be tested, even at depths beyond the selected vertex. -/
theorem exterior_density (hH : IsWeight L H) (hQ : IsSpine L H Q)
    (u : Address) (A : Set Environment) (hA : MeasurableSet[exterior u] A) :
    Q {z | z.1 ∈ A ∧ spineAddress z.2 u.length = u} =
      ∫⁻ ω in A, if Present ω u then H u.length (path u.length ω u) else 0 ∂fieldLaw L := by
  sorry

/-- §2.2. The entire stopped observation, including branches outside the marked ray. -/
theorem stopped_density (hH : IsWeight L H) (hQ : IsSpine L H Q) (B : Rule)
    (A : Set Environment) (hA : MeasurableSet[past B] A) :
    (∀ u : Address,
      Q {z | z.1 ∈ A ∧ u ∈ line B z.1 ∧ spineAddress z.2 u.length = u} =
        ∫⁻ ω in A, atom B H ω u ∂fieldLaw L) ∧
    Q (hits B ∩ Prod.fst ⁻¹' A) = ∫⁻ ω in A, mass B H ω ∂fieldLaw L := by
  sorry

/-- §2.3. A path functional stopped at the first successful test. A missed ray contributes zero. -/
theorem stopped_manyToOne (hH : IsWeight L H) (hQ : IsSpine L H Q) (B : Rule)
    (A : Set Environment) (hA : MeasurableSet[past B] A)
    (F : PathWeight) (hF : ∀ n : ℕ, Measurable (F n)) :
    (∫⁻ ω in A, ∑' u : Address, atom B H ω u * F u.length (path u.length ω u) ∂fieldLaw L) =
      ∫⁻ z in Prod.fst ⁻¹' A, ∑' n : ℕ, if FirstAt B (ray z) n then
        F n (fun j : Fin (n + 1) ↦ ray z j) else 0 ∂Q := by
  sorry

/-- Total harmonic weight at depth n. -/
def levelMass (H : PathWeight) (n : ℕ) (ω : Environment) : ℝ≥0∞ :=
  ∫⁻ x, H n x ∂pathMeasure n ω

/-- A measurable version of the generation limit. -/
def limitMass (H : PathWeight) (ω : Environment) : ℝ≥0∞ :=
  liminf (fun n : ℕ ↦ levelMass H n ω) atTop

/-- Real line mass, used only after establishing almost sure finiteness. -/
def process (B : ℕ → Rule) (H : PathWeight) (k : ℕ) (ω : Environment) : ℝ :=
  (mass (B k) H ω).toReal

/-- §3.1. The stopped masses form a supermartingale, with equality under full crossing. -/
theorem line_supermartingale (hH : IsWeight L H) (hQ : IsSpine L H Q)
    {B : ℕ → Rule} (hn : Nested B) :
    (∀ᵐ ω ∂fieldLaw L, ∀ k : ℕ, mass (B k) H ω < ∞) ∧
    ∃ ℱ : Filtration ℕ (inferInstance : MeasurableSpace Environment),
      (∀ k : ℕ, ℱ k = past (B k)) ∧ Supermartingale (process B H) ℱ (fieldLaw L) ∧
      ((∀ k : ℕ, Q (hits (B k)) = 1) → Martingale (process B H) ℱ (fieldLaw L)) := by
  sorry

/-- §3.1. Generation masses are the densities of the field marginal on the full past. -/
theorem level_limit (hH : IsWeight L H) (hQ : IsSpine L H Q) :
    Martingale (fun n ω ↦ (levelMass H n ω).toReal) below (fieldLaw L) ∧
    ∀ᵐ ω ∂fieldLaw L, (∀ n : ℕ, levelMass H n ω < ∞) ∧
      Tendsto (fun n ↦ levelMass H n ω) atTop (𝓝 (limitMass H ω)) ∧
      limitMass H ω < ∞ ∧ limitMass H ω = (Q.map Prod.fst).rnDeriv (fieldLaw L) ω := by
  sorry

/-- §3.2. The limit detects only the marked paths which meet every line.
The Radon–Nikodym derivative reads the absolutely continuous part. -/
theorem line_limit (hH : IsWeight L H) (hQ : IsSpine L H Q)
    {B : ℕ → Rule} (hn : Nested B) (he : Escapes B) :
    ∀ᵐ ω ∂fieldLaw L, Tendsto (fun k : ℕ ↦ mass (B k) H ω) atTop
      (𝓝 (((Q.restrict (⋂ k : ℕ, hits (B k))).map Prod.fst).rnDeriv (fieldLaw L) ω)) := by
  sorry

/-- §3.2. Full crossing identifies the generation and line limits without uniform
integrability. Convergence in mean occurs exactly when the limit preserves mass. -/
theorem line_limit_eq (hH : IsWeight L H) (hQ : IsSpine L H Q)
    {B : ℕ → Rule} (hn : Nested B) (he : Escapes B) (hc : ∀ k : ℕ, Q (hits (B k)) = 1) :
    (∀ᵐ ω ∂fieldLaw L, Tendsto (fun k : ℕ ↦ mass (B k) H ω) atTop (𝓝 (limitMass H ω))) ∧
    ((∫⁻ ω, limitMass H ω ∂fieldLaw L) = 1 ↔
      Tendsto (fun k : ℕ ↦ eLpNorm (process B H k - fun ω ↦ (limitMass H ω).toReal)
        1 (fieldLaw L)) atTop (𝓝 0)) := by
  sorry

/-- §3.3. First entrance in closed half-lines along any increasing cofinal sequence.
Only the selected ray must be unbounded above. -/
theorem upper_limit (hH : IsWeight L H) (hQ : IsSpine L H Q)
    (hu : ∀ᵐ z ∂Q, ∀ b : ℝ, ∃ n : ℕ, b ≤ ray z n) :
    ∀ (b : ℕ → ℝ), Monotone b → Tendsto b atTop atTop →
    ∀ᵐ ω ∂fieldLaw L, Tendsto (fun k : ℕ ↦ mass (upper (b k)) H ω)
      atTop (𝓝 (limitMass H ω)) := by
  sorry

variable (L)

/-- The normalized exponential weight in the minimum convention. -/
def expWeight (t : ℝ) : PathWeight := fun n x ↦ weight L t n (x (Fin.last n))

/-- §4.1. Agreement with the supplier's marked field and generation sums. -/
theorem exponential {t : ℝ} (ht : Admissible L t) :
    IsWeight L (expWeight L t) ∧ IsSpine L (expWeight L t) (spineLaw L t) ∧
    levelMass (expWeight L t) = weightSum L t := by
  sorry

/-- §4.1. An unbounded upper range of the tilted walk suffices even when W tends to zero. -/
theorem additive_upper_limit {t : ℝ} (ht : Admissible L t)
    (hu : ∀ᵐ y ∂Measure.infinitePi (fun _ : ℕ ↦ stepLaw L t),
      ∀ b : ℝ, ∃ n : ℕ, b ≤ ∑ j ∈ Finset.range n, y j) :
    ∀ᵐ ω ∂fieldLaw L, Tendsto (fun k : ℕ ↦ (mass (upper k) (expWeight L t) ω).toReal)
      atTop (𝓝 (Wlim L t ω)) := by
  sorry

/-- Harmonic for the tilted walk killed on strict descent below zero. -/
def IsKilledHarmonic (t : ℝ) (h : ℝ → ℝ) : Prop :=
  Measurable h ∧ (∀ x : ℝ, x < 0 → h x = 0) ∧
    ∀ x : ℝ, 0 ≤ x → 0 < h x ∧
      (∫⁻ d, ENNReal.ofReal (h (x + d)) ∂stepLaw L t) = ENNReal.ofReal (h x)

/-- A zero factor persists after crossing the lower barrier even if the ray returns. -/
def killedWeight (t a : ℝ) (h : ℝ → ℝ) : PathWeight :=
  fun n x ↦ if ∀ j, 0 ≤ a + x j then
    expWeight L t n x * ENNReal.ofReal (h (a + x (Fin.last n))) / ENNReal.ofReal (h a)
    else 0

/-- §4.2. Harmonicity on the full path space and the density on marked prefixes. -/
theorem killed_spine {t a : ℝ} (ht : Admissible L t) (ha : 0 ≤ a) {h : ℝ → ℝ}
    (hh : IsKilledHarmonic L t h) :
    IsWeight L (killedWeight L t a h) ∧
    ∀ Q' : Measure (Environment × (ℕ → ℕ)), IsSpine L (killedWeight L t a h) Q' →
      ∀ (n : ℕ) (A : Set Environment), MeasurableSet[below n] A → ∀ u : Address,
        Q' {z | z.1 ∈ A ∧ spineAddress z.2 n = u} =
          ∫⁻ z in {z | z.1 ∈ A ∧ spineAddress z.2 n = u},
            (if ∀ j : ℕ, j ≤ n → 0 ≤ a + ray z j then
              ENNReal.ofReal (h (a + ray z n)) / ENNReal.ofReal (h a)
            else 0) ∂spineLaw L t := by
  sorry

/-- §4.2. Escape from every bounded interval under the transformed law follows from
a positive step probability for the tilted walk and local boundedness of h. -/
theorem killed_unbounded {t a : ℝ} (ht : Admissible L t) (ha : 0 ≤ a) {h : ℝ → ℝ}
    (hh : IsKilledHarmonic L t h) (hb : ∀ b : ℝ, BddAbove (h '' Icc 0 b))
    (hp : 0 < stepLaw L t (Ioi 0))
    {Q' : Measure (Environment × (ℕ → ℕ))} (hQ' : IsSpine L (killedWeight L t a h) Q') :
    ∀ᵐ z ∂Q', ∀ b : ℝ, ∃ n : ℕ, b ≤ ray z n := by
  sorry

/-- §4.2. The upper-line limit at integer levels. -/
theorem killed_upper_limit {t a : ℝ} (ht : Admissible L t) (ha : 0 ≤ a) {h : ℝ → ℝ}
    (hh : IsKilledHarmonic L t h) (hb : ∀ b : ℝ, BddAbove (h '' Icc 0 b))
    (hp : 0 < stepLaw L t (Ioi 0)) :
    ∀ᵐ ω ∂fieldLaw L, Tendsto (fun k : ℕ ↦ mass (upper k) (killedWeight L t a h) ω)
      atTop (𝓝 (limitMass (killedWeight L t a h) ω)) := by
  have hw := (killed_spine L ht ha hh).1
  obtain ⟨Q', hQ', _⟩ := existsUnique_spine L hw
  exact upper_limit hw hQ' (killed_unbounded L ht ha hh hb hp hQ')
    (fun k : ℕ ↦ (k : ℝ)) Nat.mono_cast tendsto_natCast_atTop_atTop

/-- §4.2. A concrete harmonic function for the tilted fair-sign walk, including
noninteger starting heights. -/
theorem fair_sign_harmonic {t : ℝ} (ht : Admissible L t)
    (hs : stepLaw L t =
      (2⁻¹ : ℝ≥0∞) • Measure.dirac (-1 : ℝ) + (2⁻¹ : ℝ≥0∞) • Measure.dirac (1 : ℝ)) :
    IsKilledHarmonic L t (fun x ↦ if x < 0 then 0 else 1 + (⌊x⌋ : ℝ)) := by
  sorry

end TauCetiRoadmap.BranchingRandomWalkStoppingLines
