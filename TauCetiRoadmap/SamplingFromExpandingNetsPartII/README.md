# Roadmap: sampling from expanding nets, part II — the sampling theorem

**Summary.** This roadmap ultimately serves three arithmetic results, each stated given named inputs: for elliptic curves over ℚ, every zero of the completed L-function lies on the central line Re s = 1 (ZerosOfEllipticLFunctions) and the rank equals the order of vanishing at s = 1 (RankAndOrderOfVanishing); and abelian varieties over number fields have finite Tate–Shafarevich groups (TateShafarevichFiniteness). They are reached through ObstructionToMixingPartIII, whose veto rests on one hypothesis, the sampling property of SamplingFromExpandingNets; this second part of SamplingFromExpandingNets proves that property, the collection's sampling theorem for linear maps assembled from labelled records.

Everything lives in a length category C at a scale G, with residue field R_G and the flags of objects. A clock c fixes hyperfinite sizes q = 2^L, S, M and N, each negligible against the next, and the error scale d = res q. A *rig* from X to Z carries labels with momenta, beats (actions of ℤ/N with N/2 acting as −1) and, for each design, momentum-conserving maps X → Z with integer phases; a *laser* (P, p, h) bounds the momenta by P and dim X by res P and gives each design a mask readable by a short automaton, every good label lying in the masks of a fraction at least p of the designs, with loss h. A *choir* of m rows gives a map run_k : X^k → Z^m; a *menu* is a testable family of choirs.

**The sampling theorem.** Let c be a fast clock and V an object with dim V ≼_d 1 that has a port: one expanding permutation net with a short seed on the flags of V. For hyperfinite I and D of power-of-two sizes polynomial in q, every P with 2 ≤ P polynomial in q, every ε > 0 in R_G that is not negligible and every standard a with [q^a] small, one menu with q^a rows serves every rig: for every k with [k] small, every rig with coordinates I and designs D that has a laser (P, p, h) with k ≤ p·q^a, every embedding X^k → V and every b ≥ 0 with res(q^a) ≤ b², some seed σ has dim ker run_k(σ) ≤ res(q^a)·h + b·dim X + ε.

Two further headlines lead there. *The twist inequality*: if taps f_i : X → Z with delays δ_i form a good datum for beats u and v, carry an opposite pair of flags on X into one on Z with shifts ±k·δ_i (k moderate) up to a slack η with 0 ≤ η ≺_q 1, dim X ≼_d 1 and F is a flag within [0, 1] with u-stable cuts, then the fill of Σ_i f_i at the return of F is at most, up to a negligible error, the mean over frequencies z of the fill of the response Σ_i v(z·δ_i)∘f_i at F. *The one-row theorem*: for a fast clock with a supply of expanding nets on V, and P, I, D and ε as above, there is one draw of plays such that, for every rig with a laser (P, p, h) whose input X embeds in V and every u-stable U ≤ X, the mean rank of the drawn maps on U is at least res(p)·dim U − h − ε, up to a negligible error.

SamplingFromExpandingNets gives the objects (clocks, rigs, lasers, menus, nets, ports), gossip and consensus on flags, the supply of expanding nets and the Fourier bound for short convolutions; HyperfiniteLengthCategories and its Parts II, III, IV and VI give the universe, residue sums, length categories and the calculus of flags; MetricPoincareInequalities proves, on finite state spaces, the averaging arguments that Layers 2 and 3 carry out for residue averages.

## How to read the build

Layer 1 builds flags painted through screens, returns along opposite pairs, the fill of a map, tolls and the twist inequality. Layer 2 proves the one-row theorem: rays and their returns, the first payout, merged rays, twisted plays, gates that keep a walk vertex, the transfer theorem and levels. Layer 3 passes to many rows: a decrement chain, strums and tremolos on columns, cues, the tally of a stack and marches along lazy walks. Layer 4 multiplies the rows by q at each step and cashes the cue into the kernel bound.

## Conventions

- **Section numbers.** Sections are numbered k.n, where k is the layer and n runs once through the roadmap: 1.1–1.5, 2.6–2.12, 3.13–3.17 and 4.18–4.19. A clause (x) of section k.n is cited as §k.n(x). The family cites this roadmap by the short form §n(x), which means §k.n(x) here: the sampling theorem §19(b) is §4.19(b), and §12(c) is §2.12(c).
- **The other parts.** HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII, HyperfiniteLengthCategoriesPartIV, HyperfiniteLengthCategoriesPartVI and SamplingFromExpandingNets are cited by the ids k.n of their section headings, with clause letters. In each of them the family's short number §n is the section k.n with the same minor number n, outside Layer 0 of HyperfiniteLengthCategoriesPartII: the sections 0.3–0.13 of that layer lie outside the family's numbering of that roadmap, except that the family's Part II §3 is its section 0.13. Thus HyperfiniteLengthCategoriesPartIV §3.10 is the family's "Part IV §10"; the family's "Part I §§1–7, 8–15, 16–18 and 19–21" are the sections 1.1–1.7, 2.8–2.15, 3.16–3.18 and 4.19–4.21 of SamplingFromExpandingNets; and its "H.VI §§5–7, 8–10 and 11–16" are the sections 2.5–2.7, 3.8–3.10 and 4.11–4.16 of HyperfiniteLengthCategoriesPartVI. On the *Needs:* lines and in the Dependencies paragraphs each supplier id stands directly after the supplier's full name, one id per item (SamplingFromExpandingNets 4.20, HyperfiniteLengthCategoriesPartII 4.13); elsewhere it carries the section sign.
- **The framework.** Internal types, transfer, internal maps A →ᵢ B, internal predicates, [n] = {i ∈ ℕˢ : i < n}, internal cardinality |A|ₕ, testable types and legal families are those of HyperfiniteLengthCategories §§2.4, 2.5, 3.6–3.8 and 4.9–4.12; for a type, *hyperfinite* means internally finite (HyperfiniteLengthCategories §3.6(c)), the word SamplingFromExpandingNets §1.7(a) uses. The relations ≼_g, ≺_g, ≤ₐ_g and =ₐ_g (x ≤ₐ_g y when max(x − y, 0) ≺_g 1), scales, G-moderate elements, the residue field R_G with res, G-small types, maxima of legal families, residue expectations E, residue sums Σ, uniform averages avg over testable nonempty types and telescoping over internal subsets are HyperfiniteLengthCategoriesPartII §§1.1, 1.2 (scales in (b), G-moderate elements in (d)), 2.6, 2.7, 3.8 and 4.11–4.13; internal laws (internal finitely supported probabilities, with point masses and bind) are HyperfiniteLengthCategoriesPartII §4.10. Signatures kx at G and length categories C at G with signature kx are HyperfiniteLengthCategoriesPartIII §§1.2 and 2.4. Subobjects, dim, maps, images, kernels, rank–nullity, hyperfinite products Π with eval_i and single_i, copi, meets and joins and dim Π = Σ dim are HyperfiniteLengthCategoriesPartIII §§3.9, 3.12, 4.15–4.17 and 5.18. Grains, flags with cuts X_t, "within [a, b]", boxes, const_a, 0, indicators 1_U, +, shift, scale, seg, tr, moment, pair, lift, over, leak_f, passing through a map and the layer integral with its levelwise comparison are HyperfiniteLengthCategoriesPartIV §§1.1–1.4, 2.5–2.7 and 3.8–3.11. The distance d(X, Y) and norm ‖X‖ = d(X, 0) of flags, with d(X, Y)² = pair(X, X) + pair(Y, Y) − 2pair(X, Y), the bounds d(X + Z, Y + W) ≤ d(X, Y) + d(Z, W), |pair(X, Z) − pair(Y, Z)| ≤ d(X, Y)·‖Z‖, |pair(X, Y)| ≤ ‖X‖·‖Y‖ and ‖X + Y‖² = ‖X‖² + ‖Y‖² + 2pair(X, Y), the products pi of legal families of flags, and mid(X, Y) = scale(X + Y, 1/2) with the CN inequality d(mid(X, Y), Z)² ≤ (d(X, Z)² + d(Y, Z)²)/2 − d(X, Y)²/4 and the midpoint pairing (pair(X, Z) + pair(Y, Z))/2 ≤ pair(mid(X, Y), Z) are HyperfiniteLengthCategoriesPartVI §§2.5, 2.6, 4.11 and 4.13(a)–(b), for flags read through their fine points (HyperfiniteLengthCategoriesPartVI §3.10).
- **The clock.** A clock c at G (SamplingFromExpandingNets §1.1) has L, g ∈ ℕˢ and puts q = 2^L, t = L·g, S = 2^(Lg), M = 2^(Lg²), N = 2^(Lg³) and d = res q ∈ R_G; c is *fast* when 2^(t²) is G-moderate. Time = [N] (SamplingFromExpandingNets §4.19), the lanes are [T] with T = N − M² (SamplingFromExpandingNets §4.20), and unit = 1/M. *Negligible* means ≺_d 1; ≤ₐ is ≤ₐ_d; ≼ and ≺ without index are ≼_2 and ≺_2; "polynomial" means ≼_q 1. The letter d alone, as an index or an element of R_G, is res q; d(X, Y), with two flags, is the distance.
- **Legality and averages.** Families are legal and averages are over testable nonempty types unless said. ≤ₐ_d between legal families passes to averages and residue expectations over a probability: the difference of the two averages is at most the largest value of the difference of the families, which is attained (HyperfiniteLengthCategoriesPartII §3.8(e)). The routes use this without repeating it.
- **Letters.** As in SamplingFromExpandingNets, e ∈ D is a design and δ_i a delay. The letters of the clock (c, d, q, S, M) and of the residue field are not reused for other objects: the slack of 1.5 is η and its second opposite pair (p′, m′); a choir is Γ and a menu ℳ; the nets of 2.10(a) are α and γ; the scores of 2.11(b) are f, Φ_i and Ψ_i; the family of setlists of 3.16 is Λ; and the return of a pair (p, m) is ret_(p,m). Letters reused locally: p is a mask in 1.1, 1.4 and 3.14, a flag in 1.2 and 1.5, a net in 2.10–2.11 (the net of a site is p_s in 2.12 and 3.17) and the laser's fraction elsewhere; q is a mask in 1.1 and 1.4 and the clock's q elsewhere, and in 3.16 any element with [q] and [qm] G-small; M is a flag in 1.2(g) and 1.4(d) and the clock's M elsewhere; P is a flag in 1.2(g), 1.4(d) and the route of 3.14(d) and the laser's bound elsewhere; e is also a family of masks in 1.4(b), a permutation in 2.10(a) and an exponent in 2.8(b) and 4.19(b); t is the clock's t = L·g in 2.8(b) and 3.17 and elsewhere a level (as in the cut X_t) or a natural number; T is a draw from 2.9 on, or, in 3.15, 3.16, 3.17 and 4.19(a), an internal family of choirs over a testable nonempty type, while res(T) in 1.5 is the number of lanes. The list names the letters whose meaning changes from section to section; any other letter a section introduces has the meaning given there.
- **Words with other meanings.** The *mark* of 2.9 is not a mark of denominator m (SamplingFromExpandingNets §2.12); the *gates* of 2.10 are not the gates of a tower (SamplingFromExpandingNets §3.18(b)); the *price of a toll* (1.4(d)) is not price(p, F) (SamplingFromExpandingNets §2.11(b)); the *cost* of 3.14(b) is not a monotone cost along a run (SamplingFromExpandingNets §2.15(c)); the *tickets* of 2.10–2.11 are not the ticket map of a tower (SamplingFromExpandingNets §3.18(a)); the *menus* here are those of SamplingFromExpandingNets §1.5, not the finite sets of permutations of HyperfiniteLengthCategoriesPartVI §4.13(e). The *packing* bound of 1.4(b) is not the packed internal map of HyperfiniteLengthCategories §4.12(a), and the *hinge moves* of 2.10(a) are not the hinge functionals of HyperfiniteLengthCategoriesPartVI §2.7. The rays, opposite pairs, spins and waves here are single flags and their returns, not the ensembles of ExtractionOfGaussianFlagsPartV. "The sampling theorem" is neither the Whittaker–Shannon theorem of SamplingAndDiscreteFourierAnalysis §6.3 nor the sampling theorem for k-uniform strategies of ApproximateNashEquilibria §3.1.
- **Conventions with witnesses.**
  - *The return adds p first.* ret_(p,m)(X) = (X + p) + m, and + of flags is not associative (HyperfiniteLengthCategoriesPartIV §1.4, Checks). In the plane witness of 1.2 (Checks), ret(1_w) = (1_w + 1_u) + M = 1_v, while 1_w + (1_u + M) = 1_w + 0 = 1_w.
  - *Cuts are taken with ≤.* A painted flag has X_t = s({t ≤ x}); for x the indicator of a mask p its cut is s(p) at t = 1, so the flag is 1_(s(p)) (1.1, Checks).
  - *The decrement chain stops at 0.* From the stop 0 every step stays at 0, so cool(p, 1, 0) is the point mass at 0 for every p (3.13).
  - *Rows of a stack.* Row (j, t) of stack(Λ), row t of the j-th choir of the setlist, has index t + m·j (Mathlib `finProdFinEquiv` sends (j, t) to t + m·j); for q = 2 and m = 3 the row of index 4 is row 1 of Λ_1.
  - *Notes.* Column j carries the note M − (j + 1), so that the wall of the notes at height M − j is the set of columns before j (3.14, Checks).
- **Sources and statuses.** OAI26lib is the collection's formal library at commit 25d68c0 of the repository openai/math; its files are named SAM/File.lean for lean/OAI/NumberTheory/EllipticRank/SAM/File.lean, and a Locator line names files and declarations in plain type: these are the library's names, not names of this roadmap. OAI26TSF, the manuscript M2, is cited by printed number and page and is compared, never used. Both texts are machine-written and unrefereed. *Status T1*: the route written is complete from the cited sections and earlier sections, with the inequalities that the library leaves to its tactics (trop, rtrop, xrtrop, focus_sum, legal) written out. Every statement of this roadmap is proved in the collection's Lean development, by a declaration with a closed term in the files its Locator line names, which contain no sorry or axiom; nothing is built here. The Checks are written here and are not the collection's.

## Layer 1: Screens, returns, fills, tolls and the twist inequality

Flags painted through a screen turn weights on labels into flags, so that sums and shifts of flags are sums and shifts of weights (1.1). An opposite pair of painted flags defines a return, a contraction whose energy is controlled by a width (1.2). The fill of a map is the trace of a flag less its moment on the kernel (1.3). Masses through a screen are supermodular, and the toll of a reading is paid by the width of a painted pair (1.4). The twist inequality bounds the fill of a sum of delayed taps at a returned flag by the mean fill of the frequency responses (1.5).

### 1.1 Screens, painted flags and walls

Let s be a screen of an internal type A on an object V (SamplingFromExpandingNets §1.3(b)): a legal map from the internal predicates on A, the *masks*, to Sub V, sending the full mask to ⊤, the empty mask to ⊥, and meets and joins of masks to meets and joins. The intersection p ∩ q, the union p ∪ q, the complement ¬p and the fibres {y = i} of an internal map y are masks.

(a) s is monotone, s(p) = ⊤ if every label lies in p and s(p) = ⊥ if none does. *Cover:* if I is G-small, f : I →ᵢ masks is internal, every a ∈ p lies in some f_i, and s(f_i) ≤ U for every i, then s(p) ≤ U.

(b) *Painted flags.* A flag X on V is *painted by* x : A → ℝˢ through s if the values x(a) lie in one grain, x is the value map of an internal map A →ᵢ ℝˢ, and X_t = s({a : t ≤ x(a)}) for every t. For an internal x with values in a grain g, the *canvas* of x on g, with cuts s({t ≤ x}), is a flag painted by x. The flag const_b is painted by the constant b (G-moderate), and the indicator 1_(s(p)) by the indicator of p. If X and Y are painted by x and y: x ≤ y at every label gives X ≤ Y, so equal weights give equal flags; |x| ≤ b with b G-moderate gives box b; X + Y is painted by x + y; shift(X, b) is painted by x + b; scale(X, b) is painted by b·x for G-moderate b ≥ 0; and x + y = 0 gives X + Y = 0.

(c) *Ink.* For an internal x : A →ᵢ ℕˢ with x ≤ n, and n, u G-moderate, the *ink flag* of (x, u) is the canvas of u·x on the grain {u·i : i ≤ n}; it is painted by u·x.

(d) *Walls.* wall(x, k) = {a : k ≤ x(a)}. If [n] is G-small, x ≤ n, u ≥ 0 is G-moderate and X is painted by u·x, then for every flag F on V

    pair(F, X) = res(u)·Σ_(i<n) moment(F, s(wall(x, i + 1))),

and if X is painted by −u·x, then pair(F, X) = res(u)·Σ_(i<n) (moment(F, s(¬wall(x, i + 1))) − tr F).

