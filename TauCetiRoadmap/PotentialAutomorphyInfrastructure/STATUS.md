<!--tauceti-status:v1 {"roadmap":"PotentialAutomorphyInfrastructure","to_sha":"1bdd5e16ef6a897e8ad9b7de873fcd610f6d9515","ts":"2026-12-22T04:43:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.1, §0.4 beyond GLₙ with closed-alcove simplicity, §§0.5–0.6, restriction maps of §0.7, §§0.7a–0.13","state":"partial"},{"id":"Layer 1","remaining":"§1.0, §§1.2–1.4, §§1.7–1.13, §§1.15–1.16 and the cuspidal-exclusion clause of §1.5","state":"partial"},{"id":"Layer 2","remaining":"irreducibility half of §2.1, soluble base change, PGL₂ forms, symmetric-power genericity and the rank-two compatible-system results","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"4e1334dbce6f762ca8a3a508f0607c064511ad97c94afc46e4d618962c14bedf","roadmap":"PotentialAutomorphyInfrastructure","to_sha":"1bdd5e16ef6a897e8ad9b7de873fcd610f6d9515"}-->
# Status: PotentialAutomorphyInfrastructure

This file documents the status of the PotentialAutomorphyInfrastructure roadmap up until `1bdd5e1` (2026-12-22T04:43:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is done, and neither automorphy lifting theorem has been started. What has landed are the self-contained lemmas that need no arithmetic cohomology. In Layer 0 that means §§0.2–0.3. Layer 1 has the weight combinatorics of §§1.5–1.6 and §1.14. Layer 2 has simple composita and the genericity half of the disjoint-restriction lemma. Layers 3–5 are untouched.

### Named results

- **Simple Galois composita** — finitely many Galois extensions with group a fixed simple Δ (or trivial) have a subfamily generating the compositum, whose Galois group is a power of Δ and whose disjoint parts are linearly disjoint. This is all of §2.13 ([`exists_biSup_eq_iSup_and_nonempty_mulEquiv_and_linearDisjoint`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/SimpleComposita.html#IntermediateField.exists_biSup_eq_iSup_and_nonempty_mulEquiv_and_linearDisjoint)).
- **Decomposed genericity over a disjoint compositum** — this is the genericity half of ACC Lemma 7.1.7: decomposed genericity survives passage to extensions inside F·K when K is Galois over ℚ and disjoint from the splitting field and ζ_ℓ. It is stated for finite Galois groups, not G_F ([`comp_restrictNormalHom_comp_restrictScalarsHom_of_inf_eq_bot`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/Genericity/LinearDisjoint.html#MonoidHom.IsDecomposedGeneric.comp_restrictNormalHom_comp_restrictScalarsHom_of_inf_eq_bot)).
- **The one-embedding CTG perturbation** — this is ACC Lemma 4.3.6: changing a dominant unitary weight at a single embedding makes it CTG ([`ctg_one_embedding_perturbation`](https://taucetiproject.org/docs/TauCeti/NumberTheory/AlgebraicWeight/CTG.html#TauCeti.EmbeddingWeight.ctg_one_embedding_perturbation)).
- **Unitary weight dominance** — the unitary row is descending exactly when both Levi rows are descending and −λ_{τc,1} ≥ λ_{τ,1}. Descent of the inputs is part of the conclusion rather than a hypothesis ([`sortedGE_unitaryLeviWeight_iff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/ClassicalGroups/Weight/Unitary/Dominance.html#TauCeti.sortedGE_unitaryLeviWeight_iff)).
- **Shifted partition recovery** — this is ACC Lemma 4.5.2, proved for any shift of infinite order and without the separation hypothesis, for [finite sets](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/ShiftedPartition.html#Finset.eq_and_eq_of_union_eq_of_vadd_finset_union_eq) and [multisets](https://taucetiproject.org/docs/TauCeti/Combinatorics/Additive/ShiftedPartition.html#Multiset.eq_of_add_eq_of_map_add_add_eq).

### Notable definitions and infrastructure

- **CTG weights** — a weight is CTG when no Siegel Kostant weight w(λ̃+ρ)−ρ in its table satisfies the purity relation with one constant common to all embeddings. The table is computed in permutation coordinates and matched with the unitary weight dictionary of §0.3 ([`CTGWeight`](https://taucetiproject.org/docs/TauCeti/NumberTheory/AlgebraicWeight/CTG.html#TauCeti.CTGWeight)).
- **Equivariant retracts** — these are retracts whose inclusion and projection intertwine an indexed family of operators, so a Hecke action passes to a split summand ([`EquivariantRetract`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Retract/Equivariant.html#TauCeti.EquivariantRetract)). They are not yet instantiated in a derived category.
- **Dual Weyl lattices of GLₙ as induced modules** — for a dominant GLₙ weight, the functions on GLₙ of that weight under the upper-triangular subgroup form a module that is free over every commutative ring. That module is identified with the polynomial dual Weyl lattice ([`dualWeylLatticeEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/GeneralLinear/UpperTriangular/Induced.html#TauCeti.GeneralLinear.UpperTriangular.dualWeylLatticeEquiv)). This is the GLₙ case of §0.4's definition. Whether its convention matches §0.4's induction from B⁻ is not established here.

### Roadmap coverage

**Layer 0 is partial.**
- §§0.2 and 0.3 are done.
- §0.4 exists only for GLₙ, through the identification above, base change and irreducibility over ℂ. The definition for general split reductive group schemes is missing, and so are the closed-alcove simplicity and Ext¹ vanishing.
- §0.7 has a GLₙ analogue in the tree: a positive parahoric monoid whose Hecke ring is [commutative](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeRing/GLn/PositiveParahoric.html#TauCeti.mul_comm_heckeRing_positiveParahoricMonoid). The restriction homomorphisms r_P and r_M are not.
- §0.1, the Levi splitting and bottom-alcove duality (§§0.5–0.6), the residual Galois inputs (§§0.7a–0.7b) and §§0.8–0.13 are open.

**Layer 1 is partial.**
- §1.6 and §1.14 are done.
- §1.5 is done except for its cuspidal-exclusion clause.
- §1.0, §§1.2–1.4, §§1.7–1.13 and §§1.15–1.16 are open, including degree shifting, the residually multiplicity-free image and Fontaine–Laffaille compatibility.

**Layer 2 is partial.**
- §2.13 and the genericity half of §2.1 are done.
- Soluble base change, PGL₂ forms, symmetric-power genericity, pure unramified principal series and the rank-two results are open.

**Layers 3, 4 and 5 are untouched.**

## The frontier

- **Ordinary CTG weight choice (§3.36)** — a purely combinatorial statement whose target predicate now exists. What remains is constructing the weights λ̃_i of prescribed relative length and the translate-splitting argument.
- **Genericity normal closure restriction (§2.1)** — two things remain: preservation of absolute irreducibility under the same disjointness, and a statement for G_F rather than for finite Galois groups.
- **Image of a residually multiplicity-free pair (§1.9)** — purely algebraic, and open: the tree has Burnside-type surjectivity elsewhere, but not B[G] → Mₙ(B) × Mₙ(B) over a henselian local ring.
- **Integral dual Weyl modules and positive monoids (§§0.4–0.7)** — the GLₙ models are in place. Four pieces remain: the closed-alcove simplicity and Ext¹ statements, the Levi splitting (the Siegel case needs only GLₙ), the bottom-alcove duality, and the Hecke restriction maps along a parabolic.
- **The arithmetic layers** — the remaining Layer 0–1 comparisons and all of Layers 3–5 need arithmetic cohomology, Hecke and patching objects from the supplying roadmaps. So does the cuspidal-exclusion clause of §1.5, which also needs the purity lemma for cuspidal representations.
