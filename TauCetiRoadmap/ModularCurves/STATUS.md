<!--tauceti-status:v1 {"roadmap":"ModularCurves","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c","ts":"2026-12-28T10:20:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"properness of the Hopf-ideal locus and Cartier duality over non-affine bases; 0.10 over non-affine bases","state":"partial"},{"id":"Layer 1","remaining":"1.3 presentation and pole sheaves over a general base (only local / Noetherian affine now); 1.5 relative ampleness of O(3[0])","state":"partial"},{"id":"Layer 2","remaining":"Picard duality in 2.4; 2.5 Cartier-Nishi duality and Weil pairing over a base; 2.6","state":"partial"},{"id":"Layer 3","remaining":"3.4 Weierstrass presentation of the moduli groupoid; Gamma0(N) carrier identified with the cyclic locus of 0.7","state":"partial"},{"id":"Layer 4","remaining":"balanced Gamma1(N), its comparison and relative representability","state":"partial"},{"id":"Layer 5","remaining":"5.1a quotient-isogeny equivalence and diamond comparison; det_N and fixed-pairing fibres in 5.2; 5.3","state":"partial"},{"id":"Layer 6","remaining":"general affine quotients, Remark 7.1.4; 6.2 items 2, 5, 6, 8; KM 8.1.2, 8.1.6; 6.4; M([Gamma(1)]) = Spec Z[j]","state":"partial"},{"id":"Layer 7","remaining":"PD-5 and PD-6(b); 7.2, 7.4, 7.5","state":"partial"},{"id":"Layer 8","remaining":"everything beyond KM 5.3.4, Reg. 4A for Gamma(N) and Gamma1(N), and KM 7.5.2-7.5.3","state":"partial"},{"id":"Layer 9","remaining":"[N-Isog], the cyclicity theorem and integral [Gamma0(N)]; only generator-scheme finiteness and the good-level rank are in","state":"partial"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"0ea31ce36bbbe81d9301e0ed060a1ed0c6ce988d8ee150fa164ac636260ab52a","roadmap":"ModularCurves","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c"}-->
# Status: ModularCurves

This file documents the status of the ModularCurves roadmap up until `aa5dd2c` (2026-12-28T10:20:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** KM 4.7.0 (rigid problems are representable) and KM 8.1.1 (coarse moduli schemes exist) are proved, and where `N` is invertible there are smooth affine fine curves `Y₁(N)`, `Y_μ(N)` and `Y_full(N)`. Layers 0–9 are partial: the dualities over a base, the integral `j`-line, balanced `[Γ₁(N)]` and most of the deformation theory at a prime are missing. Layer 10 has not begun.

### Named results

- **Katz–Mazur Theorem 4.7.0.** A moduli problem on `Ell/B` that is relatively representable, affine and rigid [is representable](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/Rigidifier/Representability.html#TauCeti.AlgebraicGeometry.ModuliProblem.IsRigid.exists_isAffineHom_representableBy) by an elliptic curve over a scheme affine over `B`.
- **Coarse moduli schemes (KM 8.1.1, 8.1.5, 8.2.2).** [Coarse moduli data exist](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/CoarseModuli/Glue.html#TauCeti.AlgebraicGeometry.ModuliProblem.exists_coarseModuliData). For a finite group acting on an affine problem they satisfy [`M(𝒫)/H ≅ M(𝒫/H)`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/CoarseModuli/KatzMazurQuotient.html#TauCeti.AlgebraicGeometry.ModuliProblem.KatzMazurQuotientData.coarseQuotientIso), and they are [finite over the `j`-line](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/CoarseModuli/FiniteOverJLine.html#TauCeti.AlgebraicGeometry.CoarseModuliData.isFinite_toJLine).
- **The Weierstrass presentation over a local ring.** Take a smooth proper curve over a Noetherian local ring, with geometrically connected fibres, a section, and genus one on the closed fibre. It [is a projective Weierstrass model](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/Genus/One/LocalModel/Presentation.html#TauCeti.AlgebraicGeometry.exists_iso_projModel_of_isLocalRing_of_genus_eq_one). As a consequence, abelian schemes of relative dimension one [are elliptic curves over any base](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianScheme/DimensionOne.html#TauCeti.AlgebraicGeometry.AbelianScheme.nonempty_pointedWeierstrassAtlas_of_relativeDimension_eq_one).
- **The fine curves.** For `N ≥ 4` invertible, `[Γ₁(N)]` is [represented](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/YOne/Basic.html#TauCeti.AlgebraicGeometry.ModuliProblem.gammaOneNaiveRepresentableBy) by `Y₁(N)` and multiplicative level by [`Y_μ(N)`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/YMu.html#TauCeti.AlgebraicGeometry.ModuliProblem.exists_representableBy_multiplicativeLevel). For `N ≥ 3`, naive full level is [represented](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/YFull.html#TauCeti.AlgebraicGeometry.ModuliProblem.exists_representableBy_gammaNaive) by `Y_full(N)` (KM 4.7.2). All three are affine and smooth of relative dimension one.
- **The standard quotients (KM 7.4.2).** Wherever `N` is invertible, `[Γ₀(N)]` is [the fppf quotient of `[Γ₁(N)]` by the diamond operators](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/Gamma/Zero/Representability.html#TauCeti.AlgebraicGeometry.ModuliProblem.isFppfQuotient_gammaOneToGammaZero), and it, `[Γ(d)]` and `[Γ₁(N)]` are quotients of `[Γ(N)]` by matrix groups.

### Notable definitions and infrastructure

- **Katz–Mazur quotients.** There are quotients by [free actions](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/KatzMazurQuotient/Free.html#TauCeti.AlgebraicGeometry.ModuliProblem.katzMazurQuotientDataOfFree) (KM 7.1.3), which give `[Γ(N)]/H` for every `H ≤ GL₂(ℤ/Nℤ)`. A finite étale problem also has an [fppf quotient by any finite group](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/KatzMazurQuotient/FiniteEtale.html#TauCeti.AlgebraicGeometry.ModuliProblem.RelRepData.fppfQuotient).
- **Quotients `E/C`.** For a finite locally free subgroup `C` killed by some `n ≠ 0`, the quotient [has a pointed Weierstrass atlas](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Scheme/Geom/SubgroupQuotient/EllipticCurve.html#TauCeti.AlgebraicGeometry.EllipticCurveGeom.SubgroupQuotient.nonempty_pointedWeierstrassAtlas), so it is an elliptic curve.
- **Effective descent of elliptic curves.** Elliptic curves [descend along fpqc covers](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Scheme/Geom/Descent.html#TauCeti.AlgebraicGeometry.EllipticCurveGeom.exists_baseChange_hom_isIso) when the descent datum preserves the zero section.

### Roadmap coverage

**Layers 0–2 are partial.**

- Layer 0: the Hopf-ideal locus commutes with arbitrary base change, but its properness and Cartier duality are proved only over affine bases, and so is §0.10.
- Layer 1: §1.3's pole-sheaf theorems hold over Noetherian affine bases, and the presentation theorem over Noetherian local rings. The Zariski-local presentation over a general base and the ampleness of `𝒪_E(3[0])` (§1.5) are missing.
- Layer 2: §2.2 now includes step 8. Picard duality, §2.5 over a base and §2.6 are missing.

**Layers 3–5 are partial.** Missing are §3.4, the identification of the `[Γ₀(N)]` carrier with the cyclic locus of §0.7, and balanced `[Γ₁(N)]`. Layer 5 also lacks the quotient-isogeny equivalence and diamond comparison of §5.1a, the determinant map of §5.2, and §5.3.

**Layer 6 is partial.**

- Done: KM 8.1.1, 8.1.5 and 8.2.2; items 1, 3, 4 and 7 of §6.2; and a Legendre-side [universal property of the `j`-line](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/Legendre/Coarse.html#TauCeti.AlgebraicGeometry.EllObj.existsUnique_toJLine_desc).
- Missing: quotients of general affine problems, Remark 7.1.4, items 2, 5, 6 and 8 of §6.2, KM 8.1.2 and 8.1.6, §6.4, and `M([Γ(1)]) = Spec ℤ[j]`.

**Layer 7 is partial.** It has `E[p^∞]`, Frobenius and Verschiebung, the supersingular bound, and the connected–étale sequence (PD-2). It now also has PD-4: on a supersingular curve over a field, [the finite subgroups of order `pⁿ` are the Frobenius kernels](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Scheme/Geom/Supersingular/FrobeniusKernel.html#TauCeti.AlgebraicGeometry.EllipticCurveGeom.IsSupersingular.exists_grpObj_isMonHom_and_isFinite_and_finrank_eq_iff). PD-5, PD-6(b), §7.2, §7.4 and §7.5 are missing.

**Layers 8–9 are partial.** They have KM 5.3.4, KM 7.5.2–7.5.3, Reg. 4A for `[Γ(N)]` and `[Γ₁(N)]` (one structure when `E[N]` is connected), finiteness of generator schemes over affine bases, and the rank of `[Γ₀(N)]` after inverting `N`.

**Layer 10 is untouched.**

## The frontier

- **The rest of KM 8.1.** Normality (KM 8.1.2) and base change of coarse moduli schemes (KM 8.1.6) are not stated.
- **The Weierstrass presentation over any base.** The local-ring theorem is in. §1.3 and §3.4 need it Zariski-locally over a general base. The ampleness of `𝒪_E(3[0])` (§1.5) has not begun.
- **The integral `j`-line (§6.5).** The `GL₂(𝔽₃)` comparison and the gluing that give `M([Γ(1)]) = Spec ℤ[j]` are still needed.
- **Balanced `[Γ₁(N)]`.** No definition was found, and its absence blocks Layer 4.4 and items 2, 5 and 6 of §6.2.
- **The dualities.** Picard duality, Cartier–Nishi duality and the Weil pairing over a base have not begun. They block `W_N : Y₁(N) ≅ Y_μ(N)` in §5.1a and the determinant map of §5.2.
