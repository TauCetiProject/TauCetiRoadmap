import Mathlib
import TauCeti.Analysis.Matrix.CovariancePseudoInverse
import TauCeti.RingTheory.MvPolynomial.Harmonic
import TauCeti.RingTheory.MvPolynomial.JetPairing.Basic
import TauCeti.RingTheory.Polynomial.Laguerre.Basic

/-!
# Suggested statements: Hermite expansions in polar coordinates

`README.md` is the definitive specification of this roadmap. This file gives suggested forms of its
definitions and main statements; it is not an exhaustive checklist, and the targets that the README
states without a Lean name are targets of the same standing.

The Laplacian, the polynomial `r²`, the harmonic polynomials, the Fischer pairing, the Laguerre
polynomials and the pseudoinverse of a covariance matrix are those of Tau Ceti:
`MvPolynomial.laplacian`, `MvPolynomial.normSq`, `MvPolynomial.harmonicSubmodule`,
`MvPolynomial.jetPairing`, `Polynomial.laguerre` and `Matrix.covariancePseudoInverse`.

The README also uses, from Mathlib, `Matrix.toMvPolynomial`,
`MeasureTheory.Measure.measurePreserving_homeomorphUnitSphereProd`,
`MeasureTheory.Measure.toSphere`, `MvPolynomial.IsHomogeneous`, `MvPolynomial.pderiv`,
`ProbabilityTheory.HasGaussianLaw.indepFun_of_covariance_inner`, `ProbabilityTheory.HasLaw`,
`ProbabilityTheory.IndepFun.hasGaussianLaw`, `ProbabilityTheory.map_pi_eq_stdGaussian`,
`ProbabilityTheory.multivariateGaussian`, `ProbabilityTheory.stdGaussian`,
`ProbabilityTheory.stdGaussian_map` and `fourierIntegral_gaussian`; and from Tau Ceti,
`MvPolynomial.IsHomogeneous.laplacian_normSq_pow_mul`,
`MvPolynomial.existsUnique_sum_normSq_pow_mul_eq`, `MvPolynomial.finrank_harmonicSubmodule`,
`MvPolynomial.jetPairing_mul_X`, `MvPolynomial.jetPairing_subst_toMvPolynomial`,
`MvPolynomial.laplacian_linearSubst_of_mul_transpose_eq_one`,
`MvPolynomial.laplacian_normSq_pow_mul`, `Polynomial.hermite_aeval_mul_add_mul`,
`Polynomial.integral_hermite_mul_hermite_gaussianReal`,
`ProbabilityTheory.HasLaw.indepFun_gaussianResidual`,
`TauCeti.Probability.integral_sub_smul_eq_sum_smul_integral_fderiv_multivariateGaussian`,
`TauCeti.gaussianHermitePiBasis`, `TauCeti.hermiteHeat` and
`TauCeti.laplaceBeltrami_harmonicSphereRestriction`.

Three statements of §§1.1 and 1.2 have their proofs here, to be moved as they stand:
`laplacian_pow_eq_zero`, `heatMap_eq_sum` and `jetPairing_normSq_mul`.
-/

open MeasureTheory ProbabilityTheory MvPolynomial
open scoped FourierTransform Matrix

noncomputable section

namespace TauCetiRoadmap.HermiteExpansionsInPolarCoordinates

/-! ## Layer 1: the heat operator on polynomials -/

section Algebra

variable {σ τ R : Type*} [Fintype σ] [Fintype τ] [CommRing R] [Algebra ℚ R]

/-- The operator `exp (t Δ)` on polynomials. On a monomial of degree `n` the powers `Δ ^ k` with
`k > n` vanish, so the exponential series is finite. -/
def heatMap (t : R) : MvPolynomial σ R →ₗ[R] MvPolynomial σ R :=
  (basisMonomials σ R).constr R fun d =>
    ∑ k ∈ Finset.range (d.degree + 1),
      (((1 : ℚ) / k.factorial) • t ^ k) • (laplacian ^ k) (monomial d 1)

