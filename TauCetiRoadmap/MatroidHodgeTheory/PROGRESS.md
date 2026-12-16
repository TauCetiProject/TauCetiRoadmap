# Progress log: MatroidHodgeTheory

An append-only record of what landed on the MatroidHodgeTheory roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"21531c466c0093cbed80cfd1815036bbc5afb294","prs":[59500],"roadmap":"MatroidHodgeTheory","to_sha":"e615ac61a44bf1f2784c9f056ba69b98363710c5"}-->
## MatroidHodgeTheory: 2026-12-15 to 2026-12-15 (`21531c4` to `e615ac6`)

The first piece of this roadmap is a linear-algebra lemma, not yet a matroid theorem. It supplies the unimodularity argument the roadmap wants for its flag cones. Take a chain of subsets strictly between I and E, and choose one pivot element in each successive difference. Then the indicator vectors of the chain, together with the coordinate vectors at the remaining elements, form a basis of functions on E modulo constants ([`IsChain.exists_basis_quotient_indicator`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Basis/ChainIndicator.html#IsChain.exists_basis_quotient_indicator), with a `Fin n`-indexed form in [`IsChain.exists_fin_basis_quotient_indicator`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Basis/ChainIndicator.html#IsChain.exists_fin_basis_quotient_indicator)). The proof computes how the determinant changes when each pivot coordinate is replaced by a chain indicator ([`Function.Embedding.det_extend_indicator`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Basis/ChainIndicator.html#Function.Embedding.det_extend_indicator)). A small order-theory lemma picks the pivots as distinct representatives (TauCeti#59500).

These lemmas concern subsets in general. Nothing ties them to flats, and no matroid fan, star or ample cone has been built on them. The rest of the roadmap has not begun: Poincaré-duality algebra signatures, the Hodge theorem, and the intersection-number and log-concavity results.
