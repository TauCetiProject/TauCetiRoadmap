<!--tauceti-status:v1 {"roadmap":"ArithmeticFuchsianGroups","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"finite covolume and cocompactness of Γ(O), covolume formula, trace field and envelope, rest of §1.8, §1.9, discriminant bounds, finiteness","state":"partial"},{"id":"Layer 2","remaining":"the discrete half of §2.1, dense-commensurator arithmeticity (§2.2) and maximality (§2.4)","state":"partial"},{"id":"Layer 3","remaining":"the full commensurator of Γ₀, the covers and their nonisometry, and isospectrality of the specific covers","state":"partial"}],"readme_sha":"6158ba14ad605126a7fbc1e08765f7804234163480a965ec4ff824abd94fcf89","roadmap":"ArithmeticFuchsianGroups","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: ArithmeticFuchsianGroups

This file documents the status of the ArithmeticFuchsianGroups roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** None of the summits is proved yet. These are the lattice theorem, Borel's finiteness, Margulis' criterion and the isospectral covers. Layer 1 has the groups Γ(O), their discreteness, the arithmeticity predicate and most of §1.8's positive-unit theory, but not finite covolume. Layer 2 has the arithmetic-to-dense half of the dichotomy and the passage to PGL₂(ℝ). In Layer 3 the finite pair and the isometries of ℍ are in, but the covers are not. Covolumes, the discriminant bounds, the finiteness theorems and dense-commensurator arithmeticity have not begun.

### Named results

- **Arithmetic groups have dense commensurator** — every arithmetic Fuchsian group is commensurated by a dense subgroup of PSL₂(ℝ), namely the image of the positive units of its quaternion algebra ([`IsArithmeticFuchsian.dense_commensurator`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Fuchsian/Commensurator.html#Subgroup.IsArithmeticFuchsian.dense_commensurator)).
- **Discreteness of the quaternion groups** — for an order over the integers of a totally real field, in a quaternion algebra split at exactly one real place, the projective image of the norm-one units is discrete in PSL₂(ℝ) ([`discreteTopology_normOneImage`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Fuchsian/Discrete.html#TauCeti.RealSplitting.discreteTopology_normOneImage)), so every arithmetic group is discrete.
- **Arithmeticity is a commensurability invariant** — a group commensurable with an arithmetic group is arithmetic ([`Commensurable.isArithmeticFuchsian_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Fuchsian/Arithmetic.html#Subgroup.Commensurable.isArithmeticFuchsian_iff)), and any two orders give commensurable groups ([`normOneImage_commensurable`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Fuchsian/NormOneImage.html#TauCeti.RealSplitting.normOneImage_commensurable)).
- **The isometries of ℍ are PGL₂(ℝ)** — every distance-preserving map of ℍ is the action of exactly one element of PGL₂(ℝ) ([`existsUnique_pgl_smul_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Isometry.html#Isometry.existsUnique_pgl_smul_eq)), and isometries of quotients lift ([`exists_pgl_lift`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Isometry/Quotient.html#IsometryEquiv.exists_pgl_lift)).
- **The order-32 Gassmann pair** — in the affine group of ℤ/8ℤ, two subgroups of order four are almost conjugate but not conjugate ([`almostConjugate_affineLinearSubgroup_affineχ₈Subgroup`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Affine/GassmannPair.html#TauCeti.almostConjugate_affineLinearSubgroup_affineχ₈Subgroup)).

### Notable definitions and infrastructure

- **Real splittings** ([`RealSplitting`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Fuchsian/RealSplitting.html#TauCeti.RealSplitting)) record one split real place, ramification at all the others, and a map to M₂(ℝ). Everything in Layers 1–2 is stated through them.
- **Arithmetic Fuchsian groups** ([`IsArithmeticFuchsian`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Fuchsian/Arithmetic.html#Subgroup.IsArithmeticFuchsian)) are the roadmap's `IsArithmetic`: some conjugate is commensurable with some Γ(O).
- **The positive unit group and its map to PSL₂(ℝ)** ([`posUnits`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Fuchsian/PositiveUnits.html#TauCeti.RealSplitting.posUnits), [`toPSL`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Fuchsian/PositiveUnits.html#TauCeti.RealSplitting.toPSL)). The group consists of the totally positive units, it has index two and it does not depend on the splitting. Modulo scalars it embeds in PSL₂(ℝ). It carries the density argument.

### Roadmap coverage

**Layer 1 is partial.**
- §1.1 is done except for finite covolume, the cocompactness criterion and the statement that arithmetic groups are lattices.
- §1.2 has only the finite relative index between the groups of two orders.
- §1.3 has the full preimage in SL₂(ℝ), the square subgroup and the integral-trace order criterion. It lacks the squared-trace field and the trace envelope.
- §1.4 has the index-two inclusion only.
- §1.8 has traces and conjugates, the signs at the ramified places, the positive unit group, and its map to PSL₂(ℝ) with kernel k^×. It lacks the norm-to-ℚ formula, the action on ℍ, and the comparison of two splittings' maps to PSL₂(ℝ).
- §§1.3b, 1.5 and 1.9 are untouched. An Odlyzko tail kernel is in the tree, but no discriminant bound is.

**Layer 2 is partial.** It has the §2.0 commensurator lemmas, the arithmetic-to-dense direction of §2.1 and §2.3's [discrete transfer](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Matrix/GeneralLinearGroup/ProjGenLinGroup/DiscreteCommensurator.html#Matrix.ProjectiveSpecialLinearGroup.discreteTopology_commensurator_map_toPGL) to PGL₂(ℝ). The discrete half of §2.1, §2.2 and §2.4 are untouched.

**Layer 3 is partial.** §§3.1 and 3.2 are done. A general [Sunada theorem](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Quotient/Isospectral.html#Subgroup.AlmostConjugate.nonempty_linearEquiv_eigenspace_smoothLaplaceBeltrami_quotient) for quotient Laplacians is in the tree, but §3.5 needs it applied to the covers. §§3.3–3.4 wait on Layer 2.

## The frontier

- **The rest of §1.8.** What remains is the formula N(Nrd x) = det S(x) · ∏ σ(Nrd x), the action of B^× on ℍ with kernel k^×, and the comparison of the maps to PSL₂(ℝ) for two splittings at the same place. The last of these needs the twist by [`pslConjJ`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/PSL/ConjJ.html#TauCeti.UpperHalfPlane.pslConjJ), which is already in the tree.
- **Positive units of orders, stabilizers and neat subgroups (§1.9).** Now that the positive unit group is in, nothing for §1.9 is in the tree yet. Its stabilizer and neatness statements need only §1.8. Its lattice clauses wait on finite covolume.
- **The discrete half of the dichotomy (§2.1).** `commensurator_discrete_of_not_isArithmetic` would feed the existing PGL₂(ℝ) transfer and then §2.4's maximality. The nondense-to-discrete step needs LieGroups' closed-subgroup theorem.
- **Finite covolume of Γ(O).** Once it is proved, every arithmetic group becomes a lattice. It needs AdelicAlgebraicGroups §3.4's finiteness of arithmetic quotients, as does the cocompactness criterion.
- **Squared-trace field and trace envelope (§1.3).** K₀(Γ), A_Γ and their commensurability invariance are still missing, and dense-commensurator arithmeticity (§2.2) consumes them. The quaternion structure of A_Γ waits on SemisimpleAlgebras Layer 3.
