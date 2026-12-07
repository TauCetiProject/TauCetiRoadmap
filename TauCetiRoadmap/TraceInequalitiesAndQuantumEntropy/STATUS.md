<!--tauceti-status:v1 {"roadmap":"TraceInequalitiesAndQuantumEntropy","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2 Klein-type inequalities (generalized, derivative form, equality case) and 1.3 Gibbs variational principle and Peierls–Bogoliubov","state":"partial"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"}],"readme_sha":"65b88e47c28e3e6196e224109e3acfef8b762f9ba08c4c7abb9e7a90d5bf1394","roadmap":"TraceInequalitiesAndQuantumEntropy","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: TraceInequalitiesAndQuantumEntropy

This file documents the status of the TraceInequalitiesAndQuantumEntropy roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Section 1.1 of Layer 1, on monotone and convex trace functions, is done, with Peierls's inequality as its headline. The rest of Layer 1 (the Klein-type inequalities and Gibbs states) is not established here. Nothing in the evidence for this report touches Layers 2–5. This is the roadmap's first report, so earlier work, if there was any, is not covered.

### Named results

- **Peierls's inequality**: for `f` convex on `I` and a Hermitian `A` with spectrum in `I`, `∑ᵢ f(⟨uᵢ, A uᵢ⟩) ≤ Tr f(A)` for the columns `uᵢ` of any unitary. ([`sum_le_re_trace_cfc`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Trace/MonotoneConvex.html#TauCeti.sum_le_re_trace_cfc))
- **Monotonicity of trace functions**: if `f` is monotone on `I` and `A ≤ B` in the Loewner order, with both spectra in `I`, then `Tr f(A) ≤ Tr f(B)`. ([`re_trace_cfc_le_of_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Trace/MonotoneConvex.html#TauCeti.re_trace_cfc_le_of_le))
- **Convexity of trace functions**: if `f` is convex on `I`, then `A ↦ Tr f(A)` is convex on Hermitian matrices with spectrum in `I`. ([`convexOn_re_trace_cfc`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Trace/MonotoneConvex.html#TauCeti.convexOn_re_trace_cfc))

### Notable definitions and infrastructure

- **Schur's averaging in doubly stochastic form**: the real parts of the diagonal of `Uᴴ A U` are the eigenvalues of `A` pushed through a doubly stochastic matrix. This is the easy half of Schur–Horn, and it turns diagonal-entry inequalities into scalar Jensen arguments. ([`exists_mem_doublyStochastic_re_diag_eq_mulVec`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/UnitaryGroup/SchurHorn.html#Matrix.IsHermitian.exists_mem_doublyStochastic_re_diag_eq_mulVec))
- **Diagonal entries stay in the spectral hull**: the diagonal entries of `Uᴴ A U` lie in any convex set that contains the spectrum of `A`, which is what lets `f` be applied to them in Peierls's inequality. ([`re_diag_conjTranspose_mul_mul_mem`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/UnitaryGroup/SchurHorn.html#Matrix.IsHermitian.re_diag_conjTranspose_mul_mul_mem))

### Roadmap coverage

Layer 1 is partial: Section 1.1 is done, with all three of its headlines under the roadmap's own names (TauCeti#52223). Sections 1.2 (the generalized Klein inequality, its derivative form, and the equality case of Klein's inequality) and 1.3 (the Gibbs variational principle and Peierls–Bogoliubov) are not established here. For Layers 2 (perspectives, Lieb and Ando, joint convexity of `D`), 3 (data processing, Pinsker, Holevo), 4 (purifications, Araki–Lieb, Fannes–Audenaert) and 5 (compound matrices, Cordes, Araki–Lieb–Thirring), the supplied material shows no work, and it cannot rule out earlier work. They are recorded as unassessed, not untouched.

## The frontier

- **The generalized Klein inequality and its derivative form** (1.2): what remains is the double-sum argument over two eigenbases, which runs through Tau Ceti's existing trace formula for a product of two matrix functions. The derivative form then follows from the supporting-line inequality.
- **The equality case of Klein's inequality** (1.2): `D(ρ ‖ σ) = Tr ρ - Tr σ` iff `ρ = σ`. Proving it means handling the kernel condition in the same double sum. It is the step that unlocks 1.3.
- **The Gibbs variational principle and Peierls–Bogoliubov** (1.3): both follow from Tau Ceti's Klein inequality and the equality case above, so they become reachable once 1.2 is done.
- **The Cordes inequality** (5.2): Layer 5 may be built right after Layer 1, but the spectral radius form needs the operator monotonicity of `t^s` from OperatorMonotoneFunctionsAndMatrixMeans, Section 2.6, and the Araki–Lieb–Thirring step also needs the compound matrices of PadicMeasuresIwasawaAlgebras, Section 6.4.
- **The operator perspective theorem** (2.1): Layer 2 is the roadmap's engine, and it is gated on the Jensen and Choi–Davis–Jensen inequalities and operator means of OperatorMonotoneFunctionsAndMatrixMeans (Sections 2.2, 2.3, 5.1). Their status is not established here.
