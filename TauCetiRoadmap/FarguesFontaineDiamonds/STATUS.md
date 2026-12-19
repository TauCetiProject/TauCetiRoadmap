<!--tauceti-status:v1 {"roadmap":"FarguesFontaineDiamonds","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer F0","remaining":"glue the chart Q_p maps into factorizations of Y and X through Spa(Q_p,Z_p); chart-morphism interface into the analytic Yoneda-adic category","state":"partial"},{"id":"Layer F1","remaining":"affinoid untilt-product bijection on marked-untilt tests, its naturality, the glued diamond isomorphism and field-map naturality","state":"partial"},{"id":"Layer F2","state":"untouched"},{"id":"Layer F3","state":"untouched"},{"id":"Layer F4","state":"untouched"},{"id":"Layer F5","state":"untouched"}],"readme_sha":"9050ee738759278179cac114ef650ab475cc5b751972d49b4dfa64ac9dd58691","roadmap":"FarguesFontaineDiamonds","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: FarguesFontaineDiamonds

This file documents the status of the FarguesFontaineDiamonds roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has begun on the two foundational layers. F0 has the analytic interface for the actual curve and the `ℚ_p`-structure on its period annuli. F1 has its ring-level bounded Witt–θ correspondence. None of the diamond-level statements exist yet: not the product formula, not the Frobenius quotient, not étale descent, not untilt divisors, not derived comparisons.

### Named results

- **The bounded Witt–θ correspondence** — for a perfect ring `k` of characteristic `p` and an untilt `B`, `f ↦ θ_B ∘ W(f)` is a bijection between continuous maps `k → B♭⁺` with `f(ϖ)` a unit of `B♭` and continuous maps `W(k) → B⁺` with `[ϖ]` sent to a unit of `B`; this is the affinoid heart of `Y^◇ ≅ S × Spd(ℚ_p)` ([`continuousWittVectorHomEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/UniformTilt/Lift.html#TauCeti.Perfectoid.uniformTilt.continuousWittVectorHomEquiv)).
- **The continuity criterion on Witt vectors** — for the `(p,[ϖ])`-adic topology, a ring map `W(k) → B⁺` is continuous exactly when the image of `[ϖ]` is topologically nilpotent ([`continuous_iff_isTopologicallyNilpotent_teichmuller`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/UniformTilt/Lift.html#TauCeti.Perfectoid.uniformTilt.continuous_iff_isTopologicallyNilpotent_teichmuller)).
- **Uniqueness of the `ℚ_p`-structure on period annuli** — the structure map `ℚ_p → B^I` is the only continuous ring map, and it carries `ℤ_p` into `B^{I,+}` ([`eq_algebraMap_padic_intervalRing_of_continuous`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/IntervalRing/Padic.html#TauCeti.WittVector.eq_algebraMap_padic_intervalRing_of_continuous)).
- **Analyticity of the curve** — `X` is an analytic adic space when `𝒪_Y` is a sheaf ([`isAnalytic_spaXAdicSpace`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/FarguesFontaine/Adic.html#TauCeti.FarguesFontaine.isAnalytic_spaXAdicSpace)). The same holds for `Y` ([`isAnalytic_spaYAdicSpace`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/FarguesFontaine/Adic.html#TauCeti.FarguesFontaine.isAnalytic_spaYAdicSpace)).
- **`X` is locally affinoid** — every point of `X` lies in the image of an open affinoid of `Y` inside a wandering window, which maps isomorphically onto an open affinoid of `X`; this also assumes `𝒪_Y` is a sheaf ([`isLocallyAffinoid_spaXPreAdicSpace`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/FarguesFontaine/Adic.html#TauCeti.FarguesFontaine.isLocallyAffinoid_spaXPreAdicSpace)).

### Notable definitions and infrastructure

- **The algebraic Witt–θ correspondence** [`wittVectorHomEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/UniformTilt/Lift.html#TauCeti.Perfectoid.uniformTilt.wittVectorHomEquiv) identifies ring maps `k → B♭⁺` with ring maps `W(k) → B⁺`, and is natural in `k` and `B`. Its naturality is what the field-map naturality of `α_F` and the Frobenius equivariance in F2 will reduce to.
- **The structure map `ℤ_p → W(R)`** [`padicIntHom`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/PadicInt.html#TauCeti.WittVector.padicIntHom) is defined for any ring `R` of characteristic `p`. It is natural in `R` and fixed by Witt Frobenius, so Frobenius on `Y` is a map over `ℤ_p`.
- **The `ℚ_p`-algebra structure on `W(O)[1/(p[ϖ])]`** [`instAlgebraPadic`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/IntervalRing/Padic.html#TauCeti.WittVector.IntervalLocalization.instAlgebraPadic) extends to the completions `B^I` by uniform continuity. Each chart thereby becomes a Huber pair over `(ℚ_p, ℤ_p)`, compatibly with restriction to subintervals.

### Roadmap coverage

- **F0 (partial).** The analytic fixed-field interface is proved: `Y` and `X` are analytic, under the hypothesis that `𝒪_Y` is a sheaf. The `ℚ_p` structural factorization exists on each chart ring, but it has not been glued into factorizations of `Y → Spa(ℤ_p,ℤ_p)` and `X → Spa(ℤ_p,ℤ_p)` through `Spa(ℚ_p,ℤ_p)`. The chart-morphism interface into the analytic Yoneda-adic category is untouched.
- **F1 (partial).** Only the bounded Witt–θ correspondence has landed, in ring form, with the integral tilt `B♭⁺` as target rather than a marked untilt. The affinoid bijection `α_T`, naturality in the test space, the glued diamond isomorphism and field-map naturality have not.
- **F2–F5 (untouched).** Nothing has landed for the Frobenius quotient, étale descent, untilt divisors or coefficient comparisons.

## The frontier

- **The glued `ℚ_p` factorization (F0)** — the chart maps `ℚ_p → B^I` need to be assembled into a unique factorization of `Y` and `X` through `Spa(ℚ_p,ℤ_p)`, with `q` and Frobenius lying over it. All the chart-level inputs are now available.
- **The sheaf hypothesis in F0** — analyticity and local affinoidness of `Y` and `X` assume that `𝒪_Y` is a sheaf. The supplied material does not establish whether the AdicSpaces construction discharges this.
- **The affinoid untilt-product bijection (F1)** — this needs `α_T` on affinoid perfectoid test spaces with marked untilts. That requires translating the ring-level correspondence through a marking `A^+ ≅ (A^{♯,+})^♭`, and it is blocked on marked untilts (PerfectoidSpaces P1.22) and `Spd` of a Tate pair (DiamondsAndVStacks D6).
- **The chart-morphism interface (F0)** — this is blocked on the analytic Yoneda-adic category and its comparison functor (AdicEtaleGeometry A1.16), which the roadmap records as absent.
- **Frobenius equivariance (F2)** — the naturality of the Witt–θ correspondence in `k` already gives the ring-level form `f ↦ f ∘ Frob`. The statement on `Y^◇` waits on the F1 product isomorphism.
