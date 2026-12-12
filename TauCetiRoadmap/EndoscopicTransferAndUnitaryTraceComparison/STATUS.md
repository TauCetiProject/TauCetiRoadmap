<!--tauceti-status:v1 {"roadmap":"EndoscopicTransferAndUnitaryTraceComparison","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"crossed-module H^-1, H^0, H^1 and the seven-term sequence; Tate-Nakayama for tori; stable conjugacy; endoscopic data; abelianization (1.2-1.18)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"},{"id":"Layer 13","state":"untouched"},{"id":"Layer 14","state":"untouched"},{"id":"Layer 15","state":"untouched"}],"readme_sha":"e4282b226d09d1e7d2b572b77b6a8f3a811a92428d18db6479f8ee7d34f2776d","roadmap":"EndoscopicTransferAndUnitaryTraceComparison","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: EndoscopicTransferAndUnitaryTraceComparison

This file documents the status of the EndoscopicTransferAndUnitaryTraceComparison roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the opening of Layer 1 has begun. The nonabelian H¹ part of §1.1 is in place: the exact sequence of a group extension, with its fibres described as orbits and, by twisting, over every class. Cohomology with coefficients in a crossed module, the rest of Layer 1, and Layers 2–15 (transfer, the fundamental lemma, the unitary and Igusa trace comparisons, trace parameters, and tower cohomology) have not been started.

### Named results

- **The nonabelian exact sequence in degree one** — for a short exact sequence `1 → A′ → A → A″ → 1` of topological G-groups, the sequence of pointed sets `A′ᴳ → Aᴳ → A″ᴳ → H¹(G, A′) → H¹(G, A) → H¹(G, A″)` is exact, for instance [at H¹(G, A)](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/ExactSequence.html#TauCeti.NonabelianH1.IsGroupExtension.map_eq_one_iff_mem_range_map) and [at H¹(G, A′)](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/ExactSequence.html#TauCeti.NonabelianH1.IsGroupExtension.map_eq_one_iff_mem_range_connecting).
- **Fibres of H¹(G, A′) → H¹(G, A) as orbits** — A″ᴳ acts on H¹(G, A′), two classes have the same image exactly when they lie in one orbit ([`map_eq_map_iff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/ExactSequence.html#TauCeti.NonabelianH1.IsGroupExtension.map_eq_map_iff)), and the orbit set is [in bijection with the neutral fibre](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/ExactSequence.html#TauCeti.NonabelianH1.IsGroupExtension.orbitRelQuotientEquiv) of H¹(G, A) → H¹(G, A″).
- **Every fibre by twisting** — twisting by a cocycle c of A [preserves the short exact sequence](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/Fiber.html#TauCeti.NonabelianH1.IsGroupExtension.twist), and the [fibre of H¹(G, A) → H¹(G, A″) over the class of p∘c](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/Fiber.html#TauCeti.NonabelianH1.IsGroupExtension.orbitRelQuotientTwistEquiv) is the orbit set of H¹ of the twisted kernel.
- **The injectivity criterion** — H¹(G, A) → H¹(G, A″) is [injective](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/Fiber.html#TauCeti.NonabelianH1.IsGroupExtension.map_injective_iff) exactly when, for every cocycle c of A, H¹ of the twisted kernel maps to the base point.

These are stated for continuous cocycles of a topological group acting on topological groups, which contains §1.1's case of a profinite group acting continuously on discrete groups.

### Notable definitions and infrastructure

- **Group extensions of topological G-groups** — [`IsGroupExtension`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/ExactSequence.html#TauCeti.NonabelianH1.IsGroupExtension) packages equivariant maps `i` and `p` with `i` an embedding, `p` surjective and image equal to kernel. It is the hypothesis every result above takes.
- **The connecting map** — [`connecting`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/ExactSequence.html#TauCeti.NonabelianH1.IsGroupExtension.connecting) sends a fixed point of A″, lifted to b in A, to the class of `g ↦ b⁻¹ · g•b`. The same lifting defines the action of A″ᴳ on H¹(G, A′).
- **The twisted kernel** — [`Twist.ker`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/Twist.html#TauCeti.NonabelianH1.Twist.ker), the kernel of the induced map of twists, is [identified with A′](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/Fiber.html#TauCeti.NonabelianH1.IsGroupExtension.twistKerEquiv) carrying the twisted action. This lets the neutral-fibre theorem be reused over any base class.

### Roadmap coverage

Layer 1 is partial. In §1.1, the nonabelian H¹ items are done: the twisting bijection is used from existing Tau Ceti infrastructure, and the normal-subgroup exact sequence with its orbit and twisted-fibre descriptions is proved. Nothing has landed for the crossed-module groups H⁻¹, H⁰, H¹, their functoriality and seven-term sequence, the braided abelian structure, or inflation and restriction. Nothing has landed for §§1.2–1.18 either: Tate–Nakayama for tori, local torus reciprocity, stable conjugacy, endoscopic data, abelianized cohomology, Kottwitz's map and the matching of classes. Layers 2–15 are untouched.

## The frontier

- **Crossed-module cohomology (§1.1)** — define H⁻¹, H⁰, H¹ of a Γ-equivariant crossed module and prove functoriality, invariance under maps that are isomorphisms on kernel and cokernel, and the seven-term sequence. The group-extension sequence now in place is the case of a normal subgroup. The README draws on SchemeAndStackFoundations §1.24 and ProfiniteCohomology Layer 10.
- **The braided abelian structure (§1.1)** — show that H⁰ and H¹ of a symmetric braided crossed module such as `[G_sc → G]` are abelian groups, compatibly with the exact sequence. Layer 1's abelianization sections (§1.5 onward) depend on this.
- **Tate–Nakayama for tori (§1.2)** — by the README, this is a specialization of ClassFieldTheory's Tate–Nakayama for a free lattice, applied to the local and global class formations. Its progress depends on those ClassFieldTheory layers.
- **Stable conjugacy (§1.3)** — rational, geometric and stable conjugacy of semisimple elements, with rational classes in a stable class measured by an H¹ kernel. It needs the structure and isogeny theory of ReductiveGroups Layers 4–8, together with the nonabelian H¹ now available.
