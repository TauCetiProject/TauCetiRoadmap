# Progress log: AlmostPeriodicityAndBohrSets

An append-only record of what landed on the AlmostPeriodicityAndBohrSets roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"652e1ab9aa8c22c52efd01f1e968b5a165ff3f51","prs":[53153],"roadmap":"AlmostPeriodicityAndBohrSets","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
## AlmostPeriodicityAndBohrSets: 2026-12-04 to 2026-12-05 (`652e1ab` to `2b41f50`)

The first piece of this roadmap has landed: the second-moment identity for Rademacher sums, [`integral_norm_sum_smul_sq_eq_sum_norm_sq`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Rademacher/SecondMoment.html#TauCeti.Probability.integral_norm_sum_smul_sq_eq_sum_norm_sq). It says that if ε₁, …, εₖ are random signs and v₁, …, vₖ are fixed vectors, then 𝔼‖Σ εᵢvᵢ‖² = Σ ‖vᵢ‖² (TauCeti#53153). This is the m = 1 case of Khintchine's inequality in Layer 1, where the bound is an equality, and it only needs the signs to be pairwise independent rather than fully independent.

Khintchine's inequality for higher even moments, 𝔼|Σ εᵢzᵢ|^{2m} ≤ mᵐ(Σ |zᵢ|²)ᵐ, has not landed yet. Neither has the Marcinkiewicz–Zygmund inequality that follows from it by symmetrisation, nor anything else in the roadmap, from the bi-invariant convolution of Layer 0 through to the Croot–Sisask lemma and the qualitative side.
