<!--tauceti-status:v1 {"roadmap":"StringOrientation","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the class lambda on BSpin, BString and String(n), and the existence and H3-torsor theorem for String lifts","state":"untouched"},{"id":"Layer 2","remaining":"the MString comparison, geometric String bordism and the third stable stem","state":"untouched"},{"id":"Layer 3","remaining":"S3.1 products, homotopy formula, Cech-Deligne comparison and lambda-hat; gerbes and 2-gerbes; string connections; fibre integration; transgression","state":"partial"},{"id":"Layer 4","remaining":"Theta_q in completed K-theory and the integral, modular Witten genus of S4.2","state":"partial"},{"id":"Layer 5","remaining":"Cayley-plane bundles, family vanishing and McTague's kernel theorem away from 6","state":"untouched"},{"id":"Layer 6","remaining":"the S6.1 statement, low-weight positive-Ricci vanishing and the tmf orders for SU(3) and S3","state":"partial"}],"readme_sha":"41d777504a5796a657404aa10eafd1b9e6a4ce09342c24388863284b0479a9d4","roadmap":"StringOrientation","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: StringOrientation

This file documents the status of the StringOrientation roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is finished. Layer 3 has gone furthest. The submersion foundations and prism covers of S3.0 are in place, differential characters have both Cheeger–Simons exact sequences, and diffeological forms exist. Layers 4 and 6 each have one scalar or geometric input: the characteristic series Q and its logarithm, and the Ricci curvature of bi-invariant metrics. The obstruction theory of S1, the bordism of S2 and the Cayley-plane layer S5 have not been started.

### Named results

