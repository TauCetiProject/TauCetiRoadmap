<!--tauceti-status:v1 {"roadmap":"LinesOnSurfacesInThreeSpace","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 in a plane: Z(L) ⊆ Z(P) iff L ∣ P for deg L = 1, and at most deg P lines of a plane not inside Z(P) lie in Z(P)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"421e9e232e2e9ae99f5bca6c32bec403e39ec6d197a6e938b7d6cbd5db84f077","roadmap":"LinesOnSurfacesInThreeSpace","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: LinesOnSurfacesInThreeSpace

This file documents the status of the LinesOnSurfacesInThreeSpace roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1's headline result, the Bézout bound for lines over an infinite field, is proved, along with the Taylor-form language and the line criteria it rests on. Layer 1 is partial only because its two statements about lines in a plane are absent. Layers 2 to 5 (critical and flat points, asymptotic directions, the two-line detector, and the descent to characteristic-zero fields) have not begun.

### Named results

- **The Bézout bound for lines** — over an infinite field, two polynomials in three variables with no common factor of positive degree have at most `deg P · deg Q` common lines ([`card_lines_subset_inter_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/BezoutLines.html#MvPolynomial.card_lines_subset_inter_le); for the set of all common lines, [`ncard_setOf_lines_subset_inter_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/BezoutLines.html#MvPolynomial.ncard_setOf_lines_subset_inter_le)).
- **Divisibility from many lines** — an irreducible `P` divides every `f` that vanishes on more than `deg P · deg f` lines of `Z(P)`. This is the form in which Layer 2 will count special lines ([`dvd_of_lines_subset`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/BezoutLines.html#MvPolynomial.dvd_of_lines_subset); the version for infinitely many lines is [`dvd_of_setOf_lines_infinite`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/BezoutLines.html#MvPolynomial.dvd_of_setOf_lines_infinite)).
- **The line criterion** — over an infinite field, a line lies in `Z(P)` exactly when the restriction `P(p + t v)` is the zero polynomial, and it lies in `Z(PQ)` exactly when it lies in `Z(P)` or `Z(Q)` ([`line_subset_zeroLocus_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroLocus.html#MvPolynomial.line_subset_zeroLocus_iff), [`line_subset_zeroLocus_mul_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroLocus.html#MvPolynomial.line_subset_zeroLocus_mul_iff)).
- **Three lines lie on a quadric** — any three lines lie in the zero set of a nonzero polynomial of degree at most two. It is stated in `Kⁿ` for `n ≥ 3`, as a case of a general count of lines against the dimension of polynomials of bounded degree ([`exists_ne_zero_totalDegree_le_two_three_lines_subset_zeroLocus`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/SurfaceThroughLines.html#TauCeti.exists_ne_zero_totalDegree_le_two_three_lines_subset_zeroLocus)).
- **Transversals of disjoint zero sets** — a polynomial vanishing on more pairwise disjoint sets than its degree vanishes on every line meeting all of them. This gives the roadmap's statement that a quadric through three pairwise disjoint lines contains all of their common transversals ([`line_subset_zeroLocus_of_pairwise_disjoint`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/SurfaceThroughLines.html#MvPolynomial.line_subset_zeroLocus_of_pairwise_disjoint)).

### Notable definitions and infrastructure

- **Taylor forms** — [`taylorForm`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/HasseDeriv/Taylor.html#MvPolynomial.taylorForm) is the coefficient of `t^s` in `P(x + t v)`, a form of degree `s` in the direction with polynomial coefficients in the point. Order one is the differential, twice order two is the Hessian form, and an Euler identity links consecutive orders. These are the objects in which Layers 2 to 4 phrase the second fundamental form and flecnodal conditions.
- **The Bézout dimension count** — the intersection of the multiples of two coprime polynomials inside polynomials of bounded degree is controlled ([`map_mulLeft_inf_map_mulLeft_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Finrank.html#MvPolynomial.map_mulLeft_inf_map_mulLeft_le)). An interpolation criterion makes evaluation at finitely many points surjective ([`map_pi_aeval_eq_top`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Evaluation/Span.html#MvPolynomial.map_pi_aeval_eq_top)).

### Roadmap coverage

Layer 1 is partial. §1.1 (Taylor forms and the line criteria) and §1.3 (the Bézout bound and its divisibility corollary) are done. §1.2 is half done: the quadric through three lines and the transversal statement are proved. A search of the tree finds neither that a degree-one `L` divides `P` exactly when `Z(L) ⊆ Z(P)`, nor that a plane not inside `Z(P)` holds at most `deg P` lines of `Z(P)`. Layers 2, 3, 4 and 5 are untouched. The tree holds no flatness polynomials, tangent derivations, asymptotic forms or discriminants, multiplication matrix, or structure theorems for this roadmap.

## The frontier

- **Lines in a plane (§1.2)** — prove that `Z(L) ⊆ Z(P)` if and only if `L ∣ P` for `L` of degree one, and that a plane not contained in `Z(P)` contains at most `deg P` lines of `Z(P)`. These are the last pieces of Layer 1. The route is an affine change of coordinates followed by the Kaplan–Matoušek–Sharir transversal-line argument.
- **The second fundamental form (§2.1)** — define the tangent plane, asymptotic vectors and flat points at a regular point. Then prove that a point on three lines of `Z(P)` is critical or flat. The quadratic Taylor form is now available to express `vᵀ H v`.
- **The flatness polynomials (§2.2)** — define the nine flatness polynomials `(H (e_j × N)) × N`, bound their degree by `3 deg P − 4`, and show that they all vanish at a point exactly when it is critical or flat.
- **The constants lemma (§2.3)** — show that over an algebraically closed field, a ratio killed by every tangent derivation modulo an irreducible `P` is a constant modulo `P`. With §2.2 it unlocks "flat surfaces are planes" (§2.4), whose line count will use [`dvd_of_lines_subset`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/BezoutLines.html#MvPolynomial.dvd_of_lines_subset).
- **Layers 3 to 5** — asymptotic forms in a chart, the passage from a point to a line, the doubly-ruled-quadric theorem and the two structure theorems all wait on Layer 2.
