<!--tauceti-status:v1 {"roadmap":"EtaleMassFormula","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a","ts":"2026-12-17T03:03:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"optional README checks: the Q_3 cubic count, the Frobenius orbits over Q_4, the moved class of Q_2(4th root of -3)","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"exactness of the counting function; §4.3 fibre count; §4.4 transitive wreath mass; §4.5 orbit recursion and the Kedlaya and Wood formulas","state":"partial"}],"readme_sha":"86ba301d8ee149f5312c47c20e7b38459ae60c9a7f9f44a8c420ec71de8a544a","roadmap":"EtaleMassFormula","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a"}-->
# Status: EtaleMassFormula

This file documents the status of the EtaleMassFormula roadmap up until `c30a3a6` (2026-12-17T03:03:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0–3 are done: Bhargava's mass formula is proved for every non-archimedean local field, together with its refinements by splitting type and by ramification partition. Layer 4, on the wreath-product masses of Kedlaya and Wood, is partial. It has its carrier, the counting function, the wreath mass with its degenerate values, and now Bhargava's formula over a finite subextension. The fibre count, the transitive wreath mass and the formulas of Kedlaya and Wood have not begun.

### Named results

- **Bhargava's mass formula** — the étale mass is `M_n(K) = ∑_{k ≤ n} q(k, n − k) · q^{−k}`, where `q(k, m)` counts the partitions of `k` into at most `m` parts. It holds in `ℝ≥0∞` in every characteristic ([`etaleMass_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/EtaleMassFormula/Main.html#TauCeti.etaleMass_eq)), and the same value is the sum of `1/(#Aut_K(A) · q^{v(Disc A)})` over the isomorphism classes of étale algebras ([`tsum_etaleDiscriminantExponent_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/EtaleMassFormula/Main.html#TauCeti.tsum_etaleDiscriminantExponent_eq)).
- **The mass by splitting type and by ramification partition** — these are Bhargava's Propositions 2.1 and 2.2. A splitting symbol `σ` has mass `1/(#Aut(σ) · q^{∑ f_i(e_i−1)})` ([`etaleMass_splittingSymbol`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/EtaleMassFormula/Main.html#TauCeti.etaleMass_splittingSymbol)), and a ramification partition of `k` has mass `q^{−k}` ([`etaleMass_ramificationPartition`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/EtaleMassFormula/Main.html#TauCeti.etaleMass_ramificationPartition)).
- **Bhargava's formula over a finite subextension** — for `L/K` finite of residue degree `f`, the Galois sets of size `m` over `L`, weighted by `q^{−(d_K(χ) − m · d(L/K))}`, have mass `∑_{k ≤ m} q(k, m − k) · q^{−fk}`. It is the fibre input to the transitive wreath mass ([`tsum_relativeGaloisSet`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/EtaleMassFormula/Relative.html#TauCeti.tsum_relativeGaloisSet)).
- **The transitive mass by residue degree** — the Galois sets with symbol `{(f, e)}` have mass `q^{−f(e−1)}/f`, which comes from Serre's formula over `K_f` ([`etaleMass_isTransitive_splittingSymbol`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/EtaleMassFormula/Transitive.html#TauCeti.etaleMass_isTransitive_splittingSymbol)).
- **The finiteness dichotomy for Galois sets** — there are infinitely many labelled Galois sets of size `n` exactly when `K` has equal characteristic `p` and `p ≤ n`, which is why every mass is taken in `ℝ≥0∞` ([`infinite_galoisSet_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/EtaleMassFormula/Finite.html#TauCeti.infinite_galoisSet_iff)).

### Notable definitions and infrastructure

- **Galois sets** — continuous permutation representations of `Gal(K^sep/K)` on `Fin n`. Every mass statement in Layers 0–3 is stated over them ([`GaloisSet`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/GaloisSet.html#TauCeti.GaloisSet)).
- **Wreath Galois sets and Wood's counting function** — fibre-preserving Galois actions on `Fin n × Fin m`, weighted by `c = d(X) − (m − 1) · d(Y)`. They define the [wreath mass](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/EtaleMassFormula/WreathMass.html#TauCeti.wreathMass) `W_{m,n}` that every remaining Layer 4 theorem is about ([`WreathGaloisSet`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/GaloisSet/Wreath.html#TauCeti.WreathGaloisSet)).
- **Moving down to a subextension** — the fixing subgroup of an intermediate field `L` of `K^sep/K` is [the absolute Galois group of `L`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/AbsoluteGaloisGroup/Extension.html#IntermediateField.fixingSubgroupEquivAbsoluteGaloisGroup) as a topological group. This lets every result of Layers 0–3 be applied over `L` without leaving `SeparableClosure K`.

### Roadmap coverage

Layers 0, 2 and 3 are done, including the README's checks over `ℚ_2`, in odd residue characteristic, and the evaluations of `M_2`, `M_3` and `M_4`. Layer 1 is done. Three of its optional numerical checks have no Lean statement in the tree: the cubic count over `ℚ_3`, the Frobenius orbits over `ℚ_4`, and the moved class of `ℚ_2(∜−3)`. Layer 4 is partial. In §4.1, the definitions and the degenerate values `W_{1,n} = M_n`, `W_{m,1} = M_m` and `W_{m,0} = 1` are proved, but the exactness of the truncated subtraction in `c` and the `ℚ_2(i)` check are not. §4.2's theorem is proved, but its numerical checks are not. Nothing from §4.3–4.5 is in the tree.

## The frontier

- **Wood's fibre count (§4.3)** — there are `(m!)^{n−1}` wreath Galois sets over a transitive base with a fixed action on the fibre over `0`. It is group theory, independent of the arithmetic, and has no prerequisite left.
- **Exactness of the counting function (§4.1)** — show that each base orbit contributes `d(L/K) + f(L/K) · d(M/L)` to `c`. The per-orbit tower law is now available for Galois sets over `L` ([`discriminantExponent_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/EtaleMassFormula/Relative.html#TauCeti.RelativeGaloisSet.discriminantExponent_eq)), but it has not been connected to wreath Galois sets.
- **The transitive wreath mass (§4.4)** — `T_{m,n} = ∑_{f ∣ n} (1/f) q^{−(n−f)} ∑_{k ≤ m} q(k, m − k) q^{−fk}`. It needs §4.3 and the splitting of `c` from §4.1. §4.2, the transitive bridge and the subfield count by residue degree are already in place.
- **The orbit recursion and the formulas of Kedlaya and Wood (§4.5)** — these need §4.4. Kedlaya's `W(B_n)` formula also needs Euler's partition recursion, and Wood's polynomiality needs the generating-function argument.
- **Remaining checks** — `L = ℚ_2(i)`, `L = ℚ_4` and `m = 0` for §4.2, and Layer 1's three illustrations. None of these is a milestone.
