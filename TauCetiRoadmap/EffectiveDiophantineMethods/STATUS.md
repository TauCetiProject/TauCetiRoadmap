<!--tauceti-status:v1 {"roadmap":"EffectiveDiophantineMethods","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"p-adic embeddings, exact zero test, valuations, p-adic precision, height enclosures and covers (0.6-0.11); field operations on isolated values (0.2)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"2d47f2ad226d492a690970c8a30cf36b06c0c7c0a25a85c675fa9e534e53470a","roadmap":"EffectiveDiophantineMethods","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: EffectiveDiophantineMethods

This file documents the status of the EffectiveDiophantineMethods roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the base layer has begun. Layer 0 has its enclosure types, root isolations and archimedean embeddings, plus Hensel's lemma with the exact root distance. Its p-adic embeddings, zero test, valuations and height enclosures are still to come. Nothing has landed in Layers 1–6: lattice exclusion, the logarithmic reduction for Thue, Thue–Mahler and S-unit equations, Mordell–Weil data, Chabauty–Coleman, the sieve and quadratic Chabauty.

### Named results

- **Completeness of archimedean embedding data**: [`ComplexEmbeddingDatum.exists_embedding_eq_of_pairwise_disjoint`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Enclosure/ComplexEmbedding.html#TauCeti.ComplexEmbeddingDatum.exists_embedding_eq_of_pairwise_disjoint). At least [K : ℚ] rational rectangles, pairwise disjoint and each holding one root of the minimal polynomial of a generator, account for every embedding K → ℂ. Each embedding is pinned by such a datum, and two data give the same infinite place exactly when their roots are equal or conjugate.
- **Enclosures of embedded values to any precision**: [`ComplexEmbeddingDatum.exists_hasPrecision_enclosure_refine`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Enclosure/ComplexEmbedding.html#TauCeti.ComplexEmbeddingDatum.exists_hasPrecision_enclosure_refine). For every α ∈ K and every n, a fine enough refinement of the rectangle gives a rational box around σ(α) of width at most 2⁻ⁿ. It rests on the explicit bound [`norm_embedding_sub_sum_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Enclosure/ComplexEmbedding.html#TauCeti.ComplexEmbeddingDatum.norm_embedding_sub_sum_le), |σ(α) − Σ a_j w^j| ≤ 2r·Σ j|a_j|M^(j−1).
- **Isolations characterise algebraic numbers**: [`RootIsolation.nonempty_iff_isAlgebraic`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Enclosure/RootIsolation.html#TauCeti.RootIsolation.nonempty_iff_isAlgebraic). An element has a squarefree rational polynomial with a rational interval, disc or rectangle isolating it exactly when it is algebraic over ℚ. Such isolations can be taken [arbitrarily small](https://taucetiproject.org/docs/TauCeti/NumberTheory/Enclosure/RootIsolation.html#TauCeti.RootIsolation.exists_diam_lt) and, for finitely many values, [pairwise disjoint](https://taucetiproject.org/docs/TauCeti/NumberTheory/Enclosure/RootIsolation.html#TauCeti.RootIsolation.exists_pairwise_disjoint).
- **The exact equality test**: [`RootIsolation.eq_iff_exists_aeval_gcd_eq_zero`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Enclosure/RootIsolation.html#TauCeti.RootIsolation.eq_iff_exists_aeval_gcd_eq_zero). Two isolated values are equal exactly when the gcd of their polynomials has a root in the intersection of their regions, so overlap alone never certifies equality.
- **Hensel's lemma with the exact distance to the root**: [`Polynomial.hensels_lemma_with_dist`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Hensel.html#Polynomial.hensels_lemma_with_dist). Throughout the open Hensel disc the derivative has constant norm, and each point lies at distance ‖F(b)‖/‖F′(a)‖ from the root.

### Notable definitions and infrastructure

- **The three enclosure types**: [`RealEnclosure`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Enclosure/Archimedean.html#TauCeti.RealEnclosure), [`ComplexEnclosure`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Enclosure/Archimedean.html#TauCeti.ComplexEnclosure) and [`PadicEnclosure`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Enclosure/Padic.html#TauCeti.PadicEnclosure) are a rational interval, a rational box and a rational-centred p-adic ball. Each comes with absolute precision, bisection refinement on the archimedean side, and a [canonical normalized record](https://taucetiproject.org/docs/TauCeti/NumberTheory/Enclosure/Padic.html#TauCeti.PadicEnclosure.normalizedVal_eq_and_normalizedResidue_eq_iff) for balls. Every later numerical certificate is meant to be stated in these terms.
- **Root isolations**: [`RootIsolation`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Enclosure/RootIsolation.html#TauCeti.RootIsolation) and its real counterpart [`RealRootIsolation`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Enclosure/RealRootIsolation.html#TauCeti.RealRootIsolation) are the representation of exact algebraic values. A real root inside a complex box passes to a real isolation.
- **The archimedean embedding datum**: [`ComplexEmbeddingDatum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Enclosure/ComplexEmbedding.html#TauCeti.ComplexEmbeddingDatum) is how later layers will name a specific real or complex place of a number field when bounding linear forms in logarithms.

### Roadmap coverage

Layer 0 is partial. §§0.1, 0.3 and 0.4 look complete. In §0.2 the sums, products and inverses of isolated values do not appear among the listed declarations. §0.5 has the distance formula, but its integer congruence corollary z ≡ b (mod p^N) does not appear either. §§0.6–0.11 have not started: p-adic embeddings, the zero test, valuations, p-adic precision under field operations, height enclosures and coordinate covers. The listed declarations were truncated, so the gaps in §§0.2 and 0.5 are uncertain. Layers 1–6 are untouched.

## The frontier

- **p-adic embeddings pinned by Hensel data (§0.6)**: an integer a passing the Hensel test should pin an embedding K → ℚ_p and yield p-adic enclosures of σ_a(α) of any precision. The root-distance theorem and `PadicEnclosure` it needs are both in place.
- **The exact zero test (§0.7)**: the archimedean half needs only the embedding datum and box exclusion of zero, both now available. The p-adic half and the completeness statement (fine enough enclosures exclude zero) wait on §0.6.
- **Field operations on isolated values (§0.2)**: isolations of sums, products and inverses, with the result independent of the chosen presentation.
- **Valuations, p-adic precision and heights (§§0.8–0.11)**: exact valuations from p-adic enclosures, precision bookkeeping under field operations, and enclosures of the height of a number-field element. These close Layer 0 and are what Layer 2's Matveev and Yu constants consume.
- **Lattice exclusion (Layer 1)**: approximation lattices for real and p-adic linear forms and the soundness of lattice-exclusion data. Per the README, this layer draws on LLL reduction from GeometryOfNumbersAndQuadraticArithmetic.
