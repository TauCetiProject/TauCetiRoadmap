<!--tauceti-status:v1 {"roadmap":"DeligneWeightsAndPurity","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer DWP.0","remaining":"0.18(ii) fixed-ι decomposition, 0.15 twist tensor/dual identities, 0.19 comparisons; ι-weights in 0.9(ii), Hom in 0.13, 0.10(ii) unclear","state":"partial"},{"id":"Layer DWP.1","state":"untouched"},{"id":"Layer DWP.2","state":"untouched"},{"id":"Layer DWP.3","state":"untouched"},{"id":"Layer DWP.4","state":"untouched"},{"id":"Layer DWP.5","state":"untouched"},{"id":"Layer DWP.6","state":"untouched"},{"id":"Layer DWP.7","state":"untouched"},{"id":"Layer DWP.8","state":"untouched"},{"id":"Layer DWP.9","state":"untouched"},{"id":"Layer DWP.10","state":"untouched"}],"readme_sha":"ddc0a9906fd2016ffbf733796dfa4c721237b08cb7221aa5b6bb2ffa31d830c8","roadmap":"DeligneWeightsAndPurity","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: DeligneWeightsAndPurity

This file documents the status of the DeligneWeightsAndPurity roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work so far is confined to the foundational Layer DWP.0, the linear algebra of weights, and most of that layer is now in place. It covers Weil numbers and their integrality, `ι`-weights, `ℚ̄_ℓ ≅ ℂ`, and purity under extensions, tensor and exterior powers, finite base extension, twists and perfect pairings, as well as the decomposition by weight. Three things are still open in DWP.0: the fixed-`ι` decomposition, the identities relating twists to tensor products and duals, and the §0.19 comparisons. Nothing has landed for DWP.1–DWP.10.

### Named results

