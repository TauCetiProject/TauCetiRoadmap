# Roadmap: sampling from expanding nets

**Summary.** The results this roadmap ultimately serves are arithmetic and are stated given named
inputs: for an elliptic curve over ℚ, every zero of the completed L-function lies on the central
line Re s = 1 (ZerosOfEllipticLFunctions) and the rank equals the order of vanishing of the
L-function at s = 1 (RankAndOrderOfVanishing); for an abelian variety over a number field, the
Tate–Shafarevich group is finite (TateShafarevichFiniteness). In the source collection's formal
development each of these uses a sampling theorem, which SamplingFromExpandingNetsPartII, the second
part of this roadmap, proves from the expanding nets and gossip built here and the Fourier bound
for short convolutions of Layer 4. Synchrony serves ObstructionToMixingPartIII, through which the
sampling theorem reaches those results.

The setting is the universe of the HyperfiniteLengthCategories family: a scale G of the
hyperreals with residue field G.R, a length category C at G with dimensions in G.R, and the flags
of an object V with an L² distance d(X, Y) and midpoints. A *clock* fixes infinite hypernaturals
g ≤ L and the sizes q = 2^L, t = L·g and N = 2^(L·g³); an error is *negligible* when it is ≺ 1 at
the scale d = res q. A *net* is an internal family, indexed by seeds, of internal
permutations of a vertex type; it *expands* on V when every legal family of flags within [0, 1] has
variance at most 100 times its edge energy, up to a negligible error. The headline theorems:

- *Supply.* If the clock is fast, dim V ≼_d 1, and one net with 2^h vertices (2^50 ≤ h ≤ q) and at
  most h/2^40 seed bits expands on V, then for every internal type A with 2^n elements, n ≼ q⁴, some
  net with 2^m vertices (m ≼ q⁴) and 2^s seeds (s ≼ q) expands on V, and its vertices map onto A
  with fibres of one size.
- *Synchrony.* Let u, v be beats on objects X, Z (actions of ℤ/N in which N/2 acts as −1), f_i : X → Z
  a legal family of maps indexed by a small type I and intertwining them, num an injective internal
  map to ℕˢ with values ≼_q 1, and U a u-stable subobject with dim U ≼_d 1. Then for every j,
  dim f_j(U) is at most, up to a negligible error, the average over a, b ∈ [N] of
  dim (Σ_i v(a·num(i) + b·num(i)²)∘f_i)(U).
- *The tile inequality.* If a cloud net expands on V at an error scale ω, then on the tile of a
  vertex net p every family of flags within [0, 1] has variance at most 12 times the average price
  of p on the slices plus 4,000,000 times the edge energy of the tile move, up to an error ≺_ω 1.

HyperfiniteLengthCategories and its Parts II, III, IV and VI supply legality, residue sums,
length categories, flags and the distance, and LogVolumesOfLabelledMatricesAndTheirModels supplies
balanced maps of types. MetricPoincareInequalities proves the same averaging arguments on finite
state spaces; they are compared, not applied. SamplingAndDiscreteFourierAnalysis states the
classical forms of the two tools of Layer 4: the discrete Fourier transform with values in an
abelian group, and rank bounds for convolutions with linear-map coefficients.

Below, Layer 1 defines clocks, beats, rigs, lasers, menus, nets and ports and the two contracts;
Layer 2 runs gossip and consensus on flags; Layer 3 builds towers of tiles and proves the supply
theorem; Layer 4 proves synchrony.

## Conventions

- **Numbering.** The family cites this roadmap by the numbers §1–§21 with their clause letters.
  Section N is the section L.N of layer L here: §§1–7 are 1.1–1.7, §§8–15 are 2.8–2.15, §§16–18
  are 3.16–3.18 and §§19–21 are 4.19–4.21. Clause letters are kept, so §9(b)(iii) is 2.9(b)(iii)
  and §18(e) is 3.18(e).
- **The universe.** HyperfiniteLengthCategories and its Parts II, III, IV and VI number the
  section N of the family's numbering as L.N, L being its layer, and are cited here by those ids.
  On the needs lines and in the Dependencies lists each of their ids stands directly after the
  roadmap's full name, one id per item (HyperfiniteLengthCategoriesPartII 4.12); elsewhere it
  carries the section sign (HyperfiniteLengthCategoriesPartII §4.12). The objects used:
  - from HyperfiniteLengthCategories: internal types and internal maps A →ᵢ B, internal
    predicates, the quotation ★, [n] = ★(Fin n), the internal cardinality |A|ₕ, ℕˢ, ℤˢ and ℝˢ
    (its §§2.4, 2.5, 3.6 and 3.7); horizonN and testable types (its §3.8); legal families (its
    §§4.9, 4.10, 4.11 and 4.12);
  - from HyperfiniteLengthCategoriesPartII: the comparison relations ≼_g, ≺_g, ≤ₐ_g and =ₐ_g, with
    ≼ and ≺ for g = 2 (its §1.1); scales G, their values v(G), moderate and tiny elements, and
    testability as |I|ₕ ≼_H 1 for H the image of horizonN (its §1.2); the residue field G.R
    (R_G there) and the residue map res (its §2.6); small types (its §§2.7 and 4.12); extrema (its
    §3.8); residue sums Σ and averages avg (its §4.12); telescoping, with the exact ascent and
    descent over a moderate range (its §4.13); internal permutations HPerm(I) (its §5.14);
  - from HyperfiniteLengthCategoriesPartIII: a length category C at G with a signature, which is
    suppressed; objects X, Z, V, subobjects Sub X, dim, maps, images and kernels (its §§3.9 and
    3.12); hyperfinite products Πₕ with single, eval and copi, sums and joins (its §§4.15 and
    4.16); the dimension of a product (its §4.17); sums of copies (its §5.18); peeling and
    triangular rank (its §5.19);
  - from HyperfiniteLengthCategoriesPartIV: flags of V with cuts X_t, "within [a, b]", 0, const_a,
    shift, scale, +, span, feed, moment, pair, frames and codes (its §§1.2, 1.4, 2.6, 3.8, 3.9,
    3.10 and 3.11);
  - from HyperfiniteLengthCategoriesPartVI: the distance d(X, Y) ∈ G.R of two flags, with
    d(X, Y)² = pair(X, X) + pair(Y, Y) − 2pair(X, Y) (its §3.10); d² = Σ_i (res x_i − res y_i)²·mass(i)
    for codes on one frame (its §4.12); the triangle inequality (its §4.13); and
    mid(X, Y) = scale(X + Y, 1/2) with the CN inequality
    `d(mid(X, Y), Z)² ≤ (d(X, Z)² + d(Y, Z)²)/2 − d(X, Y)²/4` (its §4.13).
- **Standing data.** G is a scale, C a length category at G, and V, X, Z are objects of C. "Small"
  is small at G. Families are legal, and averages are residue averages over testable nonempty
  internal types, unless said otherwise. A family built from legal families by evaluating internal
  maps, pairing and case distinctions on internal predicates is legal (HyperfiniteLengthCategories
  §4.11); the routes use this without further comment. Bit is the internal type ★(Bool) of booleans.
- **Flags.** A flag is within [0, 1] when its cuts are ⊤ at t ≤ 0 and ⊥ at t > 1.
  shift(Y, a)_t = Y_(t−a). Witness: shift(const_0, 1) = const_1, since its cut at t is ⊤ exactly
  when t − 1 ≤ 0. For moderate a and b, d(const_a, const_b)² = (res a − res b)²·dim V (one frame
  whose codes are the constants a and b). An endomorphism g of V *holds* a flag Y if g(Y_t) ≤ Y_t
  for every t.
- **Averaging a comparison.** If x_i ≤ₐ_ω y_i for every i of a legal family over a nonempty
  testable I (ω ∈ G.R), then avg_i x_i ≤ₐ_ω avg_i y_i: the errors max(x_i − y_i, 0) form a legal
  family whose maximum is attained (HyperfiniteLengthCategoriesPartII §3.8), so it is ≺_ω 1, and
  their average is at most that maximum. With the laws of HyperfiniteLengthCategoriesPartII §1.1
  (sums of comparisons, and products with factors c ≥ 0, c ≼_ω 1), the routes use this without
  further comment.
- **Letters.** c is the clock and κ the cloud net of Layer 3. d alone is res q ∈ G.R; with two
  flags, d(X, Y) is the distance. ω is an arbitrary error scale in G.R (2.11, 3.16, 3.17). M is the
  clock size 2^(L·g²); a choir is written Γ and a menu 𝔐. t is the clock's L·g in "n ≼ t" and a
  cut parameter in X_t. h is a loss bound in 1.4–1.5, a size in 1.6 and a height in 3.18, where the
  size of the port is h₀. e is a design in 1.4–1.5 and an element of a testable type D in 2.9.
- **Words with other meanings.** These are this roadmap's own objects: a *clock* (1.1) is neither
  the clock of PressureLawsAndTaggedPacketsPartIV §2.2, a map ℕ → ℝ of scales, nor that of
  SimultaneousFeasibilityOfPrices §1.1(d), a finite type of places with weights; a *menu* (1.5) is
  a testable type of seeds with choirs, not a menu of HyperfiniteLengthCategoriesPartVI §4.13,
  which is a finite set of internal permutations; a *rig* (1.4) is not the rig of a context in
  ActivationOfProjectedProductsPartII; a *port* (1.6) is not a port numbering of a graph; the
  *sampling property* (1.7(a)) is not the Whittaker–Shannon sampling of
  SamplingAndDiscreteFourierAnalysis Layer 6; a *tiny* or *slim* type (1.2(c)) is one of budget q
  or q⁴, not the tiny elements at a scale of HyperfiniteLengthCategoriesPartII §1.2(d) (named above)
  and not a slim measure of HyperfiniteLengthCategoriesPartII §4.10(c).
- **Reading the sources.** OAI26lib is the formal library of the repository openai/math at commit
  25d68c0. Every path of a Locator line is under its folder lean/OAI/NumberTheory/EllipticRank, and a
  Locator line names files and declarations in plain type. The library is machine-written and
  unrefereed and is consulted as text; none of the files named contains sorry. Each theorem of
  1.1–4.21 is proved there by a declaration with a closed proof term, and *Status: T1* says that
  the route written in the section is complete from Mathlib, the cited sections of the named
  roadmaps and earlier sections; *Status: definitions* marks a section of definitions. OAI26TSF,
  the manuscript, is cited by printed number and page; its statements are compared, never used.

## Layer 1: clocks, budgets and the contracts

This layer fixes the clock and its orders of magnitude, the counting of bits, and the objects and
two contracts of the sampling theorem: beats, screens, readers, rigs, lasers, solving menus, nets,
expansion and ports, the sampling property and the synchrony property.

### 1.1 Clocks and their orders of magnitude

A *clock* c at G consists of L, g ∈ ℕˢ with 1 ≺ g (g is infinite), g ≤ L, 2^(L·g³) moderate at G,
and 2^((2^L)^10) ≤ horizonN. Put q = 2^L, t = L·g, S = 2^(L·g), M = 2^(L·g²), N = 2^(L·g³) and
d = res q ∈ G.R; "polynomial" means ≼_q 1. The clock is *fast* if 2^(t²) is moderate at G.

Prove:

- **(a)** 1 ≺ L, 1 ≺_L q, 1 ≺_q S, 1 ≺_S M and 1 ≺_M N. N is moderate at G and 1 ≺_M v(G), hence
  1 ≺_S v(G) and 1 ≺_q v(G). In G.R, 1 ≺ d and 1 ≺_d res M.
- **(b)** An internally finite A with |A|ₕ ≤ 2^n for some n ≼ q^10 is testable. If c is fast and
  n ≼ t², then 2^n is moderate at G.

*Proof route.* For infinite x ∈ ℕˢ, xⁿ < 2^x for every standard n (transfer of the fact that
mⁿ/2^m tends to 0, Mathlib `tendsto_pow_const_div_const_pow_of_one_lt`), so 1 ≺_x 2^x; for
1 ≤ x ≺ y, (2^x)ⁿ = 2^(nx) < 2^y for every standard n, so 1 ≺_(2^x) 2^y; and x ≤ 2ⁿ·y gives
2^x ≤ (2^y)^(2ⁿ). With x = L, infinite since 1 ≺ g ≤ L, and L ≺ L·g ≺ L·g² ≺ L·g³ (g infinite), this
gives the chain of (a). N ≤ v(G)^k for a standard k and N > Mⁿ for every standard n give
1 ≺_M v(G). res is monotone and multiplicative on moderate elements, which passes the relations to
G.R. (b) 2ⁿ ≼_(2^(q^10)) 1 and 2^(q^10) ≤ horizonN, so |A|ₕ ≼_H 1 and A is testable
(HyperfiniteLengthCategoriesPartII §1.2(e)); likewise 2ⁿ ≼_(2^(t²)) 1.

*Needs:* HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategories 3.7;
HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategoriesPartII 1.1;
HyperfiniteLengthCategoriesPartII 1.2; HyperfiniteLengthCategoriesPartII 2.6; Mathlib
`tendsto_pow_const_div_const_pow_of_one_lt`.

**Checks.**

- *g must be infinite.* With g = 2 the sizes collapse: S = q², so S ≼_q 1 and 1 ≺_q S fails. The
  hypothesis 1 ≺ g is what separates q, S, M and N.
- *The junk value of res.* res is 0 off the moderate elements. q ≤ N and N = 2^(L·g³) is moderate
  by hypothesis, so q is moderate and d = res q ≥ res(2ⁿ) = 2ⁿ for every standard n; without that
  hypothesis d could be res q = 0, and every relation ≺_d would collapse to ≺.

Comparison: OAI26TSF §11.1.1 (p. 294) fixes standard constants a, A, K ≥ 10, R, C, B and a large
integer d with e_j = exp((log d)^j) and e_3.2 ≤ N ≤ e_3.3; the clock puts q in the place of that d
(L = log₂ q), with every size a power of 2 in ℕˢ.

Status: T1. Locator: OAI26lib, SAM/Clock.lean (Clock, Clock.q, Clock.S, Clock.M, Clock.N, Clock.t,
Clock.Fast, Clock.L_trigger, Clock.N_trigger, Clock.M_trigger, Clock.S_trigger, Clock.q_trigger,
Clock.d, Clock.testable, Clock.depth).

### 1.2 Balanced maps, decks and bit budgets

- **(a)** *Balanced maps.* A map f : I → J is *balanced* when some bijection I ≅ J × K has first
  coordinate f, as in LogVolumesOfLabelledMatricesAndTheirModels §1.1, where bijections,
  projections, composites and products of balanced maps are shown to be balanced (its (a)). An
  internal map is balanced if ★ of this property holds, and these closure laws hold for internal
  maps by transfer. Prove: for finite I and J with |J| dividing |I| a balanced map I → J exists,
  and its internal form. For testable nonempty I and J, a balanced internal p : I →ᵢ J and legal f,
  avg_i f(p(i)) = avg_j f(j); for balanced p : I × J →ᵢ K, avg_k f(k) = avg_i avg_j f(p(i, j)); for
  balanced p : K →ᵢ I × J, avg_i avg_j f(i, j) = avg_k f(p(k)) (K testable and nonempty).
