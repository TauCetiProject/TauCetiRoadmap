<!--tauceti-status:v1 {"roadmap":"TwistedAutomorphicDescents","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"parabolic/Levi coordinates (§0.1), Bessel character and orbit comparison (§0.3), stabilizer group (§0.5), ambient datum (§0.6); unitary branch","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"713e324493d6bf051cbc513daacf327effb1ef38720bca171c83fe115a9cebb9","roadmap":"TwistedAutomorphicDescents","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: TwistedAutomorphicDescents

This file documents the status of the TwistedAutomorphicDescents roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 0, the rational Bessel coordinates, has begun, and only on its orthogonal, linear-algebraic side. The orthogonal Bessel datum, the Bessel partition, the anisotropic-vector normal form and the Witt-index count for the Bessel space are in place. The group-theoretic half of Layer 0 is missing: parabolics, stabilizers, orbits and the ambient datum. Layers 1–7, from Fourier images through recovery of cuspidal modules, have not begun.

### Named results

- **Existence of Bessel data** — over a field in which 2 is invertible, a regular quadratic space of dimension d and Witt index r carries an orthogonal Bessel datum of index ℓ exactly when ℓ ≤ r and 2ℓ + 1 ≤ d ([`OrthogonalBesselDatum.nonempty_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/BesselDatum.html#TauCeti.OrthogonalBesselDatum.nonempty_iff)).
- **The Jiang–Zhang normal form of the anisotropic vector** — their Lemma 2.4, proved with a special orthogonal (not merely orthogonal) transformation ([`OrthogonalBesselDatum.exists_specialOrthogonal_apply_w_eq_add_smul`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/BesselDatum.html#TauCeti.OrthogonalBesselDatum.exists_specialOrthogonal_apply_w_eq_add_smul)).
- **Transitivity of SO on a regular subspace** — inside a regular subspace of dimension at least two, a special orthogonal map carries any vector to any other of the same nonzero norm while fixing the orthogonal complement pointwise; this is the engine behind the normal form ([`QuadraticMap.exists_specialOrthogonal_map_eq_of_nondegenerate_restrict`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/SpecialOrthogonal/Orbit.html#QuadraticMap.exists_specialOrthogonal_map_eq_of_nondegenerate_restrict)).
- **Hyperbolic splitting by a Bessel datum** — a datum of index ℓ splits ℓ hyperbolic planes off a regular space, V ≅ ℓℍ ⊥ V_ℓ, and its middle space keeps the ambient anisotropic part ([`OrthogonalBesselDatum.formClass_eq_nsmul_hyperbolicClass_add_formClass_restrict_middleSpace`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/BesselDatum.html#TauCeti.OrthogonalBesselDatum.formClass_eq_nsmul_hyperbolicClass_add_formClass_restrict_middleSpace)).
- **Witt index of the Bessel space** — the two cases of §0.5, each given as an exact criterion ([first case](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/BesselDatum.html#TauCeti.OrthogonalBesselDatum.add_wittIndex_formClass_restrict_besselSpace_eq_iff), [second case](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/BesselDatum.html#TauCeti.OrthogonalBesselDatum.add_wittIndex_formClass_restrict_besselSpace_add_one_eq_iff)). They rest on Witt-ring lemmas describing how adjoining a line changes the Witt index.

### Notable definitions and infrastructure

- **The orthogonal Bessel datum** ([`OrthogonalBesselDatum`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/BesselDatum.html#TauCeti.OrthogonalBesselDatum)) — the isotropic flag, its dual vectors and the anisotropic w. It is transported along isometries and [extension of scalars](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/BesselDatum.html#TauCeti.OrthogonalBesselDatum.baseChange), the localization step every later layer needs.
- **The middle space and Bessel space** ([`middleSpace`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/BesselDatum.html#TauCeti.OrthogonalBesselDatum.middleSpace), [`besselSpace`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/BesselDatum.html#TauCeti.OrthogonalBesselDatum.besselSpace)) — with codimensions 2ℓ and 2ℓ + 1, regularity and complementary decompositions. The Bessel space is the defining space of the Bessel subgroup H, though H itself is not yet defined as a group.
- **The Bessel partition** ([`besselPartition`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Automorphic/Bessel/Partition.html#TauCeti.besselPartition)) — [2ℓ+1, 1^(d−2ℓ−1)] as a partition of d, with its parts, d − 2ℓ parts in all, and injectivity in ℓ. Admissibility relative to a chosen form is not yet attached.

### Roadmap coverage

Layer 0 is partial. On the orthogonal side, §0.2 (the Bessel partition) is done. So are the Bessel datum API of §0.1 (existence, isometry transport, scalar extension), §0.4 (the normal form) and the Witt-index part of §0.5. Still missing are the classical-group coordinate comparison of §0.1 (parabolics, Levi factors, moduli, framed relevant pairs, and the flag's stabilizer as the complete-flag parabolic), the Bessel stabilizer group of §0.5, all of §0.3 (Bessel character and rational orbit comparison) and §0.6 (ambient datum for a prescribed relevant pair). The unitary branch, imported from GanGrossPrasadUnitaryGroups, is not addressed. Layers 1 through 7 are untouched. Their headline statements still lack carriers on the pinned APIs (automorphic realizations, Eisenstein families, local zeta integrals), as the roadmap's own `Suggested.lean` records.

## The frontier

- **Ambient datum for a prescribed relevant pair (§0.6)** — build, from W ⊂ V and a > j, a Bessel datum of index a − j − 1 in H^a ⊥ W with an isometry of its stabilizer space onto V compatible with W ⊂ V. The existence criterion and hyperbolic splitting are the needed inputs; the even-SO normalizer twist t is also required.
- **Bessel stabilizer subgroup (§0.5)** — define H = Isom(V_ℓ ∩ w⊥)° as the subgroup fixing the flag and w, embedded in the ambient special orthogonal group. The Bessel space is ready to serve as its defining space.
- **Classical-group coordinates (§0.1)** — transport the isotropic-subspace and complete-flag parabolics with their Levi factors and normalized moduli. This depends on ReductiveGroups Layer 7b, the nonarchimedean adjoint-modulus formula and the real induction comparison.
- **Bessel character and rational orbit comparison (§0.3)** — define the unipotent N_ℓ and its character and match it with the generalized Fourier character of an orbit of partition p_ℓ(d). This is blocked on the rational nilpotent-orbit and Fourier-support interfaces flagged as gaps in the roadmap.
- **Bessel Fourier module and first occurrence (Layer 1)** — the first automorphic layer. It needs automorphic realizations on SO(V) and U(V) over a number field, which the roadmap notes are not yet available on the pinned APIs.
