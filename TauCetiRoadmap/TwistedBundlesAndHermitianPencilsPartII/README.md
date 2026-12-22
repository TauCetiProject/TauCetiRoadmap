# Roadmap: twisted bundles and hermitian pencils, part II

**Summary.** The result this roadmap serves is the Tate conjecture for divisors on smooth
projective schemes of dimension at most two over a finite field (classes of line bundles span the
Frobenius-fixed part of ℓ-adic H²(1)), with finiteness of the Tate–Shafarevich group and the rank
and leading-coefficient formula for abelian varieties over global function fields, which
DivisorClassesOnSurfacesOverFiniteFields is planned to state given named inputs. It is reached
through TwistedBundlesAndHermitianPencilsPartIII, whose planned geometric deformation statement,
one of those inputs, joins any surface over an algebraic closure of 𝔽_p to one fixed surface by the
positioning, the families and the endpoint built here.

This part builds the surface geometry below that statement. A *cover* of degree d is a finite
locally free morphism of constant rank d. A *book* of degree d for a line bundle L is a monic
polynomial in T whose coefficient of T^i is a section of L^(d−i); its *spectral cover* is its zero
scheme in the total space of L. A *sheet* is a cover p : X → ℙ²_k of an integral surface with
integral curve D = {p^*x = 0} and a section u of p^*O(1) taking d distinct values at rational points
over each of two corners of the line {x = 0}. The *endpoint surface* is
T^(q+1) = x^(q+1) − y^(q+1) + (−w)^(q+1) in ℙ³, q = p^e. The headline theorems:

- *Positioning.* Let k be algebraically closed and S an integral smooth projective surface over
  k. For every sufficiently large d there are a sheet U of degree d over k, with X_U and D_U smooth
  over k, and a morphism X_U → S over k that is an isomorphism over a nonempty open subset of S;
  for every integer p ≥ 2 the degree can be taken equal to p^e + 1 for some e > 0.
- *The pencil.* Let k be a field and d ≥ 2. Any two spectral sheets of degree d over k are
  contained, at the points (1 : 0) and (0 : 1), in one family of degree d over ℙ¹_k.
- *The endpoint.* Let k be algebraically closed of characteristic p > 0, q = p^e > 1, and S a
  spectral sheet of degree q + 1 over k with book T^(q+1) − x^(q+1) + y^(q+1) − (−w)^(q+1),
  smooth over k (one exists). For every n ≥ 1 prime to p, every class of H²(X_S, μ_n) is the
  Chern class of a line bundle, and H²(X_S, 𝔾_m)[n] = 0. If k is moreover algebraic over 𝔽_p and
  ℓ ≠ p is prime, there are line bundles L_1, …, L_m trivial along D_S and c > 0 such that, for
  all t ≥ 0 and r ≥ 0 prime to ℓ, c times the image in H²(X_S, ℤ/ℓ^t) of every class of
  H²(X_S, D_S; ℤ/ℓ^t) is, through a root datum, the Chern class of (L_1^(v_1) ⊗ ⋯ ⊗ L_m^(v_m))^r
  for some digits 0 ≤ v_i < ℓ^t.

TwistedBundlesAndHermitianPencils (Part I) supplies Kummer theory, root data, relative classes of
pairs and the injectivity of H²(−, 𝔾_m) at the generic point; RankGapsOnThickCrosses the flags and
panels that contained sheets become; AlgebraicVectorBundles spectral covers, characteristic
polynomials and a local isomorphism criterion; SchemeAndStackFoundations hypersurface smoothness,
Bertini's theorem, blow-ups, connectedness of ample divisors and the surface intersection pairing.
TwistedBundlesAndHermitianPencilsPartIII is planned to consume all four layers.

## How to read the build

Layer 1 defines covers, books, spectral covers and sheets over the plane. Layer 2 positions a
surface: point blow-ups adjust the self-intersection of a very ample line bundle, a general
projection makes the surface a cover of the plane, and the characteristic polynomial of a section
replaces a sheet by a spectral sheet isomorphic to it near the corners. Layer 3 defines gauges and
families of sheets, shows that the sheets a family contains are panels, and joins any two spectral
sheets by a pencil over ℙ¹. Layer 4 studies the endpoint surface: its smoothness, a
parametrisation of its points after Frobenius by the affine plane, its Chern classes, and the
lattice of line bundles trivial along D.

## Conventions

**(i) Schemes and line bundles.** Schemes are arbitrary; no universe restriction is part of any
statement. The formal library states the statements §§7–16 of Convention (v) for schemes in
universe 0 (OAI26lib, Cover.lean and Sheet.lean): that case of each statement below is a target
of this roadmap beside the general one, and follows from it by specialisation. k denotes a field,
and a k-point of a k-scheme is a section of its structure morphism. Line bundles are invertible
sheaves (Tau Ceti `TauCeti.AlgebraicGeometry.InvertibleSheaf`), as in
RankGapsOnThickCrosses Convention (ii); L^m is the m-th tensor power and L^(−1) the dual. A
function is a section of O. Relations between sections of line bundles are asserted through
specified isomorphisms: for f : Y → X and a section s of L, f^*s is a section of f^*L, and
(f∘g)^*L ≅ g^*f^*L canonically. The *value* of a section s of L at a point t : Spec K → X is
t^*s ∈ t^*L, a K-line; after a generator of t^*L is chosen it is an element of K. For f : Y → X
and K-points t′, t″ of Y with f∘t′ = f∘t″ = t, the values of a section of f^*L at t′ and t″ both
lie in t^*L, and, read after one generator of t^*L, whether they are equal or distinct does not
depend on that generator. A line bundle *trivial along* a closed subscheme D is a line bundle L
with a specified isomorphism
L|_D ≅ O_D. Comparison: the formal library presents functions, line bundles and their sections by
normalised families of germs (RankGapsOnThickCrosses §1.5), in which these isomorphisms are
equalities of families. In `Suggested.lean` the pullback p^*s of a global section s of an
invertible sheaf L along p is `pullSection` (Tau Ceti `AlgebraicGeometry.Scheme.Hom.pullbackSections`,
the unit of the pullback–pushforward adjunction on sections), and line-bundle classes are Tau Ceti's
`TauCeti.AlgebraicGeometry.LineBundleClass`.

**(ii) The plane.** For a scheme S, ℙ²_S = S × ℙ² is the projective bundle of O_S^3 (Tau Ceti
`TauCeti.AlgebraicGeometry.ProjectiveBundles.projectiveBundle`), with structure map π, H = O(1) and
coordinates x, y, w ∈ Γ(ℙ²_S, H), which have no common zero; z := y + w. The flag of ℙ²_S
(RankGapsOnThickCrosses §1.1) has H_x = H, the sections x, y, w, and all marks 0. The *sides* are Y
and W, with axes a_Y = y and a_W = w; the other axis of Y is w and that of W is y. The *corner* of
side b is the section c_b : S → ℙ²_S where x and a_b vanish, so c_Y = (0 : 0 : 1) and
c_W = (0 : 1 : 0); at both corners the other axis and z take the value 1, so z trivialises c_b^*H.
The *line* {x = 0} is identified with S × ℙ¹ by [y : w]. For p : X → ℙ²_S the *flag of p* is the
pullback of that flag (RankGapsOnThickCrosses §1.1), D_X := {p^*x = 0}, U_z ⊆ X is the open subscheme
where p^*z generates p^*H, and the *corner fibre* of b is X ×_(ℙ²_S) S along c_b, the closed
subscheme {p^*x = p^*a_b = 0}. Every point τ : T → X over a corner lies in U_z, and the value there
of a section of p^*H ⊗ (π∘p)^*N is read, through z, as a section of τ^*(π∘p)^*N: the *corner
values* below are read in this way. Over a field k, a k-point τ of ℙ²_k is the corner c_b exactly
when x and a_b vanish at τ (τ^*x = τ^*a_b = 0): the remaining coordinate is then nonzero, and τ is
(0 : 0 : 1) or (0 : 1 : 0). In `Suggested.lean`, ℙ^σ_k is the projective scheme (Mathlib
`AlgebraicGeometry.Proj`) of the polynomial ring k[X_i : i ∈ σ] graded by degree, with H = `projO1`
(its twisting sheaf 𝒪(1), invertible because the basic opens of the coordinates cover it) and the
coordinate sections `projCoord`; the plane over a field is `planeScheme`, with coordinates
`planeCoord` (x, y, w for the indices 0, 1, 2).

**Checks.**

- The corner of side Y is where y vanishes: c_Y = (0 : 0 : 1), where x = y = 0 and w = z = 1. Taking
  (0 : 1 : 0) as the corner of Y would make a_Y = y equal to 1 there, so the corner fibre
  {p^*x = p^*y = 0} would not lie over it.
- U_z is not all of X: on the line, z vanishes exactly at (0 : 1 : −1), which is neither corner;
  this is the point over which 4.1(b) reads off connectedness.

**(iii) Classical inputs are theorems.** Five classical results enter the routes below as cited
theorems and never as hypotheses: existence of spectral covers (AlgebraicVectorBundles §4.3);
connectedness of the zero scheme of a regular section of an ample line bundle
(SchemeAndStackFoundations §4.27); injectivity of H²(−, 𝔾_m) at the
generic point of a noetherian integral regular scheme (TwistedBundlesAndHermitianPencils §3.1);
homotopy invariance, H^i(𝔸^m_k, ℤ/n) = 0 for i > 0 over an algebraically closed field k with n
invertible in k (LefschetzPencilsAndVanishingCycles §2.5); and finiteness of étale cohomology with
torsion coefficients prime to the characteristic for proper schemes over an algebraically closed
field (EtaleCohomologyFoundations §F.3). Comparison: the formal library states these five as class
hypotheses (OAI26lib: the class Spectral of Book.lean; the class Bertini of
FunctionFieldBSD/PicardSchemes/BertiniSpec.lean; the class Generic of
FunctionFieldBSD/FinitelyGeneratedFields/Generic.lean; the class EtHomotopy of
Transcendence/Deep/ProjectiveLine/SmoothSpec.lean; the finiteness class discharged in
FunctionFieldBSD/SharedResults.lean) and supplies them by its own terms
(FunctionFieldBSD/SharedResults.lean: EtHomotopy.functionBSD and
PeriodRelations.FinitePlaces.EtaleRealization.Finiteness.functionBSD;
FunctionFieldBSD/PicardSchemes/Bertini.lean: the instance bertini;
FunctionFieldBSD/Assembly/TateSurface.lean: PicCore.Bertini.functionBSD,
Deformation.Spectral.functionBSD and Fld.Generic.functionBSD;
Transcendence/PeriodRelations/TotalSpace/Existence.lean: assemblyStepTotExists).

**(iv) Sources and statuses.** OAI26TCD is the manuscript *The Tate conjecture for divisors in
positive characteristic* and OAI26lib its formal library, consulted as text. An OAI26lib locator
names a file, under lean/OAI/AlgebraicGeometry/FunctionFieldBSD/SurfaceDeformation unless it begins
with FunctionFieldBSD/ (for lean/OAI/AlgebraicGeometry/FunctionFieldBSD) or Transcendence/ (for
lean/OAI/NumberTheory/Transcendence), and declarations in it. A status *T1* means that the route
written is complete from Mathlib, Tau Ceti, the cited sections and earlier sections; *T2* that the
statement is exact and the route names the steps in order, the detailed proof being the formal
library's at the declarations named; *applied* that the statement is a known result, stated at its
home, with the case used written out. A statement whose
locator holds a declaration with a closed proof is *proved in the collection's Lean development*
for schemes in universe 0 (Convention (i)); nothing in this roadmap rebuilds that proof, and the
statement for schemes of every universe is this roadmap's.

**(v) Section ids.** The sections of each layer are numbered from 1. The parts of
TwistedBundlesAndHermitianPencils are also cited in one continuous numbering, in which this part
holds §§7–16: §7 is 1.1, §8 is 1.2 with Convention (ii), §9 is 2.1, §10 is 2.2, §11 is 2.3, §12 is
3.1, §13 is 3.2, §14 is 4.1, §15 is 4.2(b) and §16 is 4.3, clause letters and numerals unchanged.
The clauses 1.1(e)–(f), 1.2(a), 2.2(e)–(f), 4.1(e)–(f), 4.2(a), 4.2(c) and 4.2(d) have no
counterpart in that numbering.
"Part I" is TwistedBundlesAndHermitianPencils, cited with its own ids (§1.1 for its §1(a), §3.1 for
its §3(a), §4.3 for its §4(c)).

**(vi) Formal statements.** `Suggested.lean` states, on the carriers of Conventions (i) and (ii),
the degree adjustment 2.1(b) as `exists_birational_veryAmple_selfIntersection_eq`, the positioning
2.2(d) as `exists_planeSheet_birational` (its degree p^e + 1 form follows from it at once), the
Frobenius factorisation on the endpoint hypersurface 4.1(f) as `exists_frobenius_factorization`,
and the vanishing of H²(−, 𝔾_m)[n] on the endpoint hypersurface 4.2(d) as
`endpointSurface_GmEtale_H_two_eq_zero_of_nsmul_eq_zero`, with H²(X, 𝔾_m) the sheaf cohomology
(Mathlib `CategoryTheory.Sheaf.H`) of the multiplicative group on the small étale site (Tau Ceti
`AlgebraicGeometry.Scheme.GmEtale`). The other headline theorems are not stated there. The spectral
cover of a book (1.1(c)), on which the projected sheet 2.3, the families of 3.1, the pencil 3.2(d)
and the endpoint sheet 4.1(c) rest, is not a carrier at the pins: the pins have graded rings of
sections of graded algebras and their pullbacks, and total spaces with their functor of points, but
neither books, nor their evaluation at sections of pulled-back line bundles, nor spectral covers.
The Chern-class clauses of 4.2(a)–(c) and the lattice 4.3(b)–(e) need the Kummer Chern class
c₁ : Pic(X) → H²(X_ét, μ_n), which the pins lack as Part I's Convention (vi) says. The digit lemma
4.3(a) is algebra on three arbitrary abelian groups and names no object of this roadmap; the
lattice it serves is not statable, so it is a target of the README only.

## Layer 1: covers of the plane

Covers and books are defined over an arbitrary base, sheets over a field. The existence and the
universal property of spectral covers, the characteristic polynomial of a section and the local
isomorphism criterion are general facts about finite locally free morphisms; they are applied
here from AlgebraicVectorBundles §4.3.

### 1.1 Covers, books and spectral covers

Let S be a scheme, L a line bundle on S and d ∈ ℕ.

- (a) A morphism p : X → S is a *cover of degree d* (`IsCoverOfDegree`) if it is finite and flat
  and its rank at every point s ∈ S is d (Mathlib `AlgebraicGeometry.Scheme.Hom.finrank`, the
  dimension over κ(s) of the fibre algebra). Covers pull back along every S′ → S (Mathlib
  `AlgebraicGeometry.Scheme.Hom.finrank_pullback_snd`); for d > 0 a cover is surjective (Mathlib
  `AlgebraicGeometry.Scheme.Hom.one_le_finrank_iff_surjective`) and dim X = dim S, a finite
  surjective morphism preserving Krull dimension.
