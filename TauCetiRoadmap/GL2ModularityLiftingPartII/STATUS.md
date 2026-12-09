<!--tauceti-status:v1 {"roadmap":"GL2ModularityLiftingPartII","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"level data and descent objects of §0.1 (Chebotarev auxiliary-prime input is available), coherent homology, Hecke duality and vexing coefficient types","state":"untouched"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"079083f17cf2f391c7209ce9634c43e225f7757bd6a328c0e99440fc3f0d3540","roadmap":"GL2ModularityLiftingPartII","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: GL2ModularityLiftingPartII

This file documents the status of the GL2ModularityLiftingPartII roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer of the roadmap has a proved milestone yet. What exists are two inputs that the README names: the scalar character twist from its conventions, and a Chebotarev theorem with a norm congruence. The second one serves the auxiliary-prime choice in the weight-one level data. Everything from the weight-one levels (Layer 0) through the Jacobian multiplicity calculation (Layer 8) is untouched.

### Named results

- **Chebotarev density with a norm congruence**: for a finite Galois extension L/K of number fields and a modulus m coprime to the discriminant of L, the primes of K with a prescribed Frobenius class and absolute norm in a prescribed unit class mod m have a Dirichlet density, and [there are infinitely many of them](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebotarev/Density/NormCongruence.html#NumberField.Chebotarev.infinite_frobeniusPrimeSet_inter_setOf_natCast_absNorm_eq) ([`hasDirichletDensity_frobeniusPrimeSet_inter_setOf_natCast_absNorm_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebotarev/Density/NormCongruence.html#NumberField.Chebotarev.hasDirichletDensity_frobeniusPrimeSet_inter_setOf_natCast_absNorm_eq)).
- **Rational primes in a residue class with prescribed Frobenius**: the specialisation to L/ℚ. This is what §0.1 uses to find an auxiliary prime r with trivial residual Frobenius and r ≢ 1 mod p ([`infinite_setOf_prime_natCast_eq_forall_isArithFrobAt_isConj`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebotarev/Density/NormCongruence.html#NumberField.Chebotarev.infinite_setOf_prime_natCast_eq_forall_isArithFrobAt_isConj)).

### Notable definitions and infrastructure

- **The scalar twist** of a matrix representation ρ by a character η, g ↦ η(g)ρ(g) ([`MonoidHom.scalarTwist`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/ScalarTwist.html#MonoidHom.scalarTwist)). It realises the README's `twist` convention in arbitrary dimension and carries every law the README lists: trivial and inverse twists, composition, trace and determinant formulas, compatibility with reduction, and the bound ab on image size. It also has facts beyond the README's list: unramifiedness passes to the twist, finite image is preserved exactly when the character has finite image ([`finite_range_scalarTwist_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/ScalarTwist.html#MonoidHom.finite_range_scalarTwist_iff)), and the projectivization does not change.

### Roadmap coverage

Layers 0–8 are all untouched. In Layer 0, §0.1 has its Chebotarev input for choosing the auxiliary prime, but the level data itself has not landed: the Katz/descent objects, the fine rigidified models and the diamond quotients. The vexing-prime coefficient types (§§0.5–0.10) have not landed either. Nothing has landed for degeneracy, descent and balancedness (Layer 1), Hasse doubling and unramifiedness (Layers 2–3), the Bianchi levels, homology and balancedness (Layers 4–5), minimal R = T by balanced patching (Layer 6), modularity lifting and finite image (Layer 7), or scalar-Frobenius multiplicity (Layer 8). Beyond the twist, the remaining conventions predicates (adic continuity, absolute reducibility on a subgroup, inertia invariants, the weight-one residual hypotheses and `IsMinimalLift`) do not appear in the work reported here.

## The frontier

- **Conventions predicates for the headline signatures.** Define adic continuity, `IsReducibleOn`, `inertiaInvariants`, `IsWeightOneResidual` and `IsMinimalLift` on G_ℚ → GL₂(A), and specialise the scalar twist to that setting. These are signature-level definitions, and the headline statements are phrased in terms of them.
- **Weight-one level data (§0.1).** The auxiliary-prime choice is now supplied. What remains is the conductor Katz/descent object, its fine rigidified models and the p-power diamond quotient. This is blocked on AlgebraicModularFormsAndSerreWeights §R15.1 and on gap:conductor-rigidified-descent.
- **Dual coherent homology and Hecke duality (§§0.3–0.4).** The Pontryagin-dual modules Hᵢ(X, L) and the root-Fricke comparison. Both depend on the twisted coherent duality owned by AlgebraicModularFormsAndSerreWeights.
- **Coherent diamond-cover descent and balancedness (§§1.4–1.5).** This is the input that Layer 6's patching consumes. It needs the Layer 0 level data and the balanced predicate from DeformationAndDerivedPatchingAlgebra §§5.1–5.5.
- **Bianchi minimal datum and levels (§§4.1–4.2).** Independent of the weight-one lane and untouched. The README keeps Conjecture A as an explicit assumption of the conditional Bianchi R = T downstream.
