# Roadmap: activation of projected products: the letter supply

**Summary.** The programme this roadmap serves ends in three results that the source collection's formal assemblies reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the line Re s = 1 (ZerosOfEllipticLFunctions); the rank of such a curve equals the order of its L-function at s = 1 (RankAndOrderOfVanishing); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). Those assemblies use the *activation inequality*, a lower bound on the entropy at a foot of sums of sector projections of products of signals valued in ℤ/2^k and ℤ/2; ActivationOfProjectedProductsPartII states it, reading its signals in the calculus built here, the *letter supply*, and ActivationOfProjectedProductsPartIII to ActivationOfProjectedProductsPartV prove it for every studio whose costs carry, at an embedding into ℂ_2, an arena that is a bank, Part V reading its signals in the same calculus. This roadmap proves none of the three results.

Over an *environment* (any number field K, a scene, costs C and a kit of C, units D, Z > 0 of depth and price, and kinds with pad stations and residual maps), the symbol space Ω carries roots and *declarations*, names of functions of lower symbols defined by recursion on a level, each with a pad. A *chart* is a finite set of spots, *sound* when its declarations are legal and their arguments use the chart. A *trace* records frozen rows of exact tests with fees, and earnings; the *bill* of a test prices it on a chart at a clock of scales, and *test values* are limits of bills along an iterated filter.

Its headline theorems, for every environment:
- *Neutrality.* For sound charts c ⊆ d, w > 0, z ≥ −w and a test T reading only spots of c, the extended increment of T on d equals that on c.
- *Convergence.* If a trace τ holds on a sound chart c and a test T valid at a mode v reads only spots of c, the bills of T on c converge to the test value q_τ(v, T), which is at most the bill at every clock.
- *Savings.* For a foot A of τ and a finite place v, s ↦ p_τ(s∗A) − q_τ(v, s∗A) is nonnegative, nondecreasing on [0, ∞) and bounded, so the saving exists; a step on a ready pair (A, B) freezes A and leaves B a foot.
- *Entropy at a foot.* For a foot A and f, h live at A, H_τ(A, f) = p_τ(A@0 + exact(1, f)) is nonnegative, zero on constants, does not increase under functions, is subadditive on pairs, and p_τ(A@0 + exact(d, f)) = d·H_τ(A, f) for d ≥ 0; it is unchanged in a disjoint sum τ ⊕ σ with a supported trace σ on disjoint roots with as many rows, at a foot A + C, C a foot of σ; and for a roster x of a context c of the kit, the entropy of f∘vec_x at the roster's foot is ent_c(f)·D/Z.

PressureLawsAndTaggedPackets gives tests, flows and the flow laws; PressureLawsAndTaggedPacketsPartIV clocks, reels, stations, labs and kits; PressureLawsAndTaggedPacketsPartII configurations and costs. ActivationOfProjectedProductsPartII and ActivationOfProjectedProductsPartV, the third and fourth parts of SimultaneousFeasibilityOfPrices and the parts of SimultaneousArithmeticRealization read their traces, feet and entropies in the letter supply.

Below, Layer 1 builds symbols and charts; Layer 2 chart prices and the extended increment; Layer 3 traces, test values and the order calculus; Layer 4 start traces, steps, entropy and disjoint sums of traces; Layer 5 permutations of roots, seats, batches and rosters, with a closing comparison with the manuscript.

## Conventions

- **Sources and status.**
  - OAI26TSF is the manuscript *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, cited by printed number and page. OAI26lib is the collection's formal library at commit 25d68c0, cited by path and declaration name in plain type, with LX = lean/OAI/NumberTheory/EllipticRank/LEX, RC = lean/OAI/NumberTheory/RankCircuits, DT = RC/DeskTheory and FL = RC/Flow. These are the library's names, not Lean names of this roadmap. Both texts are machine-written and unrefereed.
  - Every section carries a status. *T1*: the route written is complete from Mathlib, the cited sections and earlier sections; "T1 given X" says that the route is complete once the clauses X, of status T2, are granted. *T2*: the statement is exact; the route names the library's steps in order with what each takes, and the detailed proof is the collection's at the files named. "Proved in the collection's Lean development" means that the library has a declaration with a closed term for the statement; nothing is built here, and no statement rests on the library being free of sorry. A section that only defines has status *definitions*; a clause marked *cited* is a citation of the section named; 5.14 is a *comparison*.
- **Numbering.** The family's numbering gives the sections of this roadmap the numbers §1–§14; other roadmaps cite them by the ids used here. The minor id of each section is its number in that numbering, every clause label is kept, and the table gives the correspondence:

  | Family's number | Here | Subject |
  | --- | --- | --- |
  | §§1–2 | 1.1–1.2 | environments, declarations and the symbol space; charts, legality, soundness and support |
  | §§3–5 | 2.3–2.5 | mixing convexity and the stitch inequality; raw chart prices; the extended increment and neutrality |
  | §§6–8 | 3.6–3.8 | clocks, traces and bills; limits, test values and feet; the order calculus |
  | §§9–11 | 4.9–4.11 | start traces and independent parts; savings and steps; entropy at a foot |
  | §§12–13 | 5.12–5.13 | permutations of roots, codes, seats and batches; rosters |
  | §14 | 5.14 | the comparison with the manuscript |
  | — | 4.15 | disjoint sums of traces |

  In the family's numbering, "§n" or "§n(x)" is the section with minor id n here and its clause (x). Section 4.15 has no counterpart in that numbering.
