# Roadmap: pressure laws and tagged packets, part VII

**Summary.** The programme this roadmap serves ends in three results that the source collection's formal assemblies reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions); the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). They rest on the packet estimates of the family PressureLawsAndTaggedPackets, whose gate step PressureLawsAndTaggedPacketsPartV states and PressureLawsAndTaggedPacketsPartX proves; this seventh part provides the power lemma at the prime 2, the prefix code and the seed transaction, on which PressureLawsAndTaggedPacketsPartIX builds the prefix of its perturbation gate and PressureLawsAndTaggedPacketsPartX the seed gate of that proof.

The setting is a *stage* R over a field K, a commutative K-algebra with slices and horizontal cuts on which an element may have a *rate*, and the *selector* of a knife d = (t, η), which keeps the slice of a product at a point of rate r when its first factor has rate above (t + η)r and drops it below (t − η)r. The *tie* of x and y at a point is their product cut to the point, minus the selections of x against y and of y against x at t = 1/2; it vanishes on every pair of slices whose rates are not both near r/2. In a *live game* signals are bought at a cost and read into stages by watches.

Its headline theorems:
- *The diagonal lemma.* At t = 1/2, let P, Q be All ports with P·P ⊆ Q, and V, W ports such that Q ∋ u gives V ∋ u + u, and P ∋ u with V ∋ u² gives W ∋ u. If x is positive and lies on P, and a tie of x with itself lies on V, then x lies on W.
- *The power lemma at 2.* In a live game, for a mode with fuel C, signals x and p of width w, g ≥ 32 and L = 2^k, one buys at cost 4L·e^(−g) signals y_0, …, y_L of width Lw + (L − 1)·2Cg that form a row at every watch: in every track in which p has order 0 everywhere and x has order 1 on a window of log frequency, y_m has order m on that window shifted by log L and narrowed by 4L·e^(−g); y_m ≡ a^m·y_0 modulo every hue in which x ≡ a·p; and y_0 is pure of order L over p: on any layers, an exact level l of p gives y_0 the exact level Ll.
- *Recovery.* For layers with a decoding structure at ϖ, and outputs u_i pure of order L over inputs p_i of level 0 (i < L), level Ln of Σ_i ϖ^i·u_i forces level n on every p_i.
- *The seed transaction.* In a live game over a number field K, for prefix fuel at ϖ ∈ O_K with constant B, D ≥ B, 0 < ε ≤ 1, and m ≤ L with L a power of 2, one buys at cost 0.9·Lε, from L integral inputs and L integral fillers with values in the Hartley cube of side e^w (abs(Re σ(y) + Im σ(y)) ≤ e^w/2 at every embedding σ), an integral signal with values in the Hartley cube of side e^(Lw + LD·log(2L/ε)) that stands in the prefix relation of order m with them at every watch.

Stages, watches, games and modes come from PressureLawsAndTaggedPacketsPartV; the calculus on one stage, the selector, widths, fuel and the move that buys a selection from PressureLawsAndTaggedPacketsPartVI; Hartley cubes and scales from PressureLawsAndTaggedPackets; the finiteness of algebraic integers with bounded conjugates from Mathlib. PressureLawsAndTaggedPacketsPartVIII carries the ternary step of the same calculus.

## How to read the build

Below, Layer 1 treats the tie, the diagonal lemma and ties in a live game; Layer 2 layers on a stage, pure outputs, rows and the power lemma at 2; Layer 3 the prefix relation, decoding and the prefix code; Layer 4 integral signals, prefix fuel and the seed transaction. A comparison with the manuscript follows the layers. The construction of 2.7 makes the output y_m of a row an iterated tie of m factors x and L − m factors p.

## Conventions

- **Sources and status.**
  - OAI26RHE is the manuscript, cited by printed numbers. OAI26lib is its formal library at commit 25d68c0; its locators are paths under lean/OAI/NumberTheory/RankCircuits/Sharp/Gate (written Gate/), and, for the two Hartley bounds of 4.12, under lean/OAI/NumberTheory/RankCircuits (written RankCircuits/), followed by declaration names, in plain type. They are the library's names, not Lean names of this roadmap. Both are machine-written and unrefereed.
  - Every section carries a status. *T1*: the route written is complete from Mathlib, the cited sections of other roadmaps and earlier sections, with every numerical inequality the route uses written out. *T2*: the statement is exact and the route is an outline naming the steps in order with what each takes; no section of this roadmap has status T2. A part of a section without a theorem has status *definition*. Nothing is built from the library: it is consulted as text, and "proved in the collection's Lean development" means that the library has a declaration with a closed term for the statement. A statement only the manuscript makes is said to be one that the manuscript states.
- **Numbering.** The family's common numbering gives the sections of this roadmap the numbers §1–§13, and the other parts of the family cite those numbers. Here the minor id is that number, and every clause keeps its letter:

  | Common numbering | Here | Subject |
  | --- | --- | --- |
  | §§1–4 | 1.1, 1.2, 1.3, 1.4 | the tie; what a tie carries; the diagonal lemma; ties in a live game |
  | §§5–7 | 2.5, 2.6, 2.7 | layers and pure outputs; rows; the power lemma at 2 |
  | §§8–10 | 3.8, 3.9, 3.10 | the prefix relation; decoding; the prefix code |
  | §§11–12 | 4.11, 4.12 | integral signals and prefix fuel; the seed transaction |
  | §13 | Comparison with the manuscript | the manuscript's power lemma and encoding of digits |

  A citation "§n" or "§n(x)" of this roadmap in another part of the family means the section with minor id n and its clause (x); "Notation" means these Conventions, and "(R5)" for the name Bound means the bullet on Bound below. The clauses 3.10(b), 4.11(e) and 4.12(c) are the general forms stated beside 3.10(a), 4.11(c) and 4.12(b), each of which follows from its general form.
- **The family.** The roadmap PressureLawsAndTaggedPackets has twelve parts: Part I is PressureLawsAndTaggedPackets, and Parts II–XII are PressureLawsAndTaggedPacketsPartII, …, PressureLawsAndTaggedPacketsPartXII. Their subjects: I, worlds, flows and the analytic half; II, costs from prices; III, signal algebras, worlds and Witt prisms; IV, desks, laws, harvest, rebates, Gaussian stocks and sectors; V, decks, gates and engines; VI, the stage calculus and the binary selector; VII, the power lemma at 2, the prefix code and the seed transaction; VIII, triforms, separation and folios; IX, the token recursion, vocabularies and the lane of the perturbation gate; X, tests, digits, layouts and the proof of the gate step; XI, high frequencies; XII, the coarse step, the cut and packets.
- **The parts of the family cited here.** PressureLawsAndTaggedPackets (Part I) is cited at its README ids: §2.9 (Scale and Cube) and §1.10 (the Hartley bound), with its Conventions for Arch K and the Hartley coordinate. PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartVI are cited by the ids that the family's common numbering gives them, the minor id being the common number: Part V's §§3, 4 and 8 are cited as its sections 2.3, 2.4 and 4.8, and Part VI's §§2, 3, 5, 6, 7, 11 and 12 as its sections 1.2, 1.3, 1.5, 1.6, 2.7, 3.11 and 3.12, each with its clause letters.
- **What is taken from Part VI.** The routes use these statements of PressureLawsAndTaggedPacketsPartVI and restate none of them:
  - §1.2 and its clause (b): a port P is *scalar* when cx ∈ P for every x ∈ P and c ∈ K, and P·Q ⊆ V means xy ∈ V for x ∈ P and y ∈ Q; a port contains the finite sums of its members, a port containing every slice s_i x contains x, and an ideal port is scalar; ⊤ = A and ⊥ = {0} are All ideal ports.
  - §1.3(a), (c), (d): the horizontal cuts below(c) = cut_h(c) and above(c) = cut_(−h)(−c), the ports Lt(c) and Gt(c) of the elements they fix (all of A at c = 0), and slab(a, b) = above(a)∘below(b), with their laws: for c ≠ 0, below(c)x + above(c)x = x, below(c)x ∈ Lt(c), above(c)x ∈ Gt(c), each cut is the identity on its own port and 0 on the other, Lt(c) ⊆ Le(c), Gt(c) ⊆ Ge(c), every port is closed under both cuts, which commute with the slices; Lt(c)·Lt(d) ⊆ Lt(c + d) and Gt(c)·Gt(d) ⊆ Gt(c + d) for c, d ≠ 0; Ge(a)·Ge(b) ⊆ Ge(a + b) and Le(a)·Le(b) ⊆ Le(a + b); Lt, Gt, Le and Ge are All and scalar; 1 has rate 0; the location of a rate (a nonzero slice s_i x in Ge(a) ∩ Le(b) puts slice i at a rate in [a, b]); slab(a, b)x ∈ Gt(a), and ∈ Lt(b) when a ≠ 0; the slab criterion (x lies on P when P ∋ slab(a, b)x for all 0 < a < b, and P ∋ slab(a, b)x when x lies on P and a, b > 0); s_p(1) = 0 at every point; "lies on P" is closed under sums, differences, finite sums and, for a scalar port, multiplication by elements of K.
  - §1.5(a), (b), (d): Hardy ports, with every All port Hardy; forms, with multiplication, a form followed by a slice, sums, differences and flips of forms; the form property (f(x, y) ∈ V for Hardy P, Q, V with P·Q ⊆ V, x ∈ P, y ∈ Q); the expansion of a form all of whose values have rate r over the pairs of slices at rates a, b ≥ 0 with a + b = r.
  - §1.6(a), (b): Like_h, written x ≡ y mod h (x − y lies on h), with its laws; tracks T(k, r), each All and scalar, with T(0, 0) = A and T(j, a)·T(k, b) ⊆ T(j + k, a + b); On_T and Window_T with their laws.
  - §2.7(b), (c): knives, lo and hi, the selector select_(N,p), a form all of whose values have rate r_p, equal to s_p(xy) for x of rate above hi(r_p) and to 0 for x of rate below lo(r_p); Cuts_d.
  - §3.11 and its clause (a): widths, Bound and their laws.
  - §3.12 and its clause (c): Fuel(z, C) and the selector move.
