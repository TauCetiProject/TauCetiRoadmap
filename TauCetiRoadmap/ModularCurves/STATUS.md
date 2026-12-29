<!--tauceti-status:v1 {"roadmap":"ModularCurves","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189","ts":"2026-12-28T18:21:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"properness of the Hopf-ideal locus and Cartier duality over non-affine bases; 0.10 over non-affine bases","state":"partial"},{"id":"Layer 1","remaining":"1.3 presentation and pole sheaves over a general base (only local / Noetherian affine now); 1.5 relative ampleness of O(3[0])","state":"partial"},{"id":"Layer 2","remaining":"Picard duality in 2.4; 2.5 Cartier-Nishi duality and Weil pairing over a base; 2.6","state":"partial"},{"id":"Layer 3","remaining":"3.4 Weierstrass presentation of the moduli groupoid; Gamma0(N) carrier identified with the cyclic locus of 0.7","state":"partial"},{"id":"Layer 4","remaining":"balanced Gamma1(N), its comparison and relative representability","state":"partial"},{"id":"Layer 5","remaining":"5.1a quotient-isogeny equivalence and diamond comparison; det_N and fixed-pairing fibres in 5.2; 5.3","state":"partial"},{"id":"Layer 6","remaining":"general affine quotients, Remark 7.1.4; 6.2 items 2, 5, 6, 8; KM 8.1.2, 8.1.6; 6.4 applications (Y_H, coarse base change away from the level)","state":"partial"},{"id":"Layer 7","remaining":"PD-5 and PD-6(b); 7.2, 7.4, 7.5","state":"partial"},{"id":"Layer 8","remaining":"everything beyond KM 5.3.4, Reg. 4A for Gamma(N) and Gamma1(N), and KM 7.5.2-7.5.3","state":"partial"},{"id":"Layer 9","remaining":"[N-Isog], the cyclicity theorem and integral [Gamma0(N)]; only generator-scheme finiteness and the good-level rank are in","state":"partial"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"87856e9d7cbbb6a498046cbc56e250b274a243aef1d5f0771d09507a9bddbd94","roadmap":"ModularCurves","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189"}-->
# Status: ModularCurves

This file documents the status of the ModularCurves roadmap up until `1473730` (2026-12-28T18:21:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** These are proved:

- KM 4.7.0: rigid problems are representable.
- KM 8.1.1: coarse moduli schemes exist.
- KM 8.2.1: the coarse `j`-line, over `ℤ` and over any ring.
- The smoothness of finite quotients of curves.

Where `N` is invertible there are fine curves `Y₁(N)`, `Y_μ(N)` and `Y_full(N)`. Layers 0–9 are partial; missing are the dualities over a base, balanced `[Γ₁(N)]`, normality and base change of coarse schemes, and most of the deformation theory at a prime. Layer 10 has not begun.

### Named results

- **The coarse `j`-line (KM 8.2.1).** The coarse moduli scheme of `[Γ(1)]` [is `Spec ℤ[j]`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/CoarseModuli/JLine.html#TauCeti.AlgebraicGeometry.ModuliProblem.exists_coarseModuliData_gamma_one), with the `j`-invariant as classifying map. Over every ring `R` it [is the affine line over `R`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/CoarseModuli/JLine.html#TauCeti.AlgebraicGeometry.ModuliProblem.exists_coarseModuliData_gamma_one_of_ring).
- **Smoothness of finite quotients of curves (KM, Notes Added in Proof).** For a finite group acting on a smooth affine relative curve over a locally Noetherian base with regular local rings, [the quotient is a smooth relative curve](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Quotient/FiniteGroup/Glued/Smooth.html#TauCeti.AlgebraicGeometry.smoothOfRelativeDimension_one_of_isCategoricalQuotient), and no invertibility of the group order is needed.
- **Katz–Mazur Theorem 4.7.0.** A moduli problem on `Ell/B` that is relatively representable, affine and rigid [is representable](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/Rigidifier/Representability.html#TauCeti.AlgebraicGeometry.ModuliProblem.IsRigid.exists_isAffineHom_representableBy) by an elliptic curve over a scheme affine over `B`.
- **Coarse moduli schemes (KM 8.1.1, 8.1.5, 8.2.2).** [Coarse moduli data exist](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/CoarseModuli/Glue.html#TauCeti.AlgebraicGeometry.ModuliProblem.exists_coarseModuliData). For a finite group acting on an affine problem they satisfy [`M(𝒫)/H ≅ M(𝒫/H)`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/CoarseModuli/KatzMazurQuotient.html#TauCeti.AlgebraicGeometry.ModuliProblem.KatzMazurQuotientData.coarseQuotientIso), and they are [finite over the `j`-line](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/CoarseModuli/FiniteOverJLine.html#TauCeti.AlgebraicGeometry.CoarseModuliData.isFinite_toJLine).
- **The fine curves.** Let `N` be invertible. For `N ≥ 4`, `[Γ₁(N)]` is [represented](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/YOne/Basic.html#TauCeti.AlgebraicGeometry.ModuliProblem.gammaOneNaiveRepresentableBy) by `Y₁(N)`, and multiplicative level by [`Y_μ(N)`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/YMu.html#TauCeti.AlgebraicGeometry.ModuliProblem.exists_representableBy_multiplicativeLevel). For `N ≥ 3`, naive full level is [represented](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/YFull.html#TauCeti.AlgebraicGeometry.ModuliProblem.exists_representableBy_gammaNaive) by `Y_full(N)`. All three curves are affine and smooth of relative dimension one.

### Notable definitions and infrastructure

- **Katz–Mazur quotients.** There are quotients by [free actions](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/KatzMazurQuotient/Free.html#TauCeti.AlgebraicGeometry.ModuliProblem.katzMazurQuotientDataOfFree), which give `[Γ(N)]/H` for every `H ≤ GL₂(ℤ/Nℤ)`. A finite étale problem also has an [fppf quotient by any finite group](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/KatzMazurQuotient/FiniteEtale.html#TauCeti.AlgebraicGeometry.ModuliProblem.RelRepData.fppfQuotient).
- **Noether's finiteness theorem for schemes.** For a finite group acting on a scheme locally of finite type over a locally Noetherian base, [the quotient is again locally of finite type](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Quotient/FiniteGroup/Glued/OverBase.html#TauCeti.InvariantQuotient.locallyOfFiniteType_desc).

### Roadmap coverage

**Layers 0–2 are partial.**

- Layer 0: the Hopf-ideal locus and its universal subgroup commute with arbitrary base change. Its properness, Cartier duality and §0.10 are proved only over affine bases.
- Layer 1: the presentation theorem of §1.3 holds over Noetherian local rings, and its pole-sheaf theorems over Noetherian affine bases. The presentation over a general base and the ampleness of `𝒪_E(3[0])` (§1.5) are missing.
- Layer 2: Picard duality, §2.5 over a base and §2.6 are missing.

**Layers 3–5 are partial.** Missing are:

- §3.4, and the identification of the `[Γ₀(N)]` carrier with the cyclic locus of §0.7;
- balanced `[Γ₁(N)]`;
- in Layer 5, the quotient-isogeny equivalence and diamond comparison of §5.1a, the determinant map of §5.2, and §5.3.

**Layer 6 is partial.**

- Done: §6.5 in full, including KM 8.2.2; KM 8.1.1 and 8.1.5; items 1, 3, 4 and 7 of §6.2; and §6.4's quotient-smoothness theorem.
- Missing: quotients of general affine problems, Remark 7.1.4, items 2, 5, 6 and 8 of §6.2, KM 8.1.2 and 8.1.6, and §6.4's two applications (`Y_H` and coarse base change away from the level).

**Layer 7 is partial.** It has:

- `E[p^∞]`, Frobenius and Verschiebung;
- the supersingular bound;
- the connected–étale sequence (PD-2);
- PD-4, which says that on a supersingular curve the finite subgroups of order `pⁿ` are the Frobenius kernels.

PD-5, PD-6(b), §7.2, §7.4 and §7.5 are missing.

**Layers 8–9 are partial.** They have:

- KM 5.3.4 and KM 7.5.2–7.5.3;
- Reg. 4A for `[Γ(N)]` and `[Γ₁(N)]`;
- finiteness of generator schemes over affine bases;
- the rank of `[Γ₀(N)]` after inverting `N`.

**Layer 10 is untouched.**

## The frontier

- **The curves `Y_H` (§6.4).** The smoothness theorem is in. It still has to be applied to `Y₁(N)` with its diamond action, and `Y₁(N)/H` identified with `M([Γ₁(N)]/H)` by KM 8.1.5.
- **Coarse base change away from the level (§6.4).** This means `M(𝒫⊗R') ≅ M(𝒫)⊗R'` for `𝒫 = [Γ(N)]/H` over `ℤ[1/N]`. It needs Remark 7.1.4.
- **The rest of KM 8.1.** Normality (KM 8.1.2) and base change of coarse moduli schemes (KM 8.1.6) are not stated.
- **Balanced `[Γ₁(N)]`.** No definition was found. Its absence blocks Layer 4.4 and items 2, 5 and 6 of §6.2.
- **The dualities.** Picard duality, Cartier–Nishi duality and the Weil pairing over a base have not begun. They block `W_N : Y₁(N) ≅ Y_μ(N)` in §5.1a and the determinant map of §5.2.
