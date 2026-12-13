<!--tauceti-status:v1 {"roadmap":"ModularSchurWeyl","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the isomorphism Φ_R from the Schur algebra to the place-permutation centralizer, and the reverse commutant End_S(T) ≅ R[𝔖_n]ᵒᵖ for d ≥ n","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"581466db5ab003598466944915ad3f662d57ef787641b2cb070ba862e5722225","roadmap":"ModularSchurWeyl","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: ModularSchurWeyl

This file documents the status of the ModularSchurWeyl roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 0 has started. Its supporting results are in place: the comodule–module equivalence, base change for every object in the comparison, and a faithful right place action. Its two theorems are still missing: the Schur algebra ≅ centralizer isomorphism and the reverse commutant for `d ≥ n`. Nothing has landed yet for the Schur functor (Layer 1), the Weyl and simple modules (Layer 2), or Härterich's lemma (Layer 3).

### Named results

- **The comodule–module equivalence for finite projective coalgebras** — right comodules over a finite projective coalgebra are equivalent to left modules over its convolution dual. In a finite basis, the inverse rebuilds the coaction as `v ↦ ∑ ξ_m v ⊗ x^m`, the recipe Layer 0 asks for ([`ComoduleCat.convolutionModuleEquivalence`](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Comodule/Convolution/Equivalence.html#TauCeti.ComoduleCat.convolutionModuleEquivalence), TauCeti#55917).
- **Faithfulness of the right place action** — for `n ≤ d` the right action `v_I σ = v_(I∘σ)` of `R[𝔖_n]ᵒᵖ` on `(R^d)^(⊗n)` is injective over every commutative ring ([`rightPermTensorActionAlgHom_injective_of_le`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/TensorAction/Right.html#TauCeti.rightPermTensorActionAlgHom_injective_of_le)). In that range its image is identified with the opposite group algebra ([`rightPermTensorActionEquivRange`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/TensorAction/Right.html#TauCeti.rightPermTensorActionEquivRange)).
- **Left and right place images agree** — inversion identifies the images of the two place actions in `End_R(T)` in every dimension, as the roadmap's conventions require ([`range_rightPermTensorActionAlgHom`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/TensorAction/Right.html#TauCeti.range_rightPermTensorActionAlgHom)).

### Notable definitions and infrastructure

- **Base change of the homogeneous coordinate coalgebra.** `C_R(d,n) ⊗ R′ ≅ C_(R′)(d,n)` as coalgebras, sending monomials to monomials ([`MatrixMonoid.homogeneousSubcoalgebraBaseChangeEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/MatrixMonoid/BaseChange.html#TauCeti.MatrixMonoid.homogeneousSubcoalgebraBaseChangeEquiv)). Together with the base change of convolution duals of finite projective coalgebras ([`ConvolutionDual.baseChangeAlgEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/HopfAlgebra/FiniteDual/BaseChange/Algebra.html#TauCeti.ConvolutionDual.baseChangeAlgEquiv)), this lets the Schur algebra side of `Φ_R` be compared across rings.
- **Base change of tensor space and its endomorphisms.** The comparison preserves the word basis, maps matrix entries along `R → R′`, and intertwines place permutations ([`tensorPowerEndBaseChange`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/TensorAction/BaseChange.html#TauCeti.tensorPowerEndBaseChange)). This is the other half of the statement that `Φ_R` commutes with extension of scalars, and it is also the setting for Layer 3's integral-to-field passage.

### Roadmap coverage

Layer 0 is partial. The comodule–module transport, the base-change comparisons, and the faithful right place action for `d ≥ n` are done. Not yet established are the isomorphism `Φ_R : S_R(d,n) ≅ End_(R[𝔖_n])(T)` (with its orbit-indicator basis and compatibility with base change) and the reverse commutant `End_(S_R(d,n))(T) ≅ R[𝔖_n]ᵒᵖ` for `d ≥ n`. Layers 1, 2 and 3 are untouched.

## The frontier

- **The Schur algebra–centralizer isomorphism** — construct `Φ_R` from its word-basis matrix, show that dual monomials act by orbit indicators, and conclude that it is an algebra isomorphism onto the place-permutation centralizer. This is the `exists_schurAlgebra_equiv_centralizer` signature in the roadmap's Suggested.lean, and the base-change results above should give its compatibility with `R → R′`.
- **The reverse commutant for `d ≥ n`** — show that `T = S_R(d,n) v_w` and that the diagonal dual monomial projects onto the orbit of `w`. Then the now-faithful right action identifies `End_(S_R(d,n))(T)` with `R[𝔖_n]ᵒᵖ`. This needs `Φ_R`.
- **Polynomial representations as Schur-algebra modules** — transport the comodule–module equivalence across `Φ_R` so that degree-`n` polynomial representations become `S_R(d,n)`-modules. This is the interface StratifiedAlgebras consumes.
- **The multilinear idempotent and Schur functor (Layer 1)** — the weight idempotents `e_α`, the corner isomorphism `k[𝔖_n] ≅ eSe`, and exactness of `F`. This depends on the Layer 0 isomorphism.
- **Härterich's lemma (Layer 3)** — Murphy's pairing lemma and the kernel of the place action over every ring. Its kernel argument uses the supplied signed Murphy elements and the place action rather than `Φ_R`, so it looks able to proceed alongside Layer 1.
