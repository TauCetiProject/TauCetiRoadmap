<!--tauceti-status:v1 {"roadmap":"QuantumGroupsAtRootsOfUnity","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"fundamental-alcove description and orbit theorem for C_ℓ over several simple factors; W_ℓ-antisymmetry and wall vanishing of d_λ(q), and q = ±1","state":"partial"},{"id":"Layer 1","remaining":"abelian, monoidal, rigid and pivotal structure on Rep_q(G); then characters, Weyl modules, simples, highest-weight structure and 1.6–1.8","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"every module statement; only Brauer–Klimyk, minuscule Pieri, type-A minusculity, a filtration-counting lemma and a weight-ordered basis are in","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"quantum induction, Kempf vanishing and the module statements of 7.2–7.3; only strong linkage, closed-alcove minimality and abstract adjunction tools are in","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"idempotent completeness in 9.1; then C(G,q,s), the alcove description and Kac–Walton, which need Layers 1–8","state":"partial"},{"id":"Layer 10","remaining":"the Temperley–Lieb comparisons 10.2–10.4 and 10.6–10.7, the symmetrizer, and 10.1 beyond the SL₂ dot orbits","state":"partial"}],"readme_sha":"8af27529436682bb0114f196b38fdc77f65ede4ffa420b0bcf690909d3ad2a3b","roadmap":"QuantumGroupsAtRootsOfUnity","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: QuantumGroupsAtRootsOfUnity

This file documents the status of the QuantumGroupsAtRootsOfUnity roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0's alcove geometry is in place, with the orbit theorem for one simple factor and the quantum Weyl dimension formula. The semisimplification theorem of 9.1 is proved, and the simple `SL₂`-representations are classified. `Rep_q(G)` exists, but without its abelian, monoidal, rigid or pivotal structure. Layers 0, 1, 4, 7, 9 and 10 are partial; Layers 2, 3, 5, 6 and 8 have not begun.

### Named results

