<!--tauceti-status:v1 {"roadmap":"ModularIwasawaMainConjecturesPartII","to_sha":"e615ac61a44bf1f2784c9f056ba69b98363710c5","ts":"2026-12-15T10:12:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"G/Δ ≅ ℤ_p² (filtration done, conclusion not stated), R_O ≅ O[Δ][[S,T]], ray-group algebra functoriality, cyclotomic restriction, J, reducedness, all of §0.2","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"285b4afb1ef460deddc2010907132a23d8e8b52052683fa813f4ffe093825cea","roadmap":"ModularIwasawaMainConjecturesPartII","to_sha":"e615ac61a44bf1f2784c9f056ba69b98363710c5"}-->
# Status: ModularIwasawaMainConjecturesPartII

This file documents the status of the ModularIwasawaMainConjecturesPartII roadmap up until `e615ac6` (2026-12-15T10:12:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is partly done, and only in its §0.1. The CM ray group exists as the inverse limit of ray class groups, and its torsion `Δ` is proved finite. Its filtration by the kernels to finite levels is now worked out, which is most of the way to `G/Δ ≅ ℤ_p²`, though that isomorphism is not yet stated. An abstract model of the Iwasawa algebra as power series over a finite group ring is in place but has not been connected to the ray group. §0.2 and Layers 1–8 have not begun.

### Named results

- **The Artin isomorphism of the ray tower**: [`rayTowerArtinEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/PowerRayTower/Basic.html#TauCeti.ClassFieldTheory.rayTowerArtinEquiv) identifies `lim_n Cl_{pⁿf}` with `Gal(K(p^∞f)/K)`, with the Krull topology matching the inverse-limit topology. This is the CM ray group of §0.1.
- **Finiteness of `Δ`**: for an imaginary quadratic field and any `p`, `p = 2` and `p = 3` included, the elements of finite order in the ray group [form a finite set](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/PowerRayTower/Torsion.html#TauCeti.ClassFieldTheory.finite_setOf_isOfFinOrder_rayTowerField_of_isTotallyComplex).
- **The `p`-power filtration of the ray group**: once `m ≥ 2` and no unit other than 1 is congruent to one modulo `pᵐf`, the kernel `U_n` of projection to level `n` [has index `p^{[K:ℚ](n−m)}` in `U_m`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/PowerRayTower/Filtration.html#TauCeti.ClassFieldTheory.relIndex_ker_proj_rayTowerClassGroupTower). In the same range, the `p`-th power map [carries `U_m` onto `U_{m+1}`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/PowerRayTower/Filtration.html#TauCeti.ClassFieldTheory.map_powMonoidHom_ker_proj_rayTowerClassGroupTower) injectively. Both statements also hold on the Galois side.
- **Surjectivity of restriction between ray towers**: for `f ∣ f′`, every automorphism of `K(p^∞f)` [extends to one of `K(p^∞f′)`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/PowerRayTower/Basic.html#TauCeti.ClassFieldTheory.restrictNormalHom_inclusion_rayTowerField_surjective).
- **The domain criterion in the model algebra**: `ℤ_p[[C × ℤ_p²]]` for a finite group `C` [is a domain exactly when `C` is trivial](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/CompletedGroupAlgebra/ProcyclicProdCoordinate.html#TauCeti.completedGroupAlgebra.isDomain_prod_iff_subsingleton). This holds only for the abstract model, not yet for `R_O`.

### Notable definitions and infrastructure

- **The ray class field of modulus `p^∞f`**: [`rayTowerField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/PowerRayTower/Basic.html#TauCeti.ClassFieldTheory.rayTowerField), the union of the `K(pⁿf)`, is the tower over whose finite layers every later layer takes limits.
- **Power-series coordinates with a finite factor**: [`prodPowerSeriesCoordinateProd`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/CompletedGroupAlgebra/ProcyclicProdCoordinate.html#TauCeti.completedGroupAlgebra.prodPowerSeriesCoordinateProd) identifies `ℤ_p[[C × (G × H)]]` with `ℤ_p[C]⟦X₀, X₁⟧` for infinite procyclic pro-`p` groups `G` and `H`. This is the shape of `R ≅ ℤ_p[Δ][[S, T]]` once a complement is chosen.
- **Induced maps of completed group algebras**: [`completedGroupAlgebra.map`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/CompletedGroupAlgebra/Map.html#TauCeti.completedGroupAlgebra.map) is functorial for continuous homomorphisms, and it [is onto for surjections](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/CompletedGroupAlgebra/Map.html#TauCeti.completedGroupAlgebra.map_surjective). It is the general tool behind the Iwasawa-algebra half of the §0.1 functoriality bullet.

### Roadmap coverage

Layer 0 is partial. §0.1 has the ray group and its identification with the limit of ray class groups, finiteness of `Δ`, the `p`-power filtration of the kernels, and surjectivity of restriction on Galois groups for `f ∣ f′`. §0.1 still lacks:

- the isomorphism `G/Δ ≅ ℤ_p²` and its comparison with the `ℤ_p²`-extension of `K`;
- the presentation `R_O ≅ O[Δ][[S, T]]`, whose model exists only over `ℤ_p` and for an abstract `C × ℤ_p²`;
- the surjection of Iwasawa algebras for `f ∣ f′`, which the general induced map supplies but which is not stated for ray groups;
- the cyclotomic restriction, the ideal `J`, and the reducedness and normal-domain criteria.

Nothing from §0.2 has landed. Layers 1–8 are untouched, and a search of the tree finds no tower cohomology, elliptic units, Euler system, Katz measure or CM descent.

## The frontier

- **`G/Δ ≅ ℤ_p²` (§0.1)**: the filtration results give a deep kernel `U_m` that is torsion-free, with `p`-th powers mapping it onto `U_{m+1}` at index `p²`. What remains is to conclude `U_m ≅ ℤ_p²`, pass to `G/Δ`, and compare with the `ℤ_p²`-extension of `K` from IntegralIwasawaTheory §§0.2a–0.2b, 2.7a.
- **The presentation of `R_O`**: choose a complement `Γ`, feed it to the existing coordinate, and lift the coordinate from `ℤ_p` to a general `O`.
- **The remaining §0.1 maps**: specialise the general induced map to restriction for `f ∣ f′`, and add the cyclotomic restriction (onto an index-two subgroup when `K ⊂ ℚ(μ_{p^∞})`) and the ideal `J`.
- **Normalization and `ξ` (§0.2)**: the embedding `O[Δ] ⊂ ∏_χ O` with cokernel killed by `#Δ`, discrete valuation rings at regular height-one primes, and the rational characteristic ideal `ξ`. This needs PadicMeasuresIwasawaAlgebras §4.6.
- **Tower unit and class modules (§1.2)**: the norm limits `h¹` of `p`-units and `h²` of `p`-primary class groups over the finite layers of `K(p^∞f)`. With the tower in place, these are definitional.
