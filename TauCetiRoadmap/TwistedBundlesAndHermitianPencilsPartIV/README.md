# Roadmap: twisted bundles and hermitian pencils, part IV: carried classes, codes of sheaves at marked points and the compression of jets

**Summary.** This roadmap serves the Tate conjecture for divisors on smooth projective schemes of
dimension at most two over a finite field, the statement that classes of line bundles span the
Frobenius-fixed part of H²(X_F̄, ℚ_ℓ(1)), which TwistedBundlesAndHermitianPencils deduces from its
exclusion statement, and through it the finiteness of Tate–Shafarevich groups and the rank and
leading-coefficient formula for abelian varieties over global function fields, which
DivisorClassesOnSurfacesOverFiniteFields deduces from that conjecture for surfaces. It is the fourth
part of the TwistedBundlesAndHermitianPencils series; the planned Part V stands between it and that
goal, proving the exclusion statement from the geometric deformation statement of
TwistedBundlesAndHermitianPencilsPartIII and the compression statement derived here, and proving
the three endpoint statements from which, with the extraction statement, this roadmap derives it.

The objects are the cochain gerbes g ∈ Gerb(X) of RankGapsOnThickCrosses and the classes they carry
along a root of unity; modules on the thickenings D_m = {x^m = 0} of the marked curve of a panel and
on the jets of a path, with their codes at the 2d marked points; and twisted bundles on dilated
families, pushed forward by Frobenius. The headline theorems:

- **Carried classes.** For a root datum ζ of order n on a scheme X, every x ∈ H²(X, ℤ/n) is carried by
  some g ∈ Gerb(X), every g with g^n = 1 carries exactly one class, g is a curvature exactly when the
  Brauer image of x vanishes, and g is the curvature of an n-th root of the twisted line of a line
  bundle L exactly when x = c₁^ζ(L), the Kummer class of L read through ζ; likewise for pairs (X, Z),
  the carriers being trivial over Z.
- **Codes of good modules.** Let U be a panel of degree d over a field k, q a setup, c ∈ ℤ and r ∈ ℕ,
  and suppose the extraction statement on codes holds over k (only its first clause, goodness from
  layers, is used). If a module M on D_m has every stalk
  flat over k[X]/(X^m), X acting as x, and its restriction M|_D is finitely presented, with χ(M|_D) ≤
  c·r·d, with M|_D ⊗ H^n acyclic for every integer n ≥ c, and with stalks free of rank r at the 2d
  marked points, and if max(c, 0)·d + |χ(O_D)| + 1 ≤ q.c, then the code of M at the marked points is
  good of rank r.
- **Common rank.** If X has an ample invertible sheaf and g_1, …, g_m ∈ Gerb(X) are torsion, some
  r ≥ 1 admits, for every i, a twisted bundle of rank r and charge g_i.
- **Compression.** Let k be algebraically closed of characteristic p > 0, U a panel over k and D
  deformation data for U, and suppose four named statements hold over k (availability of jet
  templates, goodness of Frobenius pushforwards, vanishing on dilated families, and the extraction
  statement on codes). Then some A ∈ ℕ has this property: for every n prime to p at which D is
  sufficient, every root datum z of order n on Spec k and every curve-zero α ∈ H²(U.X, D_U; ℤ/n),
  some g carrying c_D·α along z and twisted bundles G_0, …, G_(n−1) of one rank, G_i of charge g^i,
  form a family compressed of degree A, their Frobenius pushes being read as modules on the
  thickened curve; when U.X is smooth over k, the family is compressed of degree A in the sense of
  RankGapsOnThickCrossesPartII.

RankGapsOnThickCrosses supplies panels and the cochain model; RankGapsOnThickCrossesPartII the frames,
hits and compressed families that the output reads off; RankTestsAndBlockApproximationPartII codes,
goodness and the extraction statement, a hypothesis here; TwistedBundlesAndHermitianPencilsPartIII
paths, dilated families, travels and deformation data; PurityForFlatCohomology, with the twisted
modules of HeightsRationalPointsAndObstructions, the common rank.

## How to read the build

Layer 0 below defines carried classes and pair classes, relates cochain gerbes to banded gerbes and
to gerbes neutralised along a closed subscheme, and proves the generic-line vanishing. Layer 1
defines flat, fit and good modules, jet templates and their sampling, and states the three named
endpoint statements. Layer 2 builds codes of sheaves at marked points and proves, given the
extraction statement, that the code of a good module is good, on thick curves and on jets. Layer 3
constructs packets of carriers on dilated families, interpolates codes along the base curve and
synthesises one repertoire for all carriers. Layer 4 reads frames and letters off extracted tuples,
compares hits read through modules with hits on smooth panels, and proves the compression statement
from the four named statements.

## Conventions

**(i) Schemes, modules and counts.** Schemes are arbitrary; no universe restriction is part of any
statement, as in RankGapsOnThickCrosses Conventions (i). The formal library states its forms for
schemes in universe 0; they are special cases. k is a field and p its characteristic where that is
a prime. A *module* on a scheme X is a quasi-coherent O_X-module (Mathlib
`AlgebraicGeometry.Scheme.Modules` with its quasi-coherence predicate); M_y is its stalk at y, M|_Z
the pullback to Z, and for a closed immersion i : Z → X the module i_*i^*M is also written M|_Z
where a module on X is meant. Cohomology is Tau Ceti's
`TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`; M is *acyclic* if H^i(M) = 0 for i > 0; for
X proper over k, h^i and χ are those of RankGapsOnThickCrosses Conventions (i). A *vector bundle* is
a finite locally free module, of rank r if of constant rank r. Line bundles are invertible sheaves
(Tau Ceti `TauCeti.AlgebraicGeometry.InvertibleSheaf`). A line bundle *trivial along* a closed
subscheme D is one with a specified isomorphism L|_D ≅ O_D, as in TwistedBundlesAndHermitianPencilsPartII
Conventions (i). "For all large e" means for all e beyond some e₀. [n] = {0, …, n − 1}.

**(ii) Panels, thickenings and jets.** Flags, flags over a base, split flags, panels of degree d,
their curves D_m = {x^m = 0}, D = D_1, corners K_(b,m,n) = {a_b^n = 0} ⊆ D_m and the 2d marked
points p_σ, σ ∈ Mark_d = {Y, W} × [d], are those of RankGapsOnThickCrosses §§1.1–1.2. On a panel
H_x = H, H_m = H|_(D_m), and the axes are a_Y = y and a_W = w; the axis t_σ of a site σ = (b, i) is
a_b. The sites Y_i and W_i of RankTestsAndBlockApproximationPartII §3.1 are the marks (Y, i) and
(W, i). Near the marked points, sections of powers of H are read as functions through the
generator z = y + w, as in the coordinates of RankGapsOnThickCrossesPartII (Conventions): every
marked point lies in the open set U_z, and there x, y, w and a_b are written for x/z, y/z, w/z and
a_b/z. Paths of a panel, their jets X_j, dilated families, their evaluations and travels are those
of TwistedBundlesAndHermitianPencilsPartIII §§20.1–20.4, and deformation data and sufficiency those of
TwistedBundlesAndHermitianPencilsPartIII §§24.1–24.2, whose line bundles L_1, …, L_β are written with β
here (m is the setup's). For a path R of a panel and j ≥ 1, m ≥ 0, the *(j, m)-curve* C_(j,m) is
the closed subscheme {x^m = 0} of the jet X_j with the pulled-back flag; its closed fibre is the
D_m of the panel, and the images of the marked points of D_m are its *marked points*. For a
dilated family L, L.X is its total space, π : L.X → C its map to the base curve, D_m ⊆ L.X the
thickenings of its flag, and deg the degree of line bundles on C (SchemeAndStackFoundations §3.3).

**(iii) Frobenius on thickenings.** For a scheme of characteristic p, F_q is the absolute
p^q-Frobenius (SchemeAndStackFoundations §0.29). For a section x of a line bundle and m ≥ 1, F_q maps
{x^(m p^q) = 0} into {x^m = 0} and the square formed with F_q is cartesian: the inverse image of the
zero scheme of x^m is the zero scheme of x^(m p^q), with no hypothesis on x (the section of
SchemeAndStackFoundations Layer 0 on Frobenius on line bundles, thickenings and fibres, clause (b)).
This gives Fr_(q,m) : D_(m p^q) → D_m on a panel and on the total space of a dilated family, and
Fr_(q,j,m) : C_(j p^q, m p^q) → C_(j,m) on a path, induced by the map X_(j p^q) → X_j of F_q, applied
to x and to the parameter of the path, and cartesian over it. These maps are affine homeomorphisms,
and F_q^*H ≅ H^(p^q) canonically, the pullback of a section s being s^(p^q) (the same section of
SchemeAndStackFoundations Layer 0, clause (a)).

**Checks.**

- On 𝔸¹ = Spec k[t] with x = t, F_1⁻¹({t = 0}) = {t^p = 0}, not {t = 0}: Fr_(1,1) is the map
  Spec k[t]/(t^p) → Spec k[t]/(t), and Fr_(q,m) lowers the order of the thickening by the factor
  p^q.
- Fr_(a,h) ∘ Fr_(e,h p^a) = Fr_(e+a,h): both are F_(e+a) restricted to D_(h p^(e+a)).

**(iv) Cochain gerbes and twisted bundles.** The cochain rings C⁰, C¹, C², twisted lines, their
curvature curv, the group Gerb(X), generic lines, twisted bundles of index I, their charge,
morphisms, sections, neutrality and the vector bundle V(A) of a neutral A are those of
RankGapsOnThickCrosses §§2.1–2.3; the twisted line of a line bundle M with frame e is
L_M = d₀(e)/d₁(e), whose vector bundle is M. A twisted bundle G on a scheme with a flag is *calm* if
G|_(D_m) is neutral for every m ≥ 1 (RankGapsOnThickCrosses §2.8, there on a board). The *module* of
a neutral twisted bundle A is V(A). Every module of a twisted bundle used below is that of a
neutral restriction: of a bundle whose restriction to a thickening D_m is neutral, for instance a
calm bundle (7.1, 9.1, 10.3, 10.4), or of a bundle on a jet whose restriction to a (j, m)-curve is
neutral (2.3); no module is attached to a twisted bundle that is not neutral. The formal library
attaches to every twisted bundle its sheaf of sections, which is V(A) when A is neutral; where it
states a definition or a statement for every bundle through that sheaf (sampling, 2.3, and the
output, 10.4), the form here quantifies over, or assumes, the bundles with neutral restriction,
which are the ones every use of it concerns. Root data of order n on a scheme, ζ_*, exp_ζ and the
Kummer class c₁, with c₁^ζ(L) = ζ_*⁻¹c₁(L), are those of TwistedBundlesAndHermitianPencils
Conventions (iii) and §1.1; pairs (X, Z), the relative groups H²(X, Z; ℤ/n) = H²(X, j_!j^*ℤ/n), the
map π to H²(X; ℤ/n) and maps of pairs are those of TwistedBundlesAndHermitianPencils §4.3, and
curve-zero classes those of TwistedBundlesAndHermitianPencils §4.4, read over the field of the
statement as in TwistedBundlesAndHermitianPencilsPartIII §24.2.

**(v) Codes and tuples.** Setups q = (c, h, l, N, b) with P = b², m = hP, B = lP and s = (h + 6)P,
corners, codes, their laws, size, layering and goodness, morphisms, extensions, iterated extensions
Iter, products, framing, agreement and extractors are those of RankTestsAndBlockApproximationPartII
§§2.1 and 3.1–3.5, which writes L for the setup's l. Tuples, repertoires and their size, nearness
and approximability App(C, e, t) over a repertoire C are those of RankTestsAndBlockApproximation
§§1.1–1.3; the formal library (HermitianEndpoint/Catalog.lean) names a repertoire otherwise. *The
extraction statement Extract(k)*, for a field k, says that for every setup q and codes over k: (i) a
code of size (q, r) layered for q is good of rank r; (ii) goodness passes to extensions whose
corners obey the laws, the ranks added; (iii) to finite products, the ranks added; (iv) to iterated
extensions of n copies, the rank multiplied by n; (v) an extractor for k and q exists. These are the
statements of RankTestsAndBlockApproximationPartII §§4.1, 4.2, 4.3, 4.4 and 6.4 read over k; that
roadmap proves (i)–(iv) over every field and (v) over every field with at least 2d elements. The
formal library bundles them as one class; here Extract(k) is a hypothesis of the statements that use
it (Conventions (vi)), as in the formal library.

**(vi) The named statements.** Four statements are interfaces: availability (2.4), good pushes
(3.1), vanishing on dilated families (3.2) and the extraction statement (Conventions (v)). Each is
stated exactly; no statement of this roadmap asserts one, and the statements that use them take them
as hypotheses: the first three in 6.2 (second clause), 6.3, 7.1, 8.4, 9.1, 9.4, 9.5, 12.1 and 12.2,
the extraction statement in 5.3, 6.2, 6.3, 8.3(ii), 9.1, 9.4, 9.5, 12.1 and 12.2.
TwistedBundlesAndHermitianPencils, Part V, a planned continuation of this series, is to prove the
first three; the extraction statement is the subject of RankTestsAndBlockApproximationPartII. Every
other classical input is a cited theorem.

**(vii) Section ids.** Sections are numbered k.n; a citation §k(x), x the j-th letter of the
alphabet, means §k.j, as in TwistedBundlesAndHermitianPencils, so that §2(d) is 2.4 and §12(a) is
12.1. Layer k holds the sections of several such numbers: Layer 1 holds 1.1–3.2, Layer 2 holds
4.1–6.3, Layer 3 holds 7.1–9.5 and Layer 4 holds 10.1–12.2. Layer 0 holds the classes carried by
cochain gerbes: 0.1–0.4 carry the statements that the texts of the series cite as "Part I §6(a)–(d)",
0.5 is the bridge to 𝔾_m-banded gerbes, 0.6 the comparison with gerbes neutralised
along a closed subscheme. Where a statement is proved beyond the generality of the formal library's
form, both are sections and the formal library's form follows from the general one: 0.4 from 0.7,
7.2 from 7.5.

**(viii) Sources and statuses.** OAI26lib is cited by file, relative to the folder
lean/OAI/AlgebraicGeometry/FunctionFieldBSD of its repository (JetCompression, HermitianEndpoint,
GabberTheorem, Gerbes, SurfaceFlags, CoherentSheaves and Assembly), and by declaration where one is
named; library identifiers appear only in Locator lines. OAI26TCD is cited by printed number and page,
in the Locator of 0.6 and in Scope and ownership. Status words: "definition"; "T1", the route written
is complete from Mathlib, Tau Ceti, the cited sections, the sections this roadmap adds to its
suppliers and earlier sections; "T2", the statement is exact and the route names the steps in order,
with the formal library's files carrying the detail; "applied", a cited theorem applied with the case
written out; "named statement", an interface of (vi); and "proved in the collection's Lean
development", the formal library has a declaration with a closed proof at the locator, nothing being
built here.

**(ix) Formal statements.** Panels, the Godement cochain rings and Gerb(X), twisted bundles, codes of
sheaves, paths and dilated families are in neither pinned library, so no headline statement (0.1–0.3,
5.3, 7.5, 12.1, 12.2) is statable at the pins. The acceptance test states no theorem: its module
docstring records, for each headline statement, the carriers that the pinned libraries lack. The
parameter statement 11.1, arithmetic of natural numbers, is no headline: it is a target of Layer 4
and is not stated in the acceptance test.

## Layer 0: classes carried by cochain gerbes

A cochain gerbe g ∈ Gerb(X) of order dividing n is, through a root datum, a 2-cocycle of the
Godement complex of ℤ/n; this layer names the class it carries, absolute and relative to a closed
subscheme, reads Brauer images and Chern classes through it, and compares it with banded gerbes.

### 0.1 Carried classes

Let X be a scheme and ζ a root datum of order n on X (n is then invertible on X). The map
a ↦ ζ(a) sends cochains of the Godement complex of the constant sheaf ℤ/n on the small étale site
(the section of SchemeAndStackFoundations Layer 2 on Godement cochains on the small étale site, the
complex that computes H^•(X, ℤ/n)) to unit cochains of the Godement complex of 𝔾_m, whose units in
degrees 0, 1, 2 are the units of C⁰(X), the twisted lines and the units of C²(X)
(RankGapsOnThickCrosses §2.1). Define: g ∈ Gerb(X) *carries* x ∈ H²(X, ℤ/n) along ζ if some
2-cocycle c of the Godement complex of ℤ/n with class x has ζ(c) = g⁻¹. The sign is the one for
which Chern classes are carried by curvatures of n-th roots of twisted lines of line bundles (0.2),
in the conventions of RankGapsOnThickCrosses §§2.2 and 2.7.

Prove:

- every x ∈ H²(X, ℤ/n) is carried by some g ∈ Gerb(X);
- every g ∈ Gerb(X) with g^n = 1 carries some x, and g carries at most one x; if g carries x, then
  g^n = 1;
- 1 carries 0; if g carries x and g′ carries x′, then g·g′ carries x + x′, and g^a carries a·x for
  every a ∈ ℤ;
- for f : Y → X, f^*g carries f^*x along f^*ζ.

Route (T2). The map c ↦ ζ(c) is injective on cochains of every degree, as ζ is injective on stalks.
The Godement terms are products of stalks at geometric points with algebraically closed fields,
whose local rings are strictly henselian with n invertible, so the μ_n-valued units of C^i(X) are
exactly the ζ(c) (the Godement functor commutes with the kernel μ_n of the n-th power). A 2-cocycle
c gives a unit 2-cochain ζ(c)⁻¹ whose coboundary is 1, which lies in Gerb(X) by
RankGapsOnThickCrosses §2.2; an element of Gerb(X) killed by n is μ_n-valued, hence ζ(c)⁻¹ for a
unique cochain c, which is a cocycle by injectivity. Products, powers and pullbacks are those of
the cochain maps, which are strictly functorial (RankGapsOnThickCrosses §2.1).

**Checks.**

- For n = 1, ℤ/1 = 0 and every Godement cochain is 0, so g carries a class exactly when g = 1.
- On X = Spec K with K separably closed, H²(X, ℤ/n) = 0, so every g with g^n = 1 carries 0; for
  K = ℂ and n = 2 the element g = 1 and the element g = ζ(c)⁻¹ for a coboundary c both carry 0.
- The sign. On ℙ¹ over an algebraically closed field with n ≥ 3 invertible, let S be an n-th root of
  the twisted line L_(O(1)) and g = curv S. Its Godement class [g] ∈ H²(ℙ¹, μ_n) is −1 mod n
  (RankGapsOnThickCrosses §2.7, Checks), so g = ζ(c)⁻¹ for c of class ζ_*⁻¹ of +1 mod n, which is
  c₁^ζ(O(1)), of trace +1: g carries c₁^ζ(O(1)). With ζ(c) = g in place of ζ(c) = g⁻¹, g would carry
  −c₁^ζ(O(1)) ≠ c₁^ζ(O(1)), and the Chern-class clause of 0.2 would fail.

Locator: OAI26lib, Gerbes/AbsClass.lean (Gerb.HasClass, exists_hasClass, exists_class,
HasClass.unique, HasClass.killed, HasClass.one, HasClass.mul, HasClass.zpow, HasClass.pull), whose
docstring fixes the sign as above, and Gerbes/Carries.lean.
Status: definition and T2; proved in the collection's Lean development.

*Needs:* RankGapsOnThickCrosses §§2.1, 2.2 and 2.7; SchemeAndStackFoundations Layer 2 (its section
on Godement cochains on the small étale site); TwistedBundlesAndHermitianPencils Conventions (iii).

### 0.2 Brauer images, triviality and Chern classes

Let ζ be a root datum of order n on X and let g carry x along ζ. Prove:

- (a) exp_ζ(x) = 0 in H²(X, 𝔾_m) if and only if g = curv T for a twisted line T on X;
- (b) x = 0 if and only if g = curv T for a twisted line T with T^n = 1;
- (c) for a line bundle M, x = c₁^ζ(M) if and only if g = curv T for a twisted line T with T^n equal
  to the twisted line of M for some frame, equivalently with T^n isomorphic to it.

Route (T2). (a) The class of the 𝔾_m-cocycle g in H²(X, 𝔾_m) is −exp_ζ(x), since ζ(c) = g⁻¹ for a
cocycle c of class x, and g is a curvature exactly when that class vanishes (RankGapsOnThickCrosses
§2.7(iii)). (b) x = 0 exactly when c = δb for a 1-cochain b of ℤ/n; then g = ζ(δb)⁻¹ = curv ζ(b),
as curv = ∂⁻¹ (RankGapsOnThickCrosses §2.2), and ζ(b)^n = 1; conversely T^n = 1 makes T = ζ(b)
and c = δb by injectivity. (c) The Kummer boundary of [M] is the class of ∂S for an n-th root S
of L_M (TwistedBundlesAndHermitianPencils §1.1, computed on Godement cochains,
RankGapsOnThickCrosses §2.1), so curv S = (∂S)⁻¹ carries c₁^ζ(M) by the sign of 0.1; then g
carries c₁^ζ(M) if and only if g/curv S carries 0, and (b) applies to g/curv S. A change of frame
multiplies L_M by ∂u for a unit u of C⁰, which has an n-th root v, and T·∂v replaces T.

**Checks.**

- On Spec ℝ with n = 2 and ζ the unique root datum, a g whose class is that of the quaternions
  carries the nonzero x ∈ H²(ℝ, ℤ/2) = ℤ/2 with exp_ζ(x) ≠ 0 (TwistedBundlesAndHermitianPencils
  Conventions (iii), Checks), so g is no curvature, although H¹(ℝ, 𝔾_m) = 0.
- (b) needs T^n = 1: on ℙ¹ over an algebraically closed field with n ≥ 2 invertible, the curvature
  of an n-th root of L_(O(1)) is a curvature and carries c₁^ζ(O(1)) ≠ 0.

Locator: OAI26lib, Gerbes/AbsClass.lean (HasClass.br_zero_iff, HasClass.zero_iff, HasClass.of_curv,
HasClass.c1_iff, HasClass.c1_iff_iso).
Status: T2; proved in the collection's Lean development.

*Needs:* §0.1; RankGapsOnThickCrosses §§2.1, 2.2 and 2.7; TwistedBundlesAndHermitianPencils §1.1.

### 0.3 Pair classes

Let (X, Z) be a pair with open complement j : V → X and ζ a root datum of order n on X. The
Godement complex of j_!j^*ℤ/n is a subcomplex of that of ℤ/n (the Godement functor is exact), and it
computes H^•(X, Z; ℤ/n) (TwistedBundlesAndHermitianPencils §4.3). Define: g ∈ Gerb(X) *carries the
pair class* x ∈ H²(X, Z; ℤ/n) along ζ if some 2-cocycle c of that subcomplex with class x has
ζ(c) = g⁻¹. Prove:

- every x ∈ H²(X, Z; ℤ/n) is carried as a pair class by some g;
- if g carries the pair class x, then g carries π(x), so g^n = 1, and x is unique;
- pair classes multiply and take powers as in 0.1, and pull back along maps of pairs;
- if g carries a pair class, then h^*g = 1 as a cochain for every morphism h : Y → X whose image
  lies in Z;
- if g carries the pair class 0, then g = curv T for a twisted line T with T^n = 1 and h^*T = 1 for
  every h : Y → X with image in Z.

Route (T2). As 0.1 on the subcomplex; π is induced by the inclusion of complexes. For h with image
in Z, h⁻¹j_!j^*ℤ/n has zero stalks at every geometric point of Y, so its Godement complex is 0 and
h^* kills the cocycle c. For the class 0, c = δb with b in the subcomplex, and T = ζ(b) as in
0.2(b), with h^*T = 1 for the same reason.

**Checks.**

- For Z = ∅ the subcomplex is the whole complex and pair classes are the classes of 0.1.
- For Z = X, H²(X, X; ℤ/n) = 0 and the subcomplex is 0, so g carries a pair class exactly when
  g = 1; then h^*g = 1 for every h, as the boundary clause says.
- The boundary clause is set-theoretic: for a panel, a g carrying a class of (X, D) restricts to 1
  on every D_m, which has the underlying space of D (RankGapsOnThickCrosses §1.1).

Locator: OAI26lib, Gerbes/HasClass.lean and Gerbes/Carries.lean.
Status: definition and T2; proved in the collection's Lean development.

*Needs:* §§0.1 and 0.2; TwistedBundlesAndHermitianPencils §4.3; EtaleCohomologyFoundations §0.7;
RankGapsOnThickCrosses §2.2.

### 0.4 Generic lines over an algebraically closed field

Let k be algebraically closed, X a smooth integral k-scheme of finite type, n ≥ 1 with n ≠ 0 in k, ζ a
root datum of order n on X, and g ∈ Gerb(X) carrying x along ζ. If g has a generic line
(RankGapsOnThickCrosses §2.2), then exp_ζ(x) = 0.

Route (T1). This follows from 0.7: a smooth k-scheme of finite type is noetherian with regular local
rings (Tau Ceti `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth`), and n ≠ 0 in k makes
n invertible on X. The formal library argues directly, as in 0.7, through the form of
TwistedBundlesAndHermitianPencils §3.1 for smooth irreducible k-schemes.

**Checks.**

- *Finite type is a hypothesis.* The affine line with infinitely many origins over k is smooth and
  integral over k but not quasi-compact, hence not noetherian; it is outside 0.4, and outside 0.7,
  which asks X noetherian, so the route makes no claim about it.

Locator: OAI26lib, Gerbes/GenericClass.lean (br_zero_generic), stated under the class Fld.Generic of
FinitelyGeneratedFields/Generic.lean, the injectivity at the generic point that
TwistedBundlesAndHermitianPencils §3.1 states, taken as a hypothesis; the class is closed by
Fld.Generic.functionBSD in Assembly/TateSurface.lean.
Status: T1; proved in the collection's Lean development.

*Needs:* §0.7; RankGapsOnThickCrosses §2.2; Tau Ceti
`TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth`.

### 0.5 The 𝔾_m-gerbe of a cochain gerbe

Let X be a scheme and g ∈ Gerb(X). Define the fibred category 𝒢_g over the small étale site of X:
its objects over U are the twisted lines T on U with curv T = g|_U; its morphisms T → T′ are the
units u of C⁰(U) with d₁(u)·T = T′·d₀(u), so that T′ = T·∂u. Prove:

- (i) 𝒢_g is a gerbe (AlgebraicModuliForArithmeticGeometry §4.1) banded by 𝔾_m
  (AlgebraicModuliForArithmeticGeometry §4.2): the automorphisms of T are the u with d₀(u) = d₁(u),
  the units of Γ(U, O), which are central. Its class in H²(X, 𝔾_m)
  (AlgebraicModuliForArithmeticGeometry §4.20) is the class [g] of RankGapsOnThickCrosses §2.7(iii).
  If g^n = 1 for some n ≥ 1, then n kills that class (AlgebraicModuliForArithmeticGeometry §4.3).
- (ii) Sending a twisted bundle A of index I and charge g to the module on 𝒢_g whose value at T is
  V(A·T⁻¹), pullback along u : T → T′ being multiplication by u, is an equivalence from the twisted
  bundles of index I and charge g, with their morphisms, onto the locally free twisted modules of
  constant rank #I and weight one on 𝒢_g (HeightsRationalPointsAndObstructions §2.30, which this
  roadmap adds at the end of its Layer 2), weight one meaning that an
  automorphism t of an object acts by pullback as multiplication by t, as in RankGapsOnThickCrosses
  §2.7.

