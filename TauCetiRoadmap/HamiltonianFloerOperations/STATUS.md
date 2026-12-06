<!--tauceti-status:v1 {"roadmap":"HamiltonianFloerOperations","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4","ts":"2026-12-06T04:36:03Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the spherical support of the three-point Gromov-Witten classes, and confirming the regrading covers every sign identity of 1.3","state":"partial"},{"id":"Layer 2","remaining":"the pair-of-pants index formula, stable domain charts and corner jets","state":"partial"},{"id":"Layer 3","remaining":"sphere trees from iterated bubbling, multi-level breaking on a manifold target, marked-point collisions and remaining parameter faces","state":"partial"},{"id":"Layer 4","remaining":"regular moduli on a closed manifold, pair-of-pants gluing, the one-dimensional boundary theorem and oriented moduli","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"the counts, their support theorem, m2 and the unit cycle","state":"partial"},{"id":"Layer 7","remaining":"the Morse quantum operation, the comparison family moduli and the comparison homotopy","state":"partial"},{"id":"Layer 8","remaining":"every computation awaits the counted product; for CPn, the oriented line moduli and the transverse evaluation","state":"partial"}],"readme_sha":"4acbe7ed6faf6e0ec5570309c1bfb9cc9cd1e72dbbd5569c18e7aa230642778d","roadmap":"HamiltonianFloerOperations","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4"}-->
# Status: HamiltonianFloerOperations

This file documents the status of the HamiltonianFloerOperations roadmap up until `c84fe6f` (2026-12-06T04:36:03Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The classical branch has its analytic core in model form. Fredholm theory, local transversality and once-broken gluing hold for a vector-space target, and compactness with sphere bubbles holds in a closed manifold. No layer is finished. Without regular moduli on a closed target, orientations or counts, the product, multiplicative PSS and the computations are only formal algebra and isolated checks. Layer 5 has not begun.

### Named results

- **Gluing a broken Floer trajectory**: two transversally cut out cylinders meeting at an orbit [glue](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Pregluing/Gluing.html#TauCeti.SymplecticForm.exists_eventually_exists_floerOperator_eq_zero_preglue) to Floer cylinders for every long neck. Conversely, sequences converging to the broken trajectory [are eventually glued](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Pregluing/Surjectivity.html#TauCeti.SymplecticForm.exists_pos_forall_eventually_exists_rightInverse_ae_eq_jet_sub_preglue). Both are proved for a vector-space target.
- **Gromov–Floer compactness with sphere bubbles**: in a closed manifold, bounded-energy Floer solutions converge off finitely many points, and every bubble [is a pseudoholomorphic sphere carrying the area of its class](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Compactness/Sphere.html#TauCeti.SmoothTwoForm.IsNondegenerate.exists_ofReal_sphereIntegral_eq_lintegral_eval₂). This holds for every family the product uses.
- **Compactness without bubbling on weakly exact targets**: there, [families of Floer pairs of pants converge outright](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/PairOfPants/Compactness/WeaklyExact.html#TauCeti.SmoothTwoForm.IsNondegenerate.exists_tendstoLocallyUniformlyOn_comp_subseq_of_recentered_of_isWeaklyExact). The same holds for every product family, which is what §8.1 needs.
- **Generic regularity**: for [a residual set of weights](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Transversality/Parametric.html#TauCeti.SymplecticForm.mem_residual_setOf_forall_surjective_fderiv_floerSection_of_contDiff) on finitely many Hamiltonian variations, every perturbed cylinder near a reference map is cut out transversally.
- **The linearized Floer operator is Fredholm**: along a trajectory between nondegenerate orbits it is [Fredholm](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Sobolev/Parametrix.html#TauCeti.SymplecticForm.isFredholm_floerSobolevOperator) on W^{1,p}. The spectral flow along any continuous path of asymptotic operators [is a Conley–Zehnder difference](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/AsymptoticOperator/ContinuousPath.html#TauCeti.Floer.domainSpectralFlow_I_smul_loopOperator_eq_conleyZehnderIndex_sub). The index itself is identified only for weighted trivial cylinders and for time-independent Hamiltonians.

### Notable definitions and infrastructure

- **Regular moduli as manifolds**: a regular zero set of the Floer section is [a C¹ manifold whose dimension is the index](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Sobolev/ZeroSet.html#TauCeti.SymplecticForm.isManifold_setOf_floerSection_eq_zero).
- **Linear gluing into ends**: index additivity [under gluing on the strip](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Strip/Glued/Index.html#TauCeti.StripSobolev.exists_forall_ge_isFredholm_and_index_jetOperator_gluedCoeff_eq), and right inverses for [a cylinder operator glued into the end of a domain](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Conformal/BandChart/Gluing.html#TauCeti.ConformalBandChart.exists_forall_ge_exists_rightInverse_jetOperator_endGluing).
- **The ring of class-indexed counts**: counts satisfying the Leibniz, unit, exchange and associativity identities form a [cohomology ring](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Cap/Ring.html#TauCeti.Floer.cohomologyGRingOfCounts). Given the comparison homotopies, PSS is then an [algebra isomorphism](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Cap/MultiplicativePSS.html#TauCeti.Floer.pssAlgEquivOfCounts).

### Roadmap coverage

- **Layer 1** is partial.
  - In place: caps, periods, and cap gluing along pairs of pants and four-holed spheres.
  - In place: the regraded orientation lines and evaluations with their Koszul signs. It is not established that every identity of §1.3 is covered.
  - Missing: the spherical support of the Gromov–Witten classes (§1.4).
- **Layer 2** is partial.
  - In place: smooth data on every family, and a pair-of-pants operator that is Fredholm once its ends carry parametrix pieces.
  - Missing: the index μ₁ + μ₂ − μ₀ − n + 2c₁(A), stable domain charts and corner jets.
- **Layer 3** is partial.
  - In place: the energy identities, compactness with sphere bubbles on a closed manifold, and the long-neck faces of the continuation, capping and comparison families.
  - Missing: sphere trees from iterated bubbling, multi-level breaking on a manifold target, marked-point collisions and the remaining parameter faces.
- **Layer 4** is partial.
  - In place: gluing, local genericity and orientation transport, all on a vector space.
  - Missing: regular moduli on a manifold, pair-of-pants gluing, the one-dimensional boundary theorem and oriented moduli.
- **Layer 5** is untouched.
- **Layers 6 and 7** are partial: the formal algebra is in place, but there are no counts, no Morse quantum operation and no comparison homotopy.
- **Layer 8** is partial.
  - In place: coefficient checks, bubble-free compactness on aspherical targets, and for ℂPⁿ the [vanishing of H¹](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Instances/ComplexProjectiveSpace/Line/Tangent.html#TauCeti.ComplexProjectiveSpace.isZero_cechCohomology_one_nodalSectionSheaf_pullback_tangentSpace_of_normalizationClass_eq) on genus-zero stable maps in the line class.
  - Missing: a computed product.

## The frontier

- **Index formulas**: the index of a general Floer cylinder as a Conley–Zehnder difference, then the pair-of-pants index of §2.4. The spectral-flow identity and index additivity under gluing are available.
- **From a vector space to a closed manifold**: gluing, genericity and the manifold structure of regular zero sets hold only for a linear target. They must move onto a closed X before regular moduli spaces exist.
- **Full Gromov–Floer compactness**: iterated bubbling into sphere trees, breaking of cylinders and pairs of pants on a manifold, and the remaining faces of §3.4.
- **Gluing for pairs of pants, and orientations**: the linear gluing is in place. The nonlinear gluing, the one-dimensional boundary theorem and oriented moduli remain.
- **The line count on ℂPⁿ**: the regularity of lines is now available. What remains is the moduli space as a compact oriented manifold and the transverse evaluation. These rest on GromovWittenTheory §3.1 and ImplicitAtlases §5.6.