- **Stages, points and ports.** K is a field and R a stage over K (PressureLawsAndTaggedPacketsPartV §2.3), with algebra A, slices s_i (i ∈ I) and the horizontal normal h. The set J of axes on which stages carry their tripods, and the spindle ι ∈ J on which Hardy ports, forms and the selector depend, are those fixed in the Conventions of PressureLawsAndTaggedPacketsPartVI, whose cited sections hold for every such choice; the family uses J = {0, …, 6} with ι = 6. An element x has rate r when x ∈ Ge(r) ∩ Le(r), and is *positive* when x ∈ Ge(0). A *point* p = (i_p, r_p) has r_p > 0 and slice i_p at rate r_p; s_p is the slice s_(i_p) (also written e_p). x *lies on* a port P when s_p x ∈ P at every point p; P·Q ⊆ V means xy ∈ V for x ∈ P and y ∈ Q (PressureLawsAndTaggedPacketsPartVI §1.2). A *hue* h is an All ideal port (PressureLawsAndTaggedPacketsPartV §2.3(e)). The letter h names the horizontal normal only inside the horizontal cuts cut_(±h) and the words "horizontal normal"; everywhere else it names a hue (PressureLawsAndTaggedPacketsPartVI writes hues χ).
- **Knives.** A knife is d = (t, η) with 0 < η < t and t + η < 1, lo(r) = (t − η)r and hi(r) = (t + η)r (PressureLawsAndTaggedPacketsPartVI §2.7). At t = 1/2, lo(r) + hi(r) = r for every r. Witness: for d = (1/2, 0.1) and r = 1, lo(1) = 0.4 and hi(1) = 0.6; for d = (0.6, 0.1), lo(1) + hi(1) = 1.2.
- **Games and watches.** A game G over K has signals Ω → K; a watch (R, e) is a stage R with a K-algebra map e from signals to A whose values are positive and rooted (PressureLawsAndTaggedPacketsPartV §2.4(a)); the routes below use only that they are positive. Win(c, Π) and Get(g, Π) = Win(e^(−g), Π) are those of PressureLawsAndTaggedPacketsPartV §2.4, with the rules of its clause (c); "at every watch of the scope" means at every watch of every scope U for which the purchased predicate Π(U) is asked.
- **Modes, widths and Bound.** Modes are wide or focus(σ), with admissible elements and active embeddings (PressureLawsAndTaggedPacketsPartV §4.8(b)). PressureLawsAndTaggedPacketsPartV defines them for a number field; for a field K that is not a number field (Layers 1–3 allow any field) they are read as in PressureLawsAndTaggedPacketsPartVI §3.11, with O_K the integral closure of ℤ in K and the active embeddings among the ring maps K → ℂ, of which a field of positive characteristic has none. Width(z, w, x) is PressureLawsAndTaggedPacketsPartVI §3.11 and Fuel(z, C) is PressureLawsAndTaggedPacketsPartVI §3.12. Fuel(z, C) gives C ≥ 10⁶ + 1; the routes use of it only C ≥ 1, and a Check that computes at C = 1 tests that inequality at its edge, not an instance of Fuel. For a mode z, a real b and c ∈ K, *Bound(z, b, c)* is that of PressureLawsAndTaggedPacketsPartVI §3.11: c is admissible in z and abs(σ(c)) ≤ e^b at every active σ. It is the condition on constants in the scaling law of widths (PressureLawsAndTaggedPacketsPartVI §3.11(a): Bound(z, b, c) and Width(z, a, x) give Width(z, b + a, cx)). In the wide mode it says c ∈ O_K and abs(σ(c)) ≤ e^b for every σ ∈ Arch K. Witness: over ℚ(i), Bound(wide, 1, 1 + i) holds, since abs(σ(1 + i)) = √2 ≤ e at both embeddings, and Bound(wide, 1, (1 + i)/2) fails, (1 + i)/2 not being integral.
- **Number fields.** For a number field K, Arch K is the set of ring maps K → ℂ and O_K is Mathlib's `NumberField.RingOfIntegers`. The Hartley coordinate is har_σ(y) = Re σ(y) + Im σ(y) (PressureLawsAndTaggedPackets, Conventions); Cube(w) of y ∈ O_K means abs(har_σ(y)) ≤ e^w/2 for every σ ∈ Arch K, and Scale(m, L, a) means m > 0, L a power of 2, m ≤ L ≤ 2m and a > 0 (PressureLawsAndTaggedPackets §2.9).
- **Limits, indices and logarithms.** "For all large N" is Mathlib's filter `Filter.atTop` on ℕ. Families indexed by i < L are indexed by {0, …, L − 1}, and Σ_i runs over i < L. Logarithms are natural, and log 0 is read as 0, as Mathlib's `Real.log` has it; it occurs only in Row (2.6(a)) and Prefix (3.8(a)) at L = 0, where no stated result depends on it, since 2.6(b) has L = 1, 2.6(d) has L ≥ 1, and 3.8(b)–(c) and 3.9(c)–(d) are about an empty family at L = 0. In 2.7, m − L is read as 0 when m ≤ L.
- **What does not occur.** No section of this roadmap uses a zero of a zeta function, the prime-count statement P(σ) of RankAndOrderOfVanishing §4.1, a prism, a world or an ultrafilter: every statement is about an abstract stage, a live game, or integral signals of a number field. The ultrafilter of the programme enters in the germ stage on which the gate step evaluates its watches, PressureLawsAndTaggedPacketsPartV §2.5.
- **Words with other meanings.** *Layers on a stage* (2.5) are not the layer structures at 2 of PressureLawsAndTaggedPacketsPartIII §4.10, nor the layers of this README. Near(r, a) of 1.1 is not the Near(l, ε, a, x) of PressureLawsAndTaggedPacketsPartVIII. The *prefix relation* and the *prefix code* (3.8, 3.10) are not the prefix codes of words over an alphabet of EntropyAndSourceCoding §2.1, the prefix codes of initial segments of streams of TypeTwoComputability §0.2, or the prefix code of a layout (PressureLawsAndTaggedPacketsPartV §4.8(c)). *Prefix fuel* (4.11(b)) is a pair that contains Fuel(wide, C) and is not it. A *lane* is a lane of a batch (PressureLawsAndTaggedPackets §1.10) or of a layout (PressureLawsAndTaggedPacketsPartV §4.8(c)). The letter z names a mode in Width(z, ·, ·), Fuel(z, ·) and Bound(z, ·, ·) (1.4, 2.7, 3.10), a real number, the centre of a window, in Window_T(·, z, ·, ·) (2.6), and an element elsewhere (1.1–1.3, 4.12).

## Layer 1: ties at one half

This layer defines the tie of two elements at a point, proves that at t = 1/2 it is controlled by the pairs of slices near half the output rate, transports it along ports, ideals and hues, proves the diagonal lemma, and buys a tie of two signals in a live game. R is a stage over a field K throughout.

### 1.1 The tie at one half

Let d = (t, η) be a knife.

**(a) Definitions.** For N ∈ ℕ, a point p and x, y ∈ A, the *tie* is tie_(N,p)(x, y) = s_p(xy) − select_(N,p)(x, y) − select_(N,p)(y, x). For reals r and a, Near(r, a) holds when lo(r) ≤ a ≤ hi(r). For x, y, z ∈ A, Tied(x, y, z) holds when, for all large N, s_p z = tie_(N,p)(x, y) at every point p; Tied_d names the knife where it matters.

**(b) Form and rate.** tie_(N,p) is symmetric (tie_(N,p)(x, y) = tie_(N,p)(y, x)) and a form, and all its values have rate r_p. If r > 0 and Near(r, a), then a > 0.

**(c) Near legs.** Let t = 1/2. If x has rate a, y has rate b, a + b = r_p and tie_(N,p)(x, y) ≠ 0, then Near(r_p, a).

**(d) Localisation.** Let t = 1/2, x and y positive and V a port. If V contains tie_(N,p)(s_u x, s_v y) for all points u, v with r_u + r_v = r_p, Near(r_p, r_u) and Near(r_p, r_v), then V contains tie_(N,p)(x, y). In particular, if P, Q, V are All ports with P·Q ⊆ V, x lies on P and y lies on Q, then V ∋ tie_(N,p)(x, y).

Route.
- (b) Symmetry: A is commutative, so s_p(xy) = s_p(yx), and the two selector terms exchange. The tie is multiplication followed by the slice s_p, minus the selector, minus its flip, and these are forms whose differences are forms (PressureLawsAndTaggedPacketsPartVI §§1.5(b) and 2.7(b)). s_p(xy) has rate r_p, as slice i_p is at rate r_p; every value of the selector has rate r_p (PressureLawsAndTaggedPacketsPartVI §2.7(b)); Ge(r_p) and Le(r_p) are ports, closed under differences. Near: a ≥ lo(r) = (t − η)r > 0.
- (c) At t = 1/2, lo(r_p) + hi(r_p) = (1/2 − η)r_p + (1/2 + η)r_p = r_p. If a < lo(r_p), then b = r_p − a > hi(r_p), so select(x, y) = 0 and select(y, x) = s_p(yx) (PressureLawsAndTaggedPacketsPartVI §2.7(c)), and the tie is s_p(xy) − s_p(yx) = 0. If a > hi(r_p), then b < lo(r_p), select(x, y) = s_p(xy) and select(y, x) = 0, and the tie is again 0.
- (d) By (b) and the expansion of a form over pairs of slices (PressureLawsAndTaggedPacketsPartVI §1.5(d)), it suffices that V ∋ tie(s_i x, s_j y) for all slices i, j at rates a, b ≥ 0 with a + b = r_p. A zero value lies in V. Otherwise (c) gives Near(r_p, a), and by symmetry tie(s_j y, s_i x) ≠ 0 gives Near(r_p, b); a, b > 0 by (b), so u = (i, a) and v = (j, b) are points with s_u x = s_i x and s_v y = s_j y, and the hypothesis applies. Second sentence: P ∋ s_u x and Q ∋ s_v y, All ports are Hardy (PressureLawsAndTaggedPacketsPartVI §1.5(a)), and the tie is a form.

*Needs:* PressureLawsAndTaggedPacketsPartV §2.3; PressureLawsAndTaggedPacketsPartVI §§1.2, 1.3, 1.5 and 2.7; Mathlib `Filter.atTop`.

Locators: OAI26lib Gate/Tie.lean (Knife.tie, Knife.Near, Near.pos, Knife.Tied, symmetric, tie_form, tie_rate, near, tie_port, tie_on). The tie is the library's form of the manuscript's example with two factors, whose two subtractions are the two selections at t = 1/2, and (c) is the observation there that, for a factor whose rate is off the band [lo(r), hi(r)], one of the two selections is the whole cut product and the other vanishes (OAI26RHE, Example 3.119, p. 247). For comparison only: the tie keeps what is left of a product once the two pieces with one factor at the higher frequency are taken away, the shape of the resonant term of a paraproduct decomposition (PDE §7.3; DispersiveHarmonicAnalysis §2.2 states the Coifman–Meyer bounds for bilinear Fourier multipliers). Nothing of those sections is used: there are no norms here, and the cuts are exact.

*Status:* (a) definitions; (b)–(d) T1.

**Checks.**
- *The knife at one half.* For d = (1/2, 0.1) and r_p = 1: lo = 0.4 and hi = 0.6. Rates a = 0.3 and b = 0.7 have a < lo and b > hi, so select(x, y) = 0, select(y, x) = s_p(yx) and the tie is s_p(xy) − s_p(yx) = 0, as (c) asks of a leg that is not near.
- *Why t = 1/2.* For d = (0.6, 0.1), lo(1) = 0.5 and hi(1) = 0.7. Rates a = 0.4 and b = 0.6 give select(x, y) = 0, but b lies in the band [lo, hi], where the selector is fixed by slope cuts on the spindle and not by the rates (PressureLawsAndTaggedPacketsPartVI §2.7(c)); so no law of the selector makes the tie s_p(xy) − select(y, x) vanish, although a = 0.4 is not near. Off t = 1/2, lo(r) + hi(r) = 2tr ≠ r, and for r > 0 one of the two implications of the route of (c) fails: a < lo(r) gives b > (1 − t + η)r, which is at least hi(r) only when t ≤ 1/2, and a > hi(r) gives b < (1 − t − η)r, which is at most lo(r) only when t ≥ 1/2. The instance above is the first failure (t > 1/2). For the second, take d = (0.4, 0.1) and r = 1, so lo(1) = 0.3 and hi(1) = 0.5: a = 0.2 still forces b = 0.8 > 0.5, but a = 0.6 > 0.5 gives b = 0.4 in the band, select(x, y) = s_p(xy), and the tie is −select(y, x), which no law of the selector makes vanish.
- *Near at r ≤ 0.* Near(0, 0) holds, as lo(0) = hi(0) = 0, and 0 is not positive: (b) needs r > 0. For r < 0, lo(r) > hi(r) and Near(r, a) holds for no a.
- *The unit.* tie_(N,p)(1, 1) = 0 at every point: s_p(1) = 0 (PressureLawsAndTaggedPacketsPartVI §1.3(d)), and 1 has rate 0 < lo(r_p) (PressureLawsAndTaggedPacketsPartVI §1.3(a)), so both selector terms vanish. (b) agrees: 0 has every rate.

