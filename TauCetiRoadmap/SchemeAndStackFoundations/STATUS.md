<!--tauceti-status:v1 {"roadmap":"SchemeAndStackFoundations","to_sha":"b16b8b6a77a5b05b2b5aa227d5e876bfd14acfc4","ts":"2026-12-01T09:24:32Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"0.9 non-affine approximation, 0.12 colimit form, 0.14 Elkik, 0.15, 0.20-0.21, 0.23a, affineness and integrality in 0.24, 0.25-0.26","state":"partial"},{"id":"Layer 1","remaining":"general fppf descent of quasi-finite morphisms and spaces (1.2), the etale quotient theorem (1.6), most of 1.7-1.25","state":"partial"},{"id":"Layer 2","remaining":"Hilbert 90 (2.11), ample Serre vanishing (2.6), duality from 2.19 on","state":"partial"},{"id":"Layer 3","remaining":"affine-or-projective dichotomy (3.1), vector-bundle Riemann-Roch (3.3), Weil comparison (3.4), Pic0 as Jacobian (3.6), 3.5, 3.7-3.8","state":"partial"},{"id":"Layer 4","remaining":"lifting criterion (4.1), deformation functors (4.3), formal functions and algebraization (4.9-4.10), generic flatness and Chow over Noetherian base (4.12)","state":"partial"},{"id":"Layer 5","remaining":"Chow-level pushforward and flat pullback (5.2), first Chern class (5.3), deformation to the normal cone and Gysin maps (5.5) onward","state":"partial"}],"readme_sha":"9855e7e87be1ad8403ceb9abe990176a2d306be20242fc8860b58fb9e2fe2413","roadmap":"SchemeAndStackFoundations","to_sha":"b16b8b6a77a5b05b2b5aa227d5e876bfd14acfc4"}-->
# Status: SchemeAndStackFoundations

This file documents the status of the SchemeAndStackFoundations roadmap up until `b16b8b6` (2026-12-01T09:24:32Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All six layers are partial. Descent, cohomology and Chow groups each have recognised theorems, among them fpqc descent of quasi-coherent modules, the Kummer sequences and the localization sequence. None of the summits (Keel–Mori, Grothendieck duality, Schlessinger, de Jong, Grothendieck–Riemann–Roch) has begun.

### Named results

- **Fpqc descent of quasi-coherent modules**: quasi-coherent modules [form a stack for the fpqc topology](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Descent/QuasicoherentSheaf/Fpqc.html#TauCeti.AlgebraicGeometry.Descent.qcohPseudofunctor_isStack_fpqcTopology), so descent data along any fpqc covering are effective (Stacks 023T).
- **Serre's criterion for affineness**: a quasi-compact scheme is affine exactly when `H¹` of every quasi-coherent ideal sheaf vanishes, equivalently when all higher quasi-coherent cohomology vanishes ([`isAffine_tfae`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/AffinenessCriterion.html#AlgebraicGeometry.Scheme.isAffine_tfae)).
- **The Kummer sequence**: `0 → μ_n → 𝔾_m → 𝔾_m → 0` is exact [on the fppf site for every positive `n`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Sites/Big/Kummer.html#AlgebraicGeometry.Scheme.kummerSequence_fppf_shortExact), and already on the étale site when `n` is invertible.
- **The localization sequence for Chow groups**: for `Z` closed in `X` with open complement `U`, over a field, `CH_n(Z) → CH_n(X) → CH_n(U) → 0` is exact ([`exact_pushforward_restrict`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/Localization.html#TauCeti.AlgebraicGeometry.Chow.ChowGroup.exact_pushforward_restrict)).
- **Normal cone of a regular immersion**: the normal cone of a regular immersion [is its normal bundle](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/NormalCone/Regular/NormalBundle.html#AlgebraicGeometry.Scheme.Hom.IsRegularImmersion.normalConeOverIsoTotalSpaceScheme) `(I/I²)^∨` (Fulton, Appendix B.7.1).

### Notable definitions and infrastructure

- **Presentations of algebraic spaces.** [Every algebraic space is a quotient](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AlgebraicSpace/Presentation.html#TauCeti.AlgebraicGeometry.Spaces.IsAlgebraicSpace.exists_presentation) `U/R` of a scheme by an étale equivalence relation. Quotient sheaves are invariant under fppf restriction of the relation.
- **Derived categories of `𝒪_X`-modules.** The [total direct image](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Derived/TotalDirectImage.html#AlgebraicGeometry.Scheme.Hom.totalDirectImage) `Rf_*` and the [derived tensor–internal Hom adjunction](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Derived/InternalHom.html#TauCeti.AlgebraicGeometry.Coherent.derivedTensorInternalHomAdj) on unbounded complexes are the starting point for §2.18 and the duality sections after it.
- **Torsors and `H¹`.** For an abelian sheaf, [torsor classes are `H¹`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/NonabelianCohomology/SheafH.html#CategoryTheory.Sheaf.NonabelianH1.equivSheafH), compatibly with pullback along morphisms of sites. Torsors and contracted products under affine group schemes are representable, and étale torsors over a field are [continuous Galois cohomology classes](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FiniteEtale/Galois/Torsor.html#TauCeti.FiniteEtaleScheme.nonabelianH1EquivGalois).

### Roadmap coverage

All six layers are partial.

- **Layer 0.** It has §0.5, most of §§0.13–0.14, coherent Hartogs extension across depth at least two (§0.6), geometric linear Noether normalization (§0.7a) and most of §0.24's reflection list for perfection. Still open:
  - non-affine Noetherian approximation (§0.9);
  - the colimit form of `(R_p)^h` (§0.12) and Elkik's lifting (§0.14);
  - essential surjectivity in §0.23a;
  - affineness and integrality in §0.24;
  - §0.15, §§0.20–0.21 and §§0.25–0.26.
- **Layer 1.** §1.1's statement for quasi-coherent modules is proved, as is the stack of sheaves of sets. It also has §1.5's quotient sheaf with fppf restriction, §1.6's presentation, representable torsors and contracted products, and stacks in groupoids. Still open:
  - general fppf descent of quasi-finite morphisms and of spaces (§1.2);
  - the étale quotient theorem (§1.6);
  - most of §§1.7–1.25.
- **Layer 2.** It has the Leray and Čech-to-cohomology spectral sequences with Leray acyclicity (§2.2) and torsor pullback (§2.3). It also has higher direct images, Serre's criterion, big-site modules (§2.9), Kummer and Artin–Schreier exactness (§2.11) and derived-category foundations. Still open:
  - Hilbert 90 (§2.11);
  - ample Serre vanishing (§2.6);
  - the duality sections from §2.19 on.
- **Layer 3.** It has genus invariance, part of §3.3, the Picard groupoid, and §3.6's period, index and canonical point. Still open:
  - the affine-or-projective dichotomy (§3.1);
  - vector-bundle Riemann–Roch and Serre duality on curves (§3.3);
  - the Weil comparison (§3.4);
  - `Pic⁰` as the Jacobian (§3.6);
  - §3.5 and §§3.7–3.8.
- **Layer 4.** It has thickenings, the coefficient category, `Spf`, formal completion, strict transforms, regular schemes, and Chow's lemma over an affine base. It lacks the lifting criterion, deformation functors, formal functions and algebraization.
- **Layer 5.** It has Chow groups, the divisor class comparison, the localization sequence, functorial flat pullback of cycles, normal cones of regular immersions and numerical equivalence on surfaces. It lacks Chow-level pushforward and pullback, Chern classes and Gysin maps.

## The frontier

- **Hilbert 90 (§2.11).** What remains is `H¹(X_ét, 𝔾_m) ≅ Pic(X)`, then the `μ_n`-cohomology sequences it feeds.
- **The étale quotient theorem (§1.6).** Presentations and fppf restriction of quotient sheaves are in place. What remains is that `U/R` is an algebraic space with `h_U → U/R` an étale atlas.
- **Proper pushforward and flat pullback on Chow groups (§5.2).** Both exist on cycles. What remains is compatibility with rational equivalence and the base-change square.
- **Deformation to the normal cone (§5.5).** The normal-cone identification is in place. The deformation space, specialization and refined Gysin maps remain, and they need §5.2 and the first Chern class (§5.3).
- **Fppf descent of quasi-finite morphisms (§1.2).** Descent is proved for quasi-affine schemes over an affine base. What remains is arbitrary fppf coverings, then descent of algebraic spaces.
