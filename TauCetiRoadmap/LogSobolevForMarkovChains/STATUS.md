<!--tauceti-status:v1 {"roadmap":"LogSobolevForMarkovChains","to_sha":"938c60721c6ee6634b29adb1984d9e623ac4fb29","ts":"2026-12-06T22:09:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the logarithmic Sobolev constant and 2α ≤ γ are not in the material; it is unclear whether the existing entropy matches 1.1","state":"unassessed"},{"id":"Layer 2","remaining":"the two-point constant, the redrawing chain, α = min_i w_i α_i and its spectral-gap analogue, the cube example","state":"partial"},{"id":"Layer 3","remaining":"the heat semigroup and L^q norms, Gross's theorem, the mixing bound","state":"untouched"}],"readme_sha":"f0afec4511f399587e83f43a60cd4c0792010a574d3d4b18f4f8b9a973e29489","roadmap":"LogSobolevForMarkovChains","to_sha":"938c60721c6ee6634b29adb1984d9e623ac4fb29"}-->
# Status: LogSobolevForMarkovChains

This file documents the status of the LogSobolevForMarkovChains roadmap up until `938c607` (2026-12-06T22:09:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap's first result is tensorization of the logarithmic Sobolev inequality for weighted coordinate chains, stated as an inequality at a fixed constant. The logarithmic Sobolev constant, the two-point and redrawing-chain computations and all of Layer 3 (the heat semigroup, Gross's theorem and the mixing bound) do not appear in the material.

### Named results

- **Tensorization of the logarithmic Sobolev inequality**: under a product of probability measures, the weighted coordinate chain satisfies `a · Ent(f²) ≤ E(f)` for every `f` exactly when every factor satisfies it after its rate is scaled by `w i` ([`forall_mul_entropy_sq_le_dirichletForm_coordinateKernel_iff`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Product/LogSobolev.html#ProbabilityTheory.Kernel.forall_mul_entropy_sq_le_dirichletForm_coordinateKernel_iff); TauCeti#54586).
- **Splitting of the product Dirichlet form**: the energy of the coordinate chain under the product law is the weighted sum of the coordinate energies, averaged over the other coordinates ([`dirichletForm_coordinateKernel`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Product/LogSobolev.html#ProbabilityTheory.Kernel.dirichletForm_coordinateKernel)). This is the first item of the roadmap's 2.3.

### Notable definitions and infrastructure

- **The coordinate kernel** ([`coordinateKernel`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Product/LogSobolev.html#ProbabilityTheory.Kernel.coordinateKernel)): the product chain of 2.3, which updates coordinate `i` by its own kernel at rate `w i`. It is a Markov kernel when the weights sum to one, and it is the object every product statement of Layer 2 is about.
- **Linearity of the Dirichlet form in the kernel** ([`dirichletForm_of_apply_eq_sum_smul`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/DirichletForm.html#ProbabilityTheory.Kernel.dirichletForm_of_apply_eq_sum_smul)): for a finite nonnegative combination of kernels, the Dirichlet form is the same combination of their forms. The splitting above uses it, and it applies to any mixture of chains.

### Roadmap coverage

Layer 2 is partial. Within 2.3, the splitting of the Dirichlet form and tensorization at a fixed constant are proved. What 2.3 still lacks is the statement `α = min_i w_i α_i` about the constant itself (with its hypothesis that no factor law is a point mass), the companion statement for the spectral gap, and the cube example. The two-point constant (2.1) and the redrawing chain (2.2) have not landed. Layer 1 cannot be judged from the material. An entropy functional and a Dirichlet form already exist in Tau Ceti, and the new theorem is stated in terms of them. But the logarithmic Sobolev constant and the comparison `2α ≤ γ` do not appear, and it is not established that the existing definitions match 1.1. Layer 3 is untouched.

## The frontier

- **Tensorization of the constant**: define `logSobolevConstant` (1.2) and derive `α = min_i w_i α_i` from the fixed-constant equivalence. The `≤` direction comes from functions of one coordinate, which already have a formula for their Dirichlet form, and the point-mass hypothesis is needed to handle the junk values. The spectral-gap analogue and the cube's `α = 1/(2n)` would follow the same way.
- **The logarithmic Sobolev constant and `2α ≤ γ`**: the definition and the comparison with the spectral gap in 1.2, together with a check that the existing entropy matches `Ent_π(f²)` as defined in 1.1.
- **The two-point constant**: define `c(p)` and prove the formula for every kernel on `Bool` (2.1), which is the input to the redrawing chain.
- **The redrawing chain and `c(π_min) γ ≤ α`**: the constant of the redrawing chain (2.2). It depends on 2.1 and on the reduction to two points, which the cited sources only refer to the literature for.
- **Gross's theorem**: the heat semigroup and weighted `L^q` norms (3.1), then the equivalence between the inequality and hypercontractivity (3.2) and the mixing bound (3.3). None of this has begun, and all of it needs the constant from 1.2.
