<!--tauceti-status:v1 {"roadmap":"AutomorphicSpectralTheoryPartII","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"real-form sets θ and lattices Yϑ, symbols for general Θ, sharp symbols, extension of polynomial-preserving operators to entire functions, §0.11","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"ba9fdaf267df99f620639fc083a18946ed5bc517688d06f38ef039c14bd73b14","roadmap":"AutomorphicSpectralTheoryPartII","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: AutomorphicSpectralTheoryPartII

This file documents the status of the AutomorphicSpectralTheoryPartII roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 0 has begun, and it is partial. Its analytic foundation is complete: finite-rank sets, canonical products and both strip-decaying interpolation theorems. The symbol algebras and the difference-operator calculus now exist in their untwisted forms. Nothing that depends on a real form has started: the involution sets, the shifted lattices, sharp symbols and their pullbacks. Layers 1–5 are untouched.

### Named results

- **The finite-rank Weierstrass product bound**: the genus-p canonical product over a set with rank bound p has exactly the set's points as simple zeros and satisfies ‖Ψ(z)‖ ≤ exp(C(1+‖z‖)^(p+1)) ([`Set.HasRankBound.norm_canonicalProduct_le_exp`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/CanonicalProduct/FiniteRank.html#Set.HasRankBound.norm_canonicalProduct_le_exp)).
- **Polynomial zero-fibre interpolation**: for Ψ entire of finite order and q a polynomial on ℂⁿ, some entire function that decays rapidly on vertical strips vanishes exactly where Ψ(q(z)) = 0 ([`TauCeti.exists_differentiable_hasRapidVerticalDecay_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/VerticalStrip/RapidDecay/Interpolation.html#TauCeti.exists_differentiable_hasRapidVerticalDecay_eq_zero_iff)).
- **Affine lattice interpolation with strip decay**: for complex-linearly independent generators and a finite set A, a rapidly decaying entire function vanishes on the lattice outside A and nowhere on A ([`LinearIndependent.exists_hasRapidVerticalDecay_affine_lattice_interpolation`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/VerticalStrip/RapidDecay/Interpolation.html#LinearIndependent.exists_hasRapidVerticalDecay_affine_lattice_interpolation)). This is the input that sharp symbols will need.
- **Rapid symbols are an ideal in the moderate symbols**: a moderate symbol times a rapid symbol is rapid, with the estimate p_{M,r}(μν) ≤ p_{M,s}(μ)p_{M,r−s}(ν) ([`TauCeti.mul_mem_rapidSymbols`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/VerticalStrip/Symbol.html#TauCeti.mul_mem_rapidSymbols)).
- **Divided differences with strip estimates**: for an affine reflection s and an entire function, the divided difference along s is entire, and its strip seminorms are controlled on a wider strip ([`Differentiable.exists_sub_comp_eq_mul_eVerticalStripSeminorm_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/VerticalStrip/DividedDifference.html#Differentiable.exists_sub_comp_eq_mul_eVerticalStripSeminorm_le)). This builds on [division by a real affine form](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/VerticalStrip/Division.html#Differentiable.exists_eq_sum_mul_sub_mul_eVerticalStripSeminorm_le).

### Notable definitions and infrastructure

- **Moderate and rapid symbols.** [`TauCeti.moderateSymbols`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/VerticalStrip/Symbol.html#TauCeti.moderateSymbols) and [`TauCeti.rapidSymbols`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/VerticalStrip/Symbol.html#TauCeti.rapidSymbols) are the roadmap's M and N for Θ={1}. They contain the polynomials and the Gaussian respectively, and they are stable under translation and real-linear pullback. They are the targets of the Layer 1 multiplier theorems.
- **The vertical strip seminorm.** [`TauCeti.eVerticalStripSeminorm`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/VerticalStrip/Seminorm.html#TauCeti.eVerticalStripSeminorm) is submultiplicative, with controlled behaviour under translations, affine reflections and general pullbacks. Every symbol estimate is expressed through it.
- **Reflection-equation localization.** [`MvPolynomial.reflectionOperators`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/DifferenceOperator.html#MvPolynomial.reflectionOperators) is the algebra S of §0.9: difference operators whose coefficients have products of reflection equations as denominators. It is defined for any group of affine substitutions.

### Roadmap coverage

In Layer 0, §§0.1 and 0.3 are done. §0.2 is done except that finite-order bounds are not yet shown to be preserved by composition with a general polynomial. Only affine substitutions are covered. §§0.5–0.6 are done for Θ={1}, except for the Weyl-invariant subalgebra and the Fréchet topology on rapid symbols. The general Θ, with its lattice-translated strips, waits on §0.4. §0.9 is done in a general form, for any group of affine substitutions rather than X*⋊W specifically. §0.10 has division by an affine form and reflection divided differences, but not the extension of general polynomial-preserving operators or the pole criterion. §§0.4, 0.7, 0.8 and 0.11 are untouched. Layers 1–5 are untouched.

## The frontier

- **Holomorphic extension of difference operators (§0.10)**: what remains is to extend every polynomial-preserving operator to a continuous operator on entire functions, with widened-strip estimates. It also remains to show that such an operator has poles only along reflection hyperplanes and so lies in S. Both S and the reflection case are now in place.
- **Finishing the untwisted symbol algebras (§§0.5–0.6)**: the Weyl-invariant subalgebra, the Fréchet topology on rapid symbols, and the fact that pullback along Weyl-orbit-compatible maps preserves invariance.
- **Real-form involutions and shifted lattices (§0.4)**: the finite set θ and the lattices Yϑ are not yet defined. They need real-point root data from ReductiveGroups Layer 7, and the general algebras MΘ and NΘ come only after them.
- **Sharp symbols and their pullbacks (§§0.7–0.8, 0.11)**: the lattice interpolation that sharp symbols need is proved. They wait on §0.4 and on the general moderate algebra.
- **Polynomial composition of finite-order bounds (§0.2)**: a small API item. The interpolation theorems were proved without it.
