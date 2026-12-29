<!--tauceti-status:v1 {"roadmap":"DiamondsAndVStacks","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052","ts":"2026-12-28T05:27:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer D0","remaining":"D0.1, Hochster realization (D0.15), D0.18 beyond quasicompact factorisation, D0.19, D0.21, the iso-class sheaf of [X/R], v-site forms of D0.25-D0.26","state":"partial"},{"id":"Layer D1","remaining":"all perfectoid statements; only D1.2 and the topological halves of D1.7 and D1.8 are done","state":"partial"},{"id":"Layer D2","remaining":"pro-étale sites and the perfectoid v-site (D2.1-D2.2), and D2.3-D2.9; only the general-category v-topology of D2.2 is done","state":"partial"},{"id":"Layer D3","state":"untouched"},{"id":"Layer D4","state":"untouched"},{"id":"Layer D5","remaining":"everything but D5.16 and the D5.13 definition: the Spa comparison of D5.13 and all spatial-diamond statements","state":"partial"},{"id":"Layer D6","remaining":"subintegral lifting and seminormal bijectivity in D6.9, and all diamondification statements D6.1-D6.9","state":"partial"}],"readme_sha":"16a1bb3c1472c2b3b296b9bb5668c572dfec9377d6bd9068d58e88da0a66b8c5","roadmap":"DiamondsAndVStacks","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052"}-->
# Status: DiamondsAndVStacks

