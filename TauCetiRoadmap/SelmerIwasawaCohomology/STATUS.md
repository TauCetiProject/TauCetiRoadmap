<!--tauceti-status:v1 {"roadmap":"SelmerIwasawaCohomology","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the composite H1(G_K, Z_p(1)) iso to the completion, tensor non-injectivity, S-unit Kummer, cup/Shapiro compatibilities, integral lifting","state":"partial"},{"id":"Layer 2","remaining":"relaxed/strict conditions, saturation, unramified and Greenberg conditions, duals, coranks, Poitou-Tate, Selmer complexes (2.6 onward)","state":"partial"},{"id":"Layer 2A","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"4009a71663d35cb60593651ee96f95d086f9b71d0c3e83403e0223a6075905d5","roadmap":"SelmerIwasawaCohomology","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: SelmerIwasawaCohomology

This file documents the status of the SelmerIwasawaCohomology roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0's p-adic Kummer theory is mostly built. The limit Kummer isomorphism, its topology, its naturality and the coefficient-limit comparisons in degrees one and two are all proved. The composite `H¹(G_K, ℤ_p(1)) ≅ (Kˣ)^` is not yet stated, and neither is the S-unit version. Layer 2 has its basic Selmer-structure interface for topological coefficients. Layers 2A, 3 and 4 have not begun.

### Named results

- **The limit Kummer isomorphism** — for every field K with p invertible, [`padicKummerEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/MultiplicativeCompletion/Kummer/Basic.html#TauCeti.padicKummerEquiv) identifies `lim_m Kˣ/(Kˣ)^(p^m)` with `lim_m H¹(G_K, μ_{p^m})` as ℤ_p-modules. No finiteness of `Kˣ` is assumed.
- **The profinite Kummer comparison** — when the power-class quotients are finite and discrete, as for local fields, the same isomorphism is a [continuous ℤ_p-linear equivalence](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/MultiplicativeCompletion/Kummer/Topology.html#TauCeti.padicKummerContinuousLinearEquiv) between compact modules.
- **Cohomology commutes with the Kummer coefficient limit** — the degree-one cohomology tower of the full absolute Galois group is [Mittag-Leffler](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisCohomology/Kummer/InverseLimit.html#TauCeti.isMittagLeffler_cohomologyTower_kummerCoeffTower_one) even when the power-class groups are infinite. As a result, continuous `H¹` and `H²` with limit coefficients are the limits of the finite-level groups ([`kummerH1CohomologyLimitEquiv`](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisCohomology/Kummer/InverseLimit.html#TauCeti.kummerH1CohomologyLimitEquiv), [`kummerH2CohomologyLimitEquiv`](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisCohomology/Kummer/InverseLimit.html#TauCeti.kummerH2CohomologyLimitEquiv)).
- **Norm and corestriction under Kummer** — for a finite separable extension, the limit Kummer map carries the completed norm to [corestriction](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/MultiplicativeCompletion/Naturality.html#TauCeti.kummerH1LimitCor_padicKummerMap) and completed inclusion to [restriction](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/MultiplicativeCompletion/Naturality.html#TauCeti.kummerH1LimitRes_padicKummerMap).
- **The tensor comparison is onto for local fields** — for a nonarchimedean local field with p nonzero, `Kˣ ⊗ ℤ_p` maps [onto](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/MultiplicativeCompletion/TensorProduct.html#TauCeti.padicCompletionUnitsOfTensorProduct_surjective) the multiplicative completion.

### Notable definitions and infrastructure

- **Weak semisimplicity** — [`IsWeaklySemisimple`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/FixedSubmodule/WeaklySemisimple.html#Module.End.IsWeaklySemisimple) asks that invariants map bijectively onto coinvariants. It is proved equivalent to `M = ker(σ−1) ⊕ im(σ−1)`, and on finite modules over a commutative ring [surjectivity suffices](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/FixedSubmodule/WeaklySemisimple.html#Module.End.isWeaklySemisimple_iff_surjective). This is the input the integral lifting criterion of §0.13 will use.
- **Selmer structures on topological representations** — [`TopSelmerStructure`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/SelmerStructure/Continuous/Basic.html#TauCeti.ContinuousCohomology.TopSelmerStructure) records the local coefficient morphisms and local conditions on continuous `H¹`. It has localisation maps, replaceable conditions, a comparison with the discrete Selmer group, and [functoriality](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/SelmerStructure/Continuous/Basic.html#TauCeti.ContinuousCohomology.TopSelmerStructure.map_selmerModule_le) and [propagation](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/SelmerStructure/Continuous/Basic.html#TauCeti.ContinuousCohomology.TopSelmerStructure.selmerModule_eq_comap) along changes of coefficients. This is the carrier on which the rest of Layer 2 will define its Selmer groups.
- **The bridge to Mathlib's adic completion** — [`padicCompletionUnitsAdicEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/MultiplicativeCompletion/AdicCompletion.html#TauCeti.padicCompletionUnitsAdicEquiv) identifies the multiplicative completion ℤ_p-linearly with the `(p)`-adic completion of the additive unit group. Mathlib's completion API then applies to it.

### Roadmap coverage

**Layer 0 is partial.**

- Done: the limit Kummer map (§0.6), its profinite topology (§0.5), and the full-`G_K` cases of the inverse-limit hypotheses (§0.10).
- Done in endomorphism form: weak semisimplicity (§0.12). The procyclic topological formulation is not separately stated.
- Partial: §0.4 has surjectivity and the Mathlib comparison but not non-injectivity. §0.8 has both halves but not the composite. §0.13 has the surjectivity criterion and "coinvariants zero forces invariants zero", but not subquotients or integral lifting.
- Not seen: the S-unit identification (§0.9), the `G_{F,S}` case of §0.10, and the cup-product and Shapiro compatibilities (§0.11).

**Layer 2 is partial.** §§2.1–2.5 have their structural core, and classes of `G_{K,S}` are proved [unramified outside S](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/RestrictedRamification/Unramified.html#TauCeti.RestrictedRamification.explicitMap1_localToGaloisGroupS_mem_unramifiedH1). Relaxed and strict modifications, the change-of-condition sequence and everything from §2.6 onward have not appeared.

**Layers 2A, 3 and 4 are untouched.**

## The frontier

- **The p-adic Kummer identification (§0.8)** — compose the degree-one coefficient-limit comparison with the inverse limit Kummer isomorphism on `compactTateCoefficients`, stating `nonempty_padicKummer_equiv` as in `Suggested.lean`. Then add the homeomorphism for local fields and the restriction and corestriction compatibilities. All the ingredients are proved.
- **Non-injectivity of `Kˣ ⊗ ℤ_p → (Kˣ)^` (§0.4)** — exhibit the nonzero kernel. For ℓ ≠ p this comes from the principal units, and for ℓ = p from the antisymmetric tensors `a⊗1 − 1⊗a`.
- **Integral lifting of weak semisimplicity (§0.13)** — `weaklySemisimple_integral_lift` over a DVR, by reduction and Nakayama, together with stability under subquotients. The §0.12 endomorphism API is the prerequisite and is in place.
- **Local conditions in Layer 2 (§§2.1–2.7)** — relaxed and strict modifications and the change-of-condition exact sequence. Then saturation of `L_T` and divisibility of `L_W`, and the unramified condition as the kernel of restriction to inertia with its Frobenius-coinvariant description.
- **S-units and cup products (§§0.9, 0.11)** — `H¹(G_{F,S}, ℤ_p(1)) ≅ ℤ_p ⊗ 𝓞_{F,S}^×` and the norm–cup projection formula. These need the ArithmeticGaloisDuality §R02.3 S-unit adapters and Kummer sequence.
