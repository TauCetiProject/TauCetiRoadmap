import Mathlib
import TauCeti.MeasureTheory.Measure.ProjectiveLimit.Nat
import TauCeti.Probability.Renewal.Exponential.Process
import TauCetiRoadmap.GrowthFragmentations.Suggested

/-!
# Growth-fragmentation spines and intrinsic area

[README.md](README.md) is the definitive specification. This file states
all of its headline theorems. The README gives the full scope, supporting
results and checks.

We import GrowthFragmentations.Suggested to use its actual ranked births, whole-cell
systems, observation fields and shifted laws. Its two imports supply the same
positive self-similar clocks and branching-random-walk slots throughout.
The theorem statements are targets.
-/

noncomputable section

open MeasureTheory ProbabilityTheory Filter Set TauCeti
open scoped ENNReal NNReal Topology Classical

namespace TauCetiRoadmap.GrowthFragmentationSpinesAndIntrinsicArea

open PositiveSelfSimilarMarkovProcesses GrowthFragmentations
open BranchingRandomWalks (Address spineAddress)
attribute [local instance] GrowthFragmentations.coordSpace

variable {Q E : Measure D} {T : LevyTriplet} {k x : ℝ≥0} {a θ β γ p : ℝ} {S : Systems}

/-- A finite positive root, including a possible endpoint of the moment domain. -/
def Root (Q : Measure D) (T : LevyTriplet) (k : ℝ≥0) (θ : ℝ) : Prop :=
  FiniteAt Q T θ ∧ kappa Q T k θ = 0

/-- Two ordered roots for the same killed driver. -/
def Roots (Q : Measure D) (T : LevyTriplet) (k : ℝ≥0) (β γ : ℝ) : Prop :=
  Root Q T k β ∧ Root Q T k γ ∧ β < γ

/-- Zero-based slots. Address letters are one-based. -/
abbrev Ray := ℕ → ℕ

/-- A cylinder of rays through u, empty if u contains a zero. -/
def cone (u : Address) : Set Ray := {r | spineAddress r u.length = u}

/-- The whole subtree rooted at u. -/
def below (X : Cells) (u : Address) : Cells := fun v ↦ X (u ++ v)

/-- Size at birth computed before sampling the child. -/
def born (x : ℝ≥0) (X : Cells) (u : Address) : ℝ≥0 :=
  if h : u = [] then x else daughter (X u.dropLast) (u.getLast h)

/-- All whole paths outside the cone, including the strict ancestors. -/
abbrev exterior (u : Address) : MeasurableSpace Cells :=
  ⨆ v : Address, ⨆ (_ : ¬ u <+: v), MeasurableSpace.comap (fun X : Cells ↦ X v) inferInstance

/-- A unit cell and the chosen slot. -/
def choiceLaw (P : Laws) (θ : ℝ) : Measure (D × ℕ) :=
  Measure.sum fun i : ℕ ↦
    ((P 1).withDensity (fun w ↦ weight θ (daughter w (i + 1)))).map fun w ↦ (w, i)

/-- Replace precisely the unit paths along the selected ray. -/
def insertRay (z : Cells × (ℕ → D × ℕ)) : Cells × Ray :=
  let r : Ray := fun n ↦ (z.2 n).2
  (fun u ↦ if r ∈ cone u then (z.2 u.length).1 else z.1 u, r)

/-- Keep unused unit paths for the projection to the full field. -/
def markedSeeds (P : Laws) (θ : ℝ) : Measure (Cells × Ray) :=
  ((seeds P).prod (Measure.infinitePi fun _ : ℕ ↦ choiceLaw P θ)).map insertRay

/-- Biased genealogy with a distinguished infinite ray. -/
def hat (a : ℝ) (P : Laws) (θ : ℝ) (x : ℝ≥0) : Measure (Cells × Ray) :=
  (markedSeeds P θ).map fun z ↦ (realize a x z.1, z.2)

/-- Accumulation time including infinity. -/
def height (z : Cells × Ray) : ℝ≥0∞ := ⨆ n, birth z.1 (spineAddress z.2 n)

