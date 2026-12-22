<!--tauceti-status:v1 {"roadmap":"HabiroCohomologyFoundations","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"limit formulas for L_H, completed tensor and its coherences (§0.1), finite cyclotomic descent (§0.2), étale coefficient lifts (§0.3)","state":"partial"},{"id":"Layer 1","remaining":"global q-de Rham complex (§§1.3–1.8, 1.10–1.22), §1.24 duals and base change, §1.24a, derived descent §§1.26–1.28","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"89f7e906f37a1edc7f9dc2bf446b913aca6080620de196fd4543d322dee74581","roadmap":"HabiroCohomologyFoundations","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: HabiroCohomologyFoundations

This file documents the status of the HabiroCohomologyFoundations roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The core of §0.1 is done. The Habiro completion is a reflection on the derived category of R[X], and cyclotomic conservativity holds in four forms, including a new localized one. Layer 1 has its algebraic torus toolkit, now up to heart-level torus descent (§1.25), but its global q-de Rham complex has not begun. Layers 2–8 are untouched.

### Named results

- **The Habiro completion.** The Habiro-complete objects of D(R[X]) form a reflective subcategory, and the reflector L_H is the cone of Hom(S⁻¹R[X], J) → J on a K-injective replacement J ([reflection instance](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/HabiroComplete.html#TauCeti.instReflectiveDerivedCategoryModuleCatPolynomialFullSubcategoryHabiroCompleteι)).
- **Cyclotomic conservativity.** A Habiro-complete object on which every Φ_d(X) acts invertibly is zero ([`isZero_of_habiroComplete_of_isIso_cyclotomic_smul`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/HabiroComplete.html#TauCeti.isZero_of_habiroComplete_of_isIso_cyclotomic_smul)). It also holds for isomorphisms and degree by degree. In a localized form, reduction modulo q^m − 1 is tested after inverting q^d − 1 for the proper divisors d of m ([`isZero_of_habiroComplete_of_hasZeroLocalizedReduction`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/LocalizedReduction.html#TauCeti.isZero_of_habiroComplete_of_hasZeroLocalizedReduction)).
- **Habiro-completeness is detected on cohomology.** An unbounded object of D(R[X]) is Habiro-complete exactly when each of its cohomology modules is ([`habiroComplete_iff_isHabiroComplete_homology`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/HabiroComplete.html#TauCeti.habiroComplete_iff_isHabiroComplete_homology)).
- **Torus descent for modified q-connections.** Modified q-connections on C = B[x_i^±1] are the same as modules over the skew group ring C ⋊ ℤ^d ([`equivalenceModuleSkewMonoidAlgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Laurent/ModifiedQConnection/Category.html#TauCeti.LaurentRing.ModifiedQConnectionCat.equivalenceModuleSkewMonoidAlgebra)). The equivalence passes through ℤ^d-equivariant modules.
- **Koszul cohomology is invariant under twisting.** This is the lemma of §1.9: twisting each D_i by a suitably commuting automorphism u_i leaves Koszul cohomology unchanged ([`koszulCohomologyTwistEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/KoszulComplex/Twist.html#TauCeti.koszulCohomologyTwistEquiv)).

### Notable definitions and infrastructure

- **Derived completion at a multiplicative set** ([`derivedCompletionAt`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/DerivedComplete/Localization.html#TauCeti.derivedCompletionAt)) is the general reflection onto the objects with RHom(S⁻¹A, M) = 0. L_H is its case S = ⟨X^m − 1⟩, and the per-f_m completions that the limit formulas need are further cases of the same construction.
- **Modified q-connections** ([`ModifiedQConnection`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Laurent/ModifiedQConnection/Basic.html#TauCeti.LaurentRing.ModifiedQConnection)) are commuting invertible σ_i-semilinear operators Γ_i, built on the integer coordinate scaling of §1.23. They come with the modified derivatives and the twisted Leibniz rule, a tensor product and a unit, and a lattice action Γ^a. These are the heart-level objects that the derived descent of §§1.26–1.28 has to recover.
- **The localized reduction test** ([`HasZeroLocalizedReduction`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/DerivedCategory/LocalizedReduction.html#DerivedCategory.HasZeroLocalizedReduction)) asks that multiplication by a scalar becomes invertible after localization, in a derived category of modules. The test satisfies two-out-of-three on distinguished triangles, which makes it a convenient way to check vanishing one cyclotomic factor at a time.

### Roadmap coverage

**Layer 0 is partial.** In §0.1 the reflection L_H and every form of cyclotomic conservativity are done. Still open are the limit formulas L_H(M) ≃ lim M^∧_(f_m) ≃ lim M/P_N and the completed tensor ⊗̂_H with its coherences. The tree has only an ordinary-ring analogue of the first formula, an [order-adic presentation of the Habiro ring](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/OrderAdic.html#TauCeti.CycloCompletion.orderAdicEquiv), not the derived statement. §§0.2–0.3 have not begun, and everything here lives in the triangulated derived category, not the stable enhancement.

**Layer 1 is partial.** §§1.9, 1.23 and 1.25 are done, and the polynomial Jackson calculus of §1.2 is in the tree ([`qDerivative`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/QDerivative.html#Polynomial.qDerivative)). §1.24 is done except for the finite-projective duals and base change along B → B′. Nothing has landed of the global complex (§§1.3–1.8, 1.10–1.22), of the h-complete comparison of §1.24a, or of §§1.26–1.28.

**Layers 2 through 8 are untouched.** Layer 6 is posed as an open problem rather than a construction target.

## The frontier

- **Finishing §1.24.** Give the dual action f ↦ σ_i ∘ f ∘ Γ_i⁻¹ on finite projectives and check that evaluation and coevaluation are horizontal. Also give the base change Γ′_i(c′ ⊗ m) = σ′_i(c′) ⊗ Γ_i(m) along B → B′. Both are purely algebraic.
- **Framed q-connections on the completed torus (§1.24a).** Identify framed flat q-connections on h-complete, h-regular Ĉ-modules with operators satisfying Γ_i = id + h x_i∇_i, using h-adic convergence for invertibility.
- **Limit formulas for L_H (§0.1).** Prove L_H(M) ≃ lim_m M^∧_(f_m) ≃ lim_N M/P_N, compatibly with the projections. The reflection and the per-f_m derived completions already exist in the same framework.
- **Completed tensor ⊗̂_H (§0.1).** Define L_H(M ⊗^L N) with unit L_H(B) and prove L_H(L_H M ⊗^L L_H N) ≃ L_H(M ⊗^L N). The symmetric monoidal coherences need more than the triangulated derived category provides.
- **Derived torus descent (§§1.26–1.28).** Construct the coherent lattice action on D(C) and its homotopy fixed points, then identify the heart with the category above. This is blocked on the enhanced limits of EnhancedDerivedSheaves.
