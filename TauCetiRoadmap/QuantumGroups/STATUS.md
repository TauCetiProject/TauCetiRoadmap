<!--tauceti-status:v1 {"roadmap":"QuantumGroups","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"normed C*-categories, standard conjugates and fiber functors (§0.1); the Temperley–Lieb comparison functor and its kernel (§0.2)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"analytic Hopf core, F in Hom(u,S²u), Plancherel and modular characters, duals and Kac type, Tomita comparison","state":"partial"},{"id":"Layer 4","remaining":"universal and reduced completions (§4.2) and coamenability (§4.3)","state":"partial"},{"id":"Layer 5","remaining":"bounded C*-presentation of SUq(2), coefficient criterion, SU_1(2) = C(SU(2)), free orthogonal quantum groups","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"dual compatibility of Clebsch–Gordan and 6j maps beyond the trivial channel; the SUq(2) monoidal equivalence of §8.6","state":"partial"}],"readme_sha":"d5c679700da55ed4b8231e3cbe79ff189833d0469ecc3069e0ded3cdd4e0513c","roadmap":"QuantumGroups","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: QuantumGroups

This file documents the status of the QuantumGroups roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebraic theory is nearly complete. Generic U_q(sl₂) in Layer 8 lacks only full dual compatibility of its Clebsch–Gordan maps and the monoidal equivalence with SUq(2). Algebraic compact type (§4.1) now has all three headline theorems. The C*-algebraic side has barely begun: Layers 0, 3 and 5 have only their algebraic or sign-theoretic pieces, and Layers 1, 2, 6 and 7 are untouched.

### Named results

- **Classification and complete reducibility for U_q(sl₂)** — at a generic parameter, every finite-dimensional simple module is [exactly one signed ladder module L_m^ε](https://taucetiproject.org/docs/TauCeti/QuantumGroups/UqSl2/SimpleClassification.html#TauCeti.UqSl2.existsUnique_linearEquiv_ladderModule), and every finite-dimensional module is [semisimple](https://taucetiproject.org/docs/TauCeti/QuantumGroups/UqSl2/CompleteReducibility.html#TauCeti.UqSl2.isSemisimpleModule_of_finiteDimensional).
- **The Biedenharn–Elliott pentagon identity** — the 6j symbols are the change-of-decomposition entries of the explicit [quantum Clebsch–Gordan isomorphism](https://taucetiproject.org/docs/TauCeti/QuantumGroups/UqSl2/ClebschGordan/Basic.html#TauCeti.UqSl2.clebschGordanEquiv), taken under the actual associator. They [satisfy the pentagon relation](https://taucetiproject.org/docs/TauCeti/QuantumGroups/UqSl2/ClebschGordan/Pentagon.html#TauCeti.UqSl2.sixJ_pentagon) on fourfold products.
- **The Dijkhuizen–Koornwinder compact-type equivalence** — a complex Hopf *-algebra [admits an algebraic Haar functional exactly when the coefficients of its finite unitary comodules span it](https://taucetiproject.org/docs/TauCeti/Algebra/HopfAlgebra/Integral/CompactType.html#TauCeti.compactType_iff) (TauCeti#41196).
- **The modular automorphism of Haar** — there is [exactly one algebra automorphism θ with h(ab) = h(bθ(a))](https://taucetiproject.org/docs/TauCeti/Algebra/HopfAlgebra/Integral/ModularAutomorphism.html#TauCeti.haar_modular_automorphism). On a unitary coefficient matrix it [acts as θ(u) = FuF](https://taucetiproject.org/docs/TauCeti/Algebra/HopfAlgebra/Integral/ModularAutomorphism.html#TauCeti.AlgebraicHaar.map_modularAut_coefficientMatrix).
- **The Kac equivalence** — the algebraic Haar functional is a [trace exactly when the antipode is involutive](https://taucetiproject.org/docs/TauCeti/Algebra/HopfAlgebra/Integral/Kac.html#TauCeti.haar_trace_iff_antipode_involutive).

### Notable definitions and infrastructure

- **Algebraic Haar functionals and Schur orthogonality** ([`AlgebraicHaar`](https://taucetiproject.org/docs/TauCeti/Algebra/HopfAlgebra/Integral/Haar.html#TauCeti.AlgebraicHaar)): normalized, two-sided invariant and positive. They are faithful and satisfy [weighted Schur orthogonality](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Comodule/Unitary/Orthogonality.html#TauCeti.AlgebraicHaar.schur_orthogonality) with a unique positive matrix F̃, normalized by Tr F̃ = Tr F̃⁻¹. This is §3.1's orthogonality theory, done algebraically; the Layer 4 headlines rest on it.
- **SUq(2) as a Hopf *-algebra** ([`OqSL2`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/OqSL2/Basic.html#TauCeti.OqSL2)): the presented coordinate algebra O_q(SL₂). For real q it has the [SUq(2) star structure](https://taucetiproject.org/docs/TauCeti/QuantumGroups/OqSL2/Star.html#TauCeti.OqSL2.instStarRing). The fundamental matrix [[α, −qγ*], [γ, α*]] is [unitary exactly when the five SUq(2) relations hold](https://taucetiproject.org/docs/TauCeti/QuantumGroups/OqSL2/Star.html#TauCeti.OqSL2.isSUq2Pair_iff_mem_unitary). Star maps out of the algebra are classified by [pairs satisfying those relations](https://taucetiproject.org/docs/TauCeti/QuantumGroups/OqSL2/Star.html#TauCeti.OqSL2.starLiftEquiv).
- **The Hopf pairing of U_q(sl₂) with O_q(SL₂)** ([`hopfPairing`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/OqSL2/Pairing.html#TauCeti.UqSl2.hopfPairing)): it satisfies both pairing equations, intertwines the antipodes, and is [unique given its values on the fundamental matrix](https://taucetiproject.org/docs/TauCeti/QuantumGroups/OqSL2/Pairing.html#TauCeti.UqSl2.eq_hopfPairing). Under §8.6's normalization those values are [the action on L₁⁺ in its orthonormal basis](https://taucetiproject.org/docs/TauCeti/QuantumGroups/UqSl2/FundamentalRep.html#TauCeti.UqSl2.fundamentalRep_eq_toMatrixAlgEquiv_normalizedBasis). 

### Roadmap coverage

Layers 1, 2, 6 and 7 are untouched: there are no C*-bialgebras, analytic corepresentations or reconstruction.

Four layers are partial:

- **Layer 0.** It has [signed cups](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Dagger/SignedCup.html#TauCeti.IsSignedCup) in dagger monoidal categories, with [sign invariance on simple objects](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Dagger/SignedCup.html#TauCeti.IsSignedCup.sign_eq_of_simple), and the [signed transport of Temperley–Lieb Markov traces](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Sign.html#TauCeti.TemperleyLieb.signTraceOfAddEqZero). It lacks normed C*-categories, standard conjugates, fiber functors and the comparison functor Φ_R.
- **Layer 3.** It has §3.1's orthogonality relations, proved for algebraic Haar functionals. It lacks the analytic Hopf core, F ∈ Hom(u, S²u), Plancherel theory and the Tomita comparison.
- **Layer 4.** §4.1's three headlines are proved. Whether every equivalent condition the README lists is stated is unclear. §§4.2–4.3 are untouched.
- **Layer 5.** It has the algebraic core of SUq(2): the presentation equivalence, the coproduct and the antipode values. It lacks the bounded C*-presentation, the coefficient criterion, the comparison SU₁(2) ≃ C(SU(2)) and the free orthogonal quantum groups.

Layer 8 is done except for two items:

- **§8.5:** the [character map's image](https://taucetiproject.org/docs/TauCeti/QuantumGroups/UqSl2/RepresentationRing.html#TauCeti.UqSl2.coe_range_repRingCharacter) is now identified. Dual compatibility of the Clebsch–Gordan maps is proved only on the trivial channel, and not for the 6j maps.
- **§8.6:** it has the metrics and the pairing but not the monoidal equivalence.

§8.7 is closed by an [isomorphism with the highest-weight module L(m)](https://taucetiproject.org/docs/TauCeti/QuantumGroups/UqSl2/ClassicalSpecialization/HighestWeight.html#TauCeti.UqSl2.ClassicalLadder.equivIrreducibleQuotient) that keeps the ladder normalization.

## The frontier

- **Dual compatibility of Clebsch–Gordan and 6j maps (§8.5).** Evaluation and coevaluation of L_m^ε's right dual already [match the trivial channel](https://taucetiproject.org/docs/TauCeti/QuantumGroups/UqSl2/ClebschGordan/Dual.html#TauCeti.UqSl2.tensorMap_hopfDualEquiv_symm_dualCoeval). It remains to show that every inclusion and every recoupling commutes with the rigid structure.
- **The SUq(2) comparison (§8.6).** Extend the pairing to all finite coefficients and intertwiners, check star compatibility, and build the monoidal equivalence between positive-K modules and SUq(2)'s finite unitary corepresentations. The README phrases this equivalence against Layers 5 and 7.
- **SUq(2) as a compact matrix quantum group (§5.1).** It needs the bounded universal C*-presentation, cancellation, the monomial basis and SU₁(2) ≃ C(SU(2)), and it depends on CStarAlgebras C1–C5.
- **Universal and reduced completions (§4.2), then coamenability (§4.3).** The algebraic input is ready. The analytic prerequisites in CStarAlgebras, HilbertModules and VonNeumannAlgebras are not.
- **The Temperley–Lieb comparison (§0.2).** Build Φ_R from a signed cup and identify its kernel with the trace radical. This needs §0.1's C*-tensor categories.