### 1.2 What a tie carries

Let d be a knife with t = 1/2, and Tied(x, y, z) with x, y positive (in (a)–(c)).

**(a) At a point.** Let p be a point and V an All port such that, for all points u, v with r_u + r_v = r_p, Near(r_p, r_u) and Near(r_p, r_v), there are All ports P, Q with P·Q ⊆ V, P ∋ s_u x and Q ∋ s_v y. Then V ∋ s_p z.

**(b) Along ports.** If P, Q, V are All ports with P·Q ⊆ V, x lies on P and y lies on Q, then z lies on V. If P is an All ideal port and x lies on P, then z lies on P.

**(c) Differences.** If moreover Tied(x′, y′, z′) with x′, y′ positive, P is an All ideal port, and x − x′ and y − y′ lie on P, then z − z′ lies on P.

**(d) Scalars.** For any knife and any x, y, z ∈ A, positive or not, Tied(x, y, z) and a, b ∈ K give Tied(ax, by, (ab)z).

Route. Tied gives some N with s_p z = tie_(N,p)(x, y) at every point p.
- (a) 1.1(d) at that N: for each pair u, v the hypothesis gives ports P, Q, Hardy as All ports are, through which the form property puts tie(s_u x, s_v y) in V.
- (b) (a) with the same P, Q for all u, v, at every point. For the second sentence take Q = A, which is All (PressureLawsAndTaggedPacketsPartVI §1.2(b)), and V = P, with P·A ⊆ P as P is an ideal.
- (c) Take N with both equations (two sets of the filter atTop meet). x − x′ is positive, as Ge(0) is a port and so closed under differences; tie(x − x′, y) ∈ P by 1.1(d) with the ports P, A, P, and tie(x′, y − y′) ∈ P with A, P, P. By bilinearity their sum is tie(x, y) − tie(x′, y′) = s_p(z − z′).
- (d) At every N where the equation holds: the tie is bilinear over K and s_p is K-linear.

*Needs:* 1.1; PressureLawsAndTaggedPacketsPartV §2.3; PressureLawsAndTaggedPacketsPartVI §§1.2, 1.3, 1.5 and 2.7; Mathlib `Filter.atTop`.

Locators: OAI26lib Gate/Tie.lean (Tied.localize, Tied.on, Tied.ideal, Tied.congr, Tied.scale).

*Status:* T1.

**Checks.**
- *Bilinear, not linear.* By (d) with a = b = 2, Tied(x, y, z) gives Tied(2x, 2y, 4z). Over a field of characteristic other than 2, a law giving Tied(cx, cy, cz) (the tie read as linear in the pair) would ask s_p(2z) = s_p(4z), which fails at every point p with s_p z ≠ 0.

### 1.3 The diagonal lemma

Let d be a knife with t = 1/2; P, Q All ports with P·P ⊆ Q; V, W ports such that Q ∋ u gives V ∋ u + u, and P ∋ u with V ∋ u² gives W ∋ u. If x is positive and lies on P, Tied(x, x, z) and z lies on V, then x lies on W.

Route. Fix N with s_p z = tie_(N,p)(x, x) at every point p; the ties below are at (N, p).
- *Step 1, a horizontal cut.* Let x be positive and on P, c ≠ 0 and V ∋ tie(x, x); put u = below(c)x and v = above(c)x. Then u + v = x, and u, v are positive and lie on P, since both cuts keep every port and commute with the slices (PressureLawsAndTaggedPacketsPartVI §1.3(a)); so Q ∋ tie(u, v) by 1.1(d) with the ports P, P, Q. Bilinearity and symmetry give tie(x, x) = tie(u, u) + tie(v, v) + 2·tie(u, v), so V ∋ tie(u, u) + tie(v, v) = tie(x, x) − (tie(u, v) + tie(u, v)). The form property with the All ports Lt(c), Lt(c), Lt(2c) puts tie(u, u) in Lt(2c), and likewise tie(v, v) ∈ Gt(2c). As 2c ≠ 0, below(2c) maps the sum to tie(u, u) and above(2c) maps it to tie(v, v), and V is closed under both: V ∋ tie(u, u) and V ∋ tie(v, v).
- *Step 2, slabs.* By the slab criterion (PressureLawsAndTaggedPacketsPartVI §1.3(d)) it suffices that W ∋ y = slab(a, b)x for 0 < a < b; P ∋ y. At each point p, V ∋ s_p z = tie(x, x); Step 1 at c = b gives V ∋ tie(below(b)x, below(b)x), and Step 1 for below(b)x (positive, on P) at c = a gives V ∋ tie(y, y). The selector is a form, so Q ∋ select(y, y), and s_p(y²) = tie(y, y) + (select(y, y) + select(y, y)) ∈ V.
- *Step 3, slices of y².* y ∈ Gt(a) ⊆ Ge(a) and y ∈ Lt(b) ⊆ Le(b), so y² and each of its slices lie in Ge(2a) ∩ Le(2b); a nonzero slice s_i(y²) is at a rate r ∈ [2a, 2b] (PressureLawsAndTaggedPacketsPartVI §1.3(c)), r ≥ 2a > 0, so (i, r) is a point and V ∋ s_i(y²) by Step 2. A port containing every slice of an element contains it (PressureLawsAndTaggedPacketsPartVI §1.2(b)), so V ∋ y², and P ∋ y gives W ∋ y.

*Needs:* 1.1; PressureLawsAndTaggedPacketsPartV §2.3; PressureLawsAndTaggedPacketsPartVI §§1.2, 1.3, 1.5 and 2.7.

Locators: OAI26lib Gate/Tie.lean (split_diag, a private lemma; Knife.diagonal). The lemma is the half "level of the input from the level of the output" of the equality between the level of the output and P times the level of the input in the manuscript's power lemma, for a tie of a signal with itself (OAI26RHE, Lemma 3.118, p. 246, with the paragraph on exact divisibility in its proof, p. 249); 2.5(c) reads it with P = B_k, Q = B_(2k), V = B_(2k+1) and W = B_(k+1) at k = Ln.

*Status:* T1.

**Checks.**
- *The algebra behind the hypothesis on P, V and W.* In a commutative ring S with ϖ a nonzerodivisor and S/ϖS reduced, x ∈ ϖ^k S and x² ∈ ϖ^(2k+1) S give x ∈ ϖ^(k+1) S: write x = ϖ^k y; then ϖ^(2k)y² ∈ ϖ^(2k+1)S, so y² ∈ ϖS as ϖ is a nonzerodivisor, and y ∈ ϖS by reducedness. In S = ℤ with ϖ = 2 and k = 1, x = 4 has x² = 16 ∈ 8ℤ and x ∈ 4ℤ, while x = 2 has x² = 4 ∉ 8ℤ. This algebra is not used: the hypothesis is the clause strict of 2.5(a).
- *Reducedness is needed.* In S = ℤ with ϖ = 4, where ℤ/4ℤ is not reduced, x = 2 lies in 4⁰ℤ and x² = 4 in 4¹ℤ, but x ∉ 4ℤ. So the hypothesis on P, V and W is a real constraint, which the powers of 4 in ℤ fail.

### 1.4 Ties in a live game

Let G be a live game over K, z a mode, Fuel(z, C), g ≥ 32, d a knife (any t) with e^(−g) ≤ η, and x, y signals with Width(z, a, x) and Width(z, b, y). Then Get(g, Π), where Π(U) says: some signal q with Width(z, a + b + 2Cg, q) has Tied_d(e(x), e(y), e(q)) at every watch (R, e) of U.

Route. 32 ≤ g + 1 and e^(−(g+1)) ≤ e^(−g) ≤ η, so the selector move (PressureLawsAndTaggedPacketsPartVI §3.12(c)) at g + 1 gives Get(g + 1) of a signal u with Width(z, a + b + C(g + 1), u) and Cuts_d(e(x), e(y), e(u)), and Get(g + 1) of a signal u′ with Width(z, b + a + C(g + 1), u′) and Cuts_d(e(y), e(x), e(u′)); both at once give Get(g), as g + 1 ≤ g + 1 (the rule for two tasks under Get, PressureLawsAndTaggedPacketsPartV §2.4(c)). Put q = xy − u − u′. Width (PressureLawsAndTaggedPacketsPartVI §3.11(a)): xy has width a + b ≤ a + b + C(g + 1); minus u, width a + b + C(g + 1) + 1; minus u′, width a + b + C(g + 1) + 2 ≤ a + b + 2Cg, since C + 2 ≤ Cg (C(g − 1) ≥ 31 ≥ 2, by C ≥ 1 and g ≥ 32). At a watch (R, e), e being a K-algebra map, for every N large for both selections and every point p: s_p e(q) = s_p(e(x)e(y)) − select_(N,p)(e(x), e(y)) − select_(N,p)(e(y), e(x)) = tie_(N,p)(e(x), e(y)).

*Needs:* 1.1; PressureLawsAndTaggedPacketsPartV §§2.3 and 2.4; PressureLawsAndTaggedPacketsPartVI §§2.7, 3.11 and 3.12.

Locators: OAI26lib Gate/Tie.lean (Game.tie).

*Status:* T1, from the selector move of PressureLawsAndTaggedPacketsPartVI §3.12(c).

**Checks.**
- *The width margin.* At C = 1 (the edge of C ≥ 1, which is all the route uses; a fuel has C ≥ 10⁶ + 1) and g = 32, C(g + 1) + 2 = 35 ≤ 64 = 2Cg. The margin needs C(g − 1) ≥ 2: at C = 1 and g = 2 it would fail, and g ≥ 32 is also what the selector move asks.
- *Two selections.* One selection does not give a tie: for d = (1/2, 0.1), r_p = 1 and rates 0.3 and 0.7, select(x, y) = 0 while select(y, x) = s_p(yx). The selector is not symmetric, so the flip needs its own move, u′.

### Examples

- The knives (1/2, 0.1) and (0.6, 0.1) at r = 1, and the unit (1.1, Checks).
- The arithmetic of 2-adic and 4-adic divisibility behind the diagonal lemma (1.3, Checks).

### Dependencies

