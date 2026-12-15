<!--tauceti-status:v1 {"roadmap":"DeligneWeightsAndPurity","to_sha":"73bedd1e65d124ebe1d7c604c8c39b36bbcce7d1","ts":"2026-12-12T21:15:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer DWP.0","remaining":"0.2(iv) integrality, 0.12 base extension, 0.14 exterior powers, 0.15 twists, 0.16(iv), 0.18(ii) fixed-ι decomposition, 0.19 comparison","state":"partial"},{"id":"Layer DWP.1","state":"untouched"},{"id":"Layer DWP.2","state":"untouched"},{"id":"Layer DWP.3","state":"untouched"},{"id":"Layer DWP.4","state":"untouched"},{"id":"Layer DWP.5","state":"untouched"},{"id":"Layer DWP.6","state":"untouched"},{"id":"Layer DWP.7","state":"untouched"},{"id":"Layer DWP.8","state":"untouched"},{"id":"Layer DWP.9","state":"untouched"},{"id":"Layer DWP.10","state":"untouched"}],"readme_sha":"006e996047ae1c88a1a28e96a183e3be7eebe0d4472e6b73c63b1bb3ad84d97c","roadmap":"DeligneWeightsAndPurity","to_sha":"73bedd1e65d124ebe1d7c604c8c39b36bbcce7d1"}-->
# Status: DeligneWeightsAndPurity

