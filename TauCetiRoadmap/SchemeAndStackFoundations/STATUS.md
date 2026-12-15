<!--tauceti-status:v1 {"roadmap":"SchemeAndStackFoundations","to_sha":"70fb755e0776a053b84cda67f170d87bb5b361d8","ts":"2026-12-12T18:19:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"general Noetherian approximation (0.9), Elkik (0.14), Néron–Popescu (0.15), most of 0.20–0.21, 0.23a, 0.25–0.26","state":"partial"},{"id":"Layer 1","remaining":"fppf descent of quasi-finite morphisms (1.2), the étale quotient theorem (1.6), most of 1.7–1.25","state":"partial"},{"id":"Layer 2","remaining":"Hilbert 90 on the small étale site (2.11), Tor-independent base change and perfect generation (2.18), duality from 2.19 on","state":"partial"},{"id":"Layer 3","remaining":"det and dual degrees and Serre duality on curves (3.3), affine-or-projective (3.1), Weil comparison (3.4), 3.5, Pic0 as Jacobian, 3.7, Omega^1 in 3.8","state":"partial"},{"id":"Layer 4","remaining":"smooth iff formally smooth for schemes (4.1), deformation functors (4.3), formal functions and algebraization (4.9–4.10), nc_to_snc (4.17)","state":"partial"},{"id":"Layer 5","remaining":"proper pushforward and flat pullback on Chow groups (5.2), first Chern class (5.3), deformation to the normal cone and Gysin maps (5.5) onward, Hodge index","state":"partial"}],"readme_sha":"4e0e21a7346fe89c24387a10ac0d5c7e19848db5f3ad40e183608405af61674f","roadmap":"SchemeAndStackFoundations","to_sha":"70fb755e0776a053b84cda67f170d87bb5b361d8"}-->
# Status: SchemeAndStackFoundations

This file documents the status of the SchemeAndStackFoundations roadmap up until `70fb755` (2026-12-12T18:19:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All six layers are partial, and each has recognised theorems. None of the summits has been started: Keel–Mori, Grothendieck duality, Schlessinger, de Jong and Grothendieck–Riemann–Roch.

### Named results

- **Fpqc descent of quasi-coherent modules** — quasi-coherent modules [form a stack for the fpqc topology](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Descent/QuasicoherentSheaf/Fpqc.html#TauCeti.AlgebraicGeometry.Descent.qcohPseudofunctor_isStack_fpqcTopology), so descent data along fpqc coverings are effective (Stacks 023T).
- **Serre vanishing for ample line bundles** — for `X` proper over a Noetherian ring and `L` ample, [the higher cohomology of `F ⊗ L^n` vanishes for large `n`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/Ample.html#TauCeti.AlgebraicGeometry.InvertibleSheaf.eventually_subsingleton_cohomology_tensor_tensorPow_of_isAmple) (Stacks 0B5U).
- **Line bundles are `𝔾_m`-torsors** — for any topology between Zariski and fpqc, [the frame torsor `Isom(𝒪_S, L)` gives a bijection](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/FrameTorsor.html#TauCeti.AlgebraicGeometry.LineBundleClass.frameTorsorClass_bijective) from line bundle classes onto classes of `𝔾_m`-torsors on the big site.
- **The degree of a tensor product of vector bundles** — on a proper integral curve, possibly singular, [`deg(E ⊗ V) = r · deg V + s · deg E`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/VectorBundle/Degree.html#TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree_tensor_of_isCurveOver) (Stacks 0AYX).
- **Riemann–Roch on a surface, without the canonical class** — [`2χ(a) = 2χ(𝒪) + a · a + λ(a)`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/SurfaceIntersection/EulerCharacteristic.html#TauCeti.AlgebraicGeometry.Chow.two_mul_eulerCharBelow), where an additive form `λ` takes the place of `−K · a`.

### Notable definitions and infrastructure

- **Stackification and 2-fibre products.** Stackification has [its 2-categorical universal property](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/Stackification/Universal.html#TauCeti.Stack.stackificationUniversal) (Stacks 02ZN, 0435), and [the stackification of a prestack is a stack](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/Stackification/IsStack.html#TauCeti.Stack.isStack_stackification). Fppf stacks in groupoids have [2-fibre products](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Stack/TwoFiberProduct.html#TauCeti.AlgebraicGeometry.StackInGroupoids.twoFiberProduct), from which inertia is built, and pseudo-limits.
- **Derived categories of `𝒪_X`-modules.** The [total direct image](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Derived/TotalDirectImage.html#AlgebraicGeometry.Scheme.Hom.totalDirectImage) `Rf_*` has open base change, and there is a derived tensor–internal Hom adjunction.
- **Pseudo-coherence.** Beyond the affine criterion and flat pullback, on locally Noetherian schemes pseudo-coherence [is just finite type](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/PseudoCoherent/Noetherian.html#AlgebraicGeometry.Scheme.Modules.isPseudoCoherent_iff_isFiniteType), giving finite free resolutions of coherent sheaves on affine Noetherian schemes.

### Roadmap coverage

- **Layer 0** has:
  - pseudo-coherence (§0.5) and Hartogs (§0.6)
  - linear Noether normalization (§0.7a)
  - affine approximation (§0.9)
  - the henselization strand through most of §§0.13–0.14
  - most of §0.24.

  Still open: general Noetherian approximation, Elkik's lifting, Néron–Popescu (§0.15), most of §§0.20–0.21, §0.23a and §§0.25–0.26.
- **Layer 1** has:
  - §1.1 for quasi-coherent modules
  - presentations of algebraic spaces and quotient sheaves
  - §1.15's frame-torsor bijection
  - most of §1.18: stackification with its universal property, 2-fibre products and pseudo-limits.

  Still open: fppf descent of quasi-finite morphisms (§1.2), the étale quotient theorem (§1.6) and most of §§1.7–1.25.
- **Layer 2** has:
  - Leray, higher direct images, Serre's affineness criterion and ample vanishing
  - the cohomology of projective space, including top-degree duality
  - Kummer and Artin–Schreier exactness, torsor classes as `H¹`
  - the start of §2.18.

  Still open: Hilbert 90 (§2.11), Tor-independent base change and perfect generation (§2.18), and duality from §2.19 on.
- **Layer 3** has:
  - genus invariance, Picard groupoids and excision, `Pic(ℙⁿ) ≅ ℤ`
  - period and index (§3.6)
  - most of §3.3's degree API: additivity, tensor, pullback, base change, twists and elementary modifications on curves.

  Still open: determinants, duals and Serre duality in §3.3, the affine-or-projective dichotomy (§3.1), the Weil comparison (§3.4), §3.5, `Pic⁰` as the Jacobian, §3.7 and most of §3.8.
- **Layer 4** has thickenings, `Spf`, regular schemes, strict normal crossings divisors, Chow's lemma over an affine base, and the torsor of lifts. Missing: the formally smooth criterion for schemes, deformation functors, formal functions, algebraization and `nc_to_snc`.
- **Layer 5** has:
  - Chow groups, pushforward along closed immersions and the localization sequence
  - flat pullback of cycles, normal cones of regular immersions, degrees of zero-cycles
  - Riemann–Roch and adjunction on surfaces without `K`.

  Missing: proper pushforward and flat pullback on Chow groups, Chern classes, deformation to the normal cone, Gysin maps and Hodge index.

## The frontier

- **Vector bundles on curves (§3.3).** Of the degree API, `deg det E = deg E` and `deg E^∨ = −deg E` remain. Serre duality on Cohen–Macaulay curves then needs §2.20's dualising module.
- **Invariant differentials (§3.8).** The diagonal's conormal sheaf is identified with the pullback of the identity section's. What remains is to identify the diagonal's conormal sheaf with `Ω¹_{G/S}`.
- **Hilbert 90 (§2.11).** The line bundle–torsor bijection must still be shown to respect the group laws. Then `H¹(X_ét, 𝔾_m) ≅ Pic(X)` on the small étale site.
- **Proper pushforward and flat pullback on Chow groups (§5.2).** Chow groups push forward only along closed immersions; proper pushforward, flat pullback on classes and the base-change square remain.
- **Tor-independent base change (§2.18).** Beyond open base change: `Lg^* Rf_* K ≅ Rf'_* Lg'^* K` for a Tor-independent square, the derived projection formula, and perfect generation.
