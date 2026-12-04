<!--tauceti-status:v1 {"roadmap":"HilbertModules","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Cohen-Hewitt factorization x = ya, the finite-sum coordinate statements, Hilbert direct sums and H_A, and the module H tensor A","state":"partial"},{"id":"Layer 2","remaining":"K_A(H tensor A) and K_A(H_A) as K tensor_min A, K_C(H) = K(H), the converse frame theorem, closed range and polar decomposition, remaining counterexamples","state":"partial"},{"id":"Layer 3","remaining":"quotient and completion of the interior tensor form, induced maps, external products, imprimitivity bimodules and Morita theory","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"968a32736007e3cb7579ee40012dd63192dbb8ec1a9df5bf278f21f2b6df703a","roadmap":"HilbertModules","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the Heisenberg cocycle calculus, symplectic annihilators and lattice covolumes with c_D c_(D^perp) = 1","state":"untouched"},{"id":"Layer 2","remaining":"the Schwartz-Bruhat space, Poisson summation for phase-space lattices and the fundamental identity","state":"untouched"},{"id":"Layer 3","remaining":"twisted group C*-algebras of phase-space lattices, the two pairings and positivity","state":"untouched"},{"id":"Layer 4","remaining":"completion, fullness and Rieffel's imprimitivity theorem for lattices","state":"untouched"},{"id":"Layer 5","remaining":"spectral invariance, smooth Parseval frames, the trace formula and transport","state":"untouched"},{"id":"Layer 6","remaining":"the worked families and the two-torus dictionary","state":"untouched"}],"readme_sha":"b01f3b09c04c375858bc4e2805c9e2ebf8d6d477f9f07938d14baddaeb886b1b","roadmap":"HilbertModules/HeisenbergImprimitivity","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: HilbertModules

This file documents the status of the HilbertModules roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers H1 and H2 are mostly done. H1 lacks only its infinite constructions (Hilbert direct sums, H_A, H ⊗ A) and the Cohen–Hewitt factorization. H2 has the C*-algebra of adjointable operators, its module-compact ideal and the multiplier representation, but not the frame theorem or polar decomposition. Layer 3 has only the positive form behind the interior tensor product. Layers 4–7 have not begun, and neither has the child roadmap HeisenbergImprimitivity.

### Named results

- **Automatic boundedness of adjoint pairs** — any plain function between complete C*-modules that has an everywhere-defined adjoint is a bounded complex-linear map commuting with the coefficient action ([`LinearMap.IsAdjointPair.exists_continuousLinearMaps_cstarModule`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Module/AdjointPair.html#LinearMap.IsAdjointPair.exists_continuousLinearMaps_cstarModule)).
- **The C*-algebra of adjointable operators** — L_A(E) is a unital C*-algebra, the zero module included ([`TauCeti.AdjointableMap.instCStarAlgebra`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Module/Adjointable.html#TauCeti.AdjointableMap.instCStarAlgebra)). Its positive elements are exactly the T with ⟨x, Tx⟩ ≥ 0 for every x ([`nonneg_iff_forall_inner_nonneg`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Module/Adjointable.html#TauCeti.AdjointableMap.nonneg_iff_forall_inner_nonneg)).
- **The multiplier representation** — L_A(E) ≅ M(K_A(E)) as C*-algebras (Raeburn–Williams, Corollary 2.54), and on bounded sets the strict topology is pointwise norm convergence of T and T* ([`TauCeti.AdjointableMap.multiplierStarAlgEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Module/Adjointable/Multiplier.html#TauCeti.AdjointableMap.multiplierStarAlgEquiv)).
- **The complementability criterion** — a closed submodule is orthogonally complemented exactly when its inclusion has an adjoint ([`TauCeti.CStarSubmodule.isOrthogonallyComplemented_iff_exists_adjoint_subtype`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Module/Complemented/Basic.html#TauCeti.CStarSubmodule.isOrthogonallyComplemented_iff_exists_adjoint_subtype)). The ideal of functions vanishing at 0 in C([0, 1]) [fails it](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Module/Complemented/Counterexample.html#TauCeti.CStarSubmodule.not_isOrthogonallyComplemented_vanishingAt_unitInterval).
- **The special factorization** — every vector of a Hilbert module over a possibly nonunital C*-algebra factors uniquely as x = y⟨y, y⟩ ([`CStarModule.existsUnique_inner_self_smul_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Module/Factorization.html#CStarModule.existsUnique_inner_self_smul_eq)).

### Notable definitions and infrastructure

- **Module-compact operators** ([`TauCeti.AdjointableMap.compactOperator`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Module/Adjointable/Compact.html#TauCeti.AdjointableMap.compactOperator)) — K_A(E) is the closed span of the rank-one maps θ_(x,y). It is a two-sided ideal, closed under adjoints and approximated by finite sums of rank-one maps, and it is what the identifications with K ⊗min A and stabilization will be stated about.
- **Completion of semidefinite modules** ([`UniformSpace.Completion.instCStarModule`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Module/Completion.html#UniformSpace.Completion.instCStarModule)) — any positive semidefinite module, including one over a dense *-subalgebra, completes to a Hilbert module with universal properties. The interior tensor product needs exactly this step, applied after quotienting the null space.
- **Quotients by coefficient ideals** ([`CStarModule.instCStarModuleQuotient`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Module/Quotient.html#CStarModule.instCStarModuleQuotient)) — E/EJ is a Hilbert A/J-module with the quotient norm formula, functorial in E and in J. Together with the inner-product ideal I_E and fullness, it supplies what §3.3 uses.

### Roadmap coverage

**H1 is partial.** §§1.1, 1.2, 1.4, 1.8 and 1.9 are done. In §1.3, essentiality and x = y⟨y, y⟩ are done but the Cohen–Hewitt factorization x = ya is not. The coordinate statements of §1.5 are not established in the supplied material, and §1.6 (Hilbert direct sums, H_A) and §1.7 (H ⊗ A) are untouched.

**H2 is partial.** §§2.1–2.2 are done. §2.3 is done except the matrix blocks of K_A(E ⊕ F). §2.4 is done except K_A(H_A) ≅ K ⊗min A. §2.6 has L_ℂ(H) ≅ B(H) with its order, but K_ℂ(H) ≅ K(H) is not established. §2.7 has Parseval frames, the Gram projection and the implication from a frame to a finitely generated projective module, but not the converse. §2.8 has only the modulus |T|. §2.9 has bounded module maps without adjoints, but not the remaining examples. §2.5 is untouched.

**H3 is partial**, with only the positive balanced form of §3.1. **H4–H7 are untouched.** All six layers of **HeisenbergImprimitivity** are untouched.

## The frontier

- **Interior tensor products (§3.1)** — quotient the null space of the existing positive form, complete it with the semidefinite-module completion, and prove density of elementary tensors and the universal property. Everything else in Layer 3 starts here.
- **Hilbert direct sums and the standard module (§1.6)** — ⊕ Eᵢ under norm-summability of Σ⟨xᵢ, xᵢ⟩, H_A, and the K(ℓ²) example separating it from the Banach ℓ². §1.7, the identification K_A(H_A) ≅ K ⊗min A and Kasparov stabilization in Layer 4 all wait on this.
- **The frame theorem (§2.7)** — the converse direction, so that a finitely generated projective module has a finite Parseval frame, together with id_E ∈ K_A(E) ⟺ finitely generated projective and the analysis map as a unitary onto pAⁿ.
- **Closed range and polar decomposition (§2.8)** — the closed-range theorem, and polar decomposition T = V|T| exactly when both range closures are complemented. The modulus and the complementability criterion are already in place.
- **Cohen–Hewitt factorization (§1.3)** — x = ya. The README routes this through BanachAlgebras A4, §4.3.
