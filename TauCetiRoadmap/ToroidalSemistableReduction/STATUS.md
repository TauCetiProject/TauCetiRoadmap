<!--tauceti-status:v1 {"roadmap":"ToroidalSemistableReduction","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2","ts":"2026-12-27T11:34:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"flatness of ℤ[ℕ^r] → ℤ[P] (0.1); reducedness of fibres, 0.2 (i); saturation of pushouts (0.3)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"e3c6d93880fd13ee0fbfd825ad3386cf339fba86e898411e5254bd491ba7cf5c","roadmap":"ToroidalSemistableReduction","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2"}-->
# Status: ToroidalSemistableReduction

This file documents the status of the ToroidalSemistableReduction roadmap up until `28c6021` (2026-12-27T11:34:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is partial. Of its first milestone, all three conditions of the cone criterion for integrality are proved equivalent, and only flatness is left. Of its second, the combinatorial half of the lattice criterion is proved. Saturation of pushouts has not begun, and neither have Layers 1–8.

### Named results

- **The cone criterion for integrality** — a homomorphism θ from a free commutative monoid into the dual semigroup of a toric cone σ is integral exactly when every ray's primitive generator is positive on at most one coordinate character θ(eⱼ). This is (i) ⇔ (ii) of 0.1 ([`isIntegral_iff_forall_toricRay_subsingleton`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/DualSemigroup/IntegralHom.html#TauCeti.Toric.isIntegral_iff_forall_toricRay_subsingleton)).
- **The face form of the cone criterion** — θ is integral exactly when the dual map σ → ℝ^ι≥0 sends every face of σ onto a face of the orthant. This is (i) ⇔ (iii) of 0.1 ([`isIntegral_iff_forall_isFaceOf_map_dualConeMap`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/DualSemigroup/IntegralHom.html#TauCeti.Toric.isIntegral_iff_forall_isFaceOf_map_dualConeMap)). It goes through the direct equivalence of the ray and face conditions ([`forall_toricRay_subsingleton_iff_forall_isFaceOf_map_dualConeMap`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/DualSemigroup/IntegralHom.html#TauCeti.Toric.forall_toricRay_subsingleton_iff_forall_isFaceOf_map_dualConeMap)).
- **The lattice criterion** — for integral θ, the coordinate characters take values in {0, 1} at every primitive ray generator exactly when, on every face, the dual lattice map sends the face's sublattice onto the lattice of the image face. This is (ii) ⇔ (iii) of 0.2 ([`forall_apply_primitiveGenerator_le_one_iff_forall_map_coneSublattice_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/DualSemigroup/LatticeCriterion.html#TauCeti.Toric.forall_apply_primitiveGenerator_le_one_iff_forall_map_coneSublattice_eq)).
- **Injectivity of integral maps from a free monoid** — an integral θ is injective once no coordinate character is a unit, and, when the cone spans the space, once none is zero ([`injective_of_isIntegral`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/DualSemigroup/IntegralHom.html#TauCeti.Toric.injective_of_isIntegral)). This is the injectivity half of 0.1's closing claim.
- **Separation of rays by characters** — every ray of a toric cone is cut out by an element of the dual semigroup that vanishes at its primitive generator and is positive at all the others ([`exists_mem_dualSemigroup_apply_primitiveGenerator_eq_zero_and_pos`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/DualSemigroup/Separation.html#TauCeti.Toric.exists_mem_dualSemigroup_apply_primitiveGenerator_eq_zero_and_pos)). This is the key step of (i) ⇒ (ii).

### Notable definitions and infrastructure

- **Integral homomorphisms of commutative monoids**, defined by Kato's factorization criterion ([`AddMonoidHom.IsIntegral`](https://taucetiproject.org/docs/TauCeti/Algebra/Group/Hom/Integral.html#AddMonoidHom.IsIntegral)). The README's checks come with it: maps out of ℕ are integral, which is the stalkwise form of flatness over a discrete valuation ring, and the inclusion of ⟨2, 3⟩ into ℕ is not.
- **The maps dual to θ**: the real map σ → ℝ^ι and the lattice map N → ℤ^ι, whose coordinates are the characters θ(eⱼ) ([`dualConeMap`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/DualSemigroup/IntegralHom.html#TauCeti.Toric.dualConeMap), [`dualLatticeMap`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/DualSemigroup/IntegralHom.html#TauCeti.Toric.dualLatticeMap)). Both criteria are stated in terms of these maps. Each face also carries its support, the set of coordinates it sees. Together these make the face and lattice conditions of 0.1 and 0.2 statable. They are also what 1.1's comparison of weak semistability with these conditions will use.
- **The sublattice along a ray** is the set of integer multiples of the ray's primitive generator ([`coneSublattice_eq_zmultiples`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Cone/Sublattice.html#TauCeti.Toric.IsPrimitiveGenerator.coneSublattice_eq_zmultiples)). Cone sublattices are also functorial under compatible maps. This is the lattice-theoretic input to the lattice criterion.

### Roadmap coverage

Layer 0 is partial:

- **0.1** is done except for the flatness of ℤ[ℕ^r] → ℤ[P].
- **0.2** has (ii) ⇔ (iii) proved. Condition (i), geometric reducedness of the fibres of Spec K[P] → Spec K[ℕ^r], is not.
- **0.3**, saturation of pushouts, has not begun.

Layers 1–8 are untouched. Searches of the index for weakly semistable maps, slicing functions, lattice alterations, toroidal schemes, Kato fans, fine saturated base change, Kawamata covers, `IsStrictlySemistable`, `HasSemistableCoordinatesAt` and `semistableReduction_*` found nothing.

## The frontier

- **Reduced fibres (0.2 (i))**: show that the fibres of Spec K[P] → Spec K[ℕ^r] are geometrically reduced exactly when (ii) holds. The route uses the torus action to reduce to one point per coordinate stratum, then radicality of a monomial ideal. Injectivity of θ, which that reduction needs, is in place.
- **Saturation of pushouts (0.3)**: show that under 0.1 (ii) and 0.2 (ii) the pushout of P along any map from ℕ^r into a fine saturated monoid is fine and saturated. Both hypotheses are now available. The index has a ring-level prelog pushout but no saturation statement for monoid pushouts.
- **Flatness (end of 0.1)**: show that ℤ[ℕ^r] → ℤ[P] is flat for integral θ with P sharp and no tᵢ zero. This waits on CrystallineCohomology's link between integral monoid maps and flat monoid algebras. The index shows only group-algebra flatness results, not that link.
- **Weakly semistable maps of cone complexes (1.1)**: the first step beyond Layer 0. It waits on cone complexes, subdivisions and lattice alterations from ConeComplexesAndSubdivisions, none of which appear in the index.
