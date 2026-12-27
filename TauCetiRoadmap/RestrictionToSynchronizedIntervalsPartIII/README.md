# Roadmap: restriction to synchronized intervals, part III: rank sums of pencils, vanishing of readings, stability of a cut and the exact length of full cuts

**Summary.** This roadmap serves three arithmetic results that the source collection's formal proofs reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions), the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing), and abelian varieties over number fields have finite Tate–Shafarevich groups (TateShafarevichFiniteness). The proofs of the first two reach them through the later parts of this family, RestrictionToSynchronizedIntervalsPartIV to RestrictionToSynchronizedIntervalsPartVIII, which build the synchronized cut of a station, prove the arrangement theorem of the family and compose its stages, and the finiteness proof assembles a variant of that argument from the family's lemmas; this part supplies them with the stability of a cut under every integer matrix and the exact length of full cuts.

The roadmap works in a length category C at a scale G (HyperfiniteLengthCategoriesPartIII), with dimensions in the residue field R_G and hyperfinite products over G-small internal index types. Its objects are pencils of maps P_i = A + t_i∘B and their rank sums; objects that are torsion-free for the moderate hyperintegers Z_G; runners, which read integer letters (arrays indexed by pairs of bit words) as maps; forks, a scalar form of a pencil step; layouts of a finite set by address bits, with the partial permutation matrices called paddles; and marquees, the tape of a station on which a cut of the unit section is spread over W digits.

Its headline theorems:

