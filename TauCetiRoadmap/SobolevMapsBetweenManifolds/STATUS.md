<!--tauceti-status:v1 {"roadmap":"SobolevMapsBetweenManifolds","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"§2.3 mollification, §2.4 Morrey estimates, the bounded-derivative chain rule §2.1(b), §2.6 beyond real-line sources","state":"partial"},{"id":"Layer 3","remaining":"chart measurability incl. bundle and derivative families, null images under C¹ maps, Lp_loc pullback by manifold submersions","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"the norm ‖Df‖ and §5.2–§5.4; only the tangent-norm definition of §5.1 has landed","state":"partial"},{"id":"Layer 6","remaining":"§6.2 the Jacobian J_f of a Sobolev map with its chart formula, and §6.3 |J_f| ≤ ‖Df‖ⁿ with local integrability","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"5beda4553b4d9941349b995a5492c7f5829e549f95204e3581f5284ef2dc4cef","roadmap":"SobolevMapsBetweenManifolds","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: SobolevMapsBetweenManifolds

This file documents the status of the SobolevMapsBetweenManifolds roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: the Banach-valued local classes `MemLpLoc` and `W^{1,p}_loc(Ω; F)` exist over every finite-dimensional source. Layers 2, 3, 5 and 6 are partial. In Layer 2 the chain rule, changes of variables and submersion pullback are proved, but mollification and Morrey are missing. Layer 3 has the null-set measure theory on manifolds, and Layer 5 has its tangent norms. Layer 4 (Sobolev maps between manifolds) and everything built on it in Layers 7–11 has not begun.

### Named results

- **Rademacher's theorem in the local class**: a map that is locally Lipschitz on `Ω`, between finite-dimensional spaces, lies in `W^{1,p}_loc(Ω)` for every `p` ([`LocallyLipschitzOn.memW1pLoc`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Local/FirstOrder.html#LocallyLipschitzOn.memW1pLoc)).
- **The chain rule for continuous members**: if `u` is continuous and in `W^{1,p}_loc(Ω; F)`, and `g` is `C¹` on an open set containing `u(Ω)`, then `g ∘ u` is in the class, with no bound on `dg` ([`TauCeti.MemW1pLoc.contDiffOn_comp`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Local/FirstOrder/ChainRule.html#TauCeti.MemW1pLoc.contDiffOn_comp)).
- **Pullback by local diffeomorphisms and submersions**: precomposing with a `C¹` map whose derivative is invertible preserves `W^{1,p}_loc`, and the map need not be injective ([`TauCeti.MemW1pLoc.comp_contDiffOn_diffeo`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Local/FirstOrder/ChangeOfVariables.html#TauCeti.MemW1pLoc.comp_contDiffOn_diffeo)). It is enough for the derivative to be surjective ([`TauCeti.MemW1pLoc.comp_contDiffOn_of_surjective_fderiv`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Local/FirstOrder/Submersion.html#TauCeti.MemW1pLoc.comp_contDiffOn_of_surjective_fderiv)).
- **"Almost everywhere" does not depend on the metric**: the almost-everywhere filter of the Riemannian volume of any continuous metric is the filter of chartwise null sets ([`TauCeti.ae_riemannianVolume`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/VolumeDensity/Null.html#TauCeti.ae_riemannianVolume)).
- **Hadamard's inequality**: the oriented Jacobian of a linear map between oriented `n`-dimensional inner product spaces satisfies `|J(A)| ≤ ‖A‖ⁿ`, with equality exactly for zero or conformal `A` ([`Orientation.abs_orientedJacobian_le`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/OrientedJacobian.html#Orientation.abs_orientedJacobian_le)).

### Notable definitions and infrastructure

- **The local Euclidean classes** [`TauCeti.MemLpLoc`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/MemLpLoc.html#TauCeti.MemLpLoc) and [`TauCeti.MemW1pLoc`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Local/FirstOrder.html#TauCeti.MemW1pLoc). Membership is a [sheaf property](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Local/FirstOrder.html#TauCeti.memW1pLoc_iSup_iff), does not depend on the Haar measure, and agrees with Tau Ceti's `W1p` on relatively compact subdomains. This is the chart-level class that every manifold definition in Layer 4 will be read through.
- **Positive continuous density measures and local `Lᵖ` on a manifold** ([`TauCeti.IsPositiveDensityMeasure`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Measure/PositiveDensity.html#TauCeti.IsPositiveDensityMeasure), [`TauCeti.MemLpLocM`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Measure/MemLpLoc.html#TauCeti.MemLpLocM)). Any two such measures differ by a positive continuous weight. For any of them, local `Lᵖ` means `Lᵖ` on every compact set, so source integration needs no metric.
- **Compatible continuous tangent norms** ([`TauCeti.IsContinuousTangentNorm`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Tangent/Norm.html#TauCeti.IsContinuousTangentNorm)). These are the Finsler-type data of §5.1, with local comparison to the model norm, uniform on compact sets. Continuous Riemannian metrics are an example. These norms are what `‖Df‖` will be measured in.

### Roadmap coverage

**Layer 1** is done, including its checks: the unit radial map is in the class exactly for `p < n`, and scalar tests do not give Bochner membership.

**Layer 2** is partial. Done:
- §2.2 (change of variables) and §2.5 (submersion pullback);
- §2.1(a) (the chain rule for continuous members);
- convergence results for compositions on compact sets.

Missing:
- §2.3 mollification;
- §2.4 Morrey estimates;
- the bounded-derivative chain rule of §2.1(b);
- §2.6 beyond real-line sources.

**Layer 3** is partial. Done:
- §3.1: the almost-everywhere filter, density measures and their comparison;
- §3.2: local `Lᵖ`, which does not depend on the atlas;
- §3.3: null preimages under submersions.

Not established here:
- chart measurability, including bundle-valued and derivative families;
- null images under `C¹` maps between manifolds of equal dimension;
- `Lᵖ_loc` pullback along manifold submersions;
- gluing density measures from chart densities.

**Layer 4** is untouched. **Layer 5** is partial: only the tangent-norm definition of §5.1 has landed. **Layer 6** is partial: only §6.1 is done. **Layers 7–11** are untouched.

## The frontier

- **Local mollification (§2.3)**: smoothing `W^{1,p}_loc` members, with convergence in `W^{1,p}` on relatively compact subdomains. The Banach-valued Morrey estimate (§2.4) and the bounded-derivative chain rule of §2.1(b) both depend on it.
- **Sobolev functions and maps on a manifold (§4.1–§4.3)**: define `W^{1,p}_loc(M; F)`, `IsSobolevMap` and the weak differential. The Euclidean class, changes of variables, the almost-everywhere filter and local `Lᵖ` are now in place. The weak differential also needs §3.2's chart measurability.
- **The rest of Layer 3**: still needed are chart measurability for functions and bundle-valued families, null images under equal-dimension `C¹` maps, and `Lᵖ_loc` pullback along manifold submersions.
- **Locality on equality sets (§2.6) in every dimension**: so far it is proved only for sources on the real line. The roadmap's route goes through Fubini and, for Banach targets, a countable norming family. The colocal theory of §4.7–§4.8 depends on it.
- **The norm `‖Df‖` and the Jacobian `J_f` (§5.1–§5.2, §6.2–§6.3)**: the tangent norms and the linear oriented Jacobian are ready. Both are blocked on Layer 4's weak differential.
