<!--tauceti-status:v1 {"roadmap":"QuantumGroupsAtRootsOfUnity","to_sha":"017645e1e702a05c75900a92601120c608b8fde3","ts":"2026-12-26T21:52:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the set equality C_ℓ = {λ ∈ X⁺ : λ+ρ ∈ fundamentalAlcove P_ℓ} beyond irreducible pairings; d_λ(±1) = ±dim Δ(λ), which waits on Weyl modules","state":"partial"},{"id":"Layer 1","remaining":"left duals, abelian, rigid and pivotal Rep_q(G); multiplicative and W-invariant characters; Weyl modules Δ(λ) as objects, simples, 1.3–1.8","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"simplicity Δ(λ) = L(λ) = ∇(λ), complete reducibility, tensor multiplicities and double-braiding scalars; only the surjection U_q → U_K is in","state":"partial"},{"id":"Layer 4","remaining":"every module statement; only inputs (Brauer–Klimyk, minuscule Pieri and classification, rational dominance induction, counting lemmas) are in","state":"partial"},{"id":"Layer 5","remaining":"ψ preserving U_A and U_A^± (5.1), and the PBW, canonical-basis and Weyl-lattice statements 5.3–5.5; the comparison 5.2 is in","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"quantum induction, Kempf vanishing and the module statements of 7.2–7.3; strong linkage, its well-foundedness and the abstract induction are in","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"idempotent completeness in 9.1; C(G,q,s), the alcove description, and Kac–Walton for tilting modules (the level-ℓ character ring is in)","state":"partial"},{"id":"Layer 10","remaining":"10.2–10.7 comparisons; the q = 1 centralizer and Rumer–Teller–Weyl; the A₁ fusion rules rest on an assumed tensor recursion","state":"partial"}],"readme_sha":"8af27529436682bb0114f196b38fdc77f65ede4ffa420b0bcf690909d3ad2a3b","roadmap":"QuantumGroupsAtRootsOfUnity","to_sha":"017645e1e702a05c75900a92601120c608b8fde3"}-->
# Status: QuantumGroupsAtRootsOfUnity

This file documents the status of the QuantumGroupsAtRootsOfUnity roadmap up until `017645e` (2026-12-26T21:52:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0's alcove geometry and the quantum Weyl dimension at a root of unity are done in substance. Three more results are proved: the semisimplification theorem of 9.1, the level-`ℓ` Kac–Walton fusion ring on characters, and the faithful Temperley–Lieb spin model. `Rep_q(G)` is monoidal and closed under right duals, but not yet abelian, rigid or pivotal, and the module theory waits on it. Layers 0, 1, 3, 4, 5, 7, 9 and 10 are partial. Layers 2, 6 and 8 have not begun.

### Named results

- **The orbit theorem for the alcove**: for a root pairing that need not be irreducible, every regular integral dot orbit of `W_ℓ` contains exactly one dominant weight `y` with `⟨y+ρ, β^∨⟩ < ℓ_β` for all positive roots `β` ([`existsUnique_dotAction_forall_coroot'_add_weylVector_lt`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/DotOrbit.html#RootPairing.Base.existsUnique_dotAction_forall_coroot'_add_weylVector_lt)).
- **Sawin's Lemma 9 for the quantum Weyl dimension**: when `u²` is a primitive `ℓ`-th root of unity and `ρ` lies on no wall, `d_λ(u)` is alternating under the dot action of `W_ℓ` and [vanishes exactly when `λ + ρ` is on a wall](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/QuantumDimension/AffineWeyl.html#RootPairing.IsSymmetrizer.laurentEval_qWeylDimension_eq_zero_iff). The analogue for `u² = 1` in characteristic `p` is also proved.
- **The semisimplification theorem**: in a Krull–Schmidt pivotal category whose indecomposables have endomorphisms that are scalars plus nilpotents, the quotient by the negligible ideal is abelian and finite semisimple ([`isFiniteSemisimpleCategory_semisimplification`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Pivotal/Semisimplification.html#TauCeti.isFiniteSemisimpleCategory_semisimplification)).
- **The Kac–Walton formula at level `ℓ`, for characters**: the Weyl characters of the alcove weights form a basis of the level-`ℓ` fusion ring, with the Kac–Walton alternating sums as structure constants ([`levelFusionBasis_repr_mul`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/KacWalton.html#RootPairing.IsSymmetrizer.levelFusionBasis_repr_mul)).
- **Faithfulness of the spin model**: over every commutative ring and for every unit `q`, the spin representation of `TL_n` at loop value `−(q + q⁻¹)` is injective ([`spinRep_injective`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Spin/Faithful.html#TauCeti.TemperleyLieb.spinRep_injective)).

### Notable definitions and infrastructure

- **The category `Rep_q(G)`**, [`TypeOneModuleCat`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/TypeOne/Category.html#TauCeti.QuantizedEnvelopingAlgebra.TypeOneModuleCat), is the full subcategory of finite-dimensional Hopf modules whose grading satisfies the weight laws. It contains the unit and is closed under subobjects, quotients, tensor products and right duals. Since a [rigid full monoidal subcategory of a pivotal category is pivotal](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Pivotal/Subcategory.html#CategoryTheory.ObjectProperty.fullPivotalSubcategory), left duals are what 1.1's pivotal structure still needs.
- **The level-`ℓ` pairing**, [`levelPairing`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/RootOfUnity/LevelPairing.html#RootPairing.levelPairing), has roots `β^∨/ℓ_β` and coroots `ℓ_β β`, making `W_ℓ = W ⋉ M_ℓ` an affine Weyl group.
- **Integral Weyl modules.** The [Weyl lattice](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Module/WeylLattice/Basic.html#TauCeti.QuantizedEnvelopingAlgebra.weylLattice) `V_A(λ) = U_A · v_λ` is the route to 1.3's `Δ(λ) = k ⊗_A V_A(λ)`. A [presented Weyl module](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Module/PresentedWeylModule.html#TauCeti.QuantizedEnvelopingAlgebra.PresentedWeylModule) with its universal property also exists, but it vanishes when `v` is a root of unity.

### Roadmap coverage

**Layer 0** is partial but nearly done. 0.1–0.3 are done in substance, though the set equality with the fundamental alcove of `P_ℓ` is stated only for irreducible pairings. 0.4 is in at roots of unity and at `u² = 1`, under the hypothesis that `ρ` lies on no wall, together with Weyl's dimension formula at `v = 1`. The identification `d_λ(±1) = ±dim Δ(λ)` waits on Weyl modules.

**Layers 1, 3, 4, 5, 7, 9 and 10** are partial.
- **Layer 1:** `Rep_q(G)` is a Hom-finite monoidal subcategory closed under right duals. Also in: the weight laws at `q = 1`, generators of `U_A`, additive characters and the Weyl lattice. Weyl modules are not yet objects.
- **Layers 3, 4 and 5:** respectively only the surjection `U_q → U_K`, inputs such as Brauer–Klimyk, and the comparison 5.2.
- **Layer 7:** combinatorial strong linkage, well-founded, and the abstract linkage induction.
- **Layer 9:** 9.1 apart from idempotent completeness, and the character side of 9.5 at level `ℓ`.
- **Layer 10:** Clebsch–Gordan, the simples and the representation ring for `SL₂`; the faithful spin model; clasped webs; the [binary forms as the image of the Jones–Wenzl projection](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/SpecialLinear/BinaryForm/JonesWenzl.html#TauCeti.SpecialLinear.exists_section_tensorPowToBinaryForms_jonesWenzl); and `A₁` fusion rules from an assumed tensor recursion.

**Layers 2, 6 and 8** are untouched. No quasi-R-matrix, based modules or tilting theory exists for `Rep_q(G)`.

## The frontier

- **The rest of 1.1's structure on `Rep_q(G)`.** Still missing: closure under left duals, which would give rigidity and pivotality, and an abelian instance. Layers 1–8 wait on this.
- **Weyl modules (1.3).** What remains is `Δ(λ) = k ⊗_A V_A(λ)` as a type-1 object at every `q`, with its character and universal property.
- **Characters (1.2).** Multiplicativity, `W`-invariance and the vanishing of non-dominant primitive vectors remain.
- **Kac–Walton for tilting modules (9.5).** What remains is identifying the level-`ℓ` character ring with the fusion rules of `C(G, q)`, which needs Layers 2, 3, 7 and 8.
- **Temperley–Lieb at `q = 1` (10.4).** Faithfulness is in. The centralizer statement `range_spinRep_one_eq_centralizer` and Rumer–Teller–Weyl remain.
