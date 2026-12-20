<!--tauceti-status:v1 {"roadmap":"HorosphericalHomogeneousSpaces","to_sha":"ad6103861cb942a2d428fa5809705027a3c65a73","ts":"2026-12-15T01:00:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"G_m-to-A¹ curve extension (§0.3); base change, conjugation equivariance and diagonalizable comparison for the normalizer N_G(H) (§0.1)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"d0119abd9b9a50b257ac86a97082a86f23df0d67c2ba6734b57e21cb89c38935","roadmap":"HorosphericalHomogeneousSpaces","to_sha":"ad6103861cb942a2d428fa5809705027a3c65a73"}-->
# Status: HorosphericalHomogeneousSpaces

This file documents the status of the HorosphericalHomogeneousSpaces roadmap up until `ad61038` (2026-12-15T01:00:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is nearly finished. The horospherical definitions and standardization, the characteristic-zero Lie inclusion criterion and now the normalizer of an arbitrary closed subgroup are in place. What remains there is the normalizer's base-change and comparison API and the curve-extension half of §0.3. Nothing has landed yet for Layers 1–5: parabolic characters, the torus bundle, the two classification theorems and the open Borel orbit.

### Named results

- **The normalizer of a closed subgroup** — a point `g ∈ G(A)` lies in `N_G(K)` exactly when, after every extension `A → C`, conjugation by `g` preserves `K(C)`. A uniqueness theorem shows that this property determines the normalizer. ([`mem_quotientPointsSubgroup_normalizer_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/HopfIdeal/Normalizer.html#TauCeti.HopfIdeal.mem_quotientPointsSubgroup_normalizer_iff), [`eq_normalizer_of_forall_mem_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/HopfIdeal/Normalizer.html#TauCeti.HopfIdeal.eq_normalizer_of_forall_mem_iff))
- **The normalizer as the largest subgroup normalizing `K`** — `K` is normal in `N_G(K)`, any closed subgroup in which `K` is normal lies in `N_G(K)`, and `N_G(K) = G` exactly when `K` is normal. ([`normalizer_le_of_isNormal_map`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/HopfIdeal/Normalizer.html#TauCeti.HopfIdeal.normalizer_le_of_isNormal_map), [`normalizer_eq_bot_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/HopfIdeal/Normalizer.html#TauCeti.HopfIdeal.normalizer_eq_bot_iff))
- **Standardization** — every horospherical subgroup has a rational conjugate that contains `R_u(B)`. This is the existence half of Layer 4's "exactly one standard subgroup per conjugacy class". ([`IsHorospherical.exists_isStandardHorospherical_conjugate`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Horospherical/Basic.html#TauCeti.HopfIdeal.IsHorospherical.exists_isStandardHorospherical_conjugate))
- **The Lie inclusion criterion** — over a field of characteristic zero, a geometrically connected closed subgroup of finite type lies in a closed subgroup `J` exactly when its Lie algebra lies in `Lie(J)`. ([`le_iff_lieSubalgebra_le_of_geometricallyConnected`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/HopfIdeal/Smooth/LieAlgebra.html#TauCeti.HopfIdeal.le_iff_lieSubalgebra_le_of_geometricallyConnected))
- **Independence of the Borel subgroup** — over an algebraically closed field, being horospherical with respect to one Borel subgroup is the same as being horospherical with respect to any other. ([`isHorospherical_iff_of_isBorelOverAlgClosed`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Horospherical/Basic.html#TauCeti.HopfIdeal.isHorospherical_iff_of_isBorelOverAlgClosed))

### Notable definitions and infrastructure

- **The normalizer Hopf ideal** — `N_G(K)` is built as the stabilizer of the defining ideal of `K` under the conjugation comodule structure on `O(G)`. Its rational points are those whose conjugation fixes that ideal. For reduced subgroups over an algebraically closed field, an existing comparison identifies that stabilizer with the normalizer of the group of rational points. ([`HopfIdeal.normalizer`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/HopfIdeal/Normalizer.html#TauCeti.HopfIdeal.normalizer), [`stabilizer_eq_normalizer_quotientPointsSubgroup`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/HopfIdeal/Points/Normalizer.html#TauCeti.HopfIdeal.stabilizer_eq_normalizer_quotientPointsSubgroup))
- **Horospherical and standard horospherical subgroups** — closed subgroups that contain a rational conjugate of `R_u(B)`, or `R_u(B)` itself. An ideal-theoretic criterion lets containment be checked on coordinate rings. ([`IsHorospherical`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Horospherical/Basic.html#TauCeti.HopfIdeal.IsHorospherical), [`IsStandardHorospherical`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Horospherical/Basic.html#TauCeti.HopfIdeal.IsStandardHorospherical))
- **The unipotent radical as a closed subgroup of `G`** — smooth, geometrically unipotent, geometrically connected, and compatible with conjugation, so `U = R_u(B)` can be compared directly with other closed subgroups. ([`HopfIdeal.unipotentRadical`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/HopfIdeal/UnipotentRadical.html#TauCeti.HopfIdeal.unipotentRadical))

### Roadmap coverage

Layer 0 is partial. §0.2 is done. In §0.3 the Lie inclusion and equality criterion is done, but the `G_m`-to-`A¹` curve extension is not. In §0.1 the normalizer is constructed, with its functor-of-points description, uniqueness, `K ⊲ N_G(K)`, maximality, the normality criterion, `N_G(1) = N_G(G) = G` and the rational-point description. Base change, conjugation equivariance and the comparison with the diagonalizable normalizer `BialgHom.normalizerHopfIdeal` are not in the tree. Layers 1–5 are untouched.

## The frontier

- **Curve extension (§0.3)** — show that a polynomial curve `A¹_R → G_R` whose restriction to `G_m,R` lands in `H_R` lands in `H_R` itself. This is the last characteristic-zero adapter, and the rank-one step of §2.1 uses it.
- **Normalizer API (§0.1)** — what remains is base change and conjugation equivariance of `N_G(H)`, and its agreement with the existing [diagonalizable normalizer](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/DiagonalizableGroup/Normalizer/Scheme.html#BialgHom.normalizerHopfIdeal). The uniqueness theorem should give that agreement directly.
- **Characters of a standard parabolic (Layer 1)** — identify `X(P_I)` with the characters of `T` that annihilate the coroots in `I`. This waits on the standard parabolic schemes `P_I` from FlagVarieties §2 (`gap:standard-parabolic-scheme`) and on the characters and root data of ReductiveGroups Layers 4 and 7.
- **Structure of the normalizer (Layer 2)** — show that `N_G(H) = HT` is parabolic and `P/H` is a torus. The normalizer itself is now available, but this still needs the curve extension and the Chevalley-basis adapter built from ReductiveGroups Layer 7C's root maps.
- **The classifications (Layers 3–4)** — these follow Layers 1–2. Layer 4's uniqueness also needs self-normalization of standard parabolics from FlagVarieties §§3.1–3.2. Its standardization ingredient is done.
