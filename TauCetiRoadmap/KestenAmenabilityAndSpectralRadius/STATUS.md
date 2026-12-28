<!--tauceti-status:v1 {"roadmap":"KestenAmenabilityAndSpectralRadius","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Kesten's criterion (2.4): rho = 1 iff G amenable, for a symmetric step measure with generating support","state":"partial"},{"id":"Layer 3","remaining":"3.1 value rho = sqrt(2k-1)/k (steps 3-6 of the route); image bound 3.2; cogrowth formula 3.3; Grigorchuk's criterion 3.4","state":"partial"}],"readme_sha":"b05bbcd66a33457f3967f077e9f36e9eeefe25415a89acc2a459244de1e3e51c","roadmap":"KestenAmenabilityAndSpectralRadius","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: KestenAmenabilityAndSpectralRadius

This file documents the status of the KestenAmenabilityAndSpectralRadius roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: the spectral radius is the decay rate of the even return probabilities and the norm of the walk operator on ℓ². Layer 2 is done except Kesten's criterion itself (2.4): the expansion inequalities and the Følner-set comparison are both proved. Layer 3 has its first steps (the free-group walk and the sphere-sum generating identity), but none of its four theorems.

### Named results

- **Expansion and spectral radius** — for a symmetric step measure, 1 − √(1 − Φ²) ≤ 1 − ρ ≤ Φ, where Φ is the expansion constant. This is item 2.2, Lyons–Peres Theorem 6.7 ([`walkSpectralRadius_expansion_bounds`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Group/Cheeger.html#TauCeti.walkSpectralRadius_expansion_bounds)).
- **The spectral radius is the operator norm** — ρ(μ) is the least upper bound of ‖μ ⋆ f‖₂/‖f‖₂ over nonzero finitely supported f. This is item 1.3, Lyons–Peres Proposition 6.6 ([`isLUB_l2Norm_ringConvolution_div`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Group/OperatorNorm.html#TauCeti.isLUB_l2Norm_ringConvolution_div)).
- **Convergence of even return probabilities** — for nonnegative, summable, symmetric μ on any group, p_(2n)^(1/(2n)) → ρ(μ), with no mass-one or generating hypothesis ([`tendsto_returnProb_two_mul_rpow`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Group/SpectralRadius.html#TauCeti.tendsto_returnProb_two_mul_rpow)).
- **Expansion and Følner sets** — for nonnegative summable μ whose support generates G, Φ(μ) = 0 exactly when G has Følner sets. This is item 2.3 ([`expansionConst_eq_zero_iff_hasFoelnerSets`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Group/Expansion.html#TauCeti.expansionConst_eq_zero_iff_hasFoelnerSets)).
- **The coarea inequality** — Φ Σ g ≤ Σ_(x,s) μ(s)(g(x) − g(sx))⁺ for nonnegative g, Lyons–Peres Lemma 6.8. This is the combinatorial heart of the left inequality of 2.2 ([`expansionConst_mul_tsum_le`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Group/Cheeger.html#TauCeti.expansionConst_mul_tsum_le)).

### Notable definitions and infrastructure

- **The Dirichlet form** ([`dirichletForm`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Group/DirichletForm.html#TauCeti.dirichletForm)) — E(f) = ½ Σ_s μ(s) Σ_x (f(sx) − f(x))². It equals m‖f‖₂² − ⟨μ ⋆ f, f⟩, and on an indicator it is the edge boundary ([`dirichletForm_indicator_one`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Group/DirichletForm.html#TauCeti.dirichletForm_indicator_one)). This is what lets ρ and Φ be compared.
- **The simple random walk on a free group** ([`freeGroupStep`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Group/FreeGroup.html#TauCeti.freeGroupStep)) — an element of the monoid algebra, proved to be a symmetric step measure, whose return probabilities count closed walks in the Cayley tree ([`returnProb_freeGroupStep`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Group/FreeGroup.html#TauCeti.returnProb_freeGroupStep)).
- **Sphere sums and their generating series** — the sphere sums A_m satisfy (1 + (2k − 1)z² − zA₁) Σ A_m z^m = 1 − z² in the power series ring over the group algebra ([`mul_powerSeriesMk_sphereSum_eq_one_sub_X_sq`](https://taucetiproject.org/docs/TauCeti/Algebra/MonoidAlgebra/FreeGroup.html#FreeGroup.mul_powerSeriesMk_sphereSum_eq_one_sub_X_sq)). These are steps 1–2 of the route to 3.1, and, pushed forward along a homomorphism, the starting point of 3.3.

### Roadmap coverage

Layer 1 is done: 1.1, 1.2 and 1.3 are all in the tree. Layer 2 is partial. 2.1 (including the Dirichlet-form identities), 2.2 and 2.3 are done. Kesten's criterion (2.4), ρ = 1 ⇔ G amenable, is missing: a search of the tree index finds no statement linking the walk's spectral radius to amenability. Layer 3 is partial. 3.1 has its walk, the sphere recursion and the identity u S = 1 − z², but not the value ρ = √(2k − 1)/k. The lower bound for images (3.2), the cogrowth formula (3.3) and Grigorchuk's criterion (3.4) have no counterpart in the tree index: there is no cogrowth definition.

## The frontier

- **Kesten's criterion (2.4)** — prove that ρ(μ) = 1 iff the discrete group G is amenable, for a symmetric step measure with generating support. All the ingredients are proved: 2.2, 2.3, ρ ≤ 1, and [`amenable_iff_hasFoelnerSets`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Amenable/DiscreteFoelner.html#TauCeti.amenable_iff_hasFoelnerSets). What remains is the short chain of the README's route.
- **The free-group spectral radius (3.1)** — steps 3–6 of the route remain: the geometric expansion of the inverse series, the coefficient at 1 giving (6.23), the closed form for small real arguments, and the radius of convergence via Cauchy–Hadamard, to get ρ = √(2k − 1)/k.
- **Images of the free walk (3.2)** — √(2k − 1)/k ≤ ρ(φ_* μ) for every homomorphism φ. Once 3.1 is in, this is a monotonicity argument through `MonoidAlgebra.mapDomainRingHom`.
- **The cogrowth formula (3.3)** — define cogrowth and prove 2kρ = (2k − 1)/c + c when c > √(2k − 1). Needs 3.1's identities pushed forward, and a proof of Pringsheim's theorem, which the README says must be supplied.
- **Grigorchuk's criterion (3.4)** — amenability of Γ iff cogrowth 2k − 1 for k ≥ 2 and φ onto. Needs 2.4 and 3.3.
