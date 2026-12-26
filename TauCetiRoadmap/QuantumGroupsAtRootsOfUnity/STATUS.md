<!--tauceti-status:v1 {"roadmap":"QuantumGroupsAtRootsOfUnity","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b","ts":"2026-12-25T16:43:08Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"d_(w·λ)(q) = ε(w) d_λ(q) and wall vanishing for d_λ(q) itself, and q = ±1; the fundamental-alcove set equality beyond irreducible pairings","state":"partial"},{"id":"Layer 1","remaining":"unit and duals type-1; abelian, monoidal, rigid, pivotal Rep_q(G); multiplicative and W-invariant characters; Weyl modules, simples, 1.3–1.8","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"simplicity Δ(λ) = L(λ) = ∇(λ), complete reducibility, tensor multiplicities and double-braiding scalars; only the surjection U_q → U_K is in","state":"partial"},{"id":"Layer 4","remaining":"every module statement; only inputs (Brauer–Klimyk, minuscule Pieri and classification, rational dominance induction, counting lemmas) are in","state":"partial"},{"id":"Layer 5","remaining":"ψ preserving U_A and U_A^± (5.1), and the PBW, canonical-basis and Weyl-lattice statements 5.3–5.5; the comparison 5.2 is in","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"quantum induction, Kempf vanishing and the module statements of 7.2–7.3; strong linkage, its well-foundedness and the abstract induction are in","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"idempotent completeness in 9.1; C(G,q,s), the alcove description, and Kac–Walton for tilting modules (only the character-ring version is in)","state":"partial"},{"id":"Layer 10","remaining":"the Temperley–Lieb comparisons 10.2–10.7 beyond the spin-model symmetrizer; Rumer–Teller–Weyl; the A₁ fusion rules rest on an assumed tensor recursion","state":"partial"}],"readme_sha":"8af27529436682bb0114f196b38fdc77f65ede4ffa420b0bcf690909d3ad2a3b","roadmap":"QuantumGroupsAtRootsOfUnity","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b"}-->
# Status: QuantumGroupsAtRootsOfUnity

