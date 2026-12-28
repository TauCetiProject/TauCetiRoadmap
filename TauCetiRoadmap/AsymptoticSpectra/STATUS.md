<!--tauceti-status:v1 {"roadmap":"AsymptoticSpectra","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.3 (compactness, asymptotic rank and subrank); the spectrum of an ordered semiring as its order ring homomorphisms to ℝ (1.1)","state":"partial"},{"id":"Layer 2","remaining":"cohomLE as a Strassen preorder, graph rank/subrank, Shannon capacity, theta and fractional clique cover","state":"partial"},{"id":"Layer 3","remaining":"flattening ranks as spectral points and the two-party case (3.2); ofHolor (3.1); 2^ω as asymptotic rank of ⟨2,2,2⟩ (3.3, needs 1.3)","state":"partial"}],"readme_sha":"26bce2a2cd5236794048b80c8b634d7a440fad5fbd6e56697dc6cdd1aae43396","roadmap":"AsymptoticSpectra","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: AsymptoticSpectra

This file documents the status of the AsymptoticSpectra roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 reaches its main theorem, Strassen's duality theorem, but asymptotic rank and subrank (milestone 1.3) have not begun. The tensor layer is well advanced: restriction is a Strassen preorder whose rank is tensor rank, and the exponent ω satisfies `2 ≤ ω ≤ log₂ 7`. What it lacks is flattening ranks as spectral points and the identification of `2^ω` as an asymptotic rank. The graph layer has its carrier and preorder and no theorems.

### Named results

- **Strassen's duality theorem**: for a Strassen preorder, `a ≲ b` holds in the asymptotic preorder exactly when `φ a ≤ φ b` for every point of the asymptotic spectrum ([`asympLE_iff_forall_mem_asymptoticSpectrum`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/AsymptoticSpectrum/Duality.html#TauCeti.asympLE_iff_forall_mem_asymptoticSpectrum)). A separating spectral point ([`exists_mem_asymptoticSpectrum_lt`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/AsymptoticSpectrum/Duality.html#TauCeti.exists_mem_asymptoticSpectrum_lt)) shows the spectrum is never empty.
- **The asymptotic preorder is a closed Strassen preorder**: the relation `aⁿ ≤ 2^(o(n)) bⁿ` is again a Strassen preorder, and taking it twice gives nothing new ([`isStrassenPreorder_asympLE`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/AsymptoticSpectrum/AsymptoticPreorder.html#TauCeti.isStrassenPreorder_asympLE)).
- **Restriction of tensors is a Strassen preorder**: with at least two parties, and over any semifield rather than only a field, restriction with direct sum, Kronecker product and unit tensors satisfies Strassen's axioms ([`isStrassenPreorder_restrictLE`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/StrassenPreorder.html#TauCeti.CoordTensor.isStrassenPreorder_restrictLE)). Its rank, the least `r` with `t ≤ ⟨r⟩`, is the tensor rank ([`tensorRank_eq_sInf_restrictLE_unaryCast`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/Basic.html#TauCeti.CoordTensor.tensorRank_eq_sInf_restrictLE_unaryCast)).
- **Strassen's bound on the exponent of matrix multiplication**: Strassen's identity writes the `2 × 2` matrix multiplication tensor as seven products, which gives ω ≤ log₂ 7 over any commutative ring ([`matMulExponent_le_logb_two_seven`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/MatMulExponent.html#TauCeti.CoordTensor.matMulExponent_le_logb_two_seven)). Flattening gives 2 ≤ ω over any nontrivial commutative semiring ([`two_le_matMulExponent`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/MatMulExponent.html#TauCeti.CoordTensor.two_le_matMulExponent)).
- **The bound of Bini, Capovani, Lotti and Romani**: a border-rank argument improves the upper bound to ω ≤ 3 log₁₂ 10 ([`matMulExponent_le_three_mul_logb_twelve_ten`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/Bini.html#TauCeti.CoordTensor.matMulExponent_le_three_mul_logb_twelve_ten)). The roadmap does not ask for this.

### Notable definitions and infrastructure

- **Strassen preorders** ([`IsStrassenPreorder`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/AsymptoticSpectrum/StrassenPreorder.html#TauCeti.IsStrassenPreorder)) require the semiring laws only up to `a ≤ b ≤ a`. Graphs and tensors are then instances without passing to isomorphism classes.
- **The asymptotic spectrum** ([`asymptoticSpectrum`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/AsymptoticSpectrum/Spectrum.html#TauCeti.asymptoticSpectrum)) consists of the monotone maps to ℝ that preserve addition, multiplication and one.
- **Coordinate tensors** ([`CoordTensor`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/Basic.html#TauCeti.CoordTensor)) come with restriction, tensor rank, flattenings and border rank, and with the square and rectangular matrix multiplication tensors.

### Roadmap coverage

**Layer 1 is partial.** Milestone 1.2, duality and nonemptiness, is done. Milestone 1.1 is done except for identifying the spectrum of an Archimedean ordered semiring with its order ring homomorphisms to ℝ. Milestone 1.3 is untouched: the tree has no abstract rank or subrank, no asymptotic rank or subrank, and no compactness of the spectrum.

**Layer 2 is partial** only in the sense that [`FinGraph`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/AsymptoticSpectrum/Graph.html#TauCeti.FinGraph) and the cohomomorphism preorder are defined. None of the following is in the tree:
- that this preorder is a Strassen preorder;
- graph rank and subrank;
- the Shannon capacity theorem;
- theta's additivity and its membership in the spectrum;
- the fractional clique cover number.

**Layer 3 is partial.**
- 3.1 is done except for the comparison with Mathlib's holors (`ofHolor`, `tensorRank_ofHolor`), which is absent.
- In 3.2, flattening ranks are defined and bounded by border rank. The rest of the milestone is absent: flattening ranks as spectral points, their monotonicity under restriction, and the two-party classification.
- 3.3 is done except that `2^ω` is the asymptotic rank of `⟨2, 2, 2⟩`, which needs 1.3.

## The frontier

- **Asymptotic rank and subrank** (1.3): define rank and subrank, prove that the spectrum is compact, and identify asymptotic rank and subrank as the extreme spectral values via Fekete's lemma. This also unblocks `2^ω` in 3.3 and the Shannon capacity in 2.1.
- **Flattening ranks as spectral points** (3.2): prove that flattening rank is monotone under restriction (the roadmap's Lemma G), additive and multiplicative. The last two need block-diagonal and Kronecker rank lemmas. Then show that for two parties matrix rank is the only spectral point. `flatRank` already exists.
- **Graphs as a Strassen preorder** (2.1): prove that `cohomLE` on `FinGraph` is a Strassen preorder, and compute a graph's rank and subrank as its clique cover number and independence number. The Shannon capacity then follows once 1.3 is in.
- **The theta function as a spectral point** (2.2): the supplier already provides [multiplicativity of ϑ under the strong product](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LovaszTheta/StrongProduct.html#SimpleGraph.lovaszTheta_strongProd). What remains is additivity under disjoint union and monotonicity for `cohomLE`, which need 2.1's Strassen-preorder instance.
- **The spectrum of an ordered semiring** (1.1): show that the spectrum of an Archimedean ordered semiring is its set of order ring homomorphisms to ℝ. A short addition now that the spectrum exists.
