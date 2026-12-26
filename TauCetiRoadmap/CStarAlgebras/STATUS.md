<!--tauceti-status:v1 {"roadmap":"CStarAlgebras","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"simplicity of K(H), heredity of the Pedersen ideal and its identifications for C₀(X) and K(H) (C1.6); possibly parts of C1.3's ideal theory","state":"partial"},{"id":"Layer 2","remaining":"Kadison transitivity and pure states vs irreducible GNS (C2.2); compact-operator representations, primitive ideals, Dauns–Hofmann, the bidual (C2.3–C2.10)","state":"partial"},{"id":"Layer 3","remaining":"Ruan's representation theorem and operator systems (C3.1); cb norm on abstract operator spaces; row and column spaces, MIN and MAX (C3.3)","state":"partial"},{"id":"Layer 4","remaining":"C4.3's worked Choi matrices; Wittstock extension and decomposition, Paulsen similarity (C4.4)","state":"partial"},{"id":"Layer 5","remaining":"general minimal-norm lower bound, tensor products of bounded functionals, operator-space tensor products (C5.3)","state":"partial"},{"id":"Layer 6","remaining":"min = max implies nuclear, bidual and amenability characterisations, Haagerup's Grothendieck inequality, remaining permanence","state":"partial"},{"id":"Layer 7","remaining":"the Choi–Effros theorem itself, Kirchberg's local characterisation of exactness, WEP and LLP, Kirchberg's tensor characterisations","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"f106f2e8a63fca4e8406cb4b400c2c0d342f4c6f4637f6077512eb7c10a77dc9","roadmap":"CStarAlgebras","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: CStarAlgebras

This file documents the status of the CStarAlgebras roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Completely positive maps are the most advanced part of the roadmap. Stinespring, Radon–Nikodym, the multiplicative domain, Choi's criterion and its link to minimal dilations are all in (C4.1–C4.3). Multiplier algebras are essentially finished (C1.7–C1.8), and abstract operator spaces and the ingredients of the Choi–Effros theorem have arrived. Layers 1–7 are all partial. Ruan's theorem, Kadison transitivity and Wittstock theory have not begun, and Layers 8 and 9 are untouched.

### Named results

- **Stinespring's dilation theorem** — every completely positive `φ : A → B(H)` is `V*π(·)V` for a nondegenerate representation `π`, with `‖V‖² = ‖φ‖`, and nonunital domains are included ([`CompletelyPositiveMap.stinespring_nonUnital`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Stinespring/Basic.html#CompletelyPositiveMap.stinespring_nonUnital)).
- **Choi's theorem** — a linear map `M_n(ℂ) → B` into any C⋆-algebra is completely positive exactly when it is `n`-positive, and exactly when its Choi matrix is positive ([`TauCeti.isNPositive_card_iff_map_matrixUnit_nonneg`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/CompletelyPositiveMap/Choi.html#TauCeti.isNPositive_card_iff_map_matrixUnit_nonneg)).
- **Nuclear algebras have a unique tensor norm** — for nuclear `A` and every `B`, the minimal and maximal C⋆-norms agree on `A ⊙ B` ([`TauCeti.minTensorNorm_eq_maxTensorNorm`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/MinTensor/Nuclear.html#TauCeti.minTensorNorm_eq_maxTensorNorm)).
- **Calkin's theorem** — on a separable Hilbert space the only closed ideals of `B(H)` are `0`, the compact operators and `B(H)` ([`TauCeti.eq_bot_or_eq_compactOperatorIdeal_or_eq_top_of_isClosed`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Calkin.html#TauCeti.eq_bot_or_eq_compactOperatorIdeal_or_eq_top_of_isClosed)).
- **Phillips' theorem** — `c₀` is not complemented in `ℓ^∞` ([`lp.not_exists_projection_c0Ideal`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Lp/C0Ideal/NotComplemented.html#lp.not_exists_projection_c0Ideal)). It is proved from [Phillips' lemma](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/AddContent/Phillips.html#TauCeti.tendsto_tsum_norm_addContent_singleton), and it shows that completely positive lifting fails without separability.

### Notable definitions and infrastructure

- **Abstract operator spaces** ([`TauCeti.OperatorSpace`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/OperatorSpace/Basic.html#TauCeti.OperatorSpace)) are matrix norms on all rectangular levels satisfying Ruan's axioms. They pass to subspaces, quotients and completions, and they come with complete contractions, isometries and quotient maps. Ruan's theorem, Wittstock theory and C5.3 need this setting.
- **The maximal C⋆-tensor product** ([`TauCeti.MaxTensorProduct`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/MaxTensor/Product.html#TauCeti.MaxTensorProduct)) has its universal property and carries tensor products of completely positive maps. Kirchberg's theorems will be stated on it.
- **The completely positive lifting toolkit** covers three steps: [matrix-domain lifting](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/CompletelyPositiveMap/Lifting/Matrix.html#CompletelyPositiveMap.exists_lift_of_cstarMatrix), [the perturbation lemma](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/CompletelyPositiveMap/Lifting/Approximation.html#CompletelyPositiveMap.exists_map_eq_norm_sub_lt), and the passage from [approximate liftings to a lifting](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/CompletelyPositiveMap/Lifting/Approximation.html#CompletelyPositiveMap.exists_lift_of_forall_finset) on separable domains.

### Roadmap coverage

- **Layer 1 is partial.**
  - C1.1, C1.2, C1.4, C1.5, C1.7 and C1.8 are done. C1.7 now includes `M(K(H)) ≅ B(H)` with its strong-star strict topology. C1.8 includes [the correspondence with continuous maps](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Multiplier/ZeroAtInfty/ContinuousMap.html#ContinuousMap.compMultiplierEquiv), the properness criterion and its checks.
  - C1.6 has Calkin's theorem and the Pedersen ideal's density, minimality, generation, functoriality and `Ped(B) ⊆ Ped(A)`. Simplicity of `K(H)`, heredity, and the identifications for `C₀(X)` and `K(H)` were not found.
  - For C1.3, it is unclear whether the ideal-lattice part is complete.
- **Layer 2 is partial.** C2.1 is done. C2.2 has irreducible representations, their nondegeneracy, [the scalar-commutant criterion](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Representation/Irreducible.html#NonUnitalStarAlgHom.IsNondegenerate.isIrreducible_iff_centralizer_range) and Schur's lemma. C2.3–C2.10 are absent.
- **Layer 3 is partial.** C3.1 has the definition and its constructions but not Ruan's theorem or operator systems. C3.2 is done for maps between C⋆-algebras; the cb norm and `CB(E, F)` for abstract operator spaces are missing. C3.3 is absent.
- **Layer 4 is partial.** C4.1 and C4.2 are done. C4.3 is done apart from the worked Choi matrices of the transpose, the identity and the depolarising map. C4.4 is absent.
- **Layers 5–7 are partial.**
  - Layer 5: C5.1, C5.4 and C5.5 are mostly in, C5.2 is in part, and C5.3 is absent.
  - Layer 6: C6.1 is done. C6.2 has nuclear ⇒ `min = max`. C6.5 now includes the nuclearity of `K(H)`, and C6.3–C6.4 are absent.
  - Layer 7: C7.1 lacks Kirchberg's local characterisation. C7.2 has every ingredient but the Choi–Effros theorem itself. C7.3–C7.4 are absent.
- **Layers 8 and 9 are untouched.**

## The frontier

- **The Choi–Effros lifting theorem (C7.2).** The theorem itself remains: nuclear completely positive contractions from separable algebras lift. Its matrix-domain, perturbation, approximation and counterexample ingredients are all in. After it come the semisplit corollary and the finite-set approximate liftings for nuclear quotients.
- **Ruan's representation theorem (C3.1).** This needs matrix-ordered spaces, their Choi–Effros realisation and the Paulsen operator system, none of which were found. The cb norm on abstract operator spaces, C3.3 and Wittstock theory (C4.4) build on this layer.
- **Kadison transitivity and pure states (C2.2).** Irreducibility and Schur's lemma are in. Transitivity with the exact norm bound remains, as does the equivalence between pure states and irreducible GNS representations. C2.3 also needs simplicity of `K(H)`.
- **Finishing the Pedersen ideal and `K(H)` (C1.6).** Heredity, `Ped(C₀(X)) = C_c(X)`, `Ped(K(H))` = finite-rank operators and simplicity of `K(H)` remain.
- **The converse characterisations of nuclearity (C6.2).** The claim that `min = max` for all `B` implies nuclearity remains open, and so do the bidual and amenability equivalences. These need VonNeumannAlgebras V13b and C6.3–C6.4.
