<!--tauceti-status:v1 {"roadmap":"HilbertModularVarietiesAndShimuraCurves","to_sha":"de90b9f049eeed48e9df3e674da3180b10db207b","ts":"2026-12-10T01:28:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer H0","remaining":"rational Hilbert data transport (H0.0), centres and signs (H0.1-H0.2), type witnesses (H0.6), stabilizer restricted to G*(A_f)","state":"partial"},{"id":"Layer H1","remaining":"ordered polarizations and the Hilbert PEL instance over the H0 lattice and trace family","state":"untouched"},{"id":"Layer H2","state":"untouched"},{"id":"Layer H3","state":"untouched"},{"id":"Layer H4","state":"untouched"},{"id":"Layer H5","state":"untouched"},{"id":"Layer H6","state":"untouched"},{"id":"Layer R18.1","state":"untouched"},{"id":"Layer R18.5","remaining":"uniqueness in §R18.5.16a item 1; items 2-8 (levels, indices, ideal classes); §§R18.5.16b-c; Drinfeld geometry and uniformisation","state":"partial"},{"id":"Layer R18.2","state":"untouched"},{"id":"Layer R18.3","state":"untouched"},{"id":"Layer R18.4","state":"untouched"},{"id":"Layer R18.6","state":"untouched"}],"readme_sha":"c93bc0cd7e77b66018f4da47e19f6aa83995f473aee775cbb909b89b5b18bc7e","roadmap":"HilbertModularVarietiesAndShimuraCurves","to_sha":"de90b9f049eeed48e9df3e674da3180b10db207b"}-->
# Status: HilbertModularVarietiesAndShimuraCurves

