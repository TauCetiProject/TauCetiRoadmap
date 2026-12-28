# Roadmap: crystals and syntomic windows, part III: weak universality, points near zero and the weak logarithm

**Summary.** The result this roadmap serves is the finiteness of the Tate–Shafarevich group and the
rank and leading-coefficient formula of Birch and Swinnerton-Dyer for abelian varieties over global
function fields, which DivisorClassesOnSurfacesOverFiniteFields states given named inputs; one of
those inputs, that the formula follows once one primary part of `Ш` is finite, has a formal proof
whose step at the characteristic rests on the crystal of a universal vector extension and its
syntomic window comparison, which CrystalsAndSyntomicWindowsPartIV, CrystalsAndSyntomicWindowsPartV
and CrystalsAndSyntomicWindowsPartVI build from this part and FunctionFieldLeadingTermsPartIV applies.
This third part proves that a universal vector extension stays universal on weakly complete test
rings, studies the points of a group near zero, and constructs the weak logarithm.

Throughout, `p` is a natural number, rings are commutative, and a commutative group `G` over `Spec K`
is given by its groups of points `G(s)` over ring maps `s : K → R`. A ring is weakly complete at `p`
when it is `p`-adically separated and every series `Σ pⁿ xₙ` whose terms grow at most linearly in
degree has a sum; a test ring is a weakly complete ring in which `p` is zero or a nonzerodivisor. The
headline theorems are these.

- *Weak universality.* Let `K` be a quotient of the weak completion of a ring of finite type over `ℤ`,
  `A` an abelian scheme over `K` with a universal vector extension `E → A` of rank `n`, `R` a test ring
  at `p` and `s : K → R`. Then every normalised cocycle defined only on test rings under `R` has exactly
  one splitting on `E`, and every natural function of two points of `A` with values in test rings is
  constant. The same holds over every base ring `K`.
- *Points near zero.* Let `G` have a tangent basis indexed by `I` and `a ∈ R` with `a² = 0`. The points
  of `G(s)` that die modulo `a` are exactly the tiny points `tiny_a(v)`, the images under `ε ↦ a` of
  the points over `R[ε]` that reduce to `0` with tangent coordinates `v`, and `tiny_a(v) = tiny_a(w)`
  exactly when `a·v = a·w`; so the congruence subgroup at `aR` is `(aR)^I`.
- *The weak logarithm.* Let `p` be prime, `G` a group with a tangent basis indexed by `I` whose points
  lift along surjections of weakly complete rings with kernel in `p` times the ring, `R` a test ring
  at `p`, and `x ∈ G(s)` a point that dies modulo `p`. There is exactly one `v ∈ (pR)^I` such that
  for every `m ≥ 0` the image of `p^(m+1)·x` modulo `p^(2m+2)` is the tiny point `tiny_(p^(m+1))(v)`;
  it is additive and natural in ring maps, `p = 2` included, with no radius and no estimate.

AbelianDualityAndLiftingPartII gives weak completions and universal vector extensions in cocycle
form; CrystalsAndSyntomicWindows gives testers, lifting of points and tangent bases;
CrystalsAndSyntomicWindowsPartII gives the logarithmic derivative; AdicSpacesPartIV receives a
comparison of algebraic and weakly complete Čech cochains; HeightsRationalPointsAndObstructions gives
the formal logarithm, with which the weak logarithm is compared.

## How to read the build

Layer 1 below proves weak universality: probes of an abelian scheme, transitions and the
H¹-surjectivity of probes at dagger-finite bases and over test rings, splittings and the vanishing of
functions (1.1), and the passage to every base ring (1.5). Layer 2 glues points along two quotients
and studies points near zero of a group with a tangent basis: jets, tiny points, congruence subgroups,
first-order parts and the logarithmic derivative (2.2). Layer 3 gives coordinates of universal vector
extensions (3.3) and characterises their existence (3.6). Layer 4 constructs the weak logarithm
through moments, arcs and interpolation (4.4) and records the hypotheses its two elementary steps
really use (4.7). Layers 1, 2 and 3 are independent of each other; Layer 4 uses Layers 2 and 3.

## Conventions

- **Rings and universes.** Rings are commutative with `1` and lie in one universe. The formal library
  OAI26lib works in universe `0` (rings in `Type`, `Scheme.{0}`), so where a statement is said to be
  proved in the collection's Lean development, the universe-`0` case is meant. Of the collection's
  statements this roadmap says only that Lean accepts a proof, by the repository's own account;
  nothing was built for it.
- **The natural number `p`.** `p ∈ ℕ` is arbitrary unless a statement says it is prime: the prime is
  assumed in 3.3(c), 4.4(b), 4.4(c) and the existence clause of 4.4(f), and `p` is odd in the
  Comparison of 4.4. *Weakly complete at `p`*, the
  *dagger ring* `A†` (the weak completion of `A` at `p` relative to the image of `ℤ`), *test ring at `p`*
  (weakly complete, with `p = 0` or `p` a nonzerodivisor) and *dagger-finite at `p`* (a quotient of `B†`
  for `B` of finite type over `ℤ`) are those of AbelianDualityAndLiftingPartII §1.1(a); the Lean file
  writes weak completeness and test rings out as `IsWeaklyComplete` and `IsTestRing` (not Tau Ceti's
  `TauCeti.IsTestRing`, another notion). Two facts on dagger rings are used throughout, for every `p`: `A†` is weakly complete at `p`, and every ring map
  from `A` to a ring weakly complete at `p` extends in exactly one way to `A†`. They are clause (a) of
  the section on weak completeness relative to a subring that AbelianDualityAndLiftingPartII adds to
  AdicSpacesPartIV Layer F1, which also gives, for every `p`, `A†/pⁿA† = A/pⁿA`, that `p` is a
  nonzerodivisor of `A†` when it is one of `A`, and that `1 − pr` is a unit for every element `r` of a
  ring weakly complete at `p`, so that `p` lies in its Jacobson radical. A *good test ring at
  `p`* is a ring weakly complete at `p` in which `p` is a nonzerodivisor.
- **Groups given by their points.** `K` is a base ring. A commutative group `G` over `Spec K` is the
  notion of the Conventions of AbelianDualityAndLifting, whose §1.1(a) treats these groups: a commutative
  group object over `Spec K` that is separated and of finite type over `Spec K`, so a scheme with a
  commutative group law on its set `G(s)` of points over every ring map `s : K → R`, natural in ring
  maps; a ring map `φ : R → T` induces the homomorphism `G(φ) : G(s) → G(φ∘s)`. An abelian scheme is
  such a group that is smooth and projective over `K` with geometrically connected fibres, as in the
  Conventions of AbelianDualityAndLiftingPartII: the good projective commutative groups of
  AbelianDualityAndLifting, which its §1.1(a) identifies with the projective abelian schemes. The tangent
  module `Tan_s G` is the group of points over `R[ε]` (base map `K → R → R[ε]`) that reduce to `0`
  under `ε ↦ 0`, an `R`-module through `ε ↦ rε` (AbelianDualityAndLifting §1.1(g)). A *tangent basis*
  of `G` indexed by a set `I` is a family of `R`-linear isomorphisms `Tan_s G ≅ R^I`, natural in `R`
  (CrystalsAndSyntomicWindows §2.3(g)); coordinates of a universal vector extension are defined there
  too. A vector extension `U = (E, q, i)` of `A` of rank `n` has projection `q : E → A` and injective
  natural homomorphisms `i : Tⁿ → E(·)` onto the kernel of `q`; universality for a class of rings and
  universal vector extensions are those of AbelianDualityAndLiftingPartII §§1.2(b) and 1.2(c).
  Homomorphisms of fibres `f : (A, s) → (B, t)` are the homomorphisms over two bases of
  AbelianDualityAndLiftingPartII §1.1(c).
- **Generality of Layer 2 and of the weak logarithm.** The statements of 2.2, of 4.4(a)–(c), (e), (f),
  (g)(i)–(ii) and of 4.7, with their routes, use neither separatedness nor finite type of `G`: the gluing
  of 2.2(a) holds for every scheme, the logarithmic derivative of 2.2(f) is given by the same formula
  `G(e_δ)(x) − G(c)(x)` for every group object, and nothing else in them uses either. They hold for every
  commutative group object of Mathlib's `CategoryTheory.Over` `Spec K` (`CategoryTheory.GrpObj` with
  `CategoryTheory.IsCommMonObj`) with a tangent basis, and the Lean file states 2.2(c) and 4.4(f) at that
  generality. Its points over a ring `R` under `K` are the morphisms `Spec R → G` over `Spec K`
  (`Points`), a ring map `φ` under `K` acts by composition with `Spec φ` (`Points.map`), and the group
  law is written multiplicatively there.
- **Notation.** For `a ∈ R` and `v ∈ R^I`, `a·v` is the coordinatewise product and, for `φ : R → T`,
  `φ∘v` the image family; *`a` divides `v`* means that `a` divides every `v_i`. `R[ε]` is the ring of
  dual numbers, `c : R → R[ε]` the inclusion and `ε ↦ 0` the reduction; for `a ∈ R` with `a² = 0`,
  `ev_a : R[ε] → R`, `x + yε ↦ x + ya`, is a ring map (Mathlib `DualNumber.lift`). The symbols `jet`,
  `tiny_a` (2.2(b)) and `cLog_δ` (2.2(f)) are this roadmap's notation, defined where they first appear.
  `jet` here is a point of a group over `R[ε]`; the jets of formally smooth algebras in
  CrystalsAndSyntomicWindows §1.2(e) are another notion.
- **Probes.** A *probe of an abelian scheme* (1.1(a)) is an affine smooth cover of the abelian scheme;
  the word is always qualified so, the family using "probe" for other objects in later parts.
- **Routes and statuses.** A route marked T1 is complete from Mathlib, the pinned Tau Ceti, the cited
  sections of other roadmaps and earlier sections, every side condition written out. A route marked T2
  states the result exactly and outlines the formal library's route step by step, the side conditions
  being the library's. The routes of 1.5, 3.6 and 4.7 are written here and are complete in the T1 sense,
  given the sections they cite. T1 routes prove the statements for the objects of the cited roadmaps.
- **The family's suppliers.** AbelianDualityAndLifting, AbelianDualityAndLiftingPartII,
  CrystalsAndSyntomicWindows and CrystalsAndSyntomicWindowsPartII are cited by the family's common
  numbering: the family's `§N(x)` of such a roadmap is its section with minor id `N` and clause letter
  `x` (CrystalsAndSyntomicWindows §§1.1(e), 1.1(f)(i), 1.2(d), 1.2(h), 1.2(i), 1.6, 2.3(a), 2.3(e),
  2.3(f), 2.3(g); CrystalsAndSyntomicWindowsPartII §1.1(c)–(e); AbelianDualityAndLiftingPartII
  §§1.1(a)–(d), 1.2(b), 1.2(c), 3.5(e); AbelianDualityAndLifting §1.1(a), (g)). The additions those plans
  make to roadmaps on main are cited by the section they add.
- **Numbering.** The sections follow the family's common numbering: Layer `k` holds the family's `§k` of
  this part as section `k.k`, its clause letters kept: 1.1 (`§1`), 2.2 (`§2`), 3.3 (`§3`) and 4.4 (`§4`),
  so that the family's `§2(c)` is 2.2(c) and its `§4(f)` is 4.4(f). The sections 1.5, 3.6 and 4.7 are
  general forms stated beside 1.1, 3.3 and 4.4, whose statements stay targets.
- **Locators.** OAI26lib locators name a file and declarations, the path relative to the folder
  `lean/OAI/AlgebraicGeometry/FunctionFieldBSD` of the repository at the commit the references give,
  except paths beginning with `NumberTheory/`, which are relative to `lean/OAI`.
- **Acceptance test.** The Lean file states, against the pinned libraries, the theorem on tiny points
  (2.2(c): `TangentBasis.isTrivialMod_iff_exists_tiny` and `TangentBasis.tiny_eq_tiny_iff`) and the
  weak logarithm (4.4(f): existence `TangentBasis.exists_isWeakLog`, uniqueness
  `TangentBasis.IsWeakLog.unique`, additivity `TangentBasis.IsWeakLog.mul` and naturality
  `TangentBasis.IsWeakLog.map`), for commutative group objects of `Over (Spec K)` with a tangent basis
  (`TangentBasis`, 2.2(b)), with the definitions these statements need: `Points`, `Points.map`,
  `dualMap`, `scaleEps`, `evalEps`, `TangentBasis.tiny` (2.2(b)), `IsTrivialMod` (2.2(c)),
  `IsWeaklyComplete`, `IsTestRing` (above), `IsArcLiftable` (4.4(d)) and `TangentBasis.IsWeakLog`
  (4.4(a)). Weak universality (1.1, 1.5) speaks of universal vector extensions in cocycle form, which
  neither Mathlib nor Tau Ceti has at the pins, so it is not stated there.

**Checks.**

- The convention for jets and tiny points on `𝔾_m` over `ℤ`, with the tangent basis `1 + εr ↦ r`:
  `jet(v) = 1 + vε` and `tiny_a(v) = 1 + a·v`. Over `ℤ/4` with `a = 2`, `tiny_2(0) = 1` and
  `tiny_2(1) = 3`, the two units, both `≡ 1` modulo `2`; additivity uses `a² = 0`:
  `(1 + 2v)(1 + 2w) = 1 + 2(v + w) + 4vw = 1 + 2(v + w)` in `ℤ/4`.
