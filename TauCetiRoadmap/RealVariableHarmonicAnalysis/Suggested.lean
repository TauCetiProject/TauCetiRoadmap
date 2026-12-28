module

public import Mathlib
public import TauCetiRoadmap.PDE.Suggested

/-!
# Real-variable harmonic analysis: target signatures

**This file is not the roadmap and is not exhaustive.** The roadmap is `README.md`. This file gives
suggested forms, each with `sorry` and against the pinned Mathlib and Tau Ceti, of the headline
theorems of the roadmap that its definitions can state, and of some of its other targets, with the
few definitions their statements need. Every target, stated here or not, and every Check is in the
README; the lists below say which targets are stated here.

The conventions are the README's. A space of homogeneous type is a type `X` with
`[MetricSpace X] [MeasurableSpace X] [BorelSpace X]` and a measure `μ` with `IsDoubling μ D`,
`[IsLocallyFiniteMeasure μ]` and `[μ.IsOpenPosMeasure]`. Averages, maximal functions, atomic norms
and `BMO` seminorms take values in `ℝ≥0∞`. Theorems whose constants depend only on listed data
state them before the space, as `∃ C, ∀ {X : Type u} ...`. On `ℝⁿ` the space is
`EuclideanSpace ℝ (Fin n)` with `volume`, the Fourier transform is Mathlib's `𝓕`, and
`TauCetiRoadmap.PDE.CalderonZygmundOperator` is imported for the Euclidean class of §1.4. A
measure on the upper half-space is a measure on `EuclideanSpace ℝ (Fin n) × ℝ` with no mass on
`t ≤ 0`.

Stated here, with the README section of each: the local doubling instance, separability and the
characterization of bounded spaces (§1.1); the weak type `(1, 1)` bound of the uncentred maximal
function with constant `D²` and its strong type bound (§1.2); the existence of dyadic systems
(§1.3); the Calderón–Zygmund decomposition, Calderón–Zygmund operators on `X`, their weak type
`(1, 1)` and `Lᵖ` bounds, and the Euclidean class (§1.4); `‖f‖₁ ≤ ‖f‖_{H¹_q}`, the bound for
functions on a ball, the monotonicity in `q` and the vanishing mean (§2.1); the independence of the
exponent (§2.2); the bound from `H¹` to `L¹` on `L² ∩ H¹` (§2.3); the smooth, grand and Poisson
maximal characterizations (§3.1); the Riesz transform characterization (§3.2); the lower
semicontinuity of the `H¹` norm (§3.3); the John–Nirenberg inequality on `X` (§4.1); the pairing
with `BMO`, the representation of functionals on finite combinations of atoms, and the
Fefferman–Stein decomposition in its dual form (§4.2); interpolation (§4.3); the reverse Hölder
inequality, openness, and Muckenhoupt's theorem with its constant (§5.2); the equivalence of item 1
of §5.3 with each of items 2–5; the weighted bound of Calderón–Zygmund operators (§6.2) and
extrapolation from `p₀ > 1` (§6.3); the tent bound and Carleson's embedding (§7.1) and the Carleson
measure of a `BMO` function (§7.2); the pairing of tent spaces and the area-integral description
of `H¹` (§7.3); the `T(1)` theorem in both directions, for operators from
Schwartz functions to tempered distributions given as separately continuous bilinear forms (§8.1,
§8.3); the accretive `T(b)` theorem (§9.1); the uniform `L²` bounds of the truncated Cauchy
integral on Lipschitz graphs (§9.2) and of
Calderón's commutators (§9.3); the div–curl lemma (§10.1), Jacobians of maps with weak gradient in
`Lⁿ` (§10.2), and Wente's inequality for smooth compactly supported data (§10.3); and von Neumann's
inequality (§11.3).

Stated in the README only: the growth and metric doubling bounds and σ-finiteness (§1.1); the
comparison of the centred and uncentred maximal functions, the lower semicontinuity of `Mf` and
`|f| ≤ Mf`, and Kolmogorov's inequality (§1.2); the consequences of the dyadic system (§1.3); the
converse of the Euclidean class (§1.4); the completeness of `H¹_q(X)` (§2.1); Hilbert-space-valued
kernels (§2.3); approximate identities and the Whitney decomposition (§3.1); the subharmonicity of
conjugate systems (§3.2); the Riesz transforms on `H¹` and finite atomic decompositions (§3.3); the
equivalent forms of the `BMO` seminorm, Lipschitz maps of `BMO` functions and `BMO_q` (§4.1);
Calderón–Zygmund operators on `L^∞` and the dual of `L¹(ℝⁿ)` (§4.2); the sharp maximal inequality
(§4.3); the properties of `A_p` (§5.1); `log w ∈ BMO` and the Coifman–Rochberg theorem (§5.3); Layer
6 apart from the two statements above; the Poisson test (§7.1); the Carleson measure of the Poisson
extension (§7.2); `T^∞₂` as the dual of `T¹₂`, the atoms of `T¹₂`, the maps `π_ψ` and the converse
of §7.2 (§7.3); Cotlar's inequality and the
identification of `T1` with the `Tφ` of §4.2 (§8.1), paraproducts (§8.2) and the consequences of the
`T(1)` theorem (§8.3); the adapted averages (§9.1); the Cauchy integral for accretive `z′`, the
convergence of the truncations and the bound of `C_Γ` on `L²(Γ)` (§9.2); the operators `T_F` (§9.3)
and the kernels of the method of rotations (§9.4);
and the extension of von Neumann's inequality to the disc algebra and its form for rational
functions of operators with nonpositive numerical range (§11.3).

Of the headline theorems, these are in the README only because their statements need objects this
file does not define: Layers 11–13 apart from von Neumann's inequality
(sectorial operators, McIntosh's theorem, maximal accretive operators, and Kato's square root
problem) need unbounded sectorial operators on complex Hilbert spaces with a functional calculus for
them, and the operator of a complex accretive form on `W^{1,2}(ℝⁿ; ℂ)`.

In §3.1 and §8.1 the class `𝔉_N` and the bumps are bounded through `SchwartzMap.seminorm` and
`iteratedFDeriv`, which are comparable to the weights and partial derivatives of the README up to
constants depending on `n` and `N`.
-/

@[expose] public section

open MeasureTheory Metric Set Filter TopologicalSpace
open scoped ENNReal NNReal SchwartzMap FourierTransform ContDiff

noncomputable section

universe u

namespace TauCetiRoadmap.RealVariableHarmonicAnalysis

/-! ## Conventions: spaces of homogeneous type -/

section Conventions

variable {X : Type*} [MetricSpace X] [MeasurableSpace X]

/-- `μ` is **doubling** with constant `D`: `μ(B(x, 2r)) ≤ D μ(B(x, r))` for every open ball
(Conventions). Doubling is the defining notion of a space of homogeneous type, used by name
throughout the roadmap; Mathlib's only doubling notion, `IsUnifLocDoublingMeasure`, is local and
for closed balls, and `isUnifLocDoublingMeasure_of_isDoubling` derives it from this one. -/
def IsDoubling (μ : Measure X) (D : ℝ≥0) : Prop :=
  ∀ (x : X) (r : ℝ), μ (ball x (2 * r)) ≤ D * μ (ball x r)

/-- The uncentred maximal function `Mf(x) = sup_{B ∋ x} ⨍_B |f|` over open balls (Conventions). -/
def uncenteredMaximalFunction (μ : Measure X) (f : X → ℂ) (x : X) : ℝ≥0∞ :=
  ⨆ (y : X) (r : ℝ) (_ : x ∈ ball y r), ⨍⁻ z in ball y r, ‖f z‖ₑ ∂μ

end Conventions

/-! ## Layer 1: spaces of homogeneous type -/

section Layer1

variable {X : Type*} [MetricSpace X] [MeasurableSpace X] [BorelSpace X]

/-- **Local doubling** (§1.1): a doubling measure is uniformly locally doubling in Mathlib's sense,
so, with `secondCountableTopology_of_isDoubling` and local finiteness, Mathlib's Lebesgue
differentiation theorem applies. -/
theorem isUnifLocDoublingMeasure_of_isDoubling {μ : Measure X} {D : ℝ≥0} (hD : IsDoubling μ D) :
    IsUnifLocDoublingMeasure μ := by
  sorry

/-- **Separability** (§1.1): a space of homogeneous type is second countable. -/
theorem secondCountableTopology_of_isDoubling {μ : Measure X} {D : ℝ≥0} (hD : IsDoubling μ D)
    [IsLocallyFiniteMeasure μ] [μ.IsOpenPosMeasure] : SecondCountableTopology X := by
  sorry

/-- **Bounded and unbounded spaces** (§1.1): `μ(X) < ∞` exactly when `X` is bounded. -/
theorem measure_univ_lt_top_iff_isBounded {μ : Measure X} {D : ℝ≥0} (hD : IsDoubling μ D)
    [IsLocallyFiniteMeasure μ] [μ.IsOpenPosMeasure] :
      μ univ < ⊤ ↔ Bornology.IsBounded (univ : Set X) := by
  sorry

/-- **The weak type `(1, 1)` bound** (§1.2): `t μ({Mf > t}) ≤ D² ‖f‖₁`. -/
theorem mul_meas_lt_uncenteredMaximalFunction_le {μ : Measure X} {D : ℝ≥0}
    (hD : IsDoubling μ D) [IsLocallyFiniteMeasure μ] [μ.IsOpenPosMeasure]
    {f : X → ℂ} (hf : Integrable f μ) {t : ℝ≥0}
    (ht : 0 < t) :
    t * μ {x | (t : ℝ≥0∞) < uncenteredMaximalFunction μ f x} ≤ D ^ 2 * eLpNorm f 1 μ := by
  sorry

/-- **The strong type bound** (§1.2): `‖Mf‖_p ≤ C(D, p)‖f‖_p` for `1 < p ≤ ∞`. -/
theorem exists_eLpNorm_uncenteredMaximalFunction_le (D : ℝ≥0) {p : ℝ≥0∞} (hp : 1 < p) :
    ∃ C : ℝ≥0, ∀ {X : Type u} [MetricSpace X] [MeasurableSpace X] [BorelSpace X]
      {μ : Measure X} [IsLocallyFiniteMeasure μ] [μ.IsOpenPosMeasure],
        IsDoubling μ D → ∀ f : X → ℂ, MemLp f p μ →
        eLpNorm (uncenteredMaximalFunction μ f) p μ ≤ C * eLpNorm f p μ := by
  sorry

