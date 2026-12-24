<!--tauceti-status:v1 {"roadmap":"DegreeTheory","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.4: define IsExactPair, IsMinimal and IsMinimalPair on SetDegree, with their Checks","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"955e9aca6c1988634509d5d27bd9fbe74a5147b708fc3effcb74302fc66e58bd","roadmap":"DegreeTheory","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: DegreeTheory

This file documents the status of the DegreeTheory roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0, the degree structures, is done except for three definitions in §0.4. The set degrees, their jump, `0′` and the c.e. degrees are all in place, along with the oracle-extension lemmas that justify working over sets. No finite-extension, perfect-tree or infinite-injury construction has landed, so Layers 1–4 have not begun.

### Named results

- **No set degree is minimal among partial degrees** ([`Set.not_bot_covBy_toAntisymmetrization_oracle`](https://taucetiproject.org/docs/TauCeti/Computability/SetDegree.html#Set.not_bot_covBy_toAntisymmetrization_oracle)). Below every noncomputable set there is a [partial-function degree strictly between it and ⊥](https://taucetiproject.org/docs/TauCeti/Computability/SetDegree.html#TauCeti.exists_toAntisymmetrization_mem_Ioo_oracle), so minimal degrees have to be stated in the set degrees.
- **A partial degree that bounds no nonzero set degree** ([`TauCeti.exists_bot_lt_forall_toAntisymmetrization_oracle_eq_bot_of_le`](https://taucetiproject.org/docs/TauCeti/Computability/SetDegree.html#TauCeti.exists_bot_lt_forall_toAntisymmetrization_oracle_eq_bot_of_le)): the function that is zero off the halting set, and undefined on it, is not partial computable, yet every set it computes is computable.
- **Constant simulation** ([`TuringReducible.partrec_of_le_const`](https://taucetiproject.org/docs/TauCeti/Computability/TuringDegree.html#TuringReducible.partrec_of_le_const)): a total function reducible to an oracle that some constant function extends is partial computable. It rests on **oracle extension** ([`Nat.RecursiveIn.exists_recursiveIn_ge`](https://taucetiproject.org/docs/TauCeti/Computability/RecursiveIn.html#Nat.RecursiveIn.exists_recursiveIn_ge)).
- **The cardinality of `D`** ([`TauCeti.SetDegree.mk_eq_continuum`](https://taucetiproject.org/docs/TauCeti/Computability/SetDegree.html#TauCeti.SetDegree.mk_eq_continuum)): there are continuum many set degrees, and [each has only countably many below it](https://taucetiproject.org/docs/TauCeti/Computability/SetDegree.html#TauCeti.SetDegree.countable_Iic).
- **The c.e. degrees are not linearly ordered** ([`TauCeti.SetDegree.exists_isCE_incompRel`](https://taucetiproject.org/docs/TauCeti/Computability/SetDegree.html#TauCeti.SetDegree.exists_isCE_incompRel)): the Friedberg–Muchnik theorem, restated in the set degrees.

### Notable definitions and infrastructure

- **The set degrees** [`TauCeti.SetDegree`](https://taucetiproject.org/docs/TauCeti/Computability/SetDegree.html#TauCeti.SetDegree) are the carrier `D` for every later theorem. They form a join-semilattice with a least element, and the order on the degree of each set is Turing reducibility.
- **The jump** [`TauCeti.SetDegree.jump`](https://taucetiproject.org/docs/TauCeti/Computability/SetDegree.html#TauCeti.SetDegree.jump) and **`0′`** [`TauCeti.SetDegree.zeroJump`](https://taucetiproject.org/docs/TauCeti/Computability/SetDegree.html#TauCeti.SetDegree.zeroJump) are compatible with the jump of sets. They are strictly inflationary and monotone, and the iterated jumps form a strictly increasing sequence, which is the input to the exact-pair corollary that `D` is not a lattice.
- **The c.e. degrees** [`TauCeti.SetDegree.IsCE`](https://taucetiproject.org/docs/TauCeti/Computability/SetDegree.html#TauCeti.SetDegree.IsCE) lie below `0′`, contain ⊥ and `0′`, and are closed under joins. They form the structure `R` that Layer 4 studies.

### Roadmap coverage

Layer 0 is partial. §§0.1–0.3 are done, including the Checks for §§0.1–0.2 and the Friedberg–Muchnik Check for §0.3. §0.4 remains: a search of the tree index finds no `IsExactPair`, `IsMinimal` or `IsMinimalPair` on the set degrees. Layers 1, 2, 3 and 4 are untouched. The index has no 1-generic sets, function trees or splitting trees, no trees of strategies, true stages or normalized uses, and none of the jump, density or minimal-pair theorems. The finite-injury machinery in the tree (initialization bounds, Sacks's cone-avoiding simple set) belongs to ComputabilityTheory. It is not this roadmap's Layer 3.

## The frontier

- **§0.4 predicates.** Define `IsExactPair`, `IsMinimal` (`⊥ ⋖ d`) and `IsMinimalPair` on `SetDegree`, and prove their Checks. Every later layer needs these.
- **1-generic sets (§1.1).** A `1`-generic set below `0′`, built by finite extensions, together with its lowness (`G′ ≡_T G ⊕ ∅′`) and the very independence of its columns. Cone avoidance, the embedding of countable partial orders and Shoenfield inversion all start here.
- **Trees of strategies and the true path (§3.1).** This uses Mathlib only and is independent of Layers 0–2, so it can proceed in parallel. It is the base for Miller's outcome tree and the Lachlan–Yates minimal pair.
- **True stages and permanent commitments (§3.4).** These are the only infrastructure the Sacks jump theorem (§4.1) needs beyond Layer 0, and they need only ComputabilityTheory §1.2.
- **Function trees and splitting (§2.1).** The Computation Lemma and the density of splitting and non-splitting trees come first. Spector's and Sacks's minimal degrees follow, and they need the §0.4 predicates.
