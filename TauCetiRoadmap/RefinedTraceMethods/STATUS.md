<!--tauceti-status:v1 {"roadmap":"RefinedTraceMethods","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696","ts":"2026-12-13T16:46:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"smooth HKR and char-0 formality, quasi-iso invariance of HC/HC-/HP, HP periodicity, computations for k, D(Lambda), derived Morita, products, base change, derived HKR","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"632116879790fb33c63e83c9b609046c832f49f21eb9f6c51e0434b878f8746b","roadmap":"RefinedTraceMethods","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696"}-->
# Status: RefinedTraceMethods

This file documents the status of the RefinedTraceMethods roadmap up until `2e5ce2b` (2026-12-13T16:46:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Everything that has landed is in Layer 1, the ordinary algebraic theory of cyclic homology, and Layer 1 is partial. In place are the cyclic category, mixed complexes with their three totalizations, the long exact sequences for HC and HC⁻, and the antisymmetrization half of the HKR comparison. Smooth HKR, quasi-isomorphism invariance and HP periodicity are not yet proved. Layers 2–9, which need spectral and ∞-categorical structures, have not begun.

### Named results

- **Connes' SBI sequence** — for every ℤ-graded mixed complex M, the sequence HH_n → HC_n → HC_{n−2} → HH_{n−1} → … is exact and natural. ([`exact_cyclicHomologyS_cyclicHomologyB`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/MixedComplex/SBI.html#TauCeti.MixedComplex.exact_cyclicHomologyS_cyclicHomologyB)).
- **The long exact sequence for negative cyclic homology** — … → HH_{n−1} → HC⁻_n → HC⁻_{n−2} → HH_{n−2} → … is exact and natural, coming from 0 → CC⁻(M)[−2] → CC⁻(M) → (M, b) → 0. In particular u is an isomorphism HC⁻_n → HC⁻_{n−2} when HH_{n−1} and HH_{n−2} vanish ([`exact_negativeCyclicHomologyB_negativeCyclicHomologyU`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/MixedComplex/NegativeCyclic/HomologySequence.html#TauCeti.MixedComplex.exact_negativeCyclicHomologyB_negativeCyclicHomologyU), [`isIso_negativeCyclicHomologyU`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/MixedComplex/NegativeCyclic/HomologySequence.html#TauCeti.MixedComplex.isIso_negativeCyclicHomologyU)).
- **Connes' operator is the de Rham differential under HKR** — on the Hochschild homology of a commutative algebra, B ∘ εₙ = εₙ₊₁ ∘ d, the Loday–Quillen identity of §1.9 ([`homologyB_hkrAntisymmetrization`](https://taucetiproject.org/docs/TauCeti/RingTheory/CyclicCohomology/Normalized/HKR/Connes.html#TauCeti.normalizedHochschildChains.homologyB_hkrAntisymmetrization)).
- **The HKR isomorphism in degree one** — HH₁(A/R) ≅ Ω¹_{A/R} for every commutative A, sending a₀ ⊗ a₁ to a₀ da₁ ([`hkrOneEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/CyclicCohomology/Normalized/HKR/One.html#TauCeti.normalizedHochschildChains.hkrOneEquiv)).
- **Unique factorization in the cyclic category** — every morphism of Λ is uniquely a cyclic automorphism followed by a morphism of Δ ([`existsUnique_factorization`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/CyclicCategory/Factorization.html#TauCeti.CyclicCategory.existsUnique_factorization)).

### Notable definitions and infrastructure

- **Connes' cyclic category** — Λ is built as a quotient of the paracyclic category of translation-equivariant monotone maps ℤ → ℤ. It contains Δ, satisfies the τ-relations and has [Connes' self-duality Λ ≌ Λᵒᵖ](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/CyclicCategory/Duality.html#TauCeti.CyclicCategory.dualEquiv). Cyclic objects exist as [functors Λᵒᵖ ⥤ C](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/CyclicCategory/Basic.html#TauCeti.ConnesCyclicObject) and in the [operator presentation](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/CyclicObject/Basic.html#TauCeti.CyclicObject) by a simplicial object with rotations tₙ ([`CyclicCategory`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/CyclicCategory/Basic.html#TauCeti.CyclicCategory)).
- **Mixed complexes and their three totalizations** — [mixed complexes](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/MixedComplex/Basic.html#TauCeti.MixedComplex) carry quasi-isomorphisms detected on b-homology, and functorial totalizations: the direct-sum [cyclic complex](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/MixedComplex/Cyclic.html#TauCeti.MixedComplex.cyclic), the product [negative cyclic complex](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/MixedComplex/NegativeCyclic/Basic.html#TauCeti.MixedComplex.negativeCyclic) and the Laurent-series [periodic cyclic complex](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/MixedComplex/Periodic.html#TauCeti.MixedComplex.periodicCyclic).
- **The normalized Hochschild mixed complex** — normalized Hochschild chains with b and Connes' B, extended by zero into negative degrees ([`mixedComplex`](https://taucetiproject.org/docs/TauCeti/RingTheory/CyclicCohomology/Normalized/MixedComplex.html#TauCeti.normalizedHochschildChains.mixedComplex)).

### Roadmap coverage

Layer 1 is partial.

- **§1.1:** the cyclic category, its unique factorization, the τ-relations, the self-duality and both notions of cyclic object are in place. No equivalence between the operator presentation and functors Λᵒᵖ ⥤ C was found in the tree.
- **§1.2:** mixed complexes and B on Hochschild homology are in place. B on cyclic DG objects, the chain/cochain comparison and dg-modules over k[ε]/ε² are not.
- **§1.4:** CC, CC⁻ and CP are defined, and the long exact sequences for HC (with the degree-zero and degree-one statements) and for HC⁻ are proved. Still missing: invariance under quasi-isomorphism, the HP sequence and periodicity, Connes' complex over ℚ, and the computations for k.
- **§1.5:** maps of mixed complexes induce maps on all three totalizations; compatibility with a coherent circle realization is absent.
- **§1.6:** only the matrix special case is present, as [matrix Morita invariance of cyclic cohomology](https://taucetiproject.org/docs/TauCeti/RingTheory/CyclicCohomology/Morita.html#TauCeti.cyclicCohomology.bijective_matrixExtension) over ℚ-algebras. Derived Morita invariance in D(Λ) and products are not.
- **§1.9:** in place are antisymmetrization, πε = n!, degree one and the Connes–de Rham compatibility. The smooth HKR isomorphism and characteristic-zero formality are not.
- **Untouched:** §1.3 (D(Λ)), §§1.7–1.8 and §1.10 (derived HKR, HH(𝔽_p/ℤ)).

Layers 2–9 are untouched.

## The frontier

- **Invariance of HC, HC⁻ and HP** — prove that quasi-isomorphisms of mixed complexes induce isomorphisms on all three. For CC⁻ and CP this needs the u-adic filtration and a Milnor-sequence argument.
- **The ground-ring computations** — HC⁻_*(k) = k[u], HC_*(k) = k[u⁻¹] and HP_*(k) = k[u^{±1}]. None is proved yet. For HC⁻, the new criterion for u to be an isomorphism is the natural tool.
- **The periodic sequence and HP periodicity** — prove HP_n ≅ HP_{n−2} via u, and the HP analogue of the long exact sequences.
- **The smooth HKR theorem** — prove that εₙ is an isomorphism Ωⁿ → HHₙ for smooth A over an arbitrary commutative base. Degree one is done. Characteristic-zero formality waits on it.
- **Layer 2 onward** — circle actions, Tate constructions and THH need spectra with group actions and E₁-ring spectra. The tree has no THH, Tate construction or cyclotomic spectra yet.
