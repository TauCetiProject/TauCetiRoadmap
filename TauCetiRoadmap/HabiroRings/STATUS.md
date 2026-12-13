<!--tauceti-status:v1 {"roadmap":"HabiroRings","to_sha":"0ad56898acd612932cd1b43df90a95bf37ea0ad9","ts":"2026-12-11T01:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.6 regular principal derived universality; unit and split examples; level-n quotient equivalences; enhanced mapping-space form of §0.5","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"§3.2 subset-order and nerve API; §3.5 finite descent for tensor-compatible localizations; §3.6 mapping spaces of prime-edge data","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"b8f82811f34a173015da962f434e41079faf8b799acbc0c2df653e62f84129d5","roadmap":"HabiroRings","to_sha":"0ad56898acd612932cd1b43df90a95bf37ea0ad9"}-->
# Status: HabiroRings

This file documents the status of the HabiroRings roadmap up until `0ad5689` (2026-12-11T01:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The ordinary half of the Layer 0 deformation theory is in place: lifts exist, they are rigid over nil ideals, and their completions are canonical. The cyclotomic-intersection and prime-chain-index half of Layer 3 is also in place. The derived and ∞-categorical statements of both layers are open. The relative Habiro ring itself, its Taylor-series description and the number-field comparison (Layers 1, 2 and 4–7) have not begun.

### Named results

- **Existence of marked étale lifts** — every étale B/I-algebra D lifts to an étale B-algebra with a specified identification of its reduction with D, for an arbitrary ideal I ([`TauCeti.EtaleDeformation.nonempty`](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/Deformation/Basic.html#TauCeti.EtaleDeformation.nonempty)).
- **Rigidity over a nil ideal** — when every element of I is nilpotent, reduction is a bijection from B-algebra maps between two lifts to B/I-algebra maps between their reductions. No uniform nilpotence exponent is needed, and the proof goes through henselian pairs ([`TauCeti.EtaleDeformation.reduceMapEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/Deformation/Rigidity.html#TauCeti.EtaleDeformation.reduceMapEquiv)).
- **The universal property of the completed lift** — for finitely generated I, maps from the I-adic completion of a lift into any complete separated B-algebra C correspond to maps D → (B/I) ⊗ C. As a consequence, all lifts of D have canonically isomorphic completions ([`TauCeti.EtaleDeformation.completionHomEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/Deformation/Completion.html#TauCeti.EtaleDeformation.completionHomEquiv)).
- **Cyclotomic intersections** — cyclotomic polynomials whose orders lie in no single prime-power chain generate the unit ideal over every commutative ring. For a p-power chain with p-free part d, the radical is that of (p, Φ_d) ([`TauCeti.span_image_cyclotomic_eq_top`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Intersection.html#TauCeti.span_image_cyclotomic_eq_top), [`TauCeti.radical_span_image_cyclotomic`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Intersection.html#TauCeti.radical_span_image_cyclotomic)).
- **Height one of the prime-chain index** — any two composable inclusions of vertices include an equality, so the index has no nondegenerate chains of length two ([`TauCeti.CyclotomicIndex.height_one`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/DescentIndex.html#TauCeti.CyclotomicIndex.height_one)).

### Notable definitions and infrastructure

- **Marked étale deformations.** An étale B-algebra together with a specified equivalence of its reduction with D. The marking is kept as data, so that every map and comparison above is stated over a fixed D through the reduced map.
- **The completed lift.** The I-adic completion of a lift, with its own marking ([`TauCeti.EtaleDeformation.completion`](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/Deformation/Completion.html#TauCeti.EtaleDeformation.completion)). Unlike the uncompleted lift it does not depend on choices, and the regular-principal derived theorem of §0.6 is stated about it.
- **The prime-chain index.** The singleton divisors of m together with the maximal p-power chains through them ([`TauCeti.CyclotomicIndex.vertices`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/DescentIndex.html#TauCeti.CyclotomicIndex.vertices)). Each consecutive prime step lies in exactly one vertex, so descent data can be given by objects and prime edges alone.

### Roadmap coverage

Layer 0 is partial. §§0.2–0.3 are done, and §§0.4–0.5 are done at the level of ordinary algebras. Among the §0.1 examples, the unit and split deformations are not in the recorded declarations, and only a localization marking for an element that is a unit modulo I is present. Also absent are the compatible quotient equivalences at every level n, the enhanced mapping-space form of §0.5, and the regular-principal derived universality of §0.6. Layer 3 is partial: §3.1, §3.3 and §3.4 are done, and §3.2 lacks only the subset-order and nerve API. The general finite descent theorem of §3.5 and the mapping-space formula of §3.6 are untouched. Layers 1, 2 and 4–7 are untouched: none of this roadmap's landed work concerns the category of pairs, Laurent or spherical completion, the finite relative stages, the relative ring theorems, the transported lines or the examples.

## The frontier

- **Regular principal derived universality (§0.6).** Show that the completed lift at a regular element f is static, f-regular and the unique derived f-complete E∞-lift up to contractible choice. This needs DerivedModuleAlgebra §§1.1–1.5 and the E1/E2/E5 enhanced suppliers.
- **The rest of Layer 0's ordinary API.** The unit and split example deformations, with the split swap as the test of the marking, and the equivalences W/IⁿW ≃ E/IⁿE at every level n.
- **The order and nerve of the prime-chain index (§3.2).** Show that the subset order on vertices has a quasicategory as its nerve. Then, with HabiroCohomologyFoundations §0.2, write the descent mapping space as an equalizer over prime edges (§3.6).
- **Finite descent for tensor-compatible localizations (§3.5).** The general monoidal reconstruction theorem under coherent overlap and conservativity hypotheses. It rests on the enhanced ∞-categorical suppliers (BordismFormalGroups §F6.5, EnhancedDerivedSheaves §§E0, E3, E5).
- **The category of pairs (Layer 1).** Perfectly covered Λ-rings with an étale algebra, which every later layer is functorial in. Its prerequisites are the Λ-ring and perfect-cover interfaces of QWittVectors.
