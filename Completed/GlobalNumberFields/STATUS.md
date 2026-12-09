<!--tauceti-status:v1 {"roadmap":"GlobalNumberFields","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"done"},{"id":"Layer 9","state":"done"},{"id":"Layer 10","state":"done"},{"id":"Layer 11","state":"done"}],"readme_sha":"d8e027e5e7e59b647dbaabdd59bcf2604ea9efe158508daa51e0d5e0d55c8a1b","roadmap":"GlobalNumberFields","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: GlobalNumberFields

This file documents the status of the GlobalNumberFields roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All twelve layers are done, and the roadmap is complete. Recent work refines finished layers. In the most recent of these refinements, the orders layer gained the description of maximal quadratic orders by fundamental discriminants, and order morphisms now act on field elements as ring homomorphisms.

### Named results

- **The ray class ideal count** — every ray class has the same main coefficient, including the Euler factors at primes dividing the modulus, and a uniform power-saving error ([`TauCeti.GlobalNumberFields.rayClassIdealCount`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/NumberTheory/NumberField/Global/RayClass/Count/Asymptotic.html#TauCeti.GlobalNumberFields.rayClassIdealCount)).
- **Finite-order Hecke characters are ray class characters** — a Hecke character has finite order exactly when it factors through some ray class group ([`TauCeti.GlobalNumberFields.HeckeCharacter.isFiniteOrder_iff_exists_rayClassCharacter`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/NumberTheory/NumberField/Global/HeckeCharacter/FiniteOrder.html#TauCeti.GlobalNumberFields.HeckeCharacter.isFiniteOrder_iff_exists_rayClassCharacter)).
- **The cyclotomic ray class group is the Galois group** — the ray class group of `ℚ` modulo `(n)·∞` is `Gal(ℚ(ζ_n)/ℚ)`, and the class of a prime not dividing `n` is its arithmetic Frobenius ([`TauCeti.GlobalNumberFields.ratModulusEquivGal`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/NumberTheory/NumberField/Global/Cyclotomic/RayClass.html#TauCeti.GlobalNumberFields.ratModulusEquivGal)).
- **Picard groups of orders are ray class quotients** — `Pic O` is a quotient of the ray class group of the conductor, and `NarrowPic O` is a quotient of the same group with every real place added, so both are finite ([`TauCeti.GlobalNumberFields.NumberFieldOrder.mem_ker_rayClassToPic`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Orders/RayClass.html#TauCeti.GlobalNumberFields.NumberFieldOrder.mem_ker_rayClassToPic)).
- **Maximal quadratic orders** — for every `D ≡ 0, 1 mod 4`, the order `ℤ[(D + √D)/2]` is the full integral closure of `ℤ` exactly when `D` is a fundamental discriminant ([`TauCeti.QuadraticOrder.toSubalgebra_eq_integralClosure_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticOrder/Basic.html#TauCeti.QuadraticOrder.toSubalgebra_eq_integralClosure_iff)).

### Notable definitions and infrastructure

- **`S`-integral finite adeles** `∏_{v∈S} K_v × ∏_{v∉S} 𝒪_v` exhaust the finite adeles and are the closure of the `S`-integers. They turn the restricted-product condition into something proofs can use ([`IsDedekindDomain.FiniteAdeleRing.sIntegralAdeles`](https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/FiniteAdeleRing/Basic.html#IsDedekindDomain.FiniteAdeleRing.sIntegralAdeles)).
- **The splitting `C_K ≃ C_K¹ × ℝ>0`** is an isomorphism of topological groups once an infinite place is chosen. It reduces questions about the idele class group to its compact norm-one part ([`TauCeti.GlobalNumberFields.normOneProdEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Ideles/Norm/Splitting.html#TauCeti.GlobalNumberFields.normOneProdEquiv)).
- **Ideals away from the conductor** — extension and contraction are inverse monoid isomorphisms between the nonzero ideals of an order and those of `𝓞_K` that are prime to the conductor. Arithmetic of an order away from its conductor therefore reduces to the maximal order ([`TauCeti.GlobalNumberFields.NumberFieldOrder.integralIdealsAwayConductorEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Orders/AwayConductor/Basic.html#TauCeti.GlobalNumberFields.NumberFieldOrder.integralIdealsAwayConductorEquiv)).

### Roadmap coverage

Layers 0–11 are all done.

- **Layers 0–3:** places and the product formula, weak approximation with a prescribed sign at every real place, moduli and ray class groups with their transitions, the exact sequence and class-number formula, and the uniform ray-class count.
- **Layers 4–8:** finite and full adeles, compactness of `𝔸_K/K`, ideles and the compact norm-one class group, the ray-class dictionary for open congruence subgroups, and topological base change in extensions.
- **Layers 9–11:** Hecke and ray class characters with conductors, infinity types and the cyclotomic case, and orders with Picard and narrow Picard groups, the Gorenstein criterion and functoriality along order morphisms.

The class-number and unit-theorem corollaries of Layer 6 remain agreement results, not independent proofs.

## The frontier

- **Hand-off to consumers** — every layer's contracts are in place, and class field theory already uses them to identify [ray-class reciprocity on ideals with the ideal-theoretic Artin map](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Global/AdmissibleModulus/Reciprocity.html#TauCeti.ClassFieldTheory.rayClassArtinMap_comp_rayClassMk). Reciprocity itself, ring class fields, L-functions and Chebotarev belong to their own roadmaps.
- **Independent idelic finiteness** — finiteness of the class group and Dirichlet's unit theorem are recovered from compactness of `C_K¹` only as agreement corollaries, because compactness was proved using them. A proof of compactness that avoids them would be new work, beyond the roadmap as stated.
