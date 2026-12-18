# Progress log: EllipticProblemsOnNonsmoothDomains

An append-only record of what landed on the EllipticProblemsOnNonsmoothDomains roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"4f8c01c5040d19e70e226d4d0a18858c7cd182f3","prs":[60063],"roadmap":"EllipticProblemsOnNonsmoothDomains","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175"}-->
## EllipticProblemsOnNonsmoothDomains: 2026-12-15 to 2026-12-15 (`4f8c01c` to `414a5ac`)

The roadmap's first work is the matrix algebra behind Cordes' condition, from Layer 2 (TauCeti#60063). [`Matrix.IsCordes`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Ellipticity/Cordes.html#Matrix.IsCordes) says that a nonzero `a` satisfies `(tr a)² ≥ (d − 1 + ε)|a|²`, where `|a|²` is the squared Frobenius norm [`Matrix.frobSq`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Ellipticity/Cordes.html#Matrix.frobSq). The key inequality is [`Matrix.frobenius_smul_sub_one_le`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Ellipticity/Cordes.html#Matrix.frobenius_smul_sub_one_le): with `γ = tr a/|a|²`, Cordes' condition gives `|γa − I|² ≤ 1 − ε`. This is the contraction constant that will turn `a : ∇²u = f` into a perturbation of the Laplacian.

The sharpness criterion also landed, in its algebraic form. By [`Matrix.isCordes_one_add_proj_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Ellipticity/Cordes.html#Matrix.isCordes_one_add_proj_iff), for `d ≥ 3`, `b > −1` and a unit vector `v`, the matrix `I + b v vᵀ` satisfies Cordes' condition exactly when `b < d/(d − 2)`. The rest of the file is a small API for the Frobenius norm: its trace formula, its scaling, and the identity that is the case `a = I + b v vᵀ`.

Nothing analytic has landed yet. The Miranda–Talenti estimate, the planar case of Cordes' condition, the existence of strong solutions, and the explicit counterexample `|x|^α − 1` that shows the threshold is sharp are all still to come. So is all of Layer 1, which they depend on.