- **An algebraic closure of `ℚ_p` is isomorphic to `ℂ`.** Every algebraically closed algebraic extension of `ℚ_p` is isomorphic to `ℂ` as a field. This supplies Weil II's coefficient isomorphism `ι` ([`TauCeti.Padic.nonempty_ringEquiv_complex`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Cardinality.html#TauCeti.Padic.nonempty_ringEquiv_complex)).
- **Weil purity from `ι`-purity at every `ι`.** Take a characteristic-zero field of cardinality at most that of the continuum. An element of it is a Weil `q`-number of weight `n` exactly when every embedding into `ℂ` gives it modulus `q^{n/2}` ([`TauCeti.isWeilNumber_iff_forall_isIotaPure`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/AllEmbeddings.html#TauCeti.isWeilNumber_iff_forall_isIotaPure)). The same holds for endomorphisms.
- **Kronecker's theorem for Weil numbers.** An algebraic integer that is a Weil number of weight `0` is a root of unity ([`TauCeti.IsWeilNumber.isOfFinOrder_of_isIntegral`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/Integral.html#TauCeti.IsWeilNumber.isOfFinOrder_of_isIntegral)). An integral Weil number always has nonnegative weight.
- **Decomposition by weights.** If every characteristic root of `F` is a Weil `q`-number, then `V` is the direct sum of its `F`-stable weight parts. Each part is pure of its weight, and the decomposition is functorial ([`TauCeti.isInternal_weightPart`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/WeightDecomposition.html#TauCeti.isInternal_weightPart)). No nonzero map intertwines endomorphisms that are pure of different weights.
- **Purity under a perfect pairing.** Suppose `⟨Fx, F′y⟩ = c⟨x, y⟩` for a perfect pairing, with `c` a Weil number of weight `w`. If `F` is pure of weight `n`, then `F′` is pure of weight `w − n` ([`TauCeti.IsPure.of_compl₁₂_eq_smul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/Pairing.html#TauCeti.IsPure.of_compl₁₂_eq_smul)). The same holds for `ι`-weights.

### Notable definitions and infrastructure

- [`TauCeti.IsWeilNumber`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/Basic.html#TauCeti.IsWeilNumber) is defined through the minimal polynomial, so it does not depend on the ambient field. Together with the real `ι`-weight, it is the language of every later weight statement.
- [`TauCeti.IsPure`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/Pure.html#TauCeti.IsPure) is purity of an endomorphism, tested on characteristic roots. It is closed under subobjects, quotients and extensions, and under tensor, exterior and symmetric powers. These are the dévissage steps that later layers need.
- A [mixed](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/Mixed.html#TauCeti.IsMixed) endomorphism is one whose characteristic roots are all Weil numbers, of possibly different weights. Such an endomorphism has a [weight multiset](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/Mixed.html#TauCeti.weightMultiset). Exact sequences, tensor products, powers, twists and pairings act on it in the expected way, so these statements also apply to modules that are not pure.

### Roadmap coverage

DWP.0 is partial.

- **Done:** §§0.1–0.8, §0.11, §0.12 (base extension, [`TauCeti.isPure_pow_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/Power.html#TauCeti.isPure_pow_iff)), §0.14, §0.16 and §0.17.
- **In part:**
  - §0.9, for Weil purity and weight multisets.
  - §0.10, its trace-determination clause.
  - §0.13, for tensor products and contragredients.
  - §0.15: the weight shifts of twists and Tate twists are proved ([`TauCeti.isPure_zpow_smul_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/Twist.html#TauCeti.isPure_zpow_smul_iff)), but the tensor and dual identities for twists are not.
  - §0.18(i) and (iii).
  - §0.19: only graded purity, with its reduction to ordinary purity when `N = 0`.
- **Unclear:** the `ι`-weight half of §0.9(ii), `Hom` spaces in §0.13, and the logarithmic-derivative identity of §0.10(ii).

DWP.1 through DWP.10 are untouched. Rosati positivity for algebras with involution is in the tree ([`TauCeti.IsRosatiPositive`](https://taucetiproject.org/docs/TauCeti/Algebra/Star/Rosati.html#TauCeti.IsRosatiPositive)). A search finds no abelian-variety Weil estimate, purity theorem or hard Lefschetz in this roadmap's sense.

## The frontier

- **The fixed-`ι` decomposition (§0.18(ii)).** After extending coefficients to `Ē`, the space should split into summands indexed by real `ι`-weights. The vanishing of equivariant maps between different fixed-`ι` weights is already proved ([`TauCeti.eq_zero_of_comp_eq_of_isIotaPure`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/WeightDecomposition.html#TauCeti.eq_zero_of_comp_eq_of_isIotaPure)), so what is missing is the decomposition itself.
- **Twist bookkeeping (§0.15).** Three identities are needed in the weight language: `V^{(b)} ⊗ W^{(c)} = (V ⊗ W)^{(bc)}`, `(V^{(b)})^∨ = (V^∨)^{(b⁻¹)}`, and the rule that two successive twists compose to the twist by the product.
- **Scalar and Weil–Deligne comparisons (§0.19).** Graded purity exists, and so does a Weil–Deligne purity predicate built on it with its `N = 0` case ([`TauCeti.WeilDeligneParameter.IsPure`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/WeilDeligne/Pure.html#TauCeti.WeilDeligneParameter.IsPure)). Under the names that ArithmeticGaloisRepresentations §2.6 gives them, the supplier's natural-base predicates were not found. Neither comparison is stated.
- **Remaining clauses of §§0.9, 0.10 and 0.13.** These are the `ι`-weights along exact sequences, the eigenvalues of `u ↦ G ∘ u ∘ F⁻¹` on `Hom` spaces, and the logarithmic-derivative identity for `det(1 − tF)`.
- **The abelian-variety Frobenius adapter (§1.1).** This is the first step of DWP.1. It connects the imported Rosati involution to the `q`-Frobenius, leading to the Rosati–Frobenius identity and the Weil estimate.