Route (T1).
- (a) The meet and join laws give monotonicity and the values at the full and empty masks. Cover: φ(t) = dim(U ⊔ s(∪_(i∈t) f_i)) for internal t ⊆ I does not change when i is added to t, as s(f_i) ≤ U; telescoping over internal subsets (HyperfiniteLengthCategoriesPartII §4.13(c)) gives φ(I) = φ(∅) = dim U, so U ⊔ s(∪_i f_i) = U (HyperfiniteLengthCategoriesPartIII §3.9(c)), and s(p) ≤ s(∪_i f_i) ≤ U.
- (b) The cuts by cases; the box by HyperfiniteLengthCategoriesPartIV §1.2(c). Sum: (X + Y)_t ≤ c iff X_a ⊓ Y_b ≤ c whenever t ≤ a + b (HyperfiniteLengthCategoriesPartIV §1.4(d)). Each X_a ⊓ Y_b = s({a ≤ x} ∩ {b ≤ y}) lies below s({t ≤ x + y}); conversely {t ≤ x + y} is covered by the masks {r ≤ x} ∩ {t − r ≤ y}, r over the grain of x, whose images lie below X_r ⊓ Y_(t−r) ≤ (X + Y)_t, and (a) applies. shift(X, b) = X + const_b (HyperfiniteLengthCategoriesPartIV §3.11(a)); scale by HyperfiniteLengthCategoriesPartIV §1.4(d); for opposite weights, X + Y and 0 are both painted by 0.
- (c) (b) on the grain {u·i : i ≤ n}, which is the image grain of i ↦ u·i on [n + 1].
- (d) For u = 1: pair(F, X ⊓ const_i) runs from 0 at i = 0 to pair(F, X) at i = n, and the step from i to i + 1 is moment(F, s(wall(x, i + 1))), the cut of X on (i, i + 1] being s(wall(x, i + 1)) (a pulse, HyperfiniteLengthCategoriesPartIV §2.5(e)); sum the steps (HyperfiniteLengthCategoriesPartII §4.12). General u by scaling (HyperfiniteLengthCategoriesPartIV §3.10(c)). Negative side: shift(X, u·n) is painted by u·(n − x) and pair(F, shift(X, u·n)) = pair(F, X) + res(u·n)·tr F (HyperfiniteLengthCategoriesPartIV §3.10(c)); reindex i ↦ n − 1 − i, as wall(n − x, i + 1) = ¬wall(x, n − i).

*Needs:* SamplingFromExpandingNets 1.3; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartII 4.13; HyperfiniteLengthCategoriesPartIII 3.9; HyperfiniteLengthCategoriesPartIV 1.1; HyperfiniteLengthCategoriesPartIV 1.2; HyperfiniteLengthCategoriesPartIV 1.3; HyperfiniteLengthCategoriesPartIV 1.4; HyperfiniteLengthCategoriesPartIV 2.5; HyperfiniteLengthCategoriesPartIV 2.6; HyperfiniteLengthCategoriesPartIV 3.10; HyperfiniteLengthCategoriesPartIV 3.11.

Locators: OAI26lib SAM/Mask.lean (Mask.cap, Mask.cup, Mask.inv, Mask.fiber, Screen.mono, Screen.all, Screen.none, Screen.cover); SAM/Paint.lean (Screen.Paint, Screen.canvas, paint_canvas, paint_const, paint_flag, Paint.mono, Paint.eq, Paint.box, Paint.add, Paint.shift, Paint.scale, Paint.axis); SAM/Ink.lean (palette, Screen.ink, paint_ink); SAM/Walls.lean (Mask.wall, pair_tick, Paint.rise, Paint.fall).

*Status:* T1.

**Checks.**
- *The cuts use ≤.* For x the indicator of a mask p, the canvas has the cut ⊤ for t ≤ 0, s(p) on (0, 1] and ⊥ after, so it is the indicator 1_(s(p)). With t < x in place of t ≤ x the cut would be s(p) at t = 0 and ⊥ at t = 1: a right-continuous map, which is not the cut map of a flag (it is not ⊤ at the least point 0 of its grain).
- *Walls with one step.* For x the indicator of p, u = 1 and n = 1, (d) reads pair(F, 1_(s(p))) = moment(F, s(p)), the pairing with an indicator (HyperfiniteLengthCategoriesPartIV §3.10(c), with the Checks of HyperfiniteLengthCategoriesPartIV §2.6). The flag painted by −x is shift(1_(s(¬p)), −1), and the negative form reads pair(F, shift(1_(s(¬p)), −1)) = moment(F, s(¬p)) − tr F, which is the shift rule pair(F, shift(Y, −1)) = pair(F, Y) − tr F.

Comparison: the collection's own device for turning internal weights on labels into flags.

### 1.2 Opposite pairs, returns, energy and width

For flags p, m and X on V, the *return* is ret_(p,m)(X) = (X + p) + m, the *energy* energy_(p,m)(X) = d(X, ret X)² and the *width* width_(p,m)(X) = −pair(X, p) − pair(X, m). The pair (p, m) is *opposite* if p + m = 0. The indices are dropped when the pair is clear.

(a) d(ret X, ret Y) ≤ d(X, Y) for all flags p, m, X, Y.

Let (p, m) be an opposite pair.

(b) (m, p) is an opposite pair; ret 0 = 0; ret const_a = const_a for G-moderate a; ret keeps "within [0, 1]" and the trace; ‖ret X‖ ≤ ‖X‖; and ‖p‖ = ‖m‖.

(c) −pair(X, p) − (‖X‖² − ‖ret X‖²)/2 ≤ pair(ret X, m).

(d) 0 ≤ energy(X) ≤ 2·width(X), so width(X) ≥ 0; and width(X) ≤ d(X, ret X)·(‖p‖ + ‖X‖).

(e) If (Y + m) + p = Y, then pair(X, Y) ≤ pair(ret X, Y).

(f) energy(X) ≤ 8·d(X, Y)² + 8·width(Y) for all X, Y.

(g) *Slope and bend.* If P, M, Z and W′ are painted through one screen s by z, −z, z + w and w, then pair(F, Z) − pair(F, P) − ‖F‖²/2 ≤ pair(ret_(P,M) F, W′) for every flag F. *Bend:* if [n] is G-small and nonempty, P_i and M_i (i ≤ n + 1) are legal families painted through s by z_i and −z_i with z_(i+1) = z_i + w for i ≤ n, and U and D are painted by w and −w, then

    avg_(i<n) width_(U,D)(ret_(P_(i+1),M_(i+1)) F) ≤ ‖F‖² + width_(U,D)(F)/res(n).

(h) width_(scale(P,u), scale(M,u)) = res(u)·width_(P,M) for G-moderate u ≥ 0.

Route (T1).
- (a) d(X + Z, Y + Z) ≤ d(X, Y) (HyperfiniteLengthCategoriesPartVI §2.6(c)), twice.
- (b) 0 + X = X, X + 0 = X, X + const_a = shift(X, a) and shift(p, a) + m = shift(p + m, a) (HyperfiniteLengthCategoriesPartIV §§3.9(b) and 3.11(a)); + is monotone (HyperfiniteLengthCategoriesPartIV §1.4(d)) and tr is additive (HyperfiniteLengthCategoriesPartIV §3.10(a)); the norm bound is (a) with Y = 0; ‖m‖ = d(0 + m, p + m) ≤ d(0, p) = ‖p‖, and symmetrically.
- (c) pair(X + p, m) + pair(m, m) ≤ pair(ret X, m) by superadditivity of the pairing (HyperfiniteLengthCategoriesPartIV §3.10(c)), and ‖ret X‖² = ‖X‖² + 2pair(X, p) + ‖p‖² + ‖m‖² + 2pair(X + p, m) by the norm of a sum (HyperfiniteLengthCategoriesPartVI §2.6(a)) twice; use ‖p‖ = ‖m‖.
- (d) pair(X, ret X) ≥ pair(X, X + p) + pair(X, m) ≥ ‖X‖² + pair(X, p) + pair(X, m), so energy = ‖X‖² + ‖ret X‖² − 2pair(X, ret X) ≤ 2·width, using ‖ret X‖ ≤ ‖X‖. With B = ret X: pair(X, m) ≥ pair(B, m) − d(X, B)·‖m‖, then (c), and (‖X‖² − ‖B‖²)/2 ≤ d(X, B)·‖X‖ (multiply ‖X‖ ≤ d(X, B) + ‖B‖ by ‖X‖ and use ‖B‖·‖X‖ ≤ (‖X‖² + ‖B‖²)/2).
- (e) d(Y, p) = d((Y + m) + p, 0 + p) ≤ ‖Y + m‖; squaring and ‖p‖ = ‖m‖ give pair(Y, p) + pair(Y, m) ≥ 0; superadditivity twice gives pair(ret X, Y) ≥ pair(X, Y) + pair(p, Y) + pair(m, Y).
- (f) d(X, ret X) ≤ 2d(X, Y) + d(Y, ret Y) by the triangle inequality and (a); (2a + c)² ≤ 8a² + 2c², and c² ≤ 2·width(Y) by (d).
- (g) With Y = ret F: pair(F, Z) ≤ pair(Y, Z) by (e), since (Z + M) + P is painted by z + w as Z is, so equals Z (1.1(b)); (c) for (P, M); Z + M = W′ (both painted by w), and pair(Y, Z) + pair(Y, M) ≤ pair(Y, W′); add and drop ‖Y‖² ≥ 0. Bend: with r_i = pair(F, P_i) − pair(F, P_(i+1)), the first claim for (P_(i+1), M_(i+1)) with Z = P_(i+2), W′ = U and with Z = P_i, W′ = D gives width_(U,D)(ret_(i+1) F) ≤ ‖F‖² + r_(i+1) − r_i; summing over i < n (HyperfiniteLengthCategoriesPartII §4.12), Σ ≤ res(n)·‖F‖² + r_n − r_0, and r_n − r_0 ≤ width_(U,D)(F) from pair(F, P_n) + pair(F, U) ≤ pair(F, P_(n+1)) and pair(F, P_1) + pair(F, D) ≤ pair(F, P_0) (superadditivity, 1.1(b)); divide by res(n) > 0.
- (h) pair(X, scale(P, u)) = res(u)·pair(X, P) (HyperfiniteLengthCategoriesPartIV §3.10(c)).

*Needs:* §1.1; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartIV 1.4; HyperfiniteLengthCategoriesPartIV 3.9; HyperfiniteLengthCategoriesPartIV 3.10; HyperfiniteLengthCategoriesPartIV 3.11; HyperfiniteLengthCategoriesPartVI 2.5; HyperfiniteLengthCategoriesPartVI 2.6; HyperfiniteLengthCategoriesPartVI 3.10; HyperfiniteLengthCategoriesPartVI 4.13.

Locators: OAI26lib SAM/Return.lean (Flag.norm_triangle, Flag.d_plus, Flag.absorb_norm, Flag.pair_lip, Flag.pair_add, Flag.norm_box, Flag.norm_unit, ringBack, energy, width, Axis, Axis.symm, Axis.return_zero, Axis.return_const, Axis.within, Axis.tr, Axis.contraction, Axis.norm, Axis.norm_eq, Axis.rebate, Axis.energy_le, Axis.width_nonneg, Axis.width_le, Axis.improves, Axis.weak); SAM/Bend.lean (slope_bound, bend, width_scale).

*Status:* T1.

**Checks.**
- *A plane witness.* Let V be an object of dimension 2 with three subobjects u, v, w of dimension 1 meeting pairwise in ⊥ (as three lines of a plane), so that any two of them join to ⊤, and let s be the screen of A = {a, b} with s({a}) = u and s({b}) = v. For x(a) = 1 and x(b) = 0, the flag P painted by x is 1_u and the flag M painted by −x is shift(1_v, −1); P + M is painted by 0, so it is 0. Then 1_w + 1_u = const_1, so ret(1_w) = const_1 + M = 1_v; pair(1_w, P) = dim(w ⊓ u) = 0 and pair(1_w, M) = pair(1_w, 1_v) − tr 1_w = −1, so width(1_w) = 1; energy(1_w) = d(1_w, 1_v)² = 1 + 1 − 0 = 2. So (d) holds with equality, energy = 2·width, and (c) holds with equality, 0 ≤ pair(1_v, M) = 1 − 1 = 0. Also ‖P‖² = 1 and ‖M‖² = pair(1_v, M) − tr M = 0 − (1 − 2) = 1, as (b) says.
- *The pair must be opposite.* For p = m = const_1, which have p + m = const_2, ret 0 = const_2 ≠ 0.
- *Not an associative sum.* In the plane witness, 1_w + (P + M) = 1_w + 0 = 1_w differs from ret(1_w) = 1_v: the return is not X + (p + m).

Comparison: ContinuousRankLatticesAndFiltrationsPartII §4.5 treats opposite pairs x ⊞ x′ = 0 in a CAT(0) metric space with a cone structure and their cancellation sets; (b), the sign half of (d) and (e) are the counterparts here, for flags, which are only pseudometric, with distances in R_G and a sum that is not associative, so this section is not an instance of that one and keeps its route. The quantitative bounds (c), (d) and (f) for arbitrary X have no counterpart there. M2's width of a subobject (OAI26TSF, Definition 11.19, p. 309) is the counterpart of the width.

### 1.3 The fill of a map

For a map f : V → W and a flag X on V, the *fill* is fill_f(X) = tr X − moment(X, ker f).

(a) fill_f(X) = lift(X, U ↦ dim f(U)); for X within [0, 1], fill_f(X) = leak_f(X, 0), 0 the zero flag of W; and fill_f(1_U) = dim f(U).

(b) fill_f(mid(X, Y)) ≤ (fill_f X + fill_f Y)/2; |fill_f X − fill_f Y| ≤ d(X, Y)·(2 + 2·dim V); |moment(X, U) − moment(Y, U)| ≤ d(X, Y)·(1 + dim V); tr mid(X, Y) = (tr X + tr Y)/2; and (moment(X, U) + moment(Y, U))/2 ≤ moment(mid(X, Y), U).

(c) For X within [0, 1]: U ↦ moment(X, U) is monotone, ≥ 0 and ≤ dim U, and moment(X, U′) − moment(X, U) ≤ dim U′ − dim U for U ≤ U′; Y ≤ Z gives pair(X, Y) ≤ pair(X, Z); 0 ≤ fill_f X ≤ dim V; and moment(X, U) ≤ fill_f(X) + dim(U ⊓ ker f).

Route (T1).
- (a) Levelwise rank–nullity dim(U ⊓ ker f) + dim f(U) = dim U (HyperfiniteLengthCategoriesPartIII §3.12(c)) in tr = lift(X, dim) and in moment(X, ker f) = lift(X, U ↦ dim(U ⊓ ker f)) (HyperfiniteLengthCategoriesPartIV §§2.6(b) and 3.10(c)). leak_f(X, 0) has the density dim f(X_t) for t > 0 and 0 for t ≤ 0, where X_t = ⊤ (HyperfiniteLengthCategoriesPartIV §§2.6–2.7). tr 1_U = dim U and moment(1_U, ker f) = dim(U ⊓ ker f).
- (b) moment(X, U) = pair(X, 1_U) (HyperfiniteLengthCategoriesPartIV §3.10(c), with the Checks of HyperfiniteLengthCategoriesPartIV §2.6), so |moment(X, U) − moment(Y, U)| ≤ d(X, Y)·‖1_U‖ (HyperfiniteLengthCategoriesPartVI §2.6(c), read for flags through HyperfiniteLengthCategoriesPartVI §3.10), and ‖1_U‖ ≤ ‖1_U‖² + 1/4 ≤ dim V + 1; the fill bound is two such differences (U = ⊤ and U = ker f). For mid: tr is additive and res(1/2) = 1/2; the moments by the midpoint pairing (HyperfiniteLengthCategoriesPartVI §4.13(b)); fill is a difference of the two.
- (c) The slope inequality of HyperfiniteLengthCategoriesPartIV §3.10(c) between X and const_0, const_1, with moment(const_a, U) = res(a)·dim U; pair(X, ·) is a lift of the monotone moment(X, ·); and supermodularity of moment(X, ·) at U and ker f with moment(X, U ⊔ ker f) ≤ tr X.

*Needs:* HyperfiniteLengthCategoriesPartIII 3.12; HyperfiniteLengthCategoriesPartIV 1.3; HyperfiniteLengthCategoriesPartIV 2.6; HyperfiniteLengthCategoriesPartIV 2.7; HyperfiniteLengthCategoriesPartIV 3.10; HyperfiniteLengthCategoriesPartVI 2.6; HyperfiniteLengthCategoriesPartVI 3.10; HyperfiniteLengthCategoriesPartVI 4.13.

Locators: OAI26lib SAM/Fill.lean (pair_marker, moment_mono, pair_mono, moment_nonneg, moment_slope, moment_le, moment_mid, tr_mid, moment_lip, fill, fill_mid, fill_lip, fill_marker, fill_nonneg, fill_le, pay_marker, fill_lift, fill_leak).

*Status:* T1.

**Checks.**
- *Two extreme maps.* For f = 0, ker f = ⊤ and fill_0(X) = tr X − moment(X, ⊤) = 0; for an injective f, ker f = ⊥ and fill_f(X) = tr X.
- *The kernel, not a complement.* Let f : V → W be a map of rank 1 from an object of dimension 2 with kernel a line ℓ. Then fill_f(1_ℓ) = 1 − 1 = 0 = dim f(ℓ), fill_f(1_w) = 1 for a line w ≠ ℓ, and fill_f(const_1) = 2 − 1 = 1 = rank f. Subtracting the moment on a complement w of ℓ instead would give 1 for 1_ℓ.

Comparison: fill_f is the layer integral of U ↦ dim f(U), which is submodular (f(a ⊔ b) = f(a) ⊔ f(b), f(a ⊓ b) ≤ f(a) ⊓ f(b), and dim is modular). The midpoint convexity of (b) is the submodular case of HyperfiniteLengthCategoriesPartIV §3.10(b) at t = 1/2, mid(X, Y) being seg(X, Y, 1/2); its general form for step maps of any lattice is the section on the Lovász extension along chains of a lattice that HyperfiniteLengthCategoriesPartIV places at the end of MatroidOptimization Layer 4. The route above argues through the pairing, as the collection's Lean does.

### 1.4 Masses, overlaps and tolls

