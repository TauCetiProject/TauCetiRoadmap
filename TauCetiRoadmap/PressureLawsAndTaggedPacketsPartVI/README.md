# Roadmap: pressure laws and tagged packets, part VI

**Summary.** The programme this roadmap serves ends in three results that the formal assemblies of a machine-written collection of manuscripts and Lean proofs reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions); the rank of such a curve equals the order of its L-function at s = 1 (RankAndOrderOfVanishing); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). They rest on the packet estimates of the family PressureLawsAndTaggedPackets, whose gate step (stated in PressureLawsAndTaggedPacketsPartV) is proved through a calculus at the prime 2 that this part begins and PressureLawsAndTaggedPacketsPartVII, PressureLawsAndTaggedPacketsPartVIII, PressureLawsAndTaggedPacketsPartIX and PressureLawsAndTaggedPacketsPartX complete; this sixth part supplies the first piece of that calculus, the laws of one stage and the binary selector.

A *stage* over a field K is a commutative K-algebra on which a scene acts by projections onto cells, with admissible sums over *slices* and *high cuts* along the lines of tripod axes; a nonzero element may have a horizontal *rate*, and *markers* bound its slope along a line. The roadmap proves the calculus of a stage, builds on it the *binary selector* of a knife (t, η), with 0 < η < t and t + η < 1, and realises the selector as a move of a *live game*, whose moves cut integer signals at slopes for a cost.

Its headline theorems:
- *Locating a rate.* If some element of a slice is nonzero with horizontal frequencies between a and b, then some r with a ≤ r ≤ b is a rate of every element of that slice.
- *The three regimes of the selector.* For a knife (t, η) and a point of rate r, the selector of (x, y) is the product xy cut to the point when x lies strictly above (t + η)r in horizontal frequency, 0 when x lies strictly below (t − η)r, and in between a finite sum of slope cuts on the lines of one reserved axis, the *spindle*.
- *Recipes realise the selector.* If two positive elements are split by sign and binned in slope on the spindle, the sum over pairs of bins of the part of each product above the threshold of the pair realises the selector.
- *The selector move.* In a live game over a field K, for a mode z with fuel C, a knife (t, η), a real g ≥ 32 with e^(−g) ≤ η, and signals of widths a and b in z, one buys at cost e^(−g) a signal of width a + b + Cg that realises their selector at every watch.

The stages, games and the supply of digit expansions are those of PressureLawsAndTaggedPacketsPartV, whose modes and digit expansions of a number field this roadmap states for every field; cells and embeddings are those of PressureLawsAndTaggedPackets; Mathlib supplies the exponential, infima and filters. The later parts named above build ties, the triform, tokens and the proof of the gate step on these sections.

## How to read the build

Layer 1 below proves the calculus on one stage, Layer 2 defines the selector and proves that recipes of slope cuts realise it, and Layer 3 turns cuts, the selector and words of cuts into moves of a live game with bounds on cost and width.

- Layer 1, the calculus on one stage: half-spaces and ceilings (1.1), admissible sums and ports (1.2), rates, slabs and markers (1.3), lines, boxes, slopes and matching (1.4), forms and their double expansions (1.5), and hues and tracks (1.6).
- Layer 2, the binary selector: knives, the selector kernel and its three regimes (2.7), and recipes of scatters, bins and slope cuts that realise it (2.8).
- Layer 3, a live game: integer signals with one cut, a scatter and bins (3.9), the selector on small integer signals (3.10), widths and digits (3.11), fuel with the cut and the selector on signals of given width (3.12), and cut words (3.13).

## Conventions

- **Sources and status.**
  - OAI26RHE is the manuscript, cited by printed numbers. OAI26lib is its formal library at commit 25d68c0; its locators are paths under lean/OAI/NumberTheory/RankCircuits (Gate/ standing for Sharp/Gate/) followed by declaration names in plain type, which are the library's names, not Lean names of this roadmap. Both are machine-written and unrefereed. Nothing is built from the library: it is consulted as text, and "proved in the collection's Lean development" means that the library has a declaration with a closed term for the statement.
  - Every section carries a status. *T1*: the route written is complete from Mathlib, the cited sections of other roadmaps and earlier sections, with every inequality the route uses written out. *Definition*: a part without a theorem. *Cited*: a clause recalled from a supplier, with its section.
- **Numbering.** The other parts of the family cite this roadmap by a section number n from 1 to 13 and a clause letter. Here the minor id of every section is that number, and every clause keeps its letter:

  | Layer | Sections | Subjects |
  | --- | --- | --- |
  | 1 | 1.1–1.6 | half-spaces and ceilings; admissible sums and ports; rates, slabs and markers; lines, boxes, slopes and matching; forms and doubles; hues and tracks |
  | 2 | 2.7, 2.8 | knives and the selector kernel; recipes |
  | 3 | 3.9–3.13 | integer signals; the small selector; widths and digits; fuel and the selector move; cut words |

  A citation of section n, clause (x), of this roadmap in another part of the family means the section with minor id n and its clause (x). The clauses 1.5(f), 2.7(e), 2.8(d), 3.10(b) and 3.12(d) state the case of seven axes with spindle 6, and 3.12(b′) and 3.13(b′) state the cut and the reading for every g ≥ 1.
- **The parts of the family cited here.** PressureLawsAndTaggedPacketsPartV is cited at the ids of its sections, which follow the same rule: the sections that the family numbers §§3, 4, 6 and 8 of that part are its 2.3 (tripods, normals and stages), 2.4 (watches and games), 3.6 (radios, stations and steps) and 4.8 (the three premises), and every clause keeps its letter. PressureLawsAndTaggedPackets, the first part, is cited at its section ids (§1.1 for scenes, frames and cells) and for its Conventions (Arch K).
- **Fields.** In 1.1, K is a commutative ring; from 1.2 on, K is a field, as a stage requires. Arch K is the set of ring maps K → ℂ, as in PressureLawsAndTaggedPackets (Conventions), where K is a number field; the same definition is used for every field, and Arch K is empty when K has positive characteristic. Number fields enter only through the fuel supply 3.12(a).
- **Stages and actions.** A stage R over a field K is that of PressureLawsAndTaggedPacketsPartV §2.3(d): a scene S with a tripods datum T and line apartments a_l (PressureLawsAndTaggedPacketsPartV, Conventions), a commutative K-algebra A, an action of S on A by K-linear maps e_(G,U) (G a frame, U ⊆ M_G), an index set I, admissible sums Tot(f, x) for f : I → A, K-linear slices s_i (i ∈ I) and high cuts high(l, t). For a normal n = (G, v), cut_n(c) = e_(G,{k : ⟨v, k⟩ < c}); x is *below (n, c)* if c ≠ 0 and cut_n(c)x = x, and x *lies under the ceiling (n, c)* if it is below (n, d) for every d > c with d ≠ 0 (PressureLawsAndTaggedPacketsPartV §2.3(b)). h is the horizontal normal, and ±h are the horizontal normals. Cells of M_G are those of PressureLawsAndTaggedPackets §1.1: the half-space {⟨v, ·⟩ < c} with v ≠ 0 and c ≠ 0 is a cell, and the intersection of two cells is a cell. A *point* p = (i_p, r_p) has r_p > 0 and slice i_p at rate r_p, and s_p = s_(i_p).
- **Axes, lines and the spindle.** J is a fixed set of axes, every stage has tripods on J (PressureLawsAndTaggedPacketsPartV §2.3(a)), and every line is a line on J. Each axis has three rays 0, 1, 2, read mod 3. A line l = (α; r, r′) is an axis α ∈ J and two different rays; −l = (α; r′, r); lines are *compatible* when they are equal up to sign or have different axes (PressureLawsAndTaggedPacketsPartV §2.3(c)). Further, turn(l, u) is l for u = false and −l for u = true; base(α) = (α; 0, 1); and l *forks* m when they have the same axis and the same first ray. A *spindle* ι ∈ J is fixed; Hardy ports, blades, forms (1.5), the selector (2.7), recipes (2.8) and the moves of 3.10 and 3.12(c) depend on it, and nothing else does. The family uses the seven axes J = {0, …, 6} with ι = 6, the case of OAI26lib.
- **Markers in coordinates.** In the frame of the apartment a_l of l = (α; r, r′), a momentum is (k₁, k₂), with k₁ horizontal and k₂ the coordinate along a_l, positive toward ray r. tilt_l(t) has vector (t, 1), so high(l, t)x lies under the ceiling (tilt_l(t), 0), which reads t·k₁ + k₂ ≤ 0, and Mark(l, a) = cap(tilt_l(0), −a) reads k₂ ≤ −a. Measured toward the second ray r′, Slope(l, a, x) says that every point slice of x has slope at least a. Witness: if x has rate 2 and lies in Mark(l, 3), then high(l, 1)x = x, as 1·2 < 3, and high(−l, −1)x = 0, as x ∈ Mark(−(−l), 3) and −3 < (−1)·2 (1.3(e)); the two add up to x, as the split high(l, 1) + high(−l, −1) = id of the stage requires.
- **Letters.** p is a point; q is the size parameter of 3.10. η is the tolerance of a knife; hues are written χ, since h is the horizontal normal. The operators below(c) and above(c) of 1.3 take one real; the predicate "below (n, c)" always names a normal. In Layer 1, n and m are normals and b, c, d, t are reals; in Layers 2 and 3, n and N are natural numbers and d is a knife. α is an axis and i, j are slice indices; u, v are Booleans.
- **Junk values.** under(n, 0) is all of A (1.2), so Lt(0) = Gt(0) = A (1.3), while no element is below (n, 0).
- **Words with other meanings.** gate(u, v, k, j) of 2.7 is a bilinear map, not the Gates of PressureLawsAndTaggedPackets §2.10. A hue (a port) is not the condition Hue_K(c) of PressureLawsAndTaggedPackets §5.1. A track is the family of ports of 1.6. The stages here are not the stages of a CW tower in Tau Ceti. OAI26lib calls both the cut words of 3.13 and the relation of 2.7 "Cuts"; here the relation is Cuts_d and the words are cut words.

## Layer 1: the calculus on one stage

This layer proves the laws of half-spaces and ceilings, of the ports and rates of a stage, of markers and boxes of slopes, of bilinear forms and their double expansions over pairs of slices, and of hues and tracks.

### 1.1 Half-spaces and ceilings

Let K be a commutative ring, S a scene with tripods on J, and A a commutative K-algebra with an action of S (PressureLawsAndTaggedPacketsPartV §2.3(b)); n, m are normals, b, c, d, t reals and x, y ∈ A.

**(a) Splitting and commuting (cited).** For c ≠ 0, cut_n(c)x + cut_(−n)(−c)x = x and cut_n(c)x is below (n, c). Equivalent normals have equal cuts at every c ≠ 0. For normals n, m of one frame G and c, d ≠ 0, cut_n(c) and cut_m(d) commute, and cut_n(c) commutes with e_(G,U) for every cell U of M_G. Cuts of compatible normals at nonzero bounds commute. The horizontal normals are compatible with every normal, and cut_(±h)(c), c ≠ 0, commutes with e_(G,U) for every frame G and every cell U of M_G. These are PressureLawsAndTaggedPacketsPartV §2.3(b) and §2.3(f)(i)–(iii).

**(b) Below.** Let x be below (n, c). Then x is below (m, c) for every normal m with the same site as n; x is below (n, d) for every d ≥ c with d ≠ 0; cut_(−n)(−c)x = 0; and f(x) is below (n, c) for every map f : A → A commuting with cut_n(c).
- *Clash.* If x is below (n, c) and below (−n, d) with c + d ≤ 0, then x = 0.
- *Products.* If x is below (n, c), y is below (n, d), c + d ≤ b and b ≠ 0, then xy is below (n, b).
- *Change of direction.* Let v, w, z ∈ M_G be nonzero. If x is below ((G, v), c) and below ((G, w), d), b ≠ 0, and ⟨z, k⟩ < b for every k ∈ M_G with ⟨v, k⟩ < c and ⟨w, k⟩ < d, then x is below ((G, z), b).

**(c) Ceilings.** An element below (n, c) lies under the ceiling (n, c). If x lies under (n, c), it lies under (n, d) for every d ≥ c and under (m, c) for every m with the same site as n. 1 lies under (n, 0).
- *Clash.* If x lies under (n, c) and under (−n, d) with c + d < 0, then x = 0.
- *Products.* If x lies under (n, c) and y under (n, d), then xy lies under (n, c + d).
- *Mixing.* Let v, w, z ∈ M_G be nonzero and t ≥ 0 with ⟨z, k⟩ = ⟨v, k⟩ + t⟨w, k⟩ for every k ∈ M_G. If x lies under ((G, v), c) and under ((G, w), d), then x lies under ((G, z), c + td).

**(d) Tilts.** For compatible lines l, m and all reals t, u, the normals tilt_l(t) and tilt_m(u) are compatible; tilt_(−l)(t) is equivalent to −tilt_l(−t); and for l = (α; r, r′), tilt_l(t) has site (t, ray(α, r)) and −tilt_l(t) has site (−t, ray(α, r′)) (cited: PressureLawsAndTaggedPacketsPartV §2.3(f)(iv)). Consequently, if l forks m, then tilt_l(t) and tilt_m(t) have the same site for every t, and an element below, or under the ceiling, (tilt_l(t), c) is below, or under, (tilt_m(t), c).

**(e) Tilting at a rate.** If x lies under the ceilings (h, t) and (−h, −t) and under (tilt_l(c), b), then x lies under (tilt_l(d), b + (d − c)t) for every real d.

