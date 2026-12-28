# Roadmap: twisted bundles and hermitian pencils, part V: Frobenius on jets, the endpoint statements and the exclusion statement

**Summary.** The results this roadmap serves are two theorems that
DivisorClassesOnSurfacesOverFiniteFields states given named inputs: for a smooth projective scheme X
of dimension at most two over a finite field F and a prime ℓ ≠ char F, line-bundle classes span the
Frobenius-fixed part of H²(X_F̄, ℚ_ℓ(1)); and, for an abelian variety over a global function field,
the Tate–Shafarevich group is finite and the Birch and Swinnerton-Dyer formula holds. They are reached
through TwistedBundlesAndHermitianPencils, which derives the first from its exclusion statement, a
uniform bound on Brauer images of relative classes on surfaces over an algebraic closure of 𝔽_p. This
fifth part of that series derives the exclusion statement from injectivity at the generic point
(TwistedBundlesAndHermitianPencils), bounded exponent of boards (RankGapsOnThickCrossesPartII), the
geometric deformation statement (TwistedBundlesAndHermitianPencilsPartIII) and compression
(TwistedBundlesAndHermitianPencilsPartIV), and proves the three endpoint statements from which, with
the extraction statement of RankTestsAndBlockApproximationPartII,
TwistedBundlesAndHermitianPencilsPartIV derives compression.

The objects are a panel U of degree d over k of characteristic p > 0 (a surface X, an ample curve
D = {x = 0} with 2d marked points, its thickenings D_m = {x^m = 0}), the jets X_j of a path of U,
dilated families, and the maps the absolute p^q-Frobenius induces between them. The headlines:

- **Good pushes and vanishing.** Let k be perfect and E a vector bundle of rank r on D. For all large
  q and every m ≥ 1, the Frobenius push to D_m of every vector bundle on D_(mp^q) restricting to E is
  flat to order m along x, and its restriction to D has χ ≤ 3·r·p^(2q)·d, is acyclic after twists by
  H^n for n ≥ 3 and is free of rank r·p^(2q) at the marked points. The dilation laws hold on every
  dilated family over k.
- **Availability.** Let k be algebraically closed, R a path of U whose total space is smooth of
  relative dimension 2 over its base, with X and D smooth over k, and L_1, …, L_β line bundles on X
  trivial along D. There are c ≥ 3 and A such that for all j, m ≥ 1, every n ≥ 1 prime to p and every
  finite family of gerbes admissible for (L, n), some jet templates on C_(j,m) = {x^m = 0} ⊂ X_j with
  allowance c and limit (j + m)^A sample every member at n.
- **Compression.** Let k be algebraically closed, U.X smooth over k and Δ deformation data for U.
  There is A such that for every n ≥ 1 prime to p at which Δ is sufficient, every root datum z of
  order n on Spec k and every relative class α of (U.X, D) vanishing on curves, some cochain gerbe g
  carrying c_Δ·α along z and twisted bundles of one rank and charges 1, g, …, g^(n−1) form a family
  compressed of degree A.
- **Exclusion from bounded exponent.** Given injectivity at the generic point, compression and the
  geometric deformation statement, if every board over every algebraically closed field of
  characteristic p has bounded exponent, the exclusion statement holds in characteristic p.

TwistedBundlesAndHermitianPencilsPartIII supplies the paths, dilated families and deformation data;
TwistedBundlesAndHermitianPencilsPartIV the modules, jet templates and push and dilation laws, and
compression as an implication from the endpoint statements; RankGapsOnThickCrosses the panels, boards
and the cochain model of twisted lines and gerbes; RankGapsOnThickCrossesPartII bounded exponent; and
SchemeAndStackFoundations the general facts on schemes that the routes use.

Below, Layer 0 states regularity under a fixed pull-back; Layer 1 returns from jets and the push and
dilation laws; Layer 2 roots, rounding and comparison at the marks; Layer 3 stabilisers, the sampler,
availability and compression; Layer 4 the exclusion statement.

## Conventions

**(i) Fields, Frobenius and limits.** k is a field and p a prime; wherever Frobenius maps occur, k
has characteristic p. For a scheme Y of characteristic p, F_q, or F_q^Y, is the absolute
p^q-Frobenius of Y (SchemeAndStackFoundations §0.29; Tau Ceti
`AlgebraicGeometry.Scheme.iterateFrobenius`): the identity on points and s ↦ s^(p^q) on sections.
"For all large q" means for all q beyond a threshold; the threshold may depend on everything chosen
before q in the statement and on nothing chosen after it. Schemes are arbitrary, as in
RankGapsOnThickCrosses Convention (i); the formal library states its forms in universe 0, and those
are special cases of the statements here.

**Checks.**

- On ℙ¹ over a perfect field of characteristic 2, F_1^*O(1) ≅ O(2), not O(1), although F_1 is a
  homeomorphism (SchemeAndStackFoundations Layer 0, its section on Frobenius on line bundles,
  thickenings and fibres). On 𝔸¹ = Spec k[x], F_1^(−1)(V(x)) = V(x^p), not V(x).

**(ii) Modules.** A module on a scheme is a quasi-coherent module; M is *acyclic* if Hⁱ(M) = 0 for
i > 0; a *vector bundle* is a finite locally free module, *of rank r* if of constant rank r; M|_Z is
the pull-back to a closed subscheme Z; M^⊕e is the sum of e copies of M. For a line bundle L and
b ∈ ℤ, M is *regular at b* for L if M ⊗ L^n is acyclic for every integer n ≥ b (no shift by the
dimension), and a vector bundle M *has bound b* if M and M^∨ are regular at b; this is the
regularity of AlgebraicModuliForArithmeticGeometry Layer 1 (its section on regularity for an ample
line bundle, with uniform constants), read for classes in RankGapsOnThickCrosses §2.6. On X
regularity is for H, on D_m for H_m = H|_(D_m). The *rules* are the existence, generation, tensor
and pull-back rules of that section, with constants depending only on the polarised schemes: every
coherent module is regular at some b; there is g₀ ≥ 0 with M ⊗ L^t globally generated for t ≥ b + g₀
when M is regular at b; there is t₀ ≥ 0 with M ⊗ N regular at a + b + t₀ when M is a vector bundle
regular at a and N is coherent and regular at b.

The *module* of a neutral twisted bundle G is the vector bundle V(G) of its sections
(RankGapsOnThickCrosses §2.3(i)); it is used only for neutral twisted bundles. x-flatness to an
order, fit and good modules (TwistedBundlesAndHermitianPencilsPartIV §1.1), iterated extensions of
n copies of a module and hits on C_(j,m) at its marked points (TwistedBundlesAndHermitianPencilsPartIV
§1.2), tame modules, jet templates with an allowance and a limit, their proxies and covering with a
multiplicity (TwistedBundlesAndHermitianPencilsPartIV §2.1), admissibility for (L, n)
(TwistedBundlesAndHermitianPencilsPartIV §2.2), sampling at n (TwistedBundlesAndHermitianPencilsPartIV
§2.3), abundance (TwistedBundlesAndHermitianPencilsPartIV §2.4), the push laws
(TwistedBundlesAndHermitianPencilsPartIV §3.1) and the dilation laws
(TwistedBundlesAndHermitianPencilsPartIV §3.2) are those of Part IV and are not restated. In
particular a module M on D is *fit with allowance c and rank r* if it is finitely presented,
χ(M) ≤ c·r·d over k, M ⊗ H_1^n is acyclic for every n ≥ c, and its stalk at each of the 2d marked
points is free of rank r; a module on D_m is *good* (c, r) if it is x-flat to order m and its
restriction to D is fit (c, r).

*Hits and tracking at points.* For a scheme Y, finitely many points b = (b_1, …, b_μ) of Y and modules
M, N on Y, M *hits* N at b if some morphism M → N is bijective on the stalks at every b_i; M *tracks
n copies into* N at b, also said N *tracks n copies of* M at b, if some iterated extension of n copies
of M hits N at b. On C_(j,m) at its marks this hitting is Part IV's. The API used:

- hitting is transitive (compose the morphisms) and is kept by pull-back along a morphism
  f : Y′ → Y that maps the chosen points b′_i to b_i, the stalk of f^*φ at b′_i being
  O_(Y′,b′_i) ⊗ φ_(b_i);
- for vector bundles, if M hits N and M′ hits N′ at b, then M ⊗ M′ hits N ⊗ N′ and M^⊕e hits N^⊕e
  at b; if M tracks a copies into N and M′ tracks a′ copies into N′, then M ⊗ M′ tracks a·a′ copies
  into N ⊗ N′, the tensor product of vector bundles being exact;
- an iterated extension of copies of a vector bundle is a vector bundle.

**Checks.**

- On ℙ¹ over a field with the points 0 = (0 : 1) and ∞ = (1 : 0), O hits O(1) at (0, ∞) through the
  section x + y, which vanishes at neither point, but not through x, which vanishes at 0. O(1) hits O
  at no nonempty family of points: every morphism O(1) → O is zero.

**(iii) Twisted lines and gerbes.** Twisted lines, their curvature curv, Gerb(X), twisted bundles of
index I, charge and neutrality are those of RankGapsOnThickCrosses §§2.2–2.3; "calm" is
RankGapsOnThickCrosses §2.8's. Two twisted lines are *isomorphic*, T ≅ T₁, if they are isomorphic as
twisted bundles of index one, that is T₁ = T·∂u for a unit u of C⁰(X); the isomorphism classes form
a commutative group under multiplication. tl(L) is the twisted line of a line bundle L for the frames
of its presentation by families of germs (RankGapsOnThickCrosses Convention (ii) and §1.5), in which
tl(L ⊗ L′) = tl(L)·tl(L′), tl(f^*L) = f^*tl(L) and curv tl(L) = 1 hold as equalities of cochains;
equalities of cochains such as T^n = tl(V) and relations such as V|_D = 1 for a line bundle are read
in that presentation (RankGapsOnThickCrosses Convention (ii)). A line bundle *trivial along* D is one
with a specified isomorphism L|_D ≅ O_D (TwistedBundlesAndHermitianPencilsPartII, Convention (i)).
For line bundles L_1, …, L_β and digits v_i ∈ {0, …, N − 1},
lattice(v) = L_1^(v_1) ⊗ ⋯ ⊗ L_β^(v_β).

**Checks.**

- The class of tl(M) in the group of isomorphism classes is the class of M in H¹(X, 𝔾_m)
  (RankGapsOnThickCrosses §2.2, Checks), so tl(M) ≅ 1 exactly when M ≅ O_X, and tl(M)^n ≅ 1 exactly
  when M^⊗n ≅ O_X.

**(iv) Panels, paths and their Frobenius maps.** For a panel U of degree d over k
(RankGapsOnThickCrosses §1.2): X = U.X, the line bundle H (H_x = H on a panel), the sections x, y, w,
D_m = {x^m = 0}, D = D_1, H_m = H|_(D_m), the axes, the corners K_(b,m,n) ⊂ D_m and the 2d marked
points. A path R of U (TwistedBundlesAndHermitianPencilsPartIII §20.1) has a base B, an affine
k-scheme smooth of relative dimension 1, with a function τ cutting out a k-point, a total space 𝒳
proper over B with a split flag, and the fibre inclusion ι_R : X → 𝒳; t is the pull-back of τ to 𝒳,
the jet X_j (j ≥ 1) is V(t^j) ⊂ 𝒳 with the pulled-back flag, and i_j : X → X_j is the closed fibre.
As in Part IV, C_(j,m) is the subscheme
{x^m = 0} of X_j (m ∈ ℕ; C_(j,0) is empty); i_(j,m) : D_m → C_(j,m) is the restriction of i_j and, for
m ≥ 1, κ : D → C_(j,m) its composite with D ⊂ D_m; the marks of X_j and of C_(j,m) are the images of
the marked points. Fr_(q,m) : D_(mp^q) → D_m, the jet Frobenius X_(jp^q) → X_j and
Fr_(q,j,m) : C_(jp^q,mp^q) → C_(j,m) are the restrictions of F_q of X and of 𝒳 (1.1(i)), as in Part IV.
For a dilated family (TwistedBundlesAndHermitianPencilsPartIII §20.2) with base curve C, line bundle
Δ with its section δ, total space X and π : X → C, the same letters denote its thickenings, corners
and Frobenius maps, and deg is the degree on C.

**Checks.**

- For the product path of a panel (B = 𝔸¹ with coordinate τ, 𝒳 = X × 𝔸¹), X_j = X × Spec k[τ]/(τ^j),
  and the jet Frobenius X_(jp) → X_j is F_1 of X times Spec of k[τ]/(τ^j) → k[τ]/(τ^(jp)), τ ↦ τ^p,
  over the p-th power map of k.

**(v) (EB) and "given".** (EB) is the package of facts on étale direct images along integral
morphisms of RankGapsOnThickCrosses Convention (iii), theorems of SchemeAndStackFoundations §2.11,
SchemeAndStackFoundations Layer 2 (its section on étale direct images along integral morphisms) and
EtaleCohomologyFoundations §F.0.4. It is never a hypothesis here: a route that uses it says "(EB)
used". The formal library takes (EB), in universe 1, and injectivity at the generic point as class
hypotheses supplied by its own terms. A statement written "given X" names, as X, a statement of a
cited section; the statement here is the implication, and its conclusion is not asserted here
without X.

**(vi) Section ids and statuses.** Sections are numbered k.j; a citation §k(x) of this part, x the
j-th letter of the alphabet, means §k.j, and an unlettered §k means k.1, as in
TwistedBundlesAndHermitianPencils. The numbers 2, 5 and 13 carry no section: the notions numbered 2
are those of Part IV named in Convention (ii), the availability statement numbered 5 is 11.1, and the
comparison numbered 13 stands under Scope and ownership. Layer 0 and 11.2 have no counterpart in that
numbering. A clause "in particular (the formal library's form)" states a section's result in the form
in which the formal library states it. Status lines carry the words of TwistedBundlesAndHermitianPencils:
"definition"; "T1", the route written is complete from Mathlib, Tau Ceti and the cited sections; "T2",
the statement is exact and the route names the formal library's steps in order, the detailed proof
being the formal library's at the files named; "applied", a cited section applied to the data; and
"proved in the collection's Lean development", the formal library has a declaration with a closed proof
at the locator; the formal library is read as text and is not built against the pins.

**(vii) Sources.** OAI26lib is cited by file, relative to the folder
lean/OAI/AlgebraicGeometry/FunctionFieldBSD of its repository, and by declaration; library
identifiers appear only in Locator lines. OAI26TCD is cited by printed number and page.

**(viii) Formal statements.** The pinned libraries have schemes, scheme Frobenius and its iterates,
quasi-coherent cohomology, invertible sheaves and the degrees of vector bundles on curves. They lack
the flags and panels of RankGapsOnThickCrosses, its cochain model of twisted lines and twisted
bundles, the paths and dilated families of Part III and the jet templates of Part IV, and every
headline of the Summary is stated on these. So the acceptance test of this roadmap states no theorem:
its module docstring names, for each headline, the carriers the pins lack.

## Layer 0: regularity under a fixed pull-back

The general input of 4.1: regularity of a pull-back along a morphism with no relation between the
polarisations, with a constant that depends on the morphism but not on the bundle.

### 0.1 Regularity under a fixed pull-back

Let X and Y be proper over noetherian rings, L ample on X and K ample on Y, f : Y → X a morphism and
b ∈ ℤ. Prove:

- (a) there is C ∈ ℤ, depending only on (X, L), (Y, K), f and b, such that f^*M is regular at C
  for K for every vector bundle M on X that is regular at b for L. No relation between f^*L and K
  is assumed;
- (b) there is C′ ∈ ℤ, depending on the same data, such that N ⊗ f^*A is regular at d + C′ for K
  for every line bundle A on X regular at b for L, every d ∈ ℤ and every coherent N on Y regular
  at d for K.

