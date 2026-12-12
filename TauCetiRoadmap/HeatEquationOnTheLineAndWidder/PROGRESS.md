# Progress log: HeatEquationOnTheLineAndWidder

An append-only record of what landed on the HeatEquationOnTheLineAndWidder roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"8788820fb2645be1c7e485bbea4396ca77372168","prs":[54259],"roadmap":"HeatEquationOnTheLineAndWidder","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4"}-->
## HeatEquationOnTheLineAndWidder: 2026-12-06 to 2026-12-06 (`8788820` to `c84fe6f`)

The first result on this roadmap is Tychonoff's theorem for the heat equation on the line (TauCeti#54259). [Tychonoff's comparison principle](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/MaximumPrinciple/Parabolic/Tychonoff.html#TauCeti.PDE.nonpos_of_deriv_le_iteratedDeriv_two_of_le_mul_exp) says that a subsolution on `[0, T) × ℝ` that is nonpositive at time zero and grows no faster than `C exp(a x²)` is nonpositive everywhere. It comes with a [two-function comparison](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/MaximumPrinciple/Parabolic/Tychonoff.html#TauCeti.PDE.le_of_deriv_sub_iteratedDeriv_two_le_of_sub_le_mul_exp), for `u` and `v` whose heat operators are ordered, and the [uniqueness theorem in Tychonoff's class](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/MaximumPrinciple/Parabolic/Tychonoff.html#TauCeti.PDE.eq_of_deriv_sub_iteratedDeriv_two_eq_of_abs_sub_le_mul_exp): two solutions with the same initial values whose difference has Gaussian growth agree. This completes milestone 2.1 of Layer 2.

The rest of Layer 2 has not landed yet: neither the representation of a solution in Tychonoff's class as a Gauss–Weierstrass integral of an earlier slice, nor Tychonoff's series, which shows that the growth condition cannot be dropped. Nothing has appeared yet for Layer 1 (Gauss–Weierstrass integrals of data with Gaussian growth), for Widder's theorems on nonnegative solutions, or for the Appell transform and ancient solutions.
