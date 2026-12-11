<!--tauceti-status:v1 {"roadmap":"KestenAmenabilityAndSpectralRadius","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the l2 norm and convolution bound of 1.1; convergence of even return probabilities (1.2); rho as an l2 operator norm (1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"b05bbcd66a33457f3967f077e9f36e9eeefe25415a89acc2a459244de1e3e51c","roadmap":"KestenAmenabilityAndSpectralRadius","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: KestenAmenabilityAndSpectralRadius

This file documents the status of the KestenAmenabilityAndSpectralRadius roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the foundations of Layer 1 are in place: the walk, its return probabilities and its spectral radius are defined, with most of the elementary estimates of item 1.1. None of the four headline theorems has started. There is no operator-norm identification, no expansion inequality, no Kesten criterion and no free-group value.

### Notable definitions and infrastructure

- **The spectral radius of a walk** ([`walkSpectralRadius`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Group/Basic.html#TauCeti.walkSpectralRadius)) — ρ(μ) = limsup p_n^(1/n), built on the return probabilities p_n = μ^{*n}(1) ([`returnProb`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Group/Basic.html#TauCeti.returnProb)). It works for any nonnegative summable μ, which is the generality that items 1.2 and 1.3 ask for. Supermultiplicativity p_j p_n ≤ p_(j+n), the bound p_n^(1/n) ≤ total mass, and 0 ≤ ρ ≤ 1 for symmetric step measures are already proved.
- **Symmetric step measures and convolution powers** ([`IsSymmetricStep`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Group/Basic.html#TauCeti.IsSymmetricStep), [`convPow`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Group/Basic.html#TauCeti.convPow)) — the powers are taken with the library's discrete ring convolution, not with a new `conv`. That convolution now has associativity and the Cauchy-product sum formula for absolutely summable families. The even-time identity p_(2n) = Σ_g μ^{*n}(g)² ([`returnProb_two_mul`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Group/Basic.html#TauCeti.returnProb_two_mul)) is the input that the log-convexity argument of 1.2 starts from.
- **The monoid-algebra bridge** ([`MonoidAlgebra.convPow_coeff`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Group/Basic.html#MonoidAlgebra.convPow_coeff)) — for a finitely supported μ, convolution powers are the coefficient functions of ring powers. Return probabilities then become coefficients at 1 ([`MonoidAlgebra.returnProb_coeff`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Group/Basic.html#MonoidAlgebra.returnProb_coeff)), which is what Layer 3's word counting and pushforwards along homomorphisms need.

### Roadmap coverage

Layer 1 is partial. Item 1.1 is done except for the ℓ² part: no `l2Norm`, no bound ‖μ * f‖₂ ≤ m‖f‖₂ and no self-adjointness of convolution by a symmetric μ. Items 1.2 (convergence of the even return probabilities) and 1.3 (ρ as an operator norm on ℓ²) are untouched. Layers 2 (expansion constant, the two Cheeger-type inequalities, Følner sets, Kesten's criterion) and 3 (free-group value, images, the cogrowth formula, Grigorchuk's criterion) are untouched.

## The frontier

- **The ℓ² estimates closing 1.1** — define the ℓ² norm of a real function and prove ‖μ * f‖₂ ≤ m‖f‖₂ and ⟨μ * f, h⟩ = ⟨f, μ * h⟩ for symmetric μ. Both 1.2 and 1.3 rest on these.
- **Even return probabilities (1.2)** — prove that p_(2n)^(1/(2n)) converges to ρ(μ) for nonnegative, summable, symmetric μ. The sum-of-squares identity and p_n² ≤ p_(2n) are already proved. What remains is the monotone-ratio argument for a_n = √p_(2n), which needs the ℓ² estimates above.
- **Expansion constant and Følner sets (2.1, 2.3)** — define `edgeBoundary` and `expansionConst`, and prove that Φ(μ) = 0 exactly when G has Følner sets. By the README these need only 2.1 and Tau Ceti's Følner-set library, not 1.3, so they can proceed in parallel with Layer 1.
- **The operator norm (1.3)** — show ρ is the least upper bound of ‖μ * f‖₂/‖f‖₂ over nonzero finitely supported f. It needs 1.2, and it gates the expansion inequalities of 2.2 and therefore Kesten's criterion (2.4).
- **The free-group spectral radius (3.1)** — prove ρ = √(2k − 1)/k for the simple walk on F_k. The README makes this depend only on 1.1, and the monoid-algebra bridge it relies on is in place. Still needed: the walk `freeGroupStep`, the sphere recursion, the power-series computation and the Cauchy–Hadamard step.
