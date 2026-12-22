<!--tauceti-status:v1 {"roadmap":"ArithmeticFuchsianGroups","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"finite covolume and cocompactness of Γ(O), IsArithmetic, the covolume formula and normalizers, trace field and envelope, discriminant bounds, finiteness","state":"partial"},{"id":"Layer 2","remaining":"the discrete/dense dichotomy, dense-commensurator arithmeticity, and the maximality consequence; only the PGL transfer step is in","state":"partial"},{"id":"Layer 3","remaining":"isometries of ℍ as PGL₂(ℝ) and their lifting, the full commensurator of Γ₀, the covers and their isospectrality","state":"partial"}],"readme_sha":"c6c384469093edb8e315ff033221b7a4ac01257684ff3dc97c2bb29e3e6d944d","roadmap":"ArithmeticFuchsianGroups","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: ArithmeticFuchsianGroups

This file documents the status of the ArithmeticFuchsianGroups roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** None of the summits (the lattice theorem, Borel's finiteness, Margulis' criterion, the isospectral covers) is proved, but each layer has a solid start. In Layer 1 the groups Γ(O) are defined and proved discrete, but finite covolume is not proved. In Layer 2 the passage to PGL₂(ℝ) is built, but the criterion it is meant to carry is not. In Layer 3 the finite order-32 pair is complete. Covolumes, the discriminant bounds and the finiteness theorems have not begun.

### Named results

- **Discreteness of the quaternion groups** — for an order over the ring of integers of a totally real field, in a quaternion algebra split at exactly one real place, the projective image of the norm-one units is discrete in PSL₂(ℝ) ([`discreteTopology_normOneImage`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Fuchsian/Discrete.html#TauCeti.RealSplitting.discreteTopology_normOneImage)).
- **Independence of the order** — over a base ring with finite quotients, any two orders give commensurable groups, so the commensurability class of Γ(O) depends only on the algebra ([`normOneImage_commensurable`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Fuchsian/NormOneImage.html#TauCeti.RealSplitting.normOneImage_commensurable)).
- **Uniqueness of real splittings** — two real splittings at the same place are conjugate by an element of GL₂(ℝ), which is unique up to a real scalar ([`exists_conj_eq_of_place_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Fuchsian/RealSplitting.html#TauCeti.RealSplitting.exists_conj_eq_of_place_eq)). Over a totally real field of degree at least two, such an algebra is a division algebra ([`anisotropic_normForm_of_one_lt_finrank`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Fuchsian/RealSplitting.html#TauCeti.RealSplitting.anisotropic_normForm_of_one_lt_finrank)).
- **Integral traces give maximal orders** — over an integrally closed noetherian domain in characteristic zero, a monoid of quaternions with integral reduced traces lies in a maximal order ([`exists_adjoin_le_isMaximalOrder`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Order/Basic.html#TauCeti.QuaternionAlgebra.exists_adjoin_le_isMaximalOrder)).
- **The order-32 Gassmann pair** — in the affine group of ℤ/8ℤ, the linear subgroup and its twisted companion of order four meet every conjugacy class equally often ([`almostConjugate_affineLinearSubgroup_affineχ₈Subgroup`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Affine/GassmannPair.html#TauCeti.almostConjugate_affineLinearSubgroup_affineχ₈Subgroup)) but are not conjugate ([`not_exists_conj_smul_affineLinearSubgroup_eq_affineχ₈Subgroup`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Affine/GassmannPair.html#TauCeti.not_exists_conj_smul_affineLinearSubgroup_eq_affineχ₈Subgroup)).

### Notable definitions and infrastructure

- **Real splittings** ([`RealSplitting`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Fuchsian/RealSplitting.html#TauCeti.RealSplitting)) package the arithmetic data: one split real place, ramification at the others, and a map to M₂(ℝ). It rejects the false cases the roadmap warns about: the rational Hamilton quaternions [have no real splitting](https://taucetiproject.org/docs/TauCeti/Examples/NumberTheory/Quaternion/Fuchsian/RealSplitting.html#TauCeti.RealSplittingExample.isEmpty_neg_one_neg_one).
- **The groups Γ(O)** ([`normOneImage`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Fuchsian/NormOneImage.html#TauCeti.RealSplitting.normOneImage)) are the object every later theorem is stated about.
- **PGL₂(ℝ) as a topological group** ([`instTopologicalSpacePGL`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Matrix/GeneralLinearGroup/ProjGenLinGroup.html#Matrix.ProjGenLinGroup.instTopologicalSpacePGL)) has the quotient topology. In it, PSL₂(ℝ) is an [open subgroup](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Matrix/GeneralLinearGroup/ProjGenLinGroup.html#Matrix.ProjectiveSpecialLinearGroup.isOpenEmbedding_toPGL) of [index two](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/ProjGenLinGroup/SignDet.html#Matrix.ProjectiveSpecialLinearGroup.index_range_toPGL_eq_two), the kernel of the determinant sign. This gives the index-two inclusion that §1.4 and §2.3 both need.

### Roadmap coverage

**Layer 1 is partial.**
- §1.1 has real splittings, conjugacy of splittings, the division-algebra and split-only-over-ℚ consequences, and discreteness of Γ(O). It does not have finite covolume, the cocompactness criterion, the arithmeticity predicate, or the general existence of maximal orders above every order.
- §1.2 has only the finite relative index between the groups of two orders. The covolume formula, the normalizers and the tree adapter are untouched.
- §1.3 has the [square subgroup](https://taucetiproject.org/docs/TauCeti/GroupTheory/Subgroup/Square.html#Subgroup.squareSubgroup), its index bound and its invariance under commensurability, together with the integral-trace order criterion. The squared-trace field and the trace envelope are absent.
- §1.4 has the index-two inclusion only.
- §§1.3b and 1.5 are untouched.

**Layer 2 is partial.** §2.3's reduction is in: [a discrete PSL₂(ℝ)-commensurator gives a discrete PGL₂(ℝ)-commensurator](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Matrix/GeneralLinearGroup/ProjGenLinGroup/DiscreteCommensurator.html#Matrix.ProjectiveSpecialLinearGroup.discreteTopology_commensurator_map_toPGL). Some §2.0 lemmas about commensurators along injective maps are also in. §§2.1, 2.2 and 2.4 are untouched.

**Layer 3 is partial.** §3.2 is done, including generation and trivial cores. In §3.1, GL₂(ℝ), including its orientation-reversing elements, acts on ℍ by isometries. The identification of all isometries with PGL₂(ℝ), the lifting along covers, and §§3.3–3.5 have not started.

## The frontier

- **Finite covolume of Γ(O)** — discreteness is proved, so `isCofinite_normOneImage` now lacks only finite covolume. It needs AdelicAlgebraicGroups AA.3.4's finiteness of arithmetic quotients for SL₁(B). The cocompactness criterion depends on the same input.
- **The arithmeticity predicate and the discrete half of the dichotomy** — `IsArithmetic` is not defined. Once it is, `commensurator_discrete_of_not_isArithmetic` plugs straight into the PGL₂(ℝ) transfer already proved. That would give §2.3's theorem and then §2.4's maximality consequence. The nondense-to-discrete argument needs LieGroups' closed-subgroup theorem.
- **Squared-trace field and trace envelope** — with the square subgroup and the integral-trace criterion in place, §1.3 next needs K₀(Γ), A_Γ and its invariance under commensurability. The quaternion structure of A_Γ waits on SemisimpleAlgebras Layer 3.
- **Isometries of ℍ** — GL₂(ℝ) acts by isometries. Still missing are the proof that every isometry of ℍ comes from a unique element of PGL₂(ℝ), and the lifting of isometries between quotient surfaces.
- **Covolume formula and discriminant bounds** — §1.2's formula needs Tamagawa number one from EndoscopicTransferAndUnitaryTraceComparison §6.2. The Odlyzko-type bounds of §§1.3b and 1.5 need only analytic suppliers and can start in parallel.
