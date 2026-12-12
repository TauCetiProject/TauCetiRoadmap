<!--tauceti-status:v1 {"roadmap":"SobolevMapsBetweenManifolds","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871","ts":"2026-12-06T19:17:05Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"§2.3 mollification, §2.4 Morrey estimates, the bounded-derivative chain rule §2.1(b), §2.6 beyond real-line sources","state":"partial"},{"id":"Layer 3","remaining":"null images under equal-dimension C¹ maps, chart independence of derivative-family measurability, bundle-valued families, gluing density measures","state":"partial"},{"id":"Layer 4","remaining":"chart independence of IsSobolevMap, the weak differential of a map (§4.3), restriction and chain rules for maps, colocal theory §4.7–§4.8","state":"partial"},{"id":"Layer 5","remaining":"the norm ‖Df‖ and §5.2–§5.4; only the tangent-norm definition of §5.1 has landed","state":"partial"},{"id":"Layer 6","remaining":"§6.2 the Jacobian J_f of a Sobolev map with its chart formula, and §6.3 |J_f| ≤ ‖Df‖ⁿ with local integrability","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"5beda4553b4d9941349b995a5492c7f5829e549f95204e3581f5284ef2dc4cef","roadmap":"SobolevMapsBetweenManifolds","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871"}-->
# Status: SobolevMapsBetweenManifolds

