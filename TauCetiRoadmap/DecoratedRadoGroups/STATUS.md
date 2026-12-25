<!--tauceti-status:v1 {"roadmap":"DecoratedRadoGroups","to_sha":"4cd3b42a25e85719b5cd4cc31e3d3e82a40dfc91","ts":"2026-12-23T19:49:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"reciprocity graphs (1.2), scaling (1.3), requests and the Rado conditions (1.4), and weakly Rado iff Rado up to scaling (1.5)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"444bd3be7973ea5c4e086f42d8409ac6e1ae9950f3a77cc381d51af019951afc","roadmap":"DecoratedRadoGroups","to_sha":"4cd3b42a25e85719b5cd4cc31e3d3e82a40dfc91"}-->
# Status: DecoratedRadoGroups

This file documents the status of the DecoratedRadoGroups roadmap up until `4cd3b42` (2026-12-23T19:49:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the foundation is in place: §1.1, decorated graphs and their isomorphisms, together with the `ℓ`-adic logarithm that prescribes their labels. Layer 1 is otherwise open, with no reciprocity law, scaling or Rado conditions yet. Layers 2–5 have not begun.

### Named results

- **Existence of logarithm normalizations** — at every prime `ℓ`, the normalized analytic logarithm gives an isomorphism of the principal units onto `ℤ_ℓ`. Every object of the roadmap is defined relative to such a normalization ([`LogNormalization.nonempty`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/UnitsDecomposition/Logarithm.html#TauCeti.LogNormalization.nonempty)).
- **Logarithms respect the filtrations** — every isomorphism from principal units at depth `f` to additive `ℤ_p` carries the principal-unit filtration onto the power filtration, shifted by `f` ([`MulEquiv.pow_dvd_toAdd_iff_mem_unitsPrincipal`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/PrincipalUnits.html#MulEquiv.pow_dvd_toAdd_iff_mem_unitsPrincipal)).
- **The valuation of the prescribed label** — the label `logLabel n α` from the first infinite vertex has exact valuation `n` minus the depth (`f(w) − 1` for odd `ℓ`, `f(w) − 2` at `ℓ = 2`). So it is a unit exactly at the initial level ([`cast_logLabel_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DecoratedGraph/LogLabel.html#TauCeti.DecoratedGraph.cast_logLabel_eq_zero_iff), [`isUnit_logLabel_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DecoratedGraph/LogLabel.html#TauCeti.DecoratedGraph.isUnit_logLabel_iff)). This valuation count is what §5.10 will later use.
- **Labels see the unit only modulo `q`** — two units give the same label exactly when they agree modulo `ℓ`, or modulo `4` at `ℓ = 2` ([`logLabel_eq_logLabel_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DecoratedGraph/LogLabel.html#TauCeti.DecoratedGraph.logLabel_eq_logLabel_iff)).

### Notable definitions and infrastructure

- **Decorated graphs** ([`DecoratedGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DecoratedGraph/Basic.html#TauCeti.DecoratedGraph)) — the native object of Layers 1, 3 and 5. It stores the finite vertices with their levels and units, the labels between them, and the labels out of the two infinite vertices, with the axioms of §1.1 at odd `ℓ` and at `ℓ = 2`. A [realization theorem](https://taucetiproject.org/docs/TauCeti/Combinatorics/DecoratedGraph/Basic.html#TauCeti.DecoratedGraph.exists_gen_labelOne) shows that any units and any free first labels extend to a decorated graph.
- **Isomorphisms of decorated graphs** ([`DecoratedGraph.Iso`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DecoratedGraph/Basic.html#TauCeti.DecoratedGraph.Iso)) — bijections of finite vertices that fix the infinite ones and preserve all data. They come with identity, inverse and composition, and isomorphism is an [equivalence relation](https://taucetiproject.org/docs/TauCeti/Combinatorics/DecoratedGraph/Basic.html#TauCeti.DecoratedGraph.iso_equivalence). The uniqueness theorem of §2.3 and the reconstruction theorem of §5.7 will be stated with them.
- **The logarithmic label** ([`logLabel`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DecoratedGraph/LogLabel.html#TauCeti.DecoratedGraph.logLabel)) — `log_ℓ(1 + αℓ^n) mod ℓ^n` for a fixed [logarithm normalization](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/UnitsDecomposition/Logarithm.html#TauCeti.LogNormalization). It ties the graph axioms to the cup-product relation (C4) of the groups in Layer 5.

### Roadmap coverage

Layer 1 is partial. §1.1 is done, including its checks: the label is nonzero, it has exact valuation, and at `ℓ = 2` the label from the second infinite vertex at level one is `1`. §1.2 (reciprocity graphs), §1.3 (scaling), §1.4 (requests and the Rado, weakly Rado and Rado-up-to-scaling conditions) and §1.5 (weakly Rado iff Rado up to scaling) have nothing in the tree. Layers 2 (relational encoding and back-and-forth), 3 (random decorated graphs), 4 (the profinite exterior square and groups free on their abelianization) and 5 (two-step nilpotent pro-`ℓ` groups and the headline isomorphism theorems) are untouched. Searches for `IsRado`, `IsReciprocity`, a profinite exterior square, `IsFreeOnAbelianization` and `TwoNilpotentGroupOn` found nothing. The cohomological suppliers named for Layers 4 and 5 are partly present: Tau Ceti's explicit [`H²`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/LowDegree.html#TauCeti.ContCohomology.H2) and the [`(1, 1)` cup product](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Cup/Product/Basic.html#TauCeti.ContCohomology.explicitCup11) exist.

## The frontier

- **Reciprocity graphs and scaling (§§1.2–1.3)** — the parity law `IsReciprocity` at `ℓ = 2` for distinct finite vertices, and the action `Φ.scale γ` of `∏ (ℤ/ℓ^{f(v)})^×` on labels with finite source, with `IsReciprocity.scale`. These only need §1.1, which is done.
- **Requests and the Rado conditions (§1.4)** — `Request Φ S`, realization up to a unit, and `IsRado`, `IsWeaklyRado` and `IsRadoUpToScaling`. They need §§1.2–1.3.
- **Weakly Rado is Rado up to scaling (§1.5)** — the inductive choice of realizers and scaling units, with KP's Step 2 repaired so that incoming labels are corrected. This needs §1.4, and it closes Layer 1.
- **The profinite exterior square (§4.2)** — `∧²_prof A` as a limit over open subgroups, with its universal property for continuous alternating maps. Layer 4 depends on no other layer, so it can start now in parallel. It also needs the ProfiniteCohomology and CohomologyOfGroups inputs that the README lists, which this report has not checked.
- **The relational encoding (§2.1)** — `language ℓ`, `DecoratedGraph.toStructure` and the bridge `nonempty_iso_iff` need only §1.1. The extension-pair characterization of §2.2 waits for §1.4.