- **The environment.** Every statement is for an arbitrary environment E (1.1(a)): any number field K, any scene, all costs C over (S, K), any kit of C and all units D, Z > 0. No section assumes an estate, the world and tag rules, the prism statement, a Galois hypothesis or a restriction on primes. A *mode* is cold (the flavour none of PressureLawsAndTaggedPacketsPartIV §2.2) or a finite place v = (p, ι_v) of K, ι_v : K → ℂ_p a ring map; the ports at a mode are those of the setup of the kit.
- **Tests.** Ports, reads, tests (finite multisets of reads), pull-back, retiming and shift, the relation "T can read r" and the order ≤ on tests are those of PressureLawsAndTaggedPackets §1.6, with the order calculus of PressureLawsAndTaggedPacketsPartIV §1.1(o) (transitivity, 0 ≤ T, T ≤ S + T, sums). A read is written (d, ℓ, f): its depth d, its map f and its kind ℓ, which is a probe label or the exact kind; exact(d, f) is the read of f of the exact kind at depth d, and a probe read is one whose kind is a probe label. For a test T: T@d sets every depth to d; r∗T multiplies every depth by r; solid(T) replaces each probe read (d, ℓ, g) by exact(d, g); T∘g is the pull-back of T along g. An *exact test* has exact reads only; it is also a test at any ports, in particular at every mode, with the same reads, and this inclusion is left implicit.
- **Flows and kits.** Flows, contexts c with symbol space c.Ω, the cost Q_c(v, s, t) at a mode v with starts s, ent_c(f) = Q_c(cold, 0, exact(1, f)), reveals_c(s) and e(x), the ent of the identity of one desk x, are those of PressureLawsAndTaggedPackets §1.7, and the flow laws (empty, mono, prod, reindex, ready, convex, aligned, size) those of PressureLawsAndTaggedPackets §1.8; this roadmap calls e(x) the *slope* of the desk x, and calls the number e(x) = H(id) of a station x (PressureLawsAndTaggedPacketsPartIV §2.2, where it is the entropy of the station's desk) the slope of the station. Clocks, the horizon, shots, reels with their ports, trials and prices at a flavour, rolls, stocks, ready reels, stations with slope e and height ht, labs and the lab's price of a reel, kits, and the setup of a kit, whose desks are the stations and whose cost of a context at starts s is the lab's price of the product of its desks' reels placed at s (the *rig* of the context at s), are those of PressureLawsAndTaggedPacketsPartIV §2.2. Sites, core(r) = (r, 0), configurations, goodness, record(p, f) and the operations on configurations are those of PressureLawsAndTaggedPacketsPartII §§1.1 and 1.2; costs over (S, K), the flavours cold, fin(v) and arch(σ), and fees those of PressureLawsAndTaggedPacketsPartII §1.3.
- **Isomorphic reels.** Reels x on (Ω, α) and y on (Ω′, β) are *isomorphic along* bijections e : α → β and E : Ω → Ω′ if every shot of x is the pull-back along E of the shot of y at the same clock and e∘port_x = port_y∘E.
- **Filters.** "Eventually along a filter" is Mathlib's `Filter.Eventually`; limits are `Filter.Tendsto`. "Along charts" is defined in 1.2(c), the filters fast(n) and far(τ) in 3.6.
- **Words with other meanings.** A *chart* here is a finite set of spots, not the chart of a scene. A *batch* (5.12) is a family of seats, not a batch of PressureLawsAndTaggedPackets §1.10. A *step* (4.10) is a step of a trace, not Step of PressureLawsAndTaggedPacketsPartII §1.1 nor a step of desks. A *trace* is a record of rows, not the trace of a linear map. *Entropy at a foot* (4.11) is a limiting price, not a Shannon entropy and not the entropy of a deck of PressureLawsAndTaggedPacketsPartV. A *bill* of a test (3.6) is not the bill of a shot of PressureLawsAndTaggedPacketsPartIV §2.2.
- **Chosen values and junk values.** The test value q_τ(v, T) is the limit of 3.7 when one exists (it is unique, 3.7(a)) and is unspecified otherwise; the saving is the limit along atTop (Mathlib `Filter.limUnder`), a junk value where none exists, and it exists for feet (4.10(b)); the split pad uses the first name, unique when it exists (1.1(i)); the code of a station (5.12(c)) is a chosen code, and every statement about it holds for every code. No statement depends on a choice.
- **Conventions with witnesses.** The iterated filter takes its last scale to infinity first: {κ : κ(0) ≤ κ(1)} is eventually true along fast(2) and {κ : κ(1) ≤ κ(0)} is not (3.6, Checks). Rates are slopes times D/Z: at D = 2, Z = 4 a station of slope log 2 has rate (log 2)/2 ≈ 0.346574 (2.4, Checks). The tax of a root at scale w is w·e(r), not 2w·e(r) (2.5, Checks). Permutations of roots act on Ω on the right: act_(πρ) = act_ρ∘act_π (5.12, Checks).

## Layer 1: symbols and charts

This layer builds the symbol space on which every signal is read: roots, names and declarations by recursion on the level, split pads, the relation "uses", charts with their contexts, legal declarations, sound charts, the filter along charts, support of signals and the basing and scoping of tests.

### 1.1 Environments, roots, declarations and the symbol space

(a) An *environment* E consists of: a number field K, not assumed Galois over ℚ; a scene S (PressureLawsAndTaggedPackets §1.1); costs C over (S, K) (PressureLawsAndTaggedPacketsPartII §1.3); a kit of C (PressureLawsAndTaggedPacketsPartIV §2.2); reals D > 0, the unit of depth, and Z > 0, the unit of price; a set of *kinds*; and, for each kind k, sets Arg_k, Pad_k and Out_k, a station pad_k of C on Pad_k (so that Pad_k is finite and nonempty) and a map res_k : Arg_k × Pad_k → Out_k.

(b) A *colour* is a ready reel of C on Fin(h + 1) with port to {0, …, n}, for some n, h ∈ ℕ; its station is the station of that ready reel, on the alphabet {0, …, n}. A *root* is a pair (colour, index i ∈ ℕ); it has its colour's alphabet and station.

(c) *Names and declarations*, by recursion on n ∈ ℕ. Levels(n) is the product of a symbol for every root (an element of its alphabet) and, for each i < n, each kind j and each name b of level i and kind j, an element of Pad_j; a *name* of level n and kind k is a map Levels(n) → Arg_k. A *declaration* is a triple a = (n, k, b), b a name of level n and kind k; it has level n + 1, and a root has level 0. A *spot* is a root or a declaration; a declaration of kind k has alphabet Pad_k and station pad_k. The *symbol space* Ω is the product over all spots of their alphabets, and sym_p(ω) = ω(p). For a declaration a = (n, k, b): the *pad* is pad_a = sym_a; the *argument* arg_a(ω) is b applied to the part of ω at the roots and at the declarations of level ≤ n; and the *residual* is res_a = res_k(arg_a, pad_a).

(d) For f : Ω → Arg_k, a name b of level n is *first for f* if f is not constant, arg_(n,k,b) = f, and n ≤ m for every name of level m and kind k with argument f. The *split pad* split_k(f) is pad_(n,k,b) for a first name b when one exists, and a constant map otherwise. A function f on Ω *uses* a set u of spots if f(x) = f(y) whenever x and y agree on u.

**Statement.**

(i) Two names of the same level and kind with the same argument are equal. So a first name of f is unique when it exists, split_k(f) is its pad, and split_k(f) is constant when f is constant.

(ii) If f : Ω → Arg_k uses a finite set c of spots, some name of level max{level(p) : p ∈ c} (level 0 when c is empty) has argument f.

(iii) Using u is monotone in u, and passes to functions of f, to pairs, to products over any index set and to intersections: f uses u ∩ v if it uses u and uses v. arg_a uses the spots of level ≤ n, and if arg_a uses u it uses the spots of u of level ≤ n; if arg_a uses u and a ∈ u, then res_a uses u.

Route (T1).
- (i) For x ∈ Levels(n), the point of Ω equal to x at the roots and at the declarations of level ≤ n has levels part x, so two names with one argument agree at x. Two first names have equal levels by minimality, hence are equal.
- (ii) The name x ↦ f(any point with levels part x) is well defined, since f uses c and every spot of c has level at most the maximum.
- (iii) For x, y agreeing on u ∩ v, the point equal to x on u and to y elsewhere agrees with x on u and with y on v. The clauses on arg_a and res_a follow from the definition of the argument.

*Needs:* PressureLawsAndTaggedPackets §1.1; PressureLawsAndTaggedPacketsPartII §1.3; PressureLawsAndTaggedPacketsPartIV §2.2.

Locators: OAI26lib LX/Env.lean (Env, Color, Root, Name, Levels, Key, Spot, Ω, levels, Key.arg, Key.res, First, split), LX/Split.lean (embed, left, right, Name.arg_inj, Uses.exists_key, First.split_eq, split_of_const), LX/Canvas.lean (the lemmas on Uses: mono, const, spot, of, map, map₂, pi, inter, levels, arg, level, res), LX/Support.lean (Uses); proved in the collection's Lean development.

*Status:* definitions; (i)–(iii) T1.

**Checks.**

- *Constants are arguments at every level.* A constant map Ω → Arg_k is the argument of the constant name at every level, so two names of different levels can share an argument and (i) fails without "the same level". First asks f to be nonconstant, so a constant f has no first name and split_k(f) is constant, as (i) says.
- *Using no spot.* Ω is nonempty and any two points agree on ∅, so f uses ∅ exactly when f is constant; then (ii) at c = ∅ gives a name of level 0, the constant name.

### 1.2 Charts, legal declarations, soundness and support

(a) A *chart* is a finite set c of spots. ctx(c) is the context of the flow of the kit's setup with, for each spot of c, the desk of its station; read_c(ω) = (ω(p))_(p∈c); and emb_c : ctx(c).Ω → Ω puts the given symbols at the spots of c and, at every other spot, a fixed symbol depending only on the spot's alphabet. For a station d, e(d) is its slope, the cold price on its reel of sending the identity of its alphabet one unit forward (PressureLawsAndTaggedPacketsPartIV §2.2), and rate(d) = e(d)·D/Z. For a spot p, e(p) is the rate of its station, so e(a) = rate(pad_k) for a declaration a of kind k; the height of a root r is ht(r) = ht(its station)/Z. *Identity of slopes:* the desk of a station d in the flow of the kit has slope e(d) in the sense of PressureLawsAndTaggedPackets §1.7; more generally ent of f on the one-desk context of d is the cold price on d's reel of sending f one unit forward (PressureLawsAndTaggedPacketsPartIV §2.2, the desk of a ready reel, cited).

(b) A declaration a of kind k is *legal* if: arg_a is not constant; ht(pad_k) = 0; *capacity*: for every chart c ∋ a such that arg_a uses c, ent_ctx(c)(res_a∘emb_c) ≤ e(pad_k), the slope of the station pad_k (not the rate e(a) = e(pad_k)·D/Z of the spot a); *recovery*: for every such c, every mode v, all reals u, d and every test T at v on ctx(c).Ω, with all starts equal to u and Q the cost of ctx(c), Q(v, u, T + exact(d, arg_a∘emb_c) + exact(d, res_a∘emb_c) + exact(d, pad_a∘emb_c)) ≤ Q(v, u, T + exact(d, arg_a∘emb_c) + exact(d, res_a∘emb_c)).

(c) A chart is *sound* if each of its declarations is legal and has argument using the chart. "Eventually along charts" is along the image of atTop on the sound charts ordered by inclusion: P holds for every sound c containing some sound c₀. "Eventually along charts within s", for a set s of roots, is the same on the sound charts whose roots lie in s. A function f on Ω is *supported* on a set s of roots if f uses a sound chart whose roots lie in s. A test is *based* on s if the signal of each of its reads is supported on s, and *scoped* in a set u of spots if the signal of each read uses u. *Enabled(k, f)* holds when f : Ω → Arg_k is supported on the set of all roots and the declaration of every first name of f is legal.

**Statement.**

(i) ∅ and every chart of roots are sound; so are unions and intersections of sound charts, and c ∪ {a} for a sound c and a legal a with arg_a using c. A nonempty sound chart contains a root, and sound charts whose roots lie in disjoint sets are disjoint.

(ii) Both filters are proper. f is supported on s if and only if, eventually along charts within s, f uses c. Support grows with s, holds for constants and for the root symbols of s, passes to functions, pairs and finite products, and gives f a finite range. T is based on s if and only if, eventually along charts within s, T is scoped in c. Based tests and scoped tests are closed under sums, retiming, solid and passage to smaller tests (S ≤ T); the pull-back of any test along a map supported on s (using u) is based on s (scoped in u).

(iii) If arg_a is supported on s and a is legal, then eventually along charts within s, a ∈ c; and pad_a is supported on s. If f is supported on s and Enabled(k, f), then split_k(f) is supported on s; and for a first name b of level n of an enabled f, (n, k, b) ∈ c eventually along charts.

Route (T1).
- (i) Intersections by 1.1(iii). A declaration of least level in a sound chart has argument using spots of lower level of the chart; if the chart has no root there are none, and the argument would be constant, against legality. Disjointness: the intersection is sound and contains no root.
- (ii) The sound charts are directed by union, so the image of atTop is proper. A read that T can make is determined by reads of T (PressureLawsAndTaggedPackets §1.6), hence uses c when T is scoped in c.
- (iii) c ∪ {a} is sound and eventually contained in the chart. For the split pad, 1.1(i)–(ii) give the first name when f is not constant, and the first clause applies to its declaration.
- The identity of slopes is PressureLawsAndTaggedPacketsPartIV §2.2 (the desk of a ready reel: its entropy, the slope here, is e(x) and ent of f is H(f), the cold price under send(1, f)).

*Needs:* §1.1; PressureLawsAndTaggedPackets §§1.6 and 1.7; PressureLawsAndTaggedPacketsPartIV §2.2; Mathlib `Filter.atTop`, `Filter.map`.

Locators: OAI26lib LX/Support.lean (Chart, Chart.ctx, Chart.read, Chart.emb, rate, ht, Root.e, Spot.e, Key.e, Key.Legal, Chart.Sound, charts, Chart.Within, On, Based, Scoped), LX/Canvas.lean (emb_at, sound_empty, Sound.union, Sound.inter, Sound.root_of_nonempty, Sound.disjoint, Sound.insert_key, roots, sound_roots, canvas, eventually_canvas, On.iff_canvas, On.finite_range, Scoped.pull, Based.pull, Based.iff_canvas, Scoped.down, Based.down), LX/Split.lean (On.key_canvas, On.pad, Enabled, On.split, Enabled.key_charts), LX/Stamp.lean (stamp_mono, solid_mono); for the identity of slopes DT/Kit.lean (Kit.H_eq, Kit.e_eq). Proved in the collection's Lean development.

*Status:* definitions; (i)–(iii) T1; the identity of slopes in (a) cited from PressureLawsAndTaggedPacketsPartIV §2.2.

**Checks.**

- *A declaration alone is never sound.* For a declaration a = (n, k, b), the chart {a} is sound only if arg_a uses {a}; arg_a uses only spots of level ≤ n, so it would use ∅ and be constant, against legality. So a nonempty sound chart contains a root, as (i) says.
- *Finite use is not support.* Let a be a declaration that is not legal, with #Pad_k ≥ 2. pad_a uses the finite chart {a}; but a chart c that pad_a uses contains a (two points differing only at a have different pads), and a sound chart contains no illegal declaration, so pad_a is supported on no set of roots.

### Examples

The constant names (1.1); the empty chart, a chart of roots and a chart of one illegal declaration (1.2).

### Dependencies

1.1 needs PressureLawsAndTaggedPackets §1.1, PressureLawsAndTaggedPacketsPartII §1.3 and PressureLawsAndTaggedPacketsPartIV §2.2. 1.2 needs 1.1, PressureLawsAndTaggedPackets §§1.6 and 1.7 and PressureLawsAndTaggedPacketsPartIV §2.2.

## Layer 2: chart prices

This layer prices tests on charts: the mixing convexity of the cost of every kit with its consequences, the stitch inequality, raw chart prices in the units D and Z with their laws, and the extended increment, which is additive on disjoint charts and does not change when the chart grows.

### 2.3 Mixing convexity of a kit; the stitch inequality

Let c be a context of the flow of the setup of a kit and v a mode; Q = Q_c. The definition of stitching in (d) and its closure laws are stated for tests on any type and at any ports: 2.4(c) and 3.6(ii) apply them to tests on Ω.

(a) T is an *s-mixture* of X and Y if (X, Y, T) is a sum of triples (R shifted by a, R shifted by b, R shifted by (1 − s)a + sb), R a test and a, b real, each triple with its own R, a and b. For s ∈ [0, 1], an s-mixture T of X and Y and starts g, h (families of reals on the desks of c, unrelated to the shifts): Q(v, (1 − s)g + sh, T) ≤ (1 − s)Q(v, g, X) + sQ(v, h, Y).

(b) For a test T and starts b, x ↦ Q(v, x·b, x∗T) is convex, hence continuous, on ℝ.

(c) For an exact test Y and starts b: Q(cold, w·b, w∗Y) = w·Q(cold, b, Y) for w ≥ 0 (cold scaling), and Q(v, w·b, w∗Y)/w → Q(cold, b, Y) as w → ∞, at every mode v (cold limit). These are the last two clauses of Probing (PressureLawsAndTaggedPackets §2.2), here for every kit: no estate and no world rules are assumed.

(d) Let Ω be any type and P, P′ any ports. For a test X on Ω at P and a test Y on Ω at P′, the tests *stitched from* X and Y form the least class of tests on Ω at P that contains the one-read test {(d + e, ℓ, f)} whenever X can read (d, ℓ, f) and exact(e, f) ≤ Y, the read (d, ℓ, f) being of either kind (ℓ a probe label, or ℓ the exact kind, when the read is exact(d, f) and the one-read test is exact(d + e, f)), contains 0, and is closed under sums and under passage to smaller tests. Stitching passes to larger X and Y, to pull-backs along any map Ω′ → Ω, to shifts (by d on X, e on Y and d + e on T), to dilations r∗ for r ≥ 0 and to sums of pairs; and (a + b)∗T is stitched from a∗T and the exact test b∗solid(T) for every test T at P and all reals a, b. (*Stitch inequality.*) For Ω = c.Ω, a test X at v and an exact test Y, if T is stitched from X and Y, then Q(v, g + h, T) ≤ Q(v, g, X) + Q(cold, h, Y) for all starts g, h.

Route.
- (a) (T2). Q(v, s, T) is the lab's price at v of the rig of c at s, the product of the desks' reels placed at s (PressureLawsAndTaggedPacketsPartIV §2.2; DT/Kit.lean, Kit.setup). That price is the mount of the reel at a low anchor less the reel's price at v of the empty configuration (DT/Run.lean, Lab.pay), the mount being the limit along the horizon of the lab's cost of the reel's shot with the port recorded at the anchor and the configuration and the tape of probes of T installed, less the shot's charge (DT/Mount.lean, raw, mount). The steps (LX/Mix.lean): an s-mixture of tests gives s-mixtures of their tapes and of their configurations (Mix.tape, manifest_mix); the rigs at the starts g, h and (1 − s)g + sh form a blend, with equal ports and, at every clock ≥ 0, configurations in s-mixture and charges mixing linearly (DT/Blend.lean); the lab's convexity law, a field of the structure of labs (PressureLawsAndTaggedPacketsPartIV §2.2, the law convex; DT/Lab.lean, Lab), gives the inequality at each clock (meter_mix); it passes to the limit along the horizon (mount_mix) and, the three rigs having the same price of the empty configuration (DT/Kit.lean), to the lab's prices (pay_mix) and to Q (Q_mix).
- (b) (T1). x∗T, y∗T and ((1 − s)x + sy)∗T form an s-mixture (each read at depth t is R shifted by xt, yt and ((1 − s)x + sy)t, R the read at depth 0); then (a) at the starts x·b, y·b, and Mathlib `ConvexOn.continuousOn` on the open set ℝ.
- (c) (T2). The cost of an exact test is, at cold, the cold price, and at a finite place v the price at v less the price at v of the empty configuration, of the configuration of the test on the rig of c (DT/Kit.lean). The rig at starts w·b is the w-fold scaling of the rig at b, every ready reel being homogeneous (DT/Current.lean); the configuration of w∗Y is the w-fold scaling of that of Y (w ≥ 0); and the cold price of a scaled roll at a scaled configuration is w times the cold price (DT/Roll.lean): this is the cold scaling (DT/Current.lean, cold_scale). For a roll, the price at v and the cold price of a good configuration differ by at most a fixed multiple of the fees of its trial at clock 0 (DT/Roll.lean, Roll.upper, Roll.lower), and these fees are the same for the scaled roll (DT/Roll.lean); applied to the configuration of Y and to the empty configuration, whose cold price on a roll is 0 (PressureLawsAndTaggedPacketsPartIV §2.2, prices of rolls), and divided by w, this gives the limit at v (DT/Current.lean, cold_limit). At cold the limit is the scaling.
- (d) (T1 given (a) and (c)). For w > 1 and p = 1 − 1/w, induction on stitching gives A ≤ (1/p)∗X, B ≤ w∗Y and D′ ≥ T with D′ a 1/w-mixture of A and B: a read (d + e, ℓ, f) comes from (d/p, ℓ, f) and (we, ℓ, f), the second determined by exact(we, f) ≤ w∗Y, and (1 − 1/w)(d/p) + (1/w)(we) = d + e. By the flow law mono (PressureLawsAndTaggedPackets §1.8) and (a) at the starts g/p and wh: Q(v, g + h, T) ≤ p·Q(v, g/p, (1/p)∗X) + Q(v, wh, w∗Y)/w. Let w → ∞, with (b) at x = 1 for the first term and (c) for the second. The closure laws of stitching are inductions on the stitching.

The inequality (d) has the shape of the recession inequality φ(x + y) ≤ φ(x) + lim_t φ(ty)/t of a finite convex function (ConvexAnalysisAndDuality §2.4); here the convex function is the cost of (a) on matched reads and the slope at infinity is replaced by the cold cost through (c), so the two-point argument is written out and the route does not use that section.

*Needs:* PressureLawsAndTaggedPackets §§1.6, 1.7, 1.8 and 2.2; PressureLawsAndTaggedPacketsPartII §§1.2 and 1.3; PressureLawsAndTaggedPacketsPartIV §§1.1, 2.2 and 2.3; Mathlib `ConvexOn.continuousOn`.

Locators: OAI26lib LX/Mix.lean (Mix, Mix.refl, mix_dil, Mix.tape, manifest_mix, meter_mix, mount_mix, pay_mix, Q_mix, continuous_dil, mix_stitch, limit_widen, Q_stitch), LX/Stitch.lean (Stitch, Stitch.up, Stitch.pull, Stitch.shift, Stitch.sum, Stitch.left, Stitch.keep), LX/Stamp.lean (Stitch.dil, Stitch.pair, Stitch.parallel, stitch_dil, stitch_widen_dil); for (a) and (c) DT/Lab.lean (Lab), DT/Mount.lean (raw, mount), DT/Blend.lean, DT/Run.lean (Lab.pay), DT/Kit.lean (Kit.setup, the rig and its base price), DT/Roll.lean (Roll.upper, Roll.lower, the scaled roll), DT/Current.lean (cold_scale, cold_limit). (a)–(d) are proved in the collection's Lean development for every kit.

*Status:* (a), (c) T2; (b), (d) T1 given (a) and (c), the route of (b) using (a) alone.

**Checks.**

- *Convexity in one depth at cold.* For a context c and f on c.Ω, d ↦ Q(cold, 0, exact(d, f)) equals max(d, 0)·ent_c(f): for d ≤ 0 the read lies below reveals(0), so the cost is 0 (PressureLawsAndTaggedPacketsPartIV §1.1(a)); for d ≥ 0 the cold scaling (c) gives d·Q(cold, 0, exact(1, f)) = d·ent_c(f). This function is convex, as (a) requires of the s-mixtures exact(x, f), exact(y, f), exact((1 − s)x + sy, f).
- *The stitch inequality is sharp on one read at cold.* For d, e ≥ 0, exact(d + e, f) is stitched from exact(d, f) and exact(e, f), and at cold with starts 0 both sides of (d) equal (d + e)·ent_c(f) by the previous Check.

### 2.4 Raw prices on a chart

For a chart c, a mode v, a start u (or starts s on spots) and a test T at v on Ω: q_c(v, u, T) = Q_ctx(c)(v, (D·u), (D∗T)∘emb_c)/Z, and q_c(v, s, T) is the same with the start D·s(p) at the desk of p. For f on Ω, e_c(f) = ent_ctx(c)(f∘emb_c)·D/Z.

**Statement.**

(a) q_c(v, u, 0) = 0, and T ≤ X gives q_c(v, u, T) ≤ q_c(v, u, X).

(b) For exact T and r ≥ 0, q_c(cold, ru, r∗T) = r·q_c(cold, u, T).

(c) If T is stitched from X and an exact Y, then q_c(v, u + b, T) ≤ q_c(v, u, X) + q_c(cold, b, Y).

(d) d ↦ q_c(v, u, T + exact(d, f)) is convex on ℝ.

(e) For u ≤ d: q_c(v, u, T + exact(d, f)) ≤ q_c(v, u, T) + (d − u)·e_c(f).

(f) If u < d ≤ z, e_c(f) ≤ r and q_c(v, u, T) + (d − u)r ≤ q_c(v, u, T + exact(d, f)), then q_c(v, u, T + exact(z, f)) = q_c(v, u, T) + (z − u)r.

(g) (Ready identity.) If u ≤ s(p) for all p ∈ c, then q_c(v, u, T + Σ_(p∈c) exact(s(p), sym_p)) = q_c(v, s, T) + Σ_(p∈c) (s(p) − u)·e(p). In particular q_({p})(v, u, exact(d, sym_p)) = (d − u)·e(p) for u ≤ d.

(h) A *renaming* of a context c to a context d of a flow is a bijection κ of their index sets with desk_c(i) = desk_d(κ(i)) for all i; it induces the bijection ρ : c.Ω → d.Ω with (ρx)_κ(i) = x_i, and a renaming named by one letter (j below, ρ_c in 5.12(b)) is applied to symbols through this bijection. For disjoint charts c, d, the bijection c ⊔ d → c ∪ d of spots is a renaming j of ctx(c) × ctx(d) to ctx(c ∪ d), and read_c∘emb_(c∪d)∘j = pr₁ and read_d∘emb_(c∪d)∘j = pr₂; hence (f∘emb_(c∪d))∘j = (f∘emb_c)∘pr₁ for f using c. For disjoint charts c, d and tests X, Y scoped in c, d: q_(c∪d)(v, s, X + Y) = q_c(v, s, X) + q_d(v, s, Y). If c ⊆ d and T is scoped in c, then q_d(v, u, T) = q_c(v, u, T). If p ∉ c, T is scoped in c and u ≤ b, then q_(c∪{p})(v, u, T + exact(b, sym_p)) = q_c(v, u, T) + (b − u)·e(p).

Route (T1 given the identity of slopes of 1.2(a) and 2.3(a), (c)).
- (a) The flow laws empty and mono (PressureLawsAndTaggedPackets §1.8).
- (b) The cold scaling of 2.3(c) with w = r, at the starts Du and the test (D∗T)∘emb_c.
- (c) 2.3(d) at the starts Du and Db, after dilation by D and pull-back along emb_c.
- (d) 2.3(a): T + exact(x, f), T + exact(y, f) and T + exact((1 − s)x + sy, f) form an s-mixture.
- (e) PressureLawsAndTaggedPacketsPartIV §1.1(d), third clause, for exact(Dd, f∘emb_c) with x = D(d − u): shifted by −x it is the exact read at the common start Du, which lies below reveals(Du) (FL/Motion.lean, Q_growth); divide by Z.
- (f) "≤" is (e). For z = d, "≥" is the hypothesis. For z > d let φ(x) = q_c(v, u, T + exact(x, f)): φ(u) ≤ q_c(v, u, T) by (e), so (φ(d) − φ(u))/(d − u) ≥ r; the slope on [d, z] is at least that (Mathlib `ConvexOn.slope_mono_adjacent`, with (d)); so φ(z) ≥ φ(d) + (z − d)r ≥ q_c(v, u, T) + (z − u)r.
- (g) The flow law ready (PressureLawsAndTaggedPackets §1.8) from the starts Du to Ds(p): the reads exact(D·s(p), sym_p∘emb_c), p ∈ c, are the reveals of ctx(c) at the starts D·s, and the slope of the desk of a station is the station's slope (identity of slopes, 1.2(a)); divide by Z.
- (h) j is a renaming because a spot has the desk of its station in ctx(c), ctx(d) and ctx(c ∪ d). The two identities hold coordinate by coordinate: emb_(c∪d)(jx) has at p ∈ c the symbol of pr₁(x) at p and at p ∈ d that of pr₂(x). So a test scoped in c, pulled back along emb_(c∪d)∘j, is its pull-back along emb_c and the first projection (f∘emb_c∘read_c = f for f using c); the flow laws reindex and prod give additivity. Then d = c ∪ (d ∖ c) with Y = 0 gives the second identity, and {p} with (g) the third.

*Needs:* §§1.1, 1.2 and 2.3; PressureLawsAndTaggedPackets §1.8; PressureLawsAndTaggedPacketsPartIV §1.1; Mathlib `ConvexOn.slope_mono_adjacent`.

Locators: OAI26lib LX/Price.lean (Chart.q), LX/Raw.lean (Spot.rate_eq, q_zero, mono, dil, stitch, Chart.e, convex, cap, saturated, atQ, ready, single_price), LX/Join.lean (sumUnion, join, join_fst, join_snd, pull_join_fst, pull_join_snd, starts_join, union_atQ, union_q, insert_q, Chart.q_sub), LX/Rename.lean (Rename, send, reindex, iso), FL/Motion.lean (Q_growth); proved in the collection's Lean development.

*Status:* T1 given the identity of slopes (1.2(a), cited) and 2.3(a), (c).

**Checks.**

- *The empty chart.* For c = ∅ the context has no desk, q_∅(v, u, T) does not depend on u, and (g) reads q_∅(v, u, T) = q_∅(v, s, T).
- *The ready identity needs u ≤ d.* At one spot p with e(p) > 0, start u = 1 and depth d = 0, the read exact(0, sym_p) lies below the reveals at the start, so q_({p})(v, 1, exact(0, sym_p)) = 0, a test below the reveals costing nothing (PressureLawsAndTaggedPacketsPartIV §1.1(a)); the formula of (g) read without u ≤ d would give (0 − 1)·e(p) < 0, for instance −log 2 ≈ −0.693147 at e(p) = log 2.
- *Units.* For a station d of slope log 2 and D = 2, Z = 4, (g) at u = 0, d = 1 gives q_({p})(v, 0, exact(1, sym_p)) = e(p) = Q(v, 0, exact(2, ·))/4 = 2·(log 2)/4 ≈ 0.346574, which is rate(d) = e(d)·D/Z; the variant e(d)·Z/D would give 2 log 2 ≈ 1.386294.

### 2.5 Leads, taxes, the extended increment and neutrality

For reals w, z: the *lead* of a root r is exact(−w, sym_r), and of a declaration a is exact(z, res_a); the *tax* of r is w·e(r), and of a is (z + 2w)·e(a); lead_c(w, z) and tax_c(w, z) are the sums over the spots of c. The *extended increment* is inc_c(v, w, z, T) = q_c(v, −2w, lead_c(w, z) + T) − tax_c(w, z).

**Statement.**

(a) For a sound chart c, lead_c is scoped in c. For disjoint sound charts c, d and tests X, Y scoped in c, d: inc_(c∪d)(v, w, z, X + Y) = inc_c(v, w, z, X) + inc_d(v, w, z, Y).

(b) (Neutrality.) If c ⊆ d are sound, w > 0, −w ≤ z and T is scoped in c, then inc_d(v, w, z, T) = inc_c(v, w, z, T).

Route (T1).
- (a) 2.4(h).
- (b) Call X *free over* B (on c, at start u) if q_c(v, u, T + X) ≤ q_c(v, u, T) for every T ≥ B. Directly: X ≤ B is free; freeness passes to larger B and smaller X; sums of free tests are free; X free over B and Y free over B + X give Y free over B; if f uses d and each exact(b, sym_p), p ∈ d, is free, so is exact(b, f); for c sound and a ∈ c, if exact(b, arg_a) and exact(b, res_a) are free, so is exact(b, pad_a) (legality, recovery).
- *Floor.* For sound d ⊆ c, c sound and −w ≤ z, every exact(−w, sym_p), p ∈ d, is free over lead_d(w, z), by induction on the level: exact(−w, res_a) ≤ exact(z, res_a), a read of the lead, and the argument uses lower spots of d.
- *One spot.* Let p ∉ c with c and c ∪ {p} sound, w > 0, −w ≤ z, T scoped in c and lead_c ≤ T. For a root, 2.4(h) with b = −w gives q_(c∪{p})(v, −2w, T + lead_p) = q_c(v, −2w, T) + tax_p. For a declaration a, with d = c ∪ {a} and all starts −2w: 2.4(h) gives q_d(T + exact(−w, pad_a)) = q_c(T) + w·e(a) and q_d(T) = q_c(T); the pad at −w is free over T + exact(−w, res_a) (its argument uses c; floor), so q_d(T) + w·e(a) ≤ q_d(T + exact(−w, res_a)); capacity gives e_d(res_a) ≤ e(a); 2.4(f) with u = −2w < −w ≤ z and r = e(a) gives q_d(T + exact(z, res_a)) = q_c(T) + (z + 2w)·e(a). Hence inc_(c∪{p}) = inc_c on T.
- Induction on #(d ∖ c), adding a spot of least level of d ∖ c: its argument uses spots of d of lower level, all in c.

*Needs:* §§1.2 and 2.4.

Locators: OAI26lib LX/Price.lean (Spot.lead, Spot.tax, Chart.lead, Chart.tax, Chart.inc), LX/Neutral.lean (Sound.lead, union_inc, part, Gift with le, up, down, bind, add, sum, uses, pad, floorSpot, insert_q_lead, insert_inc, inc_sub); proved in the collection's Lean development.

*Status:* T1.

**Checks.**

- *The empty test on a root chart.* For the chart {r} of one root and w ≥ 0, 2.4(g) from −2w to −w gives q_({r})(v, −2w, exact(−w, sym_r)) = w·e(r), so inc_({r})(v, w, z, 0) = w·e(r) − w·e(r) = 0, equal to inc_∅(v, w, z, 0) = 0 as (b) asserts for ∅ ⊆ {r}. A tax of 2w·e(r) for a root would give −w·e(r) instead, for instance −log 2 ≈ −0.693147 at w = 1 and e(r) = log 2, and break (b).

### Examples

The convex function max(d, 0)·ent(f) of one depth at cold (2.3); the empty chart and the one-spot chart at the start 1 (2.4); the empty test on a chart of one root (2.5).

### Dependencies

2.3 needs PressureLawsAndTaggedPackets §§1.6, 1.7, 1.8 and 2.2, PressureLawsAndTaggedPacketsPartII §§1.2 and 1.3, and PressureLawsAndTaggedPacketsPartIV §§1.1, 2.2 and 2.3. 2.4 needs 1.1, 1.2, 2.3, PressureLawsAndTaggedPackets §1.8 and PressureLawsAndTaggedPacketsPartIV §1.1. 2.5 needs 1.2 and 2.4.

## Layer 3: traces and test values

This layer defines clocks and the iterated filters fast(n), traces with their rows, fees and earnings, and the bill of a test; proves that bills of valid tests converge to test values, which bound them from below at every clock; and develops the order calculus by which free reads, Lipschitz rules and declarations become comparisons of test values.

### 3.6 Clocks, traces and bills

(a) Clocks are maps κ : ℕ → ℝ (PressureLawsAndTaggedPacketsPartIV §2.2), and cons(d, κ) = (d, κ(0), κ(1), …). fast(0) is the top filter ⊤ on clocks, in which P holds eventually exactly when it holds for every clock; P holds eventually in fast(n + 1) if and only if, for all large d, P(cons(d, ·)) holds eventually in fast(n). So "eventually in fast(n)" means: for all large κ(0), for all large κ(1) (depending on κ(0)), …, for all large κ(n − 1), for all later coordinates; κ(n − 1) goes to infinity first.

Statement: the horizon (PressureLawsAndTaggedPacketsPartIV §2.2) is finer than fast(n), so fast(n) is proper; κ(i) → ∞ along fast(n) for i < n; κ ↦ κ − y and κ ↦ rκ (r > 0) map fast(n) to itself; and if, for all large d, F(cons(d, ·)) → g(d) along fast(n) and g(d) → a, then F → a along fast(n + 1).

(b) A *row* is a pair (an exact test, a real fee). A *trace* τ is a finite set roots(τ) of roots, a list of rows r_0 (the newest), …, r_(m−1), and earnings earned : finite places → ℝ. start(s) = (s, no row, 0); τ + s adds the roots s. At a clock κ: frozen(κ) = Σ_j κ(j)∗taps(r_j), taps(r_j) being the test of r_j; w(κ) = κ(m); z(κ) = κ(m + 1); fee(κ) = w(κ)·Σ_(r∈roots(τ)) e(r) + Σ_j κ(j)·fee(r_j); credit(cold) = 0 and credit(v) = earned(v). The *bill* of a test T at v on a chart c is bill(c, v, T, κ) = inc_c(v, w(κ), z(κ), frozen(κ) + T) − fee(κ) + credit(v), and far(τ) = fast(m + 2).

**Statement.**

(i) bill(c, v, T, κ) = q_c(v, −2w(κ), prolog_c(κ) + T) − offset_c(κ) + credit(v), with prolog = lead_c(w(κ), z(κ)) + frozen(κ) and offset = tax_c + fee. −2w and offset are linear in the first m + 2 coordinates of κ, and prolog is a sum of exact reads at depths linear in them.

(ii) If T is stitched from X and an exact Y, then bill(c, v, T, κ + y) ≤ bill(c, v, X, κ) + bill(c, cold, Y, y).

(iii) For exact T and r ≥ 0, bill(c, cold, r∗T, rκ) = r·bill(c, cold, T, κ).

(iv) T ≤ U gives bill(c, v, T, κ) ≤ bill(c, v, U, κ).

(v) Along far(τ), w and z tend to ∞, and eventually w > 0 and −w ≤ z.

Route (T1).
- (a) Induction on n with Mathlib filters (`Filter.bind`, `Filter.atTop`); the horizon is fixed by prepending a scale drawn along an ultrafilter finer than atTop (PressureLawsAndTaggedPacketsPartIV §2.2), so every set of fast(n + 1) lies in the horizon once the sets of fast(n) do.
- (i) Unfolding.
- (ii) prolog(κ + y) is stitched from prolog(κ) and prolog(y), each read being exact(λ(κ) + λ(y), g) with λ linear (3.6(i)), stitched from exact(λ(κ), g) and exact(λ(y), g) by the generator of the exact kind of 2.3(d); add the pair (X, Y) and apply 2.4(c) at the starts −2w(κ) and −2w(y); the offsets are additive, and credit(cold) = 0.
- (iii) Linearity and 2.4(b).
- (iv) 2.4(a).
- (v) (a).

*Needs:* §§2.3, 2.4 and 2.5; PressureLawsAndTaggedPacketsPartIV §2.2; Mathlib `Filter.bind`, `Filter.atTop`.

Locators: OAI26lib LX/Price.lean (fast, Row, Trace, tapsAt, feesAt, Trace.start, Trace.enlarge, Trace.w, Trace.z, Trace.frozen, Trace.fee, Trace.credit, Trace.bill, Trace.far), LX/Fast.lean (fast.succ, fast.horizon_le, fast.coord, fast.sub, fast.smul, fast.limit_succ, far_w, far_z, far_pos), LX/Prefix.lean (Linear, Script, origin, prolog, offset, bill_eq, bill_cold, bill_stitch, bill_dil, bill_mono), DT/Clock.lean (Clock, horizon); proved in the collection's Lean development.

*Status:* definitions; (a), (i)–(v) T1.

**Checks.**

- *Which scale goes first.* {κ : κ(0) ≤ κ(1)} holds eventually in fast(2): for every κ(0), every κ(1) ≥ κ(0) qualifies. {κ : κ(1) ≤ κ(0)} does not: for large κ(0) it would need κ(1) ≤ κ(0) for all large κ(1). Along far(τ) likewise z(κ) ≥ w(κ)² eventually, since z = κ(m + 1) is chosen after w = κ(m); the reverse order of scales would make w/z, not z/w, tend to ∞.

### 3.7 Limits, test values, valid tests and feet

Let τ be a trace with m rows.

Definitions. *Limit(v, T, a)*: eventually along charts, bill(c, v, T, ·) → a along far(τ). The *test value* q_τ(v, T) is an a with Limit(v, T, a) when one exists (unique by (a)), and is unspecified otherwise; p_τ = q_τ(cold, ·). τ is *supported* if every row's test is based on roots(τ). T is *valid* at v if τ is supported, T is based on roots(τ), Limit(v, T@0, 0) and Limit(cold, solid(T)@0, 0). An exact X is a *foot* if τ is supported, X is based on roots(τ) and Limit(v, X@0, 0) at every mode v. τ *holds on* c if c is sound and every row's test is scoped in c.

**Statement.**

(a) If τ is supported, then eventually along charts (within any s ⊇ roots(τ)) τ holds on c. If τ holds on c and T is scoped in c, then eventually along charts d, bill(d, v, T, ·) and bill(c, v, T, ·) agree eventually along far(τ); so Limit(v, T, a) holds if and only if bill(c, v, T, ·) → a. Limits are unique, and Limit(v, T, a) gives q_τ(v, T) = a.

(b) (Convergence.) If T is valid at v, τ holds on c and T is scoped in c, then bill(c, v, T, ·) → q_τ(v, T) along far(τ), and q_τ(v, T) ≤ bill(c, v, T, κ) for every clock κ; so Limit(v, T, q_τ(v, T)).

(c) Validity and feet survive every retiming of depths, and q_τ(v, T@0) = 0 for valid T; a foot is valid at every mode.

(d) (Homogeneity.) For an exact X valid at cold and r ≥ 0, p_τ(r∗X) = r·p_τ(X).

Route (T1).
- (a) 2.5(b) applies by 3.6(v), the frozen reads being scoped in c.
- (b) Let β = bill(c, cold, (−1)∗solid(T), 0). T@0 is stitched from T and (−1)∗solid(T) (a read (d, ℓ, f) of T with exact(−d, f)), so bill(c, v, T@0, κ) ≤ bill(c, v, T, κ) + β by 3.6(ii); as bill(T@0, ·) → 0, eventually bill(T, κ) ≥ −1 − β. T is stitched from T and solid(T)@0, so bill(T, y + (κ − y)) ≤ bill(T, y) + bill(cold, solid(T)@0, κ − y), whose last term tends to 0 (κ − y → far(τ), 3.6(a)): bill(T, y) < a gives eventually bill(T, κ) < a. A real function on a properly filtered set that is eventually bounded below and has that property is bounded below by its infimum everywhere and tends to it.
- (c) The limits in the definitions concern T@0 and solid(T)@0, which retiming does not change.
- (d) r = 0 by (c); r > 0 by 3.6(iii) and rκ → far(τ) (3.6(a)).

*Needs:* §§1.2, 2.3, 2.5 and 3.6.

Locators: OAI26lib LX/Price.lean (Trace.Limit, Trace.q, Trace.p, Trace.Supported, Trace.Valid, Trace.Good), LX/Limit.lean (Holds, Holds.frozen, Supported.canvas, Supported.charts, Holds.bill_stable, Holds.limit_iff, Limit.unique, Limit.q_eq, converge_bill, Valid.limit, Valid.tendsto, Valid.le_bill, Valid.retime, Valid.at_zero, Valid.scale, Good.valid, Good.retime, Good.at_zero, Good.scale); proved in the collection's Lean development.

*Status:* definitions; (a)–(d) T1.

**Checks.**

- *The all-roots foot of a start trace.* roots(s, d) is a foot of start(s) with value d·Σ_(r∈s) e(r) at every mode (4.9(b), a later section that rests on this one); at d = 0 this is 0, as (c) asks of a foot at depth 0, and p(roots(s, d)) = d·p(roots(s, 1)) for d ≥ 0, as (d) asks.

### 3.8 The order calculus

Let τ be a trace and v a mode.

Definitions. *Bid(v, T, x)*: for every b > x, eventually along charts, eventually along far(τ), bill(c, v, T, κ) ≤ b. *Discount(v, X, Y, φ)*: for every δ > φ, eventually along charts, eventually along far(τ), for every test T, bill(c, v, X + T, κ) ≤ bill(c, v, Y + T, κ) + δ. For exact A, B: A *may be appended* to B at fee φ if Discount(v, B + A, B, φ) at every mode v; A is *known from* B if A is based on every s ⊇ roots(τ) on which B is based and Discount(v, A@d + B@d, B@d, 0) for all d and v; f is *live* at B if exact(0, f) is known from B.

**Statement.**

(a) A valid T has Bid(v, T, q_τ(v, T)); a foot A has Bid(cold, A, p_τ(A)). Bids grow with x and pass to smaller tests. Bid(v, T, x) with T valid gives q_τ(v, T) ≤ x. Bid(v, X, x), Bid(cold, A, y) and T stitched from X and A give Bid(v, T, x + y). Bid(v, X, x) and Discount(v, Y, X, y) give Bid(v, Y, x + y). Bid(v, T, x), A appendable to B at fee y and B ≤ T give Bid(v, T + A, x + y).

(b) Discounts grow with φ; X ≤ Y gives Discount(v, X, Y, 0); fees add under composition; Discount passes to smaller X, to larger Y, to adding a test to both sides, and to sums over a common Y (fees adding); for valid X, Y, Discount(v, X, Y, φ) gives q_τ(v, X) ≤ q_τ(v, Y) + φ. If Limit(v, Y, a), τ is supported, X is based on roots(τ), Discount(v, X, Y, 0) and Discount(v, Y, X, 0), then Limit(v, X, a).

(c) Appending passes to smaller A, larger B and larger fee; A ≤ B may be appended at fee 0; A at x to B and B at y to C give A to C at x + y; A at x to B and C at y to B + A give C to B at x + y; A to C at x and B to C at y give A + B to C at x + y, and likewise for finite sums.

(d) If A is known from B, then A@d may be appended to B@d at fee 0 for every d. A@0 ≤ B@0 implies that A is known from B. "Known from" is reflexive and transitive, closed under sums and finite sums on the left, passes to smaller A and to larger B, depends on A and B only through A@0 and B@0, and preserves basing on roots(τ). If f is live at B: exact(d, f) is known from B for every d; functions of f, and pairs and finite tuples of signals live at B, are live at B; T∘f is known from B for every exact test T on the target of f; and f is supported on roots(τ) when B is based on roots(τ).

(e) If A is a foot: B is a foot when each of A, B is known from the other; A + B is a foot when B is known from A; A + exact(d, f) is a foot for f live at A; if solid(X) is known from A, then A + X is valid at v, and so is X when moreover A@0 ≤ X@0 or, more generally, when A is known from solid(X) and Discount(v, A@0, X@0, 0); in particular A + T∘f is valid at v for f live at A and every test T at v on the target of f. For X valid at v: solid(X) is valid at cold; Y is valid when Y@0 and X@0 are each ≤ the other, with q_τ(v, Y) = q_τ(v, X) when X ≤ Y ≤ X; X + Y is valid when solid(Y) is known from some A with A@0 ≤ X@0; if X is stitched from Y and A, with Y valid at v and A valid at cold, then q_τ(v, X) ≤ q_τ(v, Y) + p_τ(A); and for valid X ≤ Y, q_τ(v, X) ≤ q_τ(v, Y).

(f) If eventually along charts, eventually along far(τ), q_c(v, −2w(κ), T + X) ≤ q_c(v, −2w(κ), T + Y) + x for all T ≥ prolog_c(κ), then Discount(v, X, Y, x); if eventually X ≤ prolog_c(κ) + Y, then Discount(v, X, Y, 0); if eventually along charts q_c(v, u, T + A) ≤ q_c(v, u, T + B) + x for all v, u and T, then A may be appended to B at fee x. (*Lipschitz.*) If eventually along charts e_c(f) ≤ x, and a ≤ b, then exact(b, f) may be appended to exact(a, f) at fee (b − a)x. If eventually along charts a ∈ c, then exact(d, pad_a) may be appended to exact(d, arg_a) at fee 0. (*Declarations.*) If Enabled(k, f): exact(d, split_k(f)) may be appended to exact(d, f) at fee 0; split_k(f) is live at exact(0, f); exact(d, res_k(f, split_k(f))) may be appended to 0 at fee 0; and f live at A gives split_k(f) live at A.

Route (T1).
- (a) The bound: compare with the limit of 3.7(b). The stitch: given b > x + y take b₁ > x and b₂ > y with b₁ + b₂ ≤ b, and the clock κ = κ/2 + κ/2 in 3.6(ii) (κ ↦ κ/2 maps far(τ) to itself, 3.6(a)). The discount: the test 0 in the definition of Discount.
- (b)–(d) Unfold the definitions, splitting δ for compositions; the transfer of limits by ε/2.
- (e) The limit clauses transfer by (b), the basing by (d).
- (f) The first two clauses by 3.6(i), the third through them. Lipschitz: PressureLawsAndTaggedPacketsPartIV §1.1(d), second clause, for exact(Da, f∘emb_c) and x = D(b − a), divided by Z (FL/Motion.lean). The pad: eventually z(κ) ≥ d, so exact(d, res_a) ≤ exact(z, res_a) ≤ prolog_c(κ), and the pad at d is free over T + exact(d, arg_a) (2.5, recovery). Declarations: a constant f has a constant split pad; otherwise 1.2(iii) and the pad clause, the residual at d lying below the prolog eventually.

*Needs:* §§1.1, 1.2, 2.3, 2.4, 2.5, 3.6 and 3.7; PressureLawsAndTaggedPacketsPartIV §1.1.

Locators: OAI26lib LX/Price.lean (Trace.Discount, Trace.Knows, Trace.Live), LX/Tap.lean (tap, Trace.May), LX/Bid.lean (Bid, Valid.bid, Good.bid, the lemmas on bids, discounts and appending: mono, bound, cold, down, stitch, discount, le, trans, up, right, left, append, add, sum, of_discount, keep, bind, use, free), LX/Knowledge.lean (limit_of_eventually, Limit.discount, the lemmas on Knows and Live: refl, trans, down, up, add, sum, congr, at_depth, map, map₂, pair, pi, pull, on, transfer, sandwich, valid_add, valid_pull, solid_valid, equivalent, stitch, mono), LX/Declare.lean (Discount.of_bill, Discount.of_raw, Discount.prefetch, May.of_raw, May.prefetch, Discount.of_ctx, May.cap, may_pad, pad, live, residual, Trace.Live.split), LX/Roster.lean (Valid.q_congr, Good.p_congr); proved in the collection's Lean development.

*Status:* definitions; (a)–(f) T1.

### Examples

The sets {κ(0) ≤ κ(1)} and {κ(1) ≤ κ(0)} for fast(2) (3.6); the all-roots feet of a start trace (3.7); the depth-blind knowledge of exact(1, sym_r) from exact(0, sym_r) (4.9, Checks).

### Dependencies

3.6 needs 2.3, 2.4, 2.5 and PressureLawsAndTaggedPacketsPartIV §2.2. 3.7 needs 1.2, 2.3, 2.5 and 3.6. 3.8 needs 1.1, 1.2, 2.3, 2.4, 2.5, 3.6, 3.7 and PressureLawsAndTaggedPacketsPartIV §1.1.

## Layer 4: independent parts, steps and entropy

This layer treats start traces and their values, the extension of traces and independent parts with spectators; gaps and savings, steps with the secant bound and publication; entropy at a foot with its calculus; and disjoint sums of traces, which take steps on independent parts simultaneously and contain the start-trace statements as cases.

### 4.9 Start traces, enlarging and independent parts

(a) σ *extends* τ if roots(τ) ⊆ roots(σ) and every discount for τ is a discount for σ; then knowledge and appending persist from τ to σ. Criterion: σ extends τ if some F maps far(σ) to far(τ) with w_τ(Fκ) = w_σ(κ) and prolog_τ(c, Fκ) ≤ prolog_σ(c, κ) for all c and κ, and roots(τ) ⊆ roots(σ). τ extends start(s) when s ⊆ roots(τ); τ + s extends τ and start(s).

(b) Let R(s) be the chart of the roots of a finite set s of roots, and roots(s, d) = Σ_(r∈s) exact(d, sym_r). For w ≥ 0, inc_R(s)(v, w, z, T) = q_R(s)(v, −w, T), and bill_start(s)(c, v, T, κ) = inc_c(v, w(κ), z(κ), T) − w(κ)·Σ_(r∈s) e(r). For T scoped in R(s) and t : spots → ℝ: q_start(s)(v, Σ_(r∈s) exact(t(r), sym_r) + T) = q_R(s)(v, t, T) + Σ_(r∈s) t(r)·e(r). So q_start(s)(v, roots(s, d)) = d·Σ_(r∈s) e(r), and roots(s, d) is a foot of start(s).

(c) For every trace: an exact test scoped in R(s) is known from roots(s, d); f supported on s is live at roots(s, d); an exact test based on s is known from roots(s, d). If A is based on s and roots(s, 0) ≤ A@0, then A is a foot of start(s); a test T based on s with roots(s, 0) ≤ T@0 is valid at every v for start(s).

(d) Let roots(τ) and s be disjoint. If Limit_τ(v, X, x), Limit_start(s)(v, Y, y), τ is supported and X, Y are based on roots(τ) and s, then Limit_(τ+s)(v, X + Y, x + y). X valid for τ and Y valid for start(s) give X + Y valid for τ + s, with q_(τ+s)(v, X + Y) = q_τ(v, X) + q_start(s)(v, Y); feet A of τ and B of start(s) give the foot A + B of τ + s, with p_(τ+s)(A + B) = p_τ(A) + p_start(s)(B); an exact X is a foot if and only if it is valid at every mode; and spectators add nothing: q_(τ+s)(v, X + B@0) = q_τ(v, X) and p_(τ+s)(A + B@0) = p_τ(A).

Route (T1).
- (a) Given τ's discount at Fκ for the test T + prolog_σ(c, κ), the reads prolog_τ(Fκ) ≤ prolog_σ(κ) change no q (2.4(a)) and the origins −2w agree, so the differences of bills agree. For start(s), F is κ ↦ (κ(m), κ(m + 1), …), which maps far(τ) to fast(2), and start(s) has no frozen reads.
- (b) 2.4(g) from −2w to −w; for w ≥ −min t, 2.4(g) from −w to t: the bill on R(s) is the constant q_R(s)(v, t, T) + Σ t(r)e(r) along far, and 2.5(b) carries it to every larger sound chart.
- (c) Induction on the level over a sound chart within s carrying f: roots by the first clause, a pad live given its argument by 3.8(f) (the chart is eventually contained), arguments by 3.8(d).
- (d) For τ holding on c with the roots of c in roots(τ), a sound chart d within s and X, Y scoped in c, d: c ∩ d = ∅ (1.2(i)), and bill_(τ+s)(c ∪ d, v, X + Y, κ) = bill_τ(c, v, X, κ) + bill_start(s)(d, v, Y, (κ(m), κ(m + 1), …)) by 2.5(a) and the split of the fee; then sums of limits. Validity clause by clause; spectators since B@0 has value 0 (3.7(c)).

The additive clauses of (d) here (limits, values of valid tests and feet add, and spectators add nothing), the whole of 4.10(e) and the two equalities of 4.11(d) are also the cases σ = pad^m(start(s)) of 4.15; the clause of (d) on feet and validity at every mode concerns one trace, and the liveness clause of 4.11(d), stated for every s, keeps its own route.

*Needs:* §§1.2, 2.4, 2.5, 3.6, 3.7 and 3.8.

Locators: OAI26lib LX/Enlarge.lean (for (a) the extension of traces and its criterion: Extends, Knows.persist, May.persist, Extends.of_prolog, extends_start, extends_left, extends_right; for (d) bill_union, Limit.enlarge, Valid.enlarge, Valid.enlarge_q, good_iff, Good.enlarge, Good.enlarge_p, Valid.spectate, Good.spectate), LX/Start.lean (bill_start, start_limit, start_q, start_q_roots, price_roots, good_roots, knows_roots, live_uses, live_spot, live_on, knows_based, good_start, valid_start, roots_inc, sum_roots_e); proved in the collection's Lean development.

*Status:* definitions; (a)–(d) T1.

**Checks.**

- *The empty test is no foot of a start trace.* For s with Σ_(r∈s) e(r) > 0 and every sound chart c ⊇ R(s), (b) and 2.5(b) give bill_start(s)(c, v, 0, κ) = q_R(s)(v, −w, 0) − w·Σ e(r) = −w(κ)·Σ e(r) once w > 0 and −w ≤ z, which tends to −∞ along far: 0 has no limit, so it is neither valid nor a foot of start(s), while roots(s, 0), of value 0, is a foot.
- *Knowledge is blind to depth; appending is not.* On start({r}) with e(r) > 0, exact(1, sym_r) is known from exact(0, sym_r) (3.8(d): their depth-0 parts agree). It cannot be appended to exact(0, sym_r) at fee 0: by 3.8(a) the valid test exact(0, sym_r) + exact(1, sym_r), whose value is e(r) by (b) with t(r) = 1, would bid 0. It can be appended at fee e(r), by the Lipschitz rule of 3.8(f) with e_c(sym_r) = e(r).

### 4.10 Savings and steps

Let τ be a trace with m rows and v a finite place.

Definitions. gap_τ(X, v) = p_τ(X) − q_τ(v, X) for exact X; the *saving* gain_τ(X, v) is the limit of gap_τ(s∗X, v) as s → ∞ (Mathlib `Filter.limUnder` along atTop; a junk value if none exists). For exact A, B: τ is *ready* for (A, B) if A + B is a foot; order(A, B) = A + B@0; charge = p_τ(order(A, B)); bonus(cold) = 0 and bonus(v) = gain_τ(order(A, B), v). The *step* step_τ(A, B) has the roots of τ, the row (A, charge) prepended, and earnings earned + gain_τ(order(A, B), ·).

**Statement.**

(a) For a chart c let R_c be the rig of ctx(c) at starts 0 (the product of its desks' reels, PressureLawsAndTaggedPacketsPartIV §2.2), a ready reel, and for a start u and an exact X let M_c(u, X) be the sum of the records record(core(D(d − u)), f∘emb_c) over the reads exact(d, f) of X (PressureLawsAndTaggedPacketsPartII §§1.1 and 1.2); M_c(u, ·) is additive and M_c(u, X) is good. At every mode v, q_c(v, u, X) = (P_v(M_c(u, X)) − P_v(0))/Z, P_v being the price of R_c at the flavour of v (PressureLawsAndTaggedPacketsPartIV §2.2), and P_cold(0) = 0. For a chart c and a mode v, some b has q_c(cold, u, X) − q_c(v, u, X) ≤ b for all u and every exact X.

(b) For a foot A: gap(A@0, v) = 0; s ↦ gap(s∗A, v) is nondecreasing on [0, ∞) and bounded above; gap(A, v) ≥ 0, so q_τ(v′, A) ≤ p_τ(A) at every mode v′; gap(s∗A, v) → gain(A, v) as s → ∞, gap(r∗A, v) ≤ gain(A, v) for r ≥ 0, and gain(A, v) ≥ 0.

(c) bill_step(c, v′, T, cons(s, κ)) = bill_τ(c, v′, s∗A + T, κ) − s·charge + bonus(v′); far(step) = fast(m + 3); the step extends τ.

(d) If τ is ready for (A, B): order(A, B) is a foot of τ and B is a foot of the step; earnings do not decrease. (*Secant bound.*) If Bid_τ(v′, s∗A + T, x) and T is valid at v′ for the step, then q_step(v′, T) ≤ x − s·charge + bonus(v′). If C ≤ s∗A for all large s, then C may be appended to 0 after the step. If τ is ready for (A, B), exact(d, f) ≤ A and d > 0, then f is live at 0 after the step (it becomes public).

(e) For s disjoint from roots(τ) and a foot C of start(s): τ + s is ready for (A, B + C) when τ is ready for (A, B), with the same charge and savings, and step_(τ+s)(A, B + C) = step_τ(A, B) + s.

Route.
- (a) (T2; LX/Gain.lean). By translation of starts and depths (PressureLawsAndTaggedPacketsPartIV §1.1(c)), q_c(·, u, X) is 1/Z times a price, on R = R_c, of M = M_c(u, X), the configuration of (D∗X)∘emb_c shifted by −D·u, additive in X and good (DT/Decode.lean): at cold the cold price of M, at v the price at v of M less the price at v of the empty configuration (DT/Kit.lean). R is ready (DT/Kit.lean, Kit.rig_ready), and for a roll and a good configuration the cold price is at most the price at v plus #(embeddings of K into ℂ) times the fees of the trial at clock 0 (DT/Roll.lean, Roll.lower); these fees are those of R's shot at clock 0, the configuration of an exact test having no sensors (PressureLawsAndTaggedPacketsPartII §§1.2 and 1.3). So b = (#(embeddings)·fees(R's shot at clock 0) + the price at v of the empty configuration on R)/Z serves.
- (b) (T1.) For 0 ≤ a ≤ a + t, (a + t)∗A is stitched from a∗A and t∗A, so q(v, (a + t)∗A) ≤ q(v, a∗A) + t·p(A) (3.8(e), 3.7(d)) and gap((a + t)∗A) ≥ (a + t)p(A) − q(v, a∗A) − t·p(A) = gap(a∗A). Bounded: on a chart where τ holds, bill(cold) − bill(v) at s∗A is at most b − earned(v) by (a), then 3.7(b). gap(A@0) = 0 by 3.7(c). The saving: Mathlib `tendsto_atTop_ciSup` applied to s ↦ gap(max(s, 0)∗A), which is monotone on ℝ.
- (c) (T1.) 3.6(i), the step's prolog at cons(s, κ) being prolog_τ(κ) + s∗A; the extension by 4.9(a) with F = rest.
- (d) (T1.) order has the reads of A + B at depth 0. For B: for each s, by (c) and 3.7(b), bill_step(c, v′, B@0, cons(s, ·)) → q_τ(v′, s∗order) − s·charge + bonus(v′), which is 0 at cold for s ≥ 0 (3.7(d)) and gain − gap(s∗order) → 0 at v; then 3.6(a). The secant bound: 3.7(b) at the clock cons(s, κ) with bill_τ ≤ x + ε. Appending by 3.8(f); public: readiness makes A + B a foot, so A, a smaller test, is based on roots(τ) = roots(step) (1.2(ii)), and so is exact(d, f) ≤ A: f is supported on roots(τ), and exact(0, f) is based on every s ⊇ roots(step); and exact(e, f) ≤ s∗exact(d, f) for s ≥ max(0, e/d), so exact(e, f) may be appended to 0 after the step for every e.
- (e) (T1.) The spectators of 4.9(d) applied to s∗order.

*Needs:* §§1.2, 2.3, 2.4, 3.6, 3.7, 3.8 and 4.9; PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3; PressureLawsAndTaggedPacketsPartIV §§1.1 and 2.2; Mathlib `tendsto_atTop_ciSup`, `Filter.limUnder`.

Locators: OAI26lib LX/Price.lean (Trace.gap, Trace.gain, Trace.step), LX/Gain.lean (manifest_fee, Chart.reel, reel_ready, manifestAt, up, cold, bounded, Good.gap_zero, Good.gap_grows, Good.gap_bounded, Good.gap_nonneg, Good.cold_bound, Good.gain_limit, Good.le_gain, Good.gain_nonneg), LX/Step.lean (Ready, order, charge, bonus, Ready.order, far_step, earned_step, credit_step, prolog_step, offset_step, bill_step, extends_step, Ready.zero_limit, Ready.after, Ready.earned_le, Bid.peel, Bid.peel_cold, may_after, public_zero, Ready.publish, Ready.enlarge, Good.spectate_gain, Ready.charge_enlarge, Ready.step_enlarge); for (a) DT/Decode.lean, DT/Kit.lean, DT/Roll.lean (Roll.lower). Proved in the collection's Lean development.

*Status:* definitions; (a) T2; (b)–(e) T1, the bound in the route of (b) using (a).

**Checks.**

- *A step that makes the empty test a foot.* On start(s), the pair (roots(s, 1), 0) is ready (4.9(b)); order = roots(s, 1), charge = Σ_(r∈s) e(r), and gap(t∗roots(s, 1), v) = t·Σ e(r) − t·Σ e(r) = 0 for t ≥ 0 by 4.9(b), so the saving is 0 and the earnings stay 0. After the step, bill_step(c, v′, 0, cons(t, κ)) = bill_start(s)(c, v′, roots(s, t), κ) − t·Σ e(r) → 0, as (d) asserts of B = 0; before the step the empty test was no foot (4.9, Checks).
- *Publication needs readiness.* Let a be a declaration of kind k that is not legal, with #Pad_k ≥ 2, and take τ = start(∅), A = exact(1, pad_a) and B = 0. Then exact(1, pad_a) ≤ A at depth 1 > 0, but pad_a is supported on no set of roots (1.2, Checks), so exact(0, pad_a) is not based on roots(step) = ∅ and pad_a is not live at 0 after the step. The hypothesis of (d) fails: A is not based on ∅, so it is no foot and τ is not ready for (A, 0). The appending clause, which asks no basing, still lets exact(e, pad_a) be appended to 0 after the step for every e.

### 4.11 Entropy at a foot

H_τ(X, f) = p_τ(X@0 + exact(1, f)). Let A be a foot of τ and f, h live at A.

**Statement.**

(a) A@0 + exact(d, f) is a foot; for d ≥ 0, p_τ(A@0 + exact(d, f)) = d·H(A, f) and Bid(cold, A@0 + exact(d, f), d·H(A, f)); H(A, f) ≥ 0; Bid(cold, A@0 + exact(1, f), x) gives H(A, f) ≤ x.

(b) For exact tests A, B, C (here A need not be a foot): Bid(cold, B, y), A@0 ≤ B and C known from A give Bid(cold, B + C@0, y); if moreover Bid(v, T, x), solid(T) is known from A and U is stitched from T and B, then Bid(v, T + U, x + y). Hence, for the foot A and f live at A: if Bid(v, T, x), solid(T) is known from A, exact(a, f) ≤ T and a ≤ d, then Bid(v, T + exact(d, f), x + (d − a)H(A, f)); and if Bid(v, T, x), solid(T) is known from A and A@0 ≤ T, then Bid(v, T + exact(1, f), x + H(A, f)).

(c) H(A, f) ≤ H(A, h) + y if exact(1, f) may be appended to A@0 + exact(1, h) at fee y; H(A, h) ≤ H(A, f) if h is a function of f; H(B, f) ≤ H(A, f) if B is a foot known from A and f is live at B; H(A, (f, h)) ≤ H(A, f) + H(A, h); H(A, f) ≤ x if exact(1, f) may be appended to A@0 at fee x; H(A, f) = 0 for constant f; for a finite family (f_i) of signals live at A, Bid(cold, A@0 + Σ_i exact(1, f_i), Σ_i H(A, f_i)) and H(A, (f_i)_i) ≤ Σ_i H(A, f_i).

(d) For every finite set s of roots and exact tests A, B (no foot is asked): signals live at A for τ, or at B for start(s), are live at A + B for τ + s. If s is disjoint from roots(τ), A is a foot of τ and B a foot of start(s), then H_(τ+s)(A + B, f) = H_τ(A, f) for f live at A for τ, and H_(τ+s)(A + B, f) = H_start(s)(B, f) for f live at B for start(s).

Route (T1).
- (a) 3.8(e), 3.7(c)–(d) and 3.8(a); H ≥ 0 as p(A@0) = 0 and values grow with tests (3.8(e)).
- (b) First clause: C@0 may be appended to A@0 at fee 0 (3.8(d)), and A@0 ≤ B (3.8(a), last clause). Second: by the first with C = solid(T), Bid(cold, B + solid(T)@0, y); T + U is stitched from T and B + solid(T)@0 (T from T and solid(T)@0, U from T and B; 2.3(d)); then 3.8(a). Third: the second with B = A@0 + exact(d − a, f) and y = (d − a)H(A, f) from (a), exact(d, f) being stitched from T and B since exact(a, f) ≤ T. Fourth: append exact(0, f) to T at fee 0 (f is live at A and A@0 ≤ T), apply the third to T + exact(0, f), whose solid part solid(T) + exact(0, f) is known from A (3.8(d)), with a = 0 and d = 1, and pass to the smaller test T + exact(1, f).
- (c) Append to the bid of h, pass to A@0 + exact(1, f), and bound (3.8(a)); for B: f is live at A, append B@0 to the bid of A@0 + exact(1, f) and drop A@0; pairs and families by (b).
- (d) Liveness persists from τ and from start(s) to τ + s (4.9(a)) and passes to the larger test A + B (3.8(d)). First equality: A@0 + exact(1, f) is a foot of τ by (a) and B@0 a spectator (4.9(d)); second: A@0 and B@0 + exact(1, f) are feet, values add (4.9(d)) and p_τ(A@0) = 0 (3.7(c)).

The rules (a)–(c) have the shapes of the elementary facts on Shannon entropy (EntropyAndSourceCoding §1.1); H is a limiting price, and the routes use the price laws only.

*Needs:* §§2.3, 3.7, 3.8 and 4.9.

Locators: OAI26lib LX/Price.lean (Trace.H), LX/Entropy.lean (read, H_at, H_bid, H_bid_at, H_nn, Bid.boundH, Bid.furnish, Bid.preserve, Bid.extend, Bid.extendOne, Bid.addH, Good.H_compare, Good.H_mono, Good.H_frame, Good.H_pair, Good.H_cap, Good.H_zero, Good.bundle, Good.H_pi, Live.enlarge_left, Live.enlarge_right, Good.H_left, Good.H_right); proved in the collection's Lean development.

*Status:* definitions; (a)–(d) T1.

**Checks.**

- *Constants and depth zero.* For a constant f both bounds of (c) give 0; at d = 0, (a) gives p_τ(A@0) = 0.
- *Root symbols at the all-roots foot.* On start(s), 4.9(b) with t equal to 1 at r and 0 elsewhere gives H_start(s)(roots(s, 0), sym_r) = e(r) for r ∈ s, and with t ≡ 1 the entropy of the tuple (sym_r)_(r∈s) is Σ_(r∈s) e(r): the subadditivity of (c) is an equality here. For two roots of rates log 2 and log 3 the tuple has entropy log 6 ≈ 1.791759.

### 4.15 Disjoint sums of traces

Definitions. For a trace τ, pad(τ) has the roots and earnings of τ and the row (0, 0) (the test 0 with fee 0) prepended to its rows; pad^m is pad applied m times. For traces τ and σ with disjoint roots and the same number m of rows, the *disjoint sum* τ ⊕ σ has roots roots(τ) ∪ roots(σ), rows (A_j + C_j, fee_j + fee′_j) for the rows (A_j, fee_j) of τ and (C_j, fee′_j) of σ, and earnings earned_τ + earned_σ.

**Statement.**

(a) (Padding.) bill_pad(τ)(c, v, T, cons(d, κ)) = bill_τ(c, v, T, κ) for all c, v, T, d and κ, and far(pad(τ)) = fast(m + 3). Hence Limit_pad(τ)(v, T, a) holds if and only if Limit_τ(v, T, a); pad(τ) is supported if and only if τ is; pad(τ) and τ have the same test values, valid tests, feet, discounts, savings and entropies; and each extends the other.

(b) (Bills add.) Let τ and σ have disjoint roots and m rows each, let τ hold on c and σ on d with the roots of c in roots(τ) and those of d in roots(σ), and let X, Y be tests at v scoped in c and d. Then c ∩ d = ∅ and bill_(τ⊕σ)(c ∪ d, v, X + Y, κ) = bill_τ(c, v, X, κ) + bill_σ(d, v, Y, κ) at every clock κ.

(c) (Values add.) Let τ and σ be supported traces with disjoint roots and m rows each. If Limit_τ(v, X, x) and Limit_σ(v, Y, y), with X based on roots(τ) and Y on roots(σ), then Limit_(τ⊕σ)(v, X + Y, x + y). X valid at v for τ and Y valid at v for σ give X + Y valid for τ ⊕ σ, with q_(τ⊕σ)(v, X + Y) = q_τ(v, X) + q_σ(v, Y); feet A of τ and B of σ give the foot A + B of τ ⊕ σ, with p_(τ⊕σ)(A + B) = p_τ(A) + p_σ(B); spectators add nothing: q_(τ⊕σ)(v, X + B@0) = q_τ(v, X). τ ⊕ σ is supported and extends τ and σ.

(d) (Simultaneous steps.) If, moreover, τ is ready for (A, B) and σ for (C, D), then τ ⊕ σ is ready for (A + C, B + D); its charge is the sum of the charges of the two steps; its saving at every finite place v is gain_τ(order(A, B), v) + gain_σ(order(C, D), v); and step_(τ⊕σ)(A + C, B + D) = step_τ(A, B) ⊕ step_σ(C, D).

(e) (Entropy.) For a foot A of τ, a foot C of σ, f live at A for τ and h live at C for σ: H_(τ⊕σ)(A + C, f) = H_τ(A, f) and H_(τ⊕σ)(A + C, h) = H_σ(C, h).

(f) (Start traces.) For s disjoint from roots(τ), τ + s = τ ⊕ pad^m(start(s)), and pad^m(start(s)) has the test values, feet and entropies of start(s) by (a). So the additive clauses of 4.9(d), the whole of 4.10(e) and the two equalities of 4.11(d) are the cases σ = pad^m(start(s)) of (c), (d) and (e); for 4.10(e), pad^m(start(s)) is ready for (0, C), and step_σ(0, C) = pad^(m+1)(start(s)), its charge p_σ(C@0) and its saving being 0.

Route (T1).
- (a) Unfolding: at cons(d, κ) the frozen test of pad(τ) is frozen_τ(κ) + d∗0, its w and z are those of τ at κ, and its fee is fee_τ(κ) + d·0. A set of clocks of the form {κ : P(rest(κ))} lies in fast(n + 1) if and only if {κ : P(κ)} lies in fast(n), since fast(n + 1) is formed, over atTop in the first coordinate, from the images of fast(n) under cons(d, ·), and rest∘cons(d, ·) is the identity; so limits, bids and discounts transfer in both directions, and with them test values, validity, feet, savings and entropies. The extension of τ by pad(τ) is also the criterion of 4.9(a) with F = rest.
- (b) c ∩ d = ∅ by 1.2(i). Both traces have m rows, so w and z agree, and frozen_(τ⊕σ)(κ) = frozen_τ(κ) + frozen_σ(κ), the two parts scoped in c and d; 2.5(a) gives the increment as a sum; the fees split because the roots are disjoint, and the credits add, both being 0 at cold.
- (c) As in 4.9(d): by 3.7(a), eventually along charts within roots(τ), τ holds on c and X is scoped in c, and likewise for σ, Y and charts d within roots(σ); then (b), sums of limits, and 3.7(a) for τ ⊕ σ, which holds on c ∪ d (1.2(i)). Validity clause by clause; spectators since B@0 has value 0 (3.7(c)). The extension: the criterion of 4.9(a) with F the identity, since prolog_τ(c, κ) ≤ prolog_(τ⊕σ)(c, κ).
- (d) (c) at the feet (A + B) + (C + D) and at s∗order for every s ≥ 0, then the limits defining the savings (4.10(b)); the data of the two sides of the last identity agree entry by entry.
- (e) (c) with the feet A@0 + exact(1, f) of τ (4.11(a)) and C@0 of σ (3.7(c)), and symmetrically.
- (f) Unfolding: the rows of τ ⊕ pad^m(start(s)) are (A_j + 0, fee_j + 0). For 4.10(e), C is a foot of pad^m(start(s)) by (a), order(0, C) = C@0 has value 0 (3.7(c)) and gap(s∗C@0) = 0 for every s.

*Needs:* §§1.2, 2.4, 2.5, 3.6, 3.7, 3.8, 4.9, 4.10 and 4.11.

Locators: written here; the library takes steps on independent parts only through start traces (LX/Enlarge.lean, LX/Start.lean, LX/Step.lean, Ready.step_enlarge). OAI26TSF Theorem 8.40(3) (p. 196) states the simultaneous form: steps may be taken at once on independent parts, and values then add.

*Status:* definitions; (a)–(f) T1.

**Checks.**

- *Padding a start trace.* At the clock (d, w, z, …), pad(start(s)) has frozen test d∗0 = 0 and fee d·0 + w·Σ_(r∈s) e(r), so its bill is that of start(s) at (w, z, …), whatever d is; roots(s, t) has value t·Σ e(r) for pad(start(s)) as for start(s).
- *Charts must respect the roots in (b).* Take τ = start({r}), σ = start({r′}) with e(r), e(r′) > 0, c = d = {r, r′} (both traces hold on it, having no rows) and X = Y = exact(0, sym_r), and w > 0, −w ≤ z. By 2.4(g), inc_c(v, w, z, exact(0, sym_r)) = (2w·e(r) + w·e(r′)) − (w·e(r) + w·e(r′)) = w·e(r), so the left side of (b) is w·e(r) − w·(e(r) + e(r′)) = −w·e(r′), while the right side is (w·e(r) − w·e(r)) + (w·e(r) − w·e(r′)) = w·e(r) − w·e(r′); at w = 1, e(r) = log 2 and e(r′) = log 3 these are −1.098612 and −0.405465. The hypothesis that the roots of c lie in roots(τ) and those of d in roots(σ) excludes this chart.

### Examples

The empty test on a start trace, before and after the step freezing roots(s, 1) (4.9, 4.10); the entropy of root symbols at the all-roots foot (4.11); padded start traces and a pair of charts that share a root (4.15).

### Dependencies

4.9 needs 1.2, 2.4, 2.5, 3.6, 3.7 and 3.8. 4.10 needs 1.2, 2.3, 2.4, 3.6, 3.7, 3.8, 4.9, PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3, and PressureLawsAndTaggedPacketsPartIV §§1.1 and 2.2; its clause (a) is the one that needs PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3. 4.11 needs 2.3, 3.7, 3.8 and 4.9. 4.15 needs 1.2, 2.4, 2.5, 3.6, 3.7, 3.8, 4.9, 4.10 and 4.11; its second Check is the one that needs 2.4.

## Layer 5: roots

This layer lets permutations of roots act on names, spots, the symbol space, charts and legality; gives every station a code, so that seats and batches of stations exist off any finite set of roots and are conjugate by permutations; and identifies, through a roster, the start trace of fresh roots with any context of the kit. It closes with a comparison with the manuscript.

### 5.12 Permutations of roots; codes, seats and batches

(a) A *permutation* π of roots is a family of permutations π_c of ℕ indexed by colours, acting by (c, i) ↦ (c, π_c(i)); these form a group. π keeps colours, so e(πr) = e(r) and ht(πr) = ht(r). It acts on names of level n by recursion (b ↦ (x ↦ b(x read at the π-images of the roots, the lower names moved))), on declarations by (n, k, b) ↦ (n, k, π·b), on spots, and on Ω by act_π(ω)(r) = ω(πr) and act_π(ω)(a) = ω(πa).

Statement: act_(πρ) = act_ρ∘act_π and act_1 = id; sym_r∘act_π = sym_(πr), pad_a∘act_π = pad_(πa), arg_a∘act_π = arg_(πa), and likewise for res; b is first for f if and only if π·b is first for f∘act_π, and split_k(f)∘act_π = split_k(f∘act_π). If π and ρ agree on the roots of a sound chart, then sym_p∘act_π = sym_p∘act_ρ for the spots p of that chart; so for f supported on s (or T based on s) and π = ρ on s, f∘act_π = f∘act_ρ, and f∘act_π = f when π fixes s pointwise.

(b) π(c) is the image chart. For a permutation π and a chart c, p ↦ πp is a renaming ρ_c of ctx(c) to ctx(πc) (2.4(h); the desk of πp is the desk of p), and act_π∘emb_(πc) = emb_c∘ρ_c⁻¹ on ctx(πc).Ω, the fixed symbol that emb puts at a spot (1.2(a)) depending only on the spot's alphabet, so that for p ∉ c the symbol of emb_(πc) at πp is that of emb_c at p.

Statement: Q_ctx(πc)(v, u, T∘act_π∘emb_(πc)) = Q_ctx(c)(v, u, T∘emb_c); legal a gives legal πa; sound c gives sound πc; support on s and basing on s pass to π(s) after composing with act_π; and P(πc) holds eventually along charts if and only if P(c) does.

(c) A *code* of a station d on A is a colour, a bijection of its alphabet with A, a bijection of the reels' spaces, and an isomorphism of the colour's reel with d's reel along them (Conventions). Every station has one: rename the reel along bijections of its alphabet with some {0, …, n} and of its space with some {0, …, h}; a reel isomorphic to a ready reel is ready. code(d) is a chosen one. A *seat* of d is an index i; its root is (colour of code(d), i), and its signal sym_y (y the seat) is the code's bijection applied to the root's symbol; e(root) = rate(d) and ht(root) = ht(d)/Z. A *batch* of stations (d_i)_(i∈I) is a family of seats with distinct roots, with signal sym_x : ω ↦ (sym_i(ω))_i, sym_i the signal of the i-th seat; for finite I its roots form a finite set on which its signal is supported, using their chart. π acts on seats and batches through roots.

(d) For finite I, every family (d_i)_(i∈I) of stations and every finite set s of roots, there is a batch of (d_i) with roots outside s. For finite I and injective x, y : I → roots with colour(x_i) = colour(y_i) for all i, some π has πx_i = y_i for all i; if x and y avoid a finite set s, π can be taken to fix s pointwise. Two batches of one family (I finite) whose roots avoid s are conjugate by such a π.

Route.
- (a) (T1.) Recursion on levels; first names through π⁻¹; agreement by induction on the level and 1.1(i).
- (b) (T1.) π matches the desks of c and πc, act_π∘emb_(πc) = emb_c∘ρ_c⁻¹, and the flow law reindex (PressureLawsAndTaggedPackets §1.8); legality and soundness clause by clause through π⁻¹.
- (c) (T2.) Facts on reels x, y isomorphic along (e, E) (DT/ReelIso.lean): if y is a roll, a stock or ready, so is x (also DT/Ready.lean); for y a roll and a good configuration T, the price of x at T pulled back along e is the price of y at T at every flavour, hence x and y have equal slopes (DT/Chase.lean); if x and y are ready they have equal heights, the potential at 0 and the credit being the same (DT/Budget.lean, DT/Capital.lean); and for a lab and y a run, the lab's price of x at t∘e is its price of y at t (DT/Run.lean, Lab.pay_iso). Here a *run* is a roll y such that, for every sufficiently low anchor h, at horizon-most clocks the configuration of its shot matches that configuration with record(core(h), port_y) added (matching as in PressureLawsAndTaggedPacketsPartIV §2.2; DT/Run.lean, Run; DT/Mount.lean, Anchor; DT/Recover.lean, RD); ready reels and ready reels placed at a start are runs, finite products of runs are runs, and x is a run when y is, so the rig of a context at any starts is a run (DT/Run.lean, Ready.run, Ready.run_start, Run.pi, Iso.run; DT/Kit.lean, Kit.rig_run). The slope and height of a seat are these for its code (LX/Seat.lean).
- (d) (T1.) For a fresh batch take indices beyond the largest index of s in each colour. For the permutation, per colour, Mathlib `Equiv.Perm.exists_extending_pair` on the index maps, applied to x and y extended by the identity of s (still injective since both avoid s). Conjugacy of batches is this applied to their roots.

*Needs:* §§1.1, 1.2 and 2.4; PressureLawsAndTaggedPackets §1.8; PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3; PressureLawsAndTaggedPacketsPartIV §2.2; Mathlib `Equiv.Perm`, `Equiv.Perm.exists_extending_pair`.

Locators: OAI26lib LX/Shuffle.lean (Perm, Perm.root, Perm.name, Perm.key, Perm.spot, act, act_at, act_mul, act_surjective, first, act_congr, On.congr, On.fixed, Based.congr, Based.fixed), LX/RenameChart.lean (chart, chart_mul, rename, act_emb, Q_chart, uses_iff, Key.Legal.perm, Chart.Sound.perm, Chart.Within.perm, On.perm, Based.perm, Perm.tendsto_chart, Perm.eventually_chart), LX/Seat.lean (Code, code, root, sym, iso, root_injective, Perm.exists_map, Perm.exists_map_avoiding, Batch, Batch.roots, Batch.on_roots, Batch.exists_fresh, Batch.exists_perm); for (c) DT/ReelIso.lean, DT/Ready.lean, DT/Chase.lean, DT/Budget.lean, DT/Capital.lean, DT/Mount.lean (Anchor), DT/Recover.lean (RD), DT/Run.lean (Run, Ready.run, Ready.run_start, Run.pi, Iso.run, Lab.pay_iso), DT/Kit.lean (Kit.rig_run). Proved in the collection's Lean development.

*Status:* definitions; (a), (b), (d) T1; (c), the facts on isomorphic reels with the slope and height of a seat, T2.

**Checks.**

- *The action is on the right.* For one colour c, let π swap the indices 0 and 1 and ρ swap 1 and 2, and let ω(c, i) = i. Then act_(πρ)(ω)(c, 1) = ω(π(ρ(1))) = ω(π(2)) = 2, which is act_ρ(act_π(ω))(c, 1), while act_π(act_ρ(ω))(c, 1) = ω(ρ(π(1))) = ω(ρ(0)) = 0: the order in act_(πρ) = act_ρ∘act_π matters, the group S₃ of the three indices being non-abelian.
- *Colours must match.* Permutations keep colours, so roots x_1 = (c, 0) and y_1 = (c′, 0) with c ≠ c′ are related by no π; (d) asks colour(x_i) = colour(y_i).

### 5.13 Rosters and their prices

A *roster* x of a context c of the flow of the kit is a batch of the stations (d_i) of its desks; vec_x : Ω → c.Ω assembles its symbols, and R(x) is the chart of its roots, matched with the desks of c.

**Statement.** For starts s on the desks, a mode v and a test T at v on c.Ω:

(*Identity of rig prices.*) For starts t on spots with t(root of the seat of desk i) = s_i for all i, q_R(x)(v, t, T∘vec_x) = Q_c(v, D·s, D∗T)/Z.

(a) q_start(roots x)(v, (reveals_c(s) + T)∘vec_x) = Q_c(v, D·s, D∗T)/Z + Σ_i s_i·rate(d_i); if reveals_c(s) ≤ T, then T∘vec_x is valid for start(roots x) with value Q_c(v, D·s, D∗T)/Z + Σ_i s_i·rate(d_i).

(b) exact(d, vec_x) is a foot of start(roots x); q_start(roots x)(v, exact(0, vec_x) + T∘vec_x) = Q_c(v, 0, D∗T)/Z; and H_start(roots x)(exact(0, vec_x), f∘vec_x) = ent_c(f)·D/Z.

(c) For a seat y of a station d: exact(t, sym_y) is a foot of start({root y}) with value t·rate(d) at every mode; the reads and entropy of (b) hold on the one-desk context; if root(y) ∉ roots(τ), a foot C of τ gives the foot C + exact(t, sym_y) of τ + {root y}, with p_(τ+{root y})(C + exact(t, sym_y)) = p_τ(C) + t·rate(d), and a T valid at v for τ gives q_(τ+{root y})(v, T + exact(t, sym_y)) = q_τ(v, T) + t·rate(d).

(d) For a batch x of (d_i) (I finite): exact(t, sym_x) is a foot of start(roots x); Σ_(r∈roots) e(r) = Σ_i rate(d_i) and Σ_r ht(r) = Σ_i ht(d_i)/Z; taps(s) = Σ_i exact(s_i, sym_i) is a foot with q_start(roots x)(v, taps(s)) = Σ_i s_i·rate(d_i); and the reads and entropy of (b) hold on the context of the family.

Route.
- The identity (T2). vec_x∘emb_R(x) is a bijection of the symbols of ctx(R(x)) with c.Ω; along it and the product of the codes' bijections of reel spaces, the rig of ctx(R(x)) at t is isomorphic to the rig of c at s, port by port and shot by shot through the seats' codes, the shot of a rig being the sum of the pulled-back shifted shots of its desks' reels (DT/Kit.lean; LX/Roster.lean, iso); the lab's price is the same on isomorphic runs, and rigs are runs (5.12(c); DT/Run.lean; LX/Roster.lean, chart_q).
- The rest (T1 given the identity). reveals_c(s)∘vec_x dominates Σ_r exact(t(r), sym_r) for such t, each root symbol being the image of a symbol of c under the inverse of its code's bijection, so 4.9(b)–(c) apply; the reveals read is absorbed by the flow law mono (PressureLawsAndTaggedPacketsPartIV §1.1(a)); H by the cold scaling of 2.3(c) with w = D, ent_c(f) being Q_c(cold, 0, exact(1, f)), and 4.11(a); seats and batches on the one-desk and family contexts, with 4.9(d) and 5.12(c).

*Needs:* §§2.3, 2.4, 3.7, 4.9, 4.11 and 5.12; PressureLawsAndTaggedPackets §1.7; PressureLawsAndTaggedPacketsPartIV §§1.1 and 2.2.

Locators: OAI26lib LX/Roster.lean (Roster, chart, vec, uses_vec, on_vec, vec_emb, vec_surjective, iso, atQ, chart_q, feed_le_reveals, feed_value, exists_feed, start_feed, start_raw, start_price, feed_vec, good_vec, H_start), LX/Deploy.lean (the one-desk roster: single, good, q_start, p_start, reads, entropy, add_good, add_p, add_q; the family roster: family, good, reads, entropy, sum_roots, sum_rate, sum_ht, taps, taps_good, price_taps); for the identity DT/Kit.lean, DT/Run.lean. Proved in the collection's Lean development.

*Status:* definitions; the identity of rig prices T2; (a)–(d) T1 given the identity.

**Checks.**

- *A one-desk roster.* For the context of one station d and f the identity of its alphabet, (b) gives H_start(roots x)(exact(0, vec_x), vec_x) = ent(id)·D/Z = e(d)·D/Z = rate(d), the value t·rate(d) of (c) at t = 1 and the value of 4.11 (Checks) for the symbol of one root.

### 5.14 What the manuscript states, and the differences

This section compares; it states no target. OAI26TSF Section 8.4, "Entropy after successive observations" (p. 193), states Definitions 8.30 (universal implication), 8.31 (declarations and their capacities) and Example 8.32 (p. 194), Definitions 8.33 (extended pressure increment), 8.34–8.35 (closure and arena; generators and tests), 8.36 (initial test value), 8.37 (one step) and Example 8.38 (p. 195), Definition 8.39 (entropy and saving), Theorem 8.40 "Successive tests" with its rules (1)–(3), and the paragraph "Realization" (p. 196). The differences, one each:
1. Declarations: the manuscript has an ordered list, each declaration adjoining pads; here one symbol space carries all roots and all possible declarations of every level, with finite charts and the filter of sound charts (1.1–1.2), so no order exists and reordering is automatic.
2. Capacity: the manuscript asks that every pad symbol of a declaration follow from its arguments together with its residual by a universal implication (Definition 8.30), and that reading the residual cost at most the capacity per unit of depth whatever else is requested, the capacity being the total entropy of the declaration's new pads; here a declaration has one pad station, of height 0, the chart entropy of the residual is at most the pad's slope, and recovery is asked on every chart that contains the declaration and that its argument uses (1.2(b)).
3. Extended increment: the manuscript has one parameter S (pads at −S, residuals at S, 2SC subtracted); here two scales, all starts at −2w, roots read at −w, residuals at z, taxes w·e and (z + 2w)·e, with z → ∞ before w inside the far limit (2.5, 3.6).
4. Arena and generator: the manuscript has public and active sets closed under implication; here there are no sets, but feet, knowledge and liveness (3.7–3.8), public signals appearing as signals live at 0 after a step (4.10(d)).
5. Initial value (Definition 8.36): the start values of 4.9(b).
6. Step: the manuscript keeps the nonzero-depth reads of the step in both terms; here the whole of A is frozen as a row, B is kept at depth 0, s·charge is subtracted and the saving added as credit (4.10(c)); the proof of Theorem 8.40 rewrites the local value in this form.
7. Theorem 8.40(1): joint convexity is replaced by the stitch inequality and convexity in one depth (2.3–2.4); homogeneity, vanishing at zero depth, monotonicity, the Lipschitz rule, free reads, the secant bound and the transfer of comparisons from extended prices are 3.7, 3.8(e)–(f) and 4.10(d); the independence of the generator is only H(B, f) ≤ H(A, f) each way (4.11(c)).
8. Theorem 8.40(2): nonnegative gaps nondecreasing along rays and the existence of savings are 4.10(b); the bound of the weighted sum of savings by the input heights is not stated in this roadmap.
9. Theorem 8.40(3): the manuscript takes steps simultaneously on disjoint products; 4.9(d), 4.10(e) and 4.11(d) enlarge a trace by a start trace on disjoint roots, which covers spectators, and 4.15 states the simultaneous form for disjoint sums of traces. Permutations of the inputs: 5.12 gives the action on symbols, charts, legality and chart prices; the invariance of test values is not stated in this roadmap. Adjoining declarations does not change prices (2.5(b)).
10. Realization: not stated in this roadmap.
11. The manuscript fixes an ultrafilter for its parameter t and allows a separate one for the ordered scales; here the scales w, z and the scales of the rows go to infinity along the filters fast(n), with no ultrafilter chosen in this roadmap (the kit's prices are limits along the horizon, PressureLawsAndTaggedPacketsPartIV §2.2), and the limits are proved to exist for valid tests (3.7(b)).

*Needs:* §§1.1, 1.2, 2.3, 2.4, 2.5, 3.6, 3.7, 3.8, 4.9, 4.10, 4.11, 4.15 and 5.12.

Locators: OAI26TSF Section 8.4 (p. 193), Definitions 8.30–8.31 and Example 8.32 (p. 194), Definitions 8.33–8.37 and Example 8.38 (p. 195), Definition 8.39, Theorem 8.40 and the paragraph Realization (p. 196), the proof of Theorem 8.40 (from p. 197).

*Status:* comparison.

### Examples

Two non-commuting transpositions of indices of one colour (5.12); the one-desk roster (5.13).

### Dependencies

5.12 needs 1.1, 1.2, 2.4, PressureLawsAndTaggedPackets §1.8, PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3, and PressureLawsAndTaggedPacketsPartIV §2.2; its clause (c) is the one that needs PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3. 5.13 needs 2.3, 2.4, 3.7, 4.9, 4.11, 5.12, PressureLawsAndTaggedPackets §1.7, and PressureLawsAndTaggedPacketsPartIV §§1.1 and 2.2. 5.14 needs 1.1, 1.2, 2.3, 2.4, 2.5, 3.6, 3.7, 3.8, 4.9, 4.10, 4.11, 4.15 and 5.12.

## Downstream consumers

Other roadmaps cite the sections of this one by the ids used here.
- *ActivationOfProjectedProductsPartII* reads angular projection, problems and certificates in the letter supply, using 1.1, 1.2, 2.4, 2.5, 3.6, the feet of 3.7, 3.8, 4.9, 4.11 and 5.12, and states the activation inequality, whose counterparts in OAI26TSF are Proposition 8.43 (p. 203) and Assumption 8.62 (p. 222).
- *ActivationOfProjectedProductsPartIII* builds the hydro engine (gas, route determinants and the geometric model) and shows that the engines of nominal inner data are hydro engines; it uses no section of this roadmap.
- *ActivationOfProjectedProductsPartIV* builds banks from scenes with modular prices (PressureLawsAndTaggedPacketsPartII §1.13, recalled in ArithmeticTensorProductFormulaPartX §2.5) at every prime p and every embedding into ℂ_p, good beacons from light and, under the world and tag rules (PressureLawsAndTaggedPackets §2.1), the radar from a bank at an embedding into ℂ_2 and a good beacon; it uses no section of this roadmap.
- *ActivationOfProjectedProductsPartV* turns certificates into light, the radar into a call and a call into the activation inequality, using 1.1, 1.2, 2.3, 2.4, 3.6, 3.7, 3.8, 4.9, 4.10, 4.11, 5.12 and 5.13, among them 1.2(a), (c), (ii), 2.3(d), 3.6(i), 3.7(c), 3.8(a), (d), (e), 4.9(b)–(d), 4.10(a), (b), 4.11(a), (c), 5.12(c), (d) and 5.13(d). Banks are built at every prime; only the prime 2 enters the activation inequality.
- *SimultaneousFeasibilityOfPricesPartIII* uses 1.1, 1.2, 2.3(d), 2.5, 3.6–3.8, 4.9–4.11, 5.12 and 5.13(c) for the relabelling and thawing of traces; *SimultaneousFeasibilityOfPricesPartIV* uses 1.1, 2.3(d), 3.6–3.8, 4.9–4.11, 5.12 and 5.13, among them the publication clause of 4.10(d); *SimultaneousFeasibilityOfPricesPartII* names the environments of 1.1(a).
- *SimultaneousArithmeticRealization* reads test values (3.7); its Part II uses 1.1, 1.2, 3.7, 3.8, 4.9, 4.11, 5.12 and 5.13; its Part III uses 1.1, 1.2, 2.4, 2.5, 3.6–3.8, 4.9–4.11, 5.12 and 5.13 to build the realization of live signals by stations on them; its Part IV uses 1.1, 3.6–3.8, 4.9, 4.11, 5.12 and 5.13.
- Through the family, the three results of the Summary: ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness.

## Scope and ownership

This roadmap owns:
- environments, colours and roots, names and declarations by recursion on the level, the symbol space, first names, split pads and the relation "uses" (1.1); charts with their contexts, rates and heights of spots, legal declarations, sound charts, the filters along charts, support, based and scoped tests and Enabled (1.2);
- the mixing convexity of the cost of every kit, its convexity under dilation, the cold scaling and the cold limit for every kit, stitched tests on any type and at any ports with their closure laws, and the stitch inequality (2.3); raw chart prices with their laws, renamings of contexts and additivity on disjoint charts (2.4); leads, taxes and the extended increment with its additivity and neutrality (2.5);
- the filters fast(n), rows, traces, start traces, bills (3.6); limits, test values, valid tests, feet and convergence (3.7); bids, discounts, appending at a fee, knowledge and liveness with their rules (3.8);
- the extension of traces, start values and independent parts (4.9); gaps, savings, ready pairs and steps, with the identification of chart prices as prices of the rig's configuration and the bound on cold price minus price at a finite place (4.10); entropy at a foot (4.11); padding and disjoint sums of traces (4.15);
- permutations of roots and their actions, renamings of charts by permutations, codes, seats and batches, with the facts on isomorphic reels that they use (5.12); rosters and the identity of rig prices (5.13).

Four of these facts concern every kit, the objects of PressureLawsAndTaggedPacketsPartIV, and are owned here at that generality: the mixing convexity and the cold scaling and cold limit (2.3(a), (c)); the chart price as the price of the rig's configuration, with the bound on cold price minus price at a finite place (4.10(a)); the prices, slopes and heights of isomorphic reels (5.12(c)); and the identity of rig prices (5.13). PressureLawsAndTaggedPacketsPartIV states Probing, whose last two clauses are the cold limit and the cold scaling, only for the setup of a kit with an estate under the world and tag rules (PressureLawsAndTaggedPacketsPartIV §2.3(b)), and the flow law convex, a convexity in one shift, for every kit (PressureLawsAndTaggedPacketsPartIV §2.3(a)); 2.3(a) here mixes arbitrary tests and starts.

It cites and does not restate:
- scenes (PressureLawsAndTaggedPackets §1.1); ports, reads, tests, pull-back, retiming, shift, "can read" and ≤ (PressureLawsAndTaggedPackets §1.6); flows, contexts, Q_c, ent_c, reveals and the slope of a desk (PressureLawsAndTaggedPackets §1.7); the flow laws (PressureLawsAndTaggedPackets §1.8); Probing, whose last two clauses 2.3(c) states for every kit (PressureLawsAndTaggedPackets §2.2);
- sites and core (PressureLawsAndTaggedPacketsPartII §1.1); configurations, goodness and records (PressureLawsAndTaggedPacketsPartII §1.2); costs over (S, K), flavours and fees (PressureLawsAndTaggedPacketsPartII §1.3);
- the order calculus on tests and the consequences of the flow laws (PressureLawsAndTaggedPacketsPartIV §1.1); clocks, the horizon, reels, rolls, ready reels, stations with slope and height, labs, kits and the setup of a kit, and the desk of a ready reel, which gives the identity of slopes of 1.2(a) (PressureLawsAndTaggedPacketsPartIV §2.2); the flow laws for the setup of every kit (PressureLawsAndTaggedPacketsPartIV §2.3(a)).

Compared only, in the sections named: the recession inequality of a convex function (ConvexAnalysisAndDuality §2.4), in 2.3(d); the elementary facts on Shannon entropy (EntropyAndSourceCoding §1.1), in 4.11.

Already in the library: the continuity of convex functions on open sets (Mathlib `ConvexOn.continuousOn`), the monotonicity of slopes of convex functions (Mathlib `ConvexOn.slope_mono_adjacent`), monotone convergence (Mathlib `tendsto_atTop_ciSup`) and the extension of a pair of injections to a permutation (Mathlib `Equiv.Perm.exists_extending_pair`).

Boundaries:
- Angular projection, sector types and typed signals, studios, problems, certificates, the activation inequality, the hydro engine, banks, beacons, the radar and calls are the subjects of ActivationOfProjectedProductsPartII to ActivationOfProjectedProductsPartV; this roadmap takes nothing from them.
- The realization of a live signal by a station whose rate is its entropy, and the bound of its height plus the weighted savings by the root heights (the paragraph Realization and the height clause of OAI26TSF Theorem 8.40(2)), are the subject of SimultaneousArithmeticRealizationPartIII; this roadmap does not treat them.
- The invariance of bills, test values, savings and entropy under permutations of roots, and the thawing of traces, are the subject of SimultaneousFeasibilityOfPricesPartIII; this roadmap does not treat them.
- Decks of a flow and their entropy (PressureLawsAndTaggedPacketsPartV) are another object than entropy at a foot.
- The routes of 2.3(a), (c), 4.10(a), 5.12(c) and 5.13 name the library's files and declarations; the library's intermediate objects (mounts, blends, meters, manifests, feeds) are not stated here.
- Stitched tests and their closure laws are owned here at the generality of tests on any type and at any ports (2.3(d)), so that the roadmaps later in the family that stitch tests on other types or at other ports can cite the definition and the closure laws of 2.3(d), stating only what they add to them.

## Exact supplier contracts

### From Mathlib

- `Filter.atTop`, `Filter.map`, `Filter.Eventually`, `Filter.Tendsto` (1.2, 3.6–3.8); `Filter.bind` (3.6: fast(n + 1) is the bind over atTop of the images of fast(n) under cons(d, ·)).
- `ConvexOn`, `ConvexOn.continuousOn` (Mathlib/Analysis/Convex/Continuous.lean: a convex function on an open convex subset of a finite-dimensional real space is continuous there) (2.3(b)).
- `ConvexOn.slope_mono_adjacent` (Mathlib/Analysis/Convex/Slope.lean: for a convex f and x < y < z in its domain, the slope on [x, y] is at most the slope on [y, z]) (2.4(f)).
- `tendsto_atTop_ciSup` (Mathlib/Topology/Order/MonotoneConvergence.lean: a monotone function bounded above tends along atTop to its supremum) and `Filter.limUnder` (4.10).
- `Equiv.Perm`, `Equiv.Perm.exists_extending_pair` (Mathlib/Logic/Equiv/Fintype.lean: for injective f, g from a finite type to any type there is a permutation σ with σ(f(a)) = g(a) for all a) (5.12(d)).
- `Finset` (charts are finite sets of spots).

### From TauCetiRoadmap.PressureLawsAndTaggedPackets

- §1.1: scenes (1.1(a)).
- §1.6: ports, reads with depths, exact maps and probe labels, tests as finite multisets of reads, pull-back, retiming and shift, determination, the relation Can (T can read r) and the order ≤, with reflexivity, S ≤ S + T and pull-backs.
- §1.7: flows, contexts c with symbol space c.Ω, the cost Q_c(v, s, t), ent_c(f) = Q_c(none, 0, exact(1, f)), reveals_c(s) and e of a desk, the ent of its identity (its slope here).
- §1.8: the flow laws: Q(v, s, 0) = 0; t ≤ u + reveals(s) gives Q(v, s, t) ≤ Q(v, s, u) (mono); products of contexts (prod); reindexing (reindex); for s ≤ s′, Q(v, s, t + reveals(s′)) = Q(v, s′, t) + Σ_i (s′_i − s_i)·e(desk_i) (ready); convexity in one shift (convex); the growth law (aligned); ent(f) ≤ rangeLog f (size); and nonnegativity of costs.
- §2.2: Probing, whose last two clauses, the cold limit and the cold scaling, 2.3(c) states for every kit.

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartII

- §1.1: sites, the site 0 and core(r) = (r, 0) (4.10(a)).
- §1.2: configurations on a set of labels, validity and goodness, holding, record(p, f), pull, prod, shift and scale (4.10(a), and the routes of 2.3).
- §1.3: costs C over (S, K) with the flavours cold, fin(v) and arch(σ), and fees with their total over the sensors of a configuration (1.1(a), 4.10(a)).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIV

- §1.1: the order calculus on tests (its clause (o)); (a): t ≤ u gives Q(v, s, t) ≤ Q(v, s, u), and t ≤ reveals(s) gives Q(v, s, t) = 0; (c): shift invariance Q(v, s + x, t shifted by x) = Q(v, s, t); (d): the growth bounds, whose second clause gives the Lipschitz rule of 3.8(f) and whose third clause gives 2.4(e).
- §2.2: clocks, cons and rest, the ultrafilter slow and the horizon; shots and their charges; reels on (Ω, α) with ports, trials and prices at a flavour; rolls (prices are limits along the horizon, the cold price under 0 is 0), stocks and ready reels; stations on α with e(x) = H(id) (the slope here), H(f) the cold price under send(1, f), and height ht_x; labs with their laws, among them convex, the mounted price and the lab's price of a reel; kits, and the setup of a kit, whose cost of a context at starts s is the lab's price of the product of its desks' reels placed at s; the desk of a ready reel, whose slope is e(x), whose ent of f is H(f) and whose cold cost of an exact test is the cold price of the reel under its records (the identity of slopes of 1.2(a)).
- §2.3(a): the flow of the setup of every kit satisfies the flow laws of PressureLawsAndTaggedPackets §1.8.

## References

- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition (repository openai/math, folder preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026, paper.pdf). Machine-written, not peer reviewed. Cited by printed numbers: Section 8.4 (p. 193); Definitions 8.30, 8.31 and Example 8.32 (p. 194); Definitions 8.33–8.37 and Example 8.38 (p. 195); Definition 8.39, Theorem 8.40 with its rules (1)–(3) and the paragraph Realization (p. 196); the proof of Theorem 8.40 (from p. 197); Proposition 8.43 (p. 203); Assumption 8.62 (p. 222).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI/NumberTheory, commit 25d68c0 (Lean 4 with Mathlib; machine-written, not refereed). Consulted as text for definitions and routes; the sections name the files and declarations under EllipticRank/LEX, RankCircuits/DeskTheory and RankCircuits/Flow.
