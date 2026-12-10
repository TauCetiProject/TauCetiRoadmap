<!--tauceti-status:v1 {"roadmap":"EtaleMassFormula","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"optional README checks: the ten Frobenius orbits over Q_4, the Q_3 cubic count, the moved class of Q_2(4th root of -3)","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"exactness of the counting function via the tower law; §4.2 relative Bhargava, §4.3 fibre count, §4.4 transitive wreath mass, §4.5 Kedlaya and Wood formulas","state":"partial"}],"readme_sha":"86ba301d8ee149f5312c47c20e7b38459ae60c9a7f9f44a8c420ec71de8a544a","roadmap":"EtaleMassFormula","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: EtaleMassFormula

This file documents the status of the EtaleMassFormula roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0–3 are done. Bhargava's mass formula is proved for every non-archimedean local field, along with its refinements by splitting type and by ramification partition. The README has since added Layer 4, on the wreath-product masses of Kedlaya and Wood. That layer is only begun: it has its carrier, the counting function, the mass and the degenerate cases, but no wreath mass formula yet.

### Named results

- **Bhargava's mass formula** — the étale mass is `M_n(K) = ∑_{k ≤ n} q(k, n − k) · q^{−k}`, where `q(k, m)` counts the partitions of `k` into at most `m` parts. It holds in `ℝ≥0∞` in every characteristic ([`etaleMass_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/EtaleMassFormula/Main.html#TauCeti.etaleMass_eq)). The same value is the sum of `1/(#Aut_K(A) · q^{v(Disc A)})` over the isomorphism classes of étale algebras ([`tsum_etaleDiscriminantExponent_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/EtaleMassFormula/Main.html#TauCeti.tsum_etaleDiscriminantExponent_eq)).
- **The mass by splitting type and by ramification partition** — these are Bhargava's Propositions 2.1 and 2.2. A splitting symbol `σ` has mass `1/(#Aut(σ) · q^{∑ f_i(e_i−1)})` ([`etaleMass_splittingSymbol`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/EtaleMassFormula/Main.html#TauCeti.etaleMass_splittingSymbol)). A ramification partition of `k` has mass `q^{−k}` ([`etaleMass_ramificationPartition`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/EtaleMassFormula/Main.html#TauCeti.etaleMass_ramificationPartition)).
- **The transitive mass by residue degree** — the Galois sets with symbol `{(f, e)}` have mass `q^{−f(e−1)}/f`. This comes from Serre's formula over `K_f` ([`etaleMass_isTransitive_splittingSymbol`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/EtaleMassFormula/Transitive.html#TauCeti.etaleMass_isTransitive_splittingSymbol)).
- **The finiteness dichotomy for Galois sets** — there are infinitely many labelled Galois sets of size `n` exactly when `K` has equal characteristic `p` and `p ≤ n`. This is why every mass is taken in `ℝ≥0∞` ([`infinite_galoisSet_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/EtaleMassFormula/Finite.html#TauCeti.infinite_galoisSet_iff)).
- **The automorphism count over the unramified part** — `#Aut_K(L) = #Aut_{K_f}(L) · #Stab([L])` for a finite subextension `L` ([`IntermediateField.natCard_algEquiv_eq_mul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Unramified/IntermediateField.html#IntermediateField.natCard_algEquiv_eq_mul)).

### Notable definitions and infrastructure

- **Galois sets** — continuous permutation representations of `Gal(K^sep/K)` on `Fin n`. Every mass statement in Layers 0–3 is stated over them ([`GaloisSet`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/GaloisSet.html#TauCeti.GaloisSet)).
- **The classification by unramified part** — the `K`-classes of residue degree `f` correspond to the Galois orbits on totally ramified `K_f`-classes. This is the piece the PadicExtensionFamilies roadmap consumes ([`totallyRamifiedOrbitEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/EtaleMassFormula/Classification.html#TauCeti.totallyRamifiedOrbitEquiv)).
- **Wreath Galois sets and Wood's counting function** — fibre-preserving Galois actions on `Fin n × Fin m`, weighted by `c = d(X) − (m − 1) · d(Y)`. They define the [wreath mass](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/EtaleMassFormula/WreathMass.html#TauCeti.wreathMass) `W_{m,n}`, which every Layer 4 theorem is about ([`WreathGaloisSet`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/GaloisSet/Wreath.html#TauCeti.WreathGaloisSet), [`conductor`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/EtaleMassFormula/WreathMass.html#TauCeti.WreathGaloisSet.conductor)).

### Roadmap coverage

Layers 0, 2 and 3 are done, including the README's checks over `ℚ_2`, the odd-residue-characteristic check and the evaluations of `M_2`, `M_3` and `M_4`. Layer 1 is done apart from three optional numerical checks. Layer 4 is partial. §4.1 has wreath Galois sets, the base, the counting function, the wreath mass and its degenerate values: `W_{1,n} = M_n` and `W_{m,1} = M_m` ([one point](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/EtaleMassFormula/WreathMass.html#TauCeti.wreathMass_one_left), [one fibre](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/EtaleMassFormula/WreathMass.html#TauCeti.wreathMass_one_right)), and `W_{m,0} = 1`. From §4.1, the tower-law argument that `c` is exact and the `ℚ_2(i)` check are still missing, and nothing from §4.2–4.5 has landed.

## The frontier

- **Bhargava's formula over a finite subextension (§4.2)** — `RelativeGaloisSet L m` and `tsum_relativeGaloisSet`, which apply `etaleMass_eq` over `L` with `q_L = q^f`. Layer 3 supplies everything except the transport along `IsSepClosure.equiv` and the tower-law bookkeeping.
- **Wood's fibre count (§4.3)** — there are `(m!)^{n−1}` wreath Galois sets over a transitive base and a fixed fibre action. It is group theory, independent of the arithmetic, and can be built now.
- **Completing §4.1** — prove through the tower law that each base orbit contributes `d(L/K) + f(L/K) · d(M/L)` to `c`, so the truncated subtraction is exact. The worked tower over `ℚ_2(i)` should be added beside it.
- **The transitive wreath mass, the orbit recursion, and Kedlaya's and Wood's formulas (§4.4–4.5)** — these need 4.2 and 4.3. Kedlaya's `W(B_n)` formula also needs Euler's partition recursion, and Wood's polynomiality needs a generating-function argument.
- **Layer 1's remaining checks** — the cubic classes over `ℚ_3`, the Frobenius orbits over `ℚ_4`, and the moved class of `ℚ_2(∜−3)`. These are illustrations, not milestones.