This file documents the status of the DiamondsAndVStacks roadmap up until `889d196` (2026-12-28T05:27:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The foundations layer D0 is largely done: its spectral and size strands, the ordinal assembly, sheaves on profinite sets and the general-site stack constructions. D1 and D2 have their topological and general-category statements but no perfectoid ones. D5 and D6 have first non-perfectoid ingredients; D3–D4 are untouched.

### Named results

- **Scholze's spectral quotient criterion**: the quotient of a spectral space by a pro-constructible equivalence relation with generalizing projections is spectral once its topology has a basis with quasi-compact preimages, and spectral outright when the projection is open ([ECD] Lemmas 2.9–2.10). This is [`spectralSpace_quotient`](https://taucetiproject.org/docs/TauCeti/Topology/Spectral/Quotient.html#TauCeti.spectralSpace_quotient).
- **Fargues' characterisation of split covers**: for a spectral space, the following are equivalent: every open cover splits; each connected component has a unique closed point; epimorphisms of sheaves are surjective on global sections; first or all higher abelian cohomology vanishes. This is [`openCoversSplit_tfae_of_spectralSpace`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/OpenCoversSplit.html#TauCeti.openCoversSplit_tfae_of_spectralSpace), the whole of D1.2.
- **The universal property of w-localization**: every spectral map from a w-local space to a spectral space `X` lifts uniquely, as a map preserving closed points, through the w-localization of `X` ([`existsUnique_isWLocalMap_lift`](https://taucetiproject.org/docs/TauCeti/Topology/Spectral/WLocal/Localization.html#TauCeti.WLocalization.existsUnique_isWLocalMap_lift), [BS15] Lemma 2.1.10).
- **The ordinal assembly of cofiltered limits**: the limit of any cofiltered diagram is the limit of its limits over small cofiltered stages indexed by an ordinal ([`ordinalAssemblyIsLimit`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Filtered/OrdinalAssembly.html#TauCeti.Cofiltered.ordinalAssemblyIsLimit)).
- **Ultrafilter stalks of the product sheaf**: on `βI` the presheaf `J ↦ ∏_{i∈J} A_i` is a sheaf. When every factor is inhabited, its stalk at an ultrafilter is the ultraproduct of the factors ([`ultrafilterProductPresheafStalkEquiv`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Stalks/Ultrafilter.html#TopCat.ultrafilterProductPresheafStalkEquiv), [Arc] Construction 3.13).

### Notable definitions and infrastructure

- **The v-topology on a category with underlying spaces**: a family is a [v-cover](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/VTopology.html#CategoryTheory.Functor.vPrecoverage) when quasicompact opens of the target are finite unions of images of quasicompact opens. [Continuous maps form a v-sheaf](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/ContinuousMap.html#ContinuousMap.isSheaf_vTopology_yonedaPresheaf) for locally spectral, generalizing spaces and maps.
- **Quotient sheaves and quotient stacks on a general site**: the [quotient stack](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/GroupoidObject/Quotient.html#TauCeti.Stack.quotient) `[X/R]` has its universal property and 2-fibre product. The quotient sheaf `U/R` commutes with products and base change and has mono, epi and [fibre-product](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/QuotientSheaf/FibreProduct.html#TauCeti.CategoryTheory.quotientSheaf.pullbackMapIso) criteria. This is the generic input for D0.25–D0.26 and D4.
- **Spectral submersions and w-local spaces**: [spectral submersions](https://taucetiproject.org/docs/TauCeti/Topology/Spectral/Submersion.html#TauCeti.IsSpectralSubmersion) are the covers in the spectral descent arguments, and [w-local spaces](https://taucetiproject.org/docs/TauCeti/Topology/Spectral/WLocal/Basic.html#TauCeti.IsWLocalSpace) are the base for the w-local perfectoid spaces of D1.7.

### Roadmap coverage

**D0 is partial.** Done:
- D0.5–D0.6, D0.8–D0.9, D0.11–D0.12, D0.14, D0.22–D0.23;
- D0.24, in uniform-space form;
- D0.16's Hausdorff-quotient lemma and D0.20's flasqueness theorem;
- D0.25–D0.26 on a general site, now including the clause that `[X/R]` has [thin fibres exactly when stabilisers are trivial](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/GroupoidObject/Quotient.html#TauCeti.Stack.quotient.isThin_obj_iff).

D0.13 is supplied by PerfectoidSpaces. The tree has nothing yet for:
- D0.1;
- Hochster realization (D0.15);
- D0.19 and D0.21;
- the identification of the isomorphism-class sheaf of `[X/R]`;
- the v-site specialisations.

D0.18 has only the [comparison of maps from a quasicompact object into a filtered colimit](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Topos/Quasicompact/FilteredColimit.html#TauCeti.Topos.IsQuasicompact.exists_map_eq_of_comp_ι_app_eq).

**D1 is partial.** D1.2 is complete, and so are the topological halves of D1.7 and D1.8. None of its perfectoid statements has landed.

**D2 is partial.** It has only the general-category part of D2.2.

**D3 and D4 are untouched.**

**D5 is partial.** The component formula of D5.16 is done: the comparison of component orbits with components of the orbit space is [bijective](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/GroupAction/ConnectedComponents.html#ConnectedComponents.orbitRelQuotientMap_bijective) under total disconnectedness, and a [homeomorphism](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/GroupAction/ConnectedComponents.html#ConnectedComponents.orbitRelQuotientHomeomorph) for compact groups. D5.13 has its [Berkovich spectrum](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/TateGauge/BerkovichSpectrum.html#TauCeti.Huber.BerkovichSpectrum) and the Tate-norm bound, but not the comparison with `Spa`.

**D6 is partial.** It has only the ring-level definitions of D6.9: [seminormal rings](https://taucetiproject.org/docs/TauCeti/RingTheory/Seminormal/Basic.html#TauCeti.IsSeminormalRing), with their product and integrally-closed-domain instances, and [subintegral maps](https://taucetiproject.org/docs/TauCeti/RingTheory/RingHom/Subintegral.html#RingHom.IsSubintegral).

## The frontier

- **Subintegral lifting (D6.9)**: `subintegral_lift`, the unique extension of maps into a seminormal ring along a subintegral map, and `subintegral_bijective_of_seminormal` remain; only uniqueness of lifts into reduced rings is in the tree. No perfectoid input is needed.
- **The isomorphism-class sheaf of a quotient stack (D0.26(ii))**: it remains to identify the sheaf of isomorphism classes of `[X/R]` with the sheafification of `X/R`. This can be done on a general site.
- **The Berkovich spectrum as the Hausdorff quotient of `Spa` (D5.13)**: the homeomorphism `T2Quotient (Spa) ≃ BerkovichSpectrum` and the equivalence between continuity and Tate-norm boundedness remain.
- **Hochster realization and filtered colimits on algebraic topoi (D0.15, D0.18)**: the lattice form of Hochster duality is in the tree, but not the realisation of every spectral space as a prime spectrum. Nor are the sectionwise-colimit and cohomology comparisons of D0.18.
- **Perfectoid layers (D0.1, the perfectoid halves of D1–D2, D3–D6)**: blocked on PerfectoidSpaces' category of perfectoid spaces and its affinoid gluing, needed to specialise the v-topology to D2's sites.
