module

public import Mathlib
public import TauCeti.Analysis.PDE.GreenFunction.Planar
public import TauCeti.Probability.Moments.Determinacy
public import TauCeti.Probability.PointProcess.Poisson.Basic
public import TauCeti.Probability.RandomField.GaussianField.Basic
public import TauCetiRoadmap.PlanarBrownianLoopSoup.Suggested

/-!
# Centered loop occupation and Le Jan's isomorphism

**This file is not the roadmap.** The README is the definitive specification.
The signatures illustrate the targets, including the two constructions in mean square,
the joint law `leJan` and its unit-disk form `leJan_disk`. Theorems with `sorry` are proof
obligations.

The pinned Poisson API takes a measurable space as an argument. For `occupation_exists`,
`leJan` and the disk laws this is the oriented `Loop` space of PlanarBrownianLoopSoup.
The pin lacks this carrier. We import that prototype for its definitions alone, so the
occupation clock, arc kernel `Q` and soup intensity use the supplier's spaces throughout.

The short proof of `one_test` checks how the proposed
expansions combine with the moment determinacy theorem. The disk reductions
use the general joint-law target and the two proposed kernel evaluations.
-/

public section

noncomputable section

open MeasureTheory ProbabilityTheory Set Filter TauCeti.Probability
open scoped ENNReal NNReal Topology Classical ComplexConjugate

namespace TauCetiRoadmap.PlanarLoopSoupIsomorphism

open TauCetiRoadmap.PlanarBrownianLoopSoup

variable {D : Set ℂ}

/-- §1.1. Integration against the physical clock of an open arc. -/
def arcTime (g : ℂ → ℝ≥0∞) (p : Arc) : ℝ≥0∞ :=
  ∫⁻ s in Ioo 0 p.1, g (atTime p s)

/-- §1.1. Integrate the marks in list order along a chain of bridge masses. -/
def chainMass (D : Set ℂ) (y : ℂ) : List (ℂ → ℝ≥0∞) → ℂ → ℝ≥0∞
  | [], x => Q D x y univ
  | g :: gs, x => ∫⁻ z in D, Q D x z univ * g z * chainMass D y gs z

/-- §1.1. All orders of n labelled marks on an open path. -/
theorem arc_moments (hD : IsOpen D) {x y : ℂ} (hx : x ∈ D) (hy : y ∈ D)
    {n : ℕ} (g : Fin n → ℂ → ℝ≥0∞) (hg : ∀ i, Measurable (g i)) :
    (∫⁻ p, (∏ i, arcTime (g i) p) ∂Q D x y) =
      ∑ σ : Equiv.Perm (Fin n), chainMass D y (List.ofFn (fun i => g (σ i))) x := by
  sorry

/-- §1.1. Fix the distinguished mark, and order all other labels cyclically. -/
theorem loop_moments (hD : IsOpen D) (u : ℂ → ℝ≥0∞) (hu : Measurable u)
    {n : ℕ} (g : Fin n → ℂ → ℝ≥0∞) (hg : ∀ i, Measurable (g i)) :
    (∫⁻ l, occupation u l * (∏ i, occupation (g i) l) ∂Λ D) =
      ∫⁻ x in D, u x *
        ∑ σ : Equiv.Perm (Fin n), chainMass D x (List.ofFn (fun i => g (σ i))) x := by
  sorry

/-- §1.2. The real representative, assigning zero to an infinite mass. -/
def q (D : Set ℂ) (x y : ℂ) : ℝ := (Q D x y univ).toReal

/-- §1.2. Unit logarithmic singularity. Only used off the diagonal or under area integrals. -/
def diskGreen (x y : ℂ) : ℝ :=
  if x = y then 0 else 2 * Real.pi * TauCeti.planarGreenKernel x y

