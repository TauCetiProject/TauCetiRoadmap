<!--tauceti-status:v1 {"roadmap":"VirtualFundamentalClassPartII","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6","ts":"2026-12-25T02:19:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"general D·(V,y) via norm pushforward; Kresch Prop 1.8, Cor 1.10; smooth pullback; cycles on stacks; local-immersion deformation space; β; 8.2–8.4","state":"partial"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"304a47031832dc460bb2c5bc878f973e55c595a0a50ad3921429de654fa2369a","roadmap":"VirtualFundamentalClassPartII","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6"}-->
# Status: VirtualFundamentalClassPartII

This file documents the status of the VirtualFundamentalClassPartII roadmap up until `5d07c80` (2026-12-25T02:19:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All the work so far is in Layer 8.1, on schemes. Kresch's `P`-divisors are defined, and so are their intersection with cycles and, on normal schemes, the rational equivalence `ω(D, E)` and the intersection with a function on the whole scheme. Two local inputs for Kresch's identities are also proved: tame reciprocity on two-dimensional domains, and commutativity of the intersection of principal divisors. The identities themselves have not landed. Layers 1–7 and 9 are untouched, and no Deligne–Mumford stacks, obstruction theories or virtual classes appear in the index.

### Named results

- **Tame reciprocity on a two-dimensional domain** — on a Noetherian domain of dimension at most two whose height-one localizations are discrete valuation rings, the orders of the tame symbols of two fractions, summed over the height-one primes, vanish. [`finsum_log_ordFrac_tameSymbol_eq_zero`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Discrete/TameSymbol/Reciprocity.html#TauCeti.finsum_log_ordFrac_tameSymbol_eq_zero)
- **Commutativity of intersecting two principal divisors** — for non-zero-divisors `a`, `b` without common components, the intersection of the divisor of `a` with that of `b` equals the intersection taken the other way round, proved through the Koszul complex. [`finsum_length_mul_ord_comm`](https://taucetiproject.org/docs/TauCeti/RingTheory/Intersection/PrincipalDivisor.html#TauCeti.finsum_length_mul_ord_comm)
- **Antisymmetry of `ω`** — the cycle of `ω(E, D)` is the negative of that of `ω(D, E)`. [`cycle_ratEquivalence_swap`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/PDivisor/RatEquiv.html#TauCeti.AlgebraicGeometry.PDivisor.cycle_ratEquivalence_swap)
- **The formula for `D · [V]`** — for an integral closed subscheme `V` outside the support of `D`, the intersection is the part outside `U′` of the principal cycle of a unit germ of the defining function, restricted to `V`. [`intersectionWithSubscheme_eq`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/PDivisor/Intersection.html#TauCeti.AlgebraicGeometry.PDivisor.intersectionWithSubscheme_eq)
- **Orders are detected on the normalization** — over a field, at a point where a function is regular, it has nonzero order exactly when its pullback has nonzero order at some point of the normalization over it. [`ord_ne_zero_iff_exists_ord_fromNormalization_ne_zero`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Normalization/Order.html#TauCeti.AlgebraicGeometry.Scheme.ord_ne_zero_iff_exists_ord_fromNormalization_ne_zero)

### Notable definitions and infrastructure

- **`P`-divisors and their support** — two opens covering an integral scheme and a rational function, invertible where they meet, whose divisor has support exactly the complement of the second open (Kresch, Definition 1.4). The support is read on the normalization, so components lost to cancellation, as at the node of the roadmap's nodal cubic, are kept. [`PDivisor`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/PDivisor/Basic.html#TauCeti.AlgebraicGeometry.PDivisor)
- **Intersection with cycles** — the additive map `α ↦ D · α` (Kresch, Definition 1.5), which lowers dimension by one over a field. [`intersection`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/PDivisor/Intersection.html#TauCeti.AlgebraicGeometry.PDivisor.intersection)
- **Kresch's rational equivalence `ω(D, E)`** — on a normal integral scheme, the family of ratios `y^{ord_W x}/x^{ord_W y}` restricted to the common components `W` of the two supports. The canonical rational equivalence `β` is built from it. [`ratEquivalence`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/PDivisor/RatEquiv.html#TauCeti.AlgebraicGeometry.PDivisor.ratEquivalence)

### Roadmap coverage

Layer 8 is partial. In 8.1, `P`-divisors on integral schemes, their support and `D·` on cycles are done. On normal schemes, `ω(D, E)` and `D·(M, y)` are done. Everything else in 8.1 remains:
- `D·(V, y)` for a general integral `V`, through the normalization;
- Kresch's Proposition 1.8 and Corollary 1.10;
- compatibility with smooth pullback;
- cycles and rational equivalences on algebraic stacks;
- the deformation space of a local immersion;
- the canonical rational equivalence `β`.

Sections 8.2–8.4 have not started. Layers 1–7 and 9 are untouched.

## The frontier

- **`D·` on rational equivalences in general, and `ω` off the normal case** — define `D·(V, y)` for an integral `V ⊄ |D|` by forming the ratios on the normalization of `V` and pushing them forward by the norm, as in the README's 3.2. In the index, families of rational equivalences are pushed forward only along closed immersions, so this norm pushforward is the missing prerequisite.
- **Kresch's identities** — prove `∂(D·α) = D·(∂α)` (Proposition 1.8, via Proposition 1.9 on normal varieties) and `D·[E] − E·[D] = ∂ω(D, E)` (Corollary 1.10). The two-dimensional tame reciprocity and the commutativity of principal-divisor intersections now in the index look like the local statements. They still have to be globalised.
- **Compatibility with smooth pullback** — prove that `D·` and `ω` commute with smooth pullback. Tau Ceti's [`cyclesPullback`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/FlatPullback.html#TauCeti.AlgebraicGeometry.Chow.cyclesPullback) and the flat pullback of rational equivalences are the starting points. It lets the operations pass to stacks chart by chart.
- **Cycles and rational equivalences on algebraic stacks, and the deformation space of a local immersion** — these are the 8.1 groups `Z_*` and `W_*`, defined by smooth descent. They need algebraic stacks, which the target file records as absent at its pins.
- **Deligne–Mumford stacks and relative obstruction classes (Layers 1 and 7)** — the entry points of the Chow lane and of the obstruction-theory lane. They are blocked on the stack foundations of StackPointsAndResidualGerbes and SchemeAndStackFoundations, and on a cotangent complex as an object of a derived category.
