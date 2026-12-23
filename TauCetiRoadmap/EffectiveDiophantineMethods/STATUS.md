<!--tauceti-status:v1 {"roadmap":"EffectiveDiophantineMethods","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2","ts":"2026-12-23T00:09:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"field ops on isolations (0.2); primes 𝔭_a and product rule (0.8); 0.9-0.11; 0.7(a) coordinate test unnamed","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"3.1 as local descent-image orders; local images, exact 2-Selmer groups, height bounds, saturation and Mordell-Weil bases (3.2-3.31)","state":"partial"},{"id":"Layer 4","remaining":"everything but the Strassmann supplier (4.26): Chabauty data, Coleman and tiny integrals, residue-disc zero bounds, symmetric Chabauty","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"f9ac5b0c9bc8d93c3f8b5a553fb7caf70c702e361b0cd0d5a7435efd81d7445e","roadmap":"EffectiveDiophantineMethods","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2"}-->
# Status: EffectiveDiophantineMethods

This file documents the status of the EffectiveDiophantineMethods roadmap up until `5bfb6b7` (2026-12-23T00:09:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work so far is all in the base layer, Layer 0. It now has archimedean and p-adic embeddings pinned by exact data, enclosures of embedded values to any precision, and an exact zero test that is complete at both kinds of place. Still missing are field operations on isolated values, most of the valuation theory, p-adic precision bookkeeping and height enclosures. The lattice exclusion, logarithmic reduction, sieve and quadratic Chabauty layers have not begun.

### Named results

- **p-adic embeddings pinned by Hensel data** — an integer passing an exact two-integer Hensel check pins the unique embedding K → ℚ_p that sends the generator into the Hensel disc ([`PadicEmbeddingDatum.eq_embedding_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Enclosure/HenselEmbedding.html#TauCeti.PadicEmbeddingDatum.eq_embedding_iff)), and every embedding arises this way ([`PadicEmbeddingDatum.exists_embedding_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Enclosure/HenselEmbedding.html#TauCeti.PadicEmbeddingDatum.exists_embedding_eq)).
- **Enclosures of embedded values to any precision** — for every α ∈ K and every n, power-basis coordinates give a rational box around σ_c(α) ([`ComplexEmbeddingDatum.exists_hasPrecision_enclosure_refine`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Enclosure/ComplexEmbedding.html#TauCeti.ComplexEmbeddingDatum.exists_hasPrecision_enclosure_refine)) and a rational-centred p-adic ball around σ_a(α) ([`PadicEmbeddingDatum.exists_enclosure_prec_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Enclosure/HenselEmbedding.html#TauCeti.PadicEmbeddingDatum.exists_enclosure_prec_eq)) of absolute precision n.
- **The complete exact zero test** — α is nonzero exactly when some enclosure of one of its embeddings excludes 0, at a p-adic place ([`PadicEmbeddingDatum.ne_zero_iff_exists_zero_notMem_closedBall`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Enclosure/HenselEmbedding.html#TauCeti.PadicEmbeddingDatum.ne_zero_iff_exists_zero_notMem_closedBall)) and at an archimedean one ([`ComplexEmbeddingDatum.ne_zero_iff_exists_zero_notMem_box_enclosure_refine`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Enclosure/ComplexEmbedding.html#TauCeti.ComplexEmbeddingDatum.ne_zero_iff_exists_zero_notMem_box_enclosure_refine)).
- **The exact equality test** — two isolated algebraic values are equal exactly when the gcd of their polynomials has a root in the intersection of their regions. Overlap alone never certifies equality ([`RootIsolation.eq_iff_exists_aeval_gcd_eq_zero`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Enclosure/RootIsolation.html#TauCeti.RootIsolation.eq_iff_exists_aeval_gcd_eq_zero)).
- **Hensel's lemma with the exact distance to the root** — throughout the open Hensel disc the derivative has constant norm, and each point lies at distance ‖F(b)‖/‖F′(a)‖ from the root ([`Polynomial.hensels_lemma_with_dist`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Hensel.html#Polynomial.hensels_lemma_with_dist)).

### Notable definitions and infrastructure

- **The three enclosure types**: [`RealEnclosure`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Enclosure/Archimedean.html#TauCeti.RealEnclosure), [`ComplexEnclosure`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Enclosure/Archimedean.html#TauCeti.ComplexEnclosure) and [`PadicEnclosure`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Enclosure/Padic.html#TauCeti.PadicEnclosure) are a rational interval, a rational box and a rational-centred p-adic ball. Every later numerical certificate is stated in these terms. The p-adic ball has a canonical normalized record, which also [certifies the valuation of the enclosed number](https://taucetiproject.org/docs/TauCeti/NumberTheory/Enclosure/Padic.html#TauCeti.PadicEnclosure.valuation_eq_normalizedVal) when that valuation is below the precision.
- **Embedding data at both kinds of place**: [`ComplexEmbeddingDatum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Enclosure/ComplexEmbedding.html#TauCeti.ComplexEmbeddingDatum), a rational rectangle isolating one root, and [`PadicEmbeddingDatum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Enclosure/HenselEmbedding.html#TauCeti.PadicEmbeddingDatum), an integer passing the Hensel check. Each names a specific place of a number field in finitely many exact numbers. Layer 2 needs exactly this to state its logarithmic bounds at a chosen place.
- **Root isolations**: [`RootIsolation`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Enclosure/RootIsolation.html#TauCeti.RootIsolation) represents exact algebraic values. It can be refined arbitrarily, and it converts to an embedding datum when its region is a rectangle.

### Roadmap coverage

Layer 0 is partial:

- **Done.** §§0.1, 0.3, 0.4 and 0.6 are complete. §0.5's congruence z ≡ b (mod p^N) is proved for the minimal polynomial of a Hensel datum ([`PadicEmbeddingDatum.norm_root_sub_intCast_le_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Enclosure/HenselEmbedding.html#TauCeti.PadicEmbeddingDatum.norm_root_sub_intCast_le_iff)), which is the case the roadmap uses. It is not stated for an arbitrary polynomial.
- **Nearly done.** §0.7 is complete except the coordinate test (a), which is the injectivity of a basis and has no named statement here.
- **Partial.** §0.2 lacks sums, products and inverses of isolated values. §0.8 has only the enclosure-level valuation certificate.
- **Not begun.** §§0.9–0.11.

Layers 3 and 4 are partial only through suppliers from the wider library:

- **Layer 3.** The local doubling indices of §3.1 exist [over ℚ_p](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Point/Index/LocalField.html#WeierstrassCurve.index_range_nsmul_eq_natCard_torsionBy_mul_pow_multiplicity) and over ℝ, but are not yet restated as orders of local descent images.
- **Layer 4.** The Strassmann theorem meets §4.26.

Layers 1, 2, 5 and 6 are untouched.

## The frontier

- **Exact valuations and the primes 𝔭_a (§0.8)**: the valuation certificate for enclosures is in place, and with the new enclosures of every precision it should give valuation data for any α ≠ 0. What remains is the height-one prime 𝔭_a with its comparison to `HeightOneSpectrum.valuation`, and the product rule for valuation data.
- **Field operations on isolated values (§0.2)**: isolations of sums, products and inverses, with the result independent of the presentation chosen.
- **p-adic precision, heights and coordinate covers (§§0.9–0.11)**: precision bookkeeping under field operations, enclosures of the height of a number-field element, and finite covers of bounded-height points. These close Layer 0 and feed Layer 2's Matveev and Yu constants.
- **Logarithm enclosures (§2.1)**: exact enclosures of logarithms and arguments of embedded algebraic numbers. This is the first Layer 2 step, and both kinds of embedding datum it needs now exist.
- **Lattice exclusion (Layer 1)**: approximation lattices for real and p-adic linear forms, and the soundness of lattice-exclusion data.
