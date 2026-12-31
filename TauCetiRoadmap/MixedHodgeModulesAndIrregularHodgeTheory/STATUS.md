<!--tauceti-status:v1 {"roadmap":"MixedHodgeModulesAndIrregularHodgeTheory","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac","ts":"2026-12-26T16:54:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"4.1 for D-modules (good filtrations, side change, filtered de Rham); 4.2-4.6 not begun; 4.7 has only the point case","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","remaining":"10.5 Cohen-Macaulay and regularity of leading forms; 10.6 beyond the counts; toric sections in 10.4; 10.1-10.3, 10.7-10.9","state":"partial"}],"readme_sha":"139eed750a740d410c4dbe0bc595eb3956bd42b12599380f7cfde580d401474e","roadmap":"MixedHodgeModulesAndIrregularHodgeTheory","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac"}-->
# Status: MixedHodgeModulesAndIrregularHodgeTheory

This file documents the status of the MixedHodgeModulesAndIrregularHodgeTheory roadmap up until `7e5df54` (2026-12-26T16:54:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No major layer is done. Layer 10 has §10.4 apart from toric sections. It also has both counting halves of the Adolphson–Sperber volume formula, but not the regular-sequence argument that connects them to cohomology. Layer 4 has the module-theoretic part of §4.1 and the point case of §4.7. Hodge modules, the Betti side, the exponential operations, the projector Π and the Deligne filtration have not begun.

### Named results

- **Kouchnirenko's dimension count** — if n forms of Newton degree one form a weakly regular sequence on the Newton-graded ring, the quotient by them has dimension n! · vol(Δ(φ)). This is §10.5(c), with the regularity still a hypothesis ([`finrank_quotient_ofList_of_isWeaklyRegular`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Laurent/Newton/RegularSequence.html#TauCeti.LaurentRing.NewtonGraded.finrank_quotient_ofList_of_isWeaklyRegular)).
- **The twisted de Rham complex of the torus is a Koszul complex** — in the basis dlog x_J, d + dφ∧ is the Koszul differential of the twisted Euler operators θ_i + θ_i(φ) ([`sum_koszulCochainDifferential_twistedEuler_smul_dlog`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Laurent/KaehlerDifferential.html#TauCeti.LaurentRing.sum_koszulCochainDifferential_twistedEuler_smul_dlog)).
- **The Newton filtration has the volume as its leading coefficient** — rank F_a / aⁿ → vol(Δ(φ)), with ℤⁿ of covolume one ([`tendsto_finrank_newtonFiltration_div_pow`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Laurent/LatticeCount.html#TauCeti.LaurentRing.tendsto_finrank_newtonFiltration_div_pow)).
- **Yu's form of Newton nondegeneracy** — over a real algebra and in finitely many variables, the definition is equivalent to also asking that each face polynomial vanish at the common zeros of its Euler derivatives ([`isNewtonNondegenerate_iff_not_exists_aeval_facePolynomial_eq_zero`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Laurent/Nondegenerate.html#TauCeti.LaurentRing.isNewtonNondegenerate_iff_not_exists_aeval_facePolynomial_eq_zero)).
- **Compatible subspaces are split by a common basis** — a finite family of subspaces generates a distributive lattice exactly when some basis spans each member. This is Saito's notion of compatibility in §4.1 ([`isLatticeCompatible_iff_exists_linearIndepOn`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Basis/Compatible.html#TauCeti.isLatticeCompatible_iff_exists_linearIndepOn)).

### Notable definitions and infrastructure

- **The Newton-graded ring** ([`NewtonGraded`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Laurent/Newton/Graded.html#TauCeti.LaurentRing.NewtonGraded)) is the associated graded ring of the [Newton filtration](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Laurent/Newton/Polytope.html#TauCeti.LaurentRing.newtonFiltration) of the cone algebra. It has a monomial basis, and in it x^m · x^{m′} vanishes unless the Newton height is additive on the pair.
- **Interchange of iterated graded pieces** ([`gradedPieceInducedFiltrationComm`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/Filtration/Interchange.html#TauCeti.GradedPiece.gradedPieceInducedFiltrationComm)) gives gr^G gr^F ≅ gr^F gr^G for two filtrations, and the analogue for three compatible filtrations. This is the device §4.7 needs for F, W and V.
- **Newton nondegeneracy and convenience** ([`IsNewtonNondegenerate`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Laurent/Nondegenerate.html#TauCeti.LaurentRing.IsNewtonNondegenerate), [`IsConvenient`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Laurent/Newton/Polytope.html#TauCeti.LaurentRing.IsConvenient)) are the hypotheses of §10.6. They are tested on ∑(x_i + x_i⁻¹) and on the degenerate (x + y)².

### Roadmap coverage

**Layer 10 is partial.**
- §10.4 is done except for one comparison: matching the Newton pieces with the toric sections H⁰(X_Σ, O(⌊aP⌋)).
- §10.5 has the graded ring and the dimension of its quotient by a regular sequence. It lacks the Cohen–Macaulay property and the regularity of the leading forms of the θ_i φ.
- §10.6 has the lattice-point asymptotics and the case φ = x.
- §§10.1–10.3 and 10.7–10.9 are untouched.

**Layer 4 is partial.**
- §4.1 has the following for ℤ-filtered modules: the Rees module, its strictness criterion, the fact that [exactness on every step is exactness of Rees maps](https://taucetiproject.org/docs/TauCeti/Algebra/Module/Filtration/Rees.html#TauCeti.ReesModule.exact_map_iff), compatible families with both README checks, and the interchange isomorphisms. The index has no good filtrations of D-modules and no side change.
- §4.7 has only the point case: simultaneous strictness for F and the complexified W on mixed Hodge structures.
- The index has no V-filtration and no Hodge modules, so §§4.2–4.6 have not begun.

**Layers 1, 2, 3, 5, 6, 7, 8 and 9 are untouched.** The index has no perverse sheaves, variations of mixed Hodge structure, exponential mixed Hodge structures or Deligne filtration.

## The frontier

- **Kouchnirenko's regularity (§10.5)**: under nondegeneracy and full dimension, the leading forms of θ_1 φ, …, θ_n φ in the Newton-graded ring must be shown to form a regular sequence. That requires the ring's Cohen–Macaulay property via the face algebras. The index has normality of saturated semigroup algebras, but no Hochster theorem.
- **The Adolphson–Sperber theorem (§10.6)**: once regularity is in, the dimension count gives n! · vol(Δ(φ)) for the graded quotient. Two steps remain: graded acyclicity outside degree n, and the filtered comparison of the cone and Laurent complexes with its E₁-degeneration.
- **Toric sections in §10.4**: the Newton pieces must be identified with H⁰(X_Σ, O(⌊aP⌋)). The index has normal fans only for Delzant polytopes and no sections of toric line bundles (AnalyticToricGeometryPartII §§0.3, 0.8).
- **The D-module half of §4.1**: Rees modules over R_F D_X for good filtrations, side change, and the shifted filtered de Rham complex of a D-module. The index's [filtered de Rham complex](https://taucetiproject.org/docs/TauCeti/RingTheory/Connection/CochainComplex.html#TauCeti.ModuleConnection.filteredDeRhamComplex) covers only connections with a Griffiths-transversal filtration. This needs SpringerResolutionAndCharacteristicCycles §§8.1–8.4.
- **Layer 1, the Betti side**: constructible complexes with six operations, perverse sheaves, nearby cycles and regular Riemann–Hilbert. All of Saito's theory waits on this layer.