This statement belongs in AlgebraicModuliForArithmeticGeometry Layer 1, after its section on
regularity for an ample line bundle, with uniform constants, whose route constructs the regular
resolutions it uses; it is stated here, in a section of its own, for 4.1.

Route. (a) First fix the length: ℓ larger than the cohomological dimension of quasi-coherent modules
on Y, which depends on Y only. By the regular resolutions of AlgebraicModuliForArithmeticGeometry
Layer 1 (its section on regularity for an ample line bundle, with uniform constants), which that
section constructs in the step of its route on regular resolutions and does not list among its
stated rules, and whose constants depend on (X, L) and the length, M has a resolution
0 → K_ℓ → F_(ℓ−1) → ⋯ → F_0 → M → 0 of that length whose kernels are locally free and whose terms
are finite sums of line bundles L^(−c) with c in a finite interval I_ℓ fixed by (X, L), b and ℓ. Pull-back along f keeps the resolution exact, all its
terms being locally free. Each of the finitely many line bundles f^*L^(−c), c ∈ I_ℓ, is regular at some
b_c for K by Serre vanishing (SchemeAndStackFoundations §2.6), and dimension shifting along the
pulled-back resolution makes f^*M regular at C = max_c b_c, which depends on (X, L), (Y, K), f and b
only. (b) A is a vector
bundle, so f^*A is regular at C by (a), and the tensor rule on (Y, K) makes N ⊗ f^*A regular at
d + C + t₀; put C′ = C + t₀.

*Needs:* AlgebraicModuliForArithmeticGeometry Layer 1 (its section on regularity for an ample line
bundle, with uniform constants); SchemeAndStackFoundations §2.6.

**Checks.**

- *C must depend on f.* Let X = Y = ℙ¹ over a perfect field of characteristic p, L = K = O(1), b = 0
  and f_e the e-th absolute Frobenius, so f_e^*O(1) = O(p^e). M = O(−1) is regular at 0, and
  f_e^*M = O(−p^e) is regular at C exactly when C ≥ p^e − 1. No C serves every f_e. When f^*L ≅ K^q,
  AlgebraicModuliForArithmeticGeometry Layer 1 (its section on regularity for an ample line bundle)
  gives the constant q(b + C₀) with C₀ independent of f; 0.1 covers that case too, with a C that may
  depend on f, and claims no constant of that form.
- For f the identity and L = K, (a) holds with C = b.

Locator: OAI26lib, HermitianEndpoint/RegularPull.lean. Status: T1.

### Examples

- On a dilated family over k, the morphisms [y : w] : D_μ → ℙ¹ and π : D_μ → C are the
  two morphisms to which 4.1 applies 0.1, with K = H ⊗ π^*R ample on D_μ.

### Dependencies

0.1 uses AlgebraicModuliForArithmeticGeometry Layer 1 (its section on regularity for an ample line
bundle, with uniform constants) and SchemeAndStackFoundations §2.6.

## Layer 1: Frobenius on jets, good pushes and vanishing on dilated families

Throughout, U is a panel of degree d over k and R a path of U (Conventions (iv)). The absolute
Frobenius of a jet factors through the closed fibre; this gives returns from the jets and the thick
curves C_(j,m) to the surface and the curve. Frobenius pushes of bundles on the thickenings of D, and
on the thickenings of a dilated family, then satisfy the push and dilation laws of Part IV.

### 1.1 Frobenius on thickenings and jets

Let Y be a scheme of characteristic p.

- (i) For a section x of a line bundle on Y and m, q ∈ ℕ, F_q maps V(x^(mp^q)) into V(x^m), and the
  square formed with the two inclusions is cartesian: F_q^(−1)(V(x^m)) = V(x^(mp^q)) as closed
  subschemes (SchemeAndStackFoundations Layer 0, its section on Frobenius on line bundles,
  thickenings and fibres, (b)). On a panel this is Fr_(q,m); for the function t on the total space of
  a path it is the jet Frobenius X_(jp^q) → X_j, and for x on X_(jp^q) it is Fr_(q,j,m), whose square
  over the jet Frobenius is cartesian.
- (ii) Let 1 ≤ j ≤ p^a. The a-th absolute Frobenius of X_j factors as F_a^(X_j) = i_j∘ρ for a unique
  ρ : X_j → X; ρ is affine and ρ∘i_j = F_a^X.

(ii) is the case Y = X_j, Z = X of SchemeAndStackFoundations §0.32 (Frobenius through a thickening):
if Z ⊂ Y is a closed subscheme whose ideal I has s^(p^a) = 0 for every local section s, then F_a^Y
factors uniquely through Z as Y → Z → Y, the factor is affine and its composite with the inclusion,
in the other order, is F_a^Z.

Route (T1). (i) is the cited section, applied to x and to t (for m = 0 both subschemes are empty).
(ii) The ideal of X in X_j is generated by t, and t^j = 0 on X_j, so (g·t)^(p^a) = g^(p^a)·t^(p^a) = 0
for every local function g, as j ≤ p^a; SchemeAndStackFoundations §0.32 gives ρ with i_j∘ρ = F_a^(X_j). Then
i_j∘ρ∘i_j = F_a^(X_j)∘i_j = i_j∘F_a^X by the naturality of Frobenius (Tau Ceti
`AlgebraicGeometry.Scheme.iterateFrobenius_naturality`), and i_j is a monomorphism, so ρ∘i_j = F_a^X; ρ
is affine because i_j∘ρ = F_a^(X_j) is affine and i_j is separated.

*Needs:* SchemeAndStackFoundations §0.29; SchemeAndStackFoundations Layer 0 (its section on Frobenius
through a thickening); SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles,
thickenings and fibres); TwistedBundlesAndHermitianPencilsPartIII §20.1; Tau Ceti
`AlgebraicGeometry.Scheme.iterateFrobenius_naturality`.

**Checks.**

- For the product path, ρ : X × Spec k[τ]/(τ^j) → X is the projection to X followed by F_a^X: F_a
  sends f·τ^i to f^(p^a)·τ^(ip^a), which is 0 for i ≥ 1 as j ≤ p^a. So ρ = F_a^X ∘ pr_X and
  ρ∘i_j = F_a^X.
- *j ≤ p^a is needed.* For j = p^a + 1 on the product path, F_a sends τ to τ^(p^a) ≠ 0 in
  k[τ]/(τ^(p^a + 1)), so F_a^(X_j) does not factor through the closed fibre τ = 0.

Locator: OAI26lib, HermitianEndpoint/Frob.lean (thickFrob, thickFrob_sq, frobD, jetFrob, jetFrobD,
jetFrobD_sq) and HermitianEndpoint/Retreat.lean (exists_retreat, retreat). Status: (i) applied; (ii)
T1; proved in the collection's Lean development.

### 1.2 Returns

Let k have characteristic p, j ≥ 1 and m, a ∈ ℕ. A *return* for (j, m, a) is a pair of morphisms
jet : X_j → X and div : C_(j,m) → D such that ι_R∘jet = (X_j ⊂ 𝒳)∘F_a^(X_j) and
(D ⊂ X)∘div = jet∘(C_(j,m) ⊂ X_j). For m = 0, C_(j,0) is empty and div is the empty morphism. Prove:

- (iii) a return for (j, m, a) exists if j ≤ p^a and m ≤ p^a;
- (iv) for a return, jet∘i_j = F_a^X and i_j∘jet = F_a^(X_j); if moreover m ≥ 1, div∘κ = F_a^D,
  κ∘div = F_a^(C_(j,m)), and div maps each mark of C_(j,m) to the corresponding marked point of D;
- (v) for every q ∈ ℕ, (jet∘(X_(jp^q) → X_j), div∘Fr_(q,j,m)) is a return for (jp^q, mp^q, q + a).

The API is the following.

- A return is unique when it exists: ι_R and D ⊂ X are closed immersions, hence monomorphisms, so
  jet and div are determined by the two equations.
- In (iii) jet is the morphism ρ of 1.1(ii).

Route (T1). (iii) Put jet = ρ (1.1(ii)); then ι_R∘ρ = (X_j ⊂ 𝒳)∘F_a^(X_j) because ι_R = (X_j ⊂ 𝒳)∘i_j.
The composite C_(j,m) → X_j → X pulls x back to x^(p^a), which vanishes on C_(j,m) as m ≤ p^a, so it
factors through D, giving div (for m = 0 trivially, C_(j,0) being empty). (iv) Naturality of Frobenius
and cancellation of the closed immersions ι_R, i_j, κ and D ⊂ X, the last two only where m ≥ 1;
Frobenius is the identity on points, and the marks are the images of the marked points.
(v) F_a∘F_q = F_(q+a), with the cartesian squares of 1.1(i).

*Needs:* 1.1; TwistedBundlesAndHermitianPencilsPartIII §20.1; RankGapsOnThickCrosses §1.2.

**Checks.**

- For the product path with j = m = 1 and a = 0, X_1 = X, C_(1,1) = D, and the return is
  (id_X, id_D).
- *m = 0 is allowed in (iii).* For j = 1, m = 0 and a = 0, C_(1,0) is empty, and (id_X, the empty
  morphism to D) is the return: ι_R∘id_X = ι_R = (X_1 ⊂ 𝒳)∘F_0, and both sides of the second equation
  are the empty morphism to X. The clauses of (iv) with κ need m ≥ 1, D not lying in the empty C_(1,0).
- *m ≤ p^a is needed.* On the product path of a panel with j = 1, a = 0 and m = 2, the composite
  C_(1,2) = D_2 → X is the inclusion, which pulls x back to x ≠ 0 on D_2; it does not factor through D.

Locator: OAI26lib, HermitianEndpoint/LatticeRepresentatives/Root.lean (Return, return_exists,
Return.jet_closed, Return.closed_jet, Return.div_core, Return.core_div, Return.div_point,
Return.extend). Status: definition; (iii)–(v) T1; proved in the collection's Lean development.

### 3.1 Good pushes

Let k be perfect of characteristic p and U a panel of degree d over k. Prove that the four conditions
of the push laws of TwistedBundlesAndHermitianPencilsPartIV §3.1, which that section states over an
algebraically closed field, hold for U:

- (flat) every vector bundle on D_m is x-flat to order m;
- (good) for every r ≥ 1 and every vector bundle E of rank r on D, for all large q, for every
  m ≥ 1 and every vector bundle M on D_(mp^q) with M|_D ≅ E, (Fr_(q,m))_*M is good (3, r·p^(2q));
- (layers) for every path R, j ≥ 1, m ∈ ℕ and vector bundle M on C_(j,m), M is an iterated
  extension of j copies of the direct image of M|_(D_m) along i_(j,m);
- (Frobenius layers) for every path R, q ∈ ℕ, j ≥ 1, m ∈ ℕ and vector bundle M on C_(jp^q,mp^q),
  (Fr_(q,j,m))_*M is an iterated extension of j·p^q copies of the direct image along i_(j,m) of
  (Fr_(q,m))_*(M|_(D_(mp^q))).

In particular (the formal library's form, the named statement of TwistedBundlesAndHermitianPencilsPartIV
§3.1): the push laws hold for every panel over every algebraically closed field of characteristic p.

Route (T2).

- (flat) x is a nonzerodivisor in every local ring of X (RankGapsOnThickCrosses §1.2), so a stalk of
  a vector bundle on D_m is free over O/(x^m), and for a + b = m an element killed by x^b lies in
  x^a·O/(x^m).
- (good) (1) x-flatness passes to (Fr_(q,m))_*M: Fr_(q,m) is the identity on points and pulls x back
  to x^(p^q), and M is x-flat to order mp^q by (flat). (2) By base change in the cartesian square of
  1.1(i) over D ⊂ D_m (SchemeAndStackFoundations Layer 0, its section on fibres, the projection formula,
  ranks and duality of direct images), the restriction to D of (Fr_(q,m))_*M is (Fr_(q,1))_*(M|_(D_(p^q))).
  The x-adic layers of M|_(D_(p^q)) are E ⊗ H^(−i), 0 ≤ i < p^q (SchemeAndStackFoundations Layer 2,
  its section on divisor sequences, with O(−D)|_D = H^(−1)|_D on a panel), and the direct image along
  Fr_(q,1) is exact, so the restriction is an iterated extension of the p^q modules F_(q*)(E ⊗ H^(−i)).
  (3) For all large q and every i < p^q, F_(q*)(E ⊗ H^(−i)) is fit (3, r·p^q):
  - its cohomology is that of E ⊗ H^(−i) (F_q is affine), with k acting through the p^q-th power map,
    an automorphism of the perfect k, so dimensions over k are kept, and
    χ(E ⊗ H^(−i)) = χ(E) − i·r·d ≤ χ(E) ≤ 3·r·p^q·d for large q (SchemeAndStackFoundations §3.3);
  - if E is regular at b, then F_(q*)N ⊗ H^n ≅ F_(q*)(N ⊗ H^(np^q)) by the projection formula and
    F_q^*H ≅ H^(p^q), and for N = E ⊗ H^(−i) and n ≥ 3 the exponent np^q − i ≥ 2p^q + 1 is at least
    b once p^q ≥ b;
  - at a marked point, D is regular: the fibre of [y : w] : D → ℙ¹ through it has length d and
    contains d distinct rational marked points, so the maximal ideal is generated by the axis; over the
    perfect k, D is smooth there, and F_(1*)O is free of rank p at the point (NashBlowups §5.3, on a
    smooth open neighbourhood, of pure dimension 1), so F_(q*) of a vector bundle of rank r is free of
    rank r·p^q there.

  (4) Fit modules are closed under extensions, χ and the ranks at the marks adding, so the
  restriction to D is fit (3, r·p^q·p^q).
- (layers) The thick curve {x^m = 0} of 𝒳 is flat over B (its x-adic layers are flat over B, the flag
  lying over the projection), so t is a nonzerodivisor on it, and multiplication by t^i identifies
  M|_(D_m) with t^iM/t^(i+1)M for 0 ≤ i < j.
- (Frobenius layers) The same filtration of M, with jp^q layers, pushed along Fr_(q,j,m), whose direct
  image is exact, using Fr_(q,j,m)∘i_(jp^q,mp^q) = i_(j,m)∘Fr_(q,m).

*Needs:* 1.1; TwistedBundlesAndHermitianPencilsPartIV §§1.1, 1.2 and 3.1;
TwistedBundlesAndHermitianPencilsPartIII §20.1; RankGapsOnThickCrosses §1.2; SchemeAndStackFoundations
Layer 0 (its section on fibres, the projection formula, ranks and duality of direct images along
affine and finite locally free morphisms); SchemeAndStackFoundations Layer 0 (its section on
Frobenius on line bundles, thickenings and fibres); SchemeAndStackFoundations Layer 2 (its section on
divisor sequences and Euler characteristics along nilpotent ideals); SchemeAndStackFoundations §§2.6
and 3.3; AlgebraicModuliForArithmeticGeometry Layer 1 (its section on regularity for an ample line
bundle, with uniform constants); NashBlowups §5.3.

**Checks.**

- *The rank is r·p^(2q), not r·p^q.* The restriction to D has p^q layers, each free of rank r·p^q at
  the marks, so its rank there is r·p^(2q), the rank of Frobenius of a smooth surface
  (RankGapsOnThickCrosses §1.3, Checks: on 𝔸² in characteristic 2 the map D_2 → D_1 has rank 4).
- *Perfectness is used.* Over k = 𝔽₂(s), the fibre of F_(1*)O at a rational point of a smooth curve
  has dimension 4 = 2·[k : k²], not 2, so freeness of rank r·p at the marks fails
  (SchemeAndStackFoundations Layer 0, its section on Frobenius on line bundles, Checks).
- For p = 2, q = 3, r = 1, d = 2 and χ(E) = 5, the restriction to D has
  χ = Σ_(i<8) (5 − 2i) = −16, well below 3·r·p^(2q)·d = 384.

