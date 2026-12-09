<!--tauceti-status:v1 {"roadmap":"TemperleyLiebOperatorAlgebras","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.8 surjectivity and Gaussian braid units; 1.7 blocks and braid image order; 1.6 Potts-FK; comparisons 1.1-1.4; 1.5 Powers-state comparison","state":"partial"},{"id":"Layer 2","remaining":"2.2 Bratteli diagram, IsAF and K0 of the tower; matching the quotient sign isomorphisms with the C*-tower","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"dc9864308997afffac8a60fe2a6cdd9c98dea199d0bac11f2f06b59fc028b60f","roadmap":"TemperleyLiebOperatorAlgebras","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: TemperleyLiebOperatorAlgebras

This file documents the status of the TemperleyLiebOperatorAlgebras roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The negative-parameter positivity theorem of Layer 2 is proved, which completes section 2.1. Layer 1 has its two finite realisations well advanced: the `√2` Clifford model is complete apart from its blocks and the order of its braid image, and the `√3` cubic model is done except for surjectivity and braid finiteness. The comparison sections 1.1–1.6, the Bratteli diagram (2.2), the unitary category (Layer 3) and the affine theory (Layer 4) have not begun.

### Named results

- **Positivity at negative loop parameters** — for real `δ < 0`, the signed closure forms `(−1)^n T_n(x† x)` are nonnegative on every number of strands exactly when `−δ` is an admissible Jones parameter ([`markovTrace_neg_one_pow_nonneg_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Sign/Positivity.html#TauCeti.TemperleyLieb.markovTrace_neg_one_pow_nonneg_iff)). Equivalently, the normalised traces are positive exactly when `|δ|` is admissible ([`forall_inv_pow_mul_map_star_mul_self_nonneg_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Sign/Positivity.html#TauCeti.TemperleyLieb.IsMarkovTrace.forall_inv_pow_mul_map_star_mul_self_nonneg_iff)). This is the roadmap's first main theorem (TauCeti#42923).
- **The even Clifford model at `δ = √2`** — a surjective, adjoint-preserving map from `TL_m(√2)` onto the even complex Clifford algebra matches the Markov trace with `(√2)^m` times the scalar trace and has the trace radical as its kernel ([`exists_evenCliffordModel`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/EvenClifford/Quotient.html#TauCeti.TemperleyLieb.exists_evenCliffordModel)). The Jones quotient at `√2` is therefore [isomorphic to the even Clifford algebra](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/EvenClifford/Quotient.html#TauCeti.TemperleyLieb.IsMarkovTrace.quotientEvenCliffordEquiv).
- **The Jones quotient at `δ = √3` inside the cubic torus** — the cubic comparison map has [kernel equal to the trace radical](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/CubicTorus/Quotient.html#TauCeti.TemperleyLieb.IsMarkovTrace.traceRadical_eq_ker_cubicHom), and every Markov trace is `(√3)^m` times the torus's scalar coefficient along it ([`apply_eq_mul_cubicScalarCoefficient_cubicHom`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/CubicTorus/Trace.html#TauCeti.TemperleyLieb.IsMarkovTrace.apply_eq_mul_cubicScalarCoefficient_cubicHom)). The Jones quotient therefore [embeds](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/CubicTorus/Quotient.html#TauCeti.TemperleyLieb.IsMarkovTrace.quotientCubicHom) in the inversion-fixed subalgebra. Its image is not yet shown to be all of that subalgebra.
- **The Clifford braid representation at `√2`** — the units `g_j = −(1 + c_j c_(j+1))/√2` are unitary of [order exactly 8](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/EvenClifford/Braid.html#TauCeti.TemperleyLieb.orderOf_cliffordBraidUnit), satisfy the braid relations, and give a [representation of the braid group](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/EvenClifford/Braid.html#TauCeti.TemperleyLieb.cliffordBraidRep) whose conjugation action [permutes the Majorana generators up to sign](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/EvenClifford/Braid.html#TauCeti.TemperleyLieb.exists_cliffordBraidRep_mul_majorana_mul_inv).

### Notable definitions and infrastructure

- **The sign isomorphism** ([`signEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Sign.html#TauCeti.TemperleyLieb.signEquiv)) — `TL_n(δ) ≅ TL_n(−δ)` over any commutative ring, negating each generator. It turns every positivity or quotient statement at `δ > 0` into one at `−δ`, including [star-algebra isomorphisms of the trace-radical quotients](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Sign.html#TauCeti.TemperleyLieb.IsMarkovTrace.quotientSignStarAlgEquiv).
- **The cubic quantum torus** ([`CubicTorus`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/CubicTorus/Basic.html#TauCeti.TemperleyLieb.CubicTorus)) and its [inversion-fixed subalgebra](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/CubicTorus/Basic.html#TauCeti.TemperleyLieb.cubicFixed) — the `3^N`-dimensional model with a faithful trace. The Gaussian braid units and the block decomposition of section 1.8 will be built on it.
- **Adjoints on twisted group algebras** ([`instStarRing`](https://taucetiproject.org/docs/TauCeti/Algebra/MonoidAlgebra/Twisted/Star.html#TauCeti.TwistedMonoidAlgebra.instStarRing)) — given a star factor set, the twisted group algebra gets an adjoint. Its identity coefficient is a [faithful positive functional](https://taucetiproject.org/docs/TauCeti/Algebra/MonoidAlgebra/Twisted/Positive.html#TauCeti.TwistedMonoidAlgebra.identityCoefficient), by a Parseval identity. None of this is specific to `√3`.

### Roadmap coverage

- **Layer 1 is partial.**
  - In 1.7, the comparison map, the trace identity, the kernel, the adjoint and inclusion compatibilities and the braid units are proved. Still missing are the matrix blocks, the Pauli realisation, the path-label identification, the expectation, Jones's generator convention, the order `2^m m!` of the braid image and the closure formula.
  - In 1.8, the torus, adjoint, faithful trace, inversion, fixed subalgebra, comparison map, trace identity and kernel are proved. Still missing are `dim C_N = (3^N + 1)/2`, surjectivity (so `exists_cubicFixedModel` itself), universality of the torus, the blocks, the Gaussian braid units and `finite_gaussianBraid_closure`.
  - 1.5 has only the spin representation's adjoint. Sections 1.1–1.4 wait on TemperleyLieb's diagram category, cell modules and negligible ideal, and 1.6 has nothing.
- **Layer 2 is partial.** 2.1 is done, including the sign isomorphisms of the trace-radical quotients. Their identification with Subfactors 3.3's C*-tower is not stated. The Bratteli diagram (2.2) is untouched.
- **Layers 3 and 4 are untouched.**

## The frontier

- **The cubic model `exists_cubicFixedModel`** — only surjectivity remains. The roadmap gets it by dimension count: `dim C_(m−1) = (3^(m−1) + 1)/2` from the basis of inversion-symmetric pairs, against `dim Q_m` from Subfactors 3.3's `A_5` path model.
- **Finite braid images** — at `√2`, the order `2^m m!` follows from the signed-permutation action already proved, together with the kernel `{±1}`. At `√3`, the Gaussian braid units and `finite_gaussianBraid_closure` can now be stated directly on the torus.
- **Matrix blocks at `√2` and `√3`** — the Pauli and clock-and-shift realisations, plus the identification with the path blocks of 1.4. They need SpinRepresentations Layers 0–1 at `√2` and 1.4's path model for the labels.
- **The Potts–Fortuin–Kasteleyn identity** — `pottsPartition_eq_fkPartition` (1.6) needs only finite graphs and partition-function adapters.
- **The Bratteli diagram, comparisons 1.1–1.4 and Layers 3–4** — these are blocked on CStarClassification CL2, TemperleyLieb's diagram category, `presentedTLEquiv`, cell modules and negligible ideal, and (for Layer 3) CategoricalOperatorAlgebras' dagger tensor interfaces.
