<!--tauceti-status:v1 {"roadmap":"CalibratedGeometry","to_sha":"51781f97055ac92adb859626970950eefba37125","ts":"2026-12-13T05:56:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the smooth structure of the oriented Grassmannian (1.4): atlas, dimension, covering of the Grassmannian, comparison with finite carriers","state":"partial"},{"id":"Layer 2","remaining":"parallel forms in 2.1; integral smooth chains with mass and smoothing (2.3); ordered fundamental chains (2.4)","state":"partial"},{"id":"Layer 3","remaining":"the bounding-chain and integral-homology forms of 3.1; variations and stability (3.2); products (3.3)","state":"partial"},{"id":"Layer 4","remaining":"4.3 on complex manifolds: IsKahlerMetric, calibrated submanifolds as complex submanifolds, stability","state":"partial"},{"id":"Layer 5","remaining":"the oriented Lagrangian Grassmannian (5.2); in 5.3 the phase, phase class, Maslov comparison, H = J grad θ and the SU(n)-reduction","state":"partial"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"986fd96e8ed406909d40891eea267126ea029d65757c0420ed46be492633457b","roadmap":"CalibratedGeometry","to_sha":"51781f97055ac92adb859626970950eefba37125"}-->
# Status: CalibratedGeometry

This file documents the status of the CalibratedGeometry roadmap up until `51781f9` (2026-12-13T05:56:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The fundamental theorem of calibrations is proved for immersions with equal real periods, and it applies to both classical families of calibrations. The special Lagrangian forms now come with their equations on manifolds. Layer 1 lacks only the smooth structure of the oriented Grassmannian. Four things have not begun: the chain-level form of the fundamental theorem, stability, the phase and Maslov theory of Lagrangians, and McLean's deformation theory.

### Named results

- **The fundamental theorem of calibrations**: an immersion calibrated by a smooth calibration has volume at most that of any compact oriented competitor with the same integrals of every smooth closed form of its degree. Equality holds exactly when the competitor is calibrated too ([`TauCeti.immersionVolume_le_of_isCalibratedImmersion`](https://taucetiproject.org/docs/TauCeti/Geometry/Calibrated/FundamentalTheorem.html#TauCeti.immersionVolume_le_of_isCalibratedImmersion), [`TauCeti.immersionVolume_eq_iff_isCalibratedImmersion`](https://taucetiproject.org/docs/TauCeti/Geometry/Calibrated/FundamentalTheorem.html#TauCeti.immersionVolume_eq_iff_isCalibratedImmersion)).
- **The Wirtinger inequality**: for an orthogonal complex structure, ω^r/r! has comass at most one. The frames it calibrates are exactly the positively oriented orthonormal frames of complex r-planes ([`TauCeti.AlmostComplexStructure.norm_kahlerPowerForm_le`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/HodgeStar/Kahler/Power.html#TauCeti.AlmostComplexStructure.norm_kahlerPowerForm_le), [`TauCeti.AlmostComplexStructure.isCalibratedFrame_kahlerPowerForm_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/HodgeStar/Kahler/Power.html#TauCeti.AlmostComplexStructure.isCalibratedFrame_kahlerPowerForm_iff)).
- **Pseudoholomorphic immersions minimize volume**: suppose an almost complex manifold has a closed Kähler two-form. Then a pseudoholomorphic immersion, with its complex orientation, has volume at most that of any compact oriented competitor with the same integrals of closed forms ([`TauCeti.SmoothAlmostComplexStructure.immersionVolume_le_of_isPseudoholomorphic`](https://taucetiproject.org/docs/TauCeti/Geometry/Calibrated/Kahler.html#TauCeti.SmoothAlmostComplexStructure.immersionVolume_le_of_isPseudoholomorphic)).
- **Special Lagrangian calibrations and their equations**: take a metric-preserving almost complex structure and a normalized holomorphic volume form Ω. Then Re(e^(−iθ)Ω) is a calibration for every phase θ. An immersion is calibrated by it exactly when it is Lagrangian, Im(e^(−iθ)Ω) vanishes on it and the real part is positive ([`TauCeti.isCalibration_specialLagrangianForm`](https://taucetiproject.org/docs/TauCeti/Geometry/Calibrated/HolomorphicVolume.html#TauCeti.isCalibration_specialLagrangianForm), [`TauCeti.isCalibratedImmersion_specialLagrangianForm_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Calibrated/HolomorphicVolume.html#TauCeti.isCalibratedImmersion_specialLagrangianForm_iff)).
- **The special Lagrangian equation for gradient graphs**: the graph of ∇u is calibrated by the phase-θ form exactly when e^(−iθ)det(1 + iD²u) is real and positive. For a symmetric matrix, this is the phase-lift equation Σ arctan λⱼ = θ mod 2π ([`TauCeti.standardSpecialLagrangianForm_fderiv_gradientGraph_eq_norm_ιMulti_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Calibrated/GradientGraph.html#TauCeti.standardSpecialLagrangianForm_fderiv_gradientGraph_eq_norm_ιMulti_iff)).

### Notable definitions and infrastructure

- **Smooth calibrations and calibrated immersions**: a smooth calibration is a closed form of pointwise comass at most one. A calibrated immersion is an oriented immersion on which the form restricts to the volume form ([`TauCeti.IsCalibration`](https://taucetiproject.org/docs/TauCeti/Geometry/Calibrated/Basic.html#TauCeti.IsCalibration), [`TauCeti.IsCalibratedImmersion`](https://taucetiproject.org/docs/TauCeti/Geometry/Calibrated/Immersion.html#TauCeti.IsCalibratedImmersion)).
- **Normalized holomorphic volume forms**: closed forms that are complex-linear in each argument and have modulus one on unitary frames ([`TauCeti.IsNormalizedHolomorphicVolumeForm`](https://taucetiproject.org/docs/TauCeti/Geometry/Calibrated/HolomorphicVolume.html#TauCeti.IsNormalizedHolomorphicVolumeForm)). Having modulus one exactly on unitary frames is what makes calibrated frames Lagrangian.
- **The oriented Grassmannian**: the oriented k-planes of a general inner product space. It is compact and carries the quotient topology of orthonormal frames modulo SO(k) ([`TauCeti.OrientedGrassmannian`](https://taucetiproject.org/docs/TauCeti/Topology/Grassmannian/Oriented/InnerProductSpace.html#TauCeti.OrientedGrassmannian)).

### Roadmap coverage

- **Layer 1** is partial. 1.1–1.3 and 1.5 are done. 1.6 is done when one factor is unit decomposable or of top degree. 1.4 is done only as a compact topological space; its smooth structure, dimension, covering and comparisons remain.
- **Layer 2** is partial. 2.2 is done. 2.1 lacks the parallel-form part, dφ = Alt(∇φ). 2.3 and 2.4, integral smooth chains and fundamental chains, are untouched.
- **Layer 3** is partial. 3.1 holds only for closed sources with equal periods. 3.2 and 3.3 are untouched.
- **Layer 4** is partial. 4.1 and 4.2 are done. In 4.3, the calibration and the volume bound hold for almost complex manifolds with a closed Kähler form. The predicate `IsKahlerMetric` is not in the index. Neither is the identification of calibrated submanifolds with complex submanifolds, nor stability.
- **Layer 5** is partial. 5.1 and 5.4 are done. 5.3 has the calibration and the special Lagrangian equations. Its phase, phase class, Maslov comparison, mean curvature identity and SU(n)-reduction are missing. 5.2 is untouched.
- **Layer 6** is untouched.

## The frontier

- **Lagrangian phase and mean curvature (5.3)**: the U(1)-valued phase with its local real lifts, the phase class and its Maslov comparison, and H = J grad θ. These need 5.2, ComplexKahlerGeometry K4, RiemannianGeometry R5a and AlgebraicTopology 6.3.
- **Kähler manifolds proper (4.3)**: define `IsKahlerMetric` on complex manifolds and compare it with ComplexKahlerGeometry K6.0's predicate. Then identify calibrated embedded submanifolds with complex submanifolds.
- **The smooth oriented Grassmannian (1.4)**: the quotient atlas, the dimension k(n − k), the submersion from the Stiefel manifold, and the comparison with the finite oriented cover. These need SmoothBundlesConnections B1.4 and gate 5.2.
- **Variations and stability (3.2)**: show that calibrated immersions are stable minimal immersions. This needs RiemannianGeometry R5a and R5b. It is the last missing input for 3.3's product calibrations.
- **Integral smooth chains and fundamental chains (2.3–2.4)**: these unlock the bounding-chain and integral-homology forms of 3.1. They need AlgebraicTopology Stages 2, 3.1 and 6.3.
