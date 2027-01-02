# Roadmap: extraction of Gaussian flags, part V

**Summary.** This roadmap serves three arithmetic results that the source collection's formal proofs reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions), the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing), and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). Those proofs reach them through the extraction theorem for Gaussian flags, which ExtractionOfGaussianFlags states and ExtractionOfGaussianFlagsPartVI proves; this part supplies the tools of that proof.

It builds tables of permutations of bit strings as short words in one small set of gates; the expected rank of a random 0/1 matrix of maps on a product of members of a semistable family of subobjects, and the codecs built on it; a calculus of rays, the legal families of flags over an ensemble of objects of a length category at a scale G, measured at a precision p by means normalised by the mass of the ensemble, with the transport of rays between ensembles; and the one-step expansions of the Gaussian squared hinge. Its headline theorems:

- *A short menu.* For finite I and U, a finite set ℱ of permutations of the bit strings on I and m ≥ 0 with |ℱ|·2^|I| ≤ 2^m and m(m + 1) + |I| ≤ |U|, one set of at most L + 1 permutations of the bit strings on U, L = 4|I|(m + 1)(2m + 1), realises the copy of every g ∈ ℱ along every injection e : I → U, on every read set r of at least m(m + 1) + |I| positions such that g descends to the set of i with e(i) ∈ r, as a word of L letters acting within the read set after a relabelling of U.
- *The rank of a random 0/1 map.* Let V be a finite-dimensional vector space over a division ring, T a family of subspaces over a finite nonempty set with mean dimension at least dim V/2 − ε and mean dim(T ⊓ Z) at most dim Z/2 + ε for every subspace Z, b ≥ 1 and m = b + b². For a uniform 0/1 matrix A with 2m columns and m rows and uniform indices x_1, …, x_2m, the image of Π_k T(x_k) under the map V^(2m) → V^m that A defines has expected dimension at least m(dim V − 4ε) − 4b·dim V, while its expected cost there, the dimension that the map loses on the product plus the codimension of the image in V^m, is at most 8b·dim V + 10m·ε. The same holds at a scale for semistable legal families of subobjects.
- *The wall.* The cuts of an ensemble modulo p-tiny leakage form a bounded modular lattice.
- *One-step Gaussian expansions.* For s > 0 and a standard Gaussian Z, φ_s(x) = E max(sZ + x, 0)² satisfies |φ_s(x + y) − φ_s(x) − 2y·E max(sZ + x, 0) − P(Z ≥ −x/s)·y²| ≤ min(1, 2|y|/s)·y², and if t² + s² = u², then φ_u(x) = E φ_s(x + tZ) and |φ_u(x) − φ_s(x) − P(Z ≥ −x/s)·t²| ≤ 2E|Z|³·(|t|/s)·t².

ControlledPermutationNetworks supplies the decoders and tables that the first layer pads and relabels; HyperfiniteLengthCategories and its Parts II, III, IV and VI the hyperfinite framework, length categories, flags, sectors and menus; ExtractionOfGaussianFlags the Gaussian hinge moments, the defect bad of five subobjects and flag transfers; and ExtractionOfGaussianFlagsPartIV the quotient of a lattice by an isotone valuation modulo a convex subgroup, which is the wall.

## How to read the build

Below, Layer 1 pads the factorisations and tables of permutations of ControlledPermutationNetworks to the lengths 2n, 4n and 4n(m + 1)(2m + 1), places a fixed gate sequence inside a larger set of bits through a relabelling, and transfers the result to internal menus, patches and echoes. Layer 2 proves a lower bound for two-index profiles, the corner inequality for a 0/1 matrix of maps, the expected rank and cost of a random 0/1 map on a semistable family, the leakage of cuts fed through a map into a sector, and the existence of codecs; it also states the profile lemma and the rank bound over ordered fields and division rings. Layer 3 develops the calculus of rays over ensembles, from the metric laws and the wall of cuts through calibrated systems, rescoring, literal bits, waves, cables, glasses, costs along a cable, trays, projectors and keyed families. Layer 4 proves the two one-step expansions of the Gaussian squared hinge and the heat identity behind them.

## Conventions

- **Numbering.** The family also cites this roadmap by the short references §1–§24 with clause letters. Section N of that numbering is section k.N here, k being its layer, and every clause letter is kept: §7(b) is 2.7(b), §22(c) is 3.22(c).

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §§1–4 | 1.1–1.4 | additive factorisations; tables as words of gate families; a short menu inside a larger bit set; internal menus, patches and echoes |
  | §§5–9 | 2.5–2.9 | tilts and the profile lemma; corners of a 0/1 matrix of maps; semistable families and the rank of a random 0/1 map; feeding cuts through a map; codecs |
  | §§10–23 | 3.10–3.23 | ensembles and rays; metric laws; the wall; calibrated systems; rescoring; literal bits; scores, folds and waves; pullbacks; cables; glasses; costs and ladders; trays and slices; projectors; keyed families |
  | §24 | 4.24 | one-step expansions of the Gaussian squared hinge |

  These clauses and labels have no counterpart in that numbering: 1.4(c), the echo laws, which the family states with the definition of echoes; 2.5(b), the profile lemma over a linearly ordered field; 2.7(d), the rank and cost of a random 0/1 map over a division ring; the clause prof(X, 0) = 0 of 2.6(a); and the labels 1.4(a) and 1.4(b) of the scripts theorem and of the transfer of 1.2(b), and 2.5(a) of the profile lemma itself, which the family cites as §4 and §5 without a letter.
- **Citations of the family's suppliers.** HyperfiniteLengthCategories and its Parts II, III, IV and VI are cited at the ids of their layers: in each, the section with minor id N is the one the family cites as §N. For HyperfiniteLengthCategories, Layer 2 holds §§4–5, Layer 3 §§6–8 and Layer 4 §§9–13; for HyperfiniteLengthCategoriesPartII, Layer 1 holds §§1, 2 and 4, Layer 2 §§5–7, Layer 3 §§8–9, Layer 4 §§10–13 and Layer 5 §14; for HyperfiniteLengthCategoriesPartIII, Layer 2 holds §§4–8, Layer 3 §§9–14 and Layer 4 §§15–17, and its section 0.21 reads the laws of relative rank with values in an ordered abelian group; for HyperfiniteLengthCategoriesPartIV, Layer 1 holds §§1–4, Layer 2 §§5–7 and Layer 3 §§8–11; for HyperfiniteLengthCategoriesPartVI, Layer 2 holds §§5–7, Layer 3 §§8–10 and Layer 4 §§11–16. The lines of needs and the Dependencies of each layer cite a section of one of those five roadmaps by the roadmap's full name followed by the section id alone, one name before every id and the items separated by semicolons; every other roadmap is cited there with a section sign. In the prose, the routes and the contracts every section of another roadmap carries a section sign. ExtractionOfGaussianFlags, ExtractionOfGaussianFlagsPartIV, ControlledPermutationNetworks, ContinuousRankLatticesAndFiltrationsPartIII, StandardDistributions and RandomMatrices are cited by the ids of their own READMEs.
- **Notation from the suppliers.** Internal types, transfer, internal cardinality |A|ₕ, [n] = {0, …, n − 1}, internal maps, testable types and legal families are those of HyperfiniteLengthCategories §§2.4, 2.5, 3.6–3.8 and 4.9–4.11. The relations ≼_g, ≺_g, ≤ₐ_g and =ₐ_g, scales, the residue field R_G with val, res and √, small types, attained extrema, residue sums Σ and averages avg, telescoping and internal permutations are those of HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 2.7, 3.8, 4.11–4.13 and 5.14(f). Length categories at a scale, objects, Sub V, dim, the leakage D(a, b) = dim a − dim(a ⊓ b), maps with images f(U), preimages f⁻¹(U) and kernels, subobjects as objects, hyperfinite products with single_i, the codiagonal copi and joins are those of HyperfiniteLengthCategoriesPartIII §§2.4, 2.7, 2.8, 3.9, 3.12, 3.14 and 4.15–4.17. Flags, cuts X_t, boxes, const_a, the indicator flags 1_u, ⊓, ⊔, +, shift, scale, rescore, tr, over, the joint frame and pair are those of HyperfiniteLengthCategoriesPartIV §§1.2–1.4, 2.7 and 3.9–3.11. The distance d of flags, the flag tail tail(X, Y, a), integral flags, flags on [a, b], step families, ZSeg, packets, tapes, menus, sew, align, preserving and pure permutations, himage, and sectors with obj, up, down and see are those of HyperfiniteLengthCategoriesPartVI §§2.6, 2.7, 3.10 and 4.12–4.14; the identities of flags with constants, among them π(X, const_a) = a·tr X, are those of its §2.5. Its §§2.5–2.7 state their laws for points of a pair-law cone, and they hold for flags through the fine points of its §3.10(a)–(b).
- **Precisions.** G and H are scales, C and C′ length categories at them, p ∈ R_G and q ∈ R_H. An element is *p-tiny* if it is ≺_p 1 and *p-moderate* if it is ≼_p 1 (HyperfiniteLengthCategoriesPartII §1.1 at val p, in R_G or through val in ℝˢ); ≈, =ₐ and ≤ₐ are taken at p unless a sentence says otherwise. Over a G-small index type I with res|I|ₕ p-moderate, termwise ≤ₐ and =ₐ pass to residue sums, so a residue sum of p-tiny terms is p-tiny (HyperfiniteLengthCategoriesPartII §§4.11(b), (d) and 4.12(b)). Witness: if res|I|ₕ is p-moderate and every term is at most a p-tiny t ≥ 0, the sum is at most res|I|ₕ·t, a p-moderate multiple of a p-tiny element, hence p-tiny; for |I|ₕ not p-moderate the same terms can sum to 1, as the terms 1/n for i < n do when 1/n is p-tiny.
- **Words.** Products are ordered and the last factor acts first, Mathlib's multiplication of permutations, as in the Conventions of ControlledPermutationNetworks: on two bits, with g the NOT of bit 1 and h the CNOT of bit 2 controlled by bit 1, the product gh applies h first and sends 00 to 10, while hg sends 00 to 11.
- **Testability.** The types of hands, keys, hands of draws and 0/1 matrices in Layer 2 and in 3.22 must be testable: a size condition, which every statement that averages over them carries as a hypothesis.
- **Legality and junk values.** Families are legal and index types internal unless a sentence says otherwise. Means divide by the mass of an ensemble, which is positive; the rooms of 3.17 have dim V > 0.
- **One word, one object.** The collection's library reuses some words; its declaration names stay in the locators, and the prose here gives each object one name.

  | Object | Here | Library name |
  | --- | --- | --- |
  | the rows from i on, a subobject of V^m (2.6) | fill(i) | tail |
  | the dimension of X off the rows from i on (2.6) | prof(X, i) | through |
  | the part of row i that X reaches modulo later rows (2.6) | slab(X, i) | line |
  | the matrix A with its entry (j, i) changed (2.6) | A⟨i, j⟩ | toggle |
  | the map V^(2m) → V^m of a 0/1 matrix (2.6) | sum_A | fold |
  | the source and target powers of V (2.6) | Src = V^[2m], Tgt = V^[m] | Deck, Goal |
  | the bound and the error of the profile lemma (2.5) | Δ, η | D, e |
  | a cut below two others (2.8(d)) | Y | L |
  | the map of cuts through f into a sector (2.8) | feed | send |
  | the type bits × Ω and its draws (2.9) | Lot, Draw = Lot × Ω | Half, Draw |
  | the rank distance leak(a, b) + leak(b, a) of dim (3.12) | rd | gap |
  | the number of source columns of a key (2.9) | count(y) | copies |
  | the product of a key's choices (2.9) | plug(y, X₁, X₀) | join |
  | the two arguments of a deal (2.9) | deal(X₁, X₀) | deal(L, D) |
  | the edge points of a reel (3.15) | t_i = −r + i + 1 | mark |
  | the centred step curve at j (3.15) | h_j | spin |
  | the ray a glass shows (3.19(b)) | sh(X) | emit |
  | the sector of a tray at ω (3.21) | s(ω) | box |
  | the Gaussian weight P(Z ≥ −x/s) (4.24) | w(s, x) | curve |

  Other meanings stay apart. The flag tail tail(X, Y, a) and tail2 of 3.10 are HyperfiniteLengthCategoriesPartVI §2.7's, and the Gaussian tail(σ, a) of 4.24 is ExtractionOfGaussianFlags §1.2's. A fold of a family of rays (3.16(b)) is not the map sum_A. The predicate Half(a, b, ε) of 3.22(c) is not the type Lot. The leakage D(a, b) always has two arguments; the scratch set D of 1.3 has none. The word length L of 1.3 is hlength(m, |I|), and the budget L of a cable (3.18) is the factor of a flag transfer (ExtractionOfGaussianFlags §2.7(d)). B and M are res b and res m (2.5). The copy e_*(g) of 1.3 is ControlledPermutationNetworks §1.3's. A key y (2.9) is not a key of ExtractionOfGaussianFlags §3.11; a link (3.18) is not a link of ExtractionOfGaussianFlagsPartIV; Ports(c, a, b) (3.12) is not a port of ExtractionOfGaussianFlags §2.5; a seed of a calibrated system (3.13) is not a typical seed of ExtractionOfGaussianFlagsPartII; energy X = pair(X, X) (3.10) is not the energy of ExtractionOfGaussianFlagsPartII or ExtractionOfGaussianFlagsPartIII; a ray (3.10) is not a ray certificate of ExtractionOfGaussianFlags §2.6, nor a ray of SamplingFromExpandingNetsPartII (a pair of meters there), whose waves, opposite pairs and rooms are not the opposed pairs, waves and rooms of 3.13, 3.16 and 3.17; the boxes of 3.14 are those of flags; a slice (3.21) is not a slicing of HyperfiniteLengthCategoriesPartVI §4.15.
- **Statuses and the collection's proofs.** Every section carries a status. *T1*: the route written is complete from Mathlib, Tau Ceti, the cited sections of the named roadmaps and earlier sections, numerical inequalities included. *Definitions*: the section only defines. Every numbered statement of 1.1–4.24 except 2.5(b), 2.7(d) and the clause prof(X, 0) = 0 of 2.6(a) restates a declaration with a closed term in the collection's Lean development (OAI26lib, folder lean/OAI/NumberTheory/EllipticRank/XTR at commit 25d68c0, files with no sorry and no axiom): it is proved in the collection's Lean development. Its locators name files under that folder, abbreviated LK = Lookup, DI = Dither, LB = Lab, with declaration names in plain type relative to the namespace in which their file declares them: OAI.NumberTheory.RankCircuits.XTR.Dither for the files of DI; XTR.Lab for those of LB and for LK/Activate.lean; XTR.Local for LK/Local.lean and the echoes of LK/Rep.lean; XTR.Lookup for the other files of LK; XTR itself for the structure Lab of LB/Base.lean and the internal declarations of LK/Rep.lean, from Patch to scripts; and OAI.NumberTheory.RankCircuits.Normal for Taylor.lean. They are the library's names, not Lean names of this roadmap. 2.5(b), 2.7(d), the clause prof(X, 0) = 0 of 2.6(a) and the Checks are written here. OAI26TSF and OAI26BSD are cited by printed number and page and are compared, never used. All three texts are machine-written and unrefereed.
- **Universe levels.** Index types are internal types of universe level 0, as in the collection.
- **Formal statements.** The statements of 1.4 and of Layers 2 and 3 at a scale are about internal types, scales, residue fields, length categories, flags, sectors and packets, whose carriers HyperfiniteLengthCategories and its Parts II, III, IV and VI define and neither pinned library has. 1.1 and 1.2 are padded forms of statements of ControlledPermutationNetworks, not headlines, and 2.5 is a lemma on the route to 2.7. The roadmap's Lean file states against the pinned Mathlib the headlines that live over finite sets, division rings and ℝ: the short menu `short_menu` (1.3), with copies, relabellings and descent written out on maps I → Bool and the word length `hlength`; the expected rank and cost of a random 0/1 map over a division ring, `expected_rank_zeroOneMap` and `expected_cost_zeroOneMap` (2.7(d)); and the three statements of 4.24, `hingeSq_expansion`, `hingeSq_heat` and `hingeSq_heat_step`, with the hinge `owe`, the squared hinge `hingeSq` and the weight `gaussWeight` written as integrals against Mathlib's standard Gaussian. Its module docstring names the rank theorem 2.7(b) at a scale and the wall 3.12(a), with every statement of 1.4 and of Layers 2 and 3 at a scale, as not statable at the pins, and the carriers they need. It declares no sorry'd data and sets no option.

## Layer 1: Tables of permutations as short gate words

This layer takes the factorisations of families of permutations into layers additive in an address and the compilation of such layers through decoders from ControlledPermutationNetworks, pads them to the uniform lengths the collection uses, places one fixed gate sequence inside a larger set of bits through a relabelling so that every request of a finite menu is a word in one short menu, and transfers the result to internal sets, where menus act on packets.

### 1.1 Additive factorisations of families of permutations, padded; keeping and respecting a map

Let 𝔽₂ = ℤ/2, A a finite set, δ_a ∈ 𝔽₂^A the indicator of a ∈ A, and Γ a monoid. A family p : A → Γ *factors in n additive layers with values in* a subset ok ⊆ Γ if there are maps f_1, …, f_n : 𝔽₂^A → Γ, each with f_i(v + w) = f_i(v)·f_i(w) for all v, w and with all its values in ok, such that p(a) = f_1(δ_a)⋯f_n(δ_a) for every a ∈ A. For a map k : X → Y, a permutation π of X *keeps* k if k∘π = k, and *respects* k if k(π(x)) = k(π(y)) exactly when k(x) = k(y).

- (a) If X is finite with |X| ≤ 2^n for some n ≥ 0, every family A → Sym(X) factors in 2n additive layers with values in Sym(X).
- (b) If moreover every p(a) keeps k, the family factors in 2n additive layers with values keeping k; if every p(a) respects k, it factors in 4n additive layers with values respecting k.

