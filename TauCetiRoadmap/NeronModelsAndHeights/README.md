# Roadmap: Néron models and heights: the line over 𝔽_p, Néron models over base curves, identity models and volumes

**Summary.** The result this roadmap serves is the finiteness of the Tate–Shafarevich group `Ш(A/K)`,
with the rank and leading-coefficient formula of Birch and Swinnerton-Dyer, for every abelian variety
`A` over a global function field `K`, which DivisorClassesOnSurfacesOverFiniteFields states given named
inputs. One of those inputs, that the formula follows once one primary part of `Ш(A/K)` is finite, is
reached on the route of the formal library behind that roadmap through NeronModelsAndHeightsPartII and
the FunctionFieldLeadingTerms roadmaps, which take from this part the Néron models, identity models and
volumes that enter the leading coefficient.

This part works over a *base*: a smooth projective geometrically connected curve `X` over a finite
field `k` of characteristic `p`, with function field `K` and places `v`. It builds the projective line
over `𝔽_p` with its torus `𝔾_m` and its two ends, two tools on bases, Néron models of abelian varieties
over `K` with their identity models, and, for a smooth commutative group `G` over `X`, its Lie bundle
`Lie G` and its volume over a finite set `E` of places, `q^χ(G) · ∏_(v∈E) #G(κ(v))/#Lie_v(G)` with
`χ(G)` the Euler characteristic of `Lie G`. The headline theorems:

- *Néron models over a base.* Every abelian variety `A` over `K` has a Néron model `N` over `X`, and
  every Néron model of `A` is an H-projective abelian scheme (a closed subscheme of some `ℙⁿ`) over
  some open subset containing the generic point. For every place `v` and every ring map
  from the local ring at `v` to a discrete valuation ring `R` under which the maximal ideal generates
  the maximal ideal of `R`, the `R`-points of `N` over `v` map bijectively to its points over the
  fraction field of `R`. Given the resolution statement (R₀) over `k` (every integral projective
  `k`-variety receives a projective morphism from a smooth integral one that is an isomorphism over a
  prescribed nonempty smooth open subset), every Néron model of `A` is H-quasi-projective over `X`
  (it embeds in some `ℙⁿ_X` by a quasi-compact immersion).
- *Identity models.* The identity components of the fibres of `N` form an open subgroup `G`, smooth
  with geometrically connected fibres, and H-quasi-projective whenever `N` is. Every homomorphism into
  `A` from the generic fibre of a smooth separated commutative group of finite type over `X` with
  geometrically connected fibres extends uniquely to a homomorphism into `G`, and the sections `G(X)`
  form a subgroup of finite index of `A(K)`.
- *Covers étale over the torus.* Every nonempty open subset `U` of `X` contains the full preimage of
  `𝔾_m ⊂ ℙ¹_(𝔽_p)` under some finite flat surjective map `X → ℙ¹_(𝔽_p)` that is étale over `𝔾_m`.
  Moreover `U` has places of arbitrarily large degree.

NeronModelsAndSemistableAbelianVarieties supplies the Néron mapping property, existence and uniqueness
over Dedekind schemes, the group law, the component group, base change along regular maps of discrete
valuation rings, the finite index of the sections of the identity component and the Lie bundle of a
smooth group scheme. GroupSchemesOverABase gives the identity component over a base;
DivisorClassesOnSurfacesOverFiniteFieldsPartIII gives bases, places, windows and covers;
PadicDifferentialEquationsAndRigidCohomology gives Kedlaya's finite projections, étale off a
hyperplane; and DivisorClassesOnSurfacesOverFiniteFields, which states the end goal, has the Néron
models and Tamagawa numbers with which those here are compared.

Below, Layer 1 builds the Laurent rings, the line with its torus and ends, over-covers and the two
tools on bases; Layer 2 the Néron models over a base, their four properties and the identity models;
Layer 3, which uses neither of the others, the invariant differentials, the Lie bundle and the volumes.

## Conventions

- **Universes and the formal library.** All schemes of a statement lie in one universe, and fields lie
  in the universe of the schemes. The formal library OAI26lib works in universe `0`, so its statements
  are the case of that universe.
- **Bases.** A *base* `B` is a base in the sense of the Conventions of
  DivisorClassesOnSurfacesOverFiniteFieldsPartIII, with the properties of its §1.1:
  - a finite field `k` of characteristic `p`, with `q = #k`;
  - a scheme `X` with `π : X → Spec k` smooth, projective and geometrically connected, `X` of
    dimension one;
  - the function field `K` and the generic point `η : Spec K → X`;
  - the places `v`, the closed points of `X`, with local ring `O_v`, maximal ideal `m_v`, residue field
    `κ(v)` and `q_v = #κ(v)`;
  - the degree `deg v = log_p q_v` over the prime field.

  In `Suggested.lean` a base is a morphism `π : X ⟶ Spec k` that is Mathlib's
  `AlgebraicGeometry.SmoothOfRelativeDimension` of relative dimension `1`, Tau Ceti's
  `TauCeti.AlgebraicGeometry.IsProjective` and Mathlib's `AlgebraicGeometry.GeometricallyConnected`;
  `X` is then integral (DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1(a)), and `η` is
  `genericSpec`, Mathlib's morphism `AlgebraicGeometry.Scheme.fromSpecStalk` at the generic point with
  its source written as the spectrum of the field `K`, Mathlib's `AlgebraicGeometry.Scheme.functionField`.

  A *window* of `B` is an open immersion `j : U → X` through which `η` factors, together with its
  finite set of *ends*, the places outside the image of `j`. A *cover of bases* `f : B → C` is a finite
  flat morphism `X_B → X_C` with a field map `K_C → K_B` making the square of generic points
  cartesian; the two constant fields may differ.
- **Groups over a base.** A *commutative group over* a scheme `S` is an object of `Over S` with
  Mathlib's `CategoryTheory.GrpObj` structure and `CategoryTheory.IsCommMonObj`, separated and of finite
  type over `S`; homomorphisms are morphisms of group objects (`CategoryTheory.IsMonHom`). For a
  morphism `s : Spec R → S`, `G(s)` is the group of morphisms `Spec R → G` over `s`, natural in `R`.
  `G` is *good* when it is smooth over `S` with geometrically connected fibres, and an *abelian variety
  over `S`* when it is good and H-projective over `S`. Over a field these are the commutative group
  schemes and abelian varieties of DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1. An abelian
  variety over a field is Tau Ceti's `TauCeti.AlgebraicGeometry.AbelianVariety`, a proper
  geometrically integral group scheme. Projectivity over a field is JacobianChallenge §E.2, geometric
  integrality of a smooth connected group with its origin is SchemeAndStackFoundations §0.8, and
  commutativity is Mathlib's `AlgebraicGeometry.isCommMonObj_of_isProper_of_geometricallyIntegral`.
- **Cartesian arrows.** For `u : S → T`, a commutative group `G` over `S` and `H` over `T`, a
  *cartesian arrow of groups from `G` to `H` along `u`* is a morphism `a : G → H` such that the square
  formed by `a`, `u` and the two structure maps is cartesian (Mathlib `CategoryTheory.IsPullback`) and
  every induced map `G(s) → H(u ∘ s)` is additive. Equivalently, it is an isomorphism of commutative
  groups over `S` from `G` to the base change `H ×_T S`. These are the groups over a base and the
  cartesian arrows that the family's AbelianDualityAndLifting plans.
- **Projectivity.** A morphism `f : Y → S` is *H-projective* if it factors as a closed immersion
  `Y → ℙⁿ_S` over `S` (Stacks, Definition 29.44.1 (2) (01W8)). It is *H-quasi-projective* if it
  factors as a quasi-compact immersion `Y → ℙⁿ_S` over `S` (Stacks, Definition 29.41.1 (2) (01VW)); the
  word *quasi-projective* of part (1) of that definition, finite type with a relatively ample invertible
  sheaf, is not used here. These notions are StableReduction §2.9, which
  ResolutionInPositiveCharacteristic §8.1 takes; the formal library calls them projective and
  quasi-projective, and they are `IsHProjective` and `IsHQuasiProjective` in `Suggested.lean`, where
  `ℙⁿ_S` is the product of `S` with `Proj ℤ[x₀, …, xₙ]`. Tau Ceti's
  `TauCeti.AlgebraicGeometry.IsProjective` is the Stacks project's projectivity of a morphism, a
  closed subscheme of the projective bundle of a finite-type quasi-coherent module; it is weaker in
  general, and the two agree over an affine base, a finite-type module over an affine scheme being a
  quotient of a free one of finite rank.
- **The resolution statement.** For a field `k`, (R₀)_k is the statement of
  ResolutionInPositiveCharacteristic §8.1: every integral scheme projective over `k` with a nonempty
  open subset smooth over `k` receives an H-projective dominant morphism from an integral scheme smooth
  over `k` that is an isomorphism over that open subset. In `Suggested.lean` it is
  `ResolutionByProjectiveModifications`, with the body of that section. It is a named hypothesis: no
  statement here asserts it, and the statements that use it have it in their own text.
- **Differentials and cohomology.** For a morphism `Y → S`, `Ω¹_(Y/S)` is the sheaf of relative
  differentials of StableReduction §0.1. It is glued from Tau Ceti's
  `AlgebraicGeometry.Scheme.relativeDifferentials` over affine bases and commutes with base change.
  For a sheaf of modules `F` on a scheme `X` over a field `k`, `Hⁱ(X, F)` is
  `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`, a `k`-vector space
  (SchemeAndStackFoundations §2.6).
- **Numbering.** Sections are numbered consecutively across the layers: Layer 1 holds §1.1, Layer 2
  §§2.2–2.3 and Layer 3 §3.4. The clause letters inside a section are part of its numbering: §2.2(b)
  is clause (b) of §2.2. The labels (A1), (A2) and (A3), under which the roadmaps of this family cite
  three statements on Néron models and group schemes, denote NeronModelsAndSemistableAbelianVarieties
  §§1.12, 2.10 and 1.13.
- **Statuses.** Each section records its status.
  - *T1*: the route written in the section is complete from Mathlib, the pinned Tau Ceti, the cited
    sections of other roadmaps and earlier sections, side conditions included.
  - *T2*: the statement is exact and the route is an outline of the formal library's steps in order,
    with what each takes.
  - A statement *proved in the formal library* is proved there by a declaration with a closed term in
    FunctionFieldBSD/Assembly/BirchSwinnertonDyer.lean, for the library's own objects in universe `0`;
    the section names what that term takes.
- **The formal library's objects.** OAI26lib states the sections below on objects of its own:
  - its groups over a scheme are given by their points over every ring-valued point, with the group
    laws natural in the ring;
  - its differentials are a sheaf of logarithmic differentials with trivial log structures, which the
    library identifies with the Kähler differentials stalk by stalk;
  - its cohomology is that of its own Godement resolution, and its Euler characteristic uses that
    cohomology.

  The statements below are made on the objects of these Conventions. The T1 routes prove them for these
  objects, and no statement here asserts an identification of the library's objects with them.

## Layer 1: The projective line over `𝔽_p` and tools on bases

This layer builds the Laurent rings and the end maps at the two ends of the line, the line
`ℙ¹_(𝔽_p)` as a base with its torus window, over-covers, and two statements about every base: covers
of the line étale over the torus inside every nonempty open subset, and places of arbitrarily large
degree.

### 1.1 The line over `𝔽_p`, its torus and ends, over-covers, and the tools on bases

Let `p` be a prime.

