# Progress log: MultivariateSignDetermination

An append-only record of what landed on the MultivariateSignDetermination roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"ed2544e4fec26f2280e31c4caccecc7d45f544e3","prs":[60048],"roadmap":"MultivariateSignDetermination","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175"}-->
## MultivariateSignDetermination: 2026-12-15 to 2026-12-15 (`ed2544e` to `414a5ac`)

The roadmap's first work lays down the linear algebra of a finite-dimensional commutative algebra in coordinates (TauCeti#60048). The [weighted Hermite matrix](https://taucetiproject.org/docs/TauCeti/RingTheory/Trace/MultiplicationTable.html#TauCeti.weightedHermiteMatrix) of a weight `h` is the trace matrix times the matrix of multiplication by `h`, and its entries are the traces of `h b_i b_j`. It comes with the expected basic properties: it is symmetric, linear in the weight, equal to the trace matrix at `h = 1`, and obeys the [change-of-basis law](https://taucetiproject.org/docs/TauCeti/RingTheory/Trace/MultiplicationTable.html#TauCeti.weightedHermiteMatrix_mul_basis_toMatrix) `H_c(h) = Pᵀ H_b(h) P`.

Alongside it comes the computational side. A [multiplication table](https://taucetiproject.org/docs/TauCeti/RingTheory/Trace/MultiplicationTable.html#TauCeti.MultiplicationTable) records the unit vector and the structure constants of a basis. On a table that represents a basis, coordinate multiplication [agrees with multiplication in the algebra](https://taucetiproject.org/docs/TauCeti/RingTheory/Trace/MultiplicationTable.html#TauCeti.MultiplicationTable.mulCoords_eq_repr_mul), iterating it gives the coordinates of powers, and the table's multiplication matrix has the algebra trace as its trace. The table contraction [equals the weighted Hermite matrix](https://taucetiproject.org/docs/TauCeti/RingTheory/Trace/MultiplicationTable.html#TauCeti.MultiplicationTable.hermiteMatrix_eq_weightedHermiteMatrix), so that matrix can be computed from structure constants alone. Two things are still to come: the base-change statement for the Hermite matrix, and the Tarski query as a signature, which is the point of Layer 2.
