<!--tauceti-status:v1 {"roadmap":"QueueingNetworksAndReversibility","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5","ts":"2026-12-26T00:27:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"3.3 the exit mark and isReversedOutput_jackson for the uniformized Jackson kernel, which with 3.2 and 3.4 gives Burke's theorem","state":"partial"}],"readme_sha":"c4c85703da859d498886a9fc4647cb71c9113ee320b89ebe37d984354d4008de","roadmap":"QueueingNetworksAndReversibility","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5"}-->
# Status: QueueingNetworksAndReversibility

This file documents the status of the QueueingNetworksAndReversibility roadmap up until `f5dcd9f` (2026-12-26T00:27:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (balance, reversed rates and truncation) and Layer 2 (product-form networks) are done. Layer 2 now includes the full Gordon–Newell theorem, with the arrival theorem and mean value analysis. Layer 3 has the uniformized chain with its reversal and both output theorems. The one milestone not yet begun is the exit theorem for Jackson networks, and Burke's theorem waits on it.

### Named results

- **Kelly's reversal lemma**: if rates `q'` have the out-rates of `q` and `π j q j k = π k q' k j` off the diagonal, then `π` is balanced for both. The weights may take any values in `[0, ∞]` ([`isBalanced_of_reversed`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Balance.html#TauCeti.Probability.isBalanced_of_reversed)).
- **Jackson's theorem**: every solution of the open traffic equations gives balanced product weights. When each station's weights have a finite sum, the normalised law is a balanced probability measure under which the stations are independent ([`isBalanced_jacksonLaw`](https://taucetiproject.org/docs/TauCeti/Probability/QueueingNetwork/Jackson/Law.html#TauCeti.Probability.isBalanced_jacksonLaw)).
- **The Gordon–Newell theorem**: take a closed network with irreducible routing, positive service rates and a positive solution of the closed traffic equations. Its generator is then an irreducible Q-matrix, and its unique stationary probability vector is the normalised product weight ([`stationary_iff_eq_closedLaw`](https://taucetiproject.org/docs/TauCeti/Probability/QueueingNetwork/GordonNewell.html#TauCeti.Probability.stationary_iff_eq_closedLaw)).
- **The arrival theorem and mean value analysis**: a customer leaving a station sees the Gordon–Newell law with one customer fewer ([`closedLaw_add_single_mul`](https://taucetiproject.org/docs/TauCeti/Probability/QueueingNetwork/MeanValue.html#TauCeti.Probability.closedLaw_add_single_mul)). For single servers, the mean queue lengths then satisfy a recursion in `N` that does not involve the normalising constants ([`meanCount_recursion`](https://taucetiproject.org/docs/TauCeti/Probability/QueueingNetwork/MeanValue.html#TauCeti.Probability.meanCount_recursion)).
- **The output theorem along a Poisson clock**: run a chain that satisfies the reversed output condition at the ticks of an independent Poisson clock. On a finite grid of intervals, the class counts are then independent Poisson variables, and they are independent of the final state ([`prod_pi_poisson_classCount_eq`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/ClassCount.html#TauCeti.Probability.prod_pi_poisson_classCount_eq)).

### Notable definitions and infrastructure

- **Balance and reversed rates in `[0, ∞]`** ([`IsBalanced`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Balance.html#TauCeti.Probability.IsBalanced), [`reverseRate`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Balance.html#TauCeti.Probability.reverseRate)): these assume no summability of the rates. They are the interface for checking a guessed stationary law on a countable space.
- **The uniformized chain** ([`uniformize`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Uniformization.html#TauCeti.Probability.uniformize)): this kernel turns rate statements into path statements. For rates bounded by a finite clock rate, invariance is equivalent to balance. The stationary chain read backwards is the uniformized chain of the reversed rates ([`chainPath_map_reverseIndex_uniformize`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Uniformization.html#TauCeti.Probability.chainPath_map_reverseIndex_uniformize)).
- **The reversed output condition** ([`IsReversedOutput`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/ReversedOutput.html#TauCeti.Probability.IsReversedOutput)): it says that the class-`c` inflow into each state is proportional to the state's mass. Both output theorems are phrased through it, and the Jackson exit theorem is meant to verify it.

### Roadmap coverage

Layers 1 and 2 are done. In Layer 2 this covers Jackson's theorem with the reversed network (2.1), and the Gordon–Newell theorem with its uniqueness statement (2.2). It also covers all three results of 2.3: the generating function of `G(N)` ([`powerSeries_mk_normalizingConstant`](https://taucetiproject.org/docs/TauCeti/Probability/QueueingNetwork/MeanValue.html#TauCeti.Probability.powerSeries_mk_normalizingConstant)), the arrival theorem and the mean value recursion. Layer 3 is partial. Three parts are done: 3.1, the uniformized kernel with its Markov property, invariance and reversal; 3.2, the discrete output theorem ([`markovChainLaw_marks_eq`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/ReversedOutput.html#TauCeti.Probability.markovChainLaw_marks_eq)); and 3.4, the output theorem along a Poisson clock. 3.3 is untouched: the index has no exit mark, no exit probabilities and no `isReversedOutput_jackson`.

## The frontier

- **Exits from a Jackson network (3.3)**: what remains is to define the exit mark and the exit probabilities, and to prove the reversed output condition for the uniformized Jackson kernel under the Jackson law. Its prerequisites are in place. The Jackson law is balanced, and balance is invariance for the uniformized kernel ([`invariant_uniformize_iff_isBalanced`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Uniformization.html#TauCeti.Probability.invariant_uniformize_iff_isBalanced)), so the class-`none` case is a subtraction. The class-`some j` case is the one-customer identity behind Jackson's theorem.
- **Burke's theorem (Examples of Layer 3)**: once 3.3 lands, the single-server queue with arrival rate below service rate should follow by combining it with the two output theorems. The result would be independent Poisson departure counts, independent of the final queue length, and the same combination gives the M/M/s queue. Nothing in the index yet states it.