- **(b)** *Refreshing an entry.* If read : I → J and write : I × J → I are legal with
  read(write(i, j)) = j and write(write(i, j), read(i)) = i, then avg_i f(i) = avg_i avg_j f(write(i, j)).
  A *deck* of length n over J is an internal map [n] →ᵢ J; write(x, t, j) replaces entry t by j
  (and is the identity for t ≥ n); cap(x, t) keeps the entries before t and puts a fixed j₀
  elsewhere. For testable decks and testable J: avg_x f(x) = avg_x avg_j f(write(x, t, j)) for every
  t ∈ ℕˢ. Over Bit, avg f = (f(false) + f(true))/2.
- **(c)** *Bits.* I has b bits if |I|ₕ = 2^b, and budget R if it has n bits for some n ≼ R; *slim*
  means budget q⁴ and *tiny* budget q. A type with b bits is internally finite and nonempty; bits
  add under ×ᵢ and multiply by m for decks of length m; Bit has 1 bit and [2ⁿ] has n; if I has n
  bits and J has m ≤ n bits, a balanced I →ᵢ J exists. Slim and tiny types are testable, decks of
  length n ≼ q⁶ over a slim type are testable, a type with some number of bits and |I|ₕ ≼_q 1 is
  tiny, and Bit, [q] and [N] are tiny.

*Proof route.* (a) For divisibility, Mathlib `Fintype.equivOfCardEq` onto J × [|I|/|J|]; the
internal statements by transfer (HyperfiniteLengthCategories §2.5) of these facts and of
LogVolumesOfLabelledMatricesAndTheirModels §1.1(a); averages through I ≅ J × K (K testable and
nonempty) and the product rule of HyperfiniteLengthCategoriesPartII §4.12(d). (b) (i, j) ↦
(write(i, j), read(i)) is an involution of I × J, so the average over I × J of f(write(i, j)) is the
average of f; for decks, read is the entry at t. (c) Transfer of the cardinality of products and
of maps (Mathlib `Nat.card`); divisibility of powers of 2 and (a); testability by 1.1(b), since
n ≼ q⁴ and n·m ≼ q^10; if n were not ≼ q, 2ⁿ would exceed every standard power of q; [N] has
L·g³ ≤ L⁴ bits, and L⁴ ≼ q.

*Needs:* 1.1; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategories 3.6;
HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategories 4.11;
HyperfiniteLengthCategoriesPartII 4.12; LogVolumesOfLabelledMatricesAndTheirModels §1.1; Mathlib
`Fintype.equivOfCardEq`, `Nat.card`.

**Checks.**

- *Surjective is not balanced.* The map [3] → [2] sending 0, 1 to 0 and 2 to 1 is onto but has fibres
  of sizes 2 and 1. For f the indicator of 1, the average of f along it is 1/3, while
  avg_j f(j) = 1/2: the averaging law of (a) needs equal fibres.
- *Refreshing needs the second law.* On I = [3] and J = Bit let read(0) = false,
  read(1) = read(2) = true, write(i, false) = 0 and write(i, true) = 1. The first law holds, the
  second fails at i = 2 (write(write(2, j), true) = 1), and for f the indicator of 2 the left side
  of (b) is 1/3 while the right side is 0.
- *Budgets.* [N] has L·g³ ≤ L⁴ bits, and L⁴ ≤ 2^L = q since L is infinite, so [N] is tiny; [2^q]
  has q bits and is tiny, but [2^(q²)] is not, since q² ≼ q fails.

Status: T1. Locator: OAI26lib, SAM/Balance.lean (Balanced and its closure lemmas, the averaging
laws, the refresh law ravg_refresh), SAM/Turn.lean (the reorderings of iterated averages),
SAM/Deck.lean (Deck, Deck.write, cap, refresh),
SAM/Bits.lean (Bits, Slim, Tiny and their closure lemmas).

### 1.3 Beats, screens and readers

Fix a clock c. Define:

- **(a)** A *beat* on an object X is a legal w : ℤˢ → End(X) with w(0) = id, w(a + b) = w(a)∘w(b),
  w(N·s) = id for every s ∈ ℤˢ, w(N/2) = −id, and with ker(id + id) = ⊥ in X. A map f : X → Z
  *locks* a beat u on X to a beat v on Z if f∘u(a) = v(a)∘f for every a; U ∈ Sub X is *u-stable* if
  u(a)(U) ≤ U for every a.
- **(b)** A *screen* of an internal type A (not assumed testable) on X is a legal σ from the internal
  predicates on A to Sub X with σ(all) = ⊤, σ(none) = ⊥, σ(r) = σ(p) ⊓ σ(p′) whenever r has exactly
  the members common to p and p′, and σ(r) = σ(p) ⊔ σ(p′) whenever r has exactly the members of p or
  of p′.
- **(c)** *Readers.* For an internal x : α →ᵢ (I →ᵢ ℝˢ) and internal predicates good and θ on α,
  x *reads* θ on good within P ∈ ℝˢ if there are an internally finite internal type Q of states with
  |Q|ₕ ≤ P, a length n ∈ ℕˢ with n ≤ P and an internal state map s : ℕˢ →ᵢ α →ᵢ Q such that: all
  good labels have one state at time 0; for every time t < n and state h there is a coordinate
  i ∈ I such that two good labels in state h at time t whose i-th coordinates differ by at most 1/P
  have one state at time t + 1; and two good labels with one state at time n are both in θ or both
  outside θ.

A beat is an action of ℤ/N in which N/2 acts as −1 (4.19); a screen is a lattice map from internal
predicates; a reader is an automaton with at most P states and P steps that reads one coordinate
per step at precision 1/P.

*Needs:* 1.1; HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategories 3.7;
HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategories 4.10;
HyperfiniteLengthCategoriesPartIII 3.9; HyperfiniteLengthCategoriesPartIII 3.12.

**Checks.**

- *The sign action is not a beat.* w(a) = (−1)^a·id is periodic with period N, but N/2 = 2^(L·g³−1)
  is even, so w(N/2) = id; it is a beat only if id = −id, which with ker(id + id) = ⊥ forces X = 0.
  The defining law w(N/2) = −id excludes the actions of ℤ/2.
- *The zero object.* On X = 0 every endomorphism is 0 = id = −id, so w = 0 is a beat.
- *A screen of the empty type.* If A is empty, the predicates all and none coincide, so
  ⊤ = σ(all) = σ(none) = ⊥ and X = 0.
- *What a reader cannot do.* If two good labels have the same coordinates and θ contains exactly one
  of them, they share every state, so no reader reads θ on good within any P.

Comparison: OAI26TSF Definition 11.3 (p. 295) assigns projections to sets of labels, finitely
additively and with intersections going to products; a screen assigns subobjects. OAI26TSF §11.1.1
(p. 294) assumes 2 invertible in the category; a beat asks ker(id + id) = ⊥ on its object.

Status: definitions. Locator: OAI26lib, SAM/Rig.lean (Beat, Beat.Locks, Beat.Stable, Screen,
Reads).

### 1.4 Rigs and lasers

Let I (coordinates) and D (designs) be internal types and X, Z objects. Define:

