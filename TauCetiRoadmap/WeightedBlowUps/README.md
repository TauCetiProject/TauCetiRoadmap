# Roadmap: weighted blow-ups

**Summary.** A weighted blow-up of a scheme `X` gives local coordinates `x₁, …, x_k` positive
integer weights `w₁, …, w_k` and blows up the filtration whose `m`-th ideal is spanned by the
monomials of weighted degree at least `m`. The result is an algebraic stack, a quotient by the
multiplicative group, whose stabilisers are groups of roots of unity and whose coarse space is the
classical weighted blow-up. This roadmap builds the theory
on which the weighted resolution of singularities of Abramovich–Temkin–Włodarczyk and Quek rests:
rings graded by a finitely generated abelian group `M` and quotients by the diagonalizable group
`D(M)`; the stack-theoretic projective spectrum `𝒫roj_X(R) = [(Spec_X R ∖ V(R₊))/𝔾_m]` over a scheme
or an algebraic stack; weighted projective stacks; Rees algebras `⊕ I_n tⁿ ⊆ 𝒪_X[t]` of filtrations
and the weighted blow-up `𝒫roj_X(I_•)`; valuative `ℚ`-ideals, idealistic exponents and centres; and
multi-weighted blow-ups of affine space. Rings are commutative.

The headline theorems are these.

- *Noetherian multigraded rings* (Brenner–Schröer). A ring graded by a finitely generated abelian
  group is Noetherian exactly when its homogeneous ideals satisfy the ascending chain condition,
  exactly when its degree-zero part is Noetherian and the ring is a finitely generated algebra over
  it; then the part supported on any finitely generated submonoid of degrees is Noetherian.
- *Coarse spaces.* For every `ℕ`-graded quasi-coherent algebra `R` on a scheme `X`, `Proj_X(R)` is
  the coarse moduli space of `𝒫roj_X(R)`, whose geometric stabilisers are the groups `μ_d`. So the
  weighted projective scheme `P(w)` is the coarse space of the weighted projective stack `𝒫(w)`, and
  for `d ≥ 1`, `P(d w) ≅ P(w)` while `𝒫(d w) → 𝒫(w)` is a relative gerbe with relative inertia
  `μ_d`. For a Rees algebra `I_•` on a quasi-compact `X` there is `e ≥ 1` such that, for every
  positive multiple `d` of `e`, the classical weighted blow-up `Proj_X(I_•)`, the coarse space of
  `𝒫roj_X(I_•)`, is the blow-up of `X` along the ideal `I_d`.
- *The model over any base.* For a scheme `S` and weights `w`, the weighted blow-up of `𝔸^k_S` is
  `[(𝔸^{k+1}_S ∖ V(x′₁, …, x′_k))/𝔾_m]`, with `u` of weight `−1`, `x′_i` of weight `w_i` and
  `x_i = u^{w_i} x′_i`; it is smooth over `S`, Deligne–Mumford exactly over the locus where every
  `w_i` is invertible, and its pullback along any flat `Y → 𝔸^k_S` is the weighted blow-up of `Y`.
- *Rees algebras and valuations* (Quek). If `A` is a domain and `R ⊆ A[t]` a finitely generated
  graded subalgebra with `R₀ = A`, then `Σ f_n tⁿ ∈ A[t]` is integral over `R` exactly when
  `v(f_n) ≥ n·γ_{R,v}` for every `n ≥ 1` and every valuation ring `V ⊇ A` of the fraction field, where
  `γ_{R,v}` is the least `v(g)/m` over the nonzero `g tᵐ ∈ R` with `m ≥ 1` (`+∞` when there is none).
  On an integral Noetherian Nagata scheme, idealistic exponents and nonzero integrally closed Rees
  algebras are the same thing.

SchemeAndStackFoundations supplies the algebraic stacks, quotient and root stacks, coarse moduli
spaces and tame stacks; Tau Ceti relative Spec and Proj, ideal sheaves with their Rees algebras and
blow-ups, and diagonalizable group schemes; IntegralClosureOfIdealsAndReductionsPartII the integral
closure of ideals and graded rings and the valuative criterion behind idealistic exponents;
ConeComplexesAndSubdivisions and WeilConjectures the star subdivisions, normal fans and toric
schemes of the toric model. The guide to the layers is below.

## How to read the build

Layer 0 treats rings graded by a finitely generated abelian group, the actions of diagonalizable
groups they encode, the quotients of affine schemes by those groups, the change of group, and the
homogeneous spectrum. Layer 1 builds the stack-theoretic projective spectrum and compares it with
`Proj`. Layer 2 specialises to weighted projective stacks and schemes. Layer 3 develops Rees algebras
of filtrations, their Veronese subalgebras, extended Rees algebras and integral closures. Layer 4
defines the weighted blow-up along a Rees algebra and proves its structure. Layer 5 builds valuative
`ℚ`-ideals and idealistic exponents and their blow-ups. Layer 6 treats weighted regular parameters:
the model over any base, regular schemes, the toric model and the centres of
Abramovich–Temkin–Włodarczyk. Layer 7 builds the multi-weighted blow-ups of affine space.

Within a layer the sections are in build order, and each `*Needs:*` line lists what the statement and
its suggested route use, so that a target proved by another route is not held behind an unrelated
section. The acceptance test, `Suggested.lean`, states the ring- and scheme-level headlines: the
Noetherian criterion of 0.1, the Veronese invariance of weighted projective schemes of 2.2, the affine
form of the coarse-space theorem of 4.5 and the valuative criterion of 5.3. The statements about
algebraic stacks, Zariski–Riemann spaces and valuative `ℚ`-ideals rest on SchemeAndStackFoundations
and AdicCoefficientsAndComparisonsPartII and are specified in this README.

## Conventions

- **Rings and gradings.** Rings are commutative with identity. `M` is a finitely generated abelian group,
  written additively. An `M`-graded ring is a Mathlib `GradedRing 𝒜` with `𝒜 : M → σ` for a set-like `σ`
  of additive subgroups (or `GradedAlgebra` over a base ring); `A_m` is `𝒜 m` and `A₀ = 𝒜 0`, an algebra
  over which `A` is one through Mathlib's instance `Algebra (𝒜 0) A`
  (`SetLike.GradeZero.instAlgebraSubtypeMemOfNat`). Homogeneous ideals are Mathlib's
  `Ideal.IsHomogeneous` and `HomogeneousIdeal`. A weighted polynomial ring is `MvPolynomial` with
  `MvPolynomial.weightedHomogeneousSubmodule`, graded by `MvPolynomial.weightedGradedAlgebra` (a
  definition, made an instance locally).
- **Diagonalizable groups.** `D_S(M)` is GroupSchemesOverABase §1.1's diagonalizable group over a
  scheme `S`, `𝔾_m = D(ℤ)` and `μ_d = D(ℤ/d)`. A surjection `M → M′` gives the closed subgroup
  `D(M′) ⊆ D(M)`. Actions are those of SchemeAndStackFoundations §1.13 and quotient stacks
  SchemeAndStackFoundations §1.21's `actionQuotient` (Tau Ceti `CategoryTheory.Over.actionQuotient`
  on the big fppf site).
- **Gradings and actions** (EquivariantIntersectionTheory, Conventions item 2). An `M`-grading of `A`
  is the action of `D(M)` on `Spec A` whose coaction sends `a ∈ A_m` to `a ⊗ χ^m`; for `𝔾_m` this is
  `t·a = t^m a`. Witness: for `𝔾_m` acting on `Spec ℤ[x, y]` with `x` of degree `1` and `y` of degree
  `2`, `t·(x, y) = (t x, t² y)`, and the stabiliser of the point `x = 0`, `y = 1` is `μ₂`.
- **Twisting sheaves.** On `𝒫roj_X(R)`, `𝒪(d)` is the invertible sheaf of the graded module `R(d)`,
  `R(d)_n = R_{n+d}` (EquivariantIntersectionTheory, Conventions item 3), so that a section of
  `R_d` gives a section of `𝒪(d)`, and `𝒪(1)` is the line bundle `L` of the functor of points of
  1.1. Witness: on `𝒫(d) = Bμ_d` over a field (2.1), `𝒪(d)` is trivialised by the coordinate `x` of
  degree `d`, while `𝒪(1)` is the tautological character of `μ_d`, nontrivial for `d ≥ 2`.
- **Rees algebras.** The Rees variable `t` has degree `1`, `I_n tⁿ` sits in degree `n`, and the
  extended Rees algebra adds `u = t⁻¹` in degree `−1` (GroebnerGeometry §4.2). Witness: for the
  weights `w` on `x₁, …, x_k`, `x′_i = x_i t^{w_i}` has degree `w_i` and `x_i = u^{w_i} x′_i` has
  degree `0`. On the chart `x′₁ = 1` the stabiliser `μ_{w₁}` acts by `ζ·u = ζ⁻¹u`, `ζ·x′_i = ζ^{w_i}x′_i`;
  Abramovich–Temkin–Włodarczyk §3.4 write the inverse action `ζ·u = ζu`, `ζ·x′_i = ζ^{−w_i}x′_i`, which
  has the same quotient.
- **Ring-level carriers.** Over a ring `A`, a graded subalgebra `R ⊆ A[t]` with `R₀ = A` is
  `⊕ I_n tⁿ` for a family of ideals with `I₀ = A` and `I_m I_n ⊆ I_{m+n}`, a Mathlib
  `SetLike.GradedMonoid` family; it is Tau Ceti's `TauCeti.coeffSubalgebra` of that family, graded by
  `TauCeti.coeffSubalgebra.grade` (the degree `n` piece is the monomials `b tⁿ`, `b ∈ I_n`). The Rees
  algebra `A[It]` of one ideal is Mathlib's `reesAlgebra`, graded by Tau Ceti's `reesAlgebra.grade`,
  and it is `coeffSubalgebra` of the powers `n ↦ Iⁿ` (Tau Ceti `reesAlgebra_eq_coeffSubalgebra`).
  `Proj` of an `ℕ`-graded `A`-algebra is a scheme over `Spec A` through Tau Ceti's
  `AlgebraicGeometry.Proj.toSpecCoeff`.
- **Valuations.** As in IntegralClosureOfIdealsAndReductionsPartII (Conventions), valuations are
  written additively in prose (`v(x) ≥ 0` on the valuation ring, `v(0) = ∞`), while Mathlib's
  `ValuationSubring` and valuations are multiplicative. For a valuation `v` nonnegative on a ring and
  an ideal `I` on which it attains its minimum, `v(I)` is that minimum.
- **Stacks.** Algebraic stacks, Deligne–Mumford stacks, the topology `Stacks.points`, properness,
  separatedness and quasi-coherent modules are SchemeAndStackFoundations §§1.18–1.22's; coarse moduli
  spaces and tame stacks are §1.23's. A scheme is regarded as an algebraic stack through
  `StackInGroupoids.ofSheaf` (§1.18).
- **Names.** *Stack-theoretic* `𝒫roj` and the scheme `Proj`; the *weighted projective stack* `𝒫(w)`
  and the *weighted projective scheme* `P(w)`; the *weighted blow-up* `𝒫roj_X(I_•)` along a Rees
  algebra, written `Bl_{I_•}X`; the *multi-weighted blow-up* `Bl^{mw}_{𝔞,b}𝔸ⁿ` of Layer 7. A Lean
  name in code is a declaration of Mathlib, of Tau Ceti, of a supplier roadmap (named with it) or of
  `Suggested.lean` (the five theorems of 0.1, 2.2, 4.5 and 5.3); a construction this roadmap proposes
  without a declaration is named in words.

## Layer 0: graded rings and quotients by diagonalizable groups

### 0.1 Noetherian rings graded by a finitely generated abelian group

