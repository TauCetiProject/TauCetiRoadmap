<!--tauceti-status:v1 {"roadmap":"HodgeTateAndCanonicalSubgroups","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"general base (0.1, 0.21-0.22), degree additivity/duality (0.7-0.8), non-split 0.11, p-divisible HT map and complex (0.4-0.5, 0.25), Hasse invariants, HN","state":"partial"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"},{"id":"Layer 8","state":"unassessed"}],"readme_sha":"4b27dc665a7f7ed4e963f062a9fbdaa7cfcd61ad30706e33bff24fd2260ebca9","roadmap":"HodgeTateAndCanonicalSubgroups","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: HodgeTateAndCanonicalSubgroups

This file documents the status of the HodgeTateAndCanonicalSubgroups roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is partial and essentially complete over an affine base for finite flat groups. The conormal API, including right exactness, is in place, along with the finite-level Hodge–Tate map, Fargues's cokernel bound, Fargues's degree, and both the module degree and the lattice index. Still missing are the general base, the degree's additivity and duality, everything p-divisible, and the Hasse invariant and Harder–Narasimhan sections. Canonical subgroups (Layers 3–5) have not begun. The supplied evidence does not settle Layers 1, 2 and 6–8.

### Named results

- **Fargues's Hodge–Tate cokernel bound**: for a finite flat commutative group `H` over `O_C`, every `κ` with `‖κ‖^{p−1} ≤ ‖p‖` kills the cokernel of the linearised character differential `O_C ⊗ H(O_C) → ω_{H^D}`, at every prime including `p = 2`. ([`smul_mem_range_liftBaseChange_characterDifferential`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Tangent/HodgeTate.html#TauCeti.Bialgebra.smul_mem_range_liftBaseChange_characterDifferential))
- **The Hodge–Tate isomorphism for split multiplicative groups**: for a finite commutative group `M`, the linearised character differential identifies `R ⊗ M` with the conormal module of the diagonalizable group `D(M)`, naturally in `M`. ([`characterDifferentialEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/DiagonalizableGroup/Cotangent.html#TauCeti.DiagonalizableGroup.characterDifferentialEquiv))
- **Right exactness of invariant differentials**: a short exact sequence `1 → H′ → H → H″ → 1` of finite locally free commutative groups over `Spec R` gives an exact sequence `ω_{H″} → ω_H → ω_{H′} → 0`. ([`exact_cotangentSpaceFunctor_map`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineGroupScheme/CartierDuality/Cotangent/Exact.html#TauCeti.FiniteLocallyFreeCommAffineGroupSchemeCat.exact_cotangentSpaceFunctor_map))
- **The étale criterion for the conormal**: a finite locally free commutative group scheme over `Spec R` is étale exactly when `ω_H = 0`. ([`etale_iff_isZero_cotangentSpaceFunctor_obj`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineGroupScheme/CartierDuality/Cotangent/Etale.html#TauCeti.FiniteLocallyFreeCommAffineGroupSchemeCat.etale_iff_isZero_cotangentSpaceFunctor_obj))
- **Additivity of Fargues's lattice index**: for full lattices, `χ(A, B) + χ(B, C) = χ(A, C)`. With the determinant formula `χ(A, φA) = v(det φ)` and `χ(A, p^k A) = k·dim V`, this completes §0.24. ([`fittingIndex_add_fittingIndex`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/Lattice/FittingIndex.html#AddValuation.fittingIndex_add_fittingIndex))

### Notable definitions and infrastructure

- **The character differential** ([`characterDifferential`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Tangent/CharacterDifferential.html#TauCeti.Bialgebra.characterDifferential)) is the finite-level Hodge–Tate map `α_H : H(R) → ω_{H^D}`, sending a point to the class of `g_x − 1`. It is additive and natural in `H`.
- **Fargues's degree of a group scheme** ([`groupSchemeDegree`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineGroupScheme/CartierDuality/Cotangent/Degree.html#AddValuation.groupSchemeDegree)) is `v(Fitt₀ ω_G)`. It passes the §0.6 checks, including the monogenic formula `deg G = v(f′(t₀))`, and it is invariant under valued base change.
- **Fargues's lattice index** ([`fittingIndex`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/Lattice/FittingIndex.html#AddValuation.fittingIndex)) is `χ(A, B)`, the difference of the degrees of `A` and `B` over `A ⊓ B`. It is the quantity §0.8 measures generic isomorphisms with.

### Roadmap coverage

Layer 0 is partial. Over `Spec R`, §0.1, §0.2, §0.21, §0.22 and §0.23 are done, and §0.24 is done in full. §0.5 is done for finite flat groups but not for the p-divisible complex. §0.6 is done except for the isogeny-determinant formula and the general-base ideal `δ_G`. §0.7 has only base-change invariance, and §0.11 only the split case. A Barsotti–Tate group is now defined over a general base ([`BarsottiTate`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/BarsottiTate/Basic.html#TauCeti.AlgebraicGeometry.BarsottiTate)), but the tree index has no conormal, Tate-module or Hodge–Tate declarations for it. Searches of the tree index find nothing realising §0.3, §0.4, §0.8–§0.10, §0.12–§0.20 or §0.25–§0.28. Layers 3–5 are untouched: searches for canonical subgroups, Hasse heights, Igusa towers and the Andreatta–Iovita–Pilloni torsor find nothing. Layers 1, 2 and 6–8 stay unassessed. Searches for Shimura data, Hodge–Tate filtrations and log adic spaces find nothing, but the evidence is too thin to call them untouched.

## The frontier

- **Additivity, duality and bounds for the degree (§0.7)**: prove additivity of `deg` in exact sequences, `deg G + deg G^D = ht G`, and `0 ≤ deg G ≤ ht G` with étale and multiplicative groups at the extremes. Right exactness of conormals and additivity of the module degree are both now available. The étale extreme should follow from the étale criterion.
- **The general base (§0.1, §0.21, §0.22)**: the conormal API, its base change and its right exactness all exist only over `Spec R`. They are still needed for finite locally free groups over a scheme `S`.
- **Groups of multiplicative type (§0.11)**: extend the split isomorphism `R ⊗ M ≅ ω_{D(M)}` to groups that are only étale-locally `μ_{p^n}^r`, using their character sheaf, and apply it on Siegel and Hilbert–Siegel charts.
- **The Harder–Narasimhan filtration (§0.19)**: an abstract Harder–Narasimhan theorem for rank–degree functions is in the library ([`existsUnique_isHNSeries`](https://taucetiproject.org/docs/TauCeti/Order/HarderNarasimhan/Basic.html#TauCeti.RankDegree.DegreeMaxAttained.existsUnique_isHNSeries)). Applying it to subgroups of a finite flat group needs the degree inequalities of §0.7–§0.8. This is the entry point to Layer 3.
- **The p-divisible Hodge–Tate map and Fargues's complex (§0.4, §0.5, §0.25)**: define the conormal module of a Barsotti–Tate group over `O_C` and the inverse limit of the character differentials. Then prove that `Lie(G) ⊗ O_C(1) → T_pG ⊗ O_C → ω_{G^D}` has zero composite and is exact over `C`.
