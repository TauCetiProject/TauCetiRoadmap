<!--tauceti-status:v1 {"roadmap":"HilbertModularVarietiesAndShimuraCurves","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer H0","remaining":"rational Hilbert data transport (H0.0), centres and signs (H0.1-H0.2), type witnesses (H0.6), stabilizer restricted to G*(A_f)","state":"partial"},{"id":"Layer H1","remaining":"ordered polarizations and the Hilbert PEL instance over the H0 lattice and trace family","state":"untouched"},{"id":"Layer H2","state":"untouched"},{"id":"Layer H3","state":"untouched"},{"id":"Layer H4","state":"untouched"},{"id":"Layer H5","state":"untouched"},{"id":"Layer H6","state":"untouched"},{"id":"Layer R18.1","state":"untouched"},{"id":"Layer R18.5","remaining":"Eichler-level coset identifications and index formulas of R18.5.16a; local counting lemmas are in place","state":"untouched"},{"id":"Layer R18.2","state":"untouched"},{"id":"Layer R18.3","state":"untouched"},{"id":"Layer R18.4","state":"untouched"},{"id":"Layer R18.6","state":"untouched"}],"readme_sha":"4291f073604b2fbe290ee9c23d032b62b1fb7ed42442f073d96183a576baf2b1","roadmap":"HilbertModularVarietiesAndShimuraCurves","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: HilbertModularVarietiesAndShimuraCurves

