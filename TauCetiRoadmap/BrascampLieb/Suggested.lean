module

public import Mathlib.Analysis.InnerProductSpace.Adjoint
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.Normed.Lp.MeasurableSpace
public import Mathlib.Analysis.SpecialFunctions.Pow.NNReal
public import Mathlib.LinearAlgebra.Matrix.PosDef
public import Mathlib.MeasureTheory.Function.LpSeminorm.Defs
public import Mathlib.MeasureTheory.Measure.Haar.OfBasis
public import Mathlib.MeasureTheory.Integral.Lebesgue.Basic
public import Mathlib.Analysis.Calculus.ContDiff.Basic
public import Mathlib.Analysis.InnerProductSpace.SingularValues
public import Mathlib.Probability.Distributions.Gaussian.Multivariate
public import TauCeti.Analysis.Convex.LogConcave
public import TauCeti.InformationTheory.DifferentialEntropy.Basic

/-!
**This file is not the roadmap and is not exhaustive.** The definitive specification is
[README.md](README.md). Each numbered statement selects one result from its section.
The links identify mathematical sources. The proofs marked `sorry` are targets.
-/

open MeasureTheory ProbabilityTheory
open scoped ENNReal NNReal BigOperators

@[expose] public noncomputable section
namespace TauCetiRoadmap.BrascampLieb

abbrev Space (n : ℕ) := EuclideanSpace ℝ (Fin n)

variable {m n : ℕ} {d : Fin m → ℕ}

/-- The fiber dimensions may vary with the index. -/
structure Datum (n : ℕ) (d : Fin m → ℕ) where
  map : (j : Fin m) → Space n →L[ℝ] Space (d j)
  onto : ∀ j, Function.Surjective (map j)
  weight : Fin m → ℝ≥0

/-- The supremum over Borel inputs of mass one, including infinite values of the integral. -/
noncomputable def blConstant (D : Datum n d) : ℝ≥0∞ :=
  ⨆ (f : (j : Fin m) → Space (d j) → ℝ≥0∞)
    (_ : ∀ j, Measurable (f j)) (_ : ∀ j, (∫⁻ y, f j y) = 1),
    ∫⁻ x, ∏ j, (f j (D.map j x)) ^ (D.weight j : ℝ)

abbrev Test (d : Fin m → ℕ) := (j : Fin m) → Space (d j) → ℝ≥0∞
abbrev Form (n : ℕ) := Matrix (Fin n) (Fin n) ℝ

def massProduct (w : Fin m → ℝ≥0) (f : Test d) : ℝ≥0∞ :=
  ∏ j, (∫⁻ y, f j y) ^ (w j : ℝ)

def functional (D : Datum n d) (f : Test d) : ℝ≥0∞ :=
  ∫⁻ x, ∏ j, f j (D.map j x) ^ (D.weight j : ℝ)

def positiveMass (f : Test d) : Prop :=
  ∀ j, Measurable (f j) ∧ 0 < (∫⁻ y, f j y) ∧ (∫⁻ y, f j y) < ∞

def coords {a b : ℕ} (L : Space a →L[ℝ] Space b) : Matrix (Fin b) (Fin a) ℝ :=
  fun i j => L (EuclideanSpace.single j 1) i

