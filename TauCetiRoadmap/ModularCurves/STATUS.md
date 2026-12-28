<!--tauceti-status:v1 {"roadmap":"ModularCurves","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5","ts":"2026-12-26T12:17:55Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"projectivity of the Hopf-ideal locus as a stated result; Cartier duality off affine bases; 0.10 over non-affine bases","state":"partial"},{"id":"Layer 1","remaining":"1.3 pole sheaves and the Weierstrass-presentation theorem; 1.5 relative ampleness of O(3[0])","state":"partial"},{"id":"Layer 2","remaining":"2.2 step 8 (E/C as an elliptic curve); Picard duality in 2.4; 2.5 Cartier-Nishi duality and Weil pairing over a base; 2.6","state":"partial"},{"id":"Layer 3","remaining":"3.4 Weierstrass presentation; naive Gamma0(N) carrier identified with cyclic subgroups","state":"partial"},{"id":"Layer 4","remaining":"balanced Gamma1(N) and the Gamma0(N) comparison; relative representability of balanced Gamma1(N)","state":"partial"},{"id":"Layer 5","remaining":"5.1a Y_mu(N) over Z[1/N] and the quotient-isogeny equivalence; det_N and fixed-pairing fibres in 5.2; 5.3","state":"partial"},{"id":"Layer 6","remaining":"non-free quotients and Remark 7.1.4 in 6.1; 6.2 identifications; coarse moduli 6.3-6.5 and the j-line","state":"partial"},{"id":"Layer 7","remaining":"connected-etale sequence (PD-2); PD-4, PD-5 and PD-6(b); 7.2, 7.4, 7.5","state":"partial"},{"id":"Layer 8","remaining":"everything beyond KM 5.3.4 and the invariant-ring lemmas KM 7.5.2-7.5.3","state":"partial"},{"id":"Layer 9","remaining":"everything beyond finiteness of generator schemes over an affine base","state":"partial"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"b9e908fe009731f14426196ba3009bae31843d830d10454b52965fe277c46260","roadmap":"ModularCurves","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5"}-->
# Status: ModularCurves

This file documents the status of the ModularCurves roadmap up until `c7483bb` (2026-12-26T12:17:55Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** KM 4.7.0 is proved, so rigid problems are representable. Two fine curves exist: `Y₁(N)` for `N ≥ 4` and `Y_full(N)` for `N ≥ 3`, each smooth of relative dimension one. Layers 0–9 are all partial. The dualities over a base, coarse moduli and most of the theory at a prime are missing, and Layer 10 has not begun.

### Named results

- **Katz–Mazur Theorem 4.7.0.** A moduli problem on `Ell/B` that is relatively representable, affine and rigid [is representable](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/Rigidifier/Representability.html#TauCeti.AlgebraicGeometry.ModuliProblem.IsRigid.exists_isAffineHom_representableBy) by an elliptic curve over a scheme affine over `B`.
- **The fine curves `Y₁(N)` and `Y_full(N)`.** For `N ≥ 4` invertible on `B`, `[Γ₁(N)]` is [represented](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/YOne/Basic.html#TauCeti.AlgebraicGeometry.ModuliProblem.gammaOneNaiveRepresentableBy) by a smooth relative curve. For `N ≥ 3`, naive full level `N` is [represented](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/YFull.html#TauCeti.AlgebraicGeometry.ModuliProblem.exists_representableBy_gammaNaive) over every base by `Y_full(N)`, which is affine and [smooth of relative dimension one](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/YFull.html#TauCeti.AlgebraicGeometry.EllObj.smoothOfRelativeDimension_one_yFull_structureMap) (KM 4.7.2).
- **Effective descent of elliptic curves.** Along any fpqc cover, an elliptic curve whose descent datum preserves the zero section [descends](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Scheme/Geom/Descent.html#TauCeti.AlgebraicGeometry.EllipticCurveGeom.exists_baseChange_hom_isIso), and the descended curve is unique. The proof descends Weierstrass equations instead of using the cubic polarisation (TauCeti#65284).
- **Katz–Mazur quotients by free actions (KM 7.1.3).** For a finite group acting freely on a relatively representable problem affine over `Ell/B`, the [quotient `𝒫/H`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/KatzMazurQuotient/Free.html#TauCeti.AlgebraicGeometry.ModuliProblem.katzMazurQuotientDataOfFree) is relatively representable and has the universal property. Its projection is an étale `H`-torsor. This gives `[Γ(N)]/H` for every subgroup `H ≤ GL₂(ℤ/Nℤ)`.
- **Multiplication by `n` (KM 2.3.1).** For `n ≠ 0` over any base, `[n]` is [finite](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Scheme/Geom/MulBy/Finite.html#TauCeti.AlgebraicGeometry.EllipticCurveGeom.isFinite_mulBy_left), flat and surjective, of [rank `n²`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Scheme/Geom/MulBy/Rank.html#TauCeti.AlgebraicGeometry.EllipticCurveGeom.finrank_mulBy_left).

### Notable definitions and infrastructure

- **The group law over an arbitrary base.** Every elliptic curve over a scheme is a [commutative group object](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Scheme/Geom/GroupLaw.html#TauCeti.AlgebraicGeometry.EllipticCurveGeom.grpObj).
- **Quotients by finite subgroups.** For a finite locally free subgroup `C ⊆ E` killed by some `n ≠ 0`, the quotient `E/C` is a [smooth proper abelian scheme of relative dimension one](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Scheme/Geom/SubgroupQuotient/AbelianScheme.html#TauCeti.AlgebraicGeometry.EllipticCurveGeom.SubgroupQuotient.toAbelianScheme), and `C` is the kernel of the quotient isogeny.
- **The relative Grassmannian.** For any finite-type quasi-coherent `E`, `G(k, E)` has its universal property and is [projective](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Grassmannian/Relative/Projective.html#AlgebraicGeometry.Scheme.Modules.isProjective_grassmannianToBase) over the base. Its Hopf-ideal locus carries a finite flat [universal subgroup](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Grassmannian/Relative/UniversalSubgroup.html#CategoryTheory.Over.grassmannianUniversalSubgroup) of rank `k`, which is the parameter space that `[N-Isog]` needs.

### Roadmap coverage

**Layer 0 is partial.** It has:

- finite quotients;
- fpqc descent of schemes, torsors and actions;
- spreading out from cofiltered limits;
- Deligne's theorem;
- the projective relative Grassmannian, with the universal subgroup over its Hopf-ideal locus.

The Hopf-ideal locus is not yet stated to be projective in its own right, Cartier duality exists only over affine bases, and §0.10 is open off affine bases.

**Layers 1–2 are partial.** Missing are:

- the pole sheaves and the Weierstrass-presentation theorem;
- the ampleness of `𝒪_E(3[0])`;
- the last step of §2.2, giving `E/C` a Weierstrass atlas;
- Picard duality, §2.5 over a base and §2.6.

**Layers 3–4 are partial.** §3.5 is done with KM 4.7.0. Missing are §3.4, the naive `[Γ₀(N)]` carrier identified with cyclic subgroups, and balanced `[Γ₁(N)]`.

**Layer 5 is partial.**

- Done: §5.1 and the representability half of §5.2.
- Missing: `Y_μ(N)` over `ℤ[1/N]` (it exists only over a base with a primitive root), the determinant map of §5.2, and §5.3.

**Layer 6 is partial.** Free quotients exist. Non-free quotients, §6.2, coarse moduli and the `j`-line are missing.

**Layer 7 is partial.** It has `E[p^∞]`, Frobenius and Verschiebung, and the supersingular bound. The connected–étale sequence, PD-4, PD-5, PD-6(b), §7.2, §7.4 and §7.5 are missing.

**Layers 8–9 are partial.** They have KM 5.3.4, the invariant-ring lemmas KM 7.5.2–7.5.3, and finiteness of generator schemes over affine bases.

**Layer 10 is untouched.**

## The frontier

- **`Y_μ(N)` over `ℤ[1/N]` (§5.1a).** The problem is rigid for `N ≥ 4`, relatively representable and finite wherever `N` is invertible, so KM 4.7.0 now applies to it. Its representability over `ℤ[1/N]` has not yet been stated. The quotient-isogeny equivalence still needs the Weil pairing over a base.
- **The determinant map of §5.2.** `Y_full(N)` exists, but `μ_N^prim`, `det_N` and its fixed-pairing fibres still need to be built, and they wait on the Weil pairing over a base.
- **Non-free Katz–Mazur quotients and §6.2.** Only free actions are handled. The `|H|`-invertible case, the identifications with `[Γ₁(N)]` and `[Γ₀(N)]`, and Remark 7.1.4 remain.
- **`E/C` as an elliptic curve (§2.2, step 8).** This needs the local Weierstrass atlas, which waits on the Weierstrass-presentation theorem of §1.3.
- **The dualities and PD-2.** Picard duality, Cartier–Nishi duality, the Weil pairing over a base and the connected–étale sequence have not begun.
