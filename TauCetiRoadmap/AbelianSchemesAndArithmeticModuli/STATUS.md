<!--tauceti-status:v1 {"roadmap":"AbelianSchemesAndArithmeticModuli","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052","ts":"2026-12-28T05:27:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer A0","remaining":"A0.3: algebraicity of Pic_{A/S}, Pic^0 and Hom schemes; A0.4: completion along an ideal and base change","state":"partial"},{"id":"Layer A1","remaining":"cube and rigidity over non-reduced bases (A1.5, A1.2(4)); regular-base A1.8; A1.3; A1.6; A1.9 additive structure and kernels of ideals","state":"partial"},{"id":"Layer A2","remaining":"the dual abelian scheme and Poincare bundle; Riemann-Roch and deg phi_L (A2.4); polarizations (A2.5); A2.7 beyond surfaces","state":"partial"},{"id":"Layer A3","remaining":"rank |n|^{2g} of [n] outside characteristic zero (A3.2); base change of quotients (A3.3); fppf theta extension (A3.6); A3.5, A3.7 to A3.13","state":"partial"},{"id":"Layer A4","remaining":"A4.1 rank 2g in positive characteristic and the dual pairing; A4.5 duality and connected-etale sequence; A4.2 to A4.4, A4.5a onward","state":"partial"},{"id":"Layer A5","remaining":"algebraicity of holomorphic homomorphisms (A5.1, fullness in A5.5); Appell-Humbert classification (A5.3); Siegel level structures (A5.8)","state":"partial"},{"id":"Layer A6","remaining":"deg [n] = n^{2g} in positive characteristic (A6.1); Tate faithfulness (A6.2); Poincare reducibility (A6.5); A6.4, A6.6 to A6.8","state":"partial"},{"id":"Layer A7","remaining":"semi-abelian schemes (A7.1) beyond tori mapping trivially over a field; torus extensions (A7.2) and 1-motives (A7.3)","state":"partial"}],"readme_sha":"21e12cfbcbf3300666090eba0b0b08f4260b3cda2a9229522aa8fa8416e60797","roadmap":"AbelianSchemesAndArithmeticModuli","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052"}-->
# Status: AbelianSchemesAndArithmeticModuli

