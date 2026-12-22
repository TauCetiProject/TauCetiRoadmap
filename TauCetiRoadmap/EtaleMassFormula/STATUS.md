<!--tauceti-status:v1 {"roadmap":"EtaleMassFormula","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"optional README checks: the Q_3 cubic count, the Frobenius orbits over Q_4, the moved class of Q_2(4th root of -3)","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"§4.3 fibre count; closed form of the transitive wreath mass (§4.4); Kedlaya's and Wood's formulas (§4.5); numerical checks","state":"partial"}],"readme_sha":"cfca80c5691fe2858bc139df10f6753709bb83ba9fe677746493ca7d2e1957bc","roadmap":"EtaleMassFormula","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: EtaleMassFormula

This file documents the status of the EtaleMassFormula roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0–3 are done. Bhargava's mass formula is proved for every non-archimedean local field, together with its refinements by splitting type and by ramification partition. Layer 4, on the wreath-product masses of Kedlaya and Wood, is partial. It has the exact counting function, Bhargava's formula over a finite subextension, and the orbit recursion. Wood's fibre count, the closed form of the transitive wreath mass and the formulas of Kedlaya and Wood have not begun.

### Named results

- **Bhargava's mass formula** — the étale mass is `M_n(K) = ∑_{k ≤ n} q(k, n − k) · q^{−k}`, where `q(k, m)` counts the partitions of `k` into at most `m` parts. It holds in `ℝ≥0∞` in every characteristic ([`etaleMass_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/EtaleMassFormula/Main.html#TauCeti.etaleMass_eq)), and the same value is the sum of `1/(#Aut_K(A) · q^{v(Disc A)})` over the isomorphism classes of étale algebras ([`tsum_etaleDiscriminantExponent_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/EtaleMassFormula/Main.html#TauCeti.tsum_etaleDiscriminantExponent_eq)).
- **The mass by splitting type and by ramification partition** — Bhargava's Propositions 2.1 and 2.2. A splitting symbol `σ` has mass `1/(#Aut(σ) · q^{∑ f_i(e_i−1)})` ([`etaleMass_splittingSymbol`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/EtaleMassFormula/Main.html#TauCeti.etaleMass_splittingSymbol)), and a ramification partition of `k` has mass `q^{−k}` ([`etaleMass_ramificationPartition`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/EtaleMassFormula/Main.html#TauCeti.etaleMass_ramificationPartition)).
- **Bhargava's formula over a finite subextension** — for `L/K` finite of residue degree `f`, the Galois sets of size `m` over `L`, weighted by `q^{−(d_K(χ) − m · d(L/K))}`, have mass `∑_{k ≤ m} q(k, m − k) · q^{−fk}`. ([`tsum_relativeGaloisSet`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/EtaleMassFormula/Relative.html#TauCeti.tsum_relativeGaloisSet)).
- **The orbit recursion for the wreath mass** — `n · W_{m,n} = ∑_{k=1}^{n} k · T_{m,k} · W_{m,n−k}`, the exponential formula in recursion form. It reduces the wreath mass to its base-transitive part `T_{m,k}` ([`wreathMass_recursion`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/EtaleMassFormula/WreathMass.html#TauCeti.wreathMass_recursion)).
- **The finiteness dichotomy for Galois sets** — there are infinitely many labelled Galois sets of size `n` exactly when `K` has equal characteristic `p` and `p ≤ n`. ([`infinite_galoisSet_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/EtaleMassFormula/Finite.html#TauCeti.infinite_galoisSet_iff)).

### Notable definitions and infrastructure

- **Galois sets** — continuous permutation representations of `Gal(K^sep/K)` on `Fin n`. Every mass statement in Layers 0–3 is stated over them ([`GaloisSet`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/GaloisSet/Basic.html#TauCeti.GaloisSet)).
- **Wreath Galois sets and Wood's counting function** — fibre-preserving Galois actions on `Fin n × Fin m`, weighted by `c = d(X) − (m − 1) · d(Y)`. They define the [wreath mass](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/EtaleMassFormula/WreathMass.html#TauCeti.wreathMass) `W_{m,n}`. For a transitive base, `c` is now [the base field's discriminant exponent plus the relative weight of one fibre](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/EtaleMassFormula/Tower.html#TauCeti.WreathGaloisSet.conductor_eq_baseField_add), which is the splitting the transitive mass needs ([`WreathGaloisSet`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/GaloisSet/Wreath.html#TauCeti.WreathGaloisSet)).
- **Moving down to a subextension** — the fixing subgroup of an intermediate field `L` of `K^sep/K` is [the absolute Galois group of `L`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/AbsoluteGaloisGroup/Extension.html#IntermediateField.fixingSubgroupEquivAbsoluteGaloisGroup) as a topological group, so Layers 0–3 apply over `L`.

### Roadmap coverage

Layers 0, 2 and 3 are done, including the README's checks over `ℚ_2`, in odd residue characteristic, and the evaluations of `M_2`, `M_3` and `M_4`. Layer 1 is done, but three of its optional numerical checks have no Lean statement in the tree: the cubic count over `ℚ_3`, the Frobenius orbits over `ℚ_4`, and the moved class of `ℚ_2(∜−3)`. Layer 4 is partial. §4.1 is done apart from the `ℚ_2(i)` check: the degenerate values are proved, and the truncated subtraction in `c` is [exact](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/EtaleMassFormula/WreathMass.html#TauCeti.WreathGaloisSet.conductor_add_mul_base_discriminantExponent). §4.2's theorem is proved, but its numerical checks are not. §4.3, the fibre count, is not in the tree. §4.4 has its [definition](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/EtaleMassFormula/WreathMass.html#TauCeti.wreathTransitiveMass) but not its closed form. §4.5 has the orbit recursion but neither Kedlaya's nor Wood's formula.

## The frontier

- **Wood's fibre count (§4.3)** — show that there are `(m!)^{n−1}` wreath Galois sets over a transitive base with a fixed action on the fibre over `0`. It is group theory with no missing prerequisite; the fibre, its base field and the matching of orbits are in place.
- **The closed form of the transitive wreath mass (§4.4)** — `T_{m,n} = ∑_{f ∣ n} (1/f) q^{−(n−f)} ∑_{k ≤ m} q(k, m − k) q^{−fk}`. It needs §4.3. The splitting of `c` over a transitive base, §4.2, the transitive bridge and the subfield count by residue degree are all proved.
- **Kedlaya's formula for `W(B_n)` (§4.5)** — `W_{2,n} = ∑_{j ≤ n} M_j · P(n − j) · q^{−(n−j)}`, by comparing recursions. It needs §4.4. Euler's [divisor-sum recurrence for the partition numbers](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/DivisorSum.html#Nat.Partition.mul_card_eq_sum_sigma) is in the tree, as is the orbit recursion.
- **Wood's polynomiality (§4.5)** — `W_{m,n}` is a polynomial in `q^{−1}` with natural-number coefficients, uniform in `K`. It needs §4.4 and the generating-function argument.
- **Remaining checks** — the `ℚ_2(i)` check of §4.1, the `L = ℚ_2(i)`, `L = ℚ_4` and `m = 0` checks of §4.2, and Layer 1's three illustrations. None of these is a milestone.
