<!--tauceti-status:v1 {"roadmap":"YangMillsConnectionsAndCaloricGauge","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac","ts":"2026-12-26T16:54:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.4: Weil-algebra formulation, SU(2) formulas for T_f and ω_f, and ∫_{S³} Φ*ω_f = −8π²","state":"partial"},{"id":"Layer 2","remaining":"order-two approximation, continuity of products, inverses, Maurer–Cartan and Ad (2.2–2.4); annulus homotopy class (2.5); log-log and U(1) Checks","state":"partial"},{"id":"Layer 3","remaining":"§3.3 patching: global gauge and bounded global potential on B_R and ℝ^d","state":"partial"},{"id":"Layer 4","remaining":"Uhlenbeck's lemmas (4.1–4.2), ball div–curl and nonlinear regularity (4.3), good gauge (4.4); only the whole-space div–curl estimate is done","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"ℋ as a Banach space (8.1); covariant Laplacian inverse (8.2); linear covariant heat bounds (8.3)","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"057de79a80aaf95fc95a95d5c4f7c4602f2e12623f7db71da78fab784edfe19e","roadmap":"YangMillsConnectionsAndCaloricGauge","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac"}-->
# Status: YangMillsConnectionsAndCaloricGauge

This file documents the status of the YangMillsConnectionsAndCaloricGauge roadmap up until `7e5df54` (2026-12-26T16:54:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The pointwise algebra of Layer 1 is done except for §1.4's `SU(2)` values. Layer 3's rough connections are done except for §3.3's quantitative patching. Layers 2, 4 and 8 are partial, and Layer 4 has only its div–curl input. Layers 5–7, 9 and 10 have not begun.

### Named results

- **Gauge invariance of finite energy** — for a rough potential `A` and a critical gauge `O ∈ G^{2,d/2}_loc`, the transform `O·A` is again rough, [its curvature is `Ad(O)F[A]`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/YangMills/Rough/GaugeAction.html#TauCeti.CompactMatrixStructureGroup.IsGaugeTransformOn.ae_curvature_eq), and [the energy `∫|F|²` is unchanged](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/YangMills/Rough/GaugeAction.html#TauCeti.CompactMatrixStructureGroup.IsGaugeTransformOn.energy_eq).
- **The transgression formula** — for an invariant polynomial `f`, [`d T_f(A) = f(F ∧ ⋯ ∧ F)`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberBundle/Principal/ChernWeil/Trivial.html#TauCeti.mextDerivₗ_gaugeTransgression). The Cartan form `ω_f = T_f(−θ_R)` is [closed](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/MaurerCartan/CartanForm.html#TauCeti.Lie.isClosed_cartanForm) and bi-invariant on `G`.
- **The pointwise Bogomol'nyi inequality** — for a `𝔤`-valued 2-form on an oriented four-dimensional space, `|⋆⟨F ∧ F⟩| ≤ |F|²`, with equality exactly for self-dual or anti-self-dual `F` ([`abs_vectorFormInner_vectorFormHodgeStar_le`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/HodgeStar/VectorValued.html#Orientation.abs_vectorFormInner_vectorFormHodgeStar_le)).
- **The cubic bound for self-dual forms** — the Weitzenböck curvature term satisfies `|⟨ω, 𝔉_ω(ω)⟩| ≤ (2√6/3) γ₀ |ω|³` ([`abs_vectorFormInner_weitzenbockCurvatureTerm_le`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/YangMills/WeitzenbockCurvatureTerm.html#TauCeti.CompactMatrixStructureGroup.abs_vectorFormInner_weitzenbockCurvatureTerm_le)). Layer 7's energy gap needs it.
- **Smooth approximation of critical gauges** — every element of `G^{1,p}_loc` with `d ≤ p < ∞` is a limit of smooth `G`-valued maps ([`exists_seq_contDiffOn_tendsto`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/YangMills/SobolevGauge/Approximation.html#ClosedSubgroup.MemWkpLoc.exists_seq_contDiffOn_tendsto)).

### Notable definitions and infrastructure

- **Rough bundles and connections** — [`RoughBundle`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/YangMills/Rough/Bundle/Basic.html#ClosedSubgroup.RoughBundle) is a bundle with `G^{2,d/2}_loc` cocycles, and [`ConnectionOn`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/YangMills/Rough/Connection/Basic.html#TauCeti.CompactMatrixStructureGroup.ConnectionOn) is a compatible family of `W^{1,d/2}_loc` potentials on it. With them, `|F|` is a well-defined element of `L^{d/2}_loc`. They also show that [a global potential exists exactly when the bundle is trivial](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/YangMills/Rough/Connection/Equivalence.html#TauCeti.CompactMatrixStructureGroup.RoughConnection.isEquivalent_bundle_trivial_iff), and this is the setting of Layers 4 and 5.
- **The critical class `G^{k,p}`** — [`ClosedSubgroup.MemWkpLoc`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/YangMills/SobolevGauge/Basic.html#ClosedSubgroup.MemWkpLoc) consists of the Sobolev maps with values in `G`. It is closed under inverses at every order, under products at order one, and under products [in `G^{2,d/2}_loc`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/YangMills/SobolevGauge/OrderTwo.html#ClosedSubgroup.MemWkpLoc.mul_of_finrank).
- **Realised homogeneous Sobolev spaces with their heat flow** — [`HomogeneousSobolevSpace`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Homogeneous/Realized.html#TauCeti.HomogeneousSobolevSpace) is a Banach space below the critical order. The heat flow acts on it as [a strongly continuous contraction semigroup](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/HeatKernel/RealizedHomogeneousSobolev.html#TauCeti.HomogeneousSobolevSpace.heatContractionSemigroup) for `p < ∞`, and on [the heat-continuity subspace](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/HeatKernel/RealizedHomogeneousSobolev.html#TauCeti.HomogeneousSobolevSpace.heatContinuousSubmodule) at every `p`.

### Roadmap coverage

**Layer 1** is partial. §§1.1–1.3, 1.5 and 1.6 are done. §1.4 now has the transgression and Cartan forms and the comparison with Chern–Weil forms on the trivial bundle. The Weil-algebra formulation, the explicit `SU(2)` formulas and `∫_{S³} Φ*ω_f = −8π²` were not found.

**Layer 2** is partial. §2.1 is done apart from its log-log and `U(1)` Checks, which were not found. Order one of §§2.2–2.4 is done. At order two, products, the embedding `G^{2,d/2} ⊆ G^{1,d}`, and Maurer–Cartan forms and the adjoint action in `W^{1,d/2}_loc` are done. Approximation at order two, the localised approximation statement and continuity of all the operations are missing, and §2.5 is untouched.

**Layer 3** is partial. §§3.1, 3.2 and 3.4 are done, including the angular-potential Check. §3.3 has the coboundary criterion for global gauges but not the patching theorem that gives every bundle on `B_R` or `ℝ^d` a bounded global potential.

**Layer 4** is partial. Only §4.3's whole-space div–curl estimate is done ([`exists_eLpNorm_weakFDeriv_le_eLpNorm_sum_add_eLpNorm_sub_flip`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Regularity/DivCurl.html#TauCeti.exists_eLpNorm_weakFDeriv_le_eLpNorm_sum_add_eLpNorm_sub_flip)).

**Layer 8** is partial. Most of §8.1 is done: the `𝒮'_h` realisation, frequency envelopes, `Ẇ^{s,p}` with heat contractivity, dilations and its heat-continuity subspace, `Ḣ¹ = Ḃ¹_{2,2}`, Besov completeness and the product and paraproduct bounds. The space `ℋ` was not found. §§8.2–8.3 are untouched.

**Layers 5–7, 9 and 10** are untouched.

## The frontier

- **Patching to a global potential (§3.3)** — every rough bundle on `B_R` or `ℝ^d` admits a global gauge, with `‖A‖_{W^{1,d/2}(B_R)} ≤ C(d, G, R, M, ℓ)`. The README makes this depend on §§2.2–2.5.
- **Critical gauges at order two (§§2.2–2.4)** — approximation in `G^{2,d/2}` that keeps the map fixed on `V` and makes it smooth on `W`, and continuity of products, inverses, Maurer–Cartan forms and the adjoint action.
- **The homotopy class on an annulus (§2.5)** — the class `[O] ∈ [S^{d−1}, G]`, its multiplicativity, and the extension criterion. It needs the order-two approximation.
- **Uhlenbeck's lemma (§§4.1, 4.3)** — the div–curl bound on the unit ball with vanishing normal component, then the interior regularity of the nonlinear system. The whole-space estimate is already in place.
- **`ℋ` and the covariant Laplacian (§8.2)** — `ℋ = {a ∈ Ḣ¹ : ∂^ℓ a_ℓ ∈ ℓ¹L²}` as a Banach space, then the inverse of the covariant Laplacian on `Ḣ^{σ−2}` and `ℓ¹L²`.
