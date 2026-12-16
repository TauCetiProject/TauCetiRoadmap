# Roadmap: FLRW cosmology, ΛCDM, and the de Sitter horizon bridge (`CosmologyFLRW`)

**Summary.** This roadmap develops the scale-factor differential equations of Friedmann–Lemaître–Robertson–Walker (FLRW) cosmology, their ΛCDM consequences, and the de Sitter horizon-entropy bridge directly over `ℝ` and Mathlib's `deriv`:
- **Layer 1** defines the spatial geometry (`Spherical`, `Flat`, `Saddle`), the FLRW scale-factor model (`FLRW` on an open order-connected real interval with positive twice-differentiable scale factor), the cosmic fluid (`CosmicFluid`), the Hubble and deceleration parameters (`hubbleConstant`, `decelerationParameter`), the tangent-line / Big-Bang lower bounds (`FLRW.bddBelow_I_of_decelerating`), and the first- and second-order Friedmann system (`FirstOrderFriedmann`, `SecondOrderFriedmann`, `FriedmannSolution`).
- **Layer 2** proves the conservation law (`ContinuityEquation`) and its two conditional implications with the Friedmann equations, the barotropic density scalings (`ρ ∝ a^{-3(1+w)}`), the density parameters (`ρ_c`, `Ω`, `Ω_Λ`, `Ω_K`) with the closure identity `Ω + Ω_Λ + Ω_K = 1`, the ΛCDM deceleration identity `q = ½(Ω_m + 2Ω_r - 2Ω_Λ)`, age/acceleration criteria, and exact solutions (power-law, radiation, Einstein–de Sitter, Milne, Einstein static, and de Sitter).
- **Layer 3** formalizes the Gibbons–Hawking de Sitter cosmological horizon radius `r_H = √(3/Λ)`, area `A = 4π r_H² = 12π/Λ`, and the inverse entropic cosmological constant `Λ(S, ℓ) = 3π/(ℓ² S)` with its strict decrease in `S > 0` and its de Sitter Friedmann solutions.

**Placement.** All declarations live under `TauCeti/Geometry/Manifold/Lorentzian/` in `TauCeti`, using the proposed root namespace `Cosmology.FLRW` (distinct from `TauCeti.Manifold`). Identifiers in backticks not declared in `Suggested.lean` are proposed implementation names.

**Scope and ownership.**
- *Spacetime metric:* The warped Robertson–Walker spacetime `I ×_a Σ` with metric `-dt² + a(t)² h` and Ricci curvature already belongs to `LorentzianGeometry`. `CosmologyFLRW` owns only the **scale-factor ODE system**, conservation laws, density parameters, exact scale-factor solutions, and the de Sitter horizon-entropy bridge; it does not redefine a spacetime metric.
- *Horizon area–entropy law:* `HorizonThermodynamicsAndUnruh` owns the general Bekenstein–Hawking area–entropy law `bekensteinHawkingEntropy A ℓ = A / (4ℓ²)`. `CosmologyFLRW` owns `deSitterHorizonRadius`, `deSitterHorizonArea`, and `entropyCosmologicalConstant S ℓ = 3π/(ℓ² S)` together with its Friedmann bridges; `TightBindingAlphaModel`'s `cosmologicalConstantBits N ℓ` equals `entropyCosmologicalConstant (N log 2) ℓ` (cross-referencing §3.1 is left to that roadmap).
- *Prior formalization:* `leanprover-community/physlib` (Apache 2.0) formalizes FLRW scale-factor equations (`Physlib/Cosmology/FLRW/`) using wrapper types `Time` and `SpeedOfLight`. Physlib is not a dependency of Tau Ceti, so all targets remain targets here; Physlib is cited only as bibliography, and this roadmap works directly over `ℝ`, Mathlib's `deriv`, and `c : ℝ` (`0 < c`).

## Conventions

