<!--tauceti-status:v1 {"roadmap":"SturmianWordsAndThreeDistances","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"occurrence counts and frequencies, factors for upper words and rational slopes, frequencies equal to gaps (-α) (n + 1), three-distance consequence","state":"partial"},{"id":"Layer 4","state":"done"}],"readme_sha":"aec20c2f5eff4c9f4ce924fa8caa7e204be2e72bfe854f4957eae7ccce03888d","roadmap":"SturmianWordsAndThreeDistances","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: SturmianWordsAndThreeDistances

This file documents the status of the SturmianWordsAndThreeDistances roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1, 2 and 4 are done: the mechanical words, their complexity `n + 1` for every irrational slope, and the characterisation of Sturmian words by balance. Layer 3, the identification of factors and their frequencies with the points `{−kα}` and the gaps of the three-distance theorem, is nearly untouched. Only the description of the factors of lower words of irrational slope has landed.

### Named results

- **Complexity `n + 1`**: a lower or upper mechanical word of irrational slope has exactly `n + 1` distinct factors of length `n`, for every `n` and every intercept, with no bound on the slope ([`Irrational.complexity_eq_add_one`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Mechanical/Complexity.html#Irrational.complexity_eq_add_one)).
- **Sturmian words are the balanced aperiodic binary words**: a `{0, 1}`-word is balanced and not eventually periodic exactly when it is a lower or upper mechanical word of irrational slope in `(0, 1)` ([`binary_and_isBalancedWord_and_not_eventually_periodic_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Balanced.html#TauCeti.binary_and_isBalancedWord_and_not_eventually_periodic_iff)). It is proved directly from balance, not through complexity or Morse–Hedlund.
- **Balanced aperiodic integer words**: the same characterisation for words over ℤ, with any irrational slope ([`isBalancedWord_and_not_eventually_periodic_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Balanced.html#TauCeti.isBalancedWord_and_not_eventually_periodic_iff)).
- **The slope of a balanced word**: every balanced word has a real slope `α` with every factor sum of length `n` within `1` of `nα` ([`IsBalancedWord.exists_abs_sum_sub_mul_le_one`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Balanced.html#TauCeti.IsBalancedWord.exists_abs_sum_sub_mul_le_one)). That slope is irrational exactly when the word is not eventually periodic ([`IsBalancedWord.irrational_iff_not_eventually_periodic`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Balanced.html#TauCeti.IsBalancedWord.irrational_iff_not_eventually_periodic)).
- **The mechanical words of a given slope**: a word is lower or upper mechanical of slope `α` exactly when the numbers `(u₀ + ⋯ + uₙ₋₁) − nα` all lie within `1` of each other ([`exists_eq_floor_sub_floor_or_eq_ceil_sub_ceil_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Balanced.html#TauCeti.exists_eq_floor_sub_floor_or_eq_ceil_sub_ceil_iff)). This is the intercept-construction step of the balance theorem.

### Notable definitions and infrastructure

- **Lower and upper mechanical words** ([`lowerMechanical`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Mechanical/Basic.html#TauCeti.lowerMechanical), [`upperMechanical`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Mechanical/Basic.html#TauCeti.upperMechanical)) are integer-valued, for every real slope and intercept. Their API covers the letters, telescoping factor sums, shifts of the intercept, the relation between upper and lower words, and the coding of the rotation. This is all Layer 3 needs from Layer 1.
- **The step lemma** ([`map_range_lowerMechanical_eq_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Mechanical/Complexity.html#TauCeti.map_range_lowerMechanical_eq_iff)): two intercepts in `[0, 1)` give the same first `n` letters exactly when no point `{−kα}`, `k ≤ n`, separates them. The roadmap's route to the Layer 3 factor identification for every slope extends this.
- **Factor complexity** ([`Function.complexity`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/FactorComplexity.html#Function.complexity)) is defined with invariance under injective relabelling and monotonicity in the length. For irrational slopes, the occurrence of every factor appears to rest on the orbit of the rotation [visiting every open interval](https://taucetiproject.org/docs/TauCeti/Dynamics/Rotation/Orbit.html#Irrational.exists_fract_natCast_mul_add_mem_Ioo), which landed alongside it, rather than on the uniform-distribution theorem the README planned to use.

### Roadmap coverage

Layer 1 (mechanical words and complexity), Layer 2 (complexity `n + 1`) and Layer 4 (balance and the characterisation 4.2) are done. Layer 3 is partial. For irrational slopes, the factors of length `n` of the lower word are known to be the prefixes attached to the points `{−kα}` ([`Irrational.range_factor_lowerMechanical`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/Mechanical/Complexity.html#Irrational.range_factor_lowerMechanical)). A search of the tree finds no occurrence count, no frequency, no factor statement for upper words or rational slopes, and no statement linking frequencies to `TauCeti.Rotation.gaps`.

## The frontier

- **Occurrence count and frequency (3.1)**: define the number of occurrences of a finite word at positions `≤ N`, and its frequency as the limit of the proportion. Neither exists yet.
- **Factors for every slope (3.2, first bullet)**: extend the step lemma to slopes where some `kα` is an integer, and handle the upper word through the arcs `(tⱼ, tⱼ₊₁]`. Together these identify the factors with the image of `orbitFract (-α) (n + 1)` for every real `α`.
- **Frequencies are gaps (3.2, second and third bullets)**: for irrational slopes this needs interval frequencies of `{iα + ρ}`. The density result used for complexity is not enough here. The tree index has no theorem under the supplier names the README cites (`uniformDistribution_mod_one_tfae` and its companions). Tau Ceti's [Weyl equidistribution theorem for rotations](https://taucetiproject.org/docs/TauCeti/Dynamics/Rotation/Equidistribution.html#TauCeti.Rotation.tendsto_empiricalMeasure_nsmul_iff) may serve, once weak convergence is turned into frequencies of intervals. Rational slopes need the periodicity count of the README's route.
- **Three distances for frequencies**: once 3.2 holds, apply the existing three-distance theorem to `gaps (-α) (n + 1)` to get at most three frequency values, one the sum of the other two when there are three. The Fibonacci example then follows from the golden-ratio gap bound.
