<!--tauceti-status:v1 {"roadmap":"OperatorAlgebraDynamics","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
# Status: OperatorAlgebraDynamics

This file documents the status of the OperatorAlgebraDynamics roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** D1's full crossed product is in place., and the twisted crossed product of a central cocycle now exists as a C⋆-algebra. In D2, Powers' unique-trace theorem for free groups is proved, but simplicity is not. D1, D2, D7 and D9 are partial. D3–D6 and D8 have not begun.

### Named results

- **Powers' unique-trace theorem.** On the reduced C⋆-algebra of a Powers group, every continuous linear functional φ with φ(1) = 1 and φ(ab) = φ(ba) is the canonical trace ⟨δ₁, xδ₁⟩ ([`apply_eq_canonicalTrace_of_trace`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/ReducedGroupAlgebra/Powers.html#TauCeti.IsPowersGroup.apply_eq_canonicalTrace_of_trace)). This covers free groups on at least two generators of any cardinality ([`FreeGroup.apply_eq_inner_of_trace`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/ReducedGroupAlgebra/FreeGroup.html#FreeGroup.apply_eq_inner_of_trace)).
- **Exactness of the crossed-product ideal sequence.** For a closed invariant ideal I, 0 → I⋊G → A⋊G → (A/I)⋊G → 0 is exact, as in Williams' Proposition 3.19 ([`fullCrossedProductMap_idealSubtypeHom_quotientMkHom_exact`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Action/CrossedProduct/Exact.html#TauCeti.CStarAction.fullCrossedProductMap_idealSubtypeHom_quotientMkHom_exact)).
- **The universal property of the full crossed product.** Nondegenerate homomorphisms A⋊_αG → M(B) correspond exactly to covariant pairs into M(B) whose coefficient map is nondegenerate, as in Williams' Theorem 2.61 ([`existsUnique_isMultiplierNondegenerate_extendToMultiplier_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Action/CrossedProduct/Universal.html#TauCeti.CStarAction.CovariantMultiplierHom.existsUnique_isMultiplierNondegenerate_extendToMultiplier_eq)).
- **Extreme KMS states are factor states.** For a unital C⋆-dynamical system and any real β, a β-KMS state is extreme in K_β exactly when its GNS von Neumann algebra is a factor, as in Bratteli–Robinson's Theorem 5.3.30 ([`mem_extremePoints_kmsStates_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Action/KMS/Extreme.html#TauCeti.CStarAction.mem_extremePoints_kmsStates_iff)).
- **Strong subadditivity of the von Neumann entropy.** S(ρ_ABC) + S(ρ_B) ≤ S(ρ_AB) + S(ρ_BC) for positive semidefinite tripartite matrices ([`vonNeumannEntropy_strong_subadditivity`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/StrongSubadditivity.html#Matrix.PosSemidef.vonNeumannEntropy_strong_subadditivity)).

### Notable definitions and infrastructure

- **The full crossed product** ([`FullCrossedProduct`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Action/CrossedProduct/Full.html#TauCeti.CStarAction.FullCrossedProduct)) completes C_c(G,A) in the universal norm, for any locally compact G and with no separability assumption.
- **The twisted full crossed product** ([`CentralCocycle.FullCrossedProduct`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Action/CentralTwist/Full.html#TauCeti.CStarAction.CentralCocycle.FullCrossedProduct)) is A⋊_(α,ω)G for a central multiplier cocycle ω. Every twisted covariant pair [extends to it](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Action/CentralTwist/Full.html#TauCeti.CStarAction.CentralCovariantPair.integratedFull), and its twisted L¹ completion is [isometrically Bochner L¹](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Action/CentralTwist/L1.html#TauCeti.CStarAction.CentralCocycle.ConvolutionAlgebra.completionEquivL1).
- **The modular conjugation of a KMS state** ([`modularConjugation`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Action/KMS/ModularConjugation.html#TauCeti.CStarAction.IsKMSState.modularConjugation)) is an antiunitary J₀ with J₀M′J₀ ⊆ M.

### Roadmap coverage

**D1** is partial. Done:
- the full product, with functoriality, the universal property, the ideal exact sequence and the Bochner L¹ identification;
- the discrete unital case and the free-group identification;
- in the Borel prefix, the Polish unitary group and automatic continuity of Borel homomorphisms;
- in the central-twist section, the twisted L¹ algebra and its Bochner identification, the full twisted product A⋊_(α,ω)G, and injectivity of C_c(G,A) into it for inner-regular measures.

Missing from D1:
- A⋊_idG ≅ A⊗_max C*(G);
- for the twisted product, the multiplier maps i_A and i_G with its universal property, cochain transport, the twisted exact sequence and the ω = 1 comparison with the untwisted product;
- the Borel circle extensions.

**D2** is partial. Done:
- the regular algebra, discrete Fourier coefficients with a faithful identity coefficient, and the twisted regular pair;
- a projective left-regular family for measurable circle multipliers;
- the Powers partition, averaging and Dixmier property, and the unique trace.

Missing from D2: independence of the regular norm from ρ, the regular Hilbert module, simplicity of reduced Powers-group algebras and amenability.

**D7** is partial. It has KMS and ground-state theory, Gibbs states, perturbations and the factor characterisation, but no Choquet simplex and no modular characterisation.

**D9** is partial. It has finite-volume spin systems and entropy through strong subadditivity, but no quasi-local algebra and no thermodynamic limit.

**D3–D6** and **D8** are untouched.

## The frontier

- **Simplicity of reduced Powers-group algebras.** The averaging estimate and the unique trace are in place. What remains is the ideal argument: average a positive element of a nonzero ideal to within distance 1 of the unit, then pass to algebraic ideals.
- **The universal property of A⋊_(α,ω)G.** The completion, the lift and the extended integrated forms exist. Still needed are the canonical maps i_A and i_G into its multiplier algebra, disintegration, the twisted approximate identity and the ω = 1 isomorphism with D1's product.
- **The reduced crossed product.** Prove that the regular norm does not depend on the faithful ρ, and package the identity Fourier coefficient as a conditional expectation. The regular Hilbert module waits on gap:hilbert-module-adjointables.
- **The rest of D1's untwisted targets.** Prove A⋊_idG ≅ A⊗_max C*(G). The tree has a maximal tensor norm but not this identification. Also build the Borel circle extensions on the automatic-continuity results.
- **The KMS simplex and the thermodynamic limit.** Show that K_β is a Choquet simplex now that its extreme points are known. Identifying the modular group with τ_{−βt} still needs a modular operator. In D9, build the quasi-local algebra and show that cluster points of finite-volume Gibbs states are KMS.
