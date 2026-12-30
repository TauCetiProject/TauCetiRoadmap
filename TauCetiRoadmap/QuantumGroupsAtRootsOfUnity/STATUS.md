<!--tauceti-status:v1 {"roadmap":"QuantumGroupsAtRootsOfUnity","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20","ts":"2026-12-29T21:58:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"d_λ(±1) = ±dim Δ(λ) in characteristic p, which waits on the character of Δ(λ) there","state":"partial"},{"id":"Layer 1","remaining":"abelian instance; multiplicative characters; surjective half of Δ(λ)'s universal property; ∇(λ); monoidal change of datum; most of 1.5, 1.6, 1.8–1.10","state":"partial"},{"id":"Layer 2","remaining":"integrality of Θ, the braiding and the ribbon twist; only the supplier's generic Θ is present","state":"untouched"},{"id":"Layer 3","remaining":"simplicity Δ(λ) = L(λ) = ∇(λ) beyond rank one, complete reducibility, tensor multiplicities and double-braiding scalars","state":"partial"},{"id":"Layer 4","remaining":"every module statement; only inputs (Brauer–Klimyk, minuscule Pieri and classification, rational dominance induction, counting lemmas) are in","state":"partial"},{"id":"Layer 5","remaining":"PBW lattices, the canonical basis and Weyl-lattice compatibility (5.3–5.5), and transport of 𝐁 to U⁺","state":"partial"},{"id":"Layer 6","remaining":"the based tensor product 6.2, the filtration theorem 6.3 and base change 6.4","state":"partial"},{"id":"Layer 7","remaining":"H^i_q from B_k, H⁰_q(λ) ≅ ∇(λ), Demazure modules, Kempf and Grothendieck vanishing, and the module statements of 7.2–7.3","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"idempotent completeness in 9.1; C(G,q,s), the alcove description, and Kac–Walton for tilting modules (the level-ℓ character ring is in)","state":"partial"},{"id":"Layer 10","remaining":"10.2–10.7 comparisons; the q = 1 centralizer and Rumer–Teller–Weyl; the A₁ fusion rules rest on an assumed tensor recursion","state":"partial"}],"readme_sha":"a34aabe95e29558b364eae8315cc3afd5a72162f013a2c476340d0a0820bb3ae","roadmap":"QuantumGroupsAtRootsOfUnity","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
# Status: QuantumGroupsAtRootsOfUnity

