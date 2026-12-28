<!--tauceti-status:v1 {"roadmap":"AutomorphismsOfTheAffinePlane","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2: the affine, triangular and tame subgroups Aff_n, J, B, their semidirect decompositions and the degree on J","state":"partial"},{"id":"Layer 2","remaining":"top forms and support of a coordinate, degree reduction, Jung–van der Kulk, the amalgam Aff_2 *_B J","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"H¹ vanishing for Aff_n and J, classification of forms by H¹, triviality of H¹(G, Aut_K K[x,y]), Kambayashi's theorem","state":"partial"}],"readme_sha":"23f69d173ecec25f36131624e624537f267be5f40919c358e99e77fb14c19a14","roadmap":"AutomorphismsOfTheAffinePlane","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: AutomorphismsOfTheAffinePlane

This file documents the status of the AutomorphismsOfTheAffinePlane roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The foundations are done: the Jacobian, the chain rule, automorphisms of the line and the elementary facts about a coordinate of the plane. So are three of the four vanishing statements Kambayashi's argument needs. The affine and triangular subgroups have not been defined. Jung–van der Kulk, the amalgam, the tree, forms and Kambayashi's theorem have not begun.

### Named results

- **Automorphisms of the line** — over a reduced commutative ring, every automorphism of `R[X]` sends `X` to `aX + b` with `a` a unit ([`AlgEquiv.exists_apply_X_eq_C_mul_X_add_C`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Degree/Comp.html#AlgEquiv.exists_apply_X_eq_C_mul_X_add_C)). This is slightly more general than the roadmap's hypothesis that `R` is a domain.
- **The Jacobian of an automorphism is a constant unit** — over a reduced ring, the Jacobian determinant of an automorphism of `R[X_σ]` is a constant unit ([`AlgEquiv.exists_jacobian_eq_C`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Automorphism/Basic.html#AlgEquiv.exists_jacobian_eq_C)).
- **The quotient by a coordinate of the plane** — for an automorphism `α` of `R[x, y]`, the ring `R[x, y]/(α(x))` is a polynomial ring in one variable ([`AlgEquiv.quotientSpanApplyXEquivPolynomial`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Automorphism/Basic.html#AlgEquiv.quotientSpanApplyXEquivPolynomial)). Over a domain a coordinate is also [prime](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Automorphism/Basic.html#AlgEquiv.prime_apply_X), and its linear part [is nonzero](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Automorphism/Basic.html#AlgEquiv.exists_coeff_single_apply_X_ne_zero).
- **Hilbert 90 for the general linear group** — Galois cocycles with values in `GL_n` are coboundaries ([`TauCeti.GaloisDescent.exists_mul_map_eq_of_generalLinearGroup_cocycle`](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisCohomology/GeneralLinearHilbert90.html#TauCeti.GaloisDescent.exists_mul_map_eq_of_generalLinearGroup_cocycle)).
- **The additive Hilbert 90 for semilinear representations** — when a finite group acts faithfully on a field `L` and semilinearly on an `L`-vector space of any dimension, `H¹` vanishes ([`TauCeti.isCoboundary₁_of_isCocycle₁_of_faithfulSMul`](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisCohomology/AdditiveHilbert90.html#TauCeti.isCoboundary₁_of_isCocycle₁_of_faithfulSMul)).

### Notable definitions and infrastructure

- **The chain rule for Jacobian matrices** ([`TauCeti.matrixOf_pderiv_aeval`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Jacobian/Basic.html#TauCeti.matrixOf_pderiv_aeval)). The Jacobian matrix of a composite is a product, with one factor substituted. Every statement about Jacobians of automorphisms follows from it.
- **Vanishing of nonabelian `H¹` in an extension** ([`TauCeti.NonabelianH1.IsGroupExtension.subsingleton_nonabelianH1`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/ExactSequence.html#TauCeti.NonabelianH1.IsGroupExtension.subsingleton_nonabelianH1)). If the kernel and the quotient have trivial `H¹`, so does the extension. This is the semidirect-product step of §4.2, stated for any short exact sequence of topological `G`-groups.
- **Eliminating images of variables** ([`AlgEquiv.quotientSpanImageEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Ideal.html#AlgEquiv.quotientSpanImageEquiv)). In any number of variables, quotienting by the images of some variables under an automorphism leaves the polynomial ring in the remaining ones.

### Roadmap coverage

- **Layer 1 is partial.** §1.1 is done:
  - the chain rule;
  - the Jacobian determinant is a unit;
  - multiplicativity of degree on `R[X]` ([`AlgHom.natDegree_comp_apply_X`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Degree/Comp.html#AlgHom.natDegree_comp_apply_X)), and automorphisms of the line;
  - irreducibility of a coordinate, the quotient by it, and its nonzero linear part.

  §1.2 has not begun. The tree index holds no affine, triangular or tame subgroup of `Aut_k k[x, y]`. What it does hold is [`MvPolynomial.IsTriangular`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Triangular.html#MvPolynomial.IsTriangular), a property of triangular families of substitutions, not the group `J`.
- **Layers 2 and 3 are untouched.** The index has no degree reduction, Jung–van der Kulk, amalgam, tree action or bounded-degree conjugacy.
- **Layer 4 is partial.** §4.2 has everything except `H¹(G, Aff_n(K)) = 1` and `H¹(G, J(K)) = 1`, which wait on §1.2. The classification of forms by `H¹` (§4.1), the triviality of `H¹(G, Aut_K K[x, y])` (§4.3) and Kambayashi's theorem (§4.4) are absent.

## The frontier

- **The affine and triangular subgroups (§1.2).** Define `Aff_n`, `J`, `B` and the tame subgroup, together with the decompositions `Aff_n = kⁿ ⋊ GL_n` and `J = U ⋊ Q` and the degree formula on `J`. Layers 2–4 all depend on these; §1.1 already supplies everything they need.
- **Vanishing for `Aff_n` and `J` (end of §4.2).** All three ingredients are in place: the semilinear additive Hilbert 90, Hilbert 90 for `GL_n` and vanishing in an extension. What remains is to exhibit `Aff_n(K)` and `J(K)` as `G`-equivariant extensions once §1.2 exists.
- **Top forms and the support of a coordinate (§2.1).** The roadmap's route needs exponential maps on `k[x, y]` from LocallyNilpotentDerivationsAndExponentialMaps §§4.2 and 5.3. A search of the tree index finds none. Dicks's direct argument by leading terms in Laurent series, which the README allows instead, needs only §1.1.
- **Forms and nonabelian `H¹` (§4.1).** This is the classification of `K/k`-forms by `H¹(G, Aut_K(K ⊗ A₀))`, plus the finite-generation descent. It is independent of Layers 1–3 and could proceed in parallel.
- **Cocycles in an amalgam (§4.3, first statement).** The tree index has [`TauCeti.groupCohomology.pushoutILift`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/PushoutI.html#TauCeti.groupCohomology.pushoutILift), which glues cocycles on an amalgamated product. Whether it helps with the needed reduction into a factor is unclear. The rest of §4.3 waits on the amalgam of §2.3.
