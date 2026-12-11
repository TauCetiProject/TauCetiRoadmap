<!--tauceti-status:v1 {"roadmap":"StringOrientation","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1","ts":"2026-12-10T22:04:01Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the class lambda on BSpin, BString and String(n), and the existence and H3-torsor theorem for String lifts","state":"untouched"},{"id":"Layer 2","remaining":"the MString comparison, geometric String bordism and the third stable stem","state":"untouched"},{"id":"Layer 3","remaining":"S3.1 products, Cech-Deligne comparison and lambda-hat; gerbes and 2-gerbes; string connections; fibre integration and Stokes; transgression","state":"partial"},{"id":"Layer 4","remaining":"Theta_q in completed K-theory and the integral, modular Witten genus of S4.2","state":"partial"},{"id":"Layer 5","remaining":"Cayley-plane bundles, family vanishing and McTague's kernel theorem away from 6","state":"untouched"},{"id":"Layer 6","remaining":"the S6.1 statement, low-weight positive-Ricci vanishing and the tmf orders for SU(3) and S3","state":"partial"}],"readme_sha":"41d777504a5796a657404aa10eafd1b9e6a4ce09342c24388863284b0479a9d4","roadmap":"StringOrientation","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1"}-->
# Status: StringOrientation

This file documents the status of the StringOrientation roadmap up until `fd6b18a` (2026-12-10T22:04:01Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is finished. Layer 3 has gone furthest: S3.0 is essentially in place, and S3.1's differential characters have both Cheeger–Simons exact sequences and the homotopy formula. Its diffeological bridge now identifies manifold forms with plotwise forms. Layers 4 and 6 each have one scalar or geometric input. Layers 1, 2 and 5 have not begun.

### Named results

**The homotopy formula for differential characters** — for a smooth homotopy F from f to g, g\*h − f\*h is the character obtained by integrating K F\*curv(h). In particular, homotopic maps [agree on flat characters](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialCharacter/Homotopy.html#TauCeti.differentialCharacters.pullback_eq_of_curvature_eq_zero) ([`pullback_sub_pullback`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialCharacter/Homotopy.html#TauCeti.differentialCharacters.pullback_sub_pullback)). Homotopies are taken as smooth maps ℝ×M → N.

**The Cheeger–Simons exact sequences** — on a Hausdorff, σ-compact, boundaryless manifold, H^k(M;ℝ/ℤ) embeds as the flat characters, the curvatures are exactly the forms with integral periods, and every integral class is a characteristic class ([`exact_ofSingularCohomology_curvature`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialCharacter/ExactSequence.html#TauCeti.differentialCharacters.exact_ofSingularCohomology_curvature), [`exact_ofForm_characteristicClass`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialCharacter/CharacteristicClass.html#TauCeti.differentialCharacters.exact_ofForm_characteristicClass)).

**Exactness of the alternating pullback complex** — for a surjective submersion onto a Hausdorff σ-compact base, forms on the iterated fibre products Y^[k] form a complex that is exact in positive degrees. This is the first step of gerbe descent ([`exactAt_alternatingCofaceMapComplex_iteratedFiberProductForms`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberProduct/FormComplex.html#TauCeti.exactAt_alternatingCofaceMapComplex_iteratedFiberProductForms)).

**The logarithm of the Witten series** — the x^(2k)-coefficient of log Q(x,q) is 2G₂ₖ(q)/(2k)! ([`coeff_two_mul_logOf_wittenSeries`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/WittenSeries.html#TauCeti.coeff_two_mul_logOf_wittenSeries)).

**Bi-invariant metrics are Einstein** — a left-invariant metric equal to minus the Killing form has Ric = ¼g ([`ricciTensor_eq_of_inner_eq_neg_killingForm`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/LieGroup/Ricci.html#CovariantDerivative.IsLeviCivitaConnection.ricciTensor_eq_of_inner_eq_neg_killingForm)).

### Notable definitions and infrastructure

- [`differentialCharacters`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialCharacter/Basic.html#TauCeti.differentialCharacters) carry curvature, characteristic class and pullback. They are indexed by cycle degree, so degree k here is the roadmap's Ĥ^(k+1). This is the target group for λ̂ and for the classification of gerbes.
- The [iterated fibre product](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberProduct/Iterated/Basic.html#TauCeti.IteratedFiberProduct) Y^[k] of a submersion is a manifold of the expected dimension, and its [face maps are surjective submersions](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FiberProduct/Iterated/Simplicial.html#TauCeti.isSubmersion_face). It is the carrier for bundle gerbes.
- [Plotwise differential forms](https://taucetiproject.org/docs/TauCeti/Geometry/Diffeology/DifferentialForm.html#TauCeti.Diffeology.DifferentialForm) on diffeological spaces have d, wedge product and pullback. On manifolds they [agree with smooth forms](https://taucetiproject.org/docs/TauCeti/Geometry/Diffeology/DifferentialForm/Manifold.html#TauCeti.Diffeology.DifferentialForm.smoothFormEquiv), and the category of diffeological spaces is [Cartesian closed](https://taucetiproject.org/docs/TauCeti/Geometry/Diffeology/Category.html#TauCeti.DiffCat.instMonoidalClosed). This is the setting in which mapping spaces and transgression will live.

### Roadmap coverage

**Layer 3 is partial.**
- **S3.0** is essentially done: the submersion half, together with prism covers and their homotopy formula dK + Kd = id. Whether the simplex-product corner models are covered is not established here.
- **S3.1** has the group, curvature, characteristic class, pullback, both exact sequences and the homotopy formula. It still lacks the product, the Čech–Deligne comparison and λ̂.
- **S3.2** has only its exact form complex.
- **S3.5** has the manifold–diffeology bridge, functional diffeologies, Cartesian closedness and plotwise forms matching smooth forms. It lacks fibre integration and Stokes.
- **S3.3, S3.4 and S3.6** are untouched.

**Layers 4 and 6 are partial.** Layer 4 has S4.1's scalar Q and log Q, but not Θ_q in K-theory or anything in S4.2. Layer 6 has only S6.3's bi-invariant Ricci computation.

**Layers 1, 2 and 5 are untouched.** Layer 1 has generic lifting and torsor machinery through mapping-path fibres, but λ is not defined.

## The frontier

- **S3.1 products and the Čech–Deligne comparison.** The homotopy formula is done. Still needed are the graded product Ĥʳ×Ĥˢ→Ĥ^(r+s) and the comparison with Deligne cohomology, which also needs SmoothBundlesConnections B6.1.
- **S3.2 bundle gerbes.** The form complex is exact. Next come gerbes, their 1- and 2-isomorphisms, descent, and the classification by Ĥ³.
- **S3.5 fibre integration.** Plotwise forms need integration over a compact oriented fibre, using the parameter-first orientation, together with Stokes. S3.6 transgression waits on this.
- **S4.1 Θ_q.** The K-theoretic series and its Chern-character comparison with Q need TopologicalKTheory T2.3. S4.2 then needs IndexTheory I7.
- **S1.1 the class λ.** This is the entry to Layer 1, and λ̂ in S3.1 also depends on it. According to the roadmap's statement file it is blocked on GeneralizedCohomology G5.0, because BSpin and K(ℤ,4) are missing.
