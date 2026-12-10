<!--tauceti-status:v1 {"roadmap":"GeometricSatakeAndFusion","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer GS0","remaining":"all geometry: loop groups, BD Grassmannian, Hecke stack, Witt lattice v-sheaf, perfected Demazure resolution, descent, determinant line, projectivity","state":"partial"},{"id":"Layer GS1","state":"untouched"},{"id":"Layer GS2","state":"untouched"},{"id":"Layer GS3","remaining":"fusion sign bicharacter, clopen even/odd decomposition of the Hecke stack, and all of fusion and finite-set functoriality","state":"partial"},{"id":"Layer GS4","state":"untouched"}],"readme_sha":"1397976912e376c9c876dc1c0af0e8b8b1e68baf68aca0b79310525ba147f19d","roadmap":"GeometricSatakeAndFusion","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: GeometricSatakeAndFusion

This file documents the status of the GeometricSatakeAndFusion roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has started only in the first layer, GS0. There it consists of the algebra beneath the Witt Grassmannian of GL_n: lattices, torsion module types, Demazure filtrations at a point, the determinant locus and the lattice stabilizer. None of the roadmap's geometric objects exist yet: no loop group, Beilinson–Drinfeld Grassmannian, Hecke stack or Witt Grassmannian as a v-sheaf. Apart from the root-theoretic part of the support parity in GS3, the later layers have not begun.

### Named results

- **The image of the Demazure resolution at a geometric point**: over a discrete valuation ring, a module of type ν (a product of the cyclic modules R/𝔪^(ν_l)) carries a Demazure filtration of type μ exactly when μ dominates ν. When ν equals μ, the filtration is unique and is the 𝔪-adic one. ([`Ideal.DemazureFiltration.nonempty_iff_dominates`](https://taucetiproject.org/docs/TauCeti/RingTheory/Filtration/Demazure.html#Ideal.DemazureFiltration.nonempty_iff_dominates), [`uniqueOfLinearEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Filtration/Demazure.html#Ideal.DemazureFiltration.uniqueOfLinearEquiv))
- **The Gale–Ryser theorem**: a 0-1 matrix with row sums ν and column sums the conjugate of μ exists exactly when the totals agree and the truncated sums satisfy ∑ min(k, μ_j) ≤ ∑ min(k, ν_l) for every k. ([`TauCeti.exists_finset_card_eq_card_filter_mem_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/GaleRyser.html#TauCeti.exists_finset_card_eq_card_filter_mem_iff))
- **Uniqueness of elementary divisors over a DVR**: if two finite products of the cyclic modules R/𝔪^(e_i) are isomorphic, their positive exponents agree after reindexing. ([`TauCeti.IsDiscreteValuationRing.exists_equiv_of_linearEquiv_pi_quotient_pow`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/DiscreteValuationRing/ElementaryDivisors.html#TauCeti.IsDiscreteValuationRing.exists_equiv_of_linearEquiv_pi_quotient_pow))
- **Dominance is the coroot order for GL_(n+1)**: μ − ν is a natural combination of the simple coroots e_i − e_(i+1) exactly when the totals agree and the partial sums of ν are bounded by those of μ. ([`TauCeti.GeneralLinear.dominates_iff_rootLE_flip`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/GeneralLinear/Root/Dominance.html#TauCeti.GeneralLinear.dominates_iff_rootLE_flip))
- **Reduction of the lattice stabilizer**: when ξ lies in the Jacobson radical, the stabilizer of the diagonal lattice μ(ξ)Bⁿ maps onto the block-triangular subgroup of GL_n(B/ξ). This is the GL_n computation behind open-cell smoothness. ([`TauCeti.map_diagonalLatticeStabilizer`](https://taucetiproject.org/docs/TauCeti/RingTheory/AffineGrassmannian/Lattice/Stabilizer.html#TauCeti.map_diagonalLatticeStabilizer))

### Notable definitions and infrastructure

- **Demazure filtrations** ([`Ideal.DemazureFiltration`](https://taucetiproject.org/docs/TauCeti/RingTheory/Filtration/Demazure.html#Ideal.DemazureFiltration)): an I-filtration whose graded pieces are finite locally free of the column ranks of μ. A filtration is identified with a point of the Grassmannian of quotients of M/IM, together with a filtration of shifted type on the kernel ([`equivSigma`](https://taucetiproject.org/docs/TauCeti/RingTheory/Filtration/Demazure.html#Ideal.DemazureFiltration.equivSigma)). This is the recursion behind the tower of Grassmannian bundles.
- **Finite projective lattices** ([`TauCeti.ProjectiveLattice`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ProjectiveLattice.html#TauCeti.ProjectiveLattice)): the general B ⊂ K carrier of the Witt lattice functor, with the standard lattice, base change, the GL action and commensurability.
- **Coweight parity** ([`RootPairing.coweightParity`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Weyl/Vector/Parity.html#RootPairing.coweightParity)): ⟨2ρ, μ⟩ mod 2 for an arbitrary root pairing. It is Weyl-invariant, kills the coroot lattice and is constant along the coroot order, also summed over legs. This is the sign ε of the fusion correction.

### Roadmap coverage

**GS0 is partial.** Its algebraic content has landed in several places:
- the general lattice interface of 0.16;
- the type and dominance algebra of 0.17, over a DVR rather than in families over W(R);
- the determinant-locus interface of 0.18, including finite-jet determination of the column span for h > N;
- the pointwise theory of 0.20;
- the GL_n stabilizer and filtration computations behind 0.13 and 0.15. The special-fibre filtration of a translated diagonal lattice is a direct summand of rank #{i | k_i ≤ m}, equivariant and compatible with base change.

Nothing geometric in GS0 exists: loop spaces, Hecke stacks, Schubert bounds, the Witt resolution as a perfect scheme, descent, the determinant line and projectivity are all missing. **GS3 is partial** only in the root-theoretic half of support parity, 3.3. **GS1, GS2 and GS4 are untouched.**

## The frontier

- **Witt Demazure filtration space (0.20–0.21)**: the pointwise statements have to become the perfected tower of Grassmannian bundles over W(R)-modules, with the image Gr_{≤λ} and an isomorphism over the exact type. This needs the perfected Quot/Grassmann bundles of SchemeAndStackFoundations §4.14.
- **Witt lattice functor and torsion types (0.16–0.17)**: [`TauCeti.ProjectiveLattice`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ProjectiveLattice.html#TauCeti.ProjectiveLattice) has to be specialised to W(R)[1/p]ⁿ with locally uniform pole bounds. Over a perfect base, the loci of type ≤ λ must be closed and the graded quotients finite projective, not just correct at a DVR point.
- **Zhu finite-jet presentation (0.18)**: the determinant-locus algebra is in place. What remains is the Greenberg realisation V_{N,h}, its perfection and the jet torsor. This waits on ReductiveGroupsPartII RG2.3.
- **Open cells and the minuscule Bialynicki–Birula map (0.13–0.15)**: the GL_n stabilizer and filtration calculations exist. The loop groups L⁺G over B⁺ and their congruence filtration (0.11–0.12) are still missing, and so is the tensor filtration for general G.
- **Satake support parity (3.3)**: the sign bicharacter (−1)^(ef) is a small, self-contained target. The clopen even/odd decomposition of the local Hecke stack needs the Hecke stack from GS0.
