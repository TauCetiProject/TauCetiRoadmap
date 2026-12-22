<!--tauceti-status:v1 {"roadmap":"StringOrientation","to_sha":"1bdd5e16ef6a897e8ad9b7de873fcd610f6d9515","ts":"2026-12-22T04:43:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the stable classifier BSpin and the class lambda, BString and String(n), and the existence and H3-torsor theorem for String lifts","state":"untouched"},{"id":"Layer 2","remaining":"the MString comparison, geometric String bordism and the third stable stem","state":"untouched"},{"id":"Layer 3","remaining":"S3.1 products, Cech-Deligne comparison and lambda-hat; gerbes and 2-gerbes; string connections; fibre integration and Stokes; transgression","state":"partial"},{"id":"Layer 4","remaining":"a pre-lambda structure and Chern character on topological K-theory for Theta_q, and the integral, modular Witten genus of S4.2","state":"partial"},{"id":"Layer 5","remaining":"Cayley-plane bundles, family vanishing and McTague's kernel theorem away from 6","state":"untouched"},{"id":"Layer 6","remaining":"the S6.1 statement, low-weight positive-Ricci vanishing and the tmf orders for SU(3) and S3","state":"partial"}],"readme_sha":"f01b3eb9046f332aea48d42f84f608ec4cfeb97f94afa58a137335b2c4b7dcbb","roadmap":"StringOrientation","to_sha":"1bdd5e16ef6a897e8ad9b7de873fcd610f6d9515"}-->
# Status: StringOrientation