1.1 needs PressureLawsAndTaggedPacketsPartV §2.3 and PressureLawsAndTaggedPacketsPartVI §§1.2, 1.3, 1.5 and 2.7. 1.2 needs 1.1, and PressureLawsAndTaggedPacketsPartV §2.3 and PressureLawsAndTaggedPacketsPartVI §§1.2, 1.3, 1.5 and 2.7. 1.3 needs 1.1, and PressureLawsAndTaggedPacketsPartV §2.3 and PressureLawsAndTaggedPacketsPartVI §§1.2, 1.3, 1.5 and 2.7. 1.4 needs 1.1, and PressureLawsAndTaggedPacketsPartV §§2.3 and 2.4 and PressureLawsAndTaggedPacketsPartVI §§2.7, 3.11 and 3.12. 1.2, 1.3 and 1.4 are independent of each other.

## Layer 2: layers, pure outputs, rows and the power lemma at 2

This layer defines layers on a stage, the levels they give and pure outputs, whose level is a fixed multiple of the level of an input; defines rows of near-diagonal products of an input x and a filler p; doubles a row by ties at one half; and buys rows of every length 2^k in a live game.

### 2.5 Layers on a stage and pure outputs

**(a) Layers.** *Layers* B on a stage R are ports B_n (n ∈ ℕ), each All, with:
- B_n′ ⊆ B_n for n ≤ n′;
- B_a·B_b ⊆ B_(a+b) (product);
- B_n ∋ u gives B_(n+1) ∋ u + u (twice);
- B_n ∋ u and B_(2n+1) ∋ u² give B_(n+1) ∋ u (strict).

Level_B(n, x) holds when x lies on B_n. Level(n, x) gives Level(m, x) for m ≤ n, and the x with Level(n, x) are closed under sums, differences and finite sums.

**(b) Pure outputs.** For L ∈ ℕ and p, y ∈ A, Pure(L, p, y) holds when:
- (quiet) for every hue h, if p lies on h, then y lies on h;
- (level) for all layers B and n ∈ ℕ, Level_B(n, p) gives Level_B(Ln, y);
- (next) for all layers B and n ∈ ℕ, Level_B(n, p) and Level_B(Ln + 1, y) give Level_B(n + 1, p).

Pure(1, p, p) holds.

**(c) Purity under a diagonal tie.** Let d be a knife with t = 1/2. If Pure(L, p, x), x is positive and Tied(x, x, y), then Pure(2L, p, y).

Route.
- (a) Pointwise from the port laws: lowering by the first law, and sums, differences and finite sums because "lies on B_n" is closed under them (PressureLawsAndTaggedPacketsPartVI §1.3(d)).
- (b) 1·n = n.
- (c) Quiet: if p lies on a hue h, then x lies on h, and 1.2(b) with the All ideal port h gives that y lies on h. Level: Level(n, p) gives Level(Ln, x), and 1.2(b) with P = Q = B_(Ln) and V = B_(Ln+Ln) gives Level(2Ln, y), and 2Ln = (2L)n. Next: given Level(n, p) and Level((2L)n + 1, y), apply 1.3 with P = B_(Ln), Q = B_(2Ln), V = B_(2Ln+1) and W = B_(Ln+1): P·P ⊆ Q is the product law, the hypothesis on Q and V is twice at 2Ln, that on P, V and W is strict at Ln, x lies on P, and y lies on V; so Level(Ln + 1, x), and the clause next of Pure(L, p, x) gives Level(n + 1, p).

*Needs:* 1.1, 1.2, 1.3; PressureLawsAndTaggedPacketsPartV §2.3; PressureLawsAndTaggedPacketsPartVI §§1.2, 1.3 and 2.7.

Locators: OAI26lib Gate/Crown.lean (Stage.Layers, Layers.Level, Level.lower, Level.add, Level.sub, Level.sum, Crown.Pure, Pure.refl, Pure.tie). Layers are the counterpart on a stage of the manuscript's levels in the power lemma (divisibility of the images of the projections by powers of an element T dividing P, with reduced quotient), with no greatest level; the clauses level and next of Pure stand for its equality between the level of the output and P times the level of the input, at P = 2 (OAI26RHE, Definition 3.117 and Lemma 3.118, p. 246).

*Status:* (a), (b) definitions; (c) T1.

**Checks.**
- *Trivial layers.* B_n = A for every n, and B_n = {0} for every n, satisfy the four laws (A and {0} are All ideal ports, PressureLawsAndTaggedPacketsPartVI §1.2(b)). For B_n = A every element has every level, and the level clauses of Pure hold for every y.
- *Pure is the level equality.* If p has level exactly l on B (Level(l, p) holds and Level(l + 1, p) fails) and Pure(L, p, y), then Level(Ll, y) holds and Level(Ll + 1, y) fails, since it would give Level(l + 1, p): y has level exactly Ll. So the output 0, which has every level, is not pure over an input of finite level: the clause next excludes it.
- *Twice pins the prime 2.* In ℤ₂ with the powers 2^nℤ₂ (the arithmetic that layers abstract; ℤ₂ is not a stage), u ∈ 2^nℤ₂ gives 2u ∈ 2^(n+1)ℤ₂. In ℤ₃ with the powers 3^nℤ₃, the law twice fails at n = 0 and u = 1, as 2 ∉ 3ℤ₃: layers sit at the prime 2.

### 2.6 Rows

Let L ∈ ℕ, η ∈ ℝ, x, p ∈ A and out : ℕ → A. A row records what the outputs of iterated ties of an input x and a filler p guarantee: out_m has order m in every track in which x has order 1 and p order 0, and out_m ≡ a^m·out_0 where x ≡ a·p, so that the other L − m factors of out_m are the filler's.

**(a) Definition.** Row(L, η, x, p, out) holds when:
- (pure) Pure(L, p, out_0);
- (specialize) for every hue h and a ∈ K with x ≡ a·p mod h, out_m ≡ a^m·out_0 mod h for every m ≤ L;
- (track) for every track T and z, ε ∈ ℝ, Window_T(1, z, ε, x) and On_T(0, p) give Window_T(m, z + log L, ε − 4ηL, out_m) for every m ≤ L.

**(b) Rows of length one.** If η ≥ 0, out_0 = p and out_1 = x, then Row(1, η, x, p, out).

**(c) A near leg in log frequency.** If d is a knife with t = 1/2 and η ≤ 1/8, r > 0 and Near(r, a), then abs(log a + log 2 − log r) ≤ 4η.

**(d) Doubling.** Let d be a knife with t = 1/2 and η ≤ 1/8, L ≥ 1, Row(L, η, x, p, u) with every u_m positive, and v : ℕ → A such that every m ≤ 2L has some i, j ≤ L with i + j = m and Tied(u_i, u_j, v_m). Then Row(2L, η, x, p, v).

Route.
- (b) Pure(1, p, p) by 2.5(b). Specialize: out_0 ≡ a⁰·out_0, and out_1 = x ≡ a·p = a·out_0. Track: On_T(0, p) gives the window of order 0 for every centre and radius; for m = 1, z + log 1 = z and ε − 4η ≤ ε, and a window passes to a smaller radius (PressureLawsAndTaggedPacketsPartVI §1.6(b)).
- (c) a > 0 by 1.1(b). From a ≤ (1/2 + η)r: 2a/r ≤ 1 + 2η ≤ 1 + 4η. From (1/2 − η)r ≤ a and η ≤ 1/8: (3/8)r ≤ a, so r ≤ 4a, and r ≤ 2a + 2ηr ≤ 2a + 8ηa, so r/(2a) ≤ 1 + 4η. Then log u ≤ u − 1 (Mathlib `Real.log_le_sub_one_of_pos`) at u = 2a/r and at u = r/(2a) bounds log a + log 2 − log r and its negative by 4η.
- (d) *Pure:* m = 0 forces i = j = 0, so Tied(u_0, u_0, v_0), and 2.5(c) gives Pure(2L, p, v_0). *Specialize:* let x ≡ a·p mod h and m = i + j. 1.2(d) gives Tied(a^i u_0, a^j u_0, a^(i+j) v_0); a^i u_0 and a^j u_0 are positive (Ge(0) is closed under scalars, PressureLawsAndTaggedPacketsPartVI §1.3(a)); u_i − a^i u_0 and u_j − a^j u_0 lie on h by the row u (i, j ≤ L); 1.2(c) with the All ideal port h gives v_m ≡ a^m v_0. *Track:* assume Window_T(1, z, ε, x) and On_T(0, p); let m = i + j and o a point with abs(log r_o − (z + log 2L)) ≤ ε − 8ηL. For q with Near(r_o, q), by (c), abs(log q − (z + log L)) ≤ abs(log q + log 2 − log r_o) + abs(log r_o − z − log 2 − log L) ≤ 4η + ε − 8ηL ≤ ε − 4ηL, the last as 4η ≤ 4ηL (L ≥ 1, η > 0). Apply 1.2(a) with V = T(m, r_o): for points q, q′ with r_q + r_q′ = r_o, both near, take P = T(i, r_q) and Q = T(j, r_q′), All, with P·Q ⊆ T(i + j, r_q + r_q′) = V (PressureLawsAndTaggedPacketsPartVI §1.6(b)); P ∋ s_q u_i and Q ∋ s_q′ u_j by the track clause of the row u at centre z + log L and radius ε − 4ηL. So s_o v_m ∈ T(m, r_o), which is Window_T(m, z + log 2L, ε − 4η·2L, v_m).

*Needs:* 1.1, 1.2, 2.5; PressureLawsAndTaggedPacketsPartV §2.3; PressureLawsAndTaggedPacketsPartVI §§1.2, 1.3, 1.6 and 2.7; Mathlib `Real.log_le_sub_one_of_pos`.

Locators: OAI26lib Gate/Crown.lean (Crown.Row, Row.single, log_near, Row.double). A row is the library's form of the manuscript's passage of tags of order q on an interval I/P, widened by the relative precision of the power lemma, to order Pq on I, at P = 2 and for every track (OAI26RHE, 3.6.8, the paragraph "Multiplying the order at a prime P", p. 259).

*Status:* (a) definition; (b)–(d) T1.

**Checks.**
- *The log bound at the edges of the band.* For η = 1/8 and r = 1: a = lo(1) = 3/8 gives abs(log(3/4)) ≈ 0.288, and a = hi(1) = 5/8 gives log(5/4) ≈ 0.223, both at most 4η = 0.5.
- *A wide knife breaks (c).* For the knife (1/2, 0.45) and r = 1, a = lo(1) = 0.05 is near, and abs(log 0.05 + log 2) = log 10 ≈ 2.303 > 4·0.45 = 1.8. So (c) needs a bound on η; the bound 1/8 gives r ≤ 4a.
- *The radii.* A row of length 1 has radius ε − 4η about z; one doubling gives length 2 and radius ε − 8η about z + log 2; two give length 4 and radius ε − 16η about z + log 4.

### 2.7 The power lemma at 2

Let G be a live game over K, z a mode, Fuel(z, C), x and p signals with Width(z, w, x) and Width(z, w, p), g ≥ 32 and L = 2^k for some k ∈ ℕ. Then Win(4L·e^(−g), Π), where Π(U) says: there are signals y_0, y_1, … with Width(z, Lw + (L − 1)·2Cg, y_m) for every m ≤ L and Row(L, e^(−g), e(x), e(p), (e(y_m))_m) at every watch (R, e) of U.