Route.
- (b) Transfer to m: the half-spaces of n and m at c are cut in tandem, their sites being equal, so the one-sided tandem law of the action applies. Monotonicity: {⟨v, ·⟩ < c} ⊆ {⟨v, ·⟩ < d}, and composition on cells. The opposite cut vanishes by the split of (a). Maps commuting with the cut: f(x) = f(cut_n(c)x) = cut_n(c)f(x). Clash: d ≤ −c and −c ≠ 0, so x is below (−n, −c) by monotonicity, while cut_(−n)(−c)x = 0; hence x = 0. Products: the product law of the action with {⟨v, ·⟩ < c} + {⟨v, ·⟩ < d} ⊆ {⟨v, ·⟩ < b}. Change of direction: x = e_(G,U∩V)x for the two half-spaces U, V (composition on cells), and e_(G,W)e_(G,U∩V) = e_(G,U∩V) since U ∩ V ⊆ W = {⟨z, ·⟩ < b}.
- (c) Between two reals c < d there is a nonzero real (two applications of Mathlib `exists_between`). Clash: choose t ≠ 0 with c < t < −d; x is below (n, t) and below (−n, −t), and t + (−t) = 0, so (b) gives x = 0. Products: for b > c + d with b ≠ 0 choose nonzero t ∈ (c, b − d) and nonzero s ∈ (d, b − t); then t + s < b and (b) applies. Unit: 0 lies in {⟨v, ·⟩ < d} for d > 0, and the unit law of the action gives cut_n(d)1 = 1. Mixing: given b > c + td with b ≠ 0, choose a nonzero a ∈ (c, b − td) and a nonzero s with d < s < (b − a + d)/(t + 1); the interval is not empty because td < b − a, and (t + 1)s < b − a + d < b − a + s gives ts < b − a. Then ⟨v, k⟩ < a and ⟨w, k⟩ < s give ⟨z, k⟩ < a + ts < b, and the change of direction of (b) applies.
- (d) If l forks m, both have the axis α and the first ray r, so both tilts have the site (t, ray(α, r)); then (b) and (c) transfer.
- (e) In the frame of a_l, (d, 1) = (c, 1) + (d − c)(1, 0), and the horizontal normal of that frame has the site of h (PressureLawsAndTaggedPacketsPartV §2.3(b)), so the ceilings (±h, ±t) pass to it by (c). For d ≥ c apply the mixing of (c) with the ceiling (h, t) and coefficient d − c ≥ 0. For d < c write (d, 1) = (c, 1) + (c − d)(−1, 0) and apply it with the ceiling (−h, −t) and coefficient c − d, which gives the bound b + (c − d)(−t) = b + (d − c)t.

*Needs:* PressureLawsAndTaggedPackets §1.1; PressureLawsAndTaggedPacketsPartV 2.3; Mathlib `exists_between`.

Locators: OAI26lib Gate/Planes.lean (for (a): Normal.split, Normal.Same.cut_eq, Normal.comm, Normal.comm_cell, Normal.Compatible.comm, Normal.Horizontal.comm; for (b): Below, Below.map, Below.cross, Below.mono, Below.zero_cut, Below.zero, Below.mul, Below.mix; for (c): Ceiling, Below.closure, nonzero_between, Ceiling.mono, Ceiling.zero, Ceiling.one, Ceiling.cross, Ceiling.mul, Ceiling.mix; for (d): Line.site, Line.site_neg, Line.tilt_flip, Line.Compatible.tilt, Line.Fork.site; for (e): Ceiling.tilt) and Spectrum/Action.lean (Action, Action.cross_eq). The manuscript's frames of tripod lines and its comparison of ranges when one line of a frame is changed are OAI26RHE, Definition 3.114 and the paragraphs after it (3.6.3, p. 244).

*Status:* (a) and the first sentence of (d) cited; the rest T1.

**Checks.**
- *The point action.* For any scene S, A = K with e_(G,U) the identity when 0 ∈ U and 0 otherwise is an action: in the cut law exactly one half of a cut of a cell containing 0 contains 0, because the bound is nonzero; in the product law, nonzero factors force 0 ∈ U and 0 ∈ V, hence 0 = 0 + 0 ∈ W; the tandem law holds because a tandem cut contains 0 exactly when all its bounds are positive. A nonzero x is below (n, c) exactly when c > 0 and lies under the ceiling (n, c) exactly when c ≥ 0.
- *The clash of ceilings is strict.* In the point action over a nonzero K, 1 lies under (n, 0) and under (−n, 0), with c + d = 0, and 1 ≠ 0. So the clash of (c) needs c + d < 0, while the clash of (b) may take c + d ≤ 0: below (n, c) and below (−n, −c) ask for supports in the disjoint open half-spaces ⟨v, k⟩ < c and ⟨v, k⟩ > c.
- *Mixing needs t ≥ 0.* In the point action over a nonzero K, for nonzero v ≠ w in M_G, 1 lies under ((G, v), 0) and under ((G, w), 1), but not under ((G, v − w), 0 + (−1)·1) = ((G, v − w), −1), since −1 < 0. So the mixing of (c) fails for t = −1.
- *Forks give one site, not equivalence.* For l = (α; 0, 1) and m = (α; 0, 2), tilt_l(t) and tilt_m(t) have the site (t, ray(α, 0)), while −tilt_l(t) and −tilt_m(t) have the sites (−t, ray(α, 1)) and (−t, ray(α, 2)). Forks transfer "below" and ceilings, which see one site, and (a) gives equal cuts only for equivalent normals.

### 1.2 Admissible sums and ports

Let R be a stage over a field K. A port P is *scalar* if cx ∈ P for every x ∈ P and c ∈ K. For ports P, Q, V, P·Q ⊆ V means xy ∈ V for every x ∈ P and y ∈ Q. Ports are preordered by inclusion, with greatest element ⊤ = A and least element ⊥ = {0}. For a normal n and c ∈ ℝ, under(n, c) is the set of x ∈ A with cut_n(c)x = x if c ≠ 0; so under(n, 0) = A. cap(n, c) is the set of elements under the ceiling (n, c) (PressureLawsAndTaggedPacketsPartV §2.3(e)).

**(a) Admissible sums.** If Tot(f, x), Tot(g, y) and f(i) = g(i) for every i, then x = y. If Tot(f, x) and Tot(g, y), then Tot(−f, −x), Tot(f − g, x − y), Tot(cf, cx) for c ∈ K, Tot(f·z, x·z) and Tot(z·f, z·x) for z ∈ A, Tot(s_j ∘ f, s_j x) for every j, Tot(high(l, t) ∘ f, high(l, t)x) for every line l and real t, and Tot(e_(G,U) ∘ f, e_(G,U)x) for every frame G and U ⊆ M_G. For a finite set s and Tot(f_j, x_j) for every j ∈ s, Tot(Σ_(j∈s) f_j, Σ_(j∈s) x_j).

**(b) Ports.** A port contains every finite sum of its members. A port containing s_i x for every i contains x. A port safe for l is safe for −l. An ideal port is scalar. ⊤ and ⊥ are All and ideals. The intersection of any family of ports is a port (the meet; for the empty family it is ⊤).

**(c) Under and cap.** under(n, c) is a scalar port whose members, for c ≠ 0, are the elements below (n, c); for c, d ≠ 0, under(n, c)·under(n, d) ⊆ under(n, c + d). cap(n, c), a port by PressureLawsAndTaggedPacketsPartV §2.3(e), is scalar, and cap(n, c)·cap(n, d) ⊆ cap(n, c + d) for all c, d. Both are safe for a line m when tilt_m(t) is compatible with n for every t, and both are All when n is horizontal.

Route.
- (a) Uniqueness is the uniqueness of admissible sums of the stage. Negatives and scalars are products by −1 and by the image of c ∈ K; products on the left follow from products on the right by commutativity; slices, high cuts and the e_(G,U) keep admissible sums by the laws of the stage; finite sums by induction on s with Mathlib `Finset.sum_insert`, starting from Tot(0, 0).
- (b) A port is closed under admissible sums, and Tot((s_i x)_i, x). For safety, high(−l, t)x = x − high(l, −t)x by the split of high cuts. Ideal to scalar: cx = x·c, with c read in A. The meet is checked memberwise.
- (c) For under(n, c), each closure law of a port (for cap(n, c) they are PressureLawsAndTaggedPacketsPartV §2.3(e)): cut_n(c) is K-linear, which also makes both ports scalar; it keeps admissible sums, so a sum of members is a member by uniqueness; it commutes with the slices, which commute with projections to cells, and with horizontal cuts (1.1(a)). Products by 1.1(b) and 1.1(c). Safety by the law of the stage that high(m, t) commutes with cut_n(c) when tilt_m(t) is compatible with n; for n horizontal every tilt is compatible with n (1.1(a)).

*Needs:* 1.1; PressureLawsAndTaggedPacketsPartV 2.3; Mathlib `Finset.sum_insert`.

Locators: OAI26lib Gate/Stage.lean (Stage, Tot.eq_of, Tot.neg, Tot.sub, Tot.smul, Tot.left, Tot.right, Tot.sum, Tot.slice, Tot.high, Tot.cell, Port, Port.Scalar, Port.Product, Port.sum, Port.of_slice, Port.Safe.neg, Port.Ideal.scalar, Port.top_all, Port.top_ideal, Port.bot_all, Port.bot_ideal, Port.meet, under, under_iff, under_prod, under_scalar, under_safe, under_all, cap, cap_prod, cap_scalar, cap_safe, cap_all).

*Status:* definitions and T1.

**Checks.**
- *The value at 0.* under(n, 0) = A, so the product law of (c) holds trivially when c + d = 0; it is stated for c, d ≠ 0 because for such c, under(n, c) is the set of elements below (n, c), and 1.1(b) applies.
- *Scalar is a condition.* In the point stage over ℚ (Examples), ℤ ⊂ ℚ contains 0 and is closed under sums, negatives, admissible sums, slices and horizontal cuts (which act as the identity or 0), so it is a port; it is not scalar (1/2·1 ∉ ℤ), hence not an ideal, since by (b) every ideal port is scalar.

### 1.3 Rates, slabs and markers

Let R be a stage over K. The operators below(c) = cut_h(c) and above(c) = cut_(−h)(−c); the ports Lt(c) = under(h, c) and Gt(c) = under(−h, −c); and slab(a, b) = above(a) ∘ below(b).

**(a) Horizontal bounds.** Lt(c), Gt(c), Le(c) and Ge(c) are All and scalar. For c, d ≠ 0, Lt(c)·Lt(d) ⊆ Lt(c + d) and Gt(c)·Gt(d) ⊆ Gt(c + d); for all c, d, Le(c)·Le(d) ⊆ Le(c + d) and Ge(c)·Ge(d) ⊆ Ge(c + d), and the product of two positive elements is positive; 1 has rate 0. For c ≠ 0:
- below(c)x + above(c)x = x, with below(c)x ∈ Lt(c) and above(c)x ∈ Gt(c);
- s_i commutes with below(c) and above(c), and with slab(a, b) for a, b ≠ 0, and every port is closed under below(c), above(c) and slab(a, b) for a, b ≠ 0;
- x ∈ Lt(c) gives below(c)x = x and above(c)x = 0, and x ∈ Gt(c) gives above(c)x = x and below(c)x = 0;
- Lt(c) ⊆ Le(c) and Gt(c) ⊆ Ge(c).

For all c < d, Le(c) ⊆ Lt(d) and Ge(d) ⊆ Gt(c); for c ≤ d, Le(c) ⊆ Le(d) and Ge(d) ⊆ Ge(c); for d < c, Ge(c) ∩ Le(d) = {0}, so a nonzero element of Ge(c) ∩ Le(d) has c ≤ d.

**(b) Rates.** A nonzero element has at most one rate. If x has rate r, so have every s_i x and every high(l, t)x. If x has rate r and y rate s, then xy has rate r + s.

**(c) Locating a rate.** Let a, b be reals and i a slice. Suppose that every c with s_i x ∈ Le(c) for all x satisfies a ≤ c, and every c with s_i x ∈ Ge(c) for all x satisfies c ≤ b. Then slice i is at some rate r with a ≤ r ≤ b. In particular, if some s_i x is nonzero and lies in Ge(a) ∩ Le(b), then slice i is at a rate in [a, b].

**(d) Slabs and points.** slab(a, b)x ∈ Gt(a), and slab(a, b)x ∈ Lt(b) if a ≠ 0. If x has rate r, a < r < b and a, b ≠ 0, then slab(a, b)x = x. Let a, b ≠ 0 and P a port: if P contains s_i x for every slice i at a rate r with a ≤ r ≤ b, then P contains slab(a, b)x; if P contains slab(a, b)x and slice i is at a rate r with a < r < b, then P contains s_i x. s_p(1) = 0 at every point p. For "lies on": if x lies on P, then slab(a, b)x ∈ P for all a, b > 0; 0 and 1 lie on every port; elements lying on P are closed under sums, negatives, differences and finite sums, and under multiplication by elements of K if P is scalar; x ∈ P implies that x lies on P; and if slab(a, b)x ∈ P for all 0 < a < b, then x lies on P.

**(e) Markers.** Mark(l, a) is scalar and safe for every line compatible with l. Mark(l, a)·Mark(l, b) ⊆ Mark(l, a + b); Mark(l, b) ⊆ Mark(l, a) for a ≤ b; Mark(l, a) ⊆ Mark(m, a) if l forks m; an element of Mark(l, a) ∩ Mark(−l, b) with a + b > 0 is 0. Let x have rate r. If x lies under the ceiling (tilt_l(t), 0), then x ∈ Mark(l, t·r); hence high(l, t)x ∈ Mark(l, t·r). If x ∈ Mark(l, a) and t·r < a, then high(l, t)x = x. If x ∈ Mark(−l, b) and −b < t·r, then high(l, t)x = 0.

