# Roadmap: pressure laws and tagged packets, part VIII

**Summary.** The programme this roadmap serves ends in three results that the source collection's formal assemblies reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions); the rank of such a curve equals the order of its L-function at s = 1 (RankAndOrderOfVanishing); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). They rest on the packet estimates of the family PressureLawsAndTaggedPackets, whose gate step PressureLawsAndTaggedPacketsPartV states and PressureLawsAndTaggedPacketsPartX is planned to prove through a calculus at the prime 2; this eighth part supplies the ternary step of that calculus, on which the correction step and the token lemma of PressureLawsAndTaggedPacketsPartIX are built.

The setting is a *stage* R over a field K: a commutative K-algebra with slices, admissible sums and high cuts along the lines of seven tripod axes, in which an element may have a *rate*; the selector of a knife cuts a product according to the share of the rate carried by its first factor. The *triform* of a triple at a point is the product of the three, cut to the point, minus the three selections at the knife (0.9, 0.01) that set one factor against the product of the other two. In a *live game*, whose moves cut integer signals at slopes for a cost, the roadmap decomposes the triform of a small signal into *tiles* (triples of signals with slope labels on two axes), cuts their output into *patches* that carry a share vector, and assembles the patches into *folios*.

Its headline theorems:
- *Signs.* If R is a stage over a field K, p a point of R and x a positive element with x² = 1, the triform of (x, x, x) at p is −2 times the slice of x at p.
- *Decomposition into tiles.* In a live game over a field, for every real ρ ≥ 32 and every integer signal v of size ρ, one buys at budget ρ + 1 at most e^(2·10¹¹ρ) tiles whose triforms add up to the triform of (v, v, v) at every watch, each reading its signals from v by cut words of length 6 at every watch of the scope, with slope labels on two axes of determinant at least e^(−512ρ) in absolute value.
- *Compatible shares are close.* Let ρ ≥ 32 and let s, t be real triples with entries of absolute value at most 3e^(10⁷ρ) and with Δ(s, t) = (s_0 − s_2)(t_1 − t_2) − (s_1 − s_2)(t_0 − t_2) at least e^(−512ρ) in absolute value, as the slope labels of a triangle are. Two interior triples (entries in [0, 0.95], sum 1) whose weighted means against s and against t lie within 4e^(−10⁹ρ) of the same two reals differ by at most e^(−ρ) in each coordinate; this is Cramer's rule for one 2 × 2 system.
- *The reference folio.* In a live game over any field K, for every real ρ ≥ 32, every sign v (a signal with values ±1) has at budget ρ + 1 a folio of patches whose tiles read v soundly at every watch of the scope and whose values, summed over the pages and multiplied by (−2)^(−1) (the inverse of −2 in K, read as 0 where 2 = 0), give the slice of v at every point.

Stages, watches and live games are those of PressureLawsAndTaggedPacketsPartV; the calculus on one stage, the selector of a knife, the moves that cut, scatter and bin integer signals, and cut words are those of PressureLawsAndTaggedPacketsPartVI; Mathlib gives Cramer's rule. PressureLawsAndTaggedPacketsPartIX builds its correction step and its token lemma on the triform, the patches and the folios.

Below, Layer 1 defines the triform with its algebra and identity on signs, and meshes of slope bins; Layer 2 prepares and separates signals on one axis and decomposes the triform of a small signal into tiles on two axes; Layer 3 bounds compatible share vectors and builds patches, folios and the reference folio of a sign.

## Conventions

- **Sources and status.**
  - OAI26RHE is the manuscript, cited by printed numbers. OAI26lib is its formal library at commit 25d68c0; its locators are paths under lean/OAI/NumberTheory/RankCircuits/Sharp/Gate (written Gate/) followed by declaration names, in plain type. They are the library's names, not Lean names of this roadmap. Both are machine-written and unrefereed.
  - Every section carries a status. *T1*: the route written is complete from Mathlib, the cited sections of other roadmaps and earlier sections, with every inequality the route uses written out. A section part without a theorem has status *definition*. Nothing is built from the library: it is consulted as text, and "proved in the collection's Lean development" means that the library has a declaration with a closed term for the statement.
- **Numbering.** The eight sections are numbered through the three layers with minor ids 1 to 8, and a section is also cited by its minor id alone (§1–§8), each clause keeping its letter:

  | Minor id | Section | Subject |
  | --- | --- | --- |
  | §§1–2 | 1.1, 1.2 | triforms; slope bins |
  | §§3–5 | 2.3, 2.4, 2.5 | resolutions and preparation; separation on one axis; triangles and tiles |
  | §§6–8 | 3.6, 3.7, 3.8 | simplices; patches; folios and the reference folio of a sign |

  A citation "§n" or "§n(x)" of this roadmap in another part of the family means the section with minor id n and its clause (x). The clauses 1.1(g) and 3.8(d) are general forms stated beside 1.1(e) and 3.8(c), each of which is a case of its general form, and 2.5(b) is stated for every γ > 0 together with its case at the gap of a resolution, the case (d) uses; "Notation" in such a citation means these Conventions.