- (b) A *book of degree d for L* is a polynomial P = Σ_(i ≤ d) a_i T^i with a_d = 1 and
  a_i ∈ Γ(S, L^(d−i)) for i < d. For q : T → S and v ∈ Γ(T, q^*L), P(v) := Σ_i q^*a_i·v^i is a
  section of q^*L^d.
- (c) For p : X → S and u ∈ Γ(X, p^*L), (X, p, u) is a *spectral cover* of P if P(u) = 0 and for
  every scheme T, every q : T → S and every v ∈ Γ(T, q^*L) with P(v) = 0 there is exactly one
  a : T → X with p∘a = q and a^*u = v (through a^*p^*L ≅ q^*L). Thus (X, p, u) represents the
  functor T ↦ {(q, v) : P(v) = 0} and is unique up to unique isomorphism over S compatible with u.
- (d) *Statement.*
  - (i) Every book of degree d has a spectral cover, and every spectral cover of a book of degree d
    is a cover of degree d.
  - (ii) If (X, p, u) is a spectral cover of P and (Y, q, v) one of the pullback g^*P of P along
    g : S′ → S, the morphism a : Y → X over g with a^*u = v identifies Y with X ×_S S′.
  - (iii) Books pull back. For books P, Q, R of degree d for L, P + (Q − R) is a book of degree d
    for L. For sections s_1, …, s_d of L, ∏_i (T − s_i) is a book of degree d for L. For a book P of
    degree d for L and a section s of a line bundle M, the scaled polynomial
    P^(s) = Σ_i s^(d−i)·a_i·T^i is a book of degree d for L ⊗ M; scaling commutes with pullback,
    P^(1) = P and P^(0) = T^d.
  - (iv) (*Characteristic polynomial.*) If p : X → S is a cover of degree d, locally of finite
    presentation, and u ∈ Γ(X, p^*L), there is a book P of degree d for L with P(u) = 0.
  - (v) (*Local isomorphism.*) Let S be locally noetherian, q : Y → S and ν : X → Y with q and q∘ν
    covers of degree d, u ∈ Γ(Y, q^*L), k a field, s : Spec k → S, and a_1, …, a_d ∈ k distinct
    such that for each i some x_i : Spec k → X over s has value a_i of ν^*u (read after a
    generator of s^*L, Convention (i)). Then ν is an isomorphism over q⁻¹(V) for some open
    V ⊆ S containing the image of s.
- (e) A morphism p : X → S is a cover of degree d if and only if it is finite locally free of
  constant rank d, that is p is affine and p_*O_X is a finite locally free O_S-module of rank d
  (Tau Ceti `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf`). In particular every cover is of
  finite presentation, and (d)(iv) holds for every cover of degree d.
- (f) (*Local isomorphism over any base.*) Let S be a scheme, q : Y → S and ν : X → Y with q and
  q∘ν covers of degree d, u ∈ Γ(Y, q^*L), s ∈ S, K ⊇ κ(s) a field and x_1, …, x_d : Spec K → X
  points over s at which the values of ν^*u, read after a generator of L at s, are pairwise
  distinct. Then ν is an isomorphism over q⁻¹(V) for some open V ∋ s. Statement (d)(v) is the case
  of a locally noetherian S.

The API is the following.

- A cover of degree 0 is the empty scheme over S, and a cover of degree 1 is an isomorphism.
- For q : T → S, P(v) is natural: g^*(P(v)) = (g^*P)(g^*v) for every further g; a spectral cover of
  P pulls back to a spectral cover of g^*P by (d)(ii).
- Where L is trivialised by a generator e over an affine open Spec R ⊆ S, a book of degree d is a
  monic polynomial of degree d over R, and its spectral cover is Spec R[T]/(P) with u = T·e, free
  over R with basis 1, T, …, T^(d−1) (Mathlib `AdjoinRoot.powerBasis'`).
- The book of (d)(iv) is the characteristic polynomial of multiplication by u on p_*O_X; it is
  independent of all choices and commutes with base change.

Route. (i) Applied from AlgebraicVectorBundles §4.3: the spectral cover is the zero scheme of P(t)
in the total space V(L) of L (Tau Ceti `TauCeti.AlgebraicGeometry.totalSpace`, whose points over T
are the sections of the pulled-back bundle, `TauCeti.AlgebraicGeometry.totalSpaceHomIso`), t being
the tautological section; locally it is Spec R[T]/(P), free of rank d, so it is a cover of degree d.
(ii) Both Y and X ×_S S′ represent T ↦ {(q, v) : q : T → S′, (g^*P)(v) = 0}. (iii) T1,
coefficientwise: the coefficient of T^i in P^(s) is s^(d−i)a_i, a section of
M^(d−i) ⊗ L^(d−i) = (L ⊗ M)^(d−i), and the leading coefficient is s^0 = 1. (iv) Applied from
AlgebraicVectorBundles §4.3, by Cayley–Hamilton (Mathlib `Matrix.aeval_self_charpoly`): p_*O_X is
locally free of rank d and multiplication by u is a homomorphism p_*O_X → p_*O_X ⊗ L; in a local
basis its matrix has entries in L, the coefficient of T^i of its characteristic polynomial is, up
to sign, the sum of the principal minors of size d − i, a section of L^(d−i), and the polynomial
does not depend on the basis; applying Cayley–Hamilton to the section 1 gives P(u) = 0. (v) is the
case of (f). (e) A finite flat module whose fibre dimension is constant is finitely presented
(Mathlib `Module.FinitePresentation.of_finite_of_flat_of_rankAtStalk_constant`, with
`Module.rankAtStalk_eq` identifying the rank at a prime with the fibre dimension), hence locally
free; the converse is clear. (f) Trivialise L near s. In the fibre at s, the images in
(q∘ν)_*O_X ⊗ K of 1, u, …, u^(d−1), evaluated at x_1, …, x_d, form the Vandermonde matrix of the
distinct values (Mathlib `Matrix.det_vandermonde`), so the map q_*O_Y → (q∘ν)_*O_X of locally
free O_S-algebras of rank d is surjective, hence bijective, on the fibre at s; by Nakayama's lemma
it is surjective on a neighbourhood of s, and a surjection between locally free modules of the same
finite rank is an isomorphism; X and Y being affine over S, ν is an isomorphism over that
neighbourhood.

Locator: OAI26lib, Cover.lean (IsCover, IsCover.pull, IsCover.surjective, IsCover.dim); Book.lean
(Book, Casts, the class Spectral); BookBasic.lean (Book.pull, Book.add_sub, Book.prod_X_sub_C,
Book.coeff_scale, Book.scale, Book.pull_scale, Book.scale_zero); BookAffine.lean
(casts_AdjoinRoot, IsCover.of_basis), BookCover.lean (IsCover.of_local, Casts.cover) and
Spectral.lean for (i); Casts.lean (exists_pullback) for (ii); CharpolyBook.lean (IsCover.book) with
Charpoly.lean (charpoly_eq, charpoly_book) for (iv); LocalIso.lean (local_iso, iso_cover) for (v).
Status: (a)–(c) definitions; (d)(iii) T1; (d)(i), (ii), (iv), (v) applied from
AlgebraicVectorBundles §4.3, the formal library's route outlined (T2); (d) proved in the
collection's Lean development; (e) and (f) T1.

Comparison: for S a curve, the spectral cover of a book is the spectral curve of the Hitchin base
point it defines for the general linear group (EndoscopicTransferAndUnitaryTraceComparison §3.8); a
book is that datum over any base.

*Needs:* AlgebraicVectorBundles §§4.1, 4.2 and 4.3; Tau Ceti
`TauCeti.AlgebraicGeometry.InvertibleSheaf`,
`TauCeti.AlgebraicGeometry.totalSpace`, `TauCeti.AlgebraicGeometry.totalSpaceHomIso`,
`TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf`; Mathlib `AlgebraicGeometry.IsFinite`,
`AlgebraicGeometry.Flat`, `AlgebraicGeometry.Scheme.Hom.finrank`,
`AlgebraicGeometry.Scheme.Hom.finrank_pullback_snd`,
`AlgebraicGeometry.Scheme.Hom.one_le_finrank_iff_surjective`,
`Module.FinitePresentation.of_finite_of_flat_of_rankAtStalk_constant`, `Module.rankAtStalk_eq`,
`Matrix.aeval_self_charpoly`, `Matrix.det_vandermonde`, `AdjoinRoot.powerBasis'`.

**Checks.**

- Constant rank is part of the definition: over S = Spec k ⊔ Spec k, the morphism from
  Spec k ⊔ (Spec k ⊔ Spec k) sending the first point to the first copy and the other two to the
  second is finite and flat, of rank 1 and 2 at the two points, and is a cover of no degree.
- The book of degree 0 is P = 1 and its spectral cover is empty, a cover of degree 0; the book
  T + a_0 of degree 1 has spectral cover S itself with u = −a_0.
- Spectral covers need not be reduced: over Spec k the book T² has spectral cover Spec k[T]/(T²), a
  cover of degree 2 with one point.
- Scaling multiplies a_i by s^(d−i), not by s^i: for P = T² + a_1T + a_0 and s = 0, P^(0) = T²,
  whereas multiplying a_i by s^i would give the non-monic 0·T² + 0·T + a_0.
- For X = Spec(k × k) → Spec k and u = (α, β), the characteristic polynomial is
  (T − α)(T − β) = T² − (α + β)T + αβ; for α = β it is (T − α)², of degree 2, while the minimal
  polynomial T − α has degree 1 and is not a book of degree 2.
- The distinct values in (d)(v) are needed: over Spec k let Y = X = Spec k[T]/(T²), u = T and ν
  given by T ↦ 0. Then q and q∘ν are covers of degree 2 and ν is not an isomorphism; ν^*u = 0 takes
  only one value at the single point.

### 1.2 Sheets and the flag of a cover

Let k be a field and d ≥ 2. A *sheet of degree d over k* consists of an integral scheme X, a
cover p : X → ℙ²_k of degree d such that D = D_X is integral, a section u of p^*H, for each side b
injective *corner values* a_b : {0, …, d − 1} → k, and for each b and i a k-point σ_(b,i) of X
with p∘σ_(b,i) = c_b and value u(σ_(b,i)) = a_(b,i) (read through z, Convention (ii)). Its
structure morphism is π∘p, and the σ_(b,i) are its *corner points*. A *spectral sheet* is a sheet
with a book P of degree d for O(1) on ℙ²_k of which (X, p, u) is a spectral cover. For a sheet U we
write X_U, p_U, u_U, D_U and a^U.

In `Suggested.lean` a sheet is the structure `PlaneSheet`, with the surface `PlaneSheet.X`, the
cover `PlaneSheet.p`, the section `PlaneSheet.u`, the corner values `PlaneSheet.cornerValue` (the
sides Y and W numbered 0 and 1) and the corner points `PlaneSheet.cornerPoint`, whose properties
are the fields `PlaneSheet.isIntegral`, `PlaneSheet.isCover`, `PlaneSheet.two_le`,
`PlaneSheet.isIntegral_curve`, `PlaneSheet.cornerPoint_section`, `PlaneSheet.cornerPoint_x`,
`PlaneSheet.cornerPoint_axis` and `PlaneSheet.cornerPoint_value`; it is a scheme over k through π∘p
(`PlaneSheet.instOver`). The curve D_X is the zero scheme of p^*x, whose ideal sheaf is
`lineIdeal` (Tau Ceti `TauCeti.AlgebraicGeometry.InvertibleSheaf.zeroIdealSheaf`). The condition
p∘σ_(b,i) = c_b is written there, as Convention (ii) allows, as the vanishing of x and a_b at
σ_(b,i), and the value condition as σ_(b,i)^*u = a_(b,i)·σ_(b,i)^*p^*z.

- (a) Let S be a scheme and p : X → ℙ²_S a cover of degree d ≥ 2. Then π∘p is proper, flat and of
  finite presentation, and p^*H is ample relative to π∘p; the flag of p lies over π∘p in degree d
  (RankGapsOnThickCrosses §1.2); D_X → S × ℙ¹ is a cover of degree d, the base change of p along the
  line; and every corner fibre is a cover of degree d of S.
- (b) *Statement.* For a cover p : X → ℙ²_k of degree d ≥ 2, X is projective over k (Tau Ceti
  `TauCeti.AlgebraicGeometry.IsProjective`) with p^*H ample, dim X = 2, the flag of p lies over π∘p
  in degree d (RankGapsOnThickCrosses §1.2) with D_X → ℙ¹_k a cover of degree d, the base change of
  p along the line {x = 0}, and each corner fibre is a cover of degree d of Spec k.

The API is the following.

- The line and the corners are pulled back along cartesian squares: D_X = X ×_(ℙ²_S) (S × ℙ¹) and
  the corner fibre of b is X ×_(ℙ²_S) S along c_b.
- A corner point σ of a sheet lies on D and in U_z, and the values of u at the d corner points over
  c_b are the d distinct corner values a_(b,0), …, a_(b,d−1).
- Sheets pull back along field extensions k ⊆ k′ when X and D stay integral, the corner values
  being mapped into k′.

Route. (a) T2. π∘p is the composite of a finite flat finitely presented morphism with the proper
flat finitely presented π. O(1) is π-ample and p is affine, so p^*O(1) is (π∘p)-ample, its
restriction over each affine open of S being the pullback of an ample line bundle along an affine
morphism (StacksMorphisms Lemma 38.7, tag 0892, p. 85). x is a nonzerodivisor in every local ring
of ℙ²_S (in the charts where y or w is 1 it is a coordinate of a polynomial ring, and it is a unit
where it generates), and p is flat, so p^*x is a nonzerodivisor in every local ring of X. The line
and the corners are pulled back along cartesian squares and covers pull back (1.1(a)); the line is
S × ℙ¹ by [y : w]. (b) The case S = Spec k: p^*H is ample, X proper over k, so a power of p^*H
embeds X in a projective space (AlgebraicModuliForArithmeticGeometry §1.4), and X is projective;
dim X = dim ℙ²_k = 2 by 1.1(a).

Locator: OAI26lib, Sheet.lean (Sheet); Plane.lean (Plane, Plane.flag, line, sq_line, corner,
corner_x, corner_axis, corner_z, corner_other, sq_corner); Projection.lean (proper, over, ample,
projective, Plane.dim, IsCover.dim_two, IsCover.dim_D). Status: definitions; (b) T2, proved in the
collection's Lean development; (a) T2, in the generality in which the formal library proves its
clauses (Projection.lean, over).

