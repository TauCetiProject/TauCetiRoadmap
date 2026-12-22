# Roadmap: rank gaps on thick crosses, part II

**Summary.** The end goals of this roadmap are two results in positive characteristic that the
proposed DivisorClassesOnSurfacesOverFiniteFields states given named inputs: for a smooth projective
scheme S of dimension at most two over a finite field k and a prime ℓ other than the characteristic,
the classes of line bundles span the part of H²(S_k̄, ℚ_ℓ(1)) fixed by Frobenius; and, for an
abelian variety over a global function field, the Tate–Shafarevich group is finite and the Birch and
Swinnerton-Dyer formula holds. They are reached through TwistedBundlesAndHermitianPencils, which
reduces the first to its exclusion statement on Brauer classes, and the proposed
TwistedBundlesAndHermitianPencilsPartV, which is to derive that statement, with inputs from its
other parts, from bounded exponent, the last headline below. This roadmap proves neither end goal
nor the exclusion statement.

It completes the uniform rank gap on a board, begun in RankGapsOnThickCrosses, and joins it to the
rank test of RankTestsAndBlockApproximation. On the thickenings D_n = {x^n = 0} of the ample curve
of a board, sections and first cohomology of twisted bundles become Laurent jets at the 2d marked
points. A vacuum and charged data then differ by an exact inequality between the scores of one
detector test, and Frobenius pushes and letters turn it into a uniform bound on the exponent of a
gerbe.

The headline theorems are these.

- *The principal law.* On a panel over a separably closed field, expansions at the marks identify
  the sections of a neutral twisted bundle E on D_n with its meromorphic jets of vertical order
  ≥ 0, and H¹(D_n, E) with the jets modulo meromorphic plus vertical jets.
- *The detection law.* For a stage over a finite-dimensional commutative algebra over any field,
  one detector test T, depending only on the stage, has score_T(S) + ρ^(q+1) ≤ score_T(S₀, …, S₀)
  whenever S₀ carries a vacuum structure of density ρ > 0 and S is a charged family dominated
  by S₀.
- *The score gap.* On a board over an algebraically closed field of prime characteristic, one
  detector test and one δ > 0 serve all large n, each with a tilt U of scale R, n^40 ≤ R ≤ n^41.
  Rows, tensor products of n² high Frobenius pushes of bundles of charges g^z for a level, are
  correctable when their weights sum to 0. If the level is bad at x, rows with weight sums x at
  position 0 and −x at the q others, pushed along U, score at least δ below the vacuum push.
- *Bounded exponent.* Over an algebraically closed field of prime characteristic every board has
  bounded exponent: for every c there is κ such that a level carrying a family compressed of
  degree c is not bad at some x with 0 < |x| ≤ κ. Given the recipe exclusion over the field, κ can
  be taken to be 2^n for an n that the detector exclusion provides.

RankGapsOnThickCrosses supplies boards, the cochain model, levels, warps, the uniform bounds, the
vacuum and the comparisons. RankTestsAndBlockApproximation supplies slots, detector tests, vaults,
lightness and the detector exclusion, and PlanarPricesInPositiveCharacteristic the price systems
that give the recipe exclusion. SchemeAndStackFoundations supplies coherent cohomology, the
two-lattice sequence, monomial bases over R-th powers and frames of finite locally free direct
images.

In the layers below, Layer 0 states a general input on factoring through free modules. Layers 8
and 9 build jets, the principal law and the slots of twisted bundles. Layers 10–12 are linear
algebra ending in the detection law. Layers 13–15 give symbols and recovery, the score gap, and
frames, letters and bounded exponent.

## Conventions

- **The first part.** RankGapsOnThickCrosses is cited by its section numbers, each after its name,
  as in "RankGapsOnThickCrosses §1.3". Its Conventions (i)–(iv) hold here. Schemes are arbitrary,
  and no universe restriction is part of any statement. h^i and χ are those of its Convention (i),
  and M(t) = M ⊗ H^t. "(EB)" names the facts on étale direct images along integral morphisms listed
  in its Convention (iii), which are theorems of SchemeAndStackFoundations §2.11, of the section of
  SchemeAndStackFoundations Layer 2 on étale direct images along integral morphisms (exactness,
  geometric lifts and stalks), and of EtaleCohomologyFoundations §F.0.4; the stalk clause is that
  the stalk of a direct image along a finite morphism at a geometric point with algebraically closed
  field is the product of the stalks at its lifts with the same field. Pos q = {0, 1, …, q},
  sign(0) = 1 and sign(i) = −1 for i ≠ 0, and #S is the number of elements of a finite set S. The
  following are those of its Layers 1 and 2: flags, panels, tilts and boards, marks
  Mark_d = {Y, W} × {0, …, d − 1}, axes a_Y = y and a_W = w, z = y + w, the open set U_z, the
  thickenings D_n, the cochain rings C^i, twisted bundles, their sections, morphisms and classes,
  charges, neutral and calm classes, levels, warps and looms. Here Off(i) = Pos q ∖ {i} and
  [R] = {0, …, R − 1}.
- **Coordinates on a panel.** On a panel H_x = H (RankGapsOnThickCrosses §1.2). Fix a generator e
  of the stalk of H at every geometric point of X, equal to z at the geometric points centred in
  U_z. The coordinate of a section s of H^t is s/e^t ∈ C⁰(X). It is a section of the twisted line
  L_(H^t) built from e^t (RankGapsOnThickCrosses §2.2), whose vector bundle is H^t. The coordinates
  of x, y, w and a_b are written x, y, w and a_b again, also after restriction to C⁰(D_n). For a
  twisted bundle E, E(t) is E·L_(H^t). Witness: at every geometric point centred in U_z the
  coordinates satisfy y + w = 1. So at a marked point of side Y, where y vanishes, w is a unit.
- **Marked geometric points.** Fix an algebraic closure k̄ of k. For each s ∈ Mark_d let
  p̄_s : Spec k̄ → X be the geometric point centred at the k-rational marked point p_s
  (RankGapsOnThickCrosses §1.2). Its field is algebraically closed, so it is one of the indexing
  points of the cochain rings (RankGapsOnThickCrosses §2.1). It is a geometric point of every D_n
  with n ≥ 1, as the ideal of D_n maps to 0 in the residue field of p_s.
- **The constant of a tilt.** Let T be a tilt of scale r on a panel over k. Its two isomorphisms
  φ_x and φ are isomorphisms T^*H ≅ H^r, so φ = c_T·φ_x for a unit c_T of Γ(X, O_X). This ring is
  k, as X is proper and integral with a k-rational point. In coordinates at the geometric points
  centred in U_z, T^*x = c_T·x^r, T^*y = y^r and T^*w = w^r. For a second tilt S of scale s,
  c_(T∘S) = S^*(c_T)·c_S^r, which is c_T·c_S^r when S is over k. Witness: the Frobenius tilts of
  RankGapsOnThickCrosses §1.4 have c_T = 1, because the isomorphism F^*L ≅ L^(p^e) is the
  canonical one for every line bundle. For the iterate Q^e of a board, c = c_Q^(1 + q + ⋯ +
  q^(e−1)). For S the absolute 2-Frobenius over k = 𝔽₄ and c_T a generator of 𝔽₄^×,
  S^*(c_T) = c_T² ≠ c_T.
- **Pushes.** Let f : X → Y be finite, flat and of rank r at every point, with Y nonempty. A *push*
  of a neutral twisted bundle E along f is a neutral twisted bundle on Y whose class is the direct
  image f_*[E] of RankGapsOnThickCrosses §2.5. Its vector bundle is f_*V(E), and two pushes of E are
  isomorphic. The push law of 15.1 is this notion in coordinates.
- **Normalised dimensions.** For neutral V on a thickening D_n, nh^i(V) = h^i(V)/rank V and
  nχ(V) = χ(V)/rank V when rank V ≥ 1, and both are 0 for the zero bundle
  (RankGapsOnThickCrosses §6.3). Witness: a twisted bundle of empty index is the zero bundle, so
  a vacuum base with ρ > 0 (RankGapsOnThickCrosses §6.3) has nonempty index.
- **Fields.** Layers 10–12 work over any field, and 15.1 over any scheme. Where expansions occur
  (Layers 8, 9 and 13, 14.1 and 15.7), k is separably closed. Then the residue field of the strict
  henselisation at p̄_s is k, and expansions have coefficients in k. OAI26lib states these laws for
  algebraically closed fields, a special case. 14.2–14.3, 15.3–15.6 and 15.8–15.10 take k
  algebraically closed, as the supply of reservoirs (RankGapsOnThickCrosses §6.2) does. Witness:
  over k = 𝔽_p the strict henselisation at p̄_s has residue field 𝔽̄_p, the separable closure of
  𝔽_p in k̄. A cochain whose component there is a constant λ ∈ 𝔽̄_p ∖ 𝔽_p then has no expansion
  with coefficients in k.
- **Section numbers.** Layers 8–15 continue the layer numbering of RankGapsOnThickCrosses, whose
  seven layers they follow, and Layer 0 holds a general input. Sections are numbered k.n within
  Layer k, and Layer 0 has the one section 0.1. The sections of RankGapsOnThickCrosses and of
  SchemeAndStackFoundations are always cited with the roadmap's name. As in RankGapsOnThickCrosses,
  a section of Layers 8–15 may also be cited by its layer and the letter of its position: §8(c) is
  8.3, and §15(b) is 15.2.
- **Reading the library and the manuscript.** OAI26lib is the formal library of the repository
  openai/math at commit 25d68c0, with module paths under
  lean/OAI/AlgebraicGeometry/FunctionFieldBSD. It is machine-written and unrefereed, and no
  statement here rests on it. Its classes ExpansionLaw, PrincipalLaw, DetectionLaw, GeometricGapLaw,
  MasterGap and PushLaw state 8.3, 8.5, 12.4, 14.1, 14.3 and 15.1 in its form. Its definition
  Synthesis.BoundedExponent is the definition of 15.3 with one more hypothesis. Each section has a
  line "Route detail". "In full" means that every step is written here. "Outlined" means that the
  line names the steps written here and the OAI26lib modules whose proofs carry the others. The
  manuscript OAI26TCD is compared with this roadmap in Scope and ownership, and no statement here is
  one of its statements.
- **Formal statements.** The companion Lean file states the detection law of 12.4
  (`detection_law`) against the pinned Mathlib and Tau Ceti, in the namespace of this roadmap,
  with the definitions of Layer 10 that it uses; each declaration is named at its section. A
  roadmap file cannot import another, so the slots, detector tests, outputs and scores of
  RankTestsAndBlockApproximation §8.1 are restated there under their names (`Pos`, `Slot`, `Tag`,
  `Slot.space`, `DetectorTest`, `DetectorTest.output` and `DetectorTest.score`). There k, C, the
  index sets ι₀ and ι, the twists and symbols of a stage, the set σ of a vacuum structure and the
  rows, columns and terms of a detector test lie in `Type`, as in the declarations of
  RankTestsAndBlockApproximation §8.1, while the statements of this README carry no universe
  restriction. The other headline theorems, the expansion law 8.3, the principal law 8.5, the
  geometric gap law 14.1, the score gap 14.3, the push law 15.1 and bounded exponent 15.3,
  concern the Godement cochain rings and twisted bundles of RankGapsOnThickCrosses Layer 2, its
  panels, boards and levels, or the frames and letters of 15.2, which neither pinned library has
  and which the Lean file could only restate as unproved data. They are statements of this
  README. The tiles of 8.2 and the test of 11.2 are steps towards the headline theorems and are
  not restated in the Lean file.

## Layer 0: General input: factoring through free modules

This layer states a general fact at the generality its uses need, and says which roadmap it
belongs in. What that roadmap or the pinned libraries already contain is cited, and only the rest
is stated. The two-lattice sequence and the monomial bases over the images of the substitutions
x_i ↦ x_i^R, which Layer 8 uses, are SchemeAndStackFoundations §§2.26 and 0.32.

### 0.1 Factoring through free modules

This section belongs in AlgebraicModuliForArithmeticGeometry Layer 1, after its section on
regularity for an ample line bundle, with uniform constants, whose L-regularity, bounds, generation
rule (b) and tensor rule (c) it uses. Let (X, L) be polarised, that is X proper over a noetherian
ring A and L ample. Prove:

- (i) there is C ≥ 0 such that, for every coherent F that is L-regular at b and every t ≥ b + C,
  the evaluation map O_X^τ → F ⊗ L^t on a finite set τ of generators of the A-module
  H⁰(X, F ⊗ L^t) is onto, and its kernel is L-regular at C;
- (ii) there is C ≥ 0 such that, for every vector bundle M with bound b and every a ≥ b + C, every
  morphism M ⊗ L^(−a) → M ⊗ L^a factors through a finite free module O_X^τ.

Route.

- (i) Onto: the generation rule (b). Choose d with L^d and L^(d+1) both globally generated, by
  sections s_0, …, s_N of L^d and s′_0, …, s′_N′ of L^(d+1) with affine non-vanishing loci. The
  Koszul complex of (s_0, …, s_N), whose term in degree j is a sum of copies of L^(−jd), is exact
  and locally split, as the s_i have no common zero. Twisted by F ⊗ L^(t+d) and cut into short
  exact sequences, it makes H⁰(L^d) ⊗ H⁰(F ⊗ L^t) → H⁰(F ⊗ L^(t+d)) onto as soon as
  H^j(F ⊗ L^(t−jd)) = 0 for 1 ≤ j ≤ N, so for t ≥ b + Nd. The same holds with d + 1 and N′ in place
  of d and N, and C′ = max(Nd, N′(d + 1)) serves both. Every n ≥ d(d − 1) is a sum of copies of d
  and d + 1, so H⁰(L^n) ⊗ H⁰(F ⊗ L^t) → H⁰(F ⊗ L^(t+n)) is onto for those n.
  Let K be the kernel. The sequence 0 → K → O^τ → F ⊗ L^t → 0, twisted by L^n, gives
  H^1(K ⊗ L^n) = 0 from this surjectivity and H¹(L^n) = 0. It gives H^i(K ⊗ L^n) = 0 for i ≥ 2 from
  H^(i−1)(F ⊗ L^(t+n)) = 0 and H^i(L^n) = 0. All of these hold for n beyond one constant.
- (ii) Take τ and K for F = M as in (i), at t = a. A morphism φ : M ⊗ L^(−a) → M ⊗ L^a lifts
  through O^τ → M ⊗ L^a once Ext¹(M ⊗ L^(−a), K) = H¹(X, M^∨ ⊗ K ⊗ L^a) vanishes. M^∨ is locally
  free and L-regular at b, and K is L-regular at C. By the tensor rule (c), M^∨ ⊗ K is L-regular at
  b + C + C_⊗, so a ≥ b + C + C_⊗ suffices.

Route detail: in full.

**Checks.**

- *A constant is needed.* On an elliptic curve with L = O(P), F = O is L-regular at 1. At t = 1
  the evaluation is not onto, since the only section of O(P) vanishes at P. At t = 2 it is onto,
  with kernel L^(−2) = O(−2P). That kernel is L-regular at 3 and not at 2, since
  H¹(O((n − 2)P)) ≠ 0 for n = 2.
- *Use.* For a neutral E on D_n bounded by c, (ii) factors multiplication by (yw)^(2μ),
  E(−2μ) → E(2μ), through O^τ once 2μ ≥ c + C. This gives the splittings of 9.3.

Locator: OAI26lib, CoherentSheaves/BoundEval.lean (regular_eval) for (i), and
CoherentSheaves/BoundFactor.lean (regular_factor_eval, bound_factor) for the factoring step.
*Needs:* AlgebraicModuliForArithmeticGeometry Layer 1 (its section on regularity for an ample line
bundle, with uniform constants); SchemeAndStackFoundations §2.6.

### Examples

- On ℙ¹ with L = O(1) and M = O, every morphism O(−a) → O(a) with a ≥ 0 is a form f of degree 2a
  and factors through O^(a+1): write f = Σ_i g_i·h_i with h_0, …, h_a the monomials of degree a and
  g_i forms of degree a, and map O(−a) → O^(a+1) by the g_i and O^(a+1) → O(a) by the h_i. For
  a = 0 this is O → O → O.

### Dependencies

0.1 uses AlgebraicModuliForArithmeticGeometry Layer 1 (its section on regularity for an ample
line bundle, with uniform constants) and SchemeAndStackFoundations §2.6.

## Layer 8: Laurent jets and the two lattices of a thickened curve

Near the 2d marked points, a cochain on the thickening D_n is written as a Laurent jet in two
variables: x across the curve and t along it. Sections of a twisted bundle form one lattice of
jets, the vertical jets another, and first cohomology is the quotient of all jets by their sum.

### 8.1 Jets and bands

Define, over a field k, for a finite set S and n, w ∈ ℕ:

- the *jets* 𝒥_n(S), the k-algebra of maps S → k((t))[x]/(x^n). A jet is a sum
  z = Σ c_(ij)(z)·x^i t^j with c_(ij)(z) ∈ k^S, 0 ≤ i < n, and j ∈ ℤ bounded below;
- *orders*: z has x-order ≥ a, vertical order ≥ m or horizontal order ≥ m if c_(ij)(z) ≠ 0
  implies i ≥ a, j ≥ m or i + j ≥ m, respectively. 𝒱 = 𝒱_n(S) is the subring of jets of vertical
  order ≥ 0, the maps S → k[[t]][x]/(x^n);
- the *band* ℬ_(n,w)(S), the k-algebra of maps S → k[e, t]/(e^n, t^w). Reading e as x/t, the
  monomial e^i t^l is x^i t^(l−i). So bands are the jets of horizontal order ≥ 0 modulo those of
  horizontal order ≥ w, and dim ℬ_(n,w)(S) = n·w·#S;
- the *truncation* π_w : 𝒥_n(S) → ℬ_(n,w)(S), which keeps the monomials with 0 ≤ i + j < w;
- *thinning* 𝒥_n(S) → 𝒥_(n′)(S) for n′ ≤ n, which drops the monomials with i ≥ n′. On bands,
  thinning and truncation give ℬ_(n,w)(S) → ℬ_(n′,w′)(S) for n′ ≤ n and w′ ≤ w;
- for R ≥ 1, β_R : 𝒥_n(S) → 𝒥_(Rn)(S) and ℬ_(n,w)(S) → ℬ_(Rn,Rw)(S), substituting x ↦ x^R and
  t ↦ t^R;
- for c ∈ k^×, the scaling s_c : x ↦ c·x, and for r ≥ 1 the *inflation* Inf_(r,c), which is
  s_c, then β_r, then thinning. It maps 𝒥_n(S) to 𝒥_m(S) for m ≤ rn, and ℬ_(n,w)(S) to ℬ_(m,w′)(S)
  for m ≤ rn and w′ ≤ rw. The *inflation by r* is Inf_(r,1). For a tilt T of scale r with constant
  c_T (Conventions), Inf_T = Inf_(r,c_T);
- on S = Mark_d: ℓ_b ∈ k^S, the indicator of the marks of side b, and α_b ∈ 𝒥_n, the jet equal to
  t at the marks of side b and to 1 − t at the others.

Prove:

- (a) each order is additive under products, as a lower bound: the product of jets of orders
  ≥ m and ≥ m′ has order ≥ m + m′. 𝒱 and the jets of horizontal order ≥ 0 are subrings;
- (b) π_w is multiplicative on the jets of horizontal order ≥ 0, and kills such a jet exactly
  when it has horizontal order ≥ w;
- (c) β_R, s_c and the inflations are k-algebra maps that commute with thinning. β_R multiplies
  each order by R, and s_c keeps every order;
- (d) α_Y + α_W = 1, α_Yα_W = t(1 − t), ℓ_Y + ℓ_W = 1, ℓ_b² = ℓ_b and ℓ_b·α_b = ℓ_b·t. The α_b are
  units of 𝒥_n.

Route. Monomials multiply by adding exponents, which gives (a) and (b). In (b), a product of
monomials of horizontal orders h, h′ ≥ 0 has order h + h′, which is < w only if both are. (c)
holds since substitutions are ring maps on k((t))[x]. (d) is a computation at each mark, and t and
1 − t are units of k((t)).

Route detail: in full.

**Checks.**

- *A band.* ℬ_(2,3)({∗}) has the basis 1, t, t², x·t^(−1), x, x·t, of dimension 6 = 2·3. The jet
  x·t^(−2) has horizontal order −1, so it lies outside the jets of horizontal order ≥ 0 that bands
  represent. The truncation π_3, defined on all jets, sends it to 0.
- *Truncation is multiplicative only on horizontal order ≥ 0.* With w = 1, π_1(t^(−1)) = 0 and
  π_1(t) = 0, while π_1(t^(−1)·t) = 1.
- *Inflation and the units.* In characteristic 3, β_3(α_W) at a mark of side Y is 1 − t³ = α_W³.
  For R = 2 in characteristic 3, β_2(1 − t) = 1 − t² differs from (1 − t)² = 1 − 2t + t².

Locator: OAI26lib, LaurentJets/Core.lean (Jet, Band, cf), Bounds.lean (Bound, X, Vert, Hor,
filtration), Inflate.lean (inflate, bandInflate), Band.lean (finrank_band) and Mer.lean (lamp, axis,
prodAxis).
*Needs:* RankGapsOnThickCrosses §1.1; Mathlib `LaurentSeries`, `PowerSeries`.

### 8.2 Tiles

Let R ≥ 1, n ∈ ℕ and S finite. For p = (p₁, p₂) ∈ [R]² put c(p) = 1 if p₁ + p₂ ≥ R and c(p) = 0
otherwise. Define τ_R(f) = Σ_(p∈[R]²) x^(p₁) t^(p₂)·β_R(f_p) for f ∈ 𝒥_n(S)^([R]²), and on bands
τ_R^♭(f) = Σ_p x^(p₁) t^(p₂ − R·c(p))·β_R(f_p) for f ∈ ℬ_(n,w)(S)^([R]²). Prove:

- (i) τ_R is a k-linear bijection 𝒥_n(S)^([R]²) → 𝒥_(Rn)(S), and τ_R(u·f) = β_R(u)·τ_R(f) for
  u ∈ 𝒥_n(S);
- (ii) for m ∈ ℤ, τ_R(f) has vertical order ≥ Rm if and only if every f_p has vertical order ≥ m.
  It has horizontal order ≥ Rm if and only if every f_p has horizontal order ≥ m − c(p). It has
  x-order ≥ Rm if and only if every f_p has x-order ≥ m (for m ≤ 0 both sides always hold);
- (iii) τ_R^♭ is a k-linear bijection ℬ_(n,w)(S)^([R]²) → ℬ_(Rn,Rw)(S). For every f and m,
  π_(Rw)(t^(Rm)·τ_R(f)) = τ_R^♭((π_w(t^(m + c(p))·f_p))_p).

