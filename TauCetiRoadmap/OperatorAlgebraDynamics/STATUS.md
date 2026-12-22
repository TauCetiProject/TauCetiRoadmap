<!--tauceti-status:v1 {"roadmap":"OperatorAlgebraDynamics","to_sha":"8e79718bb615237855c8662226bfb51ab981f149","ts":"2026-12-14T18:33:09Z"}-->
# Status: OperatorAlgebraDynamics

This file documents the status of the OperatorAlgebraDynamics roadmap up until `8e79718` (2026-12-14T18:33:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** D1's full crossed product is in place, with its universal property, its ideal exact sequence, the Bochner L¹ identification and the free-group algebra. The twisted crossed product for central cocycles has its L¹ algebra and integrated forms but has not been completed. D2, D7 and D9 are partial, and D3–D6 and D8 have not begun.

### Named results

- **Exactness of the crossed-product ideal sequence.** For a closed invariant ideal I, 0 → I⋊G → A⋊G → (A/I)⋊G → 0 is exact, as in Williams' Proposition 3.19 ([`fullCrossedProductMap_idealSubtypeHom_quotientMkHom_exact`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Action/CrossedProduct/Exact.html#TauCeti.CStarAction.fullCrossedProductMap_idealSubtypeHom_quotientMkHom_exact)).
- **The universal property of the full crossed product.** Nondegenerate homomorphisms A⋊_αG → M(B) correspond exactly to covariant pairs into M(B) with nondegenerate coefficient map, as in Williams' Theorem 2.61 ([`existsUnique_isMultiplierNondegenerate_extendToMultiplier_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Action/CrossedProduct/Universal.html#TauCeti.CStarAction.CovariantMultiplierHom.existsUnique_isMultiplierNondegenerate_extendToMultiplier_eq)).
- **Extreme KMS states are factor states.** For a unital C⋆-dynamical system and any real β, a β-KMS state is extreme in K_β exactly when its GNS von Neumann algebra is a factor, as in Bratteli–Robinson's Theorem 5.3.30 ([`mem_extremePoints_kmsStates_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Action/KMS/Extreme.html#TauCeti.CStarAction.mem_extremePoints_kmsStates_iff)).
- **Strong subadditivity of the von Neumann entropy.** S(ρ_ABC) + S(ρ_B) ≤ S(ρ_AB) + S(ρ_BC) for positive semidefinite tripartite matrices ([`vonNeumannEntropy_strong_subadditivity`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/StrongSubadditivity.html#Matrix.PosSemidef.vonNeumannEntropy_strong_subadditivity)).
- **Automatic continuity of Borel homomorphisms.** A Borel-measurable homomorphism from a Polish or locally compact group into a separable group is continuous ([`continuous_of_measurable_monoidHom`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Baire.html#TauCeti.continuous_of_measurable_monoidHom)), so unitary representations with measurable matrix coefficients are strongly continuous.

### Notable definitions and infrastructure

- **The full crossed product** ([`FullCrossedProduct`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Action/CrossedProduct/Full.html#TauCeti.CStarAction.FullCrossedProduct)) completes C_c(G,A) in the universal norm for any locally compact G. Its L¹ completion is [isometrically identified with Bochner L¹(G,A)](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Action/Convolution/L1.html#TauCeti.CStarAction.ConvolutionAlgebra.completionEquivL1), with product and involution matching twisted L¹ convolution.
- **The twisted convolution ⋆-algebra of a central cocycle** ([`ConvolutionAlgebra`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Action/CentralTwist/Algebra.html#TauCeti.CStarAction.CentralCocycle.ConvolutionAlgebra)) is a normed ⋆-algebra under the L¹ norm. Twisted covariant pairs integrate to [contractive ⋆-homomorphisms on its L¹ completion](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Action/CentralTwist/Integrated.html#TauCeti.CStarAction.CentralCovariantPair.integratedStarAlgHomL1), and the twisted regular pair of a faithful ρ is [injective on C_c(G,A)](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Action/CentralTwist/Regular.html#TauCeti.CStarAction.CentralCovariantPair.injective_integratedOperator_regular). These are the inputs for the twisted universal norm.
- **The modular conjugation of a KMS state** ([`modularConjugation`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Action/KMS/ModularConjugation.html#TauCeti.CStarAction.IsKMSState.modularConjugation)) is the antiunitary J₀ with J₀M′J₀ ⊆ M. It is the commutant machinery that the simplex and modular work will need.

### Roadmap coverage

**D1** is partial. Done: the full product with functoriality, the universal property, the ideal exact sequence, the Bochner L¹ identification (which earlier reports listed as missing), the discrete unital case and the free-group identification. In the Borel prefix, the Polish unitary group and automatic continuity are done. In the central-twist section, cocycles, twisted convolution, the normed L¹ ⋆-algebra, integrated ⋆-homomorphisms and the injective regular pair on C_c are done. Missing: A⋊_idG ≅ A⊗_max C*(G), the twisted universal norm and A⋊_(α,ω)G, and the Borel circle extensions. **D2** is partial. It has the regular algebra, discrete Fourier coefficients with a faithful identity coefficient, Powers' projection estimate, the partition property and the twisted regular pair. It lacks ρ-independence of the regular norm, the regular Hilbert module, the simplicity theorem and amenability. **D7** is partial: it has KMS and ground-state theory, Gibbs states, perturbations and the factor characterisation, but no Choquet simplex and no modular characterisation. **D9** is partial: it has finite-volume spin systems and entropy through strong subadditivity, but no quasi-local algebra or thermodynamic limit. **D3–D6** and **D8** are untouched.

## The frontier

- **The twisted full crossed product.** Build the universal norm over twisted covariant pairs and complete it to A⋊_(α,ω)G, following the untwisted pattern. Definiteness on C_c is in place. Injectivity on the L¹ completion, the twisted approximate identity and the twisted Bochner L¹ identification are not.
- **The rest of D1.** Prove A⋊_idG ≅ A⊗_max C*(G). The tree has a maximal tensor product for unital C⋆-algebras, but not the identification. Also build the Borel circle extensions on the automatic-continuity results.
- **The reduced crossed product.** Prove that the regular norm does not depend on the faithful ρ, and package the identity Fourier coefficient as a conditional expectation. The regular Hilbert module waits on gap:hilbert-module-adjointables.
- **Simplicity of the reduced free-group algebras.** Powers' projection estimate and the partition property are in place. What remains is Powers' averaging argument and the unique trace.
- **The KMS simplex and the thermodynamic limit.** Show that K_β is a Choquet simplex now that its extreme points are known. Identifying the modular group with τ_{−βt} still needs a modular operator. In D9, build the quasi-local algebra and show that cluster points of finite-volume Gibbs states are KMS.
