<!--tauceti-status:v1 {"roadmap":"ModularIwasawaMainConjecturesPartII","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83","ts":"2026-12-09T12:27:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"G/Δ ≅ ℤ_p², R_O ≅ O[Δ][[S,T]] for the actual ray group, algebra functoriality, cyclotomic restriction, J, reducedness criteria, and all of §0.2","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"44493d19e8fc9087d59528db462dafa311d405e5310108630d61693486bbdfd2","roadmap":"ModularIwasawaMainConjecturesPartII","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83"}-->
# Status: ModularIwasawaMainConjecturesPartII

This file documents the status of the ModularIwasawaMainConjecturesPartII roadmap up until `e84b508` (2026-12-09T12:27:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is partly done, and only its §0.1. The CM ray group exists as the inverse limit of ray class groups, its torsion `Δ` is proved finite, and an abstract model of its Iwasawa algebra as power series over a finite group ring is in place. The step joining these, `G/Δ ≅ ℤ_p²` and the presentation `R_O ≅ O[Δ][[S, T]]` for the actual ray group, is missing, and so is all of §0.2. Layers 1–8 have not begun.

### Named results

- **The Artin isomorphism of the ray tower**: [`rayTowerArtinEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/PowerRayTower/Basic.html#TauCeti.ClassFieldTheory.rayTowerArtinEquiv) identifies `lim_n Cl_{pⁿf}` with `Gal(K(p^∞f)/K)`, and the Krull topology on that group [is the inverse-limit topology](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/PowerRayTower/Basic.html#TauCeti.ClassFieldTheory.hasBasis_nhds_one_ker_restrictNormalHom_rayTowerField). This is the CM ray group of §0.1.
- **Finiteness of `Δ`**: for an imaginary quadratic field and any `p ≥ 2`, the elements of finite order in the ray group [form a finite set](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/PowerRayTower/Torsion.html#TauCeti.ClassFieldTheory.finite_setOf_isOfFinOrder_rayTowerField_of_isTotallyComplex), with no condition on `p`, so `p = 2` and `p = 3` are covered. The proof runs through the fact that the kernel of projection to a high enough finite level [is torsion-free](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/PowerRayTower/Torsion.html#TauCeti.ClassFieldTheory.eq_one_of_isOfFinOrder_of_proj_eq_one).
- **Surjectivity of restriction between ray towers**: for `f ∣ f′`, every automorphism of `K(p^∞f)` [extends to one of `K(p^∞f′)`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/PowerRayTower/Basic.html#TauCeti.ClassFieldTheory.restrictNormalHom_inclusion_rayTowerField_surjective). This is the Galois-group half of the §0.1 functoriality bullet; the induced map of Iwasawa algebras is not stated.
- **Galois groups of directed composita**: a compatible family of automorphisms of a directed family of normal extensions [comes from a unique automorphism of their compositum](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/DirectedComposita.html#IntermediateField.mem_range_restrictNormalHomISupPi_iff).
- **The domain criterion in the model algebra**: `ℤ_p[[C × ℤ_p²]]` for a finite group `C` [is a domain exactly when `C` is trivial](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/CompletedGroupAlgebra/ProcyclicProdCoordinate.html#TauCeti.completedGroupAlgebra.isDomain_prod_iff_subsingleton). This is the first clause of the §0.1 ring-theoretic bullet, but only for the abstract model, not yet for `R_O`.

### Notable definitions and infrastructure

- **The ray class field of modulus `p^∞f`**: [`rayTowerField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/PowerRayTower/Basic.html#TauCeti.ClassFieldTheory.rayTowerField) is the union of the `K(pⁿf)`, an abelian extension of `K`. Every later layer takes limits over its finite layers.
- **Power-series coordinates with a finite factor**: [`prodPowerSeriesCoordinateProd`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/CompletedGroupAlgebra/ProcyclicProdCoordinate.html#TauCeti.completedGroupAlgebra.prodPowerSeriesCoordinateProd) identifies `ℤ_p[[C × (G × H)]]` with `ℤ_p[C]⟦X₀, X₁⟧` for `G`, `H` infinite procyclic pro-`p`. It extends the earlier two-variable [`powerSeriesCoordinateProd`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/CompletedGroupAlgebra/ProcyclicProdCoordinate.html#TauCeti.completedGroupAlgebra.powerSeriesCoordinateProd) and is the shape of `R ≅ ℤ_p[Δ][[S, T]]` once a complement is chosen.
- **Swapping monoid algebra and power series**: [`mvPowerSeriesAlgEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/MonoidAlgebra/MvPowerSeries.html#MonoidAlgebra.mvPowerSeriesAlgEquiv) gives `A⟦σ⟧[M] ≅ A[M]⟦σ⟧` for a finite monoid `M`. It is what moves the finite factor out of the coefficients.

### Roadmap coverage

Layer 0 is partial. In §0.1 the ray group, its identification with the limit of ray class groups, finiteness of `Δ`, and surjectivity of restriction for `f ∣ f′` (on Galois groups) are done. Still missing from §0.1 are `G/Δ ≅ ℤ_p²` and its comparison with the `ℤ_p²`-extension of `K`, the presentation `R_O ≅ O[Δ][[S, T]]` (the model exists only with `ℤ_p` coefficients and an abstract `C × ℤ_p²`), the Iwasawa-algebra functoriality, the cyclotomic restriction `R_O → O[[G_∞]]`, the ideal `J`, and the reducedness and normal-domain criteria. Nothing from §0.2 (normalization, regular primes, `ξ`) has landed. Layers 1–8 are untouched: tower cohomology and `h¹`, `h²`, elliptic units, auxiliary ideals, the Euler system and the main conjectures of Johnson-Leung–Kings and Rubin, Katz's measure, the rational equivariant main conjecture, CM descent, and Kato's equality.

## The frontier

- **`G/Δ ≅ ℤ_p²` and the presentation of `R_O` (§0.1)**: prove that the torsion-free quotient of the ray group is `ℤ_p²` and maps isomorphically onto the Galois group of the `ℤ_p²`-extension of `K`, choose a complement `Γ`, and feed it to the existing coordinate. The coordinate also has to be lifted from `ℤ_p` to general `O`. The multivariate `ℤ_p`-extension input is IntegralIwasawaTheory §§0.2a–0.2b, 2.7a.
- **The remaining §0.1 maps**: the surjection of Iwasawa algebras for `f ∣ f′`, the cyclotomic restriction with its index-two case when `K ⊂ ℚ(μ_{p^∞})`, and the ideal `J`.
- **Normalization and `ξ` (§0.2)**: the embedding `O[Δ] ⊂ ∏_χ O` with cokernel killed by `#Δ`, discrete valuation rings at regular height-one primes, and the characteristic ideal `ξ` with its multiplicativity. This needs PadicMeasuresIwasawaAlgebras §4.6.
- **Tower unit and class modules (§1.2)**: the norm limits `h¹` of `p`-units and `h²` of `p`-primary class groups over the finite layers of `K(p^∞f)`. Now that the tower exists, these are definitional.
- **Admissible auxiliary ideals (§3.1)**: the existence argument in the README is short. Its statement uses the period formula supplied by NonordinaryCMSpecialValues §2.6.
