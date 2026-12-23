# Roadmap: twisted bundles and hermitian pencils, part III: transport of relative classes, dilated families and the geometric deformation statement

**Summary.** This roadmap serves the Tate conjecture for divisors on smooth projective schemes of
dimension at most two over a finite field, the statement that classes of line bundles span the
Frobenius-fixed part of H²(X_F̄, ℚ_ℓ(1)), which TwistedBundlesAndHermitianPencils deduces from its
exclusion statement, and through it the finiteness of Tate–Shafarevich groups and the formula for
the rank and leading coefficient of the L-function of an abelian variety over a global function
field, which DivisorClassesOnSurfacesOverFiniteFields is planned to deduce. It is the third part of
the TwistedBundlesAndHermitianPencils series, and the planned fourth and fifth parts stand between
it and that goal: the fifth is to prove the exclusion statement from the geometric deformation
statement proved here and from the compression statement of the fourth, which is applied to the
deformation data built here.

The objects are étale cohomology classes of pairs (X, Z) with coefficients ℤ/n, and three ways of
moving them. A finite map of pairs that is an isomorphism near the boundary descends classes that
vanish on curves. A finite cover of a base curve extends the classes of a marked fibre. A dilatation
divides a section x by a high power of a gauge along the bad fibres of a family, and makes
restriction to the dilated divisor bijective on cohomology supported there. Families of sheets over
a base curve carry these moves from one surface to another.

The headline theorems are these.

- **Descent.** Let k be algebraically closed and f : (P, ∂P) → (Q, ∂Q) a finite map of pairs of
  k-schemes with f⁻¹(∂Q) = ∂P, where P is projective, integral and of dimension 2, ∂P is integral of
  dimension 1, Q is separated of finite type, and f is an isomorphism over an open subset of Q that
  meets f(∂P). Then for every n ≥ 1, every class of H²(P, ∂P; ℤ/n) whose image in H²(P; ℤ/n)
  vanishes on every curve is pulled back from H²(Q, ∂Q; ℤ/n).
- **Extension.** Let k be algebraically closed and n ≥ 1 invertible in k; let S be a curve over k,
  U ⊂ S open and φ a point of S outside U. Let p : X → S be proper and Z ⊂ X closed, both smooth over
  U, with a fibre over a point of U whose complement X_σ ∖ Z_σ is affine and smooth of dimension 2.
  Then there are a finite flat cover f : B → S of curves, étale over U, and a point m over φ such that
  every class of H²(X_m, Z_m; ℤ/n) extends to the pair over f⁻¹(U) ∪ {m}.
- **Depth.** Let k be algebraically closed, s : X → B separated of finite type over a base curve, x a
  section of a line bundle cutting out D ⊂ X, and g a gauge on B with nonempty good locus over which
  D is smooth. Then there is N₀ such that for every N ≥ N₀, every map of base curves r : C → B and
  every gauge δ on C with nonempty good locus that equals (r^*g)^N near its zeros, every dilatation of
  x by δ, affine over X and flat and locally of finite type over C, has this property: restriction to
  the zero scheme of the dilated section is bijective on cohomology supported over the zeros of δ,
  for every n invertible in k.
- **Geometric deformation statement.** Let k be an algebraically closed field algebraic over a
  finite field of characteristic p, and Y a smooth projective integral surface over k. Then some
  panel U over k, smooth along with its boundary curve, maps to Y isomorphically over a nonempty open
  subset, and for every prime ℓ ≠ p one set of deformation data for U is sufficient at every power
  ℓ^t.

TwistedBundlesAndHermitianPencils supplies pairs, relative classes, the classes that vanish on
curves and root data. TwistedBundlesAndHermitianPencilsPartII supplies sheets, families of sheets
over a base curve with their gauges, the pencil joining two sheets and the endpoint sheet.
RankGapsOnThickCrosses supplies flags, split flags and panels. EtaleCohomologyFoundations supplies
proper base change, local acyclicity, finiteness, monodromy and cohomology with supports, and gains
a section on proper excision. SchemeAndStackFoundations supplies resolution of curves and the
henselisation of a pair, and gains a section on dilatations. AdicEtaleGeometry supplies
approximation over henselian pairs, and gains a section on its form uniform over a base.

Below, Layer 1 defines marked covers and extension, proves three lemmas on curves and the descent
and extension statements. Layer 2 defines paths, dilated families, evaluations, travels and painted
flags, dilatations, hulls and echoes, and proves the depth statement. Layer 3 defines docks and
routes, proves the travel statement, defines deformation data and their sufficiency, and proves the
geometric deformation statement.

## Conventions

**(i) Schemes, coefficients and pairs.** All schemes lie in one universe, as in
TwistedBundlesAndHermitianPencils Conventions (i); k is a field. The formal library states the
statements of §§17–25 for fields and schemes in universe 0 (OAI26lib, SurfaceTate/Transport.lean,
SurfaceDeformation/Bridge.lean and SurfaceDeformation/Dilation.lean): that case of each statement
is a target of this roadmap beside the general one, and follows from it by specialisation; the
status "proved in the collection's Lean development" (Conventions (v)) is that of this case.
Cohomology is étale cohomology, Mathlib's `CategoryTheory.Sheaf.H` on the small étale site
`AlgebraicGeometry.Scheme.smallEtaleTopology`.
Coefficients are ℤ/n with n ≥ 1; n is invertible in k only where a statement says so. Pairs (X, Z),
the relative groups H^i(X, Z; ℤ/n) := H^i(X, j_!j^*ℤ/n) for the open complement j of Z, the map
π : H^i(X, Z; ℤ/n) → H^i(X; ℤ/n), maps of pairs and their long exact sequence are those of
TwistedBundlesAndHermitianPencils §4.3; the extension by zero j_! along the étale j is Tau Ceti's
`AlgebraicGeometry.Scheme.Hom.smallEtaleExtensionByZero`. A map of pairs f : (X, Z) → (X′, Z′) is
a morphism with f(Z) ⊂ Z′, and f^* commutes with π and with the long exact sequence
⋯ → H^(i−1)(Z) → H^i(X, Z) → H^i(X) → H^i(Z) → ⋯; the groups depend only on the closed set
underlying Z, which is read with its reduced structure. For a closed set S ⊂ X, H^i_S(X; ℤ/n) is
cohomology with supports in S, with its localisation sequence, excision along open sets containing
S and the Mayer–Vietoris sequence (EtaleCohomologyFoundations §0.7). The *pair of a flag* F on X
(RankGapsOnThickCrosses §1.1) is (X, D_1), D_1 = {x = 0}. A morphism f with F = f^*F′ is a map of
pairs with f⁻¹(D′_1) = D_1. For a root datum ζ of order n (TwistedBundlesAndHermitianPencils
Conventions (iii)) and a line bundle L on X, c₁^ζ(L) := ζ_*⁻¹c₁(L) ∈ H²(X; ℤ/n), where c₁ is the
Kummer class of TwistedBundlesAndHermitianPencils §1.1 with its sign (Conventions (v) there).

**Checks.**

- The sign of c₁^ζ: on ℙ¹ over an algebraically closed field with n invertible, ζ_*c₁^ζ(O(1)) =
  c₁(O(1)) has trace +1, so c₁^ζ(O(1)) is the generator of H²(ℙ¹; ℤ/n) ≅ ℤ/n that ζ_* sends to
  the class of trace +1. The opposite sign of the Kummer boundary would give −1, a different class
  when n ≥ 3; for n ≤ 2, −1 = +1 in ℤ/n and this Check does not separate the two signs.
- The dependence on ζ: for a unit u of ℤ/n, (ζ∘u)_* = ζ_* ∘ (u·), so c₁^(ζ∘u)(L) = u⁻¹·c₁^ζ(L).
  A convention with u in place of u⁻¹ agrees with this one for n = 3 and u = 2 (2⁻¹ = 2 in ℤ/3),
  but not for n = 5 and u = 2: there c₁^(ζ∘2)(O(1)) = 3·c₁^ζ(O(1)) on ℙ¹, not 2·c₁^ζ(O(1)).
- The pair of the coordinate flag (x, y, w) of ℙ² is (ℙ², line); for X = ℙ¹ and Z = {0}, the
  identity is a map of pairs (ℙ¹, {0}) → (ℙ¹, {0, ∞}) but not in the other direction.

**(ii) Curves, base curves, places and degrees.** Curves over k, curves on a k-scheme and "vanishes
on curves" are as in TwistedBundlesAndHermitianPencils Conventions (ii): a curve over k is a smooth
projective connected k-scheme of dimension one. A *base curve* (TwistedBundlesAndHermitianPencilsPartII
§3.1(b), a base over k) is a smooth projective integral k-scheme of dimension one with its structure
map; a smooth connected scheme is integral, so base curves are the curves over k. A *place* of a base
curve is a k-point, identified with its closed point. The degree of a line bundle on a base curve is
deg L = χ(L) − χ(O) (AlgebraicModuliForArithmeticGeometryPartII §0.1). For a panel, sheet, family
or dilated family P, P.X denotes its scheme.

**(iii) Regular sections, gauges and families.** A section of a line bundle is *regular* if its
germ is a nonzerodivisor in every local ring; a function is a section of the trivial bundle. A closed
immersion is *cut out* by a section t of a line bundle if its ideal at every point is generated by the
germ of t (no Cartier condition), and its j-th thickening is the closed subscheme cut out by t^j.
Gauges are those of TwistedBundlesAndHermitianPencilsPartII §3.1(a): a gauge on T is a pair (Λ, t)
of a line bundle Λ and a section t of Λ; its *good locus* good(t) is the open set where t generates
Λ, and bad(t) is its complement; gauges multiply and pull back, their isomorphism classes form a
commutative monoid, and g | g′ if g′ ≅ g·h for a gauge h. An equality of gauges on an open, such as
δ = (r^*g)^N there, is an isomorphism of pairs over that open. On its good locus a gauge trivialises its line bundle, Λ ≅ O by t ↦ 1; "δ pulls back to 1 along
u : V → T" means that u maps into good(δ), and then u^*δ is read as the function 1. For a family M
of degree d over a scheme S (TwistedBundlesAndHermitianPencilsPartII §3.1(c)) write M.p for its cover
of the projective plane ℙ²_S, s = π∘M.p : M.X → S, F_M for the flag of M.p
(TwistedBundlesAndHermitianPencilsPartII §1.2), D_M = {x_M = 0}, and ink(M) for its ink, a gauge on
S. By TwistedBundlesAndHermitianPencilsPartII §1.2(a), stated there over every base scheme, F_M lies
over s in degree d (RankGapsOnThickCrosses §1.2), D_M → S × ℙ¹ is a cover of degree d, the base
change of M.p along the line {x = 0}, and s and D_M → S are proper and flat. Flags painted from a
family are defined in 20.5.

**(iv) Classical inputs are theorems.** A known result the formal library takes as a class is a
cited theorem here, never a hypothesis. The homes are: (EB), the exactness and base-change package
for integral direct images (RankGapsOnThickCrosses Conventions (iii); the facts of it used here,
exactness of finite pushforward and base change of integral pushforward, are
SchemeAndStackFoundations §2.11); proper base change for torsion complexes
(EtaleCohomologyFoundations §F.2.1); local acyclicity of smooth morphisms and cospecialisation
(EtaleCohomologyFoundations §F.2.3); finiteness of the cohomology of proper schemes over a
separably closed field, affine vanishing and lisse direct images (EtaleCohomologyFoundations §F.3);
finite lisse sheaves as π₁-sets (EtaleCohomologyFoundations §F.0.2); topological invariance
(EtaleCohomologyFoundations §F.0.4); compact-support vanishing on smooth affine schemes and weak
Lefschetz (EtaleDualityAndPerverseSheaves §4.1); proper excision (EtaleCohomologyFoundations
§F.2.8); homotopy invariance (LefschetzPencilsAndVanishingCycles §2.5); resolution of curves
(SchemeAndStackFoundations §4.13, with the finiteness of normalisations in finite extensions of
SchemeAndStackFoundations §0.20 and the smoothness of regular schemes locally of finite type over a
perfect field, Tau Ceti `AlgebraicGeometry.Scheme.Hom.smooth_of_isRegularLocalRing_stalk`; the
case in dimension at most one of the resolution statement (R₀) that the formal library takes as a
class, DivisorClassesOnSurfacesOverFiniteFields §10.6; Scope and ownership below); the Leray
spectral sequence (SchemeAndStackFoundations §2.2); the henselisation of a pair
(SchemeAndStackFoundations §§0.12–0.14); excision along étale maps (PurityForFlatCohomology
§0.2); degrees on curves (AlgebraicModuliForArithmeticGeometryPartII §0.1); dilatations
(SchemeAndStackFoundations §5.14); approximation over henselian pairs with its uniform form over a
base (AdicEtaleGeometry §§A1.0.4 and A1.17); total spaces of line bundles (Tau Ceti
`TauCeti.AlgebraicGeometry.totalSpace`). Each route names those it uses.

**(v) Sources.** OAI26lib is cited by file, relative to the folder
lean/OAI/AlgebraicGeometry/FunctionFieldBSD of its repository, and by declaration; library
identifiers appear only in Locator lines. OAI26TCD is cited by printed number and page. Status lines
carry these status words: "definition"; "T1", the route written is complete from Mathlib, Tau
Ceti and the cited sections; "T2", the statement is exact and the route names the formal library's
steps in order, the detailed proof being the formal library's at the files named; "applied", the
statement is a cited section applied to the data; and "proved in the collection's Lean
development", the formal library has a declaration with a closed proof at the locator, for fields
and schemes in universe 0 (Conventions (i)); nothing in this roadmap rebuilds that proof. An "added
general form" is a section stating the formal library's form at a greater generality (Conventions
(vi)).

**(vi) Section ids.** A citation §n(x), where x is the j-th letter of the alphabet, means the
section §n.j, as in TwistedBundlesAndHermitianPencils; §n with 17 ≤ n ≤ 25 means the sections n.j
together. Where a statement is proved at a generality beyond the formal library's form, both are
sections: the formal library's form (18.1, 19.1, 23.3) is said to follow from the general one (18.2,
19.2, 23.4).

**(vii) Formal statements.** The pinned libraries have schemes and the morphism properties used,
étale cohomology on the small étale site with pullback along morphisms of schemes (Tau Ceti
`CategoryTheory.Sheaf.H.pullback` along `AlgebraicGeometry.Scheme.Hom.smallEtalePullback`) and
extension by zero along étale morphisms (so that the relative groups of a pair can be formed),
relative cohomology of a morphism of a site (Tau Ceti `CategoryTheory.Sheaf.relativeH'`, which
gives cohomology with supports), invertible sheaves with their pullbacks, tensor products and duals,
and total spaces. In `Suggested.lean` the constant sheaf ℤ/n is `constantZMod`, the coefficient
sheaf j_!j^*ℤ/n of the pair (X, X ∖ U) of an open U is `pairCoefficients`, π is `pairToAbsolute`,
the pullback H^i(Y; G) → H^i(X; f^*G) along f : X → Y is `etalePullbackH`, curves over k are
`IsCurve` and vanishing on curves is `VanishesOnCurves` (Conventions (ii)). The pins do not invert
the base-change morphism of extension by zero along a morphism of schemes, so the pullback of
relative classes along a map of pairs is not formed there. For f : X → Y, an open U ⊂ Y with
inclusion j_U, and V = f⁻¹(U) with inclusion j_V, the canonical morphism
(j_V)_!(j_V)^*ℤ/n → f^*((j_U)_!(j_U)^*ℤ/n) is `pairExchange`: the transpose, under the adjunction
(j_V)_! ⊣ (j_V)^*, of the identification of (j_V)^*ℤ/n with the restriction of
f^*((j_U)_!(j_U)^*ℤ/n) to V. It is an isomorphism, both sides having stalk ℤ/n at the geometric
points of V and 0 at the others. So for the map of pairs f : (X, X ∖ V) → (Y, Y ∖ U), whose
boundary is the whole preimage of the boundary, "v = f^*u for some u" is `IsPairPullback`: the image
of v under `pairExchange` is the pullback of some u. In this form `Suggested.lean` states 18.2 as
`isPairPullback_of_vanishesOnCurves`, 18.1 as `isPairPullback_of_vanishesOnCurves_of_isAlgebraic`,
19.2 as `exists_markedCover_extends` and 19.1 as `exists_markedCover_extends_of_isAlgebraic`. The
pins lack restriction maps of étale cohomology with supports along a closed immersion, which 22.4
needs; the flags and panels of RankGapsOnThickCrosses, which 23.3, 23.4 and 25.1 need; and the
Kummer class c₁ (TwistedBundlesAndHermitianPencils Conventions (vi)), which 25.1 needs. So those
headlines are not stated there, and the module docstring of `Suggested.lean` records what each
lacks.

