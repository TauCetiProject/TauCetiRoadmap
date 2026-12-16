<!--tauceti-status:v1 {"roadmap":"AutomorphicSpectralTheoryPartII","to_sha":"51781f97055ac92adb859626970950eefba37125","ts":"2026-12-13T05:56:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"real-form involutions and shifted lattices, symbol algebras M and N, sharp symbols, localization S and holomorphic extension of difference operators","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"d627d7b5272fbbc993198e38043d5220c5210fd73c460bc687448a3f7ab35488","roadmap":"AutomorphicSpectralTheoryPartII","to_sha":"51781f97055ac92adb859626970950eefba37125"}-->
# Status: AutomorphicSpectralTheoryPartII

This file documents the status of the AutomorphicSpectralTheoryPartII roadmap up until `51781f9` (2026-12-13T05:56:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 0 has begun. Its analytic half is essentially complete: finite-rank sets, canonical products and both strip-decaying interpolation theorems are proved. Its real-form half is not: the involution sets and shifted lattices, the moderate, rapid and sharp symbol algebras, and most of the difference-operator calculus have not started. Layers 1–5 are untouched.

### Named results

- **The finite-rank Weierstrass product bound**: if a set has rank bound p, its genus-p canonical product has exactly the points of the set as simple zeros and satisfies ‖Ψ(z)‖ ≤ exp(C(1+‖z‖)^(p+1)) ([`Set.HasRankBound.norm_canonicalProduct_le_exp`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/CanonicalProduct/FiniteRank.html#Set.HasRankBound.norm_canonicalProduct_le_exp)).
- **Polynomial zero-fibre interpolation**: for an entire Ψ of finite order and a polynomial q on ℂⁿ, some entire function decaying rapidly on vertical strips vanishes exactly where Ψ(q(z)) = 0 ([`TauCeti.exists_differentiable_hasRapidVerticalDecay_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/VerticalStrip/RapidDecay/Interpolation.html#TauCeti.exists_differentiable_hasRapidVerticalDecay_eq_zero_iff)). The pullback of a finite-rank set is also covered ([`Set.HasRankBound.exists_differentiable_hasRapidVerticalDecay_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/VerticalStrip/RapidDecay/Interpolation.html#Set.HasRankBound.exists_differentiable_hasRapidVerticalDecay_eq_zero_iff)).
- **Affine lattice interpolation with strip decay**: for complex-linearly independent generators and a finite set A, a rapidly vertically decaying entire function vanishes at every lattice point outside A and nowhere on A ([`LinearIndependent.exists_hasRapidVerticalDecay_affine_lattice_interpolation`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/VerticalStrip/RapidDecay/Interpolation.html#LinearIndependent.exists_hasRapidVerticalDecay_affine_lattice_interpolation)). This is the roadmap's `affine_lattice_interpolation`, the input that sharp symbols need.
- **Division by a real affine form with strip estimates**: an entire function vanishing on a real affine hyperplane is the defining form times an entire quotient whose strip seminorms are bounded on a wider strip with no loss in the exponent ([`Differentiable.exists_eq_sum_mul_sub_mul_eVerticalStripSeminorm_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/VerticalStrip/Division.html#Differentiable.exists_eq_sum_mul_sub_mul_eVerticalStripSeminorm_le)).
- **Divided differences preserve polynomials**: for an affine reflection s with equation ℓ, the operator (1−s)/ℓ maps polynomials to polynomials ([`MvPolynomial.dividedDifference_mem_polynomialPreservingOperators`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/DifferenceOperator.html#MvPolynomial.dividedDifference_mem_polynomialPreservingOperators)).

### Notable definitions and infrastructure

- **Rapid vertical decay.** [`TauCeti.HasRapidVerticalDecay`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/VerticalStrip/RapidDecay/Basic.html#TauCeti.HasRapidVerticalDecay) asks that (1+‖z‖)^r|ν(z)| be bounded on every vertical strip, for every r. It is stable under sums, polynomial factors and real changes of coordinates. Multiplying a function of finite order by a suitable exponential damping factor gives it this decay, which is how both interpolation theorems are proved.
- **Rank bounds and canonical products.** [`Set.HasRankBound`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/CanonicalProduct/RankBound.html#Set.HasRankBound) and [`Set.canonicalProduct`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/CanonicalProduct/FiniteRank.html#Set.canonicalProduct) handle the origin separately, so enumerations never introduce multiplicities. Every interpolant is built from them.
- **The vertical strip seminorm.** [`TauCeti.eVerticalStripSeminorm`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/VerticalStrip/Seminorm.html#TauCeti.eVerticalStripSeminorm) is submultiplicative and controlled under translation. The moderate and rapid symbol algebras will be defined by this estimate.

### Roadmap coverage

In Layer 0, §§0.1 and 0.3 are done. §0.2 is done except for one item: the finite-order predicate [`TauCeti.IsFiniteOrder`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/FiniteOrder.html#TauCeti.IsFiniteOrder) is closed under sums, products and affine substitution, and is equivalent to a global exp(C(1+‖z‖)^d) bound, but closure under composition with a general polynomial is not stated. §0.5 has only the untranslated strip seminorm. §0.9 has the affine action and reflection divided differences, but not the localization S. §0.10 has only the division step. §§0.4 and 0.6–0.8 are untouched. Layer 0 is therefore partial, and Layers 1–5 are untouched.

## The frontier

- **Moderate and rapid symbols for Θ = {1}**: the shifted lattice for the trivial involution is a single point, so M and N are polynomial-growth and rapid-decay classes on plain vertical strips. They can be built from the existing strip seminorm and `HasRapidVerticalDecay` before any real-form input is available.
- **Real-form involutions and shifted lattices (§0.4)**: the finite set θ and the lattices Yϑ are still to be defined. They depend on real-point root data from ReductiveGroups Layer 7, and the general symbol algebras MΘ and NΘ come only after them.
- **Holomorphic extension of difference operators (§0.10)**: polynomial-preserving operators still need to be extended continuously to entire functions with widened-strip estimates, and their poles shown to lie on reflection hyperplanes. The division step is already in place.
- **Sharp symbols (§§0.7–0.8)**: the lattice interpolation they need is now proved. They wait on §0.4 and the moderate algebra.
- **Polynomial composition of finite-order bounds (§0.2)**: a small remaining API item. The interpolation theorems were proved without it.
