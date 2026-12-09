<!--tauceti-status:v1 {"roadmap":"ClassicalAdicEtaleCohomologyPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"polystable formal models, towers and character decomposition; integral completed root duality; continuous-cochain traces and local almost duality (§§3.1–3.5, 3.8–3.10)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"c5cfb48ebccc476c500caf8975734da97dbe92ef302df208e47d4f1e287a5d1b","roadmap":"ClassicalAdicEtaleCohomologyPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: ClassicalAdicEtaleCohomologyPartII

This file documents the status of the ClassicalAdicEtaleCohomologyPartII roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The characteristic-p algebraic core of Layer 3 is proved: the monomial root duality of §3.7, with the projection trace of §3.6. Its three clauses are separate declarations, not one packaged theorem. A one-block polynomial analogue of the integral root duality has also landed. Nothing has landed for the geometric layers (0–2, the rest of 3, 4, 5 and 7). The roadmap's Lean file records their headlines as not yet statable over the available APIs.

### Named results

- **Monomial root duality in characteristic p** — for A = 𝔽_p[t₀,…,tₙ]/(t₀⋯tₙ) and its stage of p^m-th roots, multiplication followed by the monomial projection trace is a [perfect pairing](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Quotient/Root/Trace.html#TauCeti.MonomialRootAlgebra.instIsPerfPairZModRootStageProjectionPairing). The trace sends t^e to t^{e/p^m} when p^m divides every exponent and to zero otherwise ([on monomials](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Quotient/Root/Trace.html#TauCeti.MonomialRootAlgebra.projectionTrace_toRoot_monomialClass)).
- **Vanishing of higher Ext for the root stage** — [every positive Ext group from the p^m-th root stage of the normal-crossing hypersurface into a projective module vanishes](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Quotient/Root/Ext.html#TauCeti.MonomialRootAlgebra.subsingleton_ext_rootModule). This completes the derived form of the duality.
- **Frobenius root modules of hypersurfaces are Gorenstein-projective** — [restriction along iterated Frobenius on a hypersurface in an F-finite regular ring](https://taucetiproject.org/docs/TauCeti/RingTheory/Frobenius/Hypersurface.html#TauCeti.isGorensteinProjective_restrictScalars_iterateFrobenius_quotient) gives a Gorenstein-projective module, even at singular points. As a consequence, [positive Ext into projectives vanishes](https://taucetiproject.org/docs/TauCeti/RingTheory/Frobenius/Hypersurface.html#TauCeti.subsingleton_ext_restrictScalars_iterateFrobenius_quotient) for hypersurfaces in regular finite-type algebras over a perfect ring.
- **Root-stage duality for a polystable block** — for R[Xᵢ]/(∏ Xᵢ − ϖ) in at least one variable, the n-th root stage over the block with parameter ϖⁿ has a [perfect projection pairing](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Quotient/Polystable.html#TauCeti.PolystableBlock.instIsPerfPairHPowNatRootStageProjectionPairing) and [no higher Ext into projectives](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Quotient/Polystable.html#TauCeti.PolystableBlock.subsingleton_ext_rootStage). This is the uncompleted, one-block shape of the integral statement in §3.7.

### Notable definitions and infrastructure

- [The monomial projection trace](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Quotient/Root/Trace.html#TauCeti.MonomialRootAlgebra.projectionTrace) is the characteristic-p τ of §3.6. It is linear over the base ring, retracts the base and is compatible with the transitions between root stages. Both duality statements are built from it.
- [The polystable block](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Quotient/Polystable.html#TauCeti.PolystableBlock) and its [root stage](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Quotient/Polystable.html#TauCeti.PolystableBlock.RootStage) are a polynomial model of one block of a standard polystable chart. They are the first carrier for the integral side of Layer 3.
- [The representation of functionals by the top-offset Cartier pairing](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Cartier.html#TauCeti.MvPolynomial.exists_eq_cartier_mul) is the Cartier-operator tool that turns "every functional comes from multiplication" into a perfectness proof.

### Roadmap coverage

Layer 3 is partial. The characteristic-p parts of §§3.6–3.7 are proved, though not yet assembled into the roadmap's single acceptance theorem. The integral root duality exists only for one uncompleted polynomial block. Polystable formal models, root towers, the character decomposition, décalage and the continuous-cochain traces and dualities (§§3.1–3.5, 3.8–3.10) have not begun. Layers 0, 1, 2, 4, 5 and 7 are untouched: no almost coherent sheaves, formal canonical sheaves, Faltings traces, descent, global duality or constructible base change.

## The frontier

- **Packaging monomial root duality** — combine the projection-trace formula, the perfect pairing and the Ext vanishing into the single statement over `Fin (n + 1)` and `ZMod p` that the roadmap's Lean file asks for. No new mathematics appears to be needed.
- **Integral root-algebra duality (§3.7)** — R_m⁺ ≅ RHom(R_m⁺, R⁺) for completed standard polystable algebras over O_C, combining blocks by derived Künneth. This needs §§3.1–3.3 and the completion and derived-Nakayama comparisons. It is unclear how much of the one-block polynomial result transfers directly.
- **Polystable formal models and root towers (§§3.1–3.2)** — these need admissible formal schemes over O_C and the perfectoid tower from AdicSpacesPartIII and PerfectoidSpaces.
- **Almost coherent sheaves (§0.1)** — this is the entry point for Layers 0–2 and 4–5. It is blocked on almost module and sheaf categories (PerfectoidSpaces P0) and formal-model coherent theory.
- **Zariski-constructible complexes (§7.1)** — this is independent of the almost mathematics but needs rigid étale sites and direct images, which the roadmap's Lean file records as unavailable.
