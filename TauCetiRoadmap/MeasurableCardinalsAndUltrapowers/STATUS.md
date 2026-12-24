<!--tauceti-status:v1 {"roadmap":"MeasurableCardinalsAndUltrapowers","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"measurable implies inaccessible; final segments in a measure; normal ultrafilters and Mahlo (§1.3); Rowbottom and Ramsey cardinals (§1.4)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"0217f6e102c6cadba7f87b023e6f4d732b761f202bbf5c42dcd530f2e29a62a2","roadmap":"MeasurableCardinalsAndUltrapowers","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: MeasurableCardinalsAndUltrapowers

This file documents the status of the MeasurableCardinalsAndUltrapowers roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Measurable cardinals are defined, and the theory of the completeness of an ultrafilter (§1.1) is finished, so every countably complete nonprincipal ultrafilter yields a measurable cardinal. Part of Layer 1 is still open: inaccessibility, normal ultrafilters, Mahlo cardinals and Rowbottom's theorem have not been proved. Layers 2 to 6 (the ultrapower of the universe, model ultrafilters, iterated ultrapowers, Kunen's inconsistency, and supercompactness) have not begun.

### Named results

- **Completeness gives a measurable cardinal.** The completeness of a countably complete nonprincipal ultrafilter is a measurable cardinal ([`Ultrafilter.isMeasurable_completeness`](https://taucetiproject.org/docs/TauCeti/SetTheory/Cardinal/Measurable/Basic.html#Ultrafilter.isMeasurable_completeness)). So any such ultrafilter yields a measurable cardinal no larger than its carrier ([`Ultrafilter.exists_isMeasurable_of_countableInterFilter`](https://taucetiproject.org/docs/TauCeti/SetTheory/Cardinal/Measurable/Basic.html#Ultrafilter.exists_isMeasurable_of_countableInterFilter)).
- **The least carrier is measurable.** The least cardinality of a type carrying a countably complete nonprincipal ultrafilter is itself measurable ([`Cardinal.isMeasurable_of_isLeast`](https://taucetiproject.org/docs/TauCeti/SetTheory/Cardinal/Measurable/Basic.html#Cardinal.isMeasurable_of_isLeast)).
- **Characterizations of measurability.** A cardinal is measurable exactly when it is the uncountable completeness of a nonprincipal ultrafilter on some type ([`Cardinal.isMeasurable_iff_exists_completeness`](https://taucetiproject.org/docs/TauCeti/SetTheory/Cardinal/Measurable/Basic.html#Cardinal.isMeasurable_iff_exists_completeness)). Equivalently, some carrier of that size has a nonprincipal κ-complete ultrafilter ([`Cardinal.isMeasurable_iff_exists_ultrafilter`](https://taucetiproject.org/docs/TauCeti/SetTheory/Cardinal/Measurable/Basic.html#Cardinal.isMeasurable_iff_exists_ultrafilter)).
- **Projection to a measure.** Every nonprincipal ultrafilter can be pushed forward to a nonprincipal ultrafilter on its completeness that is complete at that cardinal ([`Ultrafilter.exists_map_completeness`](https://taucetiproject.org/docs/TauCeti/SetTheory/Cardinal/Measurable/Completeness.html#Ultrafilter.exists_map_completeness)).

### Notable definitions and infrastructure

- **Measurable cardinal** ([`Cardinal.IsMeasurable`](https://taucetiproject.org/docs/TauCeti/SetTheory/Cardinal/Measurable/Basic.html#Cardinal.IsMeasurable)): an uncountable κ carrying a nonprincipal κ-complete ultrafilter on its initial ordinal. Every later layer is phrased in terms of this definition.
- **Completeness of an ultrafilter** ([`Ultrafilter.completeness`](https://taucetiproject.org/docs/TauCeti/SetTheory/Cardinal/Measurable/Completeness.html#Ultrafilter.completeness)): the least size of a family of members whose intersection falls outside the ultrafilter. The complete cardinals of a nonprincipal ultrafilter form exactly the closed initial segment below this value ([`Ultrafilter.cardinalInterFilter_iff_le_completeness`](https://taucetiproject.org/docs/TauCeti/SetTheory/Cardinal/Measurable/Completeness.html#Ultrafilter.cardinalInterFilter_iff_le_completeness)). This lets questions about κ-completeness be reduced to a single cardinal.
- **Completeness criteria.** These are the small-union and partition criteria, the fact that members of a κ-complete nonprincipal ultrafilter have size at least κ, preservation of completeness under pushforward, and a characterization of when a pushforward is principal ([`Ultrafilter.map_eq_pure_iff`](https://taucetiproject.org/docs/TauCeti/Order/Filter/Ultrafilter.html#Ultrafilter.map_eq_pure_iff)).

### Roadmap coverage

Layer 1 is partial. §1.1 is done. Of §1.2, the definition, both characterizations and the existence of a measurable cardinal from a countably complete ultrafilter are done. A search of the tree index found nothing proving that a measurable cardinal is inaccessible, or that a measure contains every final segment and every set with small complement. Nothing was found for §1.3 (normal ultrafilters, the `IsRegularCardinalOrder` instance on `κ.ord.ToType`, Mahlo cardinals) or for §1.4 (Rowbottom's theorem, Ramsey cardinals). Layers 2 to 6 are untouched: no ultrapower of `ZFSet`, model ultrafilter, iteration, ω-Jónsson function, Kunen theorem, or fine ultrafilter on `P_κ(A)` appears in the tree index. The TransitiveModelsAndAbsoluteness inputs that Layers 2 to 6 need (transitive collapse, critical points, direct limits) also do not appear under any name that the search found.

## The frontier

- **Measurable implies inaccessible.** This is the remaining headline of §1.2, together with the fact that a measure contains every final segment and every co-small set. It needs only §1.1 and Mathlib's regular and strong-limit cardinals.
- **Normal ultrafilters (§1.3).** The first step is the `IsRegularCardinalOrder` instance on `κ.ord.ToType`, which makes Mathlib's clubs and Fodor's lemma available. Then come normality, the regressive-function characterization, existence of a normal measure as a minimal pushforward, and "measurable implies Mahlo".
- **Rowbottom's theorem and Ramsey cardinals (§1.4).** This builds on §1.3 and on the homogeneous sets and partition relation from HanfNumbers.
- **The Erdős–Hajnal ω-Jónsson function (§5.1).** It is pure combinatorics with Mathlib-only prerequisites, so it can start now, in parallel with Layer 1.
- **The ultrapower of the universe (Layer 2).** §2.1 (Łoś's theorem and the well-foundedness criterion) can start from Mathlib's ultraproducts. The collapsed ultrapower of §2.2 onward is blocked on the transitive collapse and critical points of TransitiveModelsAndAbsoluteness.
