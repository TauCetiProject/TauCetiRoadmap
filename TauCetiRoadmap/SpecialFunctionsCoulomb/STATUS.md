<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsCoulomb","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20","ts":"2026-12-29T21:58:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the cross-product 1.4; the consumed core's equation, Wronskian 𝒲{G,F} = 1 and asymptotics at infinity are not in the tree","state":"partial"},{"id":"Layer 2","remaining":"minimality of F_ℓ in ℓ, the continued fraction for F′_ℓ/F_ℓ and Barnett's formulas (2.2)","state":"partial"},{"id":"Layer 3","remaining":"the logarithmic series of H^±_ℓ (3.2); the large-ℓ forms of 3.3","state":"partial"},{"id":"Layer 4","remaining":"the expansion of F_ℓ in spherical Bessel functions (4.2)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"G_ℓ through h and s, c (6.3); the series of h, its ε → 0 limit and large-ℓ form (6.4)","state":"partial"},{"id":"Layer 7","remaining":"the bound-state condition memLp_coulombEnergyF_iff (7.1)","state":"partial"}],"readme_sha":"58d73e67c514b76cfc484c24033733ade73a3c596a33a80a76c52bb17820bdf9","roadmap":"SpecialFunctionsCoulomb","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
# Status: SpecialFunctionsCoulomb

