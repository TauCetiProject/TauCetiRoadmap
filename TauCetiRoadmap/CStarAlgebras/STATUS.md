<!--tauceti-status:v1 {"roadmap":"CStarAlgebras","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4","ts":"2026-12-06T04:36:03Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"C[0,1] maximal-ideal example, rest of nonunital Gelfand duality, compact operators, Calkin algebra and Pedersen ideal, commutative multiplier morphisms","state":"partial"},{"id":"Layer 2","remaining":"Kadison transitivity, compact-operator representations, primitive ideals, Dauns–Hofmann, the bidual and open projections (C2.2–C2.10)","state":"partial"},{"id":"Layer 3","remaining":"abstract operator spaces and Ruan's theorem, operator-space structure on CB(E,F), row and column spaces, MIN and MAX","state":"partial"},{"id":"Layer 4","remaining":"Choi's criterion and minimal Kraus number (C4.3); Wittstock extension and decomposition, Paulsen similarity (C4.4)","state":"partial"},{"id":"Layer 5","remaining":"general minimal-norm lower bound, tensor products of bounded functionals, operator-space tensor products (C5.3)","state":"partial"},{"id":"Layer 6","remaining":"tensor, bidual and amenability characterisations of nuclearity, Haagerup's Grothendieck inequality, remaining permanence","state":"partial"},{"id":"Layer 7","remaining":"Kirchberg's local characterisation of exactness, Choi–Effros lifting, WEP and LLP, Kirchberg's tensor characterisations","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"8a8fbc6233d4fa9fb85af43392a828d6fe0d3f0b2017574c4cc1d66413b0515a","roadmap":"CStarAlgebras","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4"}-->
# Status: CStarAlgebras

This file documents the status of the CStarAlgebras roadmap up until `c84fe6f` (2026-12-06T04:36:03Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The dilation theory of completely positive maps is in place: C4.1 and C4.2, with Stinespring, Radon–Nikodym and the multiplicative domain, look complete. Layers 1–7 are partial, and Layers 8 and 9 have not begun.

### Named results

- **Stinespring's dilation theorem.** Every completely positive map `φ : A → B(H)` has the form `V*π(·)V` for a nondegenerate representation `π`, with `‖V‖² = ‖φ‖`. Nonunital domains are included ([`CompletelyPositiveMap.stinespring_nonUnital`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Stinespring/Basic.html#CompletelyPositiveMap.stinespring_nonUnital)), and minimal dilations are [unique up to unitary equivalence](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Stinespring/Uniqueness.html#CompletelyPositiveMap.existsUnique_unitary_of_minimal).
- **Arveson's Radon–Nikodym theorem.** The completely positive maps `ψ` with `ψ ≤ φ` are exactly `a ↦ V*Tπ(a)V` for a unique positive contraction `T` in the commutant of the minimal dilation ([`CompletelyPositiveMap.cp_radonNikodym`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Stinespring/RadonNikodym.html#CompletelyPositiveMap.cp_radonNikodym)).
- **Choi's multiplicative-domain theorem.** If a unital 2-positive map attains equality in the Schwarz inequality at `a`, then it is multiplicative against `a` ([`TauCeti.IsNPositive.map_mul_of_map_star_mul_self_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/CompletelyPositiveMap/MultiplicativeDomain.html#TauCeti.IsNPositive.map_mul_of_map_star_mul_self_eq)). Only 2-positivity is assumed, not complete positivity.
- **Arveson's quasicentral approximate units.** Every closed two-sided ideal has a positive contractive approximate unit that asymptotically commutes with the whole algebra ([`TwoSidedIdeal.isQuasicentralApproximateUnit_quasicentralApproximateUnit`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/ApproximateUnit/Quasicentral.html#TwoSidedIdeal.isQuasicentralApproximateUnit_quasicentralApproximateUnit)). The Choi–Effros lifting theorem needs it.
- **Nuclear C⋆-algebras are exact.** This holds with or without a unit ([`TauCeti.CStarAlgebra.IsNuclear.isExact`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/MinTensor/Exact/Nuclear.html#TauCeti.CStarAlgebra.IsNuclear.isExact)).

### Notable definitions and infrastructure

- **The maximal C⋆-tensor product** ([`TauCeti.MaxTensorProduct`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/MaxTensor/Product.html#TauCeti.MaxTensorProduct)) is the completion in the supremum over commuting pairs of representations. It has its universal property and preserves quotient exact sequences. With [`‖·‖_min ≤ ‖·‖_max`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/MinTensor/Norm.html#TauCeti.minTensorNorm_le_maxTensorNorm), it is the setting for the tensor characterisation of nuclearity and for Kirchberg's theorems.
- **Nuclear completely positive maps** ([`CompletelyPositiveMap.IsNuclearContraction`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/CompletelyPositiveMap/Nuclear.html#CompletelyPositiveMap.IsNuclearContraction)) are point-norm limits of completely positive factorisations through matrix algebras. Nuclearity and nuclear embeddability are both defined from them.
- **Mapping cones and C⋆-homotopy.** Homotopic star homomorphisms [have homotopy-equivalent mapping cones](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Cone/MappingCone/Homotopy.html#NonUnitalStarAlgHom.Homotopic.nonempty_starHomotopyEquiv_cStarMappingCone). This is the interface that OperatorKTheory consumes.

### Roadmap coverage

The latest window's declaration record is truncated, so an unmentioned milestone may be partly present.

- **Layer 1 is partial.** C1.1 is done. C1.4 and C1.5 are in. Most of C1.7 is in: the strict topology, the essential-ideal universal property of `M(A)`, and the Lance–Woronowicz theorem. C1.2 still lacks the `C[0,1]` maximal-ideal example. C1.3 has a nonunital Gelfand transform but is not clearly complete. C1.6 and C1.8 are absent.
- **Layer 2 is partial.** C2.1 is done, including the extension of pure states and the nonunital case. C2.2–C2.10 have not started.
- **Layer 3 is partial.** C3.2 is in for maps between C⋆-algebras: `CB(A, B)` is complete, complete isometries and complete quotient maps are defined, and Smith's lemma is proved. Abstract operator spaces, including Ruan's theorem (C3.1), and C3.3 are absent.
- **Layer 4 is partial.** C4.1 and C4.2 are done. C4.3 has finite Kraus maps and their trace duals but not Choi's criterion. Wittstock theory (C4.4) is absent.
- **Layer 5 is partial.** C5.1 is essentially in, but the general lower bound by the minimal norm appears only for `C(X) ⊙ B`. C5.2 is partial: completely positive maps tensor on `⊗min`, and `C₀(X) ⊗min A ≅ C₀(X, A)`. Most of C5.4 and C5.5 is in, including inductive limits, the CAR algebra, the universal C⋆-algebra on unitaries and mapping cones. Operator-space tensor products (C5.3) are absent.
- **Layer 6 is partial.** C6.1 is done. C6.5 has unitization and the finite-dimensional and commutative cases. C6.2–C6.4 are absent.
- **Layer 7 is partial.** C7.1 has the definition, its kernel and quotient-norm formulations, nuclear ⇒ exact, and permanence under subalgebras, ideals, `⊗min` and injective inductive limits. It lacks Kirchberg's local characterisation and the converse of nuclear embeddability. C7.2–C7.4 are absent.
- **Layers 8 and 9** are untouched.

## The frontier

- **Choi's criterion (C4.3).** For maps `M_n → M_m`, complete positivity is equivalent to `n`-positivity and to positivity of the Choi matrix. Kraus maps and Choi matrices are already present.
- **Wittstock extension and Paulsen similarity (C4.4).** The operator-system `2 × 2` trick and the extension theorem remain; the factorisation `u = V*π(·)W` can then build on Stinespring.
- **The characterisations of nuclearity (C6.2).** Prove `A ⊗max B = A ⊗min B` for nuclear `A`, and the converse. The bidual and amenability equivalences also need C2.8 and C6.3–C6.4.
- **The Choi–Effros lifting theorem (C7.2).** Quasicentral approximate units and nuclear maps are both in. What remains is matrix-domain lifting, the perturbation lemma and the separable lifting theorem.
- **Kadison transitivity (C2.2).** It is the next step in Layer 2, which must still reach the bidual (C2.8) that C6.2 needs.
