<!--tauceti-status:v1 {"roadmap":"LatticePointEnumeration","to_sha":"70bbc0d8454159067760de92e60a35c90023abea","ts":"2026-12-26T06:26:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Fan.IsTriangulation, triangulations without new rays (Lemma 4.5.1), cone boundary facts, and the Möbius function of the face poset (Lemma 4.5.2)","state":"partial"},{"id":"Layer 2","remaining":"solution monoid and cone, slack variables, and the decomposition along a triangulation (Lemma 4.5.4); only genFun and disjoint-union additivity exist","state":"partial"},{"id":"Layer 3","remaining":"uniqueness of quasigenerators, Lemma 4.5.6, and all of §3.2: completely fundamental elements and the denominator theorem","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"51025d7aafb53cffcaf5c6a4282130152843d142111ca9428dc1fefb0f21e437","roadmap":"LatticePointEnumeration","to_sha":"70bbc0d8454159067760de92e60a35c90023abea"}-->
# Status: LatticePointEnumeration

This file documents the status of the LatticePointEnumeration roadmap up until `70bbc0d` (2026-12-26T06:26:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The half-open parallelepiped enumeration of simplicial monoids (§3.1) is in place for an abstract linearly independent family. Everything that connects it to integer systems and cones is still missing: triangulations, the solution monoid, completely fundamental elements and the denominator theorem. Reciprocity, Ehrhart theory and magic squares (Layers 4–6) have not begun.

### Named results

- **The generating function of a simplicial monoid** — for linearly independent `α`, `M(α)(x) · ∏ₖ (1 − x^(αₖ))` is the sum of the monomials over the half-open parallelepiped `D(α)`. This is Stanley's Corollary 4.5.8, (4.24) ([`genFun_simplicialMonoid_mul_prod`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/LatticePoint/Parallelepiped.html#TauCeti.genFun_simplicialMonoid_mul_prod)).
- **The interior version** — the same identity for the interior `M⁺(α)` and the opposite parallelepiped `D⁺(α)`, which is (4.25) ([`genFun_simplicialInterior_mul_prod`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/LatticePoint/Parallelepiped.html#TauCeti.genFun_simplicialInterior_mul_prod)).
- **The parallelepiped tiling** — every point of the simplicial monoid is uniquely a point of `D(α)` plus a natural combination of the family. This is Lemma 4.5.7 ([`bijOn_add_fundamentalParallelepiped`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/LatticePoint/Parallelepiped.html#TauCeti.bijOn_add_fundamentalParallelepiped), with [its interior counterpart](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/LatticePoint/Parallelepiped.html#TauCeti.bijOn_add_fundamentalParallelepipedBar)).
- **The parallelepiped duality** — `β ↦ ∑ₖ αₖ − β` carries `D(α)` onto `D⁺(α)`, for every finite family. This is Lemma 4.5.12, the combinatorial heart of the coming reciprocity theorem ([`fundamentalParallelepipedBar_eq_image`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/LatticePoint/Parallelepiped.html#TauCeti.fundamentalParallelepipedBar_eq_image)).

### Notable definitions and infrastructure

- **Generating functions of sets of exponent vectors** ([`MvPowerSeries.genFun`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/GenFun.html#MvPowerSeries.genFun)). This is the roadmap's `genFun`. It is additive on disjoint unions, multiplicative on uniquely decomposable sumsets, and it determines the set. The [inverse-product formula for natural combinations](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/GenFun.html#MvPowerSeries.genFun_range_sum_nsmul_mul_prod_one_sub_monomial) is what every later denominator computation starts from.
- **Simplicial monoids and their parallelepipeds** ([`simplicialMonoid`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/LatticePoint/Parallelepiped.html#TauCeti.simplicialMonoid), [`fundamentalParallelepiped`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/LatticePoint/Parallelepiped.html#TauCeti.fundamentalParallelepiped)). Both come with finiteness of the parallelepipeds and with the identification of the monoid as the saturation of the submonoid the family generates.

### Roadmap coverage

- **Layer 3: partial.** Of §3.1, the finiteness of the parallelepipeds, the tiling, Corollary 4.5.8 and Lemma 4.5.12 are proved. Still missing are the uniqueness of quasigenerators and Lemma 4.5.6. All of §3.2 (completely fundamental elements, the denominator theorem) is absent.
- **Layer 1: partial, and only barely.** The integrality of the standard lattice `ℤ^κ ⊆ ℝ^κ` is available in the toric library ([`isIntegralLattice_intCast_compLeft`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Lattice/Basic.html#TauCeti.Toric.isIntegralLattice_intCast_compLeft)). No triangulation predicate, no Lemma 4.5.1 and no Möbius computation for face posets were found.
- **Layer 2: partial, and only barely.** Only the generating function and its additivity on disjoint unions exist. The solution monoid and solution cone, slack variables and Lemma 4.5.4 were not found.
- **Layers 4, 5 and 6: untouched.**

## The frontier

- **Lemma 4.5.6 and the solution monoid.** Define `E_Φ`, `Ē_Φ` and `C_Φ` (§2.1) and show that each cone of a triangulation cuts out a simplicial monoid whose primitive generators are quasigenerators. This is what lets the §3.1 results apply to cones at all.
- **Triangulations without new rays (Lemma 4.5.1).** This needs `Fan.IsTriangulation` and the simplicial subdivision of ConeComplexesAndSubdivisions §8.1, which the Tau Ceti fan library would have to be read through.
- **The Möbius function of a triangulation's face poset (Lemma 4.5.2).** It needs the Euler relations and, with them, Lemma 4.5.4, the decomposition `E(x) = −∑ μ(σ, 1̂) E_σ(x)`.
- **Completely fundamental elements and the denominator theorem (§3.2).** The statement of rationality uses `MvPowerSeries.IsRational` from HadamardProductsAndDFiniteSeries §2.3. A search of the tree finds the one-variable `PowerSeries.IsRational` but no multivariate one, so that supplier appears to be a prerequisite still to come.
- **Stanley reciprocity for simplicial monoids (Lemma 4.5.13).** The combinatorial inputs (4.24), (4.25) and Lemma 4.5.12 are all here. What blocks it is the involution `invVars` of SymbolicMethodAndCombinatorialClasses §2.4, which was not found in the tree.