Route. For n = 0, k((t))[x]/(x⁰) is the zero ring, so 𝒥_0(S), 𝒥_0(S)^([R]²), ℬ_(0,w)(S) and
ℬ_(0,Rw)(S) are all 0. Then τ_R and τ_R^♭ are the maps 0 → 0, the zero vector has every order, so
both sides of each equivalence in (ii) hold, and the identity of (iii) reads 0 = 0. For n ≥ 1, by
the two-variable truncated form of SchemeAndStackFoundations §0.32, clause (iii),
every exponent pair is uniquely (Ra + p₁, Rb + p₂) with p ∈ [R]², and a < n exactly when
Ra + p₁ < Rn. Monomials of different p
are distinct, so an order of the sum is the least order of its terms. A monomial x^a t^b of f_p
goes to horizontal order R(a + b) + p₁ + p₂. If p₁ + p₂ < R this is ≥ Rm exactly when a + b ≥ m.
If p₁ + p₂ ≥ R it equals R(a + b + 1) + (p₁ + p₂ − R) with 0 ≤ p₁ + p₂ − R < R, and it is ≥ Rm
exactly when a + b ≥ m − 1. The vertical and x-orders are the one-variable order clause of
SchemeAndStackFoundations §0.32, clause (ii). On
bands the term of p has horizontal order R·h + e(p) with
e(p) = p₁ + p₂ − R·c(p) ∈ [0, R). So horizontal orders in [0, Rw) correspond to h ∈ [0, w).
Conversely, given p₁ and e ∈ [0, R), exactly one p₂ ∈ [R] has p₁ + p₂ − R·c(p) = e: e − p₁ if
e ≥ p₁, and e − p₁ + R otherwise. Finally
t^(Rm)·τ_R(f) = Σ_p x^(p₁) t^(p₂ − R·c(p))·β_R(t^(m + c(p))·f_p), and truncation acts termwise by
the same count.

Route detail: in full.

**Checks.**

- *R = 1.* [1]² is a point, c = 0, and τ_1 is the identity.
- *The shift c(p) is needed.* For R = 2 and p = (1, 1), c(p) = 1. The jet f with f_((1,1)) = t^(−1)
  and all other components 0 has τ_2(f) = x·t·t^(−2) = x·t^(−1), of horizontal order 0 ≥ 2·0. Yet
  f_((1,1)) has horizontal order −1. The plausible rule "every f_p of horizontal order ≥ m" fails
  here.
- *Dimensions.* For R = 2, ℬ_(n,w)(S)^([2]²) has dimension 4·n·w·#S, and ℬ_(2n,2w)(S) has
  dimension 2n·2w·#S (8.1). With n = w = 1 both are 8 for #S = 2, and 0 for S empty. With n = 0
  both are 0 for every S.

Locator: OAI26lib, LaurentJets/Tile.lean (tile_apply, tile_mul, vert_tile, X_tile, hor_tile,
paint_tile).
*Needs:* 8.1; SchemeAndStackFoundations Layer 0 (its section on monomial bases over R-th powers).

### 8.3 The expansion law

Let P be a panel of degree d over a separably closed field k, and n ≥ 1. For f ∈ C⁰(D_n) and
z ∈ 𝒥_n(Mark_d), z is an *expansion* of f if z has vertical order ≥ 0 and the following holds for
every s = (b, i) ∈ Mark_d and m ≥ 0. In the strict henselisation O^sh_(D_n, p̄_s), the component of
C⁰(D_n) at p̄_s, a_b^m divides f − Σ_(i′<n, j<m) c_(i′j)(z)(s)·x^(i′) a_b^j. Prove:

- (i) every f ∈ C⁰(D_n) has exactly one expansion e_n(f);
- (ii) e_n : C⁰(D_n) → 𝒥_n(Mark_d) is a k-algebra map, with e_n(x) = x and e_n(a_b) = α_b;
- (iii) e_m(f|_(D_m)) is the thinning of e_n(f) for m ≤ n;
- (iv) let T be a tilt of scale r over k with constant c_T, and m ≤ rn. Then
  e_m(T^*f) = Inf_T(e_n(f)) for the pull-back T^* : C⁰(D_n) → C⁰(D_m) along T : D_m → D_n. In
  particular Inf_T(α_b) = α_b^r.

In particular (i)–(iv) hold for every panel over an algebraically closed field, and there, for a
tilt T over k with c_T = 1, e_m(T^*f) is the inflation by r of e_n(f).

Route.

- *The local ring at a mark.* Let s = (b, i) and p = p_s. The map (π, [y : w]) : D → ℙ¹ is finite
  and flat of rank d (RankGapsOnThickCrosses §1.2). Its fibre over a_b = 0 contains the d distinct
  k-rational marked points of side b, so it is reduced, and a_b generates the maximal ideal of
  O_(D,p). So O_(D,p) is a discrete valuation ring with residue field k, as D is integral of
  dimension 1. x is a nonzerodivisor on O_(X,p), so the powers of x filter O_(D_n,p) with all
  pieces isomorphic to O_(D,p). Hence the x^(i′) a_b^j with i′ < n and j < m form a k-basis of
  O_(D_n,p)/(a_b^m).
- *Strict henselisation.* O_(D_n,p) → O^sh_(D_n,p̄_s) is flat and local, its maximal ideal
  generates the maximal ideal, and the residue field stays k, because k is separably closed. So
  every module of finite length is unchanged by the base change, by induction on its length. In
  particular O^sh_(D_n,p̄_s)/(a_b^m) has the same monomial basis.
- *Existence and uniqueness.* For each m the class of f modulo a_b^m has unique coefficients.
  Reduction from m + 1 to m keeps those with j < m, so they do not depend on m, and they form the
  s-component of the only expansion.
- *(ii)–(iii).* Congruences modulo a_b^m multiply, so e_n is a ring map, and it is k-linear. By the
  definition, e_n(x) = x, and e_n(a_b) = t at the marks of side b. At a mark of the other side b′,
  a_b = 1 − a_(b′) in coordinates, since p̄_s lies in U_z, so e_n(a_b) = 1 − t there. Thinning is
  the quotient by x^m.
- *(iv).* T is over k and fixes p_s, so it induces the identity on κ(p_s) = k, and T ∘ p̄_s = p̄_s.
  Then T^* maps O^sh_(D_n,p̄_s) to O^sh_(D_m,p̄_s), with x ↦ c_T·x^r and a_b ↦ a_b^r (Conventions).
  It carries the congruences modulo a_b^m for f to congruences modulo a_b^(rm) for T^*f, with the
  coefficients of Inf_T(e_n(f)). The last clause is (iv) for f = a_b, as T^*a_b = a_b^r.

Route detail: in full.

**Checks.**

- *The library's form.* OAI26lib states this law for algebraically closed k, a special case. Its
  tilts have one isomorphism for H, so c_T = 1 there, and (iv) reads "inflation by r"
  (LaurentJets/Expansion.lean).
- *Over k is needed in (iv).* The absolute p-Frobenius F of a panel with π smooth, over a perfect
  field of characteristic p, is a tilt of scale p with c_F = 1 (RankGapsOnThickCrosses §1.4(i)).
  It sends a constant λ ∈ k to λ^p, while Inf_(p,1) fixes constants, and λ^p ≠ λ for λ ∉ 𝔽_p. F
  is over k only when k ⊆ 𝔽_p.
- *Only the components at the marks count.* Changing f at geometric points other than the p̄_s
  does not change e_n(f). The coordinate z = y + w has e_n(z) = α_Y + α_W = 1 at every mark.
- *A product.* e_2(x·w) is x·(1 − t) at the marks of side Y and x·t at those of side W.

Locator: OAI26lib, LaurentJets/Mer.lean (ptD, HasExpansion), LaurentJets/Expansion.lean
(Panel.Expansion, ExpansionLaw) and LaurentJets/ExpansionProof.lean.
*Needs:* 8.1; RankGapsOnThickCrosses §§1.2, 1.3 and 2.1; Tau Ceti
`TauCeti.IsStrictlyHenselianLocalRing`.

### 8.4 Meromorphic jets

Let P be a panel over a separably closed k. For a twisted bundle E of index I on D_n, define
M(E) ⊆ 𝒥_n(Mark_d)^I as the set of z for which there are m ≥ 0 and a section f of E(2m) with
e_n(f_i) = (α_Yα_W)^m·z_i for every i ∈ I. These are the jets of sections over the locus yw ≠ 0
with bounded poles at the marks. For a twisted line L, M_L ⊆ 𝒥_n(Mark_d) is the case of L itself,
of index a point. Prove:

- (i) M(E) is a k-subspace. If (m, f) serves for z, so does (m + 1, f·yw). So finitely many
  elements of M(E) share one m, and every z ∈ M(E) is served by some multiple of any given positive
  integer. Expansions of sections of E lie in M(E);
- (ii) a morphism E → E′ with matrix F maps M(E) into M(E′) by z ↦ e_n(F)·z;
- (iii) for u ∈ M_L and z ∈ M(E), u·z ∈ M(E·L). For z_a ∈ M(E_a), a in a finite set, the products
  of coordinates lie in M(⊗_a E_a). For z ∈ M(E^∨·L) and z′ ∈ M(E), Σ_i z_i·z′_i ∈ M_L;
- (iv) x, α_Y, α_W and 1 lie in M_(L_H);
- (v) α_b^a·z ∈ M(E(a)) if and only if z ∈ M(E), and (α_Yα_W)^a·z ∈ M(E(2a)) if and only if
  z ∈ M(E);
- (vi) thinning maps M(E) into M(E|_(D_m)). For a tilt T over k of scale r and m ≤ rn, Inf_T maps
  M(E) into M(T^*E). For the trivial bundle of index I twisted by L, M = M_L^I;
- (vii) the s-component of e_n(f) depends only on the component of f at p̄_s. It has vertical
  order ≥ m if and only if a_b^m divides that component. For invertible matrices given at the
  points p̄_s, one invertible matrix over C⁰(D_n) has these components. If Z·e_n(A) = 1 for a
  matrix Z over 𝒱, then A is invertible at every p̄_s.

Route.

- (i) e_n(yw) = α_Yα_W (8.3), and (yw)·f is a section of E(2m + 2).
- (ii)–(iii) Products and matrix products of sections are sections (RankGapsOnThickCrosses §2.3),
  e_n is a ring map, and the exponents m add.
- (iv) x, y, w and z are sections of H, with expansions x, α_Y, α_W and 1 (8.3).
- (v) "If" is (iii) with (iv). For "only if", multiply by α_(b′)^a, b′ ≠ b, which lies in
  M_(L_(H^a)), and absorb (α_Yα_W)^a into m.
- (vi) Thinning: 8.3(iii). Tilts: T^*L_H and L_(H^r) differ by the coboundary of the unit
  φ(T^*e)/e^r of C⁰, which is 1 at the p̄_s, since e = z there and φ(T^*z) = z^r. So a section of
  T^*(E(2m)) gives one of (T^*E)(2rm) with the same expansion, and
  Inf_T((α_Yα_W)^m·z) = (α_Yα_W)^(rm)·Inf_T(z) by 8.3(iv).
- (vii) The conditions of 8.3 at s involve only the component at p̄_s, so uniqueness gives the
  first claim. If a_b^m divides f there, then f = a_b^m·f′ and the s-component of e_n(f) is t^m
  times that of e_n(f′). C⁰(D_n) is a product over geometric points, and the p̄_s are distinct. By
  8.3 at m = 1, f is a unit at p̄_s exactly when c_(00)(e_n(f))(s) ≠ 0. So the s-component of e_n is
  a local map into k[[t]][x]/(x^n), and Z·e_n(A) = 1 makes det A a unit at p̄_s.

Route detail: in full.

**Checks.**

- *Poles are allowed only at the marks.* On a panel whose curve D is a smooth conic (the flag of
  RankGapsOnThickCrosses §1.2, Checks, with d = 4), M(O) on D_1 is the set of expansions of
  rational functions on D ≅ ℙ¹ with poles only at the 8 marks. 1/y has expansion t^(−1) at the
  marks of side Y. A function with a pole at another point of D gives no element.
- *(v) needs both sides.* α_Y alone is t at the marks of side Y and 1 − t at the others. Dividing
  by α_Y^a creates poles at the marks of side Y only, and those are allowed.

Locator: OAI26lib, LaurentJets/Mer.lean (mer), MerAlgebra.lean, MerTensor.lean, MerTilt.lean,
AtMark.lean and MatrixMark.lean.
*Needs:* 8.3; RankGapsOnThickCrosses §2.3.

### 8.5 The principal law

Let P be a panel over a separably closed k, n ≥ 1, and S the set of marked points. Prove: for
every neutral twisted bundle E of index I on D_n there is a k-linear map
δ_E : 𝒥_n(Mark_d)^I → H¹(D_n, V(E)) such that:

- (i) the map s ↦ (e_n(s_i))_i is injective on the sections of E, with image M(E) ∩ 𝒱^I;
- (ii) δ_E is onto, with kernel M(E) + 𝒱^I;
- (iii) thinning maps M(E) onto M(E|_(D_m)) for m ≤ n;
- (iv) for a morphism g : E → E′ of neutral bundles with matrix G,
  H¹(g)(δ_E(z)) = δ_(E′)(e_n(G)·z);
- (v) for a tilt T over k of scale r and m ≤ rn, T^*(δ_E(z)) = δ_(T^*E)(Inf_T(z)). For T the
  identity this is the compatibility with thinning.

In particular (i)–(v) hold for every panel over an algebraically closed field.

Route.

- *The setting of the two-lattice sequence* (SchemeAndStackFoundations §2.26). X = D_n is
  noetherian. The marked points are the
  zeros of yw on D, since the fibres of [y : w] over 0 and ∞ consist of the marks
  (RankGapsOnThickCrosses §1.2). So U = D_n ∖ S is the non-vanishing locus of the section yw of the
  ample H², which is affine. At p_s take f_s = a_b. Its zero locus in the completion is the closed
  point, and it is a nonzerodivisor.
- *Frames.* The component at p̄_s identifies the stalk of V(E) at p̄_s with (O^sh_(D_n,p̄_s))^I
  (RankGapsOnThickCrosses §2.3). The expansion at s identifies the completion with
  k[[t]][x]/(x^n), by 8.3. So ∏_s Ê_s = 𝒱^I and ∏_s Ê_s[1/f_s] = 𝒥_n(Mark_d)^I.
- *Sections over U.* The sections of V(E) over the locus yw ≠ 0 are the f/(yw)^m with f a section
  of E(2m), since U is the non-vanishing locus of a section of an ample bundle. Their images in
  𝒥_n^I form M(E). The map is injective. A section over U with zero image vanishes in the local
  ring of D_n at its generic point. The powers of x filter O_(D_n) with pieces O_D, which is
  integral, so O_(D_n) has no embedded points and the section vanishes.
- *(i)–(ii).* The exact sequence of SchemeAndStackFoundations §2.26 now reads
  0 → H⁰(D_n, E) → M(E) ⊕ 𝒱^I → 𝒥_n^I → H¹(D_n, E) → 0. Define δ_E as its last map.
- *(iii).* Given z ∈ M(E|_(D_m)) served by (m′, f′), enlarge m′ by (i) of 8.4 until
  H¹(D_n, K(2m′)) = 0, where K is the kernel of E → E|_(D_m). This is possible by Serre vanishing
  (SchemeAndStackFoundations §2.6). Then f′ lifts to a section of E(2m′) on D_n.
- *(iv)–(v).* The sequence of SchemeAndStackFoundations §2.26 is natural in E. A tilt over k fixes
  the marked points and has T^(−1)(U) = U, since T^*(yw) = (yw)^r. It acts on expansions by Inf_T
  (8.3(iv)).

Route detail: in full.

**Checks.**

- *Mittag-Leffler on a conic.* For D a smooth conic (genus 0), n = 1 and E = O: H¹(D, O) = 0, so
  every jet is a meromorphic jet plus a vertical jet. Every Laurent tail at the 8 marks is the
  tail of a rational function with poles there. H⁰ = M(O) ∩ 𝒱 is the constants.
- *Genus.* For D of genus g, n = 1 and E = O, dim 𝒥_1/(M(O) + 𝒱) = g. This is the repartition
  description of H¹(D, O), here with poles allowed only at the marks.
- *The library's form.* OAI26lib states the law for algebraically closed k
  (LaurentJets/Principal.lean, PrincipalLaw).

Locator: OAI26lib, LaurentJets/Principal.lean (PartsSystem, PrincipalLaw, injective_secExp,
range_secExp, surjective_boundary, ker_boundary, boundary_hom, boundary_tilt, boundary_cut) and
PrincipalProof.lean.
*Needs:* 8.3, 8.4; RankGapsOnThickCrosses §§1.2 and 2.3; SchemeAndStackFoundations §2.6 and
SchemeAndStackFoundations Layer 2 (its section on the two-lattice sequence).

### Examples

- A smooth conic flag in ℙ² (RankGapsOnThickCrosses §1.2, Checks) over 𝔽̄_p, with d = 4: 8 marks,
  jets at 8 points, and M(O) on D the rational functions with poles at the marks.
- The tile τ_2 on 𝒥_1({∗}): four Laurent series f_p in t give
  f_(00)(t²) + x·f_(10)(t²) + t·f_(01)(t²) + x·t·f_(11)(t²), thinned to x² = 0.

### Dependencies

8.1 uses RankGapsOnThickCrosses §1.1. 8.2 uses 8.1 and SchemeAndStackFoundations §0.32. 8.3 uses
8.1 and RankGapsOnThickCrosses §§1.2, 1.3 and 2.1. 8.4 uses 8.3 and RankGapsOnThickCrosses §2.3.
8.5 uses 8.3 and 8.4, RankGapsOnThickCrosses §§1.2 and 2.3, and SchemeAndStackFoundations §§2.6
and 2.26.

## Layer 9: Slots, splittings and graph defects

A twisted bundle on D_n gives a slot in the sense of RankTestsAndBlockApproximation §8.1. Its
horizontal side is the meromorphic jets cut to a band, its vertical side the vertical jets, and a
third side comes from a twist. Splittings with bounded poles control every approximation. The
slot then reads h⁰ and h¹, and band graphs of slots read h¹ of graph bundles.

### 9.1 Margins, tips, slots and band graphs

Define, on a panel over a separably closed k, for n, w ∈ ℕ, a finite set ι and a margin
m : ι → ℤ:

- inside(m) ⊆ 𝒥_n(Mark_d)^ι, the vectors z whose coordinate z_i has horizontal order ≥ −m_i;
- the tip t_m(z) = (π_w(t^(m_i)·z_i))_i ∈ ℬ_(n,w)(Mark_d)^ι, and the vertical side
  V_m = t_m(𝒱^ι), the band vectors whose coordinate i has vertical order ≥ m_i;
- m *fits* (n, w) if 0 ≤ m_i and m_i + n ≤ w for every i. m *lies in* [b, b + 1] if
  b ≤ m_i ≤ b + 1 for every i. m *matches* a margin m₀ on ι₀ if, for some finite set α, some
  bijection e : ι₀ × α → ι has m(e(a, a′)) = m₀(a) for all a and a′;
- for a twisted bundle E of index ι on D_n: the horizontal side H_m(E) = t_m(M(E) ∩ inside(m)),
  the twist E(T) = E ⊗ H^T, and the slot σ_(T,m,w)(E) = (H_m(E), V_m, H_m(E(T))). It is a slot on
  ι over C = ℬ_(n,w)(Mark_d), in the sense of RankTestsAndBlockApproximation §8.1, with H = H_m(E),
  V = V_m and H⁺ = H_m(E(T));
- E is *W-detected* at (m, w) if every z ∈ M(E) ∩ inside(m) with ℓ_W·t_m(z) = 0 is 0.

On a board with tilt Q, for a warp G on a finite set J (RankGapsOnThickCrosses §2.9) with weight
W_G, define:

- the *merged margin* of m, the margin (a_j)_j ↦ Σ_j scale(j)·m(a_j) on ι^J;
- γ_j = Inf_Q on ℬ_(n,w) (8.1) at the twisted positions, and the identity at the plain ones;
- the *band graph* of a family (v_j)_(j∈J) of vectors of ℬ_(n,w)^ι, the vector
  a ↦ ∏_j γ_j(v_j(a_j)) of ℬ_(n,w)^(ι^J);
- for slots L_j on ι, R_G(L) is the span of the band graphs with v_j ∈ L_j.H⁺ for all j, plus the
  span of those with v_j ∈ L_j.V for all j. The *graph defect* is
  Δ_G(L) = codim R_G(L)/#ι^(#J), the codimension taken in ℬ_(n,w)^(ι^J);
- the bound θ_G(K, C) = max(K + C + W_G, C, W_G·C + W_G·(K + C + W_G + 1) + C, K + W_G·C) for
  K, C ∈ ℤ.

**Checks.**

- *The two warps.* For the pair warp (J = {0, 1}, both plain), the band graph of (v₀, v₁) is
  (a, a′) ↦ v₀(a)·v₁(a′), and R_pair is the pair span Π of 10.2. For the full warp (J = Pos q,
  only 0 twisted), the band graph has Inf_Q at position 0, and R_full is the graph span Γ of 10.2
  for the endomorphism Inf_Q.
- *Tips and margins.* With n = 1, w = 2 and m = 1 on one index, the tip of t^(−1) is π_2(1) = 1, and
  the tip of t is π_2(t²) = 0. A vector of horizontal order ≥ w − m_i is cut away entirely.

Locator: OAI26lib, ThickenedCross/Tip.lean (inside, vertical, tip, vertSide, Fits), Margin.lean
(Margins, Matching, Margins.fits), SlotDefs.lean (more, horSide, slot, WDetect), Warp.lean (Warp,
scale, weight, merge, bandGraph) and WarpRel.lean (rel, defect, pair_defect, full_defect).
*Needs:* 8.1, 8.4; RankTestsAndBlockApproximation §8.1; RankGapsOnThickCrosses §2.9.

### 9.2 Splittings and scalar bounds

Define, for a twisted bundle E of index ι on D_n:

- a *splitting* of E with pole bound C ∈ ℤ: a finite set τ and matrices A (ι × τ) and B (τ × ι)
  over 𝒥_n(Mark_d) with A·B = 1, the columns of A in M(E), the rows of B in M(E^∨), and every entry
  of horizontal order ≥ −C;
- K ∈ ℤ is a *scalar bound* on D_n if two conditions hold. (approximation) For every r ≥ 0, every
  jet z of x-order ≥ r is y + u with y ∈ M_O of x-order ≥ r and u of horizontal order ≥ −K. Here O
  is the unit bundle of index a point. (separation) 0 is the only element of M_O of horizontal
  order ≥ K.

**Checks.**

- *The unit bundle splits with pole bound 0:* τ a point, A = B = (1).
- *Scalar bounds are not unique:* if K is a scalar bound, so is every K′ ≥ K.

Locator: OAI26lib, ThickenedCross/Split.lean (Split, ScalarBounds, DualPair, Interpolates).
*Needs:* 8.4.

### 9.3 Adequacy, detection and the slot and graph-defect identities

Let P be a panel over a separably closed k. Prove:

- (i) *Adequacy.* For neutral E on D_n, h⁰(E) and h¹(E) are finite and χ(E) = h⁰(E) − h¹(E). For
  all n ≥ 1, T ∈ ℕ and c ∈ ℤ there is C ≥ 0 such that every E on D_n bounded by c
  (RankGapsOnThickCrosses §6.3), and its twist E(T), have splittings with pole bound C. For every
  N ≥ 1 some K is a scalar bound on every D_n with n ≤ N.
