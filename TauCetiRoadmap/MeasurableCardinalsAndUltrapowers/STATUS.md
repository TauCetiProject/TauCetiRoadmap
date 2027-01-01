<!--tauceti-status:v1 {"roadmap":"MeasurableCardinalsAndUltrapowers","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c","ts":"2026-12-28T10:20:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"§§2.2–2.4: the collapsed ultrapower U.mk, M_U and j_U; the ultrapower by a measure; derived ultrafilters and the embedding characterization","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"0367fec0db48b62c537676049536dee22c0a8e948c488f3a4d667f317f615f18","roadmap":"MeasurableCardinalsAndUltrapowers","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c"}-->
# Status: MeasurableCardinalsAndUltrapowers

This file documents the status of the MeasurableCardinalsAndUltrapowers roadmap up until `aa5dd2c` (2026-12-28T10:20:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: measurable cardinals are inaccessible, carry normal ultrafilters, and are Mahlo and Ramsey. Layer 2 is partial. The uncollapsed ultrapower of the universe and its well-foundedness criterion (§2.1) are proved, but the collapsed ultrapower and everything after it are not. Layers 3 to 6 have not begun.

### Named results

- **A measurable cardinal is inaccessible** ([`Cardinal.IsMeasurable.isInaccessible`](https://taucetiproject.org/docs/TauCeti/SetTheory/Cardinal/Measurable/Basic.html#Cardinal.IsMeasurable.isInaccessible)) — regularity and the strong-limit property, from the fact that a measure contains every set with fewer than κ points missing.
- **Existence of normal ultrafilters** ([`Cardinal.isMeasurable_iff_exists_isNormal`](https://taucetiproject.org/docs/TauCeti/SetTheory/Cardinal/Measurable/Normal.html#Cardinal.isMeasurable_iff_exists_isNormal)) — a cardinal is measurable exactly when it carries an ultrafilter that is closed under diagonal intersections and contains every final segment.
- **A measurable cardinal is Mahlo** ([`Cardinal.IsMeasurable.isMahlo`](https://taucetiproject.org/docs/TauCeti/SetTheory/Cardinal/Measurable/Mahlo.html#Cardinal.IsMeasurable.isMahlo)) — a normal ultrafilter contains every club and the set of inaccessibles below κ, so that set is stationary.
- **Rowbottom's theorem** ([`Ultrafilter.IsNormal.exists_mem_forall_isHomogeneousOn`](https://taucetiproject.org/docs/TauCeti/SetTheory/Cardinal/Measurable/Rowbottom.html#Ultrafilter.IsNormal.exists_mem_forall_isHomogeneousOn)) — for a normal ultrafilter on κ, any sequence of colourings of increasing finite tuples by fewer than κ colours has a common homogeneous set in the ultrafilter. So [a measurable cardinal is Ramsey](https://taucetiproject.org/docs/TauCeti/SetTheory/Cardinal/Measurable/Rowbottom.html#Cardinal.IsMeasurable.isRamsey).
- **Well-foundedness of the ultrapower of the universe** ([`Ultrafilter.wellFounded_ultrapowerMem_iff`](https://taucetiproject.org/docs/TauCeti/SetTheory/ZFC/Ultrapower/Basic.html#Ultrafilter.wellFounded_ultrapowerMem_iff)) — membership in the ultrapower is well-founded exactly when the ultrafilter is countably complete.

### Notable definitions and infrastructure

- **Completeness of an ultrafilter** ([`Ultrafilter.completeness`](https://taucetiproject.org/docs/TauCeti/SetTheory/Cardinal/Measurable/Completeness.html#Ultrafilter.completeness)): the least size of a family of members whose intersection falls outside the ultrafilter. It reduces κ-completeness to a single cardinal, and it shows that [the completeness of a countably complete nonprincipal ultrafilter is measurable](https://taucetiproject.org/docs/TauCeti/SetTheory/Cardinal/Measurable/Basic.html#Ultrafilter.isMeasurable_completeness).
- **Normal ultrafilters** ([`Ultrafilter.IsNormal`](https://taucetiproject.org/docs/TauCeti/SetTheory/Cardinal/Measurable/Normal.html#Ultrafilter.IsNormal)): stated on an arbitrary preorder, with the regressive-function characterization. This is the form that the ultrapower by a measure (§2.3) and derived ultrafilters (§2.4) will use.
- **The ultrapower of the universe** ([`Ultrafilter.ultrapowerMem`](https://taucetiproject.org/docs/TauCeti/SetTheory/ZFC/Ultrapower/Basic.html#Ultrafilter.ultrapowerMem)): membership on Mathlib's ultraproduct of `ZFSet`, shown to be [a model of ZFC](https://taucetiproject.org/docs/TauCeti/SetTheory/ZFC/Ultrapower/Basic.html#Ultrafilter.model_zfc_ultrapower) into which the diagonal embedding is elementary, with extensional and set-like membership. These are exactly the hypotheses a transitive collapse needs.

### Roadmap coverage

**Layer 1 is done.** Every item of §§1.1–1.4 is in the tree index, including the Checks: no countable order carries a normal ultrafilter, and the successor pushforward of a normal ultrafilter is not normal. The search also found the Ramsey-cardinal facts (uncountable, inaccessible, and independent of the linear order) and the partition relation κ → (κ)ⁿ_μ for every n and every μ < κ. One caveat: §1.3 asks for an `IsRegularCardinalOrder` instance on `κ.ord.ToType`. No such instance appears in the index, although the club and stationarity results it was meant to enable are proved. **Layer 2 is partial.** §2.1 is done. Nothing in the index realises the collapsed ultrapower `U.mk`, `M_U` or `j_U` of §2.2, the critical-point and closure facts of §2.3, or derived ultrafilters and the factor embedding of §2.4. **Layers 3 to 6 are untouched.** Searches for model ultrafilters, measured models, iterations, ω-Jónsson functions, Kunen's theorem and fine ultrafilters on `P_κ(A)` found nothing.

## The frontier

- **The collapsed ultrapower (§2.2).** Define `U.mk`, `M_U` and `j_U`, then prove the collapsed form of Łoś's theorem and that `M_U` is an inner model. A Mostowski collapse for structures in the language of set theory is now in the index ([`WellFounded.collapseEquiv`](https://taucetiproject.org/docs/TauCeti/ModelTheory/SetTheory/Class/Collapse.html#WellFounded.collapseEquiv)), and §2.1 supplies its hypotheses. Whether it is the exact form that TransitiveModelsAndAbsoluteness §4.1 promises has not been checked here.
- **The ultrapower by a measure and derived ultrafilters (§§2.3–2.4).** This covers the critical point κ, closure under κ-sequences, `U ∉ M_U`, the size of `j_U κ`, and the characterization of measurability by embeddings. Besides §2.2, it needs the critical points and critical sequences of TransitiveModelsAndAbsoluteness §§5.2–5.4, which a search of the index did not find.
- **Fine and normal ultrafilters on `P_κ(A)` (§6.1).** This needs only §§1.1–1.3, so it can start now. The embedding characterizations of §§6.2–6.3 wait on Layer 2.
- **The Erdős–Hajnal ω-Jónsson function (§5.1).** This is pure combinatorics with only Mathlib prerequisites, and it is the first half of Kunen's inconsistency. It is still not begun.
- **Model ultrafilters (§3.1).** Ultrapowers of a transitive model by an ultrafilter outside it. This waits on §§2.2–2.3 and on the TransitiveModelsAndAbsoluteness inputs.
