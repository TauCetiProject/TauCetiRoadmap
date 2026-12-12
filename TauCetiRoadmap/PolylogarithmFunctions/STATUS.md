<!--tauceti-status:v1 {"roadmap":"PolylogarithmFunctions","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"§3.5: inversion, reflection, distribution and Abel along coherent continued branches, with the independent-branch correction","state":"partial"},{"id":"Layer 4","remaining":"define Lₙ (§4.2), then branch independence, real analyticity, the differential, symmetries, sphere continuity and the trilogarithm","state":"partial"},{"id":"Layer 5","remaining":"define the Bloch–Wigner function D and prove D = L₂, its symmetries, Laplacian, positivity and the five-term relations","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"2182c8caee8af6fa55f1dd7956b42008ddee0dec5335b0ac0dce5faa7a2c743e","roadmap":"PolylogarithmFunctions","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: PolylogarithmFunctions

This file documents the status of the PolylogarithmFunctions roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are done: the principal polylogarithms have their full analytic theory on the cut plane and the closed disc, and the tower's monodromy on `ℂ∖{0,1}` is computed. Layer 3 has all four classical equations on principal domains but not on continued branches. Layers 4 and 5 have only algebraic groundwork: neither `Lₙ` nor the Bloch–Wigner function is defined. Layers 6 and 7 have not begun.

### Named results

- **Monodromy of the polylogarithm tower.** The tower `(Log, Li₁, …, Li_N)` continues along every path in `ℂ∖{0,1}` from 1/2. The fundamental group acts on its values by polynomial automorphisms: the loop about 0 adds `2πi` to `Log`, and the loop about 1 subtracts `2πi·Log^{n−1}/(n−1)!` from `Liₙ`. The two loops differ by `4π²` in `Li₂` ([`polylogBranch_smul`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Polylogarithm/Monodromy.html#TauCeti.Polylog.polylogBranch_smul), [`polylogMonodromy_periph1_inv_periph0_inv_sub_two`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Polylogarithm/Monodromy.html#TauCeti.Polylog.polylogMonodromy_periph1_inv_periph0_inv_sub_two); TauCeti#41885).
- **Bernoulli inversion.** For every natural `n` and `z ∉ [0,1]`, `Liₙ(z) + (−1)ⁿLiₙ(1/z) = −(2πi)ⁿ/n!·Bₙ(1/2 + Log(−z)/2πi)`. Together with the earlier nonpositive case, this covers every integer weight ([`polylog_inversion`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Polylogarithm/Inversion.html#TauCeti.Polylog.polylog_inversion)).
- **Euler's reflection.** For every complex `z`, with no hypothesis, `Li₂(z) + Li₂(1−z) = π²/6 − Log z·Log(1−z)`. It gives `Li₂(1/2)` and the lower boundary value `Li₂(2)` ([`polylog_reflection`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Polylogarithm/Reflection.html#TauCeti.Polylog.polylog_reflection)).
- **Abel's five-term identity.** The principal dilogarithm form holds for `|x| + |y| < 1`, including the `Log(1−x)·Log(1−y)` correction ([`polylog_abel`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Polylogarithm/Abel.html#TauCeti.Polylog.polylog_abel)).
- **Zeta values.** For `n ≥ 2`, `Liₙ(1) = ζ(n)`, and on the unit circle `Liₙ` is Mathlib's exponential zeta function ([`polylog_one_eq_riemannZeta`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Polylogarithm/ClosedDisc.html#TauCeti.Polylog.polylog_one_eq_riemannZeta), [`polylog_exp_eq_expZeta`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Polylogarithm/ClosedDisc.html#TauCeti.Polylog.polylog_exp_eq_expZeta)).

### Notable definitions and infrastructure

- **The branch function on the universal cover**, [`polylogBranch`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Polylogarithm/Monodromy.html#TauCeti.Polylog.polylogBranch). It gives every determination of the tower at once, as a function of a point and a homotopy class of paths. This is the object on which Zagier's branch independence (§4.3) is to be stated.
- **Zagier's Bernoulli coefficients**, [`bernoulliCoeff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Polylogarithm/BernoulliCoeff.html#TauCeti.Polylog.bernoulliCoeff), `cₖ = 2ᵏBₖ/k!`. The cancellation identity proved for them is the algebraic core of single-valuedness, and it now meets an explicit monodromy action.
- **The sphere cross-ratio**, [`crossRatioSphere`](https://taucetiproject.org/docs/TauCeti/Topology/Compactification/OnePoint/CrossRatio/Scalar.html#OnePoint.crossRatioSphere), defined on `OnePoint K` over any field. It is Möbius invariant, and any five distinct points can be moved to `(∞, 0, 1, x, y)`. These are the coordinate steps that will reduce the projective five-term relation to the planar one.

### Roadmap coverage

Layer 1 is done. That includes the disc series in every weight, holomorphy and the Euler recursion on `ℂ∖[1,∞)`, uniform radial integrability, the closed disc, the zeta values and the circle. Layer 2 is done: the tower germ and its continuation, the branch function, the generator monodromy, the polynomial action and the principal jump across `(1,∞)`. Layer 3 is done except §3.5: distribution, inversion, reflection, Abel and the exact values `Li₂(1)`, `Li₂(−1)` and `Li₂(1/2)` are proved, but none of them is yet stated along continued branches. Layer 4 is partial: §4.1 and the cancellation algebra are in place, but `Lₙ` is not defined. Layer 5 is partial: the coordinate algebra of §5.8 is proved (the cross-ratio, Möbius invariance, five-point normalization and the cyclic bracket identity), but `D` and every relation for it are absent. Layers 6 and 7 are untouched. The only estimate so far is the `1/8` check at `Li₂(1/2)`, not the general truncation bound.

## The frontier

- **Zagier's single-valued family (§4.2).** The definition of `Lₙ` and its circle API now have everything they need. Branch independence (§4.3) can then combine the coefficient cancellation with the monodromy formulas that have now landed.
- **Coherent-branch functional equations (§3.5).** Each one-variable equation still has to be propagated along argument paths, with separately initialized logarithm continuations. Abel's equation also needs the two-variable propagation theorem `abel_functionalEquation_continuation`.
- **The Rogers dilogarithm (Layer 6).** It needs only real `Li₂` on `(0,1)`, reflection and Abel's identity, all of which are available. The interval pentagon and the golden-ratio values are the targets.
- **Truncation bounds (§7.1).** The geometric tail bounds for the disc series depend only on §§1.3–1.4, both done, so they can be proved now.
- **The Bloch–Wigner function (§§5.1–5.7).** The function `D`, its identification with `L₂` (which waits on §4.2), and the five-term relation are still to come. After that, the projective form follows from the cross-ratio groundwork already in place.
