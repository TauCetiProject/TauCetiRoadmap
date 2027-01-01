<!--tauceti-status:v1 {"roadmap":"TransitiveModelsAndAbsoluteness","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c","ts":"2026-12-28T10:20:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.2: IsCardinalIn, IsRegularIn, IsStrongLimitIn, IsInaccessibleIn for a class, monotonicity, and their values in the universe","state":"partial"},{"id":"Layer 1","remaining":"the Lévy hierarchy, Σ_n-elementary maps, the absolute notions, and recursion in transitive classes satisfying ZF","state":"untouched"},{"id":"Layer 2","remaining":"class-level axiom criteria (§2.1), then V_λ, H_κ and inner models","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"§4.2: collapse of elementary subclasses, countable transitive models, coding H_(κ⁺) by relations, card H_κ = 2^\u003cκ","state":"partial"},{"id":"Layer 5","remaining":"§§5.1–5.4, and of §5.5 everything beyond the elementary chain lemma for direct limits","state":"partial"}],"readme_sha":"915ba92a88d66b9893af4a35422493063faa4b5d7c01f8bf793c2d304800e8bd","roadmap":"TransitiveModelsAndAbsoluteness","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c"}-->
# Status: TransitiveModelsAndAbsoluteness

This file documents the status of the TransitiveModelsAndAbsoluteness roadmap up until `aa5dd2c` (2026-12-28T10:20:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done except for §0.2, the relative cardinal notions. The transitive collapse of §4.1 is complete and is in the library, although earlier reports listed it as not begun. Layer 5 has only the elementary chain lemma for direct limits. Layers 1 to 3 (the Lévy hierarchy, the axioms in transitive classes, and reflection) have not started at the level of classes.

### Named results

- **Mostowski's collapsing theorem** — the collapse of a well-founded, set-like, extensional relation is an isomorphism onto membership on a transitive class ([`WellFounded.collapseRelIso`](https://taucetiproject.org/docs/TauCeti/SetTheory/ZFC/Class/Collapse.html#WellFounded.collapseRelIso)). It comes with uniqueness, preservation of rank ([`WellFounded.lift_rank_collapse`](https://taucetiproject.org/docs/TauCeti/SetTheory/ZFC/Class/Collapse.html#WellFounded.lift_rank_collapse)), and a form for structures of the language of set theory ([`WellFounded.collapseEquiv`](https://taucetiproject.org/docs/TauCeti/ModelTheory/SetTheory/Class/Collapse.html#WellFounded.collapseEquiv)).
- **Rigidity of transitive classes** — an isomorphism between two transitive classes with their membership is the identity, so the two classes are equal ([`ZFClass.IsTransitive.coe_relIso_apply`](https://taucetiproject.org/docs/TauCeti/SetTheory/ZFC/Class/Collapse.html#ZFClass.IsTransitive.coe_relIso_apply)).
- **Absoluteness of bounded formulas for transitive classes** — a `Δ₀` formula holds in a transitive class exactly when it holds in the universe at the same elements ([`ZFClass.IsTransitive.realize_val_comp`](https://taucetiproject.org/docs/TauCeti/ModelTheory/SetTheory/Class.html#ZFClass.IsTransitive.realize_val_comp)).
- **The characterization of `H_κ` for regular `κ`** — a set lies in `H_κ` exactly when it is a subset of `H_κ` with fewer than `κ` members ([`ZFSet.mem_hereditarilyLT_iff_of_isRegular`](https://taucetiproject.org/docs/TauCeti/SetTheory/ZFC/HereditarilyLT.html#ZFSet.mem_hereditarilyLT_iff_of_isRegular)). The library also proves that this fails at singular cardinals.
- **The size of `V_κ` at a regular strong limit** — for `κ` equal to `ℵ₀` or an inaccessible cardinal, `V_κ` has exactly `κ` members ([`ZFSet.card_vonNeumann_ord`](https://taucetiproject.org/docs/TauCeti/SetTheory/ZFC/VonNeumann.html#ZFSet.card_vonNeumann_ord)). Combined with [`ZFSet.hereditarilyLT_eq_vonNeumann`](https://taucetiproject.org/docs/TauCeti/SetTheory/ZFC/HereditarilyLT.html#ZFSet.hereditarilyLT_eq_vonNeumann), this gives `H_κ = V_κ` at such `κ`.

### Notable definitions and infrastructure

- **Transitive closure**: [`ZFSet.transitiveClosure`](https://taucetiproject.org/docs/TauCeti/SetTheory/ZFC/TransitiveClosure.html#ZFSet.transitiveClosure) is the least transitive superset, with its recursive equation and its rank. It is what absoluteness of recursion (§1.4) and the preservation results of §5.1 will be stated about.
- **The sets `H_κ`**: [`ZFSet.hereditarilyLT`](https://taucetiproject.org/docs/TauCeti/SetTheory/ZFC/HereditarilyLT.html#ZFSet.hereditarilyLT) gives the natural models of §2.3, the ambient sets for elementary substructures in §3.3, and the target of the coding by relations in §4.2.
- **Classes as structures**: [`ZFClass.instStructure`](https://taucetiproject.org/docs/TauCeti/ModelTheory/SetTheory/Class.html#ZFClass.instStructure) reads any formula inside a class. With the inclusion embeddings it supports every comparison between a class and the universe.

### Roadmap coverage

**Layer 0** is partial. §0.1, §0.3 and §0.4 are done, including their checks about singular cardinals and about `V_ω`. §0.2 (`IsCardinalIn`, `IsRegularIn`, `IsStrongLimitIn`, `IsInaccessibleIn`) is untouched: a search of the library found none of these predicates.

**Layer 4** is partial. §4.1 is done, including the bisimulation description of when two points have the same collapse, and its checks are in the library's examples. Of §4.2 there are only the instances saying that membership on a class is well-founded and set-like. The collapse of an elementary subclass, countable transitive models, the coding of sets by relations and `card H_κ = 2^<κ` were not found.

**Layer 5** is partial only in a narrow sense. A form of Tarski's elementary chain lemma for Mathlib's direct limits exists ([`FirstOrder.Language.DirectLimit.elementaryOf`](https://taucetiproject.org/docs/TauCeti/ModelTheory/ModelExistence/ElementaryEmbedding.html#FirstOrder.Language.DirectLimit.elementaryOf)). The rest of §5.5, and all of §§5.1–5.4, have not begun.

**Layers 1, 2 and 3** are untouched as the roadmap states them. For transitive *set* models of ZF the library does have some of this material: ∈-recursion is definable, ranks and rank slices lie in the model, and Separation, Replacement and Collection hold for definable predicates. Nothing of the kind is stated for classes, and there is no Lévy hierarchy or reflection theorem.

## The frontier

- **Relative cardinal notions (§0.2)**: the four predicates in a class, how they pass to subclasses, and their values in the universe. This is the last piece of Layer 0, it needs only §0.1, and §1.3, §2.4 and Layer 5 all use it.
- **Collapsing classes and coding `H_κ` (§4.2)**: the description of `H_(κ⁺)` as the collapses of well-founded extensional relations of size `κ`, and `card H_κ = 2^<κ`. These rest on §0.4 and §4.1, which are both in place. Countable transitive models wait on the elementary levels of §3.2.
- **The Lévy hierarchy (§§1.1–1.2)**: `Σ_n` and `Π_n` formulas, `Σ_n`-elementary maps, and the Tarski–Vaught criterion. They need only §0.1, and reflection and the embedding theory build on them.
- **Natural models (§§2.2–2.3)**: the closure properties of `V_λ` and the membership criteria for `H_κ` are now proved. What remains is the class-level axiom criteria of §2.1 that would turn them into satisfaction of ZFC minus Replacement, or minus Power Set.
- **Direct limits of transitive classes (§5.5)**: the factorization of a compatible family through the limit, well-foundedness, and the collapse to a transitive `M_∞`. The elementary chain lemma and the collapse are available. The rest needs the preservation results of §5.1.
