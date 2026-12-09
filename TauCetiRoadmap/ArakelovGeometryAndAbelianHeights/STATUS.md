<!--tauceti-status:v1 {"roadmap":"ArakelovGeometryAndAbelianHeights","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Green functions and CH^1 (1.8-1.11), point heights and Northcott (1.12-1.13), pullback form of 1.14, hermitian Q-lines and norms (1.15)","state":"partial"},{"id":"Layer 2","remaining":"the Faltings metric (2.1), norm-equals-covolume (2.2); 2.0 and 2.3-2.10 untouched","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"39a8555a780c9356c99c3d05aaa39c28a5de4ccad10c7b125b3ed2278f2c07de","roadmap":"ArakelovGeometryAndAbelianHeights","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: ArakelovGeometryAndAbelianHeights

This file documents the status of the ArakelovGeometryAndAbelianHeights roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The arithmetic degree theory over `Spec O_K` (§1.1–§1.7 of Layer 1) is essentially done for hermitian bundles of every rank, and the sup and Fubini–Study heights of projective points are recovered as degrees of Arakelov divisors. Arithmetic divisors with Green functions, metrized bundles on arithmetic schemes, and point heights have not begun. Layer 2 has only a lattice computation, and Layers 3–6 have not started.

### Named results

- **Additivity of the Arakelov degree.** For a saturated sub-bundle with restricted and quotient metrics, `deg^(Ē) = deg^(F̄) + deg^(Ē/F̄)` ([`HermitianBundle.degree_eq_add`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/HermitianBundle/Degree/Det/Quotient.html#TauCeti.HermitianBundle.degree_eq_add)). The companion results for [orthogonal sums](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/HermitianBundle/Degree/Det/Prod.html#TauCeti.HermitianBundle.degree_prod), [duals](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/HermitianBundle/Degree/Det/Dual.html#TauCeti.HermitianBundle.degree_dual), [base change](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/HermitianBundle/Degree/Det/BaseChange.html#TauCeti.HermitianBundle.degree_baseChange) and [tensor products of lines](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/HermitianBundle/Degree/Line.html#TauCeti.HermitianMetric.lineDegree_tmul) are also proved.
- **Hermitian lines are Arakelov divisor classes.** Every hermitian line is [isometric to some `O(D)`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ArakelovDivisor/OfHermitianLine.html#TauCeti.ArakelovDivisor.exists_isometryEquiv_hermitianMetric), and `O(D) ≅ O(D′)` holds exactly when `D − D′` is principal ([`ArakelovPicardGroup.mk_eq_mk_iff_nonempty_isometryEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ArakelovDivisor/Isometry.html#TauCeti.ArakelovPicardGroup.mk_eq_mk_iff_nonempty_isometryEquiv)).
- **The exact sequence for the compactified Picard group.** The sequence `0 → ℝ^{r₁+r₂}/log|O_K^×| → Pic^(O_K) → Cl(K) → 0` is proved: the left map is [injective](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ArakelovDivisor/Basic.html#TauCeti.ArakelovPicardGroup.ofInfinitePartQuotient_injective), the sequence is [exact in the middle](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ArakelovDivisor/Basic.html#TauCeti.ArakelovPicardGroup.exact_ofInfinitePartQuotient_toClassGroup), and the right map is [surjective](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ArakelovDivisor/Basic.html#TauCeti.ArakelovPicardGroup.toClassGroup_surjective).
- **The height of a projective point is an Arakelov degree.** For a nonzero tuple `x`, the divisor `D_x = (𝔟⁻¹, v ↦ mult(v) log max_i |x_i|_v)` has degree Mathlib's `Height.logHeight x` ([`ArakelovDivisor.degree_ofTuple`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ArakelovDivisor/Height.html#TauCeti.ArakelovDivisor.degree_ofTuple)). The Fubini–Study divisor [gives the Euclidean height](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ArakelovDivisor/Height.html#TauCeti.ArakelovDivisor.degree_ofTupleFubiniStudy).
- **The covolume of `ℤ^g + τℤ^g`.** This lattice has covolume `|det Im τ|` ([`ZLattice.covolume_eq_abs_det_im`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ZLattice/PeriodMatrix.html#ZLattice.covolume_eq_abs_det_im)). This is the lattice half of §2.2.

### Notable definitions and infrastructure

- **Hermitian bundles over `O_K`** ([`HermitianBundle`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/HermitianBundle/Basic.html#TauCeti.HermitianBundle)). They carry every construction of §1.2. The orthogonal sums, tensor products, duals, sub-bundles and quotients come with isometries recording how each one interacts with base change.
- **The determinant line** ([`HermitianBundle.det`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/HermitianBundle/ExteriorPower.html#TauCeti.HermitianBundle.det)). The top exterior power, with the Gram metric, is an invertible hermitian line. It is isometrically compatible with sums, exact sequences, duals and base change. This reduces every higher-rank degree statement to rank one, and it is the shape the metrized Hodge line of Layer 2 will take.
- **The class of a hermitian line** ([`HermitianMetric.arakelovClass`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ArakelovDivisor/Class.html#TauCeti.HermitianMetric.arakelovClass)). This is the class in divisor classes modulo principal divisors. It is additive on tensor products, takes duals to inverses, and has the Arakelov degree as its degree. It serves as the hermitian Picard group: `Pic^(O_K)` is realised as divisor classes, not as a separate quotient of hermitian lines.

### Roadmap coverage

**Layer 1 is partial.**

- §1.1–§1.6 are done, including the generic-section form of the degree and the higher-rank degree, normalized degree and slope.
- §1.7 is done except the identification with `ĈH¹(Spec O_K)`, which needs §1.8.
- §1.14 is done at the level of divisors for both metrics, including `D_{cx} = D_x − (c)`. It does not yet treat the pulled-back bundle `x̄^*Ō(1)`, which depends on §1.12.
- §1.8–§1.13 and §1.15 are untouched: Green functions and `ĈH¹`, metrized bundles on arithmetic schemes, the one-cycle pairing, stack degrees, point heights, Northcott, hermitian `ℚ`-lines and norms.

**Layer 2 is partial.** Only the covolume computation behind §2.2 exists.

**Layers 3–6 are untouched.**

## The frontier

- **Hermitian `ℚ`-lines (§1.15(a)).** This now needs only `Pic^(O_K) ⊗ ℚ` and the `ℚ`-linear degree on it. The norm map `N_{L/K}` in §1.15(b) waits on `lineBundleNorm` from SchemeAndStackFoundations §3.5.
- **Arithmetic divisors and `ĈH¹` (§1.8–§1.10, completing §1.7).** Not started. These depend on SchemeAndStackFoundations §§3.4–3.5 and on ComplexComparisonPartII for Green currents.
- **Point heights for metrized bundles (§1.12–§1.13, completing §1.14).** Still needed: the height of an algebraic point as the degree of a pulled-back hermitian line, and the isometry `x̄^*Ō(1)_sup ≅ O(D_x)`. The degree computation for `D_x` is already in place.
- **The Faltings metric (§2.1, completing §2.2).** The covolume side is ready. Still needed: the norm `2^(−g)|∫ α ∧ ᾱ|` on top forms, and the Hodge line supplied by AbelianSchemesAndArithmeticModuli. The determinant line now gives the target shape for the metrized Hodge line of §2.4.
- **Semi-abelian families (§2.0).** Not started. This is the other entry point to Layer 2. It needs the semi-abelian fibre condition and Dedekind specialization from NeronModelsAndSemistableAbelianVarieties §§3.1 and 3.3.
