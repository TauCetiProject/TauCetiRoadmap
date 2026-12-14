<!--tauceti-status:v1 {"roadmap":"ArithmeticDynamicsPartII","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772","ts":"2026-12-13T22:06:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the double-sign group Δ and the factor-three twist intertwining the actions and graphs","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"split/nonsplit/zero/±2 conic parametrizations, point counts, and the rotation orbit count c_p","state":"partial"},{"id":"Layer 3","remaining":"§3.0 curve estimates, the cage through the BGS giant orbit, sparse exceptions; §3.0a link to strong approximation","state":"partial"},{"id":"Layer 4","remaining":"eventual connectivity and lifting (needs §3.6), affine approximation §4.0, prime lifting §4.3, the conjecture §4.4","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"level structures, oriented actions, orbit congruences; in §6.2, independence of the chosen noncentral matrix","state":"partial"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"91a59de2313cf61604d1bdf2012ecaf67bf70c19128e871a3516b8caa5d3c877","roadmap":"ArithmeticDynamicsPartII","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772"}-->
# Status: ArithmeticDynamicsPartII

This file documents the status of the ArithmeticDynamicsPartII roadmap up until `ef762a2` (2026-12-13T22:06:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Chen's divisibility theorem is proved, so Layer 1 is done. Layers 0 and 2 are each missing a well-defined piece: Layer 0 lacks the double-sign group and the factor-three twist, and Layer 2 has its rotation orders but no conic parametrizations or orbit count. Layers 3, 4 and 6 have only their first pieces: the root-orbit bridge, the "small complement forces connectivity" step and the trace order. Nothing has been done on the giant orbit itself, on Layer 5 or on Layer 7.

### Named results

- **Chen's divisibility theorem** — for a prime p ≠ 3, every finite set of nonzero solutions of x²+y²+z²=3xyz over 𝔽_p that is stable under the three Vieta moves has size divisible by p ([`dvd_card_of_markoffVieta_mem`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/Divisibility.html#TauCeti.dvd_card_of_markoffVieta_mem)). The same holds for every graph component ([`dvd_natCard_supp_markoffNonzeroGraph`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/Divisibility.html#TauCeti.dvd_natCard_supp_markoffNonzeroGraph)) and for every orbit of a group containing the moves.
- **Martin's weight identities** — the three extended Penner weights of a nonzero point sum to one ([`sum_pennerWeight`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/PennerWeight.html#TauCeti.sum_pennerWeight)), and the i-th move turns the i-th weight w into 1 − w ([`pennerWeight_add_pennerWeight_markoffVieta`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/PennerWeight.html#TauCeti.pennerWeight_add_pennerWeight_markoffVieta)). Averaging these identities over a stable set proves Chen's theorem.
- **Connectivity from a near-full orbit** — for p ≠ 3, if some Markoff-group orbit misses fewer than p nonzero points, the Markoff graph is connected ([`markoffNonzeroGraph_connected_of_ncard_compl_orbit_lt`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/Connectivity.html#TauCeti.markoffNonzeroGraph_connected_of_ncard_compl_orbit_lt)). This is the deterministic half of Bourgain–Gamburd–Sarnak connectivity.
- **Small-prime connectivity** — the Markoff graph is connected modulo 2, 3, 5, 7 and 13 ([`markoffNonzeroGraph_connected_of_small_prime`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/SmallPrimes.html#TauCeti.markoffNonzeroGraph_connected_of_small_prime)), with 4, 8, 40, 28 and 208 vertices.
- **Exact rotation periods** — on a conic slice x_i = a with (ca)² ≠ 4, every point has period exactly the trace order of ca under the rotation ([`minimalPeriod_markoffHurwitzRotation_of_mem_markoffHurwitzConic`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/TraceOrder.html#TauCeti.minimalPeriod_markoffHurwitzRotation_of_mem_markoffHurwitzConic)).

### Notable definitions and infrastructure

- **The Vieta and Markoff groups** ([`markoffVietaGroup`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/VietaGroup.html#TauCeti.markoffVietaGroup), [`markoffGroup`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/VietaGroup.html#TauCeti.markoffGroup)) are permutation groups of the nonzero locus, with V normal in Γ, and graph components correspond to Vieta orbits ([`markoffNonzeroGraphConnectedComponentEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/VietaGroup.html#TauCeti.markoffNonzeroGraphConnectedComponentEquiv)). At the symmetric root the two groups have the same orbit ([`orbit_markoffGroup_markoffRoot`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/Connectivity.html#TauCeti.orbit_markoffGroup_markoffRoot)), so connectivity and Γ-transitivity are interchangeable.
- **Extended Penner weights** ([`pennerWeight`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/PennerWeight.html#TauCeti.pennerWeight)) are total, taking the value 1/2 on singular slices, so the averaging argument covers points with a zero coordinate and points fixed by a move.
- **The trace order** ([`traceOrder`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/TraceOrder.html#TauCeti.traceOrder)) is the order of [[0,1],[−1,a]]. It agrees with the order of an eigenvalue when a² ≠ 4, divides q − 1 or q + 1 over 𝔽_q, and takes the unipotent values p and 2p at ±2. Both the Layer 2 orbit count and the Layer 6 congruences need it.

### Roadmap coverage

- **Done:** Layer 1.
- **Partial:**
  - Layer 0 is done except for the double-sign group Δ and the factor-three twist intertwining the actions and graphs. The small-prime graphs of §0.4 are now in place.
  - In Layer 2, §2.1 is done, including rotation orders. §§2.2–2.4 have not begun.
  - In Layer 3, only §3.0a holds: the root-orbit equality and connectivity ⇔ transitivity. It is not yet tied to a strong-approximation predicate.
  - In Layer 4, only the first clause of §4.2 is proved.
  - In Layer 6, §6.2 is largely in place through the trace order, but independence of the chosen noncentral matrix is not shown.
- **Untouched:** Layers 5 and 7.

## The frontier

- **Conic parametrizations and point counts** (§§2.2–2.3): parametrize the split, nonsplit, zero-trace and ±2 slices, and compare them with the supplied coefficient-one point count. The trace order these need is now available.
- **Rotation orbit count** (§2.4): define Φ(n) = Σ_{d∣n} φ(d)/d and prove the exact formula for c_p. This depends on the parametrizations.
- **Finishing Layer 0**: the factor-three twist as an isomorphism of actions and graphs when 3 is a unit, and the group Δ. Neither appears in the current tree. Sign changes exist only for the Markoff–Hurwitz forms.
- **Lifting at connected primes** (§§3.0a, 4.3): turn connectivity into positive integral lifts through ClassicalArithmeticCompletion's strong-approximation predicate. A search for that predicate in the current tree found nothing.
- **The giant orbit** (Layer 3): Bourgain–Gamburd–Sarnak needs the character-sum and curve estimates of §3.0 first. Those depend on the étale-cohomological suppliers and are the largest prerequisite here. Together with the step already proved, the giant orbit would give eventual connectivity.
