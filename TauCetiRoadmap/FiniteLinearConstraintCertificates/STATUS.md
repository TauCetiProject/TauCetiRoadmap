<!--tauceti-status:v1 {"roadmap":"FiniteLinearConstraintCertificates","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239","ts":"2026-12-21T15:16:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"reindexing invariance under row/coordinate equivalences and a dedicated infeasibility-witness validator","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the §3.1 bounded-domain residual estimate, the §3.3 sup-norm-to-sum transport, and the recession-versus-upper-witness contradiction","state":"partial"},{"id":"Layer 4","state":"done"}],"readme_sha":"1f29c9daafc7724b5e11ebf238ada14f1690734f65a7aafe18b6777a2fbca45b","roadmap":"FiniteLinearConstraintCertificates","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239"}-->
# Status: FiniteLinearConstraintCertificates

This file documents the status of the FiniteLinearConstraintCertificates roadmap up until `08f33bc` (2026-12-21T15:16:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The summit is proved. Actual objects with integer keys land in an exact, finitely enumerated candidate set, and an orbit cover then gives each one a representative. The exact witness layer and the finite-box layer are essentially complete. Layer 3 (residual-safe outer inequalities) is only partly stated: its affine-row and recession pieces exist, but the bounded-domain residual estimate and the sup-norm transport do not.

### Named results

- **Actual-key candidate inclusion** — take admissible objects whose integer keys satisfy the rational outer system and a necessary predicate Q, with complete coordinate witnesses. Then every key lies in the exact filtered integer box ([`key_mem_checkedCandidates`](https://taucetiproject.org/docs/TauCeti/Geometry/Convex/Cone/FiniteLinearConstraintCertificates.html#TauCeti.FiniteLinearConstraintCertificates.key_mem_checkedCandidates)). This is the roadmap's §4.6 target.
- **Orbit coverage of actual keys** — a finite orbit cover of the checked candidates gives every admissible key a representative, with no stability hypothesis needed ([`exists_smul_eq_key_of_cover`](https://taucetiproject.org/docs/TauCeti/Geometry/Convex/Cone/FiniteLinearConstraintCertificates.html#TauCeti.FiniteLinearConstraintCertificates.exists_smul_eq_key_of_cover)).
- **The outward affine row** — suppose a complex quantity has nonnegative real part and lies within `δ + Σ e·key` of a rational affine form in an integer key. Then the key satisfies `−(q+e)·key ≤ v+δ`, with no prior box assumed ([`sum_neg_mul_le_of_re_nonneg_of_norm_sub_le`](https://taucetiproject.org/docs/TauCeti/Geometry/Convex/Cone/FiniteLinearConstraintCertificates.html#TauCeti.FiniteLinearConstraintCertificates.sum_neg_mul_le_of_re_nonneg_of_norm_sub_le)).
- **Exhaustive enumeration under complete bounds** — with certified endpoints for every coordinate, the filtered integer box contains exactly the integer solutions satisfying Q ([`mem_checkedCandidates_iff_of_completeBounds`](https://taucetiproject.org/docs/TauCeti/Geometry/Convex/Cone/FiniteLinearConstraintCertificates.html#TauCeti.FiniteLinearConstraintCertificates.mem_checkedCandidates_iff_of_completeBounds)).
- **Orbit classification from verified lifts** — no-loss, cover, stability, equivariance, restricted injectivity and verified lifts together give the equivalence "target iff translate of a lifted representative" ([`target_iff_orbit_of_verified_lift`](https://taucetiproject.org/docs/TauCeti/Geometry/Convex/Cone/FiniteLinearConstraintCertificates.html#TauCeti.FiniteLinearConstraintCertificates.target_iff_orbit_of_verified_lift)). It is a conditional composition: every provider is a hypothesis.

### Notable definitions and infrastructure

- **Checked upper witnesses** — an exact Boolean check of nonnegative inequality multipliers, sign-free equality multipliers, and the coefficient identity. Its acceptance implies the bound on every feasible point, by way of the existing Farkas soundness theorem ([`checkUpper_sound`](https://taucetiproject.org/docs/TauCeti/Geometry/Convex/Cone/FiniteLinearConstraintCertificates.html#TauCeti.FiniteLinearConstraintCertificates.checkUpper_sound)).
- **Complete bounds** — a decidable family of upper and lower witnesses with integer endpoints for every coordinate. It is the certificate that turns the outer system into a finite box ([`CompleteBounds`](https://taucetiproject.org/docs/TauCeti/Geometry/Convex/Cone/FiniteLinearConstraintCertificates.html#TauCeti.FiniteLinearConstraintCertificates.CompleteBounds)).
- **The checked candidate set** — the integer product interval filtered by exact rational feasibility and Q ([`checkedCandidates`](https://taucetiproject.org/docs/TauCeti/Geometry/Convex/Cone/FiniteLinearConstraintCertificates.html#TauCeti.FiniteLinearConstraintCertificates.checkedCandidates)). It comes with stability under permutation subgroups, both for certified boxes and for uncertified ones.

### Roadmap coverage

Layer 2 (coordinate bounds, exhaustive enumeration, permutation-orbit coverage and stability) and Layer 4 (outer inclusion, candidate inclusion, orbit cover, the conditional orbit classification) are done. Layer 1 is partial. Exact feasibility and upper-witness validators are proved equivalent to their propositions and sound, but the README's reindexing invariance under row and coordinate equivalences is not stated, and neither is a dedicated infeasibility-witness check. Layer 3 is partial. Complete bounds for the relaxed system come through Layer 2's certificate, and the feasible-ray unboundedness theorem ([`recession_ray_unbounded`](https://taucetiproject.org/docs/TauCeti/Geometry/Convex/Cone/FiniteLinearConstraintCertificates.html#TauCeti.FiniteLinearConstraintCertificates.recession_ray_unbounded)) and the integer-key affine row are present. The §3.1 bounded-domain residual estimate, the §3.3 sup-norm-to-sum transport and the recession-versus-upper-witness contradiction were not found in the tree.

## The frontier

- **Recession ray versus upper witness** — prove that a valid finite upper witness for a coordinate and a positive recession direction for that coordinate cannot coexist. The README's route is the coefficient identity applied to the direction, giving `d_t ≤ 0`.
- **Bounded-domain residual estimate (§3.1)** — on a domain with rational coordinate bounds, coefficient errors `ε_j` and `δ` give the outward inequality `q·x ≤ v + δ + Σ ε_j·max(|L_j|,|U_j|)`. This is a finite triangle-inequality estimate with no prerequisite.
- **Sup-norm-to-sum transport (§3.3)** — prove `‖p‖∞ ≤ Σ p_k` for nonnegative p, so that error budgets stated with a sup norm feed the affine row.
- **Infeasibility-witness validator** — a Boolean check for zero combined coefficients with negative value, plus its soundness `P = ∅`, consuming the existing Farkas infeasibility theorem.
- **Reindexing invariance** — show that feasibility and witness predicates are invariant under explicit equivalences of the row and coordinate types.