- **(a)** A *rig* from X to Z consists of internal types A, B, C′ (input, control and output labels)
  with internal momenta x : A →ᵢ (I →ᵢ ℝˢ), y on B and z on C′; screens σ_x of A on X and σ_z of C′
  on Z; beats u on X and v on Z with every σ_x(l) u-stable and every σ_z(r) v-stable; and a legal
  map shift giving, for a design e ∈ D, an internal phase s : B →ᵢ ℤˢ and an internal predicate p on
  B, a map shift(e, s, p) : X → Z, such that:
  - (lock) shift(e, s, p) locks u to v;
  - (plus) shift(e, s, r) = shift(e, s, p) + shift(e, s, p′) when r has exactly the members of p or
    of p′ and p, p′ are disjoint;
  - (phase) shift(e, s′, p) = v(j)∘shift(e, s, p) if s′(b) = s(b) + j for every b in p;
  - (momentum) for internal predicates l on A and r on C′: if every c′ ∈ C′ for which some a in l
    and b in p have |x(a)_i − (z(c′)_i + y(b)_i)| ≤ 1/M for all i ∈ I lies in r, then
    shift(e, s, p)(σ_x(l)) ≤ σ_z(r).

  Its *bare map* at e is shift(e, 0, all). For θ : D →ᵢ (predicates on A),
  freq_θ(a) = ★(#{e : a ∈ θ(e)}/#D).
- **(b)** A *laser* of the rig with parameters P, p ∈ ℝˢ and h ∈ G.R: every coordinate of every
  x(a), y(b) and z(c′) has absolute value at most P; dim X ≤ res P; 0 ≤ p ≤ 1; and there are an
  internal θ : D →ᵢ (predicates on A) and an internal predicate good on A with
  - (coverage) p ≤ freq_θ(a) for every good a;
  - (reads) x reads θ(e) on good within P, for every e (1.3(c));
  - (loss) (dim X − dim σ_x(good)) + dim(σ_x(θ(e)) ⊓ ker bare(e)) ≤ h, for every e.

*Needs:* 1.1 and 1.3; HyperfiniteLengthCategoriesPartII 2.6.

**Checks.**

- *The loss is nonnegative when D is nonempty.* The first term of (loss) is dim X − dim W with W ≤ X
  and the second is a dimension, so every laser of a rig with a nonempty D has h ≥ 0, and the bound of
  1.5(c) (below, used by this Check only) is then nonnegative when ε ≥ 0. With D empty, (reads) and
  (loss) hold vacuously: on X = Z = 0 with the beats 0 (1.3, Checks), the screens constant at
  ⊤ = ⊥, labels with momenta 0 and the shift defined on the empty D, take θ the empty map,
  good = all and p = 0 (coverage reads 0 ≤ freq_θ(a) = ★(0/0) = 0); then (1, 0, h) is a laser for
  every h ∈ G.R, h = −1 included.
- *Coverage at p = 0.* Coverage holds for p = 0 whatever θ is; the content of a laser is the pair
  (coverage, loss) at a positive p.

Comparison: OAI26TSF Definition 11.3 (p. 295) imposes on records labelled (x, y, z), with
y ∈ [−2, 2]^d, the law x = z + y up to d^(−B) in each coordinate (untiled) or x = (1 − u)z + uy
(tiled); a rig has only the untiled law, with tolerance 1/M. The rank hypothesis before OAI26TSF
Theorem 11.6 (p. 296), p|V| − |ΔV| ≤ h for every V passing a threshold test, becomes coverage,
readers and loss, and |X| ≤ 10 becomes dim X ≤ res P.

Status: definitions. Locator: OAI26lib, SAM/Rig.lean (Rig, Rig.bare, Rig.freq, Rig.Laser).

### 1.5 Plays, choirs and solving menus

Define:

- **(a)** A *play* is an internal pair (e, φ) with e ∈ D and φ : (I →ᵢ ℝˢ) →ᵢ ℤˢ; a *choir* Γ of m
  rows is an internal map [m] →ᵢ ℕˢ →ᵢ plays. For a rig r, eval(e, φ) = shift(e, φ∘y, all). For
  small [k] put X^k = Πₕ over [k] of X; for a choir Γ and small [m], run_k(Γ) : X^k → Z^m is the map
  whose entry from column j ∈ [k] to row i ∈ [m] is eval(Γ(i, j)).
- **(b)** A *menu* 𝔐 with m rows is a testable nonempty internal type of seeds with an internal
  trial map from seeds to choirs of m rows.
- **(c)** *Solving.* A menu 𝔐 with m rows ([m] small) *solves* (V, c, P, ε), ε ∈ G.R, if for every
  k with [k] small, all objects X and Z, every rig r from X to Z, all p ∈ ℝˢ and h ∈ G.R such that
  r has a laser with parameters (P, p, h) and k ≤ p·m, every map f : X^k → V with ker f = ⊥, and
  every b ∈ G.R with b ≥ 0 and res m ≤ b², some seed s has
  `dim ker run_k(trial(s)) ≤ res(m)·h + b·dim X + ε`.
  One testable menu thus serves every rig, laser, k, embedding f and b.

*Needs:* 1.4; HyperfiniteLengthCategoriesPartII 2.7; HyperfiniteLengthCategoriesPartII 4.12;
HyperfiniteLengthCategoriesPartIII 3.12; HyperfiniteLengthCategoriesPartIII 4.15;
HyperfiniteLengthCategoriesPartIII 4.16.

**Checks.**

- *No columns.* For k = 0, X^0 = Πₕ over the empty type is the zero object, the kernel of run_0 has
  dimension 0, and the bound holds for every ε ≥ 0 because b·dim X ≥ 0 and res(m)·h ≥ 0: a menu with
  m ≥ 1 rows has a choir, hence a play, so D is nonempty and h ≥ 0 (1.4, Checks), and for m = 0 the
  term is 0. The content of solving is in k up to p·m.

Comparison: OAI26TSF Definition 11.4 (p. 295) has queries with entries in {−1, 0, 1} as functions
of y; here the entries are integer phases acting through v, the phase N/2 acting as the sign −1.

Status: definitions. Locator: OAI26lib, SAM/Rig.lean (Play, Choir, Stage, Rig.eval, Rig.run, Menu,
Menu.Solves).

### 1.6 Nets, expansion and ports

- **(a)** A *net* with vertices I and seeds J is an internal p : J →ᵢ HPerm(I). For testable
  nonempty I, J and F : I → flags of V, put
  `variance(F) = avg_i avg_i′ d(F(i), F(i′))²` and
  `edge(p, F) = avg_j avg_i d(F(i), F(p(j)(i)))²`.
- **(b)** p *expands* on V at ω ∈ G.R if variance(F) ≤ₐ_ω 100·edge(p, F) for every legal F with
  every F(i) within [0, 1].
- **(c)** *Ports.* Port(c, V) says: there are testable nonempty internal types I and J, and h, s ∈ ℕˢ
  with 2^50 ≤ h ≤ q, 2^40·s ≤ h, |I|ₕ = 2^h and |J|ₕ = 2^s, and a net with vertices I and seeds J
  expanding on V at d = res q.

*Needs:* 1.1; HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategories 3.8;
HyperfiniteLengthCategoriesPartII 1.1; HyperfiniteLengthCategoriesPartII 4.12;
HyperfiniteLengthCategoriesPartII 5.14; HyperfiniteLengthCategoriesPartIV 1.2;
HyperfiniteLengthCategoriesPartVI 3.10.

**Checks.**

- *One vertex.* On a single vertex variance(F) = 0 = edge(p, F), and every net expands.
- *Identity nets do not expand.* On I = Bit with p(j) = id for every seed, F = (const_0, const_1)
  has edge(p, F) = 0 and variance(F) = (0 + dim V + dim V + 0)/4 = dim V/2, so p does not expand on V
  at d unless dim V ≺_d 1. Expansion is a property of the permutations, not of the vertex count.
- *An invariant subset.* If every p(j) maps a nonempty proper internal subset W of I onto
  itself, F equal to const_0 on W and const_1 off it has edge(p, F) = 0 and
  variance(F) = 2·w(1 − w)·dim V with w = res(|W|ₕ/|I|ₕ); so p does not expand on V at d when
  w(1 − w)·dim V is not ≺_d 1.
- *A negligible invariant subset.* An invariant subset whose density is ≺_d 1 need not prevent
  expansion. On I = [M] with seeds [M − 1], let p(j) fix 0 and move the other M − 1 vertices
  cyclically by j steps, so that W = {0} is invariant with w = 1/res M. For F within [0, 1] and Σ₀ the
  sum of d(F(i), F(i′))² over i, i′ ≠ 0, edge(p, F) = Σ₀/(res(M)·res(M − 1)) ≥ Σ₀/res(M)², as p(j)(i)
  runs once through the vertices other than 0 when j runs (i ≠ 0); and
  variance(F) ≤ Σ₀/res(M)² + 2·dim V/res M, the squared distances being at most dim V within [0, 1]
  (2.8(d), used by this Check only). As 1 ≺_d res M (1.1(a)), variance(F) ≤ₐ_d edge(p, F)
  whenever dim V ≼_d 1, so p expands on V at d, for instance when dim V = 1, which is not ≺_d 1.

Comparison: (b) has the form of the Poincaré inequality Var ≤ γ·E of MetricPoincareInequalities
§1.1(a), with exponent 2 and γ = 100, for the kernel of the permutation p(j) with j uniform
(MetricPoincareInequalities, Conventions), for legal maps into the flags within [0, 1] with the
distance d, with residue averages over hyperfinite types and an error ≺_ω 1; it is not an instance
of it. OAI26TSF's graph inequality (11.1) (p. 295) asks E_indep dist² ≤ K²·E_edge dist² + d^(−B),
K ≥ 10, for a graph on bit strings of each length 0, …, H with seeds of at most H/L^10 fair bits; a
port is one net of one size h with at most h/2^40 seed bits and the constant 100; nets of every
slim size come from it in 3.18.

Status: definitions. Locator: OAI26lib, SAM/Port.lean (Net, variance, edge, Expands, Port).

### 1.7 The sampling and synchrony properties

- **(a)** *The sampling property.* Sampling(c, V) says: if c is fast, Port(c, V) holds and
  dim V ≼_d 1, then for all internally finite (hyperfinite) internal types I and D whose internal
  cardinalities are powers of 2 (2^s with s ∈ ℕˢ) and ≼_q 1, all P ∈ ℝˢ with 2 ≤ P ≼_q 1, all
  ε ∈ G.R with ε > 0 and 1 ≼_d ε, and every standard a ∈ ℕ with [q^a] small, some menu with q^a
  rows solves (V, c, P, ε). With G, the signature, C, c and V fixed, the menu depends on I, D, P, ε
  and a only, and is chosen before k, X, Z, the rig, p, h, f and b of 1.5(c).
- **(b)** *Echoes.* For a, b ∈ [N] and n ∈ ℕˢ put phase(a, b, n) = a·n + b·n² ∈ ℤˢ. For small I, a
  beat v on Z, an internal num : I →ᵢ ℕˢ and maps f_i : X → Z, put
  `echo(a, b) = Σ_i v(phase(a, b, num(i)))∘f_i`.
- **(c)** *The synchrony property.* Synchrony(c, C) says: if [N] is small and nonempty, then for all
  objects X and Z, small I, beats u on X and v on Z, injective internal num with every num(i) ≼_q 1,
  legal f with every f_i locking u to v, and u-stable U with dim U ≼_d 1: for every j ∈ I,
  `dim f_j(U) ≤ₐ_d avg_(a∈[N]) avg_(b∈[N]) dim echo(a, b)(U)`.

Sampling(c, V) holds for every scale, signature, length category, clock and object: this is the
sampling theorem, proved in the collection's Lean development and stated in the second part of
this roadmap, SamplingFromExpandingNetsPartII §4.19(b). Synchrony(c, C) is proved in 4.21. The
hypothesis of (c) that [N] is small and nonempty holds for every clock: N = 2^(L·g³) ≥ 1 is
moderate at G (1.1(a)), and [n] is small for moderate n
(HyperfiniteLengthCategoriesPartII §4.12(a)). It is kept as the collection's form of the property.

*Needs:* 1.1, 1.3, 1.4, 1.5 and 1.6; HyperfiniteLengthCategoriesPartII 4.12;
HyperfiniteLengthCategoriesPartII 5.14; HyperfiniteLengthCategoriesPartIII 4.16.

**Checks.**

- *One context.* If I is a single point j, echo(a, b) = v(phase(a, b, num(j)))∘f_j and v(·) is
  invertible, so every dim echo(a, b)(U) equals dim f_j(U) and (c) holds with equality.
- *Injectivity is needed.* If I = {i, j} with num(i) = num(j) and f_i = −f_j, the two terms cancel
  and every echo(a, b) is 0, so the conclusion of (c) fails as soon as dim f_j(U) is not ≺_d 1.
- *The phase.* phase(1, 0, 2) = 2 and phase(0, 1, 2) = 4: a multiplies num(i) and b multiplies
  num(i)², so the two variables are not interchangeable; phase(1, 1, 2) = 6.

Comparison: (a) differs from OAI26TSF Theorem 11.6 "Sampling" (p. 296) in five ways: a kernel bound
for one seed, where the manuscript bounds p|X| − E rank M/N ≤ h + d^(−a) in expectation over a seed
of H fair bits; a laser in place of the threshold test; no tiled case; one expanding net with the
constant 100 in place of (11.1) for every length with K²; and dim X ≤ res P in place of |X| ≤ 10.
For (c): in the proof of OAI26TSF Theorem 12.9 (p. 338), the paragraph "One matrix for all
occurrences of a bit" of §12.4.2 (p. 346) interpolates the matrices of the contexts by a
polynomial in a sample point and averages over the samples with a triangular rank bound; here
context i is phased by a·num(i) + b·num(i)² in ℤ/N and the average is over (a, b).

Status: definitions. Locator: OAI26lib, SAM/Spec.lean (Sampling, phaseShift, echo, Synchrony);
SAM/Sampling.lean (sampling, the sampling theorem).

### Examples

- Bit, [q] and [N] are tiny and [2^(q⁴)] is slim (1.2(c)); a deck of length q over [N] has
  L·g³·q ≤ L⁴·q bits, which is ≼ q², so it is slim and testable.
- On I = Bit the swap net (one seed, p = the transposition) has edge(p, F) = d(F(0), F(1))² and
  variance(F) = d(F(0), F(1))²/2, so it expands on every V: variance ≤ 100·edge exactly.

### Dependencies

- 1.1: HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategories 3.7;
  HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategoriesPartII 1.1;
  HyperfiniteLengthCategoriesPartII 1.2; HyperfiniteLengthCategoriesPartII 2.6.
- 1.2: 1.1; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategories 3.6;
  HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategories 4.11;
  HyperfiniteLengthCategoriesPartII 4.12; LogVolumesOfLabelledMatricesAndTheirModels §1.1.
- 1.3: 1.1; HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategories 3.7;
  HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategories 4.10;
  HyperfiniteLengthCategoriesPartIII 3.9; HyperfiniteLengthCategoriesPartIII 3.12.
- 1.4: 1.1 and 1.3; HyperfiniteLengthCategoriesPartII 2.6.
- 1.5: 1.4; HyperfiniteLengthCategoriesPartII 2.7; HyperfiniteLengthCategoriesPartII 4.12;
  HyperfiniteLengthCategoriesPartIII 3.12; HyperfiniteLengthCategoriesPartIII 4.15;
  HyperfiniteLengthCategoriesPartIII 4.16.
- 1.6: 1.1; HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategories 3.8;
  HyperfiniteLengthCategoriesPartII 1.1; HyperfiniteLengthCategoriesPartII 4.12;
  HyperfiniteLengthCategoriesPartII 5.14; HyperfiniteLengthCategoriesPartIV 1.2;
  HyperfiniteLengthCategoriesPartVI 3.10.
- 1.7: 1.1 and 1.3–1.6; HyperfiniteLengthCategoriesPartII 4.12;
  HyperfiniteLengthCategoriesPartII 5.14; HyperfiniteLengthCategoriesPartIII 4.16.

MetricPoincareInequalities §1.1 is named in 1.6 for comparison only.

## Layer 2: gossip and midpoint programs on flags

This layer runs midpoint averaging along permutations (gossip) on families of flags: the
inequalities of one round, lazy walks and laws of gossip, telescoping and geometric decay at a
clock, embeddings and the stability of prices, and then the exact execution of midpoint
recursions as legal flags (marks, tree games, traces, casts and runs along a ranked graph), which
gives gossip runs and the consensus bound.

### 2.8 Distances, gaps and one round of gossip

For flags X, Y, Z of V and a > 0 in G.R, prove

    d(X, Z)² ≤ d(Y, Z)² + a·d(X, Z)² + a⁻¹·d(X, Y)²   and   d(X, Z)² ≤ 2d(X, Y)² + 2d(Y, Z)².

For families F, H : I → flags put gap(F, H) = avg_i d(F(i), H(i))². Prove:

- **(a)** gap is symmetric, nonnegative and 0 on the diagonal; gap(F, A) ≤ 2gap(F, H) + 2gap(H, A)
  and gap(F, A) ≤ gap(H, A) + a·gap(F, A) + a⁻¹·gap(F, H); variance(F) ≥ 0 and
  variance(F) ≤ variance(H) + a·variance(F) + 4a⁻¹·gap(F, H); for σ ∈ HPerm(I),
  gap(A, A∘σ) ≤ 6gap(A, B) + 4gap(B, B∘σ).
- **(b)** For F on I × J: variance(F) ≤ 2avg_i variance(F(i, ·)) + 2avg_j variance(F(·, j)).
- **(c)** *One round.* For g ∈ HPerm(I) put gossip(g, F)(i) = mid(F(i), F(g(i))). Then
  gap(gossip(g, F), A) ≤ (gap(F, A) + gap(F∘g, A))/2 − gap(F, F∘g)/4;
  avg_i d(X, gossip(g, F)(i))² ≤ avg_i d(X, F(i))² − gap(F, F∘g)/4 for every flag X; and
  variance(gossip(g, F)) ≤ variance(F) − gap(F, F∘g)/2.
- **(d)** For moderate a, X ≤ shift(Y, a) and Y ≤ shift(X, a) give d(X, Y)² ≤ res(a)²·dim V. Flags
  within [0, 1] have d(X, Y)² ≤ dim V, so variance(F) ≤ dim V when every F(i) is within [0, 1].

*Proof route.* With z = d(X, Z) ≤ x + y (x = d(Y, Z), y = d(X, Y), the triangle inequality):
a·z² ≤ a·z·x + a·z·y ≤ (a·x² + a·z²)/2 + (a²·z² + y²)/2, by a(x − z)² ≥ 0 and (az − y)² ≥ 0; divide
by a. The second inequality from (x − y)² ≥ 0. (a) Termwise, then avg is monotone and linear
(HyperfiniteLengthCategoriesPartII §4.12). For the variance, d(F(i), F(j)) ≤ d(H(i), H(j)) +
d(F(i), H(i)) + d(F(j), H(j)) and (y₁ + y₂)² ≤ 2y₁² + 2y₂². For σ: gap(A, A∘σ) ≤ 2gap(A, B) +
4gap(B, B∘σ) + 4gap(B∘σ, A∘σ), and the last term is gap(B, A) after reindexing along σ. (b)
d(F(i, j), F(k, s))² ≤ 2d(F(i, j), F(k, j))² + 2d(F(k, j), F(k, s))², averaged over i, j, k, s. (c) The
CN inequality termwise; avg_i d(X, F(g(i)))² = avg_i d(X, F(i))² by reindexing; for the variance,
the second claim at X = gossip(g, F)(i′), exchange of the averages, and the second claim again at
X = F(i). (d) In the joint frame of X and Y (HyperfiniteLengthCategoriesPartIV §3.9) the codes satisfy
|x_i − y_i| ≤ a at the atoms of positive mass (HyperfiniteLengthCategoriesPartIV §3.8), and the bound is
HyperfiniteLengthCategoriesPartVI §4.12; within [0, 1], X ≤ shift(Y, 1), as shift(Y, 1)_t = Y_(t−1) = ⊤
for t ≤ 1 and X_t = ⊥ for t > 1.

*Needs:* 1.2 and 1.6; HyperfiniteLengthCategoriesPartII 4.12;
HyperfiniteLengthCategoriesPartII 5.14; HyperfiniteLengthCategoriesPartIV 1.4;
HyperfiniteLengthCategoriesPartIV 3.8; HyperfiniteLengthCategoriesPartIV 3.9;
HyperfiniteLengthCategoriesPartVI 4.12; HyperfiniteLengthCategoriesPartVI 4.13.

**Checks.**

- *One vertex.* On a single vertex variance(F) = 0 and gap(F, F∘g) = 0.
- *Two vertices and the swap.* For F = (const_0, const_1) and g the swap, gossip(g, F) has both
  entries mid(const_0, const_1) = const_(1/2); variance(F) = dim V/2, gap(F, F∘g) = dim V and
  variance(gossip(g, F)) = 0 = dim V/2 − dim V/2, so the third inequality of (c) is an equality.
- *The term a·d(X, Z)² is needed.* For X = const_0, Y = const_(1/2), Z = const_1 the squared distances
  are dim V, dim V/4 and dim V/4; at a = 1 the first inequality reads dim V ≤ dim V/4 + dim V + dim V/4,
  while without its middle term it would read dim V ≤ dim V/2, which is false when dim V > 0.
- *(d) is attained.* const_0 and const_1 are within [0, 1] at squared distance exactly dim V.

Comparison: (c) is MetricPoincareInequalities §2.5(a)–(b) by the same argument, the flags with d
and mid forming a CN space with values in G.R (MetricPoincareInequalities §2.4 and its Conventions
on ordered fields), with residue averages over hyperfinite I; (b) is the first inequality of
MetricPoincareInequalities §3.8(c), and the last inequality of (a) is the shift step in the route of
MetricPoincareInequalities §3.8(d), in the same setting and by the same arguments.

Status: T1. Locator: OAI26lib, SAM/Gossip.lean (gossip, the one-round inequalities,
variance_gossip), SAM/Price.lean (variance_pair, gap_shift), SAM/Marks.lean (the rounding bound of
(d)), SAM/Decouple.lean (variance_bound).

### 2.9 Lazy walks and gossip in law

Let p be a net with vertices I and seeds J. A *trail* of length n is a deck of length n over J × Bit;
in (a), (b)(ii) and (b)(iv), which average over trails, the trails of length n are assumed testable.
walk(p, x, s) ∈ HPerm(I) applies, for r < min(s, n) in
increasing order, p(j_r) if the bit b_r is true and the identity otherwise, where (j_r, b_r) = x(r).
stroll_n(p) is the net with seeds [n] × trails of length n and (s, x) ↦ walk(p, x, s): the lazy walk
stopped at a uniform time below n.

- **(a)** For s < n, i ∈ I and legal f : I → G.R:
  avg_x f(walk(p, x, s + 1)(i)) = avg_x avg_j (f(w) + f(p(j)(w)))/2 with w = walk(p, x, s)(i).
- **(b)** A *gossip law* of p of length n on a testable nonempty D is a legal
  Y : ℕˢ → D → (I → flags) with avg_e q(Y_0(e), Y_(s+1)(e)) = avg_e avg_j q(Y_0(e), gossip(p(j), Y_s(e)))
  for every s < n and every legal q of two families. Then:
  - (i) avg_e variance(Y_(s+1)(e)) ≤ avg_e variance(Y_s(e)) − avg_e edge(p, Y_s(e))/2 for s < n;
  - (ii) for i ∈ I, a legal cost C(F₀, X) with C(F₀, mid(X, X′)) ≤ (C(F₀, X) + C(F₀, X′))/2, and
    moderate k ≤ n: avg_e C(Y_0(e), Y_k(e)(i)) ≤ avg_e avg_x C(Y_0(e), Y_0(e)(walk(p, x, k)(i)));
  - (iii) if [n] is small and nonempty and res n > 0:
    res(n)·avg_(s∈[n]) avg_e edge(p, Y_s(e)) ≤ 2avg_e variance(Y_0(e));
  - (iv) if [n] is small and nonempty:
    avg_(s∈[n]) avg_e gap(Y_s(e), Y_0(e)) ≤ avg_e edge(stroll_n(p), Y_0(e)).

*Proof route.* (a) Refresh entry s of the trail (1.2(b)): walk(p, x, s) does not depend on it, and
averaging over the new entry (j, b) averages the bit (1.2(b) over Bit). (i) The law with q the
variance of the second family, and 2.8(c). (ii) φ(r) = avg_e avg_x C(Y_0(e), Y_r(e)(walk(p, x, k − r)(i)))
is legal and φ(r + 1) ≤ φ(r) for r < k: the law turns Y_(r+1) into the gossip of Y_r, midpoint
convexity splits each midpoint, and (a) for the walk of length k − r recombines the two halves; the
exact descent over the moderate range (HyperfiniteLengthCategoriesPartII §4.13(e)) gives
φ(k) ≤ φ(0). (iii) Sum (i) over s < n (HyperfiniteLengthCategoriesPartII §4.13(e)) and use
variance ≥ 0. (iv) (ii) with C(F₀, X) = d(F₀(i), X)², midpoint convex by the CN inequality, and k = s,
averaged over i and s.

*Needs:* 1.2, 1.6 and 2.8; HyperfiniteLengthCategories 4.11; HyperfiniteLengthCategoriesPartII 4.12;
HyperfiniteLengthCategoriesPartII 4.13; HyperfiniteLengthCategoriesPartII 5.14.

**Checks.**

- *Identity seeds.* If every p(j) is the identity, walk(p, x, s) is the identity, both sides of (a)
  are f(i), gossip(p(j), F) = mid(F, F) = F, and the law gives avg_e gap(Y_s(e), Y_0(e)) = 0, as (iv)
  says with edge(stroll_n(p), ·) = 0.
- *The stopping time starts at 0.* stroll_1(p) is the identity net: its only stopping time is 0 and
  the walk of length 0 is the identity, as the Cesàro average of one term is the identity matrix in
  MetricPoincareInequalities, Conventions.

Comparison: (b) is MetricPoincareInequalities §2.6 (the first step of its (b), and its (c)) and
MetricPoincareInequalities §2.7(b)–(c) by the same arguments, in the form with joint laws of pairs
that the Conventions of MetricPoincareInequalities allow; stroll_n is its Cesàro average S_n.
OAI26TSF Definition 11.11 (p. 301) and the text after it use the same lazy walk, which stays or
steps with probability 1/2.

Status: T1. Locator: OAI26lib, SAM/Walk.lean (Hop, Trail, walk, walk_step, Wind, Wind.drop,
Wind.compare, Wind.range_drop, TimeTrail, stroll, Wind.range_gap).

### 2.10 Telescoping at a clock; geometric decay

Let f : ℕˢ → G.R be legal and n ≼_q 1. Prove:

- **(a)** If f(i + 1) ≤ₐ_d f(i) for every i < n, then f(n) ≤ₐ_d f(0); likewise with ≥. If 0 ≤ a ≤ 1 in
  ℝˢ and f(i + 1) ≤ₐ_d res(a)·f(i) for every i < n, then f(n) ≤ₐ_d res(aⁿ)·f(0); if
  res(a)·f(i) ≤ₐ_d f(i + 1) for every i < n, then res(aⁿ)·f(0) ≤ₐ_d f(n).
- **(b)** If 0 < a < 1 and neither a nor 1 − a is infinitesimal, then for every m ∈ ℕˢ,
  a^(−m) ≼_(2^m) 1 and 2^m ≼_(a^(−m)) 1. Hence res(a^t) ≺_d 1; for m ≼ L, 0 < res(a^m) ≤ 1 and
  1 ≼_d res(a^m); and res(a^L) ≺ 1 and d ≼_(1/res(a^L)) 1.

*Proof route.* (a) f(n) − f(0) is the sum of the steps over [n] (HyperfiniteLengthCategoriesPartII
§4.13(e)); their positive parts form a legal family on the small type [n] whose maximum
(HyperfiniteLengthCategoriesPartII §3.8) is ≺_d 1, and the sum is at most res(n) ≼_d 1 times that
maximum. Decay: apply this to g_i·f(i) with g_i = res(a^(n−i)) ∈ [0, 1], since g_i = g_(i+1)·res(a) and
a factor in [0, 1] keeps ≤ₐ_d. (b) a ≥ 2^(−k) for a standard k gives a^(−m) ≤ (2^m)^k; 1/a ≥ 1 + 2^(−j)
for a standard j gives (1/a)^(2^j) ≥ 2 by Bernoulli's inequality (Mathlib `one_add_mul_le_pow`), so
2^m ≤ (a^(−m))^(2^j). Then 2^t = S with 1 ≺_q S; 2^m ≼_q 1 for m ≼ L (1.1); and 2^L = q with 1 ≺ q.

*Needs:* 1.1; HyperfiniteLengthCategoriesPartII 1.1; HyperfiniteLengthCategoriesPartII 2.6;
HyperfiniteLengthCategoriesPartII 3.8; HyperfiniteLengthCategoriesPartII 4.12;
HyperfiniteLengthCategoriesPartII 4.13; Mathlib `one_add_mul_le_pow`.

**Checks.**

- *The length must be polynomial.* f(i) = res(min(i, M))/res(M) is legal, with steps 1/res(M) ≺_d 1
  for i < M, so f(i + 1) ≤ₐ_d f(i) for every i < M; but f(M) = 1 and f(0) = 0. The conclusion of (a)
  fails at n = M, which is not ≼_q 1.
- *Decay, computed.* For a = 1/2 and f(i) = res(2^(−i)), f(i + 1) = res(a)·f(i) exactly, and
  f(3) = 1/8 = res(a³)·f(0).
- *(b) at a = 1/2.* a^(−m) = 2^m, so both relations of (b) hold with exponent 1, and
  res((1/2)^t) = res(1/S) ≺_d 1 because 1 ≺_q S.

Comparison: elementary.

Status: T1. Locator: OAI26lib, SAM/Decay.lean (decay, decay_mod, decay_gap and the comparisons of
(b)).

### 2.11 Embeddings and expansion defects

Let ω ∈ G.R be an error scale; 3.18 uses ω = d.

- **(a)** For f : X → V with ker f = ⊥ and flags F, H of X within [0, 1], the flag F′ = feed(F, f, 0)
  of V (cuts f(F_t) for t > 0 and ⊤ for t ≤ 0) is within [0, 1], moment(F′, f(U)) = moment(F, U),
  pair(F′, H′) = pair(F, H) and d(F′, H′) = d(F, H). X *embeds* in V if such an f exists; embedding is
  transitive and gives dim X ≤ dim V. If p expands on V at ω and X embeds in V, then p expands on X
  at ω.
- **(b)** Put price(p, F) = variance(F) − 100·edge(p, F). If d(F(i), A(i))² ≺_ω 1 for every i, every
  F(i) is within [0, 1] and dim V ≼_ω 1, then price(p, F) =ₐ_ω price(p, A). variance is invariant under
  internal bijections and balanced maps of the vertices; edge is invariant under reseeding by a
  balanced map and under a bijection of the vertices that intertwines two nets.

*Proof route.* (a) Levelwise (HyperfiniteLengthCategoriesPartIV §2.6): for t ≤ 0 both densities vanish;
for t > 0, f(U) ⊓ f(F_t) = f(U ⊓ F_t), as f⁻¹(f(F_t)) = F_t, and f preserves dim
(HyperfiniteLengthCategoriesPartIII §3.12); pair is the lift of moment, and d² by
HyperfiniteLengthCategoriesPartVI §3.10; apply the expansion on V to F′. (b) Termwise
d(F(i), F(j))² =ₐ_ω d(A(i), A(j))² from the triangle inequality and u² − v² = (u − v)(u + v), with
d(F(i), F(j))² ≤ dim V ≼_ω 1 (2.8(d)); the invariances by 1.2(a).

*Needs:* 1.2, 1.6 and 2.8; HyperfiniteLengthCategoriesPartIII 3.12;
HyperfiniteLengthCategoriesPartIV 2.6; HyperfiniteLengthCategoriesPartIV 3.10;
HyperfiniteLengthCategoriesPartIV 3.11; HyperfiniteLengthCategoriesPartVI 3.10.

**Checks.**

- *The identity embedding.* For f = id and F within [0, 1], F_t is already ⊤ for t ≤ 0, so
  feed(F, id, 0) = F.
- *A price.* Let dim V > 0. On I = Bit with the swap net and F = (const_0, const_1),
  price = dim V/2 − 100·dim V < 0; the identity net gives price = dim V/2 > 0, the defect that
  expansion forbids up to ≺_ω 1.

Comparison: (a) is the argument of MetricPoincareInequalities §1.3(a) (isometric maps of targets)
for the map F ↦ F′.

Status: T1. Locator: OAI26lib, SAM/Embed.lean (Embeds, Expands.base), SAM/Price.lean (price,
price_near and the invariances).

### 2.12 Marks

*Marks* of denominator m > 0 are a legal antitone U : ℕˢ → Sub V with U(0) = ⊤. For m ≤ M′ with
[M′ + 1] small, flag(U) is the span (HyperfiniteLengthCategoriesPartIV §1.4(a)) over j ∈ [M′ + 1] of the
weights min(j, m)/m and the subobjects U(min(j, m)). A flag X *shows* U if X_t ≤ S′ holds exactly
when U(k) ≤ S′ for every k ≤ m with t ≤ k/m.

- **(a)** flag(U) shows U. If X shows U, then X is within [0, 1]; an endomorphism preserving every
  U(k) preserves every X_t; for a ≤ 1 some k ≤ m has a ≤ k/m and X_a ≤ U(k); and if U(k) = F_(k/m)
  for a flag F within [0, 1], then d(X, F)² ≤ res(1/m)²·dim V.
- **(b)** If X shows A and Y shows B (denominator m), Z shows U (denominator 2m), m ≤ M′, and
  U(k) = ⋁_(j∈[M′+1]) A(l) ⊓ B(k − l) with l = max(k − m, min(k, m, j)), then Z = mid(X, Y).

*Proof route.* (a) The join criterion of the span; rounding: X ≤ shift(F, 1/m) and
F ≤ shift(X, 1/m) (with k = ⌊t·m⌋), then 2.8(d). (b) l runs over the splits k = l + (k − l) with both
parts at most m, and k/(2m) = (l/m + (k − l)/m)/2; mid(X, Y)_t = (X + Y)_(2t), whose cut is ≤ S′
exactly when X_a ⊓ Y_b ≤ S′ whenever 2t ≤ a + b (HyperfiniteLengthCategoriesPartIV §1.4(d)).
Z ≤ mid(X, Y): A(l) ⊓ B(k − l) ≤ X_(l/m) ⊓ Y_((k−l)/m). mid(X, Y) ≤ Z: for a, b ≤ 1 with 2t ≤ a + b
(otherwise the meet is ⊥) take the witnesses i, j of (a); then t ≤ (i + j)/(2m), and A(i) ⊓ B(j) is
the term of U(i + j) at the index i.

*Needs:* 2.8; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartIV 1.2;
HyperfiniteLengthCategoriesPartIV 1.4.

**Checks.**

- *Denominator 1.* For m = 1, U(0) = ⊤ and U(1) = W, flag(U) has cuts ⊤ for t ≤ 0, W for 0 < t ≤ 1
  and ⊥ for t > 1; the values U(k) for k > m play no role.
- *Constant marks.* If U(k) = ⊤ for every k, flag(U) = const_1; the mid of const_1 with itself is
  const_1, and the marks of (b) are again constant ⊤.

Comparison: the collection's own discretisation on a grid of denominator m.

Status: T1. Locator: OAI26lib, SAM/Marks.lean (Holds, Marks, Marks.flag, Shows, Shows.merge).

### 2.13 Tree games

For an internal type J and n ∈ ℕˢ, Path_n(J) = ★(lists in J × Bit of length at most n), with nil,
len, cons and snoc; it is small if J is internally finite and (2|J|ₕ + 1)ⁿ is moderate. A *rule* is
an internal r : ℕˢ →ᵢ I →ᵢ J →ᵢ Bit →ᵢ I; target(nil, i) = i and
target(cons(j, b, p), i) = target(p, r(len p, i, j, b)) for len p < n (cons and snoc leave a path of
length n unchanged). For legal X : I → Sub V, with J and Path_n(J) small, game(s, i) ∈ Sub V is the
image under evaluation at nil of the subobject of Πₕ over paths of V consisting of the families y
with y_p ∈ X(target(p, i)) when len p = s and, when len p < s, Σ_j y(snoc(p, j, left)) = y_p and
y(snoc(p, j, left)) = y(snoc(p, j, right)) for every j.

- **(a)** game(0, i) = X(i), and for s < n,
  game(s + 1, i) = ⋁_j (game(s, r(s, i, j, left)) ⊓ game(s, r(s, i, j, right))).
- **(b)** If X(target(p, i)) ≤ X(target(p, k)) for all paths p of length s, then
  game(s, i) ≤ game(s, k); an endomorphism preserving every X(i′) preserves every game(s, i); if J is
  nonempty, s ≤ n and X(target(p, i)) = ⊤ for all paths of length s, then game(s, i) = ⊤.

*Proof route.* x ∈ game(s, i) if and only if a legal family y with y_nil = x satisfies the three
conditions (HyperfiniteLengthCategoriesPartIII §§4.15 and 4.16). (a) ≤: x = Σ_j y(cons(j, left, nil)), and
for each j and b, p ↦ y(cons(j, b, p)) is such a family at s from r(s, i, j, b), the values for left
and right agreeing. ≥: for fixed j and x in both games, with families y and y′, the family equal to x
at nil, to y(p) at cons(j, left, p), to y′(p) at cons(j, right, p) and to 0 on other first letters
works at s + 1. (b) Transport the families: unchanged; through the endomorphism; x on the paths
with one fixed letter and 0 elsewhere.

*Needs:* HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategories 3.6;
HyperfiniteLengthCategories 4.11; HyperfiniteLengthCategoriesPartII 1.2;
HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartIII 3.12;
HyperfiniteLengthCategoriesPartIII 4.15; HyperfiniteLengthCategoriesPartIII 4.16.

**Checks.**

- *One round.* By (a), game(1, i) = ⋁_j (X(r(0, i, j, left)) ⊓ X(r(0, i, j, right))). From the
  definition, for n ≥ 1, J a single letter j, r(0, i, j, left) = i₁ and r(0, i, j, right) = i₂ with
  X(i₁) ≠ ⊥ and X(i₁) ⊓ X(i₂) = ⊥: a family y for game(1, i) has
  y_nil = y(snoc(nil, j, left)) = y(snoc(nil, j, right)), which lies in X(i₁) and in X(i₂), so
  game(1, i) = ⊥, as (a) says; a model that joined or summed the two branches would give
  X(i₁) ⊔ X(i₂) ≠ ⊥.
- *No letters.* If J is empty, the join in (a) is empty and game(1, i) = ⊥ even when X = ⊤: the last
  clause of (b) needs J nonempty.

Comparison: the collection's own; an iterated join of meets realised as one legal subobject.

Status: T1. Locator: OAI26lib, SAM/Unroll.lean (Path, target, game, game_zero, game_succ, game_mono,
game_stable, game_full).

### 2.14 Midpoint programs: traces, casts and runs on ranked graphs

Let c be a clock, dim V ≼_d 1, and X : I → flags of V legal with every X(i) within [0, 1]. A flag is
*held* if it is held by every endomorphism of V that holds every X(i).

- **(a)** *Traces.* For internal a, b : ℕˢ →ᵢ I →ᵢ I and n ∈ ℕˢ, a *trace* is a legal
  Y : ℕˢ → I → flags, every Y_s(i) within [0, 1] and held, with d(Y_0(i), X(i))² ≺_d 1 (and
  ≺_(res S) 1 if n = L), and Y_(s+1)(i) = mid(Y_s(a(s, i)), Y_s(b(s, i))) for s < n. If c is fast and
  n ≼ t, a trace exists.
- **(b)** *Casts.* For decks of length n over J and internal policies
  a, b : ℕˢ →ᵢ decks →ᵢ J →ᵢ I →ᵢ I, a *cast* is a legal Y : ℕˢ → decks → I → flags, within [0, 1]
  and held, with the start clauses of (a) for Y_0(x), Y_0 independent of x, and
  Y_(s+1)(write(x, s, j))(i) = mid(Y_s(x)(a(s, cap(x, s), j, i)), Y_s(x)(b(s, cap(x, s), j, i))) for
  s < n. If c is fast and n ≼ t, a cast exists.
- **(c)** *Runs on a ranked graph.* For a rank ρ : I →ᵢ ℕˢ and gates a, b : I →ᵢ J →ᵢ I, a *DAG run*
  is a legal Y : decks → I → flags, within [0, 1], with d(Y(x)(i), X(i))² ≺_d 1 if ρ(i) = 0,
  Y(write(x, s, j))(i) = Y(x)(i) if s < n and ρ(i) ≤ s, and
  Y(write(x, s, j))(i) = mid(Y(x)(a(i, j)), Y(x)(b(i, j))) if s < n, ρ(i) = s + 1 and
  ρ(a(i, j)), ρ(b(i, j)) ≤ s. If c is fast, J is nonempty and n ≼ t, a DAG run exists.

*Proof route.* (a) Put σ = M if n = L and σ = S otherwise; m(s) = σ·2^(min(s, n)) and M′ = σ·2ⁿ. On
I × ℕˢ take U(i, k) = X(i)_(k/σ) and the rule (s, (i, k), j, left) ↦ (a(s, i), l),
(s, (i, k), j, right) ↦ (b(s, i), k − l) with l = max(k − m(s), min(k, m(s), j)), j ∈ [M′ + 1]. Along a
path the targets of (i, k) and (i, k′), k ≤ k′, share the vertex and have ordered second coordinates,
0 when k = 0 (induction on the path); so A_s(i)(k) = game(min(s, n), (i, k)) are marks of denominator
m(s) (2.13(b); A_s(i)(0) = ⊤ as X(i)_0 = ⊤), and Y_s(i) = flag(A_s(i)) (2.12). The steps follow from
2.13(a) and 2.12(b), since m(s + 1) = 2m(s); held by 2.13(b) and 2.12(a); the start: d² ≤ res(1/σ)²·dim V,
which is ≺_d 1 as 1 ≺_q S, and ≺_(res S) 1 for σ = M as 1 ≺_S M. Sizes: M′ = 2^(e+n) with e = L·g² or
t, and ((M′ + 1)·2 + 1)ⁿ ≤ 2^((e+n+3)·n) with (e + n + 3)·n ≼ t² (for e = L·g² and n = L it is at
most 3L²g²), so [M′ + 1] and Path_n([M′ + 1]) are small by 1.1(b). (b) Apply (a) on decks × I with
a′(s, (x, i)) = (cap(x, s), a(s, cap(x, s), x(s), i)) and Y_s(x)(i) = Y′_s(cap(x, s), i), since
cap(write(x, s, j), s + 1) has cap at s equal to cap(x, s) and entry s equal to j. (c) Apply (b) with
the policy a′(s, _, j, i) = a(i, j) if ρ(i) = s + 1 and i otherwise (b likewise), and Y = Y′_n;
mid(Z, Z) = Z cutwise; a legal sequence of flags that is constant along a moderate range has equal
ends, since dim(F_t ⊓ W) is constant for every W by the exact ascent and descent over a moderate
range (HyperfiniteLengthCategoriesPartII §4.13(e); 2.10(a) would give only =ₐ_d), and equal dimensions
under ≤ give equality (HyperfiniteLengthCategoriesPartIII §3.9).

*Needs:* 1.1, 1.2, 2.8, 2.12 and 2.13; HyperfiniteLengthCategoriesPartII 4.13;
HyperfiniteLengthCategoriesPartIII 3.9; HyperfiniteLengthCategoriesPartIV 1.4.

**Checks.**

- *Fixed policies.* If a(s, i) = b(s, i) = i, the steps read Y_(s+1)(i) = mid(Y_s(i), Y_s(i)) = Y_s(i),
  so a trace is a constant sequence of held flags close to X.
- *The sizes at n = L.* With σ = M, M′ = 2^(L·g² + L) and (e + n + 3)·n = (L·g² + L + 3)·L ≤ 3L²g² = 3t²,
  so 2^((e+n+3)·n) is moderate for a fast clock (1.1(b)).

Comparison: the collection's own exact execution of midpoint recursions of length up to t.

Status: T1. Locator: OAI26lib, SAM/Trace.lean (Trace, run), SAM/Cast.lean (Cast and its existence),
SAM/DAG.lean (DAG and its existence, DAG.run).

### 2.15 Gossip runs and consensus

Let F : I → flags of V be legal with every F(i) within [0, 1], dim V ≼_d 1, held flags as in 2.14
for the family F, and ρ = 1 − 1/2,000,000.

- **(a)** A *driver* is an internal p : ℕˢ →ᵢ (decks of length n over J) →ᵢ nets with vertices I and
  seeds J; a *gossip run* of p from F is a cast (2.14(b)) from F with a(s, x, j, i) = i and
  b(s, x, j, i) = p(s, x)(j)(i), so that Y_(s+1)(write(x, s, j)) = gossip(p(s, cap(x, s))(j), Y_s(x)).
  It exists if c is fast and n ≼ t; for testable decks, s < n and legal q,
  avg_x q(Y_0(x), Y_(s+1)(x)) = avg_x avg_j q(Y_0(x), gossip(p(s, cap(x, s))(j), Y_s(x))).
- **(b)** A net is *mild* on V if variance(F) ≤ₐ_d 1,000,000·edge(p, F) for every legal F within
  [0, 1]. For mild g, avg_j variance(gossip(g(j), F)) ≤ₐ_d res(ρ)·variance(F); if n ≼ t and every
  p(s, cap(x, s)), s < n, is mild, then avg_x variance(Y_n(x)) ≤ₐ_d res(ρⁿ)·variance(F).
- **(c)** If n ≼ t, the φ_i (i ∈ I) are legal midpoint convex costs on flags, and along a deck x,
  φ_(g(i)) = φ_i for every permutation g = p(s, cap(x, s))(x(s)) with s < n, then
  avg_i φ_i(Y_n(x)(i)) ≤ avg_i φ_i(Y_0(x)(i)).
- **(d)** *Consensus.* Let c be fast, p a net expanding on V at d, trails and decks of length t over
  J testable, S_i (i ∈ I) legal with (S_i(X) + S_i(Y))/2 ≤ S_i(mid(X, Y)) and
  S_i(X) − S_i(Y) ≤ ℓ·d(X, Y) for some ℓ ≼_d 1, and b ∈ G.R with avg_i S_i(X) ≤ₐ_d b for every held
  flag X within [0, 1]. Then
  `avg_i avg_(x ∈ trails of length t) S_i(F(walk(p, x, t)(i))) ≤ₐ_d b`.

*Proof route.* (a) 2.14(b); the law by refreshing entry s of the deck (1.2(b)). (b) By 2.8(c),
avg_j variance(gossip(g(j), F)) ≤ variance(F) − edge(g, F)/2, and mildness gives
edge(g, F) ≥ (variance(F) − η)/10⁶ with η ≺_d 1; so the left side is at most
(1 − 1/(2·10⁶))·variance(F) + η/(2·10⁶). Then 2.10(a) (n ≼ t ≼_q 1) and
variance(Y_0(x)) =ₐ_d variance(F) termwise as in 2.11(b). (c) Midpoint convexity termwise and
reindexing along g; the exact descent over the moderate n (HyperfiniteLengthCategoriesPartII §4.13(e);
2.10(a) would give only ≤ₐ_d). (d) Run (a) with the constant driver p, which is mild since
100 ≤ 10⁶; by (b), 2.8(d) and 2.10(b), avg_x variance(Y_t(x)) ≤ₐ_d 0. With
r = avg_x avg_j avg_i d(Y_t(x)(j), Y_t(x)(i)), r² ≤ avg_x variance(Y_t(x)) by (avg f)² ≤ avg(f²) three
times (avg((f − avg f)²) ≥ 0), so r ≺_d 1 and
avg_x avg_i S_i(Y_t(x)(i)) ≤ avg_x avg_j avg_i S_i(Y_t(x)(j)) + ℓ·r ≤ₐ_d b, each Y_t(x)(j) being held and
within [0, 1]. 2.9(b)(ii) for the convex costs −S_i gives
avg_x avg_z S_i(Y_0(x)(walk(p, z, t)(i))) ≤ avg_x S_i(Y_t(x)(i)), and S_i(F(j)) ≤ₐ_d S_i(Y_0(x)(j)) by
the Lipschitz bound.

*Needs:* 1.2, 1.6, 2.8, 2.9, 2.10, 2.11 and 2.14; HyperfiniteLengthCategoriesPartII 4.12;
HyperfiniteLengthCategoriesPartII 4.13.

**Checks.**

- *The rate.* For a mild net the factor is 1 − 1/(2·10⁶) = ρ, and res(ρ) = ρ since ρ is standard.
  By 2.10(b), res(ρ^t) ≺_d 1, which makes the final variance negligible after t rounds, while
  1 ≼_d res(ρ^m) for m ≼ L: L rounds do not suffice.
- *Expanding implies mild.* variance ≤ₐ_d 100·edge ≤ 1,000,000·edge, since edge ≥ 0: the constant
  driver of (d) is mild.
- *A score.* For flags Z_i, S_i(X) = −d(X, Z_i) satisfies the hypotheses of (d) with ℓ = 1: it is
  1-Lipschitz by the triangle inequality, and midpoint concave because the CN inequality and
  d(X, Y) ≥ |d(X, Z) − d(Y, Z)| give d(mid(X, Y), Z)² ≤ (d(X, Z)² + d(Y, Z)²)/2 − (d(X, Z) − d(Y, Z))²/4
  = ((d(X, Z) + d(Y, Z))/2)². The squared distance −d(X, Z_i)² is midpoint concave too but, when
  dim V > 0, is not Lipschitz on all flags.

Comparison: (b) is MetricPoincareInequalities §2.6(b) in the form of its (f) with K = 1,000,000;
(c) is MetricPoincareInequalities §2.5(c) along a run; (d) is MetricPoincareInequalities §2.7(d)
with the held flags within [0, 1] as its class of maps and the final variance made negligible, by
the same arguments. OAI26TSF Definition 11.11 (p. 301) and the text around it take ⌈1000K²WL⌉
rounds, the factor 1 − 1/(2K²) and a Lipschitz constant 50 with error d^(−W); here there are
t = L·g rounds, the factor ρ, a Lipschitz constant ℓ ≼_d 1 and a negligible error.

Status: T1. Locator: OAI26lib, SAM/Mix.lean (Driver, Mix, Mix.run, Mix.law, Mild, rate, mild_decay,
shrink, cost), SAM/Decouple.lean (sq_ravg, variance_bound, diagonal, decouple).

### Examples

- On I = Bit with the swap net and F = (const_0, const_1), one round of gossip reaches consensus:
  both entries become const_(1/2) (2.8, Checks), and every later round leaves them fixed.
- For a = 1/48 and h ≼ L, 2.10 gives 0 < res((1/48)^h) ≤ 1 and 1 ≼_d res((1/48)^h); this is the
  factor that 3.18(c) divides by.

### Dependencies

- 2.8: 1.2 and 1.6; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartII 5.14;
  HyperfiniteLengthCategoriesPartIV 1.4; HyperfiniteLengthCategoriesPartIV 3.8;
  HyperfiniteLengthCategoriesPartIV 3.9; HyperfiniteLengthCategoriesPartVI 4.12;
  HyperfiniteLengthCategoriesPartVI 4.13.
- 2.9: 1.2, 1.6 and 2.8; HyperfiniteLengthCategories 4.11; HyperfiniteLengthCategoriesPartII 4.12;
  HyperfiniteLengthCategoriesPartII 4.13; HyperfiniteLengthCategoriesPartII 5.14.
- 2.10: 1.1; HyperfiniteLengthCategoriesPartII 1.1; HyperfiniteLengthCategoriesPartII 2.6;
  HyperfiniteLengthCategoriesPartII 3.8; HyperfiniteLengthCategoriesPartII 4.12;
  HyperfiniteLengthCategoriesPartII 4.13.
- 2.11: 1.2, 1.6 and 2.8; HyperfiniteLengthCategoriesPartIII 3.12;
  HyperfiniteLengthCategoriesPartIV 2.6; HyperfiniteLengthCategoriesPartIV 3.10;
  HyperfiniteLengthCategoriesPartIV 3.11; HyperfiniteLengthCategoriesPartVI 3.10.
- 2.12: 2.8; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartIV 1.2;
  HyperfiniteLengthCategoriesPartIV 1.4.
- 2.13: HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategories 3.6;
  HyperfiniteLengthCategories 4.11; HyperfiniteLengthCategoriesPartII 1.2;
  HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartIII 3.12;
  HyperfiniteLengthCategoriesPartIII 4.15; HyperfiniteLengthCategoriesPartIII 4.16.
- 2.14: 1.1, 1.2, 2.8, 2.12 and 2.13; HyperfiniteLengthCategoriesPartII 4.13;
  HyperfiniteLengthCategoriesPartIII 3.9; HyperfiniteLengthCategoriesPartIV 1.4.
- 2.15: 1.2, 1.6, 2.8–2.11 and 2.14; HyperfiniteLengthCategoriesPartII 4.12;
  HyperfiniteLengthCategoriesPartII 4.13.

MetricPoincareInequalities §§1.3, 2.4–2.7 and 3.8 are named for comparison only.

## Layer 3: the supply of expanding nets

This layer builds, from one expanding net on a cloud of vertices, expanding nets of every slim
size: the tile of a vertex net and the cloud net, powered by lazy walks stopped at a uniform time,
stacked into a tower of windows whose gates are a run on a ranked graph (2.14(c)). 3.16 and 3.17
hold at every error scale ω ∈ G.R; 3.18 uses ω = d and the decay of 2.10 at the clock.

### 3.16 Tiles

Let U (the cloud) and I (the ground) be testable nonempty, p a net with vertices I and seeds U, and κ
a net with vertices U and seeds J. The *tile* is U × I × I and the *keys* are J × Bit × Bit. The tile
move move(p, κ) is the net on the tile with seeds the keys in which (j, b₁, b₂) acts by
(u, i, i′) ↦ (u, i, p(u)(i′)) if b₁ is true; by (u, i, i′) ↦ (u, i′, i) if b₁ is false and b₂ true;
and by (u, i, i′) ↦ (κ(j)(u), i, i′) otherwise. For a family F on the tile put

- air = avg_i avg_i′ variance(u ↦ F(u, i, i′));
- land = avg_u avg_i variance(i′ ↦ F(u, i, i′));
- swap = avg_u avg_i gap(i′ ↦ F(u, i′, i), i′ ↦ F(u, i, i′));
- turn = avg_u avg_i avg_i′ d(F(u, i, i′), F(u, i, p(u)(i′)))²;
- sky = avg_i avg_i′ edge(κ, u ↦ F(u, i, i′)).

Prove:

- **(a)** variance(F) ≤ 12·land + 64·swap + 2·air.
- **(b)** 4·edge(move(p, κ), F) = sky + swap + 2·turn.
- **(c)** avg_u avg_i edge(p, i′ ↦ F(u, i, i′)) ≤ 6·air + 4·turn.
- **(d)** *The tile inequality.* If κ expands on V at ω ∈ G.R and every F(z) is within [0, 1], then
  `variance(F) ≤ₐ_ω 12·avg_u avg_i price(p, i′ ↦ F(u, i, i′)) + 4,000,000·edge(move(p, κ), F)`.

*Proof route.* (a) 2.8(b) on U × (I × I) and, for each u, on I × I; 2.8(a) with a = 1/2 gives
variance(i ↦ F(u, i, i′)) ≤ 2·variance(i ↦ F(u, i′, i)) + 16·gap, so the slice term is at most
6·land + 32·swap, doubled. (b) Uniform keys give weight 1/2 to the turn, 1/4 to the swap and 1/4 to
the cloud step (1.2(b) over Bit); reorder the averages for sky. (c) 2.8(a) with σ = p(v),
A = F(u, i, ·) and B = F(v, i, ·), averaged over u, v and i. (d) air ≤ₐ_ω 100·sky, by the expansion of κ
on each slice; land = avg price + 100·avg edge(p, ·) ≤ avg price + 600·air + 400·turn by (c); with (a),
variance ≤ₐ_ω 12·avg price + 720,200·sky + 64·swap + 4,800·turn
≤ 12·avg price + 1,000,000·(sky + swap + 2·turn), and the bracket is 4·edge(move(p, κ), F) by (b).

*Needs:* 1.2, 1.6, 2.8 and 2.11.

**Checks.**

- *A computed tile.* Take U a point (κ trivial), I = Bit, p(u) the swap, and F(u, i, i′) = const_(x(i,i′))
  with x(0, 0) = x(1, 0) = x(1, 1) = 0 and x(0, 1) = 1; write D = dim V. Then variance(F) = (3/8)·D,
  air = 0, land = D/4, swap = D/2, turn = D/2 and sky = 0. (a) reads 3D/8 ≤ 3D + 32D; (b) reads
  4·(3/8)·D = 0 + D/2 + D, the move having edge energy (1/2)(D/2) + (1/4)(D/2) + (1/4)·0 = 3D/8; (c)
  reads D/2 ≤ 0 + 2D.
- *The constants of (d).* 12·600 + 2 = 7,202 and 7,202·100 = 720,200 ≤ 1,000,000; 12·400 = 4,800 ≤ 2·10⁶;
  64 ≤ 10⁶; and 4·10⁶ is four times the common factor 10⁶ of (b).

Comparison: the tile is the collection's own product, none of those of ExpanderConstructions
§§2.2, 3.1 and 3.2 and MetricPoincareInequalities §4.11 (tensor, zig-zag, replacement, balanced
replacement, derandomized square). On the coordinates (u, i′) the turn and the cloud step are the
two kinds of move of the balanced replacement product of MetricPoincareInequalities §4.11(c), for a
net that keeps the port u and whose permutations need not be involutions; the coordinate i and the
swap have no counterpart there. (a) and (c) use only 2.8: the product inequality and the shift step,
by the arguments of MetricPoincareInequalities §3.8(c)–(d), and the comparison of two families of
2.8(a). (d) is relative to the price of p on the slices, where MetricPoincareInequalities §§3.8(d)
and 4.11 assume Poincaré constants.

Status: T1. Locator: OAI26lib, SAM/Zig.lean (Tile, Key, move, point, air, land, swap, turn, sky,
bound).

### 3.17 Powering by lazy walks

Let ω ∈ G.R.

- **(a)** Let [k] be small with 32,000,000 ≤ res k, Y a gossip law of p of length k on D (2.9(b)),
  trails of length k testable, and R : [k] × D → G.R legal with
  variance(Y_s(e)) ≤ₐ_ω 12·R(s, e) + 4,000,000·edge(p, Y_s(e)) for all s and e. Then
  `(1/48)·avg_e price(stroll_k(p), Y_0(e)) ≤ₐ_ω avg_e avg_s R(s, e)`.
- **(b)** *Blocks.* A *block* of length k of the tile of (p, κ) over decks with entries in D is a legal
  pair Y : ℕˢ → decks → (tile → flags), Z : decks → (I → flags), with Y within [0, 1], such that: for
  each s < k some entry a and some balanced g : D →ᵢ keys have Y_0(write(x, a, e)) = Y_0(x) and
  Y_(s+1)(write(x, a, e)) = gossip(move(p, κ)(g(e)), Y_s(x)); and some entry a and some balanced
  g : D →ᵢ [k] × U × I have Z(write(x, a, e)) = (i′ ↦ Y_s(x)(u, i, i′)) for g(e) = (s, u, i). If κ
  expands on V at ω, 32,000,000 ≤ res k, and the decks and the trails of length k over the keys are
  testable, then
  `(1/48)·avg_x price(stroll_k(move(p, κ)), Y_0(x)) ≤ₐ_ω avg_x price(p, Z(x))`.

*Proof route.* (a) 2.8(a) at a = 1/2 gives variance(Y_0) ≤ 2·variance(Y_s) + 16·gap(Y_s, Y_0); averaging,
V₀ ≤ₐ_ω 24R̄ + 8,000,000Ē + 16Ḡ, where V₀ = avg_e variance(Y_0(e)), R̄ = avg_e avg_s R(s, e),
Ē = avg_s avg_e edge(p, Y_s(e)) and Ḡ = avg_s avg_e gap(Y_s(e), Y_0(e)). By 2.9(b)(iii),
32,000,000·Ē ≤ res(k)·Ē ≤ 2V₀, so 8,000,000·Ē ≤ V₀/2; by 2.9(b)(iv),
Ḡ ≤ Ē_s = avg_e edge(stroll_k(p), Y_0(e)).
So V₀ ≤ₐ_ω 48R̄ + 32Ē_s and avg price = V₀ − 100Ē_s ≤ₐ_ω 48R̄. (b) The first clause with 1.2 makes Y a
gossip law of move(p, κ); the second gives avg_x price(p, Z(x)) = avg_x avg_s R(s, x) with
R(s, x) = avg_u avg_i price(p, i′ ↦ Y_s(x)(u, i, i′)); 3.16(d) gives the hypothesis of (a).

*Needs:* 1.2, 1.6, 2.8, 2.9, 2.11 and 3.16; HyperfiniteLengthCategoriesPartII 4.12.

**Checks.**

- *The arithmetic of (a).* From V₀ ≤ 24R̄ + V₀/2 + 16Ē_s, V₀ ≤ 48R̄ + 32Ē_s, and
  V₀ − 100Ē_s ≤ 48R̄ − 68Ē_s ≤ 48R̄ since Ē_s ≥ 0; with 8·10⁶ in place of 32·10⁶ as lower bound of
  res k one would only get 8·10⁶·Ē ≤ 2V₀, and the term 8,000,000·Ē could not be absorbed.
- *The length used later.* k = 2^25 = 33,554,432 ≥ 32,000,000 (3.18(e)).

Comparison: (a) is MetricPoincareInequalities §3.9(c)(iii) with K′ = 4,000,000,
k ≥ 32,000,000 = 8K′ and R_t = 12·R(t, ·), by the same argument; the route here has 16·gap where that
route has 8·D, so it reaches 32·Ē_s where that conclusion has 16·E(S_k; f), and the statement keeps
the constant 100 (Ē_s ≥ 0).

Status: T1. Locator: OAI26lib, SAM/Power.lean (Wind.discount, Seat, seatVal, Block, block_discount).

### 3.18 Towers and the supply theorem

- **(a)** *Windows and tower nets.* W_0 is a point and W_(i+1) = U × W_i × W_i (internally, i ∈ ℕˢ), so
  |W_i|ₕ = |U|ₕ^(2^i − 1) and W_(i+1) is the tile of ground W_i. For a net κ with vertices U and seeds
  J and an internal ticket map g : U →ᵢ [k] × (trails of length k over keys), the tower nets net_i have
  vertices W_i and seeds U: net_0 is trivial and net_(i+1)(u) = stroll_k(move(net_i, κ)) at the seed
  g(u).
- **(b)** *Gates.* States (i, s, w) with w ∈ W_i have rank (h − i)(k + 1) + s; dice are
  keys × [k] × U × W_h, with a balanced selection dice → [k] × U × W_i for each i ≤ h (|W_i|ₕ
  divides |W_h|ₕ). The gates of the tower are the DAG run (2.14(c)) on decks of length h(k + 1) over
  dice with this rank and the gates: (i + 1, s + 1, w) to (i + 1, s, w) and
  (i + 1, s, move(net_i, κ)(key)(w)); (i, 0, w) to (i + 1, s′, (u, w′, w)), twice, for the selected
  (s′, u, w′); and (0, s + 1, w) to itself, twice. For i < h, the flags at level i + 1 (times s) and
  at level i (time 0) form a block (3.17(b)) of the tile of (net_i, κ).
- **(c)** Let g be balanced. Then price(net_(i+1), F) = price(stroll_k(move(net_i, κ)), F) on
  W_(i+1). Put alarm(i) = avg_x price(net_i, w ↦ Y(x)(i, 0, w)) for the gates Y of (b). If κ expands on
  V at d, 32,000,000 ≤ res k and the decks of length h(k + 1) over the dice are testable, then
  (1/48)·alarm(i + 1) ≤ₐ_d alarm(i) for every i < h with W_i and W_(i+1) testable; if moreover h ≼ L
  and every W_i, i ≤ h, is testable, then alarm(h) ≤ₐ_d 0.
- **(d)** *The tower expands.* If the clock is fast, g is balanced, κ expands on V at d, dim V ≼_d 1,
  32,000,000 ≤ res k, k ≼ 1, h ≼ L, every W_i (i ≤ h) is testable and the decks of length h(k + 1)
  over the dice are testable, then net_h expands on V at d.
- **(e)** *Supply.* A *site* is a triple (I, J, p) with I slim, J tiny and p a net with vertices I
  and seeds J expanding on V at d. Supply(c, V) says: for every slim A there are a site and a
  balanced internal map I →ᵢ A. **Theorem.** If c is fast, Port(c, V) holds and dim V ≼_d 1, then
  Supply(c, V); this is proved in the collection's Lean development.

*Proof route.* (b) The ranks drop along each gate: (i + 1, s′, ·) with s′ ≤ k ranks below (i, 0, ·).
The gossip clause comes from the step at entry (h − i − 1)(k + 1) + s with the balanced key, the pick
from the step at entry (h − i − 1)(k + 1) + k with mid(Z, Z) = Z. (c) variance is invariant under
W_(i+1) ≅ tile, and edge under reseeding by g (2.11(b)); then 3.17(b), whose trails of length k
over the keys are testable as a factor of the testable U through the balanced g (1.2(a)). Put
f(r) = alarm(h − r): (1/48)·f(r) ≤ₐ_d f(r + 1), so by 2.10(a), res((1/48)^h)·alarm(h) ≤ₐ_d
alarm(0) ≤ 0, as W_0 is a point (variance 0); by 2.10(b), with h ≼ L, res((1/48)^h) > 0 and
1 ≼_d res((1/48)^h), so alarm(h) ≤ₐ_d 0. (d)
For F on W_h legal and within [0, 1], run the gates from F(w) at the states (h, 0, w) (2.14(c), with
h(k + 1) ≼ L ≤ t as k is finite); the start clause and 2.11(b) give alarm(h) =ₐ_d price(net_h, F) ≤ₐ_d 0.
(e) The port gives U with h₀ bits, J with s bits, s ≤ h₀/2^40, and κ expanding; U and J are tiny. For
slim A with n bits (n + 1 ≤ q⁵ = 2^(5L)), let h be least with n ≤ h₀(2^h − 1): then h ≤ 5L and
h₀(2^h − 1) ≤ 2n + h₀, so every W_i, i ≤ h, is slim and a balanced W_h →ᵢ A exists (1.2(c)). Take
k = 2^25 = 33,554,432; tickets have 25 + (s + 3)·2^25 ≤ h₀/2^15 + h₀/2^23 ≤ h₀ bits (2^40·s ≤ h₀ and
2^50 ≤ h₀), so a balanced g : U →ᵢ tickets exists; dice are slim, and decks of length h(k + 1) ≼ q⁶
over them are testable; by (d), (W_h, U, net_h) is a site.

*Needs:* 1.1, 1.2, 1.6, 2.9, 2.10, 2.11, 2.14, 3.16 and 3.17.

**Checks.**

- *Window sizes.* |W_0|ₕ = 1 = |U|ₕ⁰, |W_1|ₕ = |U|ₕ and |W_2|ₕ = |U|ₕ·|U|ₕ·|U|ₕ = |U|ₕ³ = |U|ₕ^(2²−1).
- *The tickets fit.* For k = 2^25: [k] has 25 bits and a trail entry (keys × Bit) has s + 3 bits, so
  tickets have 25 + (s + 3)·2^25 bits; s·2^25 ≤ h₀/2^15 and 3·2^25 + 25 < 2^27 ≤ h₀/2^23 when
  h₀ ≥ 2^50.
- *The height.* For h₀ = 2^50 and n = 3·2^50, h = 2 (h₀·(2¹ − 1) < n ≤ h₀·(2² − 1)), and
  h₀(2² − 1) = 3h₀ ≤ 2n + h₀ = 7h₀.
- *The base of the tower.* net_0 on the point W_0 has variance 0 and edge 0 for every family, so
  alarm(0) = 0; a tower of height 0 gives only one-point sites.

Comparison: the collection's own construction, a tower of tiles powered by lazy walks to a
uniform time. Its pattern is that of the iterations of ExpanderConstructions §4.1 (squaring, then a
zig-zag product with a fixed small graph; scalar) and of MetricPoincareInequalities §4.12 (Cesàro
averaging, edge completion, zig-zag product; metric targets), compared, not applied: the product is
the tile move of 3.16, the vertex type is squared at each level where those iterations multiply it by
a fixed factor, the inequality is for legal maps into flags with a negligible error, and the
powering step is 3.17 (MetricPoincareInequalities §3.9(c)(iii)). OAI26TSF §11.1.1 (p. 294, its item
(1)) assumes the graph inequality (11.1) for a graph of every length 0, …, H; here nets of every slim
size are built from one port.

Status: T1; (e) is proved in the collection's Lean development. Locator: OAI26lib,
SAM/Tower.lean (Window, net and the window sizes), SAM/Climb.lean (alarm, the gates, expands),
SAM/Supply.lean (Site, Supply, Port.supply).

### Examples

- For a port with h₀ = 2^50 (so s ≤ 2^10) and the slim type A = [2^(3·2^50)], the tower of height 2
  over the port's net gives a site whose vertex type W_2 has 3·2^50 bits, mapped onto A by a
  bijection.
- On the computed tile of 3.16, the price of the swap net on the slice i = 0 is
  D/2 − 100·D, and on the slice i = 1 it is 0, so 12·avg price = −597·D; the tile inequality there reads
  3D/8 ≤ −597D + 1,500,000·D.

### Dependencies

- 3.16: 1.2, 1.6, 2.8 and 2.11.
- 3.17: 1.2, 1.6, 2.8, 2.9, 2.11 and 3.16; HyperfiniteLengthCategoriesPartII 4.12.
- 3.18: 1.1, 1.2, 1.6, 2.9, 2.10, 2.11, 2.14, 3.16 and 3.17.

ExpanderConstructions §§2.2, 3.1, 3.2 and 4.1 and MetricPoincareInequalities §§3.8, 3.9, 4.11 and
4.12 are named for comparison only.

## Layer 4: beats and synchrony

This layer proves that the transform of a beat is injective, bounds the rank of a short convolution
with operator coefficients above by the ranks of its frequency responses and below, for a unique
zero delay, by a triangular argument, and derives synchrony by a quadratic change of phase.

### 4.19 The transform of a beat

Time = [N], which is nonempty and small; jump_n(a) ∈ HPerm([n]) is z ↦ (z + a) mod n, whose value is
z + a + n·r for some r ∈ ℤˢ. Let u be a beat on X and X^N = Πₕ over Time of X. Prove:

- **(a)** u(a + N·r) = u(a) and u(a + N/2) = −u(a); an endomorphism f with f = −f is 0.
- **(b)** *Orthogonality.* If a ∈ ℤˢ, −N < a < N and a ≠ 0, then Σ_(z∈Time) u(z·a) = 0.
- **(c)** *Injectivity.* Put pulse_t = (u(z·t))_z : X → X^N, F_u = copi(pulse) : X^N → X^N and
  pick_t = copi(z ↦ u(−z·t)) : X^N → X. Then pick_t∘pulse_v = Σ_z u(z·(v − t)), which is 0 for t ≠ v
  and has kernel ⊥ for t = v; and ker F_u = ⊥.

*Proof route.* (a) Additivity, u(N·r) = id and u(N/2) = −id; f + f = 0 and ker(id + id) = ⊥. (b)
N = 2^b; write a = 2^e·o with o odd and e < b, and put s = 2^(b−1−e), so that s·a = N/2 + N·r′.
Reindexing along jump_N(s) (HyperfiniteLengthCategoriesPartIII §5.18) turns each term into
u(z·a + N/2 + N·r″) = −u(z·a), so the sum is its own negative, hence 0 by (a). (c) For t ≠ v,
0 < |v − t| < N and (b) applies; for t = v, the sum of N = 2^(L·g³) copies of id has kernel ⊥
(HyperfiniteLengthCategoriesPartIII §5.18). Each pick_t∘pulse_t has rank dim X and range pulse_t lies in
range F_u, so triangular rank (HyperfiniteLengthCategoriesPartIII §5.19, all weights equal) gives
res(N)·dim X ≤ dim range F_u = dim X^N − dim ker F_u, with dim X^N = res(N)·dim X
(HyperfiniteLengthCategoriesPartIII §4.17).

*Needs:* 1.1, 1.2 and 1.3; HyperfiniteLengthCategoriesPartII 4.12;
HyperfiniteLengthCategoriesPartII 5.14; HyperfiniteLengthCategoriesPartIII 3.12;
HyperfiniteLengthCategoriesPartIII 4.15; HyperfiniteLengthCategoriesPartIII 4.16;
HyperfiniteLengthCategoriesPartIII 4.17; HyperfiniteLengthCategoriesPartIII 5.18;
HyperfiniteLengthCategoriesPartIII 5.19.

**Checks.**

- *The range of a.* For a = N, every term of (b) is u(z·N) = id and the sum is the sum of N copies of
  id, whose kernel is ⊥ (HyperfiniteLengthCategoriesPartIII §5.18): it is 0 only on X = 0. The
  hypothesis −N < a < N, a ≠ 0, is what excludes the multiples of N.
- *N must be a power of 2.* For N = 6 and u(a) = (−1)^a·id, u(N/2) = u(3) = −id and u(6) = id, but
  Σ_(z<6) u(2z) = 6·id, which is not 0 unless 3·id = 0: an action with N/2 acting as −1 and N not a
  power of 2 can falsify (b). The clock's N = 2^(L·g³) is a power of 2.
- *The same computation for N = 4.* With J the rotation by a right angle of ℤ², J² = −1, and
  Σ_(z<4) J^z = 1 + J − 1 − J = 0, Σ_(z<4) J^(2z) = 1 − 1 + 1 − 1 = 0 and Σ_(z<4) J^(3z) = 0.

Comparison: orthogonality of characters and injectivity of the discrete Fourier transform for an
action of ℤ/N in which N/2 acts as −1, proved again for objects of a length category with legal
families. The classical form, with values in an abelian group with an endomorphism killed by the
N-th cyclotomic polynomial, is SamplingAndDiscreteFourierAnalysis §1.3; for complex vector spaces it
is Mathlib's `ZMod.dft` with its inversion `ZMod.dft_dft` (the Conventions of
SamplingAndDiscreteFourierAnalysis, and its §§1.1–1.2). The route above is complete without them.

