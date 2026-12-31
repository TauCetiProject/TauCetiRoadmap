<!--tauceti-status:v1 {"roadmap":"AbelianSchemesAndArithmeticModuli","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20","ts":"2026-12-29T21:58:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer A0","remaining":"A0.3: algebraicity of Pic_{A/S}, Pic^0 and Hom schemes; A0.4: completion along an ideal and base change","state":"partial"},{"id":"Layer A1","remaining":"cube and rigidity over non-reduced bases (A1.5, A1.2(4)); regular-base A1.8; A1.3; A1.6; A1.9 additive structure and kernels of ideals","state":"partial"},{"id":"Layer A2","remaining":"dual abelian scheme and Poincare bundle; Riemann-Roch and deg phi_L (A2.4); polarizations (A2.5); mixed ample intersections on subschemes (A2.7)","state":"partial"},{"id":"Layer A3","remaining":"rank |n|^{2g} of [n] outside characteristic zero (A3.2); A3.3 beyond constant rank; fppf theta extension (A3.6); A3.10 ampleness; A3.5, A3.7-A3.13","state":"partial"},{"id":"Layer A4","remaining":"A4.1 rank 2g in positive characteristic and the dual pairing; A4.5 duality and connected-etale sequence; A4.2 to A4.4, A4.5a onward","state":"partial"},{"id":"Layer A5","remaining":"algebraicity of holomorphic homomorphisms (A5.1, A5.5); Appell-Humbert classification (A5.3); symplectic level structures (A5.8)","state":"partial"},{"id":"Layer A6","remaining":"deg [n] = n^{2g} in positive characteristic (A6.1, A6.7 bound); A6.5 over non-closed fields and simple decomposition; A6.6, A6.8 onward","state":"partial"},{"id":"Layer A7","remaining":"semi-abelian schemes (A7.1) beyond tori mapping trivially over a field; torus extensions (A7.2) and 1-motives (A7.3)","state":"partial"}],"readme_sha":"0cf7eb24b8decf439ad1170b62ae41b7809d4424fc6103e9a5bb4ece327a3e09","roadmap":"AbelianSchemesAndArithmeticModuli","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
# Status: AbelianSchemesAndArithmeticModuli

