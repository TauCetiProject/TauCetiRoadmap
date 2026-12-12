<!--tauceti-status:v1 {"roadmap":"GaugeQuiltFieldTheory","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","remaining":"simple connectivity for genus at least two; M(P,δ), its comparison with relationModuli, the smooth symplectic quotient, rank one, line tensoring, rank two","state":"partial"},{"id":"Layer 2","remaining":"evaluation bundles E_g and B_g, tangent spin lifts, delta(E) on bundles, elementary correspondences, orientation lines, gradings","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"75d94549d43ac6f9aeaa2e3213c6abc043be33e5700293b99149d8f73d7185c3","roadmap":"GaugeQuiltFieldTheory","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: GaugeQuiltFieldTheory

This file documents the status of the GaugeQuiltFieldTheory roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The twisted `SU(r)` relation model of Layer 1 (§1.2) is largely built, and two of its three headline theorems are proved: the genus-one point theorem and the centrality of stabilizers. Simple connectivity is still open in genus two and above. Layer 2 has only its group-level spin ingredients. The gauge-theoretic moduli `M(P,δ)`, the bordism category, the Cerf comparison, the quilt categories and the field theory have not begun.

### Named results

- **The genus-one point theorem.** For a primitive `r`-th root of unity `ζ`, the relation `[A,B] = ζ·1` has a solution in `SU(r)` ([`nonempty_relationModuli_genus_one`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/GaugeModuli/RelationModel/GenusOne.html#TauCeti.GaugeModuli.nonempty_relationModuli_genus_one)). Any two solutions are simultaneously conjugate ([`subsingleton_relationModuli_genus_one`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/GaugeModuli/RelationModel/GenusOne.html#TauCeti.GaugeModuli.subsingleton_relationModuli_genus_one)), so the torus moduli is a point. This is the roadmap's `relationModuli_genus_one`, split into its two halves.
- **Centrality of stabilizers.** In every genus, an element of `SU(r)` that fixes a solution of the twisted relation under conjugation lies in the center ([`conjAct_smul_relationSet_eq_self_iff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SurfaceGroup/SpecialUnitary.html#TauCeti.conjAct_smul_relationSet_eq_self_iff)). This is the roadmap's `relationSet_stabilizer_central`, and it makes the effective `PSU(r)` action [free](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SurfaceGroup/SpecialUnitary.html#TauCeti.isCancelSMul_psu_relationSet) (TauCeti#43148).
- **Schur's lemma for twisted solutions.** Every complex matrix commuting with all entries of a solution is scalar ([`exists_eq_smul_one_of_commute_relationSet`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SurfaceGroup/SpecialUnitary.html#TauCeti.exists_eq_smul_one_of_commute_relationSet)). As a consequence, the trace-free infinitesimal stabilizer vanishes.
- **Orientation reversal.** The map `(A_j,B_j) ↦ (B_(g+1−j), A_(g+1−j))` is a homeomorphism from the moduli for `ζ` to the moduli for `ζ⁻¹` ([`relationModuliReverse`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/GaugeModuli/RelationModel/Reversal.html#TauCeti.GaugeModuli.relationModuliReverse)).
- **The doubled spin lift.** The diagonal embedding `A ↦ diag(A, A)` of `SO(k)` lifts to `Spin(2k)` by a unique continuous homomorphism ([`eq_realCliffordSpinDiagonalLift_of_continuous_monoidHom_lift`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/CliffordAlgebra/Spin/Real/DiagonalLift/Basic.html#TauCeti.eq_realCliffordSpinDiagonalLift_of_continuous_monoidHom_lift)). The one-block embedding `A ↦ diag(A, 1)` [admits no continuous lift](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/CliffordAlgebra/Spin/Real/Stabilization/Obstruction.html#TauCeti.not_exists_continuous_lift_realCliffordSpecialOrthogonalBlockSum_mk_one) (TauCeti#43304).

### Notable definitions and infrastructure

- **The relation moduli** [`relationModuli`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/GaugeModuli/RelationModel/Basic.html#TauCeti.GaugeModuli.relationModuli) is the space of tuples satisfying `[A₁,B₁]⋯[A_g,B_g] = ζ·1`, taken modulo conjugation. It is [Hausdorff](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/GaugeModuli/RelationModel/Basic.html#TauCeti.GaugeModuli.instT2SpaceRelationModuli) and [homeomorphic](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/GaugeModuli/RelationModel/Basic.html#TauCeti.GaugeModuli.relationModuliEquivPSUOrbitQuotient) to the orbit space of a proper `PSU(r)` action. It also carries the central-twist action of `H¹(X; μ_r)`, which [fixes the torus point](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/GaugeModuli/RelationModel/GenusOne.html#TauCeti.GaugeModuli.exists_ne_one_centerTwist_smul_eq_self_genus_one) and so is not free. Together these give the free principal `PSU(r)` structure that §2.2 builds its evaluation bundles from.
- **The abstract doubled spin lift** [`diagSpinLift`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CliffordAlgebra/Spin/DiagonalLift/Basic.html#CliffordAlgebra.diagSpinLift) works for any nondegenerate quadratic form. It comes with naturality and an [ordered direct-sum law](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CliffordAlgebra/Spin/DiagonalLift/Basic.html#CliffordAlgebra.diagSpinLift_specialOrthogonalGroupProd), which are the group-level laws §2.2 asks of `δ(E)`.
- **The adjoint representation by rotations** [`specialUnitaryAdjointHom`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Unitary/Adjoint.html#TauCeti.specialUnitaryAdjointHom) realises `U(n)` acting on `su(n)` inside `SO(su(n))`, with scalar kernel. It descends to [`PU(n)`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Unitary/Adjoint.html#TauCeti.projectiveUnitaryAdjointHom), and it is the fibre representation of `E_g = P_g ×_Ad su(r)`.

### Roadmap coverage

Layer 1 is partial. In §1.2 the following are proved:
- the relation set is closed and compact, and the moduli is Hausdorff;
- the moduli is empty on the sphere for `r ≥ 2` and nonempty in every positive genus;
- the reversal, the central twist and its non-freeness, and the non-coprime pillowcase check (`r = 2`, `ζ = 1`, where the torus moduli is not a point);
- the genus-one and stabilizer theorems.

Simple connectivity is proved only at genus one and in rank one. Nothing has landed for §1.1 or §§1.3–1.6, since the fixed-determinant moduli `M(P,δ)` is not yet defined.

Layer 2 is partial at the level of linear groups: the doubled spin lift, the adjoint rotation representation and the free `PSU(r)` action are in place. None of the bundles, tangent spin lifts or correspondences of §§2.1–2.6 have landed.

Layers 0, 3, 4 and 5 are untouched.

## The frontier

- **Simple connectivity in higher genus.** `relationModuli_simplyConnected` for `g ≥ 2` remains. The roadmap's route goes through the comparison with `M(P,δ)` and the Atiyah–Bott stratification, so it waits on §1.1–§1.2's comparison, which the roadmap's own signature file says is not statable at present.
- **The fixed-determinant moduli and its comparison.** §1.1–1.2 still need `M(P,δ)` and the homeomorphism with `relationModuli` through holonomy. This needs HamiltonianReduction R5 and SmoothBundlesConnections B5.
- **Evaluation bundles and `δ(E)` on bundles.** §2.2 needs `E_g`, `B_g` and the stable spin lift `δ(E)` of an ordered double of a bundle. The group-level lift is ready, but the bundle version needs SpinGeometry G4.
- **The decorated bordism category.** Layer 0 has not been started. It depends on GeometricTopology's collars and gluing.
- **Quilt categories and the field theory.** Layers 3–5 have not been started and sit behind all of the above.