Route. e^(−g) ≤ e^(−32) ≤ 1/8, and d = (1/2, e^(−g)) is a knife: 0 < e^(−g) < 1/2 and 1/2 + e^(−g) < 1. Induction on k.
- *k = 0, L = 1.* The cost 4e^(−g) is ≥ 0 and the width is w; take y_0 = p and y_m = x for m ≥ 1, and 2.6(b) gives the row at every watch (Win of a predicate that always holds, PressureLawsAndTaggedPacketsPartV §2.4(c)).
- *From L = 2^k to 2L.* Compose (the rule of composition, PressureLawsAndTaggedPacketsPartV §2.4(c)) the claim at L, of cost 4L·e^(−g), with a second stage of cost (2L + 1)e^(−g); 4L·e^(−g) + (2L + 1)e^(−g) ≤ 8L·e^(−g), since 2L ≥ 1. In a scope where the rows u of the claim at L hold, play 1.4 with the knife d on u_min(m,L) and u_(m−L) for each m ≤ 2L (both indices are at most L and add up to m), at cost e^(−g) each, all 2L + 1 at once (finite families, PressureLawsAndTaggedPacketsPartV §2.4(c)). The output y′_m has width 2(Lw + (L − 1)·2Cg) + 2Cg = (2L)w + (2L − 1)·2Cg, the width claimed at 2L. At a watch of the final scope, which lies in the first, the rows u hold, every e(u_m) is positive (watch values are positive, PressureLawsAndTaggedPacketsPartV §2.4(a)), and 2.6(d) with η = e^(−g) ≤ 1/8 gives the row at 2L.

*Needs:* 1.4, 2.6; PressureLawsAndTaggedPacketsPartV §§2.3 and 2.4; PressureLawsAndTaggedPacketsPartVI §§2.7, 3.11 and 3.12.

Locators: OAI26lib Gate/Crown.lean (Crown.make). This is the library's form at the prime 2 of the manuscript's power lemma (OAI26RHE, Lemma 3.118, p. 246; the differences are listed in the comparison after the layers). By the induction, the output of index m of the row at 2L is a tie of the outputs of indices min(m, L) and m − L of the row at L, so that in a row of length L the output y_m is an iterated tie with m entries equal to the input x and L − m equal to the filler p; the doubling from L to 2L takes 2L + 1 ties.

*Status:* T1, from the selector move of PressureLawsAndTaggedPacketsPartVI §3.12(c).

**Checks.**
- *Costs and widths for small L.* For L = 1, 2, 4, 8 the costs are 4, 8, 16, 32 times e^(−g), and the widths w, 2w + 2Cg, 4w + 6Cg, 8w + 14Cg. A doubling from L costs 4L + (2L + 1) units of e^(−g): 7 ≤ 8, 13 ≤ 16, 25 ≤ 32.
- *The outputs at L = 2.* The indices (min(m, 1), m − 1) are (0, 0), (1, 0), (1, 1) for m = 0, 1, 2, so at every watch y_0, y_1 and y_2 are ties of (p, p), (x, p) and (x, x).
- *The number of ties.* Reaching L = 2^k takes Σ_(j<k) (2^(j+1) + 1) = 2L − 2 + k ties: 3 for L = 2, 8 for L = 4.
- *Only powers of 2.* Doubling from 1 never reaches L = 3: the calculus builds rows by ties at one half, and the clause next of 2.5(c) needs a tie of a signal with itself.

### Examples

- The costs, widths and outputs of the rows of length 1, 2, 4 and 8 (2.7, Checks).
- The edge of the log bound, and the knife (1/2, 0.45) that breaks it (2.6, Checks).

### Dependencies

2.5 needs 1.1, 1.2 and 1.3, and PressureLawsAndTaggedPacketsPartV §2.3 and PressureLawsAndTaggedPacketsPartVI §§1.2, 1.3 and 2.7. 2.6 needs 1.1, 1.2 and 2.5, PressureLawsAndTaggedPacketsPartV §2.3, PressureLawsAndTaggedPacketsPartVI §§1.2, 1.3, 1.6 and 2.7, and Mathlib. 2.7 needs 1.4 and 2.6, and PressureLawsAndTaggedPacketsPartV §§2.3 and 2.4 and PressureLawsAndTaggedPacketsPartVI §§2.7, 3.11 and 3.12.

## Layer 3: prefix relations, decoding and the prefix code

This layer combines L rows into one output carrying the initial digits of L inputs, defines decoding structures on layers and recovers the levels of the inputs from the level of one output, and buys the output in a live game.

### 3.8 The prefix relation

Let L, m ∈ ℕ, g ∈ ℝ, ϖ ∈ K, tint_i ∈ K and x_i, p_i ∈ A for i < L, and y ∈ A.

**(a) Definition.** Prefix(m, g, ϖ, tint, x, p, y) holds when:
- (track) for every track T and point o, if Window_T(1, log r_o − log L, e^(−4g), x_i) and On_T(0, p_i) for every i, then s_o y ∈ T(m, r_o);
- (specialize) for every hue h with x_i ≡ tint_i·p_i mod h for every i, there are u_i ∈ A (i < L) with Pure(L, p_i, u_i) for every i and y ≡ Σ_i ϖ^i u_i mod h.

**(b) From rows.** If m ≤ L, 4ηL ≤ e^(−4g), and for every i the coefficient c_i ∈ K has c_i·tint_i^m = ϖ^i and Row(L, η, x_i, p_i, u_i) holds, then Prefix(m, g, ϖ, tint, x, p, Σ_i c_i·u_i(m)).

**(c) Quietness.** If Prefix(m, g, ϖ, tint, x, p, y), h is a hue, and x_i ≡ tint_i·p_i mod h with p_i on h for every i, then y lies on h.

Route.
- (b) Track: s_o(Σ_i c_i u_i(m)) = Σ_i c_i s_o(u_i(m)), and T(m, r_o) is a port closed under sums and scalars (PressureLawsAndTaggedPacketsPartVI §1.6). The track clause of the row of index i, at centre log r_o − log L and radius e^(−4g), gives Window_T(m, log r_o, e^(−4g) − 4ηL, u_i(m)), which applies at o since abs(log r_o − log r_o) = 0 ≤ e^(−4g) − 4ηL. Specialize: take u_i(0), pure over p_i by the row; the row at a = tint_i gives u_i(m) ≡ tint_i^m·u_i(0), so c_i u_i(m) ≡ c_i tint_i^m u_i(0) = ϖ^i u_i(0); add over i (PressureLawsAndTaggedPacketsPartVI §1.6(a)).
- (c) The specialize clause gives u_i with Pure(L, p_i, u_i) and y ≡ Σ_i ϖ^i u_i. The clause quiet of Pure carries h from p_i to u_i; h is an ideal, hence scalar (PressureLawsAndTaggedPacketsPartVI §1.2(b)), so "lies on h" is closed under scalars and sums, and Σ_i ϖ^i u_i lies on h; then so does y (PressureLawsAndTaggedPacketsPartVI §§1.3(d) and 1.6(a)).

*Needs:* 2.5, 2.6; PressureLawsAndTaggedPacketsPartV §2.3; PressureLawsAndTaggedPacketsPartVI §§1.2, 1.3 and 1.6.

Locators: OAI26lib Gate/Prefix.lean (Crown.Prefix, Prefix.of_rows, Prefix.quiet). With 3.10 it is the library's form of the manuscript's encoding of the initial digits (OAI26RHE, 3.6.8, the paragraph "Encoding the initial digits", pp. 259–260; the differences are listed in the comparison after the layers). The word prefix is the manuscript's and the library's, for the part of an encoded output that carries the initial digits: the manuscript gives that name to its encoding of the initial digits of L = P^j inputs (OAI26RHE, Definition 3.128, p. 262).

*Status:* (a) definition; (b), (c) T1.

**Checks.**
- *Multipliers for one pattern.* For L = 4, m = 2 and tint = (1, 1, ϖ, ϖ), the coefficients c = (1, ϖ, 1, ϖ) satisfy c_i·tint_i² = ϖ^i: 1·1 = 1, ϖ·1 = ϖ, 1·ϖ² = ϖ², ϖ·ϖ² = ϖ³.
- *The radius condition.* 4ηL ≤ e^(−4g) is what lets the track clause of a row, of radius e^(−4g) − 4ηL, apply at its own centre. At L = 1, g = 32 and η = e^(−256) it reads 4e^(−256) ≤ e^(−128).

### 3.9 Decoding

Let B be layers on R (2.5), h a hue and ϖ ∈ K.

**(a) Definition.** Decode(B, h, ϖ) holds when: if B_0 ∋ u and h ∋ u, then B_n ∋ u for every n; and for every n and every u ∈ B_0, B_(n+1) ∋ ϖu if and only if B_n ∋ u.

**(b) Transfer, raising and lowering.** Assume Decode(B, h, ϖ). Level(n, x), Level(0, y) and y ≡ x mod h give Level(n, y). Level(n, x) gives Level(n + k, ϖ^k x) for every k ∈ ℕ. Level(0, x) and Level(n + k, ϖ^k x) give Level(n, x).

**(c) Recovery.** Assume Decode(B, h, ϖ), Pure(L, p_i, u_i) and Level(0, p_i) for every i < L, and Level(Ln, Σ_i ϖ^i u_i). Then Level(n, p_i) for every i < L.

**(d) Decoding a prefix relation.** Assume Decode(B, h, ϖ), Prefix(m, g, ϖ, tint, x, p, y), and for every i: x_i ≡ tint_i·p_i mod h and Level(0, p_i); and y ≡ b mod h with Level(Ln, b). Then Level(n, p_i) for every i.

Route.
- (b) First: y − x lies on B_0 (Level(n, x) lowered to 0, and Level(0, y)) and on h, so on B_n by the first clause of (a), and y = (y − x) + x. Second: induction on k; at each point o, s_o(ϖ^(k+1)x) = ϖ·s_o(ϖ^k x) with s_o(ϖ^k x) ∈ B_(n+k) ⊆ B_0, and the second clause of (a). Third: induction on k; in the step, ϖ^k x has level k by the second statement, so lies on B_0, and the second clause at index n + k turns Level(n + k + 1, ϖ·ϖ^k x) into Level(n + k, ϖ^k x), where the hypothesis of induction applies.
- (c) Induction on n; n = 0 is the hypothesis. From n to n + 1: Level(Ln, Σ) (lowered from L(n + 1)) gives Level(n, p_j), hence Level(Ln, u_j), for every j. Prove Level(n + 1, p_i) by strong induction on i. The sum has level L(n + 1) ≥ Ln + 1 + i, as i < L. For j < i, Level(n + 1, p_j) (induction on i) gives Level(L(n + 1), u_j) and Level(L(n + 1) + j, ϖ^j u_j), and L(n + 1) + j ≥ Ln + 1 + i; for j > i, Level(Ln + j, ϖ^j u_j), and Ln + j ≥ Ln + 1 + i. So the sum over j ≠ i, and by difference ϖ^i u_i, have level Ln + 1 + i; the third statement of (b), with Level(0, u_i), gives Level(Ln + 1, u_i), and the clause next of Pure(L, p_i, u_i) gives Level(n + 1, p_i).
- (d) The specialize clause gives u_i with Pure(L, p_i, u_i) and y ≡ Σ_i ϖ^i u_i, so Σ_i ϖ^i u_i ≡ b. Each u_i has level 0 (Pure, L·0 = 0), hence so has Σ_i ϖ^i u_i ((b), lowered); the first statement of (b) from b gives Level(Ln, Σ_i ϖ^i u_i), and (c) ends.

