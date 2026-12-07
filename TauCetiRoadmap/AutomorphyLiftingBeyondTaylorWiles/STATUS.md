<!--tauceti-status:v1 {"roadmap":"AutomorphyLiftingBeyondTaylorWiles","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"local systems, Hecke operators and algebras T_{Q,ψ}, m_Q and module form of e_Q, residual independence/duality, Serre modularity; only abstract e_Q exists","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"1d19332f2a07c647299663497b4e58e4f66000ea522ed93488af98407527cf89","roadmap":"AutomorphyLiftingBeyondTaylorWiles","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: AutomorphyLiftingBeyondTaylorWiles

This file documents the status of the AutomorphyLiftingBeyondTaylorWiles roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has barely begun. The only piece in place is the commutative-algebra core of the Taylor–Wiles projector `e_Q` from Layer 0 (§0.4), proved for an abstract algebra rather than for the Hecke algebra it is meant to act on. Nothing toward the deformation data, the Conjecture B package, the Taylor–Wiles level comparison, the patching data or the automorphy application has landed. The README records that none of the headline theorems can yet be stated against the pinned libraries.

### Notable definitions and infrastructure

- **The Taylor–Wiles projector** — [`Ideal.taylorWilesProjector`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/FactorialPower/TaylorWiles.html#Ideal.taylorWilesProjector) is the factorial idempotent `lim_n (∏_{x ∈ Q} q x (V x))^{n!}`. It is proved idempotent and independent of the lifts of the polynomials `q x` modulo `I`, and it is natural under algebra maps into `I`-adically separated algebras. Modulo a prime containing `I`, it is identified as 1 or 0 according to whether some `V x` is a root of `q x`, and under the Taylor–Wiles eigenvalue condition it [selects the eigenvalue `a x`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/FactorialPower/TaylorWiles.html#Ideal.Quotient.mk_taylorWilesProjector_eq_one_iff_of_mem). Once `T_{Q,ψ}` exists, §0.4 is meant to specialise this object.
- **Rigidity of idempotents modulo the radical** — in an `I`-adically Hausdorff algebra, [idempotents congruent modulo the radical of `I S` are equal](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/Idempotent.html#IsHausdorff.eq_of_isIdempotentElem_of_sub_mem_radical). This kind of rigidity is what lets idempotents built from factorial powers be pinned down by data modulo the radical.

### Roadmap coverage

Layer 0 is partial. Of §0.4, the projector's definition, idempotence, independence of lifts and prime-by-prime description hold for an abstract commutative algebra. Still missing from §0.4 are the maximal ideal `m_Q` and the module-level statement `e_Q M = ⊕ M_𝔫`. The local systems `O(ψ)` (§0.1), the Hecke and diamond operators (§0.2), the Hecke algebras `T^an_{Q,ψ}` and `T_{Q,ψ}` (§0.3), residual independence and duality (§0.5) and Serre modularity of minimal level (§0.6) are all absent. Layers 1 through 5 are untouched: no work toward them appears in the material behind this report, and `Suggested.lean` lists for each headline theorem the carriers it still lacks.

## The frontier

- **The module form of the projector (§0.4).** Prove that on a finite module supported above `m`, `e_Q` projects onto the sum of the localizations at the maximal ideals where no `V x` is congruent to a root of `q x`, and that this is `M_{m_Q}` under the eigenvalue condition. This is pure commutative algebra and needs no new carriers.
- **Hecke data at Taylor–Wiles level (§§0.1–0.3, 0.5).** The Iwahori-character local systems, the operators `T_{α,k}`, `V_x` and the diamond operators, and the finite Hecke algebras. These are blocked on the local systems and Hecke correspondences of ArithmeticLocallySymmetricSpaces and on the simultaneous-image finiteness of IntegralHeckeAndGaloisDeterminants.
- **The rank-one case and the numerical coincidence (§§1.6, 1.8).** Both are blocked on Galois deformation rings: of a character for `GL_1`, and of type `S_Q` with adjoint Selmer groups for the general count.
- **The rank-two comparison at Taylor–Wiles level (§3.5).** This needs the cohomology of arithmetic quotients of `Res_{F/ℚ} PGL_2` with Iwahori-character coefficients, together with their degeneracy maps.
- **Patching and the automorphy application (Layers 4–5).** This waits on perfect localized Betti complexes over the Taylor–Wiles group rings and on the patching and support theorems of DeformationAndDerivedPatchingAlgebra.
