<!--tauceti-status:v1 {"roadmap":"KLRAlgebras","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"graded rank of Polₙ, the idempotent eₙ and NHₙ ≅ Pₙ^(⊕[n]!), gdim L(n) and uniqueness of graded simples, Kato's theorem","state":"partial"},{"id":"Layer 1","remaining":"the crossing and degree filtrations of R(ν), its anti-involution and strand reversal","state":"partial"},{"id":"Layer 2","remaining":"the action of R(ν) on Pol(ν), faithfulness, basis theorem, straightening, associated graded, centre and rank","state":"partial"},{"id":"Layer 3","remaining":"induction and restriction, freeness, Mackey, divided-power idempotents, and the Serre decomposition beyond aᵢⱼ = −1","state":"partial"},{"id":"Layer 4","remaining":"the diagram-counting form and its properties, the comparison with QEA's form, simple modules and characters","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"finite generation and projectivity of R^Λ(ν), the functors Eᵢ and Fᵢ, and V(Λ) ≅ K₀(R^Λ)","state":"partial"}],"readme_sha":"e22bb87db5f9caea2474f0aad3d651b151cb543979e46b98935040d6f84e43a1","roadmap":"KLRAlgebras","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: KLRAlgebras

This file documents the status of the KLRAlgebras roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The nilHecke algebra is built up to its graded module theory. The KLR algebra is defined, graded and independent of parameters in finite type, but has no polynomial representation or basis theorem yet. Layer 3 has only the smallest Serre decomposition, cyclotomic quotients have only structural results, and Layer 5 is untouched.

### Named results

