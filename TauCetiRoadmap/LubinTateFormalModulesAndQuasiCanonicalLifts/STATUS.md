<!--tauceti-status:v1 {"roadmap":"LubinTateFormalModulesAndQuasiCanonicalLifts","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"heights of formal modules (0.1), the module of adic points (0.2), logarithm convergence (0.3), number-field models (0.4)","state":"partial"},{"id":"Layer 1","remaining":"the Lubin-Tate formal module (1.3), coordinate independence (1.4), the Lubin-Tate polynomial predicate (1.1)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"bea4df106d0605afb057a38e5ab1f84f2df9b20b4b2c7dda1ad3a1abe115cb11","roadmap":"LubinTateFormalModulesAndQuasiCanonicalLifts","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: LubinTateFormalModulesAndQuasiCanonicalLifts

This file documents the status of the LubinTateFormalModulesAndQuasiCanonicalLifts roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has its foundations and nothing beyond them. Formal modules (§0.1) are defined with most of their structural API, and Lubin–Tate interpolation (§1.2) is proved. The Lubin–Tate formal module itself is not built, and Layers 2–9 (torsion and reciprocity, deformations, Honda theory, lattice quotients, quasi-canonical lifts and the BKO towers) have not begun.

### Named results

- **Lubin–Tate interpolation** — for Lubin–Tate series f and g for the same π, there is a power series H with prescribed linear part and f(H) = H(g, …, g); this is Lubin and Tate's Lemma 1, the input to every later construction ([`exists_lubinTate_interpolation`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/LubinTate/Interpolation.html#TauCeti.exists_lubinTate_interpolation)).
- **Uniqueness of interpolating series** — two solutions of the Lubin–Tate functional equation with the same linear part coincide, provided π − π^r is a non-zero-divisor for every r ≥ 2 ([`eq_of_lubinTate_functional_equation`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/LubinTate/Interpolation.html#TauCeti.eq_of_lubinTate_functional_equation)).
- **Uniqueness of the ℤ-module structure** — a commutative formal group law has exactly one formal ℤ-module structure, the one in which n acts by the multiplication series [n] ([`FormalGroup.intFormalModule`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/Module/Basic.html#FormalGroup.intFormalModule), [`instUniqueFormalModuleInt`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/Module/Basic.html#FormalGroup.instUniqueFormalModuleInt)).

### Notable definitions and infrastructure

- **Formal modules** — a commutative formal group law with an action of a ring by endomorphisms that is unital, multiplicative, additive for the formal sum and correct on linear coefficients, with homomorphisms, base change, restriction of scalars and transport along isomorphisms ([`FormalModule`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/Module/Basic.html#TauCeti.FormalModule), [`FormalModule.conj`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/Module/Basic.html#TauCeti.FormalModule.conj)). Every later layer is stated in terms of these objects.
- **Lubin–Tate series** — the predicate of zero constant term, linear coefficient π and reduction X^q, with πX + X^q as the standard example ([`IsLubinTateSeries`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGroup/LubinTate/Interpolation.html#TauCeti.IsLubinTateSeries)).
- **Completeness of power series for the order** — sequences of power series, in one or several variables, that stabilise degree by degree have a limit ([`MvPowerSeries.exists_forall_le_order_sub`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/Order.html#MvPowerSeries.exists_forall_le_order_sub)). This is the analytic tool behind degree-by-degree constructions like interpolation.

### Roadmap coverage

Layer 0 is partial. The formal-module structure of §0.1 is in place with its homomorphisms, base change, restriction of scalars, conjugation and ℤ-action, but heights of formal modules do not appear among the recorded declarations. §0.2 (the module of adic points), §0.3 (convergence of the logarithm) and §0.4 (number-field models of local fields) have not started. Layer 1 is partial. §1.2 interpolation is done, and §1.1 has the Lubin–Tate series predicate and its standard example, but the Lubin–Tate polynomial predicate has not been seen. §1.3 (the Lubin–Tate formal module) and §1.4 (coordinate independence) are not started. Nothing has landed for Layers 2–9.

## The frontier

- **The Lubin–Tate formal module (§1.3)** — build the group law and the action [a] from interpolation, and prove that it is a commutative formal O-module with [π] = f and the unique law with f as an endomorphism. All of the inputs (interpolation, its uniqueness, the formal-module structure) are now available.
- **Heights and the Lubin–Tate polynomial predicate (§0.1, §1.1)** — define the height of a formal module over a field via the first nonzero term of [π], and show how it behaves under restriction to a subring of a finite extension. Add the monic degree-q polynomial variant of the Lubin–Tate predicate.
- **Coordinate independence (§1.4)** — the strict isomorphism between the modules of two Lubin–Tate series for the same π, its uniqueness and its cocycle identity. This follows from §1.3 together with arity-one interpolation.
- **The module of adic points (§0.2)** — the O-module structure on topologically nilpotent points, and its comparison with the points of FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.12. This is needed for §1.4's point isomorphisms and for all of Layer 2.
- **Convergence of the formal logarithm (§0.3)** — evaluate the logarithm on points of finite extensions of ℚ_p, using the supplied coefficient bounds. It is independent of Layer 1 and can proceed in parallel.
