<!--tauceti-status:v1 {"roadmap":"OcneanuRigidity","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"0.3 linear endofunctors and 0.4 the action functor","state":"partial"},{"id":"Layer 1","remaining":"1.3 unitary comparison, 1.4 comparison with PivotalSpherical's induction, the adjunction L_F ⊣ U_F of 1.5, 1.6 comparison, 1.7 averaging, 1.8 central comonad","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"3.2 functoriality and 3.4 the comparison with the comonad cochain complex","state":"partial"},{"id":"Layer 4","remaining":"the vanishing theorem 4.1, its specializations 4.2, and the sharpness example 4.3","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"00f63028a07d4dd73ea31d4dfc43154f2d407ee330aef1710e229cbdad48f907","roadmap":"OcneanuRigidity","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: OcneanuRigidity

This file documents the status of the OcneanuRigidity roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2 is done: comonad cohomology vanishes at relatively projective objects. Layers 0, 1 and 3 are partial. Layer 1 has both induction and coinduction functors into the relative centre, but only induction has its adjunction so far, and the averaging identity has not been proved. The vanishing theorem, formal rigidity and the finiteness theorems (Layers 4–9) have not begun.

### Named results

- **Vanishing of comonad cohomology for projective objects** — if the counit `G X ⟶ X` has a section, the comonad cohomology of `X` with coefficients in any `Y` [is zero in every positive degree](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monad/Cochain/SplitCounit.html#CategoryTheory.Comonad.isZero_cochainComplex_homology), and the augmentation from `Hom(X, Y)` is [a homotopy equivalence](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monad/Cochain/SplitCounit.html#CategoryTheory.Comonad.cochainComplexHomotopyEquiv). It is the abstract half of Ocneanu rigidity ([GHS] Proposition 2.12).
- **First Davydov–Yetter cohomology as derivations** — with trivial coefficients, `H¹_DY(F)` is [the derivations of `F` modulo inner derivations](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/DavydovYetter/LowDegree.html#CategoryTheory.Functor.davydovYetterHomologyOneIso), and [just the derivations](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/DavydovYetter/LowDegree.html#CategoryTheory.Functor.davydovYetterHomologyOneIsoOfSurjective) when every endomorphism of the unit is a scalar ([GHS] Remark 3.7).
- **Induction is right adjoint to forgetting** — for a strong monoidal, linear `F` out of a fusion category over an algebraically closed field, sending `V` to `⨁ S, F S ⊗ V ⊗ F Sᘁ` is [right adjoint to the forgetful functor from Z(F)](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Center/Relative/Induction/Adjunction.html#CategoryTheory.Functor.RelativeCenter.forgetInductionAdjunction), with counit the projection onto the unit summand.
- **Natural transformations on split semisimple products** — for functors linear in each variable, [restriction to tuples from split simple families](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Pi/NatTransSplitSimple.html#TauCeti.IsSplitSimpleFamily.natTransEquiv) is a linear equivalence. Hence [Davydov–Yetter cochains are finite modules](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/DavydovYetter/Finite.html#CategoryTheory.Functor.finite_davydovYetterCochain) when `C` has a finite split simple family and `D` is Hom-finite.
- **The relative centre of the identity is the Drinfeld centre** — [a monoidal equivalence](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Center/Relative/Functoriality.html#CategoryTheory.Functor.RelativeCenter.centerEquiv). It is the identity case of [transporting half-braidings along `F`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Center/Relative/Functoriality.html#CategoryTheory.Functor.RelativeCenter.ofCenter), a monoidal functor from the Drinfeld centre of `C` to Z(F).

### Notable definitions and infrastructure

- **The coinduction functor** — [`V ↦ ⨁ S, F S ⊗ V ⊗ F (ᘁS)`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Center/Relative/Coinduction/Basic.html#CategoryTheory.Functor.RelativeCenter.coinduction) as an additive, linear functor into Z(F). Its half-braiding is built through its inverse, using the left pairings and [`RelativeHalfBraiding.ofInv`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Center/Relative/OfHom.html#CategoryTheory.Functor.RelativeHalfBraiding.ofInv). Once it has its adjunction, it gives the left adjoint from which the central comonad is defined.
- **The Davydov–Yetter complex** — [`C_DY(F; X, Y)`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/DavydovYetter/Basic.html#CategoryTheory.Functor.davydovYetterComplex). Its cochains are maps `X ⊗ Tₙ(F) ⟶ Tₙ(F) ⊗ Y` with coefficients in the relative centre. It is one side of the comparison 3.4.
- **The comonad cochain complex** — [`Hom(G^{n+1} X, Y)` in degree `n`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monad/Cochain/Basic.html#CategoryTheory.Comonad.cochainComplex), the other side of 3.4.

### Roadmap coverage

- **Layer 2 is done.**
- **Layer 0 is partial.** Tensor powers (0.1) and natural transformations on semisimple products (0.2) are done. Linear endofunctors (0.3) and the action functor (0.4) remain.
- **Layer 1 is partial.** The relative centre (1.1) and its comparison with the Drinfeld centre (1.2) are done. Induction (1.4) has its functor and adjunction but not its comparison with PivotalSpherical's induction for the centre. Coinduction (1.5) has its functor but not the adjunction L_F ⊣ U_F. The unitary comparison (1.3), the comparison θ (1.6), the averaging identity (1.7) and the central comonad (1.8) remain.
- **Layer 3 is partial.** The complex (3.1) and the low degrees (3.3) are done. Functoriality (3.2) and the comparison with the comonad complex (3.4) remain.
- **Layers 4–9 are untouched.**

## The frontier

- **The coinduction adjunction (1.5)** — prove L_F ⊣ U_F. Its unit is the inclusion of the unit summand, and its counit is assembled from the half-braiding and the evaluations of the left pairings. The functor is in place, and the roadmap names no outside prerequisite.
- **Sharpness in positive characteristic (4.3)** — compute `H¹_DY(Vec(ℤ/p)) ≅ Hom(ℤ/p, k) ≠ 0` in characteristic `p`. Its stated prerequisite, the low-degree description (3.3), is available.
- **The comparison θ and the averaging identity (1.6–1.7)** — give the choice-free isomorphism between coinduction and induction, then show that the composite through them is multiplication by the global dimension. This needs PivotalSpherical 6.1 and 6.2. The rest of 1.4, `F ⋙ I_F ≅ I ⋙ J_F`, needs PivotalSpherical 11.1.
- **Ocneanu rigidity in cohomological form (1.8, 3.4, 4.1)** — for separable `C`, make every object of Z(F) projective for the central comonad. Then identify the Davydov–Yetter and comonad complexes, with the sign `(−1)^{n(n+1)/2}`. Vanishing then follows from the Layer 2 result. Layer 5 onward waits on this and on PresentationsOfMonoidalCategories' F- and R-symbols.
- **Functoriality and specializations (3.2, 0.3–0.4, 4.2)** — change of coefficients, functor and source for the complex, plus the linear endofunctor category and the action functor needed for the module-category specialization of vanishing.