**Checks.**

- `pairExchange` is not the zero morphism, and the statements need that: for the structure
  morphism f : ℙ¹ → Spec k over an algebraically closed k, n ≥ 2 invertible in k and U = Spec k,
  `IsPairPullback` holds only for v = 0 in H²(ℙ¹; ℤ/n) ≅ ℤ/n, as H²(Spec k; ℤ/n) = 0 and
  `pairExchange` is injective. With the zero morphism in its place it would hold for every v, and
  18.2 would say nothing.

## Layer 1: transport of relative classes along finite maps and marked covers

The layer works over a field k with coefficients ℤ/n. Its statements concern H¹ and H² of pairs of
k-schemes: classes vanishing on curves descend along finite maps (18.1–18.2), and classes of a
marked fibre extend over a cover of the base curve (19.1–19.2).

### 17.1 Covers of a curve marked over a point

Let S be a curve over k, U ⊂ S open and φ a k-point of S. A *cover of (S, U) marked over φ*
(`MarkedCover`) consists of a curve B over k, a k-morphism f : B → S that is finite, flat,
surjective and étale over U, an open set W ⊂ B and a k-point m of W with f(m) = φ and
W = f⁻¹(U) ∪ {m}. Its *degree* is the rank of the finite locally free f.

Prove:

- (a) f is finite locally free of constant rank e ≥ 1, S being connected; if k is algebraically
  closed, the fibre of f over every k-point of U consists of exactly e distinct k-points;
- (b) every finite surjective k-morphism B → S of curves over k is flat, B being reduced with no
  embedded points and S a regular curve, so that O_B is torsion-free over the local rings of S;
- (c) if φ ∈ U, then W = f⁻¹(U).

Route. (a): finite flat over the connected noetherian S is finite locally free of locally constant,
hence constant, rank; e ≥ 1 by surjectivity; over U, f is finite étale of rank e, and over an
algebraically closed field a finite étale k-scheme of rank e is e reduced k-points. (b): a finitely
generated torsion-free module over a discrete valuation ring is free. (c) is the definition.

**Checks.**

- The identity B = S, f = id, m = φ is a cover marked over φ of degree 1 when U is nonempty, with
  W = U ∪ {φ}: S ∖ U is then finite, so W is open.
- For U = ∅ there is no cover marked over φ: W = {m} would be an open point of the curve B, while a
  closed point of an irreducible scheme of dimension one is not open.

Locator: OAI26lib, SurfaceTate/Transport.lean (Cover). Status: definition.
*Needs:* Mathlib `AlgebraicGeometry.IsFinite`, `AlgebraicGeometry.Flat`, `AlgebraicGeometry.Etale`.

### 17.2 Extension of relative classes along a marked cover

Let (X, Z) be a pair and p : X → S, with S, U and φ as in 17.1. For a cover (B, f, W, m) of (S, U)
marked over φ, let X_W = X ×_S W with boundary Z_W, the preimage of Z, and X_m ⊂ X_W the fibre over
m with boundary Z_m, the preimage of Z_W. The inclusion X_m → X_W is a map of pairs. The cover
*extends (X, Z, p) at level n* (`MarkedCover.Extends`) if restriction
H²(X_W, Z_W; ℤ/n) → H²(X_m, Z_m; ℤ/n) is onto.

Prove:

- (a) the condition does not depend on the choice of fibre products: two cartesian squares over
  W → S and over m → W with these boundaries give isomorphic pairs, and the isomorphisms commute
  with the restriction maps.

**Checks.**

- At level n = 1 every cover extends, all groups being zero. For Z = X every cover extends, as
  H²(X_W, X_W; ℤ/n) = 0 = H²(X_m, X_m; ℤ/n) (TwistedBundlesAndHermitianPencils §4.3).
- A constant family: for a k-scheme F with a closed G ⊂ F, X = S × F, Z = S × G, and U nonempty,
  the identity cover extends at every level, since the projection (W × F, W × G) → (F, G) is a map of
  pairs whose composite with the inclusion of the fibre over m is the identity of (F, G).

Locator: OAI26lib, SurfaceTate/Transport.lean (Cover.Extends); pairs, NumberTheory/Transcendence
Deep/Et/SchPair.lean of the same repository (SchPair). Status: definition. The formal library
quantifies over all cartesian squares; by (a) this is the same condition.
*Needs:* §17.1; TwistedBundlesAndHermitianPencils §4.3.

### 17.3 One affine fibre

Let (X, Z) be a pair with p : X → S, and U ⊂ S open. (X, Z, p) has *one affine fibre over U* if for
some k-point σ of U the fibre X_σ has X_σ ∖ Z_σ affine and smooth of relative dimension 2 over k.

**Checks.**

- X = ℙ² × S and Z = ℓ × S for a line ℓ: X_σ ∖ Z_σ = 𝔸², affine and smooth of dimension 2. The same
  with Z = C × S for a smooth conic C: ℙ² ∖ C is affine, the complement of the zero scheme of a
  section of the ample O(2).
- X = ℙ² × S and Z = ∅: ℙ² is proper, connected and of positive dimension, hence not affine, so
  there is no affine fibre.

Locator: OAI26lib, SurfaceTate/Transport.lean (OneAffine). Status: definition.
*Needs:* Mathlib `AlgebraicGeometry.SmoothOfRelativeDimension`, `AlgebraicGeometry.IsAffineHom`.

### 17.4 Proper maps that are universal homeomorphisms over an open set

Let k be separably closed and n ≥ 1. Let g : X → Y be a proper morphism with Y of finite type over k
and X irreducible of dimension at most 1, and U ⊂ Y an open set with g(X) ∩ U ≠ ∅ over which g is a
universal homeomorphism. Put Z = Y ∖ U with its reduced structure. Prove:

- (a) Z ≠ Y;
- (b) g^* : H¹(Y; ℤ/n) → H¹(X; ℤ/n) is onto;
- (c) a class y ∈ H²(Y; ℤ/n) with g^*y = 0 and y|_Z = 0 is zero;
- (d) the hypothesis on g holds if g is proper and, for every field K, every K-point of Y in U lifts
  uniquely to X.

Route. (d): unique lifting of K-points for all fields K makes g|_U universally injective and
surjective; g|_U is proper, hence universally closed; a universally closed, universally injective and
surjective morphism is a universal homeomorphism, since its base changes are closed continuous
bijections. (a)–(c): proper excision (EtaleCohomologyFoundations §F.2.8) for g and Z gives the exact
sequence ⋯ → H^i(Y) → H^i(Z) ⊕ H^i(X) → H^i(E) → H^(i+1)(Y) → ⋯ with E = Z ×_Y X. The generic point
of X generizes a point mapping into the open U, so it maps into U; hence Z ≠ Y, and E is a closed
subset of the irreducible X missing its generic point, of dimension at most 0, so finite over k.
Then H^i(E; ℤ/n) = 0 for i > 0 (EtaleCohomologyFoundations §F.3, affine vanishing in dimension 0),
which gives (b) from surjectivity of H¹(Y) → H¹(Z) ⊕ H¹(X) and (c) from injectivity of
H²(Y) → H²(Z) ⊕ H²(X).

**Checks.**

- The normalisation g of a nodal cubic Y ⊂ ℙ² is an isomorphism over the complement U of the node,
  and Z is the node: H¹(Y; ℤ/n) ≅ ℤ/n (the loop through the node) maps onto H¹(ℙ¹; ℤ/n) = 0, and the
  kernel of H²(Y) → H²(Z) ⊕ H²(ℙ¹) = 0 ⊕ ℤ/n is zero, H²(Y; ℤ/n) ≅ ℤ/n being detected on the
  normalisation (n invertible in k).
- The condition g(X) ∩ U ≠ ∅, which forces U ≠ ∅, is needed: for Y = Spec k, X an elliptic curve
  over k and g its structure map, g is a universal homeomorphism over U = ∅ only, and with n > 1
  invertible in k, H¹(Y; ℤ/n) = 0 does not map onto H¹(X; ℤ/n) ≅ (ℤ/n)² ≠ 0, so (b) fails. At
  n = 1 every group is 0 and (b) holds.

Locator: OAI26lib, SurfaceTate/TransportDescent.lean (Over, Over.exc, low, step). Status: T1 given
the cited sections. The formal library proves the case where k is algebraically closed and g
satisfies the lifting condition of (d), with proper excision as a class; the statement here, for
separably closed k and universal homeomorphisms over U, goes beyond it.
*Needs:* EtaleCohomologyFoundations §§F.2.8 and F.3; Mathlib `AlgebraicGeometry.IsProper`,
`AlgebraicGeometry.UniversallyInjective`, `AlgebraicGeometry.UniversallyClosed`.

### 17.5 Classes vanishing on curves vanish on subschemes of dimension at most one

Let k be algebraically closed, n ≥ 1, P a projective k-scheme and c ∈ H²(P; ℤ/n) a class that
vanishes on curves. Prove: for every closed subscheme Y ⊂ P of dimension at most 1, c|_Y = 0.

Route. Noetherian induction on the closed set |Y|; by topological invariance
(EtaleCohomologyFoundations §F.0.4) Y may be taken reduced. For Y ≠ ∅ take an irreducible component
Y₀ with its reduced structure and a nonempty open S₀ ⊂ Y meeting no other component, so S₀ ⊂ Y₀.
Resolution of curves gives the normalisation g : C → Y₀, finite, as Y₀ is of finite type over k
(SchemeAndStackFoundations §0.20), and regular (SchemeAndStackFoundations §4.13), hence smooth over
the perfect k (Tau Ceti `AlgebraicGeometry.Scheme.Hom.smooth_of_isRegularLocalRing_stalk`, C
being of finite type over k), and an isomorphism over a dense open V₀ ⊂ Y₀; C is projective, being
finite over the projective Y₀; if dim Y₀ = 0, C = Y₀ is a point. Apply 17.4 to
C → Y₀ ⊂ Y with U = S₀ ∩ V₀, an open of Y over which C → Y is an isomorphism, so a universal
homeomorphism. If dim C = 1, C is a curve over k and c|_C = 0 as c vanishes on curves; if dim C = 0,
H²(C; ℤ/n) = 0. By 17.4(c), c|_Y = 0 once c|_Z = 0 for Z = Y ∖ U ⊊ Y, which holds by induction.

**Checks.**

- The degree matters: the analogue in degree 1 is false. For P a nodal plane cubic and n > 1
  invertible in k, the loop class of H¹(P; ℤ/n) ≅ ℤ/n is nonzero, while every curve h : C → P is
  constant or factors through the normalisation ℙ¹, where H¹(ℙ¹; ℤ/n) = 0; so the loop class
  vanishes on curves but not on Y = P. In degree 2, 17.4(c) applies.
- For P = ℙ² and k of characteristic ≠ 2, the class h of a line in H²(ℙ²; ℤ/2) ≅ ℤ/2 restricts to
  the generator on a line, so h does not vanish on curves, and the statement puts no condition on
  it.

Locator: OAI26lib, SurfaceTate/TransportDescent.lean (remove, vanish). Status: T1 given the cited
sections. The formal library proves the case of positive characteristic, with resolution as a class
(Scope and ownership below); the statement here, for every algebraically closed k, goes beyond it,
and its route uses resolution only for curves.
*Needs:* §17.4; SchemeAndStackFoundations §§0.20 and 4.13; EtaleCohomologyFoundations §F.0.4;
TwistedBundlesAndHermitianPencils §4.4; Tau Ceti
`AlgebraicGeometry.Scheme.Hom.smooth_of_isRegularLocalRing_stalk`.

### 17.6 Sheaves on a curve that are constant off a point

Let k be algebraically closed, W a smooth connected curve over k (not necessarily proper), m a
closed point of W and F an abelian sheaf on the small étale site of W whose restriction to W ∖ {m}
is constant. Prove: every element of the stalk F_m is the germ at m of a global section of F.

Route. Represent an element e of F_m by a section e′ over an étale neighbourhood (V, v) → (W, m);
shrink V to be connected with v the only point over m. Then V ∖ {v} is connected and F is constant
on it, so e′ restricts there to a constant a. The constant section a over W ∖ {m} and e′ over V
agree on V ×_W (W ∖ {m}) = V ∖ {v}; on V ×_W V the two pullbacks of e′ agree on the open diagonal,
which contains the only point (v, v) over m, and agree with a off it. The sheaf condition for the
étale cover {W ∖ {m}, V} of W glues them to a global section with germ e.

**Checks.**

- The hypothesis that F is constant off m is needed: for k of characteristic ≠ 2, W = 𝔾_m, m = 1
  and F the pushforward of ℤ/2 along the connected double cover t ↦ t², the stalk F_m is (ℤ/2)²
  (the two points ±1 over m), while the global sections are H⁰ of the connected cover, ℤ/2, whose
  germs form the diagonal.

Locator: OAI26lib, SurfaceTate/Puncture.lean and SurfaceTate/Split.lean (the formal library maps F,
injectively on stalks, to the product of a sheaf supported at m and the constant sheaf of its generic
stalk). Status: T1.
*Needs:* Mathlib `AlgebraicGeometry.Scheme.smallEtaleTopology`, `AlgebraicGeometry.Etale`.

### 18.1 Descent of curve-zero classes over an algebraic closure of a finite field

Let k be algebraically closed and algebraic over a finite field. Let (P, ∂P) and (Q, ∂Q) be pairs
over k with P projective over k, integral and of dimension 2, ∂P the image of a closed immersion of
an integral scheme of dimension 1, and Q separated of finite type over k. Let f : (P, ∂P) → (Q, ∂Q)
be a map of pairs over k with f finite and f⁻¹(∂Q) = ∂P, and suppose that some open V ⊂ Q has
f⁻¹(V) → V an isomorphism and contains f(x) for some x ∈ ∂P. Let n ≥ 1 with n ≠ 0 in k and
v ∈ H²(P, ∂P; ℤ/n) curve-zero (TwistedBundlesAndHermitianPencils §4.4). Then v = f^*u for some
u ∈ H²(Q, ∂Q; ℤ/n).

This is the case of 18.2 where k is algebraic over a finite field and n is invertible in k.

Locator: OAI26lib, SurfaceTate/Transport.lean (Transport.descend), SurfaceTate/TransportDescent.lean
(descend); the class inputs are taken at Assembly/TateSurface.lean. Status: T1 given the cited
sections (EtaleCohomologyFoundations §F.2.8 among them); proved in the collection's Lean development.
*Needs:* §18.2.

### 18.2 Descent of curve-zero classes

Let k be algebraically closed of any characteristic and n ≥ 1. Let (P, ∂P), (Q, ∂Q), f and V be as
in 18.1. Then every v ∈ H²(P, ∂P; ℤ/n) whose image π(v) ∈ H²(P; ℤ/n) vanishes on curves (a
curve-zero class, TwistedBundlesAndHermitianPencils §4.4) is f^*u for some u ∈ H²(Q, ∂Q; ℤ/n).

Route (coefficients ℤ/n throughout; groups of pairs read on reduced boundaries).

- *The boundary.* f restricts to a finite map ∂P → ∂Q, and ∂P is irreducible of dimension 1. Over
  U = V ∩ ∂Q it is the base change of the isomorphism f⁻¹(V) → V, as f⁻¹(∂Q) = ∂P, so a universal
  homeomorphism, and f(x) ∈ U. By 17.4(b), f^* : H¹(∂Q) → H¹(∂P) is onto.
- *The excision square.* Put Z = ∂Q ∪ (Q ∖ V), closed. f is proper and an isomorphism over
  Q ∖ Z ⊂ V, so proper excision (EtaleCohomologyFoundations §F.2.8) gives the exact sequence
  ⋯ → H²(Q) → H²(Z) ⊕ H²(P) → H²(f⁻¹Z) → ⋯.
