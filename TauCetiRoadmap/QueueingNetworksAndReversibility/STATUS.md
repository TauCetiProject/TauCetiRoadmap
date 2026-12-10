<!--tauceti-status:v1 {"roadmap":"QueueingNetworksAndReversibility","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83","ts":"2026-12-09T12:27:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"2.2 the Gordon–Newell theorem for closed networks; 2.3 normalising constants, the arrival theorem and the mean value recursion","state":"partial"},{"id":"Layer 3","remaining":"3.1 the uniformized kernel and its reversal; 3.3 exits of a Jackson network; 3.4 the Poisson-clock output theorem","state":"partial"}],"readme_sha":"c4c85703da859d498886a9fc4647cb71c9113ee320b89ebe37d984354d4008de","roadmap":"QueueingNetworksAndReversibility","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83"}-->
# Status: QueueingNetworksAndReversibility

This file documents the status of the QueueingNetworksAndReversibility roadmap up until `e84b508` (2026-12-09T12:27:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (balance, reversed rates and truncation) is done. Layer 2 has Jackson's theorem for open networks, with the reversed network, but the closed-network theory (Gordon–Newell, the arrival theorem, mean values) has not begun. Layer 3 has the discrete output theorem and nothing else: the uniformized chain, the exits of a Jackson network and the continuous-time output theorem behind Burke's theorem are all still to come.

### Named results

- **Kelly's reversal lemma** — if rates `q'` have the out-rates of `q` and `π j q j k = π k q' k j` off the diagonal, then `π` is balanced for both, with weights in `[0, ∞]` and no positivity assumed ([`isBalanced_of_reversed`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Balance.html#TauCeti.Probability.isBalanced_of_reversed)). Its converse holds for weights other than `0` and `∞` ([`isBalanced_iff_outRate_reverseRate_eq_outRate`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Balance.html#TauCeti.Probability.isBalanced_iff_outRate_reverseRate_eq_outRate)).
- **Balance is stationarity for Q-matrices** — on a finite space, nonnegative weights are balanced for a Q-matrix's rates exactly when `p ᵥ* Q = 0`, which connects this roadmap to the stationary vectors of continuous-time chains ([`isBalanced_ofReal_iff_vecMul_eq_zero`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Balance.html#TauCeti.Probability.isBalanced_ofReal_iff_vecMul_eq_zero)).
- **Jackson's theorem** — every solution of the traffic equations gives balanced product weights. When each station's weights have a finite sum, the normalised law is a balanced probability measure under which the stations are independent ([`isBalanced_jacksonWeight`](https://taucetiproject.org/docs/TauCeti/Probability/QueueingNetwork/Jackson/Basic.html#TauCeti.Probability.isBalanced_jacksonWeight), [`isBalanced_jacksonLaw`](https://taucetiproject.org/docs/TauCeti/Probability/QueueingNetwork/Jackson/Law.html#TauCeti.Probability.isBalanced_jacksonLaw), [`jacksonLaw_singleton`](https://taucetiproject.org/docs/TauCeti/Probability/QueueingNetwork/Jackson/Law.html#TauCeti.Probability.jacksonLaw_singleton)).
- **The reversed open network** — for any nonzero `α`, without the traffic equations, the rates reversed with respect to the product weights are those of another open network, with routing `α k lam k j / α j`, exit rates `ν j / α j` and entry rates `α k μ k` ([`reverseRate_jacksonRate`](https://taucetiproject.org/docs/TauCeti/Probability/QueueingNetwork/Jackson/Basic.html#TauCeti.Probability.reverseRate_jacksonRate)).
- **The discrete output theorem** — under the reversed output condition, the classes of the first `T` steps of the stationary chain are independent with law `p` and independent of the state at time `T`, for any kernel and with no reversibility assumed ([`markovChainLaw_marks_eq`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/ReversedOutput.html#TauCeti.Probability.markovChainLaw_marks_eq)).

### Notable definitions and infrastructure

- **Balance and reversed rates in `[0, ∞]`** ([`IsBalanced`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Balance.html#TauCeti.Probability.IsBalanced), [`reverseRate`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Balance.html#TauCeti.Probability.reverseRate)) — these definitions assume no summability or regularity of the rates. They are the interface for checking a guessed stationary law on a countable space, and 3.1 relies on them.
- **The product-form law** ([`jacksonLaw`](https://taucetiproject.org/docs/TauCeti/Probability/QueueingNetwork/Jackson/Law.html#TauCeti.Probability.jacksonLaw)) — a measure on network states, together with the factorisation of its total mass over the stations. This is the stationary law that the Jackson-exit theorem of 3.3 will be stated for.
- **The reversed output condition** ([`IsReversedOutput`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/ReversedOutput.html#TauCeti.Probability.IsReversedOutput)) — the condition is proportionality of the class-`c` inflow to the mass at each state. The file also shows that it forces invariance once the class weights sum to one. Both 3.3 and 3.4 are phrased through it.

### Roadmap coverage

Layer 1 is done: Kelly's lemma with its converse and double reversal (1.1), the Q-matrix bridge (1.2), and truncation with partial balance (1.3), together with worked checks. The Layer 1 example built on the cycle criterion from ContinuousTimeMarkovChains is not visible in the evidence. Layer 2 is partial: 2.1 is done in full, while 2.2 (Gordon–Newell) and 2.3 (generating function, arrival theorem, mean value recursion) are untouched. Layer 3 is partial: 3.2 is done, while 3.1 (the uniformized kernel and its reversal), 3.3 (exits of a Jackson network) and 3.4 (the Poisson-clock output theorem) are untouched.

## The frontier

- **The output theorem along a Poisson clock (3.4)** — this needs only the discrete output theorem, which is in place, plus the multinomial word count and the Poisson algebra. It gives independent Poisson class counts on a finite grid of intervals.
- **The uniformized chain and its reversal (3.1)** — the remaining work is to define `uniformize` and prove three things: that it is Markov, that invariance is equivalent to balance, and that the reversed path law is the uniformized chain of the reversed rates. It depends on `chainPath_map_reverseIndex_of_invariant` and `posterior_apply_singleton_eq_div` from TimeReversalOfMarkovChains.
- **Exits from a Jackson network (3.3)** — all the Layer 2 inputs are present. It waits on 3.1 for the invariance of the product-form law under the uniformized kernel. With 3.4 it would yield Burke's theorem for the single-server queue.
- **The Gordon–Newell theorem (2.2)** — this needs the closed-network rates, generator and weights, the irreducibility argument, and `existsUnique_stationary` from ContinuousTimeMarkovChains for uniqueness.
- **Normalising constants, the arrival theorem and mean values (2.3)** — these are built on the closed-network definitions of 2.2.
