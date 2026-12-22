<!--tauceti-status:v1 {"roadmap":"GeometricSatakeAndFusion","to_sha":"065d36b321dbe968ff5cf845f6f55a8cce0ac8b9","ts":"2026-12-17T07:28:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer GS0","remaining":"all geometry: loop v-sheaves over the divisor base, BD Grassmannian, Hecke stack, Witt lattice v-sheaf, perfected Demazure tower, descent, determinant line, projectivity","state":"partial"},{"id":"Layer GS1","state":"untouched"},{"id":"Layer GS2","state":"untouched"},{"id":"Layer GS3","remaining":"fusion sign bicharacter, clopen even/odd decomposition of the Hecke stack, and all of fusion and finite-set functoriality","state":"partial"},{"id":"Layer GS4","remaining":"everything except 4.12: bounded adjoints, Hopf reconstruction, generic reductivity, rank-one and integral identifications, the Satake equivalence","state":"partial"}],"readme_sha":"a547b2f11b1715384c3a5a54880be8b39c5b8c2ef0fd55bbc59c644547dbbe05","roadmap":"GeometricSatakeAndFusion","to_sha":"065d36b321dbe968ff5cf845f6f55a8cce0ac8b9"}-->
# Status: GeometricSatakeAndFusion

This file documents the status of the GeometricSatakeAndFusion roadmap up until `065d36b` (2026-12-17T07:28:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** GS0 has the algebra beneath the Witt Grassmannian of GL_n: Demazure filtrations, which are now stable under base change, lattices, types and the determinant locus. GS3 has the root-theoretic half of support parity, and GS4 its standalone flat-module recovery lemma. None of the roadmap's geometric objects exist yet: there is no loop group over the divisor base, no Beilinson–Drinfeld Grassmannian, no Hecke stack and no Witt Grassmannian as a v-sheaf. GS1 and GS2 have not begun.

### Named results

- **The image of the Demazure resolution at a geometric point**: over a discrete valuation ring, a module of type ν carries a Demazure filtration of type μ exactly when μ dominates ν, and when ν equals μ the 𝔪-adic filtration is the only one. ([`Ideal.DemazureFiltration.nonempty_iff_dominates`](https://taucetiproject.org/docs/TauCeti/RingTheory/Filtration/Demazure.html#Ideal.DemazureFiltration.nonempty_iff_dominates), [`uniqueOfLinearEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Filtration/Demazure.html#Ideal.DemazureFiltration.uniqueOfLinearEquiv))
- **Flat-module integral recovery (Fargues–Scholze, Lemma VI.11.3)**: a map of flat modules that is injective modulo π and an isomorphism after inverting π is an isomorphism. When π is regular on both modules, the two tests together characterise bijectivity. ([`LinearMap.bijective_of_injective_lTensor_quotient_of_bijective_lTensor_away_of_flat`](https://taucetiproject.org/docs/TauCeti/RingTheory/Localization/Away/LinearMap.html#LinearMap.bijective_of_injective_lTensor_quotient_of_bijective_lTensor_away_of_flat))
- **The Gale–Ryser theorem**: a 0-1 matrix with row sums ν and column sums the conjugate of μ exists exactly when the totals agree and ∑ min(k, μ_j) ≤ ∑ min(k, ν_l) for every k. ([`TauCeti.exists_finset_card_eq_card_filter_mem_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/GaleRyser.html#TauCeti.exists_finset_card_eq_card_filter_mem_iff))
- **Uniqueness of elementary divisors over a DVR**: isomorphic finite products of cyclic modules R/𝔪^(e_i) have the same positive exponents after reindexing. ([`TauCeti.IsDiscreteValuationRing.exists_equiv_of_linearEquiv_pi_quotient_pow`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/DiscreteValuationRing/ElementaryDivisors.html#TauCeti.IsDiscreteValuationRing.exists_equiv_of_linearEquiv_pi_quotient_pow))
- **Reduction of the lattice stabilizer**: when ξ lies in the Jacobson radical, the stabilizer of the diagonal lattice μ(ξ)Bⁿ maps onto the block-triangular subgroup of GL_n(B/ξ). ([`TauCeti.map_diagonalLatticeStabilizer`](https://taucetiproject.org/docs/TauCeti/RingTheory/AffineGrassmannian/Lattice/Stabilizer.html#TauCeti.map_diagonalLatticeStabilizer))

### Notable definitions and infrastructure

- **Demazure filtrations and their base change** ([`Ideal.DemazureFiltration`](https://taucetiproject.org/docs/TauCeti/RingTheory/Filtration/Demazure.html#Ideal.DemazureFiltration)): a filtration is a Grassmannian point of M/IM together with a filtration of shifted type on the kernel ([`equivSigma`](https://taucetiproject.org/docs/TauCeti/RingTheory/Filtration/Demazure.html#Ideal.DemazureFiltration.equivSigma)). [Base change](https://taucetiproject.org/docs/TauCeti/RingTheory/Filtration/Demazure/BaseChange.html#Ideal.DemazureFiltration.baseChange) along any A → A' that keeps A' ⊗ I → A' injective preserves the type and the graded pieces.
- **Finite projective lattices** ([`TauCeti.ProjectiveLattice`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ProjectiveLattice.html#TauCeti.ProjectiveLattice)): the general B ⊂ K carrier of the Witt lattice functor, with base change, the GL action and commensurability.
- **Coweight parity** ([`RootPairing.coweightParity`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Weyl/Vector/Parity.html#RootPairing.coweightParity)): ⟨2ρ, μ⟩ mod 2 for any root pairing. It is Weyl-invariant, zero on coroots and constant along the coroot order and is the sign ε of the fusion correction.

### Roadmap coverage

**GS0 is partial**, and everything in it is algebraic. It has:

- the lattice interface of 0.16;
- the type and dominance algebra of 0.17, over a DVR rather than in families over W(R);
- the determinant-locus algebra of 0.18;
- the pointwise theory of 0.20, now with base change;
- the GL_n stabilizer and special-fibre filtration computations behind 0.13 and 0.15.

Loop spaces over the divisor base, Hecke stacks, Schubert bounds, the perfected Witt resolution, descent, the determinant line and projectivity are all missing. **GS3 is partial** only in the root-theoretic half of support parity (3.3). **GS4 is partial** only in 4.12, the flat-module recovery lemma. Reconstruction, reductivity and the Satake equivalence itself are untouched. **GS1 and GS2 are untouched.**

## The frontier

- **Witt Demazure filtration space (0.20–0.21)**: the filtrations are now pointwise and stable under base change. They still have to be assembled into the perfected tower of Grassmannian bundles over W(R)-modules, with image Gr_{≤λ} and an isomorphism over the exact type. This needs the perfected Quot and Grassmann bundles of SchemeAndStackFoundations §4.14.
- **Witt lattice functor and torsion types (0.16–0.17)**: [`TauCeti.ProjectiveLattice`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ProjectiveLattice.html#TauCeti.ProjectiveLattice) has to be specialised to W(R)[1/p]ⁿ with locally uniform pole bounds. The closed type ≤ λ loci are needed over a perfect base, not just at a DVR point.
- **Zhu finite-jet presentation (0.18)**: the determinant-locus algebra is in place. The Greenberg realisation V_{N,h}, its perfection and the jet torsor remain, and these wait on ReductiveGroupsPartII RG2.3.
- **Loop groups, open cells and the minuscule Bialynicki–Birula map (0.1, 0.11–0.15)**: the tree has formal t-adic loop groups, where positive loops modulo the level-N congruence subgroup [are exactly the jets](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/LoopGroup/Basic.html#TauCeti.HopfAlgebra.quotientCongruenceSubgroupHom_span_X_pow_bijective) of a formally smooth group. The roadmap's loop v-sheaves over the completed divisor rings B⁺_D are still missing, and so is the tensor filtration for general G.
- **Satake support parity (3.3)**: the sign bicharacter (−1)^(ef) is a small, self-contained target. The clopen even/odd decomposition of the local Hecke stack needs the Hecke stack from GS0.