Status: T1. Locator: OAI26lib, SAM/Tone.lean (Time, jump, hit, hit', add_period, add_half,
eq_zero_of_neg, orthogonal), SAM/Fourier.lean (pulse, fourier, pick, pick_pulse, pick_pulse_ker,
pick_pulse_other, fourier_ker).

### 4.20 Short convolutions

Let T = N − M² (M² ≤ N, as g ≥ 2), lanes = [T], and encode(r) = r mod N ∈ Time. For small I, delays
δ : I → ℕˢ and maps f_i : X → Z put ray_r = Σ_i single_(encode(r + δ_i))∘f_i : X → Z^N (r a lane),
conv = copi(ray) : X^T → Z^N, and, for a beat v on Z, the response tuned(z) = Σ_i v(z·δ_i)∘f_i at
z ∈ Time. The data are *good* for beats u on X and v on Z if every δ_i ≤ M², every f_i locks u to v,
and δ and f are legal. Prove:

- **(a)** For good data and u-stable U: dim conv(Πₕ_r U) ≤ Σ_(z∈Time) dim tuned(z)(U).
- **(b)** If moreover δ_j = 0 and δ_i ≠ 0 for i ≠ j, then
  `res(T)·dim f_j(U) ≤ res(N)·avg_z dim tuned(z)(U)`.
