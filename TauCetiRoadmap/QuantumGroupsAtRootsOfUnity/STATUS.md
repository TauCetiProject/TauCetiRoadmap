<!--tauceti-status:v1 {"roadmap":"QuantumGroupsAtRootsOfUnity","to_sha":"faa3720d842aacee29abc9b1d9d9d9ac8f365267","ts":"2026-12-25T09:01:30Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"d_(w·λ)(q) = ε(w) d_λ(q) and wall vanishing for d_λ(q) itself, and q = ±1; the fundamental-alcove set equality beyond irreducible pairings","state":"partial"},{"id":"Layer 1","remaining":"abelian, monoidal, rigid and pivotal structure on Rep_q(G); multiplicative and W-invariant characters; Weyl modules, simples, highest-weight structure and 1.6–1.8","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"simplicity Δ(λ) = L(λ) = ∇(λ), complete reducibility, tensor multiplicities and double-braiding scalars; only the surjection U_q → U_K is in","state":"partial"},{"id":"Layer 4","remaining":"every module statement; only inputs (Brauer–Klimyk, minuscule Pieri and classification, rational dominance induction, counting lemmas) are in","state":"partial"},{"id":"Layer 5","remaining":"ψ preserving U_A and U_A^± (5.1), and the PBW, canonical-basis and Weyl-lattice statements 5.3–5.5; the comparison 5.2 is in","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"quantum induction, Kempf vanishing and the module statements of 7.2–7.3; strong linkage, its abstract induction and alcove minimality are in","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"idempotent completeness in 9.1; C(G,q,s), the alcove description, and Kac–Walton for tilting modules (only the character-ring version is in)","state":"partial"},{"id":"Layer 10","remaining":"the Temperley–Lieb comparisons 10.2–10.7 and 10.1 for tilting modules; the A₁ fusion rules rest on an assumed tensor recursion","state":"partial"}],"readme_sha":"8af27529436682bb0114f196b38fdc77f65ede4ffa420b0bcf690909d3ad2a3b","roadmap":"QuantumGroupsAtRootsOfUnity","to_sha":"faa3720d842aacee29abc9b1d9d9d9ac8f365267"}-->
# Status: QuantumGroupsAtRootsOfUnity