- **Cosmic time and derivatives.** Cosmic time is modeled directly as `t : ℝ`, and time derivatives use Mathlib's `deriv : (ℝ → ℝ) → ℝ → ℝ` (`deriv a t` for `a'(t)`, `deriv (deriv a) t` for `a''(t)`).
- **Speed of light (`c : ℝ`).** Represented as a real parameter `c : ℝ` with `0 < c` (or `c ≠ 0`) where positivity/invertibility is needed.
- **Spatial geometry (`SpatialGeometry`).** Inductive type with constructors `Spherical (k : ℝ) (h : k < 0)`, `Flat`, and `Saddle (k : ℝ) (h : k > 0)`. The signed radial profile is `S = k sin(r/k)` for `Spherical k` (`(-k) sin(-r/k) = k sin(r/k)` is even in `k`, and `curvature = 1/k² > 0` is invariant under `k ↦ -k`), `S = r` for `Flat` (`curvature = 0`), and `S = k sinh(r/k)` for `Saddle k` (`curvature = -1/k² < 0`).
- **FLRW model (`FLRW`).** A structure carrying `I : Set ℝ` (`isOpen_I : IsOpen I`, `ordConnected_I : I.OrdConnected`), `a : ℝ → ℝ` (`a_pos : ∀ t ∈ I, 0 < a t`, `differentiableOn_a : DifferentiableOn ℝ a I`, `differentiableOn_deriv_a : DifferentiableOn ℝ (deriv a) I`), and `geometry : SpatialGeometry`. Positivity and regularity on an open connected interval exclude degenerate zero-scale-factor pathologies (times with `deriv a t = 0` remain allowed).
- **Cosmic fluid (`CosmicFluid`).** Pair `ρ, p : ℝ → ℝ` (mass density — energy density divided by `c²` — and pressure), with `CosmicFluid.empty` (`ρ = 0, p = 0`), barotropic pressure `barotropicPressure w ρ c t = w * ρ t * c²`, and folded cosmological constant `addCosmologicalConstant` (`ρ_Λ = Λ c² / (8πG)`, `p_Λ = -ρ_Λ c²`).
- **Hubble and deceleration parameters.** `hubbleConstant a t = deriv a t / a t`; `decelerationParameter a t = -(deriv (deriv a) t * a t) / (deriv a t)²`.
- **Horizon bridge.** `deSitterHorizonRadius Λ = √(3/Λ)`, `deSitterHorizonArea Λ = 4π * (deSitterHorizonRadius Λ)²`, `entropyCosmologicalConstant S ℓ = 3π / (ℓ² S)`.

## Layer 1: Scale-factor kinematics and the Friedmann system

### 1.1 Spatial geometry and curvature

Define `SpatialGeometry` (`Spherical k (h : k < 0)`, `Flat`, `Saddle k (h : k > 0)`), the radial profile `S` (`k sin(r/k)` for `Spherical k`, `r` for `Flat`, `k sinh(r/k)` for `Saddle k`), its flat limits as `k → ∞` (`k sin(r/k) → r` and `k sinh(r/k) → r`), and `SpatialGeometry.curvature` (`1/k²`, `0`, `-1/k²`) with sign lemmas.
*Needs:* Mathlib only.
*Locator:* O'Neill, *Semi-Riemannian Geometry*, Ch. 12; Wald, *General Relativity*, §5.2 *(exact equation/page locators pending verification)*.

### 1.2 FLRW scale-factor models and cosmic fluids

Define `FLRW` (with `isOpen_I`, `ordConnected_I`, `a_pos`, `differentiableOn_a`, `differentiableOn_deriv_a`), `CosmicFluid`, `CosmicFluid.empty`, `cosmologicalConstantDensity`, `cosmologicalConstantPressure`, and `addCosmologicalConstant`, plus `a_ne_zero`, `differentiableAt_a`, and `differentiableAt_deriv_a` on `U.I`.
*Needs:* §1.1.
*Locator:* Wald, *General Relativity* (1984), §5.2 *(exact equation/page locators pending verification)*.

### 1.3 Hubble identities, tangent-line and Big-Bang bounds

Define `hubbleConstant` and `decelerationParameter`. Prove:
- `deriv_hubbleConstant`: for `t ∈ U.I`, `deriv (hubbleConstant U.a) t = (deriv (deriv U.a) t * U.a t - (deriv U.a t)²) / (U.a t)²`.
- `decelerationParameter_eq_one_plus_hubbleConstant`: for `t ∈ U.I` with `deriv U.a t ≠ 0`, `q(t) = -1 - deriv H(t) / H(t)²`.
- `deriv_hubbleConstant_eq_neg_sq_mul`: for `t ∈ U.I` with `deriv U.a t ≠ 0`, `deriv H(t) = -H(t)² * (1 + q(t))`.
- The tangent-line upper bound `scaleFactor_le_tangent`: if `a'' ≤ 0` on `U.I` and `a'(t₀) > 0`, then `a(t) ≤ a(t₀) + a'(t₀)(t - t₀)`. Deduce `FLRW.bddBelow_I_of_decelerating`: every `t ∈ U.I` satisfies `t > t₀ - a(t₀) / a'(t₀)`, so `U.I` is bounded below (Big-Bang singularity bound).
*Needs:* §1.2.
*Locator:* Wald, *General Relativity* (1984), §5.2, pp. 97–99. *Prior formalization:* `Physlib/Cosmology/FLRW/Basic.lean`.
*Check:* For `a(t) = (t/t₀)^{2/3}` on `(0, ∞)` at `t₀ > 0`, `a'(t₀) = 2/(3 t₀) > 0`, `a'' ≤ 0`, and `t₀ - a(t₀)/a'(t₀) = -t₀/2 < 0 < t`.

