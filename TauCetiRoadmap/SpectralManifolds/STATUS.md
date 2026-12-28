<!--tauceti-status:v1 {"roadmap":"SpectralManifolds","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6","ts":"2026-12-25T02:19:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"transport of regularity, dimension and orientation along isomorphisms; smooth core; D²-test; fixed algebra; Clifford volume element","state":"partial"},{"id":"Layer 2","remaining":"counting bound, kernel invariance, logarithmic-ideal and heat-trace consequences of §2.1; regularity, finiteness, order one, orientation (§§2.2–2.6)","state":"partial"},{"id":"Layer 3","remaining":"products, closed subspaces, graph domains and quotients of §3.1; smooth Serre–Swan (§3.3); §§3.4–3.7","state":"partial"},{"id":"Layer 4","remaining":"Voiculescu's multiplicity formula, the logarithmic Cesàro trace, the local Lorentz estimate (§§4.3–4.5)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","remaining":"regularity, direct sums and order/orientation equations of finite triples (§11.2); §§11.1 and 11.3–11.6","state":"partial"}],"readme_sha":"4552dc122529aee982a8585366f88f483d44faf1ead983acde777a2c472a8700","roadmap":"SpectralManifolds","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6"}-->
# Status: SpectralManifolds

This file documents the status of the SpectralManifolds roadmap up until `5d07c80` (2026-12-25T02:19:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No summit has been reached. Connes' reconstruction theorem, the recovery of metric and volume, and the Spinᶜ and Spin dictionaries are all open. The generic analytic groundwork is now substantial. The Lorentz ideal `L^(p,1)` (§4.1), Voiculescu's quasicentral modulus (§4.2) and the F-space open mapping and closed graph theorems (§3.2) are complete. Real structures and the opposite action are largely in place, and the dimension condition and the finite-dimensional triples have begun. Layers 5–10 have not begun.

### Named results

- **The open mapping theorem for F-spaces**: a continuous linear surjection between complete metrizable topological vector spaces is open, without local convexity and over any scalars with a sequence of units tending to zero ([`isOpenMap_of_hasZeroSequenceOfUnits`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/OpenMapping/FSpace.html#ContinuousLinearMap.isOpenMap_of_hasZeroSequenceOfUnits)). The bounded inverse theorem follows ([`continuous_symm_of_hasZeroSequenceOfUnits`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/OpenMapping/FSpace.html#LinearEquiv.continuous_symm_of_hasZeroSequenceOfUnits)).
- **The closed graph theorem for F-spaces**: a linear map between such spaces whose graph is closed, or only sequentially closed, is continuous ([`continuous_of_isClosed_graph_of_hasZeroSequenceOfUnits`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/OpenMapping/FSpace.html#LinearMap.continuous_of_isClosed_graph_of_hasZeroSequenceOfUnits)).
- **The trace-class interpolation estimate for `L^(p,1)`**: every bounded map satisfies `‖T‖_(p,1) ≤ (p + 1) ‖T‖₁^(1/p) ‖T‖^(1−1/p)`. This is the roadmap's estimate with `C_p = p + 1` ([`gauge_lorentz_le_nuclearENorm_rpow_mul_enorm_rpow`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/Lorentz.html#TauCeti.OperatorIdealFamily.gauge_lorentz_le_nuclearENorm_rpow_mul_enorm_rpow)).
- **Subadditivity of the quasicentral modulus over reducing direct sums**: if every `t_j` commutes with the projection onto `U`, then `k_Φ(t) ≤ k_Φ(t|_U) + k_Φ(t|_Uᗮ)` for every operator-ideal gauge `Φ` ([`quasicentralModulus_le_orthogonalProjectionOnto_comp_comp_subtypeL_add_orthogonal`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/QuasicentralModulus.html#TauCeti.quasicentralModulus_le_orthogonalProjectionOnto_comp_comp_subtypeL_add_orthogonal)).
- **The commutator of `D` with the opposite action**: for a real structure, `b° = J π(b*) J⁻¹` preserves the domain of `D`, and `[D, b°] = ε′ J [D, π(b*)] J⁻¹` is bounded ([`sylvesterEquation_oppositeRep`](https://taucetiproject.org/docs/TauCeti/NoncommutativeGeometry/SpectralTriple/OppositeAction.html#TauCeti.SpectralTriple.RealStructure.sylvesterEquation_oppositeRep)). The first-order condition is also shown to be symmetric in the two actions.

### Notable definitions and infrastructure

- **The quasicentral modulus**: `liminf_B sup_j Φ([B, t_j])`, taken along the order filter of finite-rank positive contractions, for any operator-ideal gauge `Φ` ([`quasicentralModulus`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/QuasicentralModulus.html#TauCeti.quasicentralModulus)). It has everything §4.2 asks for, and Voiculescu's multiplicity formula is the next thing to use it.
- **Real structures and the KO sign table**: an antiunitary `J` with `J² = ε(n)` and `JD = ε′(n) DJ`, plus `Jγ = ε″(n) γJ` in the even case. The signs are fixed by `n`, not chosen ([`SpectralTriple.RealStructure`](https://taucetiproject.org/docs/TauCeti/NoncommutativeGeometry/SpectralTriple/RealStructure.html#TauCeti.SpectralTriple.RealStructure)). Real structures transport along isomorphisms.
- **Isomorphisms of spectral triples**: a `*`-algebra isomorphism together with a unitary that intertwines representations and Dirac operators, domains included. There is a graded version ([`SpectralTriple.Iso`](https://taucetiproject.org/docs/TauCeti/NoncommutativeGeometry/SpectralTriple/Iso.html#TauCeti.SpectralTriple.Iso)).

### Roadmap coverage

Five layers are partial and six are untouched.

- **Layer 1**: §§1.1 and 1.5 are done for plain, graded and real triples. Regularity, dimension, finiteness, absolute continuity and orientation do not yet transport along isomorphisms. §1.6 is done except for the fixed star subalgebra. §1.4 has only grading lemmas, and §§1.2, 1.3 and 1.7 are untouched.
- **Layer 2**: the [dimension condition](https://taucetiproject.org/docs/TauCeti/NoncommutativeGeometry/SpectralTriple/Dimension.html#TauCeti.SpectralTriple.DimensionCondition) of §2.1 is defined. It is shown equivalent to pointwise decay of `μ_j(Λ⁻¹)` and to put `Λ⁻¹` in every `S_q` with `q > p`. Still open in §2.1 are the counting-bound equivalence, kernel invariance, and the logarithmic-ideal and heat-trace consequences. §§2.2–2.6 are open.
- **Layer 3**: §3.2 is done. §3.1 has its invariant metric and its [completeness criterion](https://taucetiproject.org/docs/TauCeti/Analysis/LocallyConvex/WithSeminorms.html#WithSeminorms.completeSpace_iff), but its finite products, closed subspaces, graph domains and quotients are missing. Everything from §3.3 on is missing too.
- **Layer 4**: §§4.1–4.2 are done, and §§4.3–4.5 are untouched.
- **Layer 11**: §11.2 has begun, with the [finite-dimensional spectral triple](https://taucetiproject.org/docs/TauCeti/NoncommutativeGeometry/SpectralTriple/Basic.html#TauCeti.SpectralTriple.ofFiniteDimensional), its graded version, and finite-dimensional isomorphisms and real structures.
- **Layers 5–10** have nothing.

## The frontier

- **Voiculescu's multiplicity formula** (§4.3): `k_(p,1)(t)ᵖ = γ_p ∫ m_ac` for commuting self-adjoint tuples. §4.2 supplies everything the formula needs from the modulus. What is still needed is the joint spectral measure with a multiplicity function.
- **Completing §3.1**: finite products, closed subspaces, complete graph domains and quotients by closed subspaces, each with its seminorm family. With the F-space theorems in place, these are what the Fréchet topologies of §§3.5–3.6 still lack.
- **Completing §§1.1, 1.6 and 2.1**: the transport of the Layer 2 conditions along isomorphisms; the fixed algebra `{a : J π(a*) J⁻¹ = π(a)}` as a star subalgebra; and the counting-function form of the dimension condition with its heat-trace consequence.
- **The logarithmic Cesàro trace** (§4.4): the explicit dilation-invariant generalized limit `Ω ∘ M`, applied to the logarithmic Ky Fan means. It has not been constructed.
- **The smooth core and the `D²`-test** (§§1.2–1.3): both need the functional calculus of `D` from NoncommutativeGeometry N5. The reconstruction theorem (§6.7) cannot be stated until `|D|`, `δ`, regularity and a linear Dixmier trace exist.
