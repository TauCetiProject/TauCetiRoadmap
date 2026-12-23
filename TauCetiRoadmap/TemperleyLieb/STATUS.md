<!--tauceti-status:v1 {"roadmap":"TemperleyLieb","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e","ts":"2026-12-22T14:26:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"full faithfulness of the comparison from CircleCentralSelfDualityCat (TLDiagCat.lift); Brauer comparison intertwining composition and loop counts","state":"partial"},{"id":"Layer 3","remaining":"TLCat.lift from a self-duality, sphericality and quantum dimension, braidings and ribbon twist, evaluation representation, general mono/epi criterion","state":"partial"},{"id":"Layer 4","remaining":"trace invariance under star, the trace pairing and its invariance, augmentation as the identity coefficient","state":"partial"},{"id":"Layer 5","remaining":"the Gram determinant formula and its link to the trace pairing, semisimplicity, nondegeneracy, faithfulness of the evaluation representation","state":"partial"},{"id":"Layer 6","remaining":"the Morrison coefficient formula, tensor absorption, the negligible ideal, §6.7 and Goodman–Wenzl","state":"partial"},{"id":"Layer 7","remaining":"MonoidalLinear lifts to Mat_ and Karoubi, ideal extension, ribbon descent, the abelian bridge, generic classification, root-of-unity quotient","state":"partial"},{"id":"Layer 8","remaining":"monoidal extension along Mat_ and Karoubi, comodule targets, the parity twist, and the functors into Rep(SL₂) and Rep(GL₂)","state":"untouched"}],"readme_sha":"6c074a9a1deb94edf6b8543b85906fe1e4f13005a0297d7125bc117ef123d403","roadmap":"TemperleyLieb","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e"}-->
# Status: TemperleyLieb

This file documents the status of the TemperleyLieb roadmap up until `205ff03` (2026-12-22T14:26:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0 and 1 are done. The presentation theorem and the existence and uniqueness of the Markov trace hold over every commutative ring and at every `δ`, and both Temperley–Lieb categories are now pivotal. Layers 2 to 7 are all partial. The gaps are the universal property of the diagram category, sphericality and braidings, the Gram determinants and semisimplicity, and the Temperley–Lieb content of the fusion quotient. Layer 8, the classical case `δ = ±2`, has not begun.

### Named results

- **The presentation theorem** — the presented Temperley–Lieb algebra on `n` strands is isomorphic to the diagram algebra, by the map sending each generator to its diagram ([`presentedTLEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Category/Presentation.html#TauCeti.TemperleyLieb.presentedTLEquiv)). As a consequence, the presented algebra is [free of rank `catalan n`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Category/Presentation.html#TauCeti.TemperleyLieb.finrank_eq_catalan).
- **Existence and uniqueness of the Markov trace** — at every `δ` the presented tower carries exactly one unnormalized Markov trace ([`existsUnique_isMarkovTrace`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/MarkovTrace.html#TauCeti.TemperleyLieb.existsUnique_isMarkovTrace)). It is realized diagrammatically by closing strands ([`isMarkovTrace_trace_comp_toTLAlg`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Category/MarkovTrace.html#TauCeti.TemperleyLieb.isMarkovTrace_trace_comp_toTLAlg)).
- **Existence and uniqueness of the Jones–Wenzl projection** — once `[1], …, [n]` are units, exactly one element on `n` strands is idempotent, has augmentation `1` and is killed by every generator ([`existsUnique_jonesWenzl`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/JonesWenzl.html#TauCeti.TemperleyLieb.existsUnique_jonesWenzl)).
- **Pivotality of the Temperley–Lieb categories** — the right dual of a diagram is its half-turn, so the identities `X ⟶ Xᘁᘁ` form a pivotal structure on the diagram category and on `TL(R, δ)` ([`TLDiagCat.diagram_rightAdjointMate`](https://taucetiproject.org/docs/TauCeti/Combinatorics/PlanarMatching/Pivotal.html#TauCeti.TLDiagCat.diagram_rightAdjointMate), [`TLCat.instPivotalCategory`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Category/Pivotal.html#TauCeti.TLCat.instPivotalCategory)).
- **Associativity of diagram composition** — gluing diagrams is associative, with the circles closed in the middle counted. The hard theorem of Layer 2 ([`TLDiagram.comp_assoc`](https://taucetiproject.org/docs/TauCeti/Combinatorics/PlanarMatching/Associativity.html#TauCeti.TLDiagram.comp_assoc)).

### Notable definitions and infrastructure

- **The linear category `TL(R, δ)`** — [`TLCat`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Category.html#TauCeti.TLCat) is monoidal, rigid, dagger and pivotal, with hom-modules free on planar matchings. Its [linearization universal property](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Category.html#TauCeti.TLCat.liftDiag) reduces §3.1a to the universal property of the diagram category.
- **The Temperley–Lieb cellular basis** — [`TLAlg.cellularBasis`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Category/Cellular.html#TauCeti.TLAlg.cellularBasis) has the through-strand counts as cells and half-diagram pairs as basis vectors. Its cell modules have rank `halfCount n k`, and its [Gram matrix](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Category/Cellular.html#TauCeti.TLAlg.gramMatrix_cellularBasis) is the cell form of half-diagrams. It is what the Gram determinant formula starts from.
- **The conditional expectation** — [`TLAlg.condExp`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Category/Trace.html#TauCeti.TLAlg.condExp) closes the last strand and is a bimodule map over the smaller algebra. It now computes the [partial trace of a Jones–Wenzl projection](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Category/JonesWenzl.html#TauCeti.TemperleyLieb.condExp_toTLAlg_jonesWenzl).

### Roadmap coverage

**Layers 0 and 1 are done.**

- **Layer 2** has the diagram category, its monoidal and rigid structure, the through-strand factorization and the necessity half of §2.6. The comparison functor from the circle-central self-duality category is not yet known to be full and faithful. The [Brauer comparison](https://taucetiproject.org/docs/TauCeti/Combinatorics/Brauer/Planar.html#TauCeti.TLDiagram.toBrauerDiagram) is injective onto the planar Brauer diagrams, but it has not been shown to intertwine composition and loop counts.
- **Layer 3** has the category and its basis, the reflections, corner-dragging, the dagger, the pivotal structure and the mono/epi facts for cups, caps and the circle. It lacks the self-duality universal property, sphericality and the quantum dimension, the braidings, the evaluation representation and the general mono/epi criterion.
- **Layer 4** lacks three things: invariance of the trace under the star, the trace pairing, and the augmentation as the identity coefficient.
- **Layer 5** has the general cellular theory and the Temperley–Lieb cell structure of §5.2. The Gram determinant formula, semisimplicity, nondegeneracy and faithfulness are all still open.
- **Layer 6** has the projections, both recursions, the quantum dimension, the partial trace and the specialization lemma.
- **Layer 7** has envelopes, tensor-ideal quotients and the descent of rigid, braided, pivotal and spherical structure, but none of its Temperley–Lieb content.
- **Layer 8** is untouched.

## The frontier

- **Sphericality and the quantum dimension of `TL(R, δ)`** — what remains is the closure computation showing the pivotal structure is spherical, with `quantumDim (of n) = δⁿ`.
- **The Gram determinant formula** — the Gram matrix of each cell is now explicit. What remains is the universal polynomial `P_(n,k)`, the identification of `det G_(n,k)` with its value at `δ`, and the link to the trace pairing. Semisimplicity and nondegeneracy follow from these.
- **Finishing Layer 4** — `tr̂(star x) = tr̂(x)`, the pairing `⟨x, y⟩ = tr̂(star x · y)` with its symmetry and invariance, and the augmentation as the identity coefficient.
- **The universal property of `TLDiagCat`** — the comparison functor still has to be shown full and faithful. This yields `TLDiagCat.lift` and, through `liftDiag`, §3.1a, which the evaluation representation and Layer 8 need.
- **The rest of Layer 6** — Morrison's coefficient formula, the tensor forms of absorption, the negligible ideal, §6.7 and the Goodman–Wenzl theorem.