- *Dimension.* The generic point η of P maps outside Z: f(η) ∈ ∂Q would put η in the closed ∂P,
  forcing dim P ≤ 1; and f(η) ∈ V, as η generizes x and f(x) ∈ V. So f⁻¹(Z) is a proper closed
  subset of the irreducible surface P, of dimension at most 1, and 17.5 gives π(v)|_(f⁻¹Z) = 0.
- *Gluing.* Exactness at H²(Z) ⊕ H²(P) applied to (0, π(v)) gives w ∈ H²(Q) with w|_Z = 0 and
  f^*w = π(v); in particular w|_(∂Q) = 0.
- *Correction.* By the long exact sequence of (Q, ∂Q), w = π(u₀) for some u₀ ∈ H²(Q, ∂Q). Then
  v − f^*u₀ has image 0 under π, so it is ∂(a) for some a ∈ H¹(∂P), ∂ the connecting map; a = f^*b
  for some b ∈ H¹(∂Q), and by naturality of ∂ for the map of pairs f, v = f^*(u₀ + ∂b).

Classes used: proper excision, resolution of curves in dimension at most 1 (through 17.5), and the
long exact sequence of a pair. The route uses n ≥ 1 only; the field enters through 17.5 (perfect, for
the smoothness of normalisations) and 17.4 (separably closed).

**Checks.**

- For P = Q, ∂P = ∂Q and f the identity, every class descends, curve-zero or not; the statement is
  about classes on P that need not come from Q when f is not an isomorphism.
- For P = ℙ² and ∂P a smooth conic, H²(P, ∂P; ℤ/2) ≅ ℤ/2 when char k ≠ 2: H¹(∂P) = 0 and
  H²(ℙ²; ℤ/2) → H²(∂P; ℤ/2) is multiplication by the degree 2, which is zero. Its generator v has
  π(v) = h, the class of a line, which restricts to the generator on a line, so v is not
  curve-zero; the curve-zero subgroup is 0 and the statement holds trivially for every f.
- For n = 1 all groups vanish.

Locator: OAI26lib, SurfaceTate/TransportDescent.lean (descend, correct); proper excision, the
formal library's class at NumberTheory/Transcendence Deep/PBC/ExcSpec.lean and
Deep/ProjectiveLine/Induction.lean of the same repository. Status: added general form (Conventions
(vi)); T1 given the cited sections.
*Needs:* §§17.4 and 17.5; TwistedBundlesAndHermitianPencils §§4.3 and 4.4; EtaleCohomologyFoundations
§F.2.8.

### 19.1 Extension over a marked cover over an algebraic closure of a finite field

Let k be algebraically closed and algebraic over a finite field; S a curve over k, U ⊂ S open and φ
a k-point of S not in U; (X, Z) a pair with p : X → S proper and smooth over U, Z the image of a
closed immersion D → X with D → S smooth over U, with one affine fibre over U (17.3); ℓ a prime with
ℓ ≠ 0 in k, and t ≥ 0. Then some cover of (S, U) marked over φ (17.1) extends (X, Z, p) at level ℓ^t
(17.2).

This is the case n = ℓ^t of 19.2 over a field algebraic over a finite field.

Locator: OAI26lib, SurfaceTate/Transport.lean (Transport.lift), SurfaceTate/TransportProof.lean
(transport). Status: T2; proved in the collection's Lean development.
*Needs:* §19.2.

### 19.2 Extension over a marked cover

Let k be algebraically closed and n ≥ 1 invertible in k. Let S, U, φ, (X, Z), p and D be as in 19.1,
with one affine fibre over U at a k-point σ. Then some cover of (S, U) marked over φ extends
(X, Z, p) at level n.

Route. Let j : X ∖ Z → X be the open immersion and R^i the i-th direct image along p of the relative
cochains j_!ℤ/n; by proper base change (EtaleCohomologyFoundations §F.2.1) its stalk at a geometric
point s̄ of S is H^i(X_s̄, Z_s̄; ℤ/n).

- (1) *The affine fibre.* H^i(X_σ, Z_σ; ℤ/n) is finite (EtaleCohomologyFoundations §F.3 for X_σ and
  Z_σ, and the long exact sequence) and vanishes for i < 2: as X_σ is proper,
  H^i(X_σ, Z_σ; ℤ/n) = H^i_c(X_σ ∖ Z_σ; ℤ/n), which is 0 for i < 2 by compact-support vanishing on
  the smooth affine surface X_σ ∖ Z_σ (EtaleDualityAndPerverseSheaves §4.1). EtaleCohomologyFoundations
  §F.7 states the case of a smooth ample hyperplane section of a smooth projective variety.
- (2) *Lisse over U.* Over U, p and D → S are proper and smooth, so they are universally locally
  acyclic and their cospecialisation maps are bijective (EtaleCohomologyFoundations §F.2.3); hence
  R^i p_*ℤ/n and R^i(p|_D)_*ℤ/n are finite locally constant on U (EtaleCohomologyFoundations §F.3),
  and so is R^i|_U, which sits between them in the long exact sequence of the pair, an extension of a
  kernel by a cokernel of maps of finite locally constant sheaves on the connected U. U contains σ,
  so R^i|_U = 0 for i < 2 by (1).
- (3) *The cover.* R²|_U is a finite locally constant sheaf on the connected U, so it corresponds to a
  finite continuous π₁(U)-set (EtaleCohomologyFoundations §F.0.2); the kernel of the action is open,
  and R² becomes constant on the corresponding connected finite étale cover U′ → U. Let B be the
  normalisation of S in U′, that is in the function field of U′, a finite separable extension of
  that of S. It is finite over S, the coordinate rings of the affine opens of S being normal
  Noetherian domains of finite type over k, whose integral closures in finite separable extensions
  of their fraction fields are finite (SchemeAndStackFoundations §0.20); being normal of dimension 1,
  B is regular (SchemeAndStackFoundations §4.13). So B is a regular, hence smooth (Tau Ceti
  `AlgebraicGeometry.Scheme.Hom.smooth_of_isRegularLocalRing_stalk`, k being perfect), projective
  connected curve over k with f : B → S finite, surjective, flat (17.1(b)) and étale over U, where
  f⁻¹(U) = U′. Choose a k-point m of B over φ and put W = f⁻¹(U) ∪ {m}, open as its complement is a
  finite set of closed points. Then (B, f, W, m) is a cover of (S, U) marked over φ.
- (4) *Over W.* Let R^i_W be the direct images for the base-changed pair (X_W, Z_W) over W. By proper
  base change R^i_W|_(W∖{m}) is the pullback of R^i|_U to U′: constant for i = 2 and zero for i < 2.
- (5) *Germs.* By 17.6 applied to R²_W on the smooth connected curve W, every element of the stalk
  (R²_W)_m is the germ of a global section.
- (6) *The edge map.* In the Leray spectral sequence H^a(W, R^b_W) ⇒ H^(a+b)(X_W, Z_W)
  (SchemeAndStackFoundations §2.2), R^b_W for b < 2 is supported on the closed point m, so
  H^a(W, R^b_W) = 0 for a > 0 and b < 2; hence no differential leaves or enters E^(0,2), and the edge
  map H²(X_W, Z_W) → H⁰(W, R²_W) is onto.
- (7) *Conclusion.* By proper base change (R²_W)_m = H²(X_m, Z_m), and the composite of the edge map
  with the germ map at m is restriction to the fibre. A class c on (X_m, Z_m) is the germ of a global
  section of R²_W by (5), which is the edge image of a class on (X_W, Z_W) by (6); that class restricts
  to c.

Classes used: finiteness, compact-support vanishing, proper base change, smooth specialisation, the
monodromy of finite lisse sheaves, resolution of curves in dimension 1 with finite normalisation in
a finite separable extension, Leray, and (EB) for the relative cochains of a pair.

**Checks.**

- For a constant family X = S × F, Z = S × G (17.2, Checks), the identity cover already extends; the
  route's cover is the identity there, R² being constant on U.
- The route needs n invertible in step (2): in characteristic p > 2 and for n = p, smooth
  specialisation fails, as in the Legendre family of elliptic curves H¹(E_λ; ℤ/p) is ℤ/p at an
  ordinary λ and 0 at a supersingular λ, so R¹ is not locally constant there.
- For n = 1 every cover extends; for U = ∅ there is no cover (17.1, Checks), and the hypothesis of
  an affine fibre over U excludes U = ∅.

Locator: OAI26lib, SurfaceTate/TransportProof.lean (one, lisse, transport); SurfaceTate/Family.lean,
SurfaceTate/Cover.lean, SurfaceTate/Split.lean, SurfaceTate/Puncture.lean, SurfaceTate/Edge.lean at
the declarations used there; the class inputs at NumberTheory/Transcendence
PeriodRelations/FinitePlaces/EtaleRealization/Finiteness.lean, Deep/PBC/Spec.lean and
Deep/ProjectiveLine/SmoothSpec.lean of the same repository. Status: added general form (Conventions
(vi)); the route is the formal library's route for 19.1, read at level n.
*Needs:* §§17.1, 17.2, 17.3 and 17.6; TwistedBundlesAndHermitianPencils §4.3;
EtaleCohomologyFoundations §§0.7, F.0.2, F.2.1, F.2.3 and F.3; EtaleDualityAndPerverseSheaves §4.1;
SchemeAndStackFoundations §§0.20, 2.2, 2.11 and 4.13; RankGapsOnThickCrosses Conventions (iii);
Tau Ceti `AlgebraicGeometry.Scheme.Hom.smooth_of_isRegularLocalRing_stalk`.

### Examples

- The identity cover of a curve over k, with U nonempty, is a cover marked over any of its points;
  it extends every constant family (17.2, Checks).
- The normalisation ℙ¹ → Y of a nodal plane cubic, an isomorphism off the node, is an instance of
  17.4 with H¹(Y; ℤ/n) ≅ ℤ/n, H¹(ℙ¹; ℤ/n) = 0 and H²(Y; ℤ/n) ≅ H²(ℙ¹; ℤ/n) ≅ ℤ/n for n invertible.

### Dependencies

17.1 uses Mathlib's morphism properties. 17.2 uses §17.1 and TwistedBundlesAndHermitianPencils
§4.3. 17.3 uses Mathlib. 17.4 uses EtaleCohomologyFoundations §§F.2.8 and F.3. 17.5 uses §17.4,
SchemeAndStackFoundations §§0.20 and 4.13, EtaleCohomologyFoundations §F.0.4,
TwistedBundlesAndHermitianPencils §4.4 and Tau Ceti's smoothness of regular schemes over a perfect
field. 17.6 uses Mathlib's étale site. 18.2 uses §§17.4 and 17.5,
TwistedBundlesAndHermitianPencils §§4.3 and 4.4 and EtaleCohomologyFoundations §F.2.8; 18.1 uses
§18.2. 19.2 uses §§17.1, 17.2, 17.3 and 17.6, TwistedBundlesAndHermitianPencils §4.3,
EtaleCohomologyFoundations §§0.7, F.0.2, F.2.1, F.2.3 and F.3, EtaleDualityAndPerverseSheaves §4.1,
SchemeAndStackFoundations §§0.20, 2.2, 2.11 and 4.13, RankGapsOnThickCrosses Conventions (iii) and
Tau Ceti's smoothness of regular schemes over a perfect field; 19.1 uses §19.2.

## Layer 2: dilated families, dilatations and echoes

The layer defines the families along which classes are carried (paths of a panel, dilated families
over a base curve, their evaluations at jets of paths, and travels), the flags painted from a family
of sheets, the dilatation of a section by a gauge and the hull of a family, and proves that a deep
enough dilatation along the bad fibres makes restriction to the dilated divisor bijective on
cohomology with supports there. Throughout, P is a panel of degree d over k (RankGapsOnThickCrosses
§1.2).

### 20.1 Paths of a panel and their jets

A *path* of P consists of:

- an affine k-scheme B, smooth of relative dimension 1, with a regular function τ on B whose zero
  scheme is a k-point b of B;
- a proper morphism π : X → B with a flag F split over π in degree d (RankGapsOnThickCrosses §1.2);
- a morphism i : P.X → X exhibiting P.X as the fibre of π over b, with i^*F the flag of P.

With t = π^*τ, the *jet* X_j (j ≥ 0) is the j-th thickening of X cut out by t, with the pulled-back
flag. Prove:

- (a) X_0 = ∅, X_j ⊂ X_(j+1), and X_1 is the fibre over b, so for j ≥ 1 the morphism i factors
  through X_j;
- (b) for an étale map e : B′ → B from an affine smooth curve with a k-point b′ over b, cut out by
  e^*τ near b′, the base change of the path along e (shrunk so that b′ is the only zero of e^*τ) is a
  path of P whose jets are isomorphic to those of the given path, compatibly with the inclusions and
  with the flags, since e induces isomorphisms on the infinitesimal neighbourhoods of b′ and b.

**Checks.**

- The product path: B = 𝔸¹ with coordinate τ, X = P.X × 𝔸¹ with the pulled-back flag and i the
  inclusion of the fibre over 0. Its jets are X_j = P.X × Spec k[τ]/(τ^j): empty for j = 0 and the
  fibre for j = 1.
- τ must cut out the reduced point: with τ = σ² for a coordinate σ, the zero scheme is the double
  point, and its "jets" would be the thickenings X_(2j) of the product path, so the first jet would
  already be nonreduced.

Locator: OAI26lib, SurfaceFlags/Path.lean (Panel.Path and its jets). Status: definition.
*Needs:* RankGapsOnThickCrosses §§1.1 and 1.2; Mathlib `AlgebraicGeometry.SmoothOfRelativeDimension`,
`AlgebraicGeometry.IsProper`.

### 20.2 Dilated families

A *dilated family of degree d over k* consists of a base curve C; a line bundle Δ on C with a
section δ and deg Δ ≥ 0; a scheme X carrying an ample line bundle; π : X → C; and a flag F on X over
π in degree d (RankGapsOnThickCrosses §1.2) with H ⊗ H_x⁻¹ ≅ π^*Δ. Its pair is (X, D_1), written
(L.X, D_L) for the dilated family L.

Prove:

- (a) if δ ≠ 0, then δ is regular, C being integral, and deg Δ ≥ 0 holds automatically
  (AlgebraicModuliForArithmeticGeometryPartII §0.1);
- (b) over π⁻¹(good(δ)) the section δ identifies H_x with H.

**Checks.**

- The constant dilated family of P over a base curve C: X = P.X × C with the pulled-back flag,
  Δ = O_C and δ = 1. Then H ⊗ H_x⁻¹ = O = π^*Δ, the flag lies over π in degree d by base change, and
  the exterior product of the ample H of P with an ample bundle of C is ample on X.
- deg Δ ≥ 0 excludes, on C = ℙ¹, the bundle Δ = O(−1) with its only section δ = 0.

Locator: OAI26lib, SurfaceDeformation/Dilation.lean (Dilation); the degree, IntersectionTheory/Defs.lean.
Status: definition.
*Needs:* RankGapsOnThickCrosses §§1.1 and 1.2; AlgebraicModuliForArithmeticGeometryPartII §0.1; Tau Ceti
`TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple`.

### 20.3 Evaluations

Let L = (C, Δ, δ, X, π, F) be a dilated family of degree d and R a path of P (20.1). An *evaluation*
of L at R consists of:

- a place c of C cut out by a regular section t_c of a line bundle of degree 1 on C;
- a morphism ι : P.X → X exhibiting P.X as the fibre of π over c, with ι^*F the flag of P;
- for every j ≥ 0 a k-morphism ι_j from the j-th jet of R to X, with ι_j^*F the flag of the jet,
  ι_j^*π^*δ = 1, and ι_j a closed immersion cut out by (π^*t_c)^j; the ι_j are compatible with the
  inclusions of jets and equal ι on the closed fibre (j ≥ 1).

Its *point* is c. So the jets of P in R are the infinitesimal neighbourhoods of the fibre of L over
c, on which δ is 1. Prove:

- (a) ι is a map of pairs (P.X, D_P) → (X, D_1) with ι⁻¹(D_1) = D_P, as ι^*x = x_P;
- (b) the point c lies in good(δ).

**Checks.**

