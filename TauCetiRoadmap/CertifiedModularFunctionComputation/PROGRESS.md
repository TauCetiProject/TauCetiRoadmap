# Progress log: CertifiedModularFunctionComputation

An append-only record of what landed on the CertifiedModularFunctionComputation roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"7d070ed5ab913fe6434b95435b658c942a5a7f49","prs":[61675],"roadmap":"CertifiedModularFunctionComputation","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239"}-->
## CertifiedModularFunctionComputation: 2026-12-19 to 2026-12-21 (`7d070ed` to `08f33bc`)

This window added coefficient uniqueness at the cusp: [two power series in the same positive-width q-parameter that sum to the same function eventually at i∞ have equal coefficients at every index](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/QExpansion/CoefficientUniqueness.html#TauCeti.UpperHalfPlane.coeff_eq_of_hasSum_qParam_atImInfty) (TauCeti#61675). This is the "same-object full-sum coefficient bridge" of Layer 4. It lets an exact formal identity, such as an Euler product or a recurrence with natural coefficients, become a statement about the Fourier coefficients of the function itself, with no numerical approximation involved. Behind it are general facts about scalar power series from the same pull request: [uniqueness from a common sum on a punctured neighbourhood of zero](https://taucetiproject.org/docs/TauCeti/Analysis/Analytic/OfScalars.html#FormalMultilinearSeries.ofScalars_coeff_eq_of_hasSum_nhdsNE) over any complete nontrivially normed field, [uniqueness on a disc](https://taucetiproject.org/docs/TauCeti/Analysis/Analytic/OfScalars.html#TauCeti.eq_of_forall_norm_lt_hasSum_mul_pow), and the fact that [convergence at a point bounds the radius of convergence below](https://taucetiproject.org/docs/TauCeti/Analysis/Analytic/OfScalars.html#FormalMultilinearSeries.le_radius_ofScalars_of_summable_at).

Some things are still missing. The bridge is scalar and works in the bare q-parameter. Stripping the exponential gauge, tracking the finite principal part and passing to vector-valued components in a fixed basis are still left to whoever applies it. Nothing in this window touches the collocation layers: the horocycle norm bound, the residual of the finite system and the injectivity certificate.
