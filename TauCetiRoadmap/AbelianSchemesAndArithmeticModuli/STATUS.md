<!--tauceti-status:v1 {"roadmap":"AbelianSchemesAndArithmeticModuli","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer A0","remaining":"A0.3: algebraicity of Pic_{A/S}, Pic^0 and Hom schemes; A0.4: completion along an ideal and base change","state":"partial"},{"id":"Layer A1","remaining":"cube and rigidity over non-reduced bases (A1.5, A1.2(4)); regular-base A1.8; A1.3; A1.6; A1.9 additive structure and kernels of ideals","state":"partial"},{"id":"Layer A2","remaining":"dual abelian scheme and Poincare bundle; Riemann-Roch and deg phi_L (A2.4); polarizations (A2.5); mixed ample intersections on subschemes (A2.7)","state":"partial"},{"id":"Layer A3","remaining":"A3.2 over a base and torsion density; A3.3 beyond constant rank; fppf theta extension (A3.6); A3.10 ampleness; A3.5, A3.7-A3.13","state":"partial"},{"id":"Layer A4","remaining":"A4.1 dual pairing; A4.5 duality and connected-etale sequence; A4.2 to A4.4, A4.5a onward","state":"partial"},{"id":"Layer A5","remaining":"algebraicity of holomorphic homomorphisms (A5.1, A5.5); A5.3 Chern class, ampleness and algebraizability; symplectic level structures (A5.8)","state":"partial"},{"id":"Layer A6","remaining":"A6.5 simple decomposition and uniqueness; stated A6.7 bound; A6.1 duality; A6.42 dimension bound and simple factors; A6.8 onward","state":"partial"},{"id":"Layer A7","remaining":"semi-abelian schemes (A7.1) beyond tori mapping trivially over a field; torus extensions (A7.2) and 1-motives (A7.3)","state":"partial"}],"readme_sha":"0cf7eb24b8decf439ad1170b62ae41b7809d4424fc6103e9a5bb4ece327a3e09","roadmap":"AbelianSchemesAndArithmeticModuli","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: AbelianSchemesAndArithmeticModuli

This file documents the status of the AbelianSchemesAndArithmeticModuli roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Over a field, most of the arithmetic of homomorphisms is in place: finite generation of Hom, Tate faithfulness, `deg [n] = |n|^{2g}` in every characteristic, the degree polynomial, and Poincaré reducibility over every field. So are complex uniformization and the Appell–Humbert classification. Every layer is still partial. The dual abelian scheme, polarizations and 1-motives have not begun.

### Named results

