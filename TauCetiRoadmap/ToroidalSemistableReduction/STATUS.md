<!--tauceti-status:v1 {"roadmap":"ToroidalSemistableReduction","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"0.1 face form (iii) and flatness; 0.2 lattice criterion for reduced fibres; 0.3 saturation of pushouts","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"e3c6d93880fd13ee0fbfd825ad3386cf339fba86e898411e5254bd491ba7cf5c","roadmap":"ToroidalSemistableReduction","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: ToroidalSemistableReduction

This file documents the status of the ToroidalSemistableReduction roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has started at its bottom layer. The cone criterion for integrality of a homomorphism from a free monoid into a toric monoid is proved, so Layer 0 is partial. The tree index has nothing yet for cone complexes, toroidal schemes or semistable morphisms, so Layers 1 through 8 have not begun.

### Named results

- **The cone criterion for integrality**: a homomorphism θ from the free commutative monoid on ι into the dual semigroup of a toric cone σ is integral exactly when, for every ray of σ, at most one coordinate character θ(eⱼ) is positive at the ray's primitive generator. This is (i) ⇔ (ii) of milestone 0.1 ([`isIntegral_iff_forall_toricRay_subsingleton`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/DualSemigroup/IntegralHom.html#TauCeti.Toric.isIntegral_iff_forall_toricRay_subsingleton)).
- **Injectivity of integral maps from a free monoid**: such a θ is injective when no coordinate character is a unit ([`injective_of_isIntegral`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/DualSemigroup/IntegralHom.html#TauCeti.Toric.injective_of_isIntegral)). In the sharp case, where the cone spans the space, it is enough that no character is zero ([`injective_of_isIntegral_of_span_eq_top`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/DualSemigroup/IntegralHom.html#TauCeti.Toric.injective_of_isIntegral_of_span_eq_top)). This is the injectivity half of 0.1's closing claim.
- **Separation of rays by characters**: every ray of a toric cone is cut out by an element of the dual semigroup that vanishes at its primitive generator and is positive at all the others ([`exists_mem_dualSemigroup_apply_primitiveGenerator_eq_zero_and_pos`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/DualSemigroup/Separation.html#TauCeti.Toric.exists_mem_dualSemigroup_apply_primitiveGenerator_eq_zero_and_pos)). This is the "choose f with u(f) = 0" step of the route.

### Notable definitions and infrastructure

- **Integral homomorphisms of commutative monoids**, defined by Kato's factorization criterion in both the multiplicative and the additive form ([`AddMonoidHom.IsIntegral`](https://taucetiproject.org/docs/TauCeti/Algebra/Group/Hom/Integral.html#AddMonoidHom.IsIntegral)). The definition comes with the README's sanity checks. The identity, composites, and maps out of groups or out of ℕ are integral, the last being the stalkwise form of flatness over a discrete valuation ring. The inclusion of ⟨2, 3⟩ into ℕ is not integral.
- **Sharpness of the dual semigroup** of a cone that spans the ambient space ([`isAddUnit_iff_eq_zero_of_span_eq_top`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/DualSemigroup/Basic.html#TauCeti.Toric.isAddUnit_iff_eq_zero_of_span_eq_top)). This is the toric-cone form of the hypothesis "P is sharp" that runs through Layer 0. It builds on the existing dual-semigroup library, which includes Gordan's lemma and the regular-cone coordinates.

### Roadmap coverage

Layer 0 is partial. From 0.1, the equivalence of integrality with the ray condition (ii) and the injectivity statement are proved. The face condition (iii) and the flatness of ℤ[ℕ^r] → ℤ[P] are not proved. 0.2, the lattice criterion for reduced fibres, and 0.3, saturation of pushouts, have not begun: the index has no reduced-fibre or monoid-pushout statements for toric monoids. Layers 1–8 are untouched. Searches of the index for weakly semistable maps of cone complexes, slicing functions and lattice alterations, toroidal schemes and Kato fans, fine saturated or normalized base change, Kawamata covers, semistable pairs, `HasSemistableCoordinatesAt` and `semistableReduction_*` found nothing. The supplier roadmaps these layers name (ConeComplexesAndSubdivisions, ToroidalEmbeddings) also leave no trace there.

## The frontier

- **Face form of the integrality criterion (0.1 (iii))**: the dual map σ_P → ℝ^r_{≥0} sends every face onto a coordinate face. This should follow from the proved ray criterion, since a face is generated by its rays.
- **Flatness (end of 0.1)**: ℤ[ℕ^r] → ℤ[P] is flat when θ is integral with P sharp and no tᵢ zero. Injectivity is proved, but flatness needs CrystallineCohomology's link between integrality and flatness of monoid algebras, which the index does not show.
- **The lattice criterion for reduced fibres (0.2)**: the condition v(tᵢ) ∈ {0, 1} on primitive ray generators, its face-lattice form, and geometric reducedness of the fibres of Spec K[P] → Spec K[ℕ^r]. The ray-separating characters and the regular coordinates of the dual semigroup are in place.
- **Saturation of pushouts (0.3)**: under 0.1 (ii) and 0.2 (ii), the pushout along θ is fine and saturated. Its route only needs integrality and the ray condition, both of which are now available.
- **Weakly semistable maps of cone complexes (1.1)**: the first step beyond Layer 0. It waits on cone complexes, subdivisions and lattice alterations from ConeComplexesAndSubdivisions, which have no presence in the index.
