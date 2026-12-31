<!--tauceti-status:v1 {"roadmap":"WienerChaosAndMalliavinCalculus","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8","ts":"2026-12-29T08:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Hermite product Φₐ in the chaos of order |a|, and Hermite products dense in all of gaussianL2 along a Hilbert basis","state":"partial"},{"id":"Layer 3","remaining":"the chaos expansion with unique symmetric kernels (§3.2) and the product formula (§3.3)","state":"partial"},{"id":"Layer 4","remaining":"§4.5: DF = 0 forces F constant, and the indicator criterion P(A) ∈ {0, 1}","state":"partial"},{"id":"Layer 5","remaining":"product rules (§5.2), elementary processes and the Skorokhod isometry (§5.3), the chaos form of δ","state":"partial"},{"id":"Layer 6","remaining":"Mehler, positivity, Lᵖ contraction, L = −δD, L on cylinders, commutation D P_t = e⁻ᵗP_t D, log-Sobolev, Nelson, moment equivalence","state":"partial"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"31295916b589ec7e9aeaec13bdd3cb0c2920c6b1f66c74d69a4f8aa47d70761d","roadmap":"WienerChaosAndMalliavinCalculus","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8"}-->
# Status: WienerChaosAndMalliavinCalculus

This file documents the status of the WienerChaosAndMalliavinCalculus roadmap up until `6eb5ff9` (2026-12-29T08:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. The chaos decomposition, multiple integrals with their isometry, and the closed Malliavin derivative with its chaos description and Poincaré inequality are in place. Layers 2–6 are partial, the divergence having just begun. Mehler's formula, L = −δD and the functional inequalities are missing. The Brownian realization of Layer 7 has not begun.

### Named results

- **The Wiener–Itô decomposition** — every square-integrable functional of W is the L² sum of its chaos components ([`IsIsonormal.closure_iSup_wienerChaos`](https://taucetiproject.org/docs/TauCeti/Probability/Malliavin/Decomposition.html#TauCeti.IsIsonormal.closure_iSup_wienerChaos), [`IsIsonormal.hasSum_chaosProj`](https://taucetiproject.org/docs/TauCeti/Probability/Malliavin/Decomposition.html#TauCeti.IsIsonormal.hasSum_chaosProj)). The same holds for functionals with values in a real Hilbert space ([`IsIsonormal.hasSum_starProjection_vectorChaos`](https://taucetiproject.org/docs/TauCeti/Probability/Malliavin/VectorChaos.html#TauCeti.IsIsonormal.hasSum_starProjection_vectorChaos)).
- **Multiple Wiener–Itô integrals** — for W indexed by L²(μ) with μ σ-finite, there is exactly one family I_q sending h^⊗q to :W(h)^q: ([`IsIsonormal.existsUnique_isMultipleWienerIntegral`](https://taucetiproject.org/docs/TauCeti/Probability/Malliavin/MultipleIntegral.html#TauCeti.IsIsonormal.existsUnique_isMultipleWienerIntegral)). It satisfies E[I_q(f) I_q(g)] = q!⟪f, g⟫ on symmetric kernels ([`IsMultipleWienerIntegral.inner_eq`](https://taucetiproject.org/docs/TauCeti/Probability/Malliavin/MultipleIntegral.html#TauCeti.IsMultipleWienerIntegral.inner_eq)) and maps them onto the chaos of order q.
- **The chaos description of 𝔻¹,² and the Gaussian Poincaré inequality** — F ∈ 𝔻¹,² exactly when ∑ₙ n‖JₙF‖² < ∞, and that sum is then E‖DF‖² ([`IsIsonormal.mem_sobolev12_iff`](https://taucetiproject.org/docs/TauCeti/Probability/Malliavin/Chaos/Derivative.html#TauCeti.IsIsonormal.mem_sobolev12_iff)). Hence Var F ≤ E‖DF‖² ([`IsIsonormal.variance_le`](https://taucetiproject.org/docs/TauCeti/Probability/Malliavin/Chaos/Derivative.html#TauCeti.IsIsonormal.variance_le)). Both assume H complete.
- **Closability and the chain rule** — the Malliavin derivative is a closed operator ([`IsIsonormal.malliavinGraph_closable`](https://taucetiproject.org/docs/TauCeti/Probability/Malliavin/Derivative.html#TauCeti.IsIsonormal.malliavinGraph_closable)). It satisfies D φ(F) = ∑ᵢ ∂ᵢφ(F) DFᵢ for φ of class C¹ with bounded derivative ([`IsIsonormal.malliavinDeriv_comp`](https://taucetiproject.org/docs/TauCeti/Probability/Malliavin/ChainRule.html#TauCeti.IsIsonormal.malliavinDeriv_comp)).
- **The Ornstein–Uhlenbeck semigroup and its generator** — P_t = ∑ₙ e⁻ⁿᵗJₙ is a strongly continuous semigroup of symmetric contractions ([`IsIsonormal.ouSemigroup_semigroup`](https://taucetiproject.org/docs/TauCeti/Probability/Malliavin/OrnsteinUhlenbeck.html#TauCeti.IsIsonormal.ouSemigroup_semigroup)). Its generator is L = −∑ₙ nJₙ ([`IsIsonormal.tendsto_ouSemigroup_iff`](https://taucetiproject.org/docs/TauCeti/Probability/Malliavin/OrnsteinUhlenbeck.html#TauCeti.IsIsonormal.tendsto_ouSemigroup_iff)). The tree also has the integration-by-parts formula E[F g(G)] = E F · E g(G) + E[g′(G)⟪DG, −DL⁻¹F⟫] ([`IsIsonormal.integral_mul_comp`](https://taucetiproject.org/docs/TauCeti/Probability/Malliavin/IntegrationByParts.html#TauCeti.IsIsonormal.integral_mul_comp)).

### Notable definitions and infrastructure

- **The divergence** ([`IsDivergence`](https://taucetiproject.org/docs/TauCeti/Probability/Malliavin/Divergence.html#TauCeti.IsDivergence), [`divergence`](https://taucetiproject.org/docs/TauCeti/Probability/Malliavin/Divergence.html#TauCeti.divergence)): the adjoint of D, defined by duality against 𝔻¹,². When W generates the σ-algebra, its domain is characterised by a bound |E⟪DF, u⟫| ≤ c‖F‖₂ ([`IsIsonormal.mem_divergenceDom_iff`](https://taucetiproject.org/docs/TauCeti/Probability/Malliavin/Divergence.html#TauCeti.IsIsonormal.mem_divergenceDom_iff)).
- **The Sobolev space and the derivative** ([`sobolev12`](https://taucetiproject.org/docs/TauCeti/Probability/Malliavin/Derivative.html#TauCeti.sobolev12), [`malliavinDeriv`](https://taucetiproject.org/docs/TauCeti/Probability/Malliavin/Derivative.html#TauCeti.malliavinDeriv)): both are read off the closed graph, and 𝔻¹,² is [dense among functionals of W](https://taucetiproject.org/docs/TauCeti/Probability/Malliavin/Derivative.html#TauCeti.IsIsonormal.topologicalClosure_sobolev12).
- **Kernels** ([`kernelTensorPow`](https://taucetiproject.org/docs/TauCeti/Probability/Malliavin/MultipleIntegral.html#TauCeti.kernelTensorPow), [`symmetricKernels`](https://taucetiproject.org/docs/TauCeti/Probability/Malliavin/MultipleIntegral.html#TauCeti.symmetricKernels), [`contraction`](https://taucetiproject.org/docs/TauCeti/Probability/Malliavin/Contraction.html#TauCeti.contraction)): tensor powers with ⟪h^⊗q, g^⊗q⟫ = ⟪h, g⟫^q, their closed span, and the contraction f ⊗ᵣ g with ‖f ⊗ᵣ g‖ ≤ ‖f‖‖g‖.

### Roadmap coverage

**Layer 1 is done.**

**Layer 2 is partial.** §2.1 is complete, including the Hilbert-valued decomposition. §2.2 has orthonormal Hermite products, but lacks Φₐ in the chaos of order |a| and density in all of `gaussianL2`.

**Layer 3 is partial.** §3.1 is done. The unique-kernel expansion of §3.2 and the product formula of §3.3 are missing.

**Layer 4 is partial.** §§4.1–4.4 are done. Of §4.5, only the fact that constants have derivative 0 exists. The converse (DF = 0 forces F constant) and the indicator criterion are missing.

**Layer 5 is partial.** §5.1 is done apart from its chaos form, and the divergence of a deterministic h is W(h). The product rules of §5.2 and the elementary processes and Skorokhod isometry of §5.3 are missing.

**Layer 6 is partial.** Done are the semigroup, generator and pseudo-inverse of §§6.1–6.2, and the integration-by-parts formula of §6.3. Missing are Mehler's formula, positivity and the Lᵖ contraction, L = −δD, L on cylinders, the commutation D P_t = e⁻ᵗP_t D, and all of §6.4.

**Layer 7 is untouched:** no iterated Itô integrals or Clark–Ocone formula.

## The frontier

- **Zero derivative and indicators (§4.5)** — prove that DF = 0 forces F = E F, and that 1_A ∈ 𝔻¹,² exactly when P(A) ∈ {0, 1}. The first now follows from the chaos description, and the second from it with the chain rule.
- **Product rules and the Skorokhod isometry (§§5.2–5.3)** — prove δ(Fh) = F W(h) − ⟪DF, h⟫ and δ(Fu) = F δ(u) − ⟪DF, u⟫, then δ and E δ(u)² on elementary processes. This needs a product rule for D, not yet in the tree.
- **L = −δD and L on cylinders (§6.2)** — the chaos description and the divergence are both in place. The cylinder formula also rests on §5.3.
- **The kernel expansion and the product formula (§§3.2–3.3)** — write every functional as ∑ I_q(f_q) with unique symmetric kernels, then prove I_p(f) I_q(g) = ∑ᵣ r! C(p, r) C(q, r) I_(p+q−2r)(f ⊗ᵣ g). Contractions already exist.
- **The Hermite basis, Mehler's formula and the functional inequalities** — place Φₐ in the chaos of order |a| and make the products dense in `gaussianL2`. Mehler, positivity and the Lᵖ contraction are routed through this. The logarithmic Sobolev inequality and Nelson's hypercontractivity also need the commutation D P_t = e⁻ᵗP_t D.
