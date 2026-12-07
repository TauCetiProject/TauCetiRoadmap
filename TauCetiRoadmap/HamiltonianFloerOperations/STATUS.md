<!--tauceti-status:v1 {"roadmap":"HamiltonianFloerOperations","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the spherical support of the three-point Gromov-Witten classes, and confirming the regrading covers every sign identity of 1.3","state":"partial"},{"id":"Layer 2","remaining":"the pair-of-pants index formula, stable domain charts and corner jets","state":"partial"},{"id":"Layer 3","remaining":"sphere trees from iterated bubbling, the full multi-level breaking limit, marked-point collisions and remaining parameter faces","state":"partial"},{"id":"Layer 4","remaining":"assembled pair-of-pants gluing, regular moduli on a closed manifold, the one-dimensional boundary theorem and oriented moduli","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"the counts, their support theorem, m2 and the unit cycle","state":"partial"},{"id":"Layer 7","remaining":"the Morse quantum operation, the comparison family moduli and the comparison homotopy","state":"partial"},{"id":"Layer 8","remaining":"every computation awaits the counted product; for CPn, the oriented line moduli and the transverse evaluation","state":"partial"}],"readme_sha":"4acbe7ed6faf6e0ec5570309c1bfb9cc9cd1e72dbbd5569c18e7aa230642778d","roadmap":"HamiltonianFloerOperations","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: HamiltonianFloerOperations

This file documents the status of the HamiltonianFloerOperations roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is finished. Fredholm theory, local transversality, trajectory gluing and most of the linear theory for gluing pairs of pants hold for a vector-space target. In a closed manifold, compactness gives sphere bubbles and single-level breaking. With no regular moduli on a closed target, no orientations and no counts, the product, multiplicative PSS and the computations are formal algebra and isolated checks. Layer 5 has not begun.

### Named results

- **Gluing a broken Floer trajectory**: two transversally cut out cylinders that meet at an orbit [glue](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Pregluing/Gluing.html#TauCeti.SymplecticForm.exists_eventually_exists_floerOperator_eq_zero_preglue) to Floer cylinders for every long enough neck. Conversely, nearby sequences [are eventually glued](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Pregluing/Surjectivity.html#TauCeti.SymplecticForm.exists_pos_forall_eventually_exists_rightInverse_ae_eq_jet_sub_preglue). Both hold on a vector-space target.
- **Gromov–Floer compactness with sphere bubbles**: in a closed manifold, bounded-energy Floer solutions converge off finitely many points, and every bubble [is a pseudoholomorphic sphere carrying the area of its class](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Compactness/Sphere.html#TauCeti.SmoothTwoForm.IsNondegenerate.exists_ofReal_sphereIntegral_eq_lintegral_eval₂). This holds for every family the product uses.
- **Breaking on a closed manifold**: Floer solutions on long necks in a closed manifold [break off a Floer cylinder between two orbits](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Trajectory/Compactness/Neck.html#TauCeti.SmoothTwoForm.IsNondegenerate.exists_pos_forall_exists_mem_periodicSolutions_subseq_off_translates_Icc_cylindrical). Continuation cylinders [do the same at either end](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Continuation/Compactness/Breaking.html#TauCeti.SmoothTwoForm.IsNondegenerate.exists_pos_forall_exists_mem_periodicSolutions_off_translates_add_continuationHomotopy). Each gives one level, not the full limit.
- **The linearized Floer operator is Fredholm**: along a trajectory between nondegenerate orbits it [is Fredholm](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Sobolev/Parametrix.html#TauCeti.SymplecticForm.isFredholm_floerSobolevOperator) on W^{1,p}. Its index [equals that of a model continuation operator](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Sobolev/ModelData.html#TauCeti.SymplecticForm.index_floerSobolevOperator_eq_loopInterpolation) along an interpolating cylinder. Spectral flow along a path of asymptotic operators [is a Conley–Zehnder difference](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/AsymptoticOperator/ContinuousPath.html#TauCeti.Floer.domainSpectralFlow_I_smul_loopOperator_eq_conleyZehnderIndex_sub).
- **Generic regularity**: for [a residual set of weights](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Transversality/Parametric.html#TauCeti.SymplecticForm.mem_residual_setOf_forall_surjective_fderiv_floerSection_of_contDiff) on finitely many Hamiltonian variations, perturbed cylinders near a reference map are transversally cut out.

### Notable definitions and infrastructure

- **Regular moduli as manifolds**: a regular zero set of the Floer section is [a C¹ manifold whose dimension is the index](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Sobolev/ZeroSet.html#TauCeti.SymplecticForm.isManifold_setOf_floerSection_eq_zero).
- **The pair-of-pants gluing toolkit**: along a pre-glued pair of pants the operator [is Fredholm with additive index](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/PairOfPants/Pregluing/Linearization.html#TauCeti.SymplecticForm.eventually_isFredholm_and_index_floerConformalSobolevOperator_preglueEnd) and has uniformly bounded right inverses. The pre-gluing error is estimated in Lᵖ, and a Newton iteration [produces Floer solutions near an approximate one](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Sobolev/Conformal/Newton.html#TauCeti.SymplecticForm.exists_mem_range_norm_le_ae_floerConformal_add) for a conformal metric. All on a vector-space target.
- **The ring of class-indexed counts**: counts satisfying the Leibniz, unit, exchange and associativity identities form a [cohomology ring](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Cap/Ring.html#TauCeti.Floer.cohomologyGRingOfCounts). Given comparison homotopies, PSS is an [algebra isomorphism](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Cap/MultiplicativePSS.html#TauCeti.Floer.pssAlgEquivOfCounts).

### Roadmap coverage

- **Layer 1** is partial.
  - In place: caps, cap gluing and regraded orientation lines with their Koszul signs. Coverage of every identity of §1.3 is not established.
  - Missing: the spherical support of the Gromov–Witten classes (§1.4).
- **Layer 2** is partial.
  - In place: smooth data on every family, the pair-of-pants operator as Fredholm with additive index under pre-gluing, and the cylinder index reduced to a model.
  - Missing: the index μ₁ + μ₂ − μ₀ − n + 2c₁(A), stable domain charts and corner jets.
- **Layer 3** is partial.
  - In place, for a manifold target: the energy identities, sphere-bubble compactness for every product family, the long-neck faces, and single-level breaking of cylinders and continuation cylinders.
  - Missing: sphere trees, the full multi-level breaking limit, marked-point collisions and the remaining parameter faces.
- **Layer 4** is partial.
  - In place, on a vector space: trajectory gluing, local genericity, orientation transport, and the linear and Newton ingredients of pair-of-pants gluing.
  - Missing: the assembled pair-of-pants gluing, regular moduli on a manifold, the one-dimensional boundary theorem and oriented moduli.
- **Layer 5** is untouched.
- **Layers 6 and 7** are partial: formal algebra only, with no counts, Morse quantum operation or comparison homotopy.
- **Layer 8** is partial.
  - In place: coefficient checks and bubble-free compactness on aspherical targets. For ℂPⁿ, H¹ [vanishes](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Instances/ComplexProjectiveSpace/Line/Tangent.html#TauCeti.ComplexProjectiveSpace.isZero_cechCohomology_one_nodalSectionSheaf_pullback_tangentSpace_of_normalizationClass_eq) on genus-zero stable maps in the line class.
  - Missing: a computed product.

## The frontier

- **Index formulas**: compute the model continuation index as a Conley–Zehnder difference via the spectral-flow identity, then prove the pair-of-pants index of §2.4.
- **Assembling pair-of-pants gluing**: combine the right inverses, error estimate and Newton step into a gluing theorem, then the one-dimensional boundary theorem and oriented moduli.
- **From a vector space to a closed manifold**: gluing, genericity and regular zero sets hold only for a linear target. The linearized operator in a Darboux chart is a first step toward a closed X.
- **Full Gromov–Floer compactness**: a multi-level breaking limit, sphere trees from iterated bubbling, and the remaining faces of §3.4.
- **The line count on ℂPⁿ**: what remains is the moduli space as a compact oriented manifold and the transverse evaluation. These rest on GromovWittenTheory §3.1 and ImplicitAtlases §5.6.
