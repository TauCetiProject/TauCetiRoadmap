<!--tauceti-status:v1 {"roadmap":"GroupSchemesOverABase","to_sha":"d89d081dfa4866acdec50b435b954df4ebe3b944","ts":"2026-12-27T20:23:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the identity component of a smooth group scheme over a base (0.2)","state":"partial"},{"id":"Layer 1","remaining":"Hom(N, M)_S representability (1.2), big-site Gm/mu_n comparison, Cartier duality over S (1.5), torsors (1.6)","state":"partial"},{"id":"Layer 2","remaining":"finite-flat comparison in 2.1; quasi-isotriviality, character sheaf, Galois description, isotriviality, nodal torus, subtori (2.2-2.7)","state":"partial"},{"id":"Layer 3","remaining":"infinitesimal rigidity (3.1), density of torsion (3.3), Hom schemes (3.4), centralizers (3.5-3.6)","state":"partial"},{"id":"Layer 4","remaining":"quotients, Chevalley, affinization, ranks, Cartier and monomorphisms beyond affine, pi_0, Perrin, surjectivity of [n] in 4.10","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"cfebc9d4df3a4cc55367ac770dbca7fd095367cede3a1d6131e5c08285925696","roadmap":"GroupSchemesOverABase","to_sha":"d89d081dfa4866acdec50b435b954df4ebe3b944"}-->
# Status: GroupSchemesOverABase

This file documents the status of the GroupSchemesOverABase roadmap up until `d89d081` (2026-12-27T20:23:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Diagonalizable groups over an arbitrary base are largely done, and so is the definitional layer for groups of multiplicative type and tori. Rigidity along a connected base and the identity component over a field are also done. The étale-local theory of tori (quasi-isotriviality, the character sheaf, isotriviality), the rest of Layer 3, most of Layer 4 and Layers 5–7 have not begun.

### Named results

- **Rigidity along a connected base**: over a preconnected base, two homomorphisms between groups of multiplicative type that agree on one fibre are equal, because the locus where they agree is open and closed (SGA 3, Exp. IX, 5.1 and 5.3; [`IsMultiplicativeType.hom_eq_of_eq_fiber`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Diagonalizable/Rigidity.html#TauCeti.GroupScheme.IsMultiplicativeType.hom_eq_of_eq_fiber)).
- **Homomorphisms of diagonalizable groups**: over any base, homomorphisms `D_S(M) ⟶ D_S(N)` are the locally constant functions `S → Hom(N, M)`, compatibly with base change ([`diagonalizableMapLocallyConstantEquiv`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Diagonalizable/Hom.html#TauCeti.GroupScheme.diagonalizableMapLocallyConstantEquiv)). Over a connected base this becomes the bijection with `N →+ M` of SGA 3, Exp. VIII, 1.6 ([`diagonalizableMap_bijective`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Diagonalizable/Hom.html#TauCeti.GroupScheme.diagonalizableMap_bijective)).
- **The smoothness criterion for groups of multiplicative type**: a group split on an fppf cover as `D_{S_i}(M_i)` is smooth exactly when each torsion order `|(M_i)_tor|` is invertible on `S_i` (SGA 3, Exp. IX, 2.1 e); [`smooth_iff_forall_isInvertibleOn_of_cover`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Diagonalizable/MultiplicativeType.html#TauCeti.GroupScheme.smooth_iff_forall_isInvertibleOn_of_cover)).
- **The identity component over a field**: for `G` locally of finite type, `G⁰` is [geometrically irreducible](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/IdentityComponent/Irreducible.html#CategoryTheory.Grp.geometricallyIrreducible_identityComponent) and quasi-compact, and [every connected component is irreducible](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/IdentityComponent/Irreducible.html#CategoryTheory.Grp.isIrreducible_connectedComponent) (SGA 3, Exp. VI_A, 2.4).
- **The kernel of a diagonalizable homomorphism**: the kernel of `D(φ)` is `D_S(M ⧸ φ.range)`, and for injective `φ` the map `D(φ)` is faithfully flat (SGA 3, Exp. VIII, 3.1–3.2; [`isKernelDiagonalizableMap`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Diagonalizable/Exact.html#TauCeti.GroupScheme.isKernelDiagonalizableMap)).

### Notable definitions and infrastructure

- **The diagonalizable group over a base**: [`D_S(M)`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Diagonalizable.html#TauCeti.GroupScheme.diagonalizable) is defined by base change from `Spec ℤ[M]`, so the affine theory carries over to any base.
- **Multiplicative type and tori**: [`IsMultiplicativeType`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Diagonalizable/MultiplicativeType.html#TauCeti.GroupScheme.IsMultiplicativeType) and [`IsTorus`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Diagonalizable/MultiplicativeType.html#TauCeti.GroupScheme.IsTorus) mean split on an fppf cover. Over a field both agree with Tau Ceti's Hopf-algebraic predicates ([torus case](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Diagonalizable/Field.html#TauCeti.GroupScheme.isTorus_iff_torusAffineGroupSchemeProperty)).
- **The fibrewise equality locus**: [`fiberEqLocus`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Fibers/Equality.html#CategoryTheory.Over.fiberEqLocus) is the set of base points over which two morphisms agree on the whole fibre. It commutes with base change, and rigidity is proved through it.

### Roadmap coverage

Layers 0–4 are partial, and Layers 5–7 are untouched.

- **Layer 0**: base change (0.1) is done. The identity component over a base (0.2) was not found.
- **Layer 1**: construction, smoothness and exactness (1.1, 1.3, 1.4) are done, and so is 1.2 apart from representing the Hom functor by the constant group `Hom(N, M)_S`. A search found none of the following:
  - the identification with the big-site `𝔾_m` and `μ_n`;
  - Cartier duality over `S` (1.5), which exists only over `Spec R`;
  - the torsor computation (1.6).
- **Layer 2**: 2.1 is done except for the comparison with finite locally free groups of multiplicative type. Sections 2.2–2.7 are untouched.
- **Layer 3**: rigidity along a connected base (3.2) is done. Infinitesimal rigidity, density of torsion, Hom schemes and centralizers (3.1, 3.3–3.6) were not found.
- **Layer 4**: 4.6 is done. In 4.5, separatedness, the reduced subgroup and the smoothness of reduced groups are done. Cartier's theorem and the closed-immersion theorem for monomorphisms exist only for affine groups. In 4.10, [multiplication by an invertible integer is étale](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Multiplication/Etale.html#TauCeti.GroupScheme.etale_zpow_id_left_of_isUnit) on smooth commutative groups. Its surjectivity and the divisibility of points were not found. Sections 4.1–4.4 and 4.7–4.9 are open.
- **Layers 5–7**: searches for rank functions, specialization inequalities, the flag-scheme Picard group, the Steinberg map and the Grothendieck–Springer space found nothing.

## The frontier

- **Surjectivity of `[n]` (rest of 4.10)**: for `G` commutative, connected and locally of finite type, with `n` invertible, show `[n]` is surjective and `G(k̄)` is `n`-divisible. The étaleness of `[n]`, the reduced subgroup, the now-complete 4.6 and [`surjective_of_isOpen_range`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Surjective/AlgClosed.html#TauCeti.GroupScheme.surjective_of_isOpen_range) supply every step of the README's route.
- **Infinitesimal rigidity and density of torsion (3.1, 3.3)**: show that base change along a surjective closed immersion is bijective on homomorphisms, and that the `H[n]` are schematically dense. Both need only 2.1 and 1.4, which are done.
- **Quasi-isotriviality and the character sheaf (2.2, 2.3)**: prove étale-local splitting, then the anti-equivalence with twisted constant groups. Isotriviality and Hom schemes wait on these.
- **Cartier duality and representability over `S` (1.5, rest of 1.2)**: globalise the affine `cartierDualIso` by base change, and represent `Hom(D_S(M), D_S(N))` by the constant group `Hom(N, M)_S`.
- **The identity component over a base (0.2)**: an open subgroup scheme with connected fibres, smooth and quasi-compact over `S` (SGA 3, Exp. VI_B, 3.9–3.10).
