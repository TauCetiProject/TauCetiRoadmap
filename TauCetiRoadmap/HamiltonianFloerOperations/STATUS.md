<!--tauceti-status:v1 {"roadmap":"HamiltonianFloerOperations","to_sha":"7b3ce440d4b5527d402e3419c7119c83820ceca3","ts":"2026-12-03T17:31:30Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the spherical support of the three-point Gromov-Witten classes, and confirming the regrading covers every sign identity of 1.3","state":"partial"},{"id":"Layer 2","remaining":"the pair-of-pants index formula, stable domain charts and corner jets","state":"partial"},{"id":"Layer 3","remaining":"sphere trees from iterated bubbling, breaking on a manifold target, and parameter faces","state":"partial"},{"id":"Layer 4","remaining":"regular moduli on a closed manifold, pair-of-pants gluing, the one-dimensional boundary theorem and oriented moduli","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"the counts, their support theorem, m2 and the unit cycle","state":"partial"},{"id":"Layer 7","remaining":"the Morse quantum operation, the comparison family moduli and the comparison homotopy","state":"partial"},{"id":"Layer 8","remaining":"every computation awaits the counted product","state":"partial"}],"readme_sha":"4acbe7ed6faf6e0ec5570309c1bfb9cc9cd1e72dbbd5569c18e7aa230642778d","roadmap":"HamiltonianFloerOperations","to_sha":"7b3ce440d4b5527d402e3419c7119c83820ceca3"}-->
# Status: HamiltonianFloerOperations

This file documents the status of the HamiltonianFloerOperations roadmap up until `7b3ce44` (2026-12-03T17:31:30Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The analytic core of the classical branch has its main theorems in a model form: Fredholm theory, local transversality and gluing of once-broken trajectories hold for a vector-space target, and compactness with bubbles holds in a closed manifold. No layer is finished. There are no regular moduli spaces on a closed target, no oriented moduli and no counts, so the product, multiplicative PSS and the computations exist only as formal algebra and coefficient checks. Layer 5 has not begun.

### Named results

- **Gluing a broken Floer trajectory**: two transversally cut out cylinders meeting at an orbit [glue](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Pregluing/Gluing.html#TauCeti.SymplecticForm.exists_eventually_exists_floerOperator_eq_zero_preglue) to Floer cylinders for every long neck. Conversely, every sequence converging to the broken trajectory [is eventually glued](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Pregluing/Surjectivity.html#TauCeti.SymplecticForm.exists_pos_forall_eventually_exists_rightInverse_ae_eq_jet_sub_preglue). Both are proved for a vector-space target.
- **Gromov–Floer compactness with bubbles in a closed manifold**: bounded-energy Floer cylinders converge off finitely many points, and [each bubbling point carries a holomorphic plane](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Trajectory/Compactness/Bubble.html#TauCeti.SmoothTwoForm.IsNondegenerate.exists_pos_forall_exists_rescale_lintegral_eval₂_le_subseq_off_finset_translates_cylindrical). The same holds for pairs of pants, PSS planes and each family the product uses.
- **Floer–Gromov compactness up to breaking**: in a linear target, trajectories between nondegenerate orbits [converge to a broken trajectory](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Trajectory/Convergence.html#TauCeti.SymplecticForm.exists_subseq_forall_tendstoLocallyUniformly_comp_add_of_floer), and the energies of its levels add up to the action difference.
- **Generic regularity**: for [a residual set of weights](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Transversality/Parametric.html#TauCeti.SymplecticForm.mem_residual_setOf_forall_surjective_fderiv_floerSection_of_contDiff) on finitely many Hamiltonian variations, every perturbed cylinder near a reference map is cut out transversally. This is a local form of the Sard–Smale argument.
- **The linearized Floer operator is Fredholm**: along a trajectory between nondegenerate orbits it is [Fredholm](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Sobolev/Parametrix.html#TauCeti.SymplecticForm.isFredholm_floerSobolevOperator), now on W^{1,p} for every compatible J. The index is a [Conley–Zehnder difference](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/AsymptoticOperator/SpectralFlow.html#TauCeti.Floer.index_familyDomainTrajectoryOperator_sub_smul_eq_conleyZehnderIndex_sub) only for weighted trivial cylinders and for time-independent Hamiltonians.

### Notable definitions and infrastructure

- **Regular moduli as manifolds**: a regular zero set of the Floer section is [a C¹ manifold whose dimension is the index](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Sobolev/ZeroSet.html#TauCeti.SymplecticForm.isManifold_setOf_floerSection_eq_zero), and its rigid points are isolated.
- **Orientation transport**: orientation transport on determinant lines [depends only on the endpoints](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Sobolev/Orientation.html#TauCeti.SymplecticForm.detLineOrientationTransport_floerSobolevOperator_congr) for the cylinder, the sphere, PSS planes and every pair-of-pants family.
- **The ring of class-indexed counts**: given counts that satisfy the Leibniz, unit, exchange and associativity identities, they form a [cohomology ring](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Cap/Ring.html#TauCeti.Floer.cohomologyGRingOfCounts). Given the comparison homotopies, PSS is then an [algebra isomorphism](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Cap/MultiplicativePSS.html#TauCeti.Floer.pssAlgEquivOfCounts).

### Roadmap coverage

**Layer 1** is partial.
- In place: caps, both periods and cap gluing on actual targets.
- Also in place: the regrading of orientation lines with the [Koszul signs of the cap pairing](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Cap/OrientationLine/Regrade.html#TauCeti.Floer.capPairing_evaluation_regrade). It is not established that every identity of §1.3 is covered.
- Missing: the spherical support of the Gromov–Witten classes (§1.4).

**Layer 2** is partial.
- In place: all families carry smooth data. The pair-of-pants operator is [Fredholm once its ends carry parametrix pieces](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/PairOfPants/Sobolev/Fredholm.html#TauCeti.SymplecticForm.isFredholm_floerConformalSobolevOperator_of_endParametrix).
- Missing: the index μ₁ + μ₂ − μ₀ − n + 2c₁(A), stable domain charts and corner jets.

**Layer 3** is partial.
- In place: energy identities and bubbling compactness on a closed manifold.
- Missing: sphere trees from iterated bubbling, breaking on a manifold, and parameter faces.

**Layer 4** is partial.
- In place: gluing of once-broken cylinders, local genericity and orientation transport, all on a vector space. Also, [dimension counts that exclude sphere bubbles](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/SphereTree.html#TauCeti.Floer.sphereTreeDimension_sub_one_neg_of_le_two), proved when no simple sphere has negative Chern number.
- Missing: regular moduli on a manifold, gluing of pairs of pants, the one-dimensional boundary theorem and oriented moduli.

**Layer 5** is untouched.

**Layers 6 and 7** are partial: the formal algebra is in place, but there are no counts, no Morse quantum operation and no comparison homotopy.

**Layer 8** is partial: there are coefficient checks for ℂPⁿ, S² × S² and small Morse Hamiltonians, but no computed product.

## The frontier

- **Index formulas**: a Conley–Zehnder difference for a general Floer cylinder, then the pair-of-pants index of §2.4. The cases of trivial cylinders and time-independent Hamiltonians are done.
- **From a vector space to a closed manifold**: gluing, genericity and the manifold structure of regular zero sets are proved only for a linear target. They need to be moved onto a closed X before regular moduli spaces exist.
- **Full Gromov–Floer compactness**: what remains is iterated bubbling into sphere trees, breaking of pairs of pants on a manifold, and the parameter faces of the families.
- **Gluing for pairs of pants and orientations**: pre-glued pairs of pants are [onto for long necks](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/PairOfPants/Pregluing/Surjective.html#TauCeti.SymplecticForm.eventually_surjective_floerConformalSobolevOperator_preglueEnd). The nonlinear gluing, the one-dimensional boundary theorem and oriented moduli remain.
- **The spherical support of Gromov–Witten classes**: the last named piece of Layer 1, which depends on GromovWittenTheory §7.2.
