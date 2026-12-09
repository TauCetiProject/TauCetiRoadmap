<!--tauceti-status:v1 {"roadmap":"PadicFamilies","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0a","remaining":"localisation (0a.9), the 0a.14 quotient formula, cofiltered limits (0a.15(b)), locally finite exactness (0a.23(2)-(3)), and all complex-level statements","state":"partial"},{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2a","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"4826ff9082841cfc9b246a6db953895d7d840742c5a0514c3d8b0c4eb193d148","roadmap":"PadicFamilies","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: PadicFamilies

This file documents the status of the PadicFamilies roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0a is partly done. Hida's ordinary projector exists and is characterised on modules in all three settings: finite, profinite and locally finite. Ordinary parts are exact on finite and on profinite modules. Nothing about complexes has begun, and nothing has landed for Layers 0 through 5.

### Named results

- **Hida's ordinary projector on a finite module is the Fitting projection** — for an endomorphism `U` of a module that is finite as a set, `U^{|M|!}` is the projection onto `⋂ range Uⁿ` along `⋃ ker Uⁿ`, and `U` is invertible on the first summand and nilpotent on the second ([`ordinaryProjection_eq_projection`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/OrdinaryProjection.html#Module.End.ordinaryProjection_eq_projection)). Any splitting with these properties is this one ([`range_ordinaryProjection_eq_of_isCompl`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/OrdinaryProjection.html#Module.End.range_ordinaryProjection_eq_of_isCompl)).
- **Convergence of `U^{n!}` on profinite modules** — on a module with a finite quotient system, the factorial powers converge pointwise to the unique idempotent preserving the system with `U` bijective on its range and topologically nilpotent on its kernel ([`tendsto_pow_factorial_apply`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/ProfiniteOrdinaryProjection.html#Module.End.FiniteQuotientSystem.tendsto_pow_factorial_apply)).
- **Exactness of profinite ordinary parts** — along an exact sequence of modules with finite quotient systems and continuous equivariant maps, the ordinary vectors killed by the second map are exactly the images of ordinary vectors, and surjections stay surjective on ordinary parts ([`map_range_ordinaryProjection_of_exact`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/ProfiniteOrdinaryProjection.html#Module.End.FiniteQuotientSystem.map_range_ordinaryProjection_of_exact)). The same holds for non-ordinary parts, and the finite-module version is [`map_range_ordinaryProjection_of_exact`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/OrdinaryProjection.html#Module.End.map_range_ordinaryProjection_of_exact).
- **The ordinary projector of a locally finite endomorphism** — for locally finite `T` on an `I`-adically complete module, `T^{m!}x` converges `I`-adically ([`eventually_pow_factorial_apply_sub_ordinaryProjection_mem`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/LocallyFiniteOrdinaryProjection.html#Module.End.IsLocallyFinite.eventually_pow_factorial_apply_sub_ordinaryProjection_mem)). The limit is the unique idempotent with the ordinary properties and agrees with the profinite projector when the quotients are finite ([`eq_ordinaryProjection_of_isIdempotentElem`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/LocallyFiniteOrdinaryProjection.html#Module.End.IsLocallyFinite.eq_ordinaryProjection_of_isIdempotentElem)). This is the module-level theorem of the README's summary.

### Notable definitions and infrastructure

- **Finite quotient systems** ([`FiniteQuotientSystem`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/QuotientSystem.html#Module.End.FiniteQuotientSystem)) present a module as the inverse limit of finite `U`-stable quotients, making it compact and Hausdorff and reducing every profinite statement to the finite case. The `I`-adic filtration of a complete finite module over a ring with `R/I` finite gives one ([`ofModuleFinite`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/QuotientSystem.html#Module.End.FiniteQuotientSystem.ofModuleFinite)).
- **Local finiteness** ([`IsLocallyFinite`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/AdicLocallyFinite.html#Module.End.IsLocallyFinite)) is the hypothesis that replaces finite generation. It is stable under extensions, quotients and products of commuting operators, and over noetherian rings it can be checked modulo `I`.
- **Factorial iterates of finite self-maps** stabilise from `|X|` on, at an idempotent whose image is the set of periodic points ([`iterate_factorial_eq_of_card_le`](https://taucetiproject.org/docs/TauCeti/Dynamics/PeriodicPts/Finite.html#Function.iterate_factorial_eq_of_card_le)). This pigeonhole step is behind every projector above.

### Roadmap coverage

Layer 0a is partial. The finite-module theory of §§0a.1–0a.8 is done. The profinite theory of §§0a.10–0a.15 is done except for the quotient formula `(M/IM)_ord = M_ord/IM_ord` of §0a.14 and the cofiltered-limit statement §0a.15(b). The locally finite theory of §§0a.19–0a.22 is done, as is the naturality part of §0a.23. Still missing in Layer 0a are the localisation description (§0a.9), exactness of locally finite ordinary parts (§0a.23(2)–(3)), and everything about complexes (§§0a.0, 0a.16–0a.18, 0a.24–0a.26). Layers 0, 1, 2a, 2, 3, 4 and 5 are untouched.

## The frontier

- **Ordinary parts as localisation (§0a.9)** — show that the map `M → M_ord` is the localisation of `M` at the powers of `U`, viewing `M` as an `R[X]`-module. What it needs from §§0a.4–0a.5 is in place.
- **Exactness of locally finite ordinary parts (§0a.23(2)–(3))** — naturality is proved. What remains is that cokernels and kernels of equivariant maps pass to ordinary parts, under the completeness and local-finiteness hypotheses the README states.
- **Ordinary parts of cofiltered limits (§0a.15(b))** — show that a cofiltered limit of finite exact sequences is exact and that `(lim M_c)_ord = lim (M_c)_ord`. Part (a) is now proved, so what remains is the limit argument.
- **Ordinary parts of complexes (§§0a.16–0a.18)** — build the degreewise chain idempotent and its compatibility with cohomology, then the idempotent `lim t^{n!}` up to homotopy on a perfect complex. These rely on the minimal-model comparisons supplied by `DeformationAndDerivedPatchingAlgebra` §7 (§0a.0), and the derived ordinary factor of §§0a.24–0a.26 waits on them.
- **Hida's control theorem (Layer 0)** — not begun. Its Katz and coordinate adapters (§§0.1–0.9) depend on the shared ordinary towers from `IntegralIwasawaTheory`.
