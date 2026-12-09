<!--tauceti-status:v1 {"roadmap":"LocalPurity","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"bundled 05ER; 0EII, 0EKP, 0EKS, 0BLI, 0BM6, 0BLJ; unconditional 0EL8; scheme form of 0BLH; 0BLS; 0BLM without completeness along f","state":"partial"},{"id":"Layer 2","remaining":"0BMA clause (2) in dimension at least three; spread_from_localScheme beyond finite étale covers","state":"partial"}],"readme_sha":"b43eb2819b177e3e4b969c6996d0e7c5652f1efdc2cbfd55a0acc924490fbbb3","roadmap":"LocalPurity","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: LocalPurity

This file documents the status of the LocalPurity roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three of the four main theorems are proved: purity for regular local rings of dimension at least two, extension across points where purity holds, and extension across regular codimension two. The algebra form of purity is proved only in dimension two. In Layer 1, the local Lefschetz theorem holds only for rings complete along `f`, and the formal-section and completion comparisons have not landed.

### Named results

- **Purity for regular local rings** — every finite étale cover of the punctured spectrum of a regular local ring of dimension at least two extends across the closed point. This is 0BMA (1) ([`purityHolds_of_isRegularLocalRing`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FiniteEtale/Purity.html#TauCeti.IsLocalRing.purityHolds_of_isRegularLocalRing)).
- **Purity across regular codimension two** — if every local ring of a locally Noetherian `X` outside an open `U` is regular of dimension at least two, restricting finite étale covers to `U` is an equivalence ([`isEquivalence_pullback_ι_of_isRegularLocalRing_stalk_of_two_le_ringKrullDim`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FiniteEtale/HartogsExtension.html#TauCeti.FiniteEtaleScheme.isEquivalence_pullback_ι_of_isRegularLocalRing_stalk_of_two_le_ringKrullDim)).
- **Extension across points where purity holds** — if `X` has Noetherian underlying space and purity holds at every point outside an open `U`, every finite étale cover of `U` extends to `X`. This is 0EY7 ([`essSurj_pullback_ι_of_purityHolds`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FiniteEtale/SpreadingOut.html#TauCeti.FiniteEtaleScheme.essSurj_pullback_ι_of_purityHolds)).
- **Local Lefschetz for a complete local ring** — if `A` has depth at least three and is complete along a regular element `f`, a cover of its punctured spectrum extends once its restriction over `A/(f)` does. This is 0BLM with an extra completeness hypothesis ([`extends_of_extends_quotient_of_isAdicComplete`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FiniteEtale/Lefschetz.html#TauCeti.IsLocalRing.extends_of_extends_quotient_of_isAdicComplete)).
- **Covers of the punctured spectrum as finite normal algebras** — over a Noetherian normal local domain of any dimension, every finite étale cover of the punctured spectrum comes from a finite normal torsion-free algebra étale off the closed point ([`restrictPuncturedSpec_essSurj`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FiniteEtale/FiniteNormal.html#TauCeti.IsLocalRing.restrictPuncturedSpec_essSurj)). In dimension at least two it is the corrected 0BM9 anti-equivalence ([`finiteNormalEquiv`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FiniteEtale/FiniteNormal.html#TauCeti.IsLocalRing.finiteNormalEquiv)).

### Notable definitions and infrastructure

- **Spreading out from the local scheme at a point**: finite étale covers over a retrocompact open `W` and over `Spec 𝒪_{X,x}` that agree on the overlap glue over a larger open ([`exists_pullback_iso_of_isPullback_fromSpecStalk`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FiniteEtale/SpreadingOut.html#TauCeti.FiniteEtaleScheme.exists_pullback_iso_of_isPullback_fromSpecStalk)). This is the Noetherian-induction step of 0EY7.
- **Full faithfulness across a depth-two locus**: on a locally Noetherian scheme, restricting finite étale schemes to an open is fully faithful when every local ring off the open has depth at least two ([`fullyFaithfulPullbackιOfTwoLeDepthStalk`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FiniteEtale/FullyFaithful.html#TauCeti.FiniteEtaleScheme.fullyFaithfulPullbackιOfTwoLeDepthStalk)). It makes the regular codimension-two theorem an equivalence.
- **Formal glueing of modules**: if `R → S` is flat and an isomorphism modulo `I`, a module over `S` and compatible modules over the `R[1/g]` [glue to an `R`-module](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGlueing/Modules.html#LinearMap.exists_formalGlueing_module), whose finiteness, flatness and [projectivity](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGlueing/Flatness.html#TauCeti.projective_iff_baseChange_and_localized) are detected on the pieces. With the earlier glueing of morphisms, this is 05ER unbundled.

### Roadmap coverage

**Layer 1 is partial.**
- §1.1 is supplied by Tau Ceti.
- §1.2 is done, with no dimension bound on essential surjectivity.
- §1.3 has 05ER unbundled, with no *FormalGlueData* category. 0BLL holds in depth at least two. The algebraic core of 0BLH is proved. 0EL8 holds only if completion is fully faithful on finite locally free sheaves. 0EII, 0EKP, 0EKS, 0BLI, 0BM6 and 0BLJ are not proved.
- §1.4 has 0BLM only for rings complete along `f`, and 0BLS is missing.

**Layer 2 is partial.**
- §2.1: clause (1) is proved in every dimension; clause (2) only in dimension two.
- §2.2: 0EY7, *restrictOpen_fullyFaithful_of_depth* and the regular codimension-two extension are proved. *spread_from_localScheme* is proved only for finite étale covers.

## The frontier

- **Purity for algebras in every dimension** (0BMA (2), `Algebra.etale_of_finiteNormal_of_isRegularLocalRing`): the README derives it from clause (1) and both halves of 0BM9, all now proved, so it should need only a short deduction.
- **The local Lefschetz theorem without completeness** (0BLM, 0BLS): the complete case is in. The general statement needs a passage to the completion along `f`, or 0BLJ through 0BM6 and 0EKS. Purity no longer waits on this.
- **Formal glueing as an equivalence** (05EL, 05ER): what remains is the category *FormalGlueData*, with *Can* and *H⁰* shown to be quasi-inverse.
- **Formal sections and completion** (0EII, 0EKP, 0EKS, then 0BLI and unconditional 0EL8): the lifting lemma for compatible families and conditional algebraization are in. The targets need SchemeAndStackFoundations' local cohomology and formal completion.
- **General spreading out** (0BQ5/0EY3): the finite étale case is proved. The form for finitely presented schemes waits on SchemeAndStackFoundations' finite-presentation limits.