*Needs:* §1.1; RankGapsOnThickCrosses §§1.1 and 1.2; StableReduction §2.5;
AlgebraicModuliForArithmeticGeometry §1.4; Tau Ceti
`TauCeti.AlgebraicGeometry.ProjectiveBundles.projectiveBundle`,
`TauCeti.AlgebraicGeometry.IsProjective`, `TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple`;
Mathlib `AlgebraicGeometry.IsProper`, `AlgebraicGeometry.Flat`, `AlgebraicGeometry.IsIntegral`.

**Checks.**

- Over a field k of characteristic ≠ 2, the book T² − y² − w² of degree 2 for O(1) has the quadric
  cone {T² = y² + w²} ⊂ ℙ³_k as spectral cover, an integral surface singular at (1 : 0 : 0 : 0),
  whose curve D is the smooth conic {T² = y² + w²} in the plane x = 0. At both corners the book
  restricts to T² − 1, so the corner values can be taken a_Y = a_W = (1, −1): a spectral sheet of
  degree 2 that is not smooth.
- The corner values must be injective: the book T² − yw has the integral quadric cone {T² = yw} as
  spectral cover, but at both corners yw = 0 and the book restricts to T², with the single root 0;
  this book carries no sheet.
- For the cover ℙ²_k → ℙ²_k, (x : y : w) ↦ (x² : y² : w²), of degree 4 (k of characteristic ≠ 2),
  D_X = {x² = 0} is not reduced, so it is a cover whose flag lies over π∘p in degree 4 but which
  carries no sheet.

### Examples

- The endpoint surface of 4.1 with d = 2 over a field of characteristic ≠ 2 containing an element i
  with i² = −1 is the smooth quadric {T² = x² − y² + w²}, a spectral sheet with corner values ±1 on
  Y and ±i on W. Over 𝔽₃ the book restricts at c_W to T² + 1, whose values at 0, 1, 2 are 1, 2, 2:
  the corner fibre of W has no 𝔽₃-point, and the quadric is a spectral cover carrying no sheet.
- Over a field of characteristic ≠ 2 the book T² − x² has as spectral cover the union of the
  planes T = x and T = −x in ℙ³_k, a cover of degree 2 of ℙ²_k whose X is not integral and whose
  curve D = {x = 0, T² = 0} is a double line; at both corners the book restricts to T², so it
  carries no sheet.

### Dependencies

1.1 needs AlgebraicVectorBundles §§4.1, 4.2 and 4.3, and Mathlib's finite flat morphisms, ranks,
characteristic
polynomials, Vandermonde determinants and power bases of adjoined roots. 1.2 needs 1.1,
RankGapsOnThickCrosses §§1.1 and 1.2 for flags, StableReduction §2.5 for relative ampleness and
AlgebraicModuliForArithmeticGeometry §1.4 for projectivity.

## Layer 2: positioning a surface

A smooth projective surface over an algebraically closed field is made into a sheet of any large
degree: point blow-ups bring the self-intersection of a very ample line bundle to the required
value (2.1), a general projection by three of its sections makes the surface a cover of the plane
with smooth curve D and étale corner fibres (2.2), and the characteristic polynomial of the
section u replaces the sheet by a spectral sheet isomorphic to it near the corners (2.3).

### 2.1 The degree adjusted by point blow-ups

Let k be algebraically closed. A *surface over k* is an integral scheme, projective and smooth of
relative dimension 2 over k (in Part I a surface need not be integral). Over the algebraically
closed k this is the smooth projective surface of EllipticSurfacesAndUniruledness (its
Conventions), which asks geometric integrality: over such a field that is integrality, and both
notions of projective mean a closed subscheme of a projective space over k. For surfaces T and S
over k, f : T → S is *birational over k* if it is a morphism over k and an isomorphism over a nonempty
open subset of S. For line bundles L, M on a surface, L·M is the intersection pairing of
SchemeAndStackFoundations §5.9, symmetric and bilinear. A line bundle L on X is *very ample
relative to* f : X → Y if for some finite set I there is g : X → ℙ^I with (f, g) : X → Y × ℙ^I an
immersion and g^*O(1) ≅ L: relative very ampleness in the sense of
AlgebraicModuliForArithmeticGeometry §1.4 (StacksMorphisms Definition 39.1, tag 01VM, p. 86) for a
free module of finite rank. *Very ample* on a
surface, or over k, means relative to the structure morphism; the immersion is then closed, the
surface being proper. In `Suggested.lean` these are `IsSmoothProjectiveSurface`, `IsBirationalOver`
and `IsVeryAmpleOver` (an immersion over k into ℙ^σ_k for a finite set σ, pulling `projO1` back to
the class), and the pairing is Tau Ceti's `TauCeti.AlgebraicGeometry.Chow.classIntersectionNumber`,
χ(O) − χ(L^(−1)) − χ(M^(−1)) + χ(L^(−1) ⊗ M^(−1)), the same coefficient of the same numerical
polynomial as SchemeAndStackFoundations §5.9.

- (a) (*One step.*) Let f : T → S be birational over k and H very ample on S. There are a surface
  R, a morphism p : R → T and a line bundle E on R such that p and f∘p are birational over k,
  p^*f^*H ⊗ E^(−1) is very ample relative to p, E·E = −1, and E·p^*M = 0 for every line bundle M
  on T.
- (b) Let H be very ample on S with H·H > 0. For every sufficiently large d there are a surface T,
  a morphism f : T → S birational over k and a very ample line bundle A on T with A·A = d
  (`exists_birational_veryAmple_selfIntersection_eq`).

Route. (a) T2, in the formal library's order. Choose a closed point b of T in the open subset over
which f is an isomorphism; closed points are dense and k-rational. Finitely many sections of f^*H
generate the ideal of b twisted by f^*H: if sections s_0, …, s_n of H embed S, the sections
s_i·s_j(f(b)) − s_j·s_i(f(b)) (values read after a generator of the fibre) cut out f(b), and f is an
isomorphism over a neighbourhood of f(b), so their pullbacks vanish only at b and generate the
ideal of b there. Let p : R → T be the blow-up of b (Tau Ceti
`AlgebraicGeometry.Scheme.IdealSheafData.isProjective_blowupToBase`) and E the line bundle O(E) of
its exceptional divisor. By the embedding of a blow-up by generators of its centre
(SchemeAndStackFoundations §4.26), those sections embed R in ℙ^N_T over T
with O(1) restricting to p^*f^*H ⊗ E^(−1), which is therefore very ample relative to p; R is
smooth of relative dimension 2 (Tau Ceti
`AlgebraicGeometry.Scheme.Hom.smoothOfRelativeDimension_blowupToBase_comp_of_closedPoint`),
integral, and projective over k (AlgebraicModuliForArithmeticGeometry §1.10, applied to
p^*f^*H ⊗ E^(−1) and a very ample line bundle on T). The exceptional divisor is a
projective line over k on which E^(−1) restricts to O(1) (Tau Ceti
`AlgebraicGeometry.Scheme.IdealSheafData.exists_blowupExceptionalIsoProjectiveLine_of_closedPoint`),
and p^*M restricts to a trivial line bundle on it; since E·K is the degree of K on the exceptional
curve, E·E = −1 and E·p^*M = 0, the numbers of NeronModelsAndSemistableAbelianVarietiesPartII §4.0.
The isomorphism locus of f∘p is that of f less the point f(b). (b) T1 given (a), with h = H·H. Say
that (r, D) is *reached* if some surface T, f : T → S birational over k and very ample A on T have
(f^*H^r ⊗ A)·(f^*H^r ⊗ A) = D.

- For r < m, (S, id, H^(m−r)) reaches (r, h·m²).
- If (T, f, A) reaches (n + r, D) with n > 0, then (r, D − n²) is reached: apply (a) to f and H,
  and put A′ = (p^*f^*H ⊗ E^(−1))^n ⊗ p^*A, very ample by AlgebraicModuliForArithmeticGeometry
  §1.10 (a positive power of a line bundle very ample relative to p, tensored with the pullback of
  a very ample one). With K = f^*H^(n+r) ⊗ A one has p^*f^*H^r ⊗ A′ = p^*K ⊗ E^(−n), whose square
  is K·K − 2n(E·p^*K) + n²(E·E) = K·K − n², since p^* keeps intersection numbers
  (CyclotomicClassGroupsAndStickelberger §4.3, degree 1 for a birational p), E·p^*K = 0 and
  E·E = −1.
- Let d > h·(8h)² and let m be least with d ≤ h·m². Then m > 8h and h(m − 1)² < d. By Lagrange's
  theorem (Mathlib `Nat.sum_four_squares`) h·m² − d = a² + b² + c² + e², and
  (a + b + c + e)² ≤ 4(h·m² − d) < 4h(2m − 1) < m², so r := a + b + c + e < m. From (r, h·m²),
  four steps with n = a, b, c, e (a step with n = 0 changing nothing) reach (0, d): A·A = d.

Locator: OAI26lib, Surface.lean (Surface); Transcendence/Geo/Proj/Ample.lean (IsVeryAmple) and
Transcendence/Geo/Proj/VeryAmple.lean (IsVeryAmple.pow, IsVeryAmple.comp); Surgery.lean (IsoOpen,
center, blow, exceptional_numbers, step) with VeryPoint.lean (IsVeryAmple.cuts_section) and
Blowup.lean (graph, exceptional); Adjust.lean (IsoOpen.inter, square, Saved, Saved.next, squares,
adjust). Status: (a) T2; (b) T1 given (a); both proved in the collection's Lean development.

