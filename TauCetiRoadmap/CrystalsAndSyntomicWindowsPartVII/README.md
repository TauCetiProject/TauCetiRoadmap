# Roadmap: crystals and syntomic windows, part VII: the ends of the punctured line, congruence cells of Néron models, disks with Frobenius, and deep tails at the two ends

**Summary.** The result this roadmap serves is the finiteness of the Tate–Shafarevich group `Ш` and
the rank and leading-coefficient formula of Birch and Swinnerton-Dyer for abelian varieties over global
function fields, which DivisorClassesOnSurfacesOverFiniteFields states given named inputs. One of those
inputs, that the formula follows as soon as one primary part of `Ш` is finite, has a formal proof whose
step at the characteristic compares a geometric Selmer complex modulo `pⁿ` with a square of finite
window groups (CrystalsAndSyntomicWindowsPartVI) under a hypothesis on the local conditions at the two
ends of the punctured line; this seventh part proves that hypothesis for the deep conditions of a family,
and FunctionFieldLeadingTermsPartIII and FunctionFieldLeadingTermsPartIV join the two.

The objects live over the projective line over `𝔽_p` and its torus `Spec 𝔽_p[T, T⁻¹]`. A *family* is
a projective abelian scheme `A` over the torus, in duality with a second one, whose generic fibre has a
Néron model `N` over `ℙ¹_(𝔽_p)` extending `A`; a *tangent basis* of `A` trivialises its tangent modules. At each
end `v ∈ {0, ∞}` the roadmap identifies the completed local ring with `𝔽_p[[X]]` in the chart coordinate, uses the
tangent basis to put a lattice structure (a *grid*) on the tangent module of `N` at the end, and cuts
out, inside the points of `N` over `𝔽_p[[u]]` and over `𝔽̄_p[[u]]`, subgroups of depth `j` that we call
*congruence cells*; their images in the points of `A` over the Laurent series fields are the *disks*,
and the two disks at the two ends form the *deep condition* `deep_b(j)`, a Selmer condition in the sense
of CrystalsAndSyntomicWindowsPartVI. The headline theorems are these.

- *Deep tails.* For every prime `p`, every family, every universal vector extension `U` of `A`, every
  model of `U` over the weak completion of `ℤ[T, T⁻¹]` and every package `c` of that model, there is a
  constant `C` such that for all `n > 0` and all `j ≥ C·n` the deep condition `deep_b(j)`, built from
  the tangent basis `b` that `c` carries, satisfies the tail hypothesis of the syntomic window
  comparison at level `n` and depth `j`. The same holds when the gap constants of the deep condition
  are any gaps of the geometric grids at the two ends, the constant then depending on that choice.
- *Cells and levels.* If `k` is a field, `G` a smooth commutative group over a separated scheme and a
  grid of `G` over `k[[u]]` has gap `γ`, then for `j > 3γ` the cell of depth `j` lies between the
  points trivial modulo `u^(j+γ)` and those trivial modulo `u^(j−γ)`, is complete for the filtration
  by depth, and `n` acts bijectively on it whenever `n` is invertible in `k`.
- *Lang on disks and levels.* If the geometric grid at an end has gap `γ`, then for `j > 3γ` and
  `d ≥ 1`, `x ↦ x − φ^d(x)` maps the geometric disk of depth `j` onto itself. And if `K` is a finite
  field with `q = p^e` elements, `k` an algebraically closed field containing `K`, `G` a smooth
  separated commutative group of finite type over `K[[u]]` and `d ≥ 1` a multiple of `e`, the same map,
  with `φ^d` acting on the coefficients of `k[[u]]`, sends the points of `G` over `k[[u]]` trivial
  modulo `u^j` onto themselves, for every `j ≥ 1`.

It sits on CrystalsAndSyntomicWindows for the rings of the punctured line, the Lang property and tangent
bases; on CrystalsAndSyntomicWindowsPartIV for packages of a model; on CrystalsAndSyntomicWindowsPartVI
for Selmer conditions, probes, the lift torsor modulo `pⁿ` and the tail hypothesis; on
NeronModelsAndHeights for the line over `𝔽_p`, its torus window, its ends and Néron models over it; and
it adds to NeronModelsAndSemistableAbelianVarieties the congruence filtration of a smooth group scheme
that need not be affine.

## How to read the build

Layer 1 below builds the ends of the line in chart coordinates, joint families of ring maps, the pair
ring `R[ω]/(ω² − wω)` with the matching relation, grids and congruence cells, and the deep condition of
a family (1.1), on the families over the torus window of the line that 1.10 defines. Layer 2 proves
the general facts: complete filtrations of abelian groups, congruence subgroups and smooth lifting, first-order realisation, the cells over `k[[u]]` with the sandwich between
levels (2.2); then fixed and returning points, disks with their residue vectors, Frobenius descent and
Lang's theorem on disks (2.3), and Lang's theorem and Frobenius descent on the congruence levels of a
smooth commutative group over `K[[u]]`, `K` a finite field (2.8). Layer 3 carries out the construction at an end: the sea
and fleet probes, tubes and lifts with prescribed first-order part (3.4), bands and estimates (3.5),
trays, launch and coherence (3.6), collar groups, their exactness and the tail sides of the deep
condition (3.7), and the tails for every admissible choice of gaps (3.9). No section of Layers 1–2
uses a section of Layer 3.

## Conventions

- **Rings and universes.** Rings are commutative with `1`. Schemes lie in one universe and rings in the
  matching type. The formal library OAI26lib works in universe `0` (rings in `Type`, schemes in
  `Scheme.{0}`), so its statements are the case of that universe; where a section says that the
  collection's Lean development proves a statement, the universe-`0` case is meant, and this roadmap says
  of it only that Lean accepts a proof there, by the repository's own account; nothing was built for it.
- **The prime and Frobenius.** `p` is a prime, `k̄` is Mathlib's `AlgebraicClosure (ZMod p)`, `a` its
  arithmetic Frobenius `x ↦ x^p`, and `φ = a⁻¹`, acting on `k̄` and coefficientwise on series over `k̄`,
  as in CrystalsAndSyntomicWindows §1.1(a). `W = W(k̄)` and `W_n = W/pⁿW`; `ℓ ⊂ k̄((T))` is the field of
  returning series of that section (the series returning under coefficientwise `a`, which are those with
  all coefficients in one finite subfield of `k̄`); as that section does, this roadmap calls the series of
  `ℓ` returning, not periodic, the word *periodic* being kept there for the `p`-adic notion of its
  §1.1(g). Witness of the direction of `φ`: for `p = 2` and `α ∈ 𝔽_8` with `α³ = α + 1`, `a(α) = α²` and
  `φ(α) = α⁴ = α² + α`, since `a(α² + α) = α⁴ + α² = α`. A *good test ring* is a ring weakly complete at
  `p` (AbelianDualityAndLiftingPartII §1.1(a)) in which `p` is a nonzerodivisor, the convention of
  CrystalsAndSyntomicWindowsPartIII and CrystalsAndSyntomicWindowsPartVI; the test rings of
  CrystalsAndSyntomicWindows §1.2 are the weakly complete rings in which `p` is a nonzerodivisor or zero.
- **Series at an end.** For a ring `R`, `O(R) = R[[u]]`, `K(R) = R((u))` (Mathlib's `PowerSeries` and
  `LaurentSeries`) and `invU : O(R) → K(R)` is the inclusion; `cut_w : R → R/(w)` is the quotient map.
- **Ends.** The ends are `0` and `∞`, with `sgn(0) = 1` and `sgn(∞) = −1`; `ι_v : R[T, T⁻¹] → R((T))`
  sends `T^i` to `T^(sgn(v)·i)` (NeronModelsAndHeights §1.1(a)). Witness:
  `ι_∞(T + T⁻²) = T⁻¹ + T²`.
- **Groups over a base.** A commutative group `G` over a scheme `S` is the notion of the Conventions
  and §1.1(a) of AbelianDualityAndLifting: a commutative group object of Mathlib's
  `CategoryTheory.Over S`, separated and of finite type over `S`; over a field these are the
  commutative group schemes of DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1. A *Cartesian
  arrow* `G′ → G` along `T → S` is a homomorphism over that map identifying `G′` with `G ×_S T`, as
  there. For an `R`-point `s` of `S`, `G(s)` is the abelian group of points of `G` over `s`, and a ring
  map `f : R → R′` induces the transport `G(f) : G(s) → G(s′)` for `s′` the point `s` composed with
  `Spec f`. `Tan_s G` is the tangent module of AbelianDualityAndLifting §1.1(g): the kernel of
  `G(R[ε]) → G(R)` over `s`, an `R`-module through `ε ↦ aε`, identified there with
  `Hom_R(s^*ω_G, R)` for `ω_G` the invariant differentials of `G`, with its semilinear maps along ring
  maps.
- **Letters.** The letter `γ` is a gap constant (the formal library writes `c`); in
  Layer 3, `c` is a package of a model, as in CrystalsAndSyntomicWindowsPartIV §3.4(e). The generator
  of the pair ring is `ω`, as in Mathlib's `QuadraticAlgebra`. Depth vectors are `h : I → ℕ`; trays are
  `τ`; a tube is `(w, w̄, λ)`. In Layers 1–2, `P` is a base path; in Layer 3, `P` is the display matrix
  of the package and `G_δ` its connection matrix, base paths appearing there only under their names
  `ar_v`, `geo_v` and `hall_v(I)`. `U(w)` is a congruence subgroup in Layer 2; in Layer 3, `U` is a
  universal vector extension and congruence subgroups appear only as levels.
- **The collection's words.** Pair ring, path, grid, gap, cell, disk, signal, sea, ocean, fleet, hall,
  knob, tick, tube, kiss, spring, ticket, picture, place, wing, tray, launch, collar, steady and bank are
  this roadmap's names, each defined in mathematical words at first use. Three homonyms of the family
  are kept apart. A *congruence cell* here is not the cell of the class of cells of
  FunctionFieldLeadingTerms. *Window* names the torus window of `ℙ¹` (a window of a base in the sense
  of DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1(c), the window of the line of
  NeronModelsAndHeights §1.1(b)), Part VI's window groups, and Part I's windows of integers; this
  roadmap uses the first only, and says "torus window". A *probe* is always one of CrystalsAndSyntomicWindowsPartVI
  §2.2(a) (rings with a Frobenius lift and a derivation over a reduction), never the affine cover of
  CrystalsAndSyntomicWindowsPartIII §1.1(a); and the *tail of order `j`* (a subgroup, CrystalsAndSyntomicWindows
  §1.1(k)) is distinct from the *tail hypothesis* `Tail` (a predicate, CrystalsAndSyntomicWindowsPartVI
  §3.7(a)).
