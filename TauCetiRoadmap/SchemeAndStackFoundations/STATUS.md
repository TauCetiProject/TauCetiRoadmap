<!--tauceti-status:v1 {"roadmap":"SchemeAndStackFoundations","to_sha":"a1cd4412025a85f6b77e5ab9b98e126f199a10c2","ts":"2026-12-14T21:30:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"general Noetherian approximation, Elkik's lifting in general (0.14), Néron–Popescu (0.15), most of 0.20–0.21, 0.23a, 0.25–0.26","state":"partial"},{"id":"Layer 1","remaining":"fppf descent of quasi-finite morphisms (1.2), the étale quotient theorem (1.6), most of 1.7–1.25","state":"partial"},{"id":"Layer 2","remaining":"étale Hilbert 90 (2.11), Tor-independent base change and perfect generation (2.18), duality from 2.19 on","state":"partial"},{"id":"Layer 3","remaining":"det and dual degrees and Serre duality on curves (3.3), affine-or-projective (3.1), norms (3.5), Pic0 as Jacobian, 3.7, Omega^1 in 3.8","state":"partial"},{"id":"Layer 4","remaining":"smooth iff formally smooth for schemes (4.1), Schlessinger's theorem (4.4), formal functions and algebraization (4.9–4.10), nc_to_snc (4.17)","state":"partial"},{"id":"Layer 5","remaining":"proper pushforward and flat pullback on Chow groups (5.2), first Chern class (5.3), deformation to the normal cone and Gysin maps (5.5) onward, Hodge index","state":"partial"}],"readme_sha":"4e0e21a7346fe89c24387a10ac0d5c7e19848db5f3ad40e183608405af61674f","roadmap":"SchemeAndStackFoundations","to_sha":"a1cd4412025a85f6b77e5ab9b98e126f199a10c2"}-->
# Status: SchemeAndStackFoundations

This file documents the status of the SchemeAndStackFoundations roadmap up until `a1cd441` (2026-12-14T21:30:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All six layers are partial, and each has recognised theorems. None of the summits has been reached: Keel–Mori, Grothendieck duality, Schlessinger's theorem, de Jong's alterations and Grothendieck–Riemann–Roch.

### Named results

- **Fpqc descent of quasi-coherent modules** — quasi-coherent modules [form a stack for the fpqc topology](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Descent/QuasicoherentSheaf/Fpqc.html#TauCeti.AlgebraicGeometry.Descent.qcohPseudofunctor_isStack_fpqcTopology) (Stacks 023T).
- **Serre vanishing for ample line bundles** — for `X` proper over a Noetherian ring and `L` ample, [the higher cohomology of `F ⊗ L^n` vanishes for large `n`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/Ample.html#TauCeti.AlgebraicGeometry.InvertibleSheaf.eventually_subsingleton_cohomology_tensor_tensorPow_of_isAmple) (Stacks 0B5U).
- **Line bundles are `𝔾_m`-torsors, as monoids** — for any topology between Zariski and fpqc, `L ↦ Isom(𝒪_S, L)` is [an isomorphism of monoids](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/FrameTorsor/Tensor.html#TauCeti.AlgebraicGeometry.LineBundleClass.frameTorsorClassMulEquiv) from line bundle classes under tensor product to `𝔾_m`-torsor classes under contracted product.
- **The period criterion for `Picᵈ`** — [`Picᵈ_{X/S}` is the trivial `Pic⁰_{X/S}`-torsor exactly when the period divides `d`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/PicardFunctor/ComponentTorsor/Trivialization.html#TauCeti.AlgebraicGeometry.exists_isModHom_iso_picardComponent_iff) (Poonen–Stoll, §2).
- **Riemann–Roch on a surface, without the canonical class** — [`2χ(a) = 2χ(𝒪) + a · a + λ(a)`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/SurfaceIntersection/EulerCharacteristic.html#TauCeti.AlgebraicGeometry.Chow.two_mul_eulerCharBelow), where an additive form `λ` takes the place of `−K · a`.

### Notable definitions and infrastructure

- **Stackification and 2-fibre products.** Stackification has [its 2-categorical universal property](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/Stackification/Universal.html#TauCeti.Stack.stackificationUniversal), and fppf stacks in groupoids have [2-fibre products](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Stack/TwoFiberProduct.html#TauCeti.AlgebraicGeometry.StackInGroupoids.twoFiberProduct) and pseudo-limits.
- **Derived categories of `𝒪_X`-modules.** The [total direct image](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Derived/TotalDirectImage.html#AlgebraicGeometry.Scheme.Hom.totalDirectImage) `Rf_*` has open base change, and there is a derived tensor–internal Hom adjunction. [Pseudo-coherent complexes](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/PseudoCoherent/Complex.html#TauCeti.AlgebraicGeometry.PseudoCoherence.IsPseudoCoherentComplex) are local and lie in `D_QCoh`, and on affine schemes derived global sections on `D_QCoh` are t-exact.
- **Deformation functors.** On the Artinian coefficient category there are [deformation functors](https://taucetiproject.org/docs/TauCeti/RingTheory/Deformation/PredeformationFunctor.html#TauCeti.Deformation.PredeformationFunctor.IsDeformationFunctor) satisfying Schlessinger's (H1), (H2) and (H4), with versality and [hulls](https://taucetiproject.org/docs/TauCeti/RingTheory/Deformation/Hull.html#TauCeti.Deformation.IsHull).

### Roadmap coverage

- **Layer 0** has pseudo-coherence (§0.5), Hartogs (§0.6), linear Noether normalization (§0.7a), affine approximation (§0.9), most of the henselization strand in §§0.13–0.14, and most of §0.24. Still open: general Noetherian approximation, Elkik's lifting beyond the case of free differentials, Néron–Popescu (§0.15), most of §§0.20–0.21, §0.23a and §§0.25–0.26.
- **Layer 1** has §1.1 for quasi-coherent modules, presentations of algebraic spaces and quotient sheaves, §1.15's frame torsors (now multiplicative), and most of §1.18. Still open: fppf descent of quasi-finite morphisms (§1.2), the étale quotient theorem (§1.6) and most of §§1.7–1.25.
- **Layer 2** has Leray with its edge maps, higher direct images, Serre's affineness criterion and ample vanishing. It also has the cohomology of projective space with top-degree duality, Kummer and Artin–Schreier exactness, Nisnevich base change, [local cohomology as derived torsion](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/LocalCohomology/RightDerived.html#localCohomology.isoRightDerivedTorsionFunctor) (§2.7), and the start of §2.18. Still open: étale Hilbert 90 (§2.11), Tor-independent base change and perfect generation (§2.18), and duality from §2.19 on.
- **Layer 3** has:
  - genus invariance, `Pic(ℙⁿ) ≅ ℤ` and Picard excision
  - the Weil comparison for locally factorial schemes
  - most of §3.3's degree API
  - period and index for `Picᵈ` (§3.6)
  - the conormal form of §3.8.

  Still open: the degrees of determinants and duals and Serre duality on curves (§3.3), the affine-or-projective dichotomy (§3.1, of which the normalization criterion is a step), §3.5, `Pic⁰` as the Jacobian, §3.7, and `Ω¹` in §3.8.
- **Layer 4** has thickenings, `Spf`, regular schemes, strict normal crossings divisors, Chow's lemma over an affine base, the torsor of lifts, and §§4.2–4.4's deformation-functor definitions. Missing: the formally smooth criterion for schemes (§4.1), Schlessinger's theorem, formal functions, algebraization and `nc_to_snc`.
- **Layer 5** has Chow groups with pushforward along closed immersions and the localization sequence. It also has flat pullback of cycles, normal cones, Fulton's norm formula for principal cycles, and Riemann–Roch and adjunction on surfaces without `K`. Missing: proper pushforward and flat pullback on Chow groups, Chern classes, deformation to the normal cone, Gysin maps and Hodge index.

## The frontier

- **Proper pushforward on Chow groups (§5.2).** [The norm formula for principal cycles](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AlgebraicCycle/Principal/Norm.html#AlgebraicGeometry.Scheme.Hom.map_height_div_eq_div_norm) is in place. Proper pushforward must still be shown to preserve rational equivalence, then flat pullback on classes and the base-change square.
- **Étale Hilbert 90 (§2.11).** The line bundle–torsor correspondence is now a monoid isomorphism. What remains is `H¹(X_ét, 𝔾_m) ≅ Pic(X)` and the Zariski and fppf comparisons.
- **Vector bundles on curves (§3.3).** `deg det E = deg E` and `deg E^∨ = −deg E` remain; Serre duality on curves then needs §2.20's dualising module.
- **Curves are affine or projective (§3.1).** Affineness is now reduced to the normalization in dimension at most one. The dichotomy `isAffine_or_isProper` and projectivity of proper curves remain.
- **Schlessinger's theorem (§4.4).** Hulls and versality are defined; (H3), the existence of hulls under (H1)–(H3) and the prorepresentability criterion are not in the tree.
