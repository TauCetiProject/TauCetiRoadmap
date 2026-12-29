<!--tauceti-status:v1 {"roadmap":"KottwitzGerbsAndGlobalIsocrystals","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189","ts":"2026-12-28T18:21:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"pushout along a band map (change of band, change of field), H¹-torsor of isomorphisms, comparison with GaloisGerb, D_X(K) as a limit","state":"partial"},{"id":"Layer 2","remaining":"weight stability, abelian category Rep(E), H¹_alg classification and J_b, tensor structure and functoriality","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"E(ℂ/ℝ) ≅ W_ℝ, structure of Isoc_ℝ, the even-rank statement for gerbs, and the nonarchimedean comparison with isocrystals","state":"partial"},{"id":"Layer 5","remaining":"localization functors, the product formula, rank-one objects and B(F,T), simple objects and their endomorphism algebras","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"f0068dd4a3bd2ee27019da9b4e0d4255eb983f90b400737d31c9bfd24275696b","roadmap":"KottwitzGerbsAndGlobalIsocrystals","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189"}-->
# Status: KottwitzGerbsAndGlobalIsocrystals

This file documents the status of the KottwitzGerbsAndGlobalIsocrystals roadmap up until `1473730` (2026-12-28T18:21:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap is at its foundations. Parts of Layers 1 and 2 are in place: the cocycle description of gerb automorphisms and a carrier for gerb representations. Layers 4 and 5 have only linear-algebra inputs and the definition of global weights. Layers 3, 6, 7 and 8 have not begun: the canonical gerbs, `Isoc_F`, the limit gerb and the global rigid gerb.

### Named results

**Automorphisms of a gerb are 1-cocycles** — for an extension inducing the given action, two homomorphisms over the identity of the quotient with the same kernel restriction differ by a unique 1-cocycle ([`exists_unique_cocycle_of_comp_inl_eq`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupExtension/Over.html#GroupExtension.InducesAction.exists_unique_cocycle_of_comp_inl_eq)), and twisting by any cocycle produces such a homomorphism ([`exists_hom_of_isMulCocycle₁`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupExtension/Over.html#GroupExtension.InducesAction.exists_hom_of_isMulCocycle₁)).

**The class of a pullback gerb** — pulling an extension back along a map of quotients restricts its cohomology class ([`liftObstruction_eq_map_cohomologyClass_factorSet`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupExtension/LiftObstruction.html#GroupExtension.liftObstruction_eq_map_cohomologyClass_factorSet)). This is the first half of change of field in §1.3.

**Even rank from a quaternionic structure** — a conjugate-linear map on a complex space whose square is a negative real scalar forces even dimension ([`even_finrank_of_conjLinear_sq_eq_neg_real`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Determinant/Complex/ConjugateLinear.html#LinearMap.even_finrank_of_conjLinear_sq_eq_neg_real)). This is the core of §4.2's even rank in odd weight, together with the check that `c c̄ ≠ −1` ([`not_exists_complex_mul_conj_eq_neg_one`](https://taucetiproject.org/docs/TauCeti/Basic/Complex/Basic.html#TauCeti.not_exists_complex_mul_conj_eq_neg_one)).

### Notable definitions and infrastructure

- **Representations of a gerb** — [`GerbRep`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/GaloisGerb/Basic.html#GroupExtension.GerbRep) is a finite-dimensional semilinear representation of an extension, graded by the band's characters. Elements over `σ` carry weight spaces to the `σ`-translated weight spaces ([`smul_mem_iff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/GaloisGerb/Basic.html#GroupExtension.GerbRep.smul_mem_iff)). This is the object on which Layer 2's categories and Layer 4's real-place classification are to be built.
- **Global weights** — [`globalWeight`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Places/Weight.html#TauCeti.GlobalNumberFields.globalWeight) realises `Br~(F)` for a number field: finitely supported rational slopes summing to zero, half-integral at real places and integral at complex ones. The Hamilton weight ½[2] − ½[∞] is a member ([`exists_hamiltonWeight`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Places/Weight.html#TauCeti.GlobalNumberFields.exists_hamiltonWeight)).
- **Descended group algebras** — the Galois-invariant subalgebra [`groupAlgebraInvariants`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/GroupAlgebra/Galois/Invariants.html#TauCeti.GaloisDescent.groupAlgebraInvariants) of `K[X]` and the Galois action on the points `Hom(X, K^×)` ([`diagonalizablePointsAction`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/GroupAlgebra/Galois/Descent.html#Representation.diagonalizablePointsAction)) give §1.1 its carriers.

### Roadmap coverage

Layer 1 is partial. Gerbs from factor sets and their classification by cohomology class come from Tau Ceti's existing extension theory ([`nonempty_equiv_iff_cohomologyClass_factorSet_eq`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupExtension/Cohomology.html#TauCeti.GroupExtension.nonempty_equiv_iff_cohomologyClass_factorSet_eq)). The automorphisms-as-cocycles statement and the pullback class are proved. The pushout of a gerb along a band map, which change of band and change of field need, is not found in the index. Neither is the comparison with SchemeAndStackFoundations' Galois gerbs, nor the limit description of `D_X(K)` for non-finitely-generated `X`. Layer 2 is partial: only the definition of a representation and its weight-space lemma exist. Layers 4 and 5 are partial in the thinnest sense: the even-rank linear algebra and the global weight group are there, but no statement about `Isoc_ℝ`, isocrystals, localization or the product formula. Layers 3, 6, 7 and 8 are untouched. The index has no canonical gerb, Tate–Nakayama triple, `Isoc_F`, limit gerb, global group `P` or isoshtuka. Kaletha's local group exists in Tau Ceti, but it is a supplier owned elsewhere.

## The frontier

- **Even rank in odd weight (§4.2)** — combine `GerbRep` with the conjugate-linear even-dimension lemma: a representation of odd weight of a nonsplit gerb for `ℂ/ℝ` bound by `𝔾_m` has even rank. All the pieces are now present.
- **Change of band and change of field (§1.3)** — construct the pushout of a gerb along `f^* : D_{X₁}(K) → D_{X₂}(K)` with class `f^*[E]`. Then compose it with the existing pullback to get `E^{K'/F'}`, and prove the torsor statement for isomorphisms under `H¹`.
- **`Rep(E)` as a category (§§2.1–2.2)** — Galois-stable weight multisets, the abelian `F`-linear structure, and the bijection of rank-`n` representations with `H¹_alg(E, GL_n(K))`. Then the tensor product, dual and unit.
- **Bands of multiplicative type (§1.1)** — identify `D_X(K)` with the `K`-points of the descended coordinate ring for arbitrary `X`, and as the limit over finitely generated stable submodules.
- **Tate's class `α₃(K/F)` and the canonical gerbs (§3.1)** — the gate to Layers 3 and 5–7. Nothing toward the Tate–Nakayama triples is in place yet. It depends on ClassFieldTheory's global fundamental class.
