# Progress log: MeasurableCardinalsAndUltrapowers

An append-only record of what landed on the MeasurableCardinalsAndUltrapowers roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"5705dcbe266aeb7ea72aac1f28d14a9ea1803065","prs":[64239],"roadmap":"MeasurableCardinalsAndUltrapowers","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
## MeasurableCardinalsAndUltrapowers: 2026-12-21 to 2026-12-21 (`5705dcb` to `02914fb`)

The roadmap's first contribution defines measurable cardinals, [`Cardinal.IsMeasurable`](https://taucetiproject.org/docs/TauCeti/SetTheory/Cardinal/Measurable/Basic.html#Cardinal.IsMeasurable): an uncountable cardinal carrying a nonprincipal ultrafilter closed under intersections of fewer than κ sets. It also proves the basic existence result. The [completeness of a countably complete nonprincipal ultrafilter is measurable](https://taucetiproject.org/docs/TauCeti/SetTheory/Cardinal/Measurable/Basic.html#Ultrafilter.isMeasurable_completeness), so any such ultrafilter yields a measurable cardinal no larger than its carrier, and [the least such carrier size is itself measurable](https://taucetiproject.org/docs/TauCeti/SetTheory/Cardinal/Measurable/Basic.html#Cardinal.isMeasurable_of_isLeast) (TauCeti#64239).

Behind this is the theory of the [completeness](https://taucetiproject.org/docs/TauCeti/SetTheory/Cardinal/Measurable/Completeness.html#Ultrafilter.completeness) of an ultrafilter, the least size of a family of its members whose intersection falls outside it. The work proves that this least value is attained and sits between ℵ₀ and the size of the carrier. It also shows that a nonprincipal ultrafilter [projects to a measure on its completeness](https://taucetiproject.org/docs/TauCeti/SetTheory/Cardinal/Measurable/Completeness.html#Ultrafilter.exists_map_completeness). Along the way come the small-union and partition criteria for κ-completeness, the fact that members of a κ-complete nonprincipal ultrafilter have size at least κ, and a criterion for when a pushforward ultrafilter is principal. With these, §1.1 of the roadmap is complete. Measurability can also be witnessed on any carrier of the right size, or as the completeness of an ultrafilter on any type.

Still missing from §1.2 are the theorem that a measurable cardinal is inaccessible and the statement that a measure contains every final segment. Nothing has landed yet on normal ultrafilters, Rowbottom's theorem or the later layers.
