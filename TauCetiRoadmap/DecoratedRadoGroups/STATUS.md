<!--tauceti-status:v1 {"roadmap":"DecoratedRadoGroups","to_sha":"017645e1e702a05c75900a92601120c608b8fde3","ts":"2026-12-26T21:52:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the relational encoding (2.1), Rado as an extension pair (2.2), uniqueness and homogeneity (2.3), and Remark 2.7 exists_labelTwo_ne_labelOne","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"cf007e9e6ba7d0f9af16493d28d899d632fcbfcb6e740705c8340bb00613ffd3","roadmap":"DecoratedRadoGroups","to_sha":"017645e1e702a05c75900a92601120c608b8fde3"}-->
# Status: DecoratedRadoGroups

This file documents the status of the DecoratedRadoGroups roadmap up until `017645e` (2026-12-26T21:52:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done, up to its summit: weakly Rado graphs are Rado up to scaling. Layer 2 has only the first consequences of §2.4, with no relational encoding and no back-and-forth. Layers 3, 4 and 5 (random graphs, the profinite exterior square, the groups) have not begun.

### Named results

- **Weakly Rado is Rado up to scaling** — on a countable vertex set, a decorated graph realizes every request up to a unit on its outgoing labels exactly when some rescaling of it is Rado (KP Props. 2.5, 3.7, with Step 2 repaired so that incoming labels are corrected) ([`isRadoUpToScaling_iff_isWeaklyRado`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DecoratedGraph/WeaklyRado.html#TauCeti.DecoratedGraph.isRadoUpToScaling_iff_isWeaklyRado)).
- **Requests have infinitely many realizers** — in a weakly Rado graph every request is realized, up to a unit, by infinitely many vertices, and every level `n ≥ 1` is taken infinitely often ([`IsWeaklyRado.infinite_setOf_isRealizedBy`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DecoratedGraph/WeaklyRado.html#TauCeti.DecoratedGraph.IsWeaklyRado.infinite_setOf_isRealizedBy)). The Rado versions, [`IsRado.infinite_setOf_isRealizedBy`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DecoratedGraph/WeaklyRado.html#TauCeti.DecoratedGraph.IsRado.infinite_setOf_isRealizedBy) and [`IsRado.infinite_setOf_level_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DecoratedGraph/WeaklyRado.html#TauCeti.DecoratedGraph.IsRado.infinite_setOf_level_eq), are part of §2.4.
- **The reciprocity law as a parity condition** — at `ℓ = 2`, `λ(v, w) + λ(w, v)` is odd exactly when both vertices have level `1`, and scaling preserves the law because units of `ℤ/2^m` are odd ([`isReciprocity_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DecoratedGraph/Basic.html#TauCeti.DecoratedGraph.isReciprocity_iff), [`IsReciprocity.scale`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DecoratedGraph/Basic.html#TauCeti.DecoratedGraph.IsReciprocity.scale)).
- **The valuation of the prescribed label** — the label from the first infinite vertex has exact valuation `f(w) − 1` for odd `ℓ` and `f(w) − 2` at `ℓ = 2`, so it is a unit only at the initial level. This count is what §5.10 will use ([`isUnit_logLabel_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DecoratedGraph/LogLabel.html#TauCeti.DecoratedGraph.isUnit_logLabel_iff)).
- **Existence of logarithm normalizations** — at every prime the normalized analytic logarithm is an isomorphism of the principal units onto `ℤ_ℓ`, and every object of the roadmap is defined relative to one ([`LogNormalization.nonempty`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/UnitsDecomposition/Logarithm.html#TauCeti.LogNormalization.nonempty)).

### Notable definitions and infrastructure

- **Decorated graphs and their isomorphisms** ([`DecoratedGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DecoratedGraph/Basic.html#TauCeti.DecoratedGraph), [`DecoratedGraph.Iso`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DecoratedGraph/Basic.html#TauCeti.DecoratedGraph.Iso)) — the native object of Layers 1, 3 and 5. The uniqueness theorem of §2.3 and the reconstruction theorem of §5.7 will be stated in terms of these isomorphisms.
- **Extension requests** ([`Request`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DecoratedGraph/Rado.html#TauCeti.DecoratedGraph.Request)) — the data of a new vertex over a finite set, together with realization up to a unit. Requests can be restricted, extended to larger finite sets, rescaled and transported between graphs, and there are countably many over each finite set. This is the machinery that the extension-pair argument of §2.2 and the almost-sure argument of §3.2 both need.
- **Scaling and the three Rado conditions** ([`scale`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DecoratedGraph/Basic.html#TauCeti.DecoratedGraph.scale), [`IsRado`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DecoratedGraph/Rado.html#TauCeti.DecoratedGraph.IsRado), [`IsWeaklyRado`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DecoratedGraph/Rado.html#TauCeti.DecoratedGraph.IsWeaklyRado)) — the action of `∏ (ℤ/ℓ^{f(v)})ˣ` on labels with finite source, and the Rado, weakly Rado and Rado-up-to-scaling conditions, which at `ℓ = 2` include the reciprocity law. Weakly Rado groups in §5.8 are defined through them.

### Roadmap coverage

Layer 1 is done. §§1.1–1.5 are all in the tree with their checks: Rado implies the other two conditions, and a graph with a vertex into which every level-one vertex has label `0` is [not weakly Rado](https://taucetiproject.org/docs/TauCeti/Combinatorics/DecoratedGraph/Rado.html#TauCeti.DecoratedGraph.not_isWeaklyRado_of_label_eq_zero). Layer 2 is partial. From §2.4 the tree has infinite level fibres and infinitely many realizers for Rado graphs. Nothing is there for §2.1 (the relational encoding), §2.2 (Rado as an extension pair), §2.3 (uniqueness and homogeneity) or Remark 2.7 (`exists_labelTwo_ne_labelOne`). Layers 3, 4 and 5 are untouched: searches for `decoratedGraphLaw`, `ae_isRado`, a profinite exterior square, `IsFreeOnAbelianization` and `TwoNilpotentGroupOn` found nothing.

## The frontier

- **The relational encoding (§2.1)** — `language ℓ`, `DecoratedGraph.toStructure` and the bridge `nonempty_iso_iff`, which turns graph isomorphisms into equivalences of structures. It needs only §1.1.
- **Rado as an extension pair (§2.2)** — `isRado_iff_isExtensionPair` and `isExtensionPair_of_isRado`, identifying requests with one-point extensions of finite partial isomorphisms. The requests it needs are now in place, so it waits only on §2.1.
- **Uniqueness and homogeneity of countable Rado graphs (§2.3)** — `nonempty_iso_of_isRado` from Mathlib's `equiv_between_cg`, and extension of finite partial isomorphisms to automorphisms. Together with Layer 1 this is the graph half of the headline §5.9.
- **The second infinite vertex is distinguished (Remark 2.7)** — `exists_labelTwo_ne_labelOne`, obtained by requesting a vertex whose label from `v_ℓ(2)` differs from the logarithmic label. It needs only Layer 1, which is done.
- **The profinite exterior square (§4.2)** — `∧²_prof A` as a limit over open subgroups, with its universal property for continuous alternating maps. Layer 4 depends on no other layer and can start in parallel. It also needs the ProfiniteCohomology and CohomologyOfGroups inputs the README lists, which this report has not checked.
