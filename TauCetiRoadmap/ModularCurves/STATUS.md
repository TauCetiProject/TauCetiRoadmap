<!--tauceti-status:v1 {"roadmap":"ModularCurves","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2","ts":"2026-12-27T11:34:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"properness/projectivity of the Hopf-ideal locus over non-affine bases; Cartier duality off affine bases; 0.10 over non-affine bases","state":"partial"},{"id":"Layer 1","remaining":"1.3 pole sheaves and the Weierstrass-presentation theorem; 1.5 relative ampleness of O(3[0])","state":"partial"},{"id":"Layer 2","remaining":"2.2 step 8 (E/C as an elliptic curve); Picard duality in 2.4; 2.5 Cartier-Nishi duality and Weil pairing over a base; 2.6","state":"partial"},{"id":"Layer 3","remaining":"3.4 Weierstrass presentation; Gamma0(N) carrier identified with the cyclic locus of the 0.7 parameter space","state":"partial"},{"id":"Layer 4","remaining":"balanced Gamma1(N), its comparison and relative representability","state":"partial"},{"id":"Layer 5","remaining":"5.1a quotient-isogeny equivalence and diamond comparison; det_N and fixed-pairing fibres in 5.2; 5.3","state":"partial"},{"id":"Layer 6","remaining":"general affine quotients and Remark 7.1.4; rest of 6.2; KM 8.1.2, 8.1.5-8.1.6; 6.4; integral j-line M([Gamma(1)]) = Spec Z[j]","state":"partial"},{"id":"Layer 7","remaining":"PD-4, PD-5 and PD-6(b); 7.2, 7.4, 7.5","state":"partial"},{"id":"Layer 8","remaining":"everything beyond KM 5.3.4 and the invariant-ring lemmas KM 7.5.2-7.5.3","state":"partial"},{"id":"Layer 9","remaining":"[N-Isog], the cyclicity theorem and integral [Gamma0(N)]; only generator-scheme finiteness and the good-level rank are in","state":"partial"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"b9e908fe009731f14426196ba3009bae31843d830d10454b52965fe277c46260","roadmap":"ModularCurves","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2"}-->
# Status: ModularCurves

This file documents the status of the ModularCurves roadmap up until `28c6021` (2026-12-27T11:34:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two Katz–Mazur theorems are proved: KM 4.7.0, so rigid problems are representable, and KM 8.1.1, so coarse moduli schemes exist. Where `N` is invertible there are three smooth affine fine curves, `Y₁(N)` and `Y_μ(N)` for `N ≥ 4` and `Y_full(N)` for `N ≥ 3`, and `[Γ₀(N)]` is a finite étale quotient of `[Γ₁(N)]`. Layers 0–9 are partial; the dualities over a base, the integral `j`-line and most of the theory at a prime are missing. Layer 10 has not begun.

### Named results

- **Katz–Mazur Theorem 4.7.0.** A moduli problem on `Ell/B` that is relatively representable, affine and rigid [is representable](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/Rigidifier/Representability.html#TauCeti.AlgebraicGeometry.ModuliProblem.IsRigid.exists_isAffineHom_representableBy) by an elliptic curve over a scheme affine over `B`.
- **Existence of coarse moduli schemes (KM 8.1.1).** [Coarse moduli data exist](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/CoarseModuli/Glue.html#TauCeti.AlgebraicGeometry.ModuliProblem.exists_coarseModuliData). Locally they are [quotients of rigidified moduli schemes](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/CoarseModuli/Quotient.html#TauCeti.AlgebraicGeometry.ModuliProblem.isCoarseAtlas_projection) by a finite group, glued Zariski-locally.
- **The fine curves.** For `N ≥ 4` invertible, `[Γ₁(N)]` is [represented](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/YOne/Basic.html#TauCeti.AlgebraicGeometry.ModuliProblem.gammaOneNaiveRepresentableBy) by a [smooth relative curve](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/YOne/Smooth.html#TauCeti.AlgebraicGeometry.EllObj.smoothOfRelativeDimension_one_yOne_structureMap) `Y₁(N)`. Multiplicative level `N` is [represented over any such base](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/YMu.html#TauCeti.AlgebraicGeometry.ModuliProblem.exists_representableBy_multiplicativeLevel) by `Y_μ(N)`. For `N ≥ 3`, naive full level `N` is [represented](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/YFull.html#TauCeti.AlgebraicGeometry.ModuliProblem.exists_representableBy_gammaNaive) by `Y_full(N)` (KM 4.7.2). All three are affine and smooth of relative dimension one.
- **`[Γ₀(N)] = [Γ₁(N)]/(ℤ/Nℤ)ˣ` (KM 7.4.2).** Wherever `N` is invertible, forgetting the generator [exhibits `[Γ₀(N)]` as the fppf quotient](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/Gamma/Zero/Representability.html#TauCeti.AlgebraicGeometry.ModuliProblem.isFppfQuotient_gammaOneToGammaZero) by the diamond operators. `[Γ₀(N)]` is then finite étale of [rank `ψ(N)`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/Gamma/Zero/Representability.html#TauCeti.AlgebraicGeometry.ModuliProblem.finrank_gammaZero_rep_hom).
- **Effective descent of elliptic curves.** Along any fpqc cover, an elliptic curve whose descent datum preserves the zero section [descends](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Scheme/Geom/Descent.html#TauCeti.AlgebraicGeometry.EllipticCurveGeom.exists_baseChange_hom_isIso), and the descended curve is unique.

### Notable definitions and infrastructure

- **Katz–Mazur quotients.** There are quotients by [free actions](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/KatzMazurQuotient/Free.html#TauCeti.AlgebraicGeometry.ModuliProblem.katzMazurQuotientDataOfFree) (KM 7.1.3), which give `[Γ(N)]/H` for every `H ≤ GL₂(ℤ/Nℤ)`. A finite étale problem also has an [fppf quotient by any finite group](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/KatzMazurQuotient/FiniteEtale.html#TauCeti.AlgebraicGeometry.ModuliProblem.RelRepData.fppfQuotient).
- **Quotients by finite subgroups.** For a finite locally free `C ⊆ E` killed by some `n ≠ 0`, `E/C` is a [smooth proper abelian scheme of relative dimension one](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Scheme/Geom/SubgroupQuotient/AbelianScheme.html#TauCeti.AlgebraicGeometry.EllipticCurveGeom.SubgroupQuotient.toAbelianScheme) with kernel `C`.
- **The relative Grassmannian.** `G(k, E)` is [projective](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Grassmannian/Relative/Projective.html#AlgebraicGeometry.Scheme.Modules.isProjective_grassmannianToBase), satisfies the [duality `G(k, E) ≅ G(l, E^∨)`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Grassmannian/Relative/Dual.html#TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.grassmannianDualIso), and its Hopf-ideal locus carries a [universal subgroup](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Grassmannian/Relative/UniversalSubgroup.html#CategoryTheory.Over.grassmannianUniversalSubgroup).

### Roadmap coverage

**Layers 0–2 are partial.**

- Layer 0: the Hopf-ideal locus is proper, Cartier duality exists and §0.10 holds only over affine bases.
- Layer 1: pole sheaves, Weierstrass presentation and ampleness of `𝒪_E(3[0])` are missing.
- Layer 2: step 8 of §2.2, Picard duality, §2.5 over a base and §2.6 are missing.

**Layers 3–4 are partial.** §3.5 is done, and naive `[Γ₀(N)]` is relatively representable and étale over `Ell/ℤ[1/N]`. Drinfeld and naive `[Γ(N)]` [agree where `N` is invertible](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/Comparison.html#TauCeti.AlgebraicGeometry.ModuliProblem.gammaIsoGammaNaive). Missing are §3.4, the identification of the `[Γ₀(N)]` carrier with the cyclic locus of §0.7, and balanced `[Γ₁(N)]`.

**Layer 5 is partial.** Item 1 of §5.1a is done. Missing are the quotient-isogeny equivalence and the diamond comparison of §5.1a, the determinant map of §5.2, and §5.3.

**Layer 6 is partial.**

- Done: free and finite étale quotients, item 7 of §6.2, and KM 8.1.1.
- Missing: quotients of general affine problems, Remark 7.1.4, the rest of §6.2, KM 8.1.2 and 8.1.5–8.1.6, and §6.4.
- §6.5: a [universal property of the `j`-line](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/Legendre/Coarse.html#TauCeti.AlgebraicGeometry.EllObj.existsUnique_toJLine_desc), proved through the Legendre family, and the tetrahedral group `≅ A₄` are in. The integral statement `M([Γ(1)]) = Spec ℤ[j]` is not.

**Layer 7 is partial.**

- Done: `E[p^∞]`, Frobenius and Verschiebung, the supersingular bound, and PD-2: the connected–étale sequence with its [comparison with the pinned supersingularity](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Scheme/Geom/Supersingular.html#WeierstrassCurve.isSupersingular_toEllipticCurveGeom_iff). No splitting over a perfect field was found.
- Missing: PD-4, PD-5, PD-6(b), §7.2, §7.4 and §7.5.

**Layers 8–9 are partial.** They have KM 5.3.4, KM 7.5.2–7.5.3, finiteness of generator schemes over affine bases, and the rank and étaleness of `[Γ₀(N)]` after inverting `N`.

**Layer 10 is untouched.**

## The frontier

- **The rest of KM 8.1.** KM 8.1.2 (normality), KM 8.1.5 (`M(𝒫)/H ≅ M(𝒫/H)`) and KM 8.1.6 (base change) are not stated.
- **The integral `j`-line (§6.5).** The Legendre-side universal property and the identification of the level-three substitutions with `A₄` are in. Still needed: the `GL₂(𝔽₃)` comparison and the gluing that give `M([Γ(1)]) = Spec ℤ[j]`.
- **`W_N : Y₁(N) ≅ Y_μ(N)` (§5.1a).** Both curves now exist over `ℤ[1/N]`. The quotient-isogeny equivalence waits on the Weil pairing over a base.
- **General Katz–Mazur quotients and the rest of §6.2.** Quotients of affine problems, the `|H|`-invertible comparison and items 1–6 and 8 of §6.2 remain.
- **The dualities.** Picard duality, Cartier–Nishi duality and the Weil pairing over a base have not begun. They block §5.2's determinant map.
