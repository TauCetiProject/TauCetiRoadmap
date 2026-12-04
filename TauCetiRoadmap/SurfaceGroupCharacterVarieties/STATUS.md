<!--tauceti-status:v1 {"roadmap":"SurfaceGroupCharacterVarieties","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the standard model of a closed surface (2.4), changes of model for oriented pairs (2.5), and the closed-surface bullets of 2.1","state":"partial"},{"id":"Layer 3","remaining":"Dehn-Nielsen-Baer comparison and the H2 action (3.4); non-descent for Mod(S*) and MCG-finiteness for GL_r(C) (3.5)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"11752225da8cac819c0cba342425e7a13327d8b461cfbf92d7981af9f26b305b","roadmap":"SurfaceGroupCharacterVarieties","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: SurfaceGroupCharacterVarieties

This file documents the status of the SurfaceGroupCharacterVarieties roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done, covering outer automorphisms, conjugacy classes of homomorphisms and the outer action on them. Layers 2 and 3 are done for punctured surfaces in general, but not for closed surfaces: the standard model, Dehn–Nielsen–Baer and the action on H₂ are absent. Nothing has begun in Layers 4–7, which cover representation schemes, Kempf–Ness, reductive representations and the character variety.

### Named results

- **The outer action of the mapping class group of a punctured surface** — For a basepoint x, Ψ_x sends the orientation-preserving mapping class group Mod_{g,n} to Out(π₁(Σ_{g,n}, x)), compatibly with change of basepoint. Mod_{g,n} acts on finite connected covers by postcomposition, and through monodromy this is Ψ_x acting on conjugacy classes of representations ([`PuncturedSurface.outerAction`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Surface/Puncture/OuterAction.html#TauCeti.PuncturedSurface.outerAction), [`monodromyClass_smul`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Surface/Puncture/OuterAction.html#TauCeti.PuncturedSurface.monodromyClass_smul)).
- **The non-descent theorem** — The action φ · ρ = ρ ∘ φ⁻¹ of Aut(Γ) on Hom(Γ, H) factors through Out(Γ) exactly when every homomorphism Γ → H has commutative image ([`exists_outerAut_hom_perm_iff_commute`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Automorphism/NonDescent.html#TauCeti.exists_outerAut_hom_perm_iff_commute)).
- **Extension across punctures** — A homeomorphism of Σ ∖ P, with P finite and each puncture having connected punctured neighbourhoods, extends uniquely to Σ. So does an ambient isotopy, and the extended isotopy fixes P ([`existsUnique_homeomorph_extension`](https://taucetiproject.org/docs/TauCeti/Topology/Homeomorph/FinitePunctures.html#TauCeti.existsUnique_homeomorph_extension), [`existsUnique_ambientIsotopy_extension`](https://taucetiproject.org/docs/TauCeti/Topology/Homotopy/Isotopy/FinitePunctures.html#TauCeti.existsUnique_ambientIsotopy_extension)).
- **The pure mapping class group has index n!** — Every permutation of the punctures comes from an orientation-preserving mapping class, and the pure classes form the kernel, of index n! ([`index_pureOrientationPreservingMappingClasses`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Surface/Puncture/Realization.html#TauCeti.PuncturedSurface.index_pureOrientationPreservingMappingClasses)).
- **Out(π₁ T²) ≅ GL₂(ℤ)** — The linear homeomorphisms of the torus realise every outer automorphism of π₁, and distinct matrices give distinct outer classes ([`torusOuterAutMulEquiv`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/UniversalCover/Torus/OuterAutGL.html#TauCeti.torusOuterAutMulEquiv)). For the circle, Ψ is an isomorphism from the two-element Mod^±(S¹) onto Out(ℤ) ([`Circle.ambientMappingClassOuterActionMulEquiv`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/UniversalCover/Circle/MappingClassOuterAction.html#Circle.ambientMappingClassOuterActionMulEquiv)).

### Notable definitions and infrastructure

- **Mod^±(X) for any space** — Self-homeomorphisms modulo ambient isotopy ([`AmbientMappingClassGroup`](https://taucetiproject.org/docs/TauCeti/Topology/Homotopy/Isotopy/MappingClassGroup/Ambient.html#TauCeti.AmbientMappingClassGroup)). This is the isotopy notion that extends over punctures. For locally compact X, its identity part is the path component of the identity in the compact-open topology.
- **Ambient versus ordinary isotopy** — On a compact connected manifold, ambient isotopy classes agree with isotopy classes ([`ambientMappingClassGroupEquivMappingClassGroupFull`](https://taucetiproject.org/docs/TauCeti/Topology/Homotopy/Isotopy/MappingClassGroup/CompactManifold.html#TauCeti.ambientMappingClassGroupEquivMappingClassGroupFull)). This is the bridge to the existing mapping class groups.
- **The automorphism f_δ** — A homeomorphism f and a path δ from x to f(x) induce an automorphism of π₁(X, x) ([`homeomorphMulAutOfPath`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/FundamentalGroup/Homeomorph/Path.html#Homeomorph.homeomorphMulAutOfPath)). Its change-of-path, composition and homotopy-invariance laws make Ψ_x well defined.

### Roadmap coverage

Layer 1 is done. It has Out transported along isomorphisms, the classes Rep(Γ, H) with their functoriality, and the outer action of Out(Γ) on Rep(Γ, H) with non-descent. It also has the checks, including Rep(ℤ, S₃) and the three classes of involutions in GL₂. Layer 2 is partial. §§2.1–2.3 have landed: Mod^±(X), the compact-open topology, comparison with isotopy classes, extension across punctures, and the puncture permutation with index n!. Still missing are §2.4's standard model of Σ_g, §2.5's change of model for oriented pairs, and §2.1's closed-surface bullets. Layer 3 is partial. §§3.1–3.3 have landed, and so has most of §3.5: the action on representation classes, the comparison with covers, and finite orbits under the pure group. Still missing are §3.4 (Dehn–Nielsen–Baer and H₂), and from §3.5 non-descent for the point-fixing group Mod(S*) and the MCG-finiteness criterion for GL_r(ℂ). Layers 4–7 are untouched.

## The frontier

- **Non-descent for Mod(S*)** (§3.5) — The based action of point-fixing mapping classes on Hom(π₁, H) factors through the map that forgets the point exactly when every representation has commutative image. The group-theoretic theorem and the homotopy-invariance lemma are in place. Point-pushing from MordellLawrenceVenkatesh §§5.9, 5.19 is still needed. The MCG-finiteness criterion for GL_r(ℂ) follows the same route.
- **Changes of model** (§2.5) — Transport of Mod^± along any homeomorphism exists. Still needed: the oriented-pair version intertwining the puncture permutations, and independence, up to inner automorphisms, of the homeomorphism chosen.
- **The standard model of Σ_g** (§2.4) — This needs TeichmullerGeometry §0.0f's classification of surfaces and its standard models, which do not appear in this library's source.
- **Dehn–Nielsen–Baer and H₂** (§3.4) — This depends on §2.4, on TeichmullerGeometry §5.4, and on ClassifyingSpaces for H₂(π₁) ≅ H₂(Σ).
- **Representation schemes** (Layer 4) — This opens the algebraic half. It is independent of Layers 1–3 and has not started.
