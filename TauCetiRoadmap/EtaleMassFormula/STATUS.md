<!--tauceti-status:v1 {"roadmap":"EtaleMassFormula","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c","ts":"2026-12-28T10:20:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"optional README checks: the Q_3 cubic count, the Frobenius orbits over Q_4, the moved class of Q_2(4th root of -3)","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"closed form of the transitive wreath mass (§4.4); Kedlaya's and Wood's formulas (§4.5); numerical checks","state":"partial"}],"readme_sha":"c109e3a8aac8017dd1a28a9e9b723c255e6d503bbbfaf3b6a24946eb3eda7546","roadmap":"EtaleMassFormula","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c"}-->
# Status: EtaleMassFormula

This file documents the status of the EtaleMassFormula roadmap up until `aa5dd2c` (2026-12-28T10:20:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0–3 are done: Bhargava's mass formula is proved for every non-archimedean local field, with its refinements by splitting type and by ramification partition. Layer 4, the wreath-product masses of Kedlaya and Wood, is partial. Bhargava's formula over a finite subextension, Wood's fibre count and the orbit recursion are proved. The closed form of the transitive wreath mass and Kedlaya's and Wood's formulas have not landed.

### Named results

- **Bhargava's mass formula** — the étale mass is `M_n(K) = ∑_{k ≤ n} q(k, n − k) · q^{−k}`, where `q(k, m)` counts the partitions of `k` into at most `m` parts. It holds in `ℝ≥0∞` in every characteristic ([`etaleMass_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/EtaleMassFormula/Main.html#TauCeti.etaleMass_eq)), and the same value is the sum of `1/(#Aut_K(A) · q^{v(Disc A)})` over the isomorphism classes of étale algebras ([`tsum_etaleDiscriminantExponent_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/EtaleMassFormula/Main.html#TauCeti.tsum_etaleDiscriminantExponent_eq)).
- **The mass by splitting type and by ramification partition** — Bhargava's Propositions 2.1 and 2.2: a splitting symbol `σ` has mass `1/(#Aut(σ) · q^{∑ f_i(e_i−1)})` ([`etaleMass_splittingSymbol`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/EtaleMassFormula/Main.html#TauCeti.etaleMass_splittingSymbol)), and a ramification partition of `k` has mass `q^{−k}` ([`etaleMass_ramificationPartition`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/EtaleMassFormula/Main.html#TauCeti.etaleMass_ramificationPartition)).
- **Bhargava's formula over a finite subextension** — for `L/K` finite of residue degree `f`, the Galois sets of size `m` over `L`, weighted relative to `d(L/K)`, have mass `∑_{k ≤ m} q(k, m − k) · q^{−fk}` ([`tsum_relativeGaloisSet`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/EtaleMassFormula/Relative.html#TauCeti.tsum_relativeGaloisSet)).
- **Wood's fibre count** — over a transitive base of size `n`, the wreath Galois sets acting by a given Galois set of size `m` on one fibre number `(m!)^{n−1}` ([`natCard_base_fiber`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/GaloisSet/Wreath/FiberCount.html#TauCeti.WreathGaloisSet.natCard_base_fiber)). It rests on a purely group-theoretic [count of lifts of a transitive action](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupAction/FibreLift/Stabilizer.html#TauCeti.natCard_fiberLift).
- **The orbit recursion for the wreath mass** — `n · W_{m,n} = ∑_{k=1}^{n} k · T_{m,k} · W_{m,n−k}`, the exponential formula in recursion form, reducing the wreath mass to its base-transitive part ([`wreathMass_recursion`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/EtaleMassFormula/WreathMass.html#TauCeti.wreathMass_recursion)).

### Notable definitions and infrastructure

- **Galois sets** — continuous permutation representations of `Gal(K^sep/K)` on `Fin n`, the carrier of every mass statement in the roadmap ([`GaloisSet`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/GaloisSet/Basic.html#TauCeti.GaloisSet)).
- **Wreath Galois sets and Wood's counting function** — fibre-preserving Galois actions on `Fin n × Fin m`, weighted by `c = d(X) − (m − 1) · d(Y)`, which define the [wreath mass](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/EtaleMassFormula/WreathMass.html#TauCeti.wreathMass) `W_{m,n}`. Over a transitive base, `c` is [the base field's discriminant exponent plus the relative weight of one fibre](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/EtaleMassFormula/Tower.html#TauCeti.WreathGaloisSet.conductor_eq_baseField_add), the splitting the transitive mass needs.
- **The finiteness dichotomy** — infinitely many labelled Galois sets of size `n` exist exactly when `K` has equal characteristic `p ≤ n` ([`infinite_galoisSet_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/EtaleMassFormula/Finite.html#TauCeti.infinite_galoisSet_iff)), which is why every mass is a sum in `ℝ≥0∞`.

### Roadmap coverage

Layers 0, 2 and 3 are done, including the README's checks over `ℚ_2`, in odd residue characteristic, and the evaluations of `M_2`, `M_3` and `M_4`. Layer 1 is done, but three of its optional numerical checks have no Lean statement in the tree: the cubic count over `ℚ_3`, the Frobenius orbits over `ℚ_4`, and the moved class of `ℚ_2(∜−3)`. Layer 4 is partial. §4.1, §4.2 and §4.3 have their theorems; their numerical checks (`ℚ_2(i)`, `ℚ_4`, `m = n = 2` and the like) are not in Lean. §4.4 has the [transitive wreath mass](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/EtaleMassFormula/WreathMass.html#TauCeti.wreathTransitiveMass) as a definition but not its closed form. §4.5 has the orbit recursion but neither Kedlaya's nor Wood's formula.

## The frontier

- **The closed form of the transitive wreath mass (§4.4)** — `T_{m,n} = ∑_{f ∣ n} (1/f) q^{−(n−f)} ∑_{k ≤ m} q(k, m − k) q^{−fk}`. Every input the README names is now proved: the transitive bridge, the subfield count by residue degree, the splitting of `c`, Bhargava's formula over `L` and Wood's fibre count. What remains is assembling the sum over base and fibre action.
- **Kedlaya's formula for `W(B_n)` (§4.5)** — `W_{2,n} = ∑_{j ≤ n} M_j · P(n − j) · q^{−(n−j)}`, by comparing recursions. It needs §4.4. The orbit recursion and Euler's [divisor-sum recurrence for the partition numbers](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/DivisorSum.html#Nat.Partition.mul_card_eq_sum_sigma) are in the tree.
- **Wood's polynomiality (§4.5)** — `W_{m,n}` is a polynomial in `q^{−1}` with natural-number coefficients, uniform in `K`. It needs §4.4 and the generating-function argument.
- **Remaining checks** — the numerical checks of §4.1–§4.5 and Layer 1's three illustrations. None of these is a milestone.