Let s be a screen of A on V and F a flag on V, and put mass(p) = moment(F, s(p)) for masks p.

(a) mass(p) + mass(q) ≤ mass(p ∩ q) + mass(p ∪ q); mass(∅) = 0; mass(full) = tr F; mass(p ∩ q) + mass(p ∩ ¬q) ≤ mass(p); and, for F within [0, 1], mass is monotone and ≥ 0.

(b) Let I be G-small and F within [0, 1].
- *Overlap.* For an internal e : I →ᵢ masks and a G-moderate b ≥ 0 such that #{i : a ∈ e_i} ≤ b for a ∈ p and = 0 for a ∉ p: Σ_i mass(e_i) ≤ res(b)·mass(p).
- *Packing.* For a legal family of pairwise disjoint masks e_i ⊆ p: Σ_i mass(e_i) ≤ mass(p).
- *Blackouts.* If I is hyperfinite and nonempty, 0 ≤ b ≤ 1, and every a ∈ p lies in e_i for a fraction at least b of the i ∈ I, then avg_i mass(p ∩ ¬e_i) ≤ (1 − res b)·mass(p).

(c) *Crossings and tolls.* crossing(q) = tr F − mass(q) − mass(¬q); for an internal y : A →ᵢ I with I G-small, toll_y(p) = mass(p) − Σ_i mass(p ∩ {y = i}). Always mass(p) ≤ mass(p ∩ q) + mass(p ∩ ¬q) + crossing(q) and toll_y(p) ≤ toll_y(p ∩ q) + toll_y(p ∩ ¬q) + crossing(q). For F within [0, 1]: toll_y ≥ 0; toll_y(p) = 0 if y is constant on p; toll_z(p) ≤ toll_y(p) + Σ_i toll_z(p ∩ {y = i}) for an internal z : A →ᵢ J with J G-small; and if a, b ∈ p, y(a) = y(b) and a ∈ q force b ∈ q, then mass(p) ≤ mass(p ∩ q) + mass(p ∩ ¬q) + toll_y(p).

(d) *Price of a toll.* Let F be within [0, 1], x : A →ᵢ ℕˢ internal with x ≤ n, where n, k ∈ ℕˢ and u ≥ 0 in ℝˢ are G-moderate, suppose y(a) = y(b) whenever a, b ∈ p and |x(a) − x(b)| ≤ k, and let P and M be painted by u·x and −u·x. Then res(u)·res(k)·toll_y(p) ≤ width_(P,M)(F).

Route (T1).
- (a) Supermodularity of moment(F, ·) (HyperfiniteLengthCategoriesPartIV §3.10(c)) with the meet and join laws of the screen; the last inequality is the first at (p ∩ q, p ∩ ¬q); monotonicity and positivity by 1.3(c).
- (b) For internal t ⊆ I let X_t be the ink flag of a ↦ #{i ∈ t : a ∈ e_i} with unit 1. X_∅ = 0 and X_(t+i) = X_t + 1_(s(e_i)) for i ∉ t (1.1(b)), so pair(X_(t+i), F) ≥ pair(X_t, F) + mass(e_i) by superadditivity; telescoping (HyperfiniteLengthCategoriesPartII §4.13(d)) gives Σ_i mass(e_i) ≤ pair(X_I, F) ≤ pair(scale(1_(s(p)), b), F) = res(b)·mass(p) (1.1(b), 1.3(c)). Packing: b = 1, a G-small type being testable (HyperfiniteLengthCategoriesPartII §2.7(d)) and a legal family on a testable type internal (HyperfiniteLengthCategories §4.10(c)). Blackouts: the overlap bound for the masks p ∩ ¬e_i, with count at most |I|ₕ·(1 − b) on p, divided by res(|I|ₕ).
- (c) The crossing inequality is (a) at (p ∪ q, ¬q) plus (a) at (p, q); for tolls apply it to p and use (a) on each fibre. toll ≥ 0 is packing of the fibres; for a constant y one fibre carries p. Composition: the double sum Σ_i Σ_j mass(p ∩ {y = i} ∩ {z = j}) is at most Σ_j mass(p ∩ {z = j}) by packing. Terminal: each fibre of p lies in q or in ¬q, so Σ_i mass(p ∩ {y = i}) ≤ mass(p ∩ q) + mass(p ∩ ¬q) by toll ≥ 0 on p ∩ q and on p ∩ ¬q.
- (d) By 1.1(d) with n + k for n, width_(P,M)(F) = res(u)·Σ_(1≤t≤n+k) crossing(wall(x, t)). Put f(t) = toll_y(p ∩ wall(x, t)), which is 0 for t > n. The toll inequality of (c) for q_t = p ∩ wall(x, t − k) (truncated subtraction), split by wall(x, t): q_t ∩ wall(x, t) = p ∩ wall(x, t), and on q_t ∩ ¬wall(x, t) the values of x lie in [t − k, t), so y is constant there and its toll is 0; thus f(t − k) − f(t) ≤ crossing(wall(x, t)). The sliding sum Σ_(1≤t≤n+k) (f(t − k) − f(t)) = res(k)·f(0) by an exchange of two residue sums (HyperfiniteLengthCategoriesPartII §4.12(c)).

*Needs:* §§1.1–1.3; HyperfiniteLengthCategories 4.10; HyperfiniteLengthCategoriesPartII 2.7; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartII 4.13; HyperfiniteLengthCategoriesPartIV 3.10.

Locators: OAI26lib SAM/Overlap.lean (Screen.mass, mass_mono, mass_none, mass_nonneg, mass_all, count, overlap, packing, blackouts); SAM/Traverse.lean (slide_sum, swap_sum, sort, split, crossing, split_fee, toll, toll_nonneg, toll_split, toll_constant, toll_comp, terminal, price_toll).

*Status:* T1.

**Checks.**
- *Overlap is attained.* If every e_i equals p and |I|ₕ = b, then Σ_i mass(e_i) = res(b)·mass(p).
- *A positive toll.* In the plane witness of 1.2, take F = 1_w and y the identity of A = {a, b}. Then mass({a}) = dim(w ⊓ u) = 0, mass({b}) = 0 and mass(A) = tr 1_w = 1, so toll_y(A) = 1 and crossing({a}) = 1; for F = 1_u instead, mass({a}) = 1 and the toll and the crossing are 0. A flag that is not aligned with the screen pays.
- *Blackouts at the ends.* For b = 1 every a ∈ p lies in every e_i, p ∩ ¬e_i is empty and both sides vanish; for b = 0 the claim is monotonicity of mass.

Comparison: (a)–(b) are facts about the set function p ↦ mass(p), supermodular, zero at ∅ and, for F within [0, 1], monotone, on internal masks; they are proved here through the pairing, for internal families over G-small types. For a monotone supermodular function f on the subsets of a finite set with f(∅) = 0, the overlap bound follows from the Lovász extension L of f, as Σ_i f(e_i) ≤ L(Σ_i 1_(e_i)) ≤ L(b·1_p) = b·f(p): L takes the value f(S) at the indicator of S and is positively homogeneous (MatroidOptimization §4.2), it is concave by Lovász's theorem applied to −f (MatroidOptimization §4.4), hence superadditive, and it is monotone on nonnegative weights for monotone f, by the layer form of its definition. Crossings, tolls and the price of a toll are the collection's own.

### 1.5 Oaks and the twist inequality

An *oak* of a beat u on X (SamplingFromExpandingNets §1.3(a)) is a flag F within [0, 1] that passes through every u(a) to itself: u(a)(F_t) ≤ F_t for all a ∈ ℤˢ and all t. Its cuts are u-stable. For flags p on X and p′ on Z and k, η ∈ ℝˢ, a family of taps f_i : X → Z with delays δ_i *sees* (p, p′, k, η) if f_i(p_t) ≤ p′_(t − k·δ_i − η) for all i and t.

**Theorem (twist inequality).** Let I be G-small, (δ, f) a good datum for beats u on X and v on Z (SamplingFromExpandingNets §4.20), (p, m) an opposite pair on X and (p′, m′) one on Z, k G-moderate, 0 ≤ η ≺_q 1, f seeing (p, p′, k, η) and (m, m′, −k, η), dim X ≼_d 1, and F an oak of u. Then

    fill_(Σ_i f_i)(ret_(p,m) F) ≤ₐ_d avg_(z∈Time) fill_(tuned(z))(F),

where tuned(z) = Σ_i v(z·δ_i)∘f_i is the response at z (SamplingFromExpandingNets §4.20).

Route (T1).
1. *Consecutive times.* w = ret F is within [0, 1] (1.2(b)). With Π_T w the product flag on X^T (HyperfiniteLengthCategoriesPartVI §4.11): res(T)·fill_(Σf)(w) ≤ fill_conv(Π_T w), levelwise (1.3(a)) by the following bound at U = w_t: for every U ≤ X, res(T)·dim (Σf)(U) ≤ dim conv(Π_T U). Its proof: conv(Π_T U) = ⋁_(r<T) ray_r(U) (conv is the map out of the product with components ray_r, HyperfiniteLengthCategoriesPartIII §4.16(d)). Put J(n) = ⋁_(r<n) ray_r(U), fold : Z^N → Z the sum of the N coordinates, and cum the endomorphism of Z^N whose coordinate z is the sum of the coordinates s ≤ z. As fold∘ray_r = Σ_i f_i, dim fold(J(n + 1)) ≥ dim (Σf)(U) for n < T. For r < n < T, r + 1 is a lane and r + 1 + δ_i < N, so ray_r − ray_(r+1) maps U into J(n + 1) ⊓ ker fold and cum∘(ray_r − ray_(r+1)) = ray_r; hence J(n) ≤ cum(J(n + 1) ⊓ ker fold) and dim J(n) ≤ dim(J(n + 1) ⊓ ker fold) = dim J(n + 1) − dim fold(J(n + 1)) (HyperfiniteLengthCategoriesPartIII §3.12(c)). Telescoping over n < T (HyperfiniteLengthCategoriesPartII §4.13(e)) gives res(T)·dim (Σf)(U) ≤ dim J(T) − dim J(0) ≤ dim conv(Π_T U). Only δ_i ≤ M² and the legality of the datum are used.
2. *The Fourier bound.* fill_conv(Π_T F) ≤ Σ_z fill_(tuned(z))(F) = res(N)·avg_z fill_(tuned(z))(F), levelwise by SamplingFromExpandingNets §4.20(a) at the u-stable cuts F_t.
3. *Waves.* wave(n, k, p) = Π_(r<n) shift(p, k·r) (k·r G-moderate). Π_T(ret F) is the return of the opposite pair (wave(T, k, p), wave(T, −k, m)) at Π_T F, because Π commutes with + (Πx and Πy pass through each eval_i to x_i and y_i, so Πx + Πy passes to x_i + y_i and (Πx + Πy)_t ≤ Π_i (x_i + y_i)_t; conversely Π_i U_i = ⋁_i single_i(U_i) (HyperfiniteLengthCategoriesPartIII §4.16(d)) and x_i + y_i passes through single_i to Πx + Πy; HyperfiniteLengthCategoriesPartIV §3.11(d)) and shift(x, a) + shift(y, −a) = x + y; and 0 is the return of (wave(N, k, p′), wave(N, −k, m′)) at 0.
4. *Leakage.* fill_conv = leak_conv(·, 0) on flags within [0, 1] (1.3(a)), and leak_conv((A + P″) + M″, (0 + Q″) + S″) ≤ leak_conv(A, 0) + leak_conv(P″, Q″) + leak_conv(M″, S″) (HyperfiniteLengthCategoriesPartIV §3.11(d)).
5. *The wave fee.* shift(wave(T, k, p), −η) passes through conv to wave(N, k, p′): the tap i at lane r maps p_(b − k·r + η) into p′_(b − k·(r + δ_i)), the cut at b of the coordinate r + δ_i < N. So leak_conv(wave(T, k, p), wave(N, k, p′)) ≤ over(Y, shift(Y, −η)) ≤ res(η)·dim X^T = res(η)·res(T)·dim X with Y = wave(T, k, p) (HyperfiniteLengthCategoriesPartIV §§2.7 and 3.11(c); HyperfiniteLengthCategoriesPartIII §4.17(d)); the same for (m, m′, −k).
6. *Conclusion.* So res(T)·Δ ≤ res(N)·α + res(T)·φ with Δ = fill_(Σf)(ret F) ∈ [0, dim X] (1.3(c)), α the average and φ = 2·res(η)·dim X negligible; the lost-lanes bound (SamplingFromExpandingNets §4.20(c)) with x = Δ − φ ≼_d 1 gives Δ − φ ≤ₐ α, and Δ ≤ₐ Δ − φ.

*Needs:* §§1.2 and 1.3; SamplingFromExpandingNets 1.1; SamplingFromExpandingNets 1.3; SamplingFromExpandingNets 4.19; SamplingFromExpandingNets 4.20; HyperfiniteLengthCategoriesPartII 4.13; HyperfiniteLengthCategoriesPartIII 3.12; HyperfiniteLengthCategoriesPartIII 4.15; HyperfiniteLengthCategoriesPartIII 4.16; HyperfiniteLengthCategoriesPartIII 4.17; HyperfiniteLengthCategoriesPartIV 2.7; HyperfiniteLengthCategoriesPartIV 3.11; HyperfiniteLengthCategoriesPartVI 4.11.

Locators: OAI26lib SAM/Twist.lean (Beat.Oak, Beat.Oak.stable, Convolution.Good.lift_low, Convolution.Good.lift_high, Convolution.Sees, Convolution.Good.twist); SAM/Axle.lean (via_eval, via_single, plus_pi, via_sum, via_copi, Axis.pi, leak_fee, add_shift, cancel_shift, cancel_ring); SAM/Augment.lean (augment, for step 1).

*Status:* T1.

**Checks.**
- *The untwisted case.* Take the zero pairs, k = η = 0 and F = 1_U with U u-stable, an oak as u(a)(U) ≤ U. Every family sees (0, 0, 0, 0): f_i(0_t) is f_i(⊤) ≤ ⊤ for t ≤ 0 and f_i(⊥) = ⊥ for t > 0. The return is the identity and the theorem reads dim (Σ_i f_i)(U) ≤ₐ_d avg_z dim tuned(z)(U) (1.3(a)). For one tap f at delay 0, tuned(z) = f for every z and both sides equal dim f(U).

Comparison: step 1 for linear maps of vector spaces is the bound for consecutive times, clause (i) at λ = 1 of the section on convolutions with operator coefficients that SamplingFromExpandingNets places at the end of SamplingAndDiscreteFourierAnalysis Layer 2, proved there through powers of s − 1; the proof above is the collection's (SAM/Augment.lean), for objects of C and a hyperfinite number T of input times. M2's convolution with consecutive shifts (OAI26TSF, Definition 11.12, p. 301) is its counterpart.

### Examples

The screen of two labels on a plane with three lines: painted indicators, the opposite pair (1_u, shift(1_v, −1)), the return ret(1_w) = 1_v with energy 2 and width 1, and a positive toll. The fills of a rank-one map of a plane on the indicators of its kernel and of another line. The untwisted case of the twist inequality.

### Dependencies

1.1 uses SamplingFromExpandingNets 1.3; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartII 4.13; HyperfiniteLengthCategoriesPartIII 3.9; HyperfiniteLengthCategoriesPartIV 1.1; HyperfiniteLengthCategoriesPartIV 1.2; HyperfiniteLengthCategoriesPartIV 1.3; HyperfiniteLengthCategoriesPartIV 1.4; HyperfiniteLengthCategoriesPartIV 2.5; HyperfiniteLengthCategoriesPartIV 2.6; HyperfiniteLengthCategoriesPartIV 3.10; HyperfiniteLengthCategoriesPartIV 3.11. 1.2 uses 1.1 with HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartIV 1.4; HyperfiniteLengthCategoriesPartIV 3.9; HyperfiniteLengthCategoriesPartIV 3.10; HyperfiniteLengthCategoriesPartIV 3.11; HyperfiniteLengthCategoriesPartVI 2.5; HyperfiniteLengthCategoriesPartVI 2.6; HyperfiniteLengthCategoriesPartVI 3.10; HyperfiniteLengthCategoriesPartVI 4.13. 1.3 uses HyperfiniteLengthCategoriesPartIII 3.12; HyperfiniteLengthCategoriesPartIV 1.3; HyperfiniteLengthCategoriesPartIV 2.6; HyperfiniteLengthCategoriesPartIV 2.7; HyperfiniteLengthCategoriesPartIV 3.10; HyperfiniteLengthCategoriesPartVI 2.6; HyperfiniteLengthCategoriesPartVI 3.10; HyperfiniteLengthCategoriesPartVI 4.13. 1.4 uses 1.1–1.3 with HyperfiniteLengthCategories 4.10; HyperfiniteLengthCategoriesPartII 2.7; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartII 4.13; HyperfiniteLengthCategoriesPartIV 3.10. 1.5 uses 1.2 and 1.3 with SamplingFromExpandingNets 1.1; SamplingFromExpandingNets 1.3; SamplingFromExpandingNets 4.19; SamplingFromExpandingNets 4.20; HyperfiniteLengthCategoriesPartII 4.13; HyperfiniteLengthCategoriesPartIII 3.12; HyperfiniteLengthCategoriesPartIII 4.15; HyperfiniteLengthCategoriesPartIII 4.16; HyperfiniteLengthCategoriesPartIII 4.17; HyperfiniteLengthCategoriesPartIV 2.7; HyperfiniteLengthCategoriesPartIV 3.11; HyperfiniteLengthCategoriesPartVI 4.11.

## Layer 2: The one-row theorem

