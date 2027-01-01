<!--tauceti-status:v1 {"roadmap":"QuantumGroupsAtRootsOfUnity","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"d_λ(±1) = ±dim Δ(λ) in characteristic p, which waits on the character of Δ(λ) there","state":"partial"},{"id":"Layer 1","remaining":"abelian instance; ch Δ(λ) in char p at q algebraic over 𝔽_p; surjective half of Δ(λ)'s universal property; ∇(λ); monoidal change of datum; most of 1.5, 1.6, 1.8–1.10","state":"partial"},{"id":"Layer 2","remaining":"integrality of Θ, the braiding and the ribbon twist; sphericality and quantumDim Δ(λ) = d_λ(q) are in","state":"partial"},{"id":"Layer 3","remaining":"simplicity Δ(λ) = L(λ) = ∇(λ) beyond rank one, complete reducibility in Rep_q(G), tensor multiplicities and double-braiding scalars","state":"partial"},{"id":"Layer 4","remaining":"every module statement; only inputs (Brauer–Klimyk, minuscule Pieri, multiplicative characters, counting lemmas) are in","state":"partial"},{"id":"Layer 5","remaining":"PBW lattices, the canonical basis and Weyl-lattice compatibility (5.3–5.5), and transport of 𝐁 to U⁺","state":"partial"},{"id":"Layer 6","remaining":"the based tensor product 6.2, the filtration theorem 6.3 and base change 6.4","state":"partial"},{"id":"Layer 7","remaining":"H^i_q from B_k, H⁰_q(λ) ≅ ∇(λ), Demazure modules, Kempf and Grothendieck vanishing, and the module statements of 7.2–7.3","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"idempotent completeness in 9.1; C(G,q,s), the alcove description, and Kac–Walton for tilting modules (the level-ℓ character ring is in)","state":"partial"},{"id":"Layer 10","remaining":"10.2–10.7 comparisons; the q = 1 centralizer and Rumer–Teller–Weyl; the A₁ fusion rules rest on an assumed tensor recursion","state":"partial"}],"readme_sha":"a34aabe95e29558b364eae8315cc3afd5a72162f013a2c476340d0a0820bb3ae","roadmap":"QuantumGroupsAtRootsOfUnity","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: QuantumGroupsAtRootsOfUnity

This file documents the status of the QuantumGroupsAtRootsOfUnity roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done in substance, and so are the semisimplification theorem of 9.1 and the level-`ℓ` Kac–Walton ring on characters. `Rep_q(G)` is rigid, pivotal and spherical, with multiplicative characters and simples classified by dominant weights. `Δ(λ)` has the Weyl character and quantum dimension `d_λ(q)` except in positive characteristic with `q` algebraic over the prime field. `Rep_q(G)` has no abelian instance, `∇(λ)` and the braiding are absent, and Layer 8 has not begun.

### Named results

- **The orbit theorem for the alcove** — every regular integral dot orbit of `W_ℓ` meets the alcove `C_ℓ` exactly once ([`existsUnique_dotAction_forall_coroot'_add_weylVector_lt`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/DotOrbit.html#RootPairing.Base.existsUnique_dotAction_forall_coroot'_add_weylVector_lt)).
- **The classification of simple type-1 modules** — in finite type, `λ ↦ L(λ)` is a bijection from the dominant weights to the isomorphism classes of simple objects of `Rep_q(G)` ([`simpleClassesEquivOfIsFiniteType`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/TypeOne/Classification.html#TauCeti.QuantizedEnvelopingAlgebra.TypeOneModuleCat.simpleClassesEquivOfIsFiniteType)).
- **The Weyl character of `Δ(λ)`** — in finite type, `ch Δ(λ) = χ(λ)` whenever the kernel of `ℤ[v, v⁻¹] → k` is not maximal, and in characteristic zero at every `q`, roots of unity included ([`formalCharacter_weylModuleGrading`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/TypeOne/WeylModule/Character.html#TauCeti.QuantizedEnvelopingAlgebra.formalCharacter_weylModuleGrading)).
- **The quantum dimension of `Δ(λ)`** — under the same hypothesis, for the pivotal structure of `2ρ`, the categorical dimension of `Δ(λ)` is `d_λ(q)`, as 2.3 asks ([`quantumDim_weylObject`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/TypeOne/WeylModule/Category.html#TauCeti.QuantizedEnvelopingAlgebra.TypeOneModuleCat.quantumDim_weylObject)).
- **The semisimplification theorem** — in a Krull–Schmidt pivotal category whose indecomposables have endomorphisms that are scalars plus nilpotents, the quotient by the negligible ideal is abelian and finite semisimple ([`isFiniteSemisimpleCategory_semisimplification`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Pivotal/Semisimplification.html#TauCeti.isFiniteSemisimpleCategory_semisimplification)).

### Notable definitions and infrastructure

- **The spherical category `Rep_q(G)`.** [`TypeOneModuleCat`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/TypeOne/Category.html#TauCeti.QuantizedEnvelopingAlgebra.TypeOneModuleCat) is closed under subobjects, quotients, tensor products and both duals. Its [pivotal structure](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/TypeOne/Pivotal.html#TauCeti.QuantizedEnvelopingAlgebra.TypeOneModuleCat.pivotalCategory) comes from `K_(−y)` for any coweight `y` with `⟨αᵢ, y⟩ = 2dᵢ`. In finite type it is [spherical](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/TypeOne/Spherical.html#TauCeti.QuantizedEnvelopingAlgebra.TypeOneModuleCat.sphericalCategory_of_isFiniteType) at every `q`.
- **Blocks over the root lattice and change of datum.** Each module [splits over the cosets of the root lattice](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/TypeOne/Coset.html#TauCeti.QuantizedEnvelopingAlgebra.IsTypeOne.isInternal_rootCoset), with [no `Ext` between cosets](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/TypeOne/OrthogonalDecomposition.html#TauCeti.QuantizedEnvelopingAlgebra.TypeOneModuleCat.ext_eq_zero_of_rootCoset_ne). Restriction along a morphism of data is fully faithful when `φ^*` is injective, and its [essential image](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/TypeOne/EssImage.html#TauCeti.QuantizedEnvelopingAlgebra.TypeOneModuleCat.essImage_changeOfDatum_iff) is the modules with weights in the image of `φ^*`.
- **The level-`ℓ` fusion ring.** The Weyl characters of the alcove weights form a basis with [the Kac–Walton structure constants](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/KacWalton.html#RootPairing.IsSymmetrizer.levelFusionBasis_repr_mul), which is the character side of 9.5.

### Roadmap coverage

**Layer 0** is done except for `d_λ(±1) = ±dim Δ(λ)` in characteristic `p`, which waits on the character of `Δ(λ)` there.

**Layers 1–7, 9 and 10** are partial.
- **Layer 1** has the rigid pivotal category, its characters, `Δ(λ)`, `L(λ)`, the classification of simples, Weyl filtrations, the coset decomposition and change of datum. Still missing are an abelian instance, `ch Δ(λ)` in positive characteristic with `q` algebraic over the prime field, the surjective half of `Δ(λ)`'s universal property, `∇(λ)`, monoidal change of datum, and most of 1.5, 1.6 and 1.8–1.10.
- **Layer 2** has sphericality and `quantumDim Δ(λ) = d_λ(q)` under the hypothesis above, but not the integrality of `Θ`, the braiding or the twist.
- **Layer 3** has the surjection `U_q → U_K`, simplicity of `Δ(λ)` in rank one, and the Weyl character formula for integrable highest-weight modules at generic `q`.
- **Layer 4** has only inputs, such as Brauer–Klimyk and the minuscule Pieri rule.
- **Layer 5** has the bar involution and the comparison 5.2. **Layer 6** has based subquotients but none of 6.2–6.4.
- **Layer 7** has combinatorial strong linkage, `B_k` and the string-length quotients, but `H^i_q` is not defined.
- **Layer 9** has 9.1 apart from idempotent completeness, and the character side of 9.5.
- **Layer 10** has Clebsch–Gordan, the faithful spin model, clasped webs and binary forms. The `A₁` fusion rules assume a tensor recursion.

**Layer 8** is untouched: there is no quantum tilting theory.

## The frontier

- **An abelian `Rep_q(G)` (1.1).** Type-1 modules are closed under subobjects and quotients, with epimorphisms surjective, but no abelian instance is stated.
- **`ch Δ(λ)` in positive characteristic at roots of unity (1.3).** The Weyl character, and with it `quantumDim Δ(λ) = d_λ(q)` and Layer 0's `d_λ(±1) = ±dim Δ(λ)`, is still open when `k` has characteristic `p` and `q` is algebraic over `𝔽_p`.
- **The universal property of `Δ(λ)`, and `∇(λ)` (1.3–1.4).** Only the injection of `Hom(Δ(λ), M)` into primitive vectors is proved. The [contravariant dual](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/ContravariantDual.html#TauCeti.QuantizedEnvelopingAlgebra.ContravariantDual) now satisfies the weight laws, but `∇(λ)` and `Hom(Δ(λ), ∇(μ))` are absent.
- **The braiding (2.1–2.2).** Only the generic quasi-R-matrix is present; its integrality, the braiding and the ribbon twist remain.
- **Quantum induction (7.1).** `H^i_q` is not defined, so `H⁰_q(λ) ≅ ∇(λ)`, Demazure modules and Kempf vanishing are still ahead.