/-- §1.1. Full-field projection and validity of the infinite ray. -/
theorem lift_spine (hd : Driver Q T) (ha : 0 ≤ a) (hr : Root Q T k θ) (hx : 0 < x) :
    let P := cells a Q k
    IsProbabilityMeasure (choiceLaw P θ) ∧ IsProbabilityMeasure (hat a P θ x) ∧
    (markedSeeds P θ).map (fun z ↦ (field z.1, z.2)) =
      BranchingRandomWalks.spineLaw ((P 1).map family) θ ∧
    ∀ᵐ z ∂hat a P θ x, StrictMono (fun n ↦ birth z.1 (spineAddress z.2 n)) ∧
      ∀ n, 0 < z.1 (spineAddress z.2 n) 0 := by sorry

/-- §1.2. The joint density even with complete off-ray subtrees exposed. -/
theorem cone_density (hd : Driver Q T) (ha : 0 ≤ a) (hr : Root Q T k θ)
    (hs : IsSystem (cells a Q k) S) (hx : 0 < x) (u : Address) (A : Set Cells)
    (hA : MeasurableSet[exterior u] A) :
    weight θ x * hat a (cells a Q k) θ x (A ×ˢ cone u) =
      ∫⁻ X in A, weight θ (born x X u) ∂S x := by sorry

/-- The first strictly future switch. Use zero off the live interval. -/
def indexAt (z : Cells × Ray) (t : ℝ≥0) : ℕ :=
  sInf {n : ℕ | (t : ℝ≥0∞) < birth z.1 (spineAddress z.2 (n+1))}

/-- Live size and generation, with the pair (0,0) at and after accumulation. -/
def tag (z : Cells × Ray) (t : ℝ≥0) : ℝ≥0 × ℕ :=
  if (t : ℝ≥0∞) < height z then
    (GrowthFragmentations.size z.1 t (spineAddress z.2 (indexAt z t)), indexAt z t)
  else (0, 0)

/-- §1.3. Tag observables at a variable time. -/
theorem measurable_tag :
    Measurable height ∧ Measurable (fun z : (Cells × Ray) × ℝ≥0 ↦ tag z.1 z.2) := by sorry

/-- §1.3. Temporal Palm formula with any event of the marked past. -/
theorem temporal_palm (hd : Driver Q T) (ha : 0 ≤ a) (hr : Root Q T k θ)
    (hs : IsSystem (cells a Q k) S) (hx : 0 < x) (t : ℝ≥0)
    (A : Set Cells) (hA : MeasurableSet[past true t] A)
    (f : ℝ≥0 × ℕ → ℝ≥0∞) (hf : Measurable f) :
    weight θ x * (∫⁻ z in Prod.fst ⁻¹' A,
      if (t : ℝ≥0∞) < height z then f (tag z t) else 0 ∂hat a (cells a Q k) θ x) =
    ∫⁻ X in A, ∫⁻ y, weight θ y.1 * f y ∂state true 0 X t ∂S x := by sorry

/-- The unkilled Esscher path law specified on each finite interval. -/
def Esscher (Q : Measure D) (θ : ℝ) (E : Measure D) : Prop :=
  IsLevyProcess (fun t (w : D) ↦ w t) E ∧
  ∀ s : ℝ≥0, E.map (prefixAt s) =
    (Q.withDensity (fun w ↦ ENNReal.ofReal
      (Real.exp (θ * w s - (s : ℝ) * psi Q 0 θ)))).map (prefixAt s)

/-- Exponential waiting time and logarithm of the selected fraction. -/
def switchLaw (T : LevyTriplet) (θ : ℝ) : Measure (ℝ≥0 × ℝ) :=
  ((killLaw (daughters T θ).toNNReal).map ENNReal.toNNReal).prod
    ((daughters T θ)⁻¹ • extra T θ)

/-- Pre-switch path held at a new value from the switch onwards. -/
def cut (w : D) (s : ℝ≥0) (d : ℝ≥0) : D :=
  Cadlag.ofFun (fun t ↦ if t < s then w t else (d : ℝ))

