<!--tauceti-status:v1 {"roadmap":"ClassFieldTheory","to_sha":"017645e1e702a05c75900a92601120c608b8fde3","ts":"2026-12-26T21:52:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","remaining":"§7.3 uniqueness of the local Artin map from the Frobenius and norm conditions (eq_artinMap_of_isArithFrobeniusLift_of_normGroup)","state":"partial"},{"id":"Layer 8","state":"done"},{"id":"Layer 9","state":"done"},{"id":"Layer 10","state":"done"},{"id":"Layer 11","remaining":"§11.3 item 2: the character g ↦ η_{E/F}(det g) of GL_n(𝔸_F), trivial on GL_n(F)","state":"partial"},{"id":"Layer 12","state":"done"},{"id":"Layer 13","remaining":"§13.2: ι on (𝓞_L ⊗ ℤ_p)^×/closure(U_f) via LocalUnitsAt, exactness in that form, and ι(u) = globalArtinMap(u_p)⁻¹","state":"partial"},{"id":"Layer 14","state":"done"}],"readme_sha":"70cec8c425e992e88c7e6ce9929f5bbdfc593a21f88b6579537b4091c6d5f734","roadmap":"ClassFieldTheory","to_sha":"017645e1e702a05c75900a92601120c608b8fde3"}-->
# Status: ClassFieldTheory

