<!--tauceti-status:v1 {"roadmap":"ModularForms","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","remaining":"§8.0: characteristic-zero arithmetic forms on Γ₁(N), Tate expansions at every cusp and the analytic comparison","state":"partial"},{"id":"Layer 9","state":"done"},{"id":"Layer 10","remaining":"biholomorphic uniformisation and Y_μ(N), Weil-pairing calibration and W_N, algebraicity of X₁(N), §10E high-twist vanishing","state":"partial"},{"id":"Layer 11","state":"done"}],"readme_sha":"b9d7f75a190d8f343b8f84071af883260c410cecb6e4365aadff2667670fa9fd","roadmap":"ModularForms","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: ModularForms

This file documents the status of the ModularForms roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0–7, 9 and 11 are done. They run from character Eisenstein series and eta quotients, through cross-level strong multiplicity one and newform labels, to the level-one trace formula. Layer 10 is partial: the dimension formulas hold in every weight and `Y₁(N)(ℂ)` is a Riemann surface, but the biholomorphic uniformisation, the pairing calibration, algebraicity and §10E remain. In Layer 8, the arithmetic forms of §8.0 are still undefined, though several of their checks are now proved.

### Named results

- **The dimension formulas in every weight.** For a finite-index `H ≤ SL₂(ℤ)` and even `k ≥ 4`, the formula is [`dim S_k = (k−1)(g−1) + ⌊k/4⌋ε₂ + ⌊k/3⌋ε₃ + (k/2−1)ε∞`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ModularForms/CongruenceSubgroups/Dimension.html#Subgroup.finrank_cuspForm_map_mapGL), and [`dim S₂ = g`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ModularForms/CongruenceSubgroups/Dimension.html#Subgroup.finrank_cuspForm_map_mapGL_two). In weight one, [`dim M₁ − dim S₁ = c_reg/2`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ModularForms/CongruenceSubgroups/OddWeight.html#Subgroup.finrank_modularForm_map_mapGL_one_sub_finrank_cuspForm) (Diamond–Shurman, Theorems 3.5.1 and 3.6.1).
- **Strong multiplicity one across levels.** Two newforms of the same weight whose coefficients `a_p` agree at all but finitely many primes `p ∤ NM` [have the same level, nebentypus and underlying function](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Newforms/StrongMultiplicityOne/CrossLevel.html#HeckeRing.GL2.Newform.exists_level_eq_and_χ_eq_and_coe_eq_of_forall_notMem_prime_qExpansion_coeff_eq). No hypothesis on the characters is needed (Miyake, Theorem 4.6.19).
- **The Eichler–Selberg trace formula at level one.** For even `k ≥ 4`, the trace of `Tₙ` on `S_k(SL₂(ℤ))` is [a Hurwitz class number sum minus half a divisor sum](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/LevelOne/TraceFormula/EichlerSelberg.html#TauCeti.trace_heckeTCuspLevelOne_eq_neg_hurwitzClassNumber_sub_min).
- **The cusp–Eisenstein decomposition.** In weight `k ≥ 3`, the primitive Eisenstein series [span a complement of the cusp forms](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/EisensteinSeries/Primitive.html#TauCeti.EisensteinSeries.isCompl_primitiveEisensteinSubspace_cuspFormSubmodule) in `M_k(Γ(N))`. The same holds on every `Γ` containing `Γ(N)` and [on each nebentypus space](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/EisensteinSeries/Projection.html#TauCeti.EisensteinSeries.isCompl_congruenceEisensteinSubspace_charSpace_range_cuspToModFormCharSpace).
- **The eta-quotient criterion.** An eta quotient that satisfies the two congruences modulo 24 is [a modular form of the Kronecker-symbol character](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/DedekindEta/Nebentypus.html#TauCeti.ModularForm.etaQuotientModularForm) (Ono, Theorem 1.64).

### Notable definitions and infrastructure

- [`Y₁(N)(ℂ)` as a Riemann surface](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ModularCurve/YOne/Chart.html#TauCeti.AlgebraicGeometry.UniversalTate.instIsManifoldYOnePoints): the Tate coordinates give an atlas with holomorphic transitions. This is the complex structure that the biholomorphism and algebraicity statements of §10D need.
- [The Eisenstein projection](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/EisensteinSeries/Projection.html#TauCeti.EisensteinSeries.congruenceEisensteinProjection): the projection onto the Eisenstein part along the cusp forms. It commutes with diamond operators, and among Eisenstein forms it is determined by the constant terms at the cusps.
- [Line bundles as divisor sheaves](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/RiemannSurface/Divisor/LineBundle.html#TauCeti.RiemannSurface.holomorphicSectionSheafIsoDivisorSheaf): a meromorphic section identifies `𝒪(L)` with `𝒪(div s)`. This is how the divisor form of Riemann–Roch gives the odd-weight dimensions.

### Roadmap coverage

- **Done:** Layers 0–7, 9 and 11. Layer 6 now also shows that `W_Q` preserves the old and new subspaces and [scales the Petersson product by `Q^(k−2)`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Petersson/AtkinLehner.html#TauCeti.peterssonInnerCosets_atkinLehnerOperatorGamma1Cusp).
- **Layer 8 (partial):** §8.1 and §8.2 are in, reached through the analytic route. §8.0 has only its checks: a change of Tate parameter at level one [still detects holomorphy](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/TateCurve/ChangeParameter.html#WeierstrassCurve.IsWeaklyHolomorphicModularForm.map_specializeElliptic_tateCurve_mem_range_iff), and there are checks for dual-number pullbacks, the `u^(−k)` convention, the `μ₃` point and auxiliary-level descent at level 4. Arithmetic forms on `Γ₁(N)`, Tate evaluation at every cusp and the analytic comparison are not begun.
- **Layer 10 (partial):** §10A and §10C are done. §10B has Riemann–Roch and Serre duality for divisor sheaves, together with `L ≅ 𝒪(D)`. §10D has the homeomorphism `Γ₁(N)\ℍ ≅ Y₁(N)(ℂ)` for `N ≥ 4`, its holomorphy and the Riemann-surface structure. It lacks the biholomorphism, `Y_μ(N)`, the Weil-pairing calibration, the analytic `W_N` formula and algebraicity. §10E has the finite-dimensional step and the disconnected-surface check, but not the vanishing theorem.

## The frontier

- **Biholomorphic uniformisation.** `u₁ : Γ₁(N)\ℍ → Y₁(N)(ℂ)` is a holomorphic homeomorphism between Riemann surfaces. What remains is to show that it is biholomorphic and to transport this to `Y_μ(N)` along `v_ζ`.
- **Pairing calibration and `W_N`.** What remains is `e_N(q^{1/N}, ζ_N) = ζ_N` and the formula `(W_N^*s)^an(z) = (−z)^{−k} s^an(−1/(Nz))`.
- **Algebraicity of `X₁(N)`.** The meromorphic functions on `X₁(N)^an` still have to be identified with `ℂ(Y_μ(N))`. The [Tate coordinates are already meromorphic on `X₁(N)`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Elliptic/Gamma1/XOne/TateCoordinates.html#TauCeti.tateAMeromorphicFunction). On the README's route, this step builds on the biholomorphism.
- **High twists of vector bundles (§10E).** The vanishing `H¹(C; E(nD)) = 0` for large `n` remains, together with Serre duality for vector bundles of varying rank, which the proof route uses.
- **Arithmetic forms (§8.0).** The rules on μ_N-marked elliptic families, their Tate expansions at every cusp, and the comparison with analytic forms still need to be built. Surjectivity of the comparison waits on algebraicity.
