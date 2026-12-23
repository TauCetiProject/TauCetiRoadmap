<!--tauceti-status:v1 {"roadmap":"ArithmeticFuchsianGroups","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e","ts":"2026-12-22T14:26:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"finite covolume and cocompactness of Γ(O), covolume formula and normalizers, trace field and envelope, §1.8–1.9, discriminant bounds, finiteness","state":"partial"},{"id":"Layer 2","remaining":"the discrete/dense dichotomy, dense-commensurator arithmeticity and maximality; only §2.0 lemmas and the PGL transfer step are in","state":"partial"},{"id":"Layer 3","remaining":"the full commensurator of Γ₀, the covers and their nonisometry, and isospectrality of the specific covers","state":"partial"}],"readme_sha":"6158ba14ad605126a7fbc1e08765f7804234163480a965ec4ff824abd94fcf89","roadmap":"ArithmeticFuchsianGroups","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e"}-->
# Status: ArithmeticFuchsianGroups

This file documents the status of the ArithmeticFuchsianGroups roadmap up until `205ff03` (2026-12-22T14:26:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** None of the summits is proved: the lattice theorem, Borel's finiteness, Margulis' criterion and the isospectral covers all remain open. Layer 1 has the groups Γ(O), their discreteness and the arithmeticity predicate, but not finite covolume. Layer 2 has only the passage to PGL₂(ℝ). In Layer 3 the finite pair and the isometries of ℍ are in, but the covers are not. Covolumes, the discriminant bounds, the finiteness theorems and the dichotomy have not begun.

### Named results

- **Discreteness of the quaternion groups.** Take an order over the integers of a totally real field, in a quaternion algebra split at exactly one real place. The projective image of its norm-one units is discrete in PSL₂(ℝ) ([`discreteTopology_normOneImage`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Fuchsian/Discrete.html#TauCeti.RealSplitting.discreteTopology_normOneImage)). As a result, every arithmetic group is discrete ([`IsArithmeticFuchsian.discreteTopology`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Fuchsian/Arithmetic.html#Subgroup.IsArithmeticFuchsian.discreteTopology)).
- **Arithmeticity is a commensurability invariant.** A group commensurable with an arithmetic group is itself arithmetic ([`Commensurable.isArithmeticFuchsian_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Fuchsian/Arithmetic.html#Subgroup.Commensurable.isArithmeticFuchsian_iff)). The same holds for conjugates and for finite-index subgroups, and a maximal order always suffices as witness.
- **Independence of the order.** Over a base ring with finite quotients, any two orders give commensurable groups ([`normOneImage_commensurable`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Fuchsian/NormOneImage.html#TauCeti.RealSplitting.normOneImage_commensurable)).
- **The isometries of ℍ are PGL₂(ℝ).** Every map of ℍ that preserves hyperbolic distance is the action of exactly one element of PGL₂(ℝ) ([`existsUnique_pgl_smul_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Isometry.html#Isometry.existsUnique_pgl_smul_eq)). An isometry between hyperbolic quotient spaces lifts to an element of PGL₂(ℝ) that conjugates one group onto the other ([`exists_pgl_lift`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Isometry/Quotient.html#IsometryEquiv.exists_pgl_lift)).
- **The order-32 Gassmann pair.** In the affine group of ℤ/8ℤ, two subgroups of order four meet every conjugacy class equally often ([`almostConjugate_affineLinearSubgroup_affineχ₈Subgroup`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Affine/GassmannPair.html#TauCeti.almostConjugate_affineLinearSubgroup_affineχ₈Subgroup)), but they are not conjugate.

### Notable definitions and infrastructure

- **Real splittings** ([`RealSplitting`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Fuchsian/RealSplitting.html#TauCeti.RealSplitting)) package one split real place, ramification at all the others, and a map to M₂(ℝ). Two splittings at the same place are conjugate by a matrix that is unique up to a real scalar. They also exclude the false cases the roadmap warns about.
- **Arithmetic Fuchsian groups** ([`IsArithmeticFuchsian`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Fuchsian/Arithmetic.html#Subgroup.IsArithmeticFuchsian)) are the roadmap's `IsArithmetic`: some conjugate is commensurable with some Γ(O). This is the hypothesis of §2.1 and the negated hypothesis of Layer 3.
- **PGL₂(ℝ) as a topological group** ([`instTopologicalSpacePGL`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Matrix/GeneralLinearGroup/ProjGenLinGroup.html#Matrix.ProjGenLinGroup.instTopologicalSpacePGL)) carries the quotient topology. In it, PSL₂(ℝ) is an open subgroup of index two. This gives §2.3's transfer: a discrete commensurator in PSL₂(ℝ) stays discrete in PGL₂(ℝ).

### Roadmap coverage

**Layer 1 is partial.**
- §1.1 has real splittings and their conjugacy, the division-algebra consequences, discreteness of Γ(O), and the arithmeticity predicate with its closure properties. It lacks finite covolume, the cocompactness criterion, and the statement that arithmetic groups are lattices.
- §1.2 has only the finite relative index between the groups of two orders.
- §1.3 has the [full preimage in SL₂(ℝ)](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SpecialLinearGroup/Projective.html#Subgroup.liftSL), the square subgroup and the integral-trace order criterion. It lacks the squared-trace field and the trace envelope.
- §1.4 has the index-two inclusion only.
- §§1.3b, 1.5, 1.8 and 1.9 are untouched. A smooth Odlyzko test kernel exists in the tree, but no discriminant bound does.

**Layer 2 is partial.** It has the §2.0 commensurator lemmas and §2.3's discrete transfer, nothing more. §§2.1, 2.2 and 2.4 are untouched.

**Layer 3 is partial.** §3.1 is done: the identification of isometries and their lifting along quotients, stated for the metric quotients. §3.2 is done. A general form of [Sunada's theorem](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Quotient/Isospectral.html#Subgroup.AlmostConjugate.nonempty_linearEquiv_eigenspace_smoothLaplaceBeltrami_quotient) for quotient Laplacians is in the tree, but §3.5 needs it applied to the covers. §§3.3–3.4 wait on Layer 2.

## The frontier

- **Basic theory of a real splitting (§1.8).** Traces and conjugates, signs at the ramified places, the positive unit group, its map to PSL₂(ℝ) and its action on ℍ. It needs only the existing real-splitting API, and nothing for it is in the tree yet.
- **Finite covolume of Γ(O).** With discreteness proved, `isCofinite_normOneImage` lacks only finite covolume, and that would make every arithmetic group a lattice. It needs AdelicAlgebraicGroups §3.4's finiteness of arithmetic quotients. The cocompactness criterion needs the same input.
- **The discrete half of the dichotomy (§2.1).** Now that the predicate exists, `commensurator_discrete_of_not_isArithmetic` would feed straight into the PGL₂(ℝ) transfer and then §2.4's maximality. The nondense-to-discrete step needs LieGroups' closed-subgroup theorem.
- **Squared-trace field and trace envelope (§1.3).** K₀(Γ), A_Γ and their invariance under commensurability are still missing. The quaternion structure of A_Γ waits on SemisimpleAlgebras Layer 3.
- **Covolume formula and discriminant bounds.** §1.2's formula needs Tamagawa number one from EndoscopicTransferAndUnitaryTraceComparison §6.2. Odlyzko's bounds in §§1.3b and 1.5 need only analytic suppliers.
