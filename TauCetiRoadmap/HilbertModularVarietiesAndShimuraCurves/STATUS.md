<!--tauceti-status:v1 {"roadmap":"HilbertModularVarietiesAndShimuraCurves","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871","ts":"2026-12-06T19:17:05Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer H0","remaining":"rational Hilbert data transport (H0.0), centres and signs (H0.1-H0.2), type witnesses (H0.6), stabilizer restricted to G*(A_f)","state":"partial"},{"id":"Layer H1","remaining":"ordered polarizations and the Hilbert PEL instance over the H0 lattice and trace family","state":"untouched"},{"id":"Layer H2","state":"untouched"},{"id":"Layer H3","state":"untouched"},{"id":"Layer H4","state":"untouched"},{"id":"Layer H5","state":"untouched"},{"id":"Layer H6","state":"untouched"},{"id":"Layer R18.1","state":"untouched"},{"id":"Layer R18.5","remaining":"local form of Eichler orders (R18.5.16a item 1) on top of the maximal-order classification; coset identifications and index formulas of item 4","state":"untouched"},{"id":"Layer R18.2","state":"untouched"},{"id":"Layer R18.3","state":"untouched"},{"id":"Layer R18.4","state":"untouched"},{"id":"Layer R18.6","state":"untouched"}],"readme_sha":"2770a6a6bdcae453a4bcd24a83842c1113c8d13e566ae6c3a7326af487962033","roadmap":"HilbertModularVarietiesAndShimuraCurves","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871"}-->
# Status: HilbertModularVarietiesAndShimuraCurves

