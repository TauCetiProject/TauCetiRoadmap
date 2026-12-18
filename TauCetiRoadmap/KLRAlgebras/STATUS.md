<!--tauceti-status:v1 {"roadmap":"KLRAlgebras","to_sha":"b31dc62b2a489c8c1f7904e3002eea3556927c88","ts":"2026-12-17T16:45:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Classification of graded simple NHₙ ⊗ NHₘ-modules; Kato's Gaussian-binomial graded multiplicities for general m","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Faithful polynomial action, basis theorem, injectivity onto the associated graded algebras, centre and freeness over it, graded rank","state":"partial"},{"id":"Layer 3","remaining":"Shuffle freeness and exactness of induction, the Mackey filtration, the Serre decomposition for general m","state":"partial"},{"id":"Layer 4","remaining":"The integral form _𝒜f, projective covers for R(ν), absolute irreducibility, self-duality, character injectivity","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"Cyclotomic projectivity, the EᵢFᵢ relations, the general Serre relations, highest-weight categorification, ranks","state":"partial"}],"readme_sha":"e22bb87db5f9caea2474f0aad3d651b151cb543979e46b98935040d6f84e43a1","roadmap":"KLRAlgebras","to_sha":"b31dc62b2a489c8c1f7904e3002eea3556927c88"}-->
# Status: KLRAlgebras

This file documents the status of the KLRAlgebras roadmap up until `b31dc62` (2026-12-17T16:45:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The KLR algebra's presentation, grading and symmetries are done. The nilHecke algebra is fully described except for the general Gaussian-binomial multiplicities in Kato's theorem. The cyclotomic side has finiteness and graded `Eᵢ`, `Fᵢ` and divided powers with Kang–Kashiwara's adjunction formula. Three results remain open: the basis theorem, shuffle freeness and cyclotomic projectivity. The categorification of the positive half has not begun.

### Named results

- **Kang–Kashiwara finiteness**: with finitely many colours, the cyclotomic quotient is finite over the coefficient ring for every choice of parameters and every dominant weight ([`instFinite`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Cyclotomic/Finite.html#TauCeti.KLR.CyclotomicQuiverHeckeAlgebra.instFinite)).
- **The nilHecke algebra is a matrix algebra**: over any commutative ring, the polynomial action identifies `NHₙ` with the algebra of `n! × n!` matrices over the symmetric polynomials ([`matrixAlgEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/NilHecke/Endomorphisms.html#TauCeti.NilHeckeAlgebra.matrixAlgEquiv)).
- **Classification of graded simple nilHecke modules**: over a field, every graded simple module is a shift of the coinvariant module, whose normalisation `L(n)` has graded dimension `[n]!` ([`exists_iso_shiftObj_coinvariantModule`](https://taucetiproject.org/docs/TauCeti/Algebra/NilHecke/GradedSimple.html#TauCeti.NilHeckeAlgebra.exists_iso_shiftObj_coinvariantModule)).
- **The adjunction formula for `Fᵢ` and `Eᵢ`**: for graded projective classes `x` and finite-dimensional graded modules `N`, `⟨Fᵢx, N⟩ = qᵢ^(⟨hᵢ, Λ − β⟩ − 1)⟨x, EᵢN⟩` (Kang–Kashiwara §6; [`gradedProjectiveExtEulerTarget_gradedInductionK0_single`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Cyclotomic/Content/Induction/Pairing.html#TauCeti.KLR.CyclotomicQuiverHeckeAlgebra.gradedProjectiveExtEulerTarget_gradedInductionK0_single)).
- **Graded divided-power splittings**: `Eᵢ^m` is [`[m]ᵢ!` shifted copies of `Eᵢ^(m)`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Cyclotomic/Content/DividedPower/Composite.html#TauCeti.KLR.CyclotomicQuiverHeckeAlgebra.nonempty_iso_directSumObj_gradedColorRestrictionPow). Induction with a final block of `m` strands of colour `i` is [`[m]ᵢ!` shifted copies of `Fᵢ^(m)`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Cyclotomic/Content/DividedPower/Decomposition.html#TauCeti.KLR.CyclotomicQuiverHeckeAlgebra.exists_iso_directSumObj_gradedDividedPowerInductionFunctor).

### Notable definitions and infrastructure

- **Cyclotomic functors.** `Eᵢ` is graded restriction shifted by `dᵢ(1 − ⟨hᵢ, Λ − β⟩)`, exact over every ring. Graded induction is its left adjoint ([`gradedInductionAdjunction`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Cyclotomic/Content/Induction/Basic.html#TauCeti.KLR.CyclotomicQuiverHeckeAlgebra.gradedInductionAdjunction)). The roadmap's `F_P`, induction through any idempotent of the final block, is [additive along split complexes](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Cyclotomic/Content/Induction/Idempotent.html#TauCeti.KLR.CyclotomicQuiverHeckeAlgebra.idempotentInductionProdEquiv).
- **The form by counting diagrams.** The [form](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/DiagramForm/Basic.html#TauCeti.SymmetrizableDatum.diagramForm) on `′f` is characterised by its recursion. Its rational version is [the pullback of Lusztig's form on the half algebra](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/DiagramForm/Rational.html#TauCeti.CartanDatum.rationalDiagramForm_eq_lusztigHalfPairing), as the descent to `f` needs.
- **Projectives from idempotents.** Every graded indecomposable projective of `R^Λ(ν)` comes, over a field, from an idempotent of `R(ν)`, so extension of scalars is [surjective on graded projective `K₀`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Cyclotomic/Projective.html#TauCeti.KLR.CyclotomicQuiverHeckeAlgebra.mkGradedAlgHom_gradedFiniteProjectiveModulesK0Extend_surjective).

### Roadmap coverage

**Layer 1 is done. Layer 5 is untouched.** The other layers are partial.

- **Layer 0** has Kato's theorem graded at both ends, with head and socle `L(n) ⊠ L(m)` shifted by `∓nm`. The graded composition factors are known for `m = 1`. Graded simple `NHₙ ⊗ NHₘ`-modules are now known to be finite and annihilated by the parabolic coinvariant ideal. The layer lacks the stated classification of those modules and the Gaussian-binomial multiplicities for general `m`.
- **Layer 2** has straightening for both filtrations, surjections onto both associated graded algebras, and rank `n!` over the invariant polynomial families. It lacks the faithful action, the basis theorem, injectivity of the surjections, the centre and the graded rank.
- **Layer 3** has induction, `P(𝐢) ∘ P(𝐣) ≅ P(𝐢𝐣)`, shuffle spanning, divided-power decompositions and the Serre decomposition for `m = 2`. It lacks shuffle freeness, exactness of induction, Mackey and the Serre decomposition for general `m`.
- **Layer 4** has all of §4.1 over `ℚ(q)`, graded socles and heads, finitely many graded simples up to shift, and characters of `⊛`-duals. It lacks `_𝒜f`, projective covers for `R(ν)`, absolute irreducibility, self-duality and injectivity of `ch`.
- **Layer 6** has finiteness, all the functors with their adjunction formula and divided-power splittings, spanning `K₀` classes, and the Serre relation for `Fᵢ` when `aᵢⱼ = −1`. It lacks projectivity, the `EᵢFᵢ` relations, `V_𝒜(Λ)` and ranks.

## The frontier

- **Cyclotomic projectivity**: the presentation of `R^Λ(ν + αᵢ)e(ν, i)` is exact on each content summand and degree by degree. Its cokernel has [a central monic annihilator](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Cyclotomic/Resolution/Annihilator.html#TauCeti.KLR.BlockCyclotomicModule.exists_monic_polynomialRightAction_mem_range_resolutionDifferential), and both terms are finite over polynomials in the extra dot. Projectivity over a central corner [reduces to projectivity over the ambient ring](https://taucetiproject.org/docs/TauCeti/RingTheory/Idempotents/Corner/Projective.html#IsIdempotentElem.projective_corner_iff). Projectivity itself remains; it would make `Fᵢ` exact.
- **KLR basis theorem**: the crossing operators must be assembled into a faithful polynomial action of `R(ν)`. With straightening in, that gives the basis.
- **Graded simples of `NHₙ ⊗ NHₘ` and Kato's multiplicities**: a graded simple module is annihilated by the parabolic coinvariant ideal, and the quotient by that ideal is [the endomorphism algebra of `L(n) ⊠ L(m)`](https://taucetiproject.org/docs/TauCeti/Algebra/NilHecke/Restriction/Quotient.html#TauCeti.NilHeckeAlgebra.parabolicCoinvariantQuotientEquivEnd). The classification remains unstated, as do the Gaussian-binomial multiplicities for `m > 1`.
- **Shuffle freeness and Mackey**: the shuffle expansions must be shown unique. That gives exactness of induction, then the Mackey subquotients.
- **The general Serre decomposition**: the case `m = 1 − aᵢⱼ > 2` remains. It would give every Serre relation for the `Fᵢ`.
