# Progress log: LocallyConvexDuality

An append-only record of what landed on the LocallyConvexDuality roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"b037010765fb6783e4d1309aecd6e1c469544da7","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#13063"],"roadmap":"LocallyConvexDuality","to_sha":"268e28a4cce8667d4dcb4929416c9293537510ea"}-->
## LocallyConvexDuality: 2026-12-07 to 2026-12-07 (`b037010` to `268e28a`)

The first results of this roadmap are in, and they are the opening section of the duality layer. The [bipolar theorem for an arbitrary pairing](https://taucetiproject.org/docs/TauCeti/Analysis/LocallyConvex/Bipolar.html#LinearMap.flip_polar_polar) says that for a pairing `B` of `E` and `F`, with `E` carrying its weak topology `σ(E, F)`, the bipolar of a set is its weakly closed absolutely convex hull, with zero added. Tau Ceti already had this for a locally convex space and its dual, and the new theorem extends it to any pairing (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/13063). The same work proves that [a real or complex topological vector space is polynormable exactly when it is locally convex](https://taucetiproject.org/docs/TauCeti/Analysis/LocallyConvex/Polynormable.html#TauCeti.polynormableSpace_iff_locallyConvexSpace). The roadmap's conventions rely on this equivalence, which lets its theorems assume Mathlib's seminorm-based class and still apply to Mathlib's convexity-based one.

Two supporting facts about weak topologies came with it: such a topology is [given by the seminorms `x ↦ ‖B x y‖`](https://taucetiproject.org/docs/TauCeti/Analysis/LocallyConvex/IsWeak.html#LinearMap.IsWeak.withSeminorms), and [every continuous linear functional on it is evaluation at some `y : F`](https://taucetiproject.org/docs/TauCeti/Analysis/LocallyConvex/IsWeak.html#LinearMap.IsWeak.eval_surjective). §0.1 also asks for a comparison of real and `𝕜`-local convexity on spaces with a compatible real structure, and none of the new declarations states that comparison. The rest of the duality layer has not started yet: polar topologies, Alaoglu–Bourbaki, Mackey's theorem and Mackey–Arens.
