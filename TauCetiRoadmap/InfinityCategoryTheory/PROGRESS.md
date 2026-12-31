# Progress log: InfinityCategoryTheory

An append-only record of what landed on the InfinityCategoryTheory roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"e39ad8a4a2755d60661c976b4978518c5787bd21","prs":[73695],"roadmap":"InfinityCategoryTheory","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189"}-->
## InfinityCategoryTheory: 2026-12-28 to 2026-12-28 (`e39ad8a` to `1473730`)

A quiet start for the family. The window's one pull request (TauCeti#73695) adds no new declarations. It revisits three definitions the quasicategory library already had: [categorical fibrations](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/CategoricalFibration.html#SSet.CategoricalFibration), the inner fibrations along which equivalences lift with prescribed source; [final maps](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/Final.html#SSet.IsFinal), defined by weak contractibility of the fibre products with coslices; and [stable quasicategories](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Quasicategory/Stable.html#SSet.IsStable), the pointed ones with finite limits and colimits in which pullback and pushout squares coincide. The Foundations roadmap says how the first two relate to its own notions. Kerodon's isofibrations lift with prescribed target, and the two notions agree over an ∞-category. The library's final maps are the criterion of Theorem A, and comparing them with the roadmap's final maps is left to the planned LimitsAndKanExtensions member.
