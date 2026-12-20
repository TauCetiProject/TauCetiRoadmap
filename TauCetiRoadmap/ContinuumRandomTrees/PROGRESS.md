# Progress log: ContinuumRandomTrees

An append-only record of what landed on the ContinuumRandomTrees roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"d79cb283a5ad2e44c3a8eda827814a28a403aa2a","prs":[57398],"roadmap":"ContinuumRandomTrees","to_sha":"12b68760e4bb6a1b77c50bfda4370eb41e9e4dc6"}-->
## ContinuumRandomTrees: 2026-12-14 to 2026-12-14 (`d79cb28` to `12b6876`)

The roadmap's first contribution is the tree coded by a continuous function, along with the first of its Lipschitz bounds: [the Gromov-Hausdorff bound](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CodedTree.html#TauCeti.ghDist_codedTree_le) `d_GH(T_g, T_h) ≤ 2 ‖g − h‖∞`, Le Gall's Lemma 2.4, for every pair of continuous functions on `[0, 1]` (TauCeti#57398). Its proof compares the two pseudometrics pointwise. The coded distance `d_g(s, t) = g(s) + g(t) − 2 min g` moves by at most `4 ‖g − h‖∞` ([the perturbation bound](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CodedTree.html#TauCeti.abs_codingDist_sub_codingDist_le)), and the correspondence that pairs the images of each time then has small distortion.

Behind the bound sits all of the roadmap's target 2.1. The [coded tree](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CodedTree.html#TauCeti.CodedTree) `T_g` is defined as the separation quotient of `[0, 1]` under `d_g`, whose [triangle inequality](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CodedTree.html#TauCeti.codingDist_triangle) is proved for every continuous `g`. It comes with its continuous, surjective projection, its root, and a universal property for descending functions to the quotient. It is compact, and its [mass measure](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CodedTree.html#TauCeti.CodedTree.mass), the image of Lebesgue measure, charges every nonempty open set. A small measure-theoretic lemma about pulling open-positive measures back to closed intervals supports that last fact.

Nothing yet says that `T_g` is a real tree. Real trees themselves (Layer 1) have not been started. The rooted Gromov-Hausdorff-Prokhorov bound `6 ‖g − h‖∞` and the measurability and scaling of the coding are not here either. Those need the class `codedTreeClass` in the rooted measured class space, and neither exists yet.
