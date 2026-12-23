<!--tauceti-status:v1 {"roadmap":"MatroidZetaFunctions","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"flag cones σ_F and their support identification with the Bergman fan; the global, local and reduced zeta series of §1.2 and χ̄","state":"partial"},{"id":"Layer 2","state":"untouched"}],"readme_sha":"402053a50efb908d8ad24c2124e7154f3c3b98d94a90eb223d71074f9c2b4209","roadmap":"MatroidZetaFunctions","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: MatroidZetaFunctions

This file documents the status of the MatroidZetaFunctions roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of §1.1 is done: the initial matroid M_w with its exchange theorem, the Bergman fan, the flag matroids M_F with their independence from the choice of weight, and the direct-sum decomposition. What remains in §1.1 is the flag cones as explicit sets. The three zeta series of §1.2 and all of Layer 2 have not begun.

### Named results

- **Direct-sum decomposition of flag matroids**: for a chain ending in the ground set, M_F is the direct sum of the successive minors M|F/predecessor(F) on the successive differences ([`Matroid.flagInitial_eq_disjointSigma`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Initial/Decomposition.html#Matroid.flagInitial_eq_disjointSigma)). Flags that omit E are handled by adjoining E ([`Matroid.flagInitial_eq_disjointSigma_insert_ground`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Initial/Decomposition.html#Matroid.flagInitial_eq_disjointSigma_insert_ground)).
- **Flag weights give one initial matroid**: every positive combination of indicators along a chain gives the same initial matroid ([`Matroid.initial_sum_indicator`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Initial/Flag.html#Matroid.initial_sum_indicator)). This makes M_F well defined on the relative interior of σ_F. It follows from the fact that M_w depends only on the order w induces on the ground set ([`Matroid.initial_congr`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Initial.html#Matroid.initial_congr)).
- **Exchange for maximum-weight bases**: the maximizing bases satisfy the basis exchange axiom, so they are the bases of a matroid ([`Matroid.isMaxWeightBase_exchange`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/MaxWeightBase.html#Matroid.isMaxWeightBase_exchange)).
- **Looplessness of flag matroids**: M_F is loopless exactly when M is loopless and every member of the flag is a flat ([`Matroid.flagInitial_loopless_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Initial/Flag.html#Matroid.flagInitial_loopless_iff)). For a general weight, M_w is loopless exactly when every upper level set of w is a flat ([`Matroid.initial_loopless_iff_forall_isFlat`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Initial.html#Matroid.initial_loopless_iff_forall_isFlat)).
- **Constant-shift invariance**: adding a constant to w leaves M_w unchanged, ground set included ([`Matroid.initial_add_const`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Initial.html#Matroid.initial_add_const)).

### Notable definitions and infrastructure

- **The initial matroid** [`Matroid.initial`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Initial.html#Matroid.initial): M_w on the full ground set of M, with loops retained. Every flag matroid, and every coefficient of the zeta series to come, is built from it.
- **The flag matroid** [`Matroid.flagInitial`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Initial/Flag.html#Matroid.flagInitial), defined as the initial matroid of Σ_F 1_F. Its bases are the bases of M that meet each flag member in a basis of it. Together with the Bergman fan [`Matroid.bergmanFan`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Initial.html#Matroid.bergmanFan), it supplies the terms χ_(M_F) of the flag expansion in §2.1.
- **A matroid characteristic polynomial** [`Matroid.characteristicPolynomial`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/CharacteristicPolynomial/Basic.html#Matroid.characteristicPolynomial), in Whitney's subset form, with a flats/Möbius expansion for loopless matroids ([`Matroid.characteristicPolynomial_eq_sum_flats`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/CharacteristicPolynomial/Flats.html#Matroid.characteristicPolynomial_eq_sum_flats)). It was supplied from outside this roadmap. It removes the blocker that the previous snapshot named for §1.2.

### Roadmap coverage

Layer 1 is partial. In §1.1, the exchange theorem, M_w with shift invariance, the Bergman fan, the flag matroids M_F with independence from the weight, the loop and looplessness criteria, and the direct-sum formula are done. Not found in the tree: the flag cones σ_F as subsets of weight space, and a stated identification of their supports with the nonnegative Bergman fan and its minimum-zero boundary. The level-set criterion above carries most of the content of that identification. §1.2 is untouched: the tree has no global, local or reduced zeta series, no reduced characteristic polynomial χ̄, and no quotient normalization. Layer 2 is untouched. A search found no flag expansion, no divisibility of χ_(M_F) by (q−1)^|F|, no matroid Chow ring, no functional equation and no topological zeta function.

## The frontier

- **The three zeta series (§1.2)**: construct Z_M, Z_M^0 and Z̄_M with coefficients in Laurent polynomials in q, using the characteristic polynomial now in the tree and the minimum-zero representative for quotient weights. Then prove finiteness of each coefficient and the relations of [JKU] Proposition 3.3. The reduced polynomial χ̄ = χ/(q−1) also has to be defined.
- **Flag cones and fan supports**: define σ_F, then state that for loopless M the union of the flag fans of flags of flats is the nonnegative Bergman fan. The theorems on the level-set criterion and the looplessness of flag matroids are the inputs.
- **Divisibility of χ_(M_F) by (q−1)^|F|**: the direct-sum decomposition reduces this to multiplicativity of χ over direct sums and one factor of q−1 per loopless summand. It is the first step of §2.1.
- **Finite flag expansion (§2.1)**: identify the formal expansions with the actual series through unimodular flag cones, which gives rationality. This needs §1.2.
- **Reduced functional equation (§2.2)**: this needs a matroid Chow ring with its monomial basis and Poincaré duality. It is still the largest construction in the roadmap, and the tree has nothing toward it.
