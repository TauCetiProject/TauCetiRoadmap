<!--tauceti-status:v1 {"roadmap":"ConstructiveFieldTheoryPhi4","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2","ts":"2026-12-23T00:09:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"vanishing of the odd moments of an even measure with a finite absolute moment (0.1)","state":"partial"},{"id":"Layer 1","remaining":"1.2 integrability and odd correlations, 1.3 derivative in J, 1.4 continuity in ρ, nearest-neighbour Laplacian case of 1.5","state":"partial"},{"id":"Layer 2","remaining":"Lee–Yang theorem and Lee–Yang property (2.1), the Griffiths–Simon class and tail control (2.2), φ⁴ in the class (2.3)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"random fields and realisation (6.1), Gaussian random fields (6.3), Wick's law (6.4)","state":"partial"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"d7ebfec6adfa1c5fec75392bd9925adc4786de887bd27294d54632b0f1417102","roadmap":"ConstructiveFieldTheoryPhi4","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2"}-->
# Status: ConstructiveFieldTheoryPhi4

This file documents the status of the ConstructiveFieldTheoryPhi4 roadmap up until `5bfb6b7` (2026-12-23T00:09:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is complete except for one evenness fact. Layer 1 has its foundation: the finite-volume Gibbs measure, its stability for admissible single-site measures, and Gaussian lattice fields. Layer 2 has Ising-block measures and the block-spin representation, but not the Lee–Yang theorem. Layer 6 has Schwinger functions, but no random fields yet. Layers 3, 4, 5 and 7 have not begun.

### Named results

- **Stability of admissible Gibbs measures** — if every row sum Σ_{y≠x} |J_{xy}| is at most K, then Z_{V,J}(ρ) ≤ (∫ exp(Kφ²/2) dρ)^{|V|}. So every coupling gives a finite partition function and a Gibbs probability measure once ρ is admissible ([`partitionFunction_le_ofReal`](https://taucetiproject.org/docs/TauCeti/Probability/LatticeFieldTheory/GibbsMeasure.html#TauCeti.LatticeFieldTheory.partitionFunction_le_ofReal), [`IsAdmissible.partitionFunction_ne_top`](https://taucetiproject.org/docs/TauCeti/Probability/LatticeFieldTheory/GibbsMeasure.html#TauCeti.LatticeFieldTheory.IsAdmissible.partitionFunction_ne_top)).
- **The block-spin representation** — a Gibbs measure whose single-site measure is an Ising-block measure is the image of an Ising Gibbs measure on V × ι with a ferromagnetic block coupling. This is the reduction to Ising spins that the Griffiths–Simon method runs on ([`gibbsMeasure_isingBlockMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/LatticeFieldTheory/Ising/Block.html#TauCeti.LatticeFieldTheory.gibbsMeasure_isingBlockMeasure)).
- **Gaussian lattice fields** — for b < 0 the field with single-site measure γ_b is stable exactly when 2|b|I − J⁰ is positive definite. It is then the centred Gaussian law with covariance (2|b|I − J⁰)⁻¹ ([`gibbsMeasure_phi4Measure_zero_left`](https://taucetiproject.org/docs/TauCeti/Probability/LatticeFieldTheory/Gaussian.html#TauCeti.LatticeFieldTheory.gibbsMeasure_phi4Measure_zero_left), [`partitionFunction_phi4Measure_zero_left_ne_top_iff`](https://taucetiproject.org/docs/TauCeti/Probability/LatticeFieldTheory/Gaussian.html#TauCeti.LatticeFieldTheory.partitionFunction_phi4Measure_zero_left_ne_top_iff)).
- **The hard limit to Ising** — as λ → ∞ the double-well φ⁴ measures ρ_{λ,2λ} converge weakly to ½(δ₋₁ + δ₁), with ∫ exp(cφ²) bounded uniformly for λ ≥ 1 ([`tendsto_phi4Measure_two_mul`](https://taucetiproject.org/docs/TauCeti/Probability/LatticeFieldTheory/SingleSite.html#TauCeti.LatticeFieldTheory.tendsto_phi4Measure_two_mul)).
- **Uniqueness of Schwinger functions** — two n-point Schwinger functions of the same family agree almost everywhere. The proof uses the fact that integrals against products of one-variable test functions determine a locally integrable function ([`IsSchwingerFunction.ae_eq`](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/Schwinger.html#TauCeti.IsSchwingerFunction.ae_eq)).

### Notable definitions and infrastructure

- **The finite-volume Gibbs measure** — [`gibbsMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/LatticeFieldTheory/GibbsMeasure.html#TauCeti.LatticeFieldTheory.gibbsMeasure) is Mathlib's tilt of ρ^{⊗V} by minus the Hamiltonian over unordered pairs, with the [partition function](https://taucetiproject.org/docs/TauCeti/Probability/LatticeFieldTheory/GibbsMeasure.html#TauCeti.LatticeFieldTheory.partitionFunction) valued in [0, ∞]. Decoupling, relabelling and [spin-flip invariance](https://taucetiproject.org/docs/TauCeti/Probability/LatticeFieldTheory/GibbsMeasure.html#TauCeti.LatticeFieldTheory.isNegInvariant_gibbsMeasure) for even ρ are already proved.
- **Ising-block measures** — [`isingBlockMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/LatticeFieldTheory/Ising/Block.html#TauCeti.LatticeFieldTheory.isingBlockMeasure) is the law of Σ q_n σ_n under an Ising Gibbs measure, and [`IsIsingBlock`](https://taucetiproject.org/docs/TauCeti/Probability/LatticeFieldTheory/Ising/Block.html#TauCeti.LatticeFieldTheory.IsIsingBlock) is the class with K ≥ 0 and q ≥ 0. The class is closed under scaling and independent sums, and its members are even, admissible and bounded. They are the approximants of the Griffiths–Simon class.
- **Schwinger functions and off-diagonal decay** — [`IsSchwingerFunction`](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/Schwinger.html#TauCeti.IsSchwingerFunction) and [`HasOffDiagonalDecay`](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/Schwinger.html#TauCeti.HasOffDiagonalDecay) give the roadmap's condition (1.10), including its reformulation through a uniformly decaying representative.

### Roadmap coverage

- **Layer 0** is done except for one item of 0.1: the vanishing of the odd moments of an even measure.
- **Layer 1** is partial.
  - 1.1 is done.
  - 1.5 is done for general couplings, but the identification of the nearest-neighbour covariance with (μ² − Δ_R)⁻¹ was not found.
  - 1.2 has spin-flip invariance and relabelling. It lacks integrability of polynomials and exponentials under μ, and the vanishing of odd correlations.
  - 1.3 (differentiability in J) and 1.4 (continuity in ρ) have not begun.
- **Layer 2** is partial. 2.1 is done except for the Lee–Yang theorem and the Lee–Yang property of block measures. 2.2 and 2.3 are untouched.
- **Layer 6** is partial.
  - 6.2 is in place, but for arbitrary families of random variables rather than random fields.
  - 6.1 is untouched.
  - The tree has Gaussian processes with any positive semidefinite kernel ([`exists_isGaussianProcess_coord`](https://taucetiproject.org/docs/TauCeti/Probability/RandomField/GaussianField/Basic.html#TauCeti.exists_isGaussianProcess_coord)), but not 6.3's random-field version.
  - Wick's law (6.4) is not there.
- **Layers 3, 4, 5 and 7** are untouched.

## The frontier

- **The Lee–Yang theorem (2.1)** — its prerequisites, the Ising Gibbs measure and the block-spin representation, are now in place. What remains is the theorem itself, and then the Laplace-transform factorisation of block measures, which also needs ZerosOfLFunctions §5.5.
- **Integrability and odd correlations (1.2)** — what remains is to prove that polynomials and exp(Σ h_xφ_x + cΣ φ_x²) are μ-integrable for admissible ρ, and that ⟨φ_A⟩ = 0 for odd |A|. Griffiths' inequalities (3.1) and the derivative formula (1.3) both need this.
- **Continuity in the single-site measure (1.4)** — this is the convergence of Z and ⟨F⟩ under weak convergence with uniform quadratic exponential moments. With the tail control of 2.2, it gives the Griffiths–Simon finite-volume transfer.
- **Random fields (6.1, 6.3, 6.4)** — the next step is to define `IsRandomField` and restate the Schwinger API for it. Since Gaussian processes with prescribed covariance already exist in the tree, 6.3 reduces to linearity and the specialisation to test functions. The realisation theorem waits on StochasticCalculus §1.1.
- **Odd moments of even measures (0.1)** — this is the last item in Layer 0.