- The constant dilated family of P (20.2, Checks) has an evaluation at the product path (20.1,
  Checks) at every place c: ι_j is the isomorphism P.X × Spec k[τ]/(τ^j) ≅ P.X × Spec(O_C/𝔪_c^j)
  given by a uniformiser at c.
- No evaluation exists at a place where δ vanishes, as ι_1^*π^*δ = δ(c) would be 0, not 1.

Locator: OAI26lib, SurfaceDeformation/Dilation.lean (Dilation.Eval). Status: definition.
*Needs:* §§20.1 and 20.2.

### 20.4 Travels

Let L be a dilated family of degree d, A a panel of degree d, R a path of P and κ ∈ ℕ. A *travel of
L from (A, R, κ)* consists of a path R_A of A, an evaluation φ of L at R_A, an integer e ≥ 1,
evaluations σ_1, …, σ_e of L at R at pairwise distinct points, and the inequality deg Δ ≤ κ·e. The
fibre map ι_φ of φ is a map of pairs (A.X, D_A) → (L.X, D_L) (20.3(a)).

**Checks.**

- If the base curve C has a place, the constant dilated family of P over C, with deg Δ = 0, has a
  travel from (P, R, 0) for the product path R, with φ an evaluation at a place and σ_1, …, σ_e
  evaluations at e distinct places, for any e ≥ 1 such that C has e places (20.3, Checks): the cost
  κ = 0 suffices because deg Δ = 0 ≤ 0·e.
- Places are needed: over k = ℝ the conic C : u² + v² + w² = 0 in ℙ² is a base curve with
  C(ℝ) = ∅, so it has no place. A dilated family over C, such as a constant one with deg Δ = 0, has
  no evaluation, hence no travel from any (A, R, κ): the degree bound does not supply the e ≥ 1
  evaluations.
- κ·e bounds the degree: a dilated family with deg Δ = 1 has no travel from (A, R, 0).

Locator: OAI26lib, SurfaceDeformation/Dilation.lean (Dilation.Travel). Status: definition.
*Needs:* §§20.1, 20.2 and 20.3.

### 20.5 Flags painted from a family

Let M be a family of degree d over a scheme S (TwistedBundlesAndHermitianPencilsPartII §3.1(c)),
with s, F_M and ink(M) as in Conventions (iii), and i : V → M.X a morphism. A flag G on V is
*painted from M along i* if s∘i maps into the good locus of ink(M), its line bundles are
H_x = H = i^*H_M, its sections x, y, w are those of F_M pulled back by i, and its marks are the marks
of M pulled back by i, read as sections of H ⊗ H_x⁻¹ = O_V through the trivialisation of the ink's
line bundle by its section on the good locus. Prove:

- (a) if s∘i maps into the good locus of ink(M), there is exactly one flag painted from M along i;
- (b) if G is painted from M along i, then for every j : V′ → V the flag j^*G is painted from M along
  i∘j;
- (c) the flags that TwistedBundlesAndHermitianPencilsPartII §3.1(e) puts on the sheets attached to
  M and on the base changes of M over the good locus of its ink are painted from M along the given
  maps.

Route. (a): the data are determined by i, and x, y, w have no common zero, being pulled back from
the coordinates of the projective plane. (b): pullback commutes with pullback and with the
trivialisation of the ink. (c): compare the definitions.

**Checks.**

- At a corner section σ of M (TwistedBundlesAndHermitianPencilsPartII §3.1(c)), σ^*m_(b,j) is the
  ink's section when j = i and 0 otherwise; so the painted marks of a base change of M over the good
  locus take the values δ_(ij) on the corner sections, as a split flag requires
  (RankGapsOnThickCrosses §1.2). Painting without the trivialisation of the ink would leave the marks
  as sections of the ink's line bundle, not of H ⊗ H_x⁻¹.

Locator: OAI26lib, SurfaceDeformation/Family.lean (Family.Painted, Painted.pull, Painted.unique).
Status: definition; (a)–(c) T1.
*Needs:* TwistedBundlesAndHermitianPencilsPartII §§1.2 and 3.1;
RankGapsOnThickCrosses §§1.1 and 1.2.

### 21.1 Dilatations

Let s : X → S, L a line bundle on X, x a section of L, r : T → S, and (Δ, δ) a gauge on T. A
*dilatation of x along r by δ*, the notion of SchemeAndStackFoundations §5.14 for the line bundle Δ
with its section δ, is (Y, f, b, y) with f : Y → X, b : Y → T, s∘f = r∘b, and y a section of
f^*L ⊗ b^*Δ⁻¹ with f^*x = b^*δ·y, such that for every scheme Z, all a : Z → X and c : Z → T with
s∘a = r∘c and every section u of a^*L ⊗ c^*Δ⁻¹ with a^*x = c^*δ·u, exactly one g : Z → Y has
f∘g = a, b∘g = c and g^*y = u. SchemeAndStackFoundations §5.14 proves, and this roadmap uses:

- (a) two dilatations of x along r by δ are isomorphic by a unique isomorphism compatible with
  f, b and y;
- (b) for an open X′ ⊂ X, (f⁻¹X′, f, b, y) is a dilatation of x|_(X′) along r by δ, and for an open
  T′ ⊂ T, (b⁻¹T′, f, b, y) is a dilatation of x along r|_(T′) by δ|_(T′);
- (c) replacing δ by a·δ for a unit a of T replaces y by (b^*a)⁻¹·y, with the same (Y, f, b).

**Checks.**

- The basic example: S = T = 𝔸¹ = Spec k[t], r the identity, X = Spec k[t, v] with L = O and x = v,
  and δ = t^N. The dilatation is Y = Spec k[t, v, u]/(t^N u − v) ≅ Spec k[t, u], with f(t, u) =
  (t, t^N u) and y = u; its zero scheme {u = 0} is {v = 0} ×_S T, and over t ≠ 0, f is an isomorphism.
- The universal property is not that of the blow-up of (δ, x): for x = 0 and δ = t on X = S = T =
  𝔸¹, the dilatation is Spec k[t, u]/(t·u), whose component {t = 0} is a line over the origin, while
  the blow-up of the ideal (t, 0) = (t) is X itself.

Locator: OAI26lib, SurfaceDeformation/Sprout.lean (Sprout). The source represents sections by
ambient functions satisfying its sheaf-membership predicate Reg (NumberTheory/Transcendence
Geo/Proj/Line.lean of the same repository, which the zero section satisfies), not by the regularity
of Conventions (iii); its structure asks this of y and of the test sections u, so its lifting and
uniqueness clauses are the universal property above. Status: definition.
*Needs:* TwistedBundlesAndHermitianPencilsPartII §3.1; SchemeAndStackFoundations §5.14; Tau Ceti
`TauCeti.AlgebraicGeometry.InvertibleSheaf`.

### 21.2 Existence of dilatations

If s is flat and separated of finite type, x is regular and cuts out D ⊂ X with D → S flat, r is flat
and affine, T is locally noetherian and δ is regular, then a dilatation of x along r by δ exists with
f affine, b flat and separated of finite type, and y regular. Over the good locus of δ, (Y, f, b) is
the base change X ×_S T; for any dilatation, the subscheme {y = 0} of Y is D ×_S T.

Route (applied). SchemeAndStackFoundations §5.14 with these data. Its clause (a) gives the closed
subscheme {x = δ·u} of the total space of pr_X^*L ⊗ pr_T^*Δ⁻¹ over X ×_S T as a dilatation, affine
over X ×_S T, hence over X as r is affine; with the uniqueness there, its clause (c) gives the base
change over the good locus and {y = 0} = D ×_S T for any dilatation; its clause (e) makes δ and x
regular on X ×_S T, so that by its clause (d) Y is locally Spec O[u]/(δu − x) = Spec O[x/δ], y is
regular, and b is flat; and b is separated of finite type as s is. The identity
O[u]/(δu − x) = O[x/δ] for a regular pair is also PerfectoidQuotientsPartII §Q7.5. The formal library
builds the same scheme through its total spaces and proves flatness by the local criterion along (δ)
(SurfaceDeformation/Principal.lean). The route uses of r only that it is affine, which makes f
affine, and no noetherian hypothesis on T: the flatness of SchemeAndStackFoundations §5.14(e) needs
neither the flatness of r nor a noetherian T. Its application in 21.4 has r finite and flat and T a
curve.

**Checks.**

- In the basic example of 21.1, all hypotheses hold and Y ≅ 𝔸² is flat over T with y = u regular.
- x regular is needed for flatness: for x = 0 (21.1, Checks) the dilatation Spec k[t, u]/(t·u) has
  the t-torsion element u, so b is not flat.

Locator: OAI26lib, SurfaceDeformation/SproutExists.lean (sprout_exists), SurfaceDeformation/SproutBase.lean
(the base change over the good locus, the zero scheme of y). Status: applied; proved in the
collection's Lean development.
*Needs:* §21.1; SchemeAndStackFoundations §5.14; Tau Ceti `TauCeti.AlgebraicGeometry.totalSpace`.

### 21.3 Hulls

Let M be a family of degree d over a base curve B, with s, F_M, D_M and ink(M) as in Conventions
(iii); C a base curve, r : C → B and (Δ, δ) a gauge on C. A *hull of M over r with gauge δ* consists
of: the good locus of δ is nonempty; a scheme X with f : X → M.X affine and π : X → C; a flag F on X
such that (X, f, π, x_F) is a dilatation of x_M along r by δ (with L = H_M); F lies over π in degree d;
H ⊗ H_x⁻¹ ≅ π^*Δ; and for every u : V → X along which δ pulls back to 1, the flag u^*F is painted from
M along f∘u (20.5). Prove:

- (a) if r^*(ink(M)) | δ, then good(δ) ⊂ r⁻¹(good(ink(M))), so for every u : V → X along which δ
  pulls back to 1, s∘f∘u maps into the good locus of the ink, and the flag painted along f∘u exists
  and is unique (20.5(a));
- (b) its *dilated family* (C, Δ, δ, X, π, F) is a dilated family of degree d (20.2): deg Δ ≥ 0, as δ
  is a nonzero section on the integral C (AlgebraicModuliForArithmeticGeometryPartII §0.1), and X
  carries the pullback of an ample line bundle of the projective plane over B along the affine
  composite X → M.X → ℙ²_B, which is ample.

**Checks.**

- If the ink of M is the unit gauge, r is the identity of B and δ = 1, then the hull is M.X with the
  flag painted from M along the identity, and its dilated family is (B, O, 1, M.X, s, F).

Locator: OAI26lib, SurfaceDeformation/Hull.lean (Hull, dilation). Status: definition.
*Needs:* §§20.2, 20.5 and 21.1; TwistedBundlesAndHermitianPencilsPartII §§1.2 and 3.1;
RankGapsOnThickCrosses §1.2; AlgebraicModuliForArithmeticGeometryPartII §0.1.

### 21.4 Existence of hulls

Let M, B, C, r and δ be as in 21.3. If r is finite and flat, the good locus of δ is nonempty and
r^*(ink(M)) | δ, a hull of M over r with gauge δ exists.

Route. In this route y′ denotes the dilated section, and y, w the second and third sections of
flags.

- *The dilatation.* Apply 21.2 to s : M.X → B (flat, separated, of finite type), x = x_M (regular,
  cutting out D_M, flat over B: Conventions (iii)), r (finite, hence affine), T = C (noetherian) and δ
  (regular, as C is integral and δ ≠ 0). It gives (X, f, π, y′) with f affine, π flat and separated
  of finite type, y′ regular, {y′ = 0} = D_M ×_B C, and X ×_C good(δ) = M.X ×_B good(δ).
- *The flag.* Write δ = r^*(ink(M))·h for a gauge h = (Λ_h, h). Put H := f^*H_M, H_x := f^*H_M ⊗ π^*Δ⁻¹,
  x := y′, and let y and w be the pullbacks of y_M and w_M. The marks are f^*(m_(b,i))·π^*h, sections
  of π^*(r^*Λ_ink ⊗ Λ_h) ≅ π^*Δ = H ⊗ H_x⁻¹ over the open where z = y + w generates H, as the marks
  of a flag are (RankGapsOnThickCrosses §1.1).
- *The flag lies over π in degree d.* d ≥ 2; π is flat, quasi-compact, locally of finite type and
  separated; y′ is regular; and {y′ = 0} → C × ℙ¹ is the base change along C × ℙ¹ → B × ℙ¹ of the
  cover D_M → B × ℙ¹ of degree d, hence finite, flat and of rank d. Moreover x, y, w have no common
  zero, since on {y′ = 0} the pullbacks of y_M and w_M do not vanish together.
- *Painting.* Over good(δ), δ trivialises Δ, the identification H_x ≅ H sends y′ to f^*x_M, and the
  marks become f^*m_(b,i)/r^*(ink), the marks of M read through the ink; so u^*F is painted along
  f∘u for u into π⁻¹(good(δ)) (20.5(b)).
- *Dilated family.* 21.3(b).

Classes used: those of 21.2 (SchemeAndStackFoundations §5.14) and degrees on curves.

**Checks.**

- The degenerate hull of 21.3, Checks, is the case of this construction with r = id and h = 1.

Locator: OAI26lib, SurfaceDeformation/Hull.lean (hull_exists). Status: T2; proved in the collection's
Lean development.
*Needs:* §§20.5, 21.2 and 21.3; TwistedBundlesAndHermitianPencilsPartII §§1.2 and 3.1;
RankGapsOnThickCrosses §§1.1 and 1.2; AlgebraicModuliForArithmeticGeometryPartII §0.1.

### 22.1 Echoes

For a closed immersion i : E → Y, a closed S ⊂ Y and n ≥ 1, E *echoes Y along S at level n* if
restriction H^q_S(Y; ℤ/n) → H^q_(i⁻¹S)(E; ℤ/n) is bijective for every q. Equivalently, restriction
RΓ_S(Y; ℤ/n) → RΓ_(i⁻¹S)(E; ℤ/n) is a quasi-isomorphism. Prove:

- (a) for an open V ⊂ Y containing S, E echoes Y along S if and only if E ∩ V echoes V along S
  (excision, EtaleCohomologyFoundations §0.7);
- (b) for an étale e : Y′ → Y such that e⁻¹(S) → S is an isomorphism of reduced closed subschemes, E
  echoes Y along S if and only if E ×_Y Y′ echoes Y′ along e⁻¹(S) (excision along étale maps,
  PurityForFlatCohomology §0.2, applied to the constant group scheme ℤ/n, which is étale, through
  the comparison of its supported fppf groups with étale cohomology with supports stated there);
- (c) for opens Y₁, Y₂ covering Y, if E ∩ Y₁, E ∩ Y₂ and E ∩ Y₁ ∩ Y₂ echo Y₁, Y₂ and Y₁ ∩ Y₂ along
  the traces of S, then E echoes Y along S (the Mayer–Vietoris sequence with supports,
  EtaleCohomologyFoundations §0.7, and the five lemma).

**Checks.**

- S = ∅: every E echoes Y. E = Y: E echoes Y along every S.
- S = Y = 𝔸¹ over an algebraically closed k: the origin echoes 𝔸¹ at every n invertible in k
  (homotopy invariance), while for n > 1 the two points {0, 1} do not: H⁰ restricts ℤ/n diagonally
  into (ℤ/n)². At n = 1 every group is 0 and every E echoes.
- The invertibility of n matters: in characteristic p the origin does not echo 𝔸¹ along 𝔸¹ at
  level p, as H¹(𝔸¹; ℤ/p) = k[t]/{f^p − f : f ∈ k[t]} is nonzero (the class of t), while H¹ of a
  point vanishes.

Locator: OAI26lib, SurfaceDeformation/Echo.lean (Echo, Echo.open_iff, Echo.excise_iff), and
SurfaceDeformation/EchoGlue.lean. Status: definition; (a)–(c) T1. The formal library asks for the
quasi-isomorphism of complexes.
*Needs:* EtaleCohomologyFoundations §0.7; PurityForFlatCohomology §0.2.

### 22.2 Echoes on pairs

Let (Y, E) be a pair with E the image of a closed immersion, S ⊂ Y closed, u : Y′ → Y the open
complement of S and E′ = u⁻¹(E). If E echoes Y along S at level n, then
u^* : H^q(Y, E; ℤ/n) → H^q(Y′, E′; ℤ/n) is bijective for every q.

