<!--tauceti-status:v1 {"roadmap":"IntegralIwasawaTheoryPartII","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the cap product of §0.7, the regulator (§§0.1–0.2), the integral Eisenstein cocycle (§0.6) and the all-prime lower bound (§0.8)","state":"partial"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"}],"readme_sha":"84ace78783eb47c0ce725379573e77d65698778390b7e571b05721e6977e1399","roadmap":"IntegralIwasawaTheoryPartII","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: IntegralIwasawaTheoryPartII

This file documents the status of the IntegralIwasawaTheoryPartII roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Spiess's edge isomorphism is proved in full generality, and so is the vanishing of higher homology needed to apply it. Together they are the homological core of §0.7. The rest of the roadmap has not visibly started: the regulator, the integral Eisenstein cocycle, the lower bound, and the cohomological, modular and Galois layers leading to the Gross–Stark theorem. This is the first report, and it rests only on the work recorded here, so earlier progress on other layers is not established either way.

### Named results

- **Spiess's edge isomorphism**: if `S` is normal in `G` and `A` has no positive-degree `S`-homology, coinflation `Hₙ(G, A) → Hₙ(G/S, A_S)` is an isomorphism in every degree, for arbitrary groups and commutative coefficient rings. This is the headline Layer 0 target stated in the roadmap's target-signature file ([`isIso_coinfNatTrans_app_of_isZero_groupHomology_res`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Coinflation.html#TauCeti.groupHomology.isIso_coinfNatTrans_app_of_isZero_groupHomology_res)).
- **Injectivity of coinflation**: under the same hypothesis, a homology class whose image in `Hₙ(G/S, A_S)` vanishes is zero. The README singles this out as the only way the lower bound uses the edge map ([`coinfNatTrans_app_hom_injective`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Coinflation.html#TauCeti.groupHomology.coinfNatTrans_app_hom_injective)).
- **Vanishing for flat coefficients**: a representation of a commutative group that is flat over the group ring has no homology in positive degrees ([`isZero_groupHomology_succ_of_flat`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Flat.html#TauCeti.groupHomology.isZero_groupHomology_succ_of_flat)). For projective coefficients the same holds over any group ([`isZero_groupHomology_succ_of_projective`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Flat.html#TauCeti.groupHomology.isZero_groupHomology_succ_of_projective)).

### Notable definitions and infrastructure

- **Coinvariants of induced modules**: the `S`-coinvariants of a representation induced from the trivial subgroup of `G` are induced from the trivial subgroup of `G/S` ([`Rep.quotientToCoinvariantsIndBotIso`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Induction/TrivialSubgroup.html#Rep.quotientToCoinvariantsIndBotIso)). This is the step that makes both sides of the edge map computable.
- **Dimension shifting after restriction**: `Hₙ₊₂(S, A) ≅ Hₙ₊₁(S, dimensionShiftDown A)` ([`dimensionShiftDownResIso`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/DimensionShift.html#TauCeti.groupHomology.dimensionShiftDownResIso)). Combined with the fact that `S`-coinvariants preserve short exactness when `H₁(S, –)` vanishes on the cokernel, it drives the degree-by-degree induction.

### Roadmap coverage

Layer 0 is partial. Within §0.7, the edge isomorphism with its injectivity corollary and the vanishing for projective coefficients are done. Flat vanishing is proved for commutative groups only, which covers the application to the free abelian group `T`. The cap product between cohomology with dual coefficients and homology is not done. No work appears for §§0.1–0.6, the all-prime lower bound of §0.8, or the order statement of §0.9. Layers 1–5 cover restricted cohomology and Greenberg's formula, weight-one Hilbert families, the Artin algebras, the Galois class and the final determinant comparison. Nothing for them appears in the evidence available to this report, so their state is not assessed here.

## The frontier

- **The cap product (§0.7)**: define the pairing `H^q(U, M^∨) × H_q(U, M) → ℂ_p` on homogeneous chains, prove that it is balanced and descends to classes, and prove its naturality. It needs only Mathlib group (co)homology and would complete the purely homological part of Layer 0.
- **Flat vanishing for noncommutative groups**: the README states it for an arbitrary `S`, through the Tor description. The landed version assumes commutativity, which suffices for §0.8, so this is an optional generalisation.
- **Gross–Stark data and the regulator (§§0.1–0.2)**: the χ-components of the `p`-units and Gross's signed regulator. The roadmap's target file says these are blocked at the current pins by the lack of the Iwasawa logarithm on finite extensions of `ℚ_p`, which is supplied from DirichletPadicLFunctions.
- **The integral Sczech–Eisenstein cocycle and the lower bound (§§0.6, 0.8)**: the measures and the freeness of `C_c^♭` over `ℂ_p[T]`, which feeds the edge isomorphism. They are blocked on the Deligne–Ribet `p`-adic `L`-function `L_p(χω, s)`, which the target file says is not available at the pins.
- **Layers 2–3**: Ventullo's family, the cuspidal projection and the Artin-algebra identifications wait on Λ-adic ordinary Hilbert modular forms and their Hecke algebras, which are supplied from other roadmaps.
