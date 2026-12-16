<!--tauceti-status:v1 {"roadmap":"LocalPurity","to_sha":"73bedd1e65d124ebe1d7c604c8c39b36bbcce7d1","ts":"2026-12-12T21:15:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"FormalGlueData (05EL, 0H77, 05EN, 05EP, bundled 05ER); 0EII, 0EKP, 0EKS; scheme form of 0BLH; 0BLI, 0BM6, 0BLJ; 0BLS","state":"partial"},{"id":"Layer 2","remaining":"spread_from_localScheme beyond finite étale covers (0BQ5/0EY3); §2.3 restriction across a closed subset nowhere dense in the fibres","state":"partial"}],"readme_sha":"65ce90300cdf3e37d65b60e54857505384b6fccf8d81df9850013d6206f03968","roadmap":"LocalPurity","to_sha":"73bedd1e65d124ebe1d7c604c8c39b36bbcce7d1"}-->
# Status: LocalPurity

This file documents the status of the LocalPurity roadmap up until `73bedd1` (2026-12-12T21:15:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All four main theorems are proved: purity for regular local rings in both its scheme and algebra forms, extension across points where purity holds, and extension across regular codimension two. The general local Lefschetz theorem is also in. What remains is in Layer 1: the bundled formal-glueing category, the comparison of sections with formal sections, and the local-cohomology route to hypersurface sections. In Layer 2, general spreading out and §2.3 are still open.

### Named results

- **Purity for regular local rings**: every finite étale cover of the punctured spectrum of a regular local ring of dimension at least two extends across the closed point. This is 0BMA (1) ([`purityHolds_of_isRegularLocalRing`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FiniteEtale/Purity.html#TauCeti.IsLocalRing.purityHolds_of_isRegularLocalRing)).
- **Purity for finite algebras over a regular local ring**: a finite torsion-free algebra with normal localizations at its maximal ideals that is unramified away from the closed point is étale. This is the corrected 0BMA (2), in every dimension ([`etale_of_finiteNormal_of_isRegularLocalRing`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FiniteEtale/Purity.html#TauCeti.Algebra.etale_of_finiteNormal_of_isRegularLocalRing)).
- **The local Lefschetz theorem**: if `A` has depth at least three and `f` is a regular element of its maximal ideal, a cover of the punctured spectrum extends once its restriction over `A/(f)` does. This is 0BLM ([`extends_of_extends_quotient_span_singleton`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FiniteEtale/Lefschetz.html#TauCeti.IsLocalRing.extends_of_extends_quotient_span_singleton)).
- **Extension across points where purity holds**: if `X` has Noetherian underlying space and purity holds at every point outside an open `U`, every finite étale cover of `U` extends to `X`. This is 0EY7 ([`essSurj_pullback_ι_of_purityHolds`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FiniteEtale/SpreadingOut.html#TauCeti.FiniteEtaleScheme.essSurj_pullback_ι_of_purityHolds)).
- **Purity across regular codimension two**: on a locally Noetherian scheme whose local rings outside `U` are regular of dimension at least two, restricting finite étale covers to `U` is an equivalence ([`isEquivalence_pullback_ι_of_isRegularLocalRing_stalk_of_two_le_ringKrullDim`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FiniteEtale/HartogsExtension.html#TauCeti.FiniteEtaleScheme.isEquivalence_pullback_ι_of_isRegularLocalRing_stalk_of_two_le_ringKrullDim)).

### Notable definitions and infrastructure

- **Covers of the punctured spectrum as finite normal algebras**: over a Noetherian normal local domain of dimension at least two, finite étale covers of the punctured spectrum are anti-equivalent to finite normal torsion-free algebras étale off the closed point. This is the corrected 0BM9 ([`finiteNormalEquiv`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FiniteEtale/FiniteNormal.html#TauCeti.IsLocalRing.finiteNormalEquiv)), and it is what turns the scheme form of purity into the algebra form.
- **Formal glueing of modules**: along a flat map that is an isomorphism modulo `I`, modules [glue from their pieces](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGlueing/Modules.html#LinearMap.exists_formalGlueing_module), and homomorphisms are [exactly the compatible families](https://taucetiproject.org/docs/TauCeti/RingTheory/FormalGlueing/Morphisms.html#TauCeti.FormalGlueing.homEquiv). Together these give both halves of 05ER in unbundled form.
- **Full faithfulness across a depth-two locus**: restricting finite étale schemes to an open is fully faithful when every local ring off the open has depth at least two ([`fullyFaithfulPullbackιOfTwoLeDepthStalk`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FiniteEtale/FullyFaithful.html#TauCeti.FiniteEtaleScheme.fullyFaithfulPullbackιOfTwoLeDepthStalk)).

### Roadmap coverage

**Layer 1 is partial.** §1.1 is supplied by Tau Ceti. §1.2 is done, with no dimension bound on essential surjectivity. §1.4 has 0BLM in full, but not the local-cohomology form 0BLS. In §1.3:

- 05ER holds unbundled, but there is no *FormalGlueData* category, so 05EL, 0H77, 05EN and 05EP are missing.
- 0BLL holds in depth at least two.
- 0EL8 is proved as the README states it, with completion along the closed subscheme fully faithful on finite locally free modules as a hypothesis ([`fullyFaithfulPullbackSubschemeιOfFullyFaithfulCompletionFunctor`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FiniteEtale/FormalCompletion.html#TauCeti.FiniteEtaleScheme.fullyFaithfulPullbackSubschemeιOfFullyFaithfulCompletionFunctor)).
- Of 0BLH, only the algebraic core is proved.
- 0EII, 0EKP, 0EKS, 0BLI, 0BM6 and 0BLJ were searched for in the tree index and not found.

**Layer 2 is partial.** §2.1 is done: both clauses hold in every dimension. §2.2 is done except that *spread_from_localScheme* is proved only for finite étale covers. §2.3, restriction across a closed subset nowhere dense in the fibres, has nothing in the tree index.

## The frontier

- **Hypersurface sections through local cohomology** (0BM6, 0BLJ, 0BLS, 0BLI): purity and 0BLM no longer depend on these. They need the local cohomology of SchemeAndStackFoundations §2.7 and the formal-sections comparison below.
- **Formal sections and completion** (0EII, 0EKP, 0EKS): Tau Ceti already has the [completion functor](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicThickeningSystem/CoherentFormalModule/Basic.html#AlgebraicGeometry.Scheme.formalCompletion.completionFunctor) and 0EL8. What is missing is the local-cohomology input that makes completion fully faithful, which would also make 0EL8 apply unconditionally to punctured spectra.
- **Formal glueing as an equivalence** (05EL, 0H77, 05EN, 05EP, bundled 05ER): both halves are proved for modules. What remains is the category of glueing data, with *Can* and *H⁰* shown to be quasi-inverse.
- **General spreading out** (0BQ5/0EY3): the finite étale case is proved. The version for finitely presented schemes waits on SchemeAndStackFoundations §0.9.
- **Restriction across a closed subset nowhere dense in the fibres** (§2.3): this has not begun. The README takes the statement from SGA 2, Exposé XIV, rather than deriving it.
