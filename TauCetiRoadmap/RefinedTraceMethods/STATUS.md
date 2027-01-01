<!--tauceti-status:v1 {"roadmap":"RefinedTraceMethods","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"smooth HKR, DG cyclic bar and cochain comparison, coherent D(Λ), derived Morita, cyclic shuffle and HC⁻ products, derived base change, §1.7, §1.10","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"632116879790fb33c63e83c9b609046c832f49f21eb9f6c51e0434b878f8746b","roadmap":"RefinedTraceMethods","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: RefinedTraceMethods

This file documents the status of the RefinedTraceMethods roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Everything that has landed is in Layer 1, the ordinary algebraic theory of cyclic homology, and Layer 1 is partial. Its homological core is complete: mixed complexes and their three totalizations, the SBI, HC⁻ and norm sequences, quasi-isomorphism invariance, HP periodicity, and the computations for the ground ring and the affine line. Several further results are now proved: HKR for k[X], a formality criterion, the Hochschild shuffle equivalence and étale base change. Still open are smooth HKR in general, derived Morita invariance, cyclic products and all of the coherent and derived material. Layers 2–9, which need spectral and ∞-categorical structures, have not begun.

### Named results

- **The HKR theorem for the affine line** — over every commutative ring k, antisymmetrization Ωⁿ → HHₙ(k[X]/k) is bijective in every degree ([`hkrAntisymmetrization_polynomial_bijective`](https://taucetiproject.org/docs/TauCeti/RingTheory/CyclicCohomology/Normalized/HKR/Polynomial.html#TauCeti.normalizedHochschildChains.hkrAntisymmetrization_polynomial_bijective)).
- **The HKR formality criterion** — the scaled projection μ : C(A/R) → (Ω•, 0, d) is a quasi-isomorphism of mixed complexes exactly when every εₙ is bijective ([`quasiIso_hkrMixedMap_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/CyclicCohomology/Normalized/HKR/Formality.html#TauCeti.normalizedHochschildChains.quasiIso_hkrMixedMap_iff)). In that case HCₙ ≅ Ωⁿ/dΩⁿ⁻¹ ⊕ H^{n−2}_dR ⊕ ⋯ ([`cyclicHomologyDeRhamIso`](https://taucetiproject.org/docs/TauCeti/RingTheory/CyclicCohomology/Normalized/HKR/Formality.html#TauCeti.normalizedHochschildChains.cyclicHomologyDeRhamIso)).
- **The Eilenberg–Zilber theorem for Hochschild chains** — the shuffle map C(A) ⊗ C(B) → C(A ⊗ B) is a chain homotopy equivalence ([`hochschildShuffleHomotopyEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/HochschildHomology/Shuffle.html#TauCeti.hochschildShuffleHomotopyEquiv)). It comes from the simplicial Eilenberg–Zilber theorem.
- **Étale base change (Weibel–Geller)** — for weakly étale A → B, B ⊗_A HHₙ(A/k) → HHₙ(B/k) is bijective, and this covers localizations ([`hochschildCommHomologyBaseChange_bijective`](https://taucetiproject.org/docs/TauCeti/RingTheory/HochschildHomology/Etale/BaseChange.html#TauCeti.hochschildCommHomologyBaseChange_bijective)).
- **Matrix Morita invariance of cyclic homology** — for nonunital A, a generalized trace induces a quasi-isomorphism of mixed cones between M_n(A) and A, so HC, HC⁻ and HP agree ([`quasiIso_mixedConeMap_precyclicBarMatrixTrace`](https://taucetiproject.org/docs/TauCeti/RingTheory/CyclicCohomology/PrecyclicBar/Matrix.html#TauCeti.quasiIso_mixedConeMap_precyclicBarMatrixTrace)).

### Notable definitions and infrastructure

- **Mixed complexes and their three totalizations** — the direct-sum [cyclic](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/MixedComplex/Cyclic/Basic.html#TauCeti.MixedComplex.cyclic), product [negative cyclic](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/MixedComplex/NegativeCyclic/Basic.html#TauCeti.MixedComplex.negativeCyclic) and Laurent [periodic cyclic](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/MixedComplex/Periodic/Basic.html#TauCeti.MixedComplex.periodicCyclic) complexes. Quasi-isomorphism invariance means any quasi-isomorphic model can be used, and the SBI, HC⁻ and norm sequences relate the three.
- **The precyclic mixed cone** — the [mapping cone of 1 − T](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/CyclicObject/MixedCone.html#TauCeti.PrecyclicObject.mixedCone), with B the norm. It needs no degeneracies, so nonunital algebras and corner embeddings can enter, and it underlies the Morita results.
- **The Hochschild homology algebra** — for commutative A, [HH_*(A)](https://taucetiproject.org/docs/TauCeti/RingTheory/HochschildHomology/GradedAlgebra.html#TauCeti.gradedHochschildHomology) is a graded-commutative algebra, with the product built from the shuffle cross product. It is the target in which the HKR map should become an algebra isomorphism.

### Roadmap coverage

Layer 1 is partial.

- **Done:** §1.1, except that the DG enhancement of derived Hochschild chains was not found. §1.4 is now done, including [homotopy invariance for k[X]](https://taucetiproject.org/docs/TauCeti/RingTheory/CyclicCohomology/Normalized/Polynomial.html#TauCeti.normalizedHochschildChains.isIso_homologyMap_cyclicMap_ofId_polynomial) over ℚ, the SBI and HC⁻ sequences and HP periodicity.
- **Partial:** §1.2 has mixed complexes and the [total mixed complex](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/CyclicObject/Total.html#TauCeti.CyclicObject.totalMixedComplex) of a cyclic object of chain complexes. The complex chain/cochain comparison and dg-modules over k[ε]/ε² were not found. §1.3 has a 1-categorical localization but not Mod_Λ(D(k)). §1.5 has maps of totalizations but no coherent circle realization. §1.6 has matrix Morita invariance, the shuffle equivalence and the graded-commutative HH algebra. It lacks derived Morita invariance, the cyclic shuffle coextension, external products on HC⁻ and B as a derivation. §1.8 has étale base change for HH and flat ground-ring base change for HH and HC, but not derived base change or HC⁻/HP for perfect K. §1.9 has HKR in degrees ≤ 1 and for k[X], and the formality criterion, but not smooth HKR.
- **Untouched:** §1.7 and §1.10. No circle-tensor property, derived HKR filtration or HH(𝔽_p/ℤ) was found.

Layers 2–9 are untouched.

## The frontier

- **The smooth HKR theorem** — prove εₙ bijective for smooth algebras, or at least for polynomial rings in several variables. The tree has the [Koszul–bar homotopy equivalence](https://taucetiproject.org/docs/TauCeti/RingTheory/HochschildHomology/Bar/Koszul.html#MvPolynomial.diagonalKoszulBarHomotopyEquiv) for k[X₁,…,X_m] and étale base change. Combined, these are the natural route, and the formality criterion then gives characteristic-zero formality for free.
- **Cyclic products** — extend the shuffle equivalence by its cyclic coextension to get external products on HC⁻ and the HC⁻-module structure on HC. Also show that B is a derivation of HH_* for commutative A.
- **Derived Morita invariance** — extend matrix Morita invariance to Keller's rep(A, B) and derived Morita equivalences of k-flat dg algebras.
- **Derived base change** — extend flat base change to arbitrary derived ground-ring base change for HH and HC, and to HC⁻ and HP for perfect K.
- **The coherent mixed category and Layer 2** — enhance the localization to Mod_Λ(D(k)) and realize mixed complexes as circle objects. This needs the coherent localization of EnhancedDerivedSheaves. Layer 2 needs spectra with group actions and E₁-ring spectra, and neither was found.
