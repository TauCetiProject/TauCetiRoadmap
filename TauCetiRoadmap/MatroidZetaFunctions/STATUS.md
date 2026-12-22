<!--tauceti-status:v1 {"roadmap":"MatroidZetaFunctions","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Bergman fan, flag matroids M_F and direct-sum formula; the zeta series of §1.2, which first need a matroid characteristic polynomial","state":"partial"},{"id":"Layer 2","state":"untouched"}],"readme_sha":"402053a50efb908d8ad24c2124e7154f3c3b98d94a90eb223d71074f9c2b4209","roadmap":"MatroidZetaFunctions","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: MatroidZetaFunctions

This file documents the status of the MatroidZetaFunctions roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The maximum-weight initial matroid M_w is built, together with its exchange theorem and its invariance under constant shifts. That is the core of §1.1. The Bergman fan and flag matroids, all three zeta series, and all of Layer 2 (rationality, the functional equation, topological specialization) have not begun.

### Named results

- **Exchange for maximum-weight bases**: the bases of maximum weight satisfy the basis exchange axiom, so they are the bases of a matroid ([`Matroid.isMaxWeightBase_exchange`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/MaxWeightBase.html#Matroid.isMaxWeightBase_exchange)). It is proved from a weighted symmetric exchange, in which two maximizing bases swap elements of equal weight and both stay maximizing ([`Matroid.IsMaxWeightBase.exists_symm_exchange`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/MaxWeightBase.html#Matroid.IsMaxWeightBase.exists_symm_exchange)).
- **Bases of the initial matroid**: the bases of M_w are exactly the maximizing bases of M ([`Matroid.initial_isBase_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Initial.html#Matroid.initial_isBase_iff)), and its independent sets are the subsets of maximizing bases.
- **Constant-shift invariance**: adding a constant to every coordinate of w leaves M_w unchanged, ground set included ([`Matroid.initial_add_const`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Initial.html#Matroid.initial_add_const)). On the maximizing family, the same fact is [`Matroid.isMaxWeightBase_add_const_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/MaxWeightBase.html#Matroid.isMaxWeightBase_add_const_iff).
- **Loops of the initial matroid**: an element is a loop of M_w exactly when it lies in the ground set and in no maximizing base ([`Matroid.initial_isLoop_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Initial.html#Matroid.initial_isLoop_iff)). In particular, loops of M stay loops, as the README's convention requires.

### Notable definitions and infrastructure

- **The initial matroid** [`Matroid.initial`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Initial.html#Matroid.initial): M_w on the same ground set as M, with the same rank. Every flag matroid M_F and every coefficient of the zeta series will be built from it.
- **Maximum-weight bases** [`Matroid.IsMaxWeightBase`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/MaxWeightBase.html#Matroid.IsMaxWeightBase), with existence on a finite ground set ([`Matroid.exists_isMaxWeightBase`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/MaxWeightBase.html#Matroid.exists_isMaxWeightBase)). These are the MatroidOptimization supplier the README names, and the exchange theory above extends them.

### Roadmap coverage

Layer 1 is partial. In §1.1, the exchange theorem, the matroid M_w on the full ground set and constant-shift invariance are done. Still open in §1.1 are the Bergman fan, the flag cones σ_F, the flag matroids M_F (including independence from the choice of w in the relative interior), the identification of fan supports, and the direct-sum formula for loopless M. §1.2 (the global, local and reduced zeta series and their coefficient finiteness) is untouched. Layer 2 is untouched: the tree has no flag expansion, matroid Chow ring, functional equation or topological zeta. A search of the tree found no matroid characteristic polynomial. The Tutte polynomial [`Matroid.tuttePolynomial`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/TuttePolynomial.html#Matroid.tuttePolynomial) is present.

## The frontier

- **Flag matroids M_F**: define σ_F for flags of nonminimal flats, then prove that M_w is constant on its relative interior, so that M_F is well defined with loops retained. After that comes the direct-sum formula over successive differences for loopless M. The loop characterisation [`Matroid.initial_isLoop_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Initial.html#Matroid.initial_isLoop_iff) is the natural entry point for the Bergman fan.
- **A matroid characteristic polynomial χ_M**: every zeta coefficient needs it. The README assigns it to TuttePolynomialAndArrangements §2, and the tree does not yet contain it, so it blocks §1.2 and everything after.
- **The three zeta series**: construct Z_M, Z_M^0 and Z̄_M over Laurent polynomials in q, with normalized quotient representatives for Z̄_M and finiteness of each coefficient. Then prove the relations of [JKU] Proposition 3.3.
- **Finite flag expansion (§2.1)**: prove divisibility of χ_(M_F) by (q−1)^|F|, then rationality through unimodular flag cones. This needs §1.2.
- **Reduced functional equation (§2.2)**: this needs a full matroid Chow ring with its monomial basis and Poincaré duality. It is the largest construction in the roadmap and has no groundwork in the tree.