Route.
- (a) 1.2(c) for the horizontal normals. The split and the commuting laws from 1.1(a) and the law of the stage that slices commute with projections to cells. 1 lies under the ceilings (h, 0) and (−h, 0) by 1.1(c). The inclusions from 1.1(b)–(c); for Le(c) ⊆ Lt(d), the ceiling at the bound d > c. For d < c, an element of Le(d) ∩ Ge(c) lies under (h, d) and (−h, −c) with d − c < 0, so it is 0 by 1.1(c).
- (b) Two rates r, s of x ≠ 0 give r ≤ s and s ≤ r by (a). Ge(r) and Le(r) are All ports. Products by (a).
- (c) Let S = {c : s_i x ∈ Le(c) for all x}. For c ≠ 0 the slice decides c (PressureLawsAndTaggedPacketsPartV §2.3(d)), and an element below a horizontal normal lies under its ceiling, so c ∈ S or s_i x ∈ Ge(c) for all x. The real abs(b) + 1 is nonzero and lies in S: otherwise every s_i x lies in Ge(abs(b) + 1), and the second hypothesis gives abs(b) + 1 ≤ b. S is bounded below by a, so r = sInf S exists (Mathlib `sInf`). Every s_i x lies in Le(r): for d > r with d ≠ 0 some c ∈ S has c < d (Mathlib `exists_lt_of_csInf_lt`). Every s_i x lies in Ge(r): for d > −r with d ≠ 0 choose c ≠ 0 with −d < c < r (1.1(c)); then c ∉ S (Mathlib `csInf_le`), so s_i x ∈ Ge(c), which lies below (−h, d) as d > −c. So slice i is at rate r; a ≤ r by the first hypothesis applied to r ∈ S, and r ≤ b by the second. For the second sentence: if every s_i x′ lies in Le(c), then s_i x ∈ Ge(a) ∩ Le(c) gives a ≤ c by (a); dually c ≤ b.
- (d) By (a). For the slab criterion, P contains slab(a, b)x as the admissible sum of its slices: a nonzero s_i slab(a, b)x lies in Gt(a) ⊆ Ge(a) and in Lt(b) ⊆ Le(b), so slice i is at a rate r ∈ [a, b] by (c), and s_i slab(a, b)x = slab(a, b)s_i x ∈ P. The converse by commuting s_i with the slab. s_p(1) has rate 0 and rate r_p > 0, so it is 0 by (a). For the last clause choose 0 < a < r_p < b at a point p.
- (e) Mark(l, a) = cap(tilt_l(0), −a): 1.2(c) with 1.1(d). Products and inclusions by 1.1(c); forks by 1.1(d). Clash: by 1.1(d) an element of Mark(−l, b) lies under (−tilt_l(0), −b), and −a − b < 0, so 1.1(c) gives 0. The tilt is 1.1(e) with c = t and d = 0, giving the bound 0 + (0 − t)r. high(l, t)x has rate r by (b) and lies under (tilt_l(t), 0) by the law of the stage. For the last two: high(−l, −t)x ∈ Mark(l, a), as Mark(l, a) is safe for −l, and high(−l, −t)x ∈ Mark(−l, −t·r), with a − t·r > 0, so it is 0 and high(l, t)x = x by the split of high cuts; and high(l, t)x ∈ Mark(l, t·r) ∩ Mark(−l, b), with t·r + b > 0.

*Needs:* 1.1, 1.2; PressureLawsAndTaggedPacketsPartV 2.3; Mathlib `sInf`, `csInf_le`, `exists_lt_of_csInf_lt`.

Locators: OAI26lib Gate/Rates.lean (below, above, Lt, Gt, Le, Ge, Rate, At, Pos, split, lt_all, gt_all, le_all, ge_all, lt_prod, gt_prod, le_prod, ge_prod, pos_prod, rate_one, below_lt, above_gt, slice_below, slice_above, Port.ok.below_eq, Port.ok.above_zero, Port.ok.le, Port.ok.lt, Port.ok.conflict, Port.ok.gap, Rate.unique, Rate.slice, Rate.high, Rate.mul, locate, bounded_slice, slab, slab_gt, slab_lt, slice_slab, Rate.slab_eq, Port.slab, Port.ok.of_slab, Point, Point.one, Port.On and its laws, Port.on_of_slab, Mark, mark_safe, mark_scalar, mark_prod, Port.ok.lower, Port.ok.fork, Port.ok.clash, Rate.untilt, Rate.mark_high, Rate.high_eq, Rate.high_zero). The manuscript gives each grid cell ("micro") a frequency and a slope as limits (OAI26RHE, 3.6.3, the paragraph "Frequency and slope on a fine grid", p. 245); here a slice need not have a rate, and slopes are closed bounds.

*Status:* definitions and T1.

**Checks.**
- *Lt(c) ⊆ Le(c) needs c ≠ 0.* Lt(0) = A by the value at 0, while a nonzero element of rate r > 0 does not lie in Le(0), since Ge(r) ∩ Le(0) = {0} by (a) (0 < r).
- *"Lies on" is not membership.* 1 lies on the port {0}, as s_p(1) = 0 at every point by (d), although 1 ∉ {0} in a nonzero A.
- *Locating at rate 0.* In the point stage (Examples) the one slice has s(1) = 1 ≠ 0 in Ge(0) ∩ Le(0), and (c) places it at rate 0 with a = b = 0; every nonzero element there has rate 0 and no other, as (b) requires.
- *The marker witness* of the Conventions: for x of rate 2 in Mark(l, 3), the two cut laws of (e) give high(l, 1)x = x and high(−l, −1)x = 0, which agrees with the split. The opposite orientation, in which high(l, t) kept the slopes below t, would give high(l, 1)x = 0 and is excluded by the law "x ∈ Mark(l, a) and t·r < a give high(l, t)x = x".

### 1.4 Lines, boxes, slopes and matching

For a line l = (α; r, r′): other(l) = (α; r + 1, r + 2); away(l, u) = turn(other(l), u); meet(l, u) = (α; r, r″) with r″ the first ray of away(l, u). For a stage R: box(l, a, b) = high(l, a) − high(l, b). For f : A → A, Matches(f, x, y) means s_p y = f(s_p x) at every point p.

**(a) Forks.** l forks meet(l, u), and away(l, u) forks −meet(l, u), for both u.

**(b) Slopes.** If x is rooted, Slope(l, a, x) holds and slice i is at a rate r ≥ 0, then s_i x ∈ Mark(l, a·r). Slope(l, b, x) and a ≤ b give Slope(l, a, x). Slope(l, a, x) and l forks m give Slope(m, a, x). Slope(l, a, ·) holds for 0 and is closed under sums and differences. If Slope(l, a, x) and t < a, then high(l, t)(s_p x) = s_p x at every point p; if Slope(−l, a, x) and −a < t, then high(l, t)(s_p x) = 0 at every point p.

**(c) Boxes.** box(l, a, b) = box(−l, −b, −a). A port safe for l is closed under box(l, a, b). box(l, a, b) keeps rates. If x has rate r ≥ 0 and a ≤ b, then box(l, a, b)x ∈ Mark(l, a·r) ∩ Mark(−l, −b·r).

**(d) Matching.** Matches(f, x, y) and Matches(g, y, z) give Matches(g ∘ f, x, z). Matches(high(l, a), x, y) gives Slope(l, a, y). Matches(box(l, a, b), x, y) with a ≤ b gives Slope(l, a, y) and Slope(−l, −b, y). Matches(high(l, a), x, y) and Matches(high(l, b), x, z) give Matches(box(l, a, b), x, y − z). Slope(l, a, x) and t < a give Matches(high(l, t), x, x); Slope(−l, a, x) and −a < t give Matches(high(l, t), x, 0).
- *Separation of slopes.* If Slope(l, a, x), Slope(−l, b, y) and −b < t < a, then Matches(high(l, t), x + y, x).

Route.
- (a) meet(l, u) has the axis and the first ray of l. −meet(l, u) has first ray r″, the first ray of away(l, u), which differs from r because r ≠ r + 1 and r ≠ r + 2 mod 3.
- (b) At rate 0 by rootedness; at a rate r > 0, (i, r) is a point. a·r ≤ b·r for r > 0 and 1.3(e) give monotonicity; forks and sums by 1.3(e). The last two clauses are 1.3(e) at the point p, as t·r_p < a·r_p and −a·r_p < t·r_p.
- (c) The split of high cuts twice: box(−l, −b, −a)x = (x − high(l, b)x) − (x − high(l, a)x). Closure and rates by 1.3(a)–(b). For x of rate r ≥ 0: high(l, a)x ∈ Mark(l, a·r) and high(l, b)x ∈ Mark(l, b·r) ⊆ Mark(l, a·r), since a·r ≤ b·r (1.3(e)); the second marker by the flip.
- (d) Pointwise from (b), (c) and 1.3(e). The separation by linearity of high(l, t) and (b).

*Needs:* 1.1, 1.2, 1.3; PressureLawsAndTaggedPacketsPartV 2.3.

Locators: OAI26lib Gate/Boxes.lean (Line.turn, Line.other, Line.away, Line.meet, Line.fork_meet, Line.fork_away, Slope, Rooted, Slope.slice, Slope.lower, Slope.fork, Slope.zero, Slope.add, Slope.sub, Slope.high_eq, Slope.high_zero, box, box_flip, Port.ok.box, Rate.box, Rate.box_lo, Rate.box_hi, Matches, Matches.trans, Matches.slope, Matches.low, Matches.upper, Matches.diff, Slope.all, Slope.none, matches_split). The manuscript's bins and sign choices use a line through the other two branches to obtain a slope of known sign (OAI26RHE, 3.6.3, the paragraph "Binning and sign choices", pp. 245–246); here that is other, away and meet with the forks of (a).

*Status:* definitions and T1.

**Checks.**
- *Forks, computed.* For l = (α; 0, 1): other(l) = (α; 1, 2); away(l, false) = (α; 1, 2) and away(l, true) = (α; 2, 1); meet(l, false) = (α; 0, 1) and meet(l, true) = (α; 0, 2), both forked by l; −meet(l, false) = (α; 1, 0) is forked by away(l, false), and −meet(l, true) = (α; 2, 0) by away(l, true).
- *A box needs a ≤ b.* box(l, a, a) = 0. Let b < c < a, r > 0, and let x ≠ 0 have rate r and lie in Mark(l, c·r) ∩ Mark(−l, −c·r), an element of slope exactly c wherever a stage has one. The two cut laws of 1.3(e) give high(l, b)x = x, as b·r < c·r, and high(l, a)x = 0, as c·r < a·r; so box(l, a, b)x = −x ≠ 0. The marker clause of (c) taken with its bounds in the wrong order would put box(l, a, b)x in Mark(l, a·r) ∩ Mark(−l, −b·r), which is {0} by the clash of 1.3(e), as (a − b)·r > 0; so that version fails at x. The clause as stated, applied to box(l, b, a), puts box(l, b, a)x = x, and with it box(l, a, b)x = −x (markers being scalar), in Mark(l, b·r) ∩ Mark(−l, −a·r), as the monotonicity of markers confirms. The point stage of the Examples has no element of positive rate, and cannot tell the two versions apart.
- *Separation needs room.* With Slope(l, a, x) and Slope(−l, b, y), a threshold t with −b < t < a exists exactly when a + b > 0; at a = 1, b = 1 and t = 0, high(l, 0) keeps x and kills y.

### 1.5 Linear maps, blades, forms and doubles

Let R be a stage over K. A map f : A → A is *linear for R* if it is additive, K-homogeneous and keeps admissible sums: Tot(g, x) gives Tot(f ∘ g, f(x)). A port is *Hardy* if it is safe for every line on the spindle axis ι. A *blade* is a map linear for R that maps every Hardy port into itself. A *form* is a map f : A × A → A, linear for R in each variable, such that f(x, y) ∈ V whenever x ∈ P, y ∈ Q, P, Q and V are Hardy ports and P·Q ⊆ V. *Join(i, j, a, b, r)* means that slices i and j are at rates a and b, with a ≥ 0, b ≥ 0 and a + b = r. For F : I × I → A, *Double(r, F, x)* means that some g : I → A has Tot(g, x) and Tot(F(i, ·), g_i) for every i, and F(i, j) = 0 for every pair (i, j) for which Join(i, j, a, b, r) holds for no a, b.

**(a) Linear maps and blades.** The identity, composites, the zero map, sums and differences of maps linear for R, x ↦ xy, x ↦ yx, high(l, t), s_i and e_(G,U) for every frame G and U ⊆ M_G, hence below(c), above(c) and slab(a, b) for all reals, are linear for R. Every All port is Hardy, and Mark(l, a) is Hardy when the axis of l is not ι. The identity, differences and composites of blades, s_i, above(c) and below(c) for c ≠ 0, slab(a, b) for a, b ≠ 0, and high(l, t) and box(l, a, b) for l on the axis ι are blades.

**(b) Forms.** The zero map, multiplication (x, y) ↦ xy, the flip (x, y) ↦ f(y, x) of a form f, sums, differences and finite sums of forms, f(g(x), h(y)) for a form f and blades g, h, and g(f(x, y)) for a form f and a blade g are forms. For a form f:
- Tot((f(s_i x, y))_i, f(x, y)) and Tot((f(x, s_j y))_j, f(x, y));
- x ∈ Ge(a) and y ∈ Ge(b) give f(x, y) ∈ Ge(a + b), likewise for Le; f(x, y) is positive for positive x, y; if x has rate a and y rate b, f(x, y) has rate a + b;
- for l off the axis ι, x ∈ Mark(l, a) and y ∈ Mark(l, b) give f(x, y) ∈ Mark(l, a + b).

**(c) Joins.** *Location of an input:* if x is positive, s_i x ≠ 0, z ≠ 0 has rate r, and z ∈ Ge(c) for every c with s_i x ∈ Ge(c), then slice i is at some rate a with 0 ≤ a ≤ r; in particular at a rate a ≥ 0. If f is a form, x and y are positive, and f(s_i x, s_j y) is nonzero of rate r, then Join(i, j, a, b, r) for some a, b.

**(d) Doubles.** If f is a form all of whose values have rate r and x, y are positive, then Double(r, (i, j) ↦ f(s_i x, s_j y), f(x, y)). If Double(r, F, x), Double(r, G, y) and F(i, j) = G(i, j) whenever Join(i, j, a, b, r) for some a, b, then x = y. If Double(r, F, x) and a port P contains F(i, j) for every such joined pair, then x ∈ P. Double(r, F, x) and Double(r, G, y) give Double(r, F − G, x − y), and a finite family of doubles at r gives the double of the sums.

**(e) Hues.** For a hue χ and positive x, y lying on χ, xy lies on χ.

**(f) Seven axes.** For J = {0, …, 6} and ι = 6, the spindle of OAI26lib, (a)–(e) hold as stated; this is the case the gate calculus of the family uses.

