<!--tauceti-status:v1 {"roadmap":"TypeTwoComputability","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"c98aaa7e3f28c3c3469fc5c56c4b15f9cba9ae2026140617d3b20b20510c7cb0","roadmap":"TypeTwoComputability","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: TypeTwoComputability

This file documents the status of the TypeTwoComputability roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap is complete. All six layers have landed: the Baire-space plumbing, computation relative to advice and finite use, continuity of computable maps, the fixed interpreter with the characterization of continuity, composition with joined advice, and the Cantor-space specialization with its uniform modulus.

### Named results

- **Continuity is relative computability** — a map from `ℕ → ℕ` to itself is continuous exactly when some oracle program computes it relative to some advice stream. This is Moschovakis's Exercise 3D.21, proved here for Tau Ceti's oracle programs ([`continuous_iff_exists_type2ComputableIn`](https://taucetiproject.org/docs/TauCeti/Computability/TypeTwo/Interpreter.html#TauCeti.TypeTwo.continuous_iff_exists_type2ComputableIn)).
- **The fixed interpreter** — one program, chosen before the map, computes every continuous map on Baire space from that map's advice table, so only the advice depends on the map ([`exists_interpreter`](https://taucetiproject.org/docs/TauCeti/Computability/TypeTwo/Interpreter.html#TauCeti.TypeTwo.exists_interpreter)).
- **Computable maps are continuous** — a map computable relative to any advice is continuous. It is derived from the cylinder form of finite use for single-oracle programs ([`Type2ComputableIn.continuous`](https://taucetiproject.org/docs/TauCeti/Computability/TypeTwo/Computable.html#TauCeti.TypeTwo.Type2ComputableIn.continuous), [`exists_cylinder_mem_eval`](https://taucetiproject.org/docs/TauCeti/Computability/SingleOracle/FiniteUse.html#TauCeti.Oracle.Single.Code.exists_cylinder_mem_eval)).
- **The uniform modulus on Cantor space** — a map on `ℕ → Bool` computable relative to `p` has a modulus recursive in `p`: each output coordinate is fixed by an initial segment of the input whose length is the same for every input. Together with its converse, this gives [the Cantor-space characterization of continuity](https://taucetiproject.org/docs/TauCeti/Computability/TypeTwo/Cantor.html#TauCeti.TypeTwo.continuous_iff_exists_cantorComputableIn) ([`CantorComputableIn.exists_modulus`](https://taucetiproject.org/docs/TauCeti/Computability/TypeTwo/Cantor.html#TauCeti.TypeTwo.CantorComputableIn.exists_modulus)).
- **Composition with joined advice** — one primitive recursive operation on programs composes a computation relative to `p` with one relative to `q` into a computation of the composite relative to their join ([`exists_compose`](https://taucetiproject.org/docs/TauCeti/Computability/TypeTwo/Composition.html#TauCeti.TypeTwo.exists_compose)).

### Notable definitions and infrastructure

- **Computation relative to advice.** A program computes a map from the advice `p` when, on the join of `p` with the input, it returns every output entry. The program is fixed before the input, and the advice before both. Every theorem above is stated in these terms ([`ComputesIn`](https://taucetiproject.org/docs/TauCeti/Computability/TypeTwo/Computable.html#TauCeti.TypeTwo.ComputesIn), [`Type2ComputableIn`](https://taucetiproject.org/docs/TauCeti/Computability/TypeTwo/Computable.html#TauCeti.TypeTwo.Type2ComputableIn)).
- **The advice table.** For each output coordinate and each input prefix, the table stores the output plus one when the prefix determines it, and zero otherwise. It is the advice the interpreter consumes, and in general it is not computable ([`adviceTable`](https://taucetiproject.org/docs/TauCeti/Computability/TypeTwo/AdviceTable.html#TauCeti.TypeTwo.adviceTable)).
- **The prefix-search program.** A single oracle program, uniform in the oracle, reads longer and longer prefixes of the input and returns the first positive table entry minus one, diverging if there is none ([`exists_prefixSearch`](https://taucetiproject.org/docs/TauCeti/Computability/TypeTwo/PrefixSearch.html#TauCeti.TypeTwo.exists_prefixSearch)).

### Roadmap coverage

All six layers are done. Layer 0 provides joins, prefix codes and the pointwise continuity criterion. Layer 1 provides the definitions, finite use on cylinders and relativization of Type-2 computable maps. Layer 2 proves that computable maps are continuous. Layer 3 builds the advice table, the prefix search, the interpreter and the characterization. Layer 4 is composition with joined advice. Layer 5 is the Cantor-space characterization and the uniform modulus. The README lists no downstream consumers.

## The frontier

- **Nothing remains within scope.** Every numbered target of the README is realised in the tree.
- **Beyond the roadmap.** The README explicitly leaves partial stream maps, represented spaces, computable analysis on the reals and Weihrauch reducibility to other work. A follow-on roadmap would start from the definitions and the interpreter here.
