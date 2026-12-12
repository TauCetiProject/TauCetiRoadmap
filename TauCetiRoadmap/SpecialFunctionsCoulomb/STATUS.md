<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsCoulomb","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the Whittaker forms of F_ℓ and H⁺_ℓ (1.3) and the cross-product of consecutive orders (1.4)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"the irregular solution h and its Wronskian (6.2), connection formulas with F_ℓ, G_ℓ (6.3), recurrences, series of h and ε = 0 (6.4)","state":"partial"},{"id":"Layer 7","state":"unassessed"}],"readme_sha":"58d73e67c514b76cfc484c24033733ade73a3c596a33a80a76c52bb17820bdf9","roadmap":"SpecialFunctionsCoulomb","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: SpecialFunctionsCoulomb

This file documents the status of the SpecialFunctionsCoulomb roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two targets are complete. The first is the phase shift and normalising constant of Layer 1 (§1.2). The second is the regular solution `f(ε, ℓ; r)` and the product `A(ε, ℓ)` that open Layer 6 (§6.1). None of the functions `F_ℓ`, `G_ℓ`, `H^±_ℓ` of `(η, ρ)` is used here yet, so Layers 2 to 5 have not begun. The bound states of Layer 7 are not assessed in this report.

### Named results

- **The Coulomb phase shift** — [`σ_ℓ(η)`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/PhaseShift.html#TauCeti.coulombPhase_spec) is continuous in `η`, vanishes at `η = 0`, and satisfies `Γ(ℓ + 1 + iη) = |Γ(ℓ + 1 + iη)| e^{iσ_ℓ(η)}`. It is also [the unique phase with these properties](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/PhaseShift.html#TauCeti.coulombPhase_unique), and so it is the `σ_ℓ` that QuantumFoundations §9.5 specifies.
- **The closed form of `C_ℓ(η)²`** — for `η ≠ 0`, [`C_ℓ(η)² = 4^ℓ · 2πη/(e^{2πη} − 1) · ∏_{k=1}^{ℓ}(η² + k²)/((2ℓ + 1)!)²`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/PhaseShift.html#TauCeti.coulombC_sq) (DLMF 33.2.6). It comes with [the ratio `C_{ℓ+1}/C_ℓ`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/PhaseShift.html#TauCeti.coulombC_succ).
- **The Kummer form of the regular solution** — for `ε ≠ 0`, [`f(ε, ℓ; r) = (2r)^{ℓ+1} e^{−r/κ} 𝐌(ℓ + 1 − κ, 2ℓ + 2, 2r/κ)`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/RegularSolution.html#TauCeti.coulombEnergyF_eq_kummer) (DLMF 33.14.5). [The Whittaker form](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/RegularSolution.html#TauCeti.coulombEnergyF_eq_whittakerM) of DLMF 33.14.4, which the roadmap asks for only in prose, is proved as well.
- **Joint analyticity of `f`** — [`f(ε, ℓ; r)` is real analytic in `(ε, r)` on `ℝ²`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/RegularSolution.html#TauCeti.analyticOnNhd_coulombEnergyF_joint). This is the property that lets scattering states and bound states be treated as one family.
- **The Gamma form of `A(ε, ℓ)`** — for `ε ≠ 0`, [`A(ε, ℓ) = Γ(1 + ℓ + κ)/Γ(κ − ℓ) · κ^{−2ℓ−1}`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/RegularSolution.html#TauCeti.coulombEnergyA_eq_gamma) (DLMF 33.14.12). [It vanishes exactly at `ε = −1/n²` with `1 ≤ n ≤ ℓ`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/RegularSolution.html#TauCeti.coulombEnergyA_eq_zero_iff).

### Notable definitions and infrastructure

- **The regular solution by its series.** [`coulombEnergyF`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/RegularSolution.html#TauCeti.coulombEnergyF) is `r^{ℓ+1}` times the entire function `∑ α_k r^k`, so it has no junk values. A uniqueness theorem identifies [any entire solution of the reduced equation](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/RegularSolution.html#TauCeti.eq_coulombEnergyFReduced_of_ode) with the right value at `0` as this function. That is the tool §6.3 and §7.1 will need to match `f` against other closed forms.
- **The phase shift by Weierstrass's product.** [`coulombPhase`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Coulomb/PhaseShift.html#TauCeti.coulombPhase) is the continuous phase, not the principal argument. The definition gives the step in `ℓ`, oddness in `η` and continuity directly.
- **Analyticity of dominated series in several variables.** [A series of holomorphic functions of finitely many complex variables, dominated by a summable series of constants, is analytic](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/CauchyIntegralPolydisc.html#TauCeti.analyticOnNhd_tsum_of_summable_norm). This general lemma gave the joint analyticity of `f`, and it will serve other parameter-dependent series.

### Roadmap coverage

- **Layer 1** is partial. §1.2 is done, including all of its elementary properties. §1.1 is consumed from QuantumFoundations rather than proved here. The Whittaker forms of §1.3 and the cross-product of §1.4 are open.
- **Layer 6** is partial. §6.1 is done, with more than it asks for (the Whittaker form and the behaviour at the origin are both proved). Nothing has landed for `h`, the Wronskians, the connection formulas, the recurrences or `ε = 0` (§6.2–§6.4).
- **Layers 2, 3, 4 and 5** are untouched.
- **Layer 7** is unassessed. No bound-state results reached the material this report draws on, so its state is not established here.

## The frontier

- **Connecting `f` with `F_ℓ` (§6.3, DLMF 33.16.1)** — both `C_ℓ(η)` and `f` are now available. What is missing is `F_ℓ` as a definition this roadmap can use, from QuantumFoundations §9.5, together with the Kummer form at `κ = iη`.
- **The irregular solution `h` and `𝒲{h, f} = 2/π` (§6.2)** — define `coulombEnergyH` through the Whittaker functions `W_{κ,ℓ+½}` and `M_{κ,ℓ+½}`, using the `coulombKappa` that is already in place. This needs the `M`–`W` Wronskian of SpecialFunctionsConfluent 3.4.
- **The Whittaker forms of `F_ℓ` and `H⁺_ℓ` (§1.3)** — these finish Layer 1 apart from the cross-product. They need the same §9.5 definitions, the phase shift and constant above, and Kummer's transformation.
- **The recurrence of `f` and the case `ε = 0` (§6.4)** — the three-term recurrence in `ℓ` should follow from the series. The Bessel form `f(0, ℓ; r) = (2r)^{1/2} J_{2ℓ+1}((8r)^{1/2})` needs SpecialFunctionsBessel.
- **The recurrences and ladder relations in `ℓ` (§2.1)** — these open Layer 2 and are a prerequisite for the cross-product of §1.4. They need the contiguous relations of SpecialFunctionsConfluent 4.1.