(a) *Laurent rings and the two ends.* Put `G_p = 𝔽_p[T, T⁻¹]`, Mathlib's `LaurentPolynomial (ZMod p)`,
and `L_p = 𝔽_p((T))`, Mathlib's `LaurentSeries (ZMod p)`. The two *ends* are `0` and `∞`, with signs
`sgn(0) = 1` and `sgn(∞) = −1`. A ring map `f : R → S` induces the coefficientwise maps
`R[T, T⁻¹] → S[T, T⁻¹]` and `R((T)) → S((T))`: Mathlib's `AddMonoidAlgebra.mapRingHom` on Laurent
polynomials and `HahnSeries.map` on the coefficients of Laurent series. For every ring `R` and end `e`,
define the *end map*
`ι_e : R[T, T⁻¹] → R((T))` as the ring map that is the identity on coefficients and sends `T^i` to
`T^(sgn(e)·i)`.

- The coefficient of `T^i` in `ι_e(a)` is the coefficient of `T^(sgn(e)·i)` in `a`, and
  `sgn(e)·(sgn(e)·i) = i`; so `ι_e` is injective.
- The coefficientwise maps are ring maps, send identities to identities and composites to composites,
  send ring isomorphisms to ring isomorphisms, and commute with the end maps: `ι_e` followed by the map
  on Laurent series induced by `f` equals the map on Laurent polynomials induced by `f` followed by
  `ι_e`.
- `ι_0` is the inclusion of Laurent polynomials into Laurent series, and `ι_∞` is `ι_0` composed with
  the automorphism `T ↦ T⁻¹` of `R[T, T⁻¹]` (Mathlib `LaurentPolynomial.invert`).

*Needs:* Mathlib `LaurentPolynomial`, `LaurentPolynomial.invert`, `AddMonoidAlgebra.mapRingHom`,
`LaurentSeries`, `HahnSeries`, `HahnSeries.map`, `ZMod`.

**Checks.**

- `ι_∞(T + T⁻²) = T⁻¹ + T²`: the coefficient of `T²` in the image is `1`, the coefficient of
  `T^((−1)·2) = T⁻²` in `T + T⁻²`. A definition with `ι_∞ = ι_0` would put `T` into `𝔽_p[[T]]` at the
  end `∞`, where `T` has a pole.
- `ι_e(T·T⁻¹) = 1 = ι_e(T)·ι_e(T⁻¹)` at both ends, and for the reduction `ℤ → 𝔽_3` the coefficientwise
  image of `ι_∞(2T − T⁻¹) = 2T⁻¹ − T` is `2T⁻¹ + 2T`, which is `ι_∞` of the image `2T + 2T⁻¹`.

(b) *The line.* `Line_p` is the base with `k = 𝔽_p`, `X = ℙ¹_(𝔽_p) = Proj 𝔽_p[X₀, X₁]` and `π` its
structure map: smooth of relative dimension one, projective, and geometrically connected, being
geometrically irreducible. The *torus inclusion* `j : Spec G_p → ℙ¹_(𝔽_p)` is `Spec` of the inclusion
`𝔽_p[T] → G_p` followed by the standard chart `𝔸¹ → ℙ¹` with coordinate `T = X₀/X₁`. It is an open
immersion whose image is the intersection of the two standard charts. The *end* `0` is the point
`[0 : 1]` (where `T = 0`) and the end `∞` is `[1 : 0]`; each is the complement of one standard chart,
hence closed, so both are places, of degree one. They are distinct, `ends = {0, ∞}`, and a place lies
in `ends` exactly when it is not in the image of `j`. The *window of the line* is `Spec G_p` with `j`,
the factorisation of `η` through `j`, and `ends`.

- The function field of `Line_p` is `𝔽_p(T)`, and `η` factors through `j` by the inclusion
  `G_p → 𝔽_p(T)`.
- On Tau Ceti's carriers, `X` is `TauCeti.AlgebraicGeometry.projectiveLine (ZMod p)` and `j` is
  `TauCeti.AlgebraicGeometry.projectiveLine.torusInclusion (ZMod p)`, which lands in the chart
  `TauCeti.AlgebraicGeometry.projectiveLine.polynomialChartι` of index `1` with Laurent parameter `T`.

*Needs:* DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1; Tau Ceti
`TauCeti.AlgebraicGeometry.projectiveLine`, `TauCeti.AlgebraicGeometry.projectiveLine.torusInclusion`,
`TauCeti.AlgebraicGeometry.projectiveLine.polynomialChartι`,
`TauCeti.AlgebraicGeometry.projectiveLine.infinity`; Mathlib `AlgebraicGeometry.IsOpenImmersion`,
`Polynomial.toLaurent`.

**Checks.**

- For `p = 2` the places of degree one of `ℙ¹_(𝔽_2)` are `T = 0`, `T = 1` and `∞`. The ends are the
  first and the last; the place `T = 1` and the place `T² + T + 1 = 0` of degree two lie in the image of
  `j`.
- *Which point is the end `0`.* Tau Ceti's `TauCeti.AlgebraicGeometry.projectiveLine.infinity` is the
  point `[0 : 1]`, the zero of the coordinate of the chart of index `1`, and under `torusInclusion` that
  coordinate is `T`. So Tau Ceti's `infinity` is the end `0` here, where `ι_0` applies with sign `+1`;
  reading the name as the end `∞` would exchange the signs of the two ends.

(c) *Over-covers.* For a cover of bases `f : B → C` and windows `s = (U_s, j_s)` of `B` and
`t = (U_t, j_t)` of `C`, an *over-cover of `f` from `s` to `t`* is a morphism `h : U_s → U_t` such that
the square formed by `j_s`, `h`, `f` and `j_t` is cartesian: `U_s` is the pull-back of `U_t` along `f`.

- An over-cover from `s` to `t` is unique when it exists, since `j_t` is a monomorphism. It exists
  exactly when the image of `j_s` is the preimage under `f` of the image of `j_t`. Then a place `w` of
  `B` is an end of `s` exactly when `f(w)` is an end of `t`.
- The identity of a window is an over-cover of the identity cover. Over-covers compose along composites
  of covers, the cartesian squares pasting.

*Needs:* DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1; Mathlib `CategoryTheory.IsPullback`.

**Checks.**

- *Cartesian, not merely commutative.* For the identity cover of `Line_p` and the window `s` whose open
  set is the torus minus the place `T = 1`, the inclusion into the torus makes the square commute. It is
  not an over-cover to the window of the line, because the pull-back of the torus along the identity
  is the whole torus.
- *An over-cover that is not étale.* The map `[X₀ : X₁] ↦ [X₀^p : X₁^p]` of `ℙ¹_(𝔽_p)` is a cover of
  `Line_p` by itself (finite flat of degree `p`, with field map `T ↦ T^p`). The preimage of the torus is
  the torus, and the over-cover `T ↦ T^p` is finite and flat but nowhere étale, its derivative being
  `0`.

(d) *Tools on bases.* Prove:

- (i) *Covers étale over the torus* (`exists_cover_etale_over_torus`). For every base `B` and every
  nonempty open `U ⊆ X` there are a cover of bases `f : B → Line_p`, a window `w` of `B` whose image
  lies in `U`, and an over-cover `h` of `f` from `w` to the window of the line, with `h` étale. In the
  Lean statement `f` is a finite flat morphism `X → ℙ¹_(𝔽_p)`, hence proper and surjective, hence a
  cover of bases (DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1(c)); the window is the first
  projection from the fibre product of `f` and `j`, whose image lies in `U` and contains the generic
  point, and the over-cover is the second projection; `𝔽_p` is lifted to the universe of `X`.
- (ii) *Places of large degree* (`exists_place_card_residueField_gt`). For every base `B`, every
  nonempty open `U ⊆ X` and every `n ∈ ℕ`, there is a place `v` in `U` with `deg v > n`, that is
  `q_v > pⁿ`.
- (ii′) *Closed points of large degree* (`exists_closedPoint_card_residueField_gt`). For every scheme
  `Y` of finite type over a finite field of characteristic `p`, every open `V ⊆ Y` containing a point
  that is not closed in `Y`, and every `n ∈ ℕ`, there is a closed point `y` of `Y` in `V` with
  `#κ(y) > pⁿ`. Statement (ii) follows: it is the case of a base, every nonempty open of which
  contains the generic point.
- *Lemma: no place of degree dividing `n` lands in the torus.* Let `n > 0`, let
  `AS_n : 𝔸¹_(𝔽_p) → 𝔸¹_(𝔽_p)` be `x ↦ x^(pⁿ) − x`, and let `f : X → ℙ¹_(𝔽_p)` satisfy
  `f ∘ η = c ∘ AS_n ∘ x` for some `x ∈ K`, read as `Spec K → 𝔸¹_(𝔽_p)`, where `c` is the chart of
  coordinate `T`. Then for every place `v` with `deg v` dividing `n`, `f(v)` does not lie in the image
  of `j`.

Route of (ii′). Closed points of a scheme of finite type over a finite field have finite residue fields.
For `d ≤ n`, the residue field of a closed point `y` with `#κ(y) = p^d` embeds into the field of
`p^(n!)` elements, since `d` divides `n!` (Mathlib `FiniteField.nonempty_algHom_of_finrank_dvd`). So `y`
is the image of a point of `Y` with values in that field, distinct closed points giving distinct points.
A scheme of finite type over a finite field has finitely many points with values in a finite local ring
(DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1(c)), so the closed points with `#κ(y) ≤ pⁿ` are
finite in number. For schemes of universe `0` this finiteness is in Tau Ceti:
`AlgebraicGeometry.Scheme.Hom.finite_setOf_natCard_residueField_eq` says that a scheme quasi-compact and
locally of finite type over `Spec ℤ`, as `Y` is, has finitely many points with residue field of `q`
elements for each `q ≠ 0`, and the set above is the union of these sets over `1 ≤ q ≤ pⁿ`. `V` has
infinitely many closed points: removing finitely many closed points from `V` leaves an open set that
still contains the non-closed point, hence a closed point of `Y`, `Y` being
Jacobson (Mathlib `JacobsonSpace`). For a base, `U` contains the generic point, which is not closed
because `X` has dimension one (DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1(a)), and `deg v > n`
means `q_v > pⁿ`. The finiteness of the places of bounded degree is also AlgebraicCurves §5.6 for
function fields over finite fields, and FunctionFieldArithmetic §5.1 takes it from there.

Route of (i). `X` is H-projective over `𝔽_p`: `π` is projective over the field `k`, hence H-projective,
a finite-type module on `Spec k` being free of finite rank, so that its projective bundle is `ℙⁿ_k`
(Conventions, Projectivity; the identification in the route of StableReduction §2.9 (a));
`Spec k → Spec 𝔽_p` is H-projective, `Spec k` being a closed point of `ℙ¹_(𝔽_p)`, and composites of
H-projective morphisms are H-projective (StableReduction §2.9 (b);
Stacks, Lemma 29.44.7 (01WE)). `X` is smooth over `𝔽_p`, `k` being étale over `𝔽_p`, so it is
geometrically reduced, and it has pure dimension one. Let `D = X ∖ U`,
a finite set of places (DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1(a)), and let `S` be one
place in `U`. Apply PadicDifferentialEquationsAndRigidCohomology §RD.5.6 to `X` over `𝔽_p` with an ample
line bundle and with `D` and `S`, taking for the hyperplane at infinity the end `∞`. It gives a finite
morphism `f : X → ℙ¹_(𝔽_p)`, étale off `f⁻¹(∞)`, with `f(D) ⊆ {∞}`. `f` is proper, and surjective
because its image is closed and irreducible of dimension one; so it is a cover of bases
(DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1(c)). Let `W` be the pull-back of `j` along `f`,
with projections `r : W → X` (an open immersion) and `h : W → Spec G_p`. The image of `r` is
`f⁻¹(j(Spec G_p))`. It lies in `f⁻¹(ℙ¹ ∖ {∞})`, which misses `D`, hence in `U`, and it contains the
generic point, `f` being dominant. So `r` gives a window `w`, and `h` is an over-cover by construction.
`h` is étale, being a base change of the restriction of `f` over `ℙ¹ ∖ {∞}`.