Locator: OAI26lib, HermitianEndpoint/PushSpec.lean (PushLaws, PushGood); HermitianEndpoint/PushProof.lean
(laws, a private lemma, for every panel over a perfect field, and the instance of PushGood, through which
it is reached). Status: T2; proved in the collection's Lean development, the general form by the private
lemma laws and the named statement closed in Assembly/TateSurface.lean (Endpoint.PushGood.functionBSD).

### 4.1 Vanishing on dilated families

Let k be perfect of characteristic p and L a dilated family of degree d over k
(TwistedBundlesAndHermitianPencilsPartIII §20.2), with base curve C, line bundle Δ, total
space X, π : X → C, flag, D_m and corners K_(b,m,n). A module on Y with a morphism f : Y → C is
*torsion-free over C* if at every y each nonzerodivisor of O_(C,f(y)) acts injectively on the stalk.
Prove that the four conditions of the dilation laws of TwistedBundlesAndHermitianPencilsPartIV §3.2,
which that section states over an algebraically closed field, hold for L:

- (regular) for all q, m and every vector bundle M on D_(mp^q), (Fr_(q,m))_*M is torsion-free over C
  along D_m → X → C;
- (corner) so is its restriction to every corner K_(b,m,n);
- (positive) for 0 < m < s, a line bundle A on C of positive degree and a vector bundle E on D: for
  all large q and every vector bundle M on D_(mp^q) with M|_D ≅ E,
  (Fr_(q,m))_*M ⊗ H_m^s ⊗ (π^*A)|_(D_m) is acyclic;
- (negative) for m ≥ 1, a line bundle A on C with deg A < −m·deg Δ and E as before: for all large q,
  for every such M and every corner K_(b,m,n), the restriction of (Fr_(q,m))_*M to K_(b,m,n), twisted
  by the pull-back of A, has no nonzero global section.

In particular (the formal library's form, the named statement of TwistedBundlesAndHermitianPencilsPartIV
§3.2): the dilation laws hold for every dilated family over every algebraically closed field of
characteristic p.

Route (T2).

- (positive) (1) *Two free twists.* For a coherent module N on a thick curve D_μ of L there is c with
  N ⊗ H^n ⊗ π^*A acyclic for all n ≥ c and all line bundles A on C with deg A ≥ c. D_μ is finite
  over C × ℙ¹ through (π, [y : w]) (the flag lies over π, and a nilpotent thickening of a finite
  scheme over C × ℙ¹ is finite over it), so K = H ⊗ π^*R is ample on D_μ for an ample R on C. Write
  H^n ⊗ π^*A = K^t ⊗ H^(n−t) ⊗ π^*(A ⊗ R^(−t)). The line bundles O(n − t) on ℙ¹ and A ⊗ R^(−t) on C
  are regular at 0 once n − t ≥ −1 and deg A − t·deg R > 2g_C − 2, where g_C = dim_k H¹(C, O_C). For
  the second, SchemeAndStackFoundations §3.2 is applied to C over the field k′ = H⁰(C, O_C), as C need
  not be geometrically connected over k. k′ is finite over the perfect k, hence separable, so C is
  smooth and proper over k′, and geometrically connected over it, H⁰ staying the field after every
  extension of k′ (SchemeAndStackFoundations §3.1). Degrees over k are e = [k′ : k] times degrees over
  k′, and g_C = e·g′ with g′ = dim_(k′) H¹(C, O_C); so a degree over k above 2g_C − 2 = 2e·g′ − 2 is a
  degree over k′ above 2g′ − 2/e ≥ 2g′ − 2. So by 0.1(b) for [y : w] and for π, and the tensor rule
  on (D_μ, K), N ⊗ H^(n−t) ⊗ π^*(A ⊗ R^(−t)) is regular at a constant c_N for K; t = max(c_N, 0)
  gives acyclicity. (2) Fr_(q,m) lies over F_q of C, so by the projection formula
  (Fr_(q,m))_*M ⊗ H_m^s ⊗ π^*A ≅ (Fr_(q,m))_*(M ⊗ H^(sp^q) ⊗ π^*A^(p^q)).
  The x-adic layers of M are E twisted by H^(sp^q − a) ⊗ π^*(Δ^a ⊗ A^(p^q)), a < mp^q (the conormal
  line of D is H_x^(−1)|_D = H^(−1) ⊗ π^*Δ, as H ⊗ H_x^(−1) ≅ π^*Δ). Both twists are at least p^q:
  sp^q − a > (s − m)p^q and deg(Δ^a ⊗ A^(p^q)) ≥ p^q since deg Δ ≥ 0. So all layers are acyclic once
  p^q exceeds the c of (1) for E on D, and so is M; the direct image along the affine Fr_(q,m) keeps
  cohomology.
- (negative) At a corner K = K_(b,1,1) the other axis section generates H, so H|_K ≅ O_K and the conormal
  line of D is π^*Δ there, while the conormal line of the corner along D is trivial. Base change in
  the cartesian square of 1.1(i) over K_(b,m,n) and the two filtrations (by x and by the axis) reduce
  the claim to the vanishing of the sections of E|_K ⊗ π^*(Δ^i ⊗ A^(p^q)) for i < mp^q, that is, by the
  finite flat direct image to C, of a fixed vector bundle on C twisted by a line bundle of degree at
  most (mp^q − 1)·deg Δ + p^q·deg A ≤ p^q·(m·deg Δ + deg A) ≤ −p^q: the two sides of the first
  inequality differ by deg Δ ≥ 0, so it is an equality when deg Δ = 0, and the second holds as
  m·deg Δ + deg A ≤ −1. This vanishes for large q by the negative twists of SchemeAndStackFoundations
  §3.9.
- (regular, corner) D_μ and the corners are flat over C (D is finite and flat over C × ℙ¹, and the
  thickenings are filtered by flat layers), so M is flat over C; a nonzerodivisor s of O_C acts on the
  direct image through s^(p^q), again a nonzerodivisor of the domain O_C.

*Needs:* 0.1; 1.1; TwistedBundlesAndHermitianPencilsPartIV §3.2;
TwistedBundlesAndHermitianPencilsPartIII §20.2; RankGapsOnThickCrosses §§1.1 and 1.2;
SchemeAndStackFoundations Layer 0 (its section on fibres, the projection formula, ranks and duality
of direct images along affine and finite locally free morphisms); SchemeAndStackFoundations Layer 0
(its section on Frobenius on line bundles, thickenings and fibres); SchemeAndStackFoundations
Layer 2 (its section on divisor sequences and Euler characteristics along nilpotent ideals);
SchemeAndStackFoundations §§2.6, 3.1, 3.2 and 3.3; SchemeAndStackFoundations Layer 3 (its section on
negative twists and kernel bundles on curves); AlgebraicModuliForArithmeticGeometry Layer 1 (its
section on regularity for an ample line bundle, with uniform constants).

**Checks.**

- *The base curve need not be geometrically connected.* C = ℙ¹ over 𝔽₄, read over k = 𝔽₂, is smooth,
  projective and integral over k with H⁰(C, O_C) = 𝔽₄ and g_C = 0. Over k′ = 𝔽₄, O(−1) has degree
  −1 > 2·0 − 2 and is acyclic, and O(−2) has degree −2 and H¹ = 𝔽₄ ≠ 0; over k these degrees are −2
  and −4, and 2g_C − 2 = −2. SchemeAndStackFoundations §3.2 asks a geometrically connected curve, so
  (positive)(1) applies it over k′, not over k.
- *The inequality in (negative) is strict.* On the constant dilated family of a panel over C
  (Δ = O_C with its section δ = 1), take m = 1, A = O_C (deg A = 0 = −m·deg Δ) and M = O: the
  restriction of (Fr_(q,1))_*O to a corner has the nonzero section 1 for every q.
- *The two twists are independent.* In (positive), A ranges over all line bundles of positive degree,
  not over powers of one ample bundle: Serre vanishing for H ⊗ π^*R alone does not give (1).

Locator: OAI26lib, HermitianEndpoint/DilateSpec.lean (TorsionFreeOver, DilateLaws, DilateVanish);
HermitianEndpoint/DilateProof.lean (laws, a private lemma, for every dilated family over a perfect
field, and the instance of DilateVanish, through which it is reached);
HermitianEndpoint/DilatePolarize.lean, RegularPull.lean, DilateCorner.lean and Vanishing.lean.
Status: T2; proved in the collection's Lean development, the general form by the private lemma laws
and the named statement closed in Assembly/TateSurface.lean (Endpoint.DilateVanish.functionBSD).

### Examples

- The product path of a panel (Conventions (iv), Checks): its jets are X × Spec k[τ]/(τ^j), its
  returns are given by ρ = F_a^X ∘ pr_X, and (layers) of 3.1 is the τ-adic filtration.
- The constant dilated family of a panel over a base curve C: deg Δ = 0, so (negative) asks
  deg A < 0.

### Dependencies

1.1 uses SchemeAndStackFoundations §§0.29 and 0.32, SchemeAndStackFoundations Layer 0 (its section on
Frobenius on line bundles, thickenings and fibres) and TwistedBundlesAndHermitianPencilsPartIII §20.1. 1.2 uses 1.1,
TwistedBundlesAndHermitianPencilsPartIII §20.1 and RankGapsOnThickCrosses §1.2. 3.1 uses 1.1,
TwistedBundlesAndHermitianPencilsPartIV §§1.1, 1.2 and 3.1,
TwistedBundlesAndHermitianPencilsPartIII §20.1, RankGapsOnThickCrosses §1.2,
SchemeAndStackFoundations Layer 0 (its sections on direct images along affine morphisms and on
Frobenius on line bundles), SchemeAndStackFoundations Layer 2 (its section on divisor sequences),
SchemeAndStackFoundations §§2.6 and 3.3, AlgebraicModuliForArithmeticGeometry Layer 1 (its section on
regularity for an ample line bundle) and NashBlowups §5.3. 4.1 uses 0.1, 1.1,
TwistedBundlesAndHermitianPencilsPartIV §3.2, TwistedBundlesAndHermitianPencilsPartIII §20.2,
RankGapsOnThickCrosses §§1.1 and 1.2, SchemeAndStackFoundations Layer 0 (the same two sections),
SchemeAndStackFoundations Layer 2 (its section on divisor sequences), SchemeAndStackFoundations
§§2.6, 3.1, 3.2, 3.3 and 3.9 and AlgebraicModuliForArithmeticGeometry Layer 1 (its section on regularity for
an ample line bundle).

## Layer 2: roots, rounding and comparison

Throughout, U is a panel of degree d over k, of characteristic p, R a path of U and j, m ≥ 1. 6.2, the
existence statement of 6.3 and 7.3 take n ∈ ℕ with p ∤ n (so n ≥ 1); 6.1 holds for every n ∈ ℕ on
every scheme, and matching (6.3), smallness (7.2), 8.2 and 8.4 are for every n ∈ ℕ. No smoothness is
assumed in 6.1–8.2. Roots of twisted lines lift along returns; the charges of admissible gerbes are
rounded by Euclidean division of digits; and a uniform regularity budget compares the Frobenius pushes
of twisted bundles with the templates at the marks.

### 6.1 Roots of twisted lines

Prove, on a scheme X:

- (a) for twisted lines T, T₁ and r ∈ ℕ prime to n, if T^r ≅ T₁^r and T^n ≅ T₁^n then T ≅ T₁;
- (b) if curv T = 1 and T^n = 1, then for every r ∈ ℕ prime to n there is a line bundle M with
  tl(M)^n ≅ 1 and T ≅ tl(M)^r;
- (c) if X has characteristic a prime ℓ and curv T = 1, then F^*T ≅ T^(ℓ^a) for the absolute
  ℓ^a-Frobenius F of X.

(a) holds in every commutative group, here the group of isomorphism classes of twisted lines
(Conventions (iii)). n ∈ ℕ is arbitrary; in particular 6.1 holds for n ≥ 1 with p ∤ n, the range in
which 6.2, 6.3 and 7.3 apply it.

Route (T1). (a) With α·r + β·n = 1 in ℤ (Bézout, Mathlib `Nat.gcd_eq_gcd_ab`),
T = (T^r)^α·(T^n)^β ≅ (T₁^r)^α·(T₁^n)^β = T₁. (b) T^α has curvature 1, so it is neutral of index one and
T^α ≅ tl(M) for the line bundle M = V(T^α) (RankGapsOnThickCrosses §2.3(i)); tl(M)^n ≅ (T^n)^α = 1 and
tl(M)^r ≅ T^(αr) = T·(T^n)^(−β) = T. (c) T ≅ tl(M) as in (b), and
F^*tl(M) = tl(F^*M) ≅ tl(M^(ℓ^a)) = tl(M)^(ℓ^a) (SchemeAndStackFoundations Layer 0, its section on
Frobenius on line bundles, thickenings and fibres, (a)).

*Needs:* RankGapsOnThickCrosses §§2.2 and 2.3; SchemeAndStackFoundations Layer 0 (its section on
Frobenius on line bundles, thickenings and fibres); Mathlib `Nat.gcd_eq_gcd_ab`.

**Checks.**

- *Coprimality is needed in (a).* In ℤ/4, x = 2 and y = 0 have 2x = 2y and 4x = 4y, with r = 2 and
  n = 4 not coprime, but x ≠ y.
- In (b) with n = 1, T = 1 and M = O serve for every r.

Locator: OAI26lib, HermitianEndpoint/LatticeRepresentatives/Root.lean (tl_iso_coprime, neutral_root,
neutral_frob). Status: T1; proved in the collection's Lean development.

### 6.2 Lift of a root

Let s = (jet, div) be a return for (j, m, a), V a line bundle on X with V|_D = 1, T a twisted line on
X with T^n = tl(V^(p^a)) and curv(T|_D) = 1, M a line bundle on D with tl(M)^n ≅ 1 and
T|_D ≅ tl(M)^(p^a), and g ∈ Gerb(X_j) with g^n = 1 and curv T = i_j^*g. Prove that some twisted line
T′ on X_j has curv T′ = g, i_j^*T′ = T and T′|_(C_(j,m)) ≅ tl(div^*M).

Route (T1; (EB) used). K = tl(jet^*V) on X_j has curvature 1 = g^n and
i_j^*K = tl(F_a^*V) = tl(V^(p^a)) = T^n (1.2(iv)). i_j is a closed immersion with the same underlying
space, a universal homeomorphism, so the curvature clause of (L2) of RankGapsOnThickCrosses §2.8
gives T′ with curv T′ = g, T′^n = K and i_j^*T′ = T. On C_(j,m), W = T′|_(C_(j,m)) has
W^n = tl(div^*(V|_D)) = 1, by (D ⊂ X)∘div = jet∘(C_(j,m) ⊂ X_j), and κ^*W = T|_D, of curvature 1. As κ
is a surjective closed immersion, (curv W)^n = 1 and κ^*curv W = 1 give curv W = 1 (RankGapsOnThickCrosses
§2.8, (L2)). Then W^(p^a) ≅ F_a^*W = div^*κ^*W ≅ tl(div^*M)^(p^a) by 6.1(c) and 1.2(iv), and
W^n = 1 ≅ tl(div^*M)^n, so 6.1(a) with r = p^a gives W ≅ tl(div^*M).

*Needs:* 1.2; 6.1; RankGapsOnThickCrosses §§2.2, 2.3 and 2.8; RankGapsOnThickCrosses Conventions (iii);
EtaleCohomologyFoundations §F.0.4.

Locator: OAI26lib, HermitianEndpoint/LatticeRepresentatives/Root.lean (Return.lift_root); Gerbes/LiftRoot.lean
(lift_curv). Status: T1; proved in the collection's Lean development, with (EB) in universe 1 as a class
hypothesis.

### 6.3 Matching

