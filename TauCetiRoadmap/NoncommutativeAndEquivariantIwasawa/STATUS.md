<!--tauceti-status:v1 {"roadmap":"NoncommutativeAndEquivariantIwasawa","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"analytic_exists_open_uniform (0.2), filtered gldim and grade (0.5), ordered bases (0.7), F.1 noetherianity, 0.18 beyond Z_p, §§0.8–0.13a, 0.15–0.17, 0.19, F.2","state":"partial"},{"id":"Layer 1","remaining":"S-torsion = finite generation over Λ(H) (1.6), the Ore theorem (1.7) and §§1.8–1.15","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"c67cc889a8d3b144a51ff26eee8f18cf3a5fd4d6b50efc9898ea327db6afcc42","roadmap":"NoncommutativeAndEquivariantIwasawa","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: NoncommutativeAndEquivariantIwasawa

This file documents the status of the NoncommutativeAndEquivariantIwasawa roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is well under way. Uniform groups, ordered coordinates, the locality criterion, the radical formula, the crossed-product form of completed group algebras and the diagonal twist are all proved. Iwasawa series, noetherianity of Iwasawa algebras and the global-dimension and Auslander results have not begun. In Layer 1 the canonical set `S` is now described from both sides, but the `S`-torsion theorem and the Ore theorem are still to come. Layers 2–7 are untouched.

### Named results

- **The uniformity criterion** — a topologically finitely generated pro-`p` group is uniform exactly when it is powerful and the successive indices of its lower `p`-series are constant, each then being `p^d` ([`isUniform_iff_isPowerful_and_relIndex_eq`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/ProP/Uniform.html#TauCeti.IsProP.isUniform_iff_isPowerful_and_relIndex_eq)).
- **The locality criterion for Iwasawa algebras** — over a local ring in which `p` is not a unit, the completed group algebra of a profinite group is local exactly when the group is pro-`p` ([`completedGroupAlgebra.isLocalRing_iff_isProP`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/CompletedGroupAlgebra/LocalRing.html#TauCeti.completedGroupAlgebra.isLocalRing_iff_isProP)).
- **The radical formula** — for an open normal pro-`p` subgroup `U`, the Jacobson radical of the completed group algebra is the preimage of the radical of `k[Γ/U]`, so these algebras are semilocal ([`jacobson_eq_comap_mapRingHom_comp_proj`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/CompletedGroupAlgebra/Jacobson.html#TauCeti.completedGroupAlgebra.jacobson_eq_comap_mapRingHom_comp_proj)).
- **The membership criteria for the canonical Ore set** (CFKSV Lemma 2.1) — for `J ≤ H` pro-`p`, open in `H` and normal in `G` with `G/H ≅ ℤ_p`, an element `f` lies in `S` exactly when right multiplication by `ψ_J(f)` on `k[[G/J]]` is injective ([`mem_canonicalSubmonoid_iff_isRightRegular`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/CompletedGroupAlgebra/CanonicalSubmonoid.html#TauCeti.completedGroupAlgebra.mem_canonicalSubmonoid_iff_isRightRegular)), and exactly when the cyclic quotient at level `J` is finite.
- **Two-sidedness of the canonical Ore set** (CFKSV Lemma 2.2) — in the same setting, `S` is the same set whether it is defined by left or by right cyclic quotients being finitely generated over `Λ(H)` ([`rightCanonicalSubmonoid_eq_canonicalSubmonoid`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/CompletedGroupAlgebra/CanonicalSubmonoid.html#TauCeti.completedGroupAlgebra.rightCanonicalSubmonoid_eq_canonicalSubmonoid)).

### Notable definitions and infrastructure

- **Compact `p`-adic analytic groups** ([`IsCompactPAdicAnalytic`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/PAdicAnalytic.html#TauCeti.IsCompactPAdicAnalytic)) are modelled as profinite groups with an open normal uniform subgroup. They have a well-defined dimension, and this is the standing hypothesis of the Brumer and canonical Ore theorems.
- **The canonical submonoid** ([`completedGroupAlgebra.canonicalSubmonoid`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/CompletedGroupAlgebra/CanonicalSubmonoid.html#TauCeti.completedGroupAlgebra.canonicalSubmonoid)) is the set `S` of `f` for which `Λ(G)/Λ(G)f` is finitely generated over `Λ(H)`. It is the denominator set of the whole localization programme. The [antipode](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/CompletedGroupAlgebra/Antipode.html#TauCeti.completedGroupAlgebra.antipode) `γ ↦ γ⁻¹` carries its left description to its right one.
- **Strict generators for filtered modules** ([`AlgFiltration.exists_strict_generators`](https://taucetiproject.org/docs/TauCeti/RingTheory/FilteredAlgebra/AssociatedGraded/ShiftedFree.html#TauCeti.AlgFiltration.exists_strict_generators)): over a complete separated filtered ring with left noetherian graded ring, a submodule of a finite shifted free module has finitely many strict generators. Together with the [lifting of projectivity from the graded presentation](https://taucetiproject.org/docs/TauCeti/RingTheory/FilteredAlgebra/AssociatedGraded/ShiftedFree.html#TauCeti.AlgFiltration.projective_quotient_of_projective_quotient_initialSubmodule), this is the input to the filtered global-dimension bound of §0.5.

### Roadmap coverage

**Layer 0** is partial. §§0.1, 0.3 (now with the [crossed-product form](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Profinite/CompletedGroupAlgebra/CrossedProduct.html#TauCeti.completedGroupAlgebra.crossedProductEquiv)), 0.4, 0.6 and 0.14 are done. The following are partial:

- §0.2 has the group model and its closure properties, but not `analytic_exists_open_uniform`.
- §0.5 has noetherian and domain lifting, strict generators and projectivity lifting. The global-dimension bound itself and the grade and Auslander transfers are missing.
- §0.7 has `p`-valuations but not ordered bases or analytic structure.
- §F.1 has the general [grade](https://taucetiproject.org/docs/TauCeti/RingTheory/Grade.html#ModuleCat.grade) and the grade of `R/Rx`, but no Iwasawa-specific statement.
- §0.18 is proved only for `ℤ_p`.

§§0.8–0.13a, 0.15–0.17, 0.19 and F.2 are untouched.

**Layer 1** is partial. §§1.1–1.5 are done in substance. §1.3's algebra `V(G/J)` is never named, and §1.5's criterion through left multiplication by `ψ_J(f)` is not stated as its own theorem. §§1.6–1.15 are untouched.

**Layers 2–7** are untouched.

## The frontier

- **`S`-torsion equals finite generation over `Λ(H)` (§1.6)**: the criteria on both sides are in place. What remains is the noetherian stabilisation argument, which needs `Λ(J)` noetherian from §F.1, followed by the §1.4 criterion.
- **The canonical Ore set theorem (§1.7)**: needs §1.6, plus lifting non-zero-divisors from `Ω(G/J)` to `Λ(G)` and the Mathlib `OreSet` packaging on both sides.
- **Noetherian Iwasawa algebras and the uniform `Ext` comparison (F.1)**: still missing are the noetherianity of `O[[G]]` and `k[[G]]`, the grade shift `j_O = j_k + 1` and the uniform Auslander condition.
- **The filtered global-dimension bound (§0.5)**: strict generators and projectivity lifting are proved. What remains is to assemble the strict filtered free resolution into `gl.dim R ≤ n`, and then the grade comparison `j_R(M) ≥ j_{gr R}(gr M)`.
- **Ordered bases and the analytic structure (§0.7)**: the graded Lie algebra, ordered bases and `IsCompactPAdicAnalytic.analyticStructure` remain. They also feed the Iwasawa series of §0.8, and the converse direction of §0.2.
