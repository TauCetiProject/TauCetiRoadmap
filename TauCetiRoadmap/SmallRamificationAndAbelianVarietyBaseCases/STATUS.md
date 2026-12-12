<!--tauceti-status:v1 {"roadmap":"SmallRamificationAndAbelianVarietyBaseCases","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"local different bounds (§§1.1-1.3), the Poitou-Odlyzko analytic bound (§§1.0, 1.5-1.7), §1.8 Fontaine's different bound, §1.9 degree table, §1.10","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"074e8c8f3db5f153788c39a0d607e880cef18261fa57d41c50db0722815f736d","roadmap":"SmallRamificationAndAbelianVarietyBaseCases","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: SmallRamificationAndAbelianVarietyBaseCases

This file documents the status of the SmallRamificationAndAbelianVarietyBaseCases roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only one piece of Layer 1 is done so far: the elementary Minkowski thresholds for root discriminants (§1.4). The rest of Layer 1 has not started. That includes the local different bounds, the Dedekind-zeta and Poitou–Odlyzko analytic bounds, and the degree bounds for Schoof's fields. Nothing has landed yet for the Tate–Serre base cases, Fontaine's theorem, Schoof's theorem, the realisation layer or the base-case table.

### Named results

- **The Minkowski thresholds for root discriminants** — a number field of degree at least 3, 6 or 12 has root discriminant greater than 2, 3 or 4 respectively. These are [`two_lt_rootDiscr`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Discriminant/RootDiscr.html#TauCeti.NumberField.two_lt_rootDiscr), [`three_lt_rootDiscr`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Discriminant/RootDiscr.html#TauCeti.NumberField.three_lt_rootDiscr) and [`four_lt_rootDiscr`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Discriminant/RootDiscr.html#TauCeti.NumberField.four_lt_rootDiscr).
- **Degree bounds from small root discriminant** — root discriminant at most 2, 3 or 4 forces degree at most 2, 5 or 11. This is the form that the tame case of Tate–Serre (§2.2) and Fontaine's two-ramified fields (§3.1) consume ([`finrank_le_eleven_of_rootDiscr_le_four`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Discriminant/RootDiscr.html#TauCeti.NumberField.finrank_le_eleven_of_rootDiscr_le_four), with companions for 2 and 3).
- **Minkowski's bound, uniform in the signature** — every number field of degree n satisfies (π/4)ⁿ(nⁿ/n!)² ≤ |d_K| ([`minkowskiDiscrBound_le_abs_discr`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Discriminant/RootDiscr.html#TauCeti.NumberField.minkowskiDiscrBound_le_abs_discr)).

### Notable definitions and infrastructure

- **The signature-free Minkowski bound B_n** ([`minkowskiDiscrBound`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Discriminant/RootDiscr.html#TauCeti.NumberField.minkowskiDiscrBound)) comes with a propagation lemma ([`pow_lt_minkowskiDiscrBound`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Discriminant/RootDiscr.html#TauCeti.NumberField.pow_lt_minkowskiDiscrBound)). Checking cⁿ < B_n at one starting degree, together with a ratio condition, gives it for every larger degree. Further thresholds of this elementary kind can therefore be added with one numerical check each. That check relies on the monotonicity of (1 + 1/n)ⁿ ([`monotone_one_add_inv_pow`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Field/OneAddInvPow.html#TauCeti.monotone_one_add_inv_pow)).

### Roadmap coverage

Layer 1 is partial. The Minkowski thresholds (§1.4) are done. Still missing are the Dedekind-zeta explicit formula (§1.0), the normalised local differents and power maps on units (§§1.1–1.2), the sharp two- and three-adic different bounds (§1.3), the kernel, positivity and Poitou bound (§§1.5–1.7), Fontaine's finite-flat different bound (§1.8), the degree table for Schoof's fields (§1.9) and the finite-flat arithmetic predicates (§1.10). Layers 2 through 6 are untouched.

## The frontier

- **Normalised local differents** — define `localRootDiscrExp` (§1.1) and prove its tower and tame properties. Nearly every later discriminant argument in Layers 2 and 3 goes through this. It draws on LocalFieldsRamification Layer 3.
- **The tame case of Tate–Serre** — §2.2 needs the degree bounds 2 and 5, which have now landed. It still needs the tame root-discriminant formula from §1.1, kernel-field globalisation, and the abelian-image argument via joint eigenvectors.
- **Small two-ramified fields** — the second target of §3.1: a Galois field unramified at odd primes with root discriminant below 4 has 2-power degree. Its degree bound of 11 is now available. What remains is the character-inertia lemma, the small-group case analysis that excludes S₃ and D₁₀, and quadratic discriminants.
- **Sharp two- and three-adic different bounds** — §1.3, the layer's principal local landmarks, which feed Tate's characteristic-two theorem (§2.4) directly. They need §§1.1–1.2 and the dyadic square-threshold results the roadmap cites as inputs.
- **The Poitou–Odlyzko lower bound** — §§1.0 and 1.5–1.7 are the analytic half of Layer 1. They are required for Serre's characteristic-three case and for the degree table of §1.9. They depend on the Dedekind-zeta functional equation from LFunctions Layer 3.
