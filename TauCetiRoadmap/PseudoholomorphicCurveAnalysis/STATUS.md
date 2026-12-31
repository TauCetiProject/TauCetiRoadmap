<!--tauceti-status:v1 {"roadmap":"PseudoholomorphicCurveAnalysis","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8","ts":"2026-12-29T08:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"PH5.2 on surfaces: varying j_m via converging isothermal charts, and the closed totally real boundary case (needs converging bordered isothermal charts)","state":"partial"},{"id":"Layer 6","remaining":"Green formula, duality and Fredholm property with general totally real boundary conditions (PH6.3); pseudodifferential agreement (PH6.4)","state":"partial"},{"id":"Layer 7","remaining":"Maslov loop formula and composition; bordered Riemann–Roch by doubling; bordered vanishing theorem","state":"partial"}],"readme_sha":"426f7f57a4d05e28c317a814bb70b28285d4be4967f1e4cde373fd053969e3a3","roadmap":"PseudoholomorphicCurveAnalysis","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8"}-->
# Status: PseudoholomorphicCurveAnalysis

This file documents the status of the PseudoholomorphicCurveAnalysis roadmap up until `6eb5ff9` (2026-12-29T08:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The regularity theory is done: Layers 1–4, and the headline theorem PH5.1 both in the interior and at a totally real boundary. The closed-surface index theory is also done, including Riemann–Roch. Three things are partial. Uniform compactness on surfaces still lacks varying domain structures and the boundary case. With totally real boundary conditions, Fredholm theory and the bordered half of Layer 7 are unfinished. The comparison with the pseudodifferential realization (PH6.4) has not begun.

### Named results

- **Boundary regularity of pseudoholomorphic maps** — McDuff–Salamon B.4.1 with Remark B.4.3. Take a weak pseudoholomorphic map from a surface with boundary, with `C^ℓ` domain-dependent `J` and `C^ℓ` inhomogeneous term, that sends the boundary into a totally real submanifold. It is `C^(ℓ−1)` up to the boundary, and smooth for smooth data ([`contMDiff_of_mapsBoundaryInto`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/Pseudoholomorphic/Bordered/Regularity.html#TauCeti.IsWeakPseudoholomorphicBordered.contMDiff_of_mapsBoundaryInto)).
- **Compactness of pseudoholomorphic maps into a manifold** — McDuff–Salamon B.4.2 with Remark B.4.3, interior case on surfaces. Take maps whose images of compact sets stay in compact sets and whose differentials are uniformly `Lᵖ`-bounded. A subsequence converges, for data converging in `C^ℓ` and a fixed domain structure ([`…_of_eLpNorm_le`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/Pseudoholomorphic/Compactness/GradientBound.html#TauCeti.exists_subseq_forall_tendstoLocallyUniformlyOn_of_isWeakPseudoholomorphicOn_of_eLpNorm_le)).
- **Riemann–Roch on closed surfaces** — McDuff–Salamon C.1.10 (ii). A real Cauchy–Riemann operator on a rank-`n` complex bundle over a closed Riemann surface has index `nχ(Σ) + 2c₁(E)[Σ]` ([`index_sobolevL_eq_finrank_mul_eulerChar_add_two_mul`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Sobolev/CauchyRiemann/RiemannRoch.html#TauCeti.IsRealCauchyRiemannOperator.index_sobolevL_eq_finrank_mul_eulerChar_add_two_mul)).
- **McDuff–Salamon duality (C.1.3) on closed surfaces** — a `(0,1)`-form is in the range of `D` exactly when it is `L²`-orthogonal to the kernel of the formal adjoint ([`mem_range_sobolevL_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Sobolev/CauchyRiemann/Duality.html#TauCeti.IsRealCauchyRiemannOperator.mem_range_sobolevL_iff)).
- **The vanishing theorem for line bundles on closed surfaces** — McDuff–Salamon C.1.10 (iii). Counting the zeros of kernel and adjoint solutions gives injectivity, and surjectivity when `c₁(L)[M] + χ(M) > 0` ([`sobolevL_surjective_of_evalFundamentalClass_add_eulerChar_pos`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Sobolev/CauchyRiemann/Surjective.html#TauCeti.IsRealCauchyRiemannOperator.sobolevL_surjective_of_evalFundamentalClass_add_eulerChar_pos)).

### Notable definitions and infrastructure

- **Weak pseudoholomorphic maps** ([`IsWeakPseudoholomorphic`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/Pseudoholomorphic.html#TauCeti.IsWeakPseudoholomorphic)) allow domain-dependent structures and inhomogeneous terms. Regularity and compactness can then be proved chart by chart. Gromov's graph construction [reduces the inhomogeneous equation to the homogeneous one](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/Pseudoholomorphic/Graph.html#TauCeti.isWeakPseudoholomorphicOn_graph_iff) in this weak setting.
- **The Maslov index of a bundle pair** ([`maslovIndex`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/BorderedHolomorphic/DoubledBundle/MaslovIndex.html#TauCeti.FiniteRankBundleCore.maslovIndex)) is the first Chern number of the doubled bundle over the Schottky double. It is natural and additive, and it satisfies the normalization `μ(ℂ, e^{ikθ/2}ℝ) = k` ([`maslovIndex_halfTwistCore`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/BorderedHolomorphic/ClosedDisc/HalfTwist/MaslovIndex.html#Complex.UnitClosedDisc.maslovIndex_halfTwistCore)). Bordered Riemann–Roch will be stated with it.
- **Tube coordinates around a totally real submanifold** ([`exists_partialDiffeomorph_normalExp_subset`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/TotallyReal/Tube.html#TauCeti.ContMDiffAlmostComplexStructure.exists_partialDiffeomorph_normalExp_subset)) come from the `J`-normal exponential. They are the geometric input for boundary charts.

### Roadmap coverage

Layers 1–4 are done. The Layer 3 and Layer 4 checks on the Cauchy transform at infinity and on graphs are also in place.

Layer 5 is partial. PH5.1 is done. In the plane, PH5.2 is done in the interior, up to a totally real boundary ([half-plane compactness](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/CauchyRiemann/Weak/Compactness/HalfPlane.html#TauCeti.exists_subseq_tendstoLocallyUniformlyOn_of_isWeakCauchyRiemannOn_halfPlane)) and in its gradient-bound form. On surfaces, interior compactness into manifolds and the manifold gradient-bound corollary (Theorem 4.1.1) are done for a fixed domain structure. Varying `j_m` is missing, and so is the boundary case with a closed totally real submanifold. Converging interior isothermal charts exist, but bordered ones were not found.

Layer 6 is partial. On closed surfaces PH6.1–6.3 are done. With boundary conditions, there are only half-plane Green formulas and model indices on the disc and the annulus. PH6.4 is untouched.

Layer 7 is partial. The Maslov index has naturality, additivity and normalization. Closed Riemann–Roch and the closed vanishing theorem are done. Still to come are the loop formula, composition, bordered Riemann–Roch and the bordered vanishing theorem. Disc models exist for constant and diagonal boundary conditions.

## The frontier

- **Varying domain structures in PH5.2**: compactness on surfaces is proved only for a fixed `j`. The remaining step is to pull back through the [converging isothermal charts](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Beltrami/Convergence.html#TauCeti.Beltrami.exists_isothermal_charts_tendstoUniformlyOn), which already exist in the interior.
- **Compactness with a totally real boundary on surfaces (PH5.2)**: the planar half-plane theorem exists. What remains is converging bordered isothermal charts and the assembly with a closed totally real submanifold.
- **Fredholm theory with totally real boundary conditions (PH6.3)**: the bordered Green formula, duality and the Fredholm property for general bundle pairs. Only half-plane identities and the disc and annulus models exist.
- **Bordered Riemann–Roch and the remaining Maslov axioms (PH7.1–7.2)**: double a reflection-invariant operator to the Schottky double and apply the closed formula; prove the loop formula and composition. The bordered Fredholm theory above is a prerequisite.
- **Agreement with the pseudodifferential realization (PH6.4)**: not begun. It waits on PseudodifferentialOperators P6. The `W^{k,p} = H^{k,p}` identification of sections is in place.
