<!--tauceti-status:v1 {"roadmap":"ShimuraData","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"unassessed"},{"id":"Layer 1","remaining":"rational weight criterion (1.1), polarizable reductivity (1.4), Hodge genericity and the elliptic Mumford-Tate classification (1.5)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"variations, compact duals, Kostant root comparison and dim(G/P), integral Bruhat and Schubert geometry","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"unassessed"}],"readme_sha":"017a3a6e3a35f2092dc2e76861f6f5827ea2b6000229a11b0e7b218163d6f9a3","roadmap":"ShimuraData","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: ShimuraData

This file documents the status of the ShimuraData roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Kostant's opposition involution, the roadmap's first main theorem, is proved for any Coxeter system, but its geometric reading as dim(G/P) is not. The Mumford–Tate part of Layer 1 is well under way, but reductivity and the elliptic classification are still open. The layers built on pure Shimura data (2 and 4) have not begun.

### Named results

- **The Kostant opposition involution** — for a longest element w₀ and an element w₀,J of maximal length in a standard parabolic subgroup, the [Kostant involution](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/LongestElement.html#CoxeterSystem.IsLongest.kostantInvolution) w ↦ w₀,J w w₀ [sends minimal coset representatives to minimal coset representatives](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/LongestElement.html#CoxeterSystem.IsLongest.isMinimalCosetRep_inv_mul_mul), and it [satisfies ℓ(w₀,J w w₀) + ℓ(w) + ℓ(w₀,J) = ℓ(w₀)](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/LongestElement.html#CoxeterSystem.IsLongest.length_mul_mul_add_length_add_length_of_isMinimalCosetRep_inv).
- **Minimality of the Mumford–Tate group scheme** — [MT(h) lies in a closed subgroup P](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/DeligneTorus/MumfordTate/ClosedSubgroup.html#TauCeti.DeligneTorus.mumfordTateClosedSubgroup_le_iff) exactly when h : S → G_ℝ factors through P_ℝ, so it is the smallest ℚ-subgroup through which h passes.
- **The complexified description of the Mumford–Tate ideal** — the ideal is [the largest Hopf ideal killed by the complexified split map](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/DeligneTorus/MumfordTate/Kernel.html#TauCeti.DeligneTorus.le_mumfordTateHopfIdeal_iff_toIdeal_le_ker_complexSplitCoordinateMap) to ℂ[z₁^{±1}, z₂^{±1}], which is the roadmap's `mumfordTateComplexified`.
- **The faithful-representation reductivity criterion** — in characteristic zero, a geometrically connected group of finite type with [a faithful completely reducible representation is reductive](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Reductive/Faithful.html#TauCeti.reductiveCommHopfAlgProperty_of_isFaithful_of_isCompletelyReducible). For connected closed subgroups of GL_n it [becomes an equivalence](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Reductive/StandardComodule.html#TauCeti.reductiveCommHopfAlgProperty_iff_isCompletelyReducible_corestrictStandardComodule).
- **Rational endomorphisms of an elliptic Hodge structure** — multiplication by α preserves ℚ + ℚτ [exactly when α = a + cτ and ατ = b + dτ with rational coefficients](https://taucetiproject.org/docs/TauCeti/Geometry/Hodge/WeightOne/EllipticEndomorphisms.html#TauCeti.mem_ellipticHodgeEndomorphisms_iff). So the algebra is ℚ(τ) when τ is quadratic and ℚ otherwise.

### Notable definitions and infrastructure

- The [rational coordinate kernel](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/DeligneTorus/MumfordTate/Kernel.html#TauCeti.DeligneTorus.rationalCoordinateKernel) K_h is the ideal of the ℚ-Zariski closure of h(S). It need not be a Hopf ideal; it lets minimality be phrased through functions vanishing on h(S).
- The [homomorphism S → GL_d of a based representation](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/DeligneTorus/MumfordTate/Comodule.html#TauCeti.DeligneTorus.comoduleDeligneHom) turns concrete Deligne-torus representations into Mumford–Tate computations. Two of the roadmap's checks are already done with it: [GL₁ for a nonzero Tate twist](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/DeligneTorus/MumfordTate/Comodule.html#TauCeti.DeligneTorus.mumfordTateHopfIdeal_tateComodule_eq_bot), and [containment in Res_{ℚ(i)/ℚ} G_m](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/DeligneTorus/MumfordTate/Comodule.html#TauCeti.DeligneTorus.centralizerHopfIdeal_le_mumfordTateHopfIdeal_tautologicalComodule) for H₁(ℂ/ℤ[i], ℚ).
- [Ascent of complete reducibility](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Comodule/LinearlyReductive/Ascent/CharZero.html#TauCeti.Comodule.IsCompletelyReducible.baseChange) along field extensions in characteristic zero carries the reductivity criterion to the geometric fibre.

### Roadmap coverage

Layer 1 is partial. §1.2 is largely in place: the Mumford–Tate ideal itself predates these reports, and minimality, the closed-subgroup form and the complexified kernel are now proved. The library documentation also lists geometric connectedness of the Mumford–Tate group (§1.3), which these reports have not examined. Still missing are the rational weight criterion (§1.1), reductivity in the polarizable case (§1.4), and Hodge genericity and the elliptic classification (§1.5); only the endomorphism computation for §1.5 has landed. Layer 3 is partial. Only §3.13 is done, and only in its Coxeter form. Variations, compact duals and integral flags have not begun. Layers 2 and 4 are untouched, because both need pure and connected Shimura data. The evidence here does not settle Layers 0 and 5. For Layer 0, only a real determinant fibre-product comparison for the Hilbert group is visible.

## The frontier

- **Mumford–Tate reductivity (§1.4)** — the criterion is in place and §1.3 supplies connectedness. What remains is to show that V is a completely reducible MT(V)-representation, by splitting rational Hodge substructures with the polarization. This needs HodgeStructures L1 semisimplicity in rational form.
- **The elliptic Mumford–Tate classification (§1.5)** — MT(H₁) is GL₂ without complex multiplication and Res_{K/ℚ} G_m with CM by K. Only the containment for τ = i and the endomorphism algebra are proved; the proper-subgroup argument depends on §1.4.
- **The geometric Kostant involution (§§3.10, 3.13)** — compare minimal representatives with the root condition w⁻¹Φ_M⁺ ⊂ Φ⁺, and identify ℓ(w₀) − ℓ(w₀,M) with dim(G/P). This needs the Weyl group of a split reductive group as a Coxeter system (ReductiveGroups Layer 7).
- **The rational weight criterion (§1.1)** — descent of w_h to a ℚ-cocharacter does not appear in the evidence.
- **Pure Shimura data (Layers 2 and 4)** — blocked until ShimuraVarieties §P.1 supplies `PureDatum`. Most of Layer 5's Hilbert and Siegel comparisons are blocked on it too.
