<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsHeun","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Fuchs' theorem in partial fractions, the general Fuchs relation, three-point rigidity, reduction of four-point equations, the normal form","state":"partial"},{"id":"Layer 2","remaining":"z ↦ 1 − z and z ↦ z/(z − 1), the order-8 and 192-element groups, trigonometric, Jacobi and Weierstrass forms","state":"partial"},{"id":"Layer 3","remaining":"the local solution Hl at 0 with its recurrence, radius and uniqueness","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"ce401af3e143da3ba7120b57f0db157e29e4ac3d3712bd97768c562e026a4900","roadmap":"SpecialFunctionsHeun","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: SpecialFunctionsHeun

This file documents the status of the SpecialFunctionsHeun roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The equation and its first transformations are in place. Layers 1 and 2 are partial: Layer 1 has the Heun-specific algebra but not Fuchs' theorem, and Layer 2 has the F-homotopic transformations, one homography and Lamé's equation. Nothing from the local solution `Hl` onward (Layers 3–8) has begun.

### Named results

- **The F-homotopic transformations** — multiplying by z^{1−γ}, (z − 1)^{1−δ} or (z − a)^{1−ε} carries solutions of Heun's equation to solutions with shifted exponents and accessory parameter. All three are proved as equivalences on open sets where the base of the power lies in the slit plane ([at 0](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/FHomotopic.html#TauCeti.heun_fHomotopic_zero), [at 1](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/FHomotopic.html#TauCeti.heun_fHomotopic_one), [at a](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/FHomotopic.html#TauCeti.heun_fHomotopic_a)).
- **Lamé's equation as a Heun equation** — under x = sn²(u, k), the Jacobi form of Lamé's equation is equivalent to Heun's equation with a = k⁻², γ = δ = ε = ½ and the Lamé values of q, α, β (DLMF 29.2.2, 31.7.5). This is proved for the real-argument Jacobi functions ([`lame_algebraic_form_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Lame/AlgebraicForm.html#TauCeti.lame_algebraic_form_iff)).
- **The homography z ↦ z/a** — a solution with parameters (1/a, q/a; α, β, γ, ε) on the image of U pulls back to one with (a, q; α, β, γ, δ) on U ([`heun_moebius_div`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/Moebius.html#TauCeti.heun_moebius_div)).
- **The accessory parameter** — the w-coefficient C₀/z + C₁/(z − 1) + C_a/(z − a) of a four-point Fuchsian equation equals (αβz − q)/(z(z − 1)(z − a)) with q = −aC₀, and it is determined by C₀. This is the algebraic step of 1.3 ([`heun_accessory_parameter`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/Basic.html#TauCeti.heun_accessory_parameter)).

### Notable definitions and infrastructure

- **Heun's equation as a predicate** ([`IsHeunSolutionOn`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/Basic.html#TauCeti.IsHeunSolutionOn)): DLMF 31.2.1 stated with `deriv` on a set. Every transformation is phrased through it, together with the fifth exponent [`heunEps`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/Basic.html#TauCeti.heunEps) fixed by the Fuchs relation.
- **A pointwise second-order chain rule** ([`hasDerivAt_deriv_comp`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Deriv/Second.html#TauCeti.hasDerivAt_deriv_comp)): the derivative of (F ∘ φ)′ in terms of φ′, φ″, F′ and F″. Every change of variable in Layer 2 needs it.
- **Derivatives of sn²** ([`hasDerivAt_deriv_jacobiSn_sq`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/JacobiElliptic/Basic.html#TauCeti.Real.hasDerivAt_deriv_jacobiSn_sq)): the first and second derivatives of sn², which the Jacobi form of 2.4 needs.

### Roadmap coverage

**Layer 1 is partial.** Of 1.3, the accessory-parameter identity is proved, and the Fuchs relation is recorded for Heun's parameters only. Still missing are:
- Fuchs' theorem in partial fractions and the general Fuchs relation (1.1);
- the rigidity of three singular points (1.2);
- the reduction of every four-point Fuchsian equation to Heun's (1.3);
- the normal form (1.4).

**Layer 2 is partial.** Section 2.1 is done apart from the group of order 8. Of the three generating homographies in 2.2, only z ↦ z/a is proved. Section 2.3 is untouched. Of 2.4 only the Lamé case is proved: the trigonometric, general Jacobi and Weierstrass forms are missing.

**Layers 3–8 are untouched:** local solutions, Heun polynomials, Heun functions, orthogonality and integral equations, confluent forms, and Gauss reductions.

## The frontier

- **The homographies z ↦ 1 − z and z ↦ z/(z − 1)** — these finish the first three bullets of 2.2. They follow the same change-of-variable pattern as z ↦ z/a, plus the prefactor (1 − z)^{−α} for the second.
- **The trigonometric and Jacobi forms** (31.2.6, 31.2.8) — the sn² derivatives and the second-order chain rule are in hand, and the Lamé case shows the route. The Weierstrass form also needs Mathlib's `PeriodPair.weierstrassP` with its differential equation and addition formula.
- **The local solution `Hl`** (3.1) — the recurrence coefficients, convergence on the disc of radius min(1, |a|), uniqueness and the radius. Everything in Layers 3–8 waits on this. It rests on AsymptoticExpansions §§10.2–10.3 and §12.1.
- **Fuchs' theorem and the normal form** (1.1, 1.4) — the general partial-fraction theorem, which needs `meromorphicOrderAt` and Liouville's theorem, and the substitution that removes the first-derivative term.
- **The group of order 8 and the 192 automorphisms** (2.1, 2.3) — the composition table of the transformations. It needs 2.2 complete, and the count of local solutions also needs 3.1.
