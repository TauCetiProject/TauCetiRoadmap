# Progress log: EulerAndNorlundPolynomials

An append-only record of what landed on the EulerAndNorlundPolynomials roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"0be0637ac1eacf8eec60bbdf4297e4fc76ff4f18","prs":[60409],"roadmap":"EulerAndNorlundPolynomials","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175"}-->
## EulerAndNorlundPolynomials: 2026-12-15 to 2026-12-15 (`0be0637` to `414a5ac`)

The roadmap's first contribution adds the Euler polynomials themselves (TauCeti#60409). [`Polynomial.euler`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EulerPolynomials/Basic.html#Polynomial.euler) defines `Eₙ` over `ℚ` by the strong recursion `Eₙ = Xⁿ − ½ ∑_{k<n} (n choose k) E_k`. Two results build on it. One is the generating function in product form, [`(∑ Eₙ(t) Xⁿ/n!)(e^X + 1) = 2e^{tX}`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EulerPolynomials/Basic.html#Polynomial.euler_generating_function), over every commutative `ℚ`-algebra (DLMF 24.2.8). The other is the recurrence [`∑_{k≤n} (n choose k) E_k + Eₙ = 2Xⁿ`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EulerPolynomials/Basic.html#Polynomial.sum_range_choose_smul_euler_add) (DLMF 24.5.2). Around them are the facts that `Eₙ` is [monic](https://taucetiproject.org/docs/TauCeti/NumberTheory/EulerPolynomials/Basic.html#Polynomial.monic_euler) of [degree `n`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EulerPolynomials/Basic.html#Polynomial.natDegree_euler), the values `E₀ = 1` and `E₁ = X − 1/2`, and two forms of the defining recursion.

This completes subsection 1.1 of the roadmap. The rest of Layer 1 is still to come: the derivative and translation formulas, the difference equation `Eₙ(x + 1) + Eₙ(x) = 2xⁿ` with its uniqueness and reflection, alternating power sums, the multiplication and product formulas, and the Sheffer property.
