<!--tauceti-status:v1 {"roadmap":"PeriodicPointsOfHyperbolicToralAutomorphisms","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"08fefb24b4f5eb1f964915329e9e4add300667187888d0956d72595802a268d5","roadmap":"PeriodicPointsOfHyperbolicToralAutomorphisms","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: PeriodicPointsOfHyperbolicToralAutomorphisms

This file documents the status of the PeriodicPointsOfHyperbolicToralAutomorphisms roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All five layers are done. Every headline theorem in the README is proved in the tree: rational periodic points, exponential growth, the two-dimensional zeta function, the least-period counts, the homoclinic group and the Adler–Palais rigidity theorem. No milestone of the roadmap remains open.

### Named results

- **The Adler–Palais theorem** — let `B` be an integer matrix with `det B ≠ 0` and no eigenvalue of modulus one. A homeomorphism `h` of the torus with `h ∘ f_A = f_B ∘ h` is then affine, `h = f_C + h(0)`, where `C` is an integer matrix with `det C = ±1` and `CA = BC` ([`TauCeti.exists_eq_toralEndomorphism_add_of_comp_eq`](https://taucetiproject.org/docs/TauCeti/Dynamics/TorusAutomorphism/Conjugacy.html#TauCeti.exists_eq_toralEndomorphism_add_of_comp_eq)). A stronger form covers continuous semiconjugacies whenever `f_A` is surjective ([`TauCeti.exists_eq_toralEndomorphism_add_of_semiconj`](https://taucetiproject.org/docs/TauCeti/Dynamics/TorusAutomorphism/Conjugacy.html#TauCeti.exists_eq_toralEndomorphism_add_of_semiconj)).
- **The homoclinic group is `ℤ^d`** — for a hyperbolic `A` with `det A = ±1`, the points whose orbits tend to `0` in both time directions are the image of an injective additive map from `ℤ^d` ([`TauCeti.exists_injective_addMonoidHom_range_eq_homoclinicSet`](https://taucetiproject.org/docs/TauCeti/Dynamics/Homoclinic/Toral.html#TauCeti.exists_injective_addMonoidHom_range_eq_homoclinicSet)).
- **The zeta function of a hyperbolic automorphism of the two-torus** — take `det A = δ = ±1` and let `τ` be the trace, with sign `σ`. The Artin–Mazur zeta function is then `(1 − σt)(1 − σδt)/(1 − |τ|t + δt²)` ([`TauCeti.artinMazurZeta_toralEndomorphism_mul`](https://taucetiproject.org/docs/TauCeti/Dynamics/PeriodicPts/ToralEndomorphism/Zeta.html#TauCeti.artinMazurZeta_toralEndomorphism_mul)). A variant needs only `τ ≠ 0` and `1 + δ ≤ |τ|`.
- **Exponential growth of the fixed-point counts** — for hyperbolic `A`, `(1/m) log #Fix(f_A^m)` tends to the logarithmic Mahler measure of the characteristic polynomial, `Σ_{|λ|>1} log |λ|` ([`TauCeti.tendsto_log_natCard_fixedPoints_iterate_toralEndomorphism`](https://taucetiproject.org/docs/TauCeti/Dynamics/PeriodicPts/ToralEndomorphism/Growth.html#TauCeti.tendsto_log_natCard_fixedPoints_iterate_toralEndomorphism)).
- **Points of least period `m`** — if `det(1 − A^m) ≠ 0`, there are `Σ_{k∣m} μ(m/k) |det(1 − A^k)|` of them ([`TauCeti.natCard_setOfPred_minimalPeriod_toralEndomorphism_eq_sum_moebius`](https://taucetiproject.org/docs/TauCeti/Dynamics/PeriodicPts/ToralEndomorphism/MinimalPeriod.html#TauCeti.natCard_setOfPred_minimalPeriod_toralEndomorphism_eq_sum_moebius)), and `m` divides the sum ([`Matrix.dvd_sum_moebius_mul_abs_det_one_sub_pow`](https://taucetiproject.org/docs/TauCeti/Dynamics/PeriodicPts/ToralEndomorphism/MinimalPeriod.html#Matrix.dvd_sum_moebius_mul_abs_det_one_sub_pow)).

### Notable definitions and infrastructure

- **Spectral hyperbolicity** — a matrix is hyperbolic when no complex eigenvalue has modulus one ([`Matrix.IsSpectrallyHyperbolic`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Charpoly/Hyperbolic.html#Matrix.IsSpectrallyHyperbolic)). This is the roadmap's `IsHyperbolic` under another name. It passes to positive powers and survives base change, and in dimension two it reduces to the trace condition `1 + det A < |tr A|`, which makes the cat map an immediate example.
- **The Artin–Mazur zeta function** — `exp Σ_n #Fix(fⁿ) tⁿ/n` is defined for any self-map, as a power series over `ℚ` ([`Function.artinMazurZeta`](https://taucetiproject.org/docs/TauCeti/Dynamics/PeriodicPts/ArtinMazurZeta.html#Function.artinMazurZeta)). Lemmas give its constant term and its formal logarithm, and that is what the two-dimensional formula is proved from.
- **Bounded orbits of hyperbolic linear maps** — a hyperbolic invertible linear map has complementary stable and unstable subspaces ([`LinearMap.exists_isCompl_tendsto_pow_apply_iff_of_hyperbolic`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/BoundedOrbit.html#LinearMap.exists_isCompl_tendsto_pow_apply_iff_of_hyperbolic)), and bounded solutions of a conjugacy equation vanish. This is what both Layer 4 proofs use, alongside the lifting of maps of tori to `ℝ^d`.

### Roadmap coverage

All five layers are done.

- **Layer 0** has the toral endomorphism, spectral hyperbolicity (0.2), the Artin–Mazur zeta function (0.4) and the [homoclinic set](https://taucetiproject.org/docs/TauCeti/Dynamics/Homoclinic/Toral.html#TauCeti.homoclinicSet) (0.5). The expansion rate (0.3) is Mathlib's logarithmic Mahler measure, as the README intends, so it needs no definition of its own.
- **Layer 1** is done: the fixed-point counts (1.1, 1.2), and the theorem that the periodic points of an automorphism with no root-of-unity eigenvalue are exactly the points of finite order (1.3).
- **Layer 2** is done: growth (2.1) and the zeta function in dimension two (2.2).
- **Layer 3** is done: the Möbius count and its divisibility (3.1).
- **Layer 4** is done: the homoclinic group (4.1) and the rigidity of conjugacies (4.2).

## The frontier

- **No roadmap target remains** — every milestone of Layers 0–4 is in the tree. Any further work would extend the roadmap, not complete it.
- **The second route to 2.2** — the README notes another route to the zeta formula: invert the signed Lefschetz zeta function of `GL(2, ℤ)`, which Tau Ceti already has ([`AddCircle.subst_exp_finsum_sign_det_id_sub_fixedPointDerivative_iterate_generalLinearGroup_smul_mul`](https://taucetiproject.org/docs/TauCeti/Dynamics/TorusAutomorphism.html#AddCircle.subst_exp_finsum_sign_det_id_sub_fixedPointDerivative_iterate_generalLinearGroup_smul_mul)), and evaluate it at `σt`. The theorem is already proved, so this would only be a cross-check.
- **Outside the stated scope** — the README sets these aside explicitly:
  - the higher-dimensional zeta function, an alternating product over exterior powers;
  - the growth of the counts when some eigenvalue lies on the unit circle without being a root of unity;
  - Markov partitions, the measure of maximal entropy and the equidistribution of periodic orbits;
  - conjugacy classes in `GL(d, ℤ)`.

  They are natural follow-ups but are not targets of this roadmap.
