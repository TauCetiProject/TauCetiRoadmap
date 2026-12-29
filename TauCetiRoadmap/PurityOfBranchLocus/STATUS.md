<!--tauceti-status:v1 {"roadmap":"PurityOfBranchLocus","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 2","remaining":"naming only: the affine form of §2.1 is isEtaleAt_of_isUnramifiedAt_height_eq_one, not the README's isEtaleAt_of_purity","state":"done"}],"readme_sha":"c4ec4a97a7307d11c374c29b8f601fea4946773cf7811c4280d30c969de44183","roadmap":"PurityOfBranchLocus","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: PurityOfBranchLocus

This file documents the status of the PurityOfBranchLocus roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has one layer, and it is done. Purity of the branch locus (Stacks 0BMB) is proved in every dimension, in scheme, Stacks and affine forms, and so are the SGA 1 corollaries, including the pure codimension of a closed branch locus. The only gap is a name: the affine form of §2.1 does not carry the README's name.

### Named results

- **Purity of the branch locus (Zariski–Nagata)** — at a quasi-finite point where the source stalk is a normal domain and the target stalk is regular of positive dimension, at most that of the source, a morphism unramified at every codimension-one generization is étale on a neighbourhood ([`Scheme.Hom.exists_etale_of_formallyUnramified_stalk_codimOne`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Morphisms/Purity.html#AlgebraicGeometry.Scheme.Hom.exists_etale_of_formallyUnramified_stalk_codimOne); Stacks 0BMB). The README asks for equal dimensions, and the inequality is enough.
- **Purity for generically étale covers** — a dominant, locally quasi-finite morphism of finite type from a normal integral scheme to a regular one that is étale near the generic point (equivalently, has a separable extension of function fields) is étale exactly when it is unramified at every point of codimension one ([`Scheme.Hom.etale_of_etaleAt_codimOne`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Morphisms/Purity.html#AlgebraicGeometry.Scheme.Hom.etale_of_etaleAt_codimOne)). This is more general than the README's finite case.
- **Purity of the ramification and branch loci (SGA 1 X 3.1)** — when the ramification locus is not everything, the generic points of its components and the maximal points of the branch locus have one-dimensional local rings ([`ringKrullDim_stalk_eq_one_of_maximal_ramificationLocus`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Morphisms/Purity.html#AlgebraicGeometry.Scheme.Hom.ringKrullDim_stalk_eq_one_of_maximal_ramificationLocus)). A closed branch locus, such as that of a finite morphism, is [empty or of pure codimension one](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Morphisms/Purity.html#AlgebraicGeometry.Scheme.Hom.mem_branchLocus_iff_exists_codimensionOnePoint).
- **Purity for finite algebras over a regular domain** — a finite torsion-free algebra over a regular domain that is not a field, with normal local rings at its maximal ideals and unramified at its height-one primes, is étale ([`TauCeti.Algebra.etale_of_isUnramifiedAt_height_eq_one`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FiniteEtale/BranchPurity.html#TauCeti.Algebra.etale_of_isUnramifiedAt_height_eq_one)). This is the algebraic core that the geometric theorem reduces to.
- **Serre's characterization of regular local rings** — a Noetherian local ring is regular exactly when it has finite global dimension ([`TauCeti.isRegularLocalRing_tfae`](https://taucetiproject.org/docs/TauCeti/RingTheory/RegularLocalRing/ProjectiveDimension.html#TauCeti.isRegularLocalRing_tfae)). It carries regularity to the localizations used in the induction.

### Notable definitions and infrastructure

- **Étale-local models with finite stalk maps** ([`Scheme.Hom.exists_etale_square_finite_stalkMap`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Morphisms/ElementaryEtale/Stalk.html#AlgebraicGeometry.Scheme.Hom.exists_etale_square_finite_stalkMap)): built from elementary étale localization, this replaces a quasi-finite point by a finite one, which turns the geometric theorem into the algebraic one.
- **The ramification and branch loci** ([`Scheme.Hom.ramificationLocus`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Morphisms/RamificationLocus.html#AlgebraicGeometry.Scheme.Hom.ramificationLocus), [`Scheme.Hom.branchLocus`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Morphisms/RamificationLocus.html#AlgebraicGeometry.Scheme.Hom.branchLocus)): over a normal base the ramification locus [agrees with the non-étale locus](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Morphisms/RamificationLocus.html#AlgebraicGeometry.Scheme.Hom.ramificationLocus_eq_nonEtaleLocus), so the purity statements hold for either.
- **Generic étaleness as separability** ([`Scheme.Hom.etaleAt_genericPoint_iff_isSeparable_functionField`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Morphisms/Etale/Generic.html#AlgebraicGeometry.Scheme.Hom.etaleAt_genericPoint_iff_isSeparable_functionField)): this turns the generic hypothesis of the covering criterion into a condition on function fields. Its necessity is checked by a [purely inseparable example](https://taucetiproject.org/docs/TauCeti/Examples/AlgebraicGeometry/Morphisms/Purity.html#TauCeti.AlgebraicGeometry.test_purity_purely_inseparable_adjoin_X_pow): `K(u)` over `K(uᵖ)` is ramified everywhere and has no codimension-one points.

### Roadmap coverage

Layer 2 is done. In §2.1 the scheme form and the Stacks form ([`etaleAt_of_unramifiedAt_codimOne`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Morphisms/Purity.html#AlgebraicGeometry.Scheme.Hom.etaleAt_of_unramifiedAt_codimOne)) carry the README's names. The affine form is [`TauCeti.Algebra.isEtaleAt_of_isUnramifiedAt_height_eq_one`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Morphisms/Purity.html#TauCeti.Algebra.isEtaleAt_of_isUnramifiedAt_height_eq_one), which needs only an inequality of heights. The library still holds nothing named `isEtaleAt_of_purity`. §2.2 has its own name and a more general statement. §2.3 has both of its statements, plus the pure-codimension consequence for closed branch loci.

## The frontier

- **The README's name for the affine form of §2.1**: the acceptance file states `isEtaleAt_of_purity`, and the library proves the same statement, with weaker hypotheses, as `isEtaleAt_of_isUnramifiedAt_height_eq_one`. This needs a rename or an alias, not new mathematics.
- **Downstream consumers**: LefschetzPencilsAndVanishingCycles, FiniteFlatGroupsAndIntegralPadicHodgeTheory and CrystallineCohomology use §§2.1–2.2, which are now available unconditionally, so this roadmap no longer blocks them.
