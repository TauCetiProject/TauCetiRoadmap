<!--tauceti-status:v1 {"roadmap":"AnalyticToricGeometryPartII","to_sha":"4cd3b42a25e85719b5cd4cc31e3d3e82a40dfc91","ts":"2026-12-23T19:49:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Γ(O(D)) ≅ S_A(D) (§0.3), Cartier hypersurfaces with multiplicity (§0.4), the K°-model (§0.5), general normal fans (§0.8), §0.11","state":"partial"},{"id":"Layer 1","remaining":"the unit toric adic space, the analytification comparison, and power maps on the formal model and adic space","state":"partial"},{"id":"Layer 2","remaining":"the p-local monoid Q_D, perfectoid toric spaces, perfected sections and graded divisor algebras","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"identification of Minkowski weights with operational Chow groups, displacement products, degrees and approximation","state":"partial"}],"readme_sha":"21198968b6bc6d21bf307da7255b39c3f3c2529e956169883bdc12f6aed271df","roadmap":"AnalyticToricGeometryPartII","to_sha":"4cd3b42a25e85719b5cd4cc31e3d3e82a40dfc91"}-->
# Status: AnalyticToricGeometryPartII

This file documents the status of the AnalyticToricGeometryPartII roadmap up until `4cd3b42` (2026-12-23T19:49:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of Layer 0 is done. §0.1, §0.2, §0.6 and §0.7 are proved, the class-group presentation identifies Cl and, for regular fans, Pic with the fan's class group, and O(D) is now a line bundle on every regular fan over any ring. Several parts of Layer 0 are still missing: the Cartier-hypersurface half of §0.4, the K°-model of §0.5, global sections of O(D), and the polytope sections §0.8 and §0.11. Layers 1, 2 and 6 each have one or two ingredients. Nothing perfectoid has begun: there is no adic space A_Σ,K, no tilting comparison, no cohomology and no approximation.

### Named results

- **The toric class-group presentation** — over a Noetherian unique factorization domain, and in particular over any field, ℤ^Σ(1)/M is canonically isomorphic to the Weil divisor class group Cl(X_Σ,R) ([`classGroupAddEquivSchemeClassGroup`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/BaseChange/ClassGroup.html#TauCeti.Toric.Fan.classGroupAddEquivSchemeClassGroup)), and for a regular fan also to Pic ([`classGroupAddEquivLineBundleClass`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/BaseChange/ClassGroup.html#TauCeti.Toric.Fan.IsRegular.classGroupAddEquivLineBundleClass)).
- **Invariant divisors on regular fans are line bundles** — over any commutative ring, the sheaf O(D) of an integer invariant divisor on a regular fan is invertible ([`isInvertible_divisorSheaf_of_isRegular`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Fan/Divisor/LineBundle.html#TauCeti.Toric.Fan.isInvertible_divisorSheaf_of_isRegular)). Its Cartier frames change on overlaps by χ^(m_σ−m_τ), and these units satisfy the triple-overlap cocycle identity ([`cartierTransitionUnit_cocycle`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Fan/Divisor/Transition.html#TauCeti.Toric.Fan.cartierTransitionUnit_cocycle)).
- **Principal invariant divisors are character divisors** — over a Noetherian integrally closed domain, an invariant divisor is principal exactly when its coefficients are ⟨m,v_ρ⟩ for some character m ([`invariantWeilDivisor_mem_principalSubgroup_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/BaseChange/CharacterDivisor.html#TauCeti.Toric.Fan.invariantWeilDivisor_mem_principalSubgroup_iff)).
- **The orbit–cone correspondence as an order isomorphism** — for a regular fan, the cones ordered by inclusion are order-isomorphic to the torus orbits of the complex realization in reverse closure order ([`coneOrderIsoOrbitRelQuotient`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Analytic/Fan/Orbit/Order.html#TauCeti.Toric.Fan.coneOrderIsoOrbitRelQuotient)).
- **Multiplicativity of the Gauss norm** — for a nonarchimedean absolute value and exponents with unique sums, the Gauss norm on R[M] is multiplicative ([`gaussNorm_mul`](https://taucetiproject.org/docs/TauCeti/Algebra/MonoidAlgebra/GaussNorm.html#AddMonoidAlgebra.gaussNorm_mul)). It covers only finitely supported elements.

### Notable definitions and infrastructure

- **The sheaf O(D)** ([`divisorSheaf`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Fan/Divisor/Sheaf.html#TauCeti.Toric.Fan.divisorSheaf)): it is glued from the chart modules S_σ(D)~ over any commutative ring and is quasi-coherent. On regular fans it is the [line bundle](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Fan/Divisor/LineBundle.html#TauCeti.Toric.Fan.divisorInvertibleSheaf) on which §§0.4, 0.5 and 0.11 build.
- **Invariant divisor representatives** ([`exists_linearlyEquivalent_invariantWeilDivisor`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/BaseChange/ClassGroup.html#TauCeti.Toric.Fan.exists_linearlyEquivalent_invariantWeilDivisor)): every Weil divisor over a Noetherian factorial base is linearly equivalent to Σa_ρD_ρ. This is the first statement of §0.4, and the hypersurface layers depend on it.
- **Minkowski weights** ([`minkowskiWeights`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Fan/MinkowskiWeight.html#TauCeti.Toric.Fan.minkowskiWeights)): integer functions on the cones that satisfy the balancing conditions. They are the combinatorial side of §6.1.

### Roadmap coverage

- **Layer 0** is partial.
  - §0.1, §0.2, §0.6 and §0.7 are done.
  - §0.5 is done over rings: chart trivializations, transition units, the cocycle identity, invertibility on regular fans and the ℙ¹ check are all in place. Three parts are missing: the K°-model and its completion, preservation of section valuations, and coefficient change for the sheaf itself, as opposed to its transition units.
  - §0.3 lacks Γ(O(D)) ≅ S_A(D) and the comparison with the divisorial sheaf. Only the module-level description of the sections, [`divisorSections_eq_iInf`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Fan/Divisor/Sections.html#TauCeti.Toric.Fan.divisorSections_eq_iInf), is there.
  - §0.4 has its representative theorem but not the Cartier-hypersurface refinement.
  - §0.8 has only Delzant normal fans. §0.11 has nothing.
- **Layers 1, 2 and 6** are partial. Layer 1 has the power maps φ_q on the algebraic toric scheme and Gauss-norm multiplicativity, Layer 2 has the graded cone of §2.3, and Layer 6 has the definition of §6.1.
- **Layers 3, 4 and 5** are untouched.

## The frontier

- **Global sections of O(D) (§0.3)**: the remaining work is to identify Γ(O(D)) with S_A(D) and to compare O(D) with the divisorial sheaf on a normal field fibre. The gluing and chart isomorphisms are already in place.
- **Hypersurfaces with multiplicity (§0.4)**: the remaining work is to give each effective Cartier hypersurface Y on a regular fan an invariant D with O(Y) ≅ O(D) and an equation in S_k(D) that cuts out Y with its multiplicity. The representative theorem, the Pic presentation and the line bundle O(D) are all available.
- **The integral model of O(D) (§0.5)**: the remaining work is to specialize to K°, complete, and show that frame changes preserve section valuations. This needs AdicSpacesPartIII R2.2 and R2.10.
- **Normal fans and projective embeddings (§0.8, §0.11)**: the targets are the normal fan of an arbitrary full-dimensional lattice polytope with its support function, and then the closed immersion by lattice points. Part (d) of §0.8 depends on WeilConjectures §6.3.
- **The unit toric space A_Σ,K (§1.1)**: the remaining work is to complete K°[P_σ] ϖ-adically, extend Gauss-norm multiplicativity to the completion, and glue along the unit loci. This needs the AdicSpacesPartIII R2 generic-fibre suppliers.
