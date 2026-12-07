<!--tauceti-status:v1 {"roadmap":"BridgelandStability","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"uniqueness of HN filtrations and phiPlus/phiMinus (§0.2), interval subcategories and truncation (§0.3), the generalised metric (§0.4)","state":"partial"},{"id":"Layer 1","remaining":"bounded hearts (Lemma 3.2), K₀ of a heart, and the t-structures of a slicing","state":"untouched"},{"id":"Layer 2","remaining":"abelian HN filtrations, their uniqueness and Proposition 2.4; pre-stability conditions (§2.2); Proposition 5.3 (§2.3)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"07e5c06cb029f26ba400572a72268081bf1973b9b39af549a48d1fee76d9a62d","roadmap":"BridgelandStability","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: BridgelandStability

This file documents the status of the BridgelandStability roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The foundations have started at two points. On the triangulated side, slicings and Harder–Narasimhan filtrations are defined with their basic API (§0.1). On the abelian side, stability functions, their phases and semistability are in, with most of the elementary phase calculus of §2.1. Nothing yet connects the two: there are no t-structures from slicings, no pre-stability conditions, no support property, topology or deformation theorem.

### Named results

- **The see-saw property** — in a short exact sequence of nonzero objects, the subobject has phase at most that of the middle term exactly when the middle term has phase at most that of the quotient. It is proved for non-strict inequalities ([`StabilityFunction.phase_le_phase_iff_of_shortExact`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Abelian/StabilityFunction.html#CategoryTheory.StabilityFunction.phase_le_phase_iff_of_shortExact)) and for strict ones ([`StabilityFunction.phase_lt_phase_iff_of_shortExact`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Abelian/StabilityFunction.html#CategoryTheory.StabilityFunction.phase_lt_phase_iff_of_shortExact)).
- **Semistability tested on quotients** — a nonzero object is semistable exactly when every nonzero quotient has phase at least its own ([`StabilityFunction.isSemistable_iff_quotients`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Abelian/StabilityFunction.html#CategoryTheory.StabilityFunction.isSemistable_iff_quotients)).
- **Hom-vanishing between semistable objects** — there are no nonzero maps from a semistable object to a semistable object of strictly smaller phase ([`StabilityFunction.IsSemistable.hom_eq_zero_of_phase_lt`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Abelian/StabilityFunction.html#CategoryTheory.StabilityFunction.IsSemistable.hom_eq_zero_of_phase_lt)).
- **Phase order by a determinant** — for two complex numbers whose arguments differ by an amount in `(−π, π]`, the order of the arguments is the sign of the determinant of their real and imaginary parts. This is the convexity fact behind the see-saw ([`Complex.arg_le_arg_iff_of_sub_mem_Ioc`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Complex/Arg.html#Complex.arg_le_arg_iff_of_sub_mem_Ioc)).

### Notable definitions and infrastructure

- **Slicings** — Bridgeland's Definition 3.3: isomorphism-closed phase slices with the shift axiom, hom-vanishing from higher to lower phase, and an HN filtration of every object ([`Slicing`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Triangulated/Slicing/Basic.html#TauCeti.Slicing), built on [`HNFiltration`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Triangulated/Slicing/Basic.html#TauCeti.HNFiltration)). HN filtrations can already be moved along isomorphisms and integer shifts, so §0.2's uniqueness and extreme-phase theory can be built directly on this.
- **Stability functions** — a central charge on `AbelianK0` taking nonzero objects into the semi-closed upper half-plane, with phase `arg Z / π` ([`StabilityFunction`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Abelian/StabilityFunction.html#CategoryTheory.StabilityFunction), [`StabilityFunction.phase`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Abelian/StabilityFunction.html#CategoryTheory.StabilityFunction.phase)). This is the abelian half of Proposition 5.3.
- **The slice of a phase** — the semistable objects of phase `φ` together with zero ([`StabilityFunction.slice`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Abelian/StabilityFunction.html#CategoryTheory.StabilityFunction.slice)), shown closed under isomorphisms, extensions, kernels and cokernels. An abelian structure on it is not recorded.

### Roadmap coverage

Layer 0 is partial: §0.1 is done, including `Slicing.ext`, the shift axiom for every integer, transport along isomorphisms and shifts, and the zero-object characterization, while uniqueness and the extreme phases (§0.2), interval subcategories and truncation (§0.3), and the generalised metric (§0.4) have not begun. Layer 2 is partial. In §2.1 the definitions, the quotient test, the see-saw, phase monotonicity of nonzero maps and the closure properties of slices are done. HN filtrations in the abelian category, their uniqueness, Proposition 2.4 and its finite-length corollary are not. §§2.2 and 2.3 are untouched. Layers 1 and 3–8 are untouched.

## The frontier

- **Uniqueness of HN filtrations and the extreme phases (§0.2)** — prove that HN filtrations are unique and define `phiPlus` and `phiMinus` with their shift and triangle inequalities. This needs only §0.1, which is in place.
- **HN filtrations for stability functions (rest of §2.1)** — define HN filtrations in the abelian category and prove them unique. Then prove Bridgeland's Proposition 2.4 and its corollary that stability functions on Artinian and Noetherian objects have the HN property. The see-saw and hom-vanishing already supply the main inputs.
- **Interval subcategories and truncation (§0.3)** — `s.interval`, extension closure, Bridgeland's Lemma 3.4, and the truncation triangles, which need `[IsTriangulated C]`. Waits on §0.2.
- **The t-structures of a slicing (Layer 1)** — bounded t-structures with heart `P((a, a + 1])`, and Bridgeland's Lemma 3.2 for bounded hearts. Waits on §0.3, and on the cohomology functors from EtaleDualityAndPerverseSheaves for the comparison of `K₀` groups.
- **Pre-stability conditions and Proposition 5.3 (§§2.2–2.3)** — the mass, Lemma 5.2 and the equivalence with bounded hearts carrying a stability function with the HN property. Waits on §§0.2, 0.3 and 1.2. The deformation theorem (Layer 6) is several layers beyond this.
