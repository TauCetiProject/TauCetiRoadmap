<!--tauceti-status:v1 {"roadmap":"PerfectoidShimuraVarieties","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the Gamma0/Gamma quotient and the genus-one SL2 comparison in 0.1; perfectoid representatives, deck groups and component towers in 0.2-0.6","state":"partial"},{"id":"Layer 0.general","state":"untouched"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"97dd35dd9c3fa2aa859466ff2b45a904195ebf7ad02cc54b07b3e7a4e9758cdf","roadmap":"PerfectoidShimuraVarieties","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: PerfectoidShimuraVarieties

This file documents the status of the PerfectoidShimuraVarieties roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The group theory at the bottom of the roadmap, Layer 0's §0.1 on the similitude group GSp_2g and its level subgroups at p, is essentially complete. Two items from that section are still missing. Nothing has landed for the towers, their perfectoid representatives or the period maps, which make up the rest of Layer 0 and all of Layers 0.general through 6.

### Named results

- **Cofinality of the principal congruence levels**: every open subgroup of GSp_2g(ℚ_p) contains the image of some Γ(pᵐ), so the principal levels can index the infinite-level Siegel tower ([`TauCeti.GSp.exists_map_Gamma_toZModPow_le`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Matrix/GeneralLinearGroup/SymplecticSimilitude.html#TauCeti.GSp.exists_map_Gamma_toZModPow_le)).
- **Γ₀(p^∞) is not open**: the intersection of the Γ₀(pᵐ) is a closed subgroup that is not open, and likewise for Γ₁, so neither family is cofinal ([`TauCeti.GSp.not_isOpen_iInf_Gamma0_toZModPow`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Matrix/GeneralLinearGroup/SymplecticSimilitude.html#TauCeti.GSp.not_isOpen_iInf_Gamma0_toZModPow)).
- **The Γ₀/Γ₁ quotient**: for m ≥ 1, taking the upper-left block modulo pᵐ identifies Γ₀(pᵐ)/Γ₁(pᵐ) with GL_g(ℤ/pᵐ) ([`TauCeti.GSp.Gamma0.quotientGamma1EquivGLZModPow`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/Similitude/CongruenceLevel.html#TauCeti.GSp.Gamma0.quotientGamma1EquivGLZModPow)).
- **GSp_2g(ℤ_p) is open in GSp_2g(ℚ_p)**: the integral group sits inside the rational one as an open subgroup, and it is compact ([`TauCeti.GSp.isOpenEmbedding_map_coe`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Matrix/GeneralLinearGroup/SymplecticSimilitude.html#TauCeti.GSp.isOpenEmbedding_map_coe)).
- **The determinant of a similitude**: it is the g-th power of the multiplier, which is why a determinant-one congruence condition is weaker than the multiplier condition in genus above one ([`TauCeti.GSp.det_eq_multiplier_pow`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/Similitude/Basic.html#TauCeti.GSp.det_eq_multiplier_pow)).

### Notable definitions and infrastructure

- **The similitude group and its multiplier.** [`TauCeti.GSp`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/Similitude/Basic.html#TauCeti.GSp) is GSp over any commutative ring, as a subgroup of GL, and [`TauCeti.GSp.multiplier`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/Similitude/Basic.html#TauCeti.GSp.multiplier) is a surjective homomorphism to the units whose kernel is Mathlib's symplectic group. Both are functorial in the coefficient ring, and in genus one GSp₂ is GL₂ with the determinant as multiplier.
- **Level groups along any ring morphism.** [`TauCeti.GSp.Gamma0`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/Similitude/CongruenceLevel.html#TauCeti.GSp.Gamma0) and its siblings Γ and Γ₁ are defined by reduction along an arbitrary ring morphism, then specialised to ℤ_p → ℤ/pᵐ. Γ₀ uses the roadmap's corrected condition, multiplier ≡ 1. The images of Γ and Γ₀ under the multiplier are computed as the unit reduction kernels U_m.
- **The Siegel cocharacter and Siegel parabolic.** [`TauCeti.GSp.siegelCocharacter`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/Similitude/Basic.html#TauCeti.GSp.siegelCocharacter), μ(c) = diag(1, c), splits the multiplier. The block upper-triangular [`TauCeti.GSp.siegelParabolic`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/Similitude/SiegelParabolic.html#TauCeti.GSp.siegelParabolic) comes with its upper-left-block homomorphism, the block-matrix input for the Γ₀ quotient and for later chart computations.

### Roadmap coverage

Layer 0 is partial. §0.1 is done except for the identification of Γ₀(pᵐ)/Γ(pᵐ) with the block upper-triangular, similitude-one matrices modulo pᵐ, and the genus-one comparison with Mathlib's `CongruenceSubgroup.Gamma`, `Gamma0` and `Gamma1` on SL₂(ℤ). §§0.2–0.6 have not been started: perfectoid representatives of towers, effective deck groups, connected components, and the neutral-component and rigidified towers. Layer 0.general and Layers 1–6 are untouched. As the README notes, they need finite-level Shimura models, perfectoid spaces, diamonds and Hodge–Tate filtrations, and the pinned libraries do not provide these.

## The frontier

- **Finish §0.1.** Two things remain: the quotient Γ₀(pᵐ)/Γ(pᵐ) as block upper-triangular similitude-one matrices over ℤ/pᵐ, and the genus-one intersection with Mathlib's congruence subgroups of SL₂(ℤ). Both are pure group theory on the existing API.
- **Graph charts, §3.4 (algebraic part).** The symmetric row-graph chart, the factor of automorphy A + ZC with its cocycle law, the fractional action (A + ZC)⁻¹(B + ZD), and stability of the distance domains under the strict Iwahori. This is matrix algebra over the new similitude group. It also needs the strict-Iwahori subgroup of §1.30, and the realisation as an analytic space remains a geometric target.
- **Perfectoid representatives, §0.2.** This needs the tilde-limit and cofinality machinery of PerfectoidSpaces §§P7.2, P7.9–P7.11. The cofinality witness for Γ(pᵐ) is the input the README says supplies §P7.9.
- **Deck groups and components, §§0.3–0.6.** These are blocked on the finite-level towers and limit v-sheaves of HodgeTateAndCanonicalSubgroups §§2.1–2.3 and on ShimuraVarieties.
- **Scholze's Siegel theorem, Layer 1.** This is far off. It needs integral Siegel models, perfectoid spaces and the Hebbarkeitssatz, and none of these is in the supplied material.