*Needs:* SchemeAndStackFoundations §§0.3, 4.11, 4.26 and 5.9; StableReduction §4.1;
AlgebraicModuliForArithmeticGeometry §§1.4 and 1.10; CyclotomicClassGroupsAndStickelberger §4.3;
NeronModelsAndSemistableAbelianVarietiesPartII §4.0;
Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.isProjective_blowupToBase`,
`AlgebraicGeometry.Scheme.Hom.smoothOfRelativeDimension_blowupToBase_comp_of_closedPoint`,
`AlgebraicGeometry.Scheme.IdealSheafData.exists_blowupExceptionalIsoProjectiveLine_of_closedPoint`;
Mathlib `Nat.sum_four_squares`, `AlgebraicGeometry.Smooth`, `AlgebraicGeometry.IsIntegral`.

**Checks.**

- The pairing is normalised by O(1)·O(1) = 1 on ℙ²_k: with χ(O(n)) = (n + 1)(n + 2)/2,
  χ(O) − 2χ(O(−1)) + χ(O(−2)) = 1 − 0 + 0 = 1, and the formal library's
  χ(O(2)) − 2χ(O(1)) + χ(O) = 6 − 6 + 1 = 1: both are the coefficient of ab in χ(O(a + b)).
- Relative very ampleness is weaker than very ampleness: for the blow-up p : R → ℙ²_k of a point,
  p^*O(1) ⊗ E^(−1) is the pencil of lines through the point, very ample relative to p (it embeds R
  in ℙ²_k × ℙ¹ over ℙ²_k) but of square 1 − 1 = 0, hence not very ample.
- The threshold computed for S = ℙ²_k, H = O(1), h = 1 and d = 65 > 64: m = 9, 81 − 65 = 16 = 4²,
  r = 4; (ℙ²_k, id, O(5)) reaches (4, 81), and one step with n = 4 gives
  A = (p^*O(1) ⊗ E^(−1))^4 ⊗ p^*O(5) = p^*O(9) ⊗ E^(−4) with A·A = 81 − 16 = 65.

### 2.2 The projection and the positioning

Let k be algebraically closed; (e) and (f) hold over wider fields.

- (a) For a surface S over k and L very ample on S, there are p : S → ℙ²_k over k and d = L·L > 0
  such that p is a cover of degree d whose flag line p^*H is very ample (isomorphic to L), D_S is
  smooth over k and every corner fibre is étale over k.
- (b) If p : X → ℙ²_k is a cover of degree d with p^*H very ample over k and étale corner fibres,
  there are a section u of p^*H and injective a_b : {0, …, d − 1} → k such that for all b and i
  some k-point of X over c_b has value a_(b,i) of u.
- (c) If X is integral and p : X → ℙ²_k is a cover of degree d ≥ 2 with X and D_X smooth over k,
  then D_X is integral.
- (d) (*Positioning.*) For every surface S over k and every sufficiently large d there are a sheet
  U of degree d over k and f : X_U → S over k, an isomorphism over a nonempty open subset of S,
  with X_U and D_U smooth over k (`exists_planeSheet_birational`). Hence for every Y separated of
  finite type over k, projective, smooth and integral with dim Y = 2 (that is, a surface over k:
  an integral k-scheme smooth of dimension 2 is smooth of relative dimension 2), and every integer
  p ≥ 2, there are e > 0 and such U and f for Y with degree p^e + 1.
- (e) Statement (a) holds for every infinite field k, a surface over k being an integral scheme
  projective and smooth of relative dimension 2 over k.
- (f) Let k be any field and p : X → ℙ²_k a cover of degree d with X connected. Then D_X is
  connected; if D_X is moreover normal, it is integral. Statement (c) follows.

Route. (a) T2, as the case of (e). (e) Iterated Bertini over the infinite field k
(SchemeAndStackFoundations §4.13): the sections of L whose zero scheme is smooth form a dense open
subset of the space of sections, and so do those whose zero scheme meets a given smooth curve in a
smooth scheme of dimension 0; choose x, then y, then w general, w also avoiding the finitely many
points of {x = y = 0}. Then {x = 0} is smooth, {x = y = 0} and {x = w = 0} are étale over k, and
x, y, w have no common zero, so they generate L and define p : S → ℙ²_k with p^*O(1) ≅ L. Since
p^*O(1) is ample and S is proper, p is finite (Tau Ceti
`AlgebraicGeometry.Scheme.Hom.isFinite_of_isAmple_pullback`); a quasi-finite morphism from the
normal integral surface S to ℙ²_k is flat (Tau Ceti
`AlgebraicGeometry.Scheme.Hom.flat_of_locallyQuasiFinite_to_projectivePlane`, or miracle flatness,
ModularCurves §0.9); its rank is locally constant (Mathlib
`AlgebraicGeometry.Scheme.Hom.isLocallyConstant_finrank`), hence constant as ℙ²_k is connected;
and by the projection formula (CyclotomicClassGroupsAndStickelberger §4.3)
L·L = p^*O(1)·p^*O(1) = d·(O(1)·O(1)) = d. (b) T1. A corner fibre, finite étale of rank d over
the algebraically closed k, has d k-points. Sections s_0, …, s_N of p^*H embedding X separate two
distinct points x ≠ x′ over the same corner: if s_i(x) = s_i(x′) for all i (values read through z)
the two points would have the same image in ℙ^N. So for each such pair the combinations
u = Σ λ_i s_i with u(x) = u(x′) form a proper linear subspace, and over the infinite field k some u
avoids the finitely many of them; the values of u at the d points over c_b are then distinct, and
a_b lists them. (f) T2. X is proper over k and p^*H is ample, the pullback of an ample line bundle along the
affine morphism p (StacksMorphisms Lemma 38.7, tag 0892, p. 85); p^*x is a nonzerodivisor in
every local ring (p flat); and at every closed point ξ of X the local ring has depth at least 2: a
regular system of parameters (f_1, f_2) of the regular local ring of ℙ²_k at p(ξ) stays a regular
sequence in the flat extension O_(X,ξ). So the zero scheme D_X of p^*x is connected
(SchemeAndStackFoundations §4.27). The local rings of a normal scheme are
domains, so the irreducible components of a normal noetherian scheme are disjoint and open, and a
connected one is integral. (c) T2: X integral is connected, and D_X smooth over k is normal, so
(f) applies. (d) T2. S has a very ample H, and H·H > 0 by (a). For large d, 2.1(b) gives (T, f, A)
with A·A = d; (a) applied to (T, A) gives a cover of degree d with D smooth and étale corner fibres;
(b) gives the section u, the corner values and the corner points; (c) gives D integral. For Y,
take the threshold m of the first part and d = p^(m+1) + 1 ≥ m.

Locator: OAI26lib, Triple.lean (snc_sections, Surface.triple); Transcendence/Geo/Proj/Bertini.lean
(SNC.bertini); TripleCover.lean (Plane.inter_O1, Surface.cover, IsCover.etale, Surface.projection)
for (a); Separate.lean (IsCover.sections, separate, IsCover.separating) for (b); IntegralD.lean
(IsCover.integral_D) for (c), with the class Bertini of FunctionFieldBSD/PicardSchemes/BertiniSpec.lean;
Position.lean (Surface.position, position) for (d). Status: (a), (c), (d) T2; (b) T1; proved in the
collection's Lean development, (a) there for every infinite field; (e) T2; (f) T2.

*Needs:* §§1.1, 1.2, 2.1; SchemeAndStackFoundations §§4.13 and 4.27; ModularCurves §0.9;
StableReduction §2.5;
CyclotomicClassGroupsAndStickelberger §4.3; Tau Ceti `AlgebraicGeometry.Scheme.Hom.isFinite_of_isAmple_pullback`,
`AlgebraicGeometry.Scheme.Hom.flat_of_locallyQuasiFinite_to_projectivePlane`; Mathlib
`AlgebraicGeometry.Scheme.Hom.isLocallyConstant_finrank`, `AlgebraicGeometry.Etale`,
`IsAlgClosed`.

**Checks.**

- For S = ℙ²_k and L = O(2), d = L·L = 4: a general triple of conics without common zero gives a
  cover ℙ²_k → ℙ²_k of degree 4, the composite of the Veronese embedding and a linear projection.
- For S = ℙ¹_k × ℙ¹_k and L = O(1, 1), d = 2: the sections of L are the linear forms on ℙ³_k, and
  x, y, w define the projection of the quadric surface {F = 0} from a point P off it, a double
  cover of ℙ²_k whose fibre over the line through P and v is cut out by s²·F(P) + s·B(P, v) + F(v),
  B the polar form of F. In characteristic ≠ 2 it is branched along the conic
  B(P, v)² = 4·F(P)·F(v); in characteristic 2, B is alternating and B(P, ·) is a nonzero linear
  form vanishing at P, so the cover is still separable but branched along the line B(P, v) = 0. For
  x, y, w general as in (a) the corners lie off the branch locus, D_S is a smooth conic and each
  corner fibre has two points, so S is a sheet of degree 2 in every characteristic.
- The choice in (a) must be general: over a field of characteristic 2 the quadric
  {t² + x·t + y·w = 0} in coordinates (x : y : w : t) is smooth and misses the centre
  (0 : 0 : 0 : 1), and its projection is branched along the line {x = 0}. With this x the curve
  D_S = {t² = y·w} maps purely inseparably onto the line and each corner fibre is one nonreduced
  point, so the corner fibres are not étale and no sheet arises; with y as the first coordinate
  instead, D_S is the line pair {t² + x·t = 0}, which is not smooth.
- Connectedness of X is needed in (f): for X = ℙ²_k ⊔ ℙ²_k with p the identity on each copy, a cover
  of degree 2, D_X is two disjoint lines.
- Normality is needed for integrality in (f): the spectral cover of T² − x² (Layer 1, Examples) is
  connected, and its D_X, the double line, is connected but not reduced.

### 2.3 The projected sheet

Let k be a field and U a sheet of degree d over k. There are a spectral sheet A of degree d over k,
with book the characteristic polynomial P of u_U (1.1(d)(iv)) and with the corner values of U, and
ν : X_U → X_A with p_A∘ν = p_U and ν^*u_A = u_U. For every side b there is an open V ∋ c_b of ℙ²_k
such that ν is an isomorphism over p_A⁻¹(V); in particular ν is an isomorphism near the image of
every corner point of U.

Route. T1 given 1.1. p_U is finite over the noetherian ℙ²_k, hence of finite presentation, so
1.1(d)(iv) gives a book P of degree d for O(1) with P(u_U) = 0, 1.1(d)(i) its spectral cover
(X_A, p_A, u_A), and the universal property the morphism ν. Over c_b the corner points σ_(b,i) of
U carry the distinct values a_(b,i) of ν^*u_A, so 1.1(d)(v) gives V. X_A is integral: p_A⁻¹(V) is
isomorphic to p_U⁻¹(V), integral and nonempty; V is dense in the integral ℙ²_k, so its inclusion is
schematically dominant (Mathlib `AlgebraicGeometry.IsSchemeTheoreticallyDominant`), hence so is the
inclusion of p_A⁻¹(V) in X_A, a flat base change of a quasi-compact schematically dominant open
immersion (Mathlib `AlgebraicGeometry.IsSchemeTheoreticallyDominant.of_isPullback`); so X_A is
reduced (Mathlib `AlgebraicGeometry.IsSchemeTheoreticallyDominant.isReduced`) and, containing a
dense irreducible open subset, irreducible. The same argument over the line, near c_Y, shows D_A
integral, ν restricting to D_U → D_A. The corner points of A are the ν∘σ_(b,i).

Locator: OAI26lib, Projected.lean (integral_cover, integral_projected_D, projected, iso_corner).
Status: T1 given 1.1 (its (iv) and (v) applied from AlgebraicVectorBundles §4.3); proved in the
collection's Lean development.

*Needs:* §§1.1 and 1.2; Mathlib `AlgebraicGeometry.IsSchemeTheoreticallyDominant`,
`AlgebraicGeometry.IsSchemeTheoreticallyDominant.of_isPullback`,
`AlgebraicGeometry.IsSchemeTheoreticallyDominant.isReduced`.

**Checks.**

- A spectral sheet is its own projected sheet: the characteristic polynomial of multiplication by
  T on R[T]/(P) is P, so A = U and ν is the identity.

### Examples

- The quadric ℙ¹_k × ℙ¹_k with L = O(1, 1) is positioned as a sheet of degree 2 (2.2, Checks);
  its projected sheet is itself: u is a fourth linear form t on ℙ³_k, the quadric does not contain
  the centre of projection, so its equation is t² + ℓ·t + q with ℓ and q forms in x, y, w, and it is
  the spectral cover of the book T² + ℓT + q.
- ℙ²_k with L = O(1) gives a cover of degree 1, an isomorphism, and no sheet; with L = O(2) it gives
  a cover of degree 4, and 2.1(b) reaches every large degree from it.

### Dependencies

2.1 needs SchemeAndStackFoundations §§0.3 and 4.11 for blow-ups, SchemeAndStackFoundations §4.26
for their embedding by generators of the centre, SchemeAndStackFoundations §5.9 for the
intersection pairing, StableReduction §4.1, AlgebraicModuliForArithmeticGeometry §§1.4 and 1.10
for relative very ampleness and its powers and composites, CyclotomicClassGroupsAndStickelberger
§4.3 and NeronModelsAndSemistableAbelianVarietiesPartII §4.0. 2.2 needs 1.1, 1.2 and 2.1,
SchemeAndStackFoundations §4.13 for Bertini's theorem, SchemeAndStackFoundations §4.27 for the
connectedness of ample divisors, ModularCurves §0.9, StableReduction §2.5
and CyclotomicClassGroupsAndStickelberger §4.3. 2.3 needs 1.1 and 1.2.

## Layer 3: families of sheets and the pencil

A family of sheets over a base S is a spectral cover of ℙ²_S of a book whose corner restrictions
split, with sections through the corner roots and marks that separate them; its fibres over the
good locus of a gauge, the ink, carry split flags. The sheets a family contains are panels in the
sense of RankGapsOnThickCrosses. Any two spectral sheets of the same degree are contained in one
family over ℙ¹.

### 3.1 Gauges, families and contained sheets

- (a) A *gauge* on a scheme S is a pair g = (L_g, t_g) of a line bundle and a section; its *good
  locus* is the open subset where t_g generates L_g, and on it t_g trivialises L_g. Gauges multiply,
  (L, t)·(L′, t′) = (L ⊗ L′, t ⊗ t′), with unit (O, 1), and their isomorphism classes form a
  commutative monoid; good loci of products are intersections; gauges pull back,
  o^*(L, t) = (o^*L, o^*t), good loci pull back, and the pullback along o : T → S is isomorphic to
  the trivial gauge (O, 1) if and only if o lands in the good locus. Every section t of a line
  bundle L gives the gauge (L, t), whose good locus is the locus where t generates.
- (b) A *base over k* is a smooth, projective, integral k-scheme of dimension 1; a *place* of it is
  a k-point.
- (c) A *family of degree d ≥ 2* over a scheme S consists of:
  - a line bundle N on S;
  - a book P of degree d for H ⊗ π^*N on ℙ²_S;
  - a spectral cover (X, p, u) of P, p a cover of degree d (1.1(d)(i));
  - *corner roots* a_(b,i) ∈ Γ(S, N) for each side b and i < d (c_b^*(H ⊗ π^*N) being identified
    with N through z);
  - a gauge g = (L_g, t_g) on S, the *ink*: a pair, not only its isomorphism class, since the marks
    are sections of its line bundle;
  - *marks* m_(b,i) ∈ Γ(U_z, (π∘p)^*L_g) for each side b and i ∈ ℕ;
  - for all b and i < d a section τ_(b,i) : S → X with p∘τ_(b,i) = c_b, τ_(b,i)^*u = a_(b,i) and
    τ_(b,i)^*m_(b,j) = t_g if j = i and 0 if j ≠ i, j < d.
- (d) Let k be a field, o : Spec k → S and U a sheet of degree d over k. U is *attached* to the
  family M at o by i : X_U → X if, for some generator θ of the k-line o^*N, p∘i = (o × id)∘p_U,
  i^*u = u_U and θ(o^*a_(b,j)) = a^U_(b,j) for all b and j (through θ), and o lands in the good
  locus of the ink. M *contains* U at o if moreover the square formed by i, X_U → Spec k, π∘p and o
  is cartesian: U is the fibre of M at o.
- (e) *Statement.*
  - (i) If U is attached to M at o by i, the flag of p_U with the marks i^*m_(b,j), read as
    functions on U_z through the trivialisation o^*t_g of o^*L_g, is a split flag of degree d over
    X_U → Spec k, and U with it is a panel of degree d over k (RankGapsOnThickCrosses §1.2); its
    flag and marks are those of M pulled back along i. This is the *panel flag* of U.
  - (ii) If moreover Z is a sheet of degree d and ν : X_Z → X_U satisfies p_U∘ν = p_Z,
    ν^*u_U = u_Z and a^Z = a^U, then Z is attached to M at o by i∘ν, and its panel flag is the
    pullback of that of U along ν.
  - (iii) For every o : T → S landing in the good locus of the ink, X ×_S T with the pulled-back
    flag and marks (read through o^*t_g) is proper over T, and its flag is split of degree d over T.

The API is the following.

- Isomorphism classes of gauges form a commutative monoid under the product, pullback induces a
  monoid homomorphism, and (o∘o′)^*g ≅ o′^*o^*g.
- Families pull back along every S′ → S, by 1.1(d)(ii) for the spectral cover and by pullback of the
  remaining data, and the good locus of the pulled-back ink is the preimage of the good locus.
- The section τ_(b,i) is determined by (b, i): it is the unique S-point of X over c_b at which u
  takes the value a_(b,i) (1.1(c)).

Comparison: in the formal library a gauge is a line bundle presented by germs with a section
normalised to equal 1 wherever it is a unit, and the gauge of a section t is obtained after
multiplying t by a unit family v; with invertible sheaves the normalisation is the trivialisation
of L_g by t_g over the good locus, and v = 1.

Route. T1. (i) For a corner point σ of U over c_b with u_U(σ) = a^U_(b,j), the points i∘σ and
τ_(b,j)∘o of X lie over the same point of ℙ²_S and give u the same value, so they are equal by the
universal property (1.1(c)). Hence the pulled-back marks take the values δ_(jj′) at σ, o^*t_g being
1 in the trivialisation of the good locus, while x and a_b vanish there. Where z generates, the
marks are sections of O = H ⊗ H_x^(−1), the line o^*L_g being trivialised. The remaining conditions
of a panel (projective, H ample, X and D integral, dim X = 2, dim D = 1, the flag over π∘p_U in
degree d) are 1.2(b) and the definition of a sheet. (ii) Direct from (d). (iii) The same with the
base change of the sections τ_(b,i), and 1.2(a) for properness and the flag over the base.

Locator: OAI26lib, Gauge.lean (Gauge, good, the CommMonoid instance, pull, pull_good, pull_eq_one,
of_reg); Base.lean (Base, Place); Family.lean (stageLine, Family, Attaches, Contains, Painted);
Paint.lean (Paints, flagMark, painted, split, painted_bc for (iii), paints, panel, comp and flag for
(i)–(ii)). Status: definitions; (e) T1; proved in the collection's Lean development.

*Needs:* §§1.1 and 1.2; RankGapsOnThickCrosses §§1.1 and 1.2; Tau Ceti
`TauCeti.AlgebraicGeometry.InvertibleSheaf`.

**Checks.**

- The good locus is where t_g generates, not where it is nonzero as a section: on Spec ℤ the gauge
  (O, 2) has nonzero section everywhere, but its good locus is Spec ℤ[1/2], and its pullback to
  Spec 𝔽₂ is (𝔽₂, 0), not trivial.
- On ℙ²_k the gauge (O(1), x) has good locus the complement of the line; its pullback to a k-point
  of the line is the pair (k, 0) and to any other k-point is trivial.
- Attachment needs the ink: if two corner roots of one side agree at o, the ink of a painted family
  (3.2(c)) vanishes at o, and no sheet is attached there, a sheet's corner values being injective.

### 3.2 The pencil

Let k be a field and d ≥ 2.

- (a) For a scheme S, a line bundle N on S and sections a_(b,i) of N (b a side, i < d),
  base(a) := ∏_(i<d) (T − (w·a_(Y,i) + y·a_(W,i))) is a book of degree d for H ⊗ π^*N on ℙ²_S, and
  its restriction to c_b is ∏_i (T − a_(b,i)).
- (b) If A is a spectral sheet of degree d over k with book P, the restrictions of P and of
  base(a^A) to each corner c_b are both ∏_i (T − a^A_(b,i)).
- (c) (*Painting.*) Let P be a book of degree d for H ⊗ π^*N on ℙ²_S and a_(b,i) sections of N
  such that each a_(b,i) is a root of the restriction of P to c_b. Put
  δ = ∏_b ∏_(i≠j) (a_(b,i) − a_(b,j)), a section of N^(2d(d−1)). There is a family M over S with
  book P, line N and corner roots a_(b,i), whose ink is the gauge (N^(2d(d−1)), δ) and whose marks
  are, for i < d,
  m_(b,i) = z^(1−d)·∏_(j≠i) (u − z·a_(b,j))·∏ (a_(c,i′) − a_(c,j′)), the last product over the
  ordered pairs i′ ≠ j′ of all sides c except those with c = b and i′ = i (so that
  m_(b,i) = δ·∏_(j≠i) (u − z·a_(b,j))/(z·(a_(b,i) − a_(b,j))) where δ is invertible), and
  m_(b,i) = δ for i ≥ d. For every field k′, every o : Spec k′ → S and every sheet U over k′ that is,
  for some generator θ of o^*N, a spectral cover of the pullback of P along o with
  θ(o^*a_(b,j)) = a^U_(b,j) for all b and j, M contains U at o.
- (d) For any two spectral sheets A and Z of degree d over k there are a base B over k, places
  φ ≠ ψ of B and a family M of degree d over B containing A at φ and Z at ψ; one may take
  B = ℙ¹_k, φ = (1 : 0) and ψ = (0 : 1).

Route. T1 given 1.1(d)(i)–(ii). (a) By 1.1(d)(iii): each factor is a book of degree 1, since
w·a_(Y,i) + y·a_(W,i) is a section of H ⊗ π^*N; at c_b, x = a_b = 0 and the other axis is 1. (b)
Both are monic of degree d at c_b, and the d distinct a^A_(b,i) are roots of P there (the corner
points of A), so the product of the pairwise coprime T − a^A_(b,i) divides P|_(c_b). (c) Take the
spectral cover of P (1.1(d)(i)) and its sections τ over c_b with u = a_(b,i), which exist because
a_(b,i) is a root (1.1(c)). At such τ, where u = z·a_(b,i), every factor of m_(b,i) is the
corresponding factor of δ, so m_(b,i) = δ, while for j ≠ i, j < d, the factor u − z·a_(b,i) of
m_(b,j) vanishes. On U_z the marks are sections of the ink's line pulled back. For o and U as
stated, the square is cartesian by 1.1(d)(ii), and o lands in the good locus because each a^U_b is
injective. (d) Let B = ℙ¹_k with coordinates μ_A, μ_Z ∈ Γ(B, O(1)), N = O(1), φ = (1 : 0) and
ψ = (0 : 1); put a_(b,i) = μ_A·a^A_(b,i) + μ_Z·a^Z_(b,i) and, with Q^(μ) the scaling of
1.1(d)(iii) of the pullback of Q to ℙ²_B,
P = base(a) + Σ_(E = A, Z) (P_E^(μ_E) − base(a^E)^(μ_E)), a book for H ⊗ π^*O(1) by
1.1(d)(iii). At c_b both brackets vanish by (b), so (c) applies. At φ, with θ the generator μ_A(φ),
μ_A = 1 and μ_Z = 0: the A-bracket is P_A − base(a^A), the Z-bracket is T^d − T^d, and a(φ) = a^A,
so P restricts to P_A; symmetrically at ψ. (c) gives M.

Locator: OAI26lib, Interpolate.lean (base, base_book, base_corner, base_map for (a); EndData,
corner_eq for (b); lift, correction, correction_corner, interpolate for the scaling and the
corrections); Ink.lean (Pairs, delta, color, color_at, delta_unit, reg_mark_color, paint_family) for
(c); Pencil.lean (pencil) for (d), with B the line {x = 0} of the plane and its points given by
FunctionFieldBSD/SurfaceFlags/Over.lean (origin). Status: T1 given 1.1 (its (i) and (ii) applied from
AlgebraicVectorBundles §4.3); proved in the collection's Lean development.

*Needs:* §§1.1, 1.2 and 3.1.

**Checks.**

- The mark formula for d = 2, b = Y, i = 0: the ordered pairs other than (Y; 0, 1) are (Y; 1, 0),
  (W; 0, 1) and (W; 1, 0), so on U_z, with z = 1,
  m_(Y,0) = (u − a_(Y,1))(a_(Y,1) − a_(Y,0))(a_(W,0) − a_(W,1))(a_(W,1) − a_(W,0)); it equals δ at
  u = a_(Y,0) and 0 at u = a_(Y,1).
- base(a) at c_Y = (0 : 0 : 1), where w = 1 and y = 0, is ∏ (T − a_(Y,i)); at c_W it is
  ∏ (T − a_(W,i)). Exchanging y and w in base(a) would put the roots of W at the corner of Y.
- At φ = (1 : 0) the pencil of (d) restricts to base(a^A) + (P_A − base(a^A)) + (T^d − T^d) = P_A,
  using P^(0) = T^d; with the scaling by s^i in place of s^(d−i), the Z-bracket would not vanish.

### Examples

- For d = 2 over a field of characteristic ≠ 2 containing an element i with i² = −1, the quadric
  cone of 1.2 (book T² − y² − w², corner values ±1 on both sides) and the smooth quadric of the
  endpoint (book T² − x² + y² − w², corner values ±1 on Y and ±i on W) are joined by the family
  over ℙ¹_k of 3.2(d); its ink δ is
  ((2μ_A + 2μ_Z)·(−2μ_A − 2μ_Z))·((2μ_A + 2iμ_Z)·(−2μ_A − 2iμ_Z)), which vanishes at
  (1 : −1) and (1 : i), where two corner roots of one side meet. These zeros depend on how the
  corner values of the two ends are listed: with the values of the endpoint on Y listed as
  (−1, 1), the factor of Y becomes (2μ_A − 2μ_Z)·(−2μ_A + 2μ_Z) and the first zero moves to
  (1 : 1). For every listing the ink is nonzero at (1 : 0) and (0 : 1), the corner values of each
  end being distinct.

### Dependencies

3.1 needs 1.1 and 1.2 and RankGapsOnThickCrosses §§1.1 and 1.2. 3.2 needs 1.1, 1.2 and 3.1.

## Layer 4: the endpoint surface and its divisor classes

The endpoint is the spectral cover of the book T^d − x^d + y^d − (−w)^d. For d = q + 1, q = p^e, it is
a Fermat surface whose points in the chart y + w = 1 factor, after Frobenius, through the affine
plane (4.1). That factorisation kills H²(−, ℤ/n) at the generic point, which with the injectivity
of the Brauer group at the generic point makes every class of H²(X, μ_n) a Chern class and kills
H²(X, 𝔾_m)[n] (4.2). Over an algebraic closure of 𝔽_p this gives, by an elementary lemma on abelian
groups, the lattice of line bundles trivial along D that Part III is planned to carry into its
deformation data (4.3).

### 4.1 The endpoint surface

Let k be a field and d ≥ 1.

- (a) The *endpoint book* of degree d is F_d = T^d − x^d + y^d − (−w)^d, a book of degree d for O(1)
  on ℙ²_k; an *endpoint model* is a spectral cover (X, p, t) of F_d (one exists, 1.1(d)(i)).
  Remark: X is the surface {T^d − x^d + y^d − (−w)^d = 0} in ℙ³_k, p is the projection from
  (0 : 0 : 0 : 1), which does not lie on it, and t = T; the total space of O(1) on ℙ²_k is ℙ³_k
  minus that point, and the surface with T satisfies 1.1(c). D_X is the plane curve
  {T^d + y^d − (−w)^d = 0}.
- (b) If d ≠ 0 in k, X and D_X are smooth over k and integral.
- (c) If k is algebraically closed, d ≥ 2 and d ≠ 0 in k, some endpoint model is a spectral sheet
  of degree d whose corner values a_Y are the d roots of T^d = (−1)^d and a_W the d roots of
  T^d = −1.
- (d) (*Explicit parametrisation.*) Let k be algebraically closed of characteristic p,
  q = p^e > 1, (X, p, t) an endpoint model of degree q + 1, K a field of characteristic p and
  s : Spec K → X a point of U_z (that is, z(s) = 1 in the chart where z generates). Then there are
  β : Spec k[t_1, t_2] → X and a ring homomorphism γ : k[t_1, t_2] → K with s∘F^e = β∘Spec(γ), F the
  absolute Frobenius of Spec K; the route gives β over k.
- (e) Statement (d) holds for every field k of characteristic p containing 𝔽_(q²).
- (f) (*The hypersurface form.*) Let k be algebraically closed of characteristic p, q = p^e > 1,
  X_(q+1) ⊂ ℙ³_k the hypersurface {F_(q+1) = 0}, that is, the projective scheme of
  k[x, y, w, T]/(F_(q+1)) (`endpointForm` for F_d, `endpointIdeal` for the homogeneous ideal it
  generates, `endpointSurface` for the hypersurface; the three are defined for every d ∈ ℕ, and for
  d = 0 the hypersurface is all of ℙ³_k, as the Checks below show), K a field of characteristic p and
  s : Spec K → X_(q+1) a point of the chart y + w ≠ 0. Then there are β : Spec k[t_1, t_2] → X_(q+1)
  and a ring homomorphism γ : k[t_1, t_2] → K with s∘F^e = β∘Spec(γ)
  (`exists_frobenius_factorization`). By the remark of (a), (d) and (f) are one statement: the
  hypersurface with the projection p and t = T is an endpoint model, endpoint models are unique up
  to unique isomorphism over ℙ²_k compatible with t, and U_z is the chart y + w ≠ 0.

Route. (a) Definitions; the remark is T1, from the coordinates: on ℙ³_k minus (0 : 0 : 0 : 1),
(x : y : w : T) ↦ (x : y : w) is the total space of O(1), with T its tautological section. (b)
Applied: SchemeAndStackFoundations §0.9a's hypersurface certificate
N·X_i^m = a_i·F + Σ_j b_ij·∂F/∂X_j holds with a_i = 0, N = d and m = d − 1, since
d·X_i^(d−1) = ±∂F_d/∂X_i for each coordinate; N is a unit of k, so the
surface (n = 3) and the plane curve (n = 2) are smooth and geometrically integral. The formal
library's route lifts points across square-zero extensions of local rings, solving for the d-th
power of a unit coordinate, and obtains connectedness, hence integrality, from the fibre of the
cover over (0 : 1 : −1), and of D_X → ℙ¹_k over (1 : −1), which is the single point T = 0. (c) T1
given (a) and (b): over the algebraically closed k with d invertible, a nonzero element has d
distinct d-th roots; F_d restricts to T^d − (−1)^d at c_Y = (0 : 0 : 1) and to T^d + 1 at
c_W = (0 : 1 : 0), and the universal property gives the corner points. (d) T1, as the case of (e).
(e) T1. Write (x, y, w, T) for the coordinates of s∘F^e in the chart y + w = 1, the q-th powers of
those of s, and a ∈ K for the value of T − x at s, so that a^q = T − x; read K as a k-algebra
through s∘F^e. Choose c ∈ k with c^q + c = −1, which exists in 𝔽_(q²) (the trace 𝔽_(q²) → 𝔽_q is
onto). In any ring of characteristic p, with U, W, a arbitrary, x = U + c·a^q, w = −(W + c),
v = W + a·U and D = a^(q²) − a, one has F_(q+1)(x, 1 − w, w, x + a^q) = v^q + v + D·U: indeed
(X + cb + b)^(q+1) − (X + cb)^(q+1) = X^q·b + X·b^q when c^q + c = −1, applied with
(X, b) = (U, a^q) and (W, 1), and (−1)^(q+1) = 1. So the point gives v^q + v + D·U = 0 in K, which
is solved by v = r + D·b′ and U = −(D^(q−1)·b′^q + b′) with r^q + r = 0, r ∈ 𝔽_(q²) ⊆ k: if D ≠ 0,
r = 0 and b′ = v/D; if D = 0, v is a root of T^q + T, all of which lie in 𝔽_(q²), and b′ = −U. The
same formulas over k[t_1, t_2], with a = t_1, b′ = t_2 and this r, satisfy v^q + v + D·U = 0
identically, so they define β into the chart y + w = 1 (1.1(c)); γ sends t_1 to a and t_2 to b′, and
both points have the same coordinates (1.1(c)). (f) T1: it is (d) for the endpoint model of the
remark of (a), whose chart y + w = 1 is the one in which the computation of (e) takes place.

Comparison: since (−1)^(q+1) = 1 in characteristic p, the endpoint model of degree q + 1 is
T^(q+1) = x^(q+1) − y^(q+1) + w^(q+1), a diagonal form with coefficients ±1 that a rescaling by
(q + 1)-th roots of −1 makes Σ X_i^(q+1): the Fermat surface of degree q + 1, the zero locus of the
nondegenerate Hermitian form diag(1, −1, 1, −1) over 𝔽_(q²); the manuscript's right-hand surface is
a Hermitian surface in affine coordinates (OAI26TCD Definition 8.1, p. 40). (b) is a case of
SchemeAndStackFoundations §0.9a; (d) is an explicit form of the unirationality of this surface,
which EllipticSurfacesAndUniruledness §1.5 records, in its Checks, for Fermat surfaces of degree
p^ν + 1, here as a factorisation of every point of the chart through the affine plane after
Frobenius. For q = 3 the surface is the Fermat quartic in characteristic 3, a K3 surface, which
K3Surfaces records as unirational with Picard number 22 (its Layer 0, Examples, the case of its
§0.2, sub-target (i)). Lines on the surface, its Picard lattice and the Frobenius action on it play
no part here and are not stated; the Hermitian varieties elsewhere in the tree are curves
(AlgebraicCurves; SchemeAndStackFoundations §5.11; LefschetzPencilsAndVanishingCycles).

Locator: OAI26lib, HermitianSurfaces/Model.lean (form, poly, book, eval, Model, exists_model, Rep,
lift) for (a); HermitianSurfaces/Smooth.lean (smooth, smooth_D) and HermitianSurfaces/Integral.lean
(conn, integral) for (b); HermitianSurfaces/Sheet.lean (roots, Equation, ofSheet, sheet) for (c);
HermitianSurfaces/Param.lean (D, solve, change_vars, param_form, Model.factor) for (d). Status: (a)
definitions, the remark T1; (b) applied; (c), (d) T1; proved in the collection's Lean development;
(e) and (f) T1.

*Needs:* §§1.1 and 1.2; SchemeAndStackFoundations §0.9a.

**Checks.**

- The hypothesis d ≠ 0 in k is needed in (b): in characteristic p, F_p = (T − x + y + w)^p, since
  (−w)^p = −w^p for p odd and −w² = w² for p = 2; the endpoint model of degree p is a p-fold plane,
  neither reduced nor smooth.
- The standing hypothesis d ≥ 1 is needed for the remark of (a): at d = 0 the formula gives
  F_0 = 1 − 1 + 1 − 1 = 0, not the book 1 of degree 0 (whose spectral cover is empty, 1.1, Checks),
  and {F_0 = 0} is all of ℙ³_k, which contains (0 : 0 : 0 : 1), so the projection from that point
  is not defined on it. For every d ≥ 1, F_d takes the value 1 at (0 : 0 : 0 : 1).
- For d = 2 in characteristic ≠ 2 the endpoint model is the smooth quadric {T² = x² − y² + w²}; when
  k contains an element i with i² = −1 it is a spectral sheet with corner values ±1 at c_Y and ±i
  at c_W. Over 𝔽₃ the restriction T² + 1 at c_W has no root, so the model carries no sheet there:
  (c) needs the roots of T^d = −1 in k.
- The identity behind (d), for q = 2: in characteristic 2 with c² + c = 1, that is c a primitive
  cube root of unity in 𝔽_4, (X + cb + b)³ − (X + cb)³ = X²b + Xb² + (c² + c + 1)b³ = X²b + Xb².

### 4.2 Chern classes of the endpoint surface

- (a) Let X be a noetherian integral scheme whose local rings are regular, with function field K and
  generic point η : Spec K → X, let n ≥ 1 be invertible on X and ζ a root datum of order n on X
  (Part I, Convention (iii)). Suppose there are a universal homeomorphism ψ : Spec K → Spec K, a
  scheme Y with H²(Y, ℤ/n) = 0, and morphisms γ : Spec K → Y and β : Y → X with η∘ψ = β∘γ. Then
  every class of H²(X, ℤ/n) is, through ζ, the Kummer class c₁(L) ∈ H²(X, μ_n) of a line bundle L;
  so H²(X, μ_n) = c₁(Pic X) and H²(X, 𝔾_m)[n] = 0.
- (b) *Statement.* Let k be algebraically closed of characteristic p, q = p^e > 1, n ≥ 1 with
  n ≠ 0 in k, and S a spectral sheet of degree q + 1 over k with book F_(q+1), smooth over k. For
  every root datum ζ of order n on X_S, every class of H²(X_S, ℤ/n) is, through ζ, the Kummer class
  c₁(L) ∈ H²(X_S, μ_n) of a line bundle; so H²(X_S, μ_n) = c₁(Pic X_S) and H²(X_S, 𝔾_m)[n] = 0, in
  particular Br(X_S)[n] = 0.
- (c) In the situation of (b), for every prime ℓ ≠ p, T_ℓ H²(X_S, 𝔾_m) = 0 and H²(X_S, ℤ_ℓ(1)) is
  the ℤ_ℓ-span of c₁(Pic X_S); so the classes of line bundles span H²(X_S, ℚ_ℓ(1)).
- (d) (*The hypersurface form.*) Let k be algebraically closed of characteristic p, q = p^e > 1,
  n ≥ 1 with n ≠ 0 in k, and X_(q+1) ⊂ ℙ³_k the hypersurface {F_(q+1) = 0} of 4.1(f). Then
  H²(X_(q+1), 𝔾_m)[n] = 0: every class of the étale cohomology group H²(X_(q+1), 𝔾_m) killed by n
  is 0 (`endpointSurface_GmEtale_H_two_eq_zero_of_nsmul_eq_zero`). By the remark of 4.1(a) the
  hypersurface with the projection p and t = T is an endpoint model, and the surface X_S of every
  spectral sheet S with book F_(q+1) is isomorphic to it over ℙ²_k, endpoint models being unique up
  to unique isomorphism; so (d) is the clause H²(X_S, 𝔾_m)[n] = 0 of (b).

Route. (a) T1. Let α ∈ H²(X, ℤ/n). Then ψ^*η^*α = γ^*β^*α = 0, and ψ^* is an isomorphism on
H²(Spec K, ℤ/n), a universal homeomorphism inducing an equivalence of étale sites
(EtaleCohomologyFoundations §F.0.4); so η^*α = 0. Hence exp_ζ(α) ∈ H²(X, 𝔾_m), killed by n, pulls
back along η to exp(η^*α) = 0 (Part I, Convention (iii)), and is 0 by injectivity at the generic
point (Part I §3.1). By the Kummer sequence (Part I §1.1(a)) the class ζ_*(α) of H²(X, μ_n), which
maps to exp_ζ(α) = 0, is c₁ of a line bundle. As ζ_* is an isomorphism, H²(X, μ_n) = c₁(Pic X),
and H²(X, 𝔾_m)[n], the image of H²(X, μ_n), is 0. (b) T1 given 4.1(d) and the cited sections; it is
the formal library's route. X_S is smooth over k and integral, so its local rings are regular
(Part I §3.1, the case of a smooth irreducible scheme). The open subscheme U_z contains the corner
points, where z = 1, and is a nonempty open subscheme of the integral X_S (the flag of p_S,
RankGapsOnThickCrosses §1.1), so it contains the generic point η, and 4.1(d) with s = η gives
η∘F^e = β∘Spec(γ) with β : 𝔸²_k → X_S. The power F^e of the absolute Frobenius is a universal
homeomorphism, acting as the identity on étale cohomology (EtaleCohomologyFoundations §F.10.2), and
H²(𝔸²_k, ℤ/n) = 0 (LefschetzPencilsAndVanishingCycles §2.5); (a) applies. A primitive n-th root of
unity of k gives a root datum of order n on X_S, so H²(X_S, μ_n) = c₁(Pic X_S); Br(X_S)[n] lies in
H²(X_S, 𝔾_m)[n] (SchemeAndStackFoundations §2.22). (c) T1 given (b). H²(X_S, 𝔾_m)[ℓ^t] = 0 for all
t, so T_ℓ H²(X_S, 𝔾_m) = 0. X_S is proper over the algebraically closed k, so H²(X_S, μ_ℓ) is finite
(EtaleCohomologyFoundations §F.3) and H²(X_S, ℤ_ℓ(1)) is finitely generated (Part I §1.2(c)); κ is
then 0, and its kernel, the ℤ_ℓ-span of c₁(Pic X_S) (Part I §1.3(a)), is everything. (d) T1 given
(a), 4.1(b) and 4.1(f). q + 1 is prime to p, so X_(q+1) is smooth over k and integral (4.1(b)), and
its local rings are regular. The chart y + w ≠ 0 is a nonempty open subscheme (it contains the
k-points over c_W = (0 : 1 : 0), where y + w = 1 and T^(q+1) = −1), so it contains the generic
point η, and 4.1(f) with s = η gives η∘F^e = β∘Spec(γ) with β : 𝔸²_k → X_(q+1). As in the route of
(b), F^e is a universal homeomorphism, H²(𝔸²_k, ℤ/n) = 0, and a primitive n-th root of unity of k
gives a root datum of order n; (a) gives H²(X_(q+1), 𝔾_m)[n] = 0.

Comparison: for unirational K3 surfaces the spanning of (c) is K3Surfaces §0.2, sub-target (i),
whose route there, with ℚ_ℓ-coefficients, resolves a dominant rational map from ℙ² and pushes
forward; the case q = 3 here is the Fermat quartic in characteristic 3 of its Examples. The route
here needs β defined on all of 𝔸², uses neither properness nor resolution nor push-forward, and
reaches finite coefficients, hence H²(X_S, 𝔾_m)[n] = 0 for every n prime to p. Apart from the
factorisation of 4.1(d), each step is a known result cited at its home; their combination is the
collection's argument, written here. It is not the theorem on unirational surfaces, and nothing is
added to another roadmap for it. The manuscript proves the vanishing of the n-torsion of the Brauer
group of its right-hand surface (OAI26TCD display (8.1), p. 40) differently (Scope and ownership,
relation to the manuscript).

Locator: OAI26lib, HermitianSurfaces/Chern.lean (z_generic for the generic point, zero_field for
the vanishing at points of the chart, c1 for (b));
Transcendence/PeriodRelations/FinitePlaces/EtaleRealization/GridDiagonal.lean (affine_vanish), with
the class EtHomotopy of
Transcendence/Deep/ProjectiveLine/SmoothSpec.lean; FunctionFieldBSD/FinitelyGeneratedFields/Generic.lean
(the class Generic). Status: (b) T1 given 4.1(d) and the cited sections; proved in the collection's
Lean development; (a) T1; (c) T1 given (b); (d) T1 given (a), 4.1(b) and 4.1(f).

*Needs:* §§1.2 and 4.1; TwistedBundlesAndHermitianPencils §§1.1, 1.2, 1.3 and 3.1;
RankGapsOnThickCrosses §1.1;
EtaleCohomologyFoundations §§0.9, F.0.4, F.3 and F.10.2; LefschetzPencilsAndVanishingCycles §2.5;
SchemeAndStackFoundations §2.22; PurityForFlatCohomology §§7.9 and 8.10; Tau Ceti
`AlgebraicGeometry.Scheme.GmEtale`; Mathlib `CategoryTheory.Sheaf.H`.

**Checks.**

- Agreement on ℙ²_k, k algebraically closed and n invertible in k: with ψ the identity, Y = 𝔸²_k
  the chart w ≠ 0 and β its inclusion, H²(𝔸²_k, ℤ/n) = 0, and (a) gives H²(ℙ²_k, μ_n) = c₁(Pic ℙ²_k),
  which is ℤ/n generated by c₁(O(1)), and H²(ℙ²_k, 𝔾_m)[n] = 0, as the projective bundle formula
  (EtaleCohomologyFoundations §0.9) and Part I §1.1 give.
- The factorisation is needed: on X = Spec ℝ with n = 2 and the root datum 1 ↦ −1,
  H²(X, 𝔾_m)[2] = Br(ℝ) = ℤ/2 ≠ 0, and no factorisation exists, since a section β∘γ = ψ of Spec ℝ
  through Y would make H²(ℝ, ℤ/2) = ℤ/2 inject into H²(Y, ℤ/2) = 0.
- The Frobenius twist cannot be dropped from (b): with ψ the identity, a factorisation η = β∘γ
  through 𝔸²_k would make the function field of X_S isomorphic to the residue field of a point of
  𝔸²_k of transcendence degree 2, that is to k(t_1, t_2), so X_S would be rational; for q = 3 it is
  a K3 surface, with a nonzero global 2-form, and is not.

### 4.3 The digit lemma, the lattice and the endpoint specification

- (a) (*Digit lemma.*) Let A, B, C be abelian groups with C finite, ℓ ≥ 2 an integer, g : A → C a
  homomorphism with ker g ⊆ ℓA, j : A → B and deg : B → ℤ homomorphisms such that every element of
  B of degree 0 has finite order, and H ∈ A with deg j(H) > 0. There are m ≥ 0, L_1, …, L_m ∈ ker j
  and c > 0 such that for all t ≥ 0, all r ≥ 0 prime to ℓ^t, and all x ∈ A and y ∈ B with
  ℓ^t·y = j(x), there are digits v_i ∈ {0, …, ℓ^t − 1} and b ∈ A with c·x = r·Σ_i v_i·L_i + ℓ^t·b.
- (b) (*Lattice.*) A sheet S of degree d over k has the *lattice at* a prime ℓ if there are m ≥ 0,
  line bundles L_1, …, L_m on X_S trivial along D_S (Convention (i); equivalently, whose classes lie
  in the kernel of Pic X_S → Pic D_S) and c > 0 such that for every t ≥ 0, every root datum ζ of
  order ℓ^t on Spec k, every α ∈ H²(X_S, D_S; ℤ/ℓ^t) (Part I §4.3) and every r ≥ 0 prime to ℓ^t,
  there are digits v_i ∈ {0, …, ℓ^t − 1} with c·π(α) = c₁^ζ((L_1^(v_1) ⊗ ⋯ ⊗ L_m^(v_m))^r) in
  H²(X_S, ℤ/ℓ^t), where c₁^ζ(L) is the class corresponding through ζ, pulled back to X_S, to the
  Kummer class c₁(L) ∈ H²(X_S, μ_(ℓ^t)).
- (c) *Statement.* Let k be algebraic over a finite field, ℓ a prime and S a sheet over k such that
  ℓ is invertible in k, H^i(X_S, μ_(ℓ^t)) is finite for all i and t, and for every t and every
  root datum ζ of order ℓ^t on X_S every class of H²(X_S, ℤ/ℓ^t) is, through ζ, the Kummer class of
  a line bundle. Then S has the lattice at ℓ.
- (d) (*Endpoint specification.*) The endpoint specification is the following assertion: for every
  algebraically closed field k algebraic over a finite field, of prime characteristic p, and every
  e > 0, there is a spectral sheet S of degree p^e + 1 over k with X_S and D_S smooth over k and with
  the lattice at every prime ℓ ≠ p.
- (e) *Statement.* The endpoint specification holds, with the endpoint model of 4.1(c) for
  d = p^e + 1 and its book F_(p^e+1).

Route. (a) T1. The image under g of {a ∈ A : deg j(a) = 0} is finite; choose a_1, …, a_m of degree
0 representing it. Every a of degree 0 is a_i + ℓ·b for some i and some b of degree 0, since
ℓ·deg j(b) = 0 in ℤ. By induction on t, such an a is Σ v_i·a_i + ℓ^t·b with v_i < ℓ^t: from
a = a_(i′) + ℓb and b = Σ v′_i·a_i + ℓ^t·b′ follows a = Σ (δ_(ii′) + ℓv′_i)·a_i + ℓ^(t+1)·b′, with
δ_(ii′) + ℓv′_i < ℓ^(t+1). Let D₀ = deg j(H) and e > 0 kill every j(a_i); put L_i = e·a_i and
c = e·D₀. Given x and y, deg j(x) = ℓ^t·deg(y) =: ℓ^t·c′, so y′ = D₀·x − ℓ^t·c′·H has degree 0; with
u·r + u′·ℓ^t = 1, D₀·x = r·(u·y′) + ℓ^t·(u′·y′ + c′·H); write u·y′ = Σ v_i·a_i + ℓ^t·z and multiply
by e. (c) T1 given (a): A = Pic X_S, C = H²(X_S, μ_ℓ), g = c₁ (with kernel ℓ·Pic X_S, Part I
§1.1(a)), B = Pic D_S, j the restriction and deg the degree on the projective curve D_S
(SchemeAndStackFoundations §3.3). A class of degree 0 on the integral curve D_S is numerically
trivial, hence of finite order (AlgebraicModuliForArithmeticGeometryPartII §2.12(b)); H = p^*O(1) is
ample, of positive degree on D_S (AlgebraicModuliForArithmeticGeometryPartII §1.7(i)). A class
trivial on D_S is represented by a line bundle with a trivialisation along D_S. Given α, π(α)
restricts to 0 on D_S (the exact sequence of the pair, Part I §4.3); take x with c₁^ζ(x) = π(α);
then c₁(x|_(D_S)) = 0, so x|_(D_S) = ℓ^t·y (Part I §1.1(a) on D_S); (a) gives
c·x = r·Σ v_i·L_i + ℓ^t·b, and c₁^ζ kills ℓ^t·b. (e) T1 given 4.1 and 4.2: d = p^e + 1 ≥ 3 is prime
to p; 4.1(c) and (b) give a spectral sheet with X and D smooth; for ℓ ≠ p, X_S is proper over the
algebraically closed k, so its cohomology with coefficients μ_(ℓ^t) is finite
(EtaleCohomologyFoundations §F.3), and 4.2(b) for n = ℓ^t gives the last hypothesis of (c).

Comparison: (a) is elementary algebra and (b) the collection's packaging; (c) combines three known
results, the Kummer sequence, the torsion of numerically trivial classes over algebraic extensions
of finite fields and finiteness; of the clauses of (d) for this surface, smoothness of X and D is
classical (4.1(b)), the split corners are elementary (4.1(c)), and the lattice clause rests on 4.2,
a consequence of the unirationality of 4.1(d).

Locator: OAI26lib, HermitianSurfaces/Digits.lean (digits, reps, correct, lattice_digits) for (a);
HermitianSpec.lean (Sheet.Lattice for (b), Hermitian for (d)); HermitianSurfaces/Lattice.lean
(lift_unit, gauge, relative for the representatives trivial along D; pic_prod, lines, lattice for
(c)); FunctionFieldBSD/IntersectionTheory/CurveTorsion.lean (torsion_of_degree_zero);
FunctionFieldBSD/KummerCohomology/Finite.lean (FiniteCoh, FiniteCoh.of_proper),
FunctionFieldBSD/KummerCohomology/Kummer.lean (c1_zero_iff) and
FunctionFieldBSD/KummerCohomology/Coord.lean (exp, exp_c1); HermitianSurfaces/Proof.lean (the instance of Hermitian) for (e), its term
FunctionFieldBSD/Assembly/TateSurface.lean (Deformation.Hermitian.functionBSD). Status: (b), (d)
definitions; (a), (c), (e) T1 given the cited sections; proved in the collection's Lean development.

*Needs:* §§1.2, 4.1 and 4.2; TwistedBundlesAndHermitianPencils §§1.1 and 4.3;
SchemeAndStackFoundations §3.3; AlgebraicModuliForArithmeticGeometryPartII §§1.7 and 2.12;
EtaleCohomologyFoundations §F.3.

**Checks.**

- (a) with A = B = ℤ, C = ℤ/ℓ, g the reduction, j = deg = id and H = 1: m = 1, a_1 = 0, e = 1, c = 1,
  and ℓ^t·y = x gives x = r·0 + ℓ^t·y.
- The digits must range up to ℓ^t: with A = ℤ², B = ℤ, C = (ℤ/ℓ)², g the reduction, j the first
  projection, deg = id and H = (1, 0), the elements of degree 0 are the (0, b), and one may take
  a_i = L_i = (0, i) for 0 ≤ i < ℓ, e = 1 and c = 1. For x = (ℓ^t·y, x_2) the equation asks
  Σ_i i·v_i ≡ r⁻¹·x_2 mod ℓ^t, solved by v_1 ≡ r⁻¹·x_2 and the other digits 0; as x_2 varies every
  residue mod ℓ^t occurs, which digits bounded by a constant N independent of t cannot produce once
  ℓ^t > ℓ²·N.
- In (b) the case t = 0 holds trivially: ℤ/1 = 0 and every digit is 0.
- At ℓ = char k every sheet has the lattice, with m = 0 and c = 1: there is no root datum of order
  ℓ^t for t ≥ 1 on Spec k, ℓ^t not being invertible, and the case t = 0 is trivial. The clause is
  empty there, which is why (d) asks for it only at ℓ ≠ p.

### Examples

- For q = 3 (p = 3, e = 1) the endpoint model is the Fermat quartic T⁴ = x⁴ − y⁴ + w⁴ in
  characteristic 3, a K3 surface; the corner values are the four roots of T⁴ = 1 at c_Y and of
  T⁴ = −1 at c_W in an algebraic closure of 𝔽_3, and 4.2(c) says that H²(X, ℚ_ℓ(1)) is spanned by
  line bundles, so that its Picard number is b₂ = 22.
- For p = 2 and e = 1 the endpoint model of degree 3 is the cubic surface T³ = x³ + y³ + w³ (signs
  vanish in characteristic 2); over a field containing 𝔽₄ its corner values are the three cube roots
  of 1 on both sides, whereas over 𝔽₂ the only cube root of 1 is 1.

### Dependencies

4.1 needs 1.1, 1.2 and SchemeAndStackFoundations §0.9a. 4.2 needs 1.2, 4.1,
TwistedBundlesAndHermitianPencils §§1.1–1.3 and 3.1, RankGapsOnThickCrosses §1.1,
EtaleCohomologyFoundations §§F.0.4, F.3 and F.10.2 (and EtaleCohomologyFoundations §0.9 for the
Check on ℙ²_k), LefschetzPencilsAndVanishingCycles §2.5, SchemeAndStackFoundations §2.22 and
PurityForFlatCohomology §§7.9 and 8.10. 4.3 needs 1.2,
4.1 and 4.2, TwistedBundlesAndHermitianPencils §§1.1 and 4.3, SchemeAndStackFoundations §3.3,
AlgebraicModuliForArithmeticGeometryPartII §§1.7 and 2.12, and EtaleCohomologyFoundations §F.3.

## Downstream consumers

- TwistedBundlesAndHermitianPencilsPartIII is planned to assemble the geometric deformation
  statement from 2.2(d) (a sheet U birational to a given surface), 2.3 (its projected spectral
  sheet A), 4.3(e) (the endpoint sheet) and 3.2(d) (a family over ℙ¹_k containing both), with U
  attached to the family through ν and taken as a panel (3.1(e)(i)–(ii)), and to carry the lattice
  of 4.3(b) into its deformation data. It is also planned to use Conventions (i) and (ii), 1.1
  (spectral covers, through AlgebraicVectorBundles §4.3), 1.2(a) over a base
  and 3.1(b)–(e). That statement is one of the three inputs behind the formal counterpart of the
  manuscript's Theorem 3.11 (OAI26TCD p. 21), on which the planned §7 of
  DivisorClassesOnSurfacesOverFiniteFields is to rest; nothing here asserts it.
- Any roadmap needing the generic projection of a surface to ℙ² (2.2), the adjustment of a
  self-intersection by point blow-ups (2.1), or the Kummer and Brauer consequences of a
  Frobenius-twisted generic point that factors through a scheme with vanishing H² (4.2(a)) can cite
  those sections; spectral covers of monic polynomials over a general base are
  AlgebraicVectorBundles §4.3.

## Scope and ownership

This roadmap owns covers of ℙ²_S of degree d, books and their algebra (1.1(b), (d)(iii)), sheets
and spectral sheets (1.2), the positioning of a surface (2.1–2.2), the projected sheet (2.3),
gauges, families of sheets and their panels (3.1), the pencil (3.2), the endpoint surface and its
parametrisation (4.1), the Chern-class statement 4.2(a) with its endpoint case, the digit lemma,
the lattice and the endpoint specification (4.3).

The general statements on which its routes rest and which belong to its suppliers are stated
there and owned there, in the suppliers' generality, and summarised below under Exact supplier
contracts: AlgebraicVectorBundles §4.3 (spectral covers, characteristic polynomials and the local
isomorphism criterion), SchemeAndStackFoundations §4.26 (the embedding of a blow-up by generators
of its centre), SchemeAndStackFoundations §4.27 (connectedness of zero schemes of regular sections
of ample line bundles) and AlgebraicModuliForArithmeticGeometry §1.10 (powers and composites of
relatively very ample line bundles).

What it leaves to other roadmaps, by section:

- Kummer sequences, their ℓ-adic limits, root data, relative classes of pairs and the injectivity of
  H²(−, 𝔾_m) at the generic point: TwistedBundlesAndHermitianPencils §§1.1–1.3, 3.1 and 4.3 and its
  Convention (iii).
- Flags, split flags and panels: RankGapsOnThickCrosses §§1.1 and 1.2, with the presentation by
  germs of its §1.5 used only for comparison.
- Finiteness of a proper morphism along which an ample line bundle pulls back to an ample one is
  already in the library (Tau Ceti `AlgebraicGeometry.Scheme.Hom.isFinite_of_isAmple_pullback`), and
  is cited, not added to StableReduction §2.5; so are the smoothness of the blow-up of a surface at
  a rational point and its exceptional curve (Tau Ceti
  `AlgebraicGeometry.Scheme.Hom.smoothOfRelativeDimension_blowupToBase_comp_of_closedPoint`,
  `AlgebraicGeometry.Scheme.IdealSheafData.exists_blowupExceptionalIsoProjectiveLine_of_closedPoint`)
  and flatness of quasi-finite maps from normal surfaces to ℙ² (Tau Ceti
  `AlgebraicGeometry.Scheme.Hom.flat_of_locallyQuasiFinite_to_projectivePlane`).
- Also already in the library, and used by `Suggested.lean` rather than defined again: the
  intersection pairing of line-bundle classes on a scheme over a field (Tau Ceti
  `TauCeti.AlgebraicGeometry.Chow.classIntersectionNumber`), the zero scheme of a section of an
  invertible sheaf (Tau Ceti `TauCeti.AlgebraicGeometry.InvertibleSheaf.zeroIdealSheaf`), the
  pullback of sections (Tau Ceti `AlgebraicGeometry.Scheme.Hom.pullbackSections`), projective space
  over a field with its twisting sheaf (Mathlib `AlgebraicGeometry.Proj`, Tau Ceti
  `AlgebraicGeometry.Proj.twistingSheaf`), projective hypersurfaces (Tau Ceti
  `HomogeneousIdeal.quotientGrading`), the multiplicative group on the small étale site (Tau Ceti
  `AlgebraicGeometry.Scheme.GmEtale`) and the cohomology of abelian sheaves on a site (Mathlib
  `CategoryTheory.Sheaf.H`).
- The intersection pairing on surfaces, Bertini's theorem, the hypersurface smoothness criterion,
  relative Proj, modifications and degrees on curves: SchemeAndStackFoundations §§5.9, 4.13, 0.9a,
  0.3, 4.11 and 3.3. Blow-ups are projective: StableReduction §4.1. Relative ampleness:
  StableReduction §2.5. Relative very ampleness: AlgebraicModuliForArithmeticGeometry §1.4.
- The projection formula: CyclotomicClassGroupsAndStickelberger §4.3; the numbers of a point
  blow-up: NeronModelsAndSemistableAbelianVarietiesPartII §4.0; miracle flatness and constancy of
  rank: ModularCurves §0.9.
- Nakai–Moishezon and torsion of numerically trivial line bundles over algebraic extensions of
  finite fields: AlgebraicModuliForArithmeticGeometryPartII §§1.7 and 2.12.
- Topological invariance, finiteness and Frobenius on étale cohomology:
  EtaleCohomologyFoundations §§F.0.4, F.3 and F.10.2; homotopy invariance:
  LefschetzPencilsAndVanishingCycles §2.5; the Brauer group: SchemeAndStackFoundations §2.22 and
  PurityForFlatCohomology §§7.9 and 8.10, through TwistedBundlesAndHermitianPencils §3.1.
- Comparisons only: spectral curves over a curve (EndoscopicTransferAndUnitaryTraceComparison
  §3.8), the unirational K3 surfaces and the Fermat quartic (K3Surfaces §0.2 and its Layer 0
  Examples), unirational Fermat surfaces (EllipticSurfacesAndUniruledness §1.5).
- The transport of relative classes, dilatations and the geometric deformation statement belong to
  TwistedBundlesAndHermitianPencilsPartIII; this roadmap states none of them.

**Relation to the manuscript.** The manuscript's §8 (OAI26TCD pp. 40–45) reaches the same goal by
another route; against 2.1–4.3:

- (i) the manuscript projects a high embedding of the surface finitely and birationally to ℙ³ and
  multiplies its equation by general linear forms to reach the degree; here the degree p^e + 1 is
  reached exactly by at most four point blow-ups and a finite flat projection to ℙ² (2.1–2.2), and
  the surface is then replaced by its projected spectral sheet, isomorphic to it near the corner
  fibres (2.3);
- (ii) the manuscript joins the two surfaces by a linear pencil in ℙ³ with a reducible fibre; here
  two monic polynomials in u over ℙ² are joined by a family over ℙ¹_k whose corner roots move
  linearly and whose fibres at the two ends are the projected sheet and the endpoint sheet (3.2);
- (iii) the manuscript's right end is a Hermitian surface in the sense of its Definition 8.1, given
  in affine coordinates by z^a − z = x^a·y − x·y^a (p. 40); here it is the diagonal
  T^(q+1) = x^(q+1) − y^(q+1) + (−w)^(q+1) (4.1);
- (iv) the manuscript proves the vanishing of the n-torsion of the Brauer group of that surface
  (display (8.1), p. 40) by a purely inseparable parametrisation of a chart, Brauer injectivity and
  purity on ℙ²; here every point of the chart y + w = 1 factors after Frobenius through 𝔸², and the
  route uses H²(𝔸², ℤ/n) = 0 and Brauer injectivity, without purity (4.2);
- (v) at the right end the manuscript needs only that transported classes come from divisors
  modulo n, uses this at the end of the proof of its Lemma 10.3 (pp. 49–50), where the line
  bundle is corrected to degree zero on both branches, and remarks that spanning by divisor
  classes would suffice (Remark 10.4, p. 50); here the lattice of 4.3(b) asks for digits, line
  bundles trivial along D, a fixed multiplier and every r prime to n;
- (vi) its Definition 8.2, Proposition 8.3 (p. 41) and Lemmas 8.4 (p. 42) and 8.5 (p. 44) (full
  levels, the semistable threefold with its tower, pencils with nodal members, weights) have no
  counterpart in this part; the transport of TwistedBundlesAndHermitianPencilsPartIII takes their
  place.

## Exact supplier contracts

### From Mathlib

- Schemes and morphisms: `AlgebraicGeometry.IsFinite`, `AlgebraicGeometry.Flat`,
  `AlgebraicGeometry.IsProper`, `AlgebraicGeometry.Smooth`,
  `AlgebraicGeometry.SmoothOfRelativeDimension`, `AlgebraicGeometry.Etale`,
  `AlgebraicGeometry.IsImmersion`, `AlgebraicGeometry.IsIntegral`; the restriction `f ∣_ V` of a
  morphism over an open subset, `AlgebraicGeometry.morphismRestrict`; the rank of a finite flat
  morphism, `AlgebraicGeometry.Scheme.Hom.finrank`, with
  `AlgebraicGeometry.Scheme.Hom.finrank_pullback_snd`,
  `AlgebraicGeometry.Scheme.Hom.one_le_finrank_iff_surjective` and
  `AlgebraicGeometry.Scheme.Hom.isLocallyConstant_finrank` (which assumes local finite
  presentation); closed subschemes of ideal sheaves, `AlgebraicGeometry.Scheme.IdealSheafData.subscheme`;
  `AlgebraicGeometry.Scheme.ΓSpecIso` (the global sections of Spec R are R).
- Projective schemes: `AlgebraicGeometry.Proj` of a graded ring, its basic opens
  `AlgebraicGeometry.Proj.basicOpen`; the grading of a polynomial ring by total degree,
  `MvPolynomial.homogeneousSubmodule` and `MvPolynomial.gradedAlgebra`; homogeneous ideals,
  `HomogeneousIdeal`, and `Ideal.homogeneous_span` (an ideal generated by homogeneous elements is
  homogeneous).
- Finite flat modules: `Module.FinitePresentation.of_finite_of_flat_of_rankAtStalk_constant` (a
  finite flat module with constant rank at the maximal ideals is finitely presented) and
  `Module.rankAtStalk_eq` (the rank at a prime is the fibre dimension).
- Schematically dominant morphisms: `AlgebraicGeometry.IsSchemeTheoreticallyDominant`,
  `AlgebraicGeometry.IsSchemeTheoreticallyDominant.of_isPullback` (flat base change, for a
  quasi-compact morphism) and `AlgebraicGeometry.IsSchemeTheoreticallyDominant.isReduced`.
- Étale cohomology: the small étale site `AlgebraicGeometry.Scheme.smallEtaleTopology` and the
  cohomology `CategoryTheory.Sheaf.H` of an abelian sheaf on a site (the Ext groups from the
  constant sheaf ℤ), used for H²(X, 𝔾_m) in 4.2(d).
- Algebra: `Matrix.aeval_self_charpoly` (Cayley–Hamilton), `Matrix.det_vandermonde`,
  `AdjoinRoot.powerBasis'` (the power basis of R[T]/(P) for monic P), `Nat.sum_four_squares`,
  `IsAlgClosed`, `iterateFrobenius` (the e-th power of the absolute Frobenius of a ring of
  characteristic p).

