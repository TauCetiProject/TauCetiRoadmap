<!--tauceti-status:v1 {"roadmap":"GromovWittenTheory","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Čech cup on constant-sheaf cohomology, external product and singular comparison; κ_B, perfect pairing and grading criterion of §0.2; all of §0.1 and §0.3","state":"partial"},{"id":"Layer 1","remaining":"needs the stable-map moduli carrier from AnalyticStableMaps","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"fbc7fb5e10eec97527394836849375817423711115cc013602a8584b9f2ef37f","roadmap":"GromovWittenTheory","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: GromovWittenTheory

This file documents the status of the GromovWittenTheory roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All of the work so far is in Layer 0, the coefficient layer. The Čech cup product of §0.4 exists, abstractly, with its algebraic laws and graded commutativity, and part of the completed state module of §0.2 is in place. The effective classes and the finiteness of §0.1 and §0.3 have not begun. Layers 1–8, which construct and study the Gromov–Witten operations themselves, are untouched: they need a moduli space of stable pseudoholomorphic maps with a virtual functional, and no such space exists yet.

### Named results

- **Graded commutativity of the Čech cup product**: for a presheaf of commutative algebras on a thin category, such as the open sets of a space, the cup product on Čech cohomology satisfies β ⌣ α = (−1)^(pq) α ⌣ β, so odd classes square to zero once 2 is invertible ([`cechCupHomology_comm`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/SheafCohomology/Cech/Cup/Commutativity.html#TauCeti.CategoryTheory.cechCupHomology_comm)).
- **The Čech cup product on the colimit**: over a directed system of families, the cup product is associative and unital, natural in the coefficients, and equal to the product of sections in degree zero ([`cechCohomologyCup_assoc`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/SheafCohomology/Cech/Cup/Colimit.html#TauCeti.CategoryTheory.cechCohomologyCup_assoc)).
- **Pullback preserves cup products**: along a continuous map, the pullback of Čech cochains is multiplicative and sends the unit to the unit. This is the cochain-level form of "pullback is an algebra homomorphism" ([`cechComplexPullback_cechCup`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Cech/Cup.html#TopCat.Hom.cechComplexPullback_cechCup)).
- **Base change for finite free Novikov modules**: if V is finite and free, the canonical map from Λ ⊗ V to the V-valued Novikov series is a linear equivalence over the Novikov ring Λ ([`ofTensorProductEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/NovikovSeries/BaseChange.html#TauCeti.NovikovSeries.ofTensorProductEquiv)).
- **Homogeneous decomposition of completed combinations**: every completed Novikov combination is the sum of its homogeneous components, and the sum converges unconditionally in the potential-cutoff topology ([`hasSum_homogeneousComponent`](https://taucetiproject.org/docs/TauCeti/RingTheory/NovikovModule/HomogeneousComponents.html#TauCeti.NovikovModule.hasSum_homogeneousComponent)).

### Notable definitions and infrastructure

- The [order-reversing operator](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/SheafCohomology/Cech/Reverse.html#TauCeti.CategoryTheory.cechReverse) on Čech cochains is an involution, homotopic to the identity on thin families, and compatible with refinements. Graded commutativity is proved through it, and it is available for any later sign argument on Čech cochains.
- The [presheaf of algebras of locally constant functions](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/LocallyConstant/Algebra.html#TopCat.locallyConstantAlgCatPresheaf) is proved to be a sheaf and is functorial under continuous maps. It is the constant-coefficient sheaf R_Y on which §0.4 defines the product.
- The [Frobenius pushforward](https://taucetiproject.org/docs/TauCeti/Algebra/Algebra/Frobenius/Pushforward.html#LinearMap.IsFrobeniusFunctional.pushforward) is the adjoint of a linear map for two trace pairings, with functoriality, the projection formula and a degree shift for graded algebras. It is an algebraic model of an adjoint π_* under pairings, but nothing here ties it to the weighted pairing of Layer 2.

### Roadmap coverage

Layer 0 is partial. In §0.4, the cochain product, associativity, unit, multiplicativity of pullback and graded commutativity have all landed in a general categorical setting. Three pieces of §0.4 are missing from the supplied material: the specialisation to Tau Ceti's point-neighbourhood Čech cohomology of the constant sheaf, the identification of the Čech external product with pr₁^* a ⌣ pr₂^* b, and the comparison with the singular cup product. In §0.2, the base-change isomorphism, the homogeneous components, their independence and the convergent homogeneous decomposition are in. The coordinate map κ_B for H₂(X; ℤ), the perfect extended pairing and the criterion for internal grading in terms of c₁ are not yet established here. Nothing for §0.1 or §0.3 has landed. Layers 1 through 8 are untouched.

## The frontier

- **The cup product on the Čech cohomology of a constant sheaf**: instantiate the colimit product for the point-neighbourhood covers that define Tau Ceti's Čech cohomology with coefficients in locally constant functions, so that Ȟ^*(Y; R) becomes a graded-commutative algebra and pullback becomes an algebra map.
- **The rest of §0.2**: the coordinate map κ_B on H₂(X; ℤ) with degree d_B, a perfect Λ_ω-bilinear pairing extended from a perfect rational one, and Λ_ω internally graded exactly when c₁ vanishes on H₂. The general criterion for internal grading over completed combinations is already available, so much of this is assembly.
- **External product and the singular comparison**: show that a ⊠ b = pr₁^* a ⌣ pr₂^* b on compact Hausdorff spaces, and that the Čech/singular comparison is multiplicative. These need ImplicitAtlases §6.5 and CharacteristicClasses C1.2b.
- **Effective classes and finiteness (§0.1, §0.3)**: prove positivity of area for nonconstant components, and finiteness of the realised classes below an energy bound. These need the energy–area identity of AnalyticStableMaps §0.1 and a finite CW model from GeometricTopology.
- **The Gromov–Witten operations (Layers 1–8)**: these are blocked on the stable-map moduli space with its virtual functional (AnalyticStableMaps, ImplicitAtlases), on M̄_(g,n) with its weighted pairing (ComplexCurveModuli, Orbifolds), and on Chern classes (CharacteristicClasses C3).