*Needs:* 2.5, 3.8; PressureLawsAndTaggedPacketsPartV §2.3; PressureLawsAndTaggedPacketsPartVI §§1.3 and 1.6.

Locators: OAI26lib Gate/Prefix.lean (Stage.Layers.Decode, Decode.transfer, Decode.raise, Decode.power, Decode.unpower, Decode.recover, Crown.Prefix.decode). (c) is the library's form of the manuscript's computation of the level of Σ_(i<P) π^i·S_i as min_i(P·l_i + i), the orders being distinct modulo P (OAI26RHE, 3.6.8, the paragraph "Encoding the initial digits", p. 259). The library proves only the implication from the level of the sum to the levels of the inputs, on layers and with no valuation; the route above is complete and needs nothing more. For a valuation the classical fact behind the manuscript's computation is the ultrametric equality: terms of distinct orders have a sum of order the least of them (Mathlib `AddValuation.map_add_of_distinct_val`).

*Status:* (a) definition; (b)–(d) T1.

**Checks.**
- *The step clause pins the order of ϖ.* In ℤ₂ with the powers 2^nℤ₂ and the trivial hue (the arithmetic that layers abstract; not a stage), the decoding clauses hold for ϖ = 2: for u ∈ ℤ₂, 2u ∈ 2^(n+1)ℤ₂ if and only if u ∈ 2^nℤ₂. They fail for ϖ = 4 (n = 1, u = 1: 4 ∈ 4ℤ₂ but 1 ∉ 2ℤ₂) and for ϖ = 1 (n = 0, u = 1: 1 ∉ 2ℤ₂ but 1 ∈ ℤ₂).
- *Why the multipliers ϖ^i.* In the same arithmetic with L = 2: u_0 = 1 and u_1 = −1 have level 0 and u_0 + u_1 = 0 has every level, so a sum without multipliers recovers nothing; with them, u_0 + 2u_1 = −1 has level 0 = min(2·0, 2·0 + 1). For u_0 = u_1 = 4, of level 2, u_0 + 2u_1 = 12 has level 2 = min(2·1, 2·1 + 1), and (c) at n = 1 returns level 1 for both inputs; for u_0 = 4 and u_1 = 1, u_0 + 2u_1 = 6 has level 1 < 2, and (c) at n = 1 does not apply.

### 3.10 The prefix code

Put β(C, W) = 16C + W + 1.

**(a) In the wide mode.** Let G be a live game over a field K, Fuel(wide, C), g ≥ 32, m ≤ L with L = 2^k for some k ∈ ℕ, W ≥ 0, ϖ ∈ K and tint_i ∈ K (i < L) such that for every i some c ∈ K has c·tint_i^m = ϖ^i and Bound(wide, LW, c), and x_i, p_i (i < L) signals of width w in the wide mode. Then Get(g + 1, Π), where Π(U) says: some signal y with Width(wide, Lw + β(C, W)·L·(g + log L), y) has Prefix(m, g, ϖ, tint, (e(x_i))_i, (e(p_i))_i, e(y)) at every watch (R, e) of U.

**(b) In every mode.** The same holds with any mode z in place of wide: Fuel(z, C), coefficients with Bound(z, LW, c), inputs and fillers of width w in z, and the output of width Lw + β(C, W)·L·(g + log L) in z. (a) is the case z = wide.

Route.
- (b) L ≥ 1, so log L ≥ 0, and t = 8(g + log L) ≥ 256 ≥ 32. Play 2.7 at precision t for each i < L, at cost 4L·e^(−t) each, all at once (finite families, PressureLawsAndTaggedPacketsPartV §2.4(c)), at cost 4L²e^(−t), which is at most e^(−(g+1)), so that Get(g + 1) follows (Win weakens as the cost grows): 4L²e^(−8g−8 log L) = 4L^(−6)e^(−8g) ≤ 4e^(−8g) ≤ e^(−g−1), as 7g ≥ 1 + log 4. This gives rows u_i at η = e^(−t); put y = Σ_i c_i u_i(m). *Width* (PressureLawsAndTaggedPacketsPartVI §3.11(a)): u_i(m) has width Lw + (L − 1)·2Ct (m ≤ L), and c_i u_i(m) width LW + Lw + (L − 1)·16C(g + log L); for the sum of L of them it suffices that log L ≤ [Lw + (16C + W + 1)L(g + log L)] − [LW + Lw + (L − 1)·16C(g + log L)] = 16C(g + log L) + LW(g + log L − 1) + L(g + log L), which holds as the first two terms are ≥ 0 (C ≥ 1, W ≥ 0, g + log L ≥ 1) and L(g + log L) ≥ Lg ≥ L ≥ log L. *Prefix:* 3.8(b), as 4ηL = 4L·e^(−8g−8 log L) = 4L^(−7)e^(−8g) ≤ 4e^(−8g) ≤ e^(−4g), since 4g ≥ log 4. Every law used holds in every mode with Fuel(z, C).
- (a) The case z = wide of (b).

*Needs:* 2.7, 3.8; PressureLawsAndTaggedPacketsPartV §§2.4 and 4.8; PressureLawsAndTaggedPacketsPartVI §§3.11 and 3.12.

Locators: OAI26lib Gate/Prefix.lean (Crown.budget, Crown.code). The library states (a), in the wide mode; (b) is stated here, with the same route.

*Status:* (a), (b) T1, from 2.7.

**Checks.**
- *The constants at g = 32.* β(1, 0) = 17, the least value of β(C, W) under C ≥ 1 and W ≥ 0, which is all the route uses of the fuel (a fuel has C ≥ 10⁶ + 1). At L = 1, t = 256, and the cost 4L²e^(−t) = 4e^(−256) has logarithm ≈ −254.6 ≤ −33. At L = 4, t ≈ 267.1 and the logarithm of the cost is ≈ −262.9.
- *The width slack.* At g = 32, C = 1 and W = 0 (the edges of C ≥ 1 and W ≥ 0), the slack 16C(g + log L) + LW(g + log L − 1) + L(g + log L) is 544 at L = 1 and ≈ 588.5 at L = 2, far above log L.

### Examples

- The multipliers c = (1, ϖ, 1, ϖ) for the pattern (1, 1, ϖ, ϖ) at m = 2 (3.8, Checks).
- Decoding in the 2-adic arithmetic, and the failure of a sum without multipliers (3.9, Checks).

### Dependencies

3.8 needs 2.5 and 2.6, and PressureLawsAndTaggedPacketsPartV §2.3 and PressureLawsAndTaggedPacketsPartVI §§1.2, 1.3 and 1.6. 3.9 needs 2.5 and 3.8, and PressureLawsAndTaggedPacketsPartV §2.3 and PressureLawsAndTaggedPacketsPartVI §§1.3 and 1.6. 3.10 needs 2.7 and 3.8, and PressureLawsAndTaggedPacketsPartV §§2.4 and 4.8 and PressureLawsAndTaggedPacketsPartVI §§3.11 and 3.12.

## Layer 4: integral signals, prefix fuel and the seed transaction

This layer reads signals with values in the ring of integers of a number field K, defines prefix fuel at an element ϖ ∈ O_K, buys the prefix code for integral signals, and proves the seed transaction on a lane for integral signals in Hartley cubes. K is a number field throughout. An O_K-valued signal x : Ω → O_K is read as the K-valued signal s ↦ x(s), and a watch applies to it in that form.

### 4.11 Integral signals and prefix fuel

**(a) Integral widths.** If abs(σ(x(s))) ≤ e^a for all s ∈ Ω and σ ∈ Arch K, then Width(wide, a, x).

**(b) Prefix fuel.** Prefix fuel at ϖ ∈ O_K is a real C with Fuel(wide, C) and a real W ≥ 0 with abs(σϖ) ≤ e^W for every σ ∈ Arch K; its constant is B = 1000·β(C, W) (β as in 3.10). Then β(C, W) ≥ 1 and B ≥ 1. If Fuel(wide, C) holds for some C, then every ϖ ∈ O_K has a prefix fuel, with that C.

**(c) The integral prefix code.** Let f = (C, W) be prefix fuel at ϖ, G a live game over K, Scale(m, L, a), g ≥ 32, x_i, p_i : Ω_G → O_K (i < L) with abs(σ(x_i(s))) ≤ e^w and abs(σ(p_i(s))) ≤ e^w for all i, s and σ ∈ Arch K, and t_i ∈ K (i < L) such that for every i some n ≤ L has ϖ^n·t_i^m = ϖ^i. Then Get(g + 1, Π), where Π(U) says: some y : Ω_G → O_K with abs(σ(y(s))) ≤ exp(Lw + β(C, W)·L·(g + log L)) for all s and σ has Prefix(m, g, ϖ, t, (e(x_i))_i, (e(p_i))_i, e(y)) at every watch (R, e) of U.

**(d) The multipliers tint.** The multipliers t_i = tint(ϖ, m, i) of PressureLawsAndTaggedPacketsPartV §4.8(c) satisfy the hypothesis of (c): for every i < L some n ≤ L has ϖ^n·t_i^m = ϖ^i.

**(e) The integral prefix code for every pattern.** (c) holds with the hypothesis Scale(m, L, a) replaced by: m ≤ L and L = 2^k for some k ∈ ℕ. (c) follows, as Scale(m, L, a) gives both.

Route.
- (a) The values of x lie in the set of algebraic integers of K all of whose images under Arch K have absolute value at most e^a, which is finite (Mathlib `NumberField.Embeddings.finite_of_norm_le`, with ℂ as the target field); they are integral, hence admissible in the wide mode, and every σ is active there (PressureLawsAndTaggedPacketsPartV §4.8(b)).
- (b) β(C, W) = 16C + W + 1 ≥ 17, by C ≥ 1 (PressureLawsAndTaggedPacketsPartVI §3.12) and W ≥ 0, so B ≥ 17000. Existence: Arch K is finite; let T bound abs(σϖ) over σ ∈ Arch K and W = max(T, 0); then abs(σϖ) ≤ T ≤ W ≤ W + 1 ≤ e^W (Mathlib `Real.add_one_le_exp`).
- (e) 3.10(a) with the fuel C, m ≤ L = 2^k, W ≥ 0, inputs and fillers of width w by (a), and for each i the coefficient c = ϖ^n ∈ O_K, which has c·t_i^m = ϖ^i and abs(σ(ϖ^n)) = abs(σϖ)^n ≤ e^(nW) ≤ e^(LW) (n ≤ L, W ≥ 0), that is Bound(wide, LW, c). The output, of width Lw + β(C, W)·L·(g + log L) in the wide mode, takes integral values, so it is an O_K-valued signal with the stated bound.
- (c) Scale(m, L, a) gives m ≤ L and that L is a power of 2 (PressureLawsAndTaggedPackets §2.9); apply (e).
- (d) For i < m take n = i: ϖ^i·1^m = ϖ^i and i ≤ L. For i ≥ m take n = i − m ≤ L: ϖ^(i−m)·ϖ^m = ϖ^i.