### From Tau Ceti

- Line bundles and vector bundles: `TauCeti.AlgebraicGeometry.InvertibleSheaf`, with its pullback
  functor `TauCeti.AlgebraicGeometry.InvertibleSheaf.pullback` and the zero scheme of a section,
  `TauCeti.AlgebraicGeometry.InvertibleSheaf.zeroIdealSheaf` (the image of evaluation at the
  section on the dual bundle); line-bundle classes `TauCeti.AlgebraicGeometry.LineBundleClass`,
  with `TauCeti.AlgebraicGeometry.LineBundleClass.mk`, `TauCeti.AlgebraicGeometry.LineBundleClass.pullback`
  and `TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple`; the pullback of sections along a morphism,
  `AlgebraicGeometry.Scheme.Hom.pullbackSections` (the unit of the pullback–pushforward
  adjunction); `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf`,
  `TauCeti.AlgebraicGeometry.totalSpace` (the total space Spec Sym E^∨) and
  `TauCeti.AlgebraicGeometry.totalSpaceHomIso` (its morphisms from T over X are the sections of the
  pulled-back bundle).
- The intersection pairing on surfaces: `TauCeti.AlgebraicGeometry.Chow.classIntersectionNumber`
  (L·M = χ(𝒪) − χ(L⁻¹) − χ(M⁻¹) + χ(L⁻¹ ⊗ M⁻¹), with χ truncated to degrees below 3; on a scheme
  proper over k of dimension at most two it is the coefficient of n₁n₂ in χ(L^(n₁) ⊗ M^(n₂)), the
  pairing of SchemeAndStackFoundations §5.9).
