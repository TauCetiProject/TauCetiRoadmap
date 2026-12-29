<!--tauceti-status:v1 {"roadmap":"PseudoholomorphicCurveAnalysis","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"PH5.2 assembled on surfaces: C⁰ convergence for manifold targets, varying j_m, closed totally real boundary; manifold gradient-bound corollary","state":"partial"},{"id":"Layer 6","remaining":"Green formula, duality and Fredholm property with general totally real boundary conditions (PH6.3); pseudodifferential agreement (PH6.4)","state":"partial"},{"id":"Layer 7","remaining":"Maslov loop formula and composition; bordered Riemann–Roch by doubling; bordered vanishing theorem","state":"partial"}],"readme_sha":"426f7f57a4d05e28c317a814bb70b28285d4be4967f1e4cde373fd053969e3a3","roadmap":"PseudoholomorphicCurveAnalysis","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: PseudoholomorphicCurveAnalysis

This file documents the status of the PseudoholomorphicCurveAnalysis roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The regularity theory is done: Layers 1–4 and the headline theorem PH5.1, in the interior and at a totally real boundary. The closed-surface index theory is also done, including the Riemann–Roch formula. Three things are partial: assembled uniform compactness, Fredholm theory with totally real boundary conditions, and the bordered half of Layer 7. The comparison with the pseudodifferential realization (PH6.4) has not begun.

### Named results

- **Boundary regularity of pseudoholomorphic maps** — McDuff–Salamon B.4.1 with Remark B.4.3. A weak pseudoholomorphic map from a surface with boundary that sends the boundary into a totally real submanifold is `C^(ℓ−1)` up to the boundary, with a `C^ℓ` domain-dependent `J` and a `C^ℓ` inhomogeneous term. It is smooth when the data are smooth ([`contMDiff_of_mapsBoundaryInto`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/Pseudoholomorphic/Bordered/Regularity.html#TauCeti.IsWeakPseudoholomorphicBordered.contMDiff_of_mapsBoundaryInto)).
- **Riemann–Roch on closed surfaces** — McDuff–Salamon C.1.10 (ii). A real Cauchy–Riemann operator on a rank-`n` complex bundle over a closed Riemann surface has index `nχ(Σ) + 2c₁(E)[Σ]` ([`index_sobolevL_eq_finrank_mul_eulerChar_add_two_mul`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Sobolev/CauchyRiemann/RiemannRoch.html#TauCeti.IsRealCauchyRiemannOperator.index_sobolevL_eq_finrank_mul_eulerChar_add_two_mul)). Earlier reports listed this as open, but it is in the tree.
- **McDuff–Salamon duality (C.1.3) on closed surfaces** — a `(0,1)`-form lies in the range of `D` exactly when it is `L²`-orthogonal to the kernel of the formal adjoint ([`mem_range_sobolevL_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Sobolev/CauchyRiemann/Duality.html#TauCeti.IsRealCauchyRiemannOperator.mem_range_sobolevL_iff)).
- **The vanishing theorem for line bundles on closed surfaces** — McDuff–Salamon C.1.10 (iii). Zero counting for kernel and adjoint solutions gives injectivity and, when `c₁(L)[M] + χ(M) > 0`, surjectivity ([`sobolevL_surjective_of_evalFundamentalClass_add_eulerChar_pos`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Sobolev/CauchyRiemann/Surjective.html#TauCeti.IsRealCauchyRiemannOperator.sobolevL_surjective_of_evalFundamentalClass_add_eulerChar_pos)).
- **Compactness up to a totally real boundary** — McDuff–Salamon B.4.2, planar case. Solutions in half-plane coordinates with totally real boundary values and bounded images and derivatives have a subsequence that converges up to the real axis ([`exists_subseq_tendstoLocallyUniformlyOn_of_isWeakCauchyRiemannOn_halfPlane`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/CauchyRiemann/Weak/Compactness/HalfPlane.html#TauCeti.exists_subseq_tendstoLocallyUniformlyOn_of_isWeakCauchyRiemannOn_halfPlane)).

### Notable definitions and infrastructure

- **Weak pseudoholomorphic maps** ([`IsWeakPseudoholomorphic`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/Pseudoholomorphic.html#TauCeti.IsWeakPseudoholomorphic)) allow domain-dependent structures and inhomogeneous terms. This lets regularity and compactness be proved chart by chart.
- **The Maslov index of a bundle pair** ([`maslovIndex`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/BorderedHolomorphic/DoubledBundle/MaslovIndex.html#TauCeti.FiniteRankBundleCore.maslovIndex)) is the first Chern number of the doubled bundle over the Schottky double. It is natural, additive and zero on the trivial pair. It also satisfies the normalization `μ(ℂ, e^{ikθ/2}ℝ) = k` ([`maslovIndex_halfTwistCore`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/BorderedHolomorphic/ClosedDisc/HalfTwist/MaslovIndex.html#Complex.UnitClosedDisc.maslovIndex_halfTwistCore)). The bordered Riemann–Roch formula will be stated with it.
- **Tube coordinates around a totally real submanifold** ([`exists_partialDiffeomorph_normalExp_subset`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/TotallyReal/Tube.html#TauCeti.ContMDiffAlmostComplexStructure.exists_partialDiffeomorph_normalExp_subset)) come from the `J`-normal exponential. With the stability of total reality under perturbation, they are the geometric input for boundary charts.

### Roadmap coverage

Layers 1–4 are done.

Layer 5 is partial. PH5.1 is done. For PH5.2, the planar results are proved: compactness in the interior and up to a totally real boundary, and the planar gradient-bound corollary. On surfaces, there is interior compactness into vector spaces, and for manifold targets the local step and the upgrade from `C⁰` to `C^ℓ` convergence. Three pieces of the assembled theorem are missing: manifold targets, varying `j_m` and a closed totally real boundary. The manifold gradient-bound corollary is missing too.

Layer 6 is partial. On closed surfaces PH6.1–6.3 are done, and Sobolev and Hölder sections are now identified with their Bessel-potential and Hölder–Zygmund counterparts. With boundary conditions there are only half-plane and half-disc Green formulas and model indices on the disc and annulus. PH6.4 is untouched.

Layer 7 is partial. The Maslov index has naturality, additivity and normalization. Closed Riemann–Roch and the closed vanishing theorem are done. The loop formula, composition, bordered Riemann–Roch and the bordered vanishing theorem remain. Disc models exist for constant and diagonal boundary conditions.

## The frontier

- **Assembled uniform compactness (PH5.2)**: get `C⁰` convergence for manifold targets on surfaces, and bring in varying `j_m` through the converging isothermal charts. Then add a closed totally real boundary, which needs converging bordered isothermal charts. The manifold gradient-bound corollary follows.
- **Fredholm theory with totally real boundary conditions (PH6.3)**: the bordered Green formula, duality and the Fredholm property for general bundle pairs. Only the half-plane identities and the disc and annulus models exist.
- **Bordered Riemann–Roch (PH7.2)**: double a reflection-invariant operator to the Schottky double and apply the closed formula. Doubled bundles and reflection-invariant operators exist. The bordered Fredholm theory above is a prerequisite.
- **Remaining Maslov axioms (PH7.1)**: the loop formula through boundary trivializations and the composition axiom. Independence of the trivialization is known on the disc and the annulus.
- **Agreement with the pseudodifferential realization (PH6.4)**: not begun. It waits on PseudodifferentialOperators P6. The identification of `W^{k,p}` sections with `H^{k,p}` is in place.
