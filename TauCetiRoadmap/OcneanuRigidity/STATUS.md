<!--tauceti-status:v1 {"roadmap":"OcneanuRigidity","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"0.3 linear endofunctors and 0.4 the action functor","state":"partial"},{"id":"Layer 1","remaining":"1.3 unitary comparison, 1.6 the comparison θ, 1.7 the averaging identity, 1.8 the central comonad","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"3.2 functoriality and 3.4 the comparison with the comonad cochain complex","state":"partial"},{"id":"Layer 4","remaining":"the vanishing theorem 4.1, its specializations 4.2, and the sharpness example 4.3","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"00f63028a07d4dd73ea31d4dfc43154f2d407ee330aef1710e229cbdad48f907","roadmap":"OcneanuRigidity","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: OcneanuRigidity

This file documents the status of the OcneanuRigidity roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2 is done: comonad cohomology vanishes at relatively projective objects. Layers 0, 1 and 3 are partial. In Layer 1, induction and coinduction into the relative centre are complete with both adjunctions, but the comparison between them, the averaging identity and the central comonad are not yet there. The vanishing theorem, formal rigidity and the finiteness theorems (Layers 4–9) have not begun.

### Named results

- **Vanishing of comonad cohomology for projective objects** — if the counit `G X ⟶ X` has a section, the comonad cohomology of `X` with coefficients in any `Y` [is zero in every positive degree](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monad/Cochain/SplitCounit.html#CategoryTheory.Comonad.isZero_cochainComplex_homology), and the augmentation from `Hom(X, Y)` is [a homotopy equivalence](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monad/Cochain/SplitCounit.html#CategoryTheory.Comonad.cochainComplexHomotopyEquiv). This is the abstract half of Ocneanu rigidity ([GHS] Proposition 2.12).
- **First Davydov–Yetter cohomology as derivations** — with trivial coefficients, `H¹_DY(F)` is [the derivations of `F` modulo inner derivations](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/DavydovYetter/LowDegree.html#CategoryTheory.Functor.davydovYetterHomologyOneIso), and [just the derivations](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/DavydovYetter/LowDegree.html#CategoryTheory.Functor.davydovYetterHomologyOneIsoOfSurjective) when every endomorphism of the unit is a scalar ([GHS] Remark 3.7).
- **The two adjunctions of the relative centre** — for a strong monoidal, linear `F` out of a fusion category over an algebraically closed field, induction `V ↦ ⨁ S, F S ⊗ V ⊗ F Sᘁ` is [right adjoint to the forgetful functor from Z(F)](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Center/Relative/Induction/Adjunction.html#CategoryTheory.Functor.RelativeCenter.forgetInductionAdjunction), and coinduction `V ↦ ⨁ S, F S ⊗ V ⊗ F (ᘁS)` is [left adjoint to it](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Center/Relative/Coinduction/Adjunction.html#CategoryTheory.Functor.RelativeCenter.coinductionForgetAdjunction). The second gives the central comonad of 1.8.
- **Induction commutes with transport along `F`** — inducing into the Drinfeld centre and then transporting half-braidings along `F` [agrees with applying `F` and then inducing into Z(F)](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Center/Relative/Induction/Comparison.html#CategoryTheory.Functor.RelativeCenter.inductionCompOfCenterIso). At the identity functor, [relative induction is the Drinfeld centre's induction](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Center/Relative/Induction/Comparison.html#CategoryTheory.Functor.RelativeCenter.inductionIdCompToCenterIso).
- **Natural transformations on split semisimple products** — for functors linear in each variable, [restriction to tuples from split simple families](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Pi/NatTransSplitSimple.html#TauCeti.IsSplitSimpleFamily.natTransEquiv) is a linear equivalence. Hence [Davydov–Yetter cochains are finite modules](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/DavydovYetter/Finite.html#CategoryTheory.Functor.finite_davydovYetterCochain) when `C` has a finite split simple family and `D` is Hom-finite.

### Notable definitions and infrastructure

- **The relative centre and its comparison with the Drinfeld centre** — Z(F) is [monoidal and linear with finite biproducts](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Center/Relative/Basic.html#CategoryTheory.Functor.RelativeCenter). At the identity it is [monoidally equivalent to the Drinfeld centre](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Center/Relative/Functoriality.html#CategoryTheory.Functor.RelativeCenter.centerEquiv), which lets the Drinfeld-centre results of PivotalSpherical be carried over to Z(F).
- **The Davydov–Yetter complex** — [`C_DY(F; X, Y)`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/DavydovYetter/Basic.html#CategoryTheory.Functor.davydovYetterComplex), with cochains `X ⊗ Tₙ(F) ⟶ Tₙ(F) ⊗ Y` and coefficients in the relative centre. It is one side of the comparison 3.4.
- **The comonad cochain complex** — [`Hom(G^{n+1} X, Y)` in degree `n`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monad/Cochain/Basic.html#CategoryTheory.Comonad.cochainComplex), the other side of 3.4.

### Roadmap coverage

- **Layer 2 is done.**
- **Layer 0 is partial.** Tensor powers (0.1) and natural transformations on semisimple products (0.2) are done. The searches found no category of linear endofunctors (0.3) and no action functor (0.4).
- **Layer 1 is partial.** The relative centre (1.1), its functoriality (1.2), induction (1.4) and coinduction (1.5) are done. The unitary comparison (1.3), the comparison θ (1.6), the averaging identity (1.7) and the central comonad (1.8) remain.
- **Layer 3 is partial.** The complex (3.1) and the low degrees (3.3) are done. Functoriality (3.2) and the comparison with the comonad complex (3.4) remain.
- **Layers 4–9 are untouched.**

## The frontier

- **The comparison θ (1.6)** — build the isomorphism from coinduction to induction from choices `a_T : T ≅ Tᘁᘁ`, scaled by bidual traces, and show it is a morphism in Z(F) that does not depend on the choices. Both functors and both adjunctions are now in place. The nonvanishing of the scalar needs PivotalSpherical 6.1.
- **The averaging identity and the central comonad (1.7–1.8)** — show that the composite of the induction unit, θ⁻¹ and the coinduction counit is `normGlobalDim C • 𝟙`. Then define the central comonad from coinduction and make every object projective when `C` is separable. The averaging identity needs PivotalSpherical 6.2.
- **Sharpness in positive characteristic (4.3)** — compute `H¹_DY(Vec(ℤ/p)) ≅ Hom(ℤ/p, k) ≠ 0` in characteristic `p`. Its only stated prerequisite, the low-degree description (3.3), is available.
- **Ocneanu rigidity in cohomological form (3.4, 4.1)** — identify the Davydov–Yetter and comonad complexes, with the sign `(−1)^{n(n+1)/2}`. With 1.8, vanishing then follows from the Layer 2 result. Layer 5 onward waits on this and on PresentationsOfMonoidalCategories' F- and R-symbols.
- **Functoriality and specializations (3.2, 0.3–0.4, 4.2)** — change of coefficients, functor and source for the complex. The specializations also need the linear endofunctor category and the action functor, which the module-category case of vanishing uses.