- Projective geometry: `TauCeti.AlgebraicGeometry.ProjectiveBundles.projectiveBundle`,
  `TauCeti.AlgebraicGeometry.IsProjective`; the twisting sheaves of a projective scheme,
  `AlgebraicGeometry.Proj.twistingSheaf`, the section of 𝒪(j) defined by a form of degree j,
  `AlgebraicGeometry.Proj.toTwistingSheaf`, the invertibility of 𝒪(n) when basic opens of elements
  of degree one cover, `AlgebraicGeometry.Proj.isInvertible_twistingSheaf_of_iSup_eq_top`, with
  `AlgebraicGeometry.Proj.iSup_basicOpen_X_eq_top` for the coordinates of projective space; the
  structure morphism `AlgebraicGeometry.Proj.toSpecCoeff` of the Proj of a graded R-algebra; the
  grading of a quotient by a homogeneous ideal, `HomogeneousIdeal.quotientGrading`;
  `AlgebraicGeometry.Scheme.Hom.isFinite_of_isAmple_pullback` (a proper morphism along which some
  line bundle class pulls back to an ample one is finite);
  `AlgebraicGeometry.Scheme.Hom.flat_of_locallyQuasiFinite_to_projectivePlane` (a locally
  quasi-finite morphism locally of finite type from a normal integral scheme of dimension at least
  2 to the projective plane of a 3-dimensional vector space is flat).
