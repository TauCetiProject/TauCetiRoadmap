<!--tauceti-status:v1 {"roadmap":"ArithmeticDynamicsPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the double-sign group Δ, the factor-three twist intertwining actions and graphs, and the small-prime graphs at 3, 5, 7, 13","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"rotation order (traceOrder), conic parametrizations and point counts, and the rotation orbit count","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"91a59de2313cf61604d1bdf2012ecaf67bf70c19128e871a3516b8caa5d3c877","roadmap":"ArithmeticDynamicsPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: ArithmeticDynamicsPartII

This file documents the status of the ArithmeticDynamicsPartII roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Chen's divisibility theorem, the roadmap's first main theorem, is proved in Martin's form, so Layer 1 is done. Layer 0 is mostly in place, and Layer 2 has only its rotation maps. Nothing yet touches the giant orbit (Layer 3) or any later layer.

### Named results

- **Chen's divisibility theorem** — for a prime p ≠ 3, every finite set of nonzero solutions of x²+y²+z²=3xyz over 𝔽_p that is stable under the three Vieta moves has size divisible by p ([`dvd_card_of_markoffVieta_mem`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/Divisibility.html#TauCeti.dvd_card_of_markoffVieta_mem)). The prime 2 is included, settled by enumerating the four nonzero points.
- **Chen's theorem for components and orbits** — every connected component of the Markoff graph over 𝔽_p, p ≠ 3, has size divisible by p ([`dvd_natCard_supp_markoffNonzeroGraph`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/Divisibility.html#TauCeti.dvd_natCard_supp_markoffNonzeroGraph)), and so does every orbit of any permutation group containing the moves ([`dvd_natCard_orbit_of_markoffVietaGroup_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/Divisibility.html#TauCeti.dvd_natCard_orbit_of_markoffVietaGroup_le)).
- **Martin's weight identities** — over a field where 2 and 3 are nonzero, the three Penner weights of a nonzero point sum to one ([`sum_pennerWeight`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/PennerWeight.html#TauCeti.sum_pennerWeight)), and the i-th move turns the i-th weight w into 1 − w ([`pennerWeight_add_pennerWeight_markoffVieta`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/PennerWeight.html#TauCeti.pennerWeight_add_pennerWeight_markoffVieta)). These drive the field-level form of Chen's theorem ([`natCast_card_eq_zero_of_markoffVieta_mem`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/Divisibility.html#TauCeti.natCast_card_eq_zero_of_markoffVieta_mem)).
- **Components are Vieta orbits** — two nonzero points are joined in the Markoff graph exactly when they lie in one orbit of the Vieta group, so the components and the orbits are in bijection ([`markoffNonzeroGraphConnectedComponentEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/VietaGroup.html#TauCeti.markoffNonzeroGraphConnectedComponentEquiv)).

### Notable definitions and infrastructure

- **Extended Penner weights** ([`pennerWeight`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/PennerWeight.html#TauCeti.pennerWeight)) are x_i/(3x_{i+1}x_{i+2}), with the value 1/2 when the denominator vanishes. Because they are total, the averaging argument runs over every stable set, including points with a zero coordinate and points fixed by a move.
- **The Vieta and Markoff groups** ([`markoffVietaGroup`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/VietaGroup.html#TauCeti.markoffVietaGroup), [`markoffGroup`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/VietaGroup.html#TauCeti.markoffGroup)) are subgroups of permutations of the nonzero locus over any commutative ring, with V normal in Γ. This is the action that the giant-orbit and connectivity statements are phrased in.
- **Markoff–Hurwitz rotations** ([`markoffHurwitzRotation`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/Rotation.html#TauCeti.markoffHurwitzRotation)) fix one coordinate, preserve each conic slice for any coefficient and level, and act on the two free coordinates by a matrix with characteristic polynomial X² − aX + 1 ([`charpoly_markoffHurwitzRotationMatrix`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Markoff/Rotation.html#TauCeti.charpoly_markoffHurwitzRotationMatrix)). This is the starting point for the orbit counts in Layer 2 and the cage of Layer 3.

### Roadmap coverage

Layer 1 is done: weights, both identities, the involution-sum lemma and Chen's theorem for every prime p ≠ 3. Layer 0 is partial. V, Γ, normality, the Markoff graph and the component–orbit equivalence are in place. Still missing are the double-sign group Δ, the factor-three twist intertwining the actions and the graphs, and the small-prime computations at 3, 5, 7 and 13 (only 𝔽₂ is enumerated). Layer 2 is partial: §2.1 has the rotations, conic invariance and the characteristic polynomial, but not the rotation order. §§2.2–2.4 are untouched. Layers 3–7 are untouched.

## The frontier

- **Rotation order** (§2.1): define the order of the rotation at trace a through an eigenvalue λ in 𝔽_{p²}^×, use the actual unipotent order at a = ±2, and prove it unchanged under λ ↦ λ⁻¹. The characteristic polynomial it needs is already proved.
- **Conic parametrizations and point counts** (§§2.2–2.3): parametrize the split, nonsplit, zero-trace and ±2 slices, then compare them with the supplied coefficient-one point count from ClassicalArithmeticCompletion §4.76.
- **Rotation orbit count** (§2.4): the exact formula for c_p in terms of Φ(p−1) and Φ(p+1). It depends on the two items above.
- **Finishing Layer 0**: the factor-three twist as an isomorphism of actions and graphs when 3 is a unit, the group Δ, and the finite connectivity checks at p = 3, 5, 7, 13.
- **The giant orbit** (Layer 3): Bourgain–Gamburd–Sarnak needs the finite-field character-sum and torus-intersection estimates of §3.0 first. Those rest on étale-cohomological suppliers (DeligneWeightsAndPurity, WeilConjectures) and are the largest prerequisite on this roadmap.