This file documents the status of the HilbertModularVarietiesAndShimuraCurves roadmap up until `c1b405a` (2026-12-06T19:17:05Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The integral lattice part of Layer H0 exists: the polarization lattice, its trace polarization forms, its dual and its finite adelic stabilizer. The rational Hilbert data, centres and type witnesses in H0 have not started. On the quaternionic side there is now groundwork for Eichler orders (the classification of maximal orders in matrix algebras over a principal ideal domain, and counting lemmas for finite local rings), but no milestone of any R18 layer is proved. No later Hilbert layer has started, and the four headline theorems (Čerednik–Drinfeld uniformisation, both Ihara lemmas, Taylor's twisted moduli) remain out of reach.

### Named results

- **Duality of the polarization lattice** — for a nonzero fractional ideal c, the ℤ-dual of L_c = O ⊕ c⁻¹𝔡⁻¹ under the trace symplectic form is c ⊕ 𝔡⁻¹ ([`mem_dualSubmodule_polarizationLattice`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertModular/PolarizationLattice.html#TauCeti.HilbertModular.mem_dualSubmodule_polarizationLattice)).
- **The finite adelic stabilizer of L_c** — a matrix in GL₂ of the finite adeles preserves the adelic row lattice exactly when its entries lie in the row order with entry ideals Ô, JÔ, J⁻¹Ô, Ô (where J = c⁻¹𝔡⁻¹) and its determinant is an integral unit at every finite place ([`mem_finiteAdelicRowStabilizer_iff_order_and_det`](https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/FiniteAdeleRing/RowStabilizer.html#TauCeti.mem_finiteAdelicRowStabilizer_iff_order_and_det)).
- **Maximal orders in a matrix algebra** — over a principal ideal domain R with fraction field F, an R-order in M_n(F) is maximal exactly when it is a GL_n(F)-conjugate of M_n(R) ([`isMaximalOrder_iff_exists_eq_map_innerAut_bot_matrix`](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Matrix.html#TauCeti.IntegralOrder.isMaximalOrder_iff_exists_eq_map_innerAut_bot_matrix)). This is the first step of the roadmap's proof route for the local form of Eichler orders.
- **Integrality of the trace polarizations** — for a ∈ c, the form ψ_a(x, y) = Tr(a(x₁y₂ − x₂y₁)) takes integer values on L_c ([`exists_traceWedgeForm_eq_intCast`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertModular/PolarizationLattice.html#TauCeti.HilbertModular.exists_traceWedgeForm_eq_intCast)).
- **Nondegeneracy of the trace symplectic form** — for a finite separable extension, ψ_a is nondegenerate exactly when a ≠ 0 ([`nondegenerate_traceWedgeForm_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Trace/WedgeForm.html#TauCeti.nondegenerate_traceWedgeForm_iff)).

### Notable definitions and infrastructure

- **The polarization lattice** ([`polarizationLattice`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertModular/PolarizationLattice.html#TauCeti.HilbertModular.polarizationLattice)) is defined for nonprincipal c without choosing a generator. It is projective of rank two over O and free of rank 2[F:ℚ] over ℤ, and the row action of diag(1, a⁻¹) carries L_c onto L_{ac}, which the later polarization quotients will need.
- **The integral trace polarization family** ([`integralTraceWedgeForm`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertModular/PolarizationLattice.html#TauCeti.HilbertModular.integralTraceWedgeForm)) is an O-linearly parametrized family of alternating ℤ-forms that satisfies the balance law ψ_{ba}(x, y) = ψ_a(bx, y) = ψ_a(x, by). This is the shape of polarization that the Hilbert PEL datum of H1 asks for.
- **Conjugates of M_n(R) as lattice stabilizers** ([`mem_map_innerAut_bot_matrix_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/CoefficientLattice.html#Matrix.GeneralLinearGroup.mem_map_innerAut_bot_matrix_iff)): g M_n(R) g⁻¹ is the endomorphism ring of the column lattice g Rⁿ. The Eichler-order argument works through this dictionary.

The finite adelic extension of a fractional ideal and the counting lemmas for finite local rings, such as the [unit count](https://taucetiproject.org/docs/TauCeti/RingTheory/LocalRing/Card.html#TauCeti.IsLocalRing.card_residueField_mul_card_units) q·#Rˣ = #R·(q − 1), also support later steps.

### Roadmap coverage

H0 is partial. The polarization lattice (§H0.3) and the integral trace family (§H0.4) are done. §H0.5 is done except for intersecting the stabilizer with G*(A_f). Not started: transporting the rational Hilbert data (§H0.0), centres and dimensions (§H0.1), the sign-component comparison (§H0.2) and the Hodge- and abelian-type witnesses (§H0.6). Nothing has landed for H1–H6. R18.1–R18.6 are untouched as milestones. The maximal-order classification and the local-ring counts are inputs to items 1 and 4 of §R18.5.16a, but neither item is proved.

## The frontier

- **Local form of Eichler orders (§R18.5.16a, item 1)** — over a discrete valuation ring, show that an order in M₂(K) is an intersection of two maximal orders exactly when it is conjugate to some O₀(𝔭^e), and identify the pair as the ends of a path in the tree of lattices. The maximal-order classification is in place, so what remains is the elementary-divisor positioning and the diagonal-idempotent argument.
- **Eichler levels and indices (§R18.5.16a, item 4)** — identify K₁(I)\GL₂(A) with unimodular rows of (A/I)² and K₀(I)\GL₂(A) with ℙ¹(A/I), then derive the index formulas. The counts of units and unimodular vectors are already available.
- **Finish §H0.5** — show that the stabilizer intersected with G*(A_f) is cut out by a rational scalar-determinant condition, and check that it equals GL₂(Ẑ) for F = ℚ, c = ℤ.
- **Rational Hilbert data (§§H0.0–H0.2, H0.6)** — transport the full and scalar-determinant Hilbert data, compute centres and component counts, and give the type witnesses. These need the rational data from PELModuli M5.4 and ShimuraData §§5.3–5.4.
- **Hilbert PEL instance (Layer H1)** — ordered polarizations, the determinant condition, tame levels and Weil pairings on top of L_c and ψ_{c,a}. This needs PELModuli's moduli of polarized abelian schemes with endomorphisms and level.