/-- §1.2. Compare the pinned disk kernel with the logarithm from the bridge integral. -/
theorem disk_formula {x y : ℂ} (hne : x ≠ y) :
    diskGreen x y = Real.log ‖1 - conj y * x‖ - Real.log ‖x - y‖ := by
  rw [diskGreen, ite_eq_right hne, TauCeti.planarGreenKernel_comm, TauCeti.planarGreenKernel_def,
    TauCeti.planarNewtonianKernel_def, TauCeti.planarNewtonianKernel_def]
  field_simp [Real.pi_ne_zero]
  ring

/-- §1.2. The diagonal of the raw kernel is infinite. -/
theorem mass_diagonal (hD : IsOpen D) {x : ℂ} (hx : x ∈ D) :
    Q D x x univ = ∞ ∧ q D x x = 0 := by
  sorry

/-- §1.2. Reflection at the real axis for every interior pair. -/
theorem halfPlane_weight {t : ℝ} (ht : 0 < t) (x y : ℂ)
    (hx : 0 < x.im) (hy : 0 < y.im) :
    weighted t x y (stays UpperHalfPlane.upperHalfPlaneSet) =
      heat t x y - heat t x (conj y) := by
  sorry

/-- §1.2. Mass of all arcs in the half-plane, off the diagonal. -/
theorem heat_halfPlane (x y : ℂ) (hx : 0 < x.im) (hy : 0 < y.im) (hne : x ≠ y) :
    Q UpperHalfPlane.upperHalfPlaneSet x y univ =
      ENNReal.ofReal (Real.log (‖x - conj y‖ / ‖x - y‖) / Real.pi) := by
  sorry

/-- §1.2. Pointwise disk Green identity with generator Δ/2. -/
theorem heat_disk (x y : ℂ) (hx : x ∈ Metric.ball (0 : ℂ) 1)
    (hy : y ∈ Metric.ball (0 : ℂ) 1) (hne : x ≠ y) :
    Q (Metric.ball 0 1) x y univ < ∞ ∧
      Real.pi * q (Metric.ball 0 1) x y = diskGreen x y := by
  sorry

/-- §1.2. Transport for any chosen Riemann map. -/
theorem heat_mapped (hD : IsOpen D) (φ : ℂ → ℂ) (hf : DifferentiableOn ℂ φ D)
    (hb : BijOn φ D (Metric.ball 0 1)) {x y : ℂ} (hx : x ∈ D) (hy : y ∈ D)
    (hne : x ≠ y) :
    Q D x y univ < ∞ ∧ Real.pi * q D x y = diskGreen (φ x) (φ y) := by
  sorry