/-- The Hermite map `exp (-Δ / 2)`. -/
def hermiteMap : MvPolynomial σ R →ₗ[R] MvPolynomial σ R :=
  heatMap (algebraMap ℚ R (-1 / 2))

omit [Algebra ℚ R] in
/-- §1.1. The Laplacian is nilpotent on the polynomials of bounded degree. -/
theorem laplacian_pow_eq_zero {p : MvPolynomial σ R} {n k : ℕ} (hp : p.IsHomogeneous n)
    (hk : n < k) : (laplacian ^ k) p = 0 := by
  induction k generalizing n p with
  | zero => omega
  | succ k ih =>
    rw [pow_succ, mul_apply_eq_comp]
    rcases Nat.lt_or_ge n 2 with h | h
    · rw [hp.laplacian_eq_zero_of_le_one (by omega), map_zero]
    · exact ih hp.laplacian (by omega)

/-- §1.1. The exponential series, cut at any bound for the degree. -/
theorem heatMap_eq_sum (t : R) {N : ℕ} {p : MvPolynomial σ R} (hp : p.totalDegree ≤ N) :
    heatMap t p = ∑ k ∈ Finset.range (N + 1),
      (((1 : ℚ) / k.factorial) • t ^ k) • (laplacian ^ k) p := by
  have key : ∀ d : σ →₀ ℕ, d.degree ≤ N → heatMap t (monomial d (1 : R)) =
      ∑ k ∈ Finset.range (N + 1),
        (((1 : ℚ) / k.factorial) • t ^ k) • (laplacian ^ k) (monomial d (1 : R)) := by
    intro d hd
    have h1 : heatMap t (monomial d (1 : R)) = ∑ k ∈ Finset.range (d.degree + 1),
        (((1 : ℚ) / k.factorial) • t ^ k) • (laplacian ^ k) (monomial d (1 : R)) := by
      have := (basisMonomials σ R).constr_basis R (fun d : σ →₀ ℕ =>
        ∑ k ∈ Finset.range (d.degree + 1),
          (((1 : ℚ) / k.factorial) • t ^ k) • (laplacian ^ k) (monomial d (1 : R))) d
      rwa [coe_basisMonomials] at this
    rw [h1]
    refine Finset.sum_subset (Finset.range_mono (by omega)) fun k _ hk => ?_
    rw [laplacian_pow_eq_zero (isHomogeneous_monomial (n := d.degree) (1 : R) rfl)
      (by simpa using hk), smul_zero]
  have hdeg : ∀ d ∈ p.support, d.degree ≤ N := fun d hd =>
    (show d.degree ≤ p.totalDegree from le_totalDegree hd).trans hp
  have hsum : ∀ L : MvPolynomial σ R →ₗ[R] MvPolynomial σ R,
      L p = ∑ d ∈ p.support, p.coeff d • L (monomial d 1) := by
    intro L
    conv_lhs => rw [p.as_sum]
    simp only [map_sum]
    refine Finset.sum_congr rfl fun d _ => ?_
    rw [← map_smul, smul_monomial, smul_eq_mul, mul_one]
  rw [hsum (heatMap t), Finset.sum_congr rfl fun d hd => by rw [key d (hdeg d hd)]]
  simp only [Finset.smul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [hsum (laplacian ^ k), Finset.smul_sum]
  exact Finset.sum_congr rfl fun d _ => smul_comm _ _ _

/-- §1.1. The group law. -/
theorem heatMap_heatMap (s t : R) (p : MvPolynomial σ R) :
    heatMap s (heatMap t p) = heatMap (s + t) p := by
  sorry

/-- §1.1. Monomials go to products of Hermite polynomials. -/
theorem hermiteMap_prod_X_pow (α : σ → ℕ) :
    hermiteMap (∏ i, X i ^ α i : MvPolynomial σ R) =
      ∏ i, Polynomial.aeval (X i) (Polynomial.hermite (α i)) := by
  sorry

/-- §1.1. Substitutions along a matrix with orthonormal rows commute with the Hermite map. -/
theorem hermiteMap_aeval_toMvPolynomial [DecidableEq σ] (A : Matrix σ τ R) (hA : A * Aᵀ = 1)
    (p : MvPolynomial σ R) :
    hermiteMap (aeval A.toMvPolynomial p) = aeval A.toMvPolynomial (hermiteMap p) := by
  sorry

omit [Algebra ℚ R] in
/-- §1.2. Multiplication by `r²` is adjoint to the Laplacian for the Fischer pairing. -/
theorem jetPairing_normSq_mul (p q : MvPolynomial σ R) :
    jetPairing (normSq σ R * p) (q : MvPowerSeries σ R) =
      jetPairing p (laplacian q : MvPolynomial σ R) := by
  have h : ∀ i : σ, jetPairing (X i ^ 2 * p) (q : MvPowerSeries σ R) =
      jetPairing p ((pderiv i (pderiv i q) : MvPolynomial σ R) : MvPowerSeries σ R) := by
    intro i
    rw [show X i ^ 2 * p = p * X i * X i by ring, jetPairing_mul_X, jetPairing_mul_X]
    congr 2
    ext d
    simp [MvPowerSeries.coeff_pderiv, MvPolynomial.coeff_pderiv]
  rw [normSq_def, Finset.sum_mul, map_sum, LinearMap.sum_apply, laplacian_apply]
  simp only [h]
  rw [← map_sum]
  congr 1
  ext d
  simp

/-- §1.3. The Hermite map of `r^(2n) h` for a harmonic polynomial `h`. -/
theorem hermiteMap_normSq_pow_mul (n l : ℕ) {h : MvPolynomial σ R}
    (hh : h ∈ harmonicSubmodule σ R l) :
    hermiteMap (normSq σ R ^ n * h) =
      C ((-2) ^ n * (n.factorial : R)) *
        (Polynomial.aeval (C (algebraMap ℚ R (1 / 2)) * normSq σ R)
          (Polynomial.laguerre (algebraMap ℚ R (l + (Fintype.card σ : ℚ) / 2 - 1)) n) * h) := by
  sorry

/-- §1.4. The radial Laguerre polynomial as a sum of products of Hermite polynomials. -/
theorem laguerre_normSq_eq_sum_hermite [DecidableEq σ] (n : ℕ) :
    C ((-2) ^ n) * Polynomial.aeval (C (algebraMap ℚ R (1 / 2)) * normSq σ R)
        (Polynomial.laguerre (algebraMap ℚ R ((Fintype.card σ : ℚ) / 2 - 1)) n) =
      ∑ β ∈ Finset.piAntidiag (Finset.univ : Finset σ) n,
        ∏ i, C (algebraMap ℚ R (1 / (β i).factorial)) *
          Polynomial.aeval (X i) (Polynomial.hermite (2 * β i)) := by
  sorry

end Algebra

/-! ## Layer 2: polar bases of the Gaussian `L²` -/

section Gaussian

variable {σ : Type*} [Fintype σ]

/-- The function `L_n^{(l + d/2 - 1)}(|x|²/2) h(x)`. -/
def laguerreHarmonic (n l : ℕ) (h : MvPolynomial σ ℝ) (x : EuclideanSpace ℝ σ) : ℝ :=
  (Polynomial.laguerre ((l : ℝ) + Fintype.card σ / 2 - 1) n).eval (‖x‖ ^ 2 / 2) * eval x.ofLp h

/-- §1.2. The heat operator as a Gaussian average. -/
theorem integral_eval_add_stdGaussian (p : MvPolynomial σ ℝ) {t : ℝ} (ht : 0 ≤ t)
    (x : EuclideanSpace ℝ σ) :
    ∫ y, eval (x + √(2 * t) • y).ofLp p ∂stdGaussian (EuclideanSpace ℝ σ) =
      eval x.ofLp (heatMap t p) := by
  sorry

/-- §1.2. The Hermite map is isometric from the Fischer pairing to the Gaussian `L²`. -/
theorem integral_hermiteMap_mul_hermiteMap (p q : MvPolynomial σ ℝ) :
    ∫ x, eval x.ofLp (hermiteMap p) * eval x.ofLp (hermiteMap q)
      ∂stdGaussian (EuclideanSpace ℝ σ) = jetPairing p (q : MvPowerSeries σ ℝ) := by
  sorry

/-- §2.1. Orthogonality and norms, with the mean over the unit sphere. -/
theorem integral_laguerreHarmonic_mul [Nonempty σ] (n m l l' : ℕ) {h h' : MvPolynomial σ ℝ}
    (hh : h ∈ harmonicSubmodule σ ℝ l) (hh' : h' ∈ harmonicSubmodule σ ℝ l') :
    ∫ x, laguerreHarmonic n l h x * laguerreHarmonic m l' h' x
        ∂stdGaussian (EuclideanSpace ℝ σ) =
      if n = m ∧ l = l' then
        2 ^ l * Real.Gamma (n + l + Fintype.card σ / 2) /
            (n.factorial * Real.Gamma (Fintype.card σ / 2)) *
          ⨍ y : Metric.sphere (0 : EuclideanSpace ℝ σ) 1,
            eval y.1.ofLp h * eval y.1.ofLp h' ∂(volume : Measure (EuclideanSpace ℝ σ)).toSphere
      else 0 := by
  sorry

/-- §2.2. The polar Hilbert basis. -/
theorem exists_hilbertBasis_laguerreHarmonic (𝕜 : Type*) [RCLike 𝕜] [Nonempty σ] {κ : ℕ → Type*}
    [∀ l, DecidableEq (κ l)] (b : ∀ l, Module.Basis (κ l) ℝ (harmonicSubmodule σ ℝ l))
    (hb : ∀ l i j, ⨍ y : Metric.sphere (0 : EuclideanSpace ℝ σ) 1,
      eval y.1.ofLp (b l i : MvPolynomial σ ℝ) * eval y.1.ofLp (b l j : MvPolynomial σ ℝ)
        ∂(volume : Measure (EuclideanSpace ℝ σ)).toSphere =
      if i = j then 1 else 0) :
    ∃ B : HilbertBasis (ℕ × Σ l, κ l) 𝕜 (Lp 𝕜 2 (stdGaussian (EuclideanSpace ℝ σ))),
      ∀ n l i, B (n, ⟨l, i⟩) =ᵐ[stdGaussian (EuclideanSpace ℝ σ)] fun x =>
        ((√(n.factorial * Real.Gamma (Fintype.card σ / 2) /
            (2 ^ l * Real.Gamma (n + l + Fintype.card σ / 2))) *
          laguerreHarmonic n l (b l i) x : ℝ) : 𝕜) := by
  sorry

/-- §2.3. The polar Hilbert basis for Lebesgue measure. -/
theorem exists_hilbertBasis_laguerreHarmonic_volume (𝕜 : Type*) [RCLike 𝕜] [Nonempty σ]
    {κ : ℕ → Type*} [∀ l, DecidableEq (κ l)]
    (b : ∀ l, Module.Basis (κ l) ℝ (harmonicSubmodule σ ℝ l))
    (hb : ∀ l i j, ⨍ y : Metric.sphere (0 : EuclideanSpace ℝ σ) 1,
      eval y.1.ofLp (b l i : MvPolynomial σ ℝ) * eval y.1.ofLp (b l j : MvPolynomial σ ℝ)
        ∂(volume : Measure (EuclideanSpace ℝ σ)).toSphere =
      if i = j then 1 else 0) :
    ∃ B : HilbertBasis (ℕ × Σ l, κ l) 𝕜 (Lp 𝕜 2 (volume : Measure (EuclideanSpace ℝ σ))),
      ∀ n l i, B (n, ⟨l, i⟩) =ᵐ[volume] fun x =>
        ((√(2 ^ ((Fintype.card σ : ℝ) / 2) * (4 * Real.pi) ^ l * n.factorial *
            Real.Gamma (Fintype.card σ / 2) /
            (2 ^ l * Real.Gamma (n + l + Fintype.card σ / 2))) *
          ((Polynomial.laguerre ((l : ℝ) + Fintype.card σ / 2 - 1) n).eval
              (2 * Real.pi * ‖x‖ ^ 2) *
            eval x.ofLp (b l i : MvPolynomial σ ℝ) * Real.exp (-Real.pi * ‖x‖ ^ 2)) : ℝ) : 𝕜) := by
  sorry

end Gaussian

/-! ## Layer 3: operators diagonal in the polar basis -/

section Operators

variable {σ : Type*} [Fintype σ]

/-- The Euler operator `x · ∇` on polynomials. -/
def euler {R : Type*} [CommRing R] (p : MvPolynomial σ R) : MvPolynomial σ R :=
  ∑ i, X i * pderiv i p

/-- The operator `r² Δ - (x · ∇)² - (d - 2) x · ∇`, the Laplacian of the sphere on angles. -/
def angularLaplacian {R : Type*} [CommRing R] (p : MvPolynomial σ R) : MvPolynomial σ R :=
  normSq σ R * laplacian p - euler (euler p) - C ((Fintype.card σ : R) - 2) * euler p

/-- §3.1. The joint eigenspaces of the number operator and the angular Laplacian. -/
theorem eigen_iff_exists_laguerre_mul_harmonic [Nonempty σ] (n l : ℕ) (p : MvPolynomial σ ℝ) :
    (euler p - laplacian p = C ((2 * n + l : ℕ) : ℝ) * p ∧
        angularLaplacian p = -C ((l : ℝ) * (l + Fintype.card σ - 2)) * p) ↔
      ∃ h ∈ harmonicSubmodule σ ℝ l, p =
        Polynomial.aeval (C (1 / 2 : ℝ) * normSq σ ℝ)
          (Polynomial.laguerre ((l : ℝ) + Fintype.card σ / 2 - 1) n) * h := by
  sorry

/-- §3.2. The exponential moments of a Hermite polynomial, for complex frequencies. -/
theorem integral_hermiteMap_mul_cexp (p : MvPolynomial σ ℝ) (ζ : σ → ℂ) :
    ∫ x, (eval x.ofLp (hermiteMap p) : ℂ) * Complex.exp (∑ i, ζ i * (x i : ℂ))
        ∂stdGaussian (EuclideanSpace ℝ σ) =
      aeval ζ p * Complex.exp ((∑ i, ζ i ^ 2) / 2) := by
  sorry

/-- §3.2. The polar Hermite functions are eigenfunctions of the Fourier transform. -/
theorem fourier_laguerre_mul_harmonic (n l : ℕ) {h : MvPolynomial σ ℝ}
    (hh : h ∈ harmonicSubmodule σ ℝ l) (ξ : EuclideanSpace ℝ σ) :
    𝓕 (fun x : EuclideanSpace ℝ σ =>
        (((Polynomial.laguerre ((l : ℝ) + Fintype.card σ / 2 - 1) n).eval (2 * Real.pi * ‖x‖ ^ 2) *
          eval x.ofLp h * Real.exp (-Real.pi * ‖x‖ ^ 2) : ℝ) : ℂ)) ξ =
      (-Complex.I) ^ (2 * n + l) *
        (((Polynomial.laguerre ((l : ℝ) + Fintype.card σ / 2 - 1) n).eval (2 * Real.pi * ‖ξ‖ ^ 2) *
          eval ξ.ofLp h * Real.exp (-Real.pi * ‖ξ‖ ^ 2) : ℝ) : ℂ) := by
  sorry

/-- §3.3. The generating function of the Laguerre polynomials. -/
theorem hasSum_laguerre_mul_pow {a r x : ℝ} (hr : |r| < 1) :
    HasSum (fun n : ℕ => (Polynomial.laguerre a n).eval x * r ^ n)
      ((1 - r) ^ (-a - 1) * Real.exp (-x * r / (1 - r))) := by
  sorry

/-- §3.3. The Hille–Hardy formula, with the series of the modified Bessel function written out.
`Real.Gamma` is `0` at its poles, so the terms with a pole vanish. -/
theorem hasSum_hilleHardy {a r x y : ℝ} (hr : |r| < 1) :
    Summable (fun m : ℕ => (x * y * r / (1 - r) ^ 2) ^ m /
        ((m.factorial : ℝ) * Real.Gamma (m + a + 1))) ∧
      HasSum (fun n : ℕ => (n.factorial : ℝ) / Real.Gamma (n + a + 1) *
          (Polynomial.laguerre a n).eval x * (Polynomial.laguerre a n).eval y * r ^ n)
        ((1 - r) ^ (-a - 1) * Real.exp (-(x + y) * r / (1 - r)) *
          ∑' m : ℕ, (x * y * r / (1 - r) ^ 2) ^ m /
            ((m.factorial : ℝ) * Real.Gamma (m + a + 1))) := by
  sorry

end Operators

/-! ## Layer 4: two Gaussian vectors -/

section Brackets

variable {R : Type*} [CommRing R]

/-- The coefficient of `x^j y^(m+n-j)` in `(c x + s y)^m (-s x + c y)^n`. -/
def rotationBracket (c s : R) (m n j : ℕ) : R :=
  ((Polynomial.C c * Polynomial.X + Polynomial.C s) ^ m *
    (-Polynomial.C s * Polynomial.X + Polynomial.C c) ^ n).coeff j

/-- §4.1. The product of two Hermite polynomials in rotated variables. -/
theorem hermite_mul_hermite_rotation {c s : R} (hcs : c ^ 2 + s ^ 2 = 1) (m n : ℕ) (x y : R) :
    Polynomial.aeval (c * x + s * y) (Polynomial.hermite m) *
        Polynomial.aeval (-s * x + c * y) (Polynomial.hermite n) =
      ∑ j ∈ Finset.range (m + n + 1), rotationBracket c s m n j *
        Polynomial.aeval x (Polynomial.hermite j) *
        Polynomial.aeval y (Polynomial.hermite (m + n - j)) := by
  sorry

/-- §4.1. The brackets of a fixed total degree form an orthogonal matrix, after normalization. -/
theorem sum_rotationBracket_mul {c s : R} (hcs : c ^ 2 + s ^ 2 = 1) {N m m' : ℕ} (hm : m ≤ N)
    (hm' : m' ≤ N) :
    ∑ j ∈ Finset.range (N + 1), (j.factorial * (N - j).factorial : R) *
        rotationBracket c s m (N - m) j * rotationBracket c s m' (N - m') j =
      if m = m' then (m.factorial * (N - m).factorial : R) else 0 := by
  sorry

end Brackets

section Two

variable {σ : Type*} [Fintype σ]

/-- §4.2. A function of the difference, integrated against two Hermite polynomials. -/
theorem integral_comp_sub_mul_hermiteMap {j k : ℕ} {p q : MvPolynomial σ ℝ}
    (hp : p.IsHomogeneous j) (hq : q.IsHomogeneous k) {F : EuclideanSpace ℝ σ → ℝ}
    (hF : Integrable (fun z => F z * (1 + ‖z‖) ^ (j + k)) (stdGaussian (EuclideanSpace ℝ σ))) :
    ∫ w : EuclideanSpace ℝ σ × EuclideanSpace ℝ σ,
        F ((√2)⁻¹ • (w.1 - w.2)) * eval w.1.ofLp (hermiteMap p) * eval w.2.ofLp (hermiteMap q)
        ∂(stdGaussian (EuclideanSpace ℝ σ)).prod (stdGaussian (EuclideanSpace ℝ σ)) =
      (-1) ^ k * (√2)⁻¹ ^ (j + k) *
        ∫ z, F z * eval z.ofLp (hermiteMap (p * q)) ∂stdGaussian (EuclideanSpace ℝ σ) := by
  sorry

variable [DecidableEq σ] {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
  {U V : Ω → EuclideanSpace ℝ σ}

/-- §4.3. The barycentre of two independent Gaussian vectors: its law, and its independence of the
difference. The covariance matrices, and their sum, may be singular. -/
theorem indepFun_barycentre_sub {u₁ u₂ : EuclideanSpace ℝ σ} {S₁ S₂ K : Matrix σ σ ℝ}
    (hS₁ : S₁.PosSemidef) (hS₂ : S₂.PosSemidef)
    (hK : K = S₁ * (S₁ + S₂).covariancePseudoInverse)
    (hU : HasLaw U (multivariateGaussian u₁ S₁) P) (hV : HasLaw V (multivariateGaussian u₂ S₂) P)
    (hUV : IndepFun U V P) :
    IndepFun (fun ω => U ω - K.toEuclideanLin (U ω - V ω)) (fun ω => U ω - V ω) P ∧
      HasLaw (fun ω => U ω - K.toEuclideanLin (U ω - V ω))
        (multivariateGaussian (u₁ - K.toEuclideanLin (u₁ - u₂)) (S₁ - K * S₁)) P := by
  sorry

/-- §4.3. For scalar covariances `a U + b V` is independent of `U - V` only if `a v₁ = b v₂`. -/
theorem indepFun_smul_add_smul_sub_iff [Nonempty σ] {u₁ u₂ : EuclideanSpace ℝ σ} {v₁ v₂ : ℝ}
    (hv₁ : 0 ≤ v₁) (hv₂ : 0 ≤ v₂)
    (hU : HasLaw U (multivariateGaussian u₁ (v₁ • (1 : Matrix σ σ ℝ))) P)
    (hV : HasLaw V (multivariateGaussian u₂ (v₂ • (1 : Matrix σ σ ℝ))) P)
    (hUV : IndepFun U V P) (a b : ℝ) :
    IndepFun (fun ω => a • U ω + b • V ω) (fun ω => U ω - V ω) P ↔ a * v₁ = b * v₂ := by
  sorry

end Two

/-! ## Layer 5: Cartesian tensors -/

section Tensors

variable {σ : Type*} [Fintype σ]

/-- §5.1. Derivatives of the Gaussian are Hermite polynomials times the Gaussian. -/
theorem iteratedFDeriv_exp_neg_norm_sq (k : ℕ) (x : EuclideanSpace ℝ σ)
    (w : Fin k → EuclideanSpace ℝ σ) :
    iteratedFDeriv ℝ k (fun y : EuclideanSpace ℝ σ => Real.exp (-‖y‖ ^ 2 / 2)) x w =
      (-1) ^ k * Real.exp (-‖x‖ ^ 2 / 2) *
        eval x.ofLp (hermiteMap (∏ j, ∑ i, C (w j i) * X i)) := by
  sorry

/-- The explicit harmonic projection of a homogeneous polynomial of degree `k`. -/
def harmonicProjection {R : Type*} [CommRing R] [Algebra ℚ R] (k : ℕ) (p : MvPolynomial σ R) :
    MvPolynomial σ R :=
  ∑ j ∈ Finset.range (k / 2 + 1),
    ((-1) ^ j / (2 ^ j * j.factorial *
        ∏ i ∈ Finset.range j, (2 * k + Fintype.card σ - 4 - 2 * i : ℚ)) : ℚ) •
      (normSq σ R ^ j * (laplacian ^ j) p)

/-- §5.2. The projection is harmonic and differs from the polynomial by a multiple of `r²`. -/
theorem harmonicProjection_spec {R : Type*} [CommRing R] [Algebra ℚ R] [Nonempty σ] {k : ℕ}
    {p : MvPolynomial σ R} (hp : p.IsHomogeneous k) :
    harmonicProjection k p ∈ harmonicSubmodule σ R k ∧
      normSq σ R ∣ p - harmonicProjection k p := by
  sorry

end Tensors

end TauCetiRoadmap.HermiteExpansionsInPolarCoordinates
