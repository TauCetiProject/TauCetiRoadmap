<!--tauceti-status:v1 {"roadmap":"GlobalGaloisDeformations","to_sha":"a1cd4412025a85f6b77e5ab9b98e126f199a10c2","ts":"2026-12-14T21:30:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer R04.3","remaining":"representability, local-to-global map, Selmer tangent space, presentation and dimension bound (3.4-3.8); 3.3 not yet specialised to G_{F,S}","state":"partial"},{"id":"Layer R04.4","remaining":"restriction maps (4.1-4.3), representing algebras of 4.5, free quotients and chunks (4.6-4.7), determinant map, ring-level twisting automorphisms, torsor (4.8-4.9, 4.11)","state":"partial"},{"id":"Layer R04.5","remaining":"Delta_Q, S_Q and splitting extension for the 5.1 datum; local diagonalization; 5.2-5.5, 5.7-5.8, 5.13-5.14","state":"partial"},{"id":"Layer R04.6","state":"untouched"},{"id":"Layer G8","state":"untouched"},{"id":"Layer G7","state":"untouched"}],"readme_sha":"493d03919d03f5d57481190c54ab4b37ae74f08767bdcac54eb45b428201d00d","roadmap":"GlobalGaloisDeformations","to_sha":"a1cd4412025a85f6b77e5ab9b98e126f199a10c2"}-->
# Status: GlobalGaloisDeformations

