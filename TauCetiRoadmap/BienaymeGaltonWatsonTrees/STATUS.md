<!--tauceti-status:v1 {"roadmap":"BienaymeGaltonWatsonTrees","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3","ts":"2026-12-23T07:35:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"in 1.4: the ultrametric, continuity of rootDegree and child, measurability of vertexCount, density of finite trees","state":"partial"},{"id":"Layer 2","remaining":"2.3: the equivalence between plane trees and Dyck words","state":"partial"},{"id":"Layer 3","remaining":"3.5: the weighted Kemperman formula for rotation-invariant functionals of the word","state":"partial"},{"id":"Layer 4","remaining":"n^(-3/2) asymptotics of P(|T| = n) (4.5); occupation frequencies and the conditioned prefix limit (4.7)","state":"partial"},{"id":"Layer 5","remaining":"5.1 grafting form, unique ray, E Z_k(T*); Kesten's theorem (5.3); size-conditioned local limit (5.4); ratio limit (5.5)","state":"partial"}],"readme_sha":"013036f9ad5adf56f939bc3f8bbe25175acc6fcc9a058a0ff419d0d149f09b9a","roadmap":"BienaymeGaltonWatsonTrees","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3"}-->
# Status: BienaymeGaltonWatsonTrees

This file documents the status of the BienaymeGaltonWatsonTrees roadmap up until `acc4df3` (2026-12-23T07:35:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The BGW law is fully in place: Layer 3 lacks only the rotation-weighted Kemperman formula. Layers 1 and 2 lack only the Dyck-word bijection and some topology. Layer 4 has everything except the n^(−3/2) asymptotics and the occupation frequencies. Layer 5 has Kesten's tree and both convergence criteria, but none of its limit theorems.

### Named results

- **Neveu's characterisation of the BGW law**: a measure on locally finite plane trees has the branching property for a probability offspring law ν exactly when it is the BGW law of ν ([`isBGW_iff_eq_bgwLaw`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/BranchingProperty.html#MeasureTheory.Measure.isBGW_iff_eq_bgwLaw)). Its generation form is proved too.
- **The depth-first word of a BGW tree**: the word has the law of an independent offspring sequence stopped when the walk with steps ξ − 1 first reaches −1, and similarly for forests at −r ([`bgwLaw_degrees_mem`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Forest.html#MeasureTheory.Measure.bgwLaw_degrees_mem)). Kemperman's formula n·P(|T| = n) = ν^{*n}{n − 1} follows from it ([`natCast_mul_bgwLaw_vertexCount`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/VertexCount.html#MeasureTheory.Measure.natCast_mul_bgwLaw_vertexCount)).
- **The critical tilt**: when w₀ > 0, some w_k > 0 with k ≥ 2, and the means of the tilted laws reach 1, exactly one tilt is critical (Janson, Theorem 7.1 (i); [`existsUnique_mem_Ioc_offspringMean_tiltedLaw_eq_one`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/TiltedLaw/Critical.html#TauCeti.Probability.existsUnique_mem_Ioc_offspringMean_tiltedLaw_eq_one)).
- **Janson's fringe identity**: the expected number of fringe subtrees equal to s in the tree conditioned to have n vertices is n·P(S_{n−k} = n − k)·P(T = s)/P(S_n = n − 1), with no moment assumption ([`lintegral_fringeCount`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/FringeSubtree.html#MeasureTheory.Measure.lintegral_fringeCount)).
- **The Abraham–Delmas grafting criterion**: let the limit law be carried by trees with at most one ray. Then convergence in distribution is equivalent to convergence of the masses of the finite trees and of the graft sets T(t, x) ([`tendsto_integral_iff_graftSet`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/WeakConvergence.html#TauCeti.tendsto_integral_iff_graftSet)).

### Notable definitions and infrastructure

- **The BGW law** ([`bgwLaw`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Tree.html#MeasureTheory.Measure.bgwLaw)) is the image of an independent offspring field under pruning. Its generation sizes are [the BGW process](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/GenerationSize.html#MeasureTheory.Measure.isGaltonWatson_generationSize) of PopulationDynamics, so that roadmap's extinction theory applies to the tree unchanged.
- **The size-conditioned law** ([`map_toLocallyFinite_sizeConditionedLaw`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/ConditionedTree.html#MeasureTheory.Measure.map_toLocallyFinite_sizeConditionedLaw)) is now identified with the BGW law conditioned on {|T| = n}. The Vervaat representation writes it as a rotation of conditioned offspring numbers, as the fringe identity and 5.4 need.
- **Kesten's tree** ([`kestenLaw`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/KestenTree.html#MeasureTheory.Measure.kestenLaw)) is built from a spine and an independent offspring field. Its truncations carry the size-biasing factor Z_h(t)·m^(−h), which is the limit that Kesten's theorem must reach.

### Roadmap coverage

- **Layer 1** is partial. 1.1–1.3 are done. In 1.4, truncation and generation size are now locally constant, but four things are missing: AD's ultrametric, the continuity of `rootDegree` and `child`, the measurability of `vertexCount` and the density of the finite trees.
- **Layer 2** is partial. 2.1, 2.2 and 2.4–2.6 are done. 2.3 now has:
  - the address-valued walk, with first visits at 2i − H_i;
  - the common-ancestor minimum and the contour–height bound;
  - a [contour function](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/InterpolatedContour.html#TauCeti.PlaneTree.contourFunction).

  Only the equivalence with Dyck words is missing.
- **Layer 3** is partial: 3.1–3.4 and both of Kemperman's formulas are done, but the rotation-weighted form of 3.5 is missing.
- **Layer 4** is partial. 4.1–4.4 and 4.6 are done. 4.5 (the n^(−3/2) asymptotics) and 4.7 (occupation frequencies) have not begun.
- **Layer 5** is partial. 5.2 is done. 5.1 has Kesten's law, its size-biasing formula (with the spine marked too), almost-sure infiniteness and the geometric left–right split. The rest of 5.1 (see the frontier) and 5.3–5.5 are missing.

## The frontier

- **Kesten's theorem (5.3)**: the ingredients are in place:
  - the truncation law given survival ([`cond_generationSize_ne_zero_bgwLaw_truncate`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/SubtreeIndependence.html#MeasureTheory.Measure.cond_generationSize_ne_zero_bgwLaw_truncate));
  - the survival ratio q_{n−h}/q_n → m^(−h);
  - Kesten's size-biasing formula;
  - the truncation criterion.

  They remain to be combined, for critical and subcritical laws.
- **The rest of Kesten's tree (5.1)**: the grafting form P(T* ∈ T(t, x)) = m^(−|x|)·P(T ∈ T(t, x)), the uniqueness of the infinite line of descent when m ≤ 1, E Z_k(T*) = 1 + kσ², and the spine decomposition for general ν. The finite-variance route of 5.4 needs the grafting form.
- **The size asymptotics (4.5)**: n^(3/2)·P(|T| = n) → d/√(2πσ²) along n ≡ 1 (mod d). The route uses Kemperman's formula, the span condition and LocalLimitTheorems 1.4–1.5.
- **Occupation frequencies (4.7)**: the triangular local limit theorem, the subexponential lower bound and the convergence of the first conditioned offspring numbers. They give the variance-free route to 5.4, and then 5.5.
- **Remaining codings and topology**: the bijection between plane trees and Dyck words (2.3), the weighted Kemperman formula (3.5), and the loose ends of 1.4.