/-- A **dyadic system** (§1.3) of parameter `δ`: for every level `k` a countable partition `𝒟 k` of
`X` into nonempty Borel sets, each between two balls of radii `c₀ δ^k` and `C₀ δ^k` about a common
centre, nested across levels, with at most `N` children, and with boundary layers of relative
measure at most `Cb t^κ`. -/
def IsDyadicSystem (μ : Measure X) (𝒟 : ℤ → Set (Set X)) (δ c₀ C₀ κ Cb : ℝ) (N : ℕ) : Prop :=
  (∀ k, (𝒟 k).Countable ∧ (𝒟 k).PairwiseDisjoint id ∧ ⋃₀ 𝒟 k = univ ∧
    ∀ Q ∈ 𝒟 k, MeasurableSet Q ∧ Q.Nonempty) ∧
  (∀ k, ∀ Q ∈ 𝒟 k, ∃ z, ball z (c₀ * δ ^ k) ⊆ Q ∧ Q ⊆ ball z (C₀ * δ ^ k)) ∧
  (∀ k l, k ≤ l → ∀ Q' ∈ 𝒟 l, ∃! Q : Set X, Q ∈ 𝒟 k ∧ Q' ⊆ Q) ∧
  (∀ k, ∀ Q ∈ 𝒟 k, {Q' ∈ 𝒟 (k + 1) | Q' ⊆ Q}.encard ≤ N) ∧
  ∀ k, ∀ Q ∈ 𝒟 k, ∀ t : ℝ, 0 < t → t ≤ 1 →
    μ {x ∈ Q | infEDist x Qᶜ ≤ ENNReal.ofReal (t * δ ^ k)} ≤
      ENNReal.ofReal (Cb * t ^ κ) * μ Q

/-- **Dyadic cubes exist** (§1.3; Christ (1990), Hytönen–Kairema (2012)), with parameters
depending only on `D`. -/
theorem exists_isDyadicSystem (D : ℝ≥0) :
    ∃ (δ c₀ C₀ κ Cb : ℝ) (N : ℕ), 0 < δ ∧ δ < 1 ∧ 0 < c₀ ∧ c₀ ≤ C₀ ∧ 0 < κ ∧
      ∀ {X : Type u} [MetricSpace X] [MeasurableSpace X] [BorelSpace X]
        {μ : Measure X} [IsLocallyFiniteMeasure μ] [μ.IsOpenPosMeasure],
        IsDoubling μ D →
          ∃ 𝒟 : ℤ → Set (Set X), IsDyadicSystem μ 𝒟 δ c₀ C₀ κ Cb N := by
  sorry

