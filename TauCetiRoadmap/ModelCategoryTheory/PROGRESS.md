# Progress log: ModelCategoryTheory

An append-only record of what landed on the ModelCategoryTheory roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"cdcf855a695afb8a086b34209185d0865a94d94a","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#14352"],"roadmap":"ModelCategoryTheory","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
## ModelCategoryTheory: 2026-12-09 to 2026-12-09 (`cdcf855` to `2843bb3`)

The first result of this roadmap is the completeness of locally presentable categories: a locally presentable category has all small limits ([`hasLimitsOfSize_of_isLocallyPresentable`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Presentable/LocallyPresentable.html#CategoryTheory.hasLimitsOfSize_of_isLocallyPresentable)), with finite limits available as a separate instance ([`hasFiniteLimits_of_isLocallyPresentable`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Presentable/LocallyPresentable.html#CategoryTheory.hasFiniteLimits_of_isLocallyPresentable)). This is target §7.1.1 of AccessibleLimits, and it landed in one pull request (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/14352). The proof follows the roadmap's route through density. A dense functor from a small category into a locally small cocomplete category exhibits the target as a [reflective subcategory of presheaves](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Functor/KanExtension/Dense.html#CategoryTheory.Functor.IsDense.reflectiveRestrictedShrinkYoneda), with the left Kan extension along Yoneda as reflector, so the target [is complete](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Functor/KanExtension/Dense.html#CategoryTheory.Functor.IsDense.hasLimitsOfSize).

The same argument shows that [a κ-accessible category with all small colimits has all small limits](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Presentable/LocallyPresentable.html#CategoryTheory.IsCardinalAccessibleCategory.hasLimitsOfSize). That is one direction of §7.1.3. The converse, that a complete accessible category is cocomplete, has not been proved, and neither have the adjoint functor theorems of §7.1.2. Nothing has landed yet for WeakFactorizationSystems.
