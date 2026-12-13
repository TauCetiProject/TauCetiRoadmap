# Progress log: DGFloerPartII

An append-only record of what landed on the DGFloerPartII roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"f436b4e2ac19371d78498e309d1806436415b5b9","prs":[54081],"roadmap":"DGFloerPartII","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
## DGFloerPartII: 2026-12-05 to 2026-12-05 (`f436b4e` to `2b41f50`)

The first work on this roadmap is a piece of Layer 1's convenient category of compactly generated spaces: convenient products preserve quotient maps. The product of two quotient maps, taken with the compactly generated product topologies on source and target, is again a quotient map ([`Topology.IsQuotientMap.tensorHom`](https://taucetiproject.org/docs/TauCeti/Topology/Category/CompactlyGenerated/Quotient.html#Topology.IsQuotientMap.tensorHom)), and so is the convenient product of a quotient map with a fixed factor on either side ([`whiskerLeft`](https://taucetiproject.org/docs/TauCeti/Topology/Category/CompactlyGenerated/Quotient.html#Topology.IsQuotientMap.whiskerLeft), [`whiskerRight`](https://taucetiproject.org/docs/TauCeti/Topology/Category/CompactlyGenerated/Quotient.html#Topology.IsQuotientMap.whiskerRight)). This is exactly what fails for ordinary products, as the roadmap's example of `ℝ/ℤ₊ × ℚ` shows. Alongside it, the effective epimorphisms of the category of compactly generated spaces are identified as the morphisms whose underlying map is a quotient map ([`CompactlyGenerated.effectiveEpi_iff_isQuotientMap`](https://taucetiproject.org/docs/TauCeti/Topology/Category/CompactlyGenerated/Quotient.html#CompactlyGenerated.effectiveEpi_iff_isQuotientMap)). A general instance also landed: a functor that preserves coequalizers preserves regular epimorphisms ([`CategoryTheory.Functor.isRegularEpi_map`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Limits/Preserves/Shapes/RegularEpi.html#CategoryTheory.Functor.isRegularEpi_map)). All of this is TauCeti#54081.

The rest of 1.0 has not landed: the exponential law as a homeomorphism, cartesian closedness, and the closed symmetric monoidal smash product. Nothing has landed yet for the carriers and explicit maps of 1.1–1.5 or for Layers 2–4.
