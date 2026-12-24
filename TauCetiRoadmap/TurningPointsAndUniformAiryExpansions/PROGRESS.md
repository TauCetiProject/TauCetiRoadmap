# Progress log: TurningPointsAndUniformAiryExpansions

An append-only record of what landed on the TurningPointsAndUniformAiryExpansions roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"f2c52426f7c2ebb9b796b6e39458152a3628726c","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#16593"],"roadmap":"TurningPointsAndUniformAiryExpansions","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
## TurningPointsAndUniformAiryExpansions: 2026-12-18 to 2026-12-19 (`f2c5242` to `9c8134d`)

The roadmap's first work is the Langer variable, the change of variable that straightens a simple turning point. For `f(x) = (x − x₀) p(x)` with `p` positive, [`langerZeta`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/TurningPoint/LangerVariable.html#TauCeti.langerZeta) is defined by `(2/3) ζ^{3/2} = ∫_{x₀}^x f^{1/2}` to the right of `x₀` and by the mirror formula to the left. The headline is Olver's Lemma 3.1 ([`exists_langerZeta_eq_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/TurningPoint/LangerVariable.html#TauCeti.exists_langerZeta_eq_mul)): `ζ(x) = (x − x₀) h(x)` with `h` positive and `Cⁿ` whenever `p` is, so that [`ζ` is `C^{n+1}`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/TurningPoint/LangerVariable.html#TauCeti.contDiffOn_langerZeta), and is `C³` in the roadmap's case where `p` is `C²` (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/16593).

The same file proves the rest of the defining specification: `ζ` vanishes at the turning point, is strictly increasing, has [positive derivative](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/TurningPoint/LangerVariable.html#TauCeti.deriv_langerZeta_pos), and solves [`ζ (dζ/dx)² = f`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/TurningPoint/LangerVariable.html#TauCeti.langerZeta_mul_deriv_sq). It also checks the linear case: `f = c (x − x₀)` gives `ζ = c^{1/3} (x − x₀)`. The rest of Layer 2 has not landed yet: the coefficient `ψ` of the transformed equation, the error density and the transformed equation itself.
