<!--tauceti-status:v1 {"roadmap":"QuantumGroupsAtRootsOfUnity","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"d_(w·λ)(q) = ε(w) d_λ(q) and wall vanishing for d_λ(q) itself, and q = ±1; the fundamental-alcove set equality beyond irreducible pairings","state":"partial"},{"id":"Layer 1","remaining":"abelian, monoidal, rigid and pivotal structure on Rep_q(G); then characters, Weyl modules, simples, highest-weight structure and 1.6–1.8","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"every module statement; only inputs (Brauer–Klimyk, minuscule Pieri and classification, rational dominance induction, counting lemmas) are in","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"quantum induction, Kempf vanishing and the module statements of 7.2–7.3; strong linkage, its abstract induction and alcove minimality are in","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"idempotent completeness in 9.1; then C(G,q,s), the alcove description and Kac–Walton, which need Layers 1–8","state":"partial"},{"id":"Layer 10","remaining":"the Temperley–Lieb comparisons 10.2–10.7 and 10.1 for actual tilting modules; the A₁ fusion rules are derived only from an assumed tensor recursion","state":"partial"}],"readme_sha":"8af27529436682bb0114f196b38fdc77f65ede4ffa420b0bcf690909d3ad2a3b","roadmap":"QuantumGroupsAtRootsOfUnity","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: QuantumGroupsAtRootsOfUnity

This file documents the status of the QuantumGroupsAtRootsOfUnity roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0's alcove geometry is done apart from the quantum dimension at `q`, and the orbit theorem now holds over several simple factors. The semisimplification theorem of 9.1 is proved. `Rep_q(G)` exists but is not yet shown abelian, monoidal, rigid or pivotal. Layers 0, 1, 4, 7, 9 and 10 are partial; Layers 2, 3, 5, 6 and 8 have not begun.

### Named results

