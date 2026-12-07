<!--tauceti-status:v1 {"roadmap":"ClusterAlgebras","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4","ts":"2026-12-06T04:36:03Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Laurent charts and Pos(P,K) (0.2); expansions (0.3); 0.5's intersection normal forms and regular exchange automorphism","state":"partial"},{"id":"Layer 1","remaining":"gauge, regular and division-ring realizations (1.2); cluster and upper cluster algebras (1.3); binary seeds (1.4); 1.5-1.6","state":"partial"},{"id":"Layer 2","remaining":"Q1-Q3, L5-L8, Somos-4 integrality and Starfish; only one-step chart inclusions and abstract upper bounds exist","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"classification beyond rank two (4.1); compatibility degree, cluster complex and denominator bijection (4.2)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"double Bruhat cells, generalized minors, the BFZ quiver by amalgamation, seed and coordinate-ring identification","state":"partial"}],"readme_sha":"32856f42984d76964fcb5d867c176d2ea172735596738f4654cea02ce6d0916a","roadmap":"ClusterAlgebras","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4"}-->
# Status: ClusterAlgebras

This file documents the status of the ClusterAlgebras roadmap up until `c84fe6f` (2026-12-06T04:36:03Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 now has seeds and their mutation on top of a complete exchange-matrix layer, and much of Layer 0's seed-free algebra is in place. Layer 2 has its first seed-level chart inclusions but no Laurent theorem. Layers 4 and 6 hold only rank-two and combinatorial inputs. Cluster varieties and positivity (Layers 3 and 5) have not begun.

### Named results

- **Seed mutation** — when the exchange element of a seed in direction k is a unit, exactly one seed is its mutation in that direction, and the reverse exchange recovers the original ([`Seed.existsUnique_isMutation`](https://taucetiproject.org/docs/TauCeti/Algebra/Cluster/Seed/Exchange.html#TauCeti.Seed.existsUnique_isMutation)).
- **Factorization of matrix mutation** — mutation of an extended matrix is `E_ε B̃ F_ε` for two integer involutions, which gives invariance of rank and column independence ([`matrixMutation_eq_mul`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/Algebra/Cluster/ExchangeMatrix/Factorization.html#TauCeti.matrixMutation_eq_mul)).
- **Coprimality along independent rays** — in the group algebra of a torsion-free abelian group, finite products of binomials `1 + cX^a` and `1 + dX^b` with `a`, `b` independent are relatively prime, proved through additivity of degree width ([`isRelPrime_prod_one_add_single`](https://taucetiproject.org/docs/TauCeti/Algebra/MonoidAlgebra/RayRelPrime.html#AddMonoidAlgebra.isRelPrime_prod_one_add_single)).
- **The rank-two finite-type criterion** — on at most two indices, a mutation class has a finite-type Cartan companion exactly when every off-diagonal product in it has absolute value at most three, the matrix side of Fomin–Zelevinsky's classification in rank two ([`exists_isFiniteType_cartanCompanion_matrixMutationWord_iff_of_card_le_two`](https://taucetiproject.org/docs/TauCeti/Algebra/Cluster/ExchangeMatrix/RankTwo/FiniteType.html#Matrix.IsSkewSymmetrizer.exists_isFiniteType_cartanCompanion_matrixMutationWord_iff_of_card_le_two)).
- **Full rank of the BFZ matrix** — the extended exchange matrix read from a signed word has full column rank over every nontrivial commutative ring, BFZ III, Proposition 2.6 ([`rank_map_bfzExchangeMatrix`](https://taucetiproject.org/docs/TauCeti/Algebra/Cluster/BFZ/Rank.html#List.rank_map_bfzExchangeMatrix)).

### Notable definitions and infrastructure

- [Coefficient systems](https://taucetiproject.org/docs/TauCeti/Algebra/Cluster/CoefficientSystem/Basic.html#TauCeti.CoefficientSystem) and [exchange data](https://taucetiproject.org/docs/TauCeti/Algebra/Cluster/ExchangeData/Basic.html#TauCeti.ExchangeData): one framework for scalar, normalized-semifield and binary coefficients. Exchange data mutate by reversal, dilation and normalization, involutively on normalized data, so every later realization shares one state mutation.
- [`Seed`](https://taucetiproject.org/docs/TauCeti/Algebra/Cluster/Seed/Basic.html#TauCeti.Seed) with its [chart algebras](https://taucetiproject.org/docs/TauCeti/Algebra/Cluster/Seed/ChartAlgebra.html#TauCeti.Seed.chartAlgebra): a seed carries exchange data, a compatible form and a faithful based chart in any ambient algebra. Chart algebras with chosen frozen inverses are the rings in which upper bounds and Laurent statements will be phrased.
- [The extension of based charts to the skew field of fractions](https://taucetiproject.org/docs/TauCeti/Algebra/Cluster/BasedChart/OreLocalization.html#TauCeti.BasedChart.liftOreLocalization): based quantum tori without zero divisors satisfy Tamari's Ore condition, and every based chart in a division ring factors uniquely through the fraction skew field. This is what the division-ring realizations of quantum seeds need.

### Roadmap coverage

**Layer 0 is partial.** §0.7 is done, and §0.6 has width, ray coprimality with polynomial descent, factorial group algebras over factorial rings and the centre of a quantum torus. §0.4 now has the Ore localization. §0.5 has independence of exchange powers, the based-chart exchange and patching, but not the intersection normal forms or the regular exchange automorphism. Laurent charts, `Pos(P,K)` and expansions (§§0.2–0.3) are missing, apart from positive Laurent polynomials. **Layer 1 is partial.** §1.1 is done, including weighted ice quivers, freezing, defrosting and amalgamation of extended matrices. §1.2 has coefficient systems, exchange data and seeds with mutation, but not gauge equivalence or the regular and division-ring realizations. §1.3 has the exchange graph as a quotient of the mutation tree and chart algebras, but no cluster or upper cluster algebras. §1.4 has principal Y-seeds and local finiteness, but no binary seeds. §§1.5–1.6 are not established. **Layer 2 is partial**: abstract upper-bound propagation and one-step chart inclusions for seeds, without Q1–Q3, L5–L8 or Starfish; the Somos-4 matrices and the rational sequence are set up, but integrality is unproved. **Layer 4 is partial**: the rank-two classification, bipartite matrices from Cartan data, and almost-positive roots with truncated reflections. **Layer 6 is partial**: the BFZ matrix and its rank, with no double Bruhat cells. **Layers 3 and 5 are untouched.**

## The frontier

- **Realizations of seeds (§1.2)**: gauge equivalence and the regular classical and division-ring models. The seed and Ore-localization layers they need are now in place.
- **Cluster and upper cluster algebras (§1.3)**: the algebras `A_S` and `U_S` over the reachable seeds, with re-rooting and frozen localization.
- **Q1–Q3 (§2.1)**: one-exchange normal forms and the two-direction intersections for seeds. §0.6's coprimality and §0.7's replacement supply the inputs; §0.5's intersection theorem is still missing.
- **The finite-type classification beyond rank two (§4.1)**: diagram mutation, 2-finite diagrams and Dynkin orientations, then compatibility degrees and the cluster complex on almost-positive roots (§4.2).
- **Somos-4 integrality (§2.4)**: waits on the classical Laurent phenomenon L8 and positive specialization.
