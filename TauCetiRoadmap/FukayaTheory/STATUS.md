<!--tauceti-status:v1 {"roadmap":"FukayaTheory","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239","ts":"2026-12-21T15:16:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"energy-completed word coalgebra, GradedObject adapter, deformed curved relations, weak bounding cochains, curved module Hom, FK0.3 functors, FK0.4","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"7297b334a23ffcb5b1895b0b932b4623fba7cfff20d8c202a02a493d7c782fe5","roadmap":"FukayaTheory","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239"}-->
# Status: FukayaTheory

This file documents the status of the FukayaTheory roadmap up until `08f33bc` (2026-12-21T15:16:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 0, the algebra underneath the curved Fukaya category, has begun. Curved `A∞` algebras and categories are in place, along with the one-object coderivation description, convergence of insertions, the localization of Novikov coefficients and now the coefficient-level loss example. Weak bounding cochains, filtered functors and the unit-cell theory have not begun, and nothing has landed for the geometric Layers 1–9.

### Named results

- **Curved `A∞` structures are square-zero coderivations.** For operations of degree `2 − n`, the curved bar coderivation sends the empty word to the curvature, and it [squares to zero exactly when the curved Stasheff identities hold](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/AInfinity/Curved/Bar.html#TauCeti.AInfinity.curvedBarDifferential_comp_self_eq_zero_iff) in every arity. For uncurved algebras it [recovers the existing bar differential](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/AInfinity/Curved/Bar.html#TauCeti.AInfinityAlgebra.barDifferential_toCurvedAInfinityAlgebra).
- **The curved Stasheff identity in arity one.** In a curved `A∞` algebra, [`m₁²(a) = m₂(a, m₀) − m₂(m₀, a)`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/AInfinity/Curved/Algebra.html#TauCeti.CurvedAInfinityAlgebra.differential_differential), and its [many-object form](https://taucetiproject.org/docs/TauCeti/CategoryTheory/AInfinity/Curved/Basic.html#TauCeti.CurvedAInfinityCategory.m_one_m_one) allows objects of different curvature. With a strict unit and scalar curvature, [`m₁` squares to zero](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/AInfinity/Curved/Algebra.html#TauCeti.CurvedAInfinityAlgebra.StrictUnit.differential_differential_eq_zero_of_curvature_eq_smul), which is the one-object case of the fixed-potential mechanism.
- **Convergence of insertions.** On a complete energy-filtered module, operations with the nonnegative energy bound have [summable insertion series](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/AInfinity/Insertion.html#TauCeti.summable_insertionTerm) for a positive-energy `b`, and the [Maurer–Cartan series converges](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/AInfinity/Algebra/MaurerCartan/Series.html#TauCeti.AInfinityAlgebra.hasSum_maurerCartanSeries).
- **`Λ_loc` as a localization of `Λ₀`.** The action-weighted Novikov ring is [the localization of its nonnegative subring at the monomials `T^r`](https://taucetiproject.org/docs/TauCeti/RingTheory/NovikovSeries/Localization.html#TauCeti.NovikovSeries.isLocalization_monomialSubmonoid_map_inr). Lattice multilinear maps [extend uniquely](https://taucetiproject.org/docs/TauCeti/RingTheory/NovikovModule/Lattice/Multilinear.html#TauCeti.NovikovModule.existsUnique_localizeMultilinear) to the localized modules, assuming each source cutoff has a lift in every orbit.
- **The loss of the monomial contraction.** For the two-term complex with differential `T^A`, a homotopy from the zero composite to the filtration inclusion [exists exactly for losses at least `A`](https://taucetiproject.org/docs/TauCeti/RingTheory/NovikovSeries/MonomialTorsion.html#TauCeti.NovikovSeries.exists_monomial_homotopy_iff). Also, `T^C` [kills `Λ₀/(T^A)` exactly when `C ≥ A`](https://taucetiproject.org/docs/TauCeti/RingTheory/NovikovSeries/MonomialTorsion.html#TauCeti.NovikovSeries.forall_single_smul_quotient_periodIdeal_eq_zero_iff). This is the roadmap's example showing that localized contractions are not positive-lattice contractions.

### Notable definitions and infrastructure

- The [curved `A∞` category](https://taucetiproject.org/docs/TauCeti/CategoryTheory/AInfinity/Curved/Basic.html#TauCeti.CurvedAInfinityCategory) on a graded linear quiver comes with strict units, a [Koszul-signed opposite](https://taucetiproject.org/docs/TauCeti/CategoryTheory/AInfinity/Curved/Opposite.html#TauCeti.CurvedAInfinityCategory.op) of curvature `−m₀`, and an [equivalence with uncurved categories at curvature zero](https://taucetiproject.org/docs/TauCeti/CategoryTheory/AInfinity/Curved/Basic.html#TauCeti.AInfinityCategory.equivCurvatureEqZero). Every later Fukaya category in the roadmap has this shape.
- The [graded coderivation with a prescribed Taylor map](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/TensorCoalgebra/Coaugmented/Insertion.html#TauCeti.TensorWords.gradedCoderiv), constant coefficient included, turns a family of operations with curvature into a coderivation. A deformed coderivation would be built from it.
- The [deformed operation](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/AInfinity/Insertion.html#TauCeti.deformedOperation) `μᵇ` inserts `b` into all free slots and preserves the energy bound. Weak bounding cochains will be defined from it.

### Roadmap coverage

Layer 0 is partial, and Layers 1–9 are untouched.

- **FK0.1.** Done: the localization, shifted lattices, multilinear extension, action-field specialization, residue ring and homogeneous components. Supported kernel maps and products on completed combinations [shift degree on homogeneous inputs](https://taucetiproject.org/docs/TauCeti/RingTheory/NovikovModule/Grading.html#TauCeti.NovikovModule.kernelProduct_mem_gradeBy), and the `C_A` checks now hold. Not found: the `GradedObject` adapter and the energy-completed word coalgebra.
- **FK0.2.** Done: curved algebras and categories, their arity-by-arity identities, the DG truncation, convergent insertion and the one-object coderivation equivalence. Missing: the coderivation for categories and on completed carriers, curved relations for deformed operations, weak bounding cochains with `d² = (λ₀ − λ₁)`, and the curved module Hom comparison.
- **FK0.3 and FK0.4.** Only the coefficient-level loss example has landed. No filtered functors, loss calculus, unit cells or strict model were found.

## The frontier

- **Deformed curved relations and weak bounding cochains:** show that `m^b` satisfies the curved `A∞` relations, for instance by conjugating the coderivation. Then define strong and weak bounding cochains and prove `d² = (λ₀ − λ₁)` between potentials.
- **Finite-loss functors (FK0.3):** Taylor components with losses `C_k`, the composite-loss formula and loss-`D` homotopies, and the localization of a finite-loss inverse pair to a quasi-equivalence. The new monomial-torsion results give the coefficient-level computation for its Checks.
- **The coderivation for curved categories on completed carriers:** this needs the energy-completed direct-sum word coalgebra, and continuity of insertion on it, both still to be built.
- **Curved module Hom complexes:** right modules with `d_M²(m) = m w` coming from the curved `A∞` truncation, compared with the native curved DG right-module Hom complex.
- **Layer 1 onward:** branes with relative spin lifts, the chord dictionary and action sectors. The library already proves that [Hamiltonian chords are the critical points of the path action](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/StripAction/FirstVariation.html#TauCeti.SmoothTwoForm.IsNondegenerate.isLagrangianPathActionCritical_iff), but none of this roadmap's own Layer 1 carriers exist yet.
