<!--tauceti-status:v1 {"roadmap":"EtaleDualityAndPerverseSheaves","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"dualizing base, constructible biduality, flat traces, global and integral Poincare duality; only the module and complex algebra is in","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"middle-degree determinant formulas for the datum, rational-function reciprocity, and the geometric instances from Poincare duality","state":"partial"}],"readme_sha":"04c66199b315340b572c675b7194a5ff40bfdee8c074f9020528dd298dda5fed","roadmap":"EtaleDualityAndPerverseSheaves","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: EtaleDualityAndPerverseSheaves

This file documents the status of the EtaleDualityAndPerverseSheaves roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The last layer, the linear algebra of Frobenius on graded cohomology, is nearly done, and the first layer has its coefficient-ring algebra. Everything geometric has not begun: perverse sheaves, Chern classes, weights, decomposition and the trace formulas (Layers 1–7) are untouched, as is all sheaf-level duality.

### Named results

- **Reciprocity of Frobenius polynomials** — in complementary degrees `i + j = 2d` of a graded Frobenius duality datum, `det F_i · det(1 − X F_j) = (−1)^{b_i} det(q^d X − F_i)`, so the eigenvalues of `F_j` are the `q^d/α`; no semisimplicity is assumed ([`GradedFrobeniusDuality.C_det_mul_reverse_charpoly`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Graded/FrobeniusDuality.html#TauCeti.GradedFrobeniusDuality.C_det_mul_reverse_charpoly)).
- **The determinant relation** — the alternating product `Δ` of the Frobenius determinants satisfies `Δ² = q^{dχ}`, and `dχ` is even away from characteristic 2 ([`GradedFrobeniusDuality.gradedDelta_sq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Graded/FrobeniusDuality.html#TauCeti.GradedFrobeniusDuality.gradedDelta_sq)).
- **The determinant of a similitude** — if `φ` scales a perfect bilinear form by `c` and `s² = c`, then `det φ = (−1)^{m₋} s^b`, where `m₋` is the algebraic multiplicity of `−s`. A version after extending scalars covers a square root that lives only in an extension. For alternating forms, `det φ = c^{b/2}` and the multiplicities at `±s` are even ([`BilinForm.det_eq_neg_one_pow_mul_pow_of_compl₁₂_self_eq_smul`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Similitude.html#LinearMap.BilinForm.det_eq_neg_one_pow_mul_pow_of_compl₁₂_self_eq_smul), [`BilinForm.det_eq_pow_of_isAlt_of_compl₁₂_self_eq_smul`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Similitude.html#LinearMap.BilinForm.det_eq_pow_of_isAlt_of_compl₁₂_self_eq_smul)).
- **Self-injectivity of DVR quotients** — a principal ideal domain modulo a nonzero ideal, in particular `O/πⁿ` for `n ≥ 1`, is injective over itself ([`Module.Injective.quotient_self`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/Injective/PrincipalIdealRing.html#Module.Injective.quotient_self)). Over any Noetherian self-injective ring, finitely generated modules are reflexive ([`Module.IsReflexive.of_injective_of_finite`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/Injective/Bidual.html#Module.IsReflexive.of_injective_of_finite)).
- **Biduality of complexes over self-injective coefficients** — the signed evaluation from a complex to its double dual is a quasi-isomorphism exactly when every cohomology module is reflexive ([`CochainComplex.quasiIso_bidualHom_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/LinearHomComplex/Biduality.html#CochainComplex.quasiIso_bidualHom_iff)).

### Notable definitions and infrastructure

- **Graded Frobenius duality data** ([`TauCeti.GradedFrobeniusDuality`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Graded/FrobeniusDuality.html#TauCeti.GradedFrobeniusDuality)) — the abstract shape of `ℓ`-adic cohomology of a smooth proper variety over `𝔽_q`. Its Poincaré-duality and determinant consequences are what WeilConjectures needs to assemble the functional equation. It comes with the Euler characteristic and alternating determinant `Δ`, which are additive and multiplicative under direct sums.
- **Dual cohomology of a dual complex** ([`CochainComplex.linearDualHomologyEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/LinearHomComplex/Biduality.html#CochainComplex.linearDualHomologyEquiv)) — over self-injective coefficients, `Hⁿ` of the dual complex is the dual of `H⁻ⁿ`. This is the pointwise input for constructible biduality.

### Roadmap coverage

Layer 0 is partial. Its §0.1 (self-injective coefficients and finite-module biduality) is done, and the complex-level algebra behind §0.2 is in. No sheaf-theoretic statement has landed: the dualizing base, constructible biduality, flat traces, and global and integral Poincaré duality. Layer 8 is partial. §8.1 is done in substance, and for §8.2 the datum, Betti symmetry, polynomial reciprocity, complementary determinant products, middle-form parity and `Δ² = q^{dχ}` are proved. The middle-degree determinant formulas are not yet stated for the datum, and the geometric instances from Poincaré duality await Layer 0. Layers 1 through 7 are untouched.

## The frontier

- **Middle-degree determinant of a datum** — specialise the similitude determinant to the middle form of a graded Frobenius duality datum. That gives `det F_d = q^{d b_d/2}` for odd `d` and `(−1)^{m₋} q^{(d/2) b_d}` for even `d`, which completes the roadmap's `poincareReciprocityExport` together with the rational-function form of reciprocity.
- **Constructible biduality on a point and a curve** — the étale dualizing base in dimensions zero and one, and then biduality for all bounded constructible complexes over self-injective `Λ`. The module and complex algebra is ready, but this needs the six-operation and Verdier-duality framework from EtaleCohomologyFoundations.
- **The heart of a t-structure is abelian** — the entry point of Layer 2, stated in `Suggested.lean` and independent of étale geometry.
- **The torsion-theory splitting lemma** — the finite-length subobject statement underlying the perverse weight filtration in §5.4, also pure category theory.
- **Geometric Frobenius duality data** — building the datum from Poincaré duality of a smooth proper variety over `𝔽_q` needs Layer 0's global duality (§§0.5–0.6), which has not started.