This file documents the status of the AbelianSchemesAndArithmeticModuli roadmap up until `e2c8ac2` (2026-12-29T21:58:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Several milestones are complete: isogenies over a base (A3.1), torsion and divisibility (A3.4), isotrivial schemes (A1.6a), the Serre tensor (A1.3a), Tate faithfulness (A6.2), images (A6.3), the polynomial lemmas (A6.9) and saturation under specialization (A6.40). Hom being free of finite rank (A6.7) lacks only the explicit rank bound. Poincaré reducibility holds over algebraically closed fields. Every layer is partial. The dual abelian scheme, polarizations, positive-characteristic `deg [n]` and 1-motives have not begun.

### Named results

- **Finite generation of Hom and faithfulness of the Tate module.** Over any field, `Hom(A, B)` is a finitely generated free `ℤ`-module ([`Hom.instModuleFinite`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Hom/Finite.html#TauCeti.AlgebraicGeometry.AbelianVariety.Hom.instModuleFinite)). For `ℓ` nonzero in the field, a homomorphism is determined by its Tate map ([`injective_tateMap`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Hom/Finite.html#TauCeti.AlgebraicGeometry.AbelianVariety.injective_tateMap)), and `ℤ_ℓ ⊗ Hom(A, B)` injects with torsion-free cokernel.
- **Poincaré reducibility over an algebraically closed field.** Every finite homomorphism `B → A` has a complement `C` for which `B × C → A` is an isogeny ([`exists_isClosedImmersion_isIsogeny_prod`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/PoincareReducibility.html#TauCeti.AlgebraicGeometry.AbelianVariety.exists_isClosedImmersion_isIsogeny_prod)).
- **The degree of multiplication by `n` in characteristic zero.** Over a subfield of `ℂ`, `[n]` has degree `|n|^{2g}`, so `T_ℓ A` has rank `2g` ([`deg_mulBy_of_dim_eq`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Torsion/Complex.html#TauCeti.AlgebraicGeometry.AbelianVariety.deg_mulBy_of_dim_eq)).
- **Positivity of ample self-intersections.** On a proper scheme of dimension `d` over a field, an ample class has `(aᵈ) > 0` ([`IsAmple.eulerIntersectionNumber_pos`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/IntersectionNumber/Numerical/Ample.html#TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple.eulerIntersectionNumber_pos)).
- **Lattice uniformization of complex abelian schemes.** Every complex abelian scheme is `T₀A/Λ` with `Λ ≅ H₁(A(ℂ); ℤ)` ([`exists_isUniformization`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/PointTopology/Scheme/AnalyticFamily/AbelianScheme.html#TauCeti.AlgebraicGeometry.AbelianScheme.exists_isUniformization)). The form of an ample bundle is a Riemann form, so the Hodge structures are polarizable.

### Notable definitions and infrastructure

- The [identity relating `deg [n]` to top self-intersections](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/End/Degree.html#TauCeti.AlgebraicGeometry.AbelianVariety.deg_mulBy_mul_eulerIntersectionNumber) holds for symmetric classes. With the positivity above and `[n]^*c = c^{n²}`, it is the algebraic route to `deg [n] = n^{2g}` in every characteristic.
- The [Mumford homomorphism](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/PicardFunctor/Mumford.html#TauCeti.GroupScheme.mumfordPicardHom) `a ↦ φ_L(a)` takes values in the relative Picard sheaf. Over a field, an ample class generates the translation-invariant classes.
- The [degree on `End⁰(A)`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Hom/RationalDegree.html#TauCeti.AlgebraicGeometry.AbelianVariety.End.degRat) is multiplicative, invariant under field extension, and nonzero exactly on units.

### Roadmap coverage

- **A0** is done except A0.3 (`Pic_{A/S}`, `Pic⁰`, Hom schemes) and A0.4 (completion and base change).
- **A1** has A1.1, A1.3a and A1.6a. A1.2(1)–(3), A1.4 and A1.5 hold over reduced locally Noetherian bases. A1.8 has the field and Dedekind cases. A1.2(4), A1.3, A1.6 and parts of A1.9 are open.
- **A2** has no complete milestone. A2.3's identities hold on the Picard sheaf, and Mumford's §8 results hold over a field. A2.4 has vanishing for symmetric ample bundles but not Riemann–Roch or `deg φ_L`. A2.7 has top self-intersections of one ample class. There is no dual and no polarization.
- **A3** has A3.1 and A3.4. A3.3 has existence over a base only for subgroups of constant rank, and A3.2 has rank `|n|^{2g}` only over subfields of `ℂ`. A3.6 is a group of points. A3.10 has finite translation stabilizers but not the ampleness criterion.
- **A4** has A4.1 with rank `2g` over subfields of `ℂ`, but no dual pairing. A4.5 has only Barsotti–Tate groups.
- **A5** has A5.1 except algebraicity of holomorphic homomorphisms. A5.8 has the Siegel family, its polarization and its torsion, but no symplectic level structures. It also has the faithful half of A5.5 and the Riemann-form direction of A5.3.
- **A6** has A6.2, A6.3, A6.9 and A6.40. A6.7 lacks only `rank ≤ 4 dim A · dim B` outside characteristic zero. A6.5 and A6.41 hold over algebraically closed fields. A6.1 has `End⁰` degrees, and `deg [n]` only over subfields of `ℂ`. A6.4 has simplicity and division algebras.
- **A7** has only the field case of A7.1(3).

## The frontier

- **`deg [n] = n^{2g}` in every characteristic (A6.1, A3.2, A4.1).** The intersection identity, `[n]^*c = c^{n²}` and the positivity of ample self-intersections are all in place, but no theorem combines them. It would give `T_ℓ` rank `2g` and A6.7's bound.
- **The dual abelian variety (A2.1–A2.2).** Mumford's description of `Pic⁰` exists over a field, but the dual and the Poincaré bundle do not. They block A2.4's `deg φ_L`, A2.5, A3.5 and A7.2.
- **The effective-divisor criterion for ampleness (A3.10).** Finite translation stabilizers and finite self-transporters are proved. What remains is to turn this into an isogeny `φ_L` and ampleness.
- **Poincaré reducibility over every field (A6.5).** This needs a retraction up to isogeny over non-closed fields plus the simple decomposition and its uniqueness.
- **The Appell–Humbert theorem (A5.3).** Ample bundles give Riemann forms, but the classification by Hermitian forms and semicharacters, and algebraicity, are not proved.
