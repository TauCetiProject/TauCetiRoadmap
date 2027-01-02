# Roadmap: restriction to synchronized intervals, part IV: hearing of slot evaluations, branch stability, slot meshes, the guard theorem, radix synchronization and the probe law

**Summary.** This roadmap serves three arithmetic results that the source collection's formal proofs reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions), the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing), and abelian varieties over number fields have finite Tate–Shafarevich groups (TateShafarevichFiniteness). The proofs of the first two apply the arrangement theorem of this family and its closing statement, which RestrictionToSynchronizedIntervalsPartVIII proves; the proof of finiteness assembles a variant from the family's lemmas. This part gives Part VIII the guard theorem, by which an internally finite menu of endomorphisms of the unit section detects attuned cuts, and the radix synchronization of attuned cuts.

The roadmap works with plain plates z, a marquee m of z and a subobject U of the unit section V(1), with reaches R_x = reach(U, x) in the sections V(x); a slot s has the cold slot X(s) = V(μ_s), evaluations ev(s, x) : V(x) → X(s) and branch actions br(s, A). The pages of the plates and the plus page are hypotheses throughout.

Its headline theorems:

- *Hearing at every width.* Under the pages and the plus page, let U be full and s a live slot that is heard (ev(s, ports) carries R_ports into R_(μ_s)). Then ev(s, x)(R_x) ≤ R_(μ_s) for every width x, and ver(s, A) keeps R_(μ_s) for every integral matrix A of height moderate at the section scale d.
- *Branch stability.* If moreover k is fork-ready at G, f is an injective labelling of the Galois group by naturals below 2^k, and the branch actions br(s, bit_f(j)) of the k bit matrices of f (j < k) keep R_(μ_s), then br(s, A) keeps R_(μ_s) for every branch family A whose price priceB(A) is moderate at d.
- *The guard theorem and radix synchronization.* Under the pages and the plus page, let (m, f, k, N) be a rig: k > 0, the dial holds at k, f is as above, and N exceeds every standard power of v(G). A subobject U whose zone has height zero and which every guard map of the internally finite menu Guards(k, N) keeps is attuned: it is full, every plus slot is heard, and every live slot is stable under every cheap branch family. The zone of the spread of an attuned U is radix-synchronized.
- *The probe law.* Under the pages, with the quota type small at G, let c be a client quote, f a cart and U full with a zone of height zero. The height of the zone of the preimage of U^Ports under the tube of (c, f) is costCart(c, f, ·) at the zone of the spread of U.

HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII supply scales, the residue field R_G and the calculus of objects, maps and leakage; RestrictionSpacesOfStationsPartII and RestrictionSpacesOfStationsPartIII supply slots, plates, pages, radix-synchronized cuts, quotes and carts; RestrictionToSynchronizedIntervalsPartIII supplies marquees, full cuts, the dial theorem and the descent along forks; and RestrictionToSynchronizedIntervalsPartVIII takes the guard theorem, radix synchronization, the probe law and the budgets to its stations.

## How to read the build

Below, Layer 1 starts from cues at the port width: a map into a cold slot whose voices pass the cue keeps the reach, and a heard slot keeps reaches at every width, by a leakage that cannot grow from one width to the next. Layer 2 reads a branch family from a binary labelling of the Galois group, splits it along a bit matrix into a fork, and descends stability along forks from the bit matrices to every cheap branch family. Layer 3 compares the graph masks MM under changes of width and slot and between peers, and transports stability from the slots of a linear mesh, an internally finite family, to every plus slot. Layer 4 assembles the guard menu, proves the guard theorem and radix synchronization, and computes the height of a probe of a quote. Layer 5 gives the size budgets under which the guard theorem applies and compares named scales with the horizon.

## Conventions

- **Numbering.** The other parts of this family cite this roadmap by short references §1–§17 with clause letters. Section n of that numbering is section k.n here, k its layer, and every clause letter is kept: §7(a) is 3.7(a), §11(c) is 4.11(c), §15(b) is 5.15(b).

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §§1–3 | 1.1–1.3 | plus slots, jingles and voices; heard slots and the evaluation leakage; hearing at every width |
  | §§4–6 | 2.4–2.6 | ribbons, reels and bit matrices; scalars and forks; branch stability |
  | §§7–10 | 3.7–3.10 | graph masks; peers; slot meshes; transport of stability |
  | §§11–14 | 4.11–4.14 | the guard menu; the guard theorem; radix synchronization; the probe of a quote |
  | §§15–16 | 5.15–5.16 | budgets; named scales against the horizon |
  | §17 | What the manuscripts state | the comparison with the manuscripts, after Layer 5 |

  Three clauses have no counterpart in that numbering and take a prime: 2.4(a′) and 2.4(c′) (binary labels over every ring) and 3.8(a′) (closeness of logarithms at every element).
- **The family's suppliers.** Each supplier is cited at the ids of its own headings. In each, the section with minor id N is the one the family cites by the short number §N, so a short reference §N(x) to one of them is §L.N(x) here, L the layer that holds section N there:

  | Roadmap | Short references | Ids |
  | --- | --- | --- |
  | HyperfiniteLengthCategories | §§4–5; §§6–8; §§9–12 | §§2.4–2.5; §§3.6–3.8; §§4.9–4.12 |
  | HyperfiniteLengthCategoriesPartII | §§1–2; §§6–7; §14 | §§1.1–1.2; §§2.6–2.7; §5.14 |
  | HyperfiniteLengthCategoriesPartIII | §§7–8; §§9–14; §§15–17 | §§2.7–2.8; §§3.9–3.14; §§4.15–4.17 |
  | HyperfiniteLengthCategoriesPartV | §1 | §1.1 |
  | RestrictionSpacesOfStations | §§5–7; §13; §19 | §§1.5–1.7; §3.13; §5.19 |
  | RestrictionSpacesOfStationsPartII | §§1–4; §7; §§8–16; §19 | §§1.1–1.4; §2.7; §§3.8–3.16; §5.19 |
  | RestrictionSpacesOfStationsPartIII | §§1–5; §§7–10 | §§1.1–1.5; §§2.7–2.10 |
  | RestrictionToSynchronizedIntervals | §12 | §4.12 |
  | RestrictionToSynchronizedIntervalsPartIII | §§3, 7; §11; §§12–13; §15; §§16–18 | §§1.3, 1.7; §2.11; §§3.12–3.13; §4.15; §§5.16–5.18 |
  | VerticalFluxReduction; InterpolationAtRetainedPlacesPartII; InterpolationAtRetainedPlacesPartIII; ExtractionOfGaussianFlags | §1; §9; §1; §1 | §1.1; §1.9; §1.1; §1.1 |

  So the comparison of leakage under injective maps that the family cites as HLC-III §14(b) is HyperfiniteLengthCategoriesPartIII §3.14(b), the cold page (RSS-II §9) is RestrictionSpacesOfStationsPartII §3.9, and the dial theorem (Part III §18(d)) is RestrictionToSynchronizedIntervalsPartIII §5.18(d). In the prerequisites of a section and in the Dependencies of a layer, HyperfiniteLengthCategories and its Parts II, III and V and VerticalFluxReduction are written with the roadmap's full name before every id and without the section sign, so that HyperfiniteLengthCategoriesPartIII 3.14 there is the section of that roadmap that prose writes with the sign; every other roadmap is written there with the sign. Those roadmaps fix their own ids: where one of them numbers a section otherwise, a citation here follows the id that section takes there.
