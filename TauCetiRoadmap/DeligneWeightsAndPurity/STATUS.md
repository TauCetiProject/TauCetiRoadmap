<!--tauceti-status:v1 {"roadmap":"DeligneWeightsAndPurity","to_sha":"56ba3b759ecb58aa601ae69eb88ca290a115dca3","ts":"2026-12-17T14:40:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer DWP.0","remaining":"0.2(iv) integrality, 0.12 purity of F^r, 0.15 weight shifts of twists, 0.16(iv), 0.18(ii) fixed-ι decomposition, 0.19 comparisons","state":"partial"},{"id":"Layer DWP.1","state":"untouched"},{"id":"Layer DWP.2","state":"untouched"},{"id":"Layer DWP.3","state":"untouched"},{"id":"Layer DWP.4","state":"untouched"},{"id":"Layer DWP.5","state":"untouched"},{"id":"Layer DWP.6","state":"untouched"},{"id":"Layer DWP.7","state":"untouched"},{"id":"Layer DWP.8","state":"untouched"},{"id":"Layer DWP.9","state":"untouched"},{"id":"Layer DWP.10","state":"untouched"}],"readme_sha":"ddc0a9906fd2016ffbf733796dfa4c721237b08cb7221aa5b6bb2ffa31d830c8","roadmap":"DeligneWeightsAndPurity","to_sha":"56ba3b759ecb58aa601ae69eb88ca290a115dca3"}-->
# Status: DeligneWeightsAndPurity