*Needs:* 3.8, 3.10; PressureLawsAndTaggedPackets §2.9; PressureLawsAndTaggedPacketsPartV §§2.4 and 4.8; PressureLawsAndTaggedPacketsPartVI §§3.11 and 3.12; Mathlib `NumberField.RingOfIntegers`, `NumberField.Embeddings.finite_of_norm_le`, `Real.add_one_le_exp`.

Locators: OAI26lib Gate/Lane.lean (liftO, Width.integer, Crown.Fuel, Crown.fuel, Fuel.B, Fuel.budget_ok, Fuel.big, Fuel.integral, Fuel.tint_factor). The library states (c), with Scale, and uses from it only that m ≤ L and that L is a power of 2; (e) is stated here. The multiplier is 1 at every index of the seed transaction (4.12), and ϖ at the indices j ≥ m of the prefix of the perturbation gate (the lanes of a layout), which applies (c) with (d).

*Status:* (b) definitions and T1; (a), (c)–(e) T1.

**Checks.**
- *A bound at one embedding is not enough.* In K = ℚ(√2), the signal n ↦ (√2 − 1)^n on ℕ is integral and bounded by 1 at the embedding fixing √2, but at the other embedding its values have absolute value (1 + √2)^n, which is unbounded; the values are pairwise distinct, so the signal has no width (a width asks a finite range). (a) asks the bound at every σ ∈ Arch K.
- *Prefix fuel over ℚ(i).* At ϖ = 1 + i, abs(σϖ) = √2 ≈ 1.414 at both embeddings, so W = 1 works (e ≈ 2.718), as does W = log √2 ≈ 0.347. With C ≥ 1, β(C, W) ≥ 17 and B ≥ 17000.
- *tint at L = 4 and m = 2.* tint(ϖ, 2, ·) = (1, 1, ϖ, ϖ), with exponents n = (0, 1, 0, 1): ϖ^0·1 = 1, ϖ·1 = ϖ, ϖ^0·ϖ² = ϖ², ϖ·ϖ² = ϖ³.
- *Scale asks more than (e).* (m, L) = (1, 4) has m ≤ L = 2², but L > 2m, so Scale(1, 4, a) fails for every a; (e) applies to it, (c) does not.

### 4.12 The seed transaction

The *seed precision* is g_ε = 32 − log ε.

**(a) The seed precision.** For 0 < ε ≤ 1: 32 ≤ g_ε and e^(−4g_ε) ≤ ε/100.

**(b) The seed transaction.** Let ϖ ∈ O_K, f = (C, W) prefix fuel at ϖ with constant B, G a live game over K, Scale(m, L, a), 0 < ε ≤ 1, D ≥ B, and x_i, p_i : Ω_G → O_K (i < L) with Cube(w) of every value. Then Win(0.9·Lε, Π), where Π(U) says: some y : Ω_G → O_K with Cube(Lw + L·D·log(2L/ε)) of every value has Prefix(m, g_ε, ϖ, (1)_(i<L), (e(x_i))_i, (e(p_i))_i, e(y)) at every watch (R, e) of U.

**(c) For every pattern.** (b) holds with the hypothesis Scale(m, L, a) replaced by: m ≤ L and L = 2^k for some k ∈ ℕ. (b) follows, as Scale(m, L, a) gives both.

Route.
- (a) log ε ≤ 0; e^(−4(32 − log ε)) = e^(−128)ε⁴ ≤ ε/100, since ε³ ≤ 1 and 100e^(−128) ≤ 1.
- (c) Write g for g_ε and β for β(C, W). For z ∈ O_K with Cube(w): with σ̄ the conjugate embedding, har_σ̄(z) = Re σ(z) − Im σ(z), so abs(σ(z))² = (har_σ(z)² + har_σ̄(z)²)/2 ≤ (e^w/2)² and abs(σ(z)) ≤ e^w (PressureLawsAndTaggedPackets §1.10). L ≥ 1. 4.11(e) at g ≥ 32 (by (a)) with t_i = 1 (n = i ≤ L) costs e^(−(g+1)) = e^(−33)ε ≤ 0.9Lε (e^(−33) ≤ 0.9 and L ≥ 1; Win weakens as the cost grows, PressureLawsAndTaggedPacketsPartV §2.4(c)). Put X = Lw + β·L·(g + log L) and Y = Lw + L·D·log(2L/ε). First, g + log L + 2 = 34 + log L − log ε ≤ 100(log 2 + log L − log ε) = 100 log(2L/ε), as 100 log 2 ≥ 34, log L ≥ 0 and −log ε ≥ 0. Next, with β ≥ 1, D ≥ 1000β and log(2L/ε) ≥ log 2 > 0: β(g + log L) + 2 ≤ β(100 log(2L/ε) − 2) + 2 ≤ 100β·log(2L/ε) ≤ D·log(2L/ε); multiplied by L ≥ 1 (so 2 ≤ 2L) this gives X + 2 ≤ Y. Finally abs(har_σ(y)) = abs(Re σ(y) + Im σ(y)) ≤ 2abs(σ(y)) ≤ 2e^X ≤ e^Y/2, as 4 ≤ e².
- (b) Scale(m, L, a) gives m ≤ L and that L is a power of 2 (PressureLawsAndTaggedPackets §2.9); apply (c).

*Needs:* 3.8, 4.11; PressureLawsAndTaggedPackets §§1.10 and 2.9; PressureLawsAndTaggedPacketsPartV §2.4.

Locators: OAI26lib Gate/Lane.lean (Fuel.seedPrecision, Fuel.seed_big, Fuel.seed_small, Fuel.seed); the two bounds between har_σ and abs(σ) are OAI26lib RankCircuits/Analytic/Hartley.lean (norm_le_har, abs_har_le). The library states (b), with Scale; (c) is stated here. This is the lane task that the proof of the seed gate SeedGate of PressureLawsAndTaggedPackets §2.9 plays on every lane (PressureLawsAndTaggedPacketsPartV §4.9, the step on the seed gate): with the multiplier 1 the specialize clause applies where every input x_i agrees with its filler p_i modulo the hue, and then y is congruent to Σ_i ϖ^i u_i with u_i pure over p_i.

*Status:* (a) definition and T1; (b), (c) T1.

**Checks.**
- *The seed precision.* ε = 1 gives g_ε = 32 and e^(−128) ≈ 2.6·10^(−56) ≤ 0.01; ε = e^(−1) gives g_ε = 33. For ε = e^10 > 1, g_ε = 22 < 32: (a) needs ε ≤ 1.
- *The Hartley bounds at 1 + i.* In ℚ(i) with σ(i) = i, z = 1 + i has har_σ(z) = 2 and har_σ̄(z) = 0, and (4 + 0)/2 = 2 = abs(σ(z))². So Cube(w) holds for z exactly when 2 ≤ e^w/2, that is w ≥ log 4.
- *The size inequality.* At L = 1 and ε = 1, g_ε + log L + 2 = 34 ≤ 100 log 2 ≈ 69.3; at L = 4 and ε = 10^(−3), ≈ 42.3 ≤ ≈ 898.7.
- *The cost.* e^(−(g_ε+1)) = e^(−33)ε ≈ 4.7·10^(−15)·ε ≤ 0.9Lε.

### Examples

- Prefix fuel at 1 + i over ℚ(i), and the multipliers tint(ϖ, 2, ·) at L = 4 (4.11, Checks).
- The seed precision at ε = 1 and ε = e^(−1), and the Hartley coordinates of 1 + i (4.12, Checks).

### Dependencies

4.11 needs 3.8 and 3.10, and PressureLawsAndTaggedPackets §2.9, PressureLawsAndTaggedPacketsPartV §§2.4 and 4.8, PressureLawsAndTaggedPacketsPartVI §§3.11 and 3.12 and Mathlib. 4.12 needs 3.8 and 4.11, and PressureLawsAndTaggedPackets §§1.10 and 2.9 and PressureLawsAndTaggedPacketsPartV §2.4.

## Comparison with the manuscript

The manuscript's power lemma states, for every prime P, every ε with 0 < ε < 1/10 and every budget δ with 0 < δ ≤ 1, that from an O-valued signal x of width at most w in an integral basis one constructs an O-valued signal S whose cost is bounded by δ and whose width is bounded by Pw + C·log(2/(εδ)), C depending on P, the field and the basis; that on every positive output micro S is a formula multilinear in P copies of x, each leaf at a frequency within relative error ε of the output frequency divided by P; that one internal array of formulas serves a whole batch; and that the level of S is P times the level of x (OAI26RHE, Definitions 3.116 and 3.117 and Lemma 3.118, p. 246). Its example with two factors treats P = 2 by subtracting the terms whose first, resp. second, factor is well above r/2 (Example 3.119, p. 247). These are statements that the manuscript makes. The differences, one line each:

1. This roadmap has P = 2 only. The manuscript's selection of frequencies above the mean, with operations K_k on k marked inputs, cone conditions on P − 1 reserved axes and inclusion–exclusion, which P > 2 needs (OAI26RHE, the paragraph "Selecting frequencies above the mean" and its sequel, pp. 247–249), has no counterpart here.
2. Rows of length L = 2^k are built at once by doubling (2.7, with 2L + 1 ties per doubling) from an input x and a filler p, with outputs of every order m ≤ L (m factors x and L − m factors p), where the manuscript raises one signal to the power P.
3. The cost is 4L·e^(−g) and the width Lw + (L − 1)·2Cg, C the fuel of the mode; widths are bounds at the embeddings of a mode, not coordinates in an integral basis.
4. The equality of levels becomes the two implications of Pure (2.5(b)), for all layers on a stage (2.5(a)) and for all hues, and the multilinear formula on micros becomes the tie at every point for all large N (1.1(a)).
5. The example with two factors is the definition of the tie (1.1).
6. The manuscript passes tags of order q on the interval I/P, widened by the relative precision of the power lemma, to order Pq on I (OAI26RHE, 3.6.8, the paragraph "Multiplying the order at a prime P", p. 259); 2.6 does it for every track, with windows in log frequency of radius ε − 4ηL for a row of length L: a near leg of a tie lies within 4η of its nominal log frequency (2.6(c)), and the doubling from L to 2L lowers the radius by 4ηL.
7. The manuscript's encoding of the initial digits builds a tree with P children per node, multipliers π^i (π a uniformizer above P), exact level min_i(P·l_i + i), and, for a precision 0 < β < 1/10 (the manuscript's β, not the constant β(C, W) of 3.10), cost at most Lβ and basis width at most Lw + C·L·log(2/β) with C depending on the field, the basis and P (OAI26RHE, 3.6.8, the paragraph "Encoding the initial digits", pp. 259–260). Here there is one level Σ_(i<L) c_i·u_i(m) with c_i·tint_i^m = ϖ^i (3.8, 3.10), any ϖ with a decoding structure (3.9), only the implication from the level of the sum to the levels of the inputs (3.9(c)), and, in the seed transaction, cost 0.9·Lε and Hartley cubes of side e^(Lw + LD·log(2L/ε)) (4.12).

