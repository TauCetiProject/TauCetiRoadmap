<!--tauceti-status:v1 {"roadmap":"FourierDeligneTransform","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"kernel transforms on D+ with base change, composition coherence, constructibility and the function-sheaf dictionary","state":"untouched"},{"id":"Layer 2","remaining":"finiteness of the Lang map (2.1); character, Artin-Schreier and Kummer sheaves, their traces, vanishing and ramification (2.2-2.8)","state":"partial"},{"id":"Layer 3","remaining":"fibrewise nondegeneracy of the pairing, the Fourier kernel, the transform, FT_! = FT_*, inversion and duality","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"9109f4921b241eb4d6e23f85f25b20d29152181569490b57d42e12fccff0b6a7","roadmap":"FourierDeligneTransform","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: FourierDeligneTransform

This file documents the status of the FourierDeligneTransform roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done: nondegenerate additive characters and the finite Fourier transform with all of its identities. The Lang torsor of §2.1 is now essentially complete, and the evaluation pairing of §3.1 has its algebraic laws and base change. Nothing that needs étale sheaves has begun. That covers character sheaves, kernel transforms and the transform itself, so Layers 1, 4 and 5 are untouched and Layers 2 and 3 are partial.

### Named results

- **Lang's theorem**: for a commutative group scheme over a finite field, the Lang map `L = F − id` is surjective ([`TauCeti.GroupScheme.surjective_langMap`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Lang/Surjective.html#TauCeti.GroupScheme.surjective_langMap)). It is the case `ψ = id` of the surjectivity of `F ∘ ψ − id` for geometrically connected `G` locally of finite presentation, so it needs no smoothness.
- **The Lang torsor**: `G ×_{L,G,L} G ≅ ker L × G` ([`TauCeti.GroupScheme.isPullback_langMap`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Lang/Basic.html#TauCeti.GroupScheme.isPullback_langMap)), and the kernel is [the constant group of rational points](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Lang/Etale.html#TauCeti.GroupScheme.isIso_sigmaDesc_langKernelLift). Together with surjectivity and [étaleness](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Lang/Etale.html#TauCeti.GroupScheme.etale_langMap), this makes `L` an étale `G(𝔽_q)`-torsor.
- **Frobenius on Lang fibres**: over `x ∈ G(E)`, Frobenius of degree `[E : k]` translates each Lang lift by the norm `N(x)` ([`TauCeti.GroupScheme.qPowerFrobeniusOver_pow_comp_eq_mul_rationalPointsNorm`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Lang/Fiber.html#TauCeti.GroupScheme.qPowerFrobeniusOver_pow_comp_eq_mul_rationalPointsNorm)). The norm `G(E) → G(k)` is [surjective](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Lang/Surjective.html#TauCeti.GroupScheme.surjective_rationalPointsNorm). This is the computation that will give `ℒ_χ` the trace `χ ∘ N`.
- **Fourier inversion for the finite transform**: transforming twice returns `|W| · t(−w)` ([`AddChar.fourierTransform_fourierTransform_eval`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/FiniteAbelian/ModuleDual.html#AddChar.fourierTransform_fourierTransform_eval)), with [Plancherel](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/FiniteAbelian/ModuleDual.html#AddChar.sum_fourierTransform_mul_fourierTransform) alongside it.
- **The classification of additive characters of a finite field**: over a connected `Spec Λ`, every character is `x ↦ ψ(Tr(c x))` for a unique `c` ([`AddChar.IsNondegenerate.existsUnique_trace_mul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/AddCharacter/Nondegenerate.html#AddChar.IsNondegenerate.existsUnique_trace_mul)).

### Notable definitions and infrastructure

- **Nondegenerate characters** ([`AddChar.IsNondegenerate`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LegendreSymbol/AddCharacter/Nondegenerate.html#AddChar.IsNondegenerate)): `ψ(1) − 1` is a unit. This makes orthogonality and inversion work over arbitrary finite coefficient rings, and it survives ring maps on the way to torsion and adic coefficients.
- **The Lang map and its norm** ([`TauCeti.GroupScheme.langMap`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Lang/Basic.html#TauCeti.GroupScheme.langMap)): the map is natural in homomorphisms, and the norm `1 + F + ⋯ + F^{n−1}` comes with its telescoping identities. This is the input from which `ℒ_χ` will be built.
- **The evaluation pairing** ([`TauCeti.AlgebraicGeometry.totalSpacePairing`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/VectorBundle/TotalSpace/Pairing.html#TauCeti.AlgebraicGeometry.totalSpacePairing)) `V(E) ×_S V(E^∨) → 𝔾_a` comes with bilinearity, the transpose law, symmetry under biduality and [base change](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/VectorBundle/TotalSpace/Pairing.html#TauCeti.AlgebraicGeometry.map_totalSpacePairing_comp_totalSpacePullbackFst). The Fourier kernel is its pullback of `ℒ_ψ`.

### Roadmap coverage

Layer 0 is done, §0.1 and §0.2 in full. Layer 2 is partial. §2.1 is done apart from an explicit statement that `L` is a finite morphism: surjectivity, étaleness, the kernel, the torsor square, Frobenius on fibres, naturality, the norm and its surjectivity are all present. No construction of character, Artin–Schreier or Kummer sheaves was found, so §§2.2–2.8 are open. Layer 3 is partial. In §3.1 the pairing has every listed law except nondegeneracy on fibres. The Fourier kernel and everything from §3.2 on are open. Layers 1, 4 and 5 are untouched: the tree index holds no kernel transforms, function–sheaf dictionary or sheaf-level transform.

## The frontier

- **Fibrewise nondegeneracy of the pairing (§3.1)**: the one remaining law of the pairing. It needs no sheaf theory.
- **Finiteness of the Lang map (§2.1)**: state that `L` is finite, which should follow from the finite kernel and the torsor square. Then the "finite étale torsor" of the roadmap is literally in hand.
- **Character sheaves (§§2.2–2.3)**: define `ℒ_χ` from the Lang torsor and read off the trace `χ ∘ N` from the fibre computation. This is blocked on the torsor–character sheaf construction of EtaleCohomologyFoundations §F.0.3 (gap:torsor-character-sheaf).
- **Kernel transforms (§§1.1–1.2)**: `Φ_𝒦` with base change and composition coherence. These need `Rf_!` on `D⁺` from EtaleCohomologyFoundations §0.8 and the qcqs projection formula (gap:projection-formula-qcqs).
- **The transform itself (§3.1 kernel, §3.2 onward, Layers 4–5)**: this waits on Artin–Schreier sheaves (§2.5) and Layer 1. Layer 4 also waits on the perverse t-structure of EtaleCohomologyFoundations §F.8.
