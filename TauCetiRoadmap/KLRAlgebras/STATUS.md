<!--tauceti-status:v1 {"roadmap":"KLRAlgebras","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"∂_(w₀) as the symmetrizer, graded rank of Polₙ, NHₙ ≅ Pₙ^(⊕[n]!), gdim L(n) and uniqueness of graded simples, Kato's theorem","state":"partial"},{"id":"Layer 1","remaining":"grading for homogeneous parameters, the two filtrations, anti-involution and strand reversal of R(ν), multiply laced rescaling","state":"partial"},{"id":"Layer 2","remaining":"the action of R(ν) on Pol(ν), faithfulness, basis theorem, straightening, associated graded, centre and rank","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"the diagram-counting form and its properties, the comparison with QEA's form, simple modules and characters","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"finite generation and projectivity of R^Λ(ν), the functors Eᵢ and Fᵢ, and V(Λ) ≅ K₀(R^Λ)","state":"partial"}],"readme_sha":"e22bb87db5f9caea2474f0aad3d651b151cb543979e46b98935040d6f84e43a1","roadmap":"KLRAlgebras","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: KLRAlgebras

This file documents the status of the KLRAlgebras roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done up to its finer module theory: the nilHecke algebra is a matrix algebra over symmetric polynomials, but graded simples and Kato's theorem remain. The KLR algebra is defined, without its grading, polynomial representation or basis theorem. Cyclotomic quotients are defined but not studied. Layers 3 and 5 are untouched.

### Named results

