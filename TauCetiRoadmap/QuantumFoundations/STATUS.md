<!--tauceti-status:v1 {"roadmap":"QuantumFoundations","to_sha":"c3634970602cfda496efbee292a0eebe0784534c","ts":"2026-12-15T19:26:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the fundamental theorem of projective geometry, both Kakutani–Mackey Hilbertizations beyond the hyperplane lemma, quaternionic logics, normability of products","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"§4.1 outcome laws and moments, §4.2 Gaussian minimisers and operator form, §4.3 dynamics, §4.4 sectors, §4.5 the all-PVM carrier","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"Tricomi's Laplace representation and asymptotics; the hydrogen Hamiltonian's spectrum and Coulomb transform; §§9.1–9.3, 9.6–9.9","state":"partial"}],"readme_sha":"54f74d87f0ca7a0e28c718105aec37b934bac262184f37a00b3d55b2ddaf2134","roadmap":"QuantumFoundations","to_sha":"c3634970602cfda496efbee292a0eebe0784534c"}-->
# Status: QuantumFoundations

This file documents the status of the QuantumFoundations roadmap up until `c363497` (2026-12-15T19:26:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** None of the roadmap's end theorems has landed. Three layers are partial. Layer 0 has the language of collineations and the closed-hyperplane automatic-continuity lemma, which is the analytic core of Kakutani–Mackey. Layer 4 has commutator uncertainty relations for formally self-adjoint operators. Layer 9 has most of the special-function theory of §9.4 and the hydrogenic radial functions, but none of the operator theory. Layers 1–3 and 5–8 have no milestone in the tree.

### Named results

- **Closed hyperplanes force continuity** — take a bijective semilinear map of complex Banach spaces, with infinite-dimensional domain, that sends closed hyperplanes onto closed hyperplanes. Its automorphism is the identity or conjugation, and the map and its inverse are bounded. This is §0.2's lemma: [`LinearEquiv.ringHom_eq_id_or_conj_and_continuous_and_continuous_symm`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/HyperplanePreserving.html#LinearEquiv.ringHom_eq_id_or_conj_and_continuous_and_continuous_symm).
- **The commutator uncertainty inequality** — for formally self-adjoint A and B, ψ in D(AB) ∩ D(BA) and real a and b, ½|⟪ψ, [A,B]ψ⟫| ≤ ‖(A − a)ψ‖·‖(B − b)ψ‖ (Teschl, Theorem 8.2): [`LinearPMap.IsFormalAdjoint.commutator_uncertainty`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearPMap/Uncertainty.html#LinearPMap.IsFormalAdjoint.commutator_uncertainty).
- **Eigenvector exclusion for canonical pairs** — if PQ − QP = i on the common domain, no nonzero vector there is an eigenvector of P or of Q. The canonical bound is ½‖ψ‖², as the roadmap demands: [`LinearPMap.IsFormalAdjoint.not_eigenvector_left_and_right_of_canonical_commutator`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearPMap/Uncertainty.html#LinearPMap.IsFormalAdjoint.not_eigenvector_left_and_right_of_canonical_commutator).
- **The connection formula for Kummer and Tricomi functions** — DLMF 13.2.41, with both signs, for all complex parameters. Alongside it are the Wronskian of ℳ and U, which is −z^(−b)e^z/Γ(a), and the integer-b limits: [`Complex.regularizedHGFun_eq_kummerU_add`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Kummer/Tricomi/Connection.html#Complex.regularizedHGFun_eq_kummerU_add).
- **Orthonormality of the hydrogenic radial functions** — for fixed ℓ the functions φ_(n,ℓ) are orthonormal on (0,∞), and [each solves the Coulomb radial equation](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/BoundState.html#TauCeti.hydrogenRadial_equation) at energy −1/n²: [`TauCeti.integral_hydrogenRadial_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/Orthonormality.html#TauCeti.integral_hydrogenRadial_mul).

### Notable definitions and infrastructure

- **Line-preserving maps** — [`Projectivization.PreservesLines`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Projectivization/Collineation.html#Projectivization.PreservesLines) is the hypothesis of the fundamental theorem. The maps induced by injective semilinear maps are known to satisfy it, which is the easy half of §0.1.
- **Tricomi's function on the logarithmic plane** — [`Complex.kummerULog`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Kummer/Tricomi/Basic.html#Complex.kummerULog) is jointly entire in (a, b, w), including at integer b. §9.5 builds the irregular Coulomb functions and the hydrogen resolvent from it.
- **Automatic continuity over ℝ or ℂ** — a surjective semilinear map of Banach spaces that transports continuous functionals is [continuous](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/HyperplanePreserving.html#LinearMap.continuous_of_forall_exists_strongDual_apply_eq) and open. This is the input §0.3's infinite-dimensional real case needs.

### Roadmap coverage

**Layer 0 is partial.** §0.1 has the definition and the easy direction, but not the fundamental theorem or uniqueness up to a scalar. §0.2 has its automatic-continuity lemma, but not the image formula, the reflexive-form lemma or the Hilbertization. §0.5 has only density in ℓ². Searches find nothing for §0.3, the quaternionic logics of §0.4, or normability of products.

**Layer 4 is partial.** It has the §4.2 relations above in vector form, with no Gaussian minimisers and no operator form centred at expectations. §§4.1, 4.3, 4.4 and 4.5 are untouched.

**Layer 9 is partial.** In §9.4, the tree holds Kummer's equation for U, the Wronskian, the connection formula, the integer-b limits, the contiguous relations, DLMF 13.2.5 and the Laguerre comparison. Searches find neither the Laplace representation of U nor its sectorial asymptotics. In §9.5 the Coulomb phase, the normalising constants and the hydrogenic radial functions are present. Self-adjointness, the bound spectrum with multiplicity n² and the Coulomb transform are not. Searches find nothing for §§9.1–9.3 or 9.6–9.9.

**Layers 1, 2, 3, 5, 6, 7 and 8 are untouched.** Supplier material such as Hermite ladders, finite partial traces and Wigner's theorem exists, but searches find no operational systems, POVMs, Naimark dilation, Gleason-type identification, Alfsen–Shultz or Connes characterisations, second quantization, Uhlhorn's theorem or free Hamiltonian.

## The frontier

- **The fundamental theorem of projective geometry (§0.1).** A line-preserving bijection in rank at least three comes from a semilinear bijection, unique up to a scalar, with the identity automorphism over ℝ. It now blocks §§0.2–0.3 and Uhlhorn's theorem.
- **The rest of complex Kakutani–Mackey (§0.2).** This needs the image formula S(X) = (X⊥)⁰, the reflexive-form lemma that makes h Hermitian, and the equivalent-norm estimates.
- **Gaussian minimisers and the operator form of §4.2.** These need NoncompactQuantumSymmetry P.5's canonical pair on its Schwartz core, and the outcome laws of §4.1. Those laws in turn need the spectral PVM of SelfAdjointSpectralTheory.
- **Tricomi's Laplace representation and asymptotics (§9.4).** The integral for Re a > 0 and the sectorial bound U ~ z^(−a) remain; §9.5's boundary limits use both.
- **Products and Hilbert sums (§0.5).** Normability exactly when finitely many factors are nonzero, and the ℓ² topology strictly finer than the product topology. The roadmap says these need only Mathlib.
