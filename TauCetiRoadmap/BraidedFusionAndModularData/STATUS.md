<!--tauceti-status:v1 {"roadmap":"BraidedFusionAndModularData","to_sha":"bc7cb2e1eadb2c76f818a520eb6957b25df51b1f","ts":"2026-12-15T02:42:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"centralizer fusion subcategories, the transparent centre C', and the central braided functor C ⊠ C^rev → Z(C)","state":"untouched"},{"id":"Layer 1","remaining":"character identities h_j(i)=S_ij/d_j (1.1); transparent-centre/factorizability/S-invertibility equivalences (1.2)","state":"partial"},{"id":"Layer 2","remaining":"S² = dim(C)E and inverse, Verlinde formula and fusion diagonalization, modularity of the Drinfeld centre","state":"untouched"},{"id":"Layer 3","remaining":"Gauss sums τ± with τ+τ- = dim(C), (ST)³ = τ- S², S⁴ = dim(C)² I, projective SL₂(ℤ) action","state":"untouched"}],"readme_sha":"f5c170ea2b8764371b1e4089fb8e9ab805401e13e201a2023c0236d77332a34a","roadmap":"BraidedFusionAndModularData","to_sha":"bc7cb2e1eadb2c76f818a520eb6957b25df51b1f"}-->
# Status: BraidedFusionAndModularData

This file documents the status of the BraidedFusionAndModularData roadmap up until `bc7cb2e` (2026-12-15T02:42:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The modular data are now defined: the S-matrix, the duality matrix and the T-matrix, together with the elementary symmetries of `S`. That is part of Layer 1.1. Centralizers and the transparent centre (Layer 0) have not begun. Nondegeneracy, the modular identities, Gauss sums and the modular-group action (Layers 1.2, 2 and 3) are also untouched.

### Named results

- **Symmetry of the S-matrix**: in a braided spherical category over ℂ, `S_ij = S_ji` ([`sMatrix_comm`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Braided/Modular/SMatrix.html#TauCeti.sMatrix_comm), in matrix form [`sMatrix_transpose`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Braided/Modular/SMatrix.html#TauCeti.sMatrix_transpose)).
- **Duality of the S-matrix**: replacing both simple classes by their duals leaves the entry unchanged ([`sMatrix_eq_of_iso_rightDual`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Braided/Modular/SMatrix.html#CategoryTheory.Iso.sMatrix_eq_of_iso_rightDual)). This comes from the trace identity [`leftTrace_braiding_comp_braiding_rightDual`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Pivotal/Braided.html#TauCeti.leftTrace_braiding_comp_braiding_rightDual) for double braidings of duals.
- **The unit row and column**: `S_0j = d_j` and `S_i0 = d_i`. This is the unnormalized convention the roadmap fixes ([`sMatrix_classOf_unit`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Braided/Modular/SMatrix.html#TauCeti.sMatrix_classOf_unit), [`sMatrix_classOf_unit_right`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Braided/Modular/SMatrix.html#TauCeti.sMatrix_classOf_unit_right)).

### Notable definitions and infrastructure

- **The S-matrix** [`sMatrix`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Braided/Modular/SMatrix.html#TauCeti.sMatrix): the left trace of `β_(S_i,S_j) ≫ β_(S_j,S_i)`, read as a complex number and indexed by simple classes. It is [independent of the chosen representatives](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Braided/Modular/SMatrix.html#CategoryTheory.Iso.sMatrix_eq_of_iso), so every later matrix identity can be stated on classes.
- **The duality and T-matrices**: [`dualMatrix`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Braided/Modular/SMatrix.html#TauCeti.dualMatrix) is the permutation matrix `E`, and [`tMatrix`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Braided/Modular/SMatrix.html#TauCeti.tMatrix) is the diagonal matrix of inverse twists `θ_i⁻¹`. Both follow the conventions the README fixes for `S² = dim(C) E` and `(ST)³ = τ₋ S²`. So far they come only with formulas for their entries.
- **Supplier inputs already present**: the PivotalSpherical results this roadmap consumes exist. They include [`globalDim_ne_zero`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Pivotal/Character.html#TauCeti.globalDim_ne_zero) and [the ribbon structure on the centre of a spherical fusion category](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Center/Ribbon.html#CategoryTheory.Center.ribbonCategory_of_sphericalCategory_of_charZero). Fusion coefficients and the split Grothendieck ring are also available.

### Roadmap coverage

Layer 1 is partial. Of 1.1, the definition of `S` and its symmetry, duality, unit-row and representative-independence statements are done. The multiplicative character identities `h_j(i) = S_ij/d_j` and the fusion-coefficient relation remain. Of 1.2, nothing has landed: neither factorizability nor invertibility of `S`. Layers 0, 2 and 3 are untouched. A search of the tree index finds no centralizer subcategories, no transparent (Müger) centre and no central functor `C ⊠ C^rev → Z(C)`. It also finds no square identity, Verlinde formula, categorical Gauss sums or projective `SL₂(ℤ)` action. The T-matrix definition is Layer 3 groundwork, but it is not a milestone of that layer.

## The frontier

- **Character identities (1.1)**: prove that `i ↦ S_ij/d_j` defines a character of the Grothendieck ring, using `leftDim_ne_zero_of_simple` and the existing fusion coefficients. This closes 1.1 and is the key input to orthogonality in 2.1.
- **Centralizers and the transparent centre (0.1)**: construct `D'` as a fusion subcategory, prove `D ⊆ D''` and that centralizers reverse inclusion, and define `C'`. Nothing here has started. It is a prerequisite for all of 1.2.
- **The central functor (0.2)**: build the braided functor `C ⊠ C^rev → Z(C)`. A Deligne product of linear categories exists in the tree index, but its braided monoidal refinement does not.
- **The square identity (2.1)**: `S² = dim(C) E` and the inverse of `S` for modular `C`. This needs the character identities and the 1.2 nondegeneracy criterion.
- **Gauss sums (3.1)**: define `τ±` from the twists and prove `τ₊τ₋ = dim(C)`. The twist and the global-dimension positivity suppliers are in place, but the computation depends on Layer 2.
