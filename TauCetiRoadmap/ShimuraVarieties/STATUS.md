<!--tauceti-status:v1 {"roadmap":"ShimuraVarieties","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"definability bridge and definable left inverses in 3.4b; cell decomposition, uniform finiteness and CAD comparison in 3.4c; 3.4d onward","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"CM torus datum and comparison of N_Φ with the 4.2 reflex norm in 5.1; then 5.0 and 5.2 onward","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"Serre protorus limit and its universal cocharacter in 7.0a, then 7.0b onward","state":"partial"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"6b8fb3a23ceb347ae280d6e23d165fbd80ab1433bb23a0692cff5fc9d322d58f","roadmap":"ShimuraVarieties","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: ShimuraVarieties

This file documents the status of the ShimuraVarieties roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Mumford–Tate prerequisite (§P.3a) is complete, and so is Deligne's description of the Mumford–Tate group by Hodge tensors. The pure Shimura datum has its category, adjoint data, torus and GL₂ examples, special points and reflex field. Most of §5.1 is in place, and the o-minimal lane has the monotonicity theorem. The complex theory of Layers 0–2, canonical models (Layer 4), Hodge and abelian-type existence (Layer 6) and the arithmetic towers (Layer 8) have not begun.

### Named results

- **The reflex field of a datum** — E(G,X) is a number field, and it can only shrink along a morphism of data: (G,X) → (G′,X′) gives E(G′,X′) ⊆ E(G,X) ([`numberField_reflexField`](https://taucetiproject.org/docs/TauCeti/Geometry/Shimura/ShimuraData/ReflexField/Basic.html#TauCeti.Shimura.PureDatum.numberField_reflexField), [`Hom.reflexField_le`](https://taucetiproject.org/docs/TauCeti/Geometry/Shimura/ShimuraData/ReflexField/Basic.html#TauCeti.Shimura.PureDatum.Hom.reflexField_le)).
- **The Mumford–Tate group fixes finitely many Hodge tensors** — for a polarizable rational Hodge structure, MT(V) is the fixer in GL_V of finitely many Hodge tensors. The proof uses the linear reductivity of GLₙ in characteristic zero ([`exists_hodgeTensors_iSup_stabilizerHopfIdeal_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/Hodge/MumfordTate/HodgeTensor.html#TauCeti.Hodge.HodgeStructureOn.exists_hodgeTensors_iSup_stabilizerHopfIdeal_eq)).
- **Special points are those with toric Mumford–Tate group** — a point of a pure datum is special exactly when its Mumford–Tate group is a torus ([`isSpecial_iff_torusCommHopfAlgProperty_quotient_mumfordTateHopfIdeal`](https://taucetiproject.org/docs/TauCeti/Geometry/Shimura/ShimuraData/SpecialPair.html#TauCeti.Shimura.PureDatum.isSpecial_iff_torusCommHopfAlgProperty_quotient_mumfordTateHopfIdeal)).
- **Milne's product formula for the reflex norm (Proposition 1.26)** — if k ⊆ ℂ contains every φ(E), then N_{k,Φ} is the product over Φ of φ⁻¹ ∘ Nm_{k/φ(E)}. This holds on elements and on fractional ideals ([`idealReflexNorm_apply_eq_finprod_relNorm`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMType/Reflex/Norm/Ideal/Embedding.html#TauCeti.CMType.idealReflexNorm_apply_eq_finprod_relNorm)).
- **The monotonicity theorem** — for an o-minimal structure on a dense linear order, a definable function on A ⊆ R is continuous and either constant or strictly monotone on each order-connected piece of A outside a finite set ([`monotonicity`](https://taucetiproject.org/docs/TauCeti/ModelTheory/OMinimal/Monotonicity.html#TauCeti.OMinimalStructure.monotonicity)).

### Notable definitions and infrastructure

- **The pure Shimura datum and its adjoint** ([`PureDatum`](https://taucetiproject.org/docs/TauCeti/Geometry/Shimura/ShimuraData/Pure.html#TauCeti.Shimura.PureDatum), [`adjoint`](https://taucetiproject.org/docs/TauCeti/Geometry/Shimura/ShimuraData/CenterQuotient.html#TauCeti.Shimura.PureDatum.adjoint)) — a reductive rational group with a full real conjugacy class satisfying SV1–SV3. The adjoint datum is the quotient by the scheme-theoretic centre. It receives every morphism killing the centre and is invariant under central quotients.
- **The modular-curve datum** ([`gl2`](https://taucetiproject.org/docs/TauCeti/Geometry/Shimura/ShimuraData/GL2.html#TauCeti.Shimura.PureDatum.gl2)) — GL₂ with the class of the standard homomorphism, whose points are identified GL₂(ℝ)-equivariantly with ℍ^± = ℂ ∖ ℝ.
- **The reflex norm and reflex type** ([`idealReflexNorm`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMType/Reflex/Norm/Ideal/Basic.html#TauCeti.CMType.idealReflexNorm), [`reflexType`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMType/Reflex/Type.html#TauCeti.CMType.reflexType)) — N_{k,Φ} is defined on R-points, on ideles and on fractional ideals, compatibly with one another. The reflex type Φ* expresses N_Φ as a product over Φ*.

### Roadmap coverage

§P.3a is complete. §P.1 has the datum, its category, the torus and GL₂ data, special pairs and adjoint data. Products, the Hodge- and abelian-type predicates, the connected adjoint convention (C1)–(C3) and the PGL₂ check are not in the tree index. §P.3 has the reflex field with finite degree, containment under morphisms and the split-torus value ℚ. The Siegel and Gaussian-torus checks, and the variations and Borel embedding that need §P.2, are still to come. §P.2 has SV1 for GL₂ but not the complex structure on X. §§P.4–P.6 are not established beyond the examples. Layers 3, 5 and 7 are partial:

- In Layer 3, §3.4b lacks the first-order definability bridge and definable left inverses of injective maps. §3.4c has monotonicity and the basic theory of cells, but not the cell decomposition theorem, uniform finiteness or the CAD comparison. §3.4d onward has not begun.
- In Layer 5, §5.1 is done except for the CM torus datum and the comparison of N_Φ with the special-torus reflex norm of §4.2. §5.0 and §5.2 onward have not begun.
- In Layer 7, §7.0a has the Serre tori with their universal property, but not the limit protorus.

Layers 0, 1, 2, 4, 6 and 8 are untouched.

## The frontier

- **The rest of §P.1** — products of data, the Hodge- and abelian-type predicates and the connected adjoint convention (C1)–(C3), and the PGL₂ check.
- **Cell decomposition (§3.4c)** — both parts of the theorem, uniform finiteness and the comparison with cylindrical algebraic decompositions. §3.4b still needs the first-order definability bridge and definable left inverses.
- **Reflex-field checks and the CM torus datum (§§P.3, P.4, 5.1)** — the Siegel datum has reflex field ℚ and the Gaussian torus has ℚ(i). The CM torus datum should have reflex field E*, and its reflex norm should be compared with N_Φ. That comparison also needs §4.2.
- **The complex structure on X (§P.2)** — identify the tangent space with the real Lie algebra modulo the centralizer of h, define the complex structure from the types (−1,1) and (1,−1), and prove integrability and invariance.
- **The Serre protorus (§7.0a)** — the inverse limit of the Serre tori and its universal cocharacter, before §7.0b.
