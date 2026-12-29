<!--tauceti-status:v1 {"roadmap":"AbelianSchemesAndArithmeticModuli","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer A0","remaining":"A0.3: algebraicity of Pic_{A/S}, Pic^0 and Hom schemes; A0.4: completion along an ideal and base change","state":"partial"},{"id":"Layer A1","remaining":"cube and rigidity over non-reduced bases (A1.5, A1.2(4)); regular-base A1.8; A1.3; A1.6; A1.9 additive structure and kernels of ideals","state":"partial"},{"id":"Layer A2","remaining":"the dual abelian scheme and Poincare bundle; Riemann-Roch and deg phi_L (A2.4); polarizations (A2.5); A2.7 beyond surfaces","state":"partial"},{"id":"Layer A3","remaining":"rank |n|^{2g} of [n] outside characteristic zero (A3.2); A3.3 existence beyond constant rank; fppf theta extension (A3.6); A3.5, A3.7 to A3.13","state":"partial"},{"id":"Layer A4","remaining":"A4.1 rank 2g in positive characteristic and the dual pairing; A4.5 duality and connected-etale sequence; A4.2 to A4.4, A4.5a onward","state":"partial"},{"id":"Layer A5","remaining":"algebraicity of holomorphic homomorphisms (A5.1, fullness in A5.5); Appell-Humbert classification (A5.3); Siegel level structures (A5.8)","state":"partial"},{"id":"Layer A6","remaining":"deg [n] = n^{2g} in positive characteristic (A6.1); Tate faithfulness (A6.2); A6.5 over non-closed fields and simple decomposition; A6.6 to A6.8","state":"partial"},{"id":"Layer A7","remaining":"semi-abelian schemes (A7.1) beyond tori mapping trivially over a field; torus extensions (A7.2) and 1-motives (A7.3)","state":"partial"}],"readme_sha":"0cf7eb24b8decf439ad1170b62ae41b7809d4424fc6103e9a5bb4ece327a3e09","roadmap":"AbelianSchemesAndArithmeticModuli","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: AbelianSchemesAndArithmeticModuli

This file documents the status of the AbelianSchemesAndArithmeticModuli roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Several milestones are complete: isogenies over a base (A3.1), torsion and divisibility (A3.4), isotrivial schemes (A1.6a), images of homomorphisms (A6.3), the polynomial lemmas (A6.9) and the Serre tensor over an arbitrary base (A1.3a). Poincaré reducibility (A6.5) holds over algebraically closed fields, and complex uniformization (A5.1) lacks only the algebraicity of holomorphic homomorphisms. Layers A0 to A7 are all partial. Positive-characteristic `deg [n]`, the dual abelian scheme and polarizations have not begun.

### Named results