- **Standing notation.** Unless a statement says otherwise, z is plain plates (RestrictionSpacesOfStationsPartII §2.7), m a marquee of z (RestrictionToSynchronizedIntervalsPartIII §5.16), U ∈ Sub V(1), and R_x = reach(U, x) = restrict(spread U, x) for x ∈ ℝˢ (RestrictionToSynchronizedIntervalsPartIII §5.18; RestrictionSpacesOfStationsPartIII §2.10). Pages(z) is the conjunction of the nine pages (RestrictionSpacesOfStationsPartII §3.16(a)) and PlusPage(z) the plus page (RestrictionSpacesOfStationsPartII §5.19(a)); "SectionPage (k)", "ColdPage (k)" and "PlusPage (k)" name their clauses. The station field is written K, with Galois group Gal = Gal(K/ℚ) and degree dg (RestrictionSpacesOfStations §1.5, which writes k for the internal station field); k ∈ ℕˢ is always a count of bits. n is the station parameter of RestrictionSpacesOfStations §1.7(c), with 1/n tiny at v(sharp). x ≲ y and x ≈ y are ≤ₐ and =ₐ at v(sharp), and x ≲_G y, x ≈_G y the same at v(G); ≼ and ≺ without an index are the relations at 2 (HyperfiniteLengthCategoriesPartII §1.1). A G-moderate m ∈ ℕˢ is read in Z_G (VerticalFluxReduction §1.1). D(U, V) = dim U − dim(U ⊓ V) is the leakage (HyperfiniteLengthCategoriesPartIII §3.9(c)). [k] is the internal type of the hypernaturals below k, Ports = [ports], and X^I, U^I and f^I are the powers of ExtractionOfGaussianFlags §1.1(a). resX(s, t) : X(s) → X(t) is the cold restriction of RestrictionSpacesOfStationsPartII §2.7 (the family's short text writes res(s, t)); res alone is the residue map at G (HyperfiniteLengthCategoriesPartII §2.6).
- **Legality.** Families are legal unless a statement says otherwise. A family obtained by composing legal operations with legal families is legal (HyperfiniteLengthCategories §§4.9 and 4.11), and the routes do not repeat it; the transfer of finite identities (HyperfiniteLengthCategories §2.5) and the closure of moderate elements under sums, products and maxima (HyperfiniteLengthCategoriesPartII §1.2(d)) are named where they are used.
- **Words with two meanings.** Each object has its own name here.

  | Here | Not to be confused with |
  | --- | --- |
  | K, the station field; k ∈ ℕˢ, a number of bits | k, the internal station field of RestrictionSpacesOfStations §1.5 |
  | N ∈ ℕˢ, the size of the slot mesh (3.9) | n, the station parameter |
  | a ribbon f : Gal → ℕˢ, a labelling of the branches (2.4) | ribbon(s, x, y, A), the hull of a pair zone in V(x) × V(y), of InterpolationAtRetainedPlacesPartIV §5.20 |
  | Nodes(N), the index type of the mesh (3.9) | row(h, i), the rows of a map h : V(1) → V(ports) (RestrictionToSynchronizedIntervalsPartIII §5.18(c)) |
  | tick(i) = i/N, the points of the mesh | steps(k), the constant of readiness (RestrictionToSynchronizedIntervalsPartIII §2.11) |
  | spill(s, x), the evaluation leakage (1.2) | the noise bound for a pencil of maps, RestrictionToSynchronizedIntervalsPartIII §1.2(e) |
  | Λ, the exponent of the horizon (HyperfiniteLengthCategoriesPartII §5.14(c), which writes L) | L, the lanes of the station parameters |
  | E ∈ ℕˢ of the notch span (5.15(b)) | W ∈ ℕˢ, the number of digits of the marquee |
  | the guard map guard(σ, o) (4.11) | the guard contract of InterpolationAtRetainedPlacesPartIII §5.25; the u-guarded matrices of RestrictionSpacesOfStations §1.3; guarded elements of HyperfiniteLengthCategoriesPartV §1.1(c) |
  | the probe of a quote, its tube (4.14) | the probes of HyperfiniteLengthCategories §3.8 |
  | scalar(c) = c·1 ∈ mat for c ∈ K | scalar(X, a), the action of a ∈ Z_G on an object X (VerticalFluxReduction §1.1(b)) |
  | a full cut (RestrictionToSynchronizedIntervalsPartIII §5.18(b)) | Full matrices (RestrictionSpacesOfStationsPartII §1.2(b)) |
  | ready at G (RestrictionToSynchronizedIntervalsPartIII §2.11) | fork-ready at G (RestrictionToSynchronizedIntervalsPartIII §3.12(b)) |
  | al(x, k, j), the allowance (2.5) | tolls of RestrictionSpacesOfStationsPartIII §1.6 |
  | the slot mesh and its mesh slots chair(r) (3.9) | the meshes of ExtractionOfGaussianFlags; mesh sales (RestrictionSpacesOfStationsPartIII §2.11); the logarithmic mesh slots of OAI26TSF |
  | a tuned slot (3.10) | the tunes of RestrictionToSynchronizedIntervals |
  | a rig (4.11(b)) | rigs of SamplingFromExpandingNets |
  | Src(c), the source of a tube (4.14) | loaded subobjects (RestrictionToSynchronizedIntervalsPartIII §4.15(d)) |
  | resX(s, t), the cold restriction | res, the residue map |
  | D(U, V), the leakage | the folder ER/Dense of the formal library, written out in Locators |

- **Conventions with witnesses.**
  - *Leakage counts what leaves.* D(U, V) is what U has outside V: in a vector-space model (dimension over a field) with V a line and U a different line in a plane, D(U, V) = 1 − 0 = 1, while D(U ⊔ V, V) = 2 − 1 = 1 and D(V, U ⊔ V) = 0. So spill(s, x) = 0 says exactly that ev(s, x)(R_x) ≤ R_(μ_s) (HyperfiniteLengthCategoriesPartIII §3.9(c)).
  - *bit_f(j) reads bit j of the label.* bit_f(j)(σ) = 0 if f(σ) mod 2^(j+1) < 2^j and 1 otherwise, which is the j-th binary digit of f(σ): for f(σ) = 5 = 101 in base two, the bits at j = 0, 1, 2, 3 are 1, 0, 1, 0.
  - *Links put the first summand in the low digit.* link(x, y, w)(a, b) = vx(x, w, 1)a + vx(y, w, natMat(cursor x))b (RestrictionToSynchronizedIntervalsPartIII §5.17(b)); at (x, y, w) = (1, x, x + 1) the unit-width summand enters unshifted and the summand of width x is shifted by cursor(1) = base.
  - *Restriction runs from the larger slot.* resX(s, t) is defined for t ≤ s and goes X(s) → X(t); a plus slot s with t ≤ s gives a plus slot t (3.9(d)), never the reverse.
- **Junk values.** log 0 = 0, so logSize(0) = 0 and the budgets of 5.15 hold at k = 0; ⌊·⌋ on ℕˢ-valued floors is the natural floor; res sends elements that are not moderate at G to 0; shape(a, b, t) is the slot with band (1, 2) and thickness 1 when (a, b, t) is not a band with a thickness (3.9(b)); pick takes the notch whenever no other case applies (4.11(c)).
- **Statuses and the collection's proofs.** Every section carries a status. *T1*: the route written is complete from Mathlib, the cited sections of the named roadmaps and earlier sections. *Definitions*: the section defines. The line "Classification: elementary, stated inline" (2.4, 3.8 and 3.9) marks a section whose mathematical core is elementary (binary digits of labels, closeness of logarithms and reciprocals, rounding to a mesh) and is stated and proved in full here rather than cited. Every statement of 1.1–5.16 except the clauses 2.4(a′), 2.4(c′) and 3.8(a′) has a declaration with a closed term in the files the Locators name (OAI26lib, lean/OAI/NumberTheory at commit 25d68c0, abbreviated ER = EllipticRank) and is proved in the collection's Lean development; the files and declarations are named at each section, in plain type, as the library's names and not as Lean names of this roadmap. The library calls a plus slot Extra, the bit matrix a gate, the allowance toll, the guard map alarm, the source Src(c) Load, the link of a quote closeUp, the emitCols of a quote issueCols, choice branchChoice, the notch tinyNotch, the row of a map peel, the parcel's inverse unsay, the evaluation leakage noise, the node type Nodes(N) of the mesh Row and its points tick step. Written here, and not the collection's: the clauses 2.4(a′), 2.4(c′) and 3.8(a′), the arithmetic of the routes that the library's tactics close without display, every Check and every comparison. OAI26TSF (M2) and OAI26BSD (M1) are cited by printed number and page and are compared, never used. All three texts are machine-written and unrefereed.
- **Formal statements.** Internal types, scales, length categories, plates, slots and cuts are planned in HyperfiniteLengthCategories and its Parts II, III and V, and in RestrictionSpacesOfStations and its Parts II and III; neither pinned library has them. The roadmap's Lean file therefore states no theorem: its module docstring names the four headline theorems of the Summary, hearing at every width (1.3), branch stability (2.6), the guard theorem with radix synchronization (4.12 and 4.13(c)) and the probe law (4.14(d)), as not statable at the pins, each for want of the internal types and length categories and of the plates, slots, marquees and cuts it is stated on. The clauses 2.4(a′) and 2.4(c′) are statable against the pinned Mathlib, but they are elementary facts about functions on an arbitrary type and not headline theorems, so they stay targets of 2.4 only. The file declares no sorry'd data and sets no option.

## Layer 1: Evaluation of a full cut from a slot: from the port width to every width

A slot hears the cut when evaluation from the port width carries the reach at the port width into the reach at the slot's fine length. This layer obtains hearing from cues on an internally finite family of maps V(1) → V(ports), indexed by Ports, and passes from the port width to every width by a leakage that does not grow when the width grows by one.

### 1.1 Plus slots and the port width; jingles and voices

(a) For station parameters, every live slot is a plus slot (RestrictionSpacesOfStationsPartII §5.19(a)), and every plus slot s has μ_s + 1 ≤ ports (RestrictionToSynchronizedIntervalsPartIII §5.18(c)). The condition that defines a plus slot in RestrictionSpacesOfStationsPartII §5.19(a), stated there for plain plates, involves the station parameters only (loft and slotCap are built from their scales, RestrictionSpacesOfStationsPartII §1.1, and bar is one of their settings, RestrictionSpacesOfStations §1.7(c)), and it is read for them here and in 3.9(d). For plain plates with a marquee and a plus slot s, μ_s is a width and Pass(μ_s, ports, 1) holds.

(b) For i ∈ Ports, the *jingle* jingle(i) = vx(1, ports, natMat(base^i)) : V(1) → V(ports), base = base(n) (InterpolationAtRetainedPlacesPartII §1.9), is the i-th component of parcel(ports) (RestrictionToSynchronizedIntervalsPartIII §5.18). For a slot s, a map f : V(ports) → X(s) and i ∈ Ports, the *voice* is voice(s, f, i) = vx(μ_s, ports, 1)∘f∘jingle(i) : V(1) → V(ports). Jingles and voices are legal in all their arguments.

(c) *Listening.* Let z satisfy Pages(z), let s be a plus slot and f : V(ports) → X(s). If voice(s, f, i) passes the cue at U (RestrictionToSynchronizedIntervalsPartIII §5.18(c)) for every i ∈ Ports, then f(R_ports) ≤ R_(μ_s).

Route (T1).
- (a) RestrictionSpacesOfStationsPartII §1.1(b) gives slotCap < floorWide < v(basic) < loft and v(basic) < bar, with v(basic) ≥ 2, so slotCap ≤ bar ≤ bar². A live s has s.b, 1/s.a and s.t at most slotCap, hence s.t ≤ loft, 1/s.a ≤ bar² and s.b ≤ slotCap: a plus slot. For a plus slot, μ_s = s.t·ℓ_s < s.t ≤ loft, as ℓ_s < 1 (RestrictionSpacesOfStations §1.6(b)); and loft + 1 < loft² + 2 ≤ ports, since loft² − loft + 1 > 0 for every real loft (ports = ⌈loft²⌉ + 2, RestrictionToSynchronizedIntervalsPartIII §5.18(c), a definition that involves loft alone). For a marquee, ports is a width, and no page is used for it, although RestrictionToSynchronizedIntervalsPartIII §5.18 stands under the section page: the marquee sets roomy (RestrictionToSynchronizedIntervalsPartIII §5.16), so d = bigger (RestrictionSpacesOfStationsPartII §1.1(a)); loft < v(bigger), as 1 ≺_loft v(bigger) (RestrictionSpacesOfStationsPartII §1.1(b)), so loft is moderate at d, and so is 0 ≤ ports ≤ loft² + 3, moderate elements being closed under sums and products (HyperfiniteLengthCategoriesPartII §1.2(d)). So 0 ≤ μ_s < ports makes μ_s a width, and widths x ≲ y give Pass(x, y, 1) (RestrictionSpacesOfStationsPartII §1.2(c)).
- (b) The components of a copairing are its restrictions to the factors (HyperfiniteLengthCategoriesPartIII §4.16); legality by composition.
- (c) R_ports = parcel(ports)(U^Ports) (RestrictionToSynchronizedIntervalsPartIII §5.18(a)), the join of the images jingle(i)(U) (HyperfiniteLengthCategoriesPartIII §4.16). For a ∈ U, vx(μ_s, ports, 1)(f(jingle(i)a)) = voice(s, f, i)(a) lies in R_ports, because a map that passes the cue sends U into R_ports (RestrictionToSynchronizedIntervalsPartIII §5.18(c)); by the Pass of (a) and the membership rule "vx(x, y, 1)b ∈ R_y if and only if b ∈ R_x" (RestrictionToSynchronizedIntervalsPartIII §5.18(a)), f(jingle(i)a) ∈ R_(μ_s).

*Needs:* RestrictionToSynchronizedIntervalsPartIII §§5.16 and 5.18; RestrictionSpacesOfStations §§1.6 and 1.7; RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.4, 2.7, 3.16 and 5.19; InterpolationAtRetainedPlacesPartII §1.9; ExtractionOfGaussianFlags §1.1; HyperfiniteLengthCategories 4.9 and HyperfiniteLengthCategories 4.11; HyperfiniteLengthCategoriesPartII 1.1 and HyperfiniteLengthCategoriesPartII 1.2; HyperfiniteLengthCategoriesPartIII 4.16.

**Checks.**

- *Plus slots strictly contain the live slots.* The slot with band (1, 2) and thickness 1 is live (2 < slotCap) and plus (1 ≤ loft, 1/1 ≤ bar², 2 ≤ slotCap); the slot with band (1/bar, 2/bar) and thickness 1 is plus but not live, as 1/s.a = bar is not moderate at d while slotCap is (RestrictionSpacesOfStationsPartII §5.19(a), Checks). So (a) is an inclusion, not an equality.
- *The port margin holds for every real loft.* loft² + 2 − (loft + 1) = (loft − 1/2)² + 3/4 ≥ 3/4: at loft = 3 the two sides are 11 and 4, at loft = 1/2 they are 2.25 and 1.5. The bound μ_s + 1 ≤ ports uses only μ_s < loft and this margin.
- *The first jingle is the inclusion.* jingle(0) = vx(1, ports, natMat(base⁰)) = vx(1, ports, 1); an indexing by base^(i+1) would make no jingle the unshifted component, and the join of 1.1(c) would miss the lowest digit of parcel(ports).

Status: T1. Locator: OAI26lib, ER/Dense/Echo.lean (Live.offstage, Extra.ports, matinee, session, jingle, voice, legal_jingle, legal_voice, listen); proved in the collection's Lean development.

### 1.2 Heard slots and the evaluation leakage

A slot s is *heard* (for m and U) if ev(s, ports)(R_ports) ≤ R_(μ_s). The *evaluation leakage* is spill(s, x) = D(ev(s, x)(R_x), R_(μ_s)) ∈ R_G, legal in (s, x). In this section z satisfies Pages(z) and U is full (RestrictionToSynchronizedIntervalsPartIII §5.18(b)).

(a) Let s be live and A a branch family. If voice(s, br(s, A)∘ev(s, ports), i) passes the cue at U for every i ∈ Ports, then br(s, A)(R_(μ_s)) ≤ R_(μ_s).

(b) If s is live and heard, then ver(s, natMat(cursor 1))(R_(μ_s)) ≤ R_(μ_s), where cursor(1) = base (RestrictionToSynchronizedIntervalsPartIII §5.17(a)).

In (c) and (d), z satisfies PlusPage(z) too and s is heard.

(c) If s is a plus slot and x a width with x ≤ ports, then ev(s, x)(R_x) ≤ R_(μ_s).

(d) If s is live and x is a width, then spill(s, x + 1) ≤ spill(s, x).

Route (T1).
- (a) 1.1(c) with f = br(s, A)∘ev(s, ports) gives br(s, A)(ev(s, ports)(R_ports)) ≤ R_(μ_s). Full cuts give vx(μ_s, ports, 1)(R_(μ_s)) ≤ R_ports (RestrictionToSynchronizedIntervalsPartIII §5.18(b), with the Pass of 1.1(a)), and ev(s, ports)∘vx(μ_s, ports, 1) = ver(s, 1)∘ev(s, μ_s) = id (ColdPage (7) and (1); ver(s, 1) = id, RestrictionSpacesOfStationsPartIII §1.4(a)); so R_(μ_s) ≤ ev(s, ports)(R_ports).
- (b) 1 + μ_s ≤ ports (1.1(a)) gives Pass(μ_s, ports, natMat(cursor 1)) (RestrictionToSynchronizedIntervalsPartIII §5.17(a)); then ev(s, ports)∘vx(μ_s, ports, natMat(cursor 1)) = ver(s, natMat(cursor 1)) (ColdPage (7) and (1)), and fullness with hearing gives the claim.
- (c) Pass(x, ports, 1); PlusPage (2) gives ev(s, ports)∘vx(x, ports, 1) = ev(s, x); fullness and hearing.
- (d) Put φ = ver(s, natMat(cursor 1)), P = R_(μ_s) and S = ev(s, x)(R_x). By the splice (RestrictionToSynchronizedIntervalsPartIII §5.18(b)) at the widths 1, x and x + 1, R_(x+1) = link(1, x, x + 1)(R_1 × R_x), with link(1, x, x + 1)(a, b) = vx(1, x + 1, 1)a + vx(x, x + 1, natMat(cursor 1))b. Apply ev(s, x + 1): the first term gives ev(s, 1)a (PlusPage (2); s is plus by 1.1(a)), which lies in P by (c) at width 1; the second gives φ(ev(s, x)b) (ColdPage (7); the Pass holds as 1 + x ≤ x + 1, RestrictionToSynchronizedIntervalsPartIII §5.17(a)), which lies in φ(S). So ev(s, x + 1)(R_(x+1)) ≤ φ(S) ⊔ P, and spill(s, x + 1) ≤ D(φ(S) ⊔ P, P) = D(φ(S), P) ≤ D(φ(S), φ(P)) ≤ D(S, P) = spill(s, x): D increases in its first argument and decreases in its second, D(V ⊔ P, P) = D(V, P) (HyperfiniteLengthCategoriesPartIII §2.8(a)–(b)), φ(P) ≤ P by (b), and maps do not increase D (HyperfiniteLengthCategoriesPartIII §3.14(b)).

*Needs:* 1.1; RestrictionToSynchronizedIntervalsPartIII §§5.16, 5.17 and 5.18; RestrictionSpacesOfStationsPartII §§1.1, 1.2, 2.7, 3.9, 3.16 and 5.19; RestrictionSpacesOfStationsPartIII §1.4; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartIII 2.8, HyperfiniteLengthCategoriesPartIII 3.9 and HyperfiniteLengthCategoriesPartIII 3.14.

**Checks.**

- *Leakage, not its mirror.* With the vector-space model of the Conventions (P a line, φ(S) another line in a plane), D(φ(S) ⊔ P, P) = 2 − 1 = 1 = D(φ(S), P). Read the other way, D′(U, V) = dim V − dim(U ⊓ V) would give D′(φ(S) ⊔ P, P) = 1 − 1 = 0 and D′(φ(S), P) = 1: the identity used in (d) holds for leakage as defined and fails for its mirror.
- *The two extreme cuts.* For U = ⊥ every reach is ⊥ (spread ⊥ = ⊥, RestrictionToSynchronizedIntervalsPartIII §5.16), so every slot is heard and spill vanishes identically; under the section page spread(V(1)) is the whole hub, every reach is the whole section, and again every slot is heard. A Check of (d) needs a cut between these extremes.
- *Hearing is a statement at one width.* spill(s, ports) = 0 is hearing (HyperfiniteLengthCategoriesPartIII §3.9(c)); spill(s, 0) = 0 holds for a heard plus slot by (c) at width 0. What (d) adds is that a width step cannot raise the leakage, which 1.3 turns into vanishing at every width.

Status: T1. Locator: OAI26lib, ER/Dense/Echo.lean (Hear, listen_br, Hear.low, Hear.shift, noise, Hear.step); proved in the collection's Lean development.

### 1.3 Hearing at every width; vertical stability

Let z satisfy Pages(z) and PlusPage(z), let U be full and let s be live and heard.

(a) For every width x, ev(s, x)(R_x) ≤ R_(μ_s).

(b) For every OK matrix A with ht A moderate at d, ver(s, A)(R_(μ_s)) ≤ R_(μ_s).

Route (T1).
- (a) Put x̂ = ⌊x⌋ + 1 ∈ ℕˢ, so x < x̂ ≤ x + 1 and x̂ is a width (Mathlib `Nat.floor_le`, `Nat.lt_floor_add_one`, transferred by HyperfiniteLengthCategories §2.5). Pass(x, x̂, 1), PlusPage (2) and fullness reduce the claim to ev(s, x̂)(R_x̂) ≤ R_(μ_s), that is spill(s, x̂) ≤ 0 (D = 0 if and only if ≤, HyperfiniteLengthCategoriesPartIII §3.9(c)). spill(s, 0) = 0 by 1.2(c) at width 0. Widths are G-moderate (d ≤ bigger < of(bar) ≤ r < G: RestrictionSpacesOfStationsPartII §1.1(a)–(b), RestrictionSpacesOfStations §1.7(c), HyperfiniteLengthCategoriesPartII §1.2(c)–(d)), so the discrete mean value (RestrictionToSynchronizedIntervalsPartIII §1.7(a), first clause) applied to F(i) = −spill(s, i) and x̂ > 0 gives some i < x̂ with x̂·(spill(s, i) − spill(s, i + 1)) ≤ spill(s, 0) − spill(s, x̂) = −spill(s, x̂). Such an i is a width, so the left side is ≥ 0 by 1.2(d), and spill(s, x̂) ≤ 0.
- (b) μ_s + ht A is a width and Pass(μ_s, μ_s + ht A, A) holds (RestrictionSpacesOfStationsPartII §1.2(b)–(c)); ev(s, μ_s + ht A)∘vx(μ_s, μ_s + ht A, A) = ver(s, A) (ColdPage (7) and (1)); fullness and (a) at the width μ_s + ht A.

*Needs:* 1.2; RestrictionToSynchronizedIntervalsPartIII §§1.7 and 5.18; RestrictionSpacesOfStations §1.7; RestrictionSpacesOfStationsPartII §§1.1, 1.2, 2.7, 3.9, 3.16 and 5.19; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategoriesPartII 1.2; HyperfiniteLengthCategoriesPartIII 3.9; Mathlib `Nat.floor_le`, `Nat.lt_floor_add_one`.

**Checks.**

- *Why ⌊x⌋ + 1 and not ⌈x⌉.* At x = 0, ⌈x⌉ = 0 leaves no step for the mean value, which asks a positive count; ⌊0⌋ + 1 = 1. At x = 2.5, x̂ = 3 with 2.5 < 3 ≤ 3.5.
- *A sequence that the step law excludes.* For the leakages (0, 1, 0, 1) at the widths 0, 1, 2, 3, the mean value finds i = 0 or i = 2 with 3·(0 − 1) = −3 ≤ −1, and nothing forces the last value to vanish; 1.2(d) excludes the increase at i = 0, and a nonincreasing sequence of values ≥ 0 that starts at 0 is identically 0.
- *The target width must grow by the height.* If ht A ≥ 1/2, Pass(μ_s, μ_s, A) would ask μ_s + ht A ≲ μ_s, which fails since 1/2 is not tiny; so (b) evaluates at the width μ_s + ht A, where the Pass holds, and a form of (b) at the width μ_s would cover only matrices of tiny height.

Status: T1. Locator: OAI26lib, ER/Dense/Echo.lean (Hear.ev, Hear.ver); proved in the collection's Lean development.

### Examples

The live slot with band (1, 2) and thickness 1, which is plus, against the plus slot with band (1/bar, 2/bar), which is not live (1.1); the cuts ⊥ and V(1), for which every slot is heard (1.2); the targets ⌊x⌋ + 1 at x = 0 and x = 2.5 (1.3).

### Dependencies

1.1 needs RestrictionToSynchronizedIntervalsPartIII §§5.16 and 5.18, RestrictionSpacesOfStations §§1.6 and 1.7, RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.4, 2.7, 3.16 and 5.19, InterpolationAtRetainedPlacesPartII §1.9, ExtractionOfGaussianFlags §1.1, HyperfiniteLengthCategories 4.9 and HyperfiniteLengthCategories 4.11, HyperfiniteLengthCategoriesPartII 1.1 and HyperfiniteLengthCategoriesPartII 1.2 and HyperfiniteLengthCategoriesPartIII 4.16. 1.2 needs 1.1, RestrictionToSynchronizedIntervalsPartIII §§5.16, 5.17 and 5.18, RestrictionSpacesOfStationsPartII §§1.1, 1.2, 2.7, 3.9, 3.16 and 5.19, RestrictionSpacesOfStationsPartIII §1.4, HyperfiniteLengthCategoriesPartII 2.6 and HyperfiniteLengthCategoriesPartIII 2.8, HyperfiniteLengthCategoriesPartIII 3.9 and HyperfiniteLengthCategoriesPartIII 3.14. 1.3 needs 1.2, RestrictionToSynchronizedIntervalsPartIII §§1.7 and 5.18, RestrictionSpacesOfStations §1.7, RestrictionSpacesOfStationsPartII §§1.1, 1.2, 2.7, 3.9, 3.16 and 5.19, HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategoriesPartII 1.2, HyperfiniteLengthCategoriesPartIII 3.9 and Mathlib.

## Layer 2: Branch families read from binary labels; stability under every cheap branch family

A branch family is read from a list of matrices through an injective labelling of the Galois group by naturals below 2^k. Splitting the list along the last bit writes the family as a fork whose third member is a bit matrix, and the descent along forks of RestrictionToSynchronizedIntervalsPartIII carries stability from the k bit matrices and the vertical matrices to every cheap branch family.

### 2.4 Ribbons, reels and bit matrices

Let z be station parameters, with station field K and Galois group Gal (RestrictionSpacesOfStations §§1.5 and 1.7). A matrix A ∈ mat is *calm below* x ∈ ℝˢ if A is OK and ht A ≤ x (RestrictionSpacesOfStationsPartII §1.2(b)). A *ribbon* is an internal map f : Gal → ℕˢ and a *reel* an internal map a : ℕˢ → mat. For a ribbon f, a reel a and j ∈ ℕˢ: read_f(a) is the branch family σ ↦ a(f(σ)); the *bit matrix* bit_f(j) is the branch family σ ↦ 0 if f(σ) mod 2^(j+1) < 2^j, and 1 otherwise; f *fits* k if f is injective and f(σ) < 2^k for every σ. A reel a is calm below x if every a(i) is, and a *beats at* j if a(i mod 2^j) = a(i) for every i. Put half₀(j, a)(i) = a(i mod 2^j), half₁(j, a)(i) = a(i mod 2^j + 2^j) − a(i mod 2^j), and, for i ∈ ℕˢ, wind(j, a, i)(r) = half₀(j, a)(r) + natMat(i)·half₁(j, a)(r). All of these are internal, as transfers of the standard definitions (HyperfiniteLengthCategories §2.5).

(a) bit_f(j)·A = A·bit_f(j) for every branch family A; read_f(wind(j, a, i)) = read_f(half₀(j, a)) + vert(natMat i)·read_f(half₁(j, a)); wind(j, a, i) beats at j; if a beats at j + 1, then read_f(a) = read_f(half₀(j, a)) + bit_f(j)·read_f(half₁(j, a)); and if a beats at 0, then read_f(a) = vert(a(0)).

(a′) *Binary labels over every ring.* Let R be a ring, Γ a type, f : Γ → ℕ, and R^Γ the ring of functions Γ → R. For a : ℕ → R, j ∈ ℕ and r ∈ R define read_f(a) = a∘f, bit_f(j), half₀(j, a), half₁(j, a) and the beats by the formulas above, and wind(j, a, r)(i) = half₀(j, a)(i) + r·half₁(j, a)(i). Then bit_f(j) is central in R^Γ; read_f(wind(j, a, r)) = read_f(half₀(j, a)) + r̲·read_f(half₁(j, a)), with r̲ the constant function; wind(j, a, r) beats at j; if a beats at j + 1, then read_f(a) = read_f(half₀(j, a)) + bit_f(j)·read_f(half₁(j, a)); and if a beats at 0, then read_f(a) is the constant function a(0). (a) is the transfer of (a′) at R = mat, Γ = Gal and r = natMat(i).

(b) For a branch family A, every A_σ is calm below x if and only if OkB(A) and htB(A) ≤ x. OkB(bit_f(j)), htB(bit_f(j)) ≤ 0 and CheapB(bit_f(j)).

(c) *Unpacking.* If f fits k and OkB(A), some reel a is calm below htB(A), beats at k and has read_f(a) = A.

(c′) *Unpacking over every ring.* With R, Γ and f as in (a′), let f be injective with f(σ) < 2^k for every σ, and let Γ be nonempty. Then for every A ∈ R^Γ some a : ℕ → R beats at k, has read_f(a) = A, and takes only values of A. (c) follows from the transfer of (c′) at R = mat and Γ = Gal, with (b).

(d) Let a be calm below x. If x is moderate at d, then CheapB(read_f(a)). half₀(j, a) is calm below x and half₁(j, a) below x + 1/n. If x + logSize(i) + 1/n + 1/n ≤ y, then wind(j, a, i) is calm below y.

Route (T1).
- (a′) Pointwise in σ. The values of bit_f(j) are 0 and 1, central in R. The identity for wind is its definition read at f(σ). (i mod 2^j) mod 2^j = i mod 2^j (Lean core `Nat.mod_mod`) gives the beat of wind. For the split put p = f(σ) mod 2^(j+1); the beat at j + 1 gives a(f(σ)) = a(p), and f(σ) mod 2^j = p mod 2^j as 2^j divides 2^(j+1) (Lean core `Nat.mod_mod_of_dvd`). If p < 2^j the bit is 0 and p mod 2^j = p; otherwise the bit is 1, p mod 2^j = p − 2^j, and half₀ + half₁ at f(σ) is a(p). The beat at 0 says a(i) = a(i mod 1) = a(0).
- (a) Transfer (HyperfiniteLengthCategories §2.5) of (a′) for the ring of matrices over K on L × L (RestrictionSpacesOfStationsPartII §1.2(a)), the internally finite type Gal, an internal f and r = natMat(i); vert(natMat i) is the constant family.
- (b) htB(A) = max_σ ht(A_σ) over the internally finite nonempty Gal (RestrictionSpacesOfStationsPartII §1.2(b); RestrictionSpacesOfStations §1.5). The values of a bit matrix are 0 and 1, OK of height 0; and 0 ≤ priceB ≤ htB on OkB families (RestrictionSpacesOfStationsPartII §1.2(c)), so CheapB.
- (c′) a(i) = A(invFun f (i mod 2^k)) (Mathlib `Function.invFun`, defined as Γ is nonempty) beats at k by `Nat.mod_mod`; f(σ) mod 2^k = f(σ) as f(σ) < 2^k, and invFun f (f(σ)) = σ (Mathlib `Function.leftInverse_invFun`); every a(i) is a value of A.
- (c) Transfer of (c′) at R = mat and Γ = Gal, nonempty (RestrictionSpacesOfStations §1.5); every a(i) is some A_σ, calm below htB(A) by (b).
- (d) By (b), 0 ≤ priceB(read_f a) ≤ htB(read_f a) ≤ x. OK matrices are closed under +, − and products; ht(B − C) ≤ max(ht B, ht C) + 1/n; ht(B + natMat(i)C) ≤ max(ht B, ht natMat(i) + ht C) + 1/n ≤ max(x, logSize(i) + x + 1/n) + 1/n = x + logSize(i) + 2/n, as 0 ≤ ht natMat(i) ≤ logSize(i) (RestrictionSpacesOfStationsPartII §1.2(c)).

*Needs:* RestrictionSpacesOfStations §§1.5 and 1.7; RestrictionSpacesOfStationsPartII §§1.1 and 1.2; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategoriesPartII 1.2; Mathlib `Function.invFun`, `Function.leftInverse_invFun`.

**Checks.**

- *A computed bit matrix.* For f(σ) = 5, which is 101 in base two, bit_f(0)(σ) = 1 (5 mod 2 = 1 ≥ 1), bit_f(1)(σ) = 0 (5 mod 4 = 1 < 2), bit_f(2)(σ) = 1 (5 mod 8 = 5 ≥ 4) and bit_f(3)(σ) = 0 (5 mod 16 = 5 < 8). Comparing f(σ) mod 2^j with 2^(j−1) instead would read bit j − 1 and give 1 at j = 1. The convention agrees with Lean core's `Nat.testBit`, which reads ⌊x/2^j⌋ mod 2 = 1 (`Nat.testBit_eq_decide_div_mod_eq`), as x mod 2^(j+1) ≥ 2^j says the same of x.
- *The split, computed.* Let a beat at 2 and j = 1. At f(σ) = 6: 6 mod 4 = 2 ≥ 2, so the bit is 1, half₀(1, a)(6) = a(0) and half₁(1, a)(6) = a(2) − a(0), with sum a(2) = a(6). At f(σ) = 5: 5 mod 4 = 1 < 2, the bit is 0 and half₀(1, a)(5) = a(1) = a(5).
- *The beat at j + 1 is needed.* Over R = ℤ, a(i) = i beats at no j; at j = 1 and f(σ) = 6 the right side of the split is a(0) + 1·(a(2) − a(0)) = 2, while a(6) = 6.
- *Why the bit takes the values 0 and 1.* Over the ring of 2 × 2 integer matrices, a family whose value at some σ is the elementary matrix E₁₂ does not commute with the constant family E₂₁, since E₁₂E₂₁ = E₁₁ and E₂₁E₁₂ = E₂₂; the values 0 and 1 are central in every ring, and mat is not commutative once |L| ≥ 2.
- *Unpacking needs an injective label and a nonempty Γ.* If f(σ) = f(τ) for σ ≠ τ, every read_f(a) takes the same value at σ and τ, so no reel reads a family with A_σ ≠ A_τ. If Γ is empty, A has no values, and no a : ℕ → R takes only values of A, although read_f(a) = A holds for every a.

Classification: elementary, stated inline.

Status: T1. Locator: OAI26lib, ER/Dense/Ribbon.lean (Calm, Ribbon, Reel, read, gate, gate_comm, Fit, CalmReel, Beat, half₀, half₁, wind, Ribbon.wind, beat_wind, split, flat, calm_iff, Ribbon.gate_calm, Ribbon.gate_cheap, Ribbon.unpack, CalmReel.cheap, CalmReel.fst, CalmReel.diff, CalmReel.wind); proved in the collection's Lean development. (a′) and (c′) are written here.

### 2.5 Small scalars and forks from bit matrices

Let z satisfy Pages(z), with its marquee m, and let s be a live slot.

(a) For G-moderate i ∈ ℕˢ, br(s, vert(natMat i)) = scalar(X(s), i) (VerticalFluxReduction §1.1(b)).

(b) Let k ∈ ℕˢ with samples(k) = 4k + 4 G-moderate (RestrictionToSynchronizedIntervalsPartIII §3.12(b)), f a ribbon, j ∈ ℕˢ, a a reel beating at j + 1 and calm below x with x moderate at d, and suppose br(s, bit_f(j))(R_(μ_s)) ≤ R_(μ_s). Then (br(s, read_f(half₀(j, a))), br(s, read_f(half₁(j, a))), br(s, bit_f(j))) is a fork (RestrictionToSynchronizedIntervalsPartIII §3.12) on the subobject R_(μ_s) of the map br(s, read_f(a)), with children i ↦ br(s, read_f(wind(j, a, i))) for i ∈ [samples(k)].

(c) *Allowances.* For station parameters, x ∈ ℝˢ and k, j ∈ ℕˢ put al(x, k, j) = x + (k − j)/(k + 1), the difference k − j taken in ℝˢ (negative for j > k). If x is moderate at d and j ≤ k, al(x, k, j) is moderate at d. If i and k are G-moderate, al(x, k, j + 1) + logSize(i) + 1/n + 1/n ≤ al(x, k, j).

Route (T1).
- (a) logSize(i) ≈ 0 for G-moderate i (RestrictionToSynchronizedIntervalsPartIII §5.17(a)) and ht natMat(i) ≤ logSize(i) (RestrictionSpacesOfStationsPartII §1.2(c)), so Pass(μ_s, μ_s, natMat i) holds, and ColdPage (7) and (1) give ver(s, natMat i) = vx(μ_s, μ_s, natMat i). For b ∈ X(s) = V(μ_s): enter(vx(μ_s, μ_s, natMat i)b) = wheel(i)(enter b) (RestrictionToSynchronizedIntervalsPartIII §5.17(c)); wheel(i) = scalar(hub, i), by RestrictionToSynchronizedIntervalsPartIII §3.13(a) for the ℤˢ-module structure x ↦ act(x·1) of RestrictionToSynchronizedIntervalsPartIII §4.15(b); enter commutes with scalars (RestrictionToSynchronizedIntervalsPartIII §1.3(a)) and is injective (RestrictionToSynchronizedIntervalsPartIII §5.16). Finally ver(s, A) = br(s, vert A) (RestrictionSpacesOfStationsPartII §2.7(b)).
- (b) By 2.4(b) and (d), bit_f(j), read_f(half₀(j, a)) (calm below x) and read_f(half₁(j, a)) (calm below x + 1/n, moderate at d) are CheapB, and so are their sums and products and vert(natMat i) for i < samples(k) (priceB(vert natMat i) = price(natMat i) ≤ logSize(i) ≈ 0; RestrictionSpacesOfStationsPartII §1.2(c)). The split of 2.4(a) with ColdPage (4) and (5) gives br(s, read_f a) = br(s, read_f half₀) + br(s, bit_f(j))∘br(s, read_f half₁). The wind identity of 2.4(a) with (a) gives child_i = br(s, read_f half₀) + scalar(X(s), i)∘br(s, read_f half₁), the child a + i·b of the fork (RestrictionToSynchronizedIntervalsPartIII §1.3(a)). Commutation: br(s, bit_f(j))∘br(s, B) = br(s, bit_f(j)·B) = br(s, B·bit_f(j)) = br(s, B)∘br(s, bit_f(j)) for B = read_f(wind(j, a, i)), by ColdPage (5) and 2.4(a). samples(k) > 0 is G-moderate, and the third member keeps R_(μ_s) by hypothesis.
- (c) 0 ≤ (k − j)/(k + 1) ≤ 1 for j ≤ k, and moderate elements are closed under sums (HyperfiniteLengthCategoriesPartII §1.2(d)). As al(x, k, j) − al(x, k, j + 1) = 1/(k + 1) for every j, the step reads logSize(i) + 2/n ≤ 1/(k + 1), that is (k + 1)(log i + 2) ≤ n. The left side is at most (k + 1)(i + 2) (log i ≤ i, Mathlib `Real.log_le_self` transferred; log 0 = 0), which is G-moderate and so below v(sharp)^c for a standard c, as G ≤ sharp (RestrictionSpacesOfStations §1.7(c); HyperfiniteLengthCategoriesPartII §1.2(d)); n exceeds every standard power of v(sharp), because 1 ≺_v(sharp) T and T⁴ ≺_v(sharp) n (RestrictionSpacesOfStations §1.7(c)).

*Needs:* 2.4; RestrictionToSynchronizedIntervalsPartIII §§1.3, 3.12, 3.13, 4.15, 5.16, 5.17 and 5.18; RestrictionSpacesOfStations §1.7; RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.4, 2.7, 3.9 and 3.16; RestrictionSpacesOfStationsPartIII §1.4; VerticalFluxReduction 1.1; HyperfiniteLengthCategoriesPartII 1.2; Mathlib `Real.log_le_self`.

**Checks.**

- *Allowances, computed.* For k = 3: al(x, 3, j) = x + 3/4, x + 1/2, x + 1/4, x at j = 0, 1, 2, 3, each step being 1/(k + 1) = 1/4, so the step inequality asks logSize(i) + 2/n ≤ 1/4. At j = k the allowance is x itself; at j = 0 it is below x + 1, which keeps it moderate wherever x is. The difference k − j is the one of ℝˢ: at k = j = 0, al(x, 0, 1) = x − 1 and the step asks logSize(i) + 2/n ≤ 1, which holds; read as the truncated difference of naturals, al(x, 0, 1) would be x and the step would ask logSize(i) + 2/n ≤ 0, false at i = 0.
- *Small scalars at the ends.* At i = 0, br(s, vert 0) = 0 = scalar(X(s), 0) (RestrictionSpacesOfStationsPartIII §1.4(a)); at i = 1, br(s, vert 1) = id = scalar(X(s), 1) (ColdPage (3)). (a) agrees with both.
- *Children against the map.* If bit j of every label is 1, bit_f(j) = 1, br(s, bit_f(j)) = id (ColdPage (3)) and the map br(s, read_f a) is the child at i = 1; if bit j of every label is 0, bit_f(j) = 0 and the map is the child at i = 0. For k = 1 there are samples(1) = 8 children, at i = 0, …, 7, on the line through these two.

Status: T1. Locator: OAI26lib, ER/Dense/Harp.lean (scansion, phrase, toll, toll_mod, toll_step); proved in the collection's Lean development.

### 2.6 Branch stability

Let z satisfy Pages(z) and PlusPage(z); let k ∈ ℕˢ be fork-ready at G (RestrictionToSynchronizedIntervalsPartIII §3.12(b)), f a ribbon fitting k, s a live slot, U full, s heard, and br(s, bit_f(j))(R_(μ_s)) ≤ R_(μ_s) for every j < k.

(a) If OkB(A) and htB(A) is moderate at d, then br(s, A)(R_(μ_s)) ≤ R_(μ_s).

(b) The same holds for every CheapB branch family A.

Route (T1).
- (a) 2.4(c) gives a reel a calm below h = htB(A), beating at k, with read_f(a) = A. Apply the descent along forks (RestrictionToSynchronizedIntervalsPartIII §3.12(b)) to X = X(s), torsion-free as V(μ_s) is (RestrictionToSynchronizedIntervalsPartIII §5.17(d)), the subobject R_(μ_s), the internal type of reels, op(b) = br(s, read_f b), next(j, b, i) = wind(j, b, i), and the internal predicate ok(j, b): b beats at j and is calm below al(h, k, j). ok(k, a) holds, as al(h, k, k) = h. Leaves: ok(0, b) gives op(b) = ver(s, b(0)) (2.4(a)) with b(0) OK and ht b(0) ≤ al(h, k, 0), moderate at d (2.5(c)), and 1.3(b) applies. Steps: for j < k and ok(j + 1, b), each wind(j, b, i) with i < samples(k) (G-moderate) beats at j and is calm below al(h, k, j) (2.4(a) and (d) with 2.5(c)), and 2.5(b) gives the fork with these children.
- (b) RestrictionSpacesOfStationsPartIII §1.1(b) gives an integral c ≠ 0 with OkB(c·A), home(c)/n ≤ priceB(A) + 1/n and htB(c·A) ≤ priceB(A) + 1/n. scalar(c) is OK, Cheap and of height home(c)/n, moderate at d (RestrictionSpacesOfStationsPartIII §1.1(a); RestrictionSpacesOfStationsPartII §1.2(c)), and V = ver(s, scalar c) is bijective (RestrictionSpacesOfStationsPartIII §1.4(b)). By 1.3(b), V(R) ≤ R for R = R_(μ_s), with equality as the dimensions agree (HyperfiniteLengthCategoriesPartIII §§3.9(c) and 3.13(a)). Then D(br(s, A)(R), R) = D(V(br(s, A)(R)), V(R)) = D(br(s, c·A)(R), R) = 0: injective maps keep D (HyperfiniteLengthCategoriesPartIII §3.14(b)), br(s, c·A) = V∘br(s, A) (RestrictionSpacesOfStationsPartIII §1.4(b)), and (a) applies to c·A.

*Needs:* 1.3; 2.4; 2.5; RestrictionToSynchronizedIntervalsPartIII §§3.12, 5.17 and 5.18; RestrictionSpacesOfStationsPartII §§1.1, 1.2, 2.7, 3.16 and 5.19; RestrictionSpacesOfStationsPartIII §§1.1 and 1.4; HyperfiniteLengthCategoriesPartII 1.2; HyperfiniteLengthCategoriesPartIII 3.9, HyperfiniteLengthCategoriesPartIII 3.13 and HyperfiniteLengthCategoriesPartIII 3.14.

**Checks.**

- *The fit is what makes the hypothesis informative.* If Gal = {σ, τ} and f(σ) = f(τ) = 0, every bit matrix of f is 0 (0 mod 2^(j+1) = 0 < 2^j), so the hypothesis on bit matrices holds for every cut, and every read_f(a) is constant; the family A with A_σ = 1 and A_τ = 0 is read from no reel, and nothing reaches it. f fits k only if it separates the branches.
- *Clearing a denominator, computed.* For the station field ℚ(i) and A = vert(scalar(1/2)), priceB(A) = price(scalar(1/2)) = (log 2)/n (RestrictionSpacesOfStationsPartIII §1.1, Checks), and c = 2 gives c·A = vert(1), OkB of height 0 ≤ priceB(A) + 1/n. A itself is not OkB, so (a) does not apply to it, while (b) does: ver(s, scalar 2)∘br(s, A) = br(s, vert 1) = id keeps R_(μ_s), and ver(s, scalar 2) is a bijection of X(s) onto itself that keeps R_(μ_s).
- *The descent starts at the height of A.* For k = 2 the allowances at j = 2, 1, 0 are h, h + 1/3 and h + 2/3: the reel of A is calm below h, and the leaves are calm below h + 2/3, still moderate at d, where 1.3(b) applies.

Status: T1. Locator: OAI26lib, ER/Dense/Harp.lean (stable_ok, stable_br); proved in the collection's Lean development.

### Examples

The bit matrix of the label 5 (2.4); the split at the labels 6 and 5 (2.4); the allowances at k = 3 (2.5); the clearing of scalar(1/2) over ℚ(i) (2.6).

### Dependencies

2.4 needs RestrictionSpacesOfStations §§1.5 and 1.7, RestrictionSpacesOfStationsPartII §§1.1 and 1.2, HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategoriesPartII 1.2 and Mathlib. 2.5 needs 2.4, RestrictionToSynchronizedIntervalsPartIII §§1.3, 3.12, 3.13, 4.15, 5.16, 5.17 and 5.18, RestrictionSpacesOfStations §1.7, RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.4, 2.7, 3.9 and 3.16, RestrictionSpacesOfStationsPartIII §1.4, VerticalFluxReduction 1.1, HyperfiniteLengthCategoriesPartII 1.2 and Mathlib. 2.6 needs 1.3, 2.4, 2.5, RestrictionToSynchronizedIntervalsPartIII §§3.12, 5.17 and 5.18, RestrictionSpacesOfStationsPartII §§1.1, 1.2, 2.7, 3.16 and 5.19, RestrictionSpacesOfStationsPartIII §§1.1 and 1.4, HyperfiniteLengthCategoriesPartII 1.2 and HyperfiniteLengthCategoriesPartIII 3.9, HyperfiniteLengthCategoriesPartIII 3.13 and HyperfiniteLengthCategoriesPartIII 3.14.

## Layer 3: Graph masks under changes of width and slot; peers; a linear mesh of slots and transport of stability

The graph mask MM(s, x, y, A) records the pairs of sections that the branch action of A relates through evaluation at s. This layer shows that it does not move under changes of the widths or of the slot that are tiny at G, compares peers, and builds an internally finite mesh of slots, linear in the endpoints and the thickness, from which stability transfers to every plus slot.

### 3.7 Graph masks

Let z be plates, plain or not, and s, t slots; w is the lane wire and MM(s, x, y, A) the zone of RestrictionSpacesOfStationsPartII §3.13.

(a) A pin (a₁, a₂) of w × w (HyperfiniteLengthCategoriesPartIII §2.5) lies in MM(s, x, y, A) if and only if a₁ ∈ v(x), a₂ ∈ v(y) and br(s, A)(ev(s, x)(view a₁)) = ev(s, y)(view a₂), the views taken in V(x) and V(y) (HyperfiniteLengthCategoriesPartIII §3.9(a)). A pin a of w lies in the zone of ker ev(s, x) if and only if a ∈ v(x) and ev(s, x)(view a) = 0.

In (b)–(e), z satisfies Pages(z) and s is live.

(b) MM(s, x, y, 0) = v(x) × (zone of ker ev(s, y)), and height(MM(s, x, y, 0)) = height(zone of ker ev(s, y)).

(c) For widths x and y and a pin a of both v(x) and v(y): ev(s, x)(view a) = ev(s, y)(view a), the views taken in V(x) and in V(y).

(d) For widths x, x′, y and y′: x ≲_G x′ and y ≲_G y′ give MM(s, x, y, A) ≤ MM(s, x′, y′, A); x ≈_G x′ and y ≈_G y′ give MM(s, x, y, A) = MM(s, x′, y′, A).

(e) If t ≤ s, x and y are widths, μ_s ≈_G μ_t and CheapB(A), then MM(s, x, y, A) = MM(t, x, y, A).

Route (T1).
- (a) MM is the zone of the preimage of graph br(s, A) under ev(s, x) × ev(s, y) (RestrictionSpacesOfStationsPartII §3.13), and a pin lies in a subobject exactly when its view does (HyperfiniteLengthCategoriesPartIII §3.9(b)); the kernel likewise.
- (b) br(s, 0) = 0 (RestrictionSpacesOfStationsPartIII §1.4(a)); heights of products add (RestrictionSpacesOfStations §5.19(a)), and height(v(x)) = 0 (SectionPage (4)).
- (c) Say x ≤ y. Pass(x, y, 1) holds, and vx(x, y, 1)(view a) = view(track(1)a) = view a (RestrictionSpacesOfStationsPartIII §1.3(a); track(1) = id, RestrictionSpacesOfStationsPartII §1.4(a)); ColdPage (7) with ver(s, 1) = id (RestrictionSpacesOfStationsPartIII §1.4(a)).
- (d) v(x) ≤ v(x′) (RestrictionSpacesOfStationsPartIII §1.3(c)), and (c) moves the defining equation between the widths.
- (e) t is live (RestrictionSpacesOfStationsPartII §1.1(c)). resX(s, t) is surjective (RestrictionSpacesOfStationsPartIII §1.5(b)) between objects of dimensions unit·res μ_s and unit·res μ_t (RestrictionSpacesOfStationsPartIII §1.5(d)), which agree as μ_s ≈_G μ_t (HyperfiniteLengthCategoriesPartII §2.6(b)), so it is bijective (HyperfiniteLengthCategoriesPartIII §3.13(a)). The defining equation therefore holds if and only if it holds after resX(s, t), and resX(s, t)∘br(s, A) = br(t, A)∘resX(s, t) and resX(s, t)∘ev(s, ·) = ev(t, ·) (ColdPage (9) and (8)).

*Needs:* RestrictionSpacesOfStations §5.19; RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.4, 2.7, 3.8, 3.9, 3.13 and 3.16; RestrictionSpacesOfStationsPartIII §§1.3, 1.4 and 1.5; HyperfiniteLengthCategoriesPartII 1.1 and HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartIII 2.5, HyperfiniteLengthCategoriesPartIII 3.9 and HyperfiniteLengthCategoriesPartIII 3.13.

**Checks.**

- *The branch action acts on the first coordinate.* MM pairs (u, v) with ev(s, y)v = br(s, A)(ev(s, x)u). At A = 0 this leaves u free in v(x) and puts v in the kernel zone, which is (b); the mirrored convention ev(s, x)u = br(s, A)(ev(s, y)v) would give the kernel in the first factor and v(y) in the second.
- *Diagonal pins at the identity.* For A = vert(1), br(s, A) = id (ColdPage (3)). For widths x ≤ y, every pin a of v(x) lies in v(y) (RestrictionSpacesOfStationsPartIII §1.3(c)), and (a) with (c) puts (a, a) in MM(s, x, y, vert 1).
- *A kernel of height zero.* At y = μ_s, ev(s, μ_s) = id (ColdPage (1)) has kernel ⊥, whose zone is den, of height 0 (SectionPage (5)); so (b) gives height(MM(s, x, μ_s, 0)) = 0 for every x. The height of MM at the zero family measures the kernel of evaluation and nothing else.

Status: T1. Locator: OAI26lib, ER/Rebase/MM.lean (mem_MM, mem_ev_ker, MM_zero, ht_MM_zero, ev_view, MM_width_le, MM_width, MM_slot); proved in the collection's Lean development.

### 3.8 Peers

(a) For a scale g and x, y > 0 with 1/x moderate at g and x =ₐ_v(g) y: log x =ₐ_v(g) log y and 1/x =ₐ_v(g) 1/y.

(a′) *Closeness at every element.* For every h ∈ ℝˢ and x, y > 0 with 1/x ≼_h 1 and x =ₐ_h y: log x =ₐ_h log y and 1/x =ₐ_h 1/y, the relations being those of HyperfiniteLengthCategoriesPartII §1.1(a), at s_h = max(2, |h|). (a) is the case h = v(g), moderate at g meaning ≼_v(g) 1 (HyperfiniteLengthCategoriesPartII §1.2(d)).

(b) For station parameters, slots s and t are *peers* if both are live, 1 ≼_v(G) μ_s, and s.a ≈_G t.a, s.b ≈_G t.b and s.t ≈_G t.t. For peers, ℓ_s ≈_G ℓ_t, μ_s ≈_G μ_t, ν_s ≈_G ν_t and self_s ≈_G self_t; and some slot u has u ≤ s, u ≤ t, and s, u peers.

(c) If z (plates, plain or not) satisfies Pages(z), s and t are peers, x and y are widths and CheapB(A), then MM(s, x, y, A) = MM(t, x, y, A).

Route (T1).
- (a′) From 1/x ≤ s_hᶜ for a standard c and |x − y| ≺_h 1: |x − y| ≤ s_h^(−c−1) ≤ x/2, so y ≥ x/2 and 1/y ≤ 2s_hᶜ ≤ s_h^(c+1). log u − log w ≤ (u − w)/w for u, w > 0 (Mathlib `Real.log_le_sub_one_of_pos` at u/w, transferred by HyperfiniteLengthCategories §2.5), so |log x − log y| ≤ |x − y|·max(1/x, 1/y), the product of an element ≺_h 1 and one ≼_h 1, which is ≺_h 1 (HyperfiniteLengthCategoriesPartII §1.1(b)); and 1/x − 1/y = (y − x)/(xy) likewise.
- (a) (a′) at h = v(g).
- (b) Live slots have s.a ≥ 1/slotCap and s.b, s.t ≤ slotCap, moderate at G (RestrictionSpacesOfStationsPartII §1.1(c), d < G). By (a), 1/s.a ≈_G 1/t.a, so s.b/s.a ≈_G t.b/t.a (products of close moderate elements, HyperfiniteLengthCategoriesPartII §1.1(b)), and (a) for b/a, whose reciprocal is at most 1, gives ℓ_s ≈_G ℓ_t. μ = tℓ and ν = t(1/a − 1/b) have close moderate factors (ℓ < 1 and 1/b ≤ 1/a; RestrictionSpacesOfStations §1.6(b)). self = tν·log(2/ℓ): μ_s ≥ v(G)^(−c) and s.t ≤ slotCap make 1/ℓ_s moderate (ℓ_s = μ_s/s.t), so 2/ℓ is close by (a), log(2/ℓ) is close by (a) and moderate (at most 2/ℓ), and tν is moderate. The meet: u has band (max(s.a, t.a), min(s.b, t.b)) and thickness min(s.t, t.t). s.b − s.a ≥ ℓ_s·s.a (log r ≤ r − 1 at r = s.b/s.a), which is not tiny (ℓ_s ≥ μ_s/s.t, s.a ≥ 1/slotCap), and the ends of the bands move by tiny amounts, so max a < min b; min b ≤ s.b ≤ 2s.a ≤ 2·max a; so u is a slot, live as u ≤ s (RestrictionSpacesOfStationsPartII §1.1(c)), with a, b and t within tiny amounts of those of s.
- (c) Take u from (b): 3.7(e) for (s, u), with μ_s ≈_G μ_u, and for (t, u), with μ_t ≈_G μ_s ≈_G μ_u.

*Needs:* 3.7; RestrictionSpacesOfStations §1.6; RestrictionSpacesOfStationsPartII §§1.1, 1.2, 3.13 and 3.16; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategoriesPartII 1.1 and HyperfiniteLengthCategoriesPartII 1.2; Mathlib `Real.log_le_sub_one_of_pos`.

**Checks.**

- *A moderate reciprocal is needed.* For ε > 0 tiny at v(g), x = ε and y = 2ε satisfy x =ₐ_v(g) y, yet log y − log x = log 2 is not tiny and 1/x − 1/y = 1/(2ε) is not even moderate; 1/x = 1/ε is not moderate, so (a) does not apply.
- *(a′) at a standard element.* For a standard h ≥ 2, ≼_h is ≼ and ≺_h is ≺; (a′) says that if 1/x is finite and x − y is infinitesimal then so are log x − log y and 1/x − 1/y, the continuity of log and of inversion at points bounded away from 0, read in ℝˢ.
- *Peers, computed.* For ε > 0 tiny at v(G), the slots with bands (1, 2) and (1 + ε, 2) and thickness 1 are live, μ = log 2 is not tiny, and they are peers; ℓ differs by log(1 + ε) ≤ ε, and the meet is the slot with band (1 + ε, 2).
- *The lower bound on μ_s is what gives the meet.* Without 1 ≼_v(G) μ_s, the slots with bands (1, 1 + ε) and (1 + 2ε, 1 + 3ε) and thickness 1 would have close a, b and t, but max(a) = 1 + 2ε > 1 + ε = min(b): no slot lies below both.

Classification: elementary, stated inline.

Status: T1. Locator: OAI26lib, ER/Rebase/Peer.lean (log_close, inv_close, Peer, Peer.ell, Peer.mu, Peer.nu, Peer.self, Peer.meet, Plates.MM_peer); proved in the collection's Lean development. (a′) is written here.

### 3.9 Slot meshes

For N ∈ ℕˢ put Axis(N) = [N² + 1], Nodes(N) = Axis(N) × Axis(N) × Axis(N) (an internal product) and tick(i) = i/N.

(a) If N > 0 and 0 ≤ x ≤ N, some i ∈ Axis(N) has tick(i) ≤ x ≤ tick(i) + 1/N, and some i ∈ Axis(N) has x ≤ tick(i) ≤ x + 1/N.

(b) shape(a, b, t) is the slot with band (a, b) and thickness t if 0 < a < b ≤ 2a and t > 0, and otherwise the fixed slot with band (1, 2) and thickness 1; it is internal. The *mesh slot* of a node r = (i, j, l) is chair(r) = shape(tick i, tick j, tick l). For every slot, ℓ_s = log s.b − log s.a.

(c) Let G be a scale, 1 ≺_v(G) N, and s a slot with Mod_G(s) (RestrictionSpacesOfStations §1.6) and res μ_s ≠ 0. Then some node r has chair(r) ≤ s and res μ_(chair(r)) = res μ_s.

(d) For station parameters, with the plus-slot condition of RestrictionSpacesOfStationsPartII §5.19(a) read for them, if s is a plus slot and t ≤ s, then t is a plus slot.

Route (T1).
- (a) i = ⌊xN⌋ and i = ⌈xN⌉, both at most N² (Mathlib `Nat.floor_le`, `Nat.lt_floor_add_one`, `Nat.le_ceil`, `Nat.ceil_lt_add_one`, transferred by HyperfiniteLengthCategories §2.5).
- (b) Transfer of a case split; ℓ_s = log(s.b/s.a) (RestrictionSpacesOfStations §1.6).
- (c) Write v = v(G). a, 1/a and t are at most vᶜ and b ≤ 2a, so a, b, t ≤ N, while 1/N < v^(−e) for every standard e. res μ ≠ 0 gives μ ≥ v^(−c′): μ ≤ t is moderate, and a tiny element has residue 0 (HyperfiniteLengthCategoriesPartII §§1.2(d) and 2.6). So ℓ ≥ μ/t, t ≥ μ (ℓ < 1) and b − a ≥ ℓa (Mathlib `Real.log_le_sub_one_of_pos`) are all at least v^(−c″). By (a) take i with a ≤ tick(i) ≤ a + 1/N, j with tick(j) ≤ b ≤ tick(j) + 1/N, and l with tick(l) ≤ t ≤ tick(l) + 1/N. Then tick(j) − tick(i) ≥ b − a − 2/N > 0, tick(l) ≥ t − 1/N > 0 and tick(j) ≤ b ≤ 2a ≤ 2·tick(i), so chair(r) has the parameters (tick i, tick j, tick l) and chair(r) ≤ s. By 3.8(a), log tick(i) ≈_G log a and log tick(j) ≈_G log b (1/a and 1/b being moderate), so ℓ moves by a tiny amount, and μ′ − μ = (tick(l) − t)ℓ′ + t(ℓ′ − ℓ) is tiny (ℓ′ < 1, t moderate): the residues agree (HyperfiniteLengthCategoriesPartII §2.6(b)).
- (d) t.t ≤ s.t ≤ loft, 1/t.a ≤ 1/s.a ≤ bar² and t.b ≤ s.b ≤ slotCap (RestrictionSpacesOfStationsPartII §5.19(a)).

*Needs:* 3.8; RestrictionSpacesOfStations §1.6; RestrictionSpacesOfStationsPartII §§1.1 and 5.19; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 1.2 and HyperfiniteLengthCategoriesPartII 2.6; Mathlib `Nat.floor_le`, `Nat.lt_floor_add_one`, `Nat.le_ceil`, `Nat.ceil_lt_add_one`, `Real.log_le_sub_one_of_pos`.

**Checks.**

- *Rounding, computed.* At N = 10 and x = 0.37: ⌊3.7⌋ = 3 gives tick = 0.3 ≤ 0.37 ≤ 0.4, and ⌈3.7⌉ = 4 gives 0.37 ≤ 0.4 ≤ 0.47. At x = N = 10 both give i = 100 = N², the last point of Axis(10), which is why the axis has N² + 1 points.
- *The lower endpoint rounds up.* For the band (1.05, 2.1) and N = 10, rounding a up gives 1.1 and rounding b down gives 2.1, with 2.1 ≤ 2·1.1; rounding a down to 1.0 would give (1.0, 2.1), which breaks the cap b ≤ 2a, and the shape would fall back to the fixed slot.
- *Inward, not outward.* For the band (1, 1.95), thickness 1 and N = 10, the nodes i = 10, j = 19, l = 10 give the mesh slot with band (1.0, 1.9) and thickness 1.0, which lies below s; an outward rounding, as in the manuscript's enclosing mesh slot (What the manuscripts state, (7)), gives a slot containing s.
- *Residue zero is excluded.* For the band (1, 1 + 1/(2N)) and thickness 1, at most one point of the mesh lies in [a, b], so no mesh slot with the band (tick i, tick j) lies below s; nor does the fixed slot of (b), which shape takes on the other nodes and whose band (1, 2) has length 1, more than 1/(2N) as 1 ≺_v(G) N. Here μ_s ≤ 1/(2N) is tiny and res μ_s = 0, outside (c).

Classification: elementary, stated inline.

Status: T1. Locator: OAI26lib, ER/Dense/Bench.lean (Bench.Axis, Bench.Row, Bench.step, Bench.round, Bench.shape, Bench.chair, Bench.shaped, Bench.log, Bench.inside, Params.Extra.inner) and RankCircuits/Square/Stamp.lean (the Inhabited instance of Stamp, the fixed slot of (b)); proved in the collection's Lean development.

### 3.10 Transport of stability along a mesh

Let z satisfy Pages(z) and PlusPage(z), and let U be full.

(a) Let s be a plus slot, t ≤ s with res μ_t = res μ_s, and t heard. Then resX(s, t) is injective and resX(s, t)(R_(μ_s)) = R_(μ_t).

(b) A slot s is *tuned* if it is heard and, when s is live, br(s, A)(R_(μ_s)) ≤ R_(μ_s) for every CheapB A. If s is a plus slot, 1 ≺_v(G) N, and chair(r) is tuned for every node r ∈ Nodes(N) with chair(r) a plus slot, then s is tuned.

Route (T1).
- (a) t is a plus slot (3.9(d)), and μ_t and μ_s are widths (1.1(a)). PlusPage (3) at the width μ_t with PlusPage (1) for t gives resX(s, t)∘ev(s, μ_t) = id, so resX(s, t) is surjective; dim X(s) = unit·res μ_s = dim X(t) (SectionPage (2)), so it is injective (HyperfiniteLengthCategoriesPartIII §3.13(a)). PlusPage (3) at μ_s with PlusPage (1) for s gives resX(s, t) = ev(t, μ_s), and 1.2(c) for t (μ_s ≤ ports, 1.1(a)) gives resX(s, t)(R_(μ_s)) ≤ R_(μ_t). Both sides have dimension res μ_s·dim U = res μ_t·dim U (RestrictionToSynchronizedIntervalsPartIII §5.18(b)), so they are equal (HyperfiniteLengthCategoriesPartIII §3.9(c)).
- (b) If res μ_s = 0, then dim V(μ_s) = 0 (SectionPage (2)) forces R_(μ_s) = V(μ_s) (HyperfiniteLengthCategoriesPartIII §3.9(c)), and both clauses hold. Otherwise s has Mod_G(s): s.t ≤ loft, 1/s.a ≤ bar² and s.a < s.b ≤ slotCap are moderate at G, as loft and slotCap are values of scales below bigger, bigger < of(bar) because 1 ≺_v(bigger) bar (RestrictionSpacesOfStationsPartII §1.1(a)–(b)), bar² is moderate wherever bar is, and bar is moderate at r < G (RestrictionSpacesOfStations §1.7(c); HyperfiniteLengthCategoriesPartII §1.2(c)–(d)). 3.9(c) gives a node r with t = chair(r) ≤ s and res μ_t = res μ_s; t is a plus slot (3.9(d)), tuned by hypothesis, and (a) applies. Hearing: D(ev(s, ports)(R_ports), R_(μ_s)) = D(ev(t, ports)(R_ports), R_(μ_t)) = 0, by the injectivity of resX(s, t) (HyperfiniteLengthCategoriesPartIII §3.14(b)), (a) and PlusPage (3). Branches: for live s, t is live (RestrictionSpacesOfStationsPartII §1.1(c)) and resX(s, t)∘br(s, A) = br(t, A)∘resX(s, t) (ColdPage (9)); the same transport applies.

*Needs:* 1.1; 1.2; 3.9; RestrictionToSynchronizedIntervalsPartIII §5.18; RestrictionSpacesOfStations §1.7; RestrictionSpacesOfStationsPartII §§1.1, 1.2, 2.7, 3.8, 3.9, 3.16 and 5.19; HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 1.2 and HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartIII 3.9, HyperfiniteLengthCategoriesPartIII 3.13 and HyperfiniteLengthCategoriesPartIII 3.14.

**Checks.**

- *Slots of residue zero are tuned for every cut.* If res μ_s = 0, X(s) has dimension unit·0 = 0, its only subobject is ⊥ = ⊤, and every map into it keeps every subobject; (b) treats these slots without the mesh, and 3.9(c) could not reach them.
- *Equal residues are needed in (a).* If res μ_t < res μ_s and unit > 0, resX(s, t) is still surjective but dim X(t) < dim X(s), so it is not injective, and the leakage that the transport of (b) carries from t back to s could hide in its kernel.
- *Tuned asks the branch clause of live slots only.* A plus slot that is not live is tuned as soon as it is heard, by the definition of tuned alone. The branch clause is confined to live slots because the cold page states its laws of branch actions (ColdPage (3)–(6), (9) and (13)), like all its clauses, for live slots only.

Status: T1. Locator: OAI26lib, ER/Dense/Bench.lean (inner_res, Tuned, tune); proved in the collection's Lean development.

### Examples

The diagonal pins of MM at the identity (3.7); the peers with bands (1, 2) and (1 + ε, 2) (3.8); the mesh slot below the band (1, 1.95) at N = 10 (3.9); slots of residue zero (3.10).

### Dependencies

3.7 needs RestrictionSpacesOfStations §5.19, RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.4, 2.7, 3.8, 3.9, 3.13 and 3.16, RestrictionSpacesOfStationsPartIII §§1.3, 1.4 and 1.5, HyperfiniteLengthCategoriesPartII 1.1 and HyperfiniteLengthCategoriesPartII 2.6 and HyperfiniteLengthCategoriesPartIII 2.5, HyperfiniteLengthCategoriesPartIII 3.9 and HyperfiniteLengthCategoriesPartIII 3.13. 3.8 needs 3.7, RestrictionSpacesOfStations §1.6, RestrictionSpacesOfStationsPartII §§1.1, 1.2, 3.13 and 3.16, HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategoriesPartII 1.1 and HyperfiniteLengthCategoriesPartII 1.2 and Mathlib. 3.9 needs 3.8, RestrictionSpacesOfStations §1.6, RestrictionSpacesOfStationsPartII §§1.1 and 5.19, HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 1.2 and HyperfiniteLengthCategoriesPartII 2.6 and Mathlib. 3.10 needs 1.1, 1.2, 3.9, RestrictionToSynchronizedIntervalsPartIII §5.18, RestrictionSpacesOfStations §1.7, RestrictionSpacesOfStationsPartII §§1.1, 1.2, 2.7, 3.8, 3.9, 3.16 and 5.19, HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 1.2 and HyperfiniteLengthCategoriesPartII 2.6 and HyperfiniteLengthCategoriesPartIII 3.9, HyperfiniteLengthCategoriesPartIII 3.13 and HyperfiniteLengthCategoriesPartIII 3.14.

## Layer 4: An internally finite guard menu forces synchronization; the probe law of a quote

The guard menu is an internally finite family of endomorphisms of V(1) (HyperfiniteLengthCategories §3.6): the rows of the maps that the dial theorem, hearing and branch stability need, at the slots of a mesh. A cut of height zero kept by the whole menu is attuned, and the zone of the spread of an attuned cut is radix-synchronized. The probe of a quote computes the cost of a cart as the height of a preimage of U^Ports.

### 4.11 The guard menu

Let z be plain plates with a marquee m, f a ribbon and k, N ∈ ℕˢ.

(a) The *selectors* are Sel(k, N) = [4] × paddles × [k] × Nodes(N) × Ports, an internal product, with [4] the standard four-element type (HyperfiniteLengthCategories §3.6) and paddles the 8(depth + 1) paddles of RestrictionToSynchronizedIntervalsPartIII §4.15(a); the *guard index* is Guards(k, N) = Sel(k, N) × Ports. Both depend on the station parameters of z only. Ports, paddles and Nodes(N) are nonempty.

(b) A *rig* for (m, f, k, N) consists of: k > 0; the dial holds at k (RestrictionToSynchronizedIntervalsPartIII §5.18(d)); f fits k (2.4); and 1 ≺_v(G) N.

(c) For a slot s, a tag τ ∈ [4] and j ∈ ℕˢ, choice(s, τ, j) : V(ports) → X(s) is br(s, bit_f(j))∘ev(s, ports) if τ = 3 and s is live, and ev(s, ports) otherwise. For a paddle e and i ∈ Ports, pick(τ, e, j, s, i) : V(1) → V(ports) is ad(e) (RestrictionToSynchronizedIntervalsPartIII §5.18(c)) if τ = 0; otherwise voice(s, choice(s, τ, j), i) (1.1(b)) if τ ≠ 1 and s is a plus slot; and otherwise the notch map vx(1, ports, natMat(notch j)) (RestrictionToSynchronizedIntervalsPartIII §5.18(c)). For a selector σ = (τ, e, j, r, i), select(σ) = pick(τ, e, j, chair(r), i) (3.9(b)). For z with Pages(z), the *guard map* of an index (σ, o) ∈ Guards(k, N) is the endomorphism of V(1)

    guard(σ, o) = row(select(σ), o) = eval_o ∘ parcel(ports)⁻¹ ∘ select(σ)

(RestrictionToSynchronizedIntervalsPartIII §5.18(c)). All of these are legal.

(d) U is *attuned* (for m) if U is full, height(zone of U) = 0, and every plus slot is tuned (3.10(b)).

Route (T1, for (a)). ports = ⌈loft²⌉ + 2 ≥ 2 (RestrictionToSynchronizedIntervalsPartIII §5.18(c)); there are 8(depth + 1) ≥ 8 paddles (RestrictionToSynchronizedIntervalsPartIII §4.15(a)); N² + 1 ≥ 1. Legality by composition (HyperfiniteLengthCategories §§4.9 and 4.11).

*Needs:* 1.1; 2.4; 3.9; 3.10; RestrictionToSynchronizedIntervalsPartIII §§4.15, 5.16 and 5.18; RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.4, 2.7, 3.16 and 5.19; ExtractionOfGaussianFlags §1.1; HyperfiniteLengthCategoriesPartII 1.1 and HyperfiniteLengthCategoriesPartII 1.2; HyperfiniteLengthCategories 3.6, HyperfiniteLengthCategories 4.9 and HyperfiniteLengthCategories 4.11.

**Checks.**

- *Counting the menu.* For depth = 2, k = 3, N = 1 and ports = 11, |Guards(k, N)|ₕ = 4·24·3·(1² + 1)³·11² = 4·24·3·8·121 = 278 784: four tags, 24 paddles, three bits, eight nodes, and the port index counted twice, once in the selector and once in the row. These are standard values, a check of the arithmetic of the count: no station parameters have ports = 11, as loft is infinite (RestrictionSpacesOfStationsPartII §1.1(b)), and a rig has N infinite (1 ≺_v(G) N) and k infinite (the dial asks 2^k ≥ logUnit(n)·W ≥ n, and n is infinite). So the menu of a rig is internally finite (HyperfiniteLengthCategories §3.6) with an infinite internal cardinality, and has infinitely many indices.
- *Which map a selector picks.* Tag 0 gives ad(e) whatever the slot. Tag 1 always gives the notch map. Tag 2 gives the voice of ev(s, ports) at a plus slot s and the notch map otherwise. Tag 3 gives the voice of br(s, bit_f(j))∘ev(s, ports) at a live s, the voice of ev(s, ports) at a plus slot that is not live, and the notch map otherwise. Every selector picks a map V(1) → V(ports).
- *Where the pages enter.* select(σ) is defined for all plain plates with a marquee: ports is a width without any page (route of 1.1(a)), and the definitions of ad(e) and of the notch maps in RestrictionToSynchronizedIntervalsPartIII §5.18(c), a section that stands under the section page, use none (the collection's Lean development states ports_width, ad and notch_pass without it, ER/Dense/Dial.lean); the guard map needs parcel(ports)⁻¹, and parcel(ports) is bijective under the section page (RestrictionToSynchronizedIntervalsPartIII §5.18(a)).

Status: definitions; (a) T1. Locator: OAI26lib, ER/Dense/Rig.lean (Selector, Guards, the three Nonempty instances, Rig, branchChoice, legal_branchChoice, pick, select, legal_pick, legal_select, alarm, legal_alarm, Attuned); proved in the collection's Lean development.

### 4.12 The guard theorem

Let z satisfy Pages(z) and PlusPage(z), let (m, f, k, N) be a rig, let height(zone of U) = 0, and suppose guard(a)(U) ≤ U for every a ∈ Guards(k, N). Then U is attuned.

Route (T1).
- By the definition of rows (RestrictionToSynchronizedIntervalsPartIII §5.18(c)), the hypothesis says that pick(τ, e, j, chair(r), i) passes the cue at U for every tag τ, paddle e, j < k, node r and i ∈ Ports. As k > 0, [k] has an element j₀; fix e₀, r₀ and i₀ (4.11(a)).
- *Full.* The dial theorem (RestrictionToSynchronizedIntervalsPartIII §5.18(d)) with the notch maps vx(1, ports, natMat(notch j)) for j < k (tag 1) and the maps ad(e) of the paddles (tag 0).
- *Tuned plus slots.* 3.10(b) with the rig's N. For a node r with chair(r) a plus slot, chair(r) is heard by 1.1(c), as the voices of ev(chair(r), ports) pass the cue (tag 2). For live chair(r), 2.6(b) applies, with fork-readiness from the dial and the fit from the rig; its hypothesis on the bit matrices is 1.2(a) applied to the cues of tag 3, whose maps are the voices of br(chair(r), bit_f(j))∘ev(chair(r), ports).

*Needs:* 1.1; 1.2; 2.6; 3.10; 4.11; RestrictionToSynchronizedIntervalsPartIII §5.18; RestrictionSpacesOfStationsPartII §§1.4, 3.8, 3.16 and 5.19.

**Checks.**

- *The two extreme cuts are attuned.* ⊥ and V(1) are kept by every endomorphism of V(1), their zones den and v(1) have height 0 (SectionPage (4)–(5)), both are full (spread ⊥ = ⊥, and spread V(1) is the whole hub under the section page), and their reaches are ⊥, respectively the whole sections, so every slot is tuned. The theorem agrees with both.
- *k > 0 follows from the dial.* The dial asks logUnit(n)·W ≤ 2^k with W > 0 and logUnit(n) = ⌊n/log 2⌋ ≥ n ≥ 2, so 2^k ≥ 2 and k ≥ 1; the rig states k > 0 because the route uses an index j₀ < k.
- *Each tag feeds one step.* Tags 0 and 1 give fullness, tag 2 hearing at the plus mesh slots, tag 3 the stability of the bit matrices at the live mesh slots. Without tag 3 the menu would give no bit matrix, and 2.6 would have no hypothesis to start from; the Check of 2.6 shows that the bit matrices carry the information of the branches.

Status: T1. Locator: OAI26lib, ER/Dense/Rig.lean (play); proved in the collection's Lean development.

### 4.13 Radix synchronization

(a) If z satisfies Pages(z), then mass(zone of spread U) = dim U (RestrictionSpacesOfStationsPartIII §2.10).

(b) If U is full, then strut(M)(zone of spread U) ≤ zone of spread U for every integer grid matrix M (RestrictionSpacesOfStationsPartIII §2.7(a)–(b)); no page is asked.

(c) If z satisfies Pages(z) and PlusPage(z) and U is attuned, then the zone of spread U is radix-synchronized for the marquee's grid action g (RestrictionSpacesOfStationsPartIII §2.7(c)) and W: RadixSync(g, W, zone of spread U) (RestrictionSpacesOfStationsPartIII §2.10).

Route (T1). Write Z for the zone of spread U.
- (a) restrict(Z, 1) = R_1 = U (RestrictionToSynchronizedIntervalsPartIII §5.18(a)), and mass(Z) = dim restrict(Z, 1).
- (b) act(M) = byMap(strut M) on the whole hub stores spread U, U being full (RestrictionToSynchronizedIntervalsPartIII §§5.16 and 5.18(b)), and byMap carries a subobject to the subobject of the image zone (RestrictionSpacesOfStations §3.13(b)).
- (c) The clauses of Sync(z, Z) (RestrictionSpacesOfStationsPartIII §2.10): (1) height(Z) = 0 (RestrictionToSynchronizedIntervalsPartIII §5.16(c)); (2) track(A) = strut(table A), the marquee's table clause (RestrictionToSynchronizedIntervalsPartIII §5.16; InterpolationAtRetainedPlacesPartIII §1.1), with (b); (3) dim restrict(Z, x) = dim R_x = res(x)·dim U (RestrictionToSynchronizedIntervalsPartIII §5.18(b)) = mass(Z)·res x by (a); (4) live slots are plus slots (1.1(a)), hence tuned, and 1.3(a) applies; (5) for a plus slot s and 0 ≤ x ≤ loft², x is a width with x ≤ ports, since loft is moderate at d = bigger, z being roomy (RestrictionSpacesOfStationsPartII §1.1; RestrictionToSynchronizedIntervalsPartIII §5.18(c)), and 1.2(c) applies; (6) the second clause of tuned. Then dim Z = dim spread U = res W·dim U (RestrictionToSynchronizedIntervalsPartIII §5.16(c); RestrictionSpacesOfStations §3.13(b)) = res W·mass(Z), and strut(M)(Z) ≤ Z by (b).

*Needs:* 1.1; 1.2; 1.3; 3.10; 4.11; RestrictionToSynchronizedIntervalsPartIII §§5.16 and 5.18; RestrictionSpacesOfStations §3.13; RestrictionSpacesOfStationsPartII §§1.1, 3.16 and 5.19; RestrictionSpacesOfStationsPartIII §§2.7 and 2.10; InterpolationAtRetainedPlacesPartIII §1.1.

**Checks.**

- *The zero cut.* For U = ⊥, Z = den = ⊥, mass(Z) = 0 = dim ⊥, and RadixSync holds with dim Z = 0 = res W·0.
- *The radix factor.* For U = V(1) under the section page, spread U is the whole hub, dim Z = W·dim V(1) = res W·unit and mass(Z) = dim V(1) = unit: the dimension clause of RadixSync counts W digits of the unit section.
- *Clause (5) needs the flag roomy.* loft is moderate at bigger and not at basic (RestrictionSpacesOfStationsPartII §1.1, Checks); without roomy, d = basic and the x ≤ loft² of clause (5) need not be widths. A marquee sets roomy (RestrictionToSynchronizedIntervalsPartIII §5.16).

Status: T1. Locator: OAI26lib, ER/Dense/Rig.lean (spread_mass, Full.strut, Attuned.radix); proved in the collection's Lean development.

### 4.14 The probe of a quote

Let z be plain plates with a marquee m and Pages(z), and let Quota be G-small (RestrictionSpacesOfStationsPartIII §2.9(a)). For a quote c with slot s = c.s: the *padding width* is cuff(c) = ports − μ_s; the *source* is Src(c) = (V(c.x)^Quota × V(c.y)) × V(cuff c); and for a cart f the *tube* is

    tube(c, f) = parcel(ports)⁻¹ ∘ link(μ_s, cuff c, ports) ∘ (emitCols(s, c.x, c.y, f) × id) : Src(c) → V(1)^Ports,

legal in (c, f) (RestrictionSpacesOfStationsPartIII §2.8; RestrictionToSynchronizedIntervalsPartIII §5.17(b)). Let c be a client (RestrictionSpacesOfStationsPartIII §2.9(b)).

(a) cuff(c) is a width, link(μ_s, cuff c, ports) is bijective, and tube(c, f) is surjective for every cart f.

(b) parcel(ports)⁻¹ pulls U^Ports back to R_ports. If height(zone of U) = 0, then height(zone of R_x) = 0 for every x ∈ ℝˢ.

(c) If U is full, then tube(c, f)⁻¹(U^Ports) = maskCols(s, c.x, c.y, f, R_(μ_s)) × R_(cuff c) for every cart f.

(d) *The probe law.* If moreover height(zone of U) = 0, then height(zone of tube(c, f)⁻¹(U^Ports)) = costCart(c, f, zone of spread U). *The probe at zero:* height(zone of ker tube(c, f)) = costCart(c, f, ⊥) for every cart f.

Route (T1).
- (a) s is live (RestrictionSpacesOfStationsPartIII §2.9(e)), so a plus slot with μ_s + 1 ≤ ports (1.1(a)); hence 1 ≤ cuff(c) ≤ ports and cuff(c) is a width. link is bijective as μ_s + cuff(c) = ports (RestrictionToSynchronizedIntervalsPartIII §5.17(b)). Surjectivity: given v, write parcel(ports)(v) = link(a₁, a₂) with a₁ ∈ X(s) = V(μ_s). c.y is wide, z being roomy (RestrictionSpacesOfStationsPartIII §2.9(e)), and μ_s < floorWide ≤ c.y (RestrictionSpacesOfStationsPartII §1.1(c)), so Pass(μ_s, c.y, 1); emitCols(0, vx(μ_s, c.y, 1)a₁) = ev(s, c.y)(vx(μ_s, c.y, 1)a₁) = a₁ (RestrictionSpacesOfStationsPartIII §2.8; ColdPage (7) and (1) with ver(s, 1) = id, RestrictionSpacesOfStationsPartIII §1.4(a)); so ((0, vx(μ_s, c.y, 1)a₁), a₂) maps to v.
- (b) parcel(ports)(U^Ports) = R_ports with parcel(ports) bijective (RestrictionToSynchronizedIntervalsPartIII §5.18(a)). R_x is the hull (Z ⊓ v(x)) ⊔ den of the zone Z of spread U (RestrictionSpacesOfStationsPartIII §2.10), height(Z) = 0 (RestrictionToSynchronizedIntervalsPartIII §5.16(c)), height(v(x)) = height(den) = 0 (SectionPage (4) and (5)), and meets and joins of zones of height 0 have height 0 (RestrictionSpacesOfStations §5.19(c)).
- (c) The preimage of a composite is the composite of the preimages (HyperfiniteLengthCategoriesPartIII §3.12). By (b) and the splice (RestrictionToSynchronizedIntervalsPartIII §5.18(b)) at μ_s, cuff(c) and ports, R_ports = link(R_(μ_s) × R_(cuff c)), and link is injective (HyperfiniteLengthCategoriesPartIII §3.13(a)); the preimage of P × Q under emitCols × id is emitCols⁻¹(P) × Q = maskCols(s, c.x, c.y, f, P) × Q (RestrictionSpacesOfStationsPartIII §2.8).
- (d) Heights of products add (RestrictionSpacesOfStations §5.19(a)); height(zone of R_(cuff c)) = 0 by (b); the height of the zone of maskCols(s, c.x, c.y, f, R_(μ_s)) is bill(s, c.x, c.y, f, R_(μ_s)) (RestrictionSpacesOfStationsPartIII §2.8), and R_(μ_s) is the hull of Z in X(s), so this is costCart(c, f, Z) (RestrictionSpacesOfStationsPartIII §2.9(c)). At zero: spread ⊥ = ⊥ (RestrictionToSynchronizedIntervalsPartIII §5.16(c)), so ⊥ is full; its zone is den = ⊥, of height 0, z being plain; ⊥^Ports = ⊥, and the preimage of ⊥ is the kernel.

*Needs:* 1.1; RestrictionToSynchronizedIntervalsPartIII §§5.16, 5.17 and 5.18; RestrictionSpacesOfStations §5.19; RestrictionSpacesOfStationsPartII §§1.1, 1.4, 2.7, 3.8, 3.9 and 3.16; RestrictionSpacesOfStationsPartIII §§1.4, 2.8, 2.9 and 2.10; ExtractionOfGaussianFlags §1.1; HyperfiniteLengthCategoriesPartIII 3.12 and HyperfiniteLengthCategoriesPartIII 3.13.

**Checks.**

- *The padding, computed.* At the standard value loft = 3, a check of the arithmetic (loft is infinite for station parameters, RestrictionSpacesOfStationsPartII §1.1(b)), ports = 11; a client slot with μ_s = log 2 ≈ 0.693 has cuff ≈ 10.307 ≥ 1. μ_s + cuff = 11 holds exactly by the definition cuff(c) = ports − μ_s, while the section page asks only μ_s + cuff ≈ ports for link(μ_s, cuff, ports) to be bijective (RestrictionToSynchronizedIntervalsPartIII §5.17(b)).
- *The probe at the zero cart agrees with the masks.* For the cart f = 0, emitCols(s, c.x, c.y, 0)(u, v) = ev(s, c.y)v, so the kernel of the tube is (V(c.x)^Quota × ker ev(s, c.y)) × ⊥, and costCart(c, 0, ⊥) is the height of the zone of ker ev(s, c.y), because v(c.x) and den have height 0. This is the value of height(MM(s, x, c.y, 0)) in 3.7(b), cited for the comparison only: neither the statement nor the route of 4.14 uses 3.7.
- *The cut enters only through R_(μ_s).* For the full cut U = V(1) under the section page, R_(μ_s) = X(s), maskCols(s, c.x, c.y, f, X(s)) is the whole first factor, and the probe law gives the height of the zone of Src(c), which is 0, while costCart(c, f, zone of the hub) is the height of the zone of the whole first factor, also 0.

Status: T1. Locator: OAI26lib, ER/Dense/Sleeve.lean (cuff, Load, closeUp, issueCols, legal_load, tube, legal_tube, cuff_width, close_bij, tube_surj, packed, reach_ht, pocket, probe_eq, spread_bot, probe_zero); proved in the collection's Lean development.

### Examples

The count 278 784 of the guard menu at the standard values depth 2, three bits, one mesh step and eleven ports, a check of the arithmetic (4.11); the cuts ⊥ and V(1), both attuned, with radix-synchronized zones of their spreads (4.12, 4.13); the padding of a client slot with μ_s = log 2 at loft = 3 (4.14).

### Dependencies

4.11 needs 1.1, 2.4, 3.9, 3.10, RestrictionToSynchronizedIntervalsPartIII §§4.15, 5.16 and 5.18, RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.4, 2.7, 3.16 and 5.19, ExtractionOfGaussianFlags §1.1, HyperfiniteLengthCategoriesPartII 1.1 and HyperfiniteLengthCategoriesPartII 1.2 and HyperfiniteLengthCategories 3.6, HyperfiniteLengthCategories 4.9 and HyperfiniteLengthCategories 4.11. 4.12 needs 1.1, 1.2, 2.6, 3.10, 4.11, RestrictionToSynchronizedIntervalsPartIII §5.18 and RestrictionSpacesOfStationsPartII §§1.4, 3.8, 3.16 and 5.19. 4.13 needs 1.1, 1.2, 1.3, 3.10, 4.11, RestrictionToSynchronizedIntervalsPartIII §§5.16 and 5.18, RestrictionSpacesOfStations §3.13, RestrictionSpacesOfStationsPartII §§1.1, 3.16 and 5.19, RestrictionSpacesOfStationsPartIII §§2.7 and 2.10 and InterpolationAtRetainedPlacesPartIII §1.1. 4.14 needs 1.1, RestrictionToSynchronizedIntervalsPartIII §§5.16, 5.17 and 5.18, RestrictionSpacesOfStations §5.19, RestrictionSpacesOfStationsPartII §§1.1, 1.4, 2.7, 3.8, 3.9 and 3.16, RestrictionSpacesOfStationsPartIII §§1.4, 2.8, 2.9 and 2.10, ExtractionOfGaussianFlags §1.1 and HyperfiniteLengthCategoriesPartIII 3.12 and HyperfiniteLengthCategoriesPartIII 3.13.

## Layer 5: Size budgets for the guard theorem; named scales against the horizon

The guard theorem asks that k be fork-ready and that the dial hold at k, that a ribbon fit k, and that the menu be small at the scale where it is used. This layer gives these budgets from a pocket scale and from the sizes of the station, and compares the scales that the family's last part uses with the horizon.

### 5.15 Budgets

Let g and G be scales and k ∈ ℕˢ.

(a) If k is moderate at g, so is log k. If g is a pocket scale (RestrictionToSynchronizedIntervals §4.12(a)), g ≤ G and k is moderate at g, then k is fork-ready at G (RestrictionToSynchronizedIntervalsPartIII §3.12(b)) and ready at G (RestrictionToSynchronizedIntervalsPartIII §2.11).

(b) For station parameters:
- *the depth bound:* depth·log 2 ≤ log|L|ₕ + log dg, for the depth of RestrictionToSynchronizedIntervalsPartIII §4.15(a);
- *the winding lemma:* if log dg ≤ k·log 2, some ribbon fits k (2.4);
- *the notch span:* for E ∈ ℕˢ with E > 0 and log n + log 2 + log E ≤ k·log 2, logUnit(n)·E ≤ 2^k (InterpolationAtRetainedPlacesPartII §1.9).

(c) *The guard trim.* For station parameters and N ∈ ℕˢ, if k, N, depth and ports are moderate at g, then Guards(k, N) (4.11(a)) is small at g (HyperfiniteLengthCategoriesPartII §2.7(d)).

Route (T1).
- (a) 0 ≤ log k ≤ k (log 0 = 0; Mathlib `Real.log_nonneg`, `Real.log_le_self`, transferred by HyperfiniteLengthCategories §2.5). Fork-ready: k is G-moderate, as g ≤ G (HyperfiniteLengthCategoriesPartII §1.2(d)); [k] is small at g, and log|[samples(k)]|ₕ = log(4k + 4) is moderate at g, so the internal maps [k] → [samples(k)] form a testable type (RestrictionToSynchronizedIntervalsPartIII §1.7(d), at the pocket scale g). Ready: b_k = 100(k + 1), w_k = 2b_k, shots(k) = w_k² and steps(k) = k·w_k + b_k are moderate at g (RestrictionToSynchronizedIntervalsPartIII §2.11); [steps(k)] is small at g, and log|coins(k)|ₕ = w_k·log(shots(k)·w_k) is moderate at g (RestrictionToSynchronizedIntervalsPartIII §1.7(d), first clause, for the maps [w_k] → [shots(k)] × [w_k]); then RestrictionToSynchronizedIntervalsPartIII §1.7(d) again.
- (b) depth = ⌊log₂|coords|⌋ (RestrictionToSynchronizedIntervalsPartIII §4.15(a)) with coords = L × arch(K) (RestrictionSpacesOfStationsPartII §1.3(a)); |arch(K)| = dg, by the transfer of Mathlib `NumberField.Embeddings.card` (a number field has as many embeddings into ℂ as its degree); and 2^depth ≤ |coords| (Mathlib `Nat.pow_log_le_self`). The winding lemma: |Gal| = dg by the transfer of Mathlib `IsGalois.card_aut_eq_finrank` (K is Galois, RestrictionSpacesOfStations §1.5), and dg ≤ 2^k; number Gal by [dg] (Mathlib `Fintype.equivFin`, transferred). The notch span: logUnit(n) = ⌊n/log 2⌋ ≤ n/log 2 ≤ 2n, as log 2 ≥ 1/2 (HyperfiniteLengthCategoriesPartII §5.14(a)), so logUnit(n)·E ≤ 2nE = exp(log n + log 2 + log E) ≤ 2^k.
- (c) |Guards(k, N)|ₕ = 4·8(depth + 1)·k·(N² + 1)³·ports² (RestrictionToSynchronizedIntervalsPartIII §4.15(a) for the paddles), a product of elements moderate at g, hence moderate at g (HyperfiniteLengthCategoriesPartII §1.2(d)); Guards(k, N) is internally finite, so it is small at g.

*Needs:* 2.4; 4.11; RestrictionToSynchronizedIntervals §4.12; RestrictionToSynchronizedIntervalsPartIII §§1.7, 2.11, 3.12, 4.15 and 5.18; RestrictionSpacesOfStations §§1.5 and 1.7; RestrictionSpacesOfStationsPartII §1.3; InterpolationAtRetainedPlacesPartII §1.9; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategoriesPartII 1.2, HyperfiniteLengthCategoriesPartII 2.7 and HyperfiniteLengthCategoriesPartII 5.14; Mathlib `Real.log_nonneg`, `Real.log_le_self`, `NumberField.Embeddings.card`, `Nat.pow_log_le_self`, `IsGalois.card_aut_eq_finrank`, `Fintype.equivFin`.

**Checks.**

- *The depth bound, computed.* For |L| = 3 and dg = 2, |coords| = 6, depth = ⌊log₂ 6⌋ = 2, and 2·log 2 ≈ 1.386 ≤ log 3 + log 2 = log 6 ≈ 1.792.
- *The winding lemma, computed.* For dg = 4, k = 2 satisfies log 4 ≤ 2·log 2 with equality, and numbering Gal by 0, 1, 2, 3 gives a ribbon fitting 2; at k = 1 the hypothesis log 4 ≤ log 2 fails, and indeed four distinct labels below 2 do not exist.
- *The notch span, computed.* At n = 10 and E = 3, logUnit(10) = ⌊10/0.6931⌋ = 14 and 14·3 = 42; the hypothesis log 10 + log 2 + log 3 = log 60 ≈ 4.094 ≤ k·log 2 asks k ≥ 5.91, so k = 6, and 42 ≤ 64 = 2⁶. This is the bound logUnit(n)·W ≤ 2^k of the dial (RestrictionToSynchronizedIntervalsPartIII §5.18(d)) at the same values. These are standard values, a check of the arithmetic: the station parameter n is infinite.
- *The value at zero.* For k = 0, log k = log 0 = 0 is moderate at every scale; with log 0 taken as −∞ the first clause of (a) would fail at k = 0.

Status: T1. Locator: OAI26lib, ER/Dense/Trim.lean (Rigging.log_nmod, Rigging.polar, Rigging.runner, Params.depth_bound, Params.windup, Params.notch_span, Params.guardTrim); proved in the collection's Lean development.

### 5.16 Named scales against the horizon

Let Λ be the exponent of the horizon and Qbits, Slack_j, SlackS_j and Cloud_j the sequences of HyperfiniteLengthCategoriesPartII §5.14, at its index 510000000, and put l = log log H.

(a) log H and Λ are equivalent (log H ≼ Λ and Λ ≼ log H), and log H > 0; l and Qbits_(510000000) are equivalent, and l > 0; idx ≼ log l, log l ≼_idx 1 and log l > 0.

(b) 1 ≺_(Slack_1) precision; for every standard j > 0 the scale SlackS_j is low; and Cloud_1 is thin. Precision, low scales and thin elements are those of HyperfiniteLengthCategoriesPartV §1.1(c), at the collection's triple.

Route (T1). Two steps.
- (i) If x ≼ exp y ≼ x with x, y > 0 and y infinite, then log x ≼ y ≼ log x and log x > 0: from exp y ≤ Cx and x ≤ C·exp y for a standard C, x and exp y are infinite, so exp y ≤ x² and x ≤ (exp y)², whence y/2 ≤ log x ≤ 2y.
- (ii) If 1 < x ≼_idx 1, then log x > 0 and log x ≺ idx: otherwise idx ≤ C·log x for a standard C, and x ≥ exp(idx/C), which exceeds every standard power of idx (HyperfiniteLengthCategoriesPartII §5.14(a)).
- (a) exp Λ ≤ H ≤ exp Λ + 1 with Λ infinite (HyperfiniteLengthCategoriesPartII §5.14(c)): (i) at x = H and y = Λ. Λ = exp(c·log 2·Qbits_(510000000)) with c = 57/100000: (i) at x = log H gives l equivalent to Qbits_(510000000) = 2^(idx^510000001), and (i) at x = l and y = idx^510000001·log 2 gives log l equivalent to idx^510000001, so idx ≼ log l ≤ idx^510000002.
- (b) By (ii) at x = log l, log log l ≺ idx. log Slack_1 ≤ log Q_(510000000)/idx = Qbits_(510000000)·log 2/idx (HyperfiniteLengthCategoriesPartII §5.14(d)), while l/log log l ≥ Qbits_(510000000)/(C·log log l); the ratio exceeds idx/(C·log 2·log log l), which is infinite, so log Slack_1 ≺ l/log log l, and the exponential gap (HyperfiniteLengthCategoriesPartII §5.14(a), with exp(log Slack_1) = Slack_1 ≥ 2) gives 1 ≺_(Slack_1) exp(l/log log l) ≤ precision. Low: v(SlackS_j) is equivalent to Slack_j (HyperfiniteLengthCategoriesPartII §1.2(b)) and Slack_j ≤ Slack_1 for j ≥ 1, so precision exceeds every standard power of v(SlackS_j) (HyperfiniteLengthCategoriesPartII §1.1(b)). Thin: Slack_1 ≺ precision, and the exponential gap at x = Slack_1 and y = precision gives 1 ≺_(Cloud_1) exp(precision) = ceiling, as Cloud_1 = exp(Slack_1).

*Needs:* HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 1.2 and HyperfiniteLengthCategoriesPartII 5.14; HyperfiniteLengthCategoriesPartV 1.1.

**Checks.**

- *Step (i) at standard size.* For y = 10 and x = 5·e^10, x ≼ e^y ≼ x with C = 5, and log x = 10 + log 5 ≈ 11.61 lies in [y/2, 2y] = [5, 20]; the factor 2 absorbs log C, which is negligible against an infinite y.
- *j > 0 is needed for lowness.* Slack_0 = Q_(510000000) has log Slack_0 = Qbits_(510000000)·log 2, equivalent to l, which exceeds log precision = l/log log l by the infinite factor log log l up to a standard constant; so precision < Slack_0, and SlackS_0 is not low.
- *Thin is measured against the ceiling, not the precision.* precision < Cloud_1: log precision = l/log log l is at most a standard multiple of Qbits_(510000000), while log Cloud_1 = Slack_1 = 2^(Slackbits_1) with Slackbits_1 = ⌊Qbits_(510000000)/idx⌋ infinite (HyperfiniteLengthCategoriesPartII §5.14(d)). So 1 ≺_(Cloud_1) precision fails, and Cloud_1 is thin only because ceiling = exp(precision) lies one exponential higher.

Status: T1. Locator: OAI26lib, ER/ScaleOracle.lean (the private lemmas step and slow, log_horizon, log2_horizon, log3_horizon, slack_precision, low_slack, cloud_thin); proved in the collection's Lean development.

### Examples

The depth 2 of six coordinates, the winding of four branches into two bits, and the notch span at n = 10 and E = 3 (5.15); the index 0 excluded from lowness (5.16).

### Dependencies

5.15 needs 2.4, 4.11, RestrictionToSynchronizedIntervals §4.12, RestrictionToSynchronizedIntervalsPartIII §§1.7, 2.11, 3.12, 4.15 and 5.18, RestrictionSpacesOfStations §§1.5 and 1.7, RestrictionSpacesOfStationsPartII §1.3, InterpolationAtRetainedPlacesPartII §1.9, HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategoriesPartII 1.2, HyperfiniteLengthCategoriesPartII 2.7 and HyperfiniteLengthCategoriesPartII 5.14 and Mathlib. 5.16 needs HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 1.2 and HyperfiniteLengthCategoriesPartII 5.14 and HyperfiniteLengthCategoriesPartV 1.1.

## What the manuscripts state

The manuscripts' counterparts of this part are in Sections 17 and 18 of OAI26TSF and Section 3 of OAI26BSD. The differences, one per item, in the family's numbering (1)–(7):

1. OAI26TSF Definition 17.16 (Passing the tests on the tape; p. 472) calls a cut passing when, at G, its height is negligible and so is its leakage under each internal generator index. The guard theorem (4.12) asks height exactly 0 and exact invariance under the guard menu, D(guard(a)(U), U) = 0, at the scale of the plates; RestrictionToSynchronizedIntervalsPartVIII makes the passage from negligible to exact, in clause (b) of its twelfth section.
2. The tests of OAI26TSF Theorem 17.15 (Matrix invariance, Dense; p. 467) are, for every bit of the address, the projector to the coordinates where that bit is set and the partial flip toggling it, and multiplication by a power of two on a single lane, taken from width one into width two. The guard menu (4.11) has four kinds of maps instead: the maps of the paddles, the notch maps, the voices of slot evaluations, and the voices of slot evaluations followed by a bit matrix of a ribbon; slots and branch actions enter through the menu, not through separate tests.
3. OAI26TSF Theorem 17.17(i) (Synchronization; p. 472) carries a passing cut over to V(x) for each moderate width x, where the new cut has height zero (here the reaches R_x, of height zero by 4.14(b) and of dimension res(x)·dim U by RestrictionToSynchronizedIntervalsPartIII §5.18(b)), and to each slot s with s.b, 1/s.a and s.t moderate and ℓ_s ≤ .58. This roadmap has plus slots (s.t ≤ loft, 1/s.a ≤ bar², s.b ≤ slotCap), with b ≤ 2a and so ℓ ≤ log 2, and live slots for branch actions.
4. Of the preservation rules of Theorem 17.17(i), restriction and evaluation (1.3, 3.10), vertical integral matrices under the width rule (1.3(b), the target width enlarged by ht A), branch actions of moderate cost (2.6) and the radix repetition of the tape cut (4.13) are proved here. The action of arbitrary basis matrices on literally identical slots, critical evaluation on moderate lists of disjoint stations with branch projections, the branch rank formula and the descent to intervals between passing cuts have no declaration in the files the Locators name; the manuscript states them, and this roadmap does not.
5. Theorem 17.17(ii)–(iii) (repetition and change of lane index; actions with a spectator index): the manuscript states them; they have no declaration in the files the Locators name, and this roadmap does not state them.
6. OAI26BSD Definition 3.62 (Leakage under a matrix; p. 85) is |AU| − |U ∩ AU| for one cut U and an endomorphism A. The evaluation leakage spill(s, x) of 1.2 is the same quantity, D(ev(s, x)(R_x), R_(μ_s)), for a map between two different cuts.
7. OAI26TSF Definition 18.1 (Mesh slots and their probability menu; p. 476) puts the logarithms of the endpoints and the thickness on a grid of spacing 1/B0 with B0 an infinite power of two (infinite as the proof of Theorem 18.10, Passage to real parameters, p. 490, uses); the mesh of 3.9 is linear in a, b and t, with spacing 1/N and 1 ≺_v(G) N. OAI26TSF Definition 18.9 (Enclosing mesh slot; p. 489) rounds a band outwards to the mesh; 3.9(c) rounds inwards (chair(r) ≤ s) with the same residue of μ, and 3.10(a) makes restriction from s to the mesh slot injective on the cut.

## Downstream consumers

- **RestrictionToSynchronizedIntervalsPartVI** (slot bindings, vertical and local actions, suffix saturation, spreads, joints and lens bindings) uses membership in the masks (3.7, 3.7(a)) in the routes of its toll and shadow sections.
- **RestrictionToSynchronizedIntervalsPartVII** (the rebased trial, good cuts, the gain law, mesh sales, nets and the upgrade) uses peers and the masks under peers (3.8(b)–(c)), under moves of widths (3.7(d)) and at the zero family (3.7(b)), in its route of the mesh sale.
- **RestrictionToSynchronizedIntervalsPartVIII** (transfer along a chute, the request to the flux theorem, the station built from an answer, the proofs of the headlines) uses the guard menu, rigs, the guard maps and attuned cuts (4.11(a)–(d)), the guard theorem (4.12), radix synchronization and the spread mass (4.13), surjective tubes, the probe law and the probe at zero (4.14(a), (d)), the budgets (5.15(a)–(c)), and that SlackS_j is low and Cloud_1 thin (5.16(b)), at the cuts of its stations.
- Through RestrictionToSynchronizedIntervalsPartVIII, the end goals named in the Summary: ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness.

## Scope and ownership

This roadmap owns the sections 1.1–5.16 above: plus slots of a marquee at the port width, jingles, voices, heard slots, the evaluation leakage and hearing at every width (Layer 1); ribbons, reels, bit matrices, binary labels over every ring, allowances, forks from bit matrices and branch stability (Layer 2); graph masks under changes of width and slot, closeness of logarithms, peers, slot meshes and transport of stability (Layer 3); the guard menu, rigs, attuned cuts, the guard theorem, radix synchronization and the probe of a quote (Layer 4); and the budgets of the guard theorem and the comparison of named scales with the horizon (Layer 5). 1.1(a) and 3.9(d) are facts about the plus slots of RestrictionSpacesOfStationsPartII §5.19(a); this roadmap states them where the family's text places them, beside their first uses.

It leaves to other roadmaps, by section:
- internal types, transfer, the internally finite types [n], and legality: HyperfiniteLengthCategories §§2.5, 3.6, 4.9 and 4.11;
- the comparison relations, scales, the horizon, moderate and tiny elements, the residue field and res, small types, and the collection's sequences of scales with the exponential gap: HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 2.7 and 5.14;
- pins, objects, subobjects, views, hulls, leakage and its laws, maps, images, preimages, injective and bijective maps, and copairings with joins: HyperfiniteLengthCategoriesPartIII §§2.5, 2.8, 3.9, 3.12–3.14 and 4.16;
- precision, ceiling, low scales and thin elements: HyperfiniteLengthCategoriesPartV §1.1;
- station fields and their Galois groups, slots, station parameters, whole objects with byMap, and heights: RestrictionSpacesOfStations §§1.5–1.7, 3.13 and 5.19;
- widths, live slots, the matrices at a station with their sizes, coordinates, sections and cold slots, plates with vx, ev, br, resX and ver, the nine pages, the masks MM, plus slots and the plus page: RestrictionSpacesOfStationsPartII §§1.1–1.4, 2.7, 3.8, 3.9, 3.13, 3.16 and 5.19;
- clearing denominators, section maps, branch actions, evaluation and restriction, the integer grid with its grid actions, column masks and bills, quotes, clients, carts and costCart, and synchronized and radix-synchronized cuts: RestrictionSpacesOfStationsPartIII §§1.1, 1.3–1.5 and 2.7–2.10;
- pocket scales: RestrictionToSynchronizedIntervals §4.12;
- the action of Z_G, torsion-free objects, discrete mean values and the size of function types, readiness, forks and their descent, legal ℤˢ-module structures, paddles and paddle actions, marquees, spreads, cursors, links, reaches, full cuts, cues, notches and the dial theorem: RestrictionToSynchronizedIntervalsPartIII §§1.3, 1.7, 2.11, 3.12, 3.13, 4.15 and 5.16–5.18;
- the ring Z_G and scalar(X, a): VerticalFluxReduction §1.1;
- logUnit(n) and base(n): InterpolationAtRetainedPlacesPartII §1.9;
- integer tables of a kit: InterpolationAtRetainedPlacesPartIII §1.1;
- powers of objects, subobjects and maps: ExtractionOfGaussianFlags §1.1.

It does not treat the pages, the plus page or the smallness of Quota for any particular plates, which are hypotheses wherever they occur; the passage from negligible leakage to exact invariance under the guard menu, which RestrictionToSynchronizedIntervalsPartVIII makes; the rendering contract of RestrictionToSynchronizedIntervals and the family's headlines; and the manuscript statements of items (4) and (5) of What the manuscripts state.

## Exact supplier contracts

### From Mathlib

- `Function.invFun` and `Function.leftInverse_invFun` (Mathlib/Logic/Function/Basic.lean): a left inverse of an injective map from a nonempty type, for the unpacking 2.4(c′).
- `Nat.floor_le`, `Nat.lt_floor_add_one`, `Nat.le_ceil` and `Nat.ceil_lt_add_one` (Mathlib/Algebra/Order/Floor/Semiring.lean): natural floors and ceilings, transferred in 1.3(a) and 3.9(a).
- `Real.log_le_sub_one_of_pos`, `Real.log_le_self` and `Real.log_nonneg` (Mathlib/Analysis/SpecialFunctions/Log/Basic.lean): log x ≤ x − 1 for x > 0, log x ≤ x for x ≥ 0 and log x ≥ 0 for x ≥ 1, transferred in 2.5(c), 3.8, 3.9(c) and 5.15(a).
- `NumberField.Embeddings.card` (Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean): a number field K has finrank ℚ K ring homomorphisms into an algebraically closed field of characteristic zero; `IsGalois.card_aut_eq_finrank` (Mathlib/FieldTheory/Galois/Basic.lean): a finite Galois extension has as many automorphisms as its degree; `Nat.pow_log_le_self` (Mathlib/Data/Nat/Log.lean) and `Fintype.equivFin` (Mathlib/Data/Fintype/EquivFin.lean): for 5.15(b), each transferred.
- The Lean core lemmas `Nat.mod_mod` and `Nat.mod_mod_of_dvd`, for 2.4(a′) and (c′).

### From Tau Ceti

Nothing: the pinned Tau Ceti has no internal universe, no length categories at a scale and no plates, slots or cuts; the finite-length abelian categories of its module `TauCeti.CategoryTheory.Abelian.HaradaSai` carry no scale and no dimension with values in a residue field.

### From TauCetiRoadmap.HyperfiniteLengthCategories

§2.5 (transfer and the quotation); §3.6 (internal maps and types, internal finiteness, [n] and the standard four-element type); §§4.9 and 4.11 (legality and its closure rules). Assumed: transfer of first-order statements about finite types, rings and reals, and legality of composites of legal operations.

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartII

§1.1 (≼_g, ≺_g, ≤ₐ_g and =ₐ_g at s_g = max(2, |g|), with ≼ and ≺ at 2, and their laws); §1.2 (the horizon H, scales, v(G), of(x), moderate and tiny elements); §2.6 (R_G and res, with res x = res y for x =ₐ_v(G) y moderate); §2.7(d) (small types); §5.14 (idx, Qbits_i, Q_i, Λ, Slack_i, SlackS_i and Cloud_i, the exponential gaps and 1/2 ≤ log 2 ≤ 1).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartIII

§2.5 (pins); §2.8 (the laws of leakage: monotonicity in each argument and D(V ⊔ P, P) = D(V, P)); §3.9 (objects, subobjects, views, hulls, D = 0 exactly when ≤, and U ≤ V with dim V ≤ dim U giving U = V); §3.12 (maps, images and preimages); §3.13(a) (injective, surjective and bijective maps and their dimensions); §3.14(b) (maps do not raise D, injective maps keep it); §4.16 (copairings, whose images of products are joins).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartV

§1.1(c) (precision = max(2, exp(l/log log l)), ceiling = exp(precision), low scales and thin elements at the collection's triple).

### From TauCetiRoadmap.RestrictionSpacesOfStations

§1.5 (station fields are Galois; Gal is internally finite and nonempty); §1.6 (slots, ℓ, μ, ν, self, the order s′ ≤ s, Mod_g, and 0 < ℓ < 1); §1.7 (station parameters: n, T, the scales G ≤ sharp, r and u, bar, the lanes L and the flag roomy); §3.13(b) (whole objects and byMap); §5.19(a), (c) (heights: additivity on products, and height zero kept by meets and joins).

### From TauCetiRoadmap.RestrictionSpacesOfStationsPartII

§1.1 (widths, live slots, floorWide, slotCap, loft, the scale d and the relations among them); §1.2 (mat, branch families, vert, natMat, logSize, ht, htB, price, priceB, OK, OkB, Cheap, CheapB, Pass and their laws); §1.3(a) (coords = L × arch(K)); §1.4 (track, den, V(x), X(s) = V(μ_s), and the height of zones); §2.7 (plates, vx, ev, br, resX and ver(s, A) = br(s, vert A)); §3.8 (SectionPage, clauses (2), (4), (5) and (9)); §3.9 (ColdPage, clauses (1), (3), (4), (5), (7), (8) and (9)); §3.13 (MM); §3.16(a) (Pages); §5.19(a) (plus slots and PlusPage (1)–(3)).

### From TauCetiRoadmap.RestrictionSpacesOfStationsPartIII

§1.1(a)–(b) (scalars and clearing denominators); §1.3(a), (c) (section maps and the order of the zones v(x)); §1.4(a)–(b) (branch actions, ver(s, 1) = id, br(s, b·A) = ver(s, scalar b)∘br(s, A)); §1.5(b), (d) (evaluation and resX(s, t), its surjectivity, dim X(s) = unit·res μ_s); §2.7 (the integer grid, grid actions and strut); §2.8 (emitCols, maskCols and bill); §2.9(a)–(c), (e) (Quota, quotes, clients, carts and costCart; clients of roomy plates); §2.10 (restrict, mass, Sync and RadixSync).

### From TauCetiRoadmap.RestrictionToSynchronizedIntervals

§4.12(a) (pocket scales: 1 ≺_v(G) log H).

### From TauCetiRoadmap.RestrictionToSynchronizedIntervalsPartIII

§1.3(a) (the action of Z_G commutes with maps); §1.7(a), first clause, and §1.7(d) (the discrete mean value; the size of function types and testable maps at a pocket scale); §2.11 (readiness and its constants); §3.12 (forks, samples(k) = 4k + 4, fork-readiness and the descent along forks); §3.13(a) (legal ℤˢ-module structures agree with scalar(X, ·) on Z_G); §4.15(a)–(b) (depth, the 8(depth + 1) paddles and paddle actions); §5.16 (marquees, the hub, act, wheel, enter, spread and its height and dimension); §5.17 (cursors, Pass for natMat and cursors, links, enter∘vx = act(table)∘enter, torsion-freeness of the sections); §5.18 (reach, parcel, full cuts with exact length and splice, ports and Ports, rows, cues, ad, notches, the dial and the dial theorem).

### From TauCetiRoadmap.VerticalFluxReduction

§1.1(a)–(b) (the ring Z_G of moderate hyperintegers and scalar(X, a), natural in X).

### From TauCetiRoadmap.InterpolationAtRetainedPlacesPartII

§1.9 (logUnit(n) = ⌊n/log 2⌋ and base(n) = 2^logUnit(n)).

### From TauCetiRoadmap.InterpolationAtRetainedPlacesPartIII

§1.1 (integer tables table(A) of a kit, through the marquee's table clause).

### From TauCetiRoadmap.ExtractionOfGaussianFlags

§1.1(a) (powers X^I, U^I and f^I over internal index types).

## References

- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI/NumberTheory, at commit 25d68c0 (2026). Machine-written and not refereed; consulted as text for definitions and routes, nothing built. Files of lean/OAI/NumberTheory/EllipticRank: Dense/Echo, Dense/Ribbon, Dense/Harp, Dense/Bench, Dense/Rig, Dense/Sleeve, Dense/Trim, Rebase/MM, Rebase/Peer and ScaleOracle, Dense/Dial for the definitions without a page named in a Check of 4.11, and of lean/OAI/NumberTheory/RankCircuits: Square/Stamp, cited by file and declaration name at each section.
- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition (2026). Theorem 17.15 (p. 467), Definition 17.16 and Theorem 17.17 (p. 472), Definition 18.1 (p. 476), Definition 18.9 (p. 489) and the proof of Theorem 18.10 (p. 490): What the manuscripts state, (1)–(5) and (7).
- [OAI26BSD] OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, OpenAI Math Release preprint, December 19, 2026 edition (2026). Definition 3.62 (p. 85): What the manuscripts state, (6).