- **Poincaré reducibility over every field.** Every finite homomorphism `B → A`, for instance an abelian subvariety, has a complement `C` for which `B × C → A` is an isogeny ([`exists_isClosedImmersion_isIsogeny_prod`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/PoincareReducibility.html#TauCeti.AlgebraicGeometry.AbelianVariety.exists_isClosedImmersion_isIsogeny_prod)). Non-closed fields are reached by Galois descent.
- **The degree of multiplication by `n`.** Over a field of any characteristic, `[n]` has degree `|n|^{2g}` ([`deg_mulBy_of_dim_eq`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/End/Degree.html#TauCeti.AlgebraicGeometry.AbelianVariety.deg_mulBy_of_dim_eq)). So `T_ℓ A` has [rank `2g`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/TateModule/Rank.html#TauCeti.AlgebraicGeometry.AbelianVariety.finrank_tateModule) at every `ℓ` nonzero in the field.
- **Finite generation of Hom and faithfulness of the Tate module.** `Hom(A, B)` is a finitely generated free `ℤ`-module over any field ([`Hom.instModuleFinite`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Hom/Finite.html#TauCeti.AlgebraicGeometry.AbelianVariety.Hom.instModuleFinite)). `ℤ_ℓ ⊗ Hom(A, B)` injects into `Hom(T_ℓ A, T_ℓ B)` with torsion-free cokernel.
- **The Appell–Humbert theorem for factors of automorphy.** For a full lattice, every holomorphic factor of automorphy is, up to a holomorphic change of frame, the factor of a unique Hermitian datum `(H, χ)` ([`existsUnique_isHermitian_and_eq_changeFrame`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/AppellHumbert/Classification.html#TauCeti.AutomorphicBundles.AutomorphyFactor.existsUnique_isHermitian_and_eq_changeFrame)). Every holomorphic line bundle on `V/Λ` comes from such a factor.
- **Lattice uniformization of complex abelian schemes.** Every complex abelian scheme is `T₀A/Λ` with `Λ ≅ H₁(A(ℂ); ℤ)` ([`exists_isUniformization`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/PointTopology/Scheme/AnalyticFamily/AbelianScheme.html#TauCeti.AlgebraicGeometry.AbelianScheme.exists_isUniformization)), [biholomorphically](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/PointTopology/Scheme/AnalyticFamily/AbelianScheme/LieGroup.html#TauCeti.AlgebraicGeometry.AbelianScheme.periodLatticeQuotientDiffeomorph). Holomorphic homomorphisms are the lattice-preserving linear maps.

### Notable definitions and infrastructure

- The [degree polynomial](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Hom/RationalDegree.html#TauCeti.AlgebraicGeometry.AbelianVariety.End.exists_isHomogeneous_eval_eq_degRat) makes `deg` a homogeneous polynomial of degree `2g` on `End⁰(A)` and on `Hom⁰(A, B)`. It is the input for discreteness and characteristic polynomials.
- [Complex multiplication](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/ComplexMultiplication.html#TauCeti.AlgebraicGeometry.AbelianVariety.HasCM) and geometric CM are defined as properties. They are invariant under isogeny, products and field extension.
- The [Mumford homomorphism](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/PicardFunctor/Mumford.html#TauCeti.GroupScheme.mumfordPicardHom) `a ↦ φ_L(a)` takes values in the relative Picard sheaf. Over a field, an ample class generates the translation-invariant classes.

### Roadmap coverage

- **A0** is done except A0.3 (`Pic_{A/S}`, `Pic⁰`, Hom schemes) and A0.4 (completion and base change).
- **A1** has A1.1, A1.3a and A1.6a. A1.2(1)–(3), A1.4 and A1.5 hold over reduced locally Noetherian bases, and A1.8 has the field and Dedekind cases. A1.2(4), A1.3, A1.6 and parts of A1.9 are open.
- **A2** has no complete milestone. It has the A2.3 identities on the Picard sheaf, vanishing for symmetric ample bundles, and positivity of one ample class. There is no dual, no Riemann–Roch, no `deg φ_L` and no polarization.
- **A3** has A3.1 and A3.4. A3.2 has `[n]` of rank `|n|^{2g}` over a field in every characteristic, but not over a base and without torsion density. A3.3 has existence over a base only at constant rank. A3.6 is a group of points, and A3.10 lacks the ampleness criterion.
- **A4** has A4.1's rank `2g` at every `ℓ` invertible in the field, but no dual pairing. A4.5 has only Barsotti–Tate groups.
- **A5** has A5.1 except algebraicity of holomorphic homomorphisms. A5.3 has the classification of factors of automorphy, but not the Chern class, ampleness of positive `H`, or algebraizability. A5.5 has its faithful half. A5.8 lacks symplectic level structures.
- **A6** has A6.2, A6.3, A6.6, A6.9 and A6.40. A6.5 has the complement theorem over every field, but not the simple decomposition or its uniqueness. A6.7 lacks only the stated bound `4 dim A · dim B`. A6.1 lacks duality invariance, and A6.42 has only the definitions.
- **A7** has only the field case of A7.1(3).

## The frontier

- **The rank bound of A6.7.** `rank Hom(A, B) ≤ rank T_ℓ A · rank T_ℓ B` ([`finrank_hom_le_finrank_tateModule_mul`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Hom/Finite.html#TauCeti.AlgebraicGeometry.AbelianVariety.finrank_hom_le_finrank_tateModule_mul)) together with Tate rank `2g` gives `4 dim A · dim B`, but the bound is not stated.
- **Decomposition into simple factors (A6.5).** Complements exist over every field. What remains is the isogeny to `∏ Aᵢ^{nᵢ}` and its uniqueness. It feeds A6.8 and A6.42(2).
- **The CM dimension bound (A6.42(1)).** The definitions, `V_ℓ` of rank `2g` and Tate faithfulness are in place. The bound `dim C ≤ 2g` for commutative semisimple `C ⊆ End⁰(A)` is not proved.
- **Algebraization (A5.3, A5.1, A5.5).** The Chern class `c₁ = −E` is missing, and so is the fact that a positive `H` gives an ample bundle. Algebraicity of holomorphic homomorphisms is also missing. These need ComplexComparisonPartII's Chow and GAGA inputs.
- **The dual abelian variety (A2.1–A2.2).** Neither the dual nor the Poincaré bundle exists. They block `deg φ_L` (A2.4), polarizations (A2.5), dual isogenies (A3.5), A4.1's dual pairing and A7.2.