Route (T1). (i) Pullbacks are strict (RankGapsOnThickCrosses §2.1). Objects exist étale-locally, by
the definition of Gerb(X) (RankGapsOnThickCrosses §2.2). For objects T, T′ over U, T′/T has
curvature 1, so it is a neutral twisted bundle of one-element index whose vector bundle is a line
bundle (RankGapsOnThickCrosses §2.3(i)); a trivialisation of that line bundle on a Zariski open is a
unit w of C⁰ with T′/T = d₁(w)/d₀(w), so T ≅ T′ locally (classically Hilbert 90,
SchemeAndStackFoundations §2.11). Descent: C⁰, C¹, C² are étale sheaves, products of stalks at
geometric points which étale maps keep, and a 1-cocycle of units over C⁰ on an étale cover splits by
its values at a chosen lift of each geometric point, so objects and morphisms descend. Class: the
gerbe 𝒢_g is the gerbe of local primitives of the 𝔾_m-cocycle g, whose class is computed as in
RankGapsOnThickCrosses §2.7(i); T ↦ T^n, u ↦ u^n maps 𝒢_g to 𝒢_(g^n) = 𝒢_1, which has the global
object 1, along the band map t ↦ t^n, so n·class = 0 (change of band and classification,
AlgebraicModuliForArithmeticGeometry §§4.2–4.3 and 4.20). (ii) A·T⁻¹ has charge 1; s ↦ u·s takes
sections of A·T′⁻¹ to those of A·T⁻¹, since d₁(u)·T′⁻¹ = d₀(u)·T⁻¹. Where an object T exists,
morphisms of modules are those of the values at T, the band acting by the same scalars, that is the
F over C⁰ with d₁(F)·A = B·d₀(F) (RankGapsOnThickCrosses §2.3); a module whose value at T is free of
rank #I comes from the trivial bundle of index I twisted by T; local images glue by descent, rank by
rank as in RankGapsOnThickCrosses §2.7(ii).

**Checks.**

- *Weight one, not minus one.* For an object T with an automorphism ζ₃ of order 3 and A of charge g:
  pullback along ζ₃ acts on V(A·T⁻¹) as multiplication by ζ₃. In the convention where inertia acts by
  push-forward, the same module has weight −1, ζ₃ acting by ζ₃⁻¹ = ζ₃² ≠ ζ₃.
- *Constant rank.* On X = Spec k ⊔ Spec k with g = 1, the module of rank 1 on one copy and 2 on the
  other is locally free of weight one, but no twisted bundle of one index gives it; the equivalence
  is for constant rank #I (RankGapsOnThickCrosses §2.7, Checks).
- For g = 1, 𝒢_1 is the trivial gerbe B𝔾_m, whose weight-one modules of rank #I are the vector bundles
  of rank #I, and twisted bundles of charge 1 are neutral (RankGapsOnThickCrosses §2.3(i)).

Locator: no formal counterpart. Ingredients in OAI26lib: Gerbes/Gerb.lean, Gerbes/SheafUnit.lean,
Gerbes/Line.lean (tl, curv_tl, tl_iso_iff), Gerbes/Rings.lean, Gerbes/Operations.lean,
Gerbes/Cover.lean and Gerbes/Neutral.lean.
Status: T1 given the cited sections and HeightsRationalPointsAndObstructions §2.30.

*Needs:* RankGapsOnThickCrosses §§2.1, 2.2, 2.3 and 2.7; AlgebraicModuliForArithmeticGeometry
§§4.1, 4.2, 4.3 and 4.20; HeightsRationalPointsAndObstructions §§2.6a and 2.30;
SchemeAndStackFoundations §2.11.

### 0.6 Pair classes and gerbes neutralised along a closed subscheme

Let X be noetherian, (X, Z) a pair, n ≥ 1 invertible on X, ζ a root datum of order n on X, and
g ∈ Gerb(X) carrying the pair class x ∈ H²(X, Z; ℤ/n) along ζ. Let 𝒢 be the μ_n-gerbe of g of
RankGapsOnThickCrosses §2.7(i) (objects the twisted lines T with curv T = g and T^n = 1). Prove:

- (a) g|_Z = 1 (0.3), so the twisted line 1 on Z is an object of the restriction of 𝒢 to Z: a
  neutralisation s_Z of 𝒢 along Z;
- (b) the class of (𝒢, s_Z) in H²(X, j_!j^*μ_n) (EtaleCohomologyFoundations §F.9, which this roadmap
  adds at the end of its Layer EC.3) is −ζ_*x, the
  relative form of class(𝒢) = [g] = −ζ_*π(x) of RankGapsOnThickCrosses §2.7(i) and 0.1;
- (c) for every closed subscheme Z′ ⊇ Z of X with Z → Z′ a universal homeomorphism, g|_(Z′) = 1,
  and the twisted line 1 on Z′ is the unique extension of s_Z along Z′ given by
  EtaleCohomologyFoundations §F.9.

Route (T2). (a) is 0.3. (b) Both classes are read from one cocycle of the Godement complex of
j_!j^*μ_n: the class of a neutralised gerbe is computed on Godement terms as in
RankGapsOnThickCrosses §2.7(i), the neutralisation fixing the primitive 1 over Z, and the pair class
of g is the class of ζ(c) = g⁻¹ in that complex. (c) Z → Z′ is a homeomorphism, so the inclusion of
Z′ in X has its image in Z, and g|_(Z′) = 1 by the fourth clause of 0.3; the extension of a
neutralisation is unique up to unique isomorphism (EtaleCohomologyFoundations §F.9,
with its §F.0.4), and 1 is one.

**Checks.**

- For Z = ∅, (b) is the absolute statement of RankGapsOnThickCrosses §2.7(i) read through 0.1.
- On a panel with Z = D, (c) applies to Z′ = D_m for every m ≥ 1: D → D_m is a universal
  homeomorphism, and a pair class of (X, D) gives a neutralisation along every D_m, the calmness of
  7.4's carriers.

Locator: no formal counterpart; OAI26lib states the boards' levels in this form
(UniformRankGap/Level.lean), and OAI26TCD defines pointed gerbes in Definitions 3.2–3.3 (p. 19).
Status: T2 given EtaleCohomologyFoundations §F.9.

*Needs:* §§0.1 and 0.3; RankGapsOnThickCrosses §2.7; AlgebraicModuliForArithmeticGeometry
§4.20; EtaleCohomologyFoundations §§F.0.4 and F.9.

### 0.7 Generic lines on regular schemes

Let X be a noetherian integral scheme all of whose local rings are regular, n ≥ 1 invertible on X,
ζ a root datum of order n on X, and g ∈ Gerb(X) carrying x along ζ. If g has a generic line, then
exp_ζ(x) = 0.

Route (T1). The class of g in H²(X, 𝔾_m) is −exp_ζ(x) (0.2(a)); g has a generic line exactly when
its image in H²(Spec K, 𝔾_m) vanishes (RankGapsOnThickCrosses §2.7(iii)), and restriction to the
generic point is injective on H²(X, 𝔾_m) (TwistedBundlesAndHermitianPencils §3.1).

**Checks.**

- *The generic line is a real hypothesis.* On X = Spec ℝ, regular and integral, with n = 2, a g whose
  class is that of the quaternions carries x with exp_ζ(x) ≠ 0 (0.2, Checks); X is its own generic
  point, and g has no generic line, so the statement does not apply, as it must not.
- For n = 1, x = 0 and exp_ζ(x) = 0 whatever g.

Locator: no formal counterpart; derived from 0.2(a), RankGapsOnThickCrosses §2.7(iii) and
TwistedBundlesAndHermitianPencils §3.1. OAI26lib proves the case 0.4 (Gerbes/GenericClass.lean).
Status: T1.

*Needs:* §§0.1 and 0.2; RankGapsOnThickCrosses §§2.2 and 2.7; TwistedBundlesAndHermitianPencils §3.1.

### Examples

- On ℙ¹ over an algebraically closed field with n ≥ 3 invertible, the curvature of an n-th root of
  L_(O(1)) carries c₁^ζ(O(1)), which is nonzero, and is a curvature, so its Brauer image vanishes
  (0.1, 0.2).
- On a panel, if g carries a class of the pair (X, D), every twisted bundle of charge g^i is calm:
  g^i restricts to 1 on every D_m (0.3, 0.6).

### Dependencies

0.1 uses RankGapsOnThickCrosses §§2.1, 2.2 and 2.7, the section of SchemeAndStackFoundations Layer 2
on Godement cochains and TwistedBundlesAndHermitianPencils Conventions (iii). 0.2 uses §0.1,
RankGapsOnThickCrosses §§2.1, 2.2 and 2.7 and TwistedBundlesAndHermitianPencils §1.1. 0.3 uses §§0.1
and 0.2, TwistedBundlesAndHermitianPencils §4.3, EtaleCohomologyFoundations §0.7 and
RankGapsOnThickCrosses §2.2. 0.4 uses §0.7 and RankGapsOnThickCrosses §2.2. 0.5 uses
RankGapsOnThickCrosses §§2.1–2.3 and 2.7, AlgebraicModuliForArithmeticGeometry §§4.1–4.3 and 4.20,
HeightsRationalPointsAndObstructions §§2.6a and 2.30, and SchemeAndStackFoundations §2.11. 0.6
uses §§0.1 and 0.3, RankGapsOnThickCrosses §2.7, AlgebraicModuliForArithmeticGeometry §4.20, and
EtaleCohomologyFoundations §§F.0.4 and F.9. 0.7 uses §§0.1 and 0.2, RankGapsOnThickCrosses §§2.2
and 2.7 and TwistedBundlesAndHermitianPencils §3.1.

## Layer 1: modules and the endpoint statements

This layer defines the modules that codes are taken of and the three named endpoint statements: jet
templates and their sampling of admissible gerbes (availability), goodness of Frobenius
pushforwards, and vanishing on dilated families.

### 1.1 Flat, fit and good modules

Let U be a panel of degree d over k.

- A module M on a scheme is *x-flat to order m*, for a function or a section x of a line bundle and
  m ∈ ℕ, if at every point y, for all a + b = m, the v ∈ M_y with x^b·v = 0 are exactly the elements
  of x^a·M_y (x read through a local generator of its line bundle). Then x^m·M_y = 0; where x^m acts
  as 0, as on D_m, it is enough that every v with x^b·v = 0 lies in x^a·M_y. On a scheme over k
  with x a function, the condition says that every M_y is flat over k[X]/(X^m), X acting as x.
- A module M on D is *fit with allowance c ∈ ℤ and rank r ∈ ℕ* if it is finitely presented,
  χ(M) ≤ c·r·d (over k), M ⊗ H_1^n is acyclic for every integer n ≥ c (no shift by the dimension),
  and its stalk at each of the 2d marked points is free of rank r over the local ring of D.
- For m ≥ 1, a module M on D_m is *good with allowance c and rank r* if it is x-flat to order m and
  M|_D is fit (c, r).

API.

- x-flatness to order m is local, is kept by direct sums and summands, and for x a nonzerodivisor of
  O_X every vector bundle on D_m is x-flat to order m (the kernel of x^b on O_X/x^m is x^(m−b)O_X/x^m).
- If M on D_m is x-flat to order m, multiplication by x^a induces M|_D ⊗ H_x^(−a) ≅ x^aM/x^(a+1)M for
  a < m, so M is filtered with layers the direct images of the M|_D ⊗ H_x^(−a)
  (SchemeAndStackFoundations §2.26, which this roadmap adds at the end of its Layer 2); in particular
  a good module is finitely presented.
- A good module of rank r on D_m is free of rank r at every marked point, over the local ring of D_m
  (5.3, route).

**Checks.**

