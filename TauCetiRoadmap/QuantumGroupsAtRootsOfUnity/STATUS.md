<!--tauceti-status:v1 {"roadmap":"QuantumGroupsAtRootsOfUnity","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31","ts":"2026-12-23T15:06:22+00:00"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the alcove over several simple factors, finiteness of C_ℓ/X^W and the semisimplicity criterion; antisymmetry and wall vanishing for d_λ(q) itself, and q = ±1","state":"partial"},{"id":"Layer 1","remaining":"the category Rep_q(G) itself, then characters, Weyl modules, simples, highest-weight structure and 1.6–1.8","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"every module statement; only Brauer–Klimyk, minuscule Pieri, type-A minusculity and a length-count filtration lemma are in","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"quantum induction, Kempf vanishing and the module statements of 7.2–7.3; only the strong linkage relation and closed-alcove minimality are in","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"idempotent completeness in 9.1; then C(G,q,s), the alcove description and Kac–Walton, which need Layers 1–8","state":"partial"},{"id":"Layer 10","remaining":"the Temperley–Lieb comparisons 10.2–10.4 and 10.6–10.7, the symmetrizer, and 10.1; only char-0 Clebsch–Gordan and simple classification for SL₂ are in","state":"partial"}],"readme_sha":"8af27529436682bb0114f196b38fdc77f65ede4ffa420b0bcf690909d3ad2a3b","roadmap":"QuantumGroupsAtRootsOfUnity","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31"}-->
# Status: QuantumGroupsAtRootsOfUnity

This file documents the status of the QuantumGroupsAtRootsOfUnity roadmap up until `ab545a0` (2026-12-23T15:06:22+00:00). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0's alcove geometry is in place for a single simple factor, together with the quantum Weyl dimension formula and the behaviour of its numerator at a root of unity. The general semisimplification theorem of 9.1 is proved, and so is the characteristic-zero Clebsch–Gordan rule for `SL₂`. The category `Rep_q(G)` does not exist yet. Layers 1, 4, 7, 9 and 10 are partial, with 9.1 the only complete subsection among them, and Layers 2, 3, 5, 6 and 8 have not begun.

### Named results

