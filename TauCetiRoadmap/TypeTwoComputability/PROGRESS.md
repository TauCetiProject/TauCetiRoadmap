# Progress log: TypeTwoComputability

An append-only record of what landed on the TypeTwoComputability roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"3b304ee788358edd153b3896615e87ca2c901eff","prs":[58583],"roadmap":"TypeTwoComputability","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
## TypeTwoComputability: 2026-12-12 to 2026-12-13 (`3b304ee` to `5979d7e`)

The roadmap's first contribution completes Layer 0, the plumbing on Baire space that every later layer runs on. The headline is [the continuity criterion](https://taucetiproject.org/docs/TauCeti/Computability/TypeTwo/Basic.html#TauCeti.TypeTwo.continuous_iff_forall_exists_cylinder): a map from `ℕ → ℕ` to itself is continuous exactly when each output entry at each input is fixed by some finite prefix of that input (TauCeti#58583). It is pointwise, as the roadmap intends. The uniform version is left for Cantor space in Layer 5.

Alongside it come the two encodings the interpreter will need. The [join](https://taucetiproject.org/docs/TauCeti/Computability/TypeTwo/Basic.html#TauCeti.TypeTwo.join) of an advice stream and an input stream reads the advice at even addresses and the input at odd ones, and [sends agreement below `m` to agreement below `2m`](https://taucetiproject.org/docs/TauCeti/Computability/TypeTwo/Basic.html#TauCeti.TypeTwo.join_mem_cylinder). The [prefix code](https://taucetiproject.org/docs/TauCeti/Computability/TypeTwo/Basic.html#TauCeti.TypeTwo.prefixCode) packs the first `m` entries of a stream into one natural number, and [two streams have equal codes exactly when they agree below `m`](https://taucetiproject.org/docs/TauCeti/Computability/TypeTwo/Basic.html#TauCeti.TypeTwo.prefixCode_eq_iff). Nothing yet defines computability relative to advice, so Layers 1 to 5 have not begun.
