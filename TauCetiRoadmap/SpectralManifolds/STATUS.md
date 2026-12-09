<!--tauceti-status:v1 {"roadmap":"SpectralManifolds","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"isomorphisms of real triples, transport of conditions, the smooth core, the D²-test, gradings, KO signs, opposite action, Clifford volume element","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"products, subspaces and quotients of 3.1; F-space open mapping and closed graph theorems; smooth Serre-Swan; 3.4-3.7","state":"partial"},{"id":"Layer 4","remaining":"density of finite rank and trace-class interpolation in 4.1; quasicentral modulus, Voiculescu formula, Cesaro trace, local estimate","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"237cf00f5ad2b245e50a20068b9d39a0a683a911b1ad22af4bee0a46a936b729","roadmap":"SpectralManifolds","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: SpectralManifolds

This file documents the status of the SpectralManifolds roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap's summits have not been reached: Connes' reconstruction theorem, the recovery of metric and volume, and the Spinᶜ and Spin dictionaries are all open. The groundwork has started in three places. Spectral triples have isomorphisms, countable seminorm families have their invariant metric, and the Lorentz ideal `L^(p,1)` exists. Every other section has nothing reported yet.

### Named results

- **The completeness criterion for countably many seminorms**. A uniform additive group whose topology comes from a countable seminorm family is complete exactly when every sequence that is Cauchy for each seminorm converges ([`WithSeminorms.completeSpace_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/LocallyConvex/WithSeminorms.html#WithSeminorms.completeSpace_iff)).
- **`L^(1,1)` is the trace class**. At `p = 1` the Lorentz family is the trace-class family, with the same gauge ([`OperatorIdealFamily.lorentz_one`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/Lorentz.html#TauCeti.OperatorIdealFamily.lorentz_one)).
- **Inclusion of Lorentz ideals**. For `1 ≤ p ≤ q`, every operator in `L^(p,1)` lies in `L^(q,1)`, because the gauges decrease in the exponent ([`finiteSubmodule_lorentz_le_of_le`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/Lorentz.html#TauCeti.OperatorIdealFamily.finiteSubmodule_lorentz_le_of_le)).
- **The finite-rank Lorentz estimate**. A bounded map of rank at most `r` has `‖T‖_(p,1) ≤ p r^(1/p) ‖T‖`, which is the roadmap's estimate with `C_p = p` ([`gauge_lorentz_le_of_rank_le`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/Lorentz.html#TauCeti.OperatorIdealFamily.gauge_lorentz_le_of_rank_le)).
- **Isomorphism invariance of the Dirac spectrum**. Isomorphic spectral triples have the same Dirac spectrum ([`SpectralTriple.Iso.spectrum_operator`](https://taucetiproject.org/docs/TauCeti/NoncommutativeGeometry/SpectralTriple/Iso.html#TauCeti.SpectralTriple.Iso.spectrum_operator)).

### Notable definitions and infrastructure

- **Isomorphisms of spectral triples**: a unital `*`-algebra isomorphism together with a unitary that intertwines the representations and the Dirac operators as partial operators, so domains are carried to domains ([`SpectralTriple.Iso`](https://taucetiproject.org/docs/TauCeti/NoncommutativeGeometry/SpectralTriple/Iso.html#TauCeti.SpectralTriple.Iso)). There is a graded version for even triples ([`EvenSpectralTriple.Iso`](https://taucetiproject.org/docs/TauCeti/NoncommutativeGeometry/SpectralTriple/Iso.html#TauCeti.EvenSpectralTriple.Iso)). Isomorphisms are characterised as the pairs for which unitary transport agrees with pullback, and they give the groupoid that later conditions must transport along.
- **The Fréchet metric**: the norm `Σ 2^(−n) min(1, p_n x)` of a countable seminorm family, installed so that its uniformity is definitionally the given one ([`WithSeminorms.toNormedAddCommGroup`](https://taucetiproject.org/docs/TauCeti/Analysis/LocallyConvex/SeminormMetric.html#WithSeminorms.toNormedAddCommGroup)). The smooth core `H∞` and the F-space theorems will use this metric.
- **Weighted symmetric gauges**: `a ↦ Σ w_j a*_j` for an antitone weight, with complete operator ideals and monotonicity in the weight ([`SymmetricGauge.weightedGauge`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/SymmetricGauge/Weighted.html#TauCeti.SymmetricGauge.weightedGauge)). The Lorentz ideal is the case `w_j = (j + 1)^(1/p − 1)`.

### Roadmap coverage

Three layers are partial.

- **Layer 1.** §1.1 is done for plain and graded triples. Isomorphisms of real triples and the transport of the Layer 1–2 conditions along isomorphisms do not appear among the reported declarations. §§1.2–1.7 are untouched.
- **Layer 3.** §3.1 has its metric and its completeness criterion. The finite products, closed subspaces, graph domains and quotients of §3.1 are still missing, and so is everything from §3.2 on, including the open mapping and closed graph theorems that `Suggested.lean` states.
- **Layer 4.** Most of §4.1 is done. Its remaining items are density of finite-rank operators and the trace-class interpolation estimate. §§4.2–4.5 (the quasicentral modulus, Voiculescu's formula, the logarithmic Cesàro trace and the local estimate) are untouched.

Nothing has been reported for Layers 2 and 5–11. The roadmap's acceptance file says that several of their headline statements cannot yet be stated against the pinned libraries.

## The frontier

- **The F-space open mapping and closed graph theorems** (§3.2): both are stated with `sorry` in the acceptance file. The README's route is Baire category with Tau Ceti's existing Baire step, plus successive small lifts. The new invariant metric is the natural setting for this route.
- **The rest of §3.1**: seminorm families and topology comparisons for finite products, closed subspaces, complete graph domains and quotients by closed subspaces. These are needed for the Fréchet topologies of §§3.5–3.6.
- **Finishing `L^(p,1)` and the quasicentral modulus** (§§4.1–4.2): density of finite-rank operators, the estimate `‖T‖_(p,1) ≤ C_p ‖T‖₁^(1/p) ‖T‖^(1−1/p)`, and Voiculescu's modulus `k_(p,1)` as a liminf along finite-rank positive contractions. Voiculescu's formula (§4.3) also needs a joint spectral measure with a multiplicity function, which the acceptance file reports missing.
- **Completing Layer 1**: isomorphisms of real triples, and transport of regularity, parity and real structure along isomorphisms. After that come the smooth core `H∞` and the `D²`-test. These need NoncommutativeGeometry N5's functional calculus of `D`, which the acceptance file lists as absent at its pin.
- **The reconstruction theorem** (§6.7): it is not yet statable. Per the acceptance file, it lacks `|D|`, the derivation `δ`, regularity and a linear Dixmier trace.
