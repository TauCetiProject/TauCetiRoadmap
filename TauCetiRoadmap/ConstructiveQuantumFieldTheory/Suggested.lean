/-
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.MeasureTheory.Measure.OpenPos
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.Algebra.Module.Spaces.WeakDual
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
# Constructive quantum field theory and continuum limits: target signatures

The roadmap is `README.md`. These are suggested forms of the headline theorems
against the pinned libraries, never an exhaustive checklist. The extraction, realization
and clustering theorems marked `sorry` are goals. The proofs in this file use none
of those goals.

The finite and locally finite statements use real Schwartz tests. Section 4.4
also identifies the compact continuous marginals in the scalar supplier's
test-indexed random field. The ordered Ising limit in §4.5 and the Gaussian
identification in §8.1 require its infinite-volume state, rescaled field,
reachability scheme and Green covariance. Those carriers are roadmap targets.
The Gibbs limit in §8.3 needs the general-spin supplier's specification
for bounded potentials and the induced free-box laws. The decay transfer
is stated for the actual spin pair on weakly convergent extensions.
The continuation comparison in §6.2 uses the relativistic supplier's
vacuum systems, common polynomial domains and continuation maps.
-/

@[expose] public section
noncomputable section
open Filter Topology MeasureTheory
open scoped ComplexOrder

namespace TauCetiRoadmap.ConstructiveQuantumFieldTheory

universe u v w x y z

/-! ## Layer 1: Fields, tests and admissible transports -/

variable {X : Type*}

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

/-- A positive-time word retains both the length and the test at that length. -/
abbrev PositiveWord (F : Type*) (P : ℕ → Type*) := Σ n, (Fin n → F) × P n

/-- The adjoint reverses the first word. The two words can have different lengths. -/
def reflectedKernel {F : Type*} {P T : ℕ → Type*} (J : F → F)
    (B : ∀ n m, P n → P m → T (n + m))
    (S : ∀ n, (Fin n → F) → T n → ℂ) (a b : PositiveWord F P) : ℂ :=
  S (a.1 + b.1) (Fin.append (fun i => J (a.2.1 (Fin.rev i))) b.2.1)
    (B a.1 b.1 a.2.2 b.2.2)

