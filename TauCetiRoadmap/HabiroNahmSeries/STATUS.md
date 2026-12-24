<!--tauceti-status:v1 {"roadmap":"HabiroNahmSeries","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.4 explicit integral-convention comparison maps and nahmIntegralModel; §1.5 embedding regulators, Rogers extension and torsion criteria","state":"partial"},{"id":"Layer 2","remaining":"§2.1 Laurent–Puiseux expansion and factor-log branch; §§2.2–2.4; nahmRadialExpansion; §2.6 arithmetic descent; §2.7 Andrews–Gordon","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"§4.1 combined bound |f| ≤ c_m^(−N) M and its asymptotic; §4.2 cusp orders and meromorphicity; §§4.3–4.4 bounded powers and the torsion endpoint","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"constant Taylor families and Habiro gluing of the Gauss families; symmetrisation, cubic/quartic/figure-eight examples, Rogers–Ramanujan residues, exports","state":"partial"}],"readme_sha":"4fe9a1860b66274c0ee44209261a3d791ce0ea2e75feb4951f7c1a7f86be3ea8","roadmap":"HabiroNahmSeries","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: HabiroNahmSeries

This file documents the status of the HabiroNahmSeries roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is nearly complete. Only the integral model, the explicit convention comparisons and the regulators remain. Layers 2, 4 and 7 have begun: the analytic sum, the residue majorant and the scalar Gauss families are in place, but no radial expansion, cusp analysis or Habiro membership has been proved yet. Layers 3, 5 and 6 have not begun.

### Named results

- **The Vlasenko–Zwegers theorem**: for positive definite real `A`, the unsigned Nahm equations `1 − xᵢ = ∏ⱼ xⱼ^Aᵢⱼ` have exactly one solution in the open unit cube. Uniqueness alone holds for positive semidefinite `A` ([`existsUnique_nahmEq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NahmSeries/PositiveSolution.html#TauCeti.existsUnique_nahmEq)).
- **The Rogers–Ramanujan identities as Nahm sums**: for `A = 2` and `B = 0` or `1`, the holomorphic Nahm sum equals the corresponding Rogers–Ramanujan product. These are the first identifications of Nahm sums with modular products ([`analyticNahmSum_eq_rogersRamanujan`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NahmSeries/AnalyticSum/RogersRamanujan.html#TauCeti.analyticNahmSum_eq_rogersRamanujan)).
- **The rationalised Nahm class is well defined**: for symmetric rational `A`, the class `ξ_A = c_d/d` does not depend on the denominator `d`. Over the coherent field, restriction sends `c_d` to `dβ` ([`rationalNahmClass_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NahmSeries/CoordinateField/BlochClass.html#TauCeti.rationalNahmClass_eq), [`map_inclusion_integralNahmClass`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NahmSeries/CoordinateField/BlochClass.html#TauCeti.exteriorBlochGroup.map_inclusion_integralNahmClass)).
- **The residue split of the majorant**: the positive residue majorant `M_{A,B,C;m}(t)` is a finite sum, over residues `s` mod `m`, of Nahm sums with the same `A` and shifted linear term `(As + B)/m` on the imaginary axis. It is the input for bounding `f` at every root ([`ofReal_residueMajorant`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NahmSeries/AnalyticSum/ResidueMajorant.html#TauCeti.ofReal_residueMajorant)).
- **Gauss's evaluation of the quadratic Gauss sum**: over `ZMod p`, the quadratic Gauss sum is `√p` when `p ≡ 1 (mod 4)` and `i√p` when `p ≡ 3 (mod 4)`. It feeds the rational and square Gauss families of Layer 7 ([`gauss_quadraticChar_zmod`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LegendreSymbol/QuadraticChar/GaussSum.html#TauCeti.gauss_quadraticChar_zmod)).

### Notable definitions and infrastructure

- **The Nahm fields.** [`nahmField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NahmSeries/CoordinateField/Basic.html#TauCeti.nahmField) and [`coherentNahmField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NahmSeries/CoordinateField/Basic.html#TauCeti.coherentNahmField) are number fields, by the algebraicity of nondegenerate solutions. The integral, coherent and rationalised Nahm classes all live in them, and the regulators of §1.5 are to be evaluated there.
- **The analytic Nahm sum.** [`analyticNahmSum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NahmSeries/AnalyticSum/Basic.html#TauCeti.analyticNahmSum) comes with normal convergence on compacts, holomorphy, the constant-shift formula and block products. Every later analytic statement, from the radial expansion to the cusp bounds, is about this function.
- **The Laurent Jacobian.** [`nahmLaurentJacobian`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NahmSeries/LaurentJacobian.html#TauCeti.nahmLaurentJacobian) is the derivative of the Laurent map of the signed equations, and the [discriminant is a unit times its determinant](https://taucetiproject.org/docs/TauCeti/NumberTheory/NahmSeries/LaurentJacobian.html#TauCeti.SignedNahmEq.nahmDiscriminant_eq_mul_det_nahmLaurentJacobian). Nondegeneracy therefore means simplicity of the solution.

### Roadmap coverage

**Layer 1** is partial. §§1.1–1.3 are done, and so is §1.2's discriminant–Jacobian comparison. §1.4 is done except for the explicit maps between integral conventions and `nahmIntegralModel`. §1.5 (regulators, the Rogers extension) is untouched.

**Layer 2** is partial. §2.1 is done apart from the Laurent–Puiseux expansion for rational data and the factor-logarithm branch. §2.5 has only the Gauss factor and its independence of the modulus. Nothing Nahm-specific exists for §§2.2–2.4, 2.6 or 2.7. The tree has general Euler–Maclaurin formulas, but not the shifted form with `θ` that §2.2 asks for.

**Layer 4** is partial. §4.1's majorant API and block lower bound are done, and so is §4.2's bound `|f(x+iy)| ≤ f(iy)`. Missing are the combined bound at roots of unity, the cusp orders and §§4.3–4.4.

**Layer 7** is partial. It has only the scalar rational and square Gauss families.

**Layers 3, 5 and 6** are untouched.

## The frontier

- **The radial majorant at every root (§4.1).** The block lower bound and the residue split must be combined into `|f(a/m + it/(2π))| ≤ c_m^(−N) M_{A,B,C;m}(t)`. The asymptotic `M = O(exp(Λ/(m²t)))` also needs Layer 2's order-one expansion.
- **The order-one radial expansion (§2.5 at `m = 1`).** This needs §§2.2–2.4: the shifted Euler–Maclaurin remainder, the saddle expansion with global tails, and the Gaussian lattice sum.
- **Gauss families as Habiro collections (§7.5).** What remains is the constant Taylor series and its naturality under coefficient maps, and odd-prime Frobenius gluing: over `ℤ[1/2]` for the rational family, and over `ℤ[i, 1/2]`, with conjugation at `p ≡ 3 mod 4`, for the square companion. The scalar odd-multiple identities that the gluing rests on are proved.
- **Integral model and convention maps (§1.4).** `nahmIntegralModel` needs minimality, localisation and class transport. The convention comparisons need the K3BlochGroups integral-comparison contract.
- **Regulators (§1.5) and the formal series (Layer 5).** Neither has started. §1.5 needs the Polylogarithms embedding regulator and the K3BlochGroups Suslin detector. Layer 5 needs from Layer 1 only the equations and the discriminant.
