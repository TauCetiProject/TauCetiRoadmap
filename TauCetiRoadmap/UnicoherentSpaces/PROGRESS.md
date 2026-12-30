# Progress log: UnicoherentSpaces

An append-only record of what landed on the UnicoherentSpaces roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"23066c206f06e6e922b63bea0ef34bc050416f11","prs":[73968],"roadmap":"UnicoherentSpaces","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
## UnicoherentSpaces: 2026-12-29 to 2026-12-29 (`23066c2` to `400c973`)

The roadmap's first contribution is the complement lemma of §2.1, which does not need unicoherence: in a preconnected space, removing from the whole space one connected component of the complement of a preconnected set leaves a preconnected set ([`IsPreconnected.compl_connectedComponentIn_compl`](https://taucetiproject.org/docs/TauCeti/Topology/Connected/Complement.html#IsPreconnected.compl_connectedComponentIn_compl)) (TauCeti#73968). It is deduced, as the roadmap plans, from the statement that if a preconnected set `c` has complement `a ∪ b`, with neither piece meeting the closure of the other, then `c ∪ b` is preconnected ([`IsPreconnected.union_of_compl_eq_union`](https://taucetiproject.org/docs/TauCeti/Topology/Connected/Complement.html#IsPreconnected.union_of_compl_eq_union)). Both also come in a version relative to an ambient preconnected set `D` in place of the whole space, such as [`IsPreconnected.sdiff_connectedComponentIn_sdiff`](https://taucetiproject.org/docs/TauCeti/Topology/Connected/Complement.html#IsPreconnected.sdiff_connectedComponentIn_sdiff). They rest on a new criterion: a set containing a preconnected subset `k` is preconnected unless it splits into two separated nonempty pieces, one of which contains `k` ([`IsPreconnected.of_forall_not_separated`](https://taucetiproject.org/docs/TauCeti/Topology/Connected/Clopen.html#IsPreconnected.of_forall_not_separated)).

The predicate `UnicoherentSpace` itself has not landed, so nothing yet depends on unicoherence. Every later target in the roadmap is still open, from the class and its basic forms through the frontier theorems, the Phragmén–Brouwer property and continuous logarithms.
