/-
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.MeasureTheory.Measure.OpenPos
public import Mathlib.Topology.Sequences
public import Mathlib.Analysis.Normed.Operator.Extend
public import Mathlib.Analysis.InnerProductSpace.Basic
public import Mathlib.MeasureTheory.Integral.DominatedConvergence
public import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap
public import Mathlib.MeasureTheory.Function.AEEqOfIntegral
public import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
public import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
public import Mathlib.MeasureTheory.Measure.MeasuredSets
public import Mathlib.MeasureTheory.OuterMeasure.BorelCantelli
import Mathlib.Tactic.Linarith
public import Mathlib.Topology.Algebra.Module.ContinuousLinearMap.Basic
public import TauCeti.Combinatorics.Enumerative.PerfectMatching

/-!
# Constructive quantum field theory and continuum limits — target signatures

The roadmap is `README.md`. These are suggested forms for selected interfaces,
never an exhaustive checklist. A definition ending in `Target` spells out a
proposition to be proved. No assertion of that proposition is used as an axiom.

* Layers 0–3. Bare trajectories, calibration, transport of reflected forms and
  positivity in the limit. For associated fields the four monotonicity inequalities
  give a covariance bound by bilinearity. The cylinder majorants still require
  the monotonicity argument of §3.3 for the chosen lattice law.
* Layer 4. `CubeExtractionTarget` starts from finite rows and quantifies a single
  extraction for weak laws, moments, tempered realization and joint distributions.
  `ScalarRealizationTarget` isolates the process step after seminorm estimates.
  The characteristic-function extraction, periodic cube estimate and uniqueness
  on the evaluation sigma algebra are proved here.
* Layers 5–6. The invariant-event localization, full-support extension and cyclic
  comparison are theorems. Existence of a phase disintegration is a model input.
* Layers 7–8. Ward and remainder limits and the conditional numerical transfer
  of a finite-graph bound are proved. The Gibbs kernel and graph estimate are
  distinct from this last transfer.

The locally finite version of §4.4 still needs the infinite-row smearing map.
In §5.2 extension from smooth cylinders to the local sigma algebra requires
a density argument. Section 6.2 compares existing systems with supplied
continuation maps. The Gaussian target in §8.1 ends with equality on joint
Euclidean tests. It takes the scalar roadmap's finite-dimensional limit as
input and requires no vacuum reconstruction.
-/

@[expose] public section
noncomputable section
set_option autoImplicit false
open Filter Topology
open scoped ComplexOrder

namespace TauCetiRoadmap.ConstructiveQuantumFieldTheory

universe u v w x y z

/-- One stage of measurement, before choosing the bare parameters. -/
structure Regulator (ι : Type u) (B : ι → Type v) (A : ι → Type w)
    [∀ i, AddCommGroup (A i)] [∀ i, Module ℂ (A i)] where
  unit : ∀ i, A i
  raw : ∀ i, B i → A i →ₗ[ℂ] ℂ

variable {ι : Type u} {B : ι → Type v} {A : ι → Type w}
  [∀ i, AddCommGroup (A i)] [∀ i, Module ℂ (A i)]

def Regulator.partition (R : Regulator ι B A) (i : ι) (b : B i) : ℂ :=
  R.raw i b (R.unit i)

/-- One bare trajectory for the whole observable family. -/
structure Run (R : Regulator ι B A) where
  bare : ∀ i, B i
  nonzero : ∀ i, R.partition i (bare i) ≠ 0

variable {R : Regulator ι B A}

def Run.expect (r : Run R) (i : ι) : A i →ₗ[ℂ] ℂ :=
  (R.partition i (r.bare i))⁻¹ • R.raw i (r.bare i)

theorem Run.expect_unit (r : Run R) (i : ι) : r.expect i (R.unit i) = 1 := by
  change (R.partition i (r.bare i))⁻¹ * R.partition i (r.bare i) = 1
  exact inv_mul_cancel₀ (r.nonzero i)

/-- X includes the word, the joint test and admissibility evidence.
P labels physical parameters. Probes use the same insertion map as the limit. -/
structure Prescription (R : Regulator ι B A) (P : Type x) (X : Type y) (J : Type z) where
  insert : ∀ i, B i → P → X → A i
  probe : J → X
  target : P → J → ℂ

variable {P : Type x} {X : Type y} {J : Type z}

def Prescription.value (D : Prescription R P X J) (r : Run R) (p : P) (i : ι) (f : X) : ℂ :=
  r.expect i (D.insert i (r.bare i) p f)

/-- Calibration in the limit, distinct from exact finite-cutoff calibration. -/
structure TestedLimit (D : Prescription R P X J) (r : Run R) (p : P)
    (l : Filter ι) (S : X → ℂ) : Prop where
  proper : l.NeBot
  measured : ∀ f, Tendsto (fun i => D.value r p i f) l (𝓝 (S f))
  calibrated : ∀ j, Tendsto (fun i => D.value r p i (D.probe j)) l (𝓝 (D.target p j))

theorem TestedLimit.probe_eq {D : Prescription R P X J} {r : Run R} {p : P}
    {l : Filter ι} {S : X → ℂ} (h : TestedLimit D r p l S) (j : J) :
    S (D.probe j) = D.target p j := by
  let _ := h.proper
  exact tendsto_nhds_unique (h.measured (D.probe j)) (h.calibrated j)

/-- The row limit belongs to the data. Every observable uses the same row filters. -/
structure IteratedLimit {κ : ι → Type v} (inner : ∀ i, Filter (κ i))
    (outer : Filter ι) (values : ∀ i, κ i → X → ℂ) (row : ι → X → ℂ)
    (S : X → ℂ) : Prop where
  properInner : ∀ i, (inner i).NeBot
  properOuter : outer.NeBot
  first : ∀ i f, Tendsto (fun k => values i k f) (inner i) (𝓝 (row i f))
  second : ∀ f, Tendsto (fun i => row i f) outer (𝓝 (S f))

