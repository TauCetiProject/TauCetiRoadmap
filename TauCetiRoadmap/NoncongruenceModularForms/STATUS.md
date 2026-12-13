<!--tauceti-status:v1 {"roadmap":"NoncongruenceModularForms","to_sha":"51781f97055ac92adb859626970950eefba37125","ts":"2026-12-13T05:56:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"freeness of torsion-free finite-index subgroups, of rank 1 + n/6 (needs Kurosh)","state":"partial"},{"id":"Layer 1","remaining":"class counts for indices 4-8 and the explicit class lists for n \u003c= 7 (1.3)","state":"partial"},{"id":"Layer 2","remaining":"the invariant vector (2.4); the explicit P1(Z/N) model of Gamma0(N) (2.5)","state":"partial"},{"id":"Layer 3","remaining":"3.2: restate the intersection and normal-core level laws for projective subgroups via the geometric level","state":"partial"},{"id":"Layer 4","remaining":"presentations of Q_N and SL2(Z/N), giving the converse of Hsu's test (hsu, hsu_strict) and its acceptance checks","state":"partial"},{"id":"Layer 5","remaining":"finite index and index formula for FareySymbol.group, Kulkarni's theorem (5.3), invariant formulas (5.4), finite actions (5.5)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"eacf663e4d126a9b15da8271e7259ce5ff2b6eb8706e1d7f07ce121b468b39df","roadmap":"NoncongruenceModularForms","to_sha":"51781f97055ac92adb859626970950eefba37125"}-->
# Status: NoncongruenceModularForms