A ray reads a meter on the momenta of the input labels; the flags it paints form an opposite pair, whose return spins a flag (2.6). The first payout bounds the mean fill deficit of the bare maps by the work of the seed rays (2.7). Merging rays with random coefficients makes the fee of each child negligible after the merged return (2.8), and twisting plays by the phases of a ray pays for the return in fill (2.9). Gates that keep a walk vertex make gossip runs whose scores can be read at one vertex (2.10), and the transfer theorem trades the work of a family of rays for a factor of decay (2.11). Iterating from the first payout gives a level with negligible cost and the one-row theorem (2.12).

### 2.6 Rays, poses, rooms and seed rays

A *page* is an internal map I →ᵢ ℝˢ, a *meter* an internal map from pages to ℕˢ, and a *ray* w = (w₁, w₂) a pair of meters. A page x *fits* P if |x_i| ≤ P for all i.

(a) Pose(c, P, B, w) holds if, for all pages x, y, z fitting P: w₁(x) ≤ B·M, w₂(x) ≤ B·M, and |w₁(x) − (w₂(z) + w₂(y))| ≤ B whenever |x_i − (z_i + y_i)| ≤ unit for all i. Room(c, B) holds if 1 ≤ B ≼_S 1. Then B is G-moderate, and n ≤ B·M forces n ≤ M² for n ∈ ℕˢ.

(b) For a screen of A on X and an internal x : A →ᵢ ℕˢ, warm(x) and cold(x) are the ink flags of min(x, M²) (bound M²) with units unit and −unit. They form an opposite pair; under Room(c, B) and x ≤ B·M they are painted by unit·x and −unit·x, and warm(x) has box B.

(c) For a rig r from X to Z (SamplingFromExpandingNets §1.4) and a ray w: read_w(a) = w₁(x_a) for input labels a; warm_w and cold_w are the flags of (b) for read_w on the input screen σ_x; and spin_w(F), fee_w(F) and work_w(F) are the return, the width and the energy of (warm_w, cold_w) at F. Then tr spin_w F = tr F and fee_w ≥ 0. For a laser (P, p, h) with Room(c, B) and Pose(c, P, B, w): warm_w and cold_w are painted by unit·read_w and −unit·read_w, and ‖warm_w‖² ≤ res(B)²·res(P).

(d) OK(c, P) holds if 2 ≤ P ≼_q 1; then 2 ≤ res P ≼_d 1 and Room(c, 10P²). The *seed ray* of i ∈ I is w₁(x) = ⌊2PM(x_i + 2P)⌋, w₂(x) = ⌊2PM(x_i + P)⌋ (floors in ℕˢ, 0 at negative arguments). It has Pose(c, P, 10P²), and for pages x, y fitting P, w₁(x) ≤ w₁(y) + M gives x_i − y_i ≤ 1/P.

Route (T1).
- (a) B ≤ S^j for a standard j, and S^j ≤ M (SamplingFromExpandingNets §1.1(a)), so n ≤ B·M ≤ M².
- (b) 1.1(b)–(c) with min(x, M²) = x.
- (c) 1.2(b); ‖warm‖² ≤ res(B)²·dim X (HyperfiniteLengthCategoriesPartIV §3.11(c)) and dim X ≤ res P (the laser).
- (d) 1 ≤ 10P² ≼_q 1. For the offsets off ∈ {P, 2P}, x_i + off ∈ [0, 3P]: the floor loses less than 1 and the reading is at most 6P²M ≤ 10P²M. |2PM(x_i − z_i − y_i)| ≤ 2P, the floors add at most 2, and 2P + 2 ≤ 10P² for P ≥ 2. Resolution: 2PM(x_i + 2P) − 1 ≤ w₁(x) ≤ w₁(y) + M ≤ 2PM(y_i + 2P) + M, so 2PM(x_i − y_i) ≤ M + 1 ≤ 2M.

*Needs:* §§1.1 and 1.2; SamplingFromExpandingNets 1.1; SamplingFromExpandingNets 1.3; SamplingFromExpandingNets 1.4; HyperfiniteLengthCategoriesPartII 1.1; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartIV 3.11.

Locators: OAI26lib SAM/Ray.lean (Page, Meter, Ray, unit, fits, Pose, Room, Room.modG, Room.cap, Screen.capRay, Screen.warm, Screen.cold, Screen.axis_heat, Screen.warm_paint, Screen.cold_paint, Screen.warm_box, Rig.read, Rig.warm, Rig.cold, Rig.spin, Rig.fee, Rig.work, Rig.axis, Rig.spin_tr, Rig.fee_nonneg, Rig.Laser.safe, Rig.Laser.warm, Rig.Laser.cold, Rig.Laser.warm_norm); SAM/SeedRay.lean (OK, OK.res, initial, OK.initial_room, readout, seedRay, bills, pose, resolution).

*Status:* T1.

**Checks.**
- *The offsets.* The first meter of a seed ray reads at offset 2P because the law compares it with a sum of two second meters, each at offset P: w₂(z) + w₂(y) is about 2PM(z_i + y_i + 2P). With offset P in both meters the difference w₁(x) − (w₂(z) + w₂(y)) would be about −2P²M, far above the bound 10P² (already for P = 2: about 8M against 40).
- *Numbers at P = 2.* The readings are at most 6P²M = 24M ≤ 40M = 10P²·M, and the error of the law is at most 2P + 2 = 6 ≤ 40.

### 2.7 The first payout

Let OK(c, P), let r be a rig with a laser (P, p, h), F a flag on X within [0, 1], and I and D G-small, hyperfinite and nonempty; fee_i and work_i are those of the seed ray of i ∈ I, and mass is mass through the input screen σ_x.

(a) If ν is a mask on the input labels A and an internal y : A →ᵢ A′ (A′ G-small) has y(a) = y(b) for all a, b ∈ ν with |x_(a,i) − x_(b,i)| ≤ 1/P, then toll_y(ν) ≤ fee_i(F).

(b) For every design e and every Q ≥ 0 in R_G with fee_i(F) ≤ Q for all i: mass(good) ≤ mass(good ∩ θ_e) + mass(good ∩ ¬θ_e) + res(P)²·Q; in particular for Q = Σ_i fee_i(F).

(c) res(p)·tr F − avg_e fill_(bare e)(F) ≤ h + res(P)²·res(|I|ₕ)·avg_i fee_i(F).

(d) For ε > 0 in R_G and K₀ = (res(P)²·res(|I|ₕ)·(res(10P²)²·res(P) + res(P) + 2))²/ε:

    res(p)·tr F − avg_e fill_(bare e)(F) ≤ (h + ε) + K₀·avg_i work_i(F);

K₀ ≥ 0, and K₀ ≼_d 1 if |I|ₕ ≼_q 1 and 1 ≼_d ε.

Here good, θ_e, the coverage fraction p, the reader and the loss h are those of the laser, and bare e is the bare map of the rig at e (SamplingFromExpandingNets §1.4).

Route (T1).
- (a) 1.4(d) with x the readings of the seed ray (at most M²), n = M², k = M and u = unit: readings within M of each other give |x_(a,i) − x_(b,i)| ≤ 1/P (2.6(d)), and res(unit)·res(M) = 1.
- (b) The automaton of the reader (SamplingFromExpandingNets §1.3(c)): states s_t for t ≤ n ≤ P, at most P values, one start state on good, the last deciding θ_e on good. 1.4(c) gives mass(good) ≤ … + toll_(s_n)(good), toll_(s_0)(good) = 0 and toll_(s_(t+1)) ≤ toll_(s_t) + Σ_j toll_(s_(t+1))(good ∩ {s_t = j}); each term is at most Q by (a), and there are at most P steps of at most P terms.
- (c) Per e: mass(good ∩ θ_e) ≤ mass(θ_e) ≤ fill + dim(σ_x(θ_e) ⊓ ker bare e) ≤ fill + h − κ with κ = dim X − dim σ_x(good) (1.3(c) and the loss). Averaging, z ≤ avg fill + h − κ + avg_e mass(good ∩ ¬θ_e) + res(P)²·Σ_i fee_i with z = mass(good); by blackouts (1.4(b)) and the coverage the third term is at most (1 − res p)·z; and res(p)·(tr F − z) ≤ κ, as 0 ≤ tr F − z ≤ dim X − dim σ_x(good) (1.3(c)) and res p ≤ 1. Combine; Σ_i = res(|I|ₕ)·avg_i.
- (d) fee_i ≤ ρ_i·(‖warm_i‖ + ‖F‖) (1.2(d)) with ρ_i = d(F, spin_i F); ‖warm_i‖ ≤ ‖warm_i‖² + 1/4 ≤ res(10P²)²·res(P) + 1/4 and ‖F‖ ≤ ‖F‖² + 1/4 ≤ res(P) + 1/4, so fee_i ≤ Λ·ρ_i with Λ the bracket of K₀. With y = res(P)²·res(|I|ₕ) ≥ 0, yΛρ_i ≤ ε + (yΛ)²ρ_i²/ε (the difference is (yΛρ_i − ε/2)²/ε + 3ε/4 ≥ 0), and ρ_i² = work_i. For K₀: res P and res |I|ₕ are ≼_d 1, and so is 1/ε.

*Needs:* §§1.2–1.4 and 2.6; SamplingFromExpandingNets 1.1; SamplingFromExpandingNets 1.3; SamplingFromExpandingNets 1.4; HyperfiniteLengthCategoriesPartII 1.1; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartIV 3.10.

Locators: OAI26lib SAM/Dawn.lean (Rig.laser_fee, headFactor, headFactor_props, Rig.dawn).

*Status:* T1.

**Checks.**
- *The zero flag.* For F = 0, tr 0 = 0, every fill vanishes and every work vanishes, so (c) and (d) read 0 ≤ h and 0 ≤ h + ε, which hold as h ≥ 0 for nonempty D: the loss of a laser is a sum of two dimensions (SamplingFromExpandingNets §1.4(b) and its Checks).
- *The constant flag.* For F = const_1: tr F = dim X and fill_(bare e)(const_1) = dim X − dim ker(bare e), the rank of bare e (as in the Checks of 1.3). Every fee vanishes, since pairing with const_1 is the trace and the trace is additive (HyperfiniteLengthCategoriesPartIV §3.10(a) and (c)), so fee_i(const_1) = −tr(warm_i + cold_i) = −tr 0 = 0; every work vanishes, as ret const_1 = const_1 (1.2(b)). So (c) reads res(p)·dim X − avg_e rank(bare e) ≤ h, and (d) the same with h + ε: the loss of the laser bounds the mean rank deficit of the bare maps. This follows from the laser directly: with κ = dim X − dim σ_x(good) and W_e = σ_x(θ_e), modularity of dim gives dim ker(bare e) ≤ dim(W_e ⊓ ker bare e) + dim X − dim W_e ≤ h − κ + dim X − dim W_e, and, at const_1, where mass(ν) = dim σ_x(ν), the inequality mass(good) ≤ mass(good ∩ θ_e) + mass(good ∩ ¬θ_e) (σ_x sends joins to joins) with blackouts (1.4(b)) and the coverage gives avg_e dim W_e ≥ res(p)·(dim X − κ); together the left side of (c) is at most h − (1 − res p)·κ ≤ h. When good and every θ_e are the full mask, p = 1 is allowed and the loss clause itself reads dim ker(bare e) ≤ h for every e.

### 2.8 Merged rays and tempering

(a) For rays W_j (j < q) and naturals b_j, the *overlay* has the meters x ↦ Σ_j S·b_j·W_(j,1)(x) and x ↦ Σ_j S·b_j·W_(j,2)(x). If every W_j has Pose(c, P, B) and b_j ≤ n + 1, the overlay has Pose(c, P, big) with big = q·S·(n + 1)·B, and Room(c, B) with n ≼_S 1 gives Room(c, big). For a deck b of length q over [n] (SamplingFromExpandingNets §1.2(b)), merge(W, b) is the overlay with coefficients b_j + 1, and the *test ray* test(W, b, j, t) is the overlay with coefficients b_i + 1 for i ≠ j and t at j. Then merge(W, b with b_j := t) = test(W, b, j, t + 1), and the first meter of test(W, b, j, t + 1) is that of test(W, b, j, t) plus S·W_(j,1).

(b) Enough(c, B, n) holds if n ≼_S 1, B ≺_q n and [n] is tiny (SamplingFromExpandingNets §1.2(c): |[n]|ₕ = 2^e with e ≼ q). Room(c, B) gives such an n; then [n] is G-small and the decks of length q over [n] are slim.

(c) For a laser (P, p, h), Room(c, B), Pose(c, P, B, w) and F within [0, 1]: fee_w(F) ≤ 2·res(B)·res(P).

(d) *Temper.* Let OK(c, P), a laser (P, p, h), Room(c, B) and Enough(c, B, n) hold, let the decks of length q over [n] be testable and nonempty, and let rays W_j (j < q) have Pose(c, P, B). Then for every F within [0, 1] and every j < q, avg_b fee_(W_j)(spin_(merge(W, b)) F) ≤ₐ_d 0.

Route (T1).
- (a) Sums of q terms, each at most S(n + 1)B·M, respectively S(n + 1)B; 1 ≤ q, S ≤ big, and q, S, n + 1 and B are ≼_S 1.
- (b) B ≤ S^j for a standard j; n = S^(j+1) = 2^(t(j+1)) has n ≼_S 1, n/B ≥ S exceeds every power of q (SamplingFromExpandingNets §1.1(a)), and t(j + 1) ≤ (j + 1)·L² ≼ q.
- (c) |pair(F, warm)| ≤ ‖F‖·‖warm‖ and ‖cold‖ = ‖warm‖ (1.2(b)), with ‖F‖²·‖warm‖² ≤ res(P)·res(B)²·res(P).
- (d) Refresh at the slot j (SamplingFromExpandingNets §1.2(b)): avg_b φ(b) = avg_b avg_(t<n) φ(b with b_j := t). The bend (1.2(g)) with P_t, M_t the warm and cold flags of test(W, b, j, t) (Pose and Room for big) and U, D = scale(warm_(W_j), S), scale(cold_(W_j), S) (painted by ±S·unit·read), with 1.2(h): res(S)·avg_t fee_(W_j)(spin_(test(t+1)) F) ≤ ‖F‖² + res(S)·fee_(W_j)(F)/res(n). So the average is at most res(P)/res(S) + 2·res(B)·res(P)/res(n), and both terms are negligible, as res P ≼_d 1, 1 ≺_q S and B ≺_q n; and fee ≥ 0.

*Needs:* §§1.2 and 2.6; SamplingFromExpandingNets 1.1; SamplingFromExpandingNets 1.2; SamplingFromExpandingNets 1.4; HyperfiniteLengthCategoriesPartII 1.1; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartVI 2.6.

Locators: OAI26lib SAM/Merge.lean (Rays, Coeff, overlay, bigger, Room.bigger, charge, merge, testRay, merge_pose, test_pose, merge_write, test_succ); SAM/Temper.lean (Enough, Room.enough, Enough.small, Enough.slim, Rig.fee_cap, Rig.temper).

*Status:* T1.

**Checks.**
- *Writing a slot.* For q = 2 and b = (b_0, b_1), merge(W, (b_0, t)) has coefficients (b_0 + 1, t + 1), which are those of test(W, b, 1, t + 1); the first meter of test(W, b, 1, t + 1) exceeds that of test(W, b, 1, t) by S·W_(1,1).

### 2.9 Twisted plays, marks and the push

(a) For a play a = (e, φ) (SamplingFromExpandingNets §1.5), a ray w and z ∈ Time, reverb(a, w, z) = (e, y ↦ φ(y) + z·w₂(y)).

(b) For a laser (P, p, h), Pose(c, P, B, w), Room(c, B), dim X ≼_d 1, an oak F of the input beat u and a play a:

    fill_(eval a)(spin_w F) ≤ₐ_d avg_z fill_(eval reverb(a, w, z))(F),

and spin_w F is an oak of u.

(c) A *draw* of an internal type J is a slim internal type U (SamplingFromExpandingNets §1.2(c)) with an internal map U →ᵢ J, written i ↦ T_i. For draws T of plays and R of rays: mark_(T,p)(F) = res(p)·tr F − avg_z fill_(eval T_z)(F) and effort_R(F) = avg_i work_(R_i)(F), with effort_R(F) ≤ dim X for F within [0, 1]. A map ψ from the flags of X to R_G is *elastic* if (ψX + ψY)/2 ≤ ψ(mid(X, Y)) for all X, Y, and d(X, Y)² ≺_(res S) 1 gives ψX =ₐ_d ψY. For a laser (P, p, h) with P ≼_q 1: dim X ≼_d 1, mark_(T,p) is elastic, and so is −fee_w under Pose(c, P, B, w) and Room(c, B).

(d) *Push.* For draws T of plays and R of rays with P ≼_q 1, Room(c, B) and Pose(c, P, B, R_i) for all i, there is a draw W of plays such that every rig with a laser (P, p, h) and every oak F of its input beat have mark_(W,p)(F) ≤ₐ_d avg_i mark_(T,p)(spin_(R_i) F).

