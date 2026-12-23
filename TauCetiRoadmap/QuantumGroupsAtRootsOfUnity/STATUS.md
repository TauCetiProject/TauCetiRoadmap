<!--tauceti-status:v1 {"roadmap":"QuantumGroupsAtRootsOfUnity","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2","ts":"2026-12-23T00:09:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the alcove over several simple factors, finiteness of C_ℓ/X^W and the semisimplicity criterion; W_ℓ-antisymmetry and wall vanishing of d_λ(q)","state":"partial"},{"id":"Layer 1","remaining":"the category Rep_q(G) itself, then characters, Weyl modules, simples, highest-weight structure and 1.6–1.8","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"quantum induction, Kempf vanishing, strong linkage and the module statements of 7.3; only the closed-alcove minimality is in","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"idempotent completeness in 9.1; then C(G,q,s), the alcove description and Kac–Walton, which need Layers 1–8","state":"partial"},{"id":"Layer 10","remaining":"everything; only a generic Temperley–Lieb action on tensor powers of a self-dual object exists","state":"untouched"}],"readme_sha":"8af27529436682bb0114f196b38fdc77f65ede4ffa420b0bcf690909d3ad2a3b","roadmap":"QuantumGroupsAtRootsOfUnity","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2"}-->
# Status: QuantumGroupsAtRootsOfUnity

