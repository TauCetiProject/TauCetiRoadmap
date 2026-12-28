<!--tauceti-status:v1 {"roadmap":"QuantumGroupsAtRootsOfUnity","to_sha":"4deea3d41f597524d7b6cdd6b61674423567a762","ts":"2026-12-27T22:52:40Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"d_λ(±1) = ±dim Δ(λ), now that Weyl modules exist","state":"partial"},{"id":"Layer 1","remaining":"left duals, abelian/rigid/pivotal Rep_q(G); W-invariant multiplicative characters; universal property of Δ(λ); ∇, L(λ) and 1.5–1.10","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"simplicity Δ(λ) = L(λ) = ∇(λ) beyond rank one, complete reducibility, tensor multiplicities and double-braiding scalars","state":"partial"},{"id":"Layer 4","remaining":"every module statement; only inputs (Brauer–Klimyk, minuscule Pieri and classification, rational dominance induction, counting lemmas) are in","state":"partial"},{"id":"Layer 5","remaining":"ψ preserving U_A and U_A^± (5.1), and the PBW, canonical-basis and Weyl-lattice statements 5.3–5.5; the comparison 5.2 is in","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"H^i_q from B_k, H⁰_q(λ) ≅ ∇(λ), Kempf and Grothendieck vanishing, and the module statements of 7.2–7.3","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"idempotent completeness in 9.1; C(G,q,s), the alcove description, and Kac–Walton for tilting modules (the level-ℓ character ring is in)","state":"partial"},{"id":"Layer 10","remaining":"10.2–10.7 comparisons; the q = 1 centralizer and Rumer–Teller–Weyl; the A₁ fusion rules rest on an assumed tensor recursion","state":"partial"}],"readme_sha":"a09d85b0ad4b6c28efc81a54e3de4b37780a351a139595d6de192dc81c570578","roadmap":"QuantumGroupsAtRootsOfUnity","to_sha":"4deea3d41f597524d7b6cdd6b61674423567a762"}-->
# Status: QuantumGroupsAtRootsOfUnity

