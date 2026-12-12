<!--tauceti-status:v1 {"roadmap":"GroupSchemesOverABase","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the identity component of a smooth group scheme over a base (0.2)","state":"partial"},{"id":"Layer 1","remaining":"homomorphisms over a connected base (1.2), Cartier duality (1.5), torsors (1.6), comparisons with ModularCurves 0B and big-site Gm, mu_n","state":"partial"},{"id":"Layer 2","remaining":"rest of 2.1 (fibre products, smoothness criterion), quasi-isotriviality, character sheaf, isotriviality, subtori and quotients (2.2-2.7)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"quotients, Chevalley, affinization, ranks, Cartier's theorem, monomorphisms, identity component, pi_0, Perrin (all but the G_red part of 4.5)","state":"partial"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"}],"readme_sha":"a6523d738686ce0b1ea8152fe3cb4080f0a0114a87f3079d5cdfafd2370666c6","roadmap":"GroupSchemesOverABase","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: GroupSchemesOverABase

This file documents the status of the GroupSchemesOverABase roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The diagonalizable groups `D_S(M)` over an arbitrary base exist, with their smoothness, étaleness and kernel theorems. Groups of multiplicative type and tori are defined, with the first properties of SGA 3, Exp. IX. Over a perfect field, the reduced subgroup scheme is done. Rigidity, isotriviality and the character sheaf have not begun. The structure theorems over a field (Chevalley, Perrin) are not established here, and the later layers on smooth groups over a base, flag-scheme Picard groups and the Steinberg map are not assessed.

### Named results

- **The smoothness criterion for diagonalizable groups**: `D_S(M)` is smooth over `S` exactly when the order of the torsion subgroup of `M` is invertible on `S` ([`smooth_diagonalizable_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Diagonalizable/Smooth.html#TauCeti.GroupScheme.smooth_diagonalizable_iff); SGA 3, Exp. VIII, 2.1 e)).
- **The étale criterion for diagonalizable groups**: `D_S(M)` is étale exactly when the order of `M` is invertible on `S`, so over a nonempty base `M` must be finite ([`etale_diagonalizable_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Diagonalizable/Smooth.html#TauCeti.GroupScheme.etale_diagonalizable_iff); SGA 3, Exp. VIII, 2.1 c)).
- **The kernel of a diagonalizable homomorphism**: for every `φ : N →+ M`, the kernel of `D(φ) : D_S(M) ⟶ D_S(N)` is `D_S(M ⧸ φ.range)`. When `φ` is injective, `D(φ)` is [flat](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Diagonalizable/Exact.html#TauCeti.GroupScheme.flat_diagonalizableMap) and [surjective](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Diagonalizable/Exact.html#TauCeti.GroupScheme.surjective_diagonalizableMap), which is the exactness of SGA 3, Exp. VIII, 3.1–3.2 ([`isKernelDiagonalizableMap`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Diagonalizable/Exact.html#TauCeti.GroupScheme.isKernelDiagonalizableMap)).
- **Fppf-locality of multiplicative type**: a group over `S` is of multiplicative type exactly when its base change to every member of an fppf cover is, and [the same holds for tori](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Diagonalizable/MultiplicativeType.html#TauCeti.GroupScheme.isTorus_iff_of_cover) ([`isMultiplicativeType_iff_of_cover`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Diagonalizable/MultiplicativeType.html#TauCeti.GroupScheme.isMultiplicativeType_iff_of_cover); SGA 3, Exp. IX, 1.5 b)).
- **The reduced subgroup over a perfect field**: for `G` locally of finite type over a perfect field, `G_red` is a smooth closed subgroup scheme with the same underlying space, and a reduced `G` is itself [smooth](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Reduced.html#TauCeti.GroupScheme.smooth_of_isReduced) ([`exists_reduced_subgroup`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Reduced.html#TauCeti.GroupScheme.exists_reduced_subgroup); SGA 3, Exp. VI_A, 0.2 and 1.3.1).

### Notable definitions and infrastructure

- **The diagonalizable group over a base**: [`D_S(M)`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Diagonalizable.html#TauCeti.GroupScheme.diagonalizable) is defined by base change from `Spec ℤ[M]`. Over `Spec R` it is identified with Tau Ceti's affine-base group scheme, so the affine theorems globalise.
- **Multiplicative type and tori**: [`IsMultiplicativeType`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Diagonalizable/MultiplicativeType.html#TauCeti.GroupScheme.IsMultiplicativeType) and [`IsTorus`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Diagonalizable/MultiplicativeType.html#TauCeti.GroupScheme.IsTorus) mean diagonalizable, respectively split torus, on an fppf cover.
- **Fppf descent for properties of morphisms**: [a property local on the target that descends along fppf surjections](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Descent/Fppf.html#CategoryTheory.MorphismProperty.of_pullback_snd_of_fppfCover) can be checked on any fppf cover. This carries the properties of `D_S(M)` to fppf-locally diagonalizable groups.

### Roadmap coverage

Layers 0, 1, 2 and 4 are partial.

- **Layer 0**: base change of group schemes has its composition isomorphism, but the identity component over a base (0.2) is absent.
- **Layer 1**: construction (1.1), smoothness and étaleness (1.3) and the kernel and faithful-flatness half of exactness (1.4) are done. Still missing are the classification of homomorphisms over a connected base (1.2), the comparisons with ModularCurves' `μ_N` and the big-site `𝔾_m`, `μ_n`, Cartier duality (1.5) and torsors (1.6).
- **Layer 2**: much of 2.1 is done. It still lacks stability under fibre products, the smoothness criterion for a general group of multiplicative type, and the comparisons with the field-level predicates. Sections 2.2–2.7 are untouched.
- **Layer 4**: the reduced-subgroup and reducedness-implies-smoothness targets of 4.5 are done; nothing else in Layer 4 is established here.

Layer 3 is untouched, since the multiplicative-type predicates it is stated in only now exist. Layers 5–7 are not assessed: nothing for them appears in this report's evidence.

## The frontier

- **Homomorphisms of diagonalizable groups (1.2)**: over a connected base, `φ ↦ D(φ)` should be a bijection from `N →+ M` onto homomorphisms `D_S(M) ⟶ D_S(N)`.
- **Finishing 2.1, then quasi-isotriviality (2.2)**: the remaining parts of 2.1 are the smoothness criterion for a group of multiplicative type and `D_S(M) ×_S D_S(N) ≅ D_S(M ⊕ N)`. Étale-local diagonalizability comes next and feeds the character sheaf (2.3). Rigidity (Layer 3) waits on these.
- **The rest of 4.5**: what remains is Cartier's theorem for groups locally of finite type in characteristic `0`, and the theorem that a quasi-compact monomorphism is a closed immersion. The separatedness target looks close to Tau Ceti's existing [separatedness of group schemes over a base with at most one point](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Separated.html#TauCeti.AlgebraicGeometry.isSeparated_of_grpObj). It may already discharge it.
- **The identity component over a base (0.2)**: a smooth group scheme has an open subgroup scheme with connected fibres, smooth and quasi-compact over `S` (SGA 3, Exp. VI_B, 3.9–3.10).
- **Cartier duality and torsors (1.5, 1.6)**: these globalise Tau Ceti's affine Cartier duality. Torsors need SchemeAndStackFoundations' `NonabelianH1` and Hilbert 90 (§2.3, §2.11).
