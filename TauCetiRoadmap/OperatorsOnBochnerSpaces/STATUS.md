<!--tauceti-status:v1 {"roadmap":"OperatorsOnBochnerSpaces","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2","ts":"2026-12-27T11:34:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"identification with the signed scalar extension of StochasticCalculus via the indicator identities (§1.2)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"}],"readme_sha":"e4f1021e746ff81520db299aa5af56933f09fd35af12781e66918551bb526434","roadmap":"OperatorsOnBochnerSpaces","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2"}-->
# Status: OperatorsOnBochnerSpaces

This file documents the status of the OperatorsOnBochnerSpaces roadmap up until `28c6021` (2026-12-27T11:34:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Six of the seven layers are done, including both interpolation layers. Complex and real interpolation of Bochner spaces are proved, and so are Peetre's embeddings and Fourier type of interpolation spaces. Layer 1 is the only partial layer. It lacks one identification in §1.2. No layer is untouched.

### Named results

- **Complex interpolation of Bochner spaces (Bergh–Löfström, Theorem 5.1.2)**: for `0 < θ < 1` and finite `p`, [`[L^(p₀)(μ; X₀), L^(p₁)(μ; X₁)]_θ` is isometric to `Lᵖ(μ; [X₀, X₁]_θ)`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Interpolation/ComplexMethod/Bochner/Basic.html#TauCeti.CompatibleCouple.bochnerComplexMethodEquiv). This holds for distinct fibres, and for a fixed fibre it agrees with the earlier isometry.
- **Real interpolation of Bochner spaces (Lions–Peetre)**: for finite `p_θ`, [`Lᵖ(μ; S(X₀, X₁))` is isometric to `S(L^(p₀)(μ; X₀), L^(p₁)(μ; X₁))`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Interpolation/RealMethod/SecondMean/Bochner.html#TauCeti.CompatibleCouple.lpEquivBochnerMeanSpace) for the second mean spaces. The same identification holds for the K-method spaces as a continuous linear isomorphism.
- **Peetre's embeddings and the Hilbert identification**: under endpoint Fourier bounds, `(X₀, X₁)_(θ,p) ⊆ [X₀, X₁]_θ ⊆ (X₀, X₁)_(θ,p′)`. For Hilbert couples this gives [`(H₀, H₁)_(θ,2) = [H₀, H₁]_θ` with equivalent norms](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/FourierType/Mellin/ComplexMethod.html#TauCeti.CompatibleCouple.KMethodSpace.equivComplexMethodSpace).
- **Fourier type of interpolation spaces**: if `Xⱼ` has Fourier bound `Aⱼ`, then [`[X₀, X₁]_θ` has Fourier type at the interpolated exponents](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/FourierType/Bochner.html#TauCeti.CompatibleCouple.fourierBound_complexMethodSpace) with the geometric-mean bound. The second mean space already had this.
- **The Marcinkiewicz–Zygmund extension theorem**: for `1 ≤ p, q < ∞`, every bounded `T : Lᵖ → L^q` extends to Hilbert-valued functions with norm at most `max(1, cₚ/c_q)‖T‖`. This holds over [ℝ](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/HilbertExtension.html#ContinuousLinearMap.norm_tensorExtension_le_real) and over [ℂ](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/HilbertExtension.html#ContinuousLinearMap.norm_tensorExtension_le_complex).

### Notable definitions and infrastructure

- **The Bochner couple** ([`bochnerCouple`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Interpolation/Bochner.html#TauCeti.CompatibleCouple.bochnerCouple)) places `(L^(p₀)(μ; X₀), L^(p₁)(μ; X₁))` inside `L¹ + L∞` of the fibre sum. Both Bochner interpolation theorems are stated in this setting, and so is the interpolation of Fourier extensions behind §7.3.
- **The optimal Fourier constants** are extended reals, infinite when no bound exists. They are [`fourierENorm`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/FourierType/Norm.html#TauCeti.fourierENorm) on `ℝᵈ` and [`torusENorm`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/FourierType/Norm.html#TauCeti.torusENorm) and `latticeENorm` on the torus and lattice. With them, every comparison in §§7.1–7.2 is an inequality between numbers: the dimension comparison, lowering the exponent, [lattice–torus duality](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/FourierType/Norm.html#TauCeti.latticeENorm_strongDual) and `F_d ≤ F_(𝕋ᵈ) ≤ C_q^(−d/q) F_d`.
- **The Lions–Peetre second mean space** ([`MeanSpace`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Interpolation/RealMethod/SecondMean/Basic.html#TauCeti.CompatibleCouple.MeanSpace)) is, for all `1 ≤ p₀, p₁ ≤ ∞`, [the real interpolation space](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Interpolation/RealMethod/SecondMean/Comparison.html#TauCeti.CompatibleCouple.secondMeanDomain_eq_kMethod) with the constants of Theorem C.3.14. It carries both the real Bochner theorem and Peetre's embeddings.

### Roadmap coverage

- **Done: Layers 2, 3, 4, 5, 6 and 7.** Layer 3 is complete now that §3.2 has the reverse inclusion for distinct fibres. Layer 7 is complete now that §7.3 has the second Peetre embedding and Fourier type of the complex interpolation space. The earlier reports left one point in §6.1 unsettled: whether the characterisation of the local class by relatively compact subdomains needs planar domains. It does not. The tree index has [`memWkpLoc_iff_forall_memWkp`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Local/Wkp/Bochner.html#TauCeti.memWkpLoc_iff_forall_memWkp). On an open set, for a real Banach fibre and any measure finite on compact sets, it characterises local membership at every order by global membership on relatively compact open subdomains.
- **Partial: Layer 1.** §§1.1, 1.3, 1.4 and 1.5 are done, as is most of §1.2: existence by gluing, `Lᵖ` contraction, the countable-partition criterion and its counterexamples. One identification is missing. For real variables on probability spaces, the relative conditional expectation has not been identified with StochasticCalculus's signed scalar extension. A search of the tree index finds no declaration that makes it.

## The frontier

- **Agreement with the signed scalar extension (§1.2)**: for real relatively σ-integrable variables on a probability space, prove that the relative conditional expectation agrees a.e. with StochasticCalculus's signed scalar extension. The indicator identities needed are [already in place](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/ConditionalExpectation/Relative.html#TauCeti.isRelativeCondExp_iff_forall_indicator_ae_eq_condExp). This is the last open item in the roadmap.
