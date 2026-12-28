<!--tauceti-status:v1 {"roadmap":"QuantumFoundations","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"existence in the fundamental theorem of projective geometry; both Kakutani–Mackey Hilbertizations; quaternionic logics; normability of products","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"§4.1 outcome laws and moments, §4.2 Gaussian minimisers, §4.3 dynamics, §4.4 sectors, §4.5 the all-PVM carrier","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"Tricomi asymptotics at infinity; the hydrogen Hamiltonian's spectrum and Coulomb transform; §§9.1–9.3, 9.6–9.9","state":"partial"}],"readme_sha":"54f74d87f0ca7a0e28c718105aec37b934bac262184f37a00b3d55b2ddaf2134","roadmap":"QuantumFoundations","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: QuantumFoundations

This file documents the status of the QuantumFoundations roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** None of the roadmap's end theorems has landed, and three layers are partial. Layer 0 has the uniqueness half of the fundamental theorem of projective geometry and the closed-hyperplane continuity lemma of Kakutani–Mackey. Layer 4 has the vector-form uncertainty relations up to Robertson–Schrödinger. Layer 9 has most of the special-function theory of §9.4 and the hydrogenic radial functions, but none of the operator theory. Layers 1–3 and 5–8 have no milestone in the tree.

### Named results

- **Closed hyperplanes force continuity** — take a bijective semilinear map of complex Banach spaces, with infinite-dimensional domain, that sends closed hyperplanes onto closed hyperplanes. Its automorphism is the identity or conjugation, and the map and its inverse are bounded. This is §0.2's lemma: [`LinearEquiv.ringHom_eq_id_or_conj_and_continuous_and_continuous_symm`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/HyperplanePreserving.html#LinearEquiv.ringHom_eq_id_or_conj_and_continuous_and_continuous_symm).
- **The Robertson–Schrödinger inequality** — for formally self-adjoint A and B and ψ in D(AB) ∩ D(BA), (½|⟪ψ,[A,B]ψ⟫|)² + (Re⟪(A − a)ψ,(B − b)ψ⟫)² ≤ (‖(A − a)ψ‖·‖(B − b)ψ‖)². It sharpens the [commutator uncertainty inequality](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearPMap/Uncertainty.html#LinearPMap.IsFormalAdjoint.commutator_uncertainty) of Teschl's Theorem 8.2: [`LinearPMap.IsFormalAdjoint.robertson_schrodinger_le`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearPMap/Uncertainty.html#LinearPMap.IsFormalAdjoint.robertson_schrodinger_le).
- **The connection formula for Kummer and Tricomi functions** — DLMF 13.2.41, with both signs, for all complex parameters, alongside the Wronskian of ℳ and U and the integer-b limits: [`Complex.regularizedHGFun_eq_kummerU_add`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Kummer/Tricomi/Connection.html#Complex.regularizedHGFun_eq_kummerU_add).
- **The Laplace integral of Tricomi's function** — for Re a > 0 and Re z > 0, U(a,b,z) = Γ(a)⁻¹∫₀^∞ e^(−zt) t^(a−1)(1 + t)^(b−a−1) dt (DLMF 13.4.4): [`Complex.kummerU_eq_integral`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Kummer/Tricomi/LaplaceIntegral.html#Complex.kummerU_eq_integral).
- **Orthonormality of the hydrogenic radial functions** — for fixed ℓ the functions φ_(n,ℓ) are orthonormal on (0,∞), and [each solves the Coulomb radial equation](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/BoundState.html#TauCeti.hydrogenRadial_equation) at energy −1/n²: [`TauCeti.integral_hydrogenRadial_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/Orthonormality.html#TauCeti.integral_hydrogenRadial_mul).

### Notable definitions and infrastructure

- **Line-preserving maps and their inducing maps** — [`Projectivization.PreservesLines`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Projectivization/Collineation.html#Projectivization.PreservesLines) is the hypothesis of the fundamental theorem. Maps induced by injective semilinear maps satisfy it, and such maps [induce the same projective map exactly when they differ by a scalar](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Projectivization/MapEq.html#Projectivization.map_eq_map_iff).
- **Expectation and standard deviation for partial operators** — [`LinearPMap.expectation`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearPMap/Uncertainty.html#LinearPMap.expectation) and [`LinearPMap.stddev`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearPMap/Uncertainty.html#LinearPMap.stddev) let §4.2 be stated centred at ⟨A⟩_ψ. They are defined by inner products, not by §4.1's outcome laws.
- **Tricomi's function on the logarithmic plane** — [`Complex.kummerULog`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Kummer/Tricomi/Basic.html#Complex.kummerULog) is jointly entire in (a, b, w), including at integer b. §9.5 builds the irregular Coulomb functions and the hydrogen resolvent from it.

### Roadmap coverage

**Layer 0 is partial.** §0.1 has the definition, the easy direction and uniqueness up to a scalar with the field homomorphism determined. It lacks the fundamental theorem itself, and searches find no composition or inverse laws. §0.2 has its automatic-continuity lemma, but not the image formula, the reflexive-form lemma or the Hilbertization. §0.5 has only density in ℓ². Searches find nothing for the quaternionic logics of §0.4 or for normability of products.

**Layer 4 is partial.** §4.2 has the form and commutator inequalities, Robertson–Schrödinger at the expectations, the imaginary-proportionality criterion in vector form and eigenvector exclusion for canonical pairs. The Gaussian minimisers are missing. §§4.1, 4.3, 4.4 and 4.5 are untouched.

**Layer 9 is partial.** §9.4 has Kummer's equation for U, the Laplace integral, the Wronskian, the connection formula, the contiguous relations, the limits at the origin and the Laguerre comparison. Searches find no asymptotics of U at infinity. §9.5 has the Coulomb phase, the normalising constants and the hydrogenic radial functions. It lacks self-adjointness, the bound spectrum with multiplicity n² and the Coulomb transform. Searches find nothing for §§9.1–9.3 or 9.6–9.9.

**Layers 1, 2, 3, 5, 6, 7 and 8 are untouched.** Searches find no operational systems, POVMs, Gleason-type identification, second quantization, Uhlhorn's theorem or free Hamiltonian.

## The frontier

- **The fundamental theorem of projective geometry (§0.1).** A line-preserving bijection in rank at least three comes from a semilinear bijection. Uniqueness is now proved, so only existence remains, together with the composition and inverse laws. It blocks §§0.2–0.3 and Uhlhorn's theorem.
- **The rest of complex Kakutani–Mackey (§0.2).** This needs the image formula S(X) = (X⊥)⁰, the reflexive-form lemma that makes h Hermitian, and the equivalent-norm estimates.
- **Gaussian minimisers for §4.2.** These need NoncompactQuantumSymmetry P.5's canonical pair on its Schwartz core. Expectations as spectral first moments need §4.1's outcome laws, which in turn need the spectral PVM of SelfAdjointSpectralTheory.
- **Tricomi's asymptotics at infinity (§9.4).** The sectorial bound U ~ z^(−a) remains, and §9.5's boundary limits use it.
- **Products and Hilbert sums (§0.5).** Products are normable exactly when finitely many factors are nonzero, and the ℓ² topology is strictly finer than the product topology. The roadmap says these need only Mathlib.
