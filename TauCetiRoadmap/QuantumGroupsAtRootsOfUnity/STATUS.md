<!--tauceti-status:v1 {"roadmap":"QuantumGroupsAtRootsOfUnity","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5","ts":"2026-12-26T12:17:55Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"d_(w·λ)(q) = ε(w) d_λ(q) and wall vanishing for d_λ(q) itself, and q = ±1; the fundamental-alcove set equality beyond irreducible pairings","state":"partial"},{"id":"Layer 1","remaining":"abelian, rigid, pivotal Rep_q(G); multiplicative and W-invariant characters; Weyl modules Δ(λ) as objects, simples, 1.3–1.8","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"simplicity Δ(λ) = L(λ) = ∇(λ), complete reducibility, tensor multiplicities and double-braiding scalars; only the surjection U_q → U_K is in","state":"partial"},{"id":"Layer 4","remaining":"every module statement; only inputs (Brauer–Klimyk, minuscule Pieri and classification, rational dominance induction, counting lemmas) are in","state":"partial"},{"id":"Layer 5","remaining":"ψ preserving U_A and U_A^± (5.1), and the PBW, canonical-basis and Weyl-lattice statements 5.3–5.5; the comparison 5.2 is in","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"quantum induction, Kempf vanishing and the module statements of 7.2–7.3; strong linkage, its well-foundedness and the abstract induction are in","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"idempotent completeness in 9.1; C(G,q,s), the alcove description, and Kac–Walton for tilting modules (only the character-ring version is in)","state":"partial"},{"id":"Layer 10","remaining":"10.2–10.7 comparisons; the q = 1 centralizer, Rumer–Teller–Weyl, and JW image ≅ binary forms; the A₁ fusion rules rest on an assumed tensor recursion","state":"partial"}],"readme_sha":"8af27529436682bb0114f196b38fdc77f65ede4ffa420b0bcf690909d3ad2a3b","roadmap":"QuantumGroupsAtRootsOfUnity","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5"}-->
# Status: QuantumGroupsAtRootsOfUnity

