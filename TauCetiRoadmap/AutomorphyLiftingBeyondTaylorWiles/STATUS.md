<!--tauceti-status:v1 {"roadmap":"AutomorphyLiftingBeyondTaylorWiles","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"local system O(ψ) on Y(K), Hecke and diamond operators, Hecke algebras T_{Q,ψ}, residual independence/duality, Serre modularity; §0.4 and §0.1 exist only abstractly","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"Γ_c¹ and Φ_c, number-field amalgams H_a¹ (§3.2), correspondences of §3.3, squared operator on cohomology, §§3.5–3.9; §§3.1 and 3.4 exist only abstractly","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"ddc783865778ad2d98dcb98285ae65ac8da4ace43ba2331261e351a2e6e7109f","roadmap":"AutomorphyLiftingBeyondTaylorWiles","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: AutomorphyLiftingBeyondTaylorWiles

This file documents the status of the AutomorphyLiftingBeyondTaylorWiles roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap is at its foundations, and everything in place is abstract: the Taylor–Wiles projector (§0.4), projective Iwahori characters (§0.1), the invariants theorem behind §3.1, and the tree cohomology and chain-level squared operator behind §3.4. None of it is yet specialised to Hecke algebras, local systems or arithmetic groups. Nothing has landed toward the deformation data, Conjecture B, patching or the automorphy application.

### Named results

- **The Taylor–Wiles projector cuts out the localization at `m_Q`** — when each `q x (a x)` is a unit and the residual eigenvalues of every `V x` are roots of `(X − a x) · q x`, `e_Q M` is the localization `M_{m_Q}` ([`Ideal.isLocalizedModule_smulTopRetraction_taylorWilesProjector_taylorWilesIdeal`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/FactorialPower/TaylorWiles.html#Ideal.isLocalizedModule_smulTopRetraction_taylorWilesProjector_taylorWilesIdeal)).
- **The Mayer–Vietoris sequence of a group acting on a tree** — if the augmented chain sequence of a `G`-graph is short exact, then `Hⁿ(G, M) → ∏ Hⁿ(G_v, M) → ∏ Hⁿ(G_e, M) → Hⁿ⁺¹(G, M)` is a long exact sequence. Its middle map is the difference of restrictions ([`Rep.exact_resStabilizers_stabilizerDiff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/Tree.html#Rep.exact_resStabilizers_stabilizerDiff)). This is the tree-and-Shapiro derivation that §3.4 asks for.
- **The Lyndon sequence of an amalgamated product** — for `G = K₀ ∗_H K₁`, a pair of classes on the factors comes from `Hⁿ(G, M)` exactly when its restrictions to `H` agree ([`Rep.exact_amalgamRes_amalgamDiff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/PushoutI/Lyndon.html#Rep.exact_amalgamRes_amalgamDiff)). It [commutes with double-coset maps](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/PushoutI/Lyndon/DoubleCoset.html#groupCohomology.amalgamδ_doubleCosetTerm), the abstract shape of §3.4's Hecke equivariance.
- **Restriction to a normal subgroup of invertible index** — if `[G : N]` acts invertibly on `A`, restriction identifies `Hⁿ(G, A)` with the `G ⧸ N`-invariants of `Hⁿ(N, A)` ([`TauCeti.groupCohomology.restrictionInvariantsEquiv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/Corestriction/Normal.html#TauCeti.groupCohomology.restrictionInvariantsEquiv)). This is §3.1's `H*(Γ_c, M_c) ≅ H*(Γ_c¹, M_c)^{Φ_c}`, in abstract form.
- **The projective Iwahori quotient is the residue torus modulo scalars** — Iw/Iw₁ is `(R/I)^×ⁿ` modulo constant tuples ([`TauCeti.ProjUpperTriangularCongruenceSubgroup.quotientEquiv`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/ProjGenLinGroup/Iwahori.html#TauCeti.ProjUpperTriangularCongruenceSubgroup.quotientEquiv)).

### Notable definitions and infrastructure

- **The Taylor–Wiles projector and maximal ideal** — [`Ideal.taylorWilesProjector`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/FactorialPower/TaylorWiles.html#Ideal.taylorWilesProjector) is the factorial idempotent `lim_n (∏_{x ∈ Q} q x (V x))^{n!}`; once `T_{Q,ψ}` exists, §0.4 should only need to specialise it.
- **The projective Iwahori character** — [`TauCeti.ProjUpperTriangularCongruenceSubgroup.diagChar`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/ProjGenLinGroup/Iwahori.html#TauCeti.ProjUpperTriangularCongruenceSubgroup.diagChar) is the character ψ through which the Iwahori level will act on O(ψ).
- **The two-step non-backtracking chain map** — [`TauCeti.graphTwoStepChainMap`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Rep/Permutation/NonBacktracking.html#TauCeti.graphTwoStepChainMap) is §3.4's squared operator on the augmented chain sequence of a bipartitely oriented graph. It is what will carry `U_{x²}` across the Lyndon sequence.

### Roadmap coverage

Layer 0 is partial. §0.4 is done for an abstract commutative algebra; its specialisation to `T_{Q,ψ}` and its commuting with diamond operators are missing. §0.1 has its group-theoretic input, but the local system O(ψ) on Y(K), its duality and its change of level do not exist. §§0.2, 0.3, 0.5 and 0.6 have not begun.

Layer 3 is partial and all of it is abstract. §3.1 has the invariants theorem. §3.4 has the tree Mayer–Vietoris sequence, the amalgam Lyndon sequence with double-coset compatibility, and the squared operator at chain level. For §3.2, only the `F = ℚ` principal-level case exists: [`Γ_N(ℤ[1/p])` is an amalgam](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/Amalgam.html#TauCeti.lift_gammaAwayVertexHom_bijective) of two copies of `Γ(N)`. Still missing are the determinant kernels `Γ_c¹` and quotients `Φ_c`, the component-indexed number-field amalgams of §3.2, and the correspondences of §3.3. So are the operator's effect on cohomology and §§3.5–3.9.

Layers 1, 2, 4 and 5 are untouched.

## The frontier

- **The squared operator on cohomology (§3.4).** Induce the two-step chain map on the tree Mayer–Vietoris sequence and normalise it by `q⁻²`. Then show that localization where `U_{x²} − 1` is invertible kills the amalgam terms. Identifying it with `p_{1*} c_{s_x²} p_2^*` also needs §0.2.
- **Arithmetic amalgams and determinant kernels (§§3.1–3.2).** Define `Γ_c¹ ⊂ Γ_c` and `Φ_c`, and the groups `H_a¹` with their vertex and edge stabilizers at every component, beyond the principal case over ℚ. This needs ArithmeticLocallySymmetricSpaces ALS.0.7, the local tree of ReductiveGroupsPartII RG2.2.4 and strong approximation for SL₂.
- **The local system O(ψ) (§0.1).** Build the rank-one local system on Y(K) from the existing characters, with its duality and change of level. This waits on ArithmeticLocallySymmetricSpaces ALS.1.1 and ALS.1.2.
- **Hecke data at Taylor–Wiles level (§§0.2–0.3, 0.5).** This covers `T_{α,k}`, `V_x`, the diamond operators, and `T^an_{Q,ψ}` and `T_{Q,ψ}`. It is blocked on the Hecke correspondences of ArithmeticLocallySymmetricSpaces and on IntegralHeckeAndGaloisDeterminants.
- **Deformation data, Conjecture B and patching (Layers 1, 2, 4, 5).** A rank-two [Taylor–Wiles datum](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/TaylorWilesDatum.html#TauCeti.GaloisRep.TaylorWilesDatum) exists elsewhere in the library. The `n`-dimensional standing data, the rings of type `S_Q`, Conjecture B and the patching data are absent, waiting on GlobalGaloisDeformations, LocalGaloisDeformationRings and DeformationAndDerivedPatchingAlgebra.
