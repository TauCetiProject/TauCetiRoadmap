<!--tauceti-status:v1 {"roadmap":"Neuromanifolds","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"682e529155367bd5033f8334476b3a135325c420f2d7c963ef3cb45b648bf56b","roadmap":"Neuromanifolds","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: Neuromanifolds

This file documents the status of the Neuromanifolds roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All four layers are done. The worked example of the README, the squaring network on two inputs, is now formal too. What remains lies beyond the README's targets, chiefly identifiability modulo hidden-neuron symmetries for deeper networks.

### Named results

- **The half-line and half-cone examples** — polynomiality does not force a Zariski-closed image. The real model $g_w(x)=w^2x$ has coefficient image $[0,\infty)$ and neurovariety ℝ, so [its image is not algebraic](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/Scalar.html#TauCeti.Neuromanifold.not_isAlgebraicImage_const_sq). Likewise, the squaring network $(u\cdot x)^2$ fills only a half-cone of the quadric $b^2=4ac$ and [is not algebraic](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/MLP/BinarySquare.html#TauCeti.Neuromanifold.not_isAlgebraicImage_binarySquareCoefficients_mk_one). With a free output weight it [fills the whole quadric](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/MLP/BinarySquare.html#TauCeti.Neuromanifold.range_binarySquareCoefficients).
- **Coefficients detect functions** — over an infinite domain, two parameters of a jointly polynomial model [realise the same function exactly when their input coefficients agree](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/Polynomial/Presentation.html#TauCeti.Neuromanifold.polynomialCoefficientMap_eq_iff).
- **Independence of the presentation** — two faithful linear presentations of the same model [have algebraic coefficient images simultaneously](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/Neurovariety.html#TauCeti.Neuromanifold.isAlgebraicImage_iff_isAlgebraicImage_of_injective). They are related by a linear map that [is a bijection between their neurovarieties](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/Neurovariety.html#TauCeti.Neuromanifold.exists_linearMap_comp_eq_bijOn_neurovariety).
- **Semialgebraicity of polynomial neuromanifolds** — the finite coefficient image of every real jointly polynomial model [is semialgebraic](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/Polynomial/Semialgebraic.html#TauCeti.Neuromanifold.isSemialgebraic_range_polynomialCoefficientCoordinates). The statement assumes projection closure, which the library's Tarski–Seidenberg instance supplies over ℝ.
- **Homogeneity of monomial MLPs** — a bias-free MLP with hidden exponents $r_i$ has output polynomials [homogeneous of degree $\prod_i r_i$](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/MLP/Homogeneous.html#TauCeti.Neuromanifold.MLPSpec.isHomogeneous_inputPolynomial_polynomialRealizeWeights_monomial). [Any joint polynomial presentation of it](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/MLP/Homogeneous.html#TauCeti.Neuromanifold.MLPSpec.isHomogeneous_inputPolynomial_of_polynomialRealization_eq) is homogeneous of the same degree.

### Notable definitions and infrastructure

- The [neurovariety](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/Neurovariety.html#TauCeti.Neuromanifold.neurovariety), the Zariski closure of the coefficient image, is kept separate from the closed-image predicate [`IsAlgebraicImage`](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/Neurovariety.html#TauCeti.Neuromanifold.IsAlgebraicImage). A linear map with a linear left inverse on a set [commutes with its Zariski closure](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/ZariskiClosure.html#MvPolynomial.zariskiClosure_image_linearMap_of_leftInvOn), and the independence results rest on that fact.
- The [polynomial coefficient map](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/Polynomial/Basic.html#TauCeti.Neuromanifold.polynomialCoefficientMap) connects the README's two entry points, a joint polynomial tuple and a supplied coefficient map. For a presentation $E(c(w)) = f(w)$, parameter equivalence [is equality of coefficients](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/Basic.html#TauCeti.Neuromanifold.parameterSetoid_eq_ker_iff) exactly when $E$ is injective on the coefficient image.
- [MLP specifications](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/MLP/Basic.html#TauCeti.Neuromanifold.MLPSpec) and convolutional specifications [are chains of their layers](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/MLP/Composition.html#TauCeti.Neuromanifold.MLPSpec.realize_eq_chain). A chain cut at any point [is the composition of its two blocks](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/Chain/Split.html#TauCeti.Neuromanifold.chain_comp_split). As a result, a network's neuromanifold can be computed from those of its pieces.

### Roadmap coverage

**All four layers are done.** Layer 1 has the following:

- the neuromanifold, fibres and the quotient equivalence
- unique factorisation, reparametrisation and restriction
- the degenerate parameter spaces
- post- and precomposition, which [always preserve parameter equivalence](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/Transport.html#TauCeti.Neuromanifold.parameterSetoid_le_postcomp) and reflect it under the README's hypotheses

Layer 2 has composition, the concrete layers, MLPs and convolutional specifications, both one-step formulas, and finite chains with arbitrary splitting. Layer 3 has every target the README names, including homogeneity (§3.6), change of field (§3.7) and the symmetry API (§3.8). Its worked example is now formal: the squaring network realises exactly the binary forms of zero discriminant. Layer 4 has the neurovariety, presentation independence, semialgebraicity and both scalar examples. Its worked example, the half-cone, is also formal.

## The frontier

- **Identifiability modulo hidden-neuron symmetries** — the symmetries [preserve the realisation of monomial MLPs](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/MLP/Symmetry.html#TauCeti.Neuromanifold.MLPSpec.monomial_hiddenSymmetrySetoid_le_parameterSetoid). For monomial MLPs, identifiability is stated only [at depth one](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/MLP/Symmetry.html#TauCeti.Neuromanifold.MLPSpec.identifiableAt_hiddenSymmetrySetoid_of_depth_one). No identifiability result covers the README's §3.8 check for widths $(1,1,1)$ with $r=2$. Linear networks with widths $(n,p,n)$ go further. They are [identifiable modulo these symmetries for hidden width $p\le 1$](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/LinearAutoencoder/HiddenSymmetry.html#TauCeti.Neuromanifold.identifiableAt_hiddenSymmetrySetoid_of_le_one) under a condition on the weights, and [not for $p\ge 2$](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/LinearAutoencoder/HiddenSymmetry.html#TauCeti.Neuromanifold.not_identifiableAt_hiddenSymmetrySetoid_of_two_le). For those networks the right symmetry group [is $GL_p$](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/LinearAutoencoder/Fiber.html#TauCeti.Neuromanifold.identifiableAt_glSetoid_iff).
- **Beyond the roadmap** — generic identifiability, the activation-degree thresholds of Finkel–Rodriguez–Wu–Yahl, and the dimension and degree of neurovarieties are outside this roadmap's scope. A search of the library finds none of them. The symmetry, presentation-independence and chain APIs are the natural base for a follow-up roadmap.
