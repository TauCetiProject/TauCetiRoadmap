<!--tauceti-status:v1 {"roadmap":"AutomorphicSpectralTheoryPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"strip decay for interpolation, polynomial zero-fibre interpolation, real-form lattices, symbol algebras M and N, sharp symbols, full S_pol extension","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"c1c6bfcef72c9c60da45033df91410aa45527297798dafab01b700f43f912a91","roadmap":"AutomorphicSpectralTheoryPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: AutomorphicSpectralTheoryPartII

This file documents the status of the AutomorphicSpectralTheoryPartII roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 0 has begun. Its one-variable part, finite-rank sets and their canonical products, is essentially complete. Lattice interpolation exists without the required strip decay, and strip seminorms and difference operators have their first pieces. The real-form lattices, the symbol algebras, sharp symbols and all of Layers 1–5 have not started.

### Named results

- **The finite-rank Weierstrass product bound** — if a set has rank bound p, its genus-p canonical product satisfies ‖Ψ(z)‖ ≤ exp(C(1+‖z‖)^(p+1)) ([`Set.HasRankBound.norm_canonicalProduct_le_exp`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/CanonicalProduct/FiniteRank.html#Set.HasRankBound.norm_canonicalProduct_le_exp)). It has exactly the points of the set as zeros, all simple ([`Set.HasRankBound.analyticOrderAt_canonicalProduct`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/CanonicalProduct/FiniteRank.html#Set.HasRankBound.analyticOrderAt_canonicalProduct)).
- **Rank by counting points** — a locally finite set has finite rank exactly when the number of its points in the disk of radius R grows at most polynomially in R ([`Set.exists_hasRankBound_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/CanonicalProduct/RankBound.html#Set.exists_hasRankBound_iff)).
- **Entire interpolation on an affine lattice** — for complex-linearly independent generators and a finite set A, some entire function of order at most 2 vanishes at every lattice point outside A and nowhere on A ([`LinearIndependent.exists_affine_lattice_interpolation`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/CanonicalProduct/AffineLattice.html#LinearIndependent.exists_affine_lattice_interpolation)). The roadmap's version also asks for rapid decay on vertical strips, which this does not give.
- **Division by a real affine form with strip estimates** — an entire function vanishing on a real affine hyperplane is the defining form times an entire quotient whose strip seminorms are bounded by those of the numerator on a wider strip, with no loss in the exponent ([`Differentiable.exists_eq_sum_mul_sub_mul_eVerticalStripSeminorm_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/VerticalStrip/Division.html#Differentiable.exists_eq_sum_mul_sub_mul_eVerticalStripSeminorm_le)).
- **Divided differences preserve polynomials** — for an affine reflection s with equation ℓ, the operator (1−s)/ℓ maps polynomials to polynomials ([`MvPolynomial.dividedDifference_mem_polynomialPreservingOperators`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/DifferenceOperator.html#MvPolynomial.dividedDifference_mem_polynomialPreservingOperators)).

### Notable definitions and infrastructure

- **Rank bounds and canonical products.** [`Set.HasRankBound`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/CanonicalProduct/RankBound.html#Set.HasRankBound) and [`Set.canonicalProduct`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/CanonicalProduct/FiniteRank.html#Set.canonicalProduct) treat the origin separately, as the roadmap asks, so enumerations never introduce multiplicities. They are what every later interpolant is built from.
- **The vertical strip seminorm.** [`TauCeti.eVerticalStripSeminorm`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/VerticalStrip/Seminorm.html#TauCeti.eVerticalStripSeminorm) is the extended seminorm sup over ‖Re z‖ ≤ M of ‖μ(z)‖(1+‖z‖)^r on coordinate space. It is submultiplicative and controlled under translation, which is the estimate the moderate and rapid symbol algebras will be defined by.
- **Polynomial-preserving difference operators.** [`MvPolynomial.polynomialPreservingOperators`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/DifferenceOperator.html#MvPolynomial.polynomialPreservingOperators) consists of the elements of the skew group algebra of the affine group over rational functions that send polynomials to polynomials. It is a first model of the roadmap's S_pol, built over the whole affine group rather than X*⋊W.

### Roadmap coverage

In Layer 0, §0.1 (finite-rank sets, with its checks) is done. §0.2 is done for canonical products, but the finite-order predicate `HasFiniteEntireOrder` and its closure rules under sums, products and polynomial composition have not appeared. §0.3 is partial: lattice interpolation holds only up to finite order, and polynomial zero-fibre interpolation, `HasRapidVerticalDecay` and `affineSpectralLattice` are absent. §0.5 has only the untranslated strip seminorm and no symbol algebra MΘ. §0.9 has the affine action, translations and reflection divided differences, but not the localization S. §0.10 has only the division-by-a-linear-form step. §§0.4, 0.6, 0.7 and 0.8 are untouched. Layers 1–5 are untouched.

## The frontier

- **Strip decay for lattice interpolation** — multiply the order-2 lattice interpolant by a damping exponential, following the roadmap's proof route, to reach `affine_lattice_interpolation` with rapid vertical decay. This needs the `HasRapidVerticalDecay` predicate first.
- **Polynomial zero-fibre interpolation** — `polynomial_zero_fiber_interpolation` still needs `HasFiniteEntireOrder`, its stability under polynomial composition, and the same damping argument. The canonical-product bound supplies the finite-rank case.
- **Holomorphic extension of difference operators (§0.10)** — extend polynomial-preserving operators continuously to entire functions with widened-strip estimates, and show that their poles lie on reflection hyperplanes. The division step is already in place.
- **Real-form lattices and symbol algebras (§§0.4–0.6)** — the involution set θ and shifted lattices Yϑ come first, and they depend on real-point root data from ReductiveGroups Layer 7. Only after that can the strip seminorm be extended over lattice translates to define MΘ and NΘ.
- **Sharp symbols (§§0.7–0.8)** — Weyl-invariant sharp symbols nonzero at prescribed points need both decaying lattice interpolation and the moderate symbol algebra.
