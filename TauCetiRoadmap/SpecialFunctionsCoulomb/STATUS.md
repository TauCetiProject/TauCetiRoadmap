<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsCoulomb","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2","ts":"2026-12-23T00:09:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the cross-product 1.4; the consumed core's equation, Wronskian 𝒲{G,F} = 1 and asymptotics at infinity are not in the tree","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"G_ℓ and the logarithmic series of H^±_ℓ at the origin (3.2) and the case η = 0 (3.3)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"G_ℓ through h and s, c (6.3); the series of h, its ε → 0 limit and large-ℓ form (6.4)","state":"partial"},{"id":"Layer 7","remaining":"the bound-state condition memLp_coulombEnergyF_iff (7.1)","state":"partial"}],"readme_sha":"58d73e67c514b76cfc484c24033733ade73a3c596a33a80a76c52bb17820bdf9","roadmap":"SpecialFunctionsCoulomb","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2"}-->
# Status: SpecialFunctionsCoulomb

This file documents the status of the SpecialFunctionsCoulomb roadmap up until `5bfb6b7` (2026-12-23T00:09:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Both families of functions now exist and are linked by DLMF 33.16.1. On the `(ε, r)` side, the regular solution `f` is complete, the irregular solution `h` has its Wronskian, and the bound states are orthonormal. On the `(η, ρ)` side, `F_ℓ`, `G_ℓ` and `H^±_ℓ` are defined with their Whittaker forms, and `F_ℓ` has its power series. Layers 2, 4 and 5 (recurrences in `ℓ`, integrals, large `ρ`) have not begun.

### Named results

- **Orthonormality of the hydrogenic radial functions**: for fixed `ℓ` and `m, n > ℓ`, [`∫₀^∞ φ_{m,ℓ} φ_{n,ℓ} dr = δ_{mn}`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/Orthonormality.html#TauCeti.integral_hydrogenRadial_mul) (DLMF 33.14.15). The bound states are [the Laguerre form of `f` at `ε = −1/n²`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/BoundState.html#TauCeti.coulombEnergyF_neg_inv_sq_eq_laguerre).
- **The Wronskian of `h` and `f`**: [`h f′ − h′ f = 2/π`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/Irregular/Basic.html#TauCeti.wronskian_coulombEnergyH_coulombEnergyF) for `ε ≠ 0` and `r ≠ 0` (DLMF 33.14.16). It excludes only the junk values of `h` at `r > 0`, `ε = −1/n²`, `n > ℓ`.
- **The regular Coulomb wave through `f`**: [`F_ℓ(η, ρ) = (2ℓ + 1)! C_ℓ(η)/(−2η)^{ℓ+1} · f(1/η², ℓ; −ηρ)`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/Connection.html#TauCeti.coulombF_eq_coulombEnergyF) for `η ≠ 0` (DLMF 33.16.1).
- **The power series of `F_ℓ`**: [`F_ℓ(η, ρ) = C_ℓ(η) ∑_{k ≥ ℓ+1} A^ℓ_k(η) ρ^k`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/PowerSeries.html#TauCeti.hasSum_coulombF) for every real `ρ` (DLMF 33.6.1). It gives [`F_ℓ ∼ C_ℓ ρ^{ℓ+1}` as `ρ → 0`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/PowerSeries.html#TauCeti.isEquivalent_coulombF_nhds_zero).
- **The recurrence of `f` in `ℓ`**: [the three-term recurrence](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/Recurrence.html#TauCeti.coulombEnergyF_recurrence) of DLMF 33.17.1 holds for every real `ε` and `r`. It comes with raising and lowering relations.

### Notable definitions and infrastructure

- **The Coulomb waves.** [`coulombF`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/Wave.html#TauCeti.coulombF), `G_ℓ` and `H^±_ℓ` are defined from Kummer's and Tricomi's functions, are proved real and analytic, and are written through Whittaker functions, for example [`H⁺_ℓ` through `W`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/Wave.html#TauCeti.coulombHPlus_eq_whittakerW).
- **Frobenius series for entire solutions.** [An entire solution of `z w″ + b w′ + (c + d z) w = 0` is its Frobenius series at the exponent `0`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Complex/RegularSingularPoint.html#TauCeti.hasSum_mul_pow_of_ode) when `b` is not a nonpositive integer. It gave both power series, and the series of `h` will need the same kind of argument.
- **The coefficients of the series of `h`.** [`coulombEnergyDeltaCoeff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/Irregular/Coeff.html#TauCeti.coulombEnergyDeltaCoeff) and its companions `γ_k`, `β_k` are defined with their recurrences (DLMF 33.19.4–33.19.7).

### Roadmap coverage

- **Layer 1** is partial. §1.2 and the Whittaker forms of §1.3 are done. The cross-product of §1.4 is open. From the consumed core of §1.1, the realness of the waves is proved, but the equation, `𝒲{G_ℓ, F_ℓ} = 1` and the behaviour at infinity were not found in the tree.
- **Layer 3** is partial. §3.1 is done, including the behaviour of `F_ℓ` and `F′_ℓ` at the origin. The behaviour of `G_ℓ` at the origin and the logarithmic series of `H^±_ℓ` (§3.2) are open, and so is the case `η = 0` (§3.3).
- **Layer 6** is partial. §6.1 is done, and so is the Wronskian of §6.2. In §6.3 only the connection of `F_ℓ` with `f` is proved: `G_ℓ` through `h` is open, and `s` and `c` are not defined. In §6.4 the recurrence of `f`, both zero-energy forms of `f` and the coefficients are proved. The series of `h`, its limit as `ε → 0` and its large-`ℓ` form are open.
- **Layer 7** is partial. §7.2 and the Laguerre form of §7.1 are done. The criterion `memLp_coulombEnergyF_iff` is not in the tree.
- **Layers 2, 4 and 5** are untouched.

## The frontier

- **The series of `h` (§6.4).** The Wronskian and the coefficients are both in place now. What remains is the Frobenius argument at the exponents `−ℓ` and `ℓ + 1`, with `δ₀` read off from the logarithmic series of `U`.
- **The recurrences and ladder relations (§2.1).** For `F_ℓ` they can now be transported from the recurrence of `f` through DLMF 33.16.1. For `G_ℓ` and `H^±_ℓ` they still need either the contiguous relations of SpecialFunctionsConfluent 4.1 or the connection of `G_ℓ` with `h`. The cross-product (§1.4) and the continued fraction (§2.2) depend on it.
- **`η = 0` (§3.3).** Kummer's second transformation is in the tree, as [`exp_neg_mul_kummer_two_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Kummer/SecondTransformation.html#Complex.exp_neg_mul_kummer_two_mul), and so is [`sphericalBesselJ`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Spherical/Basic.html#Complex.sphericalBesselJ). `F_ℓ(0, ρ) = ρ𝗃_ℓ(ρ)` looks close.
- **`G_ℓ` through `h` (DLMF 33.16.2).** The proof needs `𝒲{G_ℓ, F_ℓ} = 1` and the behaviour of `G_ℓ` at infinity, which belong to the consumed core of QuantumFoundations §9.5. Neither was found in the tree.
- **The bound-state condition (§7.1).** Square integrability of `f(ε, ℓ; ·)` exactly at `ε = −1/n²`, `n > ℓ`, needs the large-argument growth of Kummer's function (SpecialFunctionsConfluent 5.2). For `ε > 0` it also needs the behaviour of `F_ℓ` at infinity.
