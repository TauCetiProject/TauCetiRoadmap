<!--tauceti-status:v1 {"roadmap":"ConstructiveFieldTheoryPhi4","to_sha":"ad6103861cb942a2d428fa5809705027a3c65a73","ts":"2026-12-15T01:00:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"vanishing of the odd moments of an even measure with a finite absolute moment (0.1)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"d7ebfec6adfa1c5fec75392bd9925adc4786de887bd27294d54632b0f1417102","roadmap":"ConstructiveFieldTheoryPhi4","to_sha":"ad6103861cb942a2d428fa5809705027a3c65a73"}-->
# Status: ConstructiveFieldTheoryPhi4

This file documents the status of the ConstructiveFieldTheoryPhi4 roadmap up until `ad61038` (2026-12-15T01:00:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is complete except for one fact: the single-site measures are all in place, namely the admissibility API, the φ⁴ family, its Gaussian and quartic members, and the Ising measure as a hard limit. What is still missing is the statement that an even measure has vanishing odd moments. Layers 1–7 have not begun: there are no Gibbs measures, no Griffiths–Simon class, no correlation inequalities, no torus results and no random fields.

### Named results

- **The hard limit to Ising** — as λ → ∞, the double-well φ⁴ measures ρ_{λ,2λ} converge weakly, as probability measures, to ½(δ₋₁ + δ₁), and ∫ exp(cφ²) dρ_{λ,2λ} stays bounded for λ ≥ 1 and every real c. This exhibits the Ising spin as a degenerate φ⁴ spin ([`tendsto_phi4Measure_two_mul`](https://taucetiproject.org/docs/TauCeti/Probability/LatticeFieldTheory/SingleSite.html#TauCeti.LatticeFieldTheory.tendsto_phi4Measure_two_mul), [`bddAbove_integral_exp_mul_sq_phi4Measure_two_mul`](https://taucetiproject.org/docs/TauCeti/Probability/LatticeFieldTheory/SingleSite.html#TauCeti.LatticeFieldTheory.bddAbove_integral_exp_mul_sq_phi4Measure_two_mul)).
- **Moments of the quartic measure** — ∫ φ^{2k} dρ_{λ,0} = λ^{−k/2} Γ((2k+1)/4)/Γ(1/4) for λ > 0 ([`integral_pow_two_mul_phi4Measure_zero_right`](https://taucetiproject.org/docs/TauCeti/Probability/LatticeFieldTheory/SingleSite.html#TauCeti.LatticeFieldTheory.integral_pow_two_mul_phi4Measure_zero_right)).
- **Which φ⁴ measures are admissible** — ρ_{λ,b} is admissible unless it is one of the Gaussian members λ = 0, b < 0. Those Gaussian members are not admissible, which is consistent with the earlier result that [Gaussians are not admissible](https://taucetiproject.org/docs/TauCeti/Probability/LatticeFieldTheory/Admissible.html#TauCeti.LatticeFieldTheory.not_isAdmissible_gaussianReal) ([`isAdmissible_phi4Measure_iff`](https://taucetiproject.org/docs/TauCeti/Probability/LatticeFieldTheory/SingleSite.html#TauCeti.LatticeFieldTheory.isAdmissible_phi4Measure_iff)).
- **Exponential moments on finite products** — for admissible ρ, ∫ exp(c Σ_x φ_x²) dρ^{⊗V} = (∫ exp(cφ²) dρ)^{|V|}, and this is finite. Layer 1 will use this bound to show that every coupling is stable ([`integral_exp_mul_sum_sq`](https://taucetiproject.org/docs/TauCeti/Probability/LatticeFieldTheory/Admissible.html#TauCeti.LatticeFieldTheory.integral_exp_mul_sum_sq)).
- **The growth condition implies admissibility** — if ∫ exp(|φ|^α) dρ < ∞ for some α > 2, then ρ is admissible. This links the Griffiths–Simon growth condition to the Gibbs-measure condition ([`isAdmissible_of_integrable_exp_abs_rpow`](https://taucetiproject.org/docs/TauCeti/Probability/LatticeFieldTheory/Admissible.html#TauCeti.LatticeFieldTheory.isAdmissible_of_integrable_exp_abs_rpow)).

### Notable definitions and infrastructure

- **Admissible single-site measures** — [`IsAdmissible`](https://taucetiproject.org/docs/TauCeti/Probability/LatticeFieldTheory/Admissible.html#TauCeti.LatticeFieldTheory.IsAdmissible) asks that exp(cφ²) be integrable for every real c. It is closed under scaling, translation, finite sums and [tilting by quadratic exponents](https://taucetiproject.org/docs/TauCeti/Probability/LatticeFieldTheory/Admissible.html#TauCeti.LatticeFieldTheory.IsAdmissible.tilted_quadratic), which are the moves Layer 1 makes when it absorbs diagonal terms.
- **The φ⁴ measure** — [`phi4Measure`](https://taucetiproject.org/docs/TauCeti/Probability/LatticeFieldTheory/SingleSite.html#TauCeti.LatticeFieldTheory.phi4Measure) defines ρ_{λ,b} as Mathlib's tilt of Lebesgue measure, so it is total in (λ, b). It is a probability measure exactly when the weight is integrable and is zero otherwise, it is even in every case, and it satisfies the scaling law ρ_{λ,b} ↦ ρ_{λs⁻⁴, bs⁻²} for every s ≠ 0. Its λ = 0 members are the centred Gaussians of variance 1/(2|b|), as the roadmap prescribes.
- **The Ising single-site measure** — the library's [Rademacher law](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Rademacher/Basic.html#TauCeti.Probability.rademacherMeasure) serves as ρ_I. It is [even](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Rademacher/Basic.html#TauCeti.Probability.instIsNegInvariantRealRademacherMeasure), [admissible](https://taucetiproject.org/docs/TauCeti/Probability/LatticeFieldTheory/SingleSite.html#TauCeti.LatticeFieldTheory.isAdmissible_rademacherMeasure), and is the target of the hard limit. No separate `isingMeasure` has been defined.

### Roadmap coverage

Layer 0 is partial, but only barely. Section 0.2 is done. Section 0.1 is done except for the vanishing of the n-th moment of an even measure for odd n: the tree has evenness through the characteristic function, but no odd-moment statement. Layers 1 through 7 are untouched. A search of the tree finds no lattice Gibbs measure, partition function, Lee–Yang theorem, infrared bound, Schwinger functions or Gaussian free field covariance in this roadmap's sense.

## The frontier

- **Odd moments of even measures (0.1)** — prove that an even measure with a finite n-th absolute moment has vanishing n-th moment for odd n. This closes Layer 0.
- **The finite-volume Gibbs measure (1.1–1.2)** — define the Hamiltonian, the partition function and the Gibbs measure as a tilt of ρ^{⊗V}. The stability bound Z ≤ (∫ exp(‖J‖φ²/2) dρ)^{|V|} follows directly from the product formula. Every later layer except Layer 6 rests on this.
- **Random fields indexed by test functions (Layer 6)** — this layer is independent of Layers 0–5 and could start in parallel. The README expects the Kolmogorov extension for fields indexed by test functions to come from StochasticCalculus.
- **The Lee–Yang theorem (2.2)** — this is the roadmap's central named theorem. It needs the Ising Gibbs measures of Layer 1 and the block-spin representation of 2.1, and neither exists yet.
