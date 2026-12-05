<!--tauceti-status:v1 {"roadmap":"PadicFamilies","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0a","remaining":"localisation description, exactness of profinite and locally finite ordinary parts, and all complex, perfect and derived statements (0a.0, 0a.16-0a.18, 0a.24-0a.26)","state":"partial"},{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2a","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"dbc2e65604abea57fb21bcb0bf4e4fe52a206a01ccca8833793401702a86b64e","roadmap":"PadicFamilies","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: PadicFamilies

This file documents the status of the PadicFamilies roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0a is partly done. Hida's ordinary projector exists and is characterised on modules in all three settings: finite, profinite and locally finite. The parts about complexes, perfect and derived, have not begun. Nothing has landed for Layers 0 through 5.

### Named results

- **Hida's ordinary projector on a finite module is the Fitting projection** — for an endomorphism `U` of a module that is finite as a set, `U^{|M|!}` is the projection onto `⋂ range Uⁿ` along `⋃ ker Uⁿ`. `U` is invertible on the first summand and killed by `U^{|M|}` on the second ([`ordinaryProjection_eq_projection`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/OrdinaryProjection.html#Module.End.ordinaryProjection_eq_projection)).
- **Uniqueness of the ordinary decomposition** — any splitting `M = A ⊕ B` with `A ≤ U(A)` and `U` pointwise nilpotent on `B` is the ordinary one ([`range_ordinaryProjection_eq_of_isCompl`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/OrdinaryProjection.html#Module.End.range_ordinaryProjection_eq_of_isCompl)).
- **Exactness of ordinary parts on finite modules** — along a `U`-equivariant exact sequence of finite modules, the ordinary vectors killed by the second map are exactly the images of ordinary vectors ([`map_range_ordinaryProjection_of_exact`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/OrdinaryProjection.html#Module.End.map_range_ordinaryProjection_of_exact)).
- **Convergence of `U^{n!}` on profinite modules** — on a module with a finite quotient system, the factorial powers converge pointwise to the projector that reduces to the finite one modulo every quotient ([`tendsto_pow_factorial_apply`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/ProfiniteOrdinaryProjection.html#Module.End.FiniteQuotientSystem.tendsto_pow_factorial_apply)). It is the unique idempotent preserving the system, with `U` bijective on its range and topologically nilpotent on its kernel ([`eq_ordinaryProjection_of_isIdempotentElem`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/ProfiniteOrdinaryProjection.html#Module.End.FiniteQuotientSystem.eq_ordinaryProjection_of_isIdempotentElem)).
- **The ordinary projector of a locally finite endomorphism** — for locally finite `T` on an `I`-adically complete module, `T^{m!}x` converges `I`-adically ([`eventually_pow_factorial_apply_sub_ordinaryProjection_mem`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/LocallyFiniteOrdinaryProjection.html#Module.End.IsLocallyFinite.eventually_pow_factorial_apply_sub_ordinaryProjection_mem)). The limit is the unique idempotent with the ordinary properties, and it matches the profinite projector when the quotients are finite ([`eq_ordinaryProjection_of_isIdempotentElem`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/LocallyFiniteOrdinaryProjection.html#Module.End.IsLocallyFinite.eq_ordinaryProjection_of_isIdempotentElem)). This is the module-level theorem in the README's summary.

### Notable definitions and infrastructure

- **Finite quotient systems** ([`FiniteQuotientSystem`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/QuotientSystem.html#Module.End.FiniteQuotientSystem)) present a module as the inverse limit of finite `U`-stable quotients. They make the module compact and Hausdorff, and they reduce every profinite statement to the finite case. The `I`-adic filtration of a complete finite module over a ring with `R/I` finite gives one ([`ofModuleFinite`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/QuotientSystem.html#Module.End.FiniteQuotientSystem.ofModuleFinite)).
- **Local finiteness** ([`IsLocallyFinite`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/AdicLocallyFinite.html#Module.End.IsLocallyFinite)) is the hypothesis that replaces finite generation. It is stable under extensions, quotients, powers and products of commuting operators. Over noetherian rings it can be checked modulo `I` ([`isLocallyFinite_iff_forall_exists_fg_sup_smul_top`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/AdicLocallyFinite.html#Module.End.isLocallyFinite_iff_forall_exists_fg_sup_smul_top)).
- **Factorial iterates of finite self-maps** stabilise from `|X|` on, at an idempotent whose image is the set of periodic points ([`iterate_factorial_eq_of_card_le`](https://taucetiproject.org/docs/TauCeti/Dynamics/PeriodicPts/Finite.html#Function.iterate_factorial_eq_of_card_le)). This is the pigeonhole step behind every projector above.

### Roadmap coverage

Layer 0a is partial. The finite-module theory of §§0a.1–0a.8 is done. The profinite theory of §§0a.10–0a.14 is done except for the quotient formula `(M/IM)_ord = M_ord/IM_ord`. The locally finite theory of §§0a.19–0a.22 is done, and so is the naturality part of §0a.23. Still missing in Layer 0a:

- the localisation description of §0a.9;
- exactness of profinite ordinary parts (§0a.15) and of locally finite ones (§0a.23(2)–(3));
- everything about complexes: minimal and complete-flat models (§0a.0), complexes and perfect complexes (§§0a.16–0a.18), derived ordinary factors (§§0a.24–0a.25) and semilocal coefficients (§0a.26).

Layers 0, 1, 2a, 2, 3, 4 and 5 are untouched. The declaration list behind this assessment was partly truncated, so a small finite-level result may be missing from this account.

## The frontier

- **Ordinary parts as localisation (§0a.9)** — show that `M_ord` is the localisation of `M` at the powers of `U`, viewing `M` as an `R[X]`-module. Everything it needs from §§0a.4–0a.5 is in place.
- **Exactness beyond finite modules (§§0a.15, 0a.23)** — the finite exactness theorem and profinite naturality exist. Short exact sequences of profinite or locally finite modules still need to be shown to stay exact on ordinary parts, and §0a.15(b) needs the Mittag-Leffler input from `ArithmeticGaloisDuality`.
- **Ordinary parts of complexes (§§0a.16–0a.18)** — build the degreewise chain idempotent and its compatibility with cohomology, then the unique idempotent `lim t^{n!}` in the homotopy category of a perfect complex. These rely on the minimal-model comparisons supplied by `DeformationAndDerivedPatchingAlgebra` §7 (§0a.0).
- **The derived ordinary direct factor (§§0a.24–0a.26)** — show that the perfect ordinary factor does not depend on the locally finite representative. This is the third theorem of `Suggested.lean`, and it waits on the complex-level work above.
- **Hida's control theorem (Layer 0)** — has not begun. Its Katz and coordinate adapters (§§0.1–0.9) depend on the shared ordinary towers from `IntegralIwasawaTheory`.
