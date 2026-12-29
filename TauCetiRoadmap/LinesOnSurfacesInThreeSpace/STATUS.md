<!--tauceti-status:v1 {"roadmap":"LinesOnSurfacesInThreeSpace","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189","ts":"2026-12-28T18:21:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 in a plane: Z(L) ⊆ Z(P) iff L ∣ P for deg L = 1, and at most deg P lines of a plane not inside Z(P) lie in Z(P)","state":"partial"},{"id":"Layer 2","remaining":"§2.3 tangent derivations and the constants lemma; §2.4 exists_flatnessPolynomial_not_dvd and card_special_lines_le","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"f67cd4cf382fe313f2613afc567e7256a993a99d4d018b55d3f07cb2397f6b81","roadmap":"LinesOnSurfacesInThreeSpace","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189"}-->
# Status: LinesOnSurfacesInThreeSpace

This file documents the status of the LinesOnSurfacesInThreeSpace roadmap up until `1473730` (2026-12-28T18:21:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1's summit, the Bézout bound for lines, is proved. In Layer 2 the second fundamental form, the flatness polynomials and the three-lines lemma (§§2.1–2.2) are done, but tangent derivations and "flat surfaces are planes" (§§2.3–2.4) are not. Layer 1 still lacks its two statements about lines in a plane, and Layers 3 to 5 have not begun.

### Named results

- **The Bézout bound for lines** — over an infinite field, two polynomials in three variables with no common factor of positive degree have at most `deg P · deg Q` common lines ([`card_lines_subset_inter_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Bezout/Lines.html#MvPolynomial.card_lines_subset_inter_le)).
- **Divisibility from many lines** — an irreducible `P` divides every `f` that vanishes on more than `deg P · deg f` lines of `Z(P)`. This is the counting tool §2.4 will apply to a flatness polynomial ([`dvd_of_lines_subset`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Bezout/Lines.html#MvPolynomial.dvd_of_lines_subset)).
- **The three-lines lemma** — a point lying on three distinct lines of `Z(P)` is critical or flat. At a regular point the second fundamental form vanishes ([`secondFundamentalForm_eq_zero_of_three_lines`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/SecondFundamentalForm.html#MvPolynomial.secondFundamentalForm_eq_zero_of_three_lines)), and all nine flatness polynomials vanish there over an infinite field with `2 ≠ 0` ([`flatnessVector_eval_eq_zero_of_three_lines`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/FlatnessVector.html#MvPolynomial.flatnessVector_eval_eq_zero_of_three_lines)).
- **The flatness criterion** — the nine flatness polynomials all vanish at a point exactly when the gradient or the second fundamental form vanishes there. Their entries have degree at most `3 deg P − 4` ([`forall_eval_flatnessVector_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/FlatnessVector.html#MvPolynomial.forall_eval_flatnessVector_eq_zero_iff), [`totalDegree_flatnessVector_apply_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/FlatnessVector.html#MvPolynomial.totalDegree_flatnessVector_apply_le)).
- **Two asymptotic directions** — at a regular point with nonzero second fundamental form, the asymptotic vectors lie on at most two lines through the origin. They lie on exactly one when the form is degenerate, and on exactly two over a separably closed field when it is nondegenerate ([`exists_forall_isAsymptotic_iff_mem_span_singleton_or_of_isSepClosed`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/SecondFundamentalForm.html#MvPolynomial.exists_forall_isAsymptotic_iff_mem_span_singleton_or_of_isSepClosed)).

### Notable definitions and infrastructure

- **Taylor forms** — [`taylorForm`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/HasseDeriv/Taylor.html#MvPolynomial.taylorForm) is the coefficient of `t^s` in `P(x + t v)`, viewed as a form in the direction. A line lies in `Z(P)` exactly when all its Taylor coefficients vanish ([`line_subset_zeroLocus_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZeroLocus.html#MvPolynomial.line_subset_zeroLocus_iff)).
- **The second fundamental form** — [`secondFundamentalForm`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/SecondFundamentalForm.html#MvPolynomial.secondFundamentalForm) is the Hessian form on the tangent plane. With it come [asymptotic vectors](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/SecondFundamentalForm.html#MvPolynomial.IsAsymptotic) and the fact that, when `Nᵢ ≠ 0`, the frame `e_j × N`, `e_k × N` spans the tangent plane ([`tangentSpace_eq_span_pair`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/FlatnessVector.html#MvPolynomial.tangentSpace_eq_span_pair)).
- **Special lines** — [`IsSpecialLine`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/FlatnessVector.html#MvPolynomial.IsSpecialLine) holds for a line on which all nine flatness polynomials vanish. A line with more than `3 deg P − 4` such points is special.

### Roadmap coverage

**Layer 1** is partial:
- §1.1 (Taylor forms and the line criteria) and §1.3 (the Bézout bound and its divisibility corollary) are done.
- In §1.2, the quadric through three lines and the transversal statement are proved. The tree holds neither of the other two: `Z(L) ⊆ Z(P)` exactly when `L ∣ P` for `L` of degree one, or that a plane not inside `Z(P)` holds at most `deg P` lines of `Z(P)`.

**Layer 2** is partial:
- §2.1 and §2.2 are done in full. Their hypotheses are weaker than the roadmap's characteristic zero: they need only `2 ≠ 0`, plus an infinite field where lines are involved.
- The tree holds no tangent derivations `D_{ab}` or constants lemma (§2.3), and neither `exists_flatnessPolynomial_not_dvd` nor `card_special_lines_le` (§2.4).

**Layers 3, 4 and 5** are untouched. The tree holds no asymptotic forms in a chart or discriminant `Δᵢ`, no flecnodal condition, no multiplication matrix or regulus minors, and no exceptional-line structure theorems.

## The frontier

- **The constants lemma (§2.3)** — define the tangent derivations `D_{ab} = Nₐ ∂_b − N_b ∂ₐ` and prove that, over an algebraically closed field and for irreducible `P`, a ratio `f/g` killed by every `D_{ab}` modulo `P` is a constant modulo `P`.
- **Flat surfaces are planes (§2.4)** — show that an irreducible `P` of degree at least `2` does not divide all its flatness polynomials. Then bound the special lines in `Z(P)` by `d (3d − 4)`. The count is now immediate from the degree bound and [`dvd_of_lines_subset`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Bezout/Lines.html#MvPolynomial.dvd_of_lines_subset). The non-divisibility still waits on §2.3.
- **Asymptotic forms in a chart (§3.1)** — define `asymptoticForm`, the coefficients `u_mᵀ H u_n` and the discriminant `Δᵢ`, and relate them to the second fundamental form in the frame `e_j × N`, `e_k × N`. Its prerequisites, §1.1 and §2.1, are both in place, so this can proceed alongside §2.3.
- **Lines in a plane (§1.2)** — prove the degree-one divisibility criterion and the bound of `deg P` lines in a plane not contained in `Z(P)`.
- **From a point to a line and beyond (§3.2, Layers 4–5)** — these wait on §2.3 and §3.1.
