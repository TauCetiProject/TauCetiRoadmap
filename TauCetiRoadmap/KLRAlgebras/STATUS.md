<!--tauceti-status:v1 {"roadmap":"KLRAlgebras","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Graded Kato: Gaussian-binomial multiplicities and the socle and head as shifts of L(n−m) ⊠ L(m)","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Faithful polynomial action, basis theorem, injectivity onto the associated graded, centre and freeness over it, graded rank","state":"partial"},{"id":"Layer 3","remaining":"Shuffle freeness and exactness of induction, the Mackey filtration, the Serre decomposition for general m","state":"partial"},{"id":"Layer 4","remaining":"Descent of the form to f and its integral form, projective covers, absolute irreducibility, self-duality, character independence","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"Cyclotomic projectivity, exact Fᵢ and the EᵢFᵢ relations, highest-weight categorification, parameter-independent ranks","state":"partial"}],"readme_sha":"e22bb87db5f9caea2474f0aad3d651b151cb543979e46b98935040d6f84e43a1","roadmap":"KLRAlgebras","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: KLRAlgebras

This file documents the status of the KLRAlgebras roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The presentation, grading and symmetries of the KLR algebra are complete. The nilHecke algebra is fully described except for the graded part of Kato's theorem. The cyclotomic quotients are finite, and they now have graded `Eᵢ` functors, graded induction and spanning projective classes. The basis theorem, shuffle freeness and cyclotomic projectivity are still open, and the categorification of the positive half has not begun.

### Named results

- **Kang–Kashiwara finiteness** — With finitely many colours, the cyclotomic quotient is finite over the coefficient ring for every choice of parameters and every dominant weight ([`instFinite`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Cyclotomic/Finite.html#TauCeti.KLR.CyclotomicQuiverHeckeAlgebra.instFinite)).
- **The nilHecke algebra is a matrix algebra** — Over any commutative ring, the polynomial action identifies `NHₙ` with the algebra of `n! × n!` matrices over the symmetric polynomials ([`matrixAlgEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/NilHecke/Endomorphisms.html#TauCeti.NilHeckeAlgebra.matrixAlgEquiv)).
- **Classification of graded simple nilHecke modules** — Over a field, every graded simple is a shift of the coinvariant module, whose normalisation `L(n)` has graded dimension `[n]!` ([`exists_iso_shiftObj_coinvariantModule`](https://taucetiproject.org/docs/TauCeti/Algebra/NilHecke/GradedSimple.html#TauCeti.NilHeckeAlgebra.exists_iso_shiftObj_coinvariantModule)).
- **Graded simple KLR modules** — For homogeneous parameters, graded simple `R(ν)`-modules are [finitely generated over `k`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/GradedSimple.html#TauCeti.KLR.QuiverHeckeAlgebra.finite_of_simple_content), and over a field there are [finitely many up to shift](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/GradedSimple.html#TauCeti.KLR.QuiverHeckeAlgebra.exists_isExhaustiveGradedSimpleFamily_content).
- **Divided-power splitting of cyclotomic restriction** — For every graded `R^Λ(β + mαᵢ)`-module, restriction along `mαᵢ` is `[m]ᵢ!` shifted copies of `Eᵢ^(m)` ([`exists_iso_directSumObj_gradedDividedPowerRestriction`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Cyclotomic/Content/DividedPower.html#TauCeti.KLR.CyclotomicQuiverHeckeAlgebra.exists_iso_directSumObj_gradedDividedPowerRestriction)).

### Notable definitions and infrastructure

- **Cyclotomic functors.** `Eᵢ` is graded restriction shifted by `dᵢ(1 − ⟨hᵢ, Λ − β⟩)` ([`gradedColorRestriction_def`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Cyclotomic/Content/Functors.html#TauCeti.KLR.CyclotomicQuiverHeckeAlgebra.gradedColorRestriction_def)) and is exact over every ring. Graded cyclotomic induction is its left adjoint ([`gradedInductionAdjunction`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Cyclotomic/Content/Induction.html#TauCeti.KLR.CyclotomicQuiverHeckeAlgebra.gradedInductionAdjunction)). These are the functors whose relations Layer 6 must prove.
- **KLR induction.** `Ind_(β,ν)` is left adjoint to restriction ([`inductionAdjunction`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Content/Induction.html#TauCeti.KLR.QuiverHeckeAlgebra.inductionAdjunction)) and sends `P(𝐢) ⊠ P(𝐣)` to `P(𝐢𝐣)`. This is the product that Layer 5 will categorify.
- **Projectives from idempotents.** Over a field, every graded indecomposable projective of `R^Λ(ν)` is a shift of `R^Λ(ν)e` for an idempotent lifted from `R(ν)` ([`isExhaustiveGradedIndecomposableProjectiveFamily_contentMkGradedAlgHom`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Cyclotomic/Content/Projective.html#TauCeti.KLR.CyclotomicQuiverHeckeAlgebra.isExhaustiveGradedIndecomposableProjectiveFamily_contentMkGradedAlgHom)). This is the surjectivity step `K₀(R(ν)) → K₀(R^Λ(ν))`.

### Roadmap coverage

**Layer 1 is done. Layer 5 is untouched.** The other layers are partial.

- **Layer 0** lacks only the graded half of Kato's theorem. Simple socle and head of the restriction to `NHₙ₋ₘ ⊗ NHₘ` are proved for every `m` ([socle](https://taucetiproject.org/docs/TauCeti/Algebra/NilHecke/Restriction/Socle.html#TauCeti.NilHeckeAlgebra.isSimpleModule_socle_tensorProduct)), and the length `n + 1` for `m = 1`. The Gaussian-binomial multiplicities and the shifts `⟨±m(n − m)⟩` remain.
- **Layer 2** has straightening by degree for homogeneous and now [filtered parameters](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/DegreeFiltration/Spanning.html#TauCeti.KLR.QuiverHeckeAlgebra.degreeFiltration_eq_span_psi_mul_monomial_mul_e_of_isFiltered), and the surjection onto the associated graded algebra. It lacks the faithful action, the basis theorem, the centre and the graded rank.
- **Layer 3** has concatenation, induction with Frobenius reciprocity, shuffle spanning, the graded divided-power decomposition and the graded Serre decomposition for `m = 2`. It lacks shuffle freeness, Mackey and general `m`.
- **Layer 4** has the diagram form on words, finitely many finite-dimensional graded simples up to shift, and the inversion of characters by `⊛`. The rest of the layer remains (see the frontier).
- **Layer 6** has finiteness, graded `Eᵢ` and `Eᵢ^(m)`, graded induction and spanning `K₀` classes. It lacks projectivity, the `EᵢFᵢ` relations, `V_𝒜(Λ)` and ranks.

## The frontier

- **Cyclotomic projectivity** — The exact sequence [`K₁ → K₀ → R^Λₙ₊₁ → 0`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Cyclotomic/Resolution/Differential.html#TauCeti.KLR.BlockCyclotomicModule.range_resolutionDifferential) is in. What remains is to complete Kang–Kashiwara's argument that `R^Λ(ν + αᵢ)e(ν, i)` is projective over `R^Λ(ν)`. This would make `Fᵢ` exact and open the `EᵢFᵢ` relations. The grading over a graded coefficient ring needed for filtered parameters is in place.
- **KLR basis theorem** — The crossing operators must be assembled into a faithful polynomial action, which would prove the basis for every choice of reduced words. This also gives injectivity onto the associated graded algebra.
- **Shuffle freeness and Mackey** — The shuffle expansions must be shown to be unique, giving freeness of `R(ν + ν′)e(ν, ν′)` and exactness of induction, and then the Mackey subquotients must be identified.
- **Kato's theorem, graded** — The composition factors of the restriction must be shown to have Gaussian-binomial multiplicities, and the socle and head identified as `L(n − m) ⊠ L(m)⟨±m(n − m)⟩`. This is needed for the `εᵢ` operators of Layer 4.
- **Simple modules of `R(ν)`** — Layer 4 still lacks projective covers for `R(ν)`, absolute irreducibility, self-duality of simples, independence of characters and the descent of the form to `f`. Graded projective-cover machinery exists for finite-dimensional, nonnegatively graded algebras.
