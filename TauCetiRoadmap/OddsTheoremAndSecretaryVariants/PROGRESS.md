# Progress log: OddsTheoremAndSecretaryVariants

An append-only record of what landed on the OddsTheoremAndSecretaryVariants roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"0889c746b10d708a27924fb56947d9d6aaf7c366","prs":[59831],"roadmap":"OddsTheoremAndSecretaryVariants","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175"}-->
## OddsTheoremAndSecretaryVariants: 2026-12-15 to 2026-12-15 (`0889c74` to `414a5ac`)

The roadmap's first result is the Allaart–Islas lower bound for the full-information problem, [`exists_stoppingTime_pow_le_bestChoice`](https://taucetiproject.org/docs/TauCeti/Probability/OptimalStopping/Secretary/FullInformation.html#TauCeti.exists_stoppingTime_pow_le_bestChoice) (TauCeti#59831). It says that for `n + 1` independent real observations with possibly different laws, none of them with atoms, some stopping time of the natural filtration picks the largest with probability at least `(n/(n+1))^n`, and so more than `1/e`. As the roadmap plans, the proof avoids the paper's reduction to two-point laws: it uses a single threshold level, set so that the odds of the later observations exceeding it sum to one. The arithmetic–geometric mean inequality then bounds the winning probability, and it was added here in the form needed, as [`Real.prod_one_add_le_one_add_div_card_pow`](https://taucetiproject.org/docs/TauCeti/Analysis/MeanInequalities/ProdOneAdd.html#Real.prod_one_add_le_one_add_div_card_pow), with small lemmas for splitting one term out of a finite sum or product.

Sharpness, which says that explicit laws make the bound exact, is not proved yet. It reduces to Bruss's odds theorem, and Layer 1 has not begun. Neither has the work on relative ranks and the postdoc and best-or-worst problems.
