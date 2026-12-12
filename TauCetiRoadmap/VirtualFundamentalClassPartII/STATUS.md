<!--tauceti-status:v1 {"roadmap":"VirtualFundamentalClassPartII","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30","ts":"2026-12-09T14:54:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"P-divisor intersection D· and ω(D,E) with Kresch's identities; cycles on stacks; local-immersion deformation space; β; 8.2–8.4","state":"partial"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"bd7433c02db12024efc601895270c200a902b77b371691610c327a0df3a7e7fd","roadmap":"VirtualFundamentalClassPartII","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30"}-->
# Status: VirtualFundamentalClassPartII

This file documents the status of the VirtualFundamentalClassPartII roadmap up until `03c4c88` (2026-12-09T14:54:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the first step has landed. It is in Layer 8: Kresch's `P`-divisors on integral schemes, with their support read on the normalization. The intersection operations built from them have not landed. Layers 1–7 and 9 are untouched. The roadmap's target file records that, at its pinned versions, neither library has Deligne–Mumford stacks or a cotangent complex, so none of the headline theorems can yet be stated.

### Named results

- **Kresch's support remark on normal schemes** — on a normal scheme, the support of the divisor of a rational function is the closure of the points where the function has nonzero order (Kresch, Remark 1.2). A variant covers effective divisors. [`cartierSupport_eq_closure`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/PDivisor.html#AlgebraicGeometry.Scheme.cartierSupport_eq_closure)
- **The support of a divisor of zeros** — a nonzero rational function that is regular and vanishes everywhere off an open `V`, and whose inverse is regular on `V`, has support exactly the complement of `V`. This is what makes such a function a `P`-divisor. [`cartierSupport_eq_compl_of_mem_maximalIdeal`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/PDivisor.html#AlgebraicGeometry.Scheme.cartierSupport_eq_compl_of_mem_maximalIdeal)
- **A nonunit vanishes in codimension one** — a nonzero germ in the maximal ideal of a local ring has positive order at some codimension-one generization of the point. [`exists_coheight_eq_one_specializes_ord_pos`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/WeilDivisor/Scheme/ZeroLocus.html#TauCeti.AlgebraicGeometry.Scheme.exists_coheight_eq_one_specializes_ord_pos)
- **Orders are detected on the normalization** — over a field, at a point where a function is regular, it has nonzero order exactly when its pullback has nonzero order at some point of the normalization over it. The proof uses the projection formula for the finite birational normalization. [`ord_ne_zero_iff_exists_ord_fromNormalization_ne_zero`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Normalization/Order.html#TauCeti.AlgebraicGeometry.Scheme.ord_ne_zero_iff_exists_ord_fromNormalization_ne_zero)

### Notable definitions and infrastructure

- **`P`-divisors** — two opens `U`, `U′` covering an integral scheme, and a rational function invertible on `U ∩ U′` whose divisor has support exactly `M ∖ U′` (Kresch, Definition 1.4). The function is part of the data, which the roadmap needs for the operation on rational equivalences to be well posed. The [support](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/PDivisor.html#TauCeti.AlgebraicGeometry.PDivisor.support_eq_compl) is proved to be `M ∖ U′`. [`PDivisor`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/PDivisor.html#TauCeti.AlgebraicGeometry.PDivisor)
- **Support read on the normalization** — the support of the divisor given by a function off an open and by `1` on it is the image of the points of the normalization where the pulled-back function has nonzero order. On non-normal schemes this keeps components that the Weil divisor loses to cancellation. [`cartierSupport`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/PDivisor.html#AlgebraicGeometry.Scheme.cartierSupport)
- **The `P`-divisor of zeros of a function** — Kresch's basic source of `P`-divisors (his p. 4). [`ofZeroLocus`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/PDivisor.html#TauCeti.AlgebraicGeometry.PDivisor.ofZeroLocus)

### Roadmap coverage

Layer 8 is partial. Of 8.1, the definition of `P`-divisors on integral schemes and their support are done. Everything else in 8.1 remains:
- the intersection `D·` on cycles and rational equivalences, and `ω(D, E)`;
- Kresch's Proposition 1.8 and Corollary 1.10;
- smooth-pullback compatibility;
- cycles and rational equivalences on algebraic stacks;
- the deformation space of a local immersion;
- the canonical rational equivalence `β`.

Sections 8.2–8.4 have not started. Layers 1–7 and 9 are untouched: the whole Chow lane, the virtual class without the resolution property, relative obstruction classes and spaces of maps from curves.

## The frontier

- **Intersection with a `P`-divisor on schemes** — define `D·` on cycles and on rational equivalences of an integral scheme, and `ω(D, E)` for two `P`-divisors. The README's route pushes rational equivalences forward from the normalization by the norm (its 3.2).
- **Kresch's identities** — prove `∂(D·α) = D·(∂α)` (Proposition 1.8, via Proposition 1.9 on normal varieties) and `D·[E] − E·[D] = ∂ω(D, E)` (Corollary 1.10). Then prove compatibility with smooth pullback, which is what lets the operations pass to stacks chart by chart.
- **Cycles and rational equivalences on algebraic stacks by smooth descent** — the 8.1 groups `Z_*`, `W_*` and the deformation space of a local immersion. This needs algebraic stacks, which the target file records as absent at its pins.
- **Deligne–Mumford stacks and their integral closed substacks (Layer 1)** — the entry point of the Chow lane. It is blocked on the stack foundations supplied by StackPointsAndResidualGerbes and SchemeAndStackFoundations.
- **Relative obstruction classes (Layer 7)** — independent of the Chow lane, but blocked on a cotangent complex as an object of a derived category, which the target file records neither library has at its pins.