Route (T1). The localisation triangles RΓ_S(Y) → RΓ(Y) → RΓ(Y′) and RΓ_(S∩E)(E) → RΓ(E) → RΓ(E′)
(EtaleCohomologyFoundations §0.7) form a map of triangles under restriction to E. The relative
complexes RΓ(Y, E) and RΓ(Y′, E′) are the fibres of RΓ(Y) → RΓ(E) and RΓ(Y′) → RΓ(E′) ((EB) for the
relative cochains of a pair, RankGapsOnThickCrosses Conventions (iii) and SchemeAndStackFoundations
§2.11, and TwistedBundlesAndHermitianPencils §4.3). The cofibre of RΓ(Y, E) → RΓ(Y′, E′) is then the
shifted fibre of RΓ_S(Y) → RΓ_(S∩E)(E), which is zero when E echoes Y along S.

**Checks.**

- S = Y: then Y′ = ∅ and the conclusion says H^q(Y, E; ℤ/n) = 0; the hypothesis says that
  restriction H^q(Y) → H^q(E) is bijective, and the long exact sequence of the pair gives the same.
- S = ∅: the hypothesis always holds and u is the identity.

Locator: OAI26lib, SurfaceDeformation/Echo.lean (Echo.pair). Status: T1 given (EB) and
EtaleCohomologyFoundations §0.7; proved in the collection's Lean development.
*Needs:* §22.1; TwistedBundlesAndHermitianPencils §4.3; EtaleCohomologyFoundations §0.7;
SchemeAndStackFoundations §2.11; RankGapsOnThickCrosses Conventions (iii).

### 22.3 Depth

Let k be a field, B a base curve, s : X → B, L a line bundle on X, x a section of L, g a gauge on B
and N ≥ 1. The section x is *deep for g at N* if: for every base curve C, every r : C → B and every
gauge δ on C with nonempty good locus such that δ = (r^*g)^N on some open of C containing the
complement of the good locus of δ; every dilatation (Y, f, b, y) of x along r by δ with f affine and b
flat and locally of finite type; every closed immersion E → Y cut out by y; and every n ≥ 1 with n ≠ 0
in k: E echoes Y along b⁻¹(C ∖ good(δ)) at level n.

**Checks.**

- If good(g) = B, every x is deep for g at every N: δ = (r^*g)^N near bad(δ) forces bad(δ) = ∅, and
  echoes along ∅ always hold.

Locator: OAI26lib, SurfaceDeformation/Sweep.lean (Deep). The formal library quantifies over its
Sprout structures, which are the dilatations of 21.1 with sections represented through its predicate
Reg (21.1, Locator). Status: definition.
*Needs:* §§21.1 and 22.1; TwistedBundlesAndHermitianPencilsPartII §3.1.

### 22.4 The depth statement

Let k be algebraically closed, B a base curve, s : X → B separated of finite type, L a line bundle on
X, x a section of L cutting out a closed D ⊂ X, and g a gauge on B with nonempty good locus. Suppose
D → B is smooth at every point mapping into the good locus of g. Then x is deep for g at N for all
large N.

Route (coefficients ℤ/n, n invertible in k; the bound N₀ is chosen before C, r, δ, the dilatation and
n).

- (1) *Charts and the bound.* Choose an affine open U ⊂ B containing the finite set B ∖ good(g) on
  which the line bundle of g is trivial, and write g = p on U for a function p; p is a nonzerodivisor
  and good(g) ∩ U = {p ≠ 0}. Cover s⁻¹(U) by finitely many affine opens X_α on which L is trivial;
  as X is separated, their finite intersections are affine opens of the same kind. On each, the chart
  D_α = D ∩ X_α is Spec A_α/(x) for a finitely presented O(U)-algebra A_α, smooth over O(U)[1/p].
  The uniform approximation over a base (AdicEtaleGeometry §A1.17, which refines AdicEtaleGeometry
  §A1.0.4) gives h_α, depending only on a presentation of A_α/(x). Put
  N₀ = max_α (2h_α + 1) over all the charts and their finite intersections.
- (2) *Reduction to the charts.* Let N ≥ N₀ and C, r, δ, (Y, f, b, y), E, n be as in 22.3. If
  bad(δ) = ∅ there is nothing to prove. Otherwise r is nonconstant: δ = (r^*g)^N ≠ 0 near bad(δ)
  excludes a constant r with value in bad(g), where r^*g would be the zero section, and if r were
  constant with value in good(g), δ would generate near bad(δ), so bad(δ) would be empty. Choose an
  affine open W′ ⊂ C containing bad(δ), inside r⁻¹(U) and inside an open where
  δ = (r^*g)^N, on which Δ is trivial; there δ = a·q^N for a unit a and q = r^*p, a nonzerodivisor on
  W′. By 22.1(a), restrict to b⁻¹(W′) ∩ f⁻¹(s⁻¹U), which contains Y_0 = b⁻¹(bad δ), as s∘f = r∘b;
  by 21.1(b)–(c) this is a dilatation of x|_(s⁻¹U) along r|_(W′) by q^N. By 22.1(c) and induction on
  the number of charts it suffices to show, for each chart X_α and each finite intersection of charts,
  that E_α = E ∩ Y_α echoes Y_α = f⁻¹(X_α) along Y_α ∩ Y_0. By the representability and uniqueness
  of SchemeAndStackFoundations §5.14 (21.2, route), Y_α = Spec A″ with
  A″ = (A_α ⊗_(O(U)) O(W′))[u]/(q^N u − x) and y = u. As b is flat and q is a nonzerodivisor on
  O(W′), q is a nonzerodivisor on A″.
- (3) *Approximation.* Let A″^h be the henselisation of A″ along qA″ (SchemeAndStackFoundations
  §0.12), a filtered colimit of étale A″-algebras C′ with A″/q ≅ C′/q, flat over A″ so that q is a
  nonzerodivisor on it (SchemeAndStackFoundations §§0.13–0.14). The map f gives an O(U)-algebra map
  A_α → A″ sending x into q^N A″, hence A_α/(x) → A″^h/q^N. By (1), as N > 2h_α, some O(U)-algebra
  map A_α/(x) → A″^h agrees with it modulo q^(N−h_α). A_α/(x) being finitely presented, this map and
  the congruence descend to one C′; put Z = Spec C′, with i : Z → Y_α étale and an isomorphism over
  {q = 0}, and d : Z → K := D_α ×_U W′ over W′ with d ≡ f∘i modulo q^(N−h_α), in particular modulo q.
- (4) *The tube.* As q is a nonzerodivisor on Z, d factors through the closed subscheme K′ ⊂ K cut out
  by the sections killed by a power of q, on which q is a nonzerodivisor. Let
  j = (d, u) : Z → W := K′ × 𝔸¹. Modulo q, Y_α is K_0 × 𝔸¹ (as q^N u − x ≡ −x), Z is Y_α, and j is
  the identity of K_0 × 𝔸¹, since d ≡ f modulo q; so K′ and K have the same zero scheme of q and j
  induces an isomorphism {q = 0} ∩ Z → {q = 0} ∩ W. Then j is étale at every point of Z over q = 0:
  unramified there, as Ω_(Z/W) vanishes modulo q and hence near {q = 0} by Nakayama's lemma, and flat
  there by the local flatness criterion of AdicSpacesPartIII §R2.1, since q is a nonzerodivisor on
  both local rings and, by induction on m through 0 → O/q → O/q^(m+1) → O/q^m → 0, j induces
  isomorphisms O_W/q^m → O_Z/q^m for all m. Shrink Z to the étale locus of j, which contains
  {q = 0} ∩ Z. Moreover i^*y = u = j^*v for the coordinate v of 𝔸¹, so i⁻¹(E_α) = j⁻¹(K′ × 0).
- (5) *The cylinder.* The zero section K′ → K′ × 𝔸¹ echoes K′ × 𝔸¹ along {q = 0} × 𝔸¹: the
  homotheties (κ, v, λ) ↦ (κ, λv) make the identity of K′ × 𝔸¹ homotopic to the projection onto the
  zero section, and the same on (K′ ∖ {q = 0}) × 𝔸¹, so restriction to the zero section is bijective
  on both (LefschetzPencilsAndVanishingCycles §2.5), and on cohomology with supports by the
  localisation sequences and the five lemma.
- (6) *Transport.* By 22.1(b) applied to i and to j, both étale and isomorphisms over {q = 0}, and
  with i⁻¹(E_α) = j⁻¹(K′ × 0), E_α echoes Y_α along {q = 0} if and only if i⁻¹(E_α) echoes Z if and
  only if the zero section echoes K′ × 𝔸¹, which holds by (5).

Classes used: homotopy invariance, excision along étale maps, approximation over henselian pairs and
its uniform form, the henselisation of a pair, and dilatations (SchemeAndStackFoundations §5.14). The
regularity of y is not used: only that of q, which the flatness of b gives.

**Checks.**

- The basic example of 21.1 with B ⊃ 𝔸¹ = Spec k[t], X = B × 𝔸¹_v, x = v and g = t near 0: D = B × 0
  is smooth over B, Y ≅ 𝔸²_(t,u) near the origin, E = {u = 0}, Y_0 = {t = 0} and E_0 the origin. For
  n invertible, H^q_(Y_0)(𝔸²; ℤ/n) and H^q_0(𝔸¹; ℤ/n) are both H^(q−1)(𝔾_m; ℤ/n) for q ≥ 2 and 0
  otherwise, by the localisation sequences, and restriction identifies them. That is the echo for r
  the identity and δ = t^N only; depth asks it for every C, r and δ, and holds here at every N ≥ 1.
  For X = B × 𝔸¹ and x = v, a test datum (a, c, u) of 21.1 is determined by (c, u), as
  a = (r∘c, c^*δ·u); so every dilatation of x along r by δ is the total space of Δ⁻¹ over C, with y
  its tautological section and E its zero section. The homotheties of the fibres make restriction to
  the zero section bijective on the cohomology of that total space and of its part over good(δ)
  (LefschetzPencilsAndVanishingCycles §2.5), hence, by the localisation sequences and the five lemma,
  on cohomology with supports over bad(δ).
- If good(g) = B the statement is the first Check of 22.3.

Locator: OAI26lib, SurfaceDeformation/Sweep.lean (eventually_deep), SurfaceDeformation/Deep.lean,
SurfaceDeformation/EchoGlue.lean, SurfaceDeformation/Tube.lean and SurfaceDeformation/TubeLocal.lean
(step 4), SurfaceDeformation/EchoTube.lean (steps 5–6), SurfaceDeformation/Lift.lean,
SurfaceDeformation/LiftRing.lean and SurfaceDeformation/Correction.lean (step 3); homotopy invariance,
the formal library's class at NumberTheory/Transcendence Deep/ProjectiveLine/SmoothSpec.lean of the
same repository. The formal library proves step 3 by a compactness argument on a product of rings and
descent from the henselisation, not through the Jacobian ideal. Status: T2; proved in the collection's
Lean development.
*Needs:* §§21.1, 21.2, 22.1 and 22.3; AdicEtaleGeometry §§A1.0.4 and A1.17;
SchemeAndStackFoundations §§0.12, 0.13, 0.14 and 5.14; LefschetzPencilsAndVanishingCycles §2.5;
AdicSpacesPartIII §R2.1; EtaleCohomologyFoundations §0.7; PurityForFlatCohomology §0.2.

### Examples

- The constant dilated family of a panel over a base curve, with the product path, carries
  evaluations at every place and, when the base curve has a place (as ℙ¹ always does), travels of
  cost 0 (20.2–20.4, Checks).
- The dilatation of v by t^N over 𝔸¹ is the affine plane with coordinates (t, u), v = t^N u; its
  zero section echoes it along the line t = 0 (21.1 and 22.4, Checks).

### Dependencies

20.1 uses RankGapsOnThickCrosses §§1.1 and 1.2. 20.2 uses RankGapsOnThickCrosses §§1.1 and 1.2 and
AlgebraicModuliForArithmeticGeometryPartII §0.1. 20.3 uses §§20.1 and 20.2; 20.4 uses §§20.1,
20.2 and 20.3. 20.5 uses TwistedBundlesAndHermitianPencilsPartII §§1.2 and 3.1 and
RankGapsOnThickCrosses §§1.1 and 1.2.
21.1 uses TwistedBundlesAndHermitianPencilsPartII §3.1 and SchemeAndStackFoundations §5.14. 21.2
uses §21.1 and SchemeAndStackFoundations §5.14. 21.3 uses §§20.2, 20.5 and 21.1,
TwistedBundlesAndHermitianPencilsPartII §§1.2 and 3.1, RankGapsOnThickCrosses §1.2 and
AlgebraicModuliForArithmeticGeometryPartII §0.1; 21.4 uses §§20.5, 21.2 and 21.3,
TwistedBundlesAndHermitianPencilsPartII §§1.2 and 3.1, AlgebraicModuliForArithmeticGeometryPartII
§0.1 and RankGapsOnThickCrosses §§1.1 and 1.2. 22.1 uses EtaleCohomologyFoundations §0.7 and
PurityForFlatCohomology §0.2. 22.2 uses §22.1, TwistedBundlesAndHermitianPencils §4.3,
EtaleCohomologyFoundations §0.7, SchemeAndStackFoundations §2.11 and RankGapsOnThickCrosses
Conventions (iii). 22.3 uses §§21.1 and 22.1 and TwistedBundlesAndHermitianPencilsPartII §3.1. 22.4
uses §§21.1, 21.2, 22.1 and 22.3, AdicEtaleGeometry §§A1.0.4 and A1.17, SchemeAndStackFoundations
§§0.12–0.14 and 5.14, LefschetzPencilsAndVanishingCycles §2.5, AdicSpacesPartIII §R2.1,
EtaleCohomologyFoundations §0.7 and PurityForFlatCohomology §0.2.

## Layer 3: travel along families of sheets and the geometric deformation statement

The layer carries classes from one panel to another along a family of sheets over a base curve. A
dock places a panel as a fibre of the family, a route turns a dock into a path, and the travel
statement combines the marked cover of Layer 1 with the hull and the depth statement of Layer 2.
Deformation data record what a travel needs, and the geometric deformation statement produces them
for a panel mapping birationally onto a given surface. Throughout, M is a family of degree d over a
base curve B (TwistedBundlesAndHermitianPencilsPartII §3.1(c)), with s, F_M, D_M and ink(M) as in
Conventions (iii).

### 23.1 Docks and fairness

Let P be a panel of degree d over k (RankGapsOnThickCrosses §1.2).

- A *dock* of P in M at a place o of B is a morphism i : P.X → M.X exhibiting P.X as the fibre of s
  over o, with o in the good locus of ink(M) and the flag of P painted from M along i (20.5).
- M is *fair* over an open V ⊂ B if s is smooth of relative dimension 2 at every point of M.X over
  V, and D_M → B is smooth of relative dimension 1 at every point of D_M over V.

Prove:

- (a) a sheet that M contains at a place o (TwistedBundlesAndHermitianPencilsPartII §3.1(d)), with the
  flag and marks of TwistedBundlesAndHermitianPencilsPartII §3.1(e)(i), is a panel of degree d with a
  dock at o, given by the morphism that exhibits it as the fibre;
- (b) for a dock i of P at o, i⁻¹(D_M) = D_P, so i identifies D_P with the fibre of D_M over o;
- (c) (fairness near a dock) if P has a dock at o and P.X and D_P are smooth over k, then M is fair
  over some open V ∋ o.

Route. (a): containment makes the square with i cartesian and puts o in the good locus of the ink,
and the flag of TwistedBundlesAndHermitianPencilsPartII §3.1(e)(i) is painted along i (20.5(c)). (b):
the painted flag has x = i^*x_M, and D_P is cut out by x. (c): s is flat and of finite presentation
(Conventions (iii)), and its whole fibre over o, which is P.X, is smooth over k = κ(o); on affine
charts the pointwise criterion `Algebra.IsSmoothAt.of_formallySmooth_fiber` makes s smooth at every
point over o. The smooth locus `AlgebraicGeometry.Scheme.Hom.smoothLocus` of s is open, so its
complement Σ is closed, and s(Σ) is closed in B, as s is proper, and misses o. The same argument
for D_M → B, flat and proper with fibre D_P over o by (b), gives a closed Σ_D with o ∉ s(Σ_D). Put
V = B ∖ (s(Σ) ∪ s(Σ_D)). Every fibre of s is finite and flat over a projective plane through M.p,
hence of pure dimension 2, a finite flat morphism of finite presentation being open; every fibre of
D_M → B is finite and flat over a projective line, hence of pure dimension 1. So where these maps are
smooth, their relative dimensions are 2 and 1.

