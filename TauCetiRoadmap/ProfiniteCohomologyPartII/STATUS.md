<!--tauceti-status:v1 {"roadmap":"ProfiniteCohomologyPartII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"differential and Leibniz rule (DG algebra), comparison with continuousCohomology in all degrees, independence of representatives","state":"partial"},{"id":"Layer 1","remaining":"ordered factorization bijection (1.1), corner factor set and extension class (1.4), value equals -beta*u (1.5)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"twisted boundary sequence, connecting map as cup, obstruction cancellation, refined lifting at nonarchimedean fields (7.2-7.5, 7.8)","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"2ed66717e530a7f72a32b2894cdf495a1b18c51bf1412744695331068b97c634","roadmap":"ProfiniteCohomologyPartII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: ProfiniteCohomologyPartII

This file documents the status of the ProfiniteCohomologyPartII roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The summit of Layer 1 is proved: Dwyer's criteria for when a degree-one Massey product is defined and when it contains zero. Layers 0, 1 and 7 are partial. Layer 7 has the finite group theory of two-boundary subgroups but none of the cohomology. Layers 2–6 and 8–11 have not begun.

### Named results

- **Dwyer's criteria** — for continuous characters of a topological group into a discrete ring with trivial action and `n ≥ 2`, the Massey product [is defined](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Massey/Dwyer.html#TauCeti.ContCohomology.masseyDefined_iff_exists_lift) exactly when the characters are the entries just above the diagonal of a continuous homomorphism to `Uₙ₊₁(R)/Z`. It [contains zero](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Massey/Dwyer.html#TauCeti.ContCohomology.masseyContainsZero_iff_exists_lift) exactly when such a homomorphism lifts to `Uₙ₊₁(R)`.
- **Exact superdiagonal commutators** — [`[U^r, U^s] = U^(r+s)`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UpperUnitriangular/Commutator.html#TauCeti.UpperUnitriangularGroup.commutator_superdiagonalSubgroup) in the unitriangular group over every ring. It follows that the [lower central series is the superdiagonal filtration](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UpperUnitriangular/Commutator.html#TauCeti.UpperUnitriangularGroup.lowerCentralSeries_eq_superdiagonalSubgroup) and that the [nilpotency class is exactly `m − 1`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UpperUnitriangular/Commutator.html#TauCeti.UpperUnitriangularGroup.nilpotencyClass_eq).
- **The structure of the two-boundary subgroup** — for `r + s < n`, `P_(r,s)` is abelian and [isomorphic to `R × R^s × R^r`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UpperUnitriangular/TwoBoundary.html#TauCeti.UpperUnitriangularGroup.twoBoundaryEquiv) through its corner and boundary coordinates.
- **Classification of boundary retractions** — over `ℤ/m`, [every retraction of `P_(r,s)` onto the centre](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UpperUnitriangular/BoundaryRetraction.html#TauCeti.UpperUnitriangularGroup.exists_twoBoundaryRetraction_eq) is `Q ↦ u(Q − 1)v` for a normalized pair.
- **Retraction stabilizers split** — when `n ≤ r + s + 1`, [homomorphisms into the image of a retraction's stabilizer lift to `Uₙ₊₁(R)`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UpperUnitriangular/BoundaryRetraction.html#TauCeti.UpperUnitriangularGroup.exists_lift_of_range_le_map_twoBoundaryStabilizer) with the same kernel, so continuity is preserved. This is the group-theoretic core of HW Proposition 5.3.

### Notable definitions and infrastructure

- **[Defining systems](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Massey/DefiningSystem.html#TauCeti.ContCohomology.DefiningSystem)** with trivial coefficients, with the predicates [`MasseyDefined`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Massey/DefiningSystem.html#TauCeti.ContCohomology.MasseyDefined) and [`MasseyContainsZero`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Massey/DefiningSystem.html#TauCeti.ContCohomology.MasseyContainsZero). Every later statement about Massey vanishing, local or global, is phrased through these.
- **The [graded ring of continuous inhomogeneous cochains](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Cup/Inhomogeneous.html#TauCeti.ContCohomology.inhomogeneousCochainGRing)**, under the translated cup product. In bidegree `(1,1)` its class [agrees with the explicit cup](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Cup/Inhomogeneous.html#ContinuousMap.H2pi_inhomogeneousCup). This is the multiplicative half of the cochain DG algebra.
- **The [two-boundary subgroup](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UpperUnitriangular/TwoBoundary.html#TauCeti.UpperUnitriangularGroup.twoBoundarySubgroup) `P_(r,s)`** and the [stabilizer of a boundary retraction](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UpperUnitriangular/BoundaryRetraction.html#TauCeti.UpperUnitriangularGroup.twoBoundaryStabilizer). Together they set up the twisted boundary sequence of Layer 7.

### Roadmap coverage

- **Layer 0 is partial.**
  - The cup product on continuous cochains is associative, unital and bilinear. No differential, Leibniz rule or `IsDGAlgebra` instance appears in the supplied material.
  - The comparison with continuous cohomology is established only for the class of a `(1,1)` cup.
  - Defining systems exist for trivial coefficients. The correspondence with DGAInfinity's defining systems and the restriction maps are not established here.
  - Independence of representatives (0.4) is untouched.
- **Layer 1 is partial.**
  - Exact commutators (1.2), the adjacent quotient (1.3) and Dwyer's criteria (1.6) are done.
  - The centre has been identified as the corner subgroup, and defining systems can be built from lifts.
  - Still missing:
    - the ordered-factorization bijection of 1.1 (only generation by transvections is here)
    - the corner factor set and extension class of 1.4
    - the identity "value = `−β*u`" of 1.5
- **Layer 7 is partial.** The two-boundary subgroup (7.1), boundary retractions (7.6) and stabilizer splitting (7.7) are done. The twisted boundary sequence, the connecting map, the local cases, obstruction cancellation and refined lifting itself (7.2–7.5, 7.8) are untouched.
- **Layers 2–6 and 8–11 are untouched.**

## The frontier

- **The twisted boundary sequence and refined nonarchimedean lifting (7.2–7.5, 7.8).** The group theory is in place. What remains is the splitting class in `H¹(Γ, Hom(P_(r,s)/Z, Z))`, its identification as a cup product, and the obstruction-cancellation argument. These need ArithmeticGaloisDuality's splitting torsor (§R02.1.4) and ClassFieldTheory's local Tate duality.
- **The corner extension and the value formula (1.4–1.5).** What remains is the factor set `Σ x₀ₘ y_{mn}` of the corner-zero section and the identity "value = `−β*u`". Together they connect Dwyer's criteria to embedding problems.
- **The cochain DG algebra and its comparison (0.1–0.2).** What remains is the differential with the signed Leibniz rule, the `IsDGAlgebra` structure, and the comparison with `continuousCohomology` in every degree. Independence of representatives (0.4) waits on DGAInfinity's gap:integral-gauge-massey-independence.
- **The abelianized stabilizer `B = U¹/U³` (Layer 2).** This can start now: `[U¹, U¹] = U³` follows from the exact commutators, and the sparse lift exists. What remains is `B`, its basis, and the action formula for `A` on it.
- **The `ℤ/8` counterexample (Layer 11).** It uses only Layers 0–1 of this roadmap, together with global duality from ArithmeticGaloisDuality, and has not begun.
