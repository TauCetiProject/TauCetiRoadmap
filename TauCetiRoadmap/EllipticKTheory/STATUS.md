<!--tauceti-status:v1 {"roadmap":"EllipticKTheory","to_sha":"a2251059e5999591264a2e4b653b6c0882f4d26c","ts":"2026-12-09T21:47:57Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"regularity (§1.3), the closed-point/place dictionary in all degrees (§1.4), point-divisor diagrams (§1.5), isogeny kernels and divisor pullback","state":"partial"},{"id":"Layer 2","remaining":"K_0 itself needs an exact structure on finite locally free sheaves; §2.3 and descent (§2.5) not established","state":"partial"},{"id":"Layer 3","remaining":"the localisation sequence; higher scheme K-groups are absent","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"functoriality, the projective line, Harder's theorem, descent, and identifying K_{2i}(E) with the twisted Frobenius kernel","state":"partial"},{"id":"Layer 6","remaining":"resolution, existence, terminality and uniqueness of the minimal model; the integral part of K_2","state":"partial"},{"id":"Layer 7","remaining":"tame_last_point (which closes blochCorrection), integral certificates, Bloch's classes, transfer and Galois descent","state":"partial"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"4e38ccf7784152a21f4659fe930971400ee53b05ad4388727580ea292526b8b5","roadmap":"EllipticKTheory","to_sha":"a2251059e5999591264a2e4b653b6c0882f4d26c"}-->
# Status: EllipticKTheory

