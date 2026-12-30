<!--tauceti-status:v1 {"roadmap":"QuantumGroupsAtRootsOfUnity","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"d_λ(±1) = ±dim Δ(λ) in characteristic p, which waits on the character of Δ(λ) there","state":"partial"},{"id":"Layer 1","remaining":"multiplicative characters; abelian and pivotal Rep_q(G); surjective half of Δ(λ)'s universal property; ∇(λ) and classification of simples; most of 1.5–1.10","state":"partial"},{"id":"Layer 2","remaining":"integrality of Θ, the braiding and the ribbon twist; only the supplier's generic Θ is present","state":"untouched"},{"id":"Layer 3","remaining":"simplicity Δ(λ) = L(λ) = ∇(λ) beyond rank one, complete reducibility, tensor multiplicities and double-braiding scalars","state":"partial"},{"id":"Layer 4","remaining":"every module statement; only inputs (Brauer–Klimyk, minuscule Pieri and classification, rational dominance induction, counting lemmas) are in","state":"partial"},{"id":"Layer 5","remaining":"PBW lattices, the canonical basis and Weyl-lattice compatibility (5.3–5.5), and transport of 𝐁 to U⁺","state":"partial"},{"id":"Layer 6","remaining":"the based tensor product 6.2, the filtration theorem 6.3 and base change 6.4; based subquotients and transfer along maps are in","state":"partial"},{"id":"Layer 7","remaining":"H^i_q from B_k, H⁰_q(λ) ≅ ∇(λ), Demazure modules, Kempf and Grothendieck vanishing, and the module statements of 7.2–7.3","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"idempotent completeness in 9.1; C(G,q,s), the alcove description, and Kac–Walton for tilting modules (the level-ℓ character ring is in)","state":"partial"},{"id":"Layer 10","remaining":"10.2–10.7 comparisons; the q = 1 centralizer and Rumer–Teller–Weyl; the A₁ fusion rules rest on an assumed tensor recursion","state":"partial"}],"readme_sha":"8ff737a0348c0aeba7c54e542b90ff4e1aa11638687c6127a4dbadf0ebdf9d4e","roadmap":"QuantumGroupsAtRootsOfUnity","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: QuantumGroupsAtRootsOfUnity

This file documents the status of the QuantumGroupsAtRootsOfUnity roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done in substance. The semisimplification theorem of 9.1 and the level-`ℓ` Kac–Walton ring on characters are proved. `Rep_q(G)` is now rigid with Weyl-invariant characters, and `Δ(λ)` and its simple head `L(λ)` exist at every `q`. But `Rep_q(G)` is not yet abelian or pivotal, and `∇(λ)` is absent. Much of Layers 3, 4 and 7 waits on those. Layers 2 and 8 have not begun.

### Named results

