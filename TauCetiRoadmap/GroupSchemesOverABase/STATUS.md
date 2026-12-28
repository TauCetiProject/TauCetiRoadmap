<!--tauceti-status:v1 {"roadmap":"GroupSchemesOverABase","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the identity component of a smooth group scheme over a base (0.2)","state":"partial"},{"id":"Layer 1","remaining":"general-base form of 1.2, comparisons with ModularCurves mu_N and big-site Gm/mu_n, Cartier duality over S (1.5), torsors (1.6)","state":"partial"},{"id":"Layer 2","remaining":"comparison lemmas in 2.1; quasi-isotriviality, character sheaf, Galois description, isotriviality, nodal torus, subtori (2.2-2.7)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"quotients, Chevalley, affinization, ranks, Cartier beyond affine, monomorphisms, quasi-compact/irreducible G0 in 4.6, pi_0, Perrin","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"1c1e184a45ae08e39de7b4275031166794d5df7027f57cf7bb93a6c17a2b7393","roadmap":"GroupSchemesOverABase","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: GroupSchemesOverABase

This file documents the status of the GroupSchemesOverABase roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Diagonalizable groups `D_S(M)` over an arbitrary base are largely done: homomorphisms over a connected base, smoothness and étaleness, kernels and products. The definitional layer for groups of multiplicative type and tori (2.1) is done except for its comparison lemmas. Over a field, separatedness, the reduced subgroup and a normal identity component exist. Isotriviality and the character sheaf, rigidity (Layer 3) and Layers 5–7 have not begun.

### Named results

- **Homomorphisms of diagonalizable groups over a connected base**: over a connected `S`, `φ ↦ D(φ)` is a bijection from `N →+ M` onto the homomorphisms `D_S(M) ⟶ D_S(N)` (SGA 3, Exp. VIII, 1.6; [`diagonalizableMap_bijective`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Diagonalizable/Hom.html#TauCeti.GroupScheme.diagonalizableMap_bijective)).
- **The smoothness criterion for diagonalizable groups**: `D_S(M)` is smooth exactly when the order of the torsion of `M` is invertible on `S`, and [étale](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Diagonalizable/Smooth.html#TauCeti.GroupScheme.etale_diagonalizable_iff) exactly when the order of `M` itself is (SGA 3, Exp. VIII, 2.1; [`smooth_diagonalizable_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Diagonalizable/Smooth.html#TauCeti.GroupScheme.smooth_diagonalizable_iff)).
- **The smoothness criterion for groups of multiplicative type**: take a group split on an fppf cover as `D_{S_i}(M_i)`. It is smooth exactly when each torsion order `|(M_i)_tor|` is invertible on `S_i` (SGA 3, Exp. IX, 2.1 e); [`smooth_iff_forall_isInvertibleOn_of_cover`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Diagonalizable/MultiplicativeType.html#TauCeti.GroupScheme.smooth_iff_forall_isInvertibleOn_of_cover)).
- **The kernel of a diagonalizable homomorphism**: the kernel of `D(φ)` is `D_S(M ⧸ φ.range)`, and for injective `φ` the map `D(φ)` is flat and surjective (SGA 3, Exp. VIII, 3.1–3.2; [`isKernelDiagonalizableMap`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Diagonalizable/Exact.html#TauCeti.GroupScheme.isKernelDiagonalizableMap)).
- **The product formula for diagonalizable groups**: `D_S(M × N) ≅ D_S(M) ×_S D_S(N)`, so diagonalizable groups, groups of multiplicative type, split tori and tori are all stable under fibre products ([`diagonalizableProdIso`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Diagonalizable/Product.html#TauCeti.GroupScheme.diagonalizableProdIso), [`IsMultiplicativeType.tensorObj`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Diagonalizable/MultiplicativeType.html#TauCeti.GroupScheme.IsMultiplicativeType.tensorObj)).

### Notable definitions and infrastructure

- **The diagonalizable group over a base**: [`D_S(M)`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Diagonalizable.html#TauCeti.GroupScheme.diagonalizable) is defined by base change from `Spec ℤ[M]` and agrees with the affine-base theory, so affine theorems carry over to a general base.
- **Multiplicative type and tori**: [`IsMultiplicativeType`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Diagonalizable/MultiplicativeType.html#TauCeti.GroupScheme.IsMultiplicativeType) and [`IsTorus`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Diagonalizable/MultiplicativeType.html#TauCeti.GroupScheme.IsTorus) mean diagonalizable, respectively a split torus, on an fppf cover. Both can be [checked fppf-locally](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Diagonalizable/MultiplicativeType.html#TauCeti.GroupScheme.isMultiplicativeType_iff_of_cover). This is how properties of `D_S(M)` reach them, including [commutativity](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Diagonalizable/MultiplicativeType.html#TauCeti.GroupScheme.IsMultiplicativeType.isCommMonObj).
- **The identity component over a field**: for `G` locally of finite type, [`identityComponent`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/IdentityComponent.html#CategoryTheory.Grp.identityComponent) is an open, geometrically connected subgroup. It is [normal](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/IdentityComponent.html#CategoryTheory.Grp.normal_identityComponentι), [compatible with extension of the base field](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/IdentityComponent.html#CategoryTheory.Grp.identityComponentBaseChangeIso), and characterised as the open preconnected subgroup. The component group of 4.8 and Perrin’s approximation in 4.9 build on it.

### Roadmap coverage

Layers 0, 1, 2 and 4 are partial; Layers 3, 5, 6 and 7 are untouched.

- **Layer 0**: base change (0.1) is done. A search found no identity component over a base (0.2).
- **Layer 1**: construction (1.1), smoothness (1.3), exactness (1.4) and the connected-base classification of 1.2 are done. Still missing:
  - the general-base form of 1.2;
  - the comparisons with ModularCurves' `μ_N` and the big-site `𝔾_m`, `μ_n`;
  - Cartier duality over `S` (1.5);
  - the torsor computation (1.6).
- **Layer 2**: 2.1 is done except for the comparisons with Tau Ceti's field-level multiplicative-type and torus predicates and with finite flat groups. Only the diagonalizable case [over a field](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Diagonalizable/Field.html#TauCeti.GroupScheme.isDiagonalizable_iff_diagonalizableGroupSchemeProperty) is compared. Sections 2.2–2.7 are untouched.
- **Layer 4**: in 4.5, separatedness, the reduced subgroup over a perfect field and the smoothness of reduced groups are done. Cartier's theorem exists only for affine groups of finite type, and the closed-immersion theorem for monomorphisms was not found. 4.6 is done except for quasi-compactness and geometric irreducibility of `G⁰` and irreducibility of connected components. Quotients, Chevalley, affinization, ranks, `π₀` and Perrin (4.1–4.4, 4.7–4.9) are open.
- **Layers 3, 5–7**: searches for rigidity, density of torsion, Hom schemes, rank functions, the flag-scheme Picard group, the Steinberg map and the Grothendieck–Springer space found nothing.

## The frontier

- **The rest of 4.6**: quasi-compactness and geometric irreducibility of `G⁰`, and irreducibility of every connected component. The route goes through the smooth reduced subgroup over `k̄`, which 4.5 already provides.
- **The comparison lemmas of 2.1**: identify `IsMultiplicativeType` and `IsTorus` over a field with Tau Ceti's Hopf-algebraic predicates, and finite groups of multiplicative type with the finite locally free ones of FiniteFlatGroupsAndIntegralPadicHodgeTheory.
- **Quasi-isotriviality and the character sheaf (2.2, 2.3)**: étale-local splitting of a group of multiplicative type, then the anti-equivalence with twisted constant groups. Rigidity (Layer 3) waits on these.
- **Homomorphisms over a general base (rest of 1.2)**: the locally constant form, and representability of the Hom functor by the constant group `Hom(N, M)_S`.
- **The identity component over a base (0.2)**: an open subgroup scheme with connected fibres, smooth and quasi-compact over `S` (SGA 3, Exp. VI_B, 3.9–3.10).
