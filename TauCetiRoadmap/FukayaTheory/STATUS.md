<!--tauceti-status:v1 {"roadmap":"FukayaTheory","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2","ts":"2026-12-27T11:34:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"energy-completed word coalgebra, GradedObject adapter, category deformation, weak bounding cochains, curved module Hom, loss homotopies, FK0.4","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"7297b334a23ffcb5b1895b0b932b4623fba7cfff20d8c202a02a493d7c782fe5","roadmap":"FukayaTheory","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2"}-->
# Status: FukayaTheory

This file documents the status of the FukayaTheory roadmap up until `28c6021` (2026-12-27T11:34:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 0 has begun. This is the algebra underneath the curved Fukaya category. Curved `A∞` algebras and categories exist, with their coderivation description, convergent deformation of a one-object algebra by a positive-energy element, curved right modules, the Novikov localization and the first loss calculus for morphisms. Weak bounding cochains, deformation of categories, loss homotopies and the unit-cell theory have not begun. Nothing has landed for the geometric Layers 1–9.

### Named results

- **Curved `A∞` structures are square-zero coderivations.** The curved bar coderivation sends the empty word to the curvature. It [squares to zero exactly when the curved Stasheff identities hold](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/AInfinity/Curved/Bar.html#TauCeti.AInfinity.curvedBarDifferential_comp_self_eq_zero_iff) in every arity, the unary one being [`m₁²(a) = m₂(a, m₀) − m₂(m₀, a)`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/AInfinity/Curved/Algebra.html#TauCeti.CurvedAInfinityAlgebra.differential_differential).
- **Deformation by a positive-energy element.** Take an energy-filtered curved `A∞` algebra and a degree-one `b` of positive energy. Then [the deformed operations form a curved `A∞` algebra](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/AInfinity/Curved/FilteredTwist.html#TauCeti.CurvedAInfinityAlgebra.filteredTwist), again filtered, and its curvature is [the convergent series `Σₙ (−1)^{n(n−1)/2} mₙ(b, …, b)`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/AInfinity/Curved/FilteredTwist.html#TauCeti.CurvedAInfinityAlgebra.hasSum_curvature_filteredTwist). For a curved DG algebra this is [changing the connection by `−b`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/AInfinity/Curved/Twist.html#TauCeti.IsCurvedDGAlgebra.twist_toCurvedAInfinityAlgebra).
- **Composite losses.** For `A∞` morphisms between energy-filtered uncurved algebras, [a composite of morphisms with losses `C` and `C′` has loss `max(C′ⱼ + C_{i₁} + ⋯ + C_{iⱼ})`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/AInfinity/Algebra/Hom/Loss.html#TauCeti.AInfinityHom.HasLoss.comp), the maximum taken over compositions. This is FK0.3's formula.
- **`Λ_loc` as a localization of `Λ₀`.** The action-weighted Novikov ring is [the localization of its nonnegative subring at the monomials `T^r`](https://taucetiproject.org/docs/TauCeti/RingTheory/NovikovSeries/Localization.html#TauCeti.NovikovSeries.isLocalization_monomialSubmonoid_map_inr). Lattice multilinear maps [extend uniquely](https://taucetiproject.org/docs/TauCeti/RingTheory/NovikovModule/Lattice/Multilinear.html#TauCeti.NovikovModule.existsUnique_localizeMultilinear) to the localized modules.
- **The loss of the monomial contraction.** Take the two-term complex with differential `T^A`. A homotopy from the zero composite to the filtration inclusion [exists exactly for losses at least `A`](https://taucetiproject.org/docs/TauCeti/RingTheory/NovikovSeries/MonomialTorsion.html#TauCeti.NovikovSeries.exists_monomial_homotopy_iff). This is the roadmap's example of a localized contraction that is not a contraction of the positive lattice.

### Notable definitions and infrastructure

- The [curved `A∞` category](https://taucetiproject.org/docs/TauCeti/CategoryTheory/AInfinity/Curved/Basic.html#TauCeti.CurvedAInfinityCategory) comes with strict units, a Koszul-signed opposite and an equivalence with uncurved categories at curvature zero. Every later Fukaya category in the roadmap has this shape.
- [Curved right `A∞` modules](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/AInfinity/Curved/Module/Right/Basic.html#TauCeti.CurvedAInfinityRightModule) satisfy `d_M² x = m₂(x, m₀)`. They are compared with uncurved modules and with curved DG right modules, and the curved module Hom complex will be built on them.
- The [deformed operation](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/AInfinity/Insertion.html#TauCeti.deformedOperation) and the summability of insertions on complete energy-filtered modules supply the convergence that the deformation above uses.

### Roadmap coverage

Layer 0 is partial, and Layers 1–9 are untouched. FK0.1 is done except for the `GradedObject` adapter and the energy-completed direct-sum word coalgebra. Only a length completion of tensor words was found. FK0.2 has curved algebras and categories, the one-object coderivation equivalence, the DG truncation, curved right modules and the one-object deformed curved relations, both arity-nilpotent and convergent. Still missing are the coderivation and deformation for categories on completed carriers, strong and weak bounding cochains with `d² = (λ₀ − λ₁)`, gauge equivalences and the curved module Hom comparison. FK0.3 has the composite-loss formula, for uncurved one-object morphisms only, together with the coefficient-level loss example. FK0.4 has not begun.

## The frontier

- **Weak bounding cochains and potentials:** the deformed curvature now exists, so `b` can be called strong when `m₀^b = 0` and weak with potential `λ` when `m₀^b = λe⁺`. What remains is to prove `d²(a) = (λ₀ − λ₁)a` between potentials, and that strict-unit insertions kill the residual curvature in higher arities. This needs the deformation for categories with several objects.
- **Deforming curved categories:** the many-object version of the convergent deformation, and the coderivation on the completed tensor object. The second needs the energy-completed word coalgebra, which is still to be built.
- **Loss homotopies and quasi-equivalence (FK0.3):** homotopies of loss `D`, the typed arity-one identities `G₁∘F₁ ≃ ι_(0,C₁+C′₁)`, and the localization of a finite-loss inverse pair to a quasi-equivalence. All of this is still needed for curved, many-object functors.
- **Curved module Hom complex:** show that `Df = d_N f − (−1)^p f d_M` squares to zero for two curved right modules, and compare it with the existing [curved DG right-module Hom complex](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Curved/Module/Right/HomComplex.html#TauCeti.curvedDGRightModuleHomComplex).
- **Layer 1 onward:** branes with relative spin lifts, the chord dictionary and action sectors. None of this roadmap's Layer 1 carriers exist yet.
