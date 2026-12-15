<!--tauceti-status:v1 {"roadmap":"AbelianSchemesAndArithmeticModuli","to_sha":"a1cd4412025a85f6b77e5ab9b98e126f199a10c2","ts":"2026-12-14T21:30:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer A0","remaining":"A0.3: the relative Picard sheaf as an algebraic space, the Pic^0 sheaf and Hom schemes of abelian schemes","state":"partial"},{"id":"Layer A1","remaining":"the cube theorem (A1.5; A1.5, A1.7 hold only given trivial cube class); rigidified seesaw; Weil's criterion (A1.8); A1.3, A1.6","state":"partial"},{"id":"Layer A2","remaining":"the dual abelian scheme and Poincare bundle; Riemann-Roch and deg phi_L (A2.4); polarizations (A2.5)","state":"partial"},{"id":"Layer A3","remaining":"rank of [n] and torsion density (A3.2); quotients (A3.3); the theta group (A3.6); A3.5, A3.7 to A3.13","state":"partial"},{"id":"Layer A4","remaining":"A4.1 rank 2g, base version and dual pairing; A4.5 duality and connected-etale sequence; A4.2 to A4.4, A4.5a onward","state":"partial"},{"id":"Layer A5","remaining":"level structures on the Siegel family (A5.8); AbelianLattice (A5.1); the Appell-Humbert classification (A5.3); A5.4 to A5.7","state":"partial"},{"id":"Layer A6","remaining":"assembled real Rosati normal form (A6.15); deg [n] (A6.1); A6.2; Hom0 between simples (A6.4); A6.5 to A6.8; LocalizedHom (A6.26)","state":"partial"}],"readme_sha":"a076fe06af578667a186b40fd4a27eac8e6d9565fdbee3d49936ddeae006daa5","roadmap":"AbelianSchemesAndArithmeticModuli","to_sha":"a1cd4412025a85f6b77e5ab9b98e126f199a10c2"}-->
# Status: AbelianSchemesAndArithmeticModuli