This file documents the status of the DeligneWeightsAndPurity roadmap up until `73bedd1` (2026-12-12T21:15:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the foundational Layer DWP.0, the linear algebra of weights, has begun, and most of it is in place. That includes Weil numbers, `ι`-weights, `ℚ̄_ℓ ≅ ℂ`, purity of endomorphisms and its stability, Weil purity from `ι`-purity, and the decomposition of a Frobenius module by weight. Exterior powers, twists, finite base extension and the integrality clause remain open in DWP.0. Nothing has landed for DWP.1–DWP.10, so there is no Rosati estimate, no zeta rationality, no purity theorem and no hard Lefschetz.

### Named results

- **An algebraic closure of `ℚ_p` is isomorphic to `ℂ`.** Every algebraically closed algebraic extension of `ℚ_p` is isomorphic to `ℂ` as a field. This gives Weil II its coefficient isomorphism `ι` ([`TauCeti.Padic.nonempty_ringEquiv_complex`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Cardinality.html#TauCeti.Padic.nonempty_ringEquiv_complex)).
- **Weil purity from `ι`-purity at every `ι`.** Let `E` be a characteristic-zero field of cardinality at most that of the continuum. An element of `E` is a Weil `q`-number of weight `n` exactly when every embedding `E → ℂ` gives it modulus `q^{n/2}`. For `ℚ̄_ℓ` it is enough to test isomorphisms with `ℂ` ([`TauCeti.isWeilNumber_iff_forall_isIotaPure`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/AllEmbeddings.html#TauCeti.isWeilNumber_iff_forall_isIotaPure)). The endomorphism version is [`TauCeti.isPure_iff_forall_isIotaPure`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/AllEmbeddings.html#TauCeti.isPure_iff_forall_isIotaPure).
- **Decomposition by weights.** If every characteristic root of `F` is a Weil `q`-number, `V` is the direct sum of `F`-stable weight parts, each pure of its weight. The decomposition is functorial in equivariant maps ([`TauCeti.isInternal_weightPart`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/WeightDecomposition.html#TauCeti.isInternal_weightPart)).
- **Disjoint spectra.** No nonzero linear map intertwines endomorphisms that are pure of different weights. As a result, a stable subspace whose weight differs from that of its quotient has a unique stable complement ([`TauCeti.eq_zero_of_comp_eq_of_isPure`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/WeightDecomposition.html#TauCeti.eq_zero_of_comp_eq_of_isPure)).
- **Eigenvalues under a perfect pairing with multiplier.** Suppose a perfect pairing satisfies `⟨Fx, F′y⟩ = c⟨x, y⟩`. Then the eigenvalues of `F′` are the `c/α`, with multiplicity ([`LinearMap.roots_charpoly_eq_map_div_of_compl₁₂_eq_smul`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Eigenspace/Pairing.html#LinearMap.roots_charpoly_eq_map_div_of_compl₁₂_eq_smul)).

### Notable definitions and infrastructure

- [`TauCeti.IsWeilNumber`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/Basic.html#TauCeti.IsWeilNumber) is the integer-weight predicate of §0.1, defined through the minimal polynomial. It is therefore independent of the ambient field, so Galois conjugates of a Weil number are again Weil numbers. With the real `ι`-weight, it is the language of every later weight statement.
- [`TauCeti.IsPure`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/Pure.html#TauCeti.IsPure) is purity of an endomorphism, tested on characteristic roots. It is closed under subobjects, quotients and extensions ([`TauCeti.isPure_iff_restrict_and_mapQ`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/Pure.html#TauCeti.isPure_iff_restrict_and_mapQ)) and under tensor products, where weights add ([`TauCeti.IsPure.tensorProduct`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/Pure.html#TauCeti.IsPure.tensorProduct)). These are the dévissage steps that later layers need.
- [`TauCeti.weightPart`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/WeightDecomposition.html#TauCeti.weightPart) is the weight-`n` part of an endomorphism: the kernel of the weight-`n` factor of its characteristic polynomial. It is the largest stable subspace that is pure of weight `n`.

### Roadmap coverage

DWP.0 is partial.

- **Done:** §0.1, §§0.3–0.7, §0.11, §0.17, and §0.2 apart from its integrality clause (iv).
- **§0.8:** the multiplicativity of the characteristic polynomial along an invariant subspace is in the tree ([`LinearMap.charpoly_eq_charpoly_restrict_mul_charpoly_mapQ`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Charpoly/Quotient.html#LinearMap.charpoly_eq_charpoly_restrict_mul_charpoly_mapQ)).
- **§0.11:** the spectral mapping statement is also in the tree ([`LinearMap.aroots_charpoly_aeval`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Charpoly/Aeval/Basic.html#LinearMap.aroots_charpoly_aeval)).
- **Done in part:**
  - §0.9, for Weil purity.
  - §0.10, its trace-determination clause.
  - §0.13, for tensor products and contragredients.
  - §0.16(i)–(iii).
  - §0.18(i) and (iii).
- **Untouched:**
  - §0.12.
  - §§0.14–0.15.
  - §0.16(iv).
  - §0.18(ii).
  - §0.19.
- **Unclear:** the `ι`-weight half of §0.9(ii), `Hom` spaces in §0.13, and the logarithmic-derivative identity of §0.10(ii).

DWP.1 through DWP.10 are untouched. The library holds general facts about Rosati-positive elements of algebras with involution ([`TauCeti.IsRosatiPositive`](https://taucetiproject.org/docs/TauCeti/Algebra/Star/Rosati.html#TauCeti.IsRosatiPositive)). None of the abelian-variety statements of DWP.1 has landed.

## The frontier

- **Weights under finite base extension (§0.12).** At the level of single elements, powers of Weil numbers are handled ([`TauCeti.IsWeilNumber.pow`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/Basic.html#TauCeti.IsWeilNumber.pow)), and the roots of `F^r` are the `r`-th powers of the roots of `F`. What remains is the endomorphism statement: `F` is pure relative to `q` iff `F^r` is pure relative to `q^r`. It must also cover `ι`-weights, and purity must be reflected even when taking powers merges eigenvalues.
- **Exterior powers, twists and paired spaces (§§0.14–0.15, §0.16(iv)).** The eigenvalues of `∧^k F` are still needed, as are the weights of scalar and Tate twists. Purity of a space paired with a pure one is also missing.
- **Integrality of Weil numbers (§0.2(iv)).** An integral Weil number has weight `n ≥ 0`, and if its weight is `0` it is a root of unity. The README routes this through Kronecker's theorem on algebraic integers all of whose conjugates have modulus 1.
- **Fixed-`ι` decomposition and the scalar comparison (§§0.18(ii), 0.19).** Two pieces remain. The first is the decomposition of `V ⊗ Ē` by real `ι`-weights. The second identifies `IsWeilNumber` with the natural-base predicate of ArithmeticGaloisRepresentations.
- **The Rosati estimate (DWP.1).** It is independent of the purity chain but needs the abelian-variety Frobenius adapter of §1.1.