Route.
- (a) The laws of the stage: high cuts and slices keep admissible sums, and products and the e_(G,U) keep them by 1.2(a); the e_(G,U) are K-linear (Conventions), below(c) and above(c) are e_(G,U) in the frame of h, and slab(a, b) is their composite. Ports are closed under s_i, above, below, slab (1.3(a)), high(l, t) when safe for l, and box(l, a, b) (1.4(c)). Mark(l, a) is safe for every line of another axis (1.3(e)).
- (b) The closure laws follow from (a). The expansions are linearity in one variable applied to Tot((s_i x)_i, x). Ge(a), Ge(b) and Ge(a + b) are All, hence Hardy, with Ge(a)·Ge(b) ⊆ Ge(a + b) (1.3(a)); likewise Le and, off the axis ι, Mark (1.3(e)).
- (c) Location: apply 1.3(c) to slice i with the bounds 0 and r. If s_i x′ ∈ Le(c) for all x′, the nonzero s_i x lies in Ge(0) ∩ Le(c) (slices of positive elements are positive), so 0 ≤ c. If s_i x′ ∈ Ge(c) for all x′, then z ∈ Ge(c) by hypothesis, while z ∈ Le(r) and z ≠ 0, so c ≤ r. Hence slice i is at a rate a with 0 ≤ a ≤ r. Joins: put z = f(s_i x, s_j y). Then s_i x ≠ 0, since f(0, ·) = 0, and s_i x ∈ Ge(c) gives z ∈ Ge(c) by (b), as s_j y ∈ Ge(0); so slice i is at a rate a ≥ 0, and likewise slice j at a rate b ≥ 0; z has rate a + b by (b), and a + b = r by 1.3(b).
- (d) The two expansions of (b), with (c) for the vanishing off joined pairs. Equality by uniqueness of admissible sums, twice, the terms off joined pairs being 0 on both sides. Membership by closure of P under admissible sums. Differences and sums by 1.2(a).
- (e) At a point p, s_p(xy) is a double at r_p for the form (x, y) ↦ s_p(xy), by (b) and (d). On a joined pair (i, j) with rates (a, b): if a > 0, then (i, a) is a point, s_i x ∈ χ, and s_i x·s_j y ∈ χ as χ is an ideal; if a = 0, then b = r_p > 0, s_j y ∈ χ, and the product lies in χ. χ is closed under s_p, so (d) puts s_p(xy) in χ.
- (f) The routes use only lines on one axis ι.

*Needs:* 1.2, 1.3, 1.4; PressureLawsAndTaggedPacketsPartV 2.3.

Locators: OAI26lib Gate/Form.lean (spindle, Lin, Lin.id, Lin.comp, Lin.nul, Lin.plus, Lin.minus, Lin.right, Lin.left, Lin.high, Lin.slice, Port.Hardy, Port.All.hardy, mark_hardy, Blade, Blade.id, Blade.minus, Blade.comp, Blade.high, Blade.slice, Blade.above, Blade.below, Blade.slab, Form, Form.nul, Form.mul, Form.flip, Form.plus, Form.minus, Form.sum, Form.pre, Form.post, Form.slices1, Form.slices2, Form.ge, Form.le, Form.pos, Form.rate, Form.mark, input, Join, Form.join, Double, Form.double, Double.eq_of, Double.port, Double.sub, Double.sum), Gate/Boxes.lean (blade_box, lin_box), and Sharp/Test/Frozen.lean (Stage.Hue.closed) for (e). OAI26lib's input concludes only a ≥ 0; the bound a ≤ r is its route's. The manuscript's formulas are linear in each slot and use product support (OAI26RHE, 3.6.3, the paragraphs "Frequency and slope on a fine grid", p. 245, and "Uniform formulas and costs", p. 246).

*Status:* definitions and T1.

**Checks.**
- *Why Hardy ports.* Mark(l, a) with l off the axis ι is safe for every line on ι (their axes differ), so it is Hardy, while 1.3(e) gives its safety only for the lines compatible with l. A definition of forms that asked the closure law only of All ports would therefore not give the marker law of (b) by the route of (b), and the triform calculus of the family uses that law off the spindle.
- *A form from a slice.* (x, y) ↦ x·s_i(y) is a form by (b), with blades g = id and h = s_i. If x has rate a and y rate b, (b) gives the rate a + b, which agrees with 1.3(b): s_i(y) has rate b and the product adds rates.
- *The bound a ≤ r.* In (c), the joined rates satisfy a + b = r with b ≥ 0, so a ≤ r; the location clause with 0 ≤ a ≤ r is consistent with the joins it produces.
- *Hues and positivity.* For the trivial hue {0}, (e) says: if s_p x = 0 and s_p y = 0 at every point and x, y are positive, then s_p(xy) = 0 at every point; the contributions to s_p(xy) come from joined pairs, in each of which one factor is a point slice.

### 1.6 Hues and tracks

Let R be a stage over K. For a hue χ (PressureLawsAndTaggedPacketsPartV §2.3(e)), x and y are *alike* in χ, Like_χ(x, y), if x − y lies on χ. A *track* T is a family of ports T(k, r) (k ∈ ℕ, r ∈ ℝ), each All and scalar, with T(0, 0) = A and T(j, a)·T(k, b) ⊆ T(j + k, a + b). On_T(k, x) means s_p x ∈ T(k, r_p) at every point p; Window_T(k, z, ε, x) means s_p x ∈ T(k, r_p) at every point p with abs(log r_p − z) ≤ ε.

**(a) Likeness.** Like_χ is an equivalence relation, compatible with sums, differences, multiplication by elements of K and finite sums. If Like_χ(x, y) and y lies on χ, then x lies on χ. Like_χ(x, y) gives s_p x − s_p y ∈ χ at every point p.

**(b) Tracks.** T(j, a)·T(k, b) ⊆ T(m, r) when j + k = m and a + b = r. On_T(k, x) gives Window_T(k, z, ε, x) for all z, ε. Window_T(k, z, ε, ·) holds for 1, is closed under sums, differences, finite sums and multiplication by elements of K, and passes from ε to every δ ≤ ε.

Route. The laws of "lies on" (1.3(d)); an ideal port is scalar (1.2(b)); s_p(1) = 0 (1.3(d)).

*Needs:* 1.2, 1.3; PressureLawsAndTaggedPacketsPartV 2.3.

Locators: OAI26lib Gate/Track.lean (Hue, Hue.zero, Hue.Like, Like.refl, Like.symm, Like.trans, Like.add, Like.sub, Like.smul, Like.sum, Like.ink, Like.dif, Track, Track.On, Track.Window, Track.prod_eq, On.window, Window.shrink, Window.smul, Window.one, Window.add, Window.sub, Window.sum).

*Status:* definitions and T1.

**Checks.**
- *Likeness is not equality.* In the trivial hue {0}, Like(x, y) says s_p x = s_p y at every point; 1 and 0 are alike, since s_p(1) = 0 (1.3(d)), although 1 ≠ 0 in a nonzero A.
- *The hue track.* For a hue χ, T(0, r) = A and T(k, r) = χ for k ≥ 1 is a track: each port is All and scalar (1.2(b)), T(0, 0) = A, and a product with j + k ≥ 1 has a factor in the ideal χ. For it, On_T(1, x) says exactly that x lies on χ.
- *Every port of a track is an ideal.* A·T(k, r) = T(0, 0)·T(k, r) ⊆ T(k, r). So the family T(k, r) = Ge(r), which is All, scalar and closed under products (1.3(a)), is a track only in a stage where Ge(0) = A; a nonzero element of negative rate, where one exists, lies outside Ge(0).
- *Empty windows.* For ε < 0 no point satisfies abs(log r_p − z) ≤ ε, so Window_T(k, z, ε, x) holds for every x, as the passage from ε to δ ≤ ε allows.

### Examples

- *The point stage.* For a field K and a scene with tripods on J: A = K with the point action of 1.1 (Checks), one slice s = id, Tot(f, x) exactly when x = f(∗), and high(l, t) the identity when r < r′ for l = (α; r, r′) and 0 otherwise. Every law of a stage holds: each slice decides every c ≠ 0 (the side of h when c > 0, of −h when c < 0); exactly one of high(l, t), high(−l, −t) is the identity; and every element lies under every ceiling (n, 0). In it every nonzero element has rate 0 and only rate 0, Ge(r) is A for r ≤ 0 and {0} for r > 0, Le(r) is A for r ≥ 0 and {0} for r < 0, Mark(l, a) is A for a ≤ 0 and {0} for a > 0, every element is positive and rooted, and there are no points, so "lies on", Slope, Matches, Like and On_T hold vacuously.
- The marker witness of the Conventions and the fork computations of 1.4 (Checks).
- The hue track of 1.6 (Checks).

### Dependencies

1.1 needs PressureLawsAndTaggedPackets §1.1 and PressureLawsAndTaggedPacketsPartV 2.3. 1.2 needs 1.1 and PressureLawsAndTaggedPacketsPartV 2.3. 1.3 needs 1.1, 1.2 and PressureLawsAndTaggedPacketsPartV 2.3. 1.4 needs 1.1, 1.2, 1.3 and PressureLawsAndTaggedPacketsPartV 2.3. 1.5 needs 1.2, 1.3, 1.4 and PressureLawsAndTaggedPacketsPartV 2.3. 1.6 needs 1.2, 1.3 and PressureLawsAndTaggedPacketsPartV 2.3.

## Layer 2: the binary selector and its realisation by slope cuts

This layer defines the selector of a knife, a form on a stage that keeps or kills a product according to the share of the rate carried by its first factor, and proves that recipes of scatters, bins and slope cuts on the spindle axis realise it.

### 2.7 Knives and the selector kernel

A *knife* is d = (t, η) with 0 < η < t and t + η < 1. For k, j ∈ ℤ and r ∈ ℝ: g_k = e^(kη/8) (Mathlib `Real.exp`); threshold(k, j) = t·g_k − (1 − t)·g_j; lo(r) = (t − η)r and hi(r) = (t + η)r; board(N) = {k ∈ ℤ : −N ≤ k < N} for N ∈ ℕ (Mathlib `Finset.Ico`). The lines on the spindle axis: north(u) = turn(base(ι), u), line(u, v) = meet(north(u), v), south(u, v) = away(north(u), v). On a stage R:
- piece₁(u, v, k)(x) = box(line(u, v), g_k, g_(k+1))(high(north(u), 0)x);
- piece₂(u, v, j)(y) = box(−line(u, v), g_j, g_(j+1))(high(south(u, v), 0)y);
- gate(u, v, k, j)(x, y) = high(line(u, v), threshold(k, j))(xy);
- scan_N(x, y) = Σ_u Σ_v Σ_(k∈board(N)) Σ_(j∈board(N)) gate(u, v, k, j)(piece₁(u, v, k)x, piece₂(u, v, j)y);
- for a point p and N ∈ ℕ, the *selector* select_(N,p)(x, y) = s_p(above(hi(r_p))x·y + scan_N(above(lo(r_p))x − above(hi(r_p))x, y)).

z *realises the selector* of (x, y), Cuts_d(x, y, z), if for all large N (Mathlib `Filter.atTop`) s_p z = select_(N,p)(x, y) at every point p.

**(a) The grid and the thresholds.** g is strictly increasing with g_(k+1) ≤ (1 + η/4)g_k. For r > 0: 0 < lo(r) < hi(r) < r. Let a, b ≥ 0 with a + b = r > 0, and k, j ∈ ℤ. If hi(r) ≤ a, then threshold(k, j)·r < g_k·a − g_(j+1)·b. If a ≤ lo(r), then g_(k+1)·a − g_j·b < threshold(k, j)·r.

**(b) Forms.** piece₁(u, v, k) and piece₂(u, v, j) are blades; gate(u, v, k, j), scan_N and select_(N,p) are forms (1.5); every value of select_(N,p) has rate r_p.

**(c) The three regimes.** Let p be a point and r = r_p. If x ∈ Gt(hi(r)), then select_(N,p)(x, y) = s_p(xy). If x ∈ Lt(lo(r)), then select_(N,p)(x, y) = 0. If x ∈ Gt(lo(r)) ∩ Lt(hi(r)), then select_(N,p)(x, y) = s_p(scan_N(x, y)). So for x of rate a, the selector is s_p(xy) if a > hi(r) and 0 if a < lo(r). If slice i is at rate a, then one of the following holds: hi(r) ≤ a and select_(N,p)(s_i x, y) = s_p(s_i x·y); or a ≤ lo(r) and select_(N,p)(s_i x, y) = 0; or lo(r) ≤ a ≤ hi(r) and select_(N,p)(s_i x, y) = s_p(scan_N(s_i x, y)).

**(d) Doubles and the unit.** For positive x, y: Double(r_p, (i, j) ↦ select_(N,p)(s_i x, s_j y), select_(N,p)(x, y)), and select_(N,p)(x, 1) = s_p x.

**(e) Seven axes.** For J = {0, …, 6} and ι = 6, (a)–(d) hold as stated; this is the selector the family uses.

Route.
- (a) From 1 − s ≤ e^(−s) (Mathlib `Real.add_one_le_exp` at −s): e^(η/8) ≤ 1/(1 − η/8) ≤ 1 + η/4, because (1 + η/4)(1 − η/8) = 1 + η/8 − η²/32 ≥ 1 for η ≤ 4, and here η < 1/2 since 2η < t + η < 1. Also 0 < t − η < t + η < 1.
  - *First inequality.* g_k·a − g_(j+1)·b − threshold(k, j)·r = g_k((1 − t)a − tb) + g_j(1 − t)(a + b) − g_(j+1)b ≥ g_k((1 − t)a − tb) + g_j((1 − t)a − tb − (η/4)b), using g_(j+1) ≤ (1 + η/4)g_j. From a ≥ (t + η)(a + b), (1 − t)a − tb = a − tr ≥ ηr; with b ≤ r the difference is at least ηr·g_k + (3/4)ηr·g_j > 0.
  - *Second inequality.* threshold(k, j)·r − g_(k+1)·a + g_j·b ≥ g_k(tb − (1 − t)a − (η/4)a) + g_j(tb − (1 − t)a). From a ≤ (t − η)(a + b), tb − (1 − t)a = tr − a ≥ ηr; with a ≤ r it is at least (3/4)ηr·g_k + ηr·g_j > 0.
