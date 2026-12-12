<!--tauceti-status:v1 {"roadmap":"EllipticFunctionsLiouvilleTheory","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.3: the period group, its discreteness, the period lattice of a non-constant elliptic function, and the periods of ℘","state":"partial"},{"id":"Layer 2","remaining":"§2.3 ellipticOrder and Liouville's third theorem (zeros equal poles, value count, order ≥ 2, order of deriv); §2.4 Abel's condition","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"db1b2b28696aa0b9f4fc4dc2bffc75961c83c229734851fb1070d09bb37426ff","roadmap":"EllipticFunctionsLiouvilleTheory","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: EllipticFunctionsLiouvilleTheory

This file documents the status of the EllipticFunctionsLiouvilleTheory roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** §§1.1–1.2 of Layer 1 are done: elliptic functions, their subalgebra and period parallelograms. Liouville's first and second theorems (§§2.1–2.2) are proved. The period group (§1.3), Liouville's third theorem, Abel's condition, and all of Layers 3 and 4 have not been started.

### Named results

- **Liouville's first theorem** — an elliptic function without poles is constant off a discrete set ([`PeriodPair.IsEllipticFunction.exists_eventuallyEq_const`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Elliptic/Liouville.html#PeriodPair.IsEllipticFunction.exists_eventuallyEq_const)). The same holds without zeros, and two elliptic functions with the same principal parts differ by a constant.
- **Functions with the same divisor** — two elliptic functions with the same zeros and poles, neither vanishing off a discrete set, differ by a nonzero constant factor ([`PeriodPair.IsEllipticFunction.exists_eventuallyEq_const_mul_of_divisor_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Elliptic/Liouville.html#PeriodPair.IsEllipticFunction.exists_eventuallyEq_const_mul_of_divisor_eq)).
- **Liouville's second theorem** — the residues of an elliptic function in a half-open period parallelogram add up to zero ([`PeriodPair.IsEllipticFunction.finsum_residue_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Elliptic/Liouville.html#PeriodPair.IsEllipticFunction.finsum_residue_eq_zero)).
- **The residue theorem on a period parallelogram** — for a function analytic on the frontier and off a closed discrete set, the boundary integral is `2πi` times the residue sum inside. A sign records the orientation `Im(ω₂/ω₁)` ([`PeriodPair.integral_parallelogramPolygon_eq_finsum_residue`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Elliptic/Period/Parallelogram/Boundary.html#PeriodPair.integral_parallelogramPolygon_eq_finsum_residue)). Applying it to `f′/f` and `z f′/f` is how the README proves the third theorem and Abel's condition.
- **Independence of the corner** — a sum of a periodic quantity over a period parallelogram does not depend on where the parallelogram sits ([`PeriodPair.finsum_mem_periodParallelogram_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Elliptic/Period/Parallelogram/Basic.html#PeriodPair.finsum_mem_periodParallelogram_eq)). This is what lets every count be computed on a convenient parallelogram.

### Notable definitions and infrastructure

- **Elliptic functions** ([`PeriodPair.IsEllipticFunction`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Elliptic/Function.html#PeriodPair.IsEllipticFunction)) — meromorphic on `ℂ` and periodic at every point under every lattice vector. They form a [`ℂ`-subalgebra](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Elliptic/Function.html#PeriodPair.ellipticSubalgebra) closed under inverses, derivatives, translation and reflection. This makes `f′/f` available for the later counts.
- **The period parallelogram** ([`PeriodPair.periodParallelogram`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Elliptic/Period/Parallelogram/Basic.html#PeriodPair.periodParallelogram)) — the half-open cell `{a + sω₁ + tω₂ : 0 ≤ s, t < 1}`, meeting each class modulo the lattice exactly once and holding finitely many zeros and poles of any meromorphic function. Every finsum in Layer 2 is taken over it.
- **The boundary polygon** ([`PeriodPair.parallelogramPolygon`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Elliptic/Period/Parallelogram/Boundary.html#PeriodPair.parallelogramPolygon)) — the boundary of the parallelogram as a contour. It comes with the facts the remaining contour arguments need: it winds once about interior points and not at all about exterior ones, the boundary integral of a doubly periodic function vanishes, and some parallelogram has its frontier clear of any given discrete set.

### Roadmap coverage

Layer 1 is partial. §1.1 and §1.2 are done, and §1.3 is untouched: the period group, its discreteness for non-constant functions, the period lattice and the periods of `℘`. Layer 2 is partial. §2.1 is done, including both of its targets stated in prose, and §2.2 is done. §2.3 (the definition `ellipticOrder`, zeros equal poles, the value count, order at least two, the order of the derivative) and §2.4 (Abel's condition) have not landed. Layers 3 and 4 are untouched: Hermite's decomposition, Abel's theorem, even elliptic functions, `R(℘) + ℘′ S(℘)`, the addition theorems and the torus function field.

## The frontier

- **Liouville's third theorem (§2.3)** — define `ellipticOrder` and show that the divisor sums to zero over a period parallelogram. The README's route applies the second theorem to `f′/f`, using the residue of a logarithmic derivative. The value count, order at least two and the order of the derivative follow from there.
- **Abel's condition (§2.4)** — the zeros minus the poles sum to a lattice vector. It needs the parallelogram residue theorem applied to `z f′/f`, together with the integrality of `(1/2πi)∫ f′/f` along an edge.
- **Periods (§1.3)** — show that the periods of a non-constant meromorphic function form a discrete subgroup, and that those of a non-constant elliptic function form the lattice of a period pair. This is independent of Layer 2 and blocks nothing listed above.
- **Hermite's decomposition (§3.1)** — write every elliptic function as a constant plus a combination of `ζ(z − u)` and its derivatives. It needs Liouville's first and second theorems, which are now both in place.
- **Even elliptic functions (§4.1)** — show that an even elliptic function is a rational function of `℘`. It waits on the value count of §2.3.