- On D = D_1, where x = 0, every module is x-flat to order 1; x-flat to order 0 means M = 0, and D_0
  is empty.
- A fit module of rank 0 has zero stalks at the marks.
- *x-flatness is more than living on D_m.* On ℙ² with x a linear form, D_2 the double line, the
  direct image of O_D to D_2 is killed by x², but at a point the kernel of x is everything while
  x·O_D = 0, so it is not x-flat to order 2; O_(D_2) is.
- *Fit fixes the allowance from below.* On the conic panel of RankGapsOnThickCrosses §1.2, Checks
  (d = 4, D ≅ ℙ¹ with H|_D of degree 4), O_D is fit with allowance 1 and rank 1 (χ = 1 ≤ 4, and
  H¹(O_D(4n)) = 0 for n ≥ 1), but not with allowance 0, since χ(O_D) = 1 > 0.

Locator: OAI26lib, JetCompression/Good.lean, SurfaceFlags/Fit.lean, CoherentSheaves/PowFlat.lean and
CoherentSheaves/Bound.lean.
Status: definitions.

*Needs:* RankGapsOnThickCrosses §§1.1 and 1.2; SchemeAndStackFoundations §2.26; Tau Ceti
`TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`.

### 1.2 Iterated extensions and hits on jets

For modules L, M on a scheme and n ≥ 1, M is an *iterated extension of n copies of L* if (least
relation) n = 1 and M ≅ L, or n = a + b and some 0 → A → M → B → 0 is exact with A an iterated
extension of a copies and B of b copies of L. For a path R of U and j, m ≥ 1, a module M on C_(j,m)
*hits* a module N on C_(j,m) if some homomorphism M → N is bijective on the stalks at the 2d marked
points.

API: iterated extensions are kept by isomorphism, by direct images along closed immersions and by
tensor product with a line bundle; an iterated extension of n copies of a vector bundle of rank r is
a vector bundle of rank n·r, an extension of finite locally free modules being finite locally free.
Hits compose, and M^(⊕a) hits N^(⊕a) when M hits N.

**Checks.**

- O_(D_2) on ℙ² (x a line) is an extension of O_D by O_D(−1), not an iterated extension of two
  copies of O_D: its x-torsion x·O_(D_2) ≅ O_D(−1) receives no injection from O_D, as
  Hom(O_D, O_D(−1)) = H⁰(ℙ¹, O(−1)) = 0. Along the jet direction there is no such twist (3.1,
  Checks).

Locator: OAI26lib, CoherentSheaves/IterExt.lean and HermitianEndpoint/Catalog.lean.
Status: definitions.

*Needs:* §1.1; TwistedBundlesAndHermitianPencilsPartIII §20.1.

### 2.1 Tame modules and jet templates

Let k have prime characteristic p, U be a panel of degree d over k, R a path of U and j, m ≥ 1.

A module M on C_(j,m) is *tame (c, r)*, c ∈ ℤ, if it is a vector bundle of rank r whose restriction
to D_m is good (c, r). *Jet templates* on C_(j,m) with allowance c and limit λ consist of integers
a, b ≥ 1 and z ≥ 0 with z ≤ λ and b·a ≤ λ, and modules model_1, …, model_z on C_(j,m), each tame
(c, b·a). They *cover* a module E on C_(j,m) with multiplicity e if there are a module Q (the
proxy), tame (c, a), a module B and an index i such that Q^(⊕e) hits E^(⊕a), B is an iterated
extension of b copies of Q, and B hits model_i. The word "template" alone is that of
RankTestsAndBlockApproximation §1.1, a member of a repertoire.

**Checks.**

- Jet templates with z = 0 cover nothing.
- A tame (c, r) module with r = 0 is 0, and a cover with a = 0 is excluded by a ≥ 1.

Locator: OAI26lib, HermitianEndpoint/Catalog.lean (tame, hits, templates, covers).
Status: definitions.

*Needs:* §§1.1 and 1.2; TwistedBundlesAndHermitianPencilsPartIII §20.1.

### 2.2 Admissible gerbes

For line bundles L_1, …, L_β on a scheme X with a flag, n ≥ 1 and g ∈ Gerb(X), g is *admissible
(L, n)* if g^n = 1, g|_D = 1 as a cochain, and for every r ∈ ℕ prime to n there are digits
v_1, …, v_β ∈ {0, …, n − 1} and a twisted line T on X with curv T = g and T^n equal to the twisted
line of (L_1^(v_1) ⊗ ⋯ ⊗ L_β^(v_β))^r for some frame.

**Checks.**

- For n = 1 admissibility forces g = 1, and every digit is 0.
- g = 1 is admissible (L, n) for every n: take all digits 0 and T = 1.

Locator: OAI26lib, HermitianEndpoint/Spec.lean (Admissible).
Status: definition.

*Needs:* RankGapsOnThickCrosses §§1.1, 2.2 and 2.3.

### 2.3 Sampling

Let k, U, R, j, m be as in 2.1, X = U.X, n ∈ ℕ and g ∈ Gerb(X). Jet templates on C_(j,m) *sample*
g at n if, for every nonempty finite I and every twisted bundle G of index I and charge g on X, for
all large q with p^q ≡ 1 mod n the following holds: for every g′ ∈ Gerb(X_(j p^q)) with g′^n = 1 and
every twisted bundle G′ of index I and charge g′ on X_(j p^q) whose restrictions to the closed fibre X
are g and G (equalities of cochains) and whose restriction to C_(j p^q, m p^q) is neutral, the
templates cover (Fr_(q,j,m))_* of the module of G′|_(C_(j p^q, m p^q)) with multiplicity #I·p^(3q).
The threshold in q may depend on G.

The neutrality of G′|_(C_(j p^q, m p^q)) asks nothing when g|_D = 1 and n is prime to p: then
g′|_D = g|_D = 1 and g′^n = 1 with n invertible, and D → C_(j p^q, m p^q) is a universal
homeomorphism, so g′ is 1 on C_(j p^q, m p^q) (RankGapsOnThickCrosses §2.8, (L2)) and G′ is neutral
there. Every admissible g has g|_D = 1 (2.2), and sampling is used only for admissible g and n prime
to p (2.4, 9.2); there the module of G′|_(C_(j p^q, m p^q)) is the sheaf of sections through which the
formal library states sampling for every g (Conventions (iv)).

**Checks.**

- *g nontrivial on D.* If g|_D ≠ 1, every G′ as above has a restriction to C_(j p^q, m p^q) whose
  charge restricts to g|_D ≠ 1 on D ⊂ C_(j p^q, m p^q), so none is neutral, and any jet templates
  sample g at n. If g^n ≠ 1, no g′ restricts to g, and sampling at n again asks nothing.

- The multiplicity is the rank of Fr_(q,j,m) on a path whose total space is smooth of relative
  dimension 2 over its base curve, over a perfect field k (as in 2.4, where k is algebraically
  closed): the total space is then smooth of dimension 3 over k, so F_q is finite and flat of rank
  p^(3q) (the section of SchemeAndStackFoundations Layer 0 on Frobenius on line bundles, thickenings
  and fibres, (e)), and the pushforward of a module of rank #I has rank #I·p^(3q). Perfectness is
  needed: over 𝔽̄₂ the rank of F_1 is 2³ = 8, while over k = 𝔽₂(s), where [k : k²] = 2, it is
  2³·2 = 16 on such a total space.
- p^q ≡ 1 mod n for infinitely many q: every multiple of Euler's totient φ(n) (p prime to n). For
  p = 2, n = 3: q = 2 gives 4 ≡ 1, q = 1 gives 2 ≢ 1.

Locator: OAI26lib, HermitianEndpoint/Spec.lean (Samples) and HermitianEndpoint/Frob.lean.
Status: definition.

*Needs:* §§2.1 and 2.2; RankGapsOnThickCrosses §§2.3 and 2.8; SchemeAndStackFoundations §0.29 and
SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and
fibres); TwistedBundlesAndHermitianPencilsPartIII §20.1.

### 2.4 The availability statement

For k algebraically closed of characteristic p > 0, a path R of a panel U over k and line bundles
L = (L_1, …, L_β) on X = U.X, (R, L) is *abundant with (c, A)*, c ∈ ℤ and A ∈ ℕ, if for all j, m ≥ 1,
every n ≥ 1 prime to p and every finite family (g_ι) in Gerb(X) of elements admissible (L, n), some
jet templates on C_(j,m) with allowance c and limit (j + m)^A sample every g_ι at n.

*The availability statement Avail(k).* For every panel U over k, every path R of U whose total space
is smooth of relative dimension 2 over its base, with X and D smooth over k, and all line bundles
L_1, …, L_β on X trivial along D, there are c ∈ ℤ with c ≥ 3 and A ∈ ℕ such that (R, L) is abundant
with (c, A). The pair (c, A) depends on (U, R, L) only; the templates depend on (j, m, n, the
family).

This is a named statement (Conventions (vi)). The formal library's class is Avail(k) for every
algebraically closed field k of prime characteristic.

**Checks.**

- For the empty family (g_ι), abundance asks nothing beyond the existence of jet templates, and any
  templates sample an empty family.
- For n = 1 the only admissible element is 1 (2.2, Checks), so abundance at n = 1 asks templates
  sampling g = 1.

Locator: OAI26lib, HermitianEndpoint/Spec.lean (Abundant, Available); an instance at
HermitianEndpoint/Proof.lean, which takes the étale base-change package of RankGapsOnThickCrosses
Conventions (iii) in universe 1 as a class, and the closed term in Assembly/TateSurface.lean
(Endpoint.Available.functionBSD).
Status: named statement; route in TwistedBundlesAndHermitianPencils, Part V; proved in the
collection's Lean development.

*Needs:* §§2.1, 2.2 and 2.3; RankGapsOnThickCrosses §1.2; TwistedBundlesAndHermitianPencilsPartII
Conventions (i); TwistedBundlesAndHermitianPencilsPartIII §20.1.

### 3.1 The push laws and the good-pushes statement

Let k be algebraically closed of characteristic p > 0. For a panel U over k, the *push laws* hold if:

- (flat) every vector bundle on D_m is x-flat to order m;
- (good) for every r ≥ 1 and every vector bundle E of rank r on D: for all large q, for every m ≥ 1
  and every vector bundle M on D_(m p^q) with M|_D ≅ E, (Fr_(q,m))_*M is good (3, r·p^(2q));
- (layers) for every path R of U, j ≥ 1, m ∈ ℕ and vector bundle M on C_(j,m), M is an iterated
  extension of j copies of the direct image of M|_(D_m) along D_m → C_(j,m);
- (Frobenius layers) for every path R, q ∈ ℕ, j ≥ 1, m ∈ ℕ and vector bundle M on C_(j p^q, m p^q),
  (Fr_(q,j,m))_*M is an iterated extension of j·p^q copies of the direct image along D_m → C_(j,m) of
  (Fr_(q,m))_*(M|_(D_(m p^q))).

*The good-pushes statement PushGood(k).* The push laws hold for every panel over k. This is a named
statement; the formal library's class is PushGood(k) for every algebraically closed field of prime
characteristic.

**Checks.**

- (flat) holds on every panel by 1.1, API, x being a nonzerodivisor (RankGapsOnThickCrosses §1.2).
- (layers) on the product path of TwistedBundlesAndHermitianPencilsPartIII §20.1, Checks: C_(j,m) =
  D_m × Spec k[τ]/(τ^j), and a vector bundle M is filtered by the τ^aM with layers M|_(D_m), untwisted,
  as τ is a function; compare the twist O_D(−1) along x (1.2, Checks).
- The rank in (good) is p^(2q) times r on a panel smooth at the marks: F_q is finite and flat of rank
  p^(2q) on a smooth surface over a perfect field (the section of SchemeAndStackFoundations Layer 0 on
  Frobenius, (e)).

Locator: OAI26lib, HermitianEndpoint/PushSpec.lean (PushLaws, PushGood); the instance at
HermitianEndpoint/PushProof.lean and the closed term Endpoint.PushGood.functionBSD in
Assembly/TateSurface.lean.
Status: named statement; route in TwistedBundlesAndHermitianPencils, Part V; proved in the
collection's Lean development.

*Needs:* §§1.1 and 1.2; RankGapsOnThickCrosses §1.2; TwistedBundlesAndHermitianPencilsPartIII §20.1;
SchemeAndStackFoundations §0.29 and SchemeAndStackFoundations Layer 0 (its section on Frobenius on
line bundles, thickenings and fibres).

### 3.2 The dilation laws and the vanishing statement

A module M on Y with f : Y → C is *torsion-free over C* if at every y each nonzerodivisor of the
local ring of C at f(y) acts injectively on M_y. Let k be algebraically closed of characteristic
p > 0 and L a dilated family of degree d over k with base curve C, line bundle Δ, total space X,
π : X → C, thickenings D_m and corners K_(b,m,n). The *dilation laws* hold for L if:

- (regular) for all q, m and every vector bundle M on D_(m p^q), (Fr_(q,m))_*M is torsion-free over C
  along D_m → X → C;
- (corner) so is its restriction to every corner K_(b,m,n);
- (positive) for 0 < m < s, a line bundle A on C of positive degree and a vector bundle E on D: for
  all large q, for every vector bundle M on D_(m p^q) with M|_D ≅ E,
  (Fr_(q,m))_*M ⊗ H_m^s ⊗ (A pulled back to D_m) is acyclic;
- (negative) for m ≥ 1, a line bundle A on C with deg A < −m·deg Δ and E as before: for all large q,
  for every such M and every corner K_(b,m,n), the restriction of (Fr_(q,m))_*M to K_(b,m,n), twisted
  by the pullback of A, has no nonzero global section.

*The vanishing statement DilateVanish(k).* The dilation laws hold for every dilated family over k.
This is a named statement; the formal library's class is DilateVanish(k) for every algebraically
closed field of prime characteristic.

**Checks.**

- For the constant dilated family of a panel over a base curve C (TwistedBundlesAndHermitianPencilsPartIII
  §20.2, Checks), Δ = O_C and (negative) asks the vanishing of sections twisted by a line bundle of
  negative degree on C, pulled back to a corner finite and flat over C.
- (positive) needs A of positive degree: for A = O_C on the constant family, H¹ of a module pulled
  back from the panel need not vanish, as H¹(C, O_C) ≠ 0 for C of positive genus.

Locator: OAI26lib, HermitianEndpoint/DilateSpec.lean (DilateLaws, DilateVanish); the instance at
HermitianEndpoint/DilateProof.lean, which takes no class input, and the closed term
Endpoint.DilateVanish.functionBSD in Assembly/TateSurface.lean.
Status: named statement; route in TwistedBundlesAndHermitianPencils, Part V; proved in the
collection's Lean development.

*Needs:* §1.1; RankGapsOnThickCrosses §1.1; TwistedBundlesAndHermitianPencilsPartIII §20.2;
SchemeAndStackFoundations §3.3 and SchemeAndStackFoundations Layer 0 (its section on Frobenius on
line bundles, thickenings and fibres).

### Examples

- On the conic panel of RankGapsOnThickCrosses §1.2, Checks, O_(D_m) is good with allowance 1 and
  rank 1 for every m ≥ 1 (1.1).
- On the product path of a panel, every vector bundle on C_(j,m) is an iterated extension of j copies
  of its restriction to D_m (3.1, Checks).

### Dependencies
1.1 uses RankGapsOnThickCrosses §§1.1 and 1.2 and SchemeAndStackFoundations §2.26. 1.2 uses §1.1
and TwistedBundlesAndHermitianPencilsPartIII §20.1.
2.1 uses §§1.1 and 1.2 and TwistedBundlesAndHermitianPencilsPartIII §20.1. 2.2 uses
RankGapsOnThickCrosses §§1.1, 2.2 and 2.3. 2.3 uses §§2.1 and 2.2, RankGapsOnThickCrosses §§2.3 and
2.8, SchemeAndStackFoundations §0.29 with the section of SchemeAndStackFoundations Layer 0 on
Frobenius on line bundles, thickenings and fibres, and TwistedBundlesAndHermitianPencilsPartIII
§20.1. 2.4 uses §§2.1–2.3, RankGapsOnThickCrosses §1.2, TwistedBundlesAndHermitianPencilsPartII
Conventions (i) and TwistedBundlesAndHermitianPencilsPartIII §20.1. 3.1 uses §§1.1 and 1.2,
RankGapsOnThickCrosses §1.2, TwistedBundlesAndHermitianPencilsPartIII §20.1 and
SchemeAndStackFoundations §0.29 with the section of SchemeAndStackFoundations Layer 0 on
Frobenius on line bundles, thickenings and fibres. 3.2 uses §1.1, RankGapsOnThickCrosses §1.1,
TwistedBundlesAndHermitianPencilsPartIII §20.2, SchemeAndStackFoundations §3.3 and the section of
SchemeAndStackFoundations Layer 0 on Frobenius on line bundles, thickenings and fibres.
## Layer 2: codes of sheaves at marked points

A module on a scheme with 2d marked points gives a code: its global sections, evaluated into the
quotients of its stalks at the marks. This layer builds these codes, proves their exactness
properties, and proves that the code of a good module is good, on thick curves and on jets.

### 4.1 Nodes and codes

Fix a setup q (so m = hP, B = lP). A *node* on a k-scheme X consists of its structure map
π : X → Spec k, a point p_σ of X for each of the 2d sites σ, and two elements x_σ, t_σ of the local
ring O_(X,p_σ) at each site. The *code* of a module M is the code (RankTestsAndBlockApproximationPartII
§3.2) with sections Γ(X, M), with corner at σ the k-vector space M_(p_σ)/t_σ^B·M_(p_σ) with the
endomorphisms x_σ and t_σ (k acting through π), and with evaluation at σ the germ at p_σ followed by
the quotient map. M is *suitable* if it is acyclic and each t_σ is a nonzerodivisor on M_(p_σ).

API.

- A homomorphism M → M′ gives a morphism of codes (RankTestsAndBlockApproximationPartII §3.3), whose
  corner map at σ is bijective wherever the stalk map at p_σ is; this is functorial.
- If x_σ^m = 0 at every site, the code of every module obeys the laws of q.

**Checks.**

- On X = Spec k[x, t]/(x^m) with one point (the origin, all 2d sites there), x_σ = x, t_σ = t and
  M = O_X, each corner is k[x, t]/(x^m, t^B) of dimension m·B, and the sections k[x, t]/(x^m) are
  infinite-dimensional: the code obeys the laws of q but has no size.

Locator: OAI26lib, JetCompression/CornerCodes/Local.lean, JetCompression/CornerCodes/Code.lean and
JetCompression/Nodes.lean.
Status: definitions.

*Needs:* RankTestsAndBlockApproximationPartII 3.1, RankTestsAndBlockApproximationPartII 3.2 and
RankTestsAndBlockApproximationPartII 3.3.

### 4.2 Codes of exact sequences, iterated extensions, base change and sums

Fix a setup q and a node on X. Prove:

- (i) if 0 → L → M → R → 0 is exact with L and R suitable, then M is suitable and code(M) is an
  extension of code(R) by code(L) (RankTestsAndBlockApproximationPartII §3.3);
- (ii) if x_σ^m = 0 at every site, M is suitable and M′ is an iterated extension of a copies of M,
  then M′ is suitable and Iter(code M, a, code M′);
- (iii) let f : Y → X carry the node of X to that of Y, that is f is a k-morphism with
  f(p^Y_σ) = p^X_σ whose map of local rings sends x^X_σ, t^X_σ to x^Y_σ, t^Y_σ. Let u : M → f_*M′ be
  a morphism of modules on X (equivalently f^*M → M′ on Y) whose stalk maps M_(p^X_σ) → M′_(p^Y_σ),
  semilinear along O_(X,p^X_σ) → O_(Y,p^Y_σ), are bijective at every site. Then u gives a morphism
  code(M) → code(M′) with bijective corner maps. If f is a closed immersion and T on Y is suitable,
  f_*T is suitable and code(T) ≅ code(f_*T);
