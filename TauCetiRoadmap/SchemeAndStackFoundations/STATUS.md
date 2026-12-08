<!--tauceti-status:v1 {"roadmap":"SchemeAndStackFoundations","to_sha":"faebe01bee4552a699d4676eca129a782bc73317","ts":"2026-12-07T10:52:47Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"0.9 approximation of general qcqs schemes, 0.12 colimit form, 0.14 Elkik, 0.15, 0.20-0.21, 0.23a, affineness and integrality in 0.24, 0.25-0.26","state":"partial"},{"id":"Layer 1","remaining":"general fppf descent of quasi-finite morphisms and spaces (1.2), the etale quotient theorem (1.6), most of 1.7-1.25","state":"partial"},{"id":"Layer 2","remaining":"Hilbert 90 as a group isomorphism on the small etale site (2.11), duality from 2.19 on","state":"partial"},{"id":"Layer 3","remaining":"affine-or-projective dichotomy (3.1), vector-bundle Riemann-Roch (3.3), Weil comparison (3.4), Pic0 as Jacobian (3.6), 3.5, 3.7-3.8","state":"partial"},{"id":"Layer 4","remaining":"smooth iff formally smooth (4.1), deformation functors (4.3), formal functions and algebraization (4.9-4.10), 4.12 over Noetherian base, nc_to_snc (4.17)","state":"partial"},{"id":"Layer 5","remaining":"Chow-level pushforward and flat pullback (5.2), first Chern class (5.3), Gysin maps (5.5) onward, Hodge index and K-forms in 5.10","state":"partial"}],"readme_sha":"0dd7b35230772edc5f3460b3b6778f85329f50e1abaf2dc4c1eb11c75c7a9dab","roadmap":"SchemeAndStackFoundations","to_sha":"faebe01bee4552a699d4676eca129a782bc73317"}-->
# Status: SchemeAndStackFoundations

This file documents the status of the SchemeAndStackFoundations roadmap up until `faebe01` (2026-12-07T10:52:47Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All six layers are partial. Each has recognised theorems: fpqc descent, Serre vanishing, the Kummer sequence, line bundles as `𝔾_m`-torsors, the Chow localization sequence and surface Riemann–Roch without the canonical class. None of the summits has begun: Keel–Mori, Grothendieck duality, Schlessinger, de Jong and Grothendieck–Riemann–Roch.

### Named results

- **Fpqc descent of quasi-coherent modules**: quasi-coherent modules [form a stack for the fpqc topology](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Descent/QuasicoherentSheaf/Fpqc.html#TauCeti.AlgebraicGeometry.Descent.qcohPseudofunctor_isStack_fpqcTopology), so descent data along fpqc coverings are effective (Stacks 023T).
- **Serre vanishing for ample line bundles**: for `X` proper over a Noetherian ring and `L` ample, [the higher cohomology of `F ⊗ L^n` vanishes for large `n`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/Ample.html#TauCeti.AlgebraicGeometry.InvertibleSheaf.eventually_subsingleton_cohomology_tensor_tensorPow_of_isAmple) (Stacks 0B5U).
- **The Kummer sequence**: `0 → μ_n → 𝔾_m → 𝔾_m → 0` is exact [on the fppf site for every positive `n`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Sites/Big/Kummer.html#AlgebraicGeometry.Scheme.kummerSequence_fppf_shortExact).
- **Line bundles are `𝔾_m`-torsors**: for any topology between Zariski and fpqc, [the frame torsor `Isom(𝒪_S, L)` gives a bijection](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/FrameTorsor.html#TauCeti.AlgebraicGeometry.LineBundleClass.frameTorsorClass_bijective) from line bundle classes onto `𝔾_m`-torsor classes on the big site.
- **Riemann–Roch on a surface, without the canonical class**: [`2χ(a) = 2χ(𝒪) + a · a + λ(a)`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/SurfaceIntersection/EulerCharacteristic.html#TauCeti.AlgebraicGeometry.Chow.two_mul_eulerCharBelow), with an additive form `λ` in place of `−K · a`. Adjunction has [the matching genus form](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/SurfaceIntersection/Adjunction.html#TauCeti.AlgebraicGeometry.Chow.two_mul_genus_sub_two).

### Notable definitions and infrastructure

- **Presentations of algebraic spaces.** [Every algebraic space is a quotient](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AlgebraicSpace/Presentation.html#TauCeti.AlgebraicGeometry.Spaces.IsAlgebraicSpace.exists_presentation) `U/R` of a scheme by an étale equivalence relation.
- **Derived categories of `𝒪_X`-modules.** The [total direct image](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Derived/TotalDirectImage.html#AlgebraicGeometry.Scheme.Hom.totalDirectImage) `Rf_*` and the [derived tensor–internal Hom adjunction](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Derived/InternalHom.html#TauCeti.AlgebraicGeometry.Coherent.derivedTensorInternalHomAdj) on unbounded complexes begin §2.18 and the duality sections.
- **Cohomology of projective space.** The degrees below the top were already in place. In the top degree, [multiplication by forms](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/ProjectiveSpace/Duality.html#TauCeti.SymmetricAlgebra.cohomologyMul) makes `H^{n+1}(𝒪(m))` [dual to the forms of degree `−m − n − 2`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/ProjectiveSpace/Duality.html#Module.Basis.bijective_cohomologyMul_flip), with values in `H^{n+1}(𝒪(−n − 2))`.

### Roadmap coverage

All six layers are partial.

- **Layer 0** has pseudo-coherence (§0.5), Hartogs extension (§0.6), linear Noether normalization (§0.7a), affine approximation (§0.9), the henselization strand through most of §§0.13–0.14, and most of §0.24. Still open:
  - general Noetherian approximation (§0.9);
  - Elkik's lifting;
  - §§0.15, 0.20–0.21, 0.23a and 0.25–0.26.
- **Layer 1** has §1.1 for quasi-coherent modules, presentations, quotient sheaves, representable torsors and stacks in groupoids. §1.15's frame-torsor bijection is in place for sheaf torsors. Still open are the étale quotient theorem (§1.6), general fppf descent of quasi-finite morphisms (§1.2) and most of §§1.7–1.25.
- **Layer 2** has Leray, higher direct images, Serre's affineness criterion and ample vanishing, the cohomology of projective space (the top degree through duality), and Kummer and Artin–Schreier exactness. In §2.3, torsor classes now agree with `H¹` as monoids, and connecting maps of central extensions are homomorphisms. Hilbert 90 as a group statement (§2.11) and duality from §2.19 on remain.
- **Layer 3** has genus invariance, the Picard groupoid, Picard excision, `Pic(ℙⁿ) ≅ ℤ`, and period and index (§3.6). Open are the affine-or-projective dichotomy (§3.1), vector-bundle Riemann–Roch and Serre duality on curves (§3.3), the Weil comparison (§3.4), `Pic⁰` as the Jacobian, §3.5 and §§3.7–3.8.
- **Layer 4** has thickenings, `Spf`, exact completion over an affine Noetherian base, regular schemes, strict normal crossings divisors and Chow's lemma over an affine base. For smooth morphisms it also has the torsor of lifts with its obstruction class. Missing are the formally smooth criterion, deformation functors, formal functions, algebraization and `nc_to_snc`.
- **Layer 5** has Chow groups, the localization sequence, normal cones of regular immersions, degrees of zero-cycles, and on surfaces Riemann–Roch and adjunction without `K`. Chow-level pushforward and pullback, Chern classes, Gysin maps and Hodge index are missing.

## The frontier

- **Hilbert 90 (§2.11).** On big sites, line bundle classes and `𝔾_m`-torsor classes are in bijection, and torsor classes agree with `H¹` as monoids. What remains is that the frame-torsor bijection respects the group laws, and the small étale form `H¹(X_ét, 𝔾_m) ≅ Pic(X)`.
- **Proper pushforward and flat pullback on Chow groups (§5.2).** Both exist on cycles, and degrees of zero-cycles respect rational equivalence on proper schemes. Compatibility with rational equivalence and the base-change square remain.
- **Hodge index (§5.10).** The surface pairing, Riemann–Roch without `K` and torsion-freeness of `Num` are in place. The README's route needs Serre duality on surfaces (§2.20), and finite generation of `Num` is open.
- **The étale quotient theorem (§1.6).** What remains is that `U/R` is an algebraic space with `h_U → U/R` an étale atlas.
- **Smooth equals formally smooth (§4.1).** Lifts already form a torsor with an obstruction class. The criterion for morphisms locally of finite presentation, and its étale analogue, remain.
