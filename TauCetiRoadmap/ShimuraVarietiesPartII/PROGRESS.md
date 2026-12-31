# Progress log: ShimuraVarietiesPartII

An append-only record of what landed on the ShimuraVarietiesPartII roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"72b6e107e207d3091d000b3187d68f2fedf77f52","prs":[54253],"roadmap":"ShimuraVarietiesPartII","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4"}-->
## ShimuraVarietiesPartII: 2026-12-06 to 2026-12-06 (`72b6e10` to `c84fe6f`)

The only work in this window is a piece of scheme theory beneath Layer 0. It shows that composing with an integral morphism of ambient schemes does not change relative normalization: if X maps to Y and Y → Z is integral, the normalization of X in Y and the normalization of X in Z are canonically isomorphic, through [`normalizationCompIntegralIso`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Normalization/Integral.html#AlgebraicGeometry.Scheme.Hom.normalizationCompIntegralIso) (TauCeti#54253). The forward and inverse comparison maps come with lemmas saying they respect the map from X and the projections to both ambient schemes. This is the general fact behind the Zarhin comparison in §0.1, which shows that the normalized Hodge model comes out the same whether it is formed in the Siegel model of the chosen lattice or, through a finite map, in a principally polarized one. Nothing in this window proves a milestone of the roadmap itself, and the normalized model, its prime-to-p tower and its canonical tensors are not established by anything reported here.