## Downstream consumers

A citation "§n" or "§n(x)" of this roadmap in the other parts of the family refers to the section with minor id n (Conventions).
- *PressureLawsAndTaggedPacketsPartIX* takes Pure (2.5(b)), the prefix relation (3.8(a)), the constant β(C, W) (3.10), prefix fuel, the integral prefix code and the multipliers tint (4.11(b)–(d)), for the prefix of its perturbation gate (PressureLawsAndTaggedPacketsPartIX §§4.10 and 4.11); it takes Bound from PressureLawsAndTaggedPacketsPartVI §3.11 directly.
- *PressureLawsAndTaggedPacketsPartX* takes layers and Pure (2.5(a)–(b)), which it builds on radios from the layer structures at 2 of PressureLawsAndTaggedPacketsPartIII §4.10, and decoding with recovery (3.9(b)–(d)); the prefix relation (3.8(a)); prefix fuel with its constant B (4.11(b)), for the constants of the gate step and of the perturbation gates on desks; the seed transaction (4.12(b)), for the seed gate; and the name Bound as the Conventions cite it.
- *PressureLawsAndTaggedPacketsPartXII* reaches order m from order one in one seed gate, which it uses through the interface SeedGate of PressureLawsAndTaggedPackets §2.9. The lane task of that gate is the seed transaction (4.12(b)), which enters through the proof of the gate step in PressureLawsAndTaggedPacketsPartX.

## Scope and ownership

This roadmap owns:
- the tie at a point for every knife, Near and Tied; the symmetry, form and rate of the tie, the near legs and the localisation at one half (1.1);
- the transport of ties along ports, ideals and differences, and their scaling (1.2);
- the diagonal lemma (1.3);
- the purchase of a tie in a live game (1.4);
- layers on a stage, levels, pure outputs, and purity under a diagonal tie (2.5);
- rows, rows of length one, the log bound for a near leg, and doubling (2.6);
- the power lemma at 2 (2.7);
- the prefix relation, its realisation from rows and quietness (3.8);
- decoding structures, transfer, raising, lowering, recovery and the decoding of a prefix relation (3.9);
- the constant β(C, W) and the prefix code in the wide mode and in every mode (3.10);
- the reading of integral signals and their widths, prefix fuel with its constant B, the integral prefix code with Scale and for every pattern, and the multipliers tint as admissible multipliers (4.11);
- the seed precision and the seed transaction, with Scale and for every pattern (4.12).

It cites and does not restate:
- stages over a field, admissible sums, slices, the horizontal normal, ports, All and ideal ports, Ge, Le, rates, points, positive elements, "lies on" and hues (PressureLawsAndTaggedPacketsPartV §2.3);
- watches, games, signals, scopes, Win, Get, live games and the rules of Win and Get (PressureLawsAndTaggedPacketsPartV §2.4);
- modes, admissible elements and active embeddings (PressureLawsAndTaggedPacketsPartV §4.8(b)), and tint (PressureLawsAndTaggedPacketsPartV §4.8(c));
- scalar ports, P·Q ⊆ V and the port laws (PressureLawsAndTaggedPacketsPartVI §1.2); horizontal cuts, slabs and the laws of rates (PressureLawsAndTaggedPacketsPartVI §1.3); Hardy ports, forms and their expansion over pairs of slices (PressureLawsAndTaggedPacketsPartVI §1.5); Like and tracks (PressureLawsAndTaggedPacketsPartVI §1.6); knives, the selector and Cuts (PressureLawsAndTaggedPacketsPartVI §2.7); widths and Bound (PressureLawsAndTaggedPacketsPartVI §3.11); Fuel and the selector move (PressureLawsAndTaggedPacketsPartVI §3.12);
- Scale and Cube (PressureLawsAndTaggedPackets §2.9), the Hartley bound (PressureLawsAndTaggedPackets §1.10), Arch K and the Hartley coordinate (PressureLawsAndTaggedPackets, Conventions).

Already in the library: the finiteness of the algebraic integers of a number field with all conjugates bounded (Mathlib `NumberField.Embeddings.finite_of_norm_le`), used in 4.11(a); log x ≤ x − 1 and x + 1 ≤ e^x (Mathlib `Real.log_le_sub_one_of_pos`, `Real.add_one_le_exp`), used in 2.6(c) and 4.11(b).

Boundaries:
- This roadmap works at the prime 2 only; its operations are products, the slices of a stage and the binary selector. The ternary form of the same calculus, the triform, and its identity on signs belong to PressureLawsAndTaggedPacketsPartVIII.
- The manuscript's power lemma at a general prime P needs a selection of frequencies above the mean on P − 1 reserved axes; it is stated in the comparison above as a statement the manuscript makes, and is not a target here.
- Layers on a stage are built on radios, from the layer structures at 2 of PressureLawsAndTaggedPacketsPartIII §4.10, by PressureLawsAndTaggedPacketsPartX; this roadmap uses neither radios nor layer structures.
- For comparison only: the resonant term of a paraproduct decomposition (PDE §7.3) and bilinear Fourier multipliers (DispersiveHarmonicAnalysis §2.2) are the analytic objects closest to the tie; prefix codes of words (EntropyAndSourceCoding §2.1) and of initial segments of streams (TypeTwoComputability §0.2) are other notions than the prefix relation. Nothing of these sections is used.

## Exact supplier contracts

### From Mathlib

- `Filter.atTop` and `Filter.Eventually`, for "for all large N" in 1.1(a) and the routes of 1.2–1.4.
- `Real.log_le_sub_one_of_pos` (log x ≤ x − 1 for x > 0), in 2.6(c).
- `NumberField.RingOfIntegers` (O_K) and `NumberField.Embeddings.finite_of_norm_le` (for a number field K and an algebraically closed normed field A over ℚ, the set of x ∈ K integral over ℤ with ‖φ x‖ ≤ B for every ring map φ : K → A is finite; used with A = ℂ), in 4.11(a).
- `Real.add_one_le_exp` (x + 1 ≤ e^x), in 4.11(b).
- `Real.log`, with `Real.log_zero` (log 0 = 0), for the reading of log 0 in the Conventions.
- `AddValuation.map_add_of_distinct_val`, named in the locators of 3.9 for comparison.

### From Tau Ceti

No declaration is consumed.

### From TauCetiRoadmap.PressureLawsAndTaggedPackets

- §1.10: Cube(w) of y ∈ O_K bounds abs(σ(y)) at every σ, through the Hartley coordinates at σ and σ̄ (the sum of their squares is 2abs(σ(y))²).
- §2.9: Scale(m, L, a) (m > 0, L a power of 2, m ≤ L ≤ 2m, a > 0) and Cube(w) of y ∈ O_K (abs(har_σ(y)) ≤ e^w/2 for every σ ∈ Arch K).
- Conventions: Arch K, the ring maps K → ℂ; the Hartley coordinate har_σ(y) = Re σ(y) + Im σ(y).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartV

- §2.3: stages over a field K (a scene with a tripods datum and line apartments, a commutative K-algebra A with an action of the scene on it, admissible sums, slices s_i, high cuts and the horizontal normal h), ports with All and ideal ports, Ge(r), Le(r), rates, positive elements, points p = (i_p, r_p) with r_p > 0 and slice i_p at rate r_p, "lies on", and hues (All ideal ports).
- §2.4(a)–(c): watches (R, e), K-algebra maps from signals whose values are positive and rooted (only positivity is used); games, signals, scopes, Win and Get = Win(e^(−g), ·); live games; the rules of Win and Get (Win of a predicate that always holds at a cost c ≥ 0, weakening in the cost and along implications, composition with a + b ≤ c, two tasks, finite families, two tasks under Get with c + 1 ≤ a, b).
- §4.8(b): modes wide and focus(σ), admissible elements (in O_K in the wide mode) and active embeddings (all of Arch K in the wide mode).
- §4.8(c): tint(ϖ, m, j), equal to 1 for j < m and to ϖ for j ≥ m.

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartVI

- §1.2 and its clause (b): scalar ports and P·Q ⊆ V; ports contain finite sums of their members; a port containing every slice of an element contains it; an ideal port is scalar; ⊤ and ⊥ are All ideal ports.
- §1.3(a), (c), (d): horizontal cuts and slabs with their laws (listed in the Conventions), the products of Lt, Gt, Ge and Le, Ge(0) closed under scalars, 1 of rate 0, the location of a rate, the slab criterion, s_p(1) = 0, and the closure laws of "lies on".
- §1.5(a), (b), (d): All ports are Hardy; forms, with multiplication, a form followed by a slice, sums, differences and flips; the form property; the expansion of a form all of whose values have rate r over the pairs of slices at rates a, b ≥ 0 with a + b = r.
- §1.6(a), (b): Like_h with its laws; tracks with T(0, 0) = A and T(j, a)·T(k, b) ⊆ T(j + k, a + b); On_T, Window_T, the passage from On to every window and from a radius to a smaller one.
- §2.7(b), (c): knives, lo, hi; the selector select_(N,p), a form all of whose values have rate r_p, equal to s_p(xy) for x of rate above hi(r_p) and to 0 for x of rate below lo(r_p); Cuts_d(x, y, z).
- §3.11 and its clause (a): Width(z, w, x), Bound(z, b, c) and their laws: monotonicity, products (widths add), differences of two signals of width a (width a + 1), a constant c admissible in z with abs(σ(c)) ≤ e^b at every active σ (the condition Bound(z, b, c)) and a signal x of width a give width b + a to cx, and a sum of n signals of width a has width b when n ≤ e^(b−a).
- §3.12: Fuel(z, C) (C ≥ 1 and z digitizes at (10⁶, D) for some D ≥ 1 with 10⁶ + D ≤ C) and, in its clause (c), the selector move: in a live game, Fuel(z, C), g ≥ 32, a knife d with e^(−g) ≤ η, Width(z, a, x) and Width(z, b, y) give Get(g) of a signal v with Width(z, a + b + Cg, v) and Cuts_d(e(x), e(y), e(v)) at every watch of the scope.

## References

- [OAI26RHE] OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, OpenAI Math Release preprint, December 19, 2026 edition (repository openai/math, folder preprints/The-Riemann-hypothesis-for-elliptic-curves-over-Q-and-their-symmetric-powers-December-19-2026, paper.pdf). Machine-written, not peer reviewed. Cited by printed numbers: 3.6.4 with Definitions 3.116 and 3.117 and Lemma 3.118 (p. 246); Example 3.119 and the paragraph "Selecting frequencies above the mean" with its sequel (pp. 247–249); 3.6.8, the paragraphs "Multiplying the order at a prime P" (p. 259) and "Encoding the initial digits" (pp. 259–260); 3.6.9, Definition 3.128 (p. 262).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI/NumberTheory, commit 25d68c0 (Lean 4 with Mathlib; machine-written, not refereed). Consulted as text for definitions and routes; the sections name the files and declarations under RankCircuits/Sharp/Gate (Tie.lean, Crown.lean, Prefix.lean, Lane.lean) and RankCircuits/Analytic/Hartley.lean.