- (iv) code(⊕_(i∈I) M_i) ≅ Π_i code(M_i) for I finite, and a homomorphism M^(⊕I) → M′^(⊕J) bijective
  on the stalks at the p_σ gives, for every line bundle L, a site-injective morphism
  code(M ⊗ L)^I → code(M′ ⊗ L)^J.

Route (T1). (i) H¹(L) = 0 makes Γ exact on the sequence, and the long exact sequence makes M
acyclic (SchemeAndStackFoundations §2.6). At σ, reduction modulo t^B keeps 0 → L_p → M_p → R_p → 0
exact, since t is a nonzerodivisor on R_p (Mathlib
`QuotSMulTop.map_first_exact_on_four_term_exact_of_isSMulRegular_last`), and t is a nonzerodivisor on
M_p because it is one on L_p and on R_p. (ii) Induction over the iterated extension, with (i) and,
for the extension clause of Iter, the laws, which hold as x_σ^m = 0; isomorphic modules have
isomorphic codes. (iii) A semilinear bijection u_σ with u_σ(t^X_σ·v) = t^Y_σ·u_σ(v) maps
(t^X_σ)^B·M_(p^X_σ) onto (t^Y_σ)^B·M′_(p^Y_σ), so it passes to a bijection of the quotients by t^B,
compatible with x and t and k-linear as f is over k. Direct image along a closed
immersion keeps global sections and cohomology (Tau Ceti
`AlgebraicGeometry.Scheme.Hom.cohomologyPushforwardIsoOfIsAffineHom`), and the stalk of f_*T at
f(p) is T_p. (iv) Finite sums commute with sections, stalks and quotients.

**Checks.**

- *t must be regular on R in (i).* On the local ring k[t]_(t) with one site, x = 0, t the
  parameter, the sequence 0 → tO → O → k → 0 has suitable-looking ends except that t kills k:
  modulo t^B the corners have dimensions B, B and 1, and B → B → 1 is not left exact.
- *Bijectivity is asked of the stalk maps before base change in (iii).* Let X = Spec k with
  M = O_X, Y = Spec k[ε]/(ε²) with M′ = O_Y, f the structure map, every site at the one point and
  x = t_σ = 0 on both. The map f^*M → M′ is the identity, bijective on every stalk, but the stalk map
  M_(f(y)) = k → k[ε]/(ε²) = M′_y is not onto, and the corner map k → k[ε]/(ε²) goes from dimension 1
  to dimension 2 for every B ≥ 1.

Locator: OAI26lib, JetCompression/CornerCodes/Exact.lean, JetCompression/CornerCodes/Iter.lean,
JetCompression/CornerCodes/Code.lean (Node.Change.hom, for (iii)), JetCompression/CornerCodes/Pi.lean
and JetCompression/Nodes.lean.
Status: T1; proved in the collection's Lean development.

*Needs:* §4.1; RankTestsAndBlockApproximationPartII 2.1, RankTestsAndBlockApproximationPartII 3.2
and RankTestsAndBlockApproximationPartII 3.3; SchemeAndStackFoundations §§0.4 and 2.6; Mathlib
`QuotSMulTop.map_first_exact_on_four_term_exact_of_isSMulRegular_last`; Tau Ceti
`AlgebraicGeometry.Scheme.Hom.cohomologyPushforwardIsoOfIsAffineHom`.

### 4.3 The nodes of thick curves and of jets

Let U be a panel of degree d over k and q a setup. The *node of D_m* has the structure map
D_m → Spec k, the marked points p_σ, and at σ = (b, i) the germs of x and of the axis a_b, read
through z (Conventions (ii)). For a module M on D_m, code_U(M) is the code of M ⊗ H_m^s. For a path
R of U and j ≥ 1, the *node of C_(j,m)* has the marked points of C_(j,m) and the germs of x and of
the axes of the pulled-back flag, and code_R(M) is the code of M ⊗ H^s for M on C_(j,m). The node of
C_(j,m) restricts to the node of D_m along the closed immersion D_m → C_(j,m), and H^s pulls back to
H_m^s. x^m = 0 on both, as they are cut out by x^m, x being a section of H_x
(RankGapsOnThickCrosses §1.1); so all their codes obey the laws of q.

**Checks.**

- At a mark of side Y, a_Y = y vanishes and w = 1 in the coordinates of z, so the axis read there is
  y; reading a_W there would give a unit t, with t^B·M_p = M_p, so the unit axis kills the corner,
  giving dimension 0 instead of r·m·B (for M free of rank 1, m = 2 and B = 3: 0 instead of 6, the
  monomials 1, y, y², x, xy, xy² of the axis y).

Locator: OAI26lib, JetCompression/Nodes.lean and JetCompression/PanelCode.lean.
Status: definitions.

*Needs:* §4.1; RankGapsOnThickCrosses §§1.1 and 1.2; TwistedBundlesAndHermitianPencilsPartIII §20.1.

### 5.1 Support of a setup

Let U be a panel of degree d over k, q a setup and c ∈ ℤ. U *supports* (q, c) if for every r, every
module M on D fit (c, r) and every j < m:

- (small) M ⊗ H_1^(s−j) is acyclic with dim Γ ≤ r·(d(s − j) + q.c);
- (lift) for every l : sites → ℕ with Σ_σ l_σ ≤ d(s − j) − q.c and all germs
  v_σ ∈ (M ⊗ H_1^(s−j))_(p_σ), some global section u has u_(p_σ) − v_σ ∈ t_σ^(l_σ)·(stalk) at every
  site.

The difference d(s − j) − q.c is one of naturals with d(s − j) > 12P ≥ q.c
(RankTestsAndBlockApproximationPartII §3.1).

Locator: OAI26lib, JetCompression/PanelCode.lean (Supports).
Status: definition.

*Needs:* §§1.1 and 4.3; RankTestsAndBlockApproximationPartII 3.1.

### 5.2 Supports from a cost bound

Let U be a panel of degree d over k, q a setup and c ∈ ℤ; put margin = |χ(O_D)| + 1 and
cost(c) = max(c, 0)·d + margin. Prove: if cost(c) ≤ q.c, then U supports (q, c).

Route (T1, given SchemeAndStackFoundations §3.9, which this roadmap adds at the end of its Layer 3).
As q.c ≤ b ≤ P and s − j > 6P (RankTestsAndBlockApproximationPartII §3.1), c ≤ max(c, 0)·d ≤ q.c ≤ s
− j. (small) M ⊗ H^(s−j) is acyclic (fit, s − j ≥ c), so h⁰ = χ = χ(M) + (s − j)·r·d ≤ r·(d(s − j) +
q.c), by clause (1) of SchemeAndStackFoundations §3.9 for the section y of H, whose zero scheme on D
is the d marked points of side Y, reduced (D → ℙ¹ is finite and flat of rank d and the fibre over y
= 0 contains the d distinct marked points), with Γ(O) of dimension d, and where M is free of rank r.
(lift) h⁰(H^(s−j−c)) ≥ χ(O_D) + (s − j − c)·d > Σ_σ l_σ, as Σ_σ l_σ ≤ (s − j − c)·d − margin. By
clause (2), the local ring of D at a mark modulo t_σ^l having dimension l over k (D is étale over ℙ¹
at the marks, so t_σ is a uniformiser), some nonzero section z of H^(s−j−c), a nonzerodivisor at
every point since D is integral, has germ divisible by t_σ^(l_σ) at every mark. M ⊗ H^c is acyclic,
so by clause (3) the sections of M ⊗ H^(s−j) map onto those of its restriction to the zero scheme of
z, and so match any germs modulo z, hence modulo t_σ^(l_σ).

**Checks.**

- On the conic panel (d = 4, D ≅ ℙ¹, χ(O_D) = 1): margin = 2 and cost(3) = 3·4 + 2 = 14, so every
  setup with q.c ≥ 14 is supported at c = 3; cost(−5) = 0 + 2 = 2.
- *The margin is needed.* Without it, Σ_σ l_σ could reach (s − j − c)·d, and on a curve D of genus g
  ≥ 2 the bound h⁰ ≥ χ = 1 − g + (s − j − c)·d no longer exceeds it.

Locator: OAI26lib, JetCompression/Support.lean, SurfaceFlags/Interpolate.lean (margin) and
SurfaceFlags/FitEuler.lean.
Status: T1 given SchemeAndStackFoundations §3.9; proved in the collection's Lean development.

*Needs:* §5.1; RankGapsOnThickCrosses §1.2; RankTestsAndBlockApproximationPartII 3.1;
SchemeAndStackFoundations §§2.6, 3.3 and 3.9.

### 5.3 The code of a good module is good

Let U be a panel of degree d over k, q a setup, c ∈ ℤ and r ∈ ℕ, and suppose the extraction
statement Extract(k) (Conventions (v)). Prove: if M on D_m is good (c, r) and U supports (q, c),
then M ⊗ H_m^s is suitable and code_U(M) is good of rank r (RankTestsAndBlockApproximationPartII
§3.2). Of Extract(k) the route uses clause (i) alone, goodness from layers, which that roadmap
proves over every field.

Route (T2, with every step written). *Stalks.* At a mark p, M_p is free of rank r over the local
ring O_(D_m,p): a basis of (M|_D)_p lifts by Nakayama (Mathlib
`Submodule.le_of_le_smul_of_le_jacobson`), and the induced map O_(D_m,p)^r → M_p is bijective on
the layers of the x-adic filtrations, which are (M|_D)_p ⊗ H^(−a) on both sides (1.1, API, x being
a nonzerodivisor of O_(X,p)). *Corners.* At a mark, x and t = t_σ form a regular sequence of
O_(X,p) with quotient k: x is a nonzerodivisor, and O_(D,p) is a discrete valuation ring with
uniformiser t, D being étale over the line of [y : w] at the marks (RankGapsOnThickCrosses §1.2). By
the monomial ideals along regular parameters (WeightedBlowUps §6.2, for the ideal (X^m, T^B)),
O_(X,p)/(x^m, t^B) is filtered with the m·B subquotients k·x^a t^b (a < m, b < B). So each corner
has dimension r·m·B and at most r generators modulo (x, t): it has size (m, B, r). *Sections.* The
x-adic filtration of M ⊗ H_m^s has layers the direct images from D of M|_D ⊗ H_1^(s−a), a < m; by
(small) each is acyclic with h⁰ ≤ r·(d(s − a) + q.c), so M ⊗ H_m^s is acyclic with
dim Γ ≤ r·Σ_(a<m)(d(s − a) + q.c), and the code has size (q, r). *Layered.* For j < m, κ with
Σ_σ κ_σ ≤ d(s − j) − q.c and v ∈ Π_σ J_σ: interpolate the classes of the v_σ in the j-th layer by
(lift), with l = κ, to a section w of M|_D ⊗ H_1^(s−j); lift w to a section u of x^j·(M ⊗ H_m^s),
possible as the later layers are acyclic; then ev_σ(u) − x^j·v_σ ∈ x^(j+1)J_σ + x^j t^(κ_σ)J_σ. So the
code is layered, and good of rank r by clause (i) of Extract(k) (RankTestsAndBlockApproximationPartII
§4.1). *Suitable.*
Acyclic as above; t_σ is a nonzerodivisor on the free stalk, (x^m, t) being a regular sequence of
O_(X,p).

**Checks.**

- *Rank 0.* M = 0 is good (c, 0) for every c ∈ ℤ (χ(0) = 0 ≤ c·0·d), and its code is the zero code,
  good of rank 0.
- *Corner dimension.* For m = 2, B = 3 and r = 1, the corner has basis 1, t, t², x, xt, xt²:
  dimension 6 = 1·2·3; counting the exponents up to (m, B) inclusive would give 12.

Locator: OAI26lib, JetCompression/PanelCode.lean, SurfaceFlags/Basis.lean (the monomial basis) and
SurfaceFlags/Interpolate.lean.
Status: T2 given the extraction statement; proved in the collection's Lean development.

*Needs:* §§1.1, 4.2, 4.3 and 5.1; RankGapsOnThickCrosses §1.2; RankTestsAndBlockApproximationPartII
2.1, RankTestsAndBlockApproximationPartII 3.2 and RankTestsAndBlockApproximationPartII 4.1;
WeightedBlowUps §6.2; SchemeAndStackFoundations §§2.6 and 2.26; Mathlib
`Submodule.le_of_le_smul_of_le_jacobson`.

### 6.1 Strong modules

Let U be a panel over k, R a path of U, j ≥ 1 and q a setup. A module M on C_(j,m) is *strong of
rank r* if M ⊗ H^s is suitable and code_R(M) is good of rank r.

Locator: OAI26lib, JetCompression/EndpointCode.lean.
Status: definition.

*Needs:* §§4.1 and 4.3; RankTestsAndBlockApproximationPartII 3.2.

### 6.2 Iterated extensions on jets

Let U, R, j, q be as in 6.1, c ∈ ℤ, and suppose U supports (q, c) and Extract(k) holds
(Conventions (v)). Prove:

- if L on D_m is good (c, r) and M on C_(j,m) is an iterated extension of a copies of the direct
  image of L, then M is strong of rank a·r and Iter(code_U(L), a, code_R(M));
- if k is algebraically closed of characteristic p > 0 and the push laws hold for U (3.1), a module
  tame (c, r) on C_(j,m) is strong of rank j·r.

Of Extract(k) the route uses clauses (i) and (iv) alone, which RankTestsAndBlockApproximationPartII
proves over every field.

Route (T1). 5.3 for L; along the closed immersion D_m → C_(j,m), 4.2(iii) makes the direct image
suitable with code isomorphic to code_U(L); 4.2(ii) gives Iter and suitability, and clause (iv) of
Extract(k) (RankTestsAndBlockApproximationPartII §4.4) the rank a·r. A tame module is an iterated
extension of j copies of the direct image of its restriction to D_m (the clause (layers) of the push
laws), which is good.

Locator: OAI26lib, JetCompression/EndpointCode.lean.
Status: T1 given the extraction statement and the cited sections; proved in the collection's Lean
development.

*Needs:* §§1.2, 2.1, 3.1, 4.2, 4.3, 5.3 and 6.1; RankTestsAndBlockApproximationPartII 4.4.

### 6.3 The repertoire of jet templates

Let k be algebraically closed of characteristic p > 0, U a panel over k for which the push laws
hold, R a path of U, j ≥ 1, q a setup, c ∈ ℤ with U supporting (q, c), T jet templates on C_(j,m)
with allowance c and limit λ, and x an extractor for k and q (RankTestsAndBlockApproximationPartII
§3.5); suppose Extract(k) (Conventions (v)). The *repertoire* of T has the templates
x(code_R(model_i)), i = 1, …, z. Prove:

- (i) its size is at most λ·(j·λ·P²);
- (ii) if code_R(M) is good of rank j·r and T covers M with multiplicity r, then
  App(repertoire, 5/N, x(code_R(M))), where N = q.N.

Route (T1). (i) Each model_i is strong of rank j·b·a (6.2), so its extracted tuple has dimension
j·b·a·P² ≤ j·λ·P² by the property (dim) of extractors, and there are z ≤ λ of them. (ii) Let (Q, B,
i) witness the covering. Q is strong of rank j·a (6.2), and Iter(code_R Q, b, code_R B) by 4.2(ii),
B ⊗ H^s being an iterated extension of b copies of Q ⊗ H^s (1.2, API), so code_R(B)
is good of rank j·b·a (clause (iv) of Extract(k)), the rank of code_R(model_i); B → model_i gives a
site-injective morphism (4.2(iii)), so x(code_R B) is (1/N)-near a template
(RankTestsAndBlockApproximationPartII §6.5(a)): error 1/N (RankTestsAndBlockApproximation §1.3).
Descent to Q: 2/N (RankTestsAndBlockApproximationPartII §3.5, (descent)). r copies: 3/N
(RankTestsAndBlockApproximationPartII §6.5(c)). Q^(⊕r) → M^(⊕a) gives a site-injective morphism
between codes good of rank r·j·a (4.2(iv)): 4/N. Descent from the a copies of M: 5/N
(RankTestsAndBlockApproximationPartII §6.5(c)).

**Checks.**

- *The error budget.* The five steps are one nearness (B to its model), two descents (to Q, from the
  copies of M), one product of copies and one site-injective comparison: 5·(1/N). With N = 1 the
  error 5 says little: a tuple is approximable with error e ≥ 1 as soon as some tuple of the same
  dimension is approximable with error e − 1, any two tuples of equal dimension being 1-near with
  S = 0 (RankTestsAndBlockApproximation §1.2, Checks, and the nearness rule of §1.3).
- *Ranks agree in the fourth step.* r copies of a code of rank j·a and a copies of a code of rank j·r
  both have rank r·j·a, as the property (agree) of extractors requires.

Locator: OAI26lib, JetCompression/EndpointCode.lean.
Status: T1 given the extraction statement and the cited sections; proved in the collection's Lean
development.

*Needs:* §§1.2, 2.1, 4.2 and 6.2; RankTestsAndBlockApproximationPartII 3.3,
RankTestsAndBlockApproximationPartII 3.5, RankTestsAndBlockApproximationPartII 4.3,
RankTestsAndBlockApproximationPartII 4.4 and RankTestsAndBlockApproximationPartII 6.5;
RankTestsAndBlockApproximation §§1.1, 1.2 and 1.3.

### Examples

- Given Extract(k), the code of O_(D_m) on the conic panel for a setup with q.c ≥ 14 is good of rank 1
  (5.2, 5.3).
- Given Extract(k), on the product path of a panel supporting (q, c) with O_(D_m) good (c, 1), the code
  of O_(C_(j,m)) is an iterated extension of j copies of the code of O_(D_m) (6.2).

### Dependencies
4.1 uses RankTestsAndBlockApproximationPartII 3.1, RankTestsAndBlockApproximationPartII 3.2 and
RankTestsAndBlockApproximationPartII 3.3. 4.2 uses §4.1, RankTestsAndBlockApproximationPartII 2.1,
RankTestsAndBlockApproximationPartII 3.2 and RankTestsAndBlockApproximationPartII 3.3,
SchemeAndStackFoundations §§0.4 and 2.6, Mathlib and Tau Ceti. 4.3 uses §4.1, RankGapsOnThickCrosses
§§1.1 and 1.2 and TwistedBundlesAndHermitianPencilsPartIII §20.1. 5.1 uses §§1.1 and 4.3 and
RankTestsAndBlockApproximationPartII 3.1. 5.2 uses §5.1, RankGapsOnThickCrosses §1.2,
RankTestsAndBlockApproximationPartII 3.1 and SchemeAndStackFoundations §§2.6, 3.3 and 3.9. 5.3
uses §§1.1, 4.2, 4.3 and 5.1, RankGapsOnThickCrosses §1.2,
RankTestsAndBlockApproximationPartII 2.1, RankTestsAndBlockApproximationPartII 3.2 and
RankTestsAndBlockApproximationPartII 4.1,
WeightedBlowUps §6.2 and SchemeAndStackFoundations §§2.6 and 2.26. 6.1 uses §§4.1 and 4.3. 6.2
uses §§1.2, 2.1, 3.1, 4.2, 4.3, 5.3 and 6.1 and RankTestsAndBlockApproximationPartII 4.4. 6.3
uses §§1.2, 2.1, 4.2 and 6.2, RankTestsAndBlockApproximationPartII 3.3,
RankTestsAndBlockApproximationPartII 3.5, RankTestsAndBlockApproximationPartII 4.3,
RankTestsAndBlockApproximationPartII 4.4 and RankTestsAndBlockApproximationPartII 6.5 and
RankTestsAndBlockApproximation §§1.1–1.3.
## Layer 3: carriers, interpolation and synthesis

