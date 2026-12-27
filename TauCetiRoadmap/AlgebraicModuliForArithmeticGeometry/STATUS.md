<!--tauceti-status:v1 {"roadmap":"AlgebraicModuliForArithmeticGeometry","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Grassmannian tangent sheaf, flag smoothness, twist cohomology on P(E), coherent Serre generation, very-ampleness criteria, Hilbert polynomials, Chow, scheme-level loci","state":"partial"},{"id":"Layer 2","remaining":"Hilbert functors, Hom and Isom schemes, automorphism group schemes, the Grassmannian embedding of Quot, dévissage via Chow","state":"partial"},{"id":"Layer 3","remaining":"§3.3 chosen-pullback comparison, algebraic-space descent, relative Hom and Weil restriction of §3.4","state":"partial"},{"id":"Layer 4","remaining":"the lifting gerbe as a banded gerbe, the H2 classification, neutral self-equivalences, root and finite-stage gerbes, affine normal quotients","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"the G-ring approximation theorems and common etale neighbourhoods of section 6.1","state":"partial"},{"id":"Layer 7","remaining":"everything on algebraic spaces: Artin's criteria, rank loci, Picard stacks and sheaves, analytification","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"the log de Rham complex and its tensor and Frobenius-splitting results, algebraic vanishing, numerical boundedness, the resolution comparisons","state":"partial"}],"readme_sha":"7218bd488b99bf21ddb4c37e98077d8500ebf4f87504c3a5148de0a9ef10036e","roadmap":"AlgebraicModuliForArithmeticGeometry","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: AlgebraicModuliForArithmeticGeometry

This file documents the status of the AlgebraicModuliForArithmeticGeometry roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete. Layer 4's gerbe theory is the most developed: change of band now has its coherences, and lifts of torsors form a stack. Layer 1's Grassmannians are now smooth, and Layer 3 has more descent than earlier reports recorded. Layers 2, 6, 7 and 9 are partial. Layers 5 and 8 have not begun.

### Named results

- **The neutralization equivalence**: an object x of an A-gerbe over the terminal object makes `y ↦ Isom(x|U, y)` a band-preserving equivalence with the stack of A-torsors, and it sends x to the trivial torsor (Olsson, Remark 31.5; [`neutralizationTorsorEquivalence`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/IsomTorsor/Neutralization.html#CategoryTheory.Pseudofunctor.AbelianBanding.neutralizationTorsorEquivalence)).
- **The universal property of change of band**: for `φ : A → B` and an A-gerbe F, precomposition with `F → φ_* F` is an equivalence from band-preserving morphisms `φ_* F → G` to φ-compatible morphisms `F → G` (Olsson, Theorem 31.7; [`changeBandUniversal`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/ChangeBand/Stackification.html#CategoryTheory.Pseudofunctor.AbelianBanding.changeBandUniversal)).
- **Smoothness of Grassmannians**: the Grassmannian of a vector bundle of constant rank n is smooth over the base of relative dimension k(n−k) ([`smoothOfRelativeDimension_grassmannianToBase`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Grassmannian/Relative/Smooth.html#TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.smoothOfRelativeDimension_grassmannianToBase)).
- **Line bundles as 𝔾_m-torsors**: the groupoid of invertible sheaves is equivalent to the category of 𝔾_m-torsors, with tensor powers matching the Kummer power map ([`frameTorsorEquivalence`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/FrameTorsor/Equivalence.html#AlgebraicGeometry.Scheme.Modules.frameTorsorEquivalence)).
- **Faithful flatness of Hopf inclusions**: over any field, an injective map of commutative Hopf algebras is faithfully flat ([`faithfullyFlat_of_injective`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/CommHopfAlgCat/Injective.html#CommHopfAlgCat.Hom.faithfullyFlat_of_injective)).

### Notable definitions and infrastructure

- **Gerbes, bandings and their operations**: the [gerbe predicate](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/IsGerbe.html#CategoryTheory.Pseudofunctor.IsGerbe) and [abelian bandings](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/Banding.html#CategoryTheory.Pseudofunctor.AbelianBanding) support Isom torsors, the stackified change of band and the [contracted sum](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/ChangeBand/ContractedSum.html#CategoryTheory.Pseudofunctor.AbelianBanding.contractedSum) of finitely many A-gerbes.
- **The stack of lifts of a torsor**: for `φ : B → D` and a D-torsor P, the lifts of P [form a stack](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/NonabelianCohomology/LiftingGerbe/Pseudofunctor.html#CategoryTheory.Sheaf.Torsor.isStack_liftingPseudofunctor), the carrier of §4.3's lifting gerbe.
- **Relative Grassmannians, projective bundles and flags**: the [relative Grassmannian](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Grassmannian/Relative/Basic.html#AlgebraicGeometry.Scheme.Modules.grassmannian) of a quasi-coherent sheaf is proper and commutes with base change. Its rank-one case [is the projective bundle](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Grassmannian/Relative/RankOne.html#AlgebraicGeometry.Scheme.Modules.grassmannianOneIso) `P(E)`, and the flag bundle is [closed in a product of Grassmannians](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Schubert/RelativeFlag/Product.html#AlgebraicGeometry.Scheme.Modules.isClosedImmersion_flagBundleToGrassmannianProduct).

### Roadmap coverage

- **Layer 4** is partial.
  - Done: gerbes, the intrinsic band, the band-morphism equivalence theorem, change of band with its universal property and coherences, contracted sums, BA with its band, the neutralization equivalence, and the stack of lifts.
  - Missing: the lifting gerbe as a kernel-banded gerbe, the `H²` classification, self-equivalences of neutral gerbes, root gerbes as gerbes (the μ_n banding exists), and the finite-stage and affine-quotient sections (§§4.4–4.5).
- **Layer 1** is partial.
  - Done: the projective bundle, `Gr_1(E) ≅ P(E)`, Hilbert–Serre, basic relative very ampleness, coherent Grassmannians (smooth of dimension k(n−k) for vector bundles), and flag bundles closed in products of Grassmannians.
  - Missing: the tangent sheaf `Hom(K, Q)`, smoothness of flag bundles, the cohomology of twists on `P(E)` (only a cohomological-dimension bound is present), Serre generation for coherent sheaves (proved only for line bundles), the very-ampleness criteria, Hilbert polynomials of families, Chow parameters, and the scheme-level rank, incidence and Frobenius loci (ring-level rank and incidence ideals exist).
- **Layer 3** is partial.
  - Done: §3.2's tensor-overlap comparison with coalgebras, faithfully flat descent of quasi-coherent modules on affine schemes, and descent of finite presentation. Also done: [fpqc descent of finite local freeness](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Descent/FiniteLocallyFreeSheaf/Fpqc.html#AlgebraicGeometry.Scheme.Modules.isFiniteLocallyFree_of_mem_fpqcTopology) and of invertibility, and a polarized descent theorem along fpqc covers.
  - Missing: the §3.3 comparison with chosen-pullback descent data, descent for algebraic spaces, and §3.4's relative Hom and Weil restriction.
- **Layer 9** is partial: relative SNC divisors and Cartier separation are done; the log de Rham complex, the vanishing results and numerical boundedness are missing.
- **Layers 2, 6 and 7** each have first pieces: dévissage, the Artin approximation predicate, and a scheme Picard presheaf with the Picard groupoid's `π₀` and `π₁`.
- **Layers 5 and 8** are untouched.

## The frontier

- **The lifting gerbe** (§4.3): the lifts form a stack, exist locally, are locally isomorphic and have the kernel as automorphisms; what remains is to package them as an A-banded gerbe.
- **Root gerbes** (§4.3): the μ_n banding and the 𝔾_m-torsor description of powers are in place; identifying roots with the Kummer lifting gerbe waits on the item above.
- **The `H²` classification** (§4.3): the injective boundary bijection, the class of a gerbe and the bijection itself.
- **Smoothness of flag bundles and the Grassmannian tangent sheaf** (§1.3): the relative dimension of flag bundles, and `T = Hom(K, Q)` for Grassmannians.
- **The chosen-pullback comparison** (§3.3): match tensor-overlap data with Mathlib's descent data on chosen affine pullbacks.