This file documents the status of the AbelianSchemesAndArithmeticModuli roadmap up until `889d196` (2026-12-28T05:27:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Several milestones are complete: isogenies over a base (A3.1), torsion and divisibility (A3.4), isotrivial schemes (A1.6a), images of homomorphisms (A6.3), the polynomial lemmas (A6.9) and now the Serre tensor over an arbitrary base (A1.3a). Complex uniformization (A5.1) lacks only the algebraicity of holomorphic homomorphisms. Layers A0 to A7 are all partial; positive-characteristic `deg [n]`, the dual abelian scheme and polarizations have not begun.

### Named results

- **The degree of multiplication by `n` in characteristic zero.** Over a subfield of `ℂ`, `[n]` has degree `|n|^{2g}`. Hence `T_ℓ A` has rank `2g` and `A(Ω)[n] ≅ (ℤ/n)^{2g}` ([`deg_mulBy_of_dim_eq`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Torsion/Complex.html#TauCeti.AlgebraicGeometry.AbelianVariety.deg_mulBy_of_dim_eq)).
- **Lattice uniformization of complex abelian schemes.** Every complex abelian scheme is `T₀A/Λ` through its exponential map. The period lattice `Λ` is naturally `H₁(A(ℂ); ℤ)`, and `T_ℓ A ≅ ℤ_ℓ ⊗ Λ` ([`exists_isUniformization`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/PointTopology/Scheme/AnalyticFamily/AbelianScheme.html#TauCeti.AlgebraicGeometry.AbelianScheme.exists_isUniformization), [`firstHomologyEquivPeriodLattice`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/PointTopology/Scheme/AnalyticFamily/AbelianScheme/Homology.html#TauCeti.AlgebraicGeometry.AbelianScheme.firstHomologyEquivPeriodLattice), [`tateModuleEquiv`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/PointTopology/Scheme/AnalyticFamily/AbelianScheme/TateModule.html#TauCeti.AlgebraicGeometry.AbelianScheme.tateModuleEquiv)).
- **Serre's tensor construction.** Let `A` be a commutative abelian scheme over any base with a ring action, and `M` a finite projective right module. Then `T ↦ M ⊗_R A(T)` is represented by an abelian scheme that is unique up to unique isomorphism and commutes with base change ([`serreTensor`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianScheme/SerreTensor/Basic.html#TauCeti.AlgebraicGeometry.AbelianScheme.serreTensor)).
- **Rigidity over a locally Noetherian base.** Abelian schemes are commutative, and every morphism to a separated group scheme is a unique homomorphism followed by a translation ([`existsUnique_isMonHom_comp_leftTranslation_hom_eq`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianScheme/Rigidity/LocallyNoetherian.html#TauCeti.AlgebraicGeometry.AbelianScheme.existsUnique_isMonHom_comp_leftTranslation_hom_eq)).
- **The theorem of the cube over a reduced base.** Over a reduced locally Noetherian base, the cube class is trivial ([`cubeClass_eq_one_of_isReduced`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/Cube/ReducedBase.html#TauCeti.AlgebraicGeometry.LineBundleClass.cubeClass_eq_one_of_isReduced)).

### Notable definitions and infrastructure

- The [alternating form of a line bundle](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/AnalyticFamily/AlternatingForm.html#TauCeti.AlgebraicGeometry.AbelianScheme.lineBundleForm) on a complex abelian scheme comes from a factor of automorphy and satisfies the first Riemann relation. It is the analytic half of Appell–Humbert (A5.3).
- The [theta group](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/Theta/Group.html#TauCeti.AlgebraicGeometry.thetaGroup) of a line bundle consists of the pairs `(x, ψ : t_x^*L ≅ L)` and maps onto `K(L)` over a base with trivial Picard group.
- The [identity relating `deg [n]` to top self-intersections](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/End/Degree.html#TauCeti.AlgebraicGeometry.AbelianVariety.deg_mulBy_mul_eulerIntersectionNumber) holds for symmetric classes. It is the algebraic route to `deg [n] = n^{2g}` in characteristic `p`.

### Roadmap coverage

- **A0** is done except A0.3 and A0.4. `𝒪_S ≅ π_*𝒪_A` holds over locally Noetherian bases. `Pic_{A/S}` and Hom schemes are not found, and formal abelian schemes lack completion and base change.
- **A1** has A1.1, A1.6a and A1.3a. A1.3a holds for commutative `A`, and its `ℤ[√−5]` check is not formalized. A1.2(1)–(3), A1.4 and A1.5 hold over (reduced) locally Noetherian bases; A1.2(4) is not found. A1.8 has the field and Dedekind cases. A1.9 identifies Hom groups of commutative abelian schemes with those of group objects, and ring actions with module structures on points. An unconditional additive structure and kernels of ideals (A1.9(5)) are not found. A1.3 has only the tangent dimension over a field, and A1.6 is open.
- **A2** has no complete milestone. There is no dual, no Riemann–Roch and no polarization. A2.7 holds only on surfaces.
- **A3** has A3.1 and A3.4. A3.2 has rank `|n|^{2g}` over subfields of `ℂ`. A3.3 holds over a field, and over a base for subgroups of constant rank. A3.6 has the theta group only as a group of points.
- **A4** has A4.1 with rank `2g` over subfields of `ℂ` and `T_ℓ ≅ ℤ_ℓ ⊗ Λ` over `ℂ`, but no dual pairing. A4.5 has only Barsotti–Tate groups.
- **A5** has A5.1 except the algebraicity of holomorphic homomorphisms. It also has the Siegel family of A5.8 without level structures, the faithful half of A5.5, and the first Riemann relation of A5.3.
- **A6** has A6.3 and A6.9. A6.1 holds over subfields of `ℂ`, A6.2 only for isogenies and A6.15 in abstract form. A6.41 lacks the direction from subvariety to factor.
- **A7** has only the field case of A7.1(3).

## The frontier

- **`deg [n] = n^{2g}` in positive characteristic (A6.1, A3.2, A4.1).** The intersection identity reduces it to a nonzero top self-intersection of an ample symmetric class. That is A2.7, which exists only for surfaces.
- **The dual abelian scheme (A2.1–A2.2).** Nothing exists yet; it blocks Weil pairings (A3.5), the regular-base case of A1.8, the geometric Rosati form (A6.15) and torus extensions (A7.2).
- **The Appell–Humbert theorem (A5.3).** The alternating form is in place. The Hermitian form and the classification of line bundles are not.
- **Algebraicity of holomorphic homomorphisms (A5.1, A5.5).** Homomorphisms are determined by their tangent maps. It remains to show that every lattice-preserving linear map comes from one.
- **The cube and rigidity over non-reduced bases (A1.5, A1.2(4)).** The reduced case is done; the general case needs the Picard inputs of A0.3.
