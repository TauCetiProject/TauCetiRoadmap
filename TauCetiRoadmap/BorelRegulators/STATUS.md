<!--tauceti-status:v1 {"roadmap":"BorelRegulators","to_sha":"8e0c5c98c373868ba8b1426b4bba29228d2af29d","ts":"2026-12-17T08:57:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"inverse van Est and Chern calibration for the continuous class; the regulator on Quillen K-groups, real isomorphism and functoriality","state":"partial"},{"id":"Layer 3","remaining":"division algebras of every degree split at infinity (§3.2); gauges, norm-one mass and the zeta-product volume (§§3.3-3.6)","state":"partial"},{"id":"Layer 4","remaining":"apply determinant lines to the actual cohomology algebras; the invariant-form comparison of 4.2 and all period computations of 4.3-4.6","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"identify the quotient model with Deligne H¹ (§6.0a-6.1); the infinitesimal comparison, r_Bo = -2 r_Be, and the Adams weight","state":"partial"}],"readme_sha":"5ffc8cc60b3e094e6a7956bd3915dbd6a6f821a3290b0b45a1edab3dcab90f5e","roadmap":"BorelRegulators","to_sha":"8e0c5c98c373868ba8b1426b4bba29228d2af29d"}-->
# Status: BorelRegulators