This file documents the status of the HilbertModularVarietiesAndShimuraCurves roadmap up until `de90b9f` (2026-12-10T01:28:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer H0's integral lattice part exists: the polarization lattice, its trace polarization forms, its dual and its finite adelic stabilizer. H0's rational Hilbert data, centres and type witnesses have not started. On the quaternionic side, maximal orders in matrix algebras are classified and the local form of Eichler orders (§R18.5.16a, item 1) is proved apart from its uniqueness claims. No other R18 milestone and no later Hilbert layer has started, and the four headline theorems (Čerednik–Drinfeld uniformisation, both Ihara lemmas, Taylor's twisted moduli) are still out of reach.

### Named results

- **The local form of Eichler orders** — over a discrete valuation ring A with maximal ideal 𝔭, the intersections of two maximal orders in M₂(K) are exactly the GL₂(K)-conjugates of the standard orders O₀(𝔭^e) ([`isEichlerOrder_iff_exists_eq_map_innerAut_map_M2O0_maximalIdeal_pow`](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Eichler.html#TauCeti.IntegralOrder.isEichlerOrder_iff_exists_eq_map_innerAut_map_M2O0_maximalIdeal_pow)).
- **Eichler orders through the diagonal** — over a principal ideal domain, an order of M₂(K) is Eichler exactly when it contains a conjugate of the diagonal subalgebra A × A ([`isEichlerOrder_iff_exists_innerAut_single_mem`](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Eichler.html#TauCeti.IntegralOrder.IsOrder.isEichlerOrder_iff_exists_innerAut_single_mem)).
- **Maximal orders in a matrix algebra** — over a principal ideal domain R with fraction field F, an R-order in M_n(F) is maximal exactly when it is a GL_n(F)-conjugate of M_n(R) ([`isMaximalOrder_iff_exists_eq_map_innerAut_bot_matrix`](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Matrix.html#TauCeti.IntegralOrder.isMaximalOrder_iff_exists_eq_map_innerAut_bot_matrix)).
- **Duality of the polarization lattice** — for a nonzero fractional ideal c, the ℤ-dual of L_c = O ⊕ c⁻¹𝔡⁻¹ under the trace symplectic form is c ⊕ 𝔡⁻¹ ([`mem_dualSubmodule_polarizationLattice`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertModular/PolarizationLattice.html#TauCeti.HilbertModular.mem_dualSubmodule_polarizationLattice)).
- **The finite adelic stabilizer of L_c** — a matrix in GL₂ of the finite adeles preserves the adelic lattice exactly when its entries lie in prescribed ideals and its determinant is an integral unit at every finite place ([`mem_finiteAdelicRowStabilizer_iff_order_and_det`](https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/FiniteAdeleRing/RowStabilizer.html#TauCeti.mem_finiteAdelicRowStabilizer_iff_order_and_det)).

### Notable definitions and infrastructure

- **The polarization lattice** ([`polarizationLattice`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertModular/PolarizationLattice.html#TauCeti.HilbertModular.polarizationLattice)) is defined for nonprincipal c without choosing a generator. It is projective of rank two over O and free of rank 2[F:ℚ] over ℤ, and carries the [integral trace polarization family](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertModular/PolarizationLattice.html#TauCeti.HilbertModular.integralTraceWedgeForm), whose balance law is what the Hilbert PEL datum of H1 asks for.
- **Eichler orders** ([`IsEichlerOrder`](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Eichler.html#TauCeti.IntegralOrder.IsEichlerOrder)) are defined in any algebra, as intersections of two maximal orders that may coincide. They are orders over a noetherian base and transport along algebra isomorphisms.
- **Conjugates of M_n(R) as lattice stabilizers** ([`mem_map_innerAut_bot_matrix_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/CoefficientLattice.html#Matrix.GeneralLinearGroup.mem_map_innerAut_bot_matrix_iff)): g M_n(R) g⁻¹ is the endomorphism ring of the column lattice g Rⁿ. The order classifications work through this dictionary.

Counting lemmas for finite local rings, such as the [unit count](https://taucetiproject.org/docs/TauCeti/RingTheory/LocalRing/Card.html#TauCeti.IsLocalRing.card_residueField_mul_card_units) q·#Rˣ = #R·(q − 1), are in place for the index formulas.

### Roadmap coverage

H0 is partial. The polarization lattice (§H0.3) and the integral trace family (§H0.4) are done, and §H0.5 is done except for intersecting the stabilizer with G*(A_f). Transporting the rational Hilbert data (§H0.0), centres and dimensions (§H0.1), the sign-component comparison (§H0.2) and the type witnesses (§H0.6) have not started. H1–H6 are untouched. R18.5 is partial: from §R18.5.16a, item 1 is proved except that e is unique and that the two maximal orders are the ends of a path in the tree. Items 2–8 of §R18.5.16a are unproved, and so is every other section of R18.5, including the Drinfeld geometry of part 1 and §§R18.5.16b–c. R18.1, R18.2, R18.3, R18.4 and R18.6 are untouched.

## The frontier

- **Uniqueness in the local form (§R18.5.16a, item 1)** — show that e is determined, through the reduced discriminant 𝔭^e of O₀(𝔭^e), and that the only pair of maximal orders meeting in O₀(𝔭^e) is End(A²) and End(A ⊕ 𝔭^e).
- **Eichler levels and indices (§R18.5.16a, item 4)** — identify K₁(I)\GL₂(A) with the unimodular rows of (A/I)² and K₀(I)\GL₂(A) with ℙ¹(A/I) over a local ring, then derive the index formulas. The unit and unimodular-vector counts are already available.
- **Local–global and adjacent orders (§R18.5.16a, items 2, 3, 5)** — Eichler as a local property, the completed levels R̂× and U₁(R), and the adjacent order at a split prime. Item 2 needs the lattice local–global dictionary of ClassicalArithmeticCompletion §§7.55 and 7.72. Item 5's matrix identity is close to the computation O₀(r) = M₂(A) ∩ d M₂(A) d⁻¹ that is already proved.
- **Finish §H0.5** — show that the stabilizer intersected with G*(A_f) is cut out by a rational scalar-determinant condition, and check that it equals GL₂(Ẑ) when F = ℚ and c = ℤ.
- **Rational Hilbert data and the Hilbert PEL instance (§§H0.0–H0.2, H0.6, Layer H1)** — these need the rational data of PELModuli M5.4 and ShimuraData §§5.3–5.4, and PELModuli's moduli of polarized abelian schemes with endomorphisms and level.
