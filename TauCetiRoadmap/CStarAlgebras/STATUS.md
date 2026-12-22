<!--tauceti-status:v1 {"roadmap":"CStarAlgebras","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175","ts":"2026-12-15T13:40:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"simplicity of K(H) and the Pedersen ideal (C1.6), rest of C1.3's ideal theory, parts of C1.7, commutative multiplier morphisms (C1.8)","state":"partial"},{"id":"Layer 2","remaining":"Kadison transitivity, compact-operator representations, primitive ideals, Dauns–Hofmann, the bidual and open projections (C2.2–C2.10)","state":"partial"},{"id":"Layer 3","remaining":"abstract operator spaces and Ruan's theorem (C3.1); row and column spaces, MIN and MAX (C3.3)","state":"partial"},{"id":"Layer 4","remaining":"Kraus operators via the minimal Stinespring dilation and C4.3's examples; Wittstock extension and decomposition, Paulsen similarity (C4.4)","state":"partial"},{"id":"Layer 5","remaining":"general minimal-norm lower bound, tensor products of bounded functionals, operator-space tensor products (C5.3)","state":"partial"},{"id":"Layer 6","remaining":"tensor, bidual and amenability characterisations of nuclearity, Haagerup's Grothendieck inequality, remaining permanence","state":"partial"},{"id":"Layer 7","remaining":"Kirchberg's local characterisation of exactness, Choi–Effros lifting, WEP and LLP, Kirchberg's tensor characterisations","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"f106f2e8a63fca4e8406cb4b400c2c0d342f4c6f4637f6077512eb7c10a77dc9","roadmap":"CStarAlgebras","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175"}-->
# Status: CStarAlgebras