- **Routes and statuses.** A route marked T1 is complete from Mathlib, the pinned Tau Ceti, the cited
  sections of other roadmaps (with NeronModelsAndSemistableAbelianVarieties §2.11, the section this
  roadmap adds to that roadmap), the cited parts and earlier sections. A route marked T2
  states the result exactly and outlines the formal library's route step by step with what each step
  takes; its side conditions (inequalities between depths, closed by the library's arithmetic tactics)
  are the library's. Every statement of 1.1–3.7 has a declaration with a closed term in the collection's
  Lean development at the locator named with it; 2.8, 3.9, NeronModelsAndSemistableAbelianVarieties
  §2.11 and the uniqueness clauses of 1.1(c) and 1.10 have no such declaration, and their statements
  and routes are this roadmap's own. 1.10 is the notion of a family that
  the collection's Lean development uses, written out here. No route passes through a
  class argument. The T1 routes prove the statements for the objects of the cited roadmaps; they reach
  the formal library's own groups, families and Néron models only through the identifications that
  DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 describes.
- **Numbering.** In the family's numbering of this part, `§N` is the section with minor id `N`, its
  clause letters kept: 1.1 is `§1`; 2.2 and 2.3 are `§§2, 3`; 3.4–3.7 are `§§4–7`. So `§1(h)` is 1.1(h),
  `§2(f)` is 2.2(f), `§3(e)` is 2.3(e) and `§7(e)` is 3.7(e). The sections 2.8 and 3.9 have no such
  counterpart.
- **Citations of other roadmaps.** The family's roadmaps CrystalsAndSyntomicWindows,
  CrystalsAndSyntomicWindowsPartIII, CrystalsAndSyntomicWindowsPartIV,
  CrystalsAndSyntomicWindowsPartVI, NeronModelsAndHeights, AbelianDualityAndLifting and
  AbelianDualityAndLiftingPartII are cited in the text by section and clause (`§2.3(g)` is clause (g)
  of section 2.3). In the lines of needs and in the Dependencies of each layer each of these roadmaps
  is named before every id it supplies, and the clauses used are named in the text of the section; the
  id carries its section sign (`NeronModelsAndHeights §2.2`). The one exception is
  AbelianDualityAndLiftingPartII on the lines of needs, which name it with the subjects used and refer
  to the Dependencies of their layer, where its ids are given in that form. The section that this
  roadmap adds to NeronModelsAndSemistableAbelianVarieties is cited as
  NeronModelsAndSemistableAbelianVarieties §2.11; the section on the Lie bundle of a smooth group scheme
  that NeronModelsAndHeights adds to Layer 1 of that roadmap, §1.13 there, is cited on the lines of
  needs by that layer and its title, and in the Dependencies of Layer 2 by its id.
- **Locators.** Paths in OAI26lib locators are relative to the folder
  `lean/OAI/AlgebraicGeometry/FunctionFieldBSD` of the repository at the commit the references give;
  declaration names follow the path, in parentheses.
- **Acceptance test.** `Suggested.lean` states Lang's theorem on congruence levels, 2.8(a), as
  `level_lang`, on Mathlib's carriers: a group over `Spec K[[u]]` is a commutative group object of
  `CategoryTheory.Over`, its points over a `K[[u]]`-algebra `R` are the morphisms from `Spec R`, with
  the transport `transport` along algebra maps and the congruence level `congruenceLevel` of an ideal.
  The other headlines speak of objects that neither Mathlib nor Tau Ceti has at the pins: the deep
  tails (3.7(e), 3.9) of Selmer conditions, the lift torsor `Q̄`, the tail hypothesis, packages of a
  model and models over the weak completion; Lang on disks (2.3(e)) of families over the torus window,
  tangent bases and grids. Cells and levels (2.2(f)) speak of the tangent module of a smooth group over
  a separated base scheme at an arbitrary ring-valued point, with its module structure and its
  semilinear transports along ring maps, and of the matching relation built on it. Tau Ceti has the
  tangent space of a functor on `R`-algebras at an `A`-point (`TauCeti.FunctorOfPoints.tangentSpace`),
  an `A`-module with semilinear base change along algebra maps
  (`TauCeti.FunctorOfPoints.tangentSpace.baseChangeSemilinearMap`) when the functor is infinitesimally
  linear (`TauCeti.FunctorOfPoints.IsInfinitesimallyLinear`); at the pin infinitesimal linearity is
  proved for corepresentable functors only (`TauCeti.FunctorOfPoints.isInfinitesimallyLinear_yoneda`),
  so the module structure is there for affine groups over a ring, not for the points of a group over a
  separated base scheme that need not be affine, such as the Néron models to which 2.2(f) is applied.
  These headlines are stated in this README only.

## Layer 1: The ends of the line and the deep condition

### 1.1 The ends of the line and the deep condition of a family

Throughout, `ℙ¹_R` is Tau Ceti's `TauCeti.AlgebraicGeometry.projectiveLine R`, its two charts are
`TauCeti.AlgebraicGeometry.projectiveLine.polynomialChartι R i`, `i ∈ {0, 1}`, and the torus inclusion is
`TauCeti.AlgebraicGeometry.projectiveLine.torusInclusion R`, the open immersion
`Spec R[T, T⁻¹] → ℙ¹_R` that lands in the chart of index `1` with coordinate `T`
(NeronModelsAndHeights §1.1(b)). The *chart of the end* `0` is the chart of index `1` and that of the end
`∞` the chart of index `0`; the end `v` is the point of its chart where the chart coordinate vanishes.

**(a) Charts.** For a ring `R` and an end `v`, let `toLaur_v : R[X] → R[T, T⁻¹]` be the `R`-algebra map
sending `X` to `T^(sgn v)`. Prove: `Spec(toLaur_v)` followed by the chart of the end `v` equals the torus
inclusion (for `v = 0` this is the definition of the torus inclusion, which uses Mathlib's
`Polynomial.toLaurent`; for `v = ∞` it says that the coordinate of the chart of index `0` restricts to
`T⁻¹` on the torus); `Spec(toLaur_v)` is an open immersion; the square formed by the two charts and the
two maps `Spec(toLaur_v)` is a pullback square over `ℙ¹_R`, so the torus is the intersection of the two
charts; for a ring map `f : R → S` the torus over `S` is the pullback of the torus over `R` along the
map `ℙ¹_S → ℙ¹_R` induced by `f`; and `ι_v ∘ toLaur_v` is the composite `R[X] → R[[X]] → R((X))` of
the two inclusions, the Laurent variable being renamed `X`. Route T1: the chart identities are
computations on the generators `X` and `T` (for `v = ∞`, `T^(−1)` is the inverse of the coordinate
`T`); open immersions with the same image form a pullback square (the two charts meet exactly in the
torus); base change is the pullback of open immersions. The open immersion and the scheme-theoretic
density of the torus inclusion are Tau Ceti instances of `TauCeti.AlgebraicGeometry.projectiveLine.torusInclusion`.
(OAI26lib, GlobalFunctionFields/Chart.lean: toLaur, toLaur_X, toLaur_C, chart_j, chart_pullback,
map_toLaur, map_pullback, iota_toLaur.)

**Checks.**
- At the end `∞`: `toLaur_∞(X) = T⁻¹` and `ι_∞(T⁻¹) = T^((−1)·(−1)) = T`, so `ι_∞ ∘ toLaur_∞` sends `X`
  to `X ∈ R[[X]]`. With `ι_0` in its place and `R` nonzero, `ι_0(T⁻¹) = T⁻¹` has coefficient `1 ≠ 0` in
  degree `−1`, so it is not in the image of `R[[X]]`: the end map must match the chart. (Over the zero
  ring every element is `0`, and this negative control says nothing.)

**(b) Completions.** Let `𝔞 ⊂ R` and `𝔟 ⊂ S` be ideals, `S` be `𝔟`-adically complete (Mathlib's
`IsAdicComplete`, Hausdorff and precomplete), and `f : R → S` a ring map with `f(𝔞)S ⊂ 𝔟`. Prove: there
is a ring map `g` from the `𝔞`-adic completion of `R` (Mathlib's `AdicCompletion`) to `S` whose
restriction along `R → AdicCompletion 𝔞 R` is `f`. Hence, for a place `v` of a base (in the sense of
DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1) and a local ring `S` complete for its maximal
ideal, every local homomorphism `O_v → S` extends to the completion `Ô_v` (existence only). Prove
further: if `R` is a complete discrete valuation ring, `k` a field and `f : R → k[[X]]` a ring map that
sends the maximal ideal into `(X)`, takes the value `X` at some element of `R`, and is onto after the
constant coefficient `k[[X]] → k`, then `f` is bijective.

Route T1. The maps `AdicCompletion 𝔞 R → R/𝔞ⁿ → S/𝔟ⁿ`, the first the evaluation
`AdicCompletion.evalₐ 𝔞 n` and the second induced by `f` (which sends `𝔞ⁿ` into `𝔟ⁿ`), are compatible
in `n`, and Mathlib's `IsAdicComplete.liftRingHom` glues them to `g`; `g` restricts to `f` because each
evaluation composed with `R → AdicCompletion 𝔞 R` is the quotient map `R → R/𝔞ⁿ`, so `g ∘ (R → AdicCompletion 𝔞 R)`
and `f` agree modulo every `𝔟ⁿ`, and `S` is `𝔟`-adically Hausdorff. For the place, apply this with `𝔞` and `𝔟` the maximal ideals (a local homomorphism sends the
one into the other). For the criterion, take `a` with `f(a) = X`. Then `a` lies in the maximal ideal
`𝔪`, for otherwise `a` is a unit and so is `X`. The kernel of `f` is a prime of the discrete valuation
ring `R`, so it is `0` or `𝔪`; it is not `𝔪`, since `a ∈ 𝔪` and `f(a) ≠ 0`. So `f` is injective.
`f(𝔪)` generates `(X)`, `k[[X]]` is Hausdorff for `(X)`, and `f` is onto modulo `(X)`, so `f` is onto by
Mathlib's `surjective_of_mk_map_comp_surjective`. (OAI26lib, GlobalFunctionFields/Lift.lean:
exists_completion_factor, Base.V.lift_completion; GlobalFunctionFields/LineLocal.lean:
dvr_powerSeries_bijective.)

**Checks.**
- The hypothesis that `X` is a value is needed: `f : k[[t]] → k[[X]]`, `t ↦ X²`, is local and onto on
  constant coefficients, but its image consists of the series in `X²`, so it is not onto.
- For `𝔞 = 0` the completion is `R` itself and `g = f`.

**(c) The ends.** Let `Line_p` be the base `ℙ¹_(𝔽_p)` of NeronModelsAndHeights §1.1(b), whose ends `0`
and `∞` are places of degree one. For an end `v`, the *series point* `seriesPt_v ∈ ℙ¹(𝔽_p[[X]])` is the
point of the chart of the end `v` whose coordinate is `X`; its closed point is the end `v`. Prove: there
is a ring isomorphism `e_v : Ô_v → 𝔽_p[[X]]` from the completed local ring at `v` that carries the
completed local point (the composite `Spec Ô_v → Spec O_v → ℙ¹_(𝔽_p)`) to `seriesPt_v`; it is unique;
it induces an isomorphism of the completed local field `K_v = Frac(Ô_v)` with `𝔽_p((T))` (Laurent
variable renamed `T`); and under that isomorphism the composite `𝔽_p[T, T⁻¹] → 𝔽_p(T) → K_v` is `ι_v`.

Route T1. The series point is supported at `v`, so it is a local homomorphism `O_v → 𝔽_p[[X]]`
(Mathlib's `AlgebraicGeometry.SpecToEquivOfLocalRing`), which extends to `Ô_v` by (b); `Ô_v` is a
complete discrete valuation ring (DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1(b)), the chart
coordinate takes the value `X`, and the residue field at `v` is `𝔽_p`, so (b)'s criterion makes the
extension bijective. Uniqueness: two such isomorphisms agree on the image of `O_v`, carry `𝔪^n Ô_v` into
`(Xⁿ)`, and every element of `Ô_v` is congruent modulo `𝔪^n Ô_v` to an element of `O_v`; `𝔽_p[[X]]` is
Hausdorff. Fraction fields give the local field (Mathlib's `IsFractionRing`), and (a) gives its
restriction to `𝔽_p[T, T⁻¹]`. Comparisons, used by no route here: Mathlib's
`LaurentSeries.ratfuncAdicComplRingEquiv` identifies the completion of `K(X)` for the `X`-adic valuation
with `K((X))`, and AlgebraicCurves §5.7 constructs the completion of a function field at every place;
this clause is the form at the two ends of `ℙ¹` in the chart coordinate, which the deep condition reads.
(OAI26lib, GlobalFunctionFields/LineLocal.lean: seriesPt, seriesPt_chart, series_support,
completion_exists, completeEquiv, completeEquiv_pt, localEquiv, localEquiv_cincl, localEquiv_generic.)

**Checks.**
- At `v = ∞` the chart coordinate is `T⁻¹`, a uniformiser of `O_∞`, and `e_∞(T⁻¹) = X`; so `T` goes to
  `X⁻¹`, which is `ι_∞(T)` once `X` is renamed `T`. The coordinate `T` itself is not regular at `∞`, so a
  chart at `∞` with coordinate `T` would give no map `O_∞ → 𝔽_p[[X]]`.

**(d) Joint families of ring maps.** A family of ring maps `f_i : R → B_i` (`i ∈ I`) is *joint* if
`a = b` whenever `f_i(a) = f_i(b)` for all `i`. Prove: (i) if `π : X → S` is separated, two `R`-points of
`X` with the same image in `S` and the same images over every `B_i` are equal; (ii) if every `B_i` is
local and points `x_i ∈ X(B_i)` have one common closed point `a` (the image of the closed point of
`Spec B_i`) and, for every function `z` in the local ring `O_(X,a)`, some `r ∈ R` has `f_i(r) = x_i(z)`
for all `i` (the value of `z` at `x_i`), there is `y ∈ X(R)` with image `x_i` over every `B_i`; (iii) the
same for the points of a commutative group `G` over a separated `S` that lie over a given `R`-point `s`,
with the `x_i` lying over the images of `s`. Route T1: a joint family makes `∐_i Spec B_i → Spec R`
schematically dominant (the induced map on global sections is injective), which gives (i) for the
separated `π`; for (ii) the assignment `z ↦ r` is a ring map `O_(X,a) → R`, well defined and
multiplicative because the family is joint, and it defines `y` (Mathlib's
`AlgebraicGeometry.SpecToEquivOfLocalRing` and `AlgebraicGeometry.Scheme.fromSpecStalk`); (iii) follows,
the glued point lying over `s` by (i) for `S`. (OAI26lib, SelmerFiltrations/Point.lean: Joint,
Joint.of_one, Joint.pt, Joint.abs, Joint.agp, agp_injective, Joint.glue, Joint.glue_agp.)

Comparison. The case of two surjections with `ker f ∩ ker g = 0` is CrystalsAndSyntomicWindowsPartIII
§2.2(a), and the pinching square behind it is NeronModelsAndSemistableAbelianVarietiesPartII §1.1; the
general form here is the one 2.2(d) needs for the family `(cut_(wⁿ))_n` and 3.4(f) for the coordinate
maps of `O(k̄^I)`.

**Checks.**
- A single injective ring map is a joint family, and so are the projections `R^I → R`.
- The pair `(start, stop)` of (e) is joint exactly when `w` is a nonzerodivisor: over `R = ℤ/4` with
  `w = 2`, the element `2ω` has `start(2ω) = 0` and `stop(2ω) = 2·2 = 0`.

**(e) The pair ring and matching.** For `w ∈ R`, the *pair ring* `Pair(w)` is Mathlib's
`QuadraticAlgebra R 0 w`, the free `R`-module on `1, ω` with `ω² = wω`; for `w` a nonzerodivisor it is
isomorphic to the fibre product `R ×_(R/w) R`. Its ring maps onto `R` are `start(x + yω) = x` and
`stop(x + yω) = x + wy`; a ring map `f : R → R′` with `f(w) = w′` induces `Pair(w) → Pair(w′)`
coefficientwise; and for `g : R → R′` with `g(w) = 0`, `tangent_g : Pair(w) → R′[ε]` (Mathlib's
`DualNumber`) is `x + yω ↦ g(x) + g(y)ε`. For an `R`-point `s` of `S`, the *path* `interval(s, w)` is `s`
transported to `Pair(w)` along `R → Pair(w)`; its transports along `start` and `stop` are `s`, and its
transport along `tangent_g` is the point `s′` over `R′[ε]` obtained from `s′ = s ∘ Spec g`. Let `G` be a
commutative group over `S`, `x ∈ G(s)` and `t ∈ Tan_s G`. A point `y ∈ G(interval(s, w))` *has ends*
`(0, x)` if `G(start)(y) = 0` and `G(stop)(y) = x`; it *has direction* `t` if for every `g : R → R′` with
`g(w) = 0`, `G(tangent_g)(y)` is the image of `t` in `Tan_(s′) G`. Then `x` *matches* `t` *at* `w`
(written `Matches w x t`) if some `y` has ends `(0, x)` and direction `t`: `x` is joined to `0` by a path
whose direction modulo every quotient killing `w` is `t` (informally, `x` is the exponential of `w·t`
modulo `w²`). Prove: `Matches w 0 0`; matching is closed under sums and negatives (of both `x` and `t`);
and it is carried along every ring map `f` with `f(w) = w′`, to the transports of `x` and `t`. Route T1:
the paths of the sum and the transport are the sum and the transport of the paths. (OAI26lib,
SelmerFiltrations/Pair.lean: Pair, Pair.start, Pair.stop, Pair.tangent, Pair.map, interval,
interval_start, interval_stop, interval_tangent, interval_map, Ends, Direction, Matches, Matches.zero,
Matches.sub, Matches.map.)

Comparison. Matching is the path form of the first-order parts of CrystalsAndSyntomicWindowsPartIII
§2.2(e), and for `w² = 0` its points are that section's tiny points.

**Checks.**
- For the additive group `𝔾_a` over `Spec R` (points `R`, tangent module `R` through `bε`), a path is
  `y = α + βω` with `α = 0`, `wβ = x`, and direction `t` means `g(β) = g(t)` for every `g` killing `w`,
  that is `β ≡ t` modulo `w`; so `Matches w x t` holds exactly when `x − wt ∈ w²R`.
- For `𝔾_m`, the same computation with `y = 1 + βω` gives `x ≡ 1 + wt` modulo `w²`: the exponential is
  multiplicative there.
- `w = 0`: `Pair(0)` is `R[ε]`, `start = stop`, so `Matches 0 x t` forces `x = 0` and then holds for
  every `t`; for `w` a unit, `Pair(w) ≅ R × R` through `(start, stop)` and every `x` matches every `t`
  (no ring map kills a unit except into the zero ring).

**(f) Grids and congruence cells.** Let `G` be a commutative group over `S`, `I` a set and `k` a ring. A
*grid* of `G` with index set `I` over `k` is an `O(k)`-point `s` of `S` with a `K(k)`-linear isomorphism
`e : Tan_(s_K) G → K(k)^I`, where `s_K` is `s` transported along `invU`; its coordinate map is
`coord = e ∘ (Tan_s G → Tan_(s_K) G)`. For `j ∈ ℕ`, `t ∈ Tan_s G` and `a ∈ O(k)^I`, `t` is *at depth `j`
with vector `a`* if `coord(t)_i = u^j a_i` for all `i`. The grid has *gap* `γ` if every `a ∈ O(k)^I` is
the vector at depth `γ` of some `t`, and for every `t` the vector `u^γ·t` is at depth `0` with some
vector. A point `x ∈ G(s)` *hits* `(γ, j)` *with vector* `a` if some `t` is at depth `γ` with vector `a`
and `x` matches `t` at `u^(j−γ)` (natural-number subtraction). The *congruence cell* of depth `j` is
`cell_γ(j) = {x : x hits (γ, j) with some vector}`. Prove: hitting is closed under sums and negatives
(of points and vectors) and `0` hits with vector `0`, so `cell_γ(j)` is a subgroup of `G(s)`. Route T1,
by (e). (OAI26lib, SelmerFiltrations/Cell.lean: Grid, Grid.coord, Grid.At, Grid.Gap, Grid.Hits,
Grid.cell, Grid.mem_cell.)

**Checks.**
- For `G = 𝔾_a` over `Spec k`, `k` a nonzero ring, `I` a point and `e = u⁻¹·id`: `t` is at depth `j`
  with vector `a` exactly when `t = u^(j+1)a`; the grid has gap `1` and not gap `0` (`t = 1` gives `u⁰·t`
  with coordinate `u⁻¹`, whose coefficient `1 ≠ 0` in degree `−1` keeps it out of `O(k)`); and
  `cell_1(j) = u^(j+1)k[[u]] + u^(2j−2)k[[u]]`, which is `u^(j+1)k[[u]]` for `j ≥ 3` and `u²k[[u]]` for
  `j = 2`. Over the zero ring every module here is `0` and every gap, `0` included, holds.

**(g) Ends of a family.** A *base path* at an end over a ring `R` is an `O(R)`-point `s` of `ℙ¹_(𝔽_p)`
with a ring map `r : 𝔽_p[T, T⁻¹] → K(R)` such that the torus point given by `r` equals `s` transported
along `invU`; a *map* of base paths `(s, r) → (s′, r′)` along `g : R → R′` is the condition that `s′` is
`s` transported along `O(g)` and `r′ = K(g) ∘ r`. The *arithmetic path* `ar_v` over `𝔽_p` is
`(seriesPt_v, ι_v)` (a base path by (a)); for a ring `R` of characteristic `p`, `path_v(R)` is `ar_v`
transported along the ring map `𝔽_p → R` coefficientwise; the *geometric path* is `geo_v = path_v(k̄)`;
and Frobenius `φ` maps `geo_v` to itself. Let `f` be a family over the torus window of `ℙ¹_(𝔽_p)`
(1.10: a dual pair of projective abelian schemes `A`, `D` over the torus, commutative groups `A_η`,
`D_η` over `𝔽_p(T)`, Néron models `N` and `M` over `ℙ¹_(𝔽_p)` with commutative groups `G_N`, `G_M`, and
Cartesian arrows of `A` to `G_N` and of `D` to `G_M` over the torus inclusion), and `b` a tangent basis
of `A` indexed by `I` (CrystalsAndSyntomicWindows §2.3(g): `R`-linear isomorphisms `Tan_s A ≅ R^I` for
all points `s` of the torus over rings `R`, natural in `R`). For a base path `P = (s, r)` over `R`:
`grid(P)` is the grid of `G_N` at `s` whose `e` is the coordinate isomorphism of `b` at `r` transported
through the Cartesian arrow of `A` to `G_N`; `along_P : G_N(s) → A(r)` is transport along `invU`
followed by the inverse of that arrow; `BothGaps_v(γ)` says that `grid(ar_v)` and `grid(geo_v)` both have
gap `γ`; the *slack* `slack_v` is a natural number chosen once, by Hilbert's choice, such that
`BothGaps_v(slack_v)` holds whenever some number has that property (2.3(c) shows that one does when `I`
is finite); the *disk* is `disk_P(γ, j) = along_P(cell_γ(j))`; and `expand_v : A(ℓ) → A(k̄((T)))`,
over the end `v`, is transport along the inclusion of the returning series `ℓ` into all series. Prove:
the tangent module of `G_N` at `s` is a finite projective `O(R)`-module whose base change along `invU`
is the tangent module at `s` transported along `invU` (the lattice of invariant differentials of the
Néron model is finite projective, NeronModelsAndSemistableAbelianVarieties §1.11, and tangent modules are
the duals of its pull-backs, AbelianDualityAndLifting §1.1(g)), so `grid(P)` identifies a finite
projective lattice with a lattice in `K(R)^I`; `grid` and `along` are natural for maps of base paths
(coordinates are carried along `K(g)`, hits along
`O(g)`, and `along_(P′) ∘ G_N(O(g)) = A(K(g)) ∘ along_P`), so disks are carried along maps of base paths;
`expand_v` intertwines base change from `𝔽_p((T))` and Frobenius on `ℓ` with base change and Frobenius
on `k̄((T))`. Route T1, from the naturality of the Cartesian arrow and of the tangent basis.
(OAI26lib, SelmerFiltrations/Defs.lean: ProbeEnd, ProbeEnd.Maps, ar, path, geo, maps_geo, maps_path,
geo_φ, Family.grid, Family.along, Family.along_map, Family.coord_tanMap, Family.hits_map,
Family.BothGaps, Family.slack, Family.disk, Family.disk_map, Family.expandDisk, expandDisk_base,
expandDisk_frob; for the finite projective tangent module and its base change, LieAlgebras/BC.lean:
vb_lieBundle, isBC_tanMap, and its two instances giving the tangent modules of a smooth group, at every
point, the structure of a finite and of a projective module.)

**(h) The deep condition.** For `j ∈ ℕ`, `deep_b(j)` is the Selmer condition of `A`
(CrystalsAndSyntomicWindowsPartVI §1.1(g)) whose arithmetic subgroup at the end `v` is
`disk_(ar_v)(slack_v, j) ⊂ A(𝔽_p((T)))` and whose geometric subgroup is
`expand_v⁻¹(disk_(geo_v)(slack_v, j)) ⊂ A(ℓ)`, at both ends. Prove that this is a Selmer condition: base
change sends the arithmetic subgroup into the geometric one and `φ` preserves the geometric one,
because disks are carried along the maps of base paths `ar_v → geo_v` and `φ : geo_v → geo_v` and
`expand_v` intertwines both (g). The condition depends on the choice of `slack_v`, made once in (g);
3.9 states the tails for every admissible choice. Route T1. (OAI26lib, SelmerFiltrations/Defs.lean:
Family.deep.)

**Checks.**
- For the zero family (`A = 0`), every grid has every gap, every cell and disk is `0`, and `deep_b(j)` is
  the zero condition at both ends.

Status of 1.1: T1 throughout.

*Needs:* 1.10; Mathlib `IsAdicComplete.liftRingHom`, `AdicCompletion`, `AdicCompletion.evalₐ`,
`IsAdicComplete`, `surjective_of_mk_map_comp_surjective`, `QuadraticAlgebra`, `DualNumber`, `PowerSeries`,
`LaurentSeries`, `LaurentPolynomial`, `Polynomial.toLaurent`, `IsFractionRing`,
`AlgebraicGeometry.SpecToEquivOfLocalRing`, `AlgebraicGeometry.Scheme.fromSpecStalk`,
`AlgebraicGeometry.IsSeparated`; Tau Ceti `TauCeti.AlgebraicGeometry.projectiveLine`,
`TauCeti.AlgebraicGeometry.projectiveLine.polynomialChartι`,
`TauCeti.AlgebraicGeometry.projectiveLine.torusInclusion`;
DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1; NeronModelsAndSemistableAbelianVarieties §1.11;
NeronModelsAndHeights §1.1; AbelianDualityAndLifting §1.1; CrystalsAndSyntomicWindows §1.1;
CrystalsAndSyntomicWindows §2.3; CrystalsAndSyntomicWindowsPartVI §1.1.

### 1.10 Families over a window

Let `B` be a base in the sense of DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1(a), with function
field `K` and generic point `η : Spec K → B`, and let `w = (U, j)` be a window of `B` (§1.1(c) there: an
open immersion `j : U → B` through which `η` factors, by `η_w : Spec K → U`). A *family over `w`*
consists of:
- a dual pair `(A, D, P)` over `U` in the sense of AbelianDualityAndLifting §1.1(b) whose abelian
  schemes are projective: abelian schemes `A` and `D` over `U`, each projective over `U` in the sense of
  the Conventions of AbelianDualityAndLifting (by its §1.1(a), clause (a3), these are its good projective
  commutative groups over `U`, the abelian schemes of the formal library), and a biadditive class
  `P ∈ Pic(A ×_U D)` such that at every field-valued point of `U` the fibres of `A` and `D` are abelian
  varieties in duality by the pulled-back class;
- commutative groups `A_η` and `D_η` over `Spec K`;
- Néron models `N` of `A_η` and `M` of `D_η` over `B` in the sense of NeronModelsAndHeights §2.2(a),
  with commutative groups `G_N` and `G_M` over `B` and Cartesian arrows of `A_η` to `G_N` and of `D_η` to
  `G_M` along `η`;
- Cartesian arrows `a_U : A → G_N` and `d_U : D → G_M` along `j`.

The family over the torus window of `Line_p` (its window `Spec 𝔽_p[T, T⁻¹]` with the torus inclusion,
NeronModelsAndHeights §1.1(b)) is the case used in 1.1(g). Prove: there is exactly one Cartesian arrow
`a_η : A_η → A` along `η_w` whose composite with `a_U` is the arrow of `N`, and likewise exactly one
`d_η : D_η → D` for `M`; and with `P_η` the pull-back of `P` along `A_η ×_K D_η → A ×_U D`, the groups
`A_η` and `D_η` are abelian varieties over `K` in duality by `P_η`, in particular smooth. Route T1. The
arrow of `N` lies over `η = j ∘ η_w`; as `a_U` identifies `A` with `G_N ×_B U`, a morphism from `A_η` to
`A` over `η_w` is the same as a morphism from `A_η` to `G_N` over `η`, which gives existence and
uniqueness (the factor is a homomorphism by the same uniqueness, applied to the two composites out of
`A_η ×_K A_η`), and the composite of Cartesian squares is Cartesian
(`A_η ≅ G_N ×_B Spec K ≅ A ×_U Spec K`); duality is the defining condition of the dual pair at the field
point `η_w`. (OAI26lib, DualAbelianFamily.lean: Family, aη, dη, aη_comp, dη_comp, Pη, isDual.)

**Checks.**
- The zero family: `A = D = U` with `P = 0` is a dual pair (AbelianDualityAndLifting §1.1(b): its
  fibres are `Spec` of a field, dual to itself with the trivial class) of projective abelian schemes (with
  one variable `Proj ℤ[x₀] = Spec ℤ`, and the identity of `U` is a closed immersion into
  `U × Spec ℤ = U`), `A_η = D_η = Spec K`, and `N = M = B` are Néron models of them, with `a_U = d_U = j`. Then `a_η = d_η = η_w : Spec K → U`, a
  morphism into `U`, not an endomorphism of `Spec K`; the map it induces from `A_η` to the generic fibre
  `A ×_U Spec K = Spec K` is the identity of the trivial group over `K`, and `a_U ∘ a_η = j ∘ η_w = η`
  is the arrow of `N`.
- The Cartesian condition on `a_U` is needed for `a_η` to exist: with `a_U` only a homomorphism, take
  `a_U = 0` with `A_η` nonzero; every composite `A_η → A → G_N` is then the zero homomorphism, while the
  arrow of `N` identifies `A_η` with the generic fibre of `G_N` and is not zero.

Status of 1.10: T1. The notion belongs with the families over windows of TransferToTheTorus; it is
stated here because 1.1(g), 1.1(h) and 3.7(e) are built on it. Projectivity of `A` and `D` is the
formal library's hypothesis: its families ask that the two abelian schemes be abelian varieties over `U`
in its sense (OAI26lib, DualAbelianFamily.lean: the field dual of Family; AbelianVarieties/Bi.lean: the
fields left and right of DualPair), which are the good projective commutative groups
(AbelianDualityAndLifting, its Conventions and §1.1(a), clause (a3)). So the closed terms that the
Conventions name for 1.1(g), 1.1(h) and 3.4–3.7 are for these families; the existence, uniqueness and
duality proved above do not use projectivity.

*Needs:* DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1; AbelianDualityAndLifting §1.1;
NeronModelsAndHeights §1.1; NeronModelsAndHeights §2.2; Mathlib `CategoryTheory.Over`,
`CategoryTheory.IsPullback`.

### Examples

- `𝔾_a` and `𝔾_m` over `Spec R`: `Matches w x t` reads `x ≡ wt` and `x ≡ 1 + wt` modulo `w²`.
- The grid `e = u⁻¹` of `𝔾_a` over `k[[u]]`: gap `1`, cells `u^(j+1)k[[u]]` for `j ≥ 3`.
- The end `∞` of `ℙ¹_(𝔽_p)`: chart coordinate `T⁻¹`, `e_∞(T⁻¹) = X`, and the end map `ι_∞`.

### Dependencies

1.1 uses Mathlib and Tau Ceti as named; 1.10 (families over the torus window, for (g));
NeronModelsAndHeights §1.1 (its clauses (a) and (b): the Laurent rings, the end maps and the line with
its ends and torus); DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 (places and the complete
discrete valuation rings `Ô_v`); AbelianDualityAndLifting §1.1 (its clauses (a) and (g): commutative
groups over a base, their points and tangent modules); CrystalsAndSyntomicWindows §1.1 (its clause (a):
the returning series `ℓ`); CrystalsAndSyntomicWindows §2.3 (its clause (g): tangent bases);
CrystalsAndSyntomicWindowsPartVI §1.1 (its clause (g): Selmer conditions, for (h));
NeronModelsAndSemistableAbelianVarieties §1.11 (the tangent module of the Néron model `G_N` is finite
projective, being dual to the lattice of invariant differentials). 1.10 uses
DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 (bases and windows); AbelianDualityAndLifting §1.1
(its clauses (a) and (b): projective abelian schemes, by clause (a3), and dual pairs);
NeronModelsAndHeights §1.1 (its clause (b): the torus window of the line); NeronModelsAndHeights §2.2
(its clause (a): Néron models over a base).

## Layer 2: Complete filtrations, congruence cells, disks and Frobenius

### 2.2 Complete filtrations and congruence cells

**(a) Complete filtrations.** For an abelian group `X`, subgroups `F(n)` (`n ∈ ℕ`) and `i ∈ ℕ`, `F` is
*complete from `i`* if `F(n+1) ≤ F(n)` for `n ≥ i`; `x = 0` whenever `x ∈ F(n)` for all `n ≥ i`; and every
sequence with `x(n+1) − x(n) ∈ F(n)` for `n ≥ i` has some `a ∈ X` with `a − x(n) ∈ F(n)` for all `n ≥ i`.
This is Tau Ceti's `TauCeti.IsCompleteFiltration` for the shifted filtration `n ↦ F(n + i)`, subgroups
read as `ℤ`-submodules (Mathlib's `AddSubgroup.toIntSubmodule`, the same sets) and additive maps as
`ℤ`-linear maps (`AddMonoidHom.toIntLinearMap`, the same functions). Prove the following; the second
clause of (cofinal) and (onto) are Tau Ceti's, read through this dictionary:
- (cofinal) if `F` is complete from `i` and `F′` is decreasing from `j`, each `F(n)` (`n ≥ i`) containing
  some `F′(m)` with `m ≥ j` and each `F′(n)` (`n ≥ j`) containing some `F(m)` with `m ≥ i`, then `F′` is
  complete from `j`; and complete from `i` implies complete from every `j ≥ i`
  (`TauCeti.IsCompleteFiltration.comp_add_right` with `d = j − i`);
- (onto) let `F`, `G` be complete from `i` on `X`, `Y`, `f : X → Y` additive with `f(F(n)) ⊂ G(n)` for
  `n ≥ i`, and `B ⊂ Y` a subgroup containing `f(X)`, and suppose that for `n ≥ i` every
  `y ∈ B ∩ G(n)` has some `x ∈ F(n)` with `y − f(x) ∈ G(n+1)`; then every `y ∈ B ∩ G(i)` is `f(x)` for
  some `x ∈ F(i)`; with `B = Y` this is the graded-onto criterion. This is
  `TauCeti.IsCompleteFiltration.surjOn`, which asks of the target filtration only that it be separated,
  applied to `n ↦ F(n + i)` and `n ↦ B ∩ G(n + i)`: as `f(X) ⊂ B`, both `f(F(n + i))` and each residual
  `y − f(x)` lie in `B`, and `B ∩ G` is separated because `G` is;
- (map) the image of a complete filtration under an injective additive map is complete from the same
  index;
- (extension) if `f : X → Y` is injective and additive, `g : Y → Z` additive, `G` decreasing from `i` on
  `Y`, `F` and `H` complete from `i` on `X` and `Z`, `G(n) ∩ ker g = f(F(n))` and `g(G(n)) = H(n)` for
  `n ≥ i`, then `G` is complete from `i`.

Route T1. (cofinal): choose `m(n)` strictly increasing with `F′(m(n)) ≤ F(n)`; the subsequence
`x(m(n))` is compatible for `F` and has a limit `a`; for `n ≥ j` take `l` with `F(l) ≤ F′(n)` and `N ≥ l`
with `m(N) ≥ n`, so `a − x(n) = (a − x(m(N))) + (x(m(N)) − x(n)) ∈ F′(n)`; the tail clause is
`TauCeti.IsCompleteFiltration.comp_add_right`. (onto): `TauCeti.IsCompleteFiltration.surjOn` through the
dictionary above (successive approximation, the corrections summed by completeness of `F` and the limit
identified by separatedness). (map): subtract `x(i)` and transport along the injective `f`.
(extension): `f(F)` is complete from `i` by (map); take the limit `a` of `g(y_n)` in `H`, choose
`b_n ∈ G(n)` with `g(b_n) = a − g(y_n)`, and put `c_n = b_n + y_n`, whose successive differences lie in
`G(n) ∩ ker g = f(F(n))`. The terms `c_n` need not lie in `f(X)`, but `c_n − c_i` does (a sum of those
differences); take the limit `c′` of `c_n − c_i` in `f(F)` and put `c = c′ + c_i`; then
`c − y_n = (c − c_n) + b_n ∈ f(F(n)) + G(n) ⊆ G(n)`. Separatedness: if `y ∈ G(n)` for all `n ≥ i`, then
`g(y) ∈ H(n)` for all `n`, so `g(y) = 0`, and `y = f(x)` with `x ∈ F(n)` for all `n`, so `x = 0`.
(OAI26lib, SelmerFiltrations/Complete.lean: Complete, cofinal, mono, solve, onto_subgroup, onto, map,
extension.)

**Checks.**
- The filtration `3ⁿℤ` of `ℤ` is separated but not complete: the partial sums of `Σ 3^k` would need a
  limit `a` with `2a + 1 ∈ 3ⁿℤ` for every `n`. On `ℤ_3` it is complete, the limit being `−1/2`.
- The hypothesis on graded pieces in (onto) is not automatic: for multiplication by `3` on `ℤ_3` with
  `F(n) = G(n) = 3ⁿℤ_3` and `B = ℤ_3`, the induced map `F(n)/F(n+1) → G(n)/G(n+1)` is `0`
  (`3ⁿ − 3x ∉ 3^(n+1)ℤ_3` for every `x ∈ F(n)`), and the conclusion fails too: `1 ∈ G(0)` is not `3x`
  for any `x ∈ ℤ_3`.
- (extension) needs `f` additive. Take `X = ℝ[[t]]` with `F(n) = tⁿX`, `Y = ℝ[t]` with `G(n) = tⁿY`,
  `Z = 0` and `g = 0`, and let `f` be a bijection with `f(0) = 0` carrying the series of order exactly `n`
  onto the polynomials of order exactly `n`, for each `n` (both sets have the cardinality of the
  continuum). Then `f(F(n)) = G(n) = G(n) ∩ ker g` and `g(G(n)) = 0`, but `G` is not complete: a limit of
  the partial sums `Σ_(r<n) tʳ` would be a polynomial with every coefficient `1`.

**(b) Congruence subgroups.** For `G` over `S`, an `R`-point `s` and `w ∈ R`, the *congruence subgroup*
`U(w) ⊂ G(s)` at `wR` is the kernel of the transport `G(cut_w)`. Prove: a point with ends `(0, x)` at `w`
has `x ∈ U(w)`, so `Matches w x t` implies `x ∈ U(w)`; `U(w) ≤ U(a)` when `a` divides `w`; if
`Matches (w·a) x t` then `Matches w x (a·t)`; `Matches w x t` depends on `t` only through its image in
`Tan` modulo `w` (the tangent module at the point transported along `cut_w`). If `R` is local and `w`
a nonunit, `Pair(w)` is local. Let `R` be a local domain, `w ≠ 0`, and `a` a nonunit dividing `w`: if
`Matches w x t`, then `x ∈ U(w·a)` if and only if the image of `t` in `Tan` modulo `a` is `0`. If moreover
`S` is separated and `w` is a nonzero nonunit, every `x ∈ U(w)` is the stop of a path `y` with ends
`(0, x)`. For `S = Spec K` affine, `U(w)` is the congruence subgroup of CrystalsAndSyntomicWindowsPartIII
§2.2(c) (the points trivial modulo `w`).

Route T1. `cut_w ∘ start = cut_w ∘ stop` on `Pair(w)`; `cut_a` factors through `cut_w` when `a` divides
`w`; `Pair(w·a) → Pair(w)`, `x + yω ↦ x + a·y·ω`, commutes with `start` and `stop` and multiplies
tangents by `a`; directions are tested after maps killing `w`, which factor through `cut_w`. For local
rings, two points are equal after a local homomorphism exactly when their closed points agree and the
values of every function agree after the map; at a path with start `0`, `stop(y) ≡ 0` modulo `w·a` if and
only if the coefficient of `ω` vanishes modulo `a`, which is `tangent_(cut_a)(y) = 0`, `w` being a
nonzerodivisor; the path is glued by 1.1(d) from the joint pair `(start, stop)`. The comparison with
Part III is the definition of its congruence subgroup. (OAI26lib, SelmerFiltrations/Matches.lean: ideal,
cut, U, mem_U, zero_of_mem_U, U_mono, Ends.mem, Matches.mem, Matches.change, Pair.scale, Matches.scale;
SelmerFiltrations/Finer.lean: Pair.isLocalRing, map_eq_iff, map_zero_iff, Matches.finer, mem_U_iff,
exists_interval.)

**Checks.**
- For `𝔾_a`, `U(w) = wR`; for a local domain `R`, `x ≡ wt` modulo `w²` lies in `waR` exactly when
  `t ∈ aR` (cancel `w`).
- The domain hypothesis is needed: over the local ring `R = k[s, t]_(s,t)/(st)`, with `w = a = s`, the
  point `x = 0` of `𝔾_a` matches `t` at `s` (`0 − s·t = 0`), lies in `U(s²)`, and `t` is not `0` modulo
  `s`.

**(c) Smooth lifting.** Let `R` be local, `p : R → D` onto with `R` complete for `ker p`, `X → S` smooth,
`s ∈ S(R)` and `x ∈ X(D)` over the transport of `s`. Then `x` lifts to some `y ∈ X(R)` over `s`; for `G`
smooth over `S`, `G(s) → G(s over D)` is onto. (`D` is nonzero: completeness of `R` for the unit ideal
would force `R = 0`.) Route T1: the point factors through an affine open neighbourhood of the image of
the closed point (Mathlib's `AlgebraicGeometry.SpecToEquivOfLocalRing`), on which the morphism is a
smooth, hence formally smooth, algebra map, and Mathlib's
`Algebra.FormallySmooth.exists_mkₐ_comp_eq_of_isAdicComplete` lifts it. (OAI26lib,
SelmerFiltrations/Hensel.lean: smooth_lift, agp_lift.)

**Checks.**
- Completeness is needed: for `p` odd, `R = 𝔽_p[t]_(t)`, `D = R/(t) = 𝔽_p` and the étale `R`-scheme
  `x² = 1 + t`, the point `x = 1` over `D` does not lift, `1 + t` not being a square in `𝔽_p(t)`.

**(d) First-order realisation and completeness.** Let `G` be smooth over `S`, `R` local noetherian and
`w`-adically complete for a nonunit `w`. Every `t ∈ Tan_s G` has some `x ∈ G(s)` with `Matches w x t`. If
`S` is separated, `R` a local domain, `w` a nonzero nonunit and `Tan_s G → Tan` modulo `w` is onto, every
`x ∈ U(w)` matches some `t`. If `R` is local and `w`-adically complete for a nonunit `w` and `S` is
separated (no smoothness), the subgroups `U(wⁿ)` form a filtration of `G(s)` complete from `1`.

Route T1. `Pair(w)` is complete for the kernel of `tangent_(cut_w)`, which is `w·Pair(w)` (a finite
module over a noetherian complete ring is complete: Mathlib's
`AdicCompletion.ofTensorProductEquivOfFiniteNoetherian`); lift the point of the thickening given by `t`
to `Pair(w)` by (c) and subtract the constant path through its start. For the second clause, take the path
of (b) and lift its tangent. Completeness: the multiples of `wⁿ` form a filtration of `R` complete from
`0` (Tau Ceti's `TauCeti.isCompleteFiltration_pow_smul_top`, for `I = (w)` and the module `R`), and a
compatible family of points modulo `wⁿ` glues by 1.1(d) over the joint family `(cut_(wⁿ))_n`
(joint because `R` is `w`-adically Hausdorff). The completeness clause is also the case
`G ×_S Spec R` of clause (ii) of NeronModelsAndSemistableAbelianVarieties §2.11, the section this roadmap
adds to that roadmap, which assumes only `R` local and `w`-adically complete and the group separated. (OAI26lib, SelmerFiltrations/Realize.lean: Pair.ker_tangent, red_tangent, realize,
exists_matches; SelmerFiltrations/Cauchy.lean: multiples, complete_multiples, complete_U.)

**(e) A base-change lemma.** For a surjection `σ : R → S` with kernel `𝔞` and a base change `M → N` along
`σ` (a `σ`-semilinear map inducing `S ⊗_R M ≅ N`), `x ∈ M` dies in `N` if and only if `x ∈ 𝔞M`; for a
closed immersion `i : Y → X` and a base change of sheaves of modules along it, the transposed map on the
stalk at `x ∈ X` is onto with kernel `J_x·M_x`, `J` the ideal of `Y`. Route T1: `N ≅ S ⊗_R M ≅ M/𝔞M`. For
`G` smooth over `S`, `Tan_s G` is finite projective and `Tan_s G → Tan_(s′) G` is a base change along
every ring map `R → R′`: `Tan_s G` is, naturally in `R`, the module of sections over `Spec R` of the
pull-back of `Lie(G)` along `s` (AbelianDualityAndLifting §1.1(g), which identifies `Tan_s G` with
`Hom_R(s^*ω_G, R)`), and `Lie(G)` is finite locally free with formation compatible with base change
(the section on the Lie bundle of a smooth group scheme that NeronModelsAndHeights adds to Layer 1 of
NeronModelsAndSemistableAbelianVarieties). For `cut_w` this gives that `Tan_s G → Tan` modulo `w` is onto and that `t` dies modulo `w` if and
only if `t = w·t′`. (OAI26lib, CoherentSheaves/CutPush.lean: IsBC.eq_zero_iff_of_surjective,
IsBC.surjective_transpose_closed, IsBC.ker_transpose_closed; LieAlgebras/BC.lean: vb_lieBundle,
isBC_tanMap, and its two instances on the tangent modules of a smooth group, for the finite projective
`Tan_s G` and its base change; SelmerFiltrations/Grid.lean: tan_cut_surj, tan_cut_eq_zero.)

**(f) Grids over `k[[u]]`.** Let `k` be a field, `G` smooth over a separated `S`, and `g` a grid of `G`
with index set `I` over `k`, at the point `s`.
- (Absorb) If `t ∈ R`, `S′` is the localisation `R[1/t]`, `f : M → P` a base change along `R → S′`, `N`
  a finitely presented `R`-module and `h : N → P` an `R`-linear map, then for all large `n`, every
  `tⁿ·h(x)` is `f(y)` for some `y`. Hence, for `I` finite, `g` has gap `γ` for all large `γ`.
- (Lattices) `L_j = {t : t is at depth j with some vector}` is an `O(k)`-submodule of `Tan_s G`,
  decreasing in `j`; the vector of `t` at depth `j` is unique, and so is `t` given its vector. With gap
  `γ`: `uⁿ·t ∈ L_j` whenever `n ≥ j + γ`; for `j ≥ γ`, `t ∈ L_(n+j)` if and only if `t = uⁿ·t′` with
  `t′ ∈ L_j`.
- (Levels) `level(n) = U(uⁿ) ⊂ G(s)` is complete from `1` by (d) (`O(k)` is complete for every `(uⁿ)`,
  `n > 0`); for `l > 0` every point of `level(l)` matches some `t` at `u^l` and every `t` is matched at
  `u^l` by some point; if `x` matches `t` at `u^l` and `n ≤ l`, then `x ∈ level(l+n)` if and only if
  `t = uⁿ·t′` for some `t′`; and for `l > 0` and an integer `n` with `(n : k) = 0`,
  `n·level(l) ≤ level(2l)`.
- (Cells) `cell_γ(j) ≤ level(j−γ)`; `cell_γ(j+1) ≤ cell_γ(j)` for `γ ≤ j`; with gap `γ` and `γ < j`
  every `a ∈ O(k)^I` is the vector of a point hitting `(γ, j)`. With gap `γ` and `3γ < j`: a point `x`
  matching `t` at `u^(j−γ)` lies in `cell_γ(j)` if and only if `t ∈ L_γ`; `level(j+γ) ≤ cell_γ(j)` (the
  sandwich); `cell_γ` is complete from `j`; with `residue(a) ∈ k^I` the constant coefficients of
  `a ∈ O(k)^I`, a point `x` hitting `(γ, j)` with vector `a` lies in `cell_γ(j+1)` if and only if
  `residue(a) = 0`; and for an integer `n` with `(n : k) ≠ 0`, `x ↦ n·x` is a bijection of `cell_γ(j)` onto
  itself.

Route T1. Absorb: Mathlib's `Module.FinitePresentation.exists_lift_of_isLocalizedModule` for the
localisation at the powers of `u` (Mathlib's `IsLocalization.Away`), applied with `f` the map
`Tan_s G → Tan_(s_K) G`, `N = O(k)^I`, `h = e⁻¹` on `O(k)^I`, and with `f` the map `O(k)^I → K(k)^I`,
`N = Tan_s G`, `h = coord`; the tangent module of the smooth `G` is finitely presented with
`Tan_(s_K) G` its base change (e). The lattice statements are arithmetic of powers of `u` in `O(k)^I`,
`coord` being injective (`invU` is injective, and tangent maps are injective along injective ring
maps). Levels: (b), (d), (e) at `w = uⁿ`. Cells: if `x` matches `t` and `t′` at `u^(j−γ)`, then `0` matches
`t − t′` there and lies in `level(2(j−γ))`, so `t − t′ = u^(j−γ)·t″` by the criterion for levels, and
`u^(j−γ)·t″ ∈ L_γ` because `j − γ ≥ 2γ`. The sandwich: a point of `level(j+γ)`, with
`j + γ = (j − γ) + 2γ`, matches some `t` at `u^(j+γ)`, hence `u^(2γ)·t` at `u^(j−γ)` (the scaling rule of
(b)), and `u^(2γ)·t ∈ L_γ`. Completeness: (a) (cofinal) between cells and levels, using
`level(n+j+γ) ≤ cell_γ(n+j)` and `cell_γ(n) ≤ level(n−γ)`. Next step: a vector with residue `0` is `u·a′`,
and `x` minus a point hitting `(γ, j+1)` with vector `a′` lies in `level(j+γ+1) ≤ cell_γ(j+1)`, using
`j + 1 + γ ≤ 2(j − γ)`, that is `3γ + 1 ≤ j`; conversely a point of `cell_γ(j+1)` hits `(γ, j)` with a
vector `u·a″` (scaling), and then `0` hits `(γ, j)` with `a − u·a″` through a tangent vector that `0`
matches at `u^(j−γ)`, which lies in `u^(j−γ)·Tan_s G ⊂ L_(γ+1)` (as `γ + 1 + γ ≤ j − γ`), so `a − u·a″`, and
hence `a`, has residue `0`. Bijectivity: injective by separatedness and the next step
(`n·residue = 0` forces `residue = 0`), onto by (a) (onto), correcting with a point hitting the vector
`n⁻¹·a`. (OAI26lib, SelmerFiltrations/Absorb.lean: absorb, extend, bc_extend;
SelmerFiltrations/Grid.lean: tan_injective, u_adic, u_pow_adic, invU_inj, coord_inj, at_iff,
eventually_gap, At.smul, At.unique, At.raise, at_add_iff, At.lower, At.unique_vec, lattice, mem_lattice,
lattice_dec, Gap.lattice_mem, Gap.lattice_cancel, At.cancel, smul_mem_lattice;
SelmerFiltrations/Depth.lean: level, level_dec, level_complete, level_exists, level_realize,
Matches.level_add, Matches.nsmul, level_double, cell_le_level, Hits.lower, cell_dec, Gap.exists_hit,
Gap.mem_iff, Gap.level_le_cell, Gap.complete, residue, Gap.residue_zero, Gap.next, Hits.nsmul,
Gap.cell_bij.)

Comparison. For `G` over `R` itself, (c), (d) and the levels of (f) are, in the form of the formal
library (first-order points through the pair ring, `R` a local domain where stated), the clauses of the
congruence filtration of a smooth group scheme, NeronModelsAndSemistableAbelianVarieties §2.11, which this
roadmap adds to that roadmap; for an elliptic curve over a complete discrete valuation ring
the first level is the kernel of reduction of NeronModelsAndSemistableAbelianVarieties §2.6. The cells
are cut out through a lattice in the tangent module at the generic point and are compared with the
levels only by the sandwich; nothing here identifies them with levels.

**Checks.**
- The grid `e = u⁻¹` of `𝔾_a` over `k[[u]]` (1.1(f)) has `level(n) = uⁿk[[u]]`, and `cell_1(j) =
  level(j+1)` for `j ≥ 4`: the sandwich `level(j+1) ≤ cell_1(j) ≤ level(j−1)` is attained at its lower end.
- `n·level(l) ≤ level(2l)` for `(n : k) = 0`: for `𝔾_m` over `k[[u]]` of characteristic `p` and
  `x = 1 + u^l y`, `x^p = 1 + u^(pl) y^p ∈ level(pl) ⊂ level(2l)`.
- For `(n : k) ≠ 0` the bijectivity on cells is sharp in the other direction: for `(n : k) = 0` and
  `𝔾_a`, `n·x = 0`, so `x ↦ n·x` is not injective on any nonzero cell.

Status of 2.2: T1 throughout.

*Needs:* 1.1; Tau Ceti `TauCeti.IsCompleteFiltration`, `TauCeti.IsCompleteFiltration.comp_add_right`,
`TauCeti.IsCompleteFiltration.surjOn`, `TauCeti.isCompleteFiltration_pow_smul_top`; Mathlib
`AddSubgroup.toIntSubmodule`, `AddMonoidHom.toIntLinearMap`,
`Algebra.FormallySmooth.exists_mkₐ_comp_eq_of_isAdicComplete`,
`AdicCompletion.ofTensorProductEquivOfFiniteNoetherian`,
`Module.FinitePresentation.exists_lift_of_isLocalizedModule`, `IsLocalization.Away`,
`AlgebraicGeometry.SpecToEquivOfLocalRing`, `AlgebraicGeometry.Smooth`;
NeronModelsAndSemistableAbelianVarieties §2.11; NeronModelsAndSemistableAbelianVarieties Layer 1 (its
section on the Lie bundle of a smooth group scheme); CrystalsAndSyntomicWindowsPartIII §2.2;
AbelianDualityAndLifting §1.1.

### 2.3 Disks and Frobenius

**(a) Fixed points.** `x ∈ k̄` is fixed by `φ` if and only if `x ∈ 𝔽_p`; a returning series `x ∈ ℓ` is fixed
by coefficientwise `φ` if and only if all its coefficients lie in `𝔽_p`. Route T1: `φ(x) = x` if and only
if `x^p = x`, the polynomial `X^p − X` has at most `p` roots in the field `k̄`, and the `p` elements of
`𝔽_p` are roots (Mathlib's `ZMod.pow_card`). (OAI26lib, SelmerComplexes/Fixed.lean: fixed_φk, fixed_φL.)

**Checks.**
- `p = 2`, `α ∈ 𝔽_4 ∖ 𝔽_2`: `φ(α) = α² = α + 1 ≠ α`.

**(b) Returning points.** A point *returns* under a self-map if some positive iterate fixes it (it lies
in Mathlib's `Function.periodicPts`, as in CrystalsAndSyntomicWindows §1.1(a)). Prove: finitely many
returning points have a common positive period (Mathlib's `Function.IsPeriodicPt.mul_const`). Let `G` be
smooth over `S`, `R` local and `φ` a local endomorphism of `R` fixing the `R`-point `s`: then `x ∈ G(s)`
returns under `G(φ)` if and only if every function value of `x` (on the local ring at the image of its
closed point) returns under `φ`. A series over `k̄` returns under coefficientwise `φ` if and only if all
its coefficients lie in one finite subfield of `k̄`, that is, if and only if it lies in `ℓ`: this is the
description of `ℓ` in CrystalsAndSyntomicWindows §1.1(a), since a series returns under `φ = a⁻¹` exactly
when it returns under `a`. Hence, with `φ_v` the transport along Frobenius on `A(k̄((T)))`
at the end `v`, `x` returns under `φ_v` if and only if `x = expand_v(y)` for some `y`, and `expand_v` is
injective. Route T1: the local ring of `G` at the image of the closed point is essentially of finite type
over that of `S`, so finitely many functions determine `x`; synchronise their periods; injectivity of
`expand_v` by 1.1(d) for the single injective map `ℓ → k̄((T))`. (OAI26lib,
SelmerFiltrations/Periodic.lean: syncReturns, Returns.flip, returns_pt, returns_full, φdisk,
expandDisk_inj, returns_disk.)

**Checks.**
- A series `Σ c_i T^i` with `c_i` generating `𝔽_(p^(2^i))` does not return: its coefficients lie in no
  finite field, so no iterate of `φ` fixes them all.

**(c) Disks.** Let `P` be a base path over a field `R`, and `γ`, `j` with `3γ < j` and `grid(P)` of gap
`γ`. Prove: `along_P` is injective; `disk_P(γ, ·)` is complete from `j`. A point `x` *has signal*
`z ∈ R^I` at `(γ, j)` if `x = along_P(y)` for some `y` hitting `(γ, j)` with a vector of residue `z`.
Prove: every `z ∈ R^I` is a signal; `x ∈ disk_P(γ, j)` if and only if it has a signal; signals subtract,
and are carried along maps of base paths; `x ∈ disk_P(γ, j+1)` if and only if its signal is `0`, so the
signal is unique. For `(n : R) ≠ 0`, `x ↦ n·x` is a bijection of `disk_P(γ, j)` onto itself. For `I`
finite, `BothGaps_v(slack_v)` holds. Route T1: 2.2(f) carried by the injective `along_P` and 2.2(a)
(map); the slack exists by 2.2(f) (Absorb) and is fixed by its choice; `ℙ¹_(𝔽_p)` is separated.
(OAI26lib, SelmerFiltrations/Disk.lean: depth_sep, along_inj, slack_spec, Signal, signal_iff,
disk_complete, between_disk, disk_bij, signal_surj, Signal.mem, Signal.sub, Signal.map, Signal.next,
Signal.unique.)

**(d) Frobenius descent.** If `BothGaps_v(γ)`, `3γ < j`, `y ∈ disk_(geo_v)(γ, j)` and `φ_v(y) = y`, then
`y` is the base change of some `x ∈ disk_(ar_v)(γ, j)`. Route T1: 2.2(a) (onto) with `B` the
`φ_v`-fixed subgroup; the signal `z` of a fixed point satisfies `φ(z) = z` by uniqueness, so
`z ∈ 𝔽_p^I` by (a); a point of the arithmetic disk with signal `z` corrects `y` to the next depth.
(OAI26lib, SelmerFiltrations/Disk.lean: fixed_geo_map, disk_fixed.)

**(e) Lang on disks.** If `grid(geo_v)` has gap `γ`, `3γ < j` and `d ≥ 1`, then for every
`y ∈ disk_(geo_v)(γ, j)` there is `x ∈ disk_(geo_v)(γ, j)` with `x − φ_v^d(x) = y`. Route T1: 2.2(a)
(onto) for `1 − φ_v^d`; on signals `1 − φ_v^d` acts coordinatewise as `z ↦ z − φ^d(z)`, which is onto
`k̄` by the Lang property of CrystalsAndSyntomicWindows §1.1(f)(ii); correct depth by depth.
(OAI26lib, SelmerFiltrations/Disk.lean: Signal.φiter, disk_lang.)

*Lang's theorem.* (e) is a form of Lang's theorem, which the manuscript OAI26TCD cites as its reference
[45, Theorem 1] (S. Lang, 1956). ReductiveGroupsPartII §RG2.3.7
states it for a smooth connected group over `𝔽_q` and for directed inverse limits of smooth
geometrically connected affine groups; the disk, a subgroup of the points of a Néron model over
`k̄[[u]]`, is not presented as such a limit, so (e) is proved here from 2.2(a) and the Lang property of
`k̄`. The band form 3.5(a), with quotients `W_n(k̄)^I`, is the same argument, and the bands are also a
case of the inverse-limit statement of §RG2.3.7. The manuscript OAI26TCD applies Lang's theorem to
connected groups over a finite field in its §13.2.2 (proof of Lemma 13.7, p. 67) and has no disk form.

**Checks.**
- (e) is false for the arithmetic path when `A` has positive relative dimension, so that the index set
  `I` of `b` is nonempty (the constant family of an elliptic curve over `𝔽_p` is one): with
  `γ = slack_v` and `3γ < j`, (c) gives a point of `disk_(ar_v)(γ, j)` whose signal is a nonzero
  `z ∈ 𝔽_p^I`, so that disk is not `0`; but `φ` is the identity on `𝔽_p((T))`, so `x − φ^d(x) = 0` there
  and misses that point. On signals this is `z ↦ z − φ^d(z) = 0` on `𝔽_p^I`. For the zero family both
  disks are `0` and `0 → 0` is onto, so the Check needs `I` nonempty.
- (d) is the statement that the fixed signals are `𝔽_p^I`: for `p = 2` a signal `z = (α)` with
  `α ∈ 𝔽_4 ∖ 𝔽_2` is not fixed, and its point is not a base change.

Status of 2.3: T1 throughout.

*Needs:* 1.1, 2.2; Mathlib `Function.periodicPts`, `Function.IsPeriodicPt.mul_const`, `ZMod.pow_card`;
CrystalsAndSyntomicWindows §1.1.

### 2.8 Lang's theorem and Frobenius descent on congruence levels

Let `K` be a finite field with `q = p^e` elements, `O = K[[u]]`, `G` a smooth separated commutative
group of finite type over `Spec O`, and `k` an algebraically closed field containing `K` (for instance
`k̄ ⊃ 𝔽_q` of 1.1); `k[[u]]` is an `O`-algebra through the coefficients. Let `d ≥ 1` be a multiple of
`e`, `φ` the inverse of the `p`-th power map of `k`, acting on `k[[u]]` coefficientwise, so that `φ^d`
fixes `K` and is an `O`-algebra automorphism of `k[[u]]`, and for `j ≥ 0` let `level_j ⊂ G(k[[u]])` be
the points trivial modulo `u^j`. Prove:
- (a) for every `j ≥ 1`, `x ↦ x − G(φ^d)(x)` maps `level_j` onto `level_j`;
- (b) with `𝔽_(p^d) ⊂ k` the field of the `p^d` roots of `X^(p^d) − X`, which contains `K`,
  `G(𝔽_(p^d)[[u]]) → G(k[[u]])` is injective with image the `G(φ^d)`-fixed points, and its restriction
  to the points trivial modulo `u^j` has image the fixed points of `level_j`.

`Suggested.lean` states (a) as `level_lang`: the points of `G` over an `O`-algebra `R` are the morphisms
`pointOver O R ⟶ G` over `Spec O`, with their group law; `transport` is the transport of points along an
`O`-algebra map; `congruenceLevel G I` is the set of points whose transport to `R/I` is the identity;
the automorphism `φ^d` enters as any `O`-algebra endomorphism `τ` of `k[[u]]` with
`τ(f)_n^(p^d) = f_n` for every coefficient, which determines it; and the group law is written
multiplicatively, `x · G(τ)(x)⁻¹`.

Route T1. (a): by clauses (ii) and (iii) of NeronModelsAndSemistableAbelianVarieties §2.11, with
`R = k[[u]]` (local, noetherian, `u`-adically complete), `w = u`, `i = 1` and `G ×_O R` in place of `G`,
and by the base change of the Lie bundle (the section on the Lie bundle of a smooth group scheme that
NeronModelsAndHeights adds to Layer 1 of NeronModelsAndSemistableAbelianVarieties) for
`Lie(G ×_O R) = Lie(G) ⊗_O R`, `level_j/level_(j+1)` is `Lie(G) ⊗_O (u^j R/u^(j+1) R)` through the
isomorphism induced by `x ↦ (x* − ε)|_(𝔦_e)`. By clause (v) of §2.11 there, applied to `f = φ^d`, a local
automorphism of `R` with `φ^d(u) = u` that is `O`-linear (so that the base change of `G ×_O R` along it is
`G ×_O R` again, and its transport is `G(φ^d)`), `G(φ^d)` acts on that quotient as `1 ⊗ φ^d`, the
base-change map of `Lie(G) ⊗_O R` along `φ^d` being `1 ⊗ φ^d` by the naturality of that base change in
the `O`-algebra. In an `O`-basis of the free module `Lie(G)` (finite projective over the local ring `O`)
this is `z ↦ z − φ^d(z)` coordinatewise on `k^g`, which is onto: with `z = y^(p^d)` the equation
`z − φ^d(z) = c` becomes `y^(p^d) − y = c`, of degree `p^d ≥ 2`, which has a root in the algebraically
closed `k` (for `k = k̄` this is CrystalsAndSyntomicWindows §1.1(f)(ii)). Then 2.2(a) (onto) applies to
the level filtration, which is complete from `1` by clause (ii). (b): a point over the local ring
`k[[u]]` factors through every affine open containing the image of its closed point (Mathlib's
`AlgebraicGeometry.SpecToEquivOfLocalRing`); a fixed point and its transport have the same closed point,
so on such a chart a `φ^d`-fixed point has coordinates in the fixed ring of coefficientwise `φ^d`, which is
`𝔽_(p^d)[[u]]` (the fixed field of `φ^d` on `k` is `𝔽_(p^d)`, the roots of `X^(p^d) − X`, as in 2.3(a)).
Injectivity, and the restriction to level `j`, by the same factorisation, `𝔽_(p^d)[[u]]/u^j → k[[u]]/u^j`
being injective.

Relation to 2.3. (a) and (b) are the level forms of 2.3(e) and 2.3(d). Neither implies the other:
disks are cut out by congruence cells through a lattice at the generic point; they sit between levels by
the sandwich of 2.2(f) but are not levels. The affine case of (a) is also reachable from
ReductiveGroupsPartII §RG2.3.7 (Greenberg realisation and Lang's theorem for pro-algebraic groups); (a)
needs no affineness, which Néron models lack. Like 2.3(e), (a) is a form of Lang's theorem, which the
manuscript OAI26TCD cites in its §13.2.2 as its reference [45, Theorem 1] (S. Lang, 1956): here for the
group of points of `G` trivial modulo `u^j`.

**Checks.**
- `G = 𝔾_m`: `level_j = 1 + u^j k[[u]]`, and `x/φ^d(x)` for `x = 1 + u^j z` is `1 + u^j(z − φ^d(z))`
  modulo `u^(j+1)`, onto the graded piece `k`.
- `j ≥ 1` is needed: for the constant group `ℤ/2` over `O` (finite étale, so smooth), `level_0` is `ℤ/2`
  with trivial Frobenius action, so `x − G(φ^d)(x) = 0` is not onto; every `level_j`, `j ≥ 1`, is `0`.
- `d ≥ 1` is needed: for `G = 𝔾_a` and `j = 1`, `φ⁰` is the identity, so `x − G(φ⁰)(x) = 0` for every
  `x` and the image misses `u ∈ level_1 = u·k[[u]]`. Over `O = 𝔽_p[[u]]` (`q = p`, `e = 1`) the value
  `d = 1` is allowed, and the graded map `z ↦ z − φ(z)` is onto `k`, since `z = y^p` turns
  `z − φ(z) = c` into the Artin–Schreier equation `y^p − y = c`.
- `e ∣ d` is needed for `φ^d` to be `O`-linear: for `K = 𝔽_4` and `d = 1`, `φ(α) = α² ≠ α` for
  `α ∈ 𝔽_4 ∖ 𝔽_2`, so `φ` does not fix the coefficients of `O` and `G(φ)` is not defined on `G(k[[u]])`.
- (b) for `𝔾_a` reads: the coefficientwise `φ^d`-fixed series in `k[[u]]` are those over `𝔽_(p^d)`.
- An isomorphism of the graded piece with `Lie(G) ⊗ k` as groups alone does not fix the action of
  `G(φ^d)`; the naturality of clause (v) does. For `𝔾_a` over `𝔽_2[[u]]` and `d = 1` the piece is `k` and
  `G(φ)` acts as `φ`; composing the identification with multiplication by `α ∈ 𝔽_4 ∖ 𝔽_2` gives another
  group isomorphism, through which `G(φ)` acts as `z ↦ α·φ(α⁻¹z) = α²·φ(z)`, which at `z = 1` is
  `α² ≠ 1 = φ(1)`.

Status of 2.8: T1; written here.

*Needs:* 2.2, 2.3; Mathlib `AlgebraicGeometry.SpecToEquivOfLocalRing`, `PowerSeries`, `IsAlgClosed`,
`CategoryTheory.Over`; NeronModelsAndSemistableAbelianVarieties §2.11;
NeronModelsAndSemistableAbelianVarieties Layer 1 (its section on the Lie bundle of a smooth group
scheme); CrystalsAndSyntomicWindows §1.1.

### Examples

- The filtration `3ⁿℤ` of `ℤ` (not complete) and of `ℤ_3` (complete).
- The grid `e = u⁻¹` of `𝔾_a`, with gap `1`: levels `uⁿk[[u]]`; for `j ≥ 4` (that is `j > 3γ`), cells
  `u^(j+1)k[[u]]`, attaining the lower bound of the sandwich.
- `𝔾_m` over `𝔽_q[[u]]`: Lang's theorem on `1 + u^j k̄[[u]]`.

### Dependencies

2.2 uses 1.1; Tau Ceti's complete filtrations (`TauCeti.IsCompleteFiltration`,
`TauCeti.IsCompleteFiltration.comp_add_right` and `TauCeti.IsCompleteFiltration.surjOn`, for (a), and
`TauCeti.isCompleteFiltration_pow_smul_top`, for the completeness clause of (d));
CrystalsAndSyntomicWindowsPartIII §2.2 (its clause (c), for the comparison clause of (b));
AbelianDualityAndLifting §1.1 (its clause (g), for (e) and (f));
NeronModelsAndSemistableAbelianVarieties §1.13 (the Lie bundle of a smooth group scheme, for (e) and
(f)); NeronModelsAndSemistableAbelianVarieties §2.11 (the congruence filtration
of a smooth group scheme, its clause (ii), for the completeness clause of (d)). 2.3
uses 1.1, 2.2 and CrystalsAndSyntomicWindows §1.1 (its clauses (a) and (f): returning elements, `ℓ`, and
the Lang property of `k̄`). 2.8 uses 2.2(a), 2.3(a); CrystalsAndSyntomicWindows §1.1 (its clause (f), for
`k = k̄`); NeronModelsAndSemistableAbelianVarieties §1.13 (the Lie bundle of a smooth group scheme);
NeronModelsAndSemistableAbelianVarieties §2.11 (the congruence filtration of a smooth
group scheme, its clauses (ii), (iii) and (v)).

## Layer 3: The construction at an end

Throughout, `p` is a prime, `f` a family over the torus window of `ℙ¹_(𝔽_p)` (1.10, 1.1(g)), `U` a universal
vector extension of `A` (AbelianDualityAndLiftingPartII §1.2(c)), `m` a model of `U` over the reduction
`GW → 𝔽_p[T, T⁻¹]` of the weak completion `GW` of `ℤ[T, T⁻¹]` (AbelianDualityAndLiftingPartII §3.5(e);
CrystalsAndSyntomicWindows §1.1(c)), with index set `Idx = I₁ ⊔ I₂` (Part VI's `I_Lie ⊔ I_vec`), and
`c` a package of `m`
(CrystalsAndSyntomicWindowsPartIV §3.4(e)); `b` is the tangent basis of `A` that `c` carries, indexed by
`I₁`. For a probe `X` (CrystalsAndSyntomicWindowsPartVI §2.2(a): a good test ring `T`, a reduction
`ρ : T → S`, maps `s` and `r`, a Frobenius lift `σ` and a derivation `δ` with `δσ = pσδ`), the package
gives the group `Q(X)` with `ins : T^Idx → Q(X)`, the point map `src : Q(X) → A(r)`, the maps
`dev = d` and `trc = θ` from `Q(X)` to `T^Idx`, and the transport `adv` along maps of probes; modulo `pⁿ`
these are Part VI's `Q̄(n)`, `ins̄`, the point map `pt` (Part VI's `point̄`), the map `lift` (Part VI's
`liftP`, with `pt ∘ lift = pⁿ`), `d̄`, `θ̄` and `bot̄` (CrystalsAndSyntomicWindowsPartVI §2.3). `D` is the diagonal matrix with `p` on `I₁` and `1` on `I₂`
(CrystalsAndSyntomicWindows §1.1(l)), so that `d̄(ins̄ x) = D·x − P·σ(x)` and
`θ̄(ins̄ x) = δ(D·x) + G_δ·D·x` for the package's matrices `P` and `G_δ` over the probe (laws (L4), (L5) of
CrystalsAndSyntomicWindowsPartIV §3.4(e)). For a ring `T` with Laurent series in `u`, `x` *has order
`≥ j`* if all its coefficients of index below `j` vanish.

### 3.4 Probes at an end

**(a) The sea probe.** For an end `v`, the *sea probe* `sea_v` is the probe with `T = L_f`
(CrystalsAndSyntomicWindows §1.1(h): the `p`-adic completion of `W((u))`), `S = k̄((u))`, `s` the
composite of `GW → G_c` and `ι_v : G_c → L_f` of that section, `r` the map of the base path `geo_v`,
`ρ` the reduction `L_f → k̄((u))`, `σ` the Frobenius lift of `L_f` and `δ = δ_v`. The map of probes
`ocean_v` from the local probe at `v` (CrystalsAndSyntomicWindowsPartVI §2.2(f): `L_c` over `ℓ`) to
`sea_v` is given by the inclusions `L_c ⊂ L_f` and `ℓ ⊂ k̄((u))`; `turn_v` is the endomorphism of `sea_v`
given by `φ` on `L_f` and on `k̄((u))`; and `twist_v(t)`, for `t` Boolean, is the identity for `t` false
and `turn_v` for `t` true. Prove that these are probes and maps of probes, with
`turn_v ∘ ocean_v = ocean_v ∘ φ`. (OAI26lib, OverconvergentLifts/Ocean.lean: sea, ocean, raw, turn,
turn_ocean, twist.)

**(b) Arrays and the fleet ring.** For a set `I`, the coordinate maps `K(k̄^I) → K(k̄)` and
`K(W^I) → K(W)` are joint (1.1(d)). For `h : I → ℕ`, `knob(h) ∈ O(k̄^I)` is the series whose `i`-th
coordinate is `u^(h_i)`; `hall_v(I)` is the base path over `k̄^I` given by `geo_v` along the diagonal
`k̄ → k̄^I`. The *fleet ring* `Fleet_I` is the weak completion of `K(W^I)` relative to `ℤ` at `p`
(AbelianDualityAndLiftingPartII §1.1(a); `K(W^I)` is not of finite type over `ℤ`, so Tau Ceti's
weak completion of finitely generated algebras is not its carrier), with
`out_i : Fleet_I → L_f` the `i`-th coordinate, a ring map; the `out_i` are joint. `fleet_v(I)` is the
probe with `T = Fleet_I`, `S = K(k̄^I)`, the path `hall_v(I)` and operators coordinatewise from
CrystalsAndSyntomicWindows §1.1(h); `peak_i : fleet_v(I) → sea_v` is the map of probes given by `out_i`.
*Bound*: for `x ∈ Fleet_I` there is `C ∈ ℕ` such that `out_i(x)` modulo `pⁿ` has order `≥ −C·n` for all
`n` and all `i` (the order bound of CrystalsAndSyntomicWindows §1.1(j) with `A = K(W^I)`, `S = ℤ` and
`f` the identity; coordinate maps keep orders). `big(h) ∈ Fleet_I` is the image of the lift of
`knob(h)`, with `out_i(big(h)) = u^(h_i)`. (OAI26lib, OverconvergentLifts/Array.lean: ev, jointO, jointK,
pack, knob, blast, hall, maps_hall; OverconvergentLifts/Fleet.lean: Fleet, of, reduction, out, joint,
good, base, sig, derive, out_base, out_sig, out_derive, fleet, peak, order_Lmap, bound;
LaurentSeries/Bound.lean: order_bound; OverconvergentLifts/Reindex.lean: big, out_big.)

**(c) The fast filter.** A *tick* is `(n, j) ∈ ℕ²` with `n > 0`; *fast* is the filter on ticks generated
by the sets `{C·n ≤ j}`, `C ∈ ℕ`. A property holds *eventually* if it holds on a set of that filter, that
is, if there is `C` with the property at every tick with `C·n ≤ j`. Prove: eventually
`a·(C·n + b) ≤ j` for all `a`, `b`, `C`, and `b ≤ j`; if `P(n, j)` holds eventually, so do
`P(n, j′)` for all `j′ ≥ j`, `P(n + 1, j)` and `P(n, ⌊j/2⌋)`. Route: the sets are directed; `j′ ≥ j`,
`n + 1 ≤ 2n` and `⌊j/2⌋` are absorbed by doubling `C`. (OAI26lib, OverconvergentLifts/Fast.lean: Tick,
fast, eventually_fast, fast_enough, fast_min, fast_later, fast_more, fast_half.)

**Checks.**
- `n ≤ j` holds eventually (`C = 1`); `2ⁿ ≤ j` does not, as no `C` has `2ⁿ ≤ C·n` for all `n`.

**(d) Tubes.** A *tube* of a probe `X` is `(w ∈ T, w̄ ∈ S, λ ∈ T)` with `ρ(w) = w̄`, `w` and `w̄` left
regular, `σ(w) = w^p` and `δ(w) = w·λ`. Its probe has `T = Pair(w)`, `S = Pair(w̄)`, the same `s` and `r`
(followed by the inclusions), `ρ` on both coefficients, `σ(x + yω) = σx + w^(p−1)σ(y)ω` and
`δ(x + yω) = δx + (λ·y + δy)ω`. Prove: `Pair(w)` is a good test ring, so that the tube probe is a probe;
`σ` is a Frobenius lift and `δσ = pσδ` on `Pair(w)`, checked after `start` and `stop` (jointly injective
since `w` is regular); `start`, `stop` and the constant inclusion are maps of probes; if `g : X → Y` is a
map of probes, `Z` a tube of `X` with element `w_Z` and `V` a tube of `Y` with element `w_V` dividing
`g(w_Z)`, there is a map of tube probes compatible with `start` and `stop`. The *fibre* of a tube is
`F = T/⋂_n (w, pⁿ)`, a good test ring, and so is `F[ε]`; the *kiss* map `Pair(w) → F[ε]`,
`x + yω ↦ x̄ + ȳε`, carries `σ` of the tube probe to a Frobenius lift of `F[ε]` that kills `ε`.
(OAI26lib, OverconvergentLifts/Tube.lean:
Pair.ext, stop_scaleMap, stop_map, Pair.good, reduction_map, Pair.deriv, stop_deriv, Tube, sig', σ, δ, ρ,
frob, rel, probe, start, stop, base, scale, scale_exists; OverconvergentLifts/Kiss.lean: flatIdeal, Fiber,
q_kernel, qw, q_reflect, fiber_good, res, r, kiss, kissRed, goodDual, fiberσ, kissσ, kissσ_eps, kiss_σ,
kissFrob.)

**Checks.**
- `σ(ω)` is consistent with `ω² = wω`: `(w^(p−1)ω)² = w^(2p−2)·wω = w^p·(w^(p−1)ω) = σ(w)σ(ω)`; with
  `σ(ω) = ω` the relation would fail unless `w^p = w`.
- `δ(ω) = λω` is consistent: `δ(ω²) = 2λω² = 2λwω` and `δ(wω) = wλω + wλω`.

**(e) Lifts with `dev` prescribed modulo `w²`.** Let `Z = (w, w̄, λ)` be a tube of `X`, `x` a point of `A`
over the tube probe's `r` whose transport along `start` is `0`, and `t ∈ T^Idx` whose residues in
`F/pF` on `I₁` are the coordinates in `b` of the *slope* of `x`: its image under the ring map
`Pair(w̄) → (F/pF)[ε]`, `α + βω ↦ ᾱ + β̄ε`, the bar being the map `S → F/pF` induced by `ρ`, which is a
point reducing to `0`, that is a tangent vector of `A`. Prove: there is `y ∈ Q(tube probe)`
with `adv_start(y) = 0`, `src(y) = x`, `w² | dev(adv_stop y)_i − w·t_i` for all `i`, and
`w | trc(adv_stop y)_i`. Put `near(Z) = adv_stop(ker adv_start) ⊂ Q(X)`. If `y ∈ near(Z)` and
`src(y) = 0`, then `y = ins(e)` with `w | e_i` for all `i`. If `x` is a point of `A` over `r` that matches
a tangent vector `t` at `w̄` (1.1(e)) and `a ∈ T^Idx` has `ρ(a_i)` equal to the `i`-th coordinate of `t`
in `b` for `i ∈ I₁`, there is `y ∈ near(Z)` with `src(y) = x`, `w² | dev(y)_i − w·a_i` and `w | trc(y)_i`.
Prove also that for a tube `V` of a probe `Y` and a map of probes `g : X → Y` with `w_V | g(w_Z)`,
`adv_g` maps `near(Z)` into `near(V)`. (OAI26lib,
OverconvergentLifts/Germ.lean: adv, src, dev, trc, adv_adv, src_adv, dev_adv, trc_adv, adv_ins, slope,
im_inl, based_exists, stop_dev, stop_trc, lift, near, near_adv, Package.src_joint, Tube.near_kernel;
OverconvergentLifts/Lift.lean: lift_matches, Depth.Matches.cart, Family.matches_along.)

**(f) Gathering.** Let `grid(geo_v)` have gap `γ`, `h : I → ℕ` with `h_i > 2γ`, and
`x_i ∈ disk_(geo_v)(γ, h_i + γ)`. Then there are a point `y` of `A` over `hall_v(I)` and a tangent vector
`t` at it such that `y` matches `t` at `knob(h)`, the `i`-th coordinate of `y` is `x_i`, and the `i`-th
coordinate of `t` has coordinates `u^γ·z_i` in `b`, with `z_i ∈ O(k̄)^(I₁)` and `residue(z_i)` a signal of
`x_i` at `(γ, h_i + γ)` (2.3(c)). (OAI26lib, OverconvergentLifts/Gather.lean: matches_product, gather.)

Route of 3.4 (T2). (a), (b): definitions; joint by coordinates; the bound is the order bound named in
(b). (c): as written. (d): `Pair(w)` and `F[ε]` are free of rank two over the good test rings `T` and `F`,
hence good test rings by CrystalsAndSyntomicWindows §1.2(a) (a finite projective algebra over a weakly
complete ring is weakly complete, and `p` stays regular under flat maps); the rest are computations in
`Pair(w)` after `start` and `stop`. (e): a first step gives `y ∈ Q(tube probe)` with `adv_start(y) = 0`
and `src(y) = x` (the reduction laws of the package); the first-order law (N) of
CrystalsAndSyntomicWindowsPartIV §3.4(e), applied through the kiss map of (d) at the good test ring `F[ε]`,
identifies the residue of the `ω`-coefficient of `dev` on `I₁` with the slope's coordinates; correct
`dev` on `I₁` by a multiple of `D` and on `I₂` freely; the kernel statement uses that `src` is joint along
`(start, stop)`. (f): each `x_i` comes from a point of the cell matching some `t_i` at `u^(h_i)`
(`h_i = (h_i + γ) − γ`); the paths glue over the joint coordinate maps of `O(k̄^I)` (1.1(d)) and the
tangent of the glued path lifts from modulo `knob(h)` (2.2(e)), which gives a point matching some `t`
at `knob(h)`; its `i`-th coordinate matches the `i`-th coordinate of `t` at `u^(h_i)`, which lies in
`L_γ` by the criterion of 2.2(f), as `2γ < h_i` gives `3γ < h_i + γ`; this gives `z_i`; then transport
along `invU` and the Cartesian arrow of `A` to the Néron model.

Status of 3.4: T2; the side conditions are the formal library's.

*Needs:* 1.1, 2.2, 2.3; CrystalsAndSyntomicWindows §1.1; CrystalsAndSyntomicWindows §1.2;
CrystalsAndSyntomicWindowsPartIV §3.4; CrystalsAndSyntomicWindowsPartVI §2.2;
CrystalsAndSyntomicWindowsPartVI §2.3; and the sections of AbelianDualityAndLiftingPartII on weak
completions, universal vector extensions and models that the Dependencies of this layer list for 3.4.

### 3.5 Rows and estimates

**(a) Bands.** For `n > 0`, `digit : W_n → k̄` is the first Witt component. The bijection of
CrystalsAndSyntomicWindows §1.1(h) identifies `L_f/pⁿ` with `W_n((u))`; the *bank* is `(L_f/pⁿ)^I`. For
`x` in the bank, `band(n, j)` is the subgroup of `x` with every coordinate of order `≥ j`, and
`row_j(x) ∈ W_n^I` is the vector of `u^j`-coefficients. Prove: for `x ∈ band(n, j)`, `x ∈ band(n, j+1)` if
and only if `row_j(x) = 0`; `row_j` maps `band(n, j)` onto `W_n^I`; reduction `band(n′, j) → band(n, j)` is
onto for `n ≤ n′`; `band(n, ·)` is complete from every `j` (a series of increasing orders converges
coefficientwise); `spin = φ` coordinatewise satisfies `row_j(spin x) = φ(row_j x)`; and for `d ≥ 1`,
`x ↦ x − spin^d(x)` maps `band(n, j)` onto itself. Route T1: 2.2(a) (onto) with graded pieces `W_n^I`, on
which `1 − spin^d` is `1 − φ^d`, onto by the Lang property of `W_n` (CrystalsAndSyntomicWindows
§1.1(f)(ii)). (OAI26lib, OverconvergentLifts/Row.lean: digit, digit_mk, digit_zero, drop_digit,
drop_zero, spread, spread_bij, spread_down, Bank, band, mem_band, band_le, row, band_iff, band_step,
row_surj, row_down, band_down, band_down_surj, band_complete, spin, row_spin, band_spin, row_spin_iter,
band_lang.)

**(b) Estimates.** Let `M` be a square matrix over `GW` with support `a` (CrystalsAndSyntomicWindows
§1.1(j): every such matrix has one), and `H` its image over `L_f` under the map `s` of `sea_v`; the
entries of `H` modulo `pⁿ` have order `≥ −a·n` for every `n`. Prove, each statement holding eventually
(3.4(c)):
- `x ∈ band(n, a′)` and `b′ + ⌊j/4⌋ ≤ a′` imply `H·x ∈ band(n, b′)` (`4a·n ≤ j` suffices);
- `σ` maps `band(n, j)` into `band(n, 2j)` (always);
- `x ∈ band(n, ⌊3j/4⌋)` implies `H·σ(x) ∈ band(n, j+1)` (using `j ≥ 16` and
  `2⌊3j/4⌋ ≥ j + 1 + ⌊j/4⌋`);
- *Insertion*`(n, j)`: for `x ∈ band(n, ⌊3j/4⌋)` and `a′ ≤ j`, `row_(a′)(d̄(ins̄ x)) = D·row_(a′)(x)`; it
  holds eventually, from `d̄ ∘ ins̄ = D − P·σ` and the previous estimate;
- *Correction*: if Insertion`(n+1, j)`, `x ∈ band(n+1, ⌊3j/4⌋)`, `k ≤ j + 1` and
  `d̄(ins̄ x) ∈ band(n+1, k)`, then `x` modulo `pⁿ` lies in `band(n, k)` (a row `r` with `D·r = 0` at
  precision `n+1` has `p·r_i = 0` for `i ∈ I₁` and `r_i = 0` for `i ∈ I₂`, so its reduction to precision
  `n` is `0`);
- `x ∈ band(n, j)` implies `θ̄(ins̄ x) ∈ band(n, ⌊j/2⌋)` (`δ` keeps lower bounds for orders; the first
  estimate with `a′ = j`, `b′ = ⌊j/2⌋`, as `⌊j/2⌋ + ⌊j/4⌋ ≤ j`);
- `bot̄ : x ↦ x − V·σ(x)` (CrystalsAndSyntomicWindowsPartVI §2.3(c)) satisfies
  `x − bot̄(x) ∈ band(n, j+1)` for `x ∈ band(n, j)` (the estimate for `H·σ`, as `⌊3j/4⌋ ≤ j`), and `bot̄` is
  a bijection of `band(n, j)` onto itself.

Route T2: lower bounds for orders add under products (an element of order `≥ m` times one of order
`≥ m′` has order `≥ m + m′`); the window `⌊j/4⌋` absorbs `a·n`; the inequalities above are those the
formal library's arithmetic closes; bijectivity of `bot̄` by 2.2(a) (onto) and separatedness.
(OAI26lib, OverconvergentLifts/Waves.lean: matrix_estimate, band_sig, matrix_gain, row_D, Insertion,
insertion, Insertion.eq, Insertion.mem, Insertion.correct, beach, θ_insert, bot_gain, bot_bij.)

**Checks.**
- Correction at `p = 3`, `n = 1`: in `W_2 = W/9W`, `3r = 0` forces `r ∈ 3W_2`, whose reduction to
  `W_1 = k̄` is `0`. The precision must drop by one: in `W_1 = k̄`, `3·1 = 0` while `1 ≠ 0`, so `D·r = 0`
  does not make a row vanish at its own precision. At `n + 1 = 1` the statement holds, its conclusion
  lying in `W_0 = 0`.
- Orders over `W_n` only bound products from below: at `p = 3`, `3 + u ∈ W_2((u))` has order `≥ 0` and
  not `≥ 1`, while its square `9 + 6u + u² = 6u + u²` has order `≥ 1`. The estimates use only that lower
  bounds add.
- `σ(u^j) = u^(pj)`, so for `j > 0` `σ` doubles the order of `u^j` only for `p = 2` and more than
  doubles it for `p ≥ 3`; the estimate `band(n, j) → band(n, 2j)` holds for every `p ≥ 2`.

Status of 3.5: (a) T1; (b) T2.

*Needs:* 2.2, 3.4; CrystalsAndSyntomicWindows §1.1; CrystalsAndSyntomicWindowsPartVI §2.3.

### 3.6 Trays, launch and coherence

**(a) Pictures.** A *picture* is `(f, v, U, m, c)`: a family over the torus window, an end, a universal
vector extension `U` of `A`, a model `m` over `GW` and a package `c` of `m`. Then `b` is the tangent basis
of `A` that `c` carries, `γ = slack_v` (for `b`), `disk(j) = disk_(geo_v)(γ, j)`, `X = sea_v`, and `Q̄(n)`,
`pt`, `ins̄`, `d̄`, `θ̄`, `lift` are Part VI's maps over `X` modulo `pⁿ`; `strip(n, j) = band(n, j)` on `Idx`
and `net(n, j) = ins̄(strip(n, j))`. `key : W_n^Idx → k̄^(I₁)` takes the digits of the `I₁`-coordinates;
`key(z) = 0` if and only if `z = D·y` for some `y`. An element `q ∈ Q̄(n)` *reads at `j`* if
`d̄(q) ∈ strip(n, j)`, `θ̄(q) ∈ strip(n, ⌊j/2⌋)` and `pt(q)` has signal `key(row_j(d̄ q))` at `(γ, j)`. A
*place* is `(j, x)` with `3γ < j` and `x ∈ disk(j)`; its *wing* is `j − γ`. A *tray* `τ` assigns to each
place an element of `Q(X)` (unreduced); `go(τ, n, a)` is its class modulo `pⁿ`, and `send_t` is the
transport along `twist_v(t)`. The tray is *accurate* if `src(τ(a)) = x` for every place `a = (j, x)`;
*faithful* at `(n, j)` if `go(τ, n, a)` reads at `j` for every place of depth `j`; *coherent* at `(n, j)`
if for places `a`, `b′`, `d′` with `j ≤ a.j`, `b′.j = d′.j = j` and `t` Boolean, every
`q = send_t(go a) − go b′ − go d′` with `pt(q) = 0` lies in `net(n, j)`. Prove the laws of `net` under
`pt` (it maps `net` to `0`), `spin` and `send` (they keep `net` and the strips). (OAI26lib,
OverconvergentLifts/Picture.lean: Picture, b, r, disk, sig, X, Q, pt, ins, d, θ, lift, strip, net, gap,
key, key_zero, Reads, Place, wing, Tray, send, spinQ, send_false, go, pt_go, Accurate, Fidelity, Coherent,
pt_net, pt_spinQ, spinQ_ins, d_spinQ, d_send, spinQ_net.)

**Checks.**
- `key(z) = 0` exactly when `z = D·y`: on `I₁`, a digit `0` means `z_i ∈ pW_n`, so `z_i = p·y_i`; on `I₂`
  take `y_i = z_i`. With the matrix `diag(1, p)` (Part I's `E`) in place of `D` the criterion would ask
  for digits on `I₂` instead.

**(b) Springs.** `spring_v(h)` is the tube of `fleet_v(I)` with `w = big(h)` (`σ(big h) = big(h)^p`,
`δ(big h) = big(h)·λ` for the weight `λ` of the tube). For `ψ : J → I`, Booleans `t_j` and `e : J → ℕ`
with `e_j ≤ h(ψ j)`, there is a map of fleet probes `fleet_v(I) → fleet_v(J)` (reindexing, the peaks
twisted by `twist_v(t_j)`) under which the element `w` of `spring(e)` divides the image of the element `w` of `spring(h)`. (OAI26lib,
OverconvergentLifts/Reindex.lean: probe_lift, tw, twist_of, reindex, eval_knob, unit_single, mon,
rLfn_mon, twist_mon, weight, spring, spring_reindex.)

**(c) Order estimates.** Let `C` be the bound of 3.4(b) for `x/big(h)` (for `big(h)² | x`, for
`x/big(h)²`). If `big(h) | x` in `Fleet_I`, then eventually (`4(C·n + b′) ≤ j`), for every `i` with
`j ≤ h_i + b′`, `out_i(x)` modulo `pⁿ` has order `≥ ⌊3j/4⌋` (order `≥ h_i − C·n ≥ j − b′ − C·n ≥ 3j/4`).
If `big(h)² | x`, eventually (`2b′ + C·n + 1 ≤ j`), order `≥ j + 1` for `j ≤ h_i + b′`
(`2h_i − C·n ≥ 2j − 2b′ − C·n ≥ j + 1`). *Ticket*: for `z_i ∈ O(k̄)` there is `x ∈ Fleet_I` with reduction
`(u^(b′)·z_i)_i` such that, whenever `big(h)² | y − big(h)·x`, eventually, at `j = h_i + b′`, `out_i(y)`
modulo `pⁿ` has order `≥ j` with `u^j`-digit `residue(z_i)`. (OAI26lib, OverconvergentLifts/Error.lean:
first_order, second_order, shine, shining, shine.congr, ticket.)

**(d) Launch.** For a picture, with `I` the set of places and `h` the wing, there is
`q ∈ near(spring_v(wing))` such that the tray `a ↦ adv_(peak_a)(q)` is accurate and eventually faithful.
(OAI26lib, OverconvergentLifts/Launch.lean: Harbor, safe, setOut, launch.)

**(e) Coherence.** Eventually, that tray is coherent. Hence there is a tray, accurate, and eventually
faithful and coherent. (OAI26lib, OverconvergentLifts/Coherence.lean: rearray, diff, Test, diff_fleet,
qmk_diff, coherent, tray_exists.)

Route of (b)–(e) (T2). (b): reindexing of Laurent series, `big(e_j)` dividing `big(h_(ψ j))`
coordinatewise. (c): the inequalities written; the ticket from (c) and the reduction of
CrystalsAndSyntomicWindows §1.1(h). (d): the gathering of 3.4(f) at depths `wing(a) > 2γ` (since
`3γ < a.j`) with `x_a ∈ disk(wing(a) + γ) = disk(a.j)`; a ticket for each coordinate; the last clause of
3.4(e) with these tickets; the first estimate of (c) for `θ̄` (`w | trc` gives order `≥ ⌊3j/4⌋ ≥ ⌊j/2⌋`)
and the ticket's digit for `d̄` and the signal. (e): the three places are put into one fleet by (b); the
defect with `pt = 0` is `ins` of a fleet vector divisible by `big(wing b′)` (the kernel clause of 3.4(e)
after reindexing along (b), using `wing(b′) ≤ wing(a)`); by (c) at precision `n+1` that vector lies in
`band(⌊3j/4⌋)` (`j = wing(b′) + γ`); faithfulness at precision `n+1` puts `d̄` of the defect in
`strip(n+1, j)`; the correction of 3.5(b) with `k = j` puts the vector modulo `pⁿ` in `strip(n, j)`.

Status of 3.6: T2; the side conditions are the formal library's, except those written.

*Needs:* 1.1, 2.3, 3.4, 3.5; CrystalsAndSyntomicWindows §1.1; CrystalsAndSyntomicWindowsPartIV §3.4;
CrystalsAndSyntomicWindowsPartVI §2.3.

### 3.7 Collar groups, exactness, descent and the package

**(a) Collar groups.** Fix the tray `τ` of 3.6(e) (chosen once) and write `cast(n, a) = go(τ, n, a)`. An
element `y ∈ Q̄(n)` *ships* at `(n, j)` if `y − cast(n, a) ∈ net(n, j)` for a place `a` of depth `j`; the
*collar group* `B(n, j)` is the subgroup generated by these. `Good(n, j)` is the conjunction: `n > 0`,
`3γ < j`, `τ` faithful and coherent at `(n, j)`, Insertion`(n, j)`, and `θ̄(ins̄ x) ∈ strip(n, ⌊j/2⌋)` for
`x ∈ strip(n, j)`. Prove that `Good` holds eventually. (OAI26lib, OverconvergentLifts/Collar.lean: tray,
castOff, pt_castOff, Ship, B, Good, good.)

**(b) The collar groups at a good tick.** If `Good(n, j)`: every element of `B(n, j)` ships;
`net(n, j) ≤ B(n, j)`; `ins̄(x) ∈ B(n, j)` if and only if `x ∈ strip(n, j)`; every `y ∈ B(n, j)` reads at
`j`; `pt` maps `B(n, j)` onto `disk(j)`, with kernel `net(n, j)`; `B(n, j)` is stable under Frobenius;
`B(n, k) ≤ B(n, j)` for `k ≥ j`; and if also `Good(m, j)` with `m ≤ n`, reduction maps `B(n, j)` onto
`B(m, j)`. Route T1: coherence with `t` false and `a.x − b′.x = d′.x` gives
`cast(a) − cast(b′) − cast(d′) ∈ net(n, j)`; with `a.x = 0` this puts `cast(a)` in `net`, so ships are
closed under differences and `B` is the set of ships; reading is additive (`ins̄` of the strip reads,
since `row_j(d̄ ins̄ x) = D·row_j(x)` has key `0`); the kernel: `y` ships through `a` with
`pt(y) = pt(cast a) = a.x`, so `a.x = 0`; Frobenius and smaller depth by coherence with `t` true or
`a.j ≥ j`, the disk being Frobenius-stable and decreasing; reduction by the onto clause of 3.5(a).
(OAI26lib, OverconvergentLifts/Collar.lean: delta, cast_zero, ship_net, sub, unpack, net_le, ins_mem,
reads, pt_mem, pt_surj, kernel, ins_iff, cast, dec, spin_mem, down_map.)

**(c) Exactness.** `Steady(n, j)` means `Good(n, k)` for all `k ≥ j`. If `Steady(n, j)`: `B(n, ·)` is
complete from `j`, and `d̄` maps `B(n, j)` onto `strip(n, j)`. If `Steady(n, j)` and `Steady(n+1, j)`: every
`y ∈ B(n, j)` with `d̄(y) = 0` is `lift(x)` for some `x ∈ disk(j)`. If `Steady(n+1, j)`: `lift` is injective
on `disk(j)`. Route T2. Completeness: 2.2(a) (extension) with `ins̄` and `pt` ((b)). Onto: 2.2(a) (onto);
on graded pieces, for `z ∈ W_n^Idx`, the point with signal `key(z)` lifts to `y ∈ B(n, j)` ((b)), and
uniqueness of signals makes `key(z − row_j d̄ y) = 0`, so the difference is `D·u` and `ins̄` of a band
element with row `u` corrects it. Exactness: 2.2(a) (onto) for subgroups, with `lift(pt y)` the reduction
of `pⁿ·y` and the step: for `y ∈ B(n+1, j)` with `row_j(d̄ y) = 0`, the reduction of `y` lies in
`B(n, j+1)` (the correction of 3.5(b)). Injectivity: a point of `disk(j)` with `lift` `0` lies in
`disk(j+1)` (its signal vanishes by the same digit computation); separate. (OAI26lib,
OverconvergentLifts/Exact.lean: Steady, Steady.now, Steady.disk, Steady.complete, Good.row_surj,
Steady.d_surj, Good.lift_mem, fall, Good.fall_step, lift_fall, Steady.d_exact, Good.lift_kernel_step,
Steady.lift_inj.)

**(d) Periodic subgroups.** Let `f` be an endomorphism of an abelian group `X`; `x` returns (2.3(b)) if
`f^d(x) = x` for some `d > 0`.
- (Extension) Let `A′ ≤ X` be `f`-stable, `g : X → Y` additive with `g ∘ f = β ∘ g` for a map
  `β : Y → Y`, `N > 0` killing `ker g`, the elements of `ker g` returning exactly when they lie in `A′`,
  and the elements `y` returning under `β` exactly when `y ∈ g(A′)`. Then `x` returns if and only if
  `x ∈ A′`.
- (Lang) Let `A′ ≤ X` be `f`-stable, `g ∘ f = β ∘ g`, `i : Z → X` additive with `i ∘ α = f ∘ i` for a map
  `α : Z → Z`, `B′ ≤ Z` with `i(B′) = A′ ∩ ker g`, and `z ↦ z − α^d(z)` onto `B′` for every `d > 0`. If `y`
  returns under `β` and `y ∈ g(A′)`, then `y = g(x)` with `x ∈ A′` returning.
- At an end: an element of `Q̄(n)` over `sea_v` returns under Frobenius if and only if it comes from
  `Q̄(n)` over the local probe (the map being injective); likewise for the bank, where the tail of order
  `j` of CrystalsAndSyntomicWindowsPartVI §3.6 corresponds to `strip(n, j)`; points of the full disk
  return if and only if they lie in the image of `expand_v` (2.3(b)).

Route T2. Extension: a returning `g`-image lifts to `x′ ∈ A′`; `f^d(x′) − x′ ∈ ker g ∩ A′` returns, and `N`
kills its multiples, so `x′` returns; then `x − x′ ∈ ker g` returns, so lies in `A′`. Lang: take `x ∈ A′`
with `g(x) = y` and `d > 0` with `β^d(y) = y`; then `f^d(x) − x ∈ A′ ∩ ker g`, so it is `i(z)` for some
`z ∈ B′`; choose `w ∈ B′` with `w − α^d(w) = z` and replace `x` by `x + i(w)`, which lies in `A′`, maps to
`y`, and is fixed by `f^d`, as `f^d(i(w)) = i(α^d(w))`. At the end: the description of the returning
elements of `L_f/pⁿ` in CrystalsAndSyntomicWindows §1.1(i), coordinatewise and through the exact sequence
`0 → bank → Q̄ → points → 0`. (OAI26lib, OverconvergentLifts/Return.lean: per_shift, per_sub,
per_extension, per_lang; OverconvergentLifts/Enter.lean: per_sea_mp, bay, ePt, eQ, eM, inject_pt,
injectM, perM, band_eM, pt_eQ, eQ_ins, d_eQ, θ_eQ, spinQ_eQ, point_zero, injectQ, perPt, perQ.)

**Checks.**
- (Extension) needs `N`: `X = ℤ²`, `f(x, y) = (x, x + y)`, `g(x, y) = x`, `β = id` and `A′ = X` satisfy
  every other hypothesis (every element of `ker g = 0 ⊕ ℤ` is fixed by `f`, and every `y ∈ ℤ = g(X)`
  returns under `β`), but `(1, 0) ∈ A′` does not return, as `f^d(1, 0) = (1, d)`; no `N > 0` kills
  `ker g`.

**(e) Sides and the package.** Eventually, at each end `v`, the deep condition `deep_b(j)` has a tail side
at `(n, j)` (CrystalsAndSyntomicWindowsPartVI §3.7(a)): `bot̄` is bijective on the tail vectors of order
`⌊j/2⌋` over the local probe; and `B`, the preimage of `B(n, j)` in `Q̄(n)` over the local probe, is
Frobenius-stable, contains `ins̄(x)` exactly for `x` a tail vector of order `j`, has points in the
geometric subgroup of `deep_b(j)` at `v` and onto it, has `θ̄` in the tail vectors of order `⌊j/2⌋` and
`d̄` in and onto the tail vectors of order `j`, and every `q ∈ B` with `d̄ q = 0` is `lift(a)` for some `a`
in that geometric subgroup.

*Headline (the class of deep tails, with this single field).* Let `p` be a prime, `f` a family over the
torus window of `ℙ¹_(𝔽_p)`, `U` a universal vector extension of `A`, `m` a model of `U` over the weak
completion of `ℤ[T, T⁻¹]` and `c` a package of `m`, and let `b` be the tangent basis of `A` that `c`
carries. There is `C ∈ ℕ` such that for all `n > 0` and all `j ≥ C·n`, `Tail(c, deep_b(j), n, j)` of
CrystalsAndSyntomicWindowsPartVI §3.7(a) holds. The instance takes no class argument and has a closed
term; its conclusion is the tail hypothesis of the syntomic window comparison
(CrystalsAndSyntomicWindowsPartVI §3.7(e)) at the condition `deep_b(j)`; the constants of the two
statements are separate.

Route T2. `Steady` holds eventually (`Good` does, and 3.4(c) passes to all larger depths), and so do
`Steady` at `n + 1` and the bijectivity of `bot̄` at `⌊j/2⌋` (3.4(c), with 3.5(b)). Then: the point map is
onto by (d) (Lang) with `B′ = strip` and the band Lang property of 3.5(a); `d̄` is onto by (d) (Lang) with
`B′ = disk` and Lang on disks (2.3(e)); `d̄` is exact by (c) with (d); `bot̄` on the tails over the local
probe is injective because the comparison of banks is, and onto because the preimage in the strip of an
element over the local probe returns (`bot̄` commutes with Frobenius and is injective on the strip;
(d)); the remaining fields by (b). The two ends together are finitely many conditions, and 3.4(c) gives
`C`. (OAI26lib, OverconvergentLifts/ExactResolution.lean: side and the instance of TailPackage;
OverconvergentLifts/Package.lean: the class TailPackage; SyntomicCohomology/Tail.lean: mtail,
TailSide, Tail; the closed term Depth.TailPackage.functionBSD in Assembly/BirchSwinnertonDyer.lean.)

**Checks.**
- For the zero family `A = 0` (so `U = 0`, `Idx` empty), `Q̄(n)`, the strips and the deep condition are
  `0`, every field of a tail side holds with `B = 0`, and any `C` works.
- The geometric half alone enters: the tail hypothesis reads only the geometric subgroups of a
  condition, so the arithmetic disks `disk_(ar_v)` play no part in (e).

Status of 3.7: (a), (c), (d), (e) T2; (b) T1.

*Needs:* 1.1, 1.10, 2.2, 2.3, 3.4, 3.5, 3.6; CrystalsAndSyntomicWindows §1.1;
CrystalsAndSyntomicWindowsPartIV §3.4; CrystalsAndSyntomicWindowsPartVI §1.1;
CrystalsAndSyntomicWindowsPartVI §2.2; CrystalsAndSyntomicWindowsPartVI §2.3;
CrystalsAndSyntomicWindowsPartVI §3.6; CrystalsAndSyntomicWindowsPartVI §3.7; and the sections of
AbelianDualityAndLiftingPartII on universal vector extensions and models that the Dependencies of this
layer list for 3.7.

### 3.9 Deep tails for every admissible slack

Setting as in the headline of 3.7(e). Let `γ = (γ_0, γ_∞)` be any pair of natural numbers such that
`grid(geo_v)` has gap `γ_v` at both ends (1.1(f), (g)); such pairs exist by 2.3(c). Let `deep_(b,γ)(j)`
be the condition of 1.1(h) with `γ_v` in place of `slack_v`; it is a Selmer condition by the same route.
Prove: there is `C`, depending on `γ`, such that `Tail(c, deep_(b,γ)(j), n, j)` holds for all `n > 0` and
all `j ≥ C·n`. The headline of 3.7(e) follows by taking `γ_v = slack_v`, which has the geometric gap by
2.3(c) (the index set of `b` is finite).

Route T2: 3.4–3.7 with `γ_v` in place of `slack_v` in 3.6(a). Two facts make this work. The tail
hypothesis reads only the geometric half of a condition: it asks for a tail side of the geometric
subgroup at each end (CrystalsAndSyntomicWindowsPartVI §3.7(a); OAI26lib,
SyntomicCohomology/Tail.lean: Tail). The construction uses the slack only through the gap of
`grid(geo_v)` (OAI26lib, OverconvergentLifts/Picture.lean: r, gap) and through `3γ_v < j`, which holds
eventually on fast ticks (3.4(c)); the arithmetic half of `BothGaps` is used only by Frobenius descent
(2.3(d)), which Layer 3 does not use. Written here; no declaration of the formal library states it.

**Checks.**
- The arithmetic and geometric grids at an end have the same gaps: the tangent lattice of `grid(geo_v)` is
  the `k̄[[u]]`-span of that of `grid(ar_v)` (2.2(e) and the naturality of 1.1(g)), and for a lattice
  `M·𝔽_p[[u]]^I` in `𝔽_p((u))^I` one has `M·k̄[[u]]^I ∩ 𝔽_p((u))^I = M·𝔽_p[[u]]^I`. So the admissible `γ_v`
  are exactly the numbers at least the least gap, `slack_v` is one of them, and 3.9 removes only the
  choice among them, not a restriction.

Status of 3.9: T2; written here.

*Needs:* 1.1, 2.2, 2.3, 3.4, 3.5, 3.6, 3.7; CrystalsAndSyntomicWindowsPartVI §1.1;
CrystalsAndSyntomicWindowsPartVI §3.7.

### Examples

- The zero family: every object of the construction is `0`, and the headline holds with every `C`.
- Correction of 3.5(b) at `p = 3`: the row `r` with `3r = 0` in `W_2` reduces to `0` in `W_1`.
- The fast filter: `n ≤ j` is eventual, `2ⁿ ≤ j` is not.

### Dependencies

3.4 uses 1.1, 2.2, 2.3; CrystalsAndSyntomicWindows §1.1 (its clauses (c), (h), (j) and (l): `GW`,
`L_f` with its operators, the order bound and supports, and `D`); CrystalsAndSyntomicWindows §1.2 (its
clause (a): finite projective algebras over good test rings, for (d));
CrystalsAndSyntomicWindowsPartIV §3.4 (its clause (e): packages, their laws and the first-order law
(N)); CrystalsAndSyntomicWindowsPartVI §2.2 (its clauses (a) and (f): probes and the local probes);
CrystalsAndSyntomicWindowsPartVI §2.3 (its clause (a): the lift torsor);
AbelianDualityAndLiftingPartII §1.1 (its clause (a): weak completions);
AbelianDualityAndLiftingPartII §1.2 (its clause (c): universal vector extensions);
AbelianDualityAndLiftingPartII §3.5 (its clause (e): models). 3.5 uses 2.2, 3.4;
CrystalsAndSyntomicWindows §1.1 (its clauses (f), (h) and (j)); CrystalsAndSyntomicWindowsPartVI §2.3
(its clause (c): `bot̄`). 3.6 uses 1.1 (its clause (g): the slack and the disks), 2.3, 3.4, 3.5;
CrystalsAndSyntomicWindows §1.1 (its clause (h)); CrystalsAndSyntomicWindowsPartIV §3.4 (its clause
(e)); CrystalsAndSyntomicWindowsPartVI §2.3. 3.7 uses 1.1 (its clauses (g) and (h): the disks and the
deep condition), 1.10, 2.2, 2.3, 3.4, 3.5, 3.6; CrystalsAndSyntomicWindows §1.1 (its clauses (i) and (k):
the returning elements of `L_f/pⁿ` and the tails of order `j`); CrystalsAndSyntomicWindowsPartVI §1.1
(its clause (g): conditions); CrystalsAndSyntomicWindowsPartVI §2.2 (its clause (f): the local probes);
CrystalsAndSyntomicWindowsPartVI §2.3 (`Q̄` and its maps); CrystalsAndSyntomicWindowsPartVI §3.6 (the tail
of order `j`, at its opening); CrystalsAndSyntomicWindowsPartVI §3.7 (the tail vectors, at its opening,
with tail sides and the tail hypothesis in its clause (a)); and, for the statement of 3.7(e), 1.10
(families), CrystalsAndSyntomicWindowsPartIV §3.4 (its clause (e): packages),
AbelianDualityAndLiftingPartII §1.2 (its clause (c)) and AbelianDualityAndLiftingPartII §3.5 (its
clause (e): models). 3.9 uses 1.1, 2.3, 3.4, 3.5, 3.6 and 3.7 (its route reruns 3.4–3.7 and quotes
3.4(c)), 2.2 (2.2(e), for its Check), CrystalsAndSyntomicWindowsPartVI §1.1 (its clause (g)) and
CrystalsAndSyntomicWindowsPartVI §3.7 (its clause (a)).

## Downstream consumers

- FunctionFieldLeadingTermsPartII uses 1.1 (clauses (a), (c)–(h)), 1.10, 2.2 (clauses (b), (c), (e),
  (f)), 2.3 (clauses (a)–(e)) and 3.9, with NeronModelsAndSemistableAbelianVarieties §2.11, which this
  roadmap adds, for the class of deep local conditions, their volumes and their killing bounds; Lang's
  theorem on disks (2.3(e)) enters its soundness of the deep conditions.
- FunctionFieldLeadingTermsPartIII uses 1.1(h) and 3.7(e) (and 3.9, which removes the need for a
  distinguished choice of the slack, its constant depending on the pair chosen): the deep conditions and
  the constant of their tails enter its input at `p`, joined there with the syntomic window comparison
  of CrystalsAndSyntomicWindowsPartVI.
- FunctionFieldLeadingTermsPartIV uses 3.7(e): the class of deep tails, with its closed term, is among
  the classes of its assembly.
- Through FunctionFieldLeadingTermsPartIII and FunctionFieldLeadingTermsPartIV the family reaches the
  finiteness of `Ш` and the leading-coefficient formula of DivisorClassesOnSurfacesOverFiniteFields.

## Scope and ownership

This roadmap owns the charts of `ℙ¹` at its two ends, the lift out of adic completions and the
bijectivity criterion onto `k[[X]]`, and the completed local rings at the ends of `ℙ¹_(𝔽_p)` in chart
coordinates (1.1(a)–(c)); joint families of ring maps, the pair ring with the matching relation, grids,
congruence cells, base paths, disks and the deep condition of a family (1.1(d)–(h)); families over a
window of a base (1.10); the cofinality, image and extension lemmas for complete filtrations of abelian
groups, congruence subgroups of points of a commutative group over any base, smooth lifting along
complete surjections of local rings, first-order realisation, the base-change lemma for tangent modules,
and grids over `k[[u]]` with levels, lattices, the sandwich, completeness and bijectivity on cells (2.2);
fixed and returning points, disks with their signals, Frobenius descent and Lang's theorem on disks
(2.3); Lang's theorem and Frobenius descent on congruence levels over `K[[u]]`, `K` finite (2.8); and the
construction at an end with the class of deep tails (3.4–3.7) and its form for every admissible slack
(3.9).

Families over a window (1.10) belong with TransferToTheTorus, whose subject is families over windows
and the transfer of the leading-term statement to the torus; they are stated here, in the generality of
any base and window, because 1.1(g), 1.1(h) and 3.7(e) are built on them. FunctionFieldLeadingTerms
§1.27 cites 1.10 for the notion (its clause (a)) and for the theorem (its clause (b): the unique
Cartesian arrows to the generic groups and the duality of the generic triple).

It adds one section to NeronModelsAndSemistableAbelianVarieties, §2.11 at the end of its Layer 2 (special
fibres and component groups): the congruence filtration of a smooth group scheme that need not be affine,
over a local noetherian ring complete for a nonunit, with the successive quotients `Lie(G) ⊗ (w^j)/(w^(j+i))`
and their naturality along local homomorphisms.

Stated by other roadmaps, cited and not restated:

- The rings `k̄`, `W`, `W_n`, the returning series `ℓ`, returning elements, the Lang property, `GW`, `G_c`,
  `L_f`, `L_c` with their operators, the order bound and supports, the tails of order `j`, the matrix
  `D`, finite projective algebras over test rings, and tangent bases: CrystalsAndSyntomicWindows
  §§1.1(a), 1.1(c), 1.1(f)–(l), 1.2(a) and 2.3(g).
- The congruence subgroup of a commutative group over `Spec K` and gluing along two quotients:
  CrystalsAndSyntomicWindowsPartIII §§2.2(a) and 2.2(c) (2.2(b) compares; 1.1(d) is the general form for
  any family of maps into local rings).
- Packages of a model, their laws and the first-order law (N): CrystalsAndSyntomicWindowsPartIV §3.4(e).
- Selmer conditions, probes, the local probes, the lift torsor modulo `pⁿ` with its maps, the tail
  vectors, tail sides, the tail hypothesis and the syntomic window comparison:
  CrystalsAndSyntomicWindowsPartVI §§1.1(g), 2.2(a), 2.2(f), 2.3, 3.6, 3.7(a) and 3.7(e).
- The line over `𝔽_p`, its torus window and ends, the Laurent rings and end maps, and Néron models over a
  base: NeronModelsAndHeights §§1.1(a), 1.1(b) and 2.2.
- The Lie bundle of a smooth group scheme, finite locally free and compatible with base change: the
  section that NeronModelsAndHeights adds to Layer 1 of NeronModelsAndSemistableAbelianVarieties.
- Commutative groups over a base with their points, transport and Cartesian arrows, projective abelian
  schemes, dual pairs, and tangent modules: AbelianDualityAndLifting, its Conventions and §§1.1(a),
  1.1(b) and 1.1(g).
- Weak completions relative to a subring, universal vector extensions and models:
  AbelianDualityAndLiftingPartII §§1.1(a), 1.2(c) and 3.5(e).
- Bases, places, windows and the completions `Ô_v`: DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1.
- The invariant-differential lattice of a Néron model: NeronModelsAndSemistableAbelianVarieties §1.11.
- Already in the libraries: adic completions and their universal property, the lifting of formally
  smooth algebras along adically complete quotients, completion of finite modules over noetherian rings,
  finite presentation and localisation, the pair ring as `QuadraticAlgebra R 0 w`, periodic points,
  Laurent series and the completion of `K(X)`, abelian groups as `ℤ`-modules, group objects of
  `CategoryTheory.Over` and their groups of points (Mathlib, named in the contracts below); the projective
  line over a ring with its charts and torus inclusion, the congruence subgroups of affine groups with
  their successive quotients, and complete separated filtrations with their tails and the graded-onto
  criterion, which 2.2(a) cites, with the completeness of adic filtrations of complete modules, which
  2.2(d) cites (Tau Ceti).

Comparisons, used by no route: AlgebraicCurves §5.7 (completions of a function field at every place, for
1.1(c)); ReductiveGroupsPartII §§RG2.0.3 and RG2.3.7 (congruence subgroups of smooth affine groups over the
integers of a local field, and Lang's theorem for smooth connected groups and their affine inverse
limits); HeightsRationalPointsAndObstructions §§1.15a and 1.15b (the formal identity chart of a smooth
commutative group over a complete discrete valuation ring); NeronModelsAndSemistableAbelianVarieties §2.6
(the elliptic reduction filtration) and NeronModelsAndSemistableAbelianVarietiesPartII §1.1 (pinching).
Not in this part: Selmer complexes and the window comparison (CrystalsAndSyntomicWindowsPartVI), the
crystal itself (CrystalsAndSyntomicWindowsPartIV), and the indices, volumes and killing bounds of deep
conditions (FunctionFieldLeadingTermsPartII).

## Exact supplier contracts

### From Mathlib

- `IsAdicComplete`, `AdicCompletion`, `AdicCompletion.evalₐ`, `IsAdicComplete.liftRingHom`
  (RingTheory/AdicCompletion/RingHom.lean: compatible ring maps into `S/𝔟ⁿ` glue to a ring map into the
  complete `S`; Algebra.lean for the evaluations), for 1.1(b).
- `surjective_of_mk_map_comp_surjective` (RingTheory/AdicCompletion/Functoriality.lean: a ring map from a
  precomplete ring that is onto modulo the image of the ideal, into a Hausdorff ring, is onto), for 1.1(b).
- `LaurentSeries.ratfuncAdicComplRingEquiv` (RingTheory/LaurentSeries.lean), a comparison for 1.1(c).
- `QuadraticAlgebra` (Algebra/QuadraticAlgebra/Defs.lean, with `ω² = a + bω`), the pair ring for `a = 0`,
  `b = w`; `DualNumber`.
- `Algebra.FormallySmooth.exists_mkₐ_comp_eq_of_isAdicComplete` (RingTheory/Smooth/AdicCompletion.lean:
  for `A` formally smooth over `R`, every map `A → S/𝔟` lifts to `S` when `S` is `𝔟`-adically complete),
  for 2.2(c), (d).
- `AdicCompletion.ofTensorProductEquivOfFiniteNoetherian` (RingTheory/AdicCompletion/AsTensorProduct.lean),
  for 2.2(d).
- `Module.FinitePresentation.exists_lift_of_isLocalizedModule` (Algebra/Module/FinitePresentation.lean) and
  `IsLocalization.Away`, for 2.2(f).
- `AddSubgroup.toIntSubmodule` (Algebra/Module/Submodule/Lattice.lean: the subgroups of an abelian group
  are its `ℤ`-submodules, as an order isomorphism) and `AddMonoidHom.toIntLinearMap`
  (Algebra/Module/LinearMap/Defs.lean: an additive map is `ℤ`-linear), for 2.2(a).
- `AlgebraicGeometry.SpecToEquivOfLocalRing` (AlgebraicGeometry/Stalk.lean: morphisms from the spectrum of
  a local ring are pairs of a point and a local homomorphism out of its stalk) and
  `AlgebraicGeometry.Scheme.fromSpecStalk`, for 1.1(c), (d), 2.2(c) and 2.8.
- `CategoryTheory.Over` with its cartesian monoidal structure, group objects `CategoryTheory.GrpObj` and
  `CategoryTheory.IsCommMonObj`, and the group of morphisms into a group object
  (CategoryTheory/Monoidal/Cartesian/Grp.lean), for 1.10 and for the statement of 2.8 in `Suggested.lean`.
- `AlgebraicGeometry.IsSeparated`, `AlgebraicGeometry.Smooth`, `AlgebraicGeometry.QuasiCompact`,
  `CategoryTheory.IsPullback`, `PowerSeries`, `LaurentSeries`, `LaurentPolynomial`,
  `Polynomial.toLaurent`, `IsFractionRing`, `AlgebraicClosure`, `IsAlgClosed`, `ZMod.pow_card`,
  `Function.periodicPts`, `Function.IsPeriodicPt.mul_const`, `WittVector`.

### From Tau Ceti

- `TauCeti.AlgebraicGeometry.projectiveLine`, `TauCeti.AlgebraicGeometry.projectiveLine.polynomialChartι`
  (the two charts, open immersions) and `TauCeti.AlgebraicGeometry.projectiveLine.torusInclusion` (the
  open, schematically dense torus chart, `Spec` of `Polynomial.toLaurent` followed by the chart of index
  `1`), for 1.1(a)–(c).
- `TauCeti.IsCompleteFiltration` (LinearAlgebra/Submodule/CompleteFiltration.lean: a filtration of a
  module by submodules, indexed by `ℕ`, that is decreasing, separated, and complete in the sense that
  every sequence with `x(n+1) − x(n) ∈ F(n)` for all `n` has a limit), with
  `TauCeti.IsCompleteFiltration.comp_add_right` (the tail `n ↦ F(n + d)` of a complete filtration is
  complete) and `TauCeti.IsCompleteFiltration.surjOn` (a linear map sending a complete filtration into a
  separated one, term by term, and onto on graded pieces maps `F(0)` onto `G(0)`), for 2.2(a) and every
  use of 2.2(a) (onto).
- `TauCeti.isCompleteFiltration_pow_smul_top` (RingTheory/AdicCompletion/CompleteFiltration.lean: for an
  `I`-adically complete module `M`, the filtration `n ↦ Iⁿ • M` is complete and separated), for the
  completeness clause of 2.2(d).
- Comparisons for NeronModelsAndSemistableAbelianVarieties §2.11: `TauCeti.HopfAlgebra.congruenceSubgroup`,
  `TauCeti.HopfAlgebra.iInf_congruenceSubgroup_pow_eq_bot` (`R` noetherian local, a proper ideal),
  `TauCeti.HopfAlgebra.congruenceCotangentHom_surjective_of_formallySmooth` and
  `TauCeti.HopfAlgebra.congruenceQuotientEquiv` (for an affine group and ideals `𝔧 ≤ 𝔦` with `𝔦² ≤ 𝔧`
  along which points lift, `G(R)_𝔦/G(R)_𝔧` is the group of linear maps from the cotangent space at the
  identity to `𝔦/𝔧`), in Algebra/AlgebraicGroup/CongruenceSubgroup.

### From TauCetiRoadmap.CrystalsAndSyntomicWindows

§1.1(a) (returning elements, `k̄`, the returning series `ℓ` and their description by coefficients in one
finite subfield), §1.1(c) (`GW`), §1.1(f)(ii) and §1.1(g) (the
Lang property of `x ↦ x − φ^d(x)` on `k̄` and `W_n`), §1.1(h) (`G_c`, `L_f`, reduction, `σ`, `δ_v`, the
end maps), §1.1(i) (`L_c` and the returning elements of `L_f/pⁿ`), §1.1(j) (the order bound and
supports), §1.1(k) (the tails of order `j`), §1.1(l) (the matrix `D`), §1.2(a) (a finite projective
algebra over a weakly complete ring, or a test ring, is one, and `p` stays regular under flat maps; so
`Pair(w)` and the dual numbers `F[ε]` over a good test ring are good test rings, for 3.4(d)), §2.3(g)
(tangent bases), each as stated there.

### From TauCetiRoadmap.CrystalsAndSyntomicWindowsPartIII

§2.2(c) (the congruence subgroup of a commutative group over `Spec K`), for the comparison clause of
2.2(b); §2.2(a) (gluing along two quotients), a comparison for 1.1(d).

### From TauCetiRoadmap.CrystalsAndSyntomicWindowsPartIV

§3.4(e): a package `c` of a model, with its group `Q(s)`, the maps `ins`, `red`, `pt`, `d`, `θ`, the
matrices `P`, `G_δ`, the local, reduction and naturality laws, the laws modulo `p` and the first-order law
(N); the tangent basis of `A` that it carries.

### From TauCetiRoadmap.CrystalsAndSyntomicWindowsPartVI

§1.1(g) (conditions on `A` at the two ends), §2.2(a) (probes and their maps), §2.2(f) (the lifts of the
torus: the local probes over `L_c`), §2.3 (`Q̄`, `M̄`, `ins̄`, the point map `point̄`, `liftP`, `d̄`, `θ̄`,
`bot̄` modulo `pⁿ`, with their naturality and the identities of the square), §3.6 (the tail of order `j`,
at its opening), §3.7 (the tail vectors of depth `j`, defined at its opening, which this roadmap calls
tail vectors of order `j`), §3.7(a) (tail sides and the tail hypothesis `Tail(c, d, n, j)`, which reads
only the geometric half of `d`), and §3.7(e) (the comparison whose hypothesis 3.7(e) here discharges).

### From TauCetiRoadmap.NeronModelsAndHeights

§1.1(a) (`𝔽_p[T, T⁻¹]`, `𝔽_p((T))`, the ends and the end maps `ι_v`), §1.1(b) (the base `Line_p`, its
torus window and its ends as places of degree one), §2.2(a) (Néron models of a commutative group over the
function field of a base, with their Cartesian arrows along the generic point), and the section it adds to
Layer 1 of NeronModelsAndSemistableAbelianVarieties, §1.13 there, on the Lie bundle of a smooth group
scheme (finite locally free and compatible with every base change), for 2.2(e), 2.2(f) and 2.8.

### From TauCetiRoadmap.AbelianDualityAndLifting

The Conventions (commutative groups over a base, sections over `S`-schemes, Cartesian arrows, projective
morphisms), §1.1(a) (groups over a base and abelian schemes; by its clause (a3) the projective abelian
schemes, those of 1.10, are its good projective commutative groups), §1.1(b) (pairings and dual pairs,
for 1.10), §1.1(g) (tangent modules, their module structure, the identification with
`Hom_R(s^*ω_G, R)`, semilinear maps along ring maps and the isomorphisms along Cartesian arrows).

### From TauCetiRoadmap.AbelianDualityAndLiftingPartII

§1.1(a) (weak completions relative to a subring, the fleet ring being `K(W^I)†`), §1.2(c) (universal
vector extensions), §3.5(e) (models over a reduction at `p`).

### From TauCetiRoadmap.DivisorClassesOnSurfacesOverFiniteFieldsPartIII

§1.1: bases (clause (a)), places with their discrete valuation rings `O_v` and the complete discrete
valuation rings `Ô_v` with `loc_v : K → K_v` (clause (b)), and windows (clause (c)), for 1.1 and 1.10.

### From TauCetiRoadmap.NeronModelsAndSemistableAbelianVarieties

§1.11 (the invariant-differential lattice of a Néron model, finite projective), for 1.1(g); and §2.11, the
congruence filtration of a smooth group scheme, which this roadmap adds at the end of Layer 2 (special
fibres and component groups): for `R` local noetherian and `w`-adically complete for a nonunit `w`, `G` a
smooth separated group scheme over `R` and `G_j` its points trivial modulo `w^j`, (i) reduction
`G(R) → G(R/w^j)` is onto; (ii) the `G_j` form a separated complete filtration (for `G` separated and `R`
local and `w`-adically complete); (iii) `G_j/G_(j+i) ≅ Lie(G) ⊗_R (w^j)/(w^(j+i))` for `1 ≤ i ≤ j`, with
the ideal form for `𝔧 ⊆ 𝔦` with `𝔦² ⊆ 𝔧`; (iv) integers invertible in `R` act bijectively on `G_1` for
commutative `G`; (v) the isomorphisms of (iii), induced by `x ↦ (x* − ε)|_(𝔦_e)`, are natural along
local homomorphisms. 2.2(d) uses (ii), and 2.8 uses (ii), (iii) and (v).

## References

- [OAI26lib] OpenAI, *Formal library accompanying the OpenAI Math Release preprints*, folder `lean/OAI`
  of the repository github.com/openai/math, 2026, at commit 25d68c0 (Apache License 2.0). Machine-written
  and not refereed; read as text, nothing built. Files and declarations as cited in the sections: the
  file DualAbelianFamily.lean and the folders AbelianVarieties, GlobalFunctionFields, SelmerFiltrations,
  CoherentSheaves, LieAlgebras, SelmerComplexes, OverconvergentLifts, LaurentSeries, SyntomicCohomology and
  Assembly of `lean/OAI/AlgebraicGeometry/FunctionFieldBSD`.
- [OAI26TCD] OpenAI, *The Tate conjecture for divisors in positive characteristic*, OpenAI Math Release
  preprint, December 19, 2026 edition; not peer reviewed. §13.2.2, proof of Lemma 13.7, p. 67 (Lang's
  theorem applied to connected groups over a finite field, citing S. Lang, *Algebraic groups over finite
  fields*, Amer. J. Math. 78 (1956), Theorem 1), cited for the remarks on Lang's theorem in 2.3 and 2.8.