This file documents the status of the QuantumGroupsAtRootsOfUnity roadmap up until `c7483bb` (2026-12-26T12:17:55Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0's alcove geometry is done except for the quantum dimension at `q`. The semisimplification theorem of 9.1, the combinatorial Kac–Walton fusion ring and the faithful Temperley–Lieb spin model are proved. `Rep_q(G)` is a monoidal subcategory closed under duals, but not yet abelian, rigid or pivotal, and the module-theoretic layers wait on it. Layers 0, 1, 3, 4, 5, 7, 9 and 10 are partial. Layers 2, 6 and 8 have not begun.

### Named results

- **The orbit theorem for the alcove**: for a root pairing that need not be irreducible, every regular integral dot orbit of `W_ℓ` contains exactly one dominant weight `y` with `⟨y+ρ, β^∨⟩ < ℓ_β` for all positive roots `β` ([`existsUnique_dotAction_forall_coroot'_add_weylVector_lt`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/DotOrbit.html#RootPairing.Base.existsUnique_dotAction_forall_coroot'_add_weylVector_lt)).
- **The quantum Weyl dimension formula**: `d_λ ∏_{β>0} [(ρ, β)]_v = ∏_{β>0} [(λ+ρ, β)]_v` in `ℤ[v, v⁻¹]` ([`qWeylDimension_mul_qWeylNumerator_zero`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/QuantumDimension.html#RootPairing.qWeylDimension_mul_qWeylNumerator_zero)).
- **The semisimplification theorem**: take a Krull–Schmidt pivotal category whose indecomposables have endomorphisms that are scalars plus nilpotents. Its quotient by the negligible ideal is abelian and finite semisimple, and its simples are the indecomposables of nonzero dimension ([`isFiniteSemisimpleCategory_semisimplification`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Pivotal/Semisimplification.html#TauCeti.isFiniteSemisimpleCategory_semisimplification)).
- **The Kac–Walton formula, for characters**: in `ℤ[M]^W` modulo the fusion ideal, the Weyl characters indexed by a transversal of the free dot orbits of `W ⋉ T` form a basis, and the structure constants in that basis are the Kac–Walton alternating sums ([`fusionBasis_repr_mul`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Weyl/KacWalton.html#RootPairing.IsFreeDotTransversal.fusionBasis_repr_mul)).
- **Faithfulness of the spin model**: over every commutative ring and for every unit `q`, the spin representation of `TL_n` at loop value `−(q + q⁻¹)` is injective ([`spinRep_injective`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Spin/Faithful.html#TauCeti.TemperleyLieb.spinRep_injective)). This is 10.4's `injective_spinRep_one`, at every `q`.

### Notable definitions and infrastructure

- **The category `Rep_q(G)`**, [`TypeOneModuleCat`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/TypeOne/Category.html#TauCeti.QuantizedEnvelopingAlgebra.TypeOneModuleCat), is the full subcategory of finite-dimensional Hopf modules that carry a grading satisfying the weight laws. It is closed under subobjects, quotients, finite products and tensor products. It contains the unit, and it is closed under [duals](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/TypeOne/Dual.html#TauCeti.QuantizedEnvelopingAlgebra.IsTypeOne.dual).
- **The level-`ℓ` pairing**, [`levelPairing`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/LevelPairing.html#RootPairing.levelPairing), has roots `β^∨/ℓ_β` and coroots `ℓ_β β`. It makes `W_ℓ = W ⋉ M_ℓ` an affine Weyl group.
- **The Weyl lattice** [`weylLattice`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Module/WeylLattice/Basic.html#TauCeti.QuantizedEnvelopingAlgebra.weylLattice) `V_A(λ) = U_A · v_λ` is the integral form from which 1.3's `Δ(λ) = k ⊗_A V_A(λ)` is to be built. It is finitely generated, with a highest-weight piece free of rank one.

### Roadmap coverage

**Layer 0** is partial. 0.1–0.3 are done in substance, though the set equality with the fundamental alcove of `P_ℓ` is stated only for irreducible pairings. In 0.4 the product formula, the numerator at a root of unity (which [vanishes exactly on the walls](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/WeylProduct.html#RootPairing.Base.quantumWeylProduct_eq_zero_iff)) and the `SL₃` checks are in, but not the statements for `d_λ(q)` itself or `q = ±1`.

**Layers 1, 3, 4, 5, 7, 9 and 10** are partial.
- **Layer 1:** `Rep_q(G)` as a Hom-finite monoidal subcategory closed under duals, the weight laws at `q = 1`, generators of `U_A`, additive characters, and the rank-one freeness of `R ⊗_A V_A(λ)`. Weyl modules are not yet objects.
- **Layer 3:** only the surjection `U_q → U_K`.
- **Layer 4:** only inputs, such as Brauer–Klimyk and the minuscule classification.
- **Layer 5:** the comparison 5.2.
- **Layer 7:** strong linkage combinatorially, well-founded, together with the abstract linkage induction.
- **Layer 9:** 9.1 apart from idempotent completeness, and the character side of 9.5.
- **Layer 10:** Clebsch–Gordan, the simples and the representation ring for `SL₂`; the faithful spin model and the [Jones–Wenzl symmetrizer](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Spin/Symmetrizer.html#TauCeti.TemperleyLieb.spinRep_one_jonesWenzl); [clasped webs](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Category/JonesWenzl/Clasp.html#TauCeti.TLCat.envelopeClaspedHomEquiv) between Jones–Wenzl objects; [tensor-power generation](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/SpecialLinear/Standard/TensorPower.html#TauCeti.SpecialLinear.tensorPowRetractHull_eq_top) of `Rep(SLₙ)` in characteristic zero; and `A₁` fusion rules from an assumed tensor recursion.

**Layers 2, 6 and 8** are untouched. The tree has no quasi-R-matrix, braiding, based modules or tilting theory for `Rep_q(G)`.

## The frontier

- **The rest of 1.1's structure on `Rep_q(G)`.** The unit, tensor products and duals are in. The abelian, rigid and pivotal structure is not stated. Layers 1–8 wait on this.
- **Weyl modules (1.3).** What remains is `Δ(λ) = k ⊗_A V_A(λ)` as a type-1 object, its character and its universal property.
- **Characters (1.2).** Multiplicativity, `W`-invariance and the vanishing of non-dominant primitive vectors remain.
- **The quantum dimension at `q` (0.4).** Dividing the numerator results by `N_q(ρ)`, which is nonzero under Sawin's bound, would give `d_(w·λ)(q) = ε(w) d_λ(q)` and wall vanishing. The case `q = ±1` also remains.
- **Temperley–Lieb at `q = 1` (10.4–10.5).** Faithfulness is in. Still missing: the centralizer statement `range_spinRep_one_eq_centralizer`, Rumer–Teller–Weyl, and the identification of the Jones–Wenzl image with the binary forms.
