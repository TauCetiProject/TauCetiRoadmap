<!--tauceti-status:v1 {"roadmap":"HodgeTateAndCanonicalSubgroups","to_sha":"ba0390d8fd9facf55f1932147519a0b3d99fe411","ts":"2026-12-10T09:18:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"degree additivity/duality (0.7), right exactness and general base (0.21-0.22), lattice index (0.24), p-divisible HT map and complex (0.4-0.5), Hasse invariants, HN","state":"partial"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"},{"id":"Layer 8","state":"unassessed"}],"readme_sha":"19b2a0d025db1b50ef96975004125441805c3c32c16f2fd9a6f5915efa83120f","roadmap":"HodgeTateAndCanonicalSubgroups","to_sha":"ba0390d8fd9facf55f1932147519a0b3d99fe411"}-->
# Status: HodgeTateAndCanonicalSubgroups

This file documents the status of the HodgeTateAndCanonicalSubgroups roadmap up until `ba0390d` (2026-12-10T09:18:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is partial but well along in affine form. The conormal module, Fargues's degree of modules and of finite flat group schemes, the finite-level character differential and Fargues's cokernel bound for finite flat groups over `O_C` are all in place. Missing are the general base, the degree's additivity and duality, everything p-divisible, and the Hasse invariant and Harder–Narasimhan sections. Nothing in the supplied evidence touches Layers 1–8.

### Named results

- **Fargues's bound for finite flat groups** — for a finite flat commutative and cocommutative Hopf algebra over `O_C`, every `κ` with `‖κ‖^{p−1} ≤ ‖p‖` moves each cotangent vector into the span of the classes `g − 1` of group-like elements. Its docstring says the rank is unrestricted and `p = 2` is included. ([`smul_mem_span_cotangentMap_groupLike`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Tangent/HodgeTate.html#TauCeti.Bialgebra.smul_mem_span_cotangentMap_groupLike))
- **The Hodge–Tate cokernel bound** — the same bound, applied to the Cartier dual, says the cokernel of the linearised character differential `O_C ⊗ H(O_C) → ω_{H^D}` is killed by every such `κ`. This is the finite flat conclusion of §0.5. ([`smul_mem_range_liftBaseChange_characterDifferential`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Tangent/HodgeTate.html#TauCeti.Bialgebra.smul_mem_range_liftBaseChange_characterDifferential))
- **The degree of a monogenic group scheme** — if `G = Spec R[T]/(f)` with unit section `t₀`, then `deg G = v(f′(t₀))`, the sum of `v(t₀ − y)` over the other roots of `f`. ([`groupSchemeDegree_eq_of_adjoinRootEquiv`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineGroupScheme/CartierDuality/Cotangent/Degree.html#AddValuation.groupSchemeDegree_eq_of_adjoinRootEquiv))
- **Warfield's structure theorem** — every finitely presented module over a valuation ring is a finite product of cyclic modules `V/(x_i)`. ([`exists_linearEquiv_pi_quotient_span_singleton`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ValuationRing.html#TauCeti.exists_linearEquiv_pi_quotient_span_singleton))
- **Additivity of Fargues's degree of modules** — `deg B = deg A + deg C` for a short exact sequence of finitely presented modules over a valuation ring. ([`fittingDegree_eq_add_of_exact`](https://taucetiproject.org/docs/TauCeti/RingTheory/FittingIdeal/Degree.html#AddValuation.fittingDegree_eq_add_of_exact))

### Notable definitions and infrastructure

- **The character differential** ([`characterDifferential`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Tangent/CharacterDifferential.html#TauCeti.Bialgebra.characterDifferential)) is the finite-level Hodge–Tate map `α_H : H(R) → ω_{H^D}`. It sends a point, read as a group-like element `g_x` of the dual Hopf algebra, to the class of `g_x − 1`. It is additive and natural in `H`.
- **Fargues's degree of a group scheme** ([`groupSchemeDegree`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineGroupScheme/CartierDuality/Cotangent/Degree.html#AddValuation.groupSchemeDegree)) is `v(Fitt₀ ω_G)` for a finite locally free commutative group over `Spec R`. It already satisfies the §0.6 checks (`deg` of a constant group is 0, `deg μ_n = v(n)`) and is invariant under valued base change.
- **Fargues's degree of a module** ([`AddValuation.fittingDegree`](https://taucetiproject.org/docs/TauCeti/RingTheory/FittingIdeal/Degree.html#AddValuation.fittingDegree)) is the valuation of a generator of `Fitt₀ M`. It replaces length over the non-noetherian `O_C`.

### Roadmap coverage

Layer 0 is partial. §0.24 is done except for the lattice index `χ(Λ₁, Λ₂)`. §0.1 and §0.21 are done over `Spec R`, including finite presentation of `ω_H` and, over a local ring, its annihilation by `|H|`. Formally unramified groups have `ω_H = 0`, but the converse and the general base are not established, and neither is right exactness (§0.22). §0.2 and §0.23 are done in affine form, including the `ℤ/n` and `μ_n` checks; compatibility of `α_H` with base change is not evident. §0.5 is done for finite flat groups but not for the p-divisible complex and its exactness over `C`. §0.6 is done over `Spec R` except the isogeny-determinant formula and the general-base ideal `δ_G`. §0.7 has only base-change invariance. §0.3, §0.4, §0.8–§0.20 and §0.25–§0.28 do not appear in the evidence. Layers 1–8 stay unassessed: nothing for them appears in the supplied evidence.

## The frontier

- **Additivity, duality and bounds for the degree (§0.7)** — prove additivity in exact sequences, `deg G + deg G^D = ht G` and `0 ≤ deg G ≤ ht G` with étale and multiplicative extremes. Additivity needs right exactness of conormals (§0.22) on top of the module additivity already proved.
- **Right exactness and the general base (§0.1, §0.21, §0.22)** — globalise `ω_H` to `e*Ω¹` over an arbitrary base and prove `ω_{H″} → ω_H → ω_{H′} → 0` is right exact for fppf exact sequences. The étale criterion `ω_H = 0 ⇒ H` étale is also still open.
- **The lattice index (§0.24)** — define `χ(Λ₁, Λ₂)` for spanning lattices, with `χ(Λ₁, p^kΛ₁) = kr` and additivity along chains
- **The p-divisible Hodge–Tate map and Fargues's complex (§0.4, §0.5, §0.25)** — take the inverse limit of the character differentials and prove that `Lie(G) ⊗ O_C(1) → T_pG ⊗ O_C → ω_{G^D}` has zero composite and is exact over `C`. This needs p-divisible groups and Tate modules from FiniteFlatGroupsAndIntegralPadicHodgeTheory. The finite flat headline `farguesHodgeTateCokernel_finite` in `Suggested.lean` appears, judging by its docstring, to be covered by `smul_mem_span_cotangentMap_groupLike`.
- **The Harder–Narasimhan filtration (§0.19)** — existence and uniqueness of the slope filtration. It is the entry point to Layer 3's canonical subgroups and waits on §0.7 and §0.8.
