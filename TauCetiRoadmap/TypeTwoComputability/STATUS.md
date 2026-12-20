<!--tauceti-status:v1 {"roadmap":"TypeTwoComputability","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"define ComputesIn/Type2ComputableIn on joins; finite use on cylinders; relativization via query substitution","state":"untouched"},{"id":"Layer 2","remaining":"maps computable relative to some advice are continuous (§2.1)","state":"untouched"},{"id":"Layer 3","remaining":"advice table, prefix-search program, the fixed interpreter and the continuity characterization","state":"untouched"},{"id":"Layer 4","remaining":"composition of computations with joined advice via query substitution","state":"untouched"},{"id":"Layer 5","remaining":"Cantor-space specialization and the uniform modulus recursive in the advice","state":"untouched"}],"readme_sha":"c98aaa7e3f28c3c3469fc5c56c4b15f9cba9ae2026140617d3b20b20510c7cb0","roadmap":"TypeTwoComputability","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: TypeTwoComputability

This file documents the status of the TypeTwoComputability roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 (joins, prefix codes and the continuity criterion on Baire space) is done. Nothing from Layers 1 to 5 has landed yet: there is no Type-2 computability relative to an advice stream, no continuity theorem for computable maps, no interpreter and no Cantor-space specialization.

### Named results

- **The continuity criterion on Baire space**: a map `F : (ℕ → ℕ) → ℕ → ℕ` is continuous exactly when, for every input `x` and output coordinate `n`, the value `F x n` is fixed on some cylinder around `x`. This is the bridge that both directions of the eventual characterization cross ([`continuous_iff_forall_exists_cylinder`](https://taucetiproject.org/docs/TauCeti/Computability/TypeTwo/Basic.html#TauCeti.TypeTwo.continuous_iff_forall_exists_cylinder)).

### Notable definitions and infrastructure

- **The join of two streams.** This interleaves an advice stream (even addresses) with an input stream (odd addresses), so that every computation of a map runs on a single oracle. It comes with the fact that agreement of inputs below `m` gives agreement of joins below `2m`, which is what Layer 2 needs to move finite use from the oracle back to the input ([`join`](https://taucetiproject.org/docs/TauCeti/Computability/TypeTwo/Basic.html#TauCeti.TypeTwo.join), [`join_mem_cylinder`](https://taucetiproject.org/docs/TauCeti/Computability/TypeTwo/Basic.html#TauCeti.TypeTwo.join_mem_cylinder)).
- **Prefix codes.** A finite prefix of a stream is encoded as one natural number, and equal codes mean equal lengths and agreement below that length. These codes will be the addresses of the Layer 3 advice table ([`prefixCode`](https://taucetiproject.org/docs/TauCeti/Computability/TypeTwo/Basic.html#TauCeti.TypeTwo.prefixCode), [`prefixCode_eq_iff`](https://taucetiproject.org/docs/TauCeti/Computability/TypeTwo/Basic.html#TauCeti.TypeTwo.prefixCode_eq_iff)).

### Roadmap coverage

Layer 0 is done: §0.1 joins, §0.2 prefix codes and §0.3 the continuity criterion. Layers 1 to 5 are untouched. A search of the tree finds no declarations for computation relative to advice, cylinder-form finite use, the advice table, the prefix-search program, the interpreter, composition with joined advice, or the Cantor-space modulus. The suppliers these layers name are present in the tree, so none of them is blocked from outside. These include the single-oracle use principle ([`evaln_eq_some_of_eqOn`](https://taucetiproject.org/docs/TauCeti/Computability/SingleOracle/Evaln.html#TauCeti.Oracle.Single.Code.evaln_eq_some_of_eqOn)), completeness and soundness of bounded evaluation, the uniform program for partial recursive functions, and query substitution.

## The frontier

- **Computation relative to advice (§1.1).** Define `ComputesIn`, `Type2ComputableIn` and `Type2Computable` on top of `join`. This is pure definition work, and everything else waits on it.
- **Finite use in cylinder form (§1.2).** Restate the existing use principle for total oracles: a value produced against `O` persists on some cylinder around `O`.
- **Computable maps are continuous (§2.1).** Combine finite use, the join cylinder lemma and the continuity criterion. With Layer 0 in place, this needs only Layer 1.
- **The advice table and the prefix-search program (§§3.1–3.2).** Build one oracle program, uniform in the oracle, that searches the prefixes of the input for the first positive table entry. This is the main construction of the roadmap, and the interpreter and the characterization (§§3.3–3.4) follow from it.
- **Composition and relativization (§§1.3, 4.1).** Query substitution is already available, so these can proceed in parallel with Layer 3 once §1.1 exists.