This file documents the status of the DeligneWeightsAndPurity roadmap up until `56ba3b7` (2026-12-17T14:40:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the foundational Layer DWP.0, the linear algebra of weights, has begun, and most of it is in place. It now covers Weil numbers, `ι`-weights, `ℚ̄_ℓ ≅ ℂ`, purity and its stability under extensions, tensor products and exterior powers, Weil purity from `ι`-purity, and the decomposition by weight. Still open in DWP.0 are finite base extension for endomorphisms, the weight shifts of twists, the integrality clause and the scalar comparisons. Nothing has landed for DWP.1–DWP.10.

### Named results

- **An algebraic closure of `ℚ_p` is isomorphic to `ℂ`.** Every algebraically closed algebraic extension of `ℚ_p` is isomorphic to `ℂ` as a field. This supplies Weil II's coefficient isomorphism `ι` ([`TauCeti.Padic.nonempty_ringEquiv_complex`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Cardinality.html#TauCeti.Padic.nonempty_ringEquiv_complex)).
- **Weil purity from `ι`-purity at every `ι`.** Take a characteristic-zero field of cardinality at most that of the continuum. An element of it is a Weil `q`-number of weight `n` exactly when every embedding into `ℂ` gives it modulus `q^{n/2}` ([`TauCeti.isWeilNumber_iff_forall_isIotaPure`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/AllEmbeddings.html#TauCeti.isWeilNumber_iff_forall_isIotaPure)). The same holds for endomorphisms.
- **Decomposition by weights.** If every characteristic root of `F` is a Weil `q`-number, then `V` is the direct sum of its `F`-stable weight parts. Each part is pure of its weight, and the decomposition is functorial ([`TauCeti.isInternal_weightPart`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/WeightDecomposition.html#TauCeti.isInternal_weightPart)). No nonzero map intertwines endomorphisms that are pure of different weights.
- **Exterior powers of a pure endomorphism.** The characteristic roots of `⋀ʳ F` are the products of the `r`-element sub-multisets of those of `F`. So if `F` is pure of weight `n`, then `⋀ʳ F` is pure of weight `rn` ([`TauCeti.IsPure.exteriorPower`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/Pure.html#TauCeti.IsPure.exteriorPower)). The same holds for Galois representations pure outside a set of places.
- **Eigenvalues under a perfect pairing with multiplier.** If `⟨Fx, F′y⟩ = c⟨x, y⟩`, then the eigenvalues of `F′` are the `c/α`, with multiplicity ([`LinearMap.roots_charpoly_eq_map_div_of_compl₁₂_eq_smul`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Eigenspace/Pairing.html#LinearMap.roots_charpoly_eq_map_div_of_compl₁₂_eq_smul)).

### Notable definitions and infrastructure

- [`TauCeti.IsWeilNumber`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/Basic.html#TauCeti.IsWeilNumber) is defined through the minimal polynomial, so it does not depend on the ambient field. Together with the real `ι`-weight, it is the language of every later weight statement.
- [`TauCeti.IsPure`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/Pure.html#TauCeti.IsPure) is purity of an endomorphism, tested on characteristic roots. It is closed under subobjects, quotients and extensions, and under tensor and exterior powers. These are the dévissage steps that later layers need.
- The compound-matrix characteristic polynomial ([`Matrix.charpoly_compound_eq_companion`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Charpoly/Compound.html#Matrix.charpoly_compound_eq_companion)) is determined, over any commutative ring, by the characteristic polynomial of the original matrix. This makes exterior-power eigenvalue statements available integrally as well as over fields.

### Roadmap coverage

DWP.0 is partial.

- **Done:** §0.1, §§0.3–0.8, §0.11, §0.14, §0.17, and §0.2 apart from its integrality clause (iv).
- **In part:**
  - §0.9, for Weil purity.
  - §0.10, its trace-determination clause.
  - §0.13, for tensor products and contragredients.
  - §0.15, the eigenvalues of a scalar multiple only ([`LinearMap.charpoly_smul_eq_scaleRoots`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Charpoly/Smul.html#LinearMap.charpoly_smul_eq_scaleRoots)).
  - §0.16(i)–(iii).
  - §0.18(i) and (iii).
  - §0.19: only a predicate for purity on graded pieces, with its reduction to ordinary purity when `N = 0` ([`TauCeti.isGradedPure_iff_isPure_of_eq_bot_of_eq_top`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/GradedPure.html#TauCeti.isGradedPure_iff_isPure_of_eq_bot_of_eq_top)).
- **Not found:** §0.12 for endomorphisms, §0.16(iv), §0.18(ii) and §0.2(iv).
- **Unclear:** the `ι`-weight half of §0.9(ii), `Hom` spaces in §0.13, and the logarithmic-derivative identity of §0.10(ii).

DWP.1 through DWP.10 are untouched. A search finds no abelian-variety Weil estimate, no zeta rationality for general schemes, no purity theorem and no hard Lefschetz.

## The frontier

- **Weights under finite base extension (§0.12).** The element-level pieces are in the tree: [`TauCeti.isWeilNumber_pow_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/Basic.html#TauCeti.isWeilNumber_pow_iff), its `ι`-weight analogue, and the roots of `F^r` ([`LinearMap.aroots_charpoly_pow`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Charpoly/Aeval/Basic.html#LinearMap.aroots_charpoly_pow)). What remains is the statement that `F` is pure relative to `q` iff `F^r` is pure relative to `q^r`. It must also hold when taking powers merges eigenvalues.
- **Twists and Tate twists (§0.15).** The eigenvalues of `bF` are known. Still needed: the shift of weights by the `ι`-weight of `b`, the shift of a pure weight `n` to `n − 2r` under `V(r)`, and the compatibility of twists with tensor products and duals.
- **Paired spaces and the fixed-`ι` decomposition (§§0.16(iv), 0.18(ii)).** Two statements remain. A space perfectly paired with one pure of weight `n`, into a line of weight `w`, is pure of weight `w − n`. And `V ⊗ Ē` decomposes by real `ι`-weights.
- **Integrality of Weil numbers (§0.2(iv)).** An integral Weil number has weight `n ≥ 0`, and if its weight is `0` it is a root of unity. The README routes this through Kronecker's theorem.
- **Scalar and Weil–Deligne comparisons (§0.19).** Graded purity exists. Still needed: the identification of `IsWeilNumber` with the natural-base predicate of ArithmeticGaloisRepresentations §2.6, and the comparison with Weil–Deligne purity for nonzero `N`.