- (ii) *Approximation and detection.* Let E have a splitting with pole bound C, and let K be a
  scalar bound on D_n. Every jet vector of x-order ≥ r is congruent modulo inside(K + C) to an
  element of M(E) of x-order ≥ r. An element of M(E) of horizontal order ≥ K + C in every
  coordinate is 0. If m lies in [b, b + 1] and 2(b + 1 + K + C) ≤ w, then E is W-detected at
  (m, w).
- (iii) *The slot identities.* Let E be neutral and m fit (n, w). Then s ↦ t_m(e_n(s)) maps
  H⁰(D_n, E) onto H_m(E) ∩ V_m, injectively if E is W-detected at (m, w). If every jet vector is
  congruent modulo inside(m) to an element of M(E), then
  dim ℬ_(n,w)^ι/(H_m(E) + V_m) = h¹(E). Suppose some K′ ≤ min_i m_i makes every jet vector of
  x-order ≥ r, for every r, congruent modulo inside(K′) to an element of M(E) of x-order ≥ r. Then
  thinning maps H_m(E) onto H_m(E|_(D_(n′))) for every n′ ≤ n, and for this clause m need not fit.
- (iv) *The graph-defect identity.* On a board, let G be a warp on J and E_j (j ∈ J) neutral of
  index ι on D_n, with ι nonempty. Suppose each E_j(T) has a splitting of pole bound C, K is a
  scalar bound on D_n, m lies in [b, b + 1] with θ_G(K, C) ≤ b, and the merged margin fits (n, w).
  Then Δ_G((σ_(T,m,w)(E_j))_j) is nh¹ of the graph bundle of (E_j(T))_j (RankGapsOnThickCrosses
  §7.1).

In particular (i)–(iv) hold for every panel over an algebraically closed field.

Route.

- (i) D_n is proper over k of dimension 1, so the cohomology of V(E) is finite-dimensional and
  vanishes above degree 1 (SchemeAndStackFoundations §2.6). *Splittings:* E is bounded by c for
  (D_n, H|_(D_n)), which is polarised. Take μ with 2μ ≥ c + T + C₀, for C₀ from 0.1(ii). Then
  multiplication by (yw)^(2μ), E(−2μ) → E(2μ), factors as A′·B′ through O^τ. The columns of A′ are
  sections of E(2μ), and the rows of B′ sections of E^∨(2μ). So A = e_n(A′)/(α_Yα_W)^μ and
  B = e_n(B′)/(α_Yα_W)^μ have columns in M(E) and rows in M(E^∨), and
  A·B = e_n((yw)^(2μ))/(α_Yα_W)^(2μ) = 1. Their entries have vertical order ≥ −μ, hence horizontal
  order ≥ −μ. E(T) is bounded by c + T (RankGapsOnThickCrosses §2.6), so the same μ serves it.
  *Scalar bounds:* fix n′ ≤ N. By 8.5 for O on D_(n′), finitely many jets of bounded pole span
  𝒥_(n′) modulo M_O + 𝒱, which gives approximation without the x-order. The elements
  x^r·z^(2s−r)/(yw)^s, for s = ⌈r/2⌉, lie in M_O with expansion x^r·(α_Yα_W)^(−s), of
  horizontal order ≥ r − s = ⌊r/2⌋. Multiplying by
  them carries approximations on D_(n′−r) to approximations of x-order ≥ r on D_(n′), lifting by
  8.5(iii). For separation, a jet of horizontal order ≥ K ≥ n′ has vertical order ≥ K − n′ + 1 ≥ 0.
  So it lies in M_O ∩ 𝒱, which is the image of the finite-dimensional H⁰(D_(n′), O) (8.5), and it
  vanishes to high order at the marks. For K large such a section is 0. Take the largest K over
  n′ ≤ N.
- (ii) Write z = Σ_j (B_j·z)·A_j, with A_j the columns of A and B_j the rows of B. For
  approximation, approximate each scalar jet B_j·z by y_j ∈ M_O of the same x-order, up to
  horizontal order ≥ −K. Then Σ_j y_j·A_j ∈ M(E) by 8.4(iii), and the error has horizontal order
  ≥ −K − C. For separation, z ∈ M(E) gives B_j·z ∈ M_O by 8.4(iii), of horizontal order
  ≥ K + C − C = K. So B_j·z = 0 and z = A·B·z = 0. For detection, let z ∈ M(E) ∩ inside(m) with
  ℓ_W·t_m(z) = 0. Then z has horizontal order ≥ w − b − 1 at the marks of side W and ≥ −b − 1 at
  those of side Y. Put N = b + 1 + K + C and y = (α_Y/α_W)^N·z. Then α_W^N·y = α_Y^N·z lies in
  M(E(N)), so y ∈ M(E) by 8.4(v). Its horizontal order is ≥ −b − 1 + N = K + C at side Y and
  ≥ w − b − 1 − N ≥ K + C at side W. So y = 0 and z = 0.
- (iii) By 8.5(i), e_n identifies H⁰(D_n, E) with M(E) ∩ 𝒱^ι, which lies in inside(m) as m ≥ 0.
  *Onto:* if t_m(z) = t_m(z′) with z ∈ M(E) ∩ inside(m) and z′ ∈ 𝒱^ι, then z − z′ has horizontal
  order ≥ w − m_i ≥ n, hence vertical order ≥ 1. So z ∈ M(E) ∩ 𝒱^ι. *Injective:* W-detection
  applied to an expansion. *Codimension:* t_m maps inside(m) onto ℬ_(n,w)^ι, and its kernel lies in
  𝒱^ι since w − m_i ≥ n. So t_m induces an isomorphism
  inside(m)/((M(E) ∩ inside(m)) + 𝒱^ι) ≅ ℬ_(n,w)^ι/(H_m(E) + V_m). When
  𝒥_n^ι = M(E) + inside(m), the left side is 𝒥_n^ι/(M(E) + 𝒱^ι), which is H¹ by 8.5(ii).
  *Thinning:* lift z′ ∈ M(E|_(D_(n′))) ∩ inside(m) to z ∈ M(E) by 8.5(iii). The part of z of
  x-order ≥ n′ is congruent modulo inside(K′) ⊆ inside(m) to some y ∈ M(E) of x-order ≥ n′. Then
  z − y lies in M(E) ∩ inside(m) and thins to z′.
- (iv) Products of meromorphic vectors of the E_j(T) inside the margins m span the meromorphic
  vectors of the graph bundle inside the merged margin. Here the twisted positions are inflated by
  Inf_Q, by 8.4(vi). This uses the splittings, the scalar bound, θ_G(K, C) ≤ b, and the expansion
  of each graph-meromorphic vector through the splitting matrices. So R_G is the sum of the
  horizontal side of the graph bundle at the merged margin and its vertical side. Then (iii) for
  the graph bundle, of rank #ι^(#J), gives codim R_G = h¹, and dividing gives nh¹.