/-- **The Calderón–Zygmund decomposition** (§1.4) along a dyadic system: for `f ∈ L¹` and `t > 0`,
with `t > ⨍_X |f|` when `μ(X) < ∞`, there are disjoint cubes `Q_j` and a `g` with
`f = g + Σ_j (f − f_{Q_j}) 1_{Q_j}` almost everywhere, `|g| ≤ C t`, `‖g‖₁ ≤ ‖f‖₁`,
`‖(f − f_{Q_j}) 1_{Q_j}‖₁ ≤ 2C t μ(Q_j)` and `Σ_j μ(Q_j) ≤ ‖f‖₁/t`, with `C` depending only on `D`
and the parameters `δ`, `c₀`, `C₀`. Unused indices carry the empty set. -/
theorem exists_czDecomposition (D : ℝ≥0) {δ c₀ : ℝ} (C₀ : ℝ) (hδ : 0 < δ) (hδ' : δ < 1)
    (hc₀ : 0 < c₀) :
    ∃ C : ℝ≥0, ∀ {X : Type u} [MetricSpace X] [MeasurableSpace X] [BorelSpace X]
      {μ : Measure X} [IsLocallyFiniteMeasure μ] [μ.IsOpenPosMeasure],
        IsDoubling μ D → ∀ (𝒟 : ℤ → Set (Set X)) (κ Cb : ℝ) (N : ℕ),
        IsDyadicSystem μ 𝒟 δ c₀ C₀ κ Cb N → ∀ f : X → ℂ, Integrable f μ → ∀ t : ℝ≥0, 0 < t →
          (μ univ < ⊤ → (⨍⁻ x, ‖f x‖ₑ ∂μ) < t) →
            ∃ (Q : ℕ → Set X) (g : X → ℂ), (∀ j, Q j = ∅ ∨ ∃ k, Q j ∈ 𝒟 k) ∧
              (Pairwise fun i j => Disjoint (Q i) (Q j)) ∧ (∀ᵐ x ∂μ, ‖g x‖ₑ ≤ C * t) ∧
              eLpNorm g 1 μ ≤ eLpNorm f 1 μ ∧
              (∀ᵐ x ∂μ, HasSum (fun j => (Q j).indicator (fun y => f y - ⨍ z in Q j, f z ∂μ) x)
                (f x - g x)) ∧
              (∀ j, ∫⁻ x in Q j, ‖f x - ⨍ z in Q j, f z ∂μ‖ₑ ∂μ ≤ 2 * C * t * μ (Q j)) ∧
              ∑' j, μ (Q j) ≤ eLpNorm f 1 μ / t := by
  sorry

/-- A **Calderón–Zygmund operator on `X`** (§1.4): a bounded operator on `L²(μ)` with a kernel of
size `C_K / V(x, y)` and Hölder exponent `ε ∈ (0, 1]`, where `V(x, y) = μ(B(x, d(x, y)))`, that
represents it off bounded closed sets outside which its argument vanishes. It mirrors
`TauCetiRoadmap.PDE.CalderonZygmundOperator`. -/
structure CZOperator (μ : Measure X) where
  /-- The operator on `L²(μ)`. -/
  toL2 : Lp ℂ 2 μ →L[ℂ] Lp ℂ 2 μ
  /-- The kernel `K(x, y)`, used only for `x ≠ y`. -/
  kernel : X → X → ℂ
  /-- The kernel constant `C_K`. -/
  bound : ℝ
  /-- The Hölder exponent `ε`. -/
  exponent : ℝ
  exponent_pos : 0 < exponent
  exponent_le_one : exponent ≤ 1
  size : ∀ x y, x ≠ y → ‖kernel x y‖ ≤ bound / (μ (ball x (dist x y))).toReal
  smooth : ∀ x y y', x ≠ y → dist y y' ≤ dist x y / 2 →
    ‖kernel x y - kernel x y'‖ + ‖kernel y x - kernel y' x‖ ≤
      bound * (dist y y' / dist x y) ^ exponent / (μ (ball x (dist x y))).toReal
  repr : ∀ (f : Lp ℂ 2 μ) (S : Set X), Bornology.IsBounded S → IsClosed S →
    (∀ᵐ x ∂μ, x ∉ S → f x = 0) → ∀ᵐ x ∂μ, x ∉ S → toL2 f x = ∫ y, kernel x y * f y ∂μ

/-- **Weak type `(1, 1)`** (§1.4; Coifman–Weiss (1971), Chapter III), with a constant depending only
on `D`, `C_K`, `ε` and `‖T‖`. -/
theorem CZOperator.exists_mul_meas_lt_le (D : ℝ≥0) (CK ε N : ℝ) (hε : 0 < ε) :
    ∃ C : ℝ≥0, ∀ {X : Type u} [MetricSpace X] [MeasurableSpace X] [BorelSpace X]
      {μ : Measure X} [IsLocallyFiniteMeasure μ] [μ.IsOpenPosMeasure],
        IsDoubling μ D → ∀ T : CZOperator μ, T.bound ≤ CK →
        ε ≤ T.exponent → ‖T.toL2‖ ≤ N → ∀ f : Lp ℂ 2 μ, MemLp f 1 μ → ∀ t : ℝ≥0, 0 < t →
          t * μ {x | (t : ℝ≥0∞) < ‖T.toL2 f x‖ₑ} ≤ C * eLpNorm f 1 μ := by
  sorry

/-- **`Lᵖ` bounds** (§1.4): `‖Tf‖_p ≤ C‖f‖_p` for `1 < p < ∞`, with `C` depending only on `D`,
`C_K`, `ε`, `p` and `‖T‖`. -/
theorem CZOperator.exists_eLpNorm_le (D : ℝ≥0) (CK ε N : ℝ) (hε : 0 < ε) {p : ℝ≥0∞}
    (hp : 1 < p) (hp' : p < ⊤) :
    ∃ C : ℝ≥0, ∀ {X : Type u} [MetricSpace X] [MeasurableSpace X] [BorelSpace X]
      {μ : Measure X} [IsLocallyFiniteMeasure μ] [μ.IsOpenPosMeasure],
        IsDoubling μ D → ∀ T : CZOperator μ, T.bound ≤ CK →
        ε ≤ T.exponent → ‖T.toL2‖ ≤ N → ∀ f : Lp ℂ 2 μ, MemLp f p μ →
          eLpNorm (T.toL2 f) p μ ≤ C * eLpNorm f p μ := by
  sorry

/-- **The Euclidean class** (§1.4): a Calderón–Zygmund operator of PDE §2.3 is one on `ℝⁿ` in the
sense of `CZOperator`, with `C_K = ω_n A` and exponent `min δ 1`, where `A = T.bound` and
`δ = T.exponent` are the kernel constant and exponent of PDE §2.3. -/
theorem exists_czOperator_of_calderonZygmundOperator {n : ℕ}
    (T : TauCetiRoadmap.PDE.CalderonZygmundOperator n) :
    ∃ T' : CZOperator (volume : Measure (EuclideanSpace ℝ (Fin n))),
      T'.toL2 = T.toL2 ∧ T'.kernel = T.kernel ∧
      T'.bound = (volume (ball (0 : EuclideanSpace ℝ (Fin n)) 1)).toReal * T.bound ∧
      T'.exponent = min T.exponent 1 := by
  sorry

end Layer1

/-! ## Layer 2: the atomic Hardy space -/

section Layer2

variable {X : Type*} [MetricSpace X] [MeasurableSpace X] [BorelSpace X]

/-- A **`(1, q)`-atom on a ball** (§2.1): `a ∈ L^q` vanishes outside a ball `B`, has
`‖a‖_q ≤ μ(B)^{1/q − 1}` and mean zero. For `q = ∞` the exponent `q.toReal⁻¹ - 1` is `-1`. -/
def IsBallAtom (μ : Measure X) (q : ℝ≥0∞) (a : X → ℂ) : Prop :=
  ∃ (z : X) (r : ℝ), 0 < r ∧ MemLp a q μ ∧ (∀ᵐ x ∂μ, x ∉ ball z r → a x = 0) ∧
    eLpNorm a q μ ≤ μ (ball z r) ^ (q.toReal⁻¹ - 1) ∧ ∫ x, a x ∂μ = 0

/-- A **`(1, q)`-atom** (§2.1): an atom on a ball, or, when `μ(X) < ∞`, the constant `μ(X)^{−1}`. -/
def IsAtom (μ : Measure X) (q : ℝ≥0∞) (a : X → ℂ) : Prop :=
  IsBallAtom μ q a ∨ (μ univ < ⊤ ∧ a = fun _ => (((μ univ).toReal)⁻¹ : ℂ))

/-- The **atomic norm** `‖f‖_{H¹_q} = inf Σ_j |λ_j|` over all representations
`f = Σ_j λ_j a_j` almost everywhere by `(1, q)`-atoms (§2.1); it is `∞` if there is none. -/
def atomicNorm (μ : Measure X) (q : ℝ≥0∞) (f : X → ℂ) : ℝ≥0∞ :=
  ⨅ (c : ℕ → ℂ) (a : ℕ → X → ℂ) (_ : ∀ j, IsAtom μ q (a j))
    (_ : ∀ᵐ x ∂μ, HasSum (fun j => c j * a j x) (f x)), ∑' j, ‖c j‖ₑ

/-- **`H¹_q` embeds in `L¹`** (§2.1): `‖f‖₁ ≤ ‖f‖_{H¹_q}`. -/
theorem eLpNorm_one_le_atomicNorm {μ : Measure X} {q : ℝ≥0∞} (hq : 1 < q) (f : X → ℂ) :
    eLpNorm f 1 μ ≤ atomicNorm μ q f := by
  sorry

/-- **Monotonicity in the exponent** (§2.1): for `q₂ ≤ q₁`, `‖f‖_{H¹_{q₂}} ≤ ‖f‖_{H¹_{q₁}}`. -/
theorem atomicNorm_anti {μ : Measure X} {q₁ q₂ : ℝ≥0∞} (hq₂ : 1 < q₂) (hq : q₂ ≤ q₁)
    (f : X → ℂ) : atomicNorm μ q₂ f ≤ atomicNorm μ q₁ f := by
  sorry

/-- **Functions on a ball** (§2.1): a mean-zero `f ∈ L^q` vanishing outside a ball `B` has
`‖f‖_{H¹_q} ≤ μ(B)^{1 − 1/q}‖f‖_q`. -/
theorem atomicNorm_le_of_ball {μ : Measure X} {q : ℝ≥0∞} (hq : 1 < q) {f : X → ℂ} {z : X} {r : ℝ}
    (hr : 0 < r) (hf : MemLp f q μ) (hfB : ∀ᵐ x ∂μ, x ∉ ball z r → f x = 0)
    (hf₀ : ∫ x, f x ∂μ = 0) :
    atomicNorm μ q f ≤ μ (ball z r) ^ (1 - q.toReal⁻¹) * eLpNorm f q μ := by
  sorry

/-- **Vanishing mean** (§2.1): if `μ(X) = ∞`, every `f ∈ H¹_q(X)` has `∫ f = 0`. -/
theorem integral_eq_zero_of_atomicNorm_lt_top {μ : Measure X} (hμX : μ univ = ⊤) {q : ℝ≥0∞}
    (hq : 1 < q) {f : X → ℂ} (hf : atomicNorm μ q f < ⊤) : ∫ x, f x ∂μ = 0 := by
  sorry

/-- **Independence of the exponent** (§2.2; Coifman–Weiss (1977)): for `1 < q < ∞`,
`‖f‖_{H¹_∞} ≤ C(D, q)‖f‖_{H¹_q}`. -/
theorem exists_atomicNorm_top_le (D : ℝ≥0) {q : ℝ≥0∞} (hq : 1 < q) (hq' : q < ⊤) :
    ∃ C : ℝ≥0, ∀ {X : Type u} [MetricSpace X] [MeasurableSpace X] [BorelSpace X]
      {μ : Measure X} [IsLocallyFiniteMeasure μ] [μ.IsOpenPosMeasure], IsDoubling μ D → ∀ f : X → ℂ,
        atomicNorm μ ⊤ f ≤ C * atomicNorm μ q f := by
  sorry

/-- **Singular integrals on `H¹`** (§2.3; Coifman–Weiss (1977)): `‖Tf‖₁ ≤ C‖f‖_{H¹}` for
`f ∈ L² ∩ H¹`, with `C` depending only on `D`, `C_K`, `ε` and `‖T‖`. -/
theorem CZOperator.exists_eLpNorm_one_le_atomicNorm (D : ℝ≥0) (CK ε N : ℝ) (hε : 0 < ε) :
    ∃ C : ℝ≥0, ∀ {X : Type u} [MetricSpace X] [MeasurableSpace X] [BorelSpace X]
      {μ : Measure X} [IsLocallyFiniteMeasure μ] [μ.IsOpenPosMeasure],
        IsDoubling μ D → ∀ T : CZOperator μ, T.bound ≤ CK →
        ε ≤ T.exponent → ‖T.toL2‖ ≤ N → ∀ f : Lp ℂ 2 μ,
          eLpNorm (T.toL2 f) 1 μ ≤ C * atomicNorm μ ⊤ f := by
  sorry

end Layer2

/-! ## Layer 3: the real Hardy space of `ℝⁿ` -/

section Layer3

variable {n : ℕ}

/-- The **smooth maximal function** `M_φ f(x) = sup_{t > 0} |φ_t * f(x)|`, with
`φ_t(x) = t^{−n} φ(x/t)` (§3.1). -/
def smoothMaximalFunction (φ : 𝓢(EuclideanSpace ℝ (Fin n), ℂ))
    (f : EuclideanSpace ℝ (Fin n) → ℂ) (x : EuclideanSpace ℝ (Fin n)) : ℝ≥0∞ :=
  ⨆ (t : ℝ) (_ : 0 < t), ‖∫ y, (((t ^ n)⁻¹ : ℝ) : ℂ) * φ (t⁻¹ • (x - y)) * f y‖ₑ

/-- The **Poisson kernel** `P_t(x) = c_n t (t² + |x|²)^{−(n+1)/2}`, with
`c_n = Γ((n + 1)/2)/π^{(n+1)/2}` so that `∫ P_t = 1` (Conventions). -/
def poissonKernel (n : ℕ) (t : ℝ) (x : EuclideanSpace ℝ (Fin n)) : ℝ :=
  Real.Gamma (((n : ℝ) + 1) / 2) / Real.pi ^ (((n : ℝ) + 1) / 2) * t /
    (t ^ 2 + ‖x‖ ^ 2) ^ (((n : ℝ) + 1) / 2)

/-- The **Poisson maximal function** `P^* f(x) = sup_{t > 0} |P_t * f(x)|` (§3.1). -/
def poissonMaximalFunction (f : EuclideanSpace ℝ (Fin n) → ℂ) (x : EuclideanSpace ℝ (Fin n)) :
    ℝ≥0∞ :=
  ⨆ (t : ℝ) (_ : 0 < t), ‖∫ y, (poissonKernel n t (x - y) : ℂ) * f y‖ₑ

/-- **The smooth maximal characterization** (§3.1, items 1 and 3; Fefferman–Stein (1972)): for
`φ ∈ 𝒮` with `∫ φ ≠ 0` and `f ∈ L¹`, `‖f‖_{H¹} ≈ ‖M_φ f‖₁`. -/
theorem exists_atomicNorm_le_smoothMaximalFunction (φ : 𝓢(EuclideanSpace ℝ (Fin n), ℂ))
    (hφ : ∫ x, φ x ≠ 0) :
    ∃ C : ℝ≥0, ∀ f : EuclideanSpace ℝ (Fin n) → ℂ, Integrable f →
      atomicNorm volume ⊤ f ≤ C * ∫⁻ x, smoothMaximalFunction φ f x ∧
        ∫⁻ x, smoothMaximalFunction φ f x ≤ C * atomicNorm volume ⊤ f := by
  sorry

/-- **The Poisson maximal characterization** (§3.1, items 1 and 4): for `f ∈ L¹`,
`‖f‖_{H¹} ≈ ‖P^* f‖₁`. -/
theorem exists_atomicNorm_le_poissonMaximalFunction (n : ℕ) :
    ∃ C : ℝ≥0, ∀ f : EuclideanSpace ℝ (Fin n) → ℂ, Integrable f →
      atomicNorm volume ⊤ f ≤ C * ∫⁻ x, poissonMaximalFunction f x ∧
        ∫⁻ x, poissonMaximalFunction f x ≤ C * atomicNorm volume ⊤ f := by
  sorry

/-- The **grand maximal function** `𝓜_N f(x) = sup_{φ ∈ 𝔉_N} sup_{|x − y| < t} |φ_t * f(y)|` (§3.1),
with `𝔉_N` the Schwartz functions whose seminorms `sup_x |x|^k ‖D^m φ(x)‖`, `k, m ≤ N`, are at
most `1`. -/
def grandMaximalFunction (N : ℕ) (f : EuclideanSpace ℝ (Fin n) → ℂ)
    (x : EuclideanSpace ℝ (Fin n)) : ℝ≥0∞ :=
  ⨆ (φ : 𝓢(EuclideanSpace ℝ (Fin n), ℂ)) (_ : ∀ k ≤ N, ∀ m ≤ N, SchwartzMap.seminorm ℝ k m φ ≤ 1)
    (y : EuclideanSpace ℝ (Fin n)) (t : ℝ) (_ : 0 < t) (_ : dist x y < t),
      ‖∫ z, (((t ^ n)⁻¹ : ℝ) : ℂ) * φ (t⁻¹ • (y - z)) * f z‖ₑ

/-- **The grand maximal characterization** (§3.1, items 1 and 2; Fefferman–Stein (1972)): for
`N ≥ N₀(n)` and `f ∈ L¹`, `‖f‖_{H¹} ≈ ‖𝓜_N f‖₁`. -/
theorem exists_atomicNorm_le_grandMaximalFunction (n : ℕ) :
    ∃ N₀ : ℕ, ∀ N ≥ N₀, ∃ C : ℝ≥0, ∀ f : EuclideanSpace ℝ (Fin n) → ℂ, Integrable f →
      atomicNorm volume ⊤ f ≤ C * ∫⁻ x, grandMaximalFunction N f x ∧
        ∫⁻ x, grandMaximalFunction N f x ≤ C * atomicNorm volume ⊤ f := by
  sorry

/-- `g` is the `j`-th **Riesz transform** of `f` in the Fourier sense (§3.2):
`𝓕g(ξ) = −iξ_j/|ξ| · 𝓕f(ξ)` for every `ξ ≠ 0`. -/
def IsRieszTransform (j : Fin n) (f g : EuclideanSpace ℝ (Fin n) → ℂ) : Prop :=
  ∀ ξ : EuclideanSpace ℝ (Fin n), ξ ≠ 0 → 𝓕 g ξ = -Complex.I * ((ξ j / ‖ξ‖ : ℝ) : ℂ) * 𝓕 f ξ

/-- **The Riesz transform characterization, sufficiency** (§3.2; Fefferman–Stein (1972)):
`‖f‖_{H¹} ≤ C(n)(‖f‖₁ + Σ_j ‖R_j f‖₁)`. -/
theorem exists_atomicNorm_le_rieszTransform (n : ℕ) :
    ∃ C : ℝ≥0, ∀ (f : EuclideanSpace ℝ (Fin n) → ℂ) (g : Fin n → EuclideanSpace ℝ (Fin n) → ℂ),
      Integrable f → (∀ j, Integrable (g j)) → (∀ j, IsRieszTransform j f (g j)) →
        atomicNorm volume ⊤ f ≤ C * (eLpNorm f 1 volume + ∑ j, eLpNorm (g j) 1 volume) := by
  sorry

/-- **The Riesz transform characterization, necessity** (§3.2): every `f ∈ H¹(ℝⁿ)` has integrable
Riesz transforms with `‖f‖₁ + Σ_j ‖R_j f‖₁ ≤ C(n)‖f‖_{H¹}`. -/
theorem exists_rieszTransform_of_atomicNorm_lt_top (n : ℕ) :
    ∃ C : ℝ≥0, ∀ f : EuclideanSpace ℝ (Fin n) → ℂ, atomicNorm volume ⊤ f < ⊤ →
      ∃ g : Fin n → EuclideanSpace ℝ (Fin n) → ℂ,
        (∀ j, Integrable (g j) ∧ IsRieszTransform j f (g j)) ∧
        eLpNorm f 1 volume + ∑ j, eLpNorm (g j) 1 volume ≤ C * atomicNorm volume ⊤ f := by
  sorry

/-- **Lower semicontinuity** (§3.3): if `f_k → f` in `L¹`, then
`‖f‖_{H¹} ≤ C(n) lim inf_k ‖f_k‖_{H¹}`. -/
theorem exists_atomicNorm_le_liminf (n : ℕ) :
    ∃ C : ℝ≥0, ∀ (f : EuclideanSpace ℝ (Fin n) → ℂ) (F : ℕ → EuclideanSpace ℝ (Fin n) → ℂ),
      Integrable f → (∀ k, Integrable (F k)) →
      Tendsto (fun k => eLpNorm (F k - f) 1 volume) atTop (nhds 0) →
        atomicNorm volume ⊤ f ≤ C * liminf (fun k => atomicNorm volume ⊤ (F k)) atTop := by
  sorry

end Layer3

/-! ## Layer 4: `BMO` and the duality with `H¹` -/

section Layer4

variable {X : Type*} [MetricSpace X] [MeasurableSpace X] [BorelSpace X]

/-- The **`BMO` seminorm** `‖b‖_{BMO} = sup_B ⨍_B |b − b_B|` over open balls (§4.1). -/
def bmoSeminorm (μ : Measure X) (b : X → ℂ) : ℝ≥0∞ :=
  ⨆ (z : X) (r : ℝ) (_ : 0 < r), ⨍⁻ x in ball z r, ‖b x - ⨍ y in ball z r, b y ∂μ‖ₑ ∂μ

/-- **John–Nirenberg on `X`** (§4.1): `μ({x ∈ B : |b − b_B| > s}) ≤ C exp(−cs/‖b‖_{BMO}) μ(B)`,
with `c, C > 0` depending only on `D`. -/
theorem exists_johnNirenberg (D : ℝ≥0) :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ {X : Type u} [MetricSpace X] [MeasurableSpace X] [BorelSpace X]
      {μ : Measure X} [IsLocallyFiniteMeasure μ] [μ.IsOpenPosMeasure],
        IsDoubling μ D → ∀ b : X → ℂ, LocallyIntegrable b μ →
        bmoSeminorm μ b < ⊤ → ∀ (z : X) (r s : ℝ), 0 < r → 0 < s →
          μ {x ∈ ball z r | s < ‖b x - ⨍ y in ball z r, b y ∂μ‖} ≤
            ENNReal.ofReal (C * Real.exp (-c * s / (bmoSeminorm μ b).toReal)) * μ (ball z r) := by
  sorry

/-- **The pairing on atoms** (§4.2): for a `(1, ∞)`-atom `a` on a ball, `|∫ a b| ≤ ‖b‖_{BMO}`. -/
theorem enorm_integral_mul_le_bmoSeminorm {μ : Measure X} {a b : X → ℂ}
    (ha : IsBallAtom μ ⊤ a) (hb : LocallyIntegrable b μ) :
    ‖∫ x, a x * b x ∂μ‖ₑ ≤ bmoSeminorm μ b := by
  sorry

/-- **Representation of functionals** (§4.2; Coifman–Weiss (1977)): if `μ(X) = ∞`, a linear
functional bounded by `N ‖·‖_{H¹}` on the finite combinations of `(1, ∞)`-atoms is `f ↦ ∫ f b`
there, for a `b ∈ BMO(X)` with `‖b‖_{BMO} ≤ C(D) N`. -/
theorem exists_bmo_of_le_atomicNorm (D : ℝ≥0) :
    ∃ C : ℝ≥0, ∀ {X : Type u} [MetricSpace X] [MeasurableSpace X] [BorelSpace X]
      {μ : Measure X} [IsLocallyFiniteMeasure μ] [μ.IsOpenPosMeasure], IsDoubling μ D → μ univ = ⊤ →
        ∀ (N : ℝ≥0) (ℓ : (X → ℂ) →ₗ[ℂ] ℂ),
          (∀ f ∈ Submodule.span ℂ {a | IsBallAtom μ ⊤ a}, ‖ℓ f‖ₑ ≤ N * atomicNorm μ ⊤ f) →
            ∃ b : X → ℂ, LocallyIntegrable b μ ∧ bmoSeminorm μ b ≤ C * N ∧
              ∀ f ∈ Submodule.span ℂ {a | IsBallAtom μ ⊤ a}, ℓ f = ∫ x, f x * b x ∂μ := by
  sorry

/-- **The pairing** (§4.2): `|∫ f b| ≤ C(D)‖f‖_{H¹}(‖b‖_{BMO} + |b_X|)` for bounded `f` vanishing
outside a ball, with `∫ f = 0` when `μ(X) = ∞`. When `μ(X) = ∞` the average `b_X` is `0` in Lean,
as the README's convention requires. -/
theorem exists_enorm_integral_mul_le (D : ℝ≥0) :
    ∃ C : ℝ≥0, ∀ {X : Type u} [MetricSpace X] [MeasurableSpace X] [BorelSpace X]
      {μ : Measure X} [IsLocallyFiniteMeasure μ] [μ.IsOpenPosMeasure],
        IsDoubling μ D → ∀ f b : X → ℂ, MemLp f ⊤ μ →
        (∃ (z : X) (r : ℝ), ∀ᵐ x ∂μ, x ∉ ball z r → f x = 0) →
          (μ univ = ⊤ → ∫ x, f x ∂μ = 0) → LocallyIntegrable b μ →
            ‖∫ x, f x * b x ∂μ‖ₑ ≤
              C * atomicNorm μ ⊤ f * (bmoSeminorm μ b + ‖⨍ x, b x ∂μ‖ₑ) := by
  sorry

/-- **Representation of functionals when `μ(X) < ∞`** (§4.2): a linear functional bounded by
`N ‖·‖_{H¹}` on the finite combinations of `(1, ∞)`-atoms is `f ↦ ∫ f b` there, for an integrable
`b` with `‖b‖_{BMO} + |b_X| ≤ C(D) N`. -/
theorem exists_bmo_of_le_atomicNorm_of_lt_top (D : ℝ≥0) :
    ∃ C : ℝ≥0, ∀ {X : Type u} [MetricSpace X] [MeasurableSpace X] [BorelSpace X]
      {μ : Measure X} [IsLocallyFiniteMeasure μ] [μ.IsOpenPosMeasure], IsDoubling μ D → μ univ < ⊤ →
        ∀ (N : ℝ≥0) (ℓ : (X → ℂ) →ₗ[ℂ] ℂ),
          (∀ f ∈ Submodule.span ℂ {a | IsAtom μ ⊤ a}, ‖ℓ f‖ₑ ≤ N * atomicNorm μ ⊤ f) →
            ∃ b : X → ℂ, Integrable b μ ∧ bmoSeminorm μ b + ‖⨍ x, b x ∂μ‖ₑ ≤ C * N ∧
              ∀ f ∈ Submodule.span ℂ {a | IsAtom μ ⊤ a}, ℓ f = ∫ x, f x * b x ∂μ := by
  sorry

/-- **The Fefferman–Stein decomposition** (§4.2; Fefferman–Stein (1972)), in its dual form: every
`b ∈ BMO(ℝⁿ)` has bounded `φ₀, …, φ_n` with `Σ_j ‖φ_j‖_∞ ≤ C(n)‖b‖_{BMO}` and
`∫ f b = ∫ f φ₀ − Σ_j ∫ (R_j f) φ_j` for the finite combinations `f` of `(1, ∞)`-atoms; this is
`b = φ₀ + Σ_j R_jφ_j` modulo constants, by `∫ (R_j f) φ = −∫ f R_jφ`. -/
theorem exists_feffermanStein_decomposition (n : ℕ) :
    ∃ C : ℝ≥0, ∀ b : EuclideanSpace ℝ (Fin n) → ℂ, LocallyIntegrable b →
      bmoSeminorm volume b < ⊤ →
        ∃ (φ₀ : EuclideanSpace ℝ (Fin n) → ℂ) (φ : Fin n → EuclideanSpace ℝ (Fin n) → ℂ),
          MemLp φ₀ ⊤ ∧ (∀ j, MemLp (φ j) ⊤) ∧
          eLpNorm φ₀ ⊤ volume + ∑ j, eLpNorm (φ j) ⊤ volume ≤ C * bmoSeminorm volume b ∧
          ∀ (f : EuclideanSpace ℝ (Fin n) → ℂ) (g : Fin n → EuclideanSpace ℝ (Fin n) → ℂ),
            f ∈ Submodule.span ℂ {a | IsBallAtom volume ⊤ a} → (∀ j, Integrable (g j)) →
            (∀ j, IsRieszTransform j f (g j)) →
              ∫ x, f x * b x = ∫ x, f x * φ₀ x - ∑ j, ∫ x, g j x * φ j x := by
  sorry

/-- **Interpolation** (§4.3): if `μ(X) = ∞`, `T` is bounded on `L^{p₁}` with `‖T‖ ≤ N`, and
`‖Tf‖₁ ≤ A‖f‖_{H¹}` on the finite combinations of `(1, ∞)`-atoms, then `‖Tf‖_p ≤ C‖f‖_p` for
`1 < p < p₁`, with `C` depending only on `D`, `p`, `p₁`, `A` and `N`. -/
theorem exists_eLpNorm_le_of_atomicNorm (D : ℝ≥0) {p p₁ : ℝ≥0∞} [Fact (1 ≤ p₁)] (hp : 1 < p)
    (hpp₁ : p < p₁) (hp₁ : p₁ < ⊤) (A N : ℝ≥0) :
    ∃ C : ℝ≥0, ∀ {X : Type u} [MetricSpace X] [MeasurableSpace X] [BorelSpace X]
      {μ : Measure X} [IsLocallyFiniteMeasure μ] [μ.IsOpenPosMeasure], IsDoubling μ D → μ univ = ⊤ →
        ∀ T : Lp ℂ p₁ μ →L[ℂ] Lp ℂ p₁ μ, ‖T‖ ≤ N →
          (∀ f : Lp ℂ p₁ μ, (∃ g ∈ Submodule.span ℂ {a | IsBallAtom μ ⊤ a}, ⇑f =ᵐ[μ] g) →
            eLpNorm (T f) 1 μ ≤ A * atomicNorm μ ⊤ f) →
          ∀ f : Lp ℂ p₁ μ, MemLp f p μ → eLpNorm (T f) p μ ≤ C * eLpNorm f p μ := by
  sorry

end Layer4

/-! ## Layers 5 and 6: Muckenhoupt weights -/

section Weights

variable {X : Type*} [MetricSpace X] [MeasurableSpace X] [BorelSpace X]

/-- A **weight** (Conventions): a measurable `w`, positive almost everywhere and integrable on
balls. -/
def IsWeight (μ : Measure X) (w : X → ℝ≥0∞) : Prop :=
  AEMeasurable w μ ∧ (∀ᵐ x ∂μ, 0 < w x) ∧ ∀ (z : X) (r : ℝ), ∫⁻ x in ball z r, w x ∂μ < ⊤

/-- The **`A_p` constant** `[w]_{A_p} = sup_B (⨍_B w)(⨍_B w^{1−p′})^{p−1}` for `1 < p < ∞` (§5.1),
with `1 − p′ = −1/(p − 1)`. -/
def apConst (μ : Measure X) (p : ℝ) (w : X → ℝ≥0∞) : ℝ≥0∞ :=
  ⨆ (z : X) (r : ℝ) (_ : 0 < r),
    (⨍⁻ x in ball z r, w x ∂μ) * (⨍⁻ x in ball z r, w x ^ (-(p - 1)⁻¹) ∂μ) ^ (p - 1)

/-- **Reverse Hölder** (§5.2): for `w ∈ A_p` there are `ε > 0` and `C`, depending only on `D`, `p`
and `[w]_{A_p}`, with `(⨍_B w^{1+ε})^{1/(1+ε)} ≤ C ⨍_B w`. -/
theorem exists_reverseHolder (D : ℝ≥0) {p : ℝ} (hp : 1 < p) (K : ℝ≥0) :
    ∃ ε C : ℝ, 0 < ε ∧ ∀ {X : Type u} [MetricSpace X] [MeasurableSpace X] [BorelSpace X]
      {μ : Measure X} [IsLocallyFiniteMeasure μ] [μ.IsOpenPosMeasure],
        IsDoubling μ D → ∀ w : X → ℝ≥0∞, IsWeight μ w →
        apConst μ p w ≤ K → ∀ (z : X) (r : ℝ), 0 < r →
          (⨍⁻ x in ball z r, w x ^ (1 + ε) ∂μ) ^ (1 + ε)⁻¹ ≤
            ENNReal.ofReal C * ⨍⁻ x in ball z r, w x ∂μ := by
  sorry

/-- **Openness** (§5.2): `A_p ⊆ A_{p−δ}`, with `δ` and the constant depending only on `D`, `p` and
`[w]_{A_p}`. -/
theorem exists_apConst_sub_le (D : ℝ≥0) {p : ℝ} (hp : 1 < p) (K : ℝ≥0) :
    ∃ δ : ℝ, 0 < δ ∧ δ < p - 1 ∧ ∃ K' : ℝ≥0, ∀ {X : Type u} [MetricSpace X] [MeasurableSpace X]
      [BorelSpace X] {μ : Measure X} [IsLocallyFiniteMeasure μ] [μ.IsOpenPosMeasure],
        IsDoubling μ D → ∀ w : X → ℝ≥0∞, IsWeight μ w → apConst μ p w ≤ K →
          apConst μ (p - δ) w ≤ K' := by
  sorry

/-- **Muckenhoupt's theorem, the bound** (§5.2; Muckenhoupt (1972)): for `1 < p < ∞` and
`[w]_{A_p} ≤ K`, `∫ (Mf)^p w ≤ C ∫ |f|^p w`, with `C` depending only on `D`, `p` and `K`. -/
theorem exists_lintegral_uncenteredMaximalFunction_rpow_mul_le (D : ℝ≥0) {p : ℝ} (hp : 1 < p)
    (K : ℝ≥0) :
    ∃ C : ℝ≥0, ∀ {X : Type u} [MetricSpace X] [MeasurableSpace X] [BorelSpace X]
      {μ : Measure X} [IsLocallyFiniteMeasure μ] [μ.IsOpenPosMeasure],
        IsDoubling μ D → ∀ w : X → ℝ≥0∞, IsWeight μ w →
        apConst μ p w ≤ K → ∀ f : X → ℂ, AEStronglyMeasurable f μ →
          ∫⁻ x, uncenteredMaximalFunction μ f x ^ p * w x ∂μ ≤
            C * ∫⁻ x, ‖f x‖ₑ ^ p * w x ∂μ := by
  sorry

/-- **Muckenhoupt's theorem, the characterization** (§5.2): for `1 < p < ∞`, the maximal function is
bounded on `Lᵖ(w dμ)` exactly when `w ∈ A_p`. This is the qualitative form on one space; the
constant is in `exists_lintegral_uncenteredMaximalFunction_rpow_mul_le`. -/
theorem muckenhoupt {μ : Measure X} {D : ℝ≥0} (hD : IsDoubling μ D) [IsLocallyFiniteMeasure μ]
    [μ.IsOpenPosMeasure] {p : ℝ} (hp : 1 < p) {w : X → ℝ≥0∞} (hw : IsWeight μ w) :
    (∃ C : ℝ≥0, ∀ f : X → ℂ, AEStronglyMeasurable f μ →
      ∫⁻ x, uncenteredMaximalFunction μ f x ^ p * w x ∂μ ≤ C * ∫⁻ x, ‖f x‖ₑ ^ p * w x ∂μ) ↔
      apConst μ p w < ⊤ := by
  sorry

/-- **`A∞`** (§5.3, items 1 and 3): for a weight `w` with `w dμ` doubling, `w ∈ A_p` for some
`p < ∞` exactly when `w(E)/w(B) ≤ C (μ(E)/μ(B))^δ` for some `C, δ > 0`, all balls `B` and all
measurable `E ⊆ B`. This is the qualitative form on one space. -/
theorem exists_apConst_lt_top_iff {μ : Measure X} {D D' : ℝ≥0} (hD : IsDoubling μ D)
    [IsLocallyFiniteMeasure μ] [μ.IsOpenPosMeasure] {w : X → ℝ≥0∞} (hw : IsWeight μ w)
    (hwD : IsDoubling (μ.withDensity w) D') :
    (∃ p : ℝ, 1 < p ∧ apConst μ p w < ⊤) ↔
      ∃ (C : ℝ≥0) (δ : ℝ), 0 < δ ∧ ∀ (z : X) (r : ℝ), 0 < r → ∀ E ⊆ ball z r, MeasurableSet E →
        ∫⁻ x in E, w x ∂μ ≤ C * (μ E / μ (ball z r)) ^ δ * ∫⁻ x in ball z r, w x ∂μ := by
  sorry

/-- **`A∞`** (§5.3, items 1 and 2): for a weight `w` with `w dμ` doubling, `w ∈ A_p` for some
`p < ∞` exactly when there are `α, β ∈ (0, 1)` with `w(E) ≤ β w(B)` for all balls `B` and all
measurable `E ⊆ B` with `μ(E) ≤ α μ(B)`. This is the qualitative form on one space. -/
theorem exists_apConst_lt_top_iff_measure_le {μ : Measure X} {D D' : ℝ≥0} (hD : IsDoubling μ D)
    [IsLocallyFiniteMeasure μ] [μ.IsOpenPosMeasure] {w : X → ℝ≥0∞} (hw : IsWeight μ w)
    (hwD : IsDoubling (μ.withDensity w) D') :
    (∃ p : ℝ, 1 < p ∧ apConst μ p w < ⊤) ↔
      ∃ α β : ℝ≥0, 0 < α ∧ α < 1 ∧ 0 < β ∧ β < 1 ∧
        ∀ (z : X) (r : ℝ), 0 < r → ∀ E ⊆ ball z r, MeasurableSet E →
          μ E ≤ α * μ (ball z r) → ∫⁻ x in E, w x ∂μ ≤ β * ∫⁻ x in ball z r, w x ∂μ := by
  sorry

/-- **`A∞`** (§5.3, items 1 and 4): for a weight `w` with `w dμ` doubling, `w ∈ A_p` for some
`p < ∞` exactly when `w` satisfies a reverse Hölder inequality
`(⨍_B w^{1+ε})^{1/(1+ε)} ≤ C ⨍_B w` on all balls for some `ε > 0`. This is the qualitative form
on one space. -/
theorem exists_apConst_lt_top_iff_reverseHolder {μ : Measure X} {D D' : ℝ≥0}
    (hD : IsDoubling μ D) [IsLocallyFiniteMeasure μ] [μ.IsOpenPosMeasure] {w : X → ℝ≥0∞}
    (hw : IsWeight μ w) (hwD : IsDoubling (μ.withDensity w) D') :
    (∃ p : ℝ, 1 < p ∧ apConst μ p w < ⊤) ↔
      ∃ ε C : ℝ, 0 < ε ∧ ∀ (z : X) (r : ℝ), 0 < r →
        (⨍⁻ x in ball z r, w x ^ (1 + ε) ∂μ) ^ (1 + ε)⁻¹ ≤
          ENNReal.ofReal C * ⨍⁻ x in ball z r, w x ∂μ := by
  sorry

/-- **`A∞`** (§5.3, items 1 and 5): for a weight `w` with `w dμ` doubling, `w ∈ A_p` for some
`p < ∞` exactly when `log w` is integrable on balls and
`sup_B (⨍_B w dμ) exp(−⨍_B log w dμ) < ∞`. This is the qualitative form on one space. -/
theorem exists_apConst_lt_top_iff_exp_log {μ : Measure X} {D D' : ℝ≥0} (hD : IsDoubling μ D)
    [IsLocallyFiniteMeasure μ] [μ.IsOpenPosMeasure] {w : X → ℝ≥0∞} (hw : IsWeight μ w)
    (hwD : IsDoubling (μ.withDensity w) D') :
    (∃ p : ℝ, 1 < p ∧ apConst μ p w < ⊤) ↔
      ∃ C : ℝ, ∀ (z : X) (r : ℝ), 0 < r →
        IntegrableOn (fun x => Real.log (w x).toReal) (ball z r) μ ∧
          (⨍⁻ x in ball z r, w x ∂μ).toReal *
            Real.exp (-(⨍ x in ball z r, Real.log (w x).toReal ∂μ)) ≤ C := by
  sorry

/-- **Weighted bounds for singular integrals** (§6.2; Coifman–Fefferman (1974) on `ℝⁿ`): for
`w ∈ A_p`, `‖Tf‖_{Lᵖ(w)} ≤ C‖f‖_{Lᵖ(w)}` for bounded `f` vanishing outside a ball, with `C`
depending only on `D`, `p`, `[w]_{A_p}`, `C_K`, `ε` and `‖T‖`. -/
theorem CZOperator.exists_weighted_le (D : ℝ≥0) (CK ε N : ℝ) (hε : 0 < ε) {p : ℝ} (hp : 1 < p)
    (K : ℝ≥0) :
    ∃ C : ℝ≥0, ∀ {X : Type u} [MetricSpace X] [MeasurableSpace X] [BorelSpace X]
      {μ : Measure X} [IsLocallyFiniteMeasure μ] [μ.IsOpenPosMeasure],
        IsDoubling μ D → ∀ T : CZOperator μ, T.bound ≤ CK →
        ε ≤ T.exponent → ‖T.toL2‖ ≤ N → ∀ w : X → ℝ≥0∞, IsWeight μ w → apConst μ p w ≤ K →
          ∀ f : Lp ℂ 2 μ, MemLp f ⊤ μ → (∃ (z : X) (r : ℝ), ∀ᵐ x ∂μ, x ∉ ball z r → f x = 0) →
            ∫⁻ x, ‖T.toL2 f x‖ₑ ^ p * w x ∂μ ≤ C * ∫⁻ x, ‖f x‖ₑ ^ p * w x ∂μ := by
  sorry

/-- **Rubio de Francia's extrapolation theorem** (§6.3), from an exponent `p₀ > 1`: an inequality
`∫ f^{p₀} w ≤ Φ([w]_{A_{p₀}}) ∫ g^{p₀} w` for all `w ∈ A_{p₀}`, with `Φ` nondecreasing, gives
`∫ f^p w ≤ Ψ([w]_{A_p}) ∫ g^p w` for all `w ∈ A_p`, on the pairs with finite left side. -/
theorem exists_extrapolation (D : ℝ≥0) {p₀ p : ℝ} (hp₀ : 1 < p₀) (hp : 1 < p)
    (Φ : ℝ≥0∞ → ℝ≥0∞) (hΦ : Monotone Φ) (hΦ' : ∀ K < ⊤, Φ K < ⊤) :
    ∃ Ψ : ℝ≥0∞ → ℝ≥0∞, (∀ K < ⊤, Ψ K < ⊤) ∧
      ∀ {X : Type u} [MetricSpace X] [MeasurableSpace X] [BorelSpace X]
        {μ : Measure X} [IsLocallyFiniteMeasure μ] [μ.IsOpenPosMeasure],
        IsDoubling μ D →
        ∀ pairs : Set ((X → ℝ≥0∞) × (X → ℝ≥0∞)),
          (∀ fg ∈ pairs, AEMeasurable fg.1 μ ∧ AEMeasurable fg.2 μ) →
          (∀ w : X → ℝ≥0∞, IsWeight μ w → apConst μ p₀ w < ⊤ → ∀ fg ∈ pairs,
            ∫⁻ x, fg.1 x ^ p₀ * w x ∂μ < ⊤ →
              ∫⁻ x, fg.1 x ^ p₀ * w x ∂μ ≤ Φ (apConst μ p₀ w) * ∫⁻ x, fg.2 x ^ p₀ * w x ∂μ) →
          ∀ w : X → ℝ≥0∞, IsWeight μ w → apConst μ p w < ⊤ → ∀ fg ∈ pairs,
            ∫⁻ x, fg.1 x ^ p * w x ∂μ < ⊤ →
              ∫⁻ x, fg.1 x ^ p * w x ∂μ ≤ Ψ (apConst μ p w) * ∫⁻ x, fg.2 x ^ p * w x ∂μ := by
  sorry

end Weights

/-! ## Layer 7: Carleson measures -/

section Layer7

variable {n : ℕ}

/-- The **Carleson norm** `‖ν‖_C = sup_B ν(S(B))/|B|`, with `S(B) = B × (0, r)` for `B = B(x, r)`
(§7.1). -/
def carlesonNorm (ν : Measure (EuclideanSpace ℝ (Fin n) × ℝ)) : ℝ≥0∞ :=
  ⨆ (x : EuclideanSpace ℝ (Fin n)) (r : ℝ) (_ : 0 < r),
    ν (ball x r ×ˢ Ioo 0 r) / volume (ball x r)

/-- The **nontangential maximal function** `NF(x) = sup_{|x − y| < t} |F(y, t)|` (Conventions). -/
def nontangentialMaximalFunction (F : EuclideanSpace ℝ (Fin n) × ℝ → ℂ)
    (x : EuclideanSpace ℝ (Fin n)) : ℝ≥0∞ :=
  ⨆ (y : EuclideanSpace ℝ (Fin n)) (t : ℝ) (_ : 0 < t) (_ : dist x y < t), ‖F (y, t)‖ₑ

/-- **Tents** (§7.1): `ν(T(O)) ≤ C(n)‖ν‖_C |O|` for open `O` of finite measure, where
`T(O) = {(y, t) : B(y, t) ⊆ O}`. -/
theorem exists_measure_tent_le (n : ℕ) :
    ∃ C : ℝ≥0, ∀ (ν : Measure (EuclideanSpace ℝ (Fin n) × ℝ)) (O : Set (EuclideanSpace ℝ (Fin n))),
      IsOpen O → volume O < ⊤ →
        ν {q | 0 < q.2 ∧ ball q.1 q.2 ⊆ O} ≤ C * carlesonNorm ν * volume O := by
  sorry

/-- **Carleson's embedding** (§7.1; Carleson (1962)): `∫ |F| dν ≤ C(n)‖ν‖_C ∫ NF`. -/
theorem exists_lintegral_le_carlesonNorm_mul (n : ℕ) :
    ∃ C : ℝ≥0, ∀ (ν : Measure (EuclideanSpace ℝ (Fin n) × ℝ))
      (F : EuclideanSpace ℝ (Fin n) × ℝ → ℂ), ν {q | q.2 ≤ 0} = 0 → Measurable F →
        ∫⁻ q, ‖F q‖ₑ ∂ν ≤ C * carlesonNorm ν * ∫⁻ x, nontangentialMaximalFunction F x := by
  sorry

/-- The measure `|ψ_t * b(y)|² dy dt/t` on the upper half-space (§7.2). -/
def squareFunctionMeasure (ψ : 𝓢(EuclideanSpace ℝ (Fin n), ℂ))
    (b : EuclideanSpace ℝ (Fin n) → ℂ) : Measure (EuclideanSpace ℝ (Fin n) × ℝ) :=
  (volume : Measure (EuclideanSpace ℝ (Fin n) × ℝ)).withDensity fun q =>
    if 0 < q.2 then
      ‖∫ x, (((q.2 ^ n)⁻¹ : ℝ) : ℂ) * ψ (q.2⁻¹ • (q.1 - x)) * b x‖ₑ ^ 2 / ENNReal.ofReal q.2
    else 0

/-- **`BMO` functions give Carleson measures** (§7.2; Fefferman–Stein (1972)): for `ψ ∈ 𝒮` with
`∫ ψ = 0`, `‖|ψ_t * b|² dy dt/t‖_C ≤ C(n, ψ)‖b‖²_{BMO}`. -/
theorem exists_carlesonNorm_squareFunctionMeasure_le (ψ : 𝓢(EuclideanSpace ℝ (Fin n), ℂ))
    (hψ : ∫ x, ψ x = 0) :
    ∃ C : ℝ≥0, ∀ b : EuclideanSpace ℝ (Fin n) → ℂ, LocallyIntegrable b →
      carlesonNorm (squareFunctionMeasure ψ b) ≤ C * bmoSeminorm volume b ^ 2 := by
  sorry

/-- The **area functional** `A(F)(x) = (∫∫_{Γ(x)} |F(y, t)|² dy dt/t^{n+1})^{1/2}` (§7.3). -/
def areaFunctional (F : EuclideanSpace ℝ (Fin n) × ℝ → ℂ) (x : EuclideanSpace ℝ (Fin n)) : ℝ≥0∞ :=
  (∫⁻ q in {q : EuclideanSpace ℝ (Fin n) × ℝ | 0 < q.2 ∧ dist x q.1 < q.2},
    ‖F q‖ₑ ^ 2 / ENNReal.ofReal (q.2 ^ (n + 1))) ^ (1 / 2 : ℝ)

/-- The **Carleson functional** `C(G)(x) = sup_{B ∋ x} (|B|^{−1} ∫∫_{S(B)} |G|² dy dt/t)^{1/2}`
(§7.3). -/
def carlesonFunctional (G : EuclideanSpace ℝ (Fin n) × ℝ → ℂ) (x : EuclideanSpace ℝ (Fin n)) :
    ℝ≥0∞ :=
  ⨆ (z : EuclideanSpace ℝ (Fin n)) (r : ℝ) (_ : x ∈ ball z r), ((volume (ball z r))⁻¹ *
    ∫⁻ q in ball z r ×ˢ Ioo 0 r, ‖G q‖ₑ ^ 2 / ENNReal.ofReal q.2) ^ (1 / 2 : ℝ)

/-- **The pairing of tent spaces** (§7.3; Coifman–Meyer–Stein (1985)):
`∫∫ |FG| dy dt/t ≤ C(n) ∫ A(F)C(G) dx`. -/
theorem exists_tent_pairing_le (n : ℕ) :
    ∃ C : ℝ≥0, ∀ F G : EuclideanSpace ℝ (Fin n) × ℝ → ℂ, Measurable F → Measurable G →
      ∫⁻ q in {q : EuclideanSpace ℝ (Fin n) × ℝ | 0 < q.2}, ‖F q‖ₑ * ‖G q‖ₑ / ENNReal.ofReal q.2 ≤
        C * ∫⁻ x, areaFunctional F x * carlesonFunctional G x := by
  sorry

/-- `ψ_t * f(y)` as a function of `(y, t)` on the upper half-space (§7.3). -/
def dilateConv (ψ : 𝓢(EuclideanSpace ℝ (Fin n), ℂ)) (f : EuclideanSpace ℝ (Fin n) → ℂ)
    (q : EuclideanSpace ℝ (Fin n) × ℝ) : ℂ :=
  ∫ x, (((q.2 ^ n)⁻¹ : ℝ) : ℂ) * ψ (q.2⁻¹ • (q.1 - x)) * f x

/-- **The area integral** (§7.3): for real, radial, nonzero `ψ ∈ C_c^∞(B(0, 1))` with `∫ ψ = 0`,
`‖f‖_{H¹} ≈ ‖A(ψ_t * f)‖₁` on `L¹`; §7.3's normalization of `ψ` only fixes the constant. -/
theorem exists_atomicNorm_le_areaFunctional (ψ : 𝓢(EuclideanSpace ℝ (Fin n), ℂ))
    (hψ : tsupport ⇑ψ ⊆ ball 0 1) (hre : ∀ x, (ψ x).im = 0) (hrad : ∀ x y, ‖x‖ = ‖y‖ → ψ x = ψ y)
    (hψ₀ : ψ ≠ 0) (hint : ∫ x, ψ x = 0) :
    ∃ C : ℝ≥0, ∀ f : EuclideanSpace ℝ (Fin n) → ℂ, Integrable f →
      atomicNorm volume ⊤ f ≤ C * ∫⁻ x, areaFunctional (dilateConv ψ f) x ∧
        ∫⁻ x, areaFunctional (dilateConv ψ f) x ≤ C * atomicNorm volume ⊤ f := by
  sorry

end Layer7

/-! ## Layer 8: the `T(1)` theorem -/

section Layer8

variable {n : ℕ}

/-- A **standard kernel** on `ℝⁿ` with constant `C_K` and exponent `ε` (§8.1). -/
def IsStandardKernel (K : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n) → ℂ) (CK ε : ℝ) :
    Prop :=
  (∀ x y, x ≠ y → ‖K x y‖ ≤ CK / dist x y ^ n) ∧
  ∀ x y y', x ≠ y → dist y y' ≤ dist x y / 2 →
    ‖K x y - K x y'‖ + ‖K y x - K y' x‖ ≤ CK * dist y y' ^ ε / dist x y ^ ((n : ℝ) + ε)

/-- The bilinear form `B(f, g) = ⟨Tf, g⟩` **has kernel** `K` (§8.1):
`⟨Tf, g⟩ = ∫∫ K(x, y) f(y) g(x) dy dx` for compactly supported `f, g` with disjoint supports. -/
def HasKernel
    (B : 𝓢(EuclideanSpace ℝ (Fin n), ℂ) →ₗ[ℂ] 𝓢(EuclideanSpace ℝ (Fin n), ℂ) →ₗ[ℂ] ℂ)
    (K : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n) → ℂ) : Prop :=
  ∀ f g : 𝓢(EuclideanSpace ℝ (Fin n), ℂ), HasCompactSupport ⇑f → HasCompactSupport ⇑g →
    Disjoint (tsupport ⇑f) (tsupport ⇑g) → B f g = ∫ x, ∫ y, K x y * f y * g x

/-- `φ` is a **normalized bump** at `x₀` of scale `R` with `N` derivatives (§8.1): it is supported
in `B(x₀, R)` and `R^k ‖D^k φ‖ ≤ 1` for `k ≤ N`. -/
def IsNormalizedBump (N : ℕ) (x₀ : EuclideanSpace ℝ (Fin n)) (R : ℝ)
    (φ : 𝓢(EuclideanSpace ℝ (Fin n), ℂ)) : Prop :=
  tsupport ⇑φ ⊆ ball x₀ R ∧ ∀ k ≤ N, ∀ x, R ^ k * ‖iteratedFDeriv ℝ k φ x‖ ≤ 1

/-- The **weak boundedness property** with `N` derivatives and constant `C_W` (§8.1). -/
def HasWeakBoundedness
    (B : 𝓢(EuclideanSpace ℝ (Fin n), ℂ) →ₗ[ℂ] 𝓢(EuclideanSpace ℝ (Fin n), ℂ) →ₗ[ℂ] ℂ)
    (N : ℕ) (CW : ℝ) : Prop :=
  ∀ (x₀ : EuclideanSpace ℝ (Fin n)) (R : ℝ), 0 < R → ∀ φ ψ, IsNormalizedBump N x₀ R φ →
    IsNormalizedBump N x₀ R ψ → ‖B φ ψ‖ ≤ CW * R ^ n

/-- `⟨T1, g⟩ = ⟨Tη, g⟩ + ∫∫ (K(x, y) − K(x₀, y))(1 − η(y)) g(x) dy dx` (§8.1). -/
def pairingOne
    (B : 𝓢(EuclideanSpace ℝ (Fin n), ℂ) →ₗ[ℂ] 𝓢(EuclideanSpace ℝ (Fin n), ℂ) →ₗ[ℂ] ℂ)
    (K : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n) → ℂ) (x₀ : EuclideanSpace ℝ (Fin n))
    (η g : 𝓢(EuclideanSpace ℝ (Fin n), ℂ)) : ℂ :=
  B η g + ∫ x, ∫ y, (K x y - K x₀ y) * (1 - η y) * g x

/-- **`T1 ∈ BMO`** with constant `C₁` (§8.1): `|⟨T1, g⟩| ≤ C₁‖g‖_{H¹}` for mean-zero `g` supported
in `B(x₀, r)` and every compactly supported `η` equal to `1` on `B(x₀, 2r)`. -/
def PairingOneBMO
    (B : 𝓢(EuclideanSpace ℝ (Fin n), ℂ) →ₗ[ℂ] 𝓢(EuclideanSpace ℝ (Fin n), ℂ) →ₗ[ℂ] ℂ)
    (K : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n) → ℂ) (C₁ : ℝ) : Prop :=
  ∀ (x₀ : EuclideanSpace ℝ (Fin n)) (r : ℝ) (g η : 𝓢(EuclideanSpace ℝ (Fin n), ℂ)), 0 < r →
    tsupport ⇑g ⊆ ball x₀ r → ∫ x, g x = 0 → HasCompactSupport ⇑η →
      (∀ y ∈ ball x₀ (2 * r), η y = 1) →
        ‖pairingOne B K x₀ η g‖ ≤ C₁ * (atomicNorm volume ⊤ ⇑g).toReal

/-- **The `T(1)` theorem, sufficiency** (§8.3; David–Journé (1984)): an operator from Schwartz
functions to tempered distributions with a standard kernel, the weak boundedness property, and
`T1, T*1 ∈ BMO` is bounded on `L²`, with
`‖T‖ ≤ C(n, ε)(C_K + C_W + ‖T1‖_{BMO} + ‖T*1‖_{BMO})`. -/
theorem exists_T1 (n : ℕ) :
    ∃ N : ℕ, ∀ ε : ℝ, 0 < ε → ε ≤ 1 → ∃ C : ℝ≥0,
      ∀ (B : 𝓢(EuclideanSpace ℝ (Fin n), ℂ) →ₗ[ℂ] 𝓢(EuclideanSpace ℝ (Fin n), ℂ) →ₗ[ℂ] ℂ)
        (K : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n) → ℂ) (CK CW C₁ C₁' : ℝ),
        0 ≤ CK → 0 ≤ C₁ → 0 ≤ C₁' →
        (∀ g, Continuous fun f => B f g) → (∀ f, Continuous (B f)) → IsStandardKernel K CK ε →
        HasKernel B K → HasWeakBoundedness B N CW → PairingOneBMO B K C₁ →
        PairingOneBMO B.flip (fun x y => K y x) C₁' →
        ∃ S : Lp ℂ 2 (volume : Measure (EuclideanSpace ℝ (Fin n))) →L[ℂ]
            Lp ℂ 2 (volume : Measure (EuclideanSpace ℝ (Fin n))),
          ‖S‖ ≤ C * (CK + CW + C₁ + C₁') ∧ ∀ f g : 𝓢(EuclideanSpace ℝ (Fin n), ℂ),
            B f g = ∫ x, S (f.toLp 2) x * g x := by
  sorry

/-- **The `T(1)` theorem, necessity** (§8.1, §8.3): the form `⟨Sf, g⟩` of an operator `S` bounded on
`L²` with a standard kernel has the weak boundedness property with `C_W = ω_n‖S‖`, and
`T1, T*1 ∈ BMO` with constant `C(n, ε)(C_K + ‖S‖)`. -/
theorem exists_T1_necessity (n : ℕ) :
    ∀ ε : ℝ, 0 < ε → ε ≤ 1 → ∃ C : ℝ≥0,
      ∀ (S : Lp ℂ 2 (volume : Measure (EuclideanSpace ℝ (Fin n))) →L[ℂ]
            Lp ℂ 2 (volume : Measure (EuclideanSpace ℝ (Fin n))))
        (B : 𝓢(EuclideanSpace ℝ (Fin n), ℂ) →ₗ[ℂ] 𝓢(EuclideanSpace ℝ (Fin n), ℂ) →ₗ[ℂ] ℂ)
        (K : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n) → ℂ) (CK : ℝ),
        (∀ f g : 𝓢(EuclideanSpace ℝ (Fin n), ℂ), B f g = ∫ x, S (f.toLp 2) x * g x) →
        IsStandardKernel K CK ε → HasKernel B K →
          (∀ N, HasWeakBoundedness B N
            ((volume (ball (0 : EuclideanSpace ℝ (Fin n)) 1)).toReal * ‖S‖)) ∧
          PairingOneBMO B K (C * (CK + ‖S‖)) ∧
          PairingOneBMO B.flip (fun x y => K y x) (C * (CK + ‖S‖)) := by
  sorry

end Layer8

/-! ## Layer 9: the Cauchy integral and Calderón's commutators -/

section Layer9

variable {n : ℕ}

/-- **`Tb₁ ∈ BMO`** with constant `C₁` for `B(f, g) = ⟨T(b₁f), b₂g⟩` (§9.1): as `PairingOneBMO`,
for `g` supported in `B(x₀, r)` with `∫ b₂g = 0`, with the bound `|⟨Tb₁, b₂g⟩| ≤ C₁‖b₂g‖_{H¹}`. -/
def PairingBMO (B : 𝓢(EuclideanSpace ℝ (Fin n), ℂ) →ₗ[ℂ] 𝓢(EuclideanSpace ℝ (Fin n), ℂ) →ₗ[ℂ] ℂ)
    (K : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n) → ℂ)
    (b₁ b₂ : EuclideanSpace ℝ (Fin n) → ℂ) (C₁ : ℝ) : Prop :=
  ∀ (x₀ : EuclideanSpace ℝ (Fin n)) (r : ℝ) (g η : 𝓢(EuclideanSpace ℝ (Fin n), ℂ)), 0 < r →
    tsupport ⇑g ⊆ ball x₀ r → ∫ x, b₂ x * g x = 0 → HasCompactSupport ⇑η →
      (∀ y ∈ ball x₀ (2 * r), η y = 1) →
        ‖B η g + ∫ x, ∫ y, (K x y - K x₀ y) * b₁ y * (1 - η y) * (b₂ x * g x)‖ ≤
          C₁ * (atomicNorm volume ⊤ fun x => b₂ x * g x).toReal

/-- **The accretive `T(b)` theorem** (§9.1; McIntosh–Meyer (1985)), for the form
`B(f, g) = ⟨T(b₁f), b₂g⟩` on Schwartz pairs with kernel `b₂(x)K(x, y)b₁(y)`, `‖b_i‖_∞ ≤ M` and
`Re b_i ≥ δ_i`: the bound is linear in `C_K + C_W + C₁ + C₁′`, polynomial in `M, δ₁⁻¹, δ₂⁻¹`. -/
theorem exists_Tb (n : ℕ) :
    ∃ N : ℕ, ∀ ε : ℝ, 0 < ε → ε ≤ 1 → ∃ (k : ℕ) (C : ℝ≥0),
      ∀ (B : 𝓢(EuclideanSpace ℝ (Fin n), ℂ) →ₗ[ℂ] 𝓢(EuclideanSpace ℝ (Fin n), ℂ) →ₗ[ℂ] ℂ)
        (K : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n) → ℂ)
        (b₁ b₂ : EuclideanSpace ℝ (Fin n) → ℂ) (M δ₁ δ₂ CK CW C₁ C₁' : ℝ),
        0 < δ₁ → 0 < δ₂ → 0 ≤ CK → 0 ≤ C₁ → 0 ≤ C₁' → Measurable b₁ → Measurable b₂ →
        (∀ x, ‖b₁ x‖ ≤ M ∧ ‖b₂ x‖ ≤ M ∧ δ₁ ≤ (b₁ x).re ∧ δ₂ ≤ (b₂ x).re) →
        (∀ g, Continuous fun f => B f g) → (∀ f, Continuous (B f)) → IsStandardKernel K CK ε →
        HasKernel B (fun x y => b₂ x * K x y * b₁ y) → HasWeakBoundedness B N CW →
        PairingBMO B K b₁ b₂ C₁ → PairingBMO B.flip (fun x y => K y x) b₂ b₁ C₁' →
        ∃ S : Lp ℂ 2 (volume : Measure (EuclideanSpace ℝ (Fin n))) →L[ℂ]
            Lp ℂ 2 (volume : Measure (EuclideanSpace ℝ (Fin n))),
          ‖S‖ ≤ C * (M + δ₁⁻¹ + δ₂⁻¹) ^ k * (CK + CW + C₁ + C₁') ∧
          ∀ (f g : 𝓢(EuclideanSpace ℝ (Fin n), ℂ))
            (h : Lp ℂ 2 (volume : Measure (EuclideanSpace ℝ (Fin n)))),
            (h : EuclideanSpace ℝ (Fin n) → ℂ) =ᵐ[volume] (fun x => b₁ x * f x) →
              B f g = ∫ x, S h x * (b₂ x * g x) := by
  sorry

/-- **The Cauchy integral on Lipschitz graphs** (§9.2; Coifman–McIntosh–Meyer (1982)): for `h`
Lipschitz with constant `L` and `z(x) = x + ih(x)`, the truncations
`∫_{|x − y| > η} f(y)/(z(x) − z(y)) dy` are bounded on `L²(ℝ)` with norm at most `C(1 + L)^M`, `C`
and `M` absolute. -/
theorem exists_cauchyIntegral_truncation_le :
    ∃ C M : ℝ, ∀ (L : ℝ≥0) (h : ℝ → ℝ), LipschitzWith L h → ∀ η : ℝ, 0 < η →
      ∀ f : ℝ → ℂ, MemLp f 2 →
        eLpNorm (fun x => ∫ y in {y | η < |x - y|},
            f y / (((x - y : ℝ) : ℂ) + Complex.I * ((h x - h y : ℝ) : ℂ))) 2 volume ≤
          ENNReal.ofReal (C * (1 + (L : ℝ)) ^ M) * eLpNorm f 2 volume := by
  sorry

/-- **Calderón's commutators** (§9.3): the truncations of
`C_k f(x) = p.v. ∫ ((h(x) − h(y))/(x − y))^k f(y)/(x − y) dy` are bounded on `L²(ℝ)` with norm at
most `C(1 + k)^M L^k`, `C` and `M` absolute. -/
theorem exists_calderonCommutator_truncation_le :
    ∃ C M : ℝ, ∀ (k : ℕ) (L : ℝ≥0) (h : ℝ → ℝ), LipschitzWith L h → ∀ η : ℝ, 0 < η →
      ∀ f : ℝ → ℂ, MemLp f 2 →
        eLpNorm (fun x => ∫ y in {y | η < |x - y|},
            ((((h x - h y) / (x - y)) ^ k / (x - y) : ℝ) : ℂ) * f y) 2 volume ≤
          ENNReal.ofReal (C * (1 + (k : ℝ)) ^ M * (L : ℝ) ^ k) * eLpNorm f 2 volume := by
  sorry

end Layer9

/-! ## Layer 10: compensated compactness -/

section Layer10

variable {n : ℕ}

/-- The partial derivative `∂_i u(x)`. -/
def partialDeriv (i : Fin n) (u : EuclideanSpace ℝ (Fin n) → ℝ) (x : EuclideanSpace ℝ (Fin n)) :
    ℝ :=
  fderiv ℝ u x (EuclideanSpace.single i 1)

/-- **The div–curl lemma** (§10.1; Coifman–Lions–Meyer–Semmes (1993)): for `n ≥ 2` and
`1 < p < ∞`, `E ∈ Lᵖ` with `div E = 0` and `G ∈ L^{p′}` with `curl G = 0` in the sense of
distributions, `‖E·G‖_{H¹} ≤ C(n, p)‖E‖_p‖G‖_{p′}`. -/
theorem exists_atomicNorm_divCurl_le (n : ℕ) (hn : 2 ≤ n) {p p' : ℝ}
    (hpp' : p.HolderConjugate p') :
    ∃ C : ℝ≥0, ∀ E G : Fin n → EuclideanSpace ℝ (Fin n) → ℝ,
      (∀ i, MemLp (E i) (ENNReal.ofReal p)) → (∀ i, MemLp (G i) (ENNReal.ofReal p')) →
      (∀ φ : EuclideanSpace ℝ (Fin n) → ℝ, ContDiff ℝ ∞ φ → HasCompactSupport φ →
        ∫ x, ∑ i, E i x * partialDeriv i φ x = 0) →
      (∀ φ : EuclideanSpace ℝ (Fin n) → ℝ, ContDiff ℝ ∞ φ → HasCompactSupport φ → ∀ i j,
        ∫ x, (G j x * partialDeriv i φ x - G i x * partialDeriv j φ x) = 0) →
      atomicNorm volume ⊤ (fun x => ((∑ i, E i x * G i x : ℝ) : ℂ)) ≤
        C * (∑ i, eLpNorm (E i) (ENNReal.ofReal p) volume) *
          ∑ i, eLpNorm (G i) (ENNReal.ofReal p') volume := by
  sorry

/-- **Jacobians in `H¹`** (§10.2; Coifman–Lions–Meyer–Semmes (1993)): for `n ≥ 2` and
`u ∈ W^{1,1}_loc(ℝⁿ; ℝⁿ)` whose weak gradient `G`, `G_{ij} = ∂_j uⁱ`, lies in `Lⁿ`,
`‖det G‖_{H¹} ≤ C(n)‖G‖ₙⁿ`, with the entrywise norm `Σ_{ij} ‖G_{ij}‖ₙ`. -/
theorem exists_atomicNorm_det_le (n : ℕ) (hn : 2 ≤ n) :
    ∃ C : ℝ≥0, ∀ (u : Fin n → EuclideanSpace ℝ (Fin n) → ℝ)
      (G : EuclideanSpace ℝ (Fin n) → Matrix (Fin n) (Fin n) ℝ),
      (∀ i, LocallyIntegrable (u i)) → (∀ i j, MemLp (fun x => G x i j) n) →
      (∀ φ : EuclideanSpace ℝ (Fin n) → ℝ, ContDiff ℝ ∞ φ → HasCompactSupport φ → ∀ i j,
        ∫ x, u i x * partialDeriv j φ x = -∫ x, G x i j * φ x) →
      atomicNorm volume ⊤ (fun x => (((G x).det : ℝ) : ℂ)) ≤
        C * (∑ i, ∑ j, eLpNorm (fun x => G x i j) n volume) ^ n := by
  sorry

/-- The Jacobian `∂₁a ∂₂b − ∂₂a ∂₁b` of `(a, b)` on `ℝ²` (§10.3). -/
def jacobian₂ (a b : EuclideanSpace ℝ (Fin 2) → ℝ) (x : EuclideanSpace ℝ (Fin 2)) : ℝ :=
  partialDeriv 0 a x * partialDeriv 1 b x - partialDeriv 1 a x * partialDeriv 0 b x

/-- The logarithmic potential `Γ * J`, `Γ(x) = −(2π)^{−1} log|x|`, the solution of `−Δφ = J` on `ℝ²`
that tends to `0` at infinity when `∫ J = 0` (§10.3). -/
def logPotential (J : EuclideanSpace ℝ (Fin 2) → ℝ) (x : EuclideanSpace ℝ (Fin 2)) : ℝ :=
  ∫ y, -(2 * Real.pi)⁻¹ * Real.log ‖x - y‖ * J y

/-- **Wente's inequality** (§10.3; Wente (1969), Coifman–Lions–Meyer–Semmes (1993)): for real
`a, b ∈ C_c^∞(ℝ²)` and `φ = Γ * (∂₁a ∂₂b − ∂₂a ∂₁b)`, `φ` is continuous and
`‖φ‖_∞ + ‖∇φ‖₂ ≤ C‖∇a‖₂‖∇b‖₂`, `C` absolute. -/
theorem exists_wente :
    ∃ C : ℝ≥0, ∀ a b : EuclideanSpace ℝ (Fin 2) → ℝ, ContDiff ℝ ∞ a → HasCompactSupport a →
      ContDiff ℝ ∞ b → HasCompactSupport b →
        Continuous (logPotential (jacobian₂ a b)) ∧
        (∀ x, ENNReal.ofReal |logPotential (jacobian₂ a b) x| ≤
          C * eLpNorm (fderiv ℝ a) 2 volume * eLpNorm (fderiv ℝ b) 2 volume) ∧
        eLpNorm (fderiv ℝ (logPotential (jacobian₂ a b))) 2 volume ≤
          C * eLpNorm (fderiv ℝ a) 2 volume * eLpNorm (fderiv ℝ b) 2 volume := by
  sorry

end Layer10

/-! ## Layer 11: von Neumann's inequality -/

section Layer11

/-- **Von Neumann's inequality** (§11.3; von Neumann (1951)): for a contraction `V` on a complex
Hilbert space and a polynomial `p`, `‖p(V)‖ ≤ sup_{|z| ≤ 1} |p(z)|`. -/
theorem norm_aeval_le_of_norm_le_one {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    [CompleteSpace H] (V : H →L[ℂ] H) (hV : ‖V‖ ≤ 1) (p : Polynomial ℂ) :
    ‖Polynomial.aeval V p‖ ≤ sSup ((fun z => ‖p.eval z‖) '' closedBall (0 : ℂ) 1) := by
  sorry

end Layer11

end TauCetiRoadmap.RealVariableHarmonicAnalysis
