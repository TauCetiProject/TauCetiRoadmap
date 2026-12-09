<!--tauceti-status:v1 {"roadmap":"PotentialAutomorphyDworkMotivesPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.1 inverses and pseudo-reflection base change; §§0.3–0.12: Levelt in this ordering, unitary groups, Hermitian forms, transvection-group classification","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"461b7add690ff19a295171a2f8d66e9cc92992a5ebaa1c527748507955bed96c","roadmap":"PotentialAutomorphyDworkMotivesPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: PotentialAutomorphyDworkMotivesPartII

This file documents the status of the PotentialAutomorphyDworkMotivesPartII roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the bottom of Layer 0 exists. The basic theory of pseudo-reflections and transvections (§0.1) and the rank-one difference of companion matrices (§0.2) are in place. The other Layer 0 sections have not started: Levelt's theorem in this roadmap's form, unitary groups and Hermitian forms, normal-subgroup and classification inputs. Neither has anything about the Dwork pencil itself, in Layers 1–9.

### Named results

- **Characteristic polynomial of a pseudo-reflection.** A pseudo-reflection `g` of a nonzero free module of rank `n` has characteristic polynomial `(X − 1)^{n−1}(X − det g)`, and a transvection has `(X − 1)^n` ([`LinearEquiv.charpoly_of_mem_dilatransvections`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Transvection.html#LinearEquiv.charpoly_of_mem_dilatransvections)).
- **Semisimple pseudo-reflections are diagonalisable.** A pseudo-reflection that is not a transvection splits the space into its fixed hyperplane and a line on which it acts by `det g ≠ 1` ([`LinearEquiv.isCompl_fixedSubmodule_eigenspace_det`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Transvection.html#LinearEquiv.isCompl_fixedSubmodule_eigenspace_det)).
- **Transvections are the unipotent pseudo-reflections.** Over a division ring, a pseudo-reflection is a transvection exactly when it is unipotent ([`LinearEquiv.mem_transvections_iff_isNilpotent_sub_one`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Transvection.html#LinearEquiv.mem_transvections_iff_isNilpotent_sub_one)). On a finite free module, it is one exactly when its determinant is one ([`LinearEquiv.mem_transvections_iff_det_eq_one`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Transvection.html#LinearEquiv.mem_transvections_iff_det_eq_one)).
- **Companion matrices differ by a rank-one map.** For distinct monic `p`, `q` of equal degree over a domain, with `p(0)` a unit, `C(q)C(p)⁻¹ − 1` has rank exactly one ([`Polynomial.rank_reindex_companion_mul_inv_companion_sub_one_eq_one`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Charpoly/Companion.html#Polynomial.rank_reindex_companion_mul_inv_companion_sub_one_eq_one)). This is §0.2 in a little more generality than a field.
- **Levelt's irreducibility theorem.** Over any field extension, companion matrices of two coprime monic polynomials of the same degree have no common proper nonzero invariant subspace ([`Polynomial.levelt_irreducible_field`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/Levelt.html#Polynomial.levelt_irreducible_field)). It predates this roadmap's own work and is the input that §0.4 is to transport.

### Notable definitions and infrastructure

- **Displacement of a transvection.** The map `g − 1` for `g = transvection f v` is the rank-one map `x ↦ f(x)v` and satisfies `(g − 1)² = f(v)(g − 1)` ([`LinearMap.transvection.sub_one_sq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Transvection.html#LinearMap.transvection.sub_one_sq)). Most of the §0.1 characterisations reduce to this identity.
- **First-column support of the companion displacement.** `C(q)C(p)⁻¹` is the identity outside its first column ([`Polynomial.reindex_companion_mul_inv_companion_sub_one_apply_eq_zero_of_ne_zero`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Charpoly/Companion.html#Polynomial.reindex_companion_mul_inv_companion_sub_one_apply_eq_zero_of_ne_zero)). §§4.5 and 5.1 use this reading of the monodromy at one.

### Roadmap coverage

Layer 0 is partial. §0.2 is done. §0.1 is done except for two clauses that are not among the new declarations: inverses, and extension of scalars for general pseudo-reflections (extension of scalars for transvections did land). §§0.3–0.12 have not started: the rigidity and irreducibility statements in this roadmap's ordering of the triple, finite unitary groups, Hermitian and skew-Hermitian forms, conjugate self-dual representations, normal subgroups, the cross-characteristic comparisons, the classification of transvection-generated groups, and the Goursat-type product lemma. Layers 1–9 are untouched: the pencil and its exponent data, the eigen-local-systems, Katz's comparison, complex and residual monodromy, Gauss sums, the local `p`-adic properties, ordinarity near infinity and the switching theorems.

## The frontier

- **Levelt's theorem in the roadmap's ordering (§§0.3–0.4).** Both §0.1 and §0.2 are now available. What remains is to transport HypergeometricMotives §3.4 to the order `(h₀, h₁, h∞)` with `h₀h₁h∞ = 1`, which gives rigidity and absolute irreducibility of the hypergeometric group.
- **Inverses and extension of scalars in §0.1.** This means stating that inverses of pseudo-reflections and transvections are again pseudo-reflections and transvections, and that pseudo-reflections stay pseudo-reflections after extension of scalars.
- **Exponent data and index sets (§§1.1, 1.4–1.5).** These are pure combinatorics on `(ℤ/Nℤ)^N`: Qian's data and the self-dual data, their index sets `B(a)`, and their multiplicative stabilisers. They need no geometry and none of Layer 0, so they can start now.
- **Finite unitary groups and Hermitian forms (§§0.5–0.8).** This covers `GU_n` with its multiplier, orthonormal bases over finite fields by norm and trace surjectivity, and the Hilbert 90 argument making conjugate self-dual representations unitary.
- **Transvection-generated groups (§0.11).** This is the heaviest item in Layer 0. Rank at least three needs the Kantor-style reduction in the README. Rank two needs Dickson's classification from ArithmeticGaloisRepresentations §4.4, and the unitary case needs §§0.5–0.7 first.
