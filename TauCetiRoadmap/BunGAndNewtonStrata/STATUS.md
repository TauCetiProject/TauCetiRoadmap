<!--tauceti-status:v1 {"roadmap":"BunGAndNewtonStrata","to_sha":"59c6e4584d9d4582b7963d3556b436844110024f","ts":"2026-12-21T12:28:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"B(G) groupoid and specialization to G(L) with B(G_m)=Z; rational filtered functors, pure inner twisting, isocrystal families, profinite classifying stacks","state":"partial"},{"id":"Layer 1","remaining":"existence of slopes and sigma-conjugacy for GL_n, decent representatives, kappa on sigma-classes, (nu, kappa) classification, algebraic J_b, B(G,{mu}) as classes","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"a84a00ae988e1a049437933793dc8f38cd1f4eaa72b19621dbf08c9717b28e76","roadmap":"BunGAndNewtonStrata","to_sha":"59c6e4584d9d4582b7963d3556b436844110024f"}-->
# Status: BunGAndNewtonStrata

This file documents the status of the BunGAndNewtonStrata roadmap up until `59c6e45` (2026-12-21T12:28:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is partial: the GL_n slope classification is done apart from existence of slopes and σ-conjugacy, as is the Newton side of the GL_n acceptable sets. Layer 0 has only the twisted-conjugacy quotient of an arbitrary group. Layers 2–4 on Bun_G have not begun.

### Named results

- **Realization of Newton vectors**: over the fraction field of the Witt vectors of a perfect field, a rational n-tuple is a Newton vector exactly when it is decreasing and is the slope tuple of [an isocrystal of height n](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/DecentBasis/WittVector.html#WittVector.isNewtonVector_iff_antitone_and_exists_bijective_hasNewtonSlopes). Over a rank-one discrete valuation, the condition that each slope's multiplicity clears its denominator [characterizes the realizable tuples](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/DecentBasis/Realization.html#TauCeti.exists_bijective_hasNewtonSlopes_iff).
- **Uniqueness of Newton slopes**: if σ fixes π and preserves a valuation with v(π) ≠ 1, any two slope tuples of a σ-semilinear map agree with multiplicity, and [at most one is decreasing](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/DecentBasis.html#LinearMap.HasNewtonSlopes.eq_of_antitone).
- **The basic member of the admissible set**: for a decreasing integral μ, [exactly one constant vector](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/NewtonVector.html#TauCeti.existsUnique_const_mem_admissibleNewtonVectors) is a Newton vector dominated by μ, and it [is the minimum](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/NewtonVector.html#TauCeti.dominates_const_of_mem_admissibleNewtonVectors) of that set. This is the GL_n Newton-side form of §1.33.
- **Finiteness of the admissible set**: for every integral μ, the Newton vectors dominated by μ [form a finite set](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/NewtonVector.html#TauCeti.finite_admissibleNewtonVectors). For μ = (1, 0) it is [exactly the ordinary (1, 0) and the basic (1/2, 1/2)](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/NewtonVector.html#TauCeti.admissibleNewtonVectors_one_zero).
- **Abelian twisted conjugacy is detected by coinvariants**: in an abelian group with automorphism τ, two elements are [τ-conjugate exactly when they have the same integral coinvariant class](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Cyclic/ZPowers.html#MonoidHom.toCoinvariants_id_eq_iff). Torsion is kept: for the sign automorphism of ℤ the coinvariants are ℤ/2.

### Notable definitions and infrastructure

- **Newton slopes of a semilinear map** ([`HasNewtonSlopes`](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/DecentBasis.html#LinearMap.HasNewtonSlopes)): a positive power Φ^r acts diagonally on some basis by π^{r s_i}. It is stated for any valued field with a Frobenius fixing π, and carries the whole GL_n slope theory.
- **Twisted conjugacy classes** ([`TwistedConjClasses`](https://taucetiproject.org/docs/TauCeti/GroupTheory/TwistedConjClasses.html#MonoidHom.TwistedConjClasses)): the quotient of a group by σ-conjugation, for any endomorphism σ. It comes with functoriality in intertwining homomorphisms and [descent of invariant functions](https://taucetiproject.org/docs/TauCeti/GroupTheory/TwistedConjClasses.html#MonoidHom.TwistedConjClasses.lift). This is the abstract B(G) of §0.6, before specialization to G(L).
- **The integral Kottwitz class of a representative** ([`toCoinvariants`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Cyclic/ZPowers.html#MonoidHom.toCoinvariants)): the coinvariant class of an equivariant homomorphism. It is [invariant under σ-conjugation](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Cyclic/ZPowers.html#MonoidHom.toCoinvariants_mul_mul_inv_map), natural, and surjective when the homomorphism is.

### Roadmap coverage

**Layer 0 is partial.** The §0.6 quotient exists in the generic form above. Its representative groupoid, its specialization to G(L) and B(G_m) ≅ ℤ are not found. Neither are rational filtered functors (§0.2), pure inner twisting (§0.7), families of G-isocrystals (§0.8) or locally profinite classifying stacks (§0.9).

**Layer 1 is partial.** For the GL_n classification of §1.11, uniqueness of slopes, the denominator condition and realization of every admissible tuple are proved. The Newton side of B(GL_n, {μ}) is in place: it is finite, contains μ itself and has the constant vector as its unique basic minimum. Duality ν ↦ −w₀ν transports it. The following exist at the level of abstract groups:
- σ-conjugation invariance of κ on representatives;
- the σ-centralizer as [the stabilizer of twisted conjugation](https://taucetiproject.org/docs/TauCeti/GroupTheory/FixedSubgroup/InnerTwist.html#MonoidHom.stabilizer_twistedConjAction), with its change of representative (§1.14);
- the twisted-conjugation formula for Frobenius norms (§1.9).

Still missing: existence of slopes and σ-conjugacy for GL_n, decent representatives, κ as a map on σ-classes, the general (ν, κ) classification, the algebraic J_b, straight elements, and acceptable sets of classes.

**Layers 2, 3 and 4 are untouched.**

## The frontier

- **Existence of Newton slopes**: every isocrystal over the Witt fraction field with algebraically closed residue field should have a tuple of Newton slopes. This is the Dieudonné–Manin input, owed by VectorBundlesAndIsocrystals Layer 1.
- **Injectivity in the GL_n classification** (`wittGL_newton_classification` in `Suggested.lean`): show that matrices with equal slopes are σ-conjugate. With existence of slopes, this completes the classification and turns the Newton-side admissible-set results into statements about B(GL_n, {μ}).
- **Decent representatives for GL_n** (§1.12): in a slope basis the r-fold Frobenius norm should become diag(p^{a_i}). The norm and period-multiple lemmas are in place; existence of slopes is the blocker.
- **κ on σ-classes** (§1.8): descent of invariant functions and σ-invariance of the coinvariant class both exist. What remains is to package the descended map and the abelian equivalence, then connect them to the representative Kottwitz homomorphism of ReductiveGroupsPartII §RG2.1.5.
- **B(G) as a groupoid over G(L)** (§0.6): the representative groupoid, and the specialization of the generic quotient to Hopf-algebra points with B(G_m) ≅ ℤ.
