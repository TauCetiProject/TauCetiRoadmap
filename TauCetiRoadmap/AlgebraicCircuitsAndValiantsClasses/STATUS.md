<!--tauceti-status:v1 {"roadmap":"AlgebraicCircuitsAndValiantsClasses","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2: closure of VP and VNP under subset sums and projections (mem_VNP_of_subsetSum, mem_VP_of_projection, mem_VNP_of_projection)","state":"partial"},{"id":"Layer 2","remaining":"homogenization with s(d+1)^2+1 gates and the Baur-Strassen 5s+2 gradient circuit","state":"untouched"},{"id":"Layer 3","remaining":"Glynn's formula, hamCycleSum and the permanent/Hamiltonian cycle families, and their membership in VNP","state":"partial"},{"id":"Layer 4","remaining":"determinant circuits of size 4(n+1)^4, detFamily in VP, universality of det and perm for formulas","state":"untouched"},{"id":"Layer 5","remaining":"the Mignon-Ressayre bound m^2 \u003c= 2n","state":"untouched"}],"readme_sha":"9f54fc8c2d9c6bd4fa42429cd0a6251bad83c83f990edaa5ad0b18edface9921","roadmap":"AlgebraicCircuitsAndValiantsClasses","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: AlgebraicCircuitsAndValiantsClasses

This file documents the status of the AlgebraicCircuitsAndValiantsClasses roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The circuit model and Valiant's classes VP and VNP are defined, and their basic API is proved. Ryser's formula for the permanent is also proved. Nothing else has landed: the closure of VP and VNP, Glynn's formula, the membership of the permanent in VNP, homogenization and Baur–Strassen, the determinant layer, and the Mignon–Ressayre bound all remain.

### Named results

- **Ryser's formula** — over any commutative ring, the permanent of an `n × n` matrix is `Σ_S (−1)^(n−|S|) ∏_i Σ_{j∈S} A i j`, summed over column subsets `S`. This is the identity the VNP witness for the permanent is built on ([`Matrix.permanent_eq_sum_powerset`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Permanent/Ryser.html#Matrix.permanent_eq_sum_powerset)).
- **Circuits are straight-line programs** — a polynomial is computed with `s` gates exactly when it occurs among the first `s` entries of a sequence in which each entry is a variable, a constant, or the sum or product of two earlier entries ([`TauCeti.computes_iff_exists_seq`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/Basic.html#TauCeti.computes_iff_exists_seq)).
- **The degree bound for circuits** — a polynomial computed with `s` gates has total degree at most `2^(s−1)`, the bound attained by repeated squaring ([`TauCeti.Computes.totalDegree_le`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/Basic.html#TauCeti.Computes.totalDegree_le)).
- **VP is contained in VNP** — every family in VP is its own subset sum over no extra variables ([`TauCeti.VP_subset_VNP`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/Valiant.html#TauCeti.VP_subset_VNP)).

### Notable definitions and infrastructure

- **Circuits and their size** — a [circuit](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/Basic.html#TauCeti.Circuit) places one gate at each position, and [`Computes f s`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/Basic.html#TauCeti.Computes) records that `f` appears in a circuit with exactly `s` gates, inputs included. Sums and products cost `s + t + 1` gates, and substituting variables or constants does not increase the gate count. Every explicit size bound in the later layers is stated in these terms.
- **Valiant's classes** — [`VP`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/Valiant.html#TauCeti.VP) bounds the number of variables, the degree and the circuit size by one polynomial with natural coefficients. [`VNP`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/Valiant.html#TauCeti.VNP) takes [subset sums](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/Valiant.html#TauCeti.subsetSum) of VP families over `0`/`1` assignments to trailing variables.
- **Polynomial bounds** — evaluation over canonically ordered semirings is [monotone](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Eval/Monotone.html#Polynomial.eval_monotone). This is the comparison the closure proofs of 1.2 use to compose bounding polynomials.

### Roadmap coverage

Layer 1 is partial: everything in 1.1 is proved, including the definitions, monotonicity in the gate count, the straight-line characterisation, sums and products, substitution, the degree bound, and VP ⊆ VNP. None of 1.2 has landed, so the closure of VP and VNP under subset sums and projections is still open. Layer 3 is partial: Ryser's formula (3.1) is done, but Glynn's formula (3.2), the Hamiltonian cycle sum and the permanent and Hamiltonian cycle families (3.3), and their membership in VNP (3.4) are not. Layers 2, 4 and 5 are untouched: homogenization, Baur–Strassen, the determinant in VP, universality of determinants and permanents for formulas, and the Mignon–Ressayre bound.

## The frontier

- **Closure of VP and VNP (1.2)** — prove `mem_VNP_of_subsetSum`, `mem_VP_of_projection` and `mem_VNP_of_projection`. The circuit-side inputs are in place: the substitution lemmas and the monotonicity of evaluation.
- **The permanent is in VNP (3.3–3.4)** — define `hamCycleSum`, `permFamily` and `hcFamily`, then build the witnesses for both families with explicit gate counts. The permanent witness rests on Ryser's formula, which is now available. The Hamiltonian cycle witness also needs the permutation-matrix indicator and the cycle-type argument.
- **Glynn's formula (3.2)** — both identities, at a fixed index `i₀` and over all sign vectors, over every commutative ring without dividing by `2`. It depends on nothing else in the roadmap.
- **Homogenization and Baur–Strassen (Layer 2)** — the `s(d + 1)² + 1` homogeneous circuit and the `5s + 2` gradient circuit. Both depend only on 1.1, which is done.
- **The determinant is in VP (4.1)** — the clow-sequence circuit of size `4(n + 1)⁴` and `detFamily R ∈ VP R`. The universality theorems of 4.2 and the Mignon–Ressayre bound of Layer 5 lie beyond it, and neither has begun.
