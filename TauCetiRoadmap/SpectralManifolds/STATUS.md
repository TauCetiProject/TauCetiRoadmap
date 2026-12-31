<!--tauceti-status:v1 {"roadmap":"SpectralManifolds","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c","ts":"2026-12-30T13:39:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"transport of regularity, finiteness, absolute continuity and orientation along isomorphisms; smooth core (§1.2); D²-test (§1.3); Clifford volume element (§1.7)","state":"partial"},{"id":"Layer 2","remaining":"logarithmic-ideal and heat-trace consequences of §2.1; regularity, finiteness, order one, orientation and the weakly oriented package (§§2.2–2.6)","state":"partial"},{"id":"Layer 3","remaining":"products, closed subspaces, graph domains and quotients of §3.1; smooth Serre–Swan (§3.3); §§3.4–3.7","state":"partial"},{"id":"Layer 4","remaining":"Voiculescu's multiplicity formula, the logarithmic Cesàro trace, the local Lorentz estimate (§§4.3–4.5)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","remaining":"regularity, direct sums and order/orientation equations of finite triples (§11.2); §§11.1 and 11.3–11.6","state":"partial"}],"readme_sha":"a3fdba9ac6145a7966cca8abcd36c871aec0881030e568129a72a95eafc1f506","roadmap":"SpectralManifolds","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c"}-->
# Status: SpectralManifolds

This file documents the status of the SpectralManifolds roadmap up until `addc90d` (2026-12-30T13:39:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No summit has been reached. Connes' reconstruction theorem, the recovery of metric and volume, and the Spinᶜ and Spin dictionaries are all open. The analytic groundwork is substantial: the Lorentz ideal `L^(p,1)` (§4.1), Voiculescu's quasicentral modulus (§4.2) and the F-space open mapping and closed graph theorems (§3.2) are complete. Real structures, the opposite action and the fixed algebra are in place, and the dimension condition has its counting form. Layers 5–10 have not begun.

### Named results

- **The open mapping and closed graph theorems for F-spaces**: a continuous linear surjection between complete metrizable topological vector spaces is open, and a linear map between them with closed graph is continuous, with no local convexity assumed ([`isOpenMap_of_hasZeroSequenceOfUnits`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/OpenMapping/FSpace.html#ContinuousLinearMap.isOpenMap_of_hasZeroSequenceOfUnits), [`continuous_of_isClosed_graph_of_hasZeroSequenceOfUnits`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/OpenMapping/FSpace.html#LinearMap.continuous_of_isClosed_graph_of_hasZeroSequenceOfUnits)).
- **The counting form of the dimension condition**: for `p > 0`, `sup_j (j + 1)^(1/p) μ_j(Λ⁻¹) < ∞` holds exactly when `N_D(R) ≤ C (1 + R)^p` for all `R ≥ 0` ([`dimensionCondition_iff_eigenvalueCount_le`](https://taucetiproject.org/docs/TauCeti/NoncommutativeGeometry/SpectralTriple/Dimension.html#TauCeti.SpectralTriple.dimensionCondition_iff_eigenvalueCount_le)).
- **The trace-class interpolation estimate for `L^(p,1)`**: `‖T‖_(p,1) ≤ (p + 1) ‖T‖₁^(1/p) ‖T‖^(1−1/p)` for every bounded `T` ([`gauge_lorentz_le_nuclearENorm_rpow_mul_enorm_rpow`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/Lorentz.html#TauCeti.OperatorIdealFamily.gauge_lorentz_le_nuclearENorm_rpow_mul_enorm_rpow)).
- **Subadditivity of the quasicentral modulus over reducing direct sums**: if every `t_j` commutes with the projection onto `U`, then `k_Φ(t) ≤ k_Φ(t|_U) + k_Φ(t|_Uᗮ)` for every operator-ideal gauge `Φ` ([`quasicentralModulus_le_orthogonalProjectionOnto_comp_comp_subtypeL_add_orthogonal`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/QuasicentralModulus.html#TauCeti.quasicentralModulus_le_orthogonalProjectionOnto_comp_comp_subtypeL_add_orthogonal)).
- **The commutator of `D` with the opposite action**: `b° = J π(b*) J⁻¹` preserves the domain of `D`, and `[D, b°] = ε′ J [D, π(b*)] J⁻¹` is bounded ([`sylvesterEquation_oppositeRep`](https://taucetiproject.org/docs/TauCeti/NoncommutativeGeometry/SpectralTriple/OppositeAction.html#TauCeti.SpectralTriple.RealStructure.sylvesterEquation_oppositeRep)).

### Notable definitions and infrastructure

- **The quasicentral modulus**: `liminf_B sup_j Φ([B, t_j])` along the finite-rank positive contractions, for any operator-ideal gauge `Φ` ([`quasicentralModulus`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/QuasicentralModulus.html#TauCeti.quasicentralModulus)). It is what Voiculescu's multiplicity formula will be stated with.
- **Real structures and their fixed algebra**: antiunitaries at the signs of the KO table ([`SpectralTriple.RealStructure`](https://taucetiproject.org/docs/TauCeti/NoncommutativeGeometry/SpectralTriple/RealStructure.html#TauCeti.SpectralTriple.RealStructure)), with the [fixed star subalgebra](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/ConjOperator.html#LinearIsometryEquiv.fixedStarSubalgebra) that a commutative real refinement must make all of `𝒜`. The fixed elements are closed under multiplication only when their actions commute, and a matrix example shows this can fail. So the subalgebra is built under that hypothesis, which order zero supplies. With order zero and a faithful representation it is central.
- **The eigenvalue counting function**: `N_A(R)`, the rank of the spectral projection of a self-adjoint `A` for `[-R, R]` ([`eigenvalueCount`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearPMap/Spectral/EigenvalueCount.html#LinearPMap.eigenvalueCount)). It is computed in any eigenbasis and compared with approximation numbers.

### Roadmap coverage

Five layers are partial and six are untouched.

- **Layer 1**: §§1.1, 1.5 and 1.6 are done as far as the conditions they concern exist. Isomorphisms transport gradings, real structures, order zero, first order and now the dimension condition. Regularity, finiteness, absolute continuity and orientation are not yet defined, so their transport is still to come. §1.4 has only grading lemmas, and §§1.2, 1.3 and 1.7 are untouched.
- **Layer 2**: in §2.1 the [dimension condition](https://taucetiproject.org/docs/TauCeti/NoncommutativeGeometry/SpectralTriple/Dimension.html#TauCeti.SpectralTriple.DimensionCondition) is shown equivalent to pointwise decay, to the counting bound, and to put `Λ⁻¹` in every `S_q` with `q > p`. It also depends only on the Dirac domain, which covers kernel invariance in substance. The logarithmic-ideal and heat-trace consequences remain. §§2.2–2.6 are open.
- **Layer 3**: §3.2 is done. §3.1 has its invariant metric and completeness criterion, but not its finite products, closed subspaces, graph domains or quotients. §§3.3–3.7 are untouched.
- **Layer 4**: §§4.1–4.2 are done, and §§4.3–4.5 are untouched.
- **Layer 11**: §11.2 has the [finite-dimensional spectral triple](https://taucetiproject.org/docs/TauCeti/NoncommutativeGeometry/SpectralTriple/Basic.html#TauCeti.SpectralTriple.ofFiniteDimensional), its graded version, finite-dimensional isomorphisms and real structures. Its direct sums, regularity and order and orientation equations are missing, as are §§11.1 and 11.3–11.6.
- **Layers 5–10** have nothing.

## The frontier

- **Voiculescu's multiplicity formula** (§4.3): `k_(p,1)(t)ᵖ = γ_p ∫ m_ac` for commuting self-adjoint tuples. The modulus side is complete. What is missing is the joint spectral measure with a multiplicity function.
- **Finishing §2.1**: `|D|⁻ᵖ` in the logarithmic ideal, and `Tr e^(−tD²) < ∞` for `t > 0`. The ideal itself exists in Tau Ceti, and the counting bound is now available to feed both.
- **Completing §3.1**: finite products, closed subspaces, complete graph domains and quotients, each with its seminorm family. The Fréchet topologies of §§3.5–3.6 still need these, and the F-space theorems are already in place.
- **The logarithmic Cesàro trace** (§4.4): the explicit dilation-invariant generalized limit `Ω ∘ M` applied to the logarithmic Ky Fan means. Nothing towards it is in the tree.
- **The smooth core and the `D²`-test** (§§1.2–1.3): both need the functional calculus of `D` from NoncommutativeGeometry N5. They gate regularity (§2.2), order one on `H∞` (§2.4), and eventually the statement of the reconstruction theorem.
