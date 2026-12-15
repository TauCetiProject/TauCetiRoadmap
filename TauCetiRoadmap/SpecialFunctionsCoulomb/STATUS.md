<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsCoulomb","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772","ts":"2026-12-13T22:06:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the Whittaker forms of F_ℓ and H⁺_ℓ (1.3) and the cross-product (1.4); F_ℓ, G_ℓ, H^±_ℓ are not yet defined","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"the irregular solution h and its Wronskian (6.2), the connection formulas (6.3), and the series, ε → 0 limit and large-ℓ form of h (6.4)","state":"partial"},{"id":"Layer 7","remaining":"the bound-state condition memLp_coulombEnergyF_iff (7.1)","state":"partial"}],"readme_sha":"58d73e67c514b76cfc484c24033733ade73a3c596a33a80a76c52bb17820bdf9","roadmap":"SpecialFunctionsCoulomb","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772"}-->
# Status: SpecialFunctionsCoulomb

This file documents the status of the SpecialFunctionsCoulomb roadmap up until `ef762a2` (2026-12-13T22:06:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The `(ε, r)` side is well under way. The regular solution `f` is complete (§6.1), with its recurrences, its zero-energy Bessel form and its large-`ℓ` behaviour (part of §6.4). The bound states of Layer 7 are done apart from the square-integrability criterion. On the `(η, ρ)` side only the phase shift and the normalising constant of §1.2 exist. The functions `F_ℓ`, `G_ℓ`, `H^±_ℓ` and the irregular solution `h` have not been defined, so Layers 2 to 5 have not begun.

### Named results

- **Orthonormality of the hydrogenic radial functions** — for fixed `ℓ` and `m, n > ℓ`, [`∫₀^∞ φ_{m,ℓ} φ_{n,ℓ} dr = δ_{mn}`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/Orthonormality.html#TauCeti.integral_hydrogenRadial_mul) (DLMF 33.14.15). The bound states are [the Laguerre form of `f` at `ε = −1/n²`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/BoundState.html#TauCeti.coulombEnergyF_neg_inv_sq_eq_laguerre), identified with Coulomb functions in [`hydrogenRadial_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/BoundState.html#TauCeti.hydrogenRadial_eq).
- **The Kummer form of the regular solution** — for `ε ≠ 0`, [`f(ε, ℓ; r) = (2r)^{ℓ+1} e^{−r/κ} 𝐌(ℓ + 1 − κ, 2ℓ + 2, 2r/κ)`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/RegularSolution.html#TauCeti.coulombEnergyF_eq_kummer) (DLMF 33.14.5). The function is also [jointly real analytic in `(ε, r)`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/RegularSolution.html#TauCeti.analyticOnNhd_coulombEnergyF_joint).
- **The recurrence of `f` in `ℓ`** — [the three-term recurrence](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/Recurrence.html#TauCeti.coulombEnergyF_recurrence) of DLMF 33.17.1, which holds for every real `ε` and `r`. It comes with raising and lowering relations.
- **`f` at zero energy** — [`f(0, ℓ; r) = (2r)^{1/2} J_{2ℓ+1}((8r)^{1/2})`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/Recurrence.html#TauCeti.coulombEnergyF_zero_left) for `r ≥ 0` (DLMF 33.20.1). The modified-Bessel form for `r ≤ 0` is proved as well.
- **The Coulomb phase shift** — [`σ_ℓ(η)`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/PhaseShift.html#TauCeti.coulombPhase_spec) is the continuous phase of `Γ(ℓ + 1 + iη)` that vanishes at `η = 0`. It is [the unique such phase](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/PhaseShift.html#TauCeti.coulombPhase_unique), and [the closed form of `C_ℓ(η)²`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/PhaseShift.html#TauCeti.coulombC_sq) comes with it.

### Notable definitions and infrastructure

- **The regular solution by its series.** [`coulombEnergyF`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/RegularSolution.html#TauCeti.coulombEnergyF) has no junk values. Its coefficients satisfy [a bound that is uniform in `ℓ`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/RegularSolution.html#TauCeti.abs_coulombEnergyCoeff_le). That bound gave the large-`ℓ` asymptotics, and it is the kind of estimate the small-`ε` comparison in §5.2 will need.
- **The coefficients of the series of `h`.** [`coulombEnergyGammaCoeff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/IrregularCoeff.html#TauCeti.coulombEnergyGammaCoeff), [`coulombEnergyBetaCoeff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/IrregularCoeff.html#TauCeti.coulombEnergyBetaCoeff) and [`coulombEnergyDeltaCoeff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/IrregularCoeff.html#TauCeti.coulombEnergyDeltaCoeff) are defined with their recurrences (DLMF 33.19.4–33.19.7). Once `h` exists, they are ready for its power series.
- **The Laguerre measure.** [The first moment of `(L_n^{(α)})²`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Laguerre/Orthogonality.html#Polynomial.integral_id_mul_laguerre_mul_laguerre_laguerreMeasure) against this measure gives the norm of the hydrogenic functions.

### Roadmap coverage

- **Layer 1** is partial. §1.2 is done, and §1.1 is consumed from QuantumFoundations. The Whittaker forms (§1.3) and the cross-product (§1.4) are open: no `F_ℓ`, `G_ℓ` or `H^±_ℓ` appears in the tree.
- **Layer 6** is partial. §6.1 is done. In §6.4, the recurrence and ladder relations of `f`, both zero-energy forms, the large-`ℓ` behaviour of `f` and the coefficients `γ_k`, `β_k`, `δ_k` are proved. Still missing are `h` and its Wronskian (§6.2), the connection formulas (§6.3), and from §6.4 the series of `h`, its limit as `ε → 0` and its behaviour for large `ℓ`.
- **Layer 7** is partial. The Laguerre form (§7.1) and orthonormality (§7.2) are done. The bound-state condition `memLp_coulombEnergyF_iff` is not in the tree.
- **Layers 2, 3, 4 and 5** are untouched.

## The frontier

- **The bound-state condition (§7.1)** — show that `f(ε, ℓ; ·)` is square integrable on `(0, ∞)` exactly when `ε = −1/n²` with `n > ℓ`. This needs the large-argument growth of Kummer's function (SpecialFunctionsConfluent 5.2). For `ε > 0` it also needs the connection with `F_ℓ` from §6.3.
- **The irregular solution `h` and `𝒲{h, f} = 2/π` (§6.2)** — define `coulombEnergyH` from `W_{κ,ℓ+½}` and `M_{κ,ℓ+½}`. The tree has the Wronskian of `𝐌` and `U` ([`wronskian_regularizedHGFun_singleton_kummerU`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hypergeometric/Kummer/Tricomi/Wronskian.html#Complex.wronskian_regularizedHGFun_singleton_kummerU)), but the Whittaker form of SpecialFunctionsConfluent 3.4 was not found under that name.
- **The series of `h` (§6.4)** — the coefficients are in place, so what remains is the Frobenius argument once §6.2 has landed.
- **`F_ℓ`, `G_ℓ`, `H^±_ℓ` and the connection with `f` (§1.3, §6.3)** — QuantumFoundations §9.5 is supposed to supply these definitions, and they are not in the tree. Every result of Layers 1 to 5 waits on them.
- **The recurrences and ladder relations of `F_ℓ` (§2.1)** — these need the contiguous relations of SpecialFunctionsConfluent 4.1. Once §6.3 exists, they could instead be transported from the recurrence of `f` that is already proved.
