<!--tauceti-status:v1 {"roadmap":"DeligneWeightsAndPurity","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052","ts":"2026-12-28T05:27:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer DWP.0","remaining":"twist–dual identity (§0.15), §0.19 comparisons with ArithmeticGaloisRepresentations §2.6, ι-weights in §0.9(ii), Hom spaces in §0.13(iii)","state":"partial"},{"id":"Layer DWP.1","state":"untouched"},{"id":"Layer DWP.2","remaining":"§2.2 for Sp(V) with its invariants consequence, §2.9, and the transform statements §§2.12–2.16","state":"partial"},{"id":"Layer DWP.3","state":"untouched"},{"id":"Layer DWP.4","state":"untouched"},{"id":"Layer DWP.5","state":"untouched"},{"id":"Layer DWP.6","state":"untouched"},{"id":"Layer DWP.7","state":"untouched"},{"id":"Layer DWP.8","state":"untouched"},{"id":"Layer DWP.9","state":"untouched"},{"id":"Layer DWP.10","state":"untouched"}],"readme_sha":"decd9e8d1638b4c3703272396442ff1cd15caa6538539ba62b803d895b0d73c2","roadmap":"DeligneWeightsAndPurity","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052"}-->
# Status: DeligneWeightsAndPurity

This file documents the status of the DeligneWeightsAndPurity roadmap up until `889d196` (2026-12-28T05:27:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of the foundational layer DWP.0, the linear algebra of weights, is done, including both weight decompositions. What it still lacks is a twist–dual identity, the §0.19 comparisons, and two clauses about `ι`-weights and `Hom` spaces. DWP.2 has its two power-series lemmas (§§2.7–2.8). Nothing has landed for the abelian-variety estimate, purity, or any later layer.

### Named results

- **An algebraic closure of `ℚ_p` is isomorphic to `ℂ`.** This supplies Weil II's coefficient isomorphism `ι` ([`TauCeti.Padic.nonempty_ringEquiv_complex`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Cardinality.html#TauCeti.Padic.nonempty_ringEquiv_complex)).
- **Weil purity from `ι`-purity at every `ι`.** Take a characteristic-zero field of at most continuum cardinality. An element of it is a Weil `q`-number of weight `n` exactly when every embedding into `ℂ` gives it modulus `q^{n/2}` ([`TauCeti.isWeilNumber_iff_forall_isIotaPure`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/AllEmbeddings.html#TauCeti.isWeilNumber_iff_forall_isIotaPure)).
- **Kronecker's theorem for Weil numbers.** An algebraic integer that is a Weil number of weight `0` is a root of unity ([`TauCeti.IsWeilNumber.isOfFinOrder_of_isIntegral`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/Integral.html#TauCeti.IsWeilNumber.isOfFinOrder_of_isIntegral)).
- **Decomposition by weights.** When every characteristic root is a Weil number, `V` splits functorially into `F`-stable parts that are pure of integer weight ([`TauCeti.isInternal_weightPart`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/Weight/Decomposition.html#TauCeti.isInternal_weightPart)). For a fixed `ι`, `Ω ⊗ V` splits in the same way by real `ι`-weights ([`TauCeti.isInternal_iotaWeightPart_baseChange`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/Weight/IotaDecomposition.html#TauCeti.isInternal_iotaWeightPart_baseChange)).
- **Poles of positive products.** Take a product of power series with nonnegative coefficients. The poles of each factor lie no closer to the origin than those of the product, which is Weil I's lemma (3.6) ([`HasProd.infEDist_poles_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/PositiveProduct.html#HasProd.infEDist_poles_le)). It rests on the fact that a meromorphic Taylor series converges exactly up to the nearest pole.

### Notable definitions and infrastructure

- [`TauCeti.IsWeilNumber`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/Basic.html#TauCeti.IsWeilNumber) is defined through the minimal polynomial, so it does not depend on the ambient field. With the real `ι`-weight, it is the language of every later weight statement.
- [`TauCeti.IsPure`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/Pure.html#TauCeti.IsPure) is purity of an endomorphism, tested on its characteristic roots, and [`TauCeti.IsMixed`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/Mixed.html#TauCeti.IsMixed) is its mixed counterpart. Both are stable under subobjects, quotients, extensions, tensor and exterior powers, twists and pairings, which are the dévissage steps later layers need.
- The weight parts [`TauCeti.weightPart`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/Weight/Decomposition.html#TauCeti.weightPart) and [`TauCeti.iotaWeightPart`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/Weight/IotaDecomposition.html#TauCeti.iotaWeightPart) are both kernels of a root-selecting factor of the characteristic polynomial ([`Polynomial.rootsFactor`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Roots.html#Polynomial.rootsFactor)). This gives one route to any decomposition by a property of eigenvalues.

### Roadmap coverage

DWP.0 is partial.

- **Done:** §§0.1–0.8, §§0.11–0.12, §0.14 and §§0.16–0.18. §0.10 now also counts as done: the tree has the trace–logarithmic-derivative identity for `det(1 − tA)` in matrix form ([`Matrix.mk_trace_pow_succ_mul_charpolyRev`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Charpoly/Zeta.html#Matrix.mk_trace_pow_succ_mul_charpolyRev)).
- **Partial:**
  - §0.15 has the weight shifts, and in the category of Frobenius modules it has the tensor and composition identities for twists ([`TauCeti.FrobeniusModuleCat.tensorTwistIso`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/Twist.html#TauCeti.FrobeniusModuleCat.tensorTwistIso), [`TauCeti.FrobeniusModuleCat.twist_twist`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/Twist.html#TauCeti.FrobeniusModuleCat.twist_twist)). The dual identity was not found.
  - §0.9 lacks the `ι`-weight union clause (ii).
  - §0.13 lacks `Hom` spaces.
  - §0.19 has graded purity and Weil–Deligne purity with its `N = 0` case ([`TauCeti.WeilDeligneParameter.isPure_iff_of_N_eq_zero`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/WeilDeligne/Pure.html#TauCeti.WeilDeligneParameter.isPure_iff_of_N_eq_zero)), but no comparison with the supplier's natural-base predicates.

DWP.2 is partial. §§2.7–2.8 are done. For §2.2, open subgroups of the points of a smooth connected affine group over a nonarchimedean local field are known to be Zariski-dense ([`TauCeti.HopfIdeal.vanishingIdeal_eq_bot_of_isOpen_of_isNonarchimedeanLocalField`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/PointTopology/Smooth/Group/ZariskiDense.html#TauCeti.HopfIdeal.vanishingIdeal_eq_bot_of_isOpen_of_isNonarchimedeanLocalField)), but no specialization to `Sp(V)` and no invariants consequence was found. §2.9 and the transform sections §§2.12–2.16 are untouched.

DWP.1 and DWP.3–DWP.10 are untouched. Related results do exist nearby: Rosati positivity for algebras with involution ([`TauCeti.IsRosatiPositive`](https://taucetiproject.org/docs/TauCeti/Algebra/Star/Rosati.html#TauCeti.IsRosatiPositive)), the Hasse bound for elliptic curves, and a primitive decomposition for graded algebras ([`TauCeti.Lefschetz.isInternal_summand`](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/Lefschetz/Basic.html#TauCeti.Lefschetz.isInternal_summand)). None of them is a roadmap target as stated.

## The frontier

- **The twist–dual identity (§0.15).** What remains is `(V^{(b)})^∨ = (V^∨)^{(b⁻¹)}`. Twists and [duals](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/Dual.html#TauCeti.FrobeniusModuleCat.dual) of Frobenius modules both exist already.
- **Scalar and Weil–Deligne comparisons (§0.19).** These would identify `IsWeilNumber` and `IsPure` with the natural-base predicates of ArithmeticGaloisRepresentations §2.6, both for `N = 0` and graded piece by graded piece. Those supplier predicates were not found under the contract's names.
- **Remaining clauses of §§0.9 and 0.13.** The first is the `ι`-weights along exact sequences and direct sums. The second is the eigenvalues `{β_j α_i⁻¹}` of `u ↦ G ∘ u ∘ F⁻¹` on `Hom(V, W)`.
- **Open subgroups of `Sp(V)(ℚ_ℓ)` (§2.2).** What remains is to apply the general Zariski-density theorem to the symplectic group and to derive the statement about invariants and coinvariants.
- **The abelian-variety Frobenius adapter (§1.1).** This is the first step towards the Rosati–Frobenius identity and the Weil estimate. It depends on AbelianSchemesAndArithmeticModuli and SchemeAndStackFoundations §0.29.