- (b) The four lines lie on the axis ι (base(ι), turn, meet and away keep the axis), so 1.5(a)–(b) apply: a box after a high cut is a blade; gate is multiplication followed by a blade; scan_N is a finite sum of gates with blades before them; select_(N,p) is the slice s_p after the sum of multiplication with the blade above(hi(r_p)) in the first variable and scan_N with the blade above(lo(r_p)) − above(hi(r_p)) in the first variable (lo(r_p), hi(r_p) > 0). Values in the image of s_p have rate r_p.
- (c) If x ∈ Gt(hi(r)) ⊆ Ge(hi(r)) ⊆ Gt(lo(r)) (1.3(a), lo(r) < hi(r)), then above(lo(r))x = above(hi(r))x = x, and scan_N(0, y) = 0. If x ∈ Lt(lo(r)) ⊆ Le(lo(r)) ⊆ Lt(hi(r)), both above-cuts vanish. In the middle case above(lo(r))x = x and above(hi(r))x = 0. A rate a > hi(r) puts x in Ge(a) ⊆ Gt(hi(r)), and a rate a < lo(r) puts it in Lt(lo(r)). For a slice at rate a, compare a with c = lo(r) and then with c = hi(r): a < c gives s_i x ∈ Le(a) ⊆ Lt(c); a > c gives Gt(c); and a = c is decided by the slice (PressureLawsAndTaggedPacketsPartV §2.3(d)), which gives Lt(c) or Gt(c).
- (d) 1.5(d) with (b). For y = 1, compare the doubles of select_(N,p)(x, 1) and of s_p(x·1), the latter for the form s_p(xy). On a joined pair (i, j) with rates (a, b): if s_j 1 = 0, both terms are 0; otherwise s_j 1 has rate b and rate 0 (1.3(a)–(b)), so b = 0, a = r_p > hi(r_p) by (a), and (c) gives equality.
- (e) The routes of (a)–(d) use the lines of the one axis ι, so (e) is their case J = {0, …, 6}, ι = 6.

*Needs:* 1.3, 1.4, 1.5; PressureLawsAndTaggedPacketsPartV 2.3; Mathlib `Real.exp`, `Real.add_one_le_exp`, `Finset.Ico`, `Filter.atTop`.

Locators: OAI26lib Gate/Knife.lean (Knife, g, g_pos, g_mono, g_step, g_upper, threshold, lo, hi, lo_pos, sep, hi_pos, room, threshold_lt, threshold_gt, north, south, line, board, board_mono, partX, partY, gate, geo, partX_blade, partY_blade, gate_form, geo_form, select, form, rate, top, bottom, middle, raw, zero, cases_slice, double, unit, Cuts). The manuscript's selector for one slot is OAI26RHE, Definition 3.123 (p. 252), built in the paragraph "Selecting one fraction" before it (pp. 251–252): for a threshold t in [0.1, 0.9], with the input slot first and the product of the other slots second, a tolerance h = η/100 (its η being the precision of Lemma 3.122, not the tolerance of a knife), octave bins of relative precision h/10 and one internal formula. Here every knife (t, η) is allowed, with η itself as the tolerance, the grid e^(kη/8), exact values outside [lo(r), hi(r)] obtained by horizontal cuts of the first input at the output's rate, and "for all large N" in place of one formula. For comparison only: by (c), for a first input at rate a and an output point of rate r, the selector returns the product cut to the output slice where a/r > t + η and 0 where a/r < t − η. This is the pattern of a bilinear Fourier multiplier (DispersiveHarmonicAnalysis §2.2) whose symbol is homogeneous of degree 0 in the two frequencies and equal to 1 and to 0 on these two cones. In the band between them such a symbol passes smoothly from 0 to 1, while the selector there is fixed by slopes on the spindle axis and is not a function of the rates. No norm occurs here, and outside the band the cuts are exact.

*Status:* definitions and T1.

**Checks.**
- *Knives.* (1/2, 1/4) and the corner knife (0.9, 0.01) are knives; for the corner knife lo(1) = 0.89 and hi(1) = 0.91. (1/2, 1/2) is not a knife (η < t fails) and neither is (0.9, 0.1) (t + η < 1 fails).
- *The grid step.* For η = 0.01, g_1 = e^(0.00125) ≈ 1.0012508 ≤ 1 + η/4 = 1.0025; for η = 0.49, e^(0.06125) ≈ 1.063165 ≤ 1.1225.
- *The margins, computed.* For the knife (1/2, 1/4), r = 1 and k = j = 0: g_0 = 1, g_1 = e^(1/32) ≈ 1.031743 and threshold(0, 0) = 0. At a = hi(1) = 3/4, b = 1/4: g_0·a − g_1·b ≈ 0.75 − 0.257936 = 0.492064 > 0, above the margin ηr·g_0 + (3/4)ηr·g_0 = 0.4375. At a = lo(1) = 1/4, b = 3/4: g_1·a − g_0·b ≈ −0.492064 < 0. For k = 3, j = −2: threshold(3, −2) ≈ 0.5·1.098285 − 0.5·0.939413 ≈ 0.079436, and at a = 3/4, b = 1/4, g_3·a − g_(−1)·b ≈ 0.823714 − 0.242308 = 0.581406 > 0.079436.
- *The tolerance is needed.* The hypothesis hi(r) ≤ a of the first inequality cannot be weakened to t·r ≤ a. At a = t·r and b = (1 − t)·r the terms in g_k cancel: g_k·a − g_(j+1)·b − threshold(k, j)·r = (1 − t)·r·(g_j − g_(j+1)), which is negative for every k and j because g is strictly increasing. For the knife (1/2, 1/4), r = 1 and k = j = 0, the threshold is 0 and g_0·(1/2) − g_1·(1/2) ≈ 0.5 − 0.515872 = −0.015872 < 0. The share t + η, not t, absorbs the grid step from g_j to g_(j+1).
- *The lines, computed.* For the axis ι: north(false) = (ι; 0, 1) and north(true) = (ι; 1, 0); line(false, false) = (ι; 0, 1), line(false, true) = (ι; 0, 2), line(true, false) = (ι; 1, 2), line(true, true) = (ι; 1, 0); south(false, false) = (ι; 1, 2), south(false, true) = (ι; 2, 1), south(true, false) = (ι; 2, 0), south(true, true) = (ι; 0, 2). In each case north(u) forks line(u, v) and south(u, v) forks −line(u, v) (1.4(a)).
- *The unit at 1.* 1 has rate 0 < lo(r_p), so (c) gives select_(N,p)(1, y) = 0; and (d) gives select_(N,p)(1, 1) = s_p(1), which is 0 by 1.3(d). The two agree.
- *Boards.* board(2) = {−2, −1, 0, 1} has 2N = 4 elements, and board(0) is empty.

### 2.8 Recipes: the selector realised by slope cuts

Let d be a knife, R a stage and n ∈ ℕ. For f : ℤ → A, *Range(n, l, x, f)* means: every f_k is positive and rooted, Matches(box(l, g_k, g_(k+1)), x, f_k) for every k, f_k = 0 for k ∉ board(n), and Σ_(k∈board(n)) f_k = x. For a family X indexed by the Booleans, *Scatter(l, x, X)* means Matches(high(turn(l, u), 0), x, X_u) for both u and X_false + X_true = x. A *recipe* Prep(n, x, y) consists of families X_u, Y_(u,v), F_(u,v,k), G_(u,v,k) in A with Scatter(base(ι), x, X), Scatter(other(north(u)), y, Y_(u,·)) for each u, and Range(n, line(u, v), X_u, F_(u,v,·)) and Range(n, −line(u, v), Y_(u,v), G_(u,v,·)) for all u, v.

**(a) Ranges at a slice.** If Range(n, l, x, f) and slice i is at a rate a ≥ 0, then s_i f_k ∈ Mark(l, g_k·a) ∩ Mark(−l, −g_(k+1)·a) for every k.

**(b) Theorem (recipes realise the selector).** Let x, y be positive and (X, Y, F, G) a recipe Prep(n, x, y). If elements z_(u,v,k,m) (k, m ∈ board(n)) satisfy Matches(high(line(u, v), threshold(k, m)), F_(u,v,k)·G_(u,v,m), z_(u,v,k,m)), then Cuts_d(x, y, Σ_(u,v) Σ_(k,m∈board(n)) z_(u,v,k,m)).

**(c) Bilinearity.** For finite index sets I′, J′, elements x_i, y_j, z_(i,j) with Cuts_d(x_i, y_j, z_(i,j)) for all i, j, and a_i, b_j ∈ K: Cuts_d(Σ_i a_i x_i, Σ_j b_j y_j, Σ_(i,j) a_i b_j z_(i,j)).

**(d) Seven axes.** For J = {0, …, 6} and ι = 6, (a)–(c) hold as stated.

Route.
- (a) 1.4(d) for the box and 1.4(b): rootedness at rate 0, and g_k ≤ g_(k+1).
- (b) Let Z = Σ gate(u, v, k, m)(F_(u,v,k), G_(u,v,m)) over u, v and k, m ∈ board(n); fix N ≥ n and a point p, and put r = r_p. s_p Z is a double at r with terms s_p T(i, j), where T(i, j) = Σ gate(u, v, k, m)(s_i F_(u,v,k), s_j G_(u,v,m)) (1.5(d) for each gate followed by s_p, F and G being positive), and select_(N,p)(x, y) is a double at r (2.7(d)). By 1.5(d) it suffices to compare s_p T(i, j) with select_(N,p)(s_i x, s_j y) on a joined pair (i, j) with rates (a, b), along the three cases of 2.7(c).
  - If hi(r) ≤ a: by (a), s_i F_(u,v,k) ∈ Mark(line(u, v), g_k·a) and s_j G_(u,v,m) ∈ Mark(line(u, v), −g_(m+1)·b); their product has rate a + b = r and lies in Mark(line(u, v), g_k·a − g_(m+1)·b) (1.3(e)), and threshold(k, m)·r < g_k·a − g_(m+1)·b (2.7(a)), so every gate is the identity on it (1.3(e)). The sum of the products s_i F_(u,v,k)·s_j G_(u,v,m) over k, m, v and u is s_i x·s_j y, since Σ_k F_(u,v,k) = X_u, Σ_m G_(u,v,m) = Y_(u,v), Σ_v Y_(u,v) = y and Σ_u X_u = x; and select_(N,p)(s_i x, s_j y) = s_p(s_i x·s_j y).
  - If a ≤ lo(r): s_i F_(u,v,k) ∈ Mark(−line(u, v), −g_(k+1)·a) and s_j G_(u,v,m) ∈ Mark(−line(u, v), g_m·b), so the product lies in Mark(−line(u, v), g_m·b − g_(k+1)·a), and g_(k+1)·a − g_m·b < threshold(k, m)·r; so every gate is 0, as is the selector.
  - If lo(r) ≤ a ≤ hi(r): a > 0 and b = r − a ≥ r − hi(r) > 0, so (i, a) and (j, b) are points. Composing the matches of the scatters and ranges (1.4(d)), s_i F_(u,v,k) = piece₁(u, v, k)(s_i x) and s_j G_(u,v,m) = piece₂(u, v, m)(s_j y), since turn(base(ι), u) = north(u) and turn(other(north(u)), v) = south(u, v). The terms with k or m outside board(n) vanish, forms vanishing at 0, so T(i, j) = scan_N(s_i x, s_j y), and select_(N,p)(s_i x, s_j y) = s_p scan_N(s_i x, s_j y) (2.7(c)).

  Hence s_p Z = select_(N,p)(x, y) for N ≥ n (Mathlib `Filter.eventually_ge_atTop`). Finally s_p(Σ z) = Σ high(line(u, v), threshold(k, m))(s_p(F_(u,v,k)G_(u,v,m))) = s_p Z, high cuts commuting with slices.
- (c) select_(N,p) is a form (2.7(b)), hence bilinear over K; finitely many "for all large N" hold together (Mathlib `Filter.eventually_all` for a finite index type).
- (d) The routes of (a)–(c) use the lines of the one axis ι, so (d) is their case J = {0, …, 6}, ι = 6.

*Needs:* 1.3, 1.4, 1.5, 2.7; PressureLawsAndTaggedPacketsPartV 2.3; Mathlib `Filter.eventually_all`, `Filter.eventually_ge_atTop`.

Locators: OAI26lib Gate/Recipe.lean (Range, Scatter, Range.low, Range.upper, Prep, Prep.xcut, Prep.ycut, Prep.raw_sum, Prep.ideal, Prep.pairTerm, Prep.double, Prep.top, Prep.bottom, Prep.middle, Prep.cuts_ideal, Prep.cuts, Cuts.sum). In the manuscript x is first divided according to the sign of its slope, and y into parts whose slope is negative on the line paired with each part of x; both are then binned by slope, and from the product of two bins only the part whose slope exceeds tX + (1 − t)Y is retained, X and Y being the centres of the two bins with their signs, before the sum over all pairs (OAI26RHE, 3.6.5, the paragraph "Selecting one fraction", pp. 251–252).

*Status:* definitions and T1.

**Checks.**
- *The empty board.* For n = 0, board(0) is empty, so Range(0, l, x, f) forces x = 0 and every f_k = 0; a recipe Prep(0, x, y) forces X_false = X_true = 0 and every Y_(u,v) = 0, hence x = 0 and y = Y_(u,false) + Y_(u,true) = 0 by the two scatters, and (b) then says Cuts_d(0, 0, 0), which holds since select_(N,p) is a form (2.7(b)).
- *Counting the cuts.* A recipe at n calls 2·2·(2n)² slope cuts, one for each (u, v, k, m).
- *Scalars.* (c) with one-point index sets, a = 2 and b = 3, gives Cuts_d(2x, 3y, 6z) from Cuts_d(x, y, z).

### Examples

- The margins of the knife (1/2, 1/4) at k = j = 0 and at (k, j) = (3, −2) (2.7, Checks).
- The lines north(u), line(u, v) and south(u, v) of the spindle, which run through all six lines of the axis ι, and their forks (2.7, Checks).

### Dependencies

2.7 needs 1.3, 1.4, 1.5 and PressureLawsAndTaggedPacketsPartV 2.3. 2.8 needs 1.3, 1.4, 1.5, 2.7 and PressureLawsAndTaggedPacketsPartV 2.3.

## Layer 3: cuts, the selector and cut words in a live game

This layer works in a live game: it bounds the sizes of integer signals and realises one cut, a scatter and bins of an integer signal as moves; it realises the selector on small integer signals; it defines widths of signals in a mode and expands a signal into bits; and from these it realises one cut, the selector and words of cuts on signals of given width, with their cost and width.

