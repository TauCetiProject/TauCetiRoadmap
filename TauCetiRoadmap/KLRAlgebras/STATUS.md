<!--tauceti-status:v1 {"roadmap":"KLRAlgebras","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"graded rank of Polₙ, NHₙ ≅ Pₙ^(⊕[n]!), the normalised L(n) with gdim L(n) = [n]!, and Kato's theorem","state":"partial"},{"id":"Layer 1","remaining":"the crossing filtration and associated-graded surjection, the anti-involution ω and strand reversal","state":"partial"},{"id":"Layer 2","remaining":"the action of R(ν) on Pol(ν), faithfulness, basis theorem, straightening, associated graded, centre and rank","state":"partial"},{"id":"Layer 3","remaining":"induction and restriction, freeness, Mackey, divided-power idempotents, and the Serre decomposition beyond aᵢⱼ = −1","state":"partial"},{"id":"Layer 4","remaining":"descent of the diagram form to f and _𝒜f, its identification with gdim, simple modules and characters","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"finite generation and projectivity of R^Λ(ν), the functors Eᵢ and Fᵢ, and V(Λ) ≅ K₀(R^Λ)","state":"partial"}],"readme_sha":"e22bb87db5f9caea2474f0aad3d651b151cb543979e46b98935040d6f84e43a1","roadmap":"KLRAlgebras","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: KLRAlgebras

This file documents the status of the KLRAlgebras roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The nilHecke algebra is described as a matrix algebra, and its graded simple modules are classified. The KLR algebra is defined and graded, and it is independent of the parameters in finite type, but it has no polynomial representation or basis theorem yet. Layers 3, 4 and 6 have only first results: the smallest Serre decomposition, the form by counting diagrams, and structural facts about cyclotomic quotients. Layer 5 is untouched.

### Named results

- **The nilHecke algebra is a matrix algebra over its centre** — over every commutative ring, `NHₙ` is [`End_(Λₙ)(Polₙ)`](https://taucetiproject.org/docs/TauCeti/Algebra/NilHecke/Endomorphisms.html#TauCeti.NilHeckeAlgebra.polynomialRepresentationAlgEquiv), hence [`n! × n!` matrices over `Λₙ`](https://taucetiproject.org/docs/TauCeti/Algebra/NilHecke/Endomorphisms.html#TauCeti.NilHeckeAlgebra.matrixAlgEquiv), with [centre exactly the symmetric polynomials](https://taucetiproject.org/docs/TauCeti/Algebra/NilHecke/Endomorphisms.html#TauCeti.NilHeckeAlgebra.center_eq_map_symmetricSubalgebra). The input is the [Artin basis](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/ArtinBasis.html#TauCeti.artinMonomialBasis) of `Polₙ` over `Λₙ`.
- **Classification of graded simple nilHecke modules** — over a field, every graded simple `NHₙ`-module is [a shift of the graded coinvariant module](https://taucetiproject.org/docs/TauCeti/Algebra/NilHecke/GradedSimple.html#TauCeti.NilHeckeAlgebra.exists_iso_shiftObj_coinvariantModule) `Polₙ/Λₙ⁺Polₙ`, which is simple. The shift that makes `gdim L(n) = [n]!` has not been fixed.
- **Parameter independence in finite type** — in every finite type, multiply laced included, all homogeneous parameters give [isomorphic KLR algebras](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Holonomy.html#TauCeti.KLR.QuiverHeckeAlgebra.nonempty_algEquiv_of_isFiniteType) and isomorphic cyclotomic quotients over every commutative ring. For simply laced data, the isomorphism class is governed by [a class in `H¹` of the Dynkin diagram](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Parameters/Holonomy.html#TauCeti.KLR.Parameters.exists_rescale_eq_iff_ratioClass_eq).
- **The diagram-counting form is Lusztig's form** — on words, the [form by counting diagrams](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/DiagramForm.html#TauCeti.SymmetrizableDatum.diagramForm) is [Lusztig's normalized form times the strand norms](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/DiagramForm.html#TauCeti.SymmetrizableDatum.diagramForm_prod_ofFn_prod_ofFn_eq_freePairing) `(1 − q^(2dᵢ))⁻¹`. It is [characterised uniquely](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/DiagramForm.html#TauCeti.SymmetrizableDatum.eq_diagramForm_iff) by its skew-derivative recursion.
- **The Serre decomposition for `aᵢⱼ = −1`** — for any `aⱼᵢ`, the projective module of `e(iji)` is [the direct sum](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Serre.html#TauCeti.KLR.QuiverHeckeAlgebra.serreEquiv) of those of `e(j i⁽²⁾)` and `e(i⁽²⁾ j)`. This is the case `m = 2` only.

### Notable definitions and infrastructure

- The [quiver Hecke algebra](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Presentation.html#TauCeti.KLR.QuiverHeckeAlgebra) [splits by content](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Content.html#TauCeti.KLR.QuiverHeckeAlgebra.contentAlgEquiv) into the roadmap's `R(ν)`. The blocks commute with base change and inherit the [grading](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Grading.html#TauCeti.KLR.QuiverHeckeAlgebra.instGradedAlgebra), and the algebra also carries the [degree filtration](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/DegreeFiltration.html#TauCeti.KLR.QuiverHeckeAlgebra.degreeFiltration).
- The [cyclotomic quotient](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Cyclotomic/Basic.html#TauCeti.KLR.CyclotomicQuiverHeckeAlgebra) is graded and splits by content. `R^Λ(β + mα_c)` [vanishes for large `m`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Cyclotomic/Vanishing.html#TauCeti.KLR.CyclotomicQuiverHeckeAlgebra.exists_forall_subsingleton_corner), and each dot satisfies a monic relation that does not depend on the number of strands. These are the inputs to Kang–Kashiwara finiteness.
- The nilHecke [divided-power idempotent](https://taucetiproject.org/docs/TauCeti/Algebra/NilHecke/Idempotent.html#TauCeti.NilHeckeAlgebra.dividedPowerIdempotent) `eₙ`, with `NHₙeₙ ≅ Polₙ` and corner `Λₙ`. It is the starting point for the projective `Pₙ`.

### Roadmap coverage

- **Layer 0 is partial.** §0.1 is done, and §0.2 is done except the graded rank. In §0.3 the following are done:
  - the grading, faithfulness, basis, matrix description and centre;
  - the idempotent `eₙ`;
  - the classification of graded simples up to shift.

  Open: `NHₙ ≅ Pₙ^(⊕[n]!)`, the normalised `L(n)` with `gdim L(n) = [n]!`, and Kato's theorem. Its inputs, Poincaré duality and the simple socle and head of the coinvariant algebra, are in place.
- **Layer 1 is partial.** Done: the presentation, base change, relabelling, rescaling (including Brundan's primed parameters), the grading, the degree filtration and the finite-type classification. Missing: the crossing filtration, the surjection onto the associated graded, the anti-involution `ω` and strand reversal.
- **Layer 2 is partial.** The crossing operators satisfy the relations, are independent and have known centraliser; invariant polynomials are central. The action of `R(ν)`, faithfulness and the basis theorem have not landed.
- **Layer 3 is partial**: only the `m = 2` Serre decomposition.
- **Layer 4 is partial**: §4.1's form on `′f` with its comparison and uniqueness. Its descent to `f` and `_𝒜f`, and everything from §4.2 on, have not landed.
- **Layer 6 is partial**: structure, grading and vanishing for `R^Λ`, but none of the Kang–Kashiwara theorems.
- **Layer 5 is untouched.**

## The frontier

- **The polynomial representation of `R(ν)`**: every relation holds at the operator level. What remains is to assemble the action, prove it faithful, and deduce the basis theorem and the centre.
- **Finiteness of cyclotomic quotients**: the dots satisfy uniform monic relations and large contents vanish. What remains is Kang–Kashiwara finite generation of `R^Λ(ν)` over `k`, then projectivity and the functors `Eᵢ`, `Fᵢ`.
- **Graded nilHecke modules and Kato's theorem**: the decomposition `NHₙ ≅ Pₙ^(⊕[n]!)` and the shift with `gdim L(n) = [n]!` remain. After them come the socle and head of the restriction of `L(n)` to `NHₙ₋ₘ ⊗ NHₘ`.
- **The general Serre decomposition**: extend `m = 2` to `m = 1 − aᵢⱼ`. This needs the divided-power idempotents `e(i^(m))` in `R(ν)`, alongside induction, restriction and Mackey.
- **Symmetries of `R(ν)`**: the anti-involution `ω`, strand reversal, and the crossing filtration with its associated graded.
