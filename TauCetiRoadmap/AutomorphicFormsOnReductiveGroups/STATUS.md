<!--tauceti-status:v1 {"roadmap":"AutomorphicFormsOnReductiveGroups","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30","ts":"2026-12-09T14:54:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"fixed-support Fréchet completeness; Hecke composition and opposite action; adelic smooth, test, Schwartz and growth spaces (§§0.1–0.5)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"Harish-Chandra finiteness, minimal parabolics, induction, Langlands classification, recGL, GL₂ admissible dual, Casselman–Wallach, Dixmier–Malliavin","state":"partial"},{"id":"Layer 3","remaining":"restricted tensor algebras and local Hecke factorization, archimedean Hecke algebra, spherical line bound, Flath's theorem, automorphic carrier","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"915f10fb53816a1c73d3ea5bc93d3f24c65b45ab2b4a87d6e50cec937c87d4e2","roadmap":"AutomorphicFormsOnReductiveGroups","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30"}-->
# Status: AutomorphicFormsOnReductiveGroups

This file documents the status of the AutomorphicFormsOnReductiveGroups roadmap up until `03c4c88` (2026-12-09T14:54:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap's first main result is proved: compact-finite vectors are dense in locally convex representations. So is Gårding's density of smooth vectors in Banach representations of Lie groups. Layers 0, 2 and 3 are partial. Layer 0's archimedean test functions are nearly complete, but its adelic function spaces have not started. Layer 2 still lacks Casselman–Wallach, Harish-Chandra finiteness, induction and the Langlands classification. Layer 1 (van Est) and Layers 4–7 have not begun.

### Named results

- **Density of compact-finite vectors in locally convex spaces** — when a compact group acts with continuous orbits on a complete Hausdorff locally convex space, the vectors with finite-dimensional orbit span are dense ([`dense_gFiniteSubmodule_of_locallyConvexSpace`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Compact/LocallyConvex/GFiniteDensity.html#ContRepresentation.dense_gFiniteSubmodule_of_locallyConvexSpace)). This is the README's `compactFinite_dense_locallyConvex` under another name. Applied to smooth vectors, it gives density of the `G`-finite vectors in the smooth topology for compact Lie groups ([`dense_gFiniteSubmodule`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/LieSmoothVector/Topology/GFinite.html#ContRepresentation.LieSmoothSpace.dense_gFiniteSubmodule)).
- **Gårding's theorem** — in a strongly continuous representation of a Lie group on a complex Banach space, each `π(a)v` with `a` a test function is smooth, and the smooth vectors are dense ([`dense_lieSmoothVectors`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/Integrated/Garding.html#ContRepresentation.dense_lieSmoothVectors)).
- **Smooth approximate identities** — for every test function `a` on a Lie group, `u_U * a → a` in the LF topology as the identity neighbourhood `U` shrinks ([`tendsto_convolution_smoothApproximateIdentity`](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/TestFunction/Convolution/ApproximateIdentity.html#TauCeti.LieTestFunction.tendsto_convolution_smoothApproximateIdentity)), and in particular in every fixed-support seminorm.
- **Irreducible representations of the real Weil group** — a continuous finite-dimensional representation of `W_ℝ` is irreducible exactly when it is a character through the norm or a two-dimensional induction of a character `χ` with `χ ∘ conj ≠ χ` ([`irreducibleClassification`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/Classification.html#TauCeti.ClassFieldTheory.WeilGroupReal.irreducibleClassification)).
- **Flath's finite-dimensional factorization** — over an algebraically closed field, a finite-dimensional simple module over `A ⊗ B` is `V ⊗ W` with simple factors, unique up to isomorphism ([`exists_tensorProduct_equiv_of_isSimpleModule`](https://taucetiproject.org/docs/TauCeti/Algebra/TensorProduct/SimpleModule.html#TauCeti.exists_tensorProduct_equiv_of_isSimpleModule)).

### Notable definitions and infrastructure

- **The Fréchet space of smooth vectors.** Smooth vectors carry the topology of their word seminorms ([`LieSmoothSpace`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/LieSmoothVector/Topology.html#ContRepresentation.LieSmoothSpace)). The space is complete and metrizable, its topology independent of the basis, and it is the carrier for globalization.
- **`(𝔤, K)`-modules and Harish-Chandra modules.** These come with submodules, quotients, direct sums, contragredients, admissibility and the Harish-Chandra condition ([`IsHarishChandraModule`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/GKModule/Basic.html#TauCeti.GKModule.IsHarishChandraModule)). The `GL₂(ℝ)` discrete series `D_k(μ)` is built explicitly and shown to be an irreducible Harish-Chandra module with Casimir `k(k−2)/4` ([`isHarishChandraModule_discreteSeriesGKModule`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/DiscreteSeries/GL2/Admissible.html#TauCeti.isHarishChandraModule_discreteSeriesGKModule)).
- **Restricted tensor products.** Restricted tensor products of modules are a direct limit of finite tensor products, with pure tensors, functoriality and the finite-index comparison ([`RestrictedTensor`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/PiTensorProduct/Restricted.html#TauCeti.RestrictedTensor)). This is the shape Flath's theorem is stated in.

### Roadmap coverage

- **Layer 0 is partial.** §0.1a is done except that Fréchet completeness of the fixed-support spaces is not established in the material here. Both approximate-identity statements now hold. §0.7's coset systems and volume formula are done. §0.6's Hecke operators are defined, but their composition law and the opposite action are missing. §§0.1–0.5 have nothing.
- **Layer 2 is partial.** §2.1 is largely done. §2.2 has infinitesimal characters but not Harish-Chandra finiteness. §2.5 has the Weil groups and their classification but not `recGL`. §2.6 has `D_k(μ)` and the coefficients `V_(a,b)` but not the admissible dual. §2.7 has the smooth Fréchet space and Gårding density, but not Casselman–Wallach or Dixmier–Malliavin. §§2.3a–2.4 are untouched.
- **Layer 3 is partial.** The finite-dimensional factorization, corner simplicity and restricted tensor products of modules are done. It is unclear from this material whether restricted tensor algebras exist. The spherical line and Flath's theorem are not done.
- **Layers 1, 4, 5, 6 and 7 are untouched.**

## The frontier

- **Dixmier–Malliavin (§2.7).** The factorization `v = Σ π(a_i)v_i` is open. Its analytic inputs are partly in place: Lemma 2.5's reciprocal quadratic product and, now, smooth approximate identities converging in the LF topology. `SFRepresentation` with moderate growth and nondegeneracy of the Schwartz action are also open.
- **Hecke operators on invariants (§0.6).** Prove `H(D₁D₂) = H(D₁) ∘ H(D₂)` with the `HeckeCosetModule.mul` multiplicities, and the opposite convention through inverse double cosets. The coset systems and volume formula are ready.
- **Adelic test functions (§0.2).** With §0.1a essentially complete, the next step is `C_c∞(G∞) ⊗ C_c^{lc}(Gf)` with its topology and convolution. It also needs §0.1's finite-level smooth functions, which have not started.
- **The admissible dual of `GL₂(ℝ)` (§2.6).** Every irreducible admissible `(𝔤𝔩₂, O(2))`-module should be finite-dimensional, a principal series or some `D_k(μ)`. This needs principal series from §2.3, and `recGL` waits on §§2.3–2.4.
- **Harish-Chandra finiteness (§2.2).** The finite-length and central-finiteness theorems remain.