- **The parts of the family cited here.** PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartVI number their sections by the same rule, every clause keeping its letter: the sections the family numbers §§3 and 4 of Part V are PressureLawsAndTaggedPacketsPartV §§2.3 (tripods, normals and stages) and 2.4 (watches and games), and the sections it numbers §§2, 3, 4, 5, 6, 7, 9 and 13 of Part VI are PressureLawsAndTaggedPacketsPartVI §§1.2, 1.3, 1.4, 1.5, 1.6, 2.7, 3.9 and 3.13. The sections of those parts are cited here by these ids.
- **Stages, points and watches.** K is a field and R a stage over K (PressureLawsAndTaggedPacketsPartV §2.3(d)): a commutative K-algebra A, an index set I of slices s_i, admissible sums Tot(f, x), and high cuts high(l, t). A *point* p = (i_p, r_p) has r_p > 0 and slice i_p at rate r_p; s_p is the slice s_(i_p). (Here e is reserved for watches, so the slice at p is written s_p and not e_p.) A *watch* w = (R, e) on a type Ω is a stage with a K-algebra map e from signals Ω → K to A whose values are positive and rooted (PressureLawsAndTaggedPacketsPartV §2.4(a)). For a watch: Take_w(l, a, x, y) is Matches(high(l, a), e x, e y), Box_w(l, a, b, x, y) is Matches(box(l, a, b), e x, e y), and Slope_w(l, a, x) is Slope(l, a, e x).
- **Games.** Get(g, Π) is Win(e^(−g), Π) for a predicate Π on scopes (sets of watches); "at every watch of the scope" means at every watch of every scope U for which the purchased predicate is asked. The rules of Win and Get (weakening, bind, both, batches of n ≤ e^(a−b) tasks, of which a pair is the case n = 2 ≤ e) are PressureLawsAndTaggedPacketsPartV §2.4(c). A signal is *integer of size c* when each value is the image of an integer z with abs(z) ≤ e^c.
- **Axes, rays and lines.** Every stage here carries a tripods datum (PressureLawsAndTaggedPacketsPartV §2.3(a)) on the seven axes 0, …, 6, with three rays each, numbered from 0, ray numbers read mod 3. The *spindle* is axis 6, the axis that carries the selectors (the case of seven axes with spindle 6 is the one PressureLawsAndTaggedPacketsPartVI §§1.5(f) and 2.7(e) state); a line is *off the spindle* when its axis is not 6. A line l = (i; r, r′) is an axis and two distinct rays; −l = (i; r′, r); turn(l, u) is l for u = false and −l for u = true; base(i) = (i; 0, 1); other(l) = (i; r + 1, r + 2), away(l, u) = turn(other(l), u), meet(l, u) = (i; r, first ray of away(l, u)); l *forks* m when they have the same axis and the same first ray, and lines are *compatible* when they are equal up to sign or their axes differ. There are 7·3·2 = 42 lines. Witness, for l = (0; 0, 1): other(l) = (0; 1, 2); meet(l, false) = (0; 0, 1) and meet(l, true) = (0; 0, 2), both forked by l; away(l, false) = (0; 1, 2) forks −meet(l, false) = (0; 1, 0), and away(l, true) = (0; 2, 1) forks −meet(l, true) = (0; 2, 0).
- **Triples.** A triple is X = (X_0, X_1, X_2), indices read mod 3; ΣX = X_0 + X_1 + X_2; shift_j X = (X_j, X_(j+1), X_(j+2)); for real triples v·s = v_0s_0 + v_1s_1 + v_2s_2. Sliced triples sl_i X are defined in 1.1(a). Witness: shift_1(a, b, c) = (b, c, a), shift_2(a, b, c) = (c, a, b).
- **The corner knife.** A knife is d = (t, η) with 0 < η < t and t + η < 1, with lo(r) = (t − η)r and hi(r) = (t + η)r (PressureLawsAndTaggedPacketsPartVI §2.7). The corner knife (1.1(a)) is (0.9, 0.01): lo(r) = 0.89r and hi(r) = 0.91r, so at a point p with r_p = 1 its selector returns s_p(xy), the product cut to the point, when the first factor x has a rate above 0.91, and 0 when that rate is below 0.89. Every section except 1.1(g) uses the corner knife.
- **Letters.** ρ is a resolution (2.3(a)) with gap γ = e^(−256ρ), radius Θ = e^(10⁷ρ) and accuracy ε = e^(−10⁹ρ); in 1.2 alone ε is a free tolerance. In Layer 3, λ and μ are reals, among them the labels of the out mesh. A mesh step is δ (1.2(b)); a patch's share is σ (3.7(a)); an out pair is β = (β_1, β_2) (3.6(a)); tiles are E_k; pages are π (3.8(a)); hues are h; tracks T; n ∈ ℕ is the truncation of the selector and q a size parameter (2.4(b)), except in 3.7, where q is a point.
- **Junk values.** (−2)^(−1) is the inverse of −2 in K, read as 0 where 2 = 0 in K (Mathlib's convention for the inverse of 0). The definitions of 3.8 and its clauses (a)–(b) ask nothing of the characteristic.
- **Words with other meanings.** Sound is three predicates here, of a row (2.4(a)), of a tile (2.5(a)) and of a folio (3.8(a)); the token predicate Sound planned in PressureLawsAndTaggedPacketsPartIX is another. Near(l, ε, a, x) of 1.2(a) is not the Near(r, a) planned in PressureLawsAndTaggedPacketsPartVII. Tiles here are not the tiles of a layout, and Funded (3.7(a)) is not the Funded of a station, both of which are planned in PressureLawsAndTaggedPacketsPartX. A row (2.4(a)) is not the Row of iterated ties planned in PressureLawsAndTaggedPacketsPartVII. Stencils and fences (2.4(a)) are not those of the planned roadmap ActivationOfProjectedProductsPartIV; a folio is not a folio of boards of the planned roadmap ObstructionToMixing; a patch is not a patch of NoPatchRuleByDiagonalization.

## Layer 1: the triform and slope bins

This layer defines the one operation of this roadmap, the triform, with the algebra the later layers use, and the uniform meshes of slope bins on which signals are binned.

### 1.1 Triforms

Let R be a stage over K, n ∈ ℕ and p a point. sel_(n,p) is the selector select_(n,p) of the corner knife of (a) (PressureLawsAndTaggedPacketsPartVI §2.7): a form all of whose values have rate r_p; equal to s_p(xy) when x has a rate a > hi(r_p) and to 0 when x has a rate a < lo(r_p); and with sel_(n,p)(x, 1) = s_p(x) for positive x (PressureLawsAndTaggedPacketsPartVI §2.7(b)–(d)).

**(a) Definitions.**
- A real triple t is *interior* (`Interior`) if 0 ≤ t_j ≤ 0.95 for each j and Σt = 1.
- The *corner knife* is the knife (0.9, 0.01), so lo(r) = 0.89r and hi(r) = 0.91r; sel_(n,p) is its selector.
- For i ∈ I³ (I the index set of the slices), the *sliced triple* of X ∈ A³ is sl_i X = (s_(i_0)X_0, s_(i_1)X_1, s_(i_2)X_2).
- The *triform* of X ∈ A³ is tri_(n,p)(X) = s_p(X_0X_1X_2) − sel_(n,p)(X_0, X_1X_2) − sel_(n,p)(X_1, X_2X_0) − sel_(n,p)(X_2, X_0X_1).
- A map f : A → A is *regular* if Tot(g, x) gives Tot(f ∘ g, f(x)); a map linear for R (PressureLawsAndTaggedPacketsPartVI §1.5) is regular. The notion belongs with the maps linear for a stage in PressureLawsAndTaggedPacketsPartVI §1.5 and is stated here.
- For D : I³ → A and x ∈ A, Triple(D, x) holds if some g : I → A and h : I × I → A have Tot(g, x), Tot(h(i, ·), g_i) for every i, and Tot(D(i, j, ·), h(i, j)) for all i, j: x is the nested admissible sum of D, the first index outermost.

**(b) Algebra.** tri_(n,p)(shift_j X) = tri_(n,p)(X) for every j. tri_(n,p) is linear for R in each slot. For X, Y ∈ A³ (the difference formula): tri(X) − tri(Y) = tri(X_0 − Y_0, X_1, X_2) + tri(Y_0, X_1 − Y_1, X_2) + tri(Y_0, Y_1, X_2 − Y_2). tri_(n,p)(X) has rate r_p. Triple(i ↦ tri_(n,p)(sl_i X), tri_(n,p)(X)). If Triple(D, x) and every D(i) lies in a port Π, then x ∈ Π; Triple(D, x) gives Triple(f ∘ D, f(x)) for every regular f; and Triple(D, x) with Triple(D′, x′) gives Triple(D − D′, x − x′).

**(c) Grading.** Let M be a commutative additive monoid and B a map from M to the ports of R with every B(a) Hardy (PressureLawsAndTaggedPacketsPartVI §1.5) and B(a)·B(b) ⊆ B(a + b). If X_j ∈ B(d_j) for each j, then tri_(n,p)(X) ∈ B(d_0 + d_1 + d_2). Hence:
- X_j ∈ Ge(d_j) for each j gives tri ∈ Ge(Σd), and X_j of rate d_j for each j gives tri of rate Σd;
- for a line l off the spindle, X_j ∈ Mark(l, d_j) for each j gives tri ∈ Mark(l, Σd);
- for a track T (PressureLawsAndTaggedPacketsPartVI §1.6), X_j ∈ T(k_j, d_j) for each j gives tri ∈ T(Σk, Σd).

*Ink.* For a hue h (PressureLawsAndTaggedPacketsPartV §2.3(e)), if X_j − Y_j ∈ h for each j, then tri_(n,p)(X) − tri_(n,p)(Y) ∈ h.

**(d) Signs.** If x ∈ A is positive and x² = 1, then tri_(n,p)(x, x, x) = −2·s_p(x).

**(e) Exclusion and shape.** If each X_j has a rate d_j ≥ 0, Σd = r_p and d_0 > 0.95·r_p, then tri_(n,p)(X) = 0. If X_0, X_1, X_2 are positive, i ∈ I³ and tri_(n,p)(sl_i X) ≠ 0, then some interior triple t has slice i_j at rate t_j·r_p for each j.

**(f) At a watch.** For a watch w = (R, e) on Ω and signals X ∈ (Ω → K)³ put tri_w(X) = tri_(n,p)(e X_0, e X_1, e X_2) (n and p understood). Let J and J′ be finite sets and x_a, y_a (a ∈ J) and z_(a,b,c) (a, b ∈ J, c ∈ J′) signals with Σ_a x_a = X_0, Σ_a y_a = X_1 and Σ_c z_(a,b,c) = X_2 for all a, b ∈ J. Then Σ_(a,b,c) tri_w(x_a, y_b, z_(a,b,c)) = tri_w(X).

**(g) Every knife.** For a knife κ = (t_κ, η_κ), the triform tri^κ_(n,p) is defined by the formula of (a) with the selector of κ in place of sel_(n,p); tri is tri^κ for the corner knife. Then (b), (c), (d) and (f) hold for tri^κ as stated. Let c be a real with t_κ + η_κ < c and 1 − c < t_κ − η_κ, and call a real triple *c-interior* if 0 ≤ t_j ≤ c for each j and Σt = 1. If each X_j has a rate d_j ≥ 0, Σd = r_p and d_0 > c·r_p, then tri^κ_(n,p)(X) = 0; and if X_0, X_1, X_2 are positive and tri^κ_(n,p)(sl_i X) ≠ 0, then some c-interior triple t has slice i_j at rate t_j·r_p for each j. Clause (e) is the case of the corner knife and c = 0.95 (0.91 < 0.95 and 0.05 < 0.89) and follows from this one.

Route.
- (b) A shift permutes the three select terms, and the product is commutative. Slot 0 is linear for R: x ↦ s_p(x·X_1X_2) is a slice after a multiplication; x ↦ sel(x, X_1X_2) is the first variable of a form; x ↦ sel(X_1, X_2x) and x ↦ sel(X_2, xX_1) are the second variable of a form after a multiplication; sums and differences of maps linear for R are linear for R (PressureLawsAndTaggedPacketsPartVI §1.5(a)). Slots 1 and 2 follow by shift invariance, and the difference formula is additivity in each slot in turn. The rate: s_p of anything and every value of the selector have rate r_p, and Ge(r_p), Le(r_p) are ports. Triple: Tot((s_i x)_i, x) in slot 0, then in slot 1, then in slot 2, each slot being linear for R. A port contains the admissible sums of its members, applied three times; a regular map and a difference (a product by −1 and a sum, PressureLawsAndTaggedPacketsPartV §2.3(d)) pass through the three admissible sums.
- (c) The product X_0X_1X_2 lies in B(d_0 + (d_1 + d_2)) by the product law twice, and its slice by closure of ports under slices. The term sel(X_i, X_jX_k) lies in B(d_i + d_j + d_k) = B(Σd) by the form property with P = B(d_i), Q = B(d_j + d_k) and V = B(Σd). Instances: Ge(c) and Le(c) are All, hence Hardy, with Ge(a)·Ge(b) ⊆ Ge(a + b) and Le(a)·Le(b) ⊆ Le(a + b) (PressureLawsAndTaggedPacketsPartVI §§1.3(a) and 1.5(a)); for l off the spindle Mark(l, a) is Hardy and Mark(l, a)·Mark(l, b) ⊆ Mark(l, a + b) (PressureLawsAndTaggedPacketsPartVI §§1.5(a) and 1.3(e)); for a track take M = ℕ × ℝ, each T(k, d) being All. Ink: by the difference formula and shift invariance it suffices that x ∈ h gives tri(x, y, z) ∈ h. The product term lies in h as h is an ideal closed under slices; sel(x, yz) by the form property with P = V = h and Q = A, the port A being All (PressureLawsAndTaggedPacketsPartVI §1.2(b)) and h·A ⊆ h; sel(y, zx) and sel(z, xy) with P = A and Q = V = h, as zx, xy ∈ h.
- (d) x·x·x = x, so the product term is s_p(x); each select term is sel(x, x·x) = sel(x, 1) = s_p(x) (PressureLawsAndTaggedPacketsPartVI §2.7(d)); s_p(x) − 3s_p(x) = −2s_p(x).
- (e) Exclusion: d_0 > 0.95r_p > 0.91r_p = hi(r_p), so sel(X_0, X_1X_2) = s_p(X_0X_1X_2); and d_1, d_2 ≤ r_p − d_0 < 0.05r_p < 0.89r_p = lo(r_p), so the other two selects vanish (PressureLawsAndTaggedPacketsPartVI §2.7(c)). Shape, with Y = sl_i X, for slot 0 (the others by shift invariance): s_(i_0)X_0 = Y_0 ≠ 0, since tri(Y) ≠ 0 and slot 0 is linear for R; Y_1 and Y_2 are positive, as slices of positive elements, so Y_0 ∈ Ge(c) gives tri(Y) ∈ Ge(c + 0 + 0) by (c); tri(Y) is nonzero of rate r_p; the location of an input (PressureLawsAndTaggedPacketsPartVI §1.5(c), with x = X_0, slice i_0 and z = tri(Y)) puts slice i_0 at a rate d_0 ≥ 0. Then each Y_j has rate d_j, tri(Y) has the rates Σd (by (c)) and r_p, and a nonzero element has at most one rate (PressureLawsAndTaggedPacketsPartVI §1.3(b)), so Σd = r_p. Put t_j = d_j/r_p: t_j ≥ 0 and Σt = 1, and t_j ≤ 0.95, since otherwise the exclusion applied to shift_j Y gives tri(Y) = tri(shift_j Y) = 0.
- (f) e is a K-algebra map, so it commutes with the finite sums; apply the additivity of slot 0 over a, of slot 1 over b and of slot 2 over c (from (b)), and split the sum over J × J × J′ as an iterated sum (Mathlib `Fintype.sum_prod_type`).
- (g) The routes of (b), (c), (d) and (f) use only that the selector is a form whose values have rate r_p and that sel(x, 1) = s_p(x) for positive x, which hold for every knife (PressureLawsAndTaggedPacketsPartVI §2.7(b), (d)). Exclusion: d_0 > c·r_p > (t_κ + η_κ)r_p = hi_κ(r_p), and d_1, d_2 ≤ r_p − d_0 < (1 − c)r_p < (t_κ − η_κ)r_p = lo_κ(r_p). Shape: as in (e), with c in place of 0.95.

*Needs:* PressureLawsAndTaggedPacketsPartV §§2.3 and 2.4; PressureLawsAndTaggedPacketsPartVI §§1.2, 1.3, 1.5, 1.6 and 2.7; Mathlib `Fintype.sum_prod_type`.

Locators: OAI26lib Gate/Triform.lean (Trio, Trio.total, Trio.shift, Trio.avg, Interior, Stage.corner, Stage.tri, tri.sign, tri.cycle, tri.shift, tri.lin1, tri.lin2, tri.lin3, tri.diff, tri.rate, tri.grade, tri.ge, tri.graded, tri.mark, tri.track, tri.ink1, tri.ink, tri.exclude, Stage.diced, tri.locate, tri.shape, Stage.Triple, tri.triple, Triple.port, Triple.map, Triple.sub, Watch.tri, Watch.tri_sum). The library states (b)–(f) at the corner knife; (g) is stated here. The manuscript's three-slot operation raw minus the three selectors at 0.9 is OAI26RHE, Definition 3.123 and the paragraph after it (p. 252); its identity for a common bit, which combines two- and three-slot operations indexed by lists of ratios, is Lemma 3.122 (p. 251), and this roadmap has no counterpart of it.

*Status:* (a) definitions; (b)–(f) T1; (g) definition and T1.

**Checks.**
- *The corner knife and interior triples.* lo(1) = 0.89 and hi(1) = 0.91. The triples (1/3, 1/3, 1/3) and (0.95, 0.05, 0) are interior; (0.96, 0.04, 0) is not, and (0.5, 0.5, 0.1) is not (its sum is 1.1).
- *The exclusion margin.* Rates (0.96, 0.02, 0.02)·r_p satisfy the hypotheses of (e): 0.96 > 0.95 > 0.91, and 0.02 < 0.89. The first select is then the product term and the other two vanish, so the triform is s_p(X_0X_1X_2) − s_p(X_0X_1X_2) = 0. A threshold c = 0.9 would not do in (g) for the corner knife: a first slot at rate 0.905·r_p exceeds 0.9·r_p but lies in the band [0.89r_p, 0.91r_p], where the selector is fixed by slope cuts and not by the rate.
- *Admissible thresholds for another knife.* For κ = (0.5, 0.1), (g) asks c > 0.6 and 1 − c < 0.4, that is c > 0.6; c = 0.7 works. For every knife max(t + η, 1 − t + η) < 1, so some c < 1 is admissible; at c ≥ 1 every triple of nonnegative reals with sum 1 is c-interior and the shape clause says only that the rates of the slices add up to r_p.
- *Signs against rates.* At x = 1 (positive, rate 0, 1² = 1), (d) gives tri(1, 1, 1) = −2·s_p(1) = 0, since s_p(1) = 0 at every point (PressureLawsAndTaggedPacketsPartVI §1.3(d)). (b) and (c) agree: tri(1, 1, 1) has the rates 0 + 0 + 0 = 0 and r_p > 0, so it is 0.
- *The cut on the product term.* Without s_p on the product term, the triform of (1, 1, 1) would be 1 − 3·sel(1, 1) = 1 − 3·s_p(1) = 1, which, when 1 ≠ 0 in A, has rate 0 and not r_p (a nonzero element has at most one rate), against the rate law of (b).

### 1.2 Slope bins

Let R be a stage over K and l a line.

**(a) Bounded and Near.** Bounded(l, H, x) holds if Slope(l, −H, x) and Slope(−l, −H, x). Near(l, ε, a, x) holds if Slope(l, a − ε, x) and Slope(−l, −(a + ε), x). Laws:
- *monotone:* Near(l, ε, a, x) and ε ≤ ε′ give Near(l, ε′, a, x);
- *keep:* Near(l, ε, a, x) and ε < ε′ give Matches(box(l, a − ε′, a + ε′), x, x);
- *flip:* Near(l, ε, a, x) gives Near(−l, ε, −a, x);
- *clip:* Near(l, ε, a, x), Slope(l, b, x) and ε ≥ 0 give Near(l, ε, max(a, b), x);
- *transport:* Matches(box(l, a, b), x, y), a line m compatible with l and Slope(m, c, x) give Slope(m, c, y).

**(b) Meshes.** A mesh is a pair (δ, H) of reals with 0 < δ ≤ H. Put N = ⌈H/δ⌉ + 1. Its labels are λ_i = iδ for the integers −N ≤ i < N, each with the box from λ_i to λ_i + δ. Then λ_(−N) < −H, H < λ_N ≤ 3H, there are 2N ≤ 6H/δ labels, and abs(λ_i) ≤ 3H for every label. If Matches(box(l, λ_i, λ_i + δ), x, y), then Near(l, δ, λ_i, y).

**(c) Theorem (binning on a mesh).** Let G be a live game over K, g ≥ 1 a real, (δ, H) a mesh with at most e^g labels, x an integer signal of size g and l a line. Then Get(g, Π), where Π(U) says: there are integer signals f_i of size 65g, one for each label, with Σ_i f_i = x and, at every watch w of U at which e(x) is Bounded(l, H), Box_w(l, λ_i, λ_i + δ, x, f_i) for every i.

**(d) Cover.** If r > 0 and x has rate r with x ∈ Mark(l, −Hr) and x ∈ Mark(−l, −Hr), then Σ_i box(l, λ_i, λ_i + δ)x = x, the sum over the labels of the mesh.

Route.
- (a) Slope is monotone in its bound (PressureLawsAndTaggedPacketsPartVI §1.4(b)): this gives the monotone law, and the flip law, whose two clauses exchange. Keep: at a point p, high(l, a − ε′) fixes s_p x, since a − ε′ < a − ε, and high(l, a + ε′) kills it, since −(−(a + ε)) = a + ε < a + ε′ (PressureLawsAndTaggedPacketsPartVI §1.4(b)); so box(l, a − ε′, a + ε′) fixes s_p x. Clip: nothing to do if b ≤ a; if a < b, Slope(l, b − ε, x) follows from Slope(l, b, x) as ε ≥ 0, and Slope(−l, −(b + ε), x) from Slope(−l, −(a + ε), x) as −(b + ε) < −(a + ε). Transport: at a point the slice of y is the box of the slice of x, and Mark(m, ·) is safe for lines compatible with m (PressureLawsAndTaggedPacketsPartVI §1.3(e)), hence closed under boxes on them (PressureLawsAndTaggedPacketsPartVI §1.4(c)).
- (b) Put y = H/δ ≥ 1, so y ≤ ⌈y⌉ < y + 1 and N = ⌈y⌉ + 1. Then λ_(−N) = −Nδ ≤ −(y + 1)δ = −H − δ < −H; λ_N ≥ H + δ > H; λ_N < (y + 2)δ = H + 2δ ≤ 3H; 2N < 2y + 4 ≤ 6y, as y ≥ 1; and abs(λ_i) ≤ Nδ ≤ 3H for −N ≤ i ≤ N. A box output satisfies Slope(l, λ_i, y) and Slope(−l, −(λ_i + δ), y) (PressureLawsAndTaggedPacketsPartVI §1.4(d)), and Slope(l, λ_i − δ, y) by monotonicity.
- (c) The bins of PressureLawsAndTaggedPacketsPartVI §3.9(d) with the monotone ticks t_k = kδ on −N ≤ k < N, where 2N ≤ e^g, give f_k of size 65g summing to x with Box_w(l, t_k, t_(k+1), x, f_k) at every watch where Slope_w(l, s, x) and Slope_w(−l, s′, x) with t_(−N) < s and −s′ < t_N. Take s = s′ = −H and use (b): t_(−N) < −H and H < t_N.
- (d) The sum telescopes to high(l, λ_(−N))x − high(l, λ_N)x. The first term is x, as λ_(−N)·r < −H·r; the second is 0, as −(−Hr) = Hr < λ_N·r (PressureLawsAndTaggedPacketsPartVI §1.3(e)).

*Needs:* PressureLawsAndTaggedPacketsPartV §§2.3 and 2.4; PressureLawsAndTaggedPacketsPartVI §§1.3, 1.4 and 3.9; Mathlib `Int.ceil`.

Locators: OAI26lib Gate/Binning.lean (Bounded, Near, Near.mono, Near.keep, Near.flip, Near.clip, Matches.keep, Mesh, Mesh.n, Mesh.tick, Mesh.edges, Mesh.short, Mesh.bound, Mesh.near, Game.mesh, Mesh.cover). Uniform meshes take the place of the manuscript's octaves and unit bins in the paragraph "Three slots" (OAI26RHE, pp. 252–253).

*Status:* (a), (b) definitions and T1; (c), (d) T1.

**Checks.**
- *A unit mesh.* For (δ, H) = (1, 1): N = 2, the labels are −2, −1, 0, 1 (four labels, at most 6H/δ = 6), λ_(−2) = −2 < −1, and λ_2 = 2 lies in (1, 3].
- *A finer mesh.* For (δ, H) = (0.4, 1): H/δ = 2.5, N = 4, the labels are −1.6, −1.2, …, 1.2 (eight labels, at most 15), and λ_4 = 1.6 lies in (1, 3].
- *Why N carries + 1.* With N = ⌈H/δ⌉ instead, the unit mesh would have N = 1 and λ_1 = 1 = H, so the claim H < λ_N of (b) fails. The second term of the telescoping sum in (d) is then high(l, H)x for x ∈ Mark(−l, −Hr), and the vanishing law needs Hr < H·r, which fails; the strict inequality H < λ_N is what the extra label buys.

### Examples

- The unit and the finer mesh of 1.2 (Checks).
- The triform of (1, 1, 1) is 0 at every point, by 1.1(d) and by the rates of 1.1(b)–(c) (1.1, Checks).

### Dependencies

1.1 needs PressureLawsAndTaggedPacketsPartV §§2.3 and 2.4 and PressureLawsAndTaggedPacketsPartVI §§1.2, 1.3, 1.5, 1.6 and 2.7. 1.2 needs PressureLawsAndTaggedPacketsPartV §§2.3 and 2.4 and PressureLawsAndTaggedPacketsPartVI §§1.3, 1.4 and 3.9. The two sections are independent of each other.

## Layer 2: preparation, separation and tiles

This layer fixes the constants of a resolution, prepares a signal on one axis, separates a triple of signals into rows of separated slope labels on one axis, and combines two separations into tiles on two axes, which decompose the triform of a small signal.

### 2.3 Resolutions and preparation

**(a) Resolutions.** A *resolution* is a real ρ ≥ 32. Its *gap* is γ = e^(−256ρ) (`gap`), its *radius* Θ = e^(10⁷ρ) (`radius`) and its *accuracy* ε = e^(−10⁹ρ) (`accuracy`). Its meshes are the *coarse* mesh (γ, e^(256ρ)), the *fine* mesh (ε, Θ) and the *out* mesh (ε, 8Θ). Then ε ≤ γ ≤ 1, Θ ≥ 100 and 3e^(256ρ) + 4 ≤ Θ; the coarse mesh has at most e^(600ρ) labels, and the fine and the out mesh at most e^(10¹⁰ρ) each.

**(b) Prepared signals.** For a stage, f : A → A, a line l and a real a: After(f, l, a, x) holds if f(s_p x) ∈ Mark(l, a·r_p) at every point p. Small(i, f, x) holds if After(f, m, −Θ, x) for every line m on axis i. Prepared(i, x) holds if:
- (first) Bounded(base(i), e^(256ρ), x);
- (bins) Small(i, box(base(i), λ, λ + γ), x) for every coarse label λ;
- (signs) for every line l on axis i, After(high(l, 0), l, 2γ, x) and Small(i, high(l, 0), x).

**(c) Transport.** If Matches(f, x, y), then After(f, l, a, x) holds iff Slope(l, a, y), and Small(i, f, x) gives Bounded(l, Θ, y) for every line l on axis i. If Matches(act(u), x, y) for a cut word u over an axis j ≠ i, then Prepared(i, x) gives Prepared(i, y).

**(d) Theorem (preparation).** Let G be a live game over K, ρ a resolution, x an integer signal of size ρ and i an axis. Then Get(2ρ, at every watch w of the scope, e(x) is Prepared(i, ·)).

Route.
- (a) ρ > 0 gives ε ≤ γ ≤ 1, and Θ ≥ e^(3.2·10⁸) ≥ 100. Each mesh has its step at most its radius: γ ≤ 1 ≤ e^(256ρ) and ε ≤ 1 ≤ Θ ≤ 8Θ. As e^(256ρ) ≥ 1 and 8e^(256ρ) ≤ Θ, 3e^(256ρ) + 4 ≤ 7e^(256ρ) ≤ Θ. By 1.2(b) the counts are at most 6e^(512ρ) ≤ e^(600ρ) (6 ≤ e^(88ρ)), 6e^(1.01·10⁹ρ) and 48e^(1.01·10⁹ρ), the last two at most e^(10¹⁰ρ).
- (c) At a point the slice of y is f of the slice of x, and −l lies on the axis of l. A word over j maps Mark(m, ·) into itself and commutes with high and box on lines m of axis i ≠ j (PressureLawsAndTaggedPacketsPartVI §3.13(a)), so f(s_p y) = act(u)(f(s_p x)) keeps each bound of the three clauses.
- (d) Every move below is played at a budget g ≥ 1 (g is 4ρ, 1000ρ or 10⁵ρ, and ρ ≥ 32) on a signal of size at most g.
  - *Lines.* An injection into (axis, first ray, second ray) shows that there are at most 7·3·3 = 63 ≤ e^8 lines (in fact 42), so tasks Get(g) for every line combine to Get(g − 8) (the batch rule).
  - *Slopes.* For an integer signal y of size 10⁵ρ, the first clause of liveness (PressureLawsAndTaggedPacketsPartV §2.4(b)) on every line gives Get(10⁵ρ − 8, Slope_w(l, −e^(3.2·10⁶ρ), y) for all l), hence Get(5·10⁴ρ, Slope_w(l, −Θ, y) for all l), as e^(3.2·10⁶ρ) ≤ e^(10⁷ρ) = Θ and 5·10⁴ρ ≤ 10⁵ρ − 8.
  - *Signs, for one line l.* Scatter x on l at 4ρ (PressureLawsAndTaggedPacketsPartVI §3.9(c)): x = f_false + f_true, of size 128ρ, with Take_w(l, 0, x, f_false) and Slope_w(l, e^(−128ρ), f_false). Then slopes for f_false (128ρ ≤ 10⁵ρ), bind at 3ρ (3ρ + 1 ≤ 4ρ and 3ρ + 1 ≤ 5·10⁴ρ). As 2γ = 2e^(−256ρ) ≤ e^(−128ρ), (c) gives the signs clause, in Get(3ρ).
  - *Bins, for one coarse label λ.* One cut (PressureLawsAndTaggedPacketsPartVI §3.9(b)) at 1000ρ at λ and one at λ + γ give y, z of size 32000ρ with Take_w(base(i), λ, x, y) and Take_w(base(i), λ + γ, x, z). Then y − z matches the box (PressureLawsAndTaggedPacketsPartVI §1.4(d)) and has size 32000ρ + 1 ≤ 10⁵ρ (PressureLawsAndTaggedPacketsPartVI §3.9(a)). Slopes on y − z and (c) give the bins clause, in Get(900ρ), as 900ρ + 2 ≤ 1000ρ ≤ 5·10⁴ρ.
  - *Together.* The first clause of liveness at 4ρ on every line gives Get(4ρ − 8, Slope_w(±base(i), −e^(128ρ), x)), and −e^(256ρ) ≤ −e^(128ρ). Signs on every line give Get(3ρ − 8). Bins over at most e^(600ρ) ≤ e^(890ρ) labels combine to Get(10ρ). The first two combine at 2ρ + 1, as 2ρ + 2 ≤ 3ρ − 8 ≤ 4ρ − 8 for ρ ≥ 10; then with the bins at 2ρ, as 2ρ + 1 ≤ 10ρ.

*Needs:* 1.2; PressureLawsAndTaggedPacketsPartV §§2.3 and 2.4; PressureLawsAndTaggedPacketsPartVI §§1.3, 1.4, 3.9 and 3.13.

Locators: OAI26lib Gate/Preparation.lean (Resolution, Resolution.gap, Resolution.radius, Resolution.eta, eta_small, gap_le, radius_big, coarse, fine, out, room, coarse_size, fine_size, out_size, After, Small, Prepared, after_iff, Small.bound, After.keep, Prepared.take, Game.prepare). The library's lines lemma uses the bound 63.

*Status:* (a) definitions and T1; (b) definitions; (c), (d) T1.

**Checks.**
- *The constants at ρ = 32.* γ = e^(−8192), Θ = e^(3.2·10⁸) and ε = e^(−3.2·10¹⁰). The coarse mesh has at most 6e^(16384) labels, below e^(19200) = e^(600ρ).
- *The count of lines.* Seven axes, three choices of first ray and two of second give 42 lines; the batch rule needs only 42 ≤ e^8 ≈ 2981, so the bound 63 of the route is not tight and not needed.

### 2.4 Separation on one axis

Fix a resolution ρ and a type Ω.

**(a) Stencils, rows and their predicates.**
- A *stencil* on axis i is a line l on axis i with labels s ∈ ℝ³, abs(s_j) ≤ 3Θ.
- A *row* on axis i is a stencil with signals x ∈ (Ω → K)³ and cut words cut_0, cut_1, cut_2 over axis i (PressureLawsAndTaggedPacketsPartVI §3.13).
- Spec(a, b, c, n) of a row holds if (a + b)(s_2 + γ) ≤ a·s_0 + b·s_1, each x_j is integer of size c, and each cut_j has length n.
- At a watch w and for X ∈ (Ω → K)³: Fence(w, X) holds if, for each j, Reads_w(cut_j, X_j, x_j) and Bounded(l, Θ, e x_j), and also Slope_w(l, s_0, x_0), Slope_w(l, s_1, x_1) and Slope_w(−l, −s_2, x_2). Sound(w, X) holds if Reads_w(cut_j, X_j, x_j) and Near(l, ε, s_j, e x_j) for each j.
- For a finite family (Y_k) of triples of signals, Total(X, Y) holds if Σ_k tri_w(Y_k) = tri_w(X) at every watch w on Ω, every n ∈ ℕ and every point p.

If Total(X, (Y_k)_(k∈J)) and Total(Y_k, (Z_(k,m))_(m∈J′)) for each k ∈ J, for finite sets J and J′, then Total(X, (Z_(k,m))_((k,m)∈J×J′)).

**(b) Theorem (separation).** Let G be a live game over K, q ≥ 10¹⁰ρ, X_0, X_1, X_2 integer signals of size q, i an axis and a, b ≥ 0. Then Get(q, Π), where Π(U) says: there are rows c_k on axis i, indexed by the *row indices* (pairs of coarse labels, a choice v ∈ {false, true} and three fine labels: at most e^(10¹¹ρ) of them), with Total(X, (c_k.x)), each with Spec(a, b, 10⁶q, 2), and, at every watch w of U at which every e(X_j) is Prepared(i, ·), each c_k is Sound(w, X).

Route.
- *Composition of Total.* At each watch, n and point, sum Σ_m over each k (Total(Y_k, Z_k)) and then Σ_k (Total(X, Y)); the sum over pairs is the iterated sum (Mathlib `Fintype.sum_prod_type`).
- *Fences, in Get(2q).* Let l = base(i). Bin X_0 and X_1 on the coarse mesh along l by 1.2(c) at 4q (e^(600ρ) ≤ e^(4q)): bins x_λ, y_μ of size 260q. For each u ∈ {false, true} scatter X_2 on other(turn(l, u)) at 4q (PressureLawsAndTaggedPacketsPartVI §3.9(c)): z_u(false) + z_u(true) = X_2, of size 128q, with Take_w(away(turn(l, u), v), 0, X_2, z_u(v)) and Slope_w(away(turn(l, u), v), e^(−128q), z_u(v)). The two scatters combine at 4q − 1 (2 ≤ e); the two binnings at 3q (3q + 1 ≤ 4q); both at 2q (2q + 1 ≤ 3q and 2q + 1 ≤ 4q − 1). Each move is at the budget 4q ≥ 1 on a signal of size q ≤ 4q.
- *Shelves.* shelf(false, λ) = λ − γ and shelf(true, λ) = −λ − γ; abs(shelf) ≤ 3e^(256ρ) + 1 ≤ 3Θ by 2.3(a), and abs(−2γ) ≤ 2 ≤ 3Θ. For a pair (λ, μ) let u = false if aλ + bμ ≥ 0 and u = true otherwise; then (a + b)(−2γ + γ) ≤ a·shelf(u, λ) + b·shelf(u, μ), the right side being abs(aλ + bμ) − (a + b)γ.
- *The fence row for (λ, μ, v).* Line meet(turn(l, u), v), on axis i; labels (shelf(u, λ), shelf(u, μ), −2γ); signals (x_λ, y_μ, z_u(v)); words box(l, λ, λ + γ), box(l, μ, μ + γ) and high(away(turn(l, u), v), 0), of length 1 and over axis i. The sizes 260q and 128q are at most 1000q, so Spec(a, b, 1000q, 1) holds, and Total holds by 1.1(f) (the third family depends on (λ, μ) through u). At a watch where the e(X_j) are Prepared(i, ·): the first clause gives Bounded(l, e^(256ρ)), so the bins hold; by 1.2(b) x_λ is Near(l, γ, λ), so Slope_w(turn(l, u), shelf(u, λ), x_λ) (for u = true by the flip law), which passes to meet(turn(l, u), v), since turn(l, u) forks it (PressureLawsAndTaggedPacketsPartVI §1.4(a)–(b)); likewise for y_μ. The signs clause on away(turn(l, u), v) and 2.3(c) give Slope_w(away(turn(l, u), v), 2γ, z_u(v)), which passes to −meet(turn(l, u), v), and 2γ = −(−2γ). The bins and signs clauses with 2.3(c) give Bounded(meet(turn(l, u), v), Θ) for the three signals. So each fence row is a Fence for X.
- *Refinement of a row c with Spec(a, b, 1000q, 1), in Get(3q).* Bin each c.x_j on the fine mesh along c.l at 1000q by 1.2(c) (1000q ≥ 1; e^(10¹⁰ρ) ≤ e^(1000q); the c.x_j have size 1000q; three tasks fit in 3q, as 3 ≤ e^(997q)): signals f_j(κ) for fine labels κ. The row for (κ_0, κ_1, κ_2) has line c.l; labels max(κ_0, s_0), max(κ_1, s_1) and min(κ_2, s_2), of absolute value at most 3Θ as the κ_j (1.2(b), radius Θ) and the s_j are; signals f_j(κ_j), of size 65000q ≤ 10⁶q; words cut_j then box(c.l, κ_j, κ_j + ε), of length 2. Spec holds, as a, b ≥ 0 and the max and the min only enlarge the right side and shrink the left. Total holds by 1.1(f). Sound from Fence: the reads chain (PressureLawsAndTaggedPacketsPartVI §3.13(a)); Fence gives Bounded(c.l, Θ) for each c.x_j, so the fine boxes hold and f_j(κ_j) is Near(c.l, ε, κ_j) (1.2(b)); the box keeps Slope_w(c.l, s_0), Slope_w(c.l, s_1) and Slope_w(−c.l, −s_2) (1.2(a), transport); the clip law gives Near at max(κ_j, s_j) for j = 0, 1 and, applied to −c.l with the flip law, Near at min(κ_2, s_2).
- *Together.* Bind the fences at q (q + 1 ≤ 2q). There are (coarse labels)²·2 ≤ 2e^(1200ρ) ≤ e^(2000ρ) fence rows, and their refinements combine at q + 1, as e^(2000ρ) ≤ e^(2q − 1). The rows number at most e^(2000ρ)·e^(3·10¹⁰ρ) ≤ e^(10¹¹ρ), and Total composes.

*Needs:* 1.1, 1.2, 2.3; PressureLawsAndTaggedPacketsPartV §§2.3 and 2.4; PressureLawsAndTaggedPacketsPartVI §§1.4, 3.9 and 3.13; Mathlib `Fintype.sum_prod_type`.

Locators: OAI26lib Gate/Separation.lean (FenceIndex, FineIndex, RowIndex, fence_size, row_size, Stencil, Row, Stencil.Near, Row.Spec, Row.Fence, Row.Sound, Total, Total.trans, shelf, shelf_bound, orient, above_shelf, fence, clip, clip_third, clip_separated, total_cube, refine_row, separate). The manuscript uses two axes for each slot: on the first it gives the other two slots slopes of strictly opposite signs, records their octaves and puts the slot itself in a unit bin, and on the second it gives the slot a strictly negative slope (OAI26RHE, the paragraph "Three slots", pp. 252–253); the library's rows work on one axis instead, Spec putting the label of the third slot at least γ below the mean of the labels of the other two weighted by (a, b) when a + b > 0.

*Status:* (a) definitions, and the composition of Total T1; (b) T1.

**Checks.**
- *The orientation.* The rule for u is arithmetic and works for any reals in place of the coarse labels. Take a = b = 1, λ = −1 and μ = 0.5. Then aλ + bμ = −0.5 < 0, so u = true and the shelves are 1 − γ and −0.5 − γ, with sum 0.5 − 2γ ≥ −2γ = (a + b)(−2γ + γ). The other orientation gives (−1 − γ) + (0.5 − γ) = −0.5 − 2γ < −2γ, which breaks Spec.
- *The count of rows.* At ρ = 32 the fence rows are at most 2e^(38400) ≤ e^(64000), and the rows at most e^(64000)·e^(9.6·10¹¹) ≤ e^(3.2·10¹²) = e^(10¹¹ρ).

### 2.5 Triangles and tiles

Fix a resolution ρ and a type Ω.

**(a) Definitions.**
- For s, t ∈ ℝ³ put Δ(s, t) = (s_0 − s_2)(t_1 − t_2) − (s_1 − s_2)(t_0 − t_2) (`labelDet`).
- A *triangle* is a pair of stencils, L on axis 0 and R on axis 1, with abs(Δ(L.s, R.s)) ≥ γ².
- Fits(w, Y), for a watch w and Y ∈ (Ω → K)³, holds if Near(L.l, 2ε, L.s_j, e Y_j) and Near(R.l, 2ε, R.s_j, e Y_j) for each j.
- A *tile* is a triangle with signals x ∈ (Ω → K)³, each integer of size 10²⁵ρ, and raw cut words raw_j of length 4. It is Sound(w, v), for a signal v, if for each j: Reads_w(raw_j, v, x_j), Near(L.l, ε, L.s_j, e x_j) and Near(R.l, ε, R.s_j, e x_j). Its cut words are cut_j = raw_j, then box(L.l, L.s_j − 2ε, L.s_j + 2ε), then box(R.l, R.s_j − 2ε, R.s_j + 2ε), of length 6.

**(b) Lemma (the second direction).** Let γ > 0 and s ∈ ℝ³ with s_2 + γ ≤ s_0. There are j ∈ {0, 1, 2} and reals a, b ≥ 0 such that abs(Δ(shift_j s, t)) ≥ γ² for every t ∈ ℝ³ with (a + b)(t_2 + γ) ≤ a·t_0 + b·t_1. In particular this holds at the gap γ = e^(−256ρ) of a resolution, the case (d) uses.

**(c) Reading a tile.** A tile Sound(w, v) has Reads_w(cut_j, v, x_j) for each j and Fits(w, x). If Reads_w(cut_j, X_j, Y_j) for each j, then Fits(w, Y).

**(d) Theorem (decomposition).** Let G be a live game over K, ρ a resolution and v an integer signal of size ρ. Then Get(ρ + 1, Π), where Π(U) says: there are tiles E_k, indexed by pairs of row indices (at most e^(2·10¹¹ρ) of them), with Total((v, v, v), (E_k.x)) and every E_k Sound(w, v) at every watch w of U.

Route.
- (b) The hypothesis on t reads a(t_0 − t_2) + b(t_1 − t_2) ≥ (a + b)γ. If s_1 ≤ s_2: j = 0, a = s_2 − s_1 ≥ 0, b = s_0 − s_2 ≥ γ, and Δ(s, t) = a(t_0 − t_2) + b(t_1 − t_2) ≥ (a + b)γ ≥ γ². If s_2 < s_1 and s_0 ≤ s_1: j = 1, shift_1 s = (s_1, s_2, s_0), a = s_0 − s_2 ≥ γ, b = s_1 − s_0 ≥ 0, and Δ(shift_1 s, t) = a(t_0 − t_2) + b(t_1 − t_2) ≥ γ². If s_2 < s_1 < s_0: j = 2, shift_2 s = (s_2, s_0, s_1), a = s_0 − s_1 > 0, b = s_1 − s_2 > 0, a + b = s_0 − s_2 ≥ γ, and Δ(shift_2 s, t) = −(a(t_0 − t_2) + b(t_1 − t_2)) ≤ −(a + b)γ ≤ −γ². In each case a + b ≥ γ > 0 gives (a + b)γ ≥ γ².
- (c) Near at ε < 2ε makes each of the two boxes fix x_j (1.2(a), keep), and the reads chain (PressureLawsAndTaggedPacketsPartVI §3.13(a)); Fits follows from Near at ε by monotonicity. For the second claim: the raw word keeps rates; at a point p the L box puts the slice of Y_j in Mark(L.l, (L.s_j − 2ε)r_p) and Mark(−L.l, −(L.s_j + 2ε)r_p) (PressureLawsAndTaggedPacketsPartVI §1.4(c)), which the R box keeps, since the axes 0 and 1 differ and the lines are compatible (PressureLawsAndTaggedPacketsPartVI §1.3(e)); the R box gives the R bounds.
- (d) Prepare v on axes 0 and 1 (2.3(d), Get(2ρ) each; together at ρ + 2, as ρ + 3 ≤ 2ρ). Separate (v, v, v) on axis 0 at q = 10¹¹ρ with (a, b) = (1, 0) (2.4(b), with q ≥ 10¹⁰ρ, v of size ρ, hence of size q (PressureLawsAndTaggedPacketsPartVI §3.9(a)), and ρ + 3 ≤ 10¹¹ρ): rows c with Spec(1, 0, 10¹⁷ρ, 2), so c.s_2 + γ ≤ c.s_0. For each row (at most e^(10¹¹ρ) ≤ e^(10¹⁸ρ − ρ − 3) tasks of Get(10¹⁸ρ)): take (j, a, b) from (b) for c.s and separate shift_j(c.x) on axis 1 at q = 10¹⁸ρ ≥ 10¹⁰ρ with (a, b) (sizes 10¹⁷ρ ≤ q): rows d_k with Spec(a, b, 10²⁴ρ, 2). The tile has the triangle (c with labels shift_j c.s, d_k), where abs(Δ) ≥ γ² by (b) and the separation clause of d_k; the signals d_k.x, of size 10²⁴ρ ≤ 10²⁵ρ; and the raw words c.cut_(j+m) then d_k.cut_m, of length 4. Total: both separations, shift invariance (1.1(b)) and composition (2.4(a)). Soundness at a watch of the final scope: the rows c are Sound for (v, v, v), v being Prepared(0, ·); Prepared(1, ·) passes from v to c.x_(j+m) through the axis-0 words (2.3(c)), so the rows d_k are Sound for shift_j c.x; the reads chain; and Near(c.l, ε, c.s_(j+m)) passes to d_k.x_m through the axis-1 words, which keep slopes on lines of axis 0 (PressureLawsAndTaggedPacketsPartVI §3.13(a)).

*Needs:* 1.1, 1.2, 2.3, 2.4; PressureLawsAndTaggedPacketsPartV §§2.3 and 2.4; PressureLawsAndTaggedPacketsPartVI §§1.3, 1.4, 3.9 and 3.13.

Locators: OAI26lib Gate/Triangle.lean (det, pick, Triangle, Triangle.Fits, Tile, Tile.Sound, Tile.Sound.fits, Stencil.shift, Index, index_size, second, decompose, Stencil.cap, Tile.cut, Tile.length, Tile.Sound.read, Tile.fits). The library states (b) at the gap of a resolution, and its proof uses only that the gap is positive. The manuscript separates each slot from the convex hull of the other two on six axes, the seventh carrying the selectors, with an inverse-polynomial distance (OAI26RHE, the paragraph "Three slots", pp. 252–253); the library uses the axes 0 and 1, a rotation chosen by (b) and the bound abs(Δ) ≥ γ².

*Status:* (a) definitions; (b)–(d) T1.

**Checks.**
- *The determinant.* Δ((1, 0, 0), (0, 1, 0)) = 1 and Δ((0, 1, 0), (1, 0, 0)) = −1. In general Δ(s, t) is the determinant of the 3 × 3 matrix with rows (1, 1, 1), s and t; so it is unchanged when a constant is added to every entry of s, unchanged under a common cyclic shift of s and t, antisymmetric in (s, t), and 0 when s is constant.
- *The three cases of (b).* For γ = 1/2 and s = (1, 0, 0): j = 0, a = 0, b = 1, and Δ(s, t) = t_1 − t_2 ≥ 1/2 ≥ 1/4 on the half-space. For γ = 1 and s = (1, 2, 0): j = 1, shift_1 s = (2, 0, 1), a = b = 1, and Δ(shift_1 s, t) = (t_0 − t_2) + (t_1 − t_2) ≥ 2. For γ = 1 and s = (2, 1, 0): j = 2, shift_2 s = (0, 2, 1), a = b = 1, and Δ(shift_2 s, t) = −((t_0 − t_2) + (t_1 − t_2)) ≤ −2.
- *The rotation is needed.* For s = (2, 1, 0) and γ = 1 no choice with j = 0 works: Δ(s, t) = 2(t_1 − t_2) − (t_0 − t_2) vanishes at t = (2x, x, 0), which satisfies (a + b)(0 + 1) ≤ 2ax + bx for x large when a + b > 0, and every t when a = b = 0.
- *γ > 0 is needed.* For γ = −1 and s = (0, 0, 0) the hypothesis s_2 + γ ≤ s_0 holds, but every shift of s is 0, so Δ(shift_j s, t) = 0 < 1 = γ² for every t.

### Examples

- The orientation of 2.4 and the three cases of 2.5(b) (Checks).
- A tile's cut words: two raw letters from the axis-0 row, two from the axis-1 row, and the two reinforcing boxes, six letters in all (2.5(a), (d)).

### Dependencies

2.3 needs 1.2, and PressureLawsAndTaggedPacketsPartV §§2.3 and 2.4 and PressureLawsAndTaggedPacketsPartVI §§1.3, 1.4, 3.9 and 3.13. 2.4 needs 1.1, 1.2 and 2.3, and PressureLawsAndTaggedPacketsPartV §§2.3 and 2.4 and PressureLawsAndTaggedPacketsPartVI §§1.4, 3.9 and 3.13. 2.5 needs 1.1, 1.2, 2.3 and 2.4, and PressureLawsAndTaggedPacketsPartV §§2.3 and 2.4 and PressureLawsAndTaggedPacketsPartVI §§1.3, 1.4, 3.9 and 3.13.

## Layer 3: simplices, patches and folios

This layer shows that the output labels of a tile nearly determine the shares of the three slots, cuts the triform of a tile into patches that carry one share each, and assembles the patches over all tiles into folios; the reference folio of a sign reproduces the sign from its triform.

### 3.6 Simplices

Fix a resolution ρ and a type Ω; λ denotes the labels of the out mesh, except in the label form of compatibility in (a) and (b), where λ and μ are any reals.

**(a) Out pairs and output words.** An *out pair* is β = (β_1, β_2), two labels of the out mesh (at most e^(2·10¹⁰ρ) pairs). For real triples s, t and reals λ, μ, a real triple v is *compatible with (λ, μ) for (s, t)* (`Compatible`) if v is interior, abs(v·s − λ) ≤ 4ε and abs(v·t − μ) ≤ 4ε, the weighted means v·s being Mathlib's `dotProduct`. For a triangle (L, R), a real triple v is *compatible* with β if it is compatible with (λ_(β_1), λ_(β_2)) for (L.s, R.s): v is interior, abs(v·L.s − λ_(β_1)) ≤ 4ε and abs(v·R.s − λ_(β_2)) ≤ 4ε. The *output word* of β is post(β) = box(L.l, λ_(β_1), λ_(β_1) + ε) then box(R.l, λ_(β_2), λ_(β_2) + ε), of length 2.

**(b) Closeness.** Let s, t ∈ ℝ³ with abs(s_j) ≤ 3Θ and abs(t_j) ≤ 3Θ for each j and abs(Δ(s, t)) ≥ γ², and let λ, μ be reals. Two triples compatible with (λ, μ) for (s, t) differ by at most e^(−ρ) in each coordinate (`Compatible.close`). The label triples of a triangle (L, R) are such a pair (s, t) (2.4(a), 2.5(a)), and every such pair is the pair of label triples of a triangle, the lines of its two stencils taking no part in compatibility; so two triples compatible with the same β for the same triangle differ by at most e^(−ρ) in each coordinate. *Anchor:* for every triangle and every β, some interior triple is within e^(−ρ), in each coordinate, of every triple compatible with β.

**(c) Labels of a sliced triform.** Let c be a stencil whose axis is not the spindle, w a watch, X a triple of signals with Near(c.l, 2ε, c.s_j, e X_j) for each j, n ∈ ℕ and p a point. If v is interior, i ∈ I³ and slice i_j is at rate v_j·r_p for each j, then y = tri_(n,p)(sl_i e(X)) lies in Mark(c.l, (v·c.s − 2ε)r_p) and in Mark(−c.l, (−v·c.s − 2ε)r_p); and if box(c.l, λ, λ + ε)y ≠ 0, then abs(v·c.s − λ) ≤ 4ε. Moreover Σ_λ box(c.l, λ, λ + ε)(tri_w(X)) = tri_w(X), the sum over the out labels.

**(d) Output words of a triangle.** Let a triangle have Fits(w, X). Then Σ_β act(post(β))(tri_w(X)) = tri_w(X), the sum over the out pairs; and if act(post(β))(tri_(n,p)(sl_i e(X))) ≠ 0, then some triple v compatible with β has slice i_j at rate v_j·r_p for each j.

Route.
- (b) Let u, v be compatible with (λ, μ) for (s, t), ζ = u − v, so Σζ = 0. Put σ′ = ζ·s and τ = ζ·t, so abs(σ′), abs(τ) ≤ 8ε. As ζ_2 = −ζ_0 − ζ_1, σ′ = ζ_0(s_0 − s_2) + ζ_1(s_1 − s_2) and τ = ζ_0(t_0 − t_2) + ζ_1(t_1 − t_2): a 2 × 2 system with determinant Δ(s, t). Cramer's rule ([Tre17], Chapter 3, Theorem 5.2, pp. 92–93, and Corollary 5.3, p. 93, with the 2 × 2 case in its §5.2, pp. 93–94), in the form adj(M)·M = det(M)·1 of Mathlib `Matrix.adjugate_mul`, with `Matrix.adjugate_fin_two` for the entries of adj(M) and `Matrix.det_fin_two` for det(M) = Δ(s, t), gives ζ_0Δ = σ′(t_1 − t_2) − τ(s_1 − s_2) and ζ_1Δ = τ(s_0 − s_2) − σ′(t_0 − t_2); the two identities can also be checked by expansion. With abs(s_m − s_2), abs(t_m − t_2) ≤ 6Θ and abs(Δ) ≥ γ²: abs(ζ_0), abs(ζ_1) ≤ 2·8ε·6Θ/γ² ≤ e^(−ρ)/2, since 192εΘ ≤ e^(−ρ)γ² amounts to 192 ≤ e^((10⁹ − 10⁷ − 513)ρ); and abs(ζ_2) = abs(ζ_0 + ζ_1) ≤ e^(−ρ). Anchor, for a triangle and β: a triple compatible with β if there is one, close to every other by the first claim; otherwise (1/3, 1/3, 1/3), vacuously.
- (c) The slice i_j of e X_j, at rate v_j·r_p ≥ 0, lies in Mark(c.l, (c.s_j − 2ε)v_j·r_p) and Mark(−c.l, −(c.s_j + 2ε)v_j·r_p): the values of a watch are rooted (PressureLawsAndTaggedPacketsPartV §2.4(a)), and Slope at a slice of rate r ≥ 0 gives the marker bound (PressureLawsAndTaggedPacketsPartVI §1.4(b)). 1.1(c) adds the marks off the spindle, and Σ_j(c.s_j − 2ε)v_j = v·c.s − 2ε as Σv = 1, likewise for −c.l. y has rate r_p (1.1(b)). If v·c.s < λ − 4ε, then v·c.s + 2ε < λ ≤ λ + ε and both high cuts of the box kill y; if v·c.s > λ + 4ε, then λ + ε < v·c.s − 2ε and both fix y (PressureLawsAndTaggedPacketsPartVI §1.3(e)); either way the box gives 0. Cover: each nonzero tri_(n,p)(sl_i e(X)) has an interior v at its rates (1.1(e); the values of a watch are positive), and abs(v·c.s) ≤ Σ_j v_j·abs(c.s_j) ≤ 3Θ, so its marks give Mark(±c.l, −8Θr_p), as −8Θ ≤ −3Θ − 2ε. By the triple expansion (1.1(b)) tri_w(X) lies in both, and 1.2(d) on the out mesh (radius 8Θ) gives the sum.
- (d) Sum: Σ_(β_1,β_2) B^R_(β_2)(B^L_(β_1)y) = Σ_(β_2) B^R_(β_2)(Σ_(β_1) B^L_(β_1)y) = Σ_(β_2) B^R_(β_2)y = y, by (c) on L and on R (the axes 0 and 1 are not the spindle) and linearity. Compatibility: the sliced value is nonzero, act(post(β)) being linear, so 1.1(e), the e(X_j) being positive, gives an interior v at those rates. Its L box is nonzero, and so is its R box, because the two boxes commute: a word over axis 1 commutes with boxes on lines of axis 0 (PressureLawsAndTaggedPacketsPartVI §3.13(a)). Then (c) gives both label bounds.

*Needs:* 1.1, 1.2, 2.3, 2.4, 2.5; PressureLawsAndTaggedPacketsPartV §§2.3 and 2.4; PressureLawsAndTaggedPacketsPartVI §§1.3, 1.4 and 3.13; Mathlib `dotProduct`, `Matrix.adjugate_mul`, `Matrix.adjugate_fin_two`, `Matrix.det_fin_two`.

Locators: OAI26lib Gate/Simplex.lean (Pair, pair_size, Triangle.Compatible, cramer, det_small, Compatible.close, anchor, Stencil.avg_bound, Stencil.Near.mark, Stencil.output, Stencil.Near.label, Stencil.Near.cover, Triangle.post, post_length, Fits.sum, Fits.compatible). The manuscript calls a probability vector compatible with a patch if some points of the three input slope boxes have their weighted mean in the output box, and bounds the difference of two compatible vectors by its tolerance (OAI26RHE, Definition 3.124 and the claim after it, p. 253); the library uses labels within 4ε on two stencils, interior triples and the bound e^(−ρ).

*Status:* (a) definitions; (b)–(d) T1.

**Checks.**
- *Cramer's identities at a sample.* For s = (1, 0, 0) and t = (0, 1, 0), Δ = 1. With u = (0.5, 0.3, 0.2) and v = (0.4, 0.4, 0.2): ζ = (0.1, −0.1, 0), σ′ = 0.1 and τ = −0.1; the identities give ζ_0 = 0.1·1 − (−0.1)·0 = 0.1 and ζ_1 = (−0.1)·1 − 0.1·0 = −0.1, as they should. The sign-swapped variant ζ_0Δ = τ(s_1 − s_2) − σ′(t_1 − t_2) would give −0.1.
- *The closeness margin at ρ = 32.* log(192εΘ) ≈ 5.26 − 3.168·10¹⁰ and log(e^(−ρ)γ²) = −32 − 16384, so 192εΘ ≤ e^(−ρ)γ² with an enormous margin.
- *The anchor without compatible triples.* If nothing is compatible with β, the anchor is (1/3, 1/3, 1/3), which is interior, and the closeness clause holds vacuously.

### 3.7 Patches

Fix a resolution ρ and a type Ω.

**(a) Definitions.**
- A *share* is an interior triple. *Children* over a type α assign a triple in α to each share.
- Spare(c, v, x), for a real c, children x over α and v ∈ α, holds if x(s)_j = v whenever s_j ≤ e^(−c).
- A *patch* is a tile (2.5(a)), an out pair β and a share σ such that every triple compatible with β for the tile's triangle is within e^(−ρ) of σ in each coordinate.
- Its *value* at a watch w, n ∈ ℕ, a point p and a triple Z of signals is value(Z) = act(post(β))(tri_(n,p)(e Z_0, e Z_1, e Z_2)).
- For children x of signals, Replaces(w, x, Z) holds if Reads_w(cut_j, x(σ)_j, Z_j) for each j, with the tile's cut words of 2.5(a), and Z_j is the tile's signal x^tile_j whenever σ_j ≤ e^(−ρ).
- For a track T of the stage of w, a point p, k ∈ ℕ and a real prec, Funded(prec, w, T, x, p, k) holds if for every share s there is m ∈ ℕ³ with Σm = k, m_j = 0 whenever s_j ≤ e^(−prec), and s_q(e x(s)_j) ∈ T(m_j, r_q) for each j at every point q with abs(r_q/r_p − s_j) ≤ e^(−prec).

**(b) Reference, fit and hues.** If the tile is Sound(w, v), then Replaces(w, x, x^tile) for the constant children x(s)_j = v. Replaces(w, x, Z) gives Fits(w, Z) for the tile's triangle. If Replaces(w, x, Z), Replaces(w, x′, Z′) and, for a hue h, Like_h(e x(s)_j, e x′(s)_j) for every share s and every j, then value(Z) − value(Z′) ∈ h.

**(c) Tracks.** If Replaces(w, x, Z) and Funded(ρ, w, T, x, p, k), then value(Z) ∈ T(k, r_p).

Route.
- (b) The first two by 2.5(c). Hue: post(β) is linear for R, hence regular, so the triple expansion (1.1(b)) writes value(Z) − value(Z′) through the sliced terms act(post(β))(tri(sl_i e(Z))) − act(post(β))(tri(sl_i e(Z′))), and a port contains it if it contains each such term. If no triple compatible with β has slice i_j at rate v_j·r_p for each j, both terms vanish by 3.6(d), with Fits from Replaces. Otherwise take such a v. post(β) keeps the hue, an All port being kept by cut words (PressureLawsAndTaggedPacketsPartVI §3.13(a)), so by the ink law of 1.1(c) it suffices that each slot difference s_(i_j)(e Z_j) − s_(i_j)(e Z′_j) lies in h. If v_j = 0, then σ_j ≤ abs(σ_j − v_j) ≤ e^(−ρ), so Z_j = Z′_j = x^tile_j. If v_j > 0, q = (i_j, v_j·r_p) is a point, and by the reads the difference is act(cut_j) of s_q(e x(σ)_j) − s_q(e x′(σ)_j), which lies in h by Like (PressureLawsAndTaggedPacketsPartVI §1.6(a)) and is kept by the word.
- (c) Take m for σ from Funded. Expand value(Z) as in (b); a nonzero term has a compatible v at its rates (3.6(d)), and post(β) keeps T(k, r_p), which is All. With d_j = v_j·r_p one has Σd = r_p and Σm = k, so by the track law of 1.1(c) it suffices that the slice i_j of e Z_j lies in T(m_j, d_j). If v_j = 0: σ_j ≤ e^(−ρ), so m_j = 0, d_j = 0 and T(0, 0) = A. If v_j > 0: for q = (i_j, v_j·r_p), r_q/r_p = v_j is within e^(−ρ) of σ_j, so s_q(e x(σ)_j) ∈ T(m_j, r_q), and act(cut_j) keeps it.

*Needs:* 1.1, 2.3, 2.5, 3.6; PressureLawsAndTaggedPacketsPartV §§2.3 and 2.4; PressureLawsAndTaggedPacketsPartVI §§1.6 and 3.13.

Locators: OAI26lib Gate/Patch.lean (Share, Children, Spare, Patch, Patch.post, Patch.value, Patch.Replaces, Patch.reference, Replaces.fits, Patch.triple, Replaces.ink, Funded, Patch.Replaces.track). The manuscript's patch is a leaf of its splitting tree with one output bin (OAI26RHE, Definition 3.124, p. 253); the library's patch carries one share, within e^(−ρ) of every compatible triple, and in the reference folio of 3.8 it is the anchor of 3.6(b).

*Status:* (a) definitions; (b), (c) T1.

**Checks.**
- *Spare at two shares.* At the share (1/3, 1/3, 1/3) no coordinate is at most e^(−ρ), so Spare(ρ, v, x) asks nothing there; at the share (0.95, 0.05, 0) it fixes the third child to v.
- *Funded at a vanishing share.* At a share s with s_2 = 0, every admissible m has m_2 = 0, so m_0 + m_1 = k; at prec = ρ, where e^(−ρ) < 1/3, any m with sum k is allowed by the vanishing clause at (1/3, 1/3, 1/3). At prec = 0 every coordinate of every share is at most 0.95 ≤ e^0, so only m = (0, 0, 0) is allowed and Funded can hold only for k = 0.

### 3.8 Folios and the reference folio of a sign

Fix a resolution ρ and a type Ω.

**(a) Definitions.**
- A *page* is a pair of a tile index (2.5(d)) and an out pair; there are at most e^(10¹²ρ) pages. A *folio* f assigns a patch f_π to each page π.
- Sound(f, w, v), for a signal v, holds if every tile of f is Sound(w, v) and, for every n ∈ ℕ and every point p, s_p(e v) = (−2)^(−1)·Σ_π value_π(x^tile_π), where value_π is the value of f_π and x^tile_π the signals of its tile.
- Eval(f, w, x, v), for children x of signals, holds if there are triples Z_π with Replaces_π(w, x, Z_π) for every page π and, for all large n (Mathlib's filter `Filter.atTop`), s_p(e v) = (−2)^(−1)·Σ_π value_π(Z_π) at every point p.
- A *sign* is a signal with values in {1, −1}; it is integer of size 0 and v² = 1.

**(b) Laws.** Sound(f, w, v) gives Eval(f, w, x, v) for the constant children x(s)_j = v. If Eval(f, w, x, u), Eval(f, w, x′, v) and, for a hue h, Like_h(e x(s)_j, e x′(s)_j) for every share s and every j, then Like_h(e u, e v). If Eval(f, w, x, u) and Funded(ρ, w, T, x, p, k), then s_p(e u) ∈ T(k, r_p).

**(c) Theorem (reference folio).** Let K have characteristic 0, G be a live game over K, ρ a resolution and v a sign. Then Get(ρ + 1, some folio f has Sound(f, w, v) at every watch w of the scope). This is proved in the collection's Lean development.

**(d) Theorem (reference folio over every field).** Let K be any field, G a live game over K, ρ a resolution and v a sign. Then Get(ρ + 1, some folio f has Sound(f, w, v) at every watch w of the scope). (c) is the case of characteristic 0.

Route.
- (a) The count: e^(2·10¹¹ρ)·e^(2·10¹⁰ρ) = e^(2.2·10¹¹ρ) ≤ e^(10¹²ρ). A sign takes the values of the integers ±1, of absolute value 1 = e^0.
- (b) The first by 3.7(b) with Z_π = x^tile_π; a statement for every n holds for all large n. For the second take n large for both; at each point the difference of the two sides is (−2)^(−1) times a sum of differences value_π(Z_π) − value_π(Z′_π), each in h by 3.7(b), and h is closed under sums and, being an ideal port, under multiplication by elements of K (PressureLawsAndTaggedPacketsPartVI §1.2(b)); so e u − e v lies on h, which is Like_h(e u, e v) (PressureLawsAndTaggedPacketsPartVI §1.6). For the third take n large; Σ_π value_π(Z_π) ∈ T(k, r_p) by 3.7(c), and tracks are closed under sums and scalars.
- (d) The sign v is integer of size 0, hence of size ρ (PressureLawsAndTaggedPacketsPartVI §3.9(a)). 2.5(d) gives tiles E_t, Sound(w, v) at every watch of the scope; for each tile and out pair β, 3.6(b) gives an anchor, which is the share of a patch, and the folio takes the patch (E_t, β, anchor) at the page (t, β). At a watch of the scope the tiles are Sound. Σ_β value_(t,β)(E_t.x) = tri_w(E_t.x) by 3.6(d), Fits coming from 2.5(c); Σ_t tri_w(E_t.x) = tri_w(v, v, v) by Total; e(v) is positive (the values of a watch are positive) and e(v)² = e(v²) = 1, so tri_w(v, v, v) = −2·s_p(e v) by 1.1(d). Hence Σ_π value_π(x^tile_π) = −2·s_p(e v). If 2 ≠ 0 in K, multiply by (−2)^(−1). If 2 = 0 in K, then −1 = 1, so v is the constant signal 1, e(v) = 1 and s_p(1) = 0 at every point (PressureLawsAndTaggedPacketsPartVI §1.3(d)), while (−2)^(−1) = 0: both sides of the identity are 0.
- (c) From (d).

*Needs:* 1.1, 2.3, 2.4, 2.5, 3.6, 3.7; PressureLawsAndTaggedPacketsPartV §§2.3 and 2.4; PressureLawsAndTaggedPacketsPartVI §§1.2, 1.3, 1.6 and 3.9; Mathlib `Filter.atTop`.

Locators: OAI26lib Gate/Patch.lean (Pages, pages_size, Folio, Folio.Sound, Folio.Eval, Sound.eval, Eval.like, Eval.track, Sign, Sign.int, Sign.sq, Game.folio). The library's Game.folio is (c), with the hypothesis of characteristic 0 used only to invert −2; (d) is stated here. The manuscript reproduces a common bit from the sums of its two- and three-slot operations and asks one internal formula for a batch (OAI26RHE, Lemma 3.122, p. 251); the library reproduces a sign from the three-slot operation alone and replaces the internal formula by "for all large n" in Eval.

*Status:* (a) definitions and T1; (b) T1; (c) T1, proved in the collection's Lean development; (d) T1.

**Checks.**
- *Characteristic 2.* Over 𝔽₂ the only sign is the constant 1, (−2)^(−1) = 0⁻¹ = 0 and s_p(1) = 0, so the identity of Sound reads 0 = 0; the reference folio exists, and its content is the soundness of its tiles. So 3.8(d) needs no hypothesis on 2: where (−2)^(−1) is 0, the slice of the sign vanishes as well.
- *Characteristic 3.* There −2 = 1, so (−2)^(−1) = 1 and Sound says that the slice of v is the sum of the patch values.
- *Signs.* The constant signal 1 and the signal ω ↦ (−1)^ω on Ω = ℕ are signs, of size 0. On a nonempty Ω, the constant signal 0 is integer of size 0 (the image of the integer 0) but is not a sign, and its square is 0 ≠ 1: a sign is more than an integer signal of size 0. On a nonempty Ω, the constant signal 2 is a sign exactly when K has characteristic 3, where 2 = −1 and 2² = 4 = 1; in every other characteristic it is not (2 = 1 would give 1 = 0, and 2 = −1 gives 3 = 0), and its square 4 is not 1.
- *The count of pages at ρ = 32.* e^(6.4·10¹²)·e^(6.4·10¹¹) = e^(7.04·10¹²) ≤ e^(3.2·10¹³) = e^(10¹²ρ).

### Examples

- The reference folio over 𝔽₂ and over a field of characteristic 3 (3.8, Checks).
- Cramer's identities at a sample (3.6, Checks).

### Dependencies

3.6 needs 1.1, 1.2, 2.3, 2.4 and 2.5, and PressureLawsAndTaggedPacketsPartV §§2.3 and 2.4, PressureLawsAndTaggedPacketsPartVI §§1.3, 1.4 and 3.13, Mathlib's dot product and Mathlib's matrix lemmas. 3.7 needs 1.1, 2.3, 2.5 and 3.6, and PressureLawsAndTaggedPacketsPartV §§2.3 and 2.4 and PressureLawsAndTaggedPacketsPartVI §§1.6 and 3.13. 3.8 needs 1.1, 2.3, 2.4, 2.5, 3.6 and 3.7, and PressureLawsAndTaggedPacketsPartV §§2.3 and 2.4 and PressureLawsAndTaggedPacketsPartVI §§1.2, 1.3, 1.6 and 3.9.

## Downstream consumers

A citation "§n" or "§n(x)" of this roadmap in the other parts of the family refers to the section with minor id n (Conventions).
- *PressureLawsAndTaggedPacketsPartIX* takes the triples of the Conventions, interior triples, the corner knife and the triform (1.1(a)), the difference formula (1.1(b)), the identity on signs (1.1(d)), the triform at a watch (1.1(f)), resolutions (2.3(a)), tiles with their cut words of length 6 and their reads (2.5(a), (c)), out pairs and output words (3.6(a)), shares, children, Spare, patches, value, Replaces and Funded (3.7(a)), and folios, pages, Sound, Eval, signs, the laws of Eval and the reference folio (3.8(a)–(c)). Its correction step (PressureLawsAndTaggedPacketsPartIX §§1.1–1.3, with the correction theorem PressureLawsAndTaggedPacketsPartIX §1.3(b)) and its token lemma (PressureLawsAndTaggedPacketsPartIX §3.8) are built on these.

## Scope and ownership

This roadmap owns:
- interior triples, the triform at the corner knife and at every knife, regular maps (maps carrying admissible sums; every map linear for a stage in the sense of PressureLawsAndTaggedPacketsPartVI §1.5 is one), nested triple sums, and the laws of the triform: shift invariance, linearity in each slot, the difference formula, the rate, the triple expansion, the grading by Hardy ports, the ink law, the identity on signs, exclusion and shape, and the expansion at a watch (1.1);
- Bounded and Near with their laws, meshes of slope bins, binning on a mesh in a live game, and the cover identity (1.2);
- resolutions with their gap, radius, accuracy and three meshes; After, Small and Prepared; transport along matching maps and cut words; the preparation theorem (2.3);
- stencils, rows, Spec, Fence, Sound of a row and Total, with the composition of Total; the separation theorem (2.4);
- the determinant Δ, triangles, Fits, tiles with Sound and their cut words; the second-direction lemma for every γ > 0; reading a tile; the decomposition theorem (2.5);
- out pairs, compatible triples and output words; closeness and anchors; the labels of a sliced triform; the sums over output words (3.6);
- shares, children, Spare, patches with their value, Replaces and Funded; the reference replacement, Fits from Replaces, the hue law and the track law (3.7);
- pages, folios, Sound of a folio, Eval and signs; the laws of Eval; the reference folio of a sign in characteristic 0 and over every field (3.8).

It cites and does not restate:
- stages over a field, slices, admissible sums, high cuts, ports, safe, All, ideal, Ge, Le, rates, positive elements, points, Mark, Slope, rooted elements and hues, and the tripods with their lines (PressureLawsAndTaggedPacketsPartV §2.3);
- watches, games, Win, Get, integer signals, live games and the rules of Win and Get (PressureLawsAndTaggedPacketsPartV §2.4);
- the ports A and {0}, which are All and ideals, and the scalar property of ideal ports (PressureLawsAndTaggedPacketsPartVI §1.2); the laws of Ge, Le, rates, markers and the high cuts at a rate, and s_p(1) = 0 (PressureLawsAndTaggedPacketsPartVI §1.3); other, away, meet, forks, boxes, slopes and matching (PressureLawsAndTaggedPacketsPartVI §1.4); maps linear for a stage, Hardy ports, forms and the location of an input (PressureLawsAndTaggedPacketsPartVI §1.5); Like and tracks (PressureLawsAndTaggedPacketsPartVI §1.6); knives and the selector (PressureLawsAndTaggedPacketsPartVI §2.7); integer signals, one cut, a scatter and bins (PressureLawsAndTaggedPacketsPartVI §3.9); cut words, their action and reading (PressureLawsAndTaggedPacketsPartVI §3.13).

Already in the library: Cramer's rule for a 2 × 2 system ([Tre17], Chapter 3, Corollary 5.3; Mathlib `Matrix.adjugate_mul`, `Matrix.adjugate_fin_two`, `Matrix.det_fin_two`), used in 3.6(b); the dot product of two real triples (Mathlib `dotProduct`), in which the weighted means of 3.6 are written.

Boundaries:
- The two-slot operation of this calculus, the tie (PressureLawsAndTaggedPacketsPartVII §1.1(a)), and the power lemma at 2, which doubles orders (PressureLawsAndTaggedPacketsPartVII §2.7), are outside this roadmap and planned in PressureLawsAndTaggedPacketsPartVII; this roadmap has no two-slot operation and no identity for bits.
- Corrections, allocations, tokens and vocabularies are outside this roadmap and planned in PressureLawsAndTaggedPacketsPartIX, on the folios here.
- The calculus of the family is at the prime 2, which enters through the power lemma and through the focus modes, whose admissible values are the elements of O_K[1/2] (PressureLawsAndTaggedPacketsPartV §4.8(b)); every statement here holds for every stage over a field. No prime, number field, desk, flow, Witt vector, mode, prism statement, zero of a zeta function or statement P of RankAndOrderOfVanishing §4.1 occurs here; 3.8(c) is the only statement with a hypothesis on the characteristic, and 3.8(d) removes it.
- The selector cuts a product according to the share of the rate carried by its first factor, as a bilinear Fourier multiplier whose symbol depends on the share of the frequency carried by the first factor (DispersiveHarmonicAnalysis §2.2); there are no norms here, the cuts are exact outside the band of the knife, and inside the band the selector is fixed by slope cuts on the spindle, not by the rates (PressureLawsAndTaggedPacketsPartVI §§2.7 and 2.8(b)). The comparison is not used.

## Exact supplier contracts

### From Mathlib

- `Fintype.sum_prod_type` (a sum over a product of finite types is an iterated sum), in 1.1(f) and 2.4(a).
- `Int.ceil`, for the number N of a mesh (1.2(b)).
- `Matrix.adjugate_mul` (adj(M)·M = det(M)·1 for a square matrix over a commutative ring), `Matrix.adjugate_fin_two` (the adjugate of a 2 × 2 matrix) and `Matrix.det_fin_two` (its determinant), in 3.6(b).
- `Filter.atTop` and `Filter.Eventually`, for "for all large n" in 3.8(a)–(b).
- `dotProduct` (v·s = v_0s_0 + v_1s_1 + v_2s_2 for real triples), in 3.6(a)–(b).
- `Real.exp` and the inverse of a field, with 0⁻¹ = 0.

### From Tau Ceti

No declaration is consumed.

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartV

- §2.3(a), (c): a tripods datum on a set of axes with three rays each, used here on the seven axes 0, …, 6; lines (i; r, r′) with −l, and compatible lines.
- §2.3(d): stages over a field K: a commutative K-algebra A, admissible sums Tot (unique, additive, kept by products and by the action), slices s_i (idempotent, with Tot((s_i x)_i, x)), and high cuts high(l, t) that keep admissible sums, commute with slices and with high cuts on compatible lines, and satisfy high(l, t)x + high(−l, −t)x = x.
- §2.3(e): ports (containing 0, closed under sums, negatives, admissible sums, slices and horizontal cuts), safe, All and ideal ports, Ge(r), Le(r), rates, positive elements, points, "lies on", Mark(l, a), Slope(l, a, x), rooted elements, and hues (ports that are All and ideals).
- §2.4(a)–(c): watches (K-algebra maps from signals whose values are positive and rooted), games with costed steps, Win and Get, integer signals of size c, Slope_w; live games (the compact move: Get(g, Slope(l, −e^(32g), x)) for integer x of size g ≥ 1); and the rules of Win and Get (weakening, bind with c + 1 ≤ a, both, batches of n ≤ e^(a−b) tasks).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartVI

- §1.2(b): A and {0} are All ports and ideals, and an ideal port is scalar.
- §1.3(a)–(e): Ge and Le are All and scalar with products of Ge and of Le; 1 has rate 0; a nonzero element has at most one rate, and slices, high cuts and products keep rates; s_p(1) = 0 at every point; the marker laws (safety for compatible lines, products, monotonicity, forks, the clash law) and, for x of rate r: x ∈ Mark(l, a) and t·r < a give high(l, t)x = x, and x ∈ Mark(−l, b) and −b < t·r give high(l, t)x = 0.
- §1.4(a)–(d): l forks meet(l, u), and away(l, u) forks −meet(l, u); slopes at a slice of rate r ≥ 0 for a rooted element, monotonicity of Slope, passage along forks, the high cut at a point inside and outside a slope; boxes keep rates and land in Mark(l, a·r) ∩ Mark(−l, −b·r); matching composes, a matched high cut or box gives slopes, and two matched high cuts give a matched box of the difference.
- §1.5(a)–(c), (f): maps linear for R (sums, differences, composites, multiplications, slices and high cuts); All ports are Hardy, and Mark(l, a) is Hardy off the spindle; forms and the form property f(x, y) ∈ V for Hardy P, Q, V with P·Q ⊆ V; the location of an input (a positive x with s_i x ≠ 0 and z ≠ 0 of rate r in every Ge(c) that contains s_i x put slice i at a rate a with 0 ≤ a ≤ r); all of it for seven axes with spindle 6 by (f).
- §1.6: Like_h (x − y lies on h) with its laws, and tracks T(k, r), each All and scalar, with T(0, 0) = A and T(j, a)·T(k, b) ⊆ T(j + k, a + b).
- §2.7(b)–(e): the selector select_(n,p) of a knife is a form whose values have rate r_p; it returns s_p(xy) for x of a rate above hi(r_p) and 0 for x of a rate below lo(r_p); and select_(n,p)(x, 1) = s_p(x) for positive x. Used for seven axes with spindle 6 (clause (e)), at the corner knife (0.9, 0.01) and, in 1.1(g), at every knife.
- §3.9(a)–(d): the size laws of integer signals (a difference of two signals of size a has size a + 1); one cut at budget g, of size 32g; a scatter at budget g, two signals of size 32g with takes at 0 and slopes e^(−32g); bins for monotone ticks on [a, b) with b − a ≤ e^g, of size 65g, at every watch with the two slope hypotheses.
- §3.13(a): cut words with length, "over axis i", act(u) and Reads_w; act(u) is linear for R, keeps All ports and rates, and for u over i maps Mark(l, a) into itself and commutes with high(l, t) and box(l, a, b) when l has another axis; reads chain and keep slopes on lines of other axes.

## References

- [OAI26RHE] OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, OpenAI Math Release preprint, December 19, 2026 edition (repository openai/math, folder preprints/The-Riemann-hypothesis-for-elliptic-curves-over-Q-and-their-symmetric-powers-December-19-2026, paper.pdf). Machine-written, not peer reviewed. Cited by printed numbers: Lemma 3.122 (p. 251); Definition 3.123 and the paragraph after it (p. 252); the paragraph "Three slots" (pp. 252–253); Definition 3.124 with the claim after it (p. 253).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI/NumberTheory, commit 25d68c0 (Lean 4 with Mathlib; machine-written, not refereed). Consulted as text for definitions and routes; the sections name the files and declarations under RankCircuits/Sharp/Gate: Triform.lean, Binning.lean, Preparation.lean, Separation.lean, Triangle.lean, Simplex.lean and Patch.lean.
- [Tre17] Sergei Treil, *Linear Algebra Done Wrong*, version of September 4, 2017, on the author's page at Brown University. Cited for the cofactor formula for the inverse and Cramer's rule: Chapter 3, Theorem 5.2 (pp. 92–93) and Corollary 5.3 (p. 93), and the inverse of a 2 × 2 matrix in §5.2 (pp. 93–94).
