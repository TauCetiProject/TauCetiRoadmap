<!--tauceti-status:v1 {"roadmap":"LocalPurity","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"05EN; 0EII for g a zero divisor; 0EKS; scheme form of 0BLH; 0BLI, 0BM6, 0BLJ; 0BLS","state":"partial"},{"id":"Layer 2","remaining":"spread_from_localScheme beyond finite étale covers (0BQ5/0EY3); §2.3 restriction across a closed subset nowhere dense in the fibres","state":"partial"}],"readme_sha":"65ce90300cdf3e37d65b60e54857505384b6fccf8d81df9850013d6206f03968","roadmap":"LocalPurity","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: LocalPurity

This file documents the status of the LocalPurity roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All four main theorems are proved: purity for regular local rings in both its scheme and algebra forms, extension across points where purity holds, and extension across regular codimension two. The general local Lefschetz theorem, formal glueing as an equivalence and the completion criterion 0EKP are also proved. Layer 1 still lacks 05EN, 0EKS and the local-cohomology route to hypersurface sections. Layer 2 lacks general spreading out and §2.3.

### Named results

- **Purity for regular local rings**: on a regular local ring of dimension at least two, every finite étale cover of the punctured spectrum extends across the closed point. This is 0BMA (1) ([`purityHolds_of_isRegularLocalRing`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FiniteEtale/Purity.html#TauCeti.IsLocalRing.purityHolds_of_isRegularLocalRing)).
- **Purity for finite algebras over a regular local ring**: a finite torsion-free algebra that is normal at its maximal ideals and unramified off the closed point is étale. This is the corrected 0BMA (2), in every dimension ([`etale_of_finiteNormal_of_isRegularLocalRing`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FiniteEtale/Purity.html#TauCeti.Algebra.etale_of_finiteNormal_of_isRegularLocalRing)).
- **The local Lefschetz theorem**: let `A` have depth at least three and let `f` be a regular element of its maximal ideal. Then a cover of the punctured spectrum extends once its restriction over `A/(f)` does. This is 0BLM ([`extends_of_extends_quotient_span_singleton`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FiniteEtale/Lefschetz.html#TauCeti.IsLocalRing.extends_of_extends_quotient_span_singleton)).
- **Extension across points where purity holds**: suppose `X` has a Noetherian underlying space and purity holds at every point outside an open `U`. Then every cover of `U` extends to `X`. This is 0EY7 ([`essSurj_pullback_ι_of_purityHolds`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FiniteEtale/SpreadingOut.html#TauCeti.FiniteEtaleScheme.essSurj_pullback_ι_of_purityHolds)).
- **Purity across regular codimension two**: suppose the local rings of a locally Noetherian scheme outside `U` are regular of dimension at least two. Then restricting finite étale covers to `U` is an equivalence ([`isEquivalence_pullback_ι_of_isRegularLocalRing_stalk_of_two_le_ringKrullDim`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FiniteEtale/HartogsExtension.html#TauCeti.FiniteEtaleScheme.isEquivalence_pullback_ι_of_isRegularLocalRing_stalk_of_two_le_ringKrullDim)).

### Notable definitions and infrastructure

- **Covers of the punctured spectrum as finite normal algebras**: take a Noetherian normal local domain of dimension at least two. Its covers of the punctured spectrum are anti-equivalent to finite normal torsion-free algebras that are étale off the closed point. This is the corrected 0BM9 ([`finiteNormalEquiv`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FiniteEtale/FiniteNormal.html#TauCeti.IsLocalRing.finiteNormalEquiv)) and turns the scheme form of purity into the algebra form.
- **Formal glueing as an equivalence**: suppose `R → S` is flat and an isomorphism modulo `(f₁, …, fₜ)`. Then `R`-modules are equivalent to [glueing data](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGlueing/Data.html#TauCeti.FormalGlueData), with *Can* and *H⁰* quasi-inverse ([`isEquivalence_can`](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGlueing/Equivalence.html#TauCeti.FormalGlueData.isEquivalence_can), in the universe of `R` and `S`). This is bundled 05ER.
- **Completion is fully faithful when sections are formal sections**: completion along `V(I)` is fully faithful on finite locally free sheaves exactly when their sections agree with their formal sections. That holds on a quasi-affine scheme whose functions agree with formal functions ([`full_and_faithful_finiteLocallyFreeCompletionFunctor_iff_of_isQuasiAffine`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicThickeningSystem/CoherentFormalModule/FullyFaithful.html#AlgebraicGeometry.Scheme.formalCompletion.full_and_faithful_finiteLocallyFreeCompletionFunctor_iff_of_isQuasiAffine)). This is 0EKP, with its ample-bundle implication (2) ⇒ (3) also proved. It is the hypothesis that 0EL8 needs.

### Roadmap coverage

**Layer 1 is partial.** §1.1, §1.2 and §1.4's 0BLM are done. 0BLL holds for every Noetherian local ring, and 0EL8 is proved assuming that completion is fully faithful. In formal glueing, 0H77, 05EP and bundled 05ER are now proved, together with the property clauses (finite, finitely presented, flat and finite projective are detected on the pieces). 05EN, the abelian structure for a map that is merely flat, is not in the tree index. 0EKP is done, and 0EII is done when `g` is a nonzerodivisor on `M` ([`existsUnique_cohomologyMapLinear_eq_of_localCohomology`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/Support/FormalSections.html#TauCeti.AlgebraicGeometry.existsUnique_cohomologyMapLinear_eq_of_localCohomology)). Only the algebraic core of 0BLH is proved. I searched the tree index for 0EKS, 0BLI, 0BM6, 0BLJ and 0BLS and found none of them.

**Layer 2 is partial.** §2.1 is done in every dimension. §2.2 is done, except that *spread_from_localScheme* is proved only for finite étale covers. The tree index has nothing for §2.3, restriction across a closed subset nowhere dense in the fibres.

## The frontier

- **Completion from local cohomology** (0EKS): the two inputs it combines now exist, namely the quasi-affine form of 0EKP and 0EII for a nonzerodivisor. Applying them to `Spec R ∖ V(𝔞)` would give 0EKS when `g` is a nonzerodivisor on `R`. The general statement also needs the zero-divisor case of 0EII.
- **Hypersurface sections through local cohomology** (0BM6, 0BLJ, 0BLI, 0BLS): these need 0EKS and the scheme form of 0BLH. The scheme form of 0BLH can now use the bundled glueing equivalence.
- **Abelian glueing data** (05EN): what remains is kernels and cokernels in the glueing category for a map that is only flat, and the exactness of *Can*.
- **General spreading out** (0BQ5/0EY3): the finite étale case is proved. The case of finitely presented schemes waits on SchemeAndStackFoundations §0.9.
- **Restriction across a closed subset nowhere dense in the fibres** (§2.3): this has not begun.
