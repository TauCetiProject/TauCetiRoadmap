<!--tauceti-status:v1 {"roadmap":"FaltingsFinitenessAndIsogenyTheoremsPartII","to_sha":"faa3720d842aacee29abc9b1d9d9d9ac8f365267","ts":"2026-12-25T09:01:30Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Rosati length and discriminant; needs polarizations and Rosati involutions on abelian varieties (AbelianSchemesAndArithmeticModuli §A5–A6)","state":"untouched"},{"id":"Layer 2","remaining":"the Masser–Wüstholz period theorem by Bost's method and the polarized endomorphism and isogeny estimates","state":"untouched"},{"id":"Layer 3","remaining":"§3.6 for polarized isotypic abelian varieties: specialize the proved trace-form comparison to the Rosati involution","state":"partial"},{"id":"Layer 4","remaining":"Hom cross-discriminant (§4.1), the A×B case of §4.2, and §4.3–§4.7","state":"partial"},{"id":"Layer 5","remaining":"quantitative simple factorization and the rational, relative and geometric isogeny estimates","state":"untouched"},{"id":"Layer 6","remaining":"elliptic j-height isogeny bound from the imported quadratic estimate and h_F ≤ h(j)/12 + 3","state":"untouched"},{"id":"Layer 7","remaining":"integral image algebra through the uniform integral Tate bound over number fields","state":"untouched"},{"id":"Layer 8","remaining":"specialization to finitely generated fields and the supported-image Tate bound","state":"untouched"}],"readme_sha":"030748e3c986b30538a3b78f1ac046bd996929a859880960e7fc2677887a18ef","roadmap":"FaltingsFinitenessAndIsogenyTheoremsPartII","to_sha":"faa3720d842aacee29abc9b1d9d9d9ac8f365267"}-->
# Status: FaltingsFinitenessAndIsogenyTheoremsPartII