/-- A homogeneous label map with the two structure operations used by reflection.
Continuity on tests is part of the arity-indexed domain map below. -/
structure FieldMap {F : Type u} {G : Type v}
    [AddCommGroup F] [Module ℂ F] [AddCommGroup G] [Module ℂ G]
    (parityF adjF : F → F) (parityG adjG : G → G) where
  labels : F →ₗ[ℂ] G
  parity : ∀ f, labels (parityF f) = parityG (labels f)
  adjoint : ∀ f, labels (adjF f) = adjG (labels f)

/-- The equality applies on the declared source tests, with no surjectivity claim. -/
structure TestTransport {F : Type u} {G : Type v}
    {T : ℕ → Type w} {U : ℕ → Type x}
    [∀ n, AddCommGroup (T n)] [∀ n, Module ℂ (T n)] [∀ n, TopologicalSpace (T n)]
    [∀ n, AddCommGroup (U n)] [∀ n, Module ℂ (U n)] [∀ n, TopologicalSpace (U n)]
    (φ : F → G) (S : ∀ n, (Fin n → F) → T n → ℂ)
    (S' : ∀ n, (Fin n → G) → U n → ℂ) where
  tests : ∀ n, T n →L[ℂ] U n
  pairing : ∀ n v f, S n v f = S' n (φ ∘ v) (tests n f)

/-- A map on admissible native words together with the tested pairing identity. -/
structure PairingMap {Y : Type x} (K : X → X → ℂ) (L : Y → Y → ℂ) where
  onWords : X → Y
  agrees : ∀ a b, K a b = L (onWords a) (onWords b)

variable {Y : Type x} {Z : Type z} {K : X → X → ℂ} {L : Y → Y → ℂ} {M : Z → Z → ℂ}

def PairingMap.comp (g : PairingMap L M) (f : PairingMap K L) : PairingMap K M where
  onWords := g.onWords ∘ f.onWords
  agrees a b := (f.agrees a b).trans (g.agrees _ _)

/-- The complex order enforces zero imaginary part as well as the real inequality. -/
def GramPositive (K : X → X → ℂ) : Prop :=
  ∀ (n : ℕ) (a : Fin n → X) (c : Fin n → ℂ),
    0 ≤ ∑ i, ∑ j, star (c i) * K (a i) (a j) * c j

theorem PairingMap.pullback (f : PairingMap K L) (h : GramPositive L) : GramPositive K := by
  intro n a c
  simp only [f.agrees]
  exact h n (f.onWords ∘ a) c

/-- The comparison kernels need only be eventually positive. -/
theorem gramPositive_limit {l : Filter ι} [l.NeBot] {F : ι → X → X → ℂ}
    (pos : ∀ᶠ r in l, GramPositive (F r))
    (conv : ∀ a b, Tendsto (fun r => F r a b) l (𝓝 (K a b))) :
    GramPositive K := by
  intro n a c
  have h : Tendsto (fun r => ∑ i, ∑ j, star (c i) * F r (a i) (a j) * c j) l
      (𝓝 (∑ i, ∑ j, star (c i) * K (a i) (a j) * c j)) := by
    apply tendsto_finsetSum
    intro i _
    apply tendsto_finsetSum
    intro j _
    exact (tendsto_const_nhds.mul (conv _ _)).mul tendsto_const_nhds
  exact ge_of_tendsto h (pos.mono fun _ hp => hp n a c)

theorem gramPositive_of_comparison {l : Filter ι} [l.NeBot] {F G : ι → X → X → ℂ}
    (pos : ∀ᶠ r in l, GramPositive (G r))
    (conv : ∀ a b, Tendsto (fun r => F r a b) l (𝓝 (K a b)))
    (err : ∀ a b, Tendsto (fun r => G r a b - F r a b) l (𝓝 0)) :
    GramPositive K := by
  apply gramPositive_limit pos
  intro a b
  simpa only [sub_add_cancel, zero_add] using (err a b).add (conv a b)

/-- §3.3. Take C to be covariance and inc to mean coordinatewise increasing.
The conclusion needs only bilinearity and association on the four pairs. -/
theorem associated_covariance_bound {V : Type*} [AddCommGroup V] [Module ℝ V]
    (C : V →ₗ[ℝ] V →ₗ[ℝ] ℝ) (inc : V → Prop)
    (assoc : ∀ f g, inc f → inc g → 0 ≤ C f g)
    {a b f g : V} (ap : inc (a + f)) (am : inc (a - f))
    (bp : inc (b + g)) (bm : inc (b - g)) : |C f g| ≤ C a b := by
  have pp := assoc _ _ ap bp
  have mm := assoc _ _ am bm
  have pm := assoc _ _ ap bm
  have mp := assoc _ _ am bp
  simp only [map_add, map_sub, LinearMap.add_apply, LinearMap.sub_apply] at pp mm pm mp
  exact abs_le.mpr ⟨by linarith only [pp, mm], by linarith only [pm, mp]⟩

/-- At a fixed coupling and test, a bound uniform on the regulator tail
survives passage to the limit, with the very same numerical constant. -/
theorem remainder_limit {l : Filter ι} [l.NeBot] {N : ℕ}
    (g : ℂ) (bound : ℝ) {S : ι → ℂ} {s : ℂ} {c : ι → Fin (N + 1) → ℂ}
    {b : Fin (N + 1) → ℂ} (hs : Tendsto S l (𝓝 s))
    (hc : ∀ k, Tendsto (fun i => c i k) l (𝓝 (b k)))
    (h : ∀ᶠ i in l, ‖S i - ∑ k, c i k * g ^ k.val‖ ≤ bound) :
    ‖s - ∑ k, b k * g ^ k.val‖ ≤ bound := by
  have hp : Tendsto (fun i => ∑ k, c i k * g ^ k.val) l
      (𝓝 (∑ k, b k * g ^ k.val)) := by
    apply tendsto_finsetSum
    exact fun k _ => (hc k).mul tendsto_const_nhds
  exact le_of_tendsto (hs.sub hp).norm h

/-- A Ward identity at one fixed spectator and contact-sensitive test.
The separate inputs permit an anomaly that survives the limit. -/
theorem ward_limit {l : Filter ι} [l.NeBot] {D C A E : ι → ℂ} {d c a : ℂ}
    (identity : ∀ᶠ i in l, D i = C i + A i + E i)
    (hd : Tendsto D l (𝓝 d)) (hc : Tendsto C l (𝓝 c))
    (ha : Tendsto A l (𝓝 a)) (he : Tendsto E l (𝓝 0)) : d = c + a := by
  have h : Tendsto D l (𝓝 (c + a + 0)) :=
    ((hc.add ha).add he).congr' (identity.mono fun _ h => h.symm)
  simpa only [add_zero] using tendsto_nhds_unique hd h

/-! ## Scalar subsequences and restoration of translations (§§4.4–4.5) -/

/-- Each pair of translated blocks is controlled by the reference block.
The quadratic inequality is Cauchy–Schwarz for the two block sums. -/
theorem pair_bound {a b ab s : ℝ} (hs : 0 < s) (ha : 0 ≤ a) (ha' : a ≤ s)
    (hb : b ≤ s) (hcs : ab ^ 2 ≤ a * b) : |ab| ≤ s := by
  have h : ab ^ 2 ≤ s ^ 2 := by
    rw [sq s]
    exact hcs.trans ((mul_le_mul_of_nonneg_left hb ha).trans
      (mul_le_mul_of_nonneg_right ha' hs.le))
  exact abs_le.mpr ⟨by nlinarith, by nlinarith⟩

/-- A uniform seminorm bound for an arbitrary finite set of blocks.
Here m i bounds |f| in block i, K i j is its normalized contribution
with test weights inserted, and s bounds the unweighted pair mass. -/
theorem block_sum_bound {ι : Type*} (B : Finset ι) (m : ι → ℝ) (K : ι → ι → ℝ)
    (s : ℝ) (hK : ∀ i ∈ B, ∀ j ∈ B, |K i j| ≤ s * m i * m j) :
    |∑ i ∈ B, ∑ j ∈ B, K i j| ≤ s * (∑ i ∈ B, m i) ^ 2 := by
  calc
    _ ≤ ∑ i ∈ B, |∑ j ∈ B, K i j| := Finset.abs_sum_le_sum_abs ..
    _ ≤ ∑ i ∈ B, ∑ j ∈ B, s * m i * m j := by
      refine Finset.sum_le_sum fun i hi => ?_
      exact (Finset.abs_sum_le_sum_abs ..).trans (Finset.sum_le_sum (hK i hi))
    _ = _ := by simp_rw [← Finset.mul_sum, ← Finset.sum_mul, ← Finset.mul_sum, sq, mul_assoc]

/-- Every subsequence of cutoff laws admits one common extraction on the countable
family of characteristic function tests. Compactness uses their unit disk bound. -/
theorem extract_characteristics {A : Type*} [Countable A] (Z : ℕ → A → ℂ)
    (hZ : ∀ n i, ‖Z n i‖ ≤ 1) (σ : ℕ → ℕ) (hσ : StrictMono σ) :
    ∃ (τ : ℕ → ℕ) (z : A → ℂ), StrictMono τ ∧ StrictMono (σ ∘ τ) ∧
      ∀ i, Tendsto (fun k => Z (σ (τ k)) i) atTop (𝓝 (z i)) := by
  have h : IsCompact {z : A → ℂ | ∀ i, z i ∈ Metric.closedBall (0 : ℂ) 1} :=
    isCompact_pi_infinite fun _ => isCompact_closedBall _ _
  obtain ⟨z, _, τ, ht, hlim⟩ := h.tendsto_subseq (x := Z ∘ σ) (by
    intro n i
    simpa only [Metric.mem_closedBall, dist_zero_right, Function.comp_apply] using hZ (σ n) i)
  exact ⟨τ, z, ht, hσ.comp ht, tendsto_pi_nhds.mp hlim⟩

/-- This is the precise limit step that works with an asymptotic symmetry. -/
theorem equality_of_vanishing_defect {F G : ℕ → ℂ} {f g : ℂ}
    (hF : Tendsto F atTop (𝓝 f)) (hG : Tendsto G atTop (𝓝 g))
    (h : Tendsto (fun k => G k - F k) atTop (𝓝 0)) : g = f :=
  sub_eq_zero.mp (tendsto_nhds_unique (hG.sub hF) h)

/-- A cutoff symmetry on moving tests suffices when the discrepancy from
the requested translated test vanishes. -/
theorem symmetry_of_moving_tests {X : Type*} (Z : ℕ → X → ℂ) (z : X → ℂ)
    (hz : ∀ x, Tendsto (fun k => Z k x) atTop (𝓝 (z x)))
    (x y : X) (y' : ℕ → X) (hexact : ∀ᶠ k in atTop, Z k (y' k) = Z k x)
    (hmove : Tendsto (fun k => Z k y - Z k (y' k)) atTop (𝓝 0)) :
    z y = z x := by
  apply equality_of_vanishing_defect (hz x) (hz y)
  apply hmove.congr'
  filter_upwards [hexact] with k hk
  rw [hk]


/-! ## One extraction and its distribution-valued realization (§§4.4–4.6) -/

open MeasureTheory

/-- In §4.4 take A to index the union of the countable approximating families
on compact boxes. The estimate is uniform in the row, for each fixed test. -/
theorem extract_all_characteristics {A T : Type*} [Countable A]
    (test : A → T) (Z : ℕ → T → ℂ) (disk : ∀ n f, ‖Z n f‖ ≤ 1)
    (approx : ∀ f ε, 0 < ε → ∃ a, ∀ n, dist (Z n f) (Z n (test a)) < ε)
    (σ : ℕ → ℕ) (hσ : StrictMono σ) :
    ∃ (τ : ℕ → ℕ) (z : T → ℂ), StrictMono τ ∧ StrictMono (σ ∘ τ) ∧
      ∀ f, Tendsto (fun k => Z (σ (τ k)) f) atTop (𝓝 (z f)) := by
  obtain ⟨τ, z, ht, hc, hz⟩ := extract_characteristics
    (fun n a => Z n (test a)) (fun n a => disk n (test a)) σ hσ
  have he (f : T) : ∃ c, Tendsto (fun k => Z (σ (τ k)) f) atTop (𝓝 c) := by
    apply cauchySeq_tendsto_of_complete
    refine Metric.cauchySeq_iff.mpr fun ε hε => ?_
    have h : 0 < ε / 3 := by linarith
    obtain ⟨a, ha⟩ := approx f _ h
    obtain ⟨N, hN⟩ := Metric.cauchySeq_iff.mp (hz a).cauchySeq _ h
    refine ⟨N, fun m hm n hn => ?_⟩
    have mid : dist (Z (σ (τ m)) (test a)) (Z (σ (τ n)) (test a)) < ε / 3 :=
      hN m hm n hn
    change dist (Z (σ (τ m)) f) (Z (σ (τ n)) f) < ε
    exact lt_of_le_of_lt (dist_triangle4 _ (Z (σ (τ m)) (test a))
      (Z (σ (τ n)) (test a)) _) (by
        have last := ha (σ (τ n))
        rw [dist_comm] at last
        linarith [ha (σ (τ m))])
  exact ⟨τ, fun f => (he f).choose, ht, hc, fun f => (he f).choose_spec⟩

/-- Process laws use the product sigma algebra. Linearity holds almost surely
for each fixed relation, without asserting a common exceptional set for all tests. -/
structure ScalarLimit {T : Type*} [AddCommGroup T] [Module ℝ T]
    (rows : ℕ → ProbabilityMeasure (T → ℝ)) (cut : ℕ → ℕ)
    (law : ProbabilityMeasure (T → ℝ)) : Prop where
  increasing : StrictMono cut
  linear : ∀ (f g : T) (a : ℝ), ∀ᵐ X ∂(law : Measure (T → ℝ)),
    X (a • f + g) = a * X f + X g
  weak : ∀ n (f : Fin n → T) (g : BoundedContinuousFunction (Fin n → ℝ) ℝ),
    Tendsto (fun k => ∫ X, g (X ∘ f) ∂(rows (cut k) : Measure (T → ℝ))) atTop
      (𝓝 (∫ X, g (X ∘ f) ∂(law : Measure (T → ℝ))))
  integrable : ∀ n (f : Fin n → T),
    Integrable (fun X => ∏ i, X (f i)) (law : Measure (T → ℝ))
  moments : ∀ n (f : Fin n → T),
    Tendsto (fun k => ∫ X, ∏ i, X (f i) ∂(rows (cut k) : Measure (T → ℝ))) atTop
      (𝓝 (∫ X, ∏ i, X (f i) ∂(law : Measure (T → ℝ))))

/-- The extraction conclusion for the process part of §4.4. -/
def HasScalarExtraction {T : Type*} [AddCommGroup T] [Module ℝ T]
    (rows : ℕ → ProbabilityMeasure (T → ℝ)) : Prop :=
  ∀ σ : ℕ → ℕ, StrictMono σ → ∃ (τ : ℕ → ℕ) (law : ProbabilityMeasure (T → ℝ)),
    StrictMono τ ∧ ScalarLimit rows (σ ∘ τ) law

/-- In §4.6 use the sigma algebra generated by evaluations, even if the
ambient weak dual has no convenient metric. -/
@[instance_reducible] def evaluationSpace (T : Type*) [AddCommGroup T] [Module ℝ T] [TopologicalSpace T] :
    MeasurableSpace (T →L[ℝ] ℝ) :=
  MeasurableSpace.comap (fun u : T →L[ℝ] ℝ => fun f => u f)
    (inferInstance : MeasurableSpace (T → ℝ))

/-- A requested realization of the very same process on real Schwartz tests.
The pushforward fixes all evaluations jointly. No new extraction is allowed. -/
def HasTemperedRealization {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (law : ProbabilityMeasure (SchwartzMap E ℝ → ℝ)) : Prop :=
  let T := SchwartzMap E ℝ
  letI := evaluationSpace T
  ∃ μ : ProbabilityMeasure (T →L[ℝ] ℝ),
    Measure.map (fun u : T →L[ℝ] ℝ => fun f => u f) (μ : Measure (T →L[ℝ] ℝ)) =
      (law : Measure (T → ℝ))

/-- Joint target for the Schwartz version of §§4.4 and 4.6 after the cube
estimate. This proposition states the remaining theorem, without assuming it.
The row moments have a common continuous seminorm bound at each degree. -/
def ScalarRealizationTarget (d : ℕ) : Prop :=
  let T := SchwartzMap (EuclideanSpace ℝ (Fin d)) ℝ
  ∀ (rows : ℕ → ProbabilityMeasure (T → ℝ)),
    (∀ i (f g : T) (a : ℝ), ∀ᵐ X ∂(rows i : Measure (T → ℝ)), X (a • f + g) = a * X f + X g) →
    (∀ i n (f : Fin n → T), Integrable (fun X => ∏ j, X (f j)) (rows i : Measure (T → ℝ))) →
    (∀ k : ℕ, 0 < k → ∃ p : Seminorm ℝ T, Continuous p ∧ ∀ i (f : T),
      (∫ X, X f ^ (2 * k) ∂(rows i : Measure (T → ℝ))) ≤ p f ^ (2 * k)) →
    ∀ σ : ℕ → ℕ, StrictMono σ → ∃ (τ : ℕ → ℕ) (law : ProbabilityMeasure (T → ℝ)),
      StrictMono τ ∧ ScalarLimit rows (σ ∘ τ) law ∧ HasTemperedRealization law

/-- Uniqueness on the evaluation sigma algebra, with no Borel assumption
about the topology of the entire weak dual. -/
theorem evaluation_law_unique (T : Type*) [AddCommGroup T] [Module ℝ T] [TopologicalSpace T] :
    letI := evaluationSpace T
    Function.Injective (Measure.map (fun u : T →L[ℝ] ℝ => fun f => u f)) := by
  let _ := evaluationSpace T
  let e := fun u : T →L[ℝ] ℝ => fun f => u f
  have he : Measurable e := Measurable.of_comap_le le_rfl
  intro μ ν heq
  apply Measure.ext
  intro A hA
  obtain ⟨s, hs, rfl⟩ := hA
  change μ (e ⁻¹' s) = ν (e ⁻¹' s)
  rw [← Measure.map_apply he hs, ← Measure.map_apply he hs]
  exact congrArg (fun ρ : Measure (T → ℝ) => ρ s) heq

/-! ## Localizing reflection positivity (§5.1) -/

/-- For fixed F take q = conjugate(F ∘ θ) * F. The positive-time events
B n eventually agree pointwise a.e. with the reflection-invariant phase event S.
The only positivity inputs are ordinary reflected tests with B n inserted. -/
theorem localize_event {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    {θ : Ω → Ω} (pres : MeasurePreserving θ μ μ) {q : Ω → ℂ} (hq : Integrable q μ)
    {S : Set Ω} (hs : MeasurableSet S) (inv : ∀ᵐ x ∂μ, θ x ∈ S ↔ x ∈ S)
    (B : ℕ → Set Ω) (hb : ∀ n, MeasurableSet (B n))
    (approx : ∀ᵐ x ∂μ, ∀ᶠ n in atTop, x ∈ B n ↔ x ∈ S)
    (rp : ∀ n, 0 ≤ ∫ x in B n ∩ θ ⁻¹' B n, q x ∂μ) :
    0 ≤ ∫ x in S, q x ∂μ := by
  let D := fun n => B n ∩ θ ⁻¹' B n
  have hd (n) : MeasurableSet (D n) := (hb n).inter (pres.measurable (hb n))
  have ht : Tendsto (fun n => ∫ x, (D n).indicator q x ∂μ) atTop
      (𝓝 (∫ x, S.indicator q x ∂μ)) := by
    refine tendsto_integral_of_dominated_convergence (fun x => ‖q x‖)
      (fun n => (hq.indicator (hd n)).aestronglyMeasurable) hq.norm ?_ ?_
    · intro n
      refine ae_of_all _ fun x => ?_
      by_cases hx : x ∈ D n
      · rw [Set.indicator_of_mem hx]
      · rw [Set.indicator_of_notMem hx, norm_zero]; exact norm_nonneg _
    · filter_upwards [approx, pres.quasiMeasurePreserving.ae approx, inv] with x hx hy hi
      apply tendsto_const_nhds.congr'
      filter_upwards [hx, hy] with n hn hn'
      have hmem : x ∈ D n ↔ x ∈ S := by
        change (x ∈ B n ∧ θ x ∈ B n) ↔ x ∈ S
        simp only [hn, hn', hi, and_self]
      by_cases h : x ∈ S
      · rw [Set.indicator_of_mem h, Set.indicator_of_mem (hmem.mpr h)]
      · rw [Set.indicator_of_notMem h, Set.indicator_of_notMem (mt hmem.mp h)]
  rw [← integral_indicator hs]
  apply ge_of_tendsto ht
  exact Eventually.of_forall fun n => by rw [integral_indicator (hd n)]; exact rp n

open scoped symmDiff ENNReal

/-- Shift each approximating cylinder separately into positive time. Reflection
positivity is used on these cylinders, never on the target phase event itself. -/
theorem localize_invariant_event {Ω : Type*} [m : MeasurableSpace Ω]
    {μ : Measure Ω} [IsFiniteMeasure μ] {θ : Ω → Ω} (pres : MeasurePreserving θ μ μ)
    {q : Ω → ℂ} (hq : Integrable q μ)
    {C : Set (Set Ω)} (ringC : IsSetRing C) (full : Set.univ ∈ C)
    (gen : m = MeasurableSpace.generateFrom C)
    (T : ℕ → Ω → Ω) (stat : ∀ n, MeasurePreserving (T n) μ μ)
    (future : Set (Set Ω)) (shift : ∀ c ∈ C, ∃ k, T k ⁻¹' c ∈ future)
    (rp : ∀ b ∈ future, 0 ≤ ∫ x in b ∩ θ ⁻¹' b, q x ∂μ)
    {S : Set Ω} (hs : MeasurableSet S)
    (inv : ∀ᵐ x ∂μ, θ x ∈ S ↔ x ∈ S)
    (fixS : ∀ k, ∀ᵐ x ∂μ, T k x ∈ S ↔ x ∈ S) :
    0 ≤ ∫ x in S, q x ∂μ := by
  have cover : ∃ D : Set (Set Ω), D.Countable ∧ D ⊆ C ∧ μ (⋃₀ D)ᶜ = 0 :=
    ⟨{Set.univ}, Set.countable_singleton _, Set.singleton_subset_iff.mpr full, by simp⟩
  obtain ⟨δ, hδ, hsum⟩ := ENNReal.exists_pos_sum_of_countable' ENNReal.top_ne_zero ℕ
  choose A ha herr using fun n =>
    exists_measure_symmDiff_lt_of_generateFrom_isSetRing ringC cover gen hs (hδ n)
  choose k hk using fun n => shift _ (ha n)
  have hm (n) : MeasurableSet (A n) := by
    rw [gen]
    exact MeasurableSpace.measurableSet_generateFrom (ha n)
  let B := fun n => T (k n) ⁻¹' A n
  let bad := fun n => T (k n) ⁻¹' (A n ∆ S)
  have tail : (∑' n, μ (bad n)) ≠ ∞ := by
    refine ne_of_lt (lt_of_le_of_lt (tsum_le_tsum (f := fun n => μ (bad n)) (g := δ) fun n => ?_) hsum)
    change μ (T (k n) ⁻¹' (A n ∆ S)) ≤ δ n
    rw [(stat (k n)).measure_preimage
      ((hm n).symmDiff hs).nullMeasurableSet]
    exact (herr n).le
  refine localize_event pres hq hs inv B (fun n => (stat (k n)).measurable (hm n))
    ?_ (fun n => rp _ (hk n))
  filter_upwards [ae_eventually_notMem tail, ae_all_iff.mpr fixS] with x hx hx'
  filter_upwards [hx] with n hn
  change T (k n) x ∈ A n ↔ x ∈ S
  rw [← hx' (k n)]
  change T (k n) x ∉ A n ∆ S at hn
  exact ⟨fun h => Classical.byContradiction fun h' => hn (Or.inl ⟨h, h'⟩),
    fun h => Classical.byContradiction fun h' => hn (Or.inr ⟨h, h'⟩)⟩

/-- Apply after disintegration. The zero imaginary part is needed even when
the component forms were not known to be Hermitian. -/
theorem component_nonneg {V : Type*} [MeasurableSpace V] {ν : Measure V} [IsFiniteMeasure ν]
    {q : V → ℂ} (hq : Integrable q ν)
    (pos : ∀ s, MeasurableSet s → 0 ≤ ∫ v in s, q v ∂ν) :
    ∀ᵐ v ∂ν, 0 ≤ q v := by
  have hr := ae_nonneg_of_forall_setIntegral_nonneg hq.re (by
    intro s hs _
    rw [integral_re hq.integrableOn]
    exact (Complex.nonneg_iff.mp (pos s hs)).1)
  have hi := ae_eq_zero_of_forall_setIntegral_eq_of_sigmaFinite
    (f := fun v => RCLike.im (q v)) (μ := ν) (fun _ _ _ => hq.im.integrableOn) (by
      intro s hs _
      rw [integral_im hq.integrableOn]
      exact (Complex.nonneg_iff.mp (pos s hs)).2.symm)
  filter_upwards [hr, hi] with v hv hv'
  exact Complex.nonneg_iff.mpr ⟨hv, hv'.symm⟩

/-- A single full-measure set for all tests. The index A can enumerate
test tuples and coefficients from countable dense subsets. -/
theorem simultaneous_positivity {V T A : Type*} [MeasurableSpace V] [TopologicalSpace T]
    [Countable A] {ν : Measure V} [IsFiniteMeasure ν]
    (q : V → T → ℂ) (test : A → T) (dense : DenseRange test)
    (ct : ∀ᵐ v ∂ν, Continuous (q v))
    (hi : ∀ a, Integrable (fun v => q v (test a)) ν)
    (hp : ∀ a s, MeasurableSet s → 0 ≤ ∫ v in s, q v (test a) ∂ν) :
    ∀ᵐ v ∂ν, ∀ t, 0 ≤ q v t := by
  have h : ∀ᵐ v ∂ν, ∀ a, 0 ≤ q v (test a) :=
    ae_all_iff.mpr fun a => component_nonneg (hi a) (hp a)
  filter_upwards [ct, h] with v cv hv
  intro t
  exact dense.induction_on t (isClosed_le continuous_const cv) hv

/-- The phase theorem with only ordinary positive-time tests as input.
Disintegration matches the same observable before and after conditioning. -/
theorem invariant_phase_positivity {Ω V Y A : Type*} [m : MeasurableSpace Ω]
    [MeasurableSpace V] [TopologicalSpace Y] [Countable A]
    {μ : Measure Ω} {ν : Measure V} [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]
    {θ : Ω → Ω} (pres : MeasurePreserving θ μ μ)
    {C : Set (Set Ω)} (ringC : IsSetRing C) (full : Set.univ ∈ C)
    (gen : m = MeasurableSpace.generateFrom C)
    (T : ℕ → Ω → Ω) (stat : ∀ n, MeasurePreserving (T n) μ μ)
    (future : Set (Set Ω)) (shift : ∀ c ∈ C, ∃ k, T k ⁻¹' c ∈ future)
    (label : Ω → V) (law : MeasurePreserving label μ ν)
    (reflect : ∀ᵐ x ∂μ, label (θ x) = label x)
    (fixed : ∀ k, ∀ᵐ x ∂μ, label (T k x) = label x)
    (test : A → Y) (dense : DenseRange test)
    (F : A → Ω → ℂ) (Q : V → Y → ℂ) (ct : ∀ᵐ v ∂ν, Continuous (Q v))
    (hq : ∀ a, Integrable (fun x => star (F a (θ x)) * F a x) μ)
    (rp : ∀ a, ∀ b ∈ future, 0 ≤ ∫ x in b ∩ θ ⁻¹' b, star (F a (θ x)) * F a x ∂μ)
    (hi : ∀ a, Integrable (fun v => Q v (test a)) ν)
    (dis : ∀ a E, MeasurableSet E → (∫ v in E, Q v (test a) ∂ν) =
      ∫ x in label ⁻¹' E, star (F a (θ x)) * F a x ∂μ) :
    ∀ᵐ v ∂ν, ∀ t, 0 ≤ Q v t := by
  refine simultaneous_positivity Q test dense ct hi ?_
  intro a E hE
  rw [dis a E hE]
  refine localize_invariant_event pres (hq a) ringC full gen T stat future shift
    (rp a) (law.measurable hE) ?_ ?_
  · filter_upwards [reflect] with x hx
    simp only [Set.mem_preimage, hx]
  · intro k
    filter_upwards [fixed k] with x hx
    simp only [Set.mem_preimage, hx]

/-! ## Cyclic comparison (§6.1) -/

/-- P is the common space of formal word sums. Null vectors are allowed on
both sides. The image is exactly the closed cyclic subspace of the tested words. -/
theorem cyclic_comparison {P H G : Type*} [AddCommGroup P] [Module ℂ P]
    [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    [NormedAddCommGroup G] [InnerProductSpace ℂ G] [CompleteSpace G]
    (a : P →ₗ[ℂ] H) (b : P →ₗ[ℂ] G) (dense : DenseRange a)
    (gram : ∀ u v, inner ℂ (b u) (b v) = inner ℂ (a u) (a v)) :
    ∃! U : H →ₗᵢ[ℂ] G, (∀ p, U (a p) = b p) ∧ Set.range U = closure (Set.range b) := by
  have hn (p : P) : ‖b p‖ = ‖a p‖ := by
    have e := congrArg RCLike.re (gram p p)
    rw [inner_self_eq_norm_sq, inner_self_eq_norm_sq] at e
    nlinarith [norm_nonneg (b p), norm_nonneg (a p)]
  let U := b.extendOfIsometry dense hn
  have hu : ∀ p, U (a p) = b p := b.extendOfIsometry_eq dense hn
  refine ⟨U, ⟨hu, ?_⟩, ?_⟩
  · refine Set.Subset.antisymm ?_ (closure_minimal ?_ U.isometry.isClosedEmbedding.isClosed_range)
    · have h := U.continuous.range_subset_closure_image_dense dense
      apply h.trans
      apply closure_mono
      rintro _ ⟨_, ⟨p, rfl⟩, rfl⟩
      exact ⟨p, (hu p).symm⟩
    · rintro _ ⟨p, rfl⟩
      exact ⟨a p, hu p⟩
  · intro V hv
    exact DFunLike.ext' (dense.equalizer V.continuous U.continuous
      (funext fun p => (hv.1 p).trans (hu p).symm))

/-! ## Conditional decay transfer (§8.3) -/

/-- G n β packages a finite lattice graph and its admissible edge weights.
The estimate is an explicit premise. This lemma only passes it through an
exhaustion on which a given pair of sites eventually lies in the boxes. -/
theorem spin_bound_of_finite_graph_estimate
    {G : ℕ → ℝ → Type*} {V : ∀ n β, G n β → Type*}
    (C d : ∀ n β (g : G n β), V n β g → V n β g → ℝ)
    (finiteBound : ∀ n, 3 ≤ n → ∀ β, 0 < β → ∃ A m : ℝ, 0 < m ∧
      ∀ g x y, 0 ≤ C n β g x y ∧ C n β g x y ≤ A * Real.exp (-m * d n β g x y))
    (n : ℕ) (hn : 3 ≤ n) (β : ℝ) (hβ : 0 < β) :
    ∃ A m : ℝ, 0 < m ∧ ∀ (r c : ℝ) (u : ℕ → ℝ),
      (∀ᶠ k in atTop, ∃ g x y, u k = C n β g x y ∧ d n β g x y = r) →
      Tendsto u atTop (𝓝 c) → 0 ≤ c ∧ c ≤ A * Real.exp (-m * r) := by
  obtain ⟨A, m, hm, h⟩ := finiteBound n hn β hβ
  refine ⟨A, m, hm, ?_⟩
  intro r c u hu hc
  have hb : ∀ᶠ k in atTop, 0 ≤ u k ∧ u k ≤ A * Real.exp (-m * r) := by
    filter_upwards [hu] with k hk
    obtain ⟨g, x, y, heq, hd⟩ := hk
    rw [heq, ← hd]
    exact h g x y
  exact ⟨ge_of_tendsto hc (hb.mono fun _ b => b.1), le_of_tendsto hc (hb.mono fun _ b => b.2)⟩

/-! ## Layer 4. The finite-row extraction problem (§§4.4–4.6) -/

abbrev Point (d : ℕ) := EuclideanSpace ℝ (Fin d)
abbrev Test (d : ℕ) := SchwartzMap (Point d) ℝ
abbrev Joint (d n : ℕ) := SchwartzMap (EuclideanSpace ℝ (Fin n × Fin d)) ℝ
abbrev FieldLaw (d : ℕ) := ProbabilityMeasure (Test d → ℝ)

/-- A finite atomic row. Sites with zero weight are allowed. -/
structure Row (d : ℕ) (I : Type) [Fintype I] where
  site : I → Point d
  weight : I → ℝ
  nonneg : ∀ i, 0 ≤ weight i
  spins : ProbabilityMeasure (I → ℝ)

namespace Row
variable {d : ℕ} {I : Type} [Fintype I]

def smear (r : Row d I) (φ : I → ℝ) (f : Test d) : ℝ :=
  ∑ i, r.weight i * f (r.site i) * φ i

def moment (r : Row d I) {n : ℕ} (x : Fin n → I) : ℝ :=
  ∫ φ, ∏ i, φ (x i) ∂(r.spins : Measure (I → ℝ))

def two (r : Row d I) (i j : I) : ℝ :=
  ∫ φ, φ i * φ j ∂(r.spins : Measure (I → ℝ))

open scoped Classical in
def cubeMass (r : Row d I) (b : Fin d → ℤ) : ℝ :=
  let Q := Finset.univ.filter fun i => ∀ a, (b a : ℝ) ≤ r.site i a ∧ r.site i a < b a + 1
  ∑ i ∈ Q, ∑ j ∈ Q, r.weight i * r.weight j * r.two i j

/-- Pair positions as in ConstructiveFieldTheoryPhi4 §3.5. Even when sites repeat,
each pair of positions contributes once, at its smaller end. -/
def wickSum (r : Row d I) {n : ℕ} (x : Fin n → I) : ℝ :=
  ∑ π : TauCeti.PerfectMatching (Fin n),
    ∏ i ∈ Finset.univ.filter (fun i ↦ i < π.1 i), r.two (x i) (x (π.1 i))

structure Estimates (r : Row d I) (D : ℝ) : Prop where
  even : Measure.map (fun φ : I → ℝ => -φ) (r.spins : Measure (I → ℝ)) = r.spins
  finite : ∀ n (x : Fin n → I), Integrable (fun φ => ∏ i, φ (x i)) (r.spins : Measure (I → ℝ))
  bounds : ∀ n (x : Fin (2 * n) → I), 0 ≤ r.moment x ∧ r.moment x ≤ r.wickSum x
  cubes : ∀ b, r.cubeMass b ≤ D

def joint (r : Row d I) (n : ℕ) (h : Joint d n) : ℝ :=
  ∑ x : Fin n → I, (∏ i, r.weight (x i)) * r.moment x *
    h (WithLp.toLp 2 fun p => r.site (x p.1) p.2)

end Row

/-- The same extraction serves all joint tests and all product identities.
The joint maps are real here. Complexification is by linear extension. -/
structure JointLimit {d : ℕ} {I : ℕ → Type} [∀ k, Fintype (I k)]
    (r : ∀ k, Row d (I k)) (cut : ℕ → ℕ) (law : FieldLaw d)
    (S : ∀ n, Joint d n →L[ℝ] ℝ) : Prop where
  converge : ∀ n h, Tendsto (fun k => (r (cut k)).joint n h) atTop (𝓝 (S n h))
  product : ∀ n (f : Fin n → Test d) (h : Joint d n),
    (∀ x, h x = ∏ i, f i (WithLp.toLp 2 fun a => x (i, a))) →
    S n h = ∫ X, ∏ i, X (f i) ∂(law : Measure (Test d → ℝ))

/-- Target, not an axiom. The empirical laws have to be exactly the pushforwards
of the spin measures. The infinite-row extension uses the tail estimates in §4.4. -/
def CubeExtractionTarget (d : ℕ) : Prop :=
  0 < d → ∀ (I : ℕ → Type) [∀ k, Fintype (I k)] (r : ∀ k, Row d (I k))
    (rows : ℕ → FieldLaw d) (D : ℝ), 0 ≤ D →
    (∀ k, (r k).Estimates D) →
    (∀ k, Measure.map (r k).smear ((r k).spins : Measure (I k → ℝ)) = rows k) →
    ∀ σ : ℕ → ℕ, StrictMono σ →
      ∃ (τ : ℕ → ℕ) (law : FieldLaw d) (S : ∀ n, Joint d n →L[ℝ] ℝ),
        StrictMono τ ∧ ScalarLimit rows (σ ∘ τ) law ∧
        HasTemperedRealization law ∧ JointLimit r (σ ∘ τ) law S

/-- The last finite-sum step of the periodic estimate. Here w is the cell volume
and the row bound follows by discarding nonnegative terms outside the cube. -/
theorem periodic_cube_bound {I : Type*} (Q : Finset I) (K : I → I → ℝ)
    {w M B : ℝ} (hw : 0 ≤ w) (hM : 0 ≤ M) (size : Q.card * w ≤ B)
    (row : ∀ i ∈ Q, w * (∑ j ∈ Q, K i j) ≤ M) :
    (∑ i ∈ Q, ∑ j ∈ Q, w * w * K i j) ≤ B * M := by
  calc
    _ ≤ ∑ _i ∈ Q, w * M := by
      apply Finset.sum_le_sum
      intro i hi
      rw [← Finset.mul_sum, mul_assoc]
      exact mul_le_mul_of_nonneg_left (row i hi) hw
    _ = (Q.card : ℝ) * w * M := by rw [Finset.sum_const, nsmul_eq_mul, mul_assoc]
    _ ≤ _ := mul_le_mul_of_nonneg_right size hM

/-! ## Layer 5. From almost every phase to every phase (§5.1) -/

/-- Full support belongs to the phase measure, continuity to each tested form. -/
theorem all_phases {V Y : Type*} [TopologicalSpace V] [MeasurableSpace V]
    {ν : Measure V} [ν.IsOpenPosMeasure] (Q : V → Y → ℂ)
    (ct : ∀ y, Continuous (fun v => Q v y)) (pos : ∀ᵐ v ∂ν, ∀ y, 0 ≤ Q v y) :
    ∀ v y, 0 ≤ Q v y := by
  intro v y
  have hd := Measure.dense_of_ae pos
  exact closure_minimal (s := {w | ∀ t, 0 ≤ Q w t}) (fun w hw => hw y)
    (isClosed_le continuous_const (ct y)) (hd v)

end TauCetiRoadmap.ConstructiveQuantumFieldTheory
