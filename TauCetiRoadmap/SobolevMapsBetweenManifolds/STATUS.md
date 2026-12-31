<!--tauceti-status:v1 {"roadmap":"SobolevMapsBetweenManifolds","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b","ts":"2026-12-25T16:43:08Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"chart independence of derivative-family measurability, bundle-valued families, gluing density measures from chart densities","state":"partial"},{"id":"Layer 4","remaining":"converse of §4.4, colocal theory §4.7–§4.8, the |t| and zero-family checks of §4.3","state":"partial"},{"id":"Layer 5","remaining":"the intrinsic energy classes of §5.4","state":"partial"},{"id":"Layer 6","remaining":"§6.2 the Jacobian J_f with chart formula beyond the flat Euclidean case, and §6.3 |J_f| ≤ ‖Df‖ⁿ with integrability","state":"partial"},{"id":"Layer 7","remaining":"§7.2 comparison of the classes on surfaces (only weak differentials are compared) and the §7.3 carrier on compact manifolds","state":"partial"},{"id":"Layer 8","remaining":"the §8.1 volume-form identity (needs §6.2), the weak exterior derivative on a manifold §8.2, and §8.3","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"006a65e718501d1fdbb3584abb8e3f987857f10f6957834a078b3828b3986f56","roadmap":"SobolevMapsBetweenManifolds","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b"}-->
# Status: SobolevMapsBetweenManifolds