Twisted bundles of every charge of a pair class live on a dilated family whose fibres include the
given panel; this layer constructs them with a common rank, pushes them by Frobenius, slices them at
the jets of the evaluations of a travel, interpolates their codes along the base curve, and
synthesises one repertoire that approximates every carrier.

### 7.1 Calm bundles and their Frobenius pushes

Let k have characteristic p > 0. For a panel U, a twisted bundle G of index [r] on X = U.X and e, m
∈ ℕ, when G|_(D_(m p^e)) is neutral, for instance when G is calm, pushed(G, e, m) = (Fr_(e,m))_* of
the module of G|_(D_(m p^e)), a module on D_m; for a dilated family L, a setup q and G on L.X with
neutral restriction to the D_(m p^e) of L, for instance a calm G, pushed_L(G, e) is the same on the
D_m of L, m = q.m. Prove: if k is algebraically closed, the push laws hold for U (3.1), G is calm
and r ≥ 1, then for every m ≥ 1, pushed(G, e, m) is good (3, r·p^(2e)) for all large e.

Route (T1). G|_D is neutral, and its module E is a vector bundle of rank r on D; the module of
G|_(D_(m p^e)) is a vector bundle restricting to E on D (RankGapsOnThickCrosses §2.3(i), compatible
with pullbacks); apply (good).

**Checks.**

- *A neutral restriction is needed for the definition.* A twisted bundle of index [1] whose charge
  restricted to D_(m p^e) is not 1 is not neutral there, and has no module (Conventions (iv)); a calm
  bundle has a neutral restriction to every D_(m p^e).
- The threshold in e from (good) does not depend on m.

Locator: OAI26lib, JetCompression/Boundary.lean.
Status: T1 given the push laws; proved in the collection's Lean development.

*Needs:* §§1.1 and 3.1; RankGapsOnThickCrosses §§2.3 and 2.8; SchemeAndStackFoundations §0.29 and
SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres).

### 7.2 Common rank: the form of the formal library

For every noetherian scheme X of finite Krull dimension with an ample line bundle and every finite
family (g_i) in Gerb(X) with g_i^(n_i) = 1 for some n_i ≥ 1, there are r ≥ 1 and, for each i, a twisted
bundle of index [r] and charge g_i. This follows from 7.5, noetherianity and finite dimension being
unused.

**Checks.**

- *Order prime to p on reduced schemes.* On a reduced X of characteristic p, g^(p^e·m) = 1 forces
  g^m = 1: C²(X) is reduced of characteristic p, being made from the reduced rings of étale
  X-schemes by products and direct limits, and (g^m − 1)^(p^e) = g^(p^e·m) − 1 = 0. So on reduced
  schemes 7.2 concerns classes of order prime to p, through 0.5(i).
- *The rank can exceed 1.* On X = Spec ℝ, a g whose class is that of the quaternions has no twisted
  line of charge g (0.2(a)), so r = 1 fails; r = 2 works, the quaternion algebra being split by ℂ
  with V(A) of rank 2, and the possible r are the even numbers.

Locator: OAI26lib, GabberTheorem/Statement.lean (Gabber); an instance at
GabberTheorem/TwistedVectorBundles.lean, which takes the étale base-change package of
RankGapsOnThickCrosses Conventions (iii) as a class in two universes, closed in
Assembly/TateSurface.lean (Gabber.functionBSD).
Status: applied, every order (7.5); proved in the collection's Lean development.

*Needs:* §7.5.

### 7.3 Packets of carriers

Let k have characteristic p > 0, D = (A, ν, S, R_S, L_1, …, L_β, c_D, κ) deformation data for a panel
U of degree d (TwistedBundlesAndHermitianPencilsPartIII §24.1) and n ≥ 1 prime to p. A *packet of D
at n* consists of: a dilated family L of degree d with a travel (φ; σ_1, …, σ_ε) of L from
(A, R_S, κ) (TwistedBundlesAndHermitianPencilsPartIII §20.4, its e written ε here); r ≥ 1; calm
twisted bundles G_i (i < n) of index [r] on L.X; and g_i ∈ Gerb(L.X) with G_i of charge g_i and
g_i^n = 1, such that for all i and s the pullback of g_i along the fibre map S.X → L.X of σ_s is
admissible (L_•, n) (2.2). Its *carriers* are GU_i, the pullback of G_i along ν followed by the fibre
map ι_φ : A.X → L.X of φ.

API: the carriers are calm twisted bundles of index [r] on U.X, since flags pull back to flags
(ν^*F_A = F_U, ι_φ^*F = F_A) and restrictions of neutral bundles are neutral.

Locator: OAI26lib, JetCompression/Packet.lean (Packet, Packet.GU).
Status: definition.

*Needs:* §§2.2 and 7.1; TwistedBundlesAndHermitianPencilsPartIII §§20.2, 20.4 and 24.1;
RankGapsOnThickCrosses §2.3.

### 7.4 Existence of packets

Let k have characteristic p > 0, D deformation data for a panel U, n ≥ 1 prime to p, z a root datum
of order n on Spec k, D sufficient at n (TwistedBundlesAndHermitianPencilsPartIII §24.2) and
α ∈ H²(U.X, D_U; ℤ/n) curve-zero. Prove: there are g ∈ Gerb(U.X) carrying the pair class c_D·α
along z, pulled back to U.X (0.3), and a packet of D at n whose carriers GU_i have charge g^i for
every i < n.

Route (T1). The transport clause of sufficiency gives L, a travel and w ∈ H²(L.X, D_L; ℤ/n) with
α = ν^*ι_φ^*w. By 0.3 some g_L carries the pair class c_D·w along z; pair classes pull back along
maps of pairs and root data along the composite, so g = ν^*ι_φ^*g_L carries c_D·α. L.X carries an
ample line bundle (TwistedBundlesAndHermitianPencilsPartIII §20.2), so 7.5 for the g_L^i, i < n,
each killed by n, gives r ≥ 1 and twisted bundles G_i of index [r] and charge g_L^i. Calm: D_m has
the underlying space of D_L, on which g_L^i, carrying a pair class, pulls back to 1 (0.3). Admissible
at σ_s: the pullback of g_L^i to S.X carries the pair class c_D·i·w_s, w_s the pullback of w, so it
is killed by n and is 1 on D_S (0.3); the lattice clause of sufficiency gives digits v with
c_D·π(i·w_s) = c₁^z((⊗_j L_j^(v_j))^r), which 0.2(c) turns into the twisted line T. GU_i has charge
(ν^*ι_φ^*g_L)^i = g^i.

**Checks.**

- *n = 1.* All groups H²(−; ℤ/1) vanish, α = 0, g = 1 carries 0, and the packet has one carrier GU_0
  of charge 1; the transport clause still asks a dilated family with a travel.
- *Independence of z.* Replacing z by z∘u for a unit u of ℤ/n replaces the carried class by
  u⁻¹·c_D·α for the same g (0.1: if z(c) = g⁻¹, then (z∘u)(u⁻¹c) = z(c) = g⁻¹); for n = 5 and u = 2
  a carried class x becomes 3x, as 2·3 = 1 mod 5, not 2x. This is the inverse rule
  c₁^(z∘u) = u⁻¹·c₁^z of TwistedBundlesAndHermitianPencilsPartIII §24.2, Checks, consistently with
  the lattice clause, which does not depend on the root datum.

Locator: OAI26lib, JetCompression/Packet.lean (packet), with the common rank used through the class
Gabber.
Status: T1; proved in the collection's Lean development.

*Needs:* §§0.2, 0.3, 7.3 and 7.5; TwistedBundlesAndHermitianPencilsPartIII §§20.2, 20.4, 24.1
and 24.2; TwistedBundlesAndHermitianPencils §§4.3 and 4.4.

### 7.5 Common rank on schemes with an ample line bundle

Let X be a scheme with an ample invertible sheaf (Tau Ceti
`TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple`) and (g_i)_(i∈I) a finite family in Gerb(X) with
g_i^(n_i) = 1 for some n_i ≥ 1. Prove: there are r ≥ 1 and, for each i, a twisted bundle of index [r]
and charge g_i.

Route (T1). By 0.5(i), n_i kills the class of the 𝔾_m-gerbe 𝒢_(g_i). X has an ample invertible sheaf,
so PurityForFlatCohomology §7.16 (which this roadmap adds at the end of its Layer 7), clause (b), gives
r ≥ 1 and twisted sheaves E_i of constant rank r on the 𝒢_(g_i), locally free of weight one; by
0.5(ii) each comes from a twisted bundle of index [r] and charge g_i. Noetherianity and finite
dimension are not used.

**Checks.**

- *The empty family.* r = 1 serves.
- *Torsion is needed.* On a scheme whose H²(X, 𝔾_m) has a non-torsion class, an element of Gerb(X)
  of that class (RankGapsOnThickCrosses §2.7(iii)) has no twisted bundle of positive rank: the
  determinant of one of rank r would make r·[g] = 0. The family hypothesis g_i^(n_i) = 1 excludes it.

Locator: no formal counterpart; derived from 0.5 and PurityForFlatCohomology §7.16 (with its §7.10),
through HeightsRationalPointsAndObstructions §2.30. OAI26lib proves the form 7.2
(GabberTheorem/Statement.lean).
Status: T1 given PurityForFlatCohomology §7.16 and HeightsRationalPointsAndObstructions §2.30. The
formal library's own route is compared in Scope and ownership below.

*Needs:* §0.5; PurityForFlatCohomology §§7.10 and 7.16; HeightsRationalPointsAndObstructions §2.30;
AlgebraicModuliForArithmeticGeometry §4.3; RankGapsOnThickCrosses §2.3;
Tau Ceti `TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple`.

### 8.1 Slices

Let L be a dilated family of degree d over k of characteristic p > 0 with base curve C, line bundle
Δ with section δ, total space X and π; q a setup, m = q.m, π_m : D_m → C. For a line bundle ξ on C,
moving(ξ) = H_m^s ⊗ π_m^*ξ. For an evaluation E of L at a path R of a panel
(TwistedBundlesAndHermitianPencilsPartIII §20.3) and j ≥ 1, ι_j maps C_(j,m) into D_m; the *slice*
of a module M on D_m is slice_(E,j)(M) = ι_j^*M, and code_(E,j)(M) = code_R(slice_(E,j)(M)).
C_(j,m) maps to the local scheme Spec(O_(C,c)/𝔪_c^j) at the point c of E, on which ξ is trivial; with
a trivialisation of ξ there, ι_j^*moving(ξ) = H^s, and restriction gives the delivery map
deliver_(E,j) : Γ(D_m, M ⊗ moving(ξ)) → the sections of code_(E,j)(M). A change of trivialisation
multiplies deliver_(E,j) by a unit of that local ring, which acts on the code by an automorphism.

Prove: for M quasi-coherent on D_(m p^e) and N on C_(j p^e, m p^e) with ι_(j p^e)^*M ≅ N,
slice_(E,j)((Fr_(e,m))_*M) ≅ (Fr_(e,j,m))_*N.

Route (T2). The square formed by Fr_(e,j,m), ι_(j p^e), ι_j and Fr_(e,m) is cartesian: it is pasted
from the squares of Conventions (iii) for x and for the pullback of the parameter t_c, the absolute
Frobenius commuting with every morphism. Fr_(e,m) is affine, and direct image along an affine map
commutes with base change (Tau Ceti
`AlgebraicGeometry.Scheme.Modules.isIso_pushforwardBaseChange_app_of_isAffineHom`).

Locator: OAI26lib, JetCompression/SheafCodes/Base.lean and JetCompression/SheafCodes/Square.lean.
Status: definitions and T2; proved in the collection's Lean development.

*Needs:* §§4.3 and 7.1; TwistedBundlesAndHermitianPencilsPartIII §§20.1, 20.2 and 20.3;
SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and
fibres); Tau Ceti `AlgebraicGeometry.Scheme.Modules.isIso_pushforwardBaseChange_app_of_isAffineHom`.

### 8.2 Readiness, signals and the outbound and inbound codes

Keep L, q of 8.1, and let (φ; σ_1, …, σ_ε) be a travel of L from (A, R, κ)
(TwistedBundlesAndHermitianPencilsPartIII §20.4); ℓ_E is the degree-one line bundle of an evaluation E
and t_E its section cutting out the point of E. Put

    padding = (2m + B)·κ + 2,   J = padding·(m·(d·s + q.c) + 1),
    long = ε·J,   short = ε·padding,
    φline = ℓ_φ^long,   σline = ⊗_i ℓ_(σ_i)^J,   route = ℓ_φ^(long − short + 1),   toll = Δ^(m+B).

For a module M on D_m and a side b, the *signal module* is M|_(K_(b,m,B)) ⊗ (toll ⊗ route pulled back
to K_(b,m,B)); M *fades* for a line bundle F on C if for both sides the signal module twisted by the
pullback of F⁻¹ has no nonzero global section. M is *ready* if M and both M|_(K_(b,m,B)) are
torsion-free over C (3.2), M ⊗ moving(ℓ_φ) is acyclic, and M fades for φline and for σline. The
*outbound* code is code_(φ,long)(M), and the *inbound* codes are inbound_i = code_(σ_i,J)(M).

**Checks.**

- *Why padding ends in + 2.* With κ = 0 and ε = 1, short = padding; the fading degree of 8.4 is
  (m + B)·deg Δ − short + 1 with deg Δ = 0, which is negative only if short ≥ 2. With + 1 in place of
  + 2, short = 1 and the degree is 0, not < −m·deg Δ = 0.
- *The codimension budget.* short·r·Σ_(i<m)(d(s − i) + q.c) ≤ short·r·m·(d·s + q.c) ≤ long·r, as
  long = short·(m·(d·s + q.c) + 1); the last step is strict exactly when r ≥ 1 (short ≥ 2, as ε ≥ 1),
  and for r = 0 all three terms are 0. The weak bound is the one used in 8.3.

Locator: OAI26lib, JetCompression/SheafCodes/Interpolate.lean (padding, J, long, short, φline,
σline, route, fading, readiness, the outbound and inbound codes), with
JetCompression/SheafCodes/Cuts.lean, JetCompression/SheafCodes/Marker.lean and
JetCompression/SheafCodes/Signal.lean.
Status: definitions.

*Needs:* §§3.2, 4.3 and 8.1; TwistedBundlesAndHermitianPencilsPartIII §§20.2, 20.3 and 20.4;
RankTestsAndBlockApproximationPartII 3.1.

### 8.3 Interpolation along the base

Keep the notation of 8.2. Prove:

- (i) if M is ready and, for some r, every code_(φ,j)(M) (j ≥ 1) is good of rank j·r, then outbound
  agrees with Π_i inbound_i at rank long·r (RankTestsAndBlockApproximationPartII §3.4(b)), through
  S′ = Γ(D_m, M ⊗ moving(route)), f = deliver_(φ,long) and g = (deliver_(σ_i,J))_i;
- (ii) if moreover Extract(k) holds (Conventions (v)), x is an extractor for k and q, K a
  repertoire, every inbound_i is good of rank J·r and App(K, v, x(inbound_i)) for all i, then
  App(K, v + 2/N, x(outbound)), N = q.N.

Route (T2, in the order of the formal library). (1) *Codimension.* For (j, ξ) = (long, route) and
(short, ℓ_φ), multiplication by t_φ^j gives exact sequences
0 → M ⊗ moving(ℓ_φ^(1−short)) → M ⊗ moving(ξ) → (ι_j)_*(slice ⊗ H^s) → 0: t_φ^j is a nonzerodivisor
on M by torsion-freeness and cuts out the image of C_(j,m) (clause (restriction) of
SchemeAndStackFoundations §2.26). The middle term of the second
sequence is acyclic, so H¹ of the common kernel has dimension at most that of the sections of
code_(φ,short)(M), at most short·r·Σ_(i<m)(d(s − i) + q.c) ≤ long·r (8.2, Checks), and the cokernel of
deliver_(φ,long) injects into that H¹ (SchemeAndStackFoundations §2.6). (2) *Relations.* For
(u_ab)_(a<m, b<B) in S′ and a site σ of side b, the signal Σ_(a,b) mark_σ^(m+B)·(δx)^a·t_σ^b·u_ab
restricted to K_(b,m,B) is a global section of the signal module: mark_σ^(m+B) is a section of
π^*toll, as H ⊗ H_x⁻¹ ≅ π^*Δ, δx is x before dilation, and powers of H are read through z on the
corner, which lies in U_z. On a jet, where δ = 1, the corner of the jet is the disjoint union of the
neighbourhoods of the d marked sections of side b; mark_σ is a unit near the section of σ and
vanishes near the others, whose ideal is (x, a_b), as (x, a_b)^(m+B−1) ⊆ (x^m, a_b^B). So the
relation Σ x^a t^b ev_σ(deliver u_ab) = 0 holds exactly when the pulled-back signal vanishes, that is
when the signal is divisible by t_E^j at every point of the corner. (3) *Detection.* A section of the
signal module divisible at every point by the pullback of a section z_F of F that is a nonzerodivisor
at every point of C is 0 when M fades for F and is torsion-free on the corner; take F = φline,
z_F = t_φ^long, and F = σline, z_F = Π_i t_(σ_i)^J (divisibility by each factor gives it for the
product, the points of the σ_i being distinct). So a relation holds at outbound exactly when the signal
is 0, exactly when it holds at every inbound_i, that is in the product. (ii) Π_i inbound_i is good of
rank ε·J·r = long·r (clause (iii) of Extract(k), RankTestsAndBlockApproximationPartII §4.3), and
App of its extracted tuple holds with error v + 1/N (property (product) and
RankTestsAndBlockApproximation §1.3); (agree), with the symmetry of nearness, gives v + 2/N.

**Checks.**

- *A one-sided bound.* Agreement asks dim S_A ≤ dim f(S′) + long·r for the outbound sections S_A,
  which the codimension step gives; no bound on the kernel of f is needed, and none holds in general.
- *The witness is not a morphism.* (ii) uses (agree) with the interpolation as witness; outbound and
  the product need not be related by any morphism of codes.

Locator: OAI26lib, JetCompression/SheafCodes/Interpolate.lean, JetCompression/SheafCodes/Signal.lean
and JetCompression/SheafCodes/Tube.lean.
Status: T2, (ii) given the extraction statement; proved in the collection's Lean development.

*Needs:* §§4.2, 4.3, 6.1, 8.1 and 8.2; RankTestsAndBlockApproximationPartII 3.4,
RankTestsAndBlockApproximationPartII 3.5 and RankTestsAndBlockApproximationPartII 4.3;
RankTestsAndBlockApproximation §§1.2 and 1.3; SchemeAndStackFoundations §§2.6 and 2.26.

### 8.4 Readiness after large Frobenius

Keep the notation of 8.2, with k algebraically closed of characteristic p > 0, and suppose the
dilation laws hold for L (3.2). Prove: for every vector bundle E on the D of L, for all large e, for
every vector bundle M on D_(m p^e) with M|_D ≅ E, (Fr_(e,m))_*M is ready.

Route (T1). (regular) and (corner) give torsion-freeness. (positive), with s > m and A = ℓ_φ of
degree 1, gives the acyclicity. φline and σline have degree long, and for F of degree long,
deg(F⁻¹ ⊗ toll ⊗ route) = (m + B)·deg Δ − short + 1 < −m·deg Δ, since deg Δ ≤ κ·ε gives
(2m + B)·deg Δ + 1 < ε·padding; (negative) with A = F⁻¹ ⊗ toll ⊗ route then gives fading. The finitely
many thresholds in e are taken together.