This file documents the status of the QuantumGroupsAtRootsOfUnity roadmap up until `f4d86a5` (2026-12-25T16:43:08Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0's alcove geometry is done except for the quantum dimension at `q`. The semisimplification theorem of 9.1 and the combinatorial Kac–Walton fusion ring are proved. `Rep_q(G)` exists and is closed under tensor products, but it is not yet abelian or monoidal, and the module-theoretic layers wait on it. Layers 0, 1, 3, 4, 5, 7, 9 and 10 are partial. Layers 2, 6 and 8 have not begun.

### Named results

- **The orbit theorem for the alcove**: for a root pairing that need not be irreducible, every regular integral dot orbit of `W_ℓ` contains exactly one dominant weight `y` with `⟨y+ρ, β^∨⟩ < ℓ_β` for all positive roots `β` ([`existsUnique_dotAction_forall_coroot'_add_weylVector_lt`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/DotOrbit.html#RootPairing.Base.existsUnique_dotAction_forall_coroot'_add_weylVector_lt)).
- **The quantum Weyl dimension formula**: `d_λ ∏_{β>0} [(ρ, β)]_v = ∏_{β>0} [(λ+ρ, β)]_v` in `ℤ[v, v⁻¹]` ([`qWeylDimension_mul_qWeylNumerator_zero`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/QuantumDimension.html#RootPairing.qWeylDimension_mul_qWeylNumerator_zero)).
- **The semisimplification theorem**: take a Krull–Schmidt pivotal category whose indecomposables have endomorphisms that are scalars plus nilpotents. Its quotient by the negligible ideal is abelian and finite semisimple, and the simples of the quotient are the indecomposables of nonzero dimension ([`isFiniteSemisimpleCategory_semisimplification`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Pivotal/Semisimplification.html#TauCeti.isFiniteSemisimpleCategory_semisimplification)).
- **The Kac–Walton formula, for characters**: in `ℤ[M]^W` modulo the fusion ideal, the Weyl characters indexed by a transversal of the free dot orbits of `W ⋉ T` form a basis. The structure constants in this basis are the Kac–Walton alternating sums ([`fusionBasis_repr_mul`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Weyl/KacWalton.html#RootPairing.IsFreeDotTransversal.fusionBasis_repr_mul)).
- **The Jones–Wenzl projection is the symmetrizer**: at `q = 1`, when `n!` is a unit, the spin model sends the Jones–Wenzl projection on `n` strands to `(n!)⁻¹ ∑ σ` on `(R²)^⊗n` ([`spinRep_one_jonesWenzl`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Spin/Symmetrizer.html#TauCeti.TemperleyLieb.spinRep_one_jonesWenzl)). This is the algebraic identity of 10.5.

### Notable definitions and infrastructure

- **The category `Rep_q(G)`**, [`TypeOneModuleCat`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/TypeOne/Category.html#TauCeti.QuantizedEnvelopingAlgebra.TypeOneModuleCat), is the full subcategory of finite-dimensional Hopf modules that carry a grading satisfying the weight laws. The subcategory is closed under subobjects, quotients, finite products and, now, [tensor products](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/TypeOne/TensorProduct.html#TauCeti.QuantizedEnvelopingAlgebra.IsTypeOne.tensor).
- **The level-`ℓ` pairing**, [`levelPairing`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/LevelPairing.html#RootPairing.levelPairing), has roots `β^∨/ℓ_β` and coroots `ℓ_β β`. It makes `W_ℓ = W ⋉ M_ℓ` an affine Weyl group.
- **Lusztig's commutation formula** in `U_R`, [`specializedDividedE_mul_specializedDividedF`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/DividedPowerCommutation.html#TauCeti.QuantizedEnvelopingAlgebra.specializedDividedE_mul_specializedDividedF), rewrites `Eᵢ^(a) Fᵢ^(b)` in terms of toral binomials. It also holds on weight spaces of type-1 modules.

### Roadmap coverage

**Layer 0** is partial. 0.1–0.3 are done in substance, though the set equality with the fundamental alcove of `P_ℓ` is stated only for irreducible pairings. In 0.4 the product formula, the numerator at a root of unity (which [vanishes exactly on the walls](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/WeylProduct.html#RootPairing.Base.quantumWeylProduct_eq_zero_iff)) and the `SL₃` checks are in, but not the statements for `d_λ(q)` itself or `q = ±1`.

**Layers 1, 3, 4, 5, 7, 9 and 10** are partial.
- Layer 1 has `Rep_q(G)` as a Hom-finite category with finite products that is closed under subobjects, quotients and tensor products. It also has the weight laws at `q = 1`, generators of `U_A`, and additive characters. The unit, duals and abelian, monoidal, rigid or pivotal structure are not stated.
- Layer 3 has only the surjection `U_q → U_K`.
- Layer 4 has only inputs, such as Brauer–Klimyk and the minuscule classification.
- Layer 5 has the comparison 5.2.
- Layer 7 has strong linkage combinatorially, now well-founded with finitely many dominant predecessors, together with the abstract linkage induction.
- Layer 9 has 9.1 apart from idempotent completeness, and the character side of 9.5.
- Layer 10 has Clebsch–Gordan, the simples and the representation ring for `SL₂`, the Jones–Wenzl symmetrizer on the spin model, and `A₁` fusion rules from an assumed tensor recursion.

**Layers 2, 6 and 8** are untouched. The tree has no quasi-R-matrix, braiding, based modules or tilting theory for `Rep_q(G)`.

## The frontier

- **The monoidal structure of `Rep_q(G)` (1.1).** Closure under tensor products is in. The trivial module and duals are not yet shown to be type-1, and the monoidal, abelian, rigid and pivotal structure is not stated. Layers 1–8 wait on this.
- **Characters (1.2).** Multiplicativity, `W`-invariance and the vanishing of non-dominant primitive vectors remain.
- **The quantum dimension at `q` (0.4).** Dividing the numerator results by `N_q(ρ)`, which is nonzero under Sawin's bound, would give `d_(w·λ)(q) = ε(w) d_λ(q)` and wall vanishing. The case `q = ±1` also remains.
- **The alcove as a Kac–Walton transversal (9.5).** Show that `C_ℓ` is a transversal of the free dot orbits of `W ⋉ M_ℓ`.
- **Temperley–Lieb at `q = 1` (10.4–10.5).** The symmetrizer identity is in on the spin model. Still missing: `injective_spinRep_one`, the centralizer statement, Rumer–Teller–Weyl, and the identification of the image with the binary forms.