This file documents the status of the CStarAlgebras roadmap up until `414a5ac` (2026-12-15T13:40:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The theory of completely positive maps between C⋆-algebras and on matrix algebras is essentially complete. Stinespring, Radon–Nikodym, the multiplicative domain and now Choi's criterion with Kraus decompositions are all in (C4.1–C4.3). Layers 1–7 are partial, operator spaces and Wittstock theory have not begun, and Layers 8 and 9 are untouched.

### Named results

- **Stinespring's dilation theorem**: every completely positive `φ : A → B(H)` is `V*π(·)V` for a nondegenerate representation `π`, with `‖V‖² = ‖φ‖`, nonunital domains included ([`CompletelyPositiveMap.stinespring_nonUnital`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Stinespring/Basic.html#CompletelyPositiveMap.stinespring_nonUnital)). Minimal dilations are [unique up to unitary equivalence](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Stinespring/Uniqueness.html#CompletelyPositiveMap.existsUnique_unitary_of_minimal).
- **Arveson's Radon–Nikodym theorem**: the completely positive maps below `φ` are exactly `a ↦ V*Tπ(a)V` for a unique positive contraction `T` in the commutant of the minimal dilation ([`CompletelyPositiveMap.cp_radonNikodym`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Stinespring/RadonNikodym.html#CompletelyPositiveMap.cp_radonNikodym)).
- **Choi's theorem**: for `φ : M_n(ℂ) → M_m(ℂ)`, complete positivity, `n`-positivity, positivity of the Choi matrix and being a Kraus map are equivalent ([`LinearMap.isNPositive_choiMatrix_tfae`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/CompletelyPositiveMap/Choi.html#LinearMap.isNPositive_choiMatrix_tfae)). The minimal number of Kraus operators is the rank of the Choi matrix ([`TauCeti.exists_krausMap_eq_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/CompletelyPositiveMap/Choi.html#TauCeti.exists_krausMap_eq_iff)).
- **Calkin's theorem**: on a separable Hilbert space the only closed ideals of `B(H)` are `0`, the compact operators and `B(H)` ([`TauCeti.eq_bot_or_eq_compactOperatorIdeal_or_eq_top_of_isClosed`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Calkin.html#TauCeti.eq_bot_or_eq_compactOperatorIdeal_or_eq_top_of_isClosed)), so the Calkin algebra [is simple](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Calkin.html#TauCeti.CalkinAlgebra.isSimpleRing).
- **Nuclear C⋆-algebras are exact**, with or without a unit ([`TauCeti.CStarAlgebra.IsNuclear.isExact`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/MinTensor/Exact/Nuclear.html#TauCeti.CStarAlgebra.IsNuclear.isExact)).

### Notable definitions and infrastructure

- **The maximal C⋆-tensor product** ([`TauCeti.MaxTensorProduct`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/MaxTensor/Product.html#TauCeti.MaxTensorProduct)) has its universal property and preserves quotient exact sequences. With [`‖·‖_min ≤ ‖·‖_max`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/MinTensor/Norm.html#TauCeti.minTensorNorm_le_maxTensorNorm), it is where the tensor characterisation of nuclearity and Kirchberg's theorems will be stated.
- **Nuclear completely positive maps** ([`CompletelyPositiveMap.IsNuclearContraction`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/CompletelyPositiveMap/Nuclear.html#CompletelyPositiveMap.IsNuclearContraction)) are point-norm limits of completely positive factorisations through matrix algebras. Both nuclearity and nuclear embeddability are defined from them.
- **Quasicentral approximate units**: every closed ideal [has one](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/ApproximateUnit/Quasicentral.html#TwoSidedIdeal.isQuasicentralApproximateUnit_quasicentralApproximateUnit). The Choi–Effros lifting theorem needs them.

### Roadmap coverage

- **Layer 1 is partial.** C1.1 and C1.2 are done, including the `C[0,1]` example: `√t` lies in the closure of the principal ideal of `t` but [not in the ideal itself](https://taucetiproject.org/docs/TauCeti/Examples/Analysis/CStarAlgebra/Unitization.html#TauCeti.UnitizationExample.sqrtCoord_notMem_span_coord). C1.4 and C1.5 are in, and so is most of C1.7. C1.3 has [nonunital Gelfand duality](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/GelfandDuality.html#TauCeti.nonUnitalGelfandStarTransform), but it is not clear that its ideal-lattice part is complete. C1.6 has Calkin's theorem, but neither simplicity of `K(H)` nor the Pedersen ideal was found. C1.8 is absent.
- **Layer 2 is partial.** C2.1 is done, and the universal GNS representation [is faithful](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/GNS/Universal.html#TauCeti.gnsUniversalRepresentation_injective). Irreducible representations, primitive ideals and the bidual (C2.2–C2.10) are absent.
- **Layer 3 is partial.** Only C3.2 is in, and only for maps between C⋆-algebras. Abstract operator spaces (C3.1) and C3.3 are absent.
- **Layer 4 is partial.** C4.1 and C4.2 are done. C4.3 is done apart from its link to the minimal Stinespring dilation and its worked examples. Wittstock theory (C4.4) is absent.
- **Layers 5–7 are partial.** C5.1, C5.4 and C5.5 are mostly in, C5.2 is in part, and C5.3 is absent. C6.1 is done. C6.5 is partial, and `‖·‖_min = ‖·‖_max` is known only [on `C(X) ⊙ B`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/MinTensor/ContinuousMap/Basic.html#TauCeti.minTensorNorm_eq_maxTensorNorm_of_continuousMap). C7.1 has nuclear ⇒ exact and the permanence properties but lacks Kirchberg's local characterisation. C6.2–C6.4 and C7.2–C7.4 are absent.
- **Layers 8 and 9** are untouched.

## The frontier

- **Finishing C4.3.** Kraus operators should be related to the minimal Stinespring dilation. The roadmap's Choi matrices of the transpose, the identity and the completely depolarising map are still missing.
- **Operator spaces and Ruan's theorem (C3.1).** This is the main missing foundation. Wittstock theory and the operator-space tensor products of C5.3 both depend on it.
- **Wittstock extension and Paulsen similarity (C4.4).** The operator-system `2 × 2` trick and the extension theorem remain. The factorisation `u = V*π(·)W` can then be built from Stinespring. It needs C3.1.
- **The characterisations of nuclearity (C6.2).** The next step is `A ⊗max B = A ⊗min B` for nuclear `A`, and the converse; so far this is known only for commutative `A`. The bidual and amenability equivalences also need C2.8 and C6.3–C6.4.
- **The Choi–Effros lifting theorem (C7.2).** Quasicentral approximate units and nuclear maps are in. Matrix-domain lifting, the perturbation lemma and the separable lifting theorem remain.