This file documents the status of the SobolevMapsBetweenManifolds roadmap up until `c1b405a` (2026-12-06T19:17:05Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. Layers 2, 3 and 4 are each well underway but partial. Sobolev functions on a manifold and their weak differential now exist, Sobolev maps between manifolds are defined, and the weak differential of a map is still missing. Layers 5 and 6 have only their linear-algebra or definitional starts, and Layers 7–11 have not begun.

### Named results

- **Rademacher's theorem in the local class**: a map that is locally Lipschitz on `Ω`, between finite-dimensional spaces, lies in `W^{1,p}_loc(Ω)` for every `p` ([`LocallyLipschitzOn.memW1pLoc`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Local/FirstOrder.html#LocallyLipschitzOn.memW1pLoc)).
- **The chain rule for continuous members**: if `u` is continuous and in `W^{1,p}_loc(Ω; F)`, and `g` is `C¹` near `u(Ω)`, then `g ∘ u` is in the class, with no bound on `dg` ([`TauCeti.MemW1pLoc.contDiffOn_comp`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Local/FirstOrder/ChainRule.html#TauCeti.MemW1pLoc.contDiffOn_comp)).
- **Pullback along submersions**: precomposing with a `C¹` map of surjective derivative preserves `W^{1,p}_loc` ([`TauCeti.MemW1pLoc.comp_contDiffOn_of_surjective_fderiv`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Local/FirstOrder/Submersion.html#TauCeti.MemW1pLoc.comp_contDiffOn_of_surjective_fderiv)). On manifolds, submersions also pull back null sets and [locally `Lᵖ` functions](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Measure/MemLpLoc/Submersion.html#TauCeti.MemLpLocM.comp_isSubmersion).
- **Existence and uniqueness of the weak differential**: every member of `W^{1,p}_loc(M; F)` on a second-countable manifold without boundary has a weak differential `du(x) : T_xM → F` ([`TauCeti.MemW1pLocM.exists_hasWeakMFDerivFun`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/WeakDifferential/Atlas.html#TauCeti.MemW1pLocM.exists_hasWeakMFDerivFun)). Any two weak differentials agree almost everywhere, even when the manifold has a boundary ([`TauCeti.HasWeakMFDerivFun.ae_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/WeakDifferential.html#TauCeti.HasWeakMFDerivFun.ae_eq)).
- **Hadamard's inequality**: the oriented Jacobian of a linear map between oriented `n`-dimensional inner product spaces satisfies `|J(A)| ≤ ‖A‖ⁿ`, with equality exactly for zero or conformal `A` ([`Orientation.abs_orientedJacobian_le`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/OrientedJacobian.html#Orientation.abs_orientedJacobian_le)).

### Notable definitions and infrastructure

- **The local Euclidean classes** [`TauCeti.MemLpLoc`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/MemLpLoc.html#TauCeti.MemLpLoc) and [`TauCeti.MemW1pLoc`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Local/FirstOrder.html#TauCeti.MemW1pLoc). They form sheaves, do not depend on the Haar measure, and are the chart-level classes through which every manifold definition is read.
- **Sobolev functions and maps on manifolds** ([`TauCeti.MemW1pLocM`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/FirstOrder.html#TauCeti.MemW1pLocM), [`TauCeti.IsSobolevMap`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/Map.html#TauCeti.IsSobolevMap)). The function class does not depend on the atlas, is local on open covers, and contains every `C¹` function. The map class asks for continuity and Euclidean membership of the chart representatives, and contains every `C¹` map. These are the carriers for `‖Df‖`, the Jacobian and every later layer.
- **Metric-free measure theory on a manifold**: the chartwise [almost-everywhere filter](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Measure/AE.html#TauCeti.Manifold.ae), which [agrees with Riemannian volume](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/VolumeDensity/Null.html#TauCeti.ae_riemannianVolume) for every continuous metric. It also includes positive density measures and [chart almost-everywhere measurability](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Measure/AEMeasurableMap.html#TauCeti.IsChartAEMeasurableMap). On a Lindelöf manifold, that measurability is ordinary almost-everywhere measurability for any such measure.

### Roadmap coverage

- **Done:** Layer 1, with its checks.
- **Layer 2 (partial).** Done: changes of variables (§2.2), submersion pullback with its derivative formula (§2.5), the continuous chain rule (§2.1(a)) and its counterexample check. Missing: mollification (§2.3), the Morrey estimates (§2.4) and the bounded-derivative chain rule (§2.1(b)). Locality on equality sets (§2.6) is proved only for real-line sources.
- **Layer 3 (partial).** Done: the almost-everywhere filter, density measures, local `Lᵖ`, chart almost-everywhere measurability, null preimages and `Lᵖ_loc` pullback under submersions, and the real-line and circle checks. A chart-measurability predicate for derivative families is defined. Not established here: its chart independence, bundle-valued families, null images under equal-dimension `C¹` maps, and gluing density measures from chart densities.
- **Layer 4 (partial).** §4.1 is essentially done, though existence of the weak differential assumes a second-countable boundaryless source. §4.2 has the definition with constants, the identity and `C¹` maps, but not chart independence. Restriction to open sets is proved for functions only. §4.3 and §4.6–§4.8 are untouched.
- **Layer 5 (partial)** has only §5.1's tangent-norm definition. **Layer 6 (partial)** has only §6.1.
- **Untouched:** Layers 7–11.

## The frontier

- **The weak differential of a Sobolev map (§4.2–§4.3)**: prove chart independence of `IsSobolevMap`, then define `HasWeakMFDeriv` with existence, uniqueness and chart measurability. The continuous chain rule, the function-valued weak differential and the derivative-family measurability predicate are all in place.
- **Restriction, locality and chain rules for maps (§4.5–§4.6)**: these are proved only for functions so far. The submersion and `C¹` postcomposition rules should follow chartwise from §2.1(a), §2.5 and the new manifold `Lᵖ_loc` pullback.
- **Local mollification (§2.3)**: smooth `W^{1,p}_loc` members with convergence on relatively compact subdomains. The Morrey estimates of §2.4 and the bounded-derivative chain rule of §2.1(b) depend on it.
- **The rest of Layer 3**: still needed are null images under equal-dimension `C¹` maps, chart independence of derivative-family measurability, bundle-valued measurability and gluing of density measures.
- **The norm `‖Df‖` and the Jacobian `J_f` (§5.1–§5.2, §6.2–§6.3)**: the tangent norms and the linear oriented Jacobian are ready. Both are blocked on §4.3.
