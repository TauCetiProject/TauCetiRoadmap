<!--tauceti-status:v1 {"roadmap":"ModularityAndLanglandsExtensions","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"unassessed"},{"id":"Layer 1","remaining":"weight one and Artin targets, symmetric power lifts and SP_n for n at most 5 (sections 1.1-1.6, 1.8-1.15)","state":"partial"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","remaining":"Sato-Tate itself (4.34) via symmetric-power L-function nonvanishing, equidistribution from L-functions (4.14), purity and Ramanujan targets","state":"partial"},{"id":"Layer 5","state":"unassessed"}],"readme_sha":"6d645cb6eae362ef3b8e3a56779f515c069df508116e13c7838b784fc40f79a0","roadmap":"ModularityAndLanglandsExtensions","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: ModularityAndLanglandsExtensions

This file documents the status of the ModularityAndLanglandsExtensions roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** None of the roadmap's four headline theorems is proved yet. Two targets have begun. Layer 1's finite-field projective image condition (§1.7) is complete. The elliptic Sato–Tate theorem (§4.34) has its definitions and its reduction to symmetric-power character sums, but not the analytic input that would finish it. This first report rests on a single window of work, and nothing in that window touches Layers 0, 2, 3 or 5.

### Named results

- **The Weyl criterion for Frobenius angles** — the Frobenius angles of an elliptic curve over ℚ are equidistributed for (2/π) sin²θ dθ exactly when every positive-degree symmetric-power character has good-prime average tending to zero ([`WeierstrassCurve.tendsto_frobeniusAngle_average_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/SatoTate/WeylCriterion.html#WeierstrassCurve.tendsto_frobeniusAngle_average_iff)).
- **The Weyl criterion on SU(2)** — averages over finite samples converge against every continuous class function exactly when they tend to zero against each symmetric-power character of positive degree ([`TauCeti.SU2.tendsto_expect_classFunction_iff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/Weyl/Criterion.html#TauCeti.SU2.tendsto_expect_classFunction_iff)).
- **The Weyl integration formula in angle form** — integrating a continuous function of the conjugacy angle against Haar probability on SU(2) is integrating it against (2/π) sin²θ on [0, π] ([`TauCeti.SU2.integral_comp_conjugacyAngle`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/Weyl/Angle.html#TauCeti.SU2.integral_comp_conjugacyAngle)).
- **Symmetric-power characters are Chebyshev polynomials** — on an element with conjugacy angle θ, the character of Sym^d is U_d(cos θ) ([`TauCeti.SU2.character_symPower_eq_chebyshevU_eval_cos_conjugacyAngle`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/Completeness.html#TauCeti.SU2.character_symPower_eq_chebyshevU_eval_cos_conjugacyAngle)).
- **The Frobenius-angle factorization of the Euler factor** — at a good prime, 1 − a_p T + pT² = (1 − αT)(1 − ᾱT) over ℂ with α = √p e^{iθ_p}, so that cos θ_p = a_p/(2√p) ([`WeierstrassCurve.map_localPolynomial_eq_mul`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/FrobeniusAngle.html#WeierstrassCurve.map_localPolynomial_eq_mul)).

### Notable definitions and infrastructure

- **Frobenius angles and good primes** — the [Frobenius angle](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/FrobeniusAngle.html#WeierstrassCurve.frobeniusAngle) and the [good primes up to x](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/MinimalModel/GoodPrimes.html#WeierstrassCurve.goodReductionPrimes) are read off the minimal model over ℚ_p rather than the given equation. This makes them invariants of the curve, and it is the form in which the Sato–Tate statement averages. A companion criterion handles integral equations whose discriminant is not divisible by p¹²: such an equation [has good reduction at p exactly when p does not divide its discriminant](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/MinimalModel/GoodPrimes.html#WeierstrassCurve.hasGoodReductionAt_baseChange_iff_not_dvd).
- **The SU(2) conjugacy angle** — [a continuous, complete conjugacy invariant](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/ConjugacyClasses.html#TauCeti.SU2.conjugacyAngle) with values in [0, π], which turns class functions on SU(2) into functions on an interval.
- **The projective image sandwich condition** — the [residual image hypothesis of Newton–Thorne's Theorem 2.1](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/ProjectiveImageSandwich/Basic.html#TauCeti.IsProjectiveImageSandwich), stated for any [projective image](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/ProjGenLinGroup/ProjectiveImage.html#MonoidHom.projectiveImage) in PGL₂(K) with its strict field-size bound.

### Roadmap coverage

**Layer 1** is partial. §1.7 is done, including all four of the README's checks. The other Layer 1 targets (weight one, the Artin conjecture, low-rank transfers and symmetric powers up to rank five) have no work in this report. **Layer 4** is partial. §4.34 has its definitions, their API and the Weyl-criterion reduction, but neither the theorem itself nor the README's numerical checks for y² = x³ − x + 1 appear among the declarations. The general L-function equidistribution theorem (§4.14) and the purity and Ramanujan targets have not begun. For **Layers 0, 2, 3 and 5** nothing landed in this window, and with no earlier report it is not established whether anything landed before it, so they are recorded as unassessed.

## The frontier

- **The Sato–Tate theorem for elliptic curves over ℚ (§4.34)** — what remains is to show that, for each m ≥ 1 and E without CM, the symmetric-power character averages over good primes tend to zero. The roadmap obtains this from L^S(Sym^m E, s) being holomorphic and nonvanishing on Re s ≥ 1, through §2.39, Brauer induction and soluble descent.
- **Equidistribution from L-functions (§4.14)** — the step from L-function nonvanishing to vanishing character averages. It needs the Wiener–Ikehara theorem from ArithmeticDirichletSeries. The group-theoretic half exists only for SU(2).
- **The §4.34 checks** — the point counts and angles of y² = x³ − x + 1 at 5 and 7, and the check that the non-minimal model E′ has the same angle at 5. These are near and self-contained.
- **Potential automorphy of the symmetric powers of a non-CM elliptic curve (§2.39)** — the deep arithmetic input to Sato–Tate, resting on the Layer 2 potential automorphy apparatus and its suppliers.
- **Symmetric power lifts and SP_n for n ≤ 5 (§§1.10–1.15)** — the rest of Layer 1's low-rank programme, which depends on the imported Gelbart–Jacquet, Kim–Shahidi and Kim transfers.
