<!--tauceti-status:v1 {"roadmap":"OverconvergentAutomorphicForms","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"weight spaces and inverse-norm pullback, eventual analyticity and bounded families, and sections 0.4 to 0.7 on analytic coefficients","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"29c357486ba16295044b48d840493a2cc04716c97a85d303dc91d6505dbcb8b6","roadmap":"OverconvergentAutomorphicForms","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: OverconvergentAutomorphicForms

This file documents the status of the OverconvergentAutomorphicForms roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the base of Layer 0 exists so far. The integral p-adic algebra O_p, its norm and principal units (§0.1) are essentially done, as are the principal character radius and its strict bound (§0.3). The weights themselves, analytic coefficients and everything in Layers 1–8 have not begun.

### Named results

- **The strict principal-radius bound** — if a continuous character κ of O_p^× takes values in a ring whose norm is ultrametric and power-multiplicative, with ‖p‖ < 1 (as on a uniform Banach ℚ_p-algebra), then the supremum of ‖κ(u) − 1‖ over H_1 (H_3 at p = 2) is strictly less than one ([`principalCharacterRadius_lt_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/PadicIntegralAlgebra/PrincipalCharacterRadius.html#TauCeti.NumberField.PadicIntegralAlgebra.principalCharacterRadius_lt_one)). This is the quantitative input for analytic weights.
- **The rank of the integral p-adic algebra** — ℤ_p ⊗ O_K is free of rank [K : ℚ] over ℤ_p whatever the decomposition of p, ramified primes included ([`finrank_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/PadicIntegralAlgebra/Basic.html#TauCeti.NumberField.PadicIntegralAlgebra.finrank_eq)).
- **The norm as a product over embeddings** — after extending scalars to a characteristic-zero field in which K splits, the ℤ_p-norm on O_p becomes the product of the [K : ℚ] embeddings. As the roadmap insists, this is a generic-fibre statement, not an integral decomposition ([`algebraMap_norm_eq_prod_embeddings`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/PadicIntegralAlgebra/Basic.html#TauCeti.NumberField.PadicIntegralAlgebra.algebraMap_norm_eq_prod_embeddings)).
- **The norm-one theorem for congruence units** — a global unit congruent to 1 modulo an integer N not dividing 2 has norm 1, with no total-positivity hypothesis ([`Units.norm_eq_one_of_congruent_one`](https://taucetiproject.org/docs/TauCeti/RingTheory/Norm/Congruence.html#Units.norm_eq_one_of_congruent_one)). This covers the roadmap's N ≥ 4.

### Notable definitions and infrastructure

- **The integral p-adic algebra** — [`PadicIntegralAlgebra`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/PadicIntegralAlgebra/Basic.html#TauCeti.NumberField.PadicIntegralAlgebra) is O_p = ℤ_p ⊗ O_K, a compact Hausdorff topological ring in its module topology. Its [universal property](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/PadicIntegralAlgebra/Basic.html#TauCeti.NumberField.PadicIntegralAlgebra.liftEquiv) turns ℤ_p-algebra maps out of it into ring maps out of O_K. Every weight in the roadmap is a character of its unit group.
- **The principal unit filtration** — [`principalUnits`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/PadicIntegralAlgebra/Basic.html#TauCeti.NumberField.PadicIntegralAlgebra.principalUnits) defines H_r = 1 + p^r O_p, with H_0 the whole unit group. The groups are open, compact and of finite index, and they form a [neighbourhood basis of 1](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/PadicIntegralAlgebra/Basic.html#TauCeti.NumberField.PadicIntegralAlgebra.hasBasis_nhds_one_principalUnits). Analytic radii are measured on this filtration.
- **The principal character radius** — [`principalCharacterRadius`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/PadicIntegralAlgebra/PrincipalCharacterRadius.html#TauCeti.NumberField.PadicIntegralAlgebra.principalCharacterRadius) is T(κ) = sup ‖κ(u) − 1‖ over H_depth. The supremum is attained. Finite characters trivial on H_depth leave it unchanged, and a coefficient map bounded by C scales it by at most C.

### Roadmap coverage

Layer 0 is partial. §0.1 is done in substance: the algebra, its topology, rank, norm compatibilities and the principal unit filtration. In §0.2, only the norm-one theorem for congruence units has landed. The weight spaces, the arithmetic character constructor, the inverse-norm pullback x ↦ (x², N_p(x)⁻¹) and the cancellation of weight factors are all missing. In §0.3, the radius and its strict bound are proved, but eventual analyticity of characters and bounded weight families are not. §§0.4–0.7 are untouched: finite analytic coefficients, Siegel coefficients, coadmissibility and the unitary Jacquet application. Layers 1–8 are untouched. Each builds on Layer 0's weights or §0.4's coefficients, and Suggested.lean records that the headlines of Layers 2–8 cannot yet be stated against the pinned libraries.

## The frontier

- **Weight spaces and the inverse-norm pullback (§0.2)** — this needs geometric and arithmetic weights as continuous characters of O_p^× and O_p^× × ℤ_p^×, the pair constructor (w, t) and the pullback κ = w²(t ∘ N_p)⁻¹. It also needs cancellation of the weight factor on congruence units, which now follows from the norm-one theorem. The rigid weight spaces additionally need the compact character-space charts from LocallyAnalyticDistributions and PadicMeasuresIwasawaAlgebras.
- **Eventual analyticity and bounded families (§0.3)** — every continuous weight should extend analytically to some small unit neighbourhood, with a common neighbourhood across a bounded family. This specializes LocallyAnalyticDistributions §4.15. The radius bound proved here is the quantitative half.
- **Finite analytic coefficients and analytic induction (§0.4)** — finite projective Banach modules with analytic orbit maps, their tensor products, duals and completed extensions. Layer 1's cocycle and descent convention depends on these.
- **Right automorphy cocycles (§1.1)** — the inversion and change-of-frame algebra is elementary and could proceed once §0.4's representations exist.
- **The unitary Jacquet application (§0.7)** — this is far off. It needs the locally analytic foundations of §0.6, and Suggested.lean records that its Jacquet headlines cannot yet be stated against the pinned libraries.