Second route of (i), the formal library's:
1. Fix étale coordinates: `X` is smooth of relative dimension one over `𝔽_p`, so there is an étale
   `x : V → 𝔸¹_(𝔽_p)` on an open `V` containing the generic point (SchemeAndStackFoundations §0.8).
2. Let `Z` be the finite set of places outside `V ∩ U` and `n = ∏_(v∈Z) deg v > 0`.
3. Since `AS_n` is étale, its derivative being `−1`, the composite `d = c ∘ AS_n ∘ x` is étale on `V`.
4. `d` extends to `f : X → ℙ¹_(𝔽_p)` over `𝔽_p` (AlgebraicCurves §12G (i)), proper and surjective, so a
   cover of bases.
5. Form `W`, `r` and `h` as above. A point of `W` over a place outside `V ∩ U` would give `v ∈ Z` with
   `deg v` dividing `n` and `f(v)` in the torus, against the lemma; so the image of `r` lies in `V ∩ U`.
6. `h` is étale because `j ∘ h = f ∘ r` is a restriction of `d` and `j` is an open immersion.

Route of the lemma. Suppose `f(v)` lies in the torus. The two points of `Spec O_v` map into the open
torus, the image of the generic point being a generization of `f(v)`, so `Spec O_v → X → ℙ¹` factors
through `j` by a ring map `s : G_p → O_v`. Then `y = s(T)` is a unit of `O_v` with `y = x^(pⁿ) − x` in
`K`. `x` is integral over the integrally closed `O_v`, so
`x ∈ O_v` (Mathlib `IsIntegrallyClosed`). Write `n = m·deg v`; then `pⁿ = q_v^m`, so `a^(pⁿ) = a` on
`κ(v)` (Mathlib `FiniteField.pow_card_pow`) and the residue of `y` is `0`, against `y` being a unit.

Status: (a)–(c) are definitions; (d) is T1. Statements (i) and (ii) are proved in the formal library,
with no class argument.

*Needs:* DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1;
PadicDifferentialEquationsAndRigidCohomology §RD.5.6; SchemeAndStackFoundations §0.8 and AlgebraicCurves
§12G; Tau Ceti `AlgebraicGeometry.Scheme.Hom.finite_setOf_natCard_residueField_eq`; Mathlib
`FiniteField.nonempty_algHom_of_finrank_dvd`, `FiniteField.pow_card_pow`, `IsIntegrallyClosed`,
`JacobsonSpace`, `AlgebraicGeometry.Etale`, `AlgebraicGeometry.IsFinite`, `AlgebraicGeometry.Flat`.

**Checks.**

- For `B = Line_p` and `U` the torus, `f` the identity, `w` the window of the line and `h` the identity
  satisfy (i). For `U = X` the same data serve.
- *The naive coordinate fails.* For `E : y² = x³ − x` over `𝔽_3` and its coordinate `x : E → ℙ¹_(𝔽_3)`,
  finite of degree two, the pull-back of the torus is `E` minus the points over `x = 0` and `x = ∞`. The
  map `x` ramifies over the roots `x = 1, 2` of the cubic, which lie in the torus, so it is not étale
  over the torus. Statement (i) needs another map.
- *The divisibility in the lemma is needed.* On `ℙ¹_(𝔽_p)` with `x = T` and `n = 1`,
  `f = c ∘ AS_1 ∘ T` sends each place `T = a`, `a ∈ 𝔽_p`, of degree one to `a^p − a = 0`, the end `0`,
  outside the torus. A place of degree two, `T = α` with `α ∈ 𝔽_(p²) ∖ 𝔽_p`, goes to `α^p − α ≠ 0`, in
  the torus; there `deg v = 2` does not divide `1`.
- `n = 0` is excluded: `AS_0` is the zero map `x ↦ x − x`, which is not étale.
- (ii) for `Line_2`, `U` the torus and `n = 1`: the place `T² + T + 1 = 0` has degree two.
- *(ii′) needs a non-closed point.* For `Y = Spec 𝔽_q` and `V = Y`, the only closed point has
  `#κ(y) = q`, so the conclusion fails for `pⁿ ≥ q`; `V` contains no point that is not closed.

### Examples

- `B = Line_p` with its torus window; the window of `ℙ¹_(𝔽_q)` minus its `𝔽_q`-rational points (the
  places `v` with `κ(v) = 𝔽_q`).
- An elliptic curve over `𝔽_q` with `U` the complement of its origin: (i) gives a cover of `Line_p`
  étale over the torus whose torus window lies in `U`.

### Dependencies

