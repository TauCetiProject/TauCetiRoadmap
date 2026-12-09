# Progress log: GeometricSatakeAndFusionPartII

An append-only record of what landed on the GeometricSatakeAndFusionPartII roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"838d2f5469cdbfbdf64bc0f61b4b9cae384b0431","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#5865"],"roadmap":"GeometricSatakeAndFusionPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
## GeometricSatakeAndFusionPartII: 2026-11-26 to 2026-12-04 (`838d2f5` to `cf3aa02`)

The first work on this roadmap is linear algebra for the trace symplectic restriction of scalars (§2.8), all from one pull request (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/5865). The central result is [trace transfer and separability](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Transfer.html#LinearMap.nondegenerate_trace_compBilinForm_iff): for a finite extension K/F and a nondegenerate K-bilinear form on a nonzero space, composing with Tr_(K/F) gives a nondegenerate F-form exactly when K/F is separable. This is the README's inseparable counterexample turned into an equivalence. Around it sits a small theory of transferring a form along a functional: [alternating forms stay alternating](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Transfer.html#LinearMap.BilinForm.IsAlt.compBilinForm), and transfer along a nonzero functional is injective and preserves nondegeneracy and left and right separation. A [similitude criterion for transferred orthogonal sums](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Transfer.html#LinearMap.compl₁₂_compBilinForm_pi_piMap_eq_smul_iff) says that a family of K-linear maps scales the traced sum by c in F exactly when each map scales its own summand by the common multiplier c, which is the "one common multiplier" condition of §2.8.

This is the form-level content of §2.8 only. The restriction-of-scalars similitude group embedding built from it is not yet there, and nothing has landed for the local models, Grassmannian embeddings, tubes or nearby cycles, whose carriers the roadmap says are still missing.
