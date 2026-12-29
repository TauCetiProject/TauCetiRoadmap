<!--tauceti-status:v1 {"roadmap":"GlobalGaloisDeformations","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b","ts":"2026-12-25T16:43:08Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer R04.3","remaining":"unframed ring R^univ_S for 3.4 (framed reduction done); local-to-global map, Selmer tangent space, presentation, dimension bound (3.5-3.8); 3.3 over G_{F,S}","state":"partial"},{"id":"Layer R04.4","remaining":"restriction ring maps (4.1-4.3), free quotients (4.6-4.7), determinant map (4.8), ring-level twisting isomorphisms (4.4, 4.9), torsor (4.11)","state":"partial"},{"id":"Layer R04.5","remaining":"S_Q, splitting extension and Kummer condition for 5.1; local diagonalization; 5.2-5.5, 5.7-5.8, 5.13-5.14","state":"partial"},{"id":"Layer R04.6","state":"untouched"},{"id":"Layer G8","state":"untouched"},{"id":"Layer G7","state":"untouched"}],"readme_sha":"572fcd9f21915d5d52e93494a048f22fb9f0fa59487f2ac8c7e199c736bd7582","roadmap":"GlobalGaloisDeformations","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b"}-->
# Status: GlobalGaloisDeformations

This file documents the status of the GlobalGaloisDeformations roadmap up until `f4d86a5` (2026-12-25T16:43:08Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of the four headline results are proved: freeness of dyadic twisting and shared Chebotarev selection for Taylor–Wiles primes. Framed representability now reduces to the unframed case. Layers R04.3, R04.4 and R04.5 are partial. No global deformation ring has been constructed, so the presentations, the finite-level patching data, the variable-determinant and polarized rings and the ACC presentation have not begun.

### Named results

- **Freeness of dyadic twisting** — take a rank-two representation over a local ring whose residual image is not solvable. A character whose twist of it is strictly conjugate to it is trivial, which is the §4.10 target ([`MonoidHom.eq_one_of_forall_smul_eq_conj`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/NonzeroTrace.html#MonoidHom.eq_one_of_forall_smul_eq_conj)). It now also holds for [the character action on framed deformation classes](https://taucetiproject.org/docs/TauCeti/RingTheory/Deformation/CharacterAction.html#TauCeti.Deformation.FramedStrictClass.twistAction_apply_eq_self_iff).
- **Shared Chebotarev selection** — suppose Frobenius classes detect every nonzero class and an admissible padding class is given. Then for every `q ≥ dim H` there are exactly `q` admissible degree-one primes outside any finite set with injective joint localization. This is the §5.6 target ([`NumberField.Chebotarev.exists_primes_jointly_injective`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebotarev/Selection.html#NumberField.Chebotarev.exists_primes_jointly_injective)).
- **Framing adds `n²|T| − 1` power-series variables** — given an unframed universal ring with a representative of its universal class, the relative power series ring in `n²|T| − 1` variables over it corepresents the `T`-framed problem. This is the check `globalRing_framed_vars` of §3.4 ([`TauCeti.Deformation.DeformationProblem.continuousFramedStrictClassCorepresentableBy`](https://taucetiproject.org/docs/TauCeti/RingTheory/Deformation/Complete/Framed/Representability.html#TauCeti.Deformation.DeformationProblem.continuousFramedStrictClassCorepresentableBy)).
- **Twisting changes the determinant** — twisting by `μ` matches the lifts with determinant `χ` exactly with the lifts of the twisted residual representation that have determinant `μⁿχ` ([`TauCeti.Deformation.preimage_fixedDetLiftFunctor_liftFunctorTwistIso`](https://taucetiproject.org/docs/TauCeti/RingTheory/Deformation/Twist.html#TauCeti.Deformation.preimage_fixedDetLiftFunctor_liftFunctorTwistIso)). The roots it needs come from [unique continuous principal-unit `n`-th roots over Henselian pairs](https://taucetiproject.org/docs/TauCeti/RingTheory/Henselian/PrincipalUnits.html#ContinuousMonoidHom.existsUnique_pow_eq_of_mem_principalUnitGroup), for `n` a unit.
- **Corepresentability of the formal diagonalizable group** — for Noetherian `Λ` and finitely generated commutative `G`, the completion of `Λ[G]` at the identity corepresents `A ↦ Hom(G, 1 + 𝔪_A)` on complete local `Λ`-algebras ([`TauCeti.DiagonalizableGroup.formalCoordinateAlgCorepresentableBy`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/DiagonalizableGroup/Formal/Representability.html#TauCeti.DiagonalizableGroup.formalCoordinateAlgCorepresentableBy)).

### Notable definitions and infrastructure

- **Global deformation types on complete coefficients.** A [deformation type](https://taucetiproject.org/docs/TauCeti/RingTheory/Deformation/DeformationType.html#TauCeti.Deformation.DeformationType) bundles a determinant with a local problem along each map from a local group. [The continuous `T`-framed deformation functor](https://taucetiproject.org/docs/TauCeti/RingTheory/Deformation/Complete/Framed/Lift.html#TauCeti.Deformation.continuousFramedStrictClassFunctor) extends §3.3 from Artinian to complete coefficient algebras and [agrees with the Artinian functor there](https://taucetiproject.org/docs/TauCeti/RingTheory/Deformation/Complete/Framed/Lift.html#TauCeti.Deformation.framedStrictClassFunctorIsoContinuous).
- **The Taylor–Wiles datum** ([`TauCeti.GaloisRep.TaylorWilesDatum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/TaylorWilesDatum.html#TauCeti.GaloisRep.TaylorWilesDatum)) consists of places `v ∉ S` with `Nv ≡ 1 mod pᴺ`, each with a chosen one of two distinct Frobenius eigenvalues. It comes with its `p`-group [`Δ_Q`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/TaylorWilesDatum.html#TauCeti.GaloisRep.TaylorWilesDatum.delta), and for prime `p` [`Δ_Q/pᴺ ≅ (ℤ/pᴺ)^Q`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/TaylorWilesDatum.html#TauCeti.GaloisRep.TaylorWilesDatum.deltaModPowMulEquiv).

### Roadmap coverage

**Layer R04.3 is partial.** §3.3 now exists over both Artinian and complete coefficient algebras, with the invariant local lift and the empty-frame check. It is stated for a general group with maps from local groups and has not been specialised to `G_{F,S}`. For §3.4 the passage from unframed to framed is proved, but the unframed ring `R^univ_𝒮` is not constructed. The hull and Rim–Schlessinger API exists, but no existence theorem for this functor does. §§3.5–3.8 have not begun.

**Layer R04.4 is partial.** These are done: all of §4.5, §4.10 (also on framed classes), the functor-level twisting and change of determinant of §4.4 with unique roots for odd residue characteristic, and the functor-level character action of §4.9, now on framed classes too. These are open: the ring maps of §§4.1–4.3 (only the functor-level restriction of lifts and classes exists), §§4.6–4.8, the ring-level isomorphisms of §§4.4 and 4.9, and §4.11.

**Layer R04.5 is partial.** §5.6 is proved. In §5.1 the datum, `Δ_Q` and `Δ_Q/pᴺ` exist. Still missing are `𝒮_Q`, the splitting coefficient extension and the dyadic Kummer condition. Local diagonalization, §§5.2–5.5, 5.7–5.8 and 5.13–5.14 are open.

**R04.6, G8 and G7 are untouched.**

## The frontier

- **The unframed ring `R^univ_𝒮` (§3.4)** — the framed ring now follows from it, so it is the remaining step to `R^{□T}_𝒮`. It needs an existence theorem for the continuous type-`𝒮` functor, which uses the local representability results of LocalGaloisDeformationRings Layer F. Most later layers wait on it.
- **The rest of §5.1** — the augmented type `𝒮_Q` needs §3.3 specialised to `G_{F,S}`. The coefficient extension that splits every residual characteristic polynomial is also still open.
- **Rank-two local diagonalization at Taylor–Wiles places** — `Δ_v` exists as the maximal `p`-quotient of `k(v)ˣ`. The selected-character map `𝒪[Δ_v] → R^{□,ψ}_v` remains, and it uses the framed local ring of LocalGaloisDeformationRings 1.1.
- **Quotients by free actions (§§4.6–4.7)** — `D̂(G)` is representable and the framed twisting action is free, so the next step is the quotient of a complete local affine functor by a free action of such a group.
- **Taylor–Wiles primes for odd `p` (§5.7)** — apply the proved selection theorem. It needs dual-Selmer detection from ArithmeticGaloisDuality R02.6.