Let `M` be a finitely generated abelian group and `A` an `M`-graded ring. Prove
`isNoetherianRing_tfae`: the following are equivalent: the homogeneous ideals of `A` satisfy the
ascending chain condition; `A` is Noetherian; `A₀` is Noetherian and `A` is a finitely generated
`A₀`-algebra. Prove `isNoetherianRing_subring_of_fg`, for a grading by any abelian group `M`: if `A`
is Noetherian, then for every finitely generated submonoid `N ⊆ M` the subring `A_N = ⊕_{m∈N} A_m`,
which is the subring generated by the `A_m` with `m ∈ N`, is Noetherian (Brenner–Schröer, Lemma 2.4,
there for `M` finitely generated). Route (Brenner–Schröer's, for the equivalence): for a subgroup
`M′ ⊆ M`, `A_{M′}` is a direct summand of `A` as an `A_{M′}`-module, so the chain condition passes to
it, `A₀` is Noetherian and every `A_m` is a Noetherian `A₀`-module; `A` is finite over `A_{M′}` for a
free subgroup `M′` of finite index, which reduces to `M` free; an induction over quadrants `⊕ ℕ d_i`
(parts of bases of `M`) shows that each `⊕_{d∈Q} A_{d+e}` is a finitely generated `A_Q`-module and then
that `A_Q` is generated over `A₀` by finitely many elements of positive degree; `M` is a finite union of
full-rank quadrants. For the submonoid, replace `M` by the finitely generated subgroup `M′ = ⟨N⟩`:
`A_{M′}` is Noetherian, since `JA ∩ A_{M′} = J` for every ideal `J` of `A_{M′}` (apply the projection
of `A` onto its direct summand `A_{M′}`), and `A_N = (A_{M′})_N`. By the equivalence, `A` is then
generated over `A₀` by finitely many homogeneous `g_i`, `i ∈ I`, with degree map `φ : ℕ^I → M`; let
`ψ : ℕ^J → M` send the basis vectors to finitely many generators of `N`. The submonoid of
`ℕ^I × ℕ^J` on which `(n, c) ↦ φ(n)` and `(n, c) ↦ ψ(c)` agree is finitely generated (Gordan's lemma,
Mathlib `AddSubmonoid.fg_eqLocusM`), so its projection `φ⁻¹(N)` to `ℕ^I` is finitely generated, say by
`r₁, …, r_s`. Since `A_m` is spanned over `A₀` by the monomials `g^n` with `φ(n) = m`, `A_N` is
generated over `A₀` by the `g^{r_k}`, hence Noetherian (Mathlib `Algebra.FiniteType.isNoetherianRing`).
The source passes to the saturation of `N` at this step, which changes the ring (Checks). For gradings
by a canonically ordered monoid such as `ℕ`, the Noetherianity of `A₀` is Mathlib's instance
`GradedRing.GradeZero.isNoetherianRing`; the group case is the one needed here.
*Needs:* Mathlib `GradedRing`, `HomogeneousIdeal`, `IsNoetherianRing`, `Algebra.FiniteType`,
`SetLike.GradeZero.instAlgebraSubtypeMemOfNat` (the instance `Algebra (𝒜 0) A`), `AddGroup.FG`,
`AddSubmonoid.FG`, `AddSubmonoid.fg_eqLocusM`, `Algebra.FiniteType.isNoetherianRing`,
`Subring.closure`.

**Checks.**
- `k[x, y]` with `x` of degree `1` and `y` of degree `−1` (`M = ℤ`): `A₀ = k[xy]` is Noetherian, `A`
  is generated over it by `x` and `y`, and for `N = ℕ` the subring `A_N = k[xy, x]` is Noetherian.
- The ring is `A_N` for `N` itself, not for its saturation: for `A = k[x]` with `x` of degree `1` and
  `N = ⟨2, 3⟩ ⊆ ℤ`, the monoid `{(n, c₁, c₂) ∈ ℕ³ : n = 2c₁ + 3c₂}` is generated by `(2, 1, 0)` and
  `(3, 0, 1)`, its projection is `φ⁻¹(N) = N`, and `A_N = k[x², x³]`; the saturation `ℕ` of `N` gives
  `k[x]` instead.
- Finite generation of `M` is needed in the equivalence: for `M = ℚ` and the group algebra
  `A = k[t^q : q ∈ ℚ]` of `ℚ` over a field `k`, with `A_q = k·t^q`, every nonzero homogeneous element
  is a unit, so the only homogeneous ideals are `0` and `A` and the chain condition holds, while `A` is
  not Noetherian: the ideals `(t^{1/n!} − 1)` increase strictly with `n`, for `t^{1/n!} − 1` divides
  `t^{1/(n−1)!} − 1 = (t^{1/n!})^n − 1`, while a relation `s^a − 1 = (s^{an} − 1)h` in a Laurent
  polynomial ring `k[s^{±1}] ⊆ A` with `s^a = t^{1/n!}` is impossible for `n ≥ 2`, the spread between
  the largest and the smallest exponent being additive under products.
- The submonoid must be finitely generated: for `A = k[x, y]` graded by `ℤ²` (`x ↦ (1, 0)`,
  `y ↦ (0, 1)`) and `N = {(0, 0)} ∪ {(a, b) : a ≥ 1, b ≥ 0}`, `A_N = k + x·k[x, y]` is not
  Noetherian: its ideal `x·k[x, y]` has `x·k[x, y]/x²·k[x, y] ≅ x·k[y]`, of infinite dimension over
  the residue field `k`.

### 0.2 Gradings and actions of diagonalizable groups

Let `S` be a scheme. Define an `M`-grading of a quasi-coherent `𝒪_S`-algebra `A` (Tau Ceti's
`TauCeti.AlgebraicGeometry.QuasicoherentAlgebra`) as a family of quasi-coherent submodules `A_m`,
`m ∈ M`, with `1 ∈ A₀`, `A_m A_n ⊆ A_{m+n}`, and `A = ⊕ A_m` internally on every affine open. Construct
the action of `D_S(M)` on the relative spectrum `Spec_S A` (Tau Ceti's
`CategoryTheory.CommMon.relativeSpec`), an action in the sense of SchemeAndStackFoundations §1.13,
whose coaction `A → A ⊗ 𝒪_S[M]` sends a local section of `A_m` to its product with the character
`χ^m`. Prove:

- the construction is an anti-equivalence (an equivalence from the opposite category) between
  `M`-graded quasi-coherent `𝒪_S`-algebras, with graded homomorphisms, and affine schemes over `S` with
  an action of `D_S(M)`, with equivariant morphisms: a graded homomorphism `A → A′` gives an equivariant
  morphism `Spec_S A′ → Spec_S A`;
  the inverse reads off the weight decomposition of the coaction on each affine open (Tau Ceti
  `TauCeti.Comodule.isInternal_weightSpace`), and it is compatible with base change along every
  `S′ → S` (the base-changed grading is `A_m ⊗ 𝒪_{S′}`) (Brenner–Schröer, §2, opening paragraph, for a
  ring);
- over `S = Spec R`, a closed subscheme of `Spec A` is `D(M)`-invariant exactly when its ideal is
  homogeneous, and the ring of invariant functions (the equaliser of the coaction and `a ↦ a ⊗ 1`) is
  `A₀`;
- for a surjection `M → M′`, the restriction of the action to `D(M′) ⊆ D(M)` is the action of the
  coarsened `M′`-grading `A_{m′} = ⊕_{m ↦ m′} A_m`;
- for `M = ℤ` and an `ℕ`-grading, the grading is that of a Tau Ceti `GradedQuasicoherentAlgebra`
  (whose direct sum is `TauCeti.AlgebraicGeometry.gradedRelativeSpec`'s algebra), and restricting
  AlgebraicVectorBundles §4.1's action of the multiplicative monoid `𝔸¹_S` to `𝔾_m` gives the
  action constructed here.

*Needs:* GroupSchemesOverABase §1.1 (`diagonalizable`); SchemeAndStackFoundations §1.13; Tau Ceti
`TauCeti.AlgebraicGeometry.QuasicoherentAlgebra`, `CategoryTheory.CommMon.relativeSpec`,
`TauCeti.AlgebraicGeometry.gradedRelativeSpec`, `TauCeti.Comodule.isInternal_weightSpace`;
AlgebraicVectorBundles §4.1.

**Checks.**
- The grading with `A = A₀` gives the trivial action, and every closed subscheme is invariant.
- `A = R[x, x⁻¹]` with `x` of degree `1`: `Spec A` is `𝔾_m` acting on itself by translation, the
  invariant ring is `R`, and the only invariant closed subschemes are `∅` and the inverse images of
  closed subschemes of `Spec R`.
- Coarsening `ℤ → ℤ/d` on `R[x]` with `x` of degree `1` gives the action of `μ_d` by `ζ·x = ζx`, whose
  invariant ring `R[x^d]` is the degree-zero part of the `ℤ/d`-grading.

### 0.3 Quotients of affine schemes by diagonalizable groups

Let `A` be an `M`-graded ring and `π : [Spec A/D(M)] → Spec A₀` the morphism from the quotient stack
induced by the invariant morphism `Spec A → Spec A₀` (0.2). Prove:

- `Stacks.QCoh [Spec A/D(M)]` is equivalent to the category of `M`-graded `A`-modules
  (SchemeAndStackFoundations §1.22, `QCoh.presentationEquiv`, with 0.2 for the descent data), under
  which the pushforward `π_*` is the degree-zero part; it is exact, so `π` is cohomologically affine
  (SchemeAndStackFoundations §1.22a), and `𝒪_{Spec A₀} → π_*𝒪` is an isomorphism;
- for every ring map `A₀ → B`, the base change of `π` is `[Spec(A ⊗_{A₀} B)/D(M)] → Spec B`, with
  degree-zero part `B`: formation of `A₀` commutes with arbitrary base change, since `A₀` is a direct
  summand of `A` as an `A₀`-module;
- `π` is universally closed and surjective (the property `UniversallyClosedStack` of
  SchemeAndStackFoundations §1.20): the closed substacks are the `[V(I)/D(M)]` for homogeneous ideals
  `I`, with image `V(I ∩ A₀)` since `(A/I)₀ = A₀/(I ∩ A₀)` and `Spec(A/I) → Spec (A/I)₀` is surjective
  (a direct summand is universally injective), and the base changes have the same form; the image of
  the intersection `[V(I + J)/D(M)]` of two closed substacks is the scheme-theoretic intersection
  `V(I₀ + J₀)` of their images, since `(I + J) ∩ A₀ = (I ∩ A₀) + (J ∩ A₀)` for homogeneous `I`, `J`
  (take degree-zero parts);
- the first item is the definition of a good moduli space (Alper, Definition 4.1), and the third
  proves directly, for diagonalizable groups, the properties (i)–(iii) of Alper's Theorem 4.16;
- if `M` is finite, `π` is a coarse moduli space (SchemeAndStackFoundations §1.23, `IsCoarseModuliSpace`)
  whose formation commutes with every base change `Spec B → Spec A₀`, and the geometric stabilisers of
  `[Spec A/D(M)]` are subgroups of `D(M)`, hence diagonalizable and linearly reductive (Tau Ceti
  `TauCeti.DiagonalizableGroup.linearlyReductiveAffineGroupSchemeProperty_groupScheme`); when `A` is
  moreover of finite presentation over `A₀`, `[Spec A/D(M)]` is tame over `Spec A₀` (§1.23, `IsTame`,
  which is defined for stacks locally of finite presentation with finite inertia).

*Needs:* 0.2; SchemeAndStackFoundations §§1.20, 1.21, 1.22, 1.22a, 1.23; SchemeAndStackFoundations
§1.26 (`finiteLocallyFree_quotient_coarse`: the coarse moduli
space of the quotient of an affine scheme by a finite locally free group scheme); Tau Ceti
`TauCeti.DiagonalizableGroup.linearlyReductiveAffineGroupSchemeProperty_groupScheme`.

**Checks.**
- `𝔾_m` acting on `𝔸¹_ℤ` with weight `1`: `A₀ = ℤ`, and `[𝔸¹/𝔾_m] → Spec ℤ` is surjective and
  universally closed but not a coarse space, since the origin and its complement are two geometric
  points over one point (SchemeAndStackFoundations §1.23, Checks).
- `k[x, y]` with degrees `1` and `−1`: `A₀ = k[xy]`, and the fibre over `xy = 0` contains three orbits
  (the two punctured axes and the origin, with stabiliser `𝔾_m`), identified by `π`.
- `μ₂` acting on `Spec ℤ[x]` with `x` of odd degree: `A₀ = ℤ[x²]`, and modulo `2` the degree-zero
  part of `𝔽₂[x]` is `𝔽₂[x²] = A₀ ⊗ 𝔽₂`. For the constant group `ℤ/2` acting on `ℤ[i]` by conjugation
  the invariants are `ℤ` while modulo `2` they are `𝔽₂[ε]/(ε²)` (SchemeAndStackFoundations §1.23,
  Checks): base change of invariants is a property of the diagonalizable group, not of every finite
  group.

### 0.4 Change of group

Let `A` be an `M`-graded ring and `r ∈ A_a` homogeneous. Then `A/(r − 1)` is `M/⟨a⟩`-graded, and the
closed immersion `Spec A/(r − 1) → Spec A` is equivariant along `D(M/⟨a⟩) ⊆ D(M)`, inducing a morphism
`[Spec(A/(r − 1))/D(M/⟨a⟩)] → [Spec A/D(M)]`. Prove that if `r` is a unit and `a` has infinite order,
the `D(M)`-equivariant morphism `D(M) ×^{D(M/⟨a⟩)} Spec(A/(r − 1)) → Spec A` is an isomorphism,
equivalently the graded homomorphism `A → ⊕_{α∈M} (A/(r − 1))_{[α]} v^α`, sending `y ∈ A_α` to
`[y]v^α`, is bijective (its inverse sends `[y]v^α`, for `y` homogeneous of degree `α + k a`, to
`y r^{−k}`), so the morphism of quotient stacks is an isomorphism
(Abramovich–Quek, Lemma A.1, with its appendix proof, which uses no hypothesis on the base). The
passage from the contracted product to the stacks is EquivariantIntersectionTheory §1.4's change of
group, with `H = D(M/⟨a⟩)`, the kernel of the faithfully flat `D(M) → D(⟨a⟩) = 𝔾_m`
(GroupSchemesOverABase §1.4). *Needs:* 0.2; EquivariantIntersectionTheory §1.4;
GroupSchemesOverABase §1.4; SchemeAndStackFoundations §1.16 (contracted products), §1.21.

**Checks.**
- `A = ℤ[x, x⁻¹]` with `x` of degree `d ≥ 1`, `r = x`: `A/(x − 1) = ℤ` with the trivial
  `ℤ/d`-grading, and `[Spec ℤ/μ_d] = Bμ_d ≅ [𝔾_m/𝔾_m]` for the action `t·x = t^d x`.
- The order of `a` must be infinite: for `M = ℤ/2` and `A = k[r, r⁻¹]` with `r` of odd degree,
  `A/(r − 1) = k` with the trivial grading of `M/⟨1⟩ = 0`, and the induced morphism from `Spec k` to
  `[𝔾_m/μ₂] ≅ 𝔾_m` (quotient map `r ↦ r²`) is the point `r² = 1`, not an isomorphism.

### 0.5 Periodic rings and the homogeneous spectrum

Call `A` *periodic* when the subgroup of `M` generated by the degrees of the homogeneous units of `A`
has finite index (Tau Ceti `TauCeti.homogeneousUnitDegrees`, for a grading by any additive group),
call a homogeneous `f` *relevant* when `A_f` is periodic, and let `A₊` be the ideal generated by the
relevant elements. Define the homogeneous spectrum `Proj(A)` by gluing the affine schemes
`D₊(f) = Spec (A_f)₀` over the relevant `f` along `D₊(f) ∩ D₊(g) = D₊(fg)`; `fg` is relevant when `f`
is, and for `g` homogeneous of degree `d`, `n ≥ 1` and `v` a homogeneous unit of `A_f` of degree `n d`
(such `n` and `v` exist because the degrees of the homogeneous units of `A_f` generate a subgroup of
finite index), `(A_{fg})₀` is the localization of `(A_f)₀` at the degree-zero element `gⁿ v⁻¹`
(Brenner–Schröer, Definition 2.2 and the paragraph before it). Prove:

- for periodic `A`, `Spec A → Spec A₀` satisfies `IsGeometricQuotient` (SchemeAndStackFoundations
  §1.17) for the action groupoid of `D(M)`. Route (Brenner–Schröer, Lemma 2.1, written in the
  form of §1.17 without Mumford's definitions): choose a free subgroup `M′` of finite index inside the
  degrees of homogeneous units and units `T₁, …, T_r` of a basis of degrees; then
  `A_{M′} = A₀[T^{±1}]`, `Spec A_{M′} → Spec A₀` is a trivial `D(M′)`-torsor, and `A` is integral over
  `A_{M′}` with invariant ring `A_{M′}` for the finite group `D(M/M′)`;
- the relevant locus `Spec A ∖ V(A₊)` maps affinely onto `Proj(A)`, and this map is a geometric
  quotient in the same sense (Brenner–Schröer, text after Definition 2.2);
- for an `ℕ`-grading regarded as a `ℤ`-grading, the relevant elements are the homogeneous elements of
  positive degree and the nilpotent ones, and `Proj(A)` is Mathlib's `AlgebraicGeometry.Proj`, chart
  by chart (Mathlib `HomogeneousLocalization.Away`);
- formation of the radical of `A₊` commutes with base change along `A₀ → B`, so
  `Proj(A ⊗_{A₀} B) = Proj(A) ×_{Spec A₀} Spec B` (Brenner–Schröer, Lemma 2.7);
- if `A` is Noetherian, `Proj(A) → Spec A₀` is universally closed and of finite type
  (Brenner–Schröer, Proposition 2.5);
- the diagonal of `Proj(A)` is affine, and `Proj(A)` is separated when any two of its points lie in a
  common `D₊(f)` (Brenner–Schröer, Propositions 3.1, 3.2).

*Needs:* 0.1, 0.2, 0.3; SchemeAndStackFoundations §1.17; Tau Ceti `TauCeti.homogeneousUnitDegrees`,
`TauCeti.mem_homogeneousUnitDegrees_iff`; Mathlib `AlgebraicGeometry.Proj`,
`HomogeneousLocalization.Away`, `AddSubgroup.FiniteIndex`.

**Checks.**
- `Proj(A)` need not be separated: `k[X, Y]` with degrees `1` and `−1` has `A₀ = k[XY]`, the relevant
  elements `X` and `Y` give two copies of `Spec k[XY]` glued away from the origin, and `Proj(A)` is the
  affine line with doubled origin (Brenner–Schröer, §3, before Proposition 3.1).
- The ideal `A₊` does not commute with base change, only its radical: let
  `A = K[u][x, y, z, w]/(x² − yz − uw)`, graded by `ℤ²` with `x, y, z, w` of degrees `(1, 1)`,
  `(2, 0)`, `(0, 2)`, `(2, 2)`, so that `A₀ = K[u]`, and base change along `u ↦ 0`. There `x² = yz`,
  so inverting `x` inverts `y` and `z`, and `x` is relevant. In `A` the elements of degree `(1, 1)`
  are the `h(u)x`, and none with `h ≠ 0` is relevant: `A_{hx}/(y, z)` is a nonzero ring graded by
  `ℤ(1, 1)`, so every homogeneous unit of `A_{hx}` has its degree in `ℤ(1, 1)`, a subgroup of
  infinite index. A relevant element of degree `0` is `0`, since for `f ≠ 0` in `K[u]` the domain
  `A_f` is graded by a pointed monoid, so its homogeneous units have degree `0`. So `A₊` has no
  nonzero element of degree `(1, 1)`, and its image misses `x`. The radicals agree, since `yz` is
  relevant in `A`. Brenner–Schröer, Example 2.8 (`K[u][x, y, z]/(yz − ux)` over `K(u)`), shows only
  that a non-relevant element, `x`, can become relevant; there the extended ideal `(yz) = (x)` is
  still the irrelevant ideal.
- For `A = k[x, y]` with the standard `ℕ`-grading, the relevant elements are the homogeneous elements
  of positive degree and `Proj(A) = ℙ¹_k`; a homogeneous element of degree `0` that is not nilpotent is
  not relevant.
- The exponent `n` of the gluing must be positive: in `k[x, y]` with the standard grading, `f = x`,
  `g = y`, the choice `n = 0`, `v = 1` would give `(A_x)₀ = k[y/x]` itself, while `(A_{xy})₀` is
  `k[(y/x)^{±1}]`; with `n = 1`, `v = x`, the localization of `k[y/x]` at `y/x` is right.

### Examples

- The `ℤ/d`-graded ring `R[x]/(x^d − s)` (`x` of degree `1`, `s ∈ R`) gives `[Spec R[x]/(x^d − s)/μ_d]`,
  the affine chart of SchemeAndStackFoundations §1.21's root stack, with coarse space `Spec R` (0.3).
- The Laurent ring `A₀[T₁^{±1}, …, T_r^{±1}]` graded by `ℤ^r` is periodic with `Proj = Spec A₀`.

### Dependencies

Mathlib graded rings, homogeneous ideals and `Proj`; Tau Ceti quasi-coherent algebras, relative Spec,
weight decompositions of comodules, linear reductivity of diagonalizable groups and the degrees of
homogeneous units; GroupSchemesOverABase §§1.1, 1.4; EquivariantIntersectionTheory §1.4;
SchemeAndStackFoundations §§1.13, 1.16, 1.17, 1.20–1.23, 1.26; AlgebraicVectorBundles §4.1.
Within the layer,
0.1 and 0.2 come first, 0.3 and 0.4 need 0.2, and 0.5 needs 0.1–0.3.

## Layer 1: the stack-theoretic projective spectrum

### 1.1 Definition over a scheme and functor of points

Let `X` be a scheme and `R` an `ℕ`-graded quasi-coherent `𝒪_X`-algebra (Tau Ceti's
`GradedQuasicoherentAlgebra`; `R₀` is any quasi-coherent algebra under `𝒪_X`). Let `Spec_X R` be the
relative spectrum of its direct sum, with the `𝔾_m`-action of 0.2, `R₊ = ⊕_{n≥1} R_n`, and
`W = Spec_X R ∖ V(R₊)`, an invariant open subscheme. Define `𝒫roj_X(R) = [W/𝔾_m]` with its morphism
to `X` (Abramovich–Temkin–Włodarczyk, §3.1; Quek, §4.1; Abramovich–Hassett, Definition 2.1.1 for the
weighted projective case; Olsson, §10.2.7). Prove:

- `𝒫roj_X(R)` is an algebraic stack (SchemeAndStackFoundations §1.21, `quotientStack_algebraic`) and
  `W → 𝒫roj_X(R)` is a `𝔾_m`-torsor (§1.21) (Quek, §4.1 (a));
- *functor of points:* for a morphism `f : T → X` from a scheme, the groupoid of lifts of `f` to
  `𝒫roj_X(R)` is equivalent to the groupoid of pairs `(L, φ)` of an invertible `𝒪_T`-module `L` and a
  graded homomorphism of `𝒪_T`-algebras `φ : f^*R → ⊕_{n≥0} L^{⊗n}` such that the images of the maps
  `f^*R_n ⊗ L^{⊗−n} → 𝒪_T` with `n ≥ 1` generate `𝒪_T`, with isomorphisms of `L` compatible with
  `φ`. Route: `L ↦ Spec_T ⊕_{n∈ℤ} L^{⊗n}` is an equivalence from invertible `𝒪_T`-modules with
  their isomorphisms to `𝔾_m`-torsors over `T` with theirs. A `𝔾_m`-torsor is affine over `T`, being
  so fppf-locally, so by 0.2 it is `Spec_T 𝒜` for a `ℤ`-graded quasi-coherent algebra `𝒜`;
  fppf-locally `𝒜 ≅ 𝒪_T[s, s⁻¹]`, so `L = 𝒜_1` is invertible and multiplication `L^{⊗n} → 𝒜_n` is an
  isomorphism for every `n ∈ ℤ`; and by 0.2 an equivariant isomorphism of two such torsors is a
  graded isomorphism of their algebras, determined by its degree-one part. The `T′`-points of
  `Spec_T ⊕_{n∈ℤ} L^{⊗n}` are the isomorphisms `ψ : L_{T′} → 𝒪_{T′}`, and `ψ ↦ ψ⁻¹` identifies the
  torsor with the frame torsor `Isom(𝒪_T, L)` of SchemeAndStackFoundations §1.15, so that on
  isomorphism classes the equivalence is `picEquiv.symm`. Then an equivariant morphism to
  `Spec_X R` over `X` is a graded homomorphism `f^*R → ⊕_{n∈ℤ} L^{⊗n}` (0.2), and it lands in `W`
  exactly when the generation condition holds (the route of Quek–Rydh, Proposition 1.5.1);
- the twisting sheaves `𝒪(d)`, `d ∈ ℤ`, are invertible with `𝒪(d) ≅ 𝒪(1)^{⊗d}`, `𝒪(1)` is the universal
  `L`, and multiplication gives natural maps `R_d ⊗ 𝒪 → 𝒪(d)` (Quek, §4.1 (c); Abramovich–Temkin–
  Włodarczyk, §3.1); their classes are those of the characters `χ^d` under
  EquivariantIntersectionTheory §1.4's `Pic [W/𝔾_m] ≅ Pic^{𝔾_m}(W)`.

*Needs:* 0.2; GroupSchemesOverABase §1.1; SchemeAndStackFoundations §§1.13, 1.15, 1.21;
EquivariantIntersectionTheory §§1.1, 1.4; Tau Ceti `GradedQuasicoherentAlgebra`,
`TauCeti.AlgebraicGeometry.gradedRelativeSpec`, `CategoryTheory.CommMon.relativeSpec`.

**Checks.**
- `R = 𝒪_X` in degree `0`: `R₊ = 0`, `W = ∅`, and `𝒫roj_X(R)` is empty.
- `R = 𝒪_X[T]` with `T` of degree `1`: `W = 𝔾_{m,X}` with the translation action and
  `𝒫roj_X(R) = X`, with `𝒪(1) ≅ 𝒪`.
- `R = 𝒪_X[T]` with `T` of degree `2`: `W = 𝔾_{m,X}` with `t·T = t²T`, and `𝒫roj_X(R) = Bμ_{2,X}`
  (0.4), not `X`; SchemeAndStackFoundations §0.3 (Checks) finds `relativeProj` of the same algebra
  equal to `X`, so the two constructions differ exactly by stabilisers.

### 1.2 Charts, stabilisers and separation

Prove, for `X = Spec B` affine and `f ∈ R_d` homogeneous with `d ≥ 1` (Abramovich–Temkin–Włodarczyk,
§3.5; Quek, proof of Lemma 4.1):

- the open substack `D₊(f) = [Spec R_f/𝔾_m]` is isomorphic to `[Spec(R_f/(f − 1))/μ_d]` (0.4, with
  `a = d` of infinite order in `ℤ`); `D₊(f) ∩ D₊(g) = D₊(fg)`, and the `D₊(f_i)` cover `𝒫roj_X(R)` when
  `R₊` lies in the radical of the ideal generated by the `f_i`;
- the stabiliser of a geometric point `w` of `W` over an algebraically closed field is `μ_e`, where `e`
  is the greatest common divisor of the degrees `n ≥ 1` for which some element of `R_n` does not vanish
  at `w`; these stabilisers are linearly reductive, and when `R` is a finitely presented `B`-algebra
  `𝒫roj_X(R)` is tame over `X` (SchemeAndStackFoundations §1.23's `IsTame`, defined for stacks locally of
  finite presentation with finite inertia; the inertia is finite by the last item);
- if `R₊` is generated, locally on `X`, by homogeneous elements whose degrees are invertible on `X`,
  then `𝒫roj_X(R)` is Deligne–Mumford (SchemeAndStackFoundations §1.21: the stabilisers are étale),
  since `e` divides the degree of a generator not vanishing at `w`;
- the diagonal of `𝒫roj_X(R) → X` is finite, so `𝒫roj_X(R)` is separated over `X`: over the
  `𝔾_m²`-torsor, `D₊(fg) → D₊(f) ×_X D₊(g)` is `Spec R_{fg}[s, s⁻¹] → Spec R_f ⊗_B R_g`, finite because
  `s^{d}` and `s^{−d′}` are images (`d′ = deg g`) (the route of Quek–Rydh, Proposition 1.6.1 (i)).

*Needs:* 1.1; 0.3, 0.4; SchemeAndStackFoundations §§1.19–1.21, 1.23.

**Checks.**
- `R = ℤ[x₀, x₁]` with degrees `1, 2`: on `D₊(x₁) = [Spec ℤ[x₀]/μ₂]`, `ζ·x₀ = ζx₀`, the point `x₀ = 0` has
  stabiliser `μ₂`, and over `𝔽₂` the stack is not Deligne–Mumford there (SchemeAndStackFoundations
  §1.21, Checks: `μ_p` in characteristic `p`).
- A stabiliser is computed from all nonvanishing degrees, not from one: for degrees `2, 3`, at a point
  where both coordinates are nonzero the stabiliser is `μ₁`, trivial.

### 1.3 Comparison with Proj

Let `Proj_X(R)` be Tau Ceti's `CategoryTheory.CommMon.relativeProj`. Prove:

- the `𝔾_m`-invariant affine morphism `W → Proj_X(R)` (on charts `Spec R_f → Spec (R_f)₀`) induces
  `𝒫roj_X(R) → Proj_X(R)`, a coarse moduli space (SchemeAndStackFoundations §1.23) whose formation
  commutes with every base change `X′ → X` (Quek–Rydh, Proposition 1.6.1 (iii), with its route): on
  `D₊(f)` it is `[Spec(R_f/(f − 1))/μ_d] → Spec (R_f)₀`, the quotient of 0.3, because the degree-zero
  part of the `ℤ/d`-graded ring `R_f/(f − 1)` is `(R_f)₀` (multiplication by `f` identifies `(R_f)_a`
  with `(R_f)_{a+d}`), and coarse moduli spaces glue over an open cover of the target;
- `𝒫roj_X(R) → Proj_X(R)` is an isomorphism exactly when every geometric stabiliser is trivial, in
  particular when `R` is generated by `R₁` over `R₀`, and then `𝒪(1)` corresponds to Tau Ceti's
  `relativeProjTwistingSheaf 1` (Abramovich–Temkin–Włodarczyk, §3.1; Quek, §4.1 (b));
- for `d ≥ 1`, `Proj_X(R)` is also the coarse space of the stack-theoretic Proj of the Veronese algebra
  `R^{(d)} = ⊕_n R_{dn}`, through the Veronese invariance of the relative Proj (StableReduction §2.5;
  SchemeAndStackFoundations §0.3, `relativeProj_veronese`; Tau Ceti
  `CategoryTheory.CommMon.relativeProjVeroneseIso`, over `X` by
  `CategoryTheory.CommMon.relativeProjVeroneseIso_hom_relativeProjToBase`).

*Needs:* 1.1, 1.2; 0.3; SchemeAndStackFoundations §§0.3, 1.23 (with
§1.26);
StableReduction §2.5;
Tau Ceti `CategoryTheory.CommMon.relativeProj`, `relativeProjToBase`, `relativeProjTwistingSheaf`,
`CategoryTheory.CommMon.relativeProjVeroneseIso`,
`CategoryTheory.CommMon.relativeProjVeroneseIso_hom_relativeProjToBase`.

**Checks.**
- `R = 𝒪_X[T]` with `T` of degree `2`: the coarse space of `Bμ_{2,X}` is `X = Proj_X(R)`, and the
  comparison is not an isomorphism; `R` is not generated in degree one.
- `R = 𝒪_X[x₀, …, x_n]` in degree `1`: `𝒫roj_X(R) = ℙⁿ_X = Proj_X(R)`.

### 1.4 Base change, properness and functoriality

Prove:

- for every morphism of schemes `g : X′ → X`, `𝒫roj_{X′}(g^*R) ≅ 𝒫roj_X(R) ×_X X′` compatibly with `𝒪(1)`
  (Quek, §4.1 (e)): relative Spec commutes with base change, and `V(R₊)` pulls back to `V((g^*R)₊)`;
- if `X` is locally Noetherian and `R` is, locally on `X`, a finitely generated `𝒪_X`-algebra with
  coherent homogeneous components, then `𝒫roj_X(R) → X` is proper (`IsProperStack`,
  SchemeAndStackFoundations §1.20) (Abramovich–Temkin–Włodarczyk, §3.1; Quek, §4.1 (d)). Route: it is
  separated (1.2) and of finite type; the coarse map is universally closed, being integral on the
  charts of 1.3 (a homogeneous element `b` of `ℤ/d`-degree satisfies `b^d ∈` degree zero); and
  `Proj_X(R) → X` is proper (SchemeAndStackFoundations §0.3, Tau Ceti `isProper_relativeProjToBase`,
  `R₀` being finite over `𝒪_X`);
- a graded homomorphism `ψ : R → S` with `S₊` in the radical of `ψ(R₊)S` induces an affine morphism
  `𝒫roj_X(S) → 𝒫roj_X(R)` over `X` pulling `𝒪(1)` back to `𝒪(1)`, a closed immersion when `ψ` is
  surjective, and finite when `R`, `S` are finitely generated and `R₀ → S₀` is finite (the route of
  Quek–Rydh, Proposition 1.6.1 (vi)).

*Needs:* 1.1–1.3; SchemeAndStackFoundations §§0.3, 1.20; StableReduction §2.5 (base change of the
relative Proj); Tau Ceti `isProper_relativeProjToBase`,
relative Spec base change.

**Checks.**
- The coherence of `R₀` is needed: `R = k[u, z]` over `X = Spec k`, `u` of degree `0` and `z` of degree
  `1`, gives `𝒫roj_X(R) = Spec k[u] = 𝔸¹_k`, not proper over `k`.
- Base change along a closed point: for `R = 𝒪_{𝔸¹}[T]`, `T` of degree `2`, the fibre over `0` is
  `Bμ_{2,k}`.

### 1.5 Over an algebraic stack

Let `𝒳` be an algebraic stack and `R` an `ℕ`-graded quasi-coherent `𝒪_𝒳`-algebra (SchemeAndStackFoundations
§§1.22, 1.27, `Stacks.GradedQCohAlg`: such an algebra assigns to each object `x ∈ 𝒳(T)` over a scheme a
graded quasi-coherent `𝒪_T`-algebra `x^*R`, with pullback isomorphisms satisfying the cocycle
condition). Define `𝒫roj_𝒳(R)` by the functor of points of 1.1: its objects over a scheme `T` are
triples `(x, L, φ)` with `x ∈ 𝒳(T)` and `(L, φ)` a pair for `x^*R` as in 1.1, and its morphisms are
morphisms of `𝒳` with compatible isomorphisms of `L` (Quek, §4.1, for a base that is an algebraic
stack; Abramovich–Temkin–Włodarczyk, opening of §2 and §3, by étale descent). Prove:

- for every `x : T → 𝒳` from a scheme, `𝒫roj_𝒳(R) ×_𝒳 T ≃ 𝒫roj_T(x^*R)` (the 2-fibre product of
  SchemeAndStackFoundations §1.18);
- `𝒫roj_𝒳(R)` is an algebraic stack. Route: for a smooth atlas `U → 𝒳`, the composite
  `W_U → 𝒫roj_U(R_U) → 𝒫roj_𝒳(R)` is smooth and surjective, `W_U ×_{𝒫roj_𝒳(R)} W_U` is computed over
  `U ×_𝒳 U` by the first item and is an algebraic space, and SchemeAndStackFoundations §1.20's
  `stack_presentation` applies to the resulting smooth groupoid;
- base change along every morphism of algebraic stacks; separatedness; properness over a locally
  Noetherian `𝒳` when `R` is finitely generated with coherent components; and the Deligne–Mumford
  property when `𝒳` is Deligne–Mumford and the degrees of local homogeneous generators of `R₊` are
  invertible. Each property is checked after the smooth base change `U → 𝒳` and 1.2, 1.4
  (SchemeAndStackFoundations §1.20, `SmoothLocal`, `IsProperStack.baseChange`).

*Needs:* 1.1–1.4; SchemeAndStackFoundations §§1.18–1.21, §1.22, §1.27.

**Checks.**
- For `𝒳 = B𝔾_m` over a field and `R = Sym ℒ`, `ℒ` the invertible sheaf of the weight-one character
  placed in degree `1`, `𝒫roj_𝒳(R) → 𝒳` is an isomorphism: a lift of the object `M` of `𝒳(T)` is a
  pair `(L, φ₁ : M → L)` with `φ₁` nowhere vanishing, hence an isomorphism, and the automorphism group
  `𝔾_m` of `M` survives. A definition that forgot the arrows of `𝒳` would produce a point.

### Examples

- `𝒫roj` of `𝒪_X[x₀, …, x_n]` with degrees `w₀, …, w_n` is the weighted projective stack of Layer 2.
- For a Rees algebra the construction is the weighted blow-up of Layer 4.

### Dependencies

Layer 0; SchemeAndStackFoundations §§0.3, 1.13, 1.15, 1.18–1.23, 1.26, 1.27; StableReduction §2.5;
GroupSchemesOverABase §1.1;
EquivariantIntersectionTheory §§1.1, 1.4; Tau Ceti relative Spec and relative Proj. Within the
layer 1.1 → 1.2 → 1.3 → 1.4 → 1.5.

## Layer 2: weighted projective stacks and schemes

### 2.1 Definitions and functor of points

For `n ≥ 0` and positive integers `w = (w₀, …, w_n)`, grade `ℤ[x₀, …, x_n]` by giving `x_i` degree
`w_i` (Mathlib `MvPolynomial.weightedGradedAlgebra`). Define the *weighted projective stack*
`𝒫(w) = 𝒫roj_{Spec ℤ}` of this ring, which is `[(𝔸^{n+1} ∖ 0)/𝔾_m]` (the irrelevant locus is the
origin, so `W` is Tau Ceti's `TauCeti.puncturedAffineSpace`), and the *weighted projective scheme*
`P(w)`, Mathlib's `AlgebraicGeometry.Proj` of the same ring; over a scheme `S`, `𝒫_S(w)` and `P_S(w)`
are their base changes (1.4; Tau Ceti `AlgebraicGeometry.Proj.isPullback_baseChange`)
(Abramovich–Hassett, Definition 2.1.1). For a scheme `B` and a locally free `𝒪_B`-module of finite
rank `V = V_{w₁} ⊕ ⋯ ⊕ V_{w_m}` with distinct positive weights, define the *weighted projective bundle
stack* `𝒫_B(V) = 𝒫roj_B(Sym V)`, where `Sym^k V_{w_i}` is placed in degree `k w_i` (Abramovich–Hassett,
Definition 2.1.2). Prove that `𝒫_B(V)` represents, over `T → B`, the groupoid of an invertible `L` on
`T` with homomorphisms `φ_i : V_{w_i} ⊗ 𝒪_T → L^{⊗w_i}` that do not vanish simultaneously at any point,
with isomorphisms of `L` compatible with the `φ_i` (Abramovich–Hassett, Lemma 2.1.3), from 1.1 and the
universal property of the symmetric algebra; for `𝒫_S(w)` these are an invertible `L` with sections
`s_i ∈ Γ(T, L^{⊗w_i})` without common zero. *Needs:* 1.1, 1.4; Mathlib
`MvPolynomial.weightedHomogeneousSubmodule`, `MvPolynomial.weightedGradedAlgebra`,
`AlgebraicGeometry.Proj`; Tau Ceti `TauCeti.puncturedAffineSpace`,
`AlgebraicGeometry.Proj.isPullback_baseChange`, `TauCeti.AlgebraicGeometry.gradedRelativeSpec`.

**Checks.**
- `w = (1, …, 1)`: `𝒫(w) = P(w) = ℙⁿ_ℤ`, and the functor of points is that of projective space.
- `n = 0`, `w = (d)`: `𝒫(d) = Bμ_d`, while `P(d) = Spec ℤ`; the stack keeps the stabiliser that the
  scheme loses.

### 2.2 Coarse spaces, charts and representability

Prove:

- `P_S(w)` is the coarse moduli space of `𝒫_S(w)`, and `Proj_B(Sym V)` that of `𝒫_B(V)`
  (Abramovich–Hassett, text after Definition 2.1.1), by 1.3;
- the chart `D₊(x_i)` is `[𝔸ⁿ_S/μ_{w_i}]`, with `μ_{w_i}` acting on the coordinate `x_j`, `j ≠ i`,
  through the weight `w_j` modulo `w_i` (1.2);
- `𝒫_S(w) → S` is smooth of relative dimension `n` and proper (1.4), and Deligne–Mumford over the open
  subscheme of `S` where every `w_i` is invertible (1.2);
- over a nonempty `S`, `𝒫_S(w)` is an algebraic space exactly when every `w_i = 1`, and it has a
  nonempty open substack that is an algebraic space exactly when `gcd(w) = 1` (Abramovich–Hassett, text
  after Definition 2.1.1): the point where only `x_i` is nonzero has stabiliser `μ_{w_i}`, a nontrivial
  group scheme over every field when `w_i ≥ 2`, every stabiliser contains `μ_{gcd(w)}`, and the
  stabiliser is `μ_{gcd(w)}` where every coordinate is nonzero (1.2; SchemeAndStackFoundations §1.20,
  `setoid_criterion`);
- *Veronese invariance,* `exists_iso_weightedProj_smul`: for a ring `R`, an integer `d ≥ 1` and any
  `w ∈ ℕ^{n+1}` (positivity of the weights is not used here), there is an isomorphism
  `P_R(d w) ≅ P_R(w)` of schemes over `Spec R`, where `P_R(w)` is Mathlib's `AlgebraicGeometry.Proj` of
  `R[x₀, …, x_n]` graded by `MvPolynomial.weightedHomogeneousSubmodule R w`, over `Spec R` through Tau
  Ceti's `AlgebraicGeometry.Proj.toSpecCoeff`; by base change (1.4) the same holds over every scheme
  `S` (Abramovich–Hassett, text after Definition 2.1.1). Route: the two gradings have the same
  homogeneous elements, those of degree `m` for `d w` being those of degree `m/d` for `w` when `d ∣ m`,
  and `0` otherwise, so the grading by `w` is the `d`-th Veronese subring of the grading by `d w`,
  regraded, and `Proj` does not change under passage to a Veronese subring (StableReduction §2.5;
  SchemeAndStackFoundations §0.3, `relativeProj_veronese`, over the affine base; Tau Ceti
  `AlgebraicGeometry.Proj.veroneseIso`, over `Spec R` by
  `AlgebraicGeometry.Proj.veroneseIso_hom_toSpecCoeff`);
- the morphism `𝒫_S(d w) → 𝒫_S(w)`, `(L, (s_i)) ↦ (L^{⊗d}, (s_i))`, is a relative gerbe
  (AlgebraicModuliForArithmeticGeometry §4.1, `relativeGerbe`; Tau Ceti
  `CategoryTheory.Pseudofunctor.StrongTrans.IsRelativeGerbe`) whose relative inertia is `μ_d`, and it
  induces the isomorphism of coarse spaces above (Abramovich–Hassett, text after Definition 2.1.1); so,
  over a nonempty `S`, `𝒫_S(d w) ≇ 𝒫_S(w)` for `d ≥ 2`, the generic stabilisers being `μ_{d·gcd(w)}`
  and `μ_{gcd(w)}`.

*Needs:* 2.1; 1.2–1.4; SchemeAndStackFoundations §§0.3, 1.20, 1.21, and §1.23 through 1.3 for the
coarse spaces (with §1.26); StableReduction §2.5;
AlgebraicModuliForArithmeticGeometry §4.1; Mathlib `AlgebraicGeometry.Proj`,
`MvPolynomial.weightedHomogeneousSubmodule`; Tau Ceti `AlgebraicGeometry.Proj.toSpecCoeff`,
`AlgebraicGeometry.Proj.veroneseIso`, `AlgebraicGeometry.Proj.veroneseIso_hom_toSpecCoeff`.

**Checks.**
- `P(1, 2) ≅ ℙ¹`, through the Veronese subring `k[x₀², x₁]` of degree two, while `𝒫(1, 2)` has a
  `μ₂`-point at `x₀ = 0`.
- `P(2, 4) ≅ P(1, 2) ≅ ℙ¹`, and `𝒫(2, 4) → 𝒫(1, 2)` is a relative gerbe with relative inertia `μ₂`,
  not an isomorphism.
- The factor `d` of the Veronese invariance must be positive: for `d = 0` every variable has degree
  `0`, no element has positive degree and `Proj` is empty, while `P_R(w)` is not empty for `w`
  positive and `R ≠ 0` (it contains the point `x₁ = ⋯ = x_n = 0` of the chart `D₊(x₀)`).
- `P(1, 1, 2)` is the quadric cone, the image of `(x₀, x₁, x₂) ↦ (x₀², x₀x₁, x₁², x₂)` in `ℙ³`; its
  vertex is the image of the `μ₂`-point of `𝒫(1, 1, 2)`.

### 2.3 Cyclotomic stacks

Define a *cyclotomic stack* over a scheme `B` as a flat, separated algebraic stack `f : 𝒵 → B`, locally
of finite presentation, whose geometric stabilisers are all of the form `μ_n`
(Abramovich–Hassett, Definition 2.3.1). Prove:

- a closed substack `𝒵 ⊆ 𝒫_B(V)` that is flat and locally of finite presentation over `B` is
  cyclotomic, in particular `𝒫_B(V)` is (the claim of Abramovich–Hassett, §1.5, for substacks of
  weighted projective bundle stacks): a closed immersion is a monomorphism, so the stabilisers of `𝒵`
  are those of `𝒫_B(V)` at the same points, the `μ_e` of 1.2;
- cyclotomic stacks are tame (SchemeAndStackFoundations §1.23, `IsTame.geometric_fibres`: `μ_n` is
  linearly reductive);
- for `𝒵` as in the first item, the coarse space (the closed subscheme of `Proj_B(Sym V)` given on
  each chart by the degree-zero part) is flat over `B` and its formation commutes with every base
  change `B′ → B` (Abramovich–Hassett, Lemma 2.3.6, for these stacks): on a chart
  `𝒵 ∩ D₊(f) = [Spec C/μ_d]`, `d = deg f`, with `C` flat over `B`, and the degree-zero part of `C`
  is a direct summand (0.3).

*Needs:* 2.1, 2.2; 0.3; 1.2; SchemeAndStackFoundations §§1.20, 1.23 (with
§1.26 for the coarse space of the third item).

**Checks.**
- `Bμ_p` over `𝔽_p` is cyclotomic and not Deligne–Mumford; `B(ℤ/2)` over `𝔽₂` is not cyclotomic, its
  stabiliser being the étale group `ℤ/2`, not the infinitesimal `μ₂`.
- The closed substack `V(x₀) ⊆ 𝒫(1, 2)` over a field is `Bμ₂`: it is cyclotomic, with stabiliser `μ₂`.
- The rank of `V` must be finite: for `B = Spec k` and `V` free on countably many generators `x₁, x₂, …`
  of weight `1`, the chart `D₊(x₁)` of `𝒫roj_B(Sym V)` is `Spec k[x_i/x₁ : i ≥ 2]`, which is not of finite
  type over `k`, so this stack is not cyclotomic.

### Examples

- `𝒫(1, 1) = ℙ¹`, `𝒫(2) = Bμ₂`, and `𝒫(4, 6)`, whose coarse space is `P(4, 6) ≅ P(2, 3) ≅ ℙ¹`: over a field
  of characteristic not `2` or `3` its open complement of the zero locus of `4a³ + 27b²` is the moduli
  stack `M_{1,1}` of EquivariantIntersectionTheory §3.2.

### Dependencies

Layers 0 and 1; SchemeAndStackFoundations §§0.3, 1.20, 1.21, 1.23; StableReduction §2.5;
AlgebraicModuliForArithmeticGeometry §4.1; SchemeAndStackFoundations §1.23
(with §1.26); Mathlib weighted
gradings and `Proj`; Tau Ceti punctured affine space, the structure morphism and base change of
`Proj`. Within the layer 2.1 → 2.2 → 2.3.

## Layer 3: Rees algebras of filtrations

### 3.1 Rees algebras

Let `X` be a scheme. Define a *Rees algebra* on `X` as a family `n ↦ I_n`, `n ∈ ℕ`, of ideal sheaves
(Tau Ceti's `AlgebraicGeometry.Scheme.IdealSheafData`) with `I₀ = 𝒪_X`, `I_{n+1} ⊆ I_n` and
`I_m I_n ⊆ I_{m+n}`, such that on every affine open `U` the graded algebra `⊕ I_n(U) tⁿ ⊆ Γ(U, 𝒪_X)[t]`
(Tau Ceti's `TauCeti.coeffSubalgebra` of `n ↦ I_n(U)`) is a finitely generated `Γ(U, 𝒪_X)`-algebra
(Quek, Definition 2.5). It is *nonzero* when some `I_n`, `n ≥ 1`, is nonzero; the *zero* Rees algebra
has `I_n = 0` for `n ≥ 1` and the *unit* Rees algebra is `𝒪_X[t]`. Construct its graded quasi-coherent
algebra `I_•` (a Tau Ceti `GradedQuasicoherentAlgebra`, as `IdealSheafData.reesAlgebra` is for the
powers of one ideal) with its inclusion into `𝒪_X[t]`. Prove:

- every `I_n` is of finite type, and finite generation may be checked on the members of one affine
  open cover;
- `I ↦ (Iⁿ)_n` is a bijection from ideal sheaves of finite type onto the Rees algebras generated in
  degree one (Quek, text after Definition 2.5), with graded algebra Tau Ceti's
  `AlgebraicGeometry.Scheme.IdealSheafData.reesAlgebra`;
- for a morphism `g : X′ → X`, the image of `g^*I_•` in `𝒪_{X′}[t]` is a Rees algebra `I_•𝒪_{X′}` on `X′`,
  functorially in `g`; for flat `g`, `g^*I_• → I_•𝒪_{X′}` is an isomorphism.

*Needs:* Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData`, `IdealSheafData.reesAlgebra`,
`TauCeti.coeffSubalgebra`, `GradedQuasicoherentAlgebra`; Mathlib flatness of localizations and
base change.

**Checks.**
- On `𝔸¹_k = Spec k[x]`, `I_n = (x^{⌈n/2⌉})` is the Rees algebra generated by `xt` and `xt²`; it is not
  generated in degree one, since `I₂ = (x) ≠ (x²) = I₁²`.
- Finite generation is needed: `I_n = (x^{⌈√n⌉})` satisfies `I_{n+1} ⊆ I_n` and `I_m I_n ⊆ I_{m+n}`
  (`√m + √n ≥ √(m+n)`), but no Veronese subalgebra of it is generated in degree one (3.2 fails), so it
  is not finitely generated.

### 3.2 Veronese subalgebras

Prove that on a quasi-compact `X` there is `e ≥ 1` such that `I_{rd} = (I_d)^r` for every `r ≥ 1` and
every multiple `d` of `e`: on each affine of a finite affine cover this is Tau Ceti's
`TauCeti.GradedAlgebra.exists_grade_mul_eq_pow`, and a common multiple
serves all of them. Hence, for every positive multiple `d` of `e`, the `d`-th Veronese subalgebra
`⊕_r I_{rd} t^{rd}`, regraded, is the Rees algebra of the ideal `I_d`. *Needs:* 3.1; Tau Ceti
`TauCeti.GradedAlgebra.exists_grade_mul_eq_pow`.

**Checks.**
- For `I_n = (x^{⌈n/2⌉})`, `e = 2` works: `I_{2r} = (x^r) = (I₂)^r`, while `d = 1` fails.

### 3.3 Extended Rees algebras

Define the *extended Rees algebra* `I^ext = ⊕_{n∈ℤ} I_n tⁿ ⊆ 𝒪_X[t, t⁻¹]`, with `I_n = 𝒪_X` for `n ≤ 0`,
a `ℤ`-graded quasi-coherent algebra in the sense of 0.2, generated over `I_•` by `u = t⁻¹`. Prove:

- for a homogeneous local section `f = g tⁿ` with `g ∈ I_n` and `n ≥ 1`, the localizations
  `(I_•)_f` and `(I^ext)_f` coincide inside `𝒪_X[t, t⁻¹]_f`, because `t⁻¹ = (g t^{n−1})/f` and
  `g t^{n−1} ∈ I_•` by `I_n ⊆ I_{n−1}` (the route of Quek–Rydh, Remark 3.2.4);
- `I^ext/(u) ≅ ⊕_{n≥0} I_n/I_{n+1}`, the associated graded algebra of the filtration;
- for `I_n = Iⁿ` this is GroebnerGeometry §4.2's extended Rees ring `R[It, t⁻¹]`, and for the filtration
  `F^n = I_n` of `𝒪_X` it is DerivedDeRhamCohomology §1.16's Rees module with the grading reversed
  (their `F^i` sits in degree `−i` and their `t` is our `u`); for monomial Rees algebras it is the
  algebra of Abramovich–Quek, Remark 3.5.

*Needs:* 3.1; 0.2; GroebnerGeometry §4.2; DerivedDeRhamCohomology §1.16; Mathlib `LaurentPolynomial`.

**Checks.**
- The zero Rees algebra has `I^ext = 𝒪_X[u]` and the unit Rees algebra `𝒪_X[t, t⁻¹]`.
- The identity of localizations needs `n ≥ 1`: for `f = 1 ∈ I₀`, `(I_•)_1 = I_•` does not contain `t⁻¹`.
- For `I_n = (x^{⌈n/2⌉})` on `k[x]`: `I^ext = k[u, x′]` with `x′ = xt²` of degree `2`, since `xt = x′u` and
  `x = x′u²`.

### 3.4 Integral closure in 𝒪_X[t]

Let `R ⊆ 𝒪_X[t]` be a quasi-coherent graded subalgebra with `R₀ = 𝒪_X` and `R_{n+1} ⊆ R_n` (in each
degree). Prove:

- its integral closure `R̄` in `𝒪_X[t]`, computed on affine opens, is a quasi-coherent graded
  subalgebra with the same two properties: on affines it is graded
  (IntegralClosureOfIdealsAndReductionsPartII §6.1 for `ℕ`), it commutes with localization (Mathlib
  `IsLocalization.integralClosure`), and if `f t^{n+1}` is integral over `R` then so is `f tⁿ`
  (divide an equation by powers of `t`, using `R_{i(n+1)} ⊆ R_{in}`);
- when `R` is the Rees algebra of an ideal `I`, `R̄_n = (Iⁿ)‾`, the closure in the sense of
  IntegralClosureOfIdealsAndReductionsPartII §6.2;
- if `X` is locally Noetherian, reduced and Nagata (SchemeAndStackFoundations §0.20) and `R` is a Rees
  algebra, then `R̄` is a Rees algebra, finite over `R` (IntegralClosureOfIdealsAndReductionsPartII
  §11.4);
- for a smooth morphism `g : X′ → X`, `(R𝒪_{X′})‾ = R̄𝒪_{X′}` (Mathlib
  `TensorProduct.toIntegralClosure_bijective_of_smooth`; IntegralClosureOfIdealsAndReductionsPartII
  §6.7 for ideals).

*Needs:* 3.1; IntegralClosureOfIdealsAndReductionsPartII §§5.2, 6.1, 6.2, 6.7, 11.4;
SchemeAndStackFoundations §0.20; Mathlib `integralClosure`, `IsLocalization.integralClosure`,
`TensorProduct.toIntegralClosure_bijective_of_smooth`, `Polynomial.isIntegral_iff_isIntegral_coeff`.

**Checks.**
- Reducedness is needed for finiteness: on `Spec k[ε]/(ε²)` the zero Rees algebra has closure
  containing `εtⁿ` for every `n`, which is not finitely generated
  (IntegralClosureOfIdealsAndReductionsPartII §11.4, Checks).
- The Rees algebra of `(x², y²)` on `𝔸²_k` is not integrally closed: `xy·t` lies in its closure.

### 3.5 Rees algebras on algebraic stacks

For an algebraic stack `𝒳`, define a Rees algebra on `𝒳` as an `ℕ`-graded quasi-coherent
`𝒪_𝒳`-algebra `I_•` (SchemeAndStackFoundations §§1.22, 1.27) with a
graded homomorphism to `𝒪_𝒳[t]` whose pullback along every smooth morphism `U → 𝒳` from a scheme is
injective with image a Rees algebra on `U` (3.1); by the flat case of 3.1 this is a family of Rees
algebras on the smooth scheme points, compatible under smooth pullback. The integral closure of 3.4
descends along smooth morphisms by its last item. *Needs:* 3.1, 3.4; SchemeAndStackFoundations
§§1.19, 1.22, 1.27.

### Examples

- The weighted monomial filtrations of Layer 6, the Rees algebras `R_γ` of idealistic exponents of
  Layer 5, and the monomial Rees algebras of 4.6.

### Dependencies

Tau Ceti ideal sheaves, Rees algebras and Veronese subalgebras; IntegralClosureOfIdealsAndReductionsPartII
§§5.2, 6.1, 6.2, 6.7, 11.4; GroebnerGeometry §4.2; DerivedDeRhamCohomology §1.16;
SchemeAndStackFoundations §§0.20, 1.19, 1.22, 1.27; Layer 0 (0.2). Within the layer, 3.1 comes first and
3.5 last.

## Layer 4: weighted blow-ups along Rees algebras

### 4.1 Definition and exceptional divisor

For a Rees algebra `I_•` on a scheme `X`, define the *weighted blow-up* `Bl_{I_•}X = 𝒫roj_X(I_•) → X`
(Quek, §4.2; Abramovich–Temkin–Włodarczyk, Definition 3.3.1 (2), for the algebra of a valuative
`ℚ`-ideal). Prove:

- the inclusions `I_{n+1} ⊆ I_n` give an injection `𝒪(1) → 𝒪` whose image is the ideal of an effective
  Cartier divisor `E`, the *exceptional divisor* (Quek, §4.1 (c)); on the chart `D₊(g tⁿ)` its ideal is
  generated by `u = t⁻¹` (3.3);
- `I_1^n ⊆ I_n ⊆ I_1`, so `V(I_n) = V(I₁)` for `n ≥ 1`, `E` is set-theoretically the preimage of `V(I₁)`,
  and `Bl_{I_•}X → X` is an isomorphism over `X ∖ V(I₁)`, where `I_•` is the unit Rees algebra;
- the zero Rees algebra gives the empty stack and the unit Rees algebra gives `X`.

*Needs:* 1.1, 1.2; 3.1, 3.3.

**Checks.**
- On `𝔸¹_k`, `I_n = (x^{⌈n/2⌉})` gives `Bl_{I_•}𝔸¹ = [𝔸¹_u/μ₂]` with `x = u²`, the square root stack of
  `𝔸¹` along `0` (SchemeAndStackFoundations §1.21, Checks): `E = V(u)` and `2E = V(x)`, while the
  ordinary blow-up of the Cartier divisor `V(x)` is `𝔸¹` itself.
- Blowing up the zero Rees algebra gives `∅`, not `X`.

### 4.2 The extended presentation

Prove that, for every Rees algebra, `Bl_{I_•}X ≅ [(Spec_X I^ext ∖ V(I^ext₊))/𝔾_m]` over `X`, with
`I^ext₊` the ideal generated by the homogeneous local sections of positive degree, `𝔾_m` acting through
the `ℤ`-grading (0.2), and `E` the image of `V(u)` (Quek–Rydh, Remark 3.2.4; Abramovich–Quek, Remark
3.5, for monomial Rees algebras). Route: the homogeneous sections of positive degree of `I_•` and of
`I^ext` are the same, so both open subschemes are covered by the same `D(f)`, on which the two
localizations agree (3.3). *Needs:* 3.3; 1.1; 0.2.

**Checks.**
- Unit Rees algebra: `I^ext = 𝒪_X[t, t⁻¹]`, `V(I^ext₊) = ∅` and `[𝔾_{m,X}/𝔾_m] = X`.
- Zero Rees algebra: `I^ext₊ = 0` and the presentation is empty.

### 4.3 The ideal case

Prove that for an ideal sheaf `I` of finite type, the weighted blow-up of the Rees algebra of `I` is
Tau Ceti's blow-up `AlgebraicGeometry.Scheme.IdealSheafData.blowup`, over `X` (1.3, generation in
degree one), with `E` the divisor of
`AlgebraicGeometry.Scheme.IdealSheafData.isEffectiveCartier_comap_blowupToBase` (Quek, §4.2;
Abramovich–Temkin–Włodarczyk, §3.2). *Needs:* 1.3, 4.1; 3.1; Tau Ceti
`AlgebraicGeometry.Scheme.IdealSheafData.blowup`, `IdealSheafData.blowupToBase`,
`IdealSheafData.isEffectiveCartier_comap_blowupToBase`.

**Checks.**
- `I = (x, y)` on `𝔸²_k`: the weighted blow-up is `Bl₀𝔸²`, a scheme, with no nontrivial stabiliser.

### 4.4 Properness and base change

Prove:

- if `X` is locally Noetherian, `Bl_{I_•}X → X` is proper (1.4: the `I_n` are coherent and `R₀ = 𝒪_X`)
  (Quek, §4.1 (d));
- for every morphism `g : X′ → X`, `Bl_{I_•}X ×_X X′ ≅ 𝒫roj_{X′}(g^*I_•)`, which contains
  `Bl_{I_•𝒪_{X′}}X′` as the closed substack of the surjection `g^*I_• → I_•𝒪_{X′}` (1.4); for flat `g` the
  two agree, so the weighted blow-up commutes with flat base change (Quek, §4.1 (e);
  Abramovich–Temkin–Włodarczyk, the note after Definition 3.3.1);
- for a closed subscheme `Z ⊆ X`, define its *strict transform* as `Bl_{I_•𝒪_Z}Z`, a closed substack of
  `Bl_{I_•}X` by the previous item; it is the scheme-theoretic closure of the preimage of `Z ∖ V(I₁)`,
  because its own exceptional divisor (4.1 for `Z`) is effective Cartier (Abramovich–Quek, Remark 2.21,
  for monomial algebras; for the Rees algebra of an ideal it is the strict transform of
  SchemeAndStackFoundations §4.11, and both this item and the flat case of the previous one are Tau
  Ceti's `AlgebraicGeometry.Scheme.IdealSheafData.ker_blowupMap` and
  `AlgebraicGeometry.Scheme.IdealSheafData.isPullback_blowupMap_of_flat`).

*Needs:* 4.1, 4.2; 1.4; 3.1; SchemeAndStackFoundations §4.11 (for the comparison of strict transforms
only).

**Checks.**
- Base change needs flatness: for `X = 𝔸²_k`, the Rees algebra of `(x, y)` and the closed immersion
  `g` of the line `y = 0`, `𝒫roj(g^*I_•) = Bl₀𝔸² ×_{𝔸²} V(y)` is the total transform of the line, its
  strict transform together with the exceptional `ℙ¹`, while `Bl_{I_•𝒪_{X′}}X′ = Bl_{(x)}𝔸¹ = 𝔸¹` is
  the strict transform alone.

### 4.5 Coarse spaces

Prove first the affine form, `exists_proj_coeffSubalgebra_iso_proj_reesAlgebra`. Let `A` be a ring and
`(I_n)_{n∈ℕ}` a family of ideals with `I₀ = A` and `I_m I_n ⊆ I_{m+n}` whose algebra
`⊕ I_n tⁿ ⊆ A[t]` (Tau Ceti's `TauCeti.coeffSubalgebra`) is finitely generated over `A`; the
decreasing condition of a Rees algebra is not used. Then there is `e ≥ 1` such that, for every
positive multiple `d` of `e`, `Proj(⊕ I_n tⁿ)` is isomorphic over `Spec A` to `Proj A[I_d t]`, the
blow-up of `Spec A` along `I_d`, both algebras graded by the power of `t` (Tau Ceti's
`TauCeti.coeffSubalgebra.grade` and `reesAlgebra.grade`). Route: Tau Ceti's
`TauCeti.GradedAlgebra.exists_grade_mul_eq_pow` gives `e` with `I_{rd} = (I_d)^r` for every `r ≥ 1`
and every multiple `d` of `e` (3.2 in ring form), so that the `d`-th Veronese subring of `⊕ I_n tⁿ`,
regraded, is `A[I_d t]`; and `Proj` does not change under passage to a Veronese subring
(StableReduction §2.5; SchemeAndStackFoundations §0.3, over the affine base; Tau Ceti
`AlgebraicGeometry.Proj.veroneseIso`, over `Spec A` by
`AlgebraicGeometry.Proj.veroneseIso_hom_toSpecCoeff`).

Then prove that if `X` is quasi-compact and `e` is as in 3.2, for every positive multiple `d` of `e`
the classical weighted blow-up `Proj_X(I_•)` is the blow-up of `X` along `I_d`, and that it is the
coarse moduli space of `Bl_{I_•}X` relative to `X`. Route: by 1.3 the coarse space is `Proj_X(I_•)`,
which is `Proj_X` of the `d`-th Veronese subalgebra (StableReduction §2.5; SchemeAndStackFoundations
§0.3, `relativeProj_veronese`; Tau Ceti `CategoryTheory.CommMon.relativeProjVeroneseIso`, over `X` by
`CategoryTheory.CommMon.relativeProjVeroneseIso_hom_relativeProjToBase`), the Rees algebra of `I_d`
(3.2), whose `Proj` is Tau Ceti's blow-up (4.3); on an affine `X` this is the affine form above.
Abramovich–Quek, Remark 3.11, and
Abramovich–Temkin–Włodarczyk, §3.4 (coarse space of a weighted blow-up), are instances. *Needs:* 1.3
(for the coarse space only); 3.2; 4.3; SchemeAndStackFoundations §0.3; StableReduction §2.5;
SchemeAndStackFoundations §1.23 through 1.3, for the coarse space only
(with §1.26); Tau Ceti `TauCeti.coeffSubalgebra`,
`TauCeti.coeffSubalgebra.grade`, `reesAlgebra.grade`,
`TauCeti.GradedAlgebra.exists_grade_mul_eq_pow`, `AlgebraicGeometry.Proj.toSpecCoeff`,
`AlgebraicGeometry.Proj.veroneseIso`, `AlgebraicGeometry.Proj.veroneseIso_hom_toSpecCoeff`,
`CategoryTheory.CommMon.relativeProjVeroneseIso`,
`CategoryTheory.CommMon.relativeProjVeroneseIso_hom_relativeProjToBase`.

**Checks.**
- For `I_n = (x^{⌈n/2⌉})` on `𝔸¹`, `e = 2` and the coarse space of `[𝔸¹_u/μ₂]` is `Bl_{(x)}𝔸¹ = 𝔸¹`, with
  coordinate `x = u²`.
- The degree `d` must satisfy the Veronese condition: for the weighted monomial filtration of 6.1 with
  weights `(1, 2)` on `𝔸²_k`, `I_m = (x^a y^b : a + 2b ≥ m)`, so `I₁ = (x, y)`, `I₂ = (x², y)` and
  `I_{2r} = (x², y)^r`, while `I₂ ≠ I₁²`; the coarse space is the classical weighted blow-up
  `Bl_{(x², y)}𝔸²`, singular at one point of the exceptional curve, not `Bl_{I₁}𝔸² = Bl₀𝔸²`.
- The multiple must be positive: for the Rees algebra `I_n = (x, y)ⁿ` on `𝔸²_k`, `e = 1`, and every
  `d ≥ 1` gives `Bl_{(x, y)^d}𝔸² = Bl₀𝔸²`, the coarse space; `d = 0` would give the blow-up along
  `I₀ = 𝒪`, which is `𝔸²` itself.

### 4.6 Monomial Rees algebras on affine space

Let `A` be a ring and `𝔞_•` a Rees algebra on `𝔸ⁿ_A = Spec A[x₁, …, x_n]` whose ideals `𝔞_m` are
spanned by monomials; let `ℓ ≥ 1` be such that, with `P` the Newton polyhedron of `𝔞_ℓ`
(IntegralClosureOfIdealsAndReductionsPartII §6.4, the convex hull of the exponents of its
monomials), `𝔞_m` is spanned by the monomials `x^b` with `b ∈ (m/ℓ)P` for every `m ≥ 1` (the *monomial
closure* of the algebra generated by `𝔞_ℓ t^ℓ`, written `𝔞^{1/ℓ}` for any monomial ideal `𝔞` with
the same Newton polyhedron as `𝔞_ℓ`; over a field these are exactly the integrally closed monomial
Rees algebras, by IntegralClosureOfIdealsAndReductionsPartII §6.4). Prove (Abramovich–Quek,
Definition 3.4, §3.1.1, Remark 3.5):

- the charts `D₊(x^v t^ℓ)`, `v` ranging over the vertices of `P`, cover `Bl_{𝔞_•}𝔸ⁿ_A`;
- on each chart `t⁻¹ = (x^v t^{ℓ−1})·(x^v t^ℓ)⁻¹` lies in the localization, since
  `x^v ∈ 𝔞_ℓ ⊆ 𝔞_{ℓ−1}` (3.3), with no use of integral closedness, and `E = V(t⁻¹)` there (4.2);
- the stabilisers on `D₊(x^v t^ℓ)` are subgroups of `μ_ℓ`, so `Bl_{𝔞_•}𝔸ⁿ_A` is Deligne–Mumford over
  `A[1/ℓ]` (1.2).

*Needs:* 4.1, 4.2; 3.3; 1.2; IntegralClosureOfIdealsAndReductionsPartII §6.4.

**Checks.**
- `𝔞_• = (x, y)^{1/1}` (`ℓ = 1`, `P` with vertices `(1, 0)`, `(0, 1)`): the two charts of `Bl₀𝔸²`.
- For `𝔞_• = (x², y³)^{1/6}`, the monomial closure of the algebra generated by `(x², y³)t⁶` (`ℓ = 6`,
  `P` the polyhedron `3a + 2b ≥ 6`, so `𝔞₆ = (x², xy², y³)`, not `(x², y³)`: `xy²` has `3 + 4 ≥ 6`), the
  vertices `(2, 0)` and `(0, 3)` give the charts `[𝔸²/μ₃]` and `[𝔸²/μ₂]` of the weighted blow-up with
  weights `(3, 2)` (6.1).

### 4.7 Over an algebraic stack

For a Rees algebra `I_•` on an algebraic stack `𝒳` (3.5), define `Bl_{I_•}𝒳 = 𝒫roj_𝒳(I_•)` (1.5). Prove
that its base change along a smooth morphism `U → 𝒳` from a scheme is `Bl_{I_•𝒪_U}U` (4.4), that the
exceptional divisors `E` of 4.1 descend to an effective Cartier divisor, and that `Bl_{I_•}𝒳 → 𝒳` is
proper over a locally Noetherian `𝒳` and an isomorphism away from `V(I₁)`; for an ideal sheaf of finite
type on `𝒳` this is the blow-up of an algebraic stack along it (Quek, §4.1 for a stack base;
Abramovich–Temkin–Włodarczyk, opening of §3, on Deligne–Mumford stacks). *Needs:* 1.5; 3.5; 4.1–4.4.

### 4.8 Strict transforms over an algebraic stack

Let `I_•` be a Rees algebra on an algebraic stack `𝒳` (3.5). For a morphism `f : 𝒳′ → 𝒳` of algebraic
stacks, let `I_•𝒪_{𝒳′}` be the image of the graded homomorphism `f^*I_• → 𝒪_{𝒳′}[t]`, taken in
`Stacks.QCoh 𝒳′` (SchemeAndStackFoundations §1.22) as StackPointsAndResidualGerbes §0.4 takes `ℐ·𝒪_𝒴`,
and `ψ : f^*I_• → I_•𝒪_{𝒳′}` the surjection onto it. For a closed substack `i : 𝒵 → 𝒳`
(StackPointsAndResidualGerbes §0.3), define the *strict transform* of `𝒵` as `Bl_{I_•𝒪_𝒵}𝒵` (4.7). Prove:

- `I_•𝒪_{𝒳′}` is a Rees algebra on `𝒳′` (3.5); when `𝒳` and `𝒳′` are schemes it is the Rees algebra
  `I_•𝒪_{𝒳′}` of 3.1, for flat `f` the surjection `ψ` is an isomorphism, and
  `(I_•𝒪_{𝒳′})𝒪_{𝒳″} = I_•𝒪_{𝒳″}` for every morphism `𝒳″ → 𝒳′` of algebraic stacks;
- `Bl_{I_•}𝒳 ×_𝒳 𝒳′ ≃ 𝒫roj_{𝒳′}(f^*I_•)` contains `Bl_{I_•𝒪_{𝒳′}}𝒳′` as the closed substack of `ψ`, so
  that `Bl_{I_•𝒪_{𝒳′}}𝒳′ ≃ Bl_{I_•}𝒳 ×_𝒳 𝒳′` for flat `f`; when `𝒳` and `𝒳′` are schemes this is the
  second item of 4.4;
- the strict transform of `𝒵` is a closed substack of `Bl_{I_•}𝒳` through the closed immersions
  `Bl_{I_•𝒪_𝒵}𝒵 → Bl_{I_•}𝒳 ×_𝒳 𝒵 → Bl_{I_•}𝒳`, its exceptional divisor (4.7) is
  `E ×_{Bl_{I_•}𝒳} Bl_{I_•𝒪_𝒵}𝒵`, and when `𝒳` is a scheme it is the strict transform of 4.4;
- strict transforms commute with flat base change: for a flat morphism `g : 𝒳′ → 𝒳` of algebraic stacks
  and `𝒵′ = 𝒵 ×_𝒳 𝒳′`, under `Bl_{I_•𝒪_{𝒳′}}𝒳′ ≃ Bl_{I_•}𝒳 ×_𝒳 𝒳′` the strict transform of `𝒵′` for the
  Rees algebra `I_•𝒪_{𝒳′}` is `Bl_{I_•𝒪_𝒵}𝒵 ×_𝒳 𝒳′`. In particular, for a smooth `U → 𝒳` from a scheme
  and `Z_U = 𝒵 ×_𝒳 U`, the pullback of the strict transform of `𝒵` to `Bl_{I_•𝒪_U}U` (4.7) is the strict
  transform of `Z_U` of 4.4, the scheme-theoretic closure of the preimage of `Z_U ∖ V(I₁𝒪_U)`.

Route: pullback along a flat morphism `g : 𝒳′ → 𝒳` of algebraic stacks is exact on `Stacks.QCoh`:
for a smooth atlas `U → 𝒳` and a smooth atlas `U′ → 𝒳′ ×_𝒳 U` from a scheme, `U′ → 𝒳′` is a smooth
atlas and `U′ → U` a flat morphism of schemes, and kernels and cokernels are computed on smooth
atlases (SchemeAndStackFoundations §1.22). So images commute with flat pullback, and they are
transitive along composites `𝒳″ → 𝒳′ → 𝒳`, pullback along any morphism of algebraic stacks carrying
a surjection to a surjection: on atlases `U′ → U` as above, now over an arbitrary morphism,
cokernels are computed on `U` and on `U′` (SchemeAndStackFoundations §1.22) and pullback of
quasi-coherent modules along the morphism of schemes `U′ → U` is right exact. For the first item,
let `V → 𝒳′` be smooth from a scheme, `U → 𝒳` a smooth atlas and `V′ → V ×_𝒳 U` étale and surjective
from a scheme (`V ×_𝒳 U` is an algebraic space, the diagonal of `𝒳` being representable by algebraic
spaces, SchemeAndStackFoundations §1.19). Then `V′ → V` is smooth and surjective, the pullback of
`I_•𝒪_{𝒳′} → 𝒪_{𝒳′}[t]` to `V` is injective, and its image pulls back to `V′` as `(I_•𝒪_U)𝒪_{V′}`, a
Rees algebra on `V′` (3.1). The conditions of 3.1 descend along the faithfully flat `V′ → V`:
`I₀ = 𝒪` and `I_{n+1} ⊆ I_n` because faithfully flat pullback reflects inclusions of quasi-coherent
submodules, and finite generation over an affine open `V₀ ⊆ V` because finitely many affine opens of
the preimage of `V₀` have images covering `V₀`, and the finitely many homogeneous elements of `⊕
I_n(V₀)tⁿ` needed to write generators of its base change to the product `B` of the rings of those
affine opens generate a subalgebra whose cokernel vanishes after the faithfully flat `⊗ B`. The
graded algebra structure of `I_•𝒪_{𝒳′}` is the quotient one, and `f^*I_• → 𝒪_{𝒳′}[t]` factors
through it as a graded homomorphism: the kernel of `ψ` is an ideal of `f^*I_•` on every smooth `V →
𝒳′` from a scheme, where `ψ` maps onto a subalgebra of `𝒪_V[t]`, and for a scheme point `x : T → 𝒳′`
the kernel of `x^*ψ` is the image of the pullback of the kernel of `ψ`, an ideal because it is one
after a smooth surjective `T′ → T` from a scheme over which `x` factors through a smooth atlas of
`𝒳′`. For the second item, `Bl_{I_•}𝒳 ×_𝒳 𝒳′ ≃ 𝒫roj_{𝒳′}(f^*I_•)` is the base change of 1.5, and `ψ`
gives `(x, L, φ) ↦ (x, L, φ ∘ x^*ψ)` on the functors of points of 1.5; after the smooth surjective
base change of the route of 1.5 to the scheme `W_{U′}` of a smooth atlas `U′ → 𝒳′`, this is the base
change of the closed immersion of 1.4 for the surjection `ψ` over `U′`, so it is a closed immersion
(StackPointsAndResidualGerbes §0.3, locality on the target). For the third item, compose with the
base change of `i`; the injection `𝒪(1) → 𝒪` of 4.1 comes from the inclusions `I_{n+1} ⊆ I_n`, which
`ψ` respects, and 1.4 pulls `𝒪(1)` back to `𝒪(1)`, so the ideal of `E` generates that of the
exceptional divisor of `Bl_{I_•𝒪_𝒵}𝒵` (StackPointsAndResidualGerbes §0.4). For the fourth item,
`I_•𝒪_{𝒵′}` is the pullback of `I_•𝒪_𝒵` along `𝒵′ → 𝒵`, by exactness and transitivity, this morphism
being flat because, for the atlases `U′ → U` of the first sentence, `𝒵 ×_𝒳 U′ → 𝒵 ×_𝒳 U` is a base
change of the flat `U′ → U` between smooth atlases of `𝒵′ ×_𝒵 (𝒵 ×_𝒳 U)` and of `𝒵`, so the second
item for `𝒵′ → 𝒵` gives `Bl_{I_•𝒪_{𝒵′}}𝒵′ ≃ Bl_{I_•𝒪_𝒵}𝒵 ×_𝒵 𝒵′ = Bl_{I_•𝒪_𝒵}𝒵 ×_𝒳 𝒳′`, compatibly
with the closed immersions, all of which are defined on the functors of points of 1.5. For a scheme
`𝒳`, `Stacks.QCoh` is the category of quasi-coherent modules (SchemeAndStackFoundations §1.22,
`QCoh.ofSpaceEquiv`) and the `𝒫roj` of 1.5 is that of 1.1 (the first item of 1.5, with `x` the
identity), so each construction is the one of 3.1 and 4.4.

*Needs:* 1.4, 1.5; 3.1, 3.5; 4.1, 4.4, 4.7; SchemeAndStackFoundations §§1.19, 1.20, 1.22;
StackPointsAndResidualGerbes §§0.3, 0.4.

**Checks.**
- `𝒳 = 𝔸²_k` over a field, `I_•` the Rees algebra of `(x, y)` and `𝒵` the origin: `I_n𝒪_𝒵 = 0` for
  `n ≥ 1`, the zero Rees algebra, so the strict transform is empty (4.1), while
  `Bl_{I_•}𝒳 ×_𝒳 𝒵 = 𝒫roj_𝒵(i^*I_•)`, with `i^*I_n = 𝔪ⁿ/𝔪^{n+1}` for `𝔪 = (x, y)`, is the
  exceptional line `ℙ¹_k`;
  blowing up `i^*I_•` instead of its image gives the total transform.
- `𝒳 = [𝔸²_k/μ₂]` over a field `k` of characteristic `≠ 2`, with `ζ·(x, y) = (ζx, y)`, `I_•` the Rees
  algebra of the invariant ideal `(x, y)` and `𝒵 = [V(x)/μ₂] = 𝔸¹_y × Bμ₂` (`μ₂` acts trivially on
  `V(x)`): on the étale atlas `𝔸² → 𝒳` the strict transform pulls back to the line `x′ = 0` of the chart
  `x = x′y` of `Bl₀𝔸²`, on whose coordinate ring `k[y]` the group acts trivially, so the strict transform
  is `𝔸¹_y × Bμ₂`, mapping isomorphically onto `𝒵` and meeting `E` in `{0} × Bμ₂`; its coarse space
  `𝔸¹_y` loses the stabiliser `μ₂` that the strict transform keeps.

### Examples

- The root stack `[𝔸¹_u/μ_c]` (`x = u^c`) is the weighted blow-up of `I_n = (x^{⌈n/c⌉})`.
- `Bl₀𝔸ⁿ` is the weighted blow-up of the Rees algebra of the maximal ideal (weights all `1`).

### Dependencies

Layers 0, 1 and 3; Tau Ceti blow-ups along ideal sheaves; SchemeAndStackFoundations §§0.3, 1.19, 1.20,
1.22, 1.26, 4.11; StackPointsAndResidualGerbes §§0.3, 0.4; StableReduction §2.5;
IntegralClosureOfIdealsAndReductionsPartII §6.4. Within the layer 4.1 → 4.2 → 4.3 → 4.4 → 4.5, with
4.6 after 4.2, and 4.7 → 4.8 last.

## Layer 5: valuative ℚ-ideals and idealistic exponents

### 5.1 Valuative ℚ-ideals

Let `Y` be an integral Noetherian scheme with function field `K`. Its *Zariski–Riemann space* `ZR(Y)` is
AdicCoefficientsAndComparisonsPartII §PA.1.2's `RZ_K(Y)` for the generic point, a quasi-compact space
whose points are the valuation rings of `K` with a chosen centre on `Y`, that is, with a morphism from
their spectrum to `Y` extending the generic point (§§PA.1.3, PA.1.4; one centre at most when `Y` is
separated), with the sheaf `𝒪` of valuation rings (its structure sheaf) and the constant sheaf `K`.
On it this roadmap defines the sheaf of ordered groups `Γ = K^×/𝒪^×`, whose stalk at `v` is the value
group of `v`; `Γ₊` is its subsheaf of nonnegative sections and `Γ_ℚ = Γ ⊗ ℚ`, `Γ_{ℚ+}` likewise
(Abramovich–Temkin–Włodarczyk, §2.1; Quek, §2 opening). Define (Abramovich–Temkin–Włodarczyk,
Definition 2.2.1 and the two paragraphs after it):

- a *valuative ideal* is a section of `Γ₊` and a *valuative `ℚ`-ideal* a section of `Γ_{ℚ+}` over `ZR(Y)`;
  they form a commutative monoid under addition, ordered pointwise, with multiplication by
  `ℚ_{>0}`;
- for an ideal sheaf `I` of finite type, nonzero at the generic point, on a scheme `Y′` proper and
  birational over `Y`, the valuative ideal `v(I)`, the minimum of `v` on the stalk of `I` at the centre
  of `v` on `Y′` (IntegralClosureOfIdealsAndReductionsPartII §7.4 for its existence); and for `k ≥ 1`
  local sections `f₁, …, f_k` of `𝒪_Y`, not all zero, and `a_i ∈ ℚ_{>0}`,
  `(f₁^{a₁}, …, f_k^{a_k}) = min_i a_i v(f_i)`, defined on the preimage of the open where the `f_i` live;
- for a valuative `ℚ`-ideal `γ`, the ideal sheaf `I_γ` of the local sections `f` with `v(f) ≥ γ_v` for
  every `v` centred in their domain, which is integrally closed (IntegralClosureOfIdealsAndReductionsPartII
  §7.2), and the graded subalgebra `R_γ = ⊕_{m≥0} I_{mγ} t^m ⊆ 𝒪_Y[t]`;
- for a reduced Noetherian scheme `Y` with irreducible components `Y_i` (reduced), `ZR(Y)` is the
  disjoint union of the `ZR(Y_i)`, and a valuative `ℚ`-ideal on `Y` is a family of them on the `Y_i`.

Prove that `v(I)` depends only on the integral closure of `I` (IntegralClosureOfIdealsAndReductionsPartII
§§7.3, 7.4), that `(f₁^{a₁}, …)` is a section of `Γ_{ℚ+}` (with `N` a common denominator of the `a_i`, it
equals `a_i v(f_i)`, for each `i` with `f_i ≠ 0`, on the open set where every `f_j^{N a_j}/f_i^{N a_i}`
lies in the valuation ring, and these open sets cover), and that `I_{γ+δ} ⊇ I_γ I_δ`. *Needs:*
AdicCoefficientsAndComparisonsPartII §§PA.1.2–PA.1.4; IntegralClosureOfIdealsAndReductionsPartII
§§7.2–7.4; Mathlib `ValuationSubring`.

**Checks.**
- On `𝔸²_k`, `v((x², y²)) = v((x², xy, y²))`: the two ideals have the same integral closure
  (Abramovich–Temkin–Włodarczyk, §2.1 opening).
- On `𝔸¹_k`, `γ = (x^{1/2})` has `I_{mγ} = (x^{⌈m/2⌉})`, and `R_γ` is the Rees algebra of 3.1, Checks.
- On `𝔸²_k`, `γ = (x^{1/2}, y^{1/3})`: `I_γ = (x, y)` and `I_{6γ} = (x³, x²y, y²)` (monomials with
  `a/3 + b/2 ≥ 1`); `xy` is not in `I_{6γ}`, since `1/3 + 1/2 < 1`.

### 5.2 Preimages

Prove:

- a dominant morphism `f : Z → Y` of integral Noetherian schemes induces the restriction map
  `ZR(Z) → ZR(Y)` (AdicCoefficientsAndComparisonsPartII §PA.1.5) and a homomorphism from the pulled
  back `Γ_{Y}` to `Γ_Z`, hence the *preimage* `f⁻¹γ` of a valuative `ℚ`-ideal
  (Abramovich–Temkin–Włodarczyk, Definition 2.2.1 (3)), with `f⁻¹ v(I) = v(I𝒪_Z)`,
  `f⁻¹(g₁^{a₁}, …) = ((g₁∘f)^{a₁}, …)`, and `f⁻¹` additive, monotone and functorial;
- a flat morphism `f : Z → Y` of reduced Noetherian schemes maps the generic point of each irreducible
  component `Z_j` to the generic point of a component `Y_{i(j)}`, so `Z_j → Y_{i(j)}` is dominant and
  `f⁻¹γ = (f_j⁻¹ γ_{i(j)})_j` is defined componentwise.

*Needs:* 5.1; AdicCoefficientsAndComparisonsPartII §PA.1.5; Mathlib `AlgebraicGeometry.Flat`.

**Checks.**
- For `f : 𝔸¹ → 𝔸¹`, `x ↦ x²`, `f⁻¹(x^{1/2}) = (x)`.
- A closed immersion of a point is not dominant and has no preimage; a definition through restriction
  of valuations would have nothing to restrict.

### 5.3 Rees algebras and idealistic exponents

Let `Y` be an integral Noetherian scheme. Prove (Quek, §2.2, Definition 2.7, Lemma 2.8, Proposition
2.9, Corollary 2.11, generalised from varieties over a field to integral Noetherian schemes; the
statement for a domain is the ring form of Proposition 2.9):

- a nonzero Rees algebra `R` determines a valuative `ℚ`-ideal `γ_R`, with `γ_{R,v}` the least `v(g)/m` over
  the nonzero local sections `g t^m` of `R` near the centre of `v` with `m ≥ 1`, attained on local
  generators; for the Rees algebra of a nonzero ideal `I`, `γ_R = v(I)`; an *idealistic exponent* is a
  valuative `ℚ`-ideal of the form `γ_R` (Quek, Definition 2.7; Abramovich–Temkin–Włodarczyk, §2.3);
- for every valuative `ℚ`-ideal `γ`, `R_γ` is integrally closed in `𝒪_Y[t]` (Quek, Lemma 2.8);
- *integral closure* (Quek, Proposition 2.9), `isIntegral_coeffSubalgebra_iff`: for a domain `A` with
  fraction field `K` and a finitely generated graded subalgebra `R ⊆ A[t]` with `R₀ = A` (that is,
  `R = ⊕ I_n tⁿ` for ideals with `I₀ = A` and `I_m I_n ⊆ I_{m+n}`, Tau Ceti's `TauCeti.coeffSubalgebra`;
  Conventions), an element `Σ f_n tⁿ` of `A[t]` is integral over `R` exactly when `v(f_n) ≥ n·γ_{R,v}`
  for every `n ≥ 1` (the condition at `n = 0` holds for every `f₀ ∈ A`) and every valuation ring
  `V ⊇ A` of `K`, where `γ_{R,v}` is the least `v(g)/m` over the nonzero `g tᵐ ∈ R` with `m ≥ 1` (and
  `+∞` when there is none, so that the condition forces `f_n = 0` for `n ≥ 1`). The least value is
  attained at a homogeneous generator of `R`: a homogeneous element of degree `m ≥ 1` is an
  `A`-combination of products of generators, and the ratio `v(·)/degree` of a product is at least the
  least ratio of its factors. So the condition at `n ≥ 1` reads, as in the acceptance test: `f_n = 0`,
  or there are `m ≥ 1` and `g ∈ I_m`, `g ≠ 0`, with `m·v(f_n) ≥ n·v(g)`; the quantifier over `g` is
  existential. Route: the integral closure of `R` in `A[t]` is graded
  (IntegralClosureOfIdealsAndReductionsPartII §6.1), so it suffices to treat `f tⁿ`; by 3.2 (Tau Ceti
  `TauCeti.GradedAlgebra.exists_grade_mul_eq_pow`) there is `e ≥ 1` with `I_{me} = (I_e)^m` for all `m`, so
  each `g tᵐ ∈ R` has `(g tᵐ)^e ∈ A[I_e t^e]`, `R` is integral over `A[I_e t^e]`, and `γ_{R,v} = v(I_e)/e`
  (`I_e = 0` exactly when `R` has no nonzero element of positive degree); and `f tⁿ` is integral over
  `A[I_e t^e]` exactly when its `e`-th power is, exactly when `f^e ∈ ((I_e)ⁿ)‾`
  (IntegralClosureOfIdealsAndReductionsPartII §6.2), exactly when `v(f^e) ≥ n·v(I_e)` for all `V`
  (§§7.3 (a), 7.4; for `I_e = 0` the closure of `0` in the domain `A` is `0`). On `Y`, therefore,
  `R_{γ_R}` is the integral closure of `R` in `𝒪_Y[t]` (3.4), and it is a Rees algebra when `Y` is
  moreover Nagata (3.4);
- on an integral Noetherian Nagata `Y`, `R ↦ γ_R` and `γ ↦ R_γ` are inverse bijections between nonzero
  integrally closed Rees algebras and idealistic exponents (Quek, Corollary 2.11);
- on the same `Y`, the idealistic exponents are exactly the valuative `ℚ`-ideals that are locally of the
  form `(f₁^{a₁}, …, f_k^{a_k})`: local generators `g_j t^{n_j}` of `R` give `γ_R = (g₁^{1/n₁}, …)`, and
  conversely, with a common denominator `N` of the `a_i = c_i/N`, the local algebra generated by the
  `f_i^{c_i} t^N` has `γ = (f_i^{a_i})`, and the local integral closures glue to `R_γ`
  (Abramovich–Temkin–Włodarczyk, §2.3);
- *rational powers:* for a nonzero ideal `I` and `c ∈ ℚ_{>0}`, `I_{m·c·v(I)}` is the rational power
  `I_{mc}` of IntegralClosureOfIdealsAndReductionsPartII §12.10: for `mc = p/q`, `v(x) ≥ (p/q)v(I)` for
  all `v` exactly when `x^q ∈ (I^p)‾` (§7.3).

*Needs:* 5.1 (not for the ring form); 3.1, 3.2, 3.4; IntegralClosureOfIdealsAndReductionsPartII §§6.1,
6.2, 7.3, 7.4, 11.4, 12.10; Tau Ceti `TauCeti.coeffSubalgebra`,
`TauCeti.GradedAlgebra.exists_grade_mul_eq_pow`; Mathlib `ValuationSubring`, `integralClosure`,
`IsIntegral`, `FractionRing`.

**Checks.**
- `R = k[x][xt, xt²]` on `𝔸¹`: `γ_R = (x^{1/2})` and `R_{γ_R} = R`, integrally closed.
- The quantifier over `g` is existential: for `R = A[It]`, `I = (x, y)` in `A = k[x, y]`, the element
  `x t` lies in `R`, but for a monomial valuation with `v(x) = 1`, `v(y) = 2` the inequality
  `v(x) ≥ v(g)` fails for `g = y`; requiring it for every nonzero `g t^m ∈ R` would bound `v(f_n)` by
  the largest ratio instead of the least and make `x t` non-integral.
- `R = A` (all `I_n = 0` for `n ≥ 1`): no nonzero `g` exists, the condition forces `f_n = 0` for
  `n ≥ 1`, and indeed the integral closure of `A` in `A[t]` is `A` for a domain `A` (in a monic
  equation over `A` of an `f` of degree `d ≥ 1` in `t`, the coefficient of the top power `t^{dn}` is
  the `n`-th power of the leading coefficient of `f`, which is not zero); any one valuation ring, the
  trivial one `V = K` included, already forces this.
- The Rees algebra of `(x², y²)` on `𝔸²` has `γ = v((x, y)²)`, and `R_γ` is the Rees algebra of the powers
  of `(x, y)²`, strictly larger in degree one (`xy t`).
- The zero Rees algebra has no `γ`: the minimum is over an empty set, which is why the correspondence
  is stated for nonzero algebras.
- For `I = (x², y²)` and `c = 1/2`, `I_{v(I)/2} = (x, y)`, the rational power `I_{1/2}`
  (IntegralClosureOfIdealsAndReductionsPartII §12.10, Checks).

### 5.4 Smooth pullback and blow-ups of idealistic exponents

Prove:

- for a smooth morphism `f : Z → Y` of integral Noetherian schemes and a nonzero Rees algebra `R` on `Y`,
  `f⁻¹γ_R = γ_{R𝒪_Z}` and `R_{f⁻¹γ_R} = R_{γ_R}𝒪_Z` (3.4, smooth base change of integral closure, with
  5.3), and componentwise for smooth morphisms of reduced Noetherian schemes (5.2);
- define the *blow-up* of an idealistic exponent `γ` on an integral Noetherian Nagata `Y` as
  `Bl_Y(γ) = Bl_{R_γ}Y = 𝒫roj_Y(R_γ)` (Abramovich–Temkin–Włodarczyk, Definition 3.3.1 (2); Quek, §4.3);
  for a flat `g : Y₁ → Y`, `Bl_{R_γ𝒪_{Y₁}}Y₁ = Bl_Y(γ) ×_Y Y₁` (4.4; Abramovich–Temkin–Włodarczyk, the
  note after Definition 3.3.1); for smooth `g` with `Y₁` Noetherian and integral this is `Bl_{Y₁}(g⁻¹γ)`
  by the first item, and with `Y₁` Noetherian and only reduced (a connected étale double cover of a
  nodal cubic is reducible) it is `Bl_{R_{g⁻¹γ}}Y₁` for the componentwise preimage `g⁻¹γ` (5.2), by the
  componentwise form of the first item;
- the unit idealistic exponent `γ = 0 = v(𝒪_Y)` has `R_γ = 𝒪_Y[t]` and `Bl_Y(0) = Y` (4.1).

*Needs:* 5.2, 5.3; 3.4; 4.1, 4.4.

**Checks.**
- Flatness alone does not give `R_{g⁻¹γ} = R_γ𝒪_{Y₁}`: for `k[X², Y²] ⊆ k[X, Y]`, free, the ideal
  `(X², Y²)` is integrally closed below and not above (IntegralClosureOfIdealsAndReductionsPartII §6.7,
  Checks), so the blow-up of the pulled back Rees algebra is the base change while the blow-up of the
  preimage exponent uses a larger algebra.
- On a normal `Y`, for an invertible ideal `I = (f)`, `R_{v(I)} = ⊕ fᵐ tᵐ` and `Bl_Y(v(I)) = Y`.

### Examples

- The weighted centres of Layer 6 and the exponents `(x₁^{1/w₁}, …, x_k^{1/w_k})`.

### Dependencies

Layer 3 and, for blow-ups, Layer 4; AdicCoefficientsAndComparisonsPartII §§PA.1.2–PA.1.5;
IntegralClosureOfIdealsAndReductionsPartII §§6.1, 6.2, 6.7, 7.2–7.4, 11.4, 12.10. Within the layer
5.1 → 5.2, 5.3 → 5.4.

## Layer 6: weighted regular parameters and centres

### 6.1 The weighted monomial filtration and the model over any base

Let `S` be a scheme, `k ≥ 0` and `w ∈ ℤ_{>0}^k`. On `𝔸^k_S = Spec_S 𝒪_S[x₁, …, x_k]` let `I_{w,m}` be
spanned by the monomials `x^b` with `w·b ≥ m`: the *weighted monomial filtration*, a Rees algebra
`I_w` generated by the `x_i t^j`, `1 ≤ j ≤ w_i` (3.1). Prove:

- its extended Rees algebra is the polynomial algebra `𝒪_S[u, x′₁, …, x′_k]`, with `u = t⁻¹` of
  degree `−1`, `x′_i = x_i t^{w_i}` of degree `w_i` and `x_i = u^{w_i} x′_i`: the monomials `x^b tᵐ`
  with `m ≤ w·b` are exactly the `x′^b u^{w·b − m}`; its homogeneous elements of positive degree
  generate exactly `(x′₁, …, x′_k)`. Hence
  `B_w := Bl_{I_w}𝔸^k_S ≅ [(𝔸^{k+1}_S ∖ V(x′₁, …, x′_k))/𝔾_m]` (4.2), the base change of `B_w` over
  `Spec ℤ`: `ℤ[x]/I_{w,m}` is a free `ℤ`-module on the monomials outside `I_{w,m}`, so for
  `g : 𝔸^k_S → 𝔸^k_ℤ`, flat or not, `g^*I_w → I_w𝒪_{𝔸^k_S}` is an isomorphism and the first part of
  the base-change item of 4.4 applies (equivalently, both sides have the presentation above);
- `B_w` is smooth over `S` of relative dimension `k`, proper over `𝔸^k_S`, an isomorphism over
  `𝔸^k_S ∖ V(x₁, …, x_k)`, and, for `k ≥ 1`, its exceptional divisor `E = V(u)` is the weighted
  projective stack `𝒫_S(w)` (2.1); for `k = 0`, `I_w` is the zero Rees algebra and `B_w` and `E` are
  empty (4.1);
- the chart `D₊(x′_i)` is `[Spec 𝒪_S[u, x′_j : j ≠ i]/μ_{w_i}]` with `ζ·u = ζ⁻¹u`, `ζ·x′_j = ζ^{w_j}x′_j`,
  `x_i = u^{w_i}`, `x_j = u^{w_j} x′_j` (Abramovich–Temkin–Włodarczyk, §§3.4–3.5, for the inverse action;
  Quek, Lemma 4.1);
- the geometric stabiliser at a point with `u ≠ 0` is trivial and at a point with `u = 0` is `μ_e`,
  `e = gcd{w_i : x′_i ≠ 0}`; so `B_w` is Deligne–Mumford over exactly the open subscheme of `S` where
  every `w_i` is invertible;
- for `c ≥ 1`, `B_{cw}` is the `c`-th root stack of `B_w` along `E` (SchemeAndStackFoundations §1.21,
  `rootStack`; FunctionFieldArithmeticPartII §2.1 over a stack base), since `I_{cw,m} = I_{w,⌈m/c⌉}`
  (Abramovich–Temkin–Włodarczyk, Lemma 3.4.1; Quek, Lemma 4.6 (i));
- for `n ≥ k`, the weighted blow-up of `𝔸ⁿ_S` along `x₁, …, x_k` with weights `w` is `B_w × 𝔸^{n−k}`.

*Needs:* 3.1, 3.3; 4.1, 4.2, 4.4; 1.2; 2.1; SchemeAndStackFoundations §1.21;
FunctionFieldArithmeticPartII §2.1.

**Checks.**
- `k = 1`: `I_{w,m} = (x^{⌈m/w⌉})` and `B_w = [𝔸¹_u/μ_w]` with `x = u^w`, the `w`-th root stack of `𝔸¹`
  along `0`, with coarse space `𝔸¹` and `E = Bμ_w = 𝒫(w)`.
- `w = (1, …, 1)`: `B_w = Bl₀𝔸^k` (4.3) and `E = ℙ^{k−1}`.
- `w = (1, 2)` over `𝔽₂`: the point `u = x′₁ = 0` of `B_w` has stabiliser `μ₂`, not étale, and `B_w` is
  not Deligne–Mumford there; over `ℤ[1/2]` it is.

### 6.2 Weighted regular parameters

Let `Y` be a scheme with local sections `x₁, …, x_k` of `𝒪_Y`, and `w ∈ ℤ_{>0}^k`. The weighted
monomial filtration of `(x, w)` is the Rees algebra `I_{x,w} = I_w𝒪_Y` (3.1, along `x : Y → 𝔸^k_ℤ`), and
its weighted blow-up is `Bl_{x,w}Y`. Prove:

- if `x : Y → 𝔸^k_S` is flat over a base `S`, then `Bl_{x,w}Y = Y ×_{𝔸^k_S} B_w` (4.4), smooth over `S`
  when `Y` is smooth over `𝔸^k_S`;
- *monomial ideals along regular parameters:* if `Y` is locally Noetherian and at every point `y`
  the `x_i` vanishing at `y` form a regular sequence in `𝒪_{Y,y}`, then
  `Tor_j^{ℤ[X]}(ℤ[X]/J, 𝒪_Y) = 0` for `j ≥ 1` and every monomial ideal `J ⊆ ℤ[X₁, …, X_k]`. Route:
  `ℤ[X]/J` has a finite filtration with subquotients isomorphic to `ℤ[X]/(X_T)` for subsets `T`, and
  `Tor_j(ℤ[X]/(X_T), 𝒪_Y)` is the Koszul homology of `(x_i)_{i∈T}`, which vanishes at every point (a
  subfamily of a regular sequence of a Noetherian local ring is regular, and an `x_i` not vanishing
  at `y` is a unit there). Consequently `I_{x,w} = I_w ⊗ 𝒪_Y`,
  `I^ext_{x,w} = 𝒪_Y[u, x′]/(x_i − u^{w_i}x′_i)`, `Bl_{x,w}Y = Y ×_{𝔸^k} B_w`, and `𝒪_Y/I_{x,w,m}`
  has a filtration with all subquotients `𝒪_{V(x)}`;
- *regular case.* Call `x` *weighted regular parameters* when `Y` is regular and at every point `y`
  the `x_i` vanishing at `y` are part of a regular system of parameters of `𝒪_{Y,y}`. Then:
  `Bl_{x,w}Y` has a regular smooth atlas, its `𝔾_m`-torsor `W = Spec_Y I^ext_{x,w} ∖ V(x′)`, which
  modulo the nonzerodivisor `u` is `𝒪_{V(x)}[x′] ∖ V(x′)` and where `u` is invertible is
  `(Y ∖ V(x)) × 𝔾_m`; it is Deligne–Mumford where the `w_i` are invertible; and it is smooth over a
  perfect field `κ` when `Y` is smooth over `κ`: `Bl_{x,w}Y → Y` is an isomorphism over `Y ∖ V(x)`
  (4.1), and near `V(x)` the map `x : Y → 𝔸^k_κ` is smooth, since at a closed point of `V(x)` all
  the `x_i` vanish and regular parameters there are étale coordinates, every point of `V(x)`
  specialises to a closed point of `V(x)` and the smooth locus is open; so the first item applies
  there (Abramovich–Temkin–Włodarczyk, §3.4, over a field of characteristic zero). The slices of 1.2
  need not be regular when some `w_i` is divisible by a residue characteristic, which is why
  regularity is stated on `W`. At the generic point `ξ` of each irreducible component of `V(x)`,
  `I_{x,w,m}𝒪_{Y,ξ}` is the set of `f` with `val_{x,w}(f) ≥ m`, for the monomial valuation
  `val_{x,w}` of LocalUniformization §1.2 with weights `w` (Abramovich–Temkin–Włodarczyk, Remark
  2.4.2), by the truncation clause of that section, since `I_{x,w,m}` contains the `m`-th power of
  the maximal ideal; every associated point of `𝒪_Y/I_{x,w,m}` is such a `ξ` (the subquotients are
  `𝒪_{V(x)}`, which is regular), so `I_{x,w,m}` is an intersection of contracted valuation ideals
  and is integrally closed (IntegralClosureOfIdealsAndReductionsPartII §7.2); `I_{x,w}` is the
  integral closure in `𝒪_Y[t]` of the algebra generated by the `x_i t^{w_i}`, since
  `(x_i t^j)^{w_i} = (x_i t^{w_i})^j x_i^{w_i − j}`; and for `Y` integral Noetherian and `k ≥ 1`,
  `I_{x,w} = R_γ` with `γ = (x₁^{1/w₁}, …, x_k^{1/w_k})` (5.3) (Abramovich–Temkin–Włodarczyk, §3.4;
  Quek, Notation 2.12 and §4.4).

*Needs:* 6.1; 3.1, 3.4; 4.4; 5.3; LocalUniformization §§1.1, 1.2; IntegralClosureOfIdealsAndReductionsPartII
§7.2; Mathlib `IsRegularLocalRing`, `RingTheory.Sequence.IsRegular`.

**Checks.**
- The regularity hypothesis is needed for integral closedness: on the normal surface
  `Spec k[x, y, z]/(z² − xy)` with `(x₁, x₂) = (x, y)` and `w = (1, 1)`, `I_{x,w,1} = (x, y)` is not
  integrally closed (`z² = xy`), and `x, y` is not part of a regular system of parameters at the vertex.
- Nilpotents: over `k[ε]/(ε²)` the closure of the algebra generated by `x t` contains `ε tᵐ` for every
  `m` (3.4, Checks), so the filtration is not the integral closure there.
- `𝔸²_k` with `(x, y)`, `w = (2, 3)`: at the origin `val(x) = 2`, `val(y) = 3`, `val(y² − x³) = 6`, and
  `y² − x³ ∈ I_{x,w,6} = (x³, x²y, y²)`.
- Perfectness is needed for smoothness: over `κ = 𝔽_p(s)`, `Y = 𝔸¹_κ = Spec κ[a]` is smooth and
  `x = a^p − s` is a regular parameter at the closed point `a^p = s`; for `w = (p)` the atlas
  `W = Spec κ[a, u, x′^{±1}]/(a^p − s − u^p x′)` is regular (modulo `u` it is `κ(s^{1/p})[x′^{±1}]`) but
  not smooth over `κ` along `u = 0`, where every partial derivative of `a^p − s − u^p x′` vanishes.
- The slices of 1.2 can be singular even away from `E`: over `𝔽_p`, `p` odd, `Y = 𝔸¹ = Spec 𝔽_p[a]` and
  `x = a + a^p + a^{p+1}`, which is squarefree (`dx = (1 + a)^p da` and `x(−1) = −1`) and so a weighted
  regular parameter, with `w = (p)`: the slice `𝔽_p[a, u]/(x − u^p)` of the chart `D₊(x′)` has both
  partial derivatives zero at the point `(a, u) = (−1, −1)`, where `x = −1` is a unit and `u ≠ 0`, while
  `W` is regular there, being `(Y ∖ V(x)) × 𝔾_m` where `u` is invertible.

### 6.3 Coarse spaces, strict transforms and the exceptional divisor

For weighted regular parameters `x` on `Y` (6.2), prove:

- the coarse space of `Bl_{x,w}Y` is the classical weighted blow-up `Proj_Y(I_{x,w})`, the blow-up of
  `I_{x,w,d}` for `d` a positive multiple of the `e` of 3.2 (4.5) (Abramovich–Temkin–Włodarczyk, §3.4).
  Such an `e` exists although `Y` need not be quasi-compact: 3.2 gives one for `I_w` on the affine
  `𝔸^k_ℤ`, and `I_{w,rd} = (I_{w,d})^r` passes to `I_{x,w} = I_w𝒪_Y` because extension of ideals
  respects products;
- the strict transform (4.4) of `H = V(x₁)` is `Bl_{x_H, w_H}H` with `x_H = (x₂, …, x_k)|_H` and
  `w_H = (w₂, …, w_k)`, because `I_{x,w}𝒪_H = I_{x_H,w_H}`; with the root stacks of 6.1 this is
  Abramovich–Temkin–Włodarczyk, Lemma 3.4.1, second part;
- for `k ≥ 1`, the exceptional divisor `E` is the weighted projective bundle stack `𝒫_{V(x)}(w)` of the
  trivial graded bundle, the free module on the `x̄_i` with `x̄_i` in weight `w_i` (2.1): `I^ext/(u)` is
  the associated graded algebra `𝒪_{V(x)}[x̄₁, …, x̄_k]`, `deg x̄_i = w_i` (3.3, 6.2); for `k = 0` it is
  empty, as in 6.1;
- for `Y` integral Noetherian and `k ≥ 1`, on the part `W_i = Spec_Y I^ext_{x,w}[x′_i⁻¹]` of the atlas
  `W` (an integral Noetherian scheme dominating `Y`), the preimage (5.2) of
  `γ = (x₁^{1/w₁}, …, x_k^{1/w_k})` is `v(u)`: the centre becomes the invertible ideal of `E`
  (Abramovich–Temkin–Włodarczyk, §3.4; Quek, text after Lemma 4.2, Lemma 4.3), since
  `x_j = u^{w_j}x′_j`, `x′_i` is a unit and the other `x′_j` are regular, so `min_j v(x_j)/w_j = v(u)`.

*Needs:* 6.1, 6.2; 4.4, 4.5; 2.1; 5.2; 3.2, 3.3.

**Checks.**
- `w = (1, 2)` on `𝔸²`: the coarse space is `Bl_{(x², y)}𝔸²`, with one `A₁` point on the exceptional
  curve, the image of the `μ₂`-point.

### 6.4 The toric model

For `Y = 𝔸ⁿ_A` over a ring `A`, weights `w` on `x₁, …, x_k` with `1 ≤ k ≤ n` (so that `v` below is
nonzero, as a star subdivision requires), and `v = Σ_{i≤k} w_i e_i` in `ℤⁿ`, prove
(Abramovich–Temkin–Włodarczyk, §3.6; Abramovich–Quek, Example 2.10):

- the coarse space `Proj_{𝔸ⁿ}(I_w)` is WeilConjectures §6.2's toric scheme over `A` of the star
  subdivision at `v` (ConeComplexesAndSubdivisions §3.3; Tau Ceti `TauCeti.Toric.Fan`) of the fan of
  faces of the positive orthant: the degree-zero part of the chart `D₊(x′_i)` is the monoid algebra of
  the dual of the cone `σ_i` spanned by `v` and the `e_j`, `j ≠ i`;
- `B_w` carries, on `σ_i`, the sublattice generated by `v` and the `e_j`, `j ≠ i`, of index `w_i`
  (ConeComplexesAndSubdivisions §3.2), its chart being `[𝔸ⁿ_A/μ_{w_i}]`;
- for `k = n`, `B_w = [(𝔸^{n+1}_A ∖ V(x′))/𝔾_m]` with weights `w_i` on `x′_i` and `−1` on `u` (6.1).

*Needs:* 6.1, 6.3; WeilConjectures §6.2; ConeComplexesAndSubdivisions §§1.4, 3.2, 3.3; Tau Ceti
`TauCeti.Toric.Fan`, `TauCeti.Toric.Fan.starSubdivisionAlong` (the case `w = (1, …, 1)`: it subdivides a
regular fan at the sum of the primitive generators of the rays of one of its cones).

**Checks.**
- `w = (1, 1)`: the star subdivision of the quadrant at `(1, 1)`, the fan of `Bl₀𝔸²`, with regular
  cones (indices `1`).
- `w = (1, 2)`: the cones `⟨(1, 2), (0, 1)⟩` and `⟨(1, 2), (1, 0)⟩` have indices `1 = w₁` and `2 = w₂`;
  the second is the cone of multiplicity `2` of ConeComplexesAndSubdivisions §7.2, Checks, giving the
  `A₁` point of 6.3, Checks.

### 6.5 Centres

Let `Y` be a regular Noetherian scheme (so its connected components are integral and 5.1 applies to
each). Prove and define (Abramovich–Temkin–Włodarczyk, §2.4):

- a *centre* is a valuative `ℚ`-ideal `J` for which there is an affine open cover `Y = ⋃ U_i` and
  weighted regular parameters `x^{(i)} = (x₁^{(i)}, …, x_k^{(i)})` on `U_i`, with `k ≥ 1`, such that
  `J|_{U_i} = ((x₁^{(i)})^{a₁}, …, (x_k^{(i)})^{a_k})`, the `a_j ∈ ℚ_{>0}` independent of `i`
  (Definition 2.4.1 (1)); `J` is *reduced* when it has such a presentation with the `w_j = 1/a_j`
  integers and `gcd(w) = 1`, and every nonzero centre is `J̄^ℓ`, which denotes `ℓ·J̄` as `(f^a)`
  denotes `a·v(f)`, for a unique reduced centre `J̄` and a unique `ℓ ∈ ℚ_{>0}` (Definition 2.4.1
  (3)): for `J ≠ 0` the multiset of the `a_j` is determined by `J`, since at the generic point `ξ`
  of each component of the locus where `J > 0` the `ℚ`-graded algebra
  `⊕_{q∈ℚ≥0} I_{qJ}𝒪_{Y,ξ}/I_{>qJ}𝒪_{Y,ξ}` is the polynomial algebra on the images of the `x_j`, of
  degrees `1/a_j` (6.2, monomial valuation), and these are the degrees of its minimal homogeneous
  generators; `ℓ` is the least positive rational with every `ℓ/a_j` integral. The zero valuative
  ideal `0 = v(𝒪_Y)` is the *unit centre*: the one-element family `(1)` is a family of weighted
  regular parameters, since it vanishes nowhere, and `(1^a) = 0` for every `a ∈ ℚ_{>0}`, so for
  `J = 0` neither the `a_j` nor `ℓ` is determined, and `0 = 0^ℓ` for every `ℓ`;
- a centre `J` is *admissible* for a valuative `ℚ`-ideal `β` when `J ≤ β` pointwise, and for an ideal `I`
  when it is admissible for `v(I)` (Definition 2.4.1 (2));
- for a regular morphism `f : Y′ → Y` of regular Noetherian schemes, `f⁻¹J` (5.2, `f` being flat) is
  a centre (Lemma 2.4.4): partial regular systems of parameters pull back to partial regular systems
  of parameters along regular morphisms;
- for a regular locally Noetherian Deligne–Mumford stack `𝒴`, a centre on `𝒴` is a family of centres
  `J_U` on the étale morphisms `U → 𝒴` from Noetherian schemes, with `g⁻¹J_U = J_{U′}` for every
  morphism `g : U′ → U` over `𝒴` (Definition 2.4.3), étale morphisms being regular;
- the blow-up of a reduced centre `J̄ = (x^{1/w})` is `Bl_Y(J̄) = Bl_{R_{J̄}}Y`, which is `Bl_{x,w}U_i`
  over each `U_i` (6.2, regular case); for a centre `J̄^{1/c}`, `c ≥ 1` an integer, it is the `c`-th root
  stack of `Bl_Y(J̄)` along `E` (6.1); on a Deligne–Mumford stack it is the blow-up of 4.7 of the Rees
  algebra the `R_{J_U}` define (5.4, `R_{g⁻¹J} = R_J𝒪_{U′}` for étale `g`); the unit centre `J = 0` has
  `R_J = 𝒪_Y[t]` and blow-up `Y` (5.4).

*Needs:* 5.1–5.4; 6.1–6.3; 4.7; SchemeAndStackFoundations §1.19.

**Checks.**
- `J = (x², y³)` on `𝔸²`: `a = (2, 3)`, `ℓ = 6`, `w = (3, 2)`, and `J = J̄⁶` with `J̄ = (x^{1/3}, y^{1/2})`.
- `J = (x^{1/2}, y^{1/2})` has `J̄ = (x, y)` and `ℓ = 1/2`; its blow-up is the square root stack of
  `Bl₀𝔸²` along the exceptional divisor.
- A valuative `ℚ`-ideal of the form `(f^{1})` with `V(f)` singular at a point, such as
  `v(y² − x³)` on `𝔸²`, is not a centre there: the valuations with positive value are those centred on
  the cusp `V(y² − x³)`, singular at the origin, while for a centre presented by `x^{(i)}` they are
  those centred on `V(x^{(i)})`, which is regular.
- The unit centre is not the case `k = 0`: for the empty family the minimum of 5.1 is over an empty set
  and is no valuative `ℚ`-ideal, and the weighted monomial filtration of 6.1 with `k = 0` is the zero
  Rees algebra, whose blow-up is empty (4.1); the unit centre, presented by the family `(1)`, has
  `R₀ = 𝒪_Y[t]` and blow-up `Y`.

### Examples

- The weighted blow-up of `𝔸³` along `(x^{1/3}, y^{1/2}, z^{1/2})` (Abramovich–Quek, Example 2.10, with
  `𝔞 = (x², y³, z³)`).

### Dependencies

Layers 1–5; LocalUniformization §§1.1, 1.2; WeilConjectures §6.2; ConeComplexesAndSubdivisions §§1.4,
3.2, 3.3; SchemeAndStackFoundations §§1.19, 1.21; FunctionFieldArithmeticPartII §2.1;
IntegralClosureOfIdealsAndReductionsPartII §7.2. Within the layer 6.1 → 6.2 → 6.3 → 6.4, 6.5.

## Layer 7: multi-weighted blow-ups of affine space

### 7.1 The multi-graded presentation

Let `A` be a nonzero ring and `𝔞 ⊆ A[x₁, …, x_n]` a nonzero ideal spanned by monomials, with Newton
polyhedron `P_𝔞` (the convex hull of the exponents of its monomials plus the positive orthant) and its
normal fan `Σ_𝔞`, a subdivision of the fan of faces of the orthant (ConeComplexesAndSubdivisions §§7.1,
7.2, "Ideals of the dual monoid"). Write `u_ρ` for the primitive generator of a ray `ρ`, `N_ρ(𝔞)` for the
minimum of `⟨·, u_ρ⟩` on `P_𝔞`, `[1, n]` for the standard rays and `E(𝔞)` for the others. For
`b ∈ ℤ_{>0}^{E(𝔞)}` (with `b_i = 1` on the standard rays), let `β : ℤ^{Σ_𝔞(1)} → ℤⁿ` send `e_ρ` to
`b_ρ u_ρ`; it is surjective with kernel `ℤ^{E(𝔞)}`. Define the *multi-weighted blow-up*
`Bl^{mw}_{𝔞,b}𝔸ⁿ_A = [(𝔸^{Σ_𝔞(1)}_A ∖ V(J_Σ))/D(ℤ^{E(𝔞)})]`, where `x′_i` has degree `(b_ρ u_{ρ,i})_ρ`,
`x′_ρ` (`ρ ∈ E(𝔞)`) has degree `−e_ρ`, `J_Σ` is generated by the `x′_σ = ∏_{ρ ∉ σ(1)} x′_ρ` over the
maximal cones `σ`, and the morphism to `𝔸ⁿ_A` is `x_i ↦ x′_i ∏_{ρ∈E(𝔞)} x′_ρ^{b_ρ u_{ρ,i}}`, of degree
zero (Abramovich–Quek, Definitions 2.1, 2.5, §2.1.3). Prove that `x′_i ↦ x_i ∏_ρ t_ρ^{b_ρ u_{ρ,i}}`,
`x′_ρ ↦ t_ρ⁻¹` is an isomorphism of `ℤ^{E(𝔞)}`-graded algebras (`t_ρ` of degree `e_ρ`) from
`A[x′_i, x′_ρ]` onto the subalgebra of `A[x][t_ρ^{±1} : ρ ∈ E(𝔞)]` generated by the `t_ρ⁻¹` and the
`x_i ∏_ρ t_ρ^{b_ρ u_{ρ,i}}`, which contains every `x_i` (the image of `x′_i ∏_ρ x′_ρ^{b_ρ u_{ρ,i}}`): it
sends distinct monomials to distinct monomials. This subalgebra is the multi-graded Rees algebra of
Abramovich–Quek, §2.4.1. More generally, for `b̃ ∈ ℤ_{>0}^{Σ_𝔞(1)}` the same construction with
`D(coker β̃^∨)` and `x_i ↦ x′_i^{b̃_i} ∏_{ρ∈E(𝔞)} x′_ρ^{b̃_ρ u_{ρ,i}}` gives the generalized
multi-weighted blow-up (Abramovich–Quek, Remark 2.9). *Needs:* 0.2; ConeComplexesAndSubdivisions §§7.1, 7.2;
IntegralClosureOfIdealsAndReductionsPartII §6.4; GroupSchemesOverABase §§1.1, 1.4;
SchemeAndStackFoundations §1.21.

**Checks.**
- `𝔞 = (x², y³, z³)`, `b = 1`: one exceptional ray `u = (3, 2, 2)` with `N_u = 6`, the quotient
  `[(𝔸⁴ ∖ V(x′, y′, z′))/𝔾_m]` with weights `3, 2, 2, −1` and `x = x′u³`, `y = y′u²`, `z = z′u²`
  (Abramovich–Quek, Example 2.10).
- `𝔞 = (x², y²z, z³)`: two exceptional rays `u₁ = (3, 2, 2)`, `u₂ = (1, 0, 2)`, with `N = 6` and `2`, and
  `x = x′u₁³u₂`, `y = y′u₁²`, `z = z′u₁²u₂²` (Abramovich–Quek, Example 2.11).

### 7.2 Charts, smoothness and the good quotient

Prove (Abramovich–Quek, Remarks 2.2–2.4, 2.6, §2.1.3 (iii)):

- the charts `D₊(σ) = [Spec A[x′][x′_σ⁻¹]/D(ℤ^{E(𝔞)})]`, `σ` maximal, cover `Bl^{mw}_{𝔞,b}𝔸ⁿ_A`;
- it is smooth over `A` of relative dimension `n`, with trivial generic stabiliser (the group acts
  freely on the dense torus);
- on `D₊(σ)` the degree-zero part of `A[x′][x′_σ⁻¹]` is the monoid algebra `A[σ^∨ ∩ ℤⁿ]` (the degree-zero
  monomials are `β^∨(m)` with `m ∈ σ^∨`), so the quotients of 0.3 glue to a morphism
  `Bl^{mw}_{𝔞,b}𝔸ⁿ_A → X_{Σ_𝔞}(A)` to WeilConjectures §6.2's toric scheme, cohomologically affine with
  `𝒪 = π_*𝒪`, universally closed and surjective, compatibly with every base change of `A` (a good
  moduli space in Alper's sense);
- `X_{Σ_𝔞}(A) → 𝔸ⁿ_A` is proper and birational (WeilConjectures §6.2, support criterion), so
  `π_{𝔞,b}` is birational, universally closed and surjective, an isomorphism over `𝔸ⁿ ∖ V(𝔞)`;
- over a field `κ`, `X_{Σ_𝔞}(κ)` is the normalization (Mathlib `AlgebraicGeometry.Scheme.Hom.normalization`)
  of the blow-up `AlgebraicGeometry.Scheme.IdealSheafData.blowup` of `𝔞` (Abramovich–Quek, after
  Definition 2.5).

*Needs:* 7.1; 0.3; WeilConjectures §6.2; ConeComplexesAndSubdivisions §§1.4, 7.1, 7.2; Mathlib
`AlgebraicGeometry.Scheme.Hom.normalization`; Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.blowup`.

**Checks.**
- Stabilisers need not be finite (computed from the weights of Abramovich–Quek, Example 2.11): for
  `𝔞 = (x², y²z, z³)` the cone of the vertex `(2, 0, 0)` has the four rays `e_y`, `e_z`, `u₁`, `u₂`, the
  chart inverts `x′` only, and the point `y′ = z′ = u₁ = u₂ = 0` has stabiliser
  `{(s, t) : s³t = 1} ≅ 𝔾_m`; the morphism to `X_{Σ_𝔞}` is then a good quotient and not a coarse space.
- For the weighted case of 7.1, Checks, the toric scheme is the one of 6.4.

### 7.3 Divisors of the exceptional rays, root stacks and transforms of ideals

Prove:

- for `d ∈ ℤ^{E(𝔞)}`, `𝒪(d)` is the invertible sheaf of the shifted grading (0.2,
  EquivariantIntersectionTheory §1.4), and multiplication by `x′_ρ` embeds `𝒪(e_ρ)` as the ideal of the
  divisor `E_ρ = V(x′_ρ)` (Abramovich–Quek, §2.3.1);
- if `b₂ = c·b₁` coordinatewise (`c ∈ ℤ_{>0}^{E(𝔞)}`), `Bl^{mw}_{𝔞,b₂}` is obtained from `Bl^{mw}_{𝔞,b₁}` by
  successive `c_ρ`-th root stacks along the `E_ρ` (Abramovich–Quek, Remark 2.12; SchemeAndStackFoundations
  §1.21, FunctionFieldArithmeticPartII §2.1);
- *total transforms* (Abramovich–Quek, Definition 2.13, Proposition 2.14): for an ideal `I ⊆ A[x]` and
  `(n_ρ) ∈ ℕ^{Σ_𝔞(1)}`, `π⁻¹I·𝒪 ⊆ ∏_{ρ∈Σ_𝔞(1)} x′_ρ^{b_ρ n_ρ}` exactly when every monomial occurring in
  an element of `I` has exponent `a` with `u_ρ·a ≥ n_ρ` for all `ρ` (distinct monomials have distinct
  images, so nothing cancels), and `π⁻¹𝔞·𝒪 = ∏_{ρ : N_ρ(𝔞) > 0} x′_ρ^{b_ρ N_ρ(𝔞)}`;
- define the *proper transform* `(π⁻¹I·𝒪 : ∏_{ρ: N_ρ(𝔞)>0} x′_ρ^∞)` and, for `I ≠ 0`, the *weak
  transform* `π⁻¹I·𝒪·∏_{ρ: N_ρ(𝔞)>0} x′_ρ^{−b_ρ N_ρ(I)}`, the product over the same rays, `N_ρ(I)` the
  largest `n` with `u_ρ·a ≥ n` on the monomials of `I` (Abramovich–Quek, Definitions 2.17, 2.18); prove
  that the weak transform is contained in the proper transform, and that they are equal when `A` is a
  domain and `I` is a nonzero principal ideal (Abramovich–Quek, Remark 2.19, over a field): then each
  `x′_ρ` with `N_ρ(𝔞) > 0` is a prime element of `A[x′]` that does not divide the generator of the weak
  transform, since distinct monomials of `I` have distinct images.

*Needs:* 7.1, 7.2; 0.2; EquivariantIntersectionTheory §1.4; SchemeAndStackFoundations §1.21;
FunctionFieldArithmeticPartII §2.1.

**Checks.**
- The proper transform is not generated by the transforms of generators (Abramovich–Quek, Example
  2.20): for `I = (x² + y², z − y²)` and the second blow-up of 7.1, Checks (`𝔞 = (x², y²z, z³)`,
  Abramovich–Quek, Example 2.11), `x² + z ∈ I` gives an element
  `x′²u₁⁴ + z′` of the proper transform outside the ideal of the transforms of the two generators.
- The product in the weak transform runs over the rays with `N_ρ(𝔞) > 0`: for `𝔞 = (y, z)` on `𝔸³_A`,
  with one exceptional ray `u = (0, 1, 1)` and `N_{e_x}(𝔞) = 0`, and `I = (x)`, with `N_{e_x}(I) = 1`,
  both transforms are `(x′)`, whereas dividing also by `x′` on the standard ray `e_x` would give the unit
  ideal, which the proper transform does not contain.
- Equality for principal ideals needs a domain: over `A = k[a, c]/(ac)`, which is reduced, with
  `𝔞 = (x, y)`, `b = 1` (`x = x′u`, `y = y′u`) and `I = (a + cx)`, the weak transform is `(a + cx′u)`,
  while `c²x′` lies in the proper transform, as `c(a + cx′u) = c²x′u`, and not in the weak transform,
  even where `x′` is invertible: setting `u = 0` in `(a + cx′u)h = c²x′` gives `a·h(0) = c²x′`,
  impossible modulo `a`.

### 7.4 Weighted blow-ups as multi-weighted blow-ups

Prove that for `n ≥ 2`, `w ∈ ℤ_{>0}^n`, `ℓ = lcm(w)`, `𝔞 = (x₁^{ℓ/w₁}, …, x_n^{ℓ/w_n})` and `b = gcd(w)`,
`Bl^{mw}_{𝔞,b}𝔸ⁿ_A ≅ B_w` over `𝔸ⁿ_A` (6.1) (Abramovich–Quek, Example 2.10): `P_𝔞` has one exceptional
facet, which is not a coordinate facet since `n ≥ 2` and every `w_i > 0`, with primitive normal
`u = w/gcd(w)`, so `b u = w`; the maximal cones are the `σ_i` of 6.4, `x′_{σ_i} = x′_i`, and the
presentation of 7.1 is that of 6.1. For `n = 1` and `w = (d)` the statement fails when `d ≥ 2`: `𝔞 = (x)`
has `P_𝔞 = [1, ∞)`, whose normal fan is the standard ray alone, so `E(𝔞)` is empty and
`Bl^{mw}_{𝔞,b}𝔸¹_A = 𝔸¹_A`; the root stack `B_{(d)} = [𝔸¹_u/μ_d]` (6.1) is instead the generalized
multi-weighted blow-up of 7.1 with `b̃ = d` on the standard ray, as 7.5 gives for the weighted filtration
(`b̃ = d/gcd(d, 1)`). *Needs:* 7.1; 6.1, 6.4.

**Checks.**
- `w = (2, 4)`: `ℓ = 4`, `𝔞 = (x², y)`, the facet `a + 2b = 2` has primitive normal `(1, 2)`, `b = 2`, and
  `b·(1, 2) = (2, 4) = w`; with `b = 1` instead one obtains `B_{(1,2)}`, of which `B_{(2,4)}` is the square
  root stack along `E` (6.1).
- `n = 1`, `w = (2)`: `𝔞 = (x)` has no exceptional ray and `Bl^{mw}_{𝔞}𝔸¹ = 𝔸¹`, not
  `B_{(2)} = [𝔸¹_u/μ₂]`; the generalized form with `b̃ = 2` gives `[𝔸¹_{x′}/μ₂]` with `x = x′²`, which is
  `B_{(2)}`.

### 7.5 Multi-weighted blow-ups along monomial Rees algebras

Let `𝔞_•` be a nonzero Rees algebra on `𝔸ⁿ_A` with monomial ideals, and `ℓ ≥ 1` with `(𝔞_{ℓr})_r`
generated in degree one (3.2); then `𝔞_ℓ` is a nonzero ideal, as 7.1 requires, since a monomial
`x^b ∈ 𝔞_m` with `m ≥ 1` gives `x^{ℓb} ∈ 𝔞_m^ℓ ⊆ 𝔞_{mℓ} = 𝔞_ℓ^m ⊆ 𝔞_ℓ`. Define `Bl^{mw}_{𝔞_•}𝔸ⁿ_A` as
the generalized multi-weighted blow-up of `𝔞_ℓ` with `b̃_ρ = ℓ/gcd(ℓ, N_ρ(𝔞_ℓ))` on every
ray (Abramovich–Quek, Definition 3.1). Prove:

- it does not depend on `ℓ` (Abramovich–Quek, Lemma 3.2): `𝔞_{rℓ} = (𝔞_ℓ)^r` has the same normal fan and
  `N_ρ` multiplied by `r`;
- it depends only on the monomial closure of `𝔞_•` (4.6), which has the same Newton polyhedra
  (Abramovich–Quek, Remark 3.3);
- for `𝔞_•` equal to its monomial closure, there is a morphism `Bl^{mw}_{𝔞_•}𝔸ⁿ_A → Bl_{𝔞_•}𝔸ⁿ_A` (4.6)
  given by `x_i ↦ x′_i^{b̃_i} ∏_{ρ∈E(𝔞_ℓ)} x′_ρ^{b̃_ρ u_{ρ,i}}` and
  `t⁻¹ ↦ ∏_{ρ∈Σ_{𝔞_ℓ}(1)} x′_ρ^{N_ρ/gcd(ℓ, N_ρ)}`, birational, universally closed and surjective
  (Abramovich–Quek, Remarks 3.9, 3.10);
- for such `𝔞_•`, over a field, the coarse space of `Bl_{𝔞_•}𝔸ⁿ` (the blow-up of `𝔞_ℓ`, 4.5) is normal and
  equal to the good quotient `X_{Σ_{𝔞_ℓ}}` of `Bl^{mw}_{𝔞_•}𝔸ⁿ` (Abramovich–Quek, Remark 3.11), chart by
  chart: the degree-zero part of the localization at `x^v t^ℓ` is `κ[σ_v^∨ ∩ ℤⁿ]`, the monomial closure
  making the monoid saturated.

*Needs:* 7.1–7.3; 4.5, 4.6; 3.2.

**Checks.**
- `𝔞_• = (x², y³)^{1/6}` (the weighted filtration with weights `(3, 2)`): `N_u(𝔞₆) = 6` on the exceptional
  ray and `b̃_u = 6/gcd(6, 6) = 1`, recovering 7.4 with `b = 1`.

### Examples

- The multi-weighted blow-ups of Abramovich–Quek, Examples 2.10, 2.11, and the toric model of 6.4.

### Dependencies

Layers 0, 3, 4 and 6; ConeComplexesAndSubdivisions §§1.4, 7.1, 7.2; WeilConjectures §6.2;
IntegralClosureOfIdealsAndReductionsPartII §6.4; GroupSchemesOverABase §§1.1, 1.4;
EquivariantIntersectionTheory §1.4; SchemeAndStackFoundations §1.21; FunctionFieldArithmeticPartII
§2.1. Within the layer 7.1 → 7.2 → 7.3, and 7.4, 7.5 after 7.2.

## Downstream consumers

- WeightedResolutionCharacteristicZero, the resolution of singularities in characteristic zero by
  weighted blow-ups (Abramovich–Temkin–Włodarczyk), uses the Rees algebras (3.1), the weighted blow-ups
  over a Deligne–Mumford base and the strict transforms of its closed substacks (4.4, 4.7, 4.8), weighted
  regular parameters and centres (6.2, 6.3, 6.5) and valuative `ℚ`-ideals with their preimages under
  smooth and flat morphisms (5.1–5.4).
- The weak factorization of birational maps uses the coarse spaces and the toric model of weighted
  blow-ups (6.3, 6.4) and the weighted blow-ups of Layer 4.
- Smooth stacky blow-up sequences and destackification (Bergh), the subject of a Part II of this
  roadmap, use the blow-ups of algebraic stacks along ideal sheaves (4.7) and the root stacks of 6.1.
- Weighted toroidal blow-ups (Quek, §§3–5; Abramovich–Quek, §§3–5), built on toroidal embeddings, use
  the weighted blow-ups of Layer 4 and the multi-weighted blow-ups of Layer 7.
- HyperellipticCurves §0.2 and NeronModelsAndSemistableAbelianVarieties §4.8 build their weighted
  projective schemes as Mathlib's `Proj` of a weighted polynomial ring; these are the `P_R(w)` of 2.1,
  to which the coarse-space, chart and Veronese statements of 2.2 apply.

## Scope and ownership

This roadmap owns: rings graded by a finitely generated abelian group, the correspondence between such
gradings of quasi-coherent algebras and actions of diagonalizable groups on relative spectra (0.2),
quotients of affine schemes by diagonalizable groups (0.3), the change of group of 0.4, periodic rings
and the homogeneous spectrum of a multigraded ring; the stack-theoretic projective spectrum over a
scheme and over an algebraic stack; weighted projective stacks, schemes and bundle stacks and cyclotomic
stacks; Rees algebras of filtrations, their extended Rees algebras and, for graded subalgebras of
`𝒪_X[t]` only, their integral closure on schemes; weighted blow-ups along Rees algebras; valuative
`ℚ`-ideals, idealistic exponents, centres and their blow-ups; weighted regular parameters with the model
over any base; and multi-weighted blow-ups of affine space.

Stated elsewhere and used above:

- Algebraic stacks, quotient stacks, root stacks of one line bundle with a section, quasi-coherent
  modules on stacks, cohomologically affine morphisms, linearly reductive groups, geometric quotients,
  coarse moduli spaces, Keel–Mori and tame stacks: SchemeAndStackFoundations §§1.13–1.23; strict
  transforms along modifications of schemes, §4.11; relative Proj of an arbitrary graded
  quasi-coherent algebra and its affine comparison, §0.3. Veronese invariance and base change of the
  relative Proj of every graded quasi-coherent algebra: StableReduction §2.5 (SchemeAndStackFoundations
  §0.3 states them as well, as `relativeProj_veronese` and its base-change comparison). Root stacks over
  an algebraic-stack base: FunctionFieldArithmeticPartII §2.1. Gerbes and relative gerbes:
  AlgebraicModuliForArithmeticGeometry §4.1. Closed immersions and closed substacks of algebraic stacks,
  their quasi-coherent ideals and images in `Stacks.QCoh`: StackPointsAndResidualGerbes §§0.3, 0.4.
- Diagonalizable groups over a base and the kernels of their homomorphisms: GroupSchemesOverABase
  §§1.1, 1.4. The `ℤ`-grading of a localization, linearised invertible sheaves and the change of group
  `[G ×^H Y/G] ≅ [Y/H]`: EquivariantIntersectionTheory §§0.3, 1.1, 1.4. The weight grading of an
  action of the multiplicative monoid `𝔸¹`: AlgebraicVectorBundles §4.1.
- Integral closure of ideals and of graded rings, the valuative criterion, values of valuations on
  ideals, Newton polyhedra of monomial ideals, smooth base change, finiteness over Nagata rings and
  rational powers, at ring level: IntegralClosureOfIdealsAndReductionsPartII §§5.2, 6.1–6.4, 6.7,
  7.2–7.4, 11.4, 12.10. The one normalized blow-up used above (7.2) is Mathlib's relative
  normalization.
- The extended Rees ring of an ideal: GroebnerGeometry §4.2. The Rees module of a filtration, with the
  opposite grading: DerivedDeRhamCohomology §1.16.
- Fans, star subdivisions at a lattice point, multiplicities and the index formula, normal fans and the
  fan of a monomial ideal: ConeComplexesAndSubdivisions §§1.4, 3.1–3.3, 7.1, 7.2. Toric schemes of finite
  fans over a commutative ring: WeilConjectures §6.2.
- Monomial valuations of regular local rings: LocalUniformization §1.2. Zariski–Riemann spaces of
  pointed schemes: AdicCoefficientsAndComparisonsPartII §§PA.1.1–PA.1.5.
- Mathlib already has graded rings, homogeneous ideals, `Proj`, weighted gradings of polynomial rings
  and the Rees algebra of an ideal; Tau Ceti already has relative Spec and relative Proj of graded
  quasi-coherent algebras, the structure morphism of `Proj` to the spectrum of its coefficient ring and
  its base change, blow-ups along ideal sheaves with their Rees algebras and exceptional divisors, the
  graded subalgebras `coeffSubalgebra` with their grading and the grading of the Rees algebra of an
  ideal, the Veronese lemma for graded algebras of finite type, the invariance of `Proj` and of the
  relative Proj under passage to a Veronese subalgebra, the degrees of the homogeneous units of a ring
  graded by any additive group, punctured affine space, diagonalizable group schemes and the weight
  decomposition of comodules; these are cited, not restated.

Not in this roadmap:

- Smooth stacky blow-up sequences, standard pairs, divisorialification and functorial destackification
  of tame stacks with diagonalizable stabilisers (Bergh): a Part II of this roadmap, whose inputs from
  here are the blow-ups of 4.7 and the root stacks of 6.1, and from SchemeAndStackFoundations §1.23 and
  FunctionFieldArithmeticPartII §2.1.
- Weighted toroidal (logarithmic) blow-ups and their multi-weighted forms with a nontrivial logarithmic
  structure, which need toroidal embeddings: a logarithmic Part of this roadmap, built on the toroidal
  embeddings of ToroidalEmbeddings.
- The integral closure of ideal sheaves on schemes in general (not only of graded subalgebras of
  `𝒪_X[t]`) and normalized blow-ups: an extension of IntegralClosureOfIdealsAndReductionsPartII.
- Good moduli spaces of general algebraic stacks (Alper): the diagonalizable affine case is proved in
  0.3 and used in 7.2; the general notion is not needed here.
- Cobordant blow-ups, weighted normal cones, the universal property of weighted blow-ups and quasi-regular
  weighted embeddings (Quek–Rydh, §§4–5; Włodarczyk): a roadmap of their own.
- The invariant, admissibility in the resolution algorithm, maximal contact, coefficient ideals and the
  resolution theorem (the resolution of singularities in characteristic zero by ordinary blow-ups along
  marked ideals is ResolutionOfSingularitiesCharacteristicZero); birational cobordisms and weak
  factorization (the weak factorization of regular fans is ToricWeakFactorization); toroidal embeddings
  (ToroidalEmbeddings); lifting of vector fields to weighted blow-ups (the reduction of singularities of
  foliations).

## Exact supplier contracts

### From Mathlib

- Graded rings: `GradedRing`, `GradedAlgebra`, `SetLike.GradedMonoid`,
  `SetLike.GradeZero.instAlgebraSubtypeMemOfNat` (the instance `Algebra (𝒜 0) A`), `HomogeneousIdeal`
  (with its order, for the chain condition `WellFoundedGT`), `Ideal.IsHomogeneous`,
  `HomogeneousLocalization.Away`, `DirectSum.Decomposition`, `AddSubgroup.FiniteIndex`, `AddGroup.FG`,
  `AddSubmonoid.FG`, `Subring.closure`, `List.TFAE`, `GradedRing.GradeZero.isNoetherianRing` (the
  degree-zero part of a Noetherian ring graded by a canonically ordered monoid is Noetherian).
- Polynomials: `MvPolynomial`, `MvPolynomial.weightedHomogeneousSubmodule`,
  `MvPolynomial.weightedGradedAlgebra` (a definition, used as a local instance), `LaurentPolynomial`,
  `Polynomial.isIntegral_iff_isIntegral_coeff`, `reesAlgebra`.
- Schemes: `AlgebraicGeometry.Proj`, `AlgebraicGeometry.Scheme.Hom.normalization`,
  `AlgebraicGeometry.Flat`.
- Commutative algebra: `IsNoetherianRing`, `Algebra.FiniteType`, `Subalgebra.FG`, `IsIntegral`,
  `integralClosure`, `IsLocalization.integralClosure`, `TensorProduct.toIntegralClosure_bijective_of_smooth`
  (integral closure commutes with smooth base change), `FractionRing`, `ValuationSubring` and
  `ValuationSubring.valuation` (multiplicative: `v(x) ≤ 1` exactly on the valuation ring, so the
  additive `m·v(f) ≥ n·v(g)` is `v(f)^m ≤ v(g)^n`), `IsRegularLocalRing`,
  `RingTheory.Sequence.IsRegular`.

### From Tau Ceti

- `TauCeti.AlgebraicGeometry.QuasicoherentAlgebra`,
  `TauCeti.AlgebraicGeometry.GradedQuasicoherentAlgebra`, `CategoryTheory.CommMon.relativeSpec`,
  `TauCeti.AlgebraicGeometry.gradedRelativeSpec`, `CategoryTheory.CommMon.relativeProj`,
  `relativeProjToBase`, `relativeProjTwistingSheaf`, `isProper_relativeProjToBase`,
  `AlgebraicGeometry.Proj.isPullback_baseChange`, `AlgebraicGeometry.Proj.toSpecCoeff` (the
  structure morphism `Proj 𝒜 → Spec R` of an `ℕ`-graded `R`-algebra): relative spectra and
  projective spectra of (graded) quasi-coherent algebras, with base change and properness.
- `AlgebraicGeometry.Proj.veroneseIso` with `AlgebraicGeometry.Proj.veroneseIso_hom_toSpecCoeff`
  (`Proj 𝒜^{(d)} ≅ Proj 𝒜` over `Spec R`, for an `ℕ`-graded `R`-algebra and `d ≠ 0`), and
  `CategoryTheory.CommMon.relativeProjVeroneseIso` with
  `CategoryTheory.CommMon.relativeProjVeroneseIso_hom_relativeProjToBase` (`Proj_X(A^{(d)}) ≅ Proj_X(A)`
  over `X`, for a graded algebra `A` on `X` with quasi-coherent homogeneous pieces and `d ≠ 0`): the
  Veronese invariance of `Proj` and of the relative Proj, for 1.3, 2.2 and 4.5.
- `AlgebraicGeometry.Scheme.IdealSheafData`, `IdealSheafData.reesAlgebra`, `IdealSheafData.blowup`,
  `IdealSheafData.blowupToBase`, `IdealSheafData.isEffectiveCartier_comap_blowupToBase`: ideal sheaves,
  their Rees algebras, blow-ups and exceptional divisors; `IdealSheafData.isPullback_blowupMap_of_flat`
  (blowing up commutes with flat base change) and `IdealSheafData.ker_blowupMap` (the blow-up of a
  closed subscheme along the inverse image of the centre is its strict transform, the
  scheme-theoretic closure of the part off the centre), for the ideal case of 4.4.
- `TauCeti.coeffSubalgebra` (the subalgebra `⊕ M_n tⁿ` of `B[t]` of a `SetLike.GradedMonoid` family
  `M`), with its grading `TauCeti.coeffSubalgebra.grade` by the power of `t`; Mathlib's `reesAlgebra`
  with its grading `reesAlgebra.grade` and `reesAlgebra_eq_coeffSubalgebra`; and
  `TauCeti.GradedAlgebra.exists_grade_mul_eq_pow` (for a graded algebra of finite type over its degree
  zero part, `𝒜(m e′) = (𝒜 e′)^m` for every multiple `e′` of some `e > 0` and every `m ≠ 0`).
- `TauCeti.puncturedAffineSpace`; `TauCeti.Comodule.isInternal_weightSpace` (a comodule over a monoid
  algebra is the direct sum of its weight spaces);
  `TauCeti.DiagonalizableGroup.linearlyReductiveAffineGroupSchemeProperty_groupScheme`;
  `TauCeti.Toric.Fan`, `TauCeti.Toric.Fan.starSubdivisionAlong` (the star subdivision of a regular fan
  at the sum of the primitive generators of the rays of one of its cones).
- `TauCeti.homogeneousUnitDegrees` and `TauCeti.mem_homogeneousUnitDegrees_iff`: the subgroup of the
  degree group generated by the degrees of the homogeneous units, whose elements are exactly those
  degrees, for a ring graded by an arbitrary additive commutative group `M` (used in 0.5).
- `CategoryTheory.Over.actionQuotient` (the quotient `[X/G]` on the big fppf site of `S` of an action
  of a monoid object `G` of `Over S`, the quotient stack when `G` is a group scheme) and
  `CategoryTheory.Pseudofunctor.StrongTrans.IsRelativeGerbe` (relative gerbes for a Grothendieck
  topology): the quotient stacks of the Conventions and the relative gerbe `𝒫_S(d w) → 𝒫_S(w)` of
  2.2.

### From TauCetiRoadmap.SchemeAndStackFoundations

§0.3 (relative Proj: `relativeProj_veronese`, base change, properness); §0.20 (Nagata schemes);
§1.13 (group spaces and actions); §1.15 (torsors); §1.16 (contracted products); §1.17
(`IsGeometricQuotient`); §§1.18–1.20 (stacks in groupoids, 2-fibre products, algebraic and
Deligne–Mumford stacks, `Stacks.points`, `UniversallyClosedStack`, `IsProperStack`, `SmoothLocal`,
`stack_presentation`, `setoid_criterion`); §1.21 (`actionQuotient`, `quotientStack_algebraic`,
`rootStack`); §1.22 (`Stacks.QCoh`, `QCoh.presentationEquiv`, `QCoh.ofSpaceEquiv`, kernels and cokernels
computed on a smooth presentation); §1.22a (cohomologically affine morphisms, linearly reductive
groups); §1.23 (`IsCoarseModuliSpace`, `IsTame`, `IsTame.geometric_fibres`, `finite_quotient_coarse`);
§1.26 (`finiteLocallyFree_quotient_coarse`: the coarse moduli space of `[Spec B/G]` is `Spec B^G`,
uniformly, for a finite locally free group scheme `G` over an affine base, such as `μ_d`, acting on an
affine scheme `Spec B`), for 0.3 and, through it, for 1.3, 2.2, 2.3, 4.5 and 6.3; §1.27
(`Stacks.GradedQCohAlg`: `ℕ`-graded quasi-coherent algebras on an algebraic stack as cartesian
families `x ↦ x^*R` of Tau Ceti `GradedQuasicoherentAlgebra`s over the scheme points, as §1.22
describes `Stacks.QCoh`, with pullback along morphisms of algebraic stacks and graded homomorphisms
to `𝒪_𝒳[t]`), for 1.5, 3.5 and 4.7, and through 4.7 for 6.5;
§4.11 (strict transforms).

### From TauCetiRoadmap.StackPointsAndResidualGerbes

§0.3 (closed immersions of algebraic stacks and closed substacks, with base change, composition and
locality on the target); §0.4 (closed substacks and their quasi-coherent ideals, images in `Stacks.QCoh`
such as `ℐ·𝒪_𝒴`), for 4.8.

### From TauCetiRoadmap.StableReduction

§2.5 (the relative Proj of a graded quasi-coherent algebra: its affine comparison with Mathlib's
`Proj`, its base change, and its invariance under passage to a Veronese subalgebra `A^{(d)}`, `d ≥ 1`,
for every graded quasi-coherent algebra, finitely generated or not), for the Veronese invariance of
2.2 and the coarse spaces of 1.3 and 4.5.

### From TauCetiRoadmap.EquivariantIntersectionTheory

Conventions items 2–3; §0.3 (`awayGrading`); §1.1 (linearised
invertible sheaves); §1.4 (`Pic [X/G] ≅ Pic^G(X)` and the change of group).

### From TauCetiRoadmap.GroupSchemesOverABase

§1.1 (`diagonalizable S M`, with `𝔾_m` and `μ_d`); §1.4 (kernels and faithful flatness of `D(φ)`).

### From TauCetiRoadmap.AlgebraicVectorBundles

§4.1 (the weight grading of an action of the multiplicative monoid `𝔸¹_X`), for the comparison of 0.2.

### From TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry

§4.1 (`IsGerbe`, `relativeGerbe`), for 2.2.

### From TauCetiRoadmap.FunctionFieldArithmeticPartII

§2.1 (root stacks over an algebraic-stack base), for 6.1 and 7.3.

### From TauCetiRoadmap.GroebnerGeometry

§4.2 (the extended Rees ring `R[It, t⁻¹]` and the associated graded ring), for 3.3.

### From TauCetiRoadmap.DerivedDeRhamCohomology

§1.16 (the Rees description of filtered modules), for the comparison of 3.3.

### From TauCetiRoadmap.WeilConjectures

§6.2 (toric schemes `X(Σ, R)` of finite rational fans over a commutative ring, base change, properness
criterion), for 6.4 and 7.2.

### From TauCetiRoadmap.AdicCoefficientsAndComparisonsPartII

§§PA.1.1–PA.1.5 (pointed Riemann–Zariski spaces, valuative points, compactness, restriction maps), for
5.1 and 5.2.

### From TauCetiRoadmap.IntegralClosureOfIdealsAndReductionsPartII

§5.2 (localization), §6.1 (graded integral closure), §6.2 (integral closure of a submodule of an
algebra and of `R[Jt]`), §6.4 (monomial ideals and Newton polyhedra), §6.7 (smooth base change), §7.2
(ideals of valuation rings), §7.3 (valuative criterion), §7.4 (values on ideals), §11.4 (finiteness
over Nagata rings, including finitely generated graded subalgebras of `R[t]`), §12.10 (rational powers).

### From TauCetiRoadmap.LocalUniformization

§1.1 (expansions with unit coefficients and truncations) and §1.2 (existence, uniqueness and the
truncation property of the monomial valuation of a regular local ring), for 6.2.

### From TauCetiRoadmap.ConeComplexesAndSubdivisions

§1.4 (the complex of a fan), §3.2 (index formula), §3.3 (star subdivision at a lattice point), §7.1
(normal fans), §7.2 (support functions and the fan of an ideal of the dual monoid), for 6.4 and 7.1–7.2.

## References

- D. Abramovich, M. Temkin, J. Włodarczyk, « Functorial embedded resolution via weighted blowings
  up », *Algebra Number Theory* 18 (2024), no. 8, 1557–1587, doi:10.2140/ant.2024.18.1557 (journal
  numbering; the arXiv numbering differs).
- M. H. Quek, « Logarithmic resolution via weighted toroidal blow-ups », *Algebraic Geometry* 9 (2022),
  no. 3, 311–363, doi:10.14231/AG-2022-010 (published numbering; arXiv:2005.05939 numbers §4.1 (i)–(v)).
- D. Abramovich, M. H. Quek, « Logarithmic resolution via multi-weighted blow-ups », *Épijournal Géom.
  Algébrique* 8 (2024), Article 15; arXiv:2112.06361 (cited in the published numbering).
- D. Abramovich, B. Hassett, « Stable varieties with a twist », in *Classification of algebraic
  varieties*, EMS Ser. Congr. Rep., EMS (2011), 1–38; arXiv:0904.2797 (cited in the book numbering,
  which agrees with arXiv v1 for §1.5 and §§2.1–2.3).
- H. Brenner, S. Schröer, « Ample families, multihomogeneous spectra, and algebraization of formal
  schemes », *Pacific J. Math.* 208 (2003), 209–230, doi:10.2140/pjm.2003.208.209; arXiv:math/0012082
  (cited in the arXiv numbering).
- J. Alper, « Good moduli spaces for Artin stacks », *Ann. Inst. Fourier* 63 (2013), no. 6, 2349–2402,
  doi:10.5802/aif.2833.
- M. H. Quek, D. Rydh, « Weighted blow-ups », manuscript (2022), cited only for proof routes written out
  above.
- M. Olsson, *Algebraic Spaces and Stacks*, AMS Colloquium Publications 62 (2016), §10.2.7.
- D. Mumford, J. Fogarty, F. Kirwan, *Geometric Invariant Theory*, 3rd ed., Springer (1994), Definition
  0.6, Theorem 1.1, Amplification 1.3 (geometric quotients, as used by Brenner–Schröer).
- D. Bergh, « Functorial destackification of tame stacks with abelian stabilisers », *Compos. Math.*
  153 (2017), no. 6, 1257–1315; arXiv:1409.5713 (the subject of the destackification part).
- D. Bergh, D. Rydh, « Functorial destackification and weak factorization of orbifolds »,
  arXiv:1905.00872.
- J. Włodarczyk, « Functorial resolution by torus actions », arXiv:2203.03090; « Weighted resolution of
  singularities. A Rees algebra approach », Oberwolfach Seminars (2023).