**The Cheeger–Simons exact sequences** — on a Hausdorff, σ-compact, boundaryless manifold, the flat characters are exactly those of H^k(M;ℝ/ℤ), which embeds, and the curvatures are exactly the forms with integral periods ([`exact_ofSingularCohomology_curvature`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialCharacter/ExactSequence.html#TauCeti.differentialCharacters.exact_ofSingularCohomology_curvature), [`range_curvature`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialCharacter/ExactSequence.html#TauCeti.differentialCharacters.range_curvature)). The characters with zero characteristic class are exactly those of forms, and every integral class occurs ([`exact_ofForm_characteristicClass`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialCharacter/CharacteristicClass.html#TauCeti.differentialCharacters.exact_ofForm_characteristicClass), [`characteristicClass_surjective`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialCharacter/CharacteristicClass.html#TauCeti.differentialCharacters.characteristicClass_surjective)).

**The homotopy formula on a good cover** — on every nonempty finite intersection of a smooth good cover of a C² manifold, possibly with boundary or corners, the cover's homotopy operator satisfies dK + Kd = id on forms of positive degree ([`mextDeriv_homotopyOperator_add_homotopyOperator_mextDeriv`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/SmoothGoodCover/HomotopyOperator.html#TauCeti.SmoothGoodCover.mextDeriv_homotopyOperator_add_homotopyOperator_mextDeriv)). With product and interval covers, this supplies the local exactness S3.1 needs on M×[0,1].

**Exactness of the alternating pullback complex** — for a surjective submersion onto a Hausdorff σ-compact base, the complex of forms on the iterated fibre products Y^[k] is exact in positive degrees ([`exactAt_alternatingCofaceMapComplex_iteratedFiberProductForms`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberProduct/FormComplex.html#TauCeti.exactAt_alternatingCofaceMapComplex_iteratedFiberProductForms)). This is the first step of S3.2's gerbe descent.

**The logarithm of the Witten series** — the x^(2k)-coefficient of log Q(x,q) is 2G₂ₖ(q)/(2k)!, for the Bernoulli-normalised [Eisenstein series](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticFunction/Sigma/Eisenstein.html#TauCeti.eisensteinGSeries) ([`coeff_two_mul_logOf_wittenSeries`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/WittenSeries.html#TauCeti.coeff_two_mul_logOf_wittenSeries)).

**Bi-invariant metrics are Einstein** — a left-invariant metric equal to minus the Killing form at the identity has Ric = ¼g everywhere ([`ricciTensor_eq_of_inner_eq_neg_killingForm`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/LieGroup/Ricci.html#CovariantDerivative.IsLeviCivitaConnection.ricciTensor_eq_of_inner_eq_neg_killingForm)). For an ad-invariant metric, Ric is positive definite exactly when the centre is trivial.

### Notable definitions and infrastructure

- [`differentialCharacters`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialCharacter/Basic.html#TauCeti.differentialCharacters), with [curvature](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialCharacter/Basic.html#TauCeti.differentialCharacters.curvature), [characteristic class](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialCharacter/CharacteristicClass.html#TauCeti.differentialCharacters.characteristicClass) and pullback. Characters are indexed by cycle degree, so degree k here is the roadmap's Ĥ^(k+1). This is the target group for λ̂ and for the classification of gerbes.
- [`IteratedFiberProduct`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberProduct/Iterated/Basic.html#TauCeti.IteratedFiberProduct) Y^[k] of a C^n submersion is [a manifold of dimension k·dim Y − (k−1)·dim M](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberProduct/Iterated/Submersion.html#TauCeti.exists_isManifold_iteratedFiberProduct_isSmoothEmbedding), and its [face maps are surjective submersions](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberProduct/Iterated/Simplicial.html#TauCeti.isSubmersion_face). It is the carrier for bundle gerbes.
- [Plotwise differential forms](https://taucetiproject.org/docs/TauCeti/Geometry/Diffeology/DifferentialForm.html#TauCeti.Diffeology.DifferentialForm) on diffeological spaces have d, wedge product and pullback. Together with the [exponential law](https://taucetiproject.org/docs/TauCeti/Geometry/Diffeology/Functional.html#TauCeti.Diffeology.DSmoothMap.curryEquiv) for mapping spaces, they are what transgression will be built on.

### Roadmap coverage

**Layer 3 is partial.**
- **S3.0** is essentially done: the submersion half, plus prism covers and their homotopy formula. Whether the simplex-product corner models of smooth singular prisms are covered is not established here.
- **S3.1** is partial. The group, curvature, characteristic class, pullback and both exact sequences are done. Still missing: the product, the homotopy formula for characters, the Čech–Deligne comparison and λ̂.
- **S3.2** has only its exact form complex.
- **S3.5** is partial. It has the manifold–diffeology bridge, the functional diffeology and plotwise forms, but not fibre integration or Stokes.
- **S3.3, S3.4 and S3.6** are untouched.

**Layer 4 is partial.** It has S4.1's scalar series Q and log Q, but not Θ_q in K-theory or anything in S4.2.

**Layer 6 is partial.** It has only the bi-invariant Ricci computation of S6.3. The statement of S6.1, S6.2 and the tmf orders are missing.

**Layers 1, 2 and 5 are untouched.** Layer 1 has generic groundwork on lifts through mapping-path fibres, but no milestone: λ is not defined.

## The frontier

- **S3.1 homotopy formula and products.** The prism covers are now available. Next are the formula F₁*h − F₀*h = a(K F*curv h), the graded product of characters, and the Čech–Deligne comparison, which also needs SmoothBundlesConnections B6.1.
- **S3.2 bundle gerbes.** The form complex is exact. Next are gerbes, their 1- and 2-isomorphisms, descent and the classification by Ĥ³.
- **S3.5 fibre integration.** Plotwise forms still need integration over a compact oriented fibre, with the parameter-first orientation, and Stokes. S3.6 transgression waits on this.
- **S4.1 Θ_q.** The scalar side is done. The K-theoretic series and its comparison with Q through the Chern character need TopologicalKTheory T2.3. S4.2 then needs IndexTheory I7.
- **S1.1 the class λ.** This is the entry to Layer 1. The roadmap's statement file says the pins lack BSpin and K(ℤ,4), so it is blocked on GeneralizedCohomology G5.0. The generic lift-and-torsor machinery for S1.3 is already in place ([`classEquiv`](https://taucetiproject.org/docs/TauCeti/Topology/Homotopy/MappingPath/Lift.html#TauCeti.MappingPathFiber.Lift.classEquiv)).
