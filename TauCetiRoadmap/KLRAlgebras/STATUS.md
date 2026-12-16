<!--tauceti-status:v1 {"roadmap":"KLRAlgebras","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e","ts":"2026-12-16T01:44:11Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Graded Kato: Gaussian-binomial multiplicities and the socle and head as L(n−m) ⊠ L(m) at the shifts ⟨±m(n−m)⟩","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Faithful polynomial action, basis theorem, injectivity onto the associated graded algebras, centre and freeness over it, graded rank","state":"partial"},{"id":"Layer 3","remaining":"Shuffle freeness and exactness of induction, the Mackey filtration, the Serre decomposition for general m","state":"partial"},{"id":"Layer 4","remaining":"Descent of the form to f and its integral form, projective covers for R(ν), absolute irreducibility, self-duality, character injectivity","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"Cyclotomic projectivity (Theorem 4.15 is in), exact Fᵢ and the EᵢFᵢ relations, highest-weight categorification, parameter-independent ranks","state":"partial"}],"readme_sha":"e22bb87db5f9caea2474f0aad3d651b151cb543979e46b98935040d6f84e43a1","roadmap":"KLRAlgebras","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e"}-->
# Status: KLRAlgebras

This file documents the status of the KLRAlgebras roadmap up until `ec0b239` (2026-12-16T01:44:11Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The KLR algebra's presentation, grading and symmetries are complete. The nilHecke algebra is fully described except for the graded half of Kato's theorem. On the cyclotomic side there are finiteness, graded `Eᵢ`, `Fᵢ` and their divided powers with Kang–Kashiwara's adjunction formula, and the resolution through their Theorem 4.15. Three results remain open: the basis theorem, shuffle freeness and cyclotomic projectivity. The categorification of the positive half has not begun.

### Named results

- **Kang–Kashiwara finiteness**: with finitely many colours, the cyclotomic quotient is finite over the coefficient ring for every choice of parameters and every dominant weight ([`instFinite`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Cyclotomic/Finite.html#TauCeti.KLR.CyclotomicQuiverHeckeAlgebra.instFinite)).
- **The nilHecke algebra is a matrix algebra**: over any commutative ring, the polynomial action identifies `NHₙ` with the algebra of `n! × n!` matrices over the symmetric polynomials ([`matrixAlgEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/NilHecke/Endomorphisms.html#TauCeti.NilHeckeAlgebra.matrixAlgEquiv)).
- **Classification of graded simple nilHecke modules**: over a field, every graded simple is a shift of the coinvariant module, whose normalisation `L(n)` has graded dimension `[n]!` ([`exists_iso_shiftObj_coinvariantModule`](https://taucetiproject.org/docs/TauCeti/Algebra/NilHecke/GradedSimple.html#TauCeti.NilHeckeAlgebra.exists_iso_shiftObj_coinvariantModule)).
- **The adjunction formula for `Fᵢ` and `Eᵢ`**: for graded projective classes `x` and finite-dimensional graded modules `N`, `⟨Fᵢx, N⟩ = qᵢ^(⟨hᵢ, Λ − β⟩ − 1)⟨x, EᵢN⟩` (Kang–Kashiwara §6; [`gradedProjectiveExtEulerTarget_gradedInductionK0_single`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Cyclotomic/Content/Induction/Pairing.html#TauCeti.KLR.CyclotomicQuiverHeckeAlgebra.gradedProjectiveExtEulerTarget_gradedInductionK0_single)).
- **Graded divided-power splittings**: restriction along `mαᵢ` is `[m]ᵢ!` shifted copies of `Eᵢ^(m)` ([`exists_iso_directSumObj_gradedDividedPowerRestriction`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Cyclotomic/Content/DividedPower.html#TauCeti.KLR.CyclotomicQuiverHeckeAlgebra.exists_iso_directSumObj_gradedDividedPowerRestriction)), and induction with a final block of `m` strands of colour `i` is `[m]ᵢ!` shifted copies of `Fᵢ^(m)` ([`exists_iso_directSumObj_gradedDividedPowerInductionFunctor`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Cyclotomic/Content/DividedPower/Decomposition.html#TauCeti.KLR.CyclotomicQuiverHeckeAlgebra.exists_iso_directSumObj_gradedDividedPowerInductionFunctor)).

### Notable definitions and infrastructure

- **Cyclotomic functors.** `Eᵢ` is graded restriction shifted by `dᵢ(1 − ⟨hᵢ, Λ − β⟩)` and is exact over every ring. Graded induction is its left adjoint ([`gradedInductionAdjunction`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Cyclotomic/Content/Induction.html#TauCeti.KLR.CyclotomicQuiverHeckeAlgebra.gradedInductionAdjunction)), and `Fᵢ^(m)` is left adjoint to `Eᵢ^(m)`.
- **The form by counting diagrams.** The [form](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/DiagramForm.html#TauCeti.SymmetrizableDatum.diagramForm) on `′f` is symmetric and characterised by its recursion. On words it agrees with Lusztig's form, and multiplication is adjoint to the twisted coproduct.
- **Projectives from idempotents.** Over a field, every graded indecomposable projective of `R^Λ(ν)` is a shift of `R^Λ(ν)e` for an idempotent lifted from `R(ν)`. Extension of scalars is therefore [surjective on graded projective `K₀`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Cyclotomic/Projective.html#TauCeti.KLR.CyclotomicQuiverHeckeAlgebra.mkGradedAlgHom_gradedFiniteProjectiveModulesK0Extend_surjective).

### Roadmap coverage

**Layer 1 is done. Layer 5 is untouched.** The other layers are partial.

- **Layer 0** lacks only the graded half of Kato's theorem. The socle and head of the restriction to `NHₙ₋ₘ ⊗ NHₘ` are simple, and the head is identified, ungraded, as [`L(n − m) ⊠ L(m)`](https://taucetiproject.org/docs/TauCeti/Algebra/NilHecke/Restriction/OuterTensor.html#TauCeti.NilHeckeAlgebra.quotientJacobsonEquivTensorProduct). The Gaussian-binomial multiplicities and the shifts `⟨±m(n − m)⟩` remain.
- **Layer 2** has straightening for the crossing filtration (also within each `R(ν)`) and the degree filtration, and surjections onto both associated graded algebras. It lacks the faithful action, the basis theorem, injectivity of those surjections, the centre and the graded rank.
- **Layer 3** has induction with Frobenius reciprocity, `P(𝐢) ∘ P(𝐣) ≅ P(𝐢𝐣)`, shuffle spanning, the graded divided-power decomposition and the Serre decomposition for `m = 2`. It lacks shuffle freeness, exactness of induction, Mackey and the Serre decomposition for general `m`.
- **Layer 4** has the whole first item of §4.1, including adjointness and uniqueness. It also has graded socles and heads, finitely many graded simples up to shift, and characters of `⊛`-duals. It lacks the descent of the form to `f` and `_𝒜f`, and projective covers for `R(ν)`. It also lacks absolute irreducibility, self-duality and the injectivity of `ch`.
- **Layer 6** has finiteness, all the functors with their adjunction formula, spanning `K₀` classes and the resolution through Theorem 4.15. It lacks projectivity, the `EᵢFᵢ` relations, `V_𝒜(Λ)` and ranks.

## The frontier

- **Cyclotomic projectivity**: the exact sequence [`K₁ → K₀ → R^Λₙ₊₁ → 0`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Cyclotomic/Resolution/Differential.html#TauCeti.KLR.BlockCyclotomicModule.range_resolutionDifferential) and [Theorem 4.15](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Cyclotomic/Resolution/Composite.html#TauCeti.KLR.BlockCyclotomicModule.resolutionIntertwinerMap_resolutionDifferential_mk) are both in. What remains is to conclude that `R^Λ(ν + αᵢ)e(ν, i)` is projective, over the graded universal base and then for every `k` by base change. That would make `Fᵢ` exact and open the `EᵢFᵢ` relations.
- **KLR basis theorem**: the crossing operators must be assembled into a faithful polynomial action of `R(ν)`. That gives the basis for every choice of reduced words. With the straightening already in, it gives both associated-graded isomorphisms.
- **Shuffle freeness and Mackey**: the shuffle expansions must be shown to be unique, giving freeness of `R(ν + ν′)e(ν, ν′)` and exactness of induction. Then the Mackey subquotients must be identified.
- **Kato's theorem, graded**: Gaussian-binomial multiplicities, and the socle and head at the shifts `⟨±m(n − m)⟩`.
- **Simple modules of `R(ν)`**: with graded socles and heads in place, absolute irreducibility, self-duality, injectivity of characters and projective covers remain, as does the descent of the form to `f`.