- The normalisation of the weak logarithm, on `𝔾_m` over `ℤ_3` with the same basis and `x = 4`: modulo
  `81`, `4⁹ = 262144 = 3236·81 + 28 ≡ 28 = 1 + 9·3`, so for `m = 1` (`d = 9`) the defining congruence
  `p^(m+1)·x = tiny_d(v)` forces `v ≡ 3` modulo `9`, the class of `log(4) = log(1 + 3)`. The rescaled
  candidate `3v` fails it: `1 + 9·(3v) ≡ 1 + 81 ≡ 1`, not `28`, modulo `81`.

## Layer 1: Weak universality of universal vector extensions

### 1.1 Weak universality on test rings

For every natural number `p`, every ring `K` dagger-finite at `p`, every commutative group `A` over
`Spec K`, every universal vector extension `U = (E, q, i)` of `A` of rank `n`
(AbelianDualityAndLiftingPartII §§1.2(b) and 1.2(c)), every test ring `R` at `p` and every ring map
`s : K → R`, prove that `U` is universal for the test rings at `p` over `s`, in the sense of
AbelianDualityAndLiftingPartII §1.2(c). For a class `𝒯` of rings the notion reads as follows. An
object is a ring `T` of `𝒯` with a ring map `i : R → T`; a morphism `φ : (T, i) → (D, j)` is a ring map
with `φ∘i = j`.

- (1) *Splitting.* A *normalised cocycle* `c` assigns to every morphism `φ : (T, i) → (D, j)` and every
  `x ∈ A(i∘s)` an element `c(φ; x) ∈ D`, with `c(φ; 0) = 0` and
  `c(ψ∘φ; x) = ψ(c(φ; x)) + c(ψ; A(φ)x)` for composable `φ`, `ψ`. A *splitting* of `c` assigns to every
  object and every `z ∈ E(i∘s)` an element `f(z) ∈ T` with `f(0) = 0`,
  `f(z + i(r·v)) = f(z) + r·f(i(v))` for `r ∈ T` and `v ∈ Tⁿ`, and `f(E(φ)z) = φ(f(z)) + c(φ; q z)` for
  every morphism `φ`. Every normalised cocycle has a splitting.
- (2) *Uniqueness.* Two splittings of one normalised cocycle are equal.
- (3) *Rigidity.* If `g` assigns to every object and all `x, y ∈ A(i∘s)` an element `g(x, y) ∈ T` with
  `g(A(φ)x, A(φ)y) = φ(g(x, y))` for every morphism `φ`, then `g(x, y) = g(0, 0)` for all `x`, `y`.

The definition of a universal vector extension asks (1)–(3) for the class of all rings over every
`s : K → T`, and that `A` be an abelian scheme of relative dimension `n` and `E` smooth. The theorem
gives (1)–(3) for the class of test rings at `p`: the cocycles and the functions need be defined on test
rings only. `p` need not be prime and nothing is asked of `p` in `K`. In the formal library the
statement is a class with this one field, and its instance takes no class argument; the theorem is
proved in the collection's Lean development, with a closed term at the assembly (OAI26lib,
WeakCompletion/WeakUniversality.lean: WeakUniversality; WeakCompletion/WeakUniversalityProof.lean:
weakUniversality; Assembly/BirchSwinnertonDyer.lean: WeakUniversality.functionBSD; the notions:
InfinitesimalLifting/UVE.lean: Cocy, UVE; WeakCompletion/Defs.lean: WC, WTest, DagFinite). Status: the
theorem and its steps (a)–(g) are T2. The steps, in the order their dependencies force:

**(a) Probes of an abelian scheme.** A *probe* of an abelian scheme `A` over `K` is an affine scheme
`P = Spec B` with a morphism `π : P → A` that is affine (automatic, `A` being separated over `Spec K`),
smooth, with geometrically connected fibres, and through which every morphism `Spec T → A`, `T` a ring,
factors. Its *base map* is the structure map `K → B`; a ring map `x : B → T` is a `T`-point of `P`,
lying over the point `π∘x` of `A`. Prove: every abelian scheme over `K` has a probe; the base map of a
probe is flat and Taylor-good (CrystalsAndSyntomicWindows §1.2(h): smooth, with a ring retraction
`B → K`, and `B ⊗_K k` a domain for every field `k` over `K`); and for two probes `P`, `Q` of `A` there is
a probe with maps to `P` and `Q` forming a fibre square over `A`, written `P ×_A Q`. Route (T2): `A` is
projective over `K`, closed in `ℙ^ι_K` for a finite set `ι`, so the coordinates `x_j` are sections of
the restriction of `O(1)` to `A` whose non-vanishing loci are affine (closed in the standard charts) and
cover `A`. Jouanolou's device (the section on it that CrystalsAndSyntomicWindows adds at the end of
SchemeAndStackFoundations Layer 4, applied as in CrystalsAndSyntomicWindows §1.2(i)) then gives an
affine `Y` with `Y → A` a torsor under a vector bundle, Zariski-locally on `A` an affine space, through
which every morphism from an affine scheme factors; `Y` is a probe. The
retraction `B → K` is a lift of the zero section (the torsor is trivial over the affine `Spec K`); for a
field `k` over `K`, `Y_k` is smooth over `k`, connected (it maps openly onto the connected `A_k` with
connected fibres) and has a rational point, hence is geometrically integral (SchemeAndStackFoundations
§0.8, *rational_point_component*), so `B ⊗_K k` is a domain. `P ×_A Q` is affine because it is closed in
`P ×_K Q`, `A` being separated, and the factorisation property passes to it. (OAI26lib,
WeakCompletion/Probe.lean: Probe, good, flat, nonempty, Product;
NumberTheory/Transcendence/PeriodRelations/LocalMotives/Pair/AffineLift.lean: exists_space.)

**(b) Transitions.** Fix a probe `P = Spec B` of `A`, a class `𝒯` and `s : K → R`. A *matched pair*
over an object `(T, i)` is a pair of ring maps `x, y : B → T` whose restrictions to `K` are `i∘s` and
with `π∘x = π∘y`. A *transition* assigns to every matched pair an element `a(x, y) ∈ T` with
`a(φ∘x, φ∘y) = φ(a(x, y))` for every morphism `φ`; it is a *cocycle* if `a(x, z) = a(x, y) + a(y, z)`
whenever `(x, y)` and `(y, z)` are matched. A *scalar* assigns to every `x : B → T` over `i∘s` an
element `b(x) ∈ T` with `b(φ∘x) = φ(b(x))`. `P` is *H¹-surjective for `𝒯` over `s`* if every cocycle
transition `c` on `𝒯` is `c(x, y) = a(x, y) + b(y) − b(x)` with `a` a cocycle transition on the class of
all rings and `b` a scalar on `𝒯`. (OAI26lib, WeakCompletion/Relation.lean: Match, Transition, Scalar,
Cocycle, H1Surj.)

**(c) Dagger-finite bases.** If `R` is dagger-finite at `p` and `s : K → R`, prove that every probe of
`A` is H¹-surjective for the rings weakly complete at `p` over `s`. Route (T2). Let `Alg = R ⊗_K B` be
the ring of a tester of `s` and the base map (CrystalsAndSyntomicWindows §1.2(d)); it is smooth over
`R`, hence of finite type, so `Alg†` is dagger-finite (AbelianDualityAndLiftingPartII §1.1(a)).
`X = A ×_K Spec R` is closed in `Spec R × ℙ^ι` for a finite set `ι` (projectivity is stable under base
change); every morphism from an affine scheme to `X` factors through the map `u : Spec Alg → X` induced
by `π`; the preimages in `X` of the standard charts of `ℙ^ι` are affine and their inclusions lift
through `u` (chart sections). Matched pairs over `(T, i)` are the pairs of `T`-points of `Spec Alg`
with one image in `X`, so a cocycle transition on weakly complete rings is a natural additive function
of such pairs; along the chart sections it becomes a chart 1-cocycle on `X` for weakly complete rings
in the sense of AdicSpacesPartIV §F1.19, the comparison of algebraic and weakly complete Čech cochains
on projective schemes over dagger-finite rings (summarised under the supplier contracts below), which
is applied in four places. On `X`, its clause (i) writes the cocycle as
`a(x; i, j) + b(x; j) − b(x; i)` with `a` a chart 1-cocycle for all rings and `b` a local function for
weakly complete rings; composed with the chart sections this gives a local function `r` on `Spec Alg`
(mapped to `ℙ^ι` through `u`) for weakly complete rings, with `a(u∘y; i, j) = r(y; j) − r(y; i)` and
`c(y, z) = r(z; i) − r(y; i)`. On the affine `Spec Alg`, clause (ii) of AdicSpacesPartIV §F1.19 (the
sheaf property and the vanishing of the first cohomology of the structure sheaf of an affine scheme on
the chart cover, Tau Ceti `AlgebraicGeometry.Scheme.Modules.homologyCechComplexIsoCohomology`
and `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomologyOn_succ_of_isAffineOpen`) writes the
pull-back of `a` as `b′(y; j) − b′(y; i)` with `b′` a local function for all rings. For a ring `T` and
`T`-points `y`, `z` of `Spec Alg` with one image in `X`, the differences `b′(z∘x; i) − b′(y∘x; i)`, `x` a
point of `Spec T`, form a compatible local function for all rings on `Spec T` (mapped to `ℙ^ι` through
`u∘y`), which clause (ii) makes the values of one element `d(y, z) ∈ T`, natural in `T` and additive.
On `Spec(Alg†)`, closed in `Spec(Alg†) × ℙ^ι`, `r − b′` is a compatible local function for weakly
complete rings; clause (i) makes it agree with a compatible local function for all rings, given by
clause (ii) by one element of `Alg†`, whose images under the maps `Alg† → T` attached to the points of
`Spec Alg` over weakly complete `T` (CrystalsAndSyntomicWindows §1.2(d)) form a function `f` with
`f(y) = r(y; i) − b′(y; i)`. Hence `c(y, z) = d(y, z) + f(z) − f(y)` with `d` additive and defined on all
rings, the form of (b). Equalities in a ring `T` are tested after the ring maps from `T` to the
localisations at its maximal ideals, in which the point lies in one chart; in a weakly complete `T`
they are tested after the maps to the dagger rings of the localisations of the quotients `T/pᵐ` at
their maximal ideals, each of which gives back the localisation modulo `pᵐ` (`A†/pᵐA† = A/pᵐA`, clause (a)
of the section on weak completeness relative to a subring that AbelianDualityAndLiftingPartII adds to
AdicSpacesPartIV Layer F1), `T` being `p`-adically separated. (OAI26lib, WeakCompletion/Discrepancy.lean:
detect, detect_weak, Theorem.weak_glue,
Discrepancy, Sections, Primitive, exists_primitive, realize, algebraize; WeakCompletion/H1.lean: h1;
NumberTheory/Transcendence/Geo/Proj/BaseChange.lean: IsProjective.of_isPullback;
WeakCompletion/Noetherian.lean: DagFinite.daggerRing_of_ft.)

**(d) Descent of the base.** Let `K` be dagger-finite at `p`, `R` a test ring at `p`, `s : K → R`, and
`P` a probe that is H¹-surjective for the weakly complete rings over `s′` for every dagger-finite ring
`B′` and every `s′ : K → B′`. Prove that `P` is H¹-surjective for the test rings over `s`. Route (T2):
the test ring `W` of a tester of `s` and the base map of `P ×_A P` is a test ring
(CrystalsAndSyntomicWindows §1.2(d), the base map being flat) and carries the universal matched pair; a
cocycle transition `c` on test rings is determined by its value `w ∈ W` there. By
CrystalsAndSyntomicWindows §1.2(h)(ii), `w` is the image of an element `w′` of the test ring of a tester
over a dagger-finite `B′`, with `s′ : K → B′` and an injective `ρ : B′ → R`, `ρ∘s′ = s`. By the universal
property of testers `w′` defines a transition `c′` on the weakly complete rings over `s′`, and `c′` is a
cocycle: the cocycle identity is an identity in the test ring of a tester of the triple fibre product
over `B′`, which injects into a test ring over `R` (CrystalsAndSyntomicWindows §1.2(h)(i)), where it
holds because `c` is a cocycle. The hypothesis writes `c′ = a + (b(y) − b(x))`, and restriction along `ρ`
does the same for `c`. (OAI26lib, WeakCompletion/H1Descend.lean: transition, reflect, h1_descend.)

**(e) Splitting.** Let `R` be a test ring at `p`, `s : K → R`, `P` a probe that is H¹-surjective for the
test rings over `s`, and `c` a normalised cocycle on test rings. Prove that `c` has a splitting. Route
(T2): a tester gives, for every `x : B → T` over `i∘s`, an element `g(x) ∈ T` with
`g(φ∘x) = φ(g(x)) + c(φ; π x)` (the value of `c` along the map from the tester's test ring, at its
universal point). On matched pairs `g(y) − g(x)` is a cocycle transition, so
`g(y) − g(x) = a(x, y) + b(y) − b(x)` as in (b), and `g′ = g − b` has `g′(y) − g′(x) = a(x, y)` with `a`
defined on all rings. Choose a lift `ℓ(z)` to `P` of every point `z` of `A` over every ring. Then
`c′(φ; z) = a(φ∘ℓ(z), ℓ(A(φ)z)) − a(φ∘ℓ(0), ℓ(0))` is a normalised cocycle on all rings; the
universality of `U` gives its splitting `f`, and `z ↦ g′(ℓ(q z)) − g′(ℓ(0)) − f(z)` is a splitting of
`c`. (OAI26lib, WeakCompletion/Split.lean: Triv, exists_triv, algebraize, pickCocy, split.)

