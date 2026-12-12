<!--tauceti-status:v1 {"roadmap":"SpectralManifolds","to_sha":"a2251059e5999591264a2e4b653b6c0882f4d26c","ts":"2026-12-09T21:47:57Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"transport of regularity, dimension and orientation along isomorphisms; smooth core; D²-test; fixed algebra; Clifford volume element","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"products, subspaces and quotients of 3.1; F-space open mapping and closed graph theorems; smooth Serre-Swan; 3.4-3.7","state":"partial"},{"id":"Layer 4","remaining":"restrictions and direct sums for the quasicentral modulus; Voiculescu's formula, logarithmic Cesaro trace, local Lorentz estimate","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"237cf00f5ad2b245e50a20068b9d39a0a683a911b1ad22af4bee0a46a936b729","roadmap":"SpectralManifolds","to_sha":"a2251059e5999591264a2e4b653b6c0882f4d26c"}-->
# Status: SpectralManifolds

This file documents the status of the SpectralManifolds roadmap up until `a225105` (2026-12-09T21:47:57Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The summits have not been reached: Connes' reconstruction theorem, the recovery of metric and volume, and the Spinᶜ and Spin dictionaries are all open. The basic theory of the Lorentz ideal `L^(p,1)` (§4.1) is complete. Real structures and the opposite action are largely in place, and the quasicentral modulus is defined with most of its API. Layers 2 and 5–11 have not begun.

### Named results

- **The trace-class interpolation estimate for `L^(p,1)`**: every bounded map satisfies `‖T‖_(p,1) ≤ (p + 1) ‖T‖₁^(1/p) ‖T‖^(1−1/p)`, which is the roadmap's estimate with `C_p = p + 1` ([`gauge_lorentz_le_nuclearENorm_rpow_mul_enorm_rpow`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/Lorentz.html#TauCeti.OperatorIdealFamily.gauge_lorentz_le_nuclearENorm_rpow_mul_enorm_rpow)).
- **Density of finite-rank operators in `L^(p,1)`**: every member of the Lorentz ideal is a limit of finite-rank operators in the `(p,1)`-norm ([`dense_setOf_rank_le_lorentz`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/Lorentz.html#TauCeti.OperatorIdealFamily.dense_setOf_rank_le_lorentz)). It follows from a general criterion for weighted ideals with non-summable weights.
- **The commutator of `D` with the opposite action**: for a real structure, `b° = J π(b*) J⁻¹` preserves the domain of `D`, and `[D, b°] = ε′ J [D, π(b*)] J⁻¹` is bounded. These are the right-hand identities that the bimodule class of §9.1 needs ([`sylvesterEquation_oppositeRep`](https://taucetiproject.org/docs/TauCeti/NoncommutativeGeometry/SpectralTriple/OppositeAction.html#TauCeti.SpectralTriple.RealStructure.sylvesterEquation_oppositeRep)).
- **Symmetry of the first-order condition**: `[[D, π(a)], b°] = 0` for all `a, b` exactly when `[π(a), [D, b°]] = 0` for all `a, b` ([`firstOrder_iff_commute_oppositeCommutator`](https://taucetiproject.org/docs/TauCeti/NoncommutativeGeometry/SpectralTriple/OppositeAction.html#TauCeti.SpectralTriple.RealStructure.firstOrder_iff_commute_oppositeCommutator)).
- **The completeness criterion for countably many seminorms**: such a space is complete exactly when every sequence that is Cauchy for each seminorm converges ([`WithSeminorms.completeSpace_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/LocallyConvex/WithSeminorms.html#WithSeminorms.completeSpace_iff)).

### Notable definitions and infrastructure

- **Real structures and the KO sign table**: an antiunitary `J` with `J² = ε(n)` and `JD = ε′(n) DJ`, plus `Jγ = ε″(n) γJ` in the even case, with the signs fixed by `n` rather than chosen ([`SpectralTriple.RealStructure`](https://taucetiproject.org/docs/TauCeti/NoncommutativeGeometry/SpectralTriple/RealStructure.html#TauCeti.SpectralTriple.RealStructure), [`EvenSpectralTriple.RealStructure`](https://taucetiproject.org/docs/TauCeti/NoncommutativeGeometry/SpectralTriple/RealStructure.html#TauCeti.EvenSpectralTriple.RealStructure)). Real structures transport along isomorphisms by `U J U*`, and the alternative structure `Jγ` comes with its signs.
- **The quasicentral modulus**: `liminf_B sup_j Φ([B, t_j])` along the order filter of finite-rank positive contractions, for any operator-ideal gauge `Φ` ([`quasicentralModulus`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/QuasicentralModulus.html#TauCeti.quasicentralModulus)). Its unitary invariance and its cutoff bounds are proved. That includes the upper bound for `k_(p,1)` from strongly convergent cutoffs, which Voiculescu's formula needs.
- **Isomorphisms of spectral triples**: a `*`-algebra isomorphism with a unitary intertwining representations and Dirac operators, domains included, with a graded version ([`SpectralTriple.Iso`](https://taucetiproject.org/docs/TauCeti/NoncommutativeGeometry/SpectralTriple/Iso.html#TauCeti.SpectralTriple.Iso)). These are the maps that the conditions of Layers 1–2 must be transported along.

### Roadmap coverage

Three layers are partial and the rest are untouched. **Layer 1**: §1.1 is done for plain and graded triples, and real structures and the order-zero and first-order conditions transport along isomorphisms. Regularity, dimension, finiteness, absolute continuity and orientation do not yet transport. §1.5 is done. §1.6 is done except for the fixed subalgebra and the opposite action of the conjugate triple. §1.4 has only grading lemmas, and §§1.2, 1.3 and 1.7 are untouched. **Layer 3**: §3.1 has its invariant metric and completeness criterion. The products, subspaces, graph domains and quotients of §3.1 are still missing, as is everything from §3.2 on. **Layer 4**: §4.1 is done. §4.2 is done except for restrictions and reducing direct sums. §§4.3–4.5 are untouched. **Layers 2 and 5–11** have nothing reported.

## The frontier

- **Finishing the quasicentral modulus** (§4.2): its behaviour under restrictions and reducing direct sums. After that comes Voiculescu's multiplicity formula (§4.3), which also needs a joint spectral measure with a multiplicity function. The acceptance file reports that measure as missing.
- **Completing §§1.1 and 1.6**: transport of regularity, dimension, finiteness, absolute continuity and orientation along isomorphisms, once Layer 2 states them. Also the fixed algebra `{a : J π(a*) J⁻¹ = π(a)}` as a star subalgebra, and the opposite action of the conjugate triple.
- **The F-space open mapping and closed graph theorems** (§3.2): both are stated with `sorry` in the acceptance file. The rest of §3.1 (products, closed subspaces, graph domains, quotients) is needed for the Fréchet topologies of §§3.5–3.6.
- **The smooth core and the `D²`-test** (§§1.2–1.3): both need NoncommutativeGeometry N5's functional calculus of `D`, which the acceptance file lists as absent at its pin. The Clifford volume element (§1.7) waits on SpinGeometry G1.4 and G2.1.
- **The reconstruction theorem** (§6.7): it is not yet statable. According to the acceptance file it lacks `|D|`, the derivation `δ`, regularity and a linear Dixmier trace.
