<!--tauceti-status:v1 {"roadmap":"NoncongruenceModularForms","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"freeness of torsion-free finite-index subgroups, of rank 1 + n/6 (needs Kurosh)","state":"partial"},{"id":"Layer 1","remaining":"class counts for indices 4-8 and the explicit class lists for n \u003c= 7 (1.3)","state":"partial"},{"id":"Layer 2","remaining":"2.4 check: the four index-8 classes sharing vector (8,0,2,2,{8}), two congruence and two not","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"presentations of Q_N and SL2(Z/N), giving the converse of Hsu's test (hsu, hsu_strict) and its acceptance checks","state":"partial"},{"id":"Layer 5","remaining":"finite index and index formula for FareySymbol.group, Kulkarni's theorem (5.3), invariant formulas (5.4), finite actions (5.5)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"the intrinsic label prefix and the columns resting on Layers 4-8 (is_congruence, Belyi data, form spaces)","state":"partial"}],"readme_sha":"eacf663e4d126a9b15da8271e7259ce5ff2b6eb8706e1d7f07ce121b468b39df","roadmap":"NoncongruenceModularForms","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: NoncongruenceModularForms

This file documents the status of the NoncongruenceModularForms roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0 to 3 are done in substance and Layer 3 is now complete. That covers the free-product structure of `PSL₂(ℤ)`, Millington's coset dictionary, the invariants read from the permutations (including the invariant vector and the `ℙ¹(ℤ/N)` model of `Γ̄₀(N)`), and Wohlfahrt's theorem with the congruence obstructions. Hsu's test is proved necessary but not sufficient, and Farey symbols have their datum and generators but not Kulkarni's theorem. The Belyi cover, modular forms on finite-index subgroups and unbounded denominators have not begun.

### Named results

- **Millington's theorem**: conjugacy classes of index-`n` subgroups of `PSL₂(ℤ)` correspond to connected permutation triples with `σ0³ = σ1² = 1`, up to relabelling ([`modularConnectedIsoClassEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/CosetTriple.html#TauCeti.ModularGroup.modularConnectedIsoClassEquiv)).
- **Wohlfahrt's theorem in strict form**: a finite-index `Γ ≤ SL₂(ℤ)`, with or without `−1`, is congruence exactly when it contains `Γ(N)` at its strict level ([`isCongruenceSubgroup_iff_Gamma_strictLevel_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/Wohlfahrt.html#CongruenceSubgroup.isCongruenceSubgroup_iff_Gamma_strictLevel_le)).
- **The genus formula**: `12g + 3ε₂ + 4ε₃ + 6c = 12 + n` for the invariants read off the coset permutations ([`genus_formula`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/Invariants.html#TauCeti.ModularGroup.genus_formula)), where `g` is the genus of the compactified modular curve.
- **The invariant vector does not classify**: an index-7 subgroup with vector `(7, 0, 1, 1, {6, 1})` is not conjugate to its mirror, although the two have the same vector ([`exists_invariantVector_eq_not_exists_conjAct_smul_eq_map_conjJAut`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/Invariants.html#TauCeti.ModularGroup.exists_invariantVector_eq_not_exists_conjAct_smul_eq_map_conjJAut)).
- **Necessity of Hsu's test**: if `±Γ̄` is congruence, the permutations of `T` and `T′` satisfy Hsu's relations at the general level ([`hsuTest_of_isCongruenceSubgroup_liftSL`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/Hsu.html#TauCeti.ModularGroup.hsuTest_of_isCongruenceSubgroup_liftSL)). A version for subgroups of `SL₂(ℤ)` without `−1` holds at even multiples of the strict level.

### Notable definitions and infrastructure

- **The general level** [`generalLevel`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/Level.html#TauCeti.ModularGroup.generalLevel) is the order of `σinf`, the lcm of the cusp widths. It is now identified with [the geometric level of the full preimage](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/Level.html#TauCeti.ModularGroup.generalLevel_eq_geometricLevel_liftSL), and it takes lcms under intersection and is unchanged by normal cores. Every congruence test here runs at this modulus.
- **The `ℙ¹(ℤ/N)` model**: [`gamma0ProjectiveQuotientEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/Gamma0Action.html#TauCeti.ModularGroup.gamma0ProjectiveQuotientEquiv) identifies the cosets of `Γ̄₀(N)` equivariantly with `ℙ¹(ℤ/N)`. This turns the modular triple of `Γ̄₀(N)` into explicit maps `(x : y) ↦ (x + y : y)`, `(−y : x)` and `(−y : x − y)`, and gives the cusp widths `N/(d·gcd(d, N/d))` directly.
- **Farey symbols** [`FareySymbol`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/FareySymbol/Basic.html#TauCeti.FareySymbol) carry side labels and side generators, which generate [a subgroup](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/FareySymbol/Generators.html#TauCeti.FareySymbol.group). They are the carrier for Kulkarni's theorem.

### Roadmap coverage

- **Layer 3 is done.**
- **Layer 0** is done except freeness of torsion-free subgroups. Only `6 ∣ index` is proved.
- **Layer 1** has Millington's theorem and finiteness at fixed index. Its class counts go only through index 3.
- **Layer 2** is done except one acceptance check of §2.4: the four index-8 classes with a common vector, two congruence and two not. That check waits on the class lists of 1.3.
- **Layer 4** has the principle, the noncongruence witnesses and the necessity of Hsu's test. It lacks the presentations of `Q_N`, and therefore the converse.
- **Layer 5** has the datum, the generators and an index computation for `Γ̄₀(2)` only.
- **Layers 6–8** are untouched.
- **Layer 9** has only groundwork: the [translation from LMFDB rows](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/CosetTriple.html#TauCeti.ModularGroup.modularTriple_quotientRightRel) into modular triples, and the invariants in the row convention. The label prefix and the columns that need Layers 4–8 are not there.

## The frontier

- **The converse of Hsu's test (4.2, 4.4)**: prove the presentations of `Q_N`, and of `SL₂(ℤ/N)` at even level, in `L` and `R_H`. Passing the test at the level would then give congruence, `hsu` and `hsu_strict` would become equivalences, and the index-7 acceptance checks would follow.
- **Kulkarni's theorem (5.2–5.4)**: show that the special polygon is a fundamental domain for `FareySymbol.group F`, prove that this group has finite index, give the general index formula, and prove that every finite-index subgroup arises this way.
- **Class lists through index 8 (1.3)**: prove the counts `1, 1, 2, 2, 1, 8, 6, 7` (proved so far only through index 3) and give representatives for `n ≤ 7`. With these, the index-8 check of §2.4 becomes reachable.
- **Freeness of torsion-free subgroups (0.3)**: prove the rank `1 + n/6`. This needs Kurosh's theorem from FreeGroupsAndLimitGroups.
- **The Belyi cover (Layer 6)**: show that `j/1728` on `X(Γ̄)` is a Belyi map whose monodromy triple is the mirror triple. The mirror machinery from §2.4 is already in place.
