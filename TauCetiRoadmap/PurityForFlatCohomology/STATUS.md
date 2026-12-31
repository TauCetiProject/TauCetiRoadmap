<!--tauceti-status:v1 {"roadmap":"PurityForFlatCohomology","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.2 local groups, étale excision, nested supports, descent and comparisons; §0.3 continuity and stalk formula; §0.5(b) Hartogs bijectivity","state":"partial"},{"id":"Layer 1","remaining":"Cohen presentations and virtual dimension, the étale-depth bound, Zariski–Nagata purity in virtual dimension at least three","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"§§6.2–6.5: purity for local complete intersections, finite étale coefficients below the virtual dimension, and regular local rings","state":"partial"},{"id":"Layer 7","remaining":"everything except §7.4: Auslander's criterion, torsor purity, parafactoriality, Gabber's local Picard and Brauer conjectures, multiplicative-type purity","state":"partial"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"ce8942ec9c13e0563e0d3f1d34a54f0f73d04b403e199d6ad872d87d36d949c0","roadmap":"PurityForFlatCohomology","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: PurityForFlatCohomology

This file documents the status of the PurityForFlatCohomology roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is under way. The punctured spectrum (§0.1) is done, and so is the regular-sequence vanishing of §0.4 for Zariski cohomology with supports. The injective half of Hartogs extension (§0.5) is in, and the fppf Mayer–Vietoris sequence of §0.2 now is too. Layer 6 has its algebraic input §6.1, and Layer 7 has §7.4. The rest of §0.2, continuity (§0.3), the virtual dimension and every purity theorem in the roadmap's generality have not begun.

### Named results

- **Mayer–Vietoris for fppf cohomology** — for `T` covered by two open immersions with intersection `T₁₂`, the sequence `… → Hⁿ(T) → Hⁿ(T₁) × Hⁿ(T₂) → Hⁿ(T₁₂) → Hⁿ⁺¹(T) → …` is exact. Its connecting map is [`fppfCohomology.mayerVietorisδ`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Sites/Fppf/MayerVietoris.html#AlgebraicGeometry.Scheme.fppfCohomology.mayerVietorisδ), built from [excision for free abelian fppf sheaves](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Sites/Fppf/Excision.html#AlgebraicGeometry.Scheme.isIso_relativeCokernelMap_of_isPullback).
- **Regular sequences survive adic completion under bounded torsion** — if `r₁, …, rₙ` is weakly regular on `M` and each `M ⧸ (r₁, …, rᵢ)M` has bounded `a`-power torsion, the sequence stays weakly regular on the `(a)`-adic completion ([`IsWeaklyRegular.adicCompletion_of_bounded_torsion`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/Regular/BoundedTorsion.html#RingTheory.Sequence.IsWeaklyRegular.adicCompletion_of_bounded_torsion)), and [completion commutes with the quotient](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/Regular/BoundedTorsion.html#AdicCompletion.quotOfListSMulTopEquiv). This is §6.1, stated for weakly regular rather than regular sequences.
- **Regular sequences kill low-degree cohomology with supports** — for a weakly `M`-regular sequence `a₁, …, a_d` vanishing on a closed `Z ⊂ Spec R`, `H^q_Z(W, M~) = 0` for `q < d`, over any commutative ring ([`IsWeaklyRegular.subsingleton_cohomologyWithSupport_tilde`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/Support/RegularSequence.html#RingTheory.Sequence.IsWeaklyRegular.subsingleton_cohomologyWithSupport_tilde)).
- **Hartogs injectivity** — if the maximal ideal of every local ring outside an open `U` contains a nonzerodivisor, then morphisms into a separated scheme are determined on `U`, with no Noetherian hypothesis ([`Scheme.Opens.ext_of_ι_comp_eq_of_exists_isSMulRegular`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Morphisms/SchemeTheoreticallyDominant.html#AlgebraicGeometry.Scheme.Opens.ext_of_ι_comp_eq_of_exists_isSMulRegular)). This is §0.5(a).
- **Regular local rings are factorial** — the Auslander–Buchsbaum theorem ([`IsRegularLocalRing.uniqueFactorizationMonoid`](https://taucetiproject.org/docs/TauCeti/RingTheory/RegularLocalRing/UniqueFactorization.html#TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid)). Together with [regularity of strict henselizations](https://taucetiproject.org/docs/TauCeti/RingTheory/RegularLocalRing/StrictHenselization.html#TauCeti.StrictHenselization.isRegularLocalRing), it gives §7.4.

### Notable definitions and infrastructure

- **Fppf cohomology with supports** — [`Scheme.fppfCohomologyWithSupport`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Sites/Fppf/Support.html#AlgebraicGeometry.Scheme.fppfCohomologyWithSupport) is in the tree. It comes with its long exact sequence, [excision for an open containing the support](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Sites/Fppf/Support.html#AlgebraicGeometry.Scheme.fppfCohomologyWithSupport.excisionAddEquiv) and the triple sequence. These are the supplier groups (SchemeAndStackFoundations §2.9a) that every local group `H^i_𝔪(R, F)` of later layers specialises.
- **Zariski cohomology with supports** — [`Scheme.Modules.cohomologyWithSupport`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/Support.html#AlgebraicGeometry.Scheme.Modules.cohomologyWithSupport) is functorial in the coefficients and linear over global functions. It is [killed by powers of functions vanishing on the support](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/Support/BasicOpen.html#AlgebraicGeometry.Scheme.Modules.exists_pow_smul_eq_zero_cohomologyWithSupport). It carries §0.4 until it is compared with the fppf groups.
- **The punctured spectrum of a semilocal ring** — [`TauCeti.jacobsonOpen`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/PuncturedSpectrum/Semilocal.html#TauCeti.jacobsonOpen) is stable under integral extension. It is the carrier for finite flat descent.

### Roadmap coverage

Layer 0 is partial.
- **§0.1** is done.
- **§0.2** has Mayer–Vietoris, and the supplier provides the supported groups with their long exact sequence, open excision and triple sequence. The search found none of the following: the local groups `H^i_𝔪(R, F)`, étale excision, the local-to-global spectral sequence, finite flat descent, nested supports, and the comparisons with étale and Zariski supports.
- **§0.3** was not found.
- **§0.4** is done for Zariski supports of `M~`.
- **§0.5** has (a). Its half (b) is in the tree only for locally Noetherian schemes and global functions, as [Hartogs extension at depth two](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/CoherentHartogs/Basic.html#AlgebraicGeometry.Scheme.presheaf_map_leTop_bijective_of_two_le_depth).

Layer 6 is partial through §6.1. §6.2 depends on Layers 1, 3, 4 and 5.

Layer 7 is partial through §7.4. For §§7.12a–e, the supplier predicates [`GroupScheme.IsMultiplicativeType`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Diagonalizable/MultiplicativeType.html#TauCeti.GroupScheme.IsMultiplicativeType) and `IsTorus` exist over a base, but the roadmap's own statements were not found: the comparison with `𝔾_m` and `μ_n`, the Cartier-dual criterion, local constancy of the type, and kernels.

Layers 1–5 and 8 are untouched. Classical Zariski–Nagata purity for regular local rings is in the tree ([`purityHolds_of_isRegularLocalRing`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FiniteEtale/Purity.html#TauCeti.IsLocalRing.purityHolds_of_isRegularLocalRing)), but §1.8 asks for it in virtual dimension `≥ 3`.

## The frontier

- **Local groups and comparisons (§0.2)** — with supported groups, open excision and Mayer–Vietoris in place, the next steps are the local groups `H^i_𝔪(R, F)` on the punctured spectrum, étale excision and nested supports. The comparison with Zariski supports for `𝒢^a` would carry §0.4 to fppf coefficients.
- **Hartogs bijectivity (§0.5(b))** — the affine local step exists ([`toOpenₗ_bijective_of_isWeaklyRegular`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Tilde/Hartogs.html#TauCeti.AlgebraicGeometry.StructureSheaf.toOpenₗ_bijective_of_isWeaklyRegular)). What remains is the globalisation by glueing and limits, for `X`-affine targets and with no Noetherian hypothesis.
- **Continuity and the stalk formula (§0.3)** — the absolute statement for cofiltered limits comes first; the supported version follows by the five lemma.
- **Auslander's freeness criterion (§7.2)** — freeness of reflexive modules [in dimension at most two](https://taucetiproject.org/docs/TauCeti/RingTheory/RegularLocalRing/DimensionTwo.html#TauCeti.IsRegularLocalRing.free_of_isReflexive) is in the tree. The endomorphism criterion, which has content from dimension three on, is not.
- **Virtual dimension (§1.1)** — Cohen presentations and the virtual dimension, on which Layer 1's étale-depth bound and Zariski–Nagata purity in virtual dimension `≥ 3` are stated. None was found.