- **Poincaré reducibility over an algebraically closed field.** Every abelian subvariety `B ⊆ A`, and more generally every finite homomorphism `B → A`, has a complement `C` for which addition `B × C → A` is an isogeny ([`exists_isClosedImmersion_isIsogeny_prod`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/PoincareReducibility.html#TauCeti.AlgebraicGeometry.AbelianVariety.exists_isClosedImmersion_isIsogeny_prod)).
- **Mumford's theorem on translation-invariant classes.** An ample class `L` generates the classes with trivial Mumford class, each being `t_a^*L ⊗ L⁻¹`. A nontrivial such class has no cohomology ([`exists_pullback_mulLeft_mul_inv_eq_of_isAmple`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Mumford/Surjective.html#TauCeti.GroupScheme.exists_pullback_mulLeft_mul_inv_eq_of_isAmple)).
- **The degree of multiplication by `n` in characteristic zero.** Over a subfield of `ℂ`, `[n]` has degree `|n|^{2g}`. Hence `T_ℓ A` has rank `2g` and `A(Ω)[n] ≅ (ℤ/n)^{2g}` ([`deg_mulBy_of_dim_eq`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Torsion/Complex.html#TauCeti.AlgebraicGeometry.AbelianVariety.deg_mulBy_of_dim_eq)).
- **Lattice uniformization of complex abelian schemes.** Every complex abelian scheme is `T₀A/Λ` through its exponential map. The period lattice is naturally `H₁(A(ℂ); ℤ)`, and `T_ℓ A ≅ ℤ_ℓ ⊗ Λ` ([`exists_isUniformization`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/PointTopology/Scheme/AnalyticFamily/AbelianScheme.html#TauCeti.AlgebraicGeometry.AbelianScheme.exists_isUniformization)).
- **Serre's tensor construction.** For a commutative abelian scheme with a ring action and a finite projective module `M`, the functor `T ↦ M ⊗_R A(T)` is represented by an abelian scheme. That scheme is unique and commutes with base change ([`serreTensor`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianScheme/SerreTensor/Basic.html#TauCeti.AlgebraicGeometry.AbelianScheme.serreTensor)).

### Notable definitions and infrastructure

- The [Mumford homomorphism](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/PicardFunctor/Mumford.html#TauCeti.GroupScheme.mumfordPicardHom) `a ↦ φ_L(a)` takes values in the relative Picard sheaf. It satisfies the identities of A2.3 and becomes a morphism to `A^∨` once a dual exists.
- The [theta group](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/Theta/Group.html#TauCeti.AlgebraicGeometry.thetaGroup) of a line bundle maps onto `K(L)` over a base with trivial Picard group.
- The [identity relating `deg [n]` to top self-intersections](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/End/Degree.html#TauCeti.AlgebraicGeometry.AbelianVariety.deg_mulBy_mul_eulerIntersectionNumber) holds for symmetric classes. It is the algebraic route to `deg [n] = n^{2g}` in characteristic `p`.

### Roadmap coverage

- **A0** is done except A0.3 (`Pic_{A/S}`, Hom schemes) and A0.4 (completion and base change).
- **A1** has A1.1, A1.6a and A1.3a. A1.2(1)–(3), A1.4 and A1.5 hold over (reduced) locally Noetherian bases, but A1.2(4) is not found. A1.8 has the field and Dedekind cases. A1.3, A1.6 and parts of A1.9 are open.
- **A2** has no complete milestone. A2.3's identities hold on the Picard sheaf, and Mumford's §8 results hold over a field. There is no dual, no Riemann–Roch and no polarization, and A2.7 holds only on surfaces.
- **A3** has A3.1 and A3.4. A3.3 has quotients over a field, along with uniqueness and base change over a base, but existence over a base only for subgroups of constant rank. A3.2 has rank `|n|^{2g}` only over subfields of `ℂ`, and A3.6 has the theta group only as a group of points.
- **A4** has A4.1 with rank `2g` over subfields of `ℂ`, but no dual pairing. A4.5 has only Barsotti–Tate groups.
- **A5** has A5.1 except algebraicity of holomorphic homomorphisms. It also has the Siegel family of A5.8 without level structures, the faithful half of A5.5 and the first Riemann relation of A5.3.
- **A6** has A6.3 and A6.9. A6.5 and A6.41 are done over algebraically closed fields. A6.4 has simplicity and the division algebra `End⁰`. A6.1 holds over subfields of `ℂ`, and A6.2 only for isogenies.
- **A7** has only the field case of A7.1(3).

## The frontier

- **`deg [n] = n^{2g}` in positive characteristic (A6.1, A3.2, A4.1).** The intersection identity reduces it to a nonzero top self-intersection of an ample symmetric class. That is A2.7, which exists only for surfaces.
- **The dual abelian variety (A2.1–A2.2).** Mumford's description of `Pic⁰` and the vanishing of its cohomology are now in place over a field. The dual itself and the Poincaré bundle are not. They block A3.5, A2.5 and A7.2.
- **Poincaré reducibility over every field (A6.5).** The criterion via retractions up to isogeny holds over any field. What remains is a retraction over non-closed fields, which the README obtains from a polarization, and the decomposition into simple factors with its uniqueness.
- **The Appell–Humbert theorem (A5.3).** The alternating form is in place, but the Hermitian form and the classification of line bundles are not.
- **The cube and rigidity over non-reduced bases (A1.5, A1.2(4)).** The reduced case is done. The general case needs the Picard inputs of A0.3.