- *The pencil inequality.* If Y is torsion-free, I is a nonempty G-small type, t : I → Z_G is injective (not necessarily legal) and (p_i) is a legal family of maps X → Y with p_i = A + t_i·B for maps A, B : X → Y, then (#I − 1)·rank A ≤ Σ_i rank p_i and (#I − 1)·rank B ≤ Σ_i rank p_i. For linear maps A, B of finite rank between vector spaces over a field and pairwise distinct scalars c_1, …, c_N the same reads (N − 1)·rank B ≤ Σ_i rank(A + c_iB) and (N − 1)·rank A ≤ Σ_i rank(A + c_iB).
- *Vanishing of readings.* If a runner into a torsion-free object obeys the rules of reading at a depth k that is ready at G, it reads every hyperletter at depth k as the zero map.
- *Stability under every grid matrix.* On a torsion-free object X with a legal action of the integer matrices on a nonempty internally finite index type, a subobject kept by the 8(depth + 1) paddles and by every hyperinteger scalar is kept by every integer matrix, when the depth is ready at G.
- *Exact length and the dial theorem.* For a marquee of plain plates under the section page, a full cut U of the unit section has reach of dimension res(x)·dim U at every width x, and two reaches splice along x + y ≈ w; and U is full as soon as the small notch maps and the maps of the paddles pass the cue at U and the dial holds.

Four groups of roadmaps place it. HyperfiniteLengthCategories with its Parts II and III, and VerticalFluxReduction, give the framework: the universe, scales and residue sums, the calculus of objects, maps, products and leakage, and the action of Z_G. RestrictionSpacesOfStations with its Parts II and III, and InterpolationAtRetainedPlacesPartII and InterpolationAtRetainedPlacesPartIII, give the stations on which Layers 4 and 5 work: plates, the section page, the integer grid, the canopy and the integer tables. DimensionModulesAndDefinableSubspaces gives the strict calculi in which Layer 0 states the pencil inequality. RestrictionToSynchronizedIntervalsPartIV, the next part, takes the paddles, readiness, the descent along forks and the dial theorem from here. The supplier contracts at the end list every section used.

## How to read the build

Below, Layer 0 proves the pencil inequality for strict submodule calculi and for linear maps of vector spaces. Layer 1 proves the pencil inequality in a length category, first for leakage and then for ranks, with the recovery and compression bounds on which the reading argument runs, and the discrete tools it needs: sums over [n + 1], the urn inequality, improvement walks, discrete mean values, slopes, telescoping on an interval and the size of internal function types. Layer 2 defines letters, runners and their scores and proves that readings vanish at a ready depth. Layer 3 descends stability along forks and obtains stability under every hyperinteger from a tower of scalars. Layer 4 lays out a finite set by address bits and obtains stability under every integer matrix from the paddles. Layer 5 builds the tape of a marquee as digits and proves the exact length of full cuts and the dial theorem.

## Conventions

- **Numbering.** The other parts of this family cite this roadmap by short references §1–§18 with clause letters. Section n of that numbering is section k.n here, k its layer, and every clause letter is kept: §7(b) is 1.7(b), §16(c) is 5.16(c), §18(d) is 5.18(d).

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §§1–7 | 1.1–1.7 | meets and the insertion bound; pencils in leakage form; torsion-free objects; ranks of pencils, capacity and compression; recovery bounds; sums, the urn inequality and walks; mean values, slopes, telescoping and cardinal bounds |
  | §§8–11 | 2.8–2.11 | letters, runners and scores; one compression step; totals over shapes; vanishing of readings |
  | §§12–13 | 3.12–3.13 | forks and descent; ℤˢ-module structures and towers |
  | §§14–15 | 4.14–4.15 | layouts of a finite set; paddles and stability under grid matrices |
  | §§16–18 | 5.16–5.18 | marquees and digits; cursors, links and torsion-freeness; reach, exact length, cues and the dial theorem |
  | §19 | What the manuscripts state | the comparison with the manuscripts, after Layer 5 |
  | — | 0.20 | the pencil inequality in a strict calculus and for linear maps of vector spaces |

  Three clauses have no counterpart in that numbering and take the next free letter of their section: 1.5(c) (recovery over any small index type), 4.14(e) (layouts over every semiring) and 4.15(f) (the paddle theorem for every internally finite index type). The text of the family's §§8, 15 and 17, which has no clause letters, is lettered here ((a)–(c), (a)–(e) and (a)–(d)); a citation of the whole section is unchanged.
- **The family's suppliers.** Each supplier is cited at the ids of its own headings. In each, the section with minor id N is the one the family cites by the short number §N, so a short reference §N(x) to one of them is §L.N(x) here, L the layer that holds section N there:

  | Roadmap | Short references | Ids |
  | --- | --- | --- |
  | HyperfiniteLengthCategories | §§4–5; §§6–8; §§9–13 | §§2.4–2.5; §§3.6–3.8; §§4.9–4.13 |
  | HyperfiniteLengthCategoriesPartII | §§1, 2, 4; §§5–7; §§8–9; §§10–13 | §§1.1, 1.2, 1.4; §§2.5–2.7; §§3.8–3.9; §§4.10–4.13 |
  | HyperfiniteLengthCategoriesPartIII | §§4–8; §§9–14; §§15–17; §18 | §§2.4–2.8; §§3.9–3.14; §§4.15–4.17; §5.18 |
  | RestrictionSpacesOfStations | §§1–7; §§11–13; §§17–19 | §§1.1–1.7; §§3.11–3.13; §§5.17–5.19 |
  | RestrictionSpacesOfStationsPartII | §§1–6; §7; §§8–16 | §§1.1–1.6; §2.7; §§3.8–3.16 |
  | RestrictionSpacesOfStationsPartIII | §§1–6; §§7–13 | §§1.1–1.6; §§2.7–2.13 |
  | InterpolationAtRetainedPlacesPartII; InterpolationAtRetainedPlacesPartIII | §9; §1 | §1.9; §1.1 |
  | VerticalFluxReduction; ExtractionOfGaussianFlags | §§1, 3; §1 | §§1.1, 2.3; §1.1 |
  | RestrictionToSynchronizedIntervals (the family's Part I) | §12 | §4.12 |

  So the comparison of leakage that the family cites as HLC-III §14(b) is HyperfiniteLengthCategoriesPartIII §3.14(b), the section page (RSS-II §8) is RestrictionSpacesOfStationsPartII §3.8, the canopy (IRP-II §9) is InterpolationAtRetainedPlacesPartII §1.9, and the pocket class of the family's Part I §12(a) is RestrictionToSynchronizedIntervals §4.12(a). On the lines of needs and in the Dependencies paragraphs, a section of HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII, VerticalFluxReduction or RestrictionToSynchronizedIntervals is written as the roadmap's full name followed by the id, with the name repeated before every id and no section sign; each such id is a section of the roadmap named before it, never one of this roadmap. The other suppliers are cited with the section sign everywhere.
- **Notation.** C is a length category at a scale G with a signature that is suppressed (HyperfiniteLengthCategoriesPartIII §2.4); objects, subobjects (Sub X), maps, f(U), f⁻¹V, ker, range, rank f = dim range f, injective and bijective maps, the inclusion inc of a subobject U, the quotient X/U with its projection proj, the induced maps sub(f) : U → U′ and quo(f) : X/U → Y/U′ when f(U) ≤ U′, products Π, eval, single, block, copi, meets ⋀ and joins ⋁ are those of HyperfiniteLengthCategoriesPartIII §§3.9–3.14 and 4.15–4.17. D(U, V) = dim U − dim(U ⊓ V) is the leakage (HyperfiniteLengthCategoriesPartIII §2.7). Index types I, I′, J, K are G-small internal types of the lowest universe (HyperfiniteLengthCategoriesPartII §2.7(d)); #I = res|I|ₕ ∈ R_G; Σ is the residue sum (HyperfiniteLengthCategoriesPartII §4.12(b)); for an internal predicate s on I, s + i is s with i added, and full and empty are the predicates true and false (HyperfiniteLengthCategoriesPartII §4.13). X^I, U^I, f^I, matrices of maps and their entries entry_(i,j) f = eval_i∘f∘single_j are those of ExtractionOfGaussianFlags §1.1. Z_G is the ring of G-moderate hyperintegers and scalar(X, a) its action (VerticalFluxReduction §1.1); a G-moderate m ∈ ℕˢ is read in Z_G and, by res, in R_G. ≼_g, ≺_g, ≤ₐ_g and =ₐ_g are the relations of HyperfiniteLengthCategoriesPartII §1.1, H the horizon and v(G) the value of a scale (HyperfiniteLengthCategoriesPartII §1.2). Memberships of elements are at the finest precision ⊤.
- **Legality.** Families are legal unless a statement says otherwise ("not asked to be legal"). In routes, a family obtained by composing legal operations with legal families is legal (HyperfiniteLengthCategories §§4.9 and 4.11), and the routes do not repeat it; the side conditions the collection's Lean development closes without display (legality, the transfer of finite identities by HyperfiniteLengthCategories §2.5, moderateness of 0, 1, sums, products and maxima of moderate elements) are named where they are used.
- **Words with two meanings.** Each object has its own name here.

  | Here | Not to be confused with |
  | --- | --- |
  | b_k = 100(k + 1) and w_k = 2b_k, the two constants of 2.11 (the library's base and width) | base(n) = 2^logUnit(n) of InterpolationAtRetainedPlacesPartII §1.9, used in Layer 5; the widths of RestrictionSpacesOfStationsPartII §1.1 |
  | ready at G (2.11) | fork-ready at G (3.12(b)), another condition on k |
  | D(U, V), the leakage | the folder ER/Dense of the formal library, which the Status lines write out in full |
  | block(d, m, n, F), a matrix of readings (2.8(c)) | block(f), the block-diagonal map of HyperfiniteLengthCategoriesPartIII §4.15(c) |
  | full U, a full cut (5.18(b)) | full, the internal predicate true (HyperfiniteLengthCategoriesPartII §4.13); Full matrices of RestrictionSpacesOfStationsPartII §1.2(b) |
  | bar(i), a map of 5.16 | bar ∈ ℝˢ, the parameter of RestrictionSpacesOfStations §1.7 |
  | torsion-free objects (1.3; the family's later parts call them flat) | flat zones of RestrictionSpacesOfStations §5.19 |
  | reach(U, x) (5.18) | reach(l, g, x) of VerticalFluxReduction §4.10(b); Reach(s, x), a condition on stamps, InterpolationAtRetainedPlacesPartIII §4.15(b) |
  | link(x, y, w), the bijection V(x) × V(y) → V(w) of 5.17(b) | f links a to b (f∘a = b∘f), InterpolationAtRetainedPlacesPartIII §2.4(a) |
  | notch(j) = 2^(2^j mod logUnit(n)), a hypernatural of 5.18(c) | the notches of a slot, RestrictionSpacesOfStationsPartII §1.6 |
  | the dial holds at k (5.18(d)) | a dial (n, N, ε) and its inequalities, InterpolationAtRetainedPlacesPartIII §4.13 |
  | run(d, A), a matrix of 4.14 | run(f), the realisation of VerticalFluxReduction §1.2(c) |
  | pocket scale (RestrictionToSynchronizedIntervals §4.12(a), used in 1.7(d)) | the maps pocket_j of InterpolationAtRetainedPlacesPartIII §5.20(a) |
  | h passes the cue at U (5.18(c)) | Cue(x) for bundles, InterpolationAtRetainedPlacesPartIII §5.20(b) |

- **Conventions with witnesses.**
  - *Leakage counts what leaves.* D(⊤, ⊥) = dim X and D(⊥, ⊤) = 0; loss(U, f) = D(f(U), U) (3.12) vanishes exactly when f(U) ≤ U.
  - *Entries index the target first.* entry_(i,j) f = eval_i∘f∘single_j runs from the j-th factor of the source to the i-th factor of the target. For f = [[0, id], [0, 0]] on X^I with I = {1, 2} (rows first), entry_(1,2) f = id and entry_(2,1) f = 0.
  - *bit puts the new bit in front.* bit(A, s, t)(u, v) = A(s·u, t·v), where s·u is the word u with s put in front. For the letter A with A(u, v) = 1 exactly when u is the word (true, false), bit(A, true, s)((false), v) = 1 while bit(A, false, s)((true), v) = 0; and in 4.14, low(d + 1, i) = tone(d, i)·low(d, i), so the bit read first is the one added last.
  - *Parities of unfold.* unfold(F)(3, 4) = bit(F(1, 2), true, false), as ⌊3/2⌋ = 1, 3 mod 2 = 1, ⌊4/2⌋ = 2 and 4 mod 2 = 0.
  - *Towers.* tower(j) = 2^(2^j): tower(0) = 2, tower(1) = 4, tower(2) = 16, tower(3) = 256, and tower(j + 1) = tower(j)².
- **Junk values.** ⌊x⌋_ℕ is the natural floor, 0 for x < 0, so cursor(x) = 1 for x < (log 2)/n; log 0 = 0, so logSize(0) = 0; res sends non-moderate elements to 0; #I − 1 = −1 for empty I, and every statement that needs I nonempty says so; den(b, n, d) of 2.11 is computed in R_G, vanishes at n = 2 and n = 3, and is used only for b, n ≥ 100, where it is positive; in(s, w) of 4.14(d) takes a fixed index when no index has side s and code w reversed; pack(…, z, …) of 2.8 reads z = 0 as the sample at infinity.
- **Universe levels.** Index types are internal types of the lowest universe; probes are of the fixed level of HyperfiniteLengthCategories §3.8(b).
- **Statuses and the collection's proofs.** Every section carries a status. *T1*: the route written is complete from Mathlib, the cited sections of the named roadmaps and earlier sections. *Definitions*: the section defines. Every statement of 1.1–5.18 except those written here has a declaration with a closed term in the collection's Lean development (OAI26lib, lean/OAI/NumberTheory at commit 25d68c0, abbreviated ER = EllipticRank and RC = RankCircuits) and is proved there; its files and declarations are named at the section, in plain type, as the library's names and not as Lean names of this roadmap. The library calls a torsion-free object Flat, a ℤˢ-module structure a Turnstile, a module structure over the integer grid a Paddle, a partial permutation a Mic and a hyperletter a Hy Letter. Written here, and not the collection's: 0.20, the clauses 1.5(c), 4.14(e) and 4.15(f), the arithmetic of the routes that the library's tactics close without display, every Check and every comparison. OAI26TSF (M2) and OAI26BSD (M1) are cited by printed number and page and are compared, never used. All three texts are machine-written and unrefereed.
- **Formal statements.** Length categories at a scale, internal types, legality and the residue fields R_G are the objects of HyperfiniteLengthCategories and its Parts II and III, and strict calculi those of DimensionModulesAndDefinableSubspaces; neither pinned library has them. The roadmap's Lean file states against the pinned Mathlib the one headline theorem statable there, the pencil inequality for linear maps of vector spaces (0.20(b)), as `pencil_rank_sum_direction` and `pencil_rank_sum_offset`. Its module docstring names as not statable at the pins the pencil inequality in a length category (1.4(c)) and in a strict calculus (0.20(a)), the vanishing of readings (2.11), stability under every grid matrix (4.15(e)–(f)), and the exact length and the dial theorem (5.18(b) and (d)), with the carriers each lacks. The layout identities 4.14(e) over a semiring are statable with Mathlib's `PEquiv.toMatrix`, and the urn inequality 1.6(b) over an ordered field, but both are elementary steps on the way to 4.15 and 2.10, not headline theorems, and stay targets of this README. The file declares no sorry'd data and sets no option.

## Layer 0: The pencil inequality in a strict calculus

The pencil inequality of 1.2 and 1.4 has a form for strict submodule calculi, the setting of DimensionModulesAndDefinableSubspaces, where it is computed with points. This layer states that form once.

### 0.20 Pencils in a strict calculus

This section belongs in DimensionModulesAndDefinableSubspaces §4.6, as a clause (g) "Pencils", after the clause (f) on length functions that VerticalFluxReduction §0.15 places there.

Let M be a strict calculus over a commutative ring R (DimensionModulesAndDefinableSubspaces §2.1) whose arity one has a least subspace, so that every arity has its least subspace ⊥ and images tA and kernels A ∩ ker t are defined (DimensionModulesAndDefinableSubspaces §3.4), and let W be its module of points (DimensionModulesAndDefinableSubspaces §2.3), which represents M through the points of its subspaces (DimensionModulesAndDefinableSubspaces §2.4). Let A and B be κ × ι matrices over R, N ≥ 1, and c_1, …, c_N ∈ R such that multiplication by c_i − c_j is injective on W for i ≠ j; put P_i = A + c_i·B.

(a) For subspaces S of arity ι and X of arity κ:

    (N − 1)·rel(BS, X) ≤ Σ_i rel(P_iS, X)   and   (N − 1)·rel(AS, X) ≤ Σ_i rel(P_iS, X).

If arity one has a greatest subspace too, then (N − 1)·val₀(B⊤) ≤ Σ_i val₀(P_i⊤), and the same with A in place of B.

(b) *Vector spaces.* For a field K, K-vector spaces V and V′, linear maps A, B : V → V′ of finite rank and pairwise distinct c_1, …, c_N ∈ K: (N − 1)·rank B ≤ Σ_i rank(A + c_iB) (`pencil_rank_sum_direction`) and (N − 1)·rank A ≤ Σ_i rank(A + c_iB) (`pencil_rank_sum_offset`). For N = 0 both sides are 0 in the truncated subtraction of ℕ, which the Lean statements use, and the inequalities hold also with N − 1 = −1.

Route (T1).
- (a) Compute with points (DimensionModulesAndDefinableSubspaces §§2.4 and 3.4). Put Y_i = P_iS + X = P_iS ⊔ X and W_k = Y_1 ⊓ ⋯ ⊓ Y_k. Let j ≤ k < i and let x be a point of S with P_ix a point of W_k. Then (c_i − c_j)Bx = P_ix − P_jx is a point of Y_j. For c = c_i − c_j, the matrix c·1 lies in hom(Y_j, Y_j), a submodule containing 1 (DimensionModulesAndDefinableSubspaces §1.1, (P1)), so cY_j ≤ Y_j (DimensionModulesAndDefinableSubspaces §3.4(c)); the points of Y_j ∩ ker(c·1) are the points of Y_j killed by c, which are 0, so that kernel is ⊥ (DimensionModulesAndDefinableSubspaces §2.4(c)); rank–nullity (DimensionModulesAndDefinableSubspaces §4.6(b), which needs only the least subspace) gives val₀(cY_j) = val₀(Y_j), and strictness gives cY_j = Y_j (DimensionModulesAndDefinableSubspaces §4.1(a)). So the point (c_i − c_j)Bx of Y_j is c times a point of Y_j, and injectivity of c makes Bx a point of Y_j. Hence Bx is a point of W_k, and so is Ax = P_ix − c_iBx. So S ∩ P_i⁻¹W_k ≤ S ∩ E⁻¹W_k for E = A and E = B. From (P6) and modularity (DimensionModulesAndDefinableSubspaces §§1.1 and 4.1(a)) and tS + Q = tS ⊔ Q (DimensionModulesAndDefinableSubspaces §3.4(c)), rel(tS, Q) = val S − val(S ∩ t⁻¹Q); so rel(ES, W_k) ≤ rel(P_iS, W_k) ≤ rel(Y_i, W_k), the last by monotonicity of rel in its first argument. The rules of relative rank (DimensionModulesAndDefinableSubspaces §4.1(b)) with X ≤ W_k give rel(ES, X) ≤ rel(ES, W_k) + rel(W_k, X) and rel(Y_i, X) = rel(Y_i, W_k) + rel(Y_i ⊓ W_k, X), so rel(ES, X) + rel(Y_i ⊓ W_k, X) ≤ rel(Y_i, X) + rel(W_k, X). With i = k + 1, Y_(k+1) ⊓ W_k = W_(k+1); summing over k = 1, …, N − 1 telescopes to (N − 1)·rel(ES, X) + rel(W_N, X) ≤ Σ_i rel(Y_i, X), and rel(Y_i, X) = rel(P_iS, X) by modularity; drop rel(W_N, X) ≥ 0. With ⊤ as well, take S = ⊤ and X = ⊥: rel(E⊤, ⊥) = val₀(E⊤).
- (b) Every A + c_iB vanishes on ker A ∩ ker B and so factors through V/(ker A ∩ ker B), which (A, B) embeds in range A × range B, with the same range; so V may be replaced by that finite-dimensional quotient without changing a rank. Every A + c_iB maps V into range A + range B, which is finite-dimensional, so V′ may be replaced by it as well. Then (a) in the field calculus of K (DimensionModulesAndDefinableSubspaces, Conventions), with V = K^ι and V′ = K^κ through bases: its module of points (DimensionModulesAndDefinableSubspaces §2.3) is a K-vector space, on which each c_i − c_j, a nonzero element of K, acts invertibly and so injectively; and val₀(E⊤) = rank E.

*Needs:* DimensionModulesAndDefinableSubspaces §§1.1, 2.1, 2.3, 2.4, 3.1, 3.4, 4.1 and 4.6.

**Checks.**

- *Equality.* In the field calculus of K, at arity N, take B = 1 and A = −diag(c_1, …, c_N) with distinct c_i. Each P_i = diag(c_i − c_1, …, c_i − c_N) has rank N − 1, and (N − 1)·val₀(B⊤) = (N − 1)N = Σ_i (N − 1): the inequality for B is attained.
- *Two parameters.* For N = 2 the claim for B reads rel(BS, X) ≤ rel(P_1S, X) + rel(P_2S, X); in the field calculus at S = ⊤ and X = ⊥ it is rank B ≤ rank P_1 + rank P_2, the subadditivity of rank applied to (c_1 − c_2)B = P_1 − P_2.
- *Injectivity is needed.* In the ℤ/4 calculus over ℤ (val half the length), take arity one, A = 0, B = 1, c_1 = 0 and c_2 = 2, so that multiplication by c_2 − c_1 = 2 is not injective on the module of points W: the matrix 4·1 maps ⊤₁ = ℤ/4 into ⊥₁ = 0, so 4W = 0 (DimensionModulesAndDefinableSubspaces §§2.4(b) and 3.4(a)); W ≠ 0, since the three subspaces 0, 2·ℤ/4 and ℤ/4 of arity one have distinct points (DimensionModulesAndDefinableSubspaces §2.4(c)); and were 2 injective on W, 2·(2w) = 0 would give 2w = 0 and then w = 0 for every w. Then (N − 1)·val₀(B⊤) = 1, while val₀(P_1⊤) + val₀(P_2⊤) = val₀(0) + val₀(2·ℤ/4) = 0 + 1/2: the inequality fails.
- *Distinct scalars are needed in (b).* For V = V′ = K, A = 0, B = id and c_1 = c_2 = 0, (2 − 1)·rank B = 1 while rank(0) + rank(0) = 0; with c = (0, 1) instead, 1 ≤ 0 + 1 holds.
- *Finite rank is needed in the form with natural-number ranks.* Let V = V′ be infinite-dimensional, A = id, B of rank 1, N = 2 and c = (0, 1). Then A and id + B (whose kernel lies in range B) have infinite rank, which the dimension with values in ℕ that the Lean statements use reads as 0, so the right side is 0 + 0 while (2 − 1)·rank B = 1. Counted as cardinals, the right side is infinite and the inequality holds.

Comparison: in a length category the same inequality, for leakage and for ranks, is 1.2(b)–(d) and 1.4(c); a length category is not a strict calculus (HyperfiniteLengthCategoriesPartIII §2.7, comparison), and those sections are proved by the same route in the calculus of HyperfiniteLengthCategoriesPartIII. Tau Ceti has rank bounds along a pencil of another kind: a bound rank(A + tB) ≤ p at infinitely many t holds at every t (`Matrix.rank_add_smul_le_of_infinite`, `LinearMap.finrank_range_add_smul_le_of_infinite`, in TauCeti/LinearAlgebra/Matrix/Rank/Pencil.lean). Those carry a bound on single members from infinitely many parameters to all of them; 0.20(b) bounds the sum of the ranks at N distinct parameters by the rank of A or of B, which they do not give.

Status: T1. Locator: OAI26lib, written here: the collection's Lean development has no strict calculus; its counterpart in length categories is ER/Down/Pencil.lean (leading, eval).

### Examples

The field calculus of K, with pencils A + c_iB of N × N matrices; the ℤ/4 calculus, where the parameters 0 and 2 do not separate.

### Dependencies

0.20 uses DimensionModulesAndDefinableSubspaces §§1.1, 2.1, 2.3, 2.4, 3.1, 3.4, 4.1 and 4.6.

## Layer 1: Pencils of maps and their rank sums; sums, walks and slopes

This layer bounds the leakage and the rank of the members of a pencil of maps, proves the recovery and compression bounds that the reading argument of Layer 2 runs on, and collects the discrete tools of the later layers: sums over [n + 1], the urn inequality, improvement walks, discrete mean values and slopes, telescoping on an interval, and the cardinality of internal function types.

### 1.1 Meets over internal subsets; the insertion bound

Let U be an object, X ∈ Sub U and Y : I → Sub U. For an internal predicate s on I, meet_s(Y) = ⋀_i (Y_i if i ∈ s, else ⊤), legal in (Y, s).

(a) meet_s(Y) ≤ Y_i for i ∈ s; if X ≤ Y_i for every i ∈ s, then X ≤ meet_s(Y); an element lying in every Y_i with i ∈ s lies in meet_s(Y); meet_(s+i)(Y) = Y_i ⊓ meet_s(Y); meet_full(Y) = ⋀Y and meet_empty(Y) = ⊤.

(b) *Insertion bound.* Let I be nonempty and r ∈ R_G. If r + D(Y_i ⊓ meet_s(Y), X) ≤ D(Y_i, X) + D(meet_s(Y), X) for every internal s that has an element and every i ∉ s, then

    (#I − 1)·r + D(⋀Y, X) ≤ Σ_i D(Y_i, X).

Route (T1).
- (a) The meet of a legal family is its greatest lower bound, with membership by elements (HyperfiniteLengthCategoriesPartIII §4.15(e)); the family i ↦ (Y_i if i ∈ s, else ⊤) is legal by cases.
- (b) Put pot(s) = D(meet_s(Y), X) if s has an element and pot(s) = r otherwise; pot is legal. For i ∉ s: if s has an element, pot(s + i) ≤ pot(s) + (D(Y_i, X) − r) is the hypothesis with (a); if s is empty, meet_(s+i)(Y) = Y_i and pot(s + i) = D(Y_i, X) = pot(s) + (D(Y_i, X) − r), an equality. The exact form of the telescoping over internal predicates (HyperfiniteLengthCategoriesPartII §4.13(d), F = G) gives pot(full) ≤ pot(empty) + Σ_i (D(Y_i, X) − r) = r − #I·r + Σ_i D(Y_i, X), and pot(full) = D(⋀Y, X) as I has an element.

*Needs:* HyperfiniteLengthCategoriesPartII 4.12 and HyperfiniteLengthCategoriesPartII 4.13; HyperfiniteLengthCategoriesPartIII 2.8, HyperfiniteLengthCategoriesPartIII 3.14 and HyperfiniteLengthCategoriesPartIII 4.15; HyperfiniteLengthCategoriesPartIII 2.22 (for the Checks only).

**Checks.**

- *One index.* For I = {i}, the hypothesis is never tested (no s with an element misses i), and the conclusion reads 0·r + D(Y_i, X) ≤ D(Y_i, X), an equality: no condition on r is needed.
- *Two lines.* In the finite analogue, computed in the vector spaces of HyperfiniteLengthCategoriesPartIII §2.22(c) (which have no index types, so a finite set I stands in for a G-small type and an ordinary sum for the residue sum), take the subspaces of K² with the dimension, I = {1, 2}, distinct lines Y_1 and Y_2 and X = 0. The hypothesis at s = {1}, i = 2 reads r + 0 ≤ 1 + 1, and the conclusion r + 0 ≤ 1 + 1; r = 2 makes both equalities.

Status: T1. Locator: OAI26lib, ER/Down/Pencil.lean (meetOn, legal_meetOn, meetOn_le, le_meetOn, meetOn_plus, meetOn_mem, meetOn_full, meetOn_empty, insert); proved in the collection's Lean development.

### 1.2 Pencils of maps: the leakage form

Let S ∈ Sub V, X ∈ Sub U, P : I → maps V → U, and W_s = meet_s(i ↦ P_i(S) ⊔ X) for internal predicates s on I.

(a) *Prefix bound* (I nonempty). Let T : V → U and n ∈ R_G. Suppose that, for every internal s that has an element and every i ∉ s, some Z ∈ Sub U (not asked to be legal in s) has D(Z, W_s) ≤ n and Tx ∈ Z for every x ∈ S with P_ix ∈ W_s. Then

    (#I − 1)·(D(T(S), X) − n) + D(⋀_i (P_i(S) ⊔ X), X) ≤ Σ_i D(P_i(S), X).

(b) *Leading part* (I nonempty). Let B : V → U. If, for all i ≠ j, some z : U → U has P_i − P_j = z∘B and z⁻¹(P_j(S) ⊔ X) ≤ P_j(S) ⊔ X, then (#I − 1)·D(B(S), X) ≤ Σ_i D(P_i(S), X).

(c) For arbitrary families P and t, not asked to be legal, with I any internal type: if P_i = A + t_i∘B for maps A : V → U and t_i : U → U such that t_i(W) ≤ W for every i and every W ∈ Sub U, and t_i − t_j is injective for i ≠ j, then the hypothesis of (b) holds with z = t_i − t_j.

(d) *Inner points* (I nonempty). Under (c), with P legal and no legality asked of t, let z : U → U and n ∈ R_G with D(z(W_s), W_s) ≤ n for every internal s that has an element. Then (#I − 1)·(D((A + z∘B)(S), X) − n) ≤ Σ_i D(P_i(S), X).

(e) *Noise* (I any). If w : V → V and z∘P_i = P_i∘w for every i, then D(z(W_s), W_s) ≤ #I·(D(w(S), S) + D(z(X), X)) for every internal s.

Route (T1).
- (a) Y_i = P_i(S) ⊔ X has D(Y_i, X) = D(P_i(S), X) (HyperfiniteLengthCategoriesPartIII §§2.8(b) and 3.14(b)). For s and i as stated, X ≤ W_s, so D(Y_i, X) = D(Y_i, W_s) + D(Y_i ⊓ W_s, X) (the same clauses). The comparison of HyperfiniteLengthCategoriesPartIII §3.14(b), with R = S, f = T and g = P_i, gives D(T(S), Z) ≤ D(Y_i, W_s); the triangle inequality twice gives D(T(S), X) ≤ D(T(S), Z) + D(Z, W_s) + D(W_s, X) ≤ D(Y_i, W_s) + n + D(W_s, X). This is the hypothesis of 1.1(b) with r = D(T(S), X) − n.
- (b) If x ∈ S, P_ix ∈ W_s and j ∈ s, then z(Bx) = P_ix − P_jx ∈ Y_j, so Bx ∈ z⁻¹(Y_j) ≤ Y_j; hence Bx ∈ W_s by 1.1(a). Apply (a) with T = B, n = 0 and Z = W_s, and drop the term D(⋀_i (P_i(S) ⊔ X), X) ≥ 0.
- (c) For W = Y_j, (t_i − t_j)(W) ≤ W, and its dimension is dim W because t_i − t_j is injective (HyperfiniteLengthCategoriesPartIII §3.13(a)); so (t_i − t_j)(W) = W (HyperfiniteLengthCategoriesPartIII §3.9(c)), and z⁻¹(W) = z⁻¹(z(W)) = W for z = t_i − t_j.
- (d) Z = z(W_s) ⊔ W_s has D(Z, W_s) = D(z(W_s), W_s) ≤ n. For x ∈ S with P_ix ∈ W_s, Bx ∈ W_s as in (b) with (c), t_i(Bx) ∈ W_s, so Ax = P_ix − t_i(Bx) ∈ W_s and (A + z∘B)x ∈ Z. Apply (a) and drop the meet term.
- (e) D(z(W_s), W_s) ≤ Σ_i D(z(W_s), W′_i), W′_i being the i-th member of the meet (HyperfiniteLengthCategoriesPartIII §4.17(e)). For i ∈ s, D(z(W_s), W′_i) ≤ D(z(W′_i), W′_i), and z(W′_i) = P_i(w(S)) ⊔ z(X), so the term is at most D(P_i(w(S)), P_i(S)) + D(z(X), X) ≤ D(w(S), S) + D(z(X), X) (HyperfiniteLengthCategoriesPartIII §§2.8(b) and 3.14(b)); for i ∉ s it is D(·, ⊤) = 0. Sum (HyperfiniteLengthCategoriesPartII §4.12(b)).

*Needs:* 1.1; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartIII 2.8, HyperfiniteLengthCategoriesPartIII 3.9, HyperfiniteLengthCategoriesPartIII 3.12, HyperfiniteLengthCategoriesPartIII 3.13, HyperfiniteLengthCategoriesPartIII 3.14, HyperfiniteLengthCategoriesPartIII 4.15 and HyperfiniteLengthCategoriesPartIII 4.17; HyperfiniteLengthCategoriesPartIII 2.22 (for the Checks only).

**Checks.**

- *Three members in the plane.* In the finite analogue, computed in the vector spaces of HyperfiniteLengthCategoriesPartIII §2.22(c) with a finite index set, take the subspaces of K² with the dimension, S = K², X = 0, I = {1, 2, 3}, B = id and P_i = A + c_i·id with A = diag(0, 1) and c = (0, −1, 5). Then P_1 = diag(0, 1), P_2 = diag(−1, 0) and P_3 = diag(5, 6) have ranks 1, 1 and 2 (char K = 0), the hypothesis of (b) holds by (c) with t_i = c_i·id, and (b) reads 2·2 ≤ 1 + 1 + 2, an equality.
- *Stability of every subobject matters in (c).* With t_1 = 0 and t_2 = id, (c) gives z = −id, and z⁻¹(W) = W for every W; with t_2 the swap of the coordinates of K² (injective, t_1 − t_2 = −t_2), the line Y = K·(1, 0) has z⁻¹(Y) = K·(0, 1) ≰ Y, so the hypothesis of (b) can fail when t_i does not keep every subobject.

Classification: at S = ⊤ and X = ⊥, (b)–(d) are the pencil inequality for ranks (1.4(c)); 0.20 is the form for strict calculi.

Status: T1. Locator: OAI26lib, ER/Down/Pencil.lean (prefixBound, direction, leading, diff_affine, eval, roughNoise); proved in the collection's Lean development.

### 1.3 Torsion-free objects

(a) Z_G acts on the elements of every object, a·x = scalar(X, a)x, and on the maps X → Y, a·f = scalar(Y, a)∘f; both are Z_G-modules, legally in all arguments, with f(a·x) = a·f(x) and (a·f)x = a·(fx), and the action commutes with the components of pairs, with evaluations and with entries. a·x ∈ U for x ∈ U ∈ Sub X.

(b) X is *torsion-free* (a class) if scalar(X, a) is injective for every a ∈ Z_G with a ≠ 0. If X and Y are torsion-free, so are X × Y, X^I, every subobject U as an object and every quotient X/U. On a torsion-free X: a·x = a·y with a ≠ 0 gives x = y; for a ≠ 0 every x is a·y for some y; and a·x ∈ U with a ≠ 0 gives x ∈ U.

Route (T1).
- (a) a ↦ scalar(X, a) is a ring homomorphism into the endomorphisms, natural in X (VerticalFluxReduction §1.1(b)); proj : X → X/U commutes with scalars and kills exactly U (HyperfiniteLengthCategoriesPartIII §3.14(a)), so proj(a·x) = a·proj(x) = 0 for x ∈ U.
- (b) Componentwise for products and powers (HyperfiniteLengthCategoriesPartIII §§3.10(b) and 4.15(b)); for U by injectivity of inc; an injective endomorphism is bijective (HyperfiniteLengthCategoriesPartIII §3.13(a)), so a· is onto X; on X/U, a· is onto (lift through proj and divide in X), hence bijective (HyperfiniteLengthCategoriesPartIII §3.13(a)); the last claim through proj.

*Needs:* ExtractionOfGaussianFlags §1.1; VerticalFluxReduction 1.1; HyperfiniteLengthCategoriesPartIII 3.10, HyperfiniteLengthCategoriesPartIII 3.13, HyperfiniteLengthCategoriesPartIII 3.14 and HyperfiniteLengthCategoriesPartIII 4.15.

**Checks.**

- *Order two.* If id + id = 0 on an object X with dim X > 0, then scalar(X, 2) = id + id = 0 (VerticalFluxReduction §1.1, Checks) is not injective, and X is not torsion-free, although no nonzero element is killed by an odd scalar. The zero object is torsion-free.
- *Torsion-free objects are divisible.* On a torsion-free X, multiplication by a ≠ 0 is bijective, not only injective: for X/U this is what makes quotients torsion-free, whereas for the group ℤ (not of finite length) 2· is injective and not onto.

Classification: torsion-freeness under the action of Z_G, in the sense of Mathlib's `Module.IsTorsionFree` (multiplication by every regular scalar is injective; in Z_G, a subring of ℤˢ without zero divisors, the regular scalars are the a ≠ 0), with its stability under products, subobjects and quotients of finite length. A comparison: the objects here are not Mathlib modules.

Status: T1. Locator: OAI26lib, ER/Dense/Torsion.lean (num, smul_el, smul_apply, map_smul, legal_hsmul, legal_esmul, fst_smul, snd_smul, eval_smul, entry_smul, smul_mem, Flat, smul_inj, unsmul, the Flat instances, unsmul_mem); proved in the collection's Lean development.

### 1.4 Ranks of pairs, blocks and pencils; capacity and compression

(a) For f : X → Y and g : X → Z: rank⟨f, g⟩ = rank f + dim g(ker f); range copair(f, g) = range f ⊔ range g; rank block(f) = Σ_i rank f_i; rank f^I = #I·rank f; ker f ≤ ker g gives rank g ≤ rank f; rank(f∘g) ≤ min(rank f, rank g); and an entry of a map X^J → Y^I has rank at most the rank of the map.

(b) For p : I → maps X → Y, q : J → maps X → Y and v : X → Y put rows(p, v) = ⟨block p, copi_i v⟩ : X^I → Y^I × Y and cols(q, v) = copair(block q, Π_j v) : X^J × X → Y^J. *Split capacity:* if v(ker p_i) ≤ range q_j for all i and j, then rank rows(p, v) + rank cols(q, v) ≤ Σ_i rank p_i + Σ_j rank q_j + rank v. For a ∈ Z_G: rows(i ↦ p_i + a·p′_i, u + a·v) = rows(p, u) + a·rows(p′, v), and likewise for cols.

(c) *Pencil inequality.* If Y is torsion-free, I is nonempty, t : I → Z_G is injective (not asked to be legal) and the legal family p satisfies p_i = A + t_i·B, then (#I − 1)·rank A ≤ Σ_i rank p_i and (#I − 1)·rank B ≤ Σ_i rank p_i.

(d) If Y is torsion-free, r : I → Z_G and c : J → Z_G have r_i ≠ c_j for all i and j, and rank(u + r_i·v), rank(u + c_j·v) and rank v are all at most z ∈ R_G, then rank rows(i ↦ u + r_i·v, v) + rank cols(j ↦ u + c_j·v, v) ≤ (#I + #J + 1)·z.

(e) *Compression.* If Y is torsion-free, K is nonempty, t : K → Z_G is injective, r and c are as in (d), and for all k, i and j the ranks of u + t_k·p + r_i·(v + t_k·q), of u + t_k·p + c_j·(v + t_k·q) and of v + t_k·q are at most z, then

    (#K − 1)·(rank rows(i ↦ u + r_i·v, v) + rank cols(j ↦ p + c_j·q, q)) ≤ #K·((#I + #J + 1)·z).

Route (T1).
- (a) ker⟨f, g⟩ = ker f ⊓ ker g, and rank–nullity for ⟨f, g⟩, for f, and for g on ker f (HyperfiniteLengthCategoriesPartIII §3.12(c)); copair by elements; range block f = Π_i range f_i (HyperfiniteLengthCategoriesPartIII §4.15(c)) and the dimension of products (HyperfiniteLengthCategoriesPartIII §4.17(c)); f^I is a block of constants (ExtractionOfGaussianFlags §1.1(a)); composites by rank–nullity; an entry is eval∘f∘single.
- (b) W = copi(v)(ker block p) has W ≤ range v and Δ(W) ≤ range block q for the diagonal Δ = Π_j id : Y → Y^J, since an element of W is a sum of elements v(x_i) with x_i ∈ ker p_i. Rank–nullity for Δ on W and on range v, and the modular law on range block q and Δ(range v) (HyperfiniteLengthCategoriesPartIII §3.9(c)), bound rank cols = dim(range block q ⊔ Δ(range v)) by Σ_j rank q_j + rank v − dim W, and (a) bounds rank rows by Σ_i rank p_i + dim W. The identities for a ∈ Z_G by components (1.3(a)).
- (c) T_i = scalar(Y, t_i) keeps every subobject (1.3(a)), and T_i − T_j = scalar(Y, t_i − t_j) is injective (1.3(b)). Apply 1.2(d) with S = ⊤, X = ⊥, z = 0 and n = 0 (D(⊥, W) = 0) for A, and 1.2(b)–(c) for B; D(f(⊤), ⊥) = rank f.
- (d) (b): x ∈ ker(u + r_i·v) gives (c_j − r_i)·vx = (u + c_j·v)x, so vx ∈ range(u + c_j·v) by 1.3(b); then each sum of ranks is at most the residue sum of the constant z (HyperfiniteLengthCategoriesPartII §4.12(b)).
- (e) For each k, rows(i ↦ (u + r_i·v) + t_k·(p + r_i·q), v + t_k·q) = rows(i ↦ u + r_i·v, v) + t_k·rows(i ↦ p + r_i·q, q), likewise for cols, and u + a·p + b·(v + a·q) = u + b·v + a·(p + b·q). Apply (c) to the two pencils in k, whose targets Y^I × Y and Y^J are torsion-free (1.3(b)): its first claim for rows, its second for cols. Then (d) at each k, with u + t_k·p and v + t_k·q in place of u and v, and sum over k.

*Needs:* 1.2; 1.3; ExtractionOfGaussianFlags §1.1; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartIII 3.9, HyperfiniteLengthCategoriesPartIII 3.10, HyperfiniteLengthCategoriesPartIII 3.12, HyperfiniteLengthCategoriesPartIII 4.15, HyperfiniteLengthCategoriesPartIII 4.16 and HyperfiniteLengthCategoriesPartIII 4.17; HyperfiniteLengthCategoriesPartIII 2.22 (for the Checks only).

**Checks.**

- *The pair formula.* For fst, snd : K² → K, rank⟨fst, snd⟩ = 2 = rank fst + dim snd(ker fst) = 1 + 1.
- *The compatibility of (b) is needed.* In the finite analogue in the vector spaces of HyperfiniteLengthCategoriesPartIII §2.22(c), with I = J one point, p = q = 0 and v = id on a line K: v(ker p) = K is not in range q = 0, rank rows(p, v) = rank⟨0, id⟩ = 1 and rank cols(q, v) = rank copair(0, id) = 1, while Σ rank p + Σ rank q + rank v = 1 < 2.
- *Torsion-freeness is needed in (c).* On an object Y with id + id = 0 and dim Y > 0, take t = (0, 2) (injective in Z_G), A = 0 and B = id_Y. Then p_1 = 0 and p_2 = 2·id = 0, and (2 − 1)·rank B = dim Y > 0 = rank p_1 + rank p_2.
- *Distinct parameters.* In the finite analogue, computed in the vector spaces of HyperfiniteLengthCategoriesPartIII §2.22(c) with I = {1, 2, 3}, take K³ with the dimension (char K = 0), A = −diag(0, 1, 2), B = id and t = (0, 1, 2), with the integers acting through K: each p_i = diag(t_i, t_i − 1, t_i − 2) has rank 2, and (c) reads 2·rank B = 6 ≤ 6, an equality, and 2·rank A = 4 ≤ 6.

Comparison: (a) is, for length categories, the calculus of DimensionModulesAndDefinableSubspaces §4.6(b)–(d) for strict calculi.

Status: T1. Locator: OAI26lib, ER/Dense/Catalyst.lean (rank_pair, range_copair, rank_block, rank_pow, rank_kernel, rows, cols, split_capacity, row_affine, col_affine, rank_affine, split_affine, shuffle, compress) and ER/Dense/Split.lean (rank_left, rank_right, rank_entry); proved in the collection's Lean development.

### 1.5 Recovery bounds

(a) If A : X → Y, B : Z → W, pre : Bool → maps X → Z and post : Bool → maps W → Y satisfy post_a∘B∘pre_b = A for a = b and = 0 for a ≠ b, then 2·rank A ≤ rank B. For f : Bool² → maps X → Y, inlet : Bool → maps X → X and outlet : Bool → maps Y → Y put twin(f, inlet, outlet) = Σ_r outlet_r∘(Σ_c f(r, c)∘inlet_c). *Block form:* let A : X^J → Y^I and B : X^K → Y^(I′), let r_b : I → I′ and c_b : J → K be legal for b ∈ Bool, and let inlet(b, ·) and outlet(a, ·) satisfy twin((s, t) ↦ entry_(r_s i, c_t j)B, inlet(b, ·), outlet(a, ·)) = entry_(i,j)A if a = b and 0 otherwise, for all a, b, i and j. Then 2·rank A ≤ rank B.

(b) *Recovery from a pencil.* Let Y be torsion-free, r : I → Z_G injective, τ : I → J any map (not asked to be legal) and a ∈ J such that every j ∈ J is a or some τ(i). If A : X → Y^J and u, v : X → Y^I satisfy eval_i(ux) = eval_a(Ax) − r_i·eval_(τ i)(Ax) and eval_i(vx) = eval_(τ i)(Ax), then #I·rank A ≤ rank rows(i ↦ u + r_i·v, v). If A : X^J → Y and u, v : X^I → Y satisfy u(single_i x) = A(single_a x) − r_i·A(single_(τ i) x) and v(single_i x) = A(single_(τ i) x), then #I·rank A ≤ rank cols(i ↦ u + r_i·v, v). *Entry forms:* for A : X^K → Y^J with entry_(i,k)u = entry_(a,k)A − r_i·entry_(τ i,k)A and entry_(i,k)v = entry_(τ i,k)A, the first bound; for A : X^J → Y^K with entry_(k,i)u = entry_(k,a)A − r_i·entry_(k,τ i)A and entry_(k,i)v = entry_(k,τ i)A, the second.

(c) *Recovery over any small index type.* Let A : X → Y and B : Z → W, and let pre : K → maps X → Z and post : K → maps W → Y be legal families. If post_a∘B∘pre_b = A for a = b and = 0 for a ≠ b (a, b ∈ K), then #K·rank A ≤ rank B. The first claim of (a) is the case K = Bool.

Route (T1).
- (a) read = ⟨post_false, post_true⟩ has range A × range A ≤ range(read∘B), through pre_false x + pre_true x′; the dimension of binary products (HyperfiniteLengthCategoriesPartIII §3.10(b)) and 1.4(a). Block form: pre_b = copi_j(single_(c_false j)∘inlet(b, false) + single_(c_true j)∘inlet(b, true)) and post_a = Π_i(outlet(a, false)∘eval_(r_false i) + outlet(a, true)∘eval_(r_true i)), with the entries of composites (ExtractionOfGaussianFlags §1.1(b)); then the first claim.
- (b) Rows: ker rows ≤ ker A^I. For x in it put f(i, j) = eval_j(Ax_i). The blocks give f(i, a) + (r_i − r_k)·f(i, τk) = 0 for all i and k, and the sum gives Σ_i f(i, τk) = 0. k = i gives f(i, a) = 0; for k ≠ i torsion-freeness gives f(i, τk) = 0 (1.3(b)); then the sum gives f(k, τk) = 0; the cover gives Ax_i = 0. Then 1.4(a), with rank A^I = #I·rank A. Columns: let π be the projection onto Y^I/range cols, torsion-free by 1.3(b); the same vanishing for f(i, j) = π(single_i(A(single_j x))), from π killing the images of (single_i(single_k x), 0) and of (0, single_k x), gives π∘A^I = 0. Entry forms by evaluation.
- (c) Put Q = Π_a post_a : W → Y^K and P = copi_b pre_b : X^K → Z. Then entry_(a,b)(Q∘B∘P) = post_a∘B∘pre_b, so Q∘B∘P = A^K (ExtractionOfGaussianFlags §1.1(a)–(b)), and #K·rank A = rank A^K ≤ rank B by 1.4(a).

*Needs:* 1.3; 1.4; ExtractionOfGaussianFlags §1.1; HyperfiniteLengthCategoriesPartIII 3.10, HyperfiniteLengthCategoriesPartIII 3.12, HyperfiniteLengthCategoriesPartIII 3.14, HyperfiniteLengthCategoriesPartIII 4.15, HyperfiniteLengthCategoriesPartIII 4.16 and HyperfiniteLengthCategoriesPartIII 4.17.

**Checks.**

- *Equality.* For A = id_K, B = id_(K²), pre_b the inclusion of the b-th coordinate and post_a the projection to the a-th, post_a∘B∘pre_b is id_K for a = b and 0 otherwise, and (a) reads 2·1 ≤ 2.
- *The off-diagonal vanishing is needed.* For B = A = id_K and pre = post = id, post_a∘B∘pre_b = A for all a and b, and 2·rank A = 2 > 1 = rank B.
- *K empty and K a point.* For K empty, (c) reads 0 ≤ rank B; for K a point, post∘B∘pre = A gives rank A ≤ rank B, the rank of a composite.

Classification: elementary linear algebra (a map recovered twice through fixed maps has at most half the rank of the map it is recovered from; elimination at distinct parameters).

Status: T1. Locator: OAI26lib, ER/Dense/Split.lean (recover_two, twin, double_bit) and ER/Dense/Fringe.lean (row_recovery, col_recovery, row_cost, col_cost); proved in the collection's Lean development. (c) is written here.

### 1.6 Sums over [n + 1], the urn inequality, improvement walks

(a) For a legal f on [n + 1], with [n] and [n + 1] G-small: Σf = f(0) + Σ_(i<n) f(i + 1) = f(n) + Σ_(i<n) f(i). For a legal f on [2n]: Σf = Σ_(i<n) f(2i) + Σ_(i<n) f(2i + 1).

(b) *Urn inequality.* Let f : [n + 1] → R_G with f ≥ 0, g : [n] → R_G, and u, v ∈ R_G with u ≥ 0, such that u·(i·f(i + 1) + (n − 1 − i)·f(i)) ≤ v·g(i) for every i < n. Then u·((n − 2)·Σf) ≤ v·Σg.

(c) *Improvement walks.* Let n ∈ ℕˢ be such that [n + 1] and the internal maps [n] → S are testable, with S nonempty; let next : X → S → X be internal, and grade : X → ℕˢ, a predicate ok and merit(x) ∈ R_G for ok x be legal. If every ok y with merit(y) > 0 has some s with ok(next y s), grade(next y s) < grade(y) and merit(y) < merit(next y s), then every ok x with grade(x) ≤ n has merit(x) ≤ 0.

Route (T1).
- (a) Residues of internal sums (HyperfiniteLengthCategoriesPartII §§2.7(b) and 4.12) and transfer (HyperfiniteLengthCategories §2.5) of the finite splittings (Mathlib `Finset.sum_range_succ`, `Finset.sum_range_succ'`).
- (b) (n − 2)f(i) = (i − 1)f(i) + (n − 1 − i)f(i). By (a), Σ_(i≤n)(i − 1)f(i) = −f(0) + Σ_(i<n) i·f(i + 1) and Σ_(i≤n)(n − 1 − i)f(i) = −f(n) + Σ_(i<n)(n − 1 − i)f(i). So u·(n − 2)·Σf = u·Σ_(i<n)(i·f(i + 1) + (n − 1 − i)f(i)) − u·(f(0) + f(n)) ≤ v·Σg, as f ≥ 0 and u ≥ 0.
- (c) Suppose merit(x) > 0. On the testable pairs (j, σ), j ≤ n and σ : [n] → S internal, let w(j, σ) be the walk of j steps from x along σ (internal, by transfer) and F(j, σ) = merit(w) if ok w and grade(w) + j ≤ n, and 0 otherwise; F is legal. F attains its maximum (HyperfiniteLengthCategoriesPartII §3.8(e)), which is at least F(0, σ) = merit(x) > 0, at some (j, σ) with ok w. The step s at w has grade(next w s) + j + 1 ≤ grade(w) + j ≤ n, so j < n, and σ changed at j to s (transfer) gives a walk of j + 1 steps with a larger value of F: a contradiction.

*Needs:* HyperfiniteLengthCategories 2.5 and HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategoriesPartII 2.7, HyperfiniteLengthCategoriesPartII 3.8 and HyperfiniteLengthCategoriesPartII 4.12; Mathlib `Finset.sum_range_succ`, `Finset.sum_range_succ'`.

**Checks.**

- *Constant urns.* f ≡ 1 on [n + 1], g ≡ n − 1 and u = v = 1 satisfy the hypothesis with equality (i + (n − 1 − i) = n − 1), and the conclusion (n − 2)(n + 1) ≤ n(n − 1) holds with slack 2 = f(0) + f(n), the two end terms the route drops.
- *Small n.* For n = 0 the hypothesis is empty and the conclusion −2u·f(0) ≤ 0 holds because u, f ≥ 0; the urn inequality says nothing new below n = 3.
- *Grade zero.* For n = 0, an ok x with grade(x) = 0 cannot take a step (no grade is negative), so the hypothesis of (c) forces merit(x) ≤ 0 directly.

Classification: elementary.

Status: T1. Locator: OAI26lib, ER/Dense/Interval.lean (sum_first, sum_last, sum_two, urn) and ER/Dense/Path.lean (descend); proved in the collection's Lean development.

### 1.7 Discrete mean values, slopes, telescoping; cardinal bounds; pocket scales

Let g ≤ G be scales; ≤ₐ and =ₐ are at v(g).

(a) For a legal F : ℕˢ → R_G and a G-moderate n > 0, some i < n has n·(F(i + 1) − F(i)) ≤ F(n) − F(0). *Telescoping:* for a g-moderate n and a legal f with val f(i) + x ≤ₐ val f(i + 1) for i < n, val f(0) + n·x ≤ₐ val f(n). *Slopes,* for a g-moderate c and a legal f: if val f(n) ≤ₐ val f(0) + n·a + c and val f(n) + x ≤ₐ val f(n + 1) for every g-moderate n, then x ≤ₐ a; if val f(0) + n·a − c ≤ₐ val f(n) and val f(n + 1) ≤ₐ val f(n) + x for every g-moderate n, then a ≤ₐ x; and if a, b, c, d, x ∈ R_G with val c and val d g-moderate, f(0) = 0, res(n)·a − c ≤ f(n) ≤ res(n)·b + d and val f(n + 1) =ₐ val(f(n) + x) for every g-moderate n, then val a ≤ₐ val x ≤ₐ val b.

(b) *Telescoping on an interval.* Let a ≤ b with b − a g-moderate, and f : ℝˢ × ℝˢ → R_G with f(a, ·) legal and val f(a, y) ≤ₐ val f(a, x) + val f(x, y) for a ≤ x ≤ y ≤ b. If for every ε ∈ (0, 1] with 1/ε g-moderate some δ ∈ (0, 1] with 1/δ g-moderate has val f(x, y) ≤ₐ ε·δ for all a ≤ x ≤ y ≤ b with y − x ≤ δ, then val f(a, b) ≤ₐ 0. The conclusion holds also if val f(x, y) ≤ₐ C·(y − x)² for a ≤ x ≤ y ≤ b with C g-moderate, or if val f(x, y) ≤ₐ 0 whenever y − x ≤ d, with d > 0 and 1/d g-moderate.

(c) For a legal f : ℕˢ → R_G and n ∈ ℕˢ with n ≼_H 1: f has a maximum on [0, n], and some internal h : ℕˢ → ℝˢ has G-moderate values with res h(i) = f(min(i, n)); so h(i) =ₐ_v(G) val f(i) for i ≤ n.

(d) For internally finite I and J: log|I →ᵢ J|ₕ = |I|ₕ·log|J|ₕ, and the internal predicates on I have log-cardinality |I|ₕ·log 2. Let G be a pocket scale (RestrictionToSynchronizedIntervals §4.12(a)): 1 ≺_v(G) log H, so that log H exceeds every standard power of v(G). If I is G-small and log|J|ₕ is G-moderate, the internal maps I → J form a testable type.

Route (T1).
- (a) Lift F on [0, n] to an internal moderate function ((c) and HyperfiniteLengthCategoriesPartII §2.7(b)), take a least step of the finite telescoping sum by transfer (HyperfiniteLengthCategories §2.5), and pass to residues. Telescoping: at that step x ≤ₐ f(i + 1) − f(i), and n − res n is tiny. Slopes: if x ≤ₐ a fails, then r = (|c| + 1)/(x − a) is g-moderate; at n = ⌈r⌉, f(0) + n·x ≤ₐ f(n) ≤ₐ f(0) + n·a + c with n(x − a) ≥ c + 1, a difference that is not tiny: a contradiction. The lower form by negation, and the sandwich from both.
- (b) If not, put ε = min(1, val f(a, b)/(4 + 2(b − a))) and take δ. The grid t_i = b − iδ, i ≤ ⌊(b − a)/δ⌋, is internal and G-small; let y maximise t ↦ f(a, t) − 2ε(t − a) on it (HyperfiniteLengthCategoriesPartII §3.8(e)). If y − a ≤ δ: f(a, b) − 2ε(b − a) ≤ f(a, y) − 2ε(y − a) ≤ₐ εδ ≤ ε, against 4ε + 2ε(b − a) ≤ f(a, b). Otherwise y − δ is a grid point and f(a, y) ≤ₐ f(a, y − δ) + εδ, which with the maximality of y gives 2εδ ≤ₐ εδ, false as εδ is not tiny. Quadratic form: δ = ε/(|C| + 1). Chunks: δ = min(d, 1).
- (c) [n + 1] is testable (HyperfiniteLengthCategoriesPartII §1.2(e)); HyperfiniteLengthCategoriesPartII §§2.7(b) and 3.8(e)–(f).
- (d) Transfer of |J^I| = |J|^|I| (HyperfiniteLengthCategories §§2.5 and 3.7). |I|ₕ·log|J|ₕ is G-moderate, hence below log H when G is a pocket scale, so the internal cardinality of I →ᵢ J is below H, and the type is testable (HyperfiniteLengthCategoriesPartII §1.2(e)).

*Needs:* HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategories 3.6, HyperfiniteLengthCategories 3.7 and HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 1.2, HyperfiniteLengthCategoriesPartII 2.6, HyperfiniteLengthCategoriesPartII 2.7, HyperfiniteLengthCategoriesPartII 3.8 and HyperfiniteLengthCategoriesPartII 4.12; RestrictionToSynchronizedIntervals 4.12.

**Checks.**

- *A least step, not every step.* For F(i) = i² and n = 2, i = 0 gives 2·(1 − 0) = 2 ≤ F(2) − F(0) = 4, while i = 1 gives 2·3 = 6 > 4: (a) finds a step at most the average, not every step.
- *Function types.* For |I|ₕ = 2 and |J|ₕ = 3 there are 9 maps, and log 9 = 2·log 3; for J empty and I nonempty there are none and log 0 = 0 = |I|ₕ·log 0; for I empty there is one map and log 1 = 0.
- *The pocket condition is needed.* If log H is G-moderate, take m = ⌈(log H)²⌉, which is G-moderate, I = [m], G-small, and J = [2]. Then |I →ᵢ J|ₕ = 2^m ≥ H^(log 2·log H), which exceeds H^c for every standard c because log H is infinite; so I →ᵢ J is not testable, and the conclusion of (d) fails at such a scale.

Classification: elementary (discrete mean value, telescoping on an interval, counting of maps).

Status: T1. Locator: OAI26lib, RC/Lens/LocalNat.lean (Legal.nat_step, telescope_nat, slope_upper, slope_lower, slope_sandwich), RC/Lens/Local.lean (telescope_interval, telescope_quadratic, telescope_chunk), RC/NSA/Range.lean (Legal.maxNat, Legal.liftNat, Legal.approxNat), RC/NSA/Pouch.lean (log_card_fun, log_card_IPred, Scale.pocket_fun) and RC/NSA/Pocket.lean (Pocket); proved in the collection's Lean development.

### Examples

Pencils A + c_i·id of diagonal maps of K^n; rows and columns of a pencil; the recovery of a map from two coordinate copies; constant urns; the steps of F(i) = i²; function types between small internal types.

### Dependencies

1.1 uses HyperfiniteLengthCategoriesPartII 4.12 and HyperfiniteLengthCategoriesPartII 4.13 and HyperfiniteLengthCategoriesPartIII 2.8, HyperfiniteLengthCategoriesPartIII 3.14 and HyperfiniteLengthCategoriesPartIII 4.15, and HyperfiniteLengthCategoriesPartIII 2.22 for its Checks. 1.2 uses 1.1, HyperfiniteLengthCategoriesPartII 4.12 and HyperfiniteLengthCategoriesPartIII 2.8, HyperfiniteLengthCategoriesPartIII 3.9, HyperfiniteLengthCategoriesPartIII 3.12, HyperfiniteLengthCategoriesPartIII 3.13, HyperfiniteLengthCategoriesPartIII 3.14, HyperfiniteLengthCategoriesPartIII 4.15 and HyperfiniteLengthCategoriesPartIII 4.17, and HyperfiniteLengthCategoriesPartIII 2.22 for its Checks. 1.3 uses ExtractionOfGaussianFlags §1.1, VerticalFluxReduction 1.1 and HyperfiniteLengthCategoriesPartIII 3.10, HyperfiniteLengthCategoriesPartIII 3.13, HyperfiniteLengthCategoriesPartIII 3.14 and HyperfiniteLengthCategoriesPartIII 4.15. 1.4 uses 1.2, 1.3, ExtractionOfGaussianFlags §1.1, HyperfiniteLengthCategoriesPartII 4.12 and HyperfiniteLengthCategoriesPartIII 3.9, HyperfiniteLengthCategoriesPartIII 3.10, HyperfiniteLengthCategoriesPartIII 3.12, HyperfiniteLengthCategoriesPartIII 4.15, HyperfiniteLengthCategoriesPartIII 4.16 and HyperfiniteLengthCategoriesPartIII 4.17, and HyperfiniteLengthCategoriesPartIII 2.22 for its Checks. 1.5 uses 1.3, 1.4, ExtractionOfGaussianFlags §1.1 and HyperfiniteLengthCategoriesPartIII 3.10, HyperfiniteLengthCategoriesPartIII 3.12, HyperfiniteLengthCategoriesPartIII 3.14 and HyperfiniteLengthCategoriesPartIII 4.15, HyperfiniteLengthCategoriesPartIII 4.16 and HyperfiniteLengthCategoriesPartIII 4.17. 1.6 uses HyperfiniteLengthCategories 2.5 and HyperfiniteLengthCategories 3.8 and HyperfiniteLengthCategoriesPartII 2.7, HyperfiniteLengthCategoriesPartII 3.8 and HyperfiniteLengthCategoriesPartII 4.12, and Mathlib `Finset.sum_range_succ` and `Finset.sum_range_succ'`. 1.7 uses HyperfiniteLengthCategories 2.5 and HyperfiniteLengthCategories 3.6, HyperfiniteLengthCategories 3.7 and HyperfiniteLengthCategories 3.8, HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 1.2, HyperfiniteLengthCategoriesPartII 2.6, HyperfiniteLengthCategoriesPartII 2.7, HyperfiniteLengthCategoriesPartII 3.8 and HyperfiniteLengthCategoriesPartII 4.12 and RestrictionToSynchronizedIntervals 4.12.

## Layer 2: Readings of integer letters and their vanishing

A runner reads integer letters, arrays indexed by pairs of bit words, as maps, and its rules say that one more bit of the words is recovered twice from the four readings of the subletters. This layer scores the readings of rectangles of letters by the rank of their matrix, proves that peeling a bit at least quadruples a total of scores while one compression step loses little, and concludes by an improvement walk that the readings vanish at a ready depth.

### 2.8 Letters, readings and scores

(a) *Letters.* A letter is a map from pairs of finite bit words to ℤ, a sheet a map ℕ × ℕ → letters, and a stack a map ℕ → sheets; hyperletters, hypersheets and hyperstacks are their internal versions (HyperfiniteLengthCategories §2.4). bit(A, s, t)(u, v) = A(s·u, t·v), with s put in front of u (Conventions); unfold(F)(i, j) = bit(F(⌊i/2⌋, ⌊j/2⌋), i mod 2, j mod 2); and pack(m, n, t, z, A, B) = V if z = 0 and U + (z − 1)·V otherwise, where V(i, j) = A(i, j) + t·B(i, j) and U(i, j) = A(m, j) − i·A(i, j) + t·(B(i, n) − (m + j)·B(i, j)). All are transferred to ℕˢ.

(b) *Runners and their rules.* A runner from X to Y is a legal read : ℕˢ × hyperletters → maps X → Y. It obeys the rules at k ∈ ℕˢ if read(0, A) = 0 for every A; for d ≤ k, read(d, ·) is additive and read(d, a·A) = a·read(d, A) for a ∈ Z_G; and for d < k some inlet : Bool² → maps X → X and outlet : Bool² → maps Y → Y, independent of A, have twin((s, t) ↦ read(d, bit(A, s, t)), inlet(b, ·), outlet(a, ·)) = read(d + 1, A) for a = b and = 0 for a ≠ b, for all a, b and A (twin as in 1.5(a)).

(c) *Blocks and scores.* For G-moderate m and n, block(d, m, n, F) : X^[n] → Y^[m] is the matrix (i, j) ↦ read(d, F(i, j)), and score(d, m, n, F) = rank block(d, m, n, F) ≥ 0, legal. Under the rules at k: read(d, A − B) = read(d, A) − read(d, B) for d ≤ k; score(0, m, n, F) = 0; and for d < k and G-moderate m′ ≥ 2m and n′ ≥ 2n, 2·score(d + 1, m, n, F) ≤ score(d, m′, n′, unfold F).

Route (T1). A zero matrix has rank 0 (HyperfiniteLengthCategoriesPartIII §5.18(a)). Doubling: 1.5(a), block form, with r_b(i) = 2i + b and c_b(j) = 2j + b, as unfold(F)(2i + s, 2j + t) = bit(F(i, j), s, t) (transfer, HyperfiniteLengthCategories §2.5), and the rule of recovery for the entries.

*Needs:* 1.3; 1.4; 1.5; ExtractionOfGaussianFlags §1.1; HyperfiniteLengthCategories 2.4 and HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategoriesPartIII 5.18.

**Checks.**

- *The sample at infinity.* pack(m, n, t, 0, A, B) = A + t·B, while pack(m, n, t, 1, A, B) = U, the endpoint combination: z = 0 does not read as the sample z − 1 = −1.
- *The order of a doubled block.* For a block of one letter (m = n = 1) and m′ = n′ = 2, block(d, 2, 2, unfold F) has the four entries read(d, bit(F(0, 0), s, t)), (s, t) ∈ Bool², and the rule of recovery makes its rank at least twice rank read(d + 1, F(0, 0)).

Status: T1. Locator: OAI26lib, ER/Dense/Shrink.lean (Letter, Sheet, bit, hbit, unfoldBit, packBit, letter, expandSheet, shrinkSheet, scaleLetter, Runner, Rules, block, block_entry, score, nonneg, score_zero, score_double) and ER/Dense/Fold.lean (sub); proved in the collection's Lean development.

### 2.9 One compression step

Let Y be torsion-free, the runner obey the rules at k, d ≤ k, and m, n and l be G-moderate with l > 0; let z ∈ R_G and let A, B be hypersheets with score(d, m, n, pack(m, n, t, x, A, B)) ≤ z for every t < l and x ≤ m + n. Then

    (l − 1)·(m·score(d, m + 1, n, A) + n·score(d, m, n + 1, B)) ≤ l·((m + n + 1)·z).

On the way, with A_r(i, j) = A(m, j) − i·A(i, j), B_c(i, j) = B(i, n) − (m + j)·B(i, j) and blocks at (d, m, n): m·score(d, m + 1, n, A) ≤ rank rows(i ↦ block A_r + i·block A, block A); n·score(d, m, n + 1, B) ≤ rank cols(j ↦ block B_c + (m + j)·block B, block B); block pack(m, n, t, x + 1, A, B) = block A_r + t·block B_c + x·(block A + t·block B); and block pack(m, n, t, 0, A, B) = block A + t·block B.

Route (T1). Rows: 1.5(b), entry form, for block(d, m + 1, n, A), with τ(i) = i, a = m (each index ≤ m is m or below m) and r_i = i, by the rules. Columns: the same with r_j = m + j. The expansions entrywise, by the rules. The step: 1.4(e) with u = block A_r, v = block A, p = block B_c, q = block B, r_i = i (i < m), c_j = m + j (disjoint from the r_i) and t_k = k (k < l); its hypotheses are the scores of the packs at x = i + 1, x = m + j + 1 and x = 0, all at most m + n; then the two bounds.

*Needs:* 1.3; 1.4; 1.5; 2.8.

**Checks.**

- *One parameter.* For l = 1 the left side is 0 and the claim is 0 ≤ (m + n + 1)·z, true as scores are ≥ 0: compression gains nothing from a single sample, as the factor l − 1 says.

Status: T1. Locator: OAI26lib, ER/Dense/Fold.lean (points, pts_inj, endRow, endCol, row_bound, col_bound, expansion, expansion_zero, score_step); proved in the collection's Lean development.

### 2.10 Totals over shapes

For G-moderate n put total(d, n, F) = Σ_(i<n) score(d, i, n − 1 − i, F_i); twice(F)_i = unfold(F_⌊i/2⌋); seeds(w, l) = the internal maps [w] → [l] × [w]; and down(n, F, σ)_i = pack(i, n − 1 − i, σ(i)₁, σ(i)₂, F_(i+1), F_i) for i < w and 0 otherwise. Under the rules at k:

(a) 4·total(d + 1, n, F) ≤ total(d, 2n, twice F) for d < k;

(b) if Y is torsion-free, d ≤ k, and n < w and l > 0 are G-moderate, some σ ∈ seeds(w, l) has (l − 1)·((n − 2)·total(d, n + 1, F)) ≤ (l·n)·total(d, n, down(n, F, σ));

(c) (no rules needed) rank read(d, A) ≤ total(d, n, const A) for n ≥ 3, const A being the stack of constant sheets A;

(d) total(0, n, F) = 0.

Route (T1).
- (a) 1.6(a) splits the shapes of 2n into those at 2i and 2i + 1, each the unfolding of F_i in a shape at least twice i × (n − 1 − i); 2.8(c) twice.
- (b) For i < n choose v(i) maximising the score of pack(i, n − 1 − i, ·, ·, F_(i+1), F_i) on [l] × [w] (HyperfiniteLengthCategoriesPartII §3.8(f)), and an internal σ extending v. 2.9 at (i, n − 1 − i), with z the maximum (every x ≤ n − 1 < w occurs), gives (l − 1)(i·f(i + 1) + (n − 1 − i)·f(i)) ≤ l·n·g(i), f and g being the scores of the two totals; then 1.6(b).
- (c) An entry of the shape 1 × (n − 2) (1.4(a)); scores are ≥ 0.
- (d) 2.8(c).

*Needs:* 1.3; 1.4; 1.6; 2.8; 2.9; HyperfiniteLengthCategoriesPartII 3.8 and HyperfiniteLengthCategoriesPartII 4.12.

**Checks.**

- *The shapes of a total.* total(d, 3, F) = score(d, 0, 2, F_0) + score(d, 1, 1, F_1) + score(d, 2, 0, F_2), and the shapes 0 × 2 and 2 × 0 have score 0; so for n = 3 only the 1 × 1 block of F_1 counts, which is (c) at n = 3.

Status: T1. Locator: OAI26lib, ER/Dense/Sweep.lean (Stack, layer, opp, entry, total, twice, total_twice, Seeds, down, total_down, monoStack, total_init, total_zero); proved in the collection's Lean development.

### 2.11 Vanishing of readings

For k ∈ ℕˢ put b_k = 100(k + 1), w_k = 2b_k, shots(k) = w_k² and coins(k) = seeds(w_k, shots(k)). A state (d, n, F) is *good* if d ≤ k and b_k ≤ n ≤ w_k; budget(d, n) = d·w_k + n and steps(k) = budget(k, b_k). k is *ready at G* if k is G-moderate and the internal maps [steps(k)] → coins(k) form a testable type. Put den(b, n, d) = (n − 2)(n − 3)(b + 20d), merit(d, n, F) = total(d, n, F)/den(b_k, n, d), and next(d, n, F, σ) = (d − 1, w_k, twice F) if n = b_k and (d, n − 1, down(n − 1, F, σ)) otherwise.

**Theorem.** If Y is torsion-free, the runner obeys the rules at k and k is ready at G, then read(k, A) = 0 for every hyperletter A.

Route (T1). Write b = b_k. Good states have d and n G-moderate, and den > 0 for b, n ≥ 100. If u > 0, s, t, p > 0, t·p < s·q and q·u ≤ p·v, then u/s < v/t.
- *Peeling* (n = b and d + 1 ≤ k, so 100d ≤ b): 2.10(a), with q = 4 and p = 1, since 4·den(b, b, d + 1) − den(b, 2b, d) = 70b² − 382b + 480 − 200bd + 360d ≥ 68b² − 382b + 480 > 0. The budget drops: (d + 1)·w_k + b > d·w_k + w_k.
- *Shrinking* (state (d, n + 1, F) with b ≤ n < w_k): 2.10(b) with w = w_k, l = shots(k), p = l·n and q = (l − 1)(n − 2). After division by (n − 2)(b + 20d) > 0, t·p < s·q reads (n − 3)·n·l < (n − 1)(n − 2)(l − 1), and (n − 1)(n − 2)(l − 1) − n(n − 3)·l = 2l − n² + 3n − 2 > 0 as l ≥ (n + 1)² > n². The budget drops by 1.
- At n = b a state of positive merit has d > 0, by 2.10(d). So every good state of positive merit advances, with a smaller budget and a larger merit; 1.6(c), from the state (k, b, const A) of budget steps(k) ([steps(k) + 1] being small, the maps testable by readiness and coins(k) nonempty), gives merit ≤ 0, so total(k, b, const A) ≤ 0 and rank read(k, A) ≤ 0 by 2.10(c) (b ≥ 3), and read(k, A) = 0 (HyperfiniteLengthCategoriesPartIII §5.18(a)).

*Needs:* 1.3; 1.6; 2.8; 2.10; HyperfiniteLengthCategoriesPartII 1.2 and HyperfiniteLengthCategoriesPartII 2.7; HyperfiniteLengthCategoriesPartIII 5.18.

**Checks.**

- *The peeling margin, computed.* At b = 100 and d = 0: 4·den(100, 100, 1) = 4·98·97·120 = 4 562 880 and den(100, 200, 0) = 198·197·100 = 3 900 600, with difference 662 280 = 70·100² − 382·100 + 480.
- *The shrinking margin, computed.* At n = 100 and l = 200² = 40 000: 2l − n² + 3n − 2 = 80 000 − 10 000 + 300 − 2 = 70 298 > 0. With a single sample, l = 1, the margin 2 − n² + 3n − 2 = −n(n − 3) is negative for every n ≥ 4: a bounded number of samples does not make the merit increase, which is why shots(k) grows like w_k².
- *Depth zero.* For k = 0, b_0 = 100, w_0 = 200, steps(0) = 100, and read(0, A) = 0 already by the first rule.

Classification: new in form; the manuscript proves its counterpart differently (What the manuscripts state, (2)).

Status: T1. Locator: OAI26lib, ER/Dense/Race.lean (den, faster, cost_pos, peel_num, shrink_num, base, width, shots, Coins, State, Good, budget, steps, Ready, size, merit, next, Advances, adv_peel, adv_shrink, advance, vanish); proved in the collection's Lean development.

### Examples

A runner reading letters as constant maps; the doubled block of one letter; the totals of a constant stack; the peeling and shrinking margins at b = 100.

### Dependencies

2.8 uses 1.3, 1.4, 1.5, ExtractionOfGaussianFlags §1.1, HyperfiniteLengthCategories 2.4 and HyperfiniteLengthCategories 2.5 and HyperfiniteLengthCategoriesPartIII 5.18. 2.9 uses 1.3, 1.4, 1.5 and 2.8. 2.10 uses 1.3, 1.4, 1.6, 2.8, 2.9 and HyperfiniteLengthCategoriesPartII 3.8 and HyperfiniteLengthCategoriesPartII 4.12. 2.11 uses 1.3, 1.6, 2.8, 2.10, HyperfiniteLengthCategoriesPartII 1.2 and HyperfiniteLengthCategoriesPartII 2.7 and HyperfiniteLengthCategoriesPartIII 5.18.

## Layer 3: Stability under all hyperintegers

A subobject kept by the scalars of a few towers 2^(2^j) is kept by every hypernatural below the next tower: each hypernatural is split in base 2m·2^(2^j) into a fork, a pencil step whose children are smaller, and the descent along forks, an improvement walk, carries stability from the leaves up.

### 3.12 Forks and descent of stability

Let U ∈ Sub X. For f : X → X, a G-moderate m > 0 and child : [m] → maps X → X, a *fork* is a triple (a, b, z) of endomorphisms with z(U) ≤ U, f = a + z∘b, child_i = a + i·b and z∘child_i = child_i∘z for every i; loss(U, f) = D(f(U), U).

(a) If X is torsion-free and f has a fork with legal children, some i has (m − 1)·loss(U, f) ≤ m·loss(U, child_i).

(b) Put samples(k) = 4k + 4, and call k *fork-ready at G* if k is G-moderate and the internal maps [k] → [samples(k)] form a testable type. Let X be torsion-free, k fork-ready, S an internal type, ok : ℕˢ × S → Prop and op : S → maps X → X legal, and next : ℕˢ × S × [samples(k)] → S internal, such that op(x)(U) ≤ U when ok(0, x), and, for j < k and ok(j + 1, x), ok(j, next(j, x, i)) for every i and op(x) has a fork with children i ↦ op(next(j, x, i)). Then ok(k, x) gives op(x)(U) ≤ U.

Route (T1).
- (a) 1.2(d) with both subobjects of 1.2 equal to U, t_i = scalar(X, i) (keeping every subobject, with injective differences by torsion-freeness, 1.3), the fork's z, and n = 0: by 1.2(e) with w = z the noise is at most m·2·D(z(U), U) = 0. Then the sum of the m losses of the children is at most m times their maximum (HyperfiniteLengthCategoriesPartII §§3.8(e) and 4.12(b)).
- (b) merit(j, x) = (k + 1 − j)·loss(U, op x) on the pairs with j ≤ k and ok(j, x); 1.6(c) with grade j and steps (j, x, i) ↦ (j − 1, next(j − 1, x, i)). At j = 0 the merit is 0. At j = l + 1 with positive merit, (a) gives a child with (m − 1)·u ≤ m·u′ (u and u′ the losses), and (k − l)·m < (k + 1 − l)(m − 1) for m = 4k + 4, the difference being 4k + 3 − (k − l) > 0; so the merit increases. Hence loss(U, op x) ≤ 0, that is op(x)(U) ≤ U (HyperfiniteLengthCategoriesPartIII §3.9(c)).

*Needs:* 1.2; 1.3; 1.6; HyperfiniteLengthCategoriesPartII 3.8 and HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartIII 3.9.

**Checks.**

- *The merit increase, computed.* For k = 2, m = samples(2) = 12 and l = 0: (k − l)·m = 24 < (k + 1 − l)(m − 1) = 33.
- *Too few samples.* With m = k + 1 in place of 4k + 4, at l = 0 the two sides are k(k + 1) and (k + 1)k, equal: the merit need not increase, and the descent stalls. The margin needs m > k + 1.
- *One child.* For m = 1, (a) reads 0 ≤ loss(U, child_0), which holds for every fork.

Comparison: loss(U, A) is the leakage under a matrix of OAI26BSD, Definition 3.62 (p. 85).

Status: T1. Locator: OAI26lib, ER/Dense/Polar.lean (Fork, loss, legal_loss, pick, faster, samples, Ready, Ready.samples_mod, stable); proved in the collection's Lean development.

### 3.13 Legal ℤˢ-module structures and towers

A *legal ℤˢ-module structure* on X (the family's later parts call it a turnstile) is a legal ring homomorphism act from ℤˢ to the ring of endomorphisms of X (HyperfiniteLengthCategoriesPartIII §3.13(c)): maps act(a) : X → X with act(1) = id, act(a + b) = act(a) + act(b) and act(ab) = act(a)∘act(b).

(a) A legal f : Z_G → maps X → X with f(0) = 0 and f(a + 1) = f(a) + id is scalar(X, ·). So act(a) = scalar(X, a) for a ∈ Z_G, act(a)(U) ≤ U for a ∈ Z_G and U ∈ Sub X, act(0) = 0, and act(a·x) = a·act(x).

(b) Put tower(j) = 2^(2^j). Let X be torsion-free, k fork-ready at G (3.12(b)) and act(tower(j))(U) ≤ U for every j < k. Then act(x)(U) ≤ U for every x ∈ ℕˢ with x < tower(k). If moreover act(N) = 0 for some N ∈ ℕˢ with 0 < N ≤ tower(k), then act(x)(U) ≤ U for every x ∈ ℤˢ.

Route (T1).
- (a) Constancy (VerticalFluxReduction §1.1(b)) applied to f − scalar; then 1.3(a).
- (b) 3.12(b) with S = ℕˢ, ok(j, x): x < 4m·tower(j) (m = samples(k)), op = act, next(j, x, i) = (x mod B) + i·⌊x/B⌋ with B = 2m·tower(j). Leaves: x < 8m is G-moderate, and (a) applies. Fork of act(x) for x < 4m·tower(j + 1) = 4m·tower(j)²: a = act(x mod B), b = act(⌊x/B⌋) and z = act(B) = act(2m)∘act(tower(j)), which keeps U; the children act((x mod B) + i·⌊x/B⌋) = a + i·b commute with z. ok: with e = tower(j), x mod 2me < 2me and i·⌊x/2me⌋ ≤ m·2e, so each child is below 4me. Integers: x = a + N·b with 0 ≤ a < N (transfer), and act(x) = act(a).

*Needs:* 1.3; 3.12; VerticalFluxReduction 1.1; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategoriesPartIII 3.13.

**Checks.**

- *A split, computed.* For k = 1, m = samples(1) = 8, j = 0 < k and e = tower(0) = 2: B = 2m·e = 32, and x = 100 < 4m·tower(1) = 128 splits as 100 mod 32 = 4 and ⌊100/32⌋ = 3; the children 4 + 3i (i < 8) are 4, 7, 10, …, 25, all below 4me = 64. At k = 0 no level j < k exists, and the descent forks nothing.
- *Reduction modulo N.* If act(5) = 0, then −7 = 3 + 5·(−2) gives act(−7) = act(3).

Classification: the x with act(x)(U) ≤ U are closed under sums and products, so for standard x the claim is immediate from act(1) = id; for hyperintegers that induction is not available, and the descent of 3.12 replaces it.

Status: T1. Locator: OAI26lib, ER/Dense/Turnstile.lean (Turnstile, scalar_rigid, zero, small, scale, small_image, tower, split_bound, nat_stable, stable); proved in the collection's Lean development.

### Examples

The forks of a hypernatural below 4m·tower(j + 1) in base 2m·tower(j); the scalars of an action of ℤˢ that factors through ℤˢ/N.

### Dependencies

3.12 uses 1.2, 1.3, 1.6, HyperfiniteLengthCategoriesPartII 3.8 and HyperfiniteLengthCategoriesPartII 4.12 and HyperfiniteLengthCategoriesPartIII 3.9. 3.13 uses 1.3, 3.12, VerticalFluxReduction 1.1, HyperfiniteLengthCategories 2.5 and HyperfiniteLengthCategoriesPartIII 3.13.

## Layer 4: Stability under all grid matrices

A finite set laid out by address bits carries partial permutation matrices that flip one bit or match a sector; with them, every integer matrix is recovered from the matrices run(d, A) of letters, and storing a subobject becomes a runner. The vanishing of readings then gives stability under every integer matrix from a menu of 8(depth + 1) paddles and the scalars.

### 4.14 Layouts of a finite set

Let I be finite and nonempty. A *partial permutation* μ of I is a partial equivalence of I with itself (Mathlib `PEquiv` I I), given by its domain picks ⊆ I and a map point : I → I injective on picks; its matrix over ℤ is M_μ = `PEquiv.toMatrix` μ, so that M_μ(i, j) = 1 if picks(i) and j = point(i), and 0 otherwise. By `PEquiv.toMatrix_mul_apply`, `PEquiv.mul_toMatrix_apply` and `PEquiv.toMatrix_symm`, (M_μ·A·M_νᵀ)(i, j) = A(μ.point(i), ν.point(j)) if μ.picks(i) and ν.picks(j), and 0 otherwise; M_μ and M_μᵀ are 0-guarded (RestrictionSpacesOfStations §1.3). A *layout* of I with k bits consists of side : I → Bool and code : I → words of length k, with (side, code) injective, and find(w), an index of side false and code w, for every word w of length k.

(a) A layout with k = ⌊log₂|I|⌋ bits exists.

(b) low(d, i) is the first d bits of code(i), reversed; high(d, i) the bits of code(i) from d on; tone(d, i) bit d of code(i). run(d, A)(i, j) = A(low(d, i), low(d, j)) if side(i) = side(j) = false and high(d, i) = high(d, j), and 0 otherwise; run(d, ·) is additive and ℤ-linear. end(s) picks the indices of side s and points to find(code(i)); run(0, A) = A(∅, ∅)·M_end(false). flip(d, s, a) picks the indices i of side false with tone(d, i) = s and points to find(code(i) with bit d set to a).

(c) For d < k: Σ_(s,t) M_flip(d,s,a)·run(d, bit(A, s, t))·M_flip(d,t,b)ᵀ = run(d + 1, A) if a = b, and 0 otherwise.

(d) For every integer matrix M on I: Σ_(s,t) M_end(s)·run(k, M_st)·M_end(t)ᵀ = M, where M_st(u, v) = M(in(s, u), in(t, v)) and in(s, w) is the index of side s and code w reversed (a fixed index if there is none).

(e) *Every semiring.* Let R be a semiring, letters with values in R be maps from pairs of words to R, M_μ = `PEquiv.toMatrix` μ over R, and run(d, A) for such letters be defined as in (b). Then run(d, ·) is additive and R-linear, run(0, A) = A(∅, ∅)·M_end(false), and the identities (c) and (d) hold for every letter with values in R and every matrix M on I over R. (b)–(d) are the case R = ℤ.

Route (T1).
- (a) 2^k ≤ |I| < 2^(k+1) (Mathlib `Nat.pow_log_le_self`, `Nat.lt_pow_succ_log_self`), and I ≅ words ⊔ [|I| − 2^k], the second summand embedded into the words.
- (b)–(e) Entrywise from the formula for M_μ·A·M_νᵀ, which holds over every semiring (the lemmas cited ask a `NonAssocSemiring`): each entry of either side is a sum with at most one nonzero term, a product of 0/1 entries with one entry of A or M. flip(d, s, a) sets bit d, keeps low(d) and has high(d, point i) = a·high(d + 1, i); end(s) matches the sector s with the primary sector by code.

*Needs:* 2.8; RestrictionSpacesOfStations §1.3; Mathlib `Matrix`, `PEquiv`, `PEquiv.toMatrix`, `PEquiv.toMatrix_mul_apply`, `PEquiv.mul_toMatrix_apply`, `PEquiv.toMatrix_symm`, `Nat.log`, `Nat.pow_log_le_self`, `Nat.lt_pow_succ_log_self`.

**Checks.**

- *A layout of five points.* For |I| = 5, k = ⌊log₂ 5⌋ = 2: four indices of side false carry the codes 00, 01, 10 and 11, and the fifth has side true and any code. No layout with 3 bits exists, since find would need 8 indices of side false.
- *run at depth 0.* low(0, i) is the empty word and high(0, i) = code(i), so run(0, A)(i, j) = A(∅, ∅) exactly when i = j has side false, the diagonal of the primary sector: run(0, A) = A(∅, ∅)·M_end(false).
- *The sandwich on two points.* For I = {1, 2}, μ the swap and ν the partial permutation picking 1 with point 1, (M_μ·A·M_νᵀ)(i, j) is A(μ(i), 1) for j = 1 and 0 for j = 2; reading the formula with μ.point(j) and ν.point(i) exchanged would give A(1, μ(j)), another matrix whenever A(2, 1) ≠ A(1, 2).
- *A semiring without negatives.* Over the Boolean semiring ({0, 1} with max and min), (c) reads as a statement about relations: the four sandwiched readings of the subletters join to run(d + 1, A) for a = b and to the empty relation for a ≠ b.

Classification: elementary. The general (e) is written here.

Status: T1. Locator: OAI26lib, ER/Dense/Layout.lean (Mic, mat, left, right, sandwich, mat_guard, mat_guard', Layout, exists_layout, tone, low, high, low_succ, run, run_add, run_smul, endMic, run_zero, flipMic, flipped, child, recovery, input, input_eq, spanLetter, span); proved in the collection's Lean development, Mic being its structure for a partial permutation.

### 4.15 Paddles; stability under all grid matrices

(a) *Paddles of a station.* Let z be station parameters (RestrictionSpacesOfStations §1.7) with coords = L × arch(k) (RestrictionSpacesOfStationsPartII §1.3(a)); depth = ★⌊log₂|coords|⌋; fix an internal layout of coords with depth bits (4.14(a), transferred). The paddles are [depth + 1] × Bool³, 8(depth + 1) in number; the paddle (e, s, a, r) is M_μ, or M_μᵀ if r, with μ = end(s) if e = depth and μ = flip(e, s, a) otherwise, in the integer grid (RestrictionSpacesOfStationsPartIII §2.7(a)), and its gloss is 0-scoped. run(d, A), the identities 4.14(c)–(d) and the linearity of run transfer, and run(0, A) = x·M_end(false) for some x ∈ ℤˢ.

(b) *Paddle actions.* A legal module structure on an object X over the integer grid (the family's later parts call it a paddle action) is a legal ring homomorphism act from the integer grid to the endomorphisms of X: maps act(M) : X → X with act(1) = id, act(M + N) = act(M) + act(N) and act(MN) = act(M)∘act(N). x ↦ act(x·1) is a legal ℤˢ-module structure (3.13), and act(x·M) = act(x·1)∘act(M).

(c) *Strain.* For U ∈ Sub X, strain(M) = proj∘act(M)∘inc : U → X/U. M *stores* U if act(M)(U) ≤ U, which holds if and only if strain(M) = 0. strain is additive and Z_G-homogeneous, and strain(AMB) = quo(act A)∘strain(M)∘sub(act B) when A and B store U.

(d) U is *loaded* if every paddle stores U and act(x·1)(U) ≤ U for every x ∈ ℤˢ.

(e) **Theorem.** If X is torsion-free, U is loaded and depth is ready at G (2.11), every integer grid matrix stores U.

(f) *Every index type.* Let I be a nonempty internally finite internal type of the lowest universe with an internal layout of depth(I) = ★⌊log₂|I|ₕ⌋ bits (4.14(a), transferred), let its paddles be [depth(I) + 1] × Bool³ with the matrices of (a), and let act be a legal ring homomorphism from the internal ring of integer I × I matrices to the endomorphisms of X. If X is torsion-free, U ∈ Sub X is stored by every paddle and by act(x·1) for every x ∈ ℤˢ, and depth(I) is ready at G, then every internal integer I × I matrix stores U. (e) is the case I = coords.

Route (T1). It is written for (f); (a)–(e) are its case I = coords, the integer grid being the internal ring of integer coords × coords matrices (RestrictionSpacesOfStationsPartIII §2.7(a)). The runner read(d, A) = strain(run(d, A)), with values in X/U, torsion-free by 1.3(b), obeys the rules at depth (2.8(b)): the zero rule by run(0, ·) and loading; additivity and homogeneity by the laws of run and 3.13(a); recovery with inlet(b, t) = sub(act M_flip(d,t,b)ᵀ) and outlet(a, s) = quo(act M_flip(d,s,a)), by 4.14(c) and the formula for strain(AMB), the flips being paddles. 2.11 gives strain(run(depth, A)) = 0 for every hyperletter A; 4.14(d) and the same formula for the end paddles give strain(M) = 0. The paddles' glosses are 0-guarded by 4.14 (RestrictionSpacesOfStations §1.3 transferred). Nothing in the route uses the station beyond its index type.

*Needs:* 1.3; 2.8; 2.11; 3.13; 4.14; RestrictionSpacesOfStations §§1.3 and 1.7; RestrictionSpacesOfStationsPartII §1.3; RestrictionSpacesOfStationsPartIII §2.7; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategoriesPartIII 3.14.

**Checks.**

- *Counting paddles.* For |coords| = 6 (three lanes over a station field of degree 2; |coords| = |L|·#arch(k) is always even, the station field being totally complex, RestrictionSpacesOfStations §1.7(b)), depth = ⌊log₂ 6⌋ = 2 and the menu has 8·3 = 24 entries: 8 entries with e = depth (M_end(s) and its transpose for each s, each listed for both values of a, which does not enter; M_end(false), the diagonal projector onto the indices of side false, is its own transpose, so these 8 entries are 3 matrices) and 16 entries with e < depth, the 8 bit flips flip(e, s, a) and their transposes.
- *Storing is the vanishing of the strain.* For M = 1, strain(1) = proj∘inc = 0, and 1 stores every U; for X = K² (with the dimension), U a line and M a matrix moving U, proj∘M∘inc is a nonzero map U → X/U.
- *The coordinates of a station need not be small.* coords = L × arch(k) with L of any size, so |coords| need not be G-moderate; (f) asks only that I be internally finite, as the readiness of depth(I) is what the route uses. A form of (f) for G-small I would not contain (e).

Classification: the matrices that store U contain 1 and are closed under sums and composites, and partial permutation matrices with scalars generate the integer matrices, so for a standard index set the theorem is immediate; here the words needed have hyperfinite length, and the route through the vanishing of readings (2.11) replaces that induction.

Status: T1. Locator: OAI26lib, ER/Dense/Paddle.lean (depth, layouts, spot, paddles, run, paddle, paddle_guard, card_paddles, wing, finial, wing_eq, finial_eq, flourish, flourish_span, recovery, run_add, run_scale, run_zero, Paddle, zero, wheel, wheel_nat, scale, strain, legal_strain, Stores, stores_iff, strain_add, strain_zero, strain_scale, sandwich, runner, Loaded, Loaded.wing, Loaded.rules, Loaded.store_all); proved in the collection's Lean development. (f) is written here.

### Examples

Layouts of five points with two bits; the 24 paddles of a station with six coordinates; the strain of a matrix that moves a line of K².

### Dependencies

4.14 uses 2.8, RestrictionSpacesOfStations §1.3 and Mathlib. 4.15 uses 1.3, 2.8, 2.11, 3.13, 4.14, RestrictionSpacesOfStations §§1.3 and 1.7, RestrictionSpacesOfStationsPartII §1.3, RestrictionSpacesOfStationsPartIII §2.7, HyperfiniteLengthCategories 2.5 and HyperfiniteLengthCategoriesPartIII 3.14.

## Layer 5: The tape as digits; exact length

A marquee spreads the unit section V(1) of plain plates over W digits of a hub, with base(n) as radix. A cut U of V(1) is full when every integer matrix keeps its spread. This layer proves that full cuts have reaches of length exactly proportional to width, that reaches splice along sums of widths, and the dial theorem: a cut is full once two small menus of maps, the notch maps and the maps of the paddles, pass a cue at it.

### 5.16 Marquees and digits

Let z be plain plates (RestrictionSpacesOfStationsPartII §2.7). A *marquee* of z consists of: the flag roomy of z set; a grid action g on the sheets of z (RestrictionSpacesOfStationsPartIII §2.7(c)); W ∈ ℕˢ with Canopy(g, W) (InterpolationAtRetainedPlacesPartII §1.9); a cold zone hall of the lane wire above every cold zone; and strut(table A) = track(A) for every A ∈ mat (InterpolationAtRetainedPlacesPartIII §1.1). The *hub* is hall as an object, a whole object (RestrictionSpacesOfStations §3.13); act(M) = byMap(strut M) is a legal module structure over the integer grid on the hub (4.15(b)); wheel(a) = act(a·1) for a ∈ ℕˢ commutes with every act(M); move(i) = wheel(base^i), with base = base(n), satisfies move(i + j) = move(i)∘move(j) and move(i) = 0 for i ≥ W; enter(x) : V(x) → hub is the injective inclusion; bar(i) = move(i)∘enter(1), with bar(i + j) = move(i)∘bar(j), bar(i) = 0 for i ≥ W, bar(W − 1) injective, and W > 0.

(a) If range bar(i) ≤ U for every i < W, then W·dim V(1) ≤ dim U.

(b) digits = copi_(i<W) bar(i) : V(1)^[W] → hub is injective, and bijective under SectionPage (RestrictionSpacesOfStationsPartII §3.8).

(c) For U ∈ Sub V(1), spread(U) = digits(U^[W]) is legal and monotone in U; dim spread(U) = W·dim U; height(spread U) = 0 if height(U) = 0; digits(a) ∈ spread U if and only if every a_i ∈ U; spread U = ⋁_(i<W) bar(i)(U), and bar(i)(U) ≤ spread U for every i; an endomorphism f of the hub with (f∘bar(i))(U) ≤ spread U for every i < W keeps spread U; and every move(i) keeps spread U.

Route (T1).
- The canopy: wheel(base^W) = slide(base^W) = 0, the kernel of slide(base^(W−1)) on V(1) is ⊥, 1 ≺_v(d) W, and W is moderate at G, so that 1.7(a) applies at n = W and [W] is G-small (InterpolationAtRetainedPlacesPartII §1.9; InterpolationAtRetainedPlacesPartIII §1.1(b)–(c)).
- (a) 1.7(a) for F(i) = −dim move(i)(U): some i < W has W·(F(i + 1) − F(i)) ≤ F(W) − F(0) ≤ dim U. range bar(W − 1) ≤ move(i)(U) ⊓ ker move(1), since W − 1 = i + j with j < W and move(1)∘bar(W − 1) = 0; so rank–nullity for move(1) on move(i)(U) (HyperfiniteLengthCategoriesPartIII §3.12(c)) gives dim V(1) ≤ F(i + 1) − F(i).
- (b) HyperfiniteLengthCategoriesPartIII §3.13(a) with (a) and dim V(1)^[W] = W·dim V(1) (HyperfiniteLengthCategoriesPartIII §4.17(d)); bijective as dim hub ≤ W·unit = W·dim V(1), by the canopy and SectionPage (2).
- (c) Images under the injective digits; digits is spelled by descending arrows (VerticalFluxReduction §2.3), images do not raise the height, a weight (RestrictionSpacesOfStations §5.19(a); HyperfiniteLengthCategoriesPartIII §4.17(a)), and height(U^[W]) = W·height(U); images of products under copi are joins (HyperfiniteLengthCategoriesPartIII §4.16(d)).

*Needs:* 1.7; 4.15; ExtractionOfGaussianFlags §1.1; InterpolationAtRetainedPlacesPartII §1.9; InterpolationAtRetainedPlacesPartIII §1.1; RestrictionSpacesOfStations §§3.13 and 5.19; RestrictionSpacesOfStationsPartII §§1.4, 2.7 and 3.8; RestrictionSpacesOfStationsPartIII §2.7; VerticalFluxReduction 2.3; HyperfiniteLengthCategoriesPartIII 3.12, HyperfiniteLengthCategoriesPartIII 3.13, HyperfiniteLengthCategoriesPartIII 4.16 and HyperfiniteLengthCategoriesPartIII 4.17.

**Checks.**

- *The last bar.* bar(W − 1) = move(W − 1)∘enter(1) is injective while move(1)∘bar(W − 1) = move(W)∘enter(1) = 0: the last digit is killed by one more shift, which is what bounds the leakage in (a).
- *Spreads of the extremes.* spread(⊥) = ⊥ and, under SectionPage, spread(V(1)) = digits(V(1)^[W]) is the whole hub, of dimension W·dim V(1) = W·unit.

Status: T1. Locator: OAI26lib, ER/Dense/Marquee.lean (Marquee, hub, paddle, raw_act, wheel, wheel_nat, wheel_mul, wheel_one, wheel_comm, killed, move, move_zero, move_add, move_tail, desc, enter, raw_enter, enter_inj, bar, bar_zero, bar_last_inj, pos, bar_add, bar_tail, bar_killed, lower, digits, digitSpell, digits_inj, digits_fill, spread, spread_mono, dim_spread, height_spread, mem_spread, spread_join, bar_into, act_stable, move_stable) and ER/Dense/Canopy.lean (logUnit, base, GridMotor.slide, Canopy); proved in the collection's Lean development.

### 5.17 Cursors, links and torsion-freeness

Let z be plain plates.

(a) *Cursors.* cursor(x) = 2^⌊x·n/log 2⌋_ℕ ∈ ℕˢ, with ⌊·⌋_ℕ the natural floor (0 on negative inputs); cursor(1) = base. For x ≥ 0: x − 1/n ≤ logSize(cursor x) ≤ x, so logSize(cursor x) =ₐ_v(sharp) x; logSize(base) =ₐ 1 and logSize(base^i) ≤ i; for 0 ≤ x ≤ 1 some a ∈ ℕˢ has a·cursor(x) = base and logSize(a) =ₐ 1 − x; widths x, y with x + logSize(i) ≲ y give Pass(x, y, natMat i); x ≥ 0 and widths y, w with x + y ≲ w give Pass(y, w, natMat(cursor x)); and logSize(a) =ₐ_v(sharp) 0 for G-moderate a (RestrictionSpacesOfStationsPartII §§1.1–1.2).

(b) *Links.* link(x, y, w) = copair(vx(x, w, 1), vx(y, w, natMat(cursor x))) : V(x) × V(y) → V(w) is bijective under SectionPage for widths with x + y =ₐ_v(sharp) w.

(c) For a marquee under SectionPage: Pass(x, y, A) gives enter(y)∘vx(x, y, A) = act(table A)∘enter(x); so enter∘vx(natMat i) = wheel(i)∘enter and enter∘vx(1) = enter.

(d) For a marquee under SectionPage, V(x) is torsion-free for every width x, and so is the hub.

Route (T1).
- (a) ⌊y⌋ > y − 1 and log 2 ≤ 1 give m·log 2 ∈ (xn − 1, xn] for m = ⌊xn/log 2⌋; 1/n ≺_v(sharp) 1 (RestrictionSpacesOfStations §1.7(c)). The complement a: 2^m divides 2^m′ for m ≤ m′, and logSize is additive on products. Moderate a: 0 ≤ log a ≤ a, and a is moderate at G ≤ sharp. The passes: natMat is OK with ht ≤ logSize (RestrictionSpacesOfStationsPartII §1.2(c)).
- (b) SectionPage (9) with m = cursor(x) > 0, as logSize(cursor x) ≈ x.
- (c) SectionPage (6), the marquee's table clause (5.16), and table(natMat i) = i·1 (InterpolationAtRetainedPlacesPartIII §1.1(b)).
- (d) If a·b = 0 with 0 ≠ a ∈ Z_G, then c = a² is a positive G-moderate hypernatural and vx(x, x, natMat c)b = 0 (enter is injective, and wheel(c) = scalar(hub, c) by 3.13(a)); SectionPage (9) at (0, x, x, c), where logSize(c) ≈ 0, makes (u, v) ↦ vx(0, x, 1)u + vx(x, x, natMat c)v injective on V(0) × V(x), so b = 0. The hub: digits is onto (5.16(b)) and commutes with scalars (1.3(a)), and V(1)^[W] is torsion-free (1.3(b)).

*Needs:* 1.3; 3.13; 5.16; InterpolationAtRetainedPlacesPartII §1.9; InterpolationAtRetainedPlacesPartIII §1.1; RestrictionSpacesOfStations §1.7; RestrictionSpacesOfStationsPartII §§1.1, 1.2, 2.7 and 3.8; HyperfiniteLengthCategoriesPartIII 3.10, HyperfiniteLengthCategoriesPartIII 3.12 and HyperfiniteLengthCategoriesPartIII 3.13.

**Checks.**

- *Cursors at the ends.* cursor(0) = 2⁰ = 1 and logSize(1) = 0; cursor(1) = 2^⌊n/log 2⌋ = base(n). At a standard n = 10 (the Check of InterpolationAtRetainedPlacesPartII §1.9), cursor(1) = 2^14 = 16384 and logSize(cursor 1) = 14·log 2/10 ≈ 0.9704, within 1/n = 0.1 below 1.
- *The floor is natural.* For x < 0, ⌊x·n/log 2⌋_ℕ = 0 and cursor(x) = 1; an integer floor would give a fraction 2^m with m < 0, not a hypernatural.

Status: T1. Locator: OAI26lib, ER/Dense/Cursor.lean (cursor, cursor_pos, cursor_one, cursor_error, cursor_size, base_pos, base_size, base_pow_le, heel, pass_nat, pass_cursor, logSize_small, linkUp, legal_linkUp, bij_linkUp, enter_vx, enter_nat, enter_inc, flat, the Flat instance on the hub); proved in the collection's Lean development.

### 5.18 Reach, exact length, cues and the dial theorem

Let m be a marquee of z under SectionPage and U ∈ Sub V(1). reach(U, x) = restrict(spread U, x) (RestrictionSpacesOfStationsPartIII §2.10), so that a ∈ reach(U, x) if and only if enter(x)a ∈ spread U. For a width k ∈ ℕˢ (then k < W, and 1 < W) put parcel(k) = copi_(i<k) vx(1, k, natMat(base^i)) : V(1)^[k] → V(k).

(a) For i < W some f : hub → V(1) has f(spread U) ≤ U and f(bar(j)a) = a if i = j and 0 otherwise. reach(U, 1) = U. parcel(k) is bijective with parcel(k)(U^[k]) = reach(U, k), so dim reach(U, k) = k·dim U. Pass(x, y, 1) gives: vx(x, y, 1)a ∈ reach(U, y) if and only if a ∈ reach(U, x).

(b) U is *full* if every integer grid matrix stores spread U. For full U: Pass(x, y, A) gives vx(x, y, A)(reach(U, x)) ≤ reach(U, y); dim reach(U, x) = res(x)·dim U for every width x; and for widths x, y, w with x + y =ₐ_v(sharp) w, link(x, y, w)(reach(U, x) × reach(U, y)) = reach(U, w).

(c) *Cues.* ports = ⌈loft²⌉ + 2, so loft² + 2 ≤ ports ≤ loft² + 3; Ports = [ports] is G-small and ports is a width. For h : V(1) → V(ports) and i ∈ Ports, row(h, i) = eval_i∘parcel(ports)⁻¹∘h; h *passes the cue* at U if row(h, i)(U) ≤ U for every i, and then h(U) ≤ reach(U, ports). ad(e) : V(1) → V(ports) is the map of strut(paddle e). notch(j) = 2^(2^j mod logUnit(n)); logUnit(n) > 0, tower(j) = base^a·notch(j) with a = ⌊2^j/logUnit(n)⌋, and Pass(1, w, natMat(notch j)) for widths w ≥ 2. If act(M)∘enter(1) = enter(ports)∘h and h passes the cue at U, then M stores spread U.

(d) **Dial theorem.** The *dial holds* at k if logUnit(n)·W ≤ 2^k, k is fork-ready at G (3.12(b)) and depth is ready at G (2.11). If the dial holds at k, vx(1, ports, natMat(notch i)) passes the cue at U for every i < k, and ad(e) passes it for every paddle e, then U is full.

Route (T1).
- (a) f = eval_i∘digits⁻¹ (5.16(b)); enter(k)∘parcel(k)∘single_i = bar(i) (5.17(c)); parcel(k) is injective by the maps f and bijective by SectionPage (2).
- (b) lag(x) = dim reach(U, x) − res(x)·dim U is 0 at integer widths, by (a), and lies in [−dim U, dim U] on tips 0 ≤ x ≤ 1, as vx(x, 1, 1) is injective into reach(U, 1) = U (RestrictionSpacesOfStationsPartIII §1.3(c)). For full U, enter∘link = enter + wheel(cursor x)∘enter keeps reaches. For tips x and y, link is onto reach(U, x + y): if enter(x)a + wheel(cursor x)enter(y)b ∈ spread U, apply wheel(a′) with a′·cursor(x) = base (5.17(a)); wheel(base)∘bar(0) = bar(1) and the map f of (a) at 1 give b ∈ reach(U, y), and then a ∈ reach(U, x). So lag(x + y) = lag(x) + lag(y) on tips, and lag is superadditive on widths (link bijective, the dimension of binary products, HyperfiniteLengthCategoriesPartIII §3.10(b)). Along f(0) = 0, f(i + 1) = f(i) + x or f(i) + x − 1 (tips; internal by transfer), lag∘f grows by lag(x) at each step and stays in [−dim U, dim U]; 1.7(a), the sandwich with a = b = 0 and c = d = dim U, gives val lag(x) =ₐ 0, so lag(x) = 0. For k ≤ x ≤ k + 1, superadditivity at (k, x − k) and at (x, k + 1 − x). The splice by dimension, res w = res x + res y as sharp ≥ G.
- (c) parcel(U^[ports]) = reach(U, ports); M stores spread U by 5.16(c), as act(M)∘bar(i) = move(i)∘enter(ports)∘h. Notches: 2^(2^j) = 2^(logUnit·a)·2^(2^j mod logUnit), and logSize(notch j) ≤ logSize(base) =ₐ 1, so 1 + logSize(notch j) ≲ 2 ≤ w.
- (d) The paddles store spread U by (c), as act(paddle e)∘enter(1) = enter(ports)∘ad(e). Every hyperinteger: 3.13(b) on the torsion-free hub (5.17(d)), as act(tower(j)·1) = move(a)∘wheel(notch j) keeps spread U by (c) and 5.16(c), and N = base^W has wheel(N) = 0 and N = 2^(logUnit·W) ≤ 2^(2^k) = tower(k). So spread U is loaded, and 4.15(e) applies.

*Needs:* 1.7; 2.11; 3.12; 3.13; 4.15; 5.16; 5.17; ExtractionOfGaussianFlags §1.1; InterpolationAtRetainedPlacesPartII §1.9; RestrictionSpacesOfStationsPartII §§1.1, 1.2, 2.7 and 3.8; RestrictionSpacesOfStationsPartIII §§1.3, 2.7 and 2.10; HyperfiniteLengthCategoriesPartIII 3.10, HyperfiniteLengthCategoriesPartIII 4.15, HyperfiniteLengthCategoriesPartIII 4.16 and HyperfiniteLengthCategoriesPartIII 4.17.

**Checks.**

In a marquee n, loft and W are infinite; the first three Checks compute the same formulas at standard values, as checks of the arithmetic.

- *Notches, computed.* At n = 10, logUnit = ⌊10/log 2⌋ = 14; for j = 4, 2^j = 16, notch(4) = 2^(16 mod 14) = 4 and a = ⌊16/14⌋ = 1, so tower(4) = 2^16 = 65536 = (2^14)^1·2^2 = base·notch(4). Reading the exponent of a notch as 2^j itself, with no reduction modulo logUnit, would give notch(4) = 65536 = tower(4), whose logSize is not below 1, and the Pass of (c) would fail.
- *Ports, computed.* For loft = 3, ports = ⌈9⌉ + 2 = 11, between loft² + 2 = 11 and loft² + 3 = 12; for loft = 2.5, ports = ⌈6.25⌉ + 2 = 9, between 8.25 and 9.25.
- *The dial bound.* logUnit·W ≤ 2^k gives N = base^W = 2^(logUnit·W) ≤ 2^(2^k) = tower(k), the bound 3.13(b) asks of N; at logUnit = 14 and W = 3, k = 6 suffices (42 ≤ 64) and k = 5 does not (42 > 32).
- *A bounded function additive along a rotation.* For x = 1/3, the walk 0, 1/3, 2/3, 1 by steps of 1/3 reaches the width 1 at i = 3, so lag(1) = lag(0) + 3·lag(1/3), and lag(0) = lag(1) = 0 by (a) forces lag(1/3) = 0 exactly; the sandwich of 1.7(a) does the same for every tip x, where no exact return need occur.
- *The zero cut.* U = ⊥ is full (spread ⊥ = ⊥ is stored by every map), and dim reach(⊥, x) = 0 = res(x)·0.

Classification: a bounded function additive along a rotation orbit vanishes (elementary).

Status: T1. Locator: OAI26lib, ER/Dense/Uri.lean (parcelNo, parcel_pass, parcel, legal_parcel, reach, legal_reach, mem_reach, head_width, big, ear, enter_reach, reach_one, parcel_single, parcel_ear, parcel_fill, parcel_image, dim_integer), ER/Dense/Seam.lean (Full, Full.wheel, Full.vx, Full.linkUp, Tip, Full.peel, Full.zip, lag, lag_integer, lag_tip, lag_add, lag_super, no_lag_tip, no_lag, length, splice) and ER/Dense/Dial.lean (tinyNotch, logUnit_pos, notch_pass, notch_decomp, ports, ports_bounds, Ports, ports_width, stage, unsay, peel, Cue, Cue.play, paddle_desc, ad, echo, ad_stable, notch_stable, Dial, full); proved in the collection's Lean development.

### Examples

The bars and digits of a marquee; the reaches of the zero cut; the arithmetic of notches, ports and the dial at standard values.

### Dependencies

5.16 uses 1.7, 4.15, ExtractionOfGaussianFlags §1.1, InterpolationAtRetainedPlacesPartII §1.9, InterpolationAtRetainedPlacesPartIII §1.1, RestrictionSpacesOfStations §§3.13 and 5.19, RestrictionSpacesOfStationsPartII §§1.4, 2.7 and 3.8, RestrictionSpacesOfStationsPartIII §2.7, VerticalFluxReduction 2.3 and HyperfiniteLengthCategoriesPartIII 3.12, HyperfiniteLengthCategoriesPartIII 3.13, HyperfiniteLengthCategoriesPartIII 4.16 and HyperfiniteLengthCategoriesPartIII 4.17. 5.17 uses 1.3, 3.13, 5.16, InterpolationAtRetainedPlacesPartII §1.9, InterpolationAtRetainedPlacesPartIII §1.1, RestrictionSpacesOfStations §1.7, RestrictionSpacesOfStationsPartII §§1.1, 1.2, 2.7 and 3.8 and HyperfiniteLengthCategoriesPartIII 3.10, HyperfiniteLengthCategoriesPartIII 3.12 and HyperfiniteLengthCategoriesPartIII 3.13. 5.18 uses 1.7, 2.11, 3.12, 3.13, 4.15, 5.16, 5.17, ExtractionOfGaussianFlags §1.1, InterpolationAtRetainedPlacesPartII §1.9, RestrictionSpacesOfStationsPartII §§1.1, 1.2, 2.7 and 3.8, RestrictionSpacesOfStationsPartIII §§1.3, 2.7 and 2.10 and HyperfiniteLengthCategoriesPartIII 3.10, HyperfiniteLengthCategoriesPartIII 4.15, HyperfiniteLengthCategoriesPartIII 4.16 and HyperfiniteLengthCategoriesPartIII 4.17.

## What the manuscripts state

OAI26TSF §17, "Elementary tests for matrix invariance" (from p. 455), is the manuscript's counterpart of this part. The differences, one per item:

1. OAI26TSF Theorem 17.15 (Matrix invariance, Dense; p. 467) assumes a second additive cut, inside the original one, that bounds the logarithms of the lane counts, contains log G, log b and log H, and is such that the square of each of its elements lies in the original cut. On that second cut it states an equivalence: a cut on a tape with hidden coordinates numbered by address bits is natural exactly when projectors and partial flips of address bits, and multiplications by powers of two from width one to width two, preserve it. This roadmap states one direction only, for the integer grid on lanes × embeddings laid out with a full primary sector, from the paddles (4.15) and from the tower scalars reached through small notches (5.18(c)–(d)).
2. OAI26TSF derives Theorem 17.15 from Lemma 17.11 (One diagonal layer; p. 463), a factorisation of a direct sum of copies of a matrix into sparse layers and one diagonal layer, which the manuscript states. No section here states it; the route here is the vanishing of readings (2.8–2.11), from rank sums of pencils (1.2–1.5) and an improvement walk (1.6(c)).
3. OAI26BSD Definition 3.62 (Leakage under a matrix; p. 85), |AU| − |U ∩ AU|, is loss(U, A) = D(A(U), U) of 3.12.
4. Of OAI26TSF Theorem 17.17(i) (Synchronization; p. 472), this part has the length proportional to width and the splitting of two widths for full cuts (5.18(b)). Definition 17.16 (Passing the tests on the tape; p. 472) and the rest of Theorem 17.17(i) are compared in section 17 of RestrictionToSynchronizedIntervalsPartIV, in the family's numbering; Theorem 17.17(ii) (repetition of the tape and change of lane index) and (iii) (actions with a spectator index) are not stated in this part, and the manuscript states them.
5. In its proof of Theorem 17.15 (pp. 468–469), OAI26TSF obtains invariance under every scalar from a substitution estimate for multiaffine polynomials in the bits of the scalar (an upper bound by evaluation at q + 1 points against a lower bound from a triangular block, losing a factor (q + 1)/q per replaced variable), which the manuscript states. The route here is the descent along forks (3.12) through towers of scalars (3.13).

## Downstream consumers

- **RestrictionToSynchronizedIntervalsPartIV** (hearing of slot evaluations, branch stability, slot meshes, the guard theorem, radix synchronization, the probe law and budgets) uses the action of Z_G and torsion-freeness (1.3, 1.3(a)), discrete mean values and the size of function types (1.7, 1.7(a), 1.7(d)), readiness (2.11), the descent along forks (3.12, 3.12(b)), the turnstile of a paddle action (3.13(a)), the paddles and their count (4.15), and the marquee, cursors, reach, the exact length, the splice, cues, ports and the dial theorem (5.16–5.18 with 5.16(c), 5.18(a)–(d)).
- **RestrictionToSynchronizedIntervalsPartV** (subquotients presented by relations, the bindings of a synchronized cut) uses the pencils of 1.2 and the telescoping on an interval with its quadratic and chunk forms (1.7(b)).
- **RestrictionToSynchronizedIntervalsPartVI** (slot bindings, vertical and local actions, spreads, joints and lens bindings) uses the pencils of 1.2, with 1.2(d).
- **RestrictionToSynchronizedIntervalsPartVII** (the rebased trial, its pages and totality, good cuts, the gain law, mesh sales, nets and the upgrade) uses the pencils of 1.2, with 1.2(d).
- **RestrictionToSynchronizedIntervalsPartVIII** (transfer along a chute, the request to the flux theorem, the proofs of the headlines) uses marquees (5.16), the ports bound (5.18(c)) and the maps of 5.16–5.18.
- Through them, the end goals named in the Summary: ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness.
- 0.20 is the pencil inequality for the strict calculi of DimensionModulesAndDefinableSubspaces, where it belongs as clause (g) of §4.6 (Scope and ownership, below).

## Scope and ownership

This roadmap owns the sections 0.20–5.18 above: the pencil inequality in a strict calculus (0.20); meets over internal subsets, the leakage and rank forms of the pencil inequality, torsion-free objects, split capacity, compression, the recovery bounds, sums over [n + 1], the urn inequality, improvement walks, discrete mean values and slopes, telescoping on an interval, the size of internal function types and their testability at a pocket scale (Layer 1); letters, runners, scores, totals and the vanishing of readings (Layer 2); forks, ℤˢ-module structures and towers (Layer 3); layouts by address bits, paddles and stability under every integer matrix (Layer 4); marquees, digits, spreads, cursors, links, reaches, full cuts, cues, notches and the dial theorem (Layer 5).

0.20 is stated here and belongs in DimensionModulesAndDefinableSubspaces §4.6, as its clause (g) "Pencils", after the clause (f) of VerticalFluxReduction §0.15: that roadmap states rank–nullity and the dimension formulas for strict calculi, of which 0.20 is the inequality for pencils.

Pocket scales are those of RestrictionToSynchronizedIntervals §4.12(a), the family's Part I, which defines them for the whole family; 1.7(d) proves what they give for internal function types.

It leaves to other roadmaps, by section:
- internal types, transfer, internal maps and predicates, hyper arithmetic, testable types, probes and legality: HyperfiniteLengthCategories §§2.4, 2.5, 3.6–3.8 and 4.9–4.12;
- the comparison relations, scales and the horizon, moderate and tiny elements, the residue field with val and res, legal residue families and small types, extrema, residue sums and telescoping over internal predicates: HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 2.7, 3.8, 4.12 and 4.13;
- length categories, zones, objects, maps, rank–nullity, leakage and its laws, injective and bijective maps, subobjects as objects and quotients, products, meets, sums, joins, weights and the dimension of a product: HyperfiniteLengthCategoriesPartIII §§2.4–2.8, 3.9–3.14, 4.15–4.17 and 5.18;
- powers and matrices of maps: ExtractionOfGaussianFlags §1.1;
- the ring Z_G, scalar(X, a), constancy, and spellings: VerticalFluxReduction §§1.1 and 2.3;
- guards and station parameters, whole objects and byMap, heights as weights: RestrictionSpacesOfStations §§1.3, 1.7, 3.13 and 5.19;
- widths, matrices at a station with natMat, logSize, Pass and ≲, coordinates, motors, sheets and sections, plates with vx, and the section page: RestrictionSpacesOfStationsPartII §§1.1–1.4, 2.7 and 3.8;
- section maps, the integer grid with gloss, scoping, grid motors and grid actions, and restrict: RestrictionSpacesOfStationsPartIII §§1.3, 2.7 and 2.10;
- logUnit(n), base(n), slide and the canopy: InterpolationAtRetainedPlacesPartII §1.9;
- integer tables of a kit, with table(natMat d) = d·1: InterpolationAtRetainedPlacesPartIII §1.1;
- strict submodule calculi, their module of points and the points of subspaces, subspaces, relative values and the dimension formulas: DimensionModulesAndDefinableSubspaces §§1.1, 2.1, 2.3, 2.4, 3.1, 3.4, 4.1 and 4.6;
- pocket scales: RestrictionToSynchronizedIntervals §4.12(a).

It does not treat the hearing of slot evaluations, branch stability, guards, radix synchronization and the probe law, which RestrictionToSynchronizedIntervalsPartIV states; it does not state the pages of plates, the section page being a hypothesis wherever it occurs; and it does not state the manuscripts' factorisation into one diagonal layer or their substitution estimate, compared above. Partial permutation matrices and their products are Mathlib's (`PEquiv.toMatrix`), and torsion-free modules are Mathlib's `Module.IsTorsionFree`, compared in 1.3. Rank bounds along a pencil at infinitely many parameters are Tau Ceti's (`LinearMap.finrank_range_add_smul_le_of_infinite`), another statement than 0.20(b), compared in 0.20.

## Exact supplier contracts

### From Mathlib

- `Matrix`, `PEquiv`, `PEquiv.toMatrix`, `PEquiv.toMatrix_mul_apply`, `PEquiv.mul_toMatrix_apply` and `PEquiv.toMatrix_symm` (Mathlib/Basic/PEquiv.lean and Mathlib/Data/Matrix/PEquiv.lean): partial permutations, their 0/1 matrices over a `NonAssocSemiring` and the entries of their products with a matrix (4.14).
- `Nat.log`, `Nat.pow_log_le_self`, `Nat.lt_pow_succ_log_self`: the number of bits of a layout (4.14(a)).
- `Finset.sum_range_succ`, `Finset.sum_range_succ'`: the finite splittings transferred in 1.6(a).
- `LinearMap.finrank_range_add_finrank_ker`: rank–nullity for 0.20(b).
- `Module.finrank`, `LinearMap.range`, `FiniteDimensional`: the ranks of linear maps and the hypothesis of finite rank in the statements of 0.20(b).
- Compared only: `Module.IsTorsionFree` (Mathlib/Algebra/Module/Torsion/Free.lean), in 1.3.

### From Tau Ceti

- Nothing is used. Compared only: `Matrix.rank_add_smul_le_of_infinite` and `LinearMap.finrank_range_add_smul_le_of_infinite` (TauCeti/LinearAlgebra/Matrix/Rank/Pencil.lean), rank bounds along a pencil at infinitely many parameters, in 0.20.

### From TauCetiRoadmap.HyperfiniteLengthCategories

- §2.4: hyperletters, hypersheets and hyperstacks as internal versions of standard types (2.8).
- §2.5: transfer and the quotation ★, for the finite identities of 1.6, 1.7, 2.8, 3.13 and 4.15.
- §§3.6–3.8: internal maps and predicates, internal finiteness and cardinality, [n]; the hyper arithmetic of ℕˢ, ℤˢ and ℝˢ with the logarithm; testable types and probes (1.6, 1.7).
- §§4.9 and 4.11: legality and the closure rules, used in every route.

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartII

- §1.1: the relations ≼_g, ≺_g, ≤ₐ_g and =ₐ_g and their laws (1.7).
- §1.2: scales, the horizon H, moderate and tiny elements, and §1.2(e), an internally finite type is testable exactly when its internal cardinality is ≼_H 1 (1.7, 2.11).
- §§2.6 and 2.7: R_G with val and res, legal residue families and their lifts (§2.7(b)), small types (§2.7(d)) (1.6, 1.7, 2.11).
- §3.8(e)–(f): maxima of legal families on testable types, and legal selection of maximisers (1.6(c), 1.7, 2.10(b), 3.12(a)).
- §4.12: residue sums, linear and monotone, with Σ of a constant (1.1, 1.2, 1.4, 1.6, 2.10, 3.12).
- §4.13(d): the exact form of telescoping over internal predicates, μ(full) ≤ μ(empty) + Σ f when μ(s + i) ≤ μ(s) + f(i) for i ∉ s (1.1(b)).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartIII

- §§2.4–2.8: length categories at a scale and the calculus of leakage, with §2.8(b) (the splitting and triangle inequalities of D) (1.1, 1.2).
- §2.22(c): the finite-dimensional vector spaces as an algebraic length category, in which the Checks of 1.1, 1.2 and 1.4 compute the finite analogue of their statements.
- §§3.9, 3.10 and 3.12–3.14: subobjects with dim and D (§3.9(c)), binary products X × Y and U × V with their dimension (§3.10(b)) (1.3, 1.4, 1.5, 5.17, 5.18), copair and rank–nullity (§3.12(a), (c)), injective and bijective maps and the endomorphism ring (§3.13(a), (c)), subobjects as objects, quotients, induced maps and the comparison of leakage (§3.14(a)–(b)).
- §§4.15–4.17: products, meets, blocks and single (§4.15), the codiagonal, copi, hyperfinite sums and joins (§4.16), weights, the dimension of products and the bounds of D for meets and joins (§4.17(a), (c)–(e)).
- §5.18(a): a map of rank 0 is 0.

### From TauCetiRoadmap.ExtractionOfGaussianFlags

- §1.1(a)–(b): powers X^I, U^I, f^I, matrices of maps and their entries, with the composition of entries (1.3, 1.4, 1.5, 2.8, 5.16, 5.18).

### From TauCetiRoadmap.VerticalFluxReduction

- §1.1(b): Z_G, scalar(X, a), the ring homomorphism into the endomorphisms, natural in X, and constancy of legal 1-periodic functions (1.3, 3.13).
- §2.3: spellings of maps by descending arrows, for copi and digits (5.16(c)).

### From TauCetiRoadmap.RestrictionSpacesOfStations

- §1.3: u-guarded matrices; a 0/1 matrix with at most one nonzero entry in each row is 0-guarded (4.14, 4.15).
- §1.7: station parameters, with G ≤ sharp and n, and §1.7(c), from which 1/n ≺_v(sharp) 1 (4.15, 5.17).
- §3.13(a)–(b): whole objects and byMap, carrying a subobject to the subobject of its image zone (5.16).
- §5.19(a): heights of a gauge as weights, ht(f(U)) ≤ ht(U) and ht(ΠU) = Σ ht(U_i) (5.16(c)).

### From TauCetiRoadmap.RestrictionSpacesOfStationsPartII

- §1.1: widths, roomy and loft (5.17, 5.18(c)).
- §1.2: mat, natMat, logSize, Pass and ≲, with the bounds of §1.2(c) (5.17, 5.18).
- §1.3: coords = L × arch(k) (4.15).
- §1.4: track, sheets, the sections V(x), height and unit (5.16).
- §2.7: plates with vx (5.16–5.18).
- §3.8: SectionPage with its clauses (2), (6) and (9) (5.16–5.18).

### From TauCetiRoadmap.RestrictionSpacesOfStationsPartIII

- §1.3(c): Pass(x, y, 1) gives vx(x, y, 1) injective (5.18(b)).
- §2.7(a)–(c): the integer grid with gloss and scoping, grid motors with strut, grid actions (4.15, 5.16, 5.18).
- §2.10: restrict(U, x), the hull of a zone in V(x) (5.18).

### From TauCetiRoadmap.InterpolationAtRetainedPlacesPartII

- §1.9: logUnit(n), base(n), slide and Canopy(g, W), whose clauses include that W is moderate at G (5.16–5.18).

### From TauCetiRoadmap.InterpolationAtRetainedPlacesPartIII

- §1.1(b)–(c): integer tables, table(natMat d) = d·1, and strut(table A) = track(A) for OK A, slide(d) = track(natMat d) (5.16, 5.17).

### From TauCetiRoadmap.RestrictionToSynchronizedIntervals

- §4.12(a): pocket scales, the scales G with 1 ≺_v(G) log H (1.7(d)).

### From TauCetiRoadmap.DimensionModulesAndDefinableSubspaces

- §§1.1, 2.1, 2.3, 2.4, 3.1, 3.4, 4.1 and 4.6: submodule and strict calculi with (P0)–(P6), the module of points W = F/N (§2.3), the representation by points, the lattice of subspaces, least subspaces with images and kernels, relative values with the rules of relative rank, and rank–nullity relative to ⊥ (§4.6(b)); all for 0.20. 0.20 is stated in this roadmap, as a section of its own, and belongs in §4.6 as clause (g).

## References

- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI, commit 25d68c0 (2026); files under lean/OAI/NumberTheory/EllipticRank (folders Down and Dense) and lean/OAI/NumberTheory/RankCircuits (folders Lens and NSA), cited by file and declaration name. Machine-written, not refereed; consulted as text.
- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition: §17 (from p. 455), Lemma 17.11 (p. 463), Theorem 17.15 with its proof (pp. 467–469), Definition 17.16 and Theorem 17.17 (p. 472). Machine-written, not refereed; compared only.
- [OAI26BSD] OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, OpenAI Math Release preprint, December 19, 2026 edition: Definition 3.62 (p. 85). Machine-written, not refereed; compared only.
