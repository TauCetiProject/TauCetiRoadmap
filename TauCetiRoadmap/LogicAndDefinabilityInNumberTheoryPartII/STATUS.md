<!--tauceti-status:v1 {"roadmap":"LogicAndDefinabilityInNumberTheoryPartII","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"rest of 0.1 (constant field, H_d, finiteness and Krull dimension), then 0.2–0.16: uniform families, Rumely, σ_n, constants, algebraic dependence","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"a5a594a01045a4445da915b11be5760f29754e00f83e614d171b6618ea707710","roadmap":"LogicAndDefinabilityInNumberTheoryPartII","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: LogicAndDefinabilityInNumberTheoryPartII

This file documents the status of the LogicAndDefinabilityInNumberTheoryPartII roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has only just started. Its basic invariant, the Kronecker dimension, is defined with a small API. The rest of Layer 0 has not begun, and so have Layers 1–8, including the summit: a single sentence characterizing each finitely generated field.

### Notable definitions and infrastructure

- **The Kronecker dimension** — [`kroneckerDimension`](https://taucetiproject.org/docs/TauCeti/FieldTheory/KroneckerDimension.html#TauCeti.kroneckerDimension) is the transcendence degree over the prime subfield, plus one in characteristic zero, valued in cardinals. Almost every later statement is graded by it: the hypothesis H_d, the definition of a prime divisor, and the sentence σ_n that pins down the dimension. It is [invariant under field isomorphism](https://taucetiproject.org/docs/TauCeti/FieldTheory/KroneckerDimension.html#RingEquiv.kroneckerDimension_eq), which later transport arguments will need.
- **Transcendence degree is monotone along field homomorphisms** — [`RingHom.trdeg_bot_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/AlgebraicIndependent/TranscendenceBasis.html#RingHom.trdeg_bot_le) says a field homomorphism cannot decrease transcendence degree over the prime subfields. A [universe-lifted form](https://taucetiproject.org/docs/TauCeti/RingTheory/AlgebraicIndependent/TranscendenceBasis.html#RingHom.lift_trdeg_bot_le) handles fields in different universes. This general lemma underlies the isomorphism invariance above.

### Roadmap coverage

Layer 0 is partial, and only barely. Within item 0.1, the definition of the Kronecker dimension and its isomorphism invariance have landed. Still missing from 0.1 are the constant field κ and the hypothesis H_d. So are the API facts: the dimension of a finitely generated field is a natural number equal to the Krull dimension of its finitely generated models, κ is a number field or a finite field, and H_d is stable under finite extensions. Items 0.2–0.16 are untouched. Nothing has landed for Layers 1–8: the cohomological local–global principles, nice Pfister presentations, the divisor-detection layers, definable normalizations, bi-interpretability with arithmetic, or the single sentences.

## The frontier

- **The rest of 0.1** — define the constant field and H_d. Show that the Kronecker dimension of a finitely generated field is finite and equals a Krull dimension. Prove that H_d does not depend on the resolution clause outside characteristic two in dimension above three, and that it is preserved under finite extensions. The README draws invariance under algebraic extensions and the strict drop under valuations from QuadraticFormInvariantsPartII §5.7.
- **Uniform definable families (0.3)** — the bookkeeping for formulas whose fibres exhaust a family and are empty when they fail. It needs only Mathlib's first-order ring language, so it can proceed in parallel with 0.1, and 0.4 and 0.7 both build on it.
- **Prime divisors (0.2)** — define geometric prime divisors via the Kronecker dimension of the residue field. This needs the rest of 0.1, the Abhyankar inequality from LocalFieldsRamificationPartII §5.3, and AlgebraicCurves Layer 0.
- **Rumely's uniform arithmetic of global fields (0.7)** — uniform valuation-ring families, the characteristic-type sentence, and definitions of ℤ and 𝔽_p[x]. Beyond 0.3, it is blocked on Hasse norm theorems for cyclic extensions: ClassFieldTheory Layer 13 for number fields, and an open gap for global function fields.
- **Fixed Kronecker dimension is first-order (0.8)** — the sentence σ_n of Poonen and Pop. It waits on 0.4–0.6: interpreted finite extensions, formal coordinates, and isotropy of diagonal forms.
