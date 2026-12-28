<!--tauceti-status:v1 {"roadmap":"QuantumErrorCorrection","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf","ts":"2026-12-25T13:38:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"stabilizer groups and codes: the dimension formula, the symplectic image, and the detection criterion","state":"untouched"},{"id":"Layer 4","remaining":"the CSS code with its dimension, coset-state span and distance bound","state":"untouched"},{"id":"Layer 5","remaining":"the quantum Hamming bound for nondegenerate codes and the quantum Singleton bound","state":"untouched"}],"readme_sha":"76f1e5045beca50e83f5cdf97b7b17c1d149379b51c91ac0a7b4d0d126234f41","roadmap":"QuantumErrorCorrection","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf"}-->
# Status: QuantumErrorCorrection

This file documents the status of the QuantumErrorCorrection roadmap up until `a95df79` (2026-12-25T13:38:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are done. The Pauli operators have their algebra, basis, weight and locality, and the Knill–Laflamme theorem is proved both in general and in its bounded-weight form. Stabilizer codes, CSS codes and the quantum Hamming and Singleton bounds, Layers 3 to 5, have not begun.

### Named results

- **The Knill–Laflamme theorem** — a code corrects a family of errors `E_k` exactly when `⟨E_k ψ, E_l φ⟩ = c_kl ⟨ψ, φ⟩` on the code for scalars `c_kl`, or equivalently when every `E_k† E_l` is detectable. It is proved over any finite index type ([`isCorrectable_iff`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Quantum/KnillLaflamme.html#Submodule.isCorrectable_iff), [`isCorrectable_iff_isDetectable`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Quantum/KnillLaflamme.html#Submodule.isCorrectable_iff_isDetectable)).
- **Bounded-weight Knill–Laflamme** — a code corrects every Pauli error of weight at most `t` exactly when it detects every Pauli error of weight at most `2t`. It reduces the general theorem to single Pauli operators through an adjoint product rule ([`isCorrectable_pauliOp_iff`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Quantum/Distance.html#Submodule.isCorrectable_pauliOp_iff)).
- **The Pauli product rule and commutation criterion** — `X(a)Z(b) · X(a')Z(b') = (−1)^(b·a') X(a + a')Z(b + b')`, and two Pauli operators commute exactly when the binary symplectic form vanishes on their labels ([`pauliOp_mul_pauliOp`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Quantum/Pauli.html#TauCeti.pauliOp_mul_pauliOp), [`commute_pauliOp_iff`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Quantum/Pauli.html#TauCeti.commute_pauliOp_iff)).
- **Locality in the Pauli basis** — the operators acting only on a set `A` of qubits are exactly the combinations of Pauli operators supported in `A`. So detecting up to weight `t` means detecting every operator on at most `t` qubits ([`range_localOp`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Quantum/LocalOperator.html#Finset.range_localOp), [`DetectsUpTo.isDetectable_localOp`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Quantum/LocalOperator.html#Submodule.DetectsUpTo.isDetectable_localOp)).
- **Trace orthogonality of the Pauli operators** — `tr((X(a)Z(b))† X(a')Z(b'))` is `2^n` on the diagonal and `0` off it, which gives their linear independence ([`trace_conjTranspose_pauliOp_mul_pauliOp`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Quantum/Pauli.html#TauCeti.trace_conjTranspose_pauliOp_mul_pauliOp)).

### Notable definitions and infrastructure

- **Detectable errors and correctable families** ([`IsDetectable`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Quantum/KnillLaflamme.html#Submodule.IsDetectable), [`IsCorrectable`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Quantum/KnillLaflamme.html#Submodule.IsCorrectable)) — correction is defined through an explicit finite family of Kraus operators. Detection up to weight `t` ([`DetectsUpTo`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Quantum/Distance.html#Submodule.DetectsUpTo)) is the roadmap's notion of distance, which the CSS distance bound and the Singleton bound will be stated in.
- **Local operators** ([`localOp`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Quantum/LocalOperator.html#Finset.localOp)) — `x ⊗ 1` for an operator `x` on a set of qubits. It is identified with the Kronecker product `x ⊗ₖ 1` after splitting the configurations ([`reindex_localOp`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Quantum/LocalOperator.html#Finset.reindex_localOp)), which is how the partial-trace argument of the Singleton bound will reach it.
- **Pauli weight** ([`pauliWeight`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Quantum/Weight.html#TauCeti.pauliWeight)) — the number of qubits on which `X(a)Z(b)` acts nontrivially, with a `Y` error counting once. It is subadditive, splits along sums of weight bounds, and is bounded below by the Hamming weights of `a` and `b`.

### Roadmap coverage

Layers 1 and 2 are done. Items 1.1 to 1.4 are proved, including the locality lemma of 1.3, and so are items 2.1 to 2.3: detection and correction with their API, the Knill–Laflamme theorem, distance, the bounded-weight criterion and its two locality corollaries. Layers 3, 4 and 5 are untouched. A search of the tree finds no stabilizer groups or stabilizer codes, symplectic images, CSS codes or coset states, nondegenerate quantum codes, and no quantum Hamming or Singleton bound.

## The frontier

- **The quantum Hamming bound (5.1)** — define nondegeneracy for Pauli errors of weight at most `t` and prove `dim Q · ∑_{j ≤ t} (n choose j) 3^j ≤ 2^n`. It needs only Layer 1. What remains is the injectivity argument and counting the Pauli operators of weight at most `t`.
- **The quantum Singleton bound (5.2)** — prove `dim Q · 4^t ≤ 2^n` for codes of dimension at least `2` that detect up to weight `t`. Distance and locality, the two inputs it was waiting on, are now proved. The remaining work is the rank comparison of the reduced matrices, using Tau Ceti's partial traces.
- **Stabilizer groups and their codes (3.1)** — define stabilizer groups and their codes and prove `dim (stabilizerCode G) · |G| = 2^n` through the trace of the averaging projection. Trace orthogonality and the product rule, which this needs, are in place.
- **The symplectic image and detection by stabilizer codes (3.2, 3.3)** — the correspondence between stabilizer groups and isotropic subspaces, and the commutation criterion for detection. They depend on 3.1.
- **CSS codes (4.1, 4.2)** — dimension, coset-state spanning set and the distance bound. They wait on Layer 3, and the distance bound also uses the now-complete 2.3.
