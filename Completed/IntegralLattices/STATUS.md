<!--tauceti-status:v1 {"roadmap":"IntegralLattices","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"acfcb42cf086cfb35062194ed72971c20f6df3ec9929f3d84e45262ccef0a72e","roadmap":"IntegralLattices","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: IntegralLattices

This file documents the status of the IntegralLattices roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All five layers are done, and the summit is the `D₈⁺ ≅ E₈` glue isometry. Beyond the charter, Tau Ceti has a local theory at every prime that ends in a canonical 2-adic symbol, Hasse–Minkowski over `ℚ`, gluing along discriminant forms and the failure of cancellation over `ℤ`. Still missing are a complete classification of 2-primary finite quadratic modules, Nikulin's existence theorems, spinor genera inside a genus, the general mass formula, and any complete classification in ranks ten and above.

### Named results

- **The `D₈⁺ ≅ E₈` isometry** — spinor glue enlarges `D₈` to a lattice that is [explicitly isometric to the `E₈` root lattice](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/RootLattice/D8Plus/Isometry.html#TauCeti.IntegralLattice.typeE₈IsometryD8Plus).
- **Nikulin's even-overlattice correspondence** — [the even overlattices of an even lattice correspond to the quadratic-isotropic subgroups `H` of its discriminant module](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Overlattice/Isotropic.html#TauCeti.IntegralLattice.evenIntermediateCarrierOrderIsoIsotropicSubgroup), with discriminant form `H⊥/H`.
- **Milgram's theorem** — for an even nondegenerate lattice, [the Gauss-sum invariant of the discriminant form is `t₊ - t₋` mod 8](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Milgram.html#TauCeti.IntegralLattice.gaussSign_discriminantQuadraticModule_eq_sigPos_sub_sigNeg). Hence [positive definite even unimodular lattices exist exactly in ranks divisible by eight](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/PosDef/EvenUnimodular.html#TauCeti.IntegralLattice.exists_isEven_isUnimodular_isPosDef_iff).
- **Nikulin's comparison theorem** — [two nondegenerate finite quadratic modules are isometric exactly when their polar pairings are isometric and their Gauss-sum invariants agree](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/FiniteBilinearModule/Comparison.html#TauCeti.FiniteQuadraticModule.nonempty_isometry_iff_bilinear_isometry_and_gaussSign_eq).
- **The Hasse–Minkowski theorem over `ℚ`** — [two rational quadratic forms are isometric exactly when they are isometric over every `ℚ_p` and have the same signature](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/Rat.html#QuadraticForm.equivalent_iff_forall_padic_and_sigPos_eq_and_sigNeg_eq).

### Notable definitions and infrastructure

- [Integral lattices](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Basic.html#TauCeti.IntegralLattice) use one carrier for definite, indefinite and degenerate forms. The degenerate ones reach the nondegenerate theory through the radical quotient.
- [Gluing along discriminant forms](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Overlattice/Graph.html#TauCeti.IntegralLattice.glueAlongDiscriminant) joins two even lattices along an isometry between one discriminant form and the negative of the other. The result is even and unimodular, and both factors embed primitively.
- The **2-adic symbol** of a dyadic Jordan splitting records scale, rank, type, sign and oddity. Oddity fusion and sign walking bring it to canonical form, and [the canonical symbol is a complete invariant over `ℤ₂`](https://taucetiproject.org/docs/TauCeti/NumberTheory/IntegralLattice/Dyadic/Symbol/Canonical.html#LinearMap.BilinForm.IsJordanSplitting.equivalent_iff_of_eqvGen_move_of_isCanonical). For a lattice of odd determinant it is now computed in closed form: one constituent of scale `1`, with [sign `χ₈(det L)`](https://taucetiproject.org/docs/TauCeti/NumberTheory/IntegralLattice/Dyadic/Symbol/Unimodular.html#TauCeti.IntegralLattice.twoAdicSymbol_sign_of_isUnit_determinant) and the norm of a characteristic vector modulo 8 as its oddity. It is checked on `E₈`, `I₈`, the hyperbolic plane and small binary forms.

### Roadmap coverage

Layers 1 to 5 are all done, including every rank-one and ADE row of Layer 5's table and the `D₈ ⊂ E₈` glue calculation. Beyond the charter, Jordan splittings [exist at every prime](https://taucetiproject.org/docs/TauCeti/NumberTheory/IntegralLattice/JordanSplitting.html#TauCeti.IntegralLattice.exists_isJordanSplitting_localIntegralForm) and classify localizations at odd primes. The genus is characterized through the genus symbol and the rational form, and [cancellation fails over `ℤ`](https://taucetiproject.org/docs/TauCeti/NumberTheory/IntegralLattice/Cancellation.html#TauCeti.IntegralLattice.not_forall_nonempty_isometry_of_orthogonalSum). Other results outside the charter are [van der Blij's congruence](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Characteristic/VanDerBlij.html#TauCeti.IntegralLattice.vanDerBlij), Hermite's finiteness theorem, and the classification of positive definite unimodular lattices up to rank nine.

## The frontier

- **Classification of 2-primary finite quadratic modules, and Nikulin's existence theorems**: cyclic dyadic modules, 2-elementary modules and fixed-exponent sums of dyadic planes are classified, and every module decomposes into Nikulin's generators. Missing is a complete invariant for sums across several exponents. No theorem yet produces an even lattice with a prescribed signature and discriminant form.
- **Indefinite unimodular classification**: an even unimodular lattice with isotropic rational form [splits off a hyperbolic plane](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Orthogonal/Isotropic.html#TauCeti.IntegralLattice.IsUnimodular.exists_isometry_hyperbolicPlane_orthogonalSum). The induction that classifies these lattices by rank, signature and type has not been done.
- **Spinor genera in a genus**: the [group of proper spinor genera](https://taucetiproject.org/docs/TauCeti/NumberTheory/IntegralLattice/Localization/SpinorGenusClassGroup.html#TauCeti.IntegralLattice.ProperSpinorGenusClassGroup) is finite in rank at least two, and its exponent divides two. Nothing yet identifies it with the spinor genera inside a genus.
- **The dyadic local density and the mass formula**: local densities are computed at primes not dividing `2 det`, but at 2 only for rank one and the hyperbolic plane. A Smith–Minkowski–Siegel formula also needs a comparison of adelic volumes for `SO(V)`.
- **Completeness of the Niemeier table**: nothing yet proves that every even unimodular lattice of rank 24 is one of the 24 tabulated ones, and ranks ten to twenty-three are unclassified.