/-- On the positive-time domains, intertwining the label adjoints and the
reflected products makes an arity-wise transport preserve every Gram entry. -/
def TestTransport.reflected {F G : Type*} {T U P Q : ℕ → Type*}
    [∀ n, AddCommGroup (T n)] [∀ n, Module ℂ (T n)] [∀ n, TopologicalSpace (T n)]
    [∀ n, AddCommGroup (U n)] [∀ n, Module ℂ (U n)] [∀ n, TopologicalSpace (U n)]
    {φ : F → G} {S : ∀ n, (Fin n → F) → T n → ℂ}
    {S' : ∀ n, (Fin n → G) → U n → ℂ} (t : TestTransport φ S S')
    {J : F → F} {J' : G → G} (adj : ∀ v, φ (J v) = J' (φ v))
    {B : ∀ n m, P n → P m → T (n + m)} {B' : ∀ n m, Q n → Q m → U (n + m)}
    (u : ∀ n, P n → Q n)
    (product : ∀ n m f g, t.tests (n + m) (B n m f g) = B' n m (u n f) (u m g)) :
    PairingMap (reflectedKernel J B S) (reflectedKernel J' B' S') where
  onWords a := ⟨a.1, φ ∘ a.2.1, u a.1 a.2.2⟩
  agrees := by
    rintro ⟨n, v, f⟩ ⟨m, w, g⟩
    change S (n + m) (Fin.append (fun i => J (v (Fin.rev i))) w) (B n m f g) =
      S' (n + m) (Fin.append (fun i => J' (φ (v (Fin.rev i)))) (φ ∘ w)) (B' n m (u n f) (u m g))
    rw [t.pairing, product]
    congr 1
    funext i
    refine Fin.addCases (fun j => ?_) (fun j => ?_) i
    · simp only [Function.comp_apply, Fin.append_left, adj]
    · simp only [Function.comp_apply, Fin.append_right]

/-! ## Layer 3: Estimates used by the transfer theorems -/

variable {ι : Type*} {Y : Type*} {K : X → X → ℂ} {L : Y → Y → ℂ}

/-- The complex order enforces zero imaginary part as well as the real inequality. -/
def GramPositive (K : X → X → ℂ) : Prop :=
  ∀ (n : ℕ) (a : Fin n → X) (c : Fin n → ℂ),
    0 ≤ ∑ i, ∑ j, star (c i) * K (a i) (a j) * c j

/-- Pull back positivity along a map preserving all mixed Gram entries. -/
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

/-- Entrywise errors tending to zero preserve the full limiting Gram inequality. -/
theorem gramPositive_of_comparison {l : Filter ι} [l.NeBot] {F G : ι → X → X → ℂ}
    (pos : ∀ᶠ r in l, GramPositive (G r))
    (conv : ∀ a b, Tendsto (fun r => F r a b) l (𝓝 (K a b)))
    (err : ∀ a b, Tendsto (fun r => G r a b - F r a b) l (𝓝 0)) :
    GramPositive K := by
  apply gramPositive_limit pos
  intro a b
  simpa only [sub_add_cancel, zero_add] using (err a b).add (conv a b)

/-! ## Layer 4: Existence and identification of limits -/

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

/-- The cylinder σ-algebra on the weak dual, local to this roadmap.
Use it explicitly, leaving the choice of a global Borel structure open. -/
@[instance_reducible] def WeakDual.cylinderMeasurableSpace (𝕜 E : Type*) [CommSemiring 𝕜]
    [TopologicalSpace 𝕜] [ContinuousAdd 𝕜] [ContinuousConstSMul 𝕜 𝕜]
    [AddCommMonoid E] [Module 𝕜 E] [TopologicalSpace E] [MeasurableSpace 𝕜] :
    MeasurableSpace (WeakDual 𝕜 E) :=
  MeasurableSpace.comap (fun u : WeakDual 𝕜 E => fun f => u f)
    (inferInstance : MeasurableSpace (E → 𝕜))

/-- A requested realization of the very same process on real Schwartz tests.
The pushforward fixes all evaluations jointly. No new extraction is allowed. -/
def HasTemperedRealization {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (law : ProbabilityMeasure (SchwartzMap E ℝ → ℝ)) : Prop :=
  let T := SchwartzMap E ℝ
  letI := WeakDual.cylinderMeasurableSpace ℝ T
  ∃ μ : ProbabilityMeasure (WeakDual ℝ T),
    Measure.map (fun u : WeakDual ℝ T => fun f => u f) (μ : Measure (WeakDual ℝ T)) =
      (law : Measure (T → ℝ))

/-- Uniqueness on the evaluation sigma algebra, with no Borel assumption
about the topology of the entire weak dual. -/
theorem evaluation_law_unique (T : Type*) [AddCommGroup T] [Module ℝ T] [TopologicalSpace T] :
    letI := WeakDual.cylinderMeasurableSpace ℝ T
    Function.Injective (Measure.map (fun u : WeakDual ℝ T => fun f => u f)) := by
  let _ := WeakDual.cylinderMeasurableSpace ℝ T
  let e := fun u : WeakDual ℝ T => fun f => u f
  have he : Measurable e := Measurable.of_comap_le le_rfl
  intro μ ν heq
  apply Measure.ext
  intro A hA
  obtain ⟨s, hs, rfl⟩ := hA
  change μ (e ⁻¹' s) = ν (e ⁻¹' s)
  rw [← Measure.map_apply he hs, ← Measure.map_apply he hs]
  exact congrArg (fun ρ : Measure (T → ℝ) => ρ s) heq

/-- Physical Euclidean space with its Hilbert norm. -/
abbrev Point (d : ℕ) := EuclideanSpace ℝ (Fin d)

/-- Real one-point Schwartz tests. -/
abbrev Test (d : ℕ) := SchwartzMap (Point d) ℝ

/-- Joint Schwartz tests in flattened coordinates. -/
abbrev Joint (d n : ℕ) := SchwartzMap (EuclideanSpace ℝ (Fin n × Fin d)) ℝ

/-- The simultaneous law of all real Schwartz evaluations. -/
abbrev FieldLaw (d : ℕ) := ProbabilityMeasure (Test d → ℝ)

/-- An atomic row. Sites with zero weight are allowed. -/
structure Row (d : ℕ) (I : Type) where
  site : I → Point d
  weight : I → ℝ
  nonneg : ∀ i, 0 ≤ weight i
  spins : ProbabilityMeasure (I → ℝ)

namespace Row
variable {d : ℕ} {I : Type}

/-- The measured variable for a finite row. -/
def smear [Fintype I] (r : Row d I) (φ : I → ℝ) (f : Test d) : ℝ :=
  ∑ i, r.weight i * f (r.site i) * φ i

/-- Mixed moments of spin coordinates, allowing repetitions. -/
def moment (r : Row d I) {n : ℕ} (x : Fin n → I) : ℝ :=
  ∫ φ, ∏ i, φ (x i) ∂(r.spins : Measure (I → ℝ))

/-- The raw two-point function before multiplication by site weights. -/
def two (r : Row d I) (i j : I) : ℝ :=
  ∫ φ, φ i * φ j ∂(r.spins : Measure (I → ℝ))

open scoped Classical in
/-- Weighted second moment in the half-open cube based at b. -/
def cubeMass [Fintype I] (r : Row d I) (b : Fin d → ℤ) : ℝ :=
  let Q := Finset.univ.filter fun i => ∀ a, (b a : ℝ) ≤ r.site i a ∧ r.site i a < b a + 1
  ∑ i ∈ Q, ∑ j ∈ Q, r.weight i * r.weight j * r.two i j

/-- Pair positions as in ConstructiveFieldTheoryPhi4 §3.5. Even when sites repeat,
each pair of positions contributes once, at its smaller end. -/
def wickSum (r : Row d I) {n : ℕ} (x : Fin n → I) : ℝ :=
  ∑ π : TauCeti.PerfectMatching (Fin n),
    ∏ i ∈ Finset.univ.filter (fun i ↦ i < π.1 i), r.two (x i) (x (π.1 i))

/-- Pairing domination and a common bound on the second moment of each cube. -/
structure Estimates [Fintype I] (r : Row d I) (D : ℝ) : Prop where
  even : Measure.map (fun φ : I → ℝ => -φ) (r.spins : Measure (I → ℝ)) = r.spins
  finite : ∀ n (x : Fin n → I), Integrable (fun φ => ∏ i, φ (x i)) (r.spins : Measure (I → ℝ))
  bounds : ∀ n (x : Fin (2 * n) → I), 0 ≤ r.moment x ∧ r.moment x ≤ r.wickSum x
  cubes : ∀ b, r.cubeMass b ≤ D

/-- The ordered sum over all tuples, including coincidences. -/
def joint [Fintype I] (r : Row d I) (n : ℕ) (h : Joint d n) : ℝ :=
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

/-- The finite-row extraction and realization use the same cut and the
same law in the weak, moment and joint-test conclusions. -/
theorem cube_extraction (d : ℕ) :
  0 < d → ∀ (I : ℕ → Type) [∀ k, Fintype (I k)] (r : ∀ k, Row d (I k))
    (rows : ℕ → FieldLaw d) (D : ℝ), 0 ≤ D →
    (∀ k, (r k).Estimates D) →
    (∀ k, Measure.map (r k).smear ((r k).spins : Measure (I k → ℝ)) = rows k) →
    ∀ σ : ℕ → ℕ, StrictMono σ →
      ∃ (τ : ℕ → ℕ) (law : FieldLaw d) (S : ∀ n, Joint d n →L[ℝ] ℝ),
        StrictMono τ ∧ ScalarLimit rows (σ ∘ τ) law ∧
        HasTemperedRealization law ∧ JointLimit r (σ ∘ τ) law S := by
  sorry

namespace Row
variable {d : ℕ} {I : Type}

/-- The marginal on a finite set of sites, with the original physical weights. -/
def restrict (r : Row d I) (s : Finset I) : Row d s where
  site i := r.site i
  weight i := r.weight i
  nonneg i := r.nonneg i
  spins := r.spins.map fun φ i => φ i

/-- The infinite-row observable is an actual limit in every positive integral
moment norm. Integrability is explicit because the Bochner integral is total. -/
def HasSmearing (r : Row d I) (X : (I → ℝ) → Test d → ℝ) : Prop :=
  Measurable X ∧ ∀ (f : Test d) (q : ℕ), 0 < q →
    Integrable (fun φ => |X φ f| ^ q) (r.spins : Measure (I → ℝ)) ∧
    Tendsto (fun s : Finset I => ∫ φ,
      |X φ f - (r.restrict s).smear (fun i => φ i) f| ^ q ∂(r.spins : Measure (I → ℝ)))
      atTop (𝓝 0)

end Row

/-- With locally finite sites, construct the smearings and the joint sums.
The truncation limit is taken at each row before the common extraction. -/
theorem locally_finite_extraction (d : ℕ) (hd : 0 < d) (I : ℕ → Type)
    (r : ∀ k, Row d (I k)) (D : ℝ) (hD : 0 ≤ D)
    (loc : ∀ k (K : Set (Point d)), IsCompact K → ((r k).site ⁻¹' K).Finite)
    (est : ∀ k (s : Finset (I k)), ((r k).restrict s).Estimates D)
    (σ : ℕ → ℕ) (hσ : StrictMono σ) :
    ∃ (X : ∀ k, (I k → ℝ) → Test d → ℝ) (τ : ℕ → ℕ) (law : FieldLaw d)
      (S : ∀ n, Joint d n →L[ℝ] ℝ) (J : ℕ → ∀ n, Joint d n → ℝ),
      (∀ k, (r k).HasSmearing (X k)) ∧
      (∀ k n h, Tendsto (fun s : Finset (I k) => ((r k).restrict s).joint n h)
        atTop (𝓝 (J k n h))) ∧
      StrictMono τ ∧ ScalarLimit (fun k => (r k).spins.map (X k)) (σ ∘ τ) law ∧
      HasTemperedRealization law ∧
      (∀ n h, Tendsto (fun j => J (σ (τ j)) n h) atTop (𝓝 (S n h))) ∧
      ∀ n (f : Fin n → Test d) (h : Joint d n),
        (∀ x, h x = ∏ i, f i (WithLp.toLp 2 fun a => x (i, a))) →
        S n h = ∫ X, ∏ i, X (f i) ∂(law : Measure (Test d → ℝ)) := by
  sorry

/-- Extraction and realization from continuous seminorm bounds alone.
The second-moment seminorm may involve derivatives of the test. -/
theorem scalar_realization (d : ℕ) (hd : 0 < d) :
  let T := SchwartzMap (EuclideanSpace ℝ (Fin d)) ℝ
  ∀ (rows : ℕ → ProbabilityMeasure (T → ℝ)),
    (∀ i (f g : T) (a : ℝ), ∀ᵐ X ∂(rows i : Measure (T → ℝ)), X (a • f + g) = a * X f + X g) →
    (∀ i n (f : Fin n → T), Integrable (fun X => ∏ j, X (f j)) (rows i : Measure (T → ℝ))) →
    (∀ k : ℕ, 0 < k → ∃ p : Seminorm ℝ T, Continuous p ∧ ∀ i (f : T),
      (∫ X, X f ^ (2 * k) ∂(rows i : Measure (T → ℝ))) ≤ p f ^ (2 * k)) →
    ∀ σ : ℕ → ℕ, StrictMono σ → ∃ (τ : ℕ → ℕ) (law : ProbabilityMeasure (T → ℝ)),
      StrictMono τ ∧ ScalarLimit rows (σ ∘ τ) law ∧ HasTemperedRealization law := by
  sorry

/-! ## Layer 5: States and infrared properties -/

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

/-- Full support belongs to the phase measure, continuity to each tested form. -/
theorem all_phases {V Y : Type*} [TopologicalSpace V] [MeasurableSpace V]
    {ν : Measure V} [ν.IsOpenPosMeasure] (Q : V → Y → ℂ)
    (ct : ∀ y, Continuous (fun v => Q v y)) (pos : ∀ᵐ v ∂ν, ∀ y, 0 ≤ Q v y) :
    ∀ v y, 0 ≤ Q v y := by
  intro v y
  have hd := Measure.dense_of_ae pos
  exact closure_minimal (s := {w | ∀ t, 0 ≤ Q w t}) (fun w hw => hw y)
    (isClosed_le continuous_const (ct y)) (hd v)

/-- Smooth compact tests are exactly the compactly supported Schwartz functions. -/
abbrev LocalTest (d : ℕ) := {f : Test d // HasCompactSupport (fun x => f x)}

/-- Association on the actual finite spin laws, followed by convergence of
finite-dimensional laws and second moments, upgrades two-point decay to
mixing on the σ-algebra generated by the compact test measurements. -/
theorem clustering_of_two_point_decay {d : ℕ} (hd : 0 < d)
    {I : ℕ → Type} [∀ k, Fintype (I k)] (r : ∀ k, Row d (I k))
    (μ : Measure (LocalTest d → ℝ)) [IsProbabilityMeasure μ]
    (τ : Point d → LocalTest d → LocalTest d)
    (shift : ∀ v f x, (τ v f).1 x = f.1 (x - v))
    (stat : ∀ v, MeasurePreserving (fun X => X ∘ τ v) μ μ)
    (assoc : ∀ k (F G : (I k → ℝ) → ℝ), Monotone F → Monotone G →
      MemLp F 2 (r k).spins → MemLp G 2 (r k).spins →
      (∫ φ, F φ ∂(r k).spins) * (∫ φ, G φ ∂(r k).spins) ≤ ∫ φ, F φ * G φ ∂(r k).spins)
    (sq : ∀ k i, MemLp (fun φ : I k → ℝ => φ i) 2 (r k).spins)
    (sqLim : ∀ f, MemLp (fun X => X f) 2 μ)
    (weak : ∀ n (f : Fin n → LocalTest d) (g : BoundedContinuousFunction (Fin n → ℝ) ℝ),
      Tendsto (fun k => ∫ φ, g (fun j => (r k).smear φ (f j).1) ∂(r k).spins) atTop
        (𝓝 (∫ X, g (X ∘ f) ∂μ)))
    (second : ∀ f g : LocalTest d,
      Tendsto (fun k => ∫ φ, (r k).smear φ f.1 * (r k).smear φ g.1 ∂(r k).spins)
        atTop (𝓝 (∫ X, X f * X g ∂μ)))
    (decay : ∀ f g : LocalTest d, (∀ x, 0 ≤ f.1 x) → (∀ x, 0 ≤ g.1 x) →
      Tendsto (fun v => ∫ X, X f * X (τ v g) ∂μ) (cocompact (Point d))
        (𝓝 ((∫ X, X f ∂μ) * ∫ X, X g ∂μ))) :
    ∀ F G : (LocalTest d → ℝ) → ℝ, MemLp F 2 μ → MemLp G 2 μ →
      Tendsto (fun v => ∫ X, F X * G (X ∘ τ v) ∂μ) (cocompact (Point d))
        (𝓝 ((∫ X, F X ∂μ) * ∫ X, G X ∂μ)) := by
  sorry

/-! ## Layer 6: Identification of realized fields -/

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

/-! ## Layer 7: Identities and comparisons of measured limits -/

/-- A uniform inverse estimate on finitely many probes controls the coefficients
of the anomaly-subtracted Ward defect, hence the defect on every spectator. -/
theorem ward_limit {l : Filter ι} [l.NeBot] {k : ℕ} (probe : Fin k → X)
    (R e : ι → X → ℂ) (b : ι → Fin k → ℂ) (B : ι → Fin k → X → ℂ)
    (split : ∀ i f, R i f = (∑ a, b i a * B i a f) + e i f)
    (err : ∀ f, Tendsto (fun i => e i f) l (𝓝 0))
    (bounded : ∀ f, ∃ M : ℝ, ∀ᶠ i in l, ∀ a, ‖B i a f‖ ≤ M)
    (K : ℝ) (inv : ∀ᶠ i in l, ∀ c : Fin k → ℂ,
      ‖c‖ ≤ K * ‖fun j => ∑ a, c a * B i a (probe j)‖)
    (probed : ∀ j, Tendsto (fun i => R i (probe j)) l (𝓝 0)) :
    Tendsto b l (𝓝 0) ∧ ∀ f, Tendsto (fun i => R i f) l (𝓝 0) := by
  have hp : Tendsto (fun i j => ∑ a, b i a * B i a (probe j)) l (𝓝 0) := by
    apply tendsto_pi_nhds.mpr
    intro j
    simpa only [split, add_sub_cancel_right, sub_zero, Pi.zero_apply] using
      (probed j).sub (err (probe j))
  have hb : Tendsto b l (𝓝 0) := by
    apply tendsto_zero_iff_norm_tendsto_zero.mpr
    apply squeeze_zero' (Eventually.of_forall fun i => norm_nonneg (b i)) (inv.mono fun i h => h (b i))
    simpa only [norm_zero, mul_zero] using hp.norm.const_mul K
  refine ⟨hb, fun f => ?_⟩
  obtain ⟨M, hM⟩ := bounded f
  have hsum : Tendsto (fun i => ∑ a, b i a * B i a f) l (𝓝 0) := by
    suffices Tendsto (fun i => ∑ a, b i a * B i a f) l (𝓝 (∑ _ : Fin k, (0 : ℂ))) by
      simpa only [Finset.sum_const_zero] using this
    apply tendsto_finsetSum
    intro a _
    apply tendsto_zero_iff_norm_tendsto_zero.mpr
    refine squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) ?_ ?_
      (g := fun i => ‖b i a‖ * M)
    · filter_upwards [hM] with i hi
      rw [norm_mul]
      exact mul_le_mul_of_nonneg_left (hi a) (norm_nonneg _)
    · simpa only [Pi.zero_apply, norm_zero, zero_mul] using (tendsto_pi_nhds.mp hb a).norm.mul_const M
  simpa only [split, add_zero] using hsum.add (err f)

/-- A single cutoff estimate yields the same remainder at every tested
limit. The extraction depends on the coupling, and is shared across tests. -/
theorem remainder_limit {l : Filter ι} [l.NeBot] {N : ℕ}
    {T : Type*} [AddCommGroup T] [Module ℝ T] [TopologicalSpace T]
    (S : ι → ℝ → T → ℂ) (c : ι → Fin (N + 1) → T → ℂ)
    (b : Fin (N + 1) → T → ℂ) (q : Seminorm ℝ T) (_hq : Continuous q)
    (C g₀ : ℝ) (_hC : 0 ≤ C) (_hg₀ : 0 < g₀)
    (hc : ∀ k f, Tendsto (fun i => c i k f) l (𝓝 (b k f)))
    (h : ∀ᶠ i in l, ∀ g ∈ Set.Icc 0 g₀, ∀ f,
      ‖S i g f - ∑ k, c i k f * (g : ℂ) ^ k.val‖ ≤ C * q f * g ^ (N + 1))
    {κ : Type*} {L : Filter κ} [L.NeBot] (g : ℝ) (hg : g ∈ Set.Icc 0 g₀)
    (cut : κ → ι) (hcut : Tendsto cut L l) (s : T → ℂ)
    (hs : ∀ f, Tendsto (fun j => S (cut j) g f) L (𝓝 (s f))) :
    ∀ f, ‖s f - ∑ k, b k f * (g : ℂ) ^ k.val‖ ≤ C * q f * g ^ (N + 1) := by
  intro f
  have hp : Tendsto (fun j => ∑ k, c (cut j) k f * (g : ℂ) ^ k.val) L
      (𝓝 (∑ k, b k f * (g : ℂ) ^ k.val)) := by
    apply tendsto_finsetSum
    intro k _
    exact ((hc k f).comp hcut).mul tendsto_const_nhds
  exact le_of_tendsto ((hs f).sub hp).norm ((hcut.eventually h).mono fun _ hi => hi g hg f)


/-! ## Layer 8: Concrete applications -/

/-- A configuration on the square lattice with spins of Euclidean norm one. -/
abbrev SpinConfig (n : ℕ) := (Fin 2 → ℤ) → ↥(Metric.sphere (0 : Point n) 1)

/-- The local observable in the finite-graph estimate, on the full product
after extending each finite configuration by its prescribed exterior spin. -/
def spinPair {n : ℕ} (x y : Fin 2 → ℤ) : BoundedContinuousFunction (SpinConfig n) ℝ where
  toFun σ := inner ℝ (σ x).val (σ y).val
  continuous_toFun := by
    have ev (a : Fin 2 → ℤ) : Continuous (fun σ : SpinConfig n => (σ a).val) :=
      continuous_subtypeVal.comp (continuous_apply a)
    exact (ev x).inner (ev y)
  map_bounded' := by
    have aux (σ : SpinConfig n) : ‖inner ℝ (σ x).val (σ y).val‖ ≤ 1 := by
      have unit (i) : ‖(σ i).val‖ = 1 := by
        simpa only [Metric.mem_sphere, dist_zero_right] using (σ i).property
      simpa only [unit, mul_one] using norm_inner_le_norm (𝕜 := ℝ) (σ x).val (σ y).val
    refine ⟨2, fun σ τ => ?_⟩
    rw [dist_eq_norm]
    exact (norm_sub_le ..).trans (by linarith only [aux σ, aux τ])

/-- If the same exponential estimate holds in each finite box containing
the pair, it survives weak convergence of the extended spin laws. -/
theorem spin_bound_of_finite_graph_estimate {n : ℕ}
    [MeasurableSpace (SpinConfig n)] [BorelSpace (SpinConfig n)]
    (A m : ℝ) (_hm : 0 < m) (box : ℕ → Finset (Fin 2 → ℤ))
    (exhaust : ∀ x, ∀ᶠ k in atTop, x ∈ box k)
    (ν : ℕ → ProbabilityMeasure (SpinConfig n)) (μ : ProbabilityMeasure (SpinConfig n))
    (weak : Tendsto ν atTop (𝓝 μ))
    (bound : ∀ k, ∀ x ∈ box k, ∀ y ∈ box k,
      (∫ σ, spinPair (n := n) x y σ ∂(ν k : Measure (SpinConfig n))) ∈ Set.Icc (0 : ℝ)
        (A * Real.exp (-m * ‖(WithLp.toLp 2 fun j => (x j : ℝ) - (y j : ℝ) : Point 2)‖))) :
    ∀ x y, (∫ σ, spinPair (n := n) x y σ ∂(μ : Measure (SpinConfig n))) ∈ Set.Icc (0 : ℝ)
      (A * Real.exp (-m * ‖(WithLp.toLp 2 fun j => (x j : ℝ) - (y j : ℝ) : Point 2)‖)) := by
  intro x y
  apply isClosed_Icc.mem_of_tendsto
    (ProbabilityMeasure.tendsto_iff_forall_integral_tendsto.mp weak (spinPair (n := n) x y))
  filter_upwards [exhaust x, exhaust y] with k hx hy
  exact bound k x hx y hy

end TauCetiRoadmap.ConstructiveQuantumFieldTheory