- **The nilHecke algebra is a matrix algebra over its centre**: over every commutative ring, the polynomial representation identifies `NHₙ` with [`End_(Λₙ)(Polₙ)`](https://taucetiproject.org/docs/TauCeti/Algebra/NilHecke/Endomorphisms.html#TauCeti.NilHeckeAlgebra.polynomialRepresentationAlgEquiv), hence with [`n! × n!` matrices over `Λₙ`](https://taucetiproject.org/docs/TauCeti/Algebra/NilHecke/Endomorphisms.html#TauCeti.NilHeckeAlgebra.matrixAlgEquiv), and its [centre is exactly the symmetric polynomials](https://taucetiproject.org/docs/TauCeti/Algebra/NilHecke/Endomorphisms.html#TauCeti.NilHeckeAlgebra.center_eq_map_symmetricSubalgebra).
- **Polynomials are free of rank n! over symmetric polynomials**: over every commutative ring, with the [Artin monomial basis](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/ArtinBasis.html#TauCeti.artinMonomialBasis) and the [Schubert basis](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Demazure/Schubert.html#TauCeti.schubertBasis). The pairing `(f, g) ↦ ∂_(w₀)(fg)` is [perfect](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Demazure/Pairing.html#TauCeti.isPerfPair_longestDemazure), and `∂_(w₀)` [is the symmetrizer](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Demazure/Symmetrizer.html#TauCeti.demazurePerm_revPerm_apply).
- **The grading of the KLR algebra**: for homogeneous parameters, `R` is a [`ℤ`-graded algebra](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Grading.html#TauCeti.KLR.QuiverHeckeAlgebra.instGradedAlgebra). A dot on a strand of colour `i` has degree `2dᵢ` and a crossing has degree `−(αᵢ, αⱼ)`.
- **Parameter independence in finite type**: in every finite type, multiply laced included, all homogeneous parameters give [isomorphic KLR algebras](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Holonomy.html#TauCeti.KLR.QuiverHeckeAlgebra.nonempty_algEquiv_of_isFiniteType) and [isomorphic cyclotomic quotients](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Cyclotomic/Holonomy.html#TauCeti.KLR.CyclotomicQuiverHeckeAlgebra.nonempty_algEquiv_of_isFiniteType) over every commutative ring. For simply laced data, the isomorphism class is governed by [a class in `H¹` of the Dynkin diagram](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Parameters/Holonomy.html#TauCeti.KLR.Parameters.exists_rescale_eq_iff_ratioClass_eq).
- **The Serre decomposition for `aᵢⱼ = −1`**: for any `aⱼᵢ`, the projective module of `e(iji)` is [the direct sum](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Serre.html#TauCeti.KLR.QuiverHeckeAlgebra.serreEquiv) of those of `e(j i⁽²⁾)` and `e(i⁽²⁾ j)`. This is the `m = 2` case.

### Notable definitions and infrastructure

- The [quiver Hecke algebra](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Presentation.html#TauCeti.KLR.QuiverHeckeAlgebra) `Rₙ` is presented on all colour sequences of length `n`. It [splits by content](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Content.html#TauCeti.KLR.QuiverHeckeAlgebra.contentAlgEquiv) into the roadmap's `R(ν)`, which have base change, relabelling and rescaling. With one colour, `Rₙ` is [the nilHecke algebra with negated crossings](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/SingleColour.html#TauCeti.KLR.QuiverHeckeAlgebra.nilHeckeEquiv).
- The [cyclotomic quotient](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Cyclotomic/Basic.html#TauCeti.KLR.CyclotomicQuiverHeckeAlgebra) also splits by content, and `R^Λ(ν)` [depends only on `Λ` on the support of `ν`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Cyclotomic/Content.html#TauCeti.KLR.CyclotomicQuiverHeckeAlgebra.contentAlgEquivOfEqOn). Its dots are integral and generate [a finite module](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Cyclotomic/Integral.html#TauCeti.KLR.CyclotomicQuiverHeckeAlgebra.finite_adjoin_range_mkAlgHom_y).
- The [graded dimension as a Laurent series](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/GradedDimension/Series.html#TauCeti.gradedDimensionSeries) is ready for the `gdim` counts of Layers 0, 2 and 4.

### Roadmap coverage

- **Layer 0 is partial.** §0.1 is done, now including `∂_(w₀)` as the symmetrizer. §0.2 is done except the graded rank. §0.3 has the grading, faithfulness, basis, matrix description, centre, and an ungraded simple coinvariant module. Still open: the idempotent `eₙ` with `NHₙ ≅ Pₙ^(⊕[n]!)`, `gdim L(n) = [n]!`, uniqueness of graded simples, and Kato's theorem.
- **Layer 1 is partial.** Done:
  - the presentation and its checks, now including `M₂(k[y₁, y₂])` for disconnected colours;
  - base change, relabelling and rescaling;
  - the grading;
  - the finite-type classification.

  Missing: the crossing and degree filtrations of §1.2, for which a [Rees deformation](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Parameters/Rees.html#TauCeti.KLR.Parameters.rees) of the parameters is ready, and the anti-involution and strand reversal of `R(ν)`.
- **Layer 2 is partial.** The crossing operators on `Pol(ν)` satisfy the relations and preserve the grading. For filtered parameters they respect the weight filtration. Crossing words with polynomial coefficients are [independent](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Polynomial/Independence.html#TauCeti.KLR.Parameters.linearIndependent_polynomialCrossingWordTerm). Their centraliser is the invariant polynomials. No action of `R(ν)`, faithfulness or basis theorem has landed.
- **Layer 3 is partial**: only the Serre decomposition for `aᵢⱼ = −1`.
- **Layers 4 and 6 are partial.** Layer 4 has only ingredients of §4.1: permutation degrees and Lusztig's form on words. Layer 6 has only the definition and structure of `R^Λ`, with none of the Kang–Kashiwara theorems.
- **Layer 5 is untouched.**

## The frontier

- **The polynomial representation of `R(ν)`**: every relation holds at the operator level, and independence and the centraliser are known. What remains is to assemble the action, prove it faithful, and deduce the basis theorem, straightening and the centre.
- **The general Serre decomposition**: extend the `m = 2` case to `m = 1 − aᵢⱼ`. This needs the divided-power idempotents `e(i^(m))`, alongside the rest of Layer 3: induction, restriction, freeness and Mackey.
- **Finiteness of cyclotomic quotients**: the dots are integral. Kang–Kashiwara finite generation of `R^Λ(ν)` itself is next, then projectivity and the functors `Eᵢ`, `Fᵢ`.
- **Graded simple nilHecke modules and Kato's theorem**: the grading shift of `L(n)`, `gdim L(n) = [n]!` and uniqueness up to shift remain, followed by the socle and head of the restriction to `NHₙ₋ₘ ⊗ NHₘ`.
- **Filtrations and symmetries of `R(ν)`**: the crossing and degree filtrations, the anti-involution `ω` and strand reversal.
