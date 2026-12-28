<!--tauceti-status:v1 {"roadmap":"HermitianKTheoryOfPoincareCategories","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"flavour family §0.2, collapse criterion §0.3, Poincaré-level transport §0.4 and spectrum-level §0.5 all need Poincaré carriers","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"bounds §§2.1–2.3, §2.5, and the D^p(R) form of §2.4","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"X^{hC₂}, DC and Hom(K,DK)^{hC₂} exist; Ranicki's Poincaré complexes and pairs, Wu class, L^short and all surgery remain","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"enhanced truncations §6.0, Postnikov t-structure on D^p(R) §6.2, symmetric surgery §§6.3–6.6","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"f8b763895f9cfb4f91d94c6572b1d7d170b0ba792511543da282c94cb424d229","roadmap":"HermitianKTheoryOfPoincareCategories","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: HermitianKTheoryOfPoincareCategories

This file documents the status of the HermitianKTheoryOfPoincareCategories roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The module-level algebra of Layer 0 is in place: the coefficient operations of §0.1, the form-level transport of §0.4 and the form-level Tate computation of §0.5. Layer 2's width criterion §2.4 is done for ordinary complexes, including every refinement. Layer 4 now has Ranicki's dual complex and the homotopy-invariant complex of symmetric structures, and Layer 6 has coherent rings of finite global dimension. Nothing that needs a Poincaré ∞-category, or a Grothendieck–Witt or L-spectrum, has begun.

### Named results

- **Models of bounded width** — a bounded complex of finitely generated projectives is homotopy equivalent to one concentrated in degrees `[k, l]` exactly when it is exact below `k` and its dual is exact above `l`. The same holds with terms stably in any class `𝒞` of finitely generated projectives closed under sums, and with the coefficient dual `Hom_R(K, M)` for an invertible `M` ([`exists_homotopyEquiv_stably_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/ProjectiveWidth.html#ChainComplex.exists_homotopyEquiv_stably_iff), [`IsInvertible.exists_homotopyEquiv_finite_projective_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Involution/Width.html#TauCeti.ModuleWithInvolution.IsInvertible.exists_homotopyEquiv_finite_projective_iff)).
- **Homotopy invariance of symmetric structures** — a homotopy equivalence `K′ ≃ K` induces a quasi-isomorphism `Hom_R(K, DK)^{hC₂} → Hom_R(K′, DK′)^{hC₂}`, even though the homotopies need not commute with transposition. This is what makes Ranicki's structure classes independent of the chosen model ([`quasiIso_symmetricPairingComplexMap`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Involution/PairingComplex.html#TauCeti.ModuleWithInvolution.quasiIso_symmetricPairingComplexMap)).
- **Symplectic forms and the Frobenius-twisted 2-torsion** — on a projective module, the diagonal of a skew-symmetric form is an `R`-linear map into `φ_*R[2]`, every such map occurs, and the forms with vanishing diagonal are exactly the norms `C − C.flip` ([`skewDiagonalTwoTorsion_surjective`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Tate/Skew.html#LinearMap.BilinForm.skewDiagonalTwoTorsion_surjective)).
- **Even forms are norms** — a symmetric form on a projective module is `C + C.flip` exactly when its Wu class vanishes, and over `ℤ` the line `⟨1⟩` is symmetric but not even ([`exact_symmNorm_symmDiagonal`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Tate/Symm.html#LinearMap.BilinForm.exact_symmNorm_symmDiagonal)).
- **Finite resolutions over coherent rings** — over a coherent ring of global dimension at most `d`, every finitely presented module has a length-`d` resolution by finitely generated projectives ([`IsFPD.of_globalDimension_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/GlobalDimension.html#TauCeti.Module.IsFPD.of_globalDimension_le)).

### Notable definitions and infrastructure

- **Modules with involution and their duals** — the invertible coefficients `M`, including Wall's `R(ε)`, on which every duality `Hom_R(−, M)` is built. The dual `M^∨` over `Rᵐᵒᵖ` is again invertible, and an invertible coefficient generates the module category ([`ModuleWithInvolution`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/Involution.html#TauCeti.ModuleWithInvolution), [`ModuleWithInvolution.dual`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/Involution/Dual.html#TauCeti.ModuleWithInvolution.dual)).
- **Ranicki's dual complex** — `(DC)_p = Hom_R(C_(−p), M)`, built from the termwise duality. It has a bidual map `C → DDC` that is an isomorphism on finitely generated projective complexes, and it is functorial in homotopies. This is the duality on which §4.7's Poincaré condition will be stated ([`formDualComplex`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Involution/DualComplex.html#TauCeti.ModuleWithInvolution.formDualComplex)).
- **The complex of pairings and its homotopy fixed points** — `Hom_R(K, DL)`, with its involutive transposition, together with the homotopy fixed points `X^{hC₂}` taken with Ranicki's standard resolution. These preserve quasi-isomorphisms, and `Hom_R(K, DK)^{hC₂}` is where symmetric structures will live ([`pairingComplex`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Involution/PairingComplex.html#TauCeti.ModuleWithInvolution.pairingComplex), [`homotopyFixedPoints`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Involution/HomotopyFixedPoints.html#ChainComplex.homotopyFixedPoints)).

### Roadmap coverage

Layer 0 is partial. §0.1 is done, as are the module-level parts of §0.4 (transport of forms) and §0.5, and the Tate inputs to §0.3 exist for the trivial coefficient and the sign twist. The flavour family (§0.2), the collapse criterion (§0.3), transport of Poincaré structures (§0.4) and the spectrum-level §0.5 are untouched.

Layer 2 is partial. §2.4 is done for ordinary complexes: projective, stably free and stably-`𝒞` models, with either `Hom(K, R)` or `Hom_R(K, M)` as the dual. Its `D^p(R)` statement and all of §§2.1–2.3 and §2.5 remain.

Layer 4 is partial. The chain-level ingredients of §4.7 exist: `X^{hC₂}`, the dual complex `DC`, and the homotopy-invariant complex `Hom_R(K, DK)^{hC₂}`. No Poincaré complex, short L-group or surgery result exists.

Layer 6 is partial. §6.1 appears done ([`IsCoherentRing`](https://taucetiproject.org/docs/TauCeti/RingTheory/Coherent/Basic.html#TauCeti.IsCoherentRing)), while §§6.0 and 6.2–6.6 are untouched.

Layers 1, 3, 5, 7 and 8 are untouched: the tree index holds no Poincaré category, Grothendieck–Witt or L-spectrum.

## The frontier

- **Ranicki's symmetric Poincaré complexes (§4.7)** — the ingredients are all here. What remains is to define structures as homology classes of `Hom_R(C, DC)^{hC₂}` (the README phrases it with `Hom_R(DC, C)`), the Poincaré condition, pairs and cobordism, the group `L^short_n`, and the Wu class `v₀` with even complexes. None of this needs a Poincaré ∞-category.
- **§2.4 in `D^p(R)`** — every ordinary-complex form is proved. The derived statement waits on perfect-derived carriers.
- **§6.2's Postnikov t-structure on `D^p(R)`** — this needs §6.0's enhanced truncations from EnhancedDerivedSheaves, and its duality bounds come after.
- **Poincaré categories of perfect complexes** — §§0.2–0.4 at the level of Poincaré structures, the spectrum-level §0.5, and almost all of Layers 1–8 wait on GeometryOfNumbersAndQuadraticArithmetic §6.8a. That roadmap has to supply perfect-derived Poincaré ∞-categories, the genuine structures `Q^{≥m}_M`, and the GW and L spectra. This blocks everything beyond classical algebra.
