# Progress log: GaussQuadratureErrorsAndExtrapolation

An append-only record of what landed on the GaussQuadratureErrorsAndExtrapolation roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"c69ad98b386b7527174daaf7401b21cc5131657a","prs":[53883],"roadmap":"GaussQuadratureErrorsAndExtrapolation","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
## GaussQuadratureErrorsAndExtrapolation: 2026-12-05 to 2026-12-05 (`c69ad98` to `2b41f50`)

The first work on this roadmap completes its Euler–Maclaurin layer. [The Euler–Maclaurin expansion of the composite trapezoidal rule](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IntervalIntegral/TrapezoidalRule/EulerMaclaurin.html#TauCeti.exists_compositeTrapezoid_eulerMaclaurin) now holds on a uniform mesh of any interval: for f of class C²ᵐ⁺² on [a, b], the trapezoidal sum T(h) is the integral plus the Bernoulli boundary terms in h², …, h²ᵐ, plus a mean value remainder B₂ₘ₊₂/(2m+2)! h²ᵐ⁺² (b − a) f⁽²ᵐ⁺²⁾(ξ) with ξ strictly inside (a, b) (TauCeti#53883). Its [periodic case](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IntervalIntegral/TrapezoidalRule/EulerMaclaurin.html#TauCeti.trapezoidal_sub_integral_of_periodic) came with it: for a (b − a)-periodic integrand the boundary terms cancel, so only the remainder is left.

The key step is a [mean value form of the Euler–Maclaurin remainder](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Sum/EulerMaclaurin.html#TauCeti.exists_integral_bernoulli_sub_bernoulliFun_fract_mul_eq). The kernel B₂ₖ − B₂ₖ({x}) has constant sign, so integrating a continuous function against it gives B₂ₖ/(2k)! · N · g(z) for an interior point z. It rests on small facts about the periodic Bernoulli functions, such as their vanishing integral over intervals of integer length. This proves the interior point directly, so it does not use the general interior mean value theorem planned for the Gauss error in Layer 1, which has not landed. Nothing has landed yet for the Gauss, Radau and Lobatto errors, Steklov's theorem, the Romberg tableau or the Clenshaw–Curtis rates.
