<!--tauceti-status:v1 {"roadmap":"IntegralLattices","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4","ts":"2026-12-06T04:36:03Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"62339299e53699fc1778e9ce2bde6b15820d64f08460a86c36dce9e061b04d3f","roadmap":"IntegralLattices","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4"}-->
# Status: IntegralLattices

This file documents the status of the IntegralLattices roadmap up until `c84fe6f` (2026-12-06T04:36:03Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All five layers are done, and the summit is the `D₈⁺ ≅ E₈` glue isometry. Beyond the charter, the local theory over `ℤ₂` is complete: there is a 2-adic symbol classification. Still missing are the classification of 2-primary finite quadratic modules, Nikulin's existence theorems, the mass formula, and any complete classification in ranks ten and above.

### Named results

- **[The `D₈⁺ ≅ E₈` isometry](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/RootLattice/D8Plus/Isometry.html#TauCeti.IntegralLattice.typeE₈IsometryD8Plus)**: spinor glue enlarges `D₈` to a lattice explicitly isometric to the `E₈` root lattice. This is the summit of the roadmap.
- **[Nikulin's even-overlattice correspondence](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Overlattice/Isotropic.html#TauCeti.IntegralLattice.evenIntermediateCarrierOrderIsoIsotropicSubgroup)**: the even overlattices of an even lattice correspond to the quadratic-isotropic subgroups of its discriminant module. Unimodular overlattices correspond to Lagrangian subgroups.
- **[Milgram's theorem](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Milgram.html#TauCeti.IntegralLattice.gaussSign_discriminantQuadraticModule_eq_sigPos_sub_sigNeg)**: the Gauss-sum invariant of the discriminant form of an even nondegenerate lattice equals its signature `t₊ - t₋` mod 8.
- **[The 2-adic classification of Conway and Sloane](https://taucetiproject.org/docs/TauCeti/NumberTheory/IntegralLattice/Dyadic/Symbol/JordanSplitting.html#LinearMap.BilinForm.IsJordanSplitting.equivalent_iff_eqvGen_move)**: two symmetric forms over `ℤ₂` are isometric exactly when their 2-adic symbols agree up to oddity fusion and sign walking. In addition, [the canonical symbol is a complete invariant](https://taucetiproject.org/docs/TauCeti/NumberTheory/IntegralLattice/Dyadic/Symbol/Canonical.html#LinearMap.BilinForm.IsJordanSplitting.equivalent_iff_of_isCanonical).
- **[Unimodular lattices of rank at most nine](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/PosDef/SmallRankUnimodular.html#TauCeti.IntegralLattice.IsPosDef.nonempty_isometry_of_isUnimodular_of_finrank_le_nine)**: a positive definite unimodular lattice of rank at most nine is `Iₙ`, `E₈`, or `I₁ ⊕ E₈`.

### Notable definitions and infrastructure

- [Integral lattices](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Basic.html#TauCeti.IntegralLattice) use a single carrier for definite, indefinite and degenerate forms. The radical quotient lets the general API reach every case.
- The [discriminant quadratic module](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Discriminant/Quadratic.html#TauCeti.IntegralLattice.discriminantQuadraticModule) connects an even lattice to its finite form. The gluing theorem, the ADE tables, Milgram's theorem and the genus criteria all rest on it.
- A [Nikulin generator decomposition](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/FiniteBilinearModule/NikulinDecomposition.html#TauCeti.FiniteQuadraticModule.NikulinDecomposition) writes a finite quadratic module as an orthogonal sum of standard generators. Such a decomposition [exists exactly for nondegenerate modules](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/FiniteBilinearModule/NikulinDecomposition.html#TauCeti.FiniteQuadraticModule.nonempty_nikulinDecomposition_iff). From it, Tau Ceti derives the minimal `p`-adic realization and [Theorem 1.9.1 at odd primes](https://taucetiproject.org/docs/TauCeti/NumberTheory/IntegralLattice/Localization/Discriminant/PadicDiscriminant.html#TauCeti.IntegralLattice.squareClass_determinant_eq_padicDiscriminant).

### Roadmap coverage

All five layers are done: Layers 1 to 3 (lattices, duality, finite forms), Layer 4 (the overlattice correspondence, `H⊥/H` comparison and Lagrangian criteria in the integral and even settings), and Layer 5 (every rank-one and ADE table row, plus `D₈⁺ ≅ E₈`). Outside the charter, Tau Ceti has:

- the genus determined by [signature, discriminant bilinear form and the 2-adic localization](https://taucetiproject.org/docs/TauCeti/NumberTheory/IntegralLattice/Localization/Discriminant/Classification.html#TauCeti.IntegralLattice.sameGenus_iff_nonempty_isometry_and_localIntegralForm_two_equivalent);
- [the classes of a genus as adelic double cosets](https://taucetiproject.org/docs/TauCeti/NumberTheory/IntegralLattice/Localization/DoubleCoset.html#TauCeti.IntegralLattice.mem_range_doubleCosetClass_iff), with a proper version;
- local densities, and exact masses such as [`1/696729600` for `E₈`](https://taucetiproject.org/docs/TauCeti/NumberTheory/IntegralLattice/E8Genus.html#TauCeti.IntegralLattice.mass_typeE₈RootLattice);
- the 24 tabulated Niemeier lattices, which are [pairwise non-isometric](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Rank24/ReferenceLattices.html#TauCeti.NiemeierType.nonempty_isometry_lattice_iff);
- binary forms through Gauss reduction, including [reduction cycles of indefinite forms](https://taucetiproject.org/docs/TauCeti/NumberTheory/BinaryQuadraticForm/IndefiniteReduction/Cycles.html#TauCeti.BinaryQuadraticForm.sameCycle_reductionPerm_iff) and narrow class numbers.

## The frontier

- **Classification of 2-primary finite quadratic modules**: every nondegenerate 2-primary module [decomposes into dyadic generators](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/FiniteBilinearModule/Decomposition.html#TauCeti.FiniteQuadraticModule.exists_isometry_prod_pi_dyadic_of_natCard_eq_two_pow), and cyclic summands are classified. What remains is a normal form or complete invariant across several exponents, and Theorem 1.9.1 at `p = 2`.
- **Nikulin's existence theorems**: Tau Ceti proves that [opposite discriminant forms are equivalent to a common even unimodular overlattice with primitive embeddings](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Overlattice/Embedding.html#TauCeti.IntegralLattice.nonempty_discriminant_neg_isometry_iff_exists_primitive_overlattice). Three results remain open:
  - existence of an even lattice with a given signature and discriminant form;
  - the existence half of Theorem 3.6.2;
  - the converse of Corollary 1.9.4.

  The dyadic classification above is a prerequisite.
- **The dyadic local density and the mass formula**: at 2, only special cases of the density are computed. A Smith-Minkowski-Siegel formula also needs the adelic volume comparison for `SO(V)`. The double-coset description is in place, but the active `IntegralLattices` roadmap assigns the volume comparison to its successor `OrthogonalTamagawaAndLatticeMass`.
- **Indefinite unimodular classification**: [an even unimodular lattice with isotropic rational form splits off a hyperbolic plane](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Orthogonal/Isotropic.html#TauCeti.IntegralLattice.IsUnimodular.exists_isometry_hyperbolicPlane_orthogonalSum), and an odd one splits off `⟨±1⟩`. What remains is the induction to the full classification by rank, signature and type.
- **Completeness of the Niemeier table**: nothing yet proves that every even unimodular lattice of rank 24 is among the 24. There is also no classification in ranks ten to twenty-three.
