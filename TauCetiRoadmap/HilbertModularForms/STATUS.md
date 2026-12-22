<!--tauceti-status:v1 {"roadmap":"HilbertModularForms","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e","ts":"2026-12-16T01:44:11Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the polydisc Cauchy derivative bounds stated on ℍ^Σ (0.2); a general Cauchy inequality on polydiscs of Fin n → ℂ exists","state":"partial"},{"id":"Layer 1","remaining":"Γ₀(𝔫)_𝔟 inside GL₂⁺(F), Γ₁ and Γ(𝔫), the generalized lattice index, the cusp–class-group bijection and cusp count, narrow representatives","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"b1c254651c647a7a917f15ae4422bf7ce9389bc7b6d614ddea0cf6f7c9e7684c","roadmap":"HilbertModularForms","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e"}-->
# Status: HilbertModularForms

This file documents the status of the HilbertModularForms roadmap up until `ec0b239` (2026-12-16T01:44:11Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is complete except for one analytic estimate. Hilbert upper half-space, the action of `GL₂⁺(F)`, holomorphy, and the slash in both the arithmetic and the unitary normalization are all in place. What remains is the polydisc Cauchy bounds stated on `ℍ^Σ`. A general Dedekind-domain library provides `GL₂(K)` versions of several Layer 1 facts, but no milestone of Layers 1–11 has been stated for the roadmap's own groups `Γ₀(𝔫)_𝔟 ⊆ GL₂⁺(F)`. There are no Fourier expansions, spaces of forms, Hecke operators or newforms yet.

### Named results

- **Comparison of the two slash normalizations**: the arithmetic slash is the unitary slash times `N(det γ)^((k₀−2)/2)` ([`slash_eq_smul_unitarySlash`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Hilbert/UnitarySlash.html#TauCeti.HilbertModularForm.slash_eq_smul_unitarySlash)). On subgroups with integral unit determinants the two laws define the same invariant functions ([`forall_slash_eq_self_iff_forall_unitarySlash_eq_self`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Hilbert/UnitarySlash.html#TauCeti.HilbertModularForm.forall_slash_eq_self_iff_forall_unitarySlash_eq_self)).
- **The cocycle identity for the slash**: the multiplier `∏_w σ_w(det γ)^(k_w+m_w−1) j(σ_w γ, z_w)^(−k_w)` satisfies the cocycle relation, which makes the slash a right action in arbitrary, possibly nonparallel, weight ([`slashFactor_mul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Hilbert/Slash.html#TauCeti.HilbertModularForm.slashFactor_mul)).
- **Action of scalar matrices**: a scalar `a ∈ F^×` acts by `N(a)^(k₀−2)` with the signed norm, not the absolute one ([`slash_scalar`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Hilbert/Slash.html#TauCeti.HilbertModularForm.slash_scalar)).
- **Comparison with the one-variable slash**: on a product of functions of one variable, the slash is the product of Mathlib's one-variable weight-`k_w` slashes times `∏_w σ_w(det γ)^(m_w)` ([`slash_prod_apply`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Hilbert/Slash.html#TauCeti.HilbertModularForm.slash_prod_apply)).
- **The two notions of holomorphy agree**: complex differentiability of the coordinatewise extension on the open polyhalf-plane is the same as holomorphy on the product complex manifold ([`isHolomorphic_iff_mdifferentiable`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Hilbert/Holomorphy.html#TauCeti.HilbertModularForm.isHolomorphic_iff_mdifferentiable)).

### Notable definitions and infrastructure

- **Weights** ([`Weight`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Hilbert/Slash.html#TauCeti.HilbertModularForm.Weight)): an integer at each infinite place, all of the same parity, with maximum `k₀` and defects `m_w = (k₀ − k_w)/2`.
- **Holomorphy and Fourier exponentials** ([`IsHolomorphic`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Hilbert/Holomorphy.html#TauCeti.HilbertModularForm.IsHolomorphic), [`expTrace`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Hilbert/Holomorphy.html#TauCeti.HilbertModularForm.expTrace)): holomorphy is closed under the ring operations and under both slashes. The exponentials `e(Tr(μz))` are holomorphic, and Fourier expansion will be built from them.
- **The weighted height** ([`weightedHeight`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Hilbert/UnitarySlash.html#TauCeti.HilbertModularForm.weightedHeight)): the function `|f(z)| ∏_w Im(z_w)^(k_w/2)`. It is translated by the unitary slash and preserved by any unit-determinant matrix that fixes `f`. It is the function `φ_f` from which the Hecke bound of §3.3 starts.

### Roadmap coverage

**Layer 0 is partial, and the gap is narrow.** Three of its four parts are done:
- the domain and the action (0.1);
- the arithmetic slash (0.3);
- the unitary normalization (0.4), with the agreement of the two normalizations on unit determinants.

In holomorphy (0.2), closure under locally uniform limits is covered by a general theorem ([`TendstoLocallyUniformlyOn.differentiableOn_of_locallyCompactSpace`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UniformLimit.html#TendstoLocallyUniformlyOn.differentiableOn_of_locallyCompactSpace)). A Cauchy inequality for Taylor coefficients on polydiscs in `Fin n → ℂ` also exists ([`DifferentiableOn.norm_mvTaylorCoeff_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/PowerSeries/Polydisc.html#DifferentiableOn.norm_mvTaylorCoeff_le)). What 0.2 still lacks is the derivative bounds on `ℍ^Σ`.

**Layer 1 is partial, through general ingredients only.** The component groups [`Gamma0Component`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Level/Component.html#TauCeti.Gamma0Component) live in `GL₂(K)` and have unit determinants. For them the library proves:
- their description as stabilizers of `A ⊕ 𝔞 ⊇ A ⊕ 𝔞𝔫`;
- [commensurability](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Level/Commensurable.html#TauCeti.Gamma0Component.commensurable);
- transport between components by `diag(1, x)`;
- the translation lattice `𝔞⁻¹` at `∞`;
- [finitely many cusps](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Level/Cusp/Basic.html#TauCeti.Gamma0Component.finite_orbitRel_quotient).

None of this is restricted to totally positive determinants. Layer 1 still lacks the generalized lattice index, `Γ₁` and `Γ(𝔫)`, the bijection between cusps and the class group, the cusp count, and narrow representatives.

**Layer 2 is untouched**, apart from a coefficient-level Koecher support lemma ([`bounded_cusp_support_is_positive`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Hilbert/Koecher.html#TauCeti.HilbertCusp.bounded_cusp_support_is_positive)).

**Layers 3–11 are untouched.**

## The frontier

- **Cauchy bounds on `ℍ^Σ` (0.2)**: transport the polydisc Cauchy inequality from `Fin n → ℂ` to functions indexed by the infinite places, in the derivative form `|∂^α f(z)| ≤ M ∏_w α_w!/r_w^(α_w)`. This closes Layer 0.
- **The groups `Γ_𝔟` and `Γ₀(𝔫)_𝔟` (1.1–1.3)**: intersect the existing component groups with `GL₂⁺(F)` and restate stabilizers, commensurability and component transport there. The remaining pieces are `Γ₁`, `Γ(𝔫)`, the determinant sequences and the generalized index. The index uses KTheoryLowDegrees §5.4.
- **Cusps and their count (1.4)**: prove that the cusps of `Γ_𝔟` are in bijection with the class group, then prove the formula `#C(Γ₀(𝔫)_𝔟) = h_F Σ_{𝔞∣𝔫} #((𝒪_F/𝔤_𝔞)^×/U_𝔞)`. Finiteness of the cusps and the translation lattice at `∞` are already available in the general setting.
- **Fourier expansion and Koecher's principle (2.1–2.2)**: the exponentials are ready, and the support lemma already holds the combinatorial core of Koecher's argument. What remains is the expansion of a periodic holomorphic function and the growth argument that connects it to that lemma.
- **The Hecke bound (3.3)**: the weighted height and its invariance are in place. The bound itself needs the Layer 2 spaces and the Siegel sets of §3.1.