**(f) Functions on `E`.** A *function on `E` for `𝒯` over `s`* is a splitting of the zero cocycle:
elements `f(z) ∈ T`, natural in `(T, i)`, with `f(0) = 0` and affine along vectors as in (1). Prove:
(i) over a test ring `R`, a function on `E` for the test rings extends to one for the weakly complete
rings; (ii) a function on `E` for the weakly complete rings vanishes on every `T` in which a power of
`p` is `0`; (iii) over a test ring `R`, a function on `E` for the test rings is `0`. Route (T2): (i) the
value at a point of `E` over the universal point of a tester of the base map of `P`, transported along
the unique map from the tester's test ring and corrected affinely along vectors; it does not depend on
the choices, by a tester for `P ×_A P`. (ii) A ring in which a power of `p` is `0` is weakly complete,
and so is every ring over it; over such a `T` the function is one for all rings, and it is `0` by the
uniqueness of splittings in the definition of `U`. (iii) For a test ring `T` the element `f(z)` dies in
every `T/pᵐ` by (i), (ii) and naturality, and `T` is `p`-adically separated. Consequences: two splittings
of one cocycle differ by a function on `E`, which gives (2); a natural `T`-valued function `h` of one
point of `A` is constant, because `h∘q − h(0)` is a function on `E` (constant along vectors) and `q` is
onto on points; applied to each variable of `g`, over the base `(T, i∘s)` with the other point fixed,
this gives (3). (OAI26lib, WeakCompletion/Unique.lean: FunctionOn, add, extend, wc_nil, eq_zero_nil,
eq_zero, split_unique, constant.)

**(g) Assembly.** For `K` dagger-finite and `R` a test ring: (c) at every dagger-finite base and (d)
make every probe H¹-surjective for the test rings over `s`; (a) gives a probe; (e) gives (1), and (f)
gives (2) and (3). (OAI26lib, WeakCompletion/Unique.lean: universal.)

**Checks.**

- If `c` is the restriction to test rings of a normalised cocycle on all rings, the restriction of its
  splitting is a splitting on test rings, and (2) says it is the only one.
- At `p = 0` every ring is weakly complete (`⋂ 0ⁿA = 0` and `x₀` sums every sequence) with `p = 0`, so
  every ring is a test ring, a ring dagger-finite at `0` is one of finite type over `ℤ` (the weak
  completion at `0` changes nothing), and (1)–(3) are the definition of a universal vector extension
  over `s`.
- For `A = Spec K` (rank `n = 0`, `E = A`), `P = Spec K` is a probe; the only point is `0`, so every
  normalised cocycle is `0`, its only splitting is `0`, and every `g` is constant. For `K ≠ 0`, an abelian
  scheme of positive relative dimension is not a probe of itself: it is proper of positive dimension over
  `K`, not affine.

*Needs:* AbelianDualityAndLifting 1.1 (groups over a base and abelian schemes);
AbelianDualityAndLiftingPartII 1.1 (dagger-finite rings and their dagger rings);
AbelianDualityAndLiftingPartII 1.2 (universal vector extensions); CrystalsAndSyntomicWindows 1.2 (testers,
descent to dagger-finite rings, lifting of points); SchemeAndStackFoundations §0.8;
SchemeAndStackFoundations Layer 4 (its section on Jouanolou's device, which CrystalsAndSyntomicWindows
adds); AdicSpacesPartIV §F1.19 (algebraic and weakly complete Čech cochains on projective schemes over
dagger-finite rings); AdicSpacesPartIV Layer F1 (its section on weak completeness relative to a subring,
which AbelianDualityAndLiftingPartII adds); Tau Ceti
`AlgebraicGeometry.Scheme.Modules.homologyCechComplexIsoCohomology`,
`AlgebraicGeometry.Scheme.Modules.subsingleton_cohomologyOn_succ_of_isAffineOpen`.

### 1.5 Weak universality over every base ring

For every natural number `p`, every ring `K`, every abelian scheme `A` over `Spec K` with a universal
vector extension `U` of rank `n`, every test ring `R` at `p` and every `s : K → R`, prove that `U` is
universal for the test rings at `p` over `s`. Theorem 1.1 is the case `K` dagger-finite at `p`, and
follows from this statement; the dagger-finiteness enters the route of 1.1 only in step (d), to find a
dagger-finite subring of `R` containing `s(K)`.

Route, written here. (1) *Spreading out.* `K` is the filtered union of its finitely generated subrings
`K_λ`, so `Spec K` is the limit of the `Spec K_λ` with affine transition maps. `A` is of finite
presentation over `K` (smooth and proper); it descends, with its closed immersion into `ℙ^N_K`, its
unit, inverse and multiplication and the identities among them (associativity, commutativity, unit),
to a scheme `A_λ` over some `K_λ`, and after enlarging `λ` the closed immersion, smoothness and
properness descend too (SchemeAndStackFoundations §0.9, *finite_presentation_limits*). (2) *Connected
fibres.* The fibres of `A` at the points of `Spec K` are smooth and connected with a rational point,
hence geometrically integral (SchemeAndStackFoundations §0.8, *rational_point_component*). The set
`Ω ⊆ Spec K_λ` of points with geometrically integral fibre is open (SchemeAndStackFoundations §0.8,
*flat_proper_fibre_loci*) and contains the image of `Spec K`. Its complement is `V(J)` for an ideal `J`
of `K_λ`, and `Spec K ×_(K_λ) V(J)` is empty, so `J·K = K`: `1 = Σ_j a_j f_j` with `f_j ∈ J`, `a_j ∈ K`.
Then `K₀ = K_λ[a_1, …, a_r] ⊆ K` is finitely generated over `ℤ`, `J·K₀ = K₀`, so `Spec K₀` maps into `Ω`,
and `A₀ = A_λ ×_(K_λ) K₀` is an abelian scheme over `K₀` with `A = A₀ ×_(K₀) K`. (3) *A dagger-finite
base.* `K₁ = K₀†` is dagger-finite at `p`; the restriction `s₀` of `s` to `K₀` extends uniquely to
`s₁ : K₁ → R`, `R` being weakly complete (clause (a) of the section on weak completeness relative to a
subring that AbelianDualityAndLiftingPartII adds to AdicSpacesPartIV Layer F1); `A₁ = A₀ ×_(K₀) K₁` is
an abelian scheme over `K₁`. (4) *Probes.* Let `P₀ = Spec B₀` be a probe of `A₀` (1.1(a)). Its base
changes `P = P₀ ×_(K₀) K` and `P₁ = P₀ ×_(K₀) K₁` are probes of `A` and `A₁`: affineness, smoothness and
geometrically connected fibres are stable under base change, and a morphism `Spec T → A` gives
`Spec T → A₀`, which factors through `P₀`, hence `Spec T → P₀ ×_(A₀) A = P`. (5) *Same transitions.*
For every object `(T, i)`, the ring maps from `B = B₀ ⊗_(K₀) K` to `T` over `i∘s`, from `B₀` over `i∘s₀`
and from `B₁ = B₀ ⊗_(K₀) K₁` over `i∘s₁` correspond (pushouts), compatibly with the maps to `A`, `A₀`,
`A₁` and with morphisms; so matched pairs, transitions, cocycles and scalars of `(P, s)` and `(P₁, s₁)`
are the same for every class of rings under `R`, and `P` is H¹-surjective for the test rings over `s`
exactly when `P₁` is over `s₁`. By 1.1(c) at every dagger-finite base over `K₁` and 1.1(d) over the
dagger-finite `K₁`, `P₁` is. (6) *Splitting and rigidity.* 1.1(e) and 1.1(f) for `(A, U, P, s)` give
(1)–(3); they use the H¹-surjectivity of `P`, testers (CrystalsAndSyntomicWindows §1.2(d)) and the
universality of `U` over `K` for all rings, and nothing about `K`.

**Checks.**

- `K = 𝔽_p(t)` is not dagger-finite at `p`: a ring dagger-finite at `p` in which `p = 0` is a quotient
  of `B†/pB† = B/pB` (clause (a) of the section on weak completeness relative to a subring that
  AbelianDualityAndLiftingPartII adds to AdicSpacesPartIV Layer F1), a finitely generated ring, and a
  field finitely generated as a ring is finite. So 1.1 does not apply to abelian varieties over
  `𝔽_p(t)`, and 1.5 does; but there `p = 0` in every ring under `K`, so every such ring is a test ring
  at `p` (AbelianDualityAndLiftingPartII §1.1(a)(i)), and 1.5 is the definition of a universal vector
  extension.
- A base where 1.5 has content and 1.1 does not apply: `p` prime, `K = R = ℤ_p[[t]]`, `s = id`. It is
  `p`-adically complete and separated with `p` a nonzerodivisor, hence a test ring at `p`
  (AbelianDualityAndLiftingPartII §1.1(a)(i)), while not every ring under it is one: in `ℤ_p[[t]][1/p]`
  the element `p` is a unit, so `⋂ pⁿT = T ≠ 0`. It is not dagger-finite at `p`: modulo `p` a ring
  dagger-finite at `p` is a quotient of a finitely generated `𝔽_p`-algebra, hence countable, while
  `K/pK = 𝔽_p[[t]]` is uncountable.
- For `K = ℚ` and `p` prime, a test ring `R` at `p` receiving a map from `ℚ` has `p` a unit, so
  `⋂ pⁿR = R` and `R = 0`; over the zero ring every statement is empty, and 1.5 says nothing more there.

*Needs:* §1.1; AbelianDualityAndLifting 1.1; AbelianDualityAndLiftingPartII 1.1;
AdicSpacesPartIV Layer F1 (its section on weak completeness relative to a subring, which
AbelianDualityAndLiftingPartII adds); CrystalsAndSyntomicWindows 1.2 (testers);
SchemeAndStackFoundations §§0.8 and 0.9.

### Examples

- `p = 0`: 1.1 is the definition of a universal vector extension over `s`.
- An abelian scheme over `ℤ_p[[t]]` with a universal vector extension: 1.5 applies, with content, and
  1.1 does not; over `𝔽_p(t)` 1.5 applies too, and is there the definition of a universal vector
  extension.
- The probe `Spec K` of the abelian scheme `Spec K`.

### Dependencies

1.1 uses AbelianDualityAndLifting 1.1(a), AbelianDualityAndLiftingPartII 1.1(a),
AbelianDualityAndLiftingPartII 1.2(b), AbelianDualityAndLiftingPartII 1.2(c),
CrystalsAndSyntomicWindows 1.2(d), CrystalsAndSyntomicWindows 1.2(h), CrystalsAndSyntomicWindows 1.2(i),
SchemeAndStackFoundations §0.8, SchemeAndStackFoundations Layer 4 (the section on Jouanolou's device that
CrystalsAndSyntomicWindows adds), AdicSpacesPartIV §F1.19 (algebraic and weakly complete Čech cochains on
projective schemes over dagger-finite rings), AdicSpacesPartIV Layer F1 (clause (a) of its section on weak
completeness relative to a subring, which AbelianDualityAndLiftingPartII adds), and Tau Ceti's Čech
comparison and affine vanishing. 1.5 uses 1.1, AbelianDualityAndLifting 1.1(a),
AbelianDualityAndLiftingPartII 1.1(a), AdicSpacesPartIV Layer F1 (clause (a) of the section on weak
completeness relative to a subring, which AbelianDualityAndLiftingPartII adds),
CrystalsAndSyntomicWindows 1.2(d) and SchemeAndStackFoundations §§0.8 and 0.9.

## Layer 2: Gluing of points and points near zero

### 2.2 Gluing of points, and points near zero

**(a) Gluing along two quotients.** Let `X` be a scheme and `f : R → A`, `g : R → B` surjective ring maps
with `ker f ∩ ker g = 0`. Prove: (i) two points `z, w ∈ X(R)` with the same images in `X(A)` and in
`X(B)` are equal; (ii) if `x ∈ X(A)` and `y ∈ X(B)` are such that for every ring `C` and all ring maps
`h : A → C`, `k : B → C` with `h∘f = k∘g` the image of `x` under `h` equals the image of `y` under `k`,
then there is `z ∈ X(R)` with images `x` and `y`. Since `A ⊗_R B = R/(ker f + ker g)` is the pushout of
`f` and `g`, the hypothesis of (ii) says that `x` and `y` have one image in `X(R/(ker f + ker g))`.

This is the case of two surjections of the Ferrand pushouts of NeronModelsAndSemistableAbelianVarietiesPartII
§1.1. Route (T1): with `C₀ = R/(ker f + ker g)`, the map `R → A ×_(C₀) B` is bijective: its kernel is
`ker f ∩ ker g = 0`; and for `(a, b)` with one image in `C₀` and `r` a lift of `a`, `b − g(r)` dies in
`C₀ = B/g(ker f)`, so `b − g(r) = g(e)` with `e ∈ ker f`, and `r + e` maps to `(a, b)`. `Spec C₀ → Spec A`
is a closed immersion and `Spec C₀ → Spec B` is finite, so `Spec R` is the Ferrand pushout of `Spec A`
and `Spec B` along `Spec C₀` (the finite-pinching square of NeronModelsAndSemistableAbelianVarietiesPartII
§1.1), and (i), (ii) are its universal property for maps to `X`. The library's own route (T2): for a
local ring `T` with ideals `I ∩ J = 0`, two `T`-points equal modulo `I` and modulo `J` are equal (if
`I ≠ T` they have the same closed point, and the two local homomorphisms differ by elements of
`I ∩ J`); points are determined by their images over local rings, which gives (i); for (ii), every
prime of `R` contains `ker f` or `ker g`, the common image point has an affine open neighbourhood `V`,
the primes whose points land in `V` form an open set, and on a basic open `Spec R_a` inside it `R_a` is
the fibre product of its two quotients, so the two points glue there; the Zariski-local points, unique
by (i), glue to a point over `R`.

