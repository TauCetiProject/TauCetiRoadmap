<!--tauceti-status:v1 {"roadmap":"GlobalGaloisDeformations","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer R04.3","remaining":"representability, local-to-global map, Selmer tangent space, presentation and dimension bound (3.4-3.8); 3.3 not yet specialised to G_{F,S}","state":"partial"},{"id":"Layer R04.4","remaining":"restriction maps (4.1-4.3), free quotients (4.6-4.7), determinant map (4.8), ring-level twisting isomorphisms (4.4, 4.9), torsor (4.11)","state":"partial"},{"id":"Layer R04.5","remaining":"S_Q, splitting extension and Kummer condition for 5.1; local diagonalization; 5.2-5.5, 5.7-5.8, 5.13-5.14","state":"partial"},{"id":"Layer R04.6","state":"untouched"},{"id":"Layer G8","state":"untouched"},{"id":"Layer G7","state":"untouched"}],"readme_sha":"572fcd9f21915d5d52e93494a048f22fb9f0fa59487f2ac8c7e199c736bd7582","roadmap":"GlobalGaloisDeformations","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: GlobalGaloisDeformations

This file documents the status of the GlobalGaloisDeformations roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of the four headline results are proved: freeness of dyadic twisting and shared Chebotarev selection for Taylor–Wiles primes. Layers R04.3, R04.4 and R04.5 are partial. Within them, the formal diagonalizable groups of §4.5 are now complete, and the Taylor–Wiles datum has its group `Δ_Q`. No global deformation ring has been built, so representability, the presentations, the finite-level patching data, the variable-determinant rings and the ACC presentation have not begun.

### Named results

