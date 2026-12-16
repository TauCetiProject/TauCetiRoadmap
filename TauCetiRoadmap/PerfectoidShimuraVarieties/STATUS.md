<!--tauceti-status:v1 {"roadmap":"PerfectoidShimuraVarieties","to_sha":"c3634970602cfda496efbee292a0eebe0784534c","ts":"2026-12-15T19:26:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the genus-one SL2(Z) congruence comparison in 0.1; perfectoid representatives, deck groups, components and rigidified towers in 0.2-0.6","state":"partial"},{"id":"Layer 0.general","state":"untouched"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"75c236fc85878dccf08c8506d4ae415734b022ecae6fb576fef55799122fc4ab","roadmap":"PerfectoidShimuraVarieties","to_sha":"c3634970602cfda496efbee292a0eebe0784534c"}-->
# Status: PerfectoidShimuraVarieties

This file documents the status of the PerfectoidShimuraVarieties roadmap up until `c363497` (2026-12-15T19:26:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 opens with §0.1, the group theory of the similitude group GSp_2g and its level subgroups at p. All of §0.1 is done except the genus-one comparison with Mathlib's congruence subgroups of SL₂(ℤ). Nothing has landed for the towers, their perfectoid representatives or the period maps. Those make up the rest of Layer 0 and all of Layers 0.general through 6.

### Named results

- **Cofinality of the principal congruence levels** — every open subgroup of GSp_2g(ℚ_p) contains the image of some Γ(pᵐ). This lets the principal levels index the infinite-level Siegel tower ([`TauCeti.GSp.exists_map_Gamma_toZModPow_le`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Matrix/GeneralLinearGroup/SymplecticSimilitude.html#TauCeti.GSp.exists_map_Gamma_toZModPow_le)).
- **Γ₀(p^∞) is not open** — the intersection of the Γ₀(pᵐ) is a closed subgroup that is not open. The same holds for Γ₁, so neither family is cofinal ([`TauCeti.GSp.not_isOpen_iInf_Gamma0_toZModPow`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Matrix/GeneralLinearGroup/SymplecticSimilitude.html#TauCeti.GSp.not_isOpen_iInf_Gamma0_toZModPow)).
- **The Γ₀/Γ₁ quotient** — for m ≥ 1, the upper-left block modulo pᵐ identifies Γ₀(pᵐ)/Γ₁(pᵐ) with GL_g(ℤ/pᵐ) ([`TauCeti.GSp.Gamma0.quotientGamma1EquivGLZModPow`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/Similitude/CongruenceLevel.html#TauCeti.GSp.Gamma0.quotientGamma1EquivGLZModPow)).
- **The Γ₀/Γ quotient** — for m ≥ 1, reduction modulo pᵐ identifies Γ₀(pᵐ)/Γ(pᵐ) with the block upper-triangular similitudes of multiplier one in GSp_2g(ℤ/pᵐ) ([`TauCeti.GSp.Gamma0.quotientGammaEquivZModPow`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/Similitude/CongruenceLevel.html#TauCeti.GSp.Gamma0.quotientGammaEquivZModPow)). A general form holds along any surjective ring morphism that reflects units ([`TauCeti.GSp.Gamma0.quotientGammaEquiv`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/Similitude/CongruenceLevel.html#TauCeti.GSp.Gamma0.quotientGammaEquiv)).
- **GSp_2g(ℤ_p) is open in GSp_2g(ℚ_p)** — the integral group is a compact open subgroup of the rational one ([`TauCeti.GSp.isOpenEmbedding_map_coe`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Matrix/GeneralLinearGroup/SymplecticSimilitude.html#TauCeti.GSp.isOpenEmbedding_map_coe)).

### Notable definitions and infrastructure

- **The similitude group and its multiplier.** [`TauCeti.GSp`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/Similitude/Basic.html#TauCeti.GSp) is GSp over any commutative ring, functorial in the ring. Its [multiplier](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/Similitude/Basic.html#TauCeti.GSp.multiplier) is a surjection onto the units whose kernel is Mathlib's symplectic group. The determinant is the g-th power of the multiplier, which is why the roadmap's corrected Γ₀ condition, multiplier ≡ 1, is stronger than the printed one in genus above one.
- **Level groups along any ring morphism.** [`TauCeti.GSp.Gamma0`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/Similitude/CongruenceLevel.html#TauCeti.GSp.Gamma0) and its siblings Γ and Γ₁ are defined by reduction along an arbitrary ring morphism and then specialised to ℤ_p → ℤ/pᵐ. As a result, the quotient theorems and the multiplier images U_m hold in that generality.
- **The Siegel parabolic in block form.** The similitude-one Siegel parabolic is a named subgroup, [`TauCeti.GSp.siegelParabolicSimilitudeOne`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/Similitude/SiegelParabolic.html#TauCeti.GSp.siegelParabolicSimilitudeOne). Each of its elements is uniquely (A, AS; 0, (A⁻¹)ᵀ), a Levi element times a symmetric upper unipotent ([`TauCeti.GSp.exists_eq_blockUpperTriangularOf`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/Similitude/SiegelParabolic.html#TauCeti.GSp.exists_eq_blockUpperTriangularOf)). Together with the [Siegel cocharacter](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/Similitude/Basic.html#TauCeti.GSp.siegelCocharacter) diag(1, c), which splits the multiplier, this is the block-matrix input that the graph-chart computations of §3.4 will need.

### Roadmap coverage

Layer 0 is partial. §0.1 is done except for the genus-one check that Γ(pᵐ), Γ₁(pᵐ) and Γ₀(pᵐ) meet SL₂(ℤ) in Mathlib's `CongruenceSubgroup.Gamma`, `Gamma1` and `Gamma0`. A search of the current tree finds no such comparison. §§0.2–0.6 have not been started: perfectoid representatives of towers, effective deck groups, connected components, and the neutral-component and rigidified towers. Layer 0.general and Layers 1–6 are untouched. As the README notes, they need finite-level Shimura models, perfectoid spaces, diamonds and Hodge–Tate filtrations, which the pinned libraries do not provide.

## The frontier

- **Finish §0.1.** Only the genus-one comparison is left: inside GL₂(ℤ_p), the three level groups should meet SL₂(ℤ) in Mathlib's Γ(pᵐ), Γ₁(pᵐ) and Γ₀(pᵐ). This is pure group theory on the existing API.
- **Graph charts, §3.4 (algebraic part).** This covers the symmetric row-graph chart, the factor of automorphy A + ZC with its cocycle law, the fractional action (A + ZC)⁻¹(B + ZD), and the stability of distance domains under the strict Iwahori. The block form of the Siegel parabolic now exists. The strict-Iwahori subgroup of §1.30 does not yet appear in the tree. Realising the chart as an analytic space is a separate, geometric target.
- **Perfectoid representatives, §0.2.** This needs the tilde-limit and cofinality machinery of PerfectoidSpaces §§P7.2 and P7.9–P7.11, none of which appears in the tree. The cofinality witness for Γ(pᵐ) supplies §P7.9.
- **Deck groups and components, §§0.3–0.6.** These are blocked on the finite-level towers and limit v-sheaves of HodgeTateAndCanonicalSubgroups §§2.1–2.3, and on ShimuraVarieties.
- **Scholze's Siegel theorem, Layer 1.** This is far off. It needs integral Siegel models, perfectoid spaces and the Hebbarkeitssatz, and the tree has none of them.
