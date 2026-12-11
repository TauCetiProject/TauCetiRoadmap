<!--tauceti-status:v1 {"roadmap":"AnalyticToricGeometryPartII","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1","ts":"2026-12-10T22:04:01Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"character-divisor coefficients, global sections of O(D) and divisorial comparison, invariant representatives, integral line bundles, identifying Cl with Cl(X) and Pic","state":"partial"},{"id":"Layer 1","remaining":"the unit toric adic space, the analytification comparison, and power maps on the formal model and adic space","state":"partial"},{"id":"Layer 2","remaining":"the p-local monoid Q_D, perfectoid toric spaces, perfected sections and graded divisor algebras","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"identification of Minkowski weights with operational Chow groups, displacement products, degrees and approximation","state":"partial"}],"readme_sha":"2828a1d6026de830776b76eb8c2615adbcb86f4b37149bb6a1e4a8d9faccbf3b","roadmap":"AnalyticToricGeometryPartII","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1"}-->
# Status: AnalyticToricGeometryPartII

This file documents the status of the AnalyticToricGeometryPartII roadmap up until `fd6b18a` (2026-12-10T22:04:01Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is well advanced. §0.7 and §0.2 are done. Invariant Weil divisors, the glued sheaf O(D) and the combinatorial class group are in place, but the scheme-level class-group presentation and the integral line bundles are not. Layers 1, 2 and 6 each have one or two ingredients. Nothing perfectoid has begun: there is no adic space A_Σ,K, no tilting comparison, no cohomology and no approximation.

### Named results

- **The orbit–cone correspondence as an order isomorphism** — for a regular fan, the cones ordered by inclusion are order-isomorphic to the torus orbits of the complex realization in reverse closure order ([`coneOrderIsoOrbitRelQuotient`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Analytic/Fan/Orbit/Order.html#TauCeti.Toric.Fan.coneOrderIsoOrbitRelQuotient)).
- **Invariant prime divisors fill the toric boundary** — over a Noetherian domain, the generic points of the divisors D_ρ are exactly the codimension-one points outside the dense torus, and the invariant Weil divisors are exactly the Weil divisors with no component on the torus ([`mem_range_invariantWeilDivisor_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/BaseChange/InvariantDivisor.html#TauCeti.Toric.Fan.mem_range_invariantWeilDivisor_iff)).
- **Rational functions without zeros or poles on the torus** — over a Noetherian integrally closed domain, such a function is a unit of the base times a rational character χ^m ([`exists_eq_algebraMap_mul_functionFieldCharacter`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/BaseChange/FunctionField.html#TauCeti.Toric.Fan.exists_eq_algebraMap_mul_functionFieldCharacter)). This is the key step towards "an invariant divisor is principal exactly when it is a character divisor".
- **The class group of a complete regular fan is free** — ℤ^Σ(1) modulo character divisors is free abelian ([`free_classGroup`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Fan/Divisor/ClassGroup.html#TauCeti.Toric.Fan.IsComplete.free_classGroup)), and for any complete fan its rank is the number of rays minus the rank of the lattice ([`finrank_classGroup_add_finrank`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Fan/Divisor/ClassGroup.html#TauCeti.Toric.Fan.IsComplete.finrank_classGroup_add_finrank)).
- **Multiplicativity of the Gauss norm** — for a nonarchimedean absolute value and exponents with unique sums, the Gauss norm on R[M] is multiplicative ([`gaussNorm_mul`](https://taucetiproject.org/docs/TauCeti/Algebra/MonoidAlgebra/GaussNorm.html#AddMonoidAlgebra.gaussNorm_mul)).

### Notable definitions and infrastructure

- **The sheaf O(D)** ([`divisorSheaf`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Fan/Divisor/Sheaf.html#TauCeti.Toric.Fan.divisorSheaf)) is built over any commutative ring by gluing the chart modules S_σ(D)~ along face restriction. It is quasi-coherent, and its restriction to each chart is the sheaf associated with S_σ(D) ([`restrictDivisorSheafIso`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Fan/Divisor/Sheaf.html#TauCeti.Toric.Fan.restrictDivisorSheafIso)).
- **Divisor section modules** ([`divisorSections`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Fan/Divisor/Sections.html#TauCeti.Toric.Fan.divisorSections)) are the submodules S_A(D) of A[M]. They have graded multiplication, monomial bases, base change, face localization and unique gluing of agreeing chart sections. On a regular cone, translation by the Cartier weight m_σ makes them free of rank one. They underlie O(D) and §2.4's graded algebras.
- **Minkowski weights** ([`minkowskiWeights`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Fan/MinkowskiWeight.html#TauCeti.Toric.Fan.minkowskiWeights)) are the integer cone functions satisfying the balancing conditions.

### Roadmap coverage

- **Layer 0** is partial. §0.7 and §0.2 are done.
  - §0.1 is done apart from computing the coefficients ⟨u,v_ρ⟩ of a character's divisor. It is proved over Noetherian domains rather than only over fields.
  - §0.3 has its modules and the glued quasi-coherent O(D). Still missing are the identification of its global sections with S_A(D) and the comparison with the divisorial sheaf.
  - §0.6 has the combinatorial class group, its rank and its freeness, but no identification with Cl(X_Σ,k) or Pic.
  - §0.4 has only the torus-unit lemma. §0.5 has local Cartier data but no transition cocycle or K°-model.
- **Layers 1, 2 and 6** are partial. Layer 1 has the power maps φ_q on the algebraic toric scheme and the Gauss-norm multiplicativity needed for §1.1. Layer 2 has the graded cone C_D of §2.3. Layer 6 has the combinatorial definition of §6.1.
- **Layers 3, 4 and 5** are untouched.

## The frontier

- **The class-group presentation (§0.6)** — the remaining work is to show that an invariant divisor is principal on X_Σ,k exactly when it is a character divisor, and to identify the fan's class group with Cl(X_Σ,k) and, for regular fans, with Pic. The torus-unit lemma supplies the hard direction. Surjectivity onto the class group needs §0.4.
- **Invariant representatives (§0.4)** — every Weil divisor should be linearly equivalent to an invariant one, with effective Cartier hypersurfaces keeping their multiplicity. This depends on gap:split-torus-divisors from SchemeAndStackFoundations.
- **Global sections and line bundles (§0.3, §0.5)** — the remaining work is to identify Γ(O(D)) with S_A(D) and compare O(D) with the divisorial sheaf on normal field fibres. On regular fans the gluing must be shown to be invertible with transition χ^(m_σ−m_τ), then completed over K°. The completion needs AdicSpacesPartIII R2.2 and R2.10.
- **The unit toric space A_Σ,K (§1.1)** — the remaining work is to complete K°[P_σ] ϖ-adically, extend multiplicativity of the Gauss norm to the completion, and glue along the rational unit loci. This needs the AdicSpacesPartIII R2 generic-fibre suppliers.
- **Intersection weights as Chow groups (§6.1)** — the remaining work is to identify Minkowski weights with the operational groups A^j(X_Σ,k). This is blocked on the SchemeAndStackFoundations Layer 5 supplier (gap:operational-chow-finite-orbits).
