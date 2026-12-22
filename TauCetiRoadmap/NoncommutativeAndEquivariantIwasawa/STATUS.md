<!--tauceti-status:v1 {"roadmap":"NoncommutativeAndEquivariantIwasawa","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"ordered bases and analytic structure (0.7), Iwasawa series (0.8), F.1 noetherianity and Auslander, filtered gldim (0.5), 0.18 beyond Z_p, §§0.9–0.13a, 0.15–0.17, 0.19, F.2","state":"partial"},{"id":"Layer 1","remaining":"the right-module form of the criteria (1.5), S-torsion = finite generation (1.6), the Ore theorem (1.7) and §§1.8–1.15","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"c67cc889a8d3b144a51ff26eee8f18cf3a5fd4d6b50efc9898ea327db6afcc42","roadmap":"NoncommutativeAndEquivariantIwasawa","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: NoncommutativeAndEquivariantIwasawa

This file documents the status of the NoncommutativeAndEquivariantIwasawa roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is well under way. Uniform groups, ordered coordinates, the locality criterion, the radical formula and the diagonal twist are proved. Iwasawa series, noetherianity of Iwasawa algebras and the global-dimension and Auslander results have not begun. In Layer 1 the canonical submonoid, the central copy of `ℤ_p`, the generic-fibre regularity criterion and now the left membership criteria for `S` are proved. The right-module form of the criteria, the `S`-torsion theorem and the Ore theorem are still to come. Layers 2–7 are untouched.

### Named results

- **The uniformity criterion**: a topologically finitely generated pro-`p` group is uniform exactly when it is powerful and the successive indices of its lower `p`-series are constant, each then being `p^d` ([`isUniform_iff_isPowerful_and_relIndex_eq`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/ProP/Uniform.html#TauCeti.IsProP.isUniform_iff_isPowerful_and_relIndex_eq)).
- **The locality criterion for Iwasawa algebras**: over a local ring in which `p` is not a unit, the completed group algebra of a profinite group is local exactly when the group is pro-`p` ([`completedGroupAlgebra.isLocalRing_iff_isProP`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/CompletedGroupAlgebra/LocalRing.html#TauCeti.completedGroupAlgebra.isLocalRing_iff_isProP)).
- **The radical formula**: for an open normal pro-`p` subgroup `U`, the Jacobson radical of the completed group algebra is the preimage of the radical of `k[Γ/U]`, so these algebras are semilocal ([`jacobson_eq_comap_mapRingHom_comp_proj`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/CompletedGroupAlgebra/Jacobson.html#TauCeti.completedGroupAlgebra.jacobson_eq_comap_mapRingHom_comp_proj)).
- **Regularity in the generic fibre**: if an open central subgroup `P` of finite index has `R[[P]]` a domain, an element of `R[[Γ]]` is left regular iff right regular iff it becomes a unit in `Frac R[[P]] ⊗ R[[Γ]]` ([`isUnit_includeRight_iff_isLeftRegular`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/CompletedGroupAlgebra/Regular.html#TauCeti.completedGroupAlgebra.isUnit_includeRight_iff_isLeftRegular)).
- **The left membership criteria for the canonical Ore set** (CFKSV Lemma 2.1): for `J ≤ H` pro-`p`, open in `H` and normal in `G` with `G/H ≅ ℤ_p`, an element `f` lies in `S` exactly when right multiplication by `ψ_J(f)` on `k[[G/J]]` is injective ([`mem_canonicalSubmonoid_iff_isRightRegular`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/CompletedGroupAlgebra/CanonicalSubmonoid.html#TauCeti.completedGroupAlgebra.mem_canonicalSubmonoid_iff_isRightRegular)), and exactly when the cyclic quotient at level `J` is [finite](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/CompletedGroupAlgebra/CanonicalSubmonoid.html#TauCeti.completedGroupAlgebra.mem_canonicalSubmonoid_iff_finite_quotient).

### Notable definitions and infrastructure

- **Compact `p`-adic analytic groups** ([`IsCompactPAdicAnalytic`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/PAdicAnalytic.html#TauCeti.IsCompactPAdicAnalytic)) are modelled as profinite groups with an open normal uniform subgroup. They have a well-defined dimension, and this is the standing hypothesis of the Brumer and canonical Ore theorems.
- **The canonical submonoid** ([`completedGroupAlgebra.canonicalSubmonoid`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/CompletedGroupAlgebra/CanonicalSubmonoid.html#TauCeti.completedGroupAlgebra.canonicalSubmonoid)) is the set `S` of `f` for which `Λ(G)/Λ(G)f` is finitely generated over `Λ(H)`. It is the denominator set of the whole localization programme, and the criteria above now make it computable at finite level.
- **The topological Nakayama lemma over noncommutative rings** ([`Submodule.eq_top_of_dense_sup_smul_of_le_jacobson`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Module/Nakayama.html#Submodule.eq_top_of_dense_sup_smul_of_le_jacobson)) applies to compact linearly topologized modules, and it is the tool for passing from `Λ(J)` to its finite levels.

### Roadmap coverage

**Layer 0** is partial. §§0.1, 0.4, 0.6 (including [ordered coordinates](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/ProP/Uniform/OrderedCoordinates.html#TauCeti.IsUniform.padicPowProdHomeomorph)) and 0.14 are done. The following are partial:

- §0.2 lacks `analytic_exists_open_uniform`.
- §0.3 lacks the crossed-product form.
- §0.5 has the noetherian and domain lifting but not the global-dimension, grade and Auslander transfers.
- §0.7 has `p`-valuations but not ordered bases or analytic structure.
- §F.1 has only the general [grade](https://taucetiproject.org/docs/TauCeti/RingTheory/Grade.html#ModuleCat.grade).
- §0.18 is proved only for `ℤ_p`.

§§0.8–0.13a, 0.15–0.17, 0.19 and F.2 are untouched.

**Layer 1** is partial. §§1.1, 1.2 and 1.4 are done, and §1.3 is done in substance, though `V(G/J)` is never named. §1.5 has its finite-level right-handed equivalence and two-sided regularity, but not the statement through right modules over `Λ(H)`. §§1.6–1.15 are untouched.

**Layers 2–7** are untouched.

## The frontier

- **The right membership criteria (§1.5)**: the [right-handed finite-level criterion](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/CompletedGroupAlgebra/Regular.html#TauCeti.completedGroupAlgebra.isLeftRegular_iff_finite_quotient_span_op_quotient) and left–right symmetry of regularity are proved. What remains is to show that `f ∈ S` exactly when `Λ(G)/fΛ(G)` is finitely generated as a right `Λ(H)`-module, by running the Nakayama argument of §1.4 for right modules.
- **`S`-torsion and the Ore theorem (§§1.6–1.7)**: with the criteria in place, what remains is the noetherian stabilisation of §1.6 and lifting non-zero-divisors from `Ω(G/J)` to `Λ(G)`. §1.6 needs the noetherianity of `Λ(J)` from §F.1.
- **Noetherian Iwasawa algebras and the uniform `Ext` comparison (F.1)**: still missing are the noetherianity of `O[[G]]` and `k[[G]]`, the grade shift `j_O = j_k + 1` and the uniform Auslander condition.
- **Ordered bases and the analytic structure (§0.7)**: the graded Lie algebra, ordered bases and `IsCompactPAdicAnalytic.analyticStructure` remain. These also feed the Iwasawa series of §0.8.
- **Domains beyond `ℤ_p` (§0.18)**: `O[[ℤ_p]]` is a domain, but the torsion-free case `iwasawa_noZeroDivisors_of_torsionFree` remains, and its residual step rests on Ardakov–Brown.