Fix a field K and a live game over K (PressureLawsAndTaggedPacketsPartV §2.4(b)) whose watches are stages with tripods on J. Signals are maps Ω → K; Win, Get(g, Π) = Win(e^(−g), Π), scopes, integer signals of size w and Slope_w (written Slope_e there, for the watch w = (R, e)) are those of PressureLawsAndTaggedPacketsPartV §2.4(a); "at every watch" means at every watch w = (R, e) of the scope U in the purchased predicate. For a watch w = (R, e): Take_w(l, t, x, y) means s_p e(y) = high(l, t)(s_p e(x)) at every point p of R, that is Matches(high(l, t), e(x), e(y)); Box_w(l, a, b, x, y) means Matches(box(l, a, b), e(x), e(y)).

### 3.9 Integer signals: cuts, scatters and bins

**(a) Sizes.** Size a gives size b for every b ≥ a; 0 has every size; −x has the size of x; if x and y have size a, x − y has size a + 1; if x has size a and y size b, xy has size a + b; a sum of #s signals of size a has size b when #s ≤ e^(b − a), and a sum of two signals of size a has size a + 1; an integer signal has finite range.

**(b) One cut.** For g ≥ 1, x integer of size g, a line l and t ∈ ℝ: Get(g, some y integer of size 32g has Take_w(l, t, x, y) at every watch).

**(c) A scatter.** For g ≥ 1, x integer of size g and a line l: Get(g, there are signals f_u (u Boolean), each integer of size 32g, with f_false + f_true = x and, at every watch and for both u, Take_w(turn(l, u), 0, x, f_u) and Slope_w(turn(l, u), e^(−32g), f_u)).

**(d) Bins.** For g ≥ 1, x integer of size g, a line l, a monotone t : ℤ → ℝ and integers a < b with b − a ≤ e^g: Get(g, there is f : ℤ → signals with Σ_(a≤k<b) f_k = x, f_k = 0 for k ∉ [a, b), every f_k integer of size 65g, and, at every watch w and for all reals s, r with t_a < s and −r < t_b, if Slope_w(l, s, x) and Slope_w(−l, r, x), then Box_w(l, t_k, t_(k+1), x, f_k) for every k).

Route.
- (a) abs(z − z′) ≤ 2e^a ≤ e^(a+1), since 2 ≤ e (Mathlib `Real.exp_one_gt_two`); abs(zz′) ≤ e^(a+b); abs(Σ z_i) ≤ #s·e^a ≤ e^b (Mathlib `Finset.abs_sum_le_sum_abs`), with 2 ≤ e^1 for two terms; the values lie in the image of the finitely many integers in [−e^a, e^a].
- (b) The split move of liveness at t gives u + v = x, both of size 32g, with Slope_w(l, t + e^(−32g), u) and Slope_w(−l, −t + e^(−32g), v) at every watch. e is additive, and the separation of slopes (1.4(d)), with −(−t + e^(−32g)) < t < t + e^(−32g), gives Take_w(l, t, x, u): take y = u.
- (c) The split at 0: f_false = u and f_true = v. Take_w(l, 0, x, u) as in (b). For u = true, x = v + u with Slope_w(−l, e^(−32g), v) and Slope_w(−(−l), e^(−32g), u), so the separation at 0 on the line −l gives Take_w(−l, 0, x, v). The slopes are those of the split.
- (d) The b − a − 1 cuts of (b) at the levels t_k, a < k < b (none when b = a + 1), each at budget 2g (x has size g ≤ 2g, and 2g ≥ 1), run together at budget g since b − a − 1 ≤ e^(2g − g) (PressureLawsAndTaggedPacketsPartV §2.4(c)), and give y_k of size 64g with Take_w(l, t_k, x, y_k). Put z_k = x for k ≤ a, z_k = 0 for k ≥ b and z_k = y_k otherwise, and f_k = z_k − z_(k+1). The sum telescopes to z_a − z_b = x (induction on b); f_k = 0 outside [a, b); f_k has size 64g + 1 ≤ 65g, as g ≥ 1. At a watch with the two slopes, Take_w(l, t_k, x, z_k) for every k: for k ≤ a by 1.4(d), since t_k ≤ t_a < s, with output x; for k ≥ b by 1.4(d), since −r < t_b ≤ t_k, with output 0; otherwise from the cut. The difference of two takes is the box (1.4(d)).

*Needs:* 1.4; PressureLawsAndTaggedPacketsPartV 2.4; Mathlib `Real.exp_one_gt_two`, `Finset.abs_sum_le_sum_abs`.

Locators: OAI26lib Gate/Game.lean (Integer, Integer.mono, Integer.zero, Integer.neg, Integer.sub, Integer.mul, Integer.sum, Integer.sum_bool), Gate/Width.lean (Integer.finite) and Gate/Scatter.lean (Watch.Take, Watch.Box, Game.take_int, Game.scatter, Game.telescope, Game.bin). The manuscript's compact signals and its two actions on small integer signals are OAI26RHE, Definition 3.115 and the paragraph after it (p. 245); to bin a signal, the manuscript cuts it at every inner end of the interval of slopes and obtains each bin as the difference of the high parts at its two ends (3.6.3, "Binning and sign choices", pp. 245–246). Here the bins take arbitrary monotone ticks, and the sign choices are the scatters on other(l) with the forks of 1.4(a).

*Status:* T1.

**Checks.**
- *The + 1 of a difference.* Signals with values in {−1, 0, 1} have size 0; their difference can take the value 2, which has size 1, since 2 ≤ e. When K has characteristic 0 or at least 5, 2 does not have size 0: every integer with image 2 has absolute value at least 2 > e^0 = 1. In characteristic 3 the value 2 is the image of −1, and in characteristic 2 of 0, so there it has size 0; the + 1 of (a) is an upper bound.
- *Bins telescope.* For a = 0, b = 2: f_0 = z_0 − z_1 = x − y_1 and f_1 = z_1 − z_2 = y_1 − 0, so f_0 + f_1 = x. At every watch, Take_w(l, t_1, x, f_1): f_1 matches the high cut of x at t_1. At a watch with the two slopes of (d), f_0 matches the box of x between t_0 and t_1, and f_1 the box between t_1 and t_2. Without the first slope the box fails: if a point slice s_p e(x) ≠ 0 lies in Mark(−l, −c·r_p) with c < t_0, then high(l, t_0) and high(l, t_1) both kill it (1.3(e), as c·r_p < t_0·r_p ≤ t_1·r_p), so the box of x between t_0 and t_1 is 0 at p, while s_p e(f_0) = s_p e(x) ≠ 0.

### 3.10 The selector on small integer signals

**(a) Theorem.** Let d be a knife, q ≥ 32 a real with e^(−q) ≤ η, and x, y integer signals of size q. Then Get(q, some signal z, integer of size 10⁶·q, has Cuts_d(e(x), e(y), e(z)) at every watch (R, e)).

**(b) Seven axes.** For J = {0, …, 6} and ι = 6, (a) holds as stated.

Route. Put n = ⌈e^(4q)⌉ (Mathlib `Nat.ceil`, `Nat.le_ceil`).
1. 2n ≤ 2e^(4q) + 2 ≤ 4e^(4q) ≤ e^(5q), as e^q ≥ 4; so board(n) has 2n ≤ e^(5q) elements.
2. nη/8 ≥ e^(4q)e^(−q)/8 = e^(3q)/8 > 3200q for q ≥ 32; so g_(−n) < e^(−3200q) ≤ e^(−64q) and g_n > e^(3200q).
3. *Ranges.* For a signal X integer of size 64q and a line l: Get(90q, there are signals f_k (k ∈ ℤ), integer of size 6500q, such that Range(n, l, e(X), k ↦ e(f_k)) holds at every watch at which Slope_w(l, e^(−64q), X)). X has size 100q. The bins of 3.9(d) at g = 100q with ticks g_k, a = −n and b = n (2n ≤ e^(5q) ≤ e^(100q)), and the compact move of liveness for −l at budget 100q (Slope_w(−l, −e^(3200q), X) at every watch), run together at 90q, as 90q + 1 ≤ 100q. The slope hypotheses of the bins hold with s = e^(−64q) > g_(−n) and r = −e^(3200q), −r < g_n, by step 2. Positivity and rootedness hold for every value of a watch; the size is 65·100q.
4. *Calls.* For u, v and signals f_k, g_j integer of size 6500q: Get(1000q, for all k, j ∈ board(n) some z_(k,j), integer of size 640000q, has Take_w(line(u, v), threshold(k, j), f_k g_j, z_(k,j)) at every watch). These are the cuts of 3.9(b) at budget 20000q (f_k g_j has size 13000q ≤ 20000q), run together over j into 2000q (2n ≤ e^(18000q)) and over k into 1000q (2n ≤ e^(1000q)).
5. *Assembly* by four binds (PressureLawsAndTaggedPacketsPartV §2.4(c), each needing c + 1 ≤ a; two tasks at a run together at a − 1):
   - scatter x on base(ι) at 2q, bound into q (q + 1 ≤ 2q): X_u of size 64q with Take_w(north(u), 0, x, X_u) and Slope_w(north(u), e^(−64q), X_u);
   - for both u, scatter y on other(north(u)) at 2q, together at 2q − 1 ≥ q + 2: Y_(u,v) with Take_w(south(u, v), 0, y, Y_(u,v)) and Slope_w(south(u, v), e^(−64q), Y_(u,v)), since turn(other(north(u)), v) = south(u, v);
   - the four ranges of X_u on line(u, v) at 90q − 2 ≥ q + 3;
   - the four ranges of Y_(u,v) on −line(u, v) at 90q − 2 ≥ q + 4;
   - the four families of calls at 1000q − 2 ≥ q + 4.

   The slope hypotheses of the ranges hold by the forks (1.4(a)–(b)): north(u) forks line(u, v), and south(u, v) forks −line(u, v). At every watch (R, e) of the final scope the images under e form a recipe Prep(n, e(x), e(y)) (e is a K-algebra map, so sums and the identities of the scatters pass), every e(f_k) and e(g_j) being positive and rooted. 2.8(b), with z_(u,v,k,m) and e(f_k g_m) = e(f_k)e(g_m), gives Cuts_d(e(x), e(y), e(Σ z)). Size of Σ z: over m, 2n ≤ e^(60000q) gives 700000q; over k, 2n ≤ e^(100000q) gives 800000q; over v and over u, + 1 each; and 800000q + 2 ≤ 10⁶·q.
6. (b) is the case J = {0, …, 6}, ι = 6 of (a): the route uses the lines of the one axis ι.

*Needs:* 1.4, 2.7, 2.8, 3.9; PressureLawsAndTaggedPacketsPartV 2.4; Mathlib `Nat.ceil`, `Nat.le_ceil`.

Locators: OAI26lib Gate/SmallSelector.lean (Knife.small). The manuscript compactifies the bits and uses bounds polynomial in 1/δ (OAI26RHE, 3.6.5, "Selecting one fraction", p. 251); here the sizes and budgets are linear in q.

*Status:* T1.

**Checks.**
- *The arithmetic at q = 32.* n = ⌈e^128⌉ and 2n ≤ 4e^128 ≤ e^160 = e^(5q); nη/8 ≥ e^96/8 ≈ 6.2·10⁴⁰ > 102400 = 3200q; the five budget conditions of step 5 read 33 ≤ 64, 34 ≤ 63, 35 ≤ 2878, 36 ≤ 2878 and 36 ≤ 31998; the size is 800000·32 + 2 = 25600002 ≤ 32000000.
- *The tolerance condition.* For the corner knife, e^(−q) ≤ 0.01 holds for every q ≥ 32 (e^(−32) ≈ 1.27·10^(−14)); for η = e^(−40) it fails at q = 32 and holds from q = 40 on.

### 3.11 Widths and digits

*Modes of a field.* Let K be a field, O_K the integral closure of ℤ in K (Mathlib `NumberField.RingOfIntegers`, which is defined for every field) and O_K[1/2] = {x ∈ K : 2^n x ∈ O_K for some n ∈ ℕ}. A *mode* of K is the *wide* mode or *focus*(σ) with σ ∈ Arch K.
- *Admissible values.* x ∈ K is admissible in the wide mode if x ∈ O_K, and in focus(σ) if x ∈ O_K[1/2].
- *Active embeddings.* Every σ′ ∈ Arch K is active in the wide mode; in focus(σ) only σ is active.
- *Digits.* For reals H, D, w and a finite S ⊆ K, Digits(z, H, D, w, S) consists of a finite index set I, bits b_i : K → {0, 1}, coefficients c_i ∈ K admissible in z and costs κ_i ≥ 0 (i ∈ I) such that Σ_i c_i b_i(x) = x for every x ∈ S admissible in z with abs(σ′(x)) ≤ e^w at every active σ′; Σ_i e^(−κ_i) ≤ 1; and Σ_i abs(σ′(c_i))·e^(Hκ_i) ≤ e^(D+w) at every active σ′.
- *Digitizing.* z *digitizes at* (H, D) if Digits(z, H, D, w, S) exists for every real w and every finite S ⊆ K.

For a number field K these are the definitions of PressureLawsAndTaggedPacketsPartV §4.8(b); OAI26lib states them for every field (Sharp/Zoom.lean). This statement for every field belongs with PressureLawsAndTaggedPacketsPartV §4.8(b), in its layer of the premises of the gate step. When K has positive characteristic, Arch K is empty: the wide mode is the only mode, and it has no active embedding.

Let z be a mode of K, w ∈ ℝ and x : Ω → K. *Width(z, w, x)* means: x has finite range, every value of x is admissible in z, and abs(σ(x(ω))) ≤ e^w for every ω and every active σ ∈ Arch K. A constant c ∈ K is *bounded by b in z*, Bound(z, b, c), if c is admissible in z and abs(σ(c)) ≤ e^b at every active σ. For Digits(z, H, D, w, S) with bits b_i, coefficients c_i and costs κ_i (above; for a number field, PressureLawsAndTaggedPacketsPartV §4.8(b)), the *bit signal* b_i ∘ x has values 0 and 1.

