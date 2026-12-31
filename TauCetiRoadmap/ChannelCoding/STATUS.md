<!--tauceti-status:v1 {"roadmap":"ChannelCoding","to_sha":"5eceea9073037a033fd61c84f586d182422eb7f2","ts":"2026-12-16T20:11:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"joint law, channel mutual information, information density, kernel correspondence, concavity, capacity, product channel, BSC and BEC capacities","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"b783efed6c092eff27b0414b373f75eacb586c6f794931e05b72466a46808b25","roadmap":"ChannelCoding","to_sha":"5eceea9073037a033fd61c84f586d182422eb7f2"}-->
# Status: ChannelCoding

This file documents the status of the ChannelCoding roadmap up until `5eceea9` (2026-12-16T20:11:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the opening definition of Layer 1 exists: the predicate saying a matrix is a channel. Mutual information, capacity and its closed forms (the rest of Layer 1), codes with Feinstein's lemma and the weak converse (Layer 2), and the finite-blocklength bound and the noisy-channel coding theorem (Layer 3) have not begun.

### Notable definitions and infrastructure

- **Channels as stochastic matrices** — [`IsChannel`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Channel/Defs.html#TauCeti.IsChannel) says each row of `W : A → B → ℝ` is a probability vector, the convention every later target is stated in. It is characterised [row by row through the probability simplex](https://taucetiproject.org/docs/TauCeti/InformationTheory/Channel/Defs.html#TauCeti.isChannel_iff_forall_mem_simplex), and is already used outside this roadmap, where randomized policies of Markov decision processes are channels from states to actions.
- **Sources of channels** — a map gives the [deterministic channel](https://taucetiproject.org/docs/TauCeti/InformationTheory/Channel/Defs.html#TauCeti.isChannel_single), and a family of probability mass functions gives [the channel of its rows](https://taucetiproject.org/docs/TauCeti/InformationTheory/Channel/Defs.html#TauCeti.isChannel_toReal). This is the half of 1.1's kernel bullet that starts from probability mass functions; the statement that the matrix of a Markov kernel ([`Kernel.toMatrix`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/Matrix/Basic.html#ProbabilityTheory.Kernel.toMatrix)) is a channel, and every channel comes from [`Kernel.ofPMF`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/PMF.html#ProbabilityTheory.Kernel.ofPMF), is not yet stated.
- **Suppliers in place** — the finite-label entropy [`labelEntropy`](https://taucetiproject.org/docs/TauCeti/InformationTheory/LabelEntropy.html#TauCeti.labelEntropy) and Fano's inequality [`condLabelEntropy_le_binEntropy_add_mul_log`](https://taucetiproject.org/docs/TauCeti/InformationTheory/LabelEntropy/Fano.html#TauCeti.condLabelEntropy_le_binEntropy_add_mul_log), which 1.1 and the weak converse 2.4 consume, are in the tree. No finite mutual information under the name the roadmap copies was found.

### Roadmap coverage

Layer 1 is partial: of 1.1 only the channel predicate and its basic constructions exist; the joint law, channel mutual information, output law, information density and the identity `I(p, W) = ∑ p a · W a b · i(a; b)` are absent, as are concavity (1.2), capacity and its attainment (1.3), the product channel and tensorization (1.4), and the capacities of the binary symmetric and erasure channels (1.5). Layers 2 and 3 are untouched: searches for codes, error probabilities, Feinstein's lemma, the product channel and capacity found nothing.

## The frontier

- **Joint law and mutual information of a channel (1.1)** — define the joint law, output law, information density and channel mutual information, and prove the double-sum identity and `I(p, W) = H(q) − ∑ p a · H(W a)`; this needs the finite mutual information of ProbabilisticAndMetricNumberTheory §5.2, which the roadmap copies.
- **Kernel correspondence (1.1)** — show the real entries of `Kernel.toMatrix κ` for a Markov kernel form a channel and that every channel is the matrix of `Kernel.ofPMF` of its rows.
- **Capacity and its attainment (1.2–1.3)** — concavity in the input law and attainment by compactness, once mutual information and its continuity exist.
- **Codes and error probabilities (2.1)** — `ChannelCode`, `errorProb` and `avgErrorProb` depend only on the channel predicate, so they can be started now, and Feinstein's lemma (2.2) after them.
- **Weak converse (2.4)** — Fano's inequality is available; it waits on capacity from 1.3.