- **The orbit theorem for the alcove** — for any root pairing, every regular integral dot orbit of `W_ℓ` meets the alcove `C_ℓ` exactly once ([`existsUnique_dotAction_forall_coroot'_add_weylVector_lt`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/DotOrbit.html#RootPairing.Base.existsUnique_dotAction_forall_coroot'_add_weylVector_lt)).
- **Weyl invariance of characters** — over every field and at every `q ∈ kˣ`, the character of a finite-dimensional type-1 module is `W`-invariant, because weight spaces in one Weyl orbit are isomorphic ([`mapDomain_weightAction_formalCharacter`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/TypeOne/Invariance.html#TauCeti.QuantizedEnvelopingAlgebra.SatisfiesWeightLaws.mapDomain_weightAction_formalCharacter)).
- **The quantum dimension as a trace** — on a type-1 module with Weyl character `χ(λ)`, the trace of the pivotal element `K_(2ρ)` is `d_λ(q)` over every field ([`trace_specializedK_twoRho_eq_qWeylDimension`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/QuantumDimension/Trace.html#TauCeti.QuantizedEnvelopingAlgebra.SatisfiesWeightLaws.trace_specializedK_twoRho_eq_qWeylDimension)).
- **The semisimplification theorem** — take a Krull–Schmidt pivotal category whose indecomposables have endomorphisms that are scalars plus nilpotents. Its quotient by the negligible ideal is abelian and finite semisimple ([`isFiniteSemisimpleCategory_semisimplification`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Pivotal/Semisimplification.html#TauCeti.isFiniteSemisimpleCategory_semisimplification)).
- **The Kac–Walton formula at level `ℓ`, for characters** — the Weyl characters of the alcove weights form a basis of the level-`ℓ` fusion ring, whose structure constants are the Kac–Walton alternating sums ([`levelFusionBasis_repr_mul`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/KacWalton.html#RootPairing.IsSymmetrizer.levelFusionBasis_repr_mul)).

### Notable definitions and infrastructure

- **The category `Rep_q(G)`**, [`TypeOneModuleCat`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/TypeOne/Category.html#TauCeti.QuantizedEnvelopingAlgebra.TypeOneModuleCat), is closed under subobjects, quotients, tensor products and both duals. It is rigid because the [finite-dimensional `U_k`-modules are](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/TypeOne/Rigid.html#TauCeti.QuantizedEnvelopingAlgebra.instRigidCategoryFiniteHopfModuleCatIntegralFormBaseChange). The square of the antipode is [conjugation by `K_(−y)`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/PivotalElement.html#TauCeti.QuantizedEnvelopingAlgebra.antipode_antipode_integralFormBaseChange) for `y` representing `2ρ`, which is 1.1's pivotal element.
- **Weyl modules and their heads.** [`Δ(λ) = k ⊗_A V_A(λ)`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/TypeOne/WeylModule/Basic.html#TauCeti.QuantizedEnvelopingAlgebra.weylModule) is type-1 with `End Δ(λ) = k` at every `q`. Its quotient by the radical, [`L(λ)`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/TypeOne/Simple.html#TauCeti.QuantizedEnvelopingAlgebra.simpleModule), is simple, and [`L(λ) ≅ L(μ)` only for `λ = μ`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/TypeOne/Simple.html#TauCeti.QuantizedEnvelopingAlgebra.nonempty_simpleModule_linearEquiv_iff).
- **The quantum Borel subalgebra `B_k`** is a [Hopf algebra](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/Borel/Hopf.html#TauCeti.QuantizedEnvelopingAlgebra.instHopfAlgebraSpecializedNegativeBorel), and each minimal parabolic `P_i` is [free over it on the `Eᵢ^(n)`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/Borel/MinimalParabolic.html#TauCeti.QuantizedEnvelopingAlgebra.existsUnique_linearCombination_specializedDividedE_eq). These feed 7.1.

### Roadmap coverage

**Layer 0** is done except for `d_λ(±1) = ±dim Δ(λ)` in characteristic `p`, which waits on the character of `Δ(λ)` there. Sawin's Lemma 9 is in: [`d_λ(u)` vanishes exactly on walls](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/QuantumDimension/AffineWeyl.html#RootPairing.IsSymmetrizer.laurentEval_qWeylDimension_eq_zero_iff).

**Layers 1, 3, 4, 5, 6, 7, 9 and 10** are partial.
- **Layer 1:** rigidity, `W`-invariant characters, `Δ(λ)`, `L(λ)`, Weyl filtrations, reflection isomorphisms and change of datum are in. Still missing are multiplicative characters, the abelian and pivotal structures, the surjective half of `Δ(λ)`'s universal property, `∇(λ)` and the classification of simples, and most of 1.5–1.10.
- **Layer 3:** the surjection `U_q → U_K` and simplicity of `Δ(λ)` in rank one are in.
- **Layer 4:** only inputs such as Brauer–Klimyk and the minuscule Pieri rule are in.
- **Layer 5:** the bar involution on `U_A` and `U_A^±` (5.1) and the comparison 5.2 are in.
- **Layer 6:** based modules pass to subquotients spanned by part of the basis and along basis-respecting maps. None of 6.2–6.4 is in.
- **Layer 7:** combinatorial strong linkage, `B_k`, and string-length quotients compatible with base change are in. `H^i_q` is not.
- **Layer 9:** 9.1 is in apart from idempotent completeness, and so is the character side of 9.5.
- **Layer 10:** Clebsch–Gordan, the spin model, clasped webs and binary forms are in; the `A₁` fusion rules assume a tensor recursion.

**Layers 2 and 8** are untouched: Layer 2 has only the supplier's generic quasi-R-matrix, and there is no tilting theory.

## The frontier

- **Pivotal and abelian structure on `Rep_q(G)` (1.1).** The [pivotal structure on finite-dimensional Hopf modules](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FiniteHopfModuleCat/Pivotal.html#TauCeti.FiniteHopfModuleCat.pivotalCategory) for a group-like `g` implementing `S²` is in, and so is the formula for `S²`. They have not been assembled into a pivotal `Rep_q(G)`, and no abelian instance is stated.
- **Multiplicative characters (1.2–1.3).** The character is not yet shown to be multiplicative on tensor products. The character of `Δ(λ)` in characteristic `p`, with `q` algebraic over the prime field, is also open.
- **The universal property of `Δ(λ)`, and `∇(λ)` (1.3–1.4).** Only the injection of `Hom(Δ(λ), M)` into primitive vectors is proved. `∇(λ)` and the bijection between `X⁺` and the simple classes are absent.
- **Quantum induction (7.1).** `H^i_q` is not defined. `H⁰_q(λ) ≅ ∇(λ)`, the Demazure-module filtration, and Kempf and Grothendieck vanishing remain.
- **Integrality of the quasi-R-matrix (2.1).** `Θ` exists generically. Still to come are `Θ_ν ∈ U_A^- ⊗ U_A^+`, the linearity of `τ ∘ D ∘ Θ` and the hexagon identities.
