<!--tauceti-status:v1 {"roadmap":"ArakelovGeometryAndAbelianHeights","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Green functions and ĈH¹ on schemes (1.8-1.11), metrized point heights (1.12), Weil height class (1.13), pullback in 1.14, tower/base change in 1.15(b), 1.15(c)","state":"partial"},{"id":"Layer 2","remaining":"the Faltings metric (2.1), norm-equals-covolume (2.2), the Hodge line (2.4) and the 2.9 formula; 2.0, 2.3, 2.5-2.8, 2.10 untouched","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"127f75d0f56223cb00ff7d5544afd61d9d2e3d66fa73d5cb44b8dc37e3c4f131","roadmap":"ArakelovGeometryAndAbelianHeights","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: ArakelovGeometryAndAbelianHeights

This file documents the status of the ArakelovGeometryAndAbelianHeights roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The arithmetic of hermitian bundles and Arakelov divisors over `Spec O_K` is done through §1.7, now including the identification with `ĈH¹(Spec O_K)`, and norms along finite extensions have begun. Arithmetic divisors and metrized line bundles on higher-dimensional arithmetic schemes, and metrized point heights, have not begun. Layer 2 has the lattice and discriminant computations for elliptic curves but no Faltings metric or Hodge line. Layers 3–6 have not started.

### Named results

- **Additivity of the Arakelov degree** — for a saturated sub-bundle with restricted and quotient metrics, `deg^(Ē) = deg^(F̄) + deg^(Ē/F̄)` ([`HermitianBundle.degree_eq_add`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/HermitianBundle/Degree/Det/Quotient.html#TauCeti.HermitianBundle.degree_eq_add)). The companion results for orthogonal sums, duals and base change are also proved.
- **Hermitian lines are Arakelov divisor classes** — every hermitian line is some `O(D)`, and `O(D)`, `O(D′)` are isometric exactly when `D − D′` is principal ([`ArakelovPicardGroup.mk_eq_mk_iff_nonempty_isometryEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ArakelovDivisor/Isometry.html#TauCeti.ArakelovPicardGroup.mk_eq_mk_iff_nonempty_isometryEquiv)). The resulting group sits in the exact sequence `0 → ℝ^{r₁+r₂}/log|O_K^×| → Pic^(O_K) → Cl(K) → 0`.
- **The compactified Picard group is the arithmetic Chow group** — writing divisors as a Weil divisor with Green function `g_v = 2λ_v/mult(v)` gives `Pic^(O_K) ≅ ĈH¹(Spec O_K)` ([`ArakelovPicardGroup.arithmeticChowEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ArakelovDivisor/Green.html#TauCeti.ArakelovPicardGroup.arithmeticChowEquiv)).
- **Northcott for projective space over `ℚ̄`** — in characteristic zero, only finitely many projective points have bounded degree and bounded absolute height ([`finite_setOf_absoluteProjectiveTupleHeight_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/Northcott.html#TauCeti.finite_setOf_absoluteProjectiveTupleHeight_le)). The same divisor machinery shows that the height of a projective point is an Arakelov degree.
- **Discriminant and periods of an elliptic curve over `ℚ`** — `|Δ_min(E)|·covol(Λ_E)⁶ = (2π)¹²|Δ(τ)|(Im τ)⁶` for the Néron lattice `Λ_E` and any `τ` with `j(τ) = j(E)` ([`WeierstrassCurve.absNorm_minimalDiscriminantIdeal_mul_covolume_neronLattice_pow`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/MinimalModel/NeronLattice.html#WeierstrassCurve.absNorm_minimalDiscriminantIdeal_mul_covolume_neronLattice_pow)). This is the computation inside the Faltings height formula of §2.9.

### Notable definitions and infrastructure

- **The determinant line** ([`HermitianBundle.det`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/HermitianBundle/ExteriorPower.html#TauCeti.HermitianBundle.det)). It reduces every higher-rank degree statement to rank one, and it is the shape the metrized Hodge line of Layer 2 will take.
- **The norm of compactified Picard groups** ([`ArakelovPicardGroup.relNorm`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ArakelovDivisor/RelNorm.html#TauCeti.ArakelovPicardGroup.relNorm)). Defined on divisors, it preserves the Arakelov degree and lies over the norm of ideal classes. The rest of §1.15(b) builds on it.
- **The Petersson metric of the discriminant** ([`UpperHalfPlane.discriminantPeterssonMetric`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Petersson/Discriminant.html#UpperHalfPlane.discriminantPeterssonMetric)). This is `φ(τ) = |Δ(τ)|(Im τ)⁶`, positive and `SL₂(ℤ)`-invariant, and it is the archimedean term of the elliptic Faltings height.

### Roadmap coverage

**Layer 1 is partial.** §1.1–§1.7 are done, and so is §1.15(a). §1.14 is done for divisors, but the pulled-back bundle `x̄^*Ō(1)` is not there. Of §1.15(b), the norm `Pic^(O_L) → Pic^(O_K)` and degree preservation exist. Its tower law, the identity `N(L̄_{O_L}) ≅ L̄^{⊗[L:K]}` and the push-forward comparison are still missing. §1.15(c) is untouched. Of §1.13, only projective Northcott and the bounded-class quotient `HeightClass` exist. §1.8–§1.12 are untouched. **Layer 2 is partial.** The lattice covolume `|det Im τ|` (the lattice side of §2.2), the term `φ` with its positivity and invariance, and the discriminant–covolume identity over `ℚ` are in place. The Faltings metric (§2.1), the Hodge line (§2.4) and §§2.0, 2.3, 2.5–2.8, 2.10 are untouched. **Layers 3–6 are untouched.** There are no Faltings, stable or theta heights in the tree.

## The frontier

- **Finish norms of hermitian lines (§1.15(b)).** Still needed: `N_{L/K} ∘ N_{M/L} = N_{M/K}` for the Arakelov norm, `N(L̄_{O_L}) ≅ L̄^{⊗[L:K]}`, and the comparison with push-forward on `ĈH¹`. Transitivity for fractional ideals is [already proved](https://taucetiproject.org/docs/TauCeti/RingTheory/FractionalIdeal/RelNorm.html#FractionalIdeal.relNorm_relNorm). Part (c) needs `lineBundleNorm` from SchemeAndStackFoundations, which is not in the tree.
- **The Faltings metric (§2.1) and the elliptic Faltings height (§2.9).** Still needed: the norm `2^(−g)|∫ α ∧ ᾱ|` on top forms, its identification with the covolume (§2.2), and the metrized Hodge line (§2.4). Once these exist, the discriminant–covolume identity should give the §2.9 formula over `ℚ` directly.
- **The Weil height class and ample Northcott (§1.13).** Still needed: the map `Pic(X) → HeightClass(X(ℚ̄))` from projective embeddings, then the lower bound and finiteness for ample classes. The comparison with `h_{ℒ̄}` waits on §1.12.
- **Point heights for metrized bundles (§1.12, completing §1.14).** Still needed: the height of an algebraic point as the degree of a pulled-back hermitian line, and the isometry `x̄^*Ō(1)_sup ≅ O(D_x)`.
- **Arithmetic divisors on arithmetic schemes (§1.8–§1.10).** The `Spec O_K` case is done, but the general theory has not started. It depends on SchemeAndStackFoundations §§3.4–3.5 and on ComplexComparisonPartII for Green currents.
