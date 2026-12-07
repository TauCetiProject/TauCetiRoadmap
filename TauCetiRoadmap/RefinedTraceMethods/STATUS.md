<!--tauceti-status:v1 {"roadmap":"RefinedTraceMethods","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"smooth HKR isomorphism, mixed formality over Q, HC/HC-/HP and SBI, D(Lambda), Morita, shuffle products, base change, derived HKR filtration, HH(F_p/Z)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"f67975c35dd660818e18130284819d1fb55370ea3e16a6ae56dcd8776f1cafa9","roadmap":"RefinedTraceMethods","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: RefinedTraceMethods

This file documents the status of the RefinedTraceMethods roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Everything that has landed is in Layer 1, on the ordinary algebra side of cyclic homology. Layer 1 is partial. The cyclic category, mixed complexes and the antisymmetrization half of the smooth HKR comparison are in place, but the HKR isomorphism above degree one is not. Layers 2–9, which need spectral and ∞-categorical carriers absent at the pins, have not begun.

### Named results

- **Connes' operator is the de Rham differential under HKR** — on Hochschild homology of a commutative algebra, B ∘ εₙ = εₙ₊₁ ∘ d, the Loday–Quillen identity of §1.9 ([`homologyB_hkrAntisymmetrization`](https://taucetiproject.org/docs/TauCeti/RingTheory/CyclicCohomology/Normalized/HKR/Connes.html#TauCeti.normalizedHochschildChains.homologyB_hkrAntisymmetrization)).
- **The HKR isomorphism in degree one** — HH₁(A/R) ≅ Ω¹_{A/R} for every commutative A, sending a₀ ⊗ a₁ to a₀ da₁, with ε₁ as its inverse ([`hkrOneEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/CyclicCohomology/Normalized/HKR/One.html#TauCeti.normalizedHochschildChains.hkrOneEquiv)).
- **π ∘ ε = n!** — the HKR projection undoes antisymmetrization up to n!, so εₙ is injective when n! is a unit ([`hkrHomologyProjection_hkrAntisymmetrization`](https://taucetiproject.org/docs/TauCeti/RingTheory/CyclicCohomology/Normalized/HKR/Antisymmetrization.html#TauCeti.normalizedHochschildChains.hkrHomologyProjection_hkrAntisymmetrization), [`hkrAntisymmetrization_injective`](https://taucetiproject.org/docs/TauCeti/RingTheory/CyclicCohomology/Normalized/HKR/Antisymmetrization.html#TauCeti.normalizedHochschildChains.hkrAntisymmetrization_injective)).
- **The scaled projection intertwines B and d** — μ = π/n! satisfies μₙ₊₁ ∘ B = d ∘ μₙ on homology, is surjective there, and is left inverse to ε ([`hkrHomologyScaledProjection_homologyB`](https://taucetiproject.org/docs/TauCeti/RingTheory/CyclicCohomology/Normalized/HKR/Mixed.html#TauCeti.normalizedHochschildChains.hkrHomologyScaledProjection_homologyB)).
- **Antisymmetrization is not surjective for the dual numbers** — Ω² of k[ε]/(ε²) vanishes while HH₂ does not, so HKR genuinely needs smoothness ([`not_surjective_hkrAntisymmetrization`](https://taucetiproject.org/docs/TauCeti/Examples/RingTheory/CyclicCohomology/HKR/DualNumbers.html#TauCeti.Examples.HKRDualNumbers.not_surjective_hkrAntisymmetrization)).

### Notable definitions and infrastructure

- **Connes' cyclic category** — Λ is built as the quotient of the paracyclic category, whose morphisms are monotone maps ℤ → ℤ equivariant for the translations. It contains Δ, and τₙ has order exactly n + 1. Cyclic objects come with restriction to simplicial objects and postcomposition ([`CyclicCategory`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/CyclicCategory/Basic.html#TauCeti.CyclicCategory)).
- **Mixed complexes** — ℤ-graded mixed complexes in a preadditive category, with morphisms, quasi-isomorphisms detected on b-homology, and extension by zero from ℕ-graded data. This is the category on which HC, HC⁻ and HP will be built ([`MixedComplex`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/MixedComplex/Basic.html#TauCeti.MixedComplex)).
- **The normalized Hochschild mixed complex** — normalized Hochschild chains with b and Connes' B, extended by zero into negative degrees. For R over itself it is quasi-isomorphic to (R, 0, 0), as the README's check asks ([`mixedComplex`](https://taucetiproject.org/docs/TauCeti/RingTheory/CyclicCohomology/Normalized/MixedComplex.html#TauCeti.normalizedHochschildChains.mixedComplex)).

### Roadmap coverage

Layer 1 is partial. In §1.1, the cyclic category and cyclic objects are in place. The unique factorization of Λ-morphisms, the presentation of cyclic objects by (d, s, t) and the derived cyclic enhancement are not visible in the supplied record, which was truncated. In §1.2, Connes' B descends to Hochschild homology and squares to zero there, and the mixed-complex category is in place with its README checks. B on general cyclic DG objects, the complex chain/cochain comparison and dg-modules over k[ε]/ε² are not. In §1.9, antisymmetrization, the projection, πε = n!, degree one, naturality and the Connes–de Rham compatibility are in place. Multiplicativity of ε, the smooth HKR isomorphism and characteristic-zero formality are not. §§1.3–1.8 and §1.10 are untouched: D(Λ), the precyclic cone, the totalizations and the SBI sequence, Morita invariance, shuffle products, the circle-tensor property, base change, the derived HKR filtration and HH(𝔽_p/ℤ). Layers 2–9 are untouched.

## The frontier

- **The smooth HKR theorem** — prove εₙ is an isomorphism Ωⁿ → HHₙ for smooth A over an arbitrary commutative base. Degree one and injectivity when n! is a unit are done.
- **Characteristic-zero formality** — package μ = π/n! as a morphism from the normalized Hochschild mixed complex to (Ω•, 0, d) and prove that it is a quasi-isomorphism for smooth A over a ℚ-algebra. The degreewise identities exist; this waits on smooth HKR.
- **Cyclic, negative cyclic and periodic cyclic homology** — build the three totalizations of §1.4 and the SBI sequence on the new mixed-complex category, with invariance under quasi-isomorphism.
- **The structure of Λ** — the unique factorization of Λ-morphisms as an automorphism followed by a Δ-morphism, and the equivalence with simplicial objects equipped with operators tₙ., leading to Connes' B on arbitrary cyclic objects (§1.2).
- **Layer 2 onward** — circle actions, Tate constructions and THH need spectra with group actions and E₁-ring spectra, which `Suggested.lean` lists as missing carriers at the pins.
