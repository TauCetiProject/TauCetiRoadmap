# Progress log: AlmostPeriodicityAndBohrSets

An append-only record of what landed on the AlmostPeriodicityAndBohrSets roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"652e1ab9aa8c22c52efd01f1e968b5a165ff3f51","prs":[53153],"roadmap":"AlmostPeriodicityAndBohrSets","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
## AlmostPeriodicityAndBohrSets: 2026-12-04 to 2026-12-05 (`652e1ab` to `2b41f50`)

The first piece of this roadmap has landed: the second-moment identity for Rademacher sums, [`integral_norm_sum_smul_sq_eq_sum_norm_sq`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Rademacher/SecondMoment.html#TauCeti.Probability.integral_norm_sum_smul_sq_eq_sum_norm_sq). It says that if ε₁, …, εₖ are random signs and v₁, …, vₖ are fixed vectors, then 𝔼‖Σ εᵢvᵢ‖² = Σ ‖vᵢ‖² (TauCeti#53153). This is the m = 1 case of Khintchine's inequality in Layer 1, where the bound is an equality, and it only needs the signs to be pairwise independent rather than fully independent.

Khintchine's inequality for higher even moments, 𝔼|Σ εᵢzᵢ|^{2m} ≤ mᵐ(Σ |zᵢ|²)ᵐ, has not landed yet. Neither has the Marcinkiewicz–Zygmund inequality that follows from it by symmetrisation, nor anything else in the roadmap, from the bi-invariant convolution of Layer 0 through to the Croot–Sisask lemma and the qualitative side.

<!--tauceti-progress:v1 {"from_sha":"2b41f506460301a641a6ce8dd3942d3624351092","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#12851","forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#13260"],"roadmap":"AlmostPeriodicityAndBohrSets","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93"}-->
## AlmostPeriodicityAndBohrSets: 2026-12-05 to 2026-12-14 (`2b41f50` to `b38e00e`)

Both moment inequalities of Layer 1 have landed in the even-moment forms the roadmap asks for. [Khintchine's inequality](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Rademacher/Khintchine.html#TauCeti.Probability.integral_norm_sum_smul_pow_le_pow_mul) says that for independent random signs εᵢ and vectors zᵢ in a real inner product space, 𝔼‖Σ εᵢzᵢ‖^{2m} ≤ mᵐ(Σ ‖zᵢ‖²)ᵐ. It comes with a [sharper version](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Rademacher/Khintchine.html#TauCeti.Probability.integral_norm_sum_smul_pow_le_doubleFactorial_mul) whose constant is the Gaussian moment (2m − 1)‼ (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/12851). The [Marcinkiewicz–Zygmund inequality](https://taucetiproject.org/docs/TauCeti/Probability/Moments/MarcinkiewiczZygmund.html#TauCeti.Probability.integral_norm_sum_pow_le_pow_mul_integral) follows from it by symmetrisation: for independent mean-zero random vectors with finite 2m-th moments, 𝔼‖Σ Xᵢ‖^{2m} ≤ (4m)ᵐ 𝔼(Σ ‖Xᵢ‖²)ᵐ (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/13260). Because both are stated for vectors in a real inner product space, complex scalars are covered directly, without the passage through real and imaginary parts that the README planned.

The supporting work was elementary. On the combinatorial side it was double-factorial bounds such as (2n)! = 2ⁿ n! (2n − 1)‼. On the probabilistic side, a [desymmetrisation inequality at the level of laws](https://taucetiproject.org/docs/TauCeti/Probability/Independence/Symmetrization.html#ConvexOn.integral_comp_sum_le_integral_comp_sum_sub_prod) and a [measure-preserving coordinate swap](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Constructions/Pi/SwapCoords.html#TauCeti.measurePreserving_swapCoordsEquiv) between two independent samples of a product measure, which is what lets random signs be inserted into a sum of differences.

Layer 1 is still not finished. The sampling estimate of 1.2 needs the bi-invariant convolution of Layer 0, and nothing of that layer exists yet. Nothing has landed for the Croot–Sisask lemma or anything beyond it.
