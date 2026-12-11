# Progress log: PositiveDefiniteSequencesAndToeplitzForms

An append-only record of what landed on the PositiveDefiniteSequencesAndToeplitzForms roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"d79d366d29ecec1eb8c515e46ac48185b997d896","prs":[52701,52839],"roadmap":"PositiveDefiniteSequencesAndToeplitzForms","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
## PositiveDefiniteSequencesAndToeplitzForms: 2026-12-04 to 2026-12-05 (`d79d366` to `1b93b9e`)

Sylvester's criterion has landed: [a Hermitian matrix is positive definite exactly when all its leading principal minors are positive](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/PosDef/Sylvester.html#Matrix.posDef_iff_forall_det_leadingMinor_pos), the empty minor included (TauCeti#52839). It is stated over any star-ordered field rather than only for real or complex scalars, and the induction runs through [a bordering step](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/PosDef/Sylvester.html#Matrix.PosDef.posDef_iff_det_pos_of_toBlocks₁₁): a Hermitian matrix whose leading block is positive definite, bordered by at most one row and column, is positive definite exactly when its determinant is positive. The semidefinite counterpart through all principal minors is not yet there.

On the Toeplitz side, [Toeplitz sections](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Toeplitz.html#TauCeti.toeplitzSection) of a sequence on the integers are now defined, with the basic facts that a leading block of a section is a smaller section and that each section is a principal submatrix of the full difference kernel. With these comes the first characterisation the roadmap asks for: [a sequence is positive definite exactly when every Toeplitz section is positive semidefinite](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Toeplitz.html#TauCeti.isPositiveDefiniteSub_iff_forall_posSemidef_toeplitzSection). Moment sequences of measures on the circle, Toeplitz determinants and the finitely atomic case are still to come.