*Proof route.* For n = 0, X has at most one point and every p(a) is 1, the empty product. Let n ≥ 1. (a) ControlledPermutationNetworks §5.3 gives a rearrangeable network of depth 2n − 1 on X, built by the halving of ControlledPermutationNetworks §5.1, and ControlledPermutationNetworks §5.7 turns every family into a factorisation through its 2n − 1 setting groups by homomorphisms φ_i : 𝔽₂^A → Sym(X); one trivial layer f = 1 pads it to 2n. (b) ControlledPermutationNetworks §5.8 gives a network of depth 2n − 1 whose switches join points of one fibre of k, and 2(2n − 1) groups of permutations respecting k whose product contains every permutation respecting k; with ControlledPermutationNetworks §5.7 these give factorisations in 2n − 1 and 2(2n − 1) layers whose values keep, respectively respect, k, padded by trivial layers to 2n and 4n. The trivial layer keeps and respects every map.

*Needs:* ControlledPermutationNetworks §5.1; ControlledPermutationNetworks §5.3; ControlledPermutationNetworks §5.7; ControlledPermutationNetworks §5.8; Mathlib `Equiv.Perm`, `ZMod`.

**Checks.**

- *One layer has values of order at most 2.* An additive f into a group has f(δ_a)² = f(2δ_a) = f(0) = 1. So the family on A = {a} with value the 3-cycle (1 2 3) of X = {1, 2, 3} is no factorisation in one layer; it is one in two, (1 2 3) = (1 3)·(1 2), each transposition the value at δ_a of a homomorphism 𝔽₂^A → Sym(X), and 2n = 4 layers are allowed for |X| = 3 ≤ 2².
- *Keeping and respecting differ.* For X = {1, 2, 3, 4} and k with fibres {1, 2} and {3, 4}, the permutation (1 3)(2 4) respects k and does not keep it; (1 2) keeps k.

Comparison: OAI26TSF §13.2.2 (from p. 354) builds switch networks from two matchings coloured alternately; the collection's library uses Hall's theorem, through ControlledPermutationNetworks §5.1.

Status: T1. Locator: OAI26lib, LK/Factors.lean (Factors, pad, Keeps, Respects); LK/Bisect.lean (pairing, route, step, factors); LK/Partition.lean (factors_keeps, factors_respects); proved in the collection's Lean development.

### 1.2 Decoders; tables of permutations as words of gate families

