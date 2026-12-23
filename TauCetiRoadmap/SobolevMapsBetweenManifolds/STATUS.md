<!--tauceti-status:v1 {"roadmap":"SobolevMapsBetweenManifolds","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"§2.3 local mollification, §2.4 n-dimensional Banach-valued Morrey for MemW1pLoc, and the scalar truncation facts of §2.6","state":"partial"},{"id":"Layer 3","remaining":"chart independence of derivative-family measurability, bundle-valued families, gluing density measures from chart densities","state":"partial"},{"id":"Layer 4","remaining":"converse of §4.4, §4.5 restriction and locality, §4.6(c) products, colocal theory §4.7–§4.8, the |t| and zero-family checks","state":"partial"},{"id":"Layer 5","remaining":"§5.3 comparison under changes of tangent norms and densities, and the intrinsic energy classes of §5.4","state":"partial"},{"id":"Layer 6","remaining":"§6.2 the Jacobian J_f with chart formula beyond the flat Euclidean case, and §6.3 |J_f| ≤ ‖Df‖ⁿ with integrability","state":"partial"},{"id":"Layer 7","remaining":"§7.2 comparison of the classes on surfaces (only weak differentials are compared) and the §7.3 carrier on compact manifolds","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"006a65e718501d1fdbb3584abb8e3f987857f10f6957834a078b3828b3986f56","roadmap":"SobolevMapsBetweenManifolds","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: SobolevMapsBetweenManifolds

This file documents the status of the SobolevMapsBetweenManifolds roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. Sobolev maps between manifolds are defined independently of charts, with a weak differential, chain rules, and the norm `‖Df‖` with its `Lᵖ` characterization. Layers 2–7 are all partial: restriction, products, the colocal theory, the Jacobian of a map and the norm comparisons are still missing. Layers 8–11 have not begun.

### Named results

- **The `Lᵖ` characterization of Sobolev maps** — a continuous map with a weak differential lies in `W^{1,p}_loc(M, N)` exactly when `‖Df‖` is locally `Lᵖ` ([`TauCeti.isSobolevMap_iff_memLpLocM_mfderivNorm`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/Map/Norm.html#TauCeti.isSobolevMap_iff_memLpLocM_mfderivNorm)).
- **The chain rules for Sobolev maps** — postcomposing with a `C¹` map, or precomposing with a `C¹` submersion, stays in the class, with the expected weak differential and no bound on the derivatives ([`TauCeti.IsSobolevMap.contMDiff_comp`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/Map/ChainRule.html#TauCeti.IsSobolevMap.contMDiff_comp), [`TauCeti.IsSobolevMap.comp_isSubmersion`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/Map/Submersion.html#TauCeti.IsSobolevMap.comp_isSubmersion)).
- **Existence and uniqueness of the weak differential** — every member on a second-countable source has a weak differential `Df(x) : T_xM → T_{f(x)}N` ([`TauCeti.IsSobolevMap.exists_hasWeakMFDerivMap`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/Map/WeakDifferential.html#TauCeti.IsSobolevMap.exists_hasWeakMFDerivMap)), and two weak differentials agree almost everywhere, even with boundary ([`TauCeti.HasWeakMFDerivMap.ae_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/Map/WeakDifferential.html#TauCeti.HasWeakMFDerivMap.ae_eq)).
- **Chart independence of Sobolev maps** — the class can be tested in any pair of charts of the `C¹` maximal atlases ([`TauCeti.isSobolevMap_iff_forall_mem_maximalAtlas`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/Map/Atlas.html#TauCeti.isSobolevMap_iff_forall_mem_maximalAtlas)).
- **Hadamard's inequality** — the oriented Jacobian of a linear map between oriented `n`-dimensional inner product spaces satisfies `|J(A)| ≤ ‖A‖ⁿ` ([`Orientation.abs_orientedJacobian_le`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/OrientedJacobian.html#Orientation.abs_orientedJacobian_le)).

### Notable definitions and infrastructure

- **The local Euclidean class** [`TauCeti.MemW1pLoc`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Local/FirstOrder.html#TauCeti.MemW1pLoc). It is a sheaf, does not depend on the Haar measure, and every manifold definition reads through it in charts.
- **Sobolev maps and their weak differential** ([`TauCeti.IsSobolevMap`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/Map.html#TauCeti.IsSobolevMap), [`TauCeti.HasWeakMFDerivMap`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/Map/WeakDifferential.html#TauCeti.HasWeakMFDerivMap)). Every later layer takes these as input.
- **The norm of a differential** [`TauCeti.mfderivNorm`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/MFDeriv/Norm.html#TauCeti.mfderivNorm) is the pointwise operator norm for arbitrary compatible tangent norms. It is built on an [operator norm for pairs of seminorms](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/Seminorm/OpNorm.html#Seminorm.opNorm), which already carries the comparison bounds that §5.3 will need.

### Roadmap coverage

- **Done:** Layer 1.
- **Layer 2 (partial).** The chain rules, change of variables, submersion pullback and locality on equality sets are done. Still missing: mollification (§2.3), the `n`-dimensional Banach-valued Morrey estimates for `MemW1pLoc` (§2.4; the tree has a Morrey theorem only for a separate planar class), and the truncation facts of §2.6.
- **Layer 3 (partial).** Done: the almost-everywhere filter, density measures, local `Lᵖ` and null sets under `C¹` maps. Missing: chart independence of derivative-family measurability, bundle-valued families, and gluing density measures from chart densities.
- **Layer 4 (partial).** Done: §4.1–§4.3, the forward half of §4.4, and §4.6(a)–(b). Missing: the converse of §4.4, §4.5, products (§4.6(c)), the colocal theory (§4.7–§4.8), and the `|t|` and zero-family checks of §4.3.
- **Layer 5 (partial).** §5.1 and §5.2 are done, including [monotonicity in `p`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/Map.html#TauCeti.IsSobolevMap.mono_exponent). §5.3 and §5.4 are missing.
- **Layer 6 (partial).** §6.1 is done. For §6.2 the tree has only the flat Euclidean case, [`J(Df) = det Du` almost everywhere](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/Map/Euclidean.html#TauCeti.HasWeakMFDerivMap.ae_orientedJacobian_eq_det). There is no Jacobian `J_f` with its chart formula, and §6.3 has not started.
- **Layer 7 (partial).** The earlier report called this layer untouched, but the tree holds most of §7.1. Sobolev maps of a Euclidean domain are [the continuous maps whose weak derivative is locally `Lᵖ`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/Map/Euclidean.html#TauCeti.isSobolevMap_opens_iff), with `Df = Du` and `‖Df‖ = ‖Du‖`, and the max-norm check is proved. For §7.2, only the weak differentials have been compared, on Riemann surfaces ([`TauCeti.hasWeakMFDeriv_iff_hasWeakMFDerivMap`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/LocalMap/WeakDeriv/Calculus.html#TauCeti.hasWeakMFDeriv_iff_hasWeakMFDerivMap)). §7.3 is missing.
- **Untouched:** Layers 8–11.

## The frontier

- **Restriction, locality and products (§4.5, §4.6(c))**: these should follow chartwise from the chain rules that now exist. The function-level restriction and sheaf lemmas for `W^{1,p}_loc(M; F)` are already in place.
- **The Jacobian of a Sobolev map (§6.2–§6.3)**: `J_f(x) = J(Df(x))` still needs a definition, its chart formula and the change-of-metric rule. With `‖Df‖` and the `Lᵖ` characterization in place, `|J_f| ≤ ‖Df‖ⁿ` and local integrability for `p ≥ n` should follow from linear Hadamard.
- **Comparable tangent norms and densities (§5.3)**: the linear-algebra comparison of operator norms and the rescaling lemmas for `‖Df‖` exist. The manifold statement, with compact-set comparison constants and density factors, does not.
- **The converse of §4.4 and the §4.3 checks**: a member whose weak differential agrees almost everywhere with a family with continuous chart expressions should be `C¹`.
- **Mollification and Morrey (§2.3–§2.4)**, then the colocal theory (§4.7–§4.8). The colocal theory also needs the §2.6 truncation facts and chart independence of derivative-family measurability (§3.2). Layers 7.3 and 10 depend on mollification.