Two complements. The same holds for the points of a commutative group `G` over `Spec K` over a base
map `s : K → R`: points of `G(s)` are separated by their images in `G(f∘s)` and `G(g∘s)`, and points
`x ∈ G(f∘s)`, `y ∈ G(g∘s)` with one image over every common target glue to a point of `G(s)` (apply (i)
and (ii) to `X = G`; the glued point lies over `s` by (i) for `X = Spec K`). And for any two surjective
ring maps `f : R → A`, `g : R → B`, the image `P` of `R` in `A × B` has surjective projections to `A`
and `B` whose kernels meet in `0`; it is the *joint quotient* of `f` and `g`. (OAI26lib,
CrystallineCohomology/MilnorLocal.lean: Agree, agree_quot, ext; CrystallineCohomology/MilnorAffine.lean:
patchRing, glue_in; CrystallineCohomology/MilnorNear.lean: glue_near; CrystallineCohomology/Milnor.lean:
glue; NumberTheory/Transcendence/Geo/Point/Yoneda.lean: pt.ext_local, exists_localPt_of_cover;
CrystallineCohomology/MilnorPt.lean: at_ext_closed, glue_closed, exists_joint_quotient.) Status: T2;
its reduction to NeronModelsAndSemistableAbelianVarietiesPartII §1.1 as written is T1.

**(b) Jets and tiny points.** Let `G` be a commutative group over `Spec K` with a tangent basis indexed
by a set `I` (CrystalsAndSyntomicWindows §2.3(g)), and `s : K → R`. For `v ∈ R^I`, `jet(v)` is the point
of `G` over `R[ε]` (base map `K → R → R[ε]`) that reduces to `0` and has tangent coordinates `v`. Prove:
`jet` is an injective homomorphism `R^I → G(c∘s)` whose image is the kernel of the reduction;
`G(φ[ε])(jet v) = jet(φ∘v)` for `φ : R → T`; and `jet(r·v)` is the image of `jet(v)` under `ε ↦ rε`. For
`a ∈ R` with `a² = 0`, the *tiny point* is `tiny_a(v) = G(ev_a)(jet v) ∈ G(s)`. Prove its laws:
`tiny_a` is additive in `v`; `G(φ)(tiny_a v) = tiny_(φ(a))(φ∘v)`; `tiny_a(r·v) = tiny_(ar)(v)`;
`tiny_0(v) = 0`, so `G(φ)(tiny_a v) = 0` when `φ(a) = 0`; and over `R[ε]`, `tiny_ε(c∘v) = jet(v)`. Route:
the laws of `jet` restate that the tangent basis is `R`-linear and natural, the scalar `r` acting on
`Tan_s G` through `ε ↦ rε` (T2); those of `tiny` follow from `ev_a∘(ε ↦ rε) = ev_(ar)`,
`φ∘ev_a = ev_(φ(a))∘φ[ε]`, `ev_0 =` the reduction (under which `jet(v)` goes to `0`), and
`ev_ε∘c′ = id`, where `c′ : R[ε′] → R[ε][ε′]` extends the inclusion `c` on coefficients and `ev_ε` sends
`ε′` to `ε` (T1). In the Lean file a tangent basis is the structure `TangentBasis`, given by its map
`TangentBasis.jet` with the properties just listed as fields (additive, injective, onto the kernel of
the reduction, natural, linear for `ε ↦ rε`); the maps `φ[ε]`, `ε ↦ rε` and `ev_a` are `dualMap`,
`scaleEps` and `evalEps`, and the tiny point is `TangentBasis.tiny`. (OAI26lib,
CrystallineCohomology/Tiny.lean: jet, evalTiny, tiny, mapPt_tiny, tiny_smul, tiny_zero_dir,
mapPt_tiny_kill, tiny_eps.)

**(c) Congruence subgroups.** A point `x ∈ G(s)` is *trivial modulo* `a ∈ R` if `G(φ)(x) = 0` for every
ring map `φ : R → C` with `φ(a) = 0` (`IsTrivialMod` in the Lean file); equivalently, `x` dies in
`G(R/aR)`. Prove: the points trivial
modulo `a` form a subgroup, the *congruence subgroup* of `G(s)` at `aR` (so named in
ReductiveGroupsPartII §RG2.0.3, and for affine groups Tau Ceti's `TauCeti.HopfAlgebra.congruenceSubgroup`
at the ideal `aR`); a point trivial modulo `a` is trivial modulo every divisor of `a`, and its image under
`G(φ)` is trivial modulo `φ(a)`; a point trivial modulo `0` is `0`; if `π : R → S` is onto with kernel
inside `aR` and `G(π)(x) = 0`, then `x` is trivial modulo `a`.

*Theorem.* Let `a² = 0`. Every `tiny_a(v)` is trivial modulo `a`; every point trivial modulo `a` is
`tiny_a(w)` for some `w ∈ R^I`; and `tiny_a(v) = tiny_a(w)` if and only if `a·v = a·w`. So
`a·v ↦ tiny_a(v)` is an isomorphism of `(aR)^I` onto the congruence subgroup at `aR`. The Lean file
states the first two clauses as `TangentBasis.isTrivialMod_iff_exists_tiny` and the third as
`TangentBasis.tiny_eq_tiny_iff`, for every commutative group object of `Over (Spec K)` with a tangent
basis (Conventions). For affine `G`
this is Tau Ceti's `TauCeti.HopfAlgebra.congruenceQuotientEquiv` at the ideals `aR ⊇ 0`, which
identifies the congruence subgroup with the linear maps from the cotangent space at the identity to
`aR`; here `G` need not be affine. Route (T1): the first clause is a law of (b). Let `x` be trivial
modulo `a`. Let `P ⊂ R × R` be the joint quotient of the reduction and `ev_a` on `R[ε]`, with
projections `f` and `g` and `q : R[ε] → P`; the kernel of `q` is `Ann(a)·ε`. The points `0` (for `f`) and
`x` (for `g`) satisfy the hypothesis of (a)(ii): if `h∘f = k∘g` then, at `q(ε)`, `0 = k(a)`, so
`G(k)(x) = 0`. So there is `z ∈ G(P)` with `G(f)z = 0` and `G(g)z = x`. Let `S = R/Ann(a)` and
`j : P → S[ε]` the map induced by `R[ε] → S[ε]`; it is onto, and `ker f ∩ ker j = 0` (an element `q(yε)`
of `ker f` with image `0` has `y ∈ Ann(a)`). `G(j)z` reduces to `0`, so `G(j)z = jet(w′)` with
`w′ ∈ S^I`; lift `w′` to `w ∈ R^I`. For `v ∈ R^I` put `z_v = G(q)(jet v)`: then `G(f)z_v = 0`,
`G(g)z_v = tiny_a(v)` and `G(j)z_v = jet(v mod Ann(a))`. If `a·v = a·w`, then `z_v` and `z` agree under
`f` and `j`, so `z_v = z` by (a)(i) and `tiny_a(v) = x`. If `tiny_a(v) = x`, then `z_v` and `z` agree under
`f` and `g`, so `z_v = z`, `jet(v mod Ann(a)) = jet(w′)` and `a·v = a·w`. With `v = w` this is the second
clause; applied to `x = tiny_a(w)` it is the third. (OAI26lib, CrystallineCohomology/TinyExact.lean:
Faint, faint_zero, faint_preimage, faint_tiny, exists_tiny, tiny_eq_iff; CrystallineCohomology/Faint.lean:
Faint.of_dvd, Faint.map, Faint.eq_zero, Faint.add, Faint.neg, faintSubgroup, faint_of_quot; in the
library "trivial modulo `a`" is called faint.)

**(d) Multiples.** Let `x` be trivial modulo `a`. Prove: (i) if the natural number `p` divides `a` in
`R`, then `p·x` is trivial modulo `p·a`; (ii) if `x` is trivial modulo `p`, then `pᵐ·x` is trivial modulo
`p^(m+1)` for every `m ≥ 0`; (iii) over `R[ε]`, `jet(v)` is trivial modulo `a ∈ R` if `a` divides `v`.
Route (T1): (i) let `φ(pa) = 0`; `a²` is a multiple of `pa`, so `φ(a)² = 0`, and `G(φ)x`, trivial modulo
`φ(a)`, is `tiny_(φ(a))(v)` for some `v` by (c); then `p·tiny_(φ(a))(v) = tiny_(φ(a))(p·v) = 0` by (c),
since `φ(a)·p·v = 0`. (ii) is (i) by induction, with `a = pᵐ`. (iii) If `φ(a) = 0` on `R[ε]` and `v = a·u`,
then `G(φ)(jet v)` is the image of `jet(u)` under a ring map sending `ε` to `φ(a)·φ(ε) = 0`, which factors
through the reduction. For affine `G` and the ideal `I = pR`, (ii) is Tau Ceti's
`TauCeti.HopfAlgebra.pow_pow_mem_congruenceSubgroup_pow_succ` (written multiplicatively). (OAI26lib,
CrystallineCohomology/Faint.lean: faint_nsmul, faint_pow_nsmul, faint_jet.)

**(e) First-order parts.** For a natural number `d`, `v ∈ R^I` is a *first-order part* of `x ∈ G(s)` at
`d` if for every ring map `φ : R → T` with `d² = 0` in `T`, `G(φ)(x) = tiny_d(φ∘v)`; that is, the image
of `x` in `G(R/d²R)` is `tiny_d(v mod d²)`. For affine `G`, Tau Ceti's
`TauCeti.HopfAlgebra.congruenceCotangentHom` at the ideals `dR ⊇ d²R` sends such an `x` to `d` times the
tangent vector with coordinates `v`, modulo `d²`. Prove: (i) a point trivial modulo `d` has a first-order
part at `d`; (ii) `0` is one of `0`; first-order parts at `d` add; if `v` is one of `x`, then `φ∘v` is one
of `G(φ)x`; (iii) if `v` is one of `x` and `d` divides `v − w`, then `w` is one of `x`; (iv) if `d` is a
nonzerodivisor of `R` and `v`, `w` are first-order parts of `x` at `d`, then `d` divides `v − w`. Route
(T1): (i) over `R/d²R` the image of `x` is trivial modulo `d`, so it is `tiny_d(u)` for a family `u`, by
(c); lift the family to `R`; every `φ` with `d² = 0` in `T` factors through `R/d²R`, and `tiny` is
natural. (ii) from the laws of (b). (iii) In `T`, `d·φ(v_i − w_i)` is a multiple of `d² = 0`, so the two
tiny points agree by (c). (iv) Over `R/d²R`, (c) gives `d·(v_i − w_i) ∈ d²R`, and `d` is a
nonzerodivisor. (OAI26lib, CrystallineCohomology/First.lean: First, exists_first, first_zero, add, map,
change, unique_mod.)

**(f) Coordinates of the logarithmic derivative.** Let `δ` be a `ℤ`-linear derivation of `R` with
`δ∘s = 0`, `e_δ : R → R[ε]` the ring map `r ↦ r + δ(r)ε`, so that `e_δ∘s = c∘s`. Let `cLog_δ : G(s) → R^I`
send `x` to the tangent coordinates of its logarithmic derivative along `δ`
(CrystalsAndSyntomicWindowsPartII §1.1(e); `δ` fixes `s` in the sense of its clause (d)); it is a
homomorphism, and `jet(cLog_δ x) = G(e_δ)(x) − G(c)(x)`. *Theorem.* If `v` is a first-order part of `x`
at `d`, then `d²` divides `cLog_δ(x) − d·δ(v)`; so if `x` is trivial modulo `d`, `d` divides `cLog_δ(x)`.
Route (T1): let `T = R/d²R` and `π : R → T`. The maps `π[ε]∘e_δ` and `π[ε]∘c` from `R` to `T[ε]` kill
`d²`, so, `v` being a first-order part of `x`, the image of `jet(cLog_δ x)` in `G(T[ε])`, which is
`jet(π∘cLog_δ x)`, equals `tiny_d(π[ε]∘e_δ∘v) − tiny_d(π[ε]∘c∘v)`, which is
`tiny_d(ε·π(δv)) = tiny_(dε)(π(δv)) = tiny_ε(d·π(δv)) = jet(d·π(δv))` by the laws of (b);
`jet` is injective, so `π(cLog_δ x) = d·π(δv)`. The
last clause follows with (e)(i). (OAI26lib, CrystallineCohomology/FirstD.lean: cLog, jet_cLog, cLog_first,
cLog_dvd_of_faint.)

Statuses: (a) T2, its reduction to NeronModelsAndSemistableAbelianVarietiesPartII §1.1 T1; (b) T2, the
laws of `tiny` from those of `jet` T1; (c)–(f) T1.

**Checks.**