### 1.4 The Friedmann equations

Define:
- `FirstOrderFriedmann a ρ k Λ G c t`: `(deriv a t / a t)² = (8πG/3) ρ t - k c² / (a t)² + Λ c² / 3`.
- `SecondOrderFriedmann a ρ p Λ G c t`: `deriv (deriv a) t / a t = -(4πG/3) (ρ t + 3 p t / c²) + Λ c² / 3`.
- `FriedmannSolution U F Λ G c`: both equations hold on `U.I` with `k = U.geometry.curvature`.
*Needs:* §§1.2–1.3.
*Locator:* Wald, *General Relativity*, §5.2, Eqs. (5.2.14)–(5.2.15).

## Layer 2: Conservation law, density parameters, and ΛCDM

### 2.1 Continuity equation and barotropic scaling

Define `ContinuityEquation a ρ p c t` (`deriv ρ t = -3 H(t) (ρ t + p t / c²)`). Prove the two conditional implications:
1. `FriedmannSolution.continuityEquation`: if `U, F, Λ, G, c` is a `FriedmannSolution` with `c ≠ 0` and `G ≠ 0`, then `ContinuityEquation` holds on `U.I` (differentiability of `F.ρ` follows from `FirstOrderFriedmann`).
2. `secondOrderFriedmann_of_continuityEquation`: if `FirstOrderFriedmann` and `ContinuityEquation` hold on `U.I` and `deriv U.a t ≠ 0`, then `SecondOrderFriedmann` holds at `t`. (The hypothesis `deriv U.a t ≠ 0` is necessary: for `a ≡ 1`, `k = Λ = 0`, `ρ ≡ 0`, `p ≡ 1`, `G = 1`, the first-order and continuity equations hold as `0 = 0` while the second-order equation reads `0 = -4π/c²`.)

Define `barotropicPressure w ρ c t = w * ρ t * c²` and prove `barotropic_density_scaling`: if `F.p = barotropicPressure w F.ρ c`, `ContinuityEquation U.a F.ρ F.p c` holds on `U.I`, and `F.ρ` is differentiable on `U.I`, then there exists a constant `C : ℝ` such that `∀ t ∈ U.I, F.ρ t = C * (U.a t)^(-3*(1+w))` (using `U.ordConnected_I`; with dust `w = 0`, radiation `w = 1/3`, and vacuum `w = -1` instances) and the Λ-folding equivalence `friedmannSolution_iff_addCosmologicalConstant` (requiring `G ≠ 0`).
*Needs:* §1.4.
*Locator:* Wald, *General Relativity*, §5.2, Eq. (5.2.16).

### 2.2 Density parameters and the closure identity

