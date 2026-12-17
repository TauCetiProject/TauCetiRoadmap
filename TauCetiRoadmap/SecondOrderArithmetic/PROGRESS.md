# Progress log: SecondOrderArithmetic

An append-only record of what landed on the SecondOrderArithmetic roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"600368bdacb8f3347c2d8ab410921f0240ca0417","prs":[60895],"roadmap":"SecondOrderArithmetic","to_sha":"065d36b321dbe968ff5cf845f6f55a8cce0ac8b9"}-->
## SecondOrderArithmetic: 2026-12-17 to 2026-12-17 (`600368b` to `065d36b`)

The first work under this roadmap is an arithmetic account of relative computation, landed in TauCeti#60895. A [valid trace](https://taucetiproject.org/docs/TauCeti/Computability/SingleOracle/Trace.html#TauCeti.Oracle.Single.Code.ValidTrace) is a finite list of (program, input, output) entries in which each entry is justified by one of the nine instructions of a single-oracle program, using only earlier entries and explicitly bounded witnesses. Soundness and completeness give [evaluation as the existence of a valid trace](https://taucetiproject.org/docs/TauCeti/Computability/SingleOracle/Trace.html#TauCeti.Oracle.Single.Code.mem_eval_iff_exists_validTrace). From this come two characterizations: [one set is Turing reducible to another](https://taucetiproject.org/docs/TauCeti/Computability/SingleOracle/Trace.html#TauCeti.Oracle.Single.Code.turingReducible_oracle_iff_exists_validTrace) exactly when some program has valid traces relative to the second set that output 1 on the first set and 0 off it, and [a predicate is Σ⁰₁ relative to Z](https://taucetiproject.org/docs/TauCeti/Computability/Hierarchy/One.html#TauCeti.ArithmeticalHierarchy.isSigma_one_iff_exists_validTrace) exactly when it is the set of inputs on which some program has a valid trace relative to Z.

Supporting lemmas cover determinism of traces, monotonicity under extending the oracle, and the use principle (a trace depends on the oracle only at the inputs it queries), along with explicit numbering of program codes. This is groundwork for the definability bridge of 3.1, which relates c.e. and Turing-computable sets to Σ⁰₁- and Δ⁰₁-definable sets in ω-models. The roadmap's own objects are not yet in the tree: there is no two-sorted language, no RCA₀ or ACA₀, and no Turing ideals or Scott sets.
