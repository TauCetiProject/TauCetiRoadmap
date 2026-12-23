<!--tauceti-status:v1 {"roadmap":"SidonSetsAndLinearEquations","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf","ts":"2026-12-22T12:04:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"7703f5d4229c4efe6a0a313d18a53e21109d5619e587568b28ff1085562de08d","roadmap":"SidonSetsAndLinearEquations","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
# Status: SidonSetsAndLinearEquations

This file documents the status of the SidonSetsAndLinearEquations roadmap up until `4439b07` (2026-12-22T12:04:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer is done, and every headline theorem of the README is in the tree. Layer 1 has the upper bounds and Layer 2 has the constructions and the asymptotic size of the largest Sidon set. Layer 3 has both sum-free theorems, and Layer 4 has all three results on a single linear equation.

### Named results

- **The size of the largest Sidon set**: the largest Sidon subset of `{1, …, N}` has asymptotically `√N` elements. The upper half is the Erdős–Turán–Lindström bound, and the lower half comes from Singer's sets, with an explicit `√N / 2` for every `N` ([`TauCeti.sidonNumber_isEquivalent`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/Sidon/SidonNumber.html#TauCeti.sidonNumber_isEquivalent)).
- **Singer's theorem**: for every finite field with `q` elements, some Sidon set of `q + 1` residues modulo `q² + q + 1` represents every nonzero residue as a difference of exactly one ordered pair ([`TauCeti.exists_perfect_difference_set`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/Sidon/Singer.html#TauCeti.exists_perfect_difference_set)).
- **The Erdős–Turán–Lindström bound**: a Sidon set inside `{1, …, N}` has fewer than `√N + N^(1/4) + 1` elements ([`Finset.IsSidon.card_lt_sqrt_add_rpow_add_one`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/Sidon/UpperBound.html#Finset.IsSidon.card_lt_sqrt_add_rpow_add_one)).
- **Behrend's construction for convex equations**: let `a₁, …, a_k` be positive integers with sum `b`. Then `{0, …, N − 1}` contains a set of at least `N exp(−3√(2 log 2b)√(log N))` elements on which `a₁x₁ + ⋯ + a_kx_k = b y` has only solutions with all variables equal ([`TauCeti.exists_forall_eq_of_sum_mul_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/LinearEquation/Convex/Basic.html#TauCeti.exists_forall_eq_of_sum_mul_eq)). It complements [Ruzsa's bound](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/LinearEquation/Ruzsa.html#TauCeti.card_sq_le_of_forall_not_injective) for symmetric equations.
- **Sum-free sets in finite abelian groups**: every finite abelian group with at least two elements has a sum-free subset of at least `2|G|/7` elements ([`TauCeti.exists_isSumFree_two_mul_card_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/SumFree/FiniteAbelian.html#TauCeti.exists_isSumFree_two_mul_card_le)). It sits alongside Erdős's theorem for integers with the Alon–Kleitman constant.

### Notable definitions and infrastructure

- **Sidon sets** ([`Finset.IsSidon`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/Sidon/Basic.html#Finset.IsSidon)) are defined in the strong form the roadmap fixes, with the difference form and the energy identity. The difference form is what makes both Singer's and [Bose's sets](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/Sidon/Bose.html#TauCeti.boseSet_spec) count their differences exactly.
- **The Sidon number** ([`TauCeti.sidonNumber`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/Sidon/SidonNumber.html#TauCeti.sidonNumber)) is the largest size of a Sidon subset of `{1, …, N}`. Because of the transfer from residues to integers, any Sidon set modulo `m` gives a lower bound for it.
- **Sum-free intervals in `ℤ/p`** ([`TauCeti.isSumFree_image_natCast_Icc_of_lt`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/SumFree/ZMod.html#TauCeti.isSumFree_image_natCast_Icc_of_lt)): the residues of `a, …, b` are sum-free when `b < 2a` and `2b < p + a`. This one criterion serves both Erdős's theorem and the `2|G|/7` bound, which pulls such an interval back from a prime quotient.

### Roadmap coverage

All four layers are done. Layer 1 (1.1–1.4) has the definition, the difference form, the energy identity, the counting bound and the Erdős–Turán–Lindström bound. Layer 2 has the Erdős–Turán set, Bose's sets, Singer's sets with Singer's theorem, and the explicit and asymptotic size of the largest Sidon set. The roadmap's single `erdosTuranSet_spec` landed as three lemmas. Layer 3 has sum-free sets, Erdős's theorem and the `2|G|/7` bound. Layer 4 has Ruzsa's bound, Behrend's construction for convex equations and the [solution-free sets for non-invariant equations](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/LinearEquation/NonInvariant.html#TauCeti.exists_forall_sum_mul_ne).

## The frontier

- **Sharpness at `ℤ/7`**: the README's summary notes that the `2|G|/7` bound is attained by the cyclic group of order `7`. The bound itself is the stated target, and nothing in the tree records the equality. If wanted, the remaining step is a finite check that no sum-free subset of `ℤ/7` has three elements.
- **No other roadmap targets remain.** Behrend's constant `3√(2 log 2b)` is the one the roadmap derives. For `b = 2` it is weaker than Mathlib's bound for three-term progressions, as the README notes, so a sharper constant would be new work beyond this roadmap.