Route detail: (i)–(iii) in full. (iv) outlined: the spanning statement reduces, by the
splittings, to generation by products of low pole order (the library's span_eq_of_low), and the
identity is (iii) for the graph bundle.

**Checks.**

- *Detection needs the width.* On D_1 take E = L_H, m = b = 0 and w = 1. The axis a_W, a section
  of H, has expansion α_W, equal to 1 − t at the marks of side Y and to t at those of side W. It
  lies in M(E) ∩ inside(0), and its tip is 1 at the marks of side Y and 0 at those of side W:
  nonzero, and killed by ℓ_W. So E is not W-detected at (0, 1). The condition of (ii) fails for
  all valid bounds: every scalar bound K is ≥ 1, since 1 ∈ M_O has horizontal order 0, and every
  pole bound C is ≥ 0, since A·B = 1. So 2(b + 1 + K + C) ≥ 4 > 1.
- *The tip can kill a section.* On D_2 take E = L_H, m = 0 and w = 1. The section x ≠ 0 has
  expansion x, of vertical order 0 and horizontal order 1, so its tip π_1(x) is 0. Here the upper
  fitting inequality 0 + 2 ≤ 1 fails, and E is not W-detected at (0, 1), since x is a nonzero
  element of M(E) ∩ inside(0) with tip 0. Fitting alone does not prevent this: on D_1, with
  E = L_(H²), the margin 0 fits (1, 1), and the section yw, with expansion α_Yα_W = t(1 − t), has
  tip π_1(t(1 − t)) = 0. Injectivity in (iii) comes from W-detection.
- *What fitting gives.* If m fits (n, w), a vector of inside(m) with tip 0 has horizontal order
  ≥ w − m_i ≥ n in coordinate i, hence vertical order ≥ 1. The onto and codimension clauses of
  (iii) use this. Without fitting it fails: for n = 1, w = 1 and m = 2, the jet t^(−1) lies in
  inside(2) and its tip π_1(t) is 0, but it is not vertical.
- *The library's form.* OAI26lib proves the adequacy clauses for algebraically closed k
  (ThickenedCross/Adequate.lean, Adequate).

Locator: OAI26lib, ThickenedCross/Adequate.lean (Adequate), AdequateProof.lean (adequate),
MerSplit.lean (HasSplit, split_of_factors), ScalarSystem.lean (ScalarSystem, bounds_le), Split.lean
(Split.interpolates, Split.separated), Detect.lean (detect_of_separated), Ready.lean (Ready,
exists_ready, thin_detect, thin_defect), SlotPP.lean (range_secTip, injective_secTip, slot_defect,
map_horSide_cutVec), WarpSplit.lean (Law, split), WarpApprox.lean (span_eq_of_low) and GraphPP.lean
(graph_defect); CoherentSheaves/BoundFactor.lean (bound_factor).
*Needs:* 0.1, 8.3, 8.4, 8.5, 9.1, 9.2; RankGapsOnThickCrosses §§2.3, 2.6, 6.3 and 7.1;
SchemeAndStackFoundations §2.6.

### 9.4 Digits

Fix R ≥ 1, γ ∈ k^×, a finite set I and b ∈ ℤ. The *digits of type (R, γ)* are the maps
𝔭 : 𝒥_n^([R]²×I) → 𝒥_(Rn)^I and 𝔰 : ℬ_(Rn,Rw)^I → ℬ_(n,w)^([R]²×I). In coordinate i,
𝔭(z)_i = τ_R((s_γ(z_((p,i))))_p), and 𝔰 is s_γ^(−1) after the inverse of τ_R^♭. The margin
μ_b(p, i) = b + c(p), with the carry c(p) of 8.2, is defined on [R]² × I. Put
act = β_R ∘ s_γ : ℬ_(n,w) → ℬ_(Rn,Rw). Prove,
for constant margins Rb at width Rw on the target side:

- (a) 𝔭(u·z) = β_R(s_γ(u))·𝔭(z) for u ∈ 𝒥_n(Mark_d), and 𝔰(act(u)·x) = u·𝔰(x) for u ∈ ℬ_(n,w);
- (b) 𝔭(z) ∈ 𝒱^I if and only if z is vertical, and 𝔭(z) ∈ inside(Rb) if and only if
  z ∈ inside(μ_b);
- (c) 𝔰 maps the tip of 𝔭(z) at margin Rb and width Rw to the tip of z at margin μ_b and width w.
  𝔰(x) ∈ V_(μ_b) if and only if every coordinate of x has vertical order ≥ Rb;
- (d) μ_b lies in [b, b + 1], and μ_b on [R]² × I matches μ_b on [R]² × {∗} (9.1, with
  m₀ = μ_b on ι₀ = [R]² × {∗});
- (e) 𝔰 commutes with multiplication by ℓ_W, as act(ℓ_W) = ℓ_W.

Route. 8.2(i)–(iii) with m = b and m = −b. s_γ is a k-algebra automorphism that keeps all orders
and commutes with truncation and tips. For (d), c(p) ∈ {0, 1}, and the bijection
([R]² × {∗}) × I → [R]² × I, ((p, ∗), i) ↦ (p, i), is the one of 9.1 with α = I.

Route detail: in full.

**Checks.**

- *R = 1, γ = 1:* 𝔭 and 𝔰 are the identity and μ_b = b.
- *The margin shift.* For R = 2 the margin is b + 1 at p = (1, 1) and b elsewhere. This is the
  shift of the Check of 8.2, read at margin b.
- *The direction of matching.* For R = 2 and #I = 2, μ_b on [2]² × I has 8 entries and is μ_b on
  [2]² × {∗}, with 4 entries, repeated over α = I: 4·2 = 8. The reverse direction would need a
  bijection from a set of 8·#α elements onto one of 4 elements, which no finite α gives. For I
  empty, α = ∅ gives the forward direction (4·0 = 0), and the reverse fails (0·#α ≠ 4).

Locator: OAI26lib, LaurentJets/Tile.lean (tile, paint_tile), BoundedGerbeExponent/Pack.lean and
Veil.lean.
*Needs:* 8.2, 9.1.

### 9.5 Scalar spaces and rows

Fix a panel over a separably closed k, h ≥ 1, a width w and a ∈ ℤ, on D_h. Define:

- 𝔥_a(E) = H_m(E) for the constant margin m = a, for E of index I on D_h;
- 𝔖_a(L) = {π_w(t^a·z) : z ∈ M_L of horizontal order ≥ −a} ⊆ ℬ_(h,w)(Mark_d), for a twisted
  line L;
- row(E, f) = ⊗_(j∈J) E_(f(j)), of index M^J, for twisted bundles E_z (z ∈ ℤ) of index M and
  f : J → ℤ;
- for n ≥ 1, 𝔖⁻_t = 𝔖_a(L_(H^(t−6n²))) and 𝔖⁺_t = 𝔖_a(L_(H^(t+n³))).

Prove:

- (a) *Products.* For x ∈ 𝔖_a(L) and v ∈ 𝔥_0(E), x·v ∈ 𝔥_a(E·L). For v_j ∈ 𝔥_0(E_j), the vector
  (∏_j v_j(i_j))_((i_j)) lies in 𝔥_0(⊗_j E_j). The coordinates of vectors of 𝔥_a(O^I·L) lie in
  𝔖_a(L). 𝔖_a(L) ⊆ 𝔖_a(L·L_(H^g)) for g ≥ 0.
- (b) *Growth.* dim 𝔖_a(L·L_(H^g)) ≤ dim 𝔖_a(L) + h·g·2d for g ≥ 0.
- (c) 𝔖⁻_t ⊆ 𝔖⁺_t and dim 𝔖⁺_t ≤ dim 𝔖⁻_t + h·(6n² + n³)·2d.
- (d) *Words.* Let G(z) be a matrix on M over ℬ_(h,w) whose columns lie in 𝔥_0(E_z(6)), for every
  z. Then for f : [n²] → ℤ and x ∈ 𝔖⁻_t, every column of word_G(f)·x lies in
  𝔥_a(row(E, f)(t)). Here word_G(f) is the Kronecker product of the G(f(j)), as in
  RankTestsAndBlockApproximation §8.2.
- (e) *Correction.* If moreover row(E, f) is correctable at n³ (RankGapsOnThickCrosses §6.4) by a
  matrix C, then S = π_w(e_h(C)) is invertible and has entries of vertical order ≥ 0. Also
  (S·word_G(f))_(ij)·x ∈ 𝔖⁺_t for all i, j and x ∈ 𝔖⁻_t.

Route.

- (a) π_w is multiplicative on horizontal order ≥ 0 (8.1(b)). Products of meromorphic jets are
  meromorphic for the tensor product, by 8.4(iii), and 1 ∈ M_(L_H) by 8.4(iv).
- (b) If g ≥ w, the band has dimension h·w·2d ≤ h·g·2d. Otherwise consider truncation from
  𝔖_a(L·L_(H^g)) to ℬ_(h,g), of dimension h·g·2d. Let v = π_w(t^a z) lie in its kernel, so t^a z has
  horizontal order ≥ g. Then u = z/α_Y^g lies in M_L by 8.4(v). t^a u has horizontal order ≥ 0,
  since α_Y^g is t^g at the marks of side Y and a unit of k[[t]] at the others. So
  v = π_w(α_Y^g)·π_w(t^a u) lies in π_w(α_Y^g)·𝔖_a(L). Rank–nullity gives the bound. This is the
  band form of h⁰(L(D′)) ≤ h⁰(L) + h⁰(L(D′)|_(D′)) for the divisor D′ = g·{y = 0}, whose
  sequences are those of the section of SchemeAndStackFoundations Layer 2 on divisor sequences and
  Euler characteristics along nilpotent ideals. The route uses the band only.
- (c) is (a) and (b) with g = 6n² + n³.
- (d) A column of word_G(f) is a product of columns of the G(f(j)), so it lies in
  𝔥_0(⊗_j E_(f(j))(6)) = 𝔥_0(row(E, f)(6n²)) by (a). Multiplying by
  x ∈ 𝔖_a(L_(H^(t−6n²))) gives 𝔥_a(row(E, f)(t)), by (a).
- (e) By 8.4(ii), C maps M(row(E, f)(t)) into M(O^(M^J)(t + n³)) by z ↦ e_h(C)·z. e_h(C) is
  vertical, so it keeps inside(a), and truncation is multiplicative there. The coordinates then lie
  in 𝔖⁺_t by (a). C is invertible at the p̄_s, so e_h(C) has a vertical inverse by 8.3(ii) and
  8.4(vii), applied to a matrix with the inverse components there, and S is invertible.

Route detail: in full.

**Checks.**

- *The growth allowance is coarse.* At g = w the allowance h·w·2d of (b) is the dimension of the
  whole band ℬ_(h,w)(Mark_d), so (b) says nothing there. Truncating only the coordinates at the Y
  marks, to a space of dimension h·g·d, and dividing the kernel by α_Y^g as in the route, which at
  the W marks divides by a unit of k[[t]], gives the allowance h·g·d. For h = 1, d = 4 and g = w
  these are 8w and 4w. (b) is kept in its coarse form, which is all that (c) and 15.6 use.
- *Six.* The twist E_z(6) in (d) matches the frames of 15.2, which are sections of twists by
  H^(h+6) divided by α_Y^h (15.7).

Locator: OAI26lib, BoundedGerbeExponent/Veil.lean (veil, veil_smul_horiz, horiz_prod,
veil_le_twist, finrank_veil) for the scalar spaces and (a)–(c), and BoundedGerbeExponent/Row.lean
for words and correction.
*Needs:* 8.1, 8.3, 8.4, 9.1; RankTestsAndBlockApproximation §8.2; RankGapsOnThickCrosses §6.4.

### Examples

- For E = O of index a point on D_1, the slot at margin m ≥ 0 and width w ≥ m + 1 has H_m(O) the
  tips π_w(t^m·f) of the expansions f of the rational functions on D that are regular off the
  marks and have poles of order ≤ m there, and V_m the band elements of t-order ≥ m. By 9.3(iii),
  H ∩ V is the set of tips of the constant sections, the vectors (a·t^m)_s with a ∈ k, as
  H⁰(D, O) = k (D is integral and proper with k-rational marks). These are the diagonal constants
  only for m = 0: for m = 1 and w = 2, H ∩ V is k·t, and the diagonal vector 1, of t-order
  0 < 1, does not lie in V_1.
- The pair warp on ι gives the pair span of 10.2, and the full warp the graph span with Inf_Q at
  position 0.

### Dependencies

9.1 uses 8.1, 8.4, RankTestsAndBlockApproximation §8.1 and RankGapsOnThickCrosses §2.9. 9.2 uses
8.4. 9.3 uses 0.1, 8.3–8.5, 9.1 and 9.2, RankGapsOnThickCrosses §§2.3, 2.6, 6.3 and 7.1, and
SchemeAndStackFoundations §2.6. 9.4 uses 8.2 and 9.1. 9.5 uses 8.1, 8.3, 8.4, 9.1,
RankTestsAndBlockApproximation §8.2 and RankGapsOnThickCrosses §6.4.

## Layer 10: The detection interface

Layers 10–12 are linear algebra over a field k and a commutative k-algebra C, finite-dimensional
wherever dimensions are taken (from 10.5 on). A stage fixes a filtration of C by powers of an ideal,
a Frobenius-like endomorphism, twists and symbols. A slot is a triple of subspaces as in
RankTestsAndBlockApproximation §8.1, here for any C; detector tests (positions Pos = {0, …, q}),
ranks and scores are those of RankTestsAndBlockApproximation §8.1 and are used only for
finite-dimensional C. The Lean file restates these notions as `Pos`, `Slot`, `Tag`, `Slot.space`,
`DetectorTest`, `DetectorTest.output` and `DetectorTest.score`.

### 10.1 Stages

Define, for a field k, a commutative k-algebra C and q ∈ ℕ, a *stage* as:

- q ≥ 2, a power of a prime p with k of characteristic p;
- an ideal 𝔞 of C with 𝔞^q = 0;
- a k-algebra endomorphism F of C with F(𝔞) = 0;
- a finite set of *twists* t, with elements μ_t ∈ C;
- a finite set Z of *symbols*, with weights wt(z) ∈ ℕ, 0 < wt(z) < q, and elements ζ_z ∈ 𝔞^(wt(z)).

For a finite set ι, write 𝔞^((n)) = (𝔞^n)^ι ⊆ C^ι. A slot S on ι (RankTestsAndBlockApproximation
§8.1) is *twist-stable* if μ_t·S.H ⊆ S.H⁺ and μ_t·S.V ⊆ S.V for every twist t.

In the Lean file these are `Stage`, `Stage.fil` (the subspace 𝔞^((n))) and `Stage.IsTwistStable`.

**Checks.**

- *A stage.* For k of characteristic 2, C = k[ε]/(ε²), q = 2, 𝔞 = (ε), F(a + bε) = a, one twist
  with μ = 1, and one symbol of weight 1 with ζ = ε: 𝔞² = 0, F is a k-algebra map killing 𝔞, and
  0 < 1 < 2.
- *No stage in characteristic 0.* q must be a power of the characteristic, so over ℚ there is no
  stage, and the statements of Layers 11–12 say nothing there.
- *F factors through C/𝔞.* Since F(𝔞) = 0, the image F(C) has dimension ≤ dim C/𝔞. In the first
  check F(C) = k.

Locator: OAI26lib, FrobeniusGraphDetection/Spec.lean (Stage, Stage.fil, TwistsOK) and Test.lean
(Pos, Slot, Test).
*Needs:* RankTestsAndBlockApproximation §8.1.

### 10.2 Pair and graph spans

Define, for a stage and slots on a finite set ι:

- pair(x, y)(a, a′) = x_a·y_(a′), for x, y ∈ C^ι, a vector of C^(ι×ι);
- Π(S, S′), the span of the pair(x, y) with x ∈ S.H⁺ and y ∈ S′.H⁺, plus the span of those with
  x ∈ S.V and y ∈ S′.V;
- F_0 = F and F_i = id for i ≠ 0. For x : Pos → C^ι, graph(x)(a) = ∏_(i∈Pos) F_i(x_i(a_i)), a
  vector of C^(ι^(Pos));
- for a family S = (S_i)_(i∈Pos), Γ(S), the span of the graph(x) with x_i ∈ S_i.H⁺ for all i, plus
  the span of those with x_i ∈ S_i.V for all i.

In the Lean file these are `pair`, `pairSpan`, `Stage.frobAt` (the maps F_i), `Stage.graph` and
`Stage.graphSpan`.

**Checks.**

- *Full slots give everything.* If S.H⁺ = S′.H⁺ = C^ι, the pairs pair(e_a, c·e_(a′)) give every
  vector of C^(ι×ι), so Π(S, S′) = C^(ι×ι).
- *The graph sees F.* In the stage of the 10.1 Checks, with ι a point, S_0.H⁺ = C, S_i.H⁺ = k for
  i ≠ 0 and every V = 0: Γ = F(C)·k = k, of codimension 1 in C. With F replaced by the identity,
  Γ = C, of codimension 0.

Locator: OAI26lib, FrobeniusGraphDetection/Spec.lean (pair, pairSpan, pairRel, Stage.act,
Stage.graph, Stage.graphSpan, Stage.graphRel).
*Needs:* 10.1.

### 10.3 Recovery

Fix a stage, a slot S on ι, a finite set σ and vectors v_a ∈ C^ι (a ∈ σ). For a word b : Pos → σ,
write b∖i for its restriction to Pos ∖ {i} and b[i ↦ a] for b with a at position i. Put
sign(0) = 1 and sign(i) = −1 for i ≠ 0. A *family* x assigns a vector x_i(β) ∈ C^ι to each i ∈ Pos
and each word β : Pos ∖ {i} → σ. It passes:

- the *pair test* if, for all i ≠ 0, all words b and all twists t, u,
  μ_tμ_u·(Σ_a pair(x_0(b[i ↦ a]∖0), v_a) − Σ_a pair(v_a, x_i(b[0 ↦ a]∖i))) ∈ Π(S, S);
- the *graph test* if, for every t : Pos → twists,
  (∏_i F_i(μ_(t(i))))·Σ_i sign(i)·Σ_β graph(y^(i,β)) ∈ Γ(S, …, S). Here β runs over the words on
  Pos ∖ {i}, and y^(i,β) has x_i(β) at position i and v_(β(j)) at each j ≠ i.

*Recovery(S, v)* holds if every family passing both tests is a combination of shifted sections
modulo H + V: there is c : Z × σ^(Pos) → k with
x_i(b∖i) − Σ_z Σ_a c_z(b[i ↦ a])·ζ_z·v_a ∈ S.H + S.V for every i and every word b.

In the Lean file these are `sign`, `Off` (the set Pos ∖ {i}), `dropAt` (the restriction b∖i) and
`Stage.Recovery`.

**Checks.**

- *Recovery at σ = ∅.* Since q ≥ 2, Pos ∖ {i} is nonempty, so there are no words b and no words β
  on Pos ∖ {i}. There is exactly one family, the empty one, and the conclusion of Recovery,
  quantified over the words b, holds for it. So Recovery(S, ∅) holds for every S. The other
  clauses of a vacuum structure (10.4) keep their content at σ = ∅: the span clause then reads
  (S.H + 𝔞^((n))) ∩ (S.V + 𝔞^((n))) ⊆ 𝔞^((n)).
- *Recovery is a real condition.* In the stage of the 10.1 Checks, take ι a point,
  H = V = H⁺ = 0, σ = {∗} and v = 0. Every family passes both tests, since every pair and every
  graph in them has a factor v = 0 (q ≥ 2). The conclusion asks x_i ∈ H + V = 0, which fails for
  x_i = 1.

Locator: OAI26lib, FrobeniusGraphDetection/Spec.lean (sign, Off, omitAt, Recovery).
*Needs:* 10.1, 10.2.

### 10.4 Vacuum structures and charged families

Define, for a stage and a slot S on ι:

- a *vacuum structure* on S consists of twist-stability of S, a finite set σ and vectors
  v_a ∈ S.H ∩ S.V (a ∈ σ) such that:
  - (independence) Σ_a c_a·v_a ∈ 𝔞^((1)) only for c = 0;
  - (span) (S.H + 𝔞^((n))) ∩ (S.V + 𝔞^((n))) ⊆ span(v) + 𝔞^((n)) for 1 ≤ n ≤ q;
  - (evaluation) for 1 ≤ n ≤ q, if Σ_(z,a) c_(z,a)·ζ_z·v_a ∈ S.H + S.V + 𝔞^((n)), then c_(z,a) = 0
    whenever wt(z) < n;
  - Recovery(S, v) (10.3);
- its *density*, #σ/#ι;
- a family (S_i)_(i∈Pos) of slots on ι is *charged* if every S_i is twist-stable and some S_(i₀)
  has (S_(i₀).H + 𝔞^((n))) ∩ (S_(i₀).V + 𝔞^((n))) ⊆ 𝔞^((n)) for 1 ≤ n ≤ q.

In the Lean file these are `Stage.VacuumStructure`, `Stage.VacuumStructure.density` and
`Stage.Charged`.

**Checks.**

- *Vacuum excludes charge.* If S has a vacuum structure with σ ≠ ∅, the family (S, …, S) is not
  charged: v_a ∈ (H + 𝔞^((1))) ∩ (V + 𝔞^((1))), and a charge would put it in 𝔞^((1)), against
  independence.
- *Density is bounded.* Independence makes the v_a independent modulo 𝔞^((1)), so
  #σ ≤ #ι·dim C/𝔞 and the density is at most dim C/𝔞.
- *The clauses on an example.* In the stage of the 10.1 Checks, take ι a point,
  H = V = H⁺ = k·1, σ = {∗} and v = 1. Independence holds. Span at n = 1 is C ⊆ k + 𝔞 = C, and at
  n = 2 it is k ⊆ k. Evaluation at n = 2: c·ε ∈ k forces c = 0, and wt(z) = 1 < 2.

Locator: OAI26lib, FrobeniusGraphDetection/Spec.lean (Vacuum, Vacuum.density, Charged).
*Needs:* 10.1, 10.3.

### 10.5 Defects and domination

Define, for a stage, a nonempty finite ι, a subspace P ⊆ C^ι and 1 ≤ n ≤ q:

- dim_n(P) = dim(image of P in C^ι/𝔞^((n)))/#ι;
- the *pair defect* pd(S, S′) = codim Π(S, S′)/#ι², and the *graph defect*
  gd(S) = codim Γ(S)/#ι^(q+1);
- a slot S₀ on ι₀ *dominates* a family (S_i)_(i∈Pos) on ι if, for every i and 1 ≤ n ≤ q,
  dim_n(S_i.H) ≤ dim_n(S₀.H) and dim_n(S_i.V) ≤ dim_n(S₀.V); pd(S₀, S₀) ≤ pd(S_0, S_i) for every
  i ≠ 0; and gd(S₀, …, S₀) ≤ gd(S).

In the Lean file these are `Stage.branchDim` (the function dim_n), `pairDefect`,
`Stage.graphDefect` and `Stage.Dominates`.

**Checks.**

- *Reflexivity.* Every slot dominates its constant family.
- *Normalisation.* dim_n(C^ι) = dim C/𝔞^n for every ι, and dim_q(C^ι) = dim C since 𝔞^q = 0.

Locator: OAI26lib, FrobeniusGraphDetection/Spec.lean (Stage.branchDim, pairDefect,
Stage.graphDefect, Better).
*Needs:* 10.2.

### Examples

- The *toy stage*: k of characteristic 2, C = k, q = 2, 𝔞 = 0, F = id, one twist with μ = 1 and no
  symbols. On a point, the slot S₀ with H = V = H⁺ = k carries the vacuum structure σ = {∗}, v = 1,
  of density 1. Recovery holds since the conclusion asks x_i ∈ H + V = k. The family S with
  S_i.H = S_i.H⁺ = k and S_i.V = 0 is charged and dominated by S₀. Layers 11–12 compute its scores
  in their Checks.
- On a board, 13.1 builds the stage s(T, w) over C = ℬ_(qA,w)(Mark_d).

### Dependencies

10.1 uses RankTestsAndBlockApproximation §8.1. 10.2 uses 10.1. 10.3 uses 10.1 and 10.2. 10.4 uses
10.1 and 10.3. 10.5 uses 10.2.

## Layer 11: The constraint system and its test

A family of slots is tested by a linear system whose unknowns are tensors indexed by bags of
symbols. One detector test, depending only on the stage, has rank equal to the size of the system
minus its solutions.

### 11.1 The constraint system

Fix a stage over a finite-dimensional C and a finite set ι. Define:

- U = ⊗_(i∈Pos) C^ι, the tensor product over k, and the words ⊗_i v_i. For subspaces P_i ⊆ C^ι,
  box(P) is the span of the words with v_i ∈ P_i. strip_i(P) is the box with P at i and C^ι
  elsewhere. tail(n) is the span of the words with v_i ∈ 𝔞^((m_i)) for some m with Σ_i m_i ≥ n;
- the *bags*: 𝒟 is the set of finite multisets a of symbols of mass Σ_(z∈a) wt(z) < q, with
  room(a) = q − mass(a). 0 is the empty bag. 𝒟 is finite since every weight is ≥ 1;
- the unknowns W = U^𝒟. For i ∈ Pos, λ_i(w)(a) = Σ_z ζ_z^((i))·w(a + z), where ζ_z^((i)) multiplies
  the factor at position i by ζ_z, and w(a + z) = 0 when mass(a + z) ≥ q. Put u_i = 1 + λ_i,
  ν_0 = u_0 and ν_i = u_i^(q−1) for i ≠ 0;
- the *checks*, each with a reading W → U and a relation in U:
  - cross(i, j, a), for i ≠ j in Pos and a ∈ 𝒟: the reading (ν_i w)(a), and the relation
    strip_i(S_i.H) + strip_j(S_j.V) + tail(room a);
  - pair(j, t, u), for j ≠ 0 and twists t, u: the reading w(0) with μ_t at position 0 and μ_u at
    position j. The relation is box(S_0.H⁺ at 0, S_j.H⁺ at j) + box(S_0.V at 0, S_j.V at j) + K_j,
    with C^ι at the other positions. K_j is the common kernel of the maps
    ⊗_i v_i ↦ (∏_(i∉{0,j}) φ_i(v_i))·pair(v_0, v_j), over all k-linear φ_i : C^ι → k vanishing on
    𝔞^((1));
  - full(t), for t : Pos → twists: the reading w(0) with μ_(t(i)) at each position i. The relation
    is G^(−1)(Γ(S)), for the linear map G : U → C^(ι^(Pos)) sending ⊗_i v_i to graph(v);
- answers(S), the w ∈ W whose every reading lies in its relation. raw(S) = dim W + Σ_c dim(relation
  of c), over all checks c. padding(S) = Σ_(a∈𝒟) dim padH(a) + Σ_(a∈𝒟) dim padV(a), where padH(a) =
  box(S.H) + tail(room a) and padV(a) = box(S.V) + tail(room a). 𝔱(ι) = Σ_a dim tail(room a).

**Checks.**

- *Nilpotence.* Each application of λ_i reads the input at bags of strictly greater mass, at least
  1 more (equivalently, it moves support to bags of smaller mass), and every bag has mass < q, so
  q successive applications vanish: λ_i^q = 0. The λ_i commute, and in characteristic
  p, with q a power of p, u_i^q = 1 + λ_i^q = 1. So ν_i = u_i^(−1) for i ≠ 0. With q = 2 and one
  symbol of weight 1, 𝒟 = {0, {z}}, λ_i(w)(0) = ζ_z^((i))·w({z}) and λ_i(w)({z}) = 0.
- *Position 0 keeps u_0.* ν_0 = u_0 need not equal u_0^(−1); the following q = 3 example
  distinguishes them. Take k = 𝔽₃, C = k[ε]/(ε³), q = 3, 𝔞 = (ε), F the projection onto the
  constants, one twist with μ = 1, one symbol z of weight 1 with ζ_z = ε, and ι a point. Let w be
  1 ⊗ 1 ⊗ 1 ⊗ 1 at the bag {z} and 0 at the other bags, and v = λ_0 w, which is ε ⊗ 1 ⊗ 1 ⊗ 1 at
  the bag 0 and 0 elsewhere. Then λ_0 v = 0, so ν_0 w = w + v, while u_0^(−1) w = u_0² w = w + 2v.
  At q = 2 the two agree, since u_0² = 1. The size of q alone does not separate them: for q = 4,
  k = 𝔽₂, C = k[ε]/(ε²), 𝔞 = (ε), F the projection onto the constants and the same twist and
  symbol, λ_0 ≠ 0 but λ_0² = 0 since
  ε² = 0, so u_0² = 1 and ν_0 = u_0 = u_0^(−1).
- *Counting bags.* For q = 3 and symbols of weights 1 and 2, the bags are ∅, {z₁}, {z₁, z₁} and
  {z₂}, with rooms 3, 2, 1 and 1.
- *Tails.* tail(0) = U. tail(room a) ⊆ tail(1), since room(a) ≥ 1.

Locator: OAI26lib, FrobeniusGraphDetection/Tensor.lean (U, word, scale, box, strip), Tail.lean
(tail, wordBasis, total), Shift.lean (mass, D, room, W, atBag, factor, lower), Twist.lean
(unitShift, undo, twist), Pair.lean (Probe, pairKer, active, pairR, pairScale), Full.lean
(fullProj, fullR, fullScale) and System.lean (Check, read, rel, answers, padH, padV, padding,
tailDim, raw).
*Needs:* 10.1, 10.2; Mathlib `PiTensorProduct`.

### 11.2 The test

Prove: for every stage over a finite-dimensional C there is one detector test T such that
rank_T(S) + dim answers(S) = raw(S) + padding(S) for every finite set ι and every family S of slots
on ι.

Route.

- *Plugging.* For v : Pos → C^ι, let plug_v : ⊗_i C → U be the linear map ⊗_i c_i ↦ ⊗_i c_i·v_i,
  applied coordinatewise to tuples. A *tagged column* for a tag family τ : Pos → tags (full, H, V,
  H⁺) is plugged with families v such that each v_i lies in the space of S_i at τ(i).
- *A realisation lemma.* Let A and B be finite sets. For each finite ι let f_ι : U^A → U^B be
  linear, and for each family S let R_b(S) ⊆ U (b ∈ B) be subspaces. Assume:
  - (substitution) f_ι ∘ plug_v = plug_v ∘ f_point for every v;
  - (generation) each R_b(S) is the span of the plug_v(x), over tag families τ, the x in the space
    valid_τ of scalar columns whose plugs lie in R_b for every family and every v tagged by τ, and
    the v tagged by τ.

  Then one detector test T has rank_T(S) = dim(range f_ι + ∏_b R_b(S)) for all ι and S. Its rows are
  B. Its columns are a basis of each valid_τ, with tag family τ, and the images under f_point of a
  basis of U_point^A, with full tags, for the range of f. Every column value is written in pure
  tensors through a fixed basis of ⊗_i C (Mathlib `Basis.piTensorProduct`), which gives the terms
  and coefficients of RankTestsAndBlockApproximation §8.1. The output is then the span of the
  plugged columns, which is range f + ∏_b R_b by substitution and generation. Rank–nullity gives
  dim(range f + R) = dim U^A + dim R − dim f^(−1)(R).
- *Application.* Take A = 𝒟, and B the checks together with two copies of 𝒟. f consists of the
  readings, and the zero map on the two copies, whose relations are padH(a) and padV(a). Then
  f^(−1)(R) = answers(S), and dim U^A + dim R = raw(S) + padding(S).
- *Substitution.* Plugging is positionwise multiplication in the commutative C. It commutes with
  ζ_z^((i)), with scaling by μ_t, and with the projections to bags. So it commutes with λ_i, ν_i
  and every reading.
- *Generation.* Sums of generated families are generated. A box or strip is generated by its tag
  family with the column ⊗1. tail(n) is generated with full tags by the columns ⊗_i c_i with
  c_i ∈ 𝔞^(m_i) and Σ m_i ≥ n, since (𝔞^m)^ι is spanned by the c·e_a. For K_j: the probes see the
  spectators only through (C/𝔞)^ι, and product functionals separate points of a tensor product. So
  K_j is the sum of the strips with 𝔞^((1)) at a spectator, and of ker(m) tensored with the
  spectator factors. Here m : C^ι ⊗ C^ι → C^(ι×ι) is x ⊗ y ↦ pair(x, y), whose kernel is the sum
  over (a, a′) of the kernels of multiplication C ⊗ C → C placed at e_a ⊗ e_(a′). Both parts are
  generated with full tags. For the full relation: G is onto, since words with v_0 = e_(a_0)
  already give every coordinate. G maps box(S.H⁺) onto the span of graphs from H⁺, and likewise
  for V. So G^(−1)(Γ(S)) = box(S.H⁺) + box(S.V) + ker G. The kernel of G is the sum over
  a : Pos → ι of the plugs by (e_(a_i))_i of ker G_point, as G acts coordinatewise. So it is
  generated.

Route detail: in full.

**Checks.**

- *The identity on the toy family.* In the toy stage (Layer 10 Examples), on a point, 𝒟 = {0}, U = k
  and W = k. There are 6 cross checks, 2 pair checks and 1 full check, each with relation U. So
  raw = 1 + 9 = 10 for both S₀ and S. padding(S₀) = 1 + 1 = 2 and padding(S) = 1 + 0 = 1, and
  answers = W in both cases. The identity gives rank_T(S₀, S₀, S₀) = 11 and rank_T(S) = 10.
- *The rank formula.* With f the identity on one copy of U and R = 0, the formula gives
  dim U + 0 − 0 = dim U, the rank of the full test of RankTestsAndBlockApproximation §8.1.
- *One test.* T depends on the stage and not on ι or S, which is what makes scores of different
  families comparable in 12.4.

Locator: OAI26lib, FrobeniusGraphDetection/Realize.lean (feasible, plugAll, Realization.valid,
decompose, Realization.finite_columns, realize), System.lean (generated_rel, read_plug, systemTest),
Pair.lean (pairR_generated) and Full.lean (fullR_generated).
*Needs:* 10.2, 11.1; RankTestsAndBlockApproximation §8.1; Mathlib `PiTensorProduct`,
`Basis.piTensorProduct`, `LinearMap.finrank_range_add_finrank_ker`,
`Submodule.finrank_sup_add_finrank_inf_eq`.

### Examples

- For the toy stage, the test of 11.2 has rank 11 on the vacuum family and 10 on the charged one,
  a gap of 1 = ρ^(q+1), as 12.4 predicts.

### Dependencies

11.1 uses 10.1 and 10.2. 11.2 uses 10.2, 11.1 and RankTestsAndBlockApproximation §8.1.

## Layer 12: Charged and vacuum bounds and the detection law

For a stage over a finite-dimensional C. The charged bound and the vacuum bound compare answers
with padding. Domination compares the raw sizes, and 11.2 turns the three into a score gap.

### 12.1 Adapted bases and the charged bound

Prove:

- (i) *Adapted bases.* Let M be finite-dimensional with a decreasing filtration M = F_0 ⊇ F_1 ⊇ …
  ⊇ F_N = 0, and let P, Q ⊆ M be subspaces with (P + F_n) ∩ (Q + F_n) ⊆ (P ∩ Q) + F_n for
  1 ≤ n ≤ N. Then M has a basis such that every F_n, P and Q is spanned by the basis vectors it
  contains;
- (ii) *The charged bound.* For a charged family S on ι, padding(S) ≤ dim answers(S) + 𝔱(ι).

Route.

- (i) Let P_n and Q_n be the images of P ∩ F_n and Q ∩ F_n in F_n/F_(n+1). Then
  P_n ∩ Q_n = (P ∩ Q)_n. Indeed, if x ∈ P ∩ F_n and y ∈ Q ∩ F_n have x − y ∈ F_(n+1), then
  x ∈ (P + F_(n+1)) ∩ (Q + F_(n+1)), so x = r + f with r ∈ P ∩ Q and f ∈ F_(n+1), and r ∈ F_n.
  Choose a basis of F_n/F_(n+1) extending a basis of (P ∩ Q)_n by vectors of P_n and of Q_n. Lift
  these to P ∩ Q ∩ F_n, P ∩ F_n, Q ∩ F_n and F_n respectively. The lifts over all n form the basis,
  as each filtration is finite and exhaustive.
- (ii) Let Y_H = {y ∈ W : y(a) ∈ padH(a) for all a} and Y_V likewise with padV, so that
  dim Y_H + dim Y_V = padding(S). Let τ = u_0^(q−1)·∏_(i≠0) u_i.
  - *Y_V ⊆ answers.* Each λ_i keeps strip_j(S_j.V) for j ≠ i and maps tail(room(a + z)) into
    tail(room a), since ζ_z ∈ 𝔞^(wt z). So ν_i keeps the family (strip_j(S_j.V) + tail(room a))_a,
    which gives the cross checks. For the pair and full checks, w(0) ∈ box(S.V) + tail(q).
    Twist-stability puts the scaled box in the relation. A tail word with Σ m_i ≥ q either has
    some m_i ≥ 1 at a spectator, which every probe kills, or has pair(v_0, v_j) in 𝔞^q = 0. In the
    full check, either F kills v_0 ∈ 𝔞^((m_0)) with m_0 ≥ 1, or the product lies in 𝔞^q = 0.
  - *τ(Y_H) ⊆ answers.* ν_i·τ is the product of the u_l^(±1) with l ≠ i, which keep
    strip_i(S_i.H) + tail. This gives the cross checks. The twist is invisible to the other
    checks. In a pair reading, ζ at a spectator is killed by the probes, and ζ at 0 acts like ζ at
    j, so τ reads as u_0^(−1)u_0 = 1. In a full reading, F kills ζ at 0, so u_0 reads as 1, and all
    λ_i with i ≠ 0 read alike as one Λ. So ∏_(i≠0) u_i reads as (1 + Λ)^q = 1 + Λ^q = 1. This is
    where q = 0 in k is used. The checks then hold as for Y_V, with box(S.H).
  - *Meeting in the tail.* Let i₀ be the charged position. By (i), with F_n = 𝔞^((n)), P = S_(i₀).H,
    Q = S_(i₀).V and N = q, where P ∩ Q = 0, C^ι has an adapted basis B in which H and V are spanned
    by disjoint subsets. Use B at every position. The words of basis vectors form a basis of U, in
    which tail(n) is spanned by the words of total level ≥ n, and strip_(i₀)(H) by the words with
    an H-vector at i₀. So padH(a) ∩ padV(a) ⊆ (strip_(i₀)(H) + tail) ∩ (strip_(i₀)(V) + tail) =
    tail(room a), as an intersection of coordinate subspaces.
  - If y ∈ Y_H and τy ∈ Y_V, then y(a) ∈ tail(room a) for every a. By downward induction on the size
    of a: (τy − y)(a) involves only y at larger bags, so it lies in tail(room a). Hence
    y(a) ∈ padH(a) ∩ padV(a).
  - *Count.* τ restricted to Y_H maps into answers, Y_V ⊆ answers, and the y ∈ Y_H with τy ∈ Y_V lie
    in ∏_a tail(room a). So dim Y_H + dim Y_V = dim(τ(Y_H) + Y_V) + dim(Y_H ∩ τ^(−1)Y_V)
    ≤ dim answers(S) + 𝔱(ι).

Route detail: in full.

**Checks.**

- *Equality is attained.* For the charged toy family (Layer 10 Examples), padding = 1, answers = 1
  and 𝔱 = 0.
- *Charge is needed.* For a vacuum family (S₀, …, S₀) with σ ≠ ∅, 12.2 gives
  padding ≥ answers + 𝔱 + #σ^(q+1) > answers + 𝔱. On the toy, padding(S₀) = 2 > 1 = answers + 𝔱.
- *The hypothesis of (i) is needed.* Take M = k², F_1 = k(1, 1), F_2 = 0, P = k(1, 0) and
  Q = k(0, 1). At n = 1, (P + F_1) ∩ (Q + F_1) = M, while (P ∩ Q) + F_1 = F_1. No basis is adapted,
  since two vectors cannot span three distinct lines.

Locator: OAI26lib, FrobeniusGraphDetection/Adapt.lean (Rich, constraints, rich_pair), Tail.lean
(coord_tail) and Charged.lean (vert_feasible, hor_feasible, charged_meet, charged_tail,
charged_bound); Pair.lean (pair_twist) and Full.lean (full_twist).
*Needs:* 10.4, 11.1; Mathlib `Submodule.finrank_sup_add_finrank_inf_eq`.

### 12.2 The vacuum bound

Prove: if a slot S₀ on ι₀ has a vacuum structure with σ ≠ ∅, then
dim answers(S₀, …, S₀) + 𝔱(ι₀) + #σ^(q+1) ≤ padding(S₀, …, S₀).

Route.

- *A vacuum basis.* By 12.1(i), with P = H and Q = V, using the span clause and
  span(v) = H ∩ V, C^ι has a basis adapted to 𝔞^((n)), H and V. Separation functionals from
  independence and evaluation allow the v_a, at level 0, and the ζ_z·v_a, at level wt(z), to be
  basis vectors. The ζ_z·v_a lie outside H + V + 𝔞^((wt z + 1)).
- *Coordinates.* In the word basis, padH(a) and padV(a) are coordinate subspaces. Keep, at each bag
  a, the coordinates of words that are all-H, all-V or of total level ≥ room(a). For each nonempty
  bag c choose a symbol z ∈ c, and add the *anchor* coordinates at c − z of the words with
  ζ_z·v_(u_0) at position 0 and v_(u_j) at j ≠ 0, for u ∈ σ^(Pos).
- *Counting.* The all-section words, #σ^(q+1) of them and of level 0 < room(a), are both all-H and
  all-V. So #kept(a) + dim tail(room a) + #σ^(q+1) ≤ dim padH(a) + dim padV(a). The map that
  sends (w, p), with w an answer and p ∈ k^(σ^(Pos)), to the kept and anchor coordinates of w and to
  p at the empty bag is injective once every hidden answer vanishes. That gives the bound.
- *Hidden answers vanish.* Let w be an answer whose kept and anchor coordinates vanish.
  - At the top bag order, a leading word has exactly one letter outside the sections, by the cross
    checks one order lower.
  - Moves through a third position (q ≥ 2) and swaps of symbols, both from the cross checks, show
    that the outside letter is a shifted section ζ_z·v_a. They carry it to position 0 at any
    symbol, against the anchors. So w is concentrated on the empty bag.
  - At the empty bag, the single-outside slices of w(0) form a family passing the pair and graph
    tests of 10.3, by the pair and full checks. Recovery makes them symbol combinations modulo
    H + V. The anchors and the kept coordinates force these combinations to be zero, so w = 0.

Route detail: outlined. The steps above are carried by OAI26lib FrobeniusGraphDetection/VacTop.lean
(Lead.out, Lead.rest, Lead.move), VacPropagate.lean (Lead.slot, Lead.payload_zero,
Hidden.constant) and VacBase.lean (slice, Hidden.recovered, Hidden.zero).

**Checks.**

- *The toy vacuum.* For S₀ of the Layer 10 Examples: answers = 1, 𝔱 = 0, #σ³ = 1 and padding = 2,
  so 1 + 0 + 1 ≤ 2 holds with equality.
- *Where σ ≠ ∅ is used.* In the last step of the vanishing of hidden answers, a leading word with
  its outside letter at position i is read as a slice of w(0) through a word u : Pos → σ that has
  its section letters at the positions other than i and some letter at i. Such a u exists only for
  σ ≠ ∅. In 12.4, σ ≠ ∅ comes from ρ > 0. A vacuum structure with σ = ∅ is not empty of content:
  Recovery is automatic (10.3 Checks), but for C = k, 𝔞 = 0 and H = V = k the span clause at n = 1
  would say k ⊆ 0, so that slot has no vacuum structure with σ = ∅, while it has the one of
  density 1 of the Layer 10 Examples.

Locator: OAI26lib, FrobeniusGraphDetection/VacBasis.lean (VacBasis), VacCode.lean (keep, mark,
Hidden, count, bound_of_invisible), VacTop.lean, VacPropagate.lean and VacBase.lean
(Hidden.zero).
*Needs:* 10.3, 10.4, 11.1, 12.1.

### 12.3 Domination

Prove: if S₀ on ι₀ dominates S on ι (10.5), with ι and ι₀ nonempty, then
(raw(S) + 𝔱(ι))/#ι^(q+1) ≤ (raw(S₀, …, S₀) + 𝔱(ι₀))/#ι₀^(q+1).

Route, check by check.

- *Unknowns and tails.* dim W/#ι^(q+1) = #𝒟·(dim C)^(q+1), and
  tail_ι(n) = tail_point(n) ⊗ (k^ι)^(⊗(q+1)). So both are normalised identically on the two sides.
- *Cross checks.* At position i, take a basis of C^ι adapted to the chains (𝔞^((n)))_n and
  (S_i.H + 𝔞^((n)))_n (12.1(i) with Q = C^ι). Give a vector the *price* q if it lies in S_i.H, and
  its level otherwise. Do the same at j with S_j.V, and use levels elsewhere. The relation of
  cross(i, j, a) is spanned by the words of total price ≥ room(a). Its dimension is their number.
  At position i, the number of vectors of price ≥ m is dim(S_i.H + 𝔞^((m))) =
  #ι·(dim_m(S_i.H) + dim 𝔞^m). Replicate the letters #ι₀ times on one side and #ι times on the
  other. Domination then gives, at every position and threshold m, at least as many letters of
  price ≥ m on the S₀ side. Hall's theorem (Mathlib
  `Finset.all_card_le_biUnion_card_iff_exists_injective`) gives a price-nondecreasing injection of
  letters at each position, hence of words. So the normalised count is monotone.
- *Pair checks.* Modulo K_j, U becomes C^(ι×ι) ⊗ ((C/𝔞)^ι)^(⊗(q−1)), and the active boxes become
  Π(S_0, S_j) tensored with it. So codim(pair relation)/#ι^(q+1) = pd(S_0, S_j)·(dim C/𝔞)^(q−1),
  and domination compares it.
- *Full checks.* G is onto (11.2), so codim(full relation) = codim Γ(S), and the normalised
  codimension is gd(S).

Route detail: in full.

**Checks.**

- *The toy.* Both sides equal 10 + 0 = 10 (11.2 Checks).
- *Prices.* For C = k[ε]/(ε²), q = 2, 𝔞 = (ε), ι a point and H = k·1, the letters are 1, of
  price 2, and ε, of level 1. There are 2 letters of price ≥ 1, and dim(H + 𝔞) = 1·(dim_1(H) +
  dim 𝔞) = 1 + 1. There is 1 letter of price ≥ 2, and dim(H + 𝔞²) = dim_2(H) + 0 = 1.

Locator: OAI26lib, FrobeniusGraphDetection/Price.lean, Match.lean, PairSize.lean, Full.lean
(ratio_fullR) and Gap.lean (baseline_le).
*Needs:* 10.5, 11.1, 11.2, 12.1; Mathlib `Finset.all_card_le_biUnion_card_iff_exists_injective`.

### 12.4 The detection law

Prove: for every field k, every finite-dimensional commutative k-algebra C, every q and every stage
there is a detector test T, depending on the stage only, with the following property. For all
nonempty finite ι₀ and ι, every slot S₀ on ι₀ with a vacuum structure of density ρ > 0, and every
charged family S = (S_i)_(i∈Pos) on ι dominated by S₀:
score_T(S) + ρ^(q+1) ≤ score_T(S₀, …, S₀).

The Lean file states this as `detection_law`.

Route. Take T from 11.2. ρ > 0 gives σ ≠ ∅. By 11.2 and 12.1, rank_T(S) ≤ raw(S) + 𝔱(ι). By 11.2
and 12.2, rank_T(S₀, …) ≥ raw(S₀, …) + 𝔱(ι₀) + #σ^(q+1). Divide by #ι^(q+1) and #ι₀^(q+1), apply
12.3, and use ρ^(q+1) = #σ^(q+1)/#ι₀^(q+1).

Route detail: in full.

**Checks.**

- *The toy.* score_T(S) = 10, score_T(S₀, S₀, S₀) = 11 and ρ³ = 1, so the law holds with
  equality.
- *Every hypothesis is used.* Charge gives the upper bound on rank_T(S), the vacuum gives the lower
  bound on the vacuum rank, domination compares the raw sizes, and ρ > 0 gives σ ≠ ∅.

Locator: OAI26lib, FrobeniusGraphDetection/Spec.lean (UniformGap, DetectionLaw) and Law.lean
(uniform_gap).
*Needs:* 10.4, 10.5, 11.2, 12.1, 12.2, 12.3; RankTestsAndBlockApproximation §8.1.

### Examples

- The toy stage of Layer 10 attains every bound of this layer with equality.

### Dependencies

12.1 uses 10.4 and 11.1. 12.2 uses 10.3, 10.4, 11.1 and 12.1. 12.3 uses 10.5, 11.1, 11.2 and
12.1. 12.4 uses 10.4, 10.5, 11.2, 12.1–12.3 and RankTestsAndBlockApproximation §8.1.

## Layer 13: Symbols and recovery on a board

On a board, the kernel of restriction from H¹(D_(qA), O) to H¹(D_A, O) has a basis of symbols
adapted to the thicknesses rA. With the band, the inflation by Q and three twists, they form a
stage. The slot of an evaluation-good bundle, with the tips of its sections, satisfies the
evaluation clause and Recovery for that stage.

### 13.1 Symbols and the stage of a board

Define, for a board of degree d and scale q over a separably closed k, and A ≥ 1:

- N_n = M_O + 𝒱 ⊆ 𝒥_n(Mark_d), the jets whose class in H¹(D_n, O) vanishes (8.5(ii));
- *symbols for A*: a finite set Z with weights 0 < wt(z) < q and jets ζ_z ∈ 𝒥_(qA) of horizontal
  order ≥ 0 and x-order ≥ wt(z)·A, such that:
  - (independence) for 1 ≤ r ≤ q, if the thinning of Σ_z c_z·ζ_z to D_(rA) lies in N_(rA), then
    c_z = 0 whenever wt(z) < r;
  - (spanning) every x ∈ 𝒥_(qA) whose thinning to D_A lies in N_A has x − Σ_z c_z·ζ_z ∈ N_(qA)
    for some c;
- for symbols and T, w ∈ ℕ, the *stage* s(T, w) over C = ℬ_(qA,w)(Mark_d): 𝔞 is the ideal
  generated by e^A, whose r-th power is the set of band elements of x-order ≥ rA; F is the
  inflation Inf_Q of 8.1, from ℬ_(qA,w) to itself; the twists are 0, 1 and 2, with
  μ_0 = π_w(x^T), μ_1 = π_w(α_Y^T) and μ_2 = 1; the symbols are Z with the weights wt and the band
  elements π_w(ζ_z).

**Checks.**

- *s(T, w) is a stage.* q ≥ 2 is a power of p = char k by the definition of a board
  (RankGapsOnThickCrosses §1.3). 𝔞^q is generated by e^(qA), which is 0. Inf_Q sends e^A to
  c_Q^A·e^(qA), which is 0. π_w(ζ_z) has x-order ≥ wt(z)·A, so it lies in 𝔞^(wt(z)).
- *Symbols are a basis.* Independence and spanning say that the classes of the ζ_z form a basis of
  the kernel K_1 of H¹(D_(qA), O) → H¹(D_A, O), adapted to the chain of kernels K_r of the
  restrictions to D_(rA), with the classes of weight ≥ r spanning K_r. For q = 2 there is one
  weight, and Z is a basis of K_1.

Locator: OAI26lib, ThickenedCross/Symbols.lean (Panel.zeroLine, Symbols, Symbols.stage),
StageJ.lean (stageJ, mem_stageJ_pow, stageJ_pow, kills_stageJ) and Coeff.lean (mu).
*Needs:* 8.1, 8.4, 8.5, 10.1; RankGapsOnThickCrosses §1.3.

### 13.2 Existence of symbols and the recovery law

Let a board over a separably closed k be given. Prove:

- (i) symbols for A exist for all large A;
- (ii) *the recovery law*. Let symbols for A be given, with T, w ∈ ℕ, a neutral E of index ι on
  D_(qA), evaluation-good with data (A, T) (RankGapsOnThickCrosses §6.3), and a basis (b_a)_(a∈σ)
  of its sections. Let m be a margin such that m and the merged margins of the pair and full warps
  fit (qA, w). Put v_a = t_m(e_(qA)(b_a)). Then, for the stage s(T, w), the slot σ_(T,m,w)(E) and
  the v_a satisfy the evaluation clause of 10.4 and Recovery (10.3). In particular this holds for
  every board over an algebraically closed field.

Route.

- (i) H¹(D_(qA), O) is finite-dimensional (9.3(i)). Let K_r be the kernel of its restriction to
  D_(rA), so K_1 ⊇ K_2 ⊇ … ⊇ K_q = 0. Choose a basis of K_1 adapted to this chain, and give a class
  in K_r ∖ K_(r+1) the weight r. A class in K_r is represented by a jet whose thinning to D_(rA) is
  m + v with m ∈ M_O and v vertical. Lifting m to D_(qA) (8.5(iii)) and subtracting gives a
  representative of x-order ≥ rA. Its horizontal order is raised layer by layer. At x-layer
  i ≥ A, multiply by the meromorphic jet x^i·z^(2s−i)/(yw)^s with s = ⌈i/2⌉ (9.3(i)), whose
  horizontal order is ≥ ⌊i/2⌋. A scalar bound K₀ on D_1 then leaves an error of horizontal order
  ≥ ⌊i/2⌋ − K₀, which is ≥ 0 once A ≥ 2K₀. Independence and spanning restate the adapted basis.
- (ii) *Readers.* Evaluation-goodness gives, for each basis vector b_c, each a and each
  t ∈ {x, y, z}, a section of E^∨(T) pairing with b_c to t^T at c = a and to 0 otherwise. Their
  expansions are k-linear readers of the coordinates of the v_a. A member x_i(β) of a family
  defines an obstruction class κ_i(β) in H¹(D_(qA), E), through a jet lift and 8.5(ii).
- *Links.* The pair test at positions 0 and i, read by the readers, gives the identity
  t^T·κ_i(b[0 ↦ c]∖i) = Σ_a ⟨reader_c^t, κ_0(b[i ↦ a]∖0)⟩·b_a, and the symmetric one.
- *The Frobenius test.* The graph test, contracted by the readers at the positions ≠ 0, cancels
  the terms with the obstruction at a negative position, by the links and because q = 0 in k. What
  remains is Q^*κ_0 times each of x^T, y^T and z^T. Injectivity of Q^* on H¹ of E|_(D_A)(3T)
  (evaluation-good) then kills κ_0 on D_A.
- *Glueing.* For a vector bundle M on D_n with A ≤ n ≤ qA, the divisor sequence
  0 → M|_(D_(n−A)) ⊗ O(−A·D) → M → M|_(D_A) → 0 (SchemeAndStackFoundations Layer 2, its section on
  divisor sequences and Euler characteristics along nilpotent ideals) shows that the classes of
  H¹(D_n, M) killed on D_A are *positive*, the images of classes of its first term, and that this
  image map on H¹ is injective when restriction of sections of M to D_A is onto. Positive scalar
  classes that agree under the three coordinate powers glue, by the Koszul sequence of x^T, y^T and
  z^T. With U = 3T, the coordinate powers at U are glued using the rigidity of scalar sections at
  the twists 2U, 3U and 4U, and a positive scalar class killed by them is detected using it at U
  and 2U. That rigidity is the first clause of evaluation-goodness (RankGapsOnThickCrosses §6.3):
  restriction of sections of H^(j·3T) from D_n to D_A is bijective for A ≤ n ≤ qA and 0 ≤ j ≤ 4. So
  κ_0 = Σ_a θ_a·b_a with θ_a in the kernel of H¹(D_(qA), O) → H¹(D_A, O). By 13.1 this kernel is
  spanned by the symbols, which gives one tensor c. The links then reconstruct every κ_i from the
  same c.
- *Independence.* The evaluation clause follows from the independence of the symbols at each
  thickness rA, read through the readers.

Route detail: (i) in full. (ii) outlined: the five steps above are carried by OAI26lib
EvaluationRecovery/Readers.lean, Two.lean (pair_links), Last.lean (thin_last), Koszul.lean
(glue) and Links.lean (recovered), with Independent.lean (Readers.independent) and
GraphRelations.lean (Readers.recovers).

**Checks.**

- *Where large A enters the route of (i).* The layer-by-layer bound ⌊i/2⌋ − K₀ is negative for
  i < 2K₀: for K₀ = 3 the layer i = 5 gets 2 − 3 = −1 and the layer i = 6 gets 3 − 3 = 0. Taking
  A ≥ 2K₀ puts every layer i ≥ A in range. This locates the use of large A in the route; it does
  not exhibit a board on which symbols fail to exist for small A.
- *q = 0 in k is used.* The cancellation in the Frobenius test sums q equal contributions from the
  negative positions. Over a field where q ≠ 0 these do not cancel, and the stage of 10.1 does not
  exist there.
- *Fitting of the merged margins is used.* The pair and graph tests live on ι² and ι^(Pos), with the
  merged margins. The route reads a relation among their tips as one among jets modulo M + 𝒱, and
  so as a class of H¹ (8.5(ii)). That needs a tip 0 to force a vertical jet, which holds at a
  margin that fits (qA, w) and fails at one that does not (the Check of 9.3 on what fitting
  gives). Truncation itself stays multiplicative at every margin ≥ 0 (8.1(b)).
- *The rigidity range.* At T = 1 the glueing at U = 3 uses rigidity of scalar sections at the twists
  6, 9 and 12, and detection uses 3 and 6. Rigidity at the twists up to 3T = 3 alone does not reach
  them; the first clause of evaluation-goodness, with m ≤ 4, does.

Locator: OAI26lib, ThickenedCross/SymbolExists.lean (symbols_of_scalar), SymbolBasis.lean
(WeightedBasis, exists_weighted_reps) and ScalarSystem.lean (approximate);
EvaluationRecovery/Results.lean (Detection.Recovers, RecoveryLaw), Eval.lean (EvalGood),
Readers.lean (Readers), Two.lean, Last.lean, Koszul.lean, Links.lean, Independent.lean and
GraphRelations.lean.
*Needs:* 8.3, 8.4, 8.5, 9.1, 9.2, 9.3, 10.3, 10.4, 13.1; RankGapsOnThickCrosses §§1.3 and 6.3;
SchemeAndStackFoundations Layer 2 (its section on divisor sequences and Euler characteristics along
nilpotent ideals).

### Examples

- For q = 2 every symbol has weight 1. The stage s(T, w) then has 𝔞² = 0, and Recovery asks the
  families to be combinations of the ζ_z·v_a with one symbol each.

### Dependencies

13.1 uses 8.1, 8.4, 8.5, 10.1 and RankGapsOnThickCrosses §1.3. 13.2 uses 8.3–8.5, 9.1–9.3, 10.3,
10.4, 13.1, RankGapsOnThickCrosses §§1.3 and 6.3, and SchemeAndStackFoundations Layer 2 (its
section on divisor sequences and Euler characteristics along nilpotent ideals).

## Layer 14: The geometric gap and the score gap on a board

The detection law applied to the slots of a board gives the geometric gap law. With the supply of
reservoirs, the barrier, the comparisons and regularisation of RankGapsOnThickCrosses, it becomes
a score gap for pushed rows of Frobenius-pushed letters.

### 14.1 The geometric gap law

Prove: for every board over a separably closed k there is A₀ such that, for all A ≥ A₀, T ∈ ℕ and
c ∈ ℤ, there are b, w ∈ ℕ with 0 < b and b + 1 + qA ≤ w, and a detector test over
ℬ_(qA,w)(Mark_d), with:

- (detect) for every finite ι, every margin m on ι in [b, b + 1] and every E of index ι on D_(qA)
  bounded by c, E and E(T) are W-detected at (m, w);
- (gap) for every ρ > 0, all finite ι₀ and nonempty finite ι, every m₀ on ι₀ in [b, b + 1] and
  every m on ι matching m₀, every vacuum V of index ι₀ on D_(qA) that is a vacuum base with data
  (A, c, ρ) and evaluation-good with data (A, T), and every family (E_i)_(i∈Pos q) of index ι
  that is charged data with bound c and ahead of V with twist T (RankGapsOnThickCrosses §§6.3 and
  7.1; the member E_0 at position 0 is not V):
  score((σ_(T,m,w)(E_i))_i) + ρ^(q+1) ≤ score(σ_(T,m₀,w)(V), …, σ_(T,m₀,w)(V)).

In particular this holds for every board over an algebraically closed field.

Route.

- *Parameters.* Take A₀ from 13.2(i). For A ≥ A₀, T and c, take a scalar bound K on every D_r with
  r ≤ qA and a pole bound C for (qA, T, c) (9.3(i)). Choose b ≥ max(K + C, θ_pair(K, C),
  θ_full(K, C)) and w ≥ max(2(b + 1 + K + C), 2q(b + 1) + qA). Then b + 1 + qA ≤ w, every margin in
  [b, b + 1] fits (qA, w), and so do the merged margins of every warp of weight ≤ 2q. The test is
  the one of 12.4 for the stage s(T, w) of 13.1.
- *Detect.* 9.3(ii).
- *The vacuum structure.* ι₀ is nonempty, since ρ ≤ nh⁰(V) and nh⁰ of the zero bundle is 0. For
  the slot S₀ = σ_(T,m₀,w)(V) take v_a = t_(m₀)(e(b_a)) for a basis (b_a) of the sections of V.
  Twist-stability: x^T, α_Y^T and 1, whose truncations are the three twists μ_0, μ_1 and μ_2 of
  13.1, are vertical and are the expansions of the sections x^T, y^T and z^T of H^T, so they carry
  M(V) ∩ inside(m₀) into M(V(T)) ∩ inside(m₀) by 8.4(iii), and keep the vertical space V_(m₀).
  The v_a lie in S₀.H ∩ S₀.V by 9.3(iii). Modulo 𝔞^((r)), the thinning clause of 9.3(iii), with
  K′ = K + C ≤ b, identifies the images of S₀.H and S₀.V with the sides of V|_(D_(rA)). Their
  intersection is the tips of the sections on D_(rA). These are the restrictions of the sections
  on D_(qA), as the vacuum base has bijective restrictions, which gives the span clause. With
  W-detection on D_A, it also gives independence. The evaluation clause and Recovery are 13.2(ii).
  The density is h⁰(V)/#ι₀ = nh⁰(V) ≥ ρ.
- *Charge.* Every σ_(T,m,w)(E_i) is twist-stable, by the argument given for S₀. At the position i₀
  where h⁰(E_(i₀)|_(D_(rA))) = 0, the same identification gives
  (H + 𝔞^((r))) ∩ (V + 𝔞^((r))) ⊆ 𝔞^((r)).
- *Domination.* By 9.3(iii) on D_(rA), dim_r(σ.H) = nχ(E|_(D_(rA))) + dim ℬ_(rA,w) − dim_r(V_m),
  and dim_r(V_m) = dim_r(V_(m₀)) for matching margins. So the slot clause of "ahead" gives the
  first clause of domination. By 9.3(iv), pd and gd are the nh¹ of the graph bundles of the pair
  warp with s = (0, i) and of the full warp with s the identity. Both have Σ_j scale(j)·sign(s(j)) =
  0 and weight ≤ 2q, so the graph clause of "ahead" gives the rest.
- *Gap.* 12.4, with ρ^(q+1) ≤ (density)^(q+1).

Route detail: in full, given 9.3, 12.4 and 13.2.

**Checks.**

- *The full warp balances.* Position 0 is twisted, of scale q, and the q other positions are plain,
  of scale 1. So Σ_j scale(j)·sign(j) = q − q = 0, and the graph clause of "ahead" applies to it.
- *ρ ≤ density is all that is used of ρ.* The vacuum base gives ρ ≤ nh⁰(V), and the gap is
  stated with ρ, not with the density, so that it holds uniformly in V.
- *The vacuum is not the member at 0.* On the pair warp with s = (0, i), the graph clause of
  "ahead" compares V(T) ⊗ V(T) with E_0(T) ⊗ E_i(T) (RankGapsOnThickCrosses §7.1). This is the
  pair defect of 10.5 for the slots of the family at 0 and i against two copies of S₀, so the
  family has q + 1 members and the vacuum is a separate bundle.
- *The library's form.* OAI26lib proves the law for algebraically closed k
  (ThickenedCross/GapInternal.lean, geometric_gap).

Locator: OAI26lib, ThickenedCross/GapSpec.lean (GeometricGap, GeometricGapLaw), Parameters.lean
(Enough, exists_pos, fits, fits_merge), StageSlots.lean (Symbols.twists, charged, v_mem, v_ind,
v_span), Better.lean (Symbols.branchDim_vert, branch_hor, better) and GapInternal.lean
(Ready.vacuum, geometric_gap).
*Needs:* 8.4, 9.1, 9.2, 9.3, 10.4, 10.5, 12.4, 13.1, 13.2; RankGapsOnThickCrosses §§2.9, 6.3 and
7.1.

### 14.2 Rows, pushes and the round gap

Define, on a board over an algebraically closed k of prime characteristic p, with n, A, T, b,
w ∈ ℕ, a detector test over ℬ_(qA,w)(Mark_d), δ ∈ ℝ, a tilt U of scale R over k and w_c ∈ ℕ:

- U_(qA) : D_(RqA) → D_(qA), the restriction of U (RankGapsOnThickCrosses §1.3). A *vacuum push*
  of index ι is a push (Conventions) of the trivial bundle of index a point twisted by
  H^(w_c + n³) along U_(qA);
- for a level L (RankGapsOnThickCrosses §2.8), a nonempty finite M, bundles E_z (z ∈ ℤ) of index M
  on D_(RqA) and a finite set J, the *row gap on J* holds if:
  - (zero) row(E, f) is correctable at n³ (RankGapsOnThickCrosses §6.4) for every f : J → ℤ with
    Σ_j f(j) = 0;
  - (gap) for every x at which L is bad, every f : Pos q → ℤ^J whose row sums are x at 0 and −x
    elsewhere, all nonempty finite ι₀ and ι, every m₀ on ι₀ in [b, b + 1] and every m on ι matching
    m₀, every vacuum push V of index ι₀, and all pushes C_i of index ι of row(E, f(i))(w_c) along
    U_(qA): score((σ_(T,m,w)(C_i))_i) + δ ≤ score(σ_(T,m₀,w)(V), …);
- the *round gap* holds if:
  - (detect) every vacuum push V of nonempty index, and V(T), are W-detected at (m, w) for every m
    in [b, b + 1];
  - (rows) for every level L, every nonempty finite I and every family (G_z)_(z∈ℤ) of twisted
    bundles of index I on X with finitely many values and G_z of charge g^z, for all large e: for
    every nonempty finite M, every family E with E_z a push of G_z|_(D_(RqAp^e)) along the absolute
    p^e-Frobenius D_(RqAp^e) → D_(RqA) (SchemeAndStackFoundations Layer 0, its section on Frobenius
    on line bundles, thickenings and fibres, (b)), and every J with n² elements,
    the row gap on J holds.

**Checks.**

- *Pushes along the Frobenius exist.* G_z has a weight for L, so it is calm
  (RankGapsOnThickCrosses §2.8(i)), and its restriction to D_(RqAp^e) is neutral. The absolute
  Frobenius D_(RqAp^e) → D_(RqA) is finite and flat of rank p^(2e), by base change from X.
- *Weights.* With q = 2 and x = 1, a valid f has row sums 1, −1 and −1, and every row has n²
  letters.

Locator: OAI26lib, UniformRankGap/Master.lean (Pushed, row, Correctable, VacPush, RowGap,
RoundGap).
*Needs:* 9.1, 9.5; RankGapsOnThickCrosses §§1.3, 2.5, 2.8 and 6.4; RankTestsAndBlockApproximation
§8.1; SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and
fibres).

