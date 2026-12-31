<!--tauceti-status:v1 {"roadmap":"EffectiveBounds","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8","ts":"2026-12-29T08:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"}],"readme_sha":"3aa3db6b698e2c2a0fe079dd66f54f94c957a5b455c4793fa39e8b3055dd9efb","roadmap":"EffectiveBounds","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8"}-->
# Status: EffectiveBounds

This file documents the status of the EffectiveBounds roadmap up until `6eb5ff9` (2026-12-29T08:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All four layers are done: the explicit Layer-1 bounds, the measure-free lattice-point engine reconciled with `ZLattice`, the effective Hermite–Minkowski count, and an explicit regulator lower bound in every unit rank. Only the Brauer–Siegel aspiration has not begun.

### Named results

- **Effective Hermite–Minkowski count** — inside a fixed extension `A/ℚ`, at most `(2C+1)^(D+1)·D` number fields have `|d_K| ≤ N`. Here `D` is Mathlib's degree bound and `C` is an explicit coefficient height. This turns Mathlib's finiteness theorem into a count ([`NumberField.ncard_setOf_finiteDimensional_abs_discr_le_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EffectiveBounds/HermiteCount/Basic.html#NumberField.ncard_setOf_finiteDimensional_abs_discr_le_le)).
- **Explicit regulator lower bound** — for a field of degree `d` and unit rank `r`, `R_K ≥ δ(d)^r / r!` with `δ(d) = log 2 / (N(d)+1)`. The bound is positive in every rank, and in rank zero it agrees with the regulator, which is `1` ([`regulatorLowerBound_le_regulator`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EffectiveBounds/Regulator.html#TauCeti.NumberField.Units.regulatorLowerBound_le_regulator)).
- **Unit height gap** — every nontorsion unit of a degree-`d` field has relative logarithmic height at least `δ(d)`. The proof counts bounded powers, so it never picks an ineffective Northcott minimum ([`unitHeightLowerBound_le_logHeight₁`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EffectiveBounds/UnitHeight.html#TauCeti.NumberField.Units.unitHeightLowerBound_le_logHeight₁)).
- **Explicit ideal count** — for `X ≥ 1`, at most `X²·2ⁿ` nonzero integral ideals have norm at most `X`. No uniform bound like this follows from the asymptotic count, and it feeds the class-number bound `h_F ≤ |d_F|·4ⁿ` ([`NumberField.card_ideal_absNorm_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EffectiveBounds/IdealCount/Basic.html#NumberField.card_ideal_absNorm_le)). It also has a form with a natural-number bound `N`, which needs no cast ([`ncard_ideal_absNorm_le_nat`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EffectiveBounds/IdealCount/Basic.html#NumberField.ncard_ideal_absNorm_le_nat)).
- **Lattice doubling** — for any discrete `ℤ`-submodule of `ι → ℂ`, including any full `ZLattice`, the doubled polydisc contains at most `49^#ι` times as many points as the original. The proof uses no measure theory ([`ncard_inter_pi_closedBall_two_le_pow_mul_of_discreteTopology`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometryOfNumbers/Doubling.html#TauCeti.GeometryOfNumbers.ncard_inter_pi_closedBall_two_le_pow_mul_of_discreteTopology)).

### Notable definitions and infrastructure

- **Fundamental systems of controlled height** — take any `r` units whose logarithmic embeddings are independent. Some fundamental system then has a product of heights at most `r!/2^(r-1)` times the product of their `ℓ¹` log norms. This is the step that turns the height gap into a regulator bound ([`exists_fundSystem_prod_logHeight₁_le_of_isMaxRank`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Units/FundamentalSystem.html#TauCeti.NumberField.Units.exists_fundSystem_prod_logHeight₁_le_of_isMaxRank)).
- **Unit-log covolume normalization** — put the induced Euclidean volume on the sum-zero hyperplane. The full weighted logarithmic unit lattice then has covolume `√(r+1)·R_K`, which ties the Euclidean picture of the unit lattice to Mathlib's regulator ([`covolume_fullUnitLattice_fullLogEuclideanVolume`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Units/Log/Covolume.html#TauCeti.covolume_fullUnitLattice_fullLogEuclideanVolume)).
- **Bounded-house count** — an explicit bound `N(d)` on how many algebraic integers of degree at most `d` have house at most two. This single constant drives both the height gap and the regulator bound ([`unitPowerCountBound`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EffectiveBounds/UnitHeight.html#TauCeti.NumberField.Units.unitPowerCountBound)).

### Roadmap coverage

Layers 0–3 are done, and so are the three worked examples: `|d_{ℚ(i)}| = 4`, `h_{ℚ(√−5)} ≤ 320`, and doubling on the Gaussian lattice.

- **Layer 1** has the discriminant bound from a basis of integers ([`abs_discr_le_of_basis_isIntegral`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EffectiveBounds/Discriminant/Basic.html#NumberField.abs_discr_le_of_basis_isIntegral)), together with its equality case for an integral basis ([`discr_eq_of_integralBasis`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Discriminant/OfIntegralBasis.html#NumberField.discr_eq_of_integralBasis)). It also has the ideal count in real, natural-number and degree-uniform forms, the class-number bound, and the unit-square index `[O_F^× : (O_F^×)²] ≤ 2ⁿ`.
- **Layer 0** has its required reconciliation: the `box` wrapper is gone, and doubling applies to discrete submodules.
- **Layer 2** is the effective count.
- **Layer 3** has the explicit regulator lower bound and the full-log covolume normalization. The rank-zero case is fully worked: a field has rank zero exactly when it has one infinite place, and then its regulator is `1`. For the analytic class number formula, the roadmap's own audit uses Mathlib's fundamental-cone volume and residue formula rather than reproving them.

The Brauer–Siegel horizon is untouched.

## The frontier

- **Sharper regulator bounds** — the proved bound is fully explicit, but it decays quickly in the degree because `N(d)` is a crude count of bounded-house integers. The README asks only for an explicit bound, so sharpening it would be new work beyond the roadmap.
- **Brauer–Siegel** — `log(h_F·R_F) ∼ log √|d_F|`, with explicit constants. This is the README's long-horizon aspiration. A search of the current tree finds no statement of it. The nearest inputs are the analytic class number formula for the continued Dedekind zeta function ([`tendsto_sub_one_mul_dedekindZetaC`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/DedekindZeta/Completed.html#TauCeti.LFunctions.tendsto_sub_one_mul_dedekindZetaC)) and a Mertens product for number fields. The analytic heart of the theorem, upper and lower bounds on the residue at `s = 1` in terms of `|d_F|`, does not turn up in a search of the tree.