This file documents the status of the SobolevMapsBetweenManifolds roadmap up until `f4d86a5` (2026-12-25T16:43:08Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2, the Euclidean foundation, are done. Mollification, Morrey and truncation now complete Layer 2. Sobolev maps between manifolds have a weak differential, chain rules, restriction and products, the norm `‖Df‖` with norm-independent `Lᵖ` theory, and pullback of forms. Layers 3–8 are partial. The colocal theory, the Jacobian of a map and the weak exterior derivative on a manifold are still missing, and Layers 9–11 have not begun.

### Named results

- **The `Lᵖ` characterization of Sobolev maps**: a continuous map with a weak differential lies in `W^{1,p}_loc(M, N)` exactly when `‖Df‖` is locally `Lᵖ` ([`TauCeti.isSobolevMap_iff_memLpLocM_mfderivNorm`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/Map/Norm.html#TauCeti.isSobolevMap_iff_memLpLocM_mfderivNorm)). That condition [does not depend on the tangent norms or the density](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/MFDeriv/Norm/Comparison.html#TauCeti.memLpLocM_mfderivNorm_iff).
- **The chain rules for Sobolev maps**: postcomposing with a `C¹` map, or precomposing with a `C¹` submersion, keeps a map in the class and gives the expected weak differential. Neither needs a bound on the derivatives ([`TauCeti.IsSobolevMap.contMDiff_comp`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/Map/ChainRule.html#TauCeti.IsSobolevMap.contMDiff_comp), [`TauCeti.IsSobolevMap.comp_isSubmersion`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/Map/Submersion.html#TauCeti.IsSobolevMap.comp_isSubmersion)).
- **Morrey's embedding for the Banach-valued local class**: for `p` above the source dimension, a member of `W^{1,p}_loc(Ω; F)` has a continuous representative ([`TauCeti.MemW1pLoc.exists_continuousOn_ae_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Local/FirstOrder/Morrey.html#TauCeti.MemW1pLoc.exists_continuousOn_ae_eq)). It is Hölder with exponent `1 − n/p` on compact sets, and Lipschitz when `p = ∞`.
- **Integrability of pulled-back forms**: along a `W^{1,p}_loc` map, a continuous `k`-form pulls back to a locally `L^{p/k}` form ([`TauCeti.IsSobolevMap.memLpLocForm_pullbackAlong`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/Map/PullbackForm.html#TauCeti.IsSobolevMap.memLpLocForm_pullbackAlong)). This follows from the comass bound `|f^♯ω| ≤ |ω ∘ f| ‖Df‖^k`.
- **The sheaf property of Sobolev maps**: on boundaryless sources, a map is in the class exactly when its restrictions to an open cover are, and weak differentials glue ([`TauCeti.isSobolevMap_iff_of_iSup_eq_top`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/Map/Opens.html#TauCeti.isSobolevMap_iff_of_iSup_eq_top)).

### Notable definitions and infrastructure

- **The local Euclidean class** [`TauCeti.MemW1pLoc`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Local/FirstOrder.html#TauCeti.MemW1pLoc). Every manifold definition reads through it in charts, and it now comes with mollification, Morrey estimates and truncation.
- **Sobolev maps and their weak differential** ([`TauCeti.IsSobolevMap`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/Map.html#TauCeti.IsSobolevMap), [`TauCeti.HasWeakMFDerivMap`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/Map/WeakDifferential.html#TauCeti.HasWeakMFDerivMap)). The weak differential exists on second-countable sources and is unique almost everywhere. Every later layer takes it as input.
- **Pullback along a family of linear maps** [`TauCeti.RoughForm.pullbackAlong`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialForm/Pullback/Along.html#TauCeti.RoughForm.pullbackAlong), with the [comass](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/Seminorm/Comass.html#Seminorm.comass) of a form for arbitrary tangent seminorms. Together they give the measurable, `Lᵖ` form calculus that §8.2–§8.3 will test against.

### Roadmap coverage

- **Done:** Layer 1, and Layer 2. Mollification (§2.3), Morrey (§2.4) and the truncation facts (§2.6) are now in place. The tree has no version of the `ℓ²` non-compactness check of §2.4.
- **Layer 3 (partial).** Still missing: chart independence of derivative-family measurability, bundle-valued families, and gluing density measures from chart densities.
- **Layer 4 (partial).** §4.1–§4.3, §4.5 (restriction, locality, open targets, metric copies with their checks) and §4.6, products included, are done, along with the forward half of §4.4. Missing: the converse of §4.4, the colocal theory (§4.7–§4.8), and the `|t|` and zero-family checks of §4.3.
- **Layer 5 (partial).** §5.1–§5.3 are done, including the comparison constants on compact sets, the Riemannian comparison and the `dx²` versus `4dx²` check. §5.4 is missing.
- **Layer 6 (partial).** §6.1 is done, and §6.2 has only the flat Euclidean case. There is no Jacobian `J_f` with its chart formula, and §6.3 has not started.
- **Layer 7 (partial).** Most of §7.1 is done. Of §7.2, only the weak differentials are compared, and only on Riemann surfaces. §7.3 is missing.
- **Layer 8 (partial).** §8.1 is done except the volume-form identity and its `J_f` check, which wait on §6.2. Neither §8.2 nor §8.3 has started.
- **Untouched:** Layers 9–11.

## The frontier

- **The Jacobian of a Sobolev map (§6.2–§6.3)**: `J_f(x) = J(Df(x))` still needs a definition, its chart formula and the change-of-metric rule. It now also blocks the volume-form identity of §8.1. With `‖Df‖` and linear Hadamard in place, `|J_f| ≤ ‖Df‖ⁿ` and local integrability for `p ≥ n` should follow quickly.
- **The weak exterior derivative on a manifold (§8.2), then pullback commutes with `d` (§8.3)**: this needs `V`-valued top-form integration and the manifold test-form identity. A Euclidean [weak exterior derivative](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/DifferentialForm/WeakExtDeriv.html#TauCeti.HasWeakExtDerivOn) exists. The mollification that §8.3 approximates with is now available.
- **The converse of §4.4 and the §4.3 checks**: a member whose weak differential agrees almost everywhere with a family with continuous chart expressions should be `C¹`.
- **The colocal theory (§4.7–§4.8), then the energy classes (§5.4)**: the §2.6 truncation facts it needs have landed. Chart independence of derivative-family measurability (§3.2) has not.
- **Compact manifolds (§7.3) and the extrinsic spaces of Layer 10**: their mollification prerequisite is now met.
