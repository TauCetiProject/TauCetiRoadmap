# Roadmap: local uniformization

**Summary.** Resolution of singularities asks for a regular model of a variety; local uniformization
asks for it one valuation at a time. Let `X` be an integral Noetherian scheme with function field `K`
and `V` a valuation ring of `K` with a centre `x` on `X`. Local uniformization of `V` is a model
dominating `X`, built by blowing up, on which the centre of `V` is a regular point; equivalently, a
regular local ring essentially of finite type over `O_{X,x}`, with fraction field `K`, dominated by
`V`. This roadmap develops the notion and its theory: valuations dominating Noetherian local domains,
monomial valuations of regular local rings, local blow-ups along a valuation, the several forms of
local uniformization and their comparison, the combinatorics of monomial charts, and the theorems of
the literature. Valuations are Krull valuations of arbitrary height, given by their valuation rings.

The headline theorems are the following.

1. If `(R, m)` is a Noetherian local domain and `V` a valuation ring of its fraction field dominating
   it, the rational rank of the value group of `V` plus the transcendence degree of its residue field
   over that of `R` is at most `dim R`; at equality the value group is free abelian of finite rank and
   the residue field is finitely generated over that of `R`.
2. If `R` is a regular local ring with regular system of parameters `y₁, …, y_d` and `α ∈ ℝ_{≥0}^d`,
   in every residue characteristic there is a least real valuation that is nonnegative on `R` and
   takes the value `αᵢ` at `yᵢ`; it gives a sum of unit multiples of distinct monomials `y^β` the least
   of their weights `⟨α, β⟩`.
3. If `F/k` is a function field and `V ⊇ k` a valuation ring of `F` with
   `trdeg(F/k) = rr(Γ_V) + trdeg(κ_V/k)` and `κ_V/k` separable, then for every finite `Z ⊂ V` there is
   a `k`-model of `F`, smooth over `k` at the centre of `V` and of dimension `rr(Γ_V)` there, whose
   local ring contains `Z` and makes every nonzero element of `Z` a unit times a monomial in a regular
   system of parameters (Knaf–Kuhlmann). If `k` has characteristic zero, every valuation ring of `F`
   containing `k` has a smooth model containing `Z` (Zariski).
4. For a class of Noetherian local domains closed under quotients by primes and under localizations
   of finitely generated birational extensions, local uniformization of all valuations centred on its
   members follows from that of the valuations of height one (Novacoski–Spivakovsky). For a class of
   Noetherian quasi-excellent schemes closed under modifications and closed immersions, the same
   holds for uniformization cofinal among blow-ups (Temkin).

The valuation theory comes from LocalFieldsRamificationPartII (composites of valuations, the
Abhyankar inequality for field extensions, the étale criterion for unramified extensions) and
DefectOfValuedFields (transcendence defect, defectless fields, inertial generation).
IntegralClosureOfIdealsAndReductionsPartII supplies the dimension inequality, the dimension formula
and Rees valuations. The global resolution theorems of ResolutionOfSingularitiesCharacteristicZero and
AdicCoefficientsAndComparisonsPartII give local uniformization in characteristic zero and in
dimension at most three. Regular local rings come from Mathlib; their theory, blow-ups along ideal
sheaves and modifications come from Tau Ceti.

## How to read the build

The layers below are built in this order. Layer 0 fixes domination and centres and proves the
Abhyankar inequality for Noetherian local domains. Layer 1 treats regular local rings: the associated
graded ring, expansions with unit coefficients, monomial valuations and the order valuation. Layer 2
builds local blow-ups along a valuation, monoidal and quadratic transforms, their behaviour under
composition of valuations, Abhyankar's factorization in dimension two, and quasi-monomial valuations.
Layer 3 defines the forms of local uniformization (local, on schemes, cofinal and logarithmic, over a
base ring, with monomialization) and proves the facts on blow-ups they rest on, their equivalences and
the étale ascent. Layer 4 gives the
tools for valuations without transcendence defect: Perron transforms, positive bases and the
uniformization of valued rational function fields. Layer 5 proves the uniformization theorems for
valuations without transcendence defect, their density and the necessary condition of inertial
generation. Layer 6 derives the characteristic-zero and low-dimensional cases from global
resolution. Layer 7 reduces local uniformization to valuations of height one. Each *Needs:* line lists
what the statement and the proof route named there use; a different route may need less.

## Conventions

- **Valuations.** A valuation of a field `K` is a Mathlib `ValuationSubring K`, written `V`; two
  valuations are equal when their rings are. `Γ_V` is the value group (the units of Mathlib's
  `ValuationSubring.ValueGroup`), `κ_V` the residue field, `m_V` the maximal ideal. As in
  DefectOfValuedFields (Conventions), values are written additively in the prose (`v(x) ≥ 0` exactly
  when `x ∈ V`, `v(0) = ∞`), while Lean statements use Mathlib's multiplicative value groups, where
  every inequality is reversed. Witness: for the `2`-adic valuation of `ℚ`, `v(2) = 1 > 0 = v(1)`
  additively, and `valuation 2 < 1 = valuation 1` in Mathlib.
