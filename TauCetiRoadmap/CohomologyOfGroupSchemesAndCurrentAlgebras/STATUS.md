<!--tauceti-status:v1 {"roadmap":"CohomologyOfGroupSchemesAndCurrentAlgebras","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"functoriality in the group (1.2), the colimit theorem (1.3), pro-unipotent detection (1.4), rational hypercohomology (1.5)","state":"partial"},{"id":"Layer 2","remaining":"injectivity of O(G) over O(N) (2.2), Shapiro's lemma, invariants to the quotient, the Hochschild–Serre spectral sequence, semidirect products (2.6)","state":"partial"},{"id":"Layer 3","remaining":"3.1's filtered colimits, Hochschild–Serre reduction and product theorem; the comparison map 3.2; Hochschild's theorems 3.3–3.4","state":"partial"},{"id":"Layer 4","remaining":"everything, starting with 4.1's currents g[t], tg[t] and their weight grading","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"9375f6916c3c11b21395372ad3fb5cf15ca8ce46d11bedcac2c29e9d4debc9ea","roadmap":"CohomologyOfGroupSchemesAndCurrentAlgebras","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: CohomologyOfGroupSchemesAndCurrentAlgebras

This file documents the status of the CohomologyOfGroupSchemesAndCurrentAlgebras roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** None of the headline theorems has landed. Three layers have their foundations. On the Lie algebra side (Layer 3), 3.1 has the long exact sequence and the relative complex of a semidirect sum. On the group side, the tree holds the main statements of 2.1, quotients by normal subgroups in arbitrary type, and the comodule descent of 1.1. Cohomological functoriality in the group, the Hochschild–Serre spectral sequence, the comparison map, current-algebra cohomology and arc groups have not begun.

### Named results

- **The long exact sequence in Lie algebra cohomology** — a short exact sequence of `L`-modules, with `L` projective over the base ring, gives the exact sequence `Hⁱ(L, M₁) → Hⁱ(L, M₂) → Hⁱ(L, M₃) → Hⁱ⁺¹(L, M₁)` ([`cohomology_exact₂`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Cohomology/LongExactSequence.html#TauCeti.LieModule.Cohomology.cohomology_exact₂)). Its connecting map is [natural](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Cohomology/LongExactSequence.html#TauCeti.LieModule.Cohomology.δ_naturality), so `Hⁿ(L, −)` is a δ-functor.
- **The relative complex of a semidirect sum** — for `L = H ⋉ I` with `I` an ideal, restriction to `I` is an isomorphism of complexes `C^•(L, H; M) ≅ C^•(I, M)^H` ([`relativeCochainComplexIsoInvariant`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Cohomology/Relative/SemiDirect.html#TauCeti.LieModule.Cohomology.relativeCochainComplexIsoInvariant)). It gives `Hⁿ(L, H; M) ≅ Hⁿ(C^•(I, M)^H)` ([`relativeCohomologyIsoInvariant`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Cohomology/Relative/SemiDirect.html#TauCeti.LieModule.Cohomology.relativeCohomologyIsoInvariant)). This is the identification that 3.4's final step uses.
- **Takeuchi's faithful flatness theorem** — a commutative Hopf algebra over a field is faithfully flat over each of its Hopf subalgebras, with no finiteness hypothesis ([`faithfullyFlat_val`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/CommHopfAlgCat/Injective.html#Subalgebra.IsHopfSubalgebra.faithfullyFlat_val)).
- **The Takeuchi correspondence** — `B ↦ A·B⁺` is an order isomorphism from Hopf subalgebras onto normal Hopf ideals ([`orderIsoNormalHopfIdeal`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/HopfIdeal/Coinvariants/Takeuchi/OrderIso.html#TauCeti.CommHopfAlgCat.HopfSubalgebra.orderIsoNormalHopfIdeal)). The map `G → G/N` [is an `N`-torsor](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/HopfIdeal/Coinvariants/Takeuchi/Kernel.html#TauCeti.HopfIdeal.IsNormal.canonicalMap_bijective).
- **Descent of comodules to a finite stage** — a finitely presented comodule over a directed colimit of coalgebras [descends to some stage](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Comodule/DirectLimit.html#TauCeti.Comodule.exists_comoduleFactor_ofCoalgHom). Two descents [agree later](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Comodule/DirectLimit.html#TauCeti.Comodule.exists_lTensor_comp_coact_eq_of_factor), and morphisms [descend too](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Comodule/DirectLimit.html#TauCeti.Comodule.Hom.exists_map_lTensor_comp_coact_eq).

### Notable definitions and infrastructure

- **The invariant subcomplex** — [`invariantCochainComplex`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Cohomology/Relative/Basic.html#TauCeti.LieModule.Cohomology.invariantCochainComplex) is the subcomplex `C^•(L, M)^{L'}` for a Lie algebra `L'` acting on `L` and `M` by compatible derivations. The Hochschild–Serre reduction will compare its cohomology with `Hⁿ(L, M)^{L'}`.
- **The short exact sequence of Chevalley–Eilenberg complexes** — [`shortExact_shortComplex`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Cohomology/LongExactSequence.html#TauCeti.LieModule.Cohomology.shortExact_shortComplex), from which the long exact sequence follows through Mathlib's homological algebra.

### Roadmap coverage

Layers 1, 2 and 3 are partial, and Layers 4 and 5 are untouched.

- **Layer 1.** 1.1's comodule descent is in the tree. Searches found nothing for pullback along Hopf algebra maps (1.2), the colimit theorem (1.3), pro-unipotent detection (1.4) or rational hypercohomology (1.5).
- **Layer 2.** 2.1's faithful flatness, Takeuchi correspondence and torsor statement are present. Nothing was found for 2.2–2.6: injectivity of `O(G)` over `O(N)`, Shapiro's lemma, invariants to the quotient, Hochschild–Serre, and semidirect products with a linearly reductive factor.
- **Layer 3.** 3.1 has its long exact sequence and semidirect identification. It lacks filtered colimits, the Hochschild–Serre reduction and the product theorem. Nothing was found for 3.2–3.4.
- **Layers 4 and 5.** Tau Ceti has a Laurent-series current algebra, continuous Lie cochains and jet Hopf algebras. These are supplier material, and nothing realising 4.1's statements about `𝔤[t]` and `t𝔤[t]`, or any cohomology of currents or jet groups, was found.

## The frontier

- **The Hochschild–Serre reduction for Lie algebras (3.1)** — `Hⁿ(𝔤, 𝔯; M) ≅ Hⁿ(𝔫, M)^𝔯` for semisimple `𝔯` and locally finite `M`, then the product theorem `Hⁿ(𝔤, k) ≅ ⊕ Hᵖ(𝔯, k) ⊗ H^q(𝔤, 𝔯; k)`. The semidirect identification is in place. What remains is exactness of `𝔯`-invariants on locally finite modules, via Weyl's theorem. Filtered colimits are the other open part of 3.1.
- **Functoriality in the group (1.2)** — pullback on rational cohomology along Hopf algebra maps, with restriction and inflation. 1.3, 2.3 and 3.2 all depend on it.
- **Injectivity of `O(G)` over a normal subgroup (2.2)** — the next step toward Shapiro's lemma and the Hochschild–Serre spectral sequence (2.3–2.5). It can now use 2.1's faithful flatness and torsor statement.
- **The comparison map Φ (3.2)** — `M^G = M^𝔤` for connected `G`, then `Φ : Hⁿ(G, M) → Hⁿ(𝔤, M)` as a morphism of δ-functors. The Lie-side δ-functor exists. The construction still needs 1.2 and the universality of rational cohomology from ReductiveGroups Layer 1.1.
- **Currents (4.1)** — `𝔤[t] = 𝔤 ⋉ t𝔤[t]` and the weight grading with finite-dimensional weight spaces of `Λⁿ(t𝔤[t])`, which are the entry point to Garland's theorem (4.5).
