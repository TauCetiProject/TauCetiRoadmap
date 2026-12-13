<!--tauceti-status:v1 {"roadmap":"QuantumFoundations","to_sha":"b8a530d2d3fb062f4c05a3e895534b31f477cb63","ts":"2026-12-12T23:08:36Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the fundamental theorem of projective geometry, both Kakutani–Mackey theorems, quaternionic logics, and normability of products","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"§4.1 outcome laws and moments, §4.2 Gaussian minimisers and operator-level equality criterion, §4.3 dynamics, §4.4 sectors, §4.5 the all-PVM carrier","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"373d460bd569d95ecd9364c00a6f5e9937f35bfa5e1f741c32d9d8cc72b25670","roadmap":"QuantumFoundations","to_sha":"b8a530d2d3fb062f4c05a3e895534b31f477cb63"}-->
# Status: QuantumFoundations

This file documents the status of the QuantumFoundations roadmap up until `b8a530d` (2026-12-12T23:08:36Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No end theorem of the roadmap has landed. Two layers have started. Layer 0 has the language and the easy direction of the fundamental theorem of projective geometry. Layer 4 has the commutator uncertainty inequality and the eigenvector exclusion for canonical pairs, stated for formally self-adjoint operators. Searches of the tree find no milestone of Layers 1–3 or 5–9.

### Named results

- **The commutator uncertainty inequality** — for formally self-adjoint A and B, ψ in D(AB) ∩ D(BA) and any real a and b, ½|⟪ψ, [A,B]ψ⟫| ≤ ‖(A − a)ψ‖·‖(B − b)ψ‖ (Teschl, Theorem 8.2): [`LinearPMap.IsFormalAdjoint.commutator_uncertainty`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearPMap/Uncertainty.html#LinearPMap.IsFormalAdjoint.commutator_uncertainty).
- **The homogeneous canonical bound** — if PQ − QP = i on the common product domain, then ½‖ψ‖² ≤ ‖(P − a)ψ‖·‖(Q − b)ψ‖. The bound is ½‖ψ‖², not ½‖ψ‖, as the roadmap's check demands: [`LinearPMap.IsFormalAdjoint.canonical_commutator_lower_bound`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearPMap/Uncertainty.html#LinearPMap.IsFormalAdjoint.canonical_commutator_lower_bound).
- **Eigenvector exclusion for canonical pairs** — a nonzero vector on which PQ − QP acts as i is an eigenvector of neither P nor Q: [`LinearPMap.IsFormalAdjoint.not_eigenvector_left_and_right_of_canonical_commutator`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearPMap/Uncertainty.html#LinearPMap.IsFormalAdjoint.not_eigenvector_left_and_right_of_canonical_commutator).
- **The imaginary Cauchy–Schwarz bound and its equality case** — |Im⟪u, v⟫| ≤ ‖u‖‖v‖, with equality exactly when v = 0 or u = iμv for a real μ. This is the vector form of §4.2's form inequality and of its imaginary-proportionality criterion: [`TauCeti.abs_im_inner_eq_norm_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Complex.html#TauCeti.abs_im_inner_eq_norm_iff).

### Notable definitions and infrastructure

- **Line-preserving maps of projective spaces** — [`Projectivization.PreservesLines`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Projectivization/Collineation.html#Projectivization.PreservesLines) is the hypothesis of the fundamental theorem, and it has a [representative-free criterion](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Projectivization/Collineation.html#Projectivization.preservesLines_iff). The maps induced by [injective semilinear maps](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Projectivization/Collineation.html#Projectivization.preservesLines_map) are known to preserve lines, which is the easy half of §0.1.
- **Density of finitely supported vectors in ℓᵖ** — [finitely supported families are dense](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Lp/Basic.html#lp.dense_setOf_finite_support) in `lp E p` for 1 ≤ p < ∞. This is the density statement §0.5 asks of Hilbert sums.

### Roadmap coverage

**Layer 0 is partial.** §0.1 has the definition and "semilinear implies line-preserving", but not the fundamental theorem or uniqueness up to a scalar. §0.5 has only density in ℓ². The tree shows no work on the Kakutani–Mackey theorems (§§0.2–0.3), quaternionic logics (§0.4) or normability of products.

**Layer 4 is partial.** §4.2 has the commutator inequality, the canonical bound and the eigenvector exclusion. It has the form inequality and its equality criterion only as vector inequalities, and it has no Gaussian minimisers. A search finds nothing for outcome laws and moments (§4.1), dynamics (§4.3), superselection sectors (§4.4) or the all-PVM carrier (§4.5).

**Layers 1, 2, 3, 5 and 7 are untouched.** Searches for the following find nothing: operational systems, Mackey logics, Segal systems, POVMs, Naimark dilation, instruments, orthomodular projection logic, the Gleason-type normal-state identification, the positive trace-class eigen-expansion, the Alfsen–Shultz and Connes characterisations, and Uhlhorn's theorem.

**Layers 6, 8 and 9 are untouched as milestones.** Some supplier material they consume is present: Hermite ladder operators with [a, a†] = 1 on Schwartz space, a Bargmann–Fock model for the Heisenberg group, spherical harmonics and finite-dimensional density-matrix partial traces. But nothing proves their stated targets, such as the ladder's exact domains, the free Hamiltonian's spectrum or the hydrogen bound states.

## The frontier

- **Gaussian minimisers and the operator form of §4.2.** State the form inequality and its equality criterion for operators, treating zero variance separately. Exhibit the Gaussian with Δ_ψQ·Δ_ψP = ½ and Pψ = (i/(2σ²))Qψ. The latter needs NoncompactQuantumSymmetry P.5's canonical pair on its Schwartz core.
- **Outcome laws and moments (§4.1).** These are domain membership by the second moment, expectations under an absolute first moment, and the variance identity on D(A). They need the spectral PVM of SelfAdjointSpectralTheory SA-E01–SA-E13. With them, the uncertainty relations can be centred at genuine expectations.
- **The fundamental theorem of projective geometry.** A line-preserving bijection in rank at least three comes from a semilinear bijection, unique up to a scalar, with the identity automorphism over ℝ. Everything in §§0.2–0.3 waits on it.
- **The closed-hyperplane automatic-continuity lemma.** A bijective semilinear map of infinite-dimensional complex Banach spaces that preserves closed hyperplanes is bounded with bounded inverse, and its automorphism is `id` or `conj`. It needs only Hahn–Banach and the closed graph theorem, so it can be done in parallel with §0.1.
- **Products and Hilbert sums (§0.5).** Show that a product of Banach spaces is normable exactly when finitely many factors are nonzero, and that the ℓ² topology is strictly finer than the product topology when infinitely many factors are nonzero. The roadmap says these need only Mathlib.