This file documents the status of the GlobalGaloisDeformations roadmap up until `a1cd441` (2026-12-14T21:30:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of the four headline results are proved: freeness of dyadic twisting and shared Chebotarev selection for Taylor–Wiles primes. Layers R04.3, R04.4 and R04.5 are partial. Global deformation data, twisting and formal diagonalizable groups exist at the level of functors and points, and the rank-two Taylor–Wiles datum now exists as a structure. No global deformation ring has been built yet. So representability, the presentations, the finite-level patching data, the variable-determinant rings and the ACC presentation have not begun.

### Named results

- **Freeness of dyadic twisting** — take a rank-two representation over a local ring whose residual image is not solvable. A character whose twist of it is strictly conjugate to it is trivial, which is the §4.10 target ([`MonoidHom.eq_one_of_forall_smul_eq_conj`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/NonzeroTrace.html#MonoidHom.eq_one_of_forall_smul_eq_conj)).
- **Shared Chebotarev selection** — suppose Frobenius classes detecting every nonzero class are given, along with an admissible padding class. Then for every `q ≥ dim H` there are exactly `q` admissible primes of residue degree one outside any finite set, with injective joint localization. This is the §5.6 target ([`NumberField.Chebotarev.exists_primes_jointly_injective`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebotarev/Selection.html#NumberField.Chebotarev.exists_primes_jointly_injective)).
- **Free action of quotient characters on framed deformations** — in rank two with nonsolvable residual image, characters of a quotient act on framed deformation classes with trivial stabilizers ([`TauCeti.Deformation.FramedStrictClass.twistAction_apply_eq_self_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Deformation/CharacterAction.html#TauCeti.Deformation.FramedStrictClass.twistAction_apply_eq_self_iff)).
- **Twisting changes the determinant** — twisting by `μ` matches the lifts with determinant `χ` exactly with the lifts of the twisted residual representation with determinant `μⁿχ` ([`TauCeti.Deformation.preimage_fixedDetLiftFunctor_liftFunctorTwistIso`](https://taucetiproject.org/docs/TauCeti/RingTheory/Deformation/Twist.html#TauCeti.Deformation.preimage_fixedDetLiftFunctor_liftFunctorTwistIso)).
- **The truncation isomorphism for the formal torus** — if `n ∈ I` and `I^{m+1} = 0`, the formal points of `D((ℤ/nᵐ)^ι)` map bijectively to those of `D(ℤ^ι)` ([`TauCeti.DiagonalizableGroup.formalPointsTorusTruncationMulEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/DiagonalizableGroup/Formal.html#TauCeti.DiagonalizableGroup.formalPointsTorusTruncationMulEquiv)).

### Notable definitions and infrastructure

- **Global deformation types** ([`TauCeti.Deformation.DeformationType`](https://taucetiproject.org/docs/TauCeti/RingTheory/Deformation/DeformationType.html#TauCeti.Deformation.DeformationType)) bundle a determinant with a local problem along each map from a local group. Together with the class-invariant [framed local lift](https://taucetiproject.org/docs/TauCeti/RingTheory/Deformation/LocalLift.html#TauCeti.Deformation.FramedStrictClass.localLift), they give the functor that §3.4 must represent and the data that classifies the local-to-global map of §3.5.
- **The Taylor–Wiles datum** ([`TauCeti.GaloisRep.TaylorWilesDatum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/TaylorWilesDatum.html#TauCeti.GaloisRep.TaylorWilesDatum)) consists of places `v ∉ S` with `Nv ≡ 1 mod pᴺ` and a selected one of two distinct Frobenius eigenvalues. It can be lowered in level and extended in coefficients. Later auxiliary-level constructions take it as input.
- **Twisting as a natural isomorphism** of the framed lifting functor ([`TauCeti.Deformation.liftFunctorTwistIso`](https://taucetiproject.org/docs/TauCeti/RingTheory/Deformation/Twist.html#TauCeti.Deformation.liftFunctorTwistIso)) and of the deformation functor ([`TauCeti.Deformation.strictClassFunctorTwistIso`](https://taucetiproject.org/docs/TauCeti/RingTheory/Deformation/Twist.html#TauCeti.Deformation.strictClassFunctorTwistIso)). Once representing rings exist, these give the ring identifications of §4.4.

### Roadmap coverage

**Layer R04.3 is partial.** §3.3 is in place as functors on Artinian coefficient algebras, but it is stated for a general group with maps from local groups and has not been specialised to `G_{F,S}`. §§3.4–3.8 are open: representability, the local-to-global map, the Selmer tangent space, the presentation and the dimension bound.

**Layer R04.4 is partial.** Done: the freeness theorem of §4.10, twisting and the change of determinant as functor isomorphisms (§4.4), and the points, truncation and prime-to-`p` statements of §4.5. The functor-level part of §4.9 is also done: characters of a locally constant quotient act on framed deformation classes ([`TauCeti.Deformation.FramedStrictClass.twistAction`](https://taucetiproject.org/docs/TauCeti/RingTheory/Deformation/CharacterAction.html#TauCeti.Deformation.FramedStrictClass.twistAction)), and those whose rank-th power is trivial preserve the fixed-determinant locus. Open: §§4.1–4.3, the representing algebras of §4.5, §§4.6–4.8, the ring automorphisms of §4.9, and §4.11.

**Layer R04.5 is partial.** §5.6 is proved. In §5.1 the datum exists, but `Δ_Q`, `Δ_Q/pᴺ`, the augmented problem `𝒮_Q` and the splitting coefficient extension do not. Open: the rank-two local diagonalization, §§5.2–5.5, 5.7–5.8 and 5.13–5.14.

**Layers R04.6, G8 and G7 are untouched.**

## The frontier

- **Representability of type-`𝒮` framed deformations (§3.4)** — the functor exists. What remains is the representing ring `R^{□T}_𝒮` and its universal framed class. This needs the local representability results of LocalGaloisDeformationRings Layer F, and most of R04.3, R04.6, G8 and G7 waits on it.
- **The rest of §5.1** — build `Δ_Q` and the quotient `Δ_Q/pᴺ ≅ (ℤ/pᴺ)^{#Q}`, which is now within reach because `pᴺ` is known to divide each `#k(v)ˣ`. Then build the augmented type `𝒮_Q`, which needs §3.3 specialised to `G_{F,S}`, and the coefficient extension that splits the residual image.
- **Rank-two local diagonalization at Taylor–Wiles places** — the selected-character map `𝒪[Δ_v] → R^{□,ψ}_v` from LocalGaloisDeformationRings 1.1.
- **Representing algebra of the formal diagonalizable group (§4.5)** — the points equivalence exists. What remains is the completion of `𝒪[a]` at the identity as the representing object, together with the formal torus as a group functor.
- **Taylor–Wiles primes for odd `p` (§5.7)** — apply the proved selection theorem. This needs the dual-Selmer detection inputs from ArithmeticGaloisDuality R02.6.
