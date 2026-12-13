<!--tauceti-status:v1 {"roadmap":"GroupSchemesOverABase","to_sha":"73bedd1e65d124ebe1d7c604c8c39b36bbcce7d1","ts":"2026-12-12T21:15:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the identity component of a smooth group scheme over a base (0.2)","state":"partial"},{"id":"Layer 1","remaining":"general-base form of 1.2, comparisons with ModularCurves mu_N and big-site Gm/mu_n, Cartier duality over S (1.5), torsors (1.6)","state":"partial"},{"id":"Layer 2","remaining":"fibre products, commutativity and comparison lemmas in 2.1; quasi-isotriviality, character sheaf, isotriviality, nodal torus, subtori (2.2-2.7)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"quotients, Chevalley, affinization, ranks, Cartier beyond affine, monomorphisms, rest of 4.6, pi_0, Perrin","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"1c1e184a45ae08e39de7b4275031166794d5df7027f57cf7bb93a6c17a2b7393","roadmap":"GroupSchemesOverABase","to_sha":"73bedd1e65d124ebe1d7c604c8c39b36bbcce7d1"}-->
# Status: GroupSchemesOverABase

This file documents the status of the GroupSchemesOverABase roadmap up until `73bedd1` (2026-12-12T21:15:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Diagonalizable groups `D_S(M)` over an arbitrary base are largely done. They have their homomorphisms over a connected base, their smoothness and étaleness criteria, and their kernels. Groups of multiplicative type and tori have their first properties, including the smoothness criterion. Over a field, separatedness, the reduced subgroup and an identity component exist. Isotriviality, the character sheaf, rigidity (Layer 3) and Layers 5–7 have not begun.

### Named results

- **Homomorphisms of diagonalizable groups over a connected base** — over a connected `S`, `φ ↦ D(φ)` is a bijection from `N →+ M` onto the homomorphisms `D_S(M) ⟶ D_S(N)` (SGA 3, Exp. VIII, 1.6; [`diagonalizableMap_bijective`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Diagonalizable/Hom.html#TauCeti.GroupScheme.diagonalizableMap_bijective)).
- **The smoothness criterion for diagonalizable groups** — `D_S(M)` is smooth exactly when the order of the torsion of `M` is invertible on `S`, and [étale](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Diagonalizable/Smooth.html#TauCeti.GroupScheme.etale_diagonalizable_iff) exactly when the order of `M` itself is (SGA 3, Exp. VIII, 2.1; [`smooth_diagonalizable_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Diagonalizable/Smooth.html#TauCeti.GroupScheme.smooth_diagonalizable_iff)).
- **The smoothness criterion for groups of multiplicative type** — a group split on an fppf cover as `D_{S_i}(M_i)` is smooth exactly when each torsion order `|(M_i)_tor|` is invertible on `S_i` (SGA 3, Exp. IX, 2.1 e); [`smooth_iff_forall_isInvertibleOn_of_cover`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Diagonalizable/MultiplicativeType.html#TauCeti.GroupScheme.smooth_iff_forall_isInvertibleOn_of_cover)).
- **The kernel of a diagonalizable homomorphism** — the kernel of `D(φ)` is `D_S(M ⧸ φ.range)`. For injective `φ`, `D(φ)` is flat and surjective (SGA 3, Exp. VIII, 3.1–3.2; [`isKernelDiagonalizableMap`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Diagonalizable/Exact.html#TauCeti.GroupScheme.isKernelDiagonalizableMap)).
- **The reduced subgroup over a perfect field** — for `G` locally of finite type, `G_red` is a smooth closed subgroup scheme with the same underlying space (SGA 3, Exp. VI_A, 0.2; [`exists_reduced_subgroup`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Reduced.html#TauCeti.GroupScheme.exists_reduced_subgroup)).

### Notable definitions and infrastructure

- **The diagonalizable group over a base**: [`D_S(M)`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Diagonalizable.html#TauCeti.GroupScheme.diagonalizable) is defined by base change from `Spec ℤ[M]` and agrees with the affine-base theory, so affine theorems globalise.
- **Multiplicative type and tori**: [`IsMultiplicativeType`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Diagonalizable/MultiplicativeType.html#TauCeti.GroupScheme.IsMultiplicativeType) and [`IsTorus`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Diagonalizable/MultiplicativeType.html#TauCeti.GroupScheme.IsTorus) mean diagonalizable, respectively a split torus, on an fppf cover. Both can be [checked fppf-locally](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Diagonalizable/MultiplicativeType.html#TauCeti.GroupScheme.isMultiplicativeType_iff_of_cover), which carries properties of `D_S(M)` to them.
- **Group-like elements over a connected ring**: over a ring with connected spectrum, the group-like elements of `R[M]` are [exactly the basis elements](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/MonoidAlgebra/GroupLike.html#MonoidAlgebra.isGroupLikeElem_iff_eq_single). It is the algebra behind the classification of homomorphisms.

### Roadmap coverage

Layers 0, 1, 2 and 4 are partial; Layers 3, 5, 6 and 7 are untouched.

- **Layer 0**: base change (0.1) is done. There is no identity component over a base (0.2).
- **Layer 1**: construction (1.1), smoothness (1.3), the kernel and flatness of exactness (1.4) and the connected-base classification of 1.2 are done. Still missing:
  - the general-base form of 1.2, with homomorphisms as locally constant functions represented by `Hom(N, M)_S`;
  - the comparisons with ModularCurves' `μ_N` and the big-site `𝔾_m`, `μ_n`;
  - Cartier duality over `S` (1.5);
  - the torsor computation (1.6).
- **Layer 2**: 2.1 is done except for:
  - stability under fibre products, with `D_S(M) ×_S D_S(N) ≅ D_S(M ⊕ N)`;
  - commutativity of a general group of multiplicative type;
  - the comparisons with the field-level and finite-flat predicates.

  Sections 2.2–2.7 are untouched.
- **Layer 4**: in 4.5, separatedness is realised by [separatedness over a base with at most one point](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Separated.html#TauCeti.AlgebraicGeometry.isSeparated_of_grpObj), and the reduced subgroup is done. Cartier's theorem exists only for affine groups of finite type. In 4.6, [an identity component](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/IdentityComponent.html#CategoryTheory.Grp.identityComponent) of a group locally of finite type over a field exists as an open, geometrically connected subgroup. Its normality and quasi-compactness, and the irreducibility of the connected components, are not found. Quotients, Chevalley, affinization, ranks, monomorphisms, `π₀` and Perrin (4.1–4.4, 4.7–4.9) are open.
- **Layers 3, 5–7**: searches for rigidity, Hom schemes, rank functions, the flag-scheme Picard group, the Steinberg map and the Grothendieck–Springer space found nothing.

## The frontier

- **Fibre products in 2.1**: `D_S(M) ×_S D_S(N) ≅ D_S(M ⊕ N)` and stability of the three predicates under fibre products.
- **Quasi-isotriviality and the character sheaf (2.2, 2.3)**: étale-local splitting of a group of multiplicative type, then the anti-equivalence with twisted constant groups. Rigidity (Layer 3) waits on these.
- **Homomorphisms over a general base (rest of 1.2)**: the locally constant form, and representability of the Hom functor by the constant group `Hom(N, M)_S`.
- **The rest of 4.5 and 4.6**: what remains is Cartier's theorem for groups locally of finite type, and the closed-immersion theorem for quasi-compact monomorphisms. 4.6 also needs normality and quasi-compactness of the identity component.
- **The identity component over a base (0.2)**: an open subgroup scheme with connected fibres, smooth and quasi-compact over `S` (SGA 3, Exp. VI_B, 3.9–3.10).