This file documents the status of the StringOrientation roadmap up until `1bdd5e1` (2026-12-22T04:43:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is finished. Layer 3 has gone furthest: S3.0 is essentially in place, and S3.1's differential characters have both Cheeger–Simons exact sequences and the homotopy formula. Layer 4 now has both halves of S4.1 at the level of formal series and λ-rings, but not in topological K-theory. Layer 6 has one geometric input. Layers 1, 2 and 5 have not begun.

### Named results

**The homotopy formula for differential characters** — for a smooth homotopy F from f to g, g\*h − f\*h is the character obtained by integrating K F\*curv(h), so homotopic maps [agree on flat characters](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialCharacter/Homotopy.html#TauCeti.differentialCharacters.pullback_eq_of_curvature_eq_zero) ([`pullback_sub_pullback`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialCharacter/Homotopy.html#TauCeti.differentialCharacters.pullback_sub_pullback)).

**The Cheeger–Simons exact sequences** — on a Hausdorff, σ-compact, boundaryless manifold, H^k(M;ℝ/ℤ) embeds as the flat characters, the curvatures are exactly the forms with integral periods, and every integral class is a characteristic class ([`exact_ofSingularCohomology_curvature`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialCharacter/ExactSequence.html#TauCeti.differentialCharacters.exact_ofSingularCohomology_curvature), [`exact_ofForm_characteristicClass`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialCharacter/CharacteristicClass.html#TauCeti.differentialCharacters.exact_ofForm_characteristicClass)).

**Exactness of the alternating pullback complex** — for a surjective submersion onto a Hausdorff σ-compact base, forms on the iterated fibre products Y^[k] form a complex exact in positive degrees, the first step of gerbe descent ([`exactAt_alternatingCofaceMapComplex_iteratedFiberProductForms`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberProduct/FormComplex.html#TauCeti.exactAt_alternatingCofaceMapComplex_iteratedFiberProductForms)).

**The logarithm of the Witten series** — the x^(2k)-coefficient of log Q(x,q) is 2G₂ₖ(q)/(2k)! ([`coeff_two_mul_logOf_wittenSeries`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/WittenSeries.html#TauCeti.coeff_two_mul_logOf_wittenSeries)).

**The Chern character of Θ_q(L ⊕ L̄ − 2)** — in a pre-λ ring where 1, l and m are line elements, any ring map to A⟦x⟧ sending l to eˣ and m to e⁻ˣ carries Θ_q(l + m − 2) to the q-product part of Q ([`map_wittenTheta_add_sub_two_eq_wittenQProduct`](https://taucetiproject.org/docs/TauCeti/RingTheory/LambdaRing/WittenTheta.html#TauCeti.PreLambdaStructure.map_wittenTheta_add_sub_two_eq_wittenQProduct)).

### Notable definitions and infrastructure

- [`differentialCharacters`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialCharacter/Basic.html#TauCeti.differentialCharacters) carry curvature, characteristic class and pullback. They are indexed by cycle degree, so degree k here is the roadmap's Ĥ^(k+1). This is the target group for λ̂ and for the classification of gerbes.
- The [series Θ_q](https://taucetiproject.org/docs/TauCeti/RingTheory/LambdaRing/WittenTheta.html#TauCeti.PreLambdaStructure.wittenTheta) is built from the [symmetric-power series](https://taucetiproject.org/docs/TauCeti/RingTheory/LambdaRing/SymmetricPower.html#TauCeti.PreLambdaStructure.symSeries) σ_t = λ_(−t)⁻¹ of any pre-λ structure, with the sum law, coefficientwise convergence and naturality. Once topological K-theory carries a pre-λ structure, these give S4.1's Θ_q there.
- [Plotwise differential forms](https://taucetiproject.org/docs/TauCeti/Geometry/Diffeology/DifferentialForm.html#TauCeti.Diffeology.DifferentialForm) on diffeological spaces [agree with smooth forms on manifolds](https://taucetiproject.org/docs/TauCeti/Geometry/Diffeology/DifferentialForm/Manifold.html#TauCeti.Diffeology.DifferentialForm.smoothFormEquiv), and diffeological spaces form a [Cartesian closed category](https://taucetiproject.org/docs/TauCeti/Geometry/Diffeology/Category.html#TauCeti.DiffCat.instMonoidalClosed). This is where mapping spaces and transgression will live.

### Roadmap coverage

**Layer 3 is partial.** S3.0 is essentially done, with submersion fibre products, prism covers and dK + Kd = id; whether the simplex-product corner models are covered is not established here. S3.1 has the group, curvature, characteristic class, pullback, both exact sequences and the homotopy formula, but no product, Čech–Deligne comparison or λ̂. S3.2 has only its exact form complex. S3.5 has the manifold–diffeology bridge and plotwise forms, but no fibre integration or Stokes. S3.3, S3.4 and S3.6 are untouched.

**Layers 4 and 6 are partial.** Layer 4 has S4.1's scalar Q with log Q, and Θ_q with its Chern-character identity for pre-λ rings; Θ_q in completed K-theory and all of S4.2 are missing. Layer 6 has only S6.3's [Ric = ¼g for bi-invariant metrics](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/LieGroup/Ricci.html#CovariantDerivative.IsLeviCivitaConnection.ricciTensor_eq_of_inner_eq_neg_killingForm).

**Layers 1, 2 and 5 are untouched.** Layer 1 has generic lifting and torsor machinery through mapping-path fibres, but λ is not defined.

## The frontier

- **S4.1 Θ_q in K-theory.** The λ-ring construction and the Chern-character identity are done. What remains is a pre-λ structure on topological K-theory (TopologicalKTheory T2.3) and a Chern character that sends line bundles to eˣ, so that the abstract statements apply. S4.2 then needs IndexTheory I7.
- **S3.1 products and the Čech–Deligne comparison.** The graded product Ĥʳ×Ĥˢ→Ĥ^(r+s) and the comparison with Deligne cohomology remain, the latter also needing SmoothBundlesConnections B6.1.
- **S3.2 bundle gerbes.** Gerbes over a surjective submersion, their 1- and 2-isomorphisms, descent and the classification by Ĥ³ remain.
- **S3.5 fibre integration.** Plotwise forms need integration over a compact oriented fibre, with the parameter-first orientation, and Stokes. S3.6 transgression waits on this.
- **S1.1 the class λ.** The roadmap's statement file lists K(ℤ,4) as missing, but the tree now has [a K(A, n+2) for every abelian group A](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/EilenbergMacLane/Existence.html#TauCeti.exists_isEilenbergMacLaneSpace). The stable Spin classifier BSpin and the stable p₁ of GeneralizedCohomology G5.0 were not found, and remain the blocker.
