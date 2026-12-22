<!--tauceti-status:v1 {"roadmap":"ClassicalAdicEtaleCohomologyPartII","to_sha":"b8a530d2d3fb062f4c05a3e895534b31f477cb63","ts":"2026-12-12T23:08:36Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"polystable formal models and root towers; completed multi-block character decomposition and integral root duality over O_C; §§3.4–3.5, 3.8–3.10","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"7ef3f11106086b24bc2fef3e210d0449d78dda7dc6729ff115217d012a6b9d92","roadmap":"ClassicalAdicEtaleCohomologyPartII","to_sha":"b8a530d2d3fb062f4c05a3e895534b31f477cb63"}-->
# Status: ClassicalAdicEtaleCohomologyPartII

This file documents the status of the ClassicalAdicEtaleCohomologyPartII roadmap up until `b8a530d` (2026-12-12T23:08:36Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The characteristic-p algebraic core of Layer 3 is complete: the monomial root duality of §3.7, the roadmap's one stated headline, is now a single theorem. On the integral side, one polynomial polystable block has its finite-level character decomposition and characterwise root-stage duality. The completed multi-block theory over O_C and every geometric layer (0–2, the rest of 3, 4, 5 and 7) have not begun.

### Named results

- **Monomial root duality in characteristic p** — for A = 𝔽_p[tᵢ]/(∏ tᵢ) and its stage A_m of p^m-th roots, [`monomial_root_duality`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Quotient/Root/Ext.html#TauCeti.MonomialRootAlgebra.monomial_root_duality) gives the A-linear projection trace, the perfectness of (x, y) ↦ τ(xy) and the vanishing of Ext^k_A(A_m, A) for k > 0. It is stated over an arbitrary family of coordinates rather than t₀,…,tₙ.
- **Frobenius root modules of hypersurfaces are Gorenstein-projective** — [restriction along iterated Frobenius on a hypersurface in an F-finite regular ring](https://taucetiproject.org/docs/TauCeti/RingTheory/Frobenius/Hypersurface.html#TauCeti.isGorensteinProjective_restrictScalars_iterateFrobenius_quotient) gives a Gorenstein-projective module, even at singular points. This general fact supplies the Ext vanishing in every duality here.
- **Root-stage duality for a polystable block** — for R[Xᵢ]/(∏ Xᵢ − ϖ) in at least one variable, the n-th root stage has a [perfect projection pairing](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Quotient/Polystable.html#TauCeti.PolystableBlock.instIsPerfPairHPowNatRootStageProjectionPairing) and [no higher Ext into projectives](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Quotient/Polystable.html#TauCeti.PolystableBlock.subsingleton_ext_rootStage). This is the uncompleted, one-block shape of the integral statement in §3.7.
- **Characterwise duality for a polystable block** — the summands of opposite characters χ and −χ are [perfectly paired by the projection trace](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Quotient/Polystable/Character.html#TauCeti.PolystableBlock.instIsPerfPairHPowNatSubtypeRootStageMemSubmoduleCharacterSummandNegCharacterCharacterPairing), and each summand [has no higher Ext into projectives](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Quotient/Polystable/Character.html#TauCeti.PolystableBlock.subsingleton_ext_characterSummand). This is the one-block, finite-level form of R⁺_χ ≅ RHom(R⁺_{−χ}, R⁺).

### Notable definitions and infrastructure

- [The monomial projection trace](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Quotient/Root/Trace.html#TauCeti.MonomialRootAlgebra.projectionTrace) is the characteristic-p τ of §3.6. It is linear over the base, retracts it and is compatible with the transitions between root stages.
- [The character decomposition of a block's root stage](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Quotient/Polystable/Character.html#TauCeti.PolystableBlock.isInternal_characterSummand) writes it as a direct sum over (ℤ/n)^σ modulo the diagonal. The summands multiply according to their characters, and the block's projection trace is [projection onto the trivial character](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Quotient/Polystable/Character.html#TauCeti.PolystableBlock.toRootStage_rootMap_projectionTrace). This matches the roadmap's definition of tr_m⁺ and is the model for §3.3.
- [The representation of functionals by the top-offset Cartier pairing](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Cartier.html#TauCeti.MvPolynomial.exists_eq_cartier_mul) is the Cartier-operator tool behind every perfectness proof above.

### Roadmap coverage

Layer 3 is partial. The characteristic-p parts of §§3.6–3.7 are done, including the packaged acceptance theorem. §3.3's character decomposition and §3.7's characterwise and integral dualities exist only for a single uncompleted polynomial block at a finite root stage. They do not yet cover the completed multi-block algebras over O_C with their normalized monomials and parameter factors. Polystable formal models, root towers, character cohomology, décalage on charts and the continuous-cochain traces and dualities (§§3.1–3.2, 3.4–3.5, 3.8–3.10) have not begun. Layers 0, 1, 2, 4, 5 and 7 are untouched. A search of the tree finds no almost coherent sheaves, nearby-cycle complexes, formal canonical sheaves, integral Faltings traces, descent, global duality or Zariski-constructible complexes.

## The frontier

- **Integral root-algebra duality (§3.7)** — R_m⁺ ≅ RHom(R_m⁺, R⁺) for completed standard polystable algebras over O_C. This means passing from the one-block polynomial result to completed blocks over O_C, with derived Nakayama, and then combining blocks by derived Künneth. It needs §§3.1–3.3.
- **Completed character decomposition (§3.3)** — rational weights in L[1/p], unique blockwise minimum-zero representatives and the parameter factor in multiplication. The finite-level, one-block decomposition is in place. The tower R_m⁺ itself is still missing.
- **Polystable formal models and root towers (§§3.1–3.2)** — these need admissible formal schemes over O_C and the perfectoid tower from AdicSpacesPartIII and PerfectoidSpaces.
- **Almost coherent sheaves (§0.1)** — the entry point for Layers 0–2 and 4–5. It is blocked on almost module and sheaf categories (PerfectoidSpaces P0) and on coherent theory for formal models.
- **Zariski-constructible complexes (§7.1)** — independent of the almost mathematics, but they need rigid étale sites and direct images, which the roadmap's Lean file records as unavailable.
