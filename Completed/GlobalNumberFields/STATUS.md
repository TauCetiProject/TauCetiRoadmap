<!--tauceti-status:v1 {"roadmap":"GlobalNumberFields","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"done"},{"id":"Layer 9","state":"done"},{"id":"Layer 10","state":"done"},{"id":"Layer 11","state":"done"}],"readme_sha":"d8e027e5e7e59b647dbaabdd59bcf2604ea9efe158508daa51e0d5e0d55c8a1b","roadmap":"GlobalNumberFields","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: GlobalNumberFields

This file documents the status of the GlobalNumberFields roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All twelve layers are done, and the roadmap is complete. The most recent addition is in Layer 8: the Galois action on ideles is now identified with transport along a field isomorphism, and that transport is computed one finite place at a time.

### Named results

- **The ray class ideal count** — every ray class has the same main coefficient, including the Euler factors at primes dividing the modulus, and a uniform power-saving error ([`TauCeti.GlobalNumberFields.rayClassIdealCount`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/RayClass/Count/Asymptotic.html#TauCeti.GlobalNumberFields.rayClassIdealCount)).
- **Strong approximation** — with the archimedean places omitted, a number field is dense in its finite adeles ([`IsDedekindDomain.FiniteAdeleRing.denseRange_algebraMap`](https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/FiniteAdeleRing/Basic.html#IsDedekindDomain.FiniteAdeleRing.denseRange_algebraMap)).
- **Adelic base change** — for a finite extension `L/K`, `𝔸_K ⊗_K L ≃ 𝔸_L` is a continuous algebra isomorphism over `𝔸_K` for the module topology, and an open map ([`TauCeti.GlobalNumberFields.adeleBaseChangeEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Adeles/BaseChange.html#TauCeti.GlobalNumberFields.adeleBaseChangeEquiv)).
- **Finite-order Hecke characters are ray class characters** — a Hecke character has finite order exactly when it factors through some ray class group ([`TauCeti.GlobalNumberFields.HeckeCharacter.isFiniteOrder_iff_exists_rayClassCharacter`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/HeckeCharacter/FiniteOrder.html#TauCeti.GlobalNumberFields.HeckeCharacter.isFiniteOrder_iff_exists_rayClassCharacter)).
- **The cyclotomic ray class group is the Galois group** — the ray class group of `ℚ` modulo `(n)·∞` is `Gal(ℚ(ζ_n)/ℚ)`, and the class of a prime not dividing `n` is its arithmetic Frobenius ([`TauCeti.GlobalNumberFields.ratModulusEquivGal`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Cyclotomic/RayClass.html#TauCeti.GlobalNumberFields.ratModulusEquivGal)).

### Notable definitions and infrastructure

- **The splitting `C_K ≃ C_K¹ × ℝ>0`** is an isomorphism of topological groups once an infinite place is chosen. It reduces questions about the idele class group to its compact norm-one part ([`TauCeti.GlobalNumberFields.normOneProdEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Ideles/Norm/Splitting.html#TauCeti.GlobalNumberFields.normOneProdEquiv)).
- **Galois action as transport, place by place** — the action of `σ ∈ Aut(L/K)` on ideles is transport along `σ`. If an isomorphism carries the valuation of `w` to that of `w'`, the transported idele's coordinate at `w'` is the original coordinate at `w`, moved along `L_w ≃ M_{w'}`. Galois-equivariance arguments can therefore be run on local components ([`TauCeti.GlobalNumberFields.ideleFiniteCoord_unitsMap_adeleEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Ideles/Transport.html#TauCeti.GlobalNumberFields.ideleFiniteCoord_unitsMap_adeleEquiv)).
- **Ideals away from the conductor** — extension and contraction are inverse monoid isomorphisms between the nonzero ideals of an order and those of `𝓞_K` that are prime to the conductor. Arithmetic of an order away from its conductor therefore reduces to the maximal order ([`TauCeti.GlobalNumberFields.NumberFieldOrder.integralIdealsAwayConductorEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Orders/AwayConductor/Basic.html#TauCeti.GlobalNumberFields.NumberFieldOrder.integralIdealsAwayConductorEquiv)).

### Roadmap coverage

Layers 0–11 are all done.

- **Layers 0–3:** places and the product formula, weak approximation with a prescribed sign at every real place, moduli and ray class groups with their transitions, the exact sequence and class-number formula, and the uniform ray-class count.
- **Layers 4–8:** finite and full adeles, discreteness of `K` and compactness of `𝔸_K/K`, strong approximation, ideles and the compact norm-one class group, and the ray-class dictionary for open congruence subgroups. In extensions there is topological base change with norm compatibility, and a [continuous Galois action on ideles](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Ideles/GaloisAction.html#TauCeti.GlobalNumberFields.continuous_idele_smul) and on idele classes.
- **Layers 9–11:** Hecke and ray class characters with conductors, the three infinity-type carriers with their comparison maps, and the cyclotomic case. For orders, [Picard groups are ray class quotients](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Orders/RayClass.html#TauCeti.GlobalNumberFields.NumberFieldOrder.mem_ker_rayClassToPic), and the narrow Picard group of the maximal order is the narrow class group. The Gorenstein criterion is proved, and so is the cubic example of a proper ideal whose class [is not a unit](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Orders/CubeRootTwo.html#TauCeti.GlobalNumberFields.not_isUnit_mkIdealClassMonoid_cubeRootTwoIdeal).

The class-number and unit-theorem corollaries of Layer 6 are still agreement results, not independent proofs.

## The frontier

- **Hand-off to consumers** — every layer's contracts are in place. Class field theory already uses them to identify [ray-class reciprocity on ideals with the ideal-theoretic Artin map](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Global/AdmissibleModulus/Reciprocity.html#TauCeti.ClassFieldTheory.rayClassArtinMap_comp_rayClassMk), and its idele-class Galois module rests on the Galois action described above. Reciprocity itself, ring class fields, L-functions and Chebotarev belong to their own roadmaps.
- **Independent idelic finiteness** — finiteness of the class group and Dirichlet's unit theorem are recovered from [compactness of `C_K¹`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Ideles/Norm/Compact.html#TauCeti.GlobalNumberFields.IdeleClassGroup.isCompact_normOne) only as agreement corollaries, because compactness was proved using them. A proof of compactness that avoids them would be new work, beyond the roadmap as stated.
