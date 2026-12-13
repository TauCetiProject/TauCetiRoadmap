<!--tauceti-status:v1 {"roadmap":"NilpotentLieHeightsAndFiltrations","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"0.2 coordinate heights, 0.3 grids and the polynomial grid lemma, 0.4 rational structures","state":"partial"},{"id":"Layer 1","remaining":"minor bounds and Cramer kernel bases (1.1-1.2) onward","state":"untouched"},{"id":"Layer 2","remaining":"lieStructureConst and bracket estimates (2.1) onward","state":"untouched"},{"id":"Layer 3","remaining":"3.2 adapted and nesting bases, 3.3 associated graded, 3.4 Rees algebras","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"e8f6808658080649ec5d023d51f4e7820c734ffc578f2bee9a0a610f1fb949da","roadmap":"NilpotentLieHeightsAndFiltrations","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: NilpotentLieHeightsAndFiltrations

This file documents the status of the NilpotentLieHeightsAndFiltrations roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two foundational sections are complete: §0.1, which converts between heights and integral forms, and §3.1, which constructs filtrations of Lie algebras and proves the lower central filtration is minimal. The rest of Layers 0 and 3 is open, and nothing has landed for Layers 1, 2 or 4–8, so none of the five headline theorems has begun.

### Named results

- **Minimality of the lower central filtration** — every ℕ-filtration whose degree-one layer is the whole Lie algebra contains the lower central filtration termwise ([`LieFiltration.lowerCentral_layer_le`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Filtration/Basic.html#TauCeti.LieFiltration.lowerCentral_layer_le); TauCeti#53194).
- **The class bound from a filtration** — a filtration with full degree-one layer and `F_{s+1} = 0` makes the Lie algebra nilpotent of class at most `s` ([`LieFiltration.lowerCentralSeries_eq_bot_of_layer_eq_bot`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Filtration/Basic.html#TauCeti.LieFiltration.lowerCentralSeries_eq_bot_of_layer_eq_bot)).
- **Height to integral form** — if `N` rationals have height at most `H` and `D` is the product of their denominators, then every `D·xᵢ` is an integer of absolute value at most `H^N` ([`Rat.exists_prod_den_mul_eq_intCast`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/Rat.html#Rat.exists_prod_den_mul_eq_intCast)). The same holds with the lcm of the denominators ([`Rat.exists_lcm_den_mul_eq_intCast`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/Rat.html#Rat.exists_lcm_den_mul_eq_intCast)).
- **The denominator bound** — the denominators of `N` rationals of height at most `H` have product at most `H^N` ([`Rat.prod_den_le_pow_card`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/Rat.html#Rat.prod_den_le_pow_card)).

### Notable definitions and infrastructure

- **The lower central filtration** ([`LieFiltration.lowerCentral`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Filtration/Basic.html#TauCeti.LieFiltration.lowerCentral)) re-indexes Mathlib's 0-based lower central series into the 1-based Green–Tao convention, with both initial layers full. This is the filtration that adapted bases in §3.2 will be built against first.
- **Operations on filtrations**: pushforward and pullback along Lie homomorphisms, quotients, products, [base change](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Filtration/Operations.html#TauCeti.LieFiltration.baseChange) and rescaling. With these, the filtrations that the later layers need can be assembled from simpler ones, each with its degree controlled (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/11991).
- **Reindexing along a map of orderings** ([`LieFiltration.mapIndex`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Filtration/Operations.html#TauCeti.LieFiltration.mapIndex)), `n ↦ ⨆_{n ≤ ν i} F_i`, is the step §4.3 uses to turn multidegree filtrations into total- and weighted-degree ones.

### Roadmap coverage

Layer 0 is partial. §0.1 is done: the height of an integer and the conversion to integral forms in both the product and lcm versions. §0.2 (coordinate heights and comparisons) and §0.3 (`denomGrid`, the grid lemma for polynomials and the counting lemma) are untouched. §0.4 (rational structures) has only a lemma saying base change respects bracket bounds between submodules. Layer 3 is partial. §3.1 is done, building on the `LieFiltration` structure, its Lie-ideal layers and the centrality of the top layer, which predate this report. §3.2 (adapted and nesting bases), §3.3 (associated graded) and §3.4 (Rees algebras) are untouched. Layers 1, 2 and 4–8 are untouched.

## The frontier

- **Adapted and nesting bases (§3.2)** — every input over a field is now available: §3.1 here, plus `TauCeti.exists_basis_weight_of_antitone` already in the library. What remains is defining `IsAdapted` and `IsNesting`, the vanishing of `e.repr ⁅e i, e j⁆ l` below weight `ω i + ω j`, and the passage from adapted to nesting. The height clause also needs §1.4 and §2.2.
- **The rest of Layer 0** — coordinate heights and their comparison with projective heights (§0.2), grids and the polynomial grid lemma (§0.3), and base change of `ℚ`-subspaces (§0.4). These need only §0.1 and Mathlib, and §0.3 is what Layer 7's grid theorems consume.
- **Effective rational linear algebra (Layer 1)** — the first headline theorem is the Cramer kernel basis with entries at most `r! Mʳ`, starting from the minor bounds of §1.1. Nothing has begun.
- **Structure constants (Layer 2)** — `lieStructureConst` and the bracket estimates of §2.1 are independent of Layer 1. Changes of basis (§2.2) and quotients (§2.3) need §1.1–1.3.
- **The associated graded (§3.3)** — this can start from §3.1 alone for the Lie algebra structure and functoriality. The basis statements wait on §3.2.
