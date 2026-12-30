<!--tauceti-status:v1 {"roadmap":"ArithmeticStatisticsPartVII","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8","ts":"2026-12-29T08:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 5","remaining":"finite moments and parity, Delaunay law, l-adic finite-level law, global Sha^1 vanishing, alternating and p-adic models, all conjectures and twist theorems","state":"partial"}],"readme_sha":"af782c3cb441ceea2f227235e6bfc3d3b44c61a604926bf918c96a8bd935463a","roadmap":"ArithmeticStatisticsPartVII","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8"}-->
# Status: ArithmeticStatisticsPartVII

This file documents the status of the ArithmeticStatisticsPartVII roadmap up until `6eb5ff9` (2026-12-29T08:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has one layer, Layer 5, and it is partial. The finite quadratic intersection laws of §5.4 are done. The Poonen–Rains distribution of §5.5 is done, and the finite laws are now proved to converge to it. Finite moments, finite parity and Delaunay's law are missing. §5.3 has its mod-ℓ matrix counts but not its ℓ-adic law. §5.27 has group-theoretic inputs but no global statement. The alternating and p-adic models, the conjectures and the twist applications have not begun.

### Named results

- **Convergence of the intersection laws to Poonen–Rains**: over the prime field, the law of dim(Z∩W) for a random maximal isotropic Z converges in total variation to the Poonen–Rains distribution, whose weights sum to one ([`TauCeti.Probability.intersectionLaw_tendsto_poonenRains`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/MaxIsotropic/Limit.html#TauCeti.Probability.intersectionLaw_tendsto_poonenRains)).
- **The closed form of the finite intersection law**: the probability that dim(Z∩W) = d is the mass at zero, times the first d Poonen–Rains ratios p/(p^j − 1), times a correction that vanishes when d > n ([`QuadraticMap.IsWeaklyMetabolic.intersectionWeight_eq_prod`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/MaxIsotropic/IntersectionLaw.html#QuadraticMap.IsWeaklyMetabolic.intersectionWeight_eq_prod)).
- **The Poonen–Rains generating function**: for p > 1 and every real or complex z, Σ a_d z^d = ∏_{i≥0}(1 + z p^{−i})/(1 + p^{−i}) ([`TauCeti.Probability.hasSum_poonenRainsWeight_mul_pow`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/PoonenRains.html#TauCeti.Probability.hasSum_poonenRainsWeight_mul_pow)). It yields the limiting moments ∏_{i=1}^{m}(p^i + 1) and parity one half.
- **The number of maximal isotropic subspaces**: a weakly metabolic space of dimension 2n over a field with q elements has exactly ∏_{j<n}(q^j + 1) of them, in every characteristic ([`QuadraticMap.IsWeaklyMetabolic.ncard_maxIsotropicSubspaces`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/MaxIsotropic/Card.html#QuadraticMap.IsWeaklyMetabolic.ncard_maxIsotropicSubspaces)).
- **The zero-cokernel lower bound**: over every finite field and in every dimension, 1 − F² is invertible for a uniform matrix F with probability at least 2∏_{j≥1}(1 − 3^{−j}) − 1 > 0 ([`TauCeti.two_mul_eulerFunction_three_inv_sub_one_le_oneSubSquareMass`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/OneSubSquare.html#TauCeti.two_mul_eulerFunction_three_inv_sub_one_le_oneSubSquareMass)). In characteristic two it is exactly ∏_{j≤g}(1 − 2^{−j}).

### Notable definitions and infrastructure

- **Maximal isotropic and weakly metabolic** ([`QuadraticMap.IsMaxIsotropic`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/MaxIsotropic/Basic.html#QuadraticMap.IsMaxIsotropic), [`QuadraticMap.IsWeaklyMetabolic`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/MaxIsotropic/Basic.html#QuadraticMap.IsWeaklyMetabolic)). They are the parameter space of the finite model. The form itself must vanish, not just its polar form, as the characteristic-two examples require.
- **Isotropic reduction** ([`QuadraticMap.isotropicReduction`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/IsotropicReduction.html#QuadraticMap.isotropicReduction)). It maps the maximal isotropics of V onto those of X^⊥/X and composes along flags, which drives every count in §5.4.
- **Cyclically trivial first cohomology** ([`TauCeti.ContCohomology.H1Cyc`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/H1/CyclicallyTrivial.html#TauCeti.ContCohomology.H1Cyc)): the classes that restrict to zero on every cyclic subgroup. Over number fields, locally trivial classes lie in it. It now vanishes for permutation modules and their direct summands, and for p-primary modules whose automorphism group has cyclic Sylow p-subgroups. This is the group-theoretic half of Sha¹ vanishing.

### Roadmap coverage

Layer 5 is partial. §5.4 is done. In §5.5 the Poonen–Rains distribution and its limiting moments and parity are done, and so is the convergence of the finite laws to it, termwise and in total variation. Still missing from §5.5: the finite moments, finite parity, the parity-conditioned moments, and Delaunay's law with its compatibility. In §5.3 the finite-field counts behind the two zero-cokernel examples are done. The Haar-measure finite-level law on M_g(ℤ_ℓ), which would identify those counts with the cokernel masses, has not been found, and neither has the enhanced Cohen–Lenstra conjecture. In §5.27, Sha¹ vanishing has its cohomological criteria but no global statement. Searches find nothing for §§5.1–5.2, §§5.6–5.11, §§5.23–5.26 or §5.29, including alternating matrices, the BKLPR model, the Selmer conjectures and Kane's theorem.

## The frontier

- **Finite moments and parity.** Set z = p^m, z = −1 and z = −p^m in the finite generating function, which is in place, to get E[p^{mX_n}] = ∏_{i=1}^{m}(p^i + 1)/(1 + p^{i−n}), Prob(X_n even) = ½ for n > 0, and the parity-conditioned moments for m < n. The limiting conditioned moments come from the Poonen–Rains generating function at z = −p^m. Only z = −1 is stated there now.
- **Sha¹ vanishing over a global field (§5.27).** Combine the passage from locally trivial to cyclically trivial classes with the new vanishing criteria. The result should be Sha¹ = 0 for permutation modules, their summands and modules with cyclic Sylow automorphisms, and then for E[p] and the odd-degree J[2]. The existing bridge covers number fields only; the README asks for global fields.
- **The ℓ-adic finite-level law (§5.3).** Define the joint law of the cokernels of 1 − F^{n_j} under Haar measure on M_g(ℤ_ℓ). Reducing the zero-cokernel event mod ℓ then turns the proved counts into the masses CL^{(g)}_{(1,2),ℓ}(0,0).
- **Delaunay's Sha p-rank law.** Its normalisation comes from the BKLPR alternating cokernel limit, so it waits on §5.6.
- **Alternating matrices (§5.6).** Count nondegenerate alternating matrices; find the kernel law and its Poonen–Rains limit. The BKLPR model and the conjectures stated through it depend on its cokernel limit.