This file documents the status of the HilbertModularVarietiesAndShimuraCurves roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the integral lattice part of Layer H0 exists so far: the polarization lattice, its trace polarization forms, its dual and its finite adelic stabilizer. The rational Hilbert data, centres and type witnesses in H0 have not started. The same holds for every later Hilbert layer, every quaternionic layer and all four headline theorems (Čerednik–Drinfeld uniformisation, the definite and Shimura-curve Ihara lemmas, and Taylor's twisted moduli). As the README says, the moduli spaces, integral models and cohomology those theorems need do not exist yet.

### Named results

- **Duality of the polarization lattice** — for a nonzero fractional ideal c, the ℤ-dual of L_c = O ⊕ c⁻¹𝔡⁻¹ under the trace symplectic form is c ⊕ 𝔡⁻¹ ([`mem_dualSubmodule_polarizationLattice`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertModular/PolarizationLattice.html#TauCeti.HilbertModular.mem_dualSubmodule_polarizationLattice)). This is the first half of §H0.5.
- **The finite adelic stabilizer of L_c** — a matrix in GL₂ of the finite adeles preserves the adelic row lattice exactly when it lies in the row order with entry ideals Ô, JÔ, J⁻¹Ô, Ô (where J = c⁻¹𝔡⁻¹) and its determinant is an integral unit at every finite place. Invertibility over the finite adeles alone is not enough ([`mem_finiteAdelicRowStabilizer_iff_order_and_det`](https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/FiniteAdeleRing/RowStabilizer.html#TauCeti.mem_finiteAdelicRowStabilizer_iff_order_and_det), [`mem_finiteAdelicRowStabilizer_iff_entries`](https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/FiniteAdeleRing/RowStabilizer.html#TauCeti.mem_finiteAdelicRowStabilizer_iff_entries)).
- **Integrality of the trace polarizations** — for a ∈ c, the form ψ_a(x, y) = Tr(a(x₁y₂ − x₂y₁)) takes integer values on L_c ([`exists_traceWedgeForm_eq_intCast`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertModular/PolarizationLattice.html#TauCeti.HilbertModular.exists_traceWedgeForm_eq_intCast)).
- **Nondegeneracy of the trace symplectic form** — for a finite separable extension, ψ_a is nondegenerate exactly when a ≠ 0 ([`nondegenerate_traceWedgeForm_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Trace/WedgeForm.html#TauCeti.nondegenerate_traceWedgeForm_iff)).
- **Ranks of the polarization lattice** — L_c is projective of rank two over O and free of rank 2[F:ℚ] over ℤ ([`finrank_polarizationLattice`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertModular/PolarizationLattice.html#TauCeti.HilbertModular.finrank_polarizationLattice), [`finrank_int_polarizationLattice`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertModular/PolarizationLattice.html#TauCeti.HilbertModular.finrank_int_polarizationLattice)).

### Notable definitions and infrastructure

- **The polarization lattice** ([`polarizationLattice`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertModular/PolarizationLattice.html#TauCeti.HilbertModular.polarizationLattice)) is defined for nonprincipal c without choosing a generator. The row action of diag(1, a⁻¹) carries L_c onto L_{ac}, which the later polarization quotients will need.
- **The integral trace polarization family** ([`integralTraceWedgeForm`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertModular/PolarizationLattice.html#TauCeti.HilbertModular.integralTraceWedgeForm)) is an O-linearly parametrized family of alternating ℤ-forms satisfying the balance law ψ_{ba}(x, y) = ψ_a(bx, y) = ψ_a(x, by). This is the shape of polarization that the Hilbert PEL datum of H1 asks for.
- **The finite adelic extension of a fractional ideal** ([`finiteAdelicIdeal`](https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/FiniteAdeleRing/FractionalIdeal.html#IsDedekindDomain.FiniteAdeleRing.finiteAdelicIdeal)) is the closure of the ideal's diagonal image, and its rational points recover the ideal. It moves lattice statements between global and adelic forms and underlies the stabilizer computation.

Counting lemmas for finite local rings have also landed, such as the [unit count](https://taucetiproject.org/docs/TauCeti/RingTheory/LocalRing/Card.html#TauCeti.IsLocalRing.card_residueField_mul_card_units) q·#Rˣ = #R·(q − 1) and the count of unimodular vectors. They are the arithmetic behind the K₀ and K₁ index formulas of §R18.5.16a, which are not yet stated.

### Roadmap coverage

H0 is partial. The polarization lattice (§H0.3) and the integral trace family (§H0.4) are done. §H0.5 is done except for intersecting the stabilizer with G*(A_f), the rational scalar-determinant condition. Not started: transporting the rational Hilbert data (§H0.0), centres and dimensions (§H0.1), the sign-component comparison (§H0.2) and the Hodge- and abelian-type witnesses (§H0.6). Nothing has landed for H1–H6, R18.1–R18.6 or the early definite sections of R18.3. The local-ring counting lemmas prepare R18.5's Eichler-level indices but prove none of its targets.

## The frontier

- **Finish §H0.5** — show that the stabilizer intersected with G*(A_f) is cut out by a rational scalar determinant, and check that it equals GL₂(Ẑ) for F = ℚ, c = ℤ. The lattice side is complete.
- **Rational Hilbert data (§§H0.0–H0.2, H0.6)** — transport the full and scalar-determinant Hilbert data, compute the centres and component counts, and give the Hodge- and abelian-type witnesses. These need the rational data from PELModuli M5.4 and ShimuraData §§5.3–5.4.
- **Eichler levels and indices (§R18.5.16a, item 4)** — identify K₁(I)\GL₂(A) with unimodular rows of (A/I)² and K₀(I)\GL₂(A) with ℙ¹(A/I), then derive the index formulas. The counts of units and unimodular vectors are already in place, so this is the closest quaternionic target.
- **Hilbert PEL instance (Layer H1)** — ordered polarizations, the determinant condition, tame levels and Weil pairings on top of L_c and ψ_{c,a}. This needs PELModuli's moduli of polarized abelian schemes with endomorphisms and level.
- **Headline theorems** — Čerednik–Drinfeld, both Ihara lemmas and Taylor's twisted moduli are out of reach for now. They depend on moduli spaces, integral and formal models and arithmetic coefficient cohomology from other roadmaps, so the README's Suggested.lean deliberately states no theorem.
