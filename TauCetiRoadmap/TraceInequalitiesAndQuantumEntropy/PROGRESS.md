# Progress log: TraceInequalitiesAndQuantumEntropy

An append-only record of what landed on the TraceInequalitiesAndQuantumEntropy roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"b470e560562e23f9ea38b18879cce7bc85772c39","prs":[52223],"roadmap":"TraceInequalitiesAndQuantumEntropy","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
## TraceInequalitiesAndQuantumEntropy: 2026-12-04 to 2026-12-05 (`b470e56` to `2b41f50`)

The first section of Layer 1 landed whole in a single pull request (TauCeti#52223). [Peierls's inequality](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Trace/MonotoneConvex.html#TauCeti.sum_le_re_trace_cfc) says that for `f` convex on `I` and a Hermitian `A` with spectrum in `I`, summing `f` over the diagonal entries of `A` in any orthonormal basis gives at most `Tr f(A)`. Alongside it come the [monotonicity of trace functions](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Trace/MonotoneConvex.html#TauCeti.re_trace_cfc_le_of_le), where `A ≤ B` in the Loewner order gives `Tr f(A) ≤ Tr f(B)` for monotone `f`, and the [convexity of trace functions](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Trace/MonotoneConvex.html#TauCeti.convexOn_re_trace_cfc), which makes `A ↦ Tr f(A)` convex on Hermitian matrices with spectrum in `I` when `f` is convex there. All three carry the names and hypotheses the roadmap set out for them.

Underneath is the easy half of the Schur–Horn picture, in a doubly stochastic form: [the real diagonal of `Uᴴ A U` is the image of the eigenvalues of `A` under a doubly stochastic matrix](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/UnitaryGroup/SchurHorn.html#Matrix.IsHermitian.exists_mem_doublyStochastic_re_diag_eq_mulVec). A companion lemma says those diagonal entries stay in any convex set that contains the spectrum. The Klein-type inequalities and the Gibbs variational principle, the other two sections of Layer 1, are not in this window.
