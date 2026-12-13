<!--tauceti-status:v1 {"roadmap":"BorelRegulators","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"inverse van Est and Chern calibration for the continuous class; the regulator on Quillen K-groups, real isomorphism and functoriality","state":"partial"},{"id":"Layer 3","remaining":"index divides period (period = index); division algebras split at infinity; gauges, norm-one mass and the zeta-product volume","state":"partial"},{"id":"Layer 4","remaining":"apply determinant lines to the actual cohomology algebras; the invariant-form comparison of 4.2 and all period computations of 4.3-4.6","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"5ffc8cc60b3e094e6a7956bd3915dbd6a6f821a3290b0b45a1edab3dcab90f5e","roadmap":"BorelRegulators","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: BorelRegulators

This file documents the status of the BorelRegulators roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: the Tate target space, restriction and trace, and the leading coefficient of ζ_F at 1−n. Layers 2, 3 and 4 are partial. Layer 2 has a stabilized relative Borel class, Layer 3 has the period half of period equals index, and Layer 4 has the generic indecomposables and their determinant lines. Neither main theorem has begun, and Layers 5 and 6 are untouched.

### Named results

- **The leading term of ζ_F at 1−n** — for n ≥ 2, [any analytic continuation of the Dedekind zeta function](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/DedekindZeta/LeadingTerm.html#TauCeti.LFunctions.dedekindZeta_continuation_leadingTerm) vanishes at 1−n to order exactly dₙ. Its leading coefficient there is real, nonzero, and a nonzero rational multiple of √Δ_F·π^(dₙ−Nn)·ζ_F(n). This is the roadmap's §1.3 acceptance statement in full.
- **The archimedean leading-coefficient relation** — the value at n of Γ_ℝ^r₁·Γ_ℂ^r₂ is [a nonzero rational multiple of π^(dₙ−Nn) times its leading Laurent coefficient at 1−n](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/LeadingCoefficient.html#TauCeti.exists_rat_Gammaℝ_pow_mul_Gammaℂ_pow_eq_mul_meromorphicTrailingCoeffAt).
- **Trace after restriction** — on the embedding Tate spaces of a finite extension E/F, [trace composed with restriction is multiplication by [E:F]](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/TateEmbedding/Trace.html#TauCeti.NumberField.tateEmbeddingTrace_tateEmbeddingRestrict).
- **Period as an lcm of local invariants** — over a number field, [the period of a Brauer class is the least common multiple of the orders of its finite and infinite local invariants](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Global/Brauer/Period.html#TauCeti.BrauerGroup.orderOf_eq_lcm_finiteInvAt_infiniteInvAt). The proof goes through the Hasse principle.
- **Period divides index** — [the order of the Brauer class of a central simple algebra divides its index](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Brauer/CentralSimple/Period.html#TauCeti.BrauerGroup.orderOf_mk_dvd_index).

### Notable definitions and infrastructure

- [The embedding Tate space](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/TateEmbedding/Basic.html#TauCeti.NumberField.tateEmbeddingSpace) Vₙ(F), whose integral lattice has [covolume one](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/TateEmbedding/Basic.html#TauCeti.NumberField.covolume_tateEmbeddingLattice) under the coordinate Haar measure. This is where the regulator will take its values.
- [The relative Borel class](https://taucetiproject.org/docs/TauCeti/NumberTheory/BorelRegulator/RelativeCocycle.html#TauCeti.BorelRegulator.borelRelativeClass). The Burgos-normalized trace form is a Tate-valued cocycle of 𝔤𝔩(ℂ) relative to the unitary Lie algebra. Its class is [preserved on cohomology by trailing-identity block restriction](https://taucetiproject.org/docs/TauCeti/NumberTheory/BorelRegulator/Stabilization.html#TauCeti.BorelRegulator.homologyMap_borelRelativeRestrict_borelRelativeClass). This is the relative-cochain input to §2.1.
- **Determinant lines of graded indecomposables.** The homogeneous indecomposables Qᵖ(A) carry [functorial determinant lines](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Determinant/Line.html#LinearMap.detLineMap). When Qᵖ(A) is free, [the determinant line commutes with extension of scalars](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/PositivePart/DetLine.html#TauCeti.Indecomposables.homogeneousDetLineBaseChangeEquiv) and preserves the empty generator. This is the generic §4.1 machinery that the primitive-period comparison will be applied through.

### Roadmap coverage

- **Layer 1** is done: §§1.1–1.3 are proved as specified.
- **Layer 2** is partial. The relative cocycle and its class exist, together with the class's stability under block restriction, but nothing else. Still missing from §2.1 are the continuous class via inverse van Est and its Chern calibration. All of §§2.2–2.3 also remains: the regulator on Quillen K-groups, the real isomorphism, the torsion kernel and functoriality.
- **Layer 3** is partial. Within §3.1, the period equals the lcm of the local invariant orders and divides the index. Index dividing period is not proved, so period equals index is not established. §§3.2–3.6 have not begun.
- **Layer 4** is partial. The generic part of §4.1 is in place: the degree-q quotient, its determinant line, the induced maps, and compatibility with scalar extension. Still to come are applying it to the compact-dual, compact-group, arithmetic-group and invariant-form cohomology algebras, the comparison of §4.2, and every period computation of §§4.3–4.6.
- **Layers 5 and 6** are untouched.

## The frontier

- **Period equals index (§3.1)** — what remains is that the index divides the lcm of the local invariant orders. That needs a cyclic splitting extension of that degree with full local degree on the ramification set, which is the roadmap's gap:cyclic-local-degrees. Together with [the bound of the index by any splitting degree](https://taucetiproject.org/docs/TauCeti/Algebra/CentralSimple/Index.html#TauCeti.Algebra.IsSplittingField.index_dvd_finrank), it closes `period_eq_index`.
- **Determinant lines of the actual cohomology algebras (§§4.1–4.2)** — apply the generic determinant-line construction to compact-dual and arithmetic-group cohomology, then build the invariant-form comparison jℝ = i^q μ. The comparison depends on ArithmeticKTheory §3.4.
- **Division algebras in every degree (§3.2)** — realize the invariants 1/a and −1/a at places over 2 and 3, with zero infinite invariants. This depends on period equals index and on the global invariant exact sequence from ClassFieldTheory.
- **The continuous Borel class (§2.1)** — carry the stabilized relative class through inverse van Est to continuous cohomology of GL_b(ℂ), and prove that suspended chₙᵗʷ evaluates to (2πi)^n on εₙ. This is blocked on CharacteristicClasses C6 and gap:integral-chern-calibration.
- **The regulator on Quillen K-groups (§§2.2–2.3)** — this cannot start until the supplier roadmaps (GeneralAlgebraicKTheory, StableHomotopyKTheory, ArithmeticKTheory) provide actual higher K-groups and the plus/Q comparison.
