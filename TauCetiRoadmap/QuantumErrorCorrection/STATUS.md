<!--tauceti-status:v1 {"roadmap":"QuantumErrorCorrection","to_sha":"b31dc62b2a489c8c1f7904e3002eea3556927c88","ts":"2026-12-17T16:45:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the locality lemma of 1.3: an operator acting only on qubits A is a combination of Pauli operators supported in A","state":"partial"},{"id":"Layer 2","remaining":"2.3: DetectsUpTo and isCorrectable_pauliOp_iff (correcting weight ≤ t iff detecting weight ≤ 2t)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"76f1e5045beca50e83f5cdf97b7b17c1d149379b51c91ac0a7b4d0d126234f41","roadmap":"QuantumErrorCorrection","to_sha":"b31dc62b2a489c8c1f7904e3002eea3556927c88"}-->
# Status: QuantumErrorCorrection

This file documents the status of the QuantumErrorCorrection roadmap up until `b31dc62` (2026-12-17T16:45:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Knill–Laflamme theorem, the first headline theorem, is proved, and the algebra of Pauli operators beneath it is in place, including weight. Two pieces are missing from Layers 1 and 2: the bounded-weight form of Knill–Laflamme and the locality lemma for the Pauli basis. Stabilizer codes, CSS codes and the quantum Hamming and Singleton bounds have not begun.

### Named results

- **The Knill–Laflamme theorem** — a code corrects a family of errors `E_k` exactly when `⟨E_k ψ, E_l φ⟩ = c_kl ⟨ψ, φ⟩` on the code for scalars `c_kl`, or equivalently when every `E_k† E_l` is detectable. It is proved over any finite index type ([`isCorrectable_iff`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Quantum/KnillLaflamme.html#Submodule.isCorrectable_iff), [`isCorrectable_iff_isDetectable`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Quantum/KnillLaflamme.html#Submodule.isCorrectable_iff_isDetectable)).
- **The Pauli product rule** — `X(a)Z(b) · X(a')Z(b') = (−1)^(b·a') X(a + a')Z(b + b')`. Every later computation with Pauli errors reduces to this identity ([`pauliOp_mul_pauliOp`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Quantum/Pauli.html#TauCeti.pauliOp_mul_pauliOp)).
- **The Pauli commutation criterion** — two Pauli operators commute exactly when the binary symplectic form vanishes on their labels, and anticommute otherwise ([`commute_pauliOp_iff`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Quantum/Pauli.html#TauCeti.commute_pauliOp_iff)).
- **Trace orthogonality of the Pauli operators** — `tr((X(a)Z(b))† X(a')Z(b'))` is `2^n` on the diagonal and `0` off it. This gives their linear independence ([`trace_conjTranspose_pauliOp_mul_pauliOp`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Quantum/Pauli.html#TauCeti.trace_conjTranspose_pauliOp_mul_pauliOp)).
- **Splitting a Pauli error by weight** — a Pauli operator of weight at most `t₁ + t₂` is, up to sign, a product of operators of weights at most `t₁` and `t₂`. This is the step that turns correction up to weight `t` into detection up to weight `2t` ([`exists_pauliOp_eq_smul_mul_of_pauliWeight_le_add`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Quantum/Weight.html#TauCeti.exists_pauliOp_eq_smul_mul_of_pauliWeight_le_add)).

### Notable definitions and infrastructure

- **Detectable errors and correctable families** ([`IsDetectable`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Quantum/KnillLaflamme.html#Submodule.IsDetectable), [`IsCorrectable`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Quantum/KnillLaflamme.html#Submodule.IsCorrectable)) — correction is defined through an explicit finite family of Kraus operators. The detectable operators form a [subspace](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Quantum/KnillLaflamme.html#Submodule.detectableOperators), so detection can be checked on a spanning set such as the Pauli basis.
- **The Pauli basis** ([`pauliBasis`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Quantum/Pauli.html#TauCeti.pauliBasis)) — the `4^n` Pauli operators as a basis of all operators, each coordinate given by a normalized trace. The distance results and the Singleton bound expand operators in this basis.
- **Pauli weight** ([`pauliWeight`](https://taucetiproject.org/docs/TauCeti/InformationTheory/Coding/Quantum/Weight.html#TauCeti.pauliWeight)) — the number of qubits on which `X(a)Z(b)` acts nontrivially, with a `Y` error counting once. It is subadditive and bounded below by the Hamming weights of `a` and of `b`, which is the comparison the CSS distance bound will need.

### Roadmap coverage

Layer 1 is done except for one lemma. Items 1.1, 1.2 and 1.4 are complete. Item 1.3 still lacks the lemma that an operator acting only on a set `A` of qubits is a combination of Pauli operators supported in `A`; independence and spanning are proved as separate statements. Layer 2 is done through 2.2: the definitions and API of 2.1 and the Knill–Laflamme theorem are proved. Item 2.3 is missing: it needs a definition of "detects up to `t`" and the bounded-weight correction criterion. Layers 3, 4 and 5 are untouched; the tree contains no stabilizer groups, CSS codes, nondegenerate codes or bounds.

## The frontier

- **Correction of bounded-weight errors (2.3)** — define detection up to weight `t`, and prove that a code corrects all Pauli errors of weight at most `t` exactly when it detects those of weight at most `2t`. Every ingredient is now in place: Knill–Laflamme, the product and adjoint rules, and the weight splitting.
- **The quantum Hamming bound (5.1)** — define nondegeneracy and prove `dim Q · ∑_{j ≤ t} (n choose j) 3^j ≤ 2^n`. It depends only on 1.1 and 1.4, both done; what remains is counting the Pauli operators of weight at most `t`.
- **Stabilizer codes (3.1–3.3)** — the code of a Pauli group without `−1` has dimension `2^n / |G|`, the group has an isotropic symplectic image, and detection is characterised by commutation. Every prerequisite, including the detectability notion that 3.3 uses, is now proved.
- **Locality in the Pauli basis (rest of 1.3)** — an operator `M ⊗ 1` acting on the qubits in `A` is a combination of Pauli operators supported in `A`. The corollary in 2.3 and the Singleton bound both need it.
- **The quantum Singleton bound (5.2)** — this needs 2.3, the locality lemma and Tau Ceti's partial traces, so it waits on the first and fourth items above.
