<!--tauceti-status:v1 {"roadmap":"AutomorphicFormsOnReductiveGroups","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4","ts":"2026-12-06T04:36:03Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"fixed-support Fréchet completeness and u_U*a→a; Hecke composition and opposite action; adelic smooth, test, Schwartz and growth spaces (§§0.1–0.5)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"Harish-Chandra finiteness, minimal parabolics, induction, Langlands classification, recGL, GL₂ admissible dual, Casselman–Wallach, Dixmier–Malliavin","state":"partial"},{"id":"Layer 3","remaining":"restricted tensor algebras and local Hecke factorization, archimedean Hecke algebra, spherical line bound, Flath's theorem, automorphic carrier","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"f236517a7451ab4f616f08ea632b57db62188a65e6933699d10e1cf39718d0a4","roadmap":"AutomorphicFormsOnReductiveGroups","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4"}-->
# Status: AutomorphicFormsOnReductiveGroups

This file documents the status of the AutomorphicFormsOnReductiveGroups roadmap up until `c84fe6f` (2026-12-06T04:36:03Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap's first main result, density of compact-finite vectors in locally convex representations, is proved. So is the density of smooth vectors in Banach representations of Lie groups. Layers 0, 2 and 3 are partial. In Layer 2, Casselman–Wallach, Harish-Chandra's finiteness theorems, induction and the Langlands classification are not proved yet. Layer 1 (van Est) and Layers 4–7 have not begun.

### Named results

- **Density of compact-finite vectors in locally convex spaces** — when a compact group acts with continuous orbits on a complete Hausdorff locally convex space, the vectors with finite-dimensional orbit span are dense ([`dense_gFiniteSubmodule_of_locallyConvexSpace`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Compact/LocallyConvex/GFiniteDensity.html#ContRepresentation.dense_gFiniteSubmodule_of_locallyConvexSpace)). This is the README's `compactFinite_dense_locallyConvex` under another name.
- **Gårding's theorem** — in a strongly continuous representation of a Lie group on a complex Banach space, each `π(a)v` with `a` a test function is smooth, and the smooth vectors are dense ([`dense_lieSmoothVectors`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/Integrated/Garding.html#ContRepresentation.dense_lieSmoothVectors)).
- **Density in the smooth topology** — for a compact Lie group, the `G`-finite vectors are dense in the Fréchet space of smooth vectors ([`dense_gFiniteSubmodule`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/LieSmoothVector/Topology/GFinite.html#ContRepresentation.LieSmoothSpace.dense_gFiniteSubmodule)). It is obtained by applying the locally convex theorem, as §2.1 planned.
- **Irreducible representations of the real Weil group** — a continuous finite-dimensional representation of `W_ℝ` is irreducible exactly when it is a character through the norm or a two-dimensional induction of a character `χ` with `χ ∘ conj ≠ χ` ([`irreducibleClassification`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/Classification.html#TauCeti.ClassFieldTheory.WeilGroupReal.irreducibleClassification)).
- **Flath's finite-dimensional factorization** — over an algebraically closed field, a finite-dimensional simple module over `A ⊗ B` is `V ⊗ W` with simple factors ([`exists_tensorProduct_equiv_of_isSimpleModule`](https://taucetiproject.org/docs/TauCeti/Algebra/TensorProduct/SimpleModule.html#TauCeti.exists_tensorProduct_equiv_of_isSimpleModule)). The factors are unique up to isomorphism.

### Notable definitions and infrastructure

- **The Fréchet space of smooth vectors.** Smooth vectors carry the topology of their word seminorms ([`LieSmoothSpace`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/LieSmoothVector/Topology.html#ContRepresentation.LieSmoothSpace)). This space is complete, metrizable and locally convex, and its topology is independent of the basis and agrees with the Sobolev seminorms. It is the carrier for globalization.
- **`(𝔤, K)`-modules and Harish-Chandra modules.** `(𝔤, K)`-modules have submodules, quotients, direct sums, contragredients, admissibility and the Harish-Chandra condition ([`IsHarishChandraModule`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/GKModule/Basic.html#TauCeti.GKModule.IsHarishChandraModule)). The `GL₂(ℝ)` discrete series `D_k(μ)` is constructed explicitly. It is irreducible with central scalar `μ` and Casimir `k(k−2)/4`, and is a Harish-Chandra module ([`isHarishChandraModule_discreteSeriesGKModule`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/DiscreteSeries/GL2/Admissible.html#TauCeti.isHarishChandraModule_discreteSeriesGKModule)).
- **Restricted tensor products.** Restricted tensor products of modules are a direct limit of finite tensor products, with pure tensors, functoriality, rescaling of references and the finite-index comparison ([`RestrictedTensor`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/PiTensorProduct/Restricted.html#TauCeti.RestrictedTensor)). This is the shape Flath's theorem is stated in.

### Roadmap coverage

- **Layer 0 is partial.** §0.1a's Lie test functions are done: the LF topology, metrizable fixed-support spaces, the chart comparison, and convolution with its support bound, associativity and involution. Their Fréchet completeness and `u_U * a → a` are not established here. §0.7's coset systems and volume formula are done. §0.6's Hecke operators are defined and independent of representatives, but composition is missing. §§0.1–0.5 have nothing.
- **Layer 2 is partial.** §2.1 is largely done. §2.2 has infinitesimal characters but not Harish-Chandra finiteness. §2.5 has the Weil groups and their classification but not `recGL`. §2.6 has `D_k(μ)` and the coefficients `V_(a,b)` but not the admissible dual. §2.7 has the smooth Fréchet space and Gårding density, but not Casselman–Wallach or Dixmier–Malliavin. §§2.3a–2.4 are untouched.
- **Layer 3 is partial.** The finite-dimensional factorization, corner simplicity and restricted tensor products of modules are done. Whether restricted tensor algebras exist is unclear from this material. The spherical line and Flath's theorem are not done.
- **Layers 1, 4, 5, 6 and 7 are untouched.**

## The frontier

- **Dixmier–Malliavin (§2.7).** One analytic input is proved: the reciprocal quadratic product and its decay (Lemma 2.5). The factorization `v = Σ π(a_i)v_i` is still open. So are `SFRepresentation` with moderate growth and nondegeneracy of the Schwartz action.
- **Hecke operators on invariants (§0.6).** Prove `H(D₁D₂) = H(D₁) ∘ H(D₂)` with the `HeckeCosetModule.mul` multiplicities, and the opposite convention through inverse double cosets. The coset systems and the volume formula are ready.
- **The admissible dual of `GL₂(ℝ)` (§2.6).** Prove that every irreducible admissible `(𝔤𝔩₂, O(2))`-module is finite-dimensional, a principal series or some `D_k(μ)`. This needs principal series from §2.3. `recGL` also waits on §§2.3–2.4.
- **Harish-Chandra finiteness (§2.2).** The finite-length and central-finiteness theorems. The definitions they are stated in now exist.
- **Restricted tensor algebras and Flath (§§3.4–3.5).** These need the idempotent-stabilized algebra and its module action, the local Hecke factorization of the finite adelic test algebra, gluing across larger corners, and the spherical-line bound.
