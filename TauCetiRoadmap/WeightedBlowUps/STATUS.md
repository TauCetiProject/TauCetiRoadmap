<!--tauceti-status:v1 {"roadmap":"WeightedBlowUps","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.1: chain condition ⇒ A finitely generated over A₀ (M f.g.), the TFAE and the submonoid case; §§0.2–0.5 not begun","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"Veronese invariance P(d w) ≅ P(w) is statable now at scheme level","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"affine form of the coarse-space theorem (§4.5) is statable now","state":"untouched"},{"id":"Layer 5","remaining":"ring form of Quek's valuative criterion (§5.3) is statable now","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"c2b629e81e8480d014801d81a66e546e1f1e59a90512ab089cb488cab61b42ed","roadmap":"WeightedBlowUps","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: WeightedBlowUps

This file documents the status of the WeightedBlowUps roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has only just begun. Layer 0 is partial: two of the implications in the Noetherian criterion for multigraded rings (§0.1) are proved, and that is all. Layers 1–7 are untouched.

### Named results

- **Noetherian implies the chain condition on homogeneous ideals**: in a Noetherian graded ring, the homogeneous ideals satisfy the ascending chain condition. This is the easy direction of §0.1 ([`HomogeneousIdeal.wellFoundedGT`](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/Noetherian.html#HomogeneousIdeal.wellFoundedGT)).
- **The degree-zero part is Noetherian**: if the homogeneous ideals of a commutative graded ring satisfy the ascending chain condition, then its degree-zero part is a Noetherian ring. This holds for any grading, not only one by a finitely generated group ([`isNoetherianRing_gradeZero`](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/Noetherian.html#TauCeti.GradedAlgebra.isNoetherianRing_gradeZero)).
- **Homogeneous pieces are Noetherian modules**: under the same chain condition, every piece `A_m` is a Noetherian module over `A₀` whenever degrees cancel on the right, as they always do in a group ([`isNoetherian_gradeSubmodule`](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/Noetherian.html#TauCeti.GradedAlgebra.isNoetherian_gradeSubmodule)).

### Notable definitions and infrastructure

- **Pieces as modules over degree zero, and extension to ideals.** Each homogeneous piece is regarded as an `A₀`-submodule of `A` ([`gradeSubmodule`](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/Basic.html#TauCeti.GradedAlgebra.gradeSubmodule)). Extending a submodule of a piece to the ideal it generates is an order embedding into homogeneous ideals ([`spanIdealOrderEmbedding`](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/Noetherian.html#TauCeti.GradedAlgebra.spanIdealOrderEmbedding)). It carries chain conditions from homogeneous ideals down to the pieces.

### Roadmap coverage

**Layer 0 is partial.** In §0.1, the implication from Noetherian to the chain condition is proved, and so are the consequences of the chain condition for `A₀` and for each `A_m`. Three things in §0.1 are still missing:

- the step from the chain condition to finite generation of `A` over `A₀`;
- `isNoetherianRing_tfae` as a single statement;
- the Noetherianity of `A_N` for a finitely generated submonoid `N`.

Searches of the tree index for §§0.2–0.5 found no declarations for any of them: the anti-equivalence between `M`-gradings and actions of `D(M)`, quotients by diagonalizable groups, change of group, or the multihomogeneous `Proj` of periodic rings. Some suppliers named in the README do exist, among them [`homogeneousUnitDegrees`](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/Homogeneous/Units.html#TauCeti.homogeneousUnitDegrees), [`exists_grade_mul_eq_pow`](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/Veronese/Basic.html#TauCeti.GradedAlgebra.exists_grade_mul_eq_pow) and the Rees algebra of a single ideal sheaf.

**Layers 1–7 are untouched.** The searches found no stack-theoretic `𝒫roj`, no weighted projective stack and no Rees algebra of a filtration of ideal sheaves. They also found nothing for the weighted blow-up, valuative `ℚ`-ideals or multi-weighted blow-ups. None of the four `Suggested.lean` targets has a declaration in the tree index.

## The frontier

- **The Noetherian criterion (§0.1).** What remains is to show that the chain condition on homogeneous ideals makes `A` finitely generated over `A₀` when `M` is finitely generated. The route is to reduce to a free subgroup of finite index and then induct over quadrants. With that step, `isNoetherianRing_tfae` follows from the results above and the Hilbert basis theorem. The submonoid statement then follows by Gordan's lemma.
- **Veronese invariance of weighted projective schemes (§2.2).** The target is `P(d w) ≅ P(w)` over `Spec R`. It is stated in `Suggested.lean` and needs only Mathlib's `Proj`, so it can be attempted now, independently of Layers 0–1.
- **The classical weighted blow-up is a blow-up, affine form (§4.5).** The target: for a finitely generated `⊕ I_n tⁿ ⊆ A[t]`, `Proj` of it is `Proj A[I_d t]` for every positive multiple `d` of some `e`. It is statable now and should come from `exists_grade_mul_eq_pow` together with Veronese invariance of `Proj`.
- **Quek's valuative criterion (§5.3).** The target is integrality over a finitely generated graded subalgebra of `A[t]`, characterised by valuations. It is also statable now.
- **Gradings as diagonalizable actions (§0.2).** This is the gateway to every stack-level layer. The stack-theoretic `𝒫roj`, weighted projective stacks and the weighted blow-up itself are further blocked on the algebraic stacks, coarse moduli spaces and quasi-coherent sheaves of SchemeAndStackFoundations §§1.18–1.23.