Route (T1).
- (b) Group the control labels by w₂(y_b) ∈ {0, …, M²} (Room): voice_i = shift(e, φ∘y, {w₂∘y = i}). Then eval(a) = Σ_i voice_i (additivity of the shift on disjoint control sets, telescoped, HyperfiniteLengthCategoriesPartIII §5.18(c)) and eval(reverb(a, w, z)) = tuned(z) with delays δ_i = i (the phase law of the rig). The voices form a good datum (they lock u to v). With warm′, cold′ the flags of w₂∘z on the output screen (an opposite pair), the momentum law and the pose law give: if unit·w₁(x_a) ≥ t, b is in voice i and |x_a − (z_(c′) + y_b)| ≤ unit, then unit·w₂(z_(c′)) ≥ t − unit·i − unit·B (and the same with −unit for cold). So the voices see (warm_w, warm′, unit, unit·B) and (cold_w, cold′, −unit, unit·B), and unit·B ≺_q 1 (B ≼_S 1 and 1 ≺_S M). 1.5 applies. Oak: the cuts of warm_w and cold_w are screen images of masks, u-stable by the rig, and passing is kept by + (HyperfiniteLengthCategoriesPartIV §3.11(d)).
- (c) d(X, Y)² ≤ dim X for X, Y within [0, 1] (SamplingFromExpandingNets §2.8(d)); dim X ≤ res P ≼_d 1. mark: tr is affine at midpoints and fill is midpoint convex (1.3(b)); |mark X − mark Y| ≤ (2 + 2dim X + res p·(1 + dim X))·d(X, Y), negligible as d(X, Y)² ≺_(res S) 1 forces d(X, Y) ≺_d 1. −fee = pair(·, warm) + pair(·, cold): the midpoint pairing (HyperfiniteLengthCategoriesPartVI §4.13(b)), and |Δ| ≤ 2‖warm‖·d with ‖warm‖ ≼_(res S) 1 (2.6(c)).
- (d) W on R.U × T.U × Time (slim, SamplingFromExpandingNets §1.2(c)), (i, j, z) ↦ reverb(T_j, R_i, z); tr spin = tr; (b) for each (i, j); averages and residue expectations keep ≤ₐ_d between legal families (Conventions; HyperfiniteLengthCategoriesPartII §§3.8(e), 4.11(e) and 4.12(d)).

*Needs:* §§1.2, 1.3, 1.5 and 2.6; SamplingFromExpandingNets 1.1; SamplingFromExpandingNets 1.2; SamplingFromExpandingNets 1.3; SamplingFromExpandingNets 1.4; SamplingFromExpandingNets 1.5; SamplingFromExpandingNets 2.8; SamplingFromExpandingNets 4.19; SamplingFromExpandingNets 4.20; HyperfiniteLengthCategoriesPartII 3.8; HyperfiniteLengthCategoriesPartII 4.11; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartIII 5.18; HyperfiniteLengthCategoriesPartIV 3.11; HyperfiniteLengthCategoriesPartVI 4.13.

Locators: OAI26lib SAM/Reverb.lean (reverb, Rig.block, Rig.block_add, Rig.voice, Rig.sum_voice, Rig.reverb_eval, Height, Rig.Laser.pay, Rig.Laser.spin_oak); SAM/Score.lean (Draw, Rig.mark, Rig.effort, Rig.effort_le, Rig.Laser.vol, Rig.Laser.mark_elastic, Rig.Laser.fee_elastic, push); SAM/Transfer.lean (Elastic).

*Status:* T1.

**Checks.**
- *The zero ray, a degenerate case.* For the ray with both meters 0 (Pose(c, P, 1) and Room(c, 1) hold), warm and cold are 0, spin is the identity, and reverb(a, w, z) = a: (b) reads fill_(eval a)(F) ≤ₐ_d fill_(eval a)(F). Every candidate definition of reverb passes this case.
- *A ray with constant meters.* For n ∈ ℕˢ with 2n ≤ M² and 2n ≤ B·M, the ray with w₁ = 2n and w₂ = n has Pose(c, P, B), the law holding with difference 0. Its warm and cold flags are const_(2n·unit) and const_(−2n·unit) (1.1(b)), so spin_w F = shift(shift(F, 2n·unit), −2n·unit) = F (HyperfiniteLengthCategoriesPartIV §3.11(a)); and the phase law of the rig (SamplingFromExpandingNets §1.4(a)) gives eval(reverb(a, w, z)) = v(z·n)∘eval(a). As v(z·n) is invertible, the kernel, and with it the fill, does not change, and (b) holds with equality. The identity pins the second meter in the definition of reverb: with w₁ in its place the added phase would be z·2n, and for n = 1 and z = N/4 the two beat values differ, since v(N/4) = v(N/2) = −id would give v(N/2) = v(N/4)² = id, impossible on Z ≠ 0 as ker(id + id) = ⊥ (SamplingFromExpandingNets §1.3(a)).

Comparison: M2's score of a pad (OAI26TSF, Definition 11.13, p. 302) is the counterpart of the mark.

### 2.10 Gates that keep a walk vertex

(a) *Hinge moves.* Let I and W be testable and nonempty, α and γ nets on W with seeds W (SamplingFromExpandingNets §1.6(a)), and e an internal permutation of I × W. The *move net* on I × W has the seeds (β₁, β₂, w) ∈ Bit × Bit × W, acting by id × α_w if β₁ = 0, by id × γ_w if β₁ = 1 and β₂ = 0, and by e if β₁ = β₂ = 1. For a legal F on I × W:

    4·edge(move, F) = 2·avg_i edge(α, F(i, ·)) + avg_i edge(γ, F(i, ·)) + gap(F, F∘e).

If w′ ↦ α_(w′)(γ_(w′)(w)) is bijective for every w, then variance(A) ≤ 2·edge(γ, A) + 2·edge(α, A) for legal A on W. The permutation e *projects* a net p on I if edge(p, A) = gap(A∘pr₁, A∘pr₁∘e) for every legal A on I; then avg_w edge(p, F(·, w)) ≤ 6·avg_i variance(F(i, ·)) + 4·gap(F, F∘e). If moreover p expands on V at d and the bijectivity holds, the move net is mild (SamplingFromExpandingNets §2.15(b): variance ≤ₐ_d 1,000,000·edge on legal families within [0, 1]). Mildness is carried along a bijection of the vertex sets that intertwines two nets.

(b) *Walk seeds.* For a net p on I with seeds J, n ∈ ℕˢ and testable nonempty A, let Seed = I × (Trail(n, J) × A) (trails as in SamplingFromExpandingNets §2.9), vertex_s(i, y, ω) = walk(p, y, s)(i), which is balanced in (i, y, ω), and frame_s(i, y, ω) = (vertex_s(i, y, ω), y, ω). For k < n: fix on each finite nonempty set B a regular family rot of permutations of B, indexed by B, with u ↦ rot_u(b) bijective for every b (translations of ℤ/|B| through a bijection with it give one); for u = ((u_r), u_A) ∈ Trail(n, J) × A, left_k(u) applies rot_(u_r) to the step y_r at every position r ≥ k and rot_(u_A) to the extra coordinate, and right_k(u) applies rot_(u_r) to y_r at every r < k; swap_k sends (v, y, ω), where the step k of y is (j, bit), to (p_j(v), y′, ω) if the bit is 1 and to (p_j⁻¹(v), y′, ω) if it is 0, y′ being y with that bit flipped (in the frame at k it flips the laziness of step k and keeps the vertex after it); and gate_k = frame_k⁻¹ ∘ move(left_k, right_k, swap_k) ∘ frame_k. Then vertex_s(gate_k(τ)(z)) = vertex_s(z) for a ticket τ = (β₁, β₂, w) whenever s ≤ n and (β₁ = 1 iff k < s). If I and J are testable and nonempty and Trail(n, J) is testable, swap_k projects p; and if p expands on V at d, every gate_k is mild.

(c) *Bisection.* For bits b_0, …, b_(L−1) put start(t) = Σ_(r<t) b_r·2^(L−r−1), target = start(L) < 2^L and pivot(t) = start(t) + 2^(L−t−1) − 1. If b′ agrees with b before t < L, then b_t = 1 iff pivot_(b′)(t) < target_b. The *bisection driver* of length L on Seed with n = 2^L applies at step t, after the tickets x_0, …, x_(t−1), the gate at pivot(t) of the bits b_r = (x_r)₁; each step keeps the vertex at target(x).

Route (T1).
- (a) Cost: expand the average over the ticket bits (weights 1/2, 1/4 and 1/4). Residual: variance(A) = avg_(w′) avg_w d(A_w, A_(α_(w′) γ_(w′) w))² by the bijectivity, then d(X, Z)² ≤ 2d(X, Y)² + 2d(Y, Z)² (SamplingFromExpandingNets §2.8) and reindexing by γ_(w′). Projection bound: for each w, edge(p, F(·, w)) = gap(A_w, A_w∘e) with A_w = F(·, w)∘pr₁, and gap(A, A∘e) ≤ 6gap(A, F) + 4gap(F, F∘e) (SamplingFromExpandingNets §2.8(a)); avg_w gap(A_w, F) = avg_i variance(F(i, ·)). Mild: with V₁ = avg_i variance(F(i, ·)), a and b the averages of the edges of α and γ in the cost identity, and D = gap(F, F∘e) ≥ 0: variance F ≤ 2avg_w variance(F(·, w)) + 2V₁ (SamplingFromExpandingNets §2.8(b)) ≤ₐ 200(6V₁ + 4D) + 2V₁ (expansion of p on the slices) ≤ 1202(2a + 2b) + 800D ≤ 2404(2a + b + D) = 9616·edge(move, F) ≤ 1,000,000·edge(move, F). Carrying: reindex both averages (SamplingFromExpandingNets §1.2(a)).
- (b) Finite statements, by transfer (HyperfiniteLengthCategories §2.5): translations of ℤ/|B| give regular rotation families (Mathlib `Equiv.addLeft`, `Equiv.addRight`, `Fintype.equivFin`); u ↦ left_k(u)(right_k(u)(w)) is coordinatewise regular, hence bijective; vertex_(s+1) = step_s(vertex_s). β₁ = 0 changes only steps ≥ k with the vertex at k fixed, so vertices at s ≤ k are kept; β₁ = 1, β₂ = 0 changes only steps < k, keeping the vertices at s ≥ k; the flip changes the vertex at k and keeps that at k + 1, keeping s ≥ k + 1. Projection: averaging the flipped bit gives p_j or p_j⁻¹ at the vertex k; reindexing by p_j and symmetry of d give edge(p, A). Mild: (a) with α = left_k, γ = right_k and e = swap_k, carried by frame_k.
- (c) For t ≤ t′ ≤ L: start(t) ≤ start(t′) and start(t′) + 2^(L−t′) ≤ start(t) + 2^(L−t) (induction); so, at (t + 1, L), target ∈ [start(t + 1), start(t + 1) + 2^(L−t−1)) with start(t + 1) = start(t) + b_t·2^(L−t−1): for b_t = 1 the lower end is pivot(t) + 1, and for b_t = 0 the upper end is pivot(t) + 1, so target ≤ pivot(t); start(t) depends only on the bits before t. Keeping: (b) with s = target and k = pivot(t).

*Needs:* SamplingFromExpandingNets 1.2; SamplingFromExpandingNets 1.6; SamplingFromExpandingNets 2.8; SamplingFromExpandingNets 2.9; SamplingFromExpandingNets 2.15; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategoriesPartII 4.12; Mathlib `Equiv.addLeft`, `Equiv.addRight`, `Fintype.equivFin`.

Locators: OAI26lib SAM/Hinge.lean (Std.move, Ticket, side, move, cost, residual, Projects, hinge, mild, Mix.Mild.equiv); SAM/BarrierStd.lean (Regular, rot, regular, left, right, both, flip, swap, swap_vertex, frame, gate, vertex, vertex_step, along, fixed); SAM/Barrier.lean (W, Seed, Ticket, vertex, vertex_walk, frame, balanced, left, right, swap, gate, fixed_vertex, swap_projects, mild); SAM/Pivot.lean (start, bounds, causal, target, pivot, hit, SplitDeck, drive, drive_eq, keep).

*Status:* T1.

**Checks.**
- *The ticket weights.* The seeds with β₁ = 0 have weight 1/2, those with β₁ = 1, β₂ = 0 and those with β₁ = β₂ = 1 have weight 1/4 each; multiplying by 4 gives the coefficients 2, 1 and 1 of the cost identity.
- *The constant.* 96·100 + 16 = 9,616 = 4·2404, and 9,616 ≤ 1,000,000.
- *Bisection with two bits.* For L = 2 and b = (1, 0): target = 2; pivot(0) = 0 + 2 − 1 = 1 < 2, matching b_0 = 1; pivot(1) = 2 + 1 − 1 = 2, not < 2, matching b_1 = 0. For L = 1, pivot(0) = 0 and target = b_0, so b_0 = 1 iff 0 < b_0.

Comparison: (a) is the argument of MetricPoincareInequalities §3.8(d) step by step: the residual bound is that of MetricPoincareInequalities §3.8(b) for the pairs (α_(w′), γ_(w′)) with w′ uniform, the product inequality that of MetricPoincareInequalities §3.8(c), the cost identity and the projection bound those of the route of MetricPoincareInequalities §3.8(d), and its constant 96K + 16 at K = 100 is 9,616 (the Lean states 1,000,000). It is not an instance of MetricPoincareInequalities §3.8(d): the averages here are residue averages over hyperfinite types where that section has finite sums, and the Poincaré hypothesis and the conclusion hold up to ≤ₐ_d and for legal families within [0, 1] only; the error enters once, where expansion is applied to the slices F(·, w) and averaged. (b) and the driver of (c) are the collection's own; the digit rule of (c) is bisection.

### 2.11 The transfer theorem

Put factor(c) = 32·res(ρ^L), with ρ = 1 − 1/2,000,000 the rate of SamplingFromExpandingNets §2.15(b). Then 0 < factor(c) ≺ 1, 1 ≼_d factor(c) and d ≼_(1/factor(c)) 1.

(a) *Free scores.* Let Y be a gossip run of length n = L from F of a driver (SamplingFromExpandingNets §2.15(a)), f_i (one for each vertex i) legal and elastic, and x a history (a deck) such that every permutation used along x maps each vertex i to one with the same f_i. Then avg_i f_i(F_i) ≤ₐ_d avg_i f_i(Y_L(x)_i).

(b) **Theorem (transfer).** Let c be fast; p a net on I with seeds J expanding on V at d, with dim V ≼_d 1; Q = 2^L = q; I, J and A testable and nonempty, Trail(Q, J) and the decks of length L of tickets testable; F a legal family of flags within [0, 1] on Seed(Q, I, J, A); f legal and elastic; Φ_i and Ψ_i legal with −Ψ_i elastic; for every s < Q, avg_z Ψ_(vertex_s z)(F_z) ≤ₐ_d 0; Φ_i(X) ≤ 8d(X, Y)² + 8Ψ_i(Y) for all i, X and Y; b, K ∈ R_G with 0 ≤ K ≼_d 1; and every flag X within [0, 1] held for the family F (SamplingFromExpandingNets §2.14) satisfies f(X) ≤ₐ_d b + K·avg_i Φ_i(X). Then for every flag o:

    avg_z f(F_z) ≤ₐ_d b + factor(c)·K·avg_z d(o, F_z)².

Route (T1).
- factor: the decay bounds of SamplingFromExpandingNets §2.10(b) for the standard ρ ∈ (0, 1).
- (a) Monotone costs along a run (SamplingFromExpandingNets §2.15(c)) for the midpoint convex −f_i; the run starts S-negligibly close to F (its length is L, SamplingFromExpandingNets §2.14(a)), and the f_i are elastic.
- (b) Run Y of length L from F under the bisection driver (2.10(c)); the gates are mild (2.10(b)), so avg_x variance(Y_L x) ≤ₐ res(ρ^L)·variance F (SamplingFromExpandingNets §2.15(b)). Fix x, and let ν be the vertex at target(x) (balanced). (a) for f: avg f(F) ≤ₐ avg f(Y_L x). (a) for −Ψ_ν (the index is kept, 2.10(c)) and the diagonal hypothesis at s = target: avg_z Ψ_(ν z)(Y_L x_z) ≤ₐ 0. For each z, X = Y_L x_z is within [0, 1] and held for F (runs are held, SamplingFromExpandingNets §2.14(b)): f(X) ≤ₐ b + K·avg_τ Φ_(ν τ)(X) (balanced reindexing) ≤ b + K·(8avg_τ d(X, Y_L x_τ)² + 8avg_τ Ψ_(ν τ)(Y_L x_τ)); averaging over z, avg f(F) ≤ₐ b + 8K·variance(Y_L x), as K ≼_d 1 keeps negligible terms negligible. variance F ≤ 4avg_z d(o, F_z)² (triangle through o). Average over x: ≤ₐ b + 8K·res(ρ^L)·4avg_z d(o, F_z)².

*Needs:* §§2.9 and 2.10; SamplingFromExpandingNets 1.2; SamplingFromExpandingNets 1.6; SamplingFromExpandingNets 2.8; SamplingFromExpandingNets 2.10; SamplingFromExpandingNets 2.14; SamplingFromExpandingNets 2.15; HyperfiniteLengthCategoriesPartII 1.1; HyperfiniteLengthCategoriesPartII 4.12.

Locators: OAI26lib SAM/Transfer.lean (Elastic, factor, factor_props, Mix.free, transfer).

*Status:* T1.

**Checks.**
- *The two growth bounds of factor.* ρ ≥ 1/2, so ρ^L ≥ 2^(−L) and factor(c) ≥ 32/d: this gives 1 ≼_d factor(c). And ρ^(2,000,000) ≤ e^(−1) < 1/2, so ρ^L ≤ 2^(−r) with r = ⌊L/2,000,000⌋, whence q < 2^(2,000,000·(r+1)) ≤ (2/ρ^L)^(2,000,000) and d ≤ (64/factor(c))^(2,000,000) ≤ (1/factor(c))^(4,000,000), as 64 ≤ 1/factor(c): this gives d ≼_(1/factor(c)) 1 with a standard exponent.

