<!--tauceti-status:v1 {"roadmap":"AnalyticToricGeometryPartII","to_sha":"36c3a6a1a733119b5df3dc6028e26d69ecca6a8c","ts":"2026-12-14T11:04:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Cartier hypersurfaces with multiplicity (§0.4), glued line bundles and K°-model (§0.5), Γ(O(D)) (§0.3), general normal fans (§0.8), §0.11","state":"partial"},{"id":"Layer 1","remaining":"the unit toric adic space, the analytification comparison, and power maps on the formal model and adic space","state":"partial"},{"id":"Layer 2","remaining":"the p-local monoid Q_D, perfectoid toric spaces, perfected sections and graded divisor algebras","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"identification of Minkowski weights with operational Chow groups, displacement products, degrees and approximation","state":"partial"}],"readme_sha":"21198968b6bc6d21bf307da7255b39c3f3c2529e956169883bdc12f6aed271df","roadmap":"AnalyticToricGeometryPartII","to_sha":"36c3a6a1a733119b5df3dc6028e26d69ecca6a8c"}-->
# Status: AnalyticToricGeometryPartII

This file documents the status of the AnalyticToricGeometryPartII roadmap up until `36c3a6a` (2026-12-14T11:04:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of Layer 0 is done. §0.1, §0.2, §0.6 and §0.7 are proved, and the class-group presentation identifies Cl and, for regular fans, Pic with the fan's class group over every Noetherian factorial base. Still missing are the Cartier-hypersurface half of §0.4, the line-bundle frames of §0.5, global sections of O(D), and the newly added §0.8 and §0.11 on polytopes. Layers 1, 2 and 6 each have one or two ingredients. Nothing perfectoid has begun: there is no adic space A_Σ,K, no tilting comparison, no cohomology and no approximation.

### Named results

- **The toric class-group presentation**: over a Noetherian unique factorization domain, and in particular over any field, the combinatorial class group ℤ^Σ(1)/M is canonically isomorphic to the Weil divisor class group Cl(X_Σ,R) ([`classGroupAddEquivSchemeClassGroup`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/BaseChange/ClassGroup.html#TauCeti.Toric.Fan.classGroupAddEquivSchemeClassGroup)). For a regular fan it is also canonically isomorphic to Pic ([`classGroupAddEquivLineBundleClass`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/BaseChange/ClassGroup.html#TauCeti.Toric.Fan.IsRegular.classGroupAddEquivLineBundleClass)).
- **Principal invariant divisors are character divisors**: over a Noetherian integrally closed domain, an invariant divisor is principal exactly when its coefficients are ⟨m,v_ρ⟩ for some character m ([`invariantWeilDivisor_mem_principalSubgroup_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/BaseChange/CharacterDivisor.html#TauCeti.Toric.Fan.invariantWeilDivisor_mem_principalSubgroup_iff)). The underlying computation is div χ^m = Σ⟨m,v_ρ⟩D_ρ ([`principalDivisor_functionFieldCharacter`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/BaseChange/CharacterDivisor.html#TauCeti.Toric.Fan.principalDivisor_functionFieldCharacter)).
- **Freeness of Cl and Pic for complete regular fans**: both groups are free abelian of rank #rays − rank N ([`free_lineBundleClass`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/BaseChange/ClassGroup.html#TauCeti.Toric.Fan.IsComplete.free_lineBundleClass), [`finrank_schemeClassGroup_add_finrank`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/BaseChange/ClassGroup.html#TauCeti.Toric.Fan.IsComplete.finrank_schemeClassGroup_add_finrank)).
- **The orbit–cone correspondence as an order isomorphism**: for a regular fan, the cones ordered by inclusion are order-isomorphic to the torus orbits of the complex realization in reverse closure order ([`coneOrderIsoOrbitRelQuotient`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Analytic/Fan/Orbit/Order.html#TauCeti.Toric.Fan.coneOrderIsoOrbitRelQuotient)).
- **Multiplicativity of the Gauss norm**: for a nonarchimedean absolute value and exponents with unique sums, the Gauss norm on R[M] is multiplicative ([`gaussNorm_mul`](https://taucetiproject.org/docs/TauCeti/Algebra/MonoidAlgebra/GaussNorm.html#AddMonoidAlgebra.gaussNorm_mul)). It covers only finitely supported elements.

### Notable definitions and infrastructure

- **Invariant divisor representatives** ([`exists_linearlyEquivalent_invariantWeilDivisor`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/BaseChange/ClassGroup.html#TauCeti.Toric.Fan.exists_linearlyEquivalent_invariantWeilDivisor)): every Weil divisor over a Noetherian factorial base is linearly equivalent to Σa_ρD_ρ. This rests on regular toric charts over a unique factorization domain being factorial. It is the step that §0.4 and the hypersurface layers build on.
- **The sheaf O(D)** ([`divisorSheaf`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Fan/Divisor/Sheaf.html#TauCeti.Toric.Fan.divisorSheaf)): it is glued from the chart modules S_σ(D)~ over any commutative ring and is quasi-coherent. Its section modules ([`divisorSections`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Fan/Divisor/Sections.html#TauCeti.Toric.Fan.divisorSections)) carry graded multiplication, monomial bases, base change and Cartier frames on regular cones.
- **Minkowski weights** ([`minkowskiWeights`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Fan/MinkowskiWeight.html#TauCeti.Toric.Fan.minkowskiWeights)): integer functions on the cones that satisfy the balancing conditions. They are the combinatorial side of §6.1.

### Roadmap coverage

- **Layer 0** is partial.
  - §0.1, §0.2, §0.6 and §0.7 are done. §0.6 holds over Noetherian unique factorization domains, which is more than over fields.
  - §0.4 has its first statement. The Cartier-hypersurface refinement, an equation in S_k(D) that keeps the multiplicity, is not in the index.
  - §0.3 lacks the identification Γ(O(D)) ≅ S_A(D) and the comparison with the divisorial sheaf. Only the module-level description of global sections exists.
  - §0.5 has Cartier frames on single charts. It has no glued transition cocycle and no K°-model.
  - §0.8 has only the normal fan of a Delzant polytope, not that of an arbitrary lattice polytope. §0.11 has nothing.
- **Layers 1, 2 and 6** are partial. Layer 1 has the power maps φ_q on the algebraic toric scheme ([`algebraicMap_nsmulHom_mul`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Fan/Power.html#TauCeti.Toric.Fan.algebraicMap_nsmulHom_mul)) and Gauss-norm multiplicativity. Layer 2 has the graded cone of §2.3. Layer 6 has the definition of §6.1.
- **Layers 3, 4 and 5** are untouched.

## The frontier

- **Hypersurfaces with multiplicity (§0.4)**: the remaining work is to give each effective Cartier hypersurface Y on a regular fan an invariant D with O(Y) ≅ O(D) and an equation in S_k(D) that cuts out Y with its multiplicity. The representative theorem and the Pic presentation are already in place.
- **Integral line bundles and global sections (§0.3, §0.5)**: the remaining work is to glue the chart Cartier frames with transitions χ^(m_σ−m_τ), to identify Γ(O(D)) with S_A(D), and to compare O(D) with the divisorial sheaf. Completion over K° needs AdicSpacesPartIII R2.2 and R2.10.
- **Normal fans and projective embeddings (§0.8, §0.11)**: the target is the normal fan of an arbitrary full-dimensional lattice polytope together with its support function, followed by the closed immersion by lattice points. The Delzant normal fan and fan subdivisions exist. Part (d), regular subdivision, depends on WeilConjectures §6.3.
- **The unit toric space A_Σ,K (§1.1)**: the remaining work is to complete K°[P_σ] ϖ-adically, extend Gauss-norm multiplicativity to the completion, and glue along the rational unit loci. This needs the AdicSpacesPartIII R2 generic-fibre suppliers.
- **Intersection weights as Chow groups (§6.1)**: the remaining work is to identify Minkowski weights with the operational groups A^j(X_Σ,k). This is blocked on the SchemeAndStackFoundations Layer 5 supplier (gap:operational-chow-finite-orbits).
