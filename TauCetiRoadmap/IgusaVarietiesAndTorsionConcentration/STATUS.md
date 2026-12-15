<!--tauceti-status:v1 {"roadmap":"IgusaVarietiesAndTorsionConcentration","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696","ts":"2026-12-13T16:46:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"B(G) and Kottwitz maps for general G, Dieudonné–Manin classification, group scheme and X_K, Hecke algebras (0.4 on), p-divisible groups, RZ spaces, central leaves","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"e86c0ce282bc45a8d2ea4ae1cfb03ff579dd3917aff714786be4c09eacda4c57","roadmap":"IgusaVarietiesAndTorsionConcentration","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696"}-->
# Status: IgusaVarietiesAndTorsionConcentration

This file documents the status of the IgusaVarietiesAndTorsionConcentration roadmap up until `2e5ce2b` (2026-12-13T16:46:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work is still confined to Layer 0, and only to its linear-algebra base. The `GL_n` combinatorics of Newton vectors and `⟨2ρ, ·⟩` from 0.2, the matrix points of the unitary similitude group from 0.3, and now the internal Hom isocrystal with its slopes are in place. Nothing scheme-theoretic has begun: no `p`-divisible groups with `G`-structure, Hecke algebras of the datum, Rapoport–Zink spaces or central leaves. Layers 1–7 are untouched.

### Named results

- **Slopes of an internal Hom**: if `D` has Newton slopes `s` and `D'` has slopes `t`, then the internal Hom isocrystal has slopes `t_j − s_i`, with multiplicities indexed by pairs. This is the slope computation that 0.15 and 0.16 rest on ([`hasNewtonSlopes_internalHom`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FiniteIsocrystal/InternalHom.html#TauCeti.FiniteIsocrystal.hasNewtonSlopes_internalHom)).
- **Finiteness of the admissible set**: for every integral cocharacter `μ` of `GL_n`, only finitely many Newton vectors are dominated by `μ` ([`finite_admissibleNewtonVectors`](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/NewtonVector.html#TauCeti.finite_admissibleNewtonVectors)).
- **The ordinary class maximizes the dimension**: in a product of general linear groups, a family of admissible Newton vectors attains the total `⟨2ρ, ·⟩` of its cocharacters only at the ordinary class. This is the coordinate form of "`d_b = d` exactly for the ordinary class" ([`sum_twoRhoPairing_eq_sum_twoRhoPairing_intCast_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/NewtonVector.html#TauCeti.sum_twoRhoPairing_eq_sum_twoRhoPairing_intCast_iff)). It rests on the strict monotonicity of `⟨2ρ, ·⟩` under dominance ([`Dominates.twoRhoPairing_lt`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/BigOperators/Dominance.html#TauCeti.Dominates.twoRhoPairing_lt)).
- **Newton vectors are the slope vectors of isocrystals**: over the Witt-vector fraction field of a perfect field, a rational tuple is a Newton vector exactly when it is the decreasing slope tuple of some isocrystal. This is the slope half of the `GL_n` Dieudonné–Manin alias in 0.1 ([`isNewtonVector_iff_antitone_and_exists_bijective_hasNewtonSlopes`](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/DecentBasis/WittVector.html#WittVector.isNewtonVector_iff_antitone_and_exists_bijective_hasNewtonSlopes)).
- **Trace-form detection of similitudes**: over a finite separable extension, `(g, c)` is a similitude of the `σ`-sesquilinear form exactly when it scales the trace form by `c`. This is how the skew-hermitian and alternating descriptions are connected ([`mem_similitudeGroupOf_iff_sesqTraceForm`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/UnitaryGroup/Similitude.html#Matrix.mem_similitudeGroupOf_iff_sesqTraceForm)).

### Notable definitions and infrastructure

- **The closed monoidal category of finite isocrystals**: the [internal Hom](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FiniteIsocrystal/InternalHom.html#TauCeti.FiniteIsocrystal.internalHom) consists of all linear maps with Frobenius `f ↦ Φ' ∘ f ∘ Φ⁻¹`. It is identified with `D^∨ ⊗ D'` and its Frobenius-fixed points are the morphisms. This is the rational Dieudonné side of the internal Hom `p`-divisible group.
- **Newton vectors and admissible sets**: [`admissibleNewtonVectors`](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/NewtonVector.html#TauCeti.admissibleNewtonVectors) is the `GL_n` model of `B(G, μ)`, and [`twoRhoPairing`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/BigOperators/Dominance.html#TauCeti.twoRhoPairing) is the leaf-dimension pairing, written through prefix sums so that dominance controls it.
- **Matrix similitude groups**: [`similitudeGroupOf`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/UnitaryGroup/Similitude.html#Matrix.similitudeGroupOf) is the group of pairs `(g, c)` with `σ(g)ᵀ Q g = c Q`, whose multiplier has the unitary group as kernel. These are the points of the global datum.

### Roadmap coverage

Layer 0 is partial. Its linear-algebra parts are done: the `GL_n` part of 0.2 (dominance, admissible sets and their finiteness, monotonicity of `⟨2ρ, ·⟩`, the rank-two check), the matrix points of 0.3, the realisation of Newton vectors as isocrystal slope vectors from 0.1, and the isocrystal-level slope computation underlying 0.15–0.16. A criterion for epimorphisms of isocrystals to split is also present. Still open in Layer 0: `B(G)` as `σ`-conjugacy classes for general `G`, the classification of isocrystals up to isomorphism by their slopes (not found in the tree), `J_b`, the Kottwitz map and 0.2a. Also open are the group scheme and double quotient `X_K` of 0.3, and everything from 0.4 onward. Layers 1–7 are untouched.

## The frontier

- **Finish 0.3**: build the unitary similitude group scheme over `ℤ` from a self-dual `O_F`-lattice, together with `G⁰ = ker c`, and the double quotient `X_K`. A [similitude group scheme for a constant bilinear form](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/ConstantForm/Similitude.html#TauCeti.ConstantFormSimilitude.groupScheme) exists in the tree, but no `O_F`-linear, conjugation-twisted version.
- **Dieudonné–Manin as an alias (0.1)**: isocrystals over `W(𝔽̄_p)[1/p]` are isomorphic exactly when their slopes agree. The splitting criterion, the surjectivity of difference operators over Witt vectors and the standard blocks are all present, but no declaration states the classification.
- **The internal Hom `p`-divisible group (0.14–0.16)**: construct `H_{G,G′}` from liftable truncated Homs, and identify its rational Dieudonné module with the slope `≤ 0` part of the internal Hom isocrystal. The isocrystal side is ready; this needs the `p`-divisible group interfaces of FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.1–R07.2.
- **Unitary `B(G, μ⁻¹)` at a split prime**: transport the ordinary-class result to `d_b = d` for the unitary datum. This needs the general Newton and Kottwitz maps of PadicHodgeTheory §5.5 and the split decomposition of `G_{ℚ_p}`.
- **0.4 Hecke algebras**: the full, operator and unitary spherical Hecke algebras of the datum, with restriction an isomorphism from the operator algebra. This is independent of the isocrystal work.