This file documents the status of the BorelRegulators roadmap up until `8e0c5c9` (2026-12-17T08:57:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: the Tate target space, restriction and trace, and the leading coefficient of ζ_F at 1−n. Layer 3's period–index input (§3.1) is now complete. Layers 2, 3, 4 and 6 are partial, Layer 5 is untouched, and neither main theorem has begun, because the regulator on actual Quillen K-groups does not yet exist.

### Named results

- **The leading term of ζ_F at 1−n** — for n ≥ 2, [any analytic continuation of the Dedekind zeta function](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/DedekindZeta/LeadingTerm.html#TauCeti.LFunctions.dedekindZeta_continuation_leadingTerm) vanishes at 1−n to order exactly dₙ. Its leading coefficient there is real, nonzero, and a nonzero rational multiple of √Δ_F·π^(dₙ−Nn)·ζ_F(n). This is §1.3's acceptance statement in full.
- **Period equals index over a number field** — [the order of a Brauer class is the degree of its division algebra](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Global/Brauer/Index.html#BrauerGroup.orderOf_eq_index). In the form [`CSA.orderOf_mk_eq_index`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Global/Brauer/Index.html#CSA.orderOf_mk_eq_index), it is the roadmap's `period_eq_index`.
- **The index as an lcm of local invariants** — [the index of a Brauer class of a number field is the least common multiple of the orders of its finite and infinite local invariants](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Global/Brauer/Index.html#BrauerGroup.index_eq_lcm_finiteInvAt_infiniteInvAt). The period has [the same description](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Global/Brauer/Period.html#TauCeti.BrauerGroup.orderOf_eq_lcm_finiteInvAt_infiniteInvAt).
- **Splitting fields of the expected degree** — [a Brauer class of a number field killed by n is split by an extension of degree n](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Global/Brauer/Index.html#TauCeti.ClassFieldTheory.exists_finrank_eq_and_brBaseChange_eq_zero). It comes from [degree-n extensions with full local degree at prescribed finite places](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/LocalGlobal/FullLocalDegree.html#TauCeti.NumberField.exists_forall_finrank_adicCompletion_eq). These extensions are not shown to be Galois.
- **Trace after restriction** — on the embedding Tate spaces of a finite extension E/F, [trace composed with restriction is multiplication by [E:F]](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/TateEmbedding/Trace.html#TauCeti.NumberField.tateEmbeddingTrace_tateEmbeddingRestrict).

### Notable definitions and infrastructure

- **The regulator's target, in two models.** [The embedding Tate space](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/TateEmbedding/Basic.html#TauCeti.NumberField.tateEmbeddingSpace) Vₙ(F) has an integral lattice of [covolume one](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/TateEmbedding/Basic.html#TauCeti.NumberField.covolume_tateEmbeddingLattice). It is now [identified with the quotient model Dₙ(F)](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/TateEmbedding/Quotient.html#TauCeti.NumberField.tateEmbeddingQuotientEquiv) of conjugation-equivariant ℂ/ℝ(n)-valued functions, compatibly with lattices, restriction and trace. Borel's coordinates and the point Deligne coordinates of Layer 6 can therefore be compared directly.
- [The relative Borel class](https://taucetiproject.org/docs/TauCeti/NumberTheory/BorelRegulator/RelativeCocycle.html#TauCeti.BorelRegulator.borelRelativeClass) — the Burgos-normalized trace form, a Tate-valued cocycle of 𝔤𝔩(ℂ) relative to the unitary Lie algebra. Its class is [preserved by block restriction](https://taucetiproject.org/docs/TauCeti/NumberTheory/BorelRegulator/Stabilization.html#TauCeti.BorelRegulator.homologyMap_borelRelativeRestrict_borelRelativeClass). This is the relative-cochain input to §2.1.
- **Determinant lines of graded indecomposables.** The degree-p indecomposables carry [functorial determinant lines](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Determinant/Line.html#LinearMap.detLineMap) that [commute with extension of scalars](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/PositivePart/DetLine.html#TauCeti.Indecomposables.homogeneousDetLineBaseChangeEquiv) when free. This is the generic §4.1 machinery for the primitive-period comparison.

### Roadmap coverage

- **Layer 1** is done.
- **Layer 2** is partial. Only the relative Borel class and its stabilization exist. The continuous class (inverse van Est and the Chern calibration) and all of §§2.2–2.3 remain.
- **Layer 3** is partial. §3.1 is done, including degree-a representatives of classes killed by a. §§3.2–3.6 have not begun: the tree index has no division algebra of every degree split at infinity, and no gauge, norm-one mass or zeta-product volume.
- **Layer 4** is partial. Only the generic part of §4.1 is in place.
- **Layer 5** is untouched.
- **Layer 6** is partial. §6.1's concrete model, with its identification with Vₙ(F), the integral structure, and restriction and trace, is in place. Its identification with Deligne cohomology H¹_D is not, and neither is anything in §§6.0a, 6.0b, 6.2 or 6.3.

## The frontier

- **Division algebras in every degree (§3.2)** — the inputs are present: period equals index, and [the realization of any admissible family of finite local invariants by a global class](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Global/Brauer/Exactness.html#TauCeti.ClassFieldTheory.exists_br_of_sum_eq_zero). What remains is to choose invariants 1/a and −1/a above 2 and 3 with zero infinite invariants, then take the division representative. Its vanishing real invariants must also be turned into splitting over each real completion, as `exists_divisionAlgebra_split_at_infinity` asks.
- **Determinant lines of the actual cohomology algebras (§§4.1–4.2)** — the generic construction still has to be applied to compact-dual and arithmetic-group cohomology, and the invariant-form comparison jℝ = i^q μ has to be built. The comparison depends on ArithmeticKTheory §3.4.
- **The point Deligne identification (§§6.0a–6.1)** — Dₙ(F) still has to be identified with H¹_D(Spec F ×_ℚ ℝ, ℝ(n)) through the shared Deligne complexes and point coordinate. This needs the MotivicEtaleKTheory realization of §6.0a.
- **The continuous Borel class (§2.1)** — the stabilized relative class still has to pass through inverse van Est, and the twisted Chern calibration on εₙ still has to be proved. This is blocked on CharacteristicClasses C6 and gap:integral-chern-calibration.
- **The regulator on Quillen K-groups (§§2.2–2.3)** — this waits on GeneralAlgebraicKTheory, StableHomotopyKTheory and ArithmeticKTheory for actual higher K-groups and the plus/Q comparison. Layer 5 and both main theorems sit behind it.