This file documents the status of the AbelianSchemesAndArithmeticModuli roadmap up until `a1cd441` (2026-12-14T21:30:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Isogenies over a base (A3.1), images of homomorphisms (A6.3) and the two polynomial lemmas (A6.9) are complete. Every layer is partial; the cube theorem, the dual abelian scheme and the rank `|n|^{2g}` are the main gaps.

### Named results

- **Torsion detects divisibility**: a homomorphism is `n` times a unique homomorphism exactly when it kills `A[n]`, over a field for `n` nonzero in `K`, and over a base whenever `[n]` is flat and surjective ([`existsUnique_comp_mulBy_eq_iff_torsionι_comp_eq_one`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianScheme/Divisibility.html#TauCeti.AlgebraicGeometry.AbelianScheme.existsUnique_comp_mulBy_eq_iff_torsionι_comp_eq_one)).
- **The étale locus of multiplication by `n`**: `[n]` is étale exactly when, at each point of the base, `n` is nonzero in the residue field or the fibre has dimension zero; then `A[n]` is finite étale ([`etale_mulBy_left_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianScheme/Etale.html#TauCeti.AlgebraicGeometry.AbelianScheme.etale_mulBy_left_iff)).
- **The Siegel universal family**: `(H_g × ℂ^g)/ℤ^{2g}` is a complex manifold, holomorphically submersed onto `H_g`, on which `Sp_{2g}(ℤ)` acts by biholomorphisms; each fibre carries its standard principal polarization ([`SiegelFamily`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SiegelUpperHalfSpace/Family.html#TauCeti.SiegelFamily), [`isRiemannForm`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SiegelUpperHalfSpace/Polarization.html#TauCeti.SiegelUpperHalfSpace.isRiemannForm)).
- **Positive involutions, block by block**: a finite-dimensional real algebra with a positive involution is a product of real, complex and quaternionic matrix algebras. On each block the involution is the adjoint of a positive definite Hermitian form ([`exists_algEquiv_prod_pi_matrix_map_star_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/Semisimple/PositiveInvolution/Blocks.html#TauCeti.exists_algEquiv_prod_pi_matrix_map_star_eq)).
- **Finiteness of `K(L)`**: on an abelian variety over a field, the rational points whose translation fixes an ample class form a finite group ([`finite_pairingKernel_of_isAmple`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Mumford/PairingKernel.html#TauCeti.GroupScheme.finite_pairingKernel_of_isAmple)).

### Notable definitions and infrastructure

- [Barsotti–Tate groups](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/BarsottiTate/Basic.html#TauCeti.AlgebraicGeometry.BarsottiTate) have base change, with [`A[p^∞]`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/BarsottiTate/Basic.html#TauCeti.AlgebraicGeometry.BarsottiTate.ofTorsion) whenever the `p`-power torsion has the right rank, and the height-two [`E[p^∞]`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Scheme/Geom/Torsion/BarsottiTate.html#TauCeti.AlgebraicGeometry.EllipticCurveGeom.barsottiTate) of an elliptic curve. For abelian schemes the rank hypothesis waits on A3.2.
- The [Mumford map to `Pic⁰`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/PicardFunctor/PicZero/Mumford.html#TauCeti.GroupScheme.mumfordPicardZeroMap) is `φ_L : A → A^∨` on points, given a trivial cube class, with [kernel `K(L)`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/PicardFunctor/PicZero/Mumford.html#TauCeti.GroupScheme.ker_mumfordPicardZeroHom). Together with [strongly alternating pairings](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Cartesian/StronglyAlternating/BaseChange.html#TauCeti.CategoryTheory.IsStronglyAlternating.baseChange), now stable under base change, these are what the theta group of A3.6 is built on.

### Roadmap coverage

**A0** is done except for A0.3. The relative Picard sheaf, the `Pic⁰` sheaf and Hom schemes are missing; only a translation-invariant rigidified Picard functor exists.

**A1** has A1.1. The seesaw (A1.4) holds over reduced locally Noetherian bases, unrigidified, also from a [dense trivial locus](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/TrivialLocus.html#TauCeti.AlgebraicGeometry.LineBundleClass.eq_one_of_dense_setOf_pullback_fiberι_eq_one). A1.5 and A1.7 hold only given a trivial cube class. A1.2 and A1.9 are partial. A1.8 has Hartogs' principle for rational maps into affine schemes, but not Weil's criterion. A1.3 and A1.6 are open.

**A2** has no complete milestone. The Néron–Severi group, its ample cone, the Mumford map to `Pic⁰` and finiteness of `K(L)(K)` exist; the dual abelian scheme, Poincaré bundle and Riemann–Roch do not.

**A3**: A3.1 is done. A3.2 has the étale locus of `[n]`, but not its rank or torsion density. A3.4 holds over a field for `n` nonzero in `K`, and wherever `[n]` is flat and surjective. A3.6 has strongly alternating pairings with restriction and base change, but no theta group. A3.3, A3.5 and A3.7–A3.13 are open.

**A4**: A4.1 holds over a field, without the rank, base version or dual pairing. A4.5 has the carrier, base change and `E[p^∞]`, but no duality or connected–étale sequence. The rest is untouched.

**A5**: A5.8 has the family, its action and fibrewise polarizations, but no level structures. A5.3 has Appell–Humbert data and theta functions, but not the classification. `AbelianLattice` (A5.1) is not defined, and A5.4–A5.7 are open.

**A6** has A6.3 and A6.9. A6.35 is proved for any Albanese morphism: the [generated subvariety is the image of the induced map](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/GeneratedSubvariety.html#TauCeti.AlgebraicGeometry.AbelianVariety.IsAlbanese.existsUnique_image_inducedHom_factor), independent of the base point, but not yet specialized to curves. A6.15 has Frobenius' theorem, Rosati-positive square roots, the block decomposition and the [per-block standard form](https://taucetiproject.org/docs/TauCeti/RingTheory/Semisimple/PositiveInvolution/StandardAdjoint.html#AlgEquiv.exists_starAlgEquiv_of_isHermitian). A6.12 has its [field-action linear algebra](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Charpoly/FieldAction.html#AlgHom.charpoly_eq_map_charpoly_lmul_pow) but no Tate-module input. A6.4 and A6.26 are partial. A6.1, A6.2 and A6.5–A6.8 are open.

## The frontier

- **The assembled real Rosati normal form (A6.15)**: both halves exist; what remains is one star-algebra isomorphism onto the product with standard involutions, and the positivity comparison.
- **The theorem of the cube (A1.5)**: its consequences are proved given a trivial cube class; showing the class vanishes needs the rigidified Picard sheaf of A0.3.
- **Ranks: `deg [n] = |n|^{2g}` and `T_ℓ A ≅ ℤ_ℓ^{2g}` (A3.2, A4.1, A6.1)**: the rank of `[n]` is not computed; this needs Riemann–Roch for `φ_L` (A2.4), and would make `A[p^∞]` Barsotti–Tate for every abelian scheme.
- **Theta groups (A3.6)**: the central extension `G(L)` of `K(L)` by `𝔾_m` remains, and needs the universal functions of A0.3(1).
- **The dual abelian scheme (A2.1–A2.2)**: nothing yet. It blocks Weil pairings (A3.5), Barsotti–Tate duality (A4.5), and the dimension bound needed for `Hom⁰` between simples (A6.4).