### 14.3 The score gap on a board

Prove: for every algebraically closed k of prime characteristic and every board over k there are
A, T, b, w > 0 with b + 1 + qA ≤ w, a detector test over ℬ_(qA,w)(Mark_d) and δ > 0 such that, for
all large n, there are R with n^40 ≤ R ≤ n^41, a tilt U of scale R over k and w_c ∈ ℕ for which the
round gap holds at (n, A, T, b, w, test, δ, U, w_c). Here (A, T, b, w, test, δ) are chosen before
n, and (R, U, w_c) depend on n only.

Route ((EB) used).

- *Supply.* RankGapsOnThickCrosses §6.2(iii) gives u, m, b₀ and ρ > 0. Put δ = ρ^(q+1).
- *Order of choices.* Take A₀ from 14.1. Then take T large for the supply, then A ≥ A₀ large, then
  a slot bound c large for these, then b, w and the test from 14.1 for (A, T, c). The slot bound
  serves:
  - one compression cost for all iterates of Q and at the shore (RankGapsOnThickCrosses
    §3.3(ii)–(iii));
  - readiness (RankGapsOnThickCrosses §3.1(vi));
  - the shift of RankGapsOnThickCrosses §7.2(iv);
  - the barrier (RankGapsOnThickCrosses §5.2);
  - the bounds of the thick curves.