/-- The path switches at the birth of the chosen daughter. -/
def segment (z : D × ℕ) : ℝ≥0 × D :=
  let s := (age z.1 (z.2 + 1)).toNNReal
  (s, cut z.1 s (daughter z.1 (z.2 + 1)))

/-- §2.1. Construction and the one-switch law in homogeneous time. -/
theorem one_switch (hd : Driver Q T) (hr : Root Q T k θ) :
    (∃! R, Esscher Q θ R) ∧
    ∀ R, Esscher Q θ R →
      (choiceLaw (cells 0 Q k) θ).map segment =
        (R.prod (switchLaw T θ)).map fun z ↦
          (z.2.1, cut (geom 1 (z.1, ⊤)) z.2.1 (Real.exp (z.1 z.2.1 + z.2.2)).toNNReal) :=
  by sorry

/-- Unkilled driver, interarrival times and log fractions. -/
abbrev Noise := D × (ℕ → ℝ≥0 × ℝ)

/-- The three ingredients are independent. -/
def noiseLaw (E : Measure D) (T : LevyTriplet) (θ : ℝ) : Measure Noise :=
  E.prod (Measure.infinitePi fun _ : ℕ ↦ switchLaw T θ)

/-- Number of completed switches by driver time s. -/
def countAt (z : Noise) (s : ℝ≥0) : ℕ :=
  TauCeti.Probability.renewalCountNat (fun i (w : Noise) ↦ (w.2 i).1) s z

/-- The same switches drive the extra jumps of the size process. -/
def eta (z : Noise) : D := Cadlag.ofFun fun s ↦
  z.1 s + ∑ i ∈ Finset.range (countAt z s), (z.2 i).2

/-- The Lamperti clock acts on both size and generation. -/
def comparison (a : ℝ) (x : ℝ≥0) (z : Noise) :
    ℝ≥0∞ × (ℝ≥0 → ℝ≥0 × ℕ) :=
  let w := geom x (eta z, ⊤)
  let h := clock a w ⊤
  (h, fun t ↦ if (t : ℝ≥0∞) < h then
    ((change a w t).toNNReal, countAt z (invClock a w t).toNNReal) else (0, 0))

/-- §2.2. Joint law of lifetime and the entire tagged process. -/
theorem marked_law (hd : Driver Q T) (ha : 0 ≤ a) (hr : Root Q T k θ)
    (he : Esscher Q θ E) (hx : 0 < x) :
    Measurable eta ∧ Measurable (comparison a x) ∧
    Shifted Q T θ ((noiseLaw E T θ).map eta) ∧
    (hat a (cells a Q k) θ x).map (fun z ↦ (height z, tag z)) =
      (noiseLaw E T θ).map (comparison a x) := by sorry

/-- Local elapsed times and switched paths. -/
abbrev RecordPath := ℕ → ℝ≥0 × D

/-- Recording new ranks on every segment keeps the original ranks hidden. -/
def record (z : Cells × Ray) : RecordPath :=
  fun n ↦ segment (z.1 (spineAddress z.2 n), z.2 n)

/-- Recover the slot in the original path by the time of its jump. -/
def lookup (w : D) (s : ℝ≥0∞) : ℕ := sInf {j : ℕ | age w j = s}

/-- Continue the mother, reranking daughters born strictly after the switch. -/
def remainder (X : Cells) (u : Address) (s : ℝ≥0) : Cells :=
  let w := shift s (X u)
  graft w fun j ↦ if age w j < ⊤ then
    below X (u ++ [lookup (X u) (s + age w j)]) else fun _ ↦ Cadlag.ofFun (fun _ ↦ 0)

/-- At the switching loss take the continuing mother. At earlier losses take daughters. -/
def side (z : Cells × Ray) (i : ℕ × ℕ) : Cells :=
  let u := spineAddress z.2 i.1
  let v := record z i.1
  let r := age v.2 i.2
  if r = ⊤ then fun _ ↦ Cadlag.ofFun (fun _ ↦ 0)
  else if r = ↑v.1 then remainder z.1 u v.1
  else below z.1 (u ++ [lookup (z.1 u) r])