- For `a = 0` the theorem of (c) reads: the only point trivial modulo `0` is `0 = tiny_0(v)`, and all
  `tiny_0(v)` agree. For `d = 1` every point is trivial modulo `d` and every family is a first-order part
  of every point (the condition is one over the zero ring, whose group of points is trivial), in
  accordance with (e)(iv), which asks nothing when `d = 1`.
- `G = 𝔾_a` with the basis `r + εs ↦ s`: `jet(v) = vε`, `tiny_a(v) = a·v`, the points trivial modulo `a`
  are the elements of `aR`, and the theorem of (c) is the identity of `(aR)^1` with `aR`.
  `G = 𝔾_m` over `ℤ/4`, `a = 2`: both units are trivial modulo `2`, `tiny_2(v) = 1 + 2v`, and
  `tiny_2(v) = tiny_2(w)` exactly when
  `2v = 2w`, that is `v ≡ w` modulo `2`: the theorem in both directions.
- Regularity is needed in (e)(iv). Over `R = ℤ[y]/(2y)` with `G = 𝔾_a` (`tiny_d(v) = d·v`) and `d = 2`,
  both `v = y` and `w = 0` are first-order parts of `0` at `2`, as `2·φ(y) = φ(2y) = 0`; but `2` does not
  divide `y` in `R`, and `2` is a zero divisor there.
- The hypothesis `a² = 0` is needed. Over `ℤ/8` with `a = 2`, `a² = 4 ≠ 0` and `ev_2` is not a ring map;
  the units trivial modulo `2` are all of `(ℤ/8)^× = {1, 3, 5, 7}`, a group of type `ℤ/2 × ℤ/2`, while
  `aR = {0, 2, 4, 6}` is cyclic of order `4`, so no isomorphism `(aR)^1 ≅` congruence subgroup exists.
- (f) on `𝔾_m` over `R = ℤ[[t]]` with `δ = d/dt`, for which `cLog_δ(x) = x⁻¹·δx`
  (CrystalsAndSyntomicWindowsPartII §1.1(e)): `x = 1 + d·t` is trivial modulo `d` with first-order part
  `v = t` at `d` (`G(φ)(x) = 1 + d·φ(t) = tiny_d(φ(t))` exactly); and
  `cLog_δ(x) − d·δ(v) = d/(1 + dt) − d = −d²t/(1 + dt)`, divisible by `d²`.

*Needs:* AbelianDualityAndLifting 1.1 (groups over a base, tangent modules); CrystalsAndSyntomicWindows 2.3
(tangent maps and tangent bases); CrystalsAndSyntomicWindowsPartII 1.1 (the logarithmic derivative along a
derivation, for the clause (f) only); NeronModelsAndSemistableAbelianVarietiesPartII §1.1;
ReductiveGroupsPartII §RG2.0.3 (the name *congruence subgroup* in (c), for the name only); Mathlib
`DualNumber`, `DualNumber.lift`, `Derivation`, `IsRegular`, `Ideal.Quotient.mk`.

### Examples

- `𝔾_m` over `ℤ/4` at `a = 2`, and the failure over `ℤ/8` at `a = 2`.
- `𝔾_m` over `ℤ[[t]]`: the congruence of (f) for `x = 1 + dt`.

### Dependencies

2.2 uses AbelianDualityAndLifting 1.1(a), AbelianDualityAndLifting 1.1(g),
CrystalsAndSyntomicWindows 2.3(a), CrystalsAndSyntomicWindows 2.3(g),
CrystalsAndSyntomicWindowsPartII 1.1(c)–(e) (for (f)), NeronModelsAndSemistableAbelianVarietiesPartII
§1.1 (the home of (a)) and ReductiveGroupsPartII §RG2.0.3 (for the name *congruence subgroup* in (c)).

## Layer 3: Coordinates of universal vector extensions

### 3.3 Coordinates

Throughout, `U = (E, q, i)` is a universal vector extension of an abelian scheme `A` over `K`, of rank `n`,
and coordinates are those of CrystalsAndSyntomicWindows §2.3(g): a tangent basis of `A` indexed by
`{1, …, n}` and one of `E` indexed by two copies of `{1, …, n}`, compatible with `q` and with `i`, the
coordinates of `i(εv)` being `(0, v)`.

**(a) From a tangent basis of `A`.** Prove that every tangent basis of `A` indexed by `{1, …, n}` is the
first component of coordinates for `U`. Route (T2): by the tangent sequence of
CrystalsAndSyntomicWindows §2.3(g) at the identity point of `K`, the basis vectors lift to tangent vectors
`t_1, …, t_n` of `E` there; for every `s : K → R` the map `Rⁿ ⊕ Rⁿ → Tan_s E`,
`(x, y) ↦ Σ_j x_j·(base change of t_j) + i(εy)`, is `R`-linear and natural in `R`, injective (the first
block is read in `Tan_s A`, and `y ↦ i(εy)` is injective) and onto (exactness of the tangent sequence);
its inverse is the tangent basis of `E`. (OAI26lib, CrystallineCohomology/CoordMake.lean:
exists_of_aBasis.)

**(b) Existence.** Let `K` be a nonzero ring over which every finite flat module is free
(AbelianDualityAndLiftingPartII §1.1(d)). Prove that every universal vector extension over `K` has
coordinates. Route (T2): `A` is smooth, so its tangent module at the identity point of `K` is finite
flat, hence free; over a residue field of `K` its rank is `n` (CrystalsAndSyntomicWindows §2.3(f)), so `A`
has a tangent basis indexed by `{1, …, n}` (CrystalsAndSyntomicWindows §2.3(g)), and (a) applies.
(OAI26lib, CrystallineCohomology/ModelCoord.lean: Coord.exists_of_ffree; InfinitesimalLifting/FFree.lean:
FFree, FFree.pid.)

**(c) Models.** Let `π : R → k` carry a model at a prime `p` of `(A, U)`, `U` a universal vector extension
of `A` over `k` (AbelianDualityAndLiftingPartII §3.5(e)); of its fields this uses: `R` is weakly complete
at `p` and dagger-finite, `p` is a nonzerodivisor of `R`, `π` is a reduction
(AbelianDualityAndLiftingPartII §1.1(b)), `k` is a principal ideal domain, and the group `B` of the model
over `R` has a universal vector extension `U_B`. Prove that `U` and `U_B` have coordinates. Route (T2):
(b) for `k`, finite flat modules over a principal ideal domain being free (AbelianDualityAndLiftingPartII
§1.1(d)); and (b) for `R`: a dagger-finite ring is Noetherian, and finite flat modules are free over a
Noetherian ring weakly complete at `p` with `p` a nonzerodivisor and a reduction onto a principal ideal
domain (clauses (b) and (c) of the section on weak completeness relative to a subring that
AbelianDualityAndLiftingPartII adds to AdicSpacesPartIV Layer F1, the reduction identifying `k` with
`R/pR`); `R` is nonzero because `k` is. (OAI26lib, CrystallineCohomology/ModelCoord.lean: ffree,
exists_coord, exists_coordB; CrystallineCohomology/Model.lean: Model.)

**(d) Tangent maps of lifts.** Let `U`, `V` be universal vector extensions of `A` over `(K, s)` and of `B`
over `(L, t)`, `f : (A, s) → (B, t)` a homomorphism of fibres and `f̃` its lift
(CrystalsAndSyntomicWindows §2.3(e)). Prove `Tan(q′)∘Tan(f̃) = Tan(f)∘Tan(q)` on `Tan_s E`, and
`Tan(f̃)(i(εv)) = i′(ε·L_f(v))` for `v ∈ Rⁿ`, with `L_f` taken at `R`. Route (T1): tangent maps respect
composition (CrystalsAndSyntomicWindows §2.3(a)) and `q′∘f̃ = f∘q`; the component of `f̃` at `R → R[ε]`
sends `i(εv)` to `i′(L_f(εv))`, where `L_f` is `R[ε]`-linear and is the base change of `L_f` at `R`.
(OAI26lib, CrystallineCohomology/TanOver.lean: coord_tanMapPt, over_tanI, tan_p_mapOver,
tan_mapOver_tanI.)

Statuses: (a)–(c) T2; (d) T1.

**Checks.**

- For `A = Spec K` (`n = 0`), `E = A`, the tangent modules are `0`, and the empty families are
  coordinates; (b) holds over every nonzero `K`.
- (d) for `f = id_A` and `V = U`: `f̃ = id_E`, `L_f = id`, and both identities are trivial.

*Needs:* AbelianDualityAndLiftingPartII 1.1 (reductions, rings with free flat modules);
AbelianDualityAndLiftingPartII 1.2 (universal vector extensions); AbelianDualityAndLiftingPartII 3.5 (models);
AdicSpacesPartIV Layer F1 (its section on weak completeness relative to a subring, which
AbelianDualityAndLiftingPartII adds); CrystalsAndSyntomicWindows 2.3 (tangent maps, lifts of homomorphisms of
fibres, dimensions, tangent bases and coordinates).

### 3.6 Coordinates exist exactly when the tangent module at the identity is free

For every ring `K` and every universal vector extension `U` of rank `n` of an abelian scheme `A` over
`K`, prove that `U` has coordinates if and only if the tangent module of `A` at the identity point of `K`
is a free `K`-module. 3.3(b) and 3.3(c) follow from this statement. Route, written here: coordinates
contain a tangent basis of `A`, which at `s = id_K` identifies that module with `Kⁿ`. Conversely, if the
module is free with basis `b`, then for `K ≠ 0` the basis has `n` elements: over a residue field the
tangent module has dimension `n` (CrystalsAndSyntomicWindows §2.3(f)) and base change of tangent modules
(CrystalsAndSyntomicWindows §2.3(g)) carries `b` to a basis of it; for `K = 0` every module is `0`, so the
module equals `Kⁿ = 0`, and `b` is taken to be the family of `n` zero vectors indexed by `{1, …, n}`, a basis
of it. CrystalsAndSyntomicWindows §2.3(g) extends `b` to a tangent basis of `A` indexed by `{1, …, n}`, and
3.3(a) gives coordinates.

**Checks.**

- Over a field every module is free, so every universal vector extension over a field has coordinates;
  over `K = 0` both sides hold.

*Needs:* §3.3; CrystalsAndSyntomicWindows 2.3 (dimensions and tangent bases);
AbelianDualityAndLiftingPartII 1.2.

### Examples

- The rank-zero case `A = Spec K`.
- Over a principal ideal domain, and over the weakly complete ring of a model, coordinates exist
  (3.3(b), 3.3(c)).

### Dependencies

3.3 uses AbelianDualityAndLiftingPartII 1.1(b), AbelianDualityAndLiftingPartII 1.1(d),
AbelianDualityAndLiftingPartII 1.2(c), AbelianDualityAndLiftingPartII 3.5(e), the section on weak
completeness relative to a subring that AbelianDualityAndLiftingPartII adds to AdicSpacesPartIV Layer F1
(its clauses (b) and (c)), and CrystalsAndSyntomicWindows 2.3(a), CrystalsAndSyntomicWindows 2.3(e),
CrystalsAndSyntomicWindows 2.3(f) and CrystalsAndSyntomicWindows 2.3(g). 3.6 uses 3.3,
CrystalsAndSyntomicWindows 2.3(f), CrystalsAndSyntomicWindows 2.3(g) and
AbelianDualityAndLiftingPartII 1.2(c).

## Layer 4: The weak logarithm

### 4.4 The weak logarithm

`G` is a commutative group over `Spec K` with a tangent basis indexed by `I`, `s : K → R`, and jets, tiny
points, congruence subgroups and first-order parts are those of 2.2.

**(a) Definition.** `v ∈ R^I` is a *weak logarithm at `p`* of `x ∈ G(s)` if `p` divides `v` and, for every
`m ≥ 0`, `v` is a first-order part of `p^(m+1)·x` at `p^(m+1)`: for every ring map `φ : R → T` with
`p^(2m+2) = 0` in `T`, `G(φ)(p^(m+1)·x) = tiny_(p^(m+1))(φ∘v)`. In the Lean file this is
`TangentBasis.IsWeakLog`. (OAI26lib, CrystallineCohomology/HasLog.lean: HasLog.)