- **Rational rank and height.** `rr(Γ) = dim_ℚ(ℚ ⊗ Γ)`, which is the rank over `ℤ` of `Γ` written
  additively (Mathlib's `Module.rank ℤ`, as in DefectOfValuedFields §8.1); the height of `V` is
  `ringKrullDim V`, the number of proper convex subgroups of `Γ_V` (LocalFieldsRamificationPartII,
  Conventions and §5.2). Composites `V = W ∘ V̄` (a valuation `W ⊇ V` of `K` and the valuation
  `V̄ = V/m_W` of `κ_W`) are those of LocalFieldsRamificationPartII §5.1.
- **Domination and centres.** A local subring `S` of `K` is *dominated* by a local subring `T` when
  `S ⊆ T` and `m_T ∩ S = m_S`: this is the order of Mathlib's `LocalSubring K`, and `V` dominates `S`
  when `S ≤ V.toLocalSubring`. For a subring `A ⊆ V` of `K`, the *centre* of `V` on `A` is the prime
  `m_V ∩ A` (Tau Ceti's `Valuation.centerIdeal`), and `A_V` is the localization of `A` there. For a
  local ring `R` with a map to `K`, `Dominates V R` says that `R` maps into `V` and that the centre of
  `V` on `R` is the maximal ideal; where residue fields are compared (§0.3), domination is given as a
  local homomorphism `R → V` compatible with the maps to `K`. "`V` is centred on `R`", for a
  Noetherian local domain `R` with fraction field `K`, means that `V` dominates `R`.
- **Centres on schemes.** On an integral scheme `X` with function field `K`, a centre of `V` is a
  morphism `c : Spec V → X` whose restriction to `Spec K` is the generic point (`IsCentre V c`), a
  valuative point in the sense of AdicCoefficientsAndComparisonsPartII §PA.1.3; the *centre point*
  is the image of the closed point. A centre is unique when `X` is separated and is part of the data
  otherwise. The lift of `c` to a proper morphism `X′ → X` that is an isomorphism over a dense open is
  the morphism `Spec V → X′` over `c` given by the valuative criterion.
- **Real valuations.** A real valuation of `K` is a Mathlib `AddValuation K (WithTop ℝ)`; its
  valuation ring has height at most one, and two real valuations have the same ring exactly when one
  is a positive multiple of the other. Monomial and quasi-monomial valuations are real valuations with
  the normalisation fixed by their weights.
- **Regularity, blow-ups, modifications.** A regular local ring is Mathlib's `IsRegularLocalRing`; a
  regular scheme is Tau Ceti's `TauCeti.AlgebraicGeometry.IsRegular`, and `X` is regular at `x` when
  its stalk at `x` is a regular local ring. A regular system of parameters of a regular local ring of
  dimension `d` is a family of `d` elements generating its maximal ideal. Blow-ups are Tau Ceti's
  `AlgebraicGeometry.Scheme.IdealSheafData.blowup`, with affine charts `Ideal.affineBlowup` (the
  `a`-chart of the blow-up of `Spec A` along `I` is `Spec A[I/a]`); an ideal sheaf is *nonzero* when it
  is not Mathlib's `⊥`, the zero ideal sheaf, and *of finite type* when its ideal over every affine
  open is finitely generated. Modifications are Tau Ceti's `TauCeti.AlgebraicGeometry.IsModification`.
- **Quasi-excellence.** Quasi-excellent rings and schemes are those of SchemeAndStackFoundations
  §0.21: a ring is quasi-excellent when it is a Noetherian G-ring (Tau Ceti's
  `TauCeti.Excellence.IsGRing`) and every algebra of finite type over it has an open regular locus
  (Tau Ceti's `TauCeti.Excellence.regularLocus`), and a scheme when its rings of sections over all
  affine opens are. `Suggested.lean`, which imports no roadmap, records the two definitions as
  `IsQuasiExcellentRing` and `IsQuasiExcellentScheme`.
- **Function fields and models.** A function field `F/k` is a finitely generated field extension; a
  valuation of `F/k` is a valuation ring of `F` containing `k`. For a subring `R ⊆ k` with fraction
  field `k`, an `R`-model of `F` is an integral separated `R`-scheme of finite type with function field
  `F`, of finite presentation when `R` is not Noetherian. An *algebraic local ring* of `F/k` is a local
  domain essentially of finite type over `k` (Mathlib's `Algebra.EssFiniteType`) with fraction field
  `F`; the local rings of `k`-models of `F` are exactly the algebraic local rings of `F/k`, and a model
  is smooth over `k` at a point exactly when its local ring there is formally smooth over `k`
  (Mathlib's `Algebra.IsSmoothAt` is formal smoothness of the localization). A valuation *without
  transcendence defect* (an *Abhyankar valuation*) is DefectOfValuedFields §8.1's:
  `trdeg(F/k) = rr(Γ_F/Γ_k) + trdeg(κ_F/κ_k)`. A field extension is *separable* as in
  DefectOfValuedFields, Conventions (Mathlib's `Algebra.IsTranscendentalSeparable`); for the finitely
  generated extensions met here, among them the residue extensions of Layer 5 (finitely generated by
  DefectOfValuedFields §8.1), this is the existence of a separating transcendence basis
  (`Algebra.IsSeparablyGenerated`).
- **Monomials.** For a ring `O` and `H ⊆ O`, an element of `O` is an `O`-monomial in `H` when it is a
  unit of `O` times a product of nonnegative powers of elements of `H` (Knaf–Kuhlmann 2005 (KK05)
  §1). `0` is never a monomial.
- **Vocabulary.** The literature names the same properties differently. What KK05 calls
  "`R`-uniformizable" for a place is "strongly `R`-uniformizable" in Knaf–Kuhlmann 2009 (KK09) and here
  (every finite `Z` at once). Novacoski–Spivakovsky's (NS14) "weak embedded local uniformization" is
  *monomialization* here and their "embedded local uniformization" is *monomialization with
  divisibility*. Temkin's (T24) "desingularization of `X` along `λ`" is a blow-up regular at the centre,
  and his "uniformizable" is the cofinal form of §3.3, where the centre equal to the whole scheme is
  excluded. Places and valuation rings are identified, and "rank" in the sources is height here.

## Layer 0: valuations dominating Noetherian local domains

### 0.1 Domination, centres and composites

For a Noetherian local domain `(R, m)` with fraction field `K` and a valuation `V` of `K` dominating
`R`, record the local homomorphism `R → V`, the residue extension `κ_R → κ_V`, and the invariants
`rr(Γ_V)`, `trdeg(κ_V/κ_R)` and the height of `V`. Prove that every local domain with fraction field
`K` is dominated by some valuation of `K` (Mathlib's `LocalSubring.exists_le_valuationSubring`), and
that for a composite `V = W ∘ V̄` dominating `R` the coarser `W` has a centre `p ⊆ m` on `R`, dominates
`R_p`, and `V̄ ∩ κ(p)` dominates `R/p` (NS14, Lemma 2.3).

Define `Dominates V R`, for a local ring `R` with a ring map to `K`: every element of `R` maps into
`V`, and the centre of `V` on `R` (the prime of elements of positive value) is the maximal ideal of
`R`.

- `V` dominates `R` exactly when `R ⊆ V` and the centre of `V` on `R` is `m`; for a local subring `R`
  of `K` this is `Dominates V R`, and it is the condition `R ≤ V.toLocalSubring` of Mathlib's
  domination order.
- The centre of `W` on `R` equals `m` exactly when `W` dominates `R`.
- `κ(p)` embeds in `κ_W`, and `V̄ ∩ κ(p)` dominates `R/p`.

*Needs:* Mathlib `LocalSubring`, `ValuationSubring.toLocalSubring`,
`LocalSubring.exists_le_valuationSubring`; Tau Ceti `Valuation.centerIdeal`;
LocalFieldsRamificationPartII §5.1.

**Checks.**
- For `R = k[x, y]_{(x, y)}` and the composite `V` with `v(x) = (1, 0)`, `v(y) = (0, 1)` in `ℤ²`
  ordered lexicographically, `W` is the `x`-adic valuation, `p = (x)`, and `V̄` is the `y`-adic
  valuation of `κ(p) = k(y)`, which dominates `R/p = k[y]_{(y)}`.
- The trivial valuation `V = K` dominates `R` only when `R = K`; on a non-field `R` its centre is `0`.

### 0.2 Height and rational rank

Prove that the height of a valuation is at most the rational rank of its value group and that a convex
subgroup `H ⊆ Γ_V` satisfies `rr(Γ_V) = rr(H) + rr(Γ_V/H)` (Huneke–Swanson 2006 (HS06) Propositions
6.6.4, 6.6.6). Route: along a chain of convex subgroups each nonzero quotient has rational rank at least
one, and rational rank is additive in short exact sequences.

*Needs:* LocalFieldsRamificationPartII §§5.1–5.2; Mathlib `Module.rank`.

**Checks.**
- `ℤ + ℤ√2 ⊆ ℝ` has height `1` and rational rank `2`: the inequality can be strict.
- `ℤ²` ordered lexicographically has height `2` and rational rank `2`.

### 0.3 The Abhyankar inequality for local rings

Prove the Abhyankar inequality for local rings: for a Noetherian local domain `(R, m)` and a valuation
`V` of its fraction field dominating it, `rr(Γ_V) + trdeg(κ_V/κ_R) ≤ dim R`. If equality holds,
`Γ_V ≅ ℤ^{rr(Γ_V)}` as a group and `κ_V` is finitely generated over `κ_R`. If the height `h` of `V`
satisfies `h + trdeg(κ_V/κ_R) = dim R`, then `Γ_V ≅ ℤ^h` ordered lexicographically. In particular `V` has
height at most `dim R` (HS06 Theorem 6.6.7, printed pp. 132–133; T24 Lemma 2.1.3 for the height bound).
The inequality is `rationalRank_add_trdeg_le_ringKrullDim`, and the first equality clause (`Γ_V` free
of finite rank, `κ_V` a finitely generated field extension of `κ_R`) is
`free_and_fg_of_rationalRank_add_trdeg_eq`; both take the domination as a local homomorphism
`R → V` compatible with the maps to `K`, and compare the two sides in `ℕ ∪ {∞}`.

Route. Induction on `dim R`. If `κ_V/κ_R` is transcendental, choose `x ∈ V` with transcendental residue
and pass to `S = R[x]_V`: the dimension inequality, with `trdeg_R R[x] = 0`, gives
`dim S + trdeg(κ_S/κ_R) ≤ dim R` with `trdeg(κ_S/κ_R) ≥ 1`, so `dim S < dim R`, and the inequality for
`S` adds `trdeg(κ_S/κ_R)` to both sides. If `V = W ∘ V̄` with both factors nontrivial, apply the
induction to `W` on `R_p` and to `V̄ ∩ κ(p)` on `R/p` (§0.1), using `ht p + dim R/p ≤ dim R`, §0.2, and
LocalFieldsRamificationPartII §5.3 for the part of `κ_W` transcendental over `κ(p)` (HS06 Lemma 6.6.8).
When `W` also dominates `R` (`p = m`) the dimension does not drop. Then `κ_W/κ_R` is transcendental,
since the nontrivial `V̄` contains `κ_R` and a valuation trivial on a field is trivial on its algebraic
extensions; so `W` on `R` falls under the first reduction, LocalFieldsRamificationPartII §5.3 for `V̄`
over the trivially valued `κ_R` gives `rr(Γ_V̄) + trdeg(κ_V/κ_R) ≤ trdeg(κ_W/κ_R)`, and
`rr(Γ_V) = rr(Γ_W) + rr(Γ_V̄)` (§0.2) adds the two bounds. There remains the case of a real valuation
with `κ_V/κ_R` algebraic. Choose `x₁, …, x_r ∈ R` with rationally independent values and let `a > 0` be
the least value on `m` (attained, `m` being finitely generated). For `γ > 0` the ideal
`P_γ = {f ∈ R : v(f) ≥ γ}` contains `m^n` when `na ≥ γ`, so `λ(R/P_γ) ≤ λ(R/q^n) ≤ C·n^d` for an ideal
`q ⊆ m` generated by a system of parameters of `d = dim R` elements. Distinct values below `γ` give a
strictly decreasing chain of ideals between `R` and `P_γ`, and the monomials `x^β` with `Σ βᵢ v(xᵢ) < γ`
have pairwise distinct values, at least `c·γ^r` of them; so `r ≤ d`. At equality, a subgroup of index
`N` over `⊕ ℤ v(xᵢ)` multiplies the count of values by `N`, and a component of dimension `N` over `κ_R`
in the graded ring of `R` for `v` (a domain, so multiplication by a nonzero homogeneous element is
injective) multiplies the length count by `N`; both are bounded by `C/c`, so `Γ_V` is finitely generated
and `κ_V/κ_R` finite. The reductions keep equality at each step, and DefectOfValuedFields §8.1 gives
finite generation of the residual function field.

*Needs:* §§0.1–0.2; §1.2 (Checks); IntegralClosureOfIdealsAndReductionsPartII §8.1 (a)–(b);
LocalFieldsRamificationPartII §§5.1, 5.3; DefectOfValuedFields §8.1; Mathlib `ringKrullDim`,
`Algebra.trdeg`, `Ideal.height_le_spanFinrank`.

**Checks.**
- `R = k[x, y]_{(x, y)}` with the order valuation: `rr = 1`, `κ_V = k(y/x)`, `trdeg = 1`, sum
  `2 = dim R`, `Γ_V = ℤ`.
- The same `R` with `v(x) = 1`, `v(y) = √2` (§1.2): `rr = 2`, `trdeg = 0`, equality, and
  `Γ_V = ℤ + ℤ√2 ≅ ℤ²` as a group, as the equality case requires; its height is `1`, so the third
  clause does not apply.
- The valuation induced by `x ↦ t`, `y ↦ s(t)` with `s ∈ t·k[[t]]` transcendental over `k(t)`: `rr = 1`,
  `trdeg = 0`, sum `1 < 2`; the inequality is strict.
- The Noetherian hypothesis cannot be dropped: the valuation ring of `k(x, y)` with `v(x) = 1`,
  `v(y) = √2` is a one-dimensional local domain dominated by itself, with `rr = 2 > 1`.
- `dim R = 0`: `R = K`, only the trivial valuation dominates it, and both sides are `0`.
- The order valuation `W` of `k[x, y]_{(x, y)}` composed with the `(y/x)`-adic valuation `V̄` of
  `κ_W = k(y/x)`: `W` dominates `R` as well (`p = m`), `κ_W` is transcendental over `κ_R = k`, and `V`
  has `rr = 2`, `trdeg = 0`, height `2`, with `Γ_V ≅ ℤ²` lexicographic (`v(x) = (1, 0)`,
  `v(y) = (1, 1)`), as the third clause requires.

### 0.4 Comparison with the function-field inequality

For a function field `F/k`, a valuation `V ⊇ k` of `F` and an algebraic local ring `R` of `F/k`
dominated by `V`, prove `dim R + trdeg(κ_R/k) = trdeg(F/k)` (HS06 Theorem B.3.2 over the base ring
`k`); hence equality in §0.3 for `R` holds exactly when `V` is without transcendence defect over `k`,
and the inequality of §0.3 for `R` is equivalent to that of LocalFieldsRamificationPartII §5.3 for
`F/k`. Route: the dimension formula over the universally catenary field `k`
(IntegralClosureOfIdealsAndReductionsPartII §8.1 (a)) for a finitely generated `k`-algebra of which `R`
is a localization, and additivity of transcendence degree in `k ⊆ κ_R ⊆ κ_V`.

*Needs:* §0.3; IntegralClosureOfIdealsAndReductionsPartII §8.1 (a); DefectOfValuedFields §8.1;
LocalFieldsRamificationPartII §5.3; Tau Ceti `TauCeti.Excellence.IsUniversallyCatenary`.

**Checks.**
- `F = k(x, y)`, `R = k[x, y]_{(x)}`: `dim R = 1`, `κ_R = k(y)`, `1 + 1 = 2 = trdeg(F/k)`.
- `R = k[x, y]_{(x, y)}` with the order valuation: `2 + 0 = 2`, and `rr + trdeg(κ_V/k) = 1 + 1 = 2`.

### 0.5 Centres of local subrings on integral schemes

Let `X` be an integral scheme with function field `K` (Mathlib's `AlgebraicGeometry.Scheme.functionField`);
germs at the generic point embed `Γ(X, U)`, for `U` nonempty open, and every `𝒪_{X,x}` into `K`. For a
local subring `T` of `K`, a *centre* of `T` on `X` is a point `x` such that `T` dominates `𝒪_{X,x}` (the
order `𝒪_{X,x} ≤ T` of Mathlib's `LocalSubring`, the domination of §0.1). For `T` the valuation ring of
a valuation `V` of `K`, these points are the centre points of the centres of `V` of the Conventions, each
the centre point of exactly one centre: a centre factors through `Spec 𝒪_{X,x}` at its centre point `x`,
and a point `x` with `𝒪_{X,x} ≤ T` gives the centre `Spec T → Spec 𝒪_{X,x} → X`. So (b) extends the
uniqueness of centres on a separated `X` from valuation rings to local subrings. Prove:

- (a) if `U` is a nonempty affine open with `Γ(X, U) ⊆ T`, the point of `U` given by the prime
  `m_T ∩ Γ(X, U)` is a centre of `T`;
- (b) if `X` is separated, `T` has at most one centre;
- (c) for `U` nonempty affine and `x ∈ U`, `𝒪_{X,x}` is the localization of `Γ(X, U)` at the prime of
  `x`, and `x ↦ 𝒪_{X,x}` is a bijection from `U` onto the localizations of `Γ(X, U)` at its primes; if
  `X` is separated and `Γ(X, U) ⊆ 𝒪_{X,x}`, then `x ∈ U`.

Route: (a) `U ≅ Spec Γ(X, U)`, and the local ring at the point given by `m_T ∩ Γ(X, U)` is the
localization there, which `T` dominates. (b) Two centres `x` and `y` give two morphisms `Spec T → X`,
through `Spec 𝒪_{X,x}` and `Spec 𝒪_{X,y}`; both restrict on `Spec K` to the generic point of `X`,
`Spec K` is dense in the integral `Spec T`, and `X` is separated, so they agree (Mathlib's
`AlgebraicGeometry.ext_of_isDominant_of_isSeparated`) and `x = y`. (c) The first statements are the
local rings of an affine scheme. If `Γ(X, U) ⊆ 𝒪_{X,x}`, then `𝒪_{X,x}` has a centre in `U` by (a), and
`x` is also a centre of `𝒪_{X,x}`, so `x ∈ U` by (b).

*Needs:* §0.1; Mathlib `AlgebraicGeometry.Scheme.functionField`, `LocalSubring`,
`AlgebraicGeometry.ext_of_isDominant_of_isSeparated`.

**Checks.**
- On `ℙ¹_k`, with charts `k[x]` and `k[x⁻¹]` in `k(x)`, the local ring `k[x]_{(x)}` has the centre
  `x = 0`.
- On the line with a doubled origin, the two charts both give `k[x]`; the local ring `k[x]_{(x)}` has two
  centres, the two origins, and the local ring of the second origin contains the sections of the first
  chart although that origin is not in it. So separatedness is needed in (b) and (c).

### Examples

The order valuation of `k[x, y]_{(x, y)}` (equality, height one, discrete); the valuation with values
`(1, √2)` (equality, height one, not discrete); the transcendental arc valuation (strict inequality);
the lexicographic valuation of §0.1 (height two, equality, `Γ_V ≅ ℤ²` lexicographic).

### Dependencies

§1.2 (Checks); LocalFieldsRamificationPartII §§5.1–5.3; DefectOfValuedFields §8.1;
IntegralClosureOfIdealsAndReductionsPartII §8.1; Mathlib `LocalSubring`, `ValuationSubring`,
`Algebra.trdeg`, `ringKrullDim`; Tau Ceti `Valuation.centerIdeal`,
`TauCeti.Excellence.IsUniversallyCatenary`.

## Layer 1: regular local rings and monomial valuations

### 1.1 The associated graded ring and expansions with unit coefficients

Let `(R, m)` be a regular local ring of dimension `d` with regular system of parameters `y₁, …, y_d`.
Prove that the associated graded ring `⊕ mⁿ/mⁿ⁺¹` is the polynomial ring `κ_R[Y₁, …, Y_d]` on the classes
of the `yᵢ`, and that for a prime `p = (y₁, …, y_s)` the quotient `R/p` is regular of dimension `d − s`
and `⊕ pⁿ/pⁿ⁺¹ ≅ (R/p)[Y₁, …, Y_s]` (HS06 Corollary 5.5.9; a regular system of parameters is a regular
sequence). Prove the expansion lemma (Mustaţă–Nicaise (MN15) Lemma 2.4.3): if `A` is a Noetherian local
ring, `y₁, …, y_m` generate `m_A`, and `B ⊆ A` is a subring containing the `yᵢ` in which they generate
`B ∩ m_A`, then for every `N` each `f ∈ B` is `Σ_{|β| < N} c_β y^β` plus an element of `(y)^N B`, with
every `c_β ∈ (A^× ∩ B) ∪ {0}`, and these truncations converge in the completion `Â` to an expansion
`Σ c_β y^β`. Call such expansions *admissible*. Prove that in a regular local ring the lowest-degree part
`Σ_{|β| = e} c̄_β Y^β` of an admissible expansion of a nonzero `f` is nonzero, where
`e = max{n : f ∈ mⁿ}`.

*Needs:* Mathlib `IsRegularLocalRing`, `AdicCompletion`; GroebnerGeometry §4.2 (the associated graded
ring `gr_I R` and its generator map from `(R/I)[Y₁, …, Y_s]` for a finite generating family of `I`);
Tau Ceti `TauCeti.IsRegularLocalRing.isDomain`,
`TauCeti.IsRegularLocalRing.isRegular_of_ofList_eq_maximalIdeal`,
`TauCeti.IsRegularLocalRing.quotient_span_singleton`.

**Checks.**
- In `k[x, y]_{(x, y)}`, `y = 1·y` and `y = (1 + x)·y − 1·xy` are two admissible expansions of `y`;
  both have lowest-degree part `Y`.
- Unit coefficients matter: `x² = x·x` has the expansion with coefficient `x` at the exponent
  `(1, 0)`, which is not admissible: no exponent has degree `e = 2` and the coefficient `x` has
  residue `0`, so the lowest-degree part of this expansion is `0`, although `x² ≠ 0`.

### 1.2 Monomial valuations

Let `(R, m)` be a Noetherian regular local ring with regular system of parameters `y₁, …, y_d`, fraction
field `K`, and `α ∈ ℝ_{≥0}^d`. Prove existence and uniqueness of the monomial valuation: there is a
unique real valuation `val_{y,α}` of `K` that is nonnegative on `R`, takes the value `αᵢ` on `yᵢ`, and is
bounded above on `R` by every real valuation with these two properties (the minimality of
Jonsson–Mustaţă (JM12) Proposition 3.1 (iii)). It satisfies, for every nonzero `f ∈ R` and every
admissible expansion `f = Σ c_β y^β` in
`R̂`, `val_{y,α}(f) = min{⟨α, β⟩ : c_β ≠ 0}`, and the same for every truncation of §1.1 whose remainder
lies in the ideal generated by the monomials of weight larger than that minimum (MN15 Proposition 2.4.4,
whose argument does not use the setting of a model over a discrete valuation ring; JM12 Proposition 3.1).
`existsUnique_monomialValuation` states the existence and uniqueness with the minimality, together
with the value `min_{β ∈ s} ⟨α, β⟩` on every finite sum `Σ_{β ∈ s} c_β y^β` with unit coefficients and
distinct exponents, which is an admissible expansion of itself.
Prove further, with `p` the prime generated by the `yᵢ` with `αᵢ > 0` and `s` the number of these:

- the centre of `val_{y,α}` on `R` is `p`, and `val_{y,α}` is trivial exactly when `α = 0`;
- `val_{y,α}` is the monomial valuation of the regular local ring `R_p` for the parameters `yᵢ`,
  `αᵢ > 0` (JM12 Proposition 3.1 (ii));
- it depends on the `yᵢ` only up to multiplication by units of `R`;
- its value group is `Σ ℤαᵢ ⊆ ℝ`; its residue field contains `κ(p)` and has transcendence degree
  `s − rr(Σ ℤαᵢ)` over it, so equality holds in §0.3 for `R_p`, of dimension `s`, which it dominates.
  When every `αᵢ > 0` (`s = d`, `p = m`, `κ(p) = κ_R`) it dominates `R` and equality holds in §0.3 for
  `R` itself; otherwise it does not dominate `R`.

Route. For `α` with positive entries, well-definedness by the lowest weight part of an expansion,
which is nonzero by the polynomial structure of the associated graded ring (MN15's argument through
the compact faces of the Newton polyhedron, valid for any regular local ring), and multiplicativity by
multiplying weight-initial forms in that polynomial ring. For `α` with zeros, pass to the localization
of `R̂` at the prime generated by the `yᵢ` with `αᵢ > 0`, regular with those parameters: grouping an
admissible expansion by the exponents of the positive-weight parameters gives coefficients outside
that prime (their images modulo it are nonzero by §1.1 for the regular quotient), hence units there.
Minimality from the truncations of §1.1.

*Needs:* §1.1; §0.3 (for the equality clause); Mathlib `AddValuation`, `IsRegularLocalRing`,
`AdicCompletion`; Tau Ceti `TauCeti.IsRegularRing.of_isLocalization`,
`TauCeti.IsRegularLocalRing.isDomain`.

**Checks.**
- `R = k[x, y]_{(x, y)}`, `α = (1, √2)`: `val(x + y) = 1`, `val(y² − x³) = min(2√2, 3) = 2√2`,
  `val(xy) = 1 + √2`; value group `ℤ + ℤ√2`, residue field `k`, and `2 + 0 = 2`.
- `α = (1, 1)` gives the order valuation `max{n : f ∈ mⁿ}`: `val(y² − x³) = 2`; its residue field
  `k(y/x)` has transcendence degree `1 = 2 − 1`.
- The minimality clause is what makes the valuation unique: the monomial valuation with weights
  `(1, 2)` in the parameters `(x, y − x)` is also nonnegative on `R` and takes the value `1` at `x` and
  at `y = (y − x) + x`, but it gives `y − x` the value `2`, while the order valuation gives it `1`; it
  is larger on `R`, as minimality requires.
- `α = (1, 0)`: the centre is `(x)`, and `val(x + y) = min(1, 0) = 0`, as it must be since `x + y ∉ (x)`;
  a definition taking the minimum over positive weights only would give `1`. The residue field is `k(y)`,
  that of `R_{(x)}`, of transcendence degree `0 = 1 − 1` over it.
- Mixed characteristic: `R = ℤ_{(p)}[y]_{(p, y)}`, parameters `(p, y)`, `α = (1, 1/2)`:
  `val(p − y²) = 1`, because the initial form `P − Y²` is nonzero in `𝔽_p[P, Y]`; the restriction to
  `ℚ` is the `p`-adic valuation.
- Zero weight in mixed characteristic: the same `R` with `α = (0, 1)`. The centre is the prime `(y)`,
  `R_{(y)} = ℚ[y]_{(y)}`, and `val_{y,α}` is the `y`-adic valuation of `ℚ(y)`, with residue field `ℚ`,
  that of `R_{(y)}`: `s = 1`, `rr = 1`, transcendence degree `0`, and `1 + 0 = 1 = dim R_{(y)}`. A
  residue clause measured over `κ_R = 𝔽_p` would be meaningless, `𝔽_p` not being a subfield of `ℚ`.
- In the setting of JM12 (excellent regular `ℚ`-schemes) and of MN15 §2.4.2 (regular models over a
  discrete valuation ring, `Σ αᵢNᵢ = 1`), `val_{y,α}` is their monomial valuation, and in the latter it
  restricts to the normalised valuation of the base.

### 1.3 The order valuation and Sally's theorem

Prove that for a regular local ring `(R, m)` of dimension `d ≥ 1` the order valuation `val_{y,(1,…,1)}`
is discrete of height one, its valuation ring is `R[m/x]_{(x)}` for every `x ∈ m ∖ m²`, and its residue
field is purely transcendental of degree `d − 1` over `κ_R` (HS06 Theorem 6.7.9). Prove Sally's theorem:
if `R ⊊ S` are regular local rings of the same dimension `d` with the same fraction field, the analytic
spread of `mS` is less than `d` (HS06 Theorem 8.8.1, with Lemma 8.8.2). Here `S` dominates `R`: Cohen's
dimension inequality with `trdeg_R S = 0` (IntegralClosureOfIdealsAndReductionsPartII §8.1 (b)) gives
`d = ht m_S ≤ ht(m_S ∩ R)`, so `m_S ∩ R = m`. Route (HS06): if `ℓ(mS) = d`, the fibre ring of `mS` is a
polynomial ring, which forces `S` inside the order valuation ring of `R`, equal residue fields and
`mS = m_S`; successive approximation then embeds `S` in `R̂`, and `R̂ ∩ K = R`.

*Needs:* §§1.1–1.2; IntegralClosureOfIdealsAndReductionsPartII, Conventions (fibre cone and analytic
spread), §§8.1 (b), 9.6; Mathlib `AdicCompletion` (an element of the completion that lies in `K` lies in
`R`, by faithful flatness of the completion of a Noetherian local ring).

**Checks.**
- `R = k[x, y]_{(x, y)}`: the order valuation ring is `k[x, y/x]_{(x)}`, with residue field `k(y/x)`.
- `R = k[x, y]_{(x, y)} ⊊ S = k[x, y/x]_{(x, y/x)}`: `mS = xS` has analytic spread `1 < 2`.
- Equal dimension is what forces domination: `k[x, y]_{(x, y)} ⊆ k[x, y]_{(x)}` have the same fraction
  field, but the second has dimension `1` and its maximal ideal meets the first in `(x) ≠ m`.

### Examples

Monomial valuations on `k[x, y]_{(x, y)}` with weights `(1, √2)`, `(1, 1)`, `(1, 0)`, `(0, 0)`; the
mixed-characteristic weights `(1, 1/2)` on `ℤ_{(p)}[y]_{(p, y)}`.

### Dependencies

Layer 0; Mathlib `IsRegularLocalRing`, `AddValuation`, `AdicCompletion`; Tau Ceti
`TauCeti.IsRegularLocalRing.isDomain`, `TauCeti.IsRegularLocalRing.isRegular_of_ofList_eq_maximalIdeal`,
`TauCeti.IsRegularLocalRing.quotient_span_singleton`, `TauCeti.IsRegularRing.of_isLocalization`;
GroebnerGeometry §4.2; IntegralClosureOfIdealsAndReductionsPartII §§8.1, 9.6.

## Layer 2: local blow-ups along a valuation

### 2.1 Local blow-ups

Let `(R, m)` be a Noetherian local domain with fraction field `K` and `V` a valuation of `K` dominating
`R`. Define a *local blow-up* of `R` along `V` as a local ring `R[a₁/b₁, …, a_r/b_r]_V` with
`aᵢ, bᵢ ∈ R`, `bᵢ ≠ 0` and `v(bᵢ) ≤ v(aᵢ)`; it is *simple* when `r = 1` (NS14, Definition 2.8). For a
nonzero ideal `I` with generators `u₀, …, u_q`, `v(u₀)` least (so `u₀ ≠ 0`), the local blow-up along `I`
is `R[u₁/u₀, …, u_q/u₀]_V` (NS14, Definition 2.11). Since `R` has fraction field `K`, a local blow-up
is `R[s]_V` for a finite `s ⊆ V` (the fractions `aᵢ/bᵢ`): `IsLocalBlowup R V S` says that the local
subring `S` of `K` is the localization (Mathlib's `LocalSubring.ofPrime`) of the subring `R[s]` of `K`
at the centre of `V` on it, for some finite `s` with `R[s] ⊆ V`. Prove (NS14, Lemmas 2.5, 2.9, 2.10):

- a local blow-up is a Noetherian local domain with fraction field `K`, essentially of finite type
  over `R` and dominated by `V`; conversely every local domain essentially of finite type over `R`,
  with fraction field `K` and dominated by `V`, is a local blow-up (it is `A_q` with `A` finitely
  generated, and domination forces `q = m_V ∩ A`);
- the local blow-up along `I` depends neither on the generators nor on the generator of least value,
  and it is the local ring at the centre of `V` on the blow-up of `Spec R` along `I`, in the chart
  `Ideal.affineBlowup` of an element of least value;
- every local blow-up is a composite of finitely many simple ones, and a local blow-up of a local
  blow-up is a local blow-up;
- for subrings `A ⊆ B ⊆ V` with fraction field `K`, `A_V ⊆ B_V`, with equality when `B` is a
  localization of `A` at a multiplicative set avoiding the centre.

*Needs:* §0.1; Mathlib `Algebra.EssFiniteType`, `IsLocalization.AtPrime`; Tau Ceti
`Ideal.affineBlowup`, `Valuation.centerIdeal`.

**Checks.**
- `R = k[x, y]_{(x, y)}` with the order valuation: the local blow-ups along `m` with `u₀ = x` and with
  `u₀ = y` are both `k[x, y/x]_{(x)}`, the valuation ring itself.
- The cusp `R = k[t², t³]_{(t², t³)}` with `V = k[t]_{(t)}`: the simple local blow-up by `t³/t²` is
  `k[t]_{(t)}`, regular after one step.
- Localizing `R[a/b]` at a prime other than the centre of `V` gives a ring not dominated by `V`: for
  the order valuation and `a/b = y/x`, the maximal ideal `(x, y/x − 1)` of `k[x, y/x]` contains
  `y/x − 1`, a unit of `V`.

### 2.2 Monoidal and quadratic transforms

For a regular local ring `R`, a valuation `V` dominating it and a nonzero prime `p` generated by part
`y₁, …, y_s` (`s ≥ 1`) of a regular system of parameters `y₁, …, y_d`, the *monoidal transform* of `R`
along `V` with centre `p` is the local blow-up along `p`; it is *quadratic* when `p = m` (KK05 §4). Prove
that a monoidal transform is a regular local ring of dimension at most `dim R`, dominated by `V`, and
that if `y₁` has least value on `p` and every `yᵢ/y₁` (`2 ≤ i ≤ s`) lies in `m_V`, then
`y₁, y₂/y₁, …, y_s/y₁, y_{s+1}, …, y_d` is a regular system of parameters of it, of dimension `d` (KK05
§4). Route: the chart `R[p/y₁]` is `R[Y₂, …, Y_s]/(y₁Yᵢ − yᵢ)` and modulo `y₁` it is `(R/p)[Y₂, …, Y_s]`
(HS06 Corollary 5.5.9); a localization of a polynomial ring over a regular ring is regular, and `y₁` is a
nonzerodivisor, so the local ring at the centre is regular; its dimension is bounded by the dimension
inequality.

*Needs:* §§1.1, 2.1; Mathlib `MvPolynomial.isRegularRing_of_isRegularRing`; Tau Ceti
`TauCeti.IsRegularLocalRing.of_quotient_nonZeroDivisor`; IntegralClosureOfIdealsAndReductionsPartII
§8.1 (b).

**Checks.**
- `R = k[x, y]_{(x, y)}`, `v(x) = 1`, `v(y) = √2`: the quadratic transform is `k[x, y/x]_{(x, y/x)}`
  with `v(y/x) = √2 − 1 > 0`, of dimension `2`; for the order valuation it is the discrete valuation
  ring `k[x, y/x]_{(x)}`, of dimension `1 < 2`.
- The centre must be generated by part of a regular system of parameters: the local blow-up of
  `k[x, y]_{(x, y)}` along `(x², y²)` for the order valuation is the localization of
  `k[x, y, w]/(x²w − y²)` at `(x, y)`, one-dimensional with maximal ideal `(x, y)` not principal, since
  `(y/x)² = w` and `y/x` is not in the ring: not regular.

### 2.3 Local blow-ups and composite valuations

Let `V = W ∘ V̄` dominate `R`, with `p` the centre of `W` on `R`. Prove (NS14, Lemma 2.12, Corollaries
2.13, 2.14, Lemma 2.15, Corollary 2.17, Lemmas 2.18, 2.19):

- every finite sequence of local blow-ups of `R_p` along `W` is realised, after localizing at the
  centre of `W`, by a finite sequence of local blow-ups of `R` along `V`;
- every finite sequence of local blow-ups of `R/p` along `V̄ ∩ κ(p)` lifts to a sequence of local
  blow-ups of `R` along `V` that keeps the localization at the centre of `W` and induces the given one
  modulo that centre;
- if `R_p` and `R/p` are regular, `y₁, …, y_r ∈ p` is a regular system of parameters of `R_p` and
  `a ∈ m ∖ p`, then for any further `y_{r+1}, …, y_{r+s} ∈ p` the local blow-up along
  `(a, y₁, …, y_{r+s})` keeps `R/p` and its localization at the centre of `W` is regular with parameters
  `y₁/a, …, y_r/a`;
- in the setting of the third assertion, let `y₁, …, y_{r+s}` generate `p`. For each `k` there is
  `a ∈ R ∖ p` with `a·y_{r+k} ∈ (y₁, …, y_r)`, since the `yᵢ` with `i ≤ r` generate `pR_p`; for such an
  `a`, on the local blow-up along `(a, y₁, …, y_r)`, without the further generators, `y_{r+k}` lies in
  `(y₁/a, …, y_r/a)` and the centre of `W` is generated by `y₁/a, …, y_r/a` and the `y_{r+j}`, `j ≠ k`:
  one generator fewer (NS14, §3.1, proof of Theorem 1.1). Route: `a` is a unit for `W`, so an element
  of `R[y₁/a, …, y_r/a]` of positive `W`-value has its constant term in `p`, and `p` lies in the ideal
  of the listed generators (`yᵢ = a·(yᵢ/a)`).

*Needs:* §§0.1, 2.1.

**Checks.**
- For `R = (k[x, y, z]/(z² − xy))_{(x, y, z)}` and `p = (x, z)`: `R_p` is a discrete valuation ring
  (`y` is a unit and `x = z²/y`) and `R/p = k[y]_{(y)}` is regular, but `R` is not regular. Regularity of
  `R_p` and of `R/p` does not give regularity of `R`, and the third assertion alone keeps both; the
  fourth repairs it: `y·x = z²` lies in `(z)`, so `a = y`, and the local blow-up along `(y, z)` is
  `k[y, z/y]` localized (`x = y·(z/y)²`), regular, with the centre of `W` generated by `z/y`.
- The further generators stay out of the centre: for `R = (k[x, y, z]/(z² − xy²))_{(x, y, z)}` and
  `p = (x, z)` (`R_p` has parameter `z`), `y²·x = z²`, and the local blow-up along `(y², z)` is
  `k[y, z/y²]` localized (`x = y²·(z/y²)²`), regular; the one along `(y, z, x)`, of the form of the
  third assertion with `a = y`, is `z′² = x′y` in `z′ = z/y`, `x′ = x/y`, a quadric cone again.

### 2.4 Two-dimensional regular local rings

Prove that if `R ⊆ T` are two-dimensional regular local rings with the same fraction field (`T` then
dominates `R`, as in §1.3), there is a unique chain `R = R₀ ⊆ R₁ ⊆ … ⊆ R_n = T` in which `R_{i+1}` is a
quadratic transform of `Rᵢ` along every valuation dominating `T` (HS06 Definition 14.5.1, Theorem
14.5.2, after Abhyankar); and that for every valuation `V` dominating `R` the quadratic transforms of `R`
along `V` either stop at a ring of dimension at most one, which is then `V` itself, or form an infinite
chain whose union is `V` (Abhyankar 1956 (A56v), Lemma 12, cited by locator). Route (HS06): by Sally's
theorem (§1.3) the analytic spread of `m_R T` is at most one, so `m_R T` is principal (principal ideals
of the normal domain `T` are integrally closed); this gives the first quadratic transform inside `T`,
unique by comparing two charts; an infinite chain inside `T` would have a valuation ring as union
(HS06's argument, which uses that `T` is Noetherian) and would make `T` a valuation ring. Along `V`, a
member of dimension one is a discrete valuation ring dominated by `V`, hence `V` (valuation rings are
maximal for domination); the union of an infinite sequence is `V` by A56v.

*Needs:* §§1.3, 2.1–2.2; IntegralClosureOfIdealsAndReductionsPartII §8.1 (b); Mathlib
`ValuationSubring.isMax_toLocalSubring`.

**Checks.**
- `R = k[x, y]_{(x, y)}`, `T = k[x, y/x²]_{(x, y/x²)}`: the chain has length two, through
  `R₁ = k[x, y/x]_{(x, y/x)}`.
- For `v(x) = 1`, `v(y) = √2` the quadratic sequence is infinite (the parameters follow the continued
  fraction of `√2`) and its union is the valuation ring; for the order valuation it stops after one
  step at `V`.

### 2.5 Quasi-monomial valuations

A real valuation `v` of `K` dominating a Noetherian local domain `R` is *quasi-monomial on `R`* when some
local blow-up `R′` of `R` along `v` is regular and `v = val_{y,α}` for a regular system of parameters `y`
of `R′` and some `α` (JM12 §3.1, in the local form of Teissier 2014 (Te14) Definition 7.23). Prove that
if `R` is universally catenary, a quasi-monomial valuation on `R` attains equality in §0.3 (for regular
excellent `ℚ`-schemes, the first half of the proof of JM12 Proposition 3.7). Route: `v`
dominates `R′`, so every `αᵢ > 0` and equality holds on `R′` (§1.2), and the dimension formula for the
birational local blow-up gives `dim R′ + trdeg(κ_{R′}/κ_R) = dim R`
(IntegralClosureOfIdealsAndReductionsPartII §8.1 (a), (c)).

*Needs:* §§0.3, 1.2, 2.1; IntegralClosureOfIdealsAndReductionsPartII §8.1; Tau Ceti
`TauCeti.Excellence.IsUniversallyCatenary`.

**Checks.**
- The order valuation of `k[x, y]_{(x, y)}` and the valuation with values `(1, √2)` are
  quasi-monomial on `R` itself.
- The transcendental arc valuation of §0.3 is not quasi-monomial on `k[x, y]_{(x, y)}`: it gives the
  strict inequality `1 < 2`.

### 2.6 Points of the blow-up of a submodule of a field

Let `A` be a subring of a field `K` and `M` a nonzero `A`-submodule of `K`. A local subring `R` of `K` is a
*blow-up point* of `M` over `A` when `A ⊆ R`, `R·M = R·x` for some `x ∈ K`, and `R ⊆ S` for every local
subring `S ⊇ A` of `K` with `S·M` principal and `S` dominated by `R` (Mathlib's `LocalSubring` order). For
nonzero `g ∈ M`, the *chart* `A[M/g]` is the subring of `K` generated by `A` and the `x/g`, `x ∈ M`.
Prove:

- (a) a blow-up point `R` of `M` over `A` has `R·M = R·g` for some nonzero `g ∈ M`, and is the
  localization of `A[M/g]` at the prime `m_R ∩ A[M/g]`;
- (b) every localization of a chart `A[M/g]` at a prime is a blow-up point of `M` over `A`;
- (c) `M` and `Mⁿ`, `n ≥ 1`, have the same blow-up points over `A`;
- (d) if `A` is a finitely generated algebra over a ring `k` and `M` is a finitely generated `A`-module,
  every chart is a finitely generated `k`-algebra and every blow-up point is essentially of finite type
  over `k`;
- (e) every local subring `S ⊇ A` of `K` over which `M` is principal dominates a blow-up point of `M` over
  `A`;
- (f) if `M ⊆ A` and `R·M = R` for a blow-up point `R` of `M` over `A`, then `R` is the localization of
  `A` at the prime `m_R ∩ A`.

By (b), the local blow-ups of §2.1 along an ideal are blow-up points of that ideal. Route: (0) if `R` is
local and `R·M = R·x ≠ 0`, write `x = ∑ rᵢyᵢ` with `yᵢ = x·uᵢ ∈ M` and `uᵢ ∈ R`; then `∑ rᵢuᵢ = 1`, so
some `uᵢ` is a unit of `R` and `R·M = R·yᵢ`; and if `R·Mⁿ = R·x ≠ 0`, then `1 = ∑ mᵢnᵢ′` with `mᵢ ∈ M` and
`nᵢ′ ∈ x⁻¹·R·Mⁿ⁻¹`, every `mᵢnᵢ′` in `R`, some `mᵢnᵢ′` a unit `u` of `R`, and `m = mᵢ·(m·nᵢ′·u⁻¹)` for
`m ∈ M`, so `R·M = R·mᵢ`. (a) By (0), `R·M = R·g` with `g ∈ M`, so `A[M/g] ⊆ R`; the localization `S` of
`A[M/g]` at `m_R ∩ A[M/g]` is local, contains `A`, has `S·M = S·g` and is dominated by `R`, and
minimality gives `R ⊆ S ⊆ R`. (b) Let `R` be the localization of `A[M/g]` at a prime, so `R·M = R·g`, and
let `S ⊇ A` be local, dominated by `R`, with `S·M = S·h`, `h ∈ M` by (0). Then `g/h ∈ S` and `h/g ∈ R`,
so `g/h` is a unit of `R`, hence of `S`; so `M/g ⊆ S` and `A[M/g] ⊆ S`, and the elements of `A[M/g]` that
are units of `R` are units of `S`, so `R ⊆ S`. (c) By (0), principality over a local ring is the same for
`M` and `Mⁿ`, and minimality only involves principality. (d) If `M = A·x₁ + ⋯ + A·x_m`, then
`A[M/g] = A[x₁/g, …, x_m/g]`, and (a) gives the rest. (e) By (0), `S·M = S·g` with `g ∈ M`, so
`A[M/g] ⊆ S`; the localization of `A[M/g]` at `m_S ∩ A[M/g]` is dominated by `S` and is a blow-up point
by (b). (f) By (0), `R·M = R·g` with `g ∈ M`, and `g` is a unit of `R` since `R·M = R`. So `g ∈ A` lies
outside `𝔭 = m_R ∩ A`, and the localization `A_𝔭` lies in `R`, has `A_𝔭·M = A_𝔭`, and is dominated by
`R`, because an element `a/s` of `A_𝔭` that is a unit of `R` has `a ∉ 𝔭`. Minimality gives
`R ⊆ A_𝔭 ⊆ R`.

*Needs:* §2.1; Mathlib `LocalSubring`, `Algebra.adjoin`, `Algebra.EssFiniteType`,
`IsLocalization.AtPrime`.

**Checks.**
- For `A = k[x, y]` and `M = A·x + A·y`, the charts at `x` and `y` are `k[x, y/x]` and `k[x/y, y]`, whose
  localizations at primes are the local rings of the blow-up of the origin.
- Minimality is needed: the valuation ring `V` of the order valuation of `R₀ = k[x, y/x]_{(x, y/x)}`
  contains `A`, is local and has `M·V = x·V`, but dominates `R₀` and differs from it, having dimension
  `1` where `R₀` has dimension `2`. Minimality runs down the domination order: `R₀` is a blow-up point
  by (b) although `V` dominates it, so the reversed condition, `S ⊆ R` for every such `S` dominating
  `R`, would reject `R₀` and admit `V`.
- For `M² = A·x² + A·xy + A·y²`, the chart at `x²` is `k[x, y, y/x, y²/x²] = k[x, y/x]`, the chart of `M`
  at `x`.
- In (f), the localization `R` of `A = k[x, y]` at `(x)` is a blow-up point of `M = A·x + A·y` with
  `R·M = R`, as `y` is a unit of `R`, and it is a localization of `A`. The point `R₀` above has
  `R₀·M = x·R₀ ≠ R₀`, and it is not a localization of `A`.
- `M ⊆ A` is needed in (f): for `M = A + A·(y/x)`, the localization `R₀` of the chart `A[M/1] = k[x, y/x]`
  at `(x, y/x)` is a blow-up point of `M` by (b) with `R₀·M = R₀`, but `m_{R₀} ∩ A = (x, y)` and `y/x`
  does not lie in the localization of `A` at `(x, y)`.

### Examples

Local blow-ups of `k[x, y]_{(x, y)}` along the order valuation (one step reaches the valuation ring)
and along the values `(1, √2)` (an infinite quadratic sequence); the cusp resolved by one simple local
blow-up; the quadric cone `z² = xy`, whose regular localization and quotient at `(x, z)` do not make it
regular.

### Dependencies

Layers 0–1; Mathlib `Algebra.EssFiniteType`, `IsLocalization.AtPrime`,
`MvPolynomial.isRegularRing_of_isRegularRing`, `ValuationSubring.isMax_toLocalSubring`; Tau Ceti
`Ideal.affineBlowup`, `TauCeti.IsRegularLocalRing.of_quotient_nonZeroDivisor`,
`TauCeti.Excellence.IsUniversallyCatenary`; IntegralClosureOfIdealsAndReductionsPartII §8.1.

## Layer 3: the local uniformization properties

### 3.1 Local uniformization and monomialization at a local ring

Let `V` dominate the Noetherian local domain `R`. Define: `V` has *local uniformization* on `R` when
some local blow-up of `R` along `V` is regular (NS14, Definition 2.20; a finite sequence of local
blow-ups is one local blow-up, §2.1); `V` has *monomialization* on `R` when
for every finite family of nonzero `f₁, …, f_q ∈ R` some regular local blow-up `R′` has a regular system
of parameters `u` in which every `fᵢ` is an `R′`-monomial (NS14, Definition 2.21); and
*monomialization with divisibility* when moreover, ordering `v(f₁) ≤ … ≤ v(f_q)`, `f₁ | f₂ | … | f_q`
in `R′` (NS14, Definition 2.22). `HasLocalUniformization R V` is the first property: some `S` with
`IsLocalBlowup R V S` is a regular local ring. Prove:

- monomialization with divisibility implies monomialization, which implies local uniformization
  (the empty family);
- each property holds on `R` when it holds on some local blow-up of `R` along `V`, and local
  uniformization holds trivially when `R` is regular;
- if `R′` is regular with parameters `u`, a monomial in `u` stays a monomial in the parameters of a
  monoidal transform along `V` whose centre is generated by members of `u` and satisfies the
  hypothesis of §2.2 on values.

*Needs:* §§2.1–2.2.

**Checks.**
- `R = k[x, y]_{(x, y)}`, `v(x) = 1`, `v(y) = √2`, `f₁ = x`, `f₂ = y`: both are monomials in `R`, but
  `x ∤ y` in `R`; the quadratic transform `k[x, y/x]_{(x, y/x)}` has `y = x·(y/x)`, giving divisibility.
- `f = x + y` with the order valuation: in `k[x, y/x]_{(x)}` it is `x·(1 + y/x)` with `1 + y/x` a unit.

### 3.2 The four forms on schemes

Let `X` be an integral Noetherian scheme with function field `K`, `V` a valuation of `K` with centre
`x` on `X`, and `R = O_{X,x}`. Prove that the following are equivalent (NS14, Definitions 2.8, 2.11,
2.20, Lemmas 2.9, 2.10; Novacoski–Spivakovsky 2016 (NS16) §2; T24 Definition 2.1.6; Temkin 2013 (T13)
Remark 1.3.4 for models of function fields):

- (a) `V` has local uniformization on `R`;
- (b) `V` dominates a regular local ring, essentially of finite type over `R`, with fraction field `K`;
- (c) for some nonzero ideal sheaf `I` of finite type, the blow-up of `X` along `I` is regular at the
  centre of the lift of `V`;
- (d) some modification of `X` is regular at the centre of the lift of `V`.

`hasLocalUniformization_tfae` states the equivalence of (a), (c) and (d) for a centre
`c : Spec V → X` (`IsCentre V c`), with `x` the image of the closed point and, in (c) and (d), a
morphism from `Spec V` over `c` whose image of the closed point is a regular point; (b) is (a) by
§2.1.

The forms (c) and (d), and the cofinal forms of §3.3, rest on three facts on blow-ups. Let `X` be an
integral scheme with function field `K`, `I` a nonzero quasi-coherent ideal sheaf and `b : X′ → X` the
blow-up along `I`. Prove that `X′` is integral (stacks, Tag 02ND); that if `I` is of finite type, `b`
is a modification, an isomorphism over the dense open `X ∖ V(I)`; and that if moreover `X` is
Noetherian (so is `X′`, of finite type over `X`) and `I′` is a nonzero ideal sheaf on `X′`, the
composite of `b` with the blow-up of `X′` along `I′` is isomorphic over `X` to the blow-up of `X` along a
nonzero ideal sheaf of finite type whose zero locus is `V(I) ∪ b(V(I′))` as a set (stacks, Tag 080B,
both parts). By induction, the composite of a finite sequence of such blow-ups, each of the scheme the
previous one produces, is the blow-up of `X` along a nonzero ideal sheaf of finite type. Route. Over an
affine open `Spec A` of `X` the charts `Spec A[I/a]` with `a` a nonzero section of `I` cover the preimage
(the chart of `a = 0` is empty); each is the spectrum of a subring of `K` and contains the generic point
of the open `b⁻¹(X ∖ V(I))`, which `b` maps isomorphically onto the irreducible `X ∖ V(I)`, so `X′` is
reduced and irreducible. `b` is proper and an isomorphism over `X ∖ V(I)` (Tau Ceti), and `X ∖ V(I)`
contains `D(a)` for a nonzero section `a`, so it is dense in `X` and its preimage dense in `X′`. For the
composite (stacks, Tag 080B) the centre is `V(I·J)` for an ideal sheaf `J` of finite type with
`V(J) = V(I) ∪ b(V(I′))` that cuts out `V(I′)` over `X ∖ V(I)`; the blow-up of `X` along `I·J` is that
of `X′` along `J·O_{X′}`, which the universal property of the blow-up identifies with that of `X′` along
`I′`. Its ideal sheaf is nonzero: `b` is an isomorphism over the generic point of `X`, whose preimage,
the generic point of the integral `X′`, is not in `V(I′)`.

Route. The lift of `V` in (c) and (d) exists and is unique by the valuative criterion, as the blow-up
along a nonzero ideal sheaf of finite type and every modification are proper and isomorphisms over a
dense open of the integral `X`. (a) ⇔ (b) is §2.1. (b) ⇒ (c): write the regular ring as `R[a₁, …, a_r]_V`
with `aᵢ ∈ V`; choose an affine open `Spec A ∋ x` and `aᵢ = bᵢ/c` with `bᵢ, c ∈ A`; as `c` has least
value among `c, b₁, …, b_r`, the centre of `V` on the blow-up of `Spec A` along `(c, b₁, …, b_r)` lies in
the `c`-chart, whose local ring there is the given one (NS14, Lemma 2.10); this blow-up of `Spec A` is
centred off the nonempty `D(c)` and extends to a blow-up of `X` along an ideal of finite type whose
centre is also disjoint from `D(c)`, hence nonzero, and whose restriction to `Spec A` is the given
blow-up (the Stacks project (stacks), Tag 080M; Tau Ceti's
`AlgebraicGeometry.Scheme.IdealSheafData.exists_blowup_extension`). (c) ⇒ (d): a blow-up of the integral
`X` along a nonzero ideal of finite type is a modification (above). (d) ⇒ (b): the local
ring at the centre on a modification is essentially of finite type over `R`, has fraction field `K`
(`TauCeti.AlgebraicGeometry.IsModification.birational`) and is dominated by `V`.

*Needs:* §§2.1, 3.1; Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.blowup`,
`AlgebraicGeometry.Scheme.IdealSheafData.blowupChart`,
`AlgebraicGeometry.Scheme.IdealSheafData.isProper_blowupToBase`,
`AlgebraicGeometry.Scheme.IdealSheafData.isIso_blowupToBase_restrict_of_disjoint_support`,
`AlgebraicGeometry.Scheme.IdealSheafData.existsUnique_comp_blowupToBase_eq_of_isEffectiveCartier`,
`AlgebraicGeometry.Scheme.IdealSheafData.exists_blowup_extension`, `Ideal.affineBlowup`,
`TauCeti.AlgebraicGeometry.IsModification`, `TauCeti.AlgebraicGeometry.IsModification.birational`;
Mathlib `AlgebraicGeometry.IsProper.eq_valuativeCriterion`; AdicCoefficientsAndComparisonsPartII §PA.1.3;
SchemeAndStackFoundations §4.11.

**Checks.**
- The ideal in (c) must be nonzero: the blow-up along the zero ideal is empty.
- On the line with doubled origin and `V = k[t]_{(t)}`, `V` has two centres; the statement is about the
  centre given with `V`, and both local rings are regular here.
- The cusp `Spec k[t², t³]` with `V = k[t]_{(t)}`: (c) holds with the ideal `(t², t³)`.
- On `A²` over a field, the blow-up of the origin followed by the blow-up of the point `x = y/x = 0` of
  the exceptional curve is the blow-up of `A²` along `(x, y)·(x², y) = (x³, xy, y²)`, whose zero locus is
  the origin, as `V(I) ∪ b(V(I′))` requires: in the chart `y = x·y₁` the ideal `(x², y)` becomes
  `x·(x, y₁)`, an invertible ideal times the ideal of the point, and in the other chart it is invertible.
  The reduced origin as centre gives only the first blow-up.
- Integrality of `X` is used for the modification: for `X = Spec k[x, y]/(xy)` and `I = (x)` the blow-up
  is `Spec k[x]`, mapping onto the component `V(y)`, and no dense open of `X` has an isomorphic preimage,
  since points of `V(x)` off the origin have none.

### 3.3 The cofinal and logarithmic forms

Let `X` be an integral scheme and `V` a valuation of its function field with a centre on `X`. In this
section a *blow-up* of `X` is the blow-up `Bl_Z(X) → X` along a nonzero ideal sheaf of finite type, that
is, along a closed subscheme `Z ≠ X` of finite presentation; it is integral, proper, and an isomorphism
over the dense open `X ∖ Z` (§3.2; stacks, Tag 02ND), so `V` lifts to it uniquely. A *desingularization
of `X` along `V`* is a blow-up `Bl_Z(X) → X` regular at the centre of the lift of `V`; for a closed
`D ⊊ X`, a *log desingularization of `(X, D)` along `V`* is a blow-up `f : Bl_Z(X) → X` regular at the
centre `x′` of the lift and such that the reduced `f⁻¹(D ∪ Z)` is a strict normal crossings divisor at
`x′` (T24 §2.1.4, Definition 2.1.6). `V` is *uniformizable* when the desingularizations along `V` are
cofinal among the blow-ups of `X` (every blow-up `X′ → X` has a desingularization `X″ → X` factoring
through it), and *log uniformizable* when for every closed `D ⊊ X` the log desingularizations of `(X, D)`
are cofinal (T24 Definition 2.1.9, which with the conventions of its §1.3 also admits the centre `Z = X`;
the restriction to `Z ≠ X` is this roadmap's, see the Checks). For a centre `c` of `V`,
`IsUniformizable V c` is the cofinal form: for every nonzero ideal sheaf `I` of finite type there are a
nonzero ideal sheaf `J` of finite type, a morphism over `X` from the blow-up along `J` to the blow-up
along `I`, and a lift of `c` to the blow-up along `J` whose image of the closed point is a regular point.
Prove, for Noetherian `X`:

- uniformizable implies the four forms of §3.2, and log uniformizable implies uniformizable;
- if `𝒮` is a class of integral Noetherian schemes closed under blow-ups (along nonzero ideal sheaves, as
  above) and every member has a (log) desingularization along every valuation with a centre on it, every
  such valuation is (log) uniformizable (T24 Remark 2.1.11 (ii)). Route: a desingularization of a blow-up
  `X₁ → X` along the lift of `V` composes with `X₁ → X` to a blow-up of `X` (§3.2; stacks, Tag 080B,
  whose centres of finite presentation are all closed subschemes of a Noetherian scheme). The composite
  of `f₁ : X₁ = Bl_{Z₁}(X) → X` and `f₂ : Bl_{Z₂}(X₁) → X₁` is the blow-up along a centre equal to
  `Z₁ ∪ f₁(Z₂)` as a set (§3.2; Tag 080B (1)), again not all of `X`: `f₁(Z₂)` is closed and misses the
  generic point, over which `f₁` is an isomorphism. In the logarithmic case apply the hypothesis to
  `(X₁, f₁⁻¹(D ∪ Z₁))`, where `f₁⁻¹(D ∪ Z₁) ≠ X₁` since `D ∪ Z₁ ≠ X` for the irreducible `X` and `f₁` is
  an isomorphism over the nonempty `X ∖ (D ∪ Z₁)`: as `f₁` is an isomorphism off `f₁⁻¹(Z₁)`,
  `f₁⁻¹(f₁(Z₂)) ⊆ Z₂ ∪ f₁⁻¹(Z₁)`, so `(f₁f₂)⁻¹(D ∪ Z₁ ∪ f₁(Z₂)) = f₂⁻¹(f₁⁻¹(D ∪ Z₁) ∪ Z₂)`.

*Needs:* §3.2; SchemeAndStackFoundations §4.17; AdicCoefficientsAndComparisonsPartII §PA.0.8; Tau Ceti
`AlgebraicGeometry.Scheme.IdealSheafData.blowup`,
`AlgebraicGeometry.Scheme.IdealSheafData.isProper_blowupToBase`; Mathlib
`AlgebraicGeometry.IsProper.eq_valuativeCriterion`.

**Checks.**
- For regular `X` the identity is a desingularization, but cofinality is a further condition: the
  blow-up of `A²` along `(x², y²)` is not regular at the centre of the order valuation at the origin
  (§2.2, Checks), and must itself be dominated by a desingularization.
- `D = V(xy) ⊆ A²` with the order valuation at the origin: the blow-up of the origin is a log
  desingularization, `V(xy) ∪ E` being a strict normal crossings divisor at the generic point of `E`.
- The centre `Z = X` is excluded: on `X = A¹_ℚ` with `V = ℚ[t]_{(t)}`, the blow-up along the zero ideal
  is empty, while a desingularization carries the lift of `V`, so it is nonempty and has no `X`-morphism
  to the empty scheme; admitting that blow-up would make no valuation uniformizable, and no class of
  integral schemes containing `A¹_ℚ` would be closed under blow-ups. Every blow-up of `A¹_ℚ` along a
  nonzero ideal is an isomorphism (a nonzero ideal of `ℚ[t]` is invertible) and regular, hence a
  desingularization, and `V` is uniformizable.

### 3.4 Uniformization of function fields over a base

Let `F/K` be a function field, `V` a valuation of `F`, `R ⊆ V ∩ K` a subring with fraction field `K`, and
`Z ⊂ V` finite. The pair `(V, Z)` is *smoothly `R`-uniformizable* (any `R`) when `V` has a centre `x` on
some `R`-model `X` of `F` with `Z ⊆ O_{X,x}` and `X → Spec R` smooth at `x`; for Noetherian `R` it is
*`R`-uniformizable* when `V` is centred at a regular point `x` of some `R`-model `X` of `F` with
`Z ⊆ O_{X,x}`. `V` is (smoothly) `R`-uniformizable when the pair `(V, ∅)` is, and *strongly* (smoothly)
`R`-uniformizable when every pair `(V, Z)` is (KK05 §1; KK09 §1). The monomial forms add that every
nonzero element of `Z` is an `O_{X,x}`-monomial in a regular system of parameters. Prove:

- for Noetherian `R`, if `V` is strongly `R`-uniformizable, then for every `R`-model `Y` on which `V`
  has a centre `y`, (b) of §3.2 holds at `O_{Y,y}` (take for `Z` generators of an affine coordinate ring
  around `y`; KK05 §1);
- smoothly `R`-uniformizable implies `R`-uniformizable when `R` is regular;
- over a perfect field `K = R`, the two notions agree.

*Needs:* §3.2; §3.5 (Checks); Tau Ceti `TauCeti.AlgebraicGeometry.IsRegular.of_smooth`;
SchemeAndStackFoundations §4.13; Mathlib `Algebra.IsSmoothAt`.

**Checks.**
- `F = k(x)`, `V = k[x]_{(x)}`: `A¹_k` at `0` is smooth, and `Z = {x + x²}` is the monomial `x·(1 + x)`.
- Over the imperfect `k = 𝔽_p(t)`, `F = k(x)` and `V` the local ring of `k[x]` at `x^p − t`: `A¹_k` is
  smooth over `k` at the centre although `κ_V = k(t^{1/p})` is inseparable over `k`.
- Smoothness asks for no regular centre, and over a non-Noetherian `R` it is the only notion: for
  `E = k(x, y)` with `v(x) = 1`, `v(y) = √2` and `R = V_E`, every `V_E`-model of `E` on which `V_E` has a
  centre `x` has `O_{X,x} = V_E` (it contains `V_E` and is dominated by it), which is not Noetherian;
  `Spec V_E` is smooth over `V_E`, so `V_E` is strongly smoothly `V_E`-uniformizable, as §3.5 requires
  for `F = E`.

### 3.5 Étale ascent and the absolute inertia field

Prove (KK05 Lemma 5.1; KK09 Lemma 3.7): let `E` be a function field over `K`, `F/E` a finite extension
of valued fields with `F` in the absolute inertia field of `E` (DefectOfValuedFields, Conventions),
`R ⊆ V_E ∩ K` a regular local ring with fraction field `K` dominated by `V_E`, and `Z ⊂ V_F` finite.
Then `V_F` is a localization of a standard étale `V_E`-algebra, and there is a finite `Z′ ⊂ V_E`, built
from such a presentation and from
representations of the elements of `Z`, such that if `(V_E, Z′)` is `R`-uniformizable then `(V_F, Z)` is
`R`-uniformizable on a model étale at the centre over a model of `E`, with the same dimension, the same
smoothness over `R` when `R` is a field, and every nonzero element of `Z` a monomial in the same
parameters when the corresponding elements of `Z′` are. Conversely, if `V_F` is smoothly
`R′`-uniformizable for some `R′ ⊆ V_E` with fraction field `E`, then `V_F` is essentially étale over
`V_E`; this holds exactly when `F` lies in the absolute inertia field of `E`, and then `V_F` is strongly
smoothly `V_E`-uniformizable.

Route. Essentially étale and inertia field agree by LocalFieldsRamificationPartII §2.1 with §2.3. A
standard étale presentation at the centre exists by Mathlib's local structure theorem; its structure
constants go into `Z′`, so the presentation descends to the uniformizing algebra of `E`, along which
regularity and smoothness ascend. For the converse, a smooth algebra at the centre is étale over a
polynomial ring (Mathlib), and an étale `V_E`-algebra localized at a prime over `m_{V_E}` is a valuation
ring contained in `V_F`, hence equal to it.

*Needs:* §3.4; LocalFieldsRamificationPartII §§2.1, 2.3; DefectOfValuedFields, Conventions; Mathlib
`Algebra.IsStandardEtale`, `Algebra.IsEtaleAt.exists_isStandardEtale`,
`Algebra.IsSmoothAt.exists_isStandardEtale_mvPolynomial`; Tau Ceti
`TauCeti.IsRegularLocalRing.of_flat_of_formallyUnramified`.

**Checks.**
- `E = ℚ(t)` with the `t`-adic valuation and `F = E(√(1 + t))`: `√(1 + t)` lies in the henselization of
  `E`, `V_F` is étale over `V_E` at the centre, and `t` stays a parameter.
- `F = E(√t)` has `e = 2`; it is not in the inertia field and `V_F` is not essentially étale over `V_E`.

### Examples

The four forms for the cusp; uniformizing models of `k(x)` along its valuations; the étale ascent along
`√(1 + t)`.

### Dependencies

Layers 0–2; Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.blowup`,
`AlgebraicGeometry.Scheme.IdealSheafData.blowupChart`,
`AlgebraicGeometry.Scheme.IdealSheafData.isProper_blowupToBase`,
`AlgebraicGeometry.Scheme.IdealSheafData.isIso_blowupToBase_restrict_of_disjoint_support`,
`AlgebraicGeometry.Scheme.IdealSheafData.existsUnique_comp_blowupToBase_eq_of_isEffectiveCartier`,
`AlgebraicGeometry.Scheme.IdealSheafData.exists_blowup_extension`, `Ideal.affineBlowup`,
`TauCeti.AlgebraicGeometry.IsModification`, `TauCeti.AlgebraicGeometry.IsRegular.of_smooth`,
`TauCeti.IsRegularLocalRing.of_flat_of_formallyUnramified`; Mathlib `Algebra.IsSmoothAt`,
`AlgebraicGeometry.IsProper.eq_valuativeCriterion`, `Algebra.IsStandardEtale`;
LocalFieldsRamificationPartII §§2.1, 2.3; DefectOfValuedFields, Conventions;
AdicCoefficientsAndComparisonsPartII §§PA.0.8, PA.1.3; SchemeAndStackFoundations §§4.11, 4.13, 4.17.

## Layer 4: monomial charts

### 4.1 Perron transforms

Let `A` be a regular local ring with regular system of parameters `z₁, …, z_n`, dominated by a
valuation `v` for which `v(z₁), …, v(z_n)` are rationally independent. For `J ⊆ {1, …, n}` and `j ∈ J`
with `v(z_j)` least on `J`, the *Perron transform* `A → A_{J,j}` is the monoidal transform along `v`
with centre `(zᵢ : i ∈ J)` (§2.2), with parameters `zᵢ/z_j` for `i ∈ J ∖ {j}` and `zᵢ` otherwise; on
exponent vectors it is the matrix replacing the `j`-th entry by the sum of the entries over `J`
(de Moraes–Novacoski (dMN20) §2; for `|J| = 2` it is C22's primitive transform, Definition 4.2). Prove
that for monomials `M₁ = z^α`, `M₂ = z^β` with `v(M₁) < v(M₂)` some finite sequence of Perron transforms
makes `M₁` divide `M₂` (Cutkosky 2022 (C22) Proposition 4.3 for one level; Zariski 1940 (Z40)
Theorem 2). Route: dMN20 Theorem 2.1 gives matrices `A_{J_k,j_k}`, each `J_k` chosen from the earlier
steps and every `j_k ∈ J_k` allowed, after which `Aα ≤ Aβ` or `Aβ ≤ Aα` componentwise; with `j_k` of
least value each step is a Perron transform along `v`, values are preserved, and `v(M₁) < v(M₂)` rules
out `Aβ ≤ Aα`.

*Needs:* §2.2.

**Checks.**
- `v(z₁) = 1`, `v(z₂) = √2`, `M₁ = z₂`, `M₂ = z₁²` (`√2 < 2`): the transform `z₂ = z₁z₂′` gives
  `M₁ = z₁z₂′`; then `v(z₂′) = √2 − 1 < 1` and `z₁ = z₁′z₂′` gives `M₁ = z₁′z₂′²`, `M₂ = z₁′²z₂′²`, and
  `M₁ | M₂`.
- Rational independence is needed: if `v(z₁) = v(z₂)`, the monomials `z₁` and `z₂` have equal values
  and neither divides the other, and for the order valuation of `k[z₁, z₂]_{(z₁, z₂)}` the local
  blow-up along `(z₁, z₂)` is the one-dimensional `k[z₁, z₂/z₁]_{(z₁)}`, not a regular local ring with
  the two parameters `z₁, z₂/z₁`.

### 4.2 Positive bases of finitely generated ordered abelian groups

Prove that for a finitely generated ordered abelian group `Γ` and nonnegative `α₁, …, α_l ∈ Γ` there is a
basis `γ₁, …, γ_ρ` of `Γ` of positive elements in which every `αᵢ` has nonnegative coordinates (KK05
Lemma 4.2, after Zariski 1940 (Z40) and Elliott (E79)). Route: induction on the height of `Γ` through its
largest proper convex subgroup, the quotient being of height one; in height one `Γ ⊆ ℝ` takes distinct
values on a basis, and the exponent form of §4.1 (dMN20 Theorem 2.1 with `j_k` of least value) makes the
negative and the positive parts of each `αᵢ` comparable while keeping the basis positive.

*Needs:* §4.1; LocalFieldsRamificationPartII §5.2.

**Checks.**
- `Γ = ℤ + ℤ√2`, `α = √2 − 1 > 0`: in the basis `(1, √2)` its coordinates are `(−1, 1)`; in the positive
  basis `(1, √2 − 1)` they are `(0, 1)`.
- `Γ = ℤ²` lexicographic, `α = (1, −5) > 0`: the basis `((1, −5), (0, 1))` is positive and gives `(1, 0)`.

### 4.3 Valued rational function fields

Let `F = K(x₁, …, x_ρ, y₁, …, y_τ)` with `Γ_F = Γ_K ⊕ ⊕ ℤv(xᵢ)` and `κ_F = κ_K(ȳ₁, …, ȳ_τ)`, the `ȳⱼ`
algebraically independent (condition (T); DefectOfValuedFields §8.1), `R ⊆ K` a regular local ring with
fraction field `K` dominated by `V ∩ K`, and `Z ⊂ V` finite. Suppose (NC): some iterated monoidal
transform `R′` of `R` along `V ∩ K` has a regular system of parameters `t₁, …, t_d` in which the
coefficients of fractions representing the elements of `Z` are monomials; and (V): the values of the `tᵢ`
occurring in these monomials, numbered `t₁, …, t_δ` (so `δ ≤ dim R′`), are rationally independent. Prove
that there are such an `R′` and `x′₁, …, x′_{ρ+δ} ∈ V` with `A = R′[x′, y]`, localized at the centre,
regular of dimension `dim R′ + ρ`, the `x′ᵢ` part of a regular system of parameters, `Z ⊆ A_V`, and every
nonzero element of `Z` an `A_V`-monomial in the `x′ᵢ`; for `R = K` the model is `A^{ρ+τ}_K` and the
dimension is `ρ` (KK05 Theorem 4.1). Route: divide by a monomial of least value, apply §4.2 to the group
of values of `t₁, …, t_δ, x₁, …, x_ρ`, compute the dimension of `B = R′[x′]` at its centre by the
dimension formula (IntegralClosureOfIdealsAndReductionsPartII §8.1 (a)), and localize the polynomial ring
`B[y]`. Prove that (NC) and (V) hold for every `Z` when `dim R ≤ 1`, and when `dim R = 2` and `V ∩ K` is
a discrete valuation ring (KK05 §4, cases (1)–(2)). The source states case (2) in every dimension,
through a cited theorem that a discrete `V ∩ K` is the union of the quadratic transforms of `R` along it;
the restriction to dimension two is this roadmap's, where §2.4 shows that `V ∩ K` is reached by, or is
the union of, these transforms.

*Needs:* §§2.2, 2.4, 4.2; DefectOfValuedFields §8.1; IntegralClosureOfIdealsAndReductionsPartII §8.1;
Mathlib `MvPolynomial.isRegularRing_of_isRegularRing`.

**Checks.**
- `F = k(x)`, `v(x) = 1`, `R = k`: `A_V = k[x]_{(x)}`, of dimension `1 = ρ`, and `x³/(x + x²)` is the
  monomial `x²·(1 + x)⁻¹`.
- `F = k(x)` with `v(x) = 0` and `x̄` transcendental over `k` (`ρ = 0`, `τ = 1`), that is, the trivial
  valuation of `F`: the centre on `A¹_k` is its generic point and the dimension is `0 = ρ`.

### 4.4 Regular base rings of dimension two

Let `R` be a two-dimensional regular local Nagata ring and `V` a valuation of its fraction field `K`
dominating it. Prove that (NC) and (V) of §4.3 hold for every finite set. If `trdeg(κ_V/κ_R) > 0`, `V` is
discrete (§0.3) and the quadratic sequence along `V` is finite and ends at `V`: its two-dimensional
members have residue fields algebraic over `κ_R` by the dimension formula, while `κ_V` is not (§2.4);
§4.3 applies. If `trdeg(κ_V/κ_R) = 0`, for every finite `Z′ ⊂ V` some two-dimensional iterated monoidal
transform has parameters `(t₁, t₂)` in which the elements of `Z′` are monomials, the occurring
parameters having rationally independent values; the Nagata hypothesis enters when `V` has height two
(KK05 §4, case (3); Abhyankar 1965 (A65) §4, Theorem 2, cited by locator).

*Needs:* §§0.3, 2.2, 2.4, 4.1, 4.3; IntegralClosureOfIdealsAndReductionsPartII §8.1; Tau Ceti
`TauCeti.Ring.IsNagata`.

**Checks.**
- `R = k[x, y]_{(x, y)}` with the order valuation: `V = k[x, y/x]_{(x)}` is one quadratic transform away.
- The same `R` with `v(x) = 1`, `v(y) = √2` and `Z′ = {y² − x³}`: in `R` it is not a monomial, since
  `y² ∤ x³`; after the Perron transforms of §4.1 that make `y²` divide `x³` (`2√2 < 3`), it is
  `y²·(1 − x³/y²)` with `v(x³/y²) = 3 − 2√2 > 0`, so the second factor is a unit, and the parameters
  have rationally independent values.

### Examples

The positive basis `(1, √2 − 1)` of `ℤ + ℤ√2`; Perron transforms along the values `(1, √2)`; the field
`k(x, y)` with values `(1, √2)` uniformized on `A²_k` at the origin.

### Dependencies

Layers 1–3; DefectOfValuedFields §8.1; IntegralClosureOfIdealsAndReductionsPartII §8.1;
LocalFieldsRamificationPartII §5.2; Tau Ceti `TauCeti.Ring.IsNagata`; Mathlib
`MvPolynomial.isRegularRing_of_isRegularRing`.

## Layer 5: valuations without transcendence defect

### 5.1 Uniformization over the base field

Prove the smooth uniformization of valuations without transcendence defect (KK05 Theorem 1.1, journal
numbering): let `F/k` be a function field, `V ⊇ k` a valuation of `F` without transcendence defect
with `κ_V/k` separable, and `Z ⊂ V` finite. Then there is a `k`-model `X` of `F` on which `V` is centred
at a point `x` smooth over `k`, with
`dim O_{X,x} = rr(Γ_V)`, `Z ⊆ O_{X,x}`, and every nonzero element of `Z` an `O_{X,x}`-monomial in some
regular system of parameters. `exists_smooth_model_of_abhyankar` states this with the local ring
`O_{X,x}` as a local `k`-subalgebra of `F`, essentially of finite type with fraction field `F`
(Conventions), dominated by `V` and formally smooth over `k`, and with `κ_V/k` separably generated.
Without the separability of `κ_V/k`, the same holds over some finite
purely inseparable `L/k` for the unique extension of `V` to `F·L` (KK05 Corollary 5.2). Structure form
(KK05 Theorem 5.3): there are a transcendence basis `x′₁, …, x′_ρ, y₁, …, y_τ ⊂ V`, with the `v(x′ᵢ)` a
basis of `Γ_V` and the `ȳⱼ` a separating transcendence basis of `κ_V/k`, and a finitely generated
`k[x′, y]`-algebra `A ⊂ V` with fraction field `F`, `Z ⊆ A_V`, `A_V` regular of dimension `ρ` and
essentially étale over the localization of `k[x′, y]` at the centre.

Route (KK05 §5). `k` is trivially valued, hence defectless (DefectOfValuedFields §2.3), and `Γ_V` is
torsion-free, so DefectOfValuedFields §8.4 gives a transcendence basis `T` with `F` in the absolute
inertia field of `k(T)`; §3.5 reduces to `k(T)`, which §4.3 with `R = k` uniformizes on `A^{ρ+τ}_k`;
the ascent keeps smoothness, dimension and monomials. For Corollary 5.2 take `L` so large that the
residue field of `F·L` is separable over `L`.

*Needs:* §§3.4–3.5, 4.3; DefectOfValuedFields §§2.3, 8.1, 8.4.

**Checks.**
- `F = k(x, y)` with `v(x) = 1`, `v(y) = √2`: `X = A²_k` at the origin, `dim = 2 = rr`.
- `F = k(x)` with the trivial valuation `V = F`: `rr = 0`, and the centre is the generic point of `A¹_k`.
- Corollary 5.2 for `k = 𝔽_p(t)`, `F = k(x)`, `V` at `x^p − t`: with `L = k(t^{1/p})` the extended
  valuation is that of `x − t^{1/p}`, with residue field `L`.

### 5.2 Uniformization over a regular base of dimension at most two

Prove (KK05 Theorems 1.2 and 5.3): let `F/K` be a function field and `V` a valuation of `F` without
transcendence defect, nontrivial on `K`, with `V ∩ K` defectless (DefectOfValuedFields §2.1),
`κ_V/κ_{V∩K}` separable and `Γ_V/Γ_{V∩K}` torsion-free; let `R ⊆ V ∩ K` be a Noetherian regular local
ring with fraction field `K`, dominated by `V`, of dimension at most two and Nagata if of dimension two.
Then every `(V, Z)` is `R`-uniformizable with every nonzero element of `Z` a monomial in a regular
system of parameters, at a centre of dimension `rr(Γ_V/Γ_{V∩K}) + 1` if `dim R = 1` or
`trdeg(κ_{V∩K}/κ_R) > 0`, and `rr(Γ_V/Γ_{V∩K}) + 2` otherwise. Route: as in §5.1, with
DefectOfValuedFields §8.4 over the defectless `K`, §4.3 with §4.4 for (NC) and (V), and §3.5.

*Needs:* §§3.5, 4.3–4.4; DefectOfValuedFields §§2.1, 8.4.

**Checks.**
- `K = ℚ`, `R = ℤ_{(p)}`, `F = ℚ(x)` with the Gauss valuation: `rr = 0`, `dim R = 1`, centre of dimension
  `1`, the generic point of the special fibre of `A¹_{ℤ_{(p)}}`.
- The torsion-free hypothesis excludes the valuation of `F = ℚ(x)` over the `p`-adic `ℚ` that gives
  `Σ aᵢxⁱ` the value `min(v_p(aᵢ) + i/2)`: it is without transcendence defect (`rr(Γ_V/Γ_ℚ) = 0`, and the
  residue of `x²/p` is transcendental over `𝔽_p`), while `Γ_V/Γ_ℚ = ½ℤ/ℤ ≅ ℤ/2`.

### 5.3 Very good parameters and primitive transforms

Let `F/k` be a function field over any field and `V ⊇ k` a valuation of `F` of height `t` without
transcendence defect, with isolated subgroups `0 = Γ₀ ⊂ Γ₁ ⊂ … ⊂ Γ_t = Γ_V` and, for `1 ≤ i ≤ t`, the
valuation `Vᵢ ⊇ V` with value group `Γ_V/Γᵢ₋₁` (`V₁ = V`). Prove (C22 Theorems 1.1–1.3):

- there is a regular algebraic local ring `R` of `F/k` dominated by `V` with a regular system of
  parameters `x_{1,1}, …, x_{t,r_t}` (*very good parameters*) such that the values of
  `x_{j,1}, …, x_{j,r_j}` form a basis of `Γⱼ/Γⱼ₋₁`, the centre of `Vⱼ` on `R` is the prime generated by
  `x_{j,1}, …, x_{t,r_t}`, and the residue field of `R` at the centre of `Vᵢ` is that of `Vᵢ`;
- for such `R`, every nonzero `f ∈ V` becomes a unit times a monomial in the very good parameters of
  some `R(1)` obtained by primitive transforms along `V`, and every nonzero ideal of `R` becomes
  principal, generated by such a monomial;
- every algebraic local ring of `F/k` dominated by `V` is dominated by such an `R`.

Route (C22 §§4–5): a transcendence basis adapted to the isolated subgroups (DefectOfValuedFields §8.1);
monomialization along each `Vᵢ` by primitive transforms (C22 Proposition 4.3, §4.1 here; C22 Lemma
4.4, Theorems 4.9, 4.10, 4.14), descending the chain; an inseparable residue extension is handled
without a coefficient field containing `k` (C22 §4).

*Needs:* §§2.2, 4.1; DefectOfValuedFields §8.1; LocalFieldsRamificationPartII §5.2.

**Checks.**
- Height one, `v(x) = 1`, `v(y) = √2` on `k(x, y)`: `R = k[x, y]_{(x, y)}` with `x, y` is very good; in
  characteristic zero this is Ein–Lazarsfeld–Smith 2003 (ELS03) Proposition 2.8.
- The order valuation of `k[x, y]_{(x, y)}`: `t = 1`, `Γ = ℤ`, `r₁ = 1`; `R = k[x, y/x]_{(x)}` with the
  parameter `x` is very good, and its residue field `k(y/x)` is `κ_V`.

### 5.4 Abhyankar valuations are quasi-monomial

Prove: if `R` is an algebraic local ring of a function field `F/k` and `v` a real valuation of `F/k`
dominating `R`, then `v` is quasi-monomial on `R` (§2.5) exactly when equality holds in §0.3 for `R`
(C22 Theorems 1.1 and 1.3 with `t = 1`; for regular `R` in characteristic zero compare JM12 Proposition
3.7, §6.3). Route: one direction is §2.5. If `v` is trivial, it dominates only `R = F`, both sides of
§0.3 are `0`, and `v` is the monomial valuation of the zero-dimensional regular ring `F`, with no
parameters; so let `v` be nontrivial. For the other direction, §0.4 makes `v` without transcendence
defect over `k`, and §5.3 with `t = 1` gives a regular local blow-up `R′` of `R` with parameters whose
values are a basis of `Γ_v` and with residue field `κ_v`; the truncations of §1.1 and the rational
independence of the weights give `v = val_{y,α}` on `R′`.

*Needs:* §§0.4, 1.1–1.2, 2.5, 5.3.

**Checks.**
- The order valuation is quasi-monomial with `α = (1, 1)` on `k[x, y]_{(x, y)}`, and `1 + 1 = 2`.
- The arc valuation of §0.3 has `1 + 0 < 2` and is not quasi-monomial.

### 5.5 Density

Prove (KK05 Corollary 1.3): for a function field `F/k` over a perfect field `k`, the strongly
`k`-uniformizable valuations of `F/k` are dense in the space of valuations of `F/k` for the topology with
basic open sets `{V : a₁, …, a_m ∉ m_V, b₁, …, b_n ∈ m_V}` (the Zariski patch topology; Kuhlmann 2000
(K00) Theorem 20.3). Route. If `F/k` is algebraic, it is finite and separable (`k` is perfect), its only
valuation over `k` is the trivial `V = F`, and `Spec F`, étale over `k`, makes it strongly
`k`-uniformizable; so let `trdeg(F/k) ≥ 1`. Given `V₀` in such a set, let `A ⊂ V₀` be a finitely
generated `k`-algebra with fraction field `F` containing the `bⱼ`, the `aᵢ` and `aᵢ⁻¹` for `aᵢ ∈ V₀^×`,
and `aᵢ⁻¹` for `aᵢ ∉ V₀`; take a closed point `q` of `Spec A` in the closure of the centre of `V₀` and a
Rees valuation `V` of the maximal ideal of `A_q`, where `dim A_q = trdeg(F/k) ≥ 1`. It is discrete with
`trdeg(κ_V/κ(q)) = dim A_q − 1` (IntegralClosureOfIdealsAndReductionsPartII §§12.2, 12.5 (c), 12.7 (c)),
hence without transcendence defect (§0.4), with `κ_V/k` separable as `k` is perfect, so strongly
`k`-uniformizable (§5.1), and it lies in the basic open set.

*Needs:* §§0.4, 5.1; IntegralClosureOfIdealsAndReductionsPartII §§12.2, 12.5, 12.7.

**Checks.**
- `F = k(x)` over perfect `k`: every valuation of `F/k` is strongly `k`-uniformizable, so the dense set
  is the whole space.
- The route uses perfectness: over `k = 𝔽_p(t)` the valuation of `k(x)` at `x^p − t` is divisorial with
  `κ_V/k` inseparable, and §5.1 does not apply to it, although `V`, the local ring of `A¹_k` at a regular
  point, is strongly `k`-uniformizable (§3.4, Checks): the example marks where the route uses
  perfectness, not a failure of density.

### 5.6 A necessary condition: inertial generation

Prove (KK09 Theorem 1.6, as stated in arXiv v1, without its assertion on residue fields; K00 Theorem
6.2): let `F/K` be a function field and `V` a valuation of `F` with `(V, ∅)` smoothly
`V ∩ K`-uniformizable. Then `F/K` is inertially generated: some transcendence basis `T` has `F` in
the absolute inertia field of `K(T)`; in particular `F/K` is separable. If moreover
`κ_V = κ_{V∩K}`, `F` lies in the henselization of `K(T)`.
Route: a smooth algebra at the centre is étale over a polynomial ring `(V ∩ K)[T]` (Mathlib); §3.5 makes
`V` essentially étale over `V ∩ K(T)`, and LocalFieldsRamificationPartII §2.1 places `F` in the inertia
field; with equal residue fields the unramified `Fʰ/K(T)ʰ` has residue degree, hence degree, one.

*Needs:* §3.5; LocalFieldsRamificationPartII §§2.1, 2.3; DefectOfValuedFields §8.4; Mathlib
`Algebra.IsSmoothAt.exists_isStandardEtale_mvPolynomial`.

**Checks.**
- The residue assertion of KK09 Theorem 1.6 (arXiv v1) fails: for `K = 𝔽_p(t)`, `F = K(x)` and `V` at
  `x^p − t`, `(V, ∅)` is smoothly `K`-uniformizable on `A¹_K` (§3.4, Checks), `T = {x}` and `F = K(T)`,
  while `κ_V = K(t^{1/p})` is inseparable over `K`.
- `F = ℚ(√x)` with the trivially valued `ℚ` and `v(x) = 1`: `T = {√x}` works, while `F` is ramified over
  `ℚ(x)`; the transcendence basis is part of the conclusion.

### Examples

The field `k(x, y)` with values `(1, √2)` uniformized at the origin of `A²`; the Gauss valuation over
`ℤ_{(p)}`; the inseparable residue example over `𝔽_p(t)`.

### Dependencies

Layers 0–4; DefectOfValuedFields §§2.1, 2.3, 8.1, 8.4; LocalFieldsRamificationPartII §§2.1, 2.3, 5.2;
IntegralClosureOfIdealsAndReductionsPartII §§12.2, 12.5, 12.7; Mathlib
`Algebra.IsSmoothAt.exists_isStandardEtale_mvPolynomial`.

## Layer 6: characteristic zero and dimension at most three

### 6.1 Function fields of characteristic zero

Prove (K00 Theorem 15.1, after Zariski 1940 (Z40)): let `F/k` be a function field of characteristic zero,
`V ⊇ k` a valuation of `F` and `Z ⊂ V` finite. Then some `k`-model of `F` is smooth over `k` at the
centre of `V` and contains `Z` in its local ring there; `exists_smooth_model_of_charZero` states this
with the local ring as in §5.1. Route: take the affine model `Spec k[Z ∪ G]` for
generators `G ⊂ V` of `F/k`, resolve it by ResolutionOfSingularitiesCharacteristicZero §7.5, lift `V` to
the resolution by properness, and use that over the perfect `k` a regular point of a scheme of finite
type is smooth (SchemeAndStackFoundations §4.13). The presentation of valuation algebras over `k` as
filtered colimits of smooth algebras is ArcTopologyAndDescent §0.7 and is not restated here.

*Needs:* §3.4; ResolutionOfSingularitiesCharacteristicZero §7.5; SchemeAndStackFoundations §4.13; Mathlib
`AlgebraicGeometry.IsProper.eq_valuativeCriterion`.

**Checks.**
- The cusp `y² = x³` over `ℚ` with its branch valuation: the normalization `A¹_ℚ` with parameter
  `y/x` is the smooth model, and `Z = {y/x}` lies in its local ring.

### 6.2 The cofinal and logarithmic forms over quasi-excellent ℚ-schemes

Prove that every valuation with a centre on an integral Noetherian quasi-excellent `ℚ`-scheme is
uniformizable and log uniformizable (§3.3; T24 Remark 2.1.11 (iii)–(iv), after Zariski 1944 (Z44r),
Theorem U1). `isUniformizable_of_charZero` states the first assertion, for `X` all of whose residue
fields have characteristic zero (a `ℚ`-scheme) and quasi-excellent in the sense of
`IsQuasiExcellentScheme` (Conventions). Route: a blow-up `X₁ → X` along a nonzero ideal sheaf (§3.3) is
again integral (§3.2; stacks, Tag 02ND), Noetherian and quasi-excellent (SchemeAndStackFoundations
§0.21); the resolution of `X₁` by ResolutionOfSingularitiesCharacteristicZero §7.5 is a finite sequence
of blow-ups, whose composite with `X₁ → X` is a blow-up of `X` (§3.2; stacks, Tag 080B), regular
everywhere. For the logarithmic form, let `Y₂` be the centre of the resolution `X₂ → X` and `J` the ideal
of the preimage in `X₂` of `D ∪ Y₂`, nonzero since `D ∪ Y₂` is nowhere dense, and apply
ResolutionOfSingularitiesCharacteristicZero §7.15 to the regular `X₂` and `J`: a finite composite of
blow-ups `X₃ → X₂` whose centres lie over `V(J)` makes `J·O_{X₃}` invertible with strict normal crossings
support containing its exceptional locus. The composite `f : X₃ → X` is the blow-up along a `Y` equal as a set to `Y₂` together with the
images of all these centres (§3.2; stacks, Tag 080B (1)); these images lie in `D ∪ Y₂`, so
`D ∪ Y = D ∪ Y₂`, the reduced `f⁻¹(D ∪ Y)` is the support of `J·O_{X₃}`, and the composite is a log
desingularization.

*Needs:* §§3.2–3.3; ResolutionOfSingularitiesCharacteristicZero §§7.5, 7.15 (on a regular scheme,
principalizing blow-ups centred over `V(J)`); SchemeAndStackFoundations §§0.21, 4.17.

**Checks.**
- `X = A²_ℚ`, `D = V(xy(x − y))` and the order valuation at the origin: `X` is regular but `D`, three
  lines through the origin, is not a strict normal crossings divisor there; after one blow-up of the
  origin the centre is the generic point of the exceptional curve `E`, where the total transform is
  `E` alone, a strict normal crossings divisor.
- The centres of the principalizing blow-ups matter, not only the modification: for `X = A²_ℚ`,
  `D = ∅` and the order valuation at the origin, `J` is the unit ideal and the identity principalizes
  it; the identity is also the blow-up along the Cartier divisor `W = V(y² − x³)`, and then
  `f⁻¹(D ∪ W)` is the cusp, not a strict normal crossings divisor at the origin. With centres over
  `V(J) = ∅` the only realisation is the blow-up along the empty subscheme, and `f⁻¹(D ∪ Y) = ∅`.

### 6.3 Quasi-monomial valuations on excellent regular ℚ-schemes

Let `X` be a nonempty, separated, connected, regular, Noetherian, excellent `ℚ`-scheme and `v` a real
valuation of `k(X)` with centre `ξ`. Prove that `v` is quasi-monomial in the sense of JM12 §3.1 (a
monomial valuation, §1.2, in algebraic coordinates at a point of a regular `Y` proper and birational over
`X`) exactly when `rr(Γ_v) + trdeg(κ_v/κ(ξ)) = dim O_{X,ξ}` (JM12 Proposition 3.7). Route: one direction
is §2.5 at the centre of `v` on `Y`, where the weights are positive (§1.2), with the dimension formula;
for the converse, blow up subschemes `(g, h) + Jᴺ` inside the closure of `ξ` until the centre has
codimension `rr(Γ_v)` and carries elements whose values are a basis of `Γ_v` (free by §0.3), then take a
log resolution of the ideals `(fᵢ) + Jᴺ` (ResolutionOfSingularitiesCharacteristicZero §7.7): the `fᵢ`
become monomials with exponent matrix of determinant `±1`, and `v` is the monomial valuation with the
resulting weights.

*Needs:* §§0.3, 1.2, 2.5; ResolutionOfSingularitiesCharacteristicZero §7.7;
IntegralClosureOfIdealsAndReductionsPartII §8.1.

**Checks.**
- On `X = Spec ℚ[x, y]` the valuation `v(x) = 1`, `v(y) = √2` at the origin: `2 + 0 = 2`, quasi-monomial
  on `X` itself; for function fields this agrees with §5.4, and in height one with ELS03 Proposition
  2.8.
- The arc valuation `y ↦ s(x)` with `s` transcendental: `1 + 0 < 2`, not quasi-monomial.

### 6.4 Dimension at most three

Prove: if `X` is an integral Noetherian quasi-excellent scheme of dimension at most three, every
valuation with a centre on `X` satisfies the four forms of §3.2 and is uniformizable (§3.3) (T24
Remark 2.1.11 (iv), which attributes the stronger logarithmic form to Cossart–Piltant).
`hasLocalUniformization_of_dim_le_three` states (a) at the centre point, and
`isUniformizable_of_dim_le_three` the cofinal form, the dimension of `X` being the Krull dimension of
its underlying space. Route: replace `X` by an affine open neighbourhood `U` of the
centre point `x`, through which the centre factors (its preimage is an open of `Spec V` containing the
closed point, hence all of it); `U` is integral, Noetherian, quasi-excellent, separated and of dimension
at most three, with `O_{U,x} = O_{X,x}`. By AdicCoefficientsAndComparisonsPartII §§PA.0.10–PA.0.12 the
identity alteration of `U` has a degree-one alteration `U′ → U` with `U′` regular, a proper modification
of the integral `U`; `V` lifts to `U′` by properness, so (d) of §3.2 holds on `U`, hence (a) at
`O_{U,x} = O_{X,x}`, which concerns the stalk only, and §3.2 on `X` gives the other forms. For the
cofinal form, the class of integral Noetherian quasi-excellent schemes of dimension at most three is
closed under blow-ups along nonzero ideal sheaves of finite type: the blow-up of a member is integral
(§3.2), of finite type over it, hence Noetherian and quasi-excellent (SchemeAndStackFoundations §0.21),
and each of its local rings has dimension at most that of the local ring below, by Cohen's dimension
inequality for the birational extension (IntegralClosureOfIdealsAndReductionsPartII §8.1 (b)), so its
dimension is at most three. On every member, form (c) is a desingularization along every valuation
with a centre there in the sense of §3.3, so the second item of §3.3 makes `V` uniformizable.

*Needs:* §§3.2–3.3; AdicCoefficientsAndComparisonsPartII §§PA.0.10–PA.0.12; SchemeAndStackFoundations
§0.21; IntegralClosureOfIdealsAndReductionsPartII §8.1 (b); Mathlib
`AlgebraicGeometry.IsProper.eq_valuativeCriterion`.

**Checks.**
- The cone `z² = xy` over a field: every valuation centred at the vertex is uniformized on the blow-up
  of the vertex, which is regular.
- Separatedness of `X` is not needed. The threefold cone `xy = zw` over a field with its vertex doubled
  (two copies of the affine cone glued off the vertex) is integral, Noetherian, excellent and
  three-dimensional but not separated, so AdicCoefficientsAndComparisonsPartII §PA.0.12 does not apply
  to it. A centre at either vertex factors through the copy containing it, on which the blow-up of the
  vertex is regular (in the chart `y = x·y′`, `z = x·z′`, `w = x·w′` the strict transform is `y′ = z′w′`,
  a copy of `A³`); so (d) holds on that copy and (a) at the vertex.
- The cofinal form asks for more than one desingularization: on `A²` over a field with the order
  valuation at the origin, the blow-up along `(x², y²)` is not regular at the centre (§3.3, Checks). The
  blow-up of the origin factors through it, since `(x², y²)` becomes `(x²)` in the chart `y = x·y₁` and
  `(y²)` in the chart `x = x₁·y`, both invertible, and it is regular: it is the further blow-up the
  cofinal form asks for.

### Examples

The plane cusp in characteristic zero, with and without its boundary; quasi-monomial valuations on
`A²_ℚ`; the quadric cone.

### Dependencies

Layers 0–5; ResolutionOfSingularitiesCharacteristicZero §§7.5, 7.7, 7.15;
AdicCoefficientsAndComparisonsPartII §§PA.0.10–PA.0.12; SchemeAndStackFoundations §§0.21, 4.13, 4.17;
IntegralClosureOfIdealsAndReductionsPartII §8.1; Mathlib
`AlgebraicGeometry.IsProper.eq_valuativeCriterion`.

## Layer 7: reduction to height one

### 7.1 Reduction for local rings

Let `𝒩` be a class of Noetherian local domains closed under quotients by prime ideals and under
localizations at a prime of finitely generated birational extensions (the rings `R[a₁/b₁, …, a_r/b_r]_q`
with `aᵢ, bᵢ ∈ R`, `bᵢ ≠ 0` and `q` any prime; they include the local blow-ups of §2.1 along every
valuation and, for `r = 0`, the localizations `R_p`). Prove the reduction to height one: if every
valuation of height one centred on a member of `𝒩` has local uniformization (respectively
monomialization, monomialization with divisibility), so does every valuation centred on a member of `𝒩`
(NS14 Theorems 1.1–1.3; NS16 Theorem 3.1). `hasLocalUniformization_of_height_one` states the
local-uniformization form, for a class given on rings up to isomorphism and closed under quotients by
primes and under the localizations at primes of the subrings `R[s]` of the fraction field, `s` finite;
valuations are centred through `Dominates`. Route (NS14 §3): induction on the height, which is finite by
§0.3; write `V = W ∘ V̄` with both factors of smaller height, uniformize `W` on `R_p` and `V̄ ∩ κ(p)` on
`R/p`, and lift both sequences (§2.3); then remove the generators of `p` beyond a regular system of
parameters `y₁, …, y_r` of `R_p` one at a time by the blow-ups of the fourth assertion of §2.3, along
`(a, y₁, …, y_r)` with `a ∉ p` and `a·y_{r+k} ∈ (y₁, …, y_r)` (such relations persist, with the
parameters `yᵢ/a`, on the blow-up, whose centre of `W` meets `R` in `p`; the third assertion keeps
`R_p` and `R/p` regular), after which `R` is regular, since a regular system of
parameters of `R_p` and lifts of one of `R/p` generate `m` and `ht p + dim R/p ≤ dim R`; the monomial
forms follow the same steps with §3.1.

*Needs:* §§0.3, 2.1, 2.3, 3.1.

**Checks.**
- The class of all algebraic local rings of function fields over a field satisfies the hypotheses.
- The trivial valuation is centred only on fields, so height zero gives no base case.
- Closure under the local blow-ups of §2.1 alone would not serve the route: for `R = k[x, y]_{(x, y)}`
  and the lexicographic valuation of §0.1, `R_p = k[x, y]_{(x)}` has maximal ideal meeting `R` in
  `(x) ≠ m`, so it does not dominate `R`, as every local blow-up of `R` does, while the route uniformizes
  `W` on it.

### 7.2 Temkin's key lemma

Prove (T24 Lemmas 2.2.2, 2.2.4, 2.2.6): let `X` be a Noetherian scheme, `Y ⊆ X` an integral closed
subscheme with generic point `η`, and `x ∈ Y`, with `X` regular at `η`, `Y` regular at `x`, and
`t₁, …, t_n ∈ O_{X,x}` whose images form a regular system of parameters of `O_{X,η}`. Then some blow-up
`f : Bl_Z(X) → X` has strict transform of `Y` an isomorphism over `x` and is regular at the preimage
`x′` of `x`. If moreover a divisor `E ⊂ Y`, strict normal crossings at `x`, is such that `X` is regular
and `V(t₁⋯t_n)` strict normal crossings at every point of `Y ∖ E` generizing `x`, one can also make the
reduced `f⁻¹(V(t₁⋯t_n) ∪ Z)` a strict normal crossings divisor at `x′`. Route (T24 §2.2): reduce to
`X = Spec A` with `A = O_{X,x}` (blow-ups of the localization extend by schematic closure, compatibly
with flat base change). Put `C = A/(t₁, …, t_n)` and `W = Spec C`, which contains `Y`. As `W` and `Y`
agree at `η`, `Y` is open in `W` off `V_Y(b)` for some nonzero `b` in the coordinate ring of `Y`; in the
second clause `b` is an equation of `E`, off which `W` agrees with `Y` by the hypothesis on `Y ∖ E`.
Lemma 2.2.2 makes the prime of `C` cutting out `Y` the annihilator of a lift `c ∈ C` of a power `bˡ`.
The centre is `Z = V(t₁, …, t_n, a)` for a lift `a ∈ A` of `c`, and `Z = V(t₁, …, t_n, a²)` for the
second clause. As `c` lifts the nonzero `bˡ`, `a ∉ (t₁, …, t_n)`; so when `X` is integral the ideal of
`Z` is nonzero and `f` is a blow-up in the sense of §3.3. By
Lemma 2.2.4 the strict transform of `W` lies in the `a`-chart (the `a²`-chart), is `Y`, and is cut out
there by the `tᵢ/a` (the `tᵢ/a²`). With lifts of a regular system of parameters of `O_{Y,x}` these are
`n + dim O_{Y,x} ≤ dim O_{X′,x′}` generators of the maximal ideal at `x′`, so `X′` is regular at `x′`. In
the second clause the `a²`-chart is the `a`-chart of the blow-up of the `a`-chart along
`(t₁/a, …, t_n/a, a)`, so by Lemma 2.2.4 (ii) `a` is, near `x′`, a unit times `s₁ˡ⋯s_rˡ` for lifts `sⱼ` of
parameters of `O_{Y,x}` with `E = V(s₁⋯s_r)`; the reduced preimage of `V(t₁⋯t_n) ∪ Z` is then cut out by
the product of the `tᵢ/a²` and the `sⱼ`, part of a regular system of parameters.

*Needs:* §3.3; SchemeAndStackFoundations §§4.11, 4.17; Tau Ceti
`AlgebraicGeometry.Scheme.IdealSheafData.blowup`, `Ideal.affineBlowup`.

**Checks.**
- `X = A²`, `Y = V(y)`, `x` the origin, `t = y`: `X` is already regular at `x`; `C = A/(y)` and the prime
  cutting out `Y` is `0 = Ann(1)`, so `a = 1` and the blow-up is along the unit ideal; with
  `V(t) = V(y)` and `E = ∅`, `X` is regular and `V(y)` is a strict normal crossings divisor along `Y`.
- The quadric cone `X = Spec k[x, y, z]/(z² − xy)`, `Y = V(x, z)` and the vertex as the point, the basic
  obstacle of T24 §2.2.5: at the generic point of `Y`, `y` is a unit and `x = z²/y`, so `t = z` is a
  regular system of parameters there. Locally at the vertex `C = k[x, y]/(xy)`, the prime cutting out
  `Y` is `(x) = Ann(y)`, `a = y`, and the centre is `V(z, y)`. In the `y`-chart `z = z′y` and
  `x = z′²y`, so the chart is `Spec k[y, z′]`, regular, and the strict transform `V(z′)` of `Y` maps
  isomorphically to `Y`. Two other natural centres fail: the blow-up along the ideal `(x, z)` of `Y` is
  regular (its charts are `Spec k[x, z/x]` and `Spec k[x/z, y]`), but the strict transform of `Y` is
  empty; the blow-up along the Cartier divisor `V(z)` is the identity, singular at the vertex.

### 7.3 Reduction for the cofinal and logarithmic forms

Prove (T24 Theorem 2.3.1): let `𝒮` be a class of Noetherian quasi-excellent schemes closed under
modifications and closed immersions. If every valuation of height one with a centre on an integral
member of `𝒮` is uniformizable (respectively log uniformizable), so is every valuation with a centre on
an integral member of `𝒮`. `isUniformizable_of_height_one` states the cofinal form, with quasi-excellence
as `IsQuasiExcellentScheme` (Conventions). Route
(T24 §2.3): by §3.3 one (log) desingularization suffices (a blow-up of an integral member is an integral
modification by §3.2, so again in `𝒮`), and the height is finite (§0.3); decompose the valuation through a
coarsening with centre `η` and the induced valuation on the closure `Y` of `η`; make `(X, D)` regular at
`η`; turn local parameters at `η` into Cartier divisors by blowing up their closures; desingularize
`(Y, E)` along the induced valuation by a blow-up whose centre is also blown up in `X`; conclude by §7.2.
Composites of blow-ups are blow-ups (§3.2; stacks, Tag 080B). The source states the theorem for its
qe schemes; the restriction to Noetherian ones is this roadmap's, the setting of T24 Lemmas 2.1.3 and
2.2.6, of §§3.2, 3.3 and 7.2 and of Tag 080B, all used by the route.

*Needs:* §§0.1, 0.3, 3.2–3.3, 7.2; SchemeAndStackFoundations §§0.21, 4.11; Tau Ceti
`TauCeti.AlgebraicGeometry.IsModification`.

**Checks.**
- For the class of Noetherian quasi-excellent `ℚ`-schemes, closed under modifications and closed
  immersions (both of finite type), hypothesis and conclusion both hold (§6.2).
- The lexicographic valuation of §0.1 on `A²_k` is of height two; its constituents, the `x`-adic
  valuation and the `y`-adic valuation of `k(y)`, are of height one, and `A²_k` is already regular at
  every centre, so the induction starts with nothing to blow up.

### Examples

The lexicographic valuation on `A²` reduced to its two height-one constituents (§2.3); the class of
algebraic local rings of a fixed characteristic.

### Dependencies

Layers 0–3; §§6.2, 6.4 (Checks); SchemeAndStackFoundations §§0.21, 4.11, 4.17; Tau Ceti
`AlgebraicGeometry.Scheme.IdealSheafData.blowup`, `Ideal.affineBlowup`,
`TauCeti.AlgebraicGeometry.IsModification`.

## Downstream consumers

- Roadmaps on spaces of real valuations, normalized links and model functions use monomial valuations
  at regular local rings in every residue characteristic, in particular at regular models over a
  discrete valuation ring (§1.2), and the characterization of quasi-monomial valuations (§§2.5, 5.4,
  6.3).
- Roadmaps on weighted blow-ups and weighted resolution use the monomial valuation of a weighted centre
  (§1.2).
- Roadmaps that argue valuation by valuation on a Riemann–Zariski space use the four forms and the
  cofinal forms (§§3.2–3.3), the reduction to height one (Layer 7) and Abhyankar's factorization in
  dimension two (§2.4).
- The model theory of valued function fields uses the uniformization of valuations without
  transcendence defect and its necessary condition (§§5.1–5.2, 5.6).
- Local semistable reduction arguments that separate monomial from non-monomial valuations use §§1.2
  and 5.3.
- ResolutionInPositiveCharacteristic, which reduces log resolution by one blow-up over a perfect field to
  a graded affine statement, takes the points of its blow-ups inside the function field to be the points
  of the blow-up of a submodule of a field (§2.6), and reads an integral separated scheme inside its
  function field through the centres of local subrings (§0.5).

## Scope and ownership

**Owned here.** Domination, centres and the Abhyankar inequality for Noetherian local domains with its
equality case (Layer 0); the polynomial structure of the associated graded ring of a regular local
ring, expansions with unit coefficients, monomial valuations of regular local rings in every residue
characteristic and with weights in `ℝ_{≥0}`, the order valuation and Sally's theorem (Layer 1);
local blow-ups along a valuation, monoidal, quadratic and Perron transforms, their behaviour under
composite valuations, Abhyankar's factorization of two-dimensional regular local rings, and
quasi-monomial valuations (Layers 2 and 4); the integrality, the modification property and the
composites of blow-ups of integral schemes along nonzero ideal sheaves of finite type, the local,
scheme, cofinal, logarithmic and base-ring forms of local uniformization, monomialization with and
without divisibility, and the étale ascent (Layer 3); positive bases of finitely generated ordered
groups and the uniformization of valued rational function fields (Layer 4); the uniformization
theorems for valuations without transcendence defect, their density and the necessary condition of
inertial generation (Layer 5); the characteristic-zero and low-dimensional cases as consequences of
global resolution (Layer 6); the reductions to height one (Layer 7). No other roadmap states any of
these; two state special cases of the monomial valuations of §1.2.
LogCalabiYauPairs §3.2 defines `v_{c,w}`, with positive integer weights, at a stratum of a normal
crossings divisor on a variety, through the branch equations in the completed strictly henselian local
ring; on a strict normal crossings stratum it is `val_{t,w}` for the local ring at the generic point of
the stratum and its branch equations `t`. IntegralClosureOfIdealsAndReductionsPartII §12.9 defines
`v_w` on `k[X₁, …, X_d]` for nonzero `w ∈ ℕ^d`; it is the restriction of `val_{X,w}` of
`k[X₁, …, X_d]_{(X₁, …, X_d)}`. The Abhyankar inequality for local rings, the polynomial structure of
the associated graded ring of a regular local ring and the three facts on blow-ups of §3.2 are general
commutative algebra and scheme theory that no other roadmap owns; they are built here because local
uniformization is their first user.

**Stated by other roadmaps and imported.** Composites, coarsening chains, the Abhyankar inequality for
field extensions and the étale criterion for unramified extensions: LocalFieldsRamificationPartII §§2.1,
2.3, 5.1–5.3. Transcendence defect and standard valuation transcendence bases, defectless fields,
trivially valued fields, inertial generation and the absolute inertia field: DefectOfValuedFields,
Conventions and §§2.1, 2.3, 8.1, 8.4. The associated graded ring of an ideal and its generator map
from a polynomial ring: GroebnerGeometry §4.2. Cohen's dimension inequality, the dimension formula
and Ratliff's theorem, the bounds for the analytic spread, Rees valuations and divisorial valuations:
IntegralClosureOfIdealsAndReductionsPartII §§8.1, 9.6, 12.2, 12.5, 12.7. Strong resolution and
principalization of Noetherian quasi-excellent `ℚ`-schemes: ResolutionOfSingularitiesCharacteristicZero
§§7.5, 7.7, 7.15. Universal resolvability in dimension at most three, strict normal crossings supports and
valuative points: AdicCoefficientsAndComparisonsPartII §§PA.0.8, PA.0.10–PA.0.12, PA.1.3. Modifications,
strict transforms, regular schemes, strict normal crossings divisors and quasi-excellence:
SchemeAndStackFoundations §§0.21, 4.11, 4.13, 4.17; `IsQuasiExcellentRing` and
`IsQuasiExcellentScheme` repeat the definitions of §0.21 only so that `Suggested.lean`, which imports
no roadmap, can state the theorems of §§6.2, 6.4 and 7.3. The filtered-colimit presentation of
characteristic-zero valuation algebras by smooth algebras: ArcTopologyAndDescent §0.7, proved there from
global resolution; no statement here uses it, and it is not restated.

**Already in the library.** Valuation subrings, local subrings with their domination order and the
existence of a dominating valuation (`LocalSubring.exists_le_valuationSubring`), regular local rings,
smoothness and étaleness at a prime with their local structure theorems, function fields and generic
points of integral schemes, ideal sheaves and the valuative criterion: Mathlib. Centres of
valuations, blow-ups and their affine charts, modifications, regular schemes, G-rings and regular
loci, Nagata and universally catenary rings, the properness of a blow-up along an ideal sheaf of
finite type, its isomorphism away from the centre and its extension from an open subscheme, and the
stability of regularity under quotients by nonzerodivisors and under flat unramified maps: Tau Ceti.

**Outside this roadmap.**

- Uniformization after a finite or a purely inseparable extension of the function field (KK09
  Theorems 1.1–1.5, T13 Theorem 1.3.2 and Corollary 1.3.3), smooth uniformization over non-Noetherian
  valuation rings beyond §§3.4–3.5 and 5.6, and the patching of local uniformizations into resolution
  of threefolds (Cossart–Piltant 2019 (CP19) Proposition 4.6, with Zariski's finite resolving families):
  they need the structure theory of smooth algebras over valuation rings, embedded resolution of
  surfaces in regular threefolds and principalization in regular threefolds, none of which the layers
  above use.
- The logarithmic form in dimension at most three (T24 Remark 2.1.11 (iv), after CP19): the four forms
  and the cofinal form are §6.4; the logarithmic form would need a blow-up whose centre, together with
  the boundary, has strict normal crossings reduced preimage, while AdicCoefficientsAndComparisonsPartII
  §§PA.0.11–PA.0.12 give a regular modification on which the preimage of a chosen closed set has strict
  normal crossings support, with no blow-up centre to control (§6.2, Checks, shows that the centre
  matters).
- Teissier's embedded local uniformization through toric deformations (Te14, including its Corollary
  7.25) and the dependent-values case of Hironaka's game (dMN20 beyond Theorem 2.1).
- Global resolution and its three-dimensional inputs (ResolutionOfSingularitiesCharacteristicZero;
  AdicCoefficientsAndComparisonsPartII §§PA.0.10–PA.0.12; LogicAndDefinabilityInNumberTheoryPartII
  §1.3b); global factorization of birational morphisms of regular surfaces (EllipticKTheory §6.4).
- Alterations and Gabber's weak and prime-to-`ℓ` local uniformization (SchemeAndStackFoundations
  §§4.16–4.20; AdicCoefficientsAndComparisonsPartII Layer PA.6; EtaleDualityAndPerverseSheavesPartII
  Layer 2), Riemann–Zariski spaces themselves (AdicCoefficientsAndComparisonsPartII Layer PA.1;
  ClassicalAdicEtaleCohomology §2.4), logarithmic and toroidal geometry
  (AdicCoefficientsAndComparisonsPartII Layer PA.4).
- Spaces of real valuations and model functions, weighted blow-ups, key polynomials, local
  monomialization of morphisms, simultaneous uniformization in towers, uniformization on rigid,
  Berkovich and adic spaces, and the reduction to height one for rings with zero divisors
  (Novacoski–Spivakovsky (NS16z)). Monomial valuations with weights in ordered groups of height above
  one have no source and are not stated.

## Exact supplier contracts

### From Mathlib

- `ValuationSubring`, `ValuationSubring.ValueGroup`, `ValuationSubring.toLocalSubring`,
  `ValuationSubring.isMax_toLocalSubring` (valuation rings are maximal for domination); `LocalSubring`
  with its order (`S ≤ T` exactly when `S ⊆ T` and the inclusion is local),
  `LocalSubring.exists_le_valuationSubring` and `LocalSubring.ofPrime` (the localization of a subring
  of a field at a prime, as a local subring); `IsLocalRing.ResidueField` with the algebra map between
  residue fields along a local homomorphism.
- `AddValuation` with codomain `WithTop ℝ` for real valuations; `Algebra.trdeg`; `ringKrullDim`;
  `Ideal.height_le_spanFinrank`; `Module.rank`; `Algebra.IsTranscendentalSeparable` and
  `Algebra.IsSeparablyGenerated` (separable and separably generated field extensions).
- `AlgebraicGeometry.IsProper.eq_valuativeCriterion` (`AlgebraicGeometry/ValuativeCriterion.lean`: a
  morphism is proper exactly when it is quasi-compact, quasi-separated, locally of finite type and
  satisfies the existence and uniqueness parts of the valuative criterion), for the lift of a valuation
  to a blow-up or a modification.
- `AlgebraicGeometry.Scheme.functionField`, `genericPoint` and `AlgebraicGeometry.Scheme.fromSpecStalk`
  (the morphism from the spectrum of a stalk, at the generic point the spectrum of the function field),
  for centres; `AlgebraicGeometry.Scheme.IdealSheafData` with its lattice order (`⊥` the zero ideal
  sheaf); `AlgebraicGeometry.Scheme.IsSeparated`, `AlgebraicGeometry.IsClosedImmersion`,
  `AlgebraicGeometry.Scheme.residueField` and `topologicalKrullDim`.
- `IsRegularLocalRing` (a Noetherian local ring whose maximal ideal is generated by `ringKrullDim`
  elements), `MvPolynomial.isRegularRing_of_isRegularRing`; `AdicCompletion`.
- `Algebra.EssFiniteType`, `IsLocalization.AtPrime`; `Algebra.FormallySmooth`, `Algebra.IsSmoothAt`
  (formal smoothness of the localization), `Algebra.IsStandardEtale`,
  `Algebra.IsEtaleAt.exists_isStandardEtale` and
  `Algebra.IsSmoothAt.exists_isStandardEtale_mvPolynomial` (for a finitely presented algebra smooth at
  a prime, a localization at an element outside it is standard étale over a polynomial ring).

### From Tau Ceti

- `Valuation.centerIdeal` (`TauCeti/RingTheory/Valuation/Center.lean`): the centre on `R` of a
  valuation bounded by `1` on `R`, a prime ideal (`Valuation.isPrime_centerIdeal`).
- `AlgebraicGeometry.Scheme.IdealSheafData.blowup` (`AlgebraicGeometry/Blowup/IdealSheaf.lean`, the
  relative `Proj` of the Rees algebra) and `Ideal.affineBlowup` (`RingTheory/Ideal/AffineBlowup.lean`,
  the chart algebra `A[I/a]`), with `AlgebraicGeometry.Scheme.IdealSheafData.blowupChart` (the chart
  over an affine open, an open immersion); `AlgebraicGeometry.Scheme.IdealSheafData.isProper_blowupToBase`
  (the blow-up along an ideal sheaf that is finitely generated on every affine open is proper);
  `AlgebraicGeometry.Scheme.IdealSheafData.isIso_blowupToBase_restrict_of_disjoint_support`
  (`AlgebraicGeometry/Blowup/Restriction.lean`: the blow-up is an isomorphism over every open disjoint
  from the centre, for any ideal sheaf);
  `AlgebraicGeometry.Scheme.IdealSheafData.existsUnique_comp_blowupToBase_eq_of_isEffectiveCartier`
  (`AlgebraicGeometry/Blowup/UniversalProperty.lean`: a morphism pulling the centre back to an effective
  Cartier divisor factors uniquely through the blow-up);
  `AlgebraicGeometry.Scheme.IdealSheafData.exists_blowup_extension`
  (`AlgebraicGeometry/Blowup/Extension.lean`: on a locally Noetherian scheme, a blow-up of an open
  subscheme whose centre avoids the preimage of an open `U` extends to a proper blow-up of the scheme,
  with centre disjoint from `U`, restricting to the given one in a cartesian square).
- `TauCeti.AlgebraicGeometry.IsModification` (`AlgebraicGeometry/Morphisms/Modification/Basic.lean`:
  proper, an isomorphism over a dense open with dense preimage) and
  `TauCeti.AlgebraicGeometry.IsModification.birational`.
- `TauCeti.AlgebraicGeometry.IsRegular` and `TauCeti.AlgebraicGeometry.IsRegular.of_smooth`.
- `TauCeti.IsRegularLocalRing.isDomain`, `TauCeti.IsRegularLocalRing.isRegular_of_ofList_eq_maximalIdeal`,
  `TauCeti.IsRegularLocalRing.quotient_span_singleton`,
  `TauCeti.IsRegularLocalRing.of_quotient_nonZeroDivisor`,
  `TauCeti.IsRegularLocalRing.of_flat_of_formallyUnramified`, `TauCeti.IsRegularRing.of_isLocalization`.
- `TauCeti.Ring.IsNagata`, `TauCeti.Excellence.IsUniversallyCatenary`.
- `TauCeti.Excellence.IsGRing` (`RingTheory/RegularLocalRing/GRing.lean`: Noetherian, with regular
  completion maps of the local rings) and `TauCeti.Excellence.regularLocus`
  (`RingTheory/RegularLocalRing/Locus.lean`: the primes with regular localization), from which
  `IsQuasiExcellentRing` is built as in SchemeAndStackFoundations §0.21.

### From TauCetiRoadmap.LocalFieldsRamificationPartII

Conventions (valued fields as valuation subrings, value groups, height); §2.1 (a finite extension of
valued fields is unramified after henselization exactly when the valuation ring is essentially étale);
§2.3 (unramified extensions); §5.1 (composites and their value groups and residue fields); §5.2 (the
coarsening chain, height as the number of convex subgroups); §5.3 (algebraic independence of
elements with independent values and residues, the Abhyankar inequality for field extensions).

### From TauCetiRoadmap.DefectOfValuedFields

Conventions (additive notation, the absolute inertia field `Kᵘ`, separable extensions); §2.1 (defectless
fields); §2.3 (trivially valued fields are defectless); §8.1 (transcendence defect, standard valuation
transcendence bases, finite generation of `Γ_F/Γ_K` and `κ_F/κ_K` without transcendence defect); §8.4
(inertial generation: over a defectless field, with separable residue extension and torsion-free value
group quotient, a valued function field without transcendence defect lies in the absolute inertia field
of `K(T)` for a standard basis `T`).

### From TauCetiRoadmap.IntegralClosureOfIdealsAndReductionsPartII

Conventions (the fibre cone and the analytic spread); §8.1 (Cohen's dimension inequality for extension
domains, equality over universally catenary rings, the dimension formula); §9.6 (`ht I ≤ ℓ(I) ≤ dim R`);
§12.2 (existence and construction of Rees valuations); §12.5 (c) (Ratliff: universally catenary
Noetherian domains are the locally formally equidimensional ones); §12.7 (c) (the residue transcendence
degree of a Rees valuation).

### From TauCetiRoadmap.GroebnerGeometry

§4.2 (for an ideal `I` of a commutative ring `R`, the associated graded ring
`gr_I R = ⊕ Iⁿ/Iⁿ⁺¹` on Mathlib's direct sums, its degree-zero identification with `R/I`, and the
generator map `(R/I)[X₁, …, X_s] → gr_I R` sending `Xᵢ` to the degree-one class of the `i`-th member
of a finite generating family of `I`).

### From TauCetiRoadmap.ResolutionOfSingularitiesCharacteristicZero

§7.5 (a generically reduced Noetherian quasi-excellent `ℚ`-scheme is resolved by a finite sequence of
blow-ups in regular centres, projective and an isomorphism over the regular locus); §7.7
(principalization of a coherent ideal, nonzero at every generic point, on a reduced Noetherian
quasi-excellent `ℚ`-scheme by a projective modification with regular source and strict normal crossings
support).

§7.15 (principalization of a coherent ideal `J`, nonzero at every generic point, on a regular Noetherian
quasi-excellent `ℚ`-scheme `X` by a finite composite of blow-ups whose centres lie, as sets, over `V(J)`,
with every stage regular and the strict normal crossings support of `J·O` containing the exceptional
locus; Temkin 2008 (T08), Theorem 1.1 (iii) with Definitions 2.2.6 and 2.2.10 (iii), and Lemma 4.2.4).

### From TauCetiRoadmap.AdicCoefficientsAndComparisonsPartII

§PA.0.8 (strict normal crossings supports); §§PA.0.10–PA.0.12 (Noetherian quasi-excellent schemes of
dimension at most two are universally resolvable, separated ones of dimension at most three in the proper
sense); §PA.1.3 (valuative points and their centres).

### From TauCetiRoadmap.SchemeAndStackFoundations

§0.21 (quasi-excellence, stable under finite type); §4.11 (modifications and strict transforms); §4.13
(regular schemes; the regular locus of a scheme locally of finite type over a perfect field is its smooth
locus); §4.17 (strict normal crossings divisors).

## References

- **KK05**: Hagen Knaf and Franz-Viktor Kuhlmann, *Abhyankar places admit local uniformization in any
  characteristic*, Ann. Sci. École Norm. Sup. (4) 38 (2005), 833–846; arXiv:math/0304159. Theorems 1.1,
  1.2, 5.3, Corollaries 1.3, 5.2, Theorem 4.1, Lemmas 4.2, 5.1, §§1, 4.
- **KK09**: Hagen Knaf and Franz-Viktor Kuhlmann, *Every place admits local uniformization in a finite
  extension of the function field*, Adv. Math. 221 (2009), 428–453; arXiv:math/0702856 (numbering of
  v1). §1, Theorem 1.6, Lemma 3.7.
- **K00**: Franz-Viktor Kuhlmann, *Valuation theoretic and model theoretic aspects of local
  uniformization*, in Resolution of Singularities, Progr. Math. 181 (2000), 381–456; arXiv:1003.5689.
  Theorems 6.2, 15.1, 20.3.
- **T24**: Michael Temkin, *Height reduction for local uniformization of varieties and non-archimedean
  spaces*, J. Algebra 646 (2024), 205–235; arXiv:2301.09160. §2.1.4, Lemma 2.1.3, Definitions 2.1.6,
  2.1.9, Remark 2.1.11, Lemmas 2.2.2, 2.2.4, 2.2.6, Theorem 2.3.1.
- **T13**: Michael Temkin, *Inseparable local uniformization*, J. Algebra 373 (2013), 65–119;
  arXiv:0804.1554. Remark 1.3.4; Theorem 1.3.2 and Corollary 1.3.3 (outside this roadmap).
- **T08**: Michael Temkin, *Desingularization of quasi-excellent schemes in characteristic zero*, Adv.
  Math. 219 (2008), 488–522; arXiv:math/0703678 (numbering of v2). Theorem 1.1 (iii), Definitions
  2.2.6, 2.2.10 (iii).
- **NS14**: Josnei Novacoski and Mark Spivakovsky, *Reduction of local uniformization to the rank one
  case*, in Valuation Theory in Interaction (2014), 404–431; arXiv:1204.4751. Theorems 1.1–1.3,
  Definitions 2.8, 2.11, 2.20–2.22, Lemmas 2.3, 2.5, 2.9, 2.10, 2.12, 2.15, 2.18, 2.19, Corollaries 2.13,
  2.14, 2.17.
- **NS16**: Josnei Novacoski and Mark Spivakovsky, *On the local uniformization problem*, Banach Center
  Publ. 108 (2016), 231–238; arXiv:1509.06350. §2, Theorem 3.1.
- **NS16z**: Josnei Novacoski and Mark Spivakovsky, *Reduction of local uniformization to the case of
  rank one valuations for rings with zero divisors*, arXiv:1509.03122 (outside this roadmap).
- **C22**: Steven Dale Cutkosky, *Local uniformization of Abhyankar valuations*, Michigan Math. J. 71
  (2022), 859–891; arXiv:2003.06374. Theorems 1.1–1.3, Definitions 4.1, 4.2, Proposition 4.3, Lemma 4.4,
  Theorems 4.9, 4.10, 4.14.
- **dMN20**: Michael de Moraes and Josnei Novacoski, *Perron transforms and Hironaka's game*, J. Algebra
  563 (2020), 100–110; arXiv:1907.02094. Theorem 2.1.
- **JM12**: Mattias Jonsson and Mircea Mustaţă, *Valuations and asymptotic invariants for sequences of
  ideals*, Ann. Inst. Fourier 62 (2012), 2145–2209. §3.1, Proposition 3.1; §3.2, Proposition 3.7.
- **MN15**: Mircea Mustaţă and Johannes Nicaise, *Weight functions on non-Archimedean analytic spaces and
  the Kontsevich–Soibelman skeleton*, Algebraic Geometry 2 (2015), 365–404. §2.4.2, Lemma 2.4.3,
  Proposition 2.4.4.
- **ELS03**: Lawrence Ein, Robert Lazarsfeld and Karen E. Smith, *Uniform approximation of Abhyankar
  valuation ideals in smooth function fields*, Amer. J. Math. 125 (2003), 409–440; arXiv:math/0202303.
  Proposition 2.8.
- **Te14**: Bernard Teissier, *Overweight deformations of affine toric varieties and local
  uniformization*, in Valuation Theory in Interaction (2014), 474–565; arXiv:1401.5204. Definition 7.23.
- **CP19**: Vincent Cossart and Olivier Piltant, *Resolution of singularities of arithmetical
  threefolds*, J. Algebra 529 (2019), 268–535; arXiv:1412.0868. Proposition 4.6 (outside this roadmap).
- **HS06**: Craig Huneke and Irena Swanson, *Integral closure of ideals, rings, and modules*, LMS Lecture
  Note Series 336, Cambridge University Press, 2006. Corollary 5.5.9, Propositions 6.6.4, 6.6.6, Theorem
  6.6.7, Lemma 6.6.8, Theorem 6.7.9, Theorem 8.8.1, Lemma 8.8.2, Definition 14.5.1, Theorem 14.5.2,
  Theorem B.3.2.
- **stacks**: The Stacks project, Tags 02ND (the blow-up of an integral scheme along a nonzero ideal
  sheaf is integral), 080B (a composite of blow-ups along finitely presented centres of a quasi-compact
  quasi-separated scheme is a blow-up) and 080M (a blow-up of a quasi-compact open extends to a blow-up
  of the scheme).
- Cited by locator only: **A65** (Shreeram S. Abhyankar, *Uniformization of Jungian local domains*, Math.
  Ann. 159 (1965), 1–43, §4, Theorem 2); **A56v** (Shreeram S. Abhyankar, *On the valuations centered in
  a local domain*, Amer. J. Math. 78 (1956), Theorems 1 and 3, the origin of HS06 Theorems 6.6.7 and
  14.5.2, and Lemma 12, the union of the quadratic sequence along a valuation); **Z40** (Oscar Zariski,
  *Local uniformization on algebraic varieties*, Ann. of Math. 41 (1940), Theorem 2 and the main theorem,
  local uniformization in characteristic zero); **Z44r** (Oscar Zariski, *Reduction of the singularities
  of algebraic three dimensional varieties*, Ann. of Math. 45 (1944), Theorem U1); **E79** (George A.
  Elliott, *On totally ordered groups, and K₀*, LNM 734 (1979)).
