<!--tauceti-status:v1 {"roadmap":"BorelRegulators","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"inverse van Est and Chern calibration for the continuous class; the regulator on Quillen K-groups, real isomorphism and functoriality","state":"partial"},{"id":"Layer 3","remaining":"SL₁(D) as a group, Borel's rational gauge, the norm-one mass, the finite Euler factors and the zeta-product volume (§§3.3-3.6)","state":"partial"},{"id":"Layer 4","remaining":"apply determinant lines to the actual cohomology algebras; the invariant-form comparison of 4.2 and all period computations of 4.3-4.6","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"identify the quotient model with Deligne H¹ (§6.0a-6.1); the infinitesimal comparison, r_Bo = -2 r_Be, and the Adams weight","state":"partial"}],"readme_sha":"87be3dfb280c6e9200e2478641437a44743a8182a724b568d3741be57a9cc577","roadmap":"BorelRegulators","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: BorelRegulators

This file documents the status of the BorelRegulators roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: the Tate target space, restriction and trace, and the leading coefficient of ζ_F at 1−n. In Layer 3 the division-algebra half (§§3.1–3.2) is complete, but the volume half (§§3.3–3.6) has not begun. Layers 2, 4 and 6 are partial and Layer 5 is untouched. Neither main theorem has begun: there is no regulator yet on Quillen K-groups.

### Named results

- **The leading term of ζ_F at 1−n** — for n ≥ 2, [any analytic continuation of the Dedekind zeta function](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/DedekindZeta/LeadingTerm.html#TauCeti.LFunctions.dedekindZeta_continuation_leadingTerm) vanishes at 1−n to order exactly dₙ. Its leading coefficient is a nonzero rational multiple of √Δ_F·π^(dₙ−Nn)·ζ_F(n).
- **Borel's division algebras split at infinity (Borel, Lemma 2.2)** — over every number field and in every degree a ≥ 1 there is [a central division algebra of dimension a² split at every real place](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Global/Brauer/Division.html#TauCeti.NumberField.exists_divisionAlgebra_split_at_infinity).
- **Period equals index over a number field** — [the order of a Brauer class is the degree of its division algebra](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Global/Brauer/Index.html#BrauerGroup.orderOf_eq_index), and both equal the lcm of the orders of the local invariants. The proof goes through [a splitting field of degree n for every class killed by n](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Global/Brauer/Index.html#TauCeti.ClassFieldTheory.exists_finrank_eq_and_brBaseChange_eq_zero). That field is not shown to be Galois.
- **The regular norm is a power of the reduced norm** — for a central simple algebra A of degree d, [the determinant of left multiplication by a on A is Nrd(a)^d](https://taucetiproject.org/docs/TauCeti/Algebra/CentralSimple/ReducedNorm.html#TauCeti.Algebra.det_mulLeft_eq_reducedNorm_pow). This is the identity det(L_g) = Nrd(g)^(j+1) that §4.4 needs.
- **Trace after restriction** — on the embedding Tate spaces of a finite extension E/F, [trace composed with restriction is multiplication by [E:F]](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/TateEmbedding/Trace.html#TauCeti.NumberField.tateEmbeddingTrace_tateEmbeddingRestrict).

### Notable definitions and infrastructure

- **The regulator's target, in two models.** [The embedding Tate space](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/TateEmbedding/Basic.html#TauCeti.NumberField.tateEmbeddingSpace) Vₙ(F) carries an integral lattice of covolume one. It is [identified with the quotient model Dₙ(F)](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/TateEmbedding/Quotient.html#TauCeti.NumberField.tateEmbeddingQuotientEquiv), compatibly with lattices, restriction and trace.
- **[The relative Borel class](https://taucetiproject.org/docs/TauCeti/NumberTheory/BorelRegulator/RelativeCocycle.html#TauCeti.BorelRegulator.borelRelativeClass)** is the Burgos-normalized trace form, a Tate-valued cocycle of 𝔤𝔩(ℂ) relative to the unitary Lie algebra. Block restriction preserves its class. It is §2.1's relative-cochain input.
- **[The reduced norm](https://taucetiproject.org/docs/TauCeti/Algebra/CentralSimple/ReducedNorm.html#TauCeti.Algebra.reducedNorm)** of a central simple algebra is defined as the determinant under any splitting, and is compatible with base change, isomorphisms and involutions. The norm-one group SL₁(D) of §§3.4–3.6 and §4.4 will be its kernel. Layer 4 also has generic [determinant lines](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Determinant/Line.html#LinearMap.detLineMap) of graded indecomposables, compatible with extension of scalars.

### Roadmap coverage

- **Layer 1** is done.
- **Layer 2** is partial. Only the relative Borel class and its stabilization exist; the continuous class and all of §§2.2–2.3 remain.
- **Layer 3** is partial. §§3.1–3.2 are done. §§3.3–3.6 have not begun. The tree index has the reduced norm and nonarchimedean [gauge chart measures](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/GaugeMeasure/Basic.html#TauCeti.GaugeMeasure.chartMeasure). It has no norm-one group SL₁(D), no Borel gauge, no norm-one mass and no zeta-product volume.
- **Layer 4** is partial. The generic part of §4.1 and §4.4's reduced-norm identity are in place. Nothing applies them to actual cohomology algebras or compact cycles.
- **Layer 5** is untouched.
- **Layer 6** is partial. §6.1's concrete model and its identification with Vₙ(F) are in place. Its identification with Deligne cohomology H¹_D is not, and neither is anything in §§6.0a, 6.0b, 6.2 or 6.3.

## The frontier

- **The norm-one group and its mass (§§3.4–3.6)** — the division algebras D and their reduced norm now exist. What remains is SL₁(D) as a group together with its absolute almost simplicity (gap:inner-type-a-structure), the mass-one statement from EndoscopicTransferAndUnitaryTraceComparison §6.2, the Euler-product finite factors, and vol(H∞/Γ) ∈ ℚ_>0·∏ζ_F(j).
- **Borel's rational gauge (§3.3)** — m∞ and m_f still have to be defined for a nonzero invariant top form, and their product shown to be the Tamagawa measure with the discriminant and 2-power factors explicit. This depends on AdelicAlgebraicGroups §§2.4–2.5.
- **Determinant lines of the actual cohomology algebras (§§4.1–4.2)** — the generic construction still has to be applied to compact-dual and arithmetic-group cohomology, and the invariant-form comparison jℝ = i^q μ has to be built. The comparison depends on ArithmeticKTheory §3.4.
- **The continuous Borel class (§2.1)** — the stabilized relative class still has to go through inverse van Est, and the twisted Chern calibration on εₙ still has to be proved. Both are blocked on CharacteristicClasses C6 and gap:integral-chern-calibration.
- **The regulator on Quillen K-groups (§§2.2–2.3) and the Deligne identification (§§6.0a–6.1)** — these wait on GeneralAlgebraicKTheory, StableHomotopyKTheory and ArithmeticKTheory for higher K-groups, and on MotivicEtaleKTheory for §6.0a.
