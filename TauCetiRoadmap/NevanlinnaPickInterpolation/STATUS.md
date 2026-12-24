<!--tauceti-status:v1 {"roadmap":"NevanlinnaPickInterpolation","to_sha":"8e0c5c98c373868ba8b1426b4bba29228d2af29d","ts":"2026-12-17T08:57:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"3.3: in the singular case the interpolant is a finite Blaschke product whose degree is the rank of the Pick matrix","state":"partial"},{"id":"Layer 4","remaining":"4.2 uniqueness for coefficients and 4.3 the Blaschke singular case with degree the rank of 1 − Tᴴ T","state":"partial"}],"readme_sha":"a12564df92aceded3105533c0ea10fe73864d5618b4374b28999435146e828f9","roadmap":"NevanlinnaPickInterpolation","to_sha":"8e0c5c98c373868ba8b1426b4bba29228d2af29d"}-->
# Status: NevanlinnaPickInterpolation

This file documents the status of the NevanlinnaPickInterpolation roadmap up until `8e0c5c9` (2026-12-17T08:57:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are done: the Schur algorithm, Schur's theorem in both directions, and finite Blaschke products characterized by their parameters. All three headline criteria are proved: Pick's theorem, the positive-kernel characterization and the Carathéodory–Fejér criterion. Uniqueness is proved for Pick interpolation but not yet for coefficients. What remains is the two singular cases, where the interpolant is a finite Blaschke product of degree given by a rank.

### Named results

- **Pick's theorem** — for finitely many points `zᵢ` of the open disc, not necessarily distinct, some Schur function takes the value `wᵢ` at every `zᵢ` exactly when the Pick matrix is positive semidefinite. For distinct points, [a companion result](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/Interpolation.html#TauCeti.interpolant_unique_iff_not_posDef) says the interpolant is unique exactly when that matrix is not positive definite ([`exists_isSchurFunction_interpolating_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/Interpolation.html#TauCeti.exists_isSchurFunction_interpolating_iff)).
- **The Carathéodory–Fejér criterion** — some Schur function has Taylor series beginning `c₀ + … + cₙzⁿ` exactly when `1 − Tᴴ T` is positive semidefinite for the lower triangular Toeplitz matrix `T` of the coefficients ([`exists_isSchurFunction_taylorCoeff_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/CaratheodoryFejer.html#TauCeti.exists_isSchurFunction_taylorCoeff_iff)).
- **Schur's theorem** — a sequence is the sequence of Schur parameters of some Schur function exactly when it is a Schur sequence ([`isSchurSequence_iff_exists_isSchurFunction_schurParam_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/Existence.html#TauCeti.isSchurSequence_iff_exists_isSchurFunction_schurParam_eq)), and that function is unique on the disc ([`IsSchurFunction.eqOn_of_schurParam_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/Parameters.html#TauCeti.IsSchurFunction.eqOn_of_schurParam_eq)).
- **Blaschke products by their parameters** — a Schur function is a finite Blaschke product of degree `n` exactly when `γ₀, …, γₙ₋₁` lie in the open disc and `|γₙ| = 1` ([`IsSchurFunction.isFiniteBlaschkeProduct_iff_schurParam`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/Blaschke.html#TauCeti.IsSchurFunction.isFiniteBlaschkeProduct_iff_schurParam)).
- **Positive Pick kernels** — an arbitrary `f : ℂ → ℂ` is a Schur function exactly when all its Pick matrices are positive semidefinite; holomorphy is a conclusion, not a hypothesis ([`isSchurFunction_iff_forall_posSemidef_pickMatrix`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/PickKernel.html#TauCeti.isSchurFunction_iff_forall_posSemidef_pickMatrix)).

### Notable definitions and infrastructure

- **The inverse Schur step and its iterates**: [`schurUnstep`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/InverseStep.html#TauCeti.schurUnstep) and [`schurUnsteps`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/Existence.html#TauCeti.schurUnsteps) rebuild a function from prescribed parameters. Combined with the two-way comparison between agreeing parameters and vanishing order at the origin, they drive the existence proof, the Blaschke characterization and the coefficient criterion.
- **Finite Blaschke products**: [`IsFiniteBlaschkeProduct`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/BlaschkeProduct.html#TauCeti.IsFiniteBlaschkeProduct) records the degree, which is [determined by the function](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/Blaschke.html#TauCeti.IsFiniteBlaschkeProduct.unique). The Schur step lowers the degree by one and the inverse step raises it by one, and this is exactly the degree count both singular cases need.
- **Toeplitz matrices as truncated power series**: [`coeffToeplitzRingHom`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Matrix/Toeplitz.html#TauCeti.coeffToeplitzRingHom) is a ring homomorphism to matrices. A [Möbius congruence](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/PosDef/MoebiusCongruence.html#TauCeti.star_mul_one_sub_conjTranspose_mul_self_mul_of_mul_eq) carries both positive semidefiniteness and [positive definiteness](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/CaratheodoryFejer.html#TauCeti.posDef_one_sub_coeffToeplitzRingHom_iff_of_mul_eq) of `1 − Tᴴ T` through one Schur step.

### Roadmap coverage

Layers 1 and 2 are done: 1.1–1.3, and 2.1 through 2.4 (parameters, uniqueness, existence, finite Blaschke products). Layer 3 is done except 3.3, the statement that in the singular case the interpolant is a finite Blaschke product whose degree is the rank of the Pick matrix. Layer 4 is partial. 4.1, the coefficient criterion, is done, while 4.2 (uniqueness for coefficients) and 4.3 (the Blaschke singular case with degree equal to the rank of `1 − Tᴴ T`) have not landed. A search of the current tree finds nothing realizing 3.3, 4.2 or 4.3.

## The frontier

- **Uniqueness for coefficients (4.2)**: two Schur functions with Taylor coefficients `c₀, …, cₙ` agree on the disc exactly when `1 − Tᴴ T` is not positive definite. The positive definite form of the Schur-step reduction is already proved, so this should follow 4.1's induction the way 3.2 followed 3.1.
- **The singular case of Pick's theorem (3.3)**: the forced interpolant is a finite Blaschke product of degree equal to the rank of the Pick matrix. Its prerequisite 2.4 is now in place. What remains is tracking the rank through the existing Schur-complement and congruence moves.
- **The singular case for coefficients (4.3)**: the same statement for the rank of `1 − Tᴴ T`. It needs 4.2 and the rank count through the block decomposition of `1 − Mᴴ M` that 4.1 already uses.
