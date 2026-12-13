<!--tauceti-status:v1 {"roadmap":"DiamondsAndVStacks","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer D0","remaining":"D0.1, ordinal assembly (D0.14), Hochster realization, cohomology of topoi and profinite sets, completion bound, stackification and quotient stacks","state":"partial"},{"id":"Layer D1","remaining":"all perfectoid statements; the cohomological clauses (iii)-(vi) of the split-cover characterisation","state":"partial"},{"id":"Layer D2","state":"untouched"},{"id":"Layer D3","state":"untouched"},{"id":"Layer D4","state":"untouched"},{"id":"Layer D5","state":"untouched"},{"id":"Layer D6","state":"untouched"}],"readme_sha":"8e5e0d25e7e4cd1f1ae8230787baca1a772cfb18244c1c118650e801444018c0","roadmap":"DiamondsAndVStacks","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: DiamondsAndVStacks

This file documents the status of the DiamondsAndVStacks roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of the spectral strand of the foundations layer D0 is done: inverse topology, component spaces, spectral quotients, spectral submersions and their limits, and Hausdorff quotients. Cutoff cardinals and flasque constant sheaves are also done. Hochster realization, the ordinal assembly of cofiltered limits, the cohomology of topoi and profinite sets, and the stack strand are still open. D1 has only its purely topological statements. No perfectoid content has landed in D1–D6.

### Named results

- **Scholze's spectral quotient criterion**: the quotient of a spectral space by a pro-constructible equivalence relation with generalizing projections is spectral once its topology has a basis with quasi-compact preimages, and it is spectral outright when the projection is open ([ECD] Lemmas 2.9–2.10); [`spectralSpace_quotient`](https://taucetiproject.org/docs/TauCeti/Topology/Spectral/Quotient.html#TauCeti.spectralSpace_quotient).
- **Cofiltered limits of spectral submersions**: a natural transformation between cofiltered diagrams of spectral spaces whose components are spectral submersions induces a spectral submersion on the limits ([Arc] Lemma 2.17); [`isSpectralSubmersion_limMap`](https://taucetiproject.org/docs/TauCeti/Topology/Spectral/Limits/Submersion.html#TopCat.isSpectralSubmersion_limMap).
- **Fargues' characterisation of split covers**: every open cover of a spectral space splits exactly when each connected component has a unique closed point; [`openCoversSplit_iff`](https://taucetiproject.org/docs/TauCeti/Topology/Spectral/WLocal.html#TauCeti.openCoversSplit_iff). This is the (i) ⇔ (ii) part of D1.2. The cohomological conditions are not yet stated.
- **Existence of cutoff cardinals**: above every cardinal there is an uncountable strong limit of uncountable cofinality, below which there are strong limits of arbitrarily large cofinality ([ECD] Lemma 4.1); [`exists_isCutoff_gt`](https://taucetiproject.org/docs/TauCeti/SetTheory/Cardinal/Cutoff.html#Cardinal.exists_isCutoff_gt).
- **Hochster duality**: the inverse topology of a spectral space is spectral and reverses specialization, and taking it twice gives back the original topology; [`spectralSpace_inverseTopology`](https://taucetiproject.org/docs/TauCeti/Topology/Spectral/InverseTopology.html#TauCeti.spectralSpace_inverseTopology).

### Notable definitions and infrastructure

- **Spectral submersions**: surjective spectral maps along which a set is open once its preimage is quasi-compact open ([`IsSpectralSubmersion`](https://taucetiproject.org/docs/TauCeti/Topology/Spectral/Submersion.html#TauCeti.IsSpectralSubmersion)). By the [constructible criterion](https://taucetiproject.org/docs/TauCeti/Topology/Spectral/Submersion.html#TauCeti.isSpectralSubmersion_iff_isClopen_constructibleTopology) it is enough to test constructible sets. This is the notion of cover that later spectral descent arguments use.
- **w-local spaces**: spectral spaces whose open covers split and whose closed points form a closed set ([`IsWLocalSpace`](https://taucetiproject.org/docs/TauCeti/Topology/Spectral/WLocal.html#TauCeti.IsWLocalSpace)). Their closed points [map homeomorphically onto the component space](https://taucetiproject.org/docs/TauCeti/Topology/Spectral/WLocal.html#TauCeti.IsWLocalSpace.isHomeomorph_connectedComponentsMk). This is the topological half of D1.7, and the w-local perfectoid spaces will be built on it.
- **Locally pro-constructible subsets**: the local form of pro-constructibility. It lets the quotient lemmas be stated without global quasi-compactness, and it makes the projections spectral ([`IsLocallyProConstructible.isLocallySpectralSpace`](https://taucetiproject.org/docs/TauCeti/Topology/Spectral/LocallyProConstructible.html#TauCeti.IsLocallyProConstructible.isLocallySpectralSpace)).

### Roadmap coverage

D0 is partial. Done: D0.5–D0.6, D0.8–D0.9, D0.11–D0.12, the Hausdorff-quotient lemma of D0.16 ([`t2Space_quotient_of_isClosed`](https://taucetiproject.org/docs/TauCeti/Topology/Separation/Quotient.html#Setoid.t2Space_quotient_of_isClosed)), the flasqueness theorem of D0.20 ([`isFlasque_constantSheaf`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Flasque/ConstantSheaf.html#TauCeti.Topology.isFlasque_constantSheaf)), and D0.23, whose predicate is named `IsCutoff` rather than the suggested `IsCutoffCardinal`. D0.14 is partial: the countable case (an initial tower in a countable cofiltered category) and the cardinal bound on cofiltered arrow closures are proved, but the ordinal assembly and its limit comparison are not. Not started: D0.1, Hochster realization (D0.15), the cohomology of topoi and profinite sets (D0.18–D0.19, D0.21–D0.22), the completion bound (D0.24), and stackification and quotient stacks (D0.25–D0.26). D0.13 is README-only and supplied by PerfectoidSpaces. D1 is partial: only the topological statements of D1.2 and D1.7 are there. D2 through D6 are untouched.

## The frontier

- **Ordinal assembly of cofiltered limits (D0.14)**: what remains is `Cofiltered.ordinalAssembly` with its stagewise cardinal bound, and `ordinalAssemblyIsLimit`, which identifies the limit over `I` with the ordinal limit of the stage limits. The countable tower and the arrow-closure bound are in place.
- **Hochster realization (D0.15)**: prove `spectralSpace_iff_nonempty_homeomorph_primeSpectrum`, that every spectral space is the spectrum of a ring. It needs no perfectoid input.
- **The full split-cover characterisation (D1.2)**: add the sheaf-theoretic conditions (iii)–(vi) of `splitCoverCharacterisation` to the existing (i) ⇔ (ii).
- **Ordinary-site cohomology (D0.18–D0.19, D0.21–D0.22)**: filtered-colimit cohomology, the Čech and Leray comparisons, cohomology of limits of coherent topoi, and sheaves on profinite sets. None of it has begun.
- **Perfectoid layers (D0.1, the perfectoid half of D1, and D2–D6)**: these are blocked on PerfectoidSpaces, starting with P2 (affinoid charts and their gluing) for D0.1.