- *Scale.* For large n choose s with n^40 ≤ q^(s+m) ≤ n^41 and n³ ≤ q^s, which exists since
  q ≤ n. Put U = Q^(s+m), R = q^(s+m) and w_c = q^s·u. Regularise with bound n³ − c
  (RankGapsOnThickCrosses §4.2).
- *Detect.* Vacuum pushes are shadows (RankGapsOnThickCrosses §6.3) of pool(U, w_c + n³)
  (RankGapsOnThickCrosses §6.1), which is a reservoir by the supply. So they are bounded, and 14.1
  (detect) applies.
- *Zero.* By regularisation a row of weight sum 0 is the restriction of a balanced member of the
  batch, which is neutral of bound n³ − c on X (RankGapsOnThickCrosses §4.2) and so ready at n³
  (RankGapsOnThickCrosses §3.1(vi)). Correction (RankGapsOnThickCrosses §6.4) applies, as k is
  infinite.
- *Gap.* By regularisation the rows are restrictions of members of a batch at a level L′ bad at x,
  each with shore bound n³ − c. The members at positions 0 and i have opposite weights x and −x, so
  their product is balanced and has bound n³ − c on X. With these two bounds the barrier
  (RankGapsOnThickCrosses §5.2) makes the pushes C_i charged data. They are ahead of the vacuum push
  by the slot comparison (RankGapsOnThickCrosses §7.2(vi)) and the graph comparison
  (RankGapsOnThickCrosses §7.2(v)). These are applied to the motions of the charged and the vacuum
  looms along U (RankGapsOnThickCrosses §3.3(iv)–(v)), with the level transported along U
  (RankGapsOnThickCrosses §2.8(ii)). The vacuum push is a vacuum base and evaluation-good
  (RankGapsOnThickCrosses §6.3). So 14.1 (gap) applies with ρ, giving δ = ρ^(q+1).

Route detail: outlined. The order of choices and the round gap are carried by OAI26lib
UniformRankGap/Gap.lean (its final assembly and the outer comparison), with Master.lean for the
statement.

**Checks.**

- *The scale exists.* q^(s+m) runs through powers of q, consecutive ones differing by the factor
  q. The interval [n^40, n^41] has ratio n ≥ q, so it contains one, and the condition n³ ≤ q^s
  holds once n^37 ≥ q^m.
- *k infinite is used.* Correction of rows (RankGapsOnThickCrosses §6.4) assumes k infinite, which
  an algebraically closed field is.
- *Uniformity.* The test and δ come before n. The vault of 15.6 needs exactly this: one test for
  all n, compared with the absence of working detectors of RankTestsAndBlockApproximation §8.7(b).

Locator: OAI26lib, UniformRankGap/Master.lean (MasterGap) and Gap.lean; Supply.lean, Shadow.lean,
Barrier.lean, Correct.lean, Motion.lean, MotionCompare.lean, Level.lean and Shift.lean.
*Needs:* 14.1, 14.2; RankGapsOnThickCrosses §§2.8, 2.9, 3.1, 3.3, 4.1, 4.2, 5.2, 6.1, 6.2, 6.3, 6.4
and 7.2; SchemeAndStackFoundations §2.11 and SchemeAndStackFoundations Layer 2 (its section on étale
direct images along integral morphisms); EtaleCohomologyFoundations §F.0.4.

### Examples

- For a board on ℙ² over 𝔽̄_p (RankGapsOnThickCrosses Layer 1, Examples), 14.3 gives one test over
  ℬ_(qA,w)(Mark_4) and one δ > 0 for all large n, with U an iterate of the Frobenius tilt.

### Dependencies

14.1 uses 8.4, 9.1–9.3, 10.4, 10.5, 12.4, 13.1, 13.2 and RankGapsOnThickCrosses §§2.9, 6.3 and
7.1. 14.2 uses 9.1, 9.5, RankGapsOnThickCrosses §§1.3, 2.5, 2.8 and 6.4,
RankTestsAndBlockApproximation §8.1 and SchemeAndStackFoundations Layer 0 (its section on Frobenius
on line bundles, thickenings and fibres). 14.3 uses 14.1, 14.2, RankGapsOnThickCrosses §§2.8, 2.9,
3.1, 3.3, 4.1, 4.2, 5.2, 6.1–6.4 and 7.2, and, for (EB), SchemeAndStackFoundations §2.11,
SchemeAndStackFoundations Layer 2 (its section on étale direct images along integral morphisms) and
EtaleCohomologyFoundations §F.0.4.

## Layer 15: Frobenius pushes, frames and bounded exponent

Pushes along finite flat maps are written in coordinates. On a board, pushes along a tilt turn
jets into digits, which makes a vault of RankTestsAndBlockApproximation §8.2 out of a vacuum.
Frames and letters read Frobenius-pushed bundles into the band. Under the score gap, a level bad at
every small weight would give a working detector, which the detector exclusion forbids.

### 15.1 Bases along a map and the push law

Let f : X → Y be finite and flat, of rank #D at every point of Y, for a finite set D, with Y
nonempty. A *basis along f* indexed by D is a family b : D → C⁰(X) such that
v ↦ Σ_d b_d·f^*(v_d) is a bijection C⁰(Y)^D → C⁰(X). Prove:

- (i) a basis along f indexed by D exists;
- (ii) *the push law*. For every basis b along f and every neutral twisted bundle E of index I on X,
  there is a push F of E along f (Conventions), of index D × I, with the following property. For
  every line bundle L on Y with generators e of its stalks at the geometric points of Y, and every
  v ∈ C⁰(Y)^(D×I), v is a section of F·L_e if and only if (Σ_d b_d·f^*(v(d, i)))_i is a section
  of E·L_(f^*e);
- (iii) *the sheaf form.* The vector bundle V(F) is the direct image f_*V(E). At every geometric
  point y of Y, the coordinates of F are those of the frame (b_d·ν_i)_((d,i)) of the stalk of
  f_*V(E), formed from the basis b at y and the frame ν of V(E) that the coordinates of E give at
  the geometric points over y. For a line bundle L with generators e of its stalks, the criterion
  of (ii) is the projection isomorphism f_*V(E) ⊗ L ≅ f_*(V(E) ⊗ f^*L) read in these frames, where
  it is the identity on coordinates.

Route ((EB) used).

- (i) By the stalk clause of (EB) (Conventions), C⁰(X) is, as a C⁰(Y)-algebra, the
  product over the geometric points y of Y of the stalks (f_*O_X)_y. Each is finite and flat over
  the local ring O^sh_(Y,y), of rank #D, hence free (Mathlib `Module.free_of_flat_of_isLocalRing`).
  A basis at each y, indexed by D, gives b.
- (ii) The cofaces d₀(b) and d₁(b) are bases along f for C¹ in the same sense, and so are the three
  cofaces into C², since the Godement terms are products of stalks and (EB) applies to each. Let Φ
  be the I × (D × I) matrix with Φ(i, (d, i′)) = b_d·δ_(ii′). There is exactly one matrix F over
  C¹(Y) with d₁(Φ)·f^*F = E·d₀(Φ). It is invertible and neutral, as E is, by the same uniqueness for
  its inverse and one degree up, and Φ is a morphism f^*F → E making v ↦ Φ·f^*v a bijection. So F
  represents f_*[E] (RankGapsOnThickCrosses §2.5). For the criterion, apply Φ·f^* to d₁(v) =
  F·L_e·d₀(v), using f^*L_e = L_(f^*e) and that d₁(Φ)·f^* is injective.
- (iii) Let f′ : X′ → Y′ be the base change of f to Y′ = Spec O^sh_(Y,y). As f is finite, the stalk
  of f_*V(E) at y is f′_*(V(E)|_(X′)) (Tau Ceti
  `AlgebraicGeometry.Scheme.Modules.isIso_pushforwardBaseChange_app_of_isAffineHom`), and by the
  stalk clause of (EB) X′ is the disjoint union of the spectra of the strict henselisations at the
  geometric points over y. Over Y′, b is a frame of f′_*O_(X′), so f′ is finite locally free and
  hence of finite presentation, and the components of E give a frame ν of V(E)|_(X′), so the
  products b_d·ν_i are a frame of f′_*(V(E)|_(X′)) (SchemeAndStackFoundations §0.33, with V = Y′). Φ
  sends the standard frame of V(F) at y to this frame, which identifies V(F) with f_*V(E), as
  RankGapsOnThickCrosses §2.5 has it for the classes. The projection isomorphism for N = L with the
  frame e is the identity on coordinates (SchemeAndStackFoundations §0.33), and in coordinates it is
  the criterion of (ii).

Route detail: in full.

**Checks.**

- *Flatness is needed.* For the closed immersion Spec k → Spec k[ε]/(ε²), the stalk of f_*O_X at a
  geometric point is a field, killed by ε, while a nonzero free module over the strict
  henselisation is not. So no basis along f exists, for any D.
- *A basis.* For the absolute p-Frobenius of 𝔸² over a perfect field of characteristic p, the
  monomials x^a y^b with a, b < p form a basis along it indexed by [p]², of rank p² as for a tilt
  of scale p.
- *The identity.* For f = id, D = {∗} and b = 1, the push law returns F = E.

Locator: OAI26lib, BoundedGerbeExponent/PushLaw.lean (IsBase, PushLaw), PushLawProof.lean,
Gerbes/Push.lean and Gerbes/SheafPush.lean.
*Needs:* RankGapsOnThickCrosses §§2.1, 2.2, 2.3 and 2.5; SchemeAndStackFoundations Layer 2 (its
section on étale direct images along integral morphisms); SchemeAndStackFoundations Layer 0 (its
section on frames of finite locally free direct images); Tau Ceti
`AlgebraicGeometry.Scheme.Modules.isIso_pushforwardBaseChange_app_of_isAffineHom`; Mathlib
`Module.free_of_flat_of_isLocalRing`.

### 15.2 Frames, letters and compressed carriers

Define, for a panel of degree d over k, h ≥ 1, l ∈ ℕ and a finite set M:

- the *letter positions* Λ_(d,h,l) = [d] × [h] × [l]. *Letters* are maps T from Λ_(d,h,l) to
  matrices on M over k. Tr_i(T) = Σ_(a<h, b<l) x^a y^b·T(i, a, b), a matrix over C⁰(D_h), with the
  coordinates x and y (Conventions);
- for E of index M on D_h, a *frame of E at the Y marks* (resp. the W marks) is a matrix V on M over
  C⁰(D_h) whose columns are sections of E(h + 6) and which is invertible at every geometric point
  centred at a mark (Y, i) (resp. (W, i)), i < d;
- E is *framed by T* if there are frames H at the W marks and V at the Y marks such that
  T(i, a, b) = 0 for a + b < h, and y^l divides every entry of H − V·Tr_i(T) at every geometric
  point centred at the mark (Y, i).

For k of characteristic p > 0 with [k : k^p] finite, and a panel with π smooth, define further:

- for e ∈ ℕ, the *Frobenius rank* ρ_e = p^(2e)·[k : k^p]^e, and F_e : D_(hp^e) → D_h, the absolute
  p^e-Frobenius. F_e is finite and flat of rank ρ_e at every point (route below), so pushes along
  it are defined (Conventions). For k perfect, ρ_e = p^(2e);
- for a repertoire C on Λ_(d,h,l) (RankTestsAndBlockApproximation §1.1), N ≥ 1, a ring automorphism
  σ of k, e ∈ ℕ and a calm twisted bundle G of index [r] on X (RankGapsOnThickCrosses §2.8): G is
  *hit by (h, N, C, σ, e)* if, for every finite M with #M = r·ρ_e and every push E of index M of
  G|_(D_(hp^e)) along F_e, some letters T frame E and the tuple λ ↦ σ(T(λ)) is approximable over C
  with error 1/N (RankTestsAndBlockApproximation §1.3). For every such M a push of index M exists:
  G|_(D_(hp^e)) is neutral, as G is calm, 15.1(ii) gives a push of index D × [r] with #D = ρ_e,
  and a bijection D × [r] → M re-indexes it. So a hit is never a condition on an empty set;
- a family (G_i) of calm twisted bundles of index [r] is *compressed of degree c* if, for all
  h ≥ 1, l ≥ d(h + 6) and N ≥ 1, there are infinitely many e for each of which one σ and one
  repertoire C of size ≤ (h + l + N)^c make every G_i hit by (h, N, C, σ, e);
- for a level L = (N, g, c_L) (RankGapsOnThickCrosses §2.8), c ∈ ℕ and r ≥ 1, an *admissible
  family* for (L, c, r) is a family (G_i)_(0≤i<N) of twisted bundles of index [r] on X with G_i of
  charge g^i, compressed of degree c. Each G_i has a weight for L, so it is calm
  (RankGapsOnThickCrosses §2.8(i)).

When [k : k^p] is infinite, the absolute Frobenius of X is not finite: at a k-rational point the
fibre of its direct image of O_X has infinite dimension over k acting through p-th powers
(SchemeAndStackFoundations Layer 0, its section on Frobenius on line bundles, thickenings and
fibres, (c)). No push along it is defined, and hits and compression are not defined over such k.

Route (the Frobenius rank). X is smooth over k of pure relative dimension 2, as π is smooth and X
is integral of dimension 2. Its absolute p-Frobenius is the relative Frobenius X → X^((p)), finite
and flat of rank p² (SchemeAndStackFoundations §0.29), followed by the projection X^((p)) → X. That
projection is the base change along π of Spec k → Spec k given by the p-th power map of k, which
is finite and flat of rank [k : k^p]. So the absolute p-Frobenius of X is finite and flat of rank
p²·[k : k^p], and its e-th iterate of rank ρ_e. F_e is the base change of that iterate along
D_h → X (SchemeAndStackFoundations Layer 0, its section on Frobenius on line bundles, thickenings
and fibres, (b)), so it has the same rank.

Caution. OAI26lib defines hits for every G, with #M = r·p^(2e), and reads the push of a
restriction that is not neutral as an unspecified module. Its hits and compression agree with
these for calm G over a perfect field, which contains the case used here (15.3 and 15.9 take k
algebraically closed). A roadmap that takes compressed families from OAI26lib checks calmness
first.

**Checks.**

- *Counting letters.* Λ_(d,h,l) has dhl positions. For h ≤ l the vanishing condition kills
  h(h + 1)/2 positions (a, b) for each i: for each a < h, the b < h − a.
- *The size of M.* For k perfect, ρ_e = p^(2e), so a push of a bundle of index [r] has an index of
  size r·p^(2e). For k = K(s), with K perfect of characteristic 2 and s transcendental over K,
  [k : k²] = 2 and ρ_1 = 8. At a k-rational point of 𝔸²_k with coordinates u and v, the fibre of
  the direct image of O under the absolute Frobenius has the basis s^a u^b v^c with a, b, c ∈ {0, 1}
  (by the fibre formula (c) of the section of SchemeAndStackFoundations Layer 0 cited above): the
  coefficient digit s beside the two geometric digits. So at e = 1 a hit examines pushes of index
  of size 8r. With the size 4r = r·p^(2e) in its place, no push would have an index of that size,
  every hit would hold vacuously, and every calm family would be compressed of degree 0, with the
  empty repertoire.
- *Calmness makes pushes exist.* A push of G|_(D_(hp^e)) is defined only if that restriction is
  neutral, which calmness gives.

Locator: OAI26lib, JetCompression/Frame.lean (Letters, transition, Frame, Transition, Framed),
JetCompression/Spec.lean (HitsCarrier, Compressed) and HermitianEndpoint/Frob.lean (frobD), which
take #M = r·p^(2e); the Frobenius rank for [k : k^p] finite is derived in the route.
*Needs:* 15.1; RankGapsOnThickCrosses §§1.2, 2.3 and 2.8; RankTestsAndBlockApproximation §§1.1
and 1.3; SchemeAndStackFoundations §0.29 and SchemeAndStackFoundations Layer 0 (its section on
Frobenius on line bundles, thickenings and fibres).

