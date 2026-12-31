<!--tauceti-status:v1 {"roadmap":"AnalyticNumberTheoryPartIII","to_sha":"d89d081dfa4866acdec50b435b954df4ebe3b944","ts":"2026-12-27T20:23:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 7","remaining":"7.1 Fourier decay for bounded variation, and the bounded-variation forms of 7.3 with the windowed error","state":"partial"},{"id":"Layer 8","state":"done"},{"id":"Layer 9","state":"done"},{"id":"Layer 10","remaining":"10.3 the logarithmic-derivative bound for Hecke L-functions on a classical region","state":"partial"},{"id":"Layer 11","state":"done"},{"id":"Layer 12","state":"done"},{"id":"Layer 13","state":"done"}],"readme_sha":"3d06528eddf5b37a306a32e5d9ea541a5a88ee44500c457d6f841fdb9213c331","roadmap":"AnalyticNumberTheoryPartIII","to_sha":"d89d081dfa4866acdec50b435b954df4ebe3b944"}-->
# Status: AnalyticNumberTheoryPartIII

This file documents the status of the AnalyticNumberTheoryPartIII roadmap up until `d89d081` (2026-12-27T20:23:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The first main theorem is proved: Ingham's transfer from a zero-free region to an error term. Layers 8, 9, 11, 12 and 13 are done, and Layer 7 now has Brown's aliasing bound. The second main theorem, the logarithmic-derivative bound for Hecke `L`-functions (10.3), has not started. Layer 7 still lacks the bounded-variation statements of 7.1 and 7.3.

### Named results

- **The transfer theorem in Ingham's form** — suppose coefficients bounded by `B log(n + 1)` have Dirichlet series `G(s) + r/(s − 1)`, with `G` holomorphic and of logarithmic growth on a zero-free region of width `η`. Then their partial sums are `r x + O(x exp(−c ω_η(x)))` ([`norm_sum_sub_mul_le_of_zeroFreeRegion`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/SmoothedSum/ZeroFreeRegion.html#TauCeti.LSeries.norm_sum_sub_mul_le_of_zeroFreeRegion)).
- **Erdős problem 392** — the least number of factors at most `n²` whose product is `n!` is `n/2 − n/(2 log n) + o(n/log n)` ([`factorialFactorCount_sq_sub_isLittleO`](https://taucetiproject.org/docs/TauCeti/NumberTheory/FactorialFactorization/Asymptotics.html#Nat.factorialFactorCount_sq_sub_isLittleO)). The companion count with factors at most `n` is [also proved](https://taucetiproject.org/docs/TauCeti/NumberTheory/FactorialFactorization/Asymptotics.html#Nat.factorialFactorCount_self_sub_isLittleO).
- **Brown's aliasing bound** — for integrable `G`, the symmetric sampling sums of `𝓕⁻G` at rate `2W` converge everywhere. Their limit is within `2 ∫_{|ξ|>W} |G|` of the function, and the constant `2` is [optimal](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BandLimited/Aliasing.html#TauCeti.exists_norm_fourierInv_sub_eq_two_mul_integral) ([`exists_tendsto_samplingSum_norm_sub_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/BandLimited/Aliasing.html#TauCeti.exists_tendsto_samplingSum_norm_sub_le)).
- **Landau's local logarithmic-derivative lemma** — let `f` be analytic on a disc and bounded on its boundary by `M` times its value at the centre. Then `f′/f`, minus the sum of `m_ρ/(z − ρ)` over the nearby zeros, is bounded ([`norm_logDeriv_sub_finsum_divisor_le_of_two_mul_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/LocalLogDeriv.html#AnalyticOnNhd.norm_logDeriv_sub_finsum_divisor_le_of_two_mul_le)).
- **The rectangle residue theorem** — the four-edge boundary integral of a function meromorphic at finitely many interior points is `2πi` times the sum of its residues, for poles of any order ([`rectangle_boundary_integral_eq_residues`](https://taucetiproject.org/docs/TauCeti/Analysis/Contour/Residue/Rectangle.html#TauCeti.Contour.rectangle_boundary_integral_eq_residues)).

### Notable definitions and infrastructure

- **Smoothed cutoffs** ([`smoothCutoff`](https://taucetiproject.org/docs/TauCeti/Analysis/MellinTransform/SmoothCutoff.html#TauCeti.smoothCutoff)) — their Mellin transforms decay uniformly in the smoothing parameter. This is what turns a partial sum into a contour integral with tails that can be controlled.
- **The Dirichlet integral under Dini's condition** ([`tendsto_integral_dirichletKernel_smul`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/DirichletKernel/Integral.html#TauCeti.tendsto_integral_dirichletKernel_smul)) — combined with its uniform bound, it gives pointwise convergence of periodic Fourier series, including the mean value at a jump. Brown's argument relies on this.
- **The generalized divisor function** ([`generalizedDivisor`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticFunction/GeneralizedDivisor.html#TauCeti.ArithmeticFunction.generalizedDivisor)) — the multiplicative `d_z` satisfies `d_{z+w} = d_z ⋆ d_w`, and its Dirichlet series is the Euler-product power `ζ(s)^z`.

### Roadmap coverage

These layers are done:

- **Layer 8**: the residue calculus, Carathéodory's inequality and Landau's lemma. In the tree, 8.3's uniform constant depends on all three radii rather than on their ratios alone.
- **Layer 9**: Mellin smoothing.
- **Layer 11**: the classical Dirichlet series, Ramanujan's identity and the combined 11.4 statements.
- **Layer 12**: the Hardy–Landau theorem.
- **Layer 13**: both factorial asymptotics and the Goldbach-range transfers. Its worked examples, which take explicit short-interval prime theorems as hypotheses, are not formalized.

Layer 10 has 10.1 and the transfer theorem 10.2, but 10.3 has not started. Layer 7 has 7.2, the Dini-point forms of 7.3 (Laplace and Mellin) and all of 7.4. The tree index holds nothing for 7.1, and nothing for the bounded-variation forms of 7.3 or their windowed error.

## The frontier

- **10.3, the bound for Hecke `L`-functions** — the target is `−L′/L = G + δ_χ/(s − 1)` with `|G| ≪ log(|Im s| + 3)` on a classical region. Landau's lemma is in place, so what remains is the argument. It reduces to primitive characters and uses the zero-free regions and growth bounds of ZerosOfLFunctions. Over `ℚ`, the consequence for `ψ` already exists elsewhere in the tree ([`exists_isBigO_psi_sub_id_mul_exp_neg_mul_sqrt_log`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebyshev/DeLaValleePoussin.html#Chebyshev.exists_isBigO_psi_sub_id_mul_exp_neg_mul_sqrt_log)). The new content is the general number field.
- **7.1, Fourier decay for bounded variation** — the target is `‖𝓕f(ξ)‖ ≤ V/(2π|ξ|)` for integrable `f` of total variation `V`, together with `sup‖f‖ ≤ V`. The companion bounds cover a derivative of bounded variation and the `C²` form.
- **7.3's bounded-variation forms** — this is principal-value inversion to the mean of the one-sided limits at a point of local bounded variation, with the windowed error `C(V⁺_δ + V⁻_δ + V/(Tδ))`. It uses 7.1 for `sup|h| ≤ V`.
- **13.2's worked examples** — these feed Schoenfeld's, Ramaré–Saouter's and Kadiri–Lumley's intervals into the transfer. Each depends on the named hypotheses of ExplicitPrimeCounting Layer 7.
