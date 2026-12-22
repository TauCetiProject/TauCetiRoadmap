<!--tauceti-status:v1 {"roadmap":"VirtualFundamentalClassPartII","to_sha":"3950d3e65adecfd7c8ff05aa7e8f406370c30566","ts":"2026-12-16T22:36:01Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"D· on rational equivalences and ω(D,E); Kresch Prop 1.8, Cor 1.10; smooth pullback; cycles on stacks; local-immersion deformation space; β; 8.2–8.4","state":"partial"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"304a47031832dc460bb2c5bc878f973e55c595a0a50ad3921429de654fa2369a","roadmap":"VirtualFundamentalClassPartII","to_sha":"3950d3e65adecfd7c8ff05aa7e8f406370c30566"}-->
# Status: VirtualFundamentalClassPartII

This file documents the status of the VirtualFundamentalClassPartII roadmap up until `3950d3e` (2026-12-16T22:36:01Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All the work so far is in Layer 8, on schemes. Kresch's `P`-divisors are defined, with their support read on the normalization, and so is their intersection with cycles. Their action on rational equivalences, `ω(D, E)` and Kresch's identities have not landed. Layers 1–7 and 9 are untouched. The roadmap's target file records that, at its pinned versions, neither library has Deligne–Mumford stacks or a cotangent complex, so none of the headline theorems can yet be stated.

### Named results

- **The formula for `D · [V]`** — for an integral closed subscheme `V` not contained in the support of `D`, the intersection is the part outside `U′` of the principal cycle of a unit germ of the defining function, restricted to `V`. [`intersectionWithSubscheme_eq`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/PDivisor/Intersection.html#TauCeti.AlgebraicGeometry.PDivisor.intersectionWithSubscheme_eq)
- **`D · [M]` is the Weil divisor of `D`** — intersecting a `P`-divisor with the whole scheme gives the part outside `U′` of the principal cycle of its defining function. [`intersectionWithSubscheme_of_isIso`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/PDivisor/Intersection.html#TauCeti.AlgebraicGeometry.PDivisor.intersectionWithSubscheme_of_isIso)
- **Intersection lowers dimension by one** — over a field, `D · −` sends `(j + 1)`-cycles to `j`-cycles. [`intersection_mem_cyclesOfDimension`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/PDivisor/Intersection.html#TauCeti.AlgebraicGeometry.PDivisor.intersection_mem_cyclesOfDimension)
- **Kresch's support remark on normal schemes** — on a normal scheme, the support of the divisor of a rational function is the closure of the points where that function has nonzero order (Kresch, Remark 1.2). [`cartierSupport_eq_closure`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/PDivisor/Basic.html#AlgebraicGeometry.Scheme.cartierSupport_eq_closure)
- **Orders are detected on the normalization** — over a field, at a point where a function is regular, it has nonzero order exactly when its pullback has nonzero order at some point of the normalization over it. [`ord_ne_zero_iff_exists_ord_fromNormalization_ne_zero`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Normalization/Order.html#TauCeti.AlgebraicGeometry.Scheme.ord_ne_zero_iff_exists_ord_fromNormalization_ne_zero)

### Notable definitions and infrastructure

- **`P`-divisors** — two opens covering an integral scheme and a rational function, invertible where they meet, whose divisor has support exactly the complement of the second open (Kresch, Definition 1.4). [`PDivisor`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/PDivisor/Basic.html#TauCeti.AlgebraicGeometry.PDivisor)
- **Support read on the normalization** — on non-normal schemes, this keeps the components that the Weil divisor loses to cancellation, as at the node of the roadmap's nodal cubic. [`cartierSupport`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/PDivisor/Basic.html#AlgebraicGeometry.Scheme.cartierSupport)
- **Intersection with cycles** — the additive map `α ↦ D · α`, extended linearly from closures of points (Kresch, Definition 1.5), with values supported in the support of `D`. It is built on a locally finite [`linearCombination`](https://taucetiproject.org/docs/TauCeti/Topology/LocallyFinsupp/LocallyFiniteSum.html#Function.locallyFinsupp.linearCombination) of cycles indexed by points. [`intersection`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/PDivisor/Intersection.html#TauCeti.AlgebraicGeometry.PDivisor.intersection)

### Roadmap coverage

Layer 8 is partial. In 8.1, `P`-divisors on integral schemes, their support and their intersection `D·` with cycles are done. Everything else in 8.1 remains:
- `D·` on rational equivalences, and `ω(D, E)`;
- Kresch's Proposition 1.8 and Corollary 1.10;
- compatibility with smooth pullback;
- cycles and rational equivalences on algebraic stacks;
- the deformation space of a local immersion;
- the canonical rational equivalence `β`.

Sections 8.2–8.4 have not started. Layers 1–7 and 9 are untouched. A search of the index found no Deligne–Mumford stacks, integral closed substacks, obstruction theories or virtual classes.

## The frontier

- **`P`-divisor intersection on rational equivalences, and `ω(D, E)`** — define `D·(V, y)` and `ω(D, E)` from the ratios `y^{ord_W x}/x^{ord_W y}` on the normalization. Then push the result forward by the norm, as in the README's 3.2. The index has families of rational equivalences pushed forward only along closed immersions, so this norm pushforward from the normalization appears to be the next prerequisite.
- **Kresch's identities** — prove `∂(D·α) = D·(∂α)` (Proposition 1.8, via Proposition 1.9 on normal varieties) and `D·[E] − E·[D] = ∂ω(D, E)` (Corollary 1.10). Both need the item above.
- **Compatibility with smooth pullback** — prove that `D·` and `ω` commute with smooth pullback. Tau Ceti's pullback of cycles along morphisms of pure relative dimension, [`cyclesPullback`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/FlatPullback.html#TauCeti.AlgebraicGeometry.Chow.cyclesPullback), is the natural starting point. This compatibility is what lets the operations pass to stacks chart by chart.
- **Cycles and rational equivalences on algebraic stacks, and the deformation space of a local immersion** — these are the 8.1 groups `Z_*` and `W_*`, defined by smooth descent. They need algebraic stacks, which the target file records as absent at its pins.
- **Deligne–Mumford stacks and relative obstruction classes (Layers 1 and 7)** — the entry points of the Chow lane and of the obstruction-theory lane. They are blocked on the stack foundations of StackPointsAndResidualGerbes and SchemeAndStackFoundations, and on a cotangent complex as an object of a derived category.
