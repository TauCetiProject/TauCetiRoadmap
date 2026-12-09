<!--tauceti-status:v1 {"roadmap":"FourierDeligneTransform","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"kernel transforms on D+ with base change, composition coherence, constructibility and the function-sheaf dictionary","state":"untouched"},{"id":"Layer 2","remaining":"surjectivity of the Lang map and the torsor structure (2.1); character, Artin-Schreier and Kummer sheaves and their laws (2.2-2.8)","state":"partial"},{"id":"Layer 3","remaining":"pairing base change and fibre nondegeneracy, the Fourier kernel, the transform, FT_! = FT_*, inversion and the trace identity","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"9109f4921b241eb4d6e23f85f25b20d29152181569490b57d42e12fccff0b6a7","roadmap":"FourierDeligneTransform","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: FourierDeligneTransform

This file documents the status of the FourierDeligneTransform roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done: nondegenerate additive characters and the finite Fourier transform with all of its identities. Layers 2 and 3 have footholds, the Lang map for character sheaves and the evaluation pairing for the transform. Nothing that needs étale sheaves has begun, so Layers 1, 4 and 5 are untouched.

### Named results

- **Fourier inversion for the finite transform**: if the character sums to zero, transforming twice returns `|W| · t(−w)`, through the canonical map `W → W^∨∨` ([`AddChar.fourierTransform_fourierTransform_eval`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/FiniteAbelian/ModuleDual.html#AddChar.fourierTransform_fourierTransform_eval)). When `|W|` is a unit this makes the transform a [linear equivalence](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/FiniteAbelian/ModuleDual.html#AddChar.fourierTransformEquiv).
- **The Plancherel identity**: `Σ_{w'} 𝔉t₁(w') 𝔉t₂(w') = |W| · Σ_w t₁(w) t₂(−w)`, which is the form DeligneWeightsAndPurity will consume ([`AddChar.sum_fourierTransform_mul_fourierTransform`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/FiniteAbelian/ModuleDual.html#AddChar.sum_fourierTransform_mul_fourierTransform)).
- **The classification of additive characters of a finite field**: if `Spec Λ` is connected and `ψ` is nondegenerate, every `Λ`-valued additive character of a finite field `k` of characteristic `p` is `x ↦ ψ(Tr(c x))` for a unique `c ∈ k` ([`AddChar.IsNondegenerate.existsUnique_trace_mul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/AddCharacter/Nondegenerate.html#AddChar.IsNondegenerate.existsUnique_trace_mul)).
- **The Lang kernel is the constant group of rational points**: for a commutative group scheme over a finite field, the scheme-theoretic kernel of `L = F − id` is the disjoint union of the `k`-rational points ([`TauCeti.GroupScheme.isIso_sigmaDesc_langKernelLift`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Lang/Etale.html#TauCeti.GroupScheme.isIso_sigmaDesc_langKernelLift)). The Lang map itself is [étale](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Lang/Etale.html#TauCeti.GroupScheme.etale_langMap) when the group is locally of finite presentation.
- **Frobenius on Lang fibres**: over a point `x ∈ G(E)`, Frobenius of degree `[E : k]` translates each Lang lift by the norm `N(x)`. This is the computation that will give `Frob_x` the eigenvalue `χ(N x)` on `ℒ_χ` ([`TauCeti.GroupScheme.qPowerFrobeniusOver_pow_comp_eq_mul_rationalPointsNorm`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Lang/Fiber.html#TauCeti.GroupScheme.qPowerFrobeniusOver_pow_comp_eq_mul_rationalPointsNorm)).

### Notable definitions and infrastructure

- **Nondegenerate characters** ([`AddChar.IsNondegenerate`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LegendreSymbol/AddCharacter/Nondegenerate.html#AddChar.IsNondegenerate)): `ψ(1) − 1` is a unit. This is the hypothesis that makes orthogonality and inversion work over arbitrary finite coefficient rings rather than only domains. It is equivalent to the character staying nontrivial modulo every maximal ideal, and it survives ring maps, so it is ready to pass to the torsion and adic coefficients of the sheaf layers.
- **The Lang map** ([`TauCeti.GroupScheme.langMap`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Lang/Basic.html#TauCeti.GroupScheme.langMap)), defined using the `q`-power Frobenius as a natural endomorphism of group schemes, together with its Frobenius norm `1 + F + ⋯ + F^{n−1}` and the telescoping identities. This is the input to the Lang torsor of §2.1.
- **The evaluation pairing** ([`TauCeti.AlgebraicGeometry.totalSpacePairing`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/VectorBundle/TotalSpace/Pairing.html#TauCeti.AlgebraicGeometry.totalSpacePairing)) `V(E) ×_S V(E^∨) → 𝔾_a`, with bilinearity, the transpose law `⟨f e, e'⟩ = ⟨e, f^∨ e'⟩` and symmetry under biduality. Pulling `ℒ_ψ` back along it gives the Fourier kernel of §3.1.

### Roadmap coverage

Layer 0 is done: §0.1 (nondegeneracy, orthogonality, primitivity, stability under inverse, scaling and ring maps, the maximal-ideal criterion, and the classification over a connected base) and §0.2 (inversion, Plancherel, convolution, push-forward, translation, the inverse character, indicators of subspaces, restriction of scalars and the `ZMod.dft` comparison). The transform is stated for any finite module with a character summing to zero, which is more general than the roadmap asks. Layer 2 is partial. In §2.1, the Lang map is étale, its kernel is identified with the rational points, and Frobenius acts on its fibres by the norm. Still missing are the surjectivity of `L` for smooth connected `G`, the torsor isomorphism `G ×_{L,G,L} G ≅ G × A`, surjectivity of the norm, and all of §§2.2–2.8. Layer 3 is partial only in that the pairing of §3.1 and its algebraic laws exist. Its base-change compatibility, its fibrewise nondegeneracy, the Fourier kernel and everything from §3.2 on are open. Layers 1, 4 and 5 are untouched.

## The frontier

- **The Lang torsor (§2.1)**: prove that `L` is surjective for smooth connected `G` (ReductiveGroupsPartII §RG2.3.7) and deduce the `A`-torsor structure and surjectivity of the norm `G(𝔽_{qⁿ}) → G(𝔽_q)`. The kernel, étaleness and Frobenius-on-fibres results are already in hand.
- **Finishing the pairing (§3.1)**: base-change compatibility via `totalSpaceSchemeBaseChangeIso`, and nondegeneracy on fibres. Neither needs any sheaf theory.
- **Character sheaves (§§2.2–2.3)**: define `ℒ_χ` from the Lang torsor and read off its trace `χ ∘ N` from the fibre computation above. This is blocked on the torsor–character sheaf construction of EtaleCohomologyFoundations §F.0.3 (gap:torsor-character-sheaf).
- **Kernel transforms (§§1.1–1.2)**: `Φ_𝒦` with base change and composition coherence. This needs `Rf_!` on `D⁺` from EtaleCohomologyFoundations §0.8 and the qcqs projection formula (gap:projection-formula-qcqs).
- **The transform itself (§3.2 onward, Layers 4–5)**: waits on Artin–Schreier sheaves (§2.5), on Layer 1 and, for Layer 4, on the perverse t-structure of EtaleCohomologyFoundations §F.8.