- **The orbit theorem for the alcove** — for a root pairing that need not be irreducible, every regular integral dot orbit of `W_ℓ` contains exactly one dominant weight `y` with `⟨y+ρ, β^∨⟩ < ℓ_β` for all positive roots `β` ([`existsUnique_dotAction_forall_coroot'_add_weylVector_lt`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/DotOrbit.html#RootPairing.Base.existsUnique_dotAction_forall_coroot'_add_weylVector_lt)).
- **The quantum Weyl dimension formula** — `d_λ ∏_{β>0} [(ρ, β)]_v = ∏_{β>0} [(λ+ρ, β)]_v` in `ℤ[v, v⁻¹]` ([`qWeylDimension_mul_qWeylNumerator_zero`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/QuantumDimension.html#RootPairing.qWeylDimension_mul_qWeylNumerator_zero)). At a root of unity the numerator is `W_ℓ`-alternating and [vanishes exactly on the walls](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/WeylProduct.html#RootPairing.Base.quantumWeylProduct_eq_zero_iff).
- **The semisimplification theorem** — in a Krull–Schmidt pivotal category whose indecomposables have endomorphisms that are scalars plus nilpotents, the quotient by the negligible ideal is abelian and finite semisimple, with the indecomposables of nonzero dimension as simples ([`isFiniteSemisimpleCategory_semisimplification`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Pivotal/Semisimplification.html#TauCeti.isFiniteSemisimpleCategory_semisimplification)).
- **The simple representations of `SL₂`** — over every field, each simple object of `Rep(SL₂)` is the socle of the binary forms of exactly one degree, and in characteristic zero it is the binary forms themselves ([`existsUnique_nonempty_iso_binaryForms`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/SpecialLinear/BinaryForm/Simple/Object.html#TauCeti.SpecialLinear.existsUnique_nonempty_iso_binaryForms)).
- **The strong linkage principle, abstractly** — for objects `H j w x` indexed by a Coxeter system, every simple subquotient is some `L σ` of weight `x` or below ([`exists_iso_of_subquotient`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Abelian/SerreClass/LinkageInduction.html#CoxeterSystem.exists_iso_of_subquotient)).

### Notable definitions and infrastructure

- **The category `Rep_q(G)`** [`TypeOneModuleCat`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/TypeOne/Category.html#TauCeti.QuantizedEnvelopingAlgebra.TypeOneModuleCat) is the full subcategory of finite-dimensional Hopf modules carrying a grading that satisfies the weight laws.
- **The level-`ℓ` pairing** [`levelPairing`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/LevelPairing.html#RootPairing.levelPairing), with roots `β^∨/ℓ_β` and coroots `ℓ_β β`, makes `W_ℓ = W ⋉ M_ℓ` an ordinary affine Weyl group.
- **The rational dominance order** [`RatLE`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Dominance/Rational.html#RootPairing.Base.RatLE), `μ ≤_ℚ λ`, is [well founded on dominant weights](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Dominance/WellFounded.html#RootPairing.Base.wellFounded_ratLE_ne_dominantChamber). It drives 4.1's reduction to fundamental weights.

### Roadmap coverage

**Layer 0** is partial. 0.1–0.3 are done in substance: the [reductive alcove](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/ReductiveAlcove/Basic.html#RootPairing.Base.rootLevelAlcove) is finite modulo `X^W`, satisfies the finiteness criterion, and meets each regular orbit once. Its identification with `{λ ∈ X⁺ : λ + ρ ∈ fundamentalAlcove P_ℓ}` is stated as a set equality only for irreducible pairings. In 0.4 the product formula, `X^W`-invariance, the numerator at a root of unity and the `SL₃` checks are in. The statements for `d_λ(q)` itself and the value at `q = ±1` are not.

**Layers 1, 4, 7, 9 and 10** are partial.
- Layer 1 has `Rep_q(G)` as a Hom-finite category with finite products, closed under subobjects and quotients, plus the weight laws at `q = 1` and [generators of `U_A`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/Generators.html#TauCeti.QuantizedEnvelopingAlgebra.integralForm_eq_adjoin). No abelian, monoidal, rigid or pivotal structure is stated, and nothing from 1.2 on is in.
- Layer 4 has only inputs: Brauer–Klimyk, the minuscule Pieri rule, the classification of minuscule fundamental weights in every type, the rational dominance induction, a filtration-counting lemma, string bases and a weight-ordered basis of type-1 modules.
- Layer 7 has the [strong linkage relation](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Linkage.html#RootPairing.Base.StronglyLinked), closed-alcove minimality and the abstract linkage induction. It has no quantum induction and no Kempf vanishing.
- Layer 9 has 9.1, apart from idempotent completeness of the quotient stated on its own.
- Layer 10 has the Clebsch–Gordan rule for `SL₂` in characteristic zero, the classification of simples, the `SL₂` dot orbits, and the `A₁` fusion rules derived from a tensor recursion taken as a hypothesis. The Temperley–Lieb comparisons are absent.

**Layers 2, 3, 5, 6 and 8** are untouched: the tree has no quasi-R-matrix, braiding, canonical basis, based module or tilting theory for `Rep_q(G)`.

## The frontier

- **The structure of `Rep_q(G)` (1.1).** The abelian, `k`-linear monoidal, rigid and pivotal structure for `g` remain. Layers 1–8 wait on this.
- **The quantum dimension at `q` (0.4).** Divide the numerator results by `N_q(ρ)`, nonzero under Sawin's bound, to get `d_(w·λ)(q) = ε(w) d_λ(q)` and wall vanishing. The case `q = ±1` also remains.
- **Characters and Weyl modules (1.2–1.3).** These need 1.1. Once they exist, 4.1–4.3 can be assembled from inputs already proved.
- **Quantum induction and Kempf vanishing (7.1).** The abstract strong linkage induction is in; it needs the modules `H^i_q(w·λ)` and their vanishing theorems to apply to.
- **Temperley–Lieb at `q = 1` (10.4).** This needs only `FGComoduleCat`. Injectivity of the spin representation at `q = 1` and the centralizer statement are not in the tree.