**Checks.**

- With deg Δ = 0 (the constant dilated family), the fading degree is 1 − short ≤ −1 < 0.

Locator: OAI26lib, JetCompression/SheafCodes/Vanishing.lean.
Status: T1 given the dilation laws; proved in the collection's Lean development.

*Needs:* §§3.2 and 8.2; TwistedBundlesAndHermitianPencilsPartIII §20.4; SchemeAndStackFoundations
§3.3.

### 9.1 Stability along jets

Let k be algebraically closed of characteristic p > 0; let L be a dilated family of degree d over k,
q a setup, E an evaluation of L at a path R of a panel V supporting (q, 3), G a calm twisted bundle
of index [r], r ≥ 1, on L.X, and G_V its pullback along the fibre map V.X → L.X. Suppose the push
laws hold for V and Extract(k) holds (Conventions (v)). Prove: for all large e, code_V(pushed(G_V,
e, m)) is good of rank r·p^(2e); for every j ≥ 1, code_(E,j)(pushed_L(G, e)) is good of rank
j·r·p^(3e); and Iter(code_V(pushed(G_V, e, m)), j·p^e, code_(E,j)(pushed_L(G, e))).

Route (T1). G_V is calm, flags pulling back, so 7.1 and 5.3 give the first clause.
slice_(E,j)(pushed_L(G, e)) ≅ (Fr_(e,j,m))_* of the module of G pulled back to C_(j p^e, m p^e) (8.1),
an iterated extension of j·p^e copies of the direct image of pushed(G_V, e, m) (the clause (Frobenius
layers) of the push laws); 6.2 concludes, with clause (iv) of Extract(k)
(RankTestsAndBlockApproximationPartII §4.4) for the rank j·p^e·r·p^(2e).

Locator: OAI26lib, JetCompression/Boundary.lean (the push and iterated-extension ingredients) and
JetCompression/Synthesis.lean (Stable, stable).
Status: T1 given the extraction statement and the cited sections; proved in the collection's Lean
development.

*Needs:* §§3.1, 5.3, 6.2, 7.1 and 8.1; RankTestsAndBlockApproximationPartII 4.4.

### 9.2 Covering of slices

In the situation of 9.1, suppose moreover that G has charge g with g^n = 1, n prime to p, and that
jet templates on C_(j,m) of R sample at n the pullback of g to V.X. Prove: for all large e with
p^e ≡ 1 mod n, the templates cover slice_(E,j)(pushed_L(G, e)) with multiplicity r·p^(3e).

Route (T1). Sampling applied to G_V, with g′ and G′ the pullbacks of g and G to the jet X_(j p^e),
which restrict to the pullbacks to V.X, ι_j extending the fibre map. G′ has neutral restriction to
C_(j p^e, m p^e), as sampling asks: G is calm, so its restriction to the D_(m p^e) of L is neutral,
ι_(j p^e) maps C_(j p^e, m p^e) into that D_(m p^e), and the pullback of a neutral bundle is neutral,
with module the pullback of its module (RankGapsOnThickCrosses §2.3). Then 8.1, covering being kept by
isomorphism.

Locator: OAI26lib, JetCompression/Synthesis.lean.
Status: T1; proved in the collection's Lean development.

*Needs:* §§2.3 and 8.1; TwistedBundlesAndHermitianPencilsPartIII §20.3; RankGapsOnThickCrosses §2.3.

### 9.3 Fibre codes

Let D be deformation data for a panel U, with ν : U.X → A.X, and q a setup. Prove: for M on A's
D_(m p^e) and N on U's D_(m p^e) with ν^*M ≅ N, there is a morphism
code_A((Fr_(e,m))_*M) → code_U((Fr_(e,m))_*N) with bijective corner maps.

Route (T2). ν commutes with the Frobenius maps, and ν⁻¹(D^A_m) = D^U_m (ν^*x_A = x_U), a cartesian
square. The marked points of U map to those of A (ν^*F_A = F_U with marks, and the marks separate the
marked points of a side). The direct images along the Frobenius maps have at a mark the stalk
upstairs, the absolute Frobenius being a homeomorphism (SchemeAndStackFoundations §0.29), and ν is
bijective on local rings at the marks (TwistedBundlesAndHermitianPencilsPartIII §24.1), hence on
those of D^U_(m p^e) → D^A_(m p^e), the quotients by x_U^(m p^e) and x_A^(m p^e). So the stalk map
M_(ν(p)) → (ν^*M)_p ≅ N_p, semilinear along that bijection, is bijective at every mark p, and so is
the stalk map of the direct images; 4.2(iii) concludes, H^s pulling back to H^s.

Locator: OAI26lib, JetCompression/Project.lean.
Status: T2; proved in the collection's Lean development.

*Needs:* §§4.2 and 4.3; TwistedBundlesAndHermitianPencilsPartIII §24.1; SchemeAndStackFoundations
§0.29; RankGapsOnThickCrosses §1.2.

### 9.4 Reach

Let k be algebraically closed of characteristic p > 0 with PushGood(k), DilateVanish(k) and
Extract(k); let U, D and n be as in 7.3, with a packet (L, (φ; σ_1, …, σ_ε), r, G_i, g_i) of D at n;
q a setup; J and long as in 8.2. Let U, A and S support (q, 3), S support (q, c), T be jet templates
on C_(J,m) of R_S with allowance c, x an extractor for k and q, and i < n with T sampling at n the
pullback of g_i along every σ_s. Prove: for all large e with p^e ≡ 1 mod n, code_U(pushed(GU_i, e,
m)) is good of rank r·p^(2e) and App(repertoire of T, 9/N, x(code_U(pushed(GU_i, e, m)))), N = q.N.

Route (T1). For e beyond the finitely many thresholds, with M = pushed_L(G_i, e): code_U is good
(7.1, 5.3); M is ready (8.4, with E the module of G_i|_D); 9.1 at φ (V = A) and at every σ_s (V = S);
9.2 at every σ_s. Each inbound_s is good of rank J·r·p^(3e) and covered with multiplicity r·p^(3e):
error 5/N (6.3(ii)); outbound: 7/N (8.3(ii)); descent along
Iter(code_A(pushed(G_A, e, m)), long·p^e, outbound): 8/N (property (descent)); the morphism of 9.3,
site-injective between codes good of rank r·p^(2e): 9/N (RankTestsAndBlockApproximationPartII
§6.5(a)).

Locator: OAI26lib, JetCompression/Synthesis.lean.
Status: T1 given the extraction statement and the cited sections; proved in the collection's Lean
development.

*Needs:* §§3.1, 3.2, 5.3, 6.3, 7.1, 7.3, 8.3, 8.4, 9.1, 9.2 and 9.3;
RankTestsAndBlockApproximationPartII 3.5 and RankTestsAndBlockApproximationPartII 6.5.

### 9.5 Synthesis

Keep k, U, D, n and the packet of 9.4, with PushGood(k), DilateVanish(k) and Extract(k); let x be an
extractor.
For c ∈ ℤ put overhead(D, c) = cost_U(3) + cost_A(3) + cost_S(3) + cost_S(c), with cost_V of 5.2 for
the panel V, and for A ∈ ℕ and a setup q put ceiling(D, A, q) = a·(J·a·P²) with a = (J + m)^A; in the
ceiling and in abundance, A is the exponent of 2.4, not the panel A of D, which enters through cost_A
only. Prove: if (R_S, L_•) is abundant with (c, A) (2.4) and overhead(D, c) ≤ q.c, there is one
repertoire K on Λ_(d,h,l) of size ≤ ceiling(D, A, q) such that for infinitely many e, for every
i < n, code_U(pushed(GU_i, e, m)) is good of rank r·p^(2e) and
App(K, 9/N, x(code_U(pushed(GU_i, e, m)))).

Route (T1). Abundance for the finite family of the pullbacks of the g_i along the σ_s, admissible by
7.3, gives jet templates T on C_(J,m) with limit (J + m)^A; overhead(D, c) ≤ q.c and 5.2 give the four
supports; 6.3(i) the size. The multiples e of Euler's totient of n, infinitely many, have
p^e ≡ 1 mod n (Mathlib `Nat.ModEq.pow_totient`), and all large ones satisfy 9.4 for every i.

**Checks.**

- *The ceiling.* With J = 1, m = 1, A = 1 and P = 1 (outside any setup, for the arithmetic), a = 2
  and the ceiling is 2·(1·2·1) = 4 = λ·(j·λ·P²) for λ = 2, j = 1, as in 6.3(i).

Locator: OAI26lib, JetCompression/Synthesis.lean and JetCompression/Project.lean.
Status: T1 given the extraction statement and the cited sections; proved in the collection's Lean
development.

*Needs:* §§2.4, 5.2, 6.3, 7.3 and 9.4; Mathlib `Nat.ModEq.pow_totient`.

### Examples

- For n = 1 a packet has one carrier GU_0 of charge 1, and synthesis needs templates sampling 1
  only (7.3, 9.5).
- For a travel with κ = 0 and ε = 1 of a dilated family with deg Δ = 0, padding = 2, short = 2,
  J = long = 2·(m·(d·s + q.c) + 1), and the fading degree of 8.4 is −1 (8.2, 8.4).

### Dependencies
7.1 uses §§1.1 and 3.1, RankGapsOnThickCrosses §§2.3 and 2.8, SchemeAndStackFoundations §0.29 with
the section of SchemeAndStackFoundations Layer 0 on Frobenius. 7.2 uses §7.5. 7.3 uses §§2.2 and
7.1, TwistedBundlesAndHermitianPencilsPartIII §§20.2, 20.4 and 24.1 and RankGapsOnThickCrosses
§2.3. 7.4 uses §§0.2, 0.3, 7.3 and 7.5, TwistedBundlesAndHermitianPencilsPartIII §§20.2, 20.4, 24.1
and 24.2 and TwistedBundlesAndHermitianPencils §§4.3 and 4.4.
7.5 uses §0.5, PurityForFlatCohomology §§7.10 and 7.16, HeightsRationalPointsAndObstructions §2.30,
AlgebraicModuliForArithmeticGeometry §4.3 and
RankGapsOnThickCrosses §2.3. 8.1 uses §§4.3 and 7.1, TwistedBundlesAndHermitianPencilsPartIII
§§20.1, 20.2 and 20.3 and the section of SchemeAndStackFoundations Layer 0 on Frobenius. 8.2 uses
§§3.2, 4.3 and 8.1, TwistedBundlesAndHermitianPencilsPartIII §§20.2, 20.3 and 20.4 and
RankTestsAndBlockApproximationPartII 3.1. 8.3 uses §§4.2, 4.3, 6.1, 8.1 and 8.2,
RankTestsAndBlockApproximationPartII 3.4, RankTestsAndBlockApproximationPartII 3.5 and
RankTestsAndBlockApproximationPartII 4.3, RankTestsAndBlockApproximation §§1.2 and 1.3,
SchemeAndStackFoundations §§2.6 and 2.26. 8.4 uses §§3.2 and 8.2,
TwistedBundlesAndHermitianPencilsPartIII §20.4 and SchemeAndStackFoundations §3.3. 9.1 uses §§3.1,
5.3, 6.2, 7.1 and 8.1 and RankTestsAndBlockApproximationPartII 4.4. 9.2 uses §§2.3 and 8.1,
TwistedBundlesAndHermitianPencilsPartIII §20.3 and RankGapsOnThickCrosses §2.3. 9.3 uses §§4.2 and
4.3, TwistedBundlesAndHermitianPencilsPartIII §24.1, SchemeAndStackFoundations §0.29 and
RankGapsOnThickCrosses §1.2. 9.4 uses §§3.1, 3.2, 5.3, 6.3, 7.1, 7.3, 8.3, 8.4 and 9.1–9.3 and
RankTestsAndBlockApproximationPartII 3.5 and RankTestsAndBlockApproximationPartII 6.5. 9.5 uses
§§2.4, 5.2, 6.3, 7.3 and 9.4.
## Layer 4: output and compression

An extracted tuple of a good code of a Frobenius push is read back, after a last Frobenius, as
letters framing the push, read as a module, with the frames of RankGapsOnThickCrossesPartII; on a
panel with smooth total space these are the hits of RankGapsOnThickCrossesPartII. With the
parameters of a request this proves the compression statement from the four named statements.

### 10.1 Channels and models

Let R be a ring with a ring map α : k → R, x, t ∈ R, M an R-module, (J, x, t) a corner
(RankTestsAndBlockApproximationPartII §2.1), σ an automorphism of k, l ∈ ℕ and P ≥ 1. A *channel*
(σ, l, P) from M to J is an additive surjection read : M → J with read(v) = 0 only for v ∈ t^l·M,
read(α(c)·v) = σ(c)·read(v) for c ∈ k, and read(x^a t^b v) = x^(aP) t^(bP)·read(v). Let U be a panel
over k, q a setup with h = q.h and l = q.l. A code A′ is *modelled* on a module N on D_h with σ if
there are a map lift : S_(A′) → Γ(D_h, N) and, at every site, a channel (σ, l, P) from the stalk of
N at its marked point, with x and the site's axis, to the corner of A′ there, with
read(germ of lift(v)) = ev(v).

**Checks.**

- *The identity channel.* For P = 1 and σ = id, the quotient map M → M/t^l M is a channel (id, l, 1)
  to the corner M/t^l M with the actions of x and t; its kernel is exactly t^l M.
- A channel to a corner J ≠ 0 is not k-linear unless σ = id: some v has read(v) ≠ 0, by
  surjectivity, and for c with σ(c) ≠ c, read(c·v) = σ(c)·read(v) ≠ c·read(v). For k = 𝔽_4, P = 2
  and σ the Frobenius, read(ω·v) = ω²·read(v) ≠ ω·read(v). For M = J = 0 the zero map is a channel
  and is k-linear for every σ.

Locator: OAI26lib, JetCompression/Channel.lean.
Status: definitions.

*Needs:* RankTestsAndBlockApproximationPartII 2.1 and RankTestsAndBlockApproximationPartII 3.2;
RankGapsOnThickCrosses §1.2.

### 10.2 Section transitions

Let U be a panel of degree d over k, h ≥ 1, l ∈ ℕ, N a vector bundle on D_h and I a finite set.
Families H, V : I → Γ(D_h, N) and letters T : Λ_(d,h,l) → I × I matrices over k
(RankGapsOnThickCrossesPartII §15.2) form a *section transition* if the germs of H span the stalk at
every W-mark and those of V at every Y-mark, T(i, a, b) = 0 for a + b < h, and at the mark (Y, i),
for every j ∈ I,

    H_j − Σ_(a<h, b<l) x^a y^b · Σ_(j′) T(i, a, b)_(j′j) · V_(j′)  ∈  y^l · (stalk of N).

**Checks.**

- For h ≤ l the vanishing condition kills h(h + 1)/2 positions (a, b) for each i, as in
  RankGapsOnThickCrossesPartII §15.2, Checks.

Locator: OAI26lib, JetCompression/Reify.lean.
Status: definition.

*Needs:* RankGapsOnThickCrosses §1.2; RankGapsOnThickCrossesPartII §15.2.

### 10.3 Reading frames

Let U be a panel of degree d over k of characteristic p > 0, q a setup with h = q.h and l = q.l.
Prove:

- (i) if a code A′ is modelled on a vector bundle N with σ, frames a tuple τ
  (RankTestsAndBlockApproximationPartII §3.4(a)), and dim τ = #I, there are a section transition
  (T, H, V) for N indexed by I and an isomorphism of τ with the tuple of the matrices σ(T(λ));
- (ii) if E is a neutral twisted bundle of index I on D_h and (T, H, V) is a section transition for
  the vector bundle of E ⊗ H_h^(h+6), then E is framed by T (RankGapsOnThickCrossesPartII §15.2);
- (iii) if P = p^a, then (Fr_(a,h))_*(Fr_(e,m))_*Q ≅ (Fr_(e+a,h))_*Q for every module Q on
  D_(m p^e) = D_(h p^(e+a)), so (Fr_(a,h))_*pushed(G, e, m) ≅ pushed(G, e + a, h) for every G whose
  restriction to D_(m p^e) is neutral, the two sides being defined together (7.1); if moreover
  σ(c) = c^P for all c ∈ k, then for every M on D_m and N ≅ (Fr_(a,h))_*M ⊗ H_h^(h+6), code_U(M) is
  modelled on N with σ.

Route. (i) T1: take a basis (β_j)_(j∈I) of τ, T(λ) = σ⁻¹ of the matrix of op_τ(λ), and H_j, V_j the
lifts of the frame sections of β_j. Spanning: the reads of the germs of the H_j span the corner modulo
tail_P (framing); a germ whose read lies in tail_P = read(x·N_p + t·N_p) lies in 𝔪·N_p (the kernel
clause, with x, t non-units and l ≥ 1); Nakayama's lemma on the finite stalk (Mathlib
`Submodule.le_of_le_smul_of_le_jacobson`). Expansion: the frame identity at Y_i carried by the
scalar and monomial rules, and the kernel clause. (ii) T2: the coordinate columns of H and V at
geometric points (RankGapsOnThickCrosses §2.3(i)) are sections of E ⊗ H^(h+6), invertible at the
geometric points centred at the marks by spanning, and y^l divides H − V·Tr_i(T) there.
(iii) T2: Fr_(a,h) ∘ Fr_(e,m) = Fr_(e+a,h) (Conventions (iii), m = h·p^a), and direct images
compose; Fr_(a,h)^*H_h = H_m^P and
s = (h + 6)·P give (Fr_(a,h))_*M ⊗ H_h^(h+6) ≅ (Fr_(a,h))_*(M ⊗ H_m^s) by the projection formula (Tau
Ceti `AlgebraicGeometry.Scheme.Hom.pushforwardTensorPullbackIso`), with the same sections; at a mark
the stalk of the direct image is the stalk upstairs with x and t acting as x^P and t^P and scalars
through c ↦ c^P, so its quotient by t^l is the corner modulo t^(lP) = t^B: a channel.

**Checks.**

- *Dimensions match.* For the code of a calm G of index [r] pushed at e, framing gives a tuple of
  dimension r·p^(2e)·P² = r·p^(2(e+a)), which is #M for the hits through modules of 10.4 at e + a, and
  for the pushes of RankGapsOnThickCrossesPartII §15.2 at e + a over a perfect field.

Locator: OAI26lib, JetCompression/Reify.lean, JetCompression/Coordinates.lean and
JetCompression/Channel.lean.
Status: (i) T1; (ii), (iii) T2; proved in the collection's Lean development.

*Needs:* §§4.3, 7.1, 10.1 and 10.2; RankTestsAndBlockApproximationPartII 3.4;
RankTestsAndBlockApproximation §1.1; RankGapsOnThickCrosses §2.3; RankGapsOnThickCrossesPartII
§15.2; SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and
fibres); Tau Ceti `AlgebraicGeometry.Scheme.Hom.pushforwardTensorPullbackIso`; Mathlib
`Submodule.le_of_le_smul_of_le_jacobson`.

### 10.4 The output

