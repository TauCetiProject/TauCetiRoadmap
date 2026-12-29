<!--tauceti-status:v1 {"roadmap":"LocalPurity","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"FormalGlueData (05EL, 0H77, 05EN, 05EP, bundled 05ER); 0EII for g a zero divisor; 0EKP, 0EKS; scheme form of 0BLH; 0BLI, 0BM6, 0BLJ; 0BLS","state":"partial"},{"id":"Layer 2","remaining":"spread_from_localScheme beyond finite étale covers (0BQ5/0EY3); §2.3 restriction across a closed subset nowhere dense in the fibres","state":"partial"}],"readme_sha":"65ce90300cdf3e37d65b60e54857505384b6fccf8d81df9850013d6206f03968","roadmap":"LocalPurity","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: LocalPurity

This file documents the status of the LocalPurity roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All four main theorems are proved: purity for regular local rings in both its scheme and algebra forms, extension across points where purity holds, and extension across regular codimension two. So is the general local Lefschetz theorem. Layer 1 lacks the bundled formal-glueing category, the completion comparisons 0EKP and 0EKS, and the local-cohomology route to hypersurface sections. Layer 2 lacks general spreading out and §2.3.

### Named results

- **Purity for regular local rings**: on a regular local ring of dimension at least two, every finite étale cover of the punctured spectrum extends across the closed point. This is 0BMA (1) ([`purityHolds_of_isRegularLocalRing`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FiniteEtale/Purity.html#TauCeti.IsLocalRing.purityHolds_of_isRegularLocalRing)).
- **Purity for finite algebras over a regular local ring**: a finite torsion-free algebra, normal at its maximal ideals and unramified off the closed point, is étale. This is the corrected 0BMA (2), in every dimension ([`etale_of_finiteNormal_of_isRegularLocalRing`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FiniteEtale/Purity.html#TauCeti.Algebra.etale_of_finiteNormal_of_isRegularLocalRing)).
- **The local Lefschetz theorem**: if `A` has depth at least three and `f` is a regular element of its maximal ideal, a cover of the punctured spectrum extends once its restriction over `A/(f)` does. This is 0BLM ([`extends_of_extends_quotient_span_singleton`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FiniteEtale/Lefschetz.html#TauCeti.IsLocalRing.extends_of_extends_quotient_span_singleton)).
- **Extension across points where purity holds**: if `X` has Noetherian underlying space and purity holds at every point outside an open `U`, every cover of `U` extends to `X`. This is 0EY7 ([`essSurj_pullback_ι_of_purityHolds`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FiniteEtale/SpreadingOut.html#TauCeti.FiniteEtaleScheme.essSurj_pullback_ι_of_purityHolds)).
- **Purity across regular codimension two**: if the local rings of a locally Noetherian scheme outside `U` are regular of dimension at least two, restricting finite étale covers to `U` is an equivalence ([`isEquivalence_pullback_ι_of_isRegularLocalRing_stalk_of_two_le_ringKrullDim`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FiniteEtale/HartogsExtension.html#TauCeti.FiniteEtaleScheme.isEquivalence_pullback_ι_of_isRegularLocalRing_stalk_of_two_le_ringKrullDim)).

### Notable definitions and infrastructure

- **Covers of the punctured spectrum as finite normal algebras**: over a Noetherian normal local domain of dimension at least two, covers of the punctured spectrum are anti-equivalent to finite normal torsion-free algebras étale off the closed point. This is the corrected 0BM9 ([`finiteNormalEquiv`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FiniteEtale/FiniteNormal.html#TauCeti.IsLocalRing.finiteNormalEquiv)), which turns the scheme form of purity into the algebra form.
- **Formal glueing of modules**: along a flat map that is an isomorphism modulo `I`, modules [glue from their pieces](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGlueing/Modules.html#LinearMap.exists_formalGlueing_module), and homomorphisms are [exactly the compatible families](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGlueing/Morphisms.html#TauCeti.FormalGlueing.homEquiv). These are both halves of 05ER, unbundled.
- **Formal sections off `V(I)`**: over a Noetherian `g`-adically complete ring, if `g` is a nonzerodivisor on a finite module `M` and a power of `g` kills `H¹_I(M)` and `H²_I(M)`, the sections of `M~` off `V(I)` are the limit of those of `M~/gⁿ` ([`existsUnique_cohomologyMapLinear_eq_of_localCohomology`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/Support/FormalSections.html#TauCeti.AlgebraicGeometry.existsUnique_cohomologyMapLinear_eq_of_localCohomology)). This is 0EII for a nonzerodivisor, with `g` not required to lie in `I`.

### Roadmap coverage

**Layer 1 is partial.** §1.1 and §1.2 are done. §1.4 has 0BLM but not its local-cohomology form 0BLS. In §1.3:

- 05ER holds unbundled, but there is no *FormalGlueData* category, so 05EL, 0H77, 05EN and 05EP are missing.
- 0BLL holds for every Noetherian local ring ([`extends_iff_completion_extends`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FiniteEtale/Completion.html#TauCeti.IsLocalRing.extends_iff_completion_extends)).
- 0EII holds when `g` is a nonzerodivisor on `M`, as above.
- 0EL8 is proved as stated, assuming completion is fully faithful on finite locally free modules ([`fullyFaithfulPullbackSubschemeιOfFullyFaithfulCompletionFunctor`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FiniteEtale/FormalCompletion.html#TauCeti.FiniteEtaleScheme.fullyFaithfulPullbackSubschemeιOfFullyFaithfulCompletionFunctor)).
- Of 0BLH, only the algebraic core is proved.
- I searched the tree index for 0EKP, 0EKS, 0BLI, 0BM6 and 0BLJ and found none of them.

**Layer 2 is partial.** §2.1 is done in every dimension. §2.2 is done except that *spread_from_localScheme* is proved only for finite étale covers. §2.3, restriction across a closed subset nowhere dense in the fibres, has nothing in the tree index.

## The frontier

- **Completion is fully faithful** (0EKP, 0EKS): the formal-sections input exists for a nonzerodivisor `g`. What remains is 0EKP, comparing sections with completion, and its local-cohomology form 0EKS, which would make 0EL8 apply unconditionally to punctured spectra. The zero-divisor case of 0EII is also open.
- **Hypersurface sections through local cohomology** (0BM6, 0BLJ, 0BLS, 0BLI): purity and 0BLM do not depend on these, which need 0EKS and the scheme form of 0BLH.
- **Formal glueing as an equivalence** (05EL, 0H77, 05EN, 05EP, bundled 05ER): what remains is the category of glueing data, with *Can* and *H⁰* quasi-inverse.
- **General spreading out** (0BQ5/0EY3): the finite étale case is proved. Finitely presented schemes wait on SchemeAndStackFoundations §0.9.
- **Restriction across a closed subset nowhere dense in the fibres** (§2.3): this has not begun. The README takes the statement from SGA 2 rather than deriving it.
