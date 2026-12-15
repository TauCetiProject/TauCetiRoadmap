<!--tauceti-status:v1 {"roadmap":"ComplexMultiplicationAndExplicitReciprocityPartII","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83","ts":"2026-12-09T12:27:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"CM⁰ and H_CM, Colmez functional Z̃ and h_Col, analytic average of §0.3, height linearity §0.2, IndividualColmez predicate","state":"partial"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","remaining":"Hodge line ω₀ on Y₀ for §2.6; crystalline, Breuil–Kisin and de Rham realizations §§2.1–2.5, 2.7–2.8","state":"partial"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 9","state":"unassessed"},{"id":"Layer 10","state":"unassessed"},{"id":"Layer 11","state":"unassessed"},{"id":"Layer 12","state":"unassessed"},{"id":"Layer 13","state":"unassessed"}],"readme_sha":"e5d318ef35e5424d8986d16334b7b422317fb48609ab2067a25d4098264f7737","roadmap":"ComplexMultiplicationAndExplicitReciprocityPartII","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83"}-->
# Status: ComplexMultiplicationAndExplicitReciprocityPartII

This file documents the status of the ComplexMultiplicationAndExplicitReciprocityPartII roadmap up until `e84b508` (2026-12-09T12:27:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The character side of Layer 0 is in place. Overlaps and their averages are defined with their symmetries, and the average CM character of §0.3 is proved in both counting and Artin form. The analytic side of Layer 0 has not begun: the class-function spaces, Colmez's functional and height linearity. In Layer 2, the algebra of the standard CM quadratic line (§2.6) is done, but its Hodge line over the CM model is not. Nothing in the evidence touches the other layers.

### Named results

- **The average CM character** — for a CM field of degree 2d, the averaged overlaps of all 2^d CM types sum to 2^(d−1)(d + Ind χ). Here χ is the quadratic character of the stabilizer in Aut(ℂ) of a conjugate pair of embeddings, so this is the roadmap's §0.3 identity in Artin form ([`TauCeti.CMType.finsum_averageOverlap_eq_indClassFun_of_isCMField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMType/Overlap/QuadraticCharacter.html#TauCeti.CMType.finsum_averageOverlap_eq_indClassFun_of_isCMField)). The counting form, with fix(σ) − swap(σ) in place of 2 Ind χ, came first ([`TauCeti.CMType.finsum_averageOverlap`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMType/Overlap.html#TauCeti.CMType.finsum_averageOverlap)).
- **The complement identity** — a⁰_Φ(σ) + a⁰_Φ(cσ) = #Φ for complex conjugation c. This is the constant-sum condition that defines CM⁰ ([`TauCeti.CMType.averageOverlap_add_averageOverlap_starRingAut_mul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMType/Overlap.html#TauCeti.CMType.averageOverlap_add_averageOverlap_starRingAut_mul)).
- **Induction scaling of averaged overlaps** — inducing a CM type along a finite extension K/F multiplies a⁰ by [K : F], which is the character half of §0.2 ([`TauCeti.CMType.averageOverlap_induced_algebraMap`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMType/Overlap/Induced.html#TauCeti.CMType.averageOverlap_induced_algebraMap)).
- **Complex conjugation is a positive involution** — on a CM field, Tr_{K/ℚ}(x x̄) > 0 for every x ≠ 0 ([`NumberField.IsCMField.trace_mul_star_pos`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMField/Trace.html#NumberField.IsCMField.trace_mul_star_pos)).
- **Positivity of the standard CM line** — the norm form Q₀(f_a) = Tr_{K⁺/ℚ}(aā) on the conjugate-linear maps x ↦ a·x̄ is positive definite, which is what makes the §2.6 metric positive ([`TauCeti.StarLinearSelf.normForm_posDef`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMField/StandardQuadraticLine.html#TauCeti.StarLinearSelf.normForm_posDef)).

### Notable definitions and infrastructure

- **The conjugacy-averaged overlap** a⁰_Φ, the mean of #(Ψ ∩ σΨ) over the Aut(ℂ)-orbit of Φ ([`TauCeti.CMType.averageOverlap`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMType/Overlap.html#TauCeti.CMType.averageOverlap)). It generates H_CM, and Colmez's heights are to be evaluated on it.
- **The quadratic character of a conjugate pair**, defined on the stabilizer in Aut(ℂ) of {φ, conj ∘ φ} ([`RingHom.conjPairSign`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMType/Overlap/QuadraticCharacter.html#RingHom.conjPairSign)). For a CM field this stabilizer fixes the real embedding of K⁺, so inducing the character to Aut(ℂ) plays the role of Ind χ_E/F. Colmez's functional will be applied to this induced character.
- **The squared Hodge norm** |[z, z̄]₀| on the complexified standard CM line ([`TauCeti.StarLinearSelf.hodgeNormSq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMField/StandardQuadraticLine.html#TauCeti.StarLinearSelf.hodgeNormSq)). It is positive, scales by |λ|² and is preserved under CM field isomorphisms. It is the metric that the determinant of Layer 3 and the Hodge-line comparison of Layer 4 will use on ω₀.

### Roadmap coverage

Layer 0 is partial. In §0.1 the overlaps and their averages are present, with the complement identity, invariance and computation through finite quotients. CM⁰, H_CM, the Artin expansion, Z̃ and h_Col are absent. §0.2 has only the induction scaling. §0.3 is done as a character identity, in counting and Artin form, but its analytic consequence for averaged Colmez heights is not. §0.4 is untouched. Layer 2 is partial. The algebraic content of §2.6 is in place: evaluation at 1, the norm and trace forms, the integral lattice, positive definiteness, the Hodge norm and transport. The filtered Hodge line ω₀ on Y₀ is not, and nothing has appeared for §§2.1–2.5 or 2.7–2.8. Layers 1, 3, 4 and 9–13 have nothing in the evidence. The roadmap's signature file records their carriers as missing, so they are probably unstarted, but this report does not establish that.

## The frontier

- **Colmez's functional and the analytic average (§§0.1, 0.3)** — define Z̃ through finite-image Artin characters and set h_Col = Z̃(a⁰_Φ). Applying it to the Artin-form identity then gives the averaged h_Col value. This needs regularity and nonvanishing at 0 for odd Artin L-functions, from AnalyticNumberTheoryPartI, and the conductor of Ind χ, which is D_E/D_F.
- **CM⁰ and the overlap span H_CM** — define both as ℚ-subspaces of locally constant class functions. The facts that each generator is inversion-invariant and vanishes at c are already proved for overlaps.
- **The Hodge line ω₀ (rest of §2.6)** — the quadratic space and its metric exist. What remains is to realize ω₀ = Fil¹V₀,dR on the CM model Y₀, which needs the finite étale CM models of §1.3 and the CM bundles of §2.4.
- **The total reflex pair and its character (§§1.5–1.6)** — the identity a⁰_(E♯,Φ♯) = (1/(2d))Σ_Φ a⁰_Φ can build on the induction and product results, but E♯ must be constructed first.
- **Height linearity on H_CM (§0.2)** — this is blocked on stable Faltings heights of CM abelian varieties, which the signature file lists as missing.
