<!--tauceti-status:v1 {"roadmap":"HodgeClassesForJacquetLanglands","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","remaining":"§1.6 quaternionic exterior space; §1.2 group functors; §§1.7–1.8 as maps of algebraic groups; §1.1 discriminant class","state":"partial"},{"id":"Layer 2","remaining":"§2.1 plane operator L₁; §§2.2–2.8, which wait on §1.6","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"44e985f1fbc7f3f825acbe1226a22acb7854c132ef3e7aa7cfeb9410d1d8945c","roadmap":"HodgeClassesForJacquetLanglands","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: HodgeClassesForJacquetLanglands

This file documents the status of the HodgeClassesForJacquetLanglands roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the Hermitian exterior construction, has its exterior operator, the operator's square and its skew-pairing identities (§§1.3–1.5), all proved in more generality than the roadmap asks. The volume of §1.1 is in place except for the discriminant class. §1.2 and the similitude identity of §1.7 now hold at the level of points. The quaternionic exterior space (§1.6) and the isogeny and isomorphism as maps of algebraic groups (§§1.7–1.8) have not landed. Layer 2 has begun with the quaternionic Hermitian plane (§2.1). Layers 0 and 3–10 have not begun.

### Named results

- **The square of the exterior operator** — for a Hermitian form, applying the exterior operator twice is multiplication by the Hermitian volume (Ichino–Prasanna, Proposition 5.3). It is proved over any integral domain in every even rank: [`LinearMap.IsExteriorStar.comp_self`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/ExteriorStar.html#LinearMap.IsExteriorStar.comp_self).
- **The skew-pairing identities** — for the Gram form twisted by a scalar, `b = i·h`, we have `b(Lx, y) = (−1)^k b(Ly, x)`. For trace-zero `i` we also have `σ(b(Lx, Ly)) = −J·b(x, y)` (Ichino–Prasanna, Lemma 5.4 and Remark 5.5). These are the relations the right quaternionic action needs: [`LinearMap.IsExteriorStar.smul_sesqExteriorPower_apply_comm`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/ExteriorStar.html#LinearMap.IsExteriorStar.smul_sesqExteriorPower_apply_comm) and [`LinearMap.IsExteriorStar.apply_smul_sesqExteriorPower_apply_apply`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/ExteriorStar.html#LinearMap.IsExteriorStar.apply_smul_sesqExteriorPower_apply_apply).
- **Equivariance of the exterior operator under similitudes** — for a similitude `g` with multiplier `ν`, the exterior operator commutes with `⋀²g` up to the factor `ν²/det g`. This is the point-level identity of §1.7 (Ichino–Prasanna, (5.10)): [`LinearMap.IsExteriorStar.map_similitude`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/ExteriorStar.html#LinearMap.IsExteriorStar.map_similitude).
- **The determinant norm identity** — every similitude `(g, ν)` of a form whose volume is not a zero divisor satisfies `σ(det g)·det g = νⁿ`: [`LinearMap.similitudeGroup_apply_det_mul_det`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/Similitude.html#LinearMap.similitudeGroup_apply_det_mul_det).
- **Similitudes of a quaternionic Hermitian plane** — take a quaternion algebra over a field, regarded as a plane over a quadratic subfield, with `c ≠ 0`. Every similitude of its Hermitian form is `x ↦ βxα⁻¹`, with multiplier `Nrd(β)/N(α)` and determinant `Nrd(β)α⁻²`: [`TauCeti.QuaternionAlgebra.planeSimilitude_surjective`](https://taucetiproject.org/docs/TauCeti/Algebra/Quaternion/HermitianPlane.html#TauCeti.QuaternionAlgebra.planeSimilitude_surjective).

### Notable definitions and infrastructure

- **The exterior operator** [`LinearMap.exteriorStar`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/ExteriorStar.html#LinearMap.exteriorStar) — the unique semilinear map between complementary exterior powers that turns the determinant pairing into the wedge pairing ([existence and uniqueness](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/ExteriorStar.html#LinearMap.existsUnique_isExteriorStar)). It is ready to serve as right multiplication by `j` in §1.6.
- **The Hermitian volume** [`LinearMap.sesqVolume`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/Volume.html#LinearMap.sesqVolume) — the parameter `J` of the quaternion algebra of §1.6. It is computed in any basis as a Gram determinant divided by a norm.
- **Exterior powers of similitudes** [`LinearMap.similitudeExteriorPowerHom`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/Similitude.html#LinearMap.similitudeExteriorPowerHom) — the homomorphism `(g, ν) ↦ (⋀ⁿg, νⁿ)` into the similitude group of the exterior Gram form. In even rank at least four, on the locus `det g = ν²`, its kernel on `⋀²` is [exactly the scalars squaring to one](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/Similitude.html#LinearMap.mem_ker_similitudeExteriorPowerHom_two_iff_of_det_eq).

### Roadmap coverage

**Layer 1 is partial.**
- §§1.3–1.5 are done.
- §1.1 is done except for identifying the class of a nonzero volume in `F^×/N(E^×)` with the discriminant class.
- §1.2 has its two identities at the level of points: the norm of the determinant, and the exterior-power similitude. It does not yet have `GU_E(U)`, `GSU_E(U)` or `GU_B(X)°` as `F`-group functors, or their projective quotients.
- §1.7 has its point-level identity and the point-level kernel, but not the isogeny of algebraic groups.
- §1.6 and §1.8 are missing. For §1.8, [Hilbert 90 for a quadratic field](https://taucetiproject.org/docs/TauCeti/Algebra/QuadraticAlgebra/Hilbert90.html#QuadraticAlgebra.exists_star_eq_mul_of_norm_eq_one) is now available.

**Layer 2 is partial.**
- §2.1 is done except for the plane operator `L₁` and its square.
- §§2.2–2.8 have not begun.

**Layers 0 and 3–10 are untouched.** Searches of the index for the Jacquet–Langlands Hodge data, harmonic Schwartz forms, theta classes and the correspondence operator found nothing.

## The frontier

- **The quaternionic exterior space (§1.6)** — make `⋀²U` a free right module of rank three over `E ⊕ Ej` with `x·j = Lx`. Give it the skew-Hermitian form `b(x, y) − J⁻¹ j b(Lx, y)`, and prove that this form is nondegenerate and compatible with rescaling. All inputs are in place.
- **The plane operator of §2.1** — `L₁e₁ = −a₁e₂`, `L₁e₂ = a₂e₁` and `L₁² = −a₁a₂` for an orthogonal plane. The general-degree exterior operator should specialise to this, but the plane statement is absent.
- **The discriminant class (§1.1)** — identify the class of a nonzero Hermitian volume in `F^×/N(E^×)` with the discriminant of the form.
- **The group functors and exceptional maps (§§1.2, 1.7–1.8)** — `GU_E(U)`, `GSU_E(U)` and `GU_B(X)°` as subgroup schemes, the isogeny with kernel `Res_{E/F}μ₂`, and the projective isomorphism. These need §1.6, ReductiveGroups Layers 3 and 6 and RepresentationTheory/SpinRepresentations Layer 6.
- **The two-plane decomposition (§2.2)** — `⋀²U = W ⊕ W₀` for `U = B₁ ⊥ B₂`. It waits on §1.6.
