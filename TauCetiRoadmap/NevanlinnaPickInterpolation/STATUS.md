<!--tauceti-status:v1 {"roadmap":"NevanlinnaPickInterpolation","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83","ts":"2026-12-09T12:27:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"2.3 existence of a Schur function with given Schur sequence; 2.4 finite Blaschke products and their characterization by parameters","state":"partial"},{"id":"Layer 3","remaining":"3.3: the interpolant in the singular case is a finite Blaschke product of degree the rank of the Pick matrix (needs 2.4)","state":"partial"},{"id":"Layer 4","remaining":"4.1 the Toeplitz coefficient criterion, then 4.2 uniqueness and 4.3 the Blaschke singular case","state":"untouched"}],"readme_sha":"a12564df92aceded3105533c0ea10fe73864d5618b4374b28999435146e828f9","roadmap":"NevanlinnaPickInterpolation","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83"}-->
# Status: NevanlinnaPickInterpolation

This file documents the status of the NevanlinnaPickInterpolation roadmap up until `e84b508` (2026-12-09T12:27:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the Schur step and its inverse, is done. Pick's theorem is proved, along with its uniqueness statement and the characterization of Schur functions by positive Pick kernels, and the uniqueness half of Schur's theorem is proved. Still missing are the existence half of Schur's theorem, finite Blaschke products and the singular cases that depend on them. The Carathéodory–Fejér problem of Layer 4 has not begun.

### Named results

- **Pick's theorem**: for finitely many points `zᵢ` of the open disc, not necessarily distinct, some Schur function takes the value `wᵢ` at every `zᵢ` exactly when the Pick matrix `((1 − wᵢ conj(wⱼ)) / (1 − zᵢ conj(zⱼ)))` is positive semidefinite ([`exists_isSchurFunction_interpolating_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/Interpolation.html#TauCeti.exists_isSchurFunction_interpolating_iff), TauCeti#54935).
- **Uniqueness in Pick's theorem**: for distinct points, any two interpolating Schur functions agree on the disc exactly when the Pick matrix is not positive definite ([`interpolant_unique_iff_not_posDef`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/Interpolation.html#TauCeti.interpolant_unique_iff_not_posDef)).
- **Positive Pick kernels**: a function `f : ℂ → ℂ` is a Schur function if and only if its Pick matrix at every finite family of points of the disc is positive semidefinite; holomorphy is a conclusion, not a hypothesis ([`isSchurFunction_iff_forall_posSemidef_pickMatrix`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/PickKernel.html#TauCeti.isSchurFunction_iff_forall_posSemidef_pickMatrix)).
- **Schur's uniqueness theorem**: two Schur functions with the same Schur parameters agree on the open disc ([`IsSchurFunction.eqOn_of_schurParam_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/Parameters.html#TauCeti.IsSchurFunction.eqOn_of_schurParam_eq)).
- **The Schur step preserves Schur functions**: the Schur step of a Schur function is a Schur function, including when `|f(0)| = 1`; at the origin this is the derivative form of the Schwarz–Pick lemma ([`IsSchurFunction.schurStep`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/Schur.html#TauCeti.IsSchurFunction.schurStep)).

### Notable definitions and infrastructure

- **The inverse Schur step**: [`schurUnstep`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/InverseStep.html#TauCeti.schurUnstep) `γ g = (γ + z g)/(1 + conj(γ) z g)` [is a Schur function](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/InverseStep.html#TauCeti.IsSchurFunction.schurUnstep) for `|γ| < 1`. It and the Schur step [undo](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/InverseStep.html#TauCeti.eqOn_schurStep_schurUnstep) [each other](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/InverseStep.html#TauCeti.eqOn_schurUnstep_schurStep) on the disc. This is what lets every induction in Layers 2–4 peel off one value or coefficient and then rebuild the function.
- **Schur parameters**: [`schurParam`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/Parameters.html#TauCeti.schurParam) records the values at the origin of the iterated Schur steps. These parameters [form a Schur sequence](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/Parameters.html#TauCeti.IsSchurFunction.isSchurSequence_schurParam): they stay in the open disc, or they reach the circle once and are zero afterwards. A [vanishing-order comparison](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/Parameters.html#TauCeti.IsSchurFunction.natCast_le_analyticOrderAt_sub_of_schurParam_eq) says that matching first `n` parameters force the difference of two Schur functions to vanish to order `n` at the origin. It stands in for the roadmap's coefficient formula.
- **The Pick matrix**: [`pickMatrix`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/Interpolation.html#TauCeti.pickMatrix) comes with its behaviour under disc automorphisms, which is a diagonal congruence preserving positive (semi)definiteness, and with a Schur-complement reduction at a point at the origin. These are the two moves of the interpolation induction, and they will be reused for the rank count of the singular case.

### Roadmap coverage

Layer 1 is done: Schur functions, the Schur step, and the inverse step with the bijection between them. Layer 2 is partial. 2.1 (Schur parameters and Schur sequences) and 2.2 (uniqueness) are done, while 2.3 (every Schur sequence is realized) and 2.4 (finite Blaschke products and their characterization by the first parameter of modulus one) are not. Layer 3 is partial. 3.1 (Pick's theorem), 3.2 (uniqueness) and 3.4 (positive Pick kernels) are done, and 3.3 (in the singular case the interpolant is a finite Blaschke product of degree equal to the rank) is not. Layer 4 is untouched: nothing for the lower triangular Toeplitz matrix or the coefficient criterion has landed.

## The frontier

- **The Carathéodory–Fejér criterion (4.1)**: define `coeffToeplitz` and prove that coefficients `c₀, …, cₙ` begin some Schur function exactly when `1 − Tᴴ T` is positive semidefinite. It needs only Layer 1, which is complete.
- **Existence in Schur's theorem (2.3)**: realize every Schur sequence, finite ones by repeated inverse steps from a constant, infinite ones as a locally uniform limit of finite approximants. The vanishing-order comparison already in place should supply the agreement of approximants' Taylor coefficients.
- **Finite Blaschke products (2.4)**: the predicate `IsFiniteBlaschkeProduct` and the theorem that degree `n` means `γₙ` is the first parameter of modulus one. It depends on ConformalMappingPartII 3.2 and on Blaschke products staying Blaschke products under composition with disc automorphisms.
- **The singular case of Pick's theorem (3.3)**: the rank of the Pick matrix equals the degree of the forced interpolant. It needs 2.4, plus rank bookkeeping through the Schur-complement reduction that already exists.
- **Uniqueness and the singular case for coefficients (4.2, 4.3)**: these follow 4.1 the way 3.2 and 3.3 follow 3.1, and 4.3 also waits on 2.4.
