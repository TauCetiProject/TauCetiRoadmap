<!--tauceti-status:v1 {"roadmap":"LocallyConvexDuality","to_sha":"268e28a4cce8667d4dcb4929416c9293537510ea","ts":"2026-12-07T03:28:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"polar topologies, Alaoglu–Bourbaki, Mackey's theorem, Mackey–Arens, transposes; the real vs 𝕜 local convexity comparison of §0.1","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"f9e0f2f60be6d81e0fec91dc5df61223ce3b7bd5c834c93eda128f25b62d2341","roadmap":"LocallyConvexDuality","to_sha":"268e28a4cce8667d4dcb4929416c9293537510ea"}-->
# Status: LocallyConvexDuality

This file documents the status of the LocallyConvexDuality roadmap up until `268e28a` (2026-12-07T03:28:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the first section of Layer 0 has landed: the bipolar theorem for a general pairing and the equivalence of the two notions of local convexity. Nothing from Layers 1 through 6 has landed, and the rest of Layer 0 is still to do: polar topologies, Alaoglu–Bourbaki, Mackey's theorem, Mackey–Arens and transposes.

### Named results

- **The bipolar theorem for a pairing** — for a pairing `B : E →ₗ[𝕜] F →ₗ[𝕜] 𝕜` with `E` carrying the weak topology `σ(E, F)`, the bipolar of a set is the weakly closed absolutely convex hull of the set with zero added. No separation of the pairing is assumed ([`LinearMap.flip_polar_polar`](https://taucetiproject.org/docs/TauCeti/Analysis/LocallyConvex/Bipolar.html#LinearMap.flip_polar_polar)).
- **Polynormable equals locally convex** — a real or complex topological vector space has its topology given by its continuous seminorms if and only if it is locally convex over the same scalars ([`TauCeti.polynormableSpace_iff_locallyConvexSpace`](https://taucetiproject.org/docs/TauCeti/Analysis/LocallyConvex/Polynormable.html#TauCeti.polynormableSpace_iff_locallyConvexSpace)).
- **The weak representation theorem** — every continuous linear functional for a weak topology `σ(E, F)` is `x ↦ B x y` for some `y : F` ([`LinearMap.IsWeak.eval_surjective`](https://taucetiproject.org/docs/TauCeti/Analysis/LocallyConvex/IsWeak.html#LinearMap.IsWeak.eval_surjective)).

### Notable definitions and infrastructure

- **Weak topologies as seminorm topologies** — a weak topology is given by the seminorms `x ↦ ‖B x y‖` ([`LinearMap.IsWeak.withSeminorms`](https://taucetiproject.org/docs/TauCeti/Analysis/LocallyConvex/IsWeak.html#LinearMap.IsWeak.withSeminorms)). This is the description that §0.2's polar topologies will generalise, replacing single points `y` by members of a family of weakly bounded sets.

### Roadmap coverage

Layer 0 is partial. §0.1 is done apart from one item: none of the new declarations states the comparison `LocallyConvexSpace ℝ E ↔ LocallyConvexSpace 𝕜 E` for spaces with a compatible real structure. §§0.2–0.6 have not started. Layers 1–6 (barrelled and bornological spaces, spaces of linear maps and the strong dual, inductive limits and LF-spaces, factorization and the closed graph and open mapping theorems, injective tensor products and nuclear spaces, and regularity of inductive limits) are all untouched.

## The frontier

- **Polar topologies (§0.2)** — define the topology of uniform convergence on a family of subsets of `F`. Then prove that it is a vector topology exactly when the members are weakly bounded, describe it by seminorms, and recover the weak topology and the strong dual topology as special cases. The rest of Layer 0 builds on this.
- **Alaoglu–Bourbaki (§0.3)** — prove that the polar of a neighbourhood of zero in any topological vector space is weak-star compact, together with the equicontinuity companions. This needs no local convexity and does not depend on §0.2.
- **Mackey's theorem on bounded sets (§0.4)** — prove that a set in a locally convex space is bounded if and only if every continuous functional is bounded on it. The roadmap's route goes through Tau Ceti's normed-space version, one continuous seminorm at a time.
- **Real versus complex local convexity (§0.1)** — state `LocallyConvexSpace ℝ E ↔ LocallyConvexSpace 𝕜 E` under `[IsScalarTower ℝ 𝕜 E]`. The roadmap needs it to apply library results stated over `ℝ`.
- **The Mackey–Arens theorem (§0.5)** — this is one of the roadmap's hardest targets, and it needs §§0.2–0.4 first.
