<!--tauceti-status:v1 {"roadmap":"AlgebraicCircuitsAndValiantsClasses","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"4.2: the Formula type and universality, permanent of side s+1 and determinant of side s+2 with projection entries","state":"partial"},{"id":"Layer 5","remaining":"the Mignon-Ressayre bound m^2 \u003c= 2n (sq_le_two_mul_of_det_eq_permanent)","state":"untouched"}],"readme_sha":"9f54fc8c2d9c6bd4fa42429cd0a6251bad83c83f990edaa5ad0b18edface9921","roadmap":"AlgebraicCircuitsAndValiantsClasses","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: AlgebraicCircuitsAndValiantsClasses

This file documents the status of the AlgebraicCircuitsAndValiantsClasses roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1, 2 and 3 are done: the circuit model and Valiant's classes, homogenization and Baur–Strassen, and the permanent and Hamiltonian cycle polynomial with Ryser's and Glynn's formulas and their membership in VNP. Layer 4 is partial, with the determinant in VP but nothing yet on formulas. Layer 5, the Mignon–Ressayre bound, has not begun.

### Named results

- **The Baur–Strassen theorem** — over any commutative semiring, if `f` is computed with `s` gates, one circuit with `5s + 2` gates computes `f` and all its partial derivatives. It is proved by reverse-mode differentiation through per-gate adjoints ([`TauCeti.computesAll_pderiv`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/BaurStrassen.html#TauCeti.computesAll_pderiv)).
- **The determinant is in VP** — over every commutative ring the generic `n × n` determinant is computed with `4(n + 1)⁴` gates, and the determinant family lies in VP. The circuit computes the coefficients of `det(1 − XA)` through the adjugate of `1 − XA`, not through clow sequences ([`TauCeti.computes_det_and_detFamily_mem_VP`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/Determinant.html#TauCeti.computes_det_and_detFamily_mem_VP)).
- **The permanent is in VNP** — over every commutative ring the family of permanents of generic matrices lies in VNP, with Ryser's formula as the subset-sum witness ([`TauCeti.permFamily_mem_VNP`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/Permanent.html#TauCeti.permFamily_mem_VNP)). The Hamiltonian cycle polynomial is in VNP too ([`TauCeti.hcFamily_mem_VNP`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/HamCycle.html#TauCeti.hcFamily_mem_VNP)).
- **Glynn's formula** — the permanent as a signed sum over column sign vectors of the product of the signed row sums. It is proved both with one sign fixed and over all signs ([`Matrix.permanent_glynn`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Permanent/Glynn.html#Matrix.permanent_glynn), [`Matrix.permanent_glynn_all`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Permanent/Glynn.html#Matrix.permanent_glynn_all)). The route goes through a signed polarization identity for multilinear maps.
- **Circuit homogenization** — a circuit of size `s` for `f` yields one circuit with exactly `s(d + 1)² + 1` gates computing the homogeneous components of `f` in degrees `0, …, d` ([`TauCeti.Computes.exists_homogeneous_circuit`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/Homogenization.html#TauCeti.Computes.exists_homogeneous_circuit)).

### Notable definitions and infrastructure

- **Circuits and their size** — a [circuit](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/Basic.html#TauCeti.Circuit) has one gate at each position. [`Computes f s`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/Basic.html#TauCeti.Computes) and [`ComputesAll`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/Basic.html#TauCeti.ComputesAll) count every gate, inputs included. This is why every size bound in the roadmap is an exact natural number.
- **Valiant's classes** — [`VP`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/Valiant.html#TauCeti.VP) bounds variables, degree and circuit size by one polynomial. [`VNP`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/Valiant.html#TauCeti.VNP) takes [subset sums](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/Valiant.html#TauCeti.subsetSum) of VP families. Both are closed under projections, for example [`TauCeti.mem_VNP_of_projection`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/Valiant.html#TauCeti.mem_VNP_of_projection).
- **Extending a circuit** — lemmas that price new outputs on top of a circuit whose values are kept. One of them, [`TauCeti.Circuit.exists_extend_family`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/Extension.html#TauCeti.Circuit.exists_extend_family), charges `t` gates per output of a family. The gate count for the determinant is assembled from these lemmas.

### Roadmap coverage

Layer 1 (1.1, 1.2) is done. Layer 2 is done: homogenization (2.1) and Baur–Strassen (2.2) with the README's exact constants. Layer 3 is done: Ryser (3.1), Glynn (3.2), the two families (3.3) and their VNP membership (3.4). Layer 4 is partial. The determinant circuit and `detFamily ∈ VP` (4.1) are proved. For 4.2, the tree index has no `Formula` type for polynomials and no `exists_permanent_eq_eval` or `exists_det_eq_eval`. Layer 5 is untouched: a search finds no `sq_le_two_mul_of_det_eq_permanent` or other Mignon–Ressayre statement.

## The frontier

- **Formulas and permanent universality (4.2)** — define `Formula`, its evaluation and its size. Then show that every formula of size `s` is the permanent of a matrix of projection entries of side at most `s + 1`, over a commutative semiring. Only Layer 1 is needed.
- **Determinant universality (4.2)** — the same over a commutative ring, with the determinant and side at most `s + 2`. It follows the same path-graph construction as the permanent case and closes Layer 4.
- **The Mignon–Ressayre bound (5.1)** — if the generic `m × m` permanent is the determinant of an `n × n` matrix of polynomials of degree at most one, over a field of characteristic `0` or at least `m`, then `m² ≤ 2n`. This depends on no other layer. The substance is the Hessian rank computation, which the README's route works out in full.