- **(c)** If x, y ∈ G.R, res(T)·x ≤ res(N)·y and x ≼_d 1, then x ≤ₐ_d y.

*Proof route.* (a) ker F_v = ⊥ (4.19(c)), so dim conv(ΠU) = dim F_v(conv(ΠU)); coordinate z of
F_v∘ray_r is tuned(z)∘u(z·r), since r + δ_i < N makes encode exact and each f_i locks; u(z·r)(U) ≤ U,
so F_v(conv(ΠU)) ≤ Πₕ_z tuned(z)(U), whose dimension is the sum over z
(HyperfiniteLengthCategoriesPartIII §4.17). (b) conv(ΠU) = ⋁_r ray_r(U); for lanes s ≤ r, evaluation at
encode(s) after ray_r is f_j if s = r and 0 otherwise (encode(s) = encode(r + δ_i) forces s = r + δ_i,
so s = r and i = j); peeling (HyperfiniteLengthCategoriesPartIII §5.19, the weight of a lane being its
value) gives res(T)·dim f_j(U) ≤ dim conv(ΠU); then (a), and Σ_z = res(N)·avg_z. (c)
res(T) = res(N) − res(M)², so res(N)·(x − y) ≤ res(M)²·x, and res(M)²/res(N) ≺_d 1 because 1 ≺_M N.