This file documents the status of the SpecialFunctionsCoulomb roadmap up until `e2c8ac2` (2026-12-29T21:58:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Both families of Coulomb functions exist, and DLMF 33.16.1 connects them. On the `(η, ρ)` side, `F_ℓ`, `G_ℓ` and `H^±_ℓ` now have their recurrences in `ℓ`, their behaviour at the origin and at `η = 0`, Euler's and Laplace's integrals and the Bessel expansions of `F_ℓ`. On the `(ε, r)` side, `f` is complete, `h` has its Wronskian with `f`, and the bound states are orthonormal. Layer 5 (large `ρ` and large `|η|`) has not begun. Every other layer is partial.

### Named results

- **Orthonormality of the hydrogenic radial functions** — for fixed `ℓ` and `m, n > ℓ`, [`∫₀^∞ φ_{m,ℓ} φ_{n,ℓ} dr = δ_{mn}`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/Orthonormality.html#TauCeti.integral_hydrogenRadial_mul) (DLMF 33.14.15).
- **The Wronskian of `h` and `f`** — [`h f′ − h′ f = 2/π`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/Irregular/Basic.html#TauCeti.wronskian_coulombEnergyH_coulombEnergyF) for `ε ≠ 0`, `r ≠ 0`, excluding only the junk values of `h` (DLMF 33.14.16).
- **The recurrence and ladder relations in `ℓ`** — the Coulomb waves satisfy [the three-term recurrence](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/Ladder.html#TauCeti.coulomb_recurrence) and [the ladder relations](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/Ladder.html#TauCeti.hasDerivAt_coulomb_ladder) of DLMF 33.4.2–33.4.4.
- **Euler's integral for `F_ℓ`** — [`F_ℓ` is an integral over `[0, 1]`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/IntegralRepresentation.html#TauCeti.coulombF_eq_integral) of `e^{−2iρt} t^{ℓ+iη}(1 − t)^{ℓ−iη}` for every real `ρ` (DLMF 33.7.1). Its companion, the Laplace integral for `H⁻_ℓ` (33.7.2), is also proved.
- **The expansions of `F_ℓ` in `I_k` and `J_k`** — for [`η > 0`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/BesselExpansion.html#TauCeti.hasSum_coulombF_besselI) and for [`η < 0`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/BesselExpansion.html#TauCeti.hasSum_coulombF_besselJ) (DLMF 33.9.3–33.9.4). The attractive case carries the sign `(−1)^{k+1}` that DLMF omits.

### Notable definitions and infrastructure

- **The Coulomb waves.** [`coulombF`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/Wave.html#TauCeti.coulombF), `G_ℓ` and `H^±_ℓ` are built from Kummer's and Tricomi's functions, with Whittaker forms such as [`H⁺_ℓ` through `W`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/Wave.html#TauCeti.coulombHPlus_eq_whittakerW). [The connection of `F_ℓ` with `f`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/Connection.html#TauCeti.coulombF_eq_coulombEnergyF) (DLMF 33.16.1) lets results pass between the two sets of variables.
- **Frobenius series for entire solutions.** [An entire solution of `z w″ + b w′ + (c + d z) w = 0` is its Frobenius series](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Complex/RegularSingularPoint.html#TauCeti.hasSum_mul_pow_of_ode). The series of `h` will need the same kind of argument.
- **Pincherle's theorem.** [`pincherle`](https://taucetiproject.org/docs/TauCeti/Algebra/ContinuedFractions/Pincherle.html#TauCeti.pincherle) links the convergence of a continued fraction to minimal solutions of its recurrence. It is what §2.2 needs.

### Roadmap coverage

- **Layer 1** is partial. §1.2 and §1.3 are done. The cross-product of §1.4 is open. From the consumed core of §1.1, realness is proved. The equation for `F_ℓ`, `G_ℓ`, `H^±_ℓ`, `𝒲{G_ℓ, F_ℓ} = 1` and the behaviour at infinity are not in the tree.
- **Layer 2** is partial. §2.1 is done. §2.2 (minimality, the continued fraction, Barnett's formulas) is open.
- **Layer 3** is partial. §3.1 is done, including the Gauss-sum form of the coefficients. In §3.2 the leading behaviour of `G_ℓ`, `H^±_ℓ` and their derivatives is done, but the logarithmic series of `H^±_ℓ` is open. §3.3 is done except for the large-`ℓ` forms, which the roadmap states only in prose.
- **Layer 4** is partial. §4.1 and §4.3 are done. The expansion in spherical Bessel functions (§4.2) is open.
- **Layer 5** is untouched.
- **Layer 6** is partial. §6.1 and the Wronskian of §6.2 are done. In §6.3 only the connection of `F_ℓ` with `f` is proved: `G_ℓ` through `h` is open, and `s` and `c` are not defined. In §6.4 the series of `h`, its limit as `ε → 0` and its large-`ℓ` form are open.
- **Layer 7** is partial. §7.2 and the Laguerre form are done. The criterion `memLp_coulombEnergyF_iff` is not in the tree.

## The frontier

- **The cross-product (§1.4).** The ladder relations are now in place. The proof also needs `𝒲{G_ℓ, F_ℓ} = 1`, which belongs to the consumed core and is not in the tree. It could be derived from [the Wronskian of `𝐌` and `U`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Kummer/Tricomi/Wronskian.html#Complex.wronskian_regularizedHGFun_singleton_kummerU), which is.
- **The expansion in spherical Bessel functions (§4.2).** The case `η = 0` of this expansion, `F_ℓ(0, ρ) = ρ𝗃_ℓ(ρ)`, is proved. What remains is the coefficients `a_k` and the series itself.
- **The continued fraction for `F′_ℓ/F_ℓ` (§2.2).** Pincherle's theorem and the recurrence are both available. What remains is minimality of `ℓ ↦ F_ℓ`, through `F_{ℓ+1}/F_ℓ ∼ ρ/(2ℓ)`.
- **The logarithmic series of `H^±_ℓ` (§3.2).** This needs the logarithmic series of `U` at integer `b` (DLMF 13.2.9). The tree has the integer-`b` form of `U` as a parameter derivative, but nothing found states 13.2.9 itself.
- **The series of `h` and `G_ℓ` through `h` (§6.3–6.4).** The coefficients and the Wronskian are ready, and the Frobenius argument at the exponents `−ℓ` and `ℓ + 1` remains. DLMF 33.16.2 also needs the behaviour of `G_ℓ` at infinity, which is not in the tree.