Define for `U : FLRW`, `G c : ℝ`, `t : ℝ`:
- `FLRW.criticalDensity U G t = 3 * hubbleConstant U.a t ^ 2 / (8 * π * G)`,
- `FLRW.densityParameter U F G t = F.ρ t / U.criticalDensity G t`,
- `FLRW.lambdaDensityParameter U Λ c t = Λ * c² / (3 * hubbleConstant U.a t ^ 2)`,
- `FLRW.curvatureDensityParameter U c t = -U.geometry.curvature * c² / (U.a t ^ 2 * hubbleConstant U.a t ^ 2)`.

Prove the closure identity `FLRW.densityParameter_add_lambda_add_curvature`: for a `FriedmannSolution` with `hubbleConstant U.a t ≠ 0` at `t ∈ U.I`, `Ω + Ω_Λ + Ω_K = 1`.
*Needs:* §1.4.
*Locator:* Wald, *General Relativity* (1984), §5.2 *(equation numbers pending verification)*. *Prior formalization:* `Physlib/Cosmology/FLRW/DensityParameters.lean`.

### 2.3 ΛCDM deceleration, acceleration criteria, and age bounds

For a `FriedmannSolution` decomposing into dust `Fm` (`w = 0`) and radiation `Fr` (`w = 1/3`), prove `FLRW.decelerationParameter_lambdaCDM`:
`q(t) = ½ (Ω_m(t) + 2 Ω_r(t) - 2 Ω_Λ(t))` for every `t ∈ U.I`.
Prove the acceleration equivalence `deriv_deriv_scaleFactor_pos_iff` (`a'' > 0 ↔ ρ + 3p/c² < Λc²/(4πG)` for `G > 0`), `deriv_scaleFactor_ne_zero` (for `k ≤ 0`, `Λ ≥ 0`, `G > 0`, `ρ > 0`) and the resulting monotonicity, and the Big-Bang age bounds (`lt_of_mem_I`: `t > t₀ - 1 / H(t₀)` for `t ∈ U.I`, and `bddBelow_I`: `BddBelow U.I`) under `G > 0`, `0 < c`, `a'(t₀) > 0`, and either (`Λ = 0`, `ρ ≥ 0`, `p ≥ 0` on `U.I`) or (`ρ + 3p/c² ≥ Λc²/(4πG)` on `U.I`).
*Needs:* §§2.1–2.2.
*Locator:* Weinberg, *Cosmology* (2008), §1.5; Peebles, *Principles of Physical Cosmology* (1993), Ch. 5; Wald, *General Relativity* (1984), §5.2. *Prior formalization:* `Physlib/Cosmology/FLRW/FriedmannSolution.lean`.
*Check:* For Einstein–de Sitter (`a(t) = (t/t₀)^{2/3}`, `k = Λ = 0`, `w = 0`), `q = 1/2` and `Ω_m = 1`; for de Sitter (`ρ = p = 0`, `k = 0`, `Λ > 0`), `q = -1` and `Ω_Λ = 1`. Negative control: `Flat`, `Λ = 0`, `G > 0`, `ρ ≡ ρ₀ > 0`, `p ≡ -ρ₀ c²`, `a(t) = exp(Ht)` with `H² = 8πGρ₀/3` on `Set.univ` satisfies `a' > 0` without a Big-Bang lower bound (`ρ + 3p/c² = -2ρ₀ < 0`).

### 2.4 Exact solutions

