<!--tauceti-status:v1 {"roadmap":"EndoscopicTransferAndUnitaryTraceComparison","to_sha":"73bedd1e65d124ebe1d7c604c8c39b36bbcce7d1","ts":"2026-12-12T21:15:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"crossed-module H^-1, quasi-isomorphism invariance, braided abelian structure; Tate-Nakayama for tori, stable conjugacy, endoscopic data, abelianization (1.2-1.18)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"},{"id":"Layer 13","state":"untouched"},{"id":"Layer 14","state":"untouched"},{"id":"Layer 15","state":"untouched"}],"readme_sha":"560164f7f69bdb260975b89db7f1e3bda80d227475f0712f4d6f2298b3a0b2a0","roadmap":"EndoscopicTransferAndUnitaryTraceComparison","to_sha":"73bedd1e65d124ebe1d7c604c8c39b36bbcce7d1"}-->
# Status: EndoscopicTransferAndUnitaryTraceComparison

This file documents the status of the EndoscopicTransferAndUnitaryTraceComparison roadmap up until `73bedd1` (2026-12-12T21:15:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work so far is confined to §1.1 of Layer 1. Nonabelian H¹ with its group-extension sequence is done. Crossed-module cohomology exists in degrees 0 and 1, with functoriality, the normal-subgroup comparison, and the seven-term sequence exact at every term except the H⁻¹ end. H⁻¹, quasi-isomorphism invariance and the braided abelian structure are missing. The rest of Layer 1 (§§1.2–1.18) and Layers 2–15 have not begun.

### Named results

- **The nonabelian exact sequence in degree one.** For a short exact sequence `1 → A′ → A → A″ → 1` of topological G-groups, the sequence of pointed sets from A′ᴳ to H¹(G, A″) is exact, for instance [at H¹(G, A)](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/ExactSequence.html#TauCeti.NonabelianH1.IsGroupExtension.map_eq_one_iff_mem_range_map).
- **Every fibre by twisting.** The fibres of H¹(G, A′) → H¹(G, A) are [the orbits of A″ᴳ](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/ExactSequence.html#TauCeti.NonabelianH1.IsGroupExtension.map_eq_map_iff). Twisting identifies [the fibre of H¹(G, A) → H¹(G, A″) over any lifted class](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/Fiber.html#TauCeti.NonabelianH1.IsGroupExtension.orbitRelQuotientTwistEquiv) with an orbit set of H¹ of the twisted kernel.
- **The injectivity criterion.** H¹(G, A) → H¹(G, A″) [is injective](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/Fiber.html#TauCeti.NonabelianH1.IsGroupExtension.map_injective_iff) exactly when H¹ of every twisted kernel maps to the base point.
- **Crossed-module cohomology of a normal subgroup is the cohomology of the quotient.** For `1 → T → H → Q → 1`, [H⁰(G, T → H) ≅ Qᴳ](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/CrossedModule/H0.html#TauCeti.CrossedModule.H0.mulEquivOfIsGroupExtension) as groups. [H¹(G, T → H) ≃ H¹(G, Q)](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/CrossedModule/H1.html#TauCeti.CrossedModule.H1.equivOfIsGroupExtension) when the projection has a continuous section, which is automatic for discrete Q. This is item (3) of §1.1.
- **Exactness of the crossed-module sequence.** The sequence is exact [at Hᴳ](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/CrossedModule/H0.html#TauCeti.CrossedModule.H0.ofFixedPoints_eq_one_iff), [at H⁰(G, T → H)](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/CrossedModule/H0.html#TauCeti.CrossedModule.H0.toH1_eq_one_iff), [at H¹(G, T)](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/CrossedModule/H0.html#TauCeti.CrossedModule.H0.mem_range_toH1_iff) and [at H¹(G, H)](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/CrossedModule/H1.html#TauCeti.CrossedModule.H1.ofH1_eq_one_iff). This is the seven-term sequence of item (4) with its H⁻¹ end missing.

All of these are stated for continuous cocycles of a topological group acting on topological groups. That setting contains §1.1's case of a profinite group acting on discrete groups.

### Notable definitions and infrastructure

- **Crossed-module H⁰ and H¹.** [`H0`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/CrossedModule/H0.html#TauCeti.CrossedModule.H0) is a group, the [0-cocycles](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/CrossedModule/H0.html#TauCeti.CrossedModule.ZeroCocycle) modulo coboundaries. [`H1`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/CrossedModule/H1.html#TauCeti.CrossedModule.H1) is a pointed set, the [1-cocycles](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/CrossedModule/H1.html#TauCeti.CrossedModule.OneCocycle) modulo twists and gauges. Both reduce to the classical groups when the source is trivial, as item (1) requires.
- **Functoriality along compatible pairs.** [`H1.map`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/CrossedModule/Functoriality.html#TauCeti.CrossedModule.H1.map) and its H⁰ counterpart pull back along a continuous homomorphism of groups and push forward along a morphism of crossed modules, compatibly with the exact sequence. These maps are what quasi-isomorphism invariance will be stated about.
- **Group extensions of topological G-groups.** [`IsGroupExtension`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/ExactSequence.html#TauCeti.NonabelianH1.IsGroupExtension) is the hypothesis shared by the nonabelian sequence and the normal-subgroup comparison.

### Roadmap coverage

Layer 1 is partial, and all of its progress is in §1.1. Done there:

- nonabelian H¹, twisting, and the normal-subgroup sequence with its fibres;
- crossed-module H⁰ and H¹ with functoriality;
- items (1) and (3);
- most of item (4).

Still missing from §1.1:

- H⁻¹ and exactness at the start of the sequence;
- item (2), quasi-isomorphism invariance;
- item (5), the abelian structure for braided crossed modules;
- inflation and restriction stated for crossed-module coefficients.

Nothing has landed for §§1.2–1.18: Tate–Nakayama for tori, stable conjugacy, endoscopic data, abelianized cohomology and Kottwitz's map, which a tree search confirms. Layers 2–15 are untouched: orbital integrals and transfer factors, Hitchin geometry, the fundamental lemma, the unitary and Igusa trace comparisons, trace parameters, local towers and normalization.

## The frontier

- **H⁻¹ and the start of the seven-term sequence (§1.1).** Define H⁻¹ as the G-fixed points of ker ∂, together with its map to Tᴳ, and prove exactness at H⁻¹ and Tᴳ. Every later term is already exact.
- **Quasi-isomorphism invariance (§1.1, item 2).** A morphism that is an isomorphism on ker ∂ and on coker ∂ should induce bijections on H⁻¹, H⁰ and H¹. The kernel and cokernel maps of a morphism and the induced maps on H⁰ and H¹ exist. What remains is the comparison argument through the exact sequence.
- **The braided abelian structure (§1.1, item 5).** Show that H⁰ and H¹ of a symmetric braided crossed module such as `[G_sc → G]` are abelian groups. Layer 1's abelianization sections (§1.5 onward) depend on this.
- **Tate–Nakayama for tori (§1.2).** The README treats this as a specialization of ClassFieldTheory's Tate–Nakayama for a free lattice, applied to the local and global class formations. It waits on those layers.
- **Stable conjugacy (§1.3).** This covers rational, geometric and stable conjugacy of semisimple elements, with the stable centralizer. It needs the structure theory of ReductiveGroups Layers 4–8.
