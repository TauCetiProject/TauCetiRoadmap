<!--tauceti-status:v1 {"roadmap":"RandomWalkFluctuationTheory","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the walk and IsSimpleRandomWalk, its binomial law, the reflection principle, the ballot theorem and the avoiding-zero identity","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"1feb0dfeddc227755a25c7eca31ae0a8ab506eda1602f92d2a570567a7782bf5","roadmap":"RandomWalkFluctuationTheory","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: RandomWalkFluctuationTheory

This file documents the status of the RandomWalkFluctuationTheory roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the foundation has begun: the fair-sign step law on the integers exists, with its basic properties. The walk, the reflection principle, the ballot theorem, the arcsine laws and Pólya's theorem have not been started.

### Notable definitions and infrastructure

- **The fair-sign law on the integers** — [`signLaw`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Rademacher/Int.html#TauCeti.Probability.signLaw) is the probability measure giving mass one half to each of `±1`, the law of every step of the simple random walk. It is symmetric under negation, which the symmetry of the walk in 1.1 will need. It is also tied to Tau Ceti's real-valued Rademacher law by [casting to the reals](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Rademacher/Int.html#TauCeti.Probability.signLaw_map_intCast), so the parity and counting arguments can stay on `ℤ` without duplicating the Rademacher theory.

### Roadmap coverage

Layer 1 is partial. Of section 1.1, the step law and its comparison with the Rademacher law are done. The position `walk`, the structure `IsSimpleRandomWalk`, the finite joint law of the first `n` steps, the binomial law of `Sₙ` and the symmetry of the walk remain, as do all of 1.2–1.4: the reflection principle, the ballot theorem and the avoiding-zero identity. Layers 2 (the arcsine laws) and 3 (Pólya's theorem) are untouched. Nothing has yet landed for the lattice step law, the return criterion or the last-zero and time-positive variables.

## The frontier

- **The walk and its finite law (1.1)** — define `walk` and `IsSimpleRandomWalk`, then show that the first `n` steps give each sign sequence probability `2⁻ⁿ`, via Mathlib's `iIndepFun_iff_map_fun_eq_pi_map`. Every later statement of Layers 1 and 2 reduces to this count.
- **The binomial law of the position (1.1)** — `P(Sₙ = x) = C(n, (n + x)/2) 2⁻ⁿ`, giving `u₂ₙ = C(2n, n)/4ⁿ`, which Layers 2 and 3 both use.
- **The reflection principle (1.2)** — `measure_exists_le_walk_and_walk_eq`, by reflecting sign sequences after the first visit to level `a`. It needs only the finite law above.
- **The return criterion for walks on `ℤ^d` (3.2)** — independent of Layer 1 beyond the step setup. It identifies the path law with Tau Ceti's `markovChainLaw` and reads off the Green-sum criterion, so it could proceed in parallel.
- **The lattice step law (3.1)** — `latticeStepLaw d` and `IsLatticeWalk`, the analogue of `signLaw` on `Fin d → ℤ`. It is a prerequisite for both halves of Pólya's theorem.