**Checks.**

- Fairness is not automatic. Take the flat family of double planes z² = xy − b·w² over the b-line
  (char k ≠ 2), with z a section of O(1): a family of covers of the projective plane, not a family
  of sheets in the sense of TwistedBundlesAndHermitianPencilsPartII §3.1(c), since over the corner
  x = y = 0 the roots ±√(−b) are not functions of b. The fibre over b ≠ 0 is smooth, being a double
  cover branched along a smooth conic. The fibre over b = 0 is singular at z = x = y = 0, so the
  smoothness that fairness asks of s fails on every open containing b = 0, and (c) needs the
  smoothness of the fibre.
- A dock needs o in the good locus of the ink: at a place where the ink vanishes, painting is
  undefined (20.5), and TwistedBundlesAndHermitianPencilsPartII §3.1(d) excludes such places from
  attachment.

Locator: OAI26lib, SurfaceDeformation/Dock.lean (Dock), SurfaceDeformation/Fair.lean (fairness and
fairness near a dock). Status: definition; (a)–(c) T1.
*Needs:* §20.5; TwistedBundlesAndHermitianPencilsPartII §§1.2 and 3.1;
RankGapsOnThickCrosses §1.2;
Mathlib `AlgebraicGeometry.Scheme.Hom.smoothLocus`, `Algebra.IsSmoothAt.of_formallySmooth_fiber`,
`AlgebraicGeometry.SmoothOfRelativeDimension`, `AlgebraicGeometry.IsProper`.

### 23.2 Routes

Let P be a panel of degree d, u : C → B a morphism of base curves over k and c a place of C. A
*route of M for P over u at c* is a path R of P (20.1), with base B_R, point b_R and total space
X_R → B_R, together with an étale k-morphism e : B_R → C with e(b_R) = c, such that X_R with its flag
is the base change of M along u∘e, the flag being painted from M along the projection X_R → M.X.
Prove: if P has a dock i at o = u(c), then for every open O ∋ o of B there is a route of M for P over
u at c whose base maps into O.

Route.

- *The base.* The local rings of the smooth curve C at closed points are discrete valuation rings, so
  c is cut out by a regular section of the line bundle O_C(c), of degree 1. Choose an affine open
  V ∋ c of C inside u⁻¹(O ∩ good(ink(M))) on which O_C(c) is trivial and on which c is the only zero
  of that section. The section becomes a function τ on V whose zero scheme is the reduced point c. V
  is smooth of relative dimension 1 over k, and its inclusion e : V → C is étale.
- *The total space.* Put X_R = M.X ×_B V along u∘e. It is proper over V, as s is. As V maps into the
  good locus of the ink, TwistedBundlesAndHermitianPencilsPartII §3.1(e)(iii) makes the pulled-back
  flag and marks split of degree d over V, and they are painted from M along the projection (20.5(c)).
- *The fibre.* The fibre of X_R over c is the fibre of s over u(c) = o, so i gives i_R : P.X → X_R
  exhibiting P.X as that fibre. i_R^*F_R and the flag of P are both painted from M along i (20.5(b)),
  hence equal (20.5(a)).

**Checks.**

- With u = id_B and c = o, the route is the restriction of M to an affine neighbourhood of o, and its
  jets are the infinitesimal neighbourhoods of the fibre of s over o.
- The base must map into the good locus of the ink: painting along X_R → M.X needs it (20.5), so at a
  place c with u(c) outside the good locus no route exists. The dock's condition o ∈ good(ink(M)) is
  what makes the statement hold.

Locator: OAI26lib, SurfaceDeformation/Route.lean (Route, Family.Dock.route). Status: definition; the
statement T2, proved in the collection's Lean development.
*Needs:* §§20.1, 20.5 and 23.1; TwistedBundlesAndHermitianPencilsPartII §3.1; RankGapsOnThickCrosses
§1.2; Mathlib `AlgebraicGeometry.Etale`.

### 23.3 The travel statement over an algebraic closure of a finite field

Let k be algebraically closed and algebraic over a finite field, and A and S panels of degree d with
S.X and D_S smooth over k. Suppose A has a dock in M at a place a, and S has a dock in M at a place
b ≠ a. Let ℓ be a prime with ℓ ≠ 0 in k. Then there are a path R of S whose total space is smooth of
relative dimension 2 over its base, and κ ∈ ℕ, with this property: for every t ≥ 0 there are a
dilated family L of degree d and a travel of L from (A, R, κ) (20.4) whose evaluation φ makes
ι_φ^* : H²(L.X, D_L; ℤ/ℓ^t) → H²(A.X, D_A; ℤ/ℓ^t) onto. R and κ do not depend on t.

This is the case of 23.4 where k is algebraic over a finite field and n runs through the powers of ℓ.

Locator: OAI26lib, SurfaceDeformation/Travel.lean (travel), with SurfaceDeformation/Passage.lean,
SurfaceDeformation/Clip.lean, SurfaceDeformation/TravelEval.lean, SurfaceDeformation/JetShift.lean
and SurfaceDeformation/Embark.lean at the declarations used there. Status: T2; proved in the
collection's Lean development.
*Needs:* §23.4.

### 23.4 The travel statement

Let k be algebraically closed, and let A, S, a and b be as in 23.3. Then there are a path R of S whose
total space is smooth of relative dimension 2 over its base, and κ ∈ ℕ, with this property: for every
n ≥ 1 invertible in k there are a dilated family L of degree d and a travel of L from (A, R, κ) whose
evaluation φ makes ι_φ^* : H²(L.X, D_L; ℤ/n) → H²(A.X, D_A; ℤ/n) onto. R and κ do not depend on n.

Route. Steps (1)–(4) do not involve n.

- (1) *The gauge.* By 23.1(c), M is fair over an open V ∋ b. Let F = (B ∖ V) ∪ {a}, a finite set of
  places not containing b, and let (O_B(F), σ_F) be the gauge of the reduced divisor F (the local
  rings of B at closed points are discrete valuation rings). Put g = ink(M)·(O_B(F), σ_F). Then
  ink(M) | g and good(g) = good(ink(M)) ∖ F. So b ∈ good(g) ⊂ V, as the place of a dock lies in the
  good locus of the ink, and a ∉ good(g).
- (2) *Depth.* s is proper, hence separated of finite type; x_M cuts out D_M; and D_M → B is smooth
  over good(g) ⊂ V. So 22.4 gives N ≥ 1 with x_M deep for g at N (22.3).
- (3) *The path.* Apply 23.2 with u = id_B, c = b and O = good(g). It gives a route R of M for S over
  the identity at b whose base maps into good(g) ⊂ V. Its total space is a base change of M, smooth
  of relative dimension 2 over the base by fairness.
- (4) *The cost.* κ = N·deg Λ_g, the degree of the line bundle of g^N. It is ≥ 0, as that bundle has
  a nonzero section (AlgebraicModuliForArithmeticGeometryPartII §0.1).

Now fix n ≥ 1 invertible in k.

- (5) *The cover.* Apply 19.2 to the curve B, the open U = good(g), the point a ∉ U, and the pair
  (M.X, D_M) with p = s. Here s is proper, and s and D_M → B are smooth over U. The fibre over
  b ∈ U is S.X with boundary D_S (23.1(b)); S.X ∖ D_S is affine, as the nonvanishing locus of the
  section x of the ample H_x (RankGapsOnThickCrosses §1.2), and smooth of dimension 2 over k (17.3).
  It gives a cover (C, r, W, m) of (B, U) marked over a (17.1), with r finite and flat of degree
  e ≥ 1, étale over U, and W = r⁻¹(U) ∪ {m}. The fibre of the base-changed pair at m is the fibre of
  M at a, which the dock of A identifies with (A.X, D_A) (17.2(a)). Put X_W = M.X ×_B W and
  D_W = D_M ×_B W. Then restriction H²(X_W, D_W; ℤ/n) → H²(A.X, D_A; ℤ/n) is onto (17.2).
- (6) *Clipping.* Let μ ≥ 1 be the order of vanishing of r^*σ_g^N at m: it is positive because
  r(m) = a ∉ good(g), and finite because r is surjective and σ_g ≠ 0. Let σ_m be the section of
  O_C(m) cutting out m. Put Δ = r^*Λ_g^N ⊗ O_C(−μm) and δ = r^*σ_g^N·σ_m^(−μ), a section of Δ.
  - Off m, δ differs from r^*σ_g^N by the unit σ_m^(−μ), and δ(m) ≠ 0; so good(δ) = W, and
    δ = (r^*g)^N on the open C ∖ {m}, which contains C ∖ W.
  - Write g^N = ink(M)·g′. The ink is a unit at a, the place of a dock, so r^*σ_(g′) vanishes to
    order μ at m, and h = r^*σ_(g′)·σ_m^(−μ) is a section with δ = r^*ink(M)·h. So r^*ink(M) | δ.
  - deg Δ = e·κ − μ ≤ κ·e, as deg r^*Λ = e·deg Λ (AlgebraicModuliForArithmeticGeometryPartII §0.1)
    and deg O_C(m) = 1.
- (7) *The hull.* r is finite and flat (17.1), good(δ) = W is nonempty and r^*ink(M) | δ, so 21.4
  gives a hull of M over r with gauge δ. Let L be its dilated family (21.3(b)), with pair (L.X, D_L).
- (8) *The echo.* The hull is a dilatation of x_M along r by δ with f affine and π flat of finite type
  (21.4). Moreover δ = (r^*g)^N on C ∖ {m}, an open containing C ∖ good(δ). By (2), D_L echoes L.X
  along π⁻¹(C ∖ W) at level n (22.3).
- (9) *The travel.* Over W = good(δ), L.X ×_C W is M.X ×_B W with the flag painted from M (21.2,
  21.3).
  - *φ.* 23.2, applied to the dock of A at a = r(m) with u = r and c = m, gives a route R_A of M for A
    over r at m. Through its étale base map, its jets are the infinitesimal neighbourhoods
    M.X ×_B Spec(O_(C,m)/𝔪_m^j) (20.1(b)). These lie in L.X over W ∋ m. With the fibre map
    ι_φ : A.X → L.X given by the dock, they form an evaluation φ of L at R_A with point m (20.3): m
    is cut out by σ_m, a regular section of a line bundle of degree 1; δ pulls back to 1, as
    m ∈ good(δ); and the flags agree by 20.5(a)–(b).
  - *σ_1, …, σ_e.* r is étale over U ∋ b, so r⁻¹(b) consists of e distinct places c_1, …, c_e in
    r⁻¹(U) ⊂ W (17.1(a)). The jets of R, a route over the identity at b, are the infinitesimal
    neighbourhoods of the fibre of s over b. r is étale at c_i, so it induces isomorphisms
    O_(B,b)/𝔪_b^j ≅ O_(C,c_i)/𝔪_(c_i)^j. Hence these jets are also the infinitesimal neighbourhoods
    of the fibre of L over c_i (20.1(b)). With the fibre map given by the dock of S, they form an
    evaluation σ_i of L at R with point c_i.
  - With e ≥ 1 and deg Δ ≤ κ·e from (6), (R_A, φ, e, σ_1, …, σ_e) is a travel of L from (A, R, κ)
    (20.4).
- (10) *Surjectivity.* ι_φ factors through maps of pairs (A.X, D_A) → (X_W, D_W) → (L.X, D_L), where
  X_W = π⁻¹(W). Restriction H²(L.X, D_L) → H²(X_W, D_W) is bijective by 22.2, applied to the closed
  set π⁻¹(C ∖ W), whose complement is π⁻¹(W), with the echo of (8). Restriction
  H²(X_W, D_W) → H²(A.X, D_A) is onto by (5). So ι_φ^* is onto.

Classes used: those of 19.2 (in (5)), 22.4 (in (2)) and 21.2 (SchemeAndStackFoundations §5.14,
through 21.4); (EB) through 22.2; and degrees on curves.

**Checks.**

- A degenerate case. Suppose M is fair over all of B, its ink is the unit gauge, and the identity
  cover of (B, B ∖ {a}) marked over a extends the pair of M at level n (as for a family pulled back
  along B → Spec k, 17.2, Checks). Then step (5) may take r = id_B and m = a, and F = {a}, μ = N,
  δ = 1 and Δ = O_B. The hull is M itself (21.3, Checks), the echo is along the empty set, and the
  travel has e = 1 and deg Δ = 0 ≤ κ.
- The cost bound is never an equality in the route: μ ≥ 1 gives deg Δ ≤ κ·e − 1.
- R and κ are fixed before n: N comes from 22.4, whose bound is uniform in n, C, r and δ (22.4,
  route (1)).

Locator: OAI26lib, SurfaceDeformation/Travel.lean (travel), whose steps the route follows with ℓ^t
replaced by n invertible in k. Status: added general form (Conventions (vi)); T1 given the cited
sections.
*Needs:* §§17.1, 17.2, 17.3, 19.2, 20.1, 20.2, 20.3, 20.4, 20.5, 21.2, 21.3, 21.4, 22.2, 22.3, 22.4,
23.1 and 23.2; RankGapsOnThickCrosses §1.2; AlgebraicModuliForArithmeticGeometryPartII §0.1.

### 24.1 Deformation data

Let U be a panel of degree d over k. *Deformation data* for U consist of:

- a panel A of degree d over k and a k-morphism ν : U.X → A.X with ν^*F_A = F_U (flags with their
  marks, RankGapsOnThickCrosses §1.1), bijective on local rings at the 2d marked points of U;
- a panel S of degree d with S.X and D_S smooth over k, and a path R_S of S (20.1) whose total space
  is smooth of relative dimension 2 over its base;
- line bundles L_1, …, L_m on S.X (m ≥ 0), each trivial on D_S, that is L_i|_(D_S) ≅ O_(D_S);
- an integer c ≥ 1, the *scalar*, and κ ∈ ℕ, the *cost*.

Prove: (a) ν is a map of pairs (U.X, D_U) → (A.X, D_A) with ν⁻¹(D_A) = D_U, as ν^*x_A = x_U.

**Checks.**

- Data exist for every panel U with U.X and D_U smooth over k: A = S = U, ν = id, R_S the product
  path (20.1, Checks; its total space U.X × 𝔸¹ is smooth of relative dimension 2 over 𝔸¹), m = 0,
  c = 1 and κ = 0. All the content lies in sufficiency (24.2).
- "Trivial on D_S" excludes O_(S.X)(D_S) = H_x: its restriction to the curve D_S is ample, hence of
  positive degree.

Locator: OAI26lib, SurfaceDeformation/Shape.lean (DeformationData). Status: definition.
*Needs:* §20.1; RankGapsOnThickCrosses §§1.1 and 1.2; Tau Ceti `TauCeti.AlgebraicGeometry.InvertibleSheaf`.

### 24.2 Sufficiency

Deformation data (A, ν, S, R_S, L_1, …, L_m, c, κ) for U are *sufficient at n ≥ 1* if both clauses
hold.

- (lattice) For every root datum ζ of order n on Spec k (TwistedBundlesAndHermitianPencils
  Conventions (iii)), every α ∈ H²(S.X, D_S; ℤ/n) and every r ∈ ℕ prime to n, there are digits
  v_1, …, v_m ∈ {0, …, n − 1} with c·π(α) = c₁^ζ((L_1^(v_1) ⊗ ⋯ ⊗ L_m^(v_m))^(⊗r)) in H²(S.X; ℤ/n).
  Here c₁^ζ is read through ζ pulled back to S.X (Conventions (i)).
- (transport) For every curve-zero α ∈ H²(U.X, D_U; ℤ/n) (TwistedBundlesAndHermitianPencils §4.4,
  read over the field k), there are a dilated family L of degree d, a travel of L from (A, R_S, κ) with
  evaluation φ (20.4), and w ∈ H²(L.X, D_L; ℤ/n) with α = ν^*ι_φ^*w.

**Checks.**

