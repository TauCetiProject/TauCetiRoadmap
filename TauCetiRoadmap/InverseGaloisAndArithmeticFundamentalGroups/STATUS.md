<!--tauceti-status:v1 {"roadmap":"InverseGaloisAndArithmeticFundamentalGroups","to_sha":"c3634970602cfda496efbee292a0eebe0784534c","ts":"2026-12-15T19:26:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer IG.0","state":"unassessed"},{"id":"Layer IG.1","state":"unassessed"},{"id":"Layer IG.2","remaining":"Hilbertianity of number fields and K(T), scheme-point Hilbert subsets, thin sets, disjoint fibres, weak approximation, Weissauer, normal subgroups of Γ_k","state":"partial"},{"id":"Layer IG.3","remaining":"Riemann existence, rigidity, reduced Schur covers, computation and kernel of U(G, c), stable classification, units action","state":"partial"},{"id":"Layer IG.4","state":"unassessed"},{"id":"Layer IG.5","state":"untouched"},{"id":"Layer IG.6","state":"untouched"}],"readme_sha":"96b496ec8150878d5a23402d7a95b852486771e1f0c0ffa37e68896173395fca","roadmap":"InverseGaloisAndArithmeticFundamentalGroups","to_sha":"c3634970602cfda496efbee292a0eebe0784534c"}-->
# Status: InverseGaloisAndArithmeticFundamentalGroups