This file documents the status of the ClassFieldTheory roadmap up until `017645e` (2026-12-26T21:52:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The headline theorems are proved, from Tate's theorem and the abstract Artin map through local and global existence to Kronecker–Weber and Hilbert reciprocity. The quadratic character of §11.3 and the local norm character of §7.2 are now essentially complete. Three narrow targets remain. The uniqueness of the local Artin map (§7.3, newly added to the README) has not begun. The idelic form of the `f·p^∞` tower limit (§13.2) is unfinished, and so is the adelic character `η ∘ det` (§11.3).

### Named results

- **Tate's theorem** — for a class formation, [`tateIso`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Formation/Tate/Theorem.html#TauCeti.ClassFieldTheory.ClassFormation.tateIso) is the cup product with the fundamental class. It gives `Ĥ^r(U/V, ℤ) ≃ Ĥ^{r+2}(U/V, A^V)` in every integer degree.
- **Local existence** — over a local field of characteristic zero, every subgroup of finite index in `Kˣ` is the norm subgroup of a finite abelian extension ([`localAbelianExistence`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/LocalExistence/Existence.html#TauCeti.ClassFieldTheory.localAbelianExistence)).
- **The global class-field correspondence** — the open subgroups of finite index in `C_K` correspond, with order reversed, to the finite abelian extensions of `K` ([`globalClassFieldCorrespondence`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/GlobalExistence/Correspondence.html#TauCeti.ClassFieldTheory.globalClassFieldCorrespondence)).
- **The Kronecker–Weber theorem** — every finite abelian extension of `ℚ` embeds in a cyclotomic field ([`kroneckerWeber`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/KroneckerWeber.html#TauCeti.ClassFieldTheory.kroneckerWeber)).
- **Reciprocity for the quadratic character** — for a quadratic extension `E/F` of number fields, `∏_v η_v` is trivial on `Fˣ` and is [the Galois character read through the global Artin map](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Global/IdeleClass/QuadraticCharacter.html#TauCeti.ClassFieldTheory.quadraticIdeleCharacter_eq_lift_globalArtinMap). Over `ℚ` it is [the Hecke character of `χ_D`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Global/QuadraticCharacter/Rat.html#TauCeti.ClassFieldTheory.quadraticHeckeCharacter_rat).

### Notable definitions and infrastructure

- **The global invariant**: [`globalInv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Global/ClassFormation.html#TauCeti.ClassFieldTheory.globalInv) sums the local invariants of an idele lift after refinement. This is what makes the idele classes a class formation.
- **The norm character**: [`normCharacter`](https://taucetiproject.org/docs/TauCeti/RingTheory/Norm/Character.html#TauCeti.normCharacter) is the `±1` indicator of the norm group of a quadratic étale algebra. Over a local field it is now described completely: by the local Artin map, by Hilbert symbols, by its conductor, by its unramified lift and on `GL_n(K)`. It is the local factor from which the global quadratic character is assembled.
- **The local units above `p`**: [`LocalUnitsAt`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Ideles/LocalUnits/Basic.html#TauCeti.GlobalNumberFields.LocalUnitsAt) is `(𝓞_L ⊗ ℤ_p)^×`. It comes with its reductions modulo `pⁿ`, a level-by-level closure test and the idele `u_p`, and it is the source the §13.2 limit map is meant to have.

### Roadmap coverage

Layers 0–6, 8–10, 12 and 14 are done.

Layer 7 is partial. §7.1 and §7.2 are done. The last items of §7.2 are the [continuous character `η ∘ det`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Algebra/Norm/Determinant.html#Continuous.normCharacterDet), the unramified lift `(−1)^{v_L}` and the conductor read through `characterConductorExp`. §7.3, the uniqueness of the local Artin map, is new to the README, and the index holds no `eq_artinMap_of_isArithFrobeniusLift_of_normGroup` or equivalent.

Layer 11 is partial only by one item. §11.1 and §11.2 are done. In §11.3, items 1 and 3–5 are in the index: reciprocity, unramified primes, `χ_D` over `ℚ` and the CM case. Item 2 is in apart from one clause: the kernel, the index two and the finite-order Hecke character are there. The missing clause is the character `g ↦ η_{E/F}(det g)` of `GL_n(𝔸_F)` trivial on `GL_n(F)`.

Layer 13 is partial. §13.1 and §13.3 are done. In §13.2, the limit isomorphism and the unit kernels at each level are in the index. So is the limit sequence in terms of `lim_n (𝓞_L/pⁿ)^×`, which earlier reports had not recorded. The units [map onto the kernel of `lim_n Cl_{pⁿ𝔣} → Cl_𝔣`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/PowerRayTower/UnitLimit.html#TauCeti.ClassFieldTheory.range_limMap_rayTowerUnitsTowerHom), and their [kernel is the levelwise image of `U_f`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/PowerRayTower/UnitLimit.html#TauCeti.ClassFieldTheory.mem_ker_limMap_rayTowerUnitsTowerHom_iff).

## The frontier

- **The adelic determinant character (§11.3, item 2)**: what remains is `g ↦ η_{E/F}(det g)` on `GL_n(𝔸_F)` and its triviality on `GL_n(F)`. The idele class character and the local `GL_n(K)` characters it would be assembled from are both in place.
- **The idelic form of the tower limit (§13.2)**: the limit sequence is proved for `lim_n (𝓞_L/pⁿ)^×`. What remains has three parts. One is to identify that limit with `LocalUnitsAt`, which gives `ι : (𝓞_L ⊗ ℤ_p)^×/closure(U_f) → G_f` as an injective continuous map. The others are exactness in that form and `ι(u)|_{L(f pⁿ)} = globalArtinMap(u_p)⁻¹`. Lemmas on integral unit ideles in congruence subgroups now [compute the ray class of a reduced adelic unit](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Ideles/Ray/IntegralUnits.html#TauCeti.GlobalNumberFields.residueRayClass_unitsMap_integralAdelesToQuotient), which is the step the idelic description needs.
- **Uniqueness of the local Artin map (§7.3)**: a homomorphism `Kˣ → G_K^ab` that sends uniformizers to Frobenius lifts and kills a field `L` only on norms from `L` is `artinMap K`, in either characteristic. Both properties of `artinMap K` are already in the index ([Frobenius at uniformizers](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Local/Unramified.html#TauCeti.ClassFieldTheory.isArithFrobeniusLift_of_mk_eq_artinMap_uniformizer), [the norm criterion](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Local/ArtinMap.html#TauCeti.ClassFieldTheory.mem_normGroup_iff_restrictNormalHom_eq_one_of_mk_eq_artinMap)). The uniqueness argument through `LK_d` is not.
