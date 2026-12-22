<!--tauceti-status:v1 {"roadmap":"AlgebraicCircuitsAndValiantsClasses","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760","ts":"2026-12-14T02:32:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"homogenization with s(d+1)^2+1 gates and the Baur-Strassen 5s+2 gradient circuit","state":"untouched"},{"id":"Layer 3","remaining":"Glynn's formula, hamCycleSum and the permanent/Hamiltonian cycle families, and their membership in VNP","state":"partial"},{"id":"Layer 4","remaining":"determinant circuits of size 4(n+1)^4, detFamily in VP, universality of det and perm for formulas","state":"untouched"},{"id":"Layer 5","remaining":"the Mignon-Ressayre bound m^2 \u003c= 2n","state":"untouched"}],"readme_sha":"9f54fc8c2d9c6bd4fa42429cd0a6251bad83c83f990edaa5ad0b18edface9921","roadmap":"AlgebraicCircuitsAndValiantsClasses","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760"}-->
# Status: AlgebraicCircuitsAndValiantsClasses

This file documents the status of the AlgebraicCircuitsAndValiantsClasses roadmap up until `2255146` (2026-12-14T02:32:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: the circuit model, Valiant's classes VP and VNP, and their closure under subset sums and projections. In Layer 3, Ryser's formula is proved. Glynn's formula, the permanent and Hamiltonian cycle families and their membership in VNP have not begun, and neither have Layers 2, 4 and 5.

### Named results

- **Closure of VNP under subset sums** — summing a VNP family over all `0`/`1` values of some of its trailing variables gives a family in VNP. The same witness works, because two successive subset sums are one subset sum over the combined block ([`TauCeti.mem_VNP_of_subsetSum`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/Valiant.html#TauCeti.mem_VNP_of_subsetSum)).
- **Closure of VP and VNP under projections** — substituting variables and constants into a family in VP (respectively VNP) gives a family in the same class, provided the reindexing and the new number of variables are polynomially bounded ([`TauCeti.mem_VP_of_projection`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/Valiant.html#TauCeti.mem_VP_of_projection), [`TauCeti.mem_VNP_of_projection`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/Valiant.html#TauCeti.mem_VNP_of_projection)).
- **Ryser's formula** — over any commutative ring, the permanent of an `n × n` matrix is `Σ_S (−1)^(n−|S|) ∏_i Σ_{j∈S} A i j`, summed over column subsets `S`. The VNP witness for the permanent is built on this identity ([`Matrix.permanent_eq_sum_powerset`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Permanent/Ryser.html#Matrix.permanent_eq_sum_powerset)).
- **Circuits are straight-line programs** — a polynomial is computed with `s` gates exactly when it occurs among the first `s` entries of a sequence in which each entry is a variable, a constant, or the sum or product of two earlier entries ([`TauCeti.computes_iff_exists_seq`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/Basic.html#TauCeti.computes_iff_exists_seq)).
- **The degree bound for circuits** — a polynomial computed with `s` gates has total degree at most `2^(s−1)`, the bound reached by repeated squaring ([`TauCeti.Computes.totalDegree_le`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/Basic.html#TauCeti.Computes.totalDegree_le)).

### Notable definitions and infrastructure

- **Circuits and their size** — a [circuit](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/Basic.html#TauCeti.Circuit) places one gate at each position. [`Computes f s`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/Basic.html#TauCeti.Computes) records that `f` appears in a circuit with exactly `s` gates, inputs included. Sums and products cost `s + t + 1` gates, and substituting [projection entries](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/Basic.html#TauCeti.IsProjEntry) does not increase the gate count. Every explicit size bound in the later layers is stated in these terms.
- **Valiant's classes** — [`VP`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/Valiant.html#TauCeti.VP) bounds the number of variables, the degree and the circuit size by one polynomial with natural coefficients. [`VNP`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/Valiant.html#TauCeti.VNP) takes [subset sums](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/Valiant.html#TauCeti.subsetSum) of VP families. [VP ⊆ VNP](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/Valiant.html#TauCeti.VP_subset_VNP) is proved.
- **Subset sums commute with substitution** — substituting for the kept variables after a subset sum is the same as substituting first and then summing ([`TauCeti.aeval_subsetSum`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/Valiant.html#TauCeti.aeval_subsetSum)). This is the step the VNP projection theorem uses, and the membership proofs of 3.4 will use it again when they rename the generic matrix.

### Roadmap coverage

Layer 1 is done. All of 1.1 is proved, and 1.2 now is too: closure under subset sums, the VP projection theorem and the VNP projection theorem. Layer 3 is partial. Ryser's formula (3.1) is done, along with the side remark that the determinant and the permanent agree in characteristic two ([`Matrix.det_eq_permanent_of_charTwo`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Permanent/CharTwo.html#Matrix.det_eq_permanent_of_charTwo)). Glynn's formula (3.2), `hamCycleSum` with the permanent and Hamiltonian cycle families (3.3), and their membership in VNP (3.4) have not begun. A search of the tree index finds none of them. Layers 2, 4 and 5 are untouched: homogenization, Baur–Strassen, the determinant circuit and `detFamily ∈ VP`, the universality of determinants and permanents for formulas, and the Mignon–Ressayre bound.

## The frontier

- **The permanent is in VNP (3.3–3.4)** — define `hamCycleSum`, `permFamily` and `hcFamily`, then build the two witnesses with their explicit gate counts. Every input of the permanent case is now in place: Ryser's formula, the closure lemmas and the substitution API. The Hamiltonian cycle case also needs the permutation-matrix indicator and the cycle-type argument.
- **Glynn's formula (3.2)** — both identities, at a fixed index `i₀` and over all sign vectors, over every commutative ring and without dividing by `2`. Nothing else in the roadmap is needed for it.
- **Homogenization and Baur–Strassen (Layer 2)** — the homogeneous circuit with `s(d + 1)² + 1` gates and the gradient circuit with `5s + 2` gates. Both need only 1.1.
- **The determinant is in VP (4.1)** — the clow-sequence circuit with `4(n + 1)⁴` gates, and `detFamily R ∈ VP R`.
- **Formula universality and Mignon–Ressayre (4.2, 5.1)** — the permanent and determinant representations of formulas, and the bound `m² ≤ 2n`. Neither has begun. Layer 5 depends on no other layer.
