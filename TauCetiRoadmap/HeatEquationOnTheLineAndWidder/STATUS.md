<!--tauceti-status:v1 {"roadmap":"HeatEquationOnTheLineAndWidder","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93","ts":"2026-12-14T05:33:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2: continuous data of Gaussian growth, with the equation on (0, 1/(4c)) and joint continuity at t = 0","state":"partial"},{"id":"Layer 2","remaining":"2.2 representation in Tychonoff's class and 2.3 Tychonoff's non-uniqueness series","state":"partial"},{"id":"Layer 3","remaining":"Widder's uniqueness for nonnegative solutions (3.1) and his representation theorem (3.2)","state":"untouched"},{"id":"Layer 4","remaining":"heat polynomials (4.2), nonnegative ancient solutions (4.3) and the Liouville corollary (4.4)","state":"partial"}],"readme_sha":"96086a5e2629b0e72c0bc8048e2d609bd5145c7a0c7f46f4d6b7d012fc89f2fd","roadmap":"HeatEquationOnTheLineAndWidder","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93"}-->
# Status: HeatEquationOnTheLineAndWidder

This file documents the status of the HeatEquationOnTheLineAndWidder roadmap up until `b38e00e` (2026-12-14T05:33:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three milestones are proved: the Gauss–Weierstrass existence theorem for measures of Gaussian growth (1.1), Tychonoff's comparison principle and uniqueness in his class (2.1), and the Appell transform's action on solutions (4.1). Layers 1, 2 and 4 are therefore partial. Widder's theorems (Layer 3), which the ancient-solution results depend on, have not begun.

### Named results

- **Tychonoff's comparison principle** ([`nonpos_of_deriv_le_iteratedDeriv_two_of_le_mul_exp`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/MaximumPrinciple/Parabolic/Tychonoff.html#TauCeti.PDE.nonpos_of_deriv_le_iteratedDeriv_two_of_le_mul_exp)) — a subsolution on `[0, T) × ℝ` that is continuous up to time zero, bounded above by `C exp(a x²)` and nonpositive at time zero is nonpositive everywhere.
- **Uniqueness in Tychonoff's class** ([`eq_of_deriv_sub_iteratedDeriv_two_eq_of_abs_sub_le_mul_exp`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/MaximumPrinciple/Parabolic/Tychonoff.html#TauCeti.PDE.eq_of_deriv_sub_iteratedDeriv_two_eq_of_abs_sub_le_mul_exp)) — two solutions with the same initial values whose difference is bounded by `C exp(a x²)` agree on `[0, T) × ℝ`.
- **The Gauss–Weierstrass integral solves the heat equation** ([`hasDerivAt_gaussWeierstrass`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/HeatKernel/GaussWeierstrass.html#TauCeti.hasDerivAt_gaussWeierstrass)) — if `exp(−c y²)` is `ν`-integrable, then `∫ K_t(x − y) dν(y)` solves `∂ₜu = ∂ₓ²u` on the strip `0 < t < 1/(4c)`. It is [smooth there](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/HeatKernel/GaussWeierstrass.html#TauCeti.contDiffOn_gaussWeierstrass) and obeys the bound `(4πt)^(−1/2) (∫ exp(−c y²) dν) exp(c x²/(1 − 4ct))`.
- **The Appell transform of a solution is a solution** ([`hasDerivAt_appellTransform_of_deriv_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/HeatKernel/AppellTransform.html#TauCeti.hasDerivAt_appellTransform_of_deriv_eq)) — if `u` is `C²` near `(−1/t, x/t)` and solves the equation there, then `K_t(x) u(−1/t, x/t)` solves it at `(t, x)` for `t > 0`. It is the bridge from positive-time to ancient solutions.

### Notable definitions and infrastructure

- **The Gauss–Weierstrass integral of a measure** ([`gaussWeierstrass`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/HeatKernel/GaussWeierstrass.html#TauCeti.gaussWeierstrass)) is the object of Widder's representation theorem. Its derivatives in time and space [can be taken under the integral sign](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/HeatKernel/GaussWeierstrass.html#TauCeti.iteratedFDeriv_gaussWeierstrass), which is what Layer 3's limit arguments will need.
- **The kernel against a Gaussian weight** ([`heatKernel_sub_le_mul_exp`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/HeatKernel/GaussWeierstrass.html#TauCeti.heatKernel_sub_le_mul_exp)) is the pointwise estimate `K_t(x − y) ≤ (4πt)^(−1/2) exp(−c y²) exp(c x²/(1 − 4ct))`. It is the basic inequality behind 1.2, 2.2 and 3.1.
- **The Appell transform** ([`appellTransform`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/HeatKernel/AppellTransform.html#TauCeti.appellTransform)) comes with `Cⁿ` regularity on the image region, preservation of nonnegativity, an [inversion formula](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/HeatKernel/AppellTransform.html#TauCeti.appellTransform_neg_inv), and the checks that it sends `1` to `K_t(x)` and `exp(bx + b²t)` to `K_t(x − 2b)`.

### Roadmap coverage

Layers 1, 2 and 4 are each partial, with one milestone done. In Layer 1, 1.1 is done; 1.2 is open: the Cauchy heat potential of continuous data with `exp(−c y²) g` integrable, its equation on `(0, 1/(4c))` and its joint continuity at `t = 0`. The Cauchy-potential results in the index assume bounded or Hölder data. In Layer 2, 2.1 is done, but 2.2 (representation in Tychonoff's class) and 2.3 (Tychonoff's series) are open; no Tychonoff profile or series appears in the index. In Layer 4, 4.1 is done, while 4.2 (heat polynomials), 4.3 (Widder's representation of nonnegative ancient solutions) and 4.4 (its Liouville corollary) are open. Layer 3 is untouched: neither Widder's uniqueness for nonnegative solutions nor his representation theorem appears.

## The frontier

- **Continuous data of Gaussian growth (1.2)** — split `g` into positive and negative parts and apply 1.1 to each. Continuity of the Cauchy heat potential at `t = 0` still has to be proved for such data. This is the bottleneck for 2.2 and 3.1.
- **Representation in Tychonoff's class (2.2)** — combine 1.2 with the uniqueness theorem to show that `u(t, ·)` is the heat potential of `u(s, ·)` when `t − s < 1/(4a)`. Blocked only on 1.2.
- **Heat polynomials (4.2)** — self-contained: the equation, the moments `∫ K_t(x − y) yⁿ dy = vₙ(t, x)`, the generating function `exp(xz + tz²)` and `vₙ(−1/2, ·) = Heₙ`. The index has variance-parameter Hermite polynomials [`hermiteHeat`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Hermite/Heat.html#TauCeti.hermiteHeat), with an addition formula and a backward heat equation. A reparametrization of them might supply part of this, but that is not established.
- **Tychonoff's example (2.3)** — the series `Σ φ⁽ᵏ⁾(t) x²ᵏ/(2k)!` as a smooth solution on `ℝ²` that vanishes for `t ≤ 0`. It needs Gevrey bounds on `exp(−1/t²)` from Cauchy estimates and is independent of the other layers.
- **Widder's theorems (3.1, 3.2), then ancient solutions (4.3, 4.4)** — 3.1 needs 1.2 and 2.1, and 3.2 adds Prokhorov compactness to 1.1 and 3.1. Once 3.2 is proved, 4.3 follows through the Appell transform, which is now available.
