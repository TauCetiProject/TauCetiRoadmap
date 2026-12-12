<!--tauceti-status:v1 {"roadmap":"ProfiniteCohomologyPartII","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1","ts":"2026-12-10T22:04:01Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"differential and Leibniz rule (DG algebra), comparison with continuous cohomology in all degrees, independence of representatives (0.4)","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"explicit action formula on basis vectors (2.2), boundary submodule (2.3), full sparse-conjugation formula (2.4), reversal involution (2.5)","state":"partial"},{"id":"Layer 3","remaining":"support condition as a submodule with N_d = 0 for d \u003e n (3.1), exponent bound (3.2), outer exponent (3.3-3.4)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"twisted boundary sequence, connecting map as cup, obstruction cancellation, refined lifting at nonarchimedean fields (7.2-7.5, 7.8)","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"2ed66717e530a7f72a32b2894cdf495a1b18c51bf1412744695331068b97c634","roadmap":"ProfiniteCohomologyPartII","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1"}-->
# Status: ProfiniteCohomologyPartII

This file documents the status of the ProfiniteCohomologyPartII roadmap up until `fd6b18a` (2026-12-10T22:04:01Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: Dwyer's criteria, Dwyer's correspondence, and the corner extension whose pulled-back class is minus the Massey value. Layers 0, 2, 3 and 7 are partial. In Layer 7 the finite group theory of two-boundary subgroups is in place but none of the cohomology. Layers 4–6 and 8–11 have not begun.

### Named results

- **Dwyer's criteria** — for continuous characters into a discrete ring with trivial action and `n ≥ 2`, the Massey product [is defined](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Massey/Dwyer.html#TauCeti.ContCohomology.masseyDefined_iff_exists_lift) exactly when the characters are the adjacent entries of a continuous homomorphism to `Uₙ₊₁(R)/Z`. It [contains zero](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Massey/Dwyer.html#TauCeti.ContCohomology.masseyContainsZero_iff_exists_lift) exactly when such a homomorphism lifts to `Uₙ₊₁(R)`, or equivalently when [some lift has vanishing pulled-back corner class](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Massey/CornerClass.html#TauCeti.ContCohomology.masseyContainsZero_iff_exists_pullbackCornerExtensionClass_eq_zero).
- **Dwyer's correspondence** — [defining systems are in bijection](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Massey/Dwyer.html#TauCeti.ContCohomology.DefiningSystem.quotientLiftEquiv) with continuous lifts `β : Γ → Uₙ₊₁(R)/Z` of the characters, and [the value of each is `−β*u`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Massey/CornerClass.html#TauCeti.ContCohomology.DefiningSystem.H2pi_value_eq_neg_pullbackCornerExtensionClass), Harpaz–Wittenberg Proposition 2.2.
- **Exact superdiagonal commutators** — [`[U^r, U^s] = U^(r+s)`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UpperUnitriangular/Commutator.html#TauCeti.UpperUnitriangularGroup.commutator_superdiagonalSubgroup) in Tau Ceti's indexing over every ring. It follows that the lower central series is the superdiagonal filtration and that the [nilpotency class is exactly `m − 1`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UpperUnitriangular/Commutator.html#TauCeti.UpperUnitriangularGroup.nilpotencyClass_eq).
- **The abelianized stabilizer** — the abelianization `B` of the derived subgroup is [`R^{2n−3}`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UpperUnitriangular/AbelianizedStabilizer.html#TauCeti.UpperUnitriangularGroup.stabilizerQuotientEquiv) via its entries at distance two and three, and conjugation makes it a [representation of the adjacent quotient](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UpperUnitriangular/AbelianizedStabilizer.html#TauCeti.UpperUnitriangularGroup.stabilizerRep). This holds over a general ring, not only `𝔽_p`.
- **Retraction stabilizers split** — when `n ≤ r + s + 1`, [homomorphisms into the image of a retraction's stabilizer lift to `Uₙ₊₁(R)`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UpperUnitriangular/BoundaryRetraction.html#TauCeti.UpperUnitriangularGroup.exists_lift_of_range_le_map_twoBoundaryStabilizer) with the same kernel. This is the group-theoretic core of HW Proposition 5.3.

### Notable definitions and infrastructure

- **The [corner extension](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UpperUnitriangular/CornerExtension.html#TauCeti.UpperUnitriangularGroup.cornerExtension)** `1 → R → Uₙ₊₁(R) → Uₙ₊₁(R)/Z → 1` and [its class `u`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UpperUnitriangular/CornerExtension.html#TauCeti.UpperUnitriangularGroup.cornerExtensionClass). The class classifies the extension, and through it Massey vanishing becomes an embedding problem.
- **[Ordered transvection coordinates](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UpperUnitriangular/Factorization.html#TauCeti.UpperUnitriangularGroup.superdiagonalOrderedProductEquiv)** on each superdiagonal subgroup. Products ordered by distance and then row are bijective, which lets later layers write elements in explicit parameters.
- **The [two-boundary subgroup](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UpperUnitriangular/TwoBoundary.html#TauCeti.UpperUnitriangularGroup.twoBoundarySubgroup) `P_(r,s)`** and the [stabilizer of a boundary retraction](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UpperUnitriangular/BoundaryRetraction.html#TauCeti.UpperUnitriangularGroup.twoBoundaryStabilizer). They set up the twisted boundary sequence of Layer 7.

### Roadmap coverage

- **Layer 1 is done.** All six milestones are proved: factorization, exact commutators, the adjacent quotient, the corner extension, Dwyer's correspondence and Dwyer's criteria.
- **Layer 0 is partial.** Continuous cochains carry an associative, unital, bilinear cup product forming a graded ring, and defining systems exist for trivial coefficients. Missing are:
  - the differential, the Leibniz rule and the DG-algebra structure;
  - the comparison with continuous cohomology beyond the `(1,1)` cup;
  - independence of representatives (0.4).
- **Layer 2 is partial.** 2.1, the abelianized stabilizer with its conjugation action, is done. The coordinates of a conjugate are given by an additive-commutator formula. Not yet here:
  - the explicit action on basis vectors (2.2);
  - the boundary submodule (2.3);
  - the full sparse-conjugation formula (2.4);
  - the reversal involution (2.5).
- **Layer 3 is partial.** The support condition of 3.1 exists as a predicate on matrices, with the product rule and the membership criterion for `Uᵐ`. It is not yet a submodule, and 3.2–3.4 are untouched.
- **Layer 7 is partial.** 7.1, 7.6 and 7.7 are done. The twisted boundary sequence, the connecting map, the local cases, obstruction cancellation and refined lifting (7.2–7.5, 7.8) are untouched.
- **Layers 4–6 and 8–11 are untouched.**

## The frontier

- **The rest of Layer 2.** What remains is the explicit action formula on basis vectors, the boundary submodule `B_bdry`, sparse conjugation `SQS⁻¹` in every entry, and the reversal involution. Every prerequisite is now in place.
- **Layer 3: support submodules and exponents.** What remains is to package the vanishing predicate as the submodule `N_d` with `N_d = 0` for `d > n`. Then come the exponent bound for the derived subgroup (3.2) and the outer exponent (3.3–3.4).
- **The `ℤ/8` counterexample (Layer 11).** With Layer 1 done, its prerequisites inside this roadmap are Layer 0's missing pieces. Outside it, it needs global duality from ArithmeticGaloisDuality and characters from InverseGaloisAndArithmeticFundamentalGroups. It has not begun.
- **The twisted boundary sequence and refined nonarchimedean lifting (7.2–7.5, 7.8).** What remains is the splitting class, its identification as a cup product, and obstruction cancellation. These need ArithmeticGaloisDuality's splitting torsor (§R02.1.4) and ClassFieldTheory's local Tate duality.
- **The cochain DG algebra (0.1–0.2).** What remains is the differential with the signed Leibniz rule and the comparison with `continuousCohomology` in every degree. Independence of representatives (0.4) waits on DGAInfinity's gap:integral-gauge-massey-independence.
