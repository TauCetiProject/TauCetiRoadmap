<!--tauceti-status:v1 {"roadmap":"BorelRegulators","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"inverse van Est and Chern calibration for the continuous class; the regulator on Quillen K-groups, real isomorphism and functoriality","state":"partial"},{"id":"Layer 3","remaining":"index divides period (period = index); division algebras split at infinity; gauges, norm-one mass and the zeta-product volume","state":"partial"},{"id":"Layer 4","remaining":"determinant lines of indecomposables; the invariant-form comparison and all period computations of 4.2-4.6","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"e443c51d0beaf8c2a06ca1891999fe5bd09ca1ac353b184a637b0a87551a1b61","roadmap":"BorelRegulators","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: BorelRegulators

This file documents the status of the BorelRegulators roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (the Tate target space, restriction and trace, and the leading coefficient of ζ_F at 1−n) is done. Layers 2, 3 and 4 each have a first piece: a relative Borel cocycle, the period half of period equals index, and graded indecomposables. Neither main theorem has begun, and Layers 5 and 6 are untouched.

### Named results

- **The leading term of ζ_F at 1−n** — for n ≥ 2, [any analytic continuation of the Dedekind zeta function](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/DedekindZeta/LeadingTerm.html#TauCeti.LFunctions.dedekindZeta_continuation_leadingTerm) vanishes at 1−n to order exactly dₙ, with a real nonzero leading coefficient that is a nonzero rational multiple of √Δ_F·π^(dₙ−Nn)·ζ_F(n). This is the roadmap's §1.3 acceptance statement in full.
- **The archimedean leading-coefficient relation** — the value at n of Γ_ℝ^r₁·Γ_ℂ^r₂ is [a nonzero rational multiple of π^(dₙ−Nn) times its leading Laurent coefficient at 1−n](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/LeadingCoefficient.html#TauCeti.exists_rat_Gammaℝ_pow_mul_Gammaℂ_pow_eq_mul_meromorphicTrailingCoeffAt).
- **Trace after restriction** — on the embedding Tate spaces of a finite extension E/F, [trace composed with restriction is multiplication by [E:F]](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/TateEmbedding/Trace.html#TauCeti.NumberField.tateEmbeddingTrace_tateEmbeddingRestrict).
- **Period as an lcm of local invariants** — over a number field, [the period of a Brauer class is the least common multiple of the orders of its finite and infinite local invariants](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Global/Brauer/Period.html#TauCeti.BrauerGroup.orderOf_eq_lcm_finiteInvAt_infiniteInvAt), proved via the Hasse principle.
- **Period divides index** — [the order of the Brauer class of a central simple algebra divides its index](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Brauer/CentralSimple/Period.html#TauCeti.BrauerGroup.orderOf_mk_dvd_index).

### Notable definitions and infrastructure

- [The embedding Tate space](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/TateEmbedding/Basic.html#TauCeti.NumberField.tateEmbeddingSpace) Vₙ(F), with its integral lattice of [covolume one](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/TateEmbedding/Basic.html#TauCeti.NumberField.covolume_tateEmbeddingLattice) under the coordinate Haar measure. The regulator will take values here.
- [The relative Borel class](https://taucetiproject.org/docs/TauCeti/NumberTheory/BorelRegulator/RelativeCocycle.html#TauCeti.BorelRegulator.borelRelativeClass). The Burgos-normalized trace form is a Tate-valued cocycle of 𝔤𝔩(ℂ) relative to the unitary Lie algebra, stable under block inclusion and conjugation. This is the relative-cochain step of §2.1.
- [The homogeneous indecomposables](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/PositivePart.html#TauCeti.Indecomposables.homogeneousSubmoduleEquiv) Qᵖ(A) = Aᵖ modulo decomposables, with their generators computed for free graded-commutative algebras.

### Roadmap coverage

Layer 1 is done: §§1.1–1.3 are proved as specified. Layer 2 is partial. Only the relative cocycle and class of §2.1 exist; the continuous class via inverse van Est, its Chern calibration, and all of §§2.2–2.3 (the regulator on Quillen K-groups, real isomorphism, torsion kernel, functoriality) remain. Layer 3 is partial. Within §3.1, period equals the lcm of the local invariant orders and period divides index, but index dividing period is not proved, so period equals index is not yet established. §§3.2–3.6 have not begun. Layer 4 is partial only in that the generic graded-indecomposable construction of §4.1 exists; its determinant lines, the invariant-form comparison and every period computation of §§4.2–4.6 remain. Layers 5 and 6 are untouched.

## The frontier

- **Period equals index (§3.1)** — what remains is that the index divides the lcm of the local invariant orders. That needs a cyclic splitting extension of that degree with full local degree on the ramification set, which is the roadmap's gap:cyclic-local-degrees. Combined with [the bound of the index by any splitting degree](https://taucetiproject.org/docs/TauCeti/Algebra/CentralSimple/Index.html#TauCeti.Algebra.IsSplittingField.index_dvd_finrank), it closes `period_eq_index`.
- **Division algebras in every degree (§3.2)** — realize the invariants 1/a and −1/a at places over 2 and 3 with zero infinite invariants. This depends on period equals index and on the global invariant exact sequence from ClassFieldTheory.
- **The continuous Borel class (§2.1)** — carry the relative class through inverse van Est to continuous cohomology of GL_b(ℂ), and prove that suspended chₙᵗʷ evaluates to (2πi)^n on εₙ. This is blocked on CharacteristicClasses C6 and gap:integral-chern-calibration.
- **Determinant lines of indecomposables (§4.1)** — form the top exterior power of Q^q, then apply it to the compact-dual and arithmetic cohomology algebras. The comparison of §4.2 then needs ArithmeticKTheory §3.4.
- **The regulator on Quillen K-groups (§§2.2–2.3)** — this cannot start until the supplier roadmaps (GeneralAlgebraicKTheory, StableHomotopyKTheory, ArithmeticKTheory) provide actual higher K-groups and the plus/Q comparison.
