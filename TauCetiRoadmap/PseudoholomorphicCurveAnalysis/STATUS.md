<!--tauceti-status:v1 {"roadmap":"PseudoholomorphicCurveAnalysis","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f","ts":"2026-12-13T02:42:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"PH5.2 assembled on surfaces: C⁰ convergence for manifold targets, varying j_m, closed totally real boundary (bordered converging charts); manifold gradient-bound corollary","state":"partial"},{"id":"Layer 6","remaining":"Green formula, duality and Fredholm property with general totally real boundary conditions (PH6.3); pseudodifferential agreement (PH6.4)","state":"partial"},{"id":"Layer 7","remaining":"Riemann–Roch index formula, closed and bordered; Maslov loop formula, normalization and composition; bordered vanishing theorem","state":"partial"}],"readme_sha":"426f7f57a4d05e28c317a814bb70b28285d4be4967f1e4cde373fd053969e3a3","roadmap":"PseudoholomorphicCurveAnalysis","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f"}-->
# Status: PseudoholomorphicCurveAnalysis

This file documents the status of the PseudoholomorphicCurveAnalysis roadmap up until `7b8485a` (2026-12-13T02:42:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The regularity theory is done: Layers 1–4 and the headline theorem PH5.1, in the interior and at a totally real boundary with domain-dependent, inhomogeneous data. On closed surfaces, the Fredholm theory and the line-bundle vanishing theorem are proved. Uniform compactness, Fredholm theory with boundary conditions and the Riemann–Roch formula are partial. The comparison with the pseudodifferential realization (PH6.4) has not begun.

### Named results

- **Boundary regularity of pseudoholomorphic maps**: McDuff–Salamon B.4.1 with Remark B.4.3. A weak pseudoholomorphic map from a surface with boundary, with `C^ℓ` domain-dependent `J` and a `C^ℓ` inhomogeneous term, that sends the boundary into a totally real submanifold is `C^(ℓ−1)` up to the boundary, and smooth for smooth data ([`contMDiff_of_mapsBoundaryInto`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/Pseudoholomorphic/Bordered/Regularity.html#TauCeti.IsWeakPseudoholomorphicBordered.contMDiff_of_mapsBoundaryInto)). The interior statement, a `W^{ℓ+1,p}_loc` gain for finite `p > 2`, is [`memWkpLoc_succ`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/Pseudoholomorphic/Regularity.html#TauCeti.IsWeakPseudoholomorphic.memWkpLoc_succ).
- **Compactness up to a totally real boundary**: McDuff–Salamon B.4.2, planar boundary case. Solutions in half-plane coordinates with totally real boundary values, bounded images and bounded derivatives have a subsequence converging up to the real axis ([`exists_subseq_tendstoLocallyUniformlyOn_of_isWeakCauchyRiemannOn_halfPlane`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/CauchyRiemann/Weak/Compactness/HalfPlane.html#TauCeti.exists_subseq_tendstoLocallyUniformlyOn_of_isWeakCauchyRiemannOn_halfPlane)).
- **Fredholm property and duality on closed surfaces**: real Cauchy–Riemann operators with Sobolev zeroth-order terms are Fredholm at every order, and the index is independent of the order and the exponent ([`isFredholm_perturbedSobolevSuccL`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Sobolev/CauchyRiemann/HigherOrder/Fredholm.html#TauCeti.IsRealCauchyRiemannOperator.isFredholm_perturbedSobolevSuccL)). The cokernel has the dimension of the formal adjoint's kernel ([`finrank_quotient_range_sobolevL_eq_finrank_kerFormalAdjoint`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Sobolev/CauchyRiemann/Duality.html#TauCeti.IsRealCauchyRiemannOperator.finrank_quotient_range_sobolevL_eq_finrank_kerFormalAdjoint)).
- **The vanishing theorem for line bundles on closed surfaces**: McDuff–Salamon C.1.10 (iii). The zeros of a kernel element have positive orders summing to the first Chern number ([zero count](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Sobolev/CauchyRiemann/ZeroCount.html#TauCeti.IsRealCauchyRiemannOperator.exists_sum_analyticOrderNatAt_eq_evalFundamentalClass_of_perturbedSobolevL_eq_zero)), which gives injectivity. The operator is onto when `c₁(L)[M] + χ(M) > 0` ([`sobolevL_surjective_of_evalFundamentalClass_add_eulerChar_pos`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Sobolev/CauchyRiemann/Surjective.html#TauCeti.IsRealCauchyRiemannOperator.sobolevL_surjective_of_evalFundamentalClass_add_eulerChar_pos)).
- **The index of `∂̄` on functions is `χ`**: on a closed connected Riemann surface ([`index_sobolevL_dbarFunction_eq_eulerChar`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Sobolev/CauchyRiemann/Trivial/Index.html#TauCeti.RiemannSurface.index_sobolevL_dbarFunction_eq_eulerChar)), the trivial-bundle step of closed Riemann–Roch.

### Notable definitions and infrastructure

- **Weak pseudoholomorphic maps** ([`IsWeakPseudoholomorphic`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/Pseudoholomorphic.html#TauCeti.IsWeakPseudoholomorphic)) allow domain-dependent structures and inhomogeneous terms. Regularity and compactness can therefore be proved chart by chart.
- **The Maslov index of a bundle pair** ([`maslovIndex`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/BorderedHolomorphic/DoubledBundle/MaslovIndex.html#TauCeti.FiniteRankBundleCore.maslovIndex)) is the first Chern number of the doubled bundle over the Schottky double. It is natural, vanishes on the trivial pair, and is [additive under direct sums](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/BorderedHolomorphic/DoubledBundle/MaslovIndex.html#TauCeti.FiniteRankBundleCore.maslovIndex_whitneySum).
- **Isothermal charts for converging structures** ([`exists_isothermal_charts_tendstoUniformlyOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Beltrami/Convergence.html#TauCeti.Beltrami.exists_isothermal_charts_tendstoUniformlyOn)) converge along with the structures `J_m → J`. They are the interior chart input for compactness with varying `j_m`.

### Roadmap coverage

Layers 1–4 are done.

Layer 5 is partial. PH5.1 is done. For PH5.2, the following are proved:

- planar compactness, both interior and up to a totally real boundary;
- the planar gradient-bound corollary ([McDuff–Salamon 4.1.1, planar case](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/CauchyRiemann/Weak/Compactness/Uniform.html#TauCeti.exists_subseq_forall_tendstoLocallyUniformlyOn_of_isWeakCauchyRiemannOn_of_norm_fderiv_le));
- interior compactness on Riemann surfaces into vector spaces;
- for manifold targets, the local step and the upgrade from `C⁰` to `C^ℓ` convergence, with a pseudoholomorphic limit.

The assembled theorem on surfaces is missing, with manifold targets, varying `j_m` and a closed totally real boundary condition. So is the manifold gradient-bound corollary.

Layer 6 is partial. On closed surfaces, Fredholmness, duality, kernel and cokernel regularity, and independence of order and exponent are done. With boundary conditions there are only Green formulas on the half-plane and half-disc, and model indices on the disc and the annulus. PH6.4 is untouched.

Layer 7 is partial. The following are proved:

- the Maslov index with naturality, additivity and the trivial pair;
- the closed vanishing theorem;
- the Riemann–Roch ingredients: line-bundle reduction, index `χ` on functions, and reflection-invariant operators for doubling.

The index formula, the loop formula, normalization, composition and the bordered vanishing theorem remain.

## The frontier

- **Assembled uniform compactness (PH5.2)**: produce the `C⁰` convergence for manifold targets on surfaces, so that the new chart-by-chart upgrade applies, and bring in varying `j_m` through the converging isothermal charts. Then add the boundary with a closed totally real `L`, using the new half-plane compactness. That step needs converging *bordered* isothermal charts, which are not in the tree. The manifold gradient-bound corollary (McDuff–Salamon 4.1.1) follows after that.
- **Closed Riemann–Roch (PH7.2)**: combine the line-bundle reduction, point twisting and the trivial-bundle index `χ` into `ind D = nχ + 2c₁(E)[Σ]`.
- **Fredholm theory with totally real boundary conditions (PH6.3)**: the bordered Green formula, duality and the Fredholm property for general bundle pairs, beyond the half-plane identities and the disc and annulus models.
- **Remaining Maslov axioms and bordered Riemann–Roch (PH7.1–7.2)**: the loop formula, the normalization `μ(ℂ, e^{ikθ/2}ℝ) = k` and composition. Then the doubling reduction to the closed case and the bordered vanishing theorem.
- **Agreement with the pseudodifferential realization (PH6.4)**: not begun. It waits on PseudodifferentialOperators P6.
