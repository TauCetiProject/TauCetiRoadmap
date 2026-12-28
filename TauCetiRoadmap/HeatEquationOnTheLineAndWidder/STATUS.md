<!--tauceti-status:v1 {"roadmap":"HeatEquationOnTheLineAndWidder","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac","ts":"2026-12-26T16:54:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"96086a5e2629b0e72c0bc8048e2d609bd5145c7a0c7f46f4d6b7d012fc89f2fd","roadmap":"HeatEquationOnTheLineAndWidder","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac"}-->
# Status: HeatEquationOnTheLineAndWidder

This file documents the status of the HeatEquationOnTheLineAndWidder roadmap up until `7e5df54` (2026-12-26T16:54:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every milestone of the roadmap is proved. Layers 1 and 2 cover Gauss–Weierstrass integrals of Gaussian-growth data and Tychonoff's uniqueness class with its sharpness example. Layer 3 has both of Widder's theorems on nonnegative solutions. Layer 4 has the Appell transform, the heat polynomials, the representation of nonnegative ancient solutions and the Liouville corollary. All of it is on the line, as the roadmap intends.

### Named results

- **Widder's representation theorem**: a nonnegative solution on `(0, T) × ℝ`, with no assumption at time zero, is `∫ K_t(x − y) dν(y)` for exactly one measure `ν` with `∫ exp(−c y²) dν < ∞` for every `c > 1/(4T)`. The hypothesis is `C²` in space with `∂ₓ²u` jointly continuous. ([`existsUnique_eq_gaussWeierstrass_of_nonneg`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Parabolic/Widder/Representation.html#TauCeti.PDE.existsUnique_eq_gaussWeierstrass_of_nonneg))
- **Widder's uniqueness theorem**: a nonnegative solution that is continuous up to time zero is the heat integral of its initial values, and those values have Gaussian growth. In particular a nonnegative solution with zero initial values vanishes. ([`eq_heatCauchyPotential_of_nonneg`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Parabolic/Widder/Uniqueness.html#TauCeti.PDE.eq_heatCauchyPotential_of_nonneg))
- **Widder's representation of nonnegative ancient solutions**: every `u ≥ 0` on `(−∞, 0) × ℝ` is `∫ exp(xz + tz²) dα(z)` for exactly one measure `α`. Its corollary, the [Liouville theorem](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Parabolic/Widder/Ancient.html#TauCeti.PDE.exists_forall_eq_const_of_hasDerivAt_iteratedDeriv_two_of_forall_le), says that an ancient solution bounded below and bounded above on one time slice is constant. ([`existsUnique_eq_integral_exp_of_nonneg`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Parabolic/Widder/Ancient.html#TauCeti.PDE.existsUnique_eq_integral_exp_of_nonneg))
- **Tychonoff's comparison principle**: a subsolution that is continuous up to time zero, bounded above by `C exp(a x²)` and nonpositive at time zero is nonpositive everywhere. It gives uniqueness in Tychonoff's class, and with it the [representation of such solutions by earlier slices](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Parabolic/TychonoffRepresentation.html#TauCeti.PDE.eq_heatCauchyPotential_of_growth). ([`nonpos_of_deriv_le_iteratedDeriv_two_of_le_mul_exp`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/MaximumPrinciple/Parabolic/Tychonoff.html#TauCeti.PDE.nonpos_of_deriv_le_iteratedDeriv_two_of_le_mul_exp))
- **Tychonoff's example**: the series `Σ φ⁽ᵏ⁾(t) x²ᵏ/(2k)!`, with `φ(t) = exp(−1/t²)` for `t > 0`, is a smooth solution on `ℝ²` that vanishes for `t ≤ 0` without vanishing identically. Combined with Widder's theorem, it [takes negative values in every strip](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Parabolic/Widder/Uniqueness.html#TauCeti.PDE.exists_tychonoffSolution_neg). ([`tychonoff_nonuniqueness`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Parabolic/TychonoffSolution.html#TauCeti.PDE.tychonoff_nonuniqueness))

### Notable definitions and infrastructure

- **The Gauss–Weierstrass integral of a measure** ([`gaussWeierstrass`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/HeatKernel/GaussWeierstrass.html#TauCeti.gaussWeierstrass)) is the object of Widder's representation. Its existence theory for measures of Gaussian growth ([`hasDerivAt_gaussWeierstrass`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/HeatKernel/GaussWeierstrass.html#TauCeti.hasDerivAt_gaussWeierstrass)) gives the converse direction. A [determinacy theorem](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/HeatKernel/Determinacy.html#MeasureTheory.Measure.ext_of_gaussWeierstrass_eq) shows that the measure is recovered from the integral near `x = 0` at a single time.
- **The Appell transform** ([`appellTransform`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/HeatKernel/AppellTransform.html#TauCeti.appellTransform)) `K_t(x) u(−1/t, x/t)` maps solutions to solutions and preserves nonnegativity. It is the bridge from solutions on `(0, ∞)` to ancient ones.
- **The heat polynomials** ([`heatPolynomial`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/HeatKernel/HeatPolynomial.html#TauCeti.heatPolynomial)) solve the equation and are the heat flow of the monomials. They have generating function `exp(xz + tz²)` and equal the probabilists' Hermite polynomials at `t = −1/2`.

### Roadmap coverage

All four layers are done. Layer 1: milestones 1.1 and 1.2 are proved. Milestone 1.2 is a set of separate lemmas for the equation, smoothness, the growth bound and continuity at `t = 0`, not one bundled statement. Layer 2: the comparison principle, the representation theorem and Tychonoff's example (2.1–2.3) are proved. Layer 3: Widder's uniqueness (3.1) and representation (3.2) theorems are proved. Layer 4: the Appell transform (4.1), the heat polynomials (4.2), the representation of nonnegative ancient solutions (4.3) and the Liouville theorem (4.4) are proved. Throughout, the regularity hypothesis is `C²` in space with `∂ₓ²u` jointly continuous, which is implied by the README's joint `C²`. Nonnegative solutions are moreover shown to be [jointly smooth](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Parabolic/Widder/Representation.html#TauCeti.PDE.contDiffOn_uncurry_of_hasDerivAt_iteratedDeriv_two_of_nonneg).

## The frontier

- **No milestones remain.** Every target the README sets is in the index.
- **A bundled form of 1.2**: the only cosmetic gap. The theory of continuous data of Gaussian growth exists only as separate lemmas, not as the single statement the README describes.
- **Higher dimensions**: the README explicitly leaves Aronson's extension of Widder's theorem and Tychonoff's theorem in `ℝⁿ` outside this roadmap. They would be natural sequels, but they are not targets here.