- Blow-ups: `AlgebraicGeometry.Scheme.IdealSheafData.isProjective_blowupToBase` (for an ideal of
  finite type),
  `AlgebraicGeometry.Scheme.Hom.smoothOfRelativeDimension_blowupToBase_comp_of_closedPoint` (the
  blow-up of a smooth surface over a field at a closed point with étale residue field is smooth of
  relative dimension 2) and
  `AlgebraicGeometry.Scheme.IdealSheafData.exists_blowupExceptionalIsoProjectiveLine_of_closedPoint`
  (at a closed point with regular local ring of dimension 2, the exceptional fibre is ℙ¹ over the
  residue field, the ideal of the exceptional divisor restricting to 𝒪(1)).
- Étale sheaves: `AlgebraicGeometry.Scheme.GmEtale` (the multiplicative group U ↦ Γ(U, 𝒪_U)^× on
  the small étale site, written additively), used for H²(X, 𝔾_m) in 4.2(d).

### From TauCetiRoadmap.TwistedBundlesAndHermitianPencils

- Convention (iii) (root data ζ, ζ_* and exp_ζ), §1.1 (the Kummer sequence at finite level and c₁),
  §§1.2–1.3 (the ℓ-adic limit and the kernel of κ), §3.1 (injectivity of H²(−, 𝔾_m) at the generic
  point, with its case of smooth irreducible schemes over an algebraically closed field) and §4.3
  (pairs, H^i(X, Z; A) and π).