/-- §2.3. The Borel record and the side systems with their new ranks. -/
theorem measurable_spine :
    Measurable record ∧ Measurable side := by sorry

/-- §2.3. Conditional law of the whole array given the switched record. -/
theorem side_kernel (hd : Driver Q T) (ha : 0 ≤ a) (hr : Root Q T k θ)
    (hs : IsSystem (cells a Q k) S) (hx : 0 < x)
    (A : Set RecordPath) (hA : MeasurableSet A)
    (B : Set (ℕ × ℕ → Cells)) (hB : MeasurableSet B) :
    let H := hat a (cells a Q k) θ x
    H {z | record z ∈ A ∧ side z ∈ B} =
      ∫⁻ v in A, (Measure.infinitePi fun i : ℕ × ℕ ↦
        S (daughter (v i.1).2 i.2)) B ∂H.map record := by sorry

/-- The state of one side at calendar time t. -/
def sideState (v : RecordPath) (Y : Cells) (i : ℕ × ℕ) (t : ℝ≥0) : Measure (ℝ≥0 × ℕ) :=
  let r := age (v i.1).2 i.2
  let b := (∑ j ∈ Finset.range i.1, ((v j).1 : ℝ≥0∞)) + r
  let g := if r = ↑(v i.1).1 then i.1 else i.1 + 1
  if b ≤ (t : ℝ≥0∞) then state true g Y (t - b.toNNReal) else 0

/-- §2.4. Recovery of the record and of the generation-marked population. -/
theorem reconstruct (hd : Driver Q T) (ha : 0 ≤ a) (hr : Root Q T k θ) (hx : 0 < x) :
    ∃ readTag : (ℝ≥0 → ℝ≥0 × ℕ) → RecordPath, Measurable readTag ∧
    ∃ decode : RecordPath → ℝ≥0∞ × (ℝ≥0 → ℝ≥0 × ℕ), Measurable decode ∧
    ∀ᵐ z ∂hat a (cells a Q k) θ x, readTag (tag z) = record z ∧
      decode (record z) = (height z, tag z) ∧
      ∀ t : ℝ≥0, state true 0 z.1 t =
        (if (t : ℝ≥0∞) < height z then Measure.dirac (tag z t) else 0) +
        Measure.sum (fun i ↦ sideState (record z) (side z i) i t) := by sorry

/-- First generation contribution of one whole path. -/
def children (β : ℝ) (w : D) : ℝ≥0∞ := ∑' j, weight β (daughter w j)

/-- §3.1. The endpoint is included for a single family. -/
theorem family_moment (hd : Driver Q T) (ha : 0 ≤ a) (hr : Roots Q T k β γ)
    (hp : p ∈ Icc 1 (γ/β)) :
    (∫⁻ w, children β w ^ p ∂cells a Q k 1) < ⊤ := by sorry

/-- Intrinsic area, with a fixed measurable convention off the convergence set. -/
def area (β : ℝ) (X : Cells) : ℝ≥0∞ := liminf (fun n ↦ level β n X) atTop

/-- Event of genealogical extinction, allowing countably infinite generations. -/
def Dies (X : Cells) : Prop := ∃ n : ℕ, ∀ u : Address, u.length = n → X u 0 = 0

/-- §3.2. The two limits and the exact moment range. -/
theorem area_limit (hd : Driver Q T) (ha : 0 ≤ a) (hr : Roots Q T k β γ)
    (hs : IsSystem (cells a Q k) S) (hx : 0 < x) :
    (∀ᵐ X ∂S x, Tendsto (fun n ↦ level β n X) atTop (𝓝 (area β X)) ∧
      area β X < ⊤ ∧ (area β X = 0 ↔ Dies X) ∧
      Tendsto (fun n ↦ level γ n X) atTop (𝓝 0)) ∧
    (∫⁻ X, area β X ∂S x) = weight β x ∧
    (∀ p : ℝ, 0 < p → ((∫⁻ X, area β X ^ p ∂S x) < ⊤ ↔ p < γ/β)) ∧
    ∀ p : ℝ, p ∈ Ico 1 (γ/β) →
      Tendsto (fun n ↦ ∫⁻ X, edist (level β n X).toReal (area β X).toReal ^ p ∂S x)
        atTop (𝓝 0) := by sorry

