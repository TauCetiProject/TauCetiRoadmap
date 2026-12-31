<!--tauceti-status:v1 {"roadmap":"AlgebraicWeakFactorizationSystems","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5","ts":"2026-12-26T12:17:55Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.1.3 stability of strict creation of split coequalizers under strict pullback; the monoid strict-monadicity checks","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"52ed220d677560cea5552f762ddf4a77a44fc543386e50e26e8aad793b2c0885","roadmap":"AlgebraicWeakFactorizationSystems","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5"}-->
# Status: AlgebraicWeakFactorizationSystems

This file documents the status of the AlgebraicWeakFactorizationSystems roadmap up until `c7483bb` (2026-12-26T12:17:55Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is nearly complete. The strict monadicity theorem and the theory of monads over the codomain are proved, and stability of strict creation under strict pullback is the one piece still to come. Nothing from Layer 2 onward has begun: no algebraic weak factorization system has been defined yet.

### Named results

- **The strict monadicity theorem** — a right adjoint has comparison functor an isomorphism of categories exactly when it strictly creates coequalizers of split pairs ([`Functor.isStrictlyMonadic_iff_strictlyCreatesSplitCoequalizers`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monad/StrictMonadicity.html#CategoryTheory.Functor.isStrictlyMonadic_iff_strictlyCreatesSplitCoequalizers); Mac Lane VI.7.1).
- **Strict comonadicity** — the dual: a left adjoint is strictly comonadic exactly when it strictly creates equalizers of cosplit pairs ([`Functor.isStrictlyComonadic_iff_strictlyCreatesSplitEqualizers`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monad/StrictMonadicity.html#CategoryTheory.Functor.isStrictlyComonadic_iff_strictlyCreatesSplitEqualizers)).
- **Bourke–Garner's recognition of monads over the codomain** — a monad on the arrow category is isomorphic to one over the codomain exactly when the identities carry algebra structures that are compatible with squares. Those structures are then unique ([`Monad.exists_iso_isOverCodomain_iff_nonempty_identityAlgebras`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monad/OverCodomain/Basic.html#CategoryTheory.Monad.exists_iso_isOverCodomain_iff_nonempty_identityAlgebras); BG Prop 5). The dual for comonads over the domain is also proved.
- **The pullback-fibration criterion** — when `C` has pullbacks, a monad on `Arrow C` is isomorphic to one over the codomain exactly when its forgetful functor from algebras is a discrete pullback-fibration ([`Monad.exists_iso_isOverCodomain_iff_isDiscretePullbackFibration_forget`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monad/OverCodomain/PullbackFibration.html#CategoryTheory.Monad.exists_iso_isOverCodomain_iff_isDiscretePullbackFibration_forget); BG Prop 8).

### Notable definitions and infrastructure

- **Strict monadicity** ([`Functor.IsStrictlyMonadic`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monad/StrictMonadicity.html#CategoryTheory.Functor.IsStrictlyMonadic)) is the notion the Beck theorem of Layer 3 will be stated with. It is proved independent of the chosen adjunction.
- **The split-epimorphism monad** ([`splitEpiMonad`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monad/OverCodomain/SplitEpi.html#TauCeti.splitEpiMonad)) sends `f` to `(f, 𝟙) : A ⨿ B ⟶ B` on any category with binary coproducts. It is over the codomain, and its algebras are the maps with a chosen section. This is the monad half of the split-epimorphism AWFS of §5.1.1.
- **Discrete pullback-fibrations** ([`Functor.IsDiscretePullbackFibration`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/FiberedCategory/DiscretePullbackFibration.html#CategoryTheory.Functor.IsDiscretePullbackFibration)) are functors to the arrow category with unique cartesian lifts of pullback squares, as in BG §3.4.

### Roadmap coverage

Layer 1 is done except for §1.1.3 and two of its checks. §1.1.3 says that strict creation of split coequalizers is stable under strict pullback; nothing realising it appears in the tree. The missing checks are that monoids over `Type u` are strictly monadic and that a monadic but not strictly monadic example exists. Section 1.2 is complete, including its split-epimorphism check. Layers 2 through 8 are untouched. A search of the tree finds no definition of an algebraic weak factorization system, no canonical lifting, no double categories of algebras over the commutative-squares double category, no `Sq(F)`, no lifting operations against categories over `Arrow C`, and no fibre-square construction. The strict double category of commutative squares that Layer 3 builds on is already present.

## The frontier

- **Strict pullback stability (§1.1.3)** — prove that the projection of a strict pullback of a functor that strictly creates split coequalizers inherits strict creation. This is the input BG §4.5 needs, and it closes Layer 1.
- **The definition of an AWFS (§2.1.2, §2.1.1)** — a functorial factorization with comonad and monad structures on `(Lfun, ε)` and `(Rfun, η)` satisfying the distributive law. The over-the-domain and over-the-codomain theory of Layer 1 is now in place for §2.1.1. The definition depends on WeakFactorizationSystems §3.1.1.
- **Coalgebras, algebras and the canonical lifting (§2.2)** — the categories `L-Coalg` and `R-Alg`, the filler `s ≫ Z (u, v) ≫ p`, and the cofree and free (co)algebra structures. These become reachable as soon as §2.1.2 lands.
- **The split-epimorphism AWFS (§5.1.1)** — its monad exists. The comonad, the distributive law, and the route through the Beck theorem (§3.2.2) remain.
- **Layer 1 checks** — strict monadicity of the forgetful functor from monoids, and the pairs-of-isomorphic-monoids counterexample. Both are small and independent of everything else.