This file documents the status of the FaltingsFinitenessAndIsogenyTheoremsPartII roadmap up until `faa3720` (2026-12-25T09:01:30Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The order theory of Layer 3 is done through the Masser–Wüstholz class-index bound, and the algebraic half of the isotypic trace comparison (§3.6) is in place. Layer 4 has begun with the discriminant of the endomorphism ring of a power. The six layers that need polarizations, heights or isogeny estimates on abelian varieties have not begun.

### Named results

- **The Masser–Wüstholz class-index bound** — for a full order O in a finite-dimensional division algebra over ℚ, the class index in rank e is at most ⌊√|disc O|⌋^e, hence at most |disc O|^(e/2), with no finiteness assumed ([`TauCeti.IntegralOrder.IsOrder.classIndex_le_floor_sqrt_pow`](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/ClassIndex/Bound.html#TauCeti.IntegralOrder.IsOrder.classIndex_le_floor_sqrt_pow)).
- **The Masser–Wüstholz norm-body bound** — the normalized norm-body volume of a finite-dimensional rational division algebra D is at least 2^dim D. This is what removes p(D) from the rank-one Minkowski estimate ([`TauCeti.two_pow_finrank_le_regularNormBodyInvariant`](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/NormBody/LowerBound.html#TauCeti.two_pow_finrank_le_regularNormBodyInvariant)).
- **Trace proportionality over a simple algebra** — for every module M over a simple k-algebra A, dim A · tr(a | M) = dim M · tr(L_a). This is the ratio m/(2g) of §3.6 ([`IsSimpleRing.finrank_nsmul_trace_lsmul_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/Semisimple/Trace/Isotypic.html#IsSimpleRing.finrank_nsmul_trace_lsmul_eq)).
- **The discriminant of a matrix algebra** — the matrix units over a family b of m elements of S have regular discriminant (−1)^(C(N,2)·m) N^(N²m) disc(b)^(N²) in M_N(S) ([`Algebra.regularDiscr_matrix`](https://taucetiproject.org/docs/TauCeti/RingTheory/Discriminant/Matrix.html#Algebra.regularDiscr_matrix)).
- **The index formula for regular discriminants** — if O′ ⊆ O are subrings with ℤ-bases of the same size, then disc(O′) = [O : O′]² · disc(O) ([`Subring.regularDiscr_eq_relIndex_sq_mul`](https://taucetiproject.org/docs/TauCeti/RingTheory/Discriminant/Regular.html#Subring.regularDiscr_eq_relIndex_sq_mul)).

### Notable definitions and infrastructure

- **The regular discriminant** ([`Algebra.regularDiscr`](https://taucetiproject.org/docs/TauCeti/RingTheory/Discriminant/Regular.html#Algebra.regularDiscr)) is the Gram determinant of the trace of left multiplication on the whole algebra, commutative or not. It is nonzero for orders in semisimple algebras and invariant under ring isomorphism, and an order and its opposite share it, which gives the right-module bounds.
- **The class index** ([`Subalgebra.classIndex`](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/ClassIndex/Basic.html#Subalgebra.classIndex)) takes values in the extended naturals, so its finiteness is proved, not assumed.
- **Endomorphisms of a power as matrices** ([`TauCeti.AlgebraicGeometry.AbelianVariety.endPiRingEquivMatrix`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/End/Matrix.html#TauCeti.AlgebraicGeometry.AbelianVariety.endPiRingEquivMatrix)) identify End(A^N) with M_N(End A). Through this, the matrix formula becomes the [discriminant of End(A^N)](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/End/Discriminant.html#TauCeti.AlgebraicGeometry.AbelianVariety.regularDiscr_end_pi).

### Roadmap coverage

Layer 3 is partial.

- **§3.1–§3.5 are done.** The [lattice form](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/ClassIndex/Bound.html#TauCeti.IntegralOrder.IsOrder.exists_injective_index_le_rpow) of the class-index bound is `class_index_bound`, and the right-module bound is also proved. There are two departures from the README. §3.4 is proved over the reals through positive involutions, not through cyclic presentations. The complex-place volume normalization of §3.3 is not stated separately.
- **§3.6 has its algebraic core.** This is trace proportionality, plus a comparison of the involution-twisted trace-form determinant with the discriminant, also [on orders](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralOrder/Discriminant.html#TauCeti.IntegralOrder.IsOrder.card_pow_mul_abs_det_trace_lsmul_mul). The statement for a polarized isotypic abelian variety is missing.

Layer 4 is partial. §4.2 is proved for powers: its N = 2 case is the first formula. A [Peirce block formula](https://taucetiproject.org/docs/TauCeti/RingTheory/Discriminant/Peirce.html#Algebra.regularDiscr_peirce) is ready for the A × B case. A search of the tree finds no Hom cross-discriminant (§4.1). Nothing from §4.3–§4.7 is there.

Layers 1, 2, 5, 6, 7 and 8 are untouched. Rosati-positivity exists only for [abstract real algebras with involution](https://taucetiproject.org/docs/TauCeti/Algebra/Star/Rosati.html#TauCeti.IsRosatiPositive). The tree has isogeny degrees, but no polarizations or Rosati involutions on abelian varieties and no stable Faltings height.

## The frontier

- **The Hom cross-discriminant and the product formula (§4.1–§4.2).** Define c(Hom(B,A), Hom(A,B)) as the squared determinant of the regular-trace composition pairing. Then use the Peirce block formula to prove the A × B case of §4.2. This needs the rank-one Hom spaces of AbelianSchemesAndArithmeticModuli §A6.7.
- **Isogeny bounds from the class index (§4.3–§4.4).** Both consume §3.5, which is now proved. The stable-power bound deg ≤ i_e(O)^(2ge) still needs Hom(B,A) as an O-lattice and the kernel bounds of AbelianSchemesAndArithmeticModuli §A3.3–§A3.4. The simple cross-discriminant bound also needs §4.1.
- **The isotypic trace comparison (§3.6) and Rosati metrics (Layer 1).** Only the abelian-variety specialization of the algebra above remains, with the Rosati involution of a polarization. That waits on the polarized structures of AbelianSchemesAndArithmeticModuli §A5–§A6. Layer 1 is also the entry point for Layers 2 and 5.
- **The elliptic j-height isogeny bound (Layer 6).** It is stated on Weierstrass curves in the target file. Proving it needs the quadratic isogeny estimate of EllipticCurveModularityPartII §6.0f and h_F ≤ h(j)/12 + 3 from ArakelovGeometryAndAbelianHeights.
- **Integral Tate bounds (Layers 7–8).** The integral [Tate module](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/TateModule/Basic.html#TauCeti.AlgebraicGeometry.AbelianVariety.tateModule) and its Galois representation exist. None of the layers' own milestones, starting with the integral image algebra of §7.1, has begun.
