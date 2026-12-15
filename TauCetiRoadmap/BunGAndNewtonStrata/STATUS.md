<!--tauceti-status:v1 {"roadmap":"BunGAndNewtonStrata","to_sha":"de90b9f049eeed48e9df3e674da3180b10db207b","ts":"2026-12-10T01:28:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"B(G) as a twisted-conjugacy quotient with its groupoid, pure inner twisting, families of G-isocrystals","state":"unassessed"},{"id":"Layer 1","remaining":"existence of Newton slopes and sigma-conjugacy for GL_n, decent representatives, descended kappa, classification by (nu, kappa), J_b, B(G,{mu})","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"7cfdbd1c30c88f486d1317571f34b3b457bada95ab9c40e62b6c0ad9c06bd75f","roadmap":"BunGAndNewtonStrata","to_sha":"de90b9f049eeed48e9df3e674da3180b10db207b"}-->
# Status: BunGAndNewtonStrata

This file documents the status of the BunGAndNewtonStrata roadmap up until `de90b9f` (2026-12-10T01:28:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 1 has started. For isocrystals, the slope tuples that occur are now classified exactly, and slopes are unique when they exist. Still missing are the existence of slopes for every isocrystal and the σ-conjugacy half of the GL_n classification. Integral Kottwitz descent exists on representatives. Nothing about B(G) for a general reductive G is proved, and Layers 2–4 on Bun_G have not begun.

### Named results

- **Realization of Newton vectors** — over the fraction field of the Witt vectors of a perfect field, a rational n-tuple is a Newton vector exactly when it is decreasing and is the slope tuple of [an isocrystal of height n](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/DecentBasis/WittVector.html#WittVector.isNewtonVector_iff_antitone_and_exists_bijective_hasNewtonSlopes). The general form holds whenever σ fixes a uniformizer [of a rank-one discrete valuation](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/DecentBasis/Realization.html#TauCeti.isNewtonVector_iff_antitone_and_exists_bijective_hasNewtonSlopes) that σ preserves.
- **Every admissible slope tuple occurs** — if σ fixes π ≠ 0, a tuple in which each slope λ of multiplicity m has mλ integral is the slope tuple of [a direct sum of standard blocks D(mλ, m)](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/DecentBasis/Realization.html#TauCeti.exists_bijective_hasNewtonSlopes). Over a rank-one discrete valuation, this condition [characterizes the realizable tuples](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/DecentBasis/Realization.html#TauCeti.exists_bijective_hasNewtonSlopes_iff).
- **Uniqueness of Newton slopes** — if σ fixes π and preserves a valuation with v(π) ≠ 1, any two slope tuples of a σ-semilinear map have the same values with the same multiplicities, and [at most one is decreasing](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/DecentBasis.html#LinearMap.HasNewtonSlopes.eq_of_antitone).
- **Slope denominators divide multiplicities** — for a uniformizer of a rank-one discrete valuation, the [denominator of each slope divides the number of times it occurs](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/DecentBasis.html#LinearMap.HasNewtonSlopes.den_dvd_card_filter). This allows (1/2, 1/2) and rules out (1/2).
- **Abelian twisted conjugacy is detected by coinvariants** — in an abelian group with automorphism τ, two elements are [τ-conjugate exactly when they have the same integral τ-coinvariant class](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Cyclic/ZPowers.html#MonoidHom.toCoinvariants_id_eq_iff). For the sign automorphism of ℤ these coinvariants are [ℤ/2](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Cyclic/ZPowers.html#TauCeti.intZPowersRepresentationNegCoinvariantsEquiv), a torsion class that rational invariants lose.

### Notable definitions and infrastructure

- **Newton slopes of a semilinear map** ([`HasNewtonSlopes`](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/DecentBasis.html#LinearMap.HasNewtonSlopes)): a positive power Φ^r acts diagonally on some basis by π^{r s_i}. It is stated for any valued field with a Frobenius fixing π. It is closed under [direct sums](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/DecentBasis/Realization.html#LinearMap.HasNewtonSlopes.piMap), and its period [can be replaced by any multiple](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/DecentBasis.html#LinearMap.HasNewtonSlopes.exists_basis_iterate_mul).
- **The coinvariant class of an equivariant homomorphism** ([`toCoinvariants`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Cyclic/ZPowers.html#MonoidHom.toCoinvariants)): it is [invariant under σ-conjugation](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Cyclic/ZPowers.html#MonoidHom.toCoinvariants_mul_mul_inv_map), natural and surjective when the homomorphism is. This is the integral Kottwitz invariant at the level of representatives.
- **Frobenius norms of diagonalizing bases** ([`twistedNorm_toMatrix_eq_diagonal`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SemilinearMap.html#LinearMap.twistedNorm_toMatrix_eq_diagonal)): if Φ^r is diagonal on a basis, the r-fold norm A σ(A) ⋯ σ^{r−1}(A) of Φ's matrix equals that diagonal matrix. This is the matrix half of the decency equation.

### Roadmap coverage

Layer 1 is partial. For the GL_n classification stated under §1.11, uniqueness of slopes, the denominator condition and the realization of every admissible tuple are proved. Existence of slopes for an arbitrary isocrystal is not, and neither is σ-conjugacy of matrices with equal slopes. The §1.8 integral descent exists on representatives but has not been descended to σ-classes or tied to the reductive κ̃, and the Newton side of §1.8 is absent. Decency (§§1.9, 1.12) has the norm lemma and period multiples at the basis level, but no decent representatives. Nothing is shown for the rest of Layer 1, including the general (ν, κ) classification, straight elements, J_b and acceptable sets. Layer 0 is unassessed. Layers 2, 3 and 4 are untouched.

## The frontier

- **Existence of Newton slopes** — show that every isocrystal over the Witt fraction field with algebraically closed residue field has a tuple of Newton slopes. This is the Dieudonné–Manin input, owed by VectorBundlesAndIsocrystals Layer 1.
- **Injectivity in the GL_n classification** (`wittGL_newton_classification` in `Suggested.lean`) — matrices with equal slopes are σ-conjugate. With existence of slopes and the realization above, this completes the classification.
- **Decent representatives for GL_n** (§1.12) — rewriting Φ in a slope basis should make the r-fold Frobenius norm diag(p^{a_i}), by the norm lemma and period multiples. This needs existence of slopes first.
- **Descending κ to σ-classes** (§1.8) — turn representative invariance into a map on the twisted-conjugacy quotient and an equivalence with coinvariants for abelian groups, then connect it to the representative Kottwitz homomorphism of ReductiveGroupsPartII §RG2.1.5.
- **B(G) and its representative groupoid** (§0.6) — the base of every later layer. Its status is not established here.