A return s for (j, m, a), a twisted line T on X and a line bundle M on D *match at n* if for every
q ∈ ℕ and every g ∈ Gerb(X_(jp^q)) with g^n = 1 and i_(jp^q)^*g = (curv T)^(p^q) there is a twisted
line T′ on X_(jp^q) with curv T′ = g, i_(jp^q)^*T′ = T^(p^q) and
T′|_(C_(jp^q,mp^q)) ≅ tl((div∘Fr_(q,j,m))^*M). Prove: if V is a line bundle on X with V|_D = 1,
T^n = tl(V^(p^a)) and (curv T)|_D = 1, then some line bundle M on D has M^⊗n ≅ O_D, and s, T, M match
at n.

Route (T1; (EB) used). T|_D has curvature 1 and n-th power tl((V|_D)^(p^a)) = 1, so 6.1(b) with
r = p^a gives M with tl(M)^n ≅ 1, hence M^⊗n ≅ O_D (Conventions (iii), Checks), and
T|_D ≅ tl(M)^(p^a). Given q and g, apply 6.2 to the return of 1.2(v) for (jp^q, mp^q, q + a), with
T^(p^q), whose n-th power is tl(V^(p^(q+a))), and the same M.

*Needs:* 1.2; 6.1; 6.2.

**Checks.**

- *Matching at n = 1.* Every g with g^1 = 1 is 1, and T′ = 1 has i^*T′ = 1 = T^(p^q) when T = 1; with
  V = O and T = 1, M = O_D matches.

Locator: OAI26lib, HermitianEndpoint/LatticeRepresentatives/Root.lean (Matches, Return.neutral_match,
Return.match_line). Status: definition; T1; proved in the collection's Lean development.

### 7.1 Rounding in a commutative group

Let G be a commutative group with elements L_1, …, L_β, n, r ≥ 1 and digits v_i ∈ {0, …, n − 1}. Put
u_i = ⌊v_i·r/n⌋ and w_i = v_i·r − n·u_i. Prove that u_i < r, w_i < n and
lattice(v)^r·(lattice(u)^(−1))^n = lattice(w).

Route (T1). Euclidean division v_i·r = n·u_i + w_i (`Nat.div_add_mod`, of Lean's core library); v_i < n
gives u_i < r; then lattice(v)^r = lattice(u)^n·lattice(w) exponent by exponent.

*Needs:* Lean core `Nat.div_add_mod`.

**Checks.**

- n = 3, r = 2, v = (2, 1): u = (1, 0), w = (1, 2), and L_1^4·L_2^2·L_1^(−3) = L_1·L_2^2.
- *Floor, not ceiling.* With ⌈v_i·r/n⌉ in place of the floor, v = (2), n = 3, r = 2 give u = 2 = r and
  w = −2, outside both digit ranges.

Locator: OAI26lib, HermitianEndpoint/LatticeRepresentatives/Compare.lean (lattice, lattice_round). Status:
T1; proved in the collection's Lean development.

### 7.2 Small twisted lines

For line bundles L_1, …, L_β on a scheme, n ∈ ℕ, a twisted line T and a line bundle C, T is *small*
for (L, n, C) if (T·tl(C))^n = tl(lattice(w)) for some digits w_i < n. Prove that then
(curv T)^n = 1.

Route (T1). curv is a homomorphism and curv tl(·) = 1 (RankGapsOnThickCrosses §2.2).

*Needs:* RankGapsOnThickCrosses §2.2.

**Checks.**

- For n = 1 the only digit is 0, so T is small for (L, 1, C) exactly when T·tl(C) = 1; then
  curv T = curv tl(C)^(−1) = 1, the conclusion for n = 1.

Locator: OAI26lib, HermitianEndpoint/LatticeRepresentatives/Compare.lean (Small, curvature_pow). Status:
definition; T1; proved in the collection's Lean development.

### 7.3 Rounding of admissible gerbes

Let L_1, …, L_β be line bundles on X trivial along D, s a return for (j, m, a), and g ∈ Gerb(X)
admissible for (L, n) (TwistedBundlesAndHermitianPencilsPartIV §2.2). Prove that there are digits
u_i < p^a, a twisted line T on X and a line bundle M on D with curv T = g, T small for
(L, n, lattice(u)^(−1)), M^⊗n ≅ O_D, and s, T, M matching at n.

Route (T1; (EB) used). Admissibility at r = p^a, which is prime to n, gives digits v and T with
curv T = g and T^n = tl(lattice(v)^(p^a)); 7.1 with r = p^a gives u and w. V = lattice(v) has V|_D = 1,
and (curv T)|_D = g|_D = 1, so 6.3 gives M; and
(T·tl(lattice(u))^(−1))^n = tl(lattice(v)^(p^a)·lattice(u)^(−n)) = tl(lattice(w)). This is the only use
of "every r prime to n" in admissibility.

*Needs:* 6.3; 7.1; 7.2; TwistedBundlesAndHermitianPencilsPartIV §2.2.

Locator: OAI26lib, HermitianEndpoint/LatticeRepresentatives/Compare.lean (rounded). Status: T1;
proved in the collection's Lean development, with (EB) in universe 1 as a class hypothesis.

### 8.1 Cost of a twist

Let X be proper over a noetherian ring, H ample, and L a line bundle on X. Twisting by L^(−1) *costs
at most* c ∈ ℤ if for every vector bundle M regular at a, M ⊗ L^(−1) is regular at a + c. Prove: for
line bundles L_1, …, L_β there is c ≥ 0 such that for every N ∈ ℕ and all digits v_i < N, twisting by
lattice(v)^(−1) costs at most N·c.

Route (T1). L_i^(−1) is regular at some a_i, and the tensor rule gives the cost c_i = max(0, a_i + t₀);
costs add over products and powers, the empty product O costing 0, and a cost at most c is a cost at
most every c′ ≥ c, so lattice(v)^(−1) costs at most Σ_i v_i·c_i ≤ N·Σ_i c_i.

*Needs:* AlgebraicModuliForArithmeticGeometry Layer 1 (its section on regularity for an ample line
bundle, with uniform constants).

**Checks.**

- On ℙ¹ with H = O(1) and L_1 = O(1), twisting by O(−1) costs exactly 1: O is regular at −1 and O(−1)
  is regular at 0 and not at −1.
- *N = 0.* For β ≥ 1 there is no digit vector with entries below 0, and the clause is empty; for β = 0
  the only digit vector is the empty one, lattice(v) = O, and twisting by O costs 0 = 0·c.

Locator: OAI26lib, HermitianEndpoint/LatticeRepresentatives/Compare.lean (Cost.Le, Cost.box).
Status: definition; T1; proved in the collection's Lean development.

### 8.2 The regularity budget

Let L_1, …, L_β be line bundles on X. Prove: there is D₀ ∈ ℤ such that for every n ∈ ℕ, every line
bundle C on X, every twisted line T small for (L, n, C) and every twisted bundle G of finite index on
X with charge curv T: for all large q, if p^q ≡ 1 mod n, then G ⊗ T^(−p^q) is neutral and
F_(q*)(V(G ⊗ T^(−p^q))) ⊗ C^(−1) is regular at D₀.

Route (T1 given 8.1). If n = 0, or if p divides n, no q ≥ 1 has p^q ≡ 1 mod n, and the threshold
q ≥ 1 makes the clause empty; so let n ≥ 1 be prime to p, and write p^q = nt + 1 and A = T·tl(C). As
(curv T)^n = 1 (7.2), G ⊗ T^(−p^q) and G ⊗ A^(−1) are neutral, the latter with vector bundle regular at
some d depending on G. Then (G ⊗ T^(−p^q)) ⊗ tl(C)^(−p^q) = (G ⊗ A^(−1)) ⊗ tl(lattice(w))^(−t) is
regular at d + t·n·c by 8.1. By the projection formula and F_q^*C ≅ C^(p^q),
F_(q*)(N) ⊗ C^(−1) ≅ F_(q*)(N ⊗ C^(−p^q)); F_q is affine with F_q^*H ≅ H^(p^q), so F_(q*)N′ ⊗ H^μ has
the cohomology of N′ ⊗ H^(μp^q). Hence regularity at D₀ = c + 1 once p^q ≥ d, as
(c + 1)(nt + 1) ≥ d + tnc.

*Needs:* 7.2; 8.1; RankGapsOnThickCrosses §2.3; SchemeAndStackFoundations Layer 0 (its section on fibres,
the projection formula, ranks and duality of direct images along affine and finite locally free
morphisms); SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and
fibres).

**Checks.**

- *The arithmetic.* (c + 1)(nt + 1) − (d + tnc) = c + nt + 1 − d ≥ 0 whenever c ≥ 0 and
  nt + 1 = p^q ≥ d; for c = 2, n = 3, t = 2, d = 7 it is 2 + 6 + 1 − 7 = 2.
- *The threshold comes after G.* D₀ = c + 1 depends on L only; the threshold p^q ≥ d depends on G.
- *n = 0.* p^q ≡ 1 mod 0 means p^q = 1, that is q = 0, so beyond the threshold 1 nothing is asked; for
  p = 2 and n = 4 likewise no q ≥ 1 has 2^q ≡ 1 mod 4.

Locator: OAI26lib, HermitianEndpoint/LatticeRepresentatives/Compare.lean (budget). Status: T1 given 8.1;
proved in the collection's Lean development.

### 8.3 Comparison on a jet