**(b) Moments.** Let `p` be a prime and `R` weakly complete at `p`. Prove: (i) for every `m ≥ 0`, `m + 1`
divides `pᵐ` in `R`; (ii) there is an additive map `L : (R[X])† → R` with `p·L(z′) = z(p) − z(0)` for every
polynomial `z ∈ R[X]`, `z′` its derivative. Route. (i) (T1) Claim: every integer `l` with `0 < l ≤ m + 1`
divides `pᵐ` in `R`. Induction on `m`; for `m = 0`, `l = 1`. Let `0 < l ≤ m + 2`. If `p` divides `l`, write
`l = p·l′`; then `0 < l′ < l`, so `l′ ≤ m + 1`, `l′` divides `pᵐ` by induction and `l` divides `p^(m+1)`. If
`p` does not divide `l`, then, `p` being prime, there are integers `a`, `b` with `a·p + b·l = 1`; in `R`,
`b·l = 1 − a·p` is a unit, `1 − pr` being a unit for every `r` in a ring weakly complete at `p`
(clause (a) of the section on weak completeness relative to a subring that AbelianDualityAndLiftingPartII
adds to AdicSpacesPartIV Layer F1); so `l` is a unit of `R`. (ii) (T2) `ℤ†` is weakly complete, so
by (i) there are `w_m ∈ ℤ†` with `(m + 1)·w_m = pᵐ`; let `j : ℤ† → R` be the ring map. The additive map
`R[X] → R`, `r·Xᵐ ↦ j(w_m)·r`, extends to `(R[X])†` (the library's extension of an additive map that keeps
the growth condition, the side conditions being the library's). For `z = r·X^(m+1)`:
`p·L((m + 1)·r·Xᵐ) = p·(m + 1)·j(w_m)·r = p^(m+1)·r = z(p) − z(0)`; for constants both sides are `0`; and
both sides are additive in `z`. (OAI26lib, CrystallineCohomology/Moment.lean: extend_moment, weight_dvd,
primitive_moment.)

**(c) Arcs.** An *arc over `R` at `p`* consists of: a good test ring `S` at `p`; ring maps `ι : R → S` and
`λ, ρ : S → R` with `λ∘ι = ρ∘ι = id`; an element `t ∈ S` with `λ(t) = 0` and `ρ(t) = p`; a `ℤ`-linear
derivation `δ` of `S` with `δ∘ι = 0`; and an additive map `L : S → R` with `p·L(δ(x)) = ρ(x) − λ(x)` for
all `x ∈ S`. Prove: for `p` prime, every good test ring `R` at `p` has an arc. Route (T2): `S = (R[X])†`;
`ι` the constants; `λ`, `ρ` the extensions of the evaluations at `0` and at `p` (`R` is weakly complete);
`t = X`; `δ` the extension of `d/dX` to `(R[X])†` (CrystalsAndSyntomicWindows §1.6, for the weak
completion relative to the image of `ℤ`, which `d/dX` kills), so that `δ∘ι = 0`; `L` that of (b). `p` is a
nonzerodivisor of `R[X]`, which is flat over `R`, hence of its dagger ring (clause (a) of the section on
weak completeness relative to a subring that AbelianDualityAndLiftingPartII adds to
AdicSpacesPartIV Layer F1), and `S` is weakly complete, so `S` is a good test ring. The identity for `L`
holds on polynomials by (b)(ii), and two additive maps from `(R[X])†` to the `p`-adically separated `R`
that agree on `R[X]` are equal: `(R[X])† = R[X] + pⁿ(R[X])†` for every `n` (`A†/pⁿA† = A/pⁿA`, by the
same clause), and an additive map is `ℤ`-linear. (OAI26lib,
CrystallineCohomology/Point.lean: GoodTest; CrystallineCohomology/Arc.lean: Arc, exists_dagger_derivative,
exists_arc; NumberTheory/Transcendence/PeriodRelations/MonskyWashnitzer/WeakRing.lean: isRegular.)

**(d) Arc-liftable groups.** `G` is *arc-liftable at `p`* if for every ring `T` weakly complete at `p`,
every surjective ring map `q : T → P` whose kernel lies in `pT` and every `s : K → T`, the map
`G(q) : G(s) → G(q∘s)` is onto (`IsArcLiftable` in the Lean file, for `K`-algebras `T` and maps `q`
under `K`). Prove: the total space `E` of a universal vector extension of an abelian
scheme is arc-liftable at every `p`. Route (T1): CrystalsAndSyntomicWindows §1.2(i), the kernel of `q`
lying in `pT`, hence in the radical of `pT`. (OAI26lib, CrystallineCohomology/Interpolate.lean:
ArcLiftable; CrystallineCohomology/LogCoord.lean:
arcLiftable.)

**(e) Interpolation.** Let `(S, ι, λ, ρ, t, δ, L)` be an arc over `R` at `p`, `G` arc-liftable at `p`, and
`x ∈ G(s)` trivial modulo `p`. Prove that there is `y ∈ G(ι∘s)`, trivial modulo `p`, with `G(λ)(y) = 0` and
`G(ρ)(y) = p·x`. Route (T1): put `d = p·t ∈ S` and `π : S → S/dS`; `ρ` is onto. Let `P` be the joint
quotient of `π` and `ρ` (2.2(a)), with `q : S → P`, `f : P → S/dS` and `g : P → R`. `p·x` is trivial modulo
`p²` (2.2(d)(i)). The points `0` (for `f`) and `p·x` (for `g`) satisfy the hypothesis of 2.2(a)(ii): if
`h∘f = k∘g`, then at `q(d)`, `0 = k(ρ(d)) = k(p²)`, so `G(k)(p·x) = 0`. So there is `z ∈ G(P)` with
`G(f)z = 0` and `G(g)z = p·x`. The kernel of `q` lies in `dS ⊂ pS` and `S` is weakly complete, so
`z = G(q)(y)` for some `y`. `G(π)y = 0` and `ker π = dS`, so `y` is trivial modulo `d` (2.2(c)), hence
modulo its divisor `p`; `λ(d) = 0`, so `G(λ)y = 0`; and `G(ρ)y = G(g)z = p·x`. (OAI26lib,
CrystallineCohomology/Interpolate.lean: interpolate.)

**(f) The weak logarithm.** *Existence:* let `p` be a prime, `G` arc-liftable at `p`, `R` a test ring at `p`,
`s : K → R` and `x ∈ G(s)` trivial modulo `p`; prove that `x` has a weak logarithm at `p`. For every natural
number `p`, prove: `0` is a weak logarithm of `0`; if `v`, `w` are weak logarithms of `x`, `y`, then `v + w`
is one of `x + y`; if `v` is one of `x` and `φ : R → S` is a ring map, then `φ∘v` is one of `G(φ)(x)`; and
over a test ring `R` at `p`, two weak logarithms of one point are equal. So for `p` prime and `G`
arc-liftable, the weak logarithm is a homomorphism from the points trivial modulo `p` to `(pR)^I`, defined
over every test ring at `p` and commuting with ring maps between test rings. `p = 2` is included, and the
statement has no radius and no estimate. The Lean file states existence as `TangentBasis.exists_isWeakLog`,
uniqueness as `TangentBasis.IsWeakLog.unique`, additivity as `TangentBasis.IsWeakLog.mul` (the group law
written multiplicatively) and naturality as `TangentBasis.IsWeakLog.map`, for every commutative group
object of `Over (Spec K)` with a tangent basis (Conventions).

Route (T1). Existence: if `p = 0` in `R`, `x` is trivial modulo `0`, so `x = 0`. Otherwise `p` is a
nonzerodivisor of `R`; take an arc ((c)) and `y` as in (e), and put `v = L∘cLog_δ(y)`, with `cLog_δ` of
2.2(f) for `G` over `ι∘s` (`δ∘ι∘s = 0`). `p` divides `cLog_δ(y)` (2.2(f)), so `p` divides `v`, `L` being
additive. Fix `m` and put `e = pᵐ`, `d = p^(m+1) = e·p`. `e·y` is trivial modulo `d` (2.2(d)(ii)) and has a
first-order part `w ∈ S^I` at `d` (2.2(e)(i)); `λ∘w` is one of `G(λ)(e·y) = 0` and `ρ∘w` one of
`G(ρ)(e·y) = d·x` (2.2(e)(ii)). By 2.2(e)(iii) it suffices that `d` divides `ρ(w_i) − v_i` in `R`, for every
`i`. `d` is a nonzerodivisor of `R`, so `d` divides `λ(w_i)` (2.2(e)(iv), against the first-order part `0`
of `0`). By 2.2(f), in `S`, `e·cLog_δ(y)_i − d·δ(w_i) = d²·u` for some `u`. Applying `L`:
`e·v_i − d·L(δ(w_i)) = d²·L(u)`; here `d·L(δ(w_i)) = e·(ρ(w_i) − λ(w_i))` and `d² = e·p·d`; `e` is a
nonzerodivisor of `R`, so `v_i − ρ(w_i) + λ(w_i) = p·d·L(u)`, and `d` divides `ρ(w_i) − v_i`. Uniqueness: if
`p = 0` in `R`, `p` divides `v − w`, which is then `0`; otherwise, for every `m`, `v` and `w` are first-order
parts of `p^(m+1)·x` at the nonzerodivisor `p^(m+1)`, which therefore divides `v − w` (2.2(e)(iv)), and `R`
is `p`-adically separated. Additivity and naturality: 2.2(e)(ii). (OAI26lib,
CrystallineCohomology/HasLog.lean: HasLog.zero, exists_log, HasLog.unique, HasLog.add, HasLog.map.)

**(g) Values, for every natural number `p`.** Prove: (i) if `a² = 0` and `p` divides `a·v`, then `a·v` is a
weak logarithm at `p` of `tiny_a(v)`; (ii) if `p` divides `v`, then `ε·v` is a weak logarithm at `p` of
`jet(v)` over `R[ε]`, and `jet(v)` is trivial modulo `p` if and only if `p` divides `v`; (iii) let `U` be a
universal vector extension with coordinates (Layer 3) and `v ∈ Rⁿ`: if `p` divides `v`, then `(0, v)` is a
weak logarithm at `p` of the vector point `i(v) ∈ E(s)`, for the tangent basis of `E`; and `i(v)` is trivial
modulo `p` if and only if `p` divides `v` (no coordinates are needed for this). Route (T1): (i) for
`φ : R → T` and `D = p^(m+1)` with `D² = 0` in `T`:
`G(φ)(D·tiny_a(v)) = tiny_(φ(a))(D·φ∘v) = tiny_(D·φ(a))(φ∘v) = tiny_D(φ(a)·φ∘v)`, by the law
`tiny_a(r·v) = tiny_(ar)(v)` used twice. (ii) is (i) over `R[ε]` with `a = ε`; if `jet(v)` is trivial
modulo `p`, its image `jet(v mod p)` over `(R/pR)[ε]` is `0`, and `jet` is injective; the converse is
2.2(d)(iii). (iii) The coordinates of `i(εv)` are `(0, v)` (CrystalsAndSyntomicWindows §2.3(g)), so
`jet(0, v) = i(εv)` and `tiny_a(0, v) = i(a·v)`; hence for `φ` and `D` as before
`E(φ)(D·i(v)) = i(D·φ∘v) = tiny_D(0, φ∘v)`. If `i(v)` is trivial modulo `p`, then `i(v mod p) = 0` over
`R/pR`, and `i` is injective; conversely `φ(p) = 0` gives `φ∘v = 0`. (OAI26lib,
CrystallineCohomology/LogJet.lean: hasLog_tiny, hasLog_jet, faint_jet_iff; CrystallineCohomology/LogCoord.lean:
jet_snd, tiny_snd, hasLog_snd, faint_i_iff.)

Statuses: (a) a definition; (b)(i), (d), (e), (f), (g) T1; (b)(ii), (c) T2.

**Comparison with the formal logarithm.** HeightsRationalPointsAndObstructions §1.16 states the logarithm
of an integral commutative formal group of dimension `g` over the integers `O` of a finite extension `F` of
`ℚ_p`, `e = ord_F(p)`: it is unique with derivative the identity, and for every integer `r > e/(p − 1)` the
logarithm and its inverse identify `(𝔪^r)^g` with the group law and `(𝔪^r)^g` with addition. Prove
(T1): let `p` be odd, `K = R = O`, and `G` smooth, separated, of finite type and commutative over `O`, of
relative dimension `g`, with étale identity coordinates `t` (HeightsRationalPointsAndObstructions §1.15b):
an étale map from an open neighbourhood of the zero section to affine `g`-space over `O` with `t(0) = 0`.
Let `log` be the logarithm (§1.16 there) of the formal group law of `G` in the coordinates `t`, and take
the tangent basis in which `z ∈ Tan_s G` has coordinates `w` when `t(z) = ε·w` (it is one: `t` is étale,
and the group law is `X + Y` in these coordinates up to terms of degree `≥ 2`). If `x ∈ G(O)` is trivial
modulo `p`, then `v = log t(x)` is a weak logarithm at `p` of `x`, and the only one: `O` is `p`-adically
complete with `p` a nonzerodivisor, hence a test ring at `p` (AbelianDualityAndLiftingPartII §1.1(a)), and
uniqueness is (f). Route: `t(x) ∈ (𝔪^e)^g` and `e > e/(p − 1)`, so `v` is defined and `p` divides `v`;
`p^(m+1)·x` is trivial modulo `p^(m+2)` (2.2(d)(ii)), so `y = t(p^(m+1)·x) ∈ (p^(m+2)O)^g`, and
`log y = p^(m+1)·v`, because `t` carries the group law of the points trivial modulo `p` to the formal group
law (§1.15b there) and `log` is additive on `(𝔪^e)^g` (§1.16 there). The terms of degree `n ≥ 2` of `log`
have coefficients in `n⁻¹O` (§1.16 there) and `n(m + 2) − ord_p(n) ≥ 2m + 2` (the difference is
`(n − 2)(m + 2) + 2 − ord_p(n)`, which is `2` for `n = 2` and positive for `n ≥ 3`, as
`ord_p(n) < n`), so `y ≡ p^(m+1)·v` modulo `p^(2m+2)`. Let `φ : O → T` have
`p^(2m+2) = 0` in `T` and put `d = p^(m+1)`. The point `tiny_d(φ∘v) = G(ev_d)(jet(φ∘v))` has coordinates
`ev_d(ε·φ∘v) = d·φ∘v`, and `G(φ)(d·x)` has coordinates `φ∘y = d·φ∘v`; both are trivial modulo `p`
(2.2(c)), which is nilpotent in `T`, and `t`, being étale, is injective on the points of `G(T)` that are
trivial modulo a nilpotent element; so the two points are equal. Here the points are those of a group
scheme over a weakly complete test ring that die modulo `p`; the weak logarithm is characterised by the
congruences of (a) for all `m`, not by the convergence of a series; it is stated to exist, to be unique,
additive and natural, not to be injective or onto; and no inequality between `e` and `p − 1` enters (f),
`p = 2` included. This comparison is not in the formal library.

**Manuscript contact.** §13.3.1 (Definition 13.10) of the manuscript OAI26TCD concerns curves in a smooth
commutative formal group over a finite field, with a `p`-typical projector and operators `V` and `F` on
them: another object.

**Checks.**

- Let `p` be a nonzerodivisor of a test ring `R` and `x` a point with `p·x = 0` that has a weak logarithm
  `v`. By additivity `p·v` is a weak logarithm of `0`, so `p·v = 0` by uniqueness, and `v = 0`: the weak
  logarithm kills `p`-torsion. For instance `−1` in the multiplicative group over `W(𝔽₂) = ℤ₂`, a good test
  ring at `2` (CrystalsAndSyntomicWindows §§1.1(e) and 1.1(f)(i)), is trivial modulo `2` and killed by `2`;
  it is the torsion point of the Checks of HeightsRationalPointsAndObstructions §1.16 at `p = 2`, where
  `r = 1` is excluded. Directly: `v = 0` satisfies (a), as `2^(m+1)·(−1) = 0` and `tiny_d(0) = 0`.
- In (b)(i), `p = 2` and `m = 1` give `2 | 2`, with nothing to spare, and `m = 3` gives `4 | 8`; `p = 3` and
  `m = 2` give `3 | 9`; `p = 2`, `m = 2` give `3 | 4`, true because `3 = 1 − 2·(−1)` is a unit.
- (b)(ii) for `R = ℤ_p`, where `L(Σ a_m Xᵐ) = Σ a_m pᵐ/(m + 1)`: for `z = X²`, `z′ = 2X`, `L(2X) = p` and
  `p·L(z′) = p² = z(p) − z(0)`.
- On `𝔾_m` over `ℤ_3` with `x = 4`: `v ≡ 3` modulo `9`, from `4⁹ ≡ 28 = 1 + 9·3` modulo `81` (the
  normalisation Check of the Conventions); the Comparison gives `v = log(4) = 3 − 9/2 + 9 − ⋯`, also
  `≡ 3` modulo `9`. One level deeper, `m = 2`: `4²⁷ ≡ 568 = 1 + 27·21` modulo `729`, so `v ≡ 21` modulo
  `27`, and the `3`-adic `log(4)` is `≡ 21` modulo `27` as well.

*Needs:* §§2.2 and 3.3; AbelianDualityAndLifting 1.1; AbelianDualityAndLiftingPartII 1.1;
AdicSpacesPartIV Layer F1 (its section on weak completeness relative to a subring, which
AbelianDualityAndLiftingPartII adds); CrystalsAndSyntomicWindows 1.2 (lifting of points);
CrystalsAndSyntomicWindows 1.6 (derivations of weak completions); CrystalsAndSyntomicWindows 2.3 (tangent
bases); CrystalsAndSyntomicWindows 1.1 (for the first Check only);
CrystalsAndSyntomicWindowsPartII 1.1 (the logarithmic derivative, through 2.2(f));
HeightsRationalPointsAndObstructions §§1.15b and 1.16 (for the Comparison only); Mathlib `Polynomial`,
`Polynomial.derivative`, `Derivation`, `IsRegular`, `DualNumber`.

### 4.7 Divisibility and uniqueness under weaker hypotheses

Prove: (i) if the natural number `p` lies in the Jacobson radical of `R`, then for every `m ≥ 0` every
integer `l` with `0 < l ≤ m + 1` divides `pᵐ` in `R`; (ii) for every natural number `p` and every ring `R`
in which either `p = 0`, or `p` is a nonzerodivisor and `⋂ₙ pⁿR = 0`, two weak logarithms at `p` of one
point of `G(s)` are equal. 4.4(b)(i), the case of a prime `p`, and the uniqueness clause of 4.4(f) follow
from these statements, a ring weakly complete at `p` having `p` in its Jacobson radical (clause (a) of the
section on weak completeness relative to a subring that AbelianDualityAndLiftingPartII adds to
AdicSpacesPartIV Layer F1) and being `p`-adically separated (by the definition of weak completeness,
AbelianDualityAndLiftingPartII §1.1(a)). Route, written here. (i) Write `l = l₁·l₂` with every prime
factor of `l₁` dividing `p` and `l₂` prime to `p`. There are integers `a`, `b` with `a·p + b·l₂ = 1`, so
`b·l₂ = 1 − a·p` is a unit of `R`, `p` being in its Jacobson radical, and `l₂` is a unit. And `l₁` divides
`pᵐ` already in `ℤ`: for a prime `q` dividing `l₁`, `ord_q(l₁) ≤ log₂(l) ≤ log₂(m + 1) ≤ m ≤ m·ord_q(p)`;
for `p = 0`, `l₁ = l` divides `0ᵐ = 0` when `m ≥ 1`, and `l = 1` when `m = 0`. (ii) The route of
uniqueness in 4.4(f) uses only the regularity of `p` and `p`-adic separation.

**Checks.**

- In `ℤ`, where `3` is not in the Jacobson radical, `2` does not divide `3`: (i) fails for `p = 3`, `m = 1`;
  in `ℤ_(3)` it holds, `2` being a unit.
- (i) for a composite `p`: let `R` be the ring of fractions of `ℤ` with denominators prime to `6`, with
  maximal ideals `2R` and `3R`, so Jacobson radical `6R`, and take `p = 6`, `m = 4`. Then `2`, `3` and `4`
  divide `6⁴ = 1296` already in `ℤ` (`1296 = 4·324`), and `5` is a unit of `R`. In `ℤ`, where `6` is not in
  the Jacobson radical, `5` does not divide `1296`.
- Separation is needed in (ii): in `ℚ`, for `p ≥ 1`, `p` is a unit, so the only ring `T` under `ℚ` with
  `p^(2m+2) = 0` is `0`, `p` divides every `v`, and every `v ∈ ℚ^I` is a weak logarithm of every point.
- Regularity is needed in (ii), and so in the test rings of 4.4(f): `ℤ/4` is weakly complete at `2` (as
  `2² = 0`), but `2` is neither `0` nor a nonzerodivisor there. On `𝔾_m` over `ℤ/4` with the basis
  `1 + εr ↦ r`, both `v = 0` and `v = 2` are weak logarithms at `2` of `1`: `2` divides both, and for every
  `m` and every `φ : ℤ/4 → T` with `2^(2m+2) = 0` in `T`, `tiny_(2^(m+1))(φ(v)) = 1 + 2^(m+1)·φ(v) = 1`,
  as `2^(m+1)·2 = 0` in `ℤ/4`.

*Needs:* §§2.2 and 4.4; AbelianDualityAndLiftingPartII 1.1; AdicSpacesPartIV Layer F1 (its section on
weak completeness relative to a subring, which AbelianDualityAndLiftingPartII adds); Mathlib
`Ring.jacobson`, `IsRegular`.

### Examples

- `−1 ∈ 𝔾_m(ℤ₂)`: weak logarithm `0`.
- `4 ∈ 𝔾_m(ℤ_3)`: weak logarithm `log 4 ≡ 3` modulo `9`.
- The arc `(ℤ_p[X])†` over `ℤ_p`, with evaluations at `0` and `p` and the moment map of (b)(ii).

### Dependencies

4.4 uses 2.2 (all clauses), 3.3 (for (g)(iii)), AbelianDualityAndLifting 1.1(a),
AbelianDualityAndLiftingPartII 1.1(a), AdicSpacesPartIV Layer F1 (clause (a) of the section on weak
completeness relative to a subring, which AbelianDualityAndLiftingPartII adds), CrystalsAndSyntomicWindows 1.2(i),
CrystalsAndSyntomicWindows 1.6
(for (c)), CrystalsAndSyntomicWindows 2.3(g), CrystalsAndSyntomicWindows 1.1(e) and
CrystalsAndSyntomicWindows 1.1(f)(i)
(for the first Check), CrystalsAndSyntomicWindowsPartII 1.1(c)–(e) (through 2.2(f)) and
HeightsRationalPointsAndObstructions §§1.15b and 1.16 (for the Comparison). 4.7 uses 2.2(e), 4.4(a),
AbelianDualityAndLiftingPartII 1.1(a) and AdicSpacesPartIV Layer F1 (clause (a) of the section on weak
completeness relative to a subring, which AbelianDualityAndLiftingPartII adds).

## Downstream consumers

- CrystalsAndSyntomicWindowsPartIV, the crystal of a universal vector extension: good test rings (the
  Conventions above), weak universality (1.1), jets, tiny points and the congruence for the logarithmic
  derivative (2.2(b), 2.2(c), 2.2(f)), coordinates for models (3.3(c)), and the weak logarithm with arcs,
  arc-liftability, interpolation and values (4.4(a), 4.4(c)–(g)).
- CrystalsAndSyntomicWindowsPartV, degrees of isogenies and Frobenius traces on the crystal: tangent maps of
  lifts (3.3(d)).
- CrystalsAndSyntomicWindowsPartVI, probes in its own sense and the syntomic window comparison: good test
  rings (the Conventions above).
- FunctionFieldLeadingTermsPartIV: weak universality (1.1), through the formal library's closed term.
- Through CrystalsAndSyntomicWindowsPartIV and FunctionFieldLeadingTermsPartIV the family reaches the
  finiteness of `Ш` and the leading-coefficient formula of DivisorClassesOnSurfacesOverFiniteFields.

## Scope and ownership

This roadmap owns weak universality of universal vector extensions on test rings (1.1) and over every base
ring (1.5), probes of abelian schemes, transitions and H¹-surjectivity (1.1(a)–(d)); gluing of points along
two quotients for points of a group over a base map and the joint quotient (2.2(a)); jets, tiny points,
congruence subgroups of groups given by their points, multiples, first-order parts and the congruence for the
logarithmic derivative (2.2(b)–(f)); coordinates of universal vector extensions and of models (3.3, 3.6); and
the weak logarithm with moments, arcs, arc-liftability and interpolation (4.4, 4.7). It adds one section to a
roadmap on main: AdicSpacesPartIV §F1.19, the comparison of algebraic and weakly complete Čech cochains of
quasi-coherent modules on projective schemes over dagger-finite rings, at the end of AdicSpacesPartIV Layer
F1 (summarised in the supplier contracts below); 1.1(c) applies it to the structure sheaf in degrees `0` and
`1`. The interpolation of CrystalsAndSyntomicWindows §1.2(c) (a test ring `S` with a map to `A[ε]`) is
another statement than the interpolation of points on an arc in 4.4(e).

It leaves to named roadmaps:

- weakly complete rings, the dagger ring, test rings, dagger-finite rings, reductions, homomorphisms over two
  bases, rings with free flat modules, vector extensions, normalised cocycles, splittings, universality for a
  class of rings, universal vector extensions and models at a prime: AbelianDualityAndLiftingPartII §§1.1,
  1.2 and 3.5, with the section on weak completeness relative to a subring that it adds to AdicSpacesPartIV
  Layer F1; commutative groups over a base, abelian schemes and tangent modules: AbelianDualityAndLifting §1.1;
- testers, descent to dagger-finite subrings and lifting of points: CrystalsAndSyntomicWindows §1.2; the
  extension of derivations to weak completions, used in 4.4(c): CrystalsAndSyntomicWindows §1.6; tangent
  maps, lifts of homomorphisms of fibres to universal vector extensions, dimensions, tangent bases, the
  tangent sequence and coordinates: CrystalsAndSyntomicWindows §2.3; Witt vectors of a perfect ring as good
  test rings, used in a Check: CrystalsAndSyntomicWindows §1.1;
- edges, fixed points and the logarithmic derivative along a derivation: CrystalsAndSyntomicWindowsPartII
  §1.1;
- Ferrand pushouts, of which 2.2(a) is the case of two surjections:
  NeronModelsAndSemistableAbelianVarietiesPartII §1.1;
- Jouanolou's device: the section that CrystalsAndSyntomicWindows adds at the end of SchemeAndStackFoundations
  Layer 4, used in 1.1(a) and through CrystalsAndSyntomicWindows §1.2(i);
- spreading out and fibre loci, used in 1.5: SchemeAndStackFoundations §§0.8 and 0.9;
- the formal logarithm with its radius, with which 4.4 is compared: HeightsRationalPointsAndObstructions
  §§1.15b and 1.16;
- the crystal of a universal vector extension, its data and its laws: CrystalsAndSyntomicWindowsPartIV,
  stated over the good test rings of the Conventions above; the Artin–Schreier sequence:
  CrystalsAndSyntomicWindows;
  the Cartier sequence: CrystalsAndSyntomicWindowsPartII.

Already in the library, and cited where used: for affine groups, Tau Ceti has the congruence subgroups
(`TauCeti.HopfAlgebra.congruenceSubgroup`), their successive quotients as linear maps on the cotangent space
(`TauCeti.HopfAlgebra.congruenceQuotientEquiv`, `TauCeti.HopfAlgebra.congruenceCotangentHom`), which give the
affine case of 2.2(c) and 2.2(e), and the `p`-power multiples of 2.2(d)(ii)
(`TauCeti.HopfAlgebra.pow_pow_mem_congruenceSubgroup_pow_succ`); the statements of 2.2 are for groups given by
their points, not necessarily affine. Clause (ii) of AdicSpacesPartIV §F1.19 (sheaf property and
vanishing of the first cohomology of the structure sheaf of an affine scheme, read for functions of points)
is Tau Ceti's `AlgebraicGeometry.Scheme.Modules.homologyCechComplexIsoCohomology` and
`AlgebraicGeometry.Scheme.Modules.subsingleton_cohomologyOn_succ_of_isAffineOpen`, and is not restated. On
weak completions over a complete discrete valuation ring, AdicSpacesPartIV §F1.5 is a comparison only; the
dagger ring here is relative to `ℤ` at a natural number `p`.

## Exact supplier contracts

### From Mathlib

`DualNumber`, `DualNumber.lift` (the ring maps `ev_a`, `e_δ`, `φ[ε]` and `ε ↦ rε`), `TrivSqZeroExt.fstHom`
(the reduction `ε ↦ 0`), `TrivSqZeroExt.inlAlgHom` (the inclusion `c`), `Derivation`, `IsRegular`,
`Ideal.Quotient.mk`, `Ideal.span`, `Polynomial`, `Polynomial.derivative`, `Ring.jacobson`, `Module.Flat`,
`Module.Free`; and, for the carriers of the Lean file, `AlgebraicGeometry.Spec`, `CategoryTheory.Over`,
`CategoryTheory.GrpObj` and `CategoryTheory.IsCommMonObj`: commutative group objects of `Over (Spec K)` for
its cartesian monoidal structure (the fibre product over `Spec K`), the morphisms into which form commutative
groups natural in the source.

### From Tau Ceti

- `AlgebraicGeometry.Scheme.Modules.homologyCechComplexIsoCohomology` (Čech cohomology of a quasi-coherent
  sheaf for an open cover with affine finite intersections computes its cohomology) and
  `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomologyOn_succ_of_isAffineOpen` (no higher cohomology of
  a quasi-coherent sheaf on an affine open): clause (ii) of AdicSpacesPartIV §F1.19, used in 1.1(c).
- For comparison only: `TauCeti.HopfAlgebra.congruenceSubgroup`, `TauCeti.HopfAlgebra.congruenceQuotientEquiv`,
  `TauCeti.HopfAlgebra.congruenceCotangentHom`, `TauCeti.HopfAlgebra.pow_pow_mem_congruenceSubgroup_pow_succ`.

The route of AdicSpacesPartIV §F1.19 uses further declarations of Mathlib and Tau Ceti (the weak completion
of finitely generated algebras and its quotients, adic completions and flatness, twisting sheaves on `Proj`
and the Čech cohomology of Laurent polynomials), listed on that section's own *Needs:* line.

### From TauCetiRoadmap.AbelianDualityAndLifting

§1.1, clauses (a) and (g), with the Conventions they rest on: commutative groups over `Spec K` (commutative
group objects over `Spec K`, separated and of finite type) with their groups of points; the good projective
commutative groups (smooth, projective, with geometrically connected fibres), which §1.1(a) identifies with
the projective abelian schemes and which are the abelian schemes here; and tangent modules `Tan_s G`, the
kernel of reduction on points over `R[ε]`, `R`-modules through `ε ↦ aε`, natural in ring maps.

### From TauCetiRoadmap.AbelianDualityAndLiftingPartII

- §1.1(a): the definitions of weak completeness at `p`, of the dagger ring `A†` and of dagger-finite rings,
  test rings, and its clauses (i) (`p`-adically complete and separated rings are weakly complete, and rings
  in which `p = 0` are test rings) and (iii) (dagger-finite rings are Noetherian and weakly complete, and `C†`
  is dagger-finite for `C` of finite type over a dagger-finite ring); §1.1(b): reductions; §1.1(c):
  homomorphisms over two bases; §1.1(d): rings with free flat
  modules, principal ideal domains among them.
- §§1.2(b) and 1.2(c): vector extensions with coordinates, normalised cocycles, splittings, universality for a
  class of rings, universal vector extensions.
- §3.5(e): models at a prime; of their fields 3.3(c) uses those listed there.

### From TauCetiRoadmap.CrystalsAndSyntomicWindows

- §1.1(e) and §1.1(f)(i): `W(R)` of a perfect ring `R` of characteristic `p` is weakly complete with `p` a
  nonzerodivisor (for a Check of 4.4).
- §1.2(d): testers and their universal property, test rings when the base map is flat; §1.2(h):
  Taylor-good maps and descent to dagger-finite subrings; §1.2(i): lifting of points of smooth
  quasi-projective schemes, abelian schemes and total spaces of universal vector extensions along surjections
  with kernel in the radical of `pR`.
- §1.6: every derivation `d` of a ring `A` with `d(C) ⊂ C` extends uniquely to the weak completion of `A`
  relative to a subring `C`; for `C` the image of `ℤ` this is the extension of `d/dX` to `(R[X])†` in 4.4(c).
- §2.3(a): tangent maps of homomorphisms of fibres; §2.3(e): lifts of homomorphisms of fibres to universal
  vector extensions; §2.3(f): dimensions; §2.3(g): tangent bases, the tangent sequence, coordinates, and the
  extension of a finite basis of `Tan` at the identity to a tangent basis.

### From TauCetiRoadmap.CrystalsAndSyntomicWindowsPartII

§1.1, clauses (c)–(e): edges `x ↦ x + ε·Dx`, derivations fixing a point, and the logarithmic derivative
`dlog_D : G(s) → Tan_s G`, additive and natural, with `dlog_D(x) = G(e_D)(x) − G(c)(x)`; for `𝔾_m` it is
`x ↦ x⁻¹·Dx`.

### From TauCetiRoadmap.SchemeAndStackFoundations

§0.8 (*rational_point_component*: a connected scheme smooth over a field with a rational point is
geometrically integral; *flat_proper_fibre_loci*: for a proper flat morphism of finite presentation the locus
of geometrically integral fibres is open); §0.9 (*finite_presentation_limits*: schemes and morphisms of finite
presentation over a limit descend to a finite stage, with flatness, smoothness, properness and closed
immersions); Layer 4, the section *Jouanolou's device: affine torsors under vector bundles* that
CrystalsAndSyntomicWindows adds at the end of that layer (*jouanolou_device*): for a scheme `X` with
invertible sheaves `L_j` and global sections `s_j ∈ Γ(X, L_j)`, finitely many, whose non-vanishing loci are
affine and cover `X` (so for a quasi-compact scheme with an ample invertible sheaf, the `L_j` powers of it),
an affine scheme `X̃` with a morphism `π : X̃ → X` that is a torsor under the vector group of a finite locally
free module, Zariski-locally on `X` the projection `U × 𝔸^m → U`, so affine, smooth and surjective, and
through which every morphism from an affine scheme to `X` lifts. In 1.1(a) it is applied to an abelian
scheme `A` closed in `ℙ^ι_K`, with the coordinates as the `s_j`.

### From TauCetiRoadmap.NeronModelsAndSemistableAbelianVarietiesPartII

§1.1: for `B → C` surjective and `A′ → C` finite, `Spec(B ×_C A′)` is the finite-pinching geometric square,
and for a Ferrand square compatible maps to a target induce a unique map from the pushout.

### From TauCetiRoadmap.ReductiveGroupsPartII

§RG2.0.3: the name *congruence subgroup* for the kernel of reduction of integral points, used in 2.2(c).

### From TauCetiRoadmap.HeightsRationalPointsAndObstructions

§1.15b (formal identity charts: étale identity coordinates identify the points of a smooth commutative group
trivial modulo `𝔪^r` with the formal group law on `(𝔪^r)^g`) and §1.16 (the formal logarithm over the integers
of a finite extension of `ℚ_p`: unique with derivative the identity, coefficients of degree `n` in `n⁻¹O`, and
for `r > e/(p − 1)` an isomorphism of `(𝔪^r)^g` with addition): the Comparison in 4.4.

### From TauCetiRoadmap.AdicSpacesPartIV

The section on weak completeness relative to a subring that AbelianDualityAndLiftingPartII adds at the end of
Layer F1 (its clauses (a)–(c): for every `p`, the weak completeness of `A†`, the extension property,
`A†/pⁿA† = A/pⁿA`, `p` a nonzerodivisor of `A†` when it is one of `A`, and `1 − pr` a unit for every element
`r` of a ring weakly complete at `p`, so that `p` lies in its Jacobson radical; for `p` prime,
Noetherianity of `B†` for `B` of finite type over `ℤ` and dagger-finiteness of `C†` for `C` of finite type over a
dagger-finite ring; free flat modules over a Noetherian weakly complete ring with `p` a nonzerodivisor and a
reduction onto a ring with free flat modules): clause (a) in the Conventions, 1.1(c), 1.5, 4.4 and 4.7,
clauses (b) and (c) in 3.3(c).

§F1.19, the section this roadmap adds at the end of Layer F1: algebraic and weakly complete Čech cochains on
projective schemes over dagger-finite rings, for every natural number `p`. Its setting defines linear growth,
sums, weak completeness at `p`, the dagger ring `A†` and rings dagger-finite at `p` (the notions of
AbelianDualityAndLiftingPartII §1.1(a)), and, for a scheme `X` with a morphism to `ℙ^ι`, `ι` finite, and a
class of rings, local functions, compatible local functions and chart 1-cocycles. Used in 1.1(c):

- (i): for `R` dagger-finite at `p` and `X` closed in `Spec R × ℙ^ι`, every compatible local function for the
  rings weakly complete at `p` agrees on them with a compatible local function for all rings, and every chart
  1-cocycle for those rings is a chart 1-cocycle for all rings plus the coboundary `b(x; j) − b(x; i)` of a
  local function `b` for those rings;
- (ii), recorded there as Tau Ceti's: for every ring `R` and every `g : Spec R → ℙ^ι`, every compatible local
  function for all rings is `x ↦ x^*(r)` for one `r ∈ R`, and every chart 1-cocycle for all rings is the
  coboundary of a local function for all rings;
- (iii), from which (i) is its case `F = O_X` in degrees `0` and `1`: for every quasi-coherent `O_X`-module `F`,
  the Čech complex of `F` on the cover by the chart preimages maps quasi-isomorphically to the complex with
  terms the products of the `O(U_S)† ⊗ F(U_S)`.

It belongs with *dagger-analytification* of §F1.8, the comparison of coherent cohomology of a proper scheme
over a complete nonarchimedean field with that of its dagger analytification, which is another statement,
over a field, with another proof; the Čech exactness in the route of §F1.17(a) is its affine relative over a
complete discrete valuation ring. Its route rests on §F1.5 and the pinned libraries and uses Stacks, Tag
01Q3, condition (5) (on a quasi-compact scheme with an ample invertible sheaf `L`, every quasi-coherent
module `F` is the sum of the images of the maps `Γ(X, F ⊗ L^n) ⊗ L^(−n) → F`, `n ≥ 1`); the facts on dagger
rings it argues there (the extension property, `A†/pⁿA† = A/pⁿA`, Noetherianity and dagger-finiteness of `C†`
for `C` of finite type over a dagger-finite ring, flatness of `C → C†`) are, for every `p`,
AbelianDualityAndLiftingPartII §1.1(a)(ii), (iii) and (v) and clause (a) of the section on weak
completeness relative to a subring above, and, for `p` prime, its clause (b).
Status: (i) is stated as the formal library states it and
is proved there; (iii) for `F = O_X` is the step from which the library derives (i), and for a general `F` it
is the library's statement for modules over the chart rings of `ℙ^ι` over `R`, read on `X` through the
reduction to the chart rings; the route of §F1.19 is an outline of the library's (T2) (OAI26lib,
WeakCompletion/ChartGAGA.lean: Local, Cocycle, Local.Compatible, Comparison, Glues, Theorem;
WeakCompletion/WeakUniversalityProof.lean: gaga; WeakCompletion/ProjectiveComparison.lean, AffineRule.lean,
Regions.lean, ReadRule.lean, CechLow.lean, DaggerBox.lean, LowMonomial.lean, TwistAcyclic.lean
(Enhanced.acyclic, the acyclicity for modules), Noetherian.lean (DagFinite.flat_unit, the flatness);
NumberTheory/Transcendence/PeriodRelations/MonskyWashnitzer/Scaling/Monomials.lean and Scaling/Resolution.lean;
NumberTheory/Transcendence/Geo/Cx/Basic.lean).

