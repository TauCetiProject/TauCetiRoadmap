<!--tauceti-status:v1 {"roadmap":"ProbabilisticAndMetricNumberTheoryPartII","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"the closed coding attractor (1.4); the ten bounds (5.1)-(5.10) of 1.2 are unstated, though contraction (1.3) was proved without them","state":"partial"},{"id":"Layer 2","remaining":"C1 boundedness of L_s, the C0 lower bound and tail (2.2), Ionescu-Tulcea-Marinescu (2.3), holomorphy (2.4), Laplace/Mellin adapters (2.5)","state":"partial"},{"id":"Layer 3","remaining":"eigenprobabilities (3.2), derivative cones C_a (3.3), Hennion's bound (3.5), cone convergence (3.6) and Ruelle-Perron-Frobenius (3.7)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"69dba671739203045ed115fc9c14efc9cc0100292bb882f09e5ac94f13c8c04d","roadmap":"ProbabilisticAndMetricNumberTheoryPartII","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: ProbabilisticAndMetricNumberTheoryPartII

This file documents the status of the ProbabilisticAndMetricNumberTheoryPartII roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is complete. Layer 1 has its core/cusp decomposition and uniform contraction but not the coding attractor. Layer 2 has the transfer operator on continuous functions but not on C¹ functions. Layer 3 has Schauder–Tychonoff, Hilbert's projective metric with Birkhoff's contraction theorem, and the measure of noncompactness. Eigenprobabilities, Hennion's bound, Ruelle–Perron–Frobenius and Layers 4–7 have not started.

### Named results

- **Eventual uniform contraction**: every word map `F_u` has derivative within the simplex of norm at most `D ρ^|u|`, with `D` and `ρ < 1` depending only on the dimension. The explicit constants are `8(d + 1)²` and `ρ = (40d + 39)/(40d + 41)` ([`eventual_contraction`](https://taucetiproject.org/docs/TauCeti/Dynamics/OrderedSimplex/Contraction.html#TauCeti.eventual_contraction), [`norm_fderivWithin_wordMap_le`](https://taucetiproject.org/docs/TauCeti/Dynamics/OrderedSimplex/Contraction.html#TauCeti.norm_fderivWithin_wordMap_le)).
- **The Schauder–Tychonoff theorem**: a continuous map of a nonempty convex set in a Hausdorff locally convex real space into a compact subset of it has a fixed point ([`Convex.schauder_tychonoff`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/SchauderFixedPoint.html#Convex.schauder_tychonoff)).
- **Birkhoff's contraction theorem**: a linear map whose image of a cone has projective diameter `Δ` contracts Hilbert's projective metric by `tanh(Δ/4)`. It is proved in Liverani's topology-free order form and in metric form ([`birkhoff_contraction`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Cone/HilbertProjectiveDist.html#PointedCone.birkhoff_contraction), [`hilbertProjectiveDist_map_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Cone/HilbertProjectiveDist.html#PointedCone.hilbertProjectiveDist_map_le)).
- **The renewal equation**: `N(w, r) = 1{r ≥ 0} + Σ_a N(F_a w, r − τ_a(w))`, the identity that the uniform counting theorem will invert ([`wordCount_eq_add_finsum`](https://taucetiproject.org/docs/TauCeti/Dynamics/OrderedSimplex/Word.html#TauCeti.wordCount_eq_add_finsum)).
- **The noncompactness radius is at most the spectral radius**: on a complex Banach space, `lim χ(T^n)^{1/n} ≤ spectralRadius ℂ T` ([`ballNoncompactnessRadius_le_spectralRadius`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/MeasureNoncompactness.html#ContinuousLinearMap.ballNoncompactnessRadius_le_spectralRadius)).

### Notable definitions and infrastructure

- **The countable transfer operator** `L_s f = Σ_a q_a^{−s} f∘F_a` ([`transferOp`](https://taucetiproject.org/docs/TauCeti/Dynamics/OrderedSimplex/Transfer.html#TauCeti.transferOp)). For `Re s > 1` it is bundled as a bounded operator on `C(Δ, ℂ)` ([`transferOpCLM`](https://taucetiproject.org/docs/TauCeti/Dynamics/OrderedSimplex/Transfer.html#TauCeti.transferOpCLM)). It is positive at real parameters and dominated pointwise by `L_{Re s}`, and its powers are sums over words of the delays `T_u`. This is the object on which the spectral theory will be built.
- **Hilbert's projective metric of a cone** ([`hilbertProjectiveDist`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Cone/HilbertProjectiveDist.html#PointedCone.hilbertProjectiveDist)): symmetric, scale-invariant and satisfying the triangle inequality. On a closed cone without lines it vanishes exactly on rays, and on the orthant it agrees with the classical max/min ratio formula.
- **C¹ jets** on a convex set, normed by `‖f‖_∞ + ‖Df‖_∞` ([`C1Jet`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/C1Jet/Basic.html#TauCeti.C1Jet)). They form a Banach algebra with pullback and compact value inclusion. They are the space the C¹ transfer operator will act on.

### Roadmap coverage

**Layer 0** is done. **Layer 1** is partial. §1.1 and §1.3 are done; §1.3 was proved directly, without stating the ten bounds (5.1)–(5.10) of §1.2. The coding attractor (§1.4) has not started. **Layer 2** is partial. Of §2.1, everything for `C(Δ, ℂ)` is done, including convergence, positivity, domination and word sums, but C¹ boundedness is missing. Of §2.2, the upper bound on `L_σ 1` and the operator-norm bound are done, while the lower bound `inf L_σ 1 ≥ (n − 2) Σ (A + 2)^{−σ}` and the truncation tail are missing. The Ionescu-Tulcea–Marinescu inequality (§2.3), holomorphy in `s` (§2.4) and the Laplace/Mellin adapters (§2.5) are not found in the index. **Layer 3** is partial. §§3.1 and 3.4 are done, and §3.3 is done except for the derivative cones `C_a` and their diameter bound. Eigenprobabilities (§3.2), Hennion's bound (§3.5), cone convergence (§3.6) and Ruelle–Perron–Frobenius (§3.7) remain. **Layers 4–7** are untouched: the index holds no eigenprobability, pressure, non-lattice condition for the branch delays, renewal Tauberian theorem or Rauzy comparison.

## The frontier

- **C¹ transfer operator (§2.1)**: boundedness of `L_s` on C¹ jets, uniformly on compact parameter sets. Its inputs are all in place: the jet product and chain rules, the bound on `dτ_a` and now uniform contraction.
- **Positive eigenprobabilities (§3.2)**: a fixed point of the normalised dual operator on probability measures. Schauder–Tychonoff and the C⁰ operator are in place. The normalisation still needs the C⁰ lower bound `inf L_σ 1 > 0` of §2.2.
- **Derivative cones (§3.3)**: the cones `C_a = {f ≥ 0, |Df| ≤ a f}` in `C¹(Δ; ℝ)` and the diameter bound for `C_{κa}` inside `C_a`. Together with Birkhoff's theorem, these turn the Ionescu-Tulcea–Marinescu inequality into cone convergence (§3.6).
- **Ionescu-Tulcea–Marinescu inequality (§2.3)**: the two-norm bound for `D(L_s^m f)`. Uniform contraction supplies the bound on `DT_u`; it needs the C¹ operator first.
- **The coding attractor (§1.4)**: the closure of the coding map's image, with fixed points of words. Its only stated input, §1.3, is done.