Construct and verify:
- Power-law family `a(t) = a₀ (t/t₀)^α` on `(0, ∞)` (`t₀ > 0`, `a₀ > 0`, `α ≠ 0`, `Flat`, `Λ = 0`, `G ≠ 0`) with `ρ(t) = 3 α² / (8 π G t²)` and `p(t) = (2 / (3 α) - 1) ρ(t) c²`, specializing to radiation (`α = 1/2`, `w = 1/3`) and Einstein–de Sitter (`α = 2/3`, `w = 0`).
- Milne model `a(t) = c t` on `(0, ∞)` with `ρ = 0`, `p = 0`, `Λ = 0`, and `Saddle 1` (`k = 1`, `curvature = -1`).
- Einstein static model `a(t) ≡ a₀` (`a₀ > 0`) on `Set.univ` with `Spherical k h`, constant `ρ₀, p₀`, and `Λ` satisfying `Λ c² = 4 π G (ρ₀ + 3 p₀ / c²)` and `1/k² = (4 π G / c²) (ρ₀ + p₀ / c²)` (for dust `p₀ = 0`: `Λ c² = 4 π G ρ₀` and `1/k² = Λ`).
- De Sitter scale factor `deSitterScaleFactor a₀ σ Λ c t = a₀ exp(σ √(Λ/3) c t)` (`Λ > 0`, `0 < c`, `a₀ ≠ 0`, `σ ∈ {1, -1}`), its first- and second-order Friedmann proofs (`deSitterScaleFactor_firstOrderFriedmann`, `deSitterScaleFactor_secondOrderFriedmann`), `hubbleConstant = σ √(Λ/3) c`, `q = -1`, and `not_bddBelow_deSitter_I` (`I = Set.univ`).
*Needs:* §1.4.
*Locator:* Wald, *General Relativity* (1984), §5.2; O'Neill, *Semi-Riemannian Geometry* (1983), Ch. 12. *Prior formalization:* `Physlib/Cosmology/FLRW/Solutions.lean` and `DeSitter.lean`.

## Layer 3: The de Sitter horizon bridge

### 3.1 De Sitter horizon radius, area, and entropic cosmological constant

Define:
- `deSitterHorizonRadius Λ = √(3 / Λ)`,
- `deSitterHorizonArea Λ = 4 * π * (deSitterHorizonRadius Λ) ^ 2`,
- `entropyCosmologicalConstant S ℓ = 3 * π / (ℓ ^ 2 * S)`.

Prove:
1. `deSitterHorizonArea_eq` (definitional sanity check): for `0 < Λ`, `deSitterHorizonArea Λ = 12 * π / Λ`.
2. `entropyCosmologicalConstant_strictAntiOn` (definitional sanity check): for `ℓ ≠ 0`, `S ↦ entropyCosmologicalConstant S ℓ` is strictly decreasing on `(0, ∞)`.
3. `deSitterScaleFactor_entropyCosmologicalConstant`: for `S > 0`, `ℓ ≠ 0`, `c ≠ 0`, `a₀ ≠ 0`, `σ ∈ {1, -1}`, setting `Λ = entropyCosmologicalConstant S ℓ` gives `0 < Λ`, so `deSitterScaleFactor a₀ σ Λ c` solves both Friedmann equations (`FirstOrderFriedmann` and `SecondOrderFriedmann`) with `hubbleConstant (deSitterScaleFactor a₀ σ Λ c) t ^ 2 = π * c ^ 2 / (ℓ ^ 2 * S)`.
*Needs:* §2.4.
*Locator:* G. W. Gibbons and S. W. Hawking, *Cosmological event horizons, thermodynamics, and particle creation*, Phys. Rev. D 15 (1977), 2738–2751, §§II–III *(exact section/equation verification pending)*.
*Check:* At `S = N log 2` this gives `Λ = 3π / (ℓ² N log 2)` with `deSitterHorizonArea Λ = 4 ℓ² N log 2`.

## References

- C. W. Misner, K. S. Thorne, and J. A. Wheeler, *Gravitation*, W. H. Freeman, 1973 (§1.2).
- B. O'Neill, *Semi-Riemannian Geometry with Applications to Relativity*, Academic Press, 1983 (Ch. 12).
- P. J. E. Peebles, *Principles of Physical Cosmology*, Princeton University Press, 1993 (Ch. 5).
- E. F. Taylor and J. A. Wheeler, *Spacetime Physics*, 2nd ed., W. H. Freeman, 1992 (Ch. 1).
- R. M. Wald, *General Relativity*, University of Chicago Press, 1984 (§2.1, §5.2, Appendix F).
- S. Weinberg, *Cosmology*, Oxford University Press, 2008 (§1.5).
- G. W. Gibbons and S. W. Hawking, *Cosmological event horizons, thermodynamics, and particle creation*, Phys. Rev. D 15 (1977), 2738–2751.
- `leanprover-community/physlib` (Apache 2.0), `Physlib/Cosmology/FLRW/` (prior formalization cited as bibliography).