This file documents the status of the InverseGaloisAndArithmeticFundamentalGroups roadmap up until `c363497` (2026-12-15T19:26:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer IG.2 has its elementary algebra, the polynomial theory of Hilbertian fields and several general theorems about them. No field is yet proved Hilbertian, so these theorems have no instance. In Layer IG.3 the finite-group side is well under way: branch tuples, the universal marked extension and the braid lifting invariant. Riemann existence, rigidity and the stable classification have not begun. Nothing has landed for IG.5 or IG.6, and IG.0, IG.1 and IG.4 are not assessed here.

### Named results

- **Full-group specialization** — Over a Hilbertian field `K`, a separable `f ∈ K(T)[Y]` has infinitely many specializations that are separable of the same degree and have the same Galois group as `f` over `K(T)`. ([`IsHilbertian.infinite_full_group`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Hilbertian/FullGroup.html#TauCeti.IsHilbertian.infinite_full_group)).
- **Finite-extension permanence of Hilbertianity** — A finite extension of a characteristic-zero Hilbertian field is Hilbertian ([`IsHilbertian.of_finite_extension`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Hilbertian/Basic.html#TauCeti.IsHilbertian.of_finite_extension)).
- **The root-avoidance criterion for Hilbertianity** — A field is Hilbertian exactly when every finite family of irreducible separable polynomials of degree at least two in `K(T)[Y]` has specializations, outside any finite set, with no root in `K` ([`isHilbertian_iff_forall_exists_notMem_forall_eval_ne_zero`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Hilbertian/RootFree.html#TauCeti.isHilbertian_iff_forall_exists_notMem_forall_eval_ne_zero)).
- **Absolute Galois groups of Hilbertian fields are not finitely generated** — When `2 ≠ 0`, a Hilbertian field has `r` independent square classes for every `r`, so its absolute Galois group is not topologically finitely generated ([`IsHilbertian.not_isTopologicallyFinitelyGenerated`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Hilbertian/SquareClass.html#TauCeti.IsHilbertian.not_isTopologicallyFinitelyGenerated)).
- **Braid invariance of the lifting invariant** — Wood's invariant `[g₁]⋯[g_r] ∈ U(G, c)` is constant on Hurwitz orbits and multiplicative under concatenation. It projects to the ordered product and to the class multiplicities ([`tuple_eq_tuple_of_hurwitzAction`](https://taucetiproject.org/docs/TauCeti/GroupTheory/BranchTuple/LiftingInvariant.html#TauCeti.LiftingInvariant.tuple_eq_tuple_of_hurwitzAction)).

### Notable definitions and infrastructure

- **Hilbertian fields** ([`IsHilbertian`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Hilbertian/Basic.html#TauCeti.IsHilbertian)) are defined in separable polynomial form over an arbitrary field. They come with Hilbert sets, finite avoidance, and a single guard polynomial whose roots are the only bad specialization parameters.
- **The universal marked extension** ([`universalMarked`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupExtension/Marking.html#TauCeti.ReducedSchur.universalMarked)) `U(G, c)` has the conjugation relations `[x][y][x]⁻¹ = [xyx⁻¹]` as its presentation. It is [initial among `c`-marked extensions](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupExtension/Marking.html#MonoidHom.Marking.existsUnique_comp_eq_and_forall_apply_of) and central over `G` when `c` generates.
- **Branch tuples and Nielsen classes** ([`BranchTuple`](https://taucetiproject.org/docs/TauCeti/GroupTheory/BranchTuple/Basic.html#TauCeti.BranchTuple)) carry the combinatorics of rigidity and Hurwitz spaces. This includes the [extraction lemma](https://taucetiproject.org/docs/TauCeti/GroupTheory/BranchTuple/Extraction.html#TauCeti.BranchTuple.exists_hurwitzAction_eq_cons) that braids a long generating tuple so it begins with a chosen class element.

### Roadmap coverage

**IG.2**
- IG.2.1–IG.2.3 are done.
- IG.2.4 is partial. The polynomial Hilbertian predicate, Hilbert sets and finite-extension permanence are in. Hilbert subsets at scheme points, Hilbert irreducibility over number fields and Hilbertianity of `K(T)` are not.
- IG.2.5 (thin sets) and IG.2.7 are untouched.
- IG.2.6 has its main theorem in polynomial form. Linearly disjoint fibres and the Frattini criterion are missing.
- IG.2.8 is partial. Two of its pieces are in: the root-avoidance criterion, for irreducible families rather than general root-free ones, and the independent quadratic characters, for `2 ≠ 0`. Weissauer's theorem and the theorem on normal subgroups of absolute Galois groups are not.

**IG.3**
- IG.3.2 is done: branch tuples, Nielsen classes, the Hurwitz action and extraction.
- IG.3.4 is partial. The reduced multiplier, marked extensions and the universal marked extension are in. Reduced Schur covers and the computation and kernel of `U(G, c)` are not.
- IG.3.6 has the lifting invariant but not the stable classification.
- IG.3.1, IG.3.3 and IG.3.5 are untouched.

**The other layers**
- IG.5 and IG.6 are untouched. None of their named Lean targets is in the tree.
- IG.0, IG.1 and IG.4 are unassessed: the supplied material shows only supplier interfaces for them.

## The frontier

- **Hilbertianity of rational function fields** — `K(T)` is Hilbertian for every field `K`. It needs no number theory. With finite-extension permanence already in, it would cover every finite extension of `ℚ(T)`.
- **Hilbert irreducibility over number fields** — Only the case `K = ℚ` remains to be proved, since finite-extension permanence then gives every number field. After that, full-group specialization and the quadratic-character theorem apply over number fields.
- **Weissauer's theorem and normal subgroups of `Γ_k`** — The conjugate-polynomial construction remains. Once Weissauer's theorem is in, the normal-subgroup theorem needs only the infinite Galois correspondence: its quadratic-character input is in.
- **Stable classification of generating braid orbits** — Wood's argument remains: once every class multiplicity is large, the lifting invariant is a bijection from generating braid orbits onto the elements of `U(G, c)` of that degree.
- **Reduced Schur covers and the computation of `U(G, c)`** — Still needed are the reduced cover, the bijective lifting of conjugacy classes, and the fibre-product description of `U(G, c)` and its kernel. These depend on Schur covers from RepresentationTheory/InductionRestriction Layer 7.
