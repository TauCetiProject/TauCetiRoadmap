<!--tauceti-status:v1 {"roadmap":"ConvexLifting","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"3fab8456437a4cbb3a34986dcadc48a6c0767989290d84b1418636fe5f6f078e","roadmap":"ConvexLifting","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: ConvexLifting

This file documents the status of the ConvexLifting roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All four layers appear to be complete. The exact lift, the two finite-model reformulations, the matched outer-approximation comparisons and the elimination of free heights are all proved, together with the roadmap's worked examples. Nothing the README asks for is visibly missing, although the facts for the latest work were truncated, so this is not a line-by-line audit.

### Named results

- **Exact projection of a monotone-composition lift** — if `g` maps `D` into `E` and `h` is monotone on `E`, the pairs `(x, y)` with `g x ≤ y` and `h y ≤ b` project exactly onto `{x ∈ D | h (g x) ≤ b}`. Feasible minima and attainment transfer both ways. No convexity is needed ([`projection_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Lifting/Basic.html#TauCeti.ConvexLifting.projection_eq), [`feasible_minimum_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Lifting/Basic.html#TauCeti.ConvexLifting.feasible_minimum_iff)).
- **Exactness of separable-height lifting** — a finite mixed-integer model whose residuals are nonnegative combinations of components can have a height added above each component. The lifted model then projects exactly onto the original feasible set, both for mixed feasibility and for the continuous relaxation. This generalizes the unweighted formulation of Hijazi, Bonami and Ouorou ([`separable_projection`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Lifting/FiniteModel/Separable.html#TauCeti.ConvexLifting.FiniteModel.separable_projection)). Affine-argument normalization is exact without any sign condition ([`normalization_projection`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Lifting/FiniteModel/Normalization.html#TauCeti.ConvexLifting.FiniteModel.normalization_projection)).
- **The Tawarmalani-Sahinidis comparison** — assume convex inner components, a convex outer function and monotone outer derivatives, with all linearizations taken at the same anchors. Then the original set lies in the projected shared-height approximation, and that lies in the direct one ([`originalSet_subset_fst_image_sharedOuterApprox`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Lifting/OuterApprox.html#TauCeti.ConvexLifting.originalSet_subset_fst_image_sharedOuterApprox), [`fst_image_sharedOuterApprox_subset_directOuterApprox`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Lifting/OuterApprox.html#TauCeti.ConvexLifting.fst_image_sharedOuterApprox_subset_directOuterApprox)).
- **The exact-row comparison** — when the heights are required to equal the linearization on a chosen set `J` of coordinates, the same chain holds. The outer derivative need only be nonnegative on nonnegative directions vanishing on `J`, so it may take either sign on `J` ([`fst_image_sharedOuterApproxOn_subset_directOuterApprox`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Lifting/OuterApprox.html#TauCeti.ConvexLifting.fst_image_sharedOuterApproxOn_subset_directOuterApprox)).
- **Elimination of shared heights** — heights above finitely many support rows per component, summing to at most `b`, exist exactly when the row maxima sum to at most `b`. Equivalently, every choice of one row per component must satisfy the budget ([`exists_mem_sharedRows_iff_sum_sup'_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Lifting/SupportRows.html#TauCeti.ConvexLifting.exists_mem_sharedRows_iff_sum_sup'_le)).

### Notable definitions and infrastructure

- **The tangent-support inequality** ([`ConvexOn.add_le_of_hasFDerivWithinAt`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Strong.html#ConvexOn.add_le_of_hasFDerivWithinAt)) says that a convex function on a subset of a real normed space lies above its tangent hyperplane there, given only a derivative within that set. Every support statement in the comparison layer rests on it.
- **The finite mixed-integer model** ([`FiniteModel`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Lifting/FiniteModel/Basic.html#TauCeti.ConvexLifting.FiniteModel)) packages residuals, affine rows, bounded integer coordinates and a linear objective. It provides projection and height insertion for appended continuous coordinates, so both reformulations reduce to the abstract lift.
- **Shared and direct outer approximations** ([`sharedOuterApprox`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Lifting/OuterApprox.html#TauCeti.ConvexLifting.sharedOuterApprox), [`directOuterApprox`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Lifting/OuterApprox.html#TauCeti.ConvexLifting.directOuterApprox)) keep the height domain `E` visible. When the outer function is a sum, they are identified with the shared and independent support-row systems ([`sharedOuterApprox_univ_sum_coord_eq_sharedRows`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Lifting/OuterApprox.html#TauCeti.ConvexLifting.sharedOuterApprox_univ_sum_coord_eq_sharedRows)).

### Roadmap coverage

Layers 1–4 are done. Layer 1 now sits beside the other layers under the roadmap's own names, and its four checks remain formalised. Layer 2 has the model data and coordinate API, and both reformulations, each with mixed, relaxed, minimum and attainment statements. Its examples include the mixed square model and the negative-weight counterexample. Layer 3 has the rows and the tangent-support lemma. It also has the inequality-height, exact-row and full-space comparisons, and the linear-functional criterion relating them. Weak objective ordering across the nested sets is proved, and all listed examples are formalised. Layer 4 has both elimination theorems, the empty-support case and the link to Layer 3's rows. The README's comparison is formalised as two separate inclusions, not one statement named `analytic_comparison`, and its derivative hypotheses are relative to the domain rather than global.

## The frontier

- **No roadmap target remains open.** Algorithmic questions, strict improvement and cut counts are outside the roadmap's scope by its own statement.
- **Downstream use** — separable convex formulations and disciplined convex modelling are named as consumers. Nothing in the supplied material shows that work has begun.
