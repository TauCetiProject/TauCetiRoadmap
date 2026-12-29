<!--tauceti-status:v1 {"roadmap":"CocliquesColouringsAndTheta","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c","ts":"2026-12-28T10:20:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"Haemers' bound in Shannon-capacity form, Θ(G) ≤ rank B (6.2); needs a Shannon capacity","state":"partial"},{"id":"Layer 7","remaining":"uniqueness of maximum cocliques and the core property of K(v, k) for 2k \u003c v beyond k = 2 (7.1, 7.2)","state":"partial"}],"readme_sha":"87bfd6b86894d4e028d958543ae6d4086a2e794710db87cbfee50d9e3c23a804","roadmap":"CocliquesColouringsAndTheta","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c"}-->
# Status: CocliquesColouringsAndTheta

This file documents the status of the CocliquesColouringsAndTheta roadmap up until `aa5dd2c` (2026-12-28T10:20:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Five of the seven layers are done: the weighted coclique bounds, equality in Wilf's bound with Graham–Pollak, the chromatic polynomial, homomorphisms and cores, and fractional colourings. The theta layer lacks only Haemers' bound in Shannon-capacity form. The Kneser layer has everything except the core property for 2k < v, which is proved only for k = 2.

### Named results

- **Equality in Wilf's bound** — a connected graph has χ = 1 + λ₁ exactly when it is complete or an odd cycle ([`Connected.chromaticNumber_eq_one_add_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Coloring/Spectral/Equality.html#SimpleGraph.Connected.chromaticNumber_eq_one_add_iff)).
- **Fractional chromatic number through Kneser graphs** — χ_f(G) is the least ratio v/r over r ≥ 1 and homomorphisms G → K(v, r) ([`isLeast_fractionalChromaticNumber_kneser`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Coloring/Fractional/Kneser.html#SimpleGraph.isLeast_fractionalChromaticNumber_kneser)). With Erdős–Ko–Rado this gives χ_f(K(v, k)) = v/k.
- **Theta of edge-transitive and strongly regular graphs** — Lovász's and Haemers' equality ϑ = −nθₙ/(k − θₙ) for regular graphs that are edge-transitive ([`lovaszTheta_eq_of_isEdgeTransitive`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LovaszTheta/RatioBound.html#SimpleGraph.IsRegularOfDegree.lovaszTheta_eq_of_isEdgeTransitive)) or strongly regular ([`IsSRGWith.lovaszTheta_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LovaszTheta/RatioBound.html#SimpleGraph.IsSRGWith.lovaszTheta_eq)).
- **Theta of Kneser graphs** — ϑ(K(n, k)) = C(n − 1, k − 1), equal to the independence number ([`lovaszTheta_kneserGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LovaszTheta/Kneser.html#TauCeti.lovaszTheta_kneserGraph)). It follows from the [least eigenvalue −C(n − k − 1, k − 1)](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Spectrum/Johnson.html#TauCeti.isLeast_adjSpectrum_kneserGraph).
- **Endomorphism monoids** — every finite monoid is the endomorphism monoid of a finite simple graph (Knauer–Knauer; [`exists_mulEquiv_hom`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/EndomorphismMonoid.html#TauCeti.exists_mulEquiv_hom)).

### Notable definitions and infrastructure

- **The counting lemma for transitive actions** ([`card_filter_smul_mem_mul_natCard`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupAction/Transitive.html#TauCeti.card_filter_smul_mem_mul_natCard)) counts the group elements that carry a point into a set. It drives the averaging arguments over the automorphism group: the clique–coclique bound, cores of vertex-transitive graphs, the no-homomorphism lemma and χ_f = n/α.
- **Haemers' bound for strong powers** ([`indepNum_strongPow_le_rank_pow`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Haemers.html#SimpleGraph.indepNum_strongPow_le_rank_pow)) gives α(G^⊠k) ≤ (rank B)^k. The Shannon-capacity form follows from it by taking k-th roots, once a capacity exists.
- **The star-preimage reduction for Kneser cores** ([`exists_kneserGraphIso_toHom_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Kneser/Core.html#SimpleGraph.Hom.exists_kneserGraphIso_toHom_eq)) says that an endomorphism pulling stars back to stars is induced by a permutation. Since preimages of stars are already known to be maximum cocliques, the core property for any k needs only the uniqueness of maximum cocliques.

### Roadmap coverage

Layers 1, 2, 3, 4 and 5 are done. Layer 4 was completed by the endomorphism-monoid theorem (4.3). The other two layers are partial:
- **Layer 6.** Vector colourings (6.3) and the theta values (6.1) are done. The theta values were reported absent earlier, but the tree index holds both formulas, together with the self-complementary corollary ϑ = √n. Haemers' bound (6.2) holds only for strong powers, not as Θ(G) ≤ rank B.
- **Layer 7.** Erdős–Ko–Rado, the least eigenvalue (7.1), χ_f = v/k and ϑ(K(v, k)) (7.3) are done. Uniqueness of maximum cocliques and the core property (7.2) are proved only for k = 2 (v ≥ 5) and for the Petersen graph. K(2k, k) is shown not to be a core, matching the roadmap's negative control.

## The frontier

- **Kneser graphs are cores for 2k < v** (7.1, 7.2) — the star-preimage reduction is in place, so what remains is that every coclique of size C(v − 1, k − 1) is a star when k ≥ 3. The roadmap sends this through AssociationSchemes 5.2, and a search of the tree found no general statement of it.
- **Haemers' rank bound Θ(G) ≤ rank B** (6.2) — this is immediate from the strong-power inequality, but it is blocked on a Shannon capacity (LovaszThetaFunction 3.1), and a search of the tree found none.