### 15.3 Bounded exponent

Define: a board over a field k of prime characteristic p with [k : k^p] finite has *bounded
exponent* if, for every c ∈ ℕ, there is κ ∈ ℕ such that, for every level L, every r ≥ 1 and every
admissible family for (L, c, r) (15.2), L is not bad at some x ∈ ℤ with x ≠ 0 and |x| ≤ κ. Prove:

- (i) let k be algebraically closed of prime characteristic, and let the recipe exclusion
  (RankTestsAndBlockApproximation §6.2) hold over k. Then every board over k has bounded exponent,
  with κ = 2^n for an n given by RankTestsAndBlockApproximation §8.7(b);
- (ii) every board over every algebraically closed field of prime characteristic has bounded
  exponent.

Route ((EB) used, through 14.3).

- (i) Fix c. 14.3 gives A, T, b, w, a test and δ. Take n₀ beyond its threshold and beyond
  max(6, d, qA, w, 2d). RankTestsAndBlockApproximation §8.7(b), for C = ℬ_(qA,w)(Mark_d), this
  test, δ, K₀ = 82 + 52c and n₀, gives n ≥ n₀ at which no working detector exists, for any sign
  and vault; in particular Ω of 15.8 holds for this test, δ, K₀ and n. Take R, U and w_c of 14.3
  at n. 15.10 gives the size conditions, and 15.9 concludes with κ = 2^n, which depends on the
  board and c only.
- (ii) By PlanarPricesInPositiveCharacteristic §6.4(c), some price system on ℝ² over k has
  Euclidean wires, so Euc(k) holds (RankTestsAndBlockApproximation §4.1). k is infinite, so the
  recipe exclusion holds over k (RankTestsAndBlockApproximation §6.2(a)), and (i) applies.

Route detail: in full, given 14.3, 15.9 and 15.10.

**Checks.**

- *The hypothesis g|_(D_m) = 1 is not needed.* OAI26lib's definition assumes it for every m. A
  level has it by RankGapsOnThickCrosses §2.8(i), so the definition here drops it and says the
  same.
- *Uniformity.* κ does not depend on L, r or the family. With N = 1 the only level is (1, 1, 1),
  which is bad nowhere, and the statement holds with any κ ≥ 1.
- *The order of quantifiers in (i).* The detector exclusion is applied once, to the single test of
  14.3, which is why that test must come before n.

Locator: OAI26lib, BoundedGerbeExponent/Exponent.lean (Synthesis.BoundedExponent) and
UniformBound.lean (boundedExponent).
*Needs:* 14.3, 15.2, 15.8, 15.9, 15.10; RankGapsOnThickCrosses §2.8;
RankTestsAndBlockApproximation §§4.1, 6.2 and 8.7; PlanarPricesInPositiveCharacteristic §6.4.

### 15.4 The digit basis

Let U be a tilt of scale R over k on a board over an algebraically closed k, with constant c_U, and
n ≥ 1. Prove: there is a basis b along U_n : D_(Rn) → D_n indexed by [R]² with
e_(Rn)(Σ_p b_p·U_n^*(v_p)) = τ_R((s_(c_U)(e_n(v_p)))_p) for all v ∈ C⁰(D_n)^([R]²).

Route.

- U_n is finite and flat of rank R² by base change in the cartesian square of
  RankGapsOnThickCrosses §1.3, so 15.1(i) gives a basis b′ along U_n indexed by [R]².
- Let u ∈ C⁰(D_(Rn)) have component a_b at the geometric points centred at each mark of side b, so
  that e_(Rn)(x^(p₁)u^(p₂)) = x^(p₁)t^(p₂) (8.3(ii), 8.4(vii)). Write x^(p₁)u^(p₂) = Σ_j
  b′_j·U_n^*(C_(jp)).
- Let Z_(p′j) be the components of e_(Rn)(b′_j) = τ_R((Z_(p′j))_(p′)) (8.2(i)). They are vertical
  by 8.2(ii). Expanding with 8.3(iv) and 8.2(i) gives x^(p₁)t^(p₂) = τ_R(Z·s_(c_U)(e_n(C))_(·p)),
  so Z·s_(c_U)(e_n(C)) = 1. Applying s_(c_U)^(−1), which keeps vertical order, and 8.4(vii), C is
  invertible at every p̄_s.
- Let A be an invertible matrix over C⁰(D_n) with the components of C at the p̄_s (8.4(vii)), and
  b_p = Σ_j b′_j·U_n^*(A_(jp)). Then b is a basis along U_n, and e_(Rn)(b_p) = x^(p₁)t^(p₂), as
  expansions only see the components at the p̄_s. The identity follows from 8.3(iv).

Route detail: in full.

**Checks.**

- *R = 1.* For U = id, the basis b = 1 serves, and the identity is e_n(v) = e_n(v).
- *The constant.* For a Frobenius tilt c_U = 1, and the identity reads e(Σ_p b_p·U^*v_p) =
  τ_R((e(v_p))_p), the form in OAI26lib.

Locator: OAI26lib, BoundedGerbeExponent/DigitBasis.lean.
*Needs:* 8.2, 8.3, 8.4, 15.1; RankGapsOnThickCrosses §1.3.

### 15.5 Transfer

In the setting of 15.4, use the digits of type (R, c_U) (9.4). For E neutral of index I on D_(Rn)
and F of index [R]² × I on D_n, F is *stitched* to E if, for all b, w and x ∈ ℬ_(Rn,Rw)^I,
𝔰(x) ∈ H_(μ_b)(F) at width w if and only if x ∈ 𝔥_(Rb)(E) at width Rw. A *transfer* of E along U
is a push F of E along U_n such that F(T) is stitched to E(RT) for every T ∈ ℕ. Prove:

- (i) every neutral E on D_(Rn) has a transfer along U;
- (ii) if a transfer F is W-detected at (μ_b, w), then every x ∈ 𝔥_(Rb)(E) with ℓ_W·x = 0 is 0.

Route.

- (i) Take b of 15.4 and F of 15.1(ii). U^*L_(H^a) differs from L_(H^(Ra)) by the coboundary of a
  unit equal to 1 at the geometric points centred in U_z, which changes no expansion. So the
  sections of F(T + 2m) are the v for which (Σ_p b_p·U_n^*(v(p, i)))_i is a section of
  E(R(T + 2m)), and the expansions satisfy 𝔭(e_n ∘ v) = e_(Rn) of that vector (15.4).
- Inf_U(α_Yα_W) = (α_Yα_W)^R by 8.3(iv). Using servers that are multiples of R (8.4(i)) and
  injectivity of 𝔭, z ∈ M(F(T)) if and only if 𝔭(z) ∈ M(E(RT)). Then 9.4(b) and (c) carry
  M(F(T)) ∩ inside(μ_b) to M(E(RT)) ∩ inside(Rb) and tips to tips, which is stitching.
- (ii) 𝔰(ℓ_W·x) = ℓ_W·𝔰(x) by 9.4(e), and 𝔰(x) ∈ H_(μ_b)(F). W-detection gives 𝔰(x) = 0, and 𝔰
  is bijective.

Route detail: in full.

**Checks.**

- *Margins.* For R = 2 and I nonempty, the stitched margin μ_b is b + 1 on the digit (1, 1) and b
  elsewhere. So the slot of F has a margin in [b, b + 1], and on [2]² × I it matches the digit
  margin μ_b on [2]² × {∗} (9.4(d)): at b = 0 both take the value 1 on a quarter of their entries.
  It does not match the constant margin b on [2]² × {∗}, which at b = 0 takes the value 1 nowhere.
  For I empty the margin on [2]² × I has no entries and matches every margin, with α = ∅. The
  constant margin Rb is the margin on the side of E in stitching.

Locator: OAI26lib, BoundedGerbeExponent/Transfer.lean.
*Needs:* 8.3, 8.4, 9.1, 9.4, 9.5, 15.1, 15.4.

### 15.6 The vault

In the setting of 15.4 with D_m in place of D_n, and n ≥ 1, w_c, b, w, T ∈ ℕ, let V be a transfer
of the trivial bundle twisted by H^(w_c + n³) along U, of index [R]² × {∗} on D_m. The *vault of V*
is the vault of RankTestsAndBlockApproximation §8.2 over C = ℬ_(m,w)(Mark_d) with:

- the algebra ℬ_(Rm,Rw)(Mark_d), I = [R]² × {∗}, act = β_R ∘ s_(c_U) and chart = 𝔰;
- vac = σ_(T,μ_b,w)(V), N = 𝔖⁻_(w_c) and N⁺ = 𝔖⁻_(w_c+RT) (9.5, at thickness Rm, margin Rb and
  width Rw), and e = ℓ_W.

The *size condition* 𝔉(d, m, n, R, K) is: n ≥ 1, R² ≤ n^K and Rm(6n² + n³)·2d·n^20 ≤ R². Prove: if
V and V(T) are W-detected at (μ_b, w) and 𝔉 holds, the vault of V is good at n.

Route.

- chart(act(c)·x) = c·chart(x) by 9.4(a). ℓ_W² = ℓ_W.
- ℓ_W is injective on N ⊆ 𝔖⁺_(w_c) = 𝔥_(Rb)(H^(w_c+n³)), by 15.5(ii) for V, and on N⁺ by 15.5(ii)
  for V(T), which is stitched to H^(w_c+RT+n³).
- vac.H = 𝔰(𝔖⁺_(w_c)) by stitching, so dim vac.H ≤ dim N + Rm(6n² + n³)·2d by 9.5(c), and this is
  ≤ dim N + #I/n^20 by 𝔉, as #I = R². The same holds for vac.H⁺ and N⁺.

Route detail: in full.

**Checks.**

- *The size condition is satisfiable.* For R ∈ [n^40, n^41], m ≤ n and 2d ≤ n with n ≥ 6, the left
  side is at most R·n·n^4·n·n^20 = R·n^26 ≤ R² (15.10).

Locator: OAI26lib, BoundedGerbeExponent/Vault.lean.
*Needs:* 9.1, 9.4, 9.5, 15.4, 15.5; RankTestsAndBlockApproximation §8.2.

### 15.7 Read-out

On a panel of degree d over a separably closed k, with h ≥ 1, l, w ∈ ℕ and a finite set M, let
ω(i, a, b′) ∈ 𝒥_h(Mark_d) be the jet equal to x^a t^(b′−h) at the mark (Y, i) and to 0 at the other
marks. For letters T on Λ_(d,h,l), put Θ_w(T) = ℓ_W·1 + Σ_λ π_w(ω(λ))·T(λ), a matrix on M over
ℬ_(h,w)(Mark_d). It is defined for all letters, since π_w is defined on all jets (8.1). When T
vanishes at the positions with a + b′ < h, the untruncated sum ℓ_W·1 + Σ_λ ω(λ)·T(λ) has
horizontal order ≥ 0. Θ_w reads the letters affinely (RankTestsAndBlockApproximation §8.2), and
ℓ_W·Θ_w(T) = ℓ_W·1. Prove: if T frames a neutral E of index M on D_h and w + h ≤ l, then some F
isomorphic to E has every column of Θ_w(T) in 𝔥_0(F(6)).

Route.

- Take frames H at the W marks and V at the Y marks. By 8.4(vii) there is an invertible A over
  C⁰(D_h) with A·V = 1 at the geometric points centred at the Y marks and A·H = y^h·1 at those
  centred at the W marks, where y is a unit. Let F = d₁(A)·E·d₀(A)^(−1), isomorphic to E through A
  (RankGapsOnThickCrosses §2.3).
- The columns of A·H are sections of F(h + 6). At the mark (Y, i), A·H = Tr_i(T) + A·(H −
  V·Tr_i(T)), whose expansion is Σ_(a,b′) x^a t^(b′)·T(i, a, b′) plus terms of vertical order ≥ l.
  This equals α_Y^h times the corresponding entry of ℓ_W·1 + Σ_λ ω(λ)·T(λ), up to vertical order ≥
  l. At the W marks both sides are α_Y^h·1.
- By 8.4(v), e(A·H)/α_Y^h has columns in M(F(6)). It differs from ℓ_W·1 + Σ_λ ω(λ)·T(λ), which has
  horizontal order ≥ 0, by terms of vertical order ≥ l − h ≥ w. So it lies in inside(0) and
  truncates to Θ_w(T).

Route detail: in full.

**Checks.**

- *Low letters.* ω(i, a, b′) has horizontal order a + b′ − h. For h = w = 1 and a = b′ = 0 it is
  t^(−1) at (Y, i), of horizontal order −1, and π_1(t^(−1)) = 0: Θ_w is defined there, and that
  letter does not change it. The vanishing clause of framing is what gives the untruncated sum
  horizontal order ≥ 0, so that the route can identify its truncation with the tip of the
  meromorphic vector e(A·H)/α_Y^h. The theorem keeps that clause.
- *Affine reading.* Θ_w(T) = u·1 + Σ_λ v(λ)·T(λ) with u = ℓ_W and v(λ) = π_w(ω(λ)), as
  RankTestsAndBlockApproximation §8.2 requires.

Locator: OAI26lib, BoundedGerbeExponent/Letters.lean.
*Needs:* 8.1, 8.3, 8.4, 9.5, 15.2; RankGapsOnThickCrosses §2.3;
RankTestsAndBlockApproximation §8.2.

### 15.8 Contradiction

On a board over an algebraically closed k of characteristic p, let n, A ≥ 1, T, b, w, a detector
test D over ℬ_(qA,w)(Mark_d), δ, a tilt U over k of scale R and w_c satisfy the round gap (14.2).
Suppose:

- 𝔉(d, qA, n, R, K) (15.6);
- Ω(D, δ, K, n): for every R′ ≥ 1, no working detector at (δ, K, n, sign) for D exists
  (RankTestsAndBlockApproximation §8.2), with sign the fixed sign of the Conventions, for any
  vault over ℬ_(qA,w)(Mark_d) with algebra ℬ_(R′qA,R′w)(Mark_d) and index I = [R′]² × {∗}, finite
  nonempty M, finite Λ, G and letters;
- L is a level, M is nonempty and finite, and E_z (z ∈ ℤ) are neutral of index M on D_(RqA), with
  the row gap on a set J of n² elements;
- G(z) are matrices on M over ℬ_(RqA,Rw)(Mark_d) with columns in 𝔥_0(E_z(6)) and
  ℓ_W·G(z) = ℓ_W·1, reading affinely letters 𝔏 : ℤ × Λ → matrices on M over k that are light at
  (K, n) (RankTestsAndBlockApproximation §1.7).

Prove: L is not bad at some x ≠ 0 with |x| ≤ 2^n.

Route. Suppose L is bad at every x ≠ 0 with |x| < 2^n. Take a transfer V of the trivial bundle
of index a point twisted by H^(w_c+n³) (15.5), and its vault (15.6), with algebra
ℬ_(RqA,Rw)(Mark_d) and index [R]² × {∗}. With G, the letters 𝔏 and the fixed sign this gives a
working detector, against Ω at R′ = R:

- #I = R² ≤ n^K by 𝔉. The vault is good at n by 15.6, with W-detection from the round gap, as V is
  a vacuum push and μ_b lies in [b, b + 1] (9.4(d)).
- e·G(z) + (1 − e)·1 = ℓ_W·1 + ℓ_Y·1 = 1.
- *Correction.* For Σ_j f(j) = 0, the row gap (zero) gives C correcting row(E, f) at n³. Then
  S = π_(Rw)(e(C)) is invertible and vertical by 9.5(e), so it keeps the vertical side, and S·word
  maps N into 𝔖⁺_(w_c) and N⁺ into 𝔖⁺_(w_c+RT), whose images under 𝔰 are vac.H and vac.H⁺ (15.6).
- *Gap.* For 0 < |x| < 2^n and rows f_i of sums sign(i)·x, take transfers C_i of row(E, f_i)(w_c)
  along U (15.5), ι = [R]² × M^J, the chart 𝔰 coordinatewise and the slots σ_(T,μ_b,w)(C_i).
  Vertical vectors go to the vertical side by 9.4(c). Columns of words times N go to the horizontal
  side, and times N⁺ to the side of the twist, by 9.5(d) at t = w_c and t = w_c + RT and by
  stitching. The row gap (gap), with μ_b on [R]² × {∗} matched by μ_b on ι (9.4(d)), gives
  score + δ ≤ score(vac, …, vac).

Route detail: in full.

**Checks.**

- *Why 2^n.* A working detector asks the gap at every d with 0 < |d| < 2^n
  (RankTestsAndBlockApproximation §8.2). So badness at all those weights is exactly what makes the
  vault work.
- *ℓ_W·G(z) = ℓ_W·1 is used.* It makes e·G(z) + (1 − e) the identity, hence invertible, for every
  z.
- *The domain of Ω.* Ω fixes the sign and the shape of the vault. At q = 2 it concerns only the
  sign (1, −1, −1) and index sets of R′² elements (1, 4, 9, …): a vault on 3 elements, or the sign
  (0, 0, 0), lies outside it. So Ω asks less than the exclusion of RankTestsAndBlockApproximation
  §8.7(b), which covers every sign and every vault and gives Ω in 15.3. The vault of the route has
  R′ = R ≥ 1, as a tilt has positive scale, and #I = R², so Ω applies to it.

Locator: OAI26lib, BoundedGerbeExponent/Block.lean (Closed, blockade).
*Needs:* 9.1, 9.4, 9.5, 14.2, 15.5, 15.6; RankTestsAndBlockApproximation §§1.7 and 8.2.

### 15.9 Pressing

On a board over an algebraically closed k of characteristic p, let n, A ≥ 1, T, b, w, a detector
test D over ℬ_(qA,w)(Mark_d), δ, a tilt U over k of scale R, w_c ∈ ℕ and K, c ∈ ℕ satisfy the round
gap (14.2), and let Ω(D, δ, K, n) of 15.8 hold. The *size condition* 𝔉⁺(d, m, n, w, R, K, c) is
𝔉(d, m, n, R, K) together with d(Rm + 6) ≤ n^50, Rw + Rm ≤ n^50 and (Rm + n^50 + n^30)^c ≤ n^K.
Prove: if 𝔉⁺(d, qA, n, w, R, K, c) holds, then for every level L, every r ≥ 1 and every admissible
family for (L, c, r), L is not bad at some x ≠ 0 with |x| ≤ 2^n.

Route.

- Extend the family by G_z = G_(z mod N) for z ∈ ℤ. It has finitely many values, G_z has charge
  g^z since g^N = 1, and every G_z is calm (RankGapsOnThickCrosses §2.8(i)).
- The rows clause of the round gap holds for all large e. Compression at (h, l, N′) =
  (RqA, n^50, n^30), allowed as d(RqA + 6) ≤ n^50, holds for infinitely many e. Take e in both.
- For each z take a push E_z of G_z|_(D_(RqAp^e)) along the absolute p^e-Frobenius (15.1(ii)), of
  index M with #M = r·ρ_e = r·p^(2e) (15.2; k is perfect). The hit gives letters T_z framing E_z,
  approximable after σ over one repertoire of size ≤ (RqA + n^50 + n^30)^c ≤ n^K with error
  n^(−30). So the letters are light at (K, n).
- 15.7 at width Rw, with Rw + RqA ≤ n^50, replaces E_z by an isomorphic F_z with the columns of
  Θ_(Rw)(T_z) in 𝔥_0(F_z(6)). Isomorphic bundles are pushes alike, so the rows clause gives the
  row gap for F. 15.8 with G(z) = Θ_(Rw)(T_z) concludes.

Route detail: in full.

**Checks.**

- *One e for two conditions.* The rows clause holds for all large e and compression for infinitely
  many e. Their intersection is nonempty, which is all the route needs.

Locator: OAI26lib, BoundedGerbeExponent/Press.lean.
*Needs:* 14.2, 15.1, 15.2, 15.6, 15.7, 15.8; RankGapsOnThickCrosses §2.8;
RankTestsAndBlockApproximation §1.7.

### 15.10 Choice of scale

Prove: for fixed d, m, w, c ∈ ℕ and every n ≥ max(6, d, m, w, 2d), every R with
n^40 ≤ R ≤ n^41 satisfies 𝔉⁺(d, m, n, w, R, K, c) with K = 82 + 52c.

Route. R² ≤ n^82 ≤ n^K. 6n² + n³ ≤ n^4, m ≤ n and 2d ≤ n, so Rm(6n² + n³)·2d·n^20 ≤ R·n^26 ≤ R².
Rm ≤ n^42, so d(Rm + 6) ≤ n^44 ≤ n^50 and Rw + Rm ≤ 2n^42 ≤ n^50. Rm + n^50 + n^30 ≤ 3n^50 ≤ n^52,
so its c-th power is ≤ n^(52c) ≤ n^K.

Route detail: in full.

**Checks.**

- *n = 6, c = 0.* K = 82, R ∈ [6^40, 6^41] and R² ≤ 6^82. With m = d = 3 and w = 6:
  6n² + n³ = 432 ≤ 1296 = n^4.

Locator: OAI26lib, BoundedGerbeExponent/UniformBound.lean (room, boundedExponent).
*Needs:* 15.6, 15.9.

### Examples

- On ℙ² over 𝔽̄_p with the conic flag of RankGapsOnThickCrosses Layer 1, Examples, U is an iterate
  of the Frobenius tilt, c_U = 1, and the digit basis of 15.4 can be taken to be the monomials
  x^(p₁)u^(p₂), p ∈ [R]², for u ∈ C⁰(D_(Rn)) with component a_b at the geometric points centred at
  each mark of side b and, at every geometric point, a component that is a coordinate along D there:
  lifted to ℙ², its differential and dx form a basis of the differentials of ℙ² at that point. For
  a u whose component at some other geometric point is 0, the monomials with p₂ ≥ 1 vanish there
  and form no basis.

### Dependencies

15.1 uses RankGapsOnThickCrosses §§2.1–2.3 and 2.5, SchemeAndStackFoundations Layer 2 (its section
on étale direct images along integral morphisms) and SchemeAndStackFoundations §0.33. 15.2 uses
15.1, RankGapsOnThickCrosses §§1.2, 2.3 and 2.8, RankTestsAndBlockApproximation §§1.1 and 1.3,
SchemeAndStackFoundations §0.29 and SchemeAndStackFoundations Layer 0 (its section on Frobenius on
line bundles, thickenings and fibres). 15.3 uses 14.3, 15.2, 15.8, 15.9, 15.10,
RankGapsOnThickCrosses §2.8, RankTestsAndBlockApproximation §§4.1, 6.2 and 8.7, and
PlanarPricesInPositiveCharacteristic §6.4. 15.4 uses 8.2–8.4, 15.1 and RankGapsOnThickCrosses §1.3.
15.5 uses 8.3, 8.4, 9.1, 9.4, 9.5, 15.1 and 15.4. 15.6 uses 9.1, 9.4, 9.5, 15.4, 15.5 and
RankTestsAndBlockApproximation §8.2. 15.7 uses 8.1, 8.3, 8.4, 9.5, 15.2,
RankGapsOnThickCrosses §2.3 and RankTestsAndBlockApproximation §8.2. 15.8 uses 9.1, 9.4, 9.5,
14.2, 15.5, 15.6 and RankTestsAndBlockApproximation §§1.7 and 8.2. 15.9 uses 14.2, 15.1, 15.2,
15.6, 15.7, 15.8, RankGapsOnThickCrosses §2.8 and RankTestsAndBlockApproximation §1.7. 15.10 uses
15.6 and 15.9.