Comparison: (a) is the monotonicity of costs along a run (the argument of MetricPoincareInequalities §2.5(c), round by round), followed by the elastic comparison of the start of the run with F; the contraction used in (b) is that of the argument of MetricPoincareInequalities §2.6(b) in the form of MetricPoincareInequalities §2.6(f), with K = 1,000,000. Neither is an instance of that roadmap: the averages are residue averages over hyperfinite types, and mildness holds up to ≤ₐ_d only.

### 2.12 Levels and the one-row theorem

A *level* (c, V, I, D, P, ε, K) consists of K ∈ R_G with 0 ≤ K ≼_d 1, a draw T of plays, a draw R of rays, and B with Room(c, B) and Pose(c, P, B, R_i) for all i, such that for all objects X and Z, every rig r from X to Z with a laser (P, p, h) whose input X embeds in V (SamplingFromExpandingNets §2.11(a)), and every oak F of the input beat of r:

    mark_(T,p)(F) ≤ₐ_d (h + ε) + K·effort_R(F).

An internal type I is *short* if |I|ₕ = 2^n for some n ∈ ℕˢ and |I|ₕ ≼_q 1; a short type is slim and G-small.

(a) *First level.* OK(c, P), I and D short, ε > 0 and 1 ≼_d ε give a level with K = K₀ (2.7(d)), T the draw (D, e ↦ (e, 0)), R the draw (I, i ↦ the seed ray of i) and B = 10P².

(b) *Next level.* If c is fast, OK(c, P) and Supply(c, V) (SamplingFromExpandingNets §3.18(e)), a level with K gives one with factor(c)·K; so for every standard n there is one with factor(c)^n·K; and if ε > 0 and 1 ≼_d ε, some standard n has factor(c)^n·K·res(P) ≤ ε.

(c) **Theorem (one row).** Let c be fast, OK(c, P), I and D short, Supply(c, V), ε > 0 and 1 ≼_d ε. There is a draw T of plays such that for every rig with a laser (P, p, h) whose input X embeds in V and every u-stable U ≤ X:

    res(p)·dim U − avg_t dim eval(T_t)(U) ≤ₐ_d h + ε.

Route (T1).
- (a) eval(e, 0) = bare e; 2.7(d).
- (b) Take n with Enough (2.8(b)). Supply on the slim R.U gives a site (slim s.I, tiny s.J, a net p_s expanding on V at d) and a balanced g : s.I →ᵢ R.U. On the slim seeds Seed(q, s.I, s.J, decks) (Trail(q, s.J) is slim and the decks of L tickets are testable, SamplingFromExpandingNets §1.2(c)) let w(i, y, b) be the merge of the rays R(g(walk(p_s, y, j)(i))), j < q, with coefficients b: it has Pose for big (2.8(a)), and by 2.8(d), for every j < q and F within [0, 1], avg_z fee_(R(g(vertex_j z)))(spin_(w z) F) ≤ₐ 0. The push (2.9(d)) for R′ = (seeds, w) gives T′. The transfer (2.11(b)) with p_s, which expands on X as X embeds in V (SamplingFromExpandingNets §2.11(a)), F_z = spin_(w z) F (oaks, 2.9(b)), f = mark_(T,p), Φ_i = work_(R(g i)) and Ψ_i = fee_(R(g i)) (2.9(c)), the diagonal from tempering, the weak bound from 1.2(f), b = h + ε, the level's bound (a flag held for the F_z is an oak; balanced reindexing gives effort_R) and o = F: avg_z d(F, spin_(w z) F)² = effort_(R′)(F). Last claim: K·res(P)/ε ≼_d 1 and d ≼_(1/factor) 1.
- (c) A level for ε/2 by (a); n with factor^n·K·res(P) ≤ ε/2; (b). For U u-stable, 1_U is an oak, and mark_(T,p)(1_U) = res(p)·dim U − avg_t dim eval(T_t)(U) (1.3(a)); effort ≤ dim X ≤ res P (2.9(c)).

*Needs:* §§1.2, 1.3, 1.5 and 2.6–2.11; SamplingFromExpandingNets 1.1; SamplingFromExpandingNets 1.2; SamplingFromExpandingNets 1.4; SamplingFromExpandingNets 1.5; SamplingFromExpandingNets 2.9; SamplingFromExpandingNets 2.11; SamplingFromExpandingNets 3.18.

Locators: OAI26lib SAM/Rise.lean (Level, Site.slim_trail, Site.slim_seed, Site.test_split, Level.next); SAM/Phase.lean (Short, Short.slim, Short.small, blank, Level.first, Beat.Stable.oak, Level.iter, phase).

*Status:* T1.

**Checks.**
- *Degenerate subobjects.* For U = ⊥ the left side of (c) is 0 ≤ h + ε; for p = 0 it is −avg_t dim eval(T_t)(U) ≤ 0. For U = ⊤ and a laser with h = 0 and p = 1, (c) says that the mean rank of the drawn maps is at least dim X up to ε and a negligible error.

### Examples

The seed rays at P = 2 and their pose; a merge with two slots and its test rays; the zero ray, whose return is the identity; the hinge move with its three kinds of tickets and the constant 9,616; bisection with two bits; the first level, with the bare maps of the designs as plays and the seed rays as rays.

### Dependencies

2.6 uses 1.1 and 1.2 with SamplingFromExpandingNets 1.1; SamplingFromExpandingNets 1.3; SamplingFromExpandingNets 1.4; HyperfiniteLengthCategoriesPartII 1.1; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartIV 3.11. 2.7 uses 1.2–1.4 and 2.6 with SamplingFromExpandingNets 1.1; SamplingFromExpandingNets 1.3; SamplingFromExpandingNets 1.4; HyperfiniteLengthCategoriesPartII 1.1; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartIV 3.10. 2.8 uses 1.2 and 2.6 with SamplingFromExpandingNets 1.1; SamplingFromExpandingNets 1.2; SamplingFromExpandingNets 1.4; HyperfiniteLengthCategoriesPartII 1.1; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartVI 2.6. 2.9 uses 1.2, 1.3, 1.5 and 2.6 with SamplingFromExpandingNets 1.1; SamplingFromExpandingNets 1.2; SamplingFromExpandingNets 1.3; SamplingFromExpandingNets 1.4; SamplingFromExpandingNets 1.5; SamplingFromExpandingNets 2.8; SamplingFromExpandingNets 4.19; SamplingFromExpandingNets 4.20; HyperfiniteLengthCategoriesPartII 3.8; HyperfiniteLengthCategoriesPartII 4.11; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartIII 5.18; HyperfiniteLengthCategoriesPartIV 3.11; HyperfiniteLengthCategoriesPartVI 4.13. 2.10 uses SamplingFromExpandingNets 1.2; SamplingFromExpandingNets 1.6; SamplingFromExpandingNets 2.8; SamplingFromExpandingNets 2.9; SamplingFromExpandingNets 2.15; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategoriesPartII 4.12; and the Mathlib declarations named there. 2.11 uses 2.9 and 2.10 with SamplingFromExpandingNets 1.2; SamplingFromExpandingNets 1.6; SamplingFromExpandingNets 2.8; SamplingFromExpandingNets 2.10; SamplingFromExpandingNets 2.14; SamplingFromExpandingNets 2.15; HyperfiniteLengthCategoriesPartII 1.1; HyperfiniteLengthCategoriesPartII 4.12. 2.12 uses 1.2, 1.3, 1.5 and 2.6–2.11 with SamplingFromExpandingNets 1.1; SamplingFromExpandingNets 1.2; SamplingFromExpandingNets 1.4; SamplingFromExpandingNets 1.5; SamplingFromExpandingNets 2.9; SamplingFromExpandingNets 2.11; SamplingFromExpandingNets 3.18.

## Layer 3: Many rows

A decrement chain on the stops 0, …, k models how many columns a random interval keeps (3.13). On X^k, the board screen of the columns, the strum along the notes of the columns and the tremolo of a choir carry the twist inequality to many columns (3.14). A cue is the payout of a draw of choirs on random intervals of columns, and the heat inequality pays one block of rows through a tip (3.15). Stacking a setlist of blocks telescopes the heat inequalities into a cue (3.16), and marches along lazy walks of an expanding net produce the setlists whose cue is q times larger (3.17).

### 3.13 The decrement chain

The *stops* are 0, …, k, the internal type [k + 1]. For p ∈ ℝˢ and n ∈ ℕˢ, cool(p, n, i) is the internal law (an internal probability on the stops, HyperfiniteLengthCategoriesPartII §4.10(b)) after n steps from the stop i of the chain that moves from j to max(j − 1, 0) with probability p and stays at j with probability 1 − p, p being clipped to [0, 1]: the transfer of the finite chain.

(a) cool(p, 0, i) is the point mass at i, and for 0 ≤ p ≤ 1, cool(p, n, i) lives on {j ≤ i}. If the type of stops [k + 1] is testable, as it is when [k] is G-small, then for every legal f : [k + 1] → R_G: E_(cool(p, m+n, i)) f = E_(cool(p, m, i))[j ↦ E_(cool(p, n, j)) f], and, for 0 ≤ p ≤ 1, E_(cool(p, 1, i)) f = (1 − res p)·f(i) + res(p)·f(max(i − 1, 0)).

(b) For real 0 ≤ p ≤ 1 and the finite chain: E j² ≤ max(i − pn, 0)² + n after n steps from i.

(c) If [k] is G-small, 0 ≤ p ≤ 1, m is G-moderate, k ≤ p·m, b ≥ 0 in R_G and res(m) ≤ b², then E_(cool(p, m, k))[res j] ≤ b.

Route (T1).
- (a) Transfer of the finite chain (HyperfiniteLengthCategories §2.5); residue expectations of Dirac and bind laws on the testable type of stops (HyperfiniteLengthCategoriesPartII §4.11(e)). When [k] is G-small, k + 1 is G-moderate with k (HyperfiniteLengthCategoriesPartII §1.2(d)), so [k + 1] is G-small and hence testable (HyperfiniteLengthCategoriesPartII §2.7(d)).
- (b) Induction on n by the first step, with (1 − p)·max(x, 0)² + p·max(x − 1, 0)² ≤ max(x − p, 0)² + 1: for y = max(x − p, 0), max(x − p + a, 0)² ≤ (y + a)² for a = p and for a = p − 1, and (1 − p)(y + p)² + p(y + p − 1)² = y² + p(1 − p).
- (c) (E res j)² ≤ E res(j)² = res(E j²) ≤ res(m) ≤ b² (the Cauchy–Schwarz inequality of HyperfiniteLengthCategoriesPartII §4.11(e)), by (b) with i = k ≤ pm.

*Needs:* HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategoriesPartII 1.2; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartII 2.7; HyperfiniteLengthCategoriesPartII 4.10; HyperfiniteLengthCategoriesPartII 4.11.

Locators: OAI26lib SAM/Cool.lean (Cool.Std.mix, Cool.Std.prev, Cool.Std.flow, Cool.Std.semigroup, Cool.Std.step, Cool.Std.no_weight, Cool.Std.tail, Stop, finalStop, prev, cool, cool_support, cool_zero, cool_add, cool_one, index, cool_end).

*Status:* T1.

**Checks.**
- *Without clipping.* For i ≥ n no step reaches 0, so the position after n steps is i − B, where B counts the decrements, a sum of n independent steps each equal to 1 with probability p. Then E B = np and E(B − np)² = np(1 − p), so E j² = (i − np)² + np(1 − p), which is at most (i − np)² + n, the bound of (b) (i − np ≥ 0 here). The bound without the term n is false as soon as 0 < p < 1 and n ≥ 1.
- *The stop 0.* cool(p, 1, 0) is the point mass at 0 for every p, since max(0 − 1, 0) = 0.
- *(c) at the edge.* For k = p·m the count B of the first Check over m steps, a sum of m independent indicators each equal to 1 with probability p, has expectation m·p = k exactly (the chain itself makes min(B, k) decrements), so the stop max(k − B, 0) left after m steps is at most |B − k|, whose second moment is m·p(1 − p) ≤ m; and (c) with b = √(res m) gives E res j ≤ √(res m): the stop left after m steps is at most of the order of the square root of m, not of k.

Comparison: elementary. The position after n steps is max(i − B, 0) with B as in the Checks, and (b) bounds its second moment.

### 3.14 Columns: keyboards, strums, packed beats and tremolos

Let [k] be G-small and X^k the product of k columns, Πₕ over [k] of X (SamplingFromExpandingNets §1.5), with the injections key_j : X → X^k (single_j) and the evaluations eval_j.

(a) *The keyboard.* The board screen of [k] on X^k sends a mask p of columns to Π_j (⊤ if j ∈ p, else ⊥). For stops i, j ≤ k: left(i) = board(columns < i), right(j) = board(columns ≥ j) and band(j, i) = left(i) ⊓ right(j); for U ≤ X^k, stock_U(i) = dim(left(i) ⊓ U). Then dim left(i) = res(i)·dim X; band(i, i) = ⊥; dim(band(j, i) ⊓ U) ≤ stock_U(i) − stock_U(j) for j ≤ i; dim band(j, k) = dim X^k − res(j)·dim X; and band(j, j + 1) ≤ range key_j.

(b) *Strum.* Column j carries the note note_j = M − (j + 1), a truncated subtraction in ℕˢ, so that note_j = 0 for j ≥ M; up and down are the ink flags of note through the board with units S and −S, an opposite pair, and strum(F) is their return at F. Then moment(F, board(p)) ≤ moment(strum F, board(p)) for every mask p, and cost(p) = tr strum F − moment(strum F, board(¬p)) − moment(F, board(p)) is ≥ 0. If F is within [0, 1], dim X^k ≼_d 1 and k < M: cost(columns < j) ≤ₐ_d 0, and moment(F, left(i)) − moment(F, left(j)) ≤ₐ_d moment(strum F, band(j, i)) for all stops i and j.

(c) *Packed beats.* The packed beat of a beat u on X (u(a) in each column) is a beat on X^k; key_j locks u to it and eval_j locks it to u; the board masks are stable under it; and strum keeps its oaks. For a rig r and a choir Γ of m rows with [m] G-small, run_k(Γ) locks the packed input beat to the packed output beat on Z^m, and eval_i∘run_k(Γ)∘key_j = eval(Γ(i, j)).

(d) *Tremolo.* For a choir Γ of m rows with [m] G-small, written Γ(i, j) = (e_(ij), φ_(ij)), and z ∈ Time, tremolo(Γ, z)(i, j) = (e_(ij), y ↦ φ_(ij)(y) + z·note_j); then eval(tremolo(Γ, z)(i, j)) = v(z·note_j)∘eval(Γ(i, j)). If dim X^k ≼_d 1 and F is an oak of the packed beat:

    fill_(run_k Γ)(strum F) ≤ₐ_d avg_z fill_(run_k tremolo(Γ, z))(F).

Route (T1).
- (a) Columnwise meets and joins (HyperfiniteLengthCategoriesPartIII §§4.15(d) and 4.16(d)); dim Π = Σ dim (HyperfiniteLengthCategoriesPartIII §4.17(d)); (band ⊓ U) ⊓ (left(j) ⊓ U) = ⊥ and their join lies in left(i) ⊓ U.
- (b) 1.1(c) and 1.2(e) with indicators painted by p; cost ≥ 0 by supermodularity of moment at board(p) and board(¬p), whose meet is ⊥ and join ⊤ (HyperfiniteLengthCategoriesPartIV §3.10(c)). wall(note, M − j) = columns < j and cost ≥ 0 at every wall, so cost(columns < j) ≤ Σ_(t<M) cost(wall(note, t + 1)); by 1.1(d), res(S)·Σ = −pair(F, up) − pair(strum F, down) ≤ (‖F‖² − ‖strum F‖²)/2 ≤ dim X^k/2 (1.2(c)), and res S is above every power of d (SamplingFromExpandingNets §1.1(a)). Second claim: supermodularity of moment(strum F, ·) at left(i) and right(j), moment ≤ tr at their join, and moment(F, left(i)) ≤ moment(strum F, left(i)): the difference is at most moment(strum F, band(j, i)) + cost(columns < j).
- (c) Columnwise (HyperfiniteLengthCategoriesPartIII §4.15(c)); ker(id + id) = Π ker = ⊥.
- (d) The phase law of the rig. With slot_j = run_k(Γ)∘key_j∘eval_j: Σ_j slot_j = run_k(Γ); (note, slot) is a good datum for the packed beats (note_j ≤ M ≤ M²); tuned(z) = run_k(tremolo(Γ, z)); for P painted by κ·note the slots see (P, 0, κ, 0), as eval_j(P_t) = ⊥ when κ·note_j < t. 1.5 with up and down (κ = S and κ = −S), the zero pair on Z^m and η = 0.

*Needs:* §§1.1–1.3 and 1.5; SamplingFromExpandingNets 1.1; SamplingFromExpandingNets 1.3; SamplingFromExpandingNets 1.4; SamplingFromExpandingNets 1.5; SamplingFromExpandingNets 4.19; SamplingFromExpandingNets 4.20; HyperfiniteLengthCategoriesPartIII 4.15; HyperfiniteLengthCategoriesPartIII 4.16; HyperfiniteLengthCategoriesPartIII 4.17; HyperfiniteLengthCategoriesPartIV 3.10.