This file documents the status of the QuantumGroupsAtRootsOfUnity roadmap up until `5bfb6b7` (2026-12-23T00:09:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two general results the fusion category will need are now proved. One is Layer 0's alcove geometry for a single simple factor, together with the quantum Weyl dimension formula. The other is the general semisimplification theorem of 9.1. Layers 0, 1, 7 and 9 are partial. The category `Rep_q(G)` does not exist yet, so nothing has begun on the module theory of Layers 2–6 and 8, or on the rank-one comparison of Layer 10.

### Named results

- **Unique alcove representatives**: every regular integral dot orbit of the level-`ℓ` affine Weyl group meets the alcove `C_ℓ` in exactly one weight. This is the statement that will index the simple objects of the fusion category ([`existsUnique_dotAction_mem_levelAlcove_of_dvd`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/DotOrbit.html#RootPairing.Base.existsUnique_dotAction_mem_levelAlcove_of_dvd)).
- **`W_ℓ = W ⋉ M_ℓ`**: the level-`ℓ` affine Weyl group is the Weyl group extended by translations in the lattice spanned by the `ℓ_β β`, which is Sawin's Lemma 1 ([`mem_affineWeylGroup_levelPairing_iff`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/AffineWeyl/Basic.html#RootPairing.mem_affineWeylGroup_levelPairing_iff)). It is also the product of the corresponding groups of the simple factors, compatibly with the dot actions ([`levelAffineWeylGroupEquiv`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/AffineWeyl/Product.html#RootPairing.levelAffineWeylGroupEquiv)).
- **The quantum Weyl dimension formula**: the specialization `d_λ(v)` of the Weyl character along `e^μ ↦ v^{(2ρ, μ)}` satisfies `d_λ ∏_{β>0} [(ρ, β)]_v = ∏_{β>0} [(λ+ρ, β)]_v` in `ℤ[v, v⁻¹]` ([`qWeylDimension_mul_qWeylNumerator_zero`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/QuantumDimension.html#RootPairing.qWeylDimension_mul_qWeylNumerator_zero)). The proof rests on [Weyl's character formula for a root datum](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Weyl/Demazure/LongestElement.html#RootPairing.weylDenominator_mul_weylCharacter).
- **The semisimplification theorem**: take a Krull–Schmidt pivotal category over a field whose indecomposables have endomorphisms that are scalars plus nilpotents. Its quotient by the negligible ideal is abelian and finite semisimple ([`isFiniteSemisimpleCategory_semisimplification`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Pivotal/Semisimplification.html#TauCeti.isFiniteSemisimpleCategory_semisimplification)), and its simple classes are the indecomposables of nonzero dimension ([`simpleClassesSemisimplificationEquiv`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Pivotal/Semisimplification.html#TauCeti.simpleClassesSemisimplificationEquiv)).

### Notable definitions and infrastructure

- **The level-`ℓ` pairing** [`levelPairing`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/LevelPairing.html#RootPairing.levelPairing) has roots `β^∨/ℓ_β` and coroots `ℓ_β β`. It is reduced, crystallographic and irreducible, it has a base, and it splits over the simple factors. Every statement about `W_ℓ` and its walls goes through it.
- **The type-1 weight laws** [`SatisfiesWeightLaws`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/TypeOne.html#TauCeti.QuantizedEnvelopingAlgebra.SatisfiesWeightLaws) are the object condition of `Rep_q(G)` over the specialized integral form. They pass to submodules, quotients and products, and a module carries at most one type-1 grading ([`SatisfiesWeightLaws.unique`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/TypeOne/Graded.html#TauCeti.QuantizedEnvelopingAlgebra.SatisfiesWeightLaws.unique)).
- **Finite-dimensional Hopf modules form an abelian category** ([`FiniteHopfModuleCat.instAbelian`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FiniteHopfModuleCat/Abelian.html#TauCeti.FiniteHopfModuleCat.instAbelian)). This is the ambient category for `Rep_q(G)`.

### Roadmap coverage

**Layer 0** is partial.
- 0.1 and 0.2 are done: the level pairing, `W_ℓ`, its dot action and `W ⋉ M_ℓ`, now including the splitting over simple factors.
- 0.3 is done for a single base, but `C_ℓ` is still defined by one highest root. The several-factor alcove is missing, as are the finiteness of `C_ℓ/X^W` and the criterion "a nonempty `C_ℓ` is finite iff `G` is semisimple".
- 0.4 has the formula and `X^W`-invariance, but not the `W_ℓ`-antisymmetry, the vanishing on walls or the value at `q = ±1`.

**Layer 1** is partial. It has the specialization `U_R`, the weight laws and the uniqueness of the grading. There is no `Rep_q(G)` and nothing from 1.2–1.8.

**Layer 7** is partial in a narrow sense. Only the alcove combinatorics behind 7.3 has landed: a point of the closed alcove is [minimal among the dominant points of its orbit](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/ClosedAlcove.html#RootPairing.Base.eq_of_mem_affineWeylGroup_levelPairing_of_rootConeLE). Quantum induction, Kempf vanishing and strong linkage are absent.

**Layer 9** is partial. 9.1 is done, apart from idempotent completeness, which is not stated on its own. Braided, pivotal, spherical and ribbon structures all descend through monoidal quotients. 9.2–9.5 wait on Layers 1–8.

**Layers 2–6, 8 and 10** are untouched. A search found no quasi-R-matrix, canonical basis, tilting theory or `Rep_q(SL₂)` comparison. Layer 10 has only the generic Temperley–Lieb action on [tensor powers of a self-dual object](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/TensorPow/SelfDual.html#TauCeti.tensorPowTLHom).

## The frontier

- **The quantum dimension at `q` (0.4).** What remains is `d_(w·λ)(q) = ε(w) d_λ(q)` for `w ∈ W_ℓ`, and `d_λ(q) = 0` exactly when `λ + ρ` lies on a wall, both under Sawin's bound. The product formula and the alcove theory are in place.
- **The alcove over several simple factors (0.3).** `C_ℓ` needs redefining through the simple-factor splitting. The finiteness of `C_ℓ/X^W` and the semisimplicity criterion would then follow.
- **The category `Rep_q(G)` (1.1).** The next step is to package modules satisfying the weight laws as a rigid, pivotal, `k`-linear monoidal category over `U_k`, inside the now-abelian `FiniteHopfModuleCat`. Everything in Layers 1–8 waits on this.
- **Characters and Weyl modules (1.2–1.3).** These need 1.1. The README's route to `W`-invariance is Lusztig's braid operators on integrable modules.
- **Idempotent completeness in 9.1.** This is the one clause of the general theorem not yet stated on its own.
