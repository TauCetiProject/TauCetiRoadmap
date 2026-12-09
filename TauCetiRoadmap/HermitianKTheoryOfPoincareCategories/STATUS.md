<!--tauceti-status:v1 {"roadmap":"HermitianKTheoryOfPoincareCategories","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"dual coefficient over R^op and biduality; flavour family, Tate collapse, opposite-ring transport and shifted GW comparisons need Poincaré carriers","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"f8ad9f0b4d1da9ad78b0e08522c08846e9065b7e7447c2f397be26609a7d7aa9","roadmap":"HermitianKTheoryOfPoincareCategories","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: HermitianKTheoryOfPoincareCategories

This file documents the status of the HermitianKTheoryOfPoincareCategories roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the algebraic foundations of Layer 0 exist. Most of the coefficient operations of §0.1 are in place, along with the form-level Tate computation behind §0.5. Everything that needs Poincaré ∞-categories or Grothendieck–Witt and L-spectra has not begun, from the flavour family of §0.2 through Layer 8.

### Named results

- **Symplectic forms are norms** — on a projective module, a skew-symmetric bilinear form is `C − C.flip` for some `C` exactly when its diagonal vanishes. This is the form-level content of §0.5's identification of `(−1)`-even forms with symplectic forms ([`exact_skewNorm_skewDiagonal`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Tate/Skew.html#LinearMap.BilinForm.exact_skewNorm_skewDiagonal), with the corollary [`IsAlt.exists_sub_flip_eq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Basic.html#LinearMap.BilinForm.IsAlt.exists_sub_flip_eq)).
- **Even forms are norms** — a symmetric form on a projective module is `C + C.flip` exactly when its Wu class vanishes, that is, when all its diagonal values are even ([`exact_symmNorm_symmDiagonal`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Tate/Symm.html#LinearMap.BilinForm.exact_symmNorm_symmDiagonal)).
- **The Tate groups can be nonzero** — the form `(x, y) ↦ a·x·y` is not a symmetric norm when `a` is not even, and not a skew norm when `a ≠ 0`. Over `ℤ`, this is the roadmap's basic example: `⟨1⟩` is symmetric but not even ([`add_flip_ne_smul_mul`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Tate/Symm.html#LinearMap.BilinForm.add_flip_ne_smul_mul), [`sub_flip_ne_smul_mul`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Tate/Skew.html#LinearMap.BilinForm.sub_flip_ne_smul_mul)).
- **`R(ε)` is an invertible coefficient** — an ε-involution on a ring, which need only square to conjugation by `ε`, makes `R` an invertible module with involution, as §0.1(ii) requires ([`isInvertible_toModuleWithInvolution`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/Involution.html#TauCeti.Antistructure.isInvertible_toModuleWithInvolution)).

### Notable definitions and infrastructure

- **Modules with involution and invertibility** — the coefficient `M` on which every later duality `Hom_R(−, M)` will be built. The definition comes with a sign twist and with equivalences compatible with it ([`ModuleWithInvolution`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/Involution.html#TauCeti.ModuleWithInvolution), [`IsInvertible`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/Involution.html#TauCeti.ModuleWithInvolution.IsInvertible)).
- **Antistructures** — Wall's ε-involutions. They are the source of the coefficients `R(ε)` and of `−R = R(−1)` ([`Antistructure`](https://taucetiproject.org/docs/TauCeti/RingTheory/Antistructure.html#TauCeti.Antistructure)).
- **The Wu class of a symmetric form** — the diagonal modulo 2, as a quadratic map to `R ⧸ 2R`. It is the degree-zero case of the Wu obstruction that Layer 4's even complexes will need ([`symmDiagonal`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Tate/Symm.html#LinearMap.BilinForm.symmDiagonal)).

### Roadmap coverage

Layer 0 is partial. In §0.1 these are done: the rank-one and `R(ε)` coefficients, the sign twist with `−(−M) = M`, its triviality when `2 = 0`, the non-invertibility of the zero module, `R(−1)` as the twist of `R(1)`, and equivalences. The dual coefficient `M^∨` over `R^op` and its biduality are missing. In §0.5 only the classical form computation is there. §§0.2–0.4 and the spectrum-level statements of §0.5 are untouched. Layers 1–8 are untouched. The form-level Wu class is the only piece that anticipates Layer 4.

## The frontier

- **The dual coefficient** — construct `M^∨ = Hom_R(M, R)` as an invertible module with involution over `R^op`, and the canonical isomorphism `M^∨∨ ≅ M` respecting involutions. This is the last missing item of §0.1, and §0.4's transport needs it.
- **Diagonals as Frobenius-twisted 2-torsion** — §0.5 identifies the obstruction group with `Hom_R(P, φ_*R[2])`, using the action `r·a = r²a`. So far the diagonals of skew forms are identified only as [quadratic forms with zero polar form](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Tate/Skew.html#LinearMap.BilinForm.mem_range_skewDiagonal). The `𝔽₂[t]` check, where the diagonal of `xy` is `x²`, is the natural test.
- **Tate cohomology of the coefficients** — compute `Ĥ^0` and `Ĥ^{−1}` of `ℤ` and of `−ℤ`, and `Ĥ^{−1}(C₂;R) = R[2]` for a commutative ring, from the existing cyclic Tate cohomology. These are §0.1's twist check and the input to §0.3's collapse criterion.
- **Poincaré categories of perfect complexes** — §§0.2–0.4, the spectrum-level part of §0.5 and all of Layers 1–8 wait on GeometryOfNumbersAndQuadraticArithmetic §6.8a. That roadmap must supply perfect-derived Poincaré ∞-categories, the genuine structures `Q^{≥m}_M`, and GW and L spectra. The roadmap's own target file records that none of these carriers exists at its pins, so this is the blocker for everything beyond Layer 0's algebra.