## References

- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository
  github.com/openai/math, folder `lean/OAI`, commit 25d68c0 (2026). Machine-written, not refereed;
  consulted as text for definitions and routes, cited by file and declaration. Files under
  `lean/OAI/AlgebraicGeometry/FunctionFieldBSD`: WeakCompletion (1.1 and AdicSpacesPartIV §F1.19),
  CrystallineCohomology (2.2, 3.3, 4.4), InfinitesimalLifting/UVE.lean and FFree.lean (1.1,
  3.3), Assembly/BirchSwinnertonDyer.lean (1.1); support modules under `lean/OAI/NumberTheory/Transcendence`.
- [OAI26TCD] OpenAI, *The Tate conjecture for divisors in positive characteristic*, preprint, December 19,
  2026 edition, same repository and commit; §13.3.1, Definition 13.10, p. 68 (a different object, named in
  4.4).
- [Stacks] The Stacks project authors, *The Stacks project*, Properties of Schemes, Tag 01Q3,
  condition (5): on a quasi-compact scheme with an ample invertible sheaf `L`, every quasi-coherent module is
  the sum of the images of the maps `Γ(X, F ⊗ L^n) ⊗ L^(−n) → F`, `n ≥ 1` (the route of AdicSpacesPartIV
  §F1.19).
