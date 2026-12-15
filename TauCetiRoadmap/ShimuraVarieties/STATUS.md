<!--tauceti-status:v1 {"roadmap":"ShimuraVarieties","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"first-order bridge and semialgebraic sets in o-minimal expansions (3.4b), then 3.4c onward through Borel algebraicity","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"type-norm identities (c)-(d), ideal-valued norm and comparison with 4.2 in 5.1; then 5.0 and 5.2 onward","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"Serre protorus limit and its universal cocharacter in 7.0a, then 7.0b onward","state":"partial"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"6b8fb3a23ceb347ae280d6e23d165fbd80ab1433bb23a0692cff5fc9d322d58f","roadmap":"ShimuraVarieties","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: ShimuraVarieties

This file documents the status of the ShimuraVarieties roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Mumford–Tate prerequisite (§P.3a) is complete. The pure Shimura datum of §P.1 now exists with all three axioms, its category and the torus datum, and most of the CM-type and reflex-norm theory of §5.1 is in place. The complex theory of Layers 0–2, canonical models (Layer 4), Hodge and abelian-type existence (Layer 6) and the arithmetic towers (Layer 8) have not begun.

### Named results

- **Reductivity of the Mumford–Tate group** — the Mumford–Tate group of a polarizable rational Hodge structure is reductive ([`reductiveCommHopfAlgProperty_quotient_mumfordTateHopfIdeal`](https://taucetiproject.org/docs/TauCeti/Geometry/Hodge/MumfordTate/Reductive.html#TauCeti.Hodge.HodgeStructureOn.reductiveCommHopfAlgProperty_quotient_mumfordTateHopfIdeal)).
- **Sub-Hodge structures are the Mumford–Tate-stable subspaces** — a rational subspace is a sub-Hodge structure exactly when the Mumford–Tate group stabilizes it ([`stabilizerHopfIdeal_le_mumfordTateHopfIdeal_iff_eq_iSup_inf_piece`](https://taucetiproject.org/docs/TauCeti/Geometry/Hodge/MumfordTate/Stabilizer.html#TauCeti.Hodge.HodgeStructureOn.stabilizerHopfIdeal_le_mumfordTateHopfIdeal_iff_eq_iSup_inf_piece)).
- **The reflex field is a CM field** — for a CM type on a nonempty finite product of CM number fields, the reflex field is a CM number field ([`reflexField_isCMField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMType/Reflex/IsCM.html#TauCeti.CMType.reflexField_isCMField)).
- **Representations with the type trace (Milne, Proposition 1.21)** — such a representation over a number field k exists exactly when k contains the reflex field, and it is then unique up to isomorphism ([`exists_trace_eq_typeTrace_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMType/Reflex/Representation.html#TauCeti.CMType.exists_trace_eq_typeTrace_iff), [`exists_linearEquiv_of_trace_eq_typeTrace`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMType/Reflex/Representation.html#TauCeti.CMType.exists_linearEquiv_of_trace_eq_typeTrace)).
- **Milne's identity for the reflex norm** — on ideles, N(a)·ι(N(a)) is the norm of a, so the idelic reflex norm factors through the subtorus of elements x with xι(x) rational ([`coe_idelicReflexNorm_mul_complexConj_idelicReflexNorm`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMType/Reflex/Norm/Idelic/Subtorus.html#TauCeti.CMType.coe_idelicReflexNorm_mul_complexConj_idelicReflexNorm)).

### Notable definitions and infrastructure

- **The pure Shimura datum** ([`PureDatum`](https://taucetiproject.org/docs/TauCeti/Geometry/Shimura/ShimuraData/Pure.html#TauCeti.Shimura.PureDatum)) is a reductive rational group with a full real conjugacy class X of Deligne-torus homomorphisms satisfying SV1 (adjoint Hodge types), SV2 (the Cartan condition) and SV3 ([nontriviality on rational quotients](https://taucetiproject.org/docs/TauCeti/Geometry/Shimura/ShimuraData/Pure.html#TauCeti.Shimura.IsNontrivialOnRationalQuotients)). Data form a category under maps carrying class into class. A datum can be built by checking the axioms on one representative, and every rational torus with an algebraic Deligne-torus map gives [a singleton datum](https://taucetiproject.org/docs/TauCeti/Geometry/Shimura/ShimuraData/Torus.html#TauCeti.Shimura.PureDatum.ofTorus).
- **The field of definition of a cocharacter class** ([`CocharacterClass.fieldOfDefinition`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/CommHopfAlgCat/CocharacterClass/Galois.html#TauCeti.CocharacterClass.fieldOfDefinition)) is the fixed field of the class's Galois stabilizer. That stabilizer is open, the field has finite degree, and it shrinks under group homomorphisms. Together with the [cocharacter class of X](https://taucetiproject.org/docs/TauCeti/Geometry/Shimura/ShimuraData/Cocharacter.html#TauCeti.ShimuraData.ConjugacyClass.cocharacterClass), these are the parts from which the reflex field E(G,X) is to be built.
- **The reflex norm** ([`reflexNorm`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMType/Reflex/Norm/Basic.html#TauCeti.CMType.reflexNorm), [`idelicReflexNorm`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMType/Reflex/Norm/Idelic/Basic.html#TauCeti.CMType.idelicReflexNorm)) is the determinant of the type-trace representation. It is defined on R-points and continuously on ideles.

### Roadmap coverage

§P.3a is complete. §P.1 has the datum with SV1–SV3, its morphisms and category, and the torus datum. Products, adjoint data, special pairs, the Hodge- and abelian-type predicates, the connected adjoint convention and the GL₂ example are missing. §P.3 has the Hodge–Deligne-torus dictionary, μ_h and the ingredients of the reflex field, but E(G,X) is not defined. §P.2, §P.4 beyond h_Φ on points, and §§P.5–P.6 are not established here. Layers 3, 5 and 7 are partial:

- In Layer 3, §3.4b lacks the first-order definability bridge and the semialgebraic sets in every o-minimal expansion.
- In Layer 5, the CM-type and reflex-field parts of §5.1 are done, and the reflex norm satisfies identities (a) and (b). Identities (c) and (d), the ideal-valued norm, §5.0 and §5.2 onward remain.
- In Layer 7, §7.0a has the Serre tori with their universal property and norm maps, but not the limit protorus.

Layers 0, 1, 2, 4, 6 and 8 are untouched.

## The frontier

- **The rest of §P.1** — the datum and its category exist. What remains is products and adjoint data with their comparisons, special pairs and their image under datum maps, the Hodge- and abelian-type predicates, the connected adjoint convention (C1)–(C3), and the GL₂ datum with X = H±.
- **The reflex field of a datum (§P.3)** — the complex cocharacter class of X and the Galois field of definition of a class both exist. What remains is to define E(G,X) from them and prove the README's comparisons: independence of h, containment under datum morphisms, and the Siegel and Gaussian-torus checks.
- **The complex structure on X (§P.2)** — what remains is to identify the tangent space with the real Lie algebra modulo the centralizer of h, define the complex structure from the types (−1,1) and (1,−1), and prove it integrable and invariant.
- **The rest of the reflex norm (§5.1)** — the product formula (c), the reflex-type formula (d) and the ideal-valued norm. Comparing N_Φ with the CM torus datum's reflex norm also needs §4.2.
- **The Serre protorus (§7.0a)** — the inverse limit over CM fields, its universal cocharacter and the finite-level factorization of torus morphisms. §7.0b needs these.