- **Unique alcove representatives**: every regular integral dot orbit of the level-`ℓ` affine Weyl group meets the alcove `C_ℓ` in exactly one weight, for one simple factor ([`existsUnique_dotAction_mem_levelAlcove_of_dvd`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/DotOrbit.html#RootPairing.Base.existsUnique_dotAction_mem_levelAlcove_of_dvd)).
- **The finiteness criterion for the alcove**: for a lattice `X` of weights meeting `C_ℓ`, the set `C_ℓ ∩ X` is finite exactly when `X` has no nonzero weight killed by every coroot ([`finite_rootLevelAlcove_inter_iff`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/ReductiveAlcove/Basic.html#RootPairing.Base.finite_rootLevelAlcove_inter_iff)).
- **The quantum Weyl dimension formula**: `d_λ ∏_{β>0} [(ρ, β)]_v = ∏_{β>0} [(λ+ρ, β)]_v` in `ℤ[v, v⁻¹]` ([`qWeylDimension_mul_qWeylNumerator_zero`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/QuantumDimension.html#RootPairing.qWeylDimension_mul_qWeylNumerator_zero)). At a root of unity the numerator is `W_ℓ`-alternating and [vanishes exactly on the walls](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/WeylProduct.html#RootPairing.Base.quantumWeylProduct_eq_zero_iff) (Sawin's Lemma 9 for the numerator).
- **The semisimplification theorem**: in a Krull–Schmidt pivotal category whose indecomposables have endomorphisms that are scalars plus nilpotents, the quotient by the negligible ideal is abelian and finite semisimple, with the indecomposables of nonzero dimension as simples ([`isFiniteSemisimpleCategory_semisimplification`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Pivotal/Semisimplification.html#TauCeti.isFiniteSemisimpleCategory_semisimplification)).
- **The simple representations of `SL₂`**: over every field, each simple object of `Rep(SL₂)` is the socle of the binary forms of exactly one degree, and in characteristic zero the binary forms themselves ([`existsUnique_nonempty_iso_binaryForms`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/SpecialLinear/BinaryForm/Simple/Object.html#TauCeti.SpecialLinear.existsUnique_nonempty_iso_binaryForms)).

### Notable definitions and infrastructure

- **The category `Rep_q(G)`** [`TypeOneModuleCat`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/TypeOne/Category.html#TauCeti.QuantizedEnvelopingAlgebra.TypeOneModuleCat) is the full subcategory of finite-dimensional Hopf modules that carry a grading satisfying the weight laws.
- **The level-`ℓ` pairing** [`levelPairing`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/LevelPairing.html#RootPairing.levelPairing) has roots `β^∨/ℓ_β` and coroots `ℓ_β β`. Its affine Weyl group is `W ⋉ M_ℓ`.
- **Strong linkage** [`StronglyLinked`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Linkage.html#RootPairing.Base.StronglyLinked) is the relation `μ ↑ λ` of 7.2. It is a partial order that stays inside one `W_ℓ`-dot orbit.

### Roadmap coverage

**Layer 0** is partial. 0.1 and 0.2 are done. For 0.3 the [reductive alcove](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/ReductiveAlcove/Basic.html#RootPairing.Base.rootLevelAlcove) is defined over several factors. It is finite modulo `X^W`, stable under `X^W` and `−w₀`, and satisfies the finiteness criterion; the `B₂`, `F₄`, `SL₂` and `GL_n` checks are in. Its description through the fundamental alcove, and so the orbit theorem, is proved only for an irreducible pairing. In 0.4 the product formula, `X^W`-invariance and the numerator at a root of unity are in, but the statements for `d_λ(q)` itself and the value at `q = ±1` are not.

**Layers 1, 4, 7, 9 and 10** are partial.
- Layer 1 has `Rep_q(G)` as a Hom-finite category with finite products, the weight laws at `q = 1`, [generators of `U_A`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/Generators.html#TauCeti.QuantizedEnvelopingAlgebra.integralForm_eq_adjoin) and the Chevalley involution of `U_R`. The abelian, monoidal, rigid and pivotal structure is missing, and so is everything from 1.2 on.
- Layer 4 has only its inputs: Brauer–Klimyk, the minuscule Pieri rule, minusculity of the type-`A` fundamental weights, a filtration-counting lemma and a weight-ordered basis of type-1 modules.
- Layer 7 has strong linkage and the closed-alcove minimality behind 7.3, but no quantum induction and no Kempf vanishing.
- Layer 9 has 9.1, apart from idempotent completeness of the quotient stated on its own.
- Layer 10 has the [Clebsch–Gordan rule](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/SpecialLinear/BinaryForm/TensorDecomposition.html#TauCeti.SpecialLinear.nonempty_tensor_binaryForms_iso_biproduct) in characteristic zero, the classification of simples and the `SL₂` dot orbits. The Temperley–Lieb comparisons are absent.

**Layers 2, 3, 5, 6 and 8** are untouched. The tree has no quasi-R-matrix, canonical basis, based module or tilting theory for `Rep_q(G)`.

## The frontier

- **The structure of `Rep_q(G)` (1.1).** It still has to be shown abelian, `k`-linear monoidal, rigid and pivotal for `g`. Layers 1–8 wait on this.
- **The quantum dimension at `q` (0.4).** Divide the numerator results by `N_q(ρ)`, which is nonzero under Sawin's bound. This gives `d_(w·λ)(q) = ε(w) d_λ(q)` and wall vanishing; `q = ±1` also remains.
- **The orbit theorem over several simple factors (0.3).** Both the reductive alcove and the product decomposition of `W_ℓ` are in. It remains to identify the alcove with `{λ ∈ X⁺ : λ + ρ ∈ fundamentalAlcove P_ℓ}` beyond the irreducible case, and then to deduce that each regular orbit meets it once.
- **Characters and Weyl modules (1.2–1.3).** These need 1.1. Once they exist, 4.2 and 4.3 can be assembled from inputs that are already proved.
- **Temperley–Lieb at `q = 1` (10.4).** This needs only `FGComoduleCat`. Injectivity of the spin representation at `q = 1` and the centralizer statement are still not in the tree.
