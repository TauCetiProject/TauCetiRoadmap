<!--tauceti-status:v1 {"roadmap":"PositiveSelfSimilarMarkovProcesses","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239","ts":"2026-12-21T15:16:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"entrance/life stopping times, lifetime shift identity, Absorbed strong Markov families and kernels, scaling map and regular_ae","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"5b6692ea40c2fce6e17ea57cb2e693a3e31804ec937eed6c814783e42012b0b7","roadmap":"PositiveSelfSimilarMarkovProcesses","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239"}-->
# Status: PositiveSelfSimilarMarkovProcesses

This file documents the status of the PositiveSelfSimilarMarkovProcesses roadmap up until `08f33bc` (2026-12-21T15:16:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the deterministic path theory of §1.1 exists so far: the lifetime of a càdlàg path, regularity, and their Borel measurability. Absorbed strong Markov families, scaling and the separation theorem are still missing. Nothing from the power clock, the time-change theorem, the Lévy construction, its inversion or the applications (Layers 2–6) has landed.

### Named results

- **Characterisation of regular paths by separation from zero.** A path is regular exactly when some time ζ in [0, ∞] has the path vanishing from ζ onwards and bounded below by a positive constant on each compact interval before ζ. Any such ζ is then the lifetime. See [`Cadlag.regular_iff_exists_apply_eq_zero_and_separated`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Lifetime.html#TauCeti.Cadlag.regular_iff_exists_apply_eq_zero_and_separated) and [`Cadlag.life_eq_of_apply_nonpos_of_separated`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Lifetime.html#TauCeti.Cadlag.life_eq_of_apply_nonpos_of_separated).
- **Regular paths form a Borel set.** The set is tested by rational observations, which is the input the separation theorem of §1.2 will need. See [`Cadlag.measurableSet_regular`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Lifetime.html#TauCeti.Cadlag.measurableSet_regular).
- **The entrance bound.** At a finite first entrance time below `1/(n+1)`, right continuity gives a value at most `1/(n+1)`. This is the README's `entrance_le`: [`Cadlag.apply_entrance_le`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Lifetime.html#TauCeti.Cadlag.apply_entrance_le).

### Notable definitions and infrastructure

- **First entrance times and the lifetime.** [`Cadlag.entrance`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Lifetime.html#TauCeti.Cadlag.entrance) and [`Cadlag.life`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Lifetime.html#TauCeti.Cadlag.life) are Borel functions on the Skorokhod space ([`Cadlag.measurable_life`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Lifetime.html#TauCeti.Cadlag.measurable_life)). Every path is strictly positive before its lifetime, so death is observable from the path alone. These definitions are what every later clock, inverse time and lifetime formula in the roadmap will refer to.
- **Regularity.** [`Cadlag.Regular`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Lifetime.html#TauCeti.Cadlag.Regular) is the standing hypothesis of the pathwise calculus in Layer 2. By [`Cadlag.regular_iff`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Lifetime.html#TauCeti.Cadlag.regular_iff), it reduces to vanishing after the lifetime.

### Roadmap coverage

Layer 1 is partial. In §1.1 the entrance times, the lifetime, regularity, its Borel test and its characterisation are done. Still missing are the entrance times and lifetime as stopping times (`entrance_stopping`, `life_stopping`), the identity η(θ_s w) = η(w) − s, the `Absorbed` family with its strong Markov identity, the monotone-class extension, and the Markov-kernel packaging with Chapman–Kolmogorov. In §1.2 neither the scaling map nor `regular_ae` exists. Layers 2–6 are untouched: the tree index has no power clock, inverse clock, path transform, killing law, perpetual-integral criterion, forward representation, log-increment law, correspondence, occupation formula or convergence result.

## The frontier

- **Stopping times for entrance and lifetime.** `entrance_stopping` asks for each entrance time to be a stopping time of the right-continuous hull of the canonical filtration. `life_stopping` then follows by taking the countable supremum. [`Cadlag.entrance_def`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Lifetime.html#TauCeti.Cadlag.entrance_def) already writes the entrance time as an open-set hitting time, and the Borel measurability proof uses the countable description of such hitting times for right-continuous paths. What is missing is the step from that countable description to the stopping-time property for the hull filtration.
- **Lifetime under shifts.** Prove η(θ_s w) = η(w) − s for s < η(w), without assuming regularity. This needs a path shift on the Skorokhod space.
- **Absorbed strong Markov families.** Define `Absorbed` with the strong Markov identity at stopping times, extend it by a monotone class argument, and package it as a Markov kernel with transition kernels and Chapman–Kolmogorov.
- **Scaling and the separation theorem.** Define the scaling map S_{a,c} with its lifetime identity, then prove `regular_ae`: scaling families have regular paths almost surely. This needs the absorbed-family layer above.
- **The power clock (Layer 2).** The clock, its strict inverse and the substitution formula on regular paths can start now from the lifetime API. They do not wait on the probabilistic part of Layer 1.
