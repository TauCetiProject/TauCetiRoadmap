# Progress log: NevanlinnaPickInterpolation

An append-only record of what landed on the NevanlinnaPickInterpolation roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"3b324a7d41b833b44103c3123e0f4e582858f1ce","prs":[52987],"roadmap":"NevanlinnaPickInterpolation","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
## NevanlinnaPickInterpolation: 2026-12-04 to 2026-12-05 (`3b324a7` to `2b41f50`)

The Schur algorithm has its first step. The [Schur step](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/Schur.html#TauCeti.schurStep) of a function `f` on the disc divides the Möbius normalization of `f` at `f(0)` by `z`, taking the value `f′(0)/(1 − |f(0)|²)` at the origin, and [the Schur step of a Schur function is again a Schur function](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/Schur.html#TauCeti.IsSchurFunction.schurStep) (TauCeti#52987). The case `|f(0)| = 1` is covered too: there `f` is constant and its Schur step [vanishes on the disc](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/Schur.html#TauCeti.IsSchurFunction.eqOn_schurStep_zero_of_norm_apply_zero_eq_one). At the origin the statement is the derivative form of the Schwarz–Pick lemma.

The proof follows the roadmap's route. It identifies the Schur step with [the divided difference at zero of the Schwarz–Pick conjugate](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/Schur.html#TauCeti.schurStep_eq_dslope_schwarzPickConjugate) and shows that [such a divided difference of a Schur function vanishing at zero is again a Schur function](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/Schur.html#TauCeti.IsSchurFunction.dslope_zero). Two small lemmas went into the Schwarz–Pick files for the conjugate centred at zero. The inverse step, which would make the Schur step a bijection, has not landed, and Schur parameters, Pick's theorem and the coefficient problem have not started.
