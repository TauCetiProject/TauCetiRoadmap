<!--tauceti-status:v1 {"roadmap":"AbelianSurfacesModularity","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","remaining":"the ten outer classes of PGSp₄(𝔽₃) (§1.1), then Frobenius classes at 2 and the fifteen allowed mod-3 images","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"Honda–Tate and point-count links in §4.1, mod-3 classes in §4.2, the §4.11 curve enumeration, and §§4.3–4.10, 4.12–4.13","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"1162b2c387a3f4568dd2aaeeb1774803507790b2739107c9ba264fc384159c65","roadmap":"AbelianSurfacesModularity","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: AbelianSurfacesModularity

This file documents the status of the AbelianSurfacesModularity roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the opening of Layer 4 has started: the integer-polynomial side of the ordinary Weil quartics of §4.1, with their explicit enumeration at 2 and their count at 3. No modularity statement, residual-image computation or local realization has landed. The roadmap's own target file records that none of its headline theorems can yet be stated against the current library.

### Named results

- **The Weil-quartic criterion** — the symmetric quartic X⁴ + aX³ + bX² + qaX + q² has all complex roots of absolute value √q exactly when |a| ≤ 4√q and 2|a|√q − 2q ≤ b ≤ a²/4 + 2q. As a consequence, |b| ≤ 6q and there are only finitely many such quartics for each q ([`isWeilPolynomial_symmetricQuartic_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Quartic.html#TauCeti.isWeilPolynomial_symmetricQuartic_iff)).
- **The sixteen ordinary Weil quartics at 2** — the ordinary quartics X⁴ + aX³ + bX² + 2aX + 4 are exactly sixteen explicitly listed coefficient pairs (a, b) ([`setOf_isOrdinaryWeilQuartic_two`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Quartic.html#TauCeti.setOf_isOrdinaryWeilQuartic_two)).
- **The forty ordinary Weil quartics at 3** — there are exactly forty at p = 3. This is the count §4.11 starts from, although no explicit list is given ([`ncard_setOf_isOrdinaryWeilQuartic_three`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Quartic.html#TauCeti.ncard_setOf_isOrdinaryWeilQuartic_three)).
- **Ordinary elliptic products** — (X² − t₁X + p)(X² − t₂X + p) is an ordinary Weil quartic exactly when t₁² ≤ 4p, t₂² ≤ 4p and p divides neither trace. It is stated for integer traces, not yet for elliptic curves ([`isOrdinaryWeilQuartic_neg_add_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Quartic.html#TauCeti.isOrdinaryWeilQuartic_neg_add_iff)).

### Notable definitions and infrastructure

- **The ordinary Weil quartic predicate** — at a prime p, the roots have absolute value √p and p ∤ b. This is the README's §4.1 predicate, and the enumerations in §4.2 and §4.11 are phrased in terms of it ([`IsOrdinaryWeilQuartic`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Quartic.html#TauCeti.IsOrdinaryWeilQuartic)).
- **The symmetric quartic** — the integer polynomial X⁴ + aX³ + bX² + qaX + q². Its reciprocity identity and its form X²·g(X + q/X) reduce root questions to a quadratic in the trace variable ([`symmetricQuartic`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Quartic.html#TauCeti.symmetricQuartic)).

### Roadmap coverage

Layer 4 is partial. In §4.1, the polynomial predicate, the reciprocity identity, the coefficient bounds, finiteness and the elliptic-product criterion are in place. Still missing from §4.1 are the comparisons with abelian surfaces: Honda–Tate, the point count Q(1) and the unit roots. Of §4.2, only the list of sixteen exists, without the classes modulo 3. Of §4.11, only the count of forty exists. §§4.3–4.10, 4.12 and 4.13 are untouched. Layers 0–3 and 5–9 are untouched.

## The frontier

- **Classes modulo 3 of the sixteen quartics (§4.2)** — reduce each listed quartic modulo 3 and match it against the characteristic polynomials of §1.1. The polynomial reductions can be done now. The matching to projective classes needs §1.1.
- **The outer classes of PGSp₄(𝔽₃) (§1.1)** — this is a finite-group computation on Mathlib's symplectic group: the ten classes, their sizes and characteristic polynomials, and the 40- and 27-point cycle types. It depends on nothing else in the roadmap and feeds §§1.2–1.4 and §4.2.
- **Weil quartics as Frobenius polynomials (§4.1)** — identify ordinary Weil quartics with isogeny classes of ordinary abelian surfaces over 𝔽_p, and record Q(1) as the point count and the two unit roots. This waits on the Honda–Tate and point-count suppliers (AbelianSchemesAndArithmeticModuliPartII F3.2, AbelianVarietiesOverFiniteFields §§1.2, 6.1–6.3).
- **The explicit S₆ ≅ Sp₄(𝔽₂) dictionary (§2.1)** — normalize the supplied even-subset isomorphism in the fixed basis, then derive the two S₅ embeddings and the strong-oddness test of §2.3. The abstract isomorphism comes from AbelianSchemesAndArithmeticModuli A3.12.
- **Ordinary genus-two curves over 𝔽₃ (§4.11)** — enumerate the 864 ordinary equations among the 40 classes and find the ten that are not 3-distinguished. This needs the genus-two smoothness specialization of §4.4 and the Jacobian–Frobenius comparison as well as the count already in place.