Let k be a field of characteristic p > 0, U a panel of degree d over k, h ≥ 1, l ∈ ℕ, C a repertoire
on Λ_(d,h,l), N ≥ 1, σ a ring automorphism of k, e ∈ ℕ and G a twisted bundle of index [r] on X = U.X
whose restriction to D_(h p^e) is neutral. Define: G is *hit through modules* by (h, N, C, σ, e) if,
for every finite M with #M = r·p^(2e) and every neutral twisted bundle E of index M on D_h whose
vector bundle V(E) is isomorphic to pushed(G, e, h) (7.1), some letters T frame E
(RankGapsOnThickCrossesPartII §15.2) and the tuple λ ↦ σ(T(λ)) is approximable over C with error 1/N
(RankTestsAndBlockApproximation §1.3). A family (G_i) of calm twisted bundles of index [r] on X is
*compressed through modules of degree c* if, for all h ≥ 1, l ≥ d(h + 6) and N ≥ 1, there are
infinitely many e for each of which one σ and one repertoire C of size ≤ (h + l + N)^c make every G_i
hit through modules by (h, N, C, σ, e). These are the hits and compressed families of the formal
library, read for bundles with neutral restriction (Conventions (iv)). Nothing asks pushed(G, e, h)
to be locally free of rank r·p^(2e); when it is not, no E exists and the hit asks nothing.

Now let k be perfect, q a setup with h = q.h and l = q.l, P = p^a, σ the automorphism c ↦ c^P of k,
x an extractor for k and q, G a twisted bundle of index [r] on X whose restriction to D_(m p^e) is
neutral, K a repertoire on Λ_(d,h,l) and N ≥ 1 any integer (not q.N). Prove: if
code_U(pushed(G, e, m)) is good of rank r·p^(2e) and App(K, 1/N, x(code_U(pushed(G, e, m)))), then G is
hit through modules by (h, N, K, σ, e + a).

Route (T1, given 10.3). D_(m p^e) = D_(h p^(e+a)), as m = h·p^a, so G has neutral restriction there.
Let #M = r·p^(2(e+a)) and let E be neutral of index M on D_h with
V(E) ≅ pushed(G, e + a, h) ≅ (Fr_(a,h))_*pushed(G, e, m) (10.3(iii)). Then 10.3(iii) models
code_U(pushed(G, e, m)) on the vector bundle of E ⊗ H^(h+6). x frames its tuple, of dimension
r·p^(2e)·P² = #M (properties (frames) and (dim)); 10.3(i)–(ii) give letters T framing E and an
isomorphism of tuples, along which App passes (RankTestsAndBlockApproximation §1.3).

**Checks.**

- *Perfectness enters the size of M.* Over k = K(s), K perfect of characteristic 2 and s
  transcendental over K, on a panel with U.X smooth over k, the direct image along Fr_(1,h) of a
  bundle of rank r has rank 8r (RankGapsOnThickCrossesPartII §15.2, Checks: ρ_1 = 8), so for r ≥ 1 no
  neutral E of index of size r·p² = 4r has it as vector bundle, and every hit through modules at e = 1
  holds with no condition; for r = 0 both sizes are 0. Over a perfect field the two sizes agree (10.5).

Locator: OAI26lib, JetCompression/Output.lean (Panel.output) and JetCompression/Spec.lean
(HitsCarrier, Compressed).
Status: definitions, and T1 given the cited sections; proved in the collection's Lean development.

*Needs:* §§7.1 and 10.3; RankTestsAndBlockApproximationPartII 3.5; RankTestsAndBlockApproximation
§§1.1 and 1.3; RankGapsOnThickCrossesPartII §15.2; RankGapsOnThickCrosses §2.3.

### 10.5 Hits on smooth panels

Let k be a perfect field of characteristic p > 0 and U a panel of degree d over k with U.X smooth over
k. Prove: for every calm twisted bundle G of index [r] on X and all h, N, C, σ and e as in 10.4, G is
hit through modules by (h, N, C, σ, e) (10.4) if and only if G is hit by (h, N, C, σ, e)
(RankGapsOnThickCrossesPartII §15.2). Hence a family of calm twisted bundles of index [r] on X is
compressed through modules of degree c if and only if it is compressed of degree c
(RankGapsOnThickCrossesPartII §15.2), and under the hypotheses of 10.4 with U.X smooth and G calm, G
is hit by (h, N, K, σ, e + a).

Route (T1). F_e = Fr_(e,h) is finite and flat of rank ρ_e = p^(2e), k being perfect and π smooth
(RankGapsOnThickCrossesPartII §15.2, the route of the Frobenius rank), so #M = r·p^(2e) = r·ρ_e on
both sides. A push of G|_(D_(h p^e)) of index M along F_e is a neutral twisted bundle of index M whose
vector bundle is (F_e)_*V(G|_(D_(h p^e))) = pushed(G, e, h) (RankGapsOnThickCrossesPartII,
Conventions, and §15.1(iii)), and one of each index M of that size exists
(RankGapsOnThickCrossesPartII §15.2). Conversely, a neutral E of index M with V(E) ≅ pushed(G, e, h)
has the vector bundle of such a push F; every morphism V(F) → V(E) comes from a unique morphism
F → E (RankGapsOnThickCrosses §2.3(i)), so E ≅ F, E has the class of F, and E is a push. So both
conditions quantify over the same bundles E and ask the same of each; the statement on families
follows clause by clause, and the last sentence is 10.4.

**Checks.**

- *Smoothness is used.* RankGapsOnThickCrossesPartII §15.2 defines pushes along F_e, hence hits,
  only for panels with π smooth, where F_e is finite and flat; hits through modules are defined on
  every panel, and the two are compared only where both are defined.

Locator: no formal counterpart (the formal library states only the hits through modules); derived
from 10.4 and RankGapsOnThickCrossesPartII §§15.1 and 15.2.
Status: T1 given the cited sections.

*Needs:* §§7.1 and 10.4; RankGapsOnThickCrossesPartII §§15.1 and 15.2; RankGapsOnThickCrosses §2.3.

### 11.1 Requests and parameters

For d ≥ 2, a *request* is (h, l, N) with h ≥ 1, l ≥ d(h + 6) and N ≥ 1; its size is h + l + N. For
c ∈ ℕ and a prime p put target = (2ch + 2)(1 + dhl)·9N and setup(p, c) = (c, h, l, 9N, b) with
b = p^(⌊log_p target⌋ + 1) (Mathlib `Nat.log`). Prove:

- (i) setup(p, c) is a setup (RankTestsAndBlockApproximationPartII §3.1), and P = b² is a power of p;
- (ii) for deformation data D of a panel of degree d (with its cost κ) and c, A ∈ ℕ, there is E ∈ ℕ with
  ceiling(D, A, setup(p, c)) ≤ size^E for every request.

Route (T1). (i) b > target (Mathlib `Nat.lt_pow_succ_log_self`), and P = p^(2(⌊log_p target⌋ + 1)).
(ii) h, l, N ≤ size; b ≤ p·target (Mathlib `Nat.pow_log_le_self`); P, m, B, s, J and the ceiling are
bounded by polynomials in the size with constants depending on (p, d, c, κ, A), and size ≥ 2 absorbs
the constants into the exponent.

**Checks.**

- *Computed setups.* For d = 2, c = 0, h = 1, l = 14 and N = 1: target = 2·29·9 = 522. For p = 2,
  ⌊log_2 522⌋ = 9 and b = 2^10 = 1024 > 522; for p = 3, ⌊log_3 522⌋ = 5 and b = 3^6 = 729 > 522.
- *The + 1 is needed.* b = p^(⌊log_p target⌋) gives 512 < 522 for p = 2, which is no setup.
- A request has size at least 1 + 14 + 1 = 16 for d = 2, so size ≥ 2 always holds.

Locator: OAI26lib, JetCompression/Proof.lean (Request, Request.size, Request.target, Request.setup,
Request.exists_pow, Request.polynomial).
Status: T1; proved in the collection's Lean development.

*Needs:* §9.5; RankTestsAndBlockApproximationPartII 3.1; Mathlib `Nat.log`,
`Nat.lt_pow_succ_log_self`, `Nat.pow_log_le_self`.

### 12.1 The compression statement

*The compression statement Comp(k)*, for k algebraically closed of characteristic p > 0: for every
panel U of degree d over k and all deformation data D for U (TwistedBundlesAndHermitianPencilsPartIII
§24.1), there is A ∈ ℕ such that for every n ≥ 1 prime to p with D sufficient at n
(TwistedBundlesAndHermitianPencilsPartIII §24.2), every root datum z of order n on Spec k and every
curve-zero α ∈ H²(U.X, D_U; ℤ/n), there are g ∈ Gerb(U.X) carrying the pair class c_D·α along z,
pulled back to U.X (0.3), r ≥ 1 and twisted bundles G_i (i < n) of index [r] on U.X with G_i of
charge g^i, the family (G_i) compressed through modules of degree A (10.4). A depends on (U, D) only.
The G_i are calm: g carries a pair class of (U.X, D_U), so it restricts to 1 on every D_m (0.3), and
the caution of RankGapsOnThickCrossesPartII §15.2 does not bear on them. *The geometric form of
Comp(k)* is the same statement for the panels U with U.X smooth over k, with the family (G_i)
compressed of degree A in the sense of RankGapsOnThickCrossesPartII §15.2.

Prove: Comp(k) implies its geometric form; and if Avail(k) (2.4), PushGood(k) (3.1), DilateVanish(k)
(3.2) and Extract(k) (Conventions (v)) hold, then Comp(k) holds.

Route (T1). The geometric form: the G_i are calm and k is perfect, so on a panel with U.X smooth
compression through modules of degree A is compression of degree A (10.5). The implication: 12.2
gives A for (U, D). For n, z and α as stated, 7.4 gives g carrying c_D·α and a packet of D at n whose
carriers have charge g^i; they are calm of index [r] (7.3, API), and 12.2 makes them compressed
through modules of degree A.

**Checks.**

- *A does not depend on n.* For n = 1 the statement asks one calm twisted bundle of charge 1
  compressed through modules of degree A; the same A serves every n.
- *The formal library's form for every k.* Its class asserts Comp(k), for every panel and
  with the compression of 10.4, for every algebraically closed field of prime characteristic, given its
  classes for the three named statements of Layer 1, the extraction statement and the common rank.

Locator: OAI26lib, JetCompression/Spec.lean (Compression, Compressed, HitsCarrier); the instance
compression in JetCompression/Proof.lean, and the closed term Carrier.Compression.functionBSD in
Assembly/TateSurface.lean, which is among the inputs of the formal library's exclusion term there.
Status: named statement, with the implication T1 given the four named statements and the cited
sections, proved in the collection's Lean development; the geometric form T1 given 10.5, with no
formal counterpart.

*Needs:* §§0.3, 2.4, 3.1, 3.2, 7.3, 7.4, 10.4, 10.5 and 12.2; RankGapsOnThickCrossesPartII §15.2;
TwistedBundlesAndHermitianPencilsPartIII §§24.1 and 24.2;
TwistedBundlesAndHermitianPencils §4.4.

### 12.2 Compression of packets

Let k be algebraically closed of characteristic p > 0 with Avail(k), PushGood(k), DilateVanish(k)
and Extract(k). Prove: for every panel U of degree d over k and all deformation data D for U, there is
A ∈ ℕ such that for every n and every packet of D at n, the carriers are compressed through modules
of degree A (10.4), and compressed of degree A (RankGapsOnThickCrossesPartII §15.2) when U.X is
smooth over k.

Route (T1). Availability for (S, R_S, L_•) — D gives R_S smooth of relative dimension 2, S.X and D_S
smooth, the L_j trivial along D_S — gives c ≥ 3 and A₀; 11.1(ii) for overhead(D, c) and A₀ gives A. For
a request (h, l, N): q = setup(p, overhead(D, c)), P = p^a (11.1(i)); k is perfect, so the a-th power
σ of Frobenius is an automorphism with σ(c) = c^P (Mathlib `iterateFrobeniusEquiv`); an extractor x
for k and q exists by clause (v) of Extract(k) (which RankTestsAndBlockApproximationPartII §6.4 proves
for every field with at least 2d elements, in particular for k, which is infinite); 9.5 gives K of
size ≤ ceiling ≤ (h + l + N)^A and infinitely many e with goodness and App(K, 9/(9N)) for every
carrier; 10.4 makes every carrier hit through modules by (h, N, K, σ, e + a), and 10.5 makes it hit
by (h, N, K, σ, e + a) when U.X is smooth.

**Checks.**

- *The error budget.* 5 (6.3(ii)) + 2 (8.3(ii)) + 1 (descent) + 1 (the fibre morphism) (9.4) = 9 steps
  of 1/N′ with N′ = q.N = 9N, so 9/N′ = 1/N, the error that 10.4 asks.
- *Uses of the extraction statement.* Clause (i), goodness from layers
  (RankTestsAndBlockApproximationPartII §4.1), in 5.3; clause (iv), iterated extensions
  (RankTestsAndBlockApproximationPartII §4.4), in 6.2, 6.3(ii) and 9.1; clause (iii), products (its
  §4.3), through copies in 6.3(ii) and in 8.3(ii); clause (v), an extractor (its §6.4), in 12.2. The
  properties of an extractor (its §3.5): (dim) in 6.3(i) and 10.4, (frames) in 10.4, (agree) in 8.3
  with the interpolation as witness and through site-injective morphisms in 6.3(ii) and 9.4, (product)
  in 6.3(ii) and 8.3, and (descent) in 6.3(ii) and 9.4. Clause (ii), extensions of two codes (its
  §4.2), is used only through (iv).

Locator: OAI26lib, JetCompression/Proof.lean (compressed).
Status: T1 given the four named statements and the cited sections, proved in the collection's Lean
development; the clause for U.X smooth T1 given 10.5.

*Needs:* §§2.4, 3.1, 3.2, 7.3, 9.5, 10.4, 10.5 and 11.1; RankGapsOnThickCrossesPartII §15.2;
TwistedBundlesAndHermitianPencilsPartIII §24.1; RankTestsAndBlockApproximationPartII 6.4;
Mathlib `iterateFrobeniusEquiv`.

### Examples

- For d = 2, c = 0 and the request (1, 14, 1), the setup over p = 3 has b = 729, P = 531441,
  m = 531441 and B = 14·531441 (11.1).
- A channel of the coarse form, P = p^a with σ the a-th power of Frobenius, reads the corner of the
  code on D_m as a corner on D_h modulo t^l (10.3(iii)).

### Dependencies
10.1 uses RankTestsAndBlockApproximationPartII 2.1 and RankTestsAndBlockApproximationPartII 3.2 and
RankGapsOnThickCrosses §1.2. 10.2 uses RankGapsOnThickCrosses §1.2 and RankGapsOnThickCrossesPartII
§15.2. 10.3 uses §§4.3, 7.1, 10.1 and 10.2, RankTestsAndBlockApproximationPartII 3.4,
RankTestsAndBlockApproximation §1.1, RankGapsOnThickCrosses §2.3, RankGapsOnThickCrossesPartII
§15.2, the section of SchemeAndStackFoundations Layer 0 on Frobenius, Tau Ceti and Mathlib. 10.4
uses §§7.1 and 10.3, RankTestsAndBlockApproximationPartII 3.5, RankTestsAndBlockApproximation §§1.1
and 1.3, RankGapsOnThickCrossesPartII §15.2 and RankGapsOnThickCrosses §2.3. 10.5 uses §§7.1 and
10.4, RankGapsOnThickCrossesPartII §§15.1 and 15.2 and RankGapsOnThickCrosses §2.3. 11.1 uses §9.5
and RankTestsAndBlockApproximationPartII 3.1. 12.1 uses §§0.3, 2.4, 3.1, 3.2, 7.3, 7.4, 10.4, 10.5
and 12.2, RankGapsOnThickCrossesPartII §15.2, TwistedBundlesAndHermitianPencilsPartIII §§24.1
and 24.2 and TwistedBundlesAndHermitianPencils §4.4. 12.2 uses §§2.4, 3.1, 3.2, 7.3, 9.5, 10.4,
10.5 and 11.1, RankGapsOnThickCrossesPartII §15.2, TwistedBundlesAndHermitianPencilsPartIII §24.1
and RankTestsAndBlockApproximationPartII 6.4.
## Downstream consumers

- TwistedBundlesAndHermitianPencils, Part V, a planned continuation of this series, is to prove the
  three named statements 2.4, 3.1 and 3.2, hence, with the extraction statement that
  RankTestsAndBlockApproximationPartII proves, the compression statement 12.1 with no hypothesis,
  and from it, the geometric deformation statement of TwistedBundlesAndHermitianPencilsPartIII §25.1
  and the bounded exponent of RankGapsOnThickCrossesPartII §15.3, the exclusion statement of
  TwistedBundlesAndHermitianPencils §4.5. It is planned to cite 0.3, 0.4, 0.7, 1.1, 1.2, 2.1–2.4,
  3.1, 3.2 and 12.1.
- RankGapsOnThickCrossesPartII §15.3 quantifies over compressed families, which the geometric form
  of 12.1 produces; it reaches this roadmap only through Part V.
- Any roadmap that needs classes and pair classes on the cochain model (Layer 0), the 𝔾_m-gerbe of a
  cochain gerbe (0.5), twisted bundles of a common rank (7.5), or codes of coherent modules at marked
  points (§§4–5), and the general sections this roadmap adds to its suppliers: twisted modules on
  𝔾_m-banded gerbes (HeightsRationalPointsAndObstructions §2.30), twisted sheaves of a common rank
  (PurityForFlatCohomology §7.16), layers of modules flat along a multiple divisor
  (SchemeAndStackFoundations §2.26), Riemann–Roch along a divisor with interpolation of germs
  (SchemeAndStackFoundations §3.9), and gerbes neutralised along a closed subscheme
  (EtaleCohomologyFoundations §F.9).

## Scope and ownership

This roadmap owns the classes carried by cochain gerbes and their pair classes, with the Kummer
reading of Brauer images and Chern classes, the boundary clauses and the generic-line vanishing
(0.1–0.4, 0.7); the 𝔾_m-gerbe of a cochain gerbe (0.5) and the comparison of pair classes with gerbes
neutralised along a closed subscheme (0.6). TwistedBundlesAndHermitianPencils places all of these
here, on the cochain model of RankGapsOnThickCrosses, and the texts of the series cite 0.1–0.4 as
"Part I §6(a)–(d)".
It owns flat, fit and good modules, iterated extensions and hits on jets (§1), jet templates,
admissibility and sampling with the three named statements (§§2–3), codes of sheaves at marked
points and their goodness (§§4–6), calm Frobenius pushes, packets and the common rank (§7), slices,
readiness and interpolation (§8), stability, reach and synthesis (§9), channels, section transitions,
the output, hits and compression through modules and their comparison with the hits of
RankGapsOnThickCrossesPartII on smooth panels (§10), requests (§11) and the compression statement
with its geometric form (§12).

It leaves:

- *TwistedBundlesAndHermitianPencils.* Root data and c₁ (Conventions (iii), §1.1), injectivity at the
  generic point (§3.1), pairs and relative groups (§4.3), curve-zero classes (§4.4) and the exclusion
  statement (§4.5), cited above.
- *TwistedBundlesAndHermitianPencilsPartII.* Line bundles trivial along a closed subscheme
  (Conventions (i)).
- *TwistedBundlesAndHermitianPencilsPartIII.* Paths and jets (§20.1), dilated families (§20.2),
  evaluations (§20.3), travels (§20.4), deformation data (§24.1), sufficiency (§24.2) and the geometric
  deformation statement (§25.1).
- *TwistedBundlesAndHermitianPencils, Part V*, the planned continuation: the routes of the three named
  statements of Layer 1, the unconditional compression statement and the instance of the exclusion
  statement. No statement here asserts any of them.
- *RankGapsOnThickCrosses.* Flags, panels and marked points (§§1.1–1.2); the cochain rings, twisted
  lines, curvature, Gerb(X), generic lines, twisted bundles, charge, neutrality and V(A) (§§2.1–2.3);
  direct images of classes (§2.5); the μ_n bridge (§2.7); lifting of roots and calm bundles (§2.8); the
  étale base-change package (Conventions (iii)).
