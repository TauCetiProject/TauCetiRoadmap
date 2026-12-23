<!--tauceti-status:v1 {"roadmap":"CocliquesColouringsAndTheta","to_sha":"c123f34acee74ef35ea17a0c943b9a69912689fe","ts":"2026-12-15T21:04:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"equality in Wilf's bound: a connected graph has chi = 1 + theta_1 exactly when complete or an odd cycle (2.1)","state":"partial"},{"id":"Layer 3","remaining":"the statement that the chromatic polynomial is monic of degree n (3.3)","state":"partial"},{"id":"Layer 4","remaining":"endomorphism monoids (4.3) and parts of the 4.1 prose API (odd cycles as cores, bipartite core retracts)","state":"partial"},{"id":"Layer 5","remaining":"rational attainment (5.2) and the attained least-ratio form of the Kneser characterisation (5.4)","state":"partial"},{"id":"Layer 6","remaining":"theta values of edge-transitive and strongly regular graphs (6.1) and Haemers' rank bound (6.2)","state":"partial"},{"id":"Layer 7","remaining":"least eigenvalue and uniqueness of maximum cocliques (7.1), the core property (7.2), chi_f = v/k and theta values (7.3)","state":"partial"}],"readme_sha":"9c8e11658bcf8bd544248809d06c8c670ddc5f31eadf006707b2aaadbae95dfc","roadmap":"CocliquesColouringsAndTheta","to_sha":"c123f34acee74ef35ea17a0c943b9a69912689fe"}-->
# Status: CocliquesColouringsAndTheta

This file documents the status of the CocliquesColouringsAndTheta roadmap up until `c123f34` (2026-12-15T21:04:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The weighted coclique bounds (Layer 1) are done, and the chromatic polynomial (Layer 3) lacks only an explicit "monic of degree n" statement. Vector colourings have opened Layer 6, but theta values of symmetric graphs and Haemers' bound have not begun. Equality in Wilf's bound, endomorphism monoids, rational attainment of χ_f and most of the Kneser layer remain open.

### Named results

- **Vector colourings and ϑ** — on a nonempty vertex type the strict vector chromatic number equals ϑ of the complement, with χ_v ≤ χ_sv ≤ χ ([`strictVectorChromaticNumber_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LovaszTheta/VectorColouring.html#SimpleGraph.strictVectorChromaticNumber_eq)).
- **Strict alternation of the chromatic coefficients** — with c components, the coefficient of t^i in the chromatic polynomial vanishes below t^c and has sign (−1)^{n−i} from t^c to t^n ([`coeff_chromaticPolynomial_alternating`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Coloring/ChromaticPolynomial/Coeff.html#SimpleGraph.coeff_chromaticPolynomial_alternating)).
- **The Graham–Pollak inequality** — a partition of the edges of any graph into complete bipartite graphs has at least as many parts as the graph has positive eigenvalues, and at least as many as it has negative ones ([`IsBicliquePartition.card_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/BicliquePartition.html#SimpleGraph.IsBicliquePartition.card_le)).
- **Erdős–Ko–Rado for Kneser graphs** — for 2k ≤ v the independence number of K(v, k) is C(v − 1, k − 1), attained by the star of a point ([`indepNum_kneserGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Kneser/ErdosKoRado.html#TauCeti.indepNum_kneserGraph)).
- **The fractional chromatic number of vertex-transitive graphs** — a finite vertex-transitive graph has χ_f = n/α, the top of the chain n/α ≤ χ_f ≤ χ that holds for every graph ([`IsVertexTransitive.fractionalChromaticNumber_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Coloring/Fractional/Bounds.html#SimpleGraph.IsVertexTransitive.fractionalChromaticNumber_eq)).

### Notable definitions and infrastructure

- **The counting lemma for transitive actions** ([`card_filter_smul_mem_mul_natCard`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupAction/Transitive.html#TauCeti.card_filter_smul_mem_mul_natCard)) counts the group elements that carry a point into a set. Every averaging argument over the automorphism group uses it: the clique–coclique bound, cores of vertex-transitive graphs, the [no-homomorphism lemma](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Transitive/Hom.html#SimpleGraph.card_div_indepNum_le_of_hom) and χ_f = n/α.
- **The fractional chromatic number** ([`fractionalChromaticNumber`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Coloring/Fractional.html#SimpleGraph.fractionalChromaticNumber)) is defined as an infimum and is monotone under homomorphisms, which lets Kneser graphs serve as targets for fractional colourings.
- **The vertices of a regular simplex** ([`regularSimplexVertex`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/RegularSimplex.html#TauCeti.EuclideanSpace.regularSimplexVertex)) are m unit vectors in ℝ^m at pairwise inner product −1/(m − 1). They turn every proper colouring into a strict vector colouring and give χ_sv ≤ χ.

### Roadmap coverage

Layer 1 is done, including the [weighted inertia bound](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Weighted.html#SimpleGraph.IsWeightedAdjMatrix.indepNum_le) and the clique–coclique bound. Layer 3 is done except for one clause. It has [deletion–contraction](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Coloring/DeletionContraction.html#SimpleGraph.chromaticPolynomial_eq_sub), [isomorphism invariance](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Coloring/ChromaticPolynomial/Basic.html#SimpleGraph.Iso.chromaticPolynomial_eq), the [complete-graph](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Coloring/ChromaticPolynomial/Basic.html#SimpleGraph.chromaticPolynomial_top), tree, cycle and disjoint-union formulas, the t^{n−1} coefficient and strict alternation. The statement that C_G is monic of degree n has not been found as its own theorem. Layers 2, 4, 5, 6 and 7 are partial:
- In Layer 2, Graham–Pollak is proved but equality in Wilf's bound is not.
- In Layer 4, cores and their vertex-transitive theory are done. Endomorphism monoids (4.3) and the prose API on odd cycles and bipartite cores are not found.
- In Layer 5, the bounds and the vertex-transitive value are done. The [Kneser characterisation](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Coloring/Fractional/Kneser.html#SimpleGraph.fractionalChromaticNumber_eq_sInf_kneser) holds only as an infimum, and rational attainment is open.
- In Layer 6, vector colourings (6.3) are done, while theta values of edge-transitive and strongly regular graphs (6.1) and Haemers' rank bound (6.2) are untouched.
- In Layer 7, Erdős–Ko–Rado and χ_f(K(v, r)) ≤ v/r are in place. Still open are the least eigenvalue, the uniqueness of maximum cocliques, the core property, χ_f = v/k and ϑ.

## The frontier

- **χ_f(K(v, k)) = v/k** (7.3) — both ingredients are now in the tree: [Kneser graphs are vertex-transitive](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Kneser.html#TauCeti.isVertexTransitive_kneserGraph), and Erdős–Ko–Rado gives α. What remains is to combine them with χ_f = n/α to get C(v, k)/C(v − 1, k − 1) = v/k.
- **Monic of degree n** (3.3) — the last clause of Layer 3. In Whitney's form only the empty edge set contributes t^n.
- **Rational attainment and the least Kneser ratio** (5.2, 5.4) — the optimum must be attained at a rational weighting, by the duality of AsymptoticSpectra 2.3 and Cramer's rule. That would upgrade the infimum characterisation to a least v/r.
- **Theta values and Haemers' bound** (6.1, 6.2) — the theta values need LovaszThetaFunction 4.3 and StronglyRegularAndMooreGraphs 1.1–1.2. Haemers' bound needs the Shannon capacity of LovaszThetaFunction 3.1, and no Shannon capacity appears in the tree yet.
- **Equality in Wilf's bound** (2.1) — this needs interlacing from SpectralGraphBounds, strict monotonicity of the index from GraphSpectra 3.4, and the χ = Δ + 1 classification from GraphColouring 2.2.
