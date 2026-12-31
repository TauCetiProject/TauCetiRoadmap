<!--tauceti-status:v1 {"roadmap":"ResolutionOfSingularitiesCharacteristicZero","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf","ts":"2026-12-22T12:04:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"completion identification of regular coordinates, birth-ordered labels, permissible centres, boundary update, test equivalence, invariance of normalized orders","state":"partial"},{"id":"Layer 2","remaining":"maximal contact on schemes, coefficient equivalence, s* clause of residual presentation, Samuel presentation and transform, semicoherence, closed-point Hilbert–Samuel","state":"partial"},{"id":"Layer 3","remaining":"exceptional history, invariant word, recursive invariant and its properties, extended invariant, finite resolution existence","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"projective closure beyond affine schemes, SNC compactification, labelled SNC coordinate contract","state":"partial"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"1f0890d5344e4627abd0c852755f3cd69f6646fc6fe02fe61d2c3299d02ee2cb","roadmap":"ResolutionOfSingularitiesCharacteristicZero","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
# Status: ResolutionOfSingularitiesCharacteristicZero

This file documents the status of the ResolutionOfSingularitiesCharacteristicZero roadmap up until `4439b07` (2026-12-22T12:04:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The affine and formal algebra of Layers 1 and 2 is largely in place, now including normalized orders and the residual presentation. Layer 6's Cartier separation is proved, and Layer 3 has its first monomial-centre computations. The geometric core is still missing: test equivalence, maximal contact on smooth schemes, the recursive invariant with its resolving sequences (Layers 3–5), and the quasi-excellent theory of Layer 7.

### Named results

- **Hironaka's formal division theorem** — every power series has a unique quotient and remainder against finitely many series with prescribed graded-lexicographic initial exponents ([`TauCeti.formalDivision`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/FormalDivision.html#TauCeti.formalDivision)).
- **Lexicographic Hilbert–Samuel stabilization** — over a field, in finitely many variables, lexicographically nonincreasing Hilbert–Samuel functions of ideals of K[[X]] are eventually constant ([`exists_forall_ge_localQuotientHilbertSamuel_eq_of_antitone`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/HilbertSamuel.html#MvPowerSeries.exists_forall_ge_localQuotientHilbertSamuel_eq_of_antitone)).
- **Closedness of marked cosupports** — on a smooth scheme over a characteristic-zero field, the locus where an ideal sheaf reaches a given order is Zariski closed ([`isClosed_cosupport`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/IdealSheaf/MarkedIdeal/Closed.html#AlgebraicGeometry.Scheme.IdealSheafData.isClosed_cosupport)).
- **The axis-test formula for the normalized order** — after product with a line and β axis blowups, a pair (β, α) passes the §1.9 test exactly when β(µ − 1) − α ≥ 1, so µ = 1 + sup (α+1)/β ([`normalizedOrder_eq_one_add_iSup_axisTestSet`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/AxisBlowup.html#TauCeti.normalizedOrder_eq_one_add_iSup_axisTestSet)). Proved at rational points in polynomial coordinates.
- **Cartier separation** — blowing up the sum of two effective Cartier divisors leaves residual divisors with disjoint supports ([`disjoint_support_blowupSupResidualLeft_blowupSupResidualRight`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Blowup/CartierSeparation.html#AlgebraicGeometry.Scheme.IdealSheafData.disjoint_support_blowupSupResidualLeft_blowupSupResidualRight)).

### Notable definitions and infrastructure

- **Normalized, exceptional and residual orders** ([`normalizedOrder`](https://taucetiproject.org/docs/TauCeti/RingTheory/MarkedIdeal/NormalizedOrder.html#TauCeti.normalizedOrder), [`residualOrder`](https://taucetiproject.org/docs/TauCeti/RingTheory/MarkedIdeal/NormalizedOrder.html#TauCeti.residualOrder)) are the numerical entries of the future invariant. Defined at every prime for weighted families, they support the residual presentation, whose normalized order is [one when 0 < ν < ∞](https://taucetiproject.org/docs/TauCeti/RingTheory/MarkedIdeal/ResidualPresentation.html#TauCeti.normalizedOrder_residualPresentation_eq_one).
- **The controlled transform** ([`blowupTransform`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Blowup/Colon.html#AlgebraicGeometry.Scheme.IdealSheafData.blowupTransform)) divides the total transform by a power of the exceptional divisor.
- **The contact coefficient ideal** ([`contactCoefficientIdeal`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ContactCoefficients.html#TauCeti.contactCoefficientIdeal)) is the common-mark coefficient presentation of a marked family in R[z, x]. It reproduces the family's cosupport on {z = 0}.

### Roadmap coverage

**Layer 1 is partial.**
- *Done:* affine order and marked sums (§1.10), stalk order and scheme cosupport (§1.2), the §1.6 transform identities, and normalized orders (§1.8), with all three of their API facts at the level of rings.
- *Partial:* in §1.9, only the axis test-set formula exists.
- *Missing:* invariance under test equivalence (§1.9). Étale coordinates exist ([`exists_isEtaleCoordinates`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Morphisms/Etale/Coordinates.html#AlgebraicGeometry.SmoothOfRelativeDimension.exists_isEtaleCoordinates)), but the completion identification of §1.1 was not found. Birth-ordered labels, weighted presentations on submanifolds, permissible centres, the boundary update and test equivalence (§§1.3–1.7) were not found either.

**Layer 2 is partial.**
- *Done:* initial diagrams, formal division, stabilization, the finite-degree criterion and derivative ideals (§§2.5, 2.6, 2.8, 2.9, 2.15).
- *In polynomial coordinates at rational points only:* the coefficient presentation (§2.2), the Samuel jet ideal (§2.10), and the derivative and persistence computations of maximal contact (§2.1).
- *At ring level:* the residual presentation (§2.4), without its s* clause.
- *Untouched:* coefficient equivalence, the Samuel presentation identity and transform, semicoherence, and a closed-point Hilbert–Samuel function.

**Layer 3 is partial.** Minimal monomial centres (§3.5) and the drop in a monomial's order over them (§3.6) exist for integer exponents in polynomial charts. Everything else in the layer is untouched, from the exceptional history onwards.

**Layer 6 is partial.** Cartier separation (§6.3) is done. Projective closure exists only for affine schemes of finite type, and the SNC compactification is untouched.

**Layers 4, 5 and 7 are untouched.** No scheme-level regular-morphism predicate (§7.0) was found.

## The frontier

- **Test equivalence** (§1.7) — none of the test relations has been found. The invariance of µ (§1.9), adjoining the maximal-contact pair, coefficient equivalence (§2.3) and the s* clause of §2.4 all wait on it.
- **Maximal contact in regular coordinates** (§§1.1, 2.1) — the order-one derivative and its persistence under controlled transforms and pure pullback are proved in polynomial charts at rational points. What remains is to move them to étale coordinates at closed points and to show that the contact hypersurface is smooth and contains the cosupport.
- **Permissible centres and boundary bookkeeping** (§§1.3, 1.5, 1.6) — this needs birth-ordered SNC labels, the permissible-centre predicate, and adding the new exceptional divisor to the boundary after each blowup.
- **Closed-point Hilbert–Samuel theory** (§§2.7, 2.10, 2.11) — the Hilbert–Samuel function and the Samuel jet ideal have to move from rational points of affine space to closed points of smooth schemes. That opens the Samuel presentation identity and semicoherence (§2.14).
- **Projective closure of quasi-projective schemes** (§6.1) — the affine projective closure needs to be extended to quasi-projective schemes. The SNC compactification also needs Layer 5.