This file documents the status of the QuantumGroupsAtRootsOfUnity roadmap up until `e2c8ac2` (2026-12-29T21:58:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done in substance, and so are the semisimplification theorem of 9.1 and the level-`ℓ` Kac–Walton ring on characters. `Rep_q(G)` is rigid and pivotal, its simple objects are classified by dominant weights, and it decomposes over cosets of the root lattice. It has no abelian instance yet, its characters are not shown to be multiplicative, and `∇(λ)` is absent. Much of Layers 3, 4 and 7 waits on these. Layers 2 and 8 have not begun.

### Named results

- **The orbit theorem for the alcove** — for any root pairing, every regular integral dot orbit of `W_ℓ` meets the alcove `C_ℓ` exactly once ([`existsUnique_dotAction_forall_coroot'_add_weylVector_lt`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/DotOrbit.html#RootPairing.Base.existsUnique_dotAction_forall_coroot'_add_weylVector_lt)).
- **The classification of simple type-1 modules** — in finite type, `λ ↦ L(λ)` is a bijection from the dominant weights to the isomorphism classes of simple objects of `Rep_q(G)`, over every field and at every `q` ([`simpleClassesEquivOfIsFiniteType`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/TypeOne/Classification.html#TauCeti.QuantizedEnvelopingAlgebra.TypeOneModuleCat.simpleClassesEquivOfIsFiniteType)).
- **The quantum dimension as a trace** — on a type-1 module with Weyl character `χ(λ)`, the trace of the pivotal element `K_(2ρ)` is `d_λ(q)` over every field ([`trace_specializedK_twoRho_eq_qWeylDimension`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/QuantumDimension/Trace.html#TauCeti.QuantizedEnvelopingAlgebra.SatisfiesWeightLaws.trace_specializedK_twoRho_eq_qWeylDimension)).
- **The semisimplification theorem** — in a Krull–Schmidt pivotal category whose indecomposables have endomorphisms that are scalars plus nilpotents, the quotient by the negligible ideal is abelian and finite semisimple ([`isFiniteSemisimpleCategory_semisimplification`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Pivotal/Semisimplification.html#TauCeti.isFiniteSemisimpleCategory_semisimplification)).
- **The Kac–Walton formula at level `ℓ`, for characters** — the Weyl characters of the alcove weights form a basis of the level-`ℓ` fusion ring, whose structure constants are the Kac–Walton alternating sums ([`levelFusionBasis_repr_mul`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/KacWalton.html#RootPairing.IsSymmetrizer.levelFusionBasis_repr_mul)).

### Notable definitions and infrastructure

- **The pivotal category `Rep_q(G)`.** [`TypeOneModuleCat`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/TypeOne/Category.html#TauCeti.QuantizedEnvelopingAlgebra.TypeOneModuleCat) is closed under subobjects, quotients, tensor products and both duals, and its characters are [Weyl-invariant](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/TypeOne/Invariance.html#TauCeti.QuantizedEnvelopingAlgebra.SatisfiesWeightLaws.mapDomain_weightAction_formalCharacter). For each coweight `y` with `⟨αᵢ, y⟩ = 2dᵢ`, the element `K_(−y)` gives a [pivotal structure](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/TypeOne/Pivotal.html#TauCeti.QuantizedEnvelopingAlgebra.TypeOneModuleCat.pivotalCategory) whose left and right dimensions are the traces of `K_y` and `K_(−y)`.
- **Change of root datum.** Along a morphism of data, [restriction](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/TypeOne/ChangeOfDatum.html#TauCeti.QuantizedEnvelopingAlgebra.TypeOneModuleCat.changeOfDatum) is fully faithful when `φ^*` is injective. Its [essential image](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/TypeOne/EssImage.html#TauCeti.QuantizedEnvelopingAlgebra.TypeOneModuleCat.essImage_changeOfDatum_iff) consists of the modules with weights in the image of `φ^*`. Each module [splits over the cosets of the root lattice](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/TypeOne/Coset.html#TauCeti.QuantizedEnvelopingAlgebra.IsTypeOne.isInternal_rootCoset), and there are no morphisms between different cosets.

### Roadmap coverage

**Layer 0** is done except for `d_λ(±1) = ±dim Δ(λ)` in characteristic `p`, which waits on the character of `Δ(λ)` there.

**Layers 1, 3, 4, 5, 6, 7, 9 and 10** are partial.
- **Layer 1** has rigidity, pivotality, Weyl-invariant characters, `Δ(λ)`, `L(λ)` and the classification of simples. It also has Weyl filtrations, the coset decomposition, and change of datum with its essential image. Still missing are an abelian instance, multiplicative characters, the surjective half of `Δ(λ)`'s universal property, `∇(λ)`, and monoidal change of datum, as well as most of 1.5, 1.6 and 1.8–1.10.
- **Layer 3** has the surjection `U_q → U_K` and simplicity of `Δ(λ)` in rank one.
- **Layer 4** has only inputs such as Brauer–Klimyk and the minuscule Pieri rule.
- **Layer 5** has the bar involution on `U_A` and `U_A^±` and the comparison 5.2.
- **Layer 6** has based subquotients and transfer along maps, but none of 6.2–6.4.
- **Layer 7** has combinatorial strong linkage, `B_k`, and the string-length quotients. `H^i_q` is not defined.
- **Layer 9** has 9.1 apart from idempotent completeness, and the character side of 9.5.
- **Layer 10** has Clebsch–Gordan, the spin model, clasped webs and binary forms. The `A₁` fusion rules assume a tensor recursion.

**Layers 2 and 8** are untouched. Layer 2 has only the supplier's generic quasi-R-matrix, and there is no tilting theory.

## The frontier

- **An abelian, spherical `Rep_q(G)` (1.1, 2.3).** Finite-dimensional Hopf modules are abelian, and `Rep_q(G)` is closed under subobjects and quotients, with epimorphisms surjective. No abelian instance on `Rep_q(G)` is stated yet. Sphericality and `quantumDim Δ(λ) = d_λ(q)` are not stated either.
- **Multiplicative characters (1.2–1.3).** The character is not yet shown to be multiplicative on tensor products. The character of `Δ(λ)` in characteristic `p`, with `q` algebraic over the prime field, is also open.
- **The universal property of `Δ(λ)`, and `∇(λ)` (1.3–1.4).** Only the injection of `Hom(Δ(λ), M)` into primitive vectors is proved. `∇(λ)` and `Hom(Δ(λ), ∇(μ))` are absent.
- **Monoidal change of datum (1.7).** Change of datum is not yet shown to be monoidal or to preserve duals and the pivotal element. The reduction to a simply connected datum times a torus is not stated.
- **Quantum induction (7.1).** `H^i_q` is not defined. Still to come are `H⁰_q(λ) ≅ ∇(λ)`, the Demazure-module filtration, and Kempf and Grothendieck vanishing.