This file documents the status of the QuantumGroupsAtRootsOfUnity roadmap up until `4deea3d` (2026-12-27T22:52:40Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done in substance, and 9.1's semisimplification theorem and the level-`ℓ` Kac–Walton ring on characters are proved. Weyl modules `Δ(λ)` now exist at every `q`, but `Rep_q(G)` is not yet abelian, rigid or pivotal, and Layers 3–8 wait on it. Layers 2, 6 and 8 have not begun.

### Named results

- **The orbit theorem for the alcove**: for any root pairing, every regular integral dot orbit of `W_ℓ` meets the alcove `C_ℓ` exactly once ([`existsUnique_dotAction_forall_coroot'_add_weylVector_lt`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/DotOrbit.html#RootPairing.Base.existsUnique_dotAction_forall_coroot'_add_weylVector_lt)).
- **Sawin's Lemma 9 for the quantum Weyl dimension**: when `u²` is a primitive `ℓ`-th root of unity and `ρ` lies on no wall, `d_λ(u)` is alternating under the dot action of `W_ℓ` and [vanishes exactly when `λ + ρ` is on a wall](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/QuantumDimension/AffineWeyl.html#RootPairing.IsSymmetrizer.laurentEval_qWeylDimension_eq_zero_iff).
- **The semisimplification theorem**: in a Krull–Schmidt pivotal category whose indecomposables have endomorphisms that are scalars plus nilpotents, the quotient by the negligible ideal is abelian and finite semisimple ([`isFiniteSemisimpleCategory_semisimplification`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Pivotal/Semisimplification.html#TauCeti.isFiniteSemisimpleCategory_semisimplification)).
- **The Kac–Walton formula at level `ℓ`, for characters**: the Weyl characters of the alcove weights form a basis of the level-`ℓ` fusion ring, with the Kac–Walton alternating sums as structure constants ([`levelFusionBasis_repr_mul`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/KacWalton.html#RootPairing.IsSymmetrizer.levelFusionBasis_repr_mul)).
- **Weyl modules have scalar endomorphisms and the generic weight multiplicities**: for `λ` dominant, `End Δ(λ) = k` over every field and at every `q` ([`bijective_algebraMap_end_weylModule`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/TypeOne/WeylModule/Basic.html#TauCeti.QuantizedEnvelopingAlgebra.bijective_algebraMap_end_weylModule)). In characteristic zero, roots of unity included, the weight multiplicities of `Δ(λ)` are those of `V(λ)` ([`finrank_weylModuleGrading_piece_of_charZero`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/TypeOne/WeylModule/Basic.html#TauCeti.QuantizedEnvelopingAlgebra.finrank_weylModuleGrading_piece_of_charZero)).

### Notable definitions and infrastructure

- **The category `Rep_q(G)`**, [`TypeOneModuleCat`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/TypeOne/Category.html#TauCeti.QuantizedEnvelopingAlgebra.TypeOneModuleCat), is the full subcategory of finite-dimensional Hopf modules whose grading satisfies the weight laws. It is closed under subobjects, quotients, tensor products and right duals. The antipode of `U_R` is bijective, and its square is [conjugation by `K_(−y)`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/PivotalElement.html#TauCeti.QuantizedEnvelopingAlgebra.antipode_antipode_integralFormBaseChange) for `y` representing `2ρ`: the pivotal element of 1.1.
- **The level-`ℓ` pairing**, [`levelPairing`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/LevelPairing/Basic.html#RootPairing.levelPairing), has roots `β^∨/ℓ_β` and coroots `ℓ_β β`. This makes `W_ℓ = W ⋉ M_ℓ` an affine Weyl group, whose dot orbits are the [level-`ℓ` linkage classes](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/AffineWeyl/LinkageClass.html#RootPairing.mem_linkageClass_levelLattice_iff).
- **The quantum Borel subalgebra `B_k`** is a [Hopf algebra](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/Borel/Hopf.html#TauCeti.QuantizedEnvelopingAlgebra.instHopfAlgebraSpecializedNegativeBorel) with a character `k_μ` of each weight. Coinduction of Hopf modules satisfies the [derived tensor identity](https://taucetiproject.org/docs/TauCeti/Algebra/Category/HopfModuleCat/Pretorsion/TensorIdentity.html#BialgHom.hopfCoinductionRightDerivedTensorIdentityIso). These are inputs to 7.1.

### Roadmap coverage

**Layer 0** is partial but nearly done. 0.1 is complete: the level-`ℓ` pairing is the orthogonal sum over the simple factors, each equivalent to `P` or its dual by the lacing number. 0.2 and 0.3 are done in substance, with a factorwise [fundamental-alcove criterion](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/LevelAlcove.html#RootPairing.Base.simpleFactorProj_mem_fundamentalAlcove_levelPairing_iff). 0.4 is in, except for `d_λ(±1) = ±dim Δ(λ)`.

**Layers 1, 3, 4, 5, 7, 9 and 10** are partial.
- **Layer 1:** `Δ(λ)` is a type-1 module with `End = k`, and [Weyl filtrations](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/TypeOne/WeylModule/Filtration.html#TauCeti.QuantizedEnvelopingAlgebra.HasWeylFiltration) are defined. The weight spaces `M_μ` and `M_(sᵢμ)` are [isomorphic](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/TypeOne/Reflection.html#TauCeti.QuantizedEnvelopingAlgebra.SatisfiesWeightLaws.reflectionEquiv), and change of root datum is a functor.
- **Layer 3:** the surjection `U_q → U_K`; simplicity of `Δ(λ)` in rank one.
- **Layers 4 and 5:** inputs such as Brauer–Klimyk; the comparison 5.2 and invariance of Lusztig's form under braid operators.
- **Layer 7:** combinatorial strong linkage and its induction; `B_k` and the abstract tensor identity.
- **Layer 9:** 9.1 apart from idempotent completeness, and the character side of 9.5.
- **Layer 10:** Clebsch–Gordan and the representation ring for `SL₂`, the [faithful spin model](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Spin/Faithful.html#TauCeti.TemperleyLieb.spinRep_injective), clasped webs, binary forms as the Jones–Wenzl image, and `A₁` fusion rules from an assumed tensor recursion.

**Layers 2, 6 and 8** are untouched. Layer 2 has only the braiding bicharacter on weights. No quasi-R-matrix, based tensor product or tilting theory exists yet.

## The frontier

- **The rest of 1.1's structure on `Rep_q(G)`.** Closure under left duals (hence rigidity) and an abelian instance are missing; the bijective antipode and the pivotal element are in.
- **The universal property of `Δ(λ)` (1.3).** Only the injection of `Hom(Δ(λ), M)` into primitive vectors is proved. The presented Weyl module has the full universal property, but it is identified with `Δ(λ)` only with at most one simple root.
- **Characters (1.2).** Still to come, beyond the reflection isomorphisms: a stated `W`-invariant and multiplicative character, the character of `Δ(λ)` in positive characteristic with `q` algebraic over the prime field, and the vanishing of non-dominant primitive vectors.
- **Quantum induction (7.1).** What remains is `H^i_q` as coinduction from `B_k` on type-1 modules, `H⁰_q(λ) ≅ ∇(λ)`, and Kempf and Grothendieck vanishing. `∇(λ)` waits on 1.4.
- **The quasi-R-matrix (2.1).** Nothing beyond the braiding bicharacter is in. Existence is owned by KacMoodyPartII; integrality is this roadmap's.