*Needs:* 1.1, 1.3 and 4.19; HyperfiniteLengthCategoriesPartII 2.6;
HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartIII 3.12;
HyperfiniteLengthCategoriesPartIII 4.15; HyperfiniteLengthCategoriesPartIII 4.16;
HyperfiniteLengthCategoriesPartIII 4.17; HyperfiniteLengthCategoriesPartIII 5.19.

**Checks.**

- *One tap.* For I = {j}, δ_j = 0 and f_j = f: conv(ΠU) is the product over the T lanes of f(U), of
  dimension res(T)·dim f(U), and tuned(z) = f for every z, so (a) reads res(T)·dim f(U) ≤
  res(N)·dim f(U) and (b) is the same inequality.
- *Why the lanes are short.* With T = N and a delay δ_i = 1, the lane r = N − 1 would wrap: encode(N)
  = 0 collides with the lane 0, and the triangular argument of (b) fails; T = N − M² and δ_i ≤ M² keep
  r + δ_i < N.
- *The lost lanes.* res(M)²/res(N) = res(2^(2L·g²)/2^(L·g³)) ≺_d 1, since 2L·g² ≤ L·g³ − n·L for every
  standard n.

Comparison: the upper bound by the ranks of the frequency responses and the triangular lower bound
for a unique zero delay, for convolutions with operator coefficients twisted by beats, proved again
in the collection's framework. The classical forms, for finite-dimensional vector spaces and for
modules of finite length, are SamplingAndDiscreteFourierAnalysis §2.5; for real coefficients,
cyclic times and U = X, ConvolutionLayersAdjointsAndSpectra §2.1 block-diagonalises the convolution
and the upper bound is an equality there; for X = Z = ℂ this is the diagonalisation of circulant
matrices of SamplingAndDiscreteFourierAnalysis §2.1. The route above is complete without them.

