<!--tauceti-status:v1 {"roadmap":"NoncommutativeAndEquivariantIwasawa","to_sha":"26520af7be1ec35e02113003d384b1b82e7e73b9","ts":"2026-12-16T17:34:19+11:00"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"ordered bases and analytic structure (0.7), Iwasawa series (0.8), F.1 noetherianity and Auslander, filtered gldim (0.5), 0.18 beyond Z_p, §§0.9–0.13a, 0.15–0.17, 0.19, F.2","state":"partial"},{"id":"Layer 1","remaining":"the membership criteria (1.4–1.5), torsion = finite generation (1.6), the Ore theorem (1.7) and all localization sections","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"3614926641c26a686969d67aa7b95baa4743ee2583e30bb50a7b43ce83077feb","roadmap":"NoncommutativeAndEquivariantIwasawa","to_sha":"26520af7be1ec35e02113003d384b1b82e7e73b9"}-->
# Status: NoncommutativeAndEquivariantIwasawa

This file documents the status of the NoncommutativeAndEquivariantIwasawa roadmap up until `26520af` (2026-12-16T17:34:19+11:00). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is well under way. Uniform groups, ordered coordinates, the locality criterion, the radical formula and the diagonal twist are proved, and `p`-valuations and the `Ext`-grade have their foundations. Iwasawa series, noetherianity of Iwasawa algebras and the global-dimension and Auslander results have not begun. Layer 1 has the canonical submonoid, the central copy of `ℤ_p` and now the generic-fibre regularity criterion behind `V(G/J)`. The membership criteria and the Ore theorem are still to come. Layers 2–7 are untouched.

### Named results

- **The uniformity criterion** — a topologically finitely generated pro-`p` group is uniform exactly when it is powerful and the successive indices of its lower `p`-series are constant, each then being `p^d` ([`isUniform_iff_isPowerful_and_relIndex_eq`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/ProP/Uniform.html#TauCeti.IsProP.isUniform_iff_isPowerful_and_relIndex_eq)).
- **Ordered coordinates of a uniform group** — `x ↦ u₁^{x₁}⋯u_d^{x_d}` is a homeomorphism `ℤ_p^d → G` carrying `p^n ℤ_p^d` onto `G^{p^n}` ([`IsUniform.padicPowProdHomeomorph`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/ProP/Uniform/OrderedCoordinates.html#TauCeti.IsUniform.padicPowProdHomeomorph)).
- **The locality criterion for Iwasawa algebras** — over a local ring in which `p` is not a unit, the completed group algebra of a profinite group is local exactly when the group is pro-`p` ([`completedGroupAlgebra.isLocalRing_iff_isProP`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/CompletedGroupAlgebra/LocalRing.html#TauCeti.completedGroupAlgebra.isLocalRing_iff_isProP)).
- **The radical formula** — for an open normal pro-`p` subgroup `U`, the Jacobson radical of the completed group algebra is the preimage of the radical of `k[Γ/U]`, which makes these algebras [semilocal](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/CompletedGroupAlgebra/Jacobson.html#TauCeti.completedGroupAlgebra.isSemilocalRing) ([`jacobson_eq_comap_mapRingHom_comp_proj`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/CompletedGroupAlgebra/Jacobson.html#TauCeti.completedGroupAlgebra.jacobson_eq_comap_mapRingHom_comp_proj)).
- **Regularity in the generic fibre** — suppose an open central subgroup `P` of finite index has `R[[P]]` a domain. Then an element of `R[[Γ]]` is left regular iff right regular iff it becomes a unit in `Frac R[[P]] ⊗ R[[Γ]]` ([`isUnit_includeRight_iff_isLeftRegular`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/CompletedGroupAlgebra/Regular.html#TauCeti.completedGroupAlgebra.isUnit_includeRight_iff_isLeftRegular)). In particular regularity is two-sided in [`O[[G/J]]`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/CompletedGroupAlgebra/Regular.html#TauCeti.completedGroupAlgebra.isLeftRegular_iff_isRightRegular_quotient).

### Notable definitions and infrastructure

- **Compact `p`-adic analytic groups** ([`IsCompactPAdicAnalytic`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/PAdicAnalytic.html#TauCeti.IsCompactPAdicAnalytic)) are modelled as profinite groups with an open normal uniform subgroup, and they have a well-defined dimension. This is the standing hypothesis of the Brumer and canonical Ore theorems.
- **The canonical submonoid** ([`completedGroupAlgebra.canonicalSubmonoid`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/CompletedGroupAlgebra/CanonicalSubmonoid.html#TauCeti.completedGroupAlgebra.canonicalSubmonoid)) is the set `S` of `f` for which `Λ(G)/Λ(G)f` is finitely generated over `Λ(H)`. It does not change when `H` is shrunk to an open subgroup, and it is the denominator set of the whole localization programme.
- **The diagonal twist** ([`DiagonalTwist`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/CompletedGroupAlgebra/DiagonalTwist.html#TauCeti.completedGroupAlgebra.DiagonalTwist)) twists a module over `R[[Γ]]` by a continuous matrix representation. It is exact and sends free modules to free modules, and twisted Euler characteristics and Artin evaluation will be built on it.

### Roadmap coverage

**Layer 0** is partial:

- **Done:** §§0.1, 0.4 and 0.6, with §0.14 done in substance.
- **§0.2:** lacks `analytic_exists_open_uniform`.
- **§0.3:** has coset bases and the finite free coefficient extension, but no crossed-product form.
- **§0.5:** has the noetherian and domain lifting from the associated graded ring. It lacks the global-dimension, grade and Auslander transfers.
- **§0.7:** has the generic and the uniform [`p`-valuation](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/PValuation.html#TauCeti.PValuation), but not the graded Lie algebra, ordered bases or analytic structure.
- **§F.1:** has only the general [grade](https://taucetiproject.org/docs/TauCeti/RingTheory/Grade.html#ModuleCat.grade).
- **§0.18:** only the case `H = ℤ_p` is proved.
- **Untouched:** §§0.8–0.13a, 0.15–0.17, 0.19 and F.2.

**Layer 1** is partial:

- **Done:** §§1.1 and 1.2.
- **§1.3:** done in substance through the generic-fibre criterion, though `V(G/J)` is never named.
- **Untouched:** §§1.4–1.15.

**Layers 2–7** are untouched.

## The frontier

- **The membership criteria (§§1.4–1.5)** — the unit criterion in the generic fibre and the two-sided regularity in `O[[G/J]]` are in place. What remains is to show that `f ∈ S` exactly when `Ω(G/J)/Ω(G/J)ψ_J(f)` is finite, and exactly when multiplication by `ψ_J(f)` is injective. A general [topological Nakayama lemma](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Module/Nakayama.html#Module.Finite.of_quotient_smul_top) is available for the passage from `Λ(J)` to its finite levels.
- **`S`-torsion and the Ore theorem (§§1.6–1.7)** — these follow the criteria. §1.6 also needs the noetherianity of `Λ(J)` from §F.1.
- **Noetherian Iwasawa algebras and the uniform `Ext` comparison (F.1)** — the filtered lifting and the general grade are proved. What remains is noetherianity of `O[[G]]` and `k[[G]]`, the grade shift `j_O = j_k + 1` and the uniform Auslander condition.
- **Ordered bases and the analytic structure (§0.7)** — the uniform group's saturated valuation is proved. What remains is the graded Lie algebra, ordered bases for complete finite-rank groups and `IsCompactPAdicAnalytic.analyticStructure`. These also feed the Iwasawa series of §0.8.
- **Domains beyond `ℤ_p` (§0.18)** — `O[[ℤ_p]]` is a domain. The torsion-free case `iwasawa_noZeroDivisors_of_torsionFree` remains, and its residual step rests on Ardakov–Brown.
