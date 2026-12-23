<!--tauceti-status:v1 {"roadmap":"HermitianKTheoryOfPoincareCategories","to_sha":"065d36b321dbe968ff5cf845f6f55a8cce0ac8b9","ts":"2026-12-17T07:28:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"flavour family §0.2, collapse criterion §0.3, Poincaré-level transport §0.4 and spectrum-level §0.5 all need Poincaré carriers","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"bounds §§2.1–2.3, §2.5, the stably-𝒞 refinement and D^p(R) form of §2.4","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"only X^{hC₂} and module duality exist; Ranicki's Poincaré complexes and pairs, Wu class, L^short and all surgery remain","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"enhanced truncations §6.0, Postnikov t-structure on D^p(R) §6.2, symmetric surgery §§6.3–6.6","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"f8b763895f9cfb4f91d94c6572b1d7d170b0ba792511543da282c94cb424d229","roadmap":"HermitianKTheoryOfPoincareCategories","to_sha":"065d36b321dbe968ff5cf845f6f55a8cce0ac8b9"}-->
# Status: HermitianKTheoryOfPoincareCategories

This file documents the status of the HermitianKTheoryOfPoincareCategories roadmap up until `065d36b` (2026-12-17T07:28:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0's module-level algebra is in place: the coefficient operations of §0.1, form-level transport to the opposite ring for §0.4, and the form-level Tate computation of §0.5. Layers 2, 4 and 6 each have a classical piece. These are the width criterion for projective and stably free complexes, homotopy fixed points and the termwise duality of chain complexes, and coherent rings of finite global dimension. Nothing that needs a Poincaré ∞-category, or a Grothendieck–Witt or L-spectrum, has begun.

### Named results

- **Projective and stably free models of bounded width**: a bounded complex of finitely generated projectives is homotopy equivalent to one concentrated in degrees `[k, l]` exactly when it is exact below `k` and its dual `Hom(K, R)` is exact above `l`. The same holds with stably free terms throughout. This is §2.4 for ordinary complexes, together with its free refinement ([`exists_homotopyEquiv_finite_projective_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/ProjectiveWidth.html#ChainComplex.exists_homotopyEquiv_finite_projective_iff), [`exists_homotopyEquiv_finite_isStablyFree_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/ProjectiveWidth.html#ChainComplex.exists_homotopyEquiv_finite_isStablyFree_iff)).
- **Symplectic forms and the Frobenius-twisted 2-torsion**: on a projective module, the diagonal of a skew-symmetric form is an `R`-linear map into `φ_*R[2]`, and every such map occurs. The forms with vanishing diagonal are exactly the norms `C − C.flip`. This is §0.5's statement that the `(−1)`-even forms are the symplectic ones ([`skewDiagonalTwoTorsion_surjective`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Tate/Skew.html#LinearMap.BilinForm.skewDiagonalTwoTorsion_surjective)).
- **Even forms are norms**: a symmetric form on a projective module is `C + C.flip` exactly when its Wu class vanishes. Over `ℤ` the line `⟨1⟩` is symmetric but not even ([`exact_symmNorm_symmDiagonal`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Tate/Symm.html#LinearMap.BilinForm.exact_symmNorm_symmDiagonal)).
- **Tate cohomology of the sign twist**: when `C₂` acts on `T` by negation, `Ĥ^even(C₂;−T) = T[2]` and `Ĥ^odd(C₂;−T) = T/2T`. For `−ℤ` the parities are therefore swapped relative to `ℤ` ([`tateCohomologyEvenNegEquivTorsionBy`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/TateCohomology/Negation.html#TauCeti.tateCohomologyEvenNegEquivTorsionBy)).
- **Finite resolutions over coherent rings**: over a coherent ring of global dimension at most `d`, every finitely presented module has a length-`d` resolution by finitely generated projectives ([`IsFPD.of_globalDimension_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/GlobalDimension.html#TauCeti.Module.IsFPD.of_globalDimension_le)).

### Notable definitions and infrastructure

- **Modules with involution, antistructures and their duals**: these are the invertible coefficients `M` on which every duality `Hom_R(−, M)` is built, including Wall's `R(ε)`. The dual `M^∨` over `Rᵐᵒᵖ` is again invertible and respects the involutions under double-dual evaluation ([`ModuleWithInvolution`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/Involution.html#TauCeti.ModuleWithInvolution), [`ModuleWithInvolution.dual`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/Involution/Dual.html#TauCeti.ModuleWithInvolution.dual)).
- **Coefficient duality and transport of pairings**: on finitely generated projectives, `D P = Hom_R(P, M)` satisfies biduality and has involutive transposition of pairings. This is the termwise duality that will give §4.7 its dual complex `DC`. Composing with `Hom_R(−, R)` matches `M`-valued pairings with pairings over `Rᵐᵒᵖ`, preserving nonsingularity and symmetry, which is the form-level input to §0.4 ([`DualModule`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/Involution/Duality.html#TauCeti.ModuleWithInvolution.DualModule), [`transportFormEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/Involution/Transport.html#TauCeti.ModuleWithInvolution.transportFormEquiv)).
- **Homotopy fixed points of a chain complex with involution**: `X^{hC₂}`, built from the standard free resolution. Ranicki's symmetric structures in §4.7 are classes in this complex ([`homotopyFixedPoints`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Involution/HomotopyFixedPoints.html#ChainComplex.homotopyFixedPoints)).

### Roadmap coverage

Layer 0 is partial. §0.1 is done, as are the module-level parts of §0.4 (transport of forms) and §0.5. The Tate inputs to §0.3 exist for the trivial coefficient and for the sign twist. The flavour family (§0.2), the collapse criterion (§0.3), transport of Poincaré structures (§0.4) and the spectrum-level §0.5 are untouched.

Layer 2 is partial. §2.4 is done for ordinary complexes, in both its projective and its stably free forms. The refinement for a general class `𝒞` with `Free ⊆ 𝒞 ⊆ Proj`, the `D^p(R)` statement, and all of §§2.1–2.3 and §2.5 remain.

Layer 4 is partial only through `X^{hC₂}` and the module-level duality. No symmetric Poincaré complex, short L-group or surgery result exists.

Layer 6 is partial. §6.1 appears done ([`IsCoherentRing`](https://taucetiproject.org/docs/TauCeti/RingTheory/Coherent/Basic.html#TauCeti.IsCoherentRing), next to the global-dimension bridges), while §§6.0 and 6.2–6.6 are untouched.

Layers 1, 3, 5, 7 and 8 are untouched.

## The frontier

- **Ranicki's symmetric Poincaré complexes (§4.7)**: what remains is the dual complex `DC`, built termwise from `D P`, and then the structure class `q ∈ H_n(Hom_R(DC, C)^{hC₂})`, the Poincaré condition, pairs and cobordism, `L^short_n` and the Wu class `v₀`. None of this needs a Poincaré ∞-category.
- **The rest of §2.4**: the stably-`𝒞` refinement, whose kernel step should follow the stably free cancellation lemmas now available. The `D^p(R)` statement waits on perfect-derived carriers.
- **§6.2's Postnikov t-structure on `D^p(R)`**: this needs §6.0's enhanced truncations from EnhancedDerivedSheaves. Its duality bounds come after.
- **Poincaré categories of perfect complexes**: §§0.2–0.4 at the level of Poincaré structures, the spectrum-level §0.5, and almost all of Layers 1–8 wait on GeometryOfNumbersAndQuadraticArithmetic §6.8a. That roadmap has to provide perfect-derived Poincaré ∞-categories, the genuine structures `Q^{≥m}_M`, and GW and L spectra. This blocks everything beyond classical algebra.
