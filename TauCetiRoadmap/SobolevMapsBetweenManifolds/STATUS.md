<!--tauceti-status:v1 {"roadmap":"SobolevMapsBetweenManifolds","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772","ts":"2026-12-13T22:06:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"§2.3 local mollification, §2.4 Morrey estimates, and the scalar truncation facts of §2.6","state":"partial"},{"id":"Layer 3","remaining":"chart independence of derivative-family measurability, bundle-valued families, gluing density measures from chart densities","state":"partial"},{"id":"Layer 4","remaining":"the converse of §4.4, §4.5–§4.6 restriction and chain rules for maps, colocal theory §4.7–§4.8, and the |t| and zero-family checks of §4.3","state":"partial"},{"id":"Layer 5","remaining":"the norm ‖Df‖ and §5.2–§5.4; only the tangent-norm definition of §5.1 has landed","state":"partial"},{"id":"Layer 6","remaining":"§6.2 the Jacobian J_f of a Sobolev map with its chart formula, and §6.3 |J_f| ≤ ‖Df‖ⁿ with local integrability","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"006a65e718501d1fdbb3584abb8e3f987857f10f6957834a078b3828b3986f56","roadmap":"SobolevMapsBetweenManifolds","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772"}-->
# Status: SobolevMapsBetweenManifolds

This file documents the status of the SobolevMapsBetweenManifolds roadmap up until `ef762a2` (2026-12-13T22:06:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. Layers 2, 3 and 4 are well advanced but partial. Sobolev maps between manifolds are defined independently of charts and now carry a weak differential that exists and is unique almost everywhere. Their restriction and chain rules are still missing. Layers 5 and 6 have only their linear-algebra or definitional starts, and Layers 7–11 have not begun.

### Named results

- **Existence and uniqueness of the weak differential of a Sobolev map**: every member of `W^{1,p}_loc(M, N)` on a second-countable source has a weak differential `Df(x) : T_xM → T_{f(x)}N` ([`TauCeti.IsSobolevMap.exists_hasWeakMFDerivMap`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/Map/WeakDifferential.html#TauCeti.IsSobolevMap.exists_hasWeakMFDerivMap)). Two weak differentials of a continuous map agree almost everywhere, even with boundary ([`TauCeti.HasWeakMFDerivMap.ae_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/Map/WeakDifferential.html#TauCeti.HasWeakMFDerivMap.ae_eq)). The function-level analogue for `W^{1,p}_loc(M; F)` was proved earlier.
- **Chart independence of Sobolev maps**: a continuous map is in `W^{1,p}_loc(M, N)` exactly when its representatives in all pairs of charts of the `C¹` maximal atlases are in the Euclidean class ([`TauCeti.isSobolevMap_iff_forall_mem_maximalAtlas`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/Map/Atlas.html#TauCeti.isSobolevMap_iff_forall_mem_maximalAtlas)). The weak differential is chart-independent in the same sense.
- **The chain rules of the local class**: postcomposing a continuous member of `W^{1,p}_loc(Ω; F)` with a map that is `C¹` near its image keeps it in the class, with no bound on the derivative ([`TauCeti.MemW1pLoc.contDiffOn_comp`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Local/FirstOrder/ChainRule.html#TauCeti.MemW1pLoc.contDiffOn_comp)).
- **Rademacher's theorem in the local class**: a locally Lipschitz map between finite-dimensional spaces lies in `W^{1,p}_loc(Ω)` for every `p` ([`LocallyLipschitzOn.memW1pLoc`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Local/FirstOrder.html#LocallyLipschitzOn.memW1pLoc)).
- **Hadamard's inequality**: the oriented Jacobian of a linear map between oriented `n`-dimensional inner product spaces satisfies `|J(A)| ≤ ‖A‖ⁿ`, with equality exactly for zero or conformal `A` ([`Orientation.abs_orientedJacobian_le`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/OrientedJacobian.html#Orientation.abs_orientedJacobian_le)).

### Notable definitions and infrastructure

- **The local Euclidean classes** [`TauCeti.MemLpLoc`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/MemLpLoc.html#TauCeti.MemLpLoc) and [`TauCeti.MemW1pLoc`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Local/FirstOrder.html#TauCeti.MemW1pLoc). They are sheaves and do not depend on the Haar measure, and every manifold definition is read through them in charts.
- **Sobolev maps and their weak differential** ([`TauCeti.IsSobolevMap`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/Map.html#TauCeti.IsSobolevMap), [`TauCeti.HasWeakMFDerivMap`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/Map/WeakDifferential.html#TauCeti.HasWeakMFDerivMap)). A map is in the class exactly when it is continuous and has a weak differential with locally `Lᵖ` chart expressions. `C¹` maps have `mfderiv` as weak differential, and for normed targets everything reduces to the function class. This is the input for `‖Df‖`, the Jacobian and every later layer.
- **Metric-free measure theory on a manifold**: the chartwise [almost-everywhere filter](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Measure/AE.html#TauCeti.Manifold.ae) agrees with Riemannian volume and with every positive density measure. Submersions pull back null sets and locally `Lᵖ` functions.

### Roadmap coverage

- **Done:** Layer 1, with its checks.
- **Layer 2 (partial).** Done: the chain rules, change of variables, submersion pullback and locality on equality sets. Missing: local mollification (§2.3), the Banach-valued Morrey estimates (§2.4) and the scalar truncation facts of §2.6.
- **Layer 3 (partial).** Done: the almost-everywhere filter, density measures, local `Lᵖ`, chart almost-everywhere measurability and null sets under `C¹` maps. The predicate for derivative-family measurability is defined, and weak differentials satisfy it. Not established here: chart independence of that predicate, bundle-valued families, and gluing a density measure from prescribed chart densities.
- **Layer 4 (partial).** Done: §4.1 (existence assumes a second-countable boundaryless source), §4.2, and §4.3 apart from its `|t|` and zero-family checks. In §4.4, `C¹` maps are members with `mfderiv` as weak differential, but the converse is missing. Missing: restriction, locality and chain rules for maps (§4.5–§4.6), and the colocal theory (§4.7–§4.8).
- **Layer 5 (partial)** has only §5.1's tangent-norm definition. **Layer 6 (partial)** has only §6.1.
- **Untouched:** Layers 7–11.

## The frontier

- **Restriction, locality and chain rules for maps (§4.5–§4.6)**: now that §4.3 has landed, nothing blocks these. They should follow chartwise from §2.1(a), §2.5 and the new chart-change lemmas. A [weak chain rule for postcomposition](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/LocalMap/WeakDeriv/Calculus.html#TauCeti.HasWeakMFDerivOnGroupoid.contMDiffOn_comp) exists for an older, groupoid-level weak differential, but it has not been transferred to the new predicate.
- **The norm `‖Df‖` and the Jacobian `J_f` (§5.1–§5.2, §6.2–§6.3)**: the tangent norms, the linear oriented Jacobian and now the weak differential are all available, so the definitions and Hadamard's inequality for Sobolev maps can start.
- **The converse of §4.4 and the §4.3 checks**: a member whose weak differential is almost everywhere a family with continuous chart expressions should be `C¹`. The `|t|` and zero-family checks are not in the tree.
- **Local mollification and Morrey (§2.3–§2.4)**: smooth `W^{1,p}_loc` members with convergence on relatively compact subdomains, then Hölder representatives for `p > n`. Layer 10 depends on both.
- **The colocal theory (§4.7–§4.8)**: needs the §2.6 truncation facts and chart independence of derivative-family measurability (§3.2), neither of which has landed.
