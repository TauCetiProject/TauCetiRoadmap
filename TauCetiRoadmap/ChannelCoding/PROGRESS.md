# Progress log: ChannelCoding

An append-only record of what landed on the ChannelCoding roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"787913070809ff4a6d2ac2c65db134c96b29b145","prs":[59999],"roadmap":"ChannelCoding","to_sha":"5eceea9073037a033fd61c84f586d182422eb7f2"}-->
## ChannelCoding: 2026-12-16 to 2026-12-16 (`7879130` to `5eceea9`)

The roadmap's first piece of vocabulary is in place: the predicate [`IsChannel`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Channel/Defs.html#TauCeti.IsChannel), saying that a real matrix `W : A → B → ℝ` is a channel because each row is a probability vector, as the roadmap's conventions require (TauCeti#59999). It comes with the characterisation [row by row as points of the probability simplex](https://taucetiproject.org/docs/TauCeti/InformationTheory/Channel/Defs.html#TauCeti.isChannel_iff_forall_mem_simplex), the [deterministic channel of a map](https://taucetiproject.org/docs/TauCeti/InformationTheory/Channel/Defs.html#TauCeti.isChannel_single), and the [channel given by a family of probability mass functions](https://taucetiproject.org/docs/TauCeti/InformationTheory/Channel/Defs.html#TauCeti.isChannel_toReal). The same change restates the existing policy-gradient theory for Markov decision processes in terms of this predicate, so that softmax and multiplicative-weights policies are now channels from states to actions.

Nothing else from Layer 1 has landed yet: there is no joint law, mutual information of a channel, information density or capacity, and the correspondence with Markov kernels through `Kernel.toMatrix` asked for in 1.1 is not yet stated. Layers 2 and 3, codes and the coding theorem, have not begun.
