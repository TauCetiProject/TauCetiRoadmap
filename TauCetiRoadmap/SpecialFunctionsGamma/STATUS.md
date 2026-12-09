<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsGamma","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"reflection and multiplication formulas for polygamma (1.4); Gauss series for digamma off the poles (1.2)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"Pochhammer duplication (4.3); Wielandt, Gauss multiplication, vertical-line values, Gauss digamma theorem, Kummer series","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"7bb3439de57dbb06a07193c27c653fb896f29a66e7f471383f99788890663da3","roadmap":"SpecialFunctionsGamma","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: SpecialFunctionsGamma

This file documents the status of the SpecialFunctionsGamma roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is mostly done: the residues of ψ, Gauss's series for ψ′ off the poles, the polygamma functions with their series, and the values at the integers and half-integers are all proved, but the reflection and multiplication formulas for ψ⁽ⁿ⁾ and Gauss's series for ψ itself off the poles are not. Layer 4 has its Lah expansions and nothing else; Layers 2, 3 and 5–10 have not begun.

### Named results

- **The series of the polygamma functions** — for n ≥ 1 and z off the poles, ψ⁽ⁿ⁾(z) = (−1)ⁿ⁺¹ n! Σₖ (k + z)⁻ⁿ⁻¹, absolutely convergent ([`Complex.hasSum_polygamma`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/Polygamma.html#Complex.hasSum_polygamma)).
- **Polygamma values at 1 and ½** — ψ⁽ⁿ⁾(1) = (−1)ⁿ⁺¹ n! ζ(n + 1) and ψ⁽ⁿ⁾(½) = (−1)ⁿ⁺¹ n! (2ⁿ⁺¹ − 1) ζ(n + 1), giving ψ′(1) = π²/6 and ψ′(½) = π²/2 ([`Complex.polygamma_apply_one`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/SpecialValues.html#Complex.polygamma_apply_one), [`Complex.polygamma_apply_one_half`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/SpecialValues.html#Complex.polygamma_apply_one_half)).
- **Gauss's series for the trigamma function** — ψ′(z) = Σₖ 1/(k + z)² at every z off the poles, not only on the right half-plane ([`Complex.hasSum_deriv_digamma`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/GaussSeries.html#Complex.hasSum_deriv_digamma)).
- **The residue of ψ** — (z + n)ψ(z) → −1 as z → −n, so ψ has a simple pole of residue −1 at every nonpositive integer, unlike Γ, whose residues alternate in sign ([`Complex.tendsto_add_natCast_mul_digamma`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/Residue.html#Complex.tendsto_add_natCast_mul_digamma)).
- **The Lah expansions** — the rising factorial is Σₖ L(n, k) times the falling factorials, and the falling factorial expands back with signs (−1)ⁿ⁻ᵏ ([`TauCeti.ascPochhammer_eval_eq_sum_lah`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Pochhammer.html#TauCeti.ascPochhammer_eval_eq_sum_lah), [`TauCeti.descPochhammer_eval_eq_sum_lah`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Pochhammer.html#TauCeti.descPochhammer_eval_eq_sum_lah)).

### Notable definitions and infrastructure

- **The polygamma functions** — defined as iterated derivatives of digamma, with analyticity off the poles, the derivative relation ψ⁽ⁿ⁾′ = ψ⁽ⁿ⁺¹⁾ and realness at real points ([`Complex.polygamma`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/Polygamma.html#Complex.polygamma)).
- **Termwise differentiation of series** — a Weierstrass theorem: a locally uniformly convergent series of holomorphic functions may be differentiated term by term. It produced the polygamma series ([`HasSumLocallyUniformlyOn.deriv`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/LocallyUniformLimit.html#HasSumLocallyUniformlyOn.deriv)).
- **Residues at weighted simple poles** — multiplying a function with at most a simple pole by an analytic weight multiplies the residue by the weight's value; the residues of ψ and Γ are read off this way ([`TauCeti.Contour.residue_mul_of_neg_one_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Contour/Residue/SimplePole.html#TauCeti.Contour.residue_mul_of_neg_one_le)).

### Roadmap coverage

Layer 1 is partial. 1.1 (the residue of ψ), 1.3 (the polygamma functions and their series) and 1.5 (ψ at n + ½, ψ⁽ⁿ⁾ at 1 and ½, ψ′(n − ½)) are done. Of 1.2, only the series for ψ′ is proved: the series for ψ itself at every point off the poles is not among the landed declarations. Of 1.4, only the recurrence of ψ⁽ⁿ⁾, in its iterated form ψ⁽ⁿ⁾(z + m), has landed; the reflection and multiplication formulas have not. Layer 4 is partial: the Lah numbers and both Lah expansions of 4.3 are proved, but not the Pochhammer duplication formula of 4.3, and nothing from 4.1, 4.2 or 4.4–4.6. No work for Layers 2, 3 and 5–10 has landed under this roadmap.

## The frontier

- **Reflection and multiplication of ψ⁽ⁿ⁾ (1.4)** — the reflection comes from differentiating Mathlib's reflection formula for ψ n times; the multiplication formula from splitting the polygamma series by residues mod m, which is now available.
- **Gauss's series for ψ off the poles (1.2)** — carry the series on Re z > 0 to every point off the poles by the recurrence, as was done for ψ′. It rests on ExplicitNumberFields 1.1a.
- **Pochhammer duplication (4.3)** — (a)₂ₙ = 2²ⁿ (a/2)ₙ ((a + 1)/2)ₙ and its odd analogue, by induction on n with no prerequisites; it would close 4.3.
- **The real forms of the Beta integral (Layer 2)** — the trigonometric, hyperbolic and algebraic forms and the Dirichlet and Liouville integrals need only Mathlib's Beta identity, and Layers 8 and 10 wait on them.
- **The Maclaurin series of ψ(1 + z) and log Γ(1 + z) (Layer 6)** — these depend only on Layer 1, and the ζ values of ψ⁽ⁿ⁾(1) now supply their coefficients.
