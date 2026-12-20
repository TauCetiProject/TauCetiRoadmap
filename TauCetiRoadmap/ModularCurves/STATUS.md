<!--tauceti-status:v1 {"roadmap":"ModularCurves","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"polarised descent over a non-affine base; universal property, general base change and Plücker embedding of the relative Grassmannian; Cartier duality off affine bases; 0.10","state":"partial"},{"id":"Layer 1","remaining":"1.3 pole sheaves, Zariski-local Weierstrass presentation and base change of ω; 1.5 ampleness of O(3[0]) and elliptic descent","state":"partial"},{"id":"Layer 2","remaining":"2.2 quotients E/C; Picard duality in 2.4; 2.5 Cartier-Nishi duality and Weil pairing over a base; 2.6","state":"partial"},{"id":"Layer 3","remaining":"naive Gamma0(N) carrier; 3.4 Weierstrass presentation; descent of the universal curve in KM 4.7.0","state":"partial"},{"id":"Layer 4","remaining":"balanced Gamma1(N) and the Gamma0(N) comparison; relative representability of balanced Gamma1(N)","state":"partial"},{"id":"Layer 5","remaining":"5.1a representability of Y_mu(N) and the quotient-isogeny equivalence over a base; 5.2 Y_full(N); 5.3","state":"partial"},{"id":"Layer 6","remaining":"quotient problems, coarse moduli schemes, the curves Y_H and the coarse j-line","state":"partial"},{"id":"Layer 7","remaining":"F and V on finite levels; connected-etale sequence; PD-4, PD-5 and PD-6(b); 7.2, 7.4, 7.5","state":"partial"},{"id":"Layer 8","remaining":"everything beyond the formal engine KM 5.3.4","state":"partial"},{"id":"Layer 9","remaining":"everything beyond finiteness of generator schemes over an affine base","state":"partial"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"b9e908fe009731f14426196ba3009bae31843d830d10454b52965fe277c46260","roadmap":"ModularCurves","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: ModularCurves

This file documents the status of the ModularCurves roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The first fine modular curve is done: for `N ≥ 4` invertible on the base, `Y₁(N)` is a smooth relative curve, which completes §5.1. Layers 0–9 are partial. The dualities and the Weil pairing over a base, coarse moduli schemes and most of the theory at a prime are missing. Layer 10 has not begun.

### Named results

- **`Y₁(N)` as a fine moduli curve.** For `N ≥ 4` invertible on `B`, the naive `[Γ₁(N)]` problem is [represented](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/YOne/Basic.html#TauCeti.AlgebraicGeometry.ModuliProblem.gammaOneNaiveRepresentableBy) by a scheme that is [smooth of relative dimension one over `B`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/YOne/Basic.html#TauCeti.AlgebraicGeometry.EllObj.smoothOfRelativeDimension_one_yOne_structureMap). The same scheme [represents the Drinfeld problem](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/Comparison.html#TauCeti.AlgebraicGeometry.ModuliProblem.gammaOneRepresentableBy).
- **Multiplication by `n` (KM 2.3.1).** Over any base and for `n ≠ 0`, `[n]` is [finite](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Scheme/Geom/MulBy/Finite.html#TauCeti.AlgebraicGeometry.EllipticCurveGeom.isFinite_mulBy_left), flat and surjective of [rank `n²`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Scheme/Geom/MulBy/Rank.html#TauCeti.AlgebraicGeometry.EllipticCurveGeom.finrank_mulBy_left). So `E[n]` is flat of rank `n²`, and it is [étale](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Scheme/Geom/MulBy/Etale.html#TauCeti.AlgebraicGeometry.EllipticCurveGeom.etale_mulBy_left_of_forall_intCast_ne_zero) where `n` is invertible.
- **Frobenius and Verschiebung over a base.** In characteristic `p`, [relative Frobenius](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Scheme/Geom/Frobenius/Isogeny.html#TauCeti.AlgebraicGeometry.EllipticCurveGeom.isogenyOfDegree_relativeFrobenius) is an isogeny of degree `p`. Its factorisation dual, Verschiebung, satisfies [`V ∘ F = [p]`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Scheme/Geom/Frobenius/Isogeny.html#TauCeti.AlgebraicGeometry.EllipticCurveGeom.relativeFrobenius_verschiebung) and `F ∘ V = [p]`.
- **The naive–Drinfeld comparison (KM §3.7).** Where `N` is invertible, Drinfeld and naive full level structures [coincide](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/Comparison.html#TauCeti.AlgebraicGeometry.ModuliProblem.gammaIsoGammaNaive) `GL₂(ℤ/Nℤ)`-equivariantly, so `[Γ(N)]` is [étale over `Ell`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/Comparison.html#TauCeti.AlgebraicGeometry.ModuliProblem.hasProperty_etale_gammaRelRepData).
- **The supersingular bound (PD-6(a)).** Over any field of characteristic `p`, there are [at most `max(1, (p − 1)/2)` supersingular `j`-invariants](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Supersingular/JInvariant.html#TauCeti.ncard_supersingularJInvariants_le). The proof uses Legendre form and the Hasse polynomial.

### Notable definitions and infrastructure

- **The group law over an arbitrary base.** Every elliptic curve over a scheme is a [commutative group object](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Scheme/Geom/GroupLaw.html#TauCeti.AlgebraicGeometry.EllipticCurveGeom.grpObj) over its base, glued from the Bosma–Lenstra charts.
- **The rigidified quotient of KM 4.7.0.** For a rigid problem with an affine rigidified moduli scheme, the quotient by the scheme of two rigidifications [is the fppf quotient sheaf](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/Rigidifier/Quotient.html#TauCeti.AlgebraicGeometry.ModuliProblem.RelRepData.isColimitFppfYonedaDoubleQuotientCofork). Only the descent of the universal curve remains.
- **Effective descent.** Over an arbitrary base, descent along any flat, surjective, quasi-compact morphism works for schemes [quasi-affine over the cover](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Descent/Fpqc.html#TauCeti.DescentDatum.exists_baseChange_hom_isIso_of_isQuasiAffine_preimage) (Stacks 0247). Polarised schemes [descend](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Descent/Ample.html#TauCeti.DescentDatum.exists_baseChange_hom_isIso_of_isRelativelyAmple_of_moduleDatum) along faithfully flat maps of affine schemes.

### Roadmap coverage

**Layer 0 is partial.** It has:

- finite-group quotients, Chase–Harrison–Rosenberg, fpqc and quasi-affine descent, and Deligne's theorem over any base;
- a proper [relative Grassmannian](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Grassmannian/Relative/Basic.html#AlgebraicGeometry.Scheme.Modules.grassmannian) with the Hopf-ideal locus, which [is a base change](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Grassmannian/Relative/BaseChange.html#AlgebraicGeometry.Scheme.Hom.isPullback_pullbackTildeGrassmannianHom) of the affine Grassmannian for pulled-back modules;
- an affine [Plücker closed immersion](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Grassmannian/Plucker.html#Module.Grassmannian.isClosedImmersion_pluckerHom).

Still missing are:

- polarised descent over a non-affine base without invariant sections;
- the relative Grassmannian's universal property, general base change and Plücker embedding;
- Cartier duality off affine bases;
- §0.10.

**Layer 1 is partial.** The pole sheaves, the Zariski-local Weierstrass presentation, base change of `ω` and all of §1.5 are missing. **Layer 2 is partial.** It lacks §2.2, most of §2.4, §2.5 over a base and §2.6. Over a field, kernel generators of an isogeny now correspond to `μ_n`-markings of the dual kernel. **Layers 3–4 are partial.** The level-three rigidifier is done, and `[Γ₁(N)]` has diamond operators. Missing are the naive `[Γ₀(N)]` carrier, the Weierstrass presentation of §3.4, the last step of KM 4.7.0 and balanced `[Γ₁(N)]`. **Layer 5 is partial.** §5.1 is done, and §5.1a has its moduli problem and its points over separably closed fields. §5.2 and §5.3 are open. **Layers 6–9 are partial.** Layer 6 has no coarse moduli scheme. Layer 7 has `E[p^∞]`, `F`, `V`, and existence and the bound for supersingular `j`-invariants, but lacks the connected–étale sequence, the rest of §7.3, and §§7.2, 7.4 and 7.5. Layers 8 and 9 have only KM 5.3.4 and the finiteness of generator schemes over affine bases. **Layer 10 is untouched.**

## The frontier

- **KM 4.7.0 and `Y_full(N)`.** Descending the universal curve along the quotient map makes rigid problems representable, and `Y_full(N)` (§5.2) follows.
- **`Y_μ(N)` and `W_N` (§5.1a).** It remains to show that the multiplicative level problem is relatively representable, finite étale and rigid for `N ≥ 4`. `W_N : Y₁(N) ≅ Y_μ(N)` needs the generator–marking correspondence over a base, which in turn needs quotients `E/C` and the Weil pairing over a base.
- **PD-2 and the rest of PD-3 (§7.1).** The connected–étale sequence over a henselian local base, and `F` and `V` on the levels of `E[p^∞]`, remain.
- **The rest of §1.3.** Base change of `ω_{E/S}`, the pole sheaves and the Zariski-local Weierstrass presentation remain.
- **Quotients `E/C` and the dualities (§0.10, §2.2, §§2.4–2.6).** Quotients by finite locally free subgroups over a general base are needed. Picard duality, Cartier–Nishi duality and the Weil pairing over a base have not begun.
