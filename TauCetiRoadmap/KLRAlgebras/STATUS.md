<!--tauceti-status:v1 {"roadmap":"KLRAlgebras","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Kato's Gaussian-binomial graded multiplicities for general m","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Injectivity onto both associated graded algebras, centre equal to Z(ν), freeness of rank (n!)² over it, graded rank","state":"partial"},{"id":"Layer 3","remaining":"Shuffle freeness and exactness of induction, the Mackey filtration, the Serre decomposition for 1 − aᵢⱼ \u003e 2","state":"partial"},{"id":"Layer 4","remaining":"The integral form _𝒜f, projective covers for R(ν), absolute irreducibility, self-duality, character injectivity","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"Cyclotomic projectivity, the EᵢFᵢ relations, the general Serre relations, highest-weight categorification, ranks","state":"partial"}],"readme_sha":"e22bb87db5f9caea2474f0aad3d651b151cb543979e46b98935040d6f84e43a1","roadmap":"KLRAlgebras","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: KLRAlgebras

This file documents the status of the KLRAlgebras roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The KLR algebra's presentation, grading and basis theorem are done. The nilHecke algebra is fully described except for Kato's Gaussian-binomial multiplicities for general `m`. The cyclotomic side has finiteness and graded `Eᵢ`, `Fᵢ` with divided powers and adjunction formulas, but not projectivity. Shuffle freeness and Mackey are open, and the categorification of the positive half has not begun.

### Named results

- **The KLR basis theorem**: for any choice of reduced expressions, the normal forms `ψ_ŵ y^a e(𝐢)` are [a basis of the quiver Hecke algebra](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Basis.html#TauCeti.KLR.QuiverHeckeAlgebra.basisOfReducedWords) over every commutative ring. The same holds for [`R(ν)` with arbitrary colour sets](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Content/Basis.html#TauCeti.KLR.ContentQuiverHeckeAlgebra.basisOfReducedWords) (TauCeti#63869).
- **Kang–Kashiwara finiteness**: with finitely many colours, the cyclotomic quotient is finite over the coefficient ring for every choice of parameters and every dominant weight ([`instFinite`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Cyclotomic/Finite.html#TauCeti.KLR.CyclotomicQuiverHeckeAlgebra.instFinite)).
- **The nilHecke algebra is a matrix algebra**: over any commutative ring, the polynomial action identifies `NHₙ` with the algebra of `n! × n!` matrices over the symmetric polynomials ([`matrixAlgEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/NilHecke/Endomorphisms.html#TauCeti.NilHeckeAlgebra.matrixAlgEquiv)).
- **Classification of graded simple nilHecke modules**: over a field, every graded simple `NHₙ`-module is [a shift of `L(n)`](https://taucetiproject.org/docs/TauCeti/Algebra/NilHecke/GradedSimple.html#TauCeti.NilHeckeAlgebra.exists_iso_shiftObj_coinvariantModule), and every graded simple `NHₙ ⊗ NHₘ`-module is [a shift of `L(n) ⊠ L(m)`](https://taucetiproject.org/docs/TauCeti/Algebra/NilHecke/Restriction/Classification.html#TauCeti.NilHeckeAlgebra.exists_iso_shiftObj_outerCoinvariantModule).
- **The adjunction formula for `Fᵢ` and `Eᵢ`**: for graded projective classes `x` and finite-dimensional graded modules `N`, `⟨Fᵢx, N⟩ = qᵢ^(⟨hᵢ, Λ − β⟩ − 1)⟨x, EᵢN⟩` (Kang–Kashiwara §6; [`gradedProjectiveExtEulerTarget_gradedInductionK0_single`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Cyclotomic/Content/Induction/Pairing.html#TauCeti.KLR.CyclotomicQuiverHeckeAlgebra.gradedProjectiveExtEulerTarget_gradedInductionK0_single)). The divided powers satisfy [the normalised version](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Cyclotomic/Content/DividedPower/Pairing.html#TauCeti.KLR.CyclotomicQuiverHeckeAlgebra.gradedProjectiveExtEulerTarget_gradedDividedPowerInductionK0).

### Notable definitions and infrastructure

- **The polynomial representation.** `R(ν)` acts on `Pol(ν)` by [dots and coloured crossings](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Polynomial/Representation.html#TauCeti.KLR.QuiverHeckeAlgebra.polynomialRepresentation) with ordered parameter factors. The action is graded, filtered and [faithful](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Basis.html#TauCeti.KLR.QuiverHeckeAlgebra.polynomialRepresentation_crossingFactor_injective).
- **Cyclotomic functors and divided powers.** Graded induction is left adjoint to `Eᵢ` ([`gradedInductionAdjunction`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Cyclotomic/Content/Induction/Basic.html#TauCeti.KLR.CyclotomicQuiverHeckeAlgebra.gradedInductionAdjunction)). `Eᵢ^m` and `Fᵢ^m` split into `[m]ᵢ!` shifted copies of the divided powers. On projective classes, induction along `mαᵢ` is [`[m]ᵢ!` times `Fᵢ^(m)`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Cyclotomic/Content/DividedPower/K0.html#TauCeti.KLR.CyclotomicQuiverHeckeAlgebra.gradedInductionK0_eq_mapDomainAlgHom_laurentQuantumFactorial_smul).
- **The form by counting diagrams.** The [form](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/DiagramForm/Basic.html#TauCeti.SymmetrizableDatum.diagramForm) on `′f` has multiplication adjoint to Lusztig's twisted coproduct. Its rational version is [the pullback of Lusztig's form on the half algebra](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/DiagramForm/Rational.html#TauCeti.CartanDatum.rationalDiagramForm_eq_lusztigHalfPairing), as the descent to `f` needs.

### Roadmap coverage

**Layer 1 is done. Layer 5 is untouched**, though the Serre relation on projective classes for `aᵢⱼ = −1`, which its map `γ` needs, is in place. The other layers are partial.

- **Layer 0** has everything except Kato's Gaussian-binomial graded multiplicities for general `m`. The composition factors are known for `m = 1`.
- **Layer 2** has the polynomial representation, faithfulness, the basis theorem, straightening and Noetherianity, plus surjections onto both associated graded algebras. It lacks injectivity of those surjections, the identification of the full centre with `Z(ν)`, freeness of rank `(n!)²` over it and the graded rank.
- **Layer 3** has induction, `P(𝐢) ∘ P(𝐣) ≅ P(𝐢𝐣)`, shuffle spanning and the divided-power decompositions. The Serre decomposition is done for `1 − aᵢⱼ ≤ 2`. It lacks shuffle freeness, exactness of induction, Mackey and the Serre decomposition for `1 − aᵢⱼ > 2`.
- **Layer 4** has all of §4.1 over `ℚ(q)`, graded socles and heads, finitely many graded simples up to shift, and characters of `⊛`-duals. It lacks `_𝒜f`, projective covers for `R(ν)`, absolute irreducibility, self-duality and injectivity of `ch`.
- **Layer 6** has finiteness, the functors with both adjunction formulas, the divided-power splittings and spanning `K₀` classes. The Serre relation for `Fᵢ` is done when `aᵢⱼ = −1`. It lacks projectivity, the `EᵢFᵢ` relations, `V_𝒜(Λ)` and ranks.

## The frontier

- **Cyclotomic projectivity.** The polynomial cokernel of the induction presentation is [the full cyclotomic algebra](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Cyclotomic/Resolution/Cokernel.html#TauCeti.KLR.BlockCyclotomicModule.resolutionCokernelEquiv), and a central monic polynomial kills it. Projectivity of `R^Λ(ν + αᵢ)e(ν, i)` over `R^Λ(ν)` remains. It would make `Fᵢ` exact and open the `EᵢFᵢ` relations.
- **PBW isomorphisms and the centre.** With the basis theorem in, injectivity of the surjections onto both associated graded algebras remains open. The full centre, freeness of rank `(n!)²` over `Z(ν)` and the graded rank also remain.
- **Shuffle freeness and Mackey.** Shuffle crossings span `R(ν + ν′)e(ν, ν′)` over `R(ν) ⊗ R(ν′)`. Their independence is not proved. Exactness of induction and the Mackey filtration follow from it.
- **The general Serre decomposition.** The case `1 − aᵢⱼ > 2` remains. It gives every quantum Serre relation in `K₀`, which the map `γ` of Layer 5 needs.
- **Kato's multiplicities.** The Gaussian-binomial graded multiplicities of `L(n)` restricted to `NHₙ₋ₘ ⊗ NHₘ` remain for `m > 1`.
