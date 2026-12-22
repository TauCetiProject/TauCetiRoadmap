<!--tauceti-status:v1 {"roadmap":"TwistedAutomorphicDescents","to_sha":"51781f97055ac92adb859626970950eefba37125","ts":"2026-12-13T05:56:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"parabolic/Levi coordinates and framed relevant pairs (§0.1), Bessel character and orbit comparison (§0.3), ambient datum (§0.6); unitary branch","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"4589f4c08021dddd15d9801a12661ac8419333d2acfeb522833b54a300ac9b8a","roadmap":"TwistedAutomorphicDescents","to_sha":"51781f97055ac92adb859626970950eefba37125"}-->
# Status: TwistedAutomorphicDescents

This file documents the status of the TwistedAutomorphicDescents roadmap up until `51781f9` (2026-12-13T05:56:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 0, the rational Bessel coordinates, has begun, and only on its orthogonal, linear-algebraic side. The orthogonal Bessel datum, the Bessel partition, the anisotropic-vector normal form, the Witt-index count and now the Bessel subgroup are in place. Still missing from Layer 0 are the parabolics, the Bessel character and orbit comparison, and the ambient datum. Layers 1–7, from Fourier images through recovery of cuspidal modules, have not begun.

### Named results

- **Existence of Bessel data**: over a field in which 2 is invertible, a regular quadratic space of dimension d and Witt index r carries an orthogonal Bessel datum of index ℓ exactly when ℓ ≤ r and 2ℓ + 1 ≤ d ([`OrthogonalBesselDatum.nonempty_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/BesselDatum.html#TauCeti.OrthogonalBesselDatum.nonempty_iff)).
- **The Jiang–Zhang normal form of the anisotropic vector**: their Lemma 2.4, proved with a special orthogonal map rather than just an orthogonal one ([`OrthogonalBesselDatum.exists_specialOrthogonal_apply_w_eq_add_smul`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/BesselDatum.html#TauCeti.OrthogonalBesselDatum.exists_specialOrthogonal_apply_w_eq_add_smul)). It rests on [transitivity of SO on vectors of equal nonzero norm inside a regular subspace](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/SpecialOrthogonal/Orbit.html#QuadraticMap.exists_specialOrthogonal_map_eq_of_nondegenerate_restrict).
- **The Bessel subgroup is SO of the Bessel space**: extending by the identity on the span of the e±ᵢ and w identifies SO(V_ℓ ∩ w⊥) with the subgroup of SO(V) fixing those vectors ([`OrthogonalBesselDatum.besselSubgroupEquiv`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/BesselDatum.html#TauCeti.OrthogonalBesselDatum.besselSubgroupEquiv)). This is the roadmap's H with its embedding.
- **Hyperbolic splitting by a Bessel datum**: a datum of index ℓ splits ℓ hyperbolic planes off a regular space, V ≅ ℓℍ ⊥ V_ℓ ([`OrthogonalBesselDatum.formClass_eq_nsmul_hyperbolicClass_add_formClass_restrict_middleSpace`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/BesselDatum.html#TauCeti.OrthogonalBesselDatum.formClass_eq_nsmul_hyperbolicClass_add_formClass_restrict_middleSpace)).
- **Witt index of the Bessel space**: the two cases of §0.5, each given as an exact criterion ([first case](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/BesselDatum.html#TauCeti.OrthogonalBesselDatum.add_wittIndex_formClass_restrict_besselSpace_eq_iff), [second case](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/BesselDatum.html#TauCeti.OrthogonalBesselDatum.add_wittIndex_formClass_restrict_besselSpace_add_one_eq_iff)).

### Notable definitions and infrastructure

- **The orthogonal Bessel datum** ([`OrthogonalBesselDatum`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/BesselDatum.html#TauCeti.OrthogonalBesselDatum)): the isotropic flag, its dual vectors and the anisotropic w. It comes with its middle and Bessel spaces, and it can be transported along isometries and [extension of scalars](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/BesselDatum.html#TauCeti.OrthogonalBesselDatum.baseChange), which is the localization step later layers need.
- **Special orthogonal groups as pointwise fixers** ([`QuadraticMap.specialOrthogonalGroupEquivFixingSubgroup`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/SpecialOrthogonal/FixingSubgroup.html#QuadraticMap.specialOrthogonalGroupEquivFixingSubgroup)): for M = U ⊕ C with U polar-orthogonal to C, SO of the restricted form on U is the pointwise fixer of C. This general device embeds smaller orthogonal groups, and it should serve the stabilizer-space isometry of §0.6 as well.
- **The Bessel partition** ([`besselPartition`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Automorphic/Bessel/Partition.html#TauCeti.besselPartition)): [2ℓ+1, 1^(d−2ℓ−1)] as a partition of d, with its parts and length. Admissibility relative to a chosen form is not attached.

### Roadmap coverage

Layer 0 is partial. On the orthogonal side, the following are done:

- §0.2, the Bessel partition;
- the Bessel datum API of §0.1: existence, isometry transport and scalar extension;
- §0.4, the normal form;
- §0.5, the Witt index and the Bessel subgroup with its embedding.

A search of the index finds nothing for the rest of Layer 0:

- the classical-group coordinates of §0.1: parabolics, Levi factors, moduli, framed orthogonal relevant pairs, and the flag stabilizer as complete-flag parabolic;
- all of §0.3;
- §0.6.

The unitary branch is not addressed on the roadmap's side. Some Hermitian relevant-pair infrastructure exists, under `SignedHermitianSpace`. Layers 1 through 7 are untouched. Their carriers (automorphic realizations, Eisenstein families, local zeta integrals) are not yet available on the pinned APIs, as `Suggested.lean` records.

## The frontier

- **Ambient datum for a prescribed relevant pair (§0.6)**: from W ⊂ V and a > j, build a Bessel datum of index a − j − 1 in H^a ⊥ W, together with an isometry of its Bessel space onto V that respects W ⊂ V. It also needs the even-SO normalizer twist t. The existence criterion, the hyperbolic splitting and the new Bessel subgroup are all in place as inputs.
- **Framed orthogonal relevant pairs (§0.1)**: the embedding W → V with an isometry of W⊥ onto H^j ⊥ Ee, plus forgetting, scalar extension and transport. This is purely linear-algebraic and has no external blocker.
- **Classical-group coordinates (§0.1)**: the isotropic-subspace and complete-flag parabolics with their Levi factors and normalized moduli. This depends on ReductiveGroups Layer 7b, the nonarchimedean adjoint-modulus formula and the real induction comparison.
- **Bessel character and rational orbit comparison (§0.3)**: define the unipotent N_ℓ and its character, then match it with the generalized Fourier character of an orbit of partition p_ℓ(d). This is blocked on the rational nilpotent-orbit and Fourier-support interfaces that the roadmap flags as gaps.
- **Bessel Fourier module and first occurrence (Layer 1)**: this needs automorphic realizations on SO(V) and U(V) over a number field, which are not yet available on the pinned APIs.