Status: T1. Locator: OAI26lib, SAM/Fourier.lean (T, Lane, encode, ray, conv, tuned, Good, read_ray,
bound_dim), SAM/Lead.lean (sum_eq_mul_ravg, Clock.lost, early, conv_image, leading).

### 4.21 Synchrony

**Theorem.** For every clock c and every length category C at G, Synchrony(c, C) (1.7(c)) holds;
this is proved in the collection's Lean development.

*Proof route.* Fix j, a and b, and for z ∈ Time put A_z = a − 2·num(j)·z and B_z = b + z (jumps).
Then z·num(j)² + phase(A_z, B_z, num(i)) ≡ z·(num(i) − num(j))² + phase(a, b, num(i)) (mod N), since
(a − 2nz)m + (b + z)m² + zn² = am + bm² + z(m − n)². The delays δ_i = (num(i) − num(j))² ≤ M²
(num(i) ≤ M as num(i) ≼_q 1) and the taps g_i = v(phase(a, b, num(i)))∘f_i (locking u to v, as beats
commute) are good; δ_j = 0 and δ_i ≠ 0 for i ≠ j (num is injective); and
tuned(z) = v(z·num(j)²)∘echo(A_z, B_z), where v(·) preserves dimensions, being invertible. 4.20(b)
gives res(T)·dim f_j(U) ≤ res(N)·avg_z dim echo(A_z, B_z)(U). Average over (a, b) and reindex
(a, b) ↦ (A_z, B_z) for each z: res(T)·dim f_j(U) ≤ res(N)·avg_a avg_b dim echo(a, b)(U). As
dim f_j(U) ≤ dim U ≼_d 1, 4.20(c) concludes.

