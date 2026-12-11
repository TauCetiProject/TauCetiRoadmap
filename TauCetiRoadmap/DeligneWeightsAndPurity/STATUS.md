<!--tauceti-status:v1 {"roadmap":"DeligneWeightsAndPurity","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer DWP.0","remaining":"0.2(iv) integrality, 0.6, 0.8-0.10, 0.12, 0.14-0.15, 0.17-0.19, and tensor products and general P(F) in 0.11/0.13","state":"partial"},{"id":"Layer DWP.1","state":"untouched"},{"id":"Layer DWP.2","state":"untouched"},{"id":"Layer DWP.3","state":"untouched"},{"id":"Layer DWP.4","state":"untouched"},{"id":"Layer DWP.5","state":"untouched"},{"id":"Layer DWP.6","state":"untouched"},{"id":"Layer DWP.7","state":"untouched"},{"id":"Layer DWP.8","state":"untouched"},{"id":"Layer DWP.9","state":"untouched"},{"id":"Layer DWP.10","state":"untouched"}],"readme_sha":"f1893eb3c9b1fbf068ccc6dcd790dcd878bcd9944f42095f45f8005651941cbd","roadmap":"DeligneWeightsAndPurity","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: DeligneWeightsAndPurity

This file documents the status of the DeligneWeightsAndPurity roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the foundational Layer DWP.0, the linear algebra of weights, has begun. Its core is in place: Weil numbers, fixed-embedding weights, purity of an endomorphism, the isomorphism `ℚ̄_ℓ ≅ ℂ`, and eigenvalue behaviour under inverses and pairings. The functorial half (extensions, tensor and exterior powers, decomposition by weight) is still open. Nothing has landed for DWP.1–DWP.10: there is no Rosati estimate, no zeta rationality, no purity theorem and no hard Lefschetz.

### Named results

- **An algebraic closure of `ℚ_p` is isomorphic to `ℂ`** — every algebraically closed algebraic extension of `ℚ_p` is isomorphic to `ℂ` as a field, which supplies the coefficient isomorphism `ι` of Weil II ([`TauCeti.Padic.nonempty_ringEquiv_complex`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Cardinality.html#TauCeti.Padic.nonempty_ringEquiv_complex)). A companion result extends any complex embedding of a countable subfield, such as a number field, to such an isomorphism ([`TauCeti.Padic.exists_ringEquiv_complex_apply_algebraMap`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Cardinality.html#TauCeti.Padic.exists_ringEquiv_complex_apply_algebraMap)).
- **Isomorphism of algebraically closed fields by transcendence degree** — two algebraically closed fields with the same transcendence degree over a common base are isomorphic over it ([`TauCeti.IsAlgClosed.nonempty_algEquiv_of_lift_trdeg_eq`](https://taucetiproject.org/docs/TauCeti/FieldTheory/IsAlgClosed/Embedding.html#TauCeti.IsAlgClosed.nonempty_algEquiv_of_lift_trdeg_eq)), and the isomorphism can send a given transcendental element to any prescribed one ([`Transcendental.exists_algEquiv_apply_eq`](https://taucetiproject.org/docs/TauCeti/FieldTheory/IsAlgClosed/Embedding.html#Transcendental.exists_algEquiv_apply_eq)); this is §0.5(iv).
- **Reciprocal conjugation of Weil numbers** — for rational `q`, every complex embedding sends a Weil `q`-number `α` of weight `n` to a number whose complex conjugate is `qⁿ/σ(α)` ([`TauCeti.IsWeilNumber.conj_apply`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/Basic.html#TauCeti.IsWeilNumber.conj_apply)), so `α + qⁿα⁻¹` is totally real.
- **Eigenvalues under a perfect pairing with multiplier** — if a perfect pairing satisfies `⟨Fx, F′y⟩ = c⟨x, y⟩`, the eigenvalues of `F′` are the `c/α` with multiplicity ([`LinearMap.roots_charpoly_eq_map_div_of_compl₁₂_eq_smul`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Eigenspace/Pairing.html#LinearMap.roots_charpoly_eq_map_div_of_compl₁₂_eq_smul)), and the pairing restricts to perfect pairings between the generalized eigenspaces at `α` and `c/α`.
- **Characteristic roots of the contragredient** — in the dual of a group representation, `g` has as characteristic roots the inverses of its roots in the original representation ([`Representation.aroots_charpoly_dual_apply`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Charpoly.html#Representation.aroots_charpoly_dual_apply)).

### Notable definitions and infrastructure

- [`TauCeti.IsWeilNumber`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/Basic.html#TauCeti.IsWeilNumber) is the integer-weight predicate of §0.1, defined through the minimal polynomial, so it does not depend on the ambient field. It comes with closure under products and integer powers, the change from `q` to `q^r`, and the roadmap's four discriminating checks.
- [`TauCeti.iotaWeight`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/IotaWeight.html#TauCeti.iotaWeight) is the real weight `2 log_q |ια|` along one embedding, a group homomorphism that transports along composition of embeddings. It is the language of every `ι`-mixed statement later in the roadmap.
- [`TauCeti.IsPure`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/Pure.html#TauCeti.IsPure) is purity of an endomorphism, tested on characteristic roots in any algebraically closed extension. It is stable under extension of scalars, and root multiplicities are identified with generalized-eigenspace dimensions after base change.

### Roadmap coverage

DWP.0 is partial. Done or nearly done: §0.1, §0.3 and §0.4; §0.2 apart from its integrality clause (iv); §0.5, the embeddings into `ℂ` and `ℚ̄_ℓ ≅ ℂ`; the definitions of §0.7; and the inverse and pairing statements of §§0.11, 0.13 and 0.16(i)–(iii). Untouched within DWP.0: §0.6, §§0.8–0.10, §0.12, §§0.14–0.15 and §§0.17–0.19, together with the eigenvalues of a general `P(F)` and of tensor products. DWP.1 through DWP.10 are untouched.

## The frontier

- **Weil purity from `ι`-purity at every `ι` (§0.6)** — the inputs, `ι`-weights and the extension of embeddings into `ℂ`, are now available. What remains is the equivalence itself, and its corollary for endomorphisms that are `ι`-pure for every `ι`.
- **Eigenvalues along invariant subspaces and extensions (§§0.8–0.9)** — the characteristic polynomial must be shown to factor over an `F`-stable subspace, and purity to be closed under subobjects, quotients and extensions. Every later dévissage needs this.
- **Tensor, `Hom`, exterior powers and twists (§§0.13–0.15)** — only the contragredient case of §0.13 has landed. Eigenvalues of `F ⊗ G`, of `∧^k F` and of Tate twists are still needed, along with §0.16(iv), purity of the paired space.
- **Disjoint spectra and decomposition by weight (§§0.17–0.18)** — there are no equivariant maps between different weights, and `V = ⊕ V_n` splits into pure pieces. Both use Cayley–Hamilton and coprimality, with no new prerequisite.
- **The Rosati estimate (DWP.1)** — this is independent of the purity chain, but it needs the abelian-variety Frobenius adapter from AbelianSchemesAndArithmeticModuli. None of it has started.
