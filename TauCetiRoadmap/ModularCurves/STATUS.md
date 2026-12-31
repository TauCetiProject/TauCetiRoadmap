<!--tauceti-status:v1 {"roadmap":"ModularCurves","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20","ts":"2026-12-29T21:58:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"properness of the Hopf-ideal locus, Cartier duality and 0.10 over non-affine bases (only dual charts so far)","state":"partial"},{"id":"Layer 1","remaining":"1.3 positive-degree direct-image theorem; 1.5 relative ampleness of O(3[0]) and elliptic descent","state":"partial"},{"id":"Layer 2","remaining":"Picard duality in 2.4; 2.5 Cartier-Nishi duality and Weil pairing over a base; 2.6","state":"partial"},{"id":"Layer 3","remaining":"3.4 Weierstrass presentation of the moduli groupoid; Gamma0(N) carrier identified with the cyclic locus of 0.7","state":"partial"},{"id":"Layer 4","remaining":"balanced Gamma1(N), its comparison and relative representability","state":"partial"},{"id":"Layer 5","remaining":"5.1a quotient-isogeny equivalence and diamond comparison; det_N and fixed-pairing fibres in 5.2; 5.3","state":"partial"},{"id":"Layer 6","remaining":"normality (6.1 item 5, KM 8.1.2); Remark 7.1.4; KM 8.1.6 case 4; 6.2 items 2, 5, 6, 8; coarse base change away from the level","state":"partial"},{"id":"Layer 7","remaining":"PD-5 and PD-6(b); 7.2, 7.4, 7.5","state":"partial"},{"id":"Layer 8","remaining":"everything beyond KM 5.3.4, Reg. 4A for Gamma(N) and Gamma1(N), and KM 7.5.2-7.5.3","state":"partial"},{"id":"Layer 9","remaining":"[N-Isog], the cyclicity theorem and integral [Gamma0(N)]; only generator-scheme finiteness and the good-level rank are in","state":"partial"},{"id":"Layer 10","remaining":"10.2 cusps, 10.3 ramification of X1(N) -\u003e X0(N), 10.4 Shimura covering, 10.5 smoothness of X_H; 10.1 is done","state":"partial"}],"readme_sha":"87856e9d7cbbb6a498046cbc56e250b274a243aef1d5f0771d09507a9bddbd94","roadmap":"ModularCurves","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
# Status: ModularCurves

This file documents the status of the ModularCurves roadmap up until `e2c8ac2` (2026-12-29T21:58:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The smooth modular curves `Y_H` over `ℤ[1/N]`, their proper compactifications `X_H` (§10.1), coarse moduli schemes, the coarse `j`-line and KM 4.7.0 are proved. Every layer is still partial: the largest gaps are the dualities over a base, balanced `[Γ₁(N)]`, the cusps and smoothness of `X_H`, and most of the deformation theory at a prime.

### Named results

- **The modular curves `Y_H` (§6.4).** Let `N ≥ 4` and let `H` be a subgroup of `(ℤ/Nℤ)ˣ` acting by diamond operators. Then [`Y_H = Y₁(N)/H`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/YOne/DiamondQuotient.html#TauCeti.AlgebraicGeometry.yOneQuotient) is the coarse moduli scheme of `[Γ₁(N)]/H`, and it is [a smooth relative curve over `ℤ[1/N]`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/YOne/DiamondQuotient.html#TauCeti.AlgebraicGeometry.smoothOfRelativeDimension_one_yOneQuotientToBase_away). This includes `Y₀(N)`. It rests on [smoothness of finite quotients of curves](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Quotient/FiniteGroup/Glued/Smooth.html#TauCeti.AlgebraicGeometry.smoothOfRelativeDimension_one_of_isCategoricalQuotient), with no hypothesis on the group order.
- **The compactified curves `X_H` (§10.1).** [`X_H`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/Compactified/DiamondQuotient.html#TauCeti.AlgebraicGeometry.xOneQuotient) is the normalisation of `ℙ¹_j` in `Y_H`. It is finite over `ℙ¹_j` and [proper over `ℤ[1/N]`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/Compactified/DiamondQuotient.html#TauCeti.AlgebraicGeometry.isProper_xOneQuotientToBase_away), and `Y_H` is the complement of its fibre at infinity. It commutes with smooth base change, and its two ends are `X₁(N)` and `X₀(N)`.
- **Coarse moduli schemes (KM 8.1.1, 8.1.5, 8.1.6).** [Coarse moduli data exist](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/CoarseModuli/Glue.html#TauCeti.AlgebraicGeometry.ModuliProblem.exists_coarseModuliData), and [`M(𝒫)/H ≅ M(𝒫/H)`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/CoarseModuli/KatzMazurQuotient.html#TauCeti.AlgebraicGeometry.ModuliProblem.KatzMazurQuotientData.coarseQuotientIso). Formation commutes with base change in three cases: for representable problems, [along flat maps](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/CoarseModuli/BaseChange.html#TauCeti.AlgebraicGeometry.CoarseModuliData.isPullback_baseChangeMap_of_flat), and where `6` is invertible.
- **The coarse `j`-line (KM 8.2.1).** The coarse moduli scheme of `[Γ(1)]` [is `Spec ℤ[j]`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/CoarseModuli/JLine.html#TauCeti.AlgebraicGeometry.ModuliProblem.exists_coarseModuliData_gamma_one), and over every ring it is the affine line.
- **Katz–Mazur Theorem 4.7.0.** Rigid moduli problems that are relatively representable and affine [are representable](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/Rigidifier/Representability.html#TauCeti.AlgebraicGeometry.ModuliProblem.IsRigid.exists_isAffineHom_representableBy). Where `N` is invertible this gives the fine curves:
  - `Y₁(N)` for `N ≥ 4`;
  - `Y_μ(N)` for `N ≥ 4`;
  - `Y_full(N)` for `N ≥ 3`.

### Notable definitions and infrastructure

- **Katz–Mazur quotients (KM 7.1.3).** [They exist](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/KatzMazurQuotient/Affine.html#TauCeti.AlgebraicGeometry.ModuliProblem.KatzMazurQuotientData.exists_of_hasProperty_affine) for every finite group acting on an affine, relatively representable problem. They come with:
  - their universal property;
  - finite projections in the finite-type case;
  - torsor structure for free actions.

  These quotients feed every coarse construction in Layers 6 and 10.
- **Pole sheaves and the Weierstrass presentation over any base.** For every `n > 0`, [`π_*𝒪_E(n[0])` is locally free of rank `n`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Scheme/Geom/PoleSheaf.html#TauCeti.AlgebraicGeometry.EllipticCurveGeom.isVectorBundleOfRank_pushforward_poleSheaf), and its formation commutes with base change. Smooth proper genus-one curves with a section [have pointed Weierstrass atlases](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/Genus/One/Presentation.html#TauCeti.AlgebraicGeometry.nonempty_pointedWeierstrassAtlas_of_forall_genus_eq_one).

### Roadmap coverage

**Layers 0–9 are partial.**

- Layer 0: properness of the Hopf-ideal locus, Cartier duality and §0.10 hold only over affine bases. Dual charts for gluing the Cartier dual exist; a global dual does not.
- Layer 1: §1.3's pole-sheaf and presentation theorems hold over any base. The positive-degree direct-image theorem and §1.5 were not found in the index.
- Layer 2: Picard duality, §2.5 over a base and §2.6 are missing.
- Layers 3–5: missing are §3.4, the cyclic-locus identification of `[Γ₀(N)]`, balanced `[Γ₁(N)]`, §5.1a's equivalences, §5.2's determinant map and §5.3.
- Layer 6: done are §6.5, KM 7.1.3, KM 8.1.1, KM 8.1.5, cases 1–3 of KM 8.1.6, items 1, 3, 4 and 7 of §6.2, and `Y_H` in §6.4. Missing are normality (KM 8.1.2), Remark 7.1.4, case 4 of KM 8.1.6, items 2, 5, 6 and 8 of §6.2, and coarse base change away from the level.
- Layer 7 has `E[p^∞]`, Frobenius and Verschiebung, the supersingular bound, PD-2 and PD-4. PD-5, PD-6(b), §7.2, §7.4 and §7.5 are missing.
- Layers 8–9 have KM 5.3.4, KM 7.5.2–7.5.3, Reg. 4A for `[Γ(N)]` and `[Γ₁(N)]`, generator-scheme finiteness and the good-level rank of `[Γ₀(N)]`. Missing are `[N-Isog]`, cyclicity and the integral `[Γ₀(N)]`.

**Layer 10 is partial.** §10.1 is done, for every `N ≥ 4` and every `H ≤ (ℤ/Nℤ)ˣ`; that is more than the prime-level class the layer requires. §§10.2–10.5 have not begun.

## The frontier

- **Cusps of `X_H` (§10.2).** `Cusps_H`, its rank, its reduced étale model and the cusp sections of `X₀(N)` have not begun. They block §10.5's smoothness of `X_H`, and with it §§10.3–10.4.
- **Coarse base change away from the level (§6.4).** This means `M(𝒫⊗R') ≅ M(𝒫)⊗R'` for `𝒫 = [Γ(N)]/H` over `ℤ[1/N]`. It needs Remark 7.1.4, which is not in the index. Case 4 of KM 8.1.6 is missing as well.
- **Normality (§6.1 item 5, KM 8.1.2).** Normality of neither `𝒫/H` nor `M(𝒫)` is stated.
- **Ampleness of `𝒪_E(3[0])` (§1.5).** The pole sheaves and presentation now hold over any base. What remains is relative ampleness and elliptic descent.
- **Balanced `[Γ₁(N)]` and the dualities.** Balanced `[Γ₁(N)]` is still undefined, which blocks §4.4 and items 2, 5 and 6 of §6.2. Picard duality, Cartier–Nishi duality and the Weil pairing over a base block §§5.1a–5.2.