Locators: OAI26lib SAM/Keyboard.lean (board, image_eval, early, left, right, band, mono, full, empty, apart, cover, left_dim, stock, diagonal, band_bound, band_last, key, key_inj, band_key); SAM/Strum.lean (delay, note, note_eq, note_bound, up, down, pitch, bass, axis, strum, improves, cost, cost_nonneg, cost_low, finds); SAM/Chords.lean (stable_top, Stable.inf, Stable.preimage, Locks.ker, Locks.comp, pack, eval_lock, key_lock, stable_board, stable_left, strum_oak, chord_ext, entry, run_lock); SAM/Tremolo.lean (tremolo, tremolo_eval, slot, sum_slot, tuned_slot, good_slot, sees_slot, tremolo_fill).

*Status:* T1.

**Checks.**
- *The notes.* With note_j = M − (j + 1), the wall at height M − j is {c : M − j ≤ M − c − 1} = {c : c < j}, the columns before j. With note_j = M − j the same wall would be the columns up to and including j, and the band of (b) would gain the column j.
- *Two columns.* For k = 2: dim left(1) = dim X, band(1, 2) is the second column, equal to range key_1, and dim band(1, 2) = 2·dim X − dim X = dim X, as (a) says; band(1, 1) = ⊥.

### 3.15 Cues and the heat inequality

For a rig r from X to Z, k and m with [k] and [m] G-small, a testable nonempty A, an internal T : A →ᵢ (choirs of m rows), p ∈ ℝˢ and b ∈ R_G, cue(r, k, T, p, b) means: for every U ≤ X^k stable under the packed input beat and every stop i ≤ k,

    E_(j∼cool(p,m,i)) dim(band(j, i) ⊓ U) − avg_a dim run_k(T_a)(U) ≤ₐ_d b.

For [m] G-small, a draw T of choirs of m rows is *ticketed* for (V, P, ε) if for every k < M with [k] G-small, all objects X and Z with X^k embedding in V, and every rig r from X to Z with a laser (P, p, h): cue(r, k, T, p, res(m)·(h + ε)). For a choir Γ of m rows, a stop i and a flag F on X^k, tip(p, i, Γ, F) = E_(cool(p,m,i)) moment(F, band(j, i)) − fill_(run_k Γ)(F).

(a) tip is midpoint concave in F, and tip(F) − tip(H) ≤ (3 + 3·dim X^k)·d(F, H).

(b) A cue with b gives avg_a tip(p, i, T_a, F) ≤ₐ_d b for every oak F of the packed beat and every stop i; and a cue for T is one for T∘g for every balanced internal g.

(c) *Heat inequality.* If k < M, dim X^k ≼_d 1, U is stable and Γ is a choir:

    avg_z stock_(U ⊓ ker run_k tremolo(Γ, z))(i) − E_(cool(p,m,i)) stock_U ≤ₐ_d tip(p, i, Γ, strum 1_(Pt)),  with Pt = left(i) ⊓ U.

Route (T1).
- (a) 1.3(b): the differences of moments and of fills, and their midpoint inequalities.
- (b) tip is a layer integral (1.3(a)) with the density E dim(band ⊓ F_t) − dim run(F_t): 0 for t ≤ 0 and for t > 1, and ≤ₐ b on (0, 1] by the cue at the stable U = F_t; b = ∫stair(1, b) (HyperfiniteLengthCategoriesPartIV §2.5(e)), and the levelwise comparison (HyperfiniteLengthCategoriesPartIV §2.5(f)) integrates. Balanced reindexing (SamplingFromExpandingNets §1.2(a)).
- (c) Rank–nullity: stock_(U ⊓ ker R_z)(i) + fill_(R_z)(1_(Pt)) = dim Pt for R_z = run_k tremolo(Γ, z) (1.3(a)). For each stop j, dim Pt − stock_U(j) ≤ moment(1_(Pt), left(i)) − moment(1_(Pt), left(j)) ≤ₐ moment(strum 1_(Pt), band(j, i)) (3.14(b)): for j ≤ i the first inequality is an equality, and for j > i its left side is ≤ 0 and its right side is 0, as Pt ≤ left(i) ≤ left(j); take E over j ∼ cool(p, m, i); and fill_(run Γ)(strum 1_(Pt)) ≤ₐ avg_z fill_(R_z)(1_(Pt)) (3.14(d), 1_(Pt) being an oak).

*Needs:* §§1.3, 1.5, 2.9, 3.13 and 3.14; SamplingFromExpandingNets 1.2; SamplingFromExpandingNets 1.4; SamplingFromExpandingNets 1.5; SamplingFromExpandingNets 2.11; HyperfiniteLengthCategoriesPartII 3.8; HyperfiniteLengthCategoriesPartII 4.11; HyperfiniteLengthCategoriesPartIV 2.5.

Locators: OAI26lib SAM/Cue.lean (Cue, Ticketed, Rig.tip, Rig.tip_mid, Rig.tip_lip, Cue.tip, Cue.base, Rig.tip_covers).

*Status:* T1.

**Checks.**
- *One row, one step.* For m = 1 and 0 ≤ p ≤ 1, E_(cool(p,1,i)) dim(band(j, i) ⊓ U) = res(p)·dim(band(i − 1, i) ⊓ U) for i ≥ 1, as band(i, i) = ⊥ (3.13(a), 3.14(a)): a cue for one row compares p times the part of U in column i − 1 with the mean rank on U.

### 3.16 Stacks and the tally

In this section [m] is G-small and q is any element of ℕˢ with [q] and [qm] G-small; 3.17 takes the clock's q. A *setlist* is an internal map Λ from [q] to choirs of m rows; stack(Λ) is the choir with q·m rows whose row (j, t), of index t + m·j, is row t of Λ_j; and pool(U, n, Λ) = U ⊓ ⋀_(j<n) ker run_k(Λ_j).

(a) pool(U, 0, Λ) = U; pool(U, j + 1, Λ) = pool(U, j, Λ) ⊓ ker run_k(Λ_j); pools of stable U are stable; U ⊓ ker run_k(stack Λ) ≤ pool(U, q, Λ); and stock_U(i) − stock_(pool(U,q,Λ))(i) ≤ dim run_k(stack Λ)(U).

(b) *Tally.* Let 0 ≤ p ≤ 1, res(q) ≼_d 1, Λ : A →ᵢ setlists, T_a = stack(Λ_a) and b ∈ R_G, and suppose that for every stable U, every block j < q and every stop i:

    avg_a [stock_(pool(U, j+1, Λ_a))(i) − E_(cool(p,m,i)) stock_(pool(U, j, Λ_a))] ≤ₐ_d b.

Then cue(r, k, T, p, res(q)·b).

Route (T1).
- (a) Kernels of stacked and blocked maps (HyperfiniteLengthCategoriesPartIII §§4.15(c) and 4.16(d)); rank–nullity (HyperfiniteLengthCategoriesPartIII §3.12(c)).
- (b) v(n) = avg_a E_(cool(p,(q−n)m,i)) stock_(pool(U,n,Λ_a)). Since (q − j)m = (q − j − 1)m + m, the semigroup law (3.13(a)) and the exchange of averages and expectations (HyperfiniteLengthCategoriesPartII §4.11(e)) give v(j + 1) − v(j) ≤ₐ b. If q = 0, v(q) − v(0) = 0 = res(q)·b. If q > 0, v(q) − v(0) is the sum of the q steps (HyperfiniteLengthCategoriesPartII §4.13(e)); the sum of the steps minus res(q)·b is at most res(q) times the positive part of their largest excess over b, which is attained (HyperfiniteLengthCategoriesPartII §§3.8(e) and 4.12(b)) and negligible, and res(q) ≼_d 1: v(q) − v(0) ≤ₐ res(q)·b. Now v(q) = avg_a stock_(pool(U,q,Λ_a))(i) and v(0) = E_(cool(p,qm,i)) stock_U; with (a) and 3.14(a) on {j ≤ i}: E dim(band ⊓ U) − avg dim run(T_a)(U) ≤ v(q) − v(0).

*Needs:* §§3.13–3.15; HyperfiniteLengthCategoriesPartII 3.8; HyperfiniteLengthCategoriesPartII 4.11; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartII 4.13; HyperfiniteLengthCategoriesPartIII 3.12; HyperfiniteLengthCategoriesPartIII 4.15; HyperfiniteLengthCategoriesPartIII 4.16; Mathlib `finProdFinEquiv`.

Locators: OAI26lib SAM/Scorecard.lean (Setlist, stack, Rig.pool, Rig.pool_low, Rig.le_pool, Rig.pool_zero, Rig.pool_stable, Rig.pool_congr, Rig.pool_step, Rig.to_pool, Rig.pool_income, tally).

*Status:* T1.

**Checks.**
- *No blocks.* For q = 0, stack(Λ) has no rows, cool(p, 0, i) is the point mass at i, and the cue reads dim(band(i, i) ⊓ U) − 0 = 0 ≤ₐ 0 = res(0)·b.
- *The row order.* For q = 2 and m = 3, the row of index 4 is (j, t) = (1, 1), row 1 of Λ_1 (Conventions).

### 3.17 Marches

For a site s (SamplingFromExpandingNets §3.18(e): s.I slim, s.J tiny, and a net p_s with vertices s.I and seeds s.J expanding on V at d), the *path seeds* are Trail(t, s.J), the *chips* the pairs (path seed, time z ∈ Time), the *books* Deck(q, chips) and the *trips* the pairs (book, vertex); books and trips are slim. A *march* for an internal T : s.I →ᵢ (choirs of m rows) consists of: the net g on s.I with seeds the chips, g(y, z) = walk(p_s, y, t)⁻¹; the setlist path(x, v)_j = tremolo(T(v_j), z_j), where v_j = g(x_j)∘⋯∘g(x_0)(v) and z_j is the time of the chip x_j; and out(x, v) = stack(path(x, v)). Marches exist.

**Theorem (marches).** Let [q], [qm] and [m] be G-small, c fast, 0 ≤ p ≤ 1, k < M, dim V ≼_d 1, X^k embedding in V, and cue(r, k, T, p, b). Then cue(r, k, out, p, res(q)·b).

Route (T1). The tally (3.16) with Λ = path. For the block j let anchor(x, v) be the trip with book x and start (g(x_(j−1))∘⋯∘g(x_0))⁻¹(v). By refresh (SamplingFromExpandingNets §1.2(b)) a uniform trip is anchor(x′, walk_y v) for uniform x, v, y and z, x′ being x with the chip j replaced by (y, z); its block j is tremolo(T_v, z), and its blocks before j are those of anchor(x, walk_y v). Fix x; W(v) = pool(U, j, path(anchor(x, v))) is stable, and F_v = strum 1_(left(i) ⊓ W(v)) is an oak (3.14(c)). Consensus (SamplingFromExpandingNets §2.15(d)) with p_s, which expands on X^k as X^k embeds in V (SamplingFromExpandingNets §2.11(a)), the scores tip(p, i, T_v, ·) (3.15(a), with 3 + 3·dim X^k ≼_d 1) and the bound of 3.15(b) (a flag held for the F_v is an oak) gives avg_v avg_y tip(p, i, T_v, F(walk_y v)) ≤ₐ b. The step quantity at (x, v, y, z) is stock_(W′ ⊓ ker run tremolo(T_v, z))(i) − E stock_(W′) with W′ = W(walk_y v), whose average over z is ≤ₐ tip(p, i, T_v, F(walk_y v)) (3.15(c)).

*Needs:* §§1.5 and 3.14–3.16; SamplingFromExpandingNets 1.2; SamplingFromExpandingNets 2.9; SamplingFromExpandingNets 2.11; SamplingFromExpandingNets 2.14; SamplingFromExpandingNets 2.15; SamplingFromExpandingNets 3.18.

Locators: OAI26lib SAM/March.lean (Site.PathSeed, Site.Chip, Site.Book, Site.Trip, Site.book_slim, Site.trip_slim, Site.March, Site.march, Site.March.anchor, Site.March.view, Site.March.refresh, Site.March.here, Site.March.earlier, Site.March.cue).

*Status:* T1.

**Checks.**
- *The rows multiply.* A march for choirs of m rows produces choirs of q·m rows, and the cue grows by the factor res(q) only, so the payout per row, res(m)(h + ε) for m rows, is kept: res(q)·res(m) = res(qm).

Comparison: the consensus bound applied is that of SamplingFromExpandingNets §2.15(d), the argument of MetricPoincareInequalities §2.7(d) (the cost of consensus) carried out for residue averages over hyperfinite types with the final variance negligible; it is not an instance of MetricPoincareInequalities §2.7(d). M2 raises a rate in stages with codes and Pauli rotations (OAI26TSF, Definitions 11.20–11.21, pp. 312–313); the march multiplies the rows by q per step along lazy walks and pays the kernel by the decrement chain.

### Examples

The decrement chain without clipping (a binomial count of decrements) and at the stop 0; the keyboard on two columns; the notes and their walls; the cue of one row; a stack of two setlists of three rows; a march, whose blocks are tremolos of the choirs at the vertices of a lazy walk.

### Dependencies

3.13 uses HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategoriesPartII 1.2; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartII 2.7; HyperfiniteLengthCategoriesPartII 4.10; HyperfiniteLengthCategoriesPartII 4.11. 3.14 uses 1.1–1.3 and 1.5 with SamplingFromExpandingNets 1.1; SamplingFromExpandingNets 1.3; SamplingFromExpandingNets 1.4; SamplingFromExpandingNets 1.5; SamplingFromExpandingNets 4.19; SamplingFromExpandingNets 4.20; HyperfiniteLengthCategoriesPartIII 4.15; HyperfiniteLengthCategoriesPartIII 4.16; HyperfiniteLengthCategoriesPartIII 4.17; HyperfiniteLengthCategoriesPartIV 3.10. 3.15 uses 1.3, 1.5, 2.9, 3.13 and 3.14 with SamplingFromExpandingNets 1.2; SamplingFromExpandingNets 1.4; SamplingFromExpandingNets 1.5; SamplingFromExpandingNets 2.11; HyperfiniteLengthCategoriesPartII 3.8; HyperfiniteLengthCategoriesPartII 4.11; HyperfiniteLengthCategoriesPartIV 2.5. 3.16 uses 3.13–3.15 with HyperfiniteLengthCategoriesPartII 3.8; HyperfiniteLengthCategoriesPartII 4.11; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartII 4.13; HyperfiniteLengthCategoriesPartIII 3.12; HyperfiniteLengthCategoriesPartIII 4.15; HyperfiniteLengthCategoriesPartIII 4.16; and Mathlib `finProdFinEquiv`. 3.17 uses 1.5 and 3.14–3.16 with SamplingFromExpandingNets 1.2; SamplingFromExpandingNets 2.9; SamplingFromExpandingNets 2.11; SamplingFromExpandingNets 2.14; SamplingFromExpandingNets 2.15; SamplingFromExpandingNets 3.18.

## Layer 4: The sampling theorem

The one-row theorem gives a ticketed draw of one-row choirs, and each march multiplies the rows by q (4.18). A cue at the whole object and the last stop bounds the mean kernel, and one seed does at least as well as the mean (4.19).

### 4.18 Rows by induction

Let c be fast, OK(c, P), I and D short, Supply(c, V), dim V ≼_d 1, ε > 0 and 1 ≼_d ε.

(a) For D nonempty, the loss bound h of every laser is ≥ 0.

(b) There is a ticketed draw (3.15) of one-row choirs.

(c) For [m] and [qm] G-small, a ticketed draw with m rows gives one with q·m rows; hence, for every standard a with [q^a] G-small, there is a ticketed draw with q^a rows.

Route (T1).
- (a) The loss at one design is a sum of dimensions (SamplingFromExpandingNets §1.4).
- (b) The one-row draw of 2.12(c), with the same play in every column. With m = 1, E_(cool(p,1,i)) dim(band ⊓ U) = res(p)·dim(band(i − 1, i) ⊓ U) (3.13(a), band(i, i) = ⊥). For i = 0 the left side is ≤ 0 ≤ h + ε. For i = j + 1: W = key_j⁻¹(U) is u-stable, X embeds in V through key_j (SamplingFromExpandingNets §2.11(a)), dim(band(j, j + 1) ⊓ U) ≤ dim key_j(W) = dim W (3.14(a)), and dim run(T_a)(U) ≥ dim eval(T_a)(W) (eval_0∘run∘key_j = eval(T_a) and key_j(W) ≤ U, 3.14(c)); 2.12(c) with res p ≥ 0.
- (c) Supply on the slim draw gives a site and a balanced g; a march for T∘g (3.17); the draw (trips, out) is slim; 3.15(b) and 3.17 give the cue with res(q)·res(m)·(h + ε) = res(qm)·(h + ε). Induction on a from q⁰ = 1.

*Needs:* §§2.12 and 3.13–3.17; SamplingFromExpandingNets 1.2; SamplingFromExpandingNets 1.4; SamplingFromExpandingNets 2.11; SamplingFromExpandingNets 3.18.

Locators: OAI26lib SAM/Start.lean (Rig.Laser.error_nonneg, monoRow, first_row); SAM/Sampling.lean (Can, Can.step, Can.powers, Can.run).

*Status:* T1.

**Checks.**
- *The first step is exact for one row.* For m = 1 and i = j + 1 the expectation over the chain is res(p)·dim(band(j, j + 1) ⊓ U) exactly, so the one-row cue is the one-row theorem applied to the column j.

### 4.19 The sampling theorem

(a) *Cash.* If [m] is G-small, A is testable and nonempty, 0 ≤ p ≤ 1, k ≤ p·m, b ≥ 0, res(m) ≤ b² and cue(r, k, T, p, h), then avg_a dim ker run_k(T_a) ≤ₐ_d h + b·dim X.