Let k be infinite, of any characteristic (8.3 does not use the characteristic p of this layer). Prove:
for every D ∈ ℤ there is d₁ such that for all j ≥ 1, every line bundle C on X and all vector bundles
B of rank a and E of rank e on X_j: if (i_j^*B)^∨ ⊗ C is regular at d₁ and i_j^*E ⊗ C^(−1) is regular
at D, then B^⊕e hits E^⊕a at the marks of X_j. In particular (the formal library's form) this holds
over every algebraically closed field.

Route (T2). d₁ = −g₀ − t₀ − D, with t₀ and g₀ the tensor and generation constants of the rules on X.
By the tensor rule i_j^*(B^∨ ⊗ E) is regular at −g₀, hence globally generated and acyclic. So B^∨ ⊗ E is
globally generated on the jet, by the generation along thickenings of SchemeAndStackFoundations §2.27,
applied to the function t on 𝒳, a nonzerodivisor in every local ring (the total space is flat over the
base). Then Hom(B^⊕e, E^⊕a) ≅ (B^∨ ⊗ E)^⊕ae is globally generated, and the general position of
SchemeAndStackFoundations §2.26, over the infinite k, gives a morphism bijective at every mark.

*Needs:* TwistedBundlesAndHermitianPencilsPartIII §20.1; AlgebraicModuliForArithmeticGeometry Layer 1 (its
section on regularity for an ample line bundle, with uniform constants); SchemeAndStackFoundations
Layer 2 (its sections on general position and covers by unit loci, and on generation along
thickenings).

**Checks.**

- *k infinite is used.* Over 𝔽₂, on ℙ¹ with M = O, N = O(1) and the three rational points (0 : 1),
  (1 : 0) and (1 : 1), Hom(M, N) = H⁰(ℙ¹, O(1)) has the four elements 0, x, y and x + y: the zero
  morphism is bijective nowhere, and x, y and x + y vanish at (0 : 1), (1 : 0) and (1 : 1)
  respectively. So no morphism is bijective at all three, although Hom(M, N) = O(1) is globally
  generated.

Locator: OAI26lib, HermitianEndpoint/LatticeRepresentatives/Compare.lean (compare_jet);
HermitianEndpoint/LatticeRepresentatives/Jet.lean (eventually_bijective, hit_generated, hit_copies,
generated_jet). Status: T2; proved in the collection's Lean development, its declaration compare_jet
being stated over an algebraically closed field of any characteristic, the form given in particular; the
general-position lemmas it rests on (hit_generated, hit_copies) need only an infinite field, and the
infinite-field statement here rests on the general position of SchemeAndStackFoundations §2.26.

### 8.4 Comparison of samples

Let k be algebraically closed, U a panel over k, R a path of U whose total space is smooth of relative
dimension 2 over its base, and L_1, …, L_β line bundles on X. Prove: there is d₁ such that for all
j, m ≥ 1, every return s for (j, m, a), all jet templates K on C_(j,m) with allowance c, proxy rank a_K
and filtration length b_K, all n ∈ ℕ, twisted lines T, line bundles C on X and M on D, and
every vector bundle B of rank a_K on X_j: if T is small for (L, n, C), s, T, M match at n,
(i_j^*B)^∨ ⊗ C is regular at d₁, the proxy Y = B|_(C_(j,m)) ⊗ div^*M is tame (c, a_K) and Y tracks b_K
copies into some model of K at the marks, then K samples curv T at n
(TwistedBundlesAndHermitianPencilsPartIV §2.3).

Route (T2). d₁ is that of 8.3 for D = D₀ of 8.2. If n = 0, or if p divides n, no q ≥ 1 has p^q ≡ 1 mod
n, and the threshold q ≥ 1 makes the sampling clause empty; so let n ≥ 1 be prime to p. Given a twisted
bundle G of index I and charge curv T, take q large for 8.2 with p^q ≡ 1 mod n, and g′, G′ on X_(jp^q)
as in the sampling clause. Matching applies, since i_(jp^q)^*g′ = curv T = (curv T)^(p^q)
((curv T)^n = 1 by 7.2), and gives T′ with curv T′ = g′, i_(jp^q)^*T′ = T^(p^q) and
T′|_(C′) ≅ tl(ψ^*div^*M), where C′ = C_(jp^q,mp^q) and ψ = Fr_(q,j,m). E′ = G′ ⊗ T′^(−1) is
neutral. Its direct image E along the jet Frobenius is a vector bundle of rank #I·p^(3q): the total
space is smooth of dimension 3 over the perfect k, so its absolute Frobenius is finite and flat of rank
p^(3q) (SchemeAndStackFoundations Layer 0, its section on Frobenius on line bundles, (e)), and the jet
Frobenius is its base change (1.1(i)). By base change over X ⊂ X_j, the closed fibre of E is the
direct image along the jet Frobenius X_(p^q) → X of the restriction of E′ to X_(p^q), whose t-adic
layers are p^q copies of E′|_X = V(G ⊗ T^(−p^q)) (the argument of 3.1, (layers), on the jet itself),
each pushed along F_q^X; so it is an iterated extension of p^q copies of F_(q*)V(G ⊗ T^(−p^q)),
each regular at D₀ after ⊗C^(−1) by 8.2, and so is the extension. 8.3 gives B^⊕(#I·p^(3q)) hitting
E^⊕(a_K). Restricting to C_(j,m) and twisting by div^*M, Y^⊕(#I·p^(3q)) hits (E|_(C_(j,m)) ⊗
div^*M)^⊕(a_K), and base change in the cartesian square of 1.1(i) with the projection formula gives
E|_(C_(j,m)) ⊗ div^*M ≅ ψ_*(E′|_(C′) ⊗ ψ^*div^*M) ≅ ψ_*(V(G′|_(C′))). G′|_(C′) is neutral, its charge
g′|_(C′) being the curvature of T′|_(C′) ≅ tl(ψ^*div^*M), which is 1; so the module of the sampling
clause is the vector bundle it presents, and RankGapsOnThickCrossesPartII §15.2's caution does not
arise. With the proxy Y and the model it tracks into, this is the covering of
TwistedBundlesAndHermitianPencilsPartIV §2.1.

*Needs:* 1.1; 1.2; 3.1; 6.3; 7.2; 8.2; 8.3; TwistedBundlesAndHermitianPencilsPartIV §§2.1, 2.2 and 2.3;
RankGapsOnThickCrosses §§2.3 and 2.6; SchemeAndStackFoundations §0.29; SchemeAndStackFoundations Layer 0
(its section on fibres, the projection formula, ranks and duality of direct images along affine and
finite locally free morphisms); SchemeAndStackFoundations Layer 0 (its section on Frobenius on line
bundles, thickenings and fibres).

**Checks.**

- *The multiplicity is #I·p^(3q).* The jet Frobenius has rank p^(3q) = p^q·p^(2q): p^q from the jet
  direction (τ ↦ τ^(p^q) makes k[τ]/(τ^(jp^q)) free of rank p^q over k[τ]/(τ^j)) and p^(2q) from the
  surface; a multiplicity #I·p^(2q) would miss the jet direction.

Locator: OAI26lib, HermitianEndpoint/LatticeRepresentatives/Compare.lean (compare_samples); the
pushed layers, HermitianEndpoint/PathLayers.lean. Status: T2; proved in the collection's Lean
development.

### Examples

- With n = 1, every admissible g is 1 (TwistedBundlesAndHermitianPencilsPartIV §2.2), T = 1 is small
  for (L, 1, O) and matches with M = O_D, and 8.2 is the regularity of F_(q*)V(G) for neutral G.

### Dependencies

6.1 uses RankGapsOnThickCrosses §§2.2 and 2.3, SchemeAndStackFoundations Layer 0 (its section on Frobenius
on line bundles) and Mathlib. 6.2 uses 1.2, 6.1, RankGapsOnThickCrosses §§2.2, 2.3 and 2.8,
RankGapsOnThickCrosses Conventions (iii) and EtaleCohomologyFoundations §F.0.4. 6.3 uses 1.2, 6.1 and 6.2.
7.1 uses Lean's core library. 7.2 uses RankGapsOnThickCrosses §2.2. 7.3 uses 6.3, 7.1, 7.2 and
TwistedBundlesAndHermitianPencilsPartIV §2.2. 8.1 uses AlgebraicModuliForArithmeticGeometry Layer 1 (its
section on regularity for an ample line bundle). 8.2 uses 7.2, 8.1, RankGapsOnThickCrosses §2.3 and
SchemeAndStackFoundations Layer 0 (its sections on direct images along affine morphisms and on Frobenius
on line bundles). 8.3 uses TwistedBundlesAndHermitianPencilsPartIII §20.1,
AlgebraicModuliForArithmeticGeometry Layer 1 (its section on regularity for an ample line bundle) and
SchemeAndStackFoundations §§2.26 and 2.27.
8.4 uses 1.1, 1.2, 3.1, 6.3, 7.2, 8.2, 8.3, TwistedBundlesAndHermitianPencilsPartIV §§2.1, 2.2 and 2.3,
RankGapsOnThickCrosses §§2.3 and 2.6, SchemeAndStackFoundations §0.29 and SchemeAndStackFoundations
Layer 0 (its sections on direct images along affine morphisms and on Frobenius on line bundles).

## Layer 3: stabilisers, the sampler and availability

Stabiliser bundles, extensions of copies of a rank-2 bundle by trivial ones, lift to every jet after
every twist in a lattice. One bundle on a curve tracks every degree-zero line. With the rounding and
the comparison of Layer 2 they give availability, and with Part IV and the extraction statement on
codes the compression statement.

### 9.1 Stabilisers

Let U be a panel of degree d over k, of characteristic p, and R a path of U. Prove: for finitely many
line bundles L_i on X there is a vector bundle A of rank 2 on X such that for every e ∈ ℕ, with
r = p^e, there are a vector bundle S of rank 3r on X and a short exact sequence
0 → O^⊕r → S → A^⊕r → 0 such that for every 1 ≤ j ≤ r and every L in the subgroup of Pic(X) generated
by the L_i, some vector bundle of rank 3r on X_j has closed fibre isomorphic to S ⊗ L. A does not depend
on e, nor S on j or L; no smoothness and nothing on k beyond its characteristic is assumed.

Route (T2, the formal library's steps).

- (1) Three affine opens U_0, U_1, U_2, the non-vanishing loci of sections x_0, x_1, x_2 of a power of H,
  cover X (dimension 2) and trivialise every L_i (SchemeAndStackFoundations §2.26).
- (2) On this cover, three edge matrices g_0, g_1, g_2 with g_0g_1g_2 = 1 define a vector bundle.
- (3) A is the rank-2 cokernel of (x_0^(2N), x_1^(2N), x_2^(2N)), with transition matrices a. For six
  functions, the (4r) × r presentation with blocks x_c·1 (c = 0, 1, 2) and x_∗·1 + x_⇢·(cyclic shift)
  + x_π·(projection to the first coordinate) has a cokernel S with block upper-triangular transition
  matrices, diagonal blocks 1_r and a ⊗ 1_r; so 0 → O^⊕r → S → A^⊕r → 0 is exact and
  det g_i = (det a_i)^r.
- (4) With the monomials x_i^(2N) and (x_ix_j)^N, every trace-zero endomorphism class on the triple
  overlap is a sum of three traceless edge classes: the Čech H² of traceless endomorphisms of S on the
  cover vanishes, also after twisting by any line bundle trivial on the U_i. This rests on Serre
  vanishing for the kernel of (x_0, x_1, x_2) : O³ → H^ν (SchemeAndStackFoundations §2.6), which fixes
  the N of (3).
- (5) X_j is reached from X by the square-zero steps X_ν ⊂ X_(ν+1), 1 ≤ ν < j, whose ideal is generated
  by τ = t^ν and has the ideal of X as annihilator. At each step the edge matrices lift with
  prescribed determinants, and the cocycle defect is τ times a matrix a whose restriction to X is
  traceless, since det(1 + τa) = 1 + τ·tr(a) is 1 exactly when tr(a|_X) = 0. So (4), applied on X, and
  the deformation with fixed determinant of SchemeAndStackFoundations §4.26 correct it. The prescribed determinant is ρ^*δ, with ρ the map of
  1.1(ii) (j ≤ r = p^e) and δ the line bundle L³ ⊗ det A: the determinant of S ⊗ L is δ^r, as r divides
  the rank 3r, and δ^r ≅ F_e^*δ = i_j^*ρ^*δ on X.

*Needs:* 1.1; SchemeAndStackFoundations §2.6; SchemeAndStackFoundations Layer 2 (its section on
general position and covers by unit loci); SchemeAndStackFoundations Layer 4 (its section on
deformation with fixed determinant); SchemeAndStackFoundations Layer 0 (its section on Frobenius on
line bundles, thickenings and fibres); Mathlib `Matrix.det`.

**Checks.**

- *The determinant of a square-zero perturbation.* Over k[τ]/(τ²), for a = (3 5; 7 −3) with trace 0,
  det(1 + τa) = 1; for a = (3 5; 7 4), with trace 7, det(1 + τa) = 1 + 7τ.
- *j ≤ r is used.* The prescribed determinant ρ^*δ exists because F_e factors through the closed fibre
  of X_j, which needs j ≤ p^e (1.1, Checks).
- The ranks add: r + 2r = 3r, and det S = (det A)^r.

Locator: OAI26lib, HermitianEndpoint/SteinerBundles/Theorem.lean (stabilizers) and the files Cover.lean,
Realize.lean, Chain.lean, Pivot.lean, Block.lean, Filtration.lean, Denominator.lean, Split.lean, Twist.lean,
Generation.lean, One.lean, Layer.lean, Step.lean and Lift.lean of that folder. Status: T2; proved in the
collection's Lean development. The folder's name refers to the shape of the presentation in (3); no
result under that name is used.

### 9.2 Shifted stabilisers

Let U be a panel of degree d over k, of characteristic p, R a path of U, and L_1, …, L_β line bundles
on X. Prove: for every d₁ ∈ ℤ there is D₁ such that for all a ∈ ℕ, all 1 ≤ j ≤ p^a and all digits
u_i < p^a, with C = lattice(u)^(−1), some vector bundle B of rank 3p^a on X_j has (i_j^*B)^∨ ⊗ C
regular at d₁ and i_j^*B ⊗ C^(−1) of bound D₁.

Route (T1 given 9.1). Apply 9.1 to (H, L_1, …, L_β). O and A have bounds (RankGapsOnThickCrosses §3.1(i)),
so S has a bound c independent of e (long exact sequences for S and S^∨). Lift S ⊗ C ⊗ H^t, t = d₁ − c,
to B. Then (i_j^*B)^∨ ⊗ C ≅ S^∨ ⊗ H^(−t) is regular at c + t = d₁, and i_j^*B ⊗ C^(−1) ≅ S ⊗ H^t has
bound D₁ = c + |t|.

*Needs:* 9.1; RankGapsOnThickCrosses §§2.6 and 3.1.

Locator: OAI26lib, HermitianEndpoint/Proof.lean (shifted). Status: T1 given 9.1; proved in the collection's
Lean development.

### 10.1 The sampler on a curve

Let k be algebraically closed, Z integral, smooth and projective over k of dimension 1,
g = 1 − χ(O_Z), and z_1, …, z_μ (μ ≥ 1) closed points. Prove: there are N ∈ ℕ and C ∈ ℤ such that for
all large r and every finite family of line bundles M_i of degree 0 on Z, some vector bundle V of rank
r^N with r·deg V = r^N·C tracks r^N copies of every M_i at (z_1, …, z_μ). The route takes N > g − 1
and C = N·g.

Route (T2, in the formal library's order).

- A closed point y is the zero scheme of a section of the line bundle O(y) of degree 1.
- For a closed point y and a line bundle A with A ⊗ O(−ry) acyclic, h⁰(A ⊗ O(−ry)) = 1 and its section a
  unit at the points z, the map syz(A) → syz(A/A(−ry)) is bijective at the z (the kernel bundles of
  SchemeAndStackFoundations §3.9, with M′ = A(−ry)); syz(A/A(−ry)) is an iterated extension of r copies of O(−y), so, dualising, the dual of
  syz(A) tracks r copies of O(y) at the z.
- For finitely many line bundles and δ ∈ ℤ with deg L_i + δ ≥ g − 1, some A of degree δ makes every
  L_i ⊗ A acyclic (SchemeAndStackFoundations §3.10).
- For all large r and every finite family of closed points y_i this gives A of degree r + g, globally
  generated and acyclic, so h⁰(A) = r + 1, with every A ⊗ O(−r·y_i − z_l) acyclic, hence
  A ⊗ O(−r·y_i) acyclic with h⁰ = 1 and its section a unit at every z_l. So the dual of syz(A), of rank
  r and degree r + g, tracks r copies of every O(y_i).
- N-fold tensor products, twisted by a fixed line bundle T of degree −N, handle products of N points:
  V = (syz(A)^∨)^⊗N ⊗ T has rank r^N and degree N(r + g)r^(N−1) − N·r^N = N·g·r^(N−1).
- A line bundle of degree N with a nonzero section is O(y_1 + ⋯ + y_N) for closed points y_i, and for M_i
  of degree 0, M_i ⊗ T^(−1) has degree N ≥ g, hence a nonzero section (SchemeAndStackFoundations §3.2),
  hence is such a product, and V tracks r^N copies of M_i.

*Needs:* SchemeAndStackFoundations §§3.2 and 3.3; SchemeAndStackFoundations Layer 3 (its sections on
negative twists and kernel bundles on curves, and on simultaneously nonspecial twists).

**Checks.**

- *The degree.* For r = 3, g = 1 and N = 2, V has rank 9 and degree 2·4·3 − 2·9 = 6, and
  r·deg V = 18 = r^N·N·g.
- For Z = ℙ¹ (g = 0) every degree-0 line bundle is O, and N = 1, C = 0: V = syz(A)^∨ ⊗ O(−1) has rank r
  and degree 0.
- *k algebraically closed is used* at the decomposition of a degree-N line bundle with a section into
  N points; over a non-closed field such a divisor may have no rational points.

Locator: OAI26lib, HermitianEndpoint/JacobianSampling/Theorem.lean (exists_sampler), with the files
Point.lean, Power.lean, Syzygy.lean, Bundle.lean, Nonspecial.lean and Decompose.lean of that folder.
Status: T2; proved in the collection's Lean development. The folder's name notwithstanding, the
statement involves no Jacobian variety and no finite field, and holds in every characteristic.

### 10.2 Clouds

Let U be a panel over k with D smooth over k. A *cloud* with (c, r, y) on D is a vector bundle V of
rank y with r·deg V ≤ y·c that tracks y copies of some degree-0 line bundle at the marked points.
Prove: if k is algebraically closed, there are N ∈ ℕ and c ≥ 0 such that for all large r and every
finite family of degree-0 line bundles M_i on D, some cloud with (c, r, r^N) tracks r^N copies of each
M_i at the marked points.

Route (T1 given 10.1). Apply 10.1 to D, which is integral, projective and smooth of dimension 1 with
closed marked points, and to the family O_D, M_i; O_D is the witness of the cloud; c = max(0, C).

*Needs:* 10.1; RankGapsOnThickCrosses §1.2.

**Checks.**

- A degree-0 line bundle M on D is a cloud with (c, r, 1) for every c ≥ 0, tracking one copy of itself.

Locator: OAI26lib, HermitianEndpoint/LatticeRepresentatives/Tame.lean (Cloud, cloud_line, sampler).
Status: definition; T1 given 10.1; proved in the collection's Lean development.

### 10.3 Tame payloads

Let k be algebraically closed of characteristic p, U a panel over k with D smooth over k, and R a path of
U. Prove: for all b, c ∈ ℤ there is C ≥ 3 such that for all j, m ≥ 1, every return s for (j, m, a),
every cloud V with (c, p^a, y) and every vector bundle B of rank r on X_j such that i_j^*B ⊗ L^(−1) has
bound b for some line bundle L on X trivial along D, the payload div^*V ⊗ B|_(C_(j,m)), and every module
isomorphic to it, is tame (C, y·r) (TwistedBundlesAndHermitianPencilsPartIV §2.1).

Route (T2). By 1.2(iv) the restriction of the payload to D is F_a^*V ⊗ B|_D.

- Frobenius pull-backs of a cloud are regular at one constant for all a: a morphism of vector bundles
  bijective at one point of an integral projective curve is onto on H¹ (SchemeAndStackFoundations
  Layer 2, its section on top cohomology, (a)), and the tracked line has degree 0.
- deg F_a^*V = p^a·deg V ≤ y·c (SchemeAndStackFoundations §3.3, the pull-back of degrees, for the relative
  p^a-Frobenius of D followed by an automorphism of the perfect k); and
  χ(F_a^*V ⊗ E) = y·χ(E) + rank E·deg F_a^*V for E = B|_D.
- χ(E) ≤ rank E·χ(H^(b′+g₀)|_D), with b′ the bound of E and g₀ the generation constant: E^∨ ⊗ H^(b′+g₀) is
  globally generated, so E maps to rank E copies of H^(b′+g₀)|_D by a morphism bijective at the generic
  point (SchemeAndStackFoundations Layer 2, its section on top cohomology, (c)).
- The pull-back rule from X to D (RankGapsOnThickCrosses §3.1(vii), with L|_D = 1) gives b′, and the
  tensor rule gives regularity; freeness at the marks; x-flatness by 3.1 (flat).

*Needs:* 1.2; 3.1; 10.2; TwistedBundlesAndHermitianPencilsPartIV §§1.1 and 2.1; RankGapsOnThickCrosses
§§2.6 and 3.1; SchemeAndStackFoundations §3.3; SchemeAndStackFoundations Layer 2 (its section on top
cohomology, Euler characteristics under injections and generically bijective maps);
AlgebraicModuliForArithmeticGeometry Layer 1 (its section on regularity for an ample line bundle, with
uniform constants).

Locator: OAI26lib, HermitianEndpoint/LatticeRepresentatives/Tame.lean (cloud_regular, Return.tracks,
tame). Status: T2; proved in the collection's Lean development.

### 11.1 Availability

Prove the availability statement of TwistedBundlesAndHermitianPencilsPartIV §2.4, which is the
following: for every algebraically closed field k of characteristic p, every panel U over k, every path R
of U whose total space is smooth of relative dimension 2 over its base, with X and D smooth over k, and
all line bundles L_1, …, L_β on X trivial along D, there are c ∈ ℤ with c ≥ 3 and A ∈ ℕ such that
(R, L) is abundant with (c, A): for all j, m ≥ 1, every n ≥ 1 prime to p and every finite family
(g_ι) in Gerb(X) of elements admissible for (L, n), some jet templates on C_(j,m) with allowance c and
limit (j + m)^A sample every g_ι at n. (c, A) depend on (U, R, L) only, the templates on
(j, m, n, the family). No bound on the twisted bundles of the sampling clause is assumed; the threshold
in q comes after them.

Route (T1 given 1.2, 7.3, 8.4, 9.2, 10.2 and 10.3; (EB) used through 7.3). Constants, in order: d₁ of 8.4;
D₁ of 9.2 for d₁; N, c and a threshold r₀ of 10.2; C ≥ 3 of 10.3 for (D₁, c); and
A = (t + p)·max(β, N + 2) with t = max(r₀, 3), so that for every h ≥ 2 the least power r = p^a exceeding
h^t has h ≤ r, r₀ ≤ r, r^β ≤ h^A and 3r·r^N ≤ h^A (r ≤ p·h^t ≤ h^(t+p)). The statement takes (C, A).
Given j, m ≥ 1, n ≥ 1 prime to p and an admissible family (g_ι):

- take r = p^a for h = j + m; then j, m ≤ r, and a return s for (j, m, a) exists (1.2(iii));
- for each ι, 7.3 gives (u_ι, T_ι, M_ι), and M_ι has degree 0 as M_ι^⊗n ≅ O_D;
- 10.2 gives one cloud V with (c, r, r^N) tracking r^N copies of every M_ι;
- 9.2 gives B_u for each digit vector u ∈ {0, …, r − 1}^β;
- the templates: proxy rank 3r, filtration length r^N, r^β models
  model_u = div^*V ⊗ B_u|_(C_(j,m)), tame (C, r^N·3r) by 10.3 (L = lattice(u)^(−1) is trivial along D);
  r^β and r^N·3r are at most (j + m)^A;
- for g_ι, 8.4 applies with T_ι (small for (L, n, lattice(u_ι)^(−1)) and matching), M_ι and
  B = B_(u_ι): the proxy B_(u_ι)|_(C_(j,m)) ⊗ div^*M_ι is tame (C, 3r) by 10.3 for the cloud M_ι with
  (c, r, 1), and it tracks r^N copies into model_(u_ι), since V tracks r^N copies of M_ι at the marked
  points, and pull-back along div, which maps marks to marks, and tensoring with B_(u_ι)|_(C_(j,m)) keep
  tracking (Conventions (ii)). So the templates sample curv T_ι = g_ι at n.

*Needs:* 1.2; 7.3; 8.4; 9.2; 10.2; 10.3; TwistedBundlesAndHermitianPencilsPartIV §2.4;
TwistedBundlesAndHermitianPencilsPartII Conventions (i); Mathlib `exists_nat_pow_near`.

**Checks.**

- *The scale.* For p = 2, r₀ = 3, β = 2 and N = 1: t = 3, A = 5·3 = 15, and for h = 2 the least power of
  2 exceeding 2³ is r = 16, with 2 ≤ 16, 3 ≤ 16, 16² = 2^8 ≤ 2^15 and 3·16·16 = 768 ≤ 2^15. The summand p
  in t + p is needed: with A = t·max(β, N + 2) = 9 instead, 3·16·16 = 768 > 2^9 = 512.
- *X smooth over k is implied.* X is the fibre of the total space over a k-point of the base, and the
  total space is smooth of relative dimension 2 over the base, so X is smooth of dimension 2 over k; the
  hypothesis is part of the statement of TwistedBundlesAndHermitianPencilsPartIV §2.4 and is not used by
  the route.
- For n = 1 every admissible g is 1, and sampling 1 at n = 1 still asks the templates to cover the
  Frobenius pushes of neutral twisted bundles; the route supplies them with T_ι = 1 and M_ι = O_D.

Locator: OAI26lib, HermitianEndpoint/Spec.lean (Admissible, Samples, Abundant, Available);
HermitianEndpoint/Proof.lean (scale, abundant, the instance of Available). Status: stated exactly; T1
given 7.3–10.3; proved in the collection's Lean development, the instance taking (EB) in universe 1 and
closed in Assembly/TateSurface.lean (Endpoint.Available.functionBSD).

### 11.2 The endpoint statements and compression

Prove:

- (a) the three endpoint statements of Part IV hold: availability (TwistedBundlesAndHermitianPencilsPartIV
  §2.4), good pushes (TwistedBundlesAndHermitianPencilsPartIV §3.1) and vanishing on dilated families
  (TwistedBundlesAndHermitianPencilsPartIV §3.2);
- (b) the compression statement Comp(k) of TwistedBundlesAndHermitianPencilsPartIV §12.1 holds with no
  hypothesis for every algebraically closed field k of characteristic p, and so does its geometric form:
  for every such k, every panel U of degree d over k with U.X smooth over k and all deformation data Δ
  for U (TwistedBundlesAndHermitianPencilsPartIII §24.1), there is A ∈ ℕ such that for every
  n ≥ 1 prime to p at which Δ is sufficient, every root datum z of order n on Spec k and every
  curve-zero α ∈ H²(U.X, D_U; ℤ/n), there are g ∈ Gerb(U.X)
  carrying the pair class c_Δ·α along z pulled back to U.X (TwistedBundlesAndHermitianPencilsPartIV
  §0.3), r ≥ 1, and twisted bundles G_i (i < n) of index {0, …, r − 1} and charge g^i forming a family
  compressed of degree A (RankGapsOnThickCrossesPartII §15.2). Here c_Δ is the scalar of Δ.

Route (T1). (a) is 11.1, 3.1 and 4.1. (b) Let k be algebraically closed of characteristic p. The
extraction statement Extract(k) of TwistedBundlesAndHermitianPencilsPartIV Conventions (v) holds: its
clauses (i)–(iv) are RankTestsAndBlockApproximationPartII §§4.1–4.4, which hold over every field, and
its clause (v), an extractor for k and every setup, is RankTestsAndBlockApproximationPartII §6.4, which
asks #k ≥ 2d and so applies to the infinite field k for every d. TwistedBundlesAndHermitianPencilsPartIV
§12.1 derives Comp(k) from the three endpoint statements, which hold by (a), and Extract(k); it derives
the geometric form from Comp(k).

*Needs:* 3.1; 4.1; 11.1; TwistedBundlesAndHermitianPencilsPartIV Conventions (v);
TwistedBundlesAndHermitianPencilsPartIV §§0.3, 2.4, 3.1, 3.2 and 12.1;
TwistedBundlesAndHermitianPencilsPartIII §§24.1 and 24.2; TwistedBundlesAndHermitianPencils
Conventions (iii); TwistedBundlesAndHermitianPencils §4.4; RankGapsOnThickCrossesPartII §15.2;
RankTestsAndBlockApproximationPartII §§4.1–4.4 and 6.4.

Locator: OAI26lib, Assembly/TateSurface.lean (Endpoint.PushGood.functionBSD, Endpoint.DilateVanish.functionBSD,
Endpoint.Available.functionBSD, Coding.Extraction.functionBSD, Carrier.Compression.functionBSD). Status:
T1; the closed terms named are the formal library's, the last taking the four before it and the formal
library's term for the common rank of Part IV.

### Examples

- On ℙ¹ (g = 0), 10.1 is the statement that the dual of the kernel bundle of a line bundle of degree r,
  twisted by O(−1), is a bundle of degree 0 that receives, from an iterated extension of r copies of
  O(y) ⊗ O(−1) = O, a morphism bijective at the given points.
- For a single line bundle L_1 = O and n = 1, 9.2 with a = 0 gives a bundle of rank 3 on X_1 = X (j ≤ p^0
  forces j = 1, and the only digit is u = 0). The route of 11.1 never takes a = 0: it takes
  r = p^a > (j + m)^t ≥ 2³ = 8, and with β = 1 its templates have r^β = r models div^*V ⊗ B_u|_(C_(j,m)),
  one for each digit u < r. For p = 2, j = m = 1 and r₀ ≤ 3 (so t = 3) this is r = 16: sixteen models,
  each B_u of rank 3·16 = 48 on X_1 = X. The statement of 11.1 asks only for at most (j + m)^A models.

### Dependencies

9.1 uses 1.1, SchemeAndStackFoundations §§2.6, 2.26 and 4.26, SchemeAndStackFoundations Layer 0 (its
section on Frobenius on line bundles) and Mathlib. 9.2 uses 9.1 and RankGapsOnThickCrosses §§2.6 and
3.1. 10.1 uses SchemeAndStackFoundations §§3.2, 3.3, 3.9 and 3.10. 10.2 uses 10.1 and
RankGapsOnThickCrosses §1.2. 10.3 uses 1.2, 3.1, 10.2, TwistedBundlesAndHermitianPencilsPartIV §§1.1
and 2.1, RankGapsOnThickCrosses §§2.6 and 3.1, SchemeAndStackFoundations §3.3,
SchemeAndStackFoundations Layer 2 (its section on top cohomology) and
AlgebraicModuliForArithmeticGeometry Layer 1 (its section on regularity for an ample line bundle). 11.1
uses 1.2, 7.3, 8.4, 9.2, 10.2, 10.3, TwistedBundlesAndHermitianPencilsPartIV §2.4,
TwistedBundlesAndHermitianPencilsPartII Conventions (i) and Mathlib. 11.2 uses 3.1, 4.1, 11.1,
TwistedBundlesAndHermitianPencilsPartIV Conventions (v),
TwistedBundlesAndHermitianPencilsPartIV §§0.3, 2.4, 3.1, 3.2 and 12.1,
TwistedBundlesAndHermitianPencilsPartIII §§24.1 and 24.2, TwistedBundlesAndHermitianPencils
Conventions (iii), TwistedBundlesAndHermitianPencils §4.4, RankGapsOnThickCrossesPartII §15.2 and
RankTestsAndBlockApproximationPartII §§4.1–4.4 and 6.4.

## Layer 4: the exclusion statement from bounded exponent

Let k be a field of characteristic p and B a board of degree d and scale q_B over k
(RankGapsOnThickCrosses §1.3, the integer it calls q) with surface X, curve D and tilt Q; the pair
(X, D) is that of TwistedBundlesAndHermitianPencils §4.3. A board's panel has X and D smooth over k.
exp_ζ is the map of TwistedBundlesAndHermitianPencils Conventions (iii), and, over an algebraically
closed k, β_ζ is the Brauer image of TwistedBundlesAndHermitianPencils §4.4. The section shows that a
level not bad at x kills a multiple of the Brauer image, turns bounded exponent and compression into the
bound, and assembles the exclusion statement.

### 12.1 Levels that are not bad kill Brauer images

Given injectivity at the generic point (TwistedBundlesAndHermitianPencils §3.1): if L = (N, g, c) is a
level of B (RankGapsOnThickCrosses §2.8), ζ a root datum of order N on X, g carries the pair class u·v
along ζ (TwistedBundlesAndHermitianPencilsPartIV §0.3; v ∈ H²(X, D; ℤ/N), u ∈ ℕ) and L is not bad at
x ∈ ℤ, then (|x|·u)·exp_ζ(π v) = 0 in H²(X, 𝔾_m). For k algebraically closed and ζ pulled back from
Spec k, exp_ζ(π v) = β_ζ(v).
In particular (the formal library's form) this holds for every board over an algebraically closed field of
characteristic p.

Route (T1 given the cited statements). g^x carries the pair class x·u·v, hence the class π(xuv)
(TwistedBundlesAndHermitianPencilsPartIV §0.3), and has a generic line, L not being bad at x. X is
projective, smooth and integral over k (a board is a panel with X and D smooth, RankGapsOnThickCrosses
§1.3), hence noetherian and integral with regular local rings, and N ≠ 0 in k, so N is invertible on X
and TwistedBundlesAndHermitianPencilsPartIV §0.7, through TwistedBundlesAndHermitianPencils §3.1,
gives exp_ζ(π(xuv)) = x·u·exp_ζ(π v) = 0; the sign of x does not matter. Over an algebraically
closed k, the formal library's form, this step is TwistedBundlesAndHermitianPencilsPartIV §0.4, the
case of its §0.7 for smooth integral schemes of finite type.

*Needs:* TwistedBundlesAndHermitianPencils §§3.1, 4.3 and 4.4;
TwistedBundlesAndHermitianPencilsPartIV §§0.3, 0.4 and 0.7; RankGapsOnThickCrosses §§1.3 and 2.8.

**Checks.**

- With N = 1 the only level is (1, 1, 1), H²(X, D; ℤ/1) = 0, and the conclusion is 0 = 0.
- x = 0 gives nothing: g^0 = 1 always has a generic line, and (0·u)·exp_ζ(π v) = 0.

Locator: OAI26lib, BoundedGerbeExponent/Arithmetic.lean (br_kill, a private lemma, reached through
exclusion_of_boundedExponent). Status: T1 given the cited statements;
proved in the collection's Lean development.

### 12.2 The bound from bounded exponent

Let k be algebraically closed. Given injectivity at the generic point (TwistedBundlesAndHermitianPencils
§3.1) and the compression statement (TwistedBundlesAndHermitianPencilsPartIV §12.1): let ℓ ≠ p be prime,
B have bounded exponent (RankGapsOnThickCrossesPartII §15.3), Δ be deformation data for the panel of B
(TwistedBundlesAndHermitianPencilsPartIII §24.1) sufficient at ℓ^t for every t ≥ 0
(TwistedBundlesAndHermitianPencilsPartIII §24.2), and f an endomorphism of the pair (X, D)
with underlying morphism Q. Then the bound holds for (f, ℓ, q_B) (TwistedBundlesAndHermitianPencils §4.4)
with constant κ·c_Δ: c_Δ is the scalar of Δ, and κ is given by bounded exponent at the degree A that
compression gives for (the panel of B, Δ). The panel of B has U.X smooth over k, as the geometric form
of compression asks (TwistedBundlesAndHermitianPencilsPartIV §12.1 derives that form from the
compression statement).

Route (T1 given the cited statements).

- (1) Compression for (the panel of B, Δ) gives A; bounded exponent at A gives κ.
- (2) Given t, a root datum ζ of order ℓ^t on Spec k and a curve-zero v ∈ H²(X, D; ℤ/ℓ^t) with
  f^*v = q_B·v: ℓ^t is prime to p, hence nonzero in k, and compression (n = ℓ^t, sufficiency at ℓ^t, ζ,
  α = v) gives g ∈ Gerb(X) carrying the pair class c_Δ·v along ζ pulled back to X, r ≥ 1 and twisted
  bundles G_i (i < ℓ^t) of index {0, …, r − 1} with charge g^i, compressed of degree A.
- (3) f^*g carries f^*(c_Δ·v) = c_Δ·q_B·v along ζ (Q is over k), and g^(q_B) carries q_B·c_Δ·v; so
  g^(q_B)/Q^*g carries the pair class 0, and TwistedBundlesAndHermitianPencilsPartIV §0.3 gives a twisted
  line c with curv c = g^(q_B)/Q^*g, c^(ℓ^t) = 1 and c|_D = 1. With g^(ℓ^t) = 1 and g|_D = 1,
  L = (ℓ^t, g, c) is a level.
- (4) g|_(D_m) = 1 for every m (RankGapsOnThickCrosses §2.8(i)), so (G_i) is an admissible family for
  (L, A, r) (RankGapsOnThickCrossesPartII §15.2); bounded exponent gives x ≠ 0 with |x| ≤ κ and L not bad
  at x.
- (5) 12.1 with u = c_Δ: b = |x|·c_Δ has 1 ≤ b ≤ κ·c_Δ and b·β_ζ(v) = 0.

*Needs:* 12.1; TwistedBundlesAndHermitianPencils §§3.1, 4.3 and 4.4;
TwistedBundlesAndHermitianPencilsPartIV §§0.3 and 12.1;
TwistedBundlesAndHermitianPencilsPartIII §§24.1 and 24.2; RankGapsOnThickCrosses §§1.3
and 2.8; RankGapsOnThickCrossesPartII §§15.2 and 15.3.

**Checks.**

- *b ≥ 1.* x ≠ 0 and c_Δ ≥ 1 give b ≥ 1; with b = 0 allowed the bound would hold for everything
  (TwistedBundlesAndHermitianPencils §4.4, Checks).
- *The constant does not depend on t.* κ is chosen from A, before t, and c_Δ is fixed by Δ.

Locator: OAI26lib, BoundedGerbeExponent/Arithmetic.lean (bound_of_exponent, a private lemma, reached
through exclusion_of_boundedExponent). Status: T1 given the cited
statements; proved in the collection's Lean development.

### 12.3 The exclusion statement

Let p be a prime. Given injectivity at the generic point (TwistedBundlesAndHermitianPencils §3.1), the
compression statement (TwistedBundlesAndHermitianPencilsPartIV §12.1) and the geometric deformation
statement (TwistedBundlesAndHermitianPencilsPartIII §25.1): if every board over every
algebraically closed field of characteristic p has bounded exponent, then Excl(p) holds
(TwistedBundlesAndHermitianPencils §4.5). In particular (the formal library's form), given the same three
statements and bounded exponent for every board over every algebraically closed field of prime
characteristic, Excl(p) holds for every prime p.

Route (T1 given the cited statements). Let k be an algebraically closed field algebraic over 𝔽_p, Y an
integral surface over k and ℓ ≠ p. The geometric deformation statement gives a panel U of degree d with
φ : U.X → Y over k, an isomorphism over a nonempty open of Y, with U.X and D_U smooth over k, and
deformation data Δ sufficient at every ℓ^t. Take X = U.X, D = D_U, g = φ and the inclusion of D: X is a
surface over k that is integral, and D, projective, smooth and integral of dimension 1, is a curve over
k (TwistedBundlesAndHermitianPencils Conventions (ii); RankGapsOnThickCrosses §1.2). By
RankGapsOnThickCrosses §1.4(ii), for all sufficiently divisible n the panel carries a board of scale
p^n whose tilt is the germ F_n (TwistedBundlesAndHermitianPencils §4.1: the tilt is the base change of
the p^n-power Frobenius of a model, and models give the same germ for all sufficiently divisible n). For
an endomorphism f of the pair with underlying morphism F_n, 12.2 gives the bound for (f, ℓ, p^n).

*Needs:* 12.2; TwistedBundlesAndHermitianPencils §§3.1, 4.1, 4.3, 4.4 and 4.5;
TwistedBundlesAndHermitianPencilsPartIV §12.1; TwistedBundlesAndHermitianPencilsPartIII §25.1;
RankGapsOnThickCrosses §§1.2 and 1.4;
RankGapsOnThickCrossesPartII §15.3.

**Checks.**

- *ℓ = p is excluded* by Excl(k) itself; for ℓ = p the bound holds trivially
  (TwistedBundlesAndHermitianPencils §4.4, Checks), and the geometric deformation statement gives data
  only for ℓ ≠ p.
- *Sufficiently divisible n.* The board of RankGapsOnThickCrosses §1.4(ii) exists for every positive
  multiple of an n₀, matching the quantifier of Excl(k).

Locator: OAI26lib, BoundedGerbeExponent/Arithmetic.lean (exclusion_of_boundedExponent), which takes bounded
exponent over every algebraically closed field of prime characteristic; SurfaceTate/Exclusion.lean
(Bound, Exclusion). Status: T1 given the cited statements; proved in the collection's Lean development.

### 12.4 The formal library's instance

Let p be a prime. Given the following seven statements, Excl(p) holds
(TwistedBundlesAndHermitianPencils §4.5):

- (1) the expansion law (RankGapsOnThickCrossesPartII §8.3);
- (2) the push law (RankGapsOnThickCrossesPartII §15.1);
- (3) the rank test with its planar input, in the form in which RankGapsOnThickCrossesPartII §15.3
  takes it: the recipe exclusion over every algebraically closed field of characteristic p
  (RankTestsAndBlockApproximation §6.2), which is the hypothesis of its §15.3(i), whose route applies
  the detector exclusion of RankTestsAndBlockApproximation §8.7, the planar input being the price
  systems on ℝ² with Euclidean wires of PlanarPricesInPositiveCharacteristic §6.4, from which its
  §15.3(ii) obtains the recipe exclusion;
- (4) the score gap on a board (RankGapsOnThickCrossesPartII §14.3);
- (5) injectivity at the generic point (TwistedBundlesAndHermitianPencils §3.1);
- (6) the compression statement (TwistedBundlesAndHermitianPencilsPartIV §12.1);
- (7) the geometric deformation statement (TwistedBundlesAndHermitianPencilsPartIII §25.1).

These are the seven inputs of the formal library's term, one argument each.

Route (T1 given the cited statements). From (1)–(4), RankGapsOnThickCrossesPartII §15.3 gives bounded
exponent for every board over every algebraically closed field of characteristic p; with (5)–(7), 12.3
gives Excl(p).

*Needs:* 12.3; RankGapsOnThickCrossesPartII §§8.3, 14.3, 15.1 and 15.3; RankTestsAndBlockApproximation
§§6.2 and 8.7; PlanarPricesInPositiveCharacteristic §6.4; TwistedBundlesAndHermitianPencils §§3.1 and 4.5;
TwistedBundlesAndHermitianPencilsPartIV §12.1; TwistedBundlesAndHermitianPencilsPartIII §25.1.

Locator: OAI26lib, BoundedGerbeExponent/UniformBound.lean (boundedExponent, exclusion), with the inputs at
their lines of use in BoundedGerbeExponent/Arithmetic.lean; closed in Assembly/TateSurface.lean
(SurfaceTate.Exclusion.functionBSD). Status: T1 given the cited statements; proved in the collection's
Lean development.

### Examples

- On every board the level with N = 1 is (1, 1, 1) (RankGapsOnThickCrosses §2.8, Checks): 12.1 reads
  0 = 0, and in 12.2 the case t = 0 is met with b = 1.

### Dependencies

12.1 uses TwistedBundlesAndHermitianPencils §§3.1, 4.3 and 4.4,
TwistedBundlesAndHermitianPencilsPartIV §§0.3, 0.4 and 0.7 and RankGapsOnThickCrosses §§1.3 and 2.8.
12.2 uses 12.1, TwistedBundlesAndHermitianPencils §§3.1, 4.3 and 4.4,
TwistedBundlesAndHermitianPencilsPartIV §§0.3 and 12.1, TwistedBundlesAndHermitianPencilsPartIII §§24.1
and 24.2, RankGapsOnThickCrosses §§1.3 and 2.8
and RankGapsOnThickCrossesPartII §§15.2 and 15.3. 12.3 uses 12.2, TwistedBundlesAndHermitianPencils
§§3.1, 4.1, 4.3, 4.4 and 4.5, TwistedBundlesAndHermitianPencilsPartIV §12.1,
TwistedBundlesAndHermitianPencilsPartIII §25.1, RankGapsOnThickCrosses §§1.2 and 1.4 and
RankGapsOnThickCrossesPartII §15.3. 12.4 uses 12.3, RankGapsOnThickCrossesPartII §§8.3, 14.3, 15.1 and
15.3, RankTestsAndBlockApproximation §§6.2 and 8.7, PlanarPricesInPositiveCharacteristic §6.4,
TwistedBundlesAndHermitianPencils §§3.1 and 4.5, TwistedBundlesAndHermitianPencilsPartIV §12.1 and
TwistedBundlesAndHermitianPencilsPartIII §25.1.

## Downstream consumers

- A roadmap that reaches the Tate conjecture for divisors on smooth projective schemes of dimension at
  most two over finite fields combines 12.3 or 12.4, with their named inputs, and the deductions of
  TwistedBundlesAndHermitianPencils §§5.2 and 5.3(b), which take the exclusion statement as a
  hypothesis. DivisorClassesOnSurfacesOverFiniteFields states that conjecture, finiteness of
  Tate–Shafarevich groups and the Birch and Swinnerton-Dyer formula for abelian varieties over global
  function fields given named inputs (DivisorClassesOnSurfacesOverFiniteFields §§9.1, 10.3, 10.5, 10.7
  and 10.8, the last two on the formal library's route to the function-field headline); the comparison
  under Scope and ownership below records which inputs of the formal library's route to the surface
  statement this roadmap's statements account for.
- Any later roadmap that needs regularity under a fixed pull-back (0.1), the push and dilation laws over
  perfect fields (3.1, 4.1), one bundle tracking every degree-zero line on a curve (10.1) or the
  unconditional compression statement (11.2) can cite them.

## Scope and ownership

This roadmap owns: regularity under a fixed pull-back (0.1, a general statement that belongs in
AlgebraicModuliForArithmeticGeometry Layer 1, after its section on regularity for an ample line
bundle, with uniform constants); the factorisation of Frobenius through the closed fibre of a jet and returns (1.1(ii), 1.2);
the proofs of the push laws and the dilation laws over perfect fields (3.1, 4.1); roots of twisted lines,
their lifts along returns and matching (6.1–6.3); rounding of charges and small twisted lines
(7.1–7.3); the cost of a twist, the regularity budget and the comparisons on jets and of samples
(8.1–8.4); stabilisers and shifted stabilisers (9.1–9.2); the sampler on a curve, clouds and tame
payloads (10.1–10.3); availability and the unconditional compression statement (11.1–11.2); and the
exclusion statement from bounded exponent with the formal library's instance (12.1–12.4).

Six general statements that the layers above use are sections of SchemeAndStackFoundations, at the end
of the layers whose subjects they are (Exact supplier contracts below): Frobenius through a thickening
(§0.32), general position and covers by unit loci (§2.26), generation along thickenings (§2.27),
negative twists and kernel bundles on curves (§3.9), simultaneously nonspecial twists (§3.10) and
deformation with fixed determinant (§4.26). SchemeAndStackFoundations §0.26 makes some power of the
absolute Frobenius of an 𝔽_p-scheme of finite type factor through a finite universal homeomorphism
onto it; §0.32 holds on every scheme of characteristic p and gives the exponent a itself from the
vanishing of the p^a-th powers of the ideal, with an affine factor ρ and ρ∘i = F_a^Z, which 1.1(ii), and
through it 1.2 with j ≤ p^a, need. Nonspecial twists are a statement on curves of
SchemeAndStackFoundations Layer 3, beside its degree bounds; AlgebraicCurves places nonspecial
refinements outside its scope.

It leaves to named roadmaps:

- to TwistedBundlesAndHermitianPencils: root data and exp_ζ (Conventions (iii)), injectivity at the
  generic point (§3.1), Frobenius germs (§4.1), pairs and relative classes (§4.3), curve-zero classes,
  Brauer images and the bound (§4.4), the exclusion statement Excl(k) and Excl(p) as definitions (§4.5),
  and the deductions of its Layer 5;
- to TwistedBundlesAndHermitianPencilsPartII: line bundles trivial along a closed subscheme (Convention
  (i)). The endpoint sheet of TwistedBundlesAndHermitianPencilsPartII §4.3, to which the formal library
  applies availability through the deformation data, is not used by any statement here;
- to TwistedBundlesAndHermitianPencilsPartIII: paths and jets (§20.1), dilated families (§20.2),
  deformation data (§24.1), sufficiency (§24.2) and the geometric deformation statement (§25.1);
- to TwistedBundlesAndHermitianPencilsPartIV: its Conventions, including the maps Fr_(q,m) and
  Fr_(q,j,m); pair classes and the vanishing of exp_ζ on carried classes with a generic line
  (§§0.3, 0.4 and 0.7); x-flat, fit and good modules, iterated extensions and hits on C_(j,m)
  (§§1.1–1.2); tame modules, jet templates, admissibility, sampling and the
  availability statement (§§2.1–2.4); the push and dilation laws and the two named statements
  (§§3.1–3.2); the extraction statement as a definition (Conventions (v)); and the compression
  statement and its geometric form, derived from the three endpoint statements and the extraction
  statement (§12.1). This roadmap gives the routes of the three endpoint statements and does not
  restate their notions;
- to RankGapsOnThickCrosses: (EB) (Convention (iii)), flags, panels and marked points (§§1.1–1.2), tilts
  and boards (§§1.3–1.4), the cochain model, twisted lines, Gerb(X), twisted bundles, charge and
  neutrality (§§2.1–2.3), bounds (§2.6), lifting of roots and levels (§2.8), and the rules applied to
  classes (§3.1);
- to RankGapsOnThickCrossesPartII: the expansion law (§8.3), the score gap (§14.3), the push law (§15.1),
  frames, hits, compressed and admissible families (§15.2) and bounded exponent (§15.3);
- to RankTestsAndBlockApproximation and PlanarPricesInPositiveCharacteristic: the recipe exclusion
  (§6.2) and the detector exclusion (§8.7) of the first and the price systems with Euclidean wires of the
  second (§6.4), named as inputs of 12.4;
- to RankTestsAndBlockApproximationPartII: goodness of codes from layers, of extensions, of finite
  products and of iterated extensions (§§4.1–4.4) and the existence of extractors (§6.4), which give the
  extraction statement over every algebraically closed field;
- to SchemeAndStackFoundations, AlgebraicModuliForArithmeticGeometry, EtaleCohomologyFoundations and
  NashBlowups: the classical inputs, cited at their sections.

**What this roadmap does not assert.** 12.3 and 12.4 are implications from the statements they name.
This roadmap asserts neither the exclusion statement without those inputs, nor the strong property of
TwistedBundlesAndHermitianPencils §5.2 without its hypothesis, nor the theorems of the manuscript
OAI26TCD; compression (11.2) is asserted, as the three endpoint statements it rests on are proved here
and the extraction statement it also rests on holds over every algebraically closed field by
RankTestsAndBlockApproximationPartII §§4.1–4.4 and 6.4.

**The formal route to the surface statement.** The formal library OAI26lib reaches its surface
headline, the predicate (C_ℚ), from a strong form with further inputs, and the strong form from an
exclusion statement whose closed term takes seven inputs (Assembly/TateSurface.lean).
DivisorClassesOnSurfacesOverFiniteFields §9.1 derives the surface statement on another route, from a
planar input and the three joint statements of DivisorClassesOnSurfacesOverFiniteFields §§7.3, 8.4 and
8.5, named inputs there in the manuscript's form. TwistedBundlesAndHermitianPencils states the
exclusion statement (§4.5) and derives the strong form from it (§5.2). 12.4 proves the exclusion
statement, in the formal library's form, from the seven inputs, each stated in a section of this family
or of its suppliers: the expansion law (RankGapsOnThickCrossesPartII §8.3), the push law
(RankGapsOnThickCrossesPartII §15.1), the rank test with its planar input
(RankTestsAndBlockApproximation §§6.2 and 8.7 with PlanarPricesInPositiveCharacteristic §6.4, through
RankGapsOnThickCrossesPartII §15.3), the score gap (RankGapsOnThickCrossesPartII §14.3), injectivity at
the generic point (TwistedBundlesAndHermitianPencils §3.1), compression
(TwistedBundlesAndHermitianPencilsPartIV §12.1, with 11.2) and geometric deformation
(TwistedBundlesAndHermitianPencilsPartIII §25.1). So the exclusion statement of the formal
route is discharged in the formal library's form from its seven inputs, and with
TwistedBundlesAndHermitianPencils §5.2 so is the step from those inputs to the strong form. Not
discharged here: the joint statements of DivisorClassesOnSurfacesOverFiniteFields §§7.3, 8.4 and 8.5,
the passage from the strong form to (C_ℚ), and the planar input, which is
PlanarPricesInPositiveCharacteristic's.

**Comparison with the manuscript.** The manuscript OAI26TCD reaches its surface theorem in §12
(pp. 56–61), which Layers 1–3 replace; one line per difference.

- The scales of display (12.1), in the opening of §12 (p. 56), take J = Q, m a power of ℓ dividing n
  and L = Q²; here r = p^a ≥ j + m and a Frobenius exponent with p^q ≡ 1 mod n, and nothing divides n.
- The manuscript's map of pairs on two branches is here the return of 1.2, on one curve with two
  exponents.
- Its bijectivity of the pull-back on H²(·, ·; μ_n) by topological invariance is here 6.2, which lifts
  twisted lines with a fixed n-th power.
- Its class as the gerbe of n-th roots of a line bundle, from Lemma 10.3 (p. 49), Kummer theory and the
  divisibility of Pic⁰, is here a hypothesis, admissibility for every r prime to n, supplied in Part IV
  from deformation data.
- Its rounding of coefficients with a pointed gerbe of m-th roots and a carrier of rank m^κ
  (Proposition 10.7, p. 51) is here Euclidean division of v_i·p^a by n (7.1–7.3), with no rounded gerbe and no
  carrier, and an ordinary bundle of rank 3p^a (9.1–9.2).
- Its line of charges (1, −1) with a map invertible at the crossing, lifted through the jet layers, is
  here 8.1–8.4: the bound comes from dividing regularity by p^q, and Y^⊕e hits E^⊕a.
- The manuscript extends neither the map of pairs nor the divisors over the jet; here S ⊗ L lifts to the
  jet (9.1).
- Its rounded tuples (Definition 12.2, p. 59) are here the covering of TwistedBundlesAndHermitianPencilsPartIV §2.1, two arrows of
  modules; tuples occur only in Part IV.
- Its sampling of §12.3 (p. 59), a divisor built by Riemann–Roch one point at a time, a grid of L = Q²
  points and a second use of Lemma 12.1 (p. 57), is here 10.1–10.2: one bundle tracking every degree-0 line,
  with no grid, no family and no second interpolation.
- Its list of polynomially many entries of polynomial dimension is here at most (j + m)^A models of rank
  at most (j + m)^A.
- Its §12.4 (p. 61) derives a contradiction with Theorem 2.7 (p. 9) under the hypothesis that the cycle
  map fails; Layer 4 proves a bound uniform in the exponent t, with no such hypothesis, and the pole
  order has no counterpart here. The comparison of Theorem 3.11 (p. 21) with the formal library's three
  classes is TwistedBundlesAndHermitianPencils's.

**The formal library.** OAI26lib's folder HermitianEndpoint, 52 files, holds the statements of Layers
1–3: they concern vector bundles on the jets of a path and on the thickenings of its curve,
pushforwards along powers of the absolute Frobenius and charges rounded by Euclidean division of digits,
and contain no Hermitian or Fermat surface, no finite field, no Jacobian variety, no torsor and no
lattice reduction. Its statements are made for every panel, path and dilated family with the hypotheses
written; the library applies availability to the endpoint sheet of TwistedBundlesAndHermitianPencilsPartII
through the deformation data of TwistedBundlesAndHermitianPencilsPartIII, and good pushes and vanishing to
the panels and dilated families of Part IV. Its folder BoundedGerbeExponent holds Layer 4, and its
Assembly/TateSurface.lean the closed terms. Fields algebraic over a finite field enter only in 12.3. The
library is consulted as text; it is not built against the pins.

## Exact supplier contracts

### From Mathlib

- `Nat.gcd_eq_gcd_ab` (Bézout coefficients; 6.1).
- `Nat.div_add_mod` (Euclidean division; 7.1), a declaration of Lean's core library
  (Init/Data/Nat/Div/Basic.lean) that Mathlib imports.
- `exists_nat_pow_near` (a power of l between h^t and l·h^t; 11.1).
- `Matrix.det` (determinants of transition matrices; 9.1).
- Schemes and the morphism properties used: `AlgebraicGeometry.Smooth`, `AlgebraicGeometry.Flat`,
  `AlgebraicGeometry.IsFinite`, `AlgebraicGeometry.IsAffineHom`.

### From Tau Ceti

- `AlgebraicGeometry.Scheme.iterateFrobenius`, `AlgebraicGeometry.Scheme.iterateFrobenius_naturality` and
  `AlgebraicGeometry.Scheme.iterateFrobenius_add` (Frobenius and its iterates; 1.1, 1.2).
- `AlgebraicGeometry.Scheme.exists_comp_SpecMap_quotient_mk_eq_iterateFrobenius`: positive iterates of the
  Frobenius of an affine scheme factor through a square-zero closed subscheme. SchemeAndStackFoundations
  §0.32 (Frobenius through a thickening) generalises it to every scheme and every ideal whose local
  sections have vanishing p^a-th powers.
- `AlgebraicGeometry.Scheme.Hom.cohomologyPushforwardIsoOfIsAffineHom` and
  `AlgebraicGeometry.Scheme.Hom.pushforwardTensorPullbackIso` (cohomology and the projection formula along
  affine morphisms; 3.1, 4.1, 8.2).
- `TauCeti.AlgebraicGeometry.InvertibleSheaf`, `TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple` and
  `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology` (line bundles, ampleness, quasi-coherent
  cohomology; throughout).
- `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree` (degrees of vector
  bundles on curves; 10.1–10.3).

### From TauCetiRoadmap.TwistedBundlesAndHermitianPencils

- Conventions (ii) (surfaces and curves over k) and (iii) (root data and exp_ζ); §3.1 (injectivity at the
  generic point; 12.1–12.4); §4.1 (Frobenius germs; 12.3); §4.3 (pairs; 12.1–12.3); §4.4 (curve-zero
  classes, Brauer images and the bound; 11.2, 12.1–12.3); §4.5 (Excl(k) and Excl(p); 12.3–12.4).

### From TauCetiRoadmap.TwistedBundlesAndHermitianPencilsPartII

- Convention (i): a line bundle trivial along a closed subscheme is one with a specified isomorphism of
  its restriction with the structure sheaf; 11.1.

### From TauCetiRoadmap.TwistedBundlesAndHermitianPencilsPartIII

- §20.1 (paths of a panel and their jets; Layers 1–3); §20.2 (dilated families; 4.1); §24.1 (deformation
  data; 11.2, 12.2); §24.2 (sufficiency; 11.2, 12.2); §25.1 (the geometric deformation statement; 12.3,
  12.4).

### From TauCetiRoadmap.TwistedBundlesAndHermitianPencilsPartIV

- Conventions (the curves C_(j,m) and the maps Fr_(q,m), Fr_(q,j,m); in (v), the extraction statement
  Extract(k), used in 11.2); §0.3 (classes and pair classes
  carried by cochain gerbes, with existence, uniqueness, products, pull-backs and the trivialising twisted
  line of the class 0; 11.2, 12.1, 12.2); §0.7 (carried classes with a generic line have zero image under
  exp_ζ on a noetherian integral scheme with regular local rings on which the order is invertible; 12.1);
  §0.4 (its case over an algebraically closed field for smooth integral schemes; the formal library's form
  of 12.1); §1.1 (x-flat, fit and good modules; 3.1, 10.3); §1.2 (iterated extensions; hits on C_(j,m);
  3.1); §2.1 (tame modules, jet templates, proxies and covering; 8.4, 10.3); §2.2 (admissibility; 7.3,
  8.4); §2.3 (sampling; 8.4); §2.4 (abundance and the availability statement; 11.1, 11.2); §3.1 (the
  push laws and good pushes; 3.1, 11.2); §3.2 (the dilation laws and vanishing on dilated families;
  4.1, 11.2); §12.1 (the compression statement Comp(k) given the three endpoint statements and the
  extraction statement, and its geometric form given Comp(k); 11.2, 12.2–12.4).

### From TauCetiRoadmap.RankGapsOnThickCrosses

- Conventions (ii) (presentation by families of germs) and (iii) ((EB)); §1.1 (flags), §1.2 (panels and
  marked points), §1.3 (tilts and boards), §1.4(ii) (boards from Frobenius over fields algebraic over a
  finite field); §2.2 (twisted lines, curvature, Gerb(X), generic lines), §2.3 (twisted bundles, neutrality,
  V(A)), §2.6 (bounds), §2.8 ((L1), (L2), levels, badness, calm, (i)); §3.1 (the rules applied, (i) and
  (vii)).

### From TauCetiRoadmap.RankGapsOnThickCrossesPartII

- §8.3 (the expansion law), §14.3 (the score gap), §15.1 (the push law), §15.2 (frames, hits, compressed
  and admissible families, the caution), §15.3 (bounded exponent, (i) and (ii)); 11.2 and Layer 4.

### From TauCetiRoadmap.RankTestsAndBlockApproximation

- §6.2 (the recipe exclusion) and §8.7 (the detector exclusion), named as inputs of 12.4.

### From TauCetiRoadmap.RankTestsAndBlockApproximationPartII

- §§4.1–4.4 (goodness of codes from layers, and of extensions whose corners obey the laws, of finite
  products and of iterated extensions of copies, with the ranks added or multiplied, over every field)
  and §6.4 (an extractor for k and every setup when #k ≥ 2d, in particular over every infinite field):
  clauses (i)–(iv) and (v) of the extraction statement of TwistedBundlesAndHermitianPencilsPartIV
  Conventions (v), which therefore holds over every algebraically closed field; 11.2.

### From TauCetiRoadmap.PlanarPricesInPositiveCharacteristic

- §6.4 (price systems with Euclidean wires over every field), named as an input of 12.4.

### From TauCetiRoadmap.SchemeAndStackFoundations

- §0.29: absolute Frobenius and its iterates; the relative Frobenius of a smooth morphism of relative
  dimension δ is finite, flat and of rank p^δ (Tau Ceti
  `AlgebraicGeometry.Scheme.Hom.finrank_relativeFrobenius_of_smoothOfRelativeDimension`).
- Layer 0, its section on fibres, the projection formula, ranks and duality of direct images along affine
  and finite locally free morphisms, which RankGapsOnThickCrosses supplies: affine base change, the
  projection formula for every quasi-coherent coefficient, ranks of finite locally free direct images;
  3.1, 4.1, 8.2, 8.4.
- Layer 0, its section on Frobenius on line bundles, thickenings and fibres, which RankGapsOnThickCrosses
  supplies: F^*L ≅ L^(p^e) (a); the cartesian Frobenius squares of zero schemes (b), stated for m ≥ 1,
  the case m = 0 being that of empty subschemes; the rank p^(ne) of F^e on a smooth scheme of pure
  dimension n over a perfect field (e); 1.1, 3.1, 4.1, 6.1, 8.2, 8.4, 9.1.
- §2.6: quasi-coherent cohomology and Serre vanishing for an ample line bundle; 0.1, 3.1, 4.1, 9.1.
- §2.11 and Layer 2, its section on étale direct images along integral morphisms, which
  RankGapsOnThickCrosses supplies; (EB).
- Layer 2, its section on divisor sequences and Euler characteristics along nilpotent ideals, which
  RankGapsOnThickCrosses supplies: a vector bundle on nD is filtered with layers M|_D ⊗ O(−jD); 3.1,
  4.1.
- Layer 2, its section on top cohomology, Euler characteristics under injections and generically
  bijective maps, which RankGapsOnThickCrosses supplies: (a) onto on top cohomology, (c)
  χ(A) ≤ r·χ(B) for a subframe on a curve; 10.3.
- §3.1: a proper curve X over a field with H⁰(X, O_X) equal to that field keeps H⁰ equal to K after
  every extension K of it, so X is geometrically connected; 4.1, for a base curve C over its field
  H⁰(C, O_C).
- §3.2: on a smooth proper geometrically connected curve of genus g, degree ≥ 2g gives global generation,
  degree > 2g − 2 acyclicity, degree ≥ g an effective divisor; 4.1 (over H⁰(C, O_C)), 10.1.
- §3.3: degrees of vector bundles on curves, the tensor and pull-back formulas, Riemann–Roch; 3.1, 4.1,
  10.1, 10.3.

Six sections of SchemeAndStackFoundations, at the ends of their layers, state general results that
the routes above use; each cites only sections of that roadmap's own text and the pinned libraries:

- §0.32, Frobenius through a thickening: for a scheme Y of characteristic p and a closed subscheme
  Z ⊂ Y whose ideal has vanishing p^a-th powers of all local sections, F_a^Y factors uniquely through Z
  by an affine universal homeomorphism ρ : Y → Z, and ρ∘i = F_a^Z; 1.1, and through it 1.2, 3.1 and 9.1.
- §2.26, general position and covers by unit loci: over an infinite field, vector bundles M, N of one
  rank with M^∨ ⊗ N globally generated admit a global morphism M → N bijective at finitely many given
  points; a noetherian scheme of dimension δ with an ample line bundle is covered by δ + 1 affine
  non-vanishing loci of sections of a power of it that trivialise finitely many given line bundles,
  whose finite intersections are affine, so that the Čech complex of that cover computes
  quasi-coherent cohomology; 8.3, 9.1.
- §2.27, generation along thickenings: a module filtered by globally generated layers with vanishing
  H¹ is globally generated with vanishing H¹, and so is a vector bundle on V(t^j) whose restriction to
  V(t) is, for a function t that is a nonzerodivisor in every local ring; 8.3.
- §3.9, negative twists and kernel bundles on curves: on an integral proper curve over a field, a vector
  bundle twisted by a line bundle of sufficiently negative degree has no nonzero section; the kernel
  bundles syz(M) of evaluation, with their exactness along sequences whose subobject has vanishing H¹,
  their rank and determinant for globally generated vector bundles, and the filtration of
  syz(A/A(−rz)) by r copies of O(−z) at a k-point z with invertible ideal; 4.1, 10.1.
- §3.10, simultaneously nonspecial twists: on a smooth proper geometrically connected curve of genus g
  over an algebraically closed field, finitely many line bundles L_i and δ with deg L_i + δ ≥ g − 1
  admit one line bundle A of degree δ with every H¹(L_i ⊗ A) = 0; 10.1.
- §4.26, deformation with fixed determinant: along a square-zero thickening Z ⊂ Z′, a vector bundle E
  of rank r ≥ 1 on Z lifts to Z′ with a prescribed lift of det E when the Čech H² of End⁰(E) twisted by
  the ideal vanishes on an affine cover with affine intersections; 9.1.

### From TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry

- Layer 1, its section on regularity for an ample line bundle, with uniform constants, which
  RankGapsOnThickCrosses supplies: regularity at b and bounds, and the existence, generation, tensor
  and pull-back rules with constants independent of the bundle, which that section states; 0.1, 3.1,
  4.1, 8.1, 8.3, 10.3. 0.1 also uses the regular resolutions of every length, whose constants depend
  on the length, which are not among the stated rules: the route of that section constructs them in
  its step on regular resolutions, and 0.1 rests on that step as it is written there. 0.1 is the
  general statement that belongs after it.

### From TauCetiRoadmap.EtaleCohomologyFoundations

- §F.0.4: a universal homeomorphism induces an equivalence of small étale sites and keeps étale
  cohomology; (EB), and pull-back along i_j and κ in 6.2.

### From TauCetiRoadmap.NashBlowups

- §5.3: over a perfect field of characteristic p, the Frobenius pushforward of the local ring at a closed
  point of a normal scheme of pure dimension δ whose differentials map onto a free module of rank δ is free
  of rank p^δ; applied on a smooth neighbourhood of each marked point of D, δ = 1, in 3.1.

## References

- [OAI26TCD] OpenAI, *The Tate conjecture for divisors in positive characteristic*, OpenAI Math Release
  preprint, December 19, 2026 edition; not peer reviewed. Cited by printed statement numbers and pages.
- [OAI26lib] OpenAI, the formal library accompanying the OpenAI Math Release preprints, repository
  openai/math, folder lean/OAI, at commit 25d68c0; machine-written and not refereed, cited by file and
  declaration name. File names in the Locator lines are relative to the folder
  lean/OAI/AlgebraicGeometry/FunctionFieldBSD.