This file documents the status of the QuantumGroupsAtRootsOfUnity roadmap up until `faa3720` (2026-12-25T09:01:30Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0's alcove geometry is done except for the quantum dimension at `q`. The semisimplification theorem of 9.1 and the combinatorial Kac–Walton fusion ring are proved. `Rep_q(G)` exists but is not yet abelian or monoidal, and the module-theoretic layers wait on it. Layers 0, 1, 3, 4, 5, 7, 9 and 10 are partial. Layers 2, 6 and 8 have not begun.

### Named results

- **The orbit theorem for the alcove** — for a root pairing that need not be irreducible, every regular integral dot orbit of `W_ℓ` contains exactly one dominant weight `y` with `⟨y+ρ, β^∨⟩ < ℓ_β` for all positive roots `β` ([`existsUnique_dotAction_forall_coroot'_add_weylVector_lt`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/DotOrbit.html#RootPairing.Base.existsUnique_dotAction_forall_coroot'_add_weylVector_lt)).
- **The quantum Weyl dimension formula** — `d_λ ∏_{β>0} [(ρ, β)]_v = ∏_{β>0} [(λ+ρ, β)]_v` in `ℤ[v, v⁻¹]` ([`qWeylDimension_mul_qWeylNumerator_zero`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/QuantumDimension.html#RootPairing.qWeylDimension_mul_qWeylNumerator_zero)). At a root of unity the numerator [vanishes exactly on the walls](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/WeylProduct.html#RootPairing.Base.quantumWeylProduct_eq_zero_iff).
- **The semisimplification theorem** — in a Krull–Schmidt pivotal category whose indecomposables have endomorphisms that are scalars plus nilpotents, the quotient by the negligible ideal is abelian and finite semisimple, and its simples are the indecomposables of nonzero dimension ([`isFiniteSemisimpleCategory_semisimplification`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Pivotal/Semisimplification.html#TauCeti.isFiniteSemisimpleCategory_semisimplification)).
- **The Kac–Walton formula, for characters** — `ℤ[M]^W` modulo the fusion ideal has a basis of Weyl characters indexed by a transversal of the free dot orbits of `W ⋉ T`, and its structure constants are the Kac–Walton alternating sums ([`fusionBasis_repr_mul`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Weyl/KacWalton.html#RootPairing.IsFreeDotTransversal.fusionBasis_repr_mul)).
- **The representation ring of `SL₂`** — in characteristic zero it is `ℤ[X]`, with the binary forms of degree `n` going to the Chebyshev polynomial `S_n` ([`representationRingEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/SpecialLinear/BinaryForm/RepresentationRing.html#TauCeti.SpecialLinear.representationRingEquiv)).

### Notable definitions and infrastructure

- **The category `Rep_q(G)`**, [`TypeOneModuleCat`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/TypeOne/Category.html#TauCeti.QuantizedEnvelopingAlgebra.TypeOneModuleCat), is the full subcategory of finite-dimensional Hopf modules that carry a grading satisfying the weight laws.
- **The level-`ℓ` pairing**, [`levelPairing`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/LevelPairing.html#RootPairing.levelPairing), has roots `β^∨/ℓ_β` and coroots `ℓ_β β`. It makes `W_ℓ = W ⋉ M_ℓ` an affine Weyl group.
- **The simply connected cover times a torus**, [`simplyConnectedProdTorus`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Cartan/Datum/SimplyConnectedCover.html#TauCeti.CartanDatum.simplyConnectedProdTorus), with `X ⊆ P ⊕ Z^∨`. This is the lattice side of 1.7 and of 4.1's reduction to `G_sc`.

### Roadmap coverage

**Layer 0** is partial. 0.1–0.3 are done in substance, but the identification of the reductive alcove with the fundamental alcove of `P_ℓ` is stated as a set equality only for irreducible pairings. In 0.4 the product formula, the numerator at a root of unity and the `SL₃` checks are in. The statements for `d_λ(q)` itself and the value at `q = ±1` are not.

**Layers 1, 3, 4, 5, 7, 9 and 10** are partial.
- Layer 1 has `Rep_q(G)` as a Hom-finite category with finite products that is closed under subobjects and quotients. It also has the weight laws at `q = 1` and generators of `U_A`. No abelian, monoidal, rigid or pivotal structure is stated. Of 1.2–1.8, only character additivity and the lattice side of 1.7 are in.
- Layer 3 has only the surjection `U_q → U_K` and its divided powers `Fᵢⁿ/[n]ᵢ!`.
- Layer 4 has only inputs, such as Brauer–Klimyk and the minuscule Pieri rule.
- Layer 5 has the comparison 5.2 of `p` with Lusztig's form, including its rank-one check.
- Layer 7 has strong linkage combinatorially, closed-alcove minimality and the [abstract linkage induction](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Abelian/SerreClass/LinkageInduction.html#CoxeterSystem.exists_iso_of_subquotient).
- Layer 9 has 9.1 apart from idempotent completeness, and the character side of 9.5.
- Layer 10 has Clebsch–Gordan for `SL₂`, the classification of its simples, its representation ring, its dot orbits, `A₁` fusion rules derived from an assumed tensor recursion and independent planar-matching vectors.

**Layers 2, 6 and 8** are untouched. The tree has no quasi-R-matrix, braiding, based modules or tilting theory for `Rep_q(G)`.

## The frontier

- **The structure of `Rep_q(G)` (1.1).** The abelian, `k`-linear monoidal, rigid and pivotal structure for `g` remain. Layers 1–8 wait on this.
- **Characters (1.2).** Additivity is in. Multiplicativity, `W`-invariance and the vanishing of non-dominant primitive vectors remain. The first needs the monoidal structure.
- **The quantum dimension at `q` (0.4).** Dividing the numerator results by `N_q(ρ)`, which is nonzero under Sawin's bound, would give `d_(w·λ)(q) = ε(w) d_λ(q)` and wall vanishing. The case `q = ±1` also remains.
- **The alcove as a Kac–Walton transversal (9.5).** Show that `C_ℓ` is a transversal of the free dot orbits of `W ⋉ M_ℓ`, which should follow from the orbit theorem and the wall results. Matching it with `fusionCoeff` on tilting modules needs Layers 2–8.
- **Temperley–Lieb at `q = 1` (10.4).** Planar-matching vectors are independent, but `injective_spinRep_one`, the centralizer statement and Rumer–Teller–Weyl are not in the tree.