- For n = 1 the lattice clause holds, as all groups are 0. The transport clause is not empty: with
  α = 0 and w = 0 it says that a dilated family of degree d with a travel from (A, R_S, κ) exists.
  r = 0 is prime to n only when n = 1. With m = 0, the lattice clause says that c·π(α) = 0 for every
  α when k has a root datum of order n, and nothing otherwise.
- The lattice clause does not depend on the root datum. Two root data of order n on Spec k differ by
  a unit u of ℤ/n, and c₁^(ζ∘u) = u⁻¹·c₁^ζ (Conventions (i), Checks). If digits v serve ζ at r′, where
  r′ ∈ ℕ is prime to n with r′ ≡ u⁻¹r mod n, then they serve ζ∘u at r. For example, with n = 5 and
  u = 2, they serve ζ at r′ = 3r.

Locator: OAI26lib, SurfaceDeformation/Spec.lean (Sufficient); root data and c₁^ζ,
NumberTheory/Transcendence Deep/ProjectiveLine/KummerRoot.lean and PeriodRelations/Picard/Etale.lean
of the same repository. Status: definition.
*Needs:* §§20.2, 20.4 and 24.1; TwistedBundlesAndHermitianPencils §§1.1, 4.3 and 4.4.

### 25.1 The geometric deformation statement

Let k be an algebraically closed field algebraic over a finite field, of characteristic p (a prime).
Let Y be a smooth projective integral k-scheme of dimension 2, separated of finite type. Then there
are d ∈ ℕ, a panel U of degree d over k with U.X and D_U smooth over k, and a k-morphism
f : U.X → Y that maps f⁻¹(V) isomorphically onto V for some nonempty open V ⊂ Y, with this property:
for every prime ℓ ≠ p there are deformation data for U (24.1) sufficient at ℓ^t for every t ≥ 0
(24.2), one datum for all t. The statement does not fix d; the route gives d = p^e + 1 with e ≥ 1.

Route.

- (1) *Positioning.* Apply TwistedBundlesAndHermitianPencilsPartII §2.2(d), its integer p being the
  characteristic. It gives e ≥ 1, q = p^e, a sheet U of degree q + 1 over k, and f : U.X → Y over k,
  an isomorphism over a nonempty open of Y, with U.X and D_U smooth over k.
- (2) *The projected spectral sheet.* TwistedBundlesAndHermitianPencilsPartII §2.3 gives a spectral
  sheet A of degree q + 1 with the corner values of U, and ν : U.X → A.X with p_A∘ν = p_U and
  ν^*u_A = u_U. For each side b, ν is an isomorphism over p_A⁻¹(V_b) for an open V_b of the plane
  containing the corner c_b. ν is finite, as a morphism between schemes finite over the plane.
- (3) *The endpoint.* TwistedBundlesAndHermitianPencilsPartII §4.3(d)–(e), with the same e, gives a
  spectral sheet S of degree q + 1 with S.X and D_S smooth over k, and with the lattice of
  TwistedBundlesAndHermitianPencilsPartII §4.3(b) at every prime ℓ ≠ p: m ≥ 0, line bundles
  L_1, …, L_m trivial on D_S, and c ≥ 1 satisfying the lattice clause of 24.2 at every ℓ^t.
- (4) *The pencil.* TwistedBundlesAndHermitianPencilsPartII §3.2(d), for the spectral sheets A and S,
  gives a base curve B, places a ≠ b, and a family M of degree q + 1 over B containing A at a and S at
  b. With the flags and marks of TwistedBundlesAndHermitianPencilsPartII §3.1(e)(i), A and S are panels
  with docks at a and b (23.1(a)). Painting changes only the marks, so the pairs (A.X, D_A) and
  (S.X, D_S) and the line bundles L_i are those of the sheets, and (3) is the lattice clause for the
  panel S. U is attached to M at a through i∘ν (TwistedBundlesAndHermitianPencilsPartII §3.1(e)(ii)),
  and with that flag it is a panel of degree q + 1 with ν^*F_A = F_U. Its marked points lie over the
  corners, where ν is an isomorphism by (2), so ν is bijective on local rings there.
- (5) *The data.* Fix ℓ ≠ p, so ℓ ≠ 0 in k. 23.3, applied to M, A, S, a, b and ℓ, gives R and κ,
  independent of t. The data are (A, ν, S, R, L_1, …, L_m, c, κ) (24.1), and their lattice clause is
  (3). For the transport clause at ℓ^t, let α ∈ H²(U.X, D_U; ℤ/ℓ^t) be curve-zero. 18.1 applies to
  ν : (U.X, D_U) → (A.X, D_A):
  - U.X is projective, integral and of dimension 2, and D_U is integral of dimension 1
    (RankGapsOnThickCrosses §1.2);
  - A.X is separated of finite type;
  - ν is finite with ν⁻¹(D_A) = D_U (24.1(a));
  - ν is an isomorphism over an open containing the image of a marked point, which lies on D_U
    (RankGapsOnThickCrosses §1.2).

  So α = ν^*β for some β ∈ H²(A.X, D_A; ℤ/ℓ^t). 23.3 at t gives L and a travel with ι_φ^* onto, so
  β = ι_φ^*w and α = ν^*ι_φ^*w.

Classes used: the transport statement (through 18.1 and 23.3), (EB), homotopy invariance, and the
statements of TwistedBundlesAndHermitianPencilsPartII (spectral covers, positioning, the projected
sheet, the pencil and the endpoint).

**Checks.**

- The degree d = p^e + 1 is at least 3, so d ≥ 2 as panels require; for p = 2 and e = 1 it is 3.
- ℓ = p is excluded: the transport clause at levels p^t would need 23.4 at n = p, which needs n
  invertible in k (19.2, Checks).
- One datum serves all t: R and κ come from steps (1)–(4) of 23.4, before the level is fixed, and
  (3) holds at every ℓ^t.

Locator: OAI26lib, SurfaceDeformation/Bridge.lean (GeometricDeformation.move), SurfaceDeformation/Main.lean
(the instance deformation); the statements of TwistedBundlesAndHermitianPencilsPartII as used, at
SurfaceDeformation/Position.lean, Projected.lean, HermitianSpec.lean, Pencil.lean and Paint.lean;
supplied at Assembly/TateSurface.lean. Status: T1 given the statements of
TwistedBundlesAndHermitianPencilsPartII and §§18, 23; proved in the collection's Lean development.
*Needs:* §§18.1, 23.1, 23.3, 24.1 and 24.2; TwistedBundlesAndHermitianPencilsPartII §§1.1, 1.2,
2.2, 2.3, 3.1, 3.2 and 4.3; RankGapsOnThickCrosses §1.2.

### Examples

- The degenerate travel of 23.4, Checks: a fair family with unit ink whose pair is extended by the
  identity cover travels with r = id, δ = 1 and cost 0 in the degree bound.
- For a panel U with U.X and D_U smooth, the identity data (24.1, Checks) are sufficient at n = 1 as
  soon as a travel from (U, R_S, 0) exists, for instance that of the constant dilated family of U
  over ℙ¹, which has places (20.4, Checks).

### Dependencies

23.1 uses §20.5, TwistedBundlesAndHermitianPencilsPartII §§1.2 and 3.1, RankGapsOnThickCrosses §1.2
and Mathlib's smooth locus and pointwise smoothness criterion. 23.2 uses §§20.1, 20.5 and 23.1,
TwistedBundlesAndHermitianPencilsPartII §3.1 and RankGapsOnThickCrosses §1.2. 23.4 uses §§17.1–17.3,
19.2, 20.1–20.5, 21.2–21.4, 22.2–22.4, 23.1 and 23.2, RankGapsOnThickCrosses §1.2 and
AlgebraicModuliForArithmeticGeometryPartII §0.1; 23.3 uses §23.4. 24.1 uses §20.1 and
RankGapsOnThickCrosses §§1.1 and 1.2. 24.2 uses §§20.2, 20.4 and 24.1 and
TwistedBundlesAndHermitianPencils §§1.1, 4.3 and 4.4. 25.1 uses §§18.1, 23.1, 23.3, 24.1 and 24.2,
TwistedBundlesAndHermitianPencilsPartII §§1.1, 1.2, 2.2, 2.3, 3.1, 3.2 and 4.3 and
RankGapsOnThickCrosses §1.2.

## Downstream consumers

- The planned fourth part of the series applies its compression statement to deformation data
  (24.1, 24.2) and to the dilated families, evaluations and travels of 20.2–20.4. Its twisted bundles
  come from Gabber's theorem applied on the hull (21.3).
- The planned fifth part of the series proves the exclusion statement of
  TwistedBundlesAndHermitianPencils §4.5 from the geometric deformation statement (25.1) and the
  compression statement of the fourth part.
- Through the exclusion statement, the deduction of the Tate conjecture for divisors on surfaces over
  finite fields in TwistedBundlesAndHermitianPencils, and the deduction of finiteness of
  Tate–Shafarevich groups for abelian varieties over global function fields planned in
  DivisorClassesOnSurfacesOverFiniteFields.
- The three sections of other roadmaps that this roadmap's subject called for (proper excision,
  EtaleCohomologyFoundations §F.2.8; dilatations, SchemeAndStackFoundations §5.14; uniform
  approximation over a base, AdicEtaleGeometry §A1.17) are general statements for any later roadmap
  that excises along proper modifications, dilates along a divisor of the base, or approximates
  solutions uniformly over a henselian base.

## Scope and ownership

This roadmap owns the following:

- marked covers of a curve and extension of relative classes along them (17.1–17.3, 19.1–19.2);
- the three lemmas on curves and the descent of curve-zero classes along finite maps (17.4–17.6,
  18.1–18.2);
- paths of a panel with their jets, dilated families, evaluations and travels (20.1–20.4), and flags
  painted from a family of sheets (20.5);
- dilatations of a section along a morphism of base curves as this roadmap uses them, hulls of a
  family, echoes, depth and the depth statement (21.1–22.4);
- docks, fairness, routes and the travel statement (23.1–23.4);
- deformation data, their sufficiency, and the geometric deformation statement (24.1–25.1).

These are the source collection's own notions, specific to its route through families of sheets, and
this roadmap is the owner of marked covers with extension of relative classes, dilated families with
evaluations at jets, hulls, echoes along bad fibres, docks, routes and deformation data.

The roadmap leaves to its suppliers what is not special to this route:

- to TwistedBundlesAndHermitianPencils: pairs and relative classes, curve-zero classes, root data,
  the Kummer class and the exclusion statement;
- to TwistedBundlesAndHermitianPencilsPartII: covers, books and spectral covers, sheets, the
  positioning statement, the projected spectral sheet, gauges, base curves and families with
  attached and contained sheets, the pencil, the lattice and the endpoint sheet;
- to RankGapsOnThickCrosses: flags, flags over a base, split flags, panels and their marked points,
  and the exactness and base-change package (EB);
- to the planned fourth and fifth parts of the series: the compression statement and the exclusion
  statement.

Three general statements that this roadmap needs are sections of their natural owners, at the end of
a layer of each, and are summarised under Exact supplier contracts below:

- proper excision, EtaleCohomologyFoundations §F.2.8, in its Layer EC.4, where proper base change
  and local acyclicity live;
- dilatations of a section by a section of a line bundle on the base, SchemeAndStackFoundations
  §5.14, in its Layer 5, beside normal cones and the deformation to the normal cone
  (SchemeAndStackFoundations §5.5);
- uniform approximation over a base, AdicEtaleGeometry §A1.17, in its Layer A1, beside the
  approximation theorems of AdicEtaleGeometry §A1.0.4 that it refines.

Each is stated with the hypotheses of the general theory, not with this roadmap's data: proper
excision for every proper morphism that is a universal homeomorphism over the complement of a closed
set, and every bounded-below torsion complex; dilatations over an arbitrary base scheme; and
approximation for every finitely presented algebra smooth away from p, over every henselian pair
(V, pV). The isomorphism case of proper excision, for finitely presented abstract blow-up squares of
quasi-compact quasi-separated schemes, is also reached through h-descent: torsion étale cohomology
satisfies arc-descent, hence h-descent (PrismaticCohomology §2.0), and the criterion of
ArcTopologyAndDescent §§1.3–1.4 turns h-descent into excision for such squares;
EtaleCohomologyFoundations §F.2.8 differs in allowing universal homeomorphisms off the closed set and
no finite-presentation hypothesis, and in being proved directly from proper base change on stalks.
The identity O[u]/(δu − x) = O[x/δ] for a regular pair, used in 21.2, is also
PerfectoidQuotientsPartII §Q7.5.

Two general facts are cited at their homes rather than restated. Total spaces of line bundles are
Tau Ceti's. Resolution enters only through curves. The source collection's formal library takes
resolution of singularities as a class, the resolution statement (R₀) of
DivisorClassesOnSurfacesOverFiniteFields §10.6, and applies it, on the routes stated here, only to
schemes of dimension at most one. There (R₀) is the theorem that an integral curve over a perfect
field has a finite, regular, hence smooth, normalisation that is an isomorphism over a dense open,
which is SchemeAndStackFoundations §4.13 with the finiteness of SchemeAndStackFoundations §0.20 and
the smoothness of regular schemes over a perfect field of Tau Ceti
`AlgebraicGeometry.Scheme.Hom.smooth_of_isRegularLocalRing_stalk`, which 17.5 and 19.2 cite. (R₀)
itself, in every dimension, is not used. DivisorClassesOnSurfacesOverFiniteFields, which deduces its arithmetic
headlines from the Tate conjecture that this series serves, is therefore named as the home of the
class (R₀) and is not cited as a supplier: the case this roadmap needs is stated by an earlier
supplier.

**Where the geometric deformation statement is consumed.** In the formal library, the proof of the
exclusion statement of TwistedBundlesAndHermitianPencils §4.5 (OAI26lib,
BoundedGerbeExponent/Arithmetic.lean) applies 25.1 as follows.

- The scheme, the boundary and the map of the exclusion statement are U.X, D_U and f, with their
  smoothness, integrality, dimensions and isomorphism over an open set.
- The deformation data at the given ℓ, sufficient at every ℓ^t, enter the bound, where the
  compression statement of the fourth part is applied to them. The scalar c is a factor of the
  constant.
- The board is U with the Frobenius tilt of RankGapsOnThickCrosses §1.4.
- Besides 25.1 and the compression statement, that proof consumes a bounded-exponent statement on
  boards and the injectivity of the Brauer group at the generic point
  (TwistedBundlesAndHermitianPencils §3.1).

**Comparison with the manuscript.** The manuscript OAI26TCD proves the corresponding step by
different means. Its sections 8–10 compare with this roadmap as follows.

- (i) Proposition 8.3 (p. 41) builds a regular strictly semistable threefold over a curve, with a
  tower of curves of full level ℓ and a component carrying Brauer classes of large order. There is no
  counterpart here: the formal route joins the projected sheet to the endpoint sheet by a pencil of
  monic polynomials over the projective line (TwistedBundlesAndHermitianPencilsPartII §3.2) and
  removes bad fibres by dilatations (21–23).
- (ii) Lemma 8.5 (p. 44), and the Frobenius-fixed lift of section 9.4 (p. 47), are replaced by the
  descent of curve-zero classes through proper excision and Noetherian induction (18.2), without
  weights or Frobenius.
- (iii) Section 9 (pp. 45–48), with Lemmas 9.1 (p. 45) and 9.2 (p. 47), uses two cuts with ample sum,
  two further blow-ups and a log resolution of a threefold. Here there is one ample curve D = {x = 0}
  with 2d marks on a panel, and only curves are resolved (17.5, 19.2).
- (iv) Definition 10.1 (p. 48) takes pointed classes in the cohomology of a fibre relative to its
  branches with coefficients μ_n. Here the classes are relative classes of the pair (X, D) with
  coefficients ℤ/n, read through a root datum.
- (v) Definition 10.2 and Lemma 10.3 (p. 49) build a tame orbit cover of degree polynomial in n, from
  smooth proper base change, weak Lefschetz and wild inertia. Here the cover of 19.2 trivialises all
  of R² over the good locus; its degree e is not bounded, and only deg Δ ≤ κ·e enters (20.4, 23.4).
- (vi) The last clause of Lemma 10.3 (p. 49) makes the right classes Chern classes of lines of degree
  0 on the branches. Here this is the lattice clause with digits, every r prime to n and a fixed
  scalar (24.2), supplied by TwistedBundlesAndHermitianPencilsPartII §4.3.
