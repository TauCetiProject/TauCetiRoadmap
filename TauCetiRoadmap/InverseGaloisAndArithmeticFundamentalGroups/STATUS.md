<!--tauceti-status:v1 {"roadmap":"InverseGaloisAndArithmeticFundamentalGroups","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer IG.0","state":"unassessed"},{"id":"Layer IG.1","state":"unassessed"},{"id":"Layer IG.2","remaining":"Hilbertianity of K(T), several-parameter Hilbert irreducibility, scheme-point Hilbert subsets, thin sets, disjoint fibres, weak approximation, Weissauer","state":"partial"},{"id":"Layer IG.3","remaining":"Riemann existence, rigidity, reduced Schur covers, computation of U(G, c), stable classification, units action","state":"partial"},{"id":"Layer IG.4","state":"unassessed"},{"id":"Layer IG.5","state":"untouched"},{"id":"Layer IG.6","remaining":"worked cyclic, dihedral and symmetric realizations, cover-theoretic specialization, Belyi conventions, index of proved families, generic polynomials","state":"partial"}],"readme_sha":"96b496ec8150878d5a23402d7a95b852486771e1f0c0ffa37e68896173395fca","roadmap":"InverseGaloisAndArithmeticFundamentalGroups","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: InverseGaloisAndArithmeticFundamentalGroups

This file documents the status of the InverseGaloisAndArithmeticFundamentalGroups roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer IG.2 now has an arithmetic base. Hilbert's irreducibility theorem holds over `ℚ` and every number field, so its general theorems about Hilbertian fields have concrete instances. Layer IG.6 has begun with realizations and the reduction of the inverse Galois problem to its regular version. In IG.3 the finite-group side is under way, but Riemann existence, rigidity and the stable classification have not begun. Nothing has landed for IG.5, and IG.0, IG.1 and IG.4 are not assessed here.

### Named results

- **Hilbert's irreducibility theorem for number fields** — Every number field is Hilbertian. The case of `ℚ` uses a Hilbert–Dörge bound; permanence gives the rest ([`isHilbertian_of_numberField`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Hilbertian/NumberField.html#TauCeti.isHilbertian_of_numberField)).
- **The regular inverse Galois problem implies the inverse Galois problem** — Regular realizations over `ℚ(T)` specialize to realizations over `ℚ`. The same holds over any Hilbertian `K` ([`inverseGaloisProblem_of_regular`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Hilbertian/Realization.html#TauCeti.inverseGaloisProblem_of_regular)).
- **Full-group specialization** — Over a Hilbertian field, a separable `f ∈ K(T)[Y]` has infinitely many specializations that are separable of the same degree with the same Galois group ([`IsHilbertian.infinite_full_group`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Hilbertian/FullGroup.html#TauCeti.IsHilbertian.infinite_full_group)).
- **Absolute Galois groups of Hilbertian fields are not finitely generated** — When `2 ≠ 0`, a Hilbertian field has `r` independent square classes for every `r`. Number fields are now an instance ([`IsHilbertian.not_isTopologicallyFinitelyGenerated`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Hilbertian/SquareClass.html#TauCeti.IsHilbertian.not_isTopologicallyFinitelyGenerated)).
- **Braid invariance of the lifting invariant** — Wood's invariant `[g₁]⋯[g_r] ∈ U(G, c)` is constant on Hurwitz orbits and multiplicative under concatenation. It projects to the ordered product and to the class multiplicities ([`tuple_eq_tuple_of_hurwitzAction`](https://taucetiproject.org/docs/TauCeti/GroupTheory/BranchTuple/LiftingInvariant.html#TauCeti.LiftingInvariant.tuple_eq_tuple_of_hurwitzAction)).

### Notable definitions and infrastructure

- **Hilbertian fields** ([`IsHilbertian`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Hilbertian/Basic.html#TauCeti.IsHilbertian)) are defined in separable-polynomial form over an arbitrary field. They come with Hilbert sets, finite avoidance, and a single guard polynomial whose roots are the only bad specialization parameters.
- **Field and polynomial realizations** ([`FieldRealization`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/Realization.html#TauCeti.FieldRealization), [`PolynomialRealization`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/Realization.html#TauCeti.PolynomialRealization)) carry the explicit isomorphism of the Galois group with `G`, and the two notions are shown equivalent. A polynomial realization is only required to be separable, not irreducible.
- **The universal marked extension** ([`universalMarked`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupExtension/Marking.html#TauCeti.ReducedSchur.universalMarked)) `U(G, c)` is presented by the relations `[x][y][x]⁻¹ = [xyx⁻¹]`. It is initial among `c`-marked extensions and central over `G` when `c` generates.

### Roadmap coverage

- **IG.2 is partial.** IG.2.1–IG.2.3 are done.
  - IG.2.4 has the Hilbertian predicate, finite-extension permanence and Hilbert irreducibility over number fields in one-parameter form. Still missing are the several-parameter form, Hilbert subsets at scheme points and Hilbertianity of `K(T)`.
  - IG.2.6 has its main theorem in polynomial form, but neither linearly disjoint fibres nor the Frattini criterion.
  - IG.2.8 has the root-avoidance criterion and the independent square classes. Weissauer's theorem and the normal-subgroup theorem are missing.
  - IG.2.5 and IG.2.7 are untouched.
- **IG.3 is partial.** IG.3.2 is done: branch tuples, Nielsen classes, the Hurwitz action, the braid-orbit monoid and extraction.
  - IG.3.4 has the reduced multiplier and the universal marked extension, but neither reduced Schur covers nor the computation of `U(G, c)`.
  - IG.3.6 has the lifting invariant but not the stable classification.
  - IG.3.1, IG.3.3 and IG.3.5 are untouched.
- **IG.6 is partial.**
  - IG.6.1 is done in polynomial and field form: the definitions, and specialization over Hilbertian fields. The cover-theoretic version with integral models, local conditions and disjointness is not.
  - IG.6.4 has both named problems and the implication. The index of proved families and generic polynomials are not in.
  - IG.6.2 (worked realizations) and IG.6.3 (Belyi conventions) are untouched.
- **IG.5 is untouched.** None of its named Lean targets is in the tree.
- **IG.0, IG.1 and IG.4 are unassessed:** the supplied material shows only supplier interfaces for them.

## The frontier

- **Worked realizations** — Still needed are `C₂`, `C₃` and `C₄` over `ℚ` via `Y² − p`, `Y³ − 3Y + 1` and `Φ₅`, the dihedral group of order eight via `Y⁴ − 2`, and the transport of the existing full-symmetric polynomials into polynomial realizations. Their Galois groups are already computed in the library.
- **Hilbertianity of rational function fields** — `K(T)` is Hilbertian for every field `K`. Together with permanence, this would make every finite extension of `ℚ(T)` an instance of the IG.2 theorems.
- **The several-parameter Hilbert irreducibility theorem** — The Zariski-dense form over `K^r` with an arbitrary guard remains.
- **Weissauer's theorem and normal subgroups of `Γ_k`** — The conjugate-polynomial construction remains. The square-class input to the normal-subgroup theorem is in.
- **Stable classification of generating braid orbits** — Wood's bijection from generating braid orbits of large degree onto `U(G, c)` remains, as do reduced Schur covers. The latter depend on Schur covers from RepresentationTheory/InductionRestriction Layer 7.
