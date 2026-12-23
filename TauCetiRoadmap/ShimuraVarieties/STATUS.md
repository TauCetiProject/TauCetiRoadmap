<!--tauceti-status:v1 {"roadmap":"ShimuraVarieties","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e","ts":"2026-12-22T14:26:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"first-order definability bridge and definable left inverses in 3.4b, then 3.4c onward through Borel algebraicity","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"identity (c) on fractional ideals, reflex-type formula (d), ideal-valued norm and comparison with 4.2 in 5.1; then 5.0 and 5.2 onward","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"Serre protorus limit and its universal cocharacter in 7.0a, then 7.0b onward","state":"partial"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"6b8fb3a23ceb347ae280d6e23d165fbd80ab1433bb23a0692cff5fc9d322d58f","roadmap":"ShimuraVarieties","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e"}-->
# Status: ShimuraVarieties

This file documents the status of the ShimuraVarieties roadmap up until `205ff03` (2026-12-22T14:26:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Mumford–Tate prerequisite (§P.3a) is complete. The pure Shimura datum of §P.1 exists with all three axioms, its category, the torus datum and special points. Most of the CM-type and reflex-norm theory of §5.1 is in place. The complex theory of Layers 0–2, canonical models (Layer 4), Hodge and abelian-type existence (Layer 6) and the arithmetic towers (Layer 8) have not begun.

### Named results

- **Special points are those with toric Mumford–Tate group** — a point of a pure datum is special exactly when its Mumford–Tate group is a torus ([`isSpecial_iff_torusCommHopfAlgProperty_quotient_mumfordTateHopfIdeal`](https://taucetiproject.org/docs/TauCeti/Geometry/Shimura/ShimuraData/SpecialPair.html#TauCeti.Shimura.PureDatum.isSpecial_iff_torusCommHopfAlgProperty_quotient_mumfordTateHopfIdeal)).
- **Reductivity of the Mumford–Tate group** — the Mumford–Tate group of a polarizable rational Hodge structure is reductive ([`reductiveCommHopfAlgProperty_quotient_mumfordTateHopfIdeal`](https://taucetiproject.org/docs/TauCeti/Geometry/Hodge/MumfordTate/Reductive.html#TauCeti.Hodge.HodgeStructureOn.reductiveCommHopfAlgProperty_quotient_mumfordTateHopfIdeal)).
- **Representations with the type trace (Milne, Proposition 1.21)** — such a representation over a number field k exists exactly when k contains the reflex field, and it is then unique up to isomorphism ([`exists_trace_eq_typeTrace_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMType/Reflex/Representation.html#TauCeti.CMType.exists_trace_eq_typeTrace_iff)).
- **The product formula for the reflex norm (Milne, Proposition 1.26)** — if k ⊆ ℂ contains φ(E) for every φ in Φ, then N_{k,Φ}(a) is the product over Φ of φ⁻¹(Nm_{k/φ(E)} a). It is proved on elements, not yet on fractional ideals ([`reflexNorm_apply_eq_finprod_norm`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMType/Reflex/Norm/Embedding.html#TauCeti.CMType.reflexNorm_apply_eq_finprod_norm)).
- **Semialgebraic sets in o-minimal expansions** — every semialgebraic set is definable in any o-minimal structure whose addition and multiplication graphs are definable, over any ordered commutative ring ([`definable_of_isSemialgebraic`](https://taucetiproject.org/docs/TauCeti/ModelTheory/OMinimal/Semialgebraic.html#TauCeti.OMinimalStructure.definable_of_isSemialgebraic)).

### Notable definitions and infrastructure

- **The pure Shimura datum** ([`PureDatum`](https://taucetiproject.org/docs/TauCeti/Geometry/Shimura/ShimuraData/Pure.html#TauCeti.Shimura.PureDatum)) is a reductive rational group with a full real conjugacy class of Deligne-torus homomorphisms satisfying SV1–SV3. Data form a category. [Special pairs](https://taucetiproject.org/docs/TauCeti/Geometry/Shimura/ShimuraData/SpecialPair.html#TauCeti.Shimura.PureDatum.SpecialPair) record a point with a rational torus through which it factors, and they map functorially along morphisms of data.
- **The field of definition of a cocharacter class** ([`CocharacterClass.fieldOfDefinition`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/CommHopfAlgCat/CocharacterClass/Galois.html#TauCeti.CocharacterClass.fieldOfDefinition)) is the fixed field of the class's open Galois stabilizer. Classes now [descend along extensions of algebraically closed fields](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/CommHopfAlgCat/CocharacterClass/Descent.html#TauCeti.CocharacterClass.exists_ofHom_baseChangeCocharacter_eq) of characteristic zero, so the complex class of X can be read over an algebraic closure of ℚ. These are the parts from which E(G,X) is to be built.
- **The reflex norm** ([`reflexNorm`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMType/Reflex/Norm/Basic.html#TauCeti.CMType.reflexNorm)) is the determinant of the type-trace representation. It is defined on R-points and continuously on ideles.

### Roadmap coverage

§P.3a is complete. §P.1 has the datum, its category, the torus datum, special pairs and their images under morphisms. Its products and adjoint data, the Hodge- and abelian-type predicates, the connected adjoint convention and the GL₂ example are not in the tree index. §P.3 has the Hodge–Deligne-torus dictionary, μ_h and the ingredients of the reflex field, but E(G,X) is not defined. §P.2, §P.4 beyond h_Φ on points, and §§P.5–P.6 are not established here. Layers 3, 5 and 7 are partial:

- In Layer 3, §3.4b lacks the first-order definability bridge and the definable left inverse of an injective definable map. §3.4c onward has not begun.
- In Layer 5, the CM-type and reflex-field parts of §5.1 are done, along with identities (a), (b) and the elementwise form of (c). Still to come are (c) for fractional ideals, the reflex-type formula (d), the ideal-valued norm, §5.0, and §5.2 onward.
- In Layer 7, §7.0a has the Serre tori with their universal property and norm maps, but not the limit protorus.

Layers 0, 1, 2, 4, 6 and 8 are untouched.

## The frontier

- **The reflex field of a datum (§P.3)** — what remains is to define E(G,X) from the descended cocharacter class of X and its open stabilizer. Then come independence of h, containment under datum morphisms, and the Siegel and Gaussian-torus checks.
- **The rest of §P.1** — what remains is products and adjoint data with their comparisons, the Hodge- and abelian-type predicates, the connected adjoint convention (C1)–(C3), and the GL₂ datum with X = H±.
- **The rest of the reflex norm (§5.1)** — what remains is the product formula on fractional ideals, the reflex-type formula (d) and the ideal-valued norm. Comparing N_Φ with the CM torus datum's reflex norm also needs §4.2.
- **The complex structure on X (§P.2)** — what remains is to identify the tangent space with the real Lie algebra modulo the centralizer of h, define the complex structure from the types (−1,1) and (1,−1), and prove it integrable and invariant.
- **The end of §3.4b and the Serre protorus (§7.0a)** — the o-minimal lane needs the first-order definability bridge and definable inverses before cell decomposition (§3.4c). Separately, the Serre tori need their inverse limit and universal cocharacter before §7.0b.
