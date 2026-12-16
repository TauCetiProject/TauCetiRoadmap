<!--tauceti-status:v1 {"roadmap":"ShimuraData","to_sha":"ad6103861cb942a2d428fa5809705027a3c65a73","ts":"2026-12-15T01:00:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"unassessed"},{"id":"Layer 1","remaining":"rational weight criterion (1.1); MT = GL2 for non-CM elliptic curves and the Hodge-generic predicate with basis, isogeny and elliptic statements (1.5)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"variations, compact duals, Kostant root comparison and dim(G/P), integral Bruhat and Schubert geometry","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"unassessed"}],"readme_sha":"d07a128f587c29f3ec09480b27fface93a29b7b8bb6f13b00425f26ea64598ed","roadmap":"ShimuraData","to_sha":"ad6103861cb942a2d428fa5809705027a3c65a73"}-->
# Status: ShimuraData

This file documents the status of the ShimuraData roadmap up until `ad61038` (2026-12-15T01:00:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1's Mumford–Tate theory is largely in place. The group is constructed, minimal, geometrically connected, reductive in the polarizable case and contains its weight, and the CM elliptic case is computed. What remains there is the rational weight criterion, the non-CM elliptic case and Hodge genericity. Kostant's opposition involution is proved for Coxeter systems, but the rest of Layer 3 has not begun, and neither have Layers 2 and 4.

### Named results

- **Reductivity of a polarizable Mumford–Tate group** — for a polarizable rational Hodge structure V, [MT(V) is reductive](https://taucetiproject.org/docs/TauCeti/Geometry/Hodge/MumfordTate/Reductive.html#TauCeti.Hodge.HodgeStructureOn.reductiveCommHopfAlgProperty_quotient_mumfordTateHopfIdeal). This is §1.4, which the previous report still listed as open.
- **Connectedness of the Mumford–Tate group** — [the Mumford–Tate group is geometrically connected](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/DeligneTorus/MumfordTate/Connected.html#TauCeti.DeligneTorus.geometricallyConnectedCommHopfAlgProperty_quotient_mumfordTateHopfIdeal), with no polarization assumed (§1.3).
- **The Mumford–Tate group of a CM elliptic curve** — if multiplication by a non-real α has a rational matrix A in a basis of H₁, then [the Mumford–Tate group is the centralizer of A in GL₂](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/DeligneTorus/MumfordTate/ComplexMultiplication.html#TauCeti.DeligneTorus.mumfordTateHopfIdeal_comoduleDeligneHom_eq_centralizerHopfIdeal), the torus Res_{ℚ(α)/ℚ} G_m.
- **Minimality of the Mumford–Tate group scheme** — [MT(h) lies in a closed subgroup P](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/DeligneTorus/MumfordTate/ClosedSubgroup.html#TauCeti.DeligneTorus.mumfordTateClosedSubgroup_le_iff) exactly when h : S → G_ℝ factors through P_ℝ. It is therefore the smallest ℚ-subgroup through which h passes.
- **The Kostant opposition involution** — for a longest element w₀ and an element w₀,J of maximal length in a standard parabolic subgroup, the [Kostant involution](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/LongestElement.html#CoxeterSystem.IsLongest.kostantInvolution) w ↦ w₀,J w w₀ preserves minimal coset representatives and [satisfies ℓ(w₀,J w w₀) + ℓ(w) + ℓ(w₀,J) = ℓ(w₀)](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/LongestElement.html#CoxeterSystem.IsLongest.length_mul_mul_add_length_add_length_of_isMinimalCosetRep_inv).

### Notable definitions and infrastructure

- The [weight cocharacter t ↦ tⁿ with target the Mumford–Tate group](https://taucetiproject.org/docs/TauCeti/Geometry/Hodge/MumfordTate/Weight.html#TauCeti.Hodge.HodgeStructureOn.mumfordTateWeight) completes §1.2. In nonzero weight it gives [the full scalar subgroup inside MT(V)](https://taucetiproject.org/docs/TauCeti/Geometry/Hodge/MumfordTate/Weight.html#TauCeti.Hodge.HodgeStructureOn.mumfordTateHopfIdeal_le_centerDefiningIdeal), which the elliptic classification uses.
- [Sub-Hodge structures are exactly the MT-stable subspaces](https://taucetiproject.org/docs/TauCeti/Geometry/Hodge/MumfordTate/Stabilizer.html#TauCeti.Hodge.HodgeStructureOn.stabilizerHopfIdeal_le_mumfordTateHopfIdeal_iff_eq_iSup_inf_piece). This is the dictionary that turns Hodge-theoretic semisimplicity into reductivity.
- The [homomorphism S → GL_d of a based representation](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/DeligneTorus/MumfordTate/Comodule.html#TauCeti.DeligneTorus.comoduleDeligneHom) is how concrete computations are done. The Tate twist, ℚ(0) ⊕ ℚ(1), H₁ ⊕ H₁ and the CM curves are all computed through it.

### Roadmap coverage

Layer 1 is partial. §§1.2–1.4 are done: the construction with its minimality, Hopf, weight, isomorphism-invariance and complexified clauses, as well as connectedness and polarizable reductivity. In §1.5 the elliptic endomorphism algebra and the CM case are proved. Still missing are the rational weight criterion (§1.1), MT = GL₂ without CM, and the Hodge-generic predicate with its basis, isogeny and elliptic statements. Layer 3 is partial. Only §3.13 is done, and only in Coxeter form. Variations, compact duals, Kostant's root criterion and the integral Bruhat and Schubert geometry have not begun. Layers 2 and 4 are untouched. Their basic object now exists in the library as a [pure Shimura datum](https://taucetiproject.org/docs/TauCeti/Geometry/Shimura/ShimuraData/Pure.html#TauCeti.Shimura.PureDatum), together with SV1 and SV3 and torus data, but none of the roadmap's statements about such data has landed. Layers 0 and 5 remain unassessed. For Layer 0, only a real determinant fibre-product comparison for the Hilbert group is visible. For Layer 5, there is a general theory of neat points and a pro-p Iwahori neatness test for GLₙ, but no adelic GSp₄ criterion and no Hilbert or Siegel coordinates.

## The frontier

- **The non-CM elliptic Mumford–Tate group (§1.5)** — show MT(H₁) = GL₂ when τ satisfies no rational quadratic relation. Connectedness, reductivity and the scalar torus are now all available. What remains is the two-dimensional step: a proper connected reductive subgroup of GL₂ that acts irreducibly is a torus. Together with the CM case this gives `hodgeGenericElliptic`.
- **Hodge genericity (§1.5)** — define `hodgeGeneric` as MT(H¹(A, ℚ)) = GSp and prove that it does not depend on the basis and is invariant under isogeny. A search finds nothing for it.
- **The rational weight criterion (§1.1)** — the weight of an algebraic real S-action is a ℚ-cocharacter exactly when the real weight decomposition comes from a rational grading. The current Hodge-structure API takes the weight as given, and the criterion itself has not been found.
- **The geometric Kostant involution (§§3.10, 3.13)** — compare minimal representatives with the root condition w⁻¹Φ_M⁺ ⊂ Φ⁺, and identify ℓ(w₀) − ℓ(w₀,M) with dim(G/P). This needs the Weyl group of a split reductive group as a Coxeter system (ReductiveGroups Layer 7).
- **Pure Shimura data (Layers 2 and 4)** — with pure data now defined, §2.1's uniqueness of the complex structure and §4.1's preabelian type are no longer blocked on the datum itself.
