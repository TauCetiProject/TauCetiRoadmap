<!--tauceti-status:v1 {"roadmap":"ArithmeticStatisticsPartVII","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e","ts":"2026-12-22T14:26:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 5","remaining":"convergence of finite laws to Poonen–Rains, finite and parity-conditioned moments, Delaunay law, alternating and p-adic models, all conjectures and twist theorems","state":"partial"}],"readme_sha":"af782c3cb441ceea2f227235e6bfc3d3b44c61a604926bf918c96a8bd935463a","roadmap":"ArithmeticStatisticsPartVII","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e"}-->
# Status: ArithmeticStatisticsPartVII

This file documents the status of the ArithmeticStatisticsPartVII roadmap up until `205ff03` (2026-12-22T14:26:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has a single layer, Layer 5, and it is partial. The finite quadratic intersection laws of §5.4 are done in full, up to the closed form of the intersection-dimension law. The Poonen–Rains distribution of §5.5 exists, with its limiting moments and parity. The bridge between the two is missing: the finite laws are not yet shown to converge to the limiting one. Nothing has begun in the alternating-matrix and p-adic models, the Cohen–Lenstra and Cohen–Martinet statements, the Selmer conjectures or the twist applications.

### Named results

- **The intersection-dimension generating function**: for a fixed maximal isotropic W in a weakly metabolic space of dimension 2n over a field with q elements, the sum of z^dim(Z∩W) over all maximal isotropics Z is ∏_{i<n}(z + q^i) ([`QuadraticMap.IsWeaklyMetabolic.finsum_pow_finrank_inf_eq_prod`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/MaxIsotropic/Card.html#QuadraticMap.IsWeaklyMetabolic.finsum_pow_finrank_inf_eq_prod)).
- **The closed form of the finite intersection law**: the probability that dim(Z∩W) = d is the mass at zero, times the first d Poonen–Rains ratios p/(p^j − 1), times a correction that vanishes when d > n ([`QuadraticMap.IsWeaklyMetabolic.intersectionWeight_eq_prod`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/MaxIsotropic/IntersectionLaw.html#QuadraticMap.IsWeaklyMetabolic.intersectionWeight_eq_prod)). As a count, it is a power of q times the Gaussian binomial [n d]_q, obtained from a reversed Cauchy q-binomial theorem.
- **The number of maximal isotropic subspaces**: there are exactly ∏_{j<n}(q^j + 1) of them, in every characteristic ([`QuadraticMap.IsWeaklyMetabolic.ncard_maxIsotropicSubspaces`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/MaxIsotropic/Card.html#QuadraticMap.IsWeaklyMetabolic.ncard_maxIsotropicSubspaces)).
- **Fibres of isotropic reduction**: reduction by a k-dimensional totally isotropic subspace has every fibre of size ∏_{i=1}^{k}(q^{n−i} + 1) ([`QuadraticMap.IsWeaklyMetabolic.natCard_isotropicReduction_fiber`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/MaxIsotropic/ReductionTower.html#QuadraticMap.IsWeaklyMetabolic.natCard_isotropicReduction_fiber)).
- **The Poonen–Rains generating function**: for p > 1 and every real or complex z, Σ a_d z^d = ∏_{i≥0}(1 + z p^{−i})/(1 + p^{−i}) ([`TauCeti.Probability.hasSum_poonenRainsWeight_mul_pow`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/PoonenRains.html#TauCeti.Probability.hasSum_poonenRainsWeight_mul_pow)). Its specialisations give the moments E[p^{mX}] = ∏_{i=1}^{m}(p^i + 1) and parity one half.

### Notable definitions and infrastructure

- **Maximal isotropic and weakly metabolic** ([`QuadraticMap.IsMaxIsotropic`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/MaxIsotropic/Basic.html#QuadraticMap.IsMaxIsotropic), [`QuadraticMap.IsWeaklyMetabolic`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/MaxIsotropic/Basic.html#QuadraticMap.IsWeaklyMetabolic)). These give the parameter space of the finite model. The form itself must vanish, so the characteristic-two counterexamples behave as the README requires.
- **Isotropic reduction** ([`QuadraticMap.isotropicReduction`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/IsotropicReduction.html#QuadraticMap.isotropicReduction)). It maps the maximal isotropics of V onto those of X^⊥/X, and reductions by nested subspaces now compose. That composition is what lets induction on dimension run along a flag.
- **The two laws to be compared**: the finite [intersection weights](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/MaxIsotropic/IntersectionLaw.html#QuadraticMap.intersectionWeight) a_{d,n} and the [Poonen–Rains distribution](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/PoonenRains.html#TauCeti.Probability.poonenRainsPMF) on ℕ. The limiting law is normalised directly, not as a limit of finite laws.

### Roadmap coverage

Layer 5 is partial. §5.4 is done: maximal isotropics, isotropic reduction with compatibility of successive reductions, fibres over subspaces of every dimension, the total count, the generating function and the closed form. In §5.5 the Poonen–Rains distribution is done, with the alternate product for c_p, the recurrence, positivity, the limiting moments and limiting parity. The rest of §5.5 is missing: convergence of the finite laws, finite moments, finite parity, parity-conditioned moments, and Delaunay's law and its compatibility. Searches of the tree find nothing for §§5.1–5.3, §§5.6–5.11 or §§5.23–5.25. That includes alternating matrices, the BKLPR model, every Selmer conjecture and Kane's theorem.

## The frontier

- **Convergence to Poonen–Rains.** Prove a_{d,n} → a_d termwise, then convergence in total variation. Both laws exist, and the closed form already has the shape (mass at zero)·(Poonen–Rains ratios)·(correction). What remains is the limit of the mass at zero to c_p, the correction tending to one, and a dominated-convergence step.
- **Finite moments.** Show E[p^{mX_n}] = ∏_{i=1}^{m}(p^i + 1)/(1 + p^{i−n}) by setting z = p^m in the finite generating function, which is in place.
- **Finite parity and parity-conditioned moments.** Setting z = −1 and z = −p^m in the finite generating function gives Prob(X_n even) = ½ for n > 0, and equal conditioned moments for m < n. In the limit, the conditioned moments come from the existing Poonen–Rains generating function at z = −p^m. Only the z = −1 case is stated there now.
- **Delaunay's Sha p-rank law and its compatibility.** Mixing Delaunay's laws over the half-rank prior gives the Poonen–Rains distribution. The README derives the normalisation of Delaunay's law from the BKLPR alternating cokernel limit of §5.6, which has not begun.
- **Alternating matrices (§5.6).** Count the nondegenerate alternating matrices and find the kernel law and its Poonen–Rains limit. This is the next independent lane: the BKLPR model, and the conjectures stated through it, depend on its cokernel limit.
