<!--tauceti-status:v1 {"roadmap":"PseudoholomorphicCurveAnalysis","to_sha":"56ba3b759ecb58aa601ae69eb88ca290a115dca3","ts":"2026-12-17T14:40:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"PH5.2 assembled on surfaces: C⁰ convergence for manifold targets, varying j_m, closed totally real boundary (bordered converging charts); manifold gradient-bound corollary","state":"partial"},{"id":"Layer 6","remaining":"Green formula, duality and Fredholm property with general totally real boundary conditions (PH6.3); pseudodifferential agreement (PH6.4)","state":"partial"},{"id":"Layer 7","remaining":"closed and bordered Riemann–Roch index formula (point twisting); Maslov loop formula, normalization and composition; bordered vanishing theorem","state":"partial"}],"readme_sha":"426f7f57a4d05e28c317a814bb70b28285d4be4967f1e4cde373fd053969e3a3","roadmap":"PseudoholomorphicCurveAnalysis","to_sha":"56ba3b759ecb58aa601ae69eb88ca290a115dca3"}-->
# Status: PseudoholomorphicCurveAnalysis

This file documents the status of the PseudoholomorphicCurveAnalysis roadmap up until `56ba3b7` (2026-12-17T14:40:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The regularity theory is done. That covers Layers 1–4 and the headline theorem PH5.1, both in the interior and at a totally real boundary, with domain-dependent, inhomogeneous data. On closed surfaces, the Fredholm theory, the full duality (C.1.3) and the line-bundle vanishing theorem are proved. Three things are partial: uniform compactness, Fredholm theory with boundary conditions, and the Riemann–Roch formula. The comparison with the pseudodifferential realization (PH6.4) has not begun.

### Named results

- **Boundary regularity of pseudoholomorphic maps** — McDuff–Salamon B.4.1 with Remark B.4.3. Take a weak pseudoholomorphic map from a surface with boundary, with a `C^ℓ` domain-dependent `J` and a `C^ℓ` inhomogeneous term, sending the boundary into a totally real submanifold. It is `C^(ℓ−1)` up to the boundary, and smooth for smooth data ([`contMDiff_of_mapsBoundaryInto`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/Pseudoholomorphic/Bordered/Regularity.html#TauCeti.IsWeakPseudoholomorphicBordered.contMDiff_of_mapsBoundaryInto)).
- **Compactness up to a totally real boundary** — McDuff–Salamon B.4.2, planar boundary case. Solutions in half-plane coordinates with totally real boundary values and bounded images and derivatives have a subsequence converging up to the real axis ([`exists_subseq_tendstoLocallyUniformlyOn_of_isWeakCauchyRiemannOn_halfPlane`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/CauchyRiemann/Weak/Compactness/HalfPlane.html#TauCeti.exists_subseq_tendstoLocallyUniformlyOn_of_isWeakCauchyRiemannOn_halfPlane)).
- **Fredholm property on closed surfaces** — real Cauchy–Riemann operators with Sobolev zeroth-order terms are Fredholm at every order, and the index depends on neither the order nor the exponent ([`isFredholm_perturbedSobolevSuccL`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Sobolev/CauchyRiemann/HigherOrder/Fredholm.html#TauCeti.IsRealCauchyRiemannOperator.isFredholm_perturbedSobolevSuccL)).
- **McDuff–Salamon duality (C.1.3) on closed surfaces** — a `(0,1)`-form lies in the range of `D` exactly when it is `L²`-orthogonal to the kernel of the formal adjoint ([`mem_range_sobolevL_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Sobolev/CauchyRiemann/Duality.html#TauCeti.IsRealCauchyRiemannOperator.mem_range_sobolevL_iff)). Hence the index is `dim ker D − dim ker D*`.
- **The vanishing theorem for line bundles on closed surfaces** — McDuff–Salamon C.1.10 (iii). The zeros of a kernel element have positive orders that add up to the first Chern number, which gives injectivity. A zero count for adjoint solutions gives surjectivity when `c₁(L)[M] + χ(M) > 0` ([`sobolevL_surjective_of_evalFundamentalClass_add_eulerChar_pos`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Sobolev/CauchyRiemann/Surjective.html#TauCeti.IsRealCauchyRiemannOperator.sobolevL_surjective_of_evalFundamentalClass_add_eulerChar_pos)).

### Notable definitions and infrastructure

- **Weak pseudoholomorphic maps** ([`IsWeakPseudoholomorphic`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/Pseudoholomorphic.html#TauCeti.IsWeakPseudoholomorphic)) allow domain-dependent structures and inhomogeneous terms, so regularity and compactness are proved chart by chart.
- **The Maslov index of a bundle pair** ([`maslovIndex`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/BorderedHolomorphic/DoubledBundle/MaslovIndex.html#TauCeti.FiniteRankBundleCore.maslovIndex)) is the first Chern number of the doubled bundle over the Schottky double. It is natural, additive and zero on the trivial pair. The bordered Riemann–Roch formula will be stated with it.
- **The canonical orientation of the determinant line** ([`canonicalDetLineOrientation`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Sobolev/CauchyRiemann/Orientation.html#TauCeti.IsRealCauchyRiemannOperator.canonicalDetLineOrientation)) is transported from the complex-linear part. It does not depend on the exponent and is natural under bundle isomorphisms.

### Roadmap coverage

Layers 1–4 are done.

Layer 5 is partial. PH5.1 is done. For PH5.2, planar compactness (interior and up to a totally real boundary) and the planar gradient-bound corollary are proved, as is interior compactness on surfaces into vector spaces. For manifold targets there is the local step and the upgrade from `C⁰` to `C^ℓ` convergence. The assembled theorem on surfaces is missing: manifold targets, varying `j_m`, a closed totally real boundary. So is the manifold gradient-bound corollary.

Layer 6 is partial. On closed surfaces, PH6.1–6.3 are done: Fredholmness, Green's formula, duality, regularity of the kernel and cokernel, and independence of the order and the exponent. With boundary conditions, there are only Green formulas on the half-plane and the half-disc, and model indices on the disc and the annulus. PH6.4 is untouched.

Layer 7 is partial. Done so far:

- the Maslov index, with naturality and additivity;
- the closed vanishing theorem;
- three Riemann–Roch ingredients: the reduction to a line bundle, index `χ` for `∂̄` on functions, and reflection-invariant operators for doubling.

The index formula, the loop formula, normalization, composition and the bordered vanishing theorem remain.

## The frontier

- **Closed Riemann–Roch (PH7.2)**: prove `ind D = nχ + 2c₁(E)[Σ]`. The ingredients in place are the line-bundle reduction, the trivial-bundle index `χ`, and now duality with unique continuation for `D*`. Point twisting, with its exact sequence, and the reduction to the trivial bundle remain.
- **Assembled uniform compactness (PH5.2)**: get `C⁰` convergence for manifold targets on surfaces, and bring in varying `j_m` through the converging isothermal charts. Then add a closed totally real boundary condition. That needs converging bordered isothermal charts, which are not in the tree.
- **Fredholm theory with totally real boundary conditions (PH6.3)**: the bordered Green formula, duality and the Fredholm property for general bundle pairs. Only the half-plane identities and the disc and annulus models exist.
- **Remaining Maslov axioms and bordered Riemann–Roch (PH7.1–7.2)**: the loop formula, the normalization `μ(ℂ, e^{ikθ/2}ℝ) = k` and composition. Then the doubling reduction to the closed case, and the bordered vanishing theorem.
- **Agreement with the pseudodifferential realization (PH6.4)**: not begun. It waits on PseudodifferentialOperators P6.
