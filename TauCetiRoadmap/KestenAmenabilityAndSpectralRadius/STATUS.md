<!--tauceti-status:v1 {"roadmap":"KestenAmenabilityAndSpectralRadius","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"}],"readme_sha":"b05bbcd66a33457f3967f077e9f36e9eeefe25415a89acc2a459244de1e3e51c","roadmap":"KestenAmenabilityAndSpectralRadius","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: KestenAmenabilityAndSpectralRadius

This file documents the status of the KestenAmenabilityAndSpectralRadius roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All three layers are done. Every milestone the README names is in the tree: the spectral radius as an ℓ² operator norm, the expansion inequalities, Kesten's criterion, Kesten's value for free groups, the lower bound for images, the cogrowth formula and Grigorchuk's criterion. What remains is optional: worked examples from the README's Checks, and the rank-two value that FreeProbability wants in its own form.

### Named results

- **Kesten's criterion** — for a symmetric step measure whose support generates a discrete group G, the spectral radius is 1 exactly when G is amenable. It is also proved for any total mass m ([`walkSpectralRadius_eq_one_iff_amenable`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Group/Kesten.html#TauCeti.walkSpectralRadius_eq_one_iff_amenable)).
- **Kesten's spectral radius of the free group** — the simple random walk on the free group of rank k has ρ = √(2k − 1)/k, and the image of this walk under any homomorphism has at least that spectral radius ([`walkSpectralRadius_freeGroupStep`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Group/FreeGroup/Basic.html#TauCeti.walkSpectralRadius_freeGroupStep), [`walkSpectralRadius_freeGroupStep_le_map`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Group/FreeGroup/Basic.html#MonoidHom.walkSpectralRadius_freeGroupStep_le_map)).
- **The cogrowth formula** — for φ out of the free group, with cogrowth c and image-walk radius ρ: c > √(2k − 1) exactly when ρ > √(2k − 1)/k. In that case 2kρ = c + (2k − 1)/c, and otherwise ρ = √(2k − 1)/k. This is Lyons–Peres Theorem 6.10, with no surjectivity hypothesis ([`two_mul_card_mul_walkSpectralRadius_eq`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Group/FreeGroup/Cogrowth.html#MonoidHom.two_mul_card_mul_walkSpectralRadius_eq)).
- **Grigorchuk's criterion** — for k ≥ 2 and φ onto a discrete group Γ, Γ is amenable exactly when the kernel has the largest possible cogrowth, 2k − 1 ([`amenable_iff_cogrowth_eq`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Group/FreeGroup/Cogrowth.html#MonoidHom.amenable_iff_cogrowth_eq)).
- **Expansion and spectral radius** — for a symmetric step measure, 1 − √(1 − Φ²) ≤ 1 − ρ ≤ Φ, where Φ is the expansion constant. This is Lyons–Peres Theorem 6.7, the quantitative form behind Kesten's criterion ([`walkSpectralRadius_expansion_bounds`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Group/Cheeger.html#TauCeti.walkSpectralRadius_expansion_bounds)).

### Notable definitions and infrastructure

- **Cogrowth** ([`cogrowth`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FreeGroup/Cogrowth.html#MonoidHom.cogrowth)) — the exponential growth rate of the reduced words of length n in the kernel of a homomorphism out of a free group. It lies in [0, 2k − 1], depends only on the kernel, and is controlled by the convergence of Σ over the kernel of t^(−|w|). That last property is what connects it to the walk.
- **Radial eigenfunctions of the Cayley tree** ([`sum_inv_pow_norm_mk_singleton_mul`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FreeGroup/StartsWith.html#FreeGroup.sum_inv_pow_norm_mk_singleton_mul)) — away from the identity, summing x ↦ t^(−|x|) over the neighbours of g multiplies its value by t + (2k − 1)/t. This gives the radial bound on μ^{*n} and the decay p_n ≤ (√(2k − 1)/k)ⁿ ([`returnProb_freeGroupStep_le`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Group/FreeGroup/Basic.html#TauCeti.returnProb_freeGroupStep_le)).
- **The Dirichlet form** ([`dirichletForm`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Group/DirichletForm.html#TauCeti.dirichletForm)) — E(f) = m‖f‖₂² − ⟨μ ⋆ f, f⟩. On an indicator function it is the edge boundary, which is what lets ρ and Φ be compared.

### Roadmap coverage

Layer 1 is done: the elementary estimates (1.1), the convergence of p_(2n)^(1/(2n)) to ρ (1.2) and the operator-norm identification (1.3, [`isLUB_l2Norm_ringConvolution_div`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Group/OperatorNorm.html#TauCeti.isLUB_l2Norm_ringConvolution_div)). Layer 2 is done: the expansion constant and Dirichlet form (2.1), the two inequalities (2.2), the Følner-set characterization Φ = 0 (2.3) and Kesten's criterion (2.4). Layer 3 is done: the free-group value (3.1), the bound for images (3.2), the cogrowth formula (3.3) and Grigorchuk's criterion (3.4). The spectral form, ρ = 1 exactly when the cogrowth is 2k − 1, is also stated ([`walkSpectralRadius_eq_one_iff_cogrowth_eq`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Group/FreeGroup/Cogrowth.html#MonoidHom.walkSpectralRadius_eq_one_iff_cogrowth_eq)).

## The frontier

- **The README's worked Checks** — no formal counterpart turned up in a search of the tree index for the amenable group ℚ with its infinitely supported generating walk (ρ = 1 via Φ = 0). None turned up either for the infinite-support walk on the rank-two free group with ρ ≤ (3 + 4√3)/13. Both now follow from proved theorems.
- **The rank-two norm for FreeProbability** — that roadmap uses 2√3 as the norm of the adjacency operator of the rank-two free group. It follows from 1.3 and 3.1 at k = 2, but no statement in that form was found in the tree index.