- **Freeness of dyadic twisting** — take a rank-two representation over a local ring whose residual image is not solvable. A character whose twist of it is strictly conjugate to it is trivial, which is the §4.10 target ([`MonoidHom.eq_one_of_forall_smul_eq_conj`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/NonzeroTrace.html#MonoidHom.eq_one_of_forall_smul_eq_conj)).
- **Shared Chebotarev selection** — suppose Frobenius classes detect every nonzero class and an admissible padding class is given. Then for every `q ≥ dim H` there are exactly `q` admissible primes of residue degree one outside any finite set, with injective joint localization. This is the §5.6 target ([`NumberField.Chebotarev.exists_primes_jointly_injective`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebotarev/Selection.html#NumberField.Chebotarev.exists_primes_jointly_injective)).
- **Twisting changes the determinant** — twisting by `μ` matches the lifts with determinant `χ` exactly with the lifts of the twisted residual representation that have determinant `μⁿχ` ([`TauCeti.Deformation.preimage_fixedDetLiftFunctor_liftFunctorTwistIso`](https://taucetiproject.org/docs/TauCeti/RingTheory/Deformation/Twist.html#TauCeti.Deformation.preimage_fixedDetLiftFunctor_liftFunctorTwistIso)).
- **Corepresentability of the formal diagonalizable group** — for Noetherian `Λ` and finitely generated commutative `G`, the completion of `Λ[G]` at the identity corepresents `A ↦ Hom(G, 1 + 𝔪_A)` on complete local `Λ`-algebras ([`TauCeti.DiagonalizableGroup.formalCoordinateAlgCorepresentableBy`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/DiagonalizableGroup/Formal/Representability.html#TauCeti.DiagonalizableGroup.formalCoordinateAlgCorepresentableBy)).
- **`Δ_Q` modulo `pᴺ`** — for prime `p`, the group `Δ_Q` of a level-`N` Taylor–Wiles datum has quotient by its `pᴺ`-th powers isomorphic to `(ℤ/pᴺ)^Q` ([`TauCeti.GaloisRep.TaylorWilesDatum.deltaModPowMulEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/TaylorWilesDatum.html#TauCeti.GaloisRep.TaylorWilesDatum.deltaModPowMulEquiv)).

### Notable definitions and infrastructure

- **Global deformation types** ([`TauCeti.Deformation.DeformationType`](https://taucetiproject.org/docs/TauCeti/RingTheory/Deformation/DeformationType.html#TauCeti.Deformation.DeformationType)) bundle a determinant with a local problem along each map from a local group. With the class-invariant [framed local lift](https://taucetiproject.org/docs/TauCeti/RingTheory/Deformation/LocalLift.html#TauCeti.Deformation.FramedStrictClass.localLift), they give the functor that §3.4 must represent.
- **The Taylor–Wiles datum** ([`TauCeti.GaloisRep.TaylorWilesDatum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/TaylorWilesDatum.html#TauCeti.GaloisRep.TaylorWilesDatum)) consists of places `v ∉ S` with `Nv ≡ 1 mod pᴺ` and a selected one of two distinct Frobenius eigenvalues. Its group [`Δ_Q`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/TaylorWilesDatum.html#TauCeti.GaloisRep.TaylorWilesDatum.delta) is built from the general [maximal `p`-quotient](https://taucetiproject.org/docs/TauCeti/GroupTheory/PGroup/MaximalQuotient.html#TauCeti.MaximalPQuotient), which is also the `Δ_v` needed for local diagonalization.
- **Completion of augmented algebras** ([`TauCeti.Deformation.CompleteLocalAlg.completion`](https://taucetiproject.org/docs/TauCeti/RingTheory/Deformation/Completion.html#TauCeti.Deformation.CompleteLocalAlg.completion)) turns a Noetherian augmented algebra into an object of `\hat{C}_Λ` with the expected universal property. The coordinate algebra of `D̂(G)` is built this way.

### Roadmap coverage

**Layer R04.3 is partial.** §3.3 exists as functors on Artinian coefficient algebras. It is stated for a general group with maps from local groups and has not been specialised to `G_{F,S}`. Representability, the local-to-global map, the Selmer tangent space, the presentation and the dimension bound (§§3.4–3.8) have not begun.

**Layer R04.4 is partial.** Done: all of §4.5 (points, truncation, prime-to-`p` vanishing, and now the representing algebra), §4.10, the functor-level twisting and change of determinant of §4.4, and the functor-level character action of §4.9. Open: §§4.1–4.3, §§4.6–4.8, the ring-level isomorphisms of §§4.4 and 4.9, and §4.11.

**Layer R04.5 is partial.** §5.6 is proved. In §5.1 the datum, `Δ_Q` and `Δ_Q/pᴺ` exist. Still missing: `𝒮_Q`, the splitting coefficient extension and the dyadic Kummer condition. Also open: rank-two local diagonalization, §§5.2–5.5, 5.7–5.8 and 5.13–5.14.

**Layers R04.6, G8 and G7 are untouched.**

## The frontier

- **Representability of type-`𝒮` framed deformations (§3.4)** — the functor exists. What remains is the representing ring `R^{□T}_𝒮` with its universal framed class. This needs the local representability results of LocalGaloisDeformationRings Layer F, and most of R04.3, R04.6, G8 and G7 wait on it.
- **The rest of §5.1** — the augmented type `𝒮_Q` needs §3.3 specialised to `G_{F,S}`. The coefficient extension splitting every residual characteristic polynomial is also open.
- **Rank-two local diagonalization at Taylor–Wiles places** — `Δ_v` now exists as the maximal `p`-quotient of `k(v)ˣ`. What remains is the selected-character map `𝒪[Δ_v] → R^{□,ψ}_v`, which uses the framed local ring of LocalGaloisDeformationRings 1.1.
- **Quotients by free actions (§§4.6–4.7)** — now that `D̂(G)` is representable, the next step is the quotient of a complete local affine functor by a free action of such a group.
- **Taylor–Wiles primes for odd `p` (§5.7)** — apply the proved selection theorem. This needs the dual-Selmer detection inputs from ArithmeticGaloisDuality R02.6.
