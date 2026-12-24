<!--tauceti-status:v1 {"roadmap":"QuantumGroupsAtRootsOfUnity","to_sha":"4cd3b42a25e85719b5cd4cc31e3d3e82a40dfc91","ts":"2026-12-23T19:49:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the alcove over several simple factors, finiteness of C_ℓ/X^W and the semisimplicity criterion; antisymmetry and wall vanishing for d_λ(q) itself, and q = ±1","state":"partial"},{"id":"Layer 1","remaining":"abelian, monoidal, rigid and pivotal structure on Rep_q(G); then characters, Weyl modules, simples, highest-weight structure and 1.6–1.8","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"every module statement; only Brauer–Klimyk, minuscule Pieri, type-A minusculity and a length-count filtration lemma are in","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"quantum induction, Kempf vanishing and the module statements of 7.2–7.3; only strong linkage, closed-alcove minimality and abstract adjunction tools are in","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"idempotent completeness in 9.1; then C(G,q,s), the alcove description and Kac–Walton, which need Layers 1–8","state":"partial"},{"id":"Layer 10","remaining":"the Temperley–Lieb comparisons 10.2–10.4 and 10.6–10.7, the symmetrizer, and 10.1 beyond the SL₂ dot orbits","state":"partial"}],"readme_sha":"8af27529436682bb0114f196b38fdc77f65ede4ffa420b0bcf690909d3ad2a3b","roadmap":"QuantumGroupsAtRootsOfUnity","to_sha":"4cd3b42a25e85719b5cd4cc31e3d3e82a40dfc91"}-->
# Status: QuantumGroupsAtRootsOfUnity

This file documents the status of the QuantumGroupsAtRootsOfUnity roadmap up until `4cd3b42` (2026-12-23T19:49:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0's alcove geometry is in place for one simple factor, with the quantum Weyl dimension formula. The semisimplification theorem of 9.1 is proved, and in rank one the simple `SL₂`-representations are classified. `Rep_q(G)` now exists, but without its abelian, monoidal, rigid or pivotal structure. Layers 0, 1, 4, 7, 9 and 10 are partial, and Layers 2, 3, 5, 6 and 8 have not begun.

### Named results

- **Unique alcove representatives**: every regular integral dot orbit of the level-`ℓ` affine Weyl group meets the alcove `C_ℓ` in exactly one weight. These weights will index the simples of the fusion category ([`existsUnique_dotAction_mem_levelAlcove_of_dvd`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/DotOrbit.html#RootPairing.Base.existsUnique_dotAction_mem_levelAlcove_of_dvd)).
- **The quantum Weyl dimension formula**: `d_λ ∏_{β>0} [(ρ, β)]_v = ∏_{β>0} [(λ+ρ, β)]_v` in `ℤ[v, v⁻¹]`. Here `d_λ` is the specialization of the Weyl character along `e^μ ↦ v^{(2ρ, μ)}` ([`qWeylDimension_mul_qWeylNumerator_zero`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/QuantumDimension.html#RootPairing.qWeylDimension_mul_qWeylNumerator_zero)).
- **Sawin's Lemma 9 for the numerator**: take `u` with `u²` a primitive `ℓ`-th root of unity. Then `∏_{β>0} [d_β⟨x, β^∨⟩]_u` is alternating under `W_ℓ`, and it vanishes exactly when `x` lies on a wall ([`quantumWeylProduct_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/WeylProduct.html#RootPairing.Base.quantumWeylProduct_eq_zero_iff)).
- **The semisimplification theorem**: take a Krull–Schmidt pivotal category whose indecomposables have endomorphisms that are scalars plus nilpotents. Its quotient by the negligible ideal is abelian and finite semisimple, and its simples are the indecomposables of nonzero dimension ([`isFiniteSemisimpleCategory_semisimplification`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Pivotal/Semisimplification.html#TauCeti.isFiniteSemisimpleCategory_semisimplification)).
- **The simple representations of `SL₂`**: over every field, a simple object of `Rep(SL₂)` is isomorphic to the socle of the binary forms of exactly one degree. In characteristic zero it is isomorphic to the binary forms themselves ([`existsUnique_nonempty_iso_binaryForms`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/SpecialLinear/BinaryForm/Simple/Object.html#TauCeti.SpecialLinear.existsUnique_nonempty_iso_binaryForms)).

### Notable definitions and infrastructure

- **The category `Rep_q(G)`** [`TypeOneModuleCat`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/TypeOne/Category.html#TauCeti.QuantizedEnvelopingAlgebra.TypeOneModuleCat) is the full subcategory of finite-dimensional Hopf modules that carry a grading satisfying the weight laws. That grading is unique, and morphisms respect it.
- **The level-`ℓ` pairing** [`levelPairing`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/LevelPairing.html#RootPairing.levelPairing) has roots `β^∨/ℓ_β` and coroots `ℓ_β β`. Its affine Weyl group is `W ⋉ M_ℓ`.
- **Strong linkage** [`StronglyLinked`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Linkage.html#RootPairing.Base.StronglyLinked) is the relation `μ ↑ λ` of 7.2. It is a partial order, it implies `μ ≤ λ`, and it stays inside one `W_ℓ`-dot orbit.

### Roadmap coverage

**Layer 0** is partial. 0.1–0.3 are done for one simple factor, including the `B₂` and `F₄` checks. The alcove over several factors, the finiteness of `C_ℓ/X^W` and the semisimplicity criterion are missing. In 0.4 the product formula and `X^W`-invariance are proved. The numerator is `W_ℓ`-alternating and vanishes on walls, but the same statements for `d_λ(q)` itself and the value at `q = ±1` are not there.

**Layers 1, 4, 7, 9 and 10** are partial.
- Layer 1 has `Rep_q(G)` as a Hom-finite category with finite products, and the weight laws at `q = 1`. Its abelian, monoidal, rigid and pivotal structure is still missing, and so is everything from 1.2 on.
- Layer 4 has only its inputs: Brauer–Klimyk, the minuscule Pieri rule, minusculity of the type-`A` fundamental weights, and a length-count filtration lemma.
- Layer 7 has the strong linkage relation and the closed-alcove minimality behind 7.3. It also has abstract Frobenius reciprocity and the tensor identity for derived functors, but no quantum induction and no Kempf vanishing.
- Layer 9 has 9.1, apart from idempotent completeness stated on its own.
- Layer 10 has the [Clebsch–Gordan rule](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/SpecialLinear/BinaryForm/TensorDecomposition.html#TauCeti.SpecialLinear.nonempty_tensor_binaryForms_iso_biproduct) in characteristic zero, the classification of simples and the `SL₂` dot orbits of `W_ℓ`. The Temperley–Lieb comparisons are absent.

**Layers 2, 3, 5, 6 and 8** are untouched. A search of the tree found no quasi-R-matrix, no canonical basis and no tilting theory for `Rep_q(G)`.

## The frontier

- **The structure of `Rep_q(G)` (1.1).** The category exists. It still needs to be shown abelian, `k`-linear monoidal, rigid and pivotal for `g`, inside `FiniteHopfModuleCat`. Everything in Layers 1–8 waits on this.
- **The quantum dimension at `q` (0.4).** Divide the numerator results by `N_q(ρ)`, which is nonzero under Sawin's bound. This gives `d_(w·λ)(q) = ε(w) d_λ(q)` and the wall vanishing of `d_λ(q)`. The evaluation at `q = ±1` also remains.
- **The alcove over several simple factors (0.3).** Redefine `C_ℓ` through the simple-factor projection. The finiteness of `C_ℓ/X^W` and the semisimplicity criterion should then follow.
- **Characters and Weyl modules (1.2–1.3).** These need 1.1. Once they exist, 4.2 and 4.3 can be assembled from inputs that are already proved.
- **Temperley–Lieb at `q = 1` (10.4).** This needs only `FGComoduleCat`. `injective_spinRep_one` and the centralizer statement are still not in the tree.