/-- Consistency on the countably branching tree, including invalid addresses. -/
def Flow (f : Address → ℝ≥0∞) : Prop :=
  f [] < ⊤ ∧ (∀ u, 0 ∈ u → f u = 0) ∧
    ∀ u, f u = ∑' i : ℕ, f (u ++ [i+1])

/-- Finite measure with prescribed cylinder masses. -/
def Realizes (f : Address → ℝ≥0∞) (μ : Measure Ray) : Prop :=
  IsFiniteMeasure μ ∧ ∀ u, μ (cone u) = f u

/-- Use zero for invalid inputs. -/
def boundary (f : Address → ℝ≥0∞) : Measure Ray :=
  if h : ∃! μ, Realizes f μ then h.exists.choose else 0

/-- §3.3. The extension as a measurable function of the masses. -/
theorem extend_flow :
    Measurable boundary ∧ ∀ f, Flow f ↔ ∃! μ, Realizes f μ := by sorry

/-- The random measure of intrinsic area on the ray space. -/
def intrinsic (β : ℝ) (X : Cells) : Measure Ray :=
  boundary (fun u ↦ area β (below X u))

/-- §3.4. Exact masses on every subtree, support and diffuseness. The final two clauses
check scaling and clock invariance using the birth-size definition. -/
theorem area_measure (hd : Driver Q T) (ha : 0 ≤ a) (hr : Roots Q T k β γ)
    (hs : IsSystem (cells a Q k) S) (hx : 0 < x) :
    Measurable (intrinsic β) ∧
    ∀ᵐ X ∂S x, Realizes (fun u ↦ area β (below X u)) (intrinsic β X) ∧
      (∀ᵐ r ∂intrinsic β X, ∀ n, 0 < X (spineAddress r n) 0) ∧
      (∀ r : Ray, intrinsic β X {r} = 0) ∧
      (∀ c : ℝ≥0, 0 < c →
        intrinsic β (fun u ↦ scale a c (X u)) = weight β c • intrinsic β X) ∧
      (∀ b : ℝ, 0 ≤ b →
        intrinsic β (fun u ↦ change (b-a) (X u)) = intrinsic β X) := by sorry

