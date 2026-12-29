<!--tauceti-status:v1 {"roadmap":"CocliquesColouringsAndTheta","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3","ts":"2026-12-23T07:35:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"every finite monoid is the endomorphism monoid of a finite graph (4.3)","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"theta values of edge-transitive and strongly regular graphs (6.1); Haemers' bound in Shannon-capacity form (6.2)","state":"partial"},{"id":"Layer 7","remaining":"least eigenvalue and uniqueness of maximum cocliques (7.1), Kneser graphs are cores (7.2), theta of K(v, k) (7.3)","state":"partial"}],"readme_sha":"9c8e11658bcf8bd544248809d06c8c670ddc5f31eadf006707b2aaadbae95dfc","roadmap":"CocliquesColouringsAndTheta","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3"}-->
# Status: CocliquesColouringsAndTheta

This file documents the status of the CocliquesColouringsAndTheta roadmap up until `acc4df3` (2026-12-23T07:35:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Four layers are done: the weighted coclique bounds (Layer 1), equality in Wilf's bound with Graham–Pollak (Layer 2), the chromatic polynomial (Layer 3) and fractional colourings (Layer 5). Cores lack only endomorphism monoids. The theta layer has vector colourings and Haemers' bound for strong powers, but not the theta values of symmetric graphs or the Shannon-capacity form. The Kneser layer has Erdős–Ko–Rado and χ_f = v/k, and is missing its spectral and core results.

### Named results

- **Equality in Wilf's bound** — a connected graph has χ = 1 + λ₁ exactly when it is complete or an odd cycle ([`Connected.chromaticNumber_eq_one_add_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Coloring/Spectral/Equality.html#SimpleGraph.Connected.chromaticNumber_eq_one_add_iff)).
- **Fractional chromatic number through Kneser graphs** — χ_f(G) is the least ratio v/r over r ≥ 1 and homomorphisms G → K(v, r) ([`isLeast_fractionalChromaticNumber_kneser`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Coloring/Fractional/Kneser.html#SimpleGraph.isLeast_fractionalChromaticNumber_kneser)). It rests on [rational attainment of the optimum](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Coloring/Fractional/Attainment.html#SimpleGraph.exists_isFractionalColoring_sum_eq), and together with Erdős–Ko–Rado it gives [χ_f(K(v, k)) = v/k](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Coloring/Fractional/Kneser.html#SimpleGraph.fractionalChromaticNumber_kneserGraph).
- **Haemers' bound for strong powers** — if a matrix B over a field has nonzero diagonal and vanishes at distinct non-adjacent pairs, then α(G^⊠k) ≤ (rank B)^k ([`indepNum_strongPow_le_rank_pow`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Haemers.html#SimpleGraph.indepNum_strongPow_le_rank_pow)).
- **Vector colourings and ϑ** — on a nonempty vertex type the strict vector chromatic number equals ϑ of the complement, and χ_v ≤ χ_sv ≤ χ ([`strictVectorChromaticNumber_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LovaszTheta/VectorColouring.html#SimpleGraph.strictVectorChromaticNumber_eq)).
- **Strict alternation of the chromatic coefficients** — with c components, the coefficient of t^i in the chromatic polynomial vanishes below t^c and has sign (−1)^{n−i} from t^c to t^n ([`coeff_chromaticPolynomial_alternating`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Coloring/ChromaticPolynomial/Coeff.html#SimpleGraph.coeff_chromaticPolynomial_alternating)).

### Notable definitions and infrastructure

- **The counting lemma for transitive actions** ([`card_filter_smul_mem_mul_natCard`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupAction/Transitive.html#TauCeti.card_filter_smul_mem_mul_natCard)) counts the group elements that carry a point into a set. It drives every averaging argument over the automorphism group: the clique–coclique bound, cores of vertex-transitive graphs, the no-homomorphism lemma and χ_f = n/α.
- **Rational optimal fractional covers** ([`exists_isFractionalCover_ratCast_sum_mul_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/FractionalCover.html#TauCeti.exists_isFractionalCover_ratCast_sum_mul_le)) says that for rational costs the least cost is attained, and at rational weights. A [Farkas transfer lemma](https://taucetiproject.org/docs/TauCeti/Geometry/Convex/Cone/Farkas.html#Matrix.forall_dotProduct_le_map_iff) carries the linear-programming certificate across an ordered field extension. Clearing denominators then turns an optimal colouring into a homomorphism to a Kneser graph.
- **The vertices of a regular simplex** ([`regularSimplexVertex`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/RegularSimplex.html#TauCeti.EuclideanSpace.regularSimplexVertex)) turn every proper colouring into a strict vector colouring, which gives χ_sv ≤ χ.

### Roadmap coverage

Layers 1, 2, 3 and 5 are done. Layer 3 has [monic of degree n](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Coloring/ChromaticPolynomial/Coeff.html#SimpleGraph.isMonicOfDegree_chromaticPolynomial) next to the t^{n−1} coefficient and strict alternation. Layer 2 has Graham–Pollak and the Wilf equality case. Layer 5 has the bounds n/α ≤ χ_f ≤ χ, the vertex-transitive value, rational attainment and the least-ratio Kneser form. The other three layers are partial:
- **Layer 4.** Cores, their prose API and the vertex-transitive theory are done, including [odd cycles are cores](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Core/Coloring.html#SimpleGraph.IsOddCycle.isCore) and [core retracts keep χ](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Core/Coloring.html#SimpleGraph.IsCoreRetract.chromaticNumber_eq). Endomorphism monoids (4.3) do not appear.
- **Layer 6.** Vector colourings (6.3) are done. Haemers' bound (6.2) holds for strong powers but not as Θ(G) ≤ rank B. For the theta values (6.1), only the self-complementary corollary [ϑ = √n](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LovaszTheta/Symmetry.html#SimpleGraph.IsVertexTransitive.lovaszTheta_eq_sqrt_card) is present. The edge-transitive and strongly regular formulas are absent.
- **Layer 7.** Erdős–Ko–Rado, the regularity and arc-transitivity of K(v, k), and χ_f = v/k are done. The uniqueness of maximum cocliques appears only for k = 2 and the Petersen graph. The least eigenvalue, the core property and ϑ(K(v, k)) are not found.

## The frontier

- **Haemers' rank bound** (6.2) — what remains is Θ(G) ≤ rank B, which is immediate from the strong-power inequality by taking k-th roots. It is blocked on a Shannon capacity (LovaszThetaFunction 3.1), and none appears in the tree.
- **Least eigenvalue of K(v, k)** (7.1) — −C(v − k − 1, k − 1), read off from the Kneser spectrum of GraphSpectra 2.6. It would then give ϑ(K(v, k)) = C(v − 1, k − 1) (7.3) through the ratio bound of LovaszThetaFunction 4.3.
- **Maximum cocliques of K(v, k) are stars, and Kneser graphs are cores** (7.1, 7.2) — the general uniqueness for 2k < v has to be transported from AssociationSchemes 5.2. The core property follows from it by the star-preimage argument.
- **Theta values of edge-transitive and strongly regular graphs** (6.1) — both need the bound ϑ ≤ −nθₙ/(k − θₙ) of LovaszThetaFunction 4.3, which a search of the tree did not find. The edge-transitive case also needs averaging over the automorphism group.
- **Every finite monoid is an endomorphism monoid** (4.3) — nothing has landed. The construction replaces the arcs of a Cayley digraph by rigid gadgets.
