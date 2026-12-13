<!--tauceti-status:v1 {"roadmap":"IntegralLattices","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1","ts":"2026-12-10T22:04:01Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"acfcb42cf086cfb35062194ed72971c20f6df3ec9929f3d84e45262ccef0a72e","roadmap":"IntegralLattices","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1"}-->
# Status: IntegralLattices

This file documents the status of the IntegralLattices roadmap up until `fd6b18a` (2026-12-10T22:04:01Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All five layers are done, and the summit is the `D₈⁺ ≅ E₈` glue isometry. Beyond the charter, Tau Ceti has the local theory at every prime, the Conway–Sloane genus symbol, Hasse–Minkowski over `ℚ`, a group of spinor genera, and the cyclic 2-primary forms classified. Still missing are the classification of general 2-primary finite quadratic modules, Nikulin's existence theorems, the mass formula, and any complete classification in ranks ten and above.

### Named results

- **[The `D₈⁺ ≅ E₈` isometry](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/RootLattice/D8Plus/Isometry.html#TauCeti.IntegralLattice.typeE₈IsometryD8Plus)** — spinor glue enlarges `D₈` to a lattice explicitly isometric to the `E₈` root lattice. This is the summit of the roadmap.
- **[Nikulin's even-overlattice correspondence](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Overlattice/Isotropic.html#TauCeti.IntegralLattice.evenIntermediateCarrierOrderIsoIsotropicSubgroup)** — the even overlattices of an even lattice correspond to the quadratic-isotropic subgroups `H` of its discriminant module, and each has [discriminant form `H⊥/H`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Overlattice/OrthogonalQuotient/Quadratic.html#TauCeti.IntegralLattice.discriminantOrthogonalQuotientIsometryOfSubgroup).
- **[Milgram's theorem](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Milgram.html#TauCeti.IntegralLattice.gaussSign_discriminantQuadraticModule_eq_sigPos_sub_sigNeg)** — for an even nondegenerate lattice, the Gauss-sum invariant of the discriminant form is the signature `t₊ - t₋` mod 8.
- **[The Hasse–Minkowski theorem over ℚ](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/Rat.html#QuadraticForm.equivalent_iff_forall_padic_and_sigPos_eq_and_sigNeg_eq)** — two rational quadratic forms are isometric exactly when they are isometric over every `ℚ_p` and have the same signature. Consequently, [the genus of a nondegenerate lattice is cut out by its rational form together with its localizations](https://taucetiproject.org/docs/TauCeti/NumberTheory/IntegralLattice/RationalForm.html#TauCeti.IntegralLattice.sameGenus_iff_form_equivalent_and_localIntegralForm_equivalent).
- **[The genus symbol determines the genus](https://taucetiproject.org/docs/TauCeti/NumberTheory/IntegralLattice/Symbol/Genus.html#TauCeti.IntegralLattice.sameGenus_iff_oddPadicSymbol_eq_and_eqvGen_move)** — for lattices of equal nonzero determinant, membership in one genus is expressed through two kinds of symbol. The odd `p`-adic symbols [classify the localizations at odd primes](https://taucetiproject.org/docs/TauCeti/NumberTheory/IntegralLattice/Symbol/Genus.html#TauCeti.IntegralLattice.localIntegralForm_equivalent_iff_oddPadicSymbol_eq). The 2-adic symbols [classify forms over `ℤ₂` up to oddity fusion and sign walking](https://taucetiproject.org/docs/TauCeti/NumberTheory/IntegralLattice/Dyadic/Symbol/JordanSplitting.html#LinearMap.BilinForm.IsJordanSplitting.equivalent_iff_eqvGen_move).

### Notable definitions and infrastructure

- [Integral lattices](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Basic.html#TauCeti.IntegralLattice) use one carrier for definite, indefinite and degenerate forms, and the radical quotient lets the nondegenerate API reach every case.
- The [discriminant quadratic module](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Discriminant/Quadratic.html#TauCeti.IntegralLattice.discriminantQuadraticModule) connects an even lattice to its finite form. The gluing theorem, the ADE tables and Milgram's theorem rest on it.
- The [group of proper spinor genera](https://taucetiproject.org/docs/TauCeti/NumberTheory/IntegralLattice/Localization/SpinorGenusClassGroup.html#TauCeti.IntegralLattice.ProperSpinorGenusClassGroup) `J/(ℚˣ J_L)` is built on the idele group of `ℚ`. It is [finite exactly in rank at least two](https://taucetiproject.org/docs/TauCeti/NumberTheory/IntegralLattice/Localization/SpinorGenusClassGroup.html#TauCeti.IntegralLattice.finite_properSpinorGenusClassGroup_iff) and has exponent two.

### Roadmap coverage

All five layers are done. Layers 1 to 3 cover lattices, duality, and finite bilinear and quadratic modules. Layer 4 has the overlattice correspondence, the `H⊥/H` comparison and the Lagrangian criteria in both the integral and the even settings. Layer 5 has every rank-one and ADE table row, plus `D₈⁺ ≅ E₈`. Outside the charter, Tau Ceti also has the following:

- the genus, through [signature, discriminant bilinear form and the 2-adic localization](https://taucetiproject.org/docs/TauCeti/NumberTheory/IntegralLattice/Localization/Discriminant/Classification.html#TauCeti.IntegralLattice.sameGenus_iff_nonempty_isometry_and_localIntegralForm_two_equivalent), through the rational form, and through the genus symbol;
- [the classes of a genus as adelic double cosets](https://taucetiproject.org/docs/TauCeti/NumberTheory/IntegralLattice/Localization/DoubleCoset.html#TauCeti.IntegralLattice.mem_range_doubleCosetClass_iff);
- exact masses such as [`1/696729600` for `E₈`](https://taucetiproject.org/docs/TauCeti/NumberTheory/IntegralLattice/E8Genus.html#TauCeti.IntegralLattice.mass_typeE₈RootLattice);
- the [positive definite unimodular lattices of rank at most nine](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/PosDef/SmallRankUnimodular.html#TauCeti.IntegralLattice.IsPosDef.nonempty_isometry_of_isUnimodular_of_finrank_le_nine);
- the 24 tabulated Niemeier lattices, [pairwise non-isometric](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Rank24/ReferenceLattices.html#TauCeti.NiemeierType.nonempty_isometry_lattice_iff);
- binary forms through Gauss reduction.

## The frontier

- **Classification of 2-primary finite quadratic modules, and Nikulin's existence theorems**: every nondegenerate 2-primary module [decomposes into dyadic generators](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/FiniteBilinearModule/Decomposition.html#TauCeti.FiniteQuadraticModule.exists_isometry_prod_pi_dyadic_of_natCard_eq_two_pow). The cyclic generators are classified, as pairings by [their coefficient modulo `2^min(k,3)`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/FiniteBilinearModule/Dyadic/Bilinear.html#TauCeti.FiniteBilinearModule.nonempty_isometry_dyadicCyclic_iff_modEq) and, at order at least four, as quadratic modules by [their coefficient modulo 8](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/FiniteBilinearModule/Dyadic/Classification.html#TauCeti.FiniteQuadraticModule.nonempty_isometry_dyadicCyclic_iff_modEq_eight). What remains is a complete invariant for sums of several generators across exponents, and Nikulin's Theorem 1.9.1 at `p = 2`. Waiting on this: an even lattice with given signature and discriminant form, the existence half of Theorem 3.6.2, and the converse of Corollary 1.9.4.
- **Spinor genera in a genus**: the group `J/(ℚˣ J_L)` is defined and shown finite, but nothing yet identifies it with the spinor genera inside a genus, so they are not yet counted or compared with classes.
- **Indefinite unimodular classification**: [an even unimodular lattice with isotropic rational form splits off a hyperbolic plane](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Orthogonal/Isotropic.html#TauCeti.IntegralLattice.IsUnimodular.exists_isometry_hyperbolicPlane_orthogonalSum), and Hasse–Minkowski over `ℚ` is available. The induction to the full classification by rank, signature and type has not been done.
- **The dyadic local density and the mass formula**: at 2, the density is computed only in special cases. A Smith–Minkowski–Siegel formula also needs the adelic volume comparison for `SO(V)`, which the active `IntegralLattices` roadmap assigns to its successor `OrthogonalTamagawaAndLatticeMass`.
- **Completeness of the Niemeier table**: nothing yet proves that every even unimodular lattice of rank 24 is among the 24, and there is no classification in ranks ten to twenty-three.