Gate families on S × X (selected scratch moves g × id_X and controlled permutations ctl(q)), words of gate families and decoders of type (m, r) for A on S are those of ControlledPermutationNetworks §§2.3, 6.1 and 6.2. A family P : A → Sym(S × X) *compiles in length L* if it is a word of length L of gate families. Write hlength(m, n) = 4n(m + 1)(2m + 1) (`hlength` in the roadmap's Lean file).

- (a) If A and S are finite, |A| ≤ 2^m and 2^(m(m+1)) divides |S| (m ≥ 0), there is a decoder of type (m, m + 1) for A on S: this is ControlledPermutationNetworks §7.2, cited and not proved again.
- (b) Let A, S and X be finite, k : X → Y a map, |A| ≤ 2^m, 2^(m(m+1)) dividing |S|, |X| ≤ 2^n, and π : A → Sym(X) a family each of whose values respects k (in the strong case: keeps k). Then (id_S × π_a)_(a∈A) compiles in length hlength(m, n), and every controlled permutation ctl(q) of the word has every q(s) respecting k (in the strong case: keeping k).

*Proof route.* (b) By 1.1(b), π factors in 4n additive layers with values respecting k (in the strong case 2n layers keeping k, padded by trivial layers to 4n). By ControlledPermutationNetworks §6.2, with the decoder of (a), each additive layer φ compiles in length (m + 1)(2m + 1), with every q(s) a value of φ; concatenation (ControlledPermutationNetworks §6.1) gives length 4n(m + 1)(2m + 1). For n = 0 the family is the identity and the empty word compiles it. ControlledPermutationNetworks §7.3 gives the shorter lengths (2n − 1)(m + 1)(2m + 1) and 2(2n − 1)(m + 1)(2m + 1), both at most hlength(m, n), and a word of length L is one of every length L′ ≥ L (ControlledPermutationNetworks §6.1).

*Needs:* §1.1; ControlledPermutationNetworks §2.3; ControlledPermutationNetworks §6.1; ControlledPermutationNetworks §6.2; ControlledPermutationNetworks §7.2; ControlledPermutationNetworks §7.3.

**Checks.**

- *m = 0.* Then |A| ≤ 1 and every scratch size is allowed; hlength(0, n) = 4n, and the word is the factorisation of the one permutation π_a by 1.1, each layer a controlled permutation constant in the scratch.
- *The padding.* For n = 3 and m = 2, ControlledPermutationNetworks §7.3 gives 5·3·5 = 75 steps when every π_a keeps k and 150 when every π_a respects k, and hlength(2, 3) = 4·3·3·5 = 180 covers both.

Status: T1; (a) cited. Locator: OAI26lib, LK/Sequence.lean (Mask); LK/Line.lean (recover, mask); LK/Compile.lean (Gate, length, compile, lookup); proved in the collection's Lean development.

### 1.3 One short gate list for a finite menu of bit permutations inside a larger bit set

For a finite set W, Bits(W) = 𝔽₂^W. For an injection e : I → U and a permutation g of Bits(I), e_*(g) is the copy of g along e (ControlledPermutationNetworks §1.3): e_*(g)(x)(e(i)) = g(x∘e)(i), and e_*(g) fixes the bits outside e(I). A permutation σ of U acts by σ♯x = x∘σ⁻¹. A permutation g of Bits(I) *descends* to s ⊆ I if g(x)|s = g(y)|s exactly when x|s = y|s (ControlledPermutationNetworks §1.4; `DescendsTo` in the roadmap's Lean file).

**Theorem.** Let I and U be finite, ℱ a finite set of permutations of Bits(I), m ≥ 0 with |ℱ|·2^|I| ≤ 2^m and m(m + 1) + |I| ≤ |U|, and L = hlength(m, |I|) = 4|I|(m + 1)(2m + 1). There is a set Γ of permutations of Bits(U) with |Γ| ≤ L + 1 such that for every g ∈ ℱ, every injection e : I → U, every r ⊆ U and every s ⊆ I with e(i) ∈ r exactly when i ∈ s, with m(m + 1) + |I| ≤ |r| and with g descending to s, there are a permutation σ of U and letters w_1, …, w_L ∈ Γ, each descending to σ(r) and fixing every bit outside σ(r), with (w_1⋯w_L)(σ♯x)(σ(u)) = e_*(g)(x)(u) for every x ∈ Bits(U) and every u ∈ r. This is `short_menu`, with Bits(W) the maps W → Bool, the letters indexed by the L elements of [L] and e_*(g)(x) written as Mathlib's `Function.extend` of g(x∘e) along e by x.

*Proof route.* Fix a set D of m(m + 1) scratch bits and an injection ι of D ⊔ I into U. Apply 1.2(b) to the addresses ℱ × {subsets of I} (|ℱ|·2^|I| ≤ 2^m of them), the scratch Bits(D) (of size 2^(m(m+1))), the data Bits(I) (n = |I|) and k constant, to the family (g, s) ↦ g_s, the action of g on s (ControlledPermutationNetworks §1.4) when g descends to s and 1 otherwise. By ControlledPermutationNetworks §6.1 the word is one fixed sequence of L permutations of Bits(D ⊔ I), and each id × g_s is the ordered product of a subsequence; for |I| ≥ 1, ControlledPermutationNetworks §7.4 states a fixed sequence of this kind, of length (2|I| − 1)(m + 1)(2m + 1) ≤ L before padding; Γ consists of 1 and the copies along ι of the L steps, so |Γ| ≤ L + 1, and each word is padded by the letter 1 to exactly L letters. Given (g, e, r, s), let σ carry e(i) to ι(i) for i ∈ s and the image ι(D ⊔ I) into σ(r), which is possible since |r| ≥ |D| + |I|; the letters act within ι(D ⊔ I) ⊆ σ(r), so they descend to σ(r) and fix every bit outside it. For u ∈ r: if u = e(i), then i ∈ s and σ(u) = ι(i); the word acts there as g_s on data that agree with x∘e on s, since σ⁻¹(ι(j)) = e(j) for j ∈ s; g_s agrees with g on s and g descends to s, so the value is g(x∘e)(i) = e_*(g)(x)(u). Otherwise e_*(g) fixes u, and σ(u) is outside ι(D ⊔ I), in ι(D), or ι(j) for some j ∉ s; the word fixes all three, g_s fixing the bits outside s. For |I| = 0 every permutation of Bits(I) is 1, L = 0, Γ = {1}, and both sides are x(u).

*Needs:* §1.2; ControlledPermutationNetworks §1.1; ControlledPermutationNetworks §1.3; ControlledPermutationNetworks §1.4; ControlledPermutationNetworks §6.1; ControlledPermutationNetworks §7.4.

**Checks.**

- *The relabelling acts by x ↦ x∘σ⁻¹.* For U = {1, 2, 3}, σ the cycle 1 ↦ 2 ↦ 3 ↦ 1 and x the string with x(1) = 1 and x(2) = x(3) = 0, σ♯x has its 1 at σ(1) = 2, and (σ♯x)(σ(u)) = x(u) for every u, which the theorem's left side reads. The other convention x∘σ would put the 1 at σ⁻¹(1) = 3, and the left side would read x at σ(σ(u)) instead of u.
- *Descent is needed.* Let I = {1, 2}, g the CNOT of bit 1 controlled by bit 2, s = {1} and r ∋ e(1) with e(2) ∉ r. Then e(i) ∈ r exactly when i ∈ s, but g does not descend to s (00 and 01 agree on {1}, their images 00 and 11 do not). Letters that descend to σ(r) and fix the bits outside it give a value at σ(e(1)) that depends only on x on r, while e_*(g)(x)(e(1)) = x(e(1)) + x(e(2)) depends on x(e(2)).
- *The empty set of positions.* For |I| = 0 the theorem holds with Γ = {1}, any σ, and L = 0, both sides being x(u).

Comparison: OAI26TSF §13.2.2 (from p. 354, with Definition 13.10) stores tables by a sum over the multiplicative group of a finite field and in other replicas, and OAI26BSD Definition 4.46 and Lemma 4.47 (p. 173) code a controlled permutation of contiguous control and target blocks with dirty bits, for requests of description length at most L with reserves of 2L⌈log₂(4L)⌉ bits. The library uses instead Lagrange weights at m + 1 units of the field with 2^(m+1) elements, evaluated at 0 (ControlledPermutationNetworks §7.1), any finite menu with |ℱ|·2^|I| ≤ 2^m, words of length 4|I|(m + 1)(2m + 1) over at most that many gates plus one, copies along any injection, and a relabelling of all bits that moves the m(m + 1) scratch bits into the read set (and, in 1.4 and 3.23, the same on internal sets).

Status: T1. Locator: OAI26lib, LK/Local.lean (peek, patch, write, localize, move, Pres, lock, place, house, read_match, small_menu); proved in the collection's Lean development.

### 1.4 Internal menus: patches, implants, echoes and the scripts theorem

Packets, tapes, menus, sew, align, preserving and pure permutations and himage are those of HyperfiniteLengthCategoriesPartVI §4.13(e). For internal types I and U, a *patch* is an internal injection e : I → U, and implant(e, g) is the internal copy along e of an internal permutation g of the packets on I: the transfer of e_*(g). For a patch e of [n] × I, echo(e, g) is the ordered product over j < n of the implants along the rows e(j, ·). For an internal menu ℱ on I, a menu Γ on U and m ∈ ℕˢ, put L = hlength(m, |I|ₕ) = 4|I|ₕ(m + 1)(2m + 1). *Scripts(ℱ, Γ, m)* means: |Γ|ₕ ≤ L + 1, and for every g ∈ ℱ, patch e : I → U, internal finite r ⊆ U and s ⊆ I with e(i) ∈ r exactly when i ∈ s, m(m + 1) + |I|ₕ ≤ |r|ₕ and g preserving s, there are an internal permutation σ of U and an internal word w : [L] → Γ with every w_j pure on himage(σ, r) and (w_0⋯w_(L−1))(sew(σ)x)(σ(u)) = implant(e, g)(x)(u) for all packets x and all u ∈ r.

- (a) *The scripts theorem.* For internally finite I and U, an internal menu ℱ on I and m with |ℱ|ₕ·2^(|I|ₕ) ≤ 2^m and m(m + 1) + |I|ₕ ≤ |U|ₕ, some menu Γ on U has Scripts(ℱ, Γ, m).
- (b) 1.2(b) holds verbatim for internal A, S, X, k and π.
- (c) *The echo laws.* echo(e, g) is the internal word of the implants along the rows; it fixes every bit outside the image of e; and echo(e, g)(x)(e(j, i)) = g(z)(i) whenever z is the packet on I with z(i′) = x(e(j, i′)) for all i′.

*Proof route.* Transfer (HyperfiniteLengthCategories §2.5) of 1.3 and of 1.2(b): sew(σ) is σ♯, and a letter that descends to σ(r) and fixes the bits outside σ(r) preserves σ(r) and fixes every coordinate outside it, so it is pure on σ(r). (c) is the transfer of the finite computation, by induction on n: the implant along row j acts within the image of that row, and the rows are disjoint.

*Needs:* §§1.2 and 1.3; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategoriesPartII 5.14; HyperfiniteLengthCategoriesPartVI 4.13.

**Checks.**

- *An echo of the NOT.* For I with one element, n = 2, a patch with e(0, ·) at u₀ and e(1, ·) at u₁, and g the NOT, echo(e, g) changes the bits at u₀ and u₁ and no other, by (c); it is the product of the two implants in either order, as they act on disjoint bits.
- *An empty index.* For |I|ₕ = 0, L = 0, and Γ = {1} has Scripts(ℱ, Γ, m) with the empty word, both sides being x(u).

Status: T1. Locator: OAI26lib, LK/H.lean (hword, hlookup, hsuffix); LK/Rep.lean (echo, echo_off, echo_at, Patch, implant, implant_off, slotAt, echo_path, echo_step, echo_word, Scripts, scripts); proved in the collection's Lean development.

### Examples

The 3-cycle (1 2 3) as two additive layers; the padded length hlength(2, 3) = 180 against the lengths 75 and 150 of ControlledPermutationNetworks §7.3; the CNOT on two bits, which descends to {2} and not to {1}; the echo of the NOT on two positions.

### Dependencies

- 1.1 uses ControlledPermutationNetworks §5.1; ControlledPermutationNetworks §5.3; ControlledPermutationNetworks §5.7; ControlledPermutationNetworks §5.8.
- 1.2 uses 1.1; ControlledPermutationNetworks §2.3; ControlledPermutationNetworks §6.1; ControlledPermutationNetworks §6.2; ControlledPermutationNetworks §7.2; ControlledPermutationNetworks §7.3.
- 1.3 uses 1.2; ControlledPermutationNetworks §1.1; ControlledPermutationNetworks §1.3; ControlledPermutationNetworks §1.4; ControlledPermutationNetworks §6.1; ControlledPermutationNetworks §7.4.
- 1.4 uses 1.2 and 1.3; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategoriesPartII 5.14; HyperfiniteLengthCategoriesPartVI 4.13.

## Layer 2: Ranks of random 0/1 maps on semistable families

This layer bounds the expected rank of a random 0/1 matrix of maps applied to a product of members of a semistable family of subobjects. The argument tracks a two-index profile, how much of the image the first j columns reach in the first i rows, proves for it a lower bound from increment and step inequalities, and gets the step inequality from a corner inequality averaged over the flip of one matrix entry. From the expected rank and cost it builds codecs: maps of cuts into one sector object that preserve leakage up to a small error.

### 2.5 Tilts and a lower bound for two-index profiles

A *tilt* at G is b ∈ ℕˢ, G-moderate, with b ≥ 1; it has m = b + b², the rows [m] and the columns Col = [2m], both G-small, and B = res b, M = res m = B + B² in R_G.

- (a) *The profile lemma.* Let r : ℕˢ × ℕˢ → R_G be legal and Δ, η ∈ R_G with η ≥ 0. Assume r ≥ 0; r(m, j) ≤ r(m, 2m) for all j; 0 ≤ r(i + 1, j) − r(i, j) ≤ Δ for i < m and all j; and, for i < m and j < 2m,

      Δ/2 − η + (r(i + 1, j) − r(i, j))/2 ≤ (r(i + 1, j + 1) − r(i, j + 1)) + (r(i + 1, j + 1) − r(i + 1, j)).

  Then M(Δ − 2η) − 4BΔ ≤ r(m, 2m).
- (b) *The same over a linearly ordered field.* Let K be a linearly ordered field, b ≥ 1 a natural number, m = b + b², r : ℕ × ℕ → K and Δ, η ∈ K with η ≥ 0. Assume r ≥ 0; r(m, j) ≤ r(m, 2m) for all j ≤ 2m; 0 ≤ r(i + 1, j) − r(i, j) ≤ Δ for i < m and all j; and the inequality displayed in (a) for i < m and j < 2m. Then (b + b²)(Δ − 2η) − 4bΔ ≤ r(m, 2m).

*Proof route.* Both by one argument, with residue sums over the G-small types [b] and [b²] in (a) (HyperfiniteLengthCategoriesPartII §§4.12–4.13) and finite sums in (b) (Mathlib `Finset.sum_range_sub`). Note Δ ≥ 0, from the increment hypothesis at i = 0, as m ≥ 2. For i < b² put v(j) = r(b + i + 1, 2i + j) − r(b + i, 2i + j) ∈ [0, Δ] and w(j) = (3/2)v(j) + v(j + 1). The step inequalities at the columns 2i + j and 2i + j + 1 of the row b + i, added, give Δ − 2η ≤ [r(b + i + 1, 2i + j + 2) − r(b + i, 2i + j)] + w(j + 1) − w(j); the columns used are at most 2b² + b − 1 < 2m. Sum over j < b, with R(i) = Σ_(j<b) r(b + i, 2i + j): B(Δ − 2η) ≤ R(i + 1) − R(i) + w(b) − w(0), and w(b) − w(0) ≤ 5Δ/2 ≤ 3Δ, so R(i + 1) − R(i) ≥ c = B(Δ − 2η) − 3Δ. Sum over i < b²: B²c ≤ R(b²) − R(0) ≤ R(b²) ≤ B·r(m, 2m), by r ≥ 0, b + b² = m and r(m, j) ≤ r(m, 2m). Divide by B > 0: B²(Δ − 2η) − 3BΔ ≤ r(m, 2m), and M(Δ − 2η) − 4BΔ = B²(Δ − 2η) − 3BΔ − 2Bη is at most that.

*Needs:* HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategories 4.10; HyperfiniteLengthCategories 4.11; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartII 2.7; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartII 4.13; Mathlib `Finset.sum_range_sub`.

**Checks.**

- *The linear profile.* r(i, j) = iΔ with η = 0 has increments Δ, and the step inequality reads Δ/2 + Δ/2 ≤ Δ + 0. Here r(m, 2m) = mΔ and the bound is (b + b²)Δ − 4bΔ, so at b = 4 the lemma reads 4Δ ≤ 20Δ.
- *The step inequality is needed.* r ≡ 0 with Δ > 0 and η = 0 meets every other hypothesis, and the conclusion (b² − 3b)Δ ≤ 0 fails for b ≥ 4 (4Δ > 0 at b = 4); the step inequality fails, as Δ/2 ≤ 0 is false. For Δ = 0 both sides are 0.
- *Small tilts.* For η = 0 and b = 1, 2, 3 the bound (b² − 3b)Δ is −2Δ, −2Δ and 0, at most 0 ≤ r(m, 2m): the lemma has content from b = 4 on.

Comparison: OAI26TSF §13.2.7 (from p. 371) bounds the rank through Vandermonde evaluation and a rank recurrence against a truncated binomial; the library uses random 0/1 matrices and this profile.

Status: T1; (b) written here, by the route of (a). Locator: OAI26lib, DI/Cone.lean (Tilt, m, B, M, MB, cone); proved in the collection's Lean development.

### 2.6 Rows, columns and toggled corners of a 0/1 matrix of maps

Fix a tilt and an object V, and put Src = V^[2m] and Tgt = V^[m] (hyperfinite products, HyperfiniteLengthCategoriesPartIII §4.15). For a row i, fill(i) = Π_k (⊥ if k < i, else ⊤) ∈ Sub(Tgt); for X ∈ Sub(Tgt), prof(X, i) = D(X, fill(i)) and slab(X, i) = single_i⁻¹(X ⊔ fill(i + 1)) ∈ Sub V. A *0/1 matrix* is an internal A : Col → [m] → bits; col(A, j) = Π_i (id if A(j, i) = 1, else 0) : V → Tgt; sum_A = copi(col(A, ·)) : Src → Tgt; A⟨i, j⟩ is A with its entry (j, i) changed; and for T : Col → Sub V, fan(A, T, n) = ⋁_j (col(A, j)(T_j) if j < n, else ⊥).

- (a) prof(X, i + 1) − prof(X, i) = dim slab(X, i); prof(X, 0) = 0 and prof(X, m) = dim X; fan(A, T, 2m) = sum_A(ΠT).
- (b) If Z ≤ X ⊓ Y and single_i(U) ≤ X ⊔ Y for some U ∈ Sub V, then dim(U ⊔ slab(Z, i)) ≤ [prof(X, i + 1) − prof(X, i)] + [prof(Y, i + 1) − prof(Z, i + 1)].
- (c) *The corner.* dim(T_j ⊔ slab(fan(A, T, j), i)) ≤ [prof(F, i + 1) − prof(F, i)] + [prof(F′, i + 1) − prof(fan(A, T, j), i + 1)], with F = fan(A, T, j + 1) and F′ = fan(A⟨i, j⟩, T, j + 1).

*Proof route.* (a) fill(i) = single_i(⊤) ⊔ fill(i + 1) and single_i⁻¹(fill(i + 1)) = ⊥; D(f(a), b) = D(a, f⁻¹b) and D(x, y) = dim(x ⊔ y) − dim y (HyperfiniteLengthCategoriesPartIII §§2.8 and 3.12); fill(0) = ⊤ and fill(m) = ⊥; copi carries products to joins (HyperfiniteLengthCategoriesPartIII §4.16). (b) U ⊔ slab(Z, i) ≤ slab(X ⊔ Y, i), of dimension prof(X ⊔ Y, i + 1) − prof(X ⊔ Y, i) ≤ prof(X ⊔ Y, i + 1) − prof(X, i); with T = fill(i + 1), prof(W, i + 1) = dim(W ⊔ T) − dim T, the modular law for X ⊔ T and Y ⊔ T (HyperfiniteLengthCategoriesPartIII §2.7) and Z ⊔ T ≤ (X ⊔ T) ⊓ (Y ⊔ T) give prof(X ⊔ Y, i + 1) ≤ prof(X, i + 1) + prof(Y, i + 1) − prof(Z, i + 1). (c) (b) with X = F, Y = F′, Z = fan(A, T, j) and U = T_j: the columns k < j are untouched, so Z ≤ F ⊓ F′, and on T_j the column maps col(A, j) and col(A⟨i, j⟩, j) differ by ±single_i, so single_i(T_j) ≤ F ⊔ F′.

*Needs:* §2.5; HyperfiniteLengthCategoriesPartIII 2.7; HyperfiniteLengthCategoriesPartIII 2.8; HyperfiniteLengthCategoriesPartIII 3.9; HyperfiniteLengthCategoriesPartIII 3.12; HyperfiniteLengthCategoriesPartIII 4.15; HyperfiniteLengthCategoriesPartIII 4.16; HyperfiniteLengthCategoriesPartIII 4.17.

**Checks.**

- *The direction of fill.* Let dim V = 1, m = 2 and X = single_1(V), the second row. Then prof(X, 0) = 0, prof(X, 1) = D(X, fill(1)) = 1 − 1 = 0 and prof(X, 2) = 1, so slab(X, 0) = ⊥ and slab(X, 1) = V, as (a) says. With the rows below i in place of fill(i), prof(X, 0) would be D(X, ⊥) = 1 and prof(X, 2) = D(X, ⊤) = 0, contradicting prof(X, 0) = 0 and prof(X, m) = dim X.
- *One flipped entry.* col(A, j) − col(A⟨i, j⟩, j) is single_i if A(j, i) = 1 and −single_i otherwise: the two columns agree in every row but i. So F ⊔ F′ contains single_i(T_j), while F alone need not: for A(j, i) = 0 and every earlier T_k = ⊥, F = col(A, j)(T_j) has no component in row i.

Status: T1; the clause prof(X, 0) = 0 of (a) written here. Locator: OAI26lib, DI/Corner.lean (through, line, jump, final_rank, cross, col, toggle, fold, fan, fan_last, corner); proved in the collection's Lean development.

### 2.7 Semistable families of subobjects; the expected rank and cost of a random 0/1 map

Let Ω be internally finite, testable and nonempty, and ε ∈ R_G. A legal family T : Ω → Sub V is *semistable at ε* if avg dim T ≥ dim V/2 − ε and avg dim(T ⊓ Z) ≤ dim Z/2 + ε for every Z ∈ Sub V. For a map f : V → W and U ∈ Sub V, cost(f, U) = (dim U − dim f(U)) + (dim W − dim f(U)) ≥ 0. A *hand* is an internal x : Col → Ω. In (b) and (c), the type of 0/1 matrices and the type of hands are testable, and averages run over them.

- (a) If T is semistable at ε, then ε ≥ 0, avg dim T ≤ dim V/2 + ε, and avg dim(T ⊔ Z) ≥ dim V/2 − 2ε + dim Z/2 for every Z.
- (b) **Theorem.** If T is semistable at ε, then avg_A avg_x dim sum_A(Π_k T(x_k)) ≥ M(dim V − 4ε) − 4B·dim V.
- (c) If T is semistable at ε, then avg_A avg_x cost(sum_A, Π_k T(x_k)) ≤ 8B·dim V + 10M·ε.
- (d) *The same over a division ring.* Let k be a division ring, V a finite-dimensional k-vector space, Ω a finite nonempty set, ε ∈ ℝ and T : Ω → Submodule k V with mean dimension at least dim V/2 − ε and mean dim(T ⊓ Z) at most dim Z/2 + ε for every subspace Z, the means uniform over Ω. Let b ≥ 1 and m = b + b²; for A : [2m] × [m] → {0, 1}, let sum_A : V^(2m) → V^m send (v_k) to (Σ_(k : A(k, i) = 1) v_k)_i. Averaging uniformly over the 2^(2m·m) matrices A and the |Ω|^(2m) hands x : [2m] → Ω: the mean of dim sum_A(Π_k T(x_k)) is at least m(dim V − 4ε) − 4b·dim V, and the mean of cost(sum_A, Π_k T(x_k)) is at most 8b·dim V + 10m·ε, with cost(f, U) = (dim U − dim f(U)) + (m·dim V − dim f(U)). In the roadmap's Lean file the map sum_A is `zeroOneMap`, the hypothesis on T is `SemistableAt`, the cost is `cost`, and the two bounds are `expected_rank_zeroOneMap` and `expected_cost_zeroOneMap`, with the means written as sums over all pairs (A, x) divided by their number.

*Proof route.* (a) Z = ⊥ gives ε ≥ 0 and Z = ⊤ the upper bound; dim(T ⊓ Z) + dim(T ⊔ Z) = dim T + dim Z. (b) 2.5(a) with r(i, j) = avg_A avg_x prof(fan(A, T∘x, j), i), Δ = dim V and η = 2ε. Then r ≥ 0; fan grows with n and is the whole join from n = 2m on, so r(m, j) ≤ r(m, 2m) by 2.6(a); the increments lie in [0, dim V] by 2.6(a). The step: average 2.6(c) over A, using that A ↦ A⟨i, j⟩ is a bijection of the matrices, and over x. Its left side is avg_x dim(T(x_j) ⊔ Z(x)), where Z(x) = slab(fan(A, T∘x, j), i) does not depend on x_j; resampling x_j (an internal bijection of the hands, HyperfiniteLengthCategoriesPartII §4.12) and (a) give at least dim V/2 − 2ε + avg_x dim Z(x)/2, and dim Z(x) is the increment of 2.6(a). Finally r(m, 2m) is the left side of (b), by 2.6(a). (c) avg dim Π_k T(x_k) = 2M·avg dim T ≤ 2M(dim V/2 + ε) and dim Tgt = M·dim V (HyperfiniteLengthCategoriesPartIII §4.17); with (b), the mean cost is at most 2M(dim V/2 + ε) + M·dim V − 2(M(dim V − 4ε) − 4B·dim V) = 8B·dim V + 10M·ε. (d) The routes of 2.6, (a), (b) and (c) with finite uniform averages, 2.5(b) at K = ℝ, the modular law of dimension (Mathlib `Submodule.finrank_sup_add_finrank_inf_eq`), rank–nullity (`LinearMap.finrank_range_add_finrank_ker`), the leakage identity dim f(a) − dim(f(a) ⊓ c) = dim a − dim(a ⊓ f⁻¹c) that these give for linear maps, and dim of a product (`Module.finrank_pi_fintype`).

*Needs:* §§2.5 and 2.6; HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategories 4.10; HyperfiniteLengthCategories 4.11; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartIII 2.7; HyperfiniteLengthCategoriesPartIII 3.9; HyperfiniteLengthCategoriesPartIII 4.17; Mathlib `Submodule.finrank_sup_add_finrank_inf_eq`, `LinearMap.finrank_range_add_finrank_ker`, `Module.finrank_pi_fintype`, `Submodule.pi`.

**Checks.**

- *Degenerate families.* The constant family T ≡ ⊤ has avg dim(T ⊓ ⊤) = dim V, so it is semistable exactly at ε ≥ dim V/2, where the bound of (b) is at most M(dim V − 2·dim V) − 4B·dim V = −(M + 4B)·dim V, negative when dim V > 0 (−72 at dim V = 2 and b = 4) and 0 at dim V = 0; the constant family T ≡ ⊥ fails the mass condition unless ε ≥ dim V/2. For dim V = 0 both sides of (d) are 0 or negative: the mean dimension is 0 ≥ −4mε, as ε ≥ 0.
- *Two axes: the loss is of order b.* Let V = k² and T uniform on the two coordinate lines; it is semistable at ε = 0, the mean of dim(T ⊓ Z) being 0, 1/2, 0 and 1 for Z = 0, a coordinate line, another line and V. If S₁ and S₂ are the columns k with x_k on the first and on the second axis, sum_A(Π_k T(x_k)) is the direct sum of the spans of the restricted columns in each coordinate, of dimension at most min(m, |S₁|) + min(m, |S₂|) = 2m − ||S₁| − m|, with |S₁| binomial with parameters 2m and 1/2. Its mean is at most 2m − m·C(2m, m)/4^m: 37.49 at b = 4 (m = 20), against the lower bound 2m − 8b = 8 of (d). The deficit m·C(2m, m)/4^m is 2.51 at b = 4 and 9.30 at b = 16, close to √(m/π) ≈ b/√π, so the term 4b·dim V cannot be replaced by one of smaller order in b.

Comparison: the classification is the collection's own. Tau Ceti's `TauCeti.RankDegree.Semistable` (Order/HarderNarasimhan/Basic.lean) is semistability for a strictly monotone modular rank with values in ℕ and a supermodular degree. For dim V > 0, deg(Z) = avg dim(T ⊓ Z) is supermodular (the modular law and monotonicity of dim) with deg(⊥) = 0, and by (a) T is semistable at 0 exactly when deg(⊤) = dim V/2 and deg(Z) ≤ dim Z/2 for all Z, that is, deg(Z)/dim Z ≤ 1/2 = deg(⊤)/dim V whenever ⊥ < Z (HyperfiniteLengthCategoriesPartIII §3.9): the condition Semistable ⊥ ⊤ for the rank dim, here with values in R_G, together with the value 1/2 of the slope deg(⊤)/dim V. The additive error ε is needed in 3.22(c), where complementary walls give semistability at a p-tiny multiple of dim V. When every T(ω) is ⊥ or ⊤, Π_k T(x_k) is the product of the factors V over the columns k with T(x_k) = ⊤, and (b) bounds below the expected dimension of its image under a random 0/1 matrix with m rows. RandomMatrices §10.1 treats least singular values of square random matrices with independent entries over ℝ and ℂ, by anti-concentration; it is not used here.

Status: T1; (d) written here, by the route of (a)–(c). Locator: OAI26lib, DI/Rank.lean (fresh, ravg_fresh, ravg_coord, Stable, Stable.upper, Stable.nonneg, Stable.sup, probe, Stable.rank, Tilt.dim_goal, Tilt.count, cost, cost_nonneg, input_dim, Stable.cost_bound); proved in the collection's Lean development.

### 2.8 Leakage through a map into a sector object

For a map f : V → W and a sector s of V (HyperfiniteLengthCategoriesPartVI §4.14), feed(U) = down_s(f⁻¹(f(U))) ∈ Sub obj(s); feed is monotone and legal.

- (a) dim(U ⊓ ker f) ≤ cost(f, U), dim W − dim f(U) ≤ cost(f, U) and |dim U − dim W| ≤ cost(f, U).
- (b) D(feed A, feed B) ≤ D(A, B).
- (c) For A, B ≤ U: D(A, B) ≤ D(f(A), f(B)) + cost(f, U).
- (d) For A, B ≤ U, Y ≤ A ⊓ B and s.lo ≤ Y: D(A, B) ≤ D(feed A, feed B) + cost(f, U) + cost(f, Y ⊔ s.hi).

*Proof route.* (a) dim(U ⊓ ker f) + dim f(U) = dim U and dim f(U) ≤ dim W (HyperfiniteLengthCategoriesPartIII §3.12). (b) D(feed A, feed B) = D(up feed A, up feed B), up(down x) = (x ⊓ hi) ⊔ lo (HyperfiniteLengthCategoriesPartVI §4.14(a)), and ⊓ hi, ⊔ lo, preimages and images do not increase D. (c) dim(A ⊔ B) = dim((A ⊔ B) ⊓ ker f) + dim(f(A) ⊔ f(B)), dim f(B) ≤ dim B, and (a). (d) With N = f(Y ⊔ hi), P = f⁻¹f(A) and Q = f⁻¹f(B): D(f(A), f(B)) ≤ D(f(A), N ⊓ f(B)) = D(f(A), N) + D(f(A) ⊓ N, f(B)); D(f(A), N) ≤ dim W − dim N ≤ cost(f, Y ⊔ hi); f(A) ⊓ N = f((Y ⊔ hi) ⊓ P), so D(f(A) ⊓ N, f(B)) = D(Y ⊔ (hi ⊓ P), Q) by the modular law, as Y ≤ P; this is at most D(hi ⊓ P, Q), as Y ≤ Q, at most D(hi ⊓ P, up feed B), as up feed B ≤ Q since lo ≤ Y ≤ Q, and at most D(up feed A, up feed B); then (c).

*Needs:* §2.7; HyperfiniteLengthCategoriesPartIII 2.8; HyperfiniteLengthCategoriesPartIII 3.9; HyperfiniteLengthCategoriesPartIII 3.12; HyperfiniteLengthCategoriesPartIII 3.14; HyperfiniteLengthCategoriesPartVI 4.14.

**Checks.**

- *The identity map.* cost(id_V, U) = dim V − dim U, so (a) reads 0 ≤ dim V − dim U, dim V − dim U ≤ dim V − dim U and |dim U − dim V| ≤ dim V − dim U, all equalities or trivial.
- *The second cost in (d) is needed.* Let f = id on V of dimension 2, s = (⊥, ⊥), A = U = ⊤ and B = Y = ⊥. Then obj(s) = 0, so D(feed A, feed B) = 0, cost(f, U) = 0 and cost(f, Y ⊔ s.hi) = cost(id, ⊥) = 2, and (d) reads 2 ≤ 0 + 0 + 2, an equality; without its last term it would read 2 ≤ 0.

Status: T1. Locator: OAI26lib, DI/Send.lean (send, cost_bounds, leak_send, leak_image, leak_send_lower); proved in the collection's Lean development.

### 2.9 Carrying a sector family through a 0/1 map with small damage: codecs

Fix a tilt, an object V and Ω as in 2.7. Put Lot = bits × Ω and Draw = Lot × Ω. For families X₁, X₀ : Ω → Sub V, deal(X₁, X₀) : Draw → Sub V takes the value X₁(ω′) at ((1, ω), ω′) and X₀(ω) at ((0, ω), ω′). A *key* is an internal y : Col → Lot; the column k is a *source* of y if the bit of y_k is 1, ω_k denotes the Ω-coordinate of y_k, count(y) ∈ R_G is the residue of the number of sources, and invert(y) changes every bit, so count(y) + count(invert y) = 2M. For families E, F : Ω → Sub V and a hand x, plug(y, E, F)(x) = Π_k (E(x_k) if k is a source of y, else F(ω_k)) ∈ Sub(Src). For legal families S, P of sectors of V indexed by Ω, damage(A, y, x) = cost(sum_A, plug(y, hi∘S, lo∘P)(x)) + cost(sum_A, plug(y, lo∘S, hi∘P)(x)).

A *codec* for (tilt, S, δ) consists of a sector out of Src, a legal map push sending a family X : Ω → Sub V and a hand x to push(X)(x) ∈ Sub obj(out), monotone in X and natural (push(X∘g)(x) = push(X)(x′) whenever g(x_k) = x′_k for every k), and n ∈ R_G with M ≤ n ≤ 2M, such that:

- |dim obj(out) − n·avg_ω dim obj(S(ω))| ≤ δ;
- avg_x D(push(X)(x), push(X′)(x)) ≤ n·avg_ω D(X(ω), X′(ω)) for all X, X′;
- n·avg_ω D(X(ω), X′(ω)) ≤ avg_x D(push(X)(x), push(X′)(x)) + δ whenever S(ω).lo ≤ X(ω), X′(ω) ≤ S(ω).hi for every ω.

The types of 0/1 matrices, keys, hands and hands of draws are testable.

- (a) If avg (dim X₁ + dim X₀)/2 ≥ dim V/2 − ε and avg (dim(X₁ ⊓ Z) + dim(X₀ ⊓ Z))/2 ≤ dim Z/2 + ε for every Z, then deal(X₁, X₀) is semistable at ε.
- (b) If deal(hi∘S, lo∘P) and deal(lo∘S, hi∘P) are semistable at ε, some A and y have count(y) ≥ M and avg_x damage(A, y, x) ≤ 4(8B·dim V + 10M·ε).
- (c) **Theorem.** Under the hypotheses of (b) there is a codec for (tilt, S, 4(8B·dim V + 10M·ε)).

*Proof route.* (a) Average over the bit. (b) A hand of draws is a pair (key, hand), and Π_k deal(X₁, X₀)(z_k) = plug(y, X₁, X₀)(x) for z_k = (y_k, x_k); so 2.7(c) for both deals gives avg_A avg_y avg_x damage ≤ 2β with β = 8B·dim V + 10M·ε. A legal function on a nonempty testable type attains its minimum (HyperfiniteLengthCategoriesPartII §3.8(e)), which is at most its average, so some A has avg_y d(y) ≤ 2β, with d(y) = avg_x damage(A, y, x) ≥ 0; invert is a bijection of the keys, so some y has d(y) + d(invert y) ≤ 4β, and y or invert(y) has count at least M. (c) out is (⊥, ⊥) at the sources and P(ω_k) at the other columns; push(X)(x) = feed(plug(y, X, lo∘P)(x)) for the map sum_A and the sector out; n = count(y). Upper bound: 2.8(b), and the D of two plugs averages to count(y)·avg_ω D(X(ω), X′(ω)). Lower bound: 2.8(d) with U = plug(y, hi∘S, lo∘P)(x) and Y = plug(y, lo∘S, lo∘P)(x); out.lo ≤ Y and Y ⊔ out.hi = plug(y, lo∘S, hi∘P)(x), so the two costs sum to the damage. Size: dim obj(out) − D(plug(y, hi∘S, lo∘P)(x), plug(y, lo∘S, lo∘P)(x)) = dim plug(y, lo∘S, hi∘P)(x) − dim plug(y, hi∘S, lo∘P)(x), each within its cost of dim Tgt (2.8(a)).

*Needs:* §§2.7 and 2.8; HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategories 4.10; HyperfiniteLengthCategories 4.11; HyperfiniteLengthCategoriesPartII 3.8; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartIII 4.17; HyperfiniteLengthCategoriesPartVI 4.14.

**Checks.**

- *Inverting a key.* If y has c sources among the 2m columns, invert(y) has 2m − c, so count(y) + count(invert y) = 2M and one of the two counts is at least M, the lower end of the range of n.
- *A deal of one family.* For X₁ = X₀ = T, deal(T, T)(((β, ω), ω′)) is T(ω′) or T(ω), and both coordinates are uniform; so deal(T, T) has the averages of T and is semistable at ε exactly when T is, as (a) gives in one direction.

Comparison: OAI26TSF §13.2.7 (from p. 371) transports cuts through maps H/L ← D → O^(m/b); the library feeds cuts through sum_A into one sector, the pad, by feed = down∘f⁻¹∘f.

Status: T1. Locator: OAI26lib, DI/Fix.lean (deal, stable_deal, joinDeal, damage, copies, freeze); DI/Codec.lean (Codec, pad, encode, codec); proved in the collection's Lean development.

### Examples

The linear profile r(i, j) = iΔ; the second row of V^2 for dim V = 1, with prof(X, i) = 0, 0, 1; the two coordinate axes of k², semistable at 0, with mean image dimension at most 37.49 at b = 4; the identity map and the empty sector in 2.8(d); a key and its inversion.

### Dependencies

- 2.5 uses HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategories 4.10; HyperfiniteLengthCategories 4.11; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartII 2.7; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartII 4.13; Mathlib `Finset.sum_range_sub`.
- 2.6 uses 2.5; HyperfiniteLengthCategoriesPartIII 2.7; HyperfiniteLengthCategoriesPartIII 2.8; HyperfiniteLengthCategoriesPartIII 3.9; HyperfiniteLengthCategoriesPartIII 3.12; HyperfiniteLengthCategoriesPartIII 4.15; HyperfiniteLengthCategoriesPartIII 4.16; HyperfiniteLengthCategoriesPartIII 4.17.
- 2.7 uses 2.5 and 2.6; HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategories 4.10; HyperfiniteLengthCategories 4.11; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartIII 2.7; HyperfiniteLengthCategoriesPartIII 3.9; HyperfiniteLengthCategoriesPartIII 4.17; Mathlib `Submodule.finrank_sup_add_finrank_inf_eq`, `LinearMap.finrank_range_add_finrank_ker`, `Module.finrank_pi_fintype`, `Submodule.pi`.
- 2.8 uses 2.7; HyperfiniteLengthCategoriesPartIII 2.8; HyperfiniteLengthCategoriesPartIII 3.9; HyperfiniteLengthCategoriesPartIII 3.12; HyperfiniteLengthCategoriesPartIII 3.14; HyperfiniteLengthCategoriesPartVI 4.14.
- 2.9 uses 2.7 and 2.8; HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategories 4.10; HyperfiniteLengthCategories 4.11; HyperfiniteLengthCategoriesPartII 3.8; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartIII 4.17; HyperfiniteLengthCategoriesPartVI 4.14.

## Layer 3: Ensembles of flags: nearness, calibration, walls and transport

This layer is a calculus for families of flags over an ensemble of objects, measured by means normalised by the mass of the ensemble. Nearness at a precision p and mildness give a pseudometric calculus that survives p-moderately many steps; the cuts modulo p-tiny leakage form a modular lattice, the wall; calibrated systems isolate the rays along which the pairing is additive up to p-tiny errors; integral rays decompose into centred step curves, whose pairings are dimensions of meets of cuts; waves are the beams of integral rays with bounded scores. Cables, glasses, trays and projectors transport rays between ensembles, possibly at two scales, and families keyed by a menu are invariant under scripted words.

### 3.10 Ensembles, cuts and rays; statistics; nearness and mildness

An *ensemble* E over C is an internally finite, testable, nonempty type Ω with a legal family of objects V(ω) of C and mass(E) = avg_ω dim V(ω) > 0; for legal f : Ω → R_G, mean(f) = avg f/mass(E). Its *cuts* are the legal families a(ω) ∈ Sub V(ω), a bounded modular lattice pointwise. Its *rays* are the legal families X(ω) of flags on V(ω), a lattice pointwise, with 0, X + Y, cut(X, t) = (X(ω)_t) for t ∈ ℝˢ, const_a, scale(X, a) and shift(X, a) for G-moderate a, bit(a) = (1_(a(ω))) for a cut a, and bend(X, f) = (rescore(X(ω), f)) for a *curve* f, a legal monotone map ℝˢ → ℝˢ sending G-moderate elements to G-moderate elements; flip(f)(x) = −f(−x). The statistics are dim a = mean dim a(ω), so that dim ⊤ = 1; leak(a, b) = mean D(a(ω), b(ω)); d2(X, Y) = mean d(X(ω), Y(ω))²; pair, over and tr likewise; energy X = pair(X, X); and tail2(X, Y, a) = mean tail(X(ω), Y(ω), a)² for a ∈ R_G. X and Y are *near* (at p), X ≈ Y, if d2(X, Y) is p-tiny; X is *mild* if energy X is p-moderate. Laws that hold for each ω, or in the joint frame of two flags (HyperfiniteLengthCategoriesPartIV §3.9), pass to means, which are linear and monotone; such laws are called pointwise below.

*Needs:* HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategories 4.10; HyperfiniteLengthCategories 4.11; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartIV 1.2; HyperfiniteLengthCategoriesPartIV 1.3; HyperfiniteLengthCategoriesPartIV 1.4; HyperfiniteLengthCategoriesPartIV 2.7; HyperfiniteLengthCategoriesPartIV 3.9; HyperfiniteLengthCategoriesPartIV 3.10; HyperfiniteLengthCategoriesPartVI 2.7; HyperfiniteLengthCategoriesPartVI 3.10; HyperfiniteLengthCategoriesPartVI 4.13.

**Checks.**

- *Means are normalised by the mass, not by the number of samples.* Let Ω = {ω₁, ω₂} with dim V(ω₁) = 1 and dim V(ω₂) = 3, so mass(E) = 2, and let a be ⊤ at ω₁ and ⊥ at ω₂. Then dim a = (1/2)/2 = 1/4, the share of the total dimension that a holds; the mean of the normalised dimensions dim a(ω)/dim V(ω) would give 1/2.
- *dim ⊤ = 1 for every ensemble.* mean dim V(ω) = mass(E)/mass(E).

Status: definitions. Locator: OAI26lib, LB/Base.lean (Lab, mass, mean, Stat); LB/Ray.lean (Cut, Ray, bit, Curve, const, cut, bend, scale, shift, d2, pair, over, tr, tail2, energy, dim, leak); LB/Bend.lean (flip); LB/Metric.lean (Near, Mild).

### 3.11 Metric laws, nearness and chains of rays

For rays X, Y, Z, W:

- (a) pair is symmetric, pair(X, 0) = 0, pair(X, Z) + pair(Y, Z) ≤ pair(X + Y, Z), pair(X + Y, Y) = pair(X, Y) + energy Y and d2(X, X + Y) = energy Y; d2 = energy X + energy Y − 2pair(X, Y) ≥ 0; energy(X + Y) = energy X + energy Y + 2pair(X, Y); X + Y = Y + X and X + 0 = X; tr is additive; scale(·, a) is additive and multiplies pair by max(res a, 0), and d2 and energy by its square.
- (b) (pair(X, Z) + pair(Y, W) − pair(X, W) − pair(Y, Z))² ≤ d2(X, Y)·d2(Z, W); so (pair(X, Z) − pair(Y, Z))² ≤ d2(X, Y)·energy Z, pair(X, Y)² ≤ energy X·energy Y, (tr X)² ≤ energy X and (tr X − tr Y)² ≤ d2(X, Y).
- (c) d2(X, Z) ≤ 2(d2(X, Y) + d2(Y, Z)); d2(X + Z, Y + W) ≤ 2(d2(X, Y) + d2(Z, W)); d2(X + Y, Z) ≤ d2(Z, X) + energy Y + 2(pair(X, Y) − pair(Z, Y)).
- (d) ≈ is an equivalence relation, kept by + and by scale(·, a) with res a p-moderate, and ≈ at p implies ≈ at every p-moderate q; mild rays are closed under +, such scales and ≈; near mild rays have =ₐ pairs, energies and d2; near rays have =ₐ traces.
- (e) chord(X, Y) = √d2(X, Y) satisfies the triangle inequality and chord(X + Z, Y + Z) ≤ chord(X, Y). If [n] is G-small with res n p-moderate, f, g : ℕˢ → rays are legal, f(0) ≈ g(0), and each i < n has some ray A_i with f(i + 1) ≈ f(i) + A_i and g(i + 1) ≈ g(i) + A_i, then f(n) ≈ g(n).
- (f) *The chain lemma.* If f : ℕˢ → rays is legal, n is p-moderate and f(i) ≈ f(i + 1) for every i < n, then f(0) ≈ f(n). No mildness is assumed.
- (g) tail2 ≥ 0; tail2(X + Y, X, res a) = tail2(Y, 0, res a) for G-moderate a; (tail2(X, Y, a) − tail2(Z, W, a))² ≤ 2(tail2(X, Y, a) + tail2(Z, W, a))·2(d2(X, Z) + d2(Y, W)). So X ≈ Z, Y ≈ W and tail2(Z, W, a) p-moderate give tail2(X, Y, a) =ₐ tail2(Z, W, a), and X ≈ Y + Z with tail2(Z, 0, res a) p-moderate gives tail2(X, Y, res a) =ₐ tail2(Z, 0, res a).

*Proof route.* (a) Pointwise (HyperfiniteLengthCategoriesPartIV §§3.10–3.11, HyperfiniteLengthCategoriesPartVI §§3.10 and 4.13(a)); in the joint frame, (x + y)y = xy + y² and (x − (x + y))² = y². (b) Pointwise the four-point estimate (HyperfiniteLengthCategoriesPartVI §4.13(a)) gives 2t·(·) ≤ t²d(X, Y)² + d(Z, W)² for every t ∈ R_G; averaged, 2tA ≤ t²B + C for all t, so A² ≤ BC (Mathlib `discrim_le_zero`); the trace bounds from 2tx ≤ t²x² + 1 at the atoms of a frame. (c) The triangle inequality of d, (u + v)² ≤ 2u² + 2v², and (a). (d) (b) and (c); x ≺_p 1 and q ≼_p 1 give x ≺_q 1 (HyperfiniteLengthCategoriesPartII §1.1(b)). (e) (b) at (X, Y, Y, Z) gives the triangle inequality; d(X + Z, Y + Z) ≤ d(X, Y) pointwise (HyperfiniteLengthCategoriesPartVI §4.13(a) at W = Z, as d(Z, Z) = 0); so chord(f(i + 1), g(i + 1)) ≤ chord(f(i), g(i)) plus two p-tiny terms, summed over i < n by telescoping (HyperfiniteLengthCategoriesPartII §4.13). (f) With d = d2(f(0), f(n)) and c(i) = (pair(f(i), f(n)) − pair(f(i), f(0)))/(1 + d), (b) gives (c(i + 1) − c(i))² ≤ d2(f(i), f(i + 1))·d/(1 + d)² ≤ d2(f(i), f(i + 1))/4, so c(n) − c(0) = d/(1 + d) is a residue sum of n p-tiny terms, hence p-tiny (HyperfiniteLengthCategoriesPartII §§4.12–4.13), and so is d. (g) Pointwise |tail(X, Y, a) − tail(Z, W, a)| ≤ d(X, Z) + d(Y, W) (HyperfiniteLengthCategoriesPartVI §2.7(c)), so 2t(u² − v²) ≤ 2t²(u² + v²) + 2(d(X, Z)² + d(Y, W)²) for all t; then A² ≤ 2(2T + |A|)·(p-tiny) with T p-moderate.

*Needs:* §3.10; HyperfiniteLengthCategoriesPartII 1.1; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartII 4.13; HyperfiniteLengthCategoriesPartIV 3.9; HyperfiniteLengthCategoriesPartIV 3.10; HyperfiniteLengthCategoriesPartIV 3.11; HyperfiniteLengthCategoriesPartVI 2.7; HyperfiniteLengthCategoriesPartVI 3.10; HyperfiniteLengthCategoriesPartVI 4.13; Mathlib `discrim_le_zero`.

**Checks.**

- *The pairing is superadditive, not additive.* On the ensemble with one sample and an object V of dimension 2 (mass 2), let ℓ₁, ℓ₂, ℓ₃ be subobjects of dimension 1 with pairwise meets ⊥ and pairwise joins ⊤, and X = bit(ℓ₁), Y = bit(ℓ₂), Z = bit(ℓ₃). Then X + Y = const_1, and pair(X, Z) + pair(Y, Z) = 0 + 0 < 1/2 = pair(X + Y, Z), the normalised values of HyperfiniteLengthCategoriesPartVI §4.13, Checks.
- *The trace bound of (b), attained and strict.* For X = const_c (c G-moderate) on any ensemble, tr X = res c and energy X = (res c)², so (tr X)² = energy X. For X = bit(ℓ₁) on the one-sample ensemble above, tr X = dim ℓ₁/2 = 1/2 and energy X = 1/2, so (tr X)² = 1/4 < 1/2.

Status: T1. Locator: OAI26lib, LB/Metric.lean (cs_of_quad, pair_super, d2_formula, triangle, add_d2, tr_diff, the Near and Mild laws, scale_pair); LB/Chord.lean; LB/Tail.lean; LB/Bay.lean (add_length); LK/Activate.lean (Ray.chain); proved in the collection's Lean development.

### 3.12 Cuts modulo p-tiny leakage: the wall; ports in a modular lattice

A cut a is *below* a cut b (at p) if leak(a, b) is p-tiny. This is a preorder containing ≤ and compatible with ⊓ and ⊔, since leak(a, c) ≤ leak(a, b) + leak(b, c) and leak(a ⊓ b, c ⊓ d), leak(a ⊔ b, c ⊔ d) ≤ leak(a, c) + leak(b, d). Wall(E, p) is the quotient of the cuts by "below both ways", ordered by below, and wall : cuts → Wall(E, p) the quotient map. rd(a, b) = leak(a, b) + leak(b, a) is the rank distance of dim. For elements of a lattice, Ports(c, a, b) means c ≤ (c ⊓ a) ⊔ (c ⊓ b).

- (a) Wall(E, p) is a bounded modular lattice, and wall preserves ⊓, ⊔, ⊥ and ⊤. If wall a ≤ wall b, then dim a ≤ₐ dim b, and wall a = wall b holds exactly when dim a =ₐ dim b. wall a = ⊥ exactly when dim a =ₐ 0, and wall a = ⊤ exactly when dim a =ₐ 1. rd(a, b) is p-tiny exactly when wall a = wall b, and rd is subadditive under ⊓ and ⊔: rd(a ⊓ b, c ⊓ d) and rd(a ⊔ b, c ⊔ d) are at most rd(a, c) + rd(b, d).
- (b) If wall a and wall b are complements, dim a + dim b =ₐ 1; if they are disjoint, Ports(wall c, wall a, wall b) holds exactly when dim(c ⊓ a) + dim(c ⊓ b) =ₐ dim c.
- (c) In a lattice, Ports(x, a, b) gives Ports(x, b, a) and x ⊔ b = (x ⊓ a) ⊔ b, and Ports(x, a, b) with Ports(y, a, b) gives Ports(x ⊔ y, a, b). In a bounded modular lattice with a and b complements: (x ⊔ b) ⊓ a = x for x ≤ a; and if Ports(x, a, b) and Ports(y, a, b), then (x ⊔ b) ⊓ a = x ⊓ a, (x ⊔ y) ⊓ a = (x ⊓ a) ⊔ (y ⊓ a), (x ⊓ y) ⊔ a = (x ⊔ a) ⊓ (y ⊔ a) and Ports(x ⊓ y, a, b).

*Proof route.* (a) The cuts form a bounded modular lattice pointwise, dim is an isotone valuation on it with values in R_G (the modular law of HyperfiniteLengthCategoriesPartIII §2.7, averaged), its relative rank is leak (HyperfiniteLengthCategoriesPartIII §2.8), and the p-tiny elements form a convex subgroup of R_G (HyperfiniteLengthCategoriesPartII §1.1(b)). So Wall(E, p) is the quotient of ExtractionOfGaussianFlagsPartIV §0.21 for that valuation and that subgroup: clause (ii) there gives the lattice, the homomorphism, the order criterion and the criterion for equal walls, rd(a, b) = dim(a ⊔ b) − dim(a ⊓ b) being p-tiny; clause (iii) gives modularity, there by ContinuousRankLatticesAndFiltrationsPartIII §3.2 and ContinuousRankLatticesAndFiltrationsPartIII §3.1(a), read by HyperfiniteLengthCategoriesPartIII §0.21 for the strictly increasing valuation of the quotient. dim a ≤ dim b + leak(a, b), and if wall a ≤ wall b and dim b ≤ₐ dim a, then leak(b, a) = dim b − dim(a ⊓ b) = dim b − dim a + leak(a, b) ≤ₐ leak(a, b) is p-tiny. The subadditivity of rd is the sorting inequality ContinuousRankLatticesAndFiltrationsPartIII §2.2(e), read with values in R_G by HyperfiniteLengthCategoriesPartIII §0.21. (b) dim(a ⊓ b) + dim(a ⊔ b) = dim a + dim b, with (a); and dim((c ⊓ a) ⊔ (c ⊓ b)) = dim(c ⊓ a) + dim(c ⊓ b) − dim(c ⊓ a ⊓ b). (c) ((x ⊓ a) ⊔ b) ⊓ a = (x ⊓ a) ⊔ (b ⊓ a) by the modular law (Mathlib `sup_inf_assoc_of_le`); for z = x ⊓ y, (z ⊔ b) ⊓ a ≤ z and z ≤ (b ⊔ a) ⊓ (z ⊔ b) = b ⊔ ((z ⊔ b) ⊓ a) ≤ b ⊔ (z ⊓ a), so z = (z ⊓ a) ⊔ (b ⊓ z).

*Needs:* §3.10; ExtractionOfGaussianFlagsPartIV §0.21; ContinuousRankLatticesAndFiltrationsPartIII §2.1; ContinuousRankLatticesAndFiltrationsPartIII §2.2; ContinuousRankLatticesAndFiltrationsPartIII §3.1; ContinuousRankLatticesAndFiltrationsPartIII §3.2; HyperfiniteLengthCategoriesPartII 1.1; HyperfiniteLengthCategoriesPartIII 0.21; HyperfiniteLengthCategoriesPartIII 2.7; HyperfiniteLengthCategoriesPartIII 2.8; Mathlib `IsModularLattice`, `IsCompl`, `sup_inf_assoc_of_le`.

**Checks.**

- *Equal dimensions are not equal walls.* On the one-sample ensemble with an object of dimension 2, two distinct lines ℓ₁, ℓ₂ have dim ℓ₁ = dim ℓ₂ = 1/2 but leak(ℓ₁, ℓ₂) = 1/2, which is not p-tiny, so wall ℓ₁ ≠ wall ℓ₂: the dimension criterion of (a) needs the hypothesis wall a ≤ wall b.
- *The ports hypothesis is needed in (c).* In the subspaces of k² with three lines, a = ℓ₁ and b = ℓ₂ are complements and x = ℓ₃ fails Ports(x, a, b), as (x ⊓ a) ⊔ (x ⊓ b) = ⊥. There (x ⊔ b) ⊓ a = ⊤ ⊓ ℓ₁ = ℓ₁, while x ⊓ a = ⊥.
- *Below is a preorder, not an order.* a ≤ b gives leak(a, b) = 0, so a is below b; for b = ⊤ and a cut a with dim a =ₐ 1, ⊤ is also below a, so wall a = ⊤ although a ≠ ⊤ when dim a < 1.

Comparison: ContinuousRankLatticesAndFiltrationsPartIII §3.3(a)–(c) states this quotient for real values and the subgroup 0, with its §3.1(a) for equal walls and its §3.2 for modularity; its form for values in a linearly ordered abelian group modulo a convex subgroup is ExtractionOfGaussianFlagsPartIV §0.21, and (a) is the case Λ = R_G, N = the p-tiny elements, val = dim. ExtractionOfGaussianFlagsPartIV §4.12(a) is another case of that section: the cut arrays of one fixed object over a testable index type, with mean leakage small against a normaliser m; (a) here is the case of an ensemble, whose objects vary with the sample, with leakage normalised by the mass of the ensemble. rd is the rank distance of this valuation and leak its relative rank (ContinuousRankLatticesAndFiltrationsPartIII §§2.1 and 2.2(a), read in R_G by HyperfiniteLengthCategoriesPartIII §0.21). (c) is elementary lattice theory, proved here.

Status: T1. Locator: OAI26lib, LB/Wall.lean (Below, Wall, wall, the Lattice, BoundedOrder and IsModularLattice instances, wall_le, wall_dim_le, wall_eq_iff, wall_eq_bot, wall_eq_top); LB/Bits.lean; LB/Parse.lean (Ports.symm, Ports.sup, Ports.sup_eq, Ports.cancel, Ports.inf_eq, Ports.sup_inf, Ports.inf_sup, Ports.inf); LB/Projector.lean (Cut.gap, Cut.gap_nonneg, Cut.gap_inf, Cut.gap_sup, Cut.gap_wall); proved in the collection's Lean development.

### 3.13 Opposed pairs, calibrated systems and beams

Rays X and X′ are *opposed* if both are mild and X + X′ ≈ 0; a ray Z *splits along* (X, X′) if pair(Z, X) + pair(Z, X′) =ₐ 0. A *calibrated system* F at p is a symmetric relation seed on rays such that seed(x, y) implies that x is mild, and seed(x, x′) and seed(y, y′) imply that x splits along (y, y′). A ray Z is *calibrated* if it is mild and splits along every seed pair; (X, X′) is a *beam* if X and X′ are calibrated and every calibrated Z splits along (X, X′); X *spans* if it has a beam partner.

- (a) For opposed (X, X′) and mild Z, pair(Z, X) + pair(Z, X′) ≤ₐ 0. Sums of mild rays splitting along (X, X′) split along it; X splits along (X, X′) and energy X =ₐ energy X′; for mild Y and Z splitting along (X, X′), (Y + X) + X′ ≈ Y and pair(Y + X, Z) =ₐ pair(Y, Z) + pair(X, Z). Mild X and X′ that both split along (X, X′) are opposed.
- (b) Seeds are calibrated and seed pairs are beams; beams are symmetric and opposed. Calibration, beams and spans contain 0 and are kept by ≈, by + ((X + Y, X′ + Y′) for beams) and by scale(·, a) with res a p-moderate. Calibrated X and Y with pair(X, Z) =ₐ pair(Y, Z) for every calibrated Z are near; for beams (X, X′) and (Y, Y′) with X ≈ Y, X′ ≈ Y′; for spanning X and calibrated Y and Z, pair(Y + X, Z) =ₐ pair(Y, Z) + pair(X, Z); for calibrated X and a beam (Y, Y′), d2(X, Y) =ₐ energy(X + Y′).

*Proof route.* (a) pair(Z, X) + pair(Z, X′) ≤ pair(Z, X + X′) =ₐ 0 (3.11(a), (d)); superadditivity for sums; pair(X′ + X, X) = pair(X′, X) + energy X =ₐ 0. By 3.11(c), d2((Y + X) + X′, Y) ≤ energy X + energy X′ + 2pair(Y + X, X′) − 2pair(Y, X′), which is ≤ₐ energy X′ − energy X − 2(pair(Y, X) + pair(Y, X′)) =ₐ 0, as pair(Y + X, X′) ≤ₐ −pair(Y + X, X) = −pair(Y, X) − energy X; pair(Y + X, Z) + pair(X′, Z) ≤ pair((Y + X) + X′, Z) =ₐ pair(Y, Z); and energy(X + X′) = (energy X + pair(X, X′)) + (energy X′ + pair(X′, X)). (b) (a); pair(X′, g) =ₐ −pair(X, g) =ₐ −pair(Y, g) =ₐ pair(Y′, g); energy Y =ₐ energy Y′ and −pair(X, Y) =ₐ pair(X, Y′).

*Needs:* §3.11.

**Checks.**

- *The empty system.* With no seed pairs, every mild ray is calibrated, and (X, X′) is a beam exactly when X and X′ are mild and every mild ray splits along (X, X′); by the last clause of (a) such a pair is opposed. (0, 0) is a beam of every system.
- *Opposed constants.* const_c and const_(−c), for G-moderate c with res c p-moderate, are opposed on every ensemble: their energies are (res c)², and their sum is 0; and every mild Z splits along them, pair(Z, const_c) + pair(Z, const_(−c)) = res(c)·tr Z − res(c)·tr Z = 0, by the identity π(X, const_a) = a·tr X of HyperfiniteLengthCategoriesPartVI §2.5(c), which this Check alone uses (the statements of 3.13 rest on 3.11 only).

Comparison: ContinuousRankLatticesAndFiltrationsPartII §4.5 treats opposite pairs x ⊞ x′ = 0 and their cancellation sets {z : ⟨z, x⟩ + ⟨z, x′⟩ = 0} in a CAT(0) space with a cone structure; (a) is a version up to p-tiny errors, not an instance, rays being pseudometric with values in R_G, + on flags not associative and nearness external. OAI26TSF §13.2.6 (from p. 365) with Definition 13.14 (p. 367) makes the pairing additive in each argument by polarization, with labels that are legal families of pairwise orthogonal idempotents summing to the identity and may commute; the library uses calibrated systems, waves and literal bits (3.13–3.16), and no idempotents.

Status: T1. Locator: OAI26lib, LB/Bay.lean (Opp, Splits, Bay, Cal, Beam, Span and their laws); LB/Slice.lean (Beam.d2); proved in the collection's Lean development.

### 3.14 Rescoring rays by curves; whole rays

A curve f is *gentle* (at p) with slope d ∈ ℝˢ if f(y) − f(x) ≤ d(y − x) for x ≤ y and d and f(0) are p-moderate; *tame* if f maps p-moderate x to p-moderate f(x); and *whole* if it maps ℤˢ to ℤˢ. A ray X is *integral* if every X(ω) is (HyperfiniteLengthCategoriesPartVI §4.12), *lies in the box r* ∈ ℤˢ if every X(ω) is on [−r, r], and is *whole* if it lies in a box r with 0 ≤ r p-moderate.

- (a) For gentle f with slope d: d ≥ 0; flip(f) and rest(x) = dx − f(x) are gentle with slope d; pair(bend(X, f), Z) + pair(bend(X, rest), Z) = res(d)·pair(X, Z), and likewise with flips; bend(·, f) keeps ≈ and mildness, sends opposed (X, X′) to opposed (bend(X, f), bend(X′, flip f)), keeps splitting on either side, and keeps calibration, beams (the partner bent by flip f) and spans.
- (b) Boxes add; 0 lies in the box 0; whole rays are integral and mild (energy at most res(r)²), closed under +, and lie, two at a time, in a common box.
- (c) For tame f and whole X, Y, some gentle g has bend(X, f) = bend(X, g), bend(Y, f) = bend(Y, g) and bend(Y, flip f) = bend(Y, flip g); so for tame f, bend keeps ≈ of whole rays and calibration, beams and spans of whole rays; tame whole curves keep integral and whole rays; flip(f) is tame and whole when f is.

*Proof route.* (a) Pointwise: f(x) + rest(x) = dx; (f(x) − f(y))² ≤ d²(x − y)²; energy(bend(X, f)) ≤ 2(res(d)²·energy X + res(f(0))²); (f(x) − f(−y))² ≤ d²(x + y)²; for splitting, the bent pairs for f and rest sum to res(d) times a p-tiny element, each ≤ₐ 0 by 3.13(a). (b) HyperfiniteLengthCategoriesPartVI §4.12(b), (d). (c) With both rays in a box r, b = ⌊|f(r)| + |f(−r)|⌋ + 1 bounds |f| on [−r, r]; u = max(−b, min(f, b)) and g(x) = min(u(⌊x⌋ + 1), u(⌊x⌋) + 2b(x − ⌊x⌋)) is monotone with slope 2b (|u| ≤ b) and equals f at the hyperintegers of [−r, r], the only scores of the rays (HyperfiniteLengthCategoriesPartIV §1.4(c)).

*Needs:* §§3.11 and 3.13; HyperfiniteLengthCategoriesPartIV 1.4; HyperfiniteLengthCategoriesPartVI 4.12.

**Checks.**

- *The complementary curve.* For f the identity (gentle with slope 1), rest = 0, and (a) reads pair(X, Z) + 0 = pair(X, Z). For f(x) = 2x, gentle with slope 2, rest(x) = 2x − 2x = 0 as well, bend(X, rest) = 0, and (a) reads pair(bend(X, f), Z) = 2pair(X, Z), the scaling law of 3.11(a) for scale(X, 2) = bend(X, f).
- *The gentle replacement at the integers.* For f(x) = x³ and r = 1: b = ⌊1 + 1⌋ + 1 = 3, u = f on [−1, 1], and g(0) = min(u(1), u(0) + 0) = 0, g(1/2) = min(1, 0 + 3) = 1, g(1) = u(1) = 1: g agrees with f at −1, 0, 1 and has slope at most 6, while f itself is gentle with no slope d, as (d + 1)³ − d³ = 3d² + 3d + 1 > d for every d ≥ 0.

Status: T1. Locator: OAI26lib, LB/Bend.lean (flip, Gentle, rest, bend laws); LB/Integer.lean (Integral, ZBox, Whole and their laws); LB/Horn.lean (the flip of a whole curve); proved in the collection's Lean development.

### 3.15 Integral rays as sums of unit steps; literal bits

A *reel* is r ∈ ℤˢ with r ≥ 0 p-moderate; its *edges* are [2r] (G-small, res 2r p-moderate) with edge points t_i = −r + i + 1. The *centred step curve* h_j is x ↦ 1/2 for x ≥ j and −1/2 otherwise. high(X, i) = wall cut(X, i) ∈ Wall(E, p). OppBits(X, X′) means that high(X, i) and high(X′, 1 − i) are complements for every i ∈ ℤˢ; SplitBits(Z, X, X′) means Ports(high(Z, j), high(X, i), high(X′, 1 − i)) for all i, j ∈ ℤˢ.

- (a) For X and Y in the box r: pair(X, Z) = Σ_i pair(bend(X, h_(t_i)), Z), the residue sum over the edges; over(X, Y) = Σ_i leak(cut(X, t_i), cut(Y, t_i)); pair(bend(X, h_i), bend(Y, h_j)) = dim(cut(X, i) ⊓ cut(Y, j)) − (dim cut(X, i) + dim cut(Y, j))/2 + 1/4; and for integral X, bend(X, flip(h_i)) = bend(X, h_(1−i)).
- (b) Opposed integral rays have OppBits. Under OppBits(X, X′), bend(Z, h_j) splits along (bend(X, h_i), bend(X′, h_(1−i))) exactly when Ports(high(Z, j), high(X, i), high(X′, 1 − i)). A beam (X, X′) of whole rays and a calibrated whole Z have SplitBits(Z, X, X′). OppBits(X, X′) and SplitBits(Z, X, X′) for whole rays make Z split along (X, X′).
- (c) Integral X ≈ Y have equal high(·, i); over(X, Y) − over(Y, X) = tr X − tr Y and over ≥ 0; for whole X and Y, high(X, ·) ≤ high(Y, ·) gives over(X, Y) =ₐ 0, and over(X, Y) =ₐ 0 =ₐ over(Y, X) gives X ≈ Y.

*Proof route.* (a) Telescoping (HyperfiniteLengthCategoriesPartII §4.13) along track_j(x) = min(x, c_j) + (r − c_j)/2 with c_j = min(r, max(−r, j)): track_r − track_(−r) is the identity on [−r, r], and track_(t_i) − track_(t_i − 1) = h_(t_i) at the integers; over through min(x, c_j) and max(x − y, 0) = #{m : y < m ≤ x}; the step pairing from (1[x ≥ i] − 1/2)(1[y ≥ j] − 1/2) in the joint frame. (b) At integer scores 1[x ≥ i, x′ ≥ 1 − i] + 1[x < i, x′ < 1 − i] ≤ (x + x′)², so the dimension of the meet and 1 minus the dimension of the join are at most energy(X + X′); (a) with 3.12(b); 3.14(c) for the step curves; the converse by (a) for both pairs, with the edges of X′ reversed ((2r)² p-tiny terms). (c) 1[x ≥ i > y] ≤ (x − y)² at integers; (a); (x − y)² ≤ 2r|x − y| on [−r, r].

*Needs:* §§3.12, 3.13 and 3.14; HyperfiniteLengthCategoriesPartII 4.13; HyperfiniteLengthCategoriesPartIV 1.4; HyperfiniteLengthCategoriesPartIV 2.7; HyperfiniteLengthCategoriesPartIV 3.9.

**Checks.**

- *Unit steps add up to the score.* For an integer x ∈ [−r, r], Σ_(i<2r) h_(t_i)(x) = #{j ∈ [−r + 1, r] : j ≤ x} − r = (x + r) − r = x; at r = 1 and x = 0 the two edge points are 0 and 1, with h_0(0) + h_1(0) = 1/2 − 1/2 = 0.
- *Every step ray has energy 1/4.* (a) at Y = X and j = i gives energy(bend(X, h_i)) = dim cut(X, i) − dim cut(X, i) + 1/4 = 1/4, as for a ray with scores ±1/2.
- *The flip identity needs integral scores.* For a G-moderate non-integer c with −i < c < 1 − i, bend(const_c, flip(h_i)) = const_(1/2) while bend(const_c, h_(1−i)) = const_(−1/2), at d2 = 1.

Status: T1. Locator: OAI26lib, LB/Reel.lean (Reel, Edge, mark, spin, track and the sum formulas); LB/Bits.lean (high, OppBits, SplitBits and their laws); proved in the collection's Lean development.

### 3.16 Scores, folds, Horn implications and waves

Let F be a calibrated system, and I a G-small type with res|I|ₕ p-moderate.

- (a) A *score* of X by a : I → rays is: each a_i spans, X is calibrated, pair(X, Z) =ₐ Σ_i pair(a_i, Z) for calibrated Z, and Σ_i pair(a_i, Z) ≤ₐ pair(X, Z) for mild Z. Scores of X by a and of X′ by b with beams (a_i, b_i) make (X, X′) a beam; scores of X and Y (in any two systems) by a and b with Σ_i pair(a_i, Z) =ₐ Σ_j pair(b_j, Z) for mild Z make X ≈ Y; calibrated a_i, mild X and Σ_i pair(a_i, Z) ≤ₐ pair(X, Z) for mild Z make X calibrated.
- (b) A *fold* of a : [n] → rays ([n] G-small with res n p-moderate) is a legal path : ℕˢ → rays with path(0) ≈ 0, path(i) mild for i ≤ n, and path(i + 1) ≈ path(i) + a_i for i < n. Then Σ_i pair(a_i, Z) ≤ₐ pair(path(n), Z) for mild Z; calibrated a_i make every path(j), j ≤ n, calibrated; spanning a_i give a score of path(j) by (a_i)_(i<j); and folds of a and b with beams (a_i, b_i) give beams (path(j), path′(j)).
- (c) Horn(X, Y, Z) means high(X, i) ⊓ high(Y, j) ≤ high(Z, i + j) for all i, j ∈ ℤˢ. For whole rays, X + Y ≈ Z gives Horn(X, Y, Z); and Horn(X, Y, Z) with X whole gives high(X + Y, t) ≤ high(Z, t) for every t ∈ ℤˢ.
- (d) A *wave* (X, X′) is a beam of whole rays. Waves contain (0, 0), are symmetric and closed under +, have OppBits(X, X′), and have SplitBits(X, Y, Y′) for waves (X, X′) and (Y, Y′). If high(X, i) ≤ high(Y, i) and high(X′, i) ≤ high(Y′, i) for all i, then X ≈ Y. For waves (X, X′), (Y, Y′) and (Z, Z′), X + Y ≈ Z holds exactly when Horn(X, Y, Z) and Horn(X′, Y′, Z′). For tame whole f, (bend(X, f), bend(X′, flip f)) is a wave.

*Proof route.* (a) Residue sums of |I|ₕ p-tiny terms are p-tiny; pair(X, X) =ₐ Σ_i pair(a_i, X) =ₐ Σ_j pair(b_j, X) ≤ₐ pair(Y, X), and symmetrically, in d2 = pair(X, X) + pair(Y, Y) − 2pair(X, Y); calibration by 3.13(a). (b) pair(path(i + 1), Z) − pair(path(i), Z) =ₐ pair(path(i) + a_i, Z) − pair(path(i), Z) ≥ pair(a_i, Z), with =ₐ for spanning a_i (3.13(b)); telescope (HyperfiniteLengthCategoriesPartII §4.13); for j < n mask a beyond j and use path(min(i, j)). (c) The cut of X + Y at i + j contains the meet (HyperfiniteLengthCategoriesPartIV §1.4(d)), with 3.15(c); cut(X + Y, t) = ⋁_(i ∈ ZSeg(−r, r)) cut(X, i) ⊓ cut(Y, t − i) (HyperfiniteLengthCategoriesPartVI §4.12(b)) and D(⋁U, W) ≤ Σ D(U_i, W) (HyperfiniteLengthCategoriesPartIII §4.17(e)). (d) 3.15(b)–(c); dim cut(Y, i) =ₐ 1 − dim cut(Y′, 1 − i) ≤ₐ 1 − dim cut(X′, 1 − i) =ₐ dim cut(X, i), with 3.12(a); for sums, (c) and 3.13(b) for the partners, and conversely the previous claim; 3.14(c) for the bends.

*Needs:* §§3.11, 3.12, 3.13, 3.14 and 3.15; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartII 4.13; HyperfiniteLengthCategoriesPartIII 4.17; HyperfiniteLengthCategoriesPartIV 1.4; HyperfiniteLengthCategoriesPartVI 4.12.

**Checks.**

- *Horn on constants.* On any ensemble, high(const_c, i) is ⊤ for i ≤ c and ⊥ for i > c (c an integer). Horn(const_1, const_2, const_3) holds, as i ≤ 1 and j ≤ 2 give i + j ≤ 3; Horn(const_1, const_2, const_2) fails at i = 1, j = 2, where ⊤ ⊓ ⊤ ≰ high(const_2, 3) = ⊥, consistently with (c), since const_1 + const_2 = const_3 is not near const_2.
- *The zero wave.* (0, 0) is a beam of whole rays (box 0), and 0 + 0 = 0 with Horn(0, 0, 0): high(0, i) = ⊤ for i ≤ 0, so high(0, i) ⊓ high(0, j) ≠ ⊥ forces i + j ≤ 0.

Status: T1. Locator: OAI26lib, LB/Fold.lean (Score, Fold and their laws); LB/Horn.lean (Horn, Wave and their laws); proved in the collection's Lean development.

### 3.17 Constant ensembles and pullbacks by internal permutations

For Ω as in 3.10 and an object V with dim V > 0, room(Ω, V) is the ensemble with V(ω) = V for every ω, of mass dim V. For an internal permutation g of Ω, pull(X, g)(ω) = X(g(ω)), for rays and for cuts. Then pull(X, 1) = X and pull(X, gh) = pull(pull(X, g), h); pull keeps dim, leak, d2, pair, energy, tr, wholeness, ≈ and equality of walls, and commutes with cut, bend, + and 0.

*Proof route.* avg is invariant under internal bijections (HyperfiniteLengthCategoriesPartII §4.12; internal permutations, HyperfiniteLengthCategoriesPartII §5.14(f)); the rest is pointwise.

*Needs:* §§3.10, 3.11, 3.12, 3.13, 3.14 and 3.15; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartII 5.14.

**Checks.**

- *The order of composition.* For Ω = {1, 2, 3}, g = (1 2) and h = (2 3), gh sends 1 to g(h(1)) = 2, so pull(X, gh)(1) = X(2) = pull(pull(X, g), h)(1); the other order gives pull(pull(X, h), g)(1) = X(h(g(1))) = X(3).

Status: T1. Locator: OAI26lib, LB/Room.lean (room, pull and its laws); LB/Projector.lean (wall_pull); proved in the collection's Lean development.

### 3.18 Relations between the cuts of two ensembles at two scales: cables, wires and twins

Let E and D be ensembles over C at G and over C′ at H. A *cable* from (E, p) to (D, q) with budget L ∈ ℝˢ consists of: val p ≼ 1 at val q and val q ≼ 1 at val p; a relation link from the cuts of E to the cuts of D with link(⊤, ⊤) and link(⊥, ⊥); 0 ≤ L with L p-moderate; link(a, u) implies val dim u ≤ₐ L·val dim a at val p; and links a ~ u, a′ ~ u′, b ~ v, b′ ~ v′, c ~ w with Go_p(a, a′, b, b′, c) give Go_q(u, u′, v, v′, w). Here Go_p(a, a′, b, b′, c) means that in Wall(E, p), wall a and wall a′ are complements, wall b and wall b′ are complements, Ports(wall a, wall b, wall b′) and wall a ⊓ wall b ≤ wall c. A *wire* X → X̂ is a ray X of E whole at p and a ray X̂ of D whole at q with link(cut(X, i), cut(X̂, i)) for all i ∈ ℤˢ; a *twin* (X, X′) → (X̂, X̂′) over F is a wave (X, X′) of F with wires X → X̂ and X′ → X̂′.

- (a) Links carry complements, ≤ and = of the walls of complemented cuts. For a twin (X, X′) → (X̂, X̂′), a wire Y → Ŷ and X ≈ Y: X̂ ≈ Ŷ at q. Twins (X, X′) → (X̂, X̂′) and (Y, Y′) → (Ŷ, Ŷ′) carry OppBits and SplitBits, giving OppBits(X̂, X̂′) and SplitBits(X̂, Ŷ, Ŷ′), and with a wire Z → Ẑ carry Horn(X, Y, Z) to Horn(X̂, Ŷ, Ẑ).
- (b) The images (X̂, X̂′) of the twins over F are the seeds of a calibrated system bay(P, F) on D at q, and are waves of it; twins over (X, X′), (Y, Y′), (Z, Z′) with X + Y ≈ Z give X̂ + Ŷ ≈ Ẑ. 0 → 0 is a wire; wires have common boxes; bending both ends by curves f at G and g at H with equal functions, f tame and whole, keeps wires and twins (the partners bent by the flips).

*Proof route.* (a) Go(a, a′, a, a′, c) holds when wall a ≤ wall c, and complements are the case c = ⊤; 3.15(c); Go_p(cut(X, i), cut(X′, 1 − i), cut(Y, j), cut(Y′, 1 − j), c) at the literal cuts, from OppBits and SplitBits of the waves (3.16(d)), with c = cut(X, i) for SplitBits and c = cut(Z, i + j) for Horn. (b) 3.15(b) and 3.16(d) in both directions; a rescored whole ray has its cut at t equal to the cut at the least integer i ∈ [−r, r] with t ≤ f(i) (at r + 1 if there is none), the same on both sides.

*Needs:* §§3.12, 3.13, 3.14, 3.15 and 3.16; HyperfiniteLengthCategoriesPartII 1.1.

**Checks.**

- *The identity cable.* For D = E, q = p and link(a, u) meaning wall a = wall u, the budget 1 works (val dim u =ₐ val dim a by 3.12(a)) and Go_p is carried to itself; every whole X gives a wire X → X.
- *The Horn clause needs a twin over Y.* On the one-sample ensemble with an object of dimension 2 and three lines ℓ₁, ℓ₂, ℓ₃ in it, with 1/2 not p-tiny, let D = E, q = p and link relate ⊤ to ⊤, ⊥ to ⊥, and ℓ₁ to ℓ₁ and to ℓ₂. Among the linked cuts only ⊤ and ⊥ have complementary walls, so Go_p is carried to Go_q, and the budget 1 works: this is a cable. (0, 0) → (0, 0) is a twin, and bit(ℓ₁) → bit(ℓ₁) and bit(ℓ₁) → bit(ℓ₂) are wires. Horn(0, bit ℓ₁, bit ℓ₁) holds, while Horn(0, bit ℓ₁, bit ℓ₂) fails at i = 0, j = 1, where ⊤ ⊓ wall ℓ₁ ≰ wall ℓ₂. (a) does not apply: a twin over bit(ℓ₁) needs a linked cut whose wall is a complement of wall ℓ₁, and there is none.

Status: T1. Locator: OAI26lib, LB/Cable.lean (Go, Cable, Wire, Twin, bay and their laws); proved in the collection's Lean development.

### 3.19 Parses and length-preserving maps of cuts: glasses

A *parse* at (p, q) is a relation on cuts relating ⊤ to ⊤ and ⊥ to ⊥, closed under ⊓ and ⊔ (related pairs give related meets and joins), and monotone on walls (if a ~ u, b ~ v and wall a ≤ wall b, then wall u ≤ wall v). A parse keeps equality and complements of walls and carries Go_p to Go_q. A *glass* from E to D (over C, at p) is a legal monotone map show on cuts with leak(show a, show b) =ₐ leak(a, b) for all a, b.

- (a) For a glass, link(a, u) defined by wall(show a) = wall u is a parse and a cable with budget 1; dim(show a) =ₐ dim a; and for wires X → X̂ and Y → Ŷ of this cable, pair(X̂, Ŷ) =ₐ pair(X, Y).
- (b) For X in the box r of a reel, the *shown ray* sh(X), with integer cuts ⊤ at i ≤ −r, ⊥ at i > r and show(cut(X, i)) in between (a step family, HyperfiniteLengthCategoriesPartVI §4.12(a)), lies in the box r, and X → sh(X) is a wire.

*Proof route.* The properties of a parse: equality from monotonicity both ways; complements through meets and joins with ⊥ and ⊤; Go by the four clauses. (a) leak(⊤, ⊥) = 1 gives dim show(⊥) =ₐ 0, then leak(a, ⊥) gives the dimensions; show(a ⊓ b) ≤ show a ⊓ show b with =ₐ dimensions, so equal walls (3.12(a)), and likewise for ⊔; pairs by 3.15(a), as sums of dimensions of meets of literal cuts. (b) show is monotone.

*Needs:* §§3.12, 3.15 and 3.18; HyperfiniteLengthCategoriesPartVI 4.12.

**Checks.**

- *The identity glass.* show = id is a glass from E to E; its parse is equality of walls, and sh(X) = X for X in the box r.

Status: T1. Locator: OAI26lib, LB/Parse.lean (Parse, Parse.eq, Parse.compl, Parse.go); LB/Glass.lean (Glass, its cable and the shown ray); proved in the collection's Lean development.

### 3.20 Costs along a cable; ladders and flag transfers

For a curve f, sun(f)(x) = max(f(x), 0)²; for a reel r, rise(i) = f(t_i) − f(t_i − 1) ≥ 0 and start = f(−r).

- (a) For X in the box r and tame f: tr(bend(X, f)) − res(start) = Σ_i res(rise(i))·dim cut(X, t_i); and for a wave (X, X′), energy(bend(X, f)) =ₐ tr(bend(X, sun f)) + tr(bend(X′, sun(flip f))).
- (b) A cable's budget has 1 ≤ₐ L. For a wire X → X̂ and curves f at G and g at H with equal functions, f tame and ≥ 0: val tr(bend(X̂, g)) ≤ₐ L·val tr(bend(X, f)) at val p. For a twin, with f tame only: val energy(bend(X̂, g)) ≤ₐ L·val energy(bend(X, f)).
- (c) In a bounded modular lattice with a, a′ complements and b, b′ complements: Ports(a, b, b′) and a ⊓ b ≤ c hold together exactly when a′ ⊔ (a ⊓ b′) ⊔ (a ⊓ b ⊓ c) = ⊤. Hence Go_p(a, a′, b, b′, c) holds exactly when mean bad(a(ω), a′(ω), b(ω), b′(ω), c(ω)) is p-tiny, with bad of ExtractionOfGaussianFlags §2.7(d); and 0 ≤ bad ≤ 5·dim V.
- (d) A *ladder* from (V, p) to (W, q) with budget L consists of p, q and L as for cables and a relation step on Sub V × Sub W with step(⊤, ⊤), step(⊥, ⊥), step(a, u) implying dim u/dim W ≤ₐ L·dim a/dim V, and, for five steps, bad(a, …)/dim V p-tiny implying bad(u, …)/dim W p-tiny. A ladder gives a cable from room(Ω, V) to room(Ω, W), linking a to u when step(a(ω), u(ω)) for every ω, whose wires pull keeps. A flag transfer Y of X at a scale T with factor L ≥ 0, L T-moderate (ExtractionOfGaussianFlags §2.7(d)), for families X_i and Y_i of flags on V and W over a nonempty index type, with val p, val q and v(T) moderate at one another, gives a ladder with budget L and step(cut(X_i, t), cut(Y_i, t)) for all i and t.

*Proof route.* (a) Telescoping with min(x, c_j) as in 3.15 and the layer formula of tr; f² = sun f − flip(sun(flip f)), and the beam (X′, X) bent by sun∘flip f is opposed (3.14(c)), so its traces sum to ≈ 0. (b) link(⊤, ⊤) gives 1 ≤ₐ L; (a) on both sides, with equal rises ≥ 0 and equal starts ≥ 0; the length bound per edge, summed over the edges by the comparison of residue integrals at two scales (ExtractionOfGaussianFlags §2.7(g)(i)); (1 − L)·start ≤ₐ 0; energies by (a) for the twin and for its image, a wave of bay(P, F) (3.18(b)). (c) a ≤ (a ⊓ b) ⊔ (a ⊓ b′) ≤ (a ⊓ b′) ⊔ (a ⊓ b ⊓ c) and a ⊔ a′ = ⊤; conversely, the modular law with a ⊓ a′ = ⊥ gives a = (a ⊓ b′) ⊔ (a ⊓ b ⊓ c), and then with b ⊓ b′ = ⊥ gives a ⊓ b = a ⊓ b ⊓ c; bad sums the three defects, each between 0 and 2·dim V or dim V; 3.12(a). (d) The cross-scale comparisons of ExtractionOfGaussianFlags §2.7(g) with (c); the literals (i, least grain point) and (i, largest grain point + 1) give ⊤ and ⊥.

*Needs:* §§3.12, 3.13, 3.14, 3.15, 3.16, 3.17, 3.18 and 3.19; ExtractionOfGaussianFlags §2.7; HyperfiniteLengthCategoriesPartII 4.13; Mathlib `sup_inf_assoc_of_le`.

**Checks.**

- *The criterion of (c) on three lines.* In the subspaces of k² with three lines ℓ₁, ℓ₂, ℓ₃, the pairs (ℓ₁, ℓ₂) and (ℓ₁, ℓ₃) are complements, and Ports(ℓ₁, ℓ₁, ℓ₃) holds. With c = ⊤, a′ ⊔ (a ⊓ b′) ⊔ (a ⊓ b ⊓ c) = ℓ₂ ⊔ ⊥ ⊔ ℓ₁ = ⊤, and bad(ℓ₁, ℓ₂, ℓ₁, ℓ₃, ⊤) = 0; with c = ⊥, a ⊓ b = ℓ₁ ≰ ⊥ and the join is ℓ₂ ≠ ⊤, with bad(ℓ₁, ℓ₂, ℓ₁, ℓ₃, ⊥) = 1, the values of ExtractionOfGaussianFlags §2.7, Checks.
- *Positive and negative parts.* For f the identity, sun(f)(x) − flip(sun(flip f))(x) = max(x, 0)² + max(−x, 0)² = x².

Status: T1. Locator: OAI26lib, LB/Cost.lean (sun, rise, start, trace, Bay.Wave.energy, one, Wire.cost, Twin.energy); LB/Green.lean; LB/Lift.lean (Ladder and the cable of a flag transfer); proved in the collection's Lean development.

### 3.21 Sector families of an ensemble: trays and slices of a wave

A *tray* of E is a legal family of sectors s(ω) of V(ω) with avg dim obj(s(ω)) > 0; lab(s) is the ensemble of the objects obj(s(ω)); lo and hi are its two cuts of E; up, down and see act pointwise (HyperfiniteLengthCategoriesPartVI §4.14); share = mass(lab)/mass(E) = dim hi − dim lo ∈ (0, 1]; the tray is *wide* if share⁻¹ is p-moderate. For a wave (R, R′) and i ≤ j in ℤˢ with width = dim cut(R, i) − dim cut(R, j) > 0 and width⁻¹ p-moderate, the *slice* is the tray (cut(R, j), cut(R, i)).

- (a) share·mean_lab(f) = mean_E(f); leak(up a, up b) = share·leak(a, b); share·dim(down a) ≤ dim a; see keeps boxes and wholeness; for a wide tray, wall(up a) ≤ wall(up b) exactly when wall a ≤ wall b.
- (b) For a slice: share = width, and the slice is wide. Call a cut a *exposed* if Ports(wall a, high(R, k), high(R′, 1 − k)) for every k; then link(a, u) defined by "a is exposed and wall(down a) = wall u" is a parse and a cable from E to lab with budget share⁻¹. Waves (X, X′) give wires X → see(X) and twins (see X, see X′); energy(see X) ≤ₐ share⁻¹·energy X and d2(see X, see Y) ≤ₐ share⁻¹·d2(X, Y) for waves; and see(R) lies within [i, j].

*Proof route.* (a) HyperfiniteLengthCategoriesPartVI §4.14(a). (b) wall lo = high(R, j) and wall hi = high(R, i); up(down a) = (a ⊔ lo) ⊓ hi = (a ⊓ hi) ⊔ lo, with 3.12(c) for the complements high(R, k), high(R′, 1 − k), then (a); the cuts of waves are exposed by SplitBits (3.16(d)); energy by 3.20(b) with the identity curve; d2 by the twin of (X + Y′, X′ + Y) and 3.13(b) on both sides.

*Needs:* §§3.12, 3.13, 3.14, 3.15, 3.16, 3.18, 3.19 and 3.20; HyperfiniteLengthCategoriesPartVI 4.14.

**Checks.**

- *The full tray.* s(ω) = (⊥, ⊤) has lab = E, share = 1, up and down the identity, and is wide; (a) reads mean = mean and leak = leak.
- *Width and share.* For the slice of a wave between i and j, share = dim hi − dim lo = dim cut(R, i) − dim cut(R, j) = width, since cut(R, j) ≤ cut(R, i) for i ≤ j.

Status: T1. Locator: OAI26lib, LB/Tray.lean (Tray, lab, share, Wide and the laws of up, down and see); LB/Slice.lean (Slice and its tray, its parse and cable, the wires and twins of see); proved in the collection's Lean development.

### 3.22 Codecs on a tray: projectors

Let s be a tray of room(Ω, V) with dim V > 0, and fix a tilt; for an internal permutation g of Ω, every(g) applies g to each coordinate of a hand. The type of hands is testable, and for the projector of a packed tray in (c) so are the types of 0/1 matrices, keys and hands of draws of 2.9.

- (a) A *projector* is δ ∈ R_G with a codec for (tilt, s, δ) (2.9) such that δ ≺_p M·mass(lab s). Then |dim obj(out) − n·mass(lab s)| ≺_p n·mass(lab s) and dim obj(out) > 0. With lab(P) = room(hands, obj(out)) and throw(a) = push(a): throw(pull(a, g)) = pull(throw a, every g); leak(throw(up a), throw(up b)) =ₐ leak(a, b), so throw∘up is a glass from lab(s) to lab(P); and leak(a, b) ≺_p share gives wall(throw a) ≤ wall(throw b).
- (b) For rays X, Y of lab(s), Follows(g, X, Y) means rd(pull(up cut(X, i), g), up cut(Y, i)) ≺_p share for every i. For wires X → X̂ and Y → Ŷ of the glass cable with Follows(g, X, Y): pull(X̂, every g) ≈ Ŷ. For a wide tray with wall pull(lo, g) = wall lo and wall pull(hi, g) = wall hi, whole X and Y and pull(X, g) ≈ Y: Follows(g, see X, see Y).
- (c) Half(a, b, ε) means 1 − ε ≤ dim a + dim b and dim(a ⊓ z) + dim(b ⊓ z) ≤ dim z + ε for every constant cut z. Then deal(a, b) is semistable at ε·dim V/2; complementary walls give Half(a, b, ε) with ε p-tiny. The tray is *packed* if cuts a ≤ b and ε ≺_p share have Half(hi, a, ε) and Half(lo, b, ε). A packed tray with B⁻¹ ≺_p share has a projector; slices are packed, with a = cut(R′, 1 − i) and b = cut(R′, 1 − j); and for a slice by R with pull(R, g) ≈ R, whole X and Y with pull(X, g) ≈ Y give Follows(g, see X, see Y).

*Proof route.* (a) With A = leak(a, b) ≤ 1, m = mass(lab s), S = dim obj(out) and T the leak of the throws: ST ≤ nmA ≤ ST + δ, nm/S =ₐ 1 and δ/S is p-tiny. (b) 3.15(c) with the walls of (a), and 3.17; up(down x) = (x ⊓ hi) ⊔ lo and 3.12(a). (c) 2.9(a); ε = dim(a ⊓ b) + 1 − dim(a ⊔ b) for complementary walls; 2.9(c) for the pad (a, b): δ = (32B + 20Mε)·dim V and δ/(M·mass(lab s)) = (32B/M + 20ε)/share with B/M = 1/(1 + B) ≤ 1/B.

*Needs:* §§2.9, 3.12, 3.14, 3.15, 3.16, 3.17, 3.18, 3.19, 3.20 and 3.21.

**Checks.**

- *The ratio B/M.* M = B + B², so B/M = 1/(1 + B) ≤ 1/B; at b = 4, B/M = 1/5 ≤ 1/4, and 32B/M = 32/5. So δ/(M·mass(lab s)) is p-tiny when B⁻¹ and ε are p-tiny multiples of share, which is how the packed tray gives a projector.
- *Half at a complementary pair.* For complements a, b of V (constant cuts of the room) with dim normalised, dim a + dim b = 1 and dim(a ⊓ z) + dim(b ⊓ z) ≤ dim z, so Half(a, b, 0) holds; for a = b = ⊤, dim(a ⊓ z) + dim(b ⊓ z) = 2·dim z, and Half(⊤, ⊤, ε) needs ε ≥ 1.

Status: T1. Locator: OAI26lib, LB/Projector.lean (Projector, throwCut, every, Follows, wall_pull, Cut.gap); LB/Project.lean (Half, Packed, the projector of a packed tray, slices packed); proved in the collection's Lean development.

### 3.23 Families of rays keyed by a menu; invariance under scripted words

Let U and R be internally finite, the tapes Tape(U, R) testable, and dim V > 0; X maps each internal finite S ⊆ U to a ray X(S) of room(Tape(U, R), V). X is *keyed* by a menu Γ on U if X(S)(x) = X(S)(y) whenever the tapes x and y agree on the columns in S; pull(X(S), align g) ≈ X(S) for every g ∈ Γ pure on S; and pull(X(himage(σ, S)), align(sew σ)) ≈ X(S) for every internal permutation σ of U.

- (a) If pull(Y, align w_i) ≈ Y for every i < n, with n p-moderate, then pull(Y, align(w_0⋯w_(n−1))) ≈ Y.
- (b) If X is keyed by Γ, Scripts(ℱ, Γ, m) holds (1.4) and hlength(m, |I|ₕ) is p-moderate, then pull(X(r), align(implant(e, g))) ≈ X(r) for every (g, e, r, s) as in 1.4; and pull(X(r), align(echo(e, g))) ≈ X(r) for a patch e of [n] × I with e(j, i) ∈ r exactly when i ∈ s for all j, g ∈ ℱ preserving s, m(m + 1) + |I|ₕ ≤ n and n p-moderate.

*Proof route.* (a) 3.11(f) along h(i) = w_i⋯w_(n−1): pull(Y, align h(i)) = pull(pull(Y, align w_i), align h(i + 1)) ≈ pull(Y, align h(i + 1)) by 3.17. (b) Take σ and w from Scripts: X(r) ≈ pull(X(σr), align sew σ), and pull(X(σr), align w) ≈ X(σr) by (a), pulled back by sew σ (3.17); the tapes agree on the columns σ(u), u ∈ r (1.4), so by the first clause pull(pull(X(σr), align sew σ), align implant(e, g)) = pull(pull(X(σr), align w), align sew σ). Echo: for empty s it fixes the columns of r (1.4(c)); otherwise r holds the n bits e(j, i₀) for a fixed i₀ ∈ s, so every row has a read set of at least m(m + 1) + |I|ₕ elements, and (a) applies to the word of implants (1.4(c)).

*Needs:* §§1.4, 3.11 and 3.17; HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategoriesPartVI 4.13.

**Checks.**

- *An empty request.* For s = ∅ the hypothesis says that no e(j, i) lies in r, so echo(e, g) fixes every column of r by 1.4(c), and X(r) is unchanged by the first keyed clause, with no use of Scripts.

Status: T1. Locator: OAI26lib, LK/Activate.lean (Ray.chain, align_apply, align_mul, sew_apply, Keyed, Ray.word, Keyed.block, Keyed.echo_key); proved in the collection's Lean development.

### Examples

The ensemble with dims 1 and 3 and the cut of share 1/4; three lines in a plane, for the superadditive pairing, the wall and the criterion of 3.20(c); the opposed constants const_c and const_(−c); the integer scores as sums of centred unit steps; the Horn implications among constants; the identity cable and the identity glass; the full tray; the ratio B/M = 1/5 at b = 4.

### Dependencies

- 3.10 uses HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategories 4.10; HyperfiniteLengthCategories 4.11; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartIV 1.2; HyperfiniteLengthCategoriesPartIV 1.3; HyperfiniteLengthCategoriesPartIV 1.4; HyperfiniteLengthCategoriesPartIV 2.7; HyperfiniteLengthCategoriesPartIV 3.9; HyperfiniteLengthCategoriesPartIV 3.10; HyperfiniteLengthCategoriesPartVI 2.7; HyperfiniteLengthCategoriesPartVI 3.10; HyperfiniteLengthCategoriesPartVI 4.13.
- 3.11 uses 3.10; HyperfiniteLengthCategoriesPartII 1.1; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartII 4.13; HyperfiniteLengthCategoriesPartIV 3.9; HyperfiniteLengthCategoriesPartIV 3.10; HyperfiniteLengthCategoriesPartIV 3.11; HyperfiniteLengthCategoriesPartVI 2.7; HyperfiniteLengthCategoriesPartVI 3.10; HyperfiniteLengthCategoriesPartVI 4.13; Mathlib `discrim_le_zero`.
- 3.12 uses 3.10; ExtractionOfGaussianFlagsPartIV §0.21; ContinuousRankLatticesAndFiltrationsPartIII §2.1; ContinuousRankLatticesAndFiltrationsPartIII §2.2; ContinuousRankLatticesAndFiltrationsPartIII §3.1; ContinuousRankLatticesAndFiltrationsPartIII §3.2; HyperfiniteLengthCategoriesPartII 1.1; HyperfiniteLengthCategoriesPartIII 0.21; HyperfiniteLengthCategoriesPartIII 2.7; HyperfiniteLengthCategoriesPartIII 2.8; Mathlib `IsModularLattice`, `IsCompl`, `sup_inf_assoc_of_le`.
- 3.13 uses 3.11.
- 3.14 uses 3.11 and 3.13; HyperfiniteLengthCategoriesPartIV 1.4; HyperfiniteLengthCategoriesPartVI 4.12.
- 3.15 uses 3.12, 3.13 and 3.14; HyperfiniteLengthCategoriesPartII 4.13; HyperfiniteLengthCategoriesPartIV 1.4; HyperfiniteLengthCategoriesPartIV 2.7; HyperfiniteLengthCategoriesPartIV 3.9.
- 3.16 uses 3.11, 3.12, 3.13, 3.14 and 3.15; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartII 4.13; HyperfiniteLengthCategoriesPartIII 4.17; HyperfiniteLengthCategoriesPartIV 1.4; HyperfiniteLengthCategoriesPartVI 4.12.
- 3.17 uses 3.10, 3.11, 3.12, 3.13, 3.14 and 3.15; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartII 5.14.
- 3.18 uses 3.12, 3.13, 3.14, 3.15 and 3.16; HyperfiniteLengthCategoriesPartII 1.1.
- 3.19 uses 3.12, 3.15 and 3.18; HyperfiniteLengthCategoriesPartVI 4.12.
- 3.20 uses 3.12, 3.13, 3.14, 3.15, 3.16, 3.17, 3.18 and 3.19; ExtractionOfGaussianFlags §2.7; HyperfiniteLengthCategoriesPartII 4.13; Mathlib `sup_inf_assoc_of_le`.
- 3.21 uses 3.12, 3.13, 3.14, 3.15, 3.16, 3.18, 3.19 and 3.20; HyperfiniteLengthCategoriesPartVI 4.14.
- 3.22 uses 2.9, 3.12, 3.14, 3.15, 3.16, 3.17, 3.18, 3.19, 3.20 and 3.21.
- 3.23 uses 1.4, 3.11 and 3.17; HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategoriesPartVI 4.13.

## Layer 4: One-step Gaussian expansions

This layer expands the Gaussian squared hinge x ↦ E max(sZ + x, 0)² to second order with an explicit remainder, and compares two variances of the hidden Gaussian through the heat identity: the two one-step estimates of a replacement argument for this test.

### 4.24 Second-order expansions of x ↦ E max(sZ + x, 0)² and the heat step

Let Z be a standard Gaussian (law Mathlib `ProbabilityTheory.gaussianReal` 0 1), and owe(σ, a) = E max(σZ + a, 0) and tail(σ, a) = (E max(σZ + a, 0)²)^(1/2) the real hinge moments of ExtractionOfGaussianFlags §1.2. For s ∈ ℝ put φ_s(x) = tail(s, x)² = E max(sZ + x, 0)², and for s > 0 let the *Gaussian weight* be w(s, x) = P(Z ≥ −x/s) ∈ [0, 1], nondecreasing in x.

- (a) For s > 0 and real x, y: |φ_s(x + y) − φ_s(x) − 2y·owe(s, x) − w(s, x)·y²| ≤ min(1, 2|y|/s)·y².
- (b) If s, t, u are real with t² + s² = u², then φ_u(x) = E φ_s(x + tZ) for every real x.
- (c) If moreover s > 0: |φ_u(x) − φ_s(x) − w(s, x)·t²| ≤ c₃·(|t|/s)·t², with c₃ = 2E|Z|³ = 4√(2/π).

In the roadmap's Lean file owe, φ and w are `owe`, `hingeSq` and `gaussWeight`, integrals and a probability against `ProbabilityTheory.gaussianReal` 0 1, and (a), (b) and (c) are `hingeSq_expansion`, `hingeSq_heat` and `hingeSq_heat_step`, the constant c₃ written as twice the integral of |z|³.

*Proof route.* (a) With a = sZ + x, the quantity max(a + y, 0)² − max(a, 0)² − 2y·max(a, 0) − 1[a ≥ 0]·y² is 0 unless |a| < |y|, and then lies in [−y², y²]; P(|sZ + x| < |y|) ≤ min(1, 2|y|/s), as the standard Gaussian density is at most 1/√(2π) ≤ 1 (Mathlib `ProbabilityTheory.gaussianPDFReal_def`). (b) The image of the standard Gaussian under z ↦ cz is the centred Gaussian of variance c² (Mathlib `ProbabilityTheory.gaussianReal_map_const_mul`), the sum of independent centred Gaussians of variances s² and t² is the centred Gaussian of variance u² (Mathlib `ProbabilityTheory.gaussianReal_conv_gaussianReal`), and Fubini. (c) (b), and (a) at y = tZ: the remainder is at most 2(|t|/s)·t²·|Z|³; E Z = 0 and E Z² = 1 (Mathlib `ProbabilityTheory.integral_id_gaussianReal`, `ProbabilityTheory.variance_id_gaussianReal`); E|Z|³ = 2√(2/π) (StandardDistributions §1.10; Tau Ceti `TauCeti.Probability.integral_abs_pow_three_gaussianReal`).

*Needs:* ExtractionOfGaussianFlags §1.2; StandardDistributions §1.10; Mathlib `ProbabilityTheory.gaussianReal`, `ProbabilityTheory.gaussianPDFReal_def`, `ProbabilityTheory.gaussianReal_map_const_mul`, `ProbabilityTheory.gaussianReal_conv_gaussianReal`, `ProbabilityTheory.integral_id_gaussianReal`, `ProbabilityTheory.variance_id_gaussianReal`; Tau Ceti `TauCeti.Probability.integral_abs_pow_three_gaussianReal`.

**Checks.**

- *Values at x = 0.* φ_s(0) = s²/2 and owe(s, 0) = |s|/√(2π) (ExtractionOfGaussianFlags §1.2(d)), and w(s, 0) = 1/2; so in (c) at x = 0, φ_u(0) − φ_s(0) − t²/2 = (u² − s²)/2 − t²/2 = 0, and the remainder vanishes there.
- *The direction of the weight.* At s = 1, x = 10 and y = 0.1, the left side of (a) is below 10⁻¹² with w(1, 10) = P(Z ≥ −10), while with P(Z ≤ −10) in place of the weight it is 0.0100, above the bound min(1, 0.2)·0.01 = 0.002: the weight must be the probability that sZ + x ≥ 0.
- *The constant.* E|Z|³ = 2^(3/2)·Γ(2)/√π = 2√(2/π) ≈ 1.59577 (StandardDistributions §1.10 at n = 3 and v = 1), so c₃ ≈ 3.19154; with c₃ replaced by E|Z|³ the route's bound 2(|t|/s)t²E|Z|³ would not be covered.
- *Closed form.* For s > 0, φ_s(x) = (s² + x²)Φ(x/s) + s·x·ϕ(x/s), with Φ and ϕ the standard normal distribution function and density; at s = 1 it gives φ_1(0) = 1/2 and φ_1(0.3) = 1.09·Φ(0.3) + 0.3·ϕ(0.3) ≈ 0.78794, and (b) holds to 10⁻⁷ at the samples (s, t) = (1, 0.5), (0.6, 0.8), (0, 1.3), (2, 0) and x = −1, 0.2, 1.5.

Comparison: (a) and (c) are the two one-step estimates of the finite Lindeberg replacement for the test x ↦ E max(x + sZ, 0)², and (b) is Gaussian convolution; ExtractionOfGaussianFlagsPartVI runs the replacement. The replacement inequality for a row of martingale differences against Gaussians, for tests with a bounded and Lipschitz second derivative, is RandomMatrices §2.7 (Exact supplier contracts), with an error term in the conditional variances that vanishes when they are constant. Chatterjee's generalisation of Lindeberg's principle [Cha06, Theorem 1.1] compares Ef(X) with Ef(Y), for Y with independent coordinates, through the conditional mean and second moment of each coordinate of X given the earlier ones; for f(x) = φ(x_1 + ⋯ + x_n) with φ having three bounded continuous derivatives, X a row ξ_1, …, ξ_n of constant conditional variances σ_j² as in RandomMatrices §2.7 and Y_j = σ_jZ_j, those conditional terms vanish, and it bounds |Eφ(S) − Eφ(sZ)|, in the notation of that section, by (n/6)·sup|φ‴|·max_j(E|ξ_j|³ + σ_j³E|Z|³); for other conditional variances its term in the conditional second moments, ½·E|E[ξ_j² | ξ_1, …, ξ_(j−1)] − σ_j²|·sup|φ″|, is at most the j-th term of the first sum of RandomMatrices §2.7, by Jensen's inequality for conditional expectations. Tau Ceti's `TauCeti.Probability.abs_integral_pi_sub_integral_pi_le` is the replacement for independent coordinates and tests with a bounded derivative of order r + 1. OAI26TSF §13.2.9 (from p. 379) compares with Gaussians through smooth tests with three bounded derivatives; the library uses the squared hinge x ↦ E max(x + sZ, 0)², whose second derivative is 2w(s, x) and whose third derivative 2ϕ(x/s)/s is of size 1/s, with no bound uniform in s; hence the remainder min(1, 2|y|/s)·y².

Status: T1. Locator: OAI26lib, Taylor.lean (curve, curve_bounds, curve_mono, taylor, combo, taylorC, heat; combo is private there); proved in the collection's Lean development.

### Examples

The values at x = 0, where the heat step is exact; the weight at s = 1, x = 10; the constant c₃ = 4√(2/π).

### Dependencies

- 4.24 uses ExtractionOfGaussianFlags §1.2; StandardDistributions §1.10; Mathlib `ProbabilityTheory.gaussianReal`, `ProbabilityTheory.gaussianPDFReal_def`, `ProbabilityTheory.gaussianReal_map_const_mul`, `ProbabilityTheory.gaussianReal_conv_gaussianReal`, `ProbabilityTheory.integral_id_gaussianReal`, `ProbabilityTheory.variance_id_gaussianReal`; Tau Ceti `TauCeti.Probability.integral_abs_pow_three_gaussianReal`.

## Downstream consumers

- **ExtractionOfGaussianFlagsPartVI** applies every layer: its compiled menu on blocks uses 1.4, 3.10, 3.11, 3.17 and 3.23; its grading by shifted bins and its packed tray use 3.21 and 3.22; its rounded rays, opposed integral families and first statistics use 3.11–3.17 and 3.21–3.23; its sampling, variance band, transport and vertical carry use 2.5, 2.9 and 3.11–3.22; its replacement step and Gaussian law use 3.11, 3.13, 3.14, 3.17 and 4.24; and its certificate and extraction theorem use 3.18, 3.19 and 3.22. It names the replacement for martingale differences, RandomMatrices §2.7, as a comparison.
- Through ExtractionOfGaussianFlagsPartVI, the extraction theorem for Gaussian flags and the arithmetic results of the Summary.

## Scope and ownership

This roadmap owns the padded, relabelled and internal forms of the tables of permutations (Layer 1); the profile lemma, the corner inequality, the expected rank and cost of a random 0/1 map on a semistable family, feeding cuts through a map into a sector and codecs (Layer 2), with the general forms 2.5(b) over a linearly ordered field and 2.7(d) over a division ring; the calculus of rays over ensembles (Layer 3); and the one-step expansions of the Gaussian squared hinge (Layer 4).

Stated elsewhere and cited:

- Rearrangeable networks, the factorisations additive in an address and compatible with a map, gate families, words, decoders, tables of permutations and the fixed sequence for a finite set of bit permutations are stated by ControlledPermutationNetworks §§1.1, 1.3, 1.4, 2.3, 5.1, 5.3, 5.7, 5.8, 6.1, 6.2, 7.2, 7.3 and 7.4. 1.2(a) is ControlledPermutationNetworks §7.2, cited and not restated; 1.1, 1.2(b) and 1.3 pad and relabel those statements.
- Internal types, transfer, legality, scales, residue fields, residue sums, length categories, flags, sectors, packets, tapes and menus are stated by HyperfiniteLengthCategories and its Parts II, III, IV and VI, at the sections the Conventions list.
- The real Gaussian hinge moments owe and tail are stated by ExtractionOfGaussianFlags §1.2; the defect bad, flag transfers and residue integrals at two scales by ExtractionOfGaussianFlags §2.7(d) and (g).
- The quotient of a lattice by an isotone valuation modulo a convex subgroup is stated by ExtractionOfGaussianFlagsPartIV §0.21; 3.12(a) is its case Λ = R_G, N = the p-tiny elements, val = dim. The laws of relative rank and rank distance are ContinuousRankLatticesAndFiltrationsPartIII §§2.1–2.2, read in R_G by HyperfiniteLengthCategoriesPartIII §0.21.
- The real Gaussian, its convolutions and its moments are in Mathlib and StandardDistributions §1.10.

Compared only, on no line of needs: RandomMatrices §10.1 (least singular values) at 2.7; Tau Ceti's `TauCeti.RankDegree.Semistable` at 2.7; ContinuousRankLatticesAndFiltrationsPartII §4.5 (opposite pairs and cancellation sets) at 3.13; ContinuousRankLatticesAndFiltrationsPartIII §3.3 (the real-valued quotient) and ExtractionOfGaussianFlagsPartIV §4.12(a) (the quotient of the cut arrays of one fixed object, small leakage measured against a normaliser rather than the mass of an ensemble) at 3.12; RandomMatrices §2.7, Tau Ceti's `TauCeti.Probability.abs_integral_pi_sub_integral_pi_le` and [Cha06] Theorem 1.1 at 4.24; the two manuscripts.

RandomMatrices §2.7, the finite replacement inequality for a row of martingale differences against Gaussians, with its case of constant conditional variances, is a section of RandomMatrices, at the end of that roadmap's Layer 2; RandomMatrices owns it, and this roadmap compares it at 4.24 and uses it on no route.

This roadmap does not treat the uses of these tools in the second half of the extraction theorem, which are ExtractionOfGaussianFlagsPartVI's, nor the statements of the extraction theorem and the stackable test, which are ExtractionOfGaussianFlags's.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Logic/Equiv/Defs.lean`, `Mathlib/Data/ZMod/Defs.lean`: `Equiv.Perm`, the permutations with (g * h) x = g (h x), and `ZMod` 2, the field 𝔽₂ (1.1).
- `Mathlib/Logic/Function/Basic.lean`: `Function.extend`, the extension of a map along an injection by a default map, which writes the copy e_*(g) in the Lean statement of 1.3.
- `Mathlib/Algebra/BigOperators/Group/Finset/Basic.lean`: `Finset.sum_range_sub`, the additive form of `Finset.prod_range_div`, telescoping of finite sums (2.5(b)).
- `Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean`: `Submodule.finrank_sup_add_finrank_inf_eq` over a division ring and `LinearMap.finrank_range_add_finrank_ker` (2.7(d)); `Mathlib/LinearAlgebra/Dimension/Constructions.lean`: `Module.finrank_pi_fintype`; `Mathlib/LinearAlgebra/Pi.lean`: `Submodule.pi`.
- `Mathlib/Algebra/QuadraticDiscriminant.lean`: `discrim_le_zero`, a nonnegative quadratic has a nonpositive discriminant (3.11(b)).
- `Mathlib/Order/ModularLattice.lean`: `IsModularLattice`, `sup_inf_assoc_of_le`, (x ⊔ y) ⊓ z = x ⊔ (y ⊓ z) for x ≤ z (3.12, 3.20(c)); `Mathlib/Order/Disjoint.lean`: `IsCompl`, complements in a bounded order (3.12, 3.20(c)).
- `Mathlib/Probability/Distributions/Gaussian/Real.lean`: `ProbabilityTheory.gaussianReal`, `ProbabilityTheory.gaussianPDFReal_def`, `ProbabilityTheory.gaussianReal_map_const_mul`, `ProbabilityTheory.gaussianReal_conv_gaussianReal` (the convolution of the Gaussians of means m₁, m₂ and variances v₁, v₂ is the Gaussian of mean m₁ + m₂ and variance v₁ + v₂), `ProbabilityTheory.integral_id_gaussianReal`, `ProbabilityTheory.variance_id_gaussianReal` (4.24).

### From Tau Ceti

- `TauCeti/Probability/Distributions/Gaussian/Moments.lean`: `TauCeti.Probability.integral_abs_pow_three_gaussianReal`, E|X|³ = 2v√(2v/π) for X of law N(0, v) (4.24(c)).
- Compared only: `TauCeti/Order/HarderNarasimhan/Basic.lean`, `TauCeti.RankDegree.Semistable` (2.7); `TauCeti/Probability/Moments/Lindeberg.lean`, `TauCeti.Probability.abs_integral_pi_sub_integral_pi_le` (4.24).

### From TauCetiRoadmap.ControlledPermutationNetworks

§1.1 (maps acting within a set), §1.3 (copies along injections and the relabelling σ♯x = x∘σ⁻¹), §1.4 (descent to a finite set and the action g_s), §2.3 (controlled permutations and scratch moves), §5.1 (halving), §5.3 (rearrangeable networks of depth 2n − 1 for n ≥ 1), §5.7 (factorisations additive in an address, with trivial factors inserted at will), §5.8 (networks and groups compatible with a map), §6.1 (gate families and words, a word of length L being one of every length L′ ≥ L), §6.2 (decoders and the compilation of an additive layer in length r(2m + 1)), §7.2 (the (m, m + 1)-decoder), §7.3 (tables in lengths (2n − 1)(m + 1)(2m + 1) and 2(2n − 1)(m + 1)(2m + 1)) and §7.4 (the fixed sequence for D ∪ I). Assumed as stated there.

### From TauCetiRoadmap.HyperfiniteLengthCategories

§2.5 (transfer), §3.6 (internal maps, predicates and finiteness), §§3.7–3.8 ([n], the horizon and testable types), §§4.9–4.11 (legality), as the Conventions use them.

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartII

§1.1 (the relations ≼, ≺, ≤ₐ, =ₐ and their laws; the p-tiny elements form a convex subgroup), §1.2 (scales), §§2.6–2.7 (R_G, val, res, √, legal residue families, small types), §3.8 (attained extrema of legal functions on testable types), §§4.11–4.13 (residue integrals, residue sums and averages, their invariance under internal bijections, telescoping), §5.14(f) (internal permutations).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartIII

§0.21 (relative ranks with values in an ordered abelian group), §2.4 (length categories at a scale), §§2.7–2.8 (dimension, rank–nullity, the modular law, leakage D), §3.9 (objects and subobjects), §3.12 (maps, images, preimages, kernels, D(f(x), y) = D(x, f⁻¹y)), §3.14 (subobjects as objects, quotients), §§4.15–4.17 (hyperfinite products and single_i, copi and joins, the dimension of a product and D(⋁U, W) ≤ Σ D(U_i, W)).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartIV

§§1.2–1.4 (flags, cuts, boxes, const_a, 1_u, the lattice and the cone operations, rescoring), §2.7 (tr and over), §§3.9–3.11 (the joint frame of two flags, the pairing and its identities).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartVI

§§2.5–2.7 (identities and order, the metric, the four-point estimate, hinge functionals of points), §3.10 (fine points; d, owe and tail of flags), §4.12 (integral flags, ZSeg, step families, sums of integral flags), §4.13 (the pseudometric on flags and the four-point estimate; packets, tapes, menus, sew, align, preserving and pure permutations, himage), §4.14 (sectors, obj, up, down and see, with D(down A, down B) ≤ D(A, B)).

### From TauCetiRoadmap.ExtractionOfGaussianFlags

§1.2 (the real hinge moments owe(σ, a) and tail(σ, a) of a standard Gaussian, with tail(σ, 0)² = σ²/2), §2.7(d) (apart, bad, literals and flag transfers), §2.7(g) (residue integrals at two scales, clauses (i) and (ii)).

### From TauCetiRoadmap.ExtractionOfGaussianFlagsPartIV

§0.21: for a lattice L, a linearly ordered abelian group Λ, a convex subgroup N and an isotone valuation val : L → Λ, the quotient L_N by "rel(a, b) and rel(b, a) in N" is a lattice and the quotient map a surjective lattice homomorphism, with q(a) ≤ q(b) exactly when rel(a, b) ∈ N and q(a) = q(b) exactly when val(a ⊔ b) − val(a ⊓ b) ∈ N (clause (ii)), and L_N is modular, with v̄ strictly increasing (clause (iii)). Its §4.12(a) is compared at 3.12.

### From TauCetiRoadmap.ContinuousRankLatticesAndFiltrationsPartIII

§2.1 (relative ranks), §2.2 (the rank pseudometric, with the sorting inequality (e)), §3.1 (metric lattices) and §3.2 (modularity), read with values in R_G by HyperfiniteLengthCategoriesPartIII §0.21; §3.3 compared at 3.12.

### From TauCetiRoadmap.StandardDistributions

§1.10 (the real Gaussian; absolute moments E|X − m|ⁿ = (2v)^(n/2)Γ((n + 1)/2)/√π).

### From TauCetiRoadmap.RandomMatrices

§2.7 (replacement for martingale differences against Gaussians), compared at 4.24 and on no route here. It is a section of RandomMatrices Layer 2 (concentration, replacement and norm bounds), after its §2.6, resting on RandomMatrices §§0.1 and 2.5 and MartingaleCentralLimitTheorem §1.1, and it states: for σ-algebras F₀ ⊆ ⋯ ⊆ Fₙ on a probability space and a row ξ₁, …, ξₙ of a martingale difference array for them (MartingaleCentralLimitTheorem §1.1), square-integrable with conditional variances vⱼ = E[ξⱼ² | Fⱼ₋₁], constants σⱼ ≥ 0, S = ξ₁ + ⋯ + ξₙ, s² = σ₁² + ⋯ + σₙ² and Z a standard Gaussian, every twice differentiable φ : ℝ → ℝ with |φ″| ≤ α and φ″ κ-Lipschitz has |Eφ(S) − Eφ(sZ)| ≤ (α/2)·Σⱼ E|vⱼ − σⱼ²| + Σⱼ E min(α·ξⱼ², κ|ξⱼ|³/6) + Σⱼ E min(α·σⱼ²Z², κσⱼ³|Z|³/6); when vⱼ = σⱼ² almost surely for every j the first sum vanishes, and then, with finite third moments, |Eφ(S) − Eφ(sZ)| ≤ (κ/6)·Σⱼ (E|ξⱼ|³ + σⱼ³·E|Z|³). Its §10.1 (least singular values) is compared at 2.7.

### Compared only

RandomMatrices §§2.7 and 10.1; ContinuousRankLatticesAndFiltrationsPartII §4.5; ContinuousRankLatticesAndFiltrationsPartIII §3.3; ExtractionOfGaussianFlagsPartIV §4.12(a); OAI26TSF §§13.2.2, 13.2.6, 13.2.7, 13.2.9 with Definitions 13.10 and 13.14; OAI26BSD Definition 4.46 and Lemma 4.47; [Cha06] Theorem 1.1.

## References

- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition, in the authors' repository openai/math at commit 25d68c0; machine-written, not peer reviewed. Cited: Theorem 13.5 (p. 350), the extraction of Gaussian flags; §13.2.2 with Definition 13.10 (from p. 354); §13.2.6 (from p. 365) with Definition 13.14 (p. 367); §13.2.7 (from p. 371); §13.2.9 (from p. 379). Compared, never used.
- [OAI26BSD] OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, OpenAI Math Release preprint, December 19, 2026 edition, same repository and commit; machine-written, not peer reviewed. Cited: Definition 4.46 and Lemma 4.47 (p. 173). Compared, never used.
- [OAI26lib] OpenAI, formal library accompanying the preprints, folder lean/OAI of the same repository at commit 25d68c0; machine-written, not refereed. Files under lean/OAI/NumberTheory/EllipticRank/XTR: Lookup/{Factors, Bisect, Partition, Sequence, Line, Compile, Local, H, Rep, Activate}.lean, Dither/{Cone, Corner, Rank, Send, Fix, Codec}.lean, the files of Lab/, and Taylor.lean, cited by file and declaration name at each section.
- [Cha06] S. Chatterjee, *A generalization of the Lindeberg principle*, Annals of Probability 34 (2006), no. 6, 2061–2076, doi:10.1214/009117906000000575, arXiv:math/0508519. Cited: Theorem 1.1, compared at 4.24.