§1.1 uses DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 (bases, places, windows, covers, finite
point sets), PadicDifferentialEquationsAndRigidCohomology §RD.5.6 (Kedlaya's projections) and
StableReduction §2.9 (H-projective morphisms) for its first route of (d)(i), SchemeAndStackFoundations
§0.8 and AlgebraicCurves §12G for the second route, and the Tau Ceti projective line.

## Layer 2: Néron models and identity models over a base

This layer defines Néron models over a base in the shape of groups over a base, proves their existence
and three properties (H-quasi-projectivity given the resolution statement (R₀), abelian reduction over an
open set, and bijectivity on points over discrete valuation rings of ramification index one), and
builds their identity models.

### 2.2 Néron models over a base

Let `B` be a base.

(a) *Definitions.*

- For morphisms `i : S → Y` and `p : Z → Y`, `Z` has the *Néron mapping property relative to `i`* if,
  for every scheme `T` with smooth `t : T → Y` and every `g : T ×_Y S → Z` with `p ∘ g = t ∘ pr₁`,
  there is exactly one `f : T → Z` with `p ∘ f = t` and `f ∘ pr₁ = g` (Bosch–Lütkebohmert–Raynaud,
  §1.2, Definition 1, p. 12). This is the mapping property of NeronModelsAndSemistableAbelianVarieties
  §1.1, Tau Ceti's
  `TauCeti.AlgebraicGeometry.Neron.NeronMappingProperty` for `i` and `Z` in `Over Y`.
- For a commutative group `A` over `Spec K`, a *Néron model* of `A` is a commutative group `N` over `X`
  with a cartesian arrow of groups from `A` to `N` along `η`, whose structure map is smooth, and which
  has the Néron mapping property relative to `η`.
- For an `X`-scheme `G` and a place `v`, `c_v(G)` is the number (Mathlib `Nat.card`, `0` for an infinite
  set) of connected components of `G ×_X Spec κ(v)^alg`, for an algebraic closure `κ(v)^alg`, that every
  `κ(v)`-automorphism of `κ(v)^alg` maps to themselves. It is not the number of connected components of
  the fibre over `κ(v)`.

For an abelian variety `A` over `K` these are the Néron model and the count `c_v` of
DivisorClassesOnSurfacesOverFiniteFields §10.4 (the comparison (d) below); here `A` is any commutative
group over `Spec K` and `G` any `X`-scheme.

The API of the definitions:

- *Agreement with the marked models.* A Néron model `N` of an abelian variety `A`, marked by the
  isomorphism `A ≅ N ×_X Spec K` of its arrow, is a marked Néron model of `A` in the sense of
  NeronModelsAndSemistableAbelianVarieties §1.2 for `j = η` (Tau Ceti
  `TauCeti.AlgebraicGeometry.Neron.NeronModel`). Its group law is the one that
  NeronModelsAndSemistableAbelianVarieties §1.5 extends from `A` (Tau Ceti
  `TauCeti.AlgebraicGeometry.Neron.NeronModel.grpObj`). Conversely, a marked Néron model of `A` with that
  group law is a Néron model of `A`. The two mapping properties ask the same bijection, smoothness
  turns quasi-compactness into finite type, and the group law is unique (Tau Ceti
  `TauCeti.AlgebraicGeometry.Neron.NeronModel.existsUnique_grpObj_isMonHom`).
- *Uniqueness.* Two Néron models of `A` are isomorphic by exactly one isomorphism of groups over `X`
  compatible with the arrows from `A` (NeronModelsAndSemistableAbelianVarieties §§1.4 and 1.5; Tau Ceti
  `TauCeti.AlgebraicGeometry.Neron.NeronModel.existsUnique_iso`).
- *Extension of homomorphisms.* Let `H` be a commutative group over `X` with smooth structure map, `C`
  a commutative group over `Spec K` with a cartesian arrow to `H` along `η`, and `φ : C → A` a
  homomorphism. Then there is exactly one homomorphism `H → N` compatible with `φ` and the two arrows.
  It extends by the mapping property, its additivity holds because two morphisms from the smooth
  `H ×_X H` agreeing on the generic fibre are equal, and uniqueness is the mapping property
  (NeronModelsAndSemistableAbelianVarieties §§1.3 and 1.5; Tau Ceti
  `TauCeti.AlgebraicGeometry.Neron.Model.extend`, the extension from any smooth test object, with
  `TauCeti.AlgebraicGeometry.Neron.Model.hom_ext` for the additivity;
  `TauCeti.AlgebraicGeometry.Neron.NeronModel.extendHom` is the case in which `H` is itself a Néron
  model).
- *Sections.* Restriction to the generic point followed by the arrow is a group isomorphism
  `N(X) ≅ A(K)`: this is the mapping property for `T = X` (Tau Ceti
  `TauCeti.AlgebraicGeometry.Neron.NeronModel.homMulEquiv`).
- *Component counts.* For a commutative group `G` over `X`, `c_v(G)` is the number of `κ(v)`-points of
  the component group `π₀(G_v/κ(v))` of the fibre (NeronModelsAndSemistableAbelianVarieties §2.2):
  `κ(v)` is finite, hence perfect, so `κ(v)^alg` is a separable closure, its `κ(v)`-automorphisms form
  the Galois group, and the Galois-fixed components are the rational points of the component group.
  So `c_v(G) ≥ 1`, the identity component being fixed, and `c_v(G) = 1` when the fibre `G_v` is
  connected.

**Checks.**

- *The mapping property is not smoothness.* `𝔾_(m,X)` is a smooth commutative group with generic fibre
  `𝔾_(m,K)` but no Néron model of it: for `T = X` and the `K`-point `t ∈ K^×` of a nonconstant
  function, an extension would be a unit of `Γ(X, O_X) = k`, which `t` is not.
- *`c_v` counts fixed geometric components.* For an elliptic curve with nonsplit multiplicative
  reduction of type `I₅` at `v`, the geometric component group is `ℤ/5` with Frobenius acting by `−1`.
  The orbits are `{0}`, `{1, 4}` and `{2, 3}`, so `c_v = 1`, while the fibre over `κ(v)` has three
  connected components and the fibre over `κ(v)^alg` has five.
- For the constant group `(ℤ/2)_X`, `c_v = 2` at every place; for `𝔾_(a,X)`, `c_v = 1`.

(b) *Néron models over a base.* Prove: for every base `B` and every abelian variety `A` over `K`,

- (1) `A` has a Néron model;
- (2) given the resolution statement (R₀)_k of ResolutionInPositiveCharacteristic §8.1 for the
  constant field `k` of `B`, every Néron model `N` of `A` is H-quasi-projective over `X`
  (`neronModel_isHQuasiProjective`);
- (3) for every Néron model `N` of `A` there is an open `U ⊆ X` containing the generic point such that
  `N ×_X U` is an abelian variety over `U`, good and H-projective (`neronModel_exists_open_abelian`:
  the base change of `N` to `U` is H-projective with geometrically connected fibres, and it is smooth
  as `N` is);
- (4) for every Néron model `N` of `A`, every place `v`, every discrete valuation ring `R` with fraction
  field `F`, and every ring map `φ : O_v → R` with `φ(m_v)R = m_R`: with `s : Spec R → X` the composite
  of `Spec φ` and `Spec O_v → X`, and `t` the induced `F`-point, the map `N(s) → N(t)` is bijective
  (`neronModel_existsUnique_extend_dvr`: every point of `N` over `t` extends uniquely to a point over
  `s`).

In the Lean statements a Néron model is Tau Ceti's marked model
`TauCeti.AlgebraicGeometry.Neron.NeronModel` relative to `genericSpec`, with its commutative group law
`TauCeti.AlgebraicGeometry.Neron.NeronModel.grpObj`; by the agreement in the API of (a) these are the
Néron models of (a). Clause (1) over every connected Dedekind scheme is
NeronModelsAndSemistableAbelianVarieties §1.9, and the route of (1) below specialises it.

Clauses (1), (3) and (4) take no hypothesis beyond `B` and `A`. For a base of universe `0`, (R₀)_k
holds under the statement (R₀) of DivisorClassesOnSurfacesOverFiniteFields §10.6, a named input there,
which no statement here asserts. It quantifies over the perfect fields of positive characteristic of
universe `0`, and the finite constant field `k` is one of them. So for such a base the four clauses hold
together given (R₀), and in particular given (R₀) and the class of the dual, the form in which the
formal library states them (c).

(c) *Status and routes.* Clauses (1), (3) and (4) are T1, by the routes below. Clause (2) is T2: given
(R₀)_k and the projective model `Y` below, its derivation is complete, and the existence of `Y` rests on
steps (ii)–(iv), which are outlined only. The four clauses together are proved in the formal library.
Its closed term takes the library's class of the dual, which the family's AbelianDualityAndLifting
plans, and its resolution statement (R₀) of DivisorClassesOnSurfacesOverFiniteFields §10.6, derived
there from (R) by ResolutionInPositiveCharacteristic §8.1. Of the class of the dual (OAI26lib,
AbelianVarieties/DualSpec.lean, the class DualTheory with its fields mul and cube) the library's route
uses two clauses, and AbelianSchemesAndArithmeticModuli states both as theorems:

- the multiplication clause (for `n ≠ 0`, `[n]` is an isogeny of every abelian scheme over a locally
  Noetherian base) is a case of its §A3.2, which holds over every base;
- the cube clause (for an abelian variety `A₀` over a field, a line class `L` on `A₀` and points `x`, `y`
  of `A₀` over any scheme over that field, `(x + y)^*L + (x − y)^*L = 2·x^*L + y^*L + (−y)^*L`) follows
  from the theorem of the cube of its §A1.5, the trivialisation of the alternating product of the seven
  partial-sum pull-backs of `L` (rigidified at zero, as every line bundle over a field can be) pulled
  back along `(x, y, −y)`.

The route of (2) below cites these sections in their place, so the class of the dual is no hypothesis
here.

Route of (1). `X` is a connected Dedekind scheme: integral, Noetherian, regular and of dimension one
(DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1(a)). NeronModelsAndSemistableAbelianVarieties
§1.9 gives a marked Néron model of `A` over `X`, §1.5 its commutative group law (Tau Ceti
`TauCeti.AlgebraicGeometry.Neron.NeronModel.isCommMonObj`), and the agreement in the API of (a) makes
it a Néron model.

Route of (3). `A` is projective over `K` (JacobianChallenge §E.2), hence H-projective. For Tau Ceti's
projectivity this holds because a finite-type module over the field `K` is free of finite rank, so its
projective bundle is `ℙⁿ_K` (Conventions, Projectivity; the identification in the route of
StableReduction §2.9 (a)); projectivity over the ring `K` is H-projectivity by StableReduction §2.9 (c).
Let `A ⊆ ℙⁿ_K` be a closed immersion and `Ā` the scheme-theoretic closure of `A` in `ℙⁿ_X`. It is
H-projective over `X`, reduced with every component dominating `X`, hence flat
(SchemeAndStackFoundations §0.8, `flat_over_dedekind`), with generic fibre `A`. By
SchemeAndStackFoundations §0.8 (`generic_fibre_spreading`, smoothness and geometric connectedness) and
§0.9 (`spreading_out_models`, `finite_presentation_limits`, applied to the zero section, the group law
and the inverse of `A` and to the identities between them), there is a nonempty open `U` over which
`Ā` is smooth with geometrically connected fibres and carries a commutative group law extending that
of `A`. Then `Ā ×_X U` is an abelian variety over `U`. As an abelian scheme it is a Néron model of `A`
over `U` (NeronModelsAndSemistableAbelianVarieties §1.8), and so is `N ×_X U`
(NeronModelsAndSemistableAbelianVarieties §1.10; Tau Ceti
`TauCeti.AlgebraicGeometry.Neron.NeronModel.restrict`). By uniqueness
(NeronModelsAndSemistableAbelianVarieties §§1.4 and 1.5) the two are isomorphic as groups over `U`,
so `N ×_X U` is good and H-projective.

Route of (4). `φ` is local, since `φ(m_v)R = m_R` is a proper ideal. It is injective, since
`φ(ϖ) ≠ 0` for a uniformiser `ϖ` of `O_v` (otherwise `m_R = 0`), and it is flat, `R` being
torsion-free over the discrete valuation ring `O_v` (Mathlib `IsDedekindDomain.flat_iff_torsion_eq_bot`).
It is a regular ring map (Tau Ceti `TauCeti.Excellence.RegularAlgebraMap`), as its two fibres show.

- The closed fibre `R/m_v R = R/m_R` is a field, an extension of the perfect field `κ(v)`, so it is
  geometrically regular over `κ(v)`.
- The generic fibre is `K ⊗_(O_v) R = R[1/ϖ] = F`, `φ(ϖ)` being a uniformiser of `R`. `K` is a
  function field of one variable over the perfect field `k`, so `Ω¹_(K/𝔽_p) = Ω¹_(K/k)` has dimension
  one: Mathlib `KaehlerDifferential.exact_mapBaseChange_map` with `Ω¹_(k/𝔽_p) = 0`, and the rank-one
  sheaf `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.FixedRank.relativeDifferentials` read at the
  generic point through `TauCeti.AlgebraicGeometry.relativeDifferentialsGenericStalkEquiv`. Hence
  `[K : K^p] = p` (DerivedDeRhamCohomology §0.23).
- `ϖ`, of valuation one, is not a `p`-th power, so `K = K^p(ϖ)` and `K^(1/p^m) = K(ϖ^(1/p^m))`. Every
  finite purely inseparable `L/K` lies in some `K^(1/p^m)`.
- `F ⊗_K K(ϖ^(1/p^m)) = F[x]/(x^(p^m) − ϖ)` is a field, the polynomial being Eisenstein for the
  uniformiser `ϖ` of `R`. `F ⊗_K L` is a subring of it finite over `F`, hence a field. So the generic
  fibre is geometrically regular over `K`.

Now NeronModelsAndSemistableAbelianVarieties §1.12, base change along regular maps of discrete
valuation rings, applies to `S = X`, the point `v` and `φ`: `N ×_X Spec R` is the Néron model of `A_F`
over `R`, and `N(s) = (N ×_X Spec R)(R) → A(F) = N(t)` is bijective.

Route of (2), the formal library's (T2), given (R₀)_k. Let `Y` be a projective model of `A` over `X`
such that every morphism from the generic fibre of a smooth separated `X`-scheme `T` of finite type to
`A` extends, at every point of `T`, into the smooth locus `Y^sm` of `Y`. Step (v), from `Y` to the
four clauses:

- `Y^sm` has the mapping property. The group law extends from `A` by the mapping property: the zero,
  the addition and the negation extend uniquely, and the group laws hold by uniqueness. So `Y^sm` is a
  Néron model.
- Every Néron model is isomorphic to `Y^sm`, an open subscheme of the H-projective `Y`, hence
  H-quasi-projective, an open immersion into the Noetherian `Y` being quasi-compact.
- Let `U` be the complement of the image of `Y ∖ Y^sm`. It is open, `Y` being proper, and it contains
  the generic point. Over `U` the model is all of `Y`, projective and smooth. Its fibres are
  geometrically connected because multiplication by every `n ≠ 0` on `A` is surjective (the
  multiplication clause, AbelianSchemesAndArithmeticModuli §A3.2).
- Clause (4) is the route above.

The model `Y` is built in four steps:

- (i) An initial projective model `X₀` over `X` with smooth total space, of dimension `dim A + 1`. It is
  the model over a curve of ResolutionInPositiveCharacteristic §9.2 (c), given (R₀)_k. That section asks
  the base `X` H-projective over `k` and `A` H-projective over `K`, which they are, projectivity over a
  field giving H-projectivity as in the route of (3). This is the only place where the route of (2)
  uses (R₀)_k; steps (ii)–(v) use no further hypothesis.
- (ii) Test points: at each place, a generic point of a component of the fibre of the smooth locus of
  `X₀` at which an integer order, computed from a basis of the tangent module at the point and a fixed
  basis of `Lie A` over `K`, is least.
- (iii) An encoding of translation by points of `A` in a projective model through the cube clause
  (AbelianSchemesAndArithmeticModuli §A1.5), by families of evaluations at the test points.
- (iv) Every horizontal map from a smooth `X`-scheme extends into the smooth locus of the closure model
  `Y`. The vertical case is decoded at the test points and descended by flatness.

The library proves the surjectivity in (4) by its own route. An `F`-point extends to an `R`-point of
`X₀`, which is projective over `X` and integral with generic fibre `A`, hence flat
(SchemeAndStackFoundations §0.8). Its total space is smooth over `k`, hence regular. A uniformiser of
`O_v` stays one in `R`, so it is part of a regular system of parameters at the closed point of that
`R`-point. That point is then a regular point of the fibre, a smooth point of the fibre over the
perfect `κ(v)` (SchemeAndStackFoundations §4.13), and a smooth point of `X₀` over `X`. The smooth locus
maps to `N` by the mapping property.

(d) *Comparisons.*

- *With the statement file.* A Néron model in the sense of (a) is a Néron model in the sense of
  DivisorClassesOnSurfacesOverFiniteFields §10.4, and conversely. Both ask a commutative group scheme
  over `X`, smooth and separated, with `A` as its generic fibre as groups, and the mapping property for
  every smooth `X`-scheme `T`. The statement file asks quasi-compactness, which with smoothness is
  finite type, and phrases the test through `X`-morphisms `T ×_X Spec K → M`. Its `c_v(M)` is the count
  `c_v` of (a), and for a Néron model this is the Tamagawa number `c_v` of
  DivisorClassesOnSurfacesOverFiniteFields §4.5.
- *With the marked models.* NeronModelsAndSemistableAbelianVarieties §§1.1–1.2 and Tau Ceti's
  `TauCeti.AlgebraicGeometry.Neron.NeronModel` ask the same clauses, in any universe and without the
  group structure, which their group law derives from the mapping property (the API of (a)).
- *With the manuscript.* OAI26TCD (§1.2, the data of Theorem 1.2, p. 2) takes the Néron model of `A`
  as known and puts `c_v = #π₀(A_v)(κ(v))`, with `c_v = 1` at good reduction. The rational points of
  `π₀` over the finite field `κ(v)` are the Galois-fixed geometric components, so `c_v` agrees. Its
  §13.2.1 (p. 64) takes the open set where `A` has good reduction, which clause (3) provides. The proof
  of its Lemma 13.7 (p. 65) takes the product of the Néron model of `A` with the identity component of
  that of the dual to be quasi-projective, which clause (2) and §2.3 provide given (R₀)_k.

*Needs:* DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1;
DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1; JacobianChallenge §E.2;
NeronModelsAndSemistableAbelianVarieties §§1.1–1.5, 1.8–1.10, 1.12 and 2.2; SchemeAndStackFoundations
§§0.8, 0.9 and 0.21; DerivedDeRhamCohomology §0.23; for clause (2) and the formal library's routes,
AbelianSchemesAndArithmeticModuli §§A1.5 and A3.2, DivisorClassesOnSurfacesOverFiniteFields §10.6 and
SchemeAndStackFoundations §4.13; for the comparisons
(d), DivisorClassesOnSurfacesOverFiniteFields §§4.5 and 10.4; Tau Ceti
`TauCeti.AlgebraicGeometry.Neron.NeronMappingProperty`,
`TauCeti.AlgebraicGeometry.Neron.NeronModel`, `TauCeti.AlgebraicGeometry.Neron.NeronModel.grpObj`,
`TauCeti.AlgebraicGeometry.Neron.NeronModel.existsUnique_grpObj_isMonHom`,
`TauCeti.AlgebraicGeometry.Neron.NeronModel.isCommMonObj`,
`TauCeti.AlgebraicGeometry.Neron.NeronModel.existsUnique_iso`,
`TauCeti.AlgebraicGeometry.Neron.Model.extend`, `TauCeti.AlgebraicGeometry.Neron.Model.hom_ext`,
`TauCeti.AlgebraicGeometry.Neron.NeronModel.extendHom`,
`TauCeti.AlgebraicGeometry.Neron.NeronModel.homMulEquiv`,
`TauCeti.AlgebraicGeometry.Neron.NeronModel.restrict`, `TauCeti.Excellence.RegularAlgebraMap`,
`TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.FixedRank.relativeDifferentials`,
`TauCeti.AlgebraicGeometry.relativeDifferentialsGenericStalkEquiv`; Mathlib `Nat.card`,
`IsDedekindDomain.flat_iff_torsion_eq_bot`, `KaehlerDifferential.exact_mapBaseChange_map`,
`AlgebraicGeometry.Smooth`, `CategoryTheory.IsPullback`.

**Checks.**

- *A constant abelian variety.* For `B` with `X = ℙ¹_(𝔽_q)` and `A = E₀ ×_(𝔽_q) Spec K` for an elliptic
  curve `E₀` over `𝔽_q`, `N = E₀ × X` is a Néron model (an abelian scheme). It is H-projective, so (2)
  holds, (3) holds with `U = X`, and `c_v = 1` at every place.
- *Degenerate.* For `A = Spec K`, the Néron model is `X` itself, every `c_v = 1`, and (3) holds with
  `U = X`.
- *Index one matters in (4).* For `R = Ô_v`, the completion, `φ(m_v)R = m_R` and (4) gives
  `N(Ô_v) ≅ A(K_v)`. Take instead `p` odd, `E` with split multiplicative reduction of type `I₁` at `v`
  and `R` the valuation ring of `K_v(√ϖ)`, so that `φ(m_v)R = m_R²`. With `q` the Tate parameter, of
  `R`-valuation `2`, the class of `√ϖ`, of `R`-valuation `1`, in `F^×/q^ℤ = E(F)`, `F = Frac R`, is a
  point on the non-identity component of the Néron model over `R`. So it is not in the image of the
  points of `N` over `R`, which lie in the identity component (NeronModelsAndSemistableAbelianVarieties
  §1.1, last Check), and bijectivity fails.
- *The identity map in (4).* For `R = O_v` and `φ` the identity, (4) says that every `K`-point of `A`
  extends over `Spec O_v`, the local form of the sections isomorphism of (a).

### 2.3 Identity models

Let `B` be a base, `A` an abelian variety over `K` and `N` a Néron model of `A`.

(a) *Evaluation of sections.* For a commutative group `G` over `X` and a cartesian arrow `a` from `A`
to `G` along `η`, the *evaluation* `ev_a : G(X) → A(K)` restricts a section to the generic point and
transports it along `a`. It is additive.

(b) *Identity models.* An *identity model* of `N` consists of:

- a commutative group `G` over `X`, good and H-quasi-projective over `X`;
- a homomorphism `ι : G → N` that is an open immersion;
- a cartesian arrow `c` from `A` to `G` along `η` such that `ι`, `c`, the arrow of `N` and the identity
  of `A` commute;
- *unique extension of homomorphisms*: for every commutative group `C` over `Spec K`, every good `H`
  over `X` with a cartesian arrow from `C` to `H` along `η`, and every homomorphism `f : C → A`, there is
  exactly one homomorphism `H → G` compatible with `f`;
- *finite index*: `ev_c : G(X) → A(K)` is injective with finite cokernel;
- *lifting of cartesian arrows*: for every scheme `T`, every `j : T → X`, every good group `H` over `T`
  and every cartesian arrow from `H` to `N` along `j`, there is a cartesian arrow from `H` to `G` along
  `j` compatible with `ι`.

(c) *Existence.* Prove: for every Néron model `N` of every abelian variety `A` over `K`, the identity
component `G = N⁰` of the route below, with its inclusion `ι` and the arrow `c` there, is good and
satisfies every clause of (b) after the first; and `G` is H-quasi-projective over `X`, so that
`(G, ι, c)` is an identity model of `N`, whenever `N` is H-quasi-projective over `X`. In particular,
given (R₀)_k of ResolutionInPositiveCharacteristic §8.1 for the constant field `k` of `B`, every Néron
model of every abelian variety over `K` has an identity model (§2.2(b)(2)).

The Lean statement is `exists_identityModel`: for the marked Néron model `N` with its group law (§2.2(b)),
there are `G` and `ι` with every clause above. In it the arrow `c` is an isomorphism of groups from `A`
to the generic fibre of `G`, compatible with `ι` and the marking of `N`; the finite index is stated in
`N(X)`, which the sections isomorphism of §2.2(a) identifies with `A(K)`, as finitely many sections of
`N` representing every coset of the image of `G(X)`, and the injectivity of `ι_*` holds because `ι` is
an open immersion; unique extension takes for `C` the generic fibre of `H`, to which every `C` with a
cartesian arrow to `H` along `η` is isomorphic; and a cartesian arrow from `H` along `j` is an
isomorphism of groups from `H` to the base change along `j`.

Route. Let `G = N⁰` be the identity component of GroupSchemesOverABase §0.2: an open subgroup scheme,
smooth and quasi-compact over `X`, whose fibres are the identity components of the fibres of `N`, and
whose formation commutes with base change. It is NeronModelsAndSemistableAbelianVarieties §2.1's open
identity model.

- *Good and H-quasi-projective.* Each fibre of `G` is connected with a rational point, the origin, hence
  geometrically connected (SchemeAndStackFoundations §0.8, `rational_point_component`; Tau Ceti
  `TauCeti.geometricallyConnected_of_section`). `G` is separated and of finite type, being a
  quasi-compact open subscheme of `N`. When `N` is H-quasi-projective over `X`, as it is given (R₀)_k by
  §2.2(b)(2), so is `G`: the inclusion of `G` followed by a quasi-compact immersion `N → ℙⁿ_X` is a
  quasi-compact immersion.
- *Lifting.* For a good `H` over `T` with a cartesian arrow to `N` along `j`, `H ≅ N ×_X T` has
  connected fibres, so `N ×_X T` equals its identity component `G ×_X T`. The arrow therefore factors
  through the open immersion `ι`, and the square stays cartesian. With `H = A` and `j = η` this gives
  `c`.
- *Extension.* The mapping property of `N` extends `f` to a homomorphism `H → N` (the API of §2.2(a)).
  It maps the connected fibres of `H`, which contain zero, into the identity components, so it factors
  through `ι`. It is unique because `ι` is a monomorphism.
- *Finite index.* `ev_c = ev_N ∘ ι_*`, where `ev_N : N(X) → A(K)` is bijective (§2.2(a)) and `ι_*` is
  injective. The cokernel is finite by NeronModelsAndSemistableAbelianVarieties §2.10, the finite index
  of the sections of the identity component, applied to the connected Dedekind scheme `X`.
- *Uniqueness.* For every identity model, `ι(G)` is an open subgroup of `N` whose fibres are open
  subgroups of the fibres of `N`, connected and containing the origin, hence equal to the identity
  components. So `ι(G) = N⁰`, and an identity model is unique up to the unique isomorphism compatible
  with the maps `ι`.

Status: T1; the last sentence of (c) takes §2.2(b)(2), whose status is T2. Existence is proved in the
formal library given the statement §2.2(b), whose closed term it takes. The library argues the
finite cokernel through the finite groups `N(κ(t))` in place of the component groups, at the finitely
many places where the fibre of `N` is not connected.

*Comparisons.* NeronModelsAndSemistableAbelianVarieties §2.1 gives the open identity model `M⁰ ⊂ M`
over a connected Dedekind base with generic fibre `A`. (b) asks in addition the three universal clauses
and the finite index, which the route derives. The manuscript OAI26TCD (Definition 13.6, p. 65) takes,
for the Néron model of the dual abelian variety, its open subgroup of fibrewise identity components.
The proof of its Lemma 13.7 (p. 65) uses that the Weil-étale groups of the Néron model and of this
open subgroup differ by finite groups; the finite cokernel of (b) is that comparison on global sections
only.

*Needs:* §2.2; GroupSchemesOverABase §0.2; NeronModelsAndSemistableAbelianVarieties §§2.1 and 2.10;
SchemeAndStackFoundations §0.8; Tau Ceti `TauCeti.geometricallyConnected_of_section`; Mathlib
`AlgebraicGeometry.IsOpenImmersion`, `AlgebraicGeometry.QuasiCompact`.

**Checks.**

- For the constant `A = E₀ ×_(𝔽_q) Spec K` over `ℙ¹_(𝔽_q)`, every fibre of `N = E₀ × X` is connected,
  so `G = N`, `ev_c` is bijective and its cokernel is `0`.
- *The cokernel is bounded by the Tamagawa numbers.* By NeronModelsAndSemistableAbelianVarieties §2.10,
  `#coker(ev_c)` is at most the product of
  the `c_v(N)` over the places where `N_v` is disconnected. So it is `1` when every `c_v(N) = 1`, as for
  every elliptic curve whose bad fibres are all of type `I₁` or nonsplit `I₅`.
- *`G` is pinned by goodness.* If some fibre of `N` is disconnected, `N` itself is not good, so
  `(N, id)` is no identity model. An open subgroup strictly inside `N⁰` cannot occur: its fibre at each
  point is an open, hence closed, subgroup of the connected fibre of `N⁰`, so it is that fibre.

### Examples

- A constant abelian variety over `ℙ¹_(𝔽_q)`: `N = G = E₀ × ℙ¹`, `c_v = 1`.
- An elliptic curve over `𝔽_q(t)` whose Néron model has a split fibre of type `I_n` at `t = 0` and
  connected fibres elsewhere: `c_0 = n`, and `G(X)` has index at most `n` in `E(K)`.

### Dependencies

§2.2 uses DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 (bases) and
DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 (groups over a field). It uses
NeronModelsAndSemistableAbelianVarieties §§1.1–1.5, 1.8–1.10, 1.12 (base change along regular maps of
discrete valuation rings) and 2.2, JacobianChallenge §E.2 (abelian varieties are projective) and
StableReduction §2.9 (H-projective morphisms) for the routes of (2) and (3), SchemeAndStackFoundations
§§0.8 and 0.9 (spreading out), and SchemeAndStackFoundations §0.21 (regular ring maps) and
DerivedDeRhamCohomology §0.23 (p-bases) for the regularity in (4). For the
formal library's route of (2) it uses ResolutionInPositiveCharacteristic §§8.1 and 9.2,
DivisorClassesOnSurfacesOverFiniteFields §10.6, AbelianSchemesAndArithmeticModuli §§A1.5 and A3.2 and
SchemeAndStackFoundations §4.13, and for the comparisons (d) DivisorClassesOnSurfacesOverFiniteFields
§§4.5 and 10.4. §2.3 uses §2.2, GroupSchemesOverABase §0.2, NeronModelsAndSemistableAbelianVarieties
§§2.1 and 2.10 (the finite index of the sections of the identity component), SchemeAndStackFoundations
§0.8, and ResolutionInPositiveCharacteristic §8.1 for the statement (R₀)_k.

## Layer 3: The Lie bundle and volumes

This layer builds the invariant differentials and the Lie bundle of a smooth commutative group over
a scheme, and the Euler characteristic and volumes of a smooth commutative group over a base; the
Euler characteristic enters the leading coefficient of the Birch–Swinnerton-Dyer formula through
`q^χ(B, Lie 𝒜)`.

### 3.4 Invariant differentials, the Lie bundle and volumes

(a) *Differentials of a smooth morphism.* For `f : Y → S`, `Ω¹_(Y/S)` is the sheaf of relative Kähler
differentials (Conventions). If `f` is smooth, `Ω¹_(Y/S)` is finite locally free, of rank at `y` the
relative dimension `r` of `f` at `y` (Stacks, Lemma 29.35.12 (02G1)). Near a point `y` it is free on
`dz_1, …, dz_r` for étale chart coordinates `(z_1, …, z_r) : V → 𝔸^r_S` on a neighbourhood `V` of `y`.

(b) *Invariant differentials and the Lie bundle.* For a commutative group `G` over `S` with zero section
`e`, the *invariant differentials* are `ω_G = e^*Ω¹_(G/S)`. When `G` is smooth over `S`, `ω_G` is finite
locally free, the pull-back of one, and the *Lie bundle* `Lie G = Hom(ω_G, O_S)` is its dual, finite
locally free of the same rank: it is the Lie bundle `Lie(G/S)` of NeronModelsAndSemistableAbelianVarieties
§1.13, written `Lie G` here.

- *Rank.* The rank of `ω_G` and of `Lie G` at `s ∈ S` is the relative dimension of `G` at `e(s)`.
- *Invariance.* `Ω¹_(G/S)` is the pull-back of `ω_G` along the structure map (SchemeAndStackFoundations
  §3.8; Stacks, Lemma 39.6.3 (047I)).
- *Functoriality.* A homomorphism `G → H` of smooth commutative groups over `S` induces `ω_H → ω_G` and
  `Lie G → Lie H`, compatibly with identities and composites.
- *Affine charts.* For `S = Spec R` and `G = Spec H`, the module of sections of `ω_G` is the
  augmentation cotangent space `I/I²`, `I` the kernel of the counit. Its dual is the module of sections
  of `Lie G`, and its formation commutes with every base change `R → R′` when `I/I²` is finite
  projective (Tau Ceti `Derivation.cotangentDualBaseChangeEquiv`). For Néron models this is the
  affine-chart description of NeronModelsAndSemistableAbelianVarieties §1.11.
- *Dual numbers.* For `G` smooth, every ring `R` and every point `s : Spec R → S`, the `R`-module of
  sections of `s^*Lie G` over `Spec R` is the kernel of `G(s[ε]) → G(s)`, `s[ε]` the composite
  `Spec R[ε] → Spec R → S`. A tangent vector over `s` at the origin is an `R`-linear map from the
  sections of `s^*ω_G` to `R` (FunctorOfPoints §5.1, for `G ×_S Spec R` over `Spec R`). For `R` a
  field this is the Lie algebra of the fibre in DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1.
- For the Néron model `N` of an abelian variety over a connected Dedekind scheme, `ω_N` is the lattice
  of invariant differentials of NeronModelsAndSemistableAbelianVarieties §1.11, and `Lie N` is the
  `Lie 𝒜` of DivisorClassesOnSurfacesOverFiniteFields §4.5. For an abelian scheme, `Lie G = ω_G^∨` with
  its base change is AbelianSchemesAndArithmeticModuli §A1.3.

(c) *Euler characteristic and volumes.* Let `B` be a base and `G` a commutative group over `X`.

- For `G` smooth, `χ(G)` is the Euler characteristic
  `χ(X, Lie(G/X)) = Σᶠ_i (−1)^i dim_k Hⁱ(X, Lie G) ∈ ℤ` of NeronModelsAndSemistableAbelianVarieties
  §1.13, dimensions over the constant field `k`. As in the formal library, an infinite-dimensional `Hⁱ`
  contributes `0` and a sum of infinite support is `0`; over a base neither occurs (below).
- For a place `v` (`G` need not be smooth), the *local volume* is
  `vol_v(G) = #G(κ(v)) / #Lie_v(G) ∈ ℚ`. Here `G(κ(v))` is the group of points of `G` over the
  `κ(v)`-point of `X` at `v`, `Lie_v(G)` is the tangent space of `G` at the origin over that point (the
  kernel of `G(κ(v)[ε]) → G(κ(v))`), and `#` is Mathlib's `Nat.card`.
- For `G` smooth and a finite set `E` of places, the *volume* is
  `volume(G, E) = q^χ(G) · ∏_(v∈E) vol_v(G)`.

These are numbers of the group `G` given, not of its identity component.

- Since `X` is proper over `k` of dimension one, `Hⁱ(X, Lie G)` is finite-dimensional and vanishes for
  `i ≥ 2` (SchemeAndStackFoundations §§2.5 and 2.6). So
  `χ(G) = dim_k H⁰(X, Lie G) − dim_k H¹(X, Lie G)`, which is Tau Ceti's
  `AlgebraicGeometry.Scheme.Modules.eulerCharBelow` of `Lie G` over `k` truncated at degree `2`.
- `G(κ(v))` and `Lie_v(G)` are finite, so no junk value of `Nat.card` occurs for a group over a base.
  For `G` smooth of relative dimension `d` along the zero section at `v`, `#Lie_v(G) = q_v^d` by the
  dual-number clause of (b). Then `vol_v(G) = #G(κ(v))/q_v^d > 0`, the origin being a point.

Route of (a) and (b) (T1). Smooth morphisms are étale-locally affine spaces (SchemeAndStackFoundations
§0.8, `etale_coordinates`). The Kähler differentials of an étale algebra are the base change of those of
the base (Mathlib `KaehlerDifferential.tensorKaehlerEquivOfFormallyEtale`), so `Ω¹` is free on the
`dz_i`; over an affine base this is Tau Ceti's
`TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.FixedRank.relativeDifferentials`. Pull-back along `e`
preserves finite locally free sheaves, and the dual of one is one. The rank, invariance and base change
are NeronModelsAndSemistableAbelianVarieties §1.11 for Néron models and
NeronModelsAndSemistableAbelianVarieties §1.13, the Lie bundle of a smooth group scheme, in general. The
dual-number clause follows for every ring `R`: the sections of `s^*Lie G` are `Hom_R(s^*ω_G, R)`, the
formation of the dual of a finite locally free sheaf commuting with pull-back; and FunctorOfPoints §5.1,
by its comparison with the sheaf of differentials for `G_R = G ×_S Spec R` over `Spec R` at the origin
`e_R`, identifies the kernel of `G(s[ε]) → G(s)` with the `R`-linear maps to `R` from the sections of
`e_R^*Ω¹_(G_R/R) = s^*ω_G`, `Ω¹` commuting with base change (StableReduction §0.1).

Status: (a) and (b) are T1; (c) gives definitions with the computations above.

*Comparisons.* DivisorClassesOnSurfacesOverFiniteFields §10.4's volume data ask a Zariski sheaf whose
sections over each affine open `U` are the `U[ε]`-points of `M` reducing to zero, with
`#Hⁱ = q^(d_i)`, `d_i = 0` for `i > 1` and `χ = d₀ − d₁`. (c) defines `χ` from the dual of `ω_G`
instead. The dual-number clause of (b) identifies the kernel of `G(s[ε]) → G(s)` with
`Hom_R(s^*ω_G, R)`, the sections over `Spec R` of the pull-back of `Lie G`, for each ring `R` and each
`R`-point `s`. The naturality of these identifications in `R`, which makes the kernels a sheaf
isomorphic to `Lie G`, is outside this roadmap: the family's AbelianDualityAndLifting plans it, as its
Addition 8 at SchemeAndStackFoundations §3.8. The manuscript OAI26TCD (§1.2, p. 2) names
`χ(B, Lie A)`, the Euler characteristic of the Lie algebra bundle of the Néron model over `𝔽_q`, and
defines no Lie bundle beyond that name.

*Needs:* DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1;
DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1; StableReduction §0.1; SchemeAndStackFoundations
§§0.8, 2.5, 2.6 and 3.8; NeronModelsAndSemistableAbelianVarieties §§1.11 and 1.13; FunctorOfPoints
§5.1; for the comparisons,
DivisorClassesOnSurfacesOverFiniteFields §§4.5 and 10.4 and AbelianSchemesAndArithmeticModuli §A1.3;
Tau Ceti `AlgebraicGeometry.Scheme.relativeDifferentials`,
`TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.FixedRank.relativeDifferentials`,
`Derivation.cotangentDualBaseChangeEquiv`, `AlgebraicGeometry.Scheme.Modules.eulerCharBelow`,
`TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`; Mathlib
`KaehlerDifferential.tensorKaehlerEquivOfFormallyEtale`, `Nat.card`.

**Checks.**

- *`𝔾_m`.* For `G = 𝔾_(m,X)`, `ω_G` is free on `dt/t`, `Lie G = O_X`, and `χ(G) = 1 − g` for `X` of
  genus `g`, which is `1` on `ℙ¹`. Further `vol_v(G) = (q_v − 1)/q_v`.
- *Lie, not ω (the sign of `χ`).* On `X = ℙ¹_(𝔽_q)`, let `G` be the vector group whose points over
  `T → X` are the sections of the pull-back of `O(1)`. Its Lie bundle is `O(1)` and `ω_G = O(−1)`, so
  `χ(G) = χ(O(1)) = 2`, while `χ` of `ω_G` would be `χ(O(−1)) = 0`. Its fibres are `𝔾_a`, so
  `vol_v(G) = q_v/q_v = 1` and `volume(G, E) = q²` for every `E`. A definition through `ω_G` would give
  `1`.
- *A constant elliptic curve.* For `E₀ : y² = x³ − x` over `𝔽_3` and `G = E₀ × ℙ¹_(𝔽_3)`, `Lie G = O`,
  `χ(G) = 1`. At a place of degree one, `#E₀(𝔽_3) = 4` (the points `(0, 0)`, `(1, 0)`, `(2, 0)` and the
  origin), so `vol_v(G) = 4/3`. For `E` two places of degree one, `volume(G, E) = 3 · (4/3)² = 16/3`.
- *Non-smooth groups.* For `G = μ_(p,X)`, which is not smooth, `Lie_v(G) = κ(v)` (every `1 + bε` is a
  `p`-th root of unity) while `μ_p(κ(v)) = 1`, so `vol_v(G) = 1/q_v`. The rank of `ω_G` is `1`, not the
  relative dimension `0`, so the smoothness in (b) is needed.
- *Of `G`, not of its identity component.* For the constant group `G = (ℤ/2)_X`, `Lie G = 0`,
  `χ(G) = 0` and `vol_v(G) = 2`, while its identity component, the zero section, has `vol_v = 1`.
- *Degenerate.* For the trivial group `G = X`, `Lie G = 0`, `χ(G) = 0`, every `vol_v(G) = 1` and
  `volume(G, E) = 1`, including `E = ∅`.

### Examples

- `𝔾_m`, `𝔾_a` and the vector groups of line bundles on `ℙ¹_(𝔽_q)`; constant abelian varieties
  `E₀ × X`.
- For the Néron model `N` of an abelian variety `A` over `K`, `χ(N)` is the exponent `χ(B, Lie 𝒜)` of
  the Birch–Swinnerton-Dyer formula of DivisorClassesOnSurfacesOverFiniteFields §4.5.

### Dependencies

§3.4 uses DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 (bases) and
DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 (groups over a field and their Lie algebras),
StableReduction §0.1 (differentials over a non-affine base), SchemeAndStackFoundations §§0.8, 2.5, 2.6
and 3.8, NeronModelsAndSemistableAbelianVarieties §§1.11 and 1.13 (the Lie bundle of a smooth group
scheme), FunctorOfPoints §5.1 (dual numbers), and DivisorClassesOnSurfacesOverFiniteFields §§4.5 and
10.4 and AbelianSchemesAndArithmeticModuli §A1.3 for its comparisons only. It uses neither Layer 1 nor
Layer 2.

## Downstream consumers

- NeronModelsAndHeightsPartII builds Frobenius polynomials, local factors at every place, heights and
  regulators over bases on §1.1, §1.1(d), §2.2(a)–(b), §2.3(b) and §3.4(c), with
  NeronModelsAndSemistableAbelianVarieties §2.10.
- TransferToTheTorus uses the over-covers of §1.1(c), the tools of §1.1(d), the Néron models of §2.2 and
  the volumes of §3.4.
- CrystalsAndSyntomicWindows and its Parts VI and VII use the Laurent rings and the line of §1.1(a)–(b)
  and the Lie bundle of NeronModelsAndSemistableAbelianVarieties §1.13. Part VII states the charts of
  the line, the lifts through completions and the completed local rings at the two ends, identifying
  them with `L_p` through the end maps of §1.1(a).
- AbelianDualityOnTori and its Part II use §1.1(a)–(b).
- FunctionFieldLeadingTerms and its Parts II–IV use §1.1. Part II uses §§2.2(a)–(b), 2.3(c) and 3.4(c)
  and NeronModelsAndSemistableAbelianVarieties §1.13; the depth statements of its §§13 and 21 take
  §2.2(b), and its §§16–17 use the volume of §3.4(c). Part IV compares the volume of §3.4(c) with the
  volume data of DivisorClassesOnSurfacesOverFiniteFields §10.4 (its §12(h)).

## Provenance: the formal library and the manuscript

The formal library OAI26lib (repository openai/math, commit 25d68c0, folder lean/OAI; machine-written
and not refereed) states the sections of this roadmap for its own objects
(Conventions), with these files under lean/OAI/AlgebraicGeometry/FunctionFieldBSD:

- §1.1: LaurentSeries/Defs.lean (the rings G p and L p, the sign, the coefficientwise maps and the
  end maps ι, with the coefficient formula); GlobalFunctionFields/Line.lean (the base B, the torus
  map j, the ends endpt and ends, the window win); GlobalFunctionFields/Window.lean
  (BaseCover, OverCover); GlobalFunctionFields/Spec.lean (the class BaseTools, fields belyi and
  high); GlobalFunctionFields/Tools.lean (the map AS, the steps absolute and chart, the lemma
  misses, the instance by the second route of (d)(i)); GlobalFunctionFields/Finite.lean (finite_V_le,
  high_V).
- §2.2: NeronModels/Definition.lean (NeronMapping, NeronModel, componentNumber);
  NeronModels/Spec.lean (the class Neron); NeronModels/Existence.lean (its instance, given the classes
  DualTheory and Resolution.Available); the construction of Y in NeronModels/Construction
  (Reduction.lean for the clauses from Y, Initial.lean for step (i), TestExists.lean and Gauge.lean for
  step (ii), Encoding.lean, Cube.lean, Packet.lean and GlobalAdapt.lean for step (iii), RegDesc.lean and
  Extend.lean for step (iv), Weak.lean for the surjectivity in (4)); AbelianVarieties/DualSpec.lean
  (the class DualTheory, whose fields mul and cube the construction uses); NeronModels/Group.lean
  (extension of homomorphisms, isomorphism of Néron models, the group law); the cartesian arrows in
  lean/OAI/NumberTheory/Transcendence/MixedTate/AV/Cart.lean.
- §2.3: NeronModels/Identity.lean (secEval, IdentityModel, the class NeronIdentity);
  NeronModels/ConnectedComponents/Identity.lean (connected fibres off a finite set, the finite cokernel,
  the instance); NeronModels/ConnectedComponents/Core.lean (the open subgroup, factorisation, lifting);
  Heights/SecEval.lean (evaluation on the Néron model is bijective).
- §3.4: LieAlgebras/Bundle.lean (diffs, vb, invBundle, lieBundle); NeronModels/Volume.lean
  (lieEuler, localVolume, volume); CoherentSheaves/Euler.lean (euler); the tangent space at zero
  in lean/OAI/NumberTheory/Transcendence/MixedTate/AV/Lie.lean; the differentials by generators and
  relations and their comparison with Kähler differentials in
  lean/OAI/NumberTheory/Transcendence/Geo/Log (Diff.lean, DiffSh.lean, Kaehler.lean).
- The closed terms are BaseTools.functionBSD (no class argument), Neron.functionBSD (taking
  DualTheory.functionBSD and Resolution.Available.functionBSD) and NeronIdentity.functionBSD
  (taking Neron.functionBSD), in Assembly/BirchSwinnertonDyer.lean.

The manuscript OAI26TCD is used for comparisons only (§§2.2(d), 2.3 and 3.4).

## Scope and ownership

This roadmap owns:

- the Laurent rings, signs and end maps, the line over `𝔽_p` as a base with its torus window and ends,
  over-covers, covers étale over the torus inside every nonempty open set, and closed points of large
  degree on schemes of finite type over finite fields (§1.1);
- Néron models over a base in the shape of groups over a base, the count `c_v`, the four properties of
  §2.2(b), and the comparisons of §2.2(d);
- identity models and their existence (§2.3);
- the invariant differentials `ω_G` of a commutative group over a scheme, smooth or not; for a smooth
  one, the functoriality, affine charts and dual-number clause of its Lie bundle, which is the Lie
  bundle of NeronModelsAndSemistableAbelianVarieties §1.13, where its local freeness, rank and base
  change are stated, as is its Euler characteristic `χ(G)`; the volumes over a base (§3.4).

It leaves to named roadmaps:

- the Néron mapping property, marked models, extension of morphisms, uniqueness, the group law,
  abelian schemes as Néron models, existence over connected Dedekind schemes, étale base change, the
  lattice of invariant differentials, the open identity model and the component group:
  NeronModelsAndSemistableAbelianVarieties §§1.1–1.11, 2.1 and 2.2;
- base change of Néron models along regular maps of discrete valuation rings, the Lie bundle of a smooth
  group scheme with its rank, base change and Euler characteristic, and the finite index of the sections
  of the identity component over a connected Dedekind scheme: NeronModelsAndSemistableAbelianVarieties
  §§1.12, 1.13 and 2.10, stated there in that roadmap's generality;
- the H-projective and H-quasi-projective morphisms (Stacks, Definitions 29.44.1 (2) and 29.41.1 (2)),
  with their composites and their agreement with projectivity over a ring: StableReduction §2.9; the
  resolution statement (R₀)_k: ResolutionInPositiveCharacteristic §8.1; `Suggested.lean` restates them
  with the bodies ResolutionInPositiveCharacteristic gives them, as `IsHProjective`,
  `IsHQuasiProjective` and `ResolutionByProjectiveModifications`;
- the identity component over a base: GroupSchemesOverABase §0.2;
- étale coordinates, spreading out, regular ring maps, Grothendieck vanishing, quasi-coherent
  cohomology, invariant differentials and regularity against smoothness: SchemeAndStackFoundations
  §§0.8, 0.9, 0.21, 2.5, 2.6, 3.8 and 4.13; relative differentials over a non-affine base:
  StableReduction §0.1;
- extension of morphisms from a dense open subset of a curve and finitely many places of bounded
  degree: AlgebraicCurves §§12G and 5.6; Kedlaya's finite projections:
  PadicDifferentialEquationsAndRigidCohomology §RD.5.6; p-bases: DerivedDeRhamCohomology §0.23;
  tangent spaces by dual numbers: FunctorOfPoints §5.1;
- bases, places, completions, windows and covers: DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1;
  groups over a field and their Lie algebras: DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1; the
  Néron models, Tamagawa numbers, Lie Euler characteristic and volume data of the statement file and
  the resolution statements: DivisorClassesOnSurfacesOverFiniteFields §§4.5, 10.4 and 10.6, with
  ResolutionInPositiveCharacteristic §§8.1 and 9.2;
- multiplication by a nonzero integer on an abelian scheme and the theorem of the cube:
  AbelianSchemesAndArithmeticModuli §§A3.2 and A1.5.

This roadmap does not treat quasi-projectivity of Néron models over a general Dedekind base, base change
of Néron models along maps of discrete valuation rings of ramification index one that are not regular,
the charts of the line and its completed local rings at the ends, Frobenius polynomials, local factors,
heights and regulators, or the comparison of the volumes of §3.4 with the volume data of the statement
file. Clause (2) of §2.2(b), and with it the last sentence of §2.3(c), is stated given the resolution
statement (R₀)_k, which no statement here asserts; no statement here has the class of the dual as a
hypothesis.

## Exact supplier contracts

### From Mathlib

`LaurentPolynomial`, `LaurentPolynomial.invert`, `AddMonoidAlgebra.mapRingHom`, `LaurentSeries`,
`HahnSeries`, `HahnSeries.map`, `ZMod`, `Polynomial.toLaurent` (§1.1(a)–(b));
`FiniteField.nonempty_algHom_of_finrank_dvd`, `FiniteField.pow_card_pow`, `IsIntegrallyClosed`,
`JacobsonSpace` (§1.1(d)); `AlgebraicGeometry.IsOpenImmersion`, `AlgebraicGeometry.Etale`,
`AlgebraicGeometry.Smooth`, `AlgebraicGeometry.IsFinite`, `AlgebraicGeometry.Flat`,
`AlgebraicGeometry.QuasiCompact`, `CategoryTheory.IsPullback`, `CategoryTheory.GrpObj`,
`CategoryTheory.IsCommMonObj`, `CategoryTheory.IsMonHom` (the morphism classes and group objects);
`AlgebraicGeometry.isCommMonObj_of_isProper_of_geometricallyIntegral` (Conventions);
`IsDedekindDomain.flat_iff_torsion_eq_bot`, `KaehlerDifferential.exact_mapBaseChange_map` (§2.2(c));
`KaehlerDifferential.tensorKaehlerEquivOfFormallyEtale` (§3.4); `Nat.card` (§§2.2(a), 3.4(c)). The
statements of `Suggested.lean` also use `AlgebraicGeometry.SmoothOfRelativeDimension`,
`AlgebraicGeometry.GeometricallyConnected`, `AlgebraicGeometry.IsImmersion`,
`AlgebraicGeometry.IsClosedImmersion`, `AlgebraicGeometry.IsSeparated`, `AlgebraicGeometry.Proj` with
`MvPolynomial.homogeneousSubmodule`, `AlgebraicGeometry.Scheme.fromSpecStalk`,
`AlgebraicGeometry.Scheme.functionField`, `AlgebraicGeometry.Scheme.residueField`, `genericPoint`,
`CategoryTheory.Limits.pullback`, `CategoryTheory.Over.pullback` and `IsDiscreteValuationRing`. Each is
used as stated at the pin.

### From Tau Ceti

- `TauCeti.AlgebraicGeometry.projectiveLine`, `TauCeti.AlgebraicGeometry.projectiveLine.torusInclusion`
  (the open, schematically dominant torus chart `Spec R[t, t⁻¹] → ℙ¹_R` in the chart of index `1`),
  `TauCeti.AlgebraicGeometry.projectiveLine.polynomialChartι`,
  `TauCeti.AlgebraicGeometry.projectiveLine.infinity` (the point `[0 : 1]`) for §1.1(b).
- `AlgebraicGeometry.Scheme.Hom.finite_setOf_natCard_residueField_eq` (for a scheme of universe `0`,
  quasi-compact and locally of finite type over `Spec ℤ`, and `q ≠ 0`, finitely many points have a
  residue field of `q` elements) for the route of §1.1(d)(ii′) in universe `0`.
- `TauCeti.AlgebraicGeometry.Neron.NeronMappingProperty`, `TauCeti.AlgebraicGeometry.Neron.NeronModel`
  and its API `grpObj`, `existsUnique_grpObj_isMonHom`, `isCommMonObj`, `existsUnique_iso`, `extendHom`
  (between two Néron models), `homMulEquiv`, `restrict` and `baseChange` (smooth base change), with
  `TauCeti.AlgebraicGeometry.Neron.Model.extend` (extension from any smooth test object) and
  `TauCeti.AlgebraicGeometry.Neron.Model.hom_ext`, for §§2.2 and 2.3.
- `TauCeti.Excellence.RegularAlgebraMap` (flat with geometrically regular fibres),
  `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.FixedRank.relativeDifferentials` and
  `TauCeti.AlgebraicGeometry.relativeDifferentialsGenericStalkEquiv` (the generic stalk of `Ω_(X/k)` is
  `Ω_(K/k)`) for §2.2(c).
- `TauCeti.geometricallyConnected_of_section` for §2.3.
- `AlgebraicGeometry.Scheme.relativeDifferentials` (over an affine base),
  `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.FixedRank.relativeDifferentials`,
  `Derivation.cotangentDualBaseChangeEquiv`, `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology` and
  `AlgebraicGeometry.Scheme.Modules.eulerCharBelow` (the alternating sum truncated at a degree, with the
  junk value `0` for an infinite-dimensional group) for §3.4.
- `TauCeti.AlgebraicGeometry.AbelianVariety`, `TauCeti.AlgebraicGeometry.AbelianScheme` and
  `TauCeti.AlgebraicGeometry.IsProjective` as carriers (Conventions); in `Suggested.lean` also
  `AlgebraicGeometry.Scheme.IsProjectiveOver` (projectivity over a field, in the resolution
  statement).

### From TauCetiRoadmap.NeronModelsAndSemistableAbelianVarieties

- §§1.1–1.5: the Néron mapping property, marked Néron models, extension of generic morphisms,
  uniqueness and the group law with the extension of homomorphisms, for §§2.2 and 2.3.
- §1.8 (abelian schemes are Néron models), §1.9 (existence over connected Dedekind schemes, with an
  abelian scheme over a nonempty open subset) and §1.10 (étale base change, restriction to open
  subsets), for §2.2(b)(1) and (3). The abelian scheme over an open subset that §1.9 gives is used by
  that roadmap's §2.10, not by the route of §2.2(b)(3), which spreads out the closure of `A` in `ℙⁿ_X`
  to obtain an H-projective one.
- §1.11 (the invariant-differential lattice of the Néron model), for §3.4.
- §1.12 (base change along regular maps of discrete valuation rings): for a connected Dedekind scheme
  `S`, a closed point `s`, and a local regular ring map `O_(S,s) → R` to a discrete valuation ring with
  fraction field `F`, the base change of the Néron model of `A` to `Spec R` is the Néron model of
  `A ×_K F`, so every `F`-point extends uniquely to an `R`-point; used in the route of §2.2(b)(4) with
  `S = X`.
- §1.13 (the Lie bundle of a smooth group scheme): for a smooth group scheme `G` over any scheme `S`,
  `ω_G` and `Lie(G/S)` are finite locally free of rank the relative dimension along the unit section
  and commute with every base change, and for `S` proper over a field the cohomology of `Lie(G/S)` is
  finite-dimensional and vanishes above the dimension of `S`, so that its Euler characteristic
  `χ(S, Lie(G/S))` is an integer; used in §3.4(b)–(c).
- §2.1 (the open identity model `M⁰ ⊂ M` over a connected Dedekind scheme) and §2.2 (the component
  group of a group scheme of finite type over a field), for §§2.2(a) and 2.3.
- §2.10 (finite index of the sections of the identity component): over a connected Dedekind scheme the
  quotient `M(S)/M⁰(S)` embeds into `∏_t Φ_t(κ(t))` over the finitely many closed points `t` with
  disconnected fibre; used for the finite index in §2.3(c).

§§6.4a and 6.4b contain the component map `A(K) = M(S) → ⊕_v Φ_(A,v)(κ(v))` with kernel `M⁰(S)` over an
open subscheme of the spectrum of the integers of a number field, and §6.4d writes `Lie(M⁰)` for
connected Néron models; this roadmap uses neither.

### From TauCetiRoadmap.GroupSchemesOverABase

§0.2 (`exists_identityComponent`: for `G` smooth over any `S`, an open subgroup scheme `G⁰`, smooth and
quasi-compact over `S`, with connected fibres, unique and compatible with base change), for §2.3.

### From TauCetiRoadmap.SchemeAndStackFoundations

§0.8 (`flat_over_dedekind`, `generic_fibre_spreading`, `etale_coordinates` with Tau Ceti's
`AlgebraicGeometry.Smooth.exists_etale_affineSpace`, `rational_point_component`) for §§1.1, 2.2, 2.3 and
3.4; §0.9 (`finite_presentation_limits`, `spreading_out_models`) for §2.2(b)(3); §0.21 (regular ring
maps) for the regularity in the route of §2.2(b)(4); §2.5 (`noetherianSpace_vanishing`) and §2.6
(quasi-coherent cohomology, finiteness over a proper Noetherian base) for §3.4; §3.8
(`invariant_differentials`) for §3.4; §4.13 (regularity and smoothness over a perfect field) for the
formal library's route of §2.2(b)(4).

### From TauCetiRoadmap.StableReduction

§0.1 (the sheaf `Ω_(X/S)` of a morphism over a non-affine base, glued from the affine case, with its
base-change isomorphism), for §3.4; §2.9 (H-projective and H-quasi-projective morphisms, with (a) the
identification, in its route, of the projective bundle of a free module of rank `n + 1` with `ℙⁿ`, (b)
their composites, base changes and closed immersions and (c) H-projectivity over `Spec R` as
projectivity over `R`), for the Conventions and the routes of §1.1(d)(i) and §2.2(b)(2)–(3).

### From TauCetiRoadmap.AlgebraicCurves

§12G (i) (restriction to a dense open set is a bijection on morphisms from a regular curve to a proper
scheme) for the second route of §1.1(d)(i); §5.6 (finitely many places of each bounded degree over a
finite constant field), named in the route of §1.1(d)(ii).

### From TauCetiRoadmap.PadicDifferentialEquationsAndRigidCohomology

§RD.5.6 (Kedlaya: for a geometrically reduced projective scheme of pure dimension `n` over a field of
characteristic `p > 0` with an ample line bundle, a closed `D` of smaller dimension and a
zero-dimensional `S` in the smooth locus missing `D`, a finite morphism to `ℙⁿ`, étale off the
hyperplane at infinity `H`, with `f(D) ⊆ H` and `f(S) ∩ H = ∅`), for §1.1(d)(i), with `n = 1`.

### From TauCetiRoadmap.DerivedDeRhamCohomology

§0.23 (for a field `k` of characteristic `p`, `[k : k^p] = p^(dim_k Ω¹_(k/𝔽_p))` when this dimension is
finite), for the regularity in §2.2(c).

### From TauCetiRoadmap.FunctorOfPoints

§5.1 (tangent spaces by dual numbers; in the affine case the tangent vectors at a point are the
derivations into the point's ring), for §3.4(b).

### From TauCetiRoadmap.JacobianChallenge

§E.2 (abelian varieties are projective), for the comparison of abelian varieties in the Conventions and
the routes of §2.2(b)(2)–(3).

### From TauCetiRoadmap.AbelianSchemesAndArithmeticModuli

§A1.5 (the theorem of the cube for an abelian scheme over any base and a line bundle rigidified at
zero) and §A3.2 (for `n ≠ 0`, `[n]` is finite locally free of rank `|n|^(2g)` on an abelian scheme of
relative dimension `g` over any base, hence an isogeny), for the formal library's route of §2.2(b)(2);
§A1.3 (`Lie(A/S) = ω_A^∨` for an abelian scheme, with base change), named in §3.4(b).

### From TauCetiRoadmap.DivisorClassesOnSurfacesOverFiniteFields

§4.5 (`c_v`, `Lie 𝒜` and `χ(B, Lie 𝒜)` for the Néron model), §10.4 (the Néron models, `c_v(M)` and the
volume data of the statement file) and §10.6 (the resolution statements (R) and (R₀), named inputs
there), for §§2.2, 3.4 and the formal library's route of §2.2(b)(2).

### From TauCetiRoadmap.DivisorClassesOnSurfacesOverFiniteFieldsPartII

§1.1 (commutative group schemes over a field, good groups, abelian varieties, and the Lie algebra by
dual numbers), for the Conventions and §§2.2 and 3.4.

### From TauCetiRoadmap.DivisorClassesOnSurfacesOverFiniteFieldsPartIII

§1.1 (bases, places, completions, windows and covers: (a) bases are integral, Noetherian, Jacobson, of
dimension one, with finite closed sets missing the generic point; (c) windows, covers of bases, proper
surjective maps of base curves are covers, and finitely many points with values in a finite local ring),
for every section. Its Conventions give the commutative group schemes over a base used here.

### From TauCetiRoadmap.ResolutionInPositiveCharacteristic

§8.1 ((R₀)_k, derived from (R)_k) and §9.2 (c) (models over a curve, given (R₀)_k), for the formal
library's route of §2.2(b)(2) only.

## References

- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository
  openai/math, folder lean/OAI, commit 25d68c0, 2026; files under
  lean/OAI/AlgebraicGeometry/FunctionFieldBSD named in the provenance section above.
- [OAI26TCD] OpenAI, *The Tate conjecture for divisors in positive characteristic*, preprint, December 19,
  2026 edition, repository openai/math: §1.2 (data of Theorem 1.2, p. 2), §13.2.1 (p. 64), Definition 13.6
  and the proof of Lemma 13.7 (p. 65).
- [Stacks] The Stacks project authors, *The Stacks project*: Morphisms, Definitions 29.41.1 (01VW) and
  29.44.1 (01W8), Lemmas 29.35.12 (02G1) and 29.44.7 (01WE); Groupoids, Lemma 39.6.3 (047I).
- [BLR90] S. Bosch, W. Lütkebohmert, M. Raynaud, *Néron Models*, Ergebnisse der Mathematik und ihrer
  Grenzgebiete (3) 21, Springer, 1990: §1.2, Definition 1, p. 12 (the Néron mapping property).
