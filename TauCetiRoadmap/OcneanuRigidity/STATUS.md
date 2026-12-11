<!--tauceti-status:v1 {"roadmap":"OcneanuRigidity","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"0.3 linear endofunctors and 0.4 the action functor","state":"partial"},{"id":"Layer 1","remaining":"1.3 unitary comparison, 1.4 comparison with PivotalSpherical's induction, 1.5 coinduction, 1.6 comparison, 1.7 averaging identity, 1.8 central comonad","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"3.2 functoriality and 3.4 the comparison with the comonad cochain complex","state":"partial"},{"id":"Layer 4","remaining":"the vanishing theorem 4.1, its specializations 4.2, and the sharpness example 4.3","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"00f63028a07d4dd73ea31d4dfc43154f2d407ee330aef1710e229cbdad48f907","roadmap":"OcneanuRigidity","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: OcneanuRigidity

This file documents the status of the OcneanuRigidity roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2 is done: comonad cohomology vanishes at relatively projective objects. The Davydov–Yetter complex and its low-degree description have opened Layer 3. Layers 0 and 1 are each about half done, with the induction adjunction in place but not yet coinduction or the averaging identity. The vanishing theorem itself, formal rigidity and the finiteness theorems (Layers 4–9) have not begun.

### Named results

- **Vanishing of comonad cohomology for projective objects** — if the counit `G X ⟶ X` has a section, the comonad cohomology of `X` with coefficients in any `Y` [is zero in every positive degree](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monad/Cochain/SplitCounit.html#CategoryTheory.Comonad.isZero_cochainComplex_homology), and the augmentation from `Hom(X, Y)` is in fact [a homotopy equivalence](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monad/Cochain/SplitCounit.html#CategoryTheory.Comonad.cochainComplexHomotopyEquiv). This is the abstract half of the proof of Ocneanu rigidity ([GHS] Proposition 2.12).
- **First Davydov–Yetter cohomology as derivations** — with trivial coefficients, `H¹_DY(F)` is [the derivations of `F` modulo inner derivations](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/DavydovYetter/LowDegree.html#CategoryTheory.Functor.davydovYetterHomologyOneIso), and [just the derivations](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/DavydovYetter/LowDegree.html#CategoryTheory.Functor.davydovYetterHomologyOneIsoOfSurjective) when every endomorphism of the unit is a scalar ([GHS] Remark 3.7).
- **Induction is right adjoint to forgetting** — for a strong monoidal, linear `F` out of a fusion category over an algebraically closed field, sending `V` to `⨁ S, F S ⊗ V ⊗ F Sᘁ` is [right adjoint to the forgetful functor from Z(F)](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Center/Relative/Induction/Adjunction.html#CategoryTheory.Functor.RelativeCenter.forgetInductionAdjunction), with counit the projection onto the unit summand.
- **Natural transformations on split semisimple products** — for functors linear in each variable, [restriction to tuples from split simple families](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Pi/NatTransSplitSimple.html#TauCeti.IsSplitSimpleFamily.natTransEquiv) is a linear equivalence. Consequently, [Davydov–Yetter cochains are finite modules](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/DavydovYetter/Finite.html#CategoryTheory.Functor.finite_davydovYetterCochain) when `C` has a finite split simple family and `D` is Hom-finite.
- **The relative centre of the identity is the Drinfeld centre** — [a monoidal equivalence](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Center/Relative/Functoriality.html#CategoryTheory.Functor.RelativeCenter.centerEquiv). It is the identity case of [transporting half-braidings along `F`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Center/Relative/Functoriality.html#CategoryTheory.Functor.RelativeCenter.ofCenter), a monoidal functor from the Drinfeld centre of `C` to Z(F).

### Notable definitions and infrastructure

- **The Davydov–Yetter complex** — [`C_DY(F; X, Y)`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/DavydovYetter/Basic.html#CategoryTheory.Functor.davydovYetterComplex), with cochains `X ⊗ Tₙ(F) ⟶ Tₙ(F) ⊗ Y` for coefficients in the relative centre and a differential built from cofaces that satisfy the cosimplicial identities. This is one side of the comparison 3.4.
- **The relative centre Z(F)** — [objects of the target with half-braidings relative to `F`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Center/Relative/Basic.html#CategoryTheory.Functor.RelativeCenter): monoidal, linear, with finite biproducts. It carries the Davydov–Yetter coefficients and, eventually, the central comonad.
- **The comonad cochain complex** — [`Hom(G^{n+1} X, Y)` in degree `n`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monad/Cochain/Basic.html#CategoryTheory.Comonad.cochainComplex), the other side of 3.4.

### Roadmap coverage

- **Layer 2 is done.**
- **Layer 0 is partial.** Tensor powers (0.1) and natural transformations on semisimple products (0.2) are done. Linear endofunctors (0.3) and the action functor (0.4) remain.
- **Layer 1 is partial.** The relative centre (1.1) and the comparison with the Drinfeld centre (1.2) are done. Induction (1.4) has its functor and adjunction, but the recorded declarations do not include its comparison with PivotalSpherical's induction for the centre. The unitary comparison (1.3), coinduction (1.5), the comparison of the two (1.6), the averaging identity (1.7) and the central comonad (1.8) remain.
- **Layer 3 is partial.** The complex (3.1) and the low degrees (3.3) are done. Functoriality (3.2) and the comparison with the comonad complex (3.4) remain.
- **Layers 4–9 are untouched.**

## The frontier

- **Sharpness in positive characteristic (4.3)** — compute `H¹_DY(Vec(ℤ/p)) ≅ Hom(ℤ/p, k) ≠ 0` in characteristic `p`. Its stated prerequisite, the low-degree description (3.3), is now available.
- **Coinduction and the comparison θ (1.5–1.6)** — build the left adjoint of the forgetful functor from Z(F) and the choice-free isomorphism with induction. 1.6 needs PivotalSpherical 6.1. The remaining part of 1.4, `F ⋙ I_F ≅ I ⋙ J_F`, needs PivotalSpherical 11.1.
- **The averaging identity and the central comonad (1.7–1.8)** — show that the composite through induction and coinduction is multiplication by the global dimension. Then, for separable `C`, every object of Z(F) is projective relative to the comonad. This needs PivotalSpherical 6.2.
- **Ocneanu rigidity in cohomological form (3.4, 4.1)** — identify the Davydov–Yetter and comonad complexes, with the sign `(−1)^{n(n+1)/2}`. 0.2, 2.3, 2.4 and 3.1 are in place, so 1.8 is the missing input. After that, vanishing follows from the Layer 2 result. Formal rigidity (Layer 5) and everything after it wait on this, and on PresentationsOfMonoidalCategories' F- and R-symbols.
- **Functoriality and specializations (3.2, 0.3–0.4, 4.2)** — change of coefficients, functor and source for the complex, and the linear endofunctor category and action functor needed for the module-category specialization of vanishing.
