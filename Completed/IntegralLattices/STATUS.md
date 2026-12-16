<!--tauceti-status:v1 {"roadmap":"IntegralLattices","to_sha":"a1cd4412025a85f6b77e5ab9b98e126f199a10c2","ts":"2026-12-14T21:30:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"acfcb42cf086cfb35062194ed72971c20f6df3ec9929f3d84e45262ccef0a72e","roadmap":"IntegralLattices","to_sha":"a1cd4412025a85f6b77e5ab9b98e126f199a10c2"}-->
# Status: IntegralLattices

This file documents the status of the IntegralLattices roadmap up until `a1cd441` (2026-12-14T21:30:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All five layers are done, and the summit is the `D₈⁺ ≅ E₈` glue isometry. Beyond the charter, Tau Ceti has:

- the local theory at every prime, including a canonical 2-adic symbol;
- Hasse–Minkowski over `ℚ`;
- Nikulin's comparison theorem for finite quadratic modules;
- gluing along opposite discriminant forms;
- the failure of cancellation over `ℤ`;
- positive definite even unimodular lattices in every rank divisible by eight.

Still missing are a complete classification of 2-primary finite quadratic modules, Nikulin's existence theorems, the general mass formula, and any complete classification in ranks ten and above.

### Named results

- **[The `D₈⁺ ≅ E₈` isometry](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/RootLattice/D8Plus/Isometry.html#TauCeti.IntegralLattice.typeE₈IsometryD8Plus)**: spinor glue enlarges `D₈` to a lattice that is explicitly isometric to the `E₈` root lattice.
- **[Nikulin's even-overlattice correspondence](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Overlattice/Isotropic.html#TauCeti.IntegralLattice.evenIntermediateCarrierOrderIsoIsotropicSubgroup)**: the even overlattices of an even lattice correspond to the quadratic-isotropic subgroups `H` of its discriminant module. Each overlattice has [discriminant form `H⊥/H`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Overlattice/OrthogonalQuotient/Quadratic.html#TauCeti.IntegralLattice.discriminantOrthogonalQuotientIsometryOfSubgroup).
- **[Milgram's theorem](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Milgram.html#TauCeti.IntegralLattice.gaussSign_discriminantQuadraticModule_eq_sigPos_sub_sigNeg)**: for an even nondegenerate lattice, the Gauss-sum invariant of the discriminant form is the signature `t₊ - t₋` mod 8. Hence [positive definite even unimodular lattices exist exactly in ranks divisible by eight](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/PosDef/EvenUnimodular.html#TauCeti.IntegralLattice.exists_isEven_isUnimodular_isPosDef_iff).
- **[Nikulin's comparison theorem](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/FiniteBilinearModule/Comparison.html#TauCeti.FiniteQuadraticModule.nonempty_isometry_iff_bilinear_isometry_and_gaussSign_eq)**: two nondegenerate finite quadratic modules are isometric exactly when their polar pairings are isometric and their Gauss-sum invariants agree.
- **[The Hasse–Minkowski theorem over ℚ](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/Rat.html#QuadraticForm.equivalent_iff_forall_padic_and_sigPos_eq_and_sigNeg_eq)**: two rational quadratic forms are isometric exactly when they are isometric over every `ℚ_p` and have the same signature. As a consequence, [the genus of a nondegenerate lattice is determined by its rational form and its localizations](https://taucetiproject.org/docs/TauCeti/NumberTheory/IntegralLattice/RationalForm.html#TauCeti.IntegralLattice.sameGenus_iff_form_equivalent_and_localIntegralForm_equivalent).

### Notable definitions and infrastructure

- [Integral lattices](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Basic.html#TauCeti.IntegralLattice) use one carrier for definite, indefinite and degenerate forms. The degenerate ones are reached through the radical quotient.
- [Gluing along discriminant forms](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Overlattice/Graph.html#TauCeti.IntegralLattice.glueAlongDiscriminant) joins two even lattices along an isometry between one discriminant form and the negative of the other. The result is an even unimodular lattice in which both factors embed primitively. Conversely, [such an overlattice exists exactly when the two forms are opposite](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Overlattice/Embedding.html#TauCeti.IntegralLattice.nonempty_discriminant_neg_isometry_iff_exists_primitive_overlattice).
- [Kneser neighbours](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Neighbor/Basic.html#TauCeti.IntegralLattice.IsNeighbor) exist along suitable vectors at every odd prime not dividing the discriminant. They [lie in one genus](https://taucetiproject.org/docs/TauCeti/NumberTheory/IntegralLattice/Neighbor.html#TauCeti.IntegralLattice.IsNeighbor.sameGenus) when `p` is prime to `2 det L`, and they [become isometric after adding a hyperbolic plane](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Neighbor/Hyperbolic.html#TauCeti.IntegralLattice.nonempty_isometry_orthogonalSum_hyperbolicPlane_neighbor).

### Roadmap coverage

All five layers are done. Layer 5 has every rank-one and ADE table row. Outside the charter, Tau Ceti also has:

- **The local theory.** [Jordan splittings exist at every prime](https://taucetiproject.org/docs/TauCeti/NumberTheory/IntegralLattice/JordanSplitting.html#TauCeti.IntegralLattice.exists_isJordanSplitting_localIntegralForm), and at odd primes [they classify the localizations](https://taucetiproject.org/docs/TauCeti/NumberTheory/IntegralLattice/JordanSplitting.html#TauCeti.IntegralLattice.localIntegralForm_equivalent_iff_forall_equivalent_restrict). At 2, [forms over `ℤ₂` are classified by 2-adic symbols](https://taucetiproject.org/docs/TauCeti/NumberTheory/IntegralLattice/Dyadic/Symbol/JordanSplitting.html#LinearMap.BilinForm.IsJordanSplitting.equivalent_iff_eqvGen_move) up to oddity fusion and sign walking, and [the canonical symbol is a complete invariant](https://taucetiproject.org/docs/TauCeti/NumberTheory/IntegralLattice/Dyadic/Symbol/Canonical.html#LinearMap.BilinForm.IsJordanSplitting.equivalent_iff_of_eqvGen_move_of_isCanonical).
- **The genus.** It is characterized through [the genus symbol](https://taucetiproject.org/docs/TauCeti/NumberTheory/IntegralLattice/Symbol/Genus.html#TauCeti.IntegralLattice.sameGenus_iff_oddPadicSymbol_eq_and_eqvGen_move), through the rational form, and through [signature, discriminant bilinear form and the 2-adic localization](https://taucetiproject.org/docs/TauCeti/NumberTheory/IntegralLattice/Localization/Discriminant/Classification.html#TauCeti.IntegralLattice.sameGenus_iff_nonempty_isometry_and_localIntegralForm_two_equivalent).
- **Cancellation.** [It fails over `ℤ`](https://taucetiproject.org/docs/TauCeti/NumberTheory/IntegralLattice/Cancellation.html#TauCeti.IntegralLattice.not_forall_nonempty_isometry_of_orthogonalSum).
- **Classical results.** [Van der Blij's congruence](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Characteristic/VanDerBlij.html#TauCeti.IntegralLattice.vanDerBlij), [Hermite's finiteness theorem](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/PosDef/Classes.html#TauCeti.IntegralLattice.finite_of_pairwise_isEmpty_isometry), and exact masses such as [`1/696729600` for `E₈`](https://taucetiproject.org/docs/TauCeti/NumberTheory/IntegralLattice/E8Genus.html#TauCeti.IntegralLattice.mass_typeE₈RootLattice).
- **Small ranks.** [Positive definite unimodular lattices are classified up to rank nine](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/PosDef/SmallRankUnimodular.html#TauCeti.IntegralLattice.IsPosDef.nonempty_isometry_of_isUnimodular_of_finrank_le_nine). In rank 24, the 24 tabulated Niemeier lattices are [pairwise non-isometric](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Rank24/ReferenceLattices.html#TauCeti.NiemeierType.nonempty_isometry_lattice_iff).

## The frontier

- **Classification of 2-primary finite quadratic modules, and Nikulin's existence theorems**: cyclic dyadic modules, 2-elementary modules and fixed-exponent sums of dyadic planes are classified, and every 2-primary module decomposes into Nikulin's generators. Missing is a complete invariant for sums across several exponents. Nikulin's existence theorems are also missing, so no theorem yet produces an even lattice with a prescribed signature and discriminant form.
- **Indefinite unimodular classification**: an even unimodular lattice with isotropic rational form [splits off a hyperbolic plane](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Orthogonal/Isotropic.html#TauCeti.IntegralLattice.IsUnimodular.exists_isometry_hyperbolicPlane_orthogonalSum), and neighbours agree after adding `U`. The induction that classifies these lattices by rank, signature and type has not been done.
- **Spinor genera in a genus**: the [group of proper spinor genera](https://taucetiproject.org/docs/TauCeti/NumberTheory/IntegralLattice/Localization/SpinorGenusClassGroup.html#TauCeti.IntegralLattice.ProperSpinorGenusClassGroup) `J/(ℚˣ J_L)` is finite in rank at least two. Nothing yet identifies it with the spinor genera inside a genus.
- **The dyadic local density and the mass formula**: local densities are computed at primes not dividing `2 det`, but at 2 only for rank one and the hyperbolic plane. A Smith–Minkowski–Siegel formula also needs a comparison of adelic volumes for `SO(V)`, and that has not landed.
- **Completeness of the Niemeier table**: Nothing yet proves that every even unimodular lattice of rank 24 is one of the 24, and ranks ten to twenty-three are unclassified.
