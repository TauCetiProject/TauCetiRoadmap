<!--tauceti-status:v1 {"roadmap":"LogicAndDefinabilityInNumberTheory","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"unassessed"},{"id":"Layer 1","remaining":"the Denef-Pas language, relative quantifier elimination and Ax-Kochen transfer; no work recorded in the material seen","state":"unassessed"},{"id":"Layer 2","remaining":"manifold form of 2.5(a), 2.5(b), gluing and invariance of gauge measures (2.7), cells and constructible integration, Igusa rationality, 2.8-2.12","state":"partial"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","remaining":"effective coding and r.e. (4.10-4.11), bounded universal closure through MRDP and integer undecidability (4.13-4.16), the rational branch (4.17-4.33)","state":"partial"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"}],"readme_sha":"7d1eda70734fed1af692817b70be18a173f9163c6f30c1effa4b74b3f8c4cc3d","roadmap":"LogicAndDefinabilityInNumberTheory","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: LogicAndDefinabilityInNumberTheory

This file documents the status of the LogicAndDefinabilityInNumberTheory roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** None of the summits has been reached: not Ax–Kochen, Igusa–Denef rationality, MRDP, Pila–Wilkie, nor conditional André–Oort. Two lanes have begun. In Layer 4, the polynomial comparison and the finite Diophantine normal form (§§4.1–4.9) are done, and so is the sequence number theorem (§4.12). In Layer 2, the analytic Jacobian substitution over local fields and the chart-level gauge measure are in place. This is the first report on the roadmap. The other layers had no work in the material it covers, and that material does not settle whether they are untouched.

### Named results

- **The finite Diophantine normal form** — a set of natural tuples, indexed by any type, is Diophantine exactly when one integer polynomial with finitely many natural witnesses cuts it out ([`TauCeti.dioph_iff_exists_fin_mvPolynomial`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Dioph/NormalForm.html#TauCeti.dioph_iff_exists_fin_mvPolynomial)).
- **The Diophantine sequence number theorem** — Gödel's β-function has a Diophantine graph, and every finite list of naturals is decoded by it from some code. This gives the coding of finite sequences that MRDP needs, in zero-based natural form ([`Dioph.beta_dioph`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Dioph/Beta.html#Dioph.beta_dioph), [`Nat.exists_beta_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Dioph/Beta.html#Nat.exists_beta_eq)).
- **The Jacobian change of variables over a local field** — for a map injective on a measurable set with invertible strict derivative, the integral over the image equals the integral over the set weighted by the normalized absolute value of the Jacobian determinant ([`MeasureTheory.integral_image_eq_integral_normalizedAbsoluteValue_det_smul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Haar/Jacobian.html#MeasureTheory.integral_image_eq_integral_normalizedAbsoluteValue_det_smul)). There is also a general form over proper ultrametric normed spaces ([`MeasureTheory.lintegral_image_eq_lintegral_mul_of_isUltrametricDist`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Jacobian/Ultrametric.html#MeasureTheory.lintegral_image_eq_lintegral_mul_of_isUltrametricDist)).

### Notable definitions and infrastructure

- **Integer polynomials as native Diophantine polynomials.** A ring isomorphism identifies integer polynomials with Mathlib's `Poly` functions on natural assignments, keeping signed coefficients ([`MvPolynomial.polyEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Dioph/MvPolynomial.html#MvPolynomial.polyEquiv)). It lets the rest of Layer 4 work with ordinary polynomial syntax. Its inverse is classical, and no effective syntax recovery is claimed.
- **The chart measure of an r-fold top form.** This is Haar measure on a chart, weighted by the gauge density |f|^(1/r) ([`TauCeti.GaugeMeasure.chartMeasure`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/GaugeMeasure/Basic.html#TauCeti.GaugeMeasure.chartMeasure)). It is the local ingredient of the §2.7 measures on analytic manifolds.

### Roadmap coverage

Layer 4 is partial. §§4.1–4.9 and §4.12 are done; the effective coding and recursive enumerability (§§4.10–4.11), the route to MRDP and integer undecidability (§§4.13–4.16), general ring Diophantine sets (§4.17) and the whole rational branch through Koenigsmann's universal definition (§§4.18–4.33) remain. Layer 2 is partial. §2.5(a) holds on open subsets of affine space but not yet for analytic manifolds, and §2.7 has only its chart-level measure. The definable regularity of §2.5(b) has nothing reported, and neither do cells, cell decomposition, constructible integration, Igusa rationality or the later point-count sections (§§2.1–2.4, 2.6, 2.8–2.12). For Layers 0, 1, 3, 5, 6 and 7 the supplied material records no landed work. They are left unassessed rather than called untouched.

## The frontier

- **Effective coding and Diophantine ⇒ r.e. (§§4.10–4.11)** — a primitive-recursive polynomial syntax with a witness enumeration, then the witness search showing every Diophantine set is recursively enumerable. Both directly extend the normal form now in place.
- **Bounded universal closure and computation graphs (§§4.13–4.14)** — with the sequence number theorem available, the next step is closing Diophantine predicates under ∀i<n. Diophantine graphs for partial recursive functions follow from that. Together with §4.11 they give MRDP (§4.15), and then Hilbert's tenth problem over ℤ (§4.16).
- **Gluing gauge measures (§2.7)** — glue the chart measures over a countable chart cover and prove invariance under analytic isomorphisms. This also needs the manifold form of §2.5(a), whose local-field substitution theorem now exists. The roadmap's checks, such as volume q⁻¹ for π²(dx)⊗2 on O_F, are not yet established.
- **The Denef–Pas language and Ax–Kochen transfer (Layer 1)** — nothing in the supplied material addresses the first headline theorem. Layer 1 also feeds the cells and constructible integration of §§2.1–2.4.