**(a) Widths.** Width(z, a, x) gives Width(z, b, x) for b ≥ a. 0 has every width; 1 has width 0; −x has the width of x; xy has width a + b if x has width a and y width b; x + y has width c if x has width a, y width b and e^a + e^b ≤ e^c, so sums and differences of two signals of width a have width a + 1. Bound(z, b, c) gives the constant signal c the width b, and conversely when Ω is nonempty; and then cx has width b + a for every x of width a. Width(z, a, x) gives Bound(z, a, x(ω)) for every ω. A finite sum Σ_i x_i of signals with finite range and admissible values has width a if Σ_i abs(σ(x_i(ω))) ≤ e^a for every ω and every active σ, so a sum of #s signals of width a has width b when #s ≤ e^(b − a). x ∘ f has the width of x for every map f : Ω′ → Ω. An integer signal of size a has width a in every mode.

**(b) Digits.** Every bit signal b_i ∘ x is integer of size 0. *Combination:* if Digits(z, H, D, a, S) and Width(z, b + Hκ_i, x_i) for every i, then Σ_i c_i x_i has width D + a + b. *Expansion:* if Width(z, a, x) and z digitizes at (H, D), then some finite S ⊆ K and some Digits(z, H, D, a, S) have Σ_i c_i·(b_i ∘ x) = x.

Route.
- (a) O_K and O_K[1/2] are subrings of K (Mathlib `NumberField.RingOfIntegers`; for O_K[1/2], 2^m x, 2^n y ∈ O_K give 2^(m+n)(x ± y), 2^(m+n)xy ∈ O_K), so the signals of finite range with admissible values form a subring of the signals. The bounds follow from the multiplicativity and the triangle inequality of the absolute value of ℂ (Mathlib `norm_mul`, `norm_add_le`, `norm_sum_le`), with 2e^a ≤ e^(a+1) and #s·e^a ≤ e^b. An integer signal has finite range (3.9(a)), integers lie in O_K ⊆ O_K[1/2], and abs(σ(k)) = abs(k) for k ∈ ℤ.
- (b) 0 and 1 are at most e^0. Combination: each c_i x_i is admissible with finite range, and at an active σ, Σ_i abs(σ(c_i))·abs(σ(x_i(ω))) ≤ e^b·Σ_i abs(σ(c_i))e^(Hκ_i) ≤ e^b·e^(D+a). Expansion: take S the range of x; Digits for (a, S) exist since z digitizes, and every value x(ω) lies in S, is admissible and has abs(σ(x(ω))) ≤ e^a at the active σ, so the representation clause gives Σ_i c_i b_i(x(ω)) = x(ω).

*Needs:* 3.9; PressureLawsAndTaggedPacketsPartV 2.4; PressureLawsAndTaggedPacketsPartV 4.8; Mathlib `NumberField.RingOfIntegers`, `norm_mul`, `norm_add_le`, `norm_sum_le`.

Locators: OAI26lib Gate/Width.lean (Width, Zoom.ring, Width.ring, Width.mono, Width.zero, Width.one, Width.neg, Width.mul, Width.plus, Width.add, Width.sub, Width.const, Width.smul, Width.total, Width.sum, Width.pull, Width.bound, Integer.width, Digits.chunk, Digits.small, Digits.combine, Width.digits), Sharp/Zoom.lean (Zoom.Bound) and Sharp/Half.lean (Half.ring, the subring O_K[1/2]). The manuscript measures the width of an O-valued signal by its coordinates in an integral basis (OAI26RHE, Definition 3.116, p. 246) and, in the token lemma, by the maximum absolute value over all embeddings or over one embedding at p = 2 (Definition 3.120, p. 250); here widths use embeddings only, with values in O_K at every embedding (wide) or in O_K[1/2] at one embedding (focus), and ask a finite range.

*Status:* definitions and T1.

**Checks.**
- *Modes differ.* For a number field K and σ ∈ Arch K, the constant 1/2 satisfies Bound(focus(σ), −log 2, 1/2), as abs(σ(1/2)) = 1/2 = e^(−log 2) and 1/2 ∈ O_K[1/2]; the constant signal 1/2 on a nonempty Ω has no width in the wide mode, since 1/2 ∉ O_K. Widths may be negative, and 0 has every width. On an empty Ω every signal has every width, so the converse of "Bound gives the constant its width" needs a point of Ω.
- *A digit expansion.* In the wide mode of a number field, for S = {0, 1, 2, 3} and w = log 3: bits b_0 = 1 on {1, 3} and b_1 = 1 on {2, 3} (0 elsewhere), coefficients 1 and 2, costs log 2 and log 2 (so Σ e^(−κ_i) = 1). Then b_0(x) + 2b_1(x) = x on S, and Σ_i abs(σ(c_i))e^(Hκ_i) = 3·2^H ≤ e^(D + log 3) exactly when D ≥ H log 2. Combination then bounds x_0 + 2x_1, for x_0, x_1 of width b + H log 2, by width H log 2 + log 3 + b, which is the direct bound abs(x_0 + 2x_1) ≤ 3e^(b + H log 2).
- *Sums.* Two signals of width a give width a + 1 because 2e^a ≤ e^(a+1). When some embedding is active in z (always in focus(σ), where σ is active; in the wide mode exactly when Arch K is nonempty, as for a number field), width a would be wrong for x = y = the constant 1 on a nonempty Ω at a = 0, where abs(σ(x + y)) = 2 > e^0 at an active σ. In the wide mode of a field with no ring map to ℂ, such as a field of positive characteristic, no embedding is active, and the constant 2 (an integer, hence admissible, with finite range) has every width, 0 included.

### 3.12 Fuel; one cut and the binary selector on signals of given width

For a mode z and C ∈ ℝ, *Fuel(z, C)* means: C ≥ 1, and some D ≥ 1 with 10⁶ + D ≤ C is such that z digitizes at (10⁶, D).

**(a) Fuel supply.** DigitSupply (PressureLawsAndTaggedPacketsPartV §4.8(b)) gives some C ≥ 1 such that, for every number field K Galois over ℚ and totally complex (Mathlib `IsGalois`, `NumberField.IsTotallyComplex`), Fuel(focus(σ), C) holds for every σ ∈ Arch K and Fuel(wide, C′) holds for some C′.

**(b) One cut.** If Fuel(z, C), g ≥ 32, Width(z, a, x), l is a line and t ∈ ℝ, then Get(g, some v with Width(z, a + Cg, v) has Take_w(l, t, x, v) at every watch).

**(b′) One cut for every g ≥ 1.** The conclusion of (b) holds for every g ≥ 1; (b) is its case g ≥ 32.

**(c) The binary selector.** If Fuel(z, C), d is a knife, g ≥ 32 with e^(−g) ≤ η, Width(z, a, x) and Width(z, b, y), then Get(g, some v with Width(z, a + b + Cg, v) has Cuts_d(e(x), e(y), e(v)) at every watch (R, e)).

**(d) Seven axes.** For J = {0, …, 6} and ι = 6, (c) holds as stated.

Route.
- (a) DigitSupply at H = 10⁶ gives D₀ ≥ 1 and, for each K, some D′ ≥ 1; take C = 10⁶ + D₀ and C′ = 10⁶ + D′.
- (b), (b′) Expand x (3.11(b)): Σ_i c_i·(b_i ∘ x) = x with costs κ_i ≥ 0 and Σ_i e^(−κ_i) ≤ 1. For each i, the cut of 3.9(b) at budget g + κ_i ≥ 1 (the bit signal has size 0 ≤ g + κ_i) gives v_i integer of size 32(g + κ_i) with Take_w(l, t, b_i ∘ x, v_i); all of them run at budget g, as Σ_i e^(−κ_i) ≤ 1 (PressureLawsAndTaggedPacketsPartV §2.4(c)). Let v = Σ_i c_i v_i. v_i has width 32(g + κ_i) ≤ 32g + 10⁶κ_i (3.11(a)), so v has width D + a + 32g ≤ a + Cg by combination, because Cg ≥ (10⁶ + D)g ≥ 32g + D for g ≥ 1. At a point p, s_p e(v) = Σ_i c_i high(l, t)(s_p e(b_i ∘ x)) = high(l, t)(s_p e(x)), as e, s_p and high(l, t) are K-linear. Only g ≥ 1 is used.
- (c) Expand x (coefficients c_i, costs κ_i) and y (bits b′_j, coefficients c′_j, costs κ′_j). For each (i, j), 3.10 at q = g + κ_i + κ′_j (q ≥ 32, e^(−q) ≤ e^(−g) ≤ η, bit signals of size 0 ≤ q) gives v_(i,j) integer of size 10⁶q with Cuts_d(e(b_i ∘ x), e(b′_j ∘ y), e(v_(i,j))); the rule of summable costs, twice, runs them all at budget g. Width: v_(i,j) has width 10⁶(g + κ_i) + 10⁶κ′_j, so Σ_j c′_j v_(i,j) has width D + b + 10⁶(g + κ_i) (combination over j), and v = Σ_i c_i Σ_j c′_j v_(i,j) has width D + a + D + b + 10⁶g (combination over i), which is at most a + b + Cg, as Cg ≥ 10⁶g + Dg ≥ 10⁶g + 2D for g ≥ 2. By 2.8(c), with the coefficients c_i, c′_j and e K-linear, Cuts_d(e(x), e(y), e(v)).
- (d) The route of (c) uses the lines of the one axis ι, so (d) is its case J = {0, …, 6}, ι = 6.

*Needs:* 2.7, 2.8, 3.9, 3.10, 3.11; PressureLawsAndTaggedPacketsPartV 2.4; PressureLawsAndTaggedPacketsPartV 4.8; Mathlib `IsGalois`, `NumberField.IsTotallyComplex`.

Locators: OAI26lib Gate/Selector.lean (Fuel, fuel_supply, Game.take, Game.selector). OAI26lib states the cut for g ≥ 32 only; (b′) is its route. The manuscript recombines the outputs for bits by multilinearity, with summable budgets (OAI26RHE, 3.6.5, the proof of Lemma 3.122, "Reduction to bits", p. 251).

*Status:* definition and T1.

**Checks.**
- *Where g ≥ 2 enters.* In (c) the width needs Cg ≥ 10⁶g + 2D, which holds from g ≥ 2 but fails at g = 1 for C = 10⁶ + D; the cut of (b′) needs only Cg ≥ 32g + D, which holds at g = 1. (c) keeps g ≥ 32 because 3.10 asks q ≥ 32.
- *Fuel forces C > 10⁶.* If the wide mode digitizes at (10⁶, D) with D = 7, then Fuel(wide, 10⁶ + 7) holds; Fuel(z, 10⁶) holds for no mode, since 10⁶ + D ≤ 10⁶ fails for every D ≥ 1.

### 3.13 Cut words

Cut words are generated by high(l, a) and box(l, a, b) (l a line, a, b ∈ ℝ) and by u;v ("u, then v"). Their length: |high(l, a)| = |box(l, a, b)| = 1 and |u;v| = |u| + |v|. u is *over the axis α* if every line in it has axis α. On a stage, act(high(l, a)) = high(l, a), act(box(l, a, b)) = box(l, a, b) and act(u;v) = act(v) ∘ act(u). For a watch w = (R, e), Reads_w(u, x, y) means s_p e(y) = act(u)(s_p e(x)) at every point p.

**(a) Action.** act(u) is linear for R and keeps every All port and every rate; |u| ≥ 1. If u is over the axis α and l has another axis, then act(u) maps Mark(l, a) into itself and commutes with high(l, t) and box(l, a, b). Reads_w(u, x, y) and Reads_w(v, y, z) give Reads_w(u;v, x, z). If Reads_w(u, x, y), u is over α, the axis of l is not α and Slope_w(l, a, x), then Slope_w(l, a, y).

**(b) Reading a word.** If Fuel(z, C), g ≥ 32, Width(z, a, x) and u is a cut word, then Get(g, some y with Width(z, a + C(g + |u| + 1)|u|, y) has Reads_w(u, x, y) at every watch).

**(b′) Reading a word for every g ≥ 1.** The conclusion of (b) holds for every g ≥ 1; (b) is its case g ≥ 32.

Route.
- (a) Induction on u: 1.5(a), 1.4(c), 1.3(b); Mark(l, a) is safe for lines of other axes (1.3(e)); high cuts of compatible lines commute (PressureLawsAndTaggedPacketsPartV §2.3(d)).
- (b), (b′) Induction on u, for all g ≥ 1 at once, using 3.12(b′).
  - For high(l, t): 3.12(b′) at g, and a + Cg ≤ a + C(g + 2).
  - For box(l, s, t): two cuts of 3.12(b′) at g + 1, run together at g (PressureLawsAndTaggedPacketsPartV §2.4(c)), give y, y′ of width a + C(g + 1) with the two takes; y − y′ has width a + C(g + 1) + 1 ≤ a + C(g + 2), as C ≥ 1, and Box_w(l, s, t, x, y − y′) (1.4(d)).
  - For u;v: the statement for u at g + 1 gives y of width a′ = a + C(g + |u| + 2)|u|; bound into g, the statement for v at g + 1 applied to y gives y″ of width a′ + C(g + |v| + 2)|v| with Reads_w(v, y, y″) at every watch of the smaller scope, and the chain of (a) gives Reads_w(u;v, x, y″). The width is at most a + C(g + |u| + |v| + 1)(|u| + |v|), since (g + |u| + 2)|u| ≤ (g + |u| + |v| + 1)|u| and (g + |v| + 2)|v| ≤ (g + |u| + |v| + 1)|v|, as |u|, |v| ≥ 1.

*Needs:* 1.3, 1.4, 1.5, 3.11, 3.12; PressureLawsAndTaggedPacketsPartV 2.3; PressureLawsAndTaggedPacketsPartV 2.4.

Locators: OAI26lib Gate/CutWord.lean (Cuts, Cuts.length, Cuts.pos, Cuts.Over, Cuts.act, Cuts.lin, Cuts.port, Cuts.rate, Cuts.Over.mark, Cuts.Over.comm, Cuts.Over.comm_box, Watch.Reads, Reads.chain, Reads.mark, Game.read). OAI26lib states the reading for g ≥ 32 only; (b′) is its route. The manuscript's constructions end in formulas whose terms, added with signs, are products and projections, every input slot standing at exactly one leaf (OAI26RHE, 3.6.3, "Uniform formulas and costs", p. 246).

*Status:* definitions and T1.

