<!--tauceti-status:v1 {"roadmap":"QuantumGroupsAtRootsOfUnity","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189","ts":"2026-12-28T18:21:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"d_λ(±1) = ±dim Δ(λ) in characteristic p, which waits on the character of Δ(λ) there","state":"partial"},{"id":"Layer 1","remaining":"left duals and abelian/rigid/pivotal Rep_q(G); W-invariant multiplicative characters; universal property of Δ(λ); ∇, L(λ); most of 1.5–1.10","state":"partial"},{"id":"Layer 2","remaining":"integrality of Θ, the braiding and the ribbon twist; only the supplier's generic Θ is present","state":"untouched"},{"id":"Layer 3","remaining":"simplicity Δ(λ) = L(λ) = ∇(λ) beyond rank one, complete reducibility, tensor multiplicities and double-braiding scalars","state":"partial"},{"id":"Layer 4","remaining":"every module statement; only inputs (Brauer–Klimyk, minuscule Pieri and classification, rational dominance induction, counting lemmas) are in","state":"partial"},{"id":"Layer 5","remaining":"PBW lattices, the canonical basis and Weyl-lattice compatibility (5.3–5.5), and transport of 𝐁 to U⁺","state":"partial"},{"id":"Layer 6","remaining":"the based tensor product 6.2, the filtration theorem 6.3 and base change 6.4; only based-module definitions and bar bases on subquotients are in","state":"partial"},{"id":"Layer 7","remaining":"H^i_q from B_k, H⁰_q(λ) ≅ ∇(λ), Demazure modules, Kempf and Grothendieck vanishing, and the module statements of 7.2–7.3","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"idempotent completeness in 9.1; C(G,q,s), the alcove description, and Kac–Walton for tilting modules (the level-ℓ character ring is in)","state":"partial"},{"id":"Layer 10","remaining":"10.2–10.7 comparisons; the q = 1 centralizer and Rumer–Teller–Weyl; the A₁ fusion rules rest on an assumed tensor recursion","state":"partial"}],"readme_sha":"0b96d5f66ec064387c10d832fa60060fa0b922eeda14d8b9a637724d952a875a","roadmap":"QuantumGroupsAtRootsOfUnity","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189"}-->
# Status: QuantumGroupsAtRootsOfUnity

This file documents the status of the QuantumGroupsAtRootsOfUnity roadmap up until `1473730` (2026-12-28T18:21:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done in substance. The semisimplification theorem of 9.1 and the level-`ℓ` Kac–Walton ring on characters are proved. Weyl modules `Δ(λ)` exist at every `q`, but `Rep_q(G)` is not yet abelian, rigid or pivotal, and much of Layers 3, 4, 7 and 8 waits on that. Layers 2 and 8 have not begun.

### Named results

- **The orbit theorem for the alcove**: for any root pairing, every regular integral dot orbit of `W_ℓ` meets the alcove `C_ℓ` exactly once ([`existsUnique_dotAction_forall_coroot'_add_weylVector_lt`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/DotOrbit.html#RootPairing.Base.existsUnique_dotAction_forall_coroot'_add_weylVector_lt)).
- **Sawin's Lemma 9 for the quantum Weyl dimension**: suppose `u²` is a primitive `ℓ`-th root of unity and `ρ` lies on no wall. Then `d_λ(u)` is alternating under the dot action of `W_ℓ`, and it [vanishes exactly when `λ + ρ` is on a wall](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/QuantumDimension/AffineWeyl.html#RootPairing.IsSymmetrizer.laurentEval_qWeylDimension_eq_zero_iff).
- **The quantum dimension as a trace**: on a type-1 module with Weyl character `χ(λ)`, the trace of the pivotal element `K_(2ρ)` is `d_λ(q)` over every field ([`trace_specializedK_twoRho_eq_qWeylDimension`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/QuantumDimension/Trace.html#TauCeti.QuantizedEnvelopingAlgebra.SatisfiesWeightLaws.trace_specializedK_twoRho_eq_qWeylDimension)).
- **The semisimplification theorem**: take a Krull–Schmidt pivotal category whose indecomposables have endomorphisms that are scalars plus nilpotents. Its quotient by the negligible ideal is abelian and finite semisimple ([`isFiniteSemisimpleCategory_semisimplification`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Pivotal/Semisimplification.html#TauCeti.isFiniteSemisimpleCategory_semisimplification)).
- **The Kac–Walton formula at level `ℓ`, for characters**: the Weyl characters of the alcove weights form a basis of the level-`ℓ` fusion ring, and its structure constants are the Kac–Walton alternating sums ([`levelFusionBasis_repr_mul`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/KacWalton.html#RootPairing.IsSymmetrizer.levelFusionBasis_repr_mul)).

### Notable definitions and infrastructure

- **The category `Rep_q(G)`**, [`TypeOneModuleCat`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/TypeOne/Category.html#TauCeti.QuantizedEnvelopingAlgebra.TypeOneModuleCat), is closed under subobjects, quotients, tensor products and right duals. The square of the antipode is [conjugation by `K_(−y)`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/PivotalElement.html#TauCeti.QuantizedEnvelopingAlgebra.antipode_antipode_integralFormBaseChange) for `y` representing `2ρ`. This is 1.1's pivotal element.
- **Weyl modules** [`Δ(λ) = k ⊗_A V_A(λ)`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/TypeOne/WeylModule/Basic.html#TauCeti.QuantizedEnvelopingAlgebra.weylModule) are type-1 with [`End Δ(λ) = k`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/TypeOne/WeylModule/Basic.html#TauCeti.QuantizedEnvelopingAlgebra.bijective_algebraMap_end_weylModule) at every `q`. In characteristic zero their weight multiplicities are the generic ones.
- **The quantum Borel subalgebra `B_k`** is a [Hopf algebra](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/Borel/Hopf.html#TauCeti.QuantizedEnvelopingAlgebra.instHopfAlgebraSpecializedNegativeBorel). Each minimal parabolic `P_i` is [free over it on the `Eᵢ^(n)`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/Borel/MinimalParabolic.html#TauCeti.QuantizedEnvelopingAlgebra.existsUnique_linearCombination_specializedDividedE_eq); these are inputs to 7.1.

### Roadmap coverage

**Layer 0** is done except for one item. The level-`ℓ` pairing, `W_ℓ`, the alcove and `d_λ` are all in. So are [`d_λ(1)` as the dimension of any module of Weyl character](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/QuantumDimension/AffineWeyl.html#RootPairing.laurentEval_one_qWeylDimension) and the sign at `−1`. What remains is `d_λ(±1) = ±dim Δ(λ)` in characteristic `p`, where the character of `Δ(λ)` is not known.

**Layers 1, 3, 4, 5, 6, 7, 9 and 10** are partial.
- **Layer 1:** `Δ(λ)`, Weyl filtrations, the reflection isomorphisms `M_μ ≅ M_(sᵢμ)` and change of datum are in. For 1.5's truncation route to `Ext²` vanishing, [base change of truncations](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/Weight/Quotient/Truncation.html#TauCeti.QuantizedEnvelopingAlgebra.quotientWeightsOutsideBaseChangeEquiv) and semicontinuity of their dimension are in.
- **Layer 3:** the surjection `U_q → U_K` and simplicity of `Δ(λ)` in rank one are in.
- **Layer 4:** only its inputs are in, such as Brauer–Klimyk and the minuscule Pieri rule.
- **Layer 5:** 5.1's own target is in, since [Lusztig's bar involution preserves `U_A`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/Bar.html#TauCeti.QuantizedEnvelopingAlgebra.lusztigBar_mem_integralForm_iff) and `U_A^±`. The comparison 5.2 is also in.
- **Layer 6:** based modules are defined, and bar-invariant bases pass to submodules and quotients spanned by part of the basis. None of 6.2–6.4 is in.
- **Layer 7:** combinatorial strong linkage, its abstract induction, `B_k` and string-length quotients for Demazure modules are in.
- **Layer 9:** 9.1 is in apart from idempotent completeness, and so is the character side of 9.5.
- **Layer 10:** Clebsch–Gordan and the representation ring of `SL₂`, the faithful spin model, clasped webs and binary forms as the Jones–Wenzl image are in; the `A₁` fusion rules rest on an assumed tensor recursion.

**Layers 2 and 8** are untouched. Only the supplier's generic quasi-R-matrix is present for Layer 2, and there is no tilting theory.

## The frontier

- **The rest of 1.1's structure on `Rep_q(G)`.** Closure under left duals, and with it rigidity, is missing, and so is an abelian instance.
- **Characters (1.2).** `W`-invariance and multiplicativity of type-1 characters are not stated. The character of `Δ(λ)` in characteristic `p` with `q` algebraic over the prime field is also open.
- **The universal property of `Δ(λ)` (1.3).** Only the injection of `Hom(Δ(λ), M)` into primitive vectors is proved. The presented Weyl module is identified with `Δ(λ)` only when there is at most one simple root.
- **Quantum induction (7.1).** `H^i_q` is not defined. `H⁰_q(λ) ≅ ∇(λ)`, the Demazure-module filtration, and Kempf and Grothendieck vanishing remain. `∇(λ)` waits on 1.4.
- **Integrality of the quasi-R-matrix (2.1).** `Θ` exists over the generic algebra. `Θ_ν ∈ U_A^- ⊗ U_A^+`, the linearity of `τ ∘ D ∘ Θ` and the hexagon identities remain.
