# Progress log: BinomialToBlackScholes

An append-only record of what landed on the BinomialToBlackScholes roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"22080973fe27662f519a71569d27303834177cfc","prs":[57868],"roadmap":"BinomialToBlackScholes","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175"}-->
## BinomialToBlackScholes: 2026-12-15 to 2026-12-15 (`2208097` to `414a5ac`)

The roadmap's first headline theorem has landed: the third-order expansion of the Cox-Ross-Rubinstein risk-neutral probability (TauCeti#57868). For the tree with `N` periods over `[0, T]`, up move `e^(σ√(T/N))`, down move its inverse and bank factor `e^(rT/N)`, [`tendsto_crrRiskNeutralProb`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/BinomialTree/RiskNeutralProb.html#TauCeti.Finance.tendsto_crrRiskNeutralProb) says that `q_N = 1/2 + ((r − σ²/2)/(2σ))√(T/N)` up to an error which, multiplied by `N√N`, tends to `(12r² − 4rσ² + σ⁴)T√T/(48σ)`, so there is no term of order `1/N`. The proof goes through the one-period tree of length `t → 0+` ([`tendsto_crrRiskNeutralProb_one`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/BinomialTree/RiskNeutralProb.html#TauCeti.Finance.tendsto_crrRiskNeutralProb_one)) and an identity that turns `N` periods over `T` into one period over `T/N`.

The two consequences that Layer 2 will need are also proved. The mean `N x_N(2q_N − 1)` of the log-return tends to `(r − σ²/2)T` ([`tendsto_mul_two_mul_crrRiskNeutralProb_sub_one`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/BinomialTree/RiskNeutralProb.html#TauCeti.Finance.tendsto_mul_two_mul_crrRiskNeutralProb_sub_one)), and its variance `N x_N² · 4q_N(1 − q_N)` tends to `σ²T` ([`tendsto_mul_sq_mul_four_mul_crrRiskNeutralProb_mul_one_sub`](https://taucetiproject.org/docs/TauCeti/Probability/Finance/BinomialTree/RiskNeutralProb.html#TauCeti.Finance.tendsto_mul_sq_mul_four_mul_crrRiskNeutralProb_mul_one_sub)). The same file defines the discounted up and down returns and the risk-neutral weight, and proves that `q` lies in `(0, 1)` for large `N` and that the discounted gross returns have mean one under `q`. One small limit lemma went into the analysis library.

Most of Layer 1's first milestone is still missing. That includes the copies of the tree's price process and path measure from DiscreteTimeFinance, the log-return with its exact formula `σh(2k − N)`, its mean and variance, and the tree price of a European claim. Layers 2 and 3 have not begun.
