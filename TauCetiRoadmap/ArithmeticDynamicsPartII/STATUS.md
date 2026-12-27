<!--tauceti-status:v1 {"roadmap":"ArithmeticDynamicsPartII","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the double-sign group Δ and the factor-three twist intertwining the actions and graphs","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the total nonzero counts p(p±3) of §2.3 and the rotation orbit count c_p with Φ of §2.4","state":"partial"},{"id":"Layer 3","remaining":"§3.0 curve estimates, the cage through the BGS giant orbit, sparse exceptions; §3.0a link to strong approximation","state":"partial"},{"id":"Layer 4","remaining":"eventual connectivity and lifting (needs §3.6), affine approximation §4.0, prime lifting §4.3, the conjecture §4.4","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"level structures, oriented actions, orbit congruences; in §6.2, independence of the chosen noncentral matrix","state":"partial"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"91a59de2313cf61604d1bdf2012ecaf67bf70c19128e871a3516b8caa5d3c877","roadmap":"ArithmeticDynamicsPartII","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: ArithmeticDynamicsPartII

This file documents the status of the ArithmeticDynamicsPartII roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Chen's divisibility theorem is proved, so Layer 1 is done. Layer 2 now has its conic parametrizations and slice sizes, and lacks only the total point count and the rotation orbit count. Layer 0 lacks the double-sign group and the factor-three twist. Layers 3, 4 and 6 have only their first pieces: the root-orbit bridge, the "small complement forces connectivity" step and the trace order. Nothing has been done on the giant orbit itself, on Layer 5 or on Layer 7.

### Named results

- **Chen's divisibility theorem** — for a prime p ≠ 3, every finite set of nonzero solutions of x²+y²+z²=3xyz over 𝔽_p that is stable under the three Vieta moves has size divisible by p ([`dvd_card_of_markoffVieta_mem`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/Divisibility.html#TauCeti.dvd_card_of_markoffVieta_mem)). The same holds for every graph component ([`dvd_natCard_supp_markoffNonzeroGraph`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/Divisibility.html#TauCeti.dvd_natCard_supp_markoffNonzeroGraph)).
- **Martin's weight identities** — the three extended Penner weights of a nonzero point sum to one ([`sum_pennerWeight`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/PennerWeight.html#TauCeti.sum_pennerWeight)), and the i-th move turns the i-th weight w into 1 − w ([`pennerWeight_add_pennerWeight_markoffVieta`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/PennerWeight.html#TauCeti.pennerWeight_add_pennerWeight_markoffVieta)).
- **Connectivity from a near-full orbit** — for p ≠ 3, if some Markoff-group orbit misses fewer than p nonzero points, the Markoff graph is connected ([`markoffNonzeroGraph_connected_of_ncard_compl_orbit_lt`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/Connectivity.html#TauCeti.markoffNonzeroGraph_connected_of_ncard_compl_orbit_lt)). This is the deterministic half of Bourgain–Gamburd–Sarnak connectivity. Separately, the graph is checked to be connected modulo 2, 3, 5, 7 and 13 ([`markoffNonzeroGraph_connected_of_small_prime`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/SmallPrimes.html#TauCeti.markoffNonzeroGraph_connected_of_small_prime)).
- **Conic slice sizes** — over 𝔽_q, a nondegenerate slice x_i = a has q − 1 points when X² − caX + 1 splits ([`natCard_markoffHurwitzConic_of_root`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/ConicParametrization.html#TauCeti.natCard_markoffHurwitzConic_of_root)) and q + 1 when it does not ([`natCard_markoffHurwitzConic_of_forall_ne_zero`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/ConicParametrization.html#TauCeti.natCard_markoffHurwitzConic_of_forall_ne_zero)). The zero and ±2 slices are pairs of lines or empty, according as −1 is a square ([`ncard_markoffHurwitzConic_of_zero_or_sq_eq_four`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/Conic.html#TauCeti.ncard_markoffHurwitzConic_of_zero_or_sq_eq_four)).
- **Exact rotation periods** — on a slice with (ca)² ≠ 4, every point has period exactly the trace order of ca under the rotation ([`minimalPeriod_markoffHurwitzRotation_of_mem_markoffHurwitzConic`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/TraceOrder.html#TauCeti.minimalPeriod_markoffHurwitzRotation_of_mem_markoffHurwitzConic)).

### Notable definitions and infrastructure

- **The Vieta and Markoff groups** ([`markoffVietaGroup`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/VietaGroup.html#TauCeti.markoffVietaGroup), [`markoffGroup`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/VietaGroup.html#TauCeti.markoffGroup)) act as permutation groups of the nonzero locus, and graph components correspond to Vieta orbits ([`markoffNonzeroGraphConnectedComponentEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/VietaGroup.html#TauCeti.markoffNonzeroGraphConnectedComponentEquiv)).
- **The trace order** ([`traceOrder`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/TraceOrder.html#TauCeti.traceOrder)) is the order of [[0,1],[−1,a]]. It agrees with the order of an eigenvalue when a² ≠ 4, divides q − 1 or q + 1 over 𝔽_q, and takes the unipotent values p and 2p at ±2.
- **Conics as tori.** A slice is a norm level set in a quadratic algebra ([`markoffHurwitzConicEquivNorm`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/ConicParametrization.html#TauCeti.markoffHurwitzConicEquivNorm)), and in the split case a copy of Kˣ ([`markoffHurwitzConicEquivUnits`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/ConicParametrization.html#TauCeti.markoffHurwitzConicEquivUnits)). In both, the rotation is multiplication by an eigenvalue.

### Roadmap coverage

- **Done:** Layer 1.
- **Partial:**
  - Layer 0 is done except for the double-sign group Δ and the factor-three twist intertwining the actions and graphs.
  - In Layer 2, §§2.1–2.2 are done. In §2.3 the slice classification holds, including exactly which level-zero slices are empty ([`markoffHurwitzConic_eq_empty_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/Conic.html#TauCeti.markoffHurwitzConic_eq_empty_iff)), but the total counts p(p ± 3) are not stated. §2.4 has not begun.
  - In Layer 3, only §3.0a holds: the root-orbit equality and connectivity ⇔ transitivity. It is not yet tied to a strong-approximation predicate.
  - In Layer 4, only the first clause of §4.2 is proved.
  - In Layer 6, §6.2 is largely in place through the trace order, but independence of the chosen noncentral matrix is not shown.
- **Untouched:** Layers 5 and 7.

## The frontier

- **Rotation orbit count** (§2.4): define Φ(n) = Σ_{d∣n} φ(d)/d and prove the exact formula for c_p. The slice sizes, the torus parametrizations and the exact periods it needs are all in place. A search of the tree found no `divisorPhi` or orbit-count statement.
- **Total point counts** (§2.3): specialize the supplier's quadratic-character point count to coefficient one and level zero, and remove the origin, to get p(p+3) or p(p−3). The tree has no Markoff–Hurwitz point count of that kind yet.
- **Finishing Layer 0**: the factor-three twist as an isomorphism of actions and graphs when 3 is a unit, and the group Δ. Neither appears in the tree.
- **Lifting at connected primes** (§§3.0a, 4.3): turn connectivity into positive integral lifts through ClassicalArithmeticCompletion's `MarkoffStrongApproximation`. The tree has general adelic strong approximation, but no such Markoff predicate.
- **The giant orbit** (Layer 3): Bourgain–Gamburd–Sarnak needs the character-sum and curve estimates of §3.0 first. These depend on the étale-cohomological suppliers.
