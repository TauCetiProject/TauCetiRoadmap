<!--tauceti-status:v1 {"roadmap":"RefinedTraceMethods","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008","ts":"2026-12-07T14:32:33Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"smooth HKR, char-0 formality, quasi-iso invariance of HC/HC-/HP, HP periodicity, cyclic objects via (d,s,t), D(Lambda), Morita, products, base change, derived HKR","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"f67975c35dd660818e18130284819d1fb55370ea3e16a6ae56dcd8776f1cafa9","roadmap":"RefinedTraceMethods","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008"}-->
# Status: RefinedTraceMethods

This file documents the status of the RefinedTraceMethods roadmap up until `f98bd9c` (2026-12-07T14:32:33Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Everything that has landed is in Layer 1, the ordinary algebraic theory of cyclic homology, and Layer 1 is partial. In place are the cyclic category with its unique factorization, mixed complexes with their three totalizations and Connes' SBI sequence for cyclic homology, and the antisymmetrization half of the smooth HKR comparison. The HKR isomorphism above degree one and the quasi-isomorphism invariance of HC, HC⁻ and HP are not yet proved. Layers 2–9, which need spectral and ∞-categorical structures, have not begun.

### Named results

- **Connes' SBI sequence** — for every ℤ-graded mixed complex M, the sequence HH_n → HC_n → HC_{n−2} → HH_{n−1} → … is exact and natural. S is multiplication by u, and the connecting map is induced by Connes' operator ([`exact_cyclicHomologyS_cyclicHomologyB`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/MixedComplex/SBI.html#TauCeti.MixedComplex.exact_cyclicHomologyS_cyclicHomologyB), [`cyclicHomologyB`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/MixedComplex/SBI.html#TauCeti.MixedComplex.cyclicHomologyB)).
- **Connes' operator is the de Rham differential under HKR** — on the Hochschild homology of a commutative algebra, B ∘ εₙ = εₙ₊₁ ∘ d, the Loday–Quillen identity of §1.9 ([`homologyB_hkrAntisymmetrization`](https://taucetiproject.org/docs/TauCeti/RingTheory/CyclicCohomology/Normalized/HKR/Connes.html#TauCeti.normalizedHochschildChains.homologyB_hkrAntisymmetrization)).
- **The HKR isomorphism in degree one** — HH₁(A/R) ≅ Ω¹_{A/R} for every commutative A, sending a₀ ⊗ a₁ to a₀ da₁ ([`hkrOneEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/CyclicCohomology/Normalized/HKR/One.html#TauCeti.normalizedHochschildChains.hkrOneEquiv)).
- **π ∘ ε = n!** — the HKR projection undoes antisymmetrization up to n!, so εₙ is injective when n! is a unit ([`hkrHomologyProjection_hkrAntisymmetrization`](https://taucetiproject.org/docs/TauCeti/RingTheory/CyclicCohomology/Normalized/HKR/Antisymmetrization.html#TauCeti.normalizedHochschildChains.hkrHomologyProjection_hkrAntisymmetrization)).
- **Unique factorization in the cyclic category** — every morphism of Λ is uniquely a cyclic automorphism followed by a morphism of Δ, so Λ([m],[n]) ≃ ℤ/(m+1) × Δ([m],[n]) ([`existsUnique_factorization`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/CyclicCategory/Factorization.html#TauCeti.CyclicCategory.existsUnique_factorization)).

### Notable definitions and infrastructure

- **Connes' cyclic category** — Λ is built as a quotient of the paracyclic category of translation-equivariant monotone maps ℤ → ℤ. It contains Δ, and τₙ has order exactly n + 1. The relations between τ and the faces and degeneracies are proved, and taking adjoints of monotone maps gives [Connes' self-duality Λ ≌ Λᵒᵖ](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/CyclicCategory/Duality.html#TauCeti.CyclicCategory.dualEquiv) ([`CyclicCategory`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/CyclicCategory/Basic.html#TauCeti.CyclicCategory)).
- **Mixed complexes and their three totalizations** — ℤ-graded [mixed complexes](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/MixedComplex/Basic.html#TauCeti.MixedComplex) carry quasi-isomorphisms detected on b-homology. They now have functorial totalizations: the direct-sum [cyclic complex](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/MixedComplex/Cyclic.html#TauCeti.MixedComplex.cyclic) CC, the product [negative cyclic complex](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/MixedComplex/NegativeCyclic.html#TauCeti.MixedComplex.negativeCyclic) CC⁻, and the Laurent-series [periodic cyclic complex](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/MixedComplex/Periodic.html#TauCeti.MixedComplex.periodicCyclic) CP.
- **The normalized Hochschild mixed complex** — normalized Hochschild chains with b and Connes' B, extended by zero into negative degrees. For R over itself it is quasi-isomorphic to (R, 0, 0) ([`mixedComplex`](https://taucetiproject.org/docs/TauCeti/RingTheory/CyclicCohomology/Normalized/MixedComplex.html#TauCeti.normalizedHochschildChains.mixedComplex)).

### Roadmap coverage

Layer 1 is partial.

- **§1.1:** the cyclic category, its unique factorization, the τ-relations and the self-duality are in place. The presentation of cyclic objects by (d, s, t) and the derived cyclic enhancement are not visible in the supplied record, which was truncated.
- **§1.2:** B descends to Hochschild homology, and mixed complexes are in place with their checks. B on cyclic DG objects, the complex chain/cochain comparison and the description as dg-modules over k[ε]/ε² are not.
- **§1.4:** CC, CC⁻ and CP are defined, and the SBI sequence for HC holds, including the degree-zero and degree-one statements. Not yet proved: invariance under quasi-isomorphism, the HP periodicity, the HC⁻ and HP long exact sequences, Connes' complex over ℚ, and the computations for k.
- **§1.5:** maps of mixed complexes induce maps on all three totalizations. Compatibility with a coherent circle realization is absent.
- **§1.9:** in place are antisymmetrization, πε = n!, degree one and the Connes–de Rham compatibility. The smooth HKR isomorphism and characteristic-zero formality are not.
- **Untouched:** §1.3 (D(Λ) and the precyclic cone), §§1.6–1.8 and §1.10.

Layers 2–9 are untouched.

## The frontier

- **Invariance of HC, HC⁻ and HP** — prove that quasi-isomorphisms of mixed complexes induce isomorphisms on all three. For CC⁻ and CP this needs the complete u-adic filtration and a Milnor-sequence argument on the product totalization. Then compute the groups for k itself.
- **Periodicity and the remaining long exact sequences** — prove HP_n ≅ HP_{n−2} via u, and the sequence … → HC⁻_{n+2} → HC⁻_n → HH_n → … from 0 → u CC⁻ → CC⁻ → M → 0.
- **The smooth HKR theorem** — prove that εₙ is an isomorphism Ωⁿ → HHₙ for smooth A over an arbitrary commutative base. Degree one is done.
- **Characteristic-zero formality** — package μ = π/n! as a quasi-isomorphism from the normalized Hochschild mixed complex to (Ω•, 0, d) for smooth A over a ℚ-algebra. This waits on smooth HKR.
- **Layer 2 onward** — circle actions, Tate constructions and THH. These need spectra with group actions and E₁-ring spectra, which `Suggested.lean` lists as missing at the pins.
