<!--tauceti-status:v1 {"roadmap":"InverseGaloisAndArithmeticFundamentalGroupsPartII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"gluing (0.4), Hurwitz homology as braid-group homology (0.5), the element U_D (0.7), and U_D an isomorphism on R_n for large n (0.8)","state":"partial"},{"id":"Layer 1","remaining":"internal grading and Tor bounds (1.1-1.10); tensor comparison, null-homotopies and K-homology bounds (1.12-1.19)","state":"partial"},{"id":"Layer 2","remaining":"mapping class group identification, the arc complex, arc stabilizers and connectivity (2.1, 2.2, 2.5, 2.6); block inclusion injectivity","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"45ad222dcea6048ccb332de31569fddb7685a7cc5b971d005825872195f73d5f","roadmap":"InverseGaloisAndArithmeticFundamentalGroupsPartII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: InverseGaloisAndArithmeticFundamentalGroupsPartII

This file documents the status of the InverseGaloisAndArithmeticFundamentalGroupsPartII roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of the algebra of Layer 0 is in place: nonsplitting classes, the Hurwitz fibres, the component ring and the stability of exact-image strata. Layers 1 and 2 each have one construction: the K-complex with d² = 0, and the semisimplicial faces of the braid-coset model. Nothing has landed for the stabilization element U, Hurwitz homology as braid-group homology, the arc complex, the arc spectral sequence (Layer 3), the stability theorems (Layer 4) or the Betti bounds (Layer 5).

### Named results

- **Ellenberg–Venkatesh–Westerland, Lemma 3.2** — in a group whose order is not divisible by 4, the involutions form one conjugacy class, and that class is nonsplitting exactly when it generates ([`isNonsplitting_mk_iff_of_orderOf_eq_two`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Nonsplitting.html#TauCeti.isNonsplitting_mk_iff_of_orderOf_eq_two)).
- **Nonsplitting transposition classes** — the transpositions of the symmetric group on a finite set are nonsplitting exactly when the set has at most three points. This is the S₃/S₄ dichotomy behind the roadmap's examples ([`Equiv.Perm.isNonsplitting_mk_swap_iff`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Nonsplitting.html#Equiv.Perm.isNonsplitting_mk_swap_iff)).
- **Stability of exact-image strata** — for a nonsplitting class of a finite group, there is a threshold depending only on (G, c) beyond which prepending a constant block (g, …, g) is a bijection between the braid orbits generating exactly H. This is the combinatorial heart of stability on components ([`exists_bijOn_of_pow_mul_stratum`](https://taucetiproject.org/docs/TauCeti/GroupTheory/BranchTuple/Stabilization.html#TauCeti.BraidOrbitMonoid.exists_bijOn_of_pow_mul_stratum)).
- **The universal property of the component ring** — any family in a k-algebra satisfying the Hurwitz relations r_a r_b = r_(aba⁻¹) r_a extends uniquely to an algebra map out of the component ring ([`ComponentRing.lift`](https://taucetiproject.org/docs/TauCeti/GroupTheory/BranchTuple/ComponentRing.html#TauCeti.ComponentRing.lift)).
- **The K-complex is a complex** — when the coefficients satisfy the Hurwitz relations, the faces of the K-complex satisfy the semisimplicial identities and its differential squares to zero ([`KComplex.d_comp_d`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/KComplex.html#TauCeti.KComplex.d_comp_d)).

### Notable definitions and infrastructure

- **The component ring** ([`TauCeti.ComponentRing`](https://taucetiproject.org/docs/TauCeti/GroupTheory/BranchTuple/ComponentRing.html#TauCeti.ComponentRing)) — the monoid algebra of the braid-orbit monoid, graded by length, with its augmentation and the conjugation action. Its generators give the K-complex of every module over it, and it is where U_D will live.
- **Hurwitz fibres** ([`HurwitzFiber`](https://taucetiproject.org/docs/TauCeti/GroupTheory/BranchTuple/Hurwitz/Fiber.html#TauCeti.HurwitzFiber), [`UnmarkedFiber`](https://taucetiproject.org/docs/TauCeti/GroupTheory/BranchTuple/Hurwitz/Fiber.html#TauCeti.UnmarkedFiber)) — the marked, full-monodromy and unmarked fibres, with a braid action that commutes with simultaneous conjugation. These are the permutation coefficients of the stability statements.
- **The braid-coset model** ([`cosetFace`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Braid/CosetModel.html#TauCeti.BraidGroup.cosetFace)) — cosets of the [tail subgroups](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Braid/TailSubgroup.html#TauCeti.BraidGroup.tailSubgroup), with equivariant faces satisfying the semisimplicial identities. This is the algebraic side of the arc complex.

### Roadmap coverage

**Layer 0 is partial.** §0.1 (nonsplitting classes) and §0.2 (the involution class) are done. The fibres and actions of §0.3 are in place. §0.6 is done except for the identification of the component ring with H₀ of the Hurwitz spaces. §0.8 has its combinatorial half, the bijection of strata. Gluing (§0.4), Hurwitz homology as braid-group homology (§0.5) and the stabilization element U_D (§0.7) have not been started.

**Layer 1 is partial.** Only the construction of §1.11 has landed, and it does not yet carry the internal grading. The degree and Tor theory of §§1.1–1.10 and the K-homology results of §§1.12–1.19 are untouched.

**Layer 2 is partial.** The tail subgroups are identified with the images of the block inclusions; their injectivity is not among the results recorded here. The coset faces (§§2.3–2.4) are in place. The mapping class group, the arc complex, the arc stabilizers and connectivity (§§2.1, 2.2, 2.5, 2.6) are untouched.

**Layers 3, 4 and 5 are untouched.**

## The frontier

- **Stability on components (§§0.7–0.8)** — define U_D = Σ_g r_g^(Dd) and prove it is central. Then deduce that U_D : R_n → R_(n+Dd) is an isomorphism for large n. The argument filters by exact image, using the strata bijection already proved and the invertibility of |c ∩ H| in a permitted field.
- **Gluing and Hurwitz homology as braid-group homology (§§0.4–0.5)** — the block inclusion including B₀ and the gluing of fibres are purely algebraic. The identification with group homology depends on ClassifyingSpaces Stage 4 and AlgebraicTopology §5.3.
- **The graded K-complex (§§1.1–1.19)** — add the internal grading and shift, and the comparison K(R) ⊗_R M ≅ K(M). Then come the null-homotopies and the degree bounds. The Tor estimates wait on DGAInfinity's graded Tor spectral sequences.
- **The arc complex and its connectivity (§§2.1–2.6)** — the identification of B_n with the mapping class group of the marked disc, and the Hatcher–Wahl connectivity. Both are blocked on GeometricTopology gaps: marked-disc diffeomorphisms and the boundary-pointwise Smale theorem. Injectivity of the block inclusion is also still open here.
- **Layers 3–5** — the arc spectral sequence, the inductive stability argument and the cell models all need Layers 0–2 complete first.