**Checks.**
- *Order of composition.* act(high(l, a); box(m, b, c)) = box(m, b, c) ∘ high(l, a): the word is read left to right, as the chain law of (a) requires.
- *The width at length one.* For |u| = 1, (b) gives width a + C(g + 2), weaker than the a + Cg of 3.12(b), as it must be. For u;v with |u| = |v| = 1 the two pieces of the composition bound give (g + 3) + (g + 3) = 2g + 6 = (g + 3)·2, the bound for length 2, with equality.
- *Length.* |(high(l, a); box(m, b, c)); high(l′, a′)| = 3.

### Examples

- *A small selector at q = 32* (3.10, Checks): the counts, binds and sizes at q = 32.
- *A digit expansion in the wide mode* (3.11, Checks); a mode z that digitizes at (10⁶, D) with D ≥ 1 has Fuel(z, 10⁶ + D) (3.12, Checks).

### Dependencies

3.9 needs 1.4 and PressureLawsAndTaggedPacketsPartV 2.4. 3.10 needs 1.4, 2.7, 2.8, 3.9 and PressureLawsAndTaggedPacketsPartV 2.4. 3.11 needs 3.9, PressureLawsAndTaggedPacketsPartV 2.4 and PressureLawsAndTaggedPacketsPartV 4.8. 3.12 needs 2.7, 2.8, 3.9, 3.10, 3.11, PressureLawsAndTaggedPacketsPartV 2.4 and PressureLawsAndTaggedPacketsPartV 4.8. 3.13 needs 1.3, 1.4, 1.5, 3.11, 3.12, PressureLawsAndTaggedPacketsPartV 2.3 and PressureLawsAndTaggedPacketsPartV 2.4.

## Downstream consumers

A citation of section n, clause (x), of this roadmap in the other parts of the family refers to the section with minor id n (Conventions).
- *PressureLawsAndTaggedPacketsPartVII* takes horizontal cuts and slabs with their port and rate laws (1.2(b), 1.3(a), (c)–(d)), Hardy ports and forms with their expansions (1.5(a)–(b), (d)), likeness and tracks (1.6(a)–(b)), knives, lo, hi, the selector and Cuts_d (2.7(b)–(c)), widths and Bound (3.11(a)), and the selector move (3.12(c)) for its ties, rows and prefix code.
- *PressureLawsAndTaggedPacketsPartVIII* takes the rate and marker laws (1.3), forks, boxes, slopes and matching (1.4), forms and the location of an input (1.5(a)–(c)), likeness and tracks (1.6), the selector (2.7(b)–(d)), the cuts, scatters and bins of integer signals (3.9(a)–(d)), and cut words (3.13(a)) for the triform, its tiles and its folios; its comparison of the selector with bilinear Fourier multipliers also names the realisation of the selector by recipes (2.8(b)).
- *PressureLawsAndTaggedPacketsPartIX* takes s_p(1) = 0 (1.3(d)), likeness and tracks (1.6), the selector and Cuts_d (2.7), widths and Bound (3.11, 3.11(a)), fuel and the selector move (3.12, 3.12(c)), and cut words with their reading (3.13, 3.13(b)) for its corrections and tokens.
- *PressureLawsAndTaggedPacketsPartX* takes the equal cuts of equivalent normals (1.1(a)), the laws of "lies on" and of markers (1.3(d)–(e)), the separation of slopes (1.4(d)), the product law on a hue (1.5(e)), tracks (1.6) and the fuel supply (3.12, 3.12(a)) into the proof of the gate step and into the subalgebra of still functions of a hue (the still functions being those of PressureLawsAndTaggedPacketsPartV §3.6(a)).

## Scope and ownership

This roadmap owns:
- the laws of "below" and of ceilings, mixing, the fork transfer of tilts and tilting at a rate (1.1(b)–(e));
- scalar ports, products of ports, the preorder of ports, under(n, c), the scalar, product, safety and All laws of cap(n, c), and the laws of admissible sums (1.2);
- below(c), above(c), Lt, Gt and slabs, the laws of Ge, Le and rates, the location of a rate, the laws of "lies on" and s_p(1) = 0, and the laws of markers (1.3);
- turn(l, u), base(α) and the relation "l forks m" of lines (Conventions), other, away and meet with their forks, boxes, the laws of Slope, Matches and the separation of slopes (1.4);
- maps linear for a stage, Hardy ports, blades, forms, Join and Double with their laws, the location of an input and the product law on a hue (1.5);
- likeness in a hue, tracks, On_T and Window_T (1.6);
- knives, the grid, thresholds, the pieces, gates, scan_N, the selector and Cuts_d, with the three regimes, the double expansion and the unit law (2.7);
- Range, Scatter and recipes, the theorem that recipes realise the selector, and bilinearity (2.8);
- the size laws of integer signals, one cut, a scatter and bins in a live game (3.9);
- the selector on small integer signals (3.10);
- the modes of a field, with their admissible values, active embeddings, Digits and digitizing, stated for every field (3.11); for a number field they are those of PressureLawsAndTaggedPacketsPartV §4.8(b), and this statement for every field belongs with that section;
- Width and Bound with their laws, bit signals, combination and expansion (3.11);
- Fuel, the fuel supply, one cut and the selector on signals of given width (3.12);
- cut words, their action and reading (3.13).

It cites and does not restate:
- tripods, normals, sites, equivalent and compatible normals, horizontal normals, actions of a scene over a commutative ring, cut_n(c), "below" and ceilings, lines and tilts, stages, ports, safe, All and ideal ports, cap(n, c) with the claim that it is a port, Ge, Le, rates, positive elements, points, "lies on", Mark, Slope, rooted elements and hues (PressureLawsAndTaggedPacketsPartV §2.3(a)–(e));
- the split and the commuting laws of cuts, and the compatibility and sites of tilts, which 1.1(a) and the first sentence of 1.1(d) recall (PressureLawsAndTaggedPacketsPartV §2.3(f));
- watches, games, Win, Get, integer signals, Slope_w, live games with the compact and split moves, and the rules of Win and Get (PressureLawsAndTaggedPacketsPartV §2.4);
- modes, admissible values, active embeddings, Digits and "digitizes" for a number field, and DigitSupply (PressureLawsAndTaggedPacketsPartV §4.8(b));
- scenes, frames, momentum spaces and cells (PressureLawsAndTaggedPackets §1.1), and Arch K (PressureLawsAndTaggedPackets, Conventions).

Already in the library: the infimum of a nonempty set of reals bounded below (Mathlib `sInf`), which carries the location of a rate in 1.3(c); 1 + x ≤ e^x (Mathlib `Real.add_one_le_exp`), used for the grid of 2.7(a); and the eventual truth of finitely many eventual statements (Mathlib `Filter.eventually_all`), used for 2.8(c).

Boundaries:
- The tie and the power lemma at 2 belong to PressureLawsAndTaggedPacketsPartVII, the triform to PressureLawsAndTaggedPacketsPartVIII, corrections, tokens and vocabularies to PressureLawsAndTaggedPacketsPartIX, and the tests at stations, the proof of DigitSupply and the proof of the gate step to PressureLawsAndTaggedPacketsPartX; each builds on the sections above, and this roadmap states none of their results. The still functions of a hue are defined in PressureLawsAndTaggedPacketsPartV §3.6(a); that they form a K-subalgebra, whose closure under products rests on 1.5(e), is stated by PressureLawsAndTaggedPacketsPartX.
- The gate calculus of the family is at the prime 2: here 2 enters only through the focus modes of PressureLawsAndTaggedPacketsPartV §4.8(b), whose admissible values form O_K[1/2]. The manuscript states its calculus for a general prime P, with operations of two and three slots indexed by lists of ratios, an identity on a common bit and two versions of its token lemma (OAI26RHE, Lemma 3.118, p. 246; Lemma 3.121, p. 250; Lemma 3.122, p. 251; the paragraph "Two slots", p. 252). This roadmap does not treat them.
- No zero of a zeta function, count of primes, Witt vector or norm on A occurs here. The comparison of 2.7 with bilinear Fourier multipliers (DispersiveHarmonicAnalysis §2.2) is not used.

## Exact supplier contracts

### From Mathlib

- `Real.exp`, `Real.add_one_le_exp` (x + 1 ≤ e^x for every real x; at x = −s it gives 1 − s ≤ e^(−s), as `Real.one_sub_le_exp_neg` states) and `Real.exp_one_gt_two` (2 < e), in 2.7(a) and 3.9(a).
- `sInf` on ℝ with `csInf_le` and `exists_lt_of_csInf_lt` (Order/ConditionallyCompleteLattice/Basic.lean), in 1.3(c).
- `exists_between` (a dense order has an element between any two), in 1.1(c).
- `Finset.Ico` and `Int.card_Ico` (board(N) has 2N elements), `Finset.sum_insert` and `Finset.abs_sum_le_sum_abs`, in 1.2(a), 2.7 and 3.9.
- `Nat.ceil` and `Nat.le_ceil`, in 3.10.
- `Filter.atTop`, `Filter.eventually_all` (finitely many eventual statements hold together, for a finite index type) and `Filter.eventually_ge_atTop`, in 2.7 and 2.8.
- `NumberField.RingOfIntegers`, `IsGalois` and `NumberField.IsTotallyComplex`, in 3.11 and 3.12.
- `norm_mul`, `norm_add_le` and `norm_sum_le` for the absolute value of ℂ, in 3.11.

### From Tau Ceti

No declaration is consumed.

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartV

- §2.3(a)–(c): tripods on a set J of axes with three rays per axis and an apartment a_l for each line; normals n = (G, v) with −n and sites; equivalent and compatible normals; the horizontal normal h, all frames giving equivalent ones; actions of a scene on a commutative K-algebra over a commutative ring K, by K-linear maps e_(G,U) with the laws of the identity on M_G, 0 on ∅, additivity over a cut, composition on cells, the unit, products and the one-sided tandem law; cut_n(c), "below (n, c)" and "under the ceiling (n, c)"; lines with −l, compatible lines and tilt_l(t), the normal of the frame of a_l with vector (t, 1).
- §2.3(d): stages over a field: admissible sums Tot (with Tot(0, 0), sums, uniqueness, products and the action), K-linear slices s_i (with Tot((s_i x)_i, x), keeping admissible sums, commuting with projections to cells, idempotent, each deciding every c ≠ 0), and K-linear high cuts high(l, t) (keeping admissible sums, commuting with slices, with cut_n(c) for c ≠ 0 and n compatible with tilt_l(t), and with high cuts of compatible lines, with high(l, t) + high(−l, −t) = id and high(l, t)x under the ceiling (tilt_l(t), 0)).
- §2.3(e): ports (containing 0, closed under sums, negatives, admissible sums, slices and horizontal cuts), safe, All and ideal ports; cap(n, c), the set of elements under the ceiling (n, c), with the claim that it is a port; Ge(r) = cap(−h, −r), Le(r) = cap(h, r), rates, slices at a rate, positive elements, points, "lies on", Mark(l, a) = cap(tilt_l(0), −a), Slope(l, a, x), rooted elements, hues (ports that are All and ideals) and the trivial hue {0}.
- §2.3(f): for c ≠ 0, the split cut_n(c) + cut_(−n)(−c) = id and idempotence; equal cuts of equivalent normals at c ≠ 0; commuting cuts of compatible normals at nonzero bounds, of a normal of a frame G with every e_(G,U) for U a cell, and of horizontal normals with every e_(G,U); compatibility of the tilts of compatible lines, tilt_(−l)(t) equivalent to −tilt_l(−t), and the sites of tilt_l(t) and −tilt_l(t).
- §2.4(a)–(c): watches (stages with a K-algebra map e from signals whose values are positive and rooted), games with costed steps, Win and Get(g, Π) = Win(e^(−g), Π), integer signals of size w, Slope_w; live games, with the compact move (Get(g, Slope(l, −e^(32g), x) at every watch) for x integer of size g ≥ 1) and the split move at a slope t; and the rules of Win and Get (bind with c + 1 ≤ a, two tasks at c + 1, n tasks at a when n ≤ e^(a − b), and tasks at a + c_i with Σ_i e^(−c_i) ≤ 1).
- §4.8(b): modes wide and focus(σ), admissible values (O_K and O_K[1/2]), active embeddings, Digits(z, H, D, w, S) with bits, coefficients and costs, "z digitizes at (H, D)", and DigitSupply, all for a number field K. 3.11 states the definitions for every field K, with O_K the integral closure of ℤ in K (Mathlib `NumberField.RingOfIntegers`), as OAI26lib states them in Sharp/Zoom.lean; they use of K only Arch K, O_K and O_K[1/2]. DigitSupply is about number fields and is used only in 3.12(a).

### From TauCetiRoadmap.PressureLawsAndTaggedPackets

- Conventions: Arch K, the ring maps K → ℂ.
- §1.1: scenes, frames, momentum spaces M_G and sites; cells, among them the half-spaces {⟨v, ·⟩ < c} with v ≠ 0 and c ≠ 0, and intersections of cells.

## References

- [OAI26RHE] OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, OpenAI Math Release preprint, December 19, 2026 edition (repository openai/math, folder preprints/The-Riemann-hypothesis-for-elliptic-curves-over-Q-and-their-symmetric-powers-December-19-2026, paper.pdf). Machine-written, not peer reviewed. Cited by printed numbers: 3.6.3 with Definition 3.114 (p. 244), the paragraphs "Frequency and slope on a fine grid" and "Binning and sign choices" with Definition 3.115 (p. 245), "Uniform formulas and costs" (p. 246); 3.6.4 with Definition 3.116 and Lemma 3.118 (p. 246); 3.6.5 with Definition 3.120 and Lemma 3.121 (p. 250), Lemma 3.122 with its proof and the paragraph "Selecting one fraction" (pp. 251–252), Definition 3.123 and the paragraph "Two slots" (p. 252).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI/NumberTheory, commit 25d68c0 (Lean 4 with Mathlib; machine-written, not refereed). Consulted as text for definitions and routes; the sections name the files and declarations under RankCircuits: Sharp/Gate/Planes.lean, Stage.lean, Rates.lean, Boxes.lean, Form.lean, Track.lean, Knife.lean, Recipe.lean, Game.lean, Scatter.lean, SmallSelector.lean, Width.lean, Selector.lean and CutWord.lean; Sharp/Zoom.lean and Sharp/Half.lean; Sharp/Test/Frozen.lean; Spectrum/Action.lean.
