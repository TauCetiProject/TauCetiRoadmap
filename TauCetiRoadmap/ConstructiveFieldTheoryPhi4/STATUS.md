<!--tauceti-status:v1 {"roadmap":"ConstructiveFieldTheoryPhi4","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the φ⁴ measure and 0.2 (scaling, moments at b = 0, hard limit to Ising); vanishing odd moments of even measures","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"d7ebfec6adfa1c5fec75392bd9925adc4786de887bd27294d54632b0f1417102","roadmap":"ConstructiveFieldTheoryPhi4","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: ConstructiveFieldTheoryPhi4

This file documents the status of the ConstructiveFieldTheoryPhi4 roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 0 has begun. Its admissibility API (0.1) is essentially complete, but the φ⁴ single-site measure (0.2) does not exist yet. None of Layers 1–7 has started: there are no Gibbs measures, no Griffiths–Simon class, no correlation inequalities, no torus results and no random fields.

### Named results

- **Exponential moments on finite products** — for an admissible single-site measure ρ, ∫ exp(c Σ_x φ_x²) dρ^{⊗V} = (∫ exp(cφ²) dρ)^{|V|}, and this is finite. This is the bound that will give stability of every coupling in Layer 1 ([`integral_exp_mul_sum_sq`](https://taucetiproject.org/docs/TauCeti/Probability/LatticeFieldTheory/Admissible.html#TauCeti.LatticeFieldTheory.integral_exp_mul_sum_sq), [`integrable_exp_mul_sum_sq`](https://taucetiproject.org/docs/TauCeti/Probability/LatticeFieldTheory/Admissible.html#TauCeti.LatticeFieldTheory.IsAdmissible.integrable_exp_mul_sum_sq)).
- **The growth condition implies admissibility** — if ∫ exp(|φ|^α) dρ < ∞ for some α > 2, then ρ is admissible. This links the Aizenman–Duminil-Copin growth condition used to define the Griffiths–Simon class to the admissibility condition used to build Gibbs measures ([`isAdmissible_of_integrable_exp_abs_rpow`](https://taucetiproject.org/docs/TauCeti/Probability/LatticeFieldTheory/Admissible.html#TauCeti.LatticeFieldTheory.isAdmissible_of_integrable_exp_abs_rpow)).
- **Super-Gaussian densities are admissible** — a density bounded near infinity by C·exp(−ψ(φ)) with ψ(φ)/φ² → ∞ gives an admissible measure. The φ⁴ measures will be shown admissible through this route ([`isAdmissible_withDensity`](https://taucetiproject.org/docs/TauCeti/Probability/LatticeFieldTheory/Admissible.html#TauCeti.LatticeFieldTheory.isAdmissible_withDensity)).
- **Gaussians are not admissible** — against a real Gaussian of variance v > 0, exp(φ²/(2v)) is not integrable. This is why the definition asks for every c rather than some c ([`not_isAdmissible_gaussianReal`](https://taucetiproject.org/docs/TauCeti/Probability/LatticeFieldTheory/Admissible.html#TauCeti.LatticeFieldTheory.not_isAdmissible_gaussianReal)).
- **Evenness through the characteristic function** — a finite measure on a complete second-countable real inner product space is invariant under negation exactly when its characteristic function is real ([`isNegInvariant_iff_forall_charFun_im_eq_zero`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/CharacteristicFunction/NegInvariant.html#MeasureTheory.isNegInvariant_iff_forall_charFun_im_eq_zero)).

### Notable definitions and infrastructure

- **Admissible single-site measures** — [`IsAdmissible`](https://taucetiproject.org/docs/TauCeti/Probability/LatticeFieldTheory/Admissible.html#TauCeti.LatticeFieldTheory.IsAdmissible) asks that exp(cφ²) be integrable for every real c. It agrees with the library's `integrableExpSet` formulation, and it gives integrability of every polynomial and of every measurable function dominated by C·exp(cφ²). Each later layer integrates against products of such measures.
- **Closure under tilting** — admissibility survives tilting by exp(aφ² + hφ) and, more generally, by any exponent bounded above by a quadratic ([`tilted_quadratic`](https://taucetiproject.org/docs/TauCeti/Probability/LatticeFieldTheory/Admissible.html#TauCeti.LatticeFieldTheory.IsAdmissible.tilted_quadratic)). It also survives scaling, translation and finite sums. These are the moves that 1.1 makes when it absorbs a diagonal term into the single-site measure.
- **The Ising single-site measure** — the [Rademacher law](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Rademacher/Basic.html#TauCeti.Probability.rademacherMeasure) ½(δ₋₁ + δ₁) already existed elsewhere in the library and now has a formula for its mass on a set. It is the same measure as the roadmap's ρ_I, but whether it will serve as `isingMeasure` has not been settled. Neither its admissibility nor its evenness is stated yet, although bounded support gives admissibility at once.

### Roadmap coverage

Layer 0 is partial. Section 0.1 is done except for the vanishing of the odd moments of an even measure. Section 0.2 has not started: the φ⁴ measure ρ_{λ,b}, its scaling law, its moments at b = 0 and the hard limit ρ_{λ,2λ} → ρ_I are all missing. Layers 1 through 7 are untouched. The only file in the roadmap's suggested home is the admissibility file, and no other work for this roadmap has been reported.

## The frontier

- **The φ⁴ measure (0.2)** — define ρ_{λ,b} as a tilt of Lebesgue measure and prove that it is even and admissible; admissibility follows directly from the super-Gaussian density criterion. Then prove the scaling identity, the Γ-function moments at b = 0, and weak convergence of ρ_{λ,2λ} to the Ising measure with uniform quadratic exponential moments.
- **Finishing 0.1** — show that the odd moments of an even measure with a finite absolute moment vanish, and record that the Rademacher law is even and admissible.
- **The finite-volume Gibbs measure (1.1–1.2)** — define the Hamiltonian, the partition function and the Gibbs measure as a tilt of ρ^{⊗V}. The stability bound Z ≤ (∫ exp(‖J‖φ²/2) dρ)^{|V|} follows directly from the product formula. Every later layer except Layer 6 rests on this.
- **Random fields indexed by test functions (Layer 6)** — this layer is independent of Layers 0–5 and can start in parallel. It relies on the Kolmogorov extension theorem for fields indexed by test functions, which StochasticCalculus is to supply.
- **The Lee–Yang theorem (2.2)** — this is the roadmap's central named theorem and controls the tails of Ising-block approximations. It needs the Ising Gibbs measures of Layer 1 and the block-spin representation of 2.1, neither of which exists yet.
