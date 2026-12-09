<!--tauceti-status:v1 {"roadmap":"FukayaTheory","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"weak bounding cochains and potentials, homogeneous pieces and word coalgebra, curved modules, filtered functors (FK0.3), unit cells and strict model (FK0.4)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"42c752f8b547c71ffcae43519b388df07fd918770e756da95260227097a9dc19","roadmap":"FukayaTheory","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: FukayaTheory

This file documents the status of the FukayaTheory roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 0, the algebra underneath the curved Fukaya category, has begun. Within it, curved `A∞` algebras and categories, convergence of insertions, and localization of Novikov coefficients are in place. Weak bounding cochains, filtered functors and the unit-cell theory have not started. Nothing has landed for the geometric layers 1–9 (branes, domains, regularity, counts, virtual chains, the monotone and general categories, computations, continuation).

### Named results

- **The curved Stasheff identity in arity one** — in a [curved `A∞` algebra](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/AInfinity/Curved/Algebra.html#TauCeti.CurvedAInfinityAlgebra), [`m₁²(a) = m₂(a, m₀) − m₂(m₀, a)`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/AInfinity/Curved/Algebra.html#TauCeti.CurvedAInfinityAlgebra.differential_differential), with the [many-object form](https://taucetiproject.org/docs/TauCeti/CategoryTheory/AInfinity/Curved/Basic.html#TauCeti.CurvedAInfinityCategory.m_one_m_one) for morphisms between objects of different curvature.
- **Scalar curvature gives a complex** — with a strict unit and curvature `λe`, the two curvature terms cancel and [`m₁` squares to zero](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/AInfinity/Curved/Algebra.html#TauCeti.CurvedAInfinityAlgebra.StrictUnit.differential_differential_eq_zero_of_curvature_eq_smul). This is the one-object case of the fixed-potential mechanism.
- **Uncurved is curved with zero curvature** — `A∞` categories are [equivalent to curved `A∞` categories of curvature zero](https://taucetiproject.org/docs/TauCeti/CategoryTheory/AInfinity/Curved/Basic.html#TauCeti.AInfinityCategory.equivCurvatureEqZero), and the curved opposite and DG truncation restrict to the existing uncurved ones.
- **Convergence of insertions** — on a complete energy-filtered module, operations with the nonnegative energy bound have [summable insertion series](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/AInfinity/Insertion.html#TauCeti.summable_insertionTerm) for a positive-energy `b`. The [Maurer–Cartan series converges](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/AInfinity/Algebra/MaurerCartan/Series.html#TauCeti.AInfinityAlgebra.hasSum_maurerCartanSeries) and agrees with the truncated sum.
- **`Λ_loc` as a localization of `Λ₀`** — after the action-weighted extension, the full Novikov ring is [the localization of its nonnegative subring at the monomials `T^r`](https://taucetiproject.org/docs/TauCeti/RingTheory/NovikovSeries/Localization.html#TauCeti.NovikovSeries.isLocalization_monomialSubmonoid_map_inr), and lattice multilinear maps [extend uniquely](https://taucetiproject.org/docs/TauCeti/RingTheory/NovikovModule/Lattice/Multilinear.html#TauCeti.NovikovModule.existsUnique_localizeMultilinear) to the localized modules, assuming each source cutoff has a lift in every orbit.

### Notable definitions and infrastructure

- The [curved `A∞` category](https://taucetiproject.org/docs/TauCeti/CategoryTheory/AInfinity/Curved/Basic.html#TauCeti.CurvedAInfinityCategory) on a graded linear quiver, with strict units and a [Koszul-signed opposite](https://taucetiproject.org/docs/TauCeti/CategoryTheory/AInfinity/Curved/Opposite.html#TauCeti.CurvedAInfinityCategory.op) of curvature `−m₀`. This is the target shape for every later Fukaya category in the roadmap.
- The [deformed operation](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/AInfinity/Insertion.html#TauCeti.deformedOperation) `μᵇ`, which inserts `b` into all free slots and preserves the energy bound. It is the input that the definition of weak bounding cochains needs.
- [Shifted lattices](https://taucetiproject.org/docs/TauCeti/RingTheory/NovikovModule/Lattice.html#TauCeti.NovikovModule.lattice) in completed Novikov modules, with the [action-field map](https://taucetiproject.org/docs/TauCeti/RingTheory/NovikovSeries/ActionField.html#TauCeti.NovikovSeries.actionFieldMap) to `Nov(k, ℝ, id)` and the identification of the residue ring with `R[G]`. These are the carriers needed for finite-loss comparisons and the intersection bound.

### Roadmap coverage

Layer 0 is partial. In FK0.1, the localization, shifted lattices, multilinear extension, action-field specialization and residue ring are done. The homogeneous pieces `Λ₀^b` and their density, the completed word coalgebra and the `GradedObject` sign adapter are not established here, although opposite-category signs have landed. In FK0.2, curved algebras and categories, their arity-by-arity identities, the DG truncation and convergent insertion are done. Missing are the coderivation formulation, the curved relations for deformed operations, weak bounding cochains with potentials, `d² = (λ₀ − λ₁)` and the module Hom complexes. FK0.3 (filtered functors and finite-loss comparisons) and FK0.4 (unit cells, obstruction theory, the strict model) are untouched; the only functor material is strict functors and DG categories viewed as `A∞` ones. Layers 1–9 are untouched. The window's declaration list was truncated, so smaller supporting lemmas may be missing from this account.

## The frontier

- **Deformed curved relations and weak bounding cochains** — prove that the deformed operations `m^b` satisfy the curved `A∞` relations with the Koszul signs and the `(−1)^(n(n−1)/2)` nullary convention. Then define strong and weak bounding cochains, and prove `d² = (λ₀ − λ₁)` between potentials so that each potential gives an uncurved category.
- **Homogeneous pieces and the completed word coalgebra** — the remaining FK0.1 carriers: `Λ₀^b`, the dense graded subalgebra, and the energy completion of the tensor words with continuity of insertion.
- **Curved module Hom complexes** — right modules with `d_M²(m) = m w` and the Hom differential, compared with the existing curved DG right-module Hom complex.
- **Filtered functors with finite loss (FK0.3)** — Taylor components on completed carriers, positive transport of bounding cochains, and the loss calculus. The lattice and localization results above are the prerequisites.
- **Layer 1 onward** — branes, chords and action sectors. Besides Layer 0, these need supplier roadmaps, among them CotangentLagrangian, SpinGeometry, DifferentialGeometry and MorseNovikov.