This file documents the status of the NoncongruenceModularForms roadmap up until `51781f9` (2026-12-13T05:56:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0 to 3 are done in substance: the free-product structure of `PSL₂(ℤ)`, Millington's coset dictionary, the invariants and genus read from the permutations, and Wohlfahrt's theorem with the congruence obstructions. Each still has a named gap. Hsu's test is now defined and proved necessary, but not sufficient. Farey symbols have their datum and generators but not Kulkarni's theorem. The Belyi cover, modular forms on finite-index subgroups, unbounded denominators and the LMFDB layer have not begun.

### Named results

- **Millington's theorem** — conjugacy classes of index-`n` subgroups of `PSL₂(ℤ)` correspond to connected permutation triples with `σ0³ = σ1² = 1`, up to relabelling ([`modularConnectedIsoClassEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/CosetTriple.html#TauCeti.ModularGroup.modularConnectedIsoClassEquiv)), with [the subgroup count](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/CosetTriple.html#TauCeti.ModularGroup.natCard_ofIndex_eq_sum_div_automorphismOrder) as a sum of `n / #Aut` over classes.
- **Wohlfahrt's theorem in strict form** — a finite-index `Γ ≤ SL₂(ℤ)`, with or without `−1`, is congruence exactly when it contains `Γ(N)` at its strict level ([`isCongruenceSubgroup_iff_Gamma_strictLevel_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/Wohlfahrt.html#CongruenceSubgroup.isCongruenceSubgroup_iff_Gamma_strictLevel_le)).
- **The genus formula** — `12g + 3ε₂ + 4ε₃ + 6c = 12 + n` for the invariants read off the coset permutations ([`genus_formula`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/Invariants.html#TauCeti.ModularGroup.genus_formula)), and this `g` is [the genus of the compactified modular curve](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/Genus.html#TauCeti.ModularGroup.genus_modularTriple_eq_genus_compactifiedQuotient).
- **Necessity of Hsu's test** — if `±Γ̄` is congruence, the permutations of `T` and `T′` pass Hsu's relations at the general level ([`hsuTest_of_isCongruenceSubgroup_liftSL`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/Hsu.html#TauCeti.ModularGroup.hsuTest_of_isCongruenceSubgroup_liftSL)). For subgroups of `SL₂(ℤ)` without `−1` they pass at any even multiple of the strict level ([`hsuTest_of_isCongruenceSubgroup`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/Hsu.html#TauCeti.ModularGroup.hsuTest_of_isCongruenceSubgroup)).
- **The composition-factor obstruction** — if `±Γ̄` is congruence of level `N`, every nonabelian simple composition factor of the monodromy group is `PSL₂(𝔽_ℓ)` for a prime `ℓ ≥ 5` dividing `N` ([`compositionFactor_of_isCongruenceSubgroup`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/Level.html#TauCeti.ModularGroup.compositionFactor_of_isCongruenceSubgroup)). So monodromy `A_n` or `S_n` with `n ≥ 6` forces noncongruence.

### Notable definitions and infrastructure

- **The general level** [`generalLevel`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/Level.html#TauCeti.ModularGroup.generalLevel) is the order of `σinf`, the lcm of the cusp widths. It is [ModularFormsPartII's geometric level](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/Level.html#TauCeti.ModularGroup.generalLevel_map_eq_geometricLevel) of the lift. Every congruence test here runs at this modulus.
- **Hsu's relations** [`hsuTest`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/Hsu.html#TauCeti.ModularGroup.hsuTest) split the level into its 2-part and odd part and select the odd, power-of-two or mixed relations. They are preserved by homomorphisms, so they can be checked in `SL₂(ℤ/N)` and then on any permutation action.
- **Farey symbols** [`FareySymbol`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/FareySymbol/Basic.html#TauCeti.FareySymbol) carry side labels and their even, odd and free generators, which generate [a subgroup](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/FareySymbol/Generators.html#TauCeti.FareySymbol.group). They are the carrier for Kulkarni's theorem.

### Roadmap coverage

- **Layer 0** is done except freeness of torsion-free subgroups: only `6 ∣ index` is proved.
- **Layer 1** has Millington's theorem and finiteness at fixed index, but its class counts go only through index 3.
- **Layer 2** now covers most of 2.5:
  - the cusp widths of `Γ̄₀(N)` and `Γ̄(N)`;
  - their elliptic counts;
  - [Dedekind's index formula](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/Index.html#CongruenceSubgroup.Gamma0_index_mul_prod_primeFactors).

  What is missing there is the explicit action on `ℙ¹(ℤ/N)`. Of 2.4, only [the mirror of the modular triple](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/CosetTriple.html#TauCeti.ModularGroup.equivalent_mirror_modularTriple) is there, not the invariant vector.
- **Layer 3** is done except part of 3.2: the general level is now identified with the geometric level, but the intersection and normal-core laws have not been restated for projective subgroups.
- **Layer 4** has the principle, the witnesses and the necessity of Hsu's test, in both projective and signed forms. It lacks the presentations of `Q_N` and hence the converse.
- **Layer 5** has the datum and generators.
- **Layers 6–9** are untouched.

## The frontier

- **The converse of Hsu's test (4.2, 4.4)** — prove the presentations of `Q_N` (and `SL₂(ℤ/N)` at even level) in `L` and `R_H`. With them, test plus level gives congruence, and `hsu` and `hsu_strict` become equivalences. The acceptance checks on the index-7 classes follow.
- **Kulkarni's theorem (5.2–5.3)** — show that the special polygon is a fundamental domain for `FareySymbol.group F` of finite index, give the index formula, and prove that every finite-index subgroup arises this way.
- **Class lists through index 8 (1.3) and the invariant vector (2.4)** — the counts `1, 1, 2, 2, 1, 8, 6, 7` and representatives for `n ≤ 7`, then the vector `(n, g, ε₂, ε₃, widths)` and its mirror invariance.
- **Freeness of torsion-free subgroups (0.3)** — rank `1 + n/6`. This needs Kurosh from FreeGroupsAndLimitGroups.
- **The Belyi cover (Layer 6)** — `j/1728` on `X(Γ̄)` with the mirror monodromy triple. The level-one map [`jSphere`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/LevelOne/Sphere.html#TauCeti.ModularGroup.jSphere) to the Riemann sphere is available to build on.
