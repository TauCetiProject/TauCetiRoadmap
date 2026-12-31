<!--tauceti-status:v1 {"roadmap":"FarguesFontaineDiamonds","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer F0","remaining":"chart-morphism interface into the analytic Yoneda-adic category (blocked on AdicEtaleGeometry A1.16)","state":"partial"},{"id":"Layer F1","remaining":"affinoid untilt-product bijection on marked-untilt tests, its naturality, the glued diamond isomorphism and field-map naturality","state":"partial"},{"id":"Layer F2","state":"untouched"},{"id":"Layer F3","state":"untouched"},{"id":"Layer F4","state":"untouched"},{"id":"Layer F5","state":"untouched"}],"readme_sha":"9050ee738759278179cac114ef650ab475cc5b751972d49b4dfa64ac9dd58691","roadmap":"FarguesFontaineDiamonds","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: FarguesFontaineDiamonds

This file documents the status of the FarguesFontaineDiamonds roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of Layer F0's three milestones are done: the curve's analytic interface and its `ℚ_p` structural factorization. F0's chart-morphism interface into the analytic Yoneda-adic category has not begun. F1 has only its ring-level bounded Witt–θ correspondence. Nothing at the diamond level exists yet: no product formula, Frobenius quotient, étale descent, untilt divisors or derived comparisons.

### Named results

- **The `ℚ_p` structural factorization of the curve.** Every morphism `X → Spa(ℤ_p, ℤ_p)` factors uniquely through `Spa(ℚ_p, ℤ_p)`, and the same holds for `Y`. Both `q : Y → X` and Witt-vector Frobenius lie over `Spa(ℚ_p, ℤ_p)` ([`existsUnique_spaX_comp_spaPadicToSpaPadicInt_eq`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/FarguesFontaine/Padic.html#TauCeti.FarguesFontaine.existsUnique_spaX_comp_spaPadicToSpaPadicInt_eq), [`existsUnique_spaY_comp_spaPadicToSpaPadicInt_eq`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/FarguesFontaine/Padic.html#TauCeti.FarguesFontaine.existsUnique_spaY_comp_spaPadicToSpaPadicInt_eq)).
- **Sheafiness of the period domain.** The structure presheaf `𝒪_Y` is a sheaf, which makes `Y` an adic space and discharges the hypothesis behind the analyticity results ([`isSheaf_spaYPresheaf`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/FarguesFontaine/Adic.html#TauCeti.FarguesFontaine.isSheaf_spaYPresheaf)).
- **The curve is an analytic adic space.** `X = Y/φ^ℤ` is sheafy and locally affinoid through its wandering-window charts, and it is analytic. Each statement is proved under the sheaf hypothesis on `𝒪_Y`, which the previous theorem now supplies ([`isAdic_spaXPreAdicSpace`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/FarguesFontaine/Adic.html#TauCeti.FarguesFontaine.isAdic_spaXPreAdicSpace), [`isAnalytic_spaXAdicSpace`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/FarguesFontaine/Adic.html#TauCeti.FarguesFontaine.isAnalytic_spaXAdicSpace)).
- **The bounded Witt–θ correspondence.** For a perfect ring `k` of characteristic `p` and an untilt `B`, the rule `f ↦ θ_B ∘ W(f)` is a bijection between two sets of maps. On one side are continuous maps `k → B♭⁺` sending `ϖ` to a unit. On the other are continuous maps `W(k) → B⁺` sending `[ϖ]` to a unit. This is the ring-level heart of `Y^◇ ≅ S × Spd(ℚ_p)` ([`continuousWittVectorHomEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/UniformTilt/Lift.html#TauCeti.Perfectoid.uniformTilt.continuousWittVectorHomEquiv)).
- **Uniqueness of the `ℚ_p`-structure on period annuli.** The structure map `ℚ_p → B^I` is the only continuous ring map, and it carries `ℤ_p` into `B^{I,+}` ([`eq_algebraMap_padic_intervalRing_of_continuous`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/IntervalRing/Padic.html#TauCeti.WittVector.eq_algebraMap_padic_intervalRing_of_continuous)).

### Notable definitions and infrastructure

- **The adic space `Spa(ℚ_p, ℤ_p)`** is [`spaPadic`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Padic.html#TauCeti.PreAdicSpace.spaPadic). Every sheafy pre-adic space has [at most one morphism](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/Padic.html#TauCeti.PreAdicSpace.subsingleton_hom_spaPadic) to it. This uniqueness proves the commuting triangles for `q` and Frobenius, and it will supply the structure map to `Spd(ℚ_p)` in F1.
- **Gluing morphisms into a target with unique maps.** Under this hypothesis, [`nonempty_hom_of_iSup_eq_top`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/PreAdicSpace/GlueMorphisms.html#TauCeti.PreAdicSpace.nonempty_hom_of_iSup_eq_top) turns local morphisms on an open cover into a global one. This is how chart-level maps become maps from `Y` and `X`.
- **The algebraic Witt–θ correspondence.** [`wittVectorHomEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/UniformTilt/Lift.html#TauCeti.Perfectoid.uniformTilt.wittVectorHomEquiv) is natural in `k` and `B`. The field-map naturality of `α_F` and the Frobenius equivariance in F2 will reduce to this naturality.

### Roadmap coverage

- **F0 (partial).** The analytic fixed-field interface is done: `Y` and `X` are analytic, and `𝒪_Y` is a sheaf. The `ℚ_p` structural factorization is also done, with `q` and Frobenius over `Spa(ℚ_p, ℤ_p)`. The chart-morphism interface into the analytic Yoneda-adic category has not begun, and the tree index holds no such category for adic spaces.
- **F1 (partial).** Only the bounded Witt–θ correspondence has landed. It is in ring form, with the integral tilt `B♭⁺` as target rather than a marked untilt of a test space. The affinoid bijection `α_T`, its naturality, the glued diamond isomorphism and field-map naturality are absent.
- **F2–F5 (untouched).** A search of the tree index finds nothing for the Frobenius quotient of `Y^◇`, étale descent, untilt Cartier divisors or coefficient comparisons.

## The frontier

- **The affinoid untilt-product bijection (F1).** This milestone needs `α_T` on affinoid perfectoid tests with marked `ℚ_p`-untilts. That means translating the ring-level correspondence through a marking `A⁺ ≅ (A^{♯,+})^♭`. Marked untilts of Huber pairs now appear in the tree as [`MarkedUntilt`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/MarkedUntilt.html#TauCeti.Perfectoid.MarkedUntilt), but `Spd` of a Tate pair (DiamondsAndVStacks D6) does not.
- **Naturality and gluing of the point bijections (F1).** This milestone needs the tilting slice equivalence and `v`-descent of untilts. It waits on `α_T` and on D6's diamond functor.
- **The chart-morphism interface (F0).** The wandering-window charts and `q` must become morphisms in the analytic Yoneda-adic category. This is blocked on AdicEtaleGeometry A1.16, which does not appear in the tree index.
- **Frobenius equivariance (F2).** The ring-level form `f ↦ f ∘ Frob` follows from the naturality of the Witt–θ correspondence. Frobenius is now known to be a map over `Spa(ℚ_p, ℤ_p)`. The statement on `Y^◇` waits on the F1 product isomorphism.
