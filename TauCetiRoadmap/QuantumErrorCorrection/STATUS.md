<!--tauceti-status:v1 {"roadmap":"QuantumErrorCorrection","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30","ts":"2026-12-09T14:54:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Pauli weight and its subadditivity (1.4); operators acting on a set of qubits lie in the span of Paulis supported there (1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"76f1e5045beca50e83f5cdf97b7b17c1d149379b51c91ac0a7b4d0d126234f41","roadmap":"QuantumErrorCorrection","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30"}-->
# Status: QuantumErrorCorrection

This file documents the status of the QuantumErrorCorrection roadmap up until `03c4c88` (2026-12-09T14:54:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the algebra of Pauli operators, is mostly done: the product and commutation rules and the Pauli basis are proved, but weight and the locality lemma are not. Layers 2 to 5, covering Knill–Laflamme, stabilizer codes, CSS codes and the two bounds, have not begun.

### Named results

- **The Pauli product rule** — `X(a)Z(b) · X(a')Z(b') = (−1)^(b·a') X(a + a')Z(b + b')`, the identity every later computation with Pauli errors reduces to ([`pauliOp_mul_pauliOp`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Quantum/Pauli.html#TauCeti.pauliOp_mul_pauliOp)).
- **The Pauli commutation criterion** — two Pauli operators commute exactly when the binary symplectic form vanishes on their labels, and anticommute otherwise ([`commute_pauliOp_iff`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Quantum/Pauli.html#TauCeti.commute_pauliOp_iff), [`pauliOp_mul_pauliOp_eq_neg_iff`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Quantum/Pauli.html#TauCeti.pauliOp_mul_pauliOp_eq_neg_iff)).
- **Trace orthogonality of the Pauli operators** — `tr((X(a)Z(b))† X(a')Z(b'))` is `2^n` on the diagonal and `0` off it, which yields their linear independence ([`trace_conjTranspose_pauliOp_mul_pauliOp`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Quantum/Pauli.html#TauCeti.trace_conjTranspose_pauliOp_mul_pauliOp)).
- **Pauli operators as Schrödinger operators** — up to the sign `(−1)^(a·b)`, each `X(a)Z(b)` is an operator of the polarized Schrödinger representation of the Heisenberg group of the dot product over `𝔽₂`, a link the roadmap did not ask for ([`pauliOp_eq_smul_toMatrix'_polarizedSchroedinger`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Quantum/Pauli.html#TauCeti.pauliOp_eq_smul_toMatrix'_polarizedSchroedinger)).

### Notable definitions and infrastructure

- **The Pauli operators** ([`pauliOp`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Quantum/Pauli.html#TauCeti.pauliOp)) — defined on qubits indexed by an arbitrary finite type rather than only `Fin n`. They are unitary, `X(a)Z(b)` is Hermitian exactly when `a·b = 0`, and the rescaled `i^(a·b) X(a)Z(b)` is a Hermitian involution, which is what stabilizer groups will be built from.
- **The binary symplectic form** ([`symplecticForm`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Quantum/Pauli.html#TauCeti.symplecticForm)) — proved symmetric and alternating, so it is ready to define the isotropic subspaces that Layer 3 attaches to stabilizer groups.
- **The Pauli basis** ([`pauliBasis`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Quantum/Pauli.html#TauCeti.pauliBasis)) — the `4^n` Pauli operators as a basis of all operators, with each coordinate given by a normalized trace. This is the expansion that the Knill–Laflamme distance results and the Singleton bound rely on.

### Roadmap coverage

Layer 1 is partial. Items 1.1 (product rule, adjoint, unitarity, Hermitian criterion) and 1.2 (symplectic form and commutation) are done. Item 1.3 is done apart from the lemma that an operator acting only on a set `A` of qubits is a combination of Paulis supported in `A`; independence and spanning are proved as separate statements rather than the README's combined one. Item 1.4, Pauli weight, has not started. Layers 2, 3, 4 and 5 are untouched.

## The frontier

- **Pauli weight (1.4)** — define the weight of `X(a)Z(b)`, prove it vanishes only at `(0, 0)` and is subadditive under products, and prove the splitting of a weight-`t₁ + t₂` Pauli. This is small, and 2.3, 4.2 and 5.1 all depend on it.
- **Locality in the Pauli basis (rest of 1.3)** — an operator `M ⊗ 1` acting on qubits `A` is a combination of Paulis supported in `A`. The Singleton bound needs it, and trace orthogonality plus the basis coordinates should give it directly.
- **The Knill–Laflamme theorem (2.1–2.2)** — define detectable errors and correctable families, then prove `isCorrectable_iff`. This works over any finite index type and needs nothing from Layer 1, so it can proceed in parallel; the converse direction needs the diagonalization of the matrix `c`.
- **Stabilizer codes (3.1–3.2)** — the code of a Pauli group without `−1` has dimension `2^n / |G|`, and its symplectic image is isotropic. Its prerequisites (1.1–1.3) are now in place.
- **The quantum Singleton bound (5.2)** — this needs 2.3 and the locality lemma, together with Tau Ceti's partial traces, so it sits behind both items above.
