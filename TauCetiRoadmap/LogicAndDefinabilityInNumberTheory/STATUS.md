<!--tauceti-status:v1 {"roadmap":"LogicAndDefinabilityInNumberTheory","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b","ts":"2026-12-25T16:43:08Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","remaining":"the Denef-Pas language, angular components, relative quantifier elimination and Ax-Kochen transfer","state":"untouched"},{"id":"Layer 2","remaining":"manifold form of 2.5(a), 2.5(b), gluing and invariance of gauge measures (2.7), cells and constructible integration, Igusa rationality, 2.8-2.12","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"effective coding and r.e. (4.10-4.11), the bounded universal closure of 4.13 (Davis Lemmas 5.1-5.2), MRDP and integer undecidability (4.14-4.16), 4.17-4.33","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"IsOMinimalExpansion (6.1) onward; general o-minimal structures come from ShimuraVarieties","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"238b303235f523f7117410a64e4c00f2272fe2eb32acc5e2f30c771ed288a638","roadmap":"LogicAndDefinabilityInNumberTheory","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b"}-->
# Status: LogicAndDefinabilityInNumberTheory

This file documents the status of the LogicAndDefinabilityInNumberTheory roadmap up until `f4d86a5` (2026-12-25T16:43:08Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** None of the summits has been reached: not Ax–Kochen, Igusa–Denef rationality, MRDP, Pila–Wilkie, nor conditional André–Oort. Two lanes are under way. In Layer 4 the finite Diophantine normal form (§§4.1–4.9) and the sequence number theorem (§4.12) are done, along with the factorial, binomial and progression-product ingredients of §4.13. In Layer 2 the analytic Jacobian substitution over local fields and the chart-level gauge measure are in place. The tree index has none of the milestones of Layers 0, 1, 3, 5, 6 and 7.

### Named results

- **The finite Diophantine normal form** — a set of natural tuples, indexed by any type, is Diophantine exactly when one integer polynomial with finitely many natural witnesses cuts it out ([`TauCeti.dioph_iff_exists_fin_mvPolynomial`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Dioph/NormalForm.html#TauCeti.dioph_iff_exists_fin_mvPolynomial)).
- **The Diophantine sequence number theorem** — Gödel's β-function has a Diophantine graph, and some code decodes every finite list of naturals through it. This is the coding of finite sequences that MRDP needs, in zero-based natural form ([`Dioph.beta_dioph`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Dioph/Beta.html#Dioph.beta_dioph), [`Nat.exists_beta_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Dioph/Beta.html#Nat.exists_beta_eq)).
- **Davis's Theorem 4.1** — binomial coefficients, factorials and products of arithmetic progressions ∏ₖ₌₁ⁿ (a + bk) are Diophantine functions, the last with no condition on b ([`Dioph.choose_dioph`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Dioph/Factorial.html#Dioph.choose_dioph), [`Dioph.factorial_dioph`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Dioph/Factorial.html#Dioph.factorial_dioph), [`Dioph.prod_range_add_mul_add_one_dioph`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Dioph/Factorial.html#Dioph.prod_range_add_mul_add_one_dioph)).
- **The Jacobian change of variables over a local field** — take a map that is injective on a measurable set and has an invertible strict derivative. Integrating over its image equals integrating over the set, weighted by the normalized absolute value of the Jacobian determinant ([`MeasureTheory.integral_image_eq_integral_normalizedAbsoluteValue_det_smul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Haar/Jacobian.html#MeasureTheory.integral_image_eq_integral_normalizedAbsoluteValue_det_smul)). A general form over proper ultrametric normed spaces also exists ([`MeasureTheory.lintegral_image_eq_lintegral_mul_of_isUltrametricDist`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Jacobian/Ultrametric.html#MeasureTheory.lintegral_image_eq_lintegral_mul_of_isUltrametricDist)).

### Notable definitions and infrastructure

- **Integer polynomials as native Diophantine polynomials.** A ring isomorphism identifies integer polynomials with Mathlib's `Poly` functions on natural assignments and keeps signed coefficients ([`MvPolynomial.polyEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Dioph/MvPolynomial.html#MvPolynomial.polyEquiv)). With it, Layer 4 can use ordinary polynomial syntax. Its inverse is classical, so it gives no effective way to recover syntax.
- **Binomial coefficients as digits.** Once u exceeds the middle binomial coefficient, every C(n, k) is a base-u digit of (u + 1)ⁿ ([`Nat.add_one_pow_div_pow_mod_eq_choose`](https://taucetiproject.org/docs/TauCeti/Data/Nat/Choose/Digits.html#Nat.add_one_pow_div_pow_mod_eq_choose)). Together with the floor formula for n! and the residue formula for progression products, it reduces Davis's Theorem 4.1 to exponentiation.
- **The chart measure of an r-fold top form.** This is Haar measure on a chart, weighted by the gauge density |f|^(1/r) ([`TauCeti.GaugeMeasure.chartMeasure`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/GaugeMeasure/Basic.html#TauCeti.GaugeMeasure.chartMeasure)). It is the local ingredient of the §2.7 measures on analytic manifolds.

### Roadmap coverage

**Layer 4 is partial.** §§4.1–4.9 and §4.12 are done. §4.13 has its arithmetic ingredients but not the closure under ∀i < n. Still to come are the effective coding and recursive enumerability (§§4.10–4.11), the computation graphs, MRDP and integer undecidability (§§4.14–4.16), and everything from general ring Diophantine sets through Koenigsmann's universal definition (§§4.17–4.33).

**Layer 2 is partial.** §2.5(a) holds on open subsets of affine space but not yet on analytic manifolds, and §2.7 has only its chart-level measure. Cells, cell decomposition, constructible integration, definable regularity (§2.5(b)), Igusa rationality and §§2.8–2.12 have not begun.

**Layers 0, 1, 3, 5, 6 and 7 are untouched.** The tree index has no Denef–Pas language, Ax–Kochen transfer, Igusa–Poincaré rationality, definable subassignments or motivic functions, normalized local densities, `IsOMinimalExpansion`, algebraic part or Pila–Wilkie count. It has nothing for André–Oort either. The general o-minimal structures in the tree come from the ShimuraVarieties supplier, not from §6.1.

## The frontier

- **Bounded universal closure (§4.13)** — Davis's Theorem 4.1 is now in place. What remains is Lemmas 5.1–5.2: bound all the witnesses by one integer, take the factorial moduli 1 + kt, encode with the Chinese remainder theorem, and replace the bounded universal block by divisibility by their product. Sums of squares then turn the result into one polynomial.
- **Effective coding and Diophantine ⇒ r.e. (§§4.10–4.11)** — a primitive-recursive polynomial syntax with a witness enumeration, then the witness search showing that every Diophantine set is recursively enumerable. Both extend the normal form directly.
- **Computation graphs and MRDP (§§4.14–4.16)** — once §4.13 is done, prove that partial recursive functions have Diophantine graphs. With §4.11 that gives MRDP, and the four-squares substitution then gives Hilbert's tenth problem over ℤ.
- **Gluing gauge measures (§2.7)** — glue the chart measures over a countable cover and prove invariance under analytic isomorphisms. This also needs the manifold form of §2.5(a).
- **The Denef–Pas language and Ax–Kochen transfer (Layer 1)** — nothing in the tree addresses the first headline theorem. Layer 1 also feeds the cells and constructible integration of §§2.1–2.4.
