<!--tauceti-status:v1 {"roadmap":"SobolevMapsBetweenManifolds","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f","ts":"2026-12-13T02:42:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"§2.3 local mollification, §2.4 Morrey estimates, and the scalar truncation facts of §2.6","state":"partial"},{"id":"Layer 3","remaining":"chart independence of derivative-family measurability, bundle-valued families, gluing density measures from chart densities","state":"partial"},{"id":"Layer 4","remaining":"§4.3 weak differential of a map, the converse of §4.4, §4.5–§4.6 restriction and chain rules for maps, colocal theory §4.7–§4.8","state":"partial"},{"id":"Layer 5","remaining":"the norm ‖Df‖ and §5.2–§5.4; only the tangent-norm definition of §5.1 has landed","state":"partial"},{"id":"Layer 6","remaining":"§6.2 the Jacobian J_f of a Sobolev map with its chart formula, and §6.3 |J_f| ≤ ‖Df‖ⁿ with local integrability","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"9579e4fd04ba525bf1e4674a0c53d05f4d777cb4ec06af6f6dbb9f28c279c6ad","roadmap":"SobolevMapsBetweenManifolds","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f"}-->
# Status: SobolevMapsBetweenManifolds

This file documents the status of the SobolevMapsBetweenManifolds roadmap up until `7b8485a` (2026-12-13T02:42:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. Layers 2, 3 and 4 are well advanced but partial. Sobolev functions on a manifold have their weak differential, and Sobolev maps between manifolds are defined independently of charts. The weak differential of a map is still missing. Layers 5 and 6 have only their linear-algebra or definitional starts, and Layers 7–11 have not begun.

### Named results

- **Chart independence of Sobolev maps**: a continuous map is in `W^{1,p}_loc(M, N)` exactly when its representatives in all pairs of charts of the `C¹` maximal atlases are in the Euclidean class. Any covering families of charts are enough to test this ([`TauCeti.isSobolevMap_iff_forall_mem_maximalAtlas`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/Map/Atlas.html#TauCeti.isSobolevMap_iff_forall_mem_maximalAtlas)).
- **The chain rules of the local class**: postcomposing a continuous member of `W^{1,p}_loc(Ω; F)` with a map that is `C¹` near its image keeps it in the class, with no bound on the derivative ([`TauCeti.MemW1pLoc.contDiffOn_comp`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Local/FirstOrder/ChainRule.html#TauCeti.MemW1pLoc.contDiffOn_comp)). For a globally `C¹` outer map with bounded derivative, continuity of the inner map is not needed ([`TauCeti.MemW1pLoc.contDiff_comp_of_bounded_fderiv`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Local/FirstOrder/ChainRule.html#TauCeti.MemW1pLoc.contDiff_comp_of_bounded_fderiv)).
- **Existence and uniqueness of the weak differential**: every member of `W^{1,p}_loc(M; F)` on a second-countable manifold without boundary has a weak differential `du(x) : T_xM → F` ([`TauCeti.MemW1pLocM.exists_hasWeakMFDerivFun`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/WeakDifferential/Atlas.html#TauCeti.MemW1pLocM.exists_hasWeakMFDerivFun)). It is unique almost everywhere even with boundary ([`TauCeti.HasWeakMFDerivFun.ae_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/WeakDifferential.html#TauCeti.HasWeakMFDerivFun.ae_eq)).
- **Rademacher's theorem in the local class**: a locally Lipschitz map between finite-dimensional spaces lies in `W^{1,p}_loc(Ω)` for every `p` ([`LocallyLipschitzOn.memW1pLoc`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Local/FirstOrder.html#LocallyLipschitzOn.memW1pLoc)).
- **Hadamard's inequality**: the oriented Jacobian of a linear map between oriented `n`-dimensional inner product spaces satisfies `|J(A)| ≤ ‖A‖ⁿ`, with equality exactly for zero or conformal `A` ([`Orientation.abs_orientedJacobian_le`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/OrientedJacobian.html#Orientation.abs_orientedJacobian_le)).

### Notable definitions and infrastructure

- **The local Euclidean classes** [`TauCeti.MemLpLoc`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/MemLpLoc.html#TauCeti.MemLpLoc) and [`TauCeti.MemW1pLoc`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Local/FirstOrder.html#TauCeti.MemW1pLoc). They are sheaves and do not depend on the Haar measure, and every manifold definition is read through them in charts.
- **Sobolev functions and maps on manifolds** ([`TauCeti.MemW1pLocM`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/FirstOrder.html#TauCeti.MemW1pLocM), [`TauCeti.IsSobolevMap`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/Map.html#TauCeti.IsSobolevMap)). Both are atlas-independent and contain the `C¹` functions and maps. For normed targets the map class is the function class plus continuity. They carry `‖Df‖`, the Jacobian and every later layer.
- **Metric-free measure theory on a manifold**: the chartwise [almost-everywhere filter](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Measure/AE.html#TauCeti.Manifold.ae) agrees with Riemannian volume and with every positive density measure. [Differentiable maps preserve null sets](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Measure/Differentiable.html#TauCeti.IsNullSet.image_of_mdifferentiableOn) for a Lindelöf source whose dimension is at most the target's. Submersions pull back null sets and locally `Lᵖ` functions.

### Roadmap coverage

- **Done:** Layer 1, with its checks.
- **Layer 2 (partial).** Done: the chain rules §2.1(a)–(b), change of variables (§2.2), submersion pullback (§2.5) and locality on equality sets (§2.6) for weak Fréchet derivatives. Missing: local mollification (§2.3), the Morrey estimates (§2.4) and the scalar truncation facts of §2.6.
- **Layer 3 (partial).** Done: the almost-everywhere filter, density measures, local `Lᵖ`, chart almost-everywhere measurability and null sets under `C¹` maps (§3.3). The predicate for derivative-family measurability is defined. Not established here: chart independence of that predicate, bundle-valued families, and gluing a density measure from prescribed chart densities. Smooth positive densities are known to exist.
- **Layer 4 (partial).** Done: §4.1 (existence assumes a second-countable boundaryless source) and §4.2. In §4.4, `C¹` maps are members, but the converse is missing. Missing: the weak differential of a map (§4.3), restriction, locality and chain rules for maps (§4.5–§4.6), and the colocal theory (§4.7–§4.8).
- **Layer 5 (partial)** has only §5.1's tangent-norm definition. **Layer 6 (partial)** has only §6.1.
- **Untouched:** Layers 7–11.

## The frontier

- **The weak differential of a Sobolev map (§4.3)**: define `HasWeakMFDeriv` for general sources and prove existence, uniqueness and chart measurability. With chart independence of the map class now proved, the inputs are in place. Tau Ceti has a [weak differential for maps from Riemann surfaces](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/LocalMap/WeakDeriv/Basic.html#TauCeti.HasWeakMFDeriv), but it is not the predicate §4.3 asks for.
- **Restriction, locality and chain rules for maps (§4.5–§4.6)**: so far these are proved only for functions. They should follow chartwise from §2.1(a), §2.5 and the manifold pullback results, once §4.3 exists.
- **Local mollification and Morrey (§2.3–§2.4)**: smooth `W^{1,p}_loc` members with convergence on relatively compact subdomains, then Hölder representatives for `p > n`. Layer 10 depends on both.
- **The colocal theory (§4.7–§4.8)**: needs the §2.6 truncation facts and chart independence of derivative-family measurability (§3.2), neither of which has landed.
- **The norm `‖Df‖` and the Jacobian `J_f` (§5.1–§5.2, §6.2–§6.3)**: the tangent norms and the linear oriented Jacobian are ready. Both are blocked on §4.3.