### From TauCetiRoadmap.RankGapsOnThickCrosses

- Convention (ii) (line bundles as invertible sheaves), §1.1 (flags, U_z, D_m), §1.2 (flags over a
  base in degree d, split flags, panels); §1.5 (families of germs) for comparison only.

### From TauCetiRoadmap.AlgebraicVectorBundles

- §4.1 (the weight grading and linear schemes; V(L) is the linear scheme of L^∨) and §4.2 (relative
  Spec as a right adjoint).
- §4.3 (spectral covers, characteristic polynomials and a local isomorphism criterion). Used in
  1.1 and,
  through it, in 2.3 and 3.2. For a scheme S, an invertible sheaf L with total space V(L) and
  tautological section t, and P = T^d + Σ_(i<d) a_i T^i with a_i ∈ Γ(S, L^(d−i)): (a) the zero
  scheme X_P of P(t) in V(L) represents T ↦ {(q, v) : P(v) = 0}, commutes with base change and is
  finite locally free of rank d, locally Spec R[T]/(P); (b) for p : X → S finite locally free of
  rank d and u ∈ Γ(X, p^*L), the characteristic polynomial P_u of multiplication by u has this
  form, P_u(u) = 0, and (p, u) gives an S-morphism X → X_(P_u); (c) for q : Y → S and q∘ν : X → S
  finite locally free of the same rank d and u ∈ Γ(Y, q^*L), ν is an isomorphism over a
  neighbourhood of every s ∈ S over which X has d points with values in a field K ⊇ κ(s) at which
  the values of ν^*u are pairwise distinct.

### From TauCetiRoadmap.SchemeAndStackFoundations

- §0.3 (relative Proj and the closed immersion defined by generators of degree one), §0.9a (the
  smoothness certificate of a projective hypersurface, N·X_i^m = a_i·F + Σ_j b_ij·∂F/∂X_j, the
  case c = 1 of the certificate for complete intersections, with geometric integrality when the
  codimension is less than n), §2.22 (the Brauer group inside H²(−, 𝔾_m)),
  §3.3 (degrees of line bundles on projective curves), §4.11 (modifications and strict transforms),
  §4.13 (regular schemes, Serre's criterion and Bertini's smoothness theorem over an infinite
  field), §5.9 (the intersection pairing on a smooth projective surface, symmetric and bilinear,
  written with Euler characteristics), §5.11 (comparison only).
- §4.26 (the embedding of a blow-up by generators of its centre). Used in 2.1. For a
  quasi-coherent ideal I of finite type on a scheme X, an invertible sheaf H and sections
  t_0, …, t_n of H generating I·H, the blow-up b : X′ → X of I is a closed subscheme of ℙ^n_X over X
  on which 𝒪(1) restricts to b^*H ⊗ 𝒪(−E); if moreover X is smooth over a field k of relative
  dimension m ≥ 1 at a k-rational point whose ideal is I, then X′ is smooth over k of relative
  dimension m along E and E ≅ ℙ^(m−1)_k with 𝒪(−E)|_E ≅ 𝒪(1).
- §4.27 (connectedness of zero schemes of regular sections of ample line bundles). Used in 2.2(f)
  and, through it, in 2.2(c)–(d). (a) On a connected proper k-scheme of
  depth at least 2 at every closed point, the zero scheme of a section of an ample invertible sheaf
  that is a nonzerodivisor in every local ring is connected (StacksVarieties Lemma 0FD9); (b) for X
  projective, geometrically normal and geometrically connected over k of dimension at least 2, it
  is geometrically connected.

### From TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry

- §1.4 (relative very ampleness: L ≅ i^*𝒪(1) for an immersion i over Y into the projective bundle
  of a quasi-coherent module; high powers of a relatively ample line bundle are relatively very
  ample, with closed embeddings for proper morphisms).
- §1.10 (powers and composites of relatively very ample line bundles). Used in 2.1. For
  f : X → Y, g : Y → Z,
  finite sets I and J, a : X → ℙ^I and b : Y → ℙ^J with (f, a) and (g, b) immersions, L = a^*𝒪(1),
  N = b^*𝒪(1) and n ≥ 1: L^n is very ample relative to f through the n-th Veronese embedding, and
  L ⊗ f^*N is very ample relative to g∘f through the Segre embedding of ℙ^I × ℙ^J, each by an
  immersion into a trivial projective bundle of finite rank.

### From TauCetiRoadmap.StableReduction

- §2.5 (line bundles, projective morphisms and relative ampleness) and §4.1 (the blow-up of a
  quasi-coherent ideal of finite type is projective, with 𝒪(1) the ideal of the exceptional
  divisor, and an isomorphism off the centre).

### From TauCetiRoadmap.ModularCurves

- §0.9 (a morphism quasi-finite at a point, with Cohen–Macaulay source, regular target and local
  rings of equal dimension there, is flat at the point; the rank of a finite locally free morphism
  is locally constant, hence constant over a connected target).

### From TauCetiRoadmap.CyclotomicClassGroupsAndStickelberger

- §4.3 (the numerical intersection of line bundles along a closed subscheme, which on a smooth
  projective surface is the pairing of SchemeAndStackFoundations §5.9; the projection formula: for
  f : X → Y proper over a field with X integral of dimension 2, f^*L·f^*M is the degree of X over
  f(X) times the intersection along f(X), and 0 if dim f(X) < 2).

### From TauCetiRoadmap.NeronModelsAndSemistableAbelianVarietiesPartII

- §4.0 (the blow-up of a smooth projective integral surface at a point over an algebraically closed
  field: E·E = −1, π^*D·E = 0, and pullback keeps intersection numbers).

### From TauCetiRoadmap.AlgebraicModuliForArithmeticGeometryPartII

- §1.7(i) (Nakai–Moishezon: an ample line bundle has positive degree on every integral curve) and
  §2.12(b) (a numerically trivial line bundle on a proper scheme over an algebraic extension of a
  finite field has finite order).

### From TauCetiRoadmap.EtaleCohomologyFoundations

- §F.0.4 (a universal homeomorphism induces isomorphisms on étale cohomology), §F.3 (finiteness of
  étale cohomology of proper schemes over an algebraically closed field, coefficients prime to the
  characteristic), §F.10.2 (the absolute Frobenius acts as the identity on étale cohomology), and
  §0.9 for the Check of 4.2.

### From TauCetiRoadmap.LefschetzPencilsAndVanishingCycles

- §2.5 (homotopy invariance: H^i(𝔸^m_k, F) = 0 for i > 0, k algebraically closed and F constant
  with torsion prime to the characteristic).

### From TauCetiRoadmap.PurityForFlatCohomology

- §§7.9 and 8.10, the homes of the results TwistedBundlesAndHermitianPencils §3.1 applies.

## References

- OAI26TCD: OpenAI, *The Tate conjecture for divisors in positive characteristic*, preprint,
  December 19, 2026 edition, OpenAI Math Release, repository openai/math at commit 25d68c0, folder
  preprints/The-Tate-conjecture-for-divisors-in-positive-characteristic-December-19-2026 (PDF
  paper.pdf). Not peer reviewed. Cited for comparison: §8 (pp. 40–45), Definition 8.1 and display
  (8.1) (p. 40), Definition 8.2 and Proposition 8.3 (p. 41), Lemma 8.4 (p. 42), Lemma 8.5 (p. 44),
  Lemma 10.3 (p. 49), Remark 10.4 (p. 50), Theorem 3.11 (p. 21).
- OAI26lib: OpenAI, formal library accompanying the OpenAI Math Release preprints, repository
  openai/math at commit 25d68c0, folder lean/OAI (Lean 4 with Mathlib); machine-written, not
  refereed, consulted as text. Cited by file and declaration in the Locator lines.
- StacksVarieties: The Stacks project authors, *The Stacks project*, Chapter Varieties, Lemmas 0FD8
  and 0FD9 (Section 0FVD).
- StacksMorphisms: The Stacks project authors, *The Stacks project*, Chapter Morphisms of Schemes,
  Definition 39.1 (tag 01VM, p. 86), Lemma 38.7 (tag 0892, p. 85), Lemma 44.7 (tag 01WE, p. 103).
