<!--tauceti-status:v1 {"roadmap":"EulerSystemsAndKolyvaginSystems","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the Galois-module Selmer triple and twisted Cartier dual, arithmetic duality terms of 0.2, linear growth, Selmer modules of quotients, core rank (0.5-0.10)","state":"partial"},{"id":"Layer 1","remaining":"ramification of K(q)/K(1) and inertia, s | r and F(r) (1.1), the uniform depth bound for lattices (1.3), then 1.2 and 1.4-1.23","state":"partial"},{"id":"Layer 2","remaining":"Euler polynomials at Frobenius on T and its dual, and Euler systems themselves (2.2-2.9)","state":"partial"},{"id":"Layer 3","remaining":"induced module and lifts (3.2), Kolyvagin systems, derivative classes and the Euler-to-Kolyvagin map","state":"partial"},{"id":"Layer 4","remaining":"the Selmer graph and sheaf beyond the index combinatorics, Selmer lengths across edges, Cassels structure, and the descent bounds","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"a2bed9546e68b3013cafc4554d7699f8cfab77e0f171298a553b642cd2a2b2e1","roadmap":"EulerSystemsAndKolyvaginSystems","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: EulerSystemsAndKolyvaginSystems

This file documents the status of the EulerSystemsAndKolyvaginSystems roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebra under Layers 0–4 is in place: N(P) and coefficient duality, Γ_q and Γ_r short of ramification, the reducibility depth, the abstract operators, and all of Layer 4.6. Selmer triples, Euler and Kolyvagin systems and the descent bounds are not defined, and Layers 5–8 have not begun.

### Named results

- **Kolyvagin's identity** — for a generator σ of a cyclic group of order n, the derivative D_σ = Σ i σ^i satisfies (σ − 1)D_σ = n − N_Γ ([`sub_one_mul_kolyvaginDerivative_natCard`](https://taucetiproject.org/docs/TauCeti/Algebra/MonoidAlgebra/KolyvaginDerivative.html#TauCeti.sub_one_mul_kolyvaginDerivative_natCard)). A [lifted form](https://taucetiproject.org/docs/TauCeti/Algebra/MonoidAlgebra/KolyvaginDerivative.html#TauCeti.sub_one_mul_kolyvaginDerivative_lifted) holds with no assumption on the order of σ.
- **Relative reciprocity for Γ_q and Γ_r** — Gal(K(q)/K(1)) is the maximal p-quotient of the kernel of Cl_q → Cl ([`kerRayClassToClassGroupPrimaryArtinEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/PrimaryRay/Basic.html#TauCeti.ClassFieldTheory.kerRayClassToClassGroupPrimaryArtinEquiv)), and it is [cyclic](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/PrimaryRay/Cyclic.html#TauCeti.ClassFieldTheory.isCyclic_primaryRayClassField_one_primaryRayClassField) for a prime modulus. For pairwise coprime moduli, restriction identifies Γ_r with [the product of the Γ_q](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/PrimaryRay/Compositum.html#TauCeti.ClassFieldTheory.galPrimaryRayCompositumEquivPi).
- **The module lemmas of the self-dual induction** — over a discrete valuation ring, elementary divisors [grow along injections](https://taucetiproject.org/docs/TauCeti/Algebra/Module/DiscreteValuationRing/ElementaryDivisors.html#TauCeti.IsDiscreteValuationRing.exists_lt_and_le_of_injective). Across the induction step's exact sequences, the doubled modules satisfy [d_i(M′) ≥ d_{i+2}(M)](https://taucetiproject.org/docs/TauCeti/Algebra/Module/DiscreteValuationRing/SelfDualInduction.html#TauCeti.IsDiscreteValuationRing.exists_lt_and_le_of_exact), together with the other comparisons of Layer 4.6(b).
- **Adic character biduality** — a complete module with finite reductions is the full additive dual of its ideal-power torsion characters ([`adicEvalEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/CharacterModule/Bidual.html#TauCeti.CharacterModule.adicEvalEquiv)). A [discrete counterpart](https://taucetiproject.org/docs/TauCeti/Algebra/Module/CharacterModule/Bidual.html#Ideal.FG.discreteEvalEquiv) holds for torsion modules of cofinite type.
- **Matlis generators of a finite local ring** — a finite local ring has an additive character whose kernel contains no nonzero ideal exactly when it is self-injective, which holds exactly when its socle is simple ([`tfae_exists_isMatlisGenerator`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/CharacterModule/MatlisGenerator.html#CharacterModule.tfae_exists_isMatlisGenerator)).

### Notable definitions and infrastructure

- **Squarefree conductors.** The set N(P) of [squarefree products of primes of P](https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/Ideal/Squarefree.html#Set.squarefreeConductors) is order-isomorphic to the finite subsets of P, and its covering relations are the single-prime steps n → nq. It indexes Kolyvagin systems and the Selmer graph.
- **Reducibility depth.** The [reducibility depth](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Irreducible/ReducibilityDepth.html#Representation.reducibilityDepth) of Liu–Tian–Xiao–Zhang–Zhu measures the failure of residual irreducibility. It [vanishes when the reduction is absolutely irreducible](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Irreducible/ReducibilityDepth.html#Representation.reducibilityDepth_eq_zero_of_isAbsolutelyIrreducible_baseChange); it is the error constant of the error-tolerant bounds.
- **The compositum K(r).** The derivative classes of Layer 3 will be built over the [compositum](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/PrimaryRay/Compositum.html#TauCeti.ClassFieldTheory.primaryRayCompositum) of K(1) with the primary ray class fields K(q).

### Roadmap coverage

**Layer 0** is partial. In place are:

- N(P) with all its checks (0.1), and the compact–discrete character biduality of 0.1, with continuity of the contragredient action in both directions;
- the Matlis-generator trace comparison of 0.2 and the [category of quotients](https://taucetiproject.org/docs/TauCeti/Algebra/Category/IdealQuotCat.html#TauCeti.IdealQuotCat) of 0.3;
- the unramified case of 0.4 and the [classification by torsion lengths](https://taucetiproject.org/docs/TauCeti/Algebra/Module/PrincipalArtinian.html#TauCeti.IsLocalRing.nonempty_linearEquiv_iff_forall_length_torsionBy_eq) that 0.8 uses;
- abstract Selmer data, with the [left half of the change-of-conditions sequence](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SelmerData/ChangeOfConditions.html#TauCeti.SelmerData.exact_inclusion_localConditionComparison).

Still missing are the Galois-module Selmer triple and Cartier dual with its cyclotomic twist, the arithmetic duality terms of 0.2, and 0.5–0.10.

**Layer 1** is partial. 1.1 lacks the ramification of K(q)/K(1), Γ_q as inertia in Γ_r, and compatibility with s | r and with F(r). 1.3 is done except for the uniform depth bound for lattices, and 1.2 and 1.4–1.23 are untouched.

**Layers 2 and 3** are partial, with only algebra. Layer 2 has the det(1 − Xf) algebra of 2.1. Layer 3 has the operator identities of 3.1, the [scaled inverse](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Isomorphisms.html#LinearMap.scaledInverse) of 3.5 and the lifted identity of 3.11(a).

**Layer 4** is partial: 4.6 is complete, and the conductor combinatorics for 4.1 are in.

**Layers 5–8** are untouched.

## The frontier

- **The Selmer triple (Layer 0.1)** — package a Galois module T, a Selmer structure F with support containing S_p ∪ S_∞, and P disjoint from Σ(F), with the Cartier dual T^* = Hom(T, μ_{p^∞}). N(P), the abstract Selmer kernel and the character biduality are ready.
- **Ramification of K(q)/K(1) (Layer 1.1)** — show that K(q)/K(1) is totally ramified above q and unramified elsewhere, so that Γ_q is the inertia group of q in Γ_r. Then make the product decomposition compatible with s | r and extend it to F(r).
- **The uniform depth bound (Layer 1.3)** — for a lattice R with R ⊗ ℚ absolutely irreducible, bound the reducibility depth of every R/λ^m R uniformly in m (LTXZZ Lemma 2.3.3).
- **Euler polynomials at Frobenius (Layer 2.1)** — specialise det(1 − Xf) to Frobenius on T and on its Tate dual, and derive the congruence modulo N(q) − 1 comparing the two conventions.
- **Arithmetic duality and the core rank (Layers 0.2, 0.5–0.8)** — complete the change-of-conditions sequence with its dual terms, then prove linear growth and compute Selmer modules of quotients. This needs finite Poitou–Tate from ArithmeticGaloisDuality R02.4.