/-- §1.1. Change of coordinates with D.map j ∘ S = T j ∘ D'.map j.
[Bennett–Carbery–Christ–Tao, Lemma 3.3](https://arxiv.org/pdf/math/0505065v5#page=15) -/
theorem change_coordinates (D D' : Datum n d) (hw : D.weight = D'.weight)
    (S : Space n ≃L[ℝ] Space n) (T : ∀ j, Space (d j) ≃L[ℝ] Space (d j))
    (h : ∀ j x, D.map j (S x) = T j (D'.map j x)) :
    blConstant D' = ((∏ j, ENNReal.ofReal |(coords (T j).toContinuousLinearMap).det| ^
      (D.weight j : ℝ)) / ENNReal.ofReal |(coords S.toContinuousLinearMap).det|) * blConstant D := by
  sorry

def totalForm (D : Datum n d) (A : ∀ j, Form (d j)) : Form n :=
  ∑ j, (D.weight j : ℝ) • ((coords (D.map j)).transpose * A j * coords (D.map j))

/-- The source precision Q is zero in the ordinary Gaussian test. -/
def quotient (D : Datum n d) (A : ∀ j, Form (d j)) (Q : Form n := 0) : ℝ≥0∞ :=
  ((∏ j, ENNReal.ofReal (A j).det ^ (D.weight j : ℝ)) /
    ENNReal.ofReal (Q + totalForm D A).det) ^ (1 / 2 : ℝ)

/-- §1.2. Gaussian lower bound, including singular total precision.
[Bennett–Carbery–Christ–Tao, §1, Gaussian inputs](https://arxiv.org/pdf/math/0505065v5#page=4) -/
theorem quotient_le (D : Datum n d) (A : ∀ j, Form (d j)) (h : ∀ j, (A j).PosDef) :
    quotient D A ≤ blConstant D := by
  sorry

/-- §2.1. Dimension tests, with the converse supplied by §2.3.
[Bennett–Carbery–Christ–Tao, Theorem 1.15](https://arxiv.org/pdf/math/0505065v5#page=6) -/
theorem constant_lt_top_iff (D : Datum n d) :
    blConstant D < ∞ ↔
      (n : ℝ) = ∑ j, (D.weight j : ℝ) * d j ∧
      ∀ V : Submodule ℝ (Space n),
        (Module.finrank ℝ V : ℝ) ≤
          ∑ j, (D.weight j : ℝ) * Module.finrank ℝ (V.map (D.map j).toLinearMap) := by
  sorry

/-- §2.2. [Bennett–Carbery–Christ–Tao, Proposition 2.8](https://arxiv.org/pdf/math/0505065v5#page=12) -/
theorem constant_eq_one_of_geometric (D : Datum n d)
    (hco : ∀ j, 0 < D.weight j →
      (D.map j).comp (D.map j).adjoint = ContinuousLinearMap.id ℝ _)
    (hsum : ∑ j, (D.weight j : ℝ) • (D.map j).adjoint.comp (D.map j) =
      ContinuousLinearMap.id ℝ _) : blConstant D = 1 := by
  sorry

/-- §2.3. [Bennett–Carbery–Christ–Tao, Theorem 1.9](https://arxiv.org/pdf/math/0505065v5#page=4) -/
theorem lieb (D : Datum n d) :
    blConstant D = ⨆ (A : ∀ j, Form (d j)) (_ : ∀ j, (A j).PosDef), quotient D A := by
  sorry

/-- §2.4. [Bennett–Carbery–Christ–Tao, Theorem 7.13](https://arxiv.org/pdf/math/0505065v5#page=41) -/
theorem attainment_iff (D : Datum n d) (hp : ∀ j, 0 < D.weight j) (h : blConstant D < ∞) :
    (∃ f : Test d, positiveMass f ∧ functional D f = blConstant D * massProduct D.weight f) ↔
    ∃ A : ∀ j, Form (d j), (∀ j, (A j).PosDef) ∧ quotient D A = blConstant D := by
  sorry

abbrev Law (n : ℕ) := Measure (Space n)

/-- Both infinities are excluded before converting differential entropy to the reals. -/
def finiteEntropy (μ : Law n) : Prop :=
  IsProbabilityMeasure μ ∧ μ ≪ volume ∧ TauCeti.differentialEntropy μ ≠ ⊥ ∧
    TauCeti.differentialEntropy μ ≠ ⊤

def entropy (μ : Law n) := (TauCeti.differentialEntropy μ).toReal

/-- §3.1. [Carlen–Cordero-Erausquin, Theorem 2.1](https://arxiv.org/pdf/0710.0870v2#page=6) -/
theorem entropy_le (D : Datum n d) (h : blConstant D < ∞) (μ : Law n)
    (hμ : finiteEntropy μ) (hm : ∀ j, finiteEntropy (μ.map (D.map j))) :
    entropy μ ≤ Real.log (blConstant D).toReal +
      ∑ j, (D.weight j : ℝ) * entropy (μ.map (D.map j)) := by
  sorry

/-- The marginal function g = B_* f, characterized up to almost-everywhere equality
by [Bennett–Tao, equation (9.1)](https://arxiv.org/pdf/2306.16558v2#page=38). -/
def IsMarginal {k : ℕ} (B : Space n → Space k) (f : Space n → ℝ≥0∞)
    (g : Space k → ℝ≥0∞) : Prop :=
  Measurable g ∧ ∀ φ : Space k → ℝ≥0∞, Measurable φ →
    (∫⁻ y, g y * φ y) = ∫⁻ x, f x * φ (B x)

def adjointExponents (D : Datum n d) (s : ℝ) (θ t : Fin m → ℝ) : Prop :=
  (∀ j, 0 < D.weight j) ∧ (∑ j, θ j) = 1 ∧ ∀ j, 0 < θ j ∧ 0 < t j ∧
    θ j * ((t j)⁻¹ - 1) = (D.weight j : ℝ) * (s⁻¹ - 1)

/-- §3.2. [Bennett–Tao, Theorem 1.11](https://arxiv.org/pdf/2306.16558v2#page=5) -/
theorem adjoint_le (D : Datum n d) (h : blConstant D < ∞) (s : ℝ) (hs : s ∈ Set.Ioc 0 1)
    (θ t : Fin m → ℝ) (he : adjointExponents D s θ t)
    (f : Space n → ℝ≥0∞) (hf : Measurable f) (g : Test d)
    (hg : ∀ j, IsMarginal (D.map j) f (g j)) :
    eLpNorm' f s volume ≤ blConstant D ^ (s⁻¹ - 1) *
      ∏ j, eLpNorm' (g j) (t j) volume ^ θ j := by
  sorry

/-- §4.1. [Barthe, Theorem 1](https://arxiv.org/pdf/math/9705210v1#page=3) -/
theorem barthe (D : Datum n d) (hp : ∀ j, 0 < D.weight j) (h : blConstant D < ∞)
    (f : Test d) (hf : positiveMass f) (g : Space n → ℝ≥0∞) (hg : Measurable g)
    (hle : ∀ y : ∀ j, Space (d j), (∏ j, f j (y j) ^ (D.weight j : ℝ)) ≤
      g (∑ j, (D.weight j : ℝ) • (D.map j).adjoint (y j))) :
    (blConstant D)⁻¹ * massProduct D.weight f ≤ ∫⁻ x, g x := by
  sorry

section Blocks

variable {k : ℕ} {e : Fin k → ℕ}

abbrev Blocks (e : Fin k → ℕ) := ∀ i, Space (e i)

structure BlockDatum (e : Fin k → ℕ) (d : Fin m → ℕ) where
  B : ∀ j, Blocks e →L[ℝ] Space (d j)
  onto : ∀ j, Function.Surjective (B j)
  c : Fin k → ℝ≥0
  p : Fin m → ℝ≥0
  hc : ∀ i, 0 < c i
  hp : ∀ j, 0 < p j

def balancedBlocks (T : BlockDatum e d) : Prop :=
  (∑ i, (T.c i : ℝ) * e i) = ∑ j, (T.p j : ℝ) * d j ∧
  ∀ V : ∀ i, Submodule ℝ (Space (e i)),
    (∑ i, (T.c i : ℝ) * Module.finrank ℝ (V i)) ≤
    ∑ j, (T.p j : ℝ) * Module.finrank ℝ
      ((Submodule.pi Set.univ V).map (T.B j).toLinearMap)

/-- §4.2. [Courtade–Liu, Theorems 1.3 and 1.27](https://arxiv.org/pdf/1907.12723v2#page=9) -/
theorem forwardReverse_finite (T : BlockDatum e d) :
    (∃ C : ℝ≥0, ∀ (f : Test e) (g : Test d), positiveMass f → positiveMass g →
      (∀ x : Blocks e, (∏ i, f i (x i) ^ (T.c i : ℝ)) ≤
        ∏ j, g j (T.B j (fun i => (T.c i : ℝ) • x i)) ^ (T.p j : ℝ)) →
      massProduct T.c f ≤ C * massProduct T.p g) ↔ balancedBlocks T := by
  sorry

abbrev Laws (e : Fin k → ℕ) := ∀ i, Law (e i)

def admissible (μ : Laws e) : Prop :=
  ∀ i, finiteEntropy (μ i) ∧ Integrable (fun x => ‖x‖ ^ 2) (μ i)

/-- Independent inputs have joint law Measure.pi μ. -/
def entropyDifference (T : BlockDatum e d) (μ : Laws e) : ℝ :=
  (∑ i, (T.c i : ℝ) * entropy (μ i)) -
    ∑ j, (T.p j : ℝ) * entropy ((Measure.pi μ).map (T.B j))

/-- §5.1. Gaussian saturation for independent inputs.
[Anantharam–Jog–Nair, Theorem 3](https://arxiv.org/pdf/1901.06619v2#page=7) -/
theorem ajn (T : BlockDatum e d) :
    (⨆ (μ : Laws e) (_ : admissible μ), (entropyDifference T μ : EReal)) =
    ⨆ (μ : Laws e) (_ : admissible μ) (_ : ∀ i, IsGaussian (μ i)),
      (entropyDifference T μ : EReal) := by
  sorry

def maximizes (T : BlockDatum e d) (μ : Laws e) : Prop :=
  admissible μ ∧ ∀ ν : Laws e, admissible ν → entropyDifference T ν ≤ entropyDifference T μ

/-- §5.2. [Aras–Courtade–Zhang, Theorem 11](https://arxiv.org/pdf/2206.11809v1#page=5) -/
theorem ajn_attainment (T : BlockDatum e d) (h : balancedBlocks T) :
    (∃ μ : Laws e, maximizes T μ) ↔
    ∃ μ : Laws e, maximizes T μ ∧ ∀ i, IsGaussian (μ i) := by
  sorry

end Blocks

def quadratic (A : Form n) (x : Space n) : ℝ :=
  ∑ i, ∑ j, x i * A i j * x j

/-- Unnormalized interaction kernel in the inverse inequality. -/
def kernel (A : Form n) (x : Space n) : ℝ≥0∞ :=
  ENNReal.ofReal (Real.exp (-quadratic A x / 2))

def inverseRatio (Q : ∀ j, Form (d j)) (S : Blocks d →ₗ[ℝ] Blocks d →ₗ[ℝ] ℝ)
    (c : Fin m → ℝ≥0) (f : Test d) : ℝ≥0∞ :=
  (∫⁻ x : Blocks d, ENNReal.ofReal (Real.exp (-S x x / 2)) *
    (∏ j, f j (x j) ^ (c j : ℝ)) ∂Measure.pi (fun j => (volume : Law (d j)))) /
    massProduct c (fun j x => kernel (Q j) x * f j x)

def evenTest (Q : Form n) (f : Space n → ℝ≥0∞) : Prop :=
  Measurable f ∧ TauCeti.LogConcave f ∧ (∀ x, f (-x) = f x) ∧
    0 < (∫⁻ x, kernel Q x * f x) ∧ (∫⁻ x, kernel Q x * f x) < ∞

/-- §6.1. Gaussian saturation with an arbitrary quadratic interaction.
[Milman, Theorem 1.1](https://arxiv.org/pdf/2501.11018v2#page=1) -/
theorem inverse_gaussian (Q : ∀ j, Form (d j)) (hQ : ∀ j, (Q j).PosSemidef)
    (S : Blocks d →ₗ[ℝ] Blocks d →ₗ[ℝ] ℝ) (hS : ∀ x y, S x y = S y x)
    (c : Fin m → ℝ≥0) (hc : ∀ j, 0 < c j) :
    (⨅ (f : Test d) (_ : ∀ j, evenTest (Q j) (f j)), inverseRatio Q S c f) =
    ⨅ (A : ∀ j, Form (d j)) (_ : ∀ j, (A j).PosSemidef ∧ (Q j + A j).PosDef),
      inverseRatio Q S c (fun j => kernel (A j)) := by
  sorry

/-- §6.2. [Milman, Theorem 1.4](https://arxiv.org/pdf/2501.11018v2#page=4) -/
theorem gaussian_correlation (μ : Law n) [IsGaussian μ] (hc : ∫ x, x ∂μ = 0)
    (K L : Set (Space n)) (hk : Convex ℝ K) (hl : Convex ℝ L)
    (ck : IsClosed K) (cl : IsClosed L) (sk : ∀ x ∈ K, -x ∈ K) (sl : ∀ x ∈ L, -x ∈ L) :
    μ K * μ L ≤ μ (K ∩ L) := by
  sorry

def interaction (w : Fin m → ℝ) (x : Fin m → Space n) : ℝ :=
  ∑ i, ∑ j ∈ Finset.Ioi i, w i * w j * ∑ k, x i k * x j k

def partition (f : Space n → ℝ) : ℝ := ∫ x, Real.exp (-f x)

def barycenter (f : Space n → ℝ) : Space n :=
  (partition f)⁻¹ • ∫ x, Real.exp (-f x) • x

/-- §6.3. Weighted functional Santaló with barycenter correction, without symmetry.
[Courtade–Wang, Corollary 6](https://arxiv.org/pdf/2509.08998v1#page=4) -/
theorem santalo (hm : 2 ≤ m) (w : Fin m → ℝ) (hw : ∀ i, 0 < w i) (hs : ∑ i, w i = 1)
    (f : Fin m → Space n → ℝ) (hf : ∀ i, Measurable (f i))
    (hi : ∀ i, Integrable (fun x => Real.exp (-f i x)))
    (hb : ∀ i, Integrable (fun x => Real.exp (-f i x) • x))
    (h : ∀ x : Fin m → Space n, interaction w x ≤ ∑ i, w i * (1 - w i) * f i (x i)) :
    Real.exp (interaction w (fun i => barycenter (f i))) *
      (∏ i, partition (f i) ^ (w i * (1 - w i))) ≤
    (2 * Real.pi) ^ ((n : ℝ) / 2 * ∑ i, w i * (1 - w i)) := by
  sorry

/-- §7.1. Bollobás–Thomason for a uniform coordinate cover.
[Böröczky, Theorem 3.3](https://arxiv.org/pdf/2412.11227v2#page=11) -/
theorem projection_cover (K : Set (Space n)) (hK : IsCompact K)
    (ι : ∀ j, Fin (d j) ↪ Fin n) (s : ℕ) (hs : 0 < s)
    (hc : ∀ i, (Finset.univ.filter fun j => i ∈ Set.range (ι j)).card = s) :
    volume K ^ s ≤ ∏ j, volume ((fun x : Space n =>
      (WithLp.toLp 2 (fun i => x (ι j i)) : Space (d j))) '' K) := by
  sorry

open scoped Pointwise

/-- §7.2. Brunn–Minkowski in the parallel-volume normalization.
[Barchiesi–Julin, Theorem 2, scaled to a ball](https://arxiv.org/pdf/1608.07990v3#page=3) -/
theorem parallel_volume (hn : 0 < n) (A : Set (Space n)) (hc : Convex ℝ A)
    (hk : IsCompact A) (hi : (interior A).Nonempty) (r : ℝ) (hr : 0 < r) :
    (volume A).toReal ^ (1 / (n : ℝ)) +
      r * (volume (Metric.closedBall (0 : Space n) 1)).toReal ^ (1 / (n : ℝ)) ≤
    (volume (A + Metric.closedBall 0 r)).toReal ^ (1 / (n : ℝ)) := by
  sorry

def mixSet (w : Fin m → ℝ) (K : Fin m → Set (Space n)) : Set (Space n) :=
  {z | ∃ x : Fin m → Space n, (∀ i, x i ∈ K i) ∧ ∑ i, w i • x i = z}

def gamma (n : ℕ) : Law n := stdGaussian (Space n)

def center (K : Set (Space n)) : Space n :=
  (gamma n K).toReal⁻¹ • ∫ x in K, x ∂gamma n

/-- §7.3. Centered Gaussian Brunn–Minkowski.
[Ammari, Corollary 3.22](https://arxiv.org/pdf/2611.22749v1#page=26) -/
theorem centered_volume (hn : 0 < n) (w : Fin m → ℝ) (hw : ∀ i, 0 < w i)
    (hs : ∑ i, w i = 1) (K : Fin m → Set (Space n)) (hc : ∀ i, Convex ℝ (K i))
    (hk : ∀ i, IsCompact (K i)) (hp : ∀ i, 0 < gamma n (K i))
    (hb : ∀ i, center (K i) = 0) :
    (∑ i, w i * (gamma n (K i)).toReal ^ (1 / (n : ℝ))) ≤
      (gamma n (mixSet w K)).toReal ^ (1 / (n : ℝ)) := by
  sorry

def correctedVolume (K : Set (Space n)) (b : Space n) : ℝ :=
  Real.exp (‖b‖ ^ 2 / (2 * n : ℝ)) * (gamma n K).toReal ^ (1 / (n : ℝ))

/-- §7.4. [Ammari, Theorem 1.5](https://arxiv.org/pdf/2611.22749v1#page=6) -/
theorem barycentric_volume (hn : 0 < n) (w : Fin m → ℝ) (hw : ∀ i, 0 < w i)
    (hs : ∑ i, w i = 1) (K : Fin m → Set (Space n)) (hk : ∀ i, MeasurableSet (K i))
    (hp : ∀ i, 0 < gamma n (K i)) (hc : Convex ℝ (mixSet w K)) :
    (∑ i, w i * correctedVolume (K i) (center (K i))) ≤
      correctedVolume (mixSet w K) (∑ i, w i • center (K i)) := by
  sorry

/-- §7.5. Sharp Gaussian enlargement, parametrized by a half-space threshold.
[Barchiesi–Julin, Theorem 1](https://arxiv.org/pdf/1608.07990v3#page=2) -/
theorem gaussian_enlargement (K : Set (Space n)) (hc : Convex ℝ K) (hk : IsCompact K)
    (a r : ℝ) (hr : 0 < r) (ha : gaussianReal 0 1 (Set.Iic a) ≤ gamma n K) :
    gaussianReal 0 1 (Set.Iic (a + r)) ≤ gamma n (K + Metric.closedBall 0 r) := by
  sorry

/-- The regularized forward inequality uses the π-normalized Gaussian. -/
def smoothed (G : Form n) (μ : Law n) (x : Space n) : ℝ≥0∞ :=
  ∫⁻ y, ENNReal.ofReal (Real.sqrt G.det * Real.exp (-Real.pi * quadratic G (x - y))) ∂μ

/-- §8.1. [Bez–Nakamura, Theorem 2.3](https://arxiv.org/pdf/2110.02841v2#page=13) -/
theorem regularized (D : Datum n d) (hp : ∀ j, 0 < D.weight j)
    (G : ∀ j, Form (d j)) (hg : ∀ j, (G j).PosDef) (Q : Form n) (hq : Q.PosSemidef) :
    (⨆ (μ : Laws d) (_ : ∀ j, IsProbabilityMeasure (μ j)),
      ∫⁻ x, ENNReal.ofReal (Real.exp (-Real.pi * quadratic Q x)) *
        ∏ j, smoothed (G j) (μ j) (D.map j x) ^ (D.weight j : ℝ)) =
    ⨆ (A : ∀ j, Form (d j)) (_ : ∀ j, (A j).PosDef ∧ (G j - A j).PosSemidef),
      quotient D A Q := by
  sorry

def thresholdRank {a : ℕ} (B : Space n →L[ℝ] Space a) (V : Submodule ℝ (Space n))
    (t : ℝ) : ℕ :=
  ((Finset.range n).filter fun i => t < (B.toLinearMap.domRestrict V).singularValues i).card

/-- §8.2. [Bénard–He, Theorem 1.1](https://arxiv.org/pdf/2511.11091v2#page=4) -/
theorem effective_bound (D : Datum n d) (hn : 0 < n) (hd : ∀ j, 0 < d j)
    (hp : ∀ j, 0 < D.weight j) (α : Fin m → ℝ) (ha : ∀ j, 0 < α j)
    (hb : (n : ℝ) = ∑ j, (D.weight j : ℝ) * d j)
    (hv : ∀ V : Submodule ℝ (Space n), (Module.finrank ℝ V : ℝ) ≤
      ∑ j, (D.weight j : ℝ) * thresholdRank (D.map j) V (α j)) :
    blConstant D ≤ ENNReal.ofReal ((n : ℝ) ^ ((n : ℝ) / 2) *
      ∏ j, ((D.weight j : ℝ) ^ (-(D.weight j : ℝ) * d j / 2) *
        α j ^ (-(D.weight j : ℝ) * d j))) := by
  sorry

/-- §8.3. Uniform control of Gaussian near-extremizers.
[Bennett et al., Corollary 1.4](https://arxiv.org/pdf/1811.11052v2#page=3) -/
theorem near_maximizers (D : Datum n d) (h : blConstant D < ∞) :
    ∃ (r δ₀ : ℝ) (N : ℕ), 0 < r ∧ 0 < δ₀ ∧ ∀ L : Datum n d, L.weight = D.weight →
      (∀ j, ‖L.map j - D.map j‖ < r) → ∀ δ ∈ Set.Ioo 0 δ₀,
      ∃ A : ∀ j, Form (d j), (∀ j, (A j).PosDef ∧
        ∀ x : Space (d j), δ ^ N * ‖x‖ ^ 2 ≤ quadratic (A j) x ∧
          quadratic (A j) x ≤ (δ ^ N)⁻¹ * ‖x‖ ^ 2) ∧
        ENNReal.ofReal (1 - δ) * blConstant L ≤ quotient L A := by
  sorry

section OperatorCapacity

variable {a b k : ℕ}

/-- The operator with the given rectangular Kraus matrices. -/
noncomputable def krausMap (K : Fin k → Matrix (Fin b) (Fin a) ℝ)
    (X : Matrix (Fin a) (Fin a) ℝ) : Matrix (Fin b) (Fin b) ℝ :=
  ∑ i, K i * X * (K i).transpose

/-- The trace-preserving convention for rectangular capacity, in positive dimensions. -/
noncomputable def operatorCapacity (K : Fin k → Matrix (Fin b) (Fin a) ℝ) : ℝ :=
  ⨅ X : {X : Matrix (Fin a) (Fin a) ℝ // X.PosDef},
    ((b / (a : ℝ)) • krausMap K X.1).det / (X.1.det ^ (b / (a : ℝ)))

/-- §9.1. Rectangular normalization via the square lift.
[Garg–Gurvits–Oliveira–Wigderson, Lemma 3.11](https://arxiv.org/pdf/1607.06711v4#page=18)
and [the square case, Lemma 3.4](https://arxiv.org/pdf/1511.03730v4#page=30). -/
theorem operatorCapacity_eq_one_of_normalized (K : Fin k → Matrix (Fin b) (Fin a) ℝ)
    (ha : 0 < a) (hb : 0 < b)
    (hleft : (b / (a : ℝ)) • krausMap K 1 = 1)
    (hright : krausMap (fun i => (K i).transpose) 1 = 1) :
    operatorCapacity K = 1 := by
  sorry

/-- §9.2. [Garg–Gurvits–Oliveira–Wigderson, Corollary 3.13](https://arxiv.org/pdf/1607.06711v4#page=20) -/
theorem capacity_pos_iff (K : Fin k → Matrix (Fin b) (Fin a) ℝ) (ha : 0 < a) (hb : 0 < b) :
    0 < operatorCapacity K ↔ ∀ V : Submodule ℝ (Fin a → ℝ),
      b * Module.finrank ℝ V ≤
        a * Module.finrank ℝ ((⨆ i, V.map (K i).mulVecLin) : Submodule ℝ (Fin b → ℝ)) := by
  sorry

abbrev CopyIndex (c : Fin m → ℕ) := Σ j, Fin (c j)

/-- Each adjoint reads one target copy and vanishes on all other blocks. -/
def rationalKraus (D : Datum n d) (c : Fin m → ℕ)
    (copies : Fin k ≃ CopyIndex c)
    (columns : Fin a ≃ (Σ i : CopyIndex c, Fin (d i.1))) :
    Fin k → Matrix (Fin n) (Fin a) ℝ :=
  fun i r s => if copies i = (columns s).1 then
    coords (D.map (columns s).1.1) (columns s).2 r else 0

/-- §9.3. [Garg–Gurvits–Oliveira–Wigderson, Lemma 4.4](https://arxiv.org/pdf/1607.06711v4#page=23) -/
theorem capacity_rational (D : Datum n d) (c : Fin m → ℕ) (q : ℕ)
    (hn : 0 < n) (hq : 0 < q) (hc : ∀ j, 0 < c j)
    (hw : ∀ j, (D.weight j : ℝ) = (c j : ℝ) / q) (ha : a = q * n)
    (copies : Fin k ≃ CopyIndex c)
    (columns : Fin a ≃ (Σ i : CopyIndex c, Fin (d i.1))) :
    ENNReal.ofReal (operatorCapacity (rationalKraus D c copies columns)) =
      (blConstant D ^ (2 : ℕ))⁻¹ := by
  sorry

/-- §9.4. Hölder continuity on bounded families of Kraus tuples.
[Bez–Gauvan–Tsuji, Theorem 3.4](https://arxiv.org/pdf/2508.02118v2#page=12) -/
theorem capacity_holder (ha : 0 < a) (hb : 0 < b) :
    ∃ α ∈ Set.Ioo (0 : ℝ) 1, ∀ R : ℝ, 0 < R → ∃ C : ℝ, 0 < C ∧
      ∀ K L : Fin k → Matrix (Fin b) (Fin a) ℝ,
        ‖fun i r s => K i r s‖ ≤ R → ‖fun i r s => L i r s‖ ≤ R →
        |operatorCapacity K - operatorCapacity L| ≤ C * ‖fun i r s => K i r s - L i r s‖ ^ α := by
  sorry

end OperatorCapacity

/-- The maps share the linear datum D at the base point x. -/
def tangentData (D : Datum n d) (B : ∀ j, Space n → Space (d j)) (x : Space n) : Prop :=
  ∀ j, ContDiffAt ℝ 2 (B j) x ∧ fderiv ℝ (B j) x = D.map j

/-- §10.1. [Bennett et al., Theorem 1.1](https://arxiv.org/pdf/1811.11052v2#page=1) -/
theorem nonlinear_local (D : Datum n d) (B : ∀ j, Space n → Space (d j))
    (x : Space n) (hx : tangentData D B x) (h : blConstant D < ∞) (ε : ℝ) (he : 0 < ε) :
    ∃ r : ℝ, 0 < r ∧ ∀ f : Test d, positiveMass f →
      (∫⁻ y in Metric.ball x r, ∏ j, f j (B j y) ^ (D.weight j : ℝ)) ≤
        ENNReal.ofReal (1 + ε) * blConstant D * massProduct D.weight f := by
  sorry

/-- §10.2. [Bennett–Tao, Corollary 9.2](https://arxiv.org/pdf/2306.16558v2#page=39)
with the [C² forward estimate](https://arxiv.org/pdf/1811.11052v2#page=1). -/
theorem nonlinear_adjoint (D : Datum n d) (B : ∀ j, Space n → Space (d j))
    (x : Space n) (hx : tangentData D B x) (h : blConstant D < ∞)
    (s : ℝ) (hs : s ∈ Set.Ioo 0 1) (θ t : Fin m → ℝ) (hexp : adjointExponents D s θ t)
    (ε : ℝ) (he : 0 < ε) :
    ∃ r : ℝ, 0 < r ∧ ∀ (f : Space n → ℝ≥0∞) (g : Test d),
      Measurable f → Function.support f ⊆ Metric.ball x r →
      (∀ j, IsMarginal (B j) f (g j)) →
      eLpNorm' f s volume ≤ ENNReal.ofReal (1 + ε) * blConstant D ^ (s⁻¹ - 1) *
        ∏ j, eLpNorm' (g j) (t j) volume ^ θ j := by
  sorry

abbrev Plane (n : ℕ) := Submodule ℝ (Space n)

def tube (V : Plane n) (a : Space n) (r : ℝ) : Set (Space n) :=
  {x | ‖(x - a) - V.starProjection (x - a)‖ ≤ r}

def tubeEstimate (D : Datum n d) (C : ℝ≥0) (r : ℝ) (N : Fin m → ℕ)
    (V : ∀ j, Fin (N j) → Plane n) (a : ∀ j, Fin (N j) → Space n) : Prop :=
  (∫⁻ x, ∏ j, (∑ i, (tube (V j i) (a j i) r).indicator (fun _ => (1 : ℝ≥0∞)) x) ^
    (D.weight j : ℝ)) ≤ (C : ℝ≥0∞) * ENNReal.ofReal r ^ n *
      ∏ j, (N j : ℝ≥0∞) ^ (D.weight j : ℝ)

/-- §11.1. [Zhang, Proposition 1.8](https://arxiv.org/pdf/1510.09132v2#page=5) -/
theorem parallel_planes (D : Datum n d) (h : blConstant D < ∞) :
    ∃ C : ℝ≥0, ∀ r : ℝ, 0 < r → ∀ (N : Fin m → ℕ) (a : ∀ j, Fin (N j) → Space n),
      tubeEstimate D C r N (fun j _ => LinearMap.ker (D.map j).toLinearMap) a := by
  sorry

/-- §11.2. [Zhang, Theorem 1.10](https://arxiv.org/pdf/1510.09132v2#page=6) and
[Zorin-Kranich, Theorem 1.3](https://arxiv.org/pdf/1807.09604v4#page=3) for real powers. -/
theorem perturbed_planes (D : Datum n d) (h : blConstant D < ∞) (hn : 0 < n)
    (hp : ∀ j, 0 < D.weight j) :
    ∃ (η : ℝ) (C : ℝ≥0), 0 < η ∧ ∀ r : ℝ, 0 < r → ∀ (N : Fin m → ℕ)
      (V : ∀ j, Fin (N j) → Plane n) (a : ∀ j, Fin (N j) → Space n),
      (∀ j i, let W := LinearMap.ker (D.map j).toLinearMap
              Module.finrank ℝ (V j i) = Module.finrank ℝ W ∧
                ‖(V j i).starProjection - W.starProjection‖ < η) →
      tubeEstimate D C r N V a := by
  sorry

/-- §12.1. [Barthe, Proposition 3](https://arxiv.org/pdf/math/9705210v1#page=10) and
[Bennett–Carbery–Christ–Tao, Theorem 5.5](https://arxiv.org/pdf/math/0505065v5#page=32). -/
theorem rank_one (D : Datum n (fun _ : Fin m => 1)) (hn : 0 < n)
    (v : Fin m → Space n) (hv : ∀ j x, D.map j x 0 = ∑ i, v j i * x i) :
    blConstant D < ∞ ↔ (fun j => (D.weight j : ℝ)) ∈
      convexHull ℝ {w : Fin m → ℝ | ∃ I : Finset (Fin m),
        I.card = n ∧ LinearIndependent ℝ (fun i : I => v i) ∧
        ∀ j, w j = if j ∈ I then 1 else 0} := by
  sorry

/-- §12.2. Sharp trilinear Young constant.
[Bennett–Carbery–Christ–Tao, Examples 1.5 and 3.8](https://arxiv.org/pdf/math/0505065v5#page=18) -/
theorem young_sharp (k : ℕ) (p q r : ℝ) (hp : p ∈ Set.Ioc 0 1)
    (hq : q ∈ Set.Ioc 0 1) (hr : r ∈ Set.Ioc 0 1) (hs : p + q + r = 2) :
    (⨆ (f : Space k → ℝ≥0∞) (g : Space k → ℝ≥0∞) (h : Space k → ℝ≥0∞)
      (_ : Measurable f) (_ : Measurable g) (_ : Measurable h)
      (_ : (∫⁻ x, f x) = 1) (_ : (∫⁻ x, g x) = 1) (_ : (∫⁻ x, h x) = 1),
      ∫⁻ x, ∫⁻ y, f x ^ p * g y ^ q * h (x + y) ^ r) =
    let factor := fun t : ℝ => (1 - t) ^ (1 - t) / t ^ t
    ENNReal.ofReal ((factor p * factor q * factor r) ^ ((k : ℝ) / 2)) := by
  sorry

end TauCetiRoadmap.BrascampLieb
end
