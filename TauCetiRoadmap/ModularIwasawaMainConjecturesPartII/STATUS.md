<!--tauceti-status:v1 {"roadmap":"ModularIwasawaMainConjecturesPartII","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"CM ray group, finiteness of Δ, G/Δ ≅ ℤ_p², R_O ≅ O[Δ][[S,T]] and all of §0.2; only the abstract two-variable power-series coordinate exists","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"30713cf4a500a2b265fd7f50936bf302007458551135a5df591bd06cb52113fb","roadmap":"ModularIwasawaMainConjecturesPartII","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: ModularIwasawaMainConjecturesPartII

This file documents the status of the ModularIwasawaMainConjecturesPartII roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has barely begun. The only work so far is generic algebra for Layer 0: a presentation of the completed group algebra of `ℤ_p × ℤ_p`-type groups as two-variable power series. None of Layer 0's stated milestones is proved. Layers 1–8, from the tower cohomology to Kato's main conjecture for CM newforms, have not started.

### Notable definitions and infrastructure

- **The two-variable power-series coordinate**: [`powerSeriesCoordinateProd`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/CompletedGroupAlgebra/ProcyclicProdCoordinate.html#TauCeti.completedGroupAlgebra.powerSeriesCoordinateProd) identifies the completed group algebra of a product of two infinite procyclic pro-`p` groups with a power-series ring in two variables, sending each variable to its generator minus one. It is [continuous](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/CompletedGroupAlgebra/ProcyclicProdCoordinate.html#TauCeti.completedGroupAlgebra.continuous_powerSeriesCoordinateProd) in both directions. This is the `Γ ≅ ℤ_p²` part of the presentation `R_O ≅ O[Δ][[S, T]]` from §0.1, and that presentation feeds the dimension count and Cohen–Macaulay argument of §1.7 (TauCeti#52570).
- **Compactness and the extension principle**: [`isCompactModule_mvPowerSeries`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/Compact.html#TauCeti.isCompactModule_mvPowerSeries) says that multivariable power series over a compact, totally disconnected ring form a compact module. It comes with the extension principle [`algHom_ext_of_continuous_prod`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/CompletedGroupAlgebra/Prod.html#TauCeti.completedGroupAlgebra.algHom_ext_of_continuous_prod): continuous algebra maps out of the product algebra into a Hausdorff algebra are determined by where they send the generators of the two factors.

### Roadmap coverage

Layer 0 is partial only in the weakest sense. The abstract `ℤ_p²` coordinate is in place. Still missing are the CM ray group `Gal(K(p^∞f)/K)` as a limit of ray class groups, the finiteness of its torsion subgroup `Δ`, the complement `Γ` and its comparison with the `ℤ_p²`-extension of `K`, the presentation `R_O ≅ O[Δ][[S, T]]` itself, and all of §0.2 (normalization, regular primes, `ξ`). No work for Layers 1–8 (tower cohomology and `h¹`, `h²`; elliptic units; admissible auxiliary ideals; the Euler system and the main conjectures of Johnson-Leung–Kings and Rubin; Katz's measure; the rational equivariant main conjecture; CM descent; Kato's equality) appears in the material behind this report. The roadmap's target-signature file also lists their basic arithmetic objects as absent from the pinned APIs.

## The frontier

- **The CM ray algebra presentation (§0.1)** — define the CM ray group, prove that `Δ` is finite and that `G/Δ ≅ ℤ_p²`, and combine a chosen complement with the new coordinate to get `R_O ≅ O[Δ][[S, T]]`. This depends on the ray class field and Artin map suppliers from ClassFieldTheory Layer 13 and GlobalNumberFields Layer 2.
- **Normalization and `ξ` (§0.2)** — the embedding `O[Δ] ⊂ ∏_χ O` with cokernel killed by `#Δ`, discrete valuation rings at regular height-one primes, and the characteristic ideal `ξ` with its multiplicativity. This needs PadicMeasuresIwasawaAlgebras §4.6.
- **Tower unit and class modules (§1.2)** — the norm limits `h¹` of `p`-units and `h²` of `p`-primary class groups over the ray tower. These are definitional and do not wait on cohomology, but they need the tower of §0.1.
- **Admissible auxiliary ideals (§3.1)** — the existence of `a` with every factor `N(a) − ψ(a)χ(a)⁻¹` nonzero has a short argument in the README, using a split prime when `r = 2`. Its statement uses the period formula supplied by NonordinaryCMSpecialValues §2.6.
