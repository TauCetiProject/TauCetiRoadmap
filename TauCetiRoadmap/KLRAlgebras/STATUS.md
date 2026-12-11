<!--tauceti-status:v1 {"roadmap":"KLRAlgebras","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1","ts":"2026-12-10T22:04:01Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"graded rank of Polₙ, graded NHₙ ≅ Pₙ^(⊕[n]!), the normalised L(n) with gdim L(n) = [n]!, and Kato's theorem beyond m = 1 uniseriality","state":"partial"},{"id":"Layer 1","remaining":"the surjection onto the associated graded of the degree filtration for filtered parameters","state":"partial"},{"id":"Layer 2","remaining":"the action of R(ν) on Pol(ν), faithfulness, basis theorem, straightening, associated graded, freeness over the centre and graded rank","state":"partial"},{"id":"Layer 3","remaining":"induction and restriction functors, Frobenius reciprocity, freeness, Mackey, and the Serre decomposition beyond m = 2","state":"partial"},{"id":"Layer 4","remaining":"descent of the diagram form to f and _𝒜f, its identification with gdim, simple modules and characters","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"projectivity of R^Λ(ν), the functors Eᵢ and Fᵢ and their relations, and V(Λ) ≅ K₀(R^Λ)","state":"partial"}],"readme_sha":"e22bb87db5f9caea2474f0aad3d651b151cb543979e46b98935040d6f84e43a1","roadmap":"KLRAlgebras","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1"}-->
# Status: KLRAlgebras

This file documents the status of the KLRAlgebras roadmap up until `fd6b18a` (2026-12-10T22:04:01Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The nilHecke algebra is described as a matrix algebra and its graded simple modules are classified. The KLR algebra is defined, graded, Noetherian, equipped with its symmetries, and independent of the parameters in finite type. It still has no polynomial representation or basis theorem. Cyclotomic quotients are now known to be finite, but none of the later Kang–Kashiwara theorems has landed. Induction and the form have only first results, and Layer 5 is untouched.

### Named results

- **The nilHecke algebra is a matrix algebra over its centre**: over every commutative ring, `NHₙ` is [`End_(Λₙ)(Polₙ)`](https://taucetiproject.org/docs/TauCeti/Algebra/NilHecke/Endomorphisms.html#TauCeti.NilHeckeAlgebra.polynomialRepresentationAlgEquiv), hence [`n! × n!` matrices over `Λₙ`](https://taucetiproject.org/docs/TauCeti/Algebra/NilHecke/Endomorphisms.html#TauCeti.NilHeckeAlgebra.matrixAlgEquiv), with [centre exactly the symmetric polynomials](https://taucetiproject.org/docs/TauCeti/Algebra/NilHecke/Endomorphisms.html#TauCeti.NilHeckeAlgebra.center_eq_map_symmetricSubalgebra).
- **Classification of graded simple nilHecke modules**: over a field, every graded simple `NHₙ`-module is [a shift of the graded coinvariant module](https://taucetiproject.org/docs/TauCeti/Algebra/NilHecke/GradedSimple.html#TauCeti.NilHeckeAlgebra.exists_iso_shiftObj_coinvariantModule) `Polₙ/Λₙ⁺Polₙ`. The shift that gives `gdim L(n) = [n]!` has not been fixed.
- **Parameter independence in finite type**: in every finite type, multiply laced included, all homogeneous parameters give [isomorphic KLR algebras](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Holonomy.html#TauCeti.KLR.QuiverHeckeAlgebra.nonempty_algEquiv_of_isFiniteType) and isomorphic cyclotomic quotients over every commutative ring.
- **Kang–Kashiwara finiteness**: every cyclotomic quiver Hecke algebra on finitely many colours is [a finite module over its coefficient ring](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Cyclotomic/Finite.html#TauCeti.KLR.CyclotomicQuiverHeckeAlgebra.instFinite), for all parameters and every dominant weight. In one colour the quotient is moreover [free, with a Grassmannian basis](https://taucetiproject.org/docs/TauCeti/Algebra/NilHecke/Cyclotomic/Grassmannian.html#TauCeti.CyclotomicNilHeckeAlgebra.grassmannianBasis).
- **The diagram-counting form is Lusztig's form**: on words, the [form by counting diagrams](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/DiagramForm.html#TauCeti.SymmetrizableDatum.diagramForm) is [Lusztig's normalized form times the strand norms](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/DiagramForm.html#TauCeti.SymmetrizableDatum.diagramForm_prod_ofFn_prod_ofFn_eq_freePairing) `(1 − q^(2dᵢ))⁻¹`. It is [characterised uniquely](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/DiagramForm.html#TauCeti.SymmetrizableDatum.eq_diagramForm_iff) by its skew-derivative recursion.

### Notable definitions and infrastructure

- The [quiver Hecke algebra](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Presentation.html#TauCeti.KLR.QuiverHeckeAlgebra) [splits by content](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Content.html#TauCeti.KLR.QuiverHeckeAlgebra.contentAlgEquiv) into the roadmap's `R(ν)`. It is [graded](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Grading.html#TauCeti.KLR.QuiverHeckeAlgebra.instGradedAlgebra) and carries the [anti-involution `ω`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Symmetries.html#TauCeti.KLR.QuiverHeckeAlgebra.reverseOpEquiv), which is what turns right-module statements of Layer 3 into left-module ones.
- [Concatenation](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Concatenation.html#TauCeti.KLR.QuiverHeckeAlgebra.concat) of quiver Hecke algebras, with a [cyclotomic version](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Cyclotomic/Concatenation.html#TauCeti.KLR.CyclotomicQuiverHeckeAlgebra.concat), is the embedding `ι` on which induction, restriction and the cyclotomic functors `Fᵢ` are to be built.
- The [divided-power idempotent](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/DividedPower.html#TauCeti.KLR.QuiverHeckeAlgebra.dividedPowerIdempotent) `e(i^(m))` in `R(mαᵢ)`, the image of the nilHecke `eₘ`, has its explicit formula, and the projective of `iᵐ` is `m!` copies of that of `i^(m)`. These idempotents enter the general Serre decomposition.

### Roadmap coverage

- **Layer 0 is partial.** §0.1 is done, and so is §0.2 except the graded rank. §0.3 has the grading, basis, matrix description, centre, idempotent `eₙ`, the ungraded `NHₙ ≅ (NHₙeₙ)^(⊕n!)`, the normalised projective `Pₙ ≅ Polₙ⟨−n(n−1)/2⟩` and the graded simples up to shift. Open: the graded `NHₙ ≅ Pₙ^(⊕[n]!)`, the normalised `L(n)` and Kato's theorem. Of Kato's theorem only the uniseriality of the `m = 1` restriction has landed.
- **Layer 1 is partial**: everything except the surjection onto the associated graded of the degree filtration.
- **Layer 2 is partial**: the crossing operators and their relations, independence and centraliser are in place, and `R(ν)` is Noetherian. Still missing: the action on `Pol(ν)`, faithfulness, the basis theorem, straightening, the associated graded, and freeness over the centre.
- **Layer 3 is partial**: the concatenation map, the divided-power idempotents and the [`m = 2` Serre decomposition](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Serre.html#TauCeti.KLR.QuiverHeckeAlgebra.serreEquiv). Not yet: the functors, Frobenius reciprocity, freeness, Mackey, or `m > 2`.
- **Layer 4 is partial**: §4.1's form on `′f` with its comparison and uniqueness. Nothing from §4.2 on has landed.
- **Layer 6 is partial**: structure, grading, vanishing and finiteness of `R^Λ`. Not yet: projectivity, the functors and the module structure.
- **Layer 5 is untouched.**

## The frontier

- **The polynomial representation of `R(ν)`**: every relation holds at the operator level. What remains is to assemble the action, prove it faithful, and deduce the basis theorem, straightening and the centre. Most of Layers 2–4 waits on this.
- **Projectivity of cyclotomic quotients**: with finiteness done, Kang–Kashiwara Thm. 4.5 is next: `R^Λ(ν + αᵢ)e(ν, i)` is projective over `R^Λ(ν)`. After it come the functors `Eᵢ`, `Fᵢ` and their commutation relations.
- **Induction and restriction**: build `Ind` and `Res` on the concatenation map, with Frobenius reciprocity. Freeness and Mackey need the basis theorem.
- **The general Serre decomposition**: extend `m = 2` to `m = 1 − aᵢⱼ`, now that the divided-power idempotents are available.
- **Graded nilHecke modules and Kato's theorem**: the graded `NHₙ ≅ Pₙ^(⊕[n]!)`, the shift that gives `gdim L(n) = [n]!`, and the socle and head of `L(n)` restricted to `NHₙ₋ₘ ⊗ NHₘ` for general `m`.