/-- §1.3. Bounded real Borel tests on the plane. -/
abbrev Test := {f : ℂ → ℝ // Measurable f ∧ Bornology.IsBounded (range f)}

/-- §1.3. Physical occupation, with positive and negative parts integrated separately. -/
def timeIn (f : Test) (l : Loop) : ℝ :=
  (occupation (fun z => ENNReal.ofReal (f.val z)) l).toReal -
    (occupation (fun z => ENNReal.ofReal (-f.val z)) l).toReal

/-- §1.3. Positive durations kept in the canonical approximation. -/
def window (n : ℕ) : Set Loop :=
  {l | duration l ∈ Icc (((n : ℝ) + 1)⁻¹) ((n : ℝ) + 1)}

/-- §1.4. The bilinear form of a kernel on the bounded domain. -/
def pairing (D : Set ℂ) (K : ℂ → ℂ → ℝ) (f g : Test) : ℝ :=
  ∫ x in D, ∫ y in D, f.val x * g.val y * K x y

/-- §1.3. Exponential control at infinity and cancellation at zero. -/
theorem duration_bound (hD : IsOpen D) (hb : Bornology.IsBounded D) :
    ∃ c : ℝ, 0 < c ∧
      Integrable (fun l => duration l ^ 2 * Real.exp (c * duration l)) (Λ D) := by
  sorry

/-- §1.3. Signed occupation and duration cutoffs. -/
theorem timeIn_bounds (hD : IsOpen D) (hb : Bornology.IsBounded D) (f : Test) :
    Measurable (timeIn f) ∧ MemLp (timeIn f) 2 (Λ D) ∧
      (∀ n : ℕ, MeasurableSet (window n) ∧ Λ D (window n) < ∞) := by
  sorry

/-- §1.3. The divergence criterion for the nonnegative Poisson integral. -/
theorem truncated_ball (hD : IsOpen D) {z : ℂ} {r : ℝ} (hr : 0 < r)
    (hu : Metric.ball z r ⊆ D) :
    (∫⁻ l, min (occupation ((Metric.ball z r).indicator (fun _ => (1 : ℝ≥0∞))) l) 1 ∂Λ D) =
      ∞ := by
  sorry

/-- §1.4. Symmetry, finiteness off the diagonal and the square integral. -/
theorem bridge_mass (hD : IsOpen D) (hb : Bornology.IsBounded D) :
    (∀ x y : ℂ, Q D x y univ = Q D y x univ) ∧
      (∀ᵐ p ∂(volume.restrict D).prod (volume.restrict D), Q D p.1 p.2 univ < ∞) ∧
      MemLp (Function.uncurry (q D)) 2 ((volume.restrict D).prod (volume.restrict D)) := by
  sorry

/-- §1.4. The signed second moment. -/
theorem two_times (hD : IsOpen D) (hb : Bornology.IsBounded D) (f g : Test) :
    (∫ l, timeIn f l * timeIn g l ∂Λ D) = pairing D (fun x y => q D x y ^ 2) f g := by
  sorry

/-- §1.5. A cycle of length k+2 with one test at every vertex. -/
def cycleInt (D : Set ℂ) (K : ℂ → ℂ → ℝ) (f : Test) (k : ℕ) : ℝ :=
  ∫ z : Fin (k + 2) → ℂ, (∏ i : Fin (k + 2), f.val (z i) * K (z i) (z (i + 1)))
    ∂Measure.pi (fun _ : Fin (k + 2) => volume.restrict D)

/-- §1.5. One root fixed and the other marks in cyclic order. -/
theorem cycle_moment (hD : IsOpen D) (hb : Bornology.IsBounded D) (f : Test) (k : ℕ) :
    Integrable (fun l => timeIn f l ^ (k + 2)) (Λ D) ∧
      (∫ l, timeIn f l ^ (k + 2) ∂Λ D) =
        ((k + 1).factorial : ℝ) * cycleInt D (q D) f k := by
  sorry

variable {Ω Ω' : Type*} [MeasurableSpace Ω] [MeasurableSpace Ω']
  {P : Measure Ω} {P' : Measure Ω'} {N : Ω → Measure Loop} {θ : ℝ≥0}
  {X : Test → Ω → ℝ} {H W : Test → Ω' → ℝ}

/-- §2.1. Center only after cutting down to a set of finite loop mass. -/
def centered (D : Set ℂ) (θ : ℝ≥0) (N : Ω → Measure Loop) (A : Set Loop)
    (f : Test) (ω : Ω) : ℝ :=
  (∫ l in A, timeIn f l ∂N ω) - ∫ l in A, timeIn f l ∂intensity D θ

/-- §2.1. Measurable representatives of the centered occupation field on this soup. -/
def IsOccupationField (D : Set ℂ) (θ : ℝ≥0) (P : Measure Ω) (N : Ω → Measure Loop)
    (X : Test → Ω → ℝ) : Prop :=
  ∀ f, Measurable (X f) ∧ MemLp (X f) 2 P ∧
    Tendsto (fun n => eLpNorm (centered D θ N (window n) f - X f) 2 P) atTop (𝓝 0)

/-- §2.1. Simultaneous divergence on all interior balls before centering. -/
theorem raw_diverges (hD : IsOpen D) (hb : Bornology.IsBounded D)
    (hN : IsPoissonRandomMeasure P N (intensity D θ)) (hθ : 0 < θ) :
    ∀ᵐ ω ∂P, ∀ (z : ℂ) (r : ℝ), 0 < r → Metric.ball z r ⊆ D →
      (∫⁻ l, occupation ((Metric.ball z r).indicator (fun _ => (1 : ℝ≥0∞))) l ∂N ω) = ∞ := by
  sorry

/-- §2.1. Convergence on the original probability space. -/
theorem occupation_exists (hD : IsOpen D) (hb : Bornology.IsBounded D)
    (hN : IsPoissonRandomMeasure P N (intensity D θ)) :
    ∃ X, IsOccupationField D θ P N X := by
  sorry

/-- §2.1. Finite-mass exhaustions give the same limit. -/
theorem occupation_exhaustion (hD : IsOpen D) (hb : Bornology.IsBounded D)
    (hN : IsPoissonRandomMeasure P N (intensity D θ))
    (hX : IsOccupationField D θ P N X) (A : ℕ → Set Loop) (ha : Monotone A)
    (hm : ∀ n, MeasurableSet (A n)) (hf : ∀ n, Λ D (A n) < ∞)
    (hc : Λ D (⋃ n, A n)ᶜ = 0) (f : Test) :
    Tendsto (fun n => eLpNorm (centered D θ N (A n) f - X f) 2 P) atTop (𝓝 0) := by
  sorry

/-- §2.1. Centering and covariance for all intensities. -/
theorem occupation_covariance (hD : IsOpen D) (hb : Bornology.IsBounded D)
    (hN : IsPoissonRandomMeasure P N (intensity D θ))
    (hX : IsOccupationField D θ P N X) (f g : Test) :
    (∫ ω, X f ω ∂P) = 0 ∧
      covariance (X f) (X g) P = (θ : ℝ) * pairing D (fun x y => q D x y ^ 2) f g := by
  sorry

/-- §2.2. The logarithm of the moment generating function near zero. -/
theorem occupation_cgf (hD : IsOpen D) (hb : Bornology.IsBounded D)
    (hN : IsPoissonRandomMeasure P N (intensity D θ))
    (hX : IsOccupationField D θ P N X) (f : Test) :
    ∀ᶠ t : ℝ in 𝓝 0, t ∈ integrableExpSet (X f) P ∧
      HasSum (fun k : ℕ => (θ : ℝ) * t ^ (k + 2) / ((k : ℝ) + 2) * cycleInt D (q D) f k)
        (cgf (X f) P t) := by
  sorry

/-- §3.1. A centered Gaussian family of tests with the specified covariance kernel. -/
def IsTestField (D : Set ℂ) (K : ℂ → ℂ → ℝ) (P' : Measure Ω')
    (H : Test → Ω' → ℝ) : Prop :=
  (∀ f, Measurable (H f)) ∧ IsGaussianProcess H P' ∧
    (∀ f, (∫ ω, H f ω ∂P') = 0) ∧ ∀ f g, covariance (H f) (H g) P' = pairing D K f g

/-- §3.1. Positive semidefiniteness on all bounded Borel tests. -/
theorem pairing_posSemidef (hD : IsOpen D) (hb : Bornology.IsBounded D) :
    (Matrix.of (pairing D (fun x y => Real.pi * q D x y))).PosSemidef := by
  sorry

/-- §3.1. The coordinate process furnishes a realization. -/
theorem testField_exists (hD : IsOpen D) (hb : Bornology.IsBounded D) :
    ∃ R : Measure (Test → ℝ), IsProbabilityMeasure R ∧
      IsTestField D (fun x y => Real.pi * q D x y) R (fun f ω => ω f) := by
  sorry

/-- §3.1. A family of bounded Borel tests dense for area on D. -/
def DenseTests (D : Set ℂ) (S : Set Test) : Prop :=
  ∀ f : ℂ → ℝ, MemLp f 2 (volume.restrict D) → ∀ ε : ℝ, 0 < ε →
    ∃ g ∈ S, eLpNorm (f - g.val) 2 (volume.restrict D) < ENNReal.ofReal ε

/-- §3.1. Extend the given Gaussian coordinates on the original probability space. -/
theorem testField_extend_of_dense (hD : IsOpen D) (hb : Bornology.IsBounded D)
    [IsProbabilityMeasure P'] {S : Set Test} (hs : DenseTests D S)
    (Y : S → Ω' → ℝ) (hm : ∀ f, Measurable (Y f)) (hg : IsGaussianProcess Y P')
    (hc : ∀ f, (∫ ω, Y f ω ∂P') = 0)
    (hv : ∀ f g : S, covariance (Y f) (Y g) P' =
      pairing D (fun x y => Real.pi * q D x y) f.val g.val) :
    ∃ H, IsTestField D (fun x y => Real.pi * q D x y) P' H ∧
      ∀ f : S, H f.val =ᵐ[P'] Y f := by
  sorry

/-- §3.2. Cells carry their Borel certificate. -/
abbrev Cell := {A : Set ℂ // MeasurableSet A}

/-- §3.2. The indicator test of a cell. -/
def oneOn (a : Cell) : Test :=
  ⟨a.val.indicator (fun _ => (1 : ℝ)), measurable_const.indicator a.property, by
    refine (Metric.isBounded_Icc (0 : ℝ) 1).subset ?_
    rintro _ ⟨z, rfl⟩
    by_cases hz : z ∈ a.val <;> simp [hz]⟩

/-- §3.2. Finite Borel partitions up to null sets with mesh tending to zero. -/
def Shrinking (D : Set ℂ) (C : ℕ → Finset Cell) : Prop :=
  (∀ n : ℕ, (∀ a ∈ C n, a.val ⊆ D ∧ 0 < volume a.val) ∧
    (∀ a ∈ C n, ∀ b ∈ C n, a ≠ b → Disjoint a.val b.val) ∧
    volume (D \ ⋃ a ∈ C n, a.val) = 0) ∧
  ∀ ε : ℝ, 0 < ε → ∀ᶠ n : ℕ in atTop, ∀ a ∈ C n, Metric.diam a.val ≤ ε

/-- §3.2. Existence including the empty domain. -/
theorem shrinking_exists (hD : IsOpen D) (hb : Bornology.IsBounded D) :
    ∃ C, Shrinking D C := by
  sorry

/-- §3.2. The centered square of the cell averages integrated against f. -/
def cellSquare (P' : Measure Ω') (H : Test → Ω' → ℝ) (C : Finset Cell)
    (f : Test) (ω : Ω') : ℝ :=
  ∑ a ∈ C, ((∫ z in a.val, f.val z) / (volume.real a.val) ^ 2) *
    (H (oneOn a) ω ^ 2 - ∫ η, H (oneOn a) η ^ 2 ∂P')

/-- §3.2. One family of limits for every shrinking sequence. -/
def IsWickSquare (D : Set ℂ) (P' : Measure Ω') (H W : Test → Ω' → ℝ) : Prop :=
  ∀ f, Measurable (W f) ∧ MemLp (W f) 2 P' ∧ ∀ C, Shrinking D C →
    Tendsto (fun n => eLpNorm (cellSquare P' H (C n) f - W f) 2 P') atTop (𝓝 0)

/-- §3.2. Construct the square on the given Gaussian space. -/
theorem wick_exists (hD : IsOpen D) (hb : Bornology.IsBounded D)
    [IsProbabilityMeasure P'] (hH : IsTestField D (fun x y => Real.pi * q D x y) P' H) :
    ∃ W, IsWickSquare D P' H W := by
  sorry

/-- §3.2. Two pairings connect the two squares. -/
theorem wick_covariance (hD : IsOpen D) (hb : Bornology.IsBounded D)
    [IsProbabilityMeasure P'] (hH : IsTestField D (fun x y => Real.pi * q D x y) P' H)
    (hW : IsWickSquare D P' H W) (f g : Test) :
    (∫ ω, W f ω ∂P') = 0 ∧ covariance (W f) (W g) P' =
      2 * pairing D (fun x y => (Real.pi * q D x y) ^ 2) f g := by
  sorry

/-- §3.3. The normalized Wick square has a convergent cycle expansion. -/
theorem wick_cgf (hD : IsOpen D) (hb : Bornology.IsBounded D)
    [IsProbabilityMeasure P'] (hH : IsTestField D (fun x y => Real.pi * q D x y) P' H)
    (hW : IsWickSquare D P' H W) (f : Test) :
    ∀ᶠ t : ℝ in 𝓝 0, t ∈ integrableExpSet (fun ω => W f ω / (2 * Real.pi)) P' ∧
      HasSum (fun k : ℕ => (1 / 2 : ℝ) * t ^ (k + 2) / ((k : ℝ) + 2) * cycleInt D (q D) f k)
        (cgf (fun ω => W f ω / (2 * Real.pi)) P' t) := by
  sorry

/-- §4.1. Finite real combinations of bounded Borel tests stay in the test class. -/
theorem combination {m : ℕ} (a : Fin m → ℝ) (f : Fin m → Test) :
    ∃ g : Test, ∀ z, g.val z = ∑ i, a i * (f i).val z := by
  sorry

/-- §4.1. The same combined test computes each linear projection, up to null sets. -/
theorem projections (hD : IsOpen D) (hb : Bornology.IsBounded D)
    [IsProbabilityMeasure P'] (hN : IsPoissonRandomMeasure P N (intensity D θ))
    (hX : IsOccupationField D θ P N X)
    (hH : IsTestField D (fun x y => Real.pi * q D x y) P' H)
    (hW : IsWickSquare D P' H W)
    {m : ℕ} (a : Fin m → ℝ) (f : Fin m → Test) (g : Test)
    (he : ∀ z, g.val z = ∑ i, a i * (f i).val z) :
    (∀ᵐ ω ∂P, X g ω = ∑ i, a i * X (f i) ω) ∧
    (∀ᵐ ω ∂P', W g ω = ∑ i, a i * W (f i) ω) := by
  sorry

/-- §4.1. The two proposed expansions imply the scalar law, using moment determinacy. -/
theorem one_test (hD : IsOpen D) (hb : Bornology.IsBounded D)
    [IsProbabilityMeasure P']
    (hN : IsPoissonRandomMeasure P N (intensity D (1 / 2)))
    (hX : IsOccupationField D (1 / 2) P N X)
    (hH : IsTestField D (fun x y => Real.pi * q D x y) P' H)
    (hW : IsWickSquare D P' H W) (f : Test) :
    P.map (X f) = P'.map (fun ω => W f ω / (2 * Real.pi)) := by
  let : IsProbabilityMeasure P := hN.isProbabilityMeasure
  have hx := (hX f).1.aemeasurable (μ := P)
  have hw : AEMeasurable (fun ω => W f ω / (2 * Real.pi)) P' :=
    ((hW f).1.div_const _).aemeasurable
  have hs := occupation_cgf hD hb hN hX f
  have hg := wick_cgf hD hb hH hW f
  apply TauCeti.Measure.ext_of_mgf
  · rw [mem_interior_iff_mem_nhds]
    filter_upwards [hs] with t ht
    change Integrable (fun x : ℝ => Real.exp (t * x)) (P.map (X f))
    exact (integrable_map_measure (by fun_prop) hx).2 ht.1
  · rw [mgf_id_map hx, mgf_id_map hw]
    filter_upwards [hs, hg] with t ht hu
    have hex := ht.2
    norm_num only [NNReal.coe_div, NNReal.coe_one, NNReal.coe_ofNat] at hex
    have he := congrArg Real.exp (hex.unique hu.2)
    unfold cgf at he
    rwa [Real.exp_log (mgf_pos ht.1), Real.exp_log (mgf_pos hu.1)] at he


/-- §4.1. Equality of the full coordinate laws at half intensity. -/
theorem leJan (hD : IsOpen D) (hb : Bornology.IsBounded D)
    [IsProbabilityMeasure P']
    (hN : IsPoissonRandomMeasure P N (intensity D (1 / 2)))
    (hX : IsOccupationField D (1 / 2) P N X)
    (hH : IsTestField D (fun x y => Real.pi * q D x y) P' H)
    (hW : IsWickSquare D P' H W) :
    P.map (fun ω f => X f ω) = P'.map (fun ω f => W f ω / (2 * Real.pi)) := by
  sorry

/-- §4.2. The smooth tests used as the initial index set in `testField_extend_of_dense`. -/
def smoothTests (D : Set ℂ) : Set Test :=
  {f | (∀ n : ℕ, ContDiff ℝ n f.val) ∧ HasCompactSupport f.val ∧ tsupport f.val ⊆ D}

/-- §4.2. The full coordinate law in the disk normalization. -/
theorem leJan_disk_all [IsProbabilityMeasure P']
    (hN : IsPoissonRandomMeasure P N (intensity (Metric.ball 0 1) (1 / 2)))
    (hX : IsOccupationField (Metric.ball 0 1) (1 / 2) P N X)
    (hH : IsTestField (Metric.ball 0 1) diskGreen P' H)
    (hW : IsWickSquare (Metric.ball 0 1) P' H W) :
    P.map (fun ω f => X f ω) = P'.map (fun ω f => W f ω / (2 * Real.pi)) := by
  have hh : IsTestField (Metric.ball 0 1)
      (fun x y => Real.pi * q (Metric.ball 0 1) x y) P' H := by
    refine ⟨hH.1, hH.2.1, hH.2.2.1, ?_⟩
    intro f g
    rw [hH.2.2.2 f g]
    unfold pairing
    apply setIntegral_congr_fun measurableSet_ball
    intro x hx
    apply setIntegral_congr_fun measurableSet_ball
    intro y hy
    by_cases h : x = y
    · subst y
      simp [diskGreen, (mass_diagonal Metric.isOpen_ball hx).2]
    · simp only [(heat_disk x y hx hy h).2]
  exact leJan Metric.isOpen_ball Metric.isBounded_ball hN hX hh hW

/-- §4.2. The planar isomorphism in the unit-log convention for every finite family. -/
theorem leJan_disk [IsProbabilityMeasure P']
    (hN : IsPoissonRandomMeasure P N (intensity (Metric.ball 0 1) (1 / 2)))
    (hX : IsOccupationField (Metric.ball 0 1) (1 / 2) P N X)
    (hH : IsTestField (Metric.ball 0 1) diskGreen P' H)
    (hW : IsWickSquare (Metric.ball 0 1) P' H W)
    (m : ℕ) (f : Fin m → Test) :
    P.map (fun ω i => X (f i) ω) = P'.map (fun ω i => W (f i) ω / (2 * Real.pi)) := by
  let eval := fun (x : Test → ℝ) (i : Fin m) => x (f i)
  have he : Measurable eval := Measurable.of_eval fun i => measurable_pi_apply (f i)
  have hm : Measurable (fun ω f => X f ω) := Measurable.of_eval (fun g => (hX g).1)
  have hm' : Measurable (fun ω f => W f ω / (2 * Real.pi)) :=
    Measurable.of_eval (fun g => ((hW g).1.div_const (2 * Real.pi)))
  have heq := congrArg (Measure.map eval) (leJan_disk_all hN hX hH hW)
  rw [Measure.map_map he hm, Measure.map_map he hm'] at heq
  exact heq

end TauCetiRoadmap.PlanarLoopSoupIsomorphism
