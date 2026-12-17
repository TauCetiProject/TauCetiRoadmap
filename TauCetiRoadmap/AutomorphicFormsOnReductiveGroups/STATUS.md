<!--tauceti-status:v1 {"roadmap":"AutomorphicFormsOnReductiveGroups","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe","ts":"2026-12-15T06:40:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"adelic smooth, test, Schwartz and growth spaces (§§0.1–0.5); Fréchet completeness of fixed-support spaces; §0.6 specialized to right translation","state":"partial"},{"id":"Layer 1","remaining":"cup products, connecting maps and the relative Koszul resolution (§1.1); smooth cochains and van Est (§§1.2–1.3)","state":"partial"},{"id":"Layer 2","remaining":"Harish-Chandra finiteness, minimal parabolics, induction, Langlands classification, recGL, GL₂ admissible dual, Casselman–Wallach, Dixmier–Malliavin","state":"partial"},{"id":"Layer 3","remaining":"adelic test-algebra factorization, smooth automorphic vectors, archimedean Hecke algebra, spherical line bound, Flath's theorem","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"Hecke operators on level forms and Gross's rational model (§7.4); other sections not established in this material","state":"partial"}],"readme_sha":"8d52ab19802ad44f25ca5bc0da04405f0d4dce401bb577b105aefc2020e5ead0","roadmap":"AutomorphicFormsOnReductiveGroups","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe"}-->
# Status: AutomorphicFormsOnReductiveGroups

This file documents the status of the AutomorphicFormsOnReductiveGroups roadmap up until `46823f4` (2026-12-15T06:40:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap's first main result is proved: compact-finite vectors are dense in locally convex representations. So is Gårding's theorem for Banach representations of Lie groups. The Hecke operators of §0.6 are complete in both conventions except for their adelic specialization. Layers 0, 1, 2, 3 and 7 are partial. The adelic function spaces of §§0.1–0.5, Casselman–Wallach, Flath's global theorem and Layers 4–6 have not begun.

### Named results

- **Density of compact-finite vectors in locally convex spaces.** Let a compact group act with continuous orbits on a complete Hausdorff locally convex space. Then the vectors with finite-dimensional orbit span are dense ([`dense_gFiniteSubmodule_of_locallyConvexSpace`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Compact/LocallyConvex/GFiniteDensity.html#ContRepresentation.dense_gFiniteSubmodule_of_locallyConvexSpace)). This is the README's `compactFinite_dense_locallyConvex` under another name. For compact Lie groups it also gives density in the smooth topology ([`dense_gFiniteSubmodule`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/LieSmoothVector/Topology/GFinite.html#ContRepresentation.LieSmoothSpace.dense_gFiniteSubmodule)).
- **Gårding's theorem** — the smooth vectors are dense in any strongly continuous representation of a Lie group on a complex Banach space ([`dense_lieSmoothVectors`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/Integrated/Garding.html#ContRepresentation.dense_lieSmoothVectors)).
- **Inversion as an anti-isomorphism of Hecke algebras** — `[HgH] ↦ [Hg⁻¹H]` is an algebra isomorphism from `𝕋 Δ H R` onto the opposite of `𝕋 Δ⁻¹ H R` ([`invAlgEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeRing/Inversion.html#HeckeCosetModule.invAlgEquiv)).
- **Irreducible representations of the real Weil group** — each one is either a character through the norm or a two-dimensional induction of a character `χ` with `χ ∘ conj ≠ χ` ([`irreducibleClassification`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/Classification.html#TauCeti.ClassFieldTheory.WeilGroupReal.irreducibleClassification)).
- **Flath's finite-dimensional factorization** — over an algebraically closed field, a finite-dimensional simple module over `A ⊗ B` is `V ⊗ W` with simple factors, unique up to isomorphism ([`exists_tensorProduct_equiv_of_isSimpleModule`](https://taucetiproject.org/docs/TauCeti/Algebra/TensorProduct/SimpleModule.html#TauCeti.exists_tensorProduct_equiv_of_isSimpleModule)).

### Notable definitions and infrastructure

- **The Fréchet space of smooth vectors.** The word seminorms make the smooth vectors a complete metrizable space, with a topology that does not depend on the basis ([`LieSmoothSpace`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/LieSmoothVector/Topology.html#ContRepresentation.LieSmoothSpace)).
- **`(𝔤, K)`-modules and Harish-Chandra modules** ([`IsHarishChandraModule`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/GKModule/Basic.html#TauCeti.GKModule.IsHarishChandraModule)). These come with the explicit `GL₂(ℝ)` discrete series `D_k(μ)`, which is an irreducible Harish-Chandra module with Casimir `k(k−2)/4`.
- **Restricted tensor products of modules and of algebras.** For modules there is [`RestrictedTensor`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/PiTensorProduct/Restricted.html#TauCeti.RestrictedTensor). Algebras stabilized by idempotents have a nonunital version, [`RestrictedTensorAlgebra`](https://taucetiproject.org/docs/TauCeti/RingTheory/PiTensorProduct/Restricted.html#TauCeti.RestrictedTensorAlgebra), which acts on the restricted tensor product of modules. Flath's theorem is stated in this shape.

### Roadmap coverage

- **Layer 0 is partial.** §0.1a is done except that the fixed-support spaces are only known to be metrizable: neither their completeness nor the comparison with chart seminorms was found. §0.6 is done except for its specialization to right translation on adelic smooth functions. It has the operators, their composition law ([`invariantsHecke_comp`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeRing/Representation.html#HeckeCoset.invariantsHecke_comp)), the Hecke-ring action, inversion and the opposite action. §0.7 is done. §§0.1–0.5 have nothing.
- **Layer 1 is partial.** Relative Lie algebra cohomology is functorial in the pair and in the coefficients ([`relativeCohomologyMap`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Cohomology/Relative/Map.html#TauCeti.LieModule.Cohomology.relativeCohomologyMap)). No cup products, connecting maps, Koszul resolution, smooth cochains or van Est comparison were found.
- **Layer 2 is partial.** §2.1 is largely done. §2.2 has infinitesimal characters but not Harish-Chandra finiteness. §2.5 has the Weil groups and their classification but not `recGL`. §2.6 has `D_k(μ)` and the coefficients `V_(a,b)` but not the admissible dual. §2.7 has the smooth Fréchet space and Gårding density, but not Casselman–Wallach or Dixmier–Malliavin. §§2.3a–2.4 are untouched.
- **Layer 3 is partial.** §3.4 has its restricted tensor products, corner simplicity and finite-dimensional factorization. The factorization of the adelic test algebra is missing, because §0.2 has not started. §§3.1–3.3, the spherical line bound and `flath` were not found.
- **Layer 7 is partial.** §7.4's abstract level-form carrier exists ([`levelForms`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LevelForms/Basic.html#Representation.levelForms)). So do its evaluation at double-coset representatives, coefficient maps, restriction, and the identity "trace after restriction is the index". Slash Hecke operators on it and Gross's rational model were not found.
- **Layers 4, 5 and 6 are untouched.**

## The frontier

- **Adelic smooth functions (§0.1).** Next is the finite-level carrier with right translation and the `U(𝔤)` action. It blocks the adelic specialization of §0.6, the adelic test functions of §0.2 and everything in §§0.3–0.5.
- **Hecke operators on level forms (§7.4).** With the carrier and the inversion anti-isomorphism in place, what remains is the slash action, `T_η`, and the proof that `η ↦ T_η` is a homomorphism from the opposite Hecke ring.
- **Dixmier–Malliavin (§2.7).** The factorization `v = Σ π(a_i)v_i` is open. The reciprocal quadratic product and LF-convergent smooth approximate identities are ready.
- **Functorial relative cohomology (§1.1).** Still needed: cup products, the connecting map with its long exact sequence, and the relative Koszul resolution identifying cohomology with relative Ext.
- **The admissible dual of `GL₂(ℝ)` (§2.6).** This needs the principal series of §2.3; `recGL` waits on §§2.3–2.4.
