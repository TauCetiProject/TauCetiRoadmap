<!--tauceti-status:v1 {"roadmap":"CohomologyOfGroupSchemesAndCurrentAlgebras","to_sha":"a2251059e5999591264a2e4b653b6c0882f4d26c","ts":"2026-12-09T21:47:57Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","remaining":"rest of 3.1 (colimits, semidirect relative complex, Hochschild–Serre reduction), the comparison map 3.2, and Hochschild's theorems 3.3–3.4","state":"partial"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"}],"readme_sha":"9375f6916c3c11b21395372ad3fb5cf15ca8ce46d11bedcac2c29e9d4debc9ea","roadmap":"CohomologyOfGroupSchemesAndCurrentAlgebras","to_sha":"a2251059e5999591264a2e4b653b6c0882f4d26c"}-->
# Status: CohomologyOfGroupSchemesAndCurrentAlgebras

This file documents the status of the CohomologyOfGroupSchemesAndCurrentAlgebras roadmap up until `a225105` (2026-12-09T21:47:57Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** This is the roadmap's first report, and the only landed work it can see is on the Lie algebra side of Layer 3. That work is the long exact sequence in Chevalley–Eilenberg cohomology, the first item of 3.1. None of the headline theorems has landed. This report has no evidence either way about the group-scheme layers (1 and 2), the current algebras (Layer 4) or the arc groups (Layer 5).

### Named results

- **The long exact sequence in Lie algebra cohomology** — a short exact sequence `0 → M₁ → M₂ → M₃ → 0` of `L`-modules, with `L` projective over the base ring, gives exact sequences `Hⁱ(L, M₁) → Hⁱ(L, M₂) → Hⁱ(L, M₃) → Hⁱ⁺¹(L, M₁)` ([`cohomology_exact₂`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Cohomology/LongExactSequence.html#TauCeti.LieModule.Cohomology.cohomology_exact₂), [`cohomology_exact₃`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Cohomology/LongExactSequence.html#TauCeti.LieModule.Cohomology.cohomology_exact₃), [`cohomology_exact₁`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Cohomology/LongExactSequence.html#TauCeti.LieModule.Cohomology.cohomology_exact₁)).
- **Naturality of the connecting map** — the connecting map [`δ`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Cohomology/LongExactSequence.html#TauCeti.LieModule.Cohomology.δ) commutes with the maps induced by a morphism of short exact sequences ([`δ_naturality`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Cohomology/LongExactSequence.html#TauCeti.LieModule.Cohomology.δ_naturality)). With this, `Hⁿ(L, −)` is a δ-functor, which is the form 3.2 needs.
- **The degree-zero lifting criterion** — an invariant of `M₃` lifts to an invariant of `M₂` exactly when its image under `H⁰(L, M₃) → H¹(L, M₁)` vanishes ([`δ_zero_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Cohomology/LongExactSequence.html#TauCeti.LieModule.Cohomology.δ_zero_eq_zero_iff)).

### Notable definitions and infrastructure

- **The short exact sequence of Chevalley–Eilenberg complexes** — [`shortExact_shortComplex`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Cohomology/LongExactSequence.html#TauCeti.LieModule.Cohomology.shortExact_shortComplex) turns a short exact sequence of modules into a short exact sequence of complexes. Everything else in the long exact sequence follows from it through Mathlib's homological algebra. The hypothesis is projectivity of `L` rather than a base field.
- **Exactness of alternating maps** — composing with alternating maps [preserves left exactness](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Alternating/Exact.html#LinearMap.exact_compAlternatingMap) and, for a projective source, [preserves surjections](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Alternating/Exact.html#LinearMap.compAlternatingMap_surjective). This is the linear algebra behind "the cochain functor `Hom(Λⁿ𝔤, −)` is exact".

### Roadmap coverage

Layer 3 is partial. The long exact sequence of 3.1 is in place. The rest of 3.1 has not appeared: filtered colimits, the relative complex of a semidirect product, the Hochschild–Serre reduction and product theorem. Neither has the comparison map of 3.2, Hochschild's theorem for unipotent groups (3.3) or the connected-group theorem (3.4). This report cannot judge Layers 1, 2, 4 and 5. Nothing for them landed in the window it covers, and there is no earlier report to carry forward. Their state is not established here.

## The frontier

- **The rest of 3.1** — `Hⁿ(𝔤, −)` commuting with filtered colimits for finite-dimensional `𝔤`. Also the identification `C^•(𝔯 ⋉ 𝔫, 𝔯; M) = C^•(𝔫, M)^𝔯`, and the Hochschild–Serre reduction with the product theorem `Hⁿ(𝔤, k) ≅ ⊕ Hᵖ(𝔯, k) ⊗ H^q(𝔤, 𝔯; k)`.
- **The comparison map Φ (3.2)** — `M^G = M^𝔤` for connected `G`, and `Φ : Hⁿ(G, M) → Hⁿ(𝔤, M)` as the morphism of δ-functors extending this inclusion. The Lie-side δ-functor structure now exists. The construction also needs the universality of rational cohomology from ReductiveGroups Layer 1.1.
- **Hochschild's comparison for unipotent groups (3.3)** — `Hⁿ(U, M) ≅ Hⁿ(Lie U, M)` in characteristic zero, through the Poincaré lemma for `O(U) ≅ Sym((Lie U)^*)`. This depends on 3.1, 3.2, ReductiveGroups Layer 5P and RationalHomotopyModels 4.2.
- **Functoriality in the group (1.2)** — pullback on rational cohomology along Hopf algebra maps, with restriction and inflation. 1.3 and 3.2 depend on it. This report cannot say whether any of it exists.
- **Garland's theorem for currents (4.5)** — the summit computation `Hⁿ(t𝔤[t], k) ≅ ⊕_{ℓ(w)=n} L(w·0)`, on which the arc-group theorem of Layer 5 rests. It needs the Kac–Moody inputs of 4.4 and is far from the current frontier.
