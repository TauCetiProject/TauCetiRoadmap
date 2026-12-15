<!--tauceti-status:v1 {"roadmap":"DiamondsAndVStacks","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760","ts":"2026-12-14T02:32:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer D0","remaining":"D0.1, Hochster realization (D0.15), topos cohomology (D0.18-D0.19, D0.21-D0.22), completion bound (D0.24), v-site stacks and quotient stacks (D0.25-D0.26)","state":"partial"},{"id":"Layer D1","remaining":"all perfectoid statements; the cohomological clauses (iii)-(vi) of the split-cover characterisation","state":"partial"},{"id":"Layer D2","state":"untouched"},{"id":"Layer D3","state":"untouched"},{"id":"Layer D4","state":"untouched"},{"id":"Layer D5","state":"untouched"},{"id":"Layer D6","state":"untouched"}],"readme_sha":"8e5e0d25e7e4cd1f1ae8230787baca1a772cfb18244c1c118650e801444018c0","roadmap":"DiamondsAndVStacks","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760"}-->
# Status: DiamondsAndVStacks

This file documents the status of the DiamondsAndVStacks roadmap up until `2255146` (2026-12-14T02:32:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of the foundations layer D0 is done. Its spectral strand covers the inverse topology, component spaces, spectral quotients, spectral submersions and their limits, and Hausdorff quotients. Its size strand now covers both cutoff cardinals and the ordinal assembly of cofiltered limits. Still open in D0 are Hochster realization, the cohomology of topoi and profinite sets, and the v-site forms of stackification and quotient stacks. D1 has only its purely topological statements, and no perfectoid content has landed in D1–D6.

### Named results

- **Scholze's spectral quotient criterion**: the quotient of a spectral space by a pro-constructible equivalence relation with generalizing projections is spectral once its topology has a basis with quasi-compact preimages. When the projection is open, it is spectral outright ([ECD] Lemmas 2.9–2.10); [`spectralSpace_quotient`](https://taucetiproject.org/docs/TauCeti/Topology/Spectral/Quotient.html#TauCeti.spectralSpace_quotient).
- **Cofiltered limits of spectral submersions**: a natural transformation between cofiltered diagrams of spectral spaces whose components are spectral submersions induces a spectral submersion on the limits ([Arc] Lemma 2.17); [`isSpectralSubmersion_limMap`](https://taucetiproject.org/docs/TauCeti/Topology/Spectral/Limits/Submersion.html#TopCat.isSpectralSubmersion_limMap).
- **The ordinal assembly of cofiltered limits**: enumerate the arrows of a cofiltered category by an ordinal and close each initial segment under the cofiltered operations. Stage `a` then has at most `max ℵ₀ |Iio a|` objects and arrows, and the limit of any diagram is the limit of its limits over the stages; [`ordinalAssemblyIsLimit`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Filtered/OrdinalAssembly.html#TauCeti.Cofiltered.ordinalAssemblyIsLimit).
- **Fargues' characterisation of split covers**: every open cover of a spectral space splits exactly when each connected component has a unique closed point; [`openCoversSplit_iff`](https://taucetiproject.org/docs/TauCeti/Topology/Spectral/WLocal.html#TauCeti.openCoversSplit_iff). This is the (i) ⇔ (ii) part of D1.2. The cohomological conditions are not yet stated.
- **Existence of cutoff cardinals**: above every cardinal there is an uncountable strong limit of uncountable cofinality, below which there are strong limits of arbitrarily large cofinality ([ECD] Lemma 4.1); [`exists_isCutoff_gt`](https://taucetiproject.org/docs/TauCeti/SetTheory/Cardinal/Cutoff.html#Cardinal.exists_isCutoff_gt).

### Notable definitions and infrastructure

- **Spectral submersions**: surjective spectral maps along which a set is open once its preimage is quasi-compact open ([`IsSpectralSubmersion`](https://taucetiproject.org/docs/TauCeti/Topology/Spectral/Submersion.html#TauCeti.IsSpectralSubmersion)). These are the covers used in the later spectral descent arguments.
- **w-local spaces**: spectral spaces whose open covers split and whose closed points form a closed set ([`IsWLocalSpace`](https://taucetiproject.org/docs/TauCeti/Topology/Spectral/WLocal.html#TauCeti.IsWLocalSpace)). Their closed points map homeomorphically onto the component space. This is the topological half of D1.7, and the w-local perfectoid spaces will be built on it.
- **Cofiltered arrow-closure subcategories**: the subcategory spanned by the closure of a set of arrows is [cofiltered](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Filtered/ArrowClosure.html#Set.isCofiltered_cofilteredArrowClosureCat) and has at most `max ℵ₀ #s` objects and arrows. This is what lets later layers reduce statements about large cofiltered limits to small stages.

### Roadmap coverage

D0 is partial. Done: D0.5–D0.6 (including [Hochster duality](https://taucetiproject.org/docs/TauCeti/Topology/Spectral/InverseTopology.html#TauCeti.spectralSpace_inverseTopology)), D0.8–D0.9, D0.11–D0.12, D0.14, the Hausdorff-quotient lemma of D0.16, the flasqueness theorem of D0.20, and D0.23 (whose predicate is `IsCutoff`). D0.13 is README-only and supplied by PerfectoidSpaces. D0.25–D0.26 only specialise constructions made for general sites, and those exist in the tree: [stackification with its universal property](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/Stackification/Universal.html#TauCeti.Stack.stackificationUniversal) and [2-fibre products](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Bicategory/Functor/TwoFiberProduct.html#TauCeti.Stack.twoFiberProduct). No quotient stack of a groupoid object was found, and the v-site statements wait on the v-site of D2.2. Not started: D0.1, Hochster realization (D0.15), the cohomology of topoi and profinite sets (D0.18–D0.19, D0.21–D0.22) and the completion bound (D0.24). D1 is partial, with only the topological statements of D1.2 and D1.7. D2 through D6 are untouched.

## The frontier

- **Hochster realization (D0.15)**: the lattice form is already there: [a spectral space is homeomorphic to the spectrum of its lattice of quasi-compact opens](https://taucetiproject.org/docs/TauCeti/Topology/Spectral/StoneDuality.html#TauCeti.LatticeSpectrum.ofPointHomeomorph). What remains is to realise every spectral space as the prime spectrum of a ring (`spectralSpace_iff_nonempty_homeomorph_primeSpectrum`). This needs no perfectoid input.
- **The full split-cover characterisation (D1.2)**: add the sheaf-theoretic conditions (iii)–(vi) of `splitCoverCharacterisation` to the existing (i) ⇔ (ii).
- **Ordinary-site cohomology (D0.18, D0.21–D0.22)**: filtered-colimit cohomology on algebraic topoi, the cohomology of limits of coherent topoi, and sheaves on profinite sets through clopens and ultrafilter stalks. A search of the tree found none of these.
- **Quotient stacks (D0.26)**: the quotient `[X/R]` of a groupoid object, with `R ≃ X ×_{[X/R]} X` and its descent description, has not appeared on any site. The v-site forms of D0.25–D0.26 also need D2.2.
- **Perfectoid layers (D0.1, D0.24, the perfectoid half of D1, and D2–D6)**: these are blocked on PerfectoidSpaces. D0.1 needs P2 (affinoid charts and their gluing), and D0.24 needs PerfectoidSpaces' `completion_cardinality_bound`, which is not in the tree.