/-- §4.1. Area bias on the full product, and singularity at the upper root. -/
theorem area_bias (hd : Driver Q T) (ha : 0 ≤ a) (hr : Roots Q T k β γ)
    (hs : IsSystem (cells a Q k) S) (hx : 0 < x) :
    (∀ B : Set (Cells × Ray), MeasurableSet B →
      weight β x * hat a (cells a Q k) β x B =
        ∫⁻ X, intrinsic β X (Prod.mk X ⁻¹' B) ∂S x) ∧
    ((hat a (cells a Q k) γ x).map Prod.fst).MutuallySingular (S x) := by sorry

/-- Distribution of accumulation times under the random boundary measure. -/
def profile (β : ℝ) (X : Cells) : Measure ℝ≥0∞ :=
  (intrinsic β X).map fun r ↦ height (X, r)

/-- Area accumulated through time t, including equality. -/
def accrued (β : ℝ) (X : Cells) (t : ℝ≥0) : ℝ≥0∞ := profile β X (Iic ↑t)

/-- Remaining area, including accumulation at infinity. -/
def remaining (β : ℝ) (X : Cells) (t : ℝ≥0) : ℝ≥0∞ := profile β X (Ioi ↑t)

/-- §4.2. The two lifetimes and the annealed profile. -/
theorem mean_profile (hd : Driver Q T) (ha : 0 ≤ a) (hr : Roots Q T k β γ)
    (hs : IsSystem (cells a Q k) S) (hx : 0 < x) {R : Measure D} (hR : Shifted Q T β R) :
    (∀ᵐ z ∂hat a (cells a Q k) γ x, height z = ⊤) ∧
    (∀ᵐ z ∂hat a (cells a Q k) β x, height z = ⊤ ↔ a = 0) ∧
    (∀ B : Set ℝ≥0∞, MeasurableSet B →
      (∫⁻ X, profile β X B ∂S x) = weight β x * ((cells a R 0 x).map life) B) ∧
    (0 < a → β+a < γ →
      (∫⁻ X, ∫⁻ t, t ∂profile β X ∂S x) =
        weight (β+a) x / ENNReal.ofReal (-kappa Q T k (β+a))) := by sorry

/-- §4.3. Sample profiles are diffuse for positive clock powers. -/
theorem continuous_profile (hd : Driver Q T) (ha : 0 < a) (hr : Roots Q T k β γ)
    (hs : IsSystem (cells a Q k) S) (hx : 0 < x) :
    ∀ᵐ X ∂S x, (∀ t, profile β X {t} = 0) ∧ Continuous (accrued β X) ∧
      accrued β X 0 = 0 ∧ ∃ t, ∀ s ≥ t, accrued β X s = area β X := by sorry

/-- Birth mass through t at an absolute generation, omitting the initial cell. -/
def arrivals (θ : ℝ) (n g : ℕ) (X : Cells) (t : ℝ≥0) : ℝ≥0∞ :=
  ∑' u : Address, if u ≠ [] ∧ g + u.length = n ∧ birth X u ≤ (t : ℝ≥0∞)
    then weight θ (X u 0) else 0

/-- §5.1. Read all strictly positive-time births from a stopped, marked superposition. -/
theorem read_births (hd : Driver Q T) (ha : 0 ≤ a) (hs : IsSystem (cells a Q k) S)
    {q : ℝ} (hq : FiniteAt Q T q) (hn : kappa Q T k q < 0) (θ : ℝ) :
    ∃ read : (ℝ≥0 → Measure (ℝ≥0 × ℕ)) → ℕ → ℝ≥0∞, Measurable read ∧
      ∀ (y : Address → ℝ≥0) (g : Address → ℕ), (∑' u, weight q (y u)) < ⊤ →
      ∀ᵐ Y ∂Measure.infinitePi (fun u ↦ S (y u)), ∀ (t : ℝ≥0) (n : ℕ),
        read (fun s ↦ superpose true g Y (min s t)) n =
          ∑' u, arrivals θ n (g u) (Y u) t := by sorry

/-- Conditional mean candidate for level n+1 at a root. -/
def projection (θ : ℝ) (n : ℕ) (X : Cells) (t : ℝ≥0) : ℝ≥0∞ :=
  arrivals θ (n+1) 0 X t + ∑' u : Address, if u.length ≤ n then
    weight θ (GrowthFragmentations.size X t u) else 0

/-- §5.2. Exact finite-depth identity in the marked filtration. -/
theorem level_projection (hd : Driver Q T) (ha : 0 ≤ a) (hr : Root Q T k θ)
    (hs : IsSystem (cells a Q k) S) (hx : 0 < x)
    {q : ℝ} (hq : FiniteAt Q T q) (hn : kappa Q T k q < 0) (t : ℝ≥0) (n : ℕ) :
    (∃ F : Cells → ℝ≥0∞, Measurable[past true t] F ∧
      F =ᵐ[S x] (fun X ↦ projection θ n X t)) ∧
    ∀ A : Set Cells, MeasurableSet[past true t] A →
      (∫⁻ X in A, level θ (n+1) X ∂S x) =
        ∫⁻ X in A, projection θ n X t ∂S x := by sorry

/-- §5.3. Limits of the two projections and the conditional mean of total area. -/
theorem project_area (hd : Driver Q T) (ha : 0 ≤ a) (hr : Roots Q T k β γ)
    (hs : IsSystem (cells a Q k) S) (hx : 0 < x) (t : ℝ≥0) :
    (∀ᵐ X ∂S x,
      Tendsto (fun n ↦ projection γ n X t) atTop (𝓝 (mass γ X t)) ∧
      Tendsto (fun n ↦ projection β n X t) atTop (𝓝 (accrued β X t + mass β X t))) ∧
    Tendsto (fun n ↦ ∫⁻ X, edist (projection γ n X t).toReal (mass γ X t).toReal ∂S x)
      atTop (𝓝 0) ∧
    Tendsto (fun n ↦ ∫⁻ X, edist (projection β n X t).toReal
      (accrued β X t + mass β X t).toReal ∂S x) atTop (𝓝 0) ∧
    (∃ F : Cells → ℝ≥0∞, Measurable[past true t] F ∧
      F =ᵐ[S x] (fun X ↦ accrued β X t)) ∧
    ∀ A : Set Cells, MeasurableSet[past true t] A →
      (∫⁻ X in A, area β X ∂S x) =
        ∫⁻ X in A, (accrued β X t + mass β X t) ∂S x := by sorry

/-- Independent unit areas rescaled by the current sizes. -/
def futureLaw (S : Systems) (β : ℝ) (X : Cells) (t : ℝ≥0) : Measure ℝ≥0∞ :=
  (Measure.infinitePi fun _ : Address ↦ S 1).map fun Y ↦
    ∑' u : Address, weight β (GrowthFragmentations.size X t u) * area β (Y u)

/-- §5.4. Conditional law and mean of the strict future, with either observation field. -/
theorem future_area (hd : Driver Q T) (ha : 0 ≤ a) (hr : Roots Q T k β γ)
    (hs : IsSystem (cells a Q k) S) (hx : 0 < x) (t : ℝ≥0) (m : Bool) :
    (∃ F : Cells → Measure ℝ≥0∞, Measurable[past m t] F ∧
      F =ᵐ[S x] (fun X ↦ futureLaw S β X t)) ∧
    ∀ A : Set Cells, MeasurableSet[past m t] A →
      (∀ B : Set ℝ≥0∞, MeasurableSet B →
        S x {X | X ∈ A ∧ remaining β X t ∈ B} =
          ∫⁻ X in A, futureLaw S β X t B ∂S x) ∧
      (∫⁻ X in A, remaining β X t ∂S x) = ∫⁻ X in A, mass β X t ∂S x := by sorry

/-- §5.5. Homogeneous convergence along all real times. -/
theorem homogeneous_limit (hd : Driver Q T) (hr : Roots Q T k β γ)
    (hs : IsSystem (cells 0 Q k) S) (hx : 0 < x) :
    (∀ᵐ X ∂S x, profile β X = area β X • Measure.dirac ⊤ ∧
      Tendsto (mass β X) atTop (𝓝 (area β X))) ∧
    ∀ p : ℝ, p ∈ Ico 1 (γ/β) →
      Tendsto (fun t ↦ ∫⁻ X, edist (mass β X t).toReal (area β X).toReal ^ p ∂S x)
        atTop (𝓝 0) := by sorry

/-- §6.1. Two distinguished jump rates and the area law for the triangulation driver. -/
theorem triangulation_area :
    ∃ (Q : Measure D) (T : LevyTriplet) (S : Systems),
      Driver Q T ∧ T.gaussVar = 0 ∧ T.levyMeasure = fractions.map Real.log ∧
      T.drift = -8/3 + (∫ z, Real.log z + (1-z) ∂fractions) ∧
      Roots Q T 0 2 3 ∧ IsSystem (cells (1/2) Q 0) S ∧
      daughters T 2 = 8/3 ∧ daughters T 3 = 2/3 ∧
      ∀ x : ℝ≥0, 0 < x →
        (∫⁻ X, area 2 X ∂S x) = weight 2 x ∧
        (∫⁻ X, area 2 X ^ (3/2 : ℝ) ∂S x) = ⊤ ∧
        (∫⁻ X, ∫⁻ t, t ∂profile 2 X ∂S x) =
          weight (5/2) x / ENNReal.ofReal (-kappa Q T 0 (5/2)) := by sorry

end TauCetiRoadmap.GrowthFragmentationSpinesAndIntrinsicArea
