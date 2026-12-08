<!--tauceti-status:v1 {"roadmap":"IntegralLattices","to_sha":"faebe01bee4552a699d4676eca129a782bc73317","ts":"2026-12-07T10:52:47Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"62339299e53699fc1778e9ce2bde6b15820d64f08460a86c36dce9e061b04d3f","roadmap":"IntegralLattices","to_sha":"faebe01bee4552a699d4676eca129a782bc73317"}-->
# Status: IntegralLattices

This file documents the status of the IntegralLattices roadmap up until `faebe01` (2026-12-07T10:52:47Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All five layers are done, and the summit is the `D₈⁺ ≅ E₈` glue isometry. Beyond the charter, Tau Ceti now has the local theory over `ℤ₂` through a 2-adic symbol classification and the Hasse–Minkowski theorem over `ℚ`, which ties the genus to the rational form. Still missing are the classification of 2-primary finite quadratic modules, Nikulin's existence theorems, the mass formula, and any complete classification in ranks ten and above.

### Named results

- **[The `D₈⁺ ≅ E₈` isometry](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/RootLattice/D8Plus/Isometry.html#TauCeti.IntegralLattice.typeE₈IsometryD8Plus)** — spinor glue enlarges `D₈` to a lattice explicitly isometric to the `E₈` root lattice. This is the summit of the roadmap.
- **[Nikulin's even-overlattice correspondence](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Overlattice/Isotropic.html#TauCeti.IntegralLattice.evenIntermediateCarrierOrderIsoIsotropicSubgroup)** — the even overlattices of an even lattice correspond to the quadratic-isotropic subgroups `H` of its discriminant module, and each has [discriminant form `H⊥/H`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Overlattice/OrthogonalQuotient/Quadratic.html#TauCeti.IntegralLattice.discriminantOrthogonalQuotientIsometryOfSubgroup).
- **[Milgram's theorem](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Milgram.html#TauCeti.IntegralLattice.gaussSign_discriminantQuadraticModule_eq_sigPos_sub_sigNeg)** — for an even nondegenerate lattice, the Gauss-sum invariant of the discriminant form is the signature `t₊ - t₋` mod 8.
- **[The Hasse–Minkowski theorem over ℚ](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/Rat.html#QuadraticForm.equivalent_iff_forall_padic_and_sigPos_eq_and_sigNeg_eq)** — two rational quadratic forms are isometric exactly when they are isometric over every `ℚ_p` and have the same signature. It follows that [a lattice lies in the genus of a nondegenerate `L` exactly when its rational form is isometric to that of `L` and its localizations are isometric to those of `L` at every prime](https://taucetiproject.org/docs/TauCeti/NumberTheory/IntegralLattice/RationalForm.html#TauCeti.IntegralLattice.sameGenus_iff_form_equivalent_and_localIntegralForm_equivalent).
- **[The 2-adic classification of Conway and Sloane](https://taucetiproject.org/docs/TauCeti/NumberTheory/IntegralLattice/Dyadic/Symbol/JordanSplitting.html#LinearMap.BilinForm.IsJordanSplitting.equivalent_iff_eqvGen_move)** — two symmetric forms over `ℤ₂` are isometric exactly when their 2-adic symbols agree up to oddity fusion and sign walking.

### Notable definitions and infrastructure

- [Integral lattices](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Basic.html#TauCeti.IntegralLattice) use one carrier for definite, indefinite and degenerate forms, and the radical quotient lets the nondegenerate API reach every case.
- The [discriminant quadratic module](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Discriminant/Quadratic.html#TauCeti.IntegralLattice.discriminantQuadraticModule) connects an even lattice to its finite form. The gluing theorem, the ADE tables, Milgram's theorem and the genus criteria all rest on it.
- The [orthogonal quotient `H⊥/H`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/FiniteBilinearModule/Quadratic/Quotient.html#TauCeti.FiniteQuadraticModule.orthogonalQuotient) exists for any isotropic subgroup of any finite quadratic module. Isotropic reduction can therefore be carried out on abstract finite forms without first realizing them by a lattice.

### Roadmap coverage

All five layers are done. Layers 1 to 3 cover lattices, duality, and finite bilinear and quadratic modules. Layer 4 has the overlattice correspondence, the `H⊥/H` comparison and the Lagrangian criteria in both the integral and the even settings. Layer 5 has every rank-one and ADE table row, plus `D₈⁺ ≅ E₈`. Outside the charter, Tau Ceti also has the following:

- the genus, both through [signature, discriminant bilinear form and the 2-adic localization](https://taucetiproject.org/docs/TauCeti/NumberTheory/IntegralLattice/Localization/Discriminant/Classification.html#TauCeti.IntegralLattice.sameGenus_iff_nonempty_isometry_and_localIntegralForm_two_equivalent) and now through the rational form;
- [the classes of a genus as adelic double cosets](https://taucetiproject.org/docs/TauCeti/NumberTheory/IntegralLattice/Localization/DoubleCoset.html#TauCeti.IntegralLattice.mem_range_doubleCosetClass_iff);
- exact masses such as [`1/696729600` for `E₈`](https://taucetiproject.org/docs/TauCeti/NumberTheory/IntegralLattice/E8Genus.html#TauCeti.IntegralLattice.mass_typeE₈RootLattice);
- the [positive definite unimodular lattices of rank at most nine](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/PosDef/SmallRankUnimodular.html#TauCeti.IntegralLattice.IsPosDef.nonempty_isometry_of_isUnimodular_of_finrank_le_nine);
- the 24 tabulated Niemeier lattices, [pairwise non-isometric](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Rank24/ReferenceLattices.html#TauCeti.NiemeierType.nonempty_isometry_lattice_iff);
- binary forms through Gauss reduction.

## The frontier

- **Classification of 2-primary finite quadratic modules**: every nondegenerate 2-primary module [decomposes into dyadic generators](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/FiniteBilinearModule/Decomposition.html#TauCeti.FiniteQuadraticModule.exists_isometry_prod_pi_dyadic_of_natCard_eq_two_pow), and the cyclic summands are classified. Still to come are a normal form or complete invariant across several exponents, and Nikulin's Theorem 1.9.1 at `p = 2`.
- **Nikulin's existence theorems**: [opposite discriminant forms correspond to primitive embeddings in a common even unimodular overlattice](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Overlattice/Embedding.html#TauCeti.IntegralLattice.nonempty_discriminant_neg_isometry_iff_exists_primitive_overlattice). What is still open is the existence of an even lattice with a given signature and discriminant form, the existence half of Theorem 3.6.2, and the converse of Corollary 1.9.4. These need the dyadic classification above.
- **Indefinite unimodular classification**: [an even unimodular lattice with isotropic rational form splits off a hyperbolic plane](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Orthogonal/Isotropic.html#TauCeti.IntegralLattice.IsUnimodular.exists_isometry_hyperbolicPlane_orthogonalSum), and Hasse–Minkowski over `ℚ` is now available as an input. The induction to the full classification by rank, signature and type has not been done.
- **The dyadic local density and the mass formula**: at 2 only special cases of the density are computed. A Smith–Minkowski–Siegel formula also needs the adelic volume comparison for `SO(V)`, which the active `IntegralLattices` roadmap assigns to its successor `OrthogonalTamagawaAndLatticeMass`.
- **Completeness of the Niemeier table**: nothing yet proves that every even unimodular lattice of rank 24 is among the 24, and there is no classification in ranks ten to twenty-three.
