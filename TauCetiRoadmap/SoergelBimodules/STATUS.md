<!--tauceti-status:v1 {"roadmap":"SoergelBimodules","to_sha":"70bbc0d8454159067760de92e60a35c90023abea","ts":"2026-12-26T06:26:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.2 examples, Demazure surjectivity and the Abe condition, Demazure operators and Frobenius extensions, two-colored Temperley–Lieb algebras","state":"partial"},{"id":"Layer 1","remaining":"the Hecke algebra at v⁻¹ − v with its Kazhdan–Lusztig basis, Bott–Samelson and Soergel bimodules, Soergel's theorems","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"197fdcec8681f9496414545a5c8cbf34d606d2d38a6ec6fbdcd37e8e8e4469ff","roadmap":"SoergelBimodules","to_sha":"70bbc0d8454159067760de92e60a35c90023abea"}-->
# Status: SoergelBimodules

This file documents the status of the SoergelBimodules roadmap up until `70bbc0d` (2026-12-26T06:26:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has begun at its base. §0.1 of Layer 0 (realizations, base change, the dual realization, symmetry and faithfulness, and the rank-two root formulas) is done. The rest of Layer 0 and every layer from Soergel bimodules up to triply graded homology have not begun.

### Named results

- **The rank-two orbit formula** — for distinct `s, t`, `(st)^n(α_s) = [2n + 1]_s α_s − [2n]_t α_t` in two-colored quantum numbers with `[2]_s = a_st` and `[2]_t = a_ts`. This is the formula that later controls the dihedral relations and the braid relations of Demazure operators ([`CoxeterMatrix.Realization.reflection_mul_reflection_pow_root`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Realization/RankTwo.html#CoxeterMatrix.Realization.reflection_mul_reflection_pow_root); the coroot version is [`reflection_dual_mul_reflection_dual_pow_coroot`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Realization/RankTwo.html#CoxeterMatrix.Realization.reflection_dual_mul_reflection_dual_pow_coroot)).
- **Faithfulness under flat base change** — along an injective map `k → A`, base change of a realization on a flat module preserves and reflects faithfulness ([`CoxeterMatrix.Realization.isFaithful_baseChange_iff`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Realization/Basic.html#CoxeterMatrix.Realization.isFaithful_baseChange_iff)).
- **Faithfulness is lost modulo 2** — the rank-one realization on `ℤ`, with root `2` and coroot the identity, is faithful, but its reduction modulo `2` is not. This is the README's warning that base change does not preserve faithfulness in general ([`CoxeterSystem.not_isFaithful_baseChange_rankOneRealization`](https://taucetiproject.org/docs/TauCeti/Examples/GroupTheory/Coxeter/Realization.html#CoxeterSystem.not_isFaithful_baseChange_rankOneRealization)).

### Notable definitions and infrastructure

- **Realizations** — roots and coroots whose reflections satisfy the Coxeter relations, with the representation of `W` they define and its compatibility with base change and duality. This is the object every later layer is stated over ([`CoxeterMatrix.Realization`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Realization/Basic.html#CoxeterMatrix.Realization), [`CoxeterMatrix.Realization.representation`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Realization/Basic.html#CoxeterMatrix.Realization.representation)).
- **Two-colored quantum numbers** — the recursion of Conventions 3, with the color-symmetry for odd `n`, the sign rule under negating both parameters, and the specialization to ordinary quantum integers. These are the input for the Abe condition and the two-colored Jones–Wenzl projectors ([`TauCeti.twoColoredQInt`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantumInteger/TwoColored.html#TauCeti.twoColoredQInt)).
- **The dual realization** — on `X*`, with roots and coroots exchanged, transposed Cartan matrix and contragredient representation. This gives the dual action that §0.1 asks for ([`CoxeterMatrix.Realization.dual`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Realization/Basic.html#CoxeterMatrix.Realization.dual)).

### Roadmap coverage

Layer 0 is partial. §0.1 is done, including its first Check (the rank-one realization of `A₁`). §0.2 (examples), §0.3 (Demazure surjectivity, reflection faithfulness, the Abe condition and balance), §0.4 (Demazure operators and Frobenius extensions) and §0.5 (two-colored Temperley–Lieb algebras) have nothing yet. No two-colored binomials or `TwoColoredTemperleyLieb` appear in the tree. Layers 1–6 are untouched: the tree holds no Bott–Samelson or Soergel bimodules, diagrammatic Hecke category, Rouquier complexes, Hodge theory or `HHH`. Some suppliers already exist. The Hecke algebra has a [bar map](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Hecke/Bar.html#CoxeterMatrix.HeckeAlgebra.bar) for any parameter `c` and scalar map with `σ c = −c`, and the [Kazhdan–Lusztig basis](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/KazhdanLusztig/Basis/Basic.html#CoxeterSystem.kazhdanLusztigBasis) exists at parameter `v − v⁻¹`. Layer 1's §1.1 still has to transport these to the roadmap's normalization `v⁻¹ − v`.

## The frontier

- **The examples of §0.2** — identify Tau Ceti's [geometric representation](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Geometric/Basic.html#CoxeterSystem.geometricRepresentation) as a symmetric, faithful realization, and construct the `gl_n` realization and the dihedral realizations with parameters. None of these is present yet.
- **Demazure surjectivity and the Abe condition (§0.3)** — define the predicates and the two-colored binomials they need, and prove the `m_st = 2` case and the criteria for `gl_n` and for lattice realizations.
- **Demazure operators (§0.4)** — specialize [`SymmetricAlgebra.dividedDifference`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SymmetricAlgebra/DividedDifference.html#SymmetricAlgebra.dividedDifference) to the reflections of a realization. Then prove regularity of `α_s` under Demazure surjectivity, the basis `{1, δ_s}` of `R` over `R^s`, and the Frobenius pairing. The braid relations of `∂_s, ∂_t` can now use the rank-two orbit formula.
- **Two-colored Temperley–Lieb algebras (§0.5)** — the `RingQuot` presentation, its specialization to the one-colored [`TauCeti.TemperleyLieb`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/JonesWenzl.html#TauCeti.TemperleyLieb.jonesWenzl) setting, and Hazi's existence theorems for two-colored Jones–Wenzl projectors.
- **The Hecke algebra in this roadmap's normalization (§1.1)** — the bar involution at `v⁻¹ − v`, the basis `b_x`, and the comparison with the existing Kazhdan–Lusztig basis. This can proceed in parallel with Layer 0, since it does not depend on realizations.
