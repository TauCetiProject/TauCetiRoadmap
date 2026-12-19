<!--tauceti-status:v1 {"roadmap":"PadicFamilies","to_sha":"de90b9f049eeed48e9df3e674da3180b10db207b","ts":"2026-12-10T01:28:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0a","remaining":"localisation (0a.9), the 0a.14 quotient formula, 0a.15(b), 0a.23(2)-(3), the adic case of 0a.16, and 0a.0, 0a.17-0a.18, 0a.24-0a.26","state":"partial"},{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2a","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"a43843c08c96757d7f7c71e93317d4478eb9111232197ada36e7fa10fa5736a1","roadmap":"PadicFamilies","to_sha":"de90b9f049eeed48e9df3e674da3180b10db207b"}-->
# Status: PadicFamilies

This file documents the status of the PadicFamilies roadmap up until `de90b9f` (2026-12-10T01:28:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0a is partly done. Hida's ordinary projector is in place on modules in all three settings (finite, profinite and locally finite), with exactness on finite and profinite modules, and now on complexes whose terms are finite sets. The adic, perfect and derived complex-level statements are not done, and nothing has landed for Layers 0 through 5.

### Named results

- **Hida's ordinary projector on a finite module is the Fitting projection** — for an endomorphism `U` of a module that is finite as a set, `U^{|M|!}` is the projection onto `⋂ range Uⁿ` along `⋃ ker Uⁿ`, with `U` invertible on the first summand and nilpotent on the second ([`ordinaryProjection_eq_projection`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/OrdinaryProjection.html#Module.End.ordinaryProjection_eq_projection)). Any splitting with these properties is this one ([`range_ordinaryProjection_eq_of_isCompl`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/OrdinaryProjection.html#Module.End.range_ordinaryProjection_eq_of_isCompl)).
- **Convergence of `U^{n!}` on profinite modules** — on a module with a finite quotient system, the factorial powers converge pointwise to the unique idempotent that preserves the system, with `U` bijective on its range and topologically nilpotent on its kernel ([`tendsto_pow_factorial_apply`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/ProfiniteOrdinaryProjection.html#Module.End.FiniteQuotientSystem.tendsto_pow_factorial_apply)).
- **Exactness of profinite ordinary parts** — along exact sequences of modules with finite quotient systems and continuous equivariant maps, ordinary parts stay exact, as they already did for finite modules ([`map_range_ordinaryProjection_of_exact`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/ProfiniteOrdinaryProjection.html#Module.End.FiniteQuotientSystem.map_range_ordinaryProjection_of_exact)).
- **The ordinary projector of a locally finite endomorphism** — for locally finite `T` on an `I`-adically complete module, `T^{m!}x` converges `I`-adically ([`eventually_pow_factorial_apply_sub_ordinaryProjection_mem`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/LocallyFiniteOrdinaryProjection.html#Module.End.IsLocallyFinite.eventually_pow_factorial_apply_sub_ordinaryProjection_mem)). The limit is the unique idempotent with the ordinary properties, and it agrees with the profinite projector when the quotients are finite ([`eq_ordinaryProjection_of_isIdempotentElem`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/LocallyFiniteOrdinaryProjection.html#Module.End.IsLocallyFinite.eq_ordinaryProjection_of_isIdempotentElem)).
- **The ordinary splitting of a complex of finite modules** — a chain endomorphism `T` of a complex with finite terms has a degreewise ordinary projector that is an idempotent chain map. It splits the complex as a biproduct ([`isoBiprodOrdinaryPart`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/OrdinaryProjection.html#HomologicalComplex.isoBiprodOrdinaryPart)), and the homology of the ordinary summand is the ordinary part of homology for `H_i(T)` ([`homologyOrdinaryPartEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/OrdinaryProjection.html#HomologicalComplex.homologyOrdinaryPartEquiv)).

### Notable definitions and infrastructure

- **Finite quotient systems** ([`FiniteQuotientSystem`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/QuotientSystem.html#Module.End.FiniteQuotientSystem)) present a module as the inverse limit of finite `U`-stable quotients. This reduces every profinite statement to the finite case. The `I`-adic filtration of a complete finite module over a ring with `R/I` finite gives one ([`ofModuleFinite`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/QuotientSystem.html#Module.End.FiniteQuotientSystem.ofModuleFinite)).
- **Local finiteness** ([`IsLocallyFinite`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/AdicLocallyFinite.html#Module.End.IsLocallyFinite)) is the hypothesis that replaces finite generation. Over noetherian rings it can be checked modulo `I`.
- **Factorial iterates of finite self-maps** stabilise from `|X|` on, at an idempotent whose image is the set of periodic points ([`iterate_factorial_eq_of_card_le`](https://taucetiproject.org/docs/TauCeti/Dynamics/PeriodicPts/Finite.html#Function.iterate_factorial_eq_of_card_le)). This pigeonhole step underlies every projector above.

### Roadmap coverage

Layer 0a is partial. The finite-module theory of §§0a.1–0a.8 is done. The profinite theory of §§0a.10–0a.15 is done except for the quotient formula `(M/IM)_ord = M_ord/IM_ord` of §0a.14 and the cofiltered-limit statement of §0a.15(b). The locally finite theory of §§0a.19–0a.22 is done, and so is the naturality part of §0a.23. For complexes, §0a.16 is done when every term is finite as a set; its adic case is not. Still missing in Layer 0a are localisation (§0a.9), exactness of locally finite ordinary parts (§0a.23(2)–(3)), the minimal-model inputs of §0a.0, and §§0a.17–0a.18 and 0a.24–0a.26. Layers 0, 1, 2a, 2, 3, 4 and 5 are untouched.

## The frontier

- **The adic case of §0a.16** — extend the splitting of complexes and its homology comparison to complexes of finite modules over a complete noetherian local ring with finite residue field. The README builds this from §§0a.14–0a.15, and the exactness half of §0a.15 is in place.
- **Ordinary parts as localisation (§0a.9)** — show that `M → M_ord` is the localisation of `M`, viewed as an `R[X]`-module, at the powers of `U`.
- **Exactness of locally finite ordinary parts (§0a.23(2)–(3))** — naturality is proved. It remains to show that kernels and cokernels of equivariant maps pass to ordinary parts under the README's completeness and local-finiteness hypotheses.
- **Ordinary parts of cofiltered limits (§0a.15(b))** — show that a cofiltered limit of finite exact sequences is exact and that `(lim M_c)_ord = lim (M_c)_ord`.
- **Perfect complexes and towers (§§0a.17–0a.18)** — the idempotent `lim t^{n!}` up to homotopy on a perfect complex, then its compatibility along coefficient towers. These rely on the minimal-model comparisons of §0a.0, supplied by `DeformationAndDerivedPatchingAlgebra` §7, and the derived ordinary factor of §§0a.24–0a.26 waits on them. Hida's control theorem (Layer 0) has not begun.
