<!--tauceti-status:v1 {"roadmap":"SmallRamificationAndAbelianVarietyBaseCases","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.0 explicit formula; §1.2 Borel form and cubic power maps; §1.3 sharp bounds; §§1.6-1.10; §1.1's Galois upper-jump formula","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"682b50974dcd828528f3881956dd54327a2d904796aaeb900c0d8912b109497d","roadmap":"SmallRamificationAndAbelianVarietyBaseCases","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: SmallRamificationAndAbelianVarietyBaseCases

This file documents the status of the SmallRamificationAndAbelianVarietyBaseCases roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is partial, and three of its sections are now in place: the Minkowski thresholds (§1.4), the normalised local different with its local-to-global formula (§1.1, apart from one formula), and the Odlyzko kernel (§1.5). The small-characteristic different bounds, the analytic Poitou–Odlyzko bound and the finite-flat material are still missing. Nothing has landed for the Tate–Serre base cases, Fontaine's theorem, Schoof's theorem, the realisation layer or the base-case table.

### Named results

- **The Minkowski thresholds for root discriminants**: a number field of degree at least 3, 6 or 12 has root discriminant greater than 2, 3 or 4 respectively ([`two_lt_rootDiscr`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Discriminant/RootDiscr.html#TauCeti.NumberField.two_lt_rootDiscr), [`three_lt_rootDiscr`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Discriminant/RootDiscr.html#TauCeti.NumberField.three_lt_rootDiscr), [`four_lt_rootDiscr`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Discriminant/RootDiscr.html#TauCeti.NumberField.four_lt_rootDiscr)).
- **Degree bounds from small root discriminant**: root discriminant at most 2, 3 or 4 forces degree at most 2, 5 or 11. This is the form that the tame case of Tate–Serre and Fontaine's two-ramified fields consume ([`finrank_le_eleven_of_rootDiscr_le_four`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Discriminant/RootDiscr.html#TauCeti.NumberField.finrank_le_eleven_of_rootDiscr_le_four), with companions for 2 and 3).
- **The local-to-global formula for Galois discriminants**: for a Galois number field L, the exponent of p in |d_L| is [L:ℚ] times the normalised different of any completion above p ([`padicValNat_natAbs_discr_eq_finrank_mul_localRootDiscrExp`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/LocalGlobal/RootDiscr.html#TauCeti.NumberField.padicValNat_natAbs_discr_eq_finrank_mul_localRootDiscrExp)). When only one prime ramifies, this gives rd(L) = p^δ ([`rootDiscr_eq_rpow_localRootDiscrExp`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/LocalGlobal/RootDiscr.html#TauCeti.NumberField.rootDiscr_eq_rpow_localRootDiscrExp)).
- **The Odlyzko kernel as a convolution square**: the kernel g(x) = (1−|x|) cos(πx) + sin(π|x|)/π on [−1, 1] is twice the convolution square of a truncated cosine, so it is positive definite and nonnegative ([`odlyzkoKernel_eq_two_mul_convolution`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Discriminant/OdlyzkoKernel.html#TauCeti.odlyzkoKernel_eq_two_mul_convolution), [`isPositiveDefiniteSub_odlyzkoKernel`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Discriminant/OdlyzkoKernel.html#TauCeti.isPositiveDefiniteSub_odlyzkoKernel)).

### Notable definitions and infrastructure

- **The normalised local different δ(E) = d(E)/e(E)** ([`localRootDiscrExp`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Discriminant/Normalized.html#TauCeti.localRootDiscrExp)) is the quantity that every later wild-ramification estimate bounds. It has its tower formula ([`localRootDiscrExp_tower`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Discriminant/Normalized.html#TauCeti.localRootDiscrExp_tower)), monotonicity in towers and invariance under unramified extension. It vanishes exactly for unramified extensions and equals 1 − 1/e exactly for tame ones ([`localRootDiscrExp_eq_one_sub_inv_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Discriminant/Normalized.html#TauCeti.localRootDiscrExp_eq_one_sub_inv_iff)).
- **The signature-free Minkowski bound** ([`minkowskiDiscrBound`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Discriminant/RootDiscr.html#TauCeti.NumberField.minkowskiDiscrBound)) comes with a propagation lemma ([`pow_lt_minkowskiDiscrBound`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Discriminant/RootDiscr.html#TauCeti.NumberField.pow_lt_minkowskiDiscrBound)). Each further elementary threshold therefore costs only one numerical check.
- **Autocorrelations are positive definite**: for any translation-invariant measure, the autocorrelation of a real square-integrable function is positive definite ([`MemLp.isPositiveDefiniteSub_convolution_neg`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Function/Autocorrelation.html#MeasureTheory.MemLp.isPositiveDefiniteSub_convolution_neg)). The kernel's positive definiteness comes from this.

### Roadmap coverage

**Layer 1** is partial:

- **Done:** §1.4 and §1.5.
- **§1.1:** done except the upper-jump expression of δ for Galois extensions, which the index does not contain.
- **§1.2:** the tame inertia-character bound is available in general form ([`card_map_inertiaSubgroup_dvd_card_residueField_sub_one_of_coprime_card`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Tame/InertiaCharacter.html#TauCeti.LocalFieldsRamification.card_map_inertiaSubgroup_dvd_card_residueField_sub_one_of_coprime_card)). The Borel form of local images and the cubic power maps on units are not in the index.
- **Not started:** §1.0 (the Dedekind-zeta explicit formula), §1.3 (the sharp 2- and 3-adic bounds), §1.6 (strip positivity), §1.7 (the Poitou bound), §1.8 (Fontaine's different bound), §1.9 (the degree table) and §1.10 (the finite-flat predicates).

**Layers 2 through 6** are untouched. The index has no level-one residual carriers, no simple group schemes over ℤ, no field criteria and no GL₂-type realisation.

## The frontier

- **Positivity throughout the critical strip (§1.6)**: prove that cosh(ax)/cosh(x/2) is positive definite for |a| ≤ 1/2, then deduce the strip statement for f(x)/cosh(x/2). Its listed inputs are in the tree, including closure of positive definiteness under products and limits ([`IsPositiveDefiniteSub.prod`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/AddGroup.html#TauCeti.IsPositiveDefiniteSub.prod)) and the Lorentzian pairing ([`integral_exp_mul_I_mul_exp_neg_mul_abs`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/ExpNegAbs.html#TauCeti.integral_exp_mul_I_mul_exp_neg_mul_abs)).
- **The Poitou test function and lower bound (§§1.0, 1.7)**: the remaining steps are to scale the new kernel into F_b, bound the integrals I₁ and I₂, and prove P(n, r₁, b) ≤ log |d_K|. The final step needs the Dedekind-zeta explicit formula, which depends on LFunctions Layer 3. §1.9's degree table follows from it.
- **The tame case of Tate–Serre (§2.2)**: the degree bounds, the tame value 1 − 1/e and the one-prime root-discriminant formula are now available. What is missing is the residual-representation carriers of §§2.0–2.1, kernel-field globalisation and the abelian-image argument.
- **Sharp two- and three-adic different bounds (§1.3)**: the bounds δ ≤ 2 and δ ≤ 13/6 − 1/|P| for faithfully represented local extensions. The normalised different and the exact local square theorem ([`unitFiltration_le_range_powMonoidHom_two_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Squares.html#TauCeti.unitFiltration_le_range_powMonoidHom_two_iff)) are in place. What is missing is the Borel form and cubic power maps of §1.2, together with local reciprocity equivariance.
- **Small two-ramified fields (§3.1)**: the degree bound 11 is available. What remains is the character-inertia lemma and the small-group analysis that excludes S₃ and D₁₀.