*Needs:* 1.2, 1.7, 4.19 and 4.20; HyperfiniteLengthCategoriesPartII 4.12.

**Checks.**

- *The identity of phases.* At a = b = 0, n = 1, m = 2 and z = 1: (0 − 2)·2 + (0 + 1)·4 + 1 = 1 and
  0 + 0 + 1·(2 − 1)² = 1.
- *Reindexing.* For each z, (a, b) ↦ (a − 2nz mod N, b + z mod N) is a bijection of [N] × [N], its
  inverse adding 2nz and subtracting z.
- *One context.* For I = {j} the theorem holds with equality, every echo(a, b)(U) having dimension
  dim f_j(U) (1.7, Checks).

Comparison: the collection's own contract, built from the classical pieces of 4.19 and 4.20.

Status: T1; proved in the collection's Lean development. Locator: OAI26lib, SAM/Sync.lean
(rotate, along, synchrony).

### Examples

- For the clock's N = 2^(L·g³), Time is tiny ([N] has L·g³ ≤ L⁴ bits) and small, so X^N is defined
  and dim X^N = res(N)·dim X.
- With num(i) = i on I = [3] and a = b = 0, echo(0, 0) = f_0 + f_1 + f_2; synchrony bounds each
  dim f_j(U) by the average over all (a, b) of the dimensions of the phased sums, not by
  dim echo(0, 0)(U), which may be 0.

### Dependencies

- 4.19: 1.1, 1.2 and 1.3; HyperfiniteLengthCategoriesPartII 4.12;
  HyperfiniteLengthCategoriesPartII 5.14; HyperfiniteLengthCategoriesPartIII 3.12;
  HyperfiniteLengthCategoriesPartIII 4.15; HyperfiniteLengthCategoriesPartIII 4.16;
  HyperfiniteLengthCategoriesPartIII 4.17; HyperfiniteLengthCategoriesPartIII 5.18;
  HyperfiniteLengthCategoriesPartIII 5.19.
- 4.20: 1.1, 1.3 and 4.19; HyperfiniteLengthCategoriesPartII 2.6;
  HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartIII 3.12;
  HyperfiniteLengthCategoriesPartIII 4.15; HyperfiniteLengthCategoriesPartIII 4.16;
  HyperfiniteLengthCategoriesPartIII 4.17; HyperfiniteLengthCategoriesPartIII 5.19.
- 4.21: 1.2, 1.7, 4.19 and 4.20; HyperfiniteLengthCategoriesPartII 4.12.

SamplingAndDiscreteFourierAnalysis §§1.1, 1.2, 1.3, 2.1 and 2.5 and
ConvolutionLayersAdjointsAndSpectra §2.1 are named for comparison only.

## Downstream consumers

- SamplingFromExpandingNetsPartII proves the sampling property 1.7(a) for every scale, signature,
  length category, clock and object (SamplingFromExpandingNetsPartII §4.19(b), the sampling
  theorem). It uses Layer 1, 2.8 (with (b) and (d)), 2.9, 2.10(b), 2.11(a), 2.14 (with (b)),
  2.15(a)–(d), 3.18(e), 4.19 and 4.20, and compares its 1.5 with the λ = 1 clause of
  SamplingAndDiscreteFourierAnalysis §2.5(i).
- ObstructionToMixingPartIII uses 1.1, 1.3–1.7 and 4.21: synchrony for its slices, rigs and lasers for
  its rotor.
- ExtractionOfGaussianFlags starts its extraction theorem from the failure of a port and uses 1.1 and
  1.6; ExtractionOfGaussianFlagsPartIII uses 1.1, 1.2, 1.6 and 2.8 and carries 2.8–2.9 over to flags
  with midpoint errors, comparing 2.9(b)(i)–(ii); ExtractionOfGaussianFlagsPartIV uses 1.2.
- VerticalFluxReductionPartII uses the nets and ports of 1.6.
- Through these, the arithmetic statements of the Summary: ZerosOfEllipticLFunctions,
  RankAndOrderOfVanishing and TateShafarevichFiniteness.

## Scope and ownership

This roadmap owns: clocks and their orders of magnitude; balanced internal maps with their averaging
laws, decks and bit budgets; beats, screens, readers, rigs, lasers, plays, choirs and solving menus;
nets, variance, edge energy, expansion and ports; the sampling property and the synchrony property
as definitions; gossip on families of flags, lazy walks and gossip laws, telescoping and decay at a
clock, embeddings and prices; marks, tree games, traces, casts and runs on ranked graphs; gossip
runs and consensus; tiles, powering, towers and the supply theorem; the transform of a beat, short
convolutions and the synchrony theorem.

Left to other roadmaps:

- HyperfiniteLengthCategories owns the universe, transfer, internal types, the horizon, testable
  types and legality; HyperfiniteLengthCategoriesPartII owns scales, the residue field, residue sums
  and averages, extrema, telescoping and internal permutations; HyperfiniteLengthCategoriesPartIII
  owns length categories, subobjects and dimension, hyperfinite products, sums of copies, peeling and
  triangular rank; HyperfiniteLengthCategoriesPartIV owns flags and their operations, frames and
  codes, moments and the pairing; HyperfiniteLengthCategoriesPartVI owns the distance of flags, its
  frame formula, the triangle inequality, midpoints and the CN inequality. The sections used are
  listed under Exact supplier contracts below; none is restated above.
- SamplingFromExpandingNetsPartII states and proves the sampling theorem, which is the property
  1.7(a) for all data, with the returns, fills, tolls, rays, levels and marches it needs.
- MetricPoincareInequalities owns Poincaré inequalities for maps from finite state spaces into metric
  spaces, with midpoint rounds, lazy walks, consensus, powering and the graph products. The sections
  above that follow its arguments for flags, residue averages over hyperfinite types and negligible
  errors name the section compared; none applies it.
- LogVolumesOfLabelledMatricesAndTheirModels §1.1 owns balanced maps of types: the definition by a
  bijection I ≅ J × K with first coordinate f, and their closure under bijections, projections,
  composites and products (its (a)). 1.2(a) uses them and states only the existence of balanced
  maps between finite types of dividing sizes, the internal forms and the averaging laws.
- ExpanderConstructions owns rotation maps and the scalar tensor, zig-zag and replacement products and
  the explicit family (its §§2.2, 3.1, 3.2 and 4.1), compared in 3.16 and 3.18.
- SamplingAndDiscreteFourierAnalysis owns the discrete Fourier transform on ℤ/N and circulant
  matrices, and states the classical forms of 4.19 and 4.20: the transform with values in an abelian
  group with an endomorphism killed by the N-th cyclotomic polynomial (its §1.3) and the rank bounds
  for convolutions with linear-map coefficients, over a field and over modules of finite length (its
  §2.5). ConvolutionLayersAdjointsAndSpectra §2.1, the block diagonalisation of real multi-channel
  circular convolutions, is compared in 4.20.
- Mathlib has the discrete Fourier transform `ZMod.dft` with its inversion `ZMod.dft_dft`, the limit
  used for the orders of magnitude of a clock, the bijection between finite types of equal
  cardinality and Bernoulli's inequality, used as cited.

The objects and statements 1.1–4.21 are those of the source collection's formal development, in its
form: every hypothesis and constant of 3.16–3.18 is the collection's, and the sizes are those of a
clock. Their counterparts in the manuscript OAI26TSF differ as each Comparison line says.

## Exact supplier contracts

### From Mathlib

- `tendsto_pow_const_div_const_pow_of_one_lt` (`Mathlib/Analysis/SpecificLimits/Normed.lean`): mⁿ/r^m
  tends to 0 for r > 1, transferred in 1.1.
- `Fintype.equivOfCardEq` (`Mathlib/Data/Fintype/EquivFin.lean`) and `Nat.card`: equal cardinalities
  give bijections, in 1.2.
- `one_add_mul_le_pow` (`Mathlib/Algebra/Order/Ring/Pow.lean`): Bernoulli's inequality
  1 + n·a ≤ (1 + a)ⁿ for a ≥ −2, in 2.10(b).
- `ZMod.dft` and `ZMod.dft_dft` (`Mathlib/Analysis/Fourier/ZMod.lean`): `ZMod.dft` is a ℂ-linear
  equivalence of the functions on ZMod N with values in a complex vector space, and
  𝓕(𝓕f)(j) = N·f(−j); compared in 4.19.

### From TauCetiRoadmap.HyperfiniteLengthCategories

§§2.4, 2.5, 3.6 and 3.7 (internal types and maps, internal predicates, ★, [n], |A|ₕ, ℕˢ, ℤˢ, ℝˢ,
transfer), §3.8 (horizonN, testable types) and §§4.9, 4.10, 4.11 and 4.12 (legal families and their
closure rules). Assumed: transfer of first-order facts about finite types and
natural numbers to their internal counterparts, and closure of legality under the constructions
used above.

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartII

§1.1 (the laws of ≼_g, ≺_g, ≤ₐ_g and =ₐ_g in every ordered field), §1.2 (scales, moderate and tiny
elements; testable as |I|ₕ ≼_H 1, its (e)), §2.6 (G.R and res, monotone and multiplicative on
moderate elements, 0 elsewhere), §2.7 (small types are testable), §3.8 (legal G.R-valued families on
nonempty testable types attain their maxima), §4.12 (residue sums and averages: linear, monotone,
invariant under legal bijections, iterated over products; [n] small for moderate n), §4.13 (exact
telescoping over [n] for small [n], and the exact ascent and descent of its (e)), §5.14 (internal
permutations HPerm(I), a group).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartIII

§3.9 (subobjects, dim, and equality of comparable subobjects of equal dimension), §3.12 (maps,
images, kernels; dim f(U) = dim U − dim(U ⊓ ker f)), §§4.15 and 4.16 (Πₕ, single, eval, copi,
hyperfinite sums and joins), §4.17 (dim Πₕ_i A_i = Σ_i dim A_i), §5.18 (sums over internal
bijections, and: the sum of 2^b copies of f has the kernel of f when id + id has kernel ⊥), §5.19
(peeling, its (b), and triangular rank, its (c)).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartIV

§1.2 (flags, cuts, "within [a, b]", const_a), §1.4 (span with its join criterion, its (a); the cut
criterion of X + Y and shift(X, a)_t = X_(t−a), its (d)), §2.6 (layer lifts), §3.8 (frames and
codes: X ≤ Y if and only if the codes compare at the atoms of positive mass), §3.9 (the joint frame
of two flags), §§3.10 and 3.11 (moment, pair, feed and the cone identities).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartVI

§3.10 (the distance d(X, Y) ∈ G.R of two flags and d² = pair(X, X) + pair(Y, Y) − 2pair(X, Y)),
§4.12 (d² = Σ_i (res x_i − res y_i)²·mass(i) for codes on one frame, and d² ≤ res(b)²·dim V when the
codes differ by at most b), §4.13 (d is a pseudometric with the triangle inequality; mid(X, Y) =
scale(X + Y, 1/2) with the CN inequality).

### From TauCetiRoadmap.LogVolumesOfLabelledMatricesAndTheirModels

§1.1 (balanced maps of types: f : I → J is balanced when some bijection I ≅ J × K has first
coordinate f; its (a): bijections, the projections of a product, composites and products of balanced
maps are balanced). Used in 1.2(a), where the internal forms follow by transfer.

### From TauCetiRoadmap.SamplingAndDiscreteFourierAnalysis

Compared, not applied: the Conventions (`ZMod.dft` with the kernel e(−jk/N)) and §§1.1 and 1.2 in
4.19, and §2.1 (circulant matrices diagonalised by the transform) in 4.20; §1.3 (for an
endomorphism ζ of an abelian group A with Φ_N(ζ) = 0: orthogonality Σ_z ζ^(z·a) = 0 for N ∤ a,
inversion of the transform with values in A, its injectivity exactly when A has no N-torsion, the
form for a finite abelian group of exponent dividing N, and the identification with `ZMod.dft`) in
4.19; §2.5 (for linear maps f_i : X → Z with delays δ_i, the
bound T·dim A(λ)(U) ≤ dim C(U^T) at every λ, with its cases λ = 1 and, for a unique zero delay,
λ = 0; the bound dim C(U^T) ≤ Σ_z dim R(z)(U) by the transform for u-stable U; the same over modules
of finite length; and the bound by N distinct values) in 4.20. Nothing in the routes above rests on
them.

### From TauCetiRoadmap.MetricPoincareInequalities

Compared, not applied: §1.1(a) (the Poincaré constant) in 1.6; §1.3(a) (isometric targets) in 2.11;
§2.4 (CN spaces), §2.5(a)–(c) (one round and invariant convex families) in 2.8 and 2.15; §2.6(b), (c)
and (f) (random rounds and varying laws) in 2.9 and 2.15; §2.7(b)–(d) (Jensen and the cost of
consensus) in 2.9 and 2.15; §3.8(c)–(d) (products and lifting) in 2.8 and 3.16; §3.9(c)(iii) (the
relative form of powering) in 3.17; §4.11 with its (c) (the products, among them the balanced
replacement product) in 3.16; §4.12 (iteration) in 3.18.

### From TauCetiRoadmap.ExpanderConstructions

Compared, not applied: §2.2 (tensor products), §3.1 (the zig-zag product), §3.2 (the replacement
product) in 3.16, and §4.1 (iterated squaring and zig-zag) in 3.18.

### From TauCetiRoadmap.ConvolutionLayersAdjointsAndSpectra

Compared, not applied: §2.1 (block diagonalisation of the real multi-channel circular convolution by
the Fourier basis) in 4.20; SamplingAndDiscreteFourierAnalysis §2.5(v) states the same comparison.

## References

- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, preprint, December 19, 2026 edition, in the repository openai/math (folder of the preprint,
  file paper.pdf); machine-written and not refereed. Cited by printed number and page: §11.1 and
  §11.1.1 (p. 294); Definitions 11.3 and 11.4 and the graph inequality (11.1) (p. 295); Theorem 11.6
  (p. 296); Definition 11.11 (p. 301); Theorem 12.9 (p. 338); §12.4.2 (p. 341), with its paragraph "One
  matrix for all occurrences of a bit" (p. 346).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository
  openai/math, folder lean/OAI, commit 25d68c0 (Lean 4 with Mathlib); machine-written and not
  refereed. Cited by the files of lean/OAI/NumberTheory/EllipticRank/SAM and the names of their
  declarations.
