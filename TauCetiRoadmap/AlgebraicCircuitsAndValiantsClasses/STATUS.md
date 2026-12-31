<!--tauceti-status:v1 {"roadmap":"AlgebraicCircuitsAndValiantsClasses","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31","ts":"2026-12-23T15:06:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"homogenization with s(d+1)^2+1 gates and the Baur-Strassen 5s+2 gradient circuit","state":"untouched"},{"id":"Layer 3","remaining":"Glynn's formula (3.2), both the normalised and the full sign-vector identity, without dividing by 2","state":"partial"},{"id":"Layer 4","remaining":"determinant circuits of size 4(n+1)^4, detFamily in VP, universality of det and perm for formulas","state":"untouched"},{"id":"Layer 5","remaining":"the Mignon-Ressayre bound m^2 \u003c= 2n","state":"untouched"}],"readme_sha":"9f54fc8c2d9c6bd4fa42429cd0a6251bad83c83f990edaa5ad0b18edface9921","roadmap":"AlgebraicCircuitsAndValiantsClasses","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31"}-->
# Status: AlgebraicCircuitsAndValiantsClasses

This file documents the status of the AlgebraicCircuitsAndValiantsClasses roadmap up until `ab545a0` (2026-12-23T15:06:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: the circuit model, Valiant's classes VP and VNP, and their closure under subset sums and projections. Layer 3 is done except for Glynn's formula: Ryser's formula is proved, and both the permanent and the Hamiltonian cycle polynomial are in VNP. Layers 2, 4 and 5 have not begun.

### Named results

- **The permanent is in VNP** — over every commutative ring, the family of permanents of the generic `n × n` matrices lies in Valiant's class VNP. The witness is Ryser's formula, read as a subset sum ([`TauCeti.permFamily_mem_VNP`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/Permanent.html#TauCeti.permFamily_mem_VNP)).
- **The Hamiltonian cycle polynomial is in VNP** — over every commutative ring, the same holds for the sums over the directed Hamiltonian cycles of the generic matrix. The witness sums over the `0`/`1` matrices and keeps only the permutation matrices ([`TauCeti.hcFamily_mem_VNP`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/HamCycle.html#TauCeti.hcFamily_mem_VNP)).
- **Ryser's formula** — over any commutative ring, the permanent of an `n × n` matrix is `Σ_S (−1)^(n−|S|) ∏_i Σ_{j∈S} A i j`, summed over column subsets `S` ([`Matrix.permanent_eq_sum_powerset`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Permanent/Ryser.html#Matrix.permanent_eq_sum_powerset)).
- **Closure of VP and VNP under projections and subset sums** — substituting variables and constants into a family in either class, with polynomially bounded reindexing, stays in that class. Summing a VNP family over `0`/`1` values of some trailing variables stays in VNP ([`TauCeti.mem_VNP_of_projection`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/Valiant.html#TauCeti.mem_VNP_of_projection), [`TauCeti.mem_VP_of_projection`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/Valiant.html#TauCeti.mem_VP_of_projection), [`TauCeti.mem_VNP_of_subsetSum`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/Valiant.html#TauCeti.mem_VNP_of_subsetSum)).
- **The degree bound for circuits** — a polynomial computed with `s` gates has total degree at most `2^(s−1)`, the bound reached by repeated squaring ([`TauCeti.Computes.totalDegree_le`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/Basic.html#TauCeti.Computes.totalDegree_le)).

### Notable definitions and infrastructure

- **Circuits and their size** — a [circuit](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/Basic.html#TauCeti.Circuit) places one gate at each position, and [`Computes f s`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/Basic.html#TauCeti.Computes) says that `f` appears in a circuit with exactly `s` gates, inputs included. Gate counts for sums, products, finite sums and products, negation and subtraction are all explicit. Every size bound in the later layers is stated in these terms. [`ComputesAll`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/Basic.html#TauCeti.ComputesAll), one circuit for a whole family, is what the Baur–Strassen statement will use.
- **Valiant's classes** — [`VP`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/Valiant.html#TauCeti.VP) bounds the number of variables, the degree and the circuit size by one polynomial with natural coefficients. [`VNP`](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/Valiant.html#TauCeti.VNP) takes [subset sums](https://taucetiproject.org/docs/TauCeti/Computability/AlgebraicCircuit/Valiant.html#TauCeti.subsetSum) of VP families.
- **The permutation-matrix indicator** — [a polynomial](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Permutation.html#Matrix.permIndicator) in the entries of a square matrix that is `1` on permutation matrices and `0` on every other `0`/`1` matrix, computed with `12(m + 1)³` gates. With it, a sum over permutations becomes a subset sum, which is how the Hamiltonian cycle witness is built. The [Hamiltonian cycle sum](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/HamCycleSum.html#Matrix.hamCycleSum) itself is defined over the permutations that are a single cycle through every index.

### Roadmap coverage

Layer 1 is done (1.1 and 1.2). Layer 3 is partial. Ryser's formula (3.1), the permanent and Hamiltonian cycle families (3.3) and their membership in VNP (3.4) are proved, as is the side remark that determinant and permanent agree in characteristic two ([`Matrix.det_eq_permanent_of_charTwo`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Permanent/CharTwo.html#Matrix.det_eq_permanent_of_charTwo)). Glynn's formula (3.2) is not in the tree index. Layers 2, 4 and 5 are untouched. A search of the tree index finds no homogenization or Baur–Strassen circuit, no determinant circuit or `detFamily`, no `Formula` type for 4.2, and no Mignon–Ressayre bound.

## The frontier

- **Glynn's formula (3.2)** — both identities, the one normalised at a fixed index `i₀` with factor `2^(n−1)` and the one over all sign vectors with factor `2^n`, over every commutative ring and without dividing by `2`. Nothing else in the roadmap is needed. It is the last item of Layer 3.
- **Homogenization (2.1)** — one circuit with `s(d + 1)² + 1` homogeneous gates computing the components of degrees `0, …, d`. It needs only the circuit model, which is in place.
- **Baur–Strassen (2.2)** — one circuit with `5s + 2` gates computing `f` and all its partial derivatives, by reverse accumulation. `ComputesAll` already provides the statement's shape.
- **The determinant is in VP (4.1)** — `detFamily`, the clow-sequence circuit with `4(n + 1)⁴` gates, and `detFamily R ∈ VP R`.
- **Formula universality and Mignon–Ressayre (4.2, 5.1)** — the `Formula` type with permanent and determinant representations of sides `s + 1` and `s + 2`, and the bound `m² ≤ 2n`. Layer 5 depends on no other layer.
