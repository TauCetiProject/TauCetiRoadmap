<!--tauceti-status:v1 {"roadmap":"HorosphericalHomogeneousSpaces","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the normalizer N_G(H) of an arbitrary closed subgroup (§0.1) and extension of polynomial curves from G_m to A¹ (§0.3)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"d0119abd9b9a50b257ac86a97082a86f23df0d67c2ba6734b57e21cb89c38935","roadmap":"HorosphericalHomogeneousSpaces","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: HorosphericalHomogeneousSpaces

This file documents the status of the HorosphericalHomogeneousSpaces roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of Layer 0's three parts are in place: the definitions of horospherical subgroups, with standardization, and the characteristic-zero Lie inclusion criterion. Its third part, the normalizer of an arbitrary closed subgroup, is still missing, and so is the curve-extension half of §0.3. Nothing has yet landed for Layers 1–5: parabolic characters, the torus bundle, the two classification theorems and the open Borel orbit.

### Named results

- **Standardization** — every horospherical subgroup has a rational conjugate that contains `R_u(B)`. This is the existence half of Layer 4's "exactly one standard subgroup per conjugacy class". ([`IsHorospherical.exists_isStandardHorospherical_conjugate`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Horospherical/Basic.html#TauCeti.HopfIdeal.IsHorospherical.exists_isStandardHorospherical_conjugate))
- **Independence of the Borel subgroup** — over an algebraically closed field, being horospherical with respect to one Borel subgroup is the same as being horospherical with respect to any other. ([`isHorospherical_iff_of_isBorelOverAlgClosed`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Horospherical/Basic.html#TauCeti.HopfIdeal.isHorospherical_iff_of_isBorelOverAlgClosed))
- **The Lie inclusion criterion** — over any field of characteristic zero, a geometrically connected closed subgroup of finite type lies in a closed subgroup `J` exactly when its Lie algebra lies in `Lie(J)`. Two such subgroups with equal Lie algebras are therefore equal. ([`le_iff_lieSubalgebra_le_of_geometricallyConnected`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/HopfIdeal/Smooth/LieAlgebra.html#TauCeti.HopfIdeal.le_iff_lieSubalgebra_le_of_geometricallyConnected), [`eq_of_lieSubalgebra_eq_of_geometricallyConnected`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/HopfIdeal/Smooth/LieAlgebra.html#TauCeti.HopfIdeal.eq_of_lieSubalgebra_eq_of_geometricallyConnected))
- **Unipotent radicals of conjugate subgroups** — conjugating a closed subgroup `B` by a rational point `g` conjugates its unipotent radical: `R_u(gBg⁻¹) = g R_u(B) g⁻¹`. ([`unipotentRadical_conjugate`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/HopfIdeal/UnipotentRadical.html#TauCeti.HopfIdeal.unipotentRadical_conjugate))
- **Identity components of standard subgroups** — because `R_u(B)` is connected, the identity component of a standard horospherical subgroup is again standard. Step 4 of §2.1 uses this to reduce to the connected case. ([`IsStandardHorospherical.identityComponent`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Horospherical/Basic.html#TauCeti.HopfIdeal.IsStandardHorospherical.identityComponent))

### Notable definitions and infrastructure

- **Horospherical and standard horospherical subgroups** — the roadmap's basic objects, defined as closed subgroups containing a rational conjugate of `R_u(B)` or `R_u(B)` itself. They come with an ideal-theoretic criterion for standardness, so that containment can be checked on coordinate rings. ([`IsHorospherical`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Horospherical/Basic.html#TauCeti.HopfIdeal.IsHorospherical), [`IsStandardHorospherical`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Horospherical/Basic.html#TauCeti.HopfIdeal.IsStandardHorospherical), [`isStandardHorospherical_iff_map_le`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Horospherical/Basic.html#TauCeti.HopfIdeal.isStandardHorospherical_iff_map_le))
- **The unipotent radical as a closed subgroup of the ambient group** — the radical of `B`, pulled back to a Hopf ideal of `O(G)`, is shown smooth, geometrically unipotent and geometrically connected. This lets `U = R_u(B)` be compared directly with other closed subgroups of `G`. ([`HopfIdeal.unipotentRadical`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/HopfIdeal/UnipotentRadical.html#TauCeti.HopfIdeal.unipotentRadical))

### Roadmap coverage

Layer 0 is partial. §0.2 (definitions, ideal criterion, conjugation invariance, standard implies horospherical, a standard conjugate) is done. The Lie inclusion and equality criterion of §0.3 is done. The normalizer `N_G(H)` of §0.1 and the `G_m`-to-`A¹` curve extension of §0.3 are not. Layers 1–5 are untouched.

## The frontier

- **Normalizer of a closed subgroup (§0.1)** — construct `N_G(H)` from the conjugation comodule-algebra structure on `O(G)` and the stabilizer Hopf ideal. Then prove its scheme-theoretic functor-of-points description, `H ⊲ N_G(H)`, and the comparison with the existing diagonalizable normalizer. Layers 2 and 4 both need it.
- **Curve extension (§0.3)** — show that a polynomial curve `A¹_R → G_R` whose restriction to `G_m,R` lands in `H_R` lands in `H_R` itself. This is the remaining characteristic-zero adapter, and the rank-one step of §2.1 uses it.
- **Characters of a standard parabolic (Layer 1)** — identify `X(P_I)` with the characters of `T` that annihilate the coroots in `I`. This waits on the standard parabolics `P_I` from FlagVarieties §2 (`gap:standard-parabolic-scheme`) and on the characters and root data of ReductiveGroups Layers 4 and 7.
- **Structure of the normalizer (Layer 2)** — show that `N_G(H) = HT` is parabolic and `P/H` is a torus. This needs the Chevalley-basis adapter built from ReductiveGroups Layer 7C's root maps, in addition to §0.1 and the curve extension.
- **The classifications (Layers 3–4)** — these follow Layers 1–2. Layer 4's uniqueness also needs self-normalization of standard parabolics from FlagVarieties §§3.1–3.2. Standardization, the other ingredient of Layer 4, is already done.