- (vii) Remark 10.4 (p. 50) has no counterpart.
- (viii) Lemma 10.5 and Definition 10.6 (p. 50) and Propositions 10.7–10.8 (p. 51) build splitting
  covers of degree n^κ and carriers. There is no counterpart here; the twisted bundles of the formal
  route come from Gabber's theorem on the hull, in the fourth part.
- (ix) The manuscript transports classes along a semistable family between strict traits at its
  endpoints. The formal route transports them along a compact dilated family, whose evaluations
  identify jets of paths with infinitesimal neighbourhoods of fibres (20.3, 23.4).

**Relation to DivisorClassesOnSurfacesOverFiniteFields.** That roadmap states, in the manuscript's
form, the joint statement J7 producing Brauer classes and twisted bundles from a Frobenius-fixed
class outside the span of divisors, as a named input with the manuscript's locators
(DivisorClassesOnSurfacesOverFiniteFields §8.4). In the formal library the geometric deformation
statement is one of the seven class hypotheses from which the exclusion statement is derived, the
compression statement being another (OAI26lib, BoundedGerbeExponent/UniformBound.lean, instance
exclusion, supplied in Assembly/TateSurface.lean; TwistedBundlesAndHermitianPencils §4.5, Checks).
This roadmap states the geometric deformation statement exactly, in the formal library's form, with
its route (25.1). Together with the compression statement of the fourth part and the
bound clause of the exclusion statement of TwistedBundlesAndHermitianPencils §4.5, it makes up the
formal counterpart of that joint statement. The counterpart is not the joint statement as written
there: it has no failure hypothesis, no Frobenius-fixed class, no cross and no clause on orders.

**Provenance.** The statements and statuses of §§17–25 come from the source collection's formal
library, a machine-written development that has not been refereed. It is read as text, and nothing
in this roadmap rebuilds its proofs. The statuses are those of Conventions (v). The added general
forms 18.2, 19.2 and 23.4 have routes written here, and the formal library proves its own forms of
them, 18.1, 19.1 and 23.3, for fields and schemes in universe 0.

## Exact supplier contracts

### From Mathlib

- `CategoryTheory.Sheaf.H` on `AlgebraicGeometry.Scheme.smallEtaleTopology`: étale cohomology
  (Conventions (i)), with `CategoryTheory.Sheaf.H.map` (the map induced by a morphism of sheaves) and
  `CategoryTheory.constantSheaf`, for the relative groups and π of Conventions (vii).
- `topologicalKrullDim` (dimension), `AlgebraicGeometry.IsAffineOpen`, `Algebra.IsAlgebraic` and
  fibre products of schemes, for the statements of 18.1–19.2 named in Conventions (vii).
- `AlgebraicGeometry.IsFinite`, `AlgebraicGeometry.Flat`, `AlgebraicGeometry.Etale`,
  `AlgebraicGeometry.IsProper`, `AlgebraicGeometry.IsAffineHom`, `AlgebraicGeometry.SmoothOfRelativeDimension`,
  `AlgebraicGeometry.UniversallyClosed` and `AlgebraicGeometry.UniversallyInjective`, with their
  Mathlib meanings, in 17.1, 17.3, 17.4, 20.1, 23.1 and 23.2.
- `AlgebraicGeometry.Scheme.Hom.smoothLocus` (open for a morphism locally of finite presentation) and
  `Algebra.IsSmoothAt.of_formallySmooth_fiber` (a flat finitely presented algebra is smooth at every
  prime over a prime whose whole fibre is smooth), for 23.1(c).

### From Tau Ceti

- `AlgebraicGeometry.Scheme.Hom.smallEtaleExtensionByZero`: extension by zero along an étale morphism
  (`TauCeti/AlgebraicGeometry/Sites/Etale/ExtensionByZero.lean`), Conventions (i); with
  `AlgebraicGeometry.Scheme.Hom.smallEtaleExtensionByZeroAdjunction` (j_! ⊣ j^*) and
  `AlgebraicGeometry.Scheme.Hom.smallEtaleExtensionByZeroCompSmallEtalePullbackIso` (j^*j_! ≅ id for
  an étale monomorphism), for π and the exchange morphism of Conventions (vii).
- `CategoryTheory.Sheaf.H.pullback` (`TauCeti/CategoryTheory/Sites/SheafCohomology/Pullback.lean`)
  along the inverse image `AlgebraicGeometry.Scheme.Hom.smallEtalePullback`, with
  `AlgebraicGeometry.Scheme.Hom.smallEtalePullbackConstantSheafIso` (the inverse image of a constant
  sheaf) and `AlgebraicGeometry.Scheme.Hom.smallEtalePullbackSquareIso` (the inverse images along the
  two sides of a commutative square) (`TauCeti/AlgebraicGeometry/Sites/Etale/Pullback.lean`): pullback
  of étale cohomology along a morphism of schemes and the exchange morphism, Conventions (vii).
- `TauCeti.AlgebraicGeometry.IsProjective` (`TauCeti/AlgebraicGeometry/Morphisms/Projective.lean`):
  projective morphisms, as in TwistedBundlesAndHermitianPencils Conventions (ii), for curves over k
  and for 18.1–18.2.
- `CategoryTheory.Sheaf.relativeH'`: relative cohomology of a morphism of a site
  (`TauCeti/CategoryTheory/Sites/SheafCohomology/Relative.lean`), named in Conventions (vii).
- `TauCeti.AlgebraicGeometry.InvertibleSheaf` (`TauCeti/AlgebraicGeometry/LineBundle/Basic.lean`) and
  `TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple` (`TauCeti/AlgebraicGeometry/LineBundle/Ample.lean`),
  for 20.2, 21.1 and 24.1.
- `TauCeti.AlgebraicGeometry.totalSpace` (`TauCeti/AlgebraicGeometry/VectorBundle/Geometric/Basic.lean`):
  total spaces, for 21.2 and SchemeAndStackFoundations §5.14.
- `Ideal.affineBlowup` (`TauCeti/RingTheory/Ideal/AffineBlowup/Basic.lean`): the affine blow-up
  algebra A[I/a], the local form of SchemeAndStackFoundations §5.14.
- `AlgebraicGeometry.Scheme.Hom.smooth_of_isRegularLocalRing_stalk`
  (`TauCeti/AlgebraicGeometry/Morphisms/Smooth/Regular.lean`): a scheme locally of finite type over a
  perfect field all of whose local rings are regular is smooth over it, for the normalisations of
  curves in 17.5 and 19.2.

### From TauCetiRoadmap.TwistedBundlesAndHermitianPencils

- Conventions (i)–(iii) and (v): the universe, curves over k and vanishing on curves, root data, and
  the sign of the Kummer class; Conventions (vi) for what the pins lack.
- §1.1: the Kummer class c₁, for c₁^ζ (Conventions (i), 24.2).
- §4.3: pairs, relative groups, π, maps of pairs and the long exact sequence, throughout.
- §4.4: curve-zero classes, for 18.1, 18.2 and 24.2.

### From TauCetiRoadmap.TwistedBundlesAndHermitianPencilsPartII

- §1.1: covers, books and spectral covers, for 25.1.
- §1.2: sheets, and the flag of a cover of the projective plane over every base scheme (its clause
  (a)), lying over the base in degree d, for Conventions (iii), 20.5, 21.3, 21.4, 23.1 and 25.1.
- §2.2(d): the positioning statement, for 25.1.
- §2.3: the projected spectral sheet, for 25.1.
- §3.1(a)–(e): gauges, base curves, families, attached and contained sheets, and the panel flags of
  attached sheets and of base changes over the good locus of the ink, for Conventions (ii)–(iii),
  20.5, 21.1, 21.3, 21.4, 22.3, 23.1, 23.2 and 25.1.
- §3.2(d): the pencil joining two spectral sheets, for 25.1.
- §4.3(b), (d), (e): the lattice and the endpoint sheet, for 25.1.

### From TauCetiRoadmap.RankGapsOnThickCrosses

- Conventions (ii)–(iii): line bundles and relations between their sections, and the exactness and
  base-change package (EB) for integral direct images, for 19.2 and 22.2.
- §1.1: flags, their marks over the open where z = y + w generates H, and their pullback, for 20.1,
  20.2, 20.5, 21.4 and 24.1.
- §1.2: flags over a base in degree d, split flags, panels and marked points, throughout Layers 2
  and 3.
- §1.4: the Frobenius tilt of a panel, named in Scope and ownership above.

### From TauCetiRoadmap.EtaleCohomologyFoundations

- §0.7: extension by zero, cohomology with supports, localisation, excision and Mayer–Vietoris, for
  19.2 and 22.1–22.4.
- §F.0.2: finite locally constant sheaves as finite continuous π₁-sets, for 19.2.
- §F.0.4: topological invariance, for 17.5 and §F.2.8.
- §F.2.1: proper base change for torsion complexes, for 19.2 and §F.2.8.
- §F.2.3: local acyclicity and cospecialisation for smooth morphisms, for 19.2.
- §F.3: finiteness over a separably closed field, affine vanishing and lisse direct images, for 17.4
  and 19.2.
- §F.7: weak Lefschetz for a smooth ample hyperplane section, the special case named in 19.2.
- §F.2.8, at the end of Layer EC.4 (proper excision): for a proper g : X′ → X and a closed Z ⊂ X
  such that g is a universal homeomorphism over X ∖ Z, and every K in D⁺ of torsion abelian sheaves,
  the square formed by K, Rg_*g^*K, Ri_*i^*K and the pushforward of K from E = Z ×_X X′ is homotopy
  cartesian, with the long exact sequence
  ⋯ → H^q(X, K) → H^q(Z, K) ⊕ H^q(X′, K) → H^q(E, K) → H^(q+1)(X, K) → ⋯, natural in K and in the
  square; no noetherian, finite-presentation or invertibility hypothesis. Its route is the stalkwise
  argument of the Stacks project, Étale Cohomology, Lemmas 0EW5 and 0EW3, through §§F.0.4 and F.2.1.
  Used in 17.4 and 18.2 with K = ℤ/n.

### From TauCetiRoadmap.EtaleDualityAndPerverseSheaves

- §4.1: compact-support vanishing on smooth affine schemes and weak Lefschetz, for 19.2.

### From TauCetiRoadmap.SchemeAndStackFoundations

- §§0.12–0.14: the henselisation of a pair as a filtered colimit of étale algebras, its flatness, and
  henselian pairs, for 22.4.
- §2.2: the Leray spectral sequence, for 19.2.
- §2.11: exactness of pushforward along finite morphisms, with no higher direct images, and base
  change of pushforward along integral morphisms on small étale sites, the facts of (EB) used for
  the relative cochains of a pair, for 19.2 and 22.2.
- §0.20: Japanese and Nagata rings, with the finiteness of the integral closure of a Noetherian
  normal domain in a finite separable extension of its fraction field and of the normalisation of a
  scheme of finite type over a field, for 17.5 and 19.2.
- §4.13: regular schemes and resolution of curves (normalisation), for 17.5 and 19.2; in dimension at
  most one it is the resolution statement (R₀) that the formal library takes as a class (Scope and
  ownership above).
- §5.5: normal cones and the deformation to the normal cone, the neighbours of §5.14 in Layer 5.
- §5.14, at the end of Layer 5 (dilatations): for s : X → S, r : T → S, a section x of an invertible
  sheaf L on X and a section δ of an invertible sheaf Δ on T, the dilatation of x along r by δ,
  defined by the universal property of 21.1, exists as the closed subscheme {x = δ·u} of the total
  space of pr_X^*L ⊗ pr_T^*Δ⁻¹ over X ×_S T, affine over X ×_S T and unique up to unique isomorphism;
  it restricts to opens of X and of T and rescales with δ; over the good locus of δ it is X ×_S T,
  and its zero scheme is D ×_S T for D = {x = 0}; where δ, x is locally a regular pair it is locally
  Spec O[x/δ], the affine blow-up algebra, with δ regular on it and y regular where x is; and if s is
  flat, x is regular with D flat over S and δ is regular, it is flat over T, and separated, of finite
  type or of finite presentation over T whenever s is. Compare the Néron blowups of
  Mayeux–Richarz–Romagny (MRR20): Definition 2.1 (p. 3), Lemma 2.5 (p. 4), Proposition 2.6 (p. 5),
  Proposition 2.9 (p. 6) and Proposition 2.16 (p. 11). Used in 21.1, 21.2, 21.4 and 22.4.

### From TauCetiRoadmap.AdicEtaleGeometry

- §A1.0.4: approximate solutions over henselian pairs, in the form for a nonzerodivisor t with
  (V, tV) henselian, with the Elkik ideal of a presentation, for 22.4.
- §A1.17, at the end of Layer A1 (uniform approximation over a base): for a ring R, p ∈ R and a
  finitely presented R-algebra A = R[X_1, …, X_m]/J with A[1/p] smooth over R[1/p], some p^h lies in
  H + J, H the Elkik ideal of a finite generating family of J; and for every R-algebra V on which p
  is a nonzerodivisor with (V, pV) henselian, every n > 2h and every R-algebra map A → V/p^nV, some
  R-algebra map A → V agrees with it modulo p^(n−h), with h depending only on the presentation. Its
  route uses the Jacobian criterion behind the Elkik ideal ([Elkik] §0.2, p. 555) and the
  approximate solutions of §A1.0.4. Used in 22.4.

### From TauCetiRoadmap.LefschetzPencilsAndVanishingCycles

- §2.5: homotopy invariance, for 22.4 and for a Check of 22.1.

### From TauCetiRoadmap.PurityForFlatCohomology

- §0.2: excision along étale maps that are isomorphisms over the support, for 22.1 and 22.4.

### From TauCetiRoadmap.AdicSpacesPartIII

- §R2.1 (*adic-local-flatness-criterion*): flatness from flatness modulo the powers of an ideal, in
  its noetherian case, for 22.4.

### From TauCetiRoadmap.AlgebraicModuliForArithmeticGeometryPartII

- §0.1: the degree χ(L) − χ(O) of a line bundle on a curve, additive in L, multiplied by the degree
  under a finite pullback, and nonnegative for a bundle with a nonzero section on a regular integral
  proper curve (by its divisor formula, the divisor of a nonzero regular section being effective),
  for Conventions (ii), 20.2, 21.3, 23.4 and 25.1.

### From TauCetiRoadmap.PerfectoidQuotientsPartII

- §Q7.5: affine blow-up algebras along a regular pair, the comparison named in 21.2.

## References

- [OAI26TCD] OpenAI, *The Tate conjecture for divisors in positive characteristic*, OpenAI Math
  Release preprint, December 19, 2026 edition, not peer reviewed: Proposition 8.3 (p. 41), Lemma 8.5
  (p. 44), section 9 (pp. 45–48) with Lemmas 9.1 (p. 45) and 9.2 (p. 47) and section 9.4 (p. 47),
  Definition 10.1 (p. 48), Definition 10.2 and Lemma 10.3 (p. 49), Remark 10.4, Lemma 10.5 and
  Definition 10.6 (p. 50), Propositions 10.7–10.8 (p. 51).
- [OAI26lib] OpenAI, the formal library accompanying the OpenAI Math Release preprints (Lean 4 with
  Mathlib), machine-written and not refereed, read as text. Files under
  lean/OAI/AlgebraicGeometry/FunctionFieldBSD and lean/OAI/NumberTheory/Transcendence, cited by file
  and declaration in the Locator lines.
- [StacksEtale] The Stacks project authors, *The Stacks project*, chapter Étale Cohomology: Lemmas
  0EW5 and 0EW3.
- [MRR20] A. Mayeux, T. Richarz and M. Romagny, *Néron blowups and low-degree cohomological
  applications*, Algebr. Geom. 10 (2023), read in arXiv:2001.03597v4: Definition 2.1 (p. 3), Lemma
  2.5 (p. 4), Propositions 2.6 (p. 5), 2.9 (p. 6) and 2.16 (p. 11).
- [Elkik] R. Elkik, *Solutions d'équations à coefficients dans un anneau hensélien*, Ann. Sci. École
  Norm. Sup. (4) 6 (1973), 553–603: §0.2 (p. 555).