- **Unique alcove representatives**: every regular integral dot orbit of the level-`ℓ` affine Weyl group meets the alcove `C_ℓ` in exactly one weight, which will index the simples of the fusion category ([`existsUnique_dotAction_mem_levelAlcove_of_dvd`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/DotOrbit.html#RootPairing.Base.existsUnique_dotAction_mem_levelAlcove_of_dvd)).
- **The quantum Weyl dimension formula**: `d_λ ∏_{β>0} [(ρ, β)]_v = ∏_{β>0} [(λ+ρ, β)]_v` in `ℤ[v, v⁻¹]`, where `d_λ` is the specialization of the Weyl character along `e^μ ↦ v^{(2ρ, μ)}` ([`qWeylDimension_mul_qWeylNumerator_zero`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/QuantumDimension.html#RootPairing.qWeylDimension_mul_qWeylNumerator_zero)).
- **Sawin's Lemma 9 for the numerator**: at `u` with `u²` a primitive `ℓ`-th root of unity, the product `∏_{β>0} [d_β⟨x, β^∨⟩]_u` is alternating under `W_ℓ`. It vanishes exactly when `x` lies on a wall of `W_ℓ` ([`quantumWeylProduct_apply_of_mem_affineWeylGroup_levelPairing`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/WeylProduct.html#RootPairing.Base.quantumWeylProduct_apply_of_mem_affineWeylGroup_levelPairing), [`quantumWeylProduct_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/WeylProduct.html#RootPairing.Base.quantumWeylProduct_eq_zero_iff)).
- **The semisimplification theorem**: take a Krull–Schmidt pivotal category over a field whose indecomposables have endomorphisms that are scalars plus nilpotents. Its quotient by the negligible ideal is abelian and finite semisimple ([`isFiniteSemisimpleCategory_semisimplification`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Pivotal/Semisimplification.html#TauCeti.isFiniteSemisimpleCategory_semisimplification)), and its simples are the indecomposables of nonzero dimension.
- **Clebsch–Gordan for `SL₂`**: in characteristic zero, the binary forms of degrees `a` and `b` tensor to the sum of those of degrees `a+b, a+b−2, …, |a−b|` ([`nonempty_tensor_binaryForms_iso_biproduct`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/SpecialLinear/BinaryForm/TensorDecomposition.html#TauCeti.SpecialLinear.nonempty_tensor_binaryForms_iso_biproduct)).

### Notable definitions and infrastructure

- **The level-`ℓ` pairing** [`levelPairing`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/LevelPairing.html#RootPairing.levelPairing) has roots `β^∨/ℓ_β` and coroots `ℓ_β β`. Its affine Weyl group is `W ⋉ M_ℓ` and splits over the simple factors.
- **Strong linkage** [`StronglyLinked`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Linkage.html#RootPairing.Base.StronglyLinked) is the relation `μ ↑ λ` of 7.2, given by chains of steps `s_(β,n)`. It is a partial order, it implies `μ ≤ λ`, and it stays inside one `W_ℓ`-dot orbit.
- **The type-1 weight laws** [`SatisfiesWeightLaws`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/TypeOne.html#TauCeti.QuantizedEnvelopingAlgebra.SatisfiesWeightLaws) are the object condition of `Rep_q(G)`, stable under submodules, quotients and products.

### Roadmap coverage

**Layer 0** is partial. 0.1–0.3 are done for one simple factor, but `C_ℓ` is still defined through a single highest root. The alcove over several factors is missing, and so are the finiteness of `C_ℓ/X^W` and the semisimplicity criterion. 0.4 has the product formula and `X^W`-invariance, and the numerator is `W_ℓ`-alternating and vanishes on the walls. The same statements for `d_λ(q)` itself and the value at `q = ±1` remain.

**Layers 1, 4, 7, 9 and 10** are partial.
- Layer 1 has the weight laws and an abelian category of Hopf modules, but no `Rep_q(G)`. Abstract highest-weight systems are ready for 1.5.
- Layer 4 has only inputs: Brauer–Klimyk, the minuscule Pieri rule, minusculity of type-`A` fundamental weights and a length-count filtration lemma. No module statement is proved.
- Layer 7 has the strong linkage relation and the closed-alcove minimality behind 7.3. Abstract coinduction with Frobenius reciprocity exists, but there is no quantum induction or Kempf vanishing.
- Layer 9 has 9.1, apart from idempotent completeness stated on its own.
- Layer 10 has the characteristic-zero Clebsch–Gordan rule and the classification of simple `SL₂`-representations by binary forms. The Temperley–Lieb comparisons are absent.

**Layers 2, 3, 5, 6 and 8** are untouched. A search found no quasi-R-matrix and no tilting theory. Layer 3's character-level Racah–Speiser input exists for root data.

## The frontier

- **The quantum dimension at `q` (0.4).** Divide the numerator results by `N_q(ρ)`, which is nonzero under Sawin's bound, to get `d_(w·λ)(q) = ε(w) d_λ(q)` and the wall vanishing of `d_λ(q)`. The evaluation at `q = ±1` also remains.
- **The alcove over several simple factors (0.3).** Redefine `C_ℓ` through the simple-factor projection. The finiteness of `C_ℓ/X^W` and the semisimplicity criterion should then follow.
- **The category `Rep_q(G)` (1.1).** Package the type-1 modules as a rigid, pivotal, `k`-linear monoidal category inside the abelian `FiniteHopfModuleCat`. Everything in Layers 1–8 waits on this.
- **Characters and Weyl modules (1.2–1.3).** These need 1.1. Once they exist, 4.2 and 4.3 can be assembled from inputs that are already proved.
- **Temperley–Lieb at `q = 1` (10.4).** This needs only `FGComoduleCat`, and new criteria reduce full faithfulness largely to endomorphism algebras. `injective_spinRep_one` and the centralizer statement are not yet proved.