- **The nilHecke algebra is a matrix algebra** — over every commutative ring, the polynomial representation identifies `NHₙ` with [`End_(Λₙ)(Polₙ)`](https://taucetiproject.org/docs/TauCeti/Algebra/NilHecke/Endomorphisms.html#TauCeti.NilHeckeAlgebra.polynomialRepresentationAlgEquiv), hence with [`n! × n!` matrices over `Λₙ`](https://taucetiproject.org/docs/TauCeti/Algebra/NilHecke/Endomorphisms.html#TauCeti.NilHeckeAlgebra.matrixAlgEquiv), via the [basis `{x^a ∂_w}`](https://taucetiproject.org/docs/TauCeti/Algebra/NilHecke/Basis.html#TauCeti.NilHeckeAlgebra.basis).
- **The centre of the nilHecke algebra** — it [consists exactly of the symmetric polynomials in the dots](https://taucetiproject.org/docs/TauCeti/Algebra/NilHecke/Endomorphisms.html#TauCeti.NilHeckeAlgebra.center_eq_map_symmetricSubalgebra), and `NHₙ` has [rank `(n!)²`](https://taucetiproject.org/docs/TauCeti/Algebra/NilHecke/Endomorphisms.html#TauCeti.NilHeckeAlgebra.finrank_symmetricSubalgebra) over them.
- **Polynomials are free of rank n! over symmetric polynomials** — with the [Artin monomial basis](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/ArtinBasis.html#TauCeti.artinMonomialBasis) and the [Schubert basis](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Demazure/Schubert.html#TauCeti.schubertBasis), over every commutative ring. The pairing `(f, g) ↦ ∂_(w₀)(fg)` is [perfect](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Demazure/Pairing.html#TauCeti.isPerfPair_longestDemazure).
- **The coinvariant module is simple** — over a field, the nilHecke algebra acts on `Polₙ/Λₙ⁺Polₙ`, of [dimension n!](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Coinvariant.html#TauCeti.PolynomialCoinvariant.finrank_eq_factorial), through all its endomorphisms, so the module [is simple](https://taucetiproject.org/docs/TauCeti/Algebra/NilHecke/Coinvariant.html#TauCeti.NilHeckeAlgebra.instIsSimpleModulePolynomialCoinvariant). This is the ungraded half of `L(n)`.
- **Rescaling classes of simply laced parameters** — two homogeneous families are related by rescaling [exactly when their leading ratios define the same class](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Parameters/Holonomy.html#TauCeti.KLR.Parameters.exists_rescale_eq_iff_ratioClass_eq) in `H¹` of the Dynkin diagram. So all choices [agree in simply laced finite type](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Parameters/Holonomy.html#TauCeti.KLR.Parameters.exists_rescale_eq_of_isFiniteType), through the [rescaling isomorphism](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Rescale.html#TauCeti.KLR.QuiverHeckeAlgebra.rescaleAlgEquiv) of algebras.

### Notable definitions and infrastructure

- The [quiver Hecke algebra](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Presentation.html#TauCeti.KLR.QuiverHeckeAlgebra) is presented by idempotents, dots and crossings on all length-`n` sequences of a finite colour set: the roadmap's `Rₙ`. It has [base change](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/BaseChange.html#TauCeti.KLR.QuiverHeckeAlgebra.baseChangeAlgEquiv) and colour relabelling, and with one colour it is [the nilHecke algebra with negated crossings](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/SingleColour.html#TauCeti.KLR.QuiverHeckeAlgebra.nilHeckeEquiv).
- The [cyclotomic quotient](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Cyclotomic/Basic.html#TauCeti.KLR.CyclotomicQuiverHeckeAlgebra) `R^Λₙ` has base change, rescaling and relabelling, and one-strand and one-colour descriptions. Alongside it is the [cyclotomic nilHecke algebra](https://taucetiproject.org/docs/TauCeti/Algebra/NilHecke/Cyclotomic.html#TauCeti.CyclotomicNilHeckeAlgebra), which is [nonzero for `n ≤ ℓ`](https://taucetiproject.org/docs/TauCeti/Algebra/NilHecke/Coinvariant.html#TauCeti.CyclotomicNilHeckeAlgebra.nontrivial_of_le).
- The [graded dimension as a Laurent series](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/GradedDimension/Series.html#TauCeti.gradedDimensionSeries) is additive on short exact sequences and multiplicative on tensor products, ready for every `gdim` count in Layers 0, 2 and 4.

### Roadmap coverage

- **Layer 0 is partial.**
  - §0.2 is done except the graded rank `q^(n(n−1)/2)[n]!`.
  - Most of §0.3 is done: grading, faithfulness, basis, `End` and matrix descriptions, and the centre.
  - Still open:
    - the identity `∂_(w₀)` = symmetrizer, beyond `n = 3`;
    - the idempotent `eₙ` and `NHₙ ≅ Pₙ^(⊕[n]!)`, of which only the [operator-level idempotent](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Demazure/Staircase.html#TauCeti.isIdempotentElem_mulLeft_staircase_demazurePerm_revPerm) exists;
    - `gdim L(n) = [n]!` and the uniqueness of graded simples;
    - Kato's theorem and the `m = 1` uniserial case.
- **Layer 1 is partial.**
  - Done: the presentation, the one-colour check, base change, relabelling, rescaling, filtered parameters, and the simply laced classification.
  - Missing: the grading of `R(ν)`, its two filtrations, its anti-involution and strand reversal (these exist only for `NHₙ`), and the multiply laced rescaling statements.
- **Layer 2 is partial.**
  - The crossing operators satisfy the dot–crossing, commutation and quadratic relations.
  - They are homogeneous for a [grading of `Pol(ν)`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Polynomial/Grading.html#TauCeti.KLR.polynomialGradeDecomposition), and along reduced words they are linearly independent.
  - The [skew nilCoxeter algebra](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/NilCoxeter/Skew.html#CoxeterSystem.skewNilCoxeterAlgebra) for the associated graded exists.
  - No action of `R(ν)` on `Pol(ν)`, faithfulness or basis theorem is established here.
- **Layer 4 is partial**, with only ingredients of §4.1: coloured [permutation degrees](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/CrossingDegree.html#TauCeti.SymmetrizableDatum.permutationDegree) as inversion sums, and [Lusztig's form on words](https://taucetiproject.org/docs/TauCeti/QuantumGroups/HalfAlgebra/WordPairing.html#TauCeti.freePairing_T_prod_ofFn_prod_ofFn) as a permutation sum. The diagram-counting form itself is not defined.
- **Layer 6 is partial.** `R^Λ` is defined; none of its theorems has landed.
- **Layers 3 and 5 are untouched.**

## The frontier

- **The polynomial representation of `R(ν)`** — every relation holds at the operator level. What remains is to assemble the action, prove it faithful, and turn the independence of crossing words into the basis theorem.
- **Graded simple nilHecke modules** — simplicity and dimension n! of the coinvariants are proved. The grading shift, `gdim L(n) = [n]!` and uniqueness up to shift remain; the last is graded Nakayama over the now-known centre `Λₙ`.
- **Kato's theorem** — the [concatenation](https://taucetiproject.org/docs/TauCeti/Algebra/NilHecke/Concatenation.html#TauCeti.NilHeckeAlgebra.concat) `NHₙ₋ₘ ⊗ NHₘ → NHₙ` and the perfect pairing are in place. The composition factors, socle and head remain, after the previous item.
- **The grading of `R(ν)`** — crossing degrees and the graded `Pol(ν)` exist. What remains is the `GradedAlgebra` structure for homogeneous parameters and the filtrations of §1.2.
- **Finiteness of cyclotomic quotients** — `R^Λₙ` is defined. Kang–Kashiwara finite generation is next; projectivity and the functors `Eᵢ`, `Fᵢ` also need Layer 3's divided-power idempotents.
