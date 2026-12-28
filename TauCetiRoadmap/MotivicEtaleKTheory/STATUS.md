<!--tauceti-status:v1 {"roadmap":"MotivicEtaleKTheory","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2","ts":"2026-12-27T11:34:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"connection structure on cycles (face–connection identities) and the refined retraction on cycles, sign transport J, support fibers; sections 1.2-1.4","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"logarithmic forms (3.1), the Burgos filtered comparison beyond the flat-division estimate (3.2), compactification independence (3.4)","state":"partial"},{"id":"Layer 4","remaining":"apply the product, associativity homotopy and cohomology ring to D_log, with refinement and pullback compatibility","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"2ad292f04df89ca8acdd047a3bcf563b335eeb96109b69a8feb721716f856226","roadmap":"MotivicEtaleKTheory","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2"}-->
# Status: MotivicEtaleKTheory

This file documents the status of the MotivicEtaleKTheory roadmap up until `28c6021` (2026-12-27T11:34:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete, and neither main theorem is close. The algebraic Deligne theory of abstract real Dolbeault algebras is finished, but logarithmic forms, its first geometric input, do not exist. The normalized cubical cycle complex now exists, with face maps, degeneracies, pushforward and flat pullback, but the connection on cycles and the sign transport J are not finished. Layers 2, 5, 6 and 7 have not begun.

### Named results

- **The Deligne cohomology ring** — for a real Dolbeault algebra A, Burgos's product makes ⊕Hⁿ(A,p) over all twists and degrees an associative, graded-commutative ring. It is unital when A has an identity and functorial for multiplicative morphisms ([`deligneCohomologyGRing`](https://taucetiproject.org/docs/TauCeti/Geometry/Hodge/DolbeaultComplex/Deligne/Cohomology/Ring.html#TauCeti.Hodge.DolbeaultAlgebra.deligneCohomologyGRing), from [`deligneMul`](https://taucetiproject.org/docs/TauCeti/Geometry/Hodge/DolbeaultComplex/Deligne/Product.html#TauCeti.Hodge.DolbeaultAlgebra.deligneMul) and its [associativity homotopy](https://taucetiproject.org/docs/TauCeti/Geometry/Hodge/DolbeaultComplex/Deligne/Associativity.html#TauCeti.Hodge.DolbeaultAlgebra.deligneMulAssocHomotopy)).
- **The Deligne model is homotopy equivalent to the Deligne cone** — D(A,p) includes into fib(A_ℝ(p)⊕FᵖA→A) by an explicit homotopy equivalence, as in Burgos–Kramer–Kühn Proposition 5.12 ([`deligneHomotopyEquivCone`](https://taucetiproject.org/docs/TauCeti/Geometry/Hodge/DolbeaultComplex/Deligne/Cone.html#TauCeti.Hodge.DolbeaultComplex.deligneHomotopyEquivCone)).
- **Invariance under real filtered quasi-isomorphisms** — a quasi-isomorphism on the real twists and on every Hodge filtration step induces one on Deligne complexes ([`quasiIso_deligneMap`](https://taucetiproject.org/docs/TauCeti/Geometry/Hodge/DolbeaultComplex/Deligne/QuasiIso.html#TauCeti.Hodge.DolbeaultComplex.quasiIso_deligneMap)). The Deligne functor is also [exact](https://taucetiproject.org/docs/TauCeti/Geometry/Hodge/DolbeaultComplex/Deligne/Exact.html#TauCeti.Hodge.DolbeaultComplex.shortExact_deligneMap).
- **The refined cubical retraction** — for an abstract cubical module with a connection, the refined complex includes into the normalized complex by a natural homotopy equivalence ([`refinedHomotopyEquiv`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/CubicalModule/Connection/Retraction.html#TauCeti.CubicalModule.Connection.refinedHomotopyEquiv)).
- **Dividing flat functions by logarithmic monomials** — a smooth function on ℂⁿ that is flat along the coordinate hyperplanes stays smooth and flat after division by ∏zᵢ^(aᵢ)z̄ᵢ^(bᵢ) and multiplication by powers of log|zᵢ|². This is the local estimate of §3.2 ([`contDiffOn_indicator_prod_inv_mul_log_pow_smul`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/FlatMultiplier/CoordinateMonomial.html#TauCeti.contDiffOn_indicator_prod_inv_mul_log_pow_smul)).

### Notable definitions and infrastructure

- **The cubical cycle complex** ([`cubicalCycleComplex`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/Cubical/Complex.html#TauCeti.AlgebraicGeometry.Chow.cubicalCycleComplex)) is the normalized complex of the [cubical abelian group](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/Cubical/Complex.html#TauCeti.AlgebraicGeometry.Chow.cubicalCycleModule) of face-admissible cycles on 𝔸ⁿ_X. It is functorial for proper pushforward and flat pullback, and it is the cycle group in degree zero. Since it is built as a cubical module, the abstract normalization comparison applies to it.
- **Intersection with a principal divisor** ([`principalIntersection`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/PrincipalIntersection/Basic.html#TauCeti.AlgebraicGeometry.Chow.principalIntersection)) defines f·α. It is commutative away from common zeros and satisfies the proper projection formula and flat pullback compatibility. The cube face maps are built from it.
- **Real Dolbeault complexes and algebras** ([`DolbeaultAlgebra`](https://taucetiproject.org/docs/TauCeti/Geometry/Hodge/DolbeaultComplex/Algebra.html#TauCeti.Hodge.DolbeaultAlgebra)) are the abstract carriers on which the whole Deligne theory is proved, waiting to be instantiated by logarithmic forms.

### Roadmap coverage

- **Layer 1 is partial, within §1.1.** Done: raw cubical cycles, face maps with the cubical identities, degeneracies, open restriction, proper pushforward and flat pullback commuting with faces and degeneracies, and the normalized complex. The x+y−xy [connection maps](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/Cubical/Connection.html#TauCeti.AlgebraicGeometry.Chow.cubicalCyclesConn) exist on cycles, but their face identities are proved only on affine cubes. Missing: a connection structure on the cycle group, and with it the refined retraction on cycles; the sign transport J; the support-fiber compatibilities; and §§1.2–1.4.
- **Layer 3 is partial.** §3.3 is done for abstract Dolbeault complexes, and the flat-division estimate of §3.2 is proved. §3.1 (logarithmic forms), the rest of §3.2 and §3.4 are untouched.
- **Layer 4 is partial.** The product, its associativity homotopy and the cohomology ring are done abstractly. Applying them to D_log, with its refinement and pullback compatibilities, waits on §3.1.
- **Layers 2, 5, 6 and 7 are untouched.**

## The frontier

- **A connection on cubical cycles.** The face–connection identities need to be proved on cycles, not just on affine cubes. Then the connection maps would form a `Connection` on the cubical cycle group, and the existing refined retraction would apply to higher Chow cycles at once.
- **The sign transport J and the rest of §1.1.** This means Jₙ=(−1)ⁿ from ∂□ to δ, and the compatibility of the refined retraction with restriction, pullback, pushforward and support fibers.
- **The logarithmic Dolbeault algebra (§3.1).** It is the first geometric input on the Deligne side. It depends on ComplexComparisonPartII, DifferentialGeometry and ComplexKahlerGeometry. The finished product and ring, and §§3.2 and 3.4, all wait on it.
- **The mixed cubical–simplicial complex (§1.2).** Now that the cubical cycle complex has a boundary, the total complex and its two axis inclusions can be built. This is the route to the integral comparison of §1.3.
