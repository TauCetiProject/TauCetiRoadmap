<!--tauceti-status:v1 {"roadmap":"TransitiveModelsAndAbsoluteness","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.2 relative cardinal predicates, §0.3 closure of V_λ and V_κ for inaccessible κ, §0.4 transitive closure and H_κ","state":"partial"},{"id":"Layer 1","remaining":"the Lévy hierarchy, Σ_n-elementary maps, the absolute notions, and recursion in transitive classes satisfying ZF","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"the Mostowski collapse of a set-like well-founded relation; it needs only §0.1, which is done","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"64e18882fe1ef994586c0a19df6540501c6346765792910c4dc3c108f2ae8aee","roadmap":"TransitiveModelsAndAbsoluteness","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: TransitiveModelsAndAbsoluteness

This file documents the status of the TransitiveModelsAndAbsoluteness roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** §0.1, transitive classes as structures for the language of set theory with absoluteness of bounded formulas, is complete. The rest of Layer 0 has not started. Layers 1 to 5 (the Lévy hierarchy, the axioms in transitive classes, reflection, the transitive collapse and elementary embeddings) are also untouched. The library has results of the same kind for transitive *sets*, from the Forcing work, but not the class-level statements this roadmap asks for.

### Named results

- **Absoluteness of bounded formulas for transitive classes**: a `Δ₀` formula holds in a transitive class, with the membership it inherits, exactly when it holds in the universe at the same elements ([`ZFClass.IsTransitive.realize_val_comp`](https://taucetiproject.org/docs/TauCeti/ModelTheory/SetTheory/Class.html#ZFClass.IsTransitive.realize_val_comp)).
- **Absoluteness between nested classes**: for transitive `C` included in a class `D`, a `Δ₀` formula has the same truth value in `C` and in `D` ([`ZFClass.IsTransitive.realize_inclusion_comp`](https://taucetiproject.org/docs/TauCeti/ModelTheory/SetTheory/Class.html#ZFClass.IsTransitive.realize_inclusion_comp)).
- **Extensionality and Foundation in classes**: every transitive class satisfies Extensionality ([`ZFClass.IsTransitive.realize_extensionality`](https://taucetiproject.org/docs/TauCeti/ModelTheory/SetTheory/Class.html#ZFClass.IsTransitive.realize_extensionality)), and every class satisfies Foundation, because membership is well-founded ([`ZFClass.realize_foundation`](https://taucetiproject.org/docs/TauCeti/ModelTheory/SetTheory/Class.html#ZFClass.realize_foundation)).

### Notable definitions and infrastructure

- **Transitive classes**: [`ZFClass.IsTransitive`](https://taucetiproject.org/docs/TauCeti/SetTheory/ZFC/Class/Transitive.html#ZFClass.IsTransitive) is closed under arbitrary unions and intersections. It agrees with transitivity of sets on the class of members of a set, and it covers proper classes such as the class of all ordinals ([`ZFClass.isTransitive_setOf_isOrdinal`](https://taucetiproject.org/docs/TauCeti/SetTheory/ZFC/Class/Transitive.html#ZFClass.isTransitive_setOf_isOrdinal)).
- **Classes as structures**: [`ZFClass.instStructure`](https://taucetiproject.org/docs/TauCeti/ModelTheory/SetTheory/Class.html#ZFClass.instStructure) lets any formula be read inside a class. Inclusion embeddings into the universe and into larger classes ([`ZFClass.inclusion`](https://taucetiproject.org/docs/TauCeti/ModelTheory/SetTheory/Class.html#ZFClass.inclusion)) are what every later comparison between a class and the universe, or between two classes, will use.
- **Sets and classes agree**: [`ZFSet.coeClassEquiv`](https://taucetiproject.org/docs/TauCeti/ModelTheory/SetTheory/Class.html#ZFSet.coeClassEquiv) identifies the existing structure on a set `M` with the class structure on its members. Results proved for transitive sets can therefore be transported to classes.

### Roadmap coverage

Layer 0 is partial. §0.1 is done, including its check that the class of ordinals is transitive. §0.2 (cardinal, regular, strong limit and inaccessible *in a class*) is untouched. So is §0.4 (the transitive closure and `H_κ`). §0.3 is untouched apart from the exact rank of an ordered pair, which the library already has ([`ZFSet.rank_pair_eq_succ_succ_max`](https://taucetiproject.org/docs/TauCeti/SetTheory/ZFC/Rank.html#ZFSet.rank_pair_eq_succ_succ_max)). Layers 1 to 5 are untouched.

For transitive *set* models of ZF the library already has some of §1.4 and §2.1:

- ranks lie in the model ([`ZFSet.IsTransitive.toZFSet_rank_mem`](https://taucetiproject.org/docs/TauCeti/ModelTheory/SetTheory/Rank.html#ZFSet.IsTransitive.toZFSet_rank_mem));
- predicates defined by recursion on rank are definable ([`ZFSet.IsTransitive.definable_of_rank_recursion`](https://taucetiproject.org/docs/TauCeti/ModelTheory/SetTheory/Rank.html#ZFSet.IsTransitive.definable_of_rank_recursion));
- pairs, unions and selectors exist inside the model.

None of this is stated for classes, and it does not include the formula-level recursion theorem or its absoluteness between two models.

## The frontier

- **The transitive collapse (§4.1)**: the Mostowski collapse of a set-like well-founded relation, with uniqueness, the isomorphism onto its range when the relation is extensional, and rigidity of transitive classes. The roadmap makes it depend only on §0.1, so nothing now blocks it.
- **Relative cardinal notions (§0.2)**: `IsCardinalIn`, `IsRegularIn`, `IsStrongLimitIn` and `IsInaccessibleIn` for a class, which pass downward to subclasses, and their values for the universe. These are needed by §1.3, §2.4 and all of Layer 5.
- **The cumulative hierarchy (§0.3)**: closure of `V_λ`, for limit `λ`, under pairs, unions, power sets, products and function sets; the bounds on the ranks of products and function sets; and `V_κ` for inaccessible `κ`.
- **Transitive closure and `H_κ` (§0.4)**: no transitive closure of a set or `H_κ` was found in the library. They depend on §0.3.
- **The Lévy hierarchy (§1.1–1.2)**: `Σ_n` and `Π_n` formulas and `Σ_n`-elementary maps. These need only §0.1. Reflection in Layer 3 and the embedding theory in Layer 5 both build on them.
