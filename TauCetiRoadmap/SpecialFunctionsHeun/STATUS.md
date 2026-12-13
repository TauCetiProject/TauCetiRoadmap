<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsHeun","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008","ts":"2026-12-07T14:32:33Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Fuchs' theorem in partial fractions, the general Fuchs relation, three-point rigidity, reduction of four-point equations, the normal form","state":"partial"},{"id":"Layer 2","remaining":"the 192 automorphisms (2.3), generation of all 24 homographies, the Weierstrass form","state":"partial"},{"id":"Layer 3","remaining":"sharp radius and coefficient ratio of Hl (3.1), equivalent expressions, the boundary circle, connection coefficients","state":"partial"},{"id":"Layer 4","remaining":"reality and simplicity of the eigenvalues (4.2) and the eight classes (4.3)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"singular-point classification (7.1), the confluence limit (7.2), further confluences, the irregular point at infinity","state":"partial"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"ce401af3e143da3ba7120b57f0db157e29e4ac3d3712bd97768c562e026a4900","roadmap":"SpecialFunctionsHeun","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008"}-->
# Status: SpecialFunctionsHeun

This file documents the status of the SpecialFunctionsHeun roadmap up until `f98bd9c` (2026-12-07T14:32:33Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The local Heun function `Hl` is built, with uniqueness and local solutions at all four singular points, and the Heun polynomial criterion is proved. Layers 1, 2, 3, 4 and 7 are partial. Heun functions, orthogonality and the Gauss reductions (Layers 5, 6 and 8) have not begun.

### Named results

- **The local Heun function** — for a ≠ 0 and γ ∉ {0, −1, −2, …}, the series given by DLMF's three-term recurrence converges on ‖z‖ < min(1, ‖a‖) and solves Heun's equation there away from 0 ([`heunLocal_isHeunSolutionOn`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/LocalSolution.html#TauCeti.heunLocal_isHeunSolutionOn)). It is the only solution analytic at 0 with value 1 ([`heunLocal_unique`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/LocalSolution.html#TauCeti.heunLocal_unique)).
- **The Heun polynomial criterion** — the coefficients of `Hl` vanish from some index on exactly when α or β is −n and q is an eigenvalue of the tridiagonal matrix Mₙ ([`heunLocal_polynomial_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/Polynomial.html#TauCeti.heunLocal_polynomial_iff)). This rests on R₀⋯Rₙcₙ₊₁ = det(q − Mₙ) ([`prod_heunR_mul_heunLocalCoeff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/Polynomial.html#TauCeti.prod_heunR_mul_heunLocalCoeff)); there are at most n + 1 admissible q ([`ncard_setOf_eval_charpoly_heunPolyMatrix_eq_zero_le`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/Polynomial.html#TauCeti.ncard_setOf_eval_charpoly_heunPolyMatrix_eq_zero_le)).
- **Local solutions at 1, a and ∞** — transported by homographies and power prefactors, `Hl` gives both Frobenius solutions at each singular point (DLMF 31.3.5–31.3.11), those at ∞ in the online DLMF's corrected form ([`heunLocal_at_infty`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/SingularPointSolutions.html#TauCeti.heunLocal_at_infty)).
- **The F-homotopic transformations and their group** — multiplying by z^{1−γ}, (z − 1)^{1−δ} or (z − a)^{1−ε} carries solutions to solutions with shifted parameters ([at 0](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/FHomotopic.html#TauCeti.heun_fHomotopic_zero)). The three parameter changes are commuting involutions generating an elementary abelian group of order 8 ([`heunFHomotopicComp_injective`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/FHomotopic.html#TauCeti.heunFHomotopicComp_injective)).
- **The trigonometric and Jacobi forms, with Lamé's equation** — the substitutions z = sin²θ and z = sn²(ζ, k) turn Heun's equation into DLMF 31.2.6 and 31.2.8 ([`heun_trigonometric_form`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/TrigonometricForm.html#TauCeti.heun_trigonometric_form), [`heun_jacobi_form`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/TrigonometricForm.html#TauCeti.heun_jacobi_form)). Lamé's equation is a special case ([`lame_algebraic_form_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Lame/AlgebraicForm.html#TauCeti.lame_algebraic_form_iff)).

### Notable definitions and infrastructure

- **Heun's equation as a predicate** ([`IsHeunSolutionOn`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/Basic.html#TauCeti.IsHeunSolutionOn)), with the fifth exponent ε fixed by the Fuchs relation.
- **The tridiagonal matrix Mₙ** ([`heunPolyMatrix`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/Polynomial.html#TauCeti.heunPolyMatrix)) of DLMF 31.5.1. Its characteristic polynomial carries the polynomial eigenvalue problem, and 4.2 will act on it.
- **The confluent Heun equation and its local solution** ([`IsConfluentHeunSolutionOn`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/Confluent.html#TauCeti.IsConfluentHeunSolutionOn), [`isConfluentHeunSolutionOn_confluentHeunLocal`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Heun/Confluent.html#TauCeti.isConfluentHeunSolutionOn_confluentHeunLocal)). The series converges on the unit disc for all parameters and solves DLMF 31.12.1 on the punctured disc.

### Roadmap coverage

- **Layer 1 is partial.** Only the accessory-parameter identity and the Heun-specific Fuchs relation are proved; Fuchs' theorem, three-point rigidity, the four-point reduction and the normal form are missing.
- **Layer 2 is partial.** 2.1 is done, including the group of order 8. 2.2 has its three generating homographies, z ↦ z/a, z ↦ 1 − z and z ↦ z/(z − 1), but not the statement that they generate all 24. 2.3, the 192 automorphisms, is untouched. 2.4 has the trigonometric, Jacobi and Lamé forms but not the Weierstrass form.
- **Layer 3 is partial.** 3.1 is done except the sharp radius (1 or at least ‖a‖) and the coefficient-ratio limit, and 3.2 is done. 3.3–3.5 (equivalent expressions, the boundary circle, connection coefficients) are untouched.
- **Layer 4 is partial.** 4.1 is done. 4.2 (reality and simplicity of the eigenvalues) and 4.3 (the eight classes) are untouched.
- **Layer 7 is partial.** Only the local solution of the confluent equation is in. The singularity classification of 7.1, the confluence limit of 7.2, 7.3 and 7.4 are untouched.
- **Layers 5, 6 and 8 are untouched.**

## The frontier

- **Equivalent expressions of `Hl`** (3.3) — the identities Hl(a, q; …; z) = Hl(1/a, q/a; …; z/a) and its z/(z − 1) analogue. The homographies and uniqueness are in hand; what remains is the identity-theorem argument on two intersecting discs.
- **Real, simple polynomial eigenvalues** (4.2) — for a < 0, a diagonal similarity makes Mₙ real symmetric with nonzero off-diagonal entries. The case a > 1 then follows through z ↦ 1 − z, which is now proved. The eight classes of 4.3 combine 4.1 with the F-homotopic maps.
- **The sharp radius and coefficient ratio** (rest of 3.1) — the radius is 1 or at least ‖a‖, and cⱼ₊₁/cⱼ tends to 1 or 1/a. These need analytic continuation and three-term recurrence asymptotics from AsymptoticExpansions §§10.2 and 12.1. They gate Layer 5 and 3.4.
- **The confluence limit** (7.2) — `Hl` with ‖aₙ‖ → ∞ and suitably scaled parameters tends to the confluent local solution, locally uniformly on the unit disc. It needs a majorant uniform in aₙ.
- **The 192 automorphisms** (2.3) — the composition table of 2.1–2.2 and the count of eight classes of 24 local solutions. Uniqueness from 3.1, needed for the count, is now available.
