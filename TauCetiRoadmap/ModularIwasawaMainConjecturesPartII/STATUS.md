<!--tauceti-status:v1 {"roadmap":"ModularIwasawaMainConjecturesPartII","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"comparison of G/Δ with the ℤ_p²-extension, R_O surjection for f ∣ f′, cyclotomic restriction, J, normal-domain criterion, all of §0.2","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"285b4afb1ef460deddc2010907132a23d8e8b52052683fa813f4ffe093825cea","roadmap":"ModularIwasawaMainConjecturesPartII","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: ModularIwasawaMainConjecturesPartII

This file documents the status of the ModularIwasawaMainConjecturesPartII roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The core of Layer 0's §0.1 is done. The CM ray group has been built and shown to be `Δ × ℤ_p²` with `Δ` finite, and its Iwasawa algebra has the presentation `O[Δ]⟦S, T⟧` and the domain criterion. Still missing from §0.1 are the comparison with the `ℤ_p²`-extension of `K`, the cyclotomic restriction, the ideal `J`, functoriality in `f`, and the normal-domain criterion. §0.2 and Layers 1–8 have not begun.

### Named results

- **The Artin isomorphism of the ray tower** — [`rayTowerArtinEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/PowerRayTower/Basic.html#TauCeti.ClassFieldTheory.rayTowerArtinEquiv) identifies `lim_n Cl_{pⁿf}` with `Gal(K(p^∞f)/K)`, with the Krull topology equal to the inverse-limit topology.
- **The structure of the CM ray group** — for an imaginary quadratic `K` and every prime `p`, `p = 2` and `p = 3` included, `Gal(K(p^∞f)/K)` is [topologically `Δ × ℤ_p²`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/PowerRayTower/Structure.html#TauCeti.ClassFieldTheory.exists_continuousMulEquiv_torsion_prod_rayTowerField_of_isTotallyComplex) for its finite torsion subgroup `Δ`. The isomorphism is the inclusion on `Δ`, so `G/Δ ≅ ℤ_p²`.
- **The presentation of the Iwasawa algebra** — for `O` finite and free over `ℤ_p`, [`R_O ≅ O[Δ]⟦S, T⟧`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/PowerRayTower/IwasawaAlgebra.html#TauCeti.ClassFieldTheory.exists_algEquiv_mvPowerSeries_completedGroupAlgebra_rayTowerField), the three-dimensional semilocal ring of §0.1.
- **The domain criterion** — for a domain `O` of this kind, [`R_O` is a domain exactly when `Δ` is trivial](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/PowerRayTower/IwasawaAlgebra.html#TauCeti.ClassFieldTheory.isDomain_completedGroupAlgebra_rayTowerField_iff).
- **Torsion-free abelian pro-`p` groups are lattices** — a torsion-free, topologically finitely generated abelian pro-`p` group [is `ℤ_p^d` for its generator rank `d`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/ProP/Torsion/Basic.html#TauCeti.IsProP.nonempty_continuousMulEquiv_pi_padicInt). Applied to the deep kernels `U_m`, this gives the ray-group structure above.

### Notable definitions and infrastructure

- **The ray class field of modulus `p^∞f`** — [`rayTowerField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/PowerRayTower/Basic.html#TauCeti.ClassFieldTheory.rayTowerField) is the union of the `K(pⁿf)`. Every later layer takes limits over its finite layers.
- **Power-series coordinates over `O`** — [`prodPowerSeriesCoordinateProd`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/CompletedGroupAlgebra/ProcyclicProdCoordinate.html#TauCeti.completedGroupAlgebra.prodPowerSeriesCoordinateProd) identifies `O[[C × (G × H)]]` with `O[C]⟦X₀, X₁⟧`. It now works over any `O` finite and free over `ℤ_p`, through a [finite free base change of power series](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/BaseChange.html#MvPowerSeries.baseChangeEquiv).
- **Reducedness of completed group algebras** — [an instance](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/CompletedGroupAlgebra/Reduced.html#TauCeti.completedGroupAlgebra.instIsReduced) makes `R[[G]]` reduced for a commutative `G` and a characteristic-zero domain `R`. This covers the "always reduced" clause of §0.1 for `R_O`, though no statement specific to ray groups has been made.

### Roadmap coverage

Layer 0 is partial. §0.1 has the following:

- the ray group and its Artin description;
- finiteness of `Δ`;
- `G ≅ Δ × ℤ_p²`;
- surjectivity of restriction on Galois groups for `f ∣ f′`;
- `R_O ≅ O[Δ]⟦S, T⟧`;
- the domain criterion;
- reducedness, through the general instance.

§0.1 still lacks:

- the comparison of `G/Δ` with the Galois group of the `ℤ_p²`-extension of `K`;
- the surjection of Iwasawa algebras for `f ∣ f′`;
- the cyclotomic restriction `R_O → O[[G_∞]]`;
- the ideal `J`;
- the criterion for `R_O` to be a product of normal domains when `p ∤ #Δ`.

Nothing from §0.2 has landed. General characteristic ideals exist in the tree, but the normalization `O[Δ] ⊂ ∏_χ O` and the rational `ξ` over `R_O[1/p]` have not been built. Layers 1–8 are untouched. The tree has no declarations about the ray tower outside Layer 0's own modules, and no elliptic units.

## The frontier

- **Comparison with the `ℤ_p²`-extension** — identify `G/Δ ≅ ℤ_p²` with the Galois group of the rank-two [multivariate `ℤ_p`-extension](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/MvZpExtension.html#TauCeti.MvZpExtension) of `K`. That structure exists in the tree, but nothing yet relates it to the ray tower.
- **Functoriality in `f`** — restriction for `f ∣ f′` is onto on Galois groups. The general [induced map](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/CompletedGroupAlgebra/Map.html#TauCeti.completedGroupAlgebra.map) is [onto for surjections](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/CompletedGroupAlgebra/Map.html#TauCeti.completedGroupAlgebra.map_surjective). What remains is to state the surjection `R_O(f′) → R_O(f)` and its compatibilities.
- **The cyclotomic restriction and `J`** — `R_O → O[[G_∞]]`, onto, or onto an index-two image when `K ⊂ ℚ(μ_{p^∞})`, together with the height-two ideal `J`.
- **Normalization and `ξ` (§0.2)** — the embedding `O[Δ] ⊂ ∏_χ O` with cokernel killed by `#Δ`, discrete valuation rings at regular height-one primes, and the rational characteristic ideal `ξ`. The presentation of `R_O` now in place is the input.
- **Tower unit and class modules (§1.2)** — the norm limits `h¹` of `p`-units and `h²` of `p`-primary class groups over the finite layers of `K(p^∞f)`.