This file documents the status of the EllipticKTheory roadmap up until `a225105` (2026-12-09T21:47:57Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete, and none of the roadmap's K-groups has a carrier yet. The elementary groundwork is well under way. The symbol layer has tame values, certificates and Bloch's function, and Bloch's correction is proved except at the origin. The twisted Frobenius kernel is counted, the Picard group of the Weierstrass scheme is computed, and the regular-proper-model category exists. Layers 3, 4 and 8 have not begun.

### Named results

- **The order of the twisted Frobenius kernel**: for an elliptic curve over `F_q` and `i ≥ 1`, the prime-to-`p` points with `q^i π(P) = P` over a separably closed extension number `1 − a_q q^i + q^{2i+1}`. This is the roadmap's acceptance count for the even K-groups, stated for groups of points ([`card_twistedFrobeniusKernel`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/Frobenius/TwistedKernel.html#WeierstrassCurve.card_twistedFrobeniusKernel)).
- **The Picard group of the Weierstrass scheme**: `Pic(E_W) ≅ ℤ × E(F)` by degree and point, with `O(P) ↦ (1, P)` ([`projModelPicardAddEquiv`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Scheme/Picard.html#WeierstrassCurve.projModelPicardAddEquiv)). It agrees with the genus-one Abel–Jacobi bijection ([`degreeOneEquivPicZero_projModelDegreeOnePoint`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Scheme/Picard.html#WeierstrassCurve.Affine.Point.degreeOneEquivPicZero_projModelDegreeOnePoint)), which is the §2.4 target.
- **The certificate criterion**: a symbol candidate has a certificate exactly when its tame value is one at every place ([`SymbolCertificate.nonempty_iff`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/SymbolCandidate/Certificate.html#TauCeti.SymbolCertificate.nonempty_iff)). Its class is then killed by every Milnor residue ([`milnorResidue_toK2_eq_zero`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/SymbolCandidate/Certificate.html#TauCeti.SymbolCertificate.milnorResidue_toK2_eq_zero)), and the Milnor residue is the tame value ([`map_milnorResidue_toK2`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/SymbolCandidate.html#TauCeti.SymbolCandidate.map_milnorResidue_toK2)).
- **Bloch's correction, up to the origin**: `C{f, g} + Σ_P {f_P, c_P}` has tame value one away from `O`. It has tame value one everywhere exactly when `(tameValue_O{f, g} · ∏ c_P)^C = 1` ([`forall_tame_blochCorrection_eq_one_iff`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/SymbolCandidate/BlochCorrection.html#TauCeti.SymbolCandidate.forall_tame_blochCorrection_eq_one_iff)). The acceptance theorem `blochCorrection` therefore waits only on §7.4.
- **The divisor of Bloch's function**: when `E[C] ≅ (ℤ/C)²` is rational, `ρ` has divisor `(C² − 1)(O) − Σ_{a ≠ 0} (a)`, and it is unique up to a constant ([`principal_blochRho_eq_sub`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Affine/FunctionField/FullTorsionDivisor.html#WeierstrassCurve.Affine.principal_blochRho_eq_sub)).

### Notable definitions and infrastructure

- **Regular proper models** ([`RegularProperModel`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/MarkedModel/RegularProper.html#TauCeti.RegularProperModel)) form a category. That category is [equivalent](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/MarkedModel/RegularProper.html#TauCeti.RegularProperModel.regularProperModelEquivalence) to proper marked models with regular total space, and it has at most one morphism between any two objects. Minimality matches on both sides, so the supplier's model theory can be transported to the acceptance statements of §§6.5–6.7.
- **The twisted Frobenius kernel** ([`twistedFrobeniusKernel`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Point/Frobenius/TwistedKernel.html#WeierstrassCurve.twistedFrobeniusKernel)) is the subgroup of points that §5.11 is meant to identify with `K_{2i}(E)`.
- **Tame values and symbol candidates** ([`tameValue`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Place/TameValue.html#TauCeti.Place.tameValue), [`SymbolCandidate`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/SymbolCandidate.html#TauCeti.SymbolCandidate)) are the language in which every Layer 7 statement is written. The class map lands in Milnor `K₂`, and Matsumoto's theorem is left to identify that group with Quillen `K₂`.

### Roadmap coverage

Layer 1 is partial. Done so far:

- the two-chart description (§1.1);
- genus one and a geometrically integral structure morphism, with genus one stated for elliptic curves only (§1.2);
- the degree and separability of the scheme morphism of an isogeny, and the zero morphism with its Checks (§1.6).

Still missing from Layer 1: regularity (§1.3), the closed-point/place dictionary beyond points of degree one (§1.4), the point–divisor diagrams (§1.5), isogeny kernels and divisor pullback. The singular-cubic case of §1.2 is not established here.

Layer 2 is partial. §2.4 is done at the level of Picard groups. `K_0` itself (§§2.1–2.2, 2.6–2.7) has no carrier, and §§2.3 and 2.5 are not established.

Layer 5 is partial. §5.10 and the point count of §5.11 are done, and the remaining sections have not begun.

Layer 6 is partial. The §6.1 adapter, its equivalence and the minimality predicate of §6.3 are done. Resolution, existence, terminality, uniqueness and the integral part are open.

Layer 7 is partial. §§7.1, 7.2 (at the level of the function field) and 7.5 are done, and §7.6 is reduced to §7.4. Integral certificates, Bloch's classes, transfer and descent remain.

Layers 3, 4 and 8 are untouched.

## The frontier

- **The last rational point (`tame_last_point`, §7.4)**: this needs Weil reciprocity with residue-field norms from K2SymbolsBrauer. With it, the origin condition above closes `blochCorrection`.
- **Bloch's classes `S_a` (§7.7)**: these follow from §7.6 together with Bloch's function on full torsion, which is already in place.
- **Minimal regular models (§§6.2–6.7)**: `exists_minimalRegularProperModel`, `locallyMinimal_terminal` and `minimal_unique` are open. Existence should come from RelativeJacobiansAndIntegralCurveModels §5.1 through the new equivalence, and the local theory from StableReduction.
- **The rest of the Layer 1 dictionary**: regularity in the divisor API's form, closed points of higher degree, isogeny kernels and divisor pullback, and geometric integrality for singular cubics.
- **The K-groups themselves (Layers 2–4, `K_{2i}(E) ≅ B_i`)**: these are blocked. The README records that scheme `K_0` lacks an exact structure on finite locally free sheaves and that higher scheme K-groups are absent.