(b) **Theorem (sampling).** Let G be a scale, kx a signature at G, C a length category at G with signature kx, c a clock of G and V an object of C. Suppose that c is fast, that Port(c, V) holds (SamplingFromExpandingNets §1.6(c): there are testable nonempty internal types I′ and J′ and h′, s′ ∈ ℕˢ with 2^50 ≤ h′ ≤ q, 2^40·s′ ≤ h′, |I′|ₕ = 2^h′, |J′|ₕ = 2^s′, and a net π : J′ →ᵢ (internal permutations of I′) such that every legal family F of flags on V indexed by I′, each within [0, 1], has avg_(i,i′) d(F_i, F_(i′))² ≤ₐ_d 100·avg_(j,i) d(F_i, F_(π_j i))²), and that dim V ≼_d 1. Then for all hyperfinite internal types I and D with |I|ₕ = 2^e and |D|ₕ = 2^(e′) for some e, e′ ∈ ℕˢ and |I|ₕ, |D|ₕ ≼_q 1, every P ∈ ℝˢ with 2 ≤ P ≼_q 1, every ε ∈ R_G with ε > 0 and 1 ≼_d ε, and every standard natural a with [q^a] G-small, there is a menu ℳ with q^a rows (SamplingFromExpandingNets §1.5: a testable nonempty internal type of seeds with an internal map to the choirs on (I, D) with q^a rows) such that: for every k ∈ ℕˢ with [k] G-small, all objects X and Z, every rig r from X to Z with designs D and coordinates I, all p ∈ ℝˢ and h ∈ R_G such that r has a laser with parameters (P, p, h) and k ≤ p·q^a, every map f : X^k → V with ker f = ⊥, and every b ∈ R_G with b ≥ 0 and res(q^a) ≤ b², some seed σ has

    dim ker run_k(ℳ(σ)) ≤ res(q^a)·h + b·dim X + ε.

The menu is chosen from G, C, c, V, I, D, P, ε and a alone, before k, X, Z, the rig, p, h, f and b. Equivalently, Sampling(c, V) of SamplingFromExpandingNets §1.7(a) holds for every scale G, signature kx, length category C at G with signature kx, clock c of G and object V of C.

Route (T1).
- (a) The cue at U = ⊤ and i = k: dim band(j, k) = dim X^k − res(j)·dim X (3.14(a)) and E res j ≤ b (3.13(c)), so E dim band ≥ dim X^k − b·dim X; and dim run(T_a)(⊤) = dim X^k − dim ker run(T_a) (HyperfiniteLengthCategoriesPartIII §3.12(c)).
- (b) j = res(q^a) > 0 and j ≼_d 1; δ = ε/(2j) > 0 with 1 ≼_d δ. Port gives Supply (SamplingFromExpandingNets §3.18(e)); 4.18(c) with δ gives a ticketed draw T with q^a rows; the menu is (T.U, T), slim, hence testable and nonempty. Given the data, k ≤ p·q^a ≤ q^a < M (SamplingFromExpandingNets §1.1(a)), and X^k embeds in V by f, so cue(r, k, T, p, j(h + δ)); (a) gives avg_σ dim ker ≤ₐ j·h + ε/2 + b·dim X. If every seed exceeded j·h + b·dim X + ε, the average would too, and ε/2 ≺_d 1 would follow, against 1 ≼_d ε.

*Needs:* §§3.13–3.15 and 4.18; SamplingFromExpandingNets 1.1; SamplingFromExpandingNets 1.4; SamplingFromExpandingNets 1.5; SamplingFromExpandingNets 1.6; SamplingFromExpandingNets 1.7; SamplingFromExpandingNets 3.18; HyperfiniteLengthCategoriesPartII 1.2; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartIII 1.2; HyperfiniteLengthCategoriesPartIII 2.4; HyperfiniteLengthCategoriesPartIII 3.12.

Locators: OAI26lib SAM/Sampling.lean (Cue.cash, sampling, a closed term for every G, kx, C, c and V); the statement SAM/Spec.lean (Sampling), SAM/Rig.lean (Menu, Menu.Solves), SAM/Port.lean (Port).

*Status:* T1.

**Checks.**
- *One row.* For a = 0 the menu has one row and the theorem is immediate: k ≤ p ≤ 1 forces k ≤ 1, res(1) ≤ b² forces b ≥ 1, and dim ker run_k ≤ dim X^k ≤ dim X ≤ b·dim X ≤ h + b·dim X + ε, as h ≥ 0 (4.18(a), D being nonempty) and ε > 0.
- *No columns.* For k = 0, X^0 has dimension 0 and the kernel bound holds for every seed.
- *Where the bound bites.* For k = p·m with p = 1 and b = √(res m), the bound of (a) is h + √(res m)·dim X, against dim X^k = res(m)·dim X: the mean kernel is a fraction about 1/√(res m) of the whole.
- *Why [m] is G-small.* run_k of a choir of m rows is defined for [m] G-small (SamplingFromExpandingNets §1.5(a)), and the bound E res j ≤ b of 3.13(c) that cash uses fails without it. Let m ∈ ℕˢ be not G-moderate, p = 1/m, k = 1 and b = 0. Then k ≤ p·m and res(m) = 0 = b² (res vanishes off the moderate elements, HyperfiniteLengthCategoriesPartII §2.6(b)), but the chain from the stop 1 makes no decrement in m steps with probability (1 − 1/m)^m, which differs from e^(−1) by a G-tiny amount, so E res j = e^(−1) > b.

Comparison: the collection's form of M2's Theorem 11.6 "Sampling" (OAI26TSF, Theorem 11.6, p. 296), which the manuscript states; the differences, one line each:
- (i) Conclusion: here one testable menu and, for each rig, one seed with dim ker ≤ res(q^a)·h + b·dim X + ε; M2 has a query with a seed of H fair bits and p|X| − E rank M/N ≤ h + d^(−a), whose mean form is (a).
- (ii) Hypothesis on the arrow: here a laser; M2 asks p|V| − |ΔV| ≤ h for all V passing a threshold test (the rank hypothesis stated before its Theorem 11.6, p. 296).
- (iii) M2's tiled case (the law x = (1 − u)z + uy, with generators) is not in this statement: the rigs here have only the law x = z + y.
- (iv) Graphs: here one net with constant 100 (SamplingFromExpandingNets §3.18(e) builds the others); M2's graph inequality (11.1) (OAI26TSF, §11.1.1, p. 295) asks a graph for each bit length with constant K², K ≥ 10.
- (v) M2 has |X| ≤ 10; here dim X ≤ res P.
- (vi) One row: M2 §11.1.4 signs bins of dyadic linear forms by random characters (OAI26TSF, Definitions 11.14–11.15, p. 305) in a measurement tree (Lemma 11.16 "Compression", p. 307); here rays, returns, merged rays, phase twists and a gossip transfer (2.6–2.12).
- (vii) Many rows: M2 §11.1.5 raises a rate in stages with codes and Pauli rotations (Definitions 11.20–11.21, pp. 312–313); here the rows are multiplied by q per step along lazy walks and the kernel is paid by a decrement chain (3.13–4.18).

Counterparts: consensus, M2 Definition 11.11 (p. 301), with SamplingFromExpandingNets §2.15(b) and (d); the convolution bound after M2 Definition 11.12 (p. 301), with step 1 of 1.5; the score of a pad, M2 Definition 11.13 (p. 302), with the mark of 2.9; the width, M2 Definition 11.19 (p. 309), with 1.2.

### Examples

The sampling theorem for one row (a = 0) and for no columns; cash for one row and one column.

### Dependencies

4.18 uses 2.12 and 3.13–3.17 with SamplingFromExpandingNets 1.2; SamplingFromExpandingNets 1.4; SamplingFromExpandingNets 2.11; SamplingFromExpandingNets 3.18. 4.19 uses 3.13–3.15 and 4.18 with SamplingFromExpandingNets 1.1; SamplingFromExpandingNets 1.4; SamplingFromExpandingNets 1.5; SamplingFromExpandingNets 1.6; SamplingFromExpandingNets 1.7; SamplingFromExpandingNets 3.18; HyperfiniteLengthCategoriesPartII 1.2; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartIII 1.2; HyperfiniteLengthCategoriesPartIII 2.4; HyperfiniteLengthCategoriesPartIII 3.12.

## Downstream consumers

- ObstructionToMixingPartIII derives its veto, its section 21 in the family's numbering, from its hypothesis NeedsSampling (clause (e) of that section): Sampling(c, V) for every scale, signature, length category, clock and object, which is 4.19(b).
- ObstructionToMixing and ObstructionToMixingPartII name 4.19(b) as the input of that veto.
- InterpolationAtRetainedPlacesPartV rests a hypothesis of its headline on 4.19(b), through the veto of ObstructionToMixingPartIII.
- RestrictionToSynchronizedIntervalsPartVIII cites 4.19(b) in the chain of its headline.
- ExistenceOfInitialSquares imports 4.19(b) among the supplier sections it cites.
- SamplingFromExpandingNets names 4.19(b) in prose as the proof of the sampling property of its §1.7(a).
- Through these, ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness.

These roadmaps cite this one by the short form §n(x) of the Conventions; the only clause they cite is §19(b), that is §4.19(b).

## Scope and ownership

This roadmap owns the sections of Layers 1–4 above: the collection's proof of its sampling theorem in a length category at a scale, with the tools that are its own (painted flags, returns along opposite pairs, fills, tolls, the twist inequality, rays, levels, gates that keep a walk vertex, the transfer theorem, the decrement chain, strums and tremolos, cues, stacks and marches).

Stated by SamplingFromExpandingNets, and cited here by section: clocks (§1.1); balanced maps, decks with refresh, and slim and tiny types (§1.2); beats, screens and readers (§1.3); rigs and lasers (§1.4); plays, choirs, run_k, menus and solving (§1.5); nets, variance, edge, expansion and ports (§1.6); the sampling property (§1.7(a)), whose proof is 4.19(b); distances, gaps and gossip (§2.8); trails and lazy walks (§2.9); decay at a clock (§2.10(b)); embeddings (§2.11(a)); held flags, traces and casts (§2.14); gossip runs, mild nets, monotone costs and consensus (§2.15); sites, Supply and the supply theorem (§3.18(e)); Time (§4.19); good data, short convolutions, responses, the Fourier bound and the lost-lanes bound (§4.20). That roadmap's own theorems, the supply of expanding nets of every slim size from one port (its §3.18(e)) and synchrony (its §4.21), are not restated here.

Stated by HyperfiniteLengthCategories and its Parts II, III, IV and VI: the universe, transfer and legality; scales, R_G, residue expectations, sums, averages and telescoping; length categories, subobjects, maps, products, sums and joins; flags and their calculus; the distance, norm and midpoint of flags and products of flags. This roadmap constructs no length category and uses no deep term of the collection; its statements hold for every length category at every scale.

Not treated: the tiled case of M2's Theorem 11.6, with the law x = (1 − u)z + uy and generators, a statement only the manuscript makes.

Compared, not used: MetricPoincareInequalities §§2.5(c), 2.6(b), 2.6(f), 2.7(d) and 3.8(b)–(d), whose finite arguments 2.10, 2.11 and 3.17 carry out for residue averages; CATZeroSpaces §1.1, the CN inequality, which HyperfiniteLengthCategoriesPartVI §4.13(b) states for flags; ContinuousRankLatticesAndFiltrationsPartII §4.5, opposite pairs in a CAT(0) cone (1.2); MatroidOptimization §§4.2 and 4.4, the Lovász extension, and the section on the Lovász extension along chains of a lattice that HyperfiniteLengthCategoriesPartIV places at the end of MatroidOptimization Layer 4 (1.3 and 1.4); and the section on convolutions with operator coefficients that SamplingFromExpandingNets places at the end of SamplingAndDiscreteFourierAnalysis Layer 2 (1.5).

## Exact supplier contracts

### From TauCetiRoadmap.SamplingFromExpandingNets

Cited by the ids of its section headings. Assumed as stated there:
- §1.1: clocks at G, with q = 2^L, t, S, M, N and d = res q, fast clocks, and the growth facts (a) (1 ≺_q S, 1 ≺_S M and 1 ≺_M N, which res passes to R_G, so that res S lies above every standard power of d).
- §1.2: (a) balanced maps and the averages along them; (b) decks, write and refresh; (c) slim and tiny types, their testability and bit budgets.
- §1.3: (a) beats, locking and u-stability; (b) screens; (c) readers.
- §1.4: (a) rigs from X to Z with coordinates I and designs D (labels, momenta, screens, beats, shift with its lock, plus, phase and momentum laws) and bare maps; (b) lasers (P, p, h) with good, θ, coverage, reads and loss.
- §1.5: (a) plays, choirs, eval, X^k and run_k; (b) menus; (c) solving.
- §1.6: (a) nets, variance and edge; (b) expansion on V at an element of R_G; (c) Port(c, V).
- §1.7(a): the sampling property Sampling(c, V).
- §2.8: d(X, Z)² ≤ 2d(X, Y)² + 2d(Y, Z)²; gap, with (a) its comparisons, among them gap(A, A∘σ) ≤ 6gap(A, B) + 4gap(B, B∘σ); (b) the product inequality for the variance; (d) d(X, Y)² ≤ dim V for flags within [0, 1].
- §2.9: trails and lazy walks walk(p, y, s).
- §2.10(b): decay of a^m at a clock, with res(a^L) ≺ 1 and d ≼_(1/res(a^L)) 1 for a standard a with 0 < a < 1.
- §2.11(a): embeddings, and expansion on objects that embed.
- §2.14: held flags; (a) traces, which start negligibly close to the family (≺_(res S) 1 for length L); (b) casts, which are held.
- §2.15: (a) gossip runs of a driver and their law; (b) mild nets, the rate ρ = 1 − 1/2,000,000 and the contraction; (c) monotone costs along a run; (d) consensus.
- §3.18(e): sites, Supply(c, V), and the theorem that Port(c, V) gives Supply(c, V) for fast c with dim V ≼_d 1.
- §4.19: Time = [N].
- §4.20: lanes, encode, ray, conv, responses tuned(z) and good data; (a) the Fourier bound; (c) the lost-lanes bound.

### From TauCetiRoadmap.HyperfiniteLengthCategories

- §2.5: transfer.
- §4.10: legality on internal types; (c) legal families on testable types are internal.

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartII

- §1.1: the relations ≼_g, ≺_g, ≤ₐ_g, =ₐ_g and their laws.
- §1.2: (b) scales; (d) G-moderate and G-tiny elements.
- §2.6: R_G and res.
- §2.7: (d) G-small types are testable.
- §3.8: (e) maxima of legal families on testable types are attained.
- §4.10: internal finitely supported measures and probabilities, with point masses and bind.
- §4.11: residue expectations, (e) their laws (Dirac, bind, exchange, Cauchy–Schwarz).
- §4.12: residue sums and averages, (b)–(d).
- §4.13: telescoping over internal subsets, (c)–(e).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartIII

- §1.2: signatures kx at G.
- §2.4: length categories at G with a signature.
- §3.9: subobjects, dim, (c) equal dimensions under ≤ give equality.
- §3.12: maps, images, kernels, (c) rank–nullity on every subobject.
- §4.15: hyperfinite products, eval and single, (c) blocks, (d) products and meets of subobjects.
- §4.16: copi, hyperfinite sums of maps and (d) joins, with Π_i U_i = ⋁_i single_i(U_i).
- §4.17: (d) dim Π = Σ dim.
- §5.18: (c) telescoping maps over internal subsets.

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartIV

- §§1.1–1.4: grains, flags, "within [a, b]", boxes, const, indicators, +, shift, scale and the cut criterion of the sum.
- §§2.5–2.7: pulses and stairs with the levelwise comparison, lifts, tr, over and leak_f.
- §§3.9–3.11: X + 0 = X; moment and pair with their supermodularity, superadditivity, scaling, shifting and slope laws; the cone identities, the bounds of over and pair for boxed flags, passing through a map and the subadditivity of leak_f.

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartVI

- §§2.5 and 2.6: the identities of the pairing and the norm of a sum (§2.6(a)); d(X + Z, Y + W) ≤ d(X, Y) + d(Z, W) and the Lipschitz and Cauchy–Schwarz bounds of the pairing (§2.6(c)).
- §3.10: the fine points of flags, through which pair, d and ‖·‖ of flags are those of the arena; (b) d(X, Y)² = pair(X, X) + pair(Y, Y) − 2pair(X, Y).
- §4.11: products pi of legal families of flags, with pair and d² additive.
- §4.13(a)–(b): d is a pseudometric on flags; mid, the CN inequality and the midpoint pairing.

### From Mathlib

- `finProdFinEquiv`: the row order of a stack (3.16).
- `Equiv.addLeft`, `Equiv.addRight`, `Fintype.equivFin`: regular rotation families on a finite nonempty set (2.10(b)).

## References

- **OAI26TSF.** OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, preprint, December 19, 2026 edition, in the repository openai/math at commit 25d68c0 (paper.pdf). Machine-written and not refereed. Compared in 1.2, 1.5, 2.9, 3.17 and 4.19: §11.1 (p. 294), §11.1.1 with the graph inequality (11.1) (p. 295), Theorem 11.6 (p. 296), Definitions 11.11 and 11.12 (p. 301), Definition 11.13 (p. 302), Definitions 11.14 and 11.15 (p. 305), Lemma 11.16 (p. 307), Definition 11.19 (p. 309), Definition 11.20 (p. 312) and Definition 11.21 (p. 313).
- **OAI26lib.** OpenAI, the formal library accompanying the OpenAI Math Release preprints, folder lean/OAI of the repository openai/math at commit 25d68c0 (Apache License 2.0). Machine-written and not refereed; consulted as text. Files under lean/OAI/NumberTheory/EllipticRank/SAM, named in the Locator lines.
