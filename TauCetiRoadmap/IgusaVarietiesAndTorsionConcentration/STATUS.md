<!--tauceti-status:v1 {"roadmap":"IgusaVarietiesAndTorsionConcentration","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"B(G) and Newton/Kottwitz maps for general G, the scheme-theoretic datum and X_K, Hecke algebras (0.4 on), p-divisible groups, RZ spaces, central leaves","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"426735365deb602c63809d444697e3ad7f1074c05403bd9db1f336adfbce023c","roadmap":"IgusaVarietiesAndTorsionConcentration","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: IgusaVarietiesAndTorsionConcentration

This file documents the status of the IgusaVarietiesAndTorsionConcentration roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has started only at the base of Layer 0. The `GL_n` combinatorics of Newton vectors, dominance and `⟨2ρ, ·⟩` from 0.2 is in place, and so is the matrix description of the unitary similitude group from 0.3. The rest of Layer 0 and all of Layers 1–7 have not begun: that covers Hecke algebras, `p`-divisible groups, central leaves, Igusa varieties, compactifications, period fibres, semiperversity and the vanishing theorems.

### Named results

- **Finiteness of the admissible set**: for every integral cocharacter `μ` of `GL_n`, only finitely many Newton vectors are dominated by `μ`, because their slopes lie between the extreme coordinates of `μ` and in `(1/n!)ℤ` ([`finite_admissibleNewtonVectors`](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/NewtonVector.html#TauCeti.finite_admissibleNewtonVectors)).
- **Strict monotonicity of `⟨2ρ, ·⟩`**: if `a` is dominated by `g` and `a ≠ g`, then `⟨2ρ, a⟩ < ⟨2ρ, g⟩`. This pairing gives the leaf dimension `d_b` ([`Dominates.twoRhoPairing_lt`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/BigOperators/Dominance.html#TauCeti.Dominates.twoRhoPairing_lt)).
- **The ordinary class maximizes the dimension**: in a product of general linear groups, a family of admissible Newton vectors attains the total `⟨2ρ, ·⟩` of its cocharacters only when it is the ordinary class. This is the coordinate form of "`d_b = d` exactly for the ordinary class" ([`sum_twoRhoPairing_eq_sum_twoRhoPairing_intCast_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/NewtonVector.html#TauCeti.sum_twoRhoPairing_eq_sum_twoRhoPairing_intCast_iff)).
- **The admissible set `B(GL₂, (1, 0))`**: it consists of exactly the ordinary vector `(1, 0)` and the basic vector `(1/2, 1/2)` ([`admissibleNewtonVectors_one_zero`](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/NewtonVector.html#TauCeti.admissibleNewtonVectors_one_zero)).
- **Trace-form detection of similitudes**: over a finite separable extension `F/K`, a pair `(g, c)` is a similitude of the `σ`-sesquilinear form exactly when it scales the `K`-valued trace form by `c`. This connects the skew-hermitian and alternating descriptions of the unitary group ([`mem_similitudeGroupOf_iff_sesqTraceForm`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/UnitaryGroup/Similitude.html#Matrix.mem_similitudeGroupOf_iff_sesqTraceForm)).

### Notable definitions and infrastructure

- **Newton vectors and admissible sets**: [`IsNewtonVector`](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/NewtonVector.html#TauCeti.IsNewtonVector) and [`admissibleNewtonVectors`](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/NewtonVector.html#TauCeti.admissibleNewtonVectors) are the `GL_n` model of `B(G, μ)`, with admissibility expressed as dominance by the integral cocharacter.
- **The pairing with `2ρ`**: [`twoRhoPairing`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/BigOperators/Dominance.html#TauCeti.twoRhoPairing) is `∑_{i<j} (νᵢ − νⱼ)`, written in terms of prefix sums. That form is what lets dominance control it, and the dimension formula `d_b = ⟨2ρ, ν_b⟩` will rest on it.
- **Matrix similitude groups**: [`similitudeGroupOf`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/UnitaryGroup/Similitude.html#Matrix.similitudeGroupOf) is the group of pairs `(g, c)` with `σ(g)ᵀ Q g = c Q`. It comes with its multiplier, whose kernel is the unitary group of `Q`. For the antidiagonal skew-hermitian `Q`, the trace form is alternating in every characteristic and multipliers are `σ`-invariant. These are the points of the global datum.

### Roadmap coverage

Layer 0 is partial. The `GL_n` part of 0.2 is done: dominance, admissible sets, their finiteness, monotonicity of `⟨2ρ, ·⟩` and the rank-two check. The matrix-points part of 0.3 is done. Still open in Layer 0 are the `B(G)` aliases of 0.1, the general Newton and Kottwitz maps of 0.2, 0.2a, the scheme-theoretic datum of 0.3, and everything from 0.4 onward: Hecke algebras, `p`-divisible groups with `G`-structure, the integral model, Rapoport–Zink spaces and central leaves. Layers 1–7 are untouched.

## The frontier

- **Finish 0.3**: build the group scheme `G` over `ℤ` from a self-dual `O_F`-lattice and `G⁰ = ker c`, and identify the matrix similitude group with its `ℚ`-points. Then construct the double quotient `X_K` and its real dimension `2d`.
- **Unitary `B(G, μ⁻¹)` at a split prime**: identify it with tuples of Newton vectors and transport the ordinary-class result to `d_b = d`. This needs the Newton and Kottwitz maps from PadicHodgeTheory §5.5 and EndoscopicTransferAndUnitaryTraceComparison §7.4, together with the split decomposition of `G_{ℚ_p}`.
- **0.1 aliases**: connect Newton vectors to isocrystals over `𝔽̄_p` through Dieudonné–Manin, which is supplied by FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.2.
- **0.4 Hecke algebras**: define the full, operator and unitary spherical Hecke algebras, prove that restriction is an isomorphism from the operator algebra, and give the Laurent description of the full algebra. This is independent of the work above.
- **The geometric half of Layer 0** (0.8–0.33): `p`-divisible groups with `G`-structure, the integral model `S_K`, Rapoport–Zink spaces and central leaves. Layer 1 is gated on this.
