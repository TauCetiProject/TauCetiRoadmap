<!--tauceti-status:v1 {"roadmap":"ComplexMultiplicationAndExplicitReciprocityPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"CM0 and H_CM spaces, Colmez functional and h_Col, Artin form and analytic average of 0.3, height linearity, IndividualColmez predicate","state":"partial"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 9","state":"unassessed"},{"id":"Layer 10","state":"unassessed"},{"id":"Layer 11","state":"unassessed"},{"id":"Layer 12","state":"unassessed"},{"id":"Layer 13","state":"unassessed"}],"readme_sha":"972e5d75bf62f4a12ca301cdf5516570106c4e0d97bc829851901a840d318197","roadmap":"ComplexMultiplicationAndExplicitReciprocityPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: ComplexMultiplicationAndExplicitReciprocityPartII

This file documents the status of the ComplexMultiplicationAndExplicitReciprocityPartII roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The combinatorial core of Layer 0 is in place. CM-type overlaps and their conjugacy averages are defined, with their symmetries and the counting form of the average CM character. The analytic side of Layer 0 has not appeared: the class-function spaces, Colmez's functional and height linearity. The evidence here shows nothing for Layers 1–13. This is the first report, so work that predates it is covered only where it shows up in the current material.

### Named results

- **The average CM character** — for a ring with 2d complex embeddings and a CM type, the averaged overlaps of all 2^d CM types sum at σ to 2^(d−2)(2d + fix(σ) − swap(σ)). This is the roadmap's §0.3 identity, with fix(σ) − swap(σ) standing for twice the induced quadratic character ([`TauCeti.CMType.finsum_averageOverlap`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMType/Overlap.html#TauCeti.CMType.finsum_averageOverlap)).
- **The complement identity** — a⁰_Φ(σ) + a⁰_Φ(cσ) = #Φ for complex conjugation c, the constant-sum condition that defines CM⁰ ([`TauCeti.CMType.averageOverlap_add_averageOverlap_starRingAut_mul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMType/Overlap.html#TauCeti.CMType.averageOverlap_add_averageOverlap_starRingAut_mul)).
- **Averages through a finite Galois quotient** — the conjugacy average can be computed as a normalized sum over any finite quotient of Aut(ℂ) whose kernel fixes every embedding, as §0.1 requires ([`TauCeti.CMType.averageOverlap_eq_inv_card_mul_sum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMType/Overlap.html#TauCeti.CMType.averageOverlap_eq_inv_card_mul_sum)).
- **Induction scaling of averaged overlaps** — inducing a CM type along a finite extension K/F multiplies a⁰ by [K : F]. This is the character half of §0.2's induction statement ([`TauCeti.CMType.averageOverlap_induced_algebraMap`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMType/Overlap/Induced.html#TauCeti.CMType.averageOverlap_induced_algebraMap)).
- **The number of CM types** — a ring with 2d complex embeddings has exactly 2^d CM types, so the roadmap's averages run over every type once ([`TauCeti.CMType.card_eq_two_pow`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMType/Basic.html#TauCeti.CMType.card_eq_two_pow)).

### Notable definitions and infrastructure

- **The overlap** a_Φ(σ) = #(Φ ∩ σΦ) of a CM type with its translate by an automorphism of ℂ ([`TauCeti.CMType.overlap`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMType/Overlap.html#TauCeti.CMType.overlap)). It is invariant under inversion and vanishes at c. These are the two properties that will separate H_CM from CM⁰.
- **The conjugacy-averaged overlap** a⁰_Φ, the mean of a_Ψ over the Aut(ℂ)-orbit of Φ ([`TauCeti.CMType.averageOverlap`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMType/Overlap.html#TauCeti.CMType.averageOverlap)). It is a class function and depends only on the orbit of the type. It is additive on product CM types ([`TauCeti.CMType.averageOverlap_prod`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMType/Overlap/Prod.html#TauCeti.CMType.averageOverlap_prod)), and it is the generator from which H_CM and Colmez's heights are to be built.
- **The overlap character on the absolute Galois group of ℚ**, with the same degree scaling under induction ([`TauCeti.CMType.galoisAverageOverlap_induced_algebraMap`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMType/Overlap/Induced.html#TauCeti.CMType.galoisAverageOverlap_induced_algebraMap)). It connects the Aut(ℂ) formulation to the Γ_ℚ class functions the roadmap uses.

### Roadmap coverage

Layer 0 is partial. In §0.1 the overlap and its averaged form are present with the complement identity, conjugation and inversion invariance, vanishing at c and computation through finite quotients. The spaces CM⁰ and H_CM, the Artin expansion and Colmez's functional Z̃ and h_Col are absent. In §0.2 only the induction scaling of overlap characters is present, not height invariance or linearity. In §0.3 the counting identity is proved, but neither its Artin-character form nor the analytic consequence for averaged Colmez heights. §0.4, the IndividualColmez predicate, is untouched. Layers 1–4 and 9–13 have nothing in the evidence available here. The roadmap's own signature file records their carriers as missing: stable Faltings heights of CM abelian varieties, integral CM families, the total reflex family and orthogonal special divisors. So they are most likely unstarted, but this report does not establish that.

## The frontier

- **Artin form of the average character** — rewrite fix(σ) − swap(σ) as twice the induced quadratic character Ind χ_E/F, to get the README's 2^(d−2)(1 + (1/d) Ind χ) statement.
- **CM⁰ and the overlap span H_CM** — define both as ℚ-subspaces of locally constant class functions on Γ_ℚ. Then show that every generator is inversion-invariant and vanishes at c, so that H_CM is proper. The overlap symmetries already supply the generator facts.
- **Colmez's analytic functional** — define Z̃ through finite-image Artin characters and h_Col(E,Φ) = Z̃(a⁰_Φ), then apply it to the average character to get the analytic average of §0.3. This needs the Artin L-function regularity and nonvanishing inputs from AnalyticNumberTheoryPartI.
- **Height linearity on H_CM (§0.2)** — this is blocked on stable Faltings heights of CM abelian varieties, which the roadmap's signature file lists as missing.
- **Total reflex characters (§1.6)** — the character identity a⁰_(E♯,Φ♯) = (1/(2d)) Σ_Φ a⁰_Φ can draw on the induction and product results. It first needs the total reflex algebra E♯ of §1.5.