- *RankGapsOnThickCrossesPartII.* Pushes along finite flat maps (§15.1); letters, frames, framing, hits
  and compressed families with their caution (§15.2); bounded exponent (§15.3).
- *RankTestsAndBlockApproximation* (§§1.1–1.3) and *RankTestsAndBlockApproximationPartII* (§§2.1,
  3.1–3.5, 4.1–4.4, 6.4–6.5): tuples, repertoires, nearness and approximability; corners, setups,
  codes, goodness, extractors, and the proof of the extraction statement, which is a hypothesis here
  (Conventions (v)).
- *The libraries.* Nakayama's lemma, Euler's theorem, perfect fields and their Frobenius
  automorphisms, the logarithm of naturals, the exact sequences of reduction modulo a regular element
  (Mathlib); quasi-coherent cohomology, affine direct images with their base change and projection
  formula, invertible sheaves and ampleness (Tau Ceti). They are listed under the supplier contracts
  below.

Five general statements that the routes use belong to suppliers, each in the generality of its
supplier, as a section at the end of one of its layers; their contracts are listed under the supplier
contracts below: HeightsRationalPointsAndObstructions §2.30, at the end of its Layer 2 (twisted
modules on 𝔾_m-banded gerbes over any scheme, the tautological module of a splitting gerbe);
PurityForFlatCohomology §7.16, at the end of its Layer 7 (twisted sheaves of a common rank on
𝔾_m-gerbes with torsion classes over a scheme with an ample invertible sheaf);
SchemeAndStackFoundations §2.26, at the end of its Layer 2 (layers of modules flat along a multiple
divisor and the restriction sequence of a regular section), and SchemeAndStackFoundations §3.9, at the
end of its Layer 3 (Riemann–Roch along a divisor with interpolation of germs); and
EtaleCohomologyFoundations §F.9, at the end of its Layer EC.3 (gerbes neutralised along a closed
subscheme, classified by the relative group H²(X, j_!j^*A)). TwistedBundlesAndHermitianPencils names
AlgebraicModuliForArithmeticGeometry, beside its gerbes, as the home of that classification; it is
stated in EtaleCohomologyFoundations, which owns the extension by zero and the topological invariance
of the étale site that the classification uses, and the added section cites
AlgebraicModuliForArithmeticGeometry §4.20 for gerbes and their classes.
DivisorClassesOnSurfacesOverFiniteFields §8.1 states the case of pointed μ_n-gerbes on schemes over
𝔽̄_p, n prime to p, in the manuscript's form; the section of EtaleCohomologyFoundations is stated
for every abelian sheaf on every scheme, with the extension along universal homeomorphisms that 0.6(c) uses.

*Ownership.* TwistedBundlesAndHermitianPencils places carried classes, pair classes, their Kummer
readings and their comparison with pointed gerbes in this part; RankGapsOnThickCrosses names this
roadmap as the home of the readout through a root of unity, of pair classes and pointings, and of
positive-rank twisted bundles in cochain form; RankTestsAndBlockApproximationPartII names this series
as the home of codes of sheaves at marked points and of the compression of jets; and
RankGapsOnThickCrossesPartII names it for compressed families from deformation data. Hits and
compression through modules (10.4) are the formal library's form of the notions of
RankGapsOnThickCrossesPartII §15.2, which that roadmap's caution sets aside; they are stated here
because the formal library states the compression statement for every panel, and 10.5 identifies
them with that roadmap's notions on smooth panels.

*The formal library's route for the common rank.* OAI26lib proves 7.2 by its own route
(GabberTheorem): a finite set lies in an affine open; over a finite free extension a cochain gerbe is
Zariski-locally a curvature; on an affine scheme a neutral bundle with free n-th tensor power has a free
positive direct sum, through K-theory (the content of HeightsRationalPointsAndObstructions §2.6b);
bundles near finite sets are glued point by point and pushed down (§2.6c there), and an induction on
codimension with sections of an ample power glues kernels (§2.6d there, over an infinite field). The
route of 7.5 goes through the Brauer comparison of PurityForFlatCohomology §7.10 instead, which holds
for every scheme with an ample invertible sheaf; the formal library's route needs noetherianity and
finite dimension and is not followed.

*Comparison with the manuscript.* The manuscript OAI26TCD reaches the same conclusion in another form;
nothing here asserts its theorems. Its numbers and pages are printed ones.

| Manuscript | This roadmap |
|---|---|
| A cross H₁ + H₂ with one corner Spec k[x, y]/(x^d, y^d) (Definition 3.5, p. 19) | One curve D thickened in x, with 2d marked points; the second branch replaced by jets in t at the marks (Conventions (ii), 4.3) |
| Frames on two branches, poles bounded by D₀, d² letters read from e₂⁻¹e₁ (Definition 3.6, pp. 19–20) | Sections of E ⊗ H^(h+6) invertible at the W- and Y-marks, d·h·l letters read at the Y-marks modulo y^l, zero for a + b < h (10.2) |
| U_a = F_(P,*)T_a with P of order t^12·d³, memory P²·rank, one list polynomial in t and d (Theorem 3.11(ii)–(iv), p. 21) | Infinitely many Frobenius exponents, any neutral coordinates, an automorphism σ of k, repertoires of size ≤ (h + l + N)^A with h, l, N free; no failure hypothesis and no Frobenius-fixed class (12.1) |
| An orbit cover of degree ≤ n^O(1), tame (Definitions 10.1–10.2, Lemma 10.3, pp. 48–49) | The transport clause of sufficiency, used once (7.4); only deg Δ ≤ κ·ε enters (8.4) |
| A splitting cover of degree n^κ, root stacks, carriers of rank n^κ with uniform bounds (Lemma 10.5, Definition 10.6, Proposition 10.7, pp. 50–51) | One common rank on the dilated family, with no bound (7.4, 7.5); uniformity from large Frobenius (3.1) |
| Bundles of rank g·b on thick branches with an action of the cover's algebra (Proposition 10.8, p. 51) | One module pushed_L(G, e) sliced at jets; no algebra action (8.1) |
| The diagram of branch sections (Definition 11.1, p. 53) | Codes at the 2d marks of one thick curve (4.1, 4.3) |
| Strips onto with kernel O((d/P)N), freeness over the jet, base change (Lemma 11.2, p. 53) | Exact bounds from layers and the margin (5.2, 5.3); over a jet an iterated extension (6.2) |
| Proposition 11.3, Definitions 11.4–11.5, Lemma 11.6 (pp. 54–55) | RankTestsAndBlockApproximationPartII, Scope and ownership (its comparison table) |
| A general line bundle of the degree of two divisors, semicontinuity, kernels ≤ h⁰ and cokernels ≤ h¹ (Lemma 12.1, p. 57) | The explicit bundle route: a one-sided codimension bound long·r, relations carried exactly by one signal section, vanishing from the dilation laws (8.3, 3.2) |
| The scales (12.1) (p. 56), J = Q ≥ (Pd)² | J, long and short of 8.2, short times the section bound being ≤ long·r |
| The comparison (12.2) (p. 58) | 8.3(ii) and the descent of 9.4, errors 2/N′ and 1/N′, from the right jets to the left fibre |
| Rounding and sampling (§§12.2–12.3, pp. 58–61) | Availability (2.4), a named statement whose route is planned for Part V |

*Relation to DivisorClassesOnSurfacesOverFiniteFields.* That roadmap states the manuscript's joint
statement J7 in the manuscript's form, as a named input (its §8.4: transition matrices on a cross from
a Frobenius-fixed class whose Brauer images have order at least c·n), and records the formal
library's route to its function-field headline in its §§10.6–10.8. The formal library's exclusion
term takes the compression statement 12.1 among its inputs. With the geometric deformation statement
(TwistedBundlesAndHermitianPencilsPartIII §25.1) and the bound of TwistedBundlesAndHermitianPencils
§4.4, 12.1 makes up the formal counterpart of J7, which is not J7 as written: no failure hypothesis,
no Frobenius-fixed class, no cross, and in place of Brauer images of order at least c·n, the bound of
TwistedBundlesAndHermitianPencils §4.4, uniform in the level.

## Exact supplier contracts

### From Mathlib

- `AlgebraicGeometry.Scheme.Modules`: modules on schemes (Conventions (i)).
- `QuotSMulTop.map_first_exact_on_four_term_exact_of_isSMulRegular_last`: reduction modulo a regular
  element keeps a short exact sequence exact on the left (4.2(i)).
- `Submodule.le_of_le_smul_of_le_jacobson`: Nakayama's lemma (5.3, 10.3(i)).
- `Nat.ModEq.pow_totient`: Euler's theorem (9.5, 2.3 Checks).
- `iterateFrobeniusEquiv`: the iterated Frobenius automorphism of a perfect field (12.2).
- `Nat.log`, `Nat.lt_pow_succ_log_self`, `Nat.pow_log_le_self`: the logarithm of naturals (11.1).

### From Tau Ceti

- `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`: cohomology of modules (Conventions (i), 1.1).
- `TauCeti.AlgebraicGeometry.InvertibleSheaf` and `TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple`:
  line bundles and ampleness (Conventions (i), 7.5).
- `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth`: smooth schemes have regular local
  rings (0.4).
- `AlgebraicGeometry.Scheme.Hom.cohomologyPushforwardIsoOfIsAffineHom`: cohomology is kept by affine
  direct images (4.2(iii)).
- `AlgebraicGeometry.Scheme.Modules.isIso_pushforwardBaseChange_app_of_isAffineHom`: affine direct
  images commute with base change (8.1).
- `AlgebraicGeometry.Scheme.Hom.pushforwardTensorPullbackIso`: the projection formula for a finite
  locally free module (10.3(iii)).

### From TauCetiRoadmap.TwistedBundlesAndHermitianPencils

- Conventions (iii) and §1.1: root data, ζ_*, exp_ζ and the Kummer class c₁ (0.1, 0.2).
- §3.1: injectivity of H²(X, 𝔾_m) at the generic point of a noetherian regular integral scheme (0.4,
  0.7).
- §4.3: pairs, H²(X, Z; ℤ/n), π and maps of pairs (0.3, 7.4); §4.4: curve-zero classes (7.4, 12.1).

### From TauCetiRoadmap.TwistedBundlesAndHermitianPencilsPartII

- Conventions (i): line bundles trivial along a closed subscheme (Conventions (i), 2.4).

### From TauCetiRoadmap.TwistedBundlesAndHermitianPencilsPartIII

- §20.1: paths and their jets X_j, with a split flag over the base (Conventions (ii), Layers 1–3).
- §20.2: dilated families, with an ample line bundle on the total space and H ⊗ H_x⁻¹ ≅ π^*Δ (3.2,
  7.3, 7.4, 8.1–8.4).
- §20.3: evaluations, with ι_j cut out by (π^*t_c)^j and ι_j^*π^*δ = 1 (8.1–8.3, 9.2).
- §20.4: travels, with deg Δ ≤ κ·ε (7.3, 7.4, 8.2, 8.4).
- §24.1: deformation data, with ν bijective on local rings at the marks and R_S smooth of relative
  dimension 2 (7.3, 7.4, 9.3, 12.1, 12.2); §24.2: sufficiency, its lattice and transport clauses (7.4,
  12.1).

### From TauCetiRoadmap.RankGapsOnThickCrosses

- Conventions (i)–(iii) and §§1.1–1.2: flags, panels, D_m, corners and marked points.
- §§2.1–2.3: the cochain rings, twisted lines, curvature, Gerb(X), generic lines, twisted bundles,
  charge, neutrality, V(A) and its compatibilities (Layers 0, 1, 3 and 4).
- §2.7: the μ_n-gerbe 𝒢_g, its class, the weight convention, and the criterion for curvatures by the
  class in H²(X, 𝔾_m) (0.1, 0.2, 0.5, 0.6, 0.7).
- §2.8: lifting of roots along universal homeomorphisms, (L2), and calm bundles (2.3, 7.1).

### From TauCetiRoadmap.RankGapsOnThickCrossesPartII

- §15.1: pushes along finite flat maps, whose vector bundle is the direct image (10.5).
- §15.2: letters Λ_(d,h,l), frames and framing on every panel (10.2–10.4); the Frobenius rank, hits
  and compressed families on panels with π smooth, and the caution (10.5, 12.1, 12.2).

### From TauCetiRoadmap.RankTestsAndBlockApproximation

- §§1.1–1.3: tuples, repertoires and their size, nearness and its symmetry, approximability and its
  rules (6.3, 8.3, 10.3, 10.4).

### From TauCetiRoadmap.RankTestsAndBlockApproximationPartII

- §2.1: corners and their laws; §3.1: setups and their numerology; §3.2: codes, size, layering,
  goodness; §3.3: morphisms, extensions, Iter, products; §3.4: framing and agreement; §3.5: extractors
  and their five properties (Layers 2–4).
- §§4.1–4.4 and 6.4: goodness from layers, extensions, products and iterated extensions, and the
  existence of extractors, which state the five clauses of the extraction statement (Conventions (v));
  here that statement is a hypothesis (5.3, 6.2, 6.3, 8.3, 9.1, 9.4, 9.5, 12.1, 12.2), and that
  roadmap proves it, (v) over fields with at least 2d elements. §6.5: the consequences for any
  extractor (6.3, 9.4).

### From TauCetiRoadmap.SchemeAndStackFoundations

- §0.4: direct images of quasi-coherent modules (4.2); §0.29: scheme Frobenius (Conventions (iii),
  2.3, 3.1, 7.1, 9.3); §2.6: quasi-coherent cohomology, its long exact sequence and vanishing above the
  dimension (4.2, 5.2, 5.3, 8.3); §2.11: Hilbert 90 (0.5); §3.3: degrees of vector bundles on curves
  (Conventions (ii), 3.2, 5.2, 8.4).
- The sections of SchemeAndStackFoundations Layers 0 and 2 that RankGapsOnThickCrosses adds: Frobenius
  on line bundles, thickenings and fibres (clauses (a), (b), (e); Conventions (iii), 2.3, 3.1, 3.2, 7.1,
  8.1, 10.3) and Godement cochains on the small étale site (0.1).
- §2.26, at the end of SchemeAndStackFoundations Layer 2: layers of modules flat along a multiple
  divisor. (restriction) For a section s of a line bundle A on a scheme X with zero scheme i : Z → X
  and a quasi-coherent M on whose stalks s is a nonzerodivisor, 0 → M ⊗ A⁻¹ → M → i_*i^*M → 0 is
  exact. (layers) For an effective Cartier divisor D with local equation x, n ≥ 1, and a
  quasi-coherent M on nD whose kernel of x^b is x^a·M whenever a + b = n, multiplication by x^j gives
  M|_D ⊗ O(−jD) ≅ x^jM/x^(j+1)M for j < n, and conversely. It carries to quasi-coherent modules on nD
  the divisor sequences for vector bundles of the section of SchemeAndStackFoundations Layer 2 on
  divisor sequences and Euler characteristics along nilpotent ideals that RankGapsOnThickCrosses adds.
  Used in 1.1, 5.3 and 8.3.
- §3.9, at the end of SchemeAndStackFoundations Layer 3: Riemann–Roch along a divisor and
  interpolation of germs on curves. For X proper of dimension at most one over a field k, a coherent M
  and a section s of a line bundle A that is a nonzerodivisor of O_X at every point, with zero scheme
  Z: (1) χ(M ⊗ A^n) = χ(M) + n·r·dim_k Γ(Z, O_Z) for every n ∈ ℤ when M is free of rank r at the points
  of Z; (2) a line bundle L with h⁰(L) > Σ_i dim_k O_(X,x_i)/(u_i^(l_i)), for finitely many points x_i,
  elements u_i of their local rings and l_i ∈ ℕ with each of these quotients of finite dimension over
  k, has a nonzero section with germ in u_i^(l_i)·L_(x_i) at every x_i; (3) if H¹(X, M ⊗ A⁻¹) = 0,
  then Γ(X, M) → Γ(Z, M|_Z) is onto. Used in 5.2.

### From TauCetiRoadmap.PurityForFlatCohomology

- §7.10: the Brauer comparison of Gabber and de Jong for schemes with an ample invertible sheaf.
- §7.16, at the end of PurityForFlatCohomology Layer 7: twisted sheaves of a common rank on gerbes
  with torsion classes. For X with an ample invertible sheaf and finitely many 𝔾_m-gerbes 𝒢_i on X_ét
  with torsion classes: (a) the r ≥ 1 for which 𝒢_i carries a locally free module of weight one
  (HeightsRationalPointsAndObstructions §2.30) of constant rank r form a nonempty set closed under
  positive multiples; (b) some r lies in every one of these sets; (c) the endomorphism algebra of such
  a module descends to an Azumaya algebra of degree r whose class is that of 𝒢_i up to sign. Clause
  (b) is used in 7.5.

### From TauCetiRoadmap.HeightsRationalPointsAndObstructions

- §2.6a: twisted modules on μ_n-banded gerbes over noetherian schemes, with pullback, tensor, dual,
  hom, weight-zero descent and the Azumaya endomorphism algebra; the content of §§2.6b–2.6d is compared
  in Scope and ownership above.
- §2.30, at the end of HeightsRationalPointsAndObstructions Layer 2: twisted modules on 𝔾_m-banded
  gerbes. For a 𝔾_m-banded gerbe on X_ét, X any scheme, and w ∈ ℤ, the quasi-coherent modules of
  weight w (an automorphism t of an object acting by pullback as t^w), with pullback, tensor products
  adding weights, duals, the sheaf Hom out of a module of finite presentation, weight-zero descent,
  the Azumaya endomorphism algebra of a locally free module of weight one and constant positive rank,
  and the tautological module of the gerbe of local splittings of an Azumaya algebra. Used in 0.5,
  as the target of the equivalence (ii), and in 7.5.

### From TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry

- §§4.1–4.3 and 4.20: gerbes, bandings, neutralisations and the derived classification with its sign
  convention (0.5, 0.6, 7.5).

### From TauCetiRoadmap.WeightedBlowUps

- §6.2: monomial ideals along regular parameters, the filtration of O/(x^m, t^B) by the monomials
  x^a t^b (5.3).

### From TauCetiRoadmap.EtaleCohomologyFoundations

- §0.7: extension by zero and the open–closed sequence (0.3); §F.0.4: topological invariance of the
  étale site (0.6).
- §F.9, at the end of EtaleCohomologyFoundations Layer EC.3: gerbes neutralised along a closed
  subscheme. For an abelian sheaf A on X_ét and a closed immersion i : Z → X with open complement j,
  the A-gerbes on X with a neutralisation of their inverse image on Z are classified by
  H²(X, j_!j^*A), compatibly with the forgetful map to H²(X, A), with the exact sequence
  H¹(X, A) → H¹(Z, i⁻¹A) → H²(X, j_!j^*A) → H²(X, A) → H²(Z, i⁻¹A) and with pullback; and for a closed
  Z′ ⊇ Z with Z → Z′ a universal homeomorphism, a neutralisation along Z extends along Z′, uniquely up
  to unique isomorphism. Used in 0.6.

## References

- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository
  openai/math, folder lean/OAI, commit 25d68c0 (2026). Machine-written and not refereed; consulted as
  text; files under lean/OAI/AlgebraicGeometry/FunctionFieldBSD named at each section.
- [OAI26TCD] OpenAI, The Tate conjecture for divisors in positive characteristic, OpenAI Math Release
  preprint, December 19, 2026 edition, repository openai/math (not peer reviewed); cited by printed
  number and page in the Locator of 0.6 and in Scope and ownership.