## Downstream consumers

- The proposed TwistedBundlesAndHermitianPencilsPartIV would use 15.2: frames, letters, hits,
  compressed families and admissible families, with the caution on calmness. It would produce the
  compressed families that 15.3 takes as input.
- The proposed TwistedBundlesAndHermitianPencilsPartV would use 8.3 (the expansion law), 14.3 (the
  score gap), 15.1 (the push law) and 15.3 (bounded exponent). It would need bounded exponent for
  every board over every algebraically closed field of prime characteristic, which is 15.3(ii).
- The proposed DivisorClassesOnSurfacesOverFiniteFields may name 8.3, 14.3, 15.1 and 15.3 in its
  account of the library's route. It is not a supplier of this roadmap, and this roadmap does not
  use its statements.
- Any later roadmap that needs the principal law (8.5) or the detection law (12.4) can cite them.
  The detection law is linear algebra over any field and does not mention boards.

## Scope and ownership

This roadmap owns:

- the general input 0.1 at the generality stated there. It belongs in
  AlgebraicModuliForArithmeticGeometry Layer 1, after its section on regularity for an ample line
  bundle, with uniform constants, and is written in that roadmap's generality, so it can move there
  unchanged;
- jets, bands, inflations, tiles, the expansion law, meromorphic jets and the principal law on
  panels (Layer 8);
- margins, tips, slots of twisted bundles, W-detection, band graphs and graph defects, splittings
  and scalar bounds, adequacy and the slot and graph-defect identities, digits, scalar spaces and
  rows (Layer 9);
- stages, pair and graph spans, Recovery, vacuum structures, charged families, defects and
  domination (Layer 10), the constraint system and its test (Layer 11), and adapted bases, the
  charged and vacuum bounds, domination and the detection law (Layer 12);
- symbols, the stage of a board and the recovery law (Layer 13), and the geometric gap law, rows,
  vacuum pushes, the row gap, the round gap and the score gap (Layer 14);
- bases along finite flat maps and the push law in coordinates, frames, letters, hits, compressed
  and admissible families, bounded exponent, the digit basis, transfers, the vault of a transfer,
  read-out, the contradiction, pressing and the choice of scale (Layer 15).

Stated elsewhere and used here, not restated:

- RankGapsOnThickCrosses: flags, panels, tilts and boards; the cochain model, twisted bundles,
  classes, direct images, bounds, levels, warps and batches; the uniform bounds, motions and
  compression; regular alphabets; the barrier; reservoirs, the supply, vacuum bases,
  evaluation-goodness and correction; charged data, graph bundles, the ahead condition and the
  comparisons. The sections used are listed under Exact supplier contracts.
- RankTestsAndBlockApproximation: tuples, repertoires, approximability and lightness (§§1.1, 1.3
  and 1.7); Euclidean price systems (§4.1); the recipe exclusion (§6.2); slots, detector tests and
  scores (§8.1); vaults, words and working detectors (§8.2); the detector exclusion (§8.7(b)).
- PlanarPricesInPositiveCharacteristic: a price system on ℝ² with Euclidean wires over every field
  (§6.4(c)). Its route rests on inputs that its §2.2, or ArithmeticTensorPricesPartII §8.1, states
  with locators. 15.3(i) does not depend on them, and 15.3(ii) does.
- SchemeAndStackFoundations: quasi-coherent cohomology (§2.6), used in 8.5 and 9.3; the
  two-lattice sequence (§2.26), used in 8.5; monomial bases over the images of the substitutions
  x_i ↦ x_i^R, and over the subring of R-th powers of the completed local ring at a rational point
  of a smooth scheme over a perfect field of characteristic p, R a power of p (§0.32), used in 8.2;
  frames of finite locally free direct images and the projection formula in frames (§0.33), used
  in 15.1; the rank of the relative Frobenius (§0.29), used in 15.2; Frobenius on line bundles,
  thickenings and fibres (its section of Layer 0 on them), used in 14.2 and 15.2; étale direct
  images along finite and integral morphisms (§2.11 and its section of Layer 2 on étale direct
  images along integral morphisms), the facts named (EB), used in 14.3 and 15.1; divisor sequences
  on thickenings of an effective Cartier divisor (its section of Layer 2 on divisor sequences and
  Euler characteristics along nilpotent ideals), used in 13.2.
- AlgebraicModuliForArithmeticGeometry: L-regularity and bounds for an ample line bundle, with the
  generation and tensor rules (its section of Layer 1 on regularity for an ample line bundle, with
  uniform constants), used in 0.1.
- EtaleCohomologyFoundations: étale topological invariance (§F.0.4), part of (EB), used in 14.3.

Not in this roadmap:

- *Repartitions.* AlgebraicCurves §4.2 describes the index of speciality of a divisor D on a
  smooth projective curve with function field F as dim A_F/(A_F(D) + F), by repartitions at all
  places. The two-lattice sequence (SchemeAndStackFoundations §2.26) and the principal law 8.5
  give descriptions of the same kind at finitely many points, for quasi-coherent modules on
  noetherian schemes and for twisted bundles on the non-reduced thickenings D_n. Neither is deduced
  from AlgebraicCurves §4.2, and the route does not use it.
- *The existence of compressed families.* Producing a level with an admissible family from
  deformation data is the subject of the proposed TwistedBundlesAndHermitianPencilsPartIV. Bounded
  exponent here takes admissible families as given.
- *Arithmetic consequences.* The passage from bounded exponent to statements about Brauer groups
  and divisor classes of surfaces over finite fields is not stated here. How OAI26lib makes that
  passage is recorded below, under *Relation to the library's assembly*.
- *The planar inputs.* The inputs on which PlanarPricesInPositiveCharacteristic §6.4(c) rests are
  stated with locators there and in ArithmeticTensorPricesPartII §8.1, and are not restated here.

*Comparison with the manuscript.* This roadmap proves no statement of OAI26TCD. The manuscript
asserts the following two results, recorded here in our words as its statements; neither is a
statement of this roadmap.

- *Its Theorem 5.1 (p. 25).* The setting is that of parts (i)–(iii) of its Theorem 3.11 (p. 21),
  except that P, the power of q shared by the symbols of a level, may be any such power. The
  geometry and the bounds alone determine A ∈ ℤ_(>0) and real C, δ > 0, so these are the same for
  every P. Suppose s tends to infinity and R ranges over powers of q with s = o(R). Once the frames
  are at least qAR thick and t is large, a test exists, shaped as in its display (2.1) (p. 9) and
  built from the letters of its display (3.2) (p. 19). Its workspace is of dimension
  O(R^(2(q+1))), in each summand the letters other than the identity occupy one row at most, and
  on the arrays of its display (5.1) (p. 25) its rank fraction is ≥ 1 − Cs/R when ξ = 0 (zero sum)
  and ≤ 1 − δ when ξ̄ ≠ 0 (charged).
- *Its Corollary 7.2 (p. 38).* Keep the geometry and the bounds of its Theorem 3.11(i)–(iii),
  bound (log dim M_t)/t from above, and let the P of its condition (ii) be any power of q shared
  by the symbols of each level. For some C_* > 0, conditions (i)–(iv) of its Theorem 3.11, taken
  with this P, are then incompatible along every sequence of thicknesses that grows at most
  polynomially and satisfies d ≥ C_*·t⁴. Condition (iv) may be weakened to lists and block
  dimensions growing subexponentially, as long as, symbol by symbol, all coefficient errors are zero
  on one subspace of relative codimension ≤ η_t, where η_t ≤ t^(−10) (its Definition 2.3(iii),
  p. 8).

Against these, 14.3 and 15.3 differ in the following ways:

- one ample curve carrying 2d marked points, read through the band at the marks, where the
  manuscript has a cross of two curves and its corner;
- first cohomology of a thick curve as jets modulo two lattices (8.5), where it uses sections on
  the two branches;
- uniformity from a finite pool per level pushed by a high Frobenius (RankGapsOnThickCrosses
  Layer 4), where it uses its source bundles and its Lemmas 4.3–4.4 (pp. 23–24);
- exact inequalities between scores of one detector test (12.4, 14.1, 14.3), where it bounds rank
  fractions up to error terms;
- badness of a level at the generic point, where it uses the order of a Brauer class;
- one detector test of a stage, whose rank plus the dimension of its answers is raw plus padding
  (11.2), with the square part of the rank test chosen inside the detectors of
  RankTestsAndBlockApproximation (its §§8.4–8.6, by one-dimensional simple quotients), where it
  cuts a square matrix out of the differential Ψ of a framed complex, keeping the block rows and
  columns indexed by first monomials (its Definition 7.1 and §7.3, p. 37);
- for rows of zero sum, correctability: a gauge into the horizontal space of the vacuum
  (RankGapsOnThickCrosses §6.4 and 14.2), with dim vac.H ≤ dim N + #I/n^20 (15.6), where it bounds
  the rank fraction below by 1 − Cs/R;
- for charged rows, a score gap δ = ρ^(q+1) (14.3), with ρ the density of the supply of
  reservoirs (RankGapsOnThickCrosses §6.2), which OAI26lib's proof takes to be q^(−2m)
  (UniformRankGap/Supply.lean, supply, and UniformRankGap/Gap.lean, master_gap), where it bounds
  the rank fraction above by 1 − δ, with δ obtained from the constant η of its Corollary 6.7
  (p. 35), which its proof takes to be c/2;
- the graph twists x^T, y^T and z^T, and α_Y^T in the stage (13.1, 14.1), where it restricts to
  its graphs through a basis of H⁰(O(GH)) (its Definitions 6.1 and 6.2, p. 30);
- comparison with the push of H^(w_c + n³) by Q^(s+m), with w_c = q^s·u and inputs of twists
  w_c − 6n² and w_c + RT − 6n² (14.3, 15.6), where it compares with its reference bundle
  F_(R,*)O((r + B)H), with r = R/R₀ for a fixed power R₀ of q (its Definition 5.2, p. 26);
- frames at the marks of sides Y and W twisted by H^(h+6), letters T(i, a, b) with a < h and
  b < l, zero below total degree h and known modulo y^l, read through the matrix
  ℓ_W·1 + Σ_λ T(λ)·ω(λ) (15.2, 15.7), where it has frames on the two branches with poles bounded
  by a divisor D₀ and the d² letters u_(a,i,j) with i, j < d of its display (3.2) (its Definition
  3.6, p. 19);
- the scales of 15.9 and 15.10: rows of n² letters, n^40 ≤ R ≤ n^41, depth n^50, error n^(−30) and
  K = 82 + 52c, where it has scales polynomial in its own parameters: d = t^14, R of the order of
  t^13 and s of the order of t² in the proof of its main theorem (p. 25), and d ≥ C_*·t⁴ with s of
  the order of t in Corollary 7.2;
- repertoires of size at most (h + l + N)^c, one automorphism σ and infinitely many exponents e,
  with no bound on the memory (15.2), where it approximates the letters by templates from one list
  per level, whose length and dimensions are small, with letters polynomial in number, a memory of
  dimension at most exp(O(t)) and errors of small relative codimension (its Definition 2.3, p. 8);
- one absolute p^e-Frobenius, both large and compressing (15.2, 15.10), where it allows any power
  P of q common to the symbols;
- a bound κ = 2^n uniform in the level (15.3), where Corollary 7.2 concludes from a growth
  hypothesis on the order of the Brauer class;
- every algebraically closed field of prime characteristic, where it works over an algebraic
  closure of a finite field.

Neither form is deduced from the other here. In each pair above the two parts play similar roles
in the two arguments, with other hypotheses and conclusions; no section of this roadmap names a
manuscript counterpart.

*Relation to the library's assembly.* OAI26lib states its exclusion for smooth projective
surfaces over an algebraic closure of a finite field as the class SurfaceTate.Exclusion
(SurfaceTate/Exclusion.lean). Its term SurfaceTate.Exclusion.functionBSD
(Assembly/TateSurface.lean) is the instance Synthesis.exclusion applied to seven inputs:
Panel.ExpansionLaw.functionBSD, Synthesis.PushLaw.functionBSD, Coding.Theorem.functionBSD,
Board.MasterGap.functionBSD, Fld.Generic.functionBSD, Carrier.Compression.functionBSD and
GeometricDeformation.functionBSD. The instance (BoundedGerbeExponent/UniformBound.lean) is
exclusion_of_boundedExponent (BoundedGerbeExponent/Arithmetic.lean), which takes the last three
inputs, applied to Synthesis.boundedExponent, which takes the first four. In the library's form,
this roadmap with RankGapsOnThickCrosses gives the expansion law (8.3), the push law (15.1) and
the score gap on a board (14.3), which its classes ExpansionLaw, PushLaw and MasterGap state; with
the detector exclusion of RankTestsAndBlockApproximation §8.7(b), which its class Coding.Theorem
states, it gives bounded exponent (15.3), which is the conclusion of Synthesis.boundedExponent.
The proposed DivisorClassesOnSurfacesOverFiniteFields records this route: its rank test, its
Brauer classes with twisted bundles and its rank test from the cross have as counterparts in
OAI26lib the classes Coding.Theorem, GeometricDeformation and MasterGap. For the last, 14.3 is
OAI26lib's form; that roadmap's statement as written is the manuscript's Theorem 5.1. The classes
Fld.Generic, Carrier.Compression and GeometricDeformation, the passage
exclusion_of_boundedExponent and the exclusion itself are not stated here.

*Provenance.* OAI26lib contains Lean forms of most definitions and statements of Layers 8–15. Each
section's Locator line names the file and the declarations. Its proofs are not relied on: every
section carries its own route, and the routes marked "outlined" name the steps that remain to be
written out. Three differences of form matter. OAI26lib's tilts carry one isomorphism of line
bundles, where RankGapsOnThickCrosses §1.3 has two, whose ratio is the constant of a tilt
(Conventions). OAI26lib states the laws of Layers 8, 9, 13 and 14.1 for algebraically closed
fields. Its definition of bounded exponent has the extra hypothesis g|_(D_m) = 1, which a level
satisfies (15.3).

## Exact supplier contracts

### From Mathlib

- `Mathlib/RingTheory/PowerSeries/Basic.lean`: `PowerSeries`;
  `Mathlib/RingTheory/LaurentSeries.lean`: `LaurentSeries`; used in 8.1.
- `Mathlib/LinearAlgebra/PiTensorProduct/Basic.lean`: `PiTensorProduct`;
  `Mathlib/LinearAlgebra/PiTensorProduct/Basis.lean`: `Basis.piTensorProduct` (the pure tensors of
  basis vectors form a basis); used in 11.1 and 11.2.
- `Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean`: `LinearMap.finrank_range_add_finrank_ker`
  and `Submodule.finrank_sup_add_finrank_inf_eq`; used in 11.2, and the second also in 12.1.
- `Mathlib/Combinatorics/Hall/Basic.lean`: `Finset.all_card_le_biUnion_card_iff_exists_injective`
  (Hall's marriage theorem); used in 12.3.
- `Mathlib/RingTheory/LocalRing/Module.lean`: `Module.free_of_flat_of_isLocalRing` (a finite flat
  module over a local ring is free); used in 15.1.
- `Mathlib/LinearAlgebra/Pi.lean`: `Submodule.pi`; `Mathlib/LinearAlgebra/Dimension/Finrank.lean`:
  `Module.finrank`; used in the Lean statement of Layer 10 (`Stage.fil`, `Stage.branchDim`,
  `pairDefect`, `Stage.graphDefect` and `DetectorTest.score`).

### From Tau Ceti

- `TauCeti/RingTheory/Henselian/Strict.lean`: `TauCeti.IsStrictlyHenselianLocalRing`; used in 8.3.
- `TauCeti/AlgebraicGeometry/Modules/Quasicoherent/Pushforward/BaseChange.lean`:
  `AlgebraicGeometry.Scheme.Modules.isIso_pushforwardBaseChange_app_of_isAffineHom` (the direct
  image of a quasi-coherent module along an affine morphism commutes with every base change); used
  in 15.1.

### From TauCetiRoadmap.RankGapsOnThickCrosses

- Conventions (i)–(iv); used throughout. Convention (iii) names the facts (EB), which are stated
  in SchemeAndStackFoundations and EtaleCohomologyFoundations (below).
- §1.1 (flags), §1.2 (panels and marks), §1.3 (tilts, boards and the restrictions T_n), §1.4
  (Frobenius tilts); used in the Conventions, Layer 8, Layer 13, 14.2 and Layer 15.
- §2.1 (cochain rings, indexed by the geometric points with algebraically closed fields), §2.2
  (twisted lines), §2.3 (twisted bundles, sections, morphisms), §2.5 (direct images of classes);
  used in the Conventions, Layer 8, 9.3, 14.2, 15.1, 15.2 and 15.7. §2.6
  (bounds); used in 9.3. §2.8 (levels, badness, (i) and (ii)); used in 14.2, 14.3, 15.2, 15.3 and
  15.9. §2.9 (warps, balanced functions and batches); used in 9.1, 14.1 and 14.3.
- §3.1(vi) (readiness), §3.3(ii)–(v) (compression and motions), §4.1 (the regularisation
  condition), §4.2 (regular alphabets), §5.2 (the barrier); used in 14.3.
- §6.1 (pools and reservoirs) and §6.2(iii) (the supply); used in 14.3. §6.3 (shadows, vacuum
  bases, evaluation-goodness, whose first clause is the rigidity of sections of H^(3mT) for m ≤ 4
  used in 13.2); used in 9.3, 13.2, 14.1 and 14.3. §6.4 (correction of rows); used in 9.5, 14.2
  and 14.3.
- §7.1 (charged data, graph bundles, the ahead condition); used in 9.3 and 14.1. §7.2(iv)–(vi) (the
  shift and the slot and graph comparisons); used in 14.3.

### From TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry

- The section of Layer 1 on regularity for an ample line bundle, with uniform constants: for (X, L)
  polarised, L-regularity at b and bounds; the generation rule (b), that M ⊗ L^t is globally
  generated for t ≥ b + C when M is coherent and L-regular at b; the tensor rule (c), that M ⊗ N is
  L-regular at a + b + C when M is finite locally free and L-regular at a and N is coherent and
  L-regular at b; C depending only on (X, L). Used in 0.1.

### From TauCetiRoadmap.EtaleCohomologyFoundations

- §F.0.4 (étale topological invariance: a universal homeomorphism induces isomorphisms on étale
  cohomology), part of (EB); used in 14.3.

### From TauCetiRoadmap.RankTestsAndBlockApproximation

- §1.1 (tuples and repertoires) and §1.3 (approximability); used in 15.2.
- §1.7 (lightness); used in 15.8 and 15.9.
- §4.1 (Euc) and §6.2(a) (the recipe exclusion from a Euclidean price system); used in 15.3.
- §8.1 (slots, detector tests, output, rank and score); used in Layers 9–12 and 14.
- §8.2 (vaults, goodness, correction, gaps, words, affine reading, working detectors); used in 9.5
  and 15.6–15.8.
- §8.7(b) (no working detectors at some n ≥ n₀); used in 15.3.

### From TauCetiRoadmap.PlanarPricesInPositiveCharacteristic

- §6.4(c): over every field some price system on ℝ² has Euclidean wires; used in 15.3(ii). Only the
  existence is used.

### From TauCetiRoadmap.SchemeAndStackFoundations

- §2.6 (quasi-coherent cohomology: vanishing on affines, finiteness and vanishing above the
  dimension for coherent modules on proper schemes); used in 8.5 and 9.3.
- §2.26 (the two-lattice sequence: H⁰ and H¹ of a quasi-coherent module on a noetherian scheme
  through its sections off finitely many closed points with affine complement and its completions
  there); used in 8.5.
- §0.32 (monomial bases over R-th powers: over a commutative ring A, power series in finitely many
  variables and Laurent series in one variable are free, on the monomials with all exponents < R,
  over the image of the substitution that fixes the coefficients and sends each variable to its
  R-th power; that substitution multiplies orders by R; and the two-variable truncations. Only
  clause (iv) identifies such an image with the subring of actual R-th powers: for the completed
  local ring at a k-rational point of a k-scheme smooth of relative dimension d, with k perfect of
  characteristic p and R a power of p, where the rank is R^d); used in 8.2, through clauses (ii)
  and (iii).
- §0.33 (frames of finite locally free direct images: the products b_d·e_i form a frame of f_*M,
  and the projection formula and base change are the identity on coordinates); used in 15.1.
- §0.29 (scheme Frobenius). Its Tau Ceti declarations
  `AlgebraicGeometry.Scheme.Hom.finrank_relativeFrobenius_of_smoothOfRelativeDimension` (the
  relative Frobenius of a smooth morphism of relative dimension n is finite, flat and of rank p^n)
  and `AlgebraicGeometry.Scheme.Hom.relativeFrobenius_fst` (the absolute Frobenius is the relative
  one followed by the projection from the twist); used in 15.2.
- §2.11 (`finite_pushforward_exact`: direct image along a finite morphism is exact on abelian
  étale sheaves with no higher direct images, and along an integral one commutes with base change)
  and the section of Layer 2 on étale direct images along integral morphisms (exactness, geometric
  lifts, the stalk of a direct image along a finite morphism at a geometric point with
  algebraically closed field as the product of the stalks at its lifts with the same field, the
  counit for integral universally injective morphisms): with EtaleCohomologyFoundations §F.0.4,
  the facts named (EB); the stalk clause is used in 15.1, and the whole in 14.3 and, through 14.3,
  in 15.3.
- The section of Layer 2 on divisor sequences and Euler characteristics along nilpotent ideals: for
  an effective Cartier divisor D and a vector bundle M on (a + b)D, the exact sequence
  0 → M|_(bD) ⊗ O(−aD) → M → M|_(aD) → 0; used in the glueing step of 13.2, with a = A (9.5 names
  it only in a comparison).
- The section of Layer 0 on Frobenius on line bundles, thickenings and fibres: (b) for a section x
  of a line bundle, the preimage of V(x^m) under the p^e-th power Frobenius F is V(x^(m p^e)), so
  the square is cartesian; (c) the fibre of F_*M at a point x is M_x/𝔪_x^[p^e]M_x, with κ(x)
  acting through p^e-th powers; used in 14.2 and 15.2.

## References

- [OAI26lib] OpenAI, the formal library accompanying the OpenAI Math Release preprints, repository
  openai/math, folder lean/OAI, module paths under AlgebraicGeometry/FunctionFieldBSD, at commit
  25d68c0; machine-written and unrefereed, cited by module and declaration name.
- [OAI26TCD] OpenAI, *The Tate conjecture for divisors in positive characteristic*, OpenAI Math
  Release preprint, December 19, 2026 edition, in the same repository; not peer reviewed. Printed
  numbers and pages.
