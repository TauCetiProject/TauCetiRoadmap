<!--tauceti-status:v1 {"roadmap":"ResolutionOfSingularitiesCharacteristicZero","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f","ts":"2026-12-13T02:42:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"regular coordinates, birth-ordered boundaries, weighted presentations, permissible centres, boundary update, test equivalence, normalized orders","state":"partial"},{"id":"Layer 2","remaining":"maximal contact, coefficient equivalence, residual presentation, Samuel presentation and transform, semicoherence, closed-point Hilbert–Samuel","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"projective closure beyond affine schemes, SNC compactification, labelled SNC coordinate contract","state":"partial"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"1f0890d5344e4627abd0c852755f3cd69f6646fc6fe02fe61d2c3299d02ee2cb","roadmap":"ResolutionOfSingularitiesCharacteristicZero","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f"}-->
# Status: ResolutionOfSingularitiesCharacteristicZero

This file documents the status of the ResolutionOfSingularitiesCharacteristicZero roadmap up until `7b8485a` (2026-12-13T02:42:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The affine and formal algebra of Layers 1 and 2 is largely in place. The scheme-level foundations of Layer 1 have begun: stalk order, marked cosupports that are closed on smooth schemes, and controlled transforms under blowup. In Layer 6, Cartier separation is fully proved. The geometric core has not begun: maximal contact, test equivalence, the invariant and its resolving sequences (Layers 3–5), and the quasi-excellent theory of Layer 7.

### Named results

- **Hironaka's formal division theorem** — every power series has a unique quotient-and-remainder decomposition against finitely many series with prescribed graded-lexicographic initial exponents. This is the roadmap's `formalDivision` target ([`TauCeti.formalDivision`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/FormalDivision.html#TauCeti.formalDivision)).
- **Lexicographic Hilbert–Samuel stabilization** — over a field, in finitely many variables, lexicographically nonincreasing Hilbert–Samuel functions of ideals of `K[[X]]` are eventually constant. This is the `hsLexStabilization` target ([`exists_forall_ge_localQuotientHilbertSamuel_eq_of_antitone`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/HilbertSamuel.html#MvPowerSeries.exists_forall_ge_localQuotientHilbertSamuel_eq_of_antitone)).
- **The Bierstone–Milman finite-degree criterion** — for an upward-closed monotone diagram, once the supported-division family spans one homogeneous degree beyond an explicit cutoff, it spans every higher degree ([`span_diagramSpanSet_eq_of_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Diagram/Division.html#Set.span_diagramSpanSet_eq_of_le)). This is §2.9.
- **Closedness of marked cosupports** — on a smooth scheme over a characteristic-zero field, the locus where an ideal sheaf reaches a given order is Zariski closed ([`isClosed_cosupport`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/IdealSheaf/MarkedIdeal/Closed.html#AlgebraicGeometry.Scheme.IdealSheafData.isClosed_cosupport)). The affine form holds on regular algebras of finite type ([`isClosed_cosupport_of_finiteType`](https://taucetiproject.org/docs/TauCeti/RingTheory/MarkedIdeal/Closed.html#TauCeti.MarkedIdeal.isClosed_cosupport_of_finiteType)).
- **Cartier separation** — blowing up the sum of two effective Cartier divisors leaves residual divisors with disjoint supports, satisfying p\*D₁ + D′₂ = p\*D₂ + D′₁ ([`disjoint_support_blowupSupResidualLeft_blowupSupResidualRight`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Blowup/CartierSeparation.html#AlgebraicGeometry.Scheme.IdealSheafData.disjoint_support_blowupSupResidualLeft_blowupSupResidualRight)).

### Notable definitions and infrastructure

- **Stalk order of an ideal sheaf** ([`stalkOrder`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/IdealSheaf/Stalk.html#AlgebraicGeometry.Scheme.IdealSheafData.stalkOrder)) is the scheme-level order behind every cosupport. On affine charts it agrees with the affine ideal order, so the affine marked-ideal theory transfers to schemes.
- **The controlled transform** ([`blowupTransform`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Blowup/Colon.html#AlgebraicGeometry.Scheme.IdealSheafData.blowupTransform)) is the colon of the total transform by a power of the exceptional divisor. It has the §1.6 identities: the total transform factors through it, Cartier centres reduce it to a colon, and it commutes with arbitrary base change.
- **The contact coefficient ideal** ([`contactCoefficientIdeal`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ContactCoefficients.html#TauCeti.contactCoefficientIdeal)) is the common-mark coefficient presentation of a marked family in R[z, x]. It reproduces the family's cosupport on {z = 0} at rational points, and it has the controlled chart-change formula.

### Roadmap coverage

Layer 1 is partial. The affine part (§1.10) is now done, closed cosupport included. Stalk order (§1.2) and scheme cosupport are done, as are the transform identities of §1.6 for ideal sheaves. SNC divisors have the three §1.3 API facts, but without the birth order on labels. Still missing are regular coordinates (§1.1), weighted presentations on submanifolds (§1.4), permissible centres (§1.5), the boundary update after a blowup, test equivalence, and normalized orders with their invariance (§§1.7–1.9).

Layer 2 is partial. Initial diagrams, formal division, stabilization, the finite-degree criterion and derivative ideals (§§2.5, 2.6, 2.8, 2.9, 2.15) are done. The Hilbert–Samuel function (§2.7) lacks a closed-point scheme version. The Samuel jet ideal (§2.10) and the coefficient presentation (§2.2) exist only in polynomial coordinates at rational points. Maximal contact, coefficient equivalence, the residual presentation, the Samuel presentation identity and transform, and semicoherence are untouched.

Layer 6 is partial. Cartier separation (§6.3) is done. Projective closure (§6.1) exists only for affine schemes of finite type. An SNC chart theorem exists over any field, but whether it meets the labelled contract of §6.4 is not established here. The SNC compactification (§6.2) is untouched.

Layers 3, 4, 5 and 7 are untouched. Ring-level quasi-excellence exists, but the scheme regular-morphism predicate of §7.0 was not found.

## The frontier

- **Maximal contact** (§2.1) — show that the derivative-ideal equation of order one is a hypersurface of maximal contact that persists under test transforms. Coefficient equivalence (§2.3) and the residual presentation (§2.4) depend on it.
- **Permissible centres and boundary bookkeeping** (§§1.3, 1.5, 1.6) — the remaining pieces are birth-ordered labels on SNC data, the permissible-centre predicate, and adding the new exceptional divisor to the boundary after each blowup.
- **Test equivalence and normalized orders** (§§1.7–1.9) — nothing has been found for these yet.
- **Closed-point Hilbert–Samuel theory** (§§2.7, 2.10, 2.11) — move the Hilbert–Samuel function and the Samuel jet ideal from rational points of affine space to closed points of smooth schemes, using the residue field. That unlocks the Samuel presentation identity, and with the finite-degree criterion now available, semicoherence (§2.14).
- **Projective closure of quasi-projective schemes** (§6.1) — extend the affine projective closure to reduced quasi-projective schemes, keeping density and the components. The SNC compactification (§6.2) also needs Layer 5.
