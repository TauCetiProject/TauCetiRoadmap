<!--tauceti-status:v1 {"roadmap":"YangMillsConnectionsAndCaloricGauge","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3","ts":"2026-12-23T07:35:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.4: comparison with CharacteristicClasses' evaluation, transgression T_f(A), Cartan form ω_f, SU(2) values","state":"partial"},{"id":"Layer 2","remaining":"order ≥ 2 approximation and products, continuity of group ops, Maurer–Cartan and Ad (2.2–2.4); annulus homotopy class (2.5); log-log and U(1) Checks","state":"partial"},{"id":"Layer 3","remaining":"rough bundles with G^{2,d/2} cocycles, invariance under non-constant gauges (3.2), global potentials (3.3), concentration radii (3.4)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"heat contractivity and scaling on Ẇ^{σ,p}, Ẇ^{σ,∞}_c, ℋ Banach (8.1); covariant Laplacian inverse (8.2); linear covariant heat bounds (8.3)","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"057de79a80aaf95fc95a95d5c4f7c4602f2e12623f7db71da78fab784edfe19e","roadmap":"YangMillsConnectionsAndCaloricGauge","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3"}-->
# Status: YangMillsConnectionsAndCaloricGauge

This file documents the status of the YangMillsConnectionsAndCaloricGauge roadmap up until `acc4df3` (2026-12-23T07:35:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done except for §1.4's transgression and Cartan forms. Layers 2, 3 and 8 are partial. Layer 2 has the critical class and its order-one theory, Layer 3 has rough potentials and their energy on the trivial bundle, and Layer 8 has most of §8.1's spaces and product bounds. Layers 4–7, 9 and 10 have not begun.

### Named results

- **Smooth connections are principal connections** — a smooth `𝔤`-valued potential `A` on an open `X ⊆ ℝ^d` is [a principal connection on the trivial bundle `X × G`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/YangMills/PrincipalConnection.html#ClosedSubgroup.principalConnectionForm). It is the only one with local potential `A` in the unit section, and its curvature there is `F[A]`.
- **The pointwise Bogomol'nyi inequality** — for a `𝔤`-valued 2-form on an oriented four-dimensional space, `|⋆⟨F ∧ F⟩| ≤ |F|²`, with equality exactly for self-dual or anti-self-dual `F` ([`abs_vectorFormInner_vectorFormHodgeStar_le`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/HodgeStar/VectorValued.html#Orientation.abs_vectorFormInner_vectorFormHodgeStar_le)).
- **The cubic bound for self-dual forms** — the Weitzenböck curvature term of a self-dual form `ω` on `ℝ⁴` satisfies `|⟨ω, 𝔉_ω(ω)⟩| ≤ (2√6/3) γ₀ |ω|³` ([`abs_vectorFormInner_weitzenbockCurvatureTerm_le`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/YangMills/WeitzenbockCurvatureTerm.html#TauCeti.CompactMatrixStructureGroup.abs_vectorFormInner_weitzenbockCurvatureTerm_le)). Layer 7's energy gap needs this input.
- **Smooth approximation of critical gauges** — every element of `G^{1,p}_loc` with `d ≤ p < ∞` is a limit of smooth `G`-valued maps ([`exists_seq_contDiffOn_tendsto`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/YangMills/SobolevGauge/Approximation.html#ClosedSubgroup.MemWkpLoc.exists_seq_contDiffOn_tendsto)).
- **Homogeneous product bounds on `ℝ⁴`** — the product of Littlewood–Paley series gives a bounded map `Ḣ¹ × Ḣ^{σ+1} → Ḣ^σ` for `−2 < σ < 1` ([`exists_hasSum_and_norm_le_of_finrank_eq_four`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/BesovSpace/Homogeneous/Product.html#TauCeti.HomogeneousBesovSpace.exists_hasSum_and_norm_le_of_finrank_eq_four)), with the stronger `ℓ¹L²` bound for two `Ḣ¹` factors.

### Notable definitions and infrastructure

- **The critical class `G^{k,p}`** — [`ClosedSubgroup.MemWkp`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/YangMills/SobolevGauge/Basic.html#ClosedSubgroup.MemWkp) and [its local version](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/YangMills/SobolevGauge/Basic.html#ClosedSubgroup.MemWkpLoc) are the matrix-valued Sobolev maps that take values in `G`. They are bounded, satisfy a sheaf condition, stay in one component of `G` on connected domains, and are now closed under inverses.
- **Rough potentials, weak curvature and energy** — [`IsRoughPotential`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/YangMills/Rough/Curvature.html#TauCeti.CompactMatrixStructureGroup.IsRoughPotential) and [the energy `∫|F|²`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/YangMills/Rough/Energy.html#TauCeti.CompactMatrixStructureGroup.energy) give the critical `W^{1,d/2}_loc` setting of Layer 3 on the trivial bundle. They come with the scaling laws later layers use.
- **Realised homogeneous Sobolev spaces** — [`HomogeneousSobolevSpace`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Homogeneous/Realized.html#TauCeti.HomogeneousSobolevSpace) is `Ẇ^{s,p}` inside `𝒮'_h`. It is [a Banach space](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Homogeneous/Complete.html#TauCeti.HomogeneousSobolevSpace.completeSpace) below the critical order, it sits between `Ḃ^s_{p,1}` and `Ḃ^s_{p,∞}`, and it equals `Ḃ^s_{2,2}` at `p = 2`.

### Roadmap coverage

**Layer 1** is partial. §§1.1–1.3, 1.5 and 1.6 are done. §1.4 has only the invariant wedge `f(F ∧ ⋯ ∧ F)`: the comparison with CharacteristicClasses, the transgression `T_f(A)`, the Cartan form `ω_f` and the `SU(2)` values are absent.

**Layer 2** is partial. §2.1 is done apart from its log-log and `U(1)` Checks, which were not found. §§2.2–2.4 are done only at order one: approximation, products, the inverse's weak derivative and the almost-everywhere Maurer–Cartan identities. Inverses are done at every order. Continuity of the operations, of the Maurer–Cartan forms and of the adjoint action is missing, and so is every statement for `k ≥ 2`. §2.5 is untouched.

**Layer 3** is partial. §3.1 is done for global potentials: the curvature lies in `L^{d/2}_loc`, translations and dilations act, smooth potentials are rough, and finite groups have trivial Lie algebra. Rough bundles with cocycles, §3.2's invariance under non-constant gauges, §3.3 and §3.4 are untouched.

**Layer 8** is partial. §8.1 has the `𝒮'_h` realisation, frequency envelopes with Lemma 3.5, a heat-flow bound for [homogeneous Littlewood–Paley blocks](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/HeatKernel/FrequencyLocalized.html#TauCeti.exists_heatSemigroup_homogeneousLittlewoodPaleyBlock_eq_and_norm_le), `Ḣ¹ = Ḃ¹_{2,2}`, completeness of `Ẇ^{s,p}`, the Besov inclusions and the product bounds. Heat contractivity and scaling on `Ẇ^{σ,p}`, the subspace `Ẇ^{σ,∞}_c` and the space `ℋ` were not found. §§8.2–8.3 are untouched.

**Layers 4–7, 9 and 10** are untouched.

## The frontier

- **Critical gauges at order two (§§2.2–2.4)** — approximation and products in `G^{k,d/k}` for `k ≥ 2`, together with continuity of products, inverses, Maurer–Cartan forms and the adjoint action. Layer 3's bundles live in `G^{2,d/2}`, so they need these statements.
- **Rough bundles and gauge invariance (§§3.1–3.2)** — `G^{2,d/2}_loc` cocycles, connections on them, and `F[O·A] = Ad(O)F[A]` for non-constant `O`, with invariance of `‖F‖_{L^{d/2}}`. It depends on the first bullet.
- **Finishing §8.1** — heat-semigroup contractivity and strong continuity on `Ẇ^{σ,p}`, the heat-continuity subspace `Ẇ^{σ,∞}_c`, the scaling law, and `ℋ` as a Banach space. After that comes §8.2's inverse of the covariant Laplacian, whose paraproduct inputs are now available.
- **Transgression and Cartan forms (§1.4)** — `f(F ∧ ⋯ ∧ F) = d T_f(A)`, the closed bi-invariant `ω_f`, and `∫_{S³} Φ*ω_f = −8π²` for `SU(2)`. These also need CharacteristicClasses C4 item 1 and C5a.3.
- **The homotopy class on an annulus (§2.5)** — the class `[O] ∈ [S^{d−1}, G]` and the extension criterion. This needs §§2.2–2.3 at order two.
