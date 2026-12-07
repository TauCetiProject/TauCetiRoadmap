<!--tauceti-status:v1 {"roadmap":"SchemeAndStackFoundations","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4","ts":"2026-12-06T04:36:03Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"0.9 approximation of general qcqs schemes, 0.12 colimit form, 0.14 Elkik, 0.15, 0.20-0.21, 0.23a, affineness and integrality in 0.24, 0.25-0.26","state":"partial"},{"id":"Layer 1","remaining":"general fppf descent of quasi-finite morphisms and spaces (1.2), the etale quotient theorem (1.6), most of 1.7-1.25","state":"partial"},{"id":"Layer 2","remaining":"Hilbert 90 (2.11), duality from 2.19 on","state":"partial"},{"id":"Layer 3","remaining":"affine-or-projective dichotomy (3.1), vector-bundle Riemann-Roch (3.3), Weil comparison (3.4), Pic0 as Jacobian (3.6), 3.5, 3.7-3.8","state":"partial"},{"id":"Layer 4","remaining":"smooth iff formally smooth (4.1), deformation functors (4.3), formal functions and algebraization (4.9-4.10), 4.12 over Noetherian base, nc_to_snc (4.17)","state":"partial"},{"id":"Layer 5","remaining":"Chow-level pushforward and flat pullback (5.2), first Chern class (5.3), Gysin maps (5.5) onward, Hodge index and K-forms in 5.10","state":"partial"}],"readme_sha":"9855e7e87be1ad8403ceb9abe990176a2d306be20242fc8860b58fb9e2fe2413","roadmap":"SchemeAndStackFoundations","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4"}-->
# Status: SchemeAndStackFoundations

This file documents the status of the SchemeAndStackFoundations roadmap up until `c84fe6f` (2026-12-06T04:36:03Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All six layers are partial. Each has recognised theorems: fpqc descent of quasi-coherent modules, Serre vanishing for ample line bundles, the Kummer sequence, the Chow localization sequence and canonical-class-free Riemann–Roch on surfaces. None of the summits (Keel–Mori, Grothendieck duality, Schlessinger, de Jong, Grothendieck–Riemann–Roch) has begun.

### Named results

- **Fpqc descent of quasi-coherent modules**: quasi-coherent modules [form a stack for the fpqc topology](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Descent/QuasicoherentSheaf/Fpqc.html#TauCeti.AlgebraicGeometry.Descent.qcohPseudofunctor_isStack_fpqcTopology), so descent data along any fpqc covering are effective (Stacks 023T).
- **Serre vanishing for ample line bundles**: for `X` proper over a Noetherian ring and `L` ample, [the higher cohomology of `F ⊗ L^n` vanishes for large `n`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/Ample.html#TauCeti.AlgebraicGeometry.InvertibleSheaf.eventually_subsingleton_cohomology_tensor_tensorPow_of_isAmple) (Stacks 0B5U).
- **The Kummer sequence**: `0 → μ_n → 𝔾_m → 𝔾_m → 0` is exact [on the fppf site for every positive `n`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Sites/Big/Kummer.html#AlgebraicGeometry.Scheme.kummerSequence_fppf_shortExact), and already on the étale site when `n` is invertible.
- **The localization sequence for Chow groups**: for `Z` closed in `X` with open complement `U`, over a field, `CH_n(Z) → CH_n(X) → CH_n(U) → 0` is exact ([`exact_pushforward_restrict`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/Localization.html#TauCeti.AlgebraicGeometry.Chow.ChowGroup.exact_pushforward_restrict)).
- **Riemann–Roch on a surface, without the canonical class**: [`2χ(a) = 2χ(𝒪) + a · a + λ(a)`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/SurfaceIntersection/EulerCharacteristic.html#TauCeti.AlgebraicGeometry.Chow.two_mul_eulerCharBelow), with an additive form `λ` in place of `−K · a`. Adjunction has [the matching genus form](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/SurfaceIntersection/Adjunction.html#TauCeti.AlgebraicGeometry.Chow.two_mul_genus_sub_two).

### Notable definitions and infrastructure

- **Presentations of algebraic spaces.** [Every algebraic space is a quotient](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AlgebraicSpace/Presentation.html#TauCeti.AlgebraicGeometry.Spaces.IsAlgebraicSpace.exists_presentation) `U/R` of a scheme by an étale equivalence relation.
- **Derived categories of `𝒪_X`-modules.** The [total direct image](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Derived/TotalDirectImage.html#AlgebraicGeometry.Scheme.Hom.totalDirectImage) `Rf_*` and the [derived tensor–internal Hom adjunction](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Derived/InternalHom.html#TauCeti.AlgebraicGeometry.Coherent.derivedTensorInternalHomAdj) on unbounded complexes start §2.18 and the duality sections after it.
- **Positivity and ampleness.** [Ample classes are positive on curves](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/IntersectionNumber/Ample.html#TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple.intersectionNumber_pos). In dimension at most one, [positivity on every curve is equivalent to ampleness](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/Degree/Components.html#TauCeti.AlgebraicGeometry.LineBundleClass.isAmple_iff_intersectionNumber_pos_of_topologicalKrullDim_le_one). This is groundwork for Nakai–Moishezon.

### Roadmap coverage

All six layers are partial.

- **Layer 0.** It has §0.5, most of §§0.13–0.14, Hartogs extension (§0.6), linear Noether normalization (§0.7a), most of §0.24, and approximation of affine morphisms (§0.9). Still open:
  - Noetherian approximation of general quasi-compact quasi-separated schemes (§0.9);
  - the colimit form of `(R_p)^h` (§0.12) and Elkik's lifting (§0.14);
  - essential surjectivity in §0.23a, and affineness and integrality in §0.24;
  - §0.15, §§0.20–0.21 and §§0.25–0.26.
- **Layer 1.** §1.1 is proved for quasi-coherent modules. Presentations, quotient sheaves, representable torsors and stacks in groupoids are in place. The étale quotient theorem (§1.6), general fppf descent of quasi-finite morphisms (§1.2) and most of §§1.7–1.25 remain.
- **Layer 2.** §2.6 now has ample Serre vanishing alongside Serre's affineness criterion. It also has Leray, higher direct images and Kummer and Artin–Schreier exactness. Hilbert 90 (§2.11) and the duality sections from §2.19 on remain.
- **Layer 3.** It has genus invariance, the Picard groupoid, Picard excision with the units sequence (§3.4), `Pic(ℙⁿ) ≅ ℤ`, and §3.6's period and index. Open are:
  - the affine-or-projective dichotomy (§3.1);
  - vector-bundle Riemann–Roch and Serre duality on curves (§3.3);
  - the Weil comparison `picardToClassGroup` (§3.4);
  - `Pic⁰` as the Jacobian (§3.6);
  - §3.5 and §§3.7–3.8.
- **Layer 4.** It has thickenings, `Spf`, exact formal completion over an affine Noetherian base, regular schemes, strict normal crossings divisors and Chow's lemma over an affine base. For smooth morphisms it also has the torsor of lifts with its obstruction class. Missing are the formally smooth criterion, deformation functors, formal functions, algebraization and `nc_to_snc`.
- **Layer 5.** It has Chow groups, the divisor class comparison, the localization sequence, normal cones of regular immersions and the degree of zero-cycle classes. On surfaces it has the canonical-class-free Riemann–Roch and adjunction, and torsion-free numerical equivalence. Chow-level pushforward and pullback, Chern classes, Gysin maps and Hodge index are missing.

## The frontier

- **Hilbert 90 (§2.11).** What remains is `H¹(X_ét, 𝔾_m) ≅ Pic(X)`, then the `μ_n`-cohomology sequences it feeds.
- **Proper pushforward and flat pullback on Chow groups (§5.2).** Both exist on cycles, and the degree of zero-cycles respects rational equivalence on proper schemes. The general compatibility and the base-change square remain.
- **Hodge index (§5.10).** The surface pairing, Riemann–Roch without `K` and torsion-freeness of `Num` are in place. The README's route needs surface Riemann–Roch with Serre duality (§2.20). Finite generation of `Num` is also open.
- **The étale quotient theorem (§1.6).** What remains is that `U/R` is an algebraic space with `h_U → U/R` an étale atlas.
- **Smooth equals formally smooth (§4.1).** Lifts along smooth morphisms already form a torsor with an obstruction class. What remains is the criterion for morphisms locally of finite presentation, and its étale analogue.
