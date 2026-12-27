# Roadmap: extraction of Gaussian flags, part VI

**Summary.** This roadmap serves three arithmetic results that the source collection's formal proofs reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions), the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing), and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). Those proofs reach them through the flux theorem of VerticalFluxReductionPartII and the vertical flux reduction of VerticalFluxReductionPartIII behind it, which takes the extraction theorem for Gaussian flags as one of its two inputs. ExtractionOfGaussianFlags states that theorem, ExtractionOfGaussianFlagsPartIV proves its first half, and this last part proves the second half and the theorem itself.

It works at a scale G with ledgerD ≤ G, with the residue field R_G and the flags of the HyperfiniteLengthCategories family, and the rays of ExtractionOfGaussianFlagsPartV. From the three fields of an object O for a recipient P (a located cube, exact prefix sums of integral flags, a vertical carry into objects satisfying P) it builds a ray certificate: integral rays graded by shifted bins and rounded with averaged grid shifts, transported by random 0/1 maps, given a variance read on a probe bank, and compared with Gaussians one summand at a time. Its headline theorems:

- *The extraction theorem for Gaussian flags.* Let O be an object of a length category at a scale G and P a recipient on a length category at a scale H. If O has no port (dimension 1, id + id injective on O, and a clock at G of size equivalent to v(ledgerD) at which no net of the prescribed sizes expands on O) and O is equipped for P (ledgerD ≤ G < H, and every power of O over a type small at ledgerD and at G receives, at the control scale ledgerD, a vertical arrow from an object depth complete at iterCap all of whose windows satisfy P), then Output(P) holds: for every index set of accuracy-moderate size and every menu of accuracy-moderate log-size, some object W with dim W > 0 and a predicate ok with P(W, ok) carries a ray certificate at accuracy, of radius certRadius, all of whose cuts are ok.
- *The second half.* If ledgerD ≤ G ≤ H and O has the three fields for P, then Output(P) holds.
- *Rounding averaged over shifted grids.* For an integer S ≥ 1, a nondecreasing 1-Lipschitz c : ℝ → ℝ and every real a, the mean over k < S of (c(⌊a + k/S⌋) − c(ramp_S(a + k/S)))² is at most (c(⌊a⌋ + 1) − c(⌊a⌋))/S ≤ 1/S, where ramp_S(x) = max(⌊x⌋, ⌊x⌋ + 1 + S·(x − ⌊x⌋ − 1)).

HyperfiniteLengthCategories and its Parts II, III, IV and VI supply the framework; ExtractionOfGaussianFlags the certificates, Output, located cubes and the fields; ExtractionOfGaussianFlagsPartIV the grading bill of shifted bins and the first half; ExtractionOfGaussianFlagsPartV the calculus of rays and the one-step Gaussian expansions. On Tau Ceti's finite exchangeability, Layer 4 also states the general prediction identity for finitely exchangeable families of random variables, whose proof it runs for rays.

## How to read the build

Below, Layer 1 fixes the index types of moderate logarithmic size (banks, cells, pages, token names), seat maps and quantized temperatures with the variance identity, and builds the stock of a located cube with its four-ray gaps and a bound for pairings with an invariant test. Layer 2 grades the stock by shifted bins, rounds it with averaged grid shifts into integral rays, assembles families of opposed integral rays indexed by token names, and proves their first statistics and symmetries. Layer 3 samples lanes uniformly with intertwined permutation actions, chooses a band of positive variance on the probe bank, transports the family by slicing, random 0/1 maps, writing and the vertical carry, and transfers the statistics along these moves. Layer 4 proves predictions from approximate exchangeability, one replacement step with the remaining variance carried in the test, and the Gaussian squared-hinge law of the certificate, and states over a probability space the prediction identity for finitely exchangeable families whose proof its predictions run for rays. Layer 5 assembles a ray certificate from one late family, proves the second half and composes the two halves into the extraction theorem.

## Conventions

- **Numbering.** The family also names the sections of this roadmap by the short references §1–§17 with clause letters. Section N of that numbering is section k.N here, k being its layer, and every clause letter is kept: §16(c) is 5.16(c), §4 is 2.4.

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §§1–3 | 1.1–1.3 | index types of moderate logarithmic size; seats, stamps and the variance identity; the compiled menu, the stock, four-ray gaps and an invariant test |
  | §§4–7 | 2.4–2.7 | grading by shifted bins; rounding averaged over grid shifts; families of opposed integral rays; the first statistics |
  | §§8–11 | 3.8–3.11 | samplings of lanes; the variance band; slicing, transport, writing and carry; late families |
  | §§12–14 | 4.12–4.14 | predictions from exchangeability; one replacement step; the Gaussian law |
  | §§15–17 | 5.15–5.17 | the output of one family; the second half; the extraction theorem |

  Two units have no counterpart in that numbering: the clause 2.5(f), the general form over ℝ of 2.5(b) and of the bound of 2.5(c), and the section 4.18, the prediction identity for finitely exchangeable families.
- **The family's suppliers.** HyperfiniteLengthCategories and its Parts II, III, IV and VI, ExtractionOfGaussianFlags, ExtractionOfGaussianFlagsPartIV and ExtractionOfGaussianFlagsPartV are cited at the ids of their layers: in each, the section with minor id N is the one the family cites as §N. For HyperfiniteLengthCategories, Layer 2 holds §§4–5 and Layer 3 §§6–8; for HyperfiniteLengthCategoriesPartII, Layer 1 holds §§1, 2 and 4, Layer 2 §§5–7, Layer 3 §§8–9, Layer 4 §§10–13 and Layer 5 §14; for HyperfiniteLengthCategoriesPartIII, Layer 1 holds §§1–3, Layer 2 §§4–8, Layer 3 §§9–14 and Layer 4 §§15–17; for HyperfiniteLengthCategoriesPartIV, Layer 1 holds §§1–4, Layer 2 §§5–7 and Layer 3 §§8–11; for HyperfiniteLengthCategoriesPartVI, Layer 2 holds §§5–7, Layer 3 §§8–10 and Layer 4 §§11–16; for ExtractionOfGaussianFlags, Layer 1 holds §§1–2, Layer 2 §§3–9 and Layer 3 §§10–14; for ExtractionOfGaussianFlagsPartIV, §1 is 1.1 and §20 is 6.20; for ExtractionOfGaussianFlagsPartV, by the numbering that its own specification fixes, Layer 1 holds §§1–4, Layer 2 §§5–9, Layer 3 §§10–23 and Layer 4 §24. So the family's short reference 14(d) to the second part of HyperfiniteLengthCategories is HyperfiniteLengthCategoriesPartII §5.14(d), and the rooms of the fifth part of this family, its §17, are ExtractionOfGaussianFlagsPartV §3.17.
- **Citation form.** The lines of needs and the Dependencies of each layer cite a section of another roadmap by the roadmap's full name, one name before every id, the items separated by semicolons: a section of ExtractionOfGaussianFlags or of ExtractionOfGaussianFlagsPartIV with a section sign before its id, and a section of HyperfiniteLengthCategories and its Parts II, III, IV and VI or of ExtractionOfGaussianFlagsPartV by the section id alone after the name, in the numbering of the previous bullet. The sections of this roadmap are cited by their ids alone, and library declarations by their names. In the prose, the routes and the contracts every section of another roadmap carries a section sign.
- **Notation from the suppliers.** Internal types, transfer and the quotation ★, internal cardinality |A|, [n], testable types and legal families are those of HyperfiniteLengthCategories §§2.4, 2.5, 3.6–3.8 and 4.9–4.12. The relations ≼_g, ≺_g, ≤ₐ_g, =ₐ_g, scales with their values v(G), moderate and tiny elements, the residue field R = R_G with val and res, G-small types, legal extrema, residue sums Σ and averages avg, telescoping, and the sequences Q_i, QS_i, Slack_i, SlackS_i, Cloud_i are those of HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 2.7, 3.8, 4.12, 4.13 and 5.14; QN_i and SlackN_i denote Q_i and Slack_i read in ℕˢ, and Qbits_i = log₂ Q_i. Precisions are those of HyperfiniteLengthCategoriesPartIII §1.1, and length categories at a scale, objects, Sub V, dim and products those of HyperfiniteLengthCategoriesPartIII §§2.4, 3.9, 3.14 and 4.15–4.17. Flags, cuts, rescorings, ⊓, ⊔, +, shift, scale, within, tr and pair are those of HyperfiniteLengthCategoriesPartIV §§1.2–1.4, 2.5–2.7 and 3.10. The distance d of flags, d₁, owe and tail, integral flags and codes on a frame, quadGap, excess, rectangles, flatness, bits, packets, tapes Tape(U, R), lanes Lane(I, n), menus, sew, align, relay, preserving and pure permutations, sectors with obj and see, slicings and their loss, and bins at G with part(p, Z, i), center, trim, ht and err are those of HyperfiniteLengthCategoriesPartVI §§2.5–2.7, 3.10 and 4.12–4.16.
- **The family's objects.** From ExtractionOfGaussianFlags: the real hinge functions howe(σ, a) = E max(σξ + a, 0) and htail(σ, a) = (E max(σξ + a, 0)²)^(1/2) of a standard Gaussian ξ, transferred to ℝˢ (§1.2); stacks, written Stack(O, V) for "V is a stack of O" (§2.4); recipients, equipment and the absence of a port (§2.5); temperatures, spin(g, v) and 1_s^c (its Conventions, used in its §2.6); σ(v, w) = √(log 2·Σ_i (v_i − w_i)²), ray certificates and Output(P), and the testability of lanes (§2.6); LocStep, located cubes, Produces, Writes, flag transfers, Carries and Fields (§2.7); the statement of the extraction theorem (§2.8). From ExtractionOfGaussianFlagsPartIV: the grading bill bill_g and the averaged loss loss_g of shifted bins (§1.1(b)–(c)) and the first half (§6.20). From ExtractionOfGaussianFlagsPartV: patches, echoes, Scripts and the scripts theorem, with hlength(m, n) = 4n(m + 1)(2m + 1) its word length (§1.4); tilts with b, m = b + b² and columns Col = [2m] (§2.5); codecs (§2.9); ensembles, their cuts and rays, pair, d², energy, tr, tail2, curves (legal monotone maps ℝˢ → ℝˢ keeping moderate elements) and bends (§3.10); mildness at p (energy ≼_p 1), nearness X ≈_p Y (d²(X, Y) ≺_p 1) and the metric laws (§3.11); the rank distance rd(a, b) = leak(a, b) + leak(b, a) of two cuts (§3.12); calibrated systems with their seeds, calibrated rays, beams and spans (§3.13); gentle and tame curves (§3.14); scores, folds and waves (§3.16); rooms room(Ω, V), with normalised means = averages divided by dim V, and pullbacks X∘g along internal permutations of the samples (§3.17); cables, wires and twins (§3.18); glasses (§3.19); costs along a cable and ladders (§3.20); trays with share, up and see, and slices with their width (§3.21); projectors with their lab and glass, the action every(J, g) on hands, Follows and packed trays (§3.22); keyed families (§3.23); the Gaussian weight w(s, x) = P(ξ ≥ −x/s), which that roadmap writes curve(s, x), the Taylor and heat estimates with c₃ = 2E|ξ|³ (§4.24).
- **Standing hypothesis.** G is a scale with ledgerD ≤ G. Then every Q_i with i ≤ 510000000 is G-moderate. The collection's library carries this hypothesis as a class argument on G whose single field is ledgerD ≤ G; it is written here as a hypothesis.
- **Precisions.** They are elements of R = R_G, compared through HyperfiniteLengthCategoriesPartII §1.1(a) with K = R; "p-negligible" means ≺_p 1. The library takes res v(QS_i) for res Q_i, which has the same relations, v(QS_i) being equivalent to Q_i (HyperfiniteLengthCategoriesPartII §5.14(c)).

  | Precision | Value | Precision | Value |
  | --- | --- | --- | --- |
  | price | res Q_100 | aim | res Q_503000000 |
  | wGoal | res Q_500000000 | jGoal | res Q_505000000 |
  | dGoal | res δ | nGoal | res Q_506000000 |
  | peak | res Q_509000000 | pearl | res Q_509100000 |
  | ruby | res Q_509300000 | rich | res Q_509999900 |

- **Constants.** Besides ledgerD = QS_510000000, iterCap = Slack_680000000, accuracy = QS_503000000, certRadius = Q_508000000, lanes = SlackN_690000000, locPrice = QS_100, locTier = QS_509999900 and rowCap = Slack_695000000 of ExtractionOfGaussianFlags:

  | Constant | Value | Constant | Value |
  | --- | --- | --- | --- |
  | δ, δ_ℤ | Q_503500000, QN_503500000 | cap | QN_503600000 |
  | clip | Q_504000000 | tracks | QN_504000000 |
  | J | QN_505000000 | N | QN_506000000 |
  | K | Q_507000000 | rawRad, atomRad | QN_507100000, QN_507200000 |
  | pathRad, maxRad | QN_507300000, QN_507400000 | warm | Q_501000000 |
  | catchMax | Q_502000000 | fade | Q_506000002 |
  | skips | QN_509050000 | tread | 1/Q_509200000 |
  | spark | Q_509300002 | height, breadth | QN_509400000, QN_509600000 |
  | repeats | QN_509700000 | b* | QN_509800000 |
  | pound | SlackS_692000000 | depth | (height − 1)·tread/2 |
  | polish | QS_509000000 | | |

  The comparisons use four facts of HyperfiniteLengthCategoriesPartII §5.14, written (C1)–(C4) here, its clauses (b)–(c) for (C1) and (d) for the others: (C1) for i < j, Q_j exceeds every standard power of Q_i; (C2) every Slack_i exceeds every standard power of Q_509999999; (C3) for i < j, Slack_i exceeds every standard power of Slack_j; (C4) Cloud_i = exp(Slack_i) exceeds every power of every Q_j and, for i > 0, lies below the horizon, so an internally finite type of cardinality at most Cloud_i is testable (with HyperfiniteLengthCategoriesPartII §1.2(e)); and 1/2 ≤ log 2 ≤ 1, its clause (a). Every Q_i is a power of 2 (its clause (b)), so ⌊δ⌋ = δ_ℤ = δ. Witness of the order of the precisions: price < wGoal < aim < dGoal < jGoal < nGoal < peak < pearl < ruby < rich by (C1), as 100 < 500000000 < 503000000 < 503500000 < 505000000 < 506000000 < 509000000 < 509100000 < 509300000 < 509999900; a ruby-negligible element is therefore pearl-negligible and peak-negligible, and not conversely.
- **One word, one object.** The collection's library reuses some words; the declaration names stay in the locators, and the prose here gives each object one name.

  | Object | Here | Library name |
  | --- | --- | --- |
  | the stock's map from sets of dots to rays (1.3) | pool | Stock.X |
  | the gain 1/N (2.6) | ν | pool |
  | the read rays of a stock (1.3) | Ξ_z(r) | X |
  | the map u ↦ u/δ on integer weights (1.2) | dequant | point |
  | the rays of the rocked grading (2.5) | rock(r, s), with its system the rocking system | launch, launchBay |
  | the soft rounding of reals (2.5) | ramp_S(x), ramp = ramp_skips | run |
  | the hard and soft curves of a sign (2.5) | hard_s, soft_s | dial, wind |
  | the variance ray of the probe bank (3.9) | vr(s) | raw |
  | the thresholds of the band search (3.9) | thr(n) | grid |
  | the certificate rays (4.14) | cert(d, e, f, v) | field |
  | the clauses of a stock (1.3) | (perm), (empty), (rectangles), (signal), (growth), (tails) | perm, none, skew, hot, rise, soot |
  | the clauses of the first statistics (2.7) | (add), (zero), (low), (high), (short), (tail at clip), (tail at warm) | add, zero, low, high, short, tail, warm |

  Other meanings that stay apart: the variance band of 3.9 is not a band of ExtractionOfGaussianFlags §2.3; the type Reads of read sets (1.1) is not the reading of a concert (ExtractionOfGaussianFlags §2.9); the instruction type Cell (1.1) is not a cell of a grain (ExtractionOfGaussianFlags §3.10); Page (1.1) is not the page of a slicing (HyperfiniteLengthCategoriesPartVI §4.15); the read set full = Pairing (1.3) is not the full sector; dequant (1.2) is not a fine point; a display (3.8) is not a display of HyperfiniteLengthCategoriesPartVI §3.8; the constant clip is not clip(X, b), and the constant K is not the index K = 510000000 of HyperfiniteLengthCategoriesPartII §5.14; Box(r) of a family (2.6) is not a box of a flag; a deck (2.6) and a walk (4.13) are not the decks and walks of SamplingFromExpandingNets or of ExtractionOfGaussianFlagsPartIII; the four-ray gap of 1.3 is not the rank distance rd; the curve hot of 4.13 is not the clause (signal).
- **Signs and permutations.** plus = ★false and minus = ★true, rev exchanges them, sign(plus) = 1 and sign(minus) = −1; flip(f)(x) = −f(−x) for a curve f. A temperature v on I moves by spin(g, v)_i = v_(g⁻¹(i)) (the Conventions of ExtractionOfGaussianFlags, used in its §2.6). Witness: for I = {1, 2, 3}, the cycle g : 1 ↦ 2 ↦ 3 ↦ 1 and v = 1_({1}), spin(g, v) = 1_({2}), and the bank permutation of 1.2 that matches it moves the position e(j, 1) to e(j, g(1)) = e(j, 2) (1.2, Checks).
- **Legality and junk values.** Families are legal and averages are over testable nonempty types unless a sentence says otherwise. Division in R is total, with x/0 = 0; the rooms here have dim V > 0. The clamps entr, bucket and chop are total and keep their arguments in range.
- **Statuses and the collection's proofs.** Every section carries a status. *T1*: the route written is complete from Mathlib, Tau Ceti, the cited sections of the named roadmaps and earlier sections, with the inequalities between constants written out through (C1)–(C4). *T2*: the statement is exact, and the route is the ordered list of the library's steps, each with the statement it applies; the side conditions on sizes are the library's. Every numbered statement of 1.1–5.17 other than 4.18 restates a declaration with a closed term in the collection's Lean development (OAI26lib, folder lean/OAI/NumberTheory/EllipticRank/XTR at commit 25d68c0, files with no sorry and no axiom): it is proved in the collection's Lean development. Its locators name files under that folder, Play/ and Launch/, with declaration names in plain type relative to the namespace OAI.NumberTheory.RankCircuits.XTR.Player (Second.lean and Main.lean: OAI.NumberTheory.RankCircuits.XTR); they are the library's names, not Lean names of this roadmap. 2.5(f), 4.18 and the Checks are written here. OAI26TSF is cited by printed number and page and is compared, never used. Both texts are machine-written and unrefereed.
- **Universe levels.** The index types are internal types of universe level 0, as in ExtractionOfGaussianFlags.
- **Formal statements.** The headlines 5.16(c) and 5.17 are about length categories at a scale, flags, legal families, recipients and the fields, whose carriers are planned in HyperfiniteLengthCategories and its Parts II–VI and in ExtractionOfGaussianFlags and are in neither pinned library. The roadmap's Lean file states against the pinned Mathlib the one headline that lives over ℝ, rounding averaged over shifted grids (2.5(f)), as `mean_sq_floor_sub_ramp_le`, with the soft rounding `ramp`. Its module docstring names as not statable at the pins the second half (5.16(c)), the extraction theorem (5.17) and the other statements of Layers 1–5 except 4.18, with the carriers they need, and says that 4.18, about random variables on a probability space, needs none of them and, being no headline, is stated in this README only. The two headlines become statable once the library has the carriers that HyperfiniteLengthCategories and its Parts II, III, IV and VI plan and the definitions of ExtractionOfGaussianFlags §§2.5–2.7 built on them. It declares no sorry'd data and sets no option.

## Layer 1: Index types of moderate logarithmic size; quantized temperatures; the stock of a located cube

This layer fixes the index types the families of rays are built on and the test that they are small enough to be testable, quantizes temperatures onto a seat map with the identity that turns their squared differences into the variance σ², and builds from a located cube the stock: a family of rays indexed by sets of dots, with its symmetry, rectangle, growth and tail clauses, its four-ray gaps and a bound for its pairing with an invariant test.

### 1.1 Index types of moderate logarithmic size; banks, cells, pages and token names

The *bank* is Bank = [N]. The *pairings* are Pairing = Bits × Bank, whose first coordinate names the active bank live = ★false or the probe bank spare = ★true. Reads is the internal type of internal subsets of Pairing. The *instruction type* is Cell = [2cap + 2]; its last element is the *variance instruction*, and val(c) = c − cap ∈ [−cap, cap + 1] is the coefficient of a cell; entr(x) = min(max(x + cap, 0), 2cap) for x ∈ ℤˢ. Page is the internal type of internal maps Bank → Cell; Row = Bits × Page × [N + 1]; Name = Bits × Reads × Row; Tok = Name × Bits. For a read set r, readName(r) = (plus, r, (live, spread, 0)), and pathName(b, q, t) = (minus, ∅, (b, q, min(t, N))), where spread is the page of variance instructions; for internal weights v : Bank → ℤˢ, linear(v) is the page i ↦ entr(v_i), and v is *valid* if |v_i| ≤ cap for every i. An internal type A *fits* if log max(1, |A|) is pound-moderate.

- (a) If A and B fit, A × B fits. For hyperfinite A with |A| pound-moderate: A fits; A → B fits whenever B fits; and the type of internal subsets of A fits. A fitting A has |A| ≤ Cloud_685000000, and if it is hyperfinite it is testable.
- (b) entr(x) is never the variance instruction, and val(entr x) = x for |x| ≤ cap. Bits, Reads, Page, Row and Tok fit; Bank is G-small and nonempty.

*Proof route.* (a) For x, y ≥ 0, log max(1, xy) ≤ log max(1, x) + log max(1, y) and log max(1, yⁿ) ≤ n·log max(1, y); log 2ⁿ = n·log 2; pound-moderate elements are closed under sums and products (HyperfiniteLengthCategoriesPartII §1.1(b)). If log max(1, |A|) ≤ Slack_692000000ⁿ, then by (C3) it is at most Slack_685000000, so |A| ≤ Cloud_685000000, which is testable when A is hyperfinite by (C4). (b) entr takes values in [0, 2cap] and the variance instruction is 2cap + 1; for |x| ≤ cap the clamp is inactive. |Pairing| = 2N, |Cell| = 2cap + 2, |Page| = |Cell|^N and |Reads| = 2^(2N); every Q_i with i ≤ 509999999 is pound-moderate by (C2), as pound = SlackS_692000000 has value equivalent to Slack_692000000 (HyperfiniteLengthCategoriesPartII §5.14(d)); then (a). N is G-moderate, so [N] is G-small (HyperfiniteLengthCategoriesPartII §2.7(d)).

*Needs:* HyperfiniteLengthCategories 2.4; HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategoriesPartII 1.1; HyperfiniteLengthCategoriesPartII 1.2; HyperfiniteLengthCategoriesPartII 2.7; HyperfiniteLengthCategoriesPartII 5.14.

**Checks.**

- *The clamp entr.* entr(0) = cap with val 0; entr(cap) = 2cap with val cap; entr(cap + 1) = 2cap again, with val cap ≠ cap + 1, so the identity val(entr x) = x needs |x| ≤ cap; entr(−cap − 5) = 0 with val −cap. No x reaches the variance instruction 2cap + 1, whose val is cap + 1.
- *A type that does not fit.* The internal maps from [SlackN_691000000] to the two-element type Bits form a hyperfinite type of cardinality 2^(Slack_691000000). Its log-size Slack_691000000·log 2 is at least Slack_691000000/2, which exceeds every standard power of Slack_692000000 by (C3): it does not fit. Its cardinality is at most exp(Slack_691000000) = Cloud_691000000 < Cloud_685000000, as log 2 ≤ 1, so the bound of (a) alone does not characterise fitting. (Cloud_691000000 itself is exp of a positive hypernatural, hence no hypernatural, and is the cardinality of no type.)

Status: T1. Locator: OAI26lib, Play/Dials.lean (Bank, Pairing, Reads, live, spare, plus, minus, rev, the constants of the Conventions, Deep); Play/Page.lean (cap, Cell, variance, val, entr, val_entr, entr_ne, Page, Row, Valid, linear, spread, Name, Tok, readName, pathName, fits_page, fits_row, fits_tok); Play/Fits.lean (pound, Fits, Fits.prod, Fits.arr, Fits.of, Fits.cloud, Fits.test, fits_finset, fits_bit, fits_reads); proved in the collection's Lean development.

### 1.2 Seat maps, stamps, quantized temperatures and the variance identity

Let I be hyperfinite. A *seat map* is an internal injection e : [J] × I → Bank; it is a *seating* if |I| is accuracy-moderate and e(j, i) < J·|I| for all j, i. For internal v : I → ℤˢ, the *stamp* stamp_e(v) is the weight equal to v_i at e(j, i) and to 0 off the image of e. For an internal permutation p of I, bankSpin_e(p) is the permutation of Bank sending e(j, i) to e(j, p(i)) and fixing the rest: the transfer of Mathlib's `Equiv.Perm.viaEmbedding`. bucket(x) = min(δ_ℤ², max(−δ_ℤ², ⌊δx⌋)); for a temperature v on I, quant(v)_i = bucket(v_i), and for u : I → ℤˢ, dequant(u)_i = u_i/δ. A *fuel* is f ∈ ℝˢ with f > 0, accuracy-moderate and not accuracy-tiny; launch(f) = √(log 2/(f·J)) and jump(f) = launch(f)/δ; for g ∈ ℝˢ, weights v and j ∈ ℕˢ, lineVar(f, g, v, j) = f·Σ_(i ≥ j) (g·v_i)², the sum running over the bank.

- (a) If |I| is accuracy-moderate, I has a seating.
- (b) stamp_e(v)(bankSpin_e(p)(b)) = stamp_e(w)(b) for every b whenever v(p(i)) = w(i) for all i; so stamp_e(quant(spin(p, v))) ∘ bankSpin_e(p) = stamp_e(quant v). stamp_e(quant 0) = 0 and stamp_e(v) = stamp_e(w) + stamp_e(v − w). For a seating, J·|I| ≤ N, J·|I| ≼_accuracy J, and stamps vanish at positions ≥ J·|I|.
- (c) |bucket x| ≤ δ_ℤ²; bucket 0 = 0 and bucket(±1) = ±δ_ℤ; x =ₐ bucket(x)/δ at accuracy for accuracy-moderate x; stamp_e(quant v) and stamp_e(quant v − quant w) are valid weights for all temperatures v, w on I.
- (d) For a fuel f: J·f·launch(f)² = log 2, with J·launch(f)² and launch(f) accuracy-moderate; and for a seat map e and temperatures v, w, lineVar(f, jump f, stamp_e(quant v − quant w), 0) = σ(dequant quant v, dequant quant w)².

*Proof route.* (a) Transfer (HyperfiniteLengthCategories §2.5) of the finite statement: [j] × I is equivalent to [j·|I|], which embeds in [N] when j·|I| ≤ N; here |I| ≤ Q_503000000ⁿ and J·Q_503000000ⁿ ≤ N by (C1), as 505000000 < 506000000. (b) Split b into the image of e and its complement (Mathlib `Equiv.Perm.viaEmbedding_apply`, `Equiv.Perm.viaEmbedding_apply_of_notMem`, transferred); with spin(p, v)_(p(i)) = v_i the second claim is the first with w = quant v. (c) ⌊δ⌋ = δ_ℤ as δ is a power of 2; for |x| ≤ Q_503000000ⁿ, |δx| + 1 ≤ δ², so the clamp is inactive and |x − bucket(x)/δ| ≤ 1/δ, which is accuracy-tiny by (C1); |bucket v_i − bucket w_i| ≤ 2δ_ℤ² ≤ cap whatever v_i and w_i are, as |bucket| ≤ δ_ℤ² and Q_503600000 exceeds 2·Q_503500000² by (C1), and the stamps are 0 off the image of e. (d) Each i occupies the J positions e(j, i), so lineVar = f·J·(launch(f)/δ)²·Σ_i (quant v_i − quant w_i)² = log 2·Σ_i (dequant(quant v)_i − dequant(quant w)_i)²; J·launch(f)² = log 2/f, and 1/f is accuracy-moderate.

*Needs:* §1.1; Mathlib `Equiv.Perm.viaEmbedding`, `Equiv.Perm.viaEmbedding_apply`, `Equiv.Perm.viaEmbedding_apply_of_notMem`; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategoriesPartII 1.1; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartII 5.14; ExtractionOfGaussianFlags §2.6.

**Checks.**

- *bucket rounds down.* bucket(1/(2δ)) = ⌊1/2⌋ = 0 while bucket(−1/(2δ)) = ⌊−1/2⌋ = −1, so quant is not odd in general; at the integers ±1, bucket(±1) = ±δ_ℤ exactly, which is what 4.14(c) uses. A rounding to the nearest integer would give 0 or ±1 at ±1/(2δ) depending on its tie rule and would not change (c).
- *The direction of bankSpin.* For I = {1, 2, 3}, p the cycle 1 ↦ 2 ↦ 3 ↦ 1 and v = 1_({1}), spin(p, v) = 1_({2}); at the position e(j, 1), stamp_e(quant spin(p, v)) ∘ bankSpin_e(p) takes the value of stamp_e(quant spin(p, v)) at e(j, 2), which is bucket(1) = δ_ℤ, equal to stamp_e(quant v) at e(j, 1). Composing with bankSpin_e(p⁻¹) instead reads e(j, 3), where the value is 0: the convention is pinned.
- *The variance identity on one index.* For I = {1}, v = 1 and w = 0: stamp_e(quant v − quant w) is δ_ℤ at the J positions e(j, 1), so lineVar(f, jump f, ·, 0) = f·J·(launch(f)/δ)²·δ_ℤ² = f·J·launch(f)² = log 2, and σ(dequant δ_ℤ, 0)² = log 2·(δ_ℤ/δ)² = log 2: the value σ(1, 0)² = log 2 of ExtractionOfGaussianFlags §2.6 (Checks). The computation uses only that e is injective: the seat map e(j, 1) = N − J + j is no seating, as e(0, 1) = N − J ≥ J = J·|I| by (C1), and gives the same value, so (d) needs no seating.
- *Validity needs no moderation; the approximation does.* For I = {1}, v = 2δ and w = −2δ, which are not accuracy-moderate: bucket(2δ) = min(δ_ℤ², ⌊2δ²⌋) = δ_ℤ² and bucket(−2δ) = −δ_ℤ², so stamp_e(quant v − quant w) is 2δ_ℤ² ≤ cap at the J positions e(j, 1) and 0 elsewhere, a valid weight. The approximation of (c) fails at x = 2δ: bucket(2δ)/δ = δ lies at distance δ from 2δ, which is not accuracy-tiny; at x = 1 it holds exactly, bucket(1)/δ = δ_ℤ/δ = 1.

Status: T1. Locator: OAI26lib, Play/Seat.lean (Seats, Seating, seat, bankSpin, stamp, stamp_hit, stamp_miss, stamp_spin, Seating.le, Seating.span, Seating.short); Play/Round.lean (bucket, quant, point, bucket_bound, bucket_close, bucket_zero, bucket_one, bucket_neg, stamp_valid, stamp_change_valid, stamp_change, stamp_zero, stamp_moves); Play/Target.lean (launch, jump, stamp_total, Seating.walk); Play/Band.lean (Fuel, fuel_spec); Play/Walk.lean (lineVar); proved in the collection's Lean development.

### 1.3 Compiling a menu onto blocks; the stock of a located cube; four-ray gaps; pairings with an invariant test

The *blocks* are Block = [repeats] and the *dots* Dot = Block × Pairing, with dot(u) = (0, u), ink(r) = {dot u : u ∈ r} and the read set full = Pairing. For rays X, Y, Z, W of an ensemble, the *four-ray gap* is gap(X, Y, Z, W) = d²(X, Y) + d²(Y, Z) + d²(Z, W) + d²(W, X) − d²(X, Z) − d²(Y, W), the normalised mean of quadGap; X, Y, Z, W are *thin at p* if gap(X, Y, Z, W) ≺_p 1; and smoke(X, b) is the normalised mean of excess(X(ω), 0, res b). A *stock* on a testable nonempty T over an object V with dim V > 0 is a legal map pool from the internal subsets of Dot to the rays of room(T, V) with:

- (perm) for every internal permutation p of Dot and every S, some internal permutation g of T has pool(p(S))∘g ≈_rich pool(S);
- (empty) pool(∅) = 0;
- (rectangles) for every rectangle (a, b, c, e) of subsets of Dot (HyperfiniteLengthCategoriesPartVI §4.13(d)), pool(a), pool(b), pool(c), pool(e) are thin at rich;
- (signal) energy pool({u}) is not price-negligible, for every dot u;
- (growth) (energy pool(S))² ≼_locPrice (|S| + 1)³;
- (tails) for 100 ≤ i ≤ 509999900 and |S| moderate at QS_i, smoke(pool S, Q_(i+2)) ≺_(res Q_i) 1.

The *read rays* of a stock z are Ξ_z(r) = pool(ink r) for r ∈ Reads.

- (a) For hyperfinite I with |I| accuracy-moderate and a menu m on I with log(|m| + 1) accuracy-moderate, there is a menu Γ on Dot with Scripts(m, Γ, tracks) (ExtractionOfGaussianFlagsPartV §1.4), and hlength(tracks, |I|) is locTier-moderate.
- (b) d²(X + Z, Y + W) + 2(pair(Y, X + Z) − pair(Y, X) − pair(Y, Z)) ≤ gap(X, Y, Z, W). So gap ≥ 0, and thin rays have X + Z ≈_p Y + W and pair(Y, X + Z) =ₐ_p pair(Y, X) + pair(Y, Z).
- (c) Let Γ be a menu on Dot, R hyperfinite with Tape(Dot, R) testable, and X flags with (V, X) a located cube for (ledgerD, locPrice, locTier, LocStep, Γ) (ExtractionOfGaussianFlags §2.7(a)) and dim V > 0. Then there is a stock on Tape(Dot, R) with pool(S) the ray x ↦ X(S, x), and pool is keyed by Γ at rich (ExtractionOfGaussianFlagsPartV §3.23).
- (d) If a ray Z of room(T, V) is fixed by every internal permutation of T and mild at nGoal, then pair(Z, Ξ_z(full)) ≤ₐ_ruby 0.

*Proof route.* (a) The scripts theorem of ExtractionOfGaussianFlagsPartV §1.4 needs |m|·2^|I| ≤ 2^tracks and tracks(tracks + 1) + |I| ≤ |Dot| = 2·repeats·N. Both terms of log(|m| + 1) + |I|·log 2 are at most Q_503000000ⁿ, and tracks·log 2 ≥ tracks/2 exceeds twice that by (C1); so |m|·2^|I| ≤ (|m| + 1)·2^|I| ≤ 2^tracks. Next tracks(tracks + 1) + |I| ≤ 3·Q_504000000² ≤ repeats, and hlength(tracks, |I|) ≤ 4·Q_503000000ⁿ·(2Q_504000000 + 1)² ≤ Q_509999900, all by (C1). (b) Superadditivity pair(A, B) + pair(A, C) ≤ pair(A, B + C) (HyperfiniteLengthCategoriesPartVI §2.6(a); for rays ExtractionOfGaussianFlagsPartV §3.11(a)) at A = X + Z with B = Y, C = W, and at A = W with B = X, C = Z; with d²(A, B) = energy A + energy B − 2pair(A, B) and energy(A + B) = energy A + energy B + 2pair(A, B) (HyperfiniteLengthCategoriesPartVI §§2.5(a) and 2.6(a); ExtractionOfGaussianFlagsPartV §3.11(a)) the difference of the two sides is 2(pair(X + Z, Y + W) − pair(X + Z, Y) − pair(W, X) − pair(W, Z)) ≥ 0; and d² ≥ 0. (c) Clause by clause, the normalised means of room(Tape(Dot, R), V) being tape averages divided by dim V: (perm) and the keyed clauses from the symmetry clauses of the located cube, a locTier-tiny value being rich-negligible as rich = res Q_509999900 and v(locTier) is equivalent to Q_509999900; (empty) from X(∅, x) = 0; (rectangles) from flatness, gap being the normalised mean of quadGap; (signal) from the singleton clause; (growth) from the growth clause; (tails) from the tail clause at LocStep(QS_i, Q_(i+2)). (d) For each block j let p_j exchange the blocks 0 and j, and queue_j be the set of dots of the blocks < j. Then (queue_j, queue_(j+1), p_j(ink full), ∅) is a rectangle, so by thinness and pool(∅) = 0, pool(queue_(j+1)) ≈_rich pool(queue_j) + pool(p_j(ink full)); (perm) and the invariance of Z give pair(Z, pool(p_j(ink full))) =ₐ_rich pair(Z, Ξ_z(full)); with superadditivity, pair(Z, Ξ_z(full)) ≤ₐ_rich pair(Z, pool(queue_(j+1))) − pair(Z, pool(queue_j)). Sum over the repeats blocks (repeats is locTier-moderate, so the sum of the errors stays rich-negligible, HyperfiniteLengthCategoriesPartII §4.12) and telescope (HyperfiniteLengthCategoriesPartII §4.13): res(repeats)·pair(Z, Ξ_z(full)) ≤ₐ_rich pair(Z, pool(Dot)) ≤ ‖Z‖·Q_100ⁿ·(2N·repeats + 1)^(3/4) by Cauchy–Schwarz (ExtractionOfGaussianFlagsPartV §3.11(b)) and (growth). Divide by res(repeats): ‖Z‖ ≼ Q_506000000ᵏ and N^(3/4)·repeats^(−1/4) ≤ Q_506000000·Q_509700000^(−1/4), so the right side is ruby-negligible by (C1).

*Needs:* §1.1; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartII 4.13; HyperfiniteLengthCategoriesPartII 5.14; HyperfiniteLengthCategoriesPartVI 2.5; HyperfiniteLengthCategoriesPartVI 2.6; HyperfiniteLengthCategoriesPartVI 4.13; ExtractionOfGaussianFlags §2.7; ExtractionOfGaussianFlagsPartV 1.4; ExtractionOfGaussianFlagsPartV 3.10; ExtractionOfGaussianFlagsPartV 3.11; ExtractionOfGaussianFlagsPartV 3.17; ExtractionOfGaussianFlagsPartV 3.23.

**Checks.**

- *The gap is a square in the bilinear case.* For vectors of a real inner product space with d²(A, B) = |A − B|² and pair the inner product, expanding gives gap(X, Y, Z, W) = |X − Y + Z − W|², and the inequality of (b) is an equality; for X = 1, Y = Z = W = 0 in ℝ both sides are 1. For rays the pairing is only superadditive, which is why (b) is an inequality.
- *A rectangle of complements.* For a read set a and its complement ā in Pairing, (a, full, ā, ∅) is a rectangle of read sets (an element of a satisfies the first alternative, one of ā the second), and so is its image (ink a, ink full, ink ā, ∅) of sets of dots, where a dot outside block 0 lies in none of the four sets and satisfies the first alternative. Thinness then gives Ξ_z(a) + Ξ_z(ā) ≈_rich Ξ_z(full), the additivity over complementary read sets that 2.4(b) and 2.5(a) use. It needs read sets: for a set S of dots, (S, ink full, Dot ∖ S, ∅) is no rectangle, since a dot of block 1 lies in exactly one of S and Dot ∖ S and in neither ink full nor ∅, which breaks both alternatives.
- *The invariant test at Z = 0.* Both sides of (d) are 0. The sign is what matters: for Z = const(−1), which is fixed by every permutation, (d) gives −pair(1, Ξ_z(full)) ≤ₐ_ruby 0, a lower bound on the trace, used with Z = 1_A in 2.4(c).

Comparison: (a) serves OAI26TSF §13.2.2 (p. 354); (d) is the bound of OAI26TSF §13.2.7 (p. 371) for the pairing with an independent test, proved there and here by adjoining blocks.

Status: T1. Locator: OAI26lib, Launch/Keys.lean (place, echo_sew, tracks, compile, cost); Launch/Stock.lean (repeats, Block, Dot, dot, ink, full, ink_rect, Stock, X, legal_X, empty, thin, growth, smoke_spark, mild, farm); Launch/Skew.lean (gap, Thin, gap_split, gap_nn, Thin.near, Thin.pair, smoke, smoke_nn); Launch/Silent.lean (queue, append, card_bound, silent_step, silent); proved in the collection's Lean development.

### Examples

The bank [N] with its two pairings live and spare; the three-cycle on {1, 2, 3} with its bank permutation; the one-index variance identity σ(1, 0)² = log 2; the rectangle (a, full, ā, ∅) of complementary read sets; the stock of a located cube.

### Dependencies

- 1.1 uses HyperfiniteLengthCategories 2.4; HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategoriesPartII 1.1; HyperfiniteLengthCategoriesPartII 1.2; HyperfiniteLengthCategoriesPartII 2.7; HyperfiniteLengthCategoriesPartII 5.14.
- 1.2 uses 1.1; Mathlib's `Equiv.Perm.viaEmbedding`, `Equiv.Perm.viaEmbedding_apply`, `Equiv.Perm.viaEmbedding_apply_of_notMem`; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategoriesPartII 1.1; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartII 5.14; ExtractionOfGaussianFlags §2.6.
- 1.3 uses 1.1; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartII 4.13; HyperfiniteLengthCategoriesPartII 5.14; HyperfiniteLengthCategoriesPartVI 2.5; HyperfiniteLengthCategoriesPartVI 2.6; HyperfiniteLengthCategoriesPartVI 4.13; ExtractionOfGaussianFlags §2.7; ExtractionOfGaussianFlagsPartV 1.4; ExtractionOfGaussianFlagsPartV 3.10; ExtractionOfGaussianFlagsPartV 3.11; ExtractionOfGaussianFlagsPartV 3.17; ExtractionOfGaussianFlagsPartV 3.23.

## Layer 2: Grading by shifted bins; rounding averaged over grid shifts; opposed integral rays and their first statistics

This layer grades the stock by the shifted bins of its full read ray, shifts the graded rays by equally spaced offsets and rounds them to integral rays, compares the hard rounding with a soft one in mean square averaged over the offsets, and assembles from the rounded rays a family of opposed integral rays indexed by token names. It proves that the family has the first statistics of a sum of independent summands up to negligible errors, and the symmetries it inherits from the located cube.

### 2.4 Grading the stock by shifted bins; the packed tray

Fix a stock z on T over V (1.3). The bins at G (HyperfiniteLengthCategoriesPartVI §4.16) are taken with n = height − 1 rows above the first, k = breadth shifts, a = −depth and h = tread, so that b = a + n·h = depth, ht = res tread and err = res(tread/breadth). The *rain* is Rain = Throw × Level × Jog with Throw = [breadth], Level = [height] and Jog = [skips], and Samples(T) = T × Rain. On a sample w = (t, p, j, k), piece(w) = part(p, Ξ_z(full)(t), j), the slice j of the shifted bins p of the flag Ξ_z(full)(t); tray(z) is the tray of these sectors on room(Samples T, V) (ExtractionOfGaussianFlagsPartV §3.21). For rays U, W of room(T, V): bounce(U) is the ray of the lab of tray(z) with value see_(piece w)(U(t)) at w; loss(U, W) = d²(U, W) − d²(bounce U, bounce W); cast(r) = bounce(Ξ_z(r)) for r ∈ Reads; trim is the clamp of Ξ_z(full) to [−depth, depth]; and for a fixed subobject A of V, mix(A) = dim(lo ⊓ A) + dim(hi ⊓ A), lo and hi being the endpoint cuts of tray(z). Lengths are normalised by dim V.

- (a) share(tray z) = 1/res(height); smoke(bounce U, b) ≤ smoke(U, b); 0 ≤ loss(U, W) ≤ gap(U, W, X, Y) + loss(U, X) + loss(W, Y) for all rays X, Y; and loss(U, W) ≤ (16·res(spark)/ht)·(gap(U, Ξ_z(full), W, 0)/4 + err·(energy U + energy W + 2)) + 2·smoke(U, spark) + 2·smoke(W, spark).
- (b) loss(Ξ_z(a), Ξ_z(ā)) is ruby-negligible for every read set a; d²(cast a, cast b) =ₐ_ruby d²(Ξ_z a, Ξ_z b), and likewise the energies; cast(∅) = 0; the casts of a rectangle of read sets are thin at pearl; and Ξ_z(full) ≈_ruby trim.
- (c) With ε = share/pearl: dim lo + dim hi ≥ 1 − ε, and mix(A) ≤ dim A + ε for every fixed subobject A. So tray(z) is packed at peak (ExtractionOfGaussianFlagsPartV §3.22(c)).

*Proof route.* (a) On each sample the slices have Σ_j dim obj = dim V (HyperfiniteLengthCategoriesPartVI §4.15(a)), and a normalised mean over the tray is the room mean over t of avg_p Σ_j avg_k, with res(height) = |Level|; smoke by HyperfiniteLengthCategoriesPartVI §4.15(b); loss ≥ 0 and the edge bound by ExtractionOfGaussianFlagsPartIV §1.1(c) (HyperfiniteLengthCategoriesPartVI §4.15(c), averaged); the last bound by the first loss bound of ExtractionOfGaussianFlagsPartIV §1.1(c) with W = 0 in its bill (§1.1(b) there), at r = res(spark), with d₁(F, 0) ≤ pair(F, F) + dim V atom by atom. (b) The rectangle (a, full, ā, ∅) is thin (1.3), so by (a) and (tails) at i = 509300000 the loss of the pair is ruby-negligible; the distance of casts by the edge bound on (a, b, ā, b̄); trim: d²(Ξ_z(full), trim) ≤ smoke(Ξ_z(full), spark), ruby-negligible by (tails). (c) The incidence estimate of HyperfiniteLengthCategoriesPartVI §4.16(d) for A gives |ht·res(height)·(mix(A) − dim A) − 2·pair(1_A, trim)| ≤ 2·err·dim A; 1.3(d) for Z = 1_A, with (b), gives pair(1_A, trim) ≤ₐ_ruby 0, and for A = ⊤ with Z = const(−1) also ≥ₐ_ruby 0. Put h = ht, H = res(height), B = res(breadth) and p_A = pair(1_A, trim); the normalised dim A lies in [0, 1]. Choose a nonnegative ruby-negligible ρ_A with 2p_A ≤ ρ_A, and for A = ⊤ also with −2p_A ≤ ρ_A. Then mix(A) − dim A ≤ 2/(B·H) + ρ_A/(h·H), and 1 − mix(⊤) has the same upper bound. Since B ≥ 4·pearl, the first term is at most 1/(2H·pearl); since ρ_A is ruby-negligible and h = res(1/Q_509200000), (C1) gives ρ_A ≤ h/(2·pearl), so the second term is also at most 1/(2H·pearl). Their sum is at most share/pearl, and share/pearl ≺_peak share.

*Needs:* §§1.1 and 1.3; HyperfiniteLengthCategoriesPartII 5.14; HyperfiniteLengthCategoriesPartVI 4.15; HyperfiniteLengthCategoriesPartVI 4.16; ExtractionOfGaussianFlagsPartIV §1.1; ExtractionOfGaussianFlagsPartV 3.21; ExtractionOfGaussianFlagsPartV 3.22.

**Checks.**

- *The bins are symmetric.* a = −depth and b = a + (height − 1)·tread = −depth + 2·depth = depth, so trim clamps to [−depth, depth]; center(j) = −depth + min(j, height − 1)·tread runs from −depth to depth.
- *The share.* Each sample has the height slices j ∈ Level, whose objects have dimensions summing to dim V; averaging over Level divides by res(height), so the lab has mass dim V/res(height) and share = 1/res(height), consistently with (c), where ε = share/pearl is a negligible fraction of the share.

Comparison: OAI26TSF §13.2.7 (p. 371) counts the endpoints of a random bin of the full grading; here the packing bounds the sum of the endpoint dimensions and the sum of their intersections with each fixed subobject, as in (c).

Status: T2. Locator: OAI26lib, Launch/Rack.lean (height, breadth, tread, depth, skips, Throw, Level, Jog, Rain, Samples, bins, ht, err, part, piece, tray, share, pay_room, pay_tray); Launch/Bounce.lean (bounce, bounce_smoke, loss, loss_nn, loss_edge, loss_price, light_pair, cast, cast_empty, cast_pair, cast_energy, cast_thin, cast_mild, trim, trim_near); Launch/Anchor.lean (mix, mix_error, trim_pair_le, trim_pair_ge, high_mix, low_mix, packed); proved in the collection's Lean development.

### 2.5 Rounding averaged over grid shifts; the integral rays of the grading

pole is the ray of the lab of tray(z) equal on each sample to the constant flag const_(center(j)) of its level j. jog(k) = min(k/skips, 1)/K; offset(s, j, k) = jog(k) for s = plus and −(center(j) + jog(k)) for s = minus; stepRay(s) is the ray with value const_(offset(s, j, k)) at the sample (t, p, j, k); rock(r, s) = cast(r) + stepRay(s); and the *rocking system* is the calibrated system at pearl whose seeds are the pairs (rock(r, s), rock(r̄, rev s)). For real x and an integer S ≥ 1, ramp_S(x) = max(⌊x⌋, ⌊x⌋ + 1 + S·(x − ⌊x⌋ − 1)) (`ramp`), and ramp = ramp_skips on ℝˢ; chop(x) = min(rawRad, max(x, −rawRad)). The *hard curve* is x ↦ chop⌊Kx⌋ and the *soft curve* x ↦ chop ramp(Kx); hard_s and soft_s are these for s = plus and their flips for s = minus. tune(U, s) = (bounce U + stepRay s) bent by hard_s; horn(r, s) = tune(Ξ_z(r), s); and the *horn system* is the calibrated system at peak whose seeds are the pairs (horn(r, s), horn(r̄, rev s)).

- (a) cast(full) ≈_pearl pole and cast(r) + cast(r̄) ≈_pearl pole; the rocking system is a calibrated system, with beams (rock(r, s), rock(r̄, rev s)).
- (b) If Ky = Kx + 1/skips, then (chop⌊Kx⌋ − chop ramp(Kx))² ≤ chop⌊Ky⌋ − chop⌊Kx⌋.
- (c) For a flag X of V and a sign s, let dress_f(j, k) be X + const_(offset(s, j, k)) rescored by f. Then avg_(k∈Jog) d(dress_hard(j, k), dress_soft(j, k))² ≤ (2·res(rawRad)/res(skips))·dim V, with hard = hard_s and soft = soft_s. Hence tune(U, s) ≈_peak (bounce U + stepRay s) bent by soft_s, and U ≈_pearl W gives tune(U, s) ≈_peak tune(W, s).
- (d) tune(U, s) has integer scores in [−rawRad, rawRad]; the horn system is a calibrated system, with beams (horn(r, s), horn(r̄, rev s)).
- (e) If p is a permutation of T with Ξ_z(full)∘p ≈_rich Ξ_z(full) and U∘p ≈_rich W, then tray(z) follows tune(U, s) to tune(W, s) at peak along p × id.
- (f) *Rounding averaged over grid shifts, over ℝ.* Let S ≥ 1 be an integer and c : ℝ → ℝ nondecreasing with c(y) − c(x) ≤ y − x for x ≤ y. For every real a: ⌊a⌋ ≤ ramp_S(a) ≤ a and ramp_S(a) ≤ ⌊a + 1/S⌋; (c(ramp_S a) − c(⌊a⌋))² ≤ c(⌊a + 1/S⌋) − c(⌊a⌋); and (1/S)·Σ_(k<S) (c(⌊a + k/S⌋) − c(ramp_S(a + k/S)))² ≤ (c(⌊a⌋ + 1) − c(⌊a⌋))/S (`mean_sq_floor_sub_ramp_le`), which is at most 1/S by the Lipschitz bound. If moreover |c| ≤ R, the mean is also at most 2R/S. Clause (b) is the second statement, transferred (HyperfiniteLengthCategories §2.5), at a = Kx, S = skips and c = chop, and the bound of (c) follows from the third, atom by atom.

*Proof route.* (f) T1. Put a = ⌊a⌋ + φ with 0 ≤ φ < 1. The second branch of the max is ⌊a⌋ + 1 − S(1 − φ) ≤ ⌊a⌋ + φ = a, as (S − 1)(1 − φ) ≥ 0; so ⌊a⌋ ≤ ramp_S(a) ≤ a < ⌊a⌋ + 1. If φ < 1 − 1/S, the second branch is < ⌊a⌋, so ramp_S(a) = ⌊a⌋ = ⌊a + 1/S⌋; otherwise ⌊a + 1/S⌋ = ⌊a⌋ + 1 > ramp_S(a). c is monotone and 1-Lipschitz, so 0 ≤ c(ramp_S a) − c(⌊a⌋) ≤ φ < 1, its square is at most itself, and it is at most c(⌊a + 1/S⌋) − c(⌊a⌋). Apply this at a + k/S for k < S: the terms are at most h(k + 1) − h(k) with h(k) = c(⌊a + k/S⌋), which telescope to h(S) − h(0) = c(⌊a⌋ + 1) − c(⌊a⌋) ≤ 1, and to at most 2R when |c| ≤ R. (b) T1: (f) transferred. (c) T1 for the average: K·jog(k + 1) = K·jog(k) + 1/skips for k < skips. In a frame (HyperfiniteLengthCategoriesPartVI §4.12(d)) a score x contributes for s = plus, by (b), at most h(k + 1) − h(k) with h(k) = chop⌊K(x + jog k)⌋, and for s = minus the same after x ↦ center − x; the sum over k < skips telescopes to h(skips) − h(0) ≤ 2·rawRad, and the masses sum to dim V. The tray mean then bounds d² by 2·res(rawRad)/res(skips), which is peak-negligible by (C1), as skips = Q_509050000 and rawRad = Q_507100000. T2 for the rest: the soft curve is gentle at pearl with slope skips·K (ExtractionOfGaussianFlagsPartV §3.14), and bounce does not increase d (HyperfiniteLengthCategoriesPartVI §4.15(b)). (a) T2: trim on a slice lies within [center − h, center + h] (HyperfiniteLengthCategoriesPartVI §4.16(a)), so d²(bounce trim, pole) ≤ ht², with 2.4(b); thinness on (r, full, r̄, ∅); offset(s, j, k) + offset(rev s, j, k) = −center(j), so the step rays of opposite seeds sum to the ray const_(−center), and the seed pairs are opposed (ExtractionOfGaussianFlagsPartV §3.13). (d) T2: the values of hard_s are integers in [−rawRad, rawRad]; horn(r, s) ≈_peak rock(r, s) bent by soft_s by (c), and bends of beams by gentle curves are beams, the partner bent by the flip (ExtractionOfGaussianFlagsPartV §3.14(a)), with flip(soft_s) = soft_(rev s). (e) T2: the endpoints of tray(z) follow p by the leakage bounds of HyperfiniteLengthCategoriesPartVI §4.16(d); for the rank distance rd of ExtractionOfGaussianFlagsPartV §3.12, clamping costs rd(A ⊓ B ⊔ C, A ⊓ D ⊔ F) ≤ rd(B, D) + rd(C, F), from the compatibility of leak with ⊓ and ⊔ there; then (c).

*Needs:* §§1.3 and 2.4; Mathlib `Int.floor`; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategoriesPartII 4.13; HyperfiniteLengthCategoriesPartII 5.14; HyperfiniteLengthCategoriesPartVI 4.12; HyperfiniteLengthCategoriesPartVI 4.15; HyperfiniteLengthCategoriesPartVI 4.16; ExtractionOfGaussianFlagsPartV 3.11; ExtractionOfGaussianFlagsPartV 3.12; ExtractionOfGaussianFlagsPartV 3.13; ExtractionOfGaussianFlagsPartV 3.14; ExtractionOfGaussianFlagsPartV 3.21; ExtractionOfGaussianFlagsPartV 3.22.

**Checks.**

- *The soft rounding, computed.* For S = 4: ramp_4(1/2) = max(0, 1 + 4(1/2 − 1)) = max(0, −1) = 0, and ramp_4(9/10) = max(0, 1 − 4/10) = 3/5 ≤ ⌊9/10 + 1/4⌋ = 1. For S = 2, a = 3/5 and c the identity: ramp_2(3/5) = 1/5 and ramp_2(11/10) = max(1, 2 + 2(11/10 − 2)) = 1, so the mean in (f) is ((0 − 1/5)² + (1 − 1)²)/2 = 1/50 ≤ (c(1) − c(0))/2 = 1/2.
- *S ≥ 1 is needed.* For S = 0 the formula gives ramp_0(a) = ⌊a⌋ + 1 > a for non-integer a, and the bound ramp_S(a) ≤ a fails.
- *The Lipschitz bound is needed.* For S = 1, ramp_1(a) = a, and (f) reads (c(⌊a⌋) − c(a))² ≤ c(⌊a⌋ + 1) − c(⌊a⌋); for c(x) = 10x and a = 9/10 the left side is 81 and the right side 10.
- *The jog steps.* jog(0) = 0 and jog(skips) = 1/K, and K·jog(k + 1) − K·jog(k) = 1/skips for k < skips: the skips offsets divide one mesh 1/K of the hard rounding into equal steps.
- *Opposite offsets.* offset(plus, j, k) + offset(minus, j, k) = jog(k) − center(j) − jog(k) = −center(j): the sum of the step rays of two opposite seeds is const_(−center), which cancels pole, so rock(r, s) + rock(r̄, rev s) ≈_pearl 0 by (a).

Classification: (b)–(c) use the technique of dithered rounding: the grid is shifted, here by skips equally spaced values, before a hard rounding, and the shifts are averaged. The estimate, a comparison in mean square of the hard rounding with a soft one by monotonicity and telescoping, is the collection's own; it is proved above, and 2.5(f) states it over ℝ. FloatingPointArithmetic places stochastic rounding outside its scope, in its section "Beyond this roadmap". Comparison: OAI26TSF §13.2.6 (p. 367) shifts the boundaries uniformly within half a mesh; here the hard rounding is averaged over skips shifts and compared with a soft rounding.

Status: T1 for (b), the bound of (c) and (f); T2 for the rest; (f) is written here. Locator: OAI26lib, Launch/Rocking.lean (pole, pole_near, cast_opp, jog, jog_range, jog_step, offset, stepRay, step_add, step_cancel, launch, launch_split, launchBay, launch_beam); Launch/Step.lean, namespace Notch (chop, chop_short, run, range, step, pay), with soft, hard, wind, dial, wind_flip, gentle, wind_gentle, dial_cell; Launch/Wind.lean (dress, overhead, which is private, tune, tune_box, tune_whole, tune_soft, tune_near, horn, horn_split, hornBay, horn_beam); Launch/Track.lean (endpiece, corner, corner_leak, dress_see, follows); proved in the collection's Lean development.

### 2.6 Families of opposed integral rays indexed by token names; playing, even and free families; gains

weigh(x) = min(|x|, clip·K)². For a cell c, a sign s and x ∈ ℝˢ, effect(c, s, x) = sign(s)·weigh(x) + 2clip·K·x if c is the variance instruction and |val c|·x otherwise; dial(c, s) is the curve x ↦ effect(c, s, x); side(c, s) = rev s if c is a coefficient cell with val c < 0, and s otherwise. A *deck* on an ensemble E consists of a calibrated system at peak and a legal map tok from Tok to the rays of E such that (tok(n, s), tok(n, rev s)) is a wave of the system (ExtractionOfGaussianFlagsPartV §3.16(d)) for all n, s. Its *base* is base(r, s) = tok(readName r, s), its *paths* path(b, q, s, j) = tok(pathName(b, q, j), s), its *singletons* x(u, s) = base({u}, s), and a(u, c, s) = x(u, side(c, s)) bent by dial(c, s), with the atoms atom(b, q, s, i) = a((b, i), q_i, s). The deck *plays* if path(b, q, s, 0) ≈_peak 0 and path(b, q, s, i + 1) ≈_peak path(b, q, s, i) + atom(b, q, s, i) for i ∈ Bank; it has Box(r) if every token lies in the box r (integer scores in [−r, r]). *Gains* are g ≥ 0 moderate at polish, acting on rays by scaling; cool = 1/K, dry = 1/K² and ν = 1/N. The derived rays are Y(r, s) = cool·base(r, s), X(u, s) = cool·x(u, s), Wind(u, s) = dry·a(u, variance, s), run(b, v, s, j) = cool·path(b, linear v, s, j), M(b, s) = ν·cool·path(b, linear 1, s, N), Vane(b, s) = ν·dry·path(b, spread, s, N) and line(g, v, s, j) = g·cool·path(live, linear v, s, j). For an internal permutation g of the samples of a room, Spot(g, u, v) means x(u, s)∘g ≈_peak x(v, s) for both signs s. A deck on a room is *even* if every permutation p of Pairing has some g with Spot(g, p(u), u) for all u, and *free* if every permutation p of Bank has some g with Spot(g, (live, p(i)), (live, i)) for all i. It *melts* if run(b, v, plus, N) ≈_nGoal Y(marks(b, v), plus) for every b and every 0/1 weight v, where marks(b, v) = {(b, i) : v_i = 1}.

- (a) Atoms are waves. For a playing deck, path(b, q, s, N) has a score by atom(b, q, s, ·), and so has each prefix by the atoms before it; against calibrated rays the pairing with M(b, s) equals through peak the bank average of the pairings with X((b, i), s), and likewise for Vane(b, s) and Wind((b, i), s). Wind(u, s) = X(u, s) bent by x ↦ sign(s)·min(|x|, clip)² + 2clip·x.
- (b) If two rays have scores by families over Bank that match after a permutation of Bank and an internal permutation g of the samples, the two rays match after g. So, for a playing deck, Spot(g, (b, p(i)), (b′, i)) and q(p(i)) = q′(i) for all i give path(b, q, s, N)∘g ≈_peak path(b′, q′, s, N); and Spot(g, (b, i), (b, i)) for all i < j, with j ≤ N, gives path(b, q, s, j)∘g ≈_peak path(b, q, s, j).
- (c) For a playing deck and valid weights (including v + w in the additive assertion): line(g, v, s, N) ≈_peak line(h, w, t, N) if sign(s)·g·v_i = sign(t)·h·w_i for all i; line(g, v, s, N) ≈_peak 0 if v = 0; line(g, v + w, plus, N) ≈_peak line(g, v, plus, N) + line(g, w, plus, N); and if v_i = 0 for i ≥ n, with n ≤ N, then line(g, v, s, N) ≈_peak line(g, v, s, n).

*Proof route.* T2. Folds give scores (ExtractionOfGaussianFlagsPartV §3.16(b); Bank is G-small and res N is peak-moderate); calibrated rays are determined up to ≈_peak by their pairings with calibrated rays (ExtractionOfGaussianFlagsPartV §3.13(b)); pair(X∘g, Y) = pair(X, Y∘g⁻¹) (ExtractionOfGaussianFlagsPartV §3.17), and residue sums over Bank are invariant under permutations (HyperfiniteLengthCategoriesPartII §4.12); for a cell of coefficient v_i and gain g, pair(atom, Z) = res(sign(s)·g·v_i)·pair(X((live, i), plus), Z) by the splitting of the beam (X(u, plus), X(u, minus)) (ExtractionOfGaussianFlagsPartV §§3.13(a) and 3.14(a)). The formula for Wind: the scores of a(u, variance, s) are effect(variance, s, ·) of those of x(u, s), and dry·(sign(s)·min(K|y|, clip·K)² + 2clip·K·Ky) = sign(s)·min(|y|, clip)² + 2clip·y for the score y of X(u, s).

*Needs:* §1.1; HyperfiniteLengthCategoriesPartII 4.12; ExtractionOfGaussianFlagsPartV 3.11; ExtractionOfGaussianFlagsPartV 3.13; ExtractionOfGaussianFlagsPartV 3.14; ExtractionOfGaussianFlagsPartV 3.16; ExtractionOfGaussianFlagsPartV 3.17.

**Checks.**

- *The variance atom, computed.* For a score y of X(u, plus) with |y| ≤ clip, the score of Wind(u, plus) is y² + 2clip·y, and for y = clip + 1 it is clip² + 2clip·(clip + 1): the square is clipped and the linear term is not. Without the factor dry, the score would be K² times larger, and the bank average of the Wind pairings in (a) would not be on the scale of the Vane rays.
- *Negative coefficients change sides.* For c = entr(−3) (val c = −3) and s = plus, side(c, plus) = minus and the atom is x(u, minus) bent by x ↦ 3x; through the beam (X(u, plus), X(u, minus)) its pairings are those of −3·X(u, plus), as the coefficient −3 asks. Without the change of side the atom would pair like +3·X(u, plus).
- *The zero cell.* For c = entr(0), val c = 0 and effect(c, s, x) = 0, so the atom is the zero ray: a page of zero coefficients gives line(g, 0, s, N) ≈_peak 0, the second clause of (c).

Comparison: OAI26TSF Definition 13.14 (p. 367) takes as labels complete systems of mutually orthogonal idempotents, with sum the identity, indexed by a moderate set of outcomes; here the labels are opposed pairs of integral rays along which the calibrated rays of a system split.

Status: T2. Locator: OAI26lib, Play/Atom.lean (weigh, sign, effect, effect_mono, effect_flip, dial, dial_rev, dial_tame, dial_whole, side, side_rev, side_variance); Play/Deck.lean (Deck, base, path, x, a, atom, base_wave, path_wave, atom_wave, Box, Plays, Plays.fold, Plays.score, Plays.score_at, twin); Play/Gain.lean (Gain, mul, cool, dry, pool); Play/Numbers.lean (Y, X, Wind, run, M, Vane, Plays.avg, Plays.V_pair, Plays.M_pair, wind, wind_energy); Play/Act.lean (Spot, Plays.spin, Plays.hold, Even, Free); Play/Line.lean (line, cell, line_run, line_beam, cell_span, Plays.line, Plays.finish); Play/Linear.lean (vector, cell_pair, Plays.line_eq, Plays.line_zero, Plays.line_add); Play/Melt.lean (marks, Melt); proved in the collection's Lean development.

### 2.7 The first statistics; the family of the stock and its symmetries

peel_b(x) = max(0, x − |b|/2) + min(0, x + |b|/2), and burn(X, b) is the energy of X bent by peel_b. A deck d has the *first statistics* if:

- (add) Y(r ∪ {u}, plus) ≈_nGoal Y(r, plus) + X(u, plus) for u ∉ r;
- (zero) Y(∅, plus) ≈_nGoal 0;
- (low) energy X(u, plus) is not price-negligible;
- (high) X(u, plus) is mild at price;
- (short) ν·Y(r, plus) ≈_jGoal 0;
- (tail at clip) burn(X(u, plus), clip) ≺_dGoal 1;
- (tail at warm) burn(X(u, plus), warm) ≺_wGoal 1.

For a seat map k of I, a read set r and l ⊆ I, Matches(k, r, l) means that (live, k(j, i)) ∈ r if and only if i ∈ l. place(k) is the patch (j, i) ↦ dot(live, k(j, i)) of [J] × I into Dot (ExtractionOfGaussianFlagsPartV §1.4), through k, the active bank and block 0; perform(k, p) is the permutation of Samples(Tape(Dot, R)) acting on tapes by align(echo(place k, p)) and fixing Rain. For a tray s of a room room(Ω, V), a deck d on its lab, a menu m on I and a map act from the permutations of packets on I to the permutations of Ω, Marked(k, m, act, d) means:

- (spin) every permutation p of Pairing has some g along which s follows x(p(u), b) to x(u, b), for all u and b;
- (rotate) for every permutation p of I, s follows x(e_p(u), b) to x(u, b) along act(sew p), where e_p = bankSpin_k(p) acts on the active bank;
- (pos) for p ∈ m preserving l and every read set r with Matches(k, r, l), s follows base(r, plus) to itself along act(p);
- (neg) the same for minus when p preserves the complement of l.

- (a) z has a deck d on tray(z) with base(r, plus) = horn(r, plus), base(r, minus) = horn(r̄, minus) and Box(rawRad), built on the horn system (the library's statement does not record the calibrated system).
- (b) cast(r) ≈_nGoal cool·horn(r, plus).
- (c) Every deck on tray(z) with the base of (a) has the first statistics.
- (d) If Tape(Dot, R) is testable, z is keyed at rich by a menu Γ on Dot with Scripts(m, Γ, tracks), |I| is accuracy-moderate and k is a seat map, then every such deck is Marked(k, m, perform k).
- (e) A deck with the first statistics that plays melts, and then M(b, s) ≈_jGoal 0 for all b and s.

*Proof route.* T2. (a) 2.5(d). (b) Per score, (x − chop⌊K(x + jog)⌋/K)² ≤ max(x − fade, 0)² + max(−fade − x, 0)² + K⁻², as |x − ⌊K(x + jog)⌋/K| ≤ 1/K and fade ≤ rawRad/K by (C1); so d² ≤ smoke(Ξ_z(r), fade) + K⁻², nGoal-negligible by (tails) at i = 506000000. (c) (add): thin casts on (r, r ∪ {u}, {u}, ∅) (2.4(b)) with (b); (low) from (signal); (high) and (short) from (growth), energy Y(r) ≤ Q_100ⁿ·(2N + 1)^(3/2) and N^(1/2) exceeding every Q_505000000ⁿ by (C1); (tail at clip) and (tail at warm) from (tails) at i = 503500000 and i = 500000000, with burn(X, b) ≤ smoke(X, a) for a ≤ b/2. (d) The permutation clause of keyed families (ExtractionOfGaussianFlagsPartV §3.23) through echo(sew p) = sew(raise p) and the images of ink; ExtractionOfGaussianFlagsPartV §3.23(b) for Scripts at hlength (locTier-moderate, 1.3(a)); then 2.5(e). (e) The prefixes run(b, v, plus, j) and Y(the marks at positions < j, plus) are near 0 at j = 0 by (zero) and the play, and take through nGoal the same increment at each step: 0 where v_j = 0 and X((b, j), plus) where v_j = 1, by (add); so they are nGoal-near at j = N (ExtractionOfGaussianFlagsPartV §3.11(e), Bank = [N] being G-small by 1.1(b) and res N nGoal-moderate). For M: melting at v = 1, then (short); the other sign through the beam (M(b, plus), M(b, minus)).

*Needs:* §§1.1, 1.2, 1.3, 2.4, 2.5 and 2.6; HyperfiniteLengthCategoriesPartII 5.14; ExtractionOfGaussianFlagsPartV 1.4; ExtractionOfGaussianFlagsPartV 3.11; ExtractionOfGaussianFlagsPartV 3.13; ExtractionOfGaussianFlagsPartV 3.17; ExtractionOfGaussianFlagsPartV 3.22; ExtractionOfGaussianFlagsPartV 3.23.

**Checks.**

- *peel against the excess.* peel_b(x) = 0 for |x| ≤ |b|/2 and peel_b(x)² = max(|x| − |b|/2, 0)², which is at most max(x − a, 0)² + max(−x − a, 0)² for 0 ≤ a ≤ |b|/2: this is burn(X, b) ≤ smoke(X, a), and the constants fit, Q_503500002 ≤ clip/2 and Q_500000002 ≤ warm/2.
- *(short) is a statement about the bank weight.* energy(ν·Y(r, plus)) = N⁻²·energy Y(r, plus) ≤ N⁻²·Q_100ⁿ·(2N + 1)^(3/2), of order Q_100ⁿ·N^(−1/2): negligible at jGoal = res Q_505000000, while energy Y(r, plus) itself is not required to be small for every read set. At r = ∅ both energies are nGoal-negligible by (zero); for the family of the stock in (a) they are 0, since cast(∅) = 0 (2.4(b)) and the plus hard curve reads ⌊K·jog(k)⌋ = ⌊k/skips⌋ = 0 at every k < skips, so that horn(∅, plus) = 0.

Comparison: OAI26TSF §13.2.6 (p. 366) states additivity for disjoint and complementary blocks.

Status: T2. Locator: OAI26lib, Play/First.lean (peel, peeling, burn, burn_beam, warm, wGoal, First, First.copy, First.mild, First.burn_clip); Launch/Pack.lean (seed, fade, horn_near, energy, soot_bound, primed); Launch/Rehearse.lean (perform, X_spin, invariant, marked); Launch/Keys.lean (place, echo_sew, sew_place); Play/Melt.lean (First.melt, Melt.eq, First.mean); Play/Cast.lean (Matches, Marked); proved in the collection's Lean development.

### Examples

The bins of the stock with their symmetric range [−depth, depth]; the soft rounding at S = 2 and S = 4; the hard and soft curves of a sign with their flips; the variance atom and an atom of coefficient −3; the family of the stock built on the horn system.

### Dependencies

- 2.4 uses 1.1, 1.3; HyperfiniteLengthCategoriesPartII 5.14; HyperfiniteLengthCategoriesPartVI 4.15; HyperfiniteLengthCategoriesPartVI 4.16; ExtractionOfGaussianFlagsPartIV §1.1; ExtractionOfGaussianFlagsPartV 3.21; ExtractionOfGaussianFlagsPartV 3.22.
- 2.5 uses 1.3, 2.4; Mathlib's `Int.floor`; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategoriesPartII 4.13; HyperfiniteLengthCategoriesPartII 5.14; HyperfiniteLengthCategoriesPartVI 4.12; HyperfiniteLengthCategoriesPartVI 4.15; HyperfiniteLengthCategoriesPartVI 4.16; ExtractionOfGaussianFlagsPartV 3.11; ExtractionOfGaussianFlagsPartV 3.12; ExtractionOfGaussianFlagsPartV 3.13; ExtractionOfGaussianFlagsPartV 3.14; ExtractionOfGaussianFlagsPartV 3.21; ExtractionOfGaussianFlagsPartV 3.22.
- 2.6 uses 1.1; HyperfiniteLengthCategoriesPartII 4.12; ExtractionOfGaussianFlagsPartV 3.11; ExtractionOfGaussianFlagsPartV 3.13; ExtractionOfGaussianFlagsPartV 3.14; ExtractionOfGaussianFlagsPartV 3.16; ExtractionOfGaussianFlagsPartV 3.17.
- 2.7 uses 1.1, 1.2, 1.3, 2.4, 2.5, 2.6; HyperfiniteLengthCategoriesPartII 5.14; ExtractionOfGaussianFlagsPartV 1.4; ExtractionOfGaussianFlagsPartV 3.11; ExtractionOfGaussianFlagsPartV 3.13; ExtractionOfGaussianFlagsPartV 3.17; ExtractionOfGaussianFlagsPartV 3.22; ExtractionOfGaussianFlagsPartV 3.23.

## Layer 3: Sampling; a band of positive variance on the probe bank; transport and vertical carry; late families

This layer replaces the samples of a room by lanes, uniformly and compatibly with the permutation actions; reads a variance off the probe bank and chooses a band of thresholds where it is spread out; transports the family by a slice of its calibrated system, by random 0/1 maps through a codec, by exact prefix sums and by the vertical carry into an object satisfying the recipient; and proves that the statistics a certificate needs survive these moves.

### 3.8 Uniform samplings of lanes that intertwine permutation actions

Let I be hyperfinite, Ω testable and nonempty, and act a map from the internal permutations of Packet(I) to the internal permutations of Ω. A *sampling* for act is a legal map roll : Lane(I, lanes) → Ω with avg_x t(roll x) = avg_ω t(ω) for every legal t from Ω into a residue field, and roll(relay(g, x)) = act(g)(roll x) for all g and x. For finite types, let P be finite and nonempty and act a map from the permutations of P to the permutations of a finite Ω: a *display* of act of width w and bits c is an equivalence Ω ≃ (A → P) × N′ with |A| = w, |N′| = 2^b and b ≤ c, under which act(g) applies g to every coordinate of the first factor.

- (a) A display of act with w ≤ n and c ≤ n gives a finite nonempty S and an equivalence (Fin n → P × Bool) ≃ Ω × S whose first coordinate intertwines g, applied to the P-coordinate of every slot, with act(g). Displays pass to function types and to products with sets of 2ⁿ elements. Echo along an injection [n] × I ↪ U is a display of width n and bits |U|.
- (b) If |R| ≤ rowCap (so that Samples(Tape(Dot, R)) fits, by 1.1), |I| is accuracy-moderate and k is a seat map, there is a sampling for every(Col, every(Col, perform(k, ·))) on Col → Col → Samples(Tape(Dot, R)), where Col is the column type of the tilt with b = b* (ExtractionOfGaussianFlagsPartV §2.5).

*Proof route.* T2. (a) Finite equivalences: split [n] into A and a rest, and the bits into N′ and a rest. (b) |Col|²·|R|·J ≤ lanes and (|Dot|·|R| + rainBits)·|Col|² ≤ lanes, with |Rain| = 2^rainBits and rainBits = Qbits_509600000 + Qbits_509400000 + Qbits_509050000, by (C2) and (C3), as |R| ≤ Slack_695000000 and Slack_695000000 times any standard power of a Q_i lies below Slack_690000000; transfer (HyperfiniteLengthCategories §2.5) of (a); the first projection of an equivalence keeps uniform averages (HyperfiniteLengthCategoriesPartII §4.12); lanes of lanes slots are testable (ExtractionOfGaussianFlags §2.6(d)).

*Needs:* §§1.1, 1.2, 1.3, 2.4 and 2.7; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartII 5.14; ExtractionOfGaussianFlags §2.6; ExtractionOfGaussianFlagsPartV 1.4; ExtractionOfGaussianFlagsPartV 2.5; ExtractionOfGaussianFlagsPartV 3.22.

**Checks.**

- *Counting.* |Fin n → P × Bool| = (2|P|)ⁿ and |Ω| = |P|^w·2^b, so |S| = |P|^(n − w)·2^(n − b) when w, b ≤ n; for n = w = b the type S has one element and the equivalence is the display itself, reorganised slot by slot.
- *The identity action.* For Ω = Lane(I, lanes) and act(g) = relay(g), roll = id is a sampling: averages are kept and roll∘relay(g) = relay(g)∘roll.

Comparison: OAI26TSF §13.2.9 (p. 379) fills the initial units from Ω, one packet per row and replica.

Status: T2. Locator: OAI26lib, Play/Output.lean (Sampling, Sampling.score, Sampling.d); Launch/Spool.lean (Display, Display.array, Display.noise, display_echo, Display.roll); Launch/Project.lean (sampler, rainBits, rain_card, rain_few, mist, weather, sample); proved in the collection's Lean development.

### 3.9 A band of positive variance chosen on the probe bank

For a deck d, tap(u, s, Z) = pair(Wind(u, s), Z) − res(2clip)·pair(X(u, s), Z); a ray Z is *pale* if every Z(ω) is within [0, 1]. The *variance ray* of the probe bank is vr(s) = path(spare, spread, s, N); divisor = ν·dry; for a ray R and integers i ≤ j, width(R, i, j) = dim cut(R, i) − dim cut(R, j) (normalised); and thr(n) = ⌊(1/Q_2000 + 2catchMax·n/δ)/divisor⌋. A *variance band* of d consists of integers i ≤ j such that (vr(plus), vr(minus)) gives a slice of the calibrated system at (i, j) (ExtractionOfGaussianFlagsPartV §3.21), width(vr(plus), i, j)⁻¹ ≼_dGoal 1, and a fuel f with f = divisor·i and divisor·j =ₐ f at accuracy.

- (a) tap(u, s, Z) + tap(u, rev s, Z) =ₐ_peak 0 for calibrated Z; energy X(u, plus) ≤ tap(u, plus, 1) + 4·burn(X(u, plus), clip); and tap(u, plus, Z) ≤ res(warm²)·tr Z + 4·burn(X(u, plus), warm) for pale Z.
- (b) For a playing deck with the first statistics: tr Vane(spare, plus) ≥ res(1/Q_1000); pair(Vane(spare, plus), Z) ≤ₐ_wGoal res(warm²)·tr Z for pale calibrated Z; and if 0 ≤ divisor·a ≤ 2/Q_2000 and catchMax ≤ divisor·b ≤ 3catchMax, then width(vr(plus), a, b) > res(1/catchMax).
- (c) A playing deck with the first statistics has a variance band.

*Proof route.* (a) T2, per score: Wind is X bent by the clipped square (2.6(a)), and peel_clip(x)² ≥ x²/4 for |x| ≥ clip. (b) T2: the bank average of tap is the Vane pairing, since M ≈_jGoal 0 (2.7(e)); test with Z = 1_(vr ≥ t). (c) T1 from (b). With t_n = 1/Q_2000 + 2catchMax·n/δ, t_n − divisor < divisor·thr(n) ≤ t_n, and divisor = 1/(N·K²) ≤ 1/Q_2001 by (C1); so 0 ≤ divisor·thr(0) ≤ 1/Q_2000 and catchMax ≤ divisor·thr(δ_ℤ) ≤ 1/Q_2000 + 2catchMax ≤ 3catchMax, and (b) applies to a = thr(0), b = thr(δ_ℤ). The δ_ℤ bins [thr(n), thr(n + 1)] (thr is nondecreasing) cover [thr(0), thr(δ_ℤ)], whose width, the sum of theirs (HyperfiniteLengthCategoriesPartII §4.13), exceeds res(1/catchMax). If every bin had width ≤ res(1/δ²) the total would be ≤ res(1/δ) < res(1/catchMax) by (C1); so some bin has width > res(1/δ²), and its inverse width is dGoal-moderate. Its lower end gives f = divisor·thr(n) ∈ [1/Q_2001, 3catchMax], a fuel, and divisor·(thr(n + 1) − thr(n)) ≤ 2catchMax/δ + divisor is accuracy-tiny by (C1).

*Needs:* §§1.1, 1.2, 2.6 and 2.7; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartII 4.13; HyperfiniteLengthCategoriesPartII 5.14; ExtractionOfGaussianFlagsPartV 3.11; ExtractionOfGaussianFlagsPartV 3.13; ExtractionOfGaussianFlagsPartV 3.14; ExtractionOfGaussianFlagsPartV 3.21.

**Checks.**

- *(a) on one score.* With y the score of X(u, plus) at an atom, the score of Wind(u, plus) is min(|y|, clip)² + 2clip·y, so tap(u, plus, 1) is the mean of min(|y|, clip)². For |y| ≤ clip this is y²; for |y| > clip, |peel_clip(y)| = |y| − clip/2 ≥ |y|/2 (peel_clip(y) = y + clip/2 is negative when y < −clip: at y = −2clip it is −3clip/2), so y² ≤ 4·peel_clip(y)²: in both cases y² ≤ min(|y|, clip)² + 4·peel_clip(y)², the second claim of (a) atom by atom.
- *The search for a band, computed.* thr(0) is ⌊1/(Q_2000·divisor)⌋, so divisor·thr(0) ∈ (1/Q_2000 − divisor, 1/Q_2000]; thr(δ_ℤ) has divisor·thr(δ_ℤ) ∈ (1/Q_2000 + 2catchMax − divisor, 1/Q_2000 + 2catchMax], inside [catchMax, 3catchMax]. δ_ℤ bins of width at most 1/δ² would total at most δ_ℤ/δ² = 1/δ, below 1/catchMax as δ = Q_503500000 > catchMax = Q_502000000.

Comparison: OAI26TSF §13.2.6 (p. 365) prescribes the variance from a separate sample of probes, and OAI26TSF §13.2.7 (p. 371) then chooses a sector of positive variance.

Status: T1 for (c); T2 for (a)–(b). Locator: OAI26lib, Play/Tap.lean (Pale, tap, tap_flip, tap_one, tap_le, Plays.tap_avg, cal_one); Play/Find.lean (divisor, raw, probe, First.trace, First.upper, First.inspect, First.drop); Play/Band.lean (Fuel, Band, grid, First.band, Band.thick); proved in the collection's Lean development.

### 3.10 Slicing, transport by random 0/1 maps, writing and vertical carry

For a cable from an ensemble E to an ensemble D (ExtractionOfGaussianFlagsPartV §3.18), decks d on E and e on D are *wed* if every token of d is wired to the same token of e. Expense(d, e, L), with *budget* L: L ≥ 0 is moderate at polish; energy(e.tok t bent by g) ≤ₐ L·energy(d.tok t bent by f) for curves f, g with equal values, f tame; and d²(e.tok t, e.tok u) ≤ₐ L·d²(d.tok t, d.tok u); both comparisons at Q_509000000 on values. Mirror(d, e, g, g′) means that, for all tokens t and u, d.tok t∘g ≈_peak d.tok u at the peak of the scale of the room of d implies e.tok t∘g′ ≈_peak e.tok u at the peak of the scale of the room of e. Safe(d, ok) means that every cut of every token is ok. A pair (O, V) is *solid* if Stack(O, V) and dim V is not ledgerD-tiny; Ω is *cloudy* if it fits.

- (a) Wires from every token to a legal family give a wed deck; wed decks of a playing deck play; budgets multiply under composition (L·M); for r ∈ ℤˢ with 0 ≤ r and r moderate at polish, a glass at peak sends a deck with Box(r) to a wed deck with Box(r) and budget 1.
- (b) A slice s of the calibrated system of d gives the deck slice(s) of the tokens seen in its tray, wed with budget 1/share.
- (c) A tray of room(Ω, V), Ω cloudy, packed at peak with 1/res(b*) ≺_peak share has a projector at peak for the tilt with b = b* (ExtractionOfGaussianFlagsPartV §3.22(c)); and (O, V) solid gives (O, obj(out)) solid, out being the sector of its codec (ExtractionOfGaussianFlagsPartV §2.9). For a playing deck d on room(Ω, V) with Box(pathRad), a slice s of its calibrated system at (R, R′, i, j), a tilt t whose hands over Ω are testable and a projector P at peak for the tray of s and t, there is a deck e on the lab of P with Expense(slice(s), e, 1), Box(pathRad), playing, and Mirror(d, e, g, every(Col_t, g)) whenever R∘g ≈_peak R.
- (d) If Writes(O), Stack(O, V) and d on room(Ω, V) has Box(rawRad), some deck with the same base has Box(pathRad) and plays.
- (e) If Carries(O, P), (O, V) is solid, Ω fits and d on room(Ω, V) has Box(pathRad) and plays, there are an object W with P(W, ok) for a predicate ok, dim W > 0, and a deck e on room(Ω, W) with Box(maxRad), playing, safe for ok, with Expense(d, e, Q_0) and Mirror(d, e, g, g) for all g.

*Proof route.* T2. (a)–(b) Twins and wires (ExtractionOfGaussianFlagsPartV §3.18) and costs along a cable (ExtractionOfGaussianFlagsPartV §3.20(b)), glasses having budget 1 (ExtractionOfGaussianFlagsPartV §3.19(a)), and the rays a glass emits from rays in the box r lying in the box r when r ≥ 0 is moderate at the precision of the glass (ExtractionOfGaussianFlagsPartV §3.19(b)), polish-moderate being peak-moderate as v(polish) is equivalent to Q_509000000; slices scale d² by 1/share (ExtractionOfGaussianFlagsPartV §3.21(b)). (c) The projector of a packed tray (ExtractionOfGaussianFlagsPartV §3.22(c)) with the testable types of 1.1, and the glass clause of (a) for the glass of the projector at r = pathRad; obj(out) is the object of a sector of a power of V, a stack of O (ExtractionOfGaussianFlags §2.4(b)), of dimension not ledgerD-tiny by the codec's bounds. (d) Writes on the stack V with index Bits × Page × Bits × Ω, n = N ≤ iterCap and r = atomRad, since |effect(c, s, x)| ≤ atomRad for |x| ≤ rawRad by (C1); the prefix sums become paths, and folds make (path, opposite path) waves (ExtractionOfGaussianFlagsPartV §3.16(b); Bank = [N] is G-small by 1.1(b), res N ≼_peak 1). (e) A token is a ray, one flag of V for each sample, so Carries is applied on the index (Bits × Tok × Tok) × Ω, which fits by 1.1(a), Bits and Tok fitting by 1.1(b) and Ω by hypothesis, and is therefore testable of cardinality at most Cloud_685000000; its flags are tok t(ω) at (plus, t, u, ω) and tok t(ω) + tok u(ω) at (minus, t, u, ω), with r = maxRad, and the flags it returns at (i, ω) are put together into rays of room(Ω, W); a ladder (ExtractionOfGaussianFlagsPartV §3.20(d)) built from the flag transfer at polish = QS_509000000, which lies in [locPrice, locTier], wires both; d² is recovered from the energies of wired sums with opposite tokens.

*Needs:* §§1.1, 2.6 and 3.9; HyperfiniteLengthCategoriesPartII 5.14; ExtractionOfGaussianFlags §2.4; ExtractionOfGaussianFlags §2.5; ExtractionOfGaussianFlags §2.7; ExtractionOfGaussianFlagsPartV 2.5; ExtractionOfGaussianFlagsPartV 2.9; ExtractionOfGaussianFlagsPartV 3.16; ExtractionOfGaussianFlagsPartV 3.17; ExtractionOfGaussianFlagsPartV 3.18; ExtractionOfGaussianFlagsPartV 3.19; ExtractionOfGaussianFlagsPartV 3.20; ExtractionOfGaussianFlagsPartV 3.21; ExtractionOfGaussianFlagsPartV 3.22.

**Checks.**

- *The radii nest.* For |x| ≤ rawRad, the variance effect is at most (clip·K)² + 2clip·K·rawRad = Q_504000000²·Q_507000000² + 2·Q_504000000·Q_507000000·Q_507100000 ≤ Q_507200000 = atomRad, and a coefficient effect is at most (cap + 1)·rawRad ≤ atomRad; N such atoms sum to at most N·atomRad ≤ pathRad = Q_507300000; two paths sum to at most 2·pathRad ≤ maxRad = Q_507400000; all by (C1). So Box(rawRad), Box(pathRad) and Box(maxRad) are the boxes of the base, of the paths written by (d) and of the sums carried by (e).
- *The radius of a glass move.* The glass clause of (a) is applied at r = pathRad in (c) and at r = rawRad in 5.16(b); both are polish-moderate by (C1), as 507100000 and 507300000 are below 509000000, polish being QS_509000000. The radius Q_509100000 is positive but not polish-moderate, by (C1), and (a) says nothing of a deck boxed only there.
- *The identity cable.* A cable from E to itself whose link is equality of cuts has budget 1 and wires every whole ray to itself; a deck is wed to itself along it with Expense(d, d, 1) and Mirror(d, d, g, g).

Comparison: OAI26TSF §13.2.7 (p. 371) transports cuts by Reed–Solomon evaluation, here random 0/1 matrices through the codec (ExtractionOfGaussianFlagsPartV §2.9); OAI26TSF §13.2.8 (p. 375) passes from flux to actual length, here Carries.

Status: T2. Locator: OAI26lib, Play/Move.lean (Wed, send, Wed.path, Wed.atom, Wed.plays, Expense, Wed.expense, Expense.trans, Mirror, Safe); Play/Pay.lean (power, distance, excess, center); Play/Dance.lean (flash, slice, slice_wed, slice_expense, dance); Play/Build.lean (seed, Box.atom, Ready, ready, write); Play/Screen.lean (tilt, Cloudy, screen, Solid, Solid.project); Play/Tower.lean (Wed.expense_sums, carry); proved in the collection's Lean development.

### 3.11 Transfer of the statistics along transports: late families

For a fuel f, a deck d is *late* for f, Late(d, f), if: d plays and melts; X(u, s) is mild at dGoal; burn(X(u, s), clip) ≺_dGoal 1; M(live, s) ≈_jGoal 0; and Vane(live, plus) ≈_aim const_f. Shadow(d, e, a, b) means that, for all read sets r, r′ and signs s, base(r, s)∘a ≈_peak base(r′, s) in d, at the peak of the scale of the room of d, implies the same in e along b, at the peak of the scale of the room of e; Rest(d, a) means Spot(a, (spare, i), (spare, i)) for all i.

- (a) For a variance band of d with fuel f, and slice(d) the deck of 3.10(b) along its slice, Vane(spare, plus) of slice(d) is ≈_aim const_f.
- (b) For an even playing deck with the first statistics, Vane(live, s) ≈_jGoal Vane(spare, s).
- (c) If d on room(Ω, V) has the first statistics, plays and is even, b is a variance band of d with fuel f, Expense(slice(d), e, L) with L accuracy-moderate, and e plays, then Late(e, f).
- (d) Evenness passes along shadows; an even deck with shadows along every permutation resting the probe bank gives a free deck; for a playing deck, resting permutations preserve vr through peak.

*Proof route.* T2. (a) The sliced vr lies within [i, j], so d²(divisor·vr, const_f) ≤ (divisor·j − f)², accuracy-tiny. (b) Exchanges by evenness; test both Vanes against all Wind and Vane rays (bank averages, 2.6(a)). (c) cost = L/share ≼_δ 1, as 1/share = 1/width ≼_dGoal 1; budgets multiply (3.10(a)); melting, mildness, the tail and the mean pass with the factor cost, as nGoal, jGoal and dGoal absorb δ-moderate factors; for Vane, (b) passes from d to e through Expense(d, e, cost), giving the comparison of the live and spare Vanes in e, and (a) passes from slice(d) to e through Expense(slice(d), e, L), giving the comparison of the spare Vane with const_f; transitivity gives the live Vane. (d) The definitions, and 2.6(b).

*Needs:* §§1.1, 1.2, 2.6, 2.7, 3.9 and 3.10.

**Checks.**

- *Where the variance comes from.* At the fuel f of a band, (a) and (c) make Vane(live, plus) ≈_aim const_f, and 1.2(d) turns f into the variance factor of the walk: J·f·launch(f)² = log 2. The fuel condition (not accuracy-tiny) is what keeps J·launch(f)² = log 2/f accuracy-moderate, as the walks of 4.14(b) need (each J·(jump(f)·|u_i|)² accuracy-moderate). At f = 1/J, which is accuracy-tiny and so no fuel, launch(f) = √(log 2) ≈ 0.832555 is still accuracy-moderate, while J·launch(f)² = J·log 2 is not, J = Q_505000000 exceeding every standard power of Q_503000000 by (C1): the condition bears on J·launch(f)², not on launch(f).

Status: T2. Locator: OAI26lib, Play/Late.lean (Late, Band.inside, Band.sent, Expense.melt, First.late); Play/Watch.lean (singleton_avg, switch, Even.wind, First.wind_pair, First.vane); Play/Connect.lean (active, engage, Shadow, Mirror.shadow, Shadow.spot, Even.send, Even.release, Rest.raw); Play/Accent.lean (Rest); proved in the collection's Lean development.

### Examples

The identity action on lanes and the identity cable; the variance ray of the probe bank with the thresholds thr(n); the nesting rawRad ≤ atomRad ≤ pathRad ≤ maxRad of the boxes.

### Dependencies

- 3.8 uses 1.1, 1.2, 1.3, 2.4, 2.7; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartII 5.14; ExtractionOfGaussianFlags §2.6; ExtractionOfGaussianFlagsPartV 1.4; ExtractionOfGaussianFlagsPartV 2.5; ExtractionOfGaussianFlagsPartV 3.22.
- 3.9 uses 1.1, 1.2, 2.6, 2.7; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartII 4.13; HyperfiniteLengthCategoriesPartII 5.14; ExtractionOfGaussianFlagsPartV 3.11; ExtractionOfGaussianFlagsPartV 3.13; ExtractionOfGaussianFlagsPartV 3.14; ExtractionOfGaussianFlagsPartV 3.21.
- 3.10 uses 1.1, 2.6, 3.9; HyperfiniteLengthCategoriesPartII 5.14; ExtractionOfGaussianFlags §2.4; ExtractionOfGaussianFlags §2.5; ExtractionOfGaussianFlags §2.7; ExtractionOfGaussianFlagsPartV 2.5; ExtractionOfGaussianFlagsPartV 2.9; ExtractionOfGaussianFlagsPartV 3.16; ExtractionOfGaussianFlagsPartV 3.17; ExtractionOfGaussianFlagsPartV 3.18; ExtractionOfGaussianFlagsPartV 3.19; ExtractionOfGaussianFlagsPartV 3.20; ExtractionOfGaussianFlagsPartV 3.21; ExtractionOfGaussianFlagsPartV 3.22.
- 3.11 uses 1.1, 1.2, 2.6, 2.7, 3.9, 3.10.

## Layer 4: Predictions from exchangeability; one replacement step; the Gaussian law

This layer compares the prefix sums of a late free family with Gaussians. The symmetry of a free family makes the next summand unpredictable from the prefix, so that its pairings with any test fixed by the prefix's symmetries are those of its bank average; one step of Lindeberg's replacement, with the variance still to come carried in the test by a blurred squared hinge, then costs a negligible amount, and the steps add up to the Gaussian squared-hinge law of the certificate rays. Its last section states, for random variables on a probability space, the prediction identity for finitely exchangeable families whose proof 4.12 runs for rays.

### 4.12 Predictions from approximate exchangeability

- (a) For 0 < n ≤ N and legal f : ℕˢ → R, some i < n has f(n) − f(0) ≤ res(n)·(f(i + 1) − f(i)).
- (b) If n ≤ N, n ≼_accuracy J and res(J)·(f(i + 1) − f(i)) is aim-negligible for every i < n, then f(n) =ₐ_aim f(0).
- (c) Let f : Bank → R be legal with values ≼_jGoal 1, and i ∈ Bank with i ≼_(Q_505000000) 1 and f(i) =ₐ_jGoal f(k) for all k ≥ i. Then f(i) =ₐ_jGoal avg f.
- (d) For a deck on a room, a ray Z and i ∈ Bank, Predict(d, i, Z) means: Z is calibrated, and for each k ≥ i some internal permutation a of the samples has Z∘a ≈_peak Z and Spot(a, (live, i), (live, k)). For a free playing deck, path(live, q, s, i) and line(g, v, s, i) bent by a tame curve are predicting at i.
- (e) If Late(d, f), Z is predicting at i with i ≼_(Q_505000000) 1, and Z is mild at jGoal, then pair(X((live, i), s), Z) =ₐ_jGoal 0.
- (f) For such Z that is moreover pale, sign(s)·tap((live, i), s, Z) =ₐ_aim res(f)·tr Z.

*Proof route.* (a) T1: the largest increment over [n] (HyperfiniteLengthCategoriesPartII §3.8) bounds their mean, and the increments telescope (HyperfiniteLengthCategoriesPartII §4.13). (b) T1: (a) for f and for −f, and res(n)/res(J) ≼_aim 1. (c) T1: |avg f − f(i)| ≤ max_k |f(k) − f(i)|·res(i/N) + (jGoal-negligible terms for k ≥ i), and i/N ≤ Q_505000000ⁿ/Q_506000000 is jGoal-negligible by (C1). (d) T2: the exchange of i and k on the active bank, which a free deck realises, fixes the positions < i, so the prefix is fixed (2.6(b)), and bends by tame curves keep calibration (ExtractionOfGaussianFlagsPartV §3.14(c)). (e) T1 from (c) with f(k) = pair(X((live, k), s), Z): its values are ≼_jGoal 1 by Cauchy–Schwarz (ExtractionOfGaussianFlagsPartV §3.11(b)), X being mild at dGoal by lateness and Z at jGoal; f(i) =ₐ_peak f(k) for k ≥ i, since for the a of (d) pair(X((live, i), s), Z) = pair(X((live, i), s)∘a, Z∘a), pullbacks keeping pairings, and nearness passes to pairings of mild rays (ExtractionOfGaussianFlagsPartV §§3.11(d) and 3.17); avg f =ₐ_peak pair(M(live, s), Z) by 2.6(a), hence =ₐ_jGoal; and that pairing is jGoal-negligible by lateness and Cauchy–Schwarz. (f) T2: the same with Wind and Vane(live) ≈_aim const_f; the linear part vanishes by (e), and tap changes sign with s (3.9(a)).

*Needs:* §§1.1, 2.6, 3.9 and 3.11; HyperfiniteLengthCategoriesPartII 3.8; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartII 4.13; HyperfiniteLengthCategoriesPartII 5.14; ExtractionOfGaussianFlagsPartV 3.11; ExtractionOfGaussianFlagsPartV 3.13; ExtractionOfGaussianFlagsPartV 3.14; ExtractionOfGaussianFlagsPartV 3.17.

**Checks.**

- *Some increment, not every one.* For f(0) = f(1) = 0, f(2) = 3 and n = 2: f(2) − f(0) = 3 ≤ 2·(f(2) − f(1)) = 6 at i = 1, but 3 ≤ 2·(f(1) − f(0)) = 0 fails at i = 0: (a) is an existence statement. At n = 1 it is the equality f(1) − f(0) = 1·(f(1) − f(0)); at n = 0 there is no i < 0, which is why (a) asks 0 < n.
- *The prefix weight in (c).* For f equal to 1 on the positions < i and 0 from i on, f(k) = f(i) for k ≥ i, and avg f = res(i/N), jGoal-negligible for i ≼_(Q_505000000) 1: so f(i) = 0 =ₐ_jGoal avg f. For i comparable to N the average would be far from f(i), which is why (c) asks i ≼_(Q_505000000) 1.

Classification: (d)–(f) run, for rays and through the precisions named, the proof of the general prediction identity for finitely exchangeable families, 4.18 below: (d) is the exchange of i and k, (c) and (e) are the average. They are not an instance of it: the pairings take values in R with no measure behind them, the symmetry holds through peak, and the average runs over the whole bank, whose prefix has negligible weight. Comparison: OAI26TSF §13.2.9 (p. 379) estimates the moments of the next summand without independence of the labels.

Status: T1 for (a)–(c) and (e); T2 for (d) and (f). Locator: OAI26lib, Play/Span.lean (gain_step, tiny_span, mask_avg, prefix_avg); Play/Predict.lean (Predict, Plays.predict, Plays.model, Late.X_j, Late.W_j, Predict.avgX, Predict.avgWind, Predict.first, sqTap, Predict.second); proved in the collection's Lean development.

### 4.13 One replacement step with the remaining variance carried in the test

A *walk* (f, g, v, n, sd), for a fuel f, a gain g, weights v, n ∈ ℕˢ and sd ∈ ℝˢ, requires: v valid, n ≤ N, n ≼_accuracy J, v_i = 0 for i ≥ n, J·(g·|v_i|)² accuracy-moderate for every i, lineVar(f, g, v, 0) = sd², and 0 ≤ sd accuracy-moderate. Its *blur* is blur(j) = √(lineVar(f, g, v, j) + δ⁻²); square(y) = min(|y|, clip)²; for accuracy-moderate a, s ∈ ℝˢ, hot(a, s) and slope(a, s) are the curves x ↦ htail(s, x + a) and x ↦ howe(s, x + a); and for a ∈ ℝˢ and s > 0, lamp(a, s) is the curve x ↦ w(s, x + a). In (c) and in 4.14(a), a is accuracy-moderate and s = blur(j), which is accuracy-moderate and at least 1/δ > 0 by (b).

- (a) For a fuel f, s ≥ 1/δ, t with J·t² accuracy-moderate, r with s² + f·t² = r², and all x, y: |htail(s, x + ty)² − htail(r, x)² − 2ty·howe(s, x) − t²(square(y) − f)·w(s, x)| ≤ t²(2/δ + 8·peel_clip(y)²).
- (b) For a walk: 1/δ ≤ blur(j); blur(j) is accuracy-moderate; blur(0) =ₐ sd at accuracy; blur(n) = 1/δ; blur(i + 1)² + f·(g·|v_i|)² = blur(i)². For a late deck the prefixes line(g, v, s, j), j ≤ n, are mild at jGoal.
- (c) For a late free deck on a room, a walk, accuracy-moderate a, a sign b and i < n: res(J)·(energy of line(g, v, b, i + 1) bent by hot(a, blur(i + 1)) − energy of line(g, v, b, i) bent by hot(a, blur(i))) is aim-negligible.

*Proof route.* (a) T1 from ExtractionOfGaussianFlagsPartV §4.24, transferred (HyperfiniteLengthCategories §2.5): its clause (a) gives |htail(s, x + w)² − htail(s, x)² − 2w·howe(s, x) − w(s, x)·w²| ≤ min(1, 2|w|/s)·w² at w = ty, and its clause (c) gives |htail(r, x)² − htail(s, x)² − w(s, x)·α²| ≤ c₃(|α|/s)·α² at α² = f·t². Since |t| ≤ Q_503000000ᵐ/J^(1/2) and J = Q_505000000, (C1) gives 2|t|·clip³·δ² ≤ 1 and c₃·f^(3/2)·|t|·δ² ≤ 1. If |y| ≤ clip, square(y) = y² and the Taylor error is ≤ 2|t|·clip·δ·t²y² ≤ t²/δ; the term 8t²·peel_clip(y)² of the bound is then not needed and only enlarges it (it is ≥ 0, and peel_clip vanishes only on |y| ≤ clip/2: at y = 3clip/4 it is clip/4); if |y| > clip, |peel_clip(y)| = |y| − clip/2 ≥ |y|/2, and the Taylor error and the change from y² to square(y) are each ≤ t²y² ≤ 4t²·peel_clip(y)². The heat error is ≤ t²/δ. (b) T1 for the identities: lineVar(j) − lineVar(j + 1) = f·(g·v_j)², lineVar(n) = 0 and sd ≤ blur(0) ≤ sd + 1/δ; T2 for mildness, by (a) of 4.12 on d(line(j), 0). (c) T2: (a) at the scores of the prefix A = line(i) and of the singleton X((live, i), ·), with t = g·|v_i|; 4.12(e) for A bent by slope and 4.12(f) for A bent by lamp, both predicting by 4.12(d); J·t² is aim-moderate, and 1/δ and the burn are aim-negligible; the step line(i + 1) ≈_peak line(i) + cell passes through the gentle curve hot (ExtractionOfGaussianFlagsPartV §3.14(a)).

*Needs:* §§1.1, 1.2, 2.6, 2.7, 3.11 and 4.12; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategoriesPartII 5.14; ExtractionOfGaussianFlags §1.2; ExtractionOfGaussianFlagsPartV 3.14; ExtractionOfGaussianFlagsPartV 4.24.

**Checks.**

- *No step, no error.* At t = 0, r = s and the left side of (a) is |htail(s, x)² − htail(s, x)²| = 0, the right side 0.
- *The blur along an empty walk.* For v = 0: lineVar ≡ 0, sd = 0 and blur(j) = 1/δ for every j, so blur(0) = 1/δ =ₐ 0 = sd at accuracy, δ being accuracy-large; the identity blur(i + 1)² + 0 = blur(i)² holds.
- *The clipped square in (a), computed.* For y = 2clip: square(y) = clip² and peel_clip(y) = 3clip/2, so the right side of (a) is t²(2/δ + 18clip²); the left side is at most the change t²·(y² − clip²)·w(s, x) ≤ 3t²·clip², plus the Taylor error ≤ t²y² = 4t²·clip², plus the heat error ≤ t²/δ, in all at most t²(1/δ + 7clip²). Writing y² in place of square(y) on the left would leave an error of order t²y² for large |y| with no peel term to absorb it.
- *The parameters of the curves.* For s = −1 the map x ↦ w(−1, x) = P(ξ ≥ x) takes the value 1/2 at 0 and about 0.158655 at 1, so it decreases and lamp(0, −1) would be no curve; for s = 0 and a > 0 not G-moderate, x ↦ htail(0, x + a) = max(x + a, 0) sends the moderate 0 to a, and so does x ↦ howe(0, x + a), so neither would keep moderate elements. With a and s accuracy-moderate, htail(s, x + a) ≤ |s| + |x| + |a| and 0 ≤ howe(s, x + a) ≤ htail(s, x + a) are moderate for moderate x (ExtractionOfGaussianFlags §1.2(a)).

Classification: one step of Lindeberg's replacement, with the remaining variance carried in the test; Lindeberg's method compares Ef(X) and Ef(Y) for Y with independent coordinates and f thrice continuously differentiable with bounded derivatives of orders 1 to 3 in each coordinate, and the dependence of X on its past enters only through the first two conditional moments of each coordinate of X given the previous ones, beside a bound on third absolute moments (Cha06, Theorem 1.1), which is the form used here, the moments being those of 4.12 in place of independence. The finite Lindeberg inequality for independent coordinates is RandomMatrices §2.5, and its form for martingale differences is a section that ExtractionOfGaussianFlagsPartV plans as an addition to RandomMatrices, beside its §2.5. Comparison: OAI26TSF §13.2.9 (p. 379) uses smooth tests with three derivatives, q-th moments and a quantile coupling; here the tests are squared hinges blurred by the remaining variance and clipped squares, with no coupling.

Status: T1 for (a) and the identities of (b); T2 for the rest. Locator: OAI26lib, Play/Local.lean (cdf, cdf_unit, local_heat); Play/Curves.lean (hot, hotSoft, slope, slopeSoft, slopeTame, lamp, lampTame, pale, hot_zero); Play/Walk.lean (lineVar, Walk, blur, blur_sq, first, last, step, mild); Play/Step.lean (Late.step); proved in the collection's Lean development.

### 4.14 The Gaussian squared-hinge law of the certificate rays

For a deck d, a seating e of I, a fuel f and a temperature v on I, the *certificate ray* is cert(d, e, f, v) = 0 if v = 0 and line(jump f, stamp_e(quant v), plus, N) otherwise; for s ⊆ I, shelf(e, s) = {(live, e(j, i)) : i ∈ s}, a read set. For a menu m on I and a map act from the permutations of packets on I to the permutations of the samples, Accent(d, e, m, act) means:

- (rotate) Spot(act(sew p), (live, bankSpin_e(p)(i)), (live, i)) for every permutation p of I and every i;
- (plus) for p ∈ m preserving s, base(shelf(e, s), plus)∘act(p) ≈_peak base(shelf(e, s), plus);
- (minus) the same for minus when p preserves the complement of s;
- act(sew p) rests the probe bank for every permutation p of I; and act(p) rests the probe bank for every p ∈ m.

- (a) For a late free deck on a room, a walk (f, g, v, n, sd), accuracy-moderate a and a sign b: tail2(line(g, v, b, N), 0, res a) =ₐ htail(sd, a)² at accuracy.
- (b) For a deck d late for f and free, a seating e, and temperatures v, w and a ∈ ℝˢ, all with accuracy-moderate coordinates: tail2(cert v, cert w, res a) =ₐ htail(σ(v, w), a)² at accuracy.
- (c) For a deck d late for f: cert(1_s^(sign b)) ≈_aim launch(f)·Y(shelf(e, s), b); if base(shelf(e, s), b)∘g ≈_peak base(shelf(e, s), b), then cert(1_s^(sign b))∘g ≈_aim cert(1_s^(sign b)); and Spot(g, (live, bankSpin_e(p)(i)), (live, i)) for all i gives cert(spin(p, v))∘g ≈_peak cert(v).
- (d) The cuts of cert are cuts of tokens bent by a gain, so Safe(d, ok) makes them ok; and Box(maxRad) gives every cert(v) the box certRadius.
- (e) If Accent(d, e, m, act), and d′ is a deck on a second room with Shadow(d, d′, act(p), act′(p)) (3.11) for every p such that act(p) rests the probe bank of d, then Accent(d′, e, m, act′).

*Proof route.* T2. (a) F(j) = energy of line(j) bent by hot(a, blur(j)): 4.12(b) with 4.13(c) gives F(n) =ₐ_aim F(0) =ₐ_aim res(htail(blur(0), a)²), the second comparison using the approximately zero prefix, the gentle curve hot and its moderate energy; blur(n) = 1/δ, |htail(s, ·) − htail(0, ·)| ≤ s and line(N) ≈ line(n) give F(n) ≈ tail2(line(N), 0, res a); and blur(0) =ₐ sd, htail being 1-Lipschitz (ExtractionOfGaussianFlags §1.2(a)). (b) 2.6(c): cert v ≈_aim cert w + X, X the line of stamp_e(quant v − quant w); 1.2(b)–(d) make it a walk, each J·(jump(f)·|u_i|)² = J·launch(f)²·(u_i/δ)², u = quant v − quant w, being accuracy-moderate, with sd = σ(dequant quant v, dequant quant w) =ₐ σ(v, w) (ExtractionOfGaussianFlags §2.6(c)); the displacement rule for tail2 (ExtractionOfGaussianFlagsPartV §3.11(g)) gives tail2(cert v, cert w, res a) =ₐ tail2(X, 0, res a); then (a). (c) jump(f)·bucket(sign b) = sign(b)·launch(f) and melting; pullbacks (ExtractionOfGaussianFlagsPartV §3.17); 2.6(b). (d) |jump(f)·cool·x| ≤ certRadius for |x| ≤ maxRad: launch(f) ≤ 1, as f·J ≥ 1 by (C1) and log 2 ≤ 1, so the factor is at most maxRad/(δ·K) = Q_507400000/(Q_503500000·Q_507000000) ≤ Q_508000000. (e) Clause by clause: Spot and the two base clauses pass along shadows (3.11(d)).

*Needs:* §§1.1, 1.2, 2.6, 3.10, 3.11, 4.12 and 4.13; HyperfiniteLengthCategoriesPartII 5.14; ExtractionOfGaussianFlags §1.2; ExtractionOfGaussianFlags §2.6; ExtractionOfGaussianFlagsPartV 3.11; ExtractionOfGaussianFlagsPartV 3.14; ExtractionOfGaussianFlagsPartV 3.17.

**Checks.**

- *The diagonal and one coordinate.* At w = v, σ(v, v) = 0 and (b) reads tail2(cert v, cert v, res a) =ₐ max(a, 0)², which holds for every family, as tail(X, X, c)² = max(c, 0)² at the fine view. At v = 1_({i}), w = 0 and a = 0, (b) reads tail2(cert 1_({i}), 0, 0) =ₐ htail(√(log 2), 0)² = (log 2)/2 ≈ 0.34657 (ExtractionOfGaussianFlags §1.2(d)): the zero family, for which the left side is 0, does not satisfy it.
- *The indicator certificates, computed.* quant(1_s^(±1)) is ±δ_ℤ on s and 0 elsewhere, and jump(f)·δ_ℤ = launch(f) because δ_ℤ = δ; so cert(1_s^(±1)) is the line of gain launch(f) with coefficients ±1 on the J copies of s, which melts to launch(f)·Y(shelf(e, s), ±): the first claim of (c). The coefficient δ_ℤ fits a cell, δ_ℤ ≤ cap, so linear(stamp_e(quant v)) records it exactly (1.1(b)).

Comparison: OAI26TSF §13.2.9 (p. 379) writes the scores as prefix sums of labels repeated J times.

Status: T2. Locator: OAI26lib, Play/CLT.lean (Late.clt); Play/Field.lean (field, legal_field, Plays.field, Safe.on, Safe.field, Box.field, Late.field); Play/Accent.lean (blink, blink_binary, blink_valid, shelf, shelf_at, Late.indicator_field, Late.keeps, Late.rotates, Accent); Play/Connect.lean (Accent.send); proved in the collection's Lean development.

### 4.18 A prediction identity for finitely exchangeable families

Let μ be a probability measure on a measurable space Θ, Λ a measurable space and X : ℕ → Θ → Λ a sequence whose terms X_0, …, X_(n−1) are measurable and whose first n terms are exchangeable in Tau Ceti's sense (`TauCeti.Probability.ExchangeableAt`: the law of (X_0, …, X_(n−1)) on Λⁿ is unchanged by every permutation of the n coordinates). Let k < n, let ℐ be the σ-algebra of the events {(X_0, …, X_(n−1)) ∈ B} with B ⊆ Λⁿ measurable and invariant under every permutation of the coordinates that fixes each coordinate below k, and let h : Λ → ℝ be measurable with h(X_k) integrable. Write η_k = (n − k)⁻¹·Σ_(k≤i<n) h(X_i) for the mean of the terms from k on.

- (a) Every h(X_i) with i < n is integrable.
- (b) E[h(X_k) | ℐ] = η_k almost surely.
- (c) For k ≤ i < n and every bounded ℐ-measurable ζ, E[ζ·h(X_k)] = E[ζ·h(X_i)] = E[ζ·η_k]. The events of (X_0, …, X_(k−1)) lie in ℐ (take B = D × Λ^(n−k)), so h(X_k) and η_k have the same conditional expectation given X_0, …, X_(k−1): seen from the past, the next term is predicted by the mean of the terms still to come.

This statement belongs to the completed roadmap Exchangeability, in its Layer 0 (sequence laws, finite marginals and symmetry notions), where `TauCeti.Probability.ExchangeableAt` is built; it is stated here because that roadmap is completed, and 4.12 is compared with it.

*Proof route.* T1. (a) For i < n the exchange of the coordinates i and k preserves the law of (X_0, …, X_(n−1)), so X_i and X_k have the same law, and h(X_i) is integrable with h(X_k). (b) For k ≤ i < n let τ be the exchange of the coordinates k and i; it fixes every coordinate below k, so it maps each invariant B onto itself. With F(x) = 1_B(x)·h(x_k) one has F(x∘τ) = 1_B(x)·h(x_i), and x ↦ x∘τ preserves the law of the family, so h(X_k) and h(X_i) have the same integral over every event of ℐ. Equivalently, the pairs (X_k, X) and (X_i, X) have the same law when Λⁿ carries only its invariant measurable sets, and `TauCeti.MeasureTheory.condExp_comp_ae_eq_of_pair_law_eq` gives E[h(X_k) | ℐ] = E[h(X_i) | ℐ] almost surely. Averaging over k ≤ i < n, h(X_k) and η_k have the same integral over every event of ℐ. The permutations that fix the coordinates below k permute the coordinates k, …, n − 1 among themselves, so η_k is a measurable function of (X_0, …, X_(n−1)) that they leave unchanged; hence η_k is ℐ-measurable, and it is integrable by (a). As μ is finite, `MeasureTheory.ae_eq_condExp_of_forall_setIntegral_eq` identifies η_k with the conditional expectation. (c) The equalities by conditioning on ℐ, each h(X_i) with k ≤ i < n having the conditional expectation η_k by (b) and the comparison in its proof; the last claim by the tower property (`MeasureTheory.condExp_condExp_of_le`), as σ(X_0, …, X_(k−1)) ⊆ ℐ.

*Needs:* Mathlib `MeasurableSpace.invariants`, `MeasureTheory.ae_eq_condExp_of_forall_setIntegral_eq`, `MeasureTheory.condExp_condExp_of_le`; Tau Ceti `TauCeti.Probability.ExchangeableAt`, `TauCeti.MeasureTheory.condExp_comp_ae_eq_of_pair_law_eq`.

**Checks.**

- *Draws without replacement, and the mean of the terms still to come.* Let (X_0, X_1, X_2) be uniform on the three arrangements (1, 1, 0), (1, 0, 1) and (0, 1, 1), the colours of three draws without replacement from two balls marked 1 and one marked 0: an exchangeable family whose terms are not independent. Take n = 3, k = 1 and h the identity. The permutations fixing the coordinate 0 are the identity and the exchange of 1 and 2, which pairs (1, 1, 0) with (1, 0, 1), so ℐ = {∅, {X_0 = 1}, {X_0 = 0}, Θ}. On {X_0 = 1}, of probability 2/3, X_1 is 1 or 0 with probability 1/2 each and η_1 = (X_1 + X_2)/2 = 1/2; on {X_0 = 0}, X_1 = η_1 = 1; so (b) holds. The mean over the whole family, (X_0 + X_1 + X_2)/3 = 2/3, is ℐ-measurable too but gives 2/3 ≠ 1 on {X_0 = 0}: the mean in (b) runs over the coordinates k, …, n − 1 only.
- *Exchangeability is needed.* For the constant terms X_0 = 1 and X_1 = 0 in ℝ, n = 2, k = 0 and h the identity, the law of (X_0, X_1) is the point mass at (1, 0), which the exchange moves to (0, 1); every event of ℐ is ∅ or Θ, and E[X_0 | ℐ] = 1 ≠ 1/2 = η_0.
- *The last coordinate.* At k = n − 1 only the identity fixes the coordinates below k, so ℐ is the σ-algebra generated by (X_0, …, X_(n−1)), η_(n−1) = h(X_(n−1)), and (b) reads E[h(X_(n−1)) | ℐ] = h(X_(n−1)).

Classification: at k = 0 the mean η_0 is ℐ-measurable, so the tower property gives E[h(X_0) | σ(η_0)] = η_0, a case of Tau Ceti's `TauCeti.Probability.ExchangeableFamily.isRelativeCondExp_sampleMean` for the real family h(X_0), …, h(X_(n−1)), which conditions on the sample mean only; for k > 0, ℐ also holds the past X_0, …, X_(k−1), on which (c) conditions.

Status: T1; written here, with no counterpart in the collection's Lean development.

### Examples

The increments of f = (0, 0, 3) with their largest one; the empty walk with constant blur 1/δ; the indicator certificates cert(1_s^(±1)); the one-coordinate law (log 2)/2; three draws without replacement from two balls marked 1 and one marked 0, where the next draw is predicted by the mean of the draws still to come.

### Dependencies

- 4.12 uses 1.1, 2.6, 3.9, 3.11; HyperfiniteLengthCategoriesPartII 3.8; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartII 4.13; HyperfiniteLengthCategoriesPartII 5.14; ExtractionOfGaussianFlagsPartV 3.11; ExtractionOfGaussianFlagsPartV 3.13; ExtractionOfGaussianFlagsPartV 3.14; ExtractionOfGaussianFlagsPartV 3.17.
- 4.13 uses 1.1, 1.2, 2.6, 2.7, 3.11, 4.12; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategoriesPartII 5.14; ExtractionOfGaussianFlags §1.2; ExtractionOfGaussianFlagsPartV 3.14; ExtractionOfGaussianFlagsPartV 4.24.
- 4.14 uses 1.1, 1.2, 2.6, 3.10, 3.11, 4.12, 4.13; HyperfiniteLengthCategoriesPartII 5.14; ExtractionOfGaussianFlags §1.2; ExtractionOfGaussianFlags §2.6; ExtractionOfGaussianFlagsPartV 3.11; ExtractionOfGaussianFlagsPartV 3.14; ExtractionOfGaussianFlagsPartV 3.17.
- 4.18 uses Mathlib `MeasurableSpace.invariants`, `MeasureTheory.ae_eq_condExp_of_forall_setIntegral_eq`, `MeasureTheory.condExp_condExp_of_le`; Tau Ceti `TauCeti.Probability.ExchangeableAt`, `TauCeti.MeasureTheory.condExp_comp_ae_eq_of_pair_law_eq`.

## Layer 5: The certificate and the extraction theorem

This layer reads a ray certificate off one late free family through a sampling, proves that the fields of an object give the output (the second half), and composes the two halves into the extraction theorem.

### 5.15 A ray certificate from one late family

For a recipient P on a length category at a scale, an internally finite I and a menu m on I, Show(P, m) is the body of Output(P) (ExtractionOfGaussianFlags §2.6(b)) at I and m: there are an object W with dim W > 0 and a predicate ok on Sub W with P(W, ok), and a ray certificate on W at accuracy, with radius certRadius, lanes slots and menu m, all of whose flags have all their cuts ok.

Let d be a deck on room(Ω, V) with dim V > 0, late for a fuel f, free, with Box(maxRad) and Safe(d, ok), where P(V, ok); let e be a seating of I, Accent(d, e, m, act), and roll a sampling for act. Then Show(P, m) holds, with the certificate flag(v, x) = cert(d, e, f, v)(roll x) for temperatures v on I and lanes x.

*Proof route.* T1 from 3.8 and 4.14. (zero): cert(0) = 0. (box): 4.14(d). (law): roll keeps averages and the means of a room divide by dim V, so the lane average of tail² divided by dim V is tail2 of the certificate rays; then 4.14(b). (cov): roll(relay(sew g, x)) = act(sew g)(roll x) turns the lane average into d²(cert(spin(g, v))∘act(sew g), cert v), aim-negligible by 4.14(c) and (rotate). (keep+) and (keep−): the same with (plus) and (minus) and 4.14(c). The cuts are ok by Safe(d, ok) and 4.14(d).

*Needs:* §§1.2, 2.6, 3.8, 3.10, 3.11 and 4.14; ExtractionOfGaussianFlags §2.6.

**Checks.**

- *The certificate at the zero temperature.* flag(0, x) = cert(d, e, f, 0)(roll x) = 0 for every lane x, which is (zero); a definition of cert by the line of the zero stamp would give a ray ≈_peak 0 (2.6(c)) but not equal to 0, and (zero) asks equality.

Status: T1. Locator: OAI26lib, Play/Output.lean (Show, output, in the namespace Deck); proved in the collection's Lean development.

### 5.16 The second half: the fields give the output

- (a) Let Fields(O, P) hold, (O, V) be solid, e a seating of I, Ω cloudy, roll a sampling for p ↦ every(Col, act p), and d a deck on room(Ω, V) with the first statistics, even, with Accent(d, e, m, act) and Box(rawRad). Then Show(P, m).
- (b) The same conclusion holds, under Fields(O, P), (O, V) solid, e a seating of I and Ω cloudy, if s is a tray of room(Ω, V) packed at peak with 1/res(b*) ≺_peak share, d is a deck on its lab with Box(rawRad), the first statistics and Marked(e, m, act, d), and roll is a sampling for p ↦ every(Col, every(Col, act p)).
- (c) **Headline: the second half.** For all scales G and H, length categories C at G and E at H, objects O of C and recipients P on E: Fields(O, P) gives Output(P).
- (d) Two transfers used in (b). If d on an ensemble E has the first statistics, g is a glass at peak from E to an ensemble D, e on D is wed to d along the cable of g and Expense(d, e, 1), then e has the first statistics. If Ω is cloudy, s is a tray of room(Ω, V), d on its lab is Marked(k, m, act, d), A is a projector at peak for s and the tilt with b = b*, and e on the lab of A is wed to d along the cable of the glass of A, then e is even and Accent(e, k, m, p ↦ every(Col, act p)).

*Proof route.* T2. (a) 3.10(d); a variance band (3.9(c)); its slice is packed (ExtractionOfGaussianFlagsPartV §3.22(c)) and 1/res(b*) ≺_peak share; the projector, the transport and the carry (3.10(c), (e)); 3.11(c) with L = Q_0; the output (5.15), with freeness and the accent sent along the shadows of resting permutations (3.11(d), 4.14(e)). (b) The projector (3.10(c)), the deck along its glass (3.10(a) at r = rawRad) and (d), then (a) on the lab of the projector. (c) ledgerD ≤ G ≤ H (Fields), so the standing hypothesis holds at G and at H; for I and m, a seating (1.2(a)); 1.3(a), so |Γ| ≤ hlength + 1 is locTier-moderate; Produces at Dot (|Dot| = 2·repeats·N, locTier-moderate) gives V, R and X with Stack(O, V), |R| ≤ rowCap and (V, X) a located cube, whose first clause makes val dim V ledgerD-moderate and not ledgerD-tiny (ExtractionOfGaussianFlags §2.7(a)), so dim V > 0 and (O, V) is solid, as (b) asks; Tape(Dot, R) and Samples(Tape(Dot, R)) fit (1.1); 1.3(c); 2.7(a); 3.8(b); then (b) with 2.4(c), 1/res(b*) ≺_peak 1/res(height) = share by (C1), and 2.7(c)–(d). (d) A glass keeps the pairings of wired rays through peak (ExtractionOfGaussianFlagsPartV §3.19(a)), and Expense(d, e, 1) bounds the burns; each clause of the first statistics is a pairing, an energy or a burn of Y and X. A projector turns Follows into ≈_peak (ExtractionOfGaussianFlagsPartV §3.22(b)): evenness from (spin), the accent from (rotate), (pos) and (neg) at the read sets shelf(k, l); its clauses on the probe bank from (rotate) at probe positions, which e_p fixes, and from (pos) and (neg) at the read sets {(spare, i)}, which match the empty set.

*Needs:* §§1.1, 1.2, 1.3, 2.4, 2.6, 2.7, 3.8, 3.9, 3.10, 3.11, 4.14 and 5.15; HyperfiniteLengthCategoriesPartII 5.14; ExtractionOfGaussianFlags §2.6; ExtractionOfGaussianFlags §2.7; ExtractionOfGaussianFlagsPartV 3.18; ExtractionOfGaussianFlagsPartV 3.19; ExtractionOfGaussianFlagsPartV 3.22.

**Checks.**

- *The separation of the tilt.* b* = QN_509800000 and height = QN_509400000, so (1/res b*)/share = res(height)/res(b*) is peak-negligible by (C1), as Q_509800000 exceeds every standard power of Q_509400000 and of Q_509000000: the hypothesis of (b) holds for the tray of 2.4. With b = height in place of b* the ratio would be 1 and the projector of ExtractionOfGaussianFlagsPartV §3.22(c) would not apply.

Status: T2. Locator: OAI26lib, Play/Run.lean (play, in the namespace Deck); Play/Cast.lean (Gain_pair, First.cast, Matches, Marked, Marked.transfer, finale); Second.lean (Fields.output); proved in the collection's Lean development.

### 5.17 The extraction theorem for Gaussian flags

**Headline.** The extraction theorem for Gaussian flags, as ExtractionOfGaussianFlags §2.8 states it, holds: for all scales G and H, length categories C at G and E at H (with any signatures), objects O of C and recipients P on E, if O has no port (ExtractionOfGaussianFlags §2.5(c)) and O is equipped for P (ExtractionOfGaussianFlags §2.5(b)), then Output(P) (ExtractionOfGaussianFlags §2.6(b)).

*Proof route.* The first half (ExtractionOfGaussianFlagsPartIV §6.20) gives Fields(O, P) from the two hypotheses, and the second half (5.16(c)) turns Fields(O, P) into Output(P).

*Needs:* §5.16; ExtractionOfGaussianFlags §2.5; ExtractionOfGaussianFlags §2.6; ExtractionOfGaussianFlags §2.8; ExtractionOfGaussianFlagsPartIV §6.20.

Comparison: OAI26TSF Theorem 13.5 (p. 350), proved in OAI26TSF §13.2 (pp. 352–382). Besides the differences of the statements, recorded at ExtractionOfGaussianFlags §2.8, the routes differ: the conclusion here is Output(P), a certificate for every index set and menu of the sizes of ExtractionOfGaussianFlags, the interval being inside the recipient, where the manuscript gives one interval of flux at least an inverse power of d; the manuscript's labels are complete systems of orthogonal idempotents, here waves (2.6); the manuscript transports by Reed–Solomon evaluation, here by random 0/1 matrices (3.10); the manuscript replaces labels with smooth tests and a quantile coupling, here squared hinges with a moving blur (4.13); the manuscript adjusts extreme tails at thresholds and controls W₂, and the route here has no such step (5.15).

Status: T2 (the composition is exact; 5.16 is T2). Locator: OAI26lib, Main.lean (solver, the closed term applying Fields.output to the first half); proved in the collection's Lean development.

### Examples

Every object equipped for a recipient and without a port: the theorem is the statement those hypotheses were made for, and its instances are those of ExtractionOfGaussianFlags §2.8.

### Dependencies

- 5.15 uses 1.2, 2.6, 3.8, 3.10, 3.11, 4.14; ExtractionOfGaussianFlags §2.6.
- 5.16 uses 1.1, 1.2, 1.3, 2.4, 2.6, 2.7, 3.8, 3.9, 3.10, 3.11, 4.14, 5.15; HyperfiniteLengthCategoriesPartII 5.14; ExtractionOfGaussianFlags §2.6; ExtractionOfGaussianFlags §2.7; ExtractionOfGaussianFlagsPartV 3.18; ExtractionOfGaussianFlagsPartV 3.19; ExtractionOfGaussianFlagsPartV 3.22.
- 5.17 uses 5.16; ExtractionOfGaussianFlags §2.5; ExtractionOfGaussianFlags §2.6; ExtractionOfGaussianFlags §2.8; ExtractionOfGaussianFlagsPartIV §6.20.

## Downstream consumers

- **ExtractionOfGaussianFlags**: its statement of the extraction theorem (§2.8) is proved by 5.17, and it names 5.16(c) and 5.17 as the proofs of the second half and of the theorem.
- **ExtractionOfGaussianFlagsPartII**, **ExtractionOfGaussianFlagsPartIII** and **ExtractionOfGaussianFlagsPartIV** name this roadmap as the place where their results are combined into the extraction theorem; ExtractionOfGaussianFlagsPartIV's grading bill is applied in 2.4.
- **VerticalFluxReductionPartIII** takes the extraction theorem, as ExtractionOfGaussianFlags §2.8 states it and 5.17 proves it, as one of the two inputs of its vertical flux reduction, the strictification theorem of VerticalFluxReduction being the other; **VerticalFluxReductionPartII** proves its flux theorem through that reduction.
- Through them, the end goals ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness.

## Scope and ownership

This roadmap owns the sections of Layers 1–5 above: index types of moderate logarithmic size, banks, cells, pages and token names; seat maps, stamps, quantized temperatures and the variance identity; the compiled menu on dots, stocks, four-ray gaps and the bound for an invariant test; grading the stock by shifted bins and its packed tray; rounding averaged over grid shifts, with its form over ℝ (2.5(f)), and the integral rays of the grading; families of opposed integral rays indexed by token names, with gains, playing, even, free and melting families; the first statistics and the marked symmetries; samplings of lanes; the variance band; slicing, transport, writing and carry of families; late families; predictions from approximate exchangeability; one replacement step; the Gaussian squared-hinge law of the certificate rays; the prediction identity for finitely exchangeable families (4.18); the certificate of one family; the second half; and the proof of the extraction theorem.

The general prediction identity for finitely exchangeable families (4.18), for real functions of a finitely exchangeable family of random variables in any measurable space, belongs by its subject to Layer 0 of the completed roadmap Exchangeability, which builds Tau Ceti's finite exchangeability; this roadmap states it because that roadmap is completed. 4.12 compares its ray argument with it, and no route above uses it.

Stated by other roadmaps and not restated here:

- the universe, transfer, internal types and maps, testable types and legality: HyperfiniteLengthCategories §§2.4, 2.5, 3.6–3.8 and 4.9–4.12;
- orders of magnitude, scales, residue fields, small types, extrema, residue sums and averages, telescoping and the collection's sequences of scales: HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 2.7, 3.8, 4.12, 4.13 and 5.14;
- precisions, length categories, objects, subobjects, dim and products: HyperfiniteLengthCategoriesPartIII §§1.1, 2.4, 3.9, 3.14 and 4.15–4.17;
- flags and their operations, layer integrals, trace and pairing: HyperfiniteLengthCategoriesPartIV §§1.2–1.4, 2.5–2.7 and 3.10;
- the metric and hinge functionals of flags, integral flags, quadGap, excess, rectangles, flatness, tapes, lanes and menus, sectors, slicings and their loss, and shifted bins: HyperfiniteLengthCategoriesPartVI §§2.5–2.7, 3.10 and 4.12–4.16;
- the Gaussian hinge functions, stacks, recipients, equipment, the absence of a port, ray certificates, Output, located cubes, Produces, Writes, flag transfer, Carries, Fields and the statement of the extraction theorem: ExtractionOfGaussianFlags §§1.2, 2.4–2.8;
- the grading bill and averaged loss of shifted bins and the first half: ExtractionOfGaussianFlagsPartIV §§1.1 and 6.20;
- patches, echoes and the scripts theorem, tilts, codecs, the calculus of rays (ensembles, nearness, the rank distance, calibrated systems, curves, waves, rooms and pullbacks, cables, glasses, ladders, trays, projectors, keyed families) and the one-step Gaussian expansions: ExtractionOfGaussianFlagsPartV §§1.4, 2.5, 2.9, 3.10–3.23 and 4.24.

Writes(O) and Carries(O, P) enter as hypotheses (3.10(d)–(e)) and Fields(O, P) as the hypothesis of the second half (5.16); their proofs are those of ExtractionOfGaussianFlagsPartII and ExtractionOfGaussianFlagsPartIV, which this roadmap does not restate.

Compared, not used: the manuscript OAI26TSF (§13 and Theorem 13.5); the finite Lindeberg inequality of RandomMatrices §2.5 (4.13); the scope of FloatingPointArithmetic, its section "Beyond this roadmap" (2.5).

## Exact supplier contracts

### From Mathlib

- `Equiv.Perm.viaEmbedding` (the permutation of β that acts as e along an embedding ι : α ↪ β and fixes the rest), with `Equiv.Perm.viaEmbedding_apply` (value e(x) at ι(x)) and `Equiv.Perm.viaEmbedding_apply_of_notMem` (identity off the range of ι), transferred in 1.2(b).
- `Int.floor` (the greatest integer at most x, in a floor ring such as ℝ), in which ramp_S and the hard rounding of 2.5 are written; 2.5(f) and `mean_sq_floor_sub_ramp_le` are stated over ℝ with it, and 2.5(b) is their transfer to ℝˢ.
- `MeasurableSpace.invariants` (for a map f of a measurable space to itself, the σ-algebra of the measurable sets s with f⁻¹(s) = s), `MeasureTheory.ae_eq_condExp_of_forall_setIntegral_eq` (for a sub-σ-algebra m on which the measure is σ-finite, a function that is a.e. strongly m-measurable, integrable on the m-measurable sets of finite measure and has there the integrals of an integrable f is a.e. the conditional expectation of f given m) and `MeasureTheory.condExp_condExp_of_le` (for m₁ ≤ m₂ with the measure σ-finite on m₂, conditioning on m₂ and then on m₁ is a.e. conditioning on m₁), used in 4.18.

### From Tau Ceti

- `TauCeti.Probability.ExchangeableAt` (finite exchangeability at n: for every permutation σ of the first n indices, the law of (X_(σ(0)), …, X_(σ(n−1))) is that of (X_0, …, X_(n−1))), used in 4.18.
- `TauCeti.MeasureTheory.condExp_comp_ae_eq_of_pair_law_eq` (if the pairs (Y, Z) and (Y′, Z) have the same law, Y and Y′ are a.e. measurable and f is a.e. strongly measurable for the law of Y with values in a real Banach space, then f ∘ Y and f ∘ Y′ have a.e. equal conditional expectations given σ(Z)), used in 4.18.

### From TauCetiRoadmap.HyperfiniteLengthCategories

- HyperfiniteLengthCategories §2.4 (internal types) and §2.5 (transfer and the quotation ★, used for every statement transferred from ℝ or from finite types).
- HyperfiniteLengthCategories §3.6 (internal maps, finiteness, [n]) and §3.8 (the horizon and testable types).
- HyperfiniteLengthCategories §§4.9–4.12 (legal families and their closure rules), as in the Conventions.

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartII

- HyperfiniteLengthCategoriesPartII §1.1 (≼_g, ≺_g, ≤ₐ_g, =ₐ_g and their laws, (a)–(b)) and §1.2 (scales, moderate and tiny elements; testability, (e)).
- HyperfiniteLengthCategoriesPartII §2.6 (R_G, val, res) and §2.7 (legal residue families; small types, (d)).
- HyperfiniteLengthCategoriesPartII §3.8 (legal extrema).
- HyperfiniteLengthCategoriesPartII §4.12 (residue sums and averages, invariance under internal bijections) and §4.13 (telescoping).
- HyperfiniteLengthCategoriesPartII §5.14 (the sequences Q_i, QS_i, Slack_i, SlackS_i, Cloud_i, with the facts (C1)–(C4) of the Conventions and 1/2 ≤ log 2 ≤ 1, (a)–(d)).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartIII

- HyperfiniteLengthCategoriesPartIII §1.1 (precisions), §2.4 (length categories at a scale), §3.9 (objects, Sub V and dim), §3.14 (subobjects as objects) and §§4.15–4.17 (products and their dimension), as in the Conventions.

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartIV

- HyperfiniteLengthCategoriesPartIV §§1.2–1.4 (flags, cuts, rescoring, the lattice and cone operations), §§2.5–2.7 (layer integrals, trace and distances) and §3.10 (moments and the pairing).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartVI

- HyperfiniteLengthCategoriesPartVI §2.5(a) (d² = norm² + norm² − 2π) and §2.6(a) (norm(X + Y)² = norm(X)² + norm(Y)² + 2π(X, Y) and π(X, Y) + π(X, Z) ≤ π(X, Y + Z)), used in 1.3(b).
- HyperfiniteLengthCategoriesPartVI §2.7 (owe and tail of points, d₁) and §3.10 (fine points; d, owe and tail of flags).
- HyperfiniteLengthCategoriesPartVI §4.12(d) (codes on a frame and d² in a frame), used in 2.5(c).
- HyperfiniteLengthCategoriesPartVI §4.13 (quadGap, excess, rectangles and flatness, (c)–(d); bits, packets, tapes, lanes, menus, sew, align, relay, preserving and pure permutations, (e)).
- HyperfiniteLengthCategoriesPartVI §4.14 (sectors, obj, up, down and see).
- HyperfiniteLengthCategoriesPartVI §4.15 (slicings: Σ_i dim obj_i = dim V, (a); contraction of excess and d², (b); the loss and its edge bound, (c)).
- HyperfiniteLengthCategoriesPartVI §4.16 (bins at G with part, center, trim, ht and err; trim on a slice, (a); the incidence and leakage estimates, (d)).

### From TauCetiRoadmap.ExtractionOfGaussianFlags

- ExtractionOfGaussianFlags §1.2 (howe and htail of a standard Gaussian, transferred: bounds, 1-Lipschitz, homogeneity, (a); the value htail(σ, 0)² = σ²/2, (d)).
- ExtractionOfGaussianFlags §2.4 (stacks; closure of stacks under sectors, powers and products, (b)).
- ExtractionOfGaussianFlags §2.5 (recipients, (a); equipment, (b); the absence of a port, (c)).
- ExtractionOfGaussianFlags §2.6 (σ(v, w), with the temperatures, spin and 1_s^c of its Conventions; ray certificates, (a); Output, (b); the comparison of σ, (c); the testability of lanes, (d)) and the constants of its Conventions.
- ExtractionOfGaussianFlags §2.7 (LocStep and located cubes, (a); Produces, (b); Writes, (c); flag transfer, (d); Carries, (e); Fields, (f)).
- ExtractionOfGaussianFlags §2.8 (the statement of the extraction theorem, proved by 5.17).

### From TauCetiRoadmap.ExtractionOfGaussianFlagsPartIV

- ExtractionOfGaussianFlagsPartIV §1.1(b)–(c) (the grading bill bill_g(X, Y, Z, W) = quadGap(X, Z, Y, W)/4 + err·(d₁(X, 0) + d₁(Y, 0)) and the bound of the fat by it; the averaged loss loss_g ≥ 0, its bound 16r·bill_g/ht + 2·excess(X, 0, r) + 2·excess(Y, 0, r) for r ≥ 0, and the edge bound), used in 2.4.
- ExtractionOfGaussianFlagsPartIV §6.20 (the first half: an object equipped for a recipient and without a port has Fields(O, P)), used in 5.17.

### From TauCetiRoadmap.ExtractionOfGaussianFlagsPartV

- ExtractionOfGaussianFlagsPartV §1.4 (patches, echoes, Scripts and the scripts theorem under |m|·2^|I| ≤ 2^t and t(t + 1) + |I| ≤ |U|, with word length hlength(t, |I|)), used in 1.3(a) and 2.7(d).
- ExtractionOfGaussianFlagsPartV §2.5 (tilts, with Col = [2m]) and §2.9 (codecs), used in 3.8 and 3.10.
- ExtractionOfGaussianFlagsPartV §3.10 (ensembles, cuts and rays, bends) and §3.11 (the metric laws, (a)–(g): superadditivity and the energy of a sum, (a); Cauchy–Schwarz, (b); nearness and mildness, (d); chains of increments, (e); tail2 and its displacement rule, (g)).
- ExtractionOfGaussianFlagsPartV §3.12 (the cut wall and the rank distance rd, with leak compatible with ⊓ and ⊔), used in 2.5(e).
- ExtractionOfGaussianFlagsPartV §3.13 (opposed pairs, calibrated systems, beams; calibrated rays determined by their pairings, (b)) and §3.14 (gentle and tame curves; bends of beams, (a); tame bends of whole rays, (c)).
- ExtractionOfGaussianFlagsPartV §3.16 (scores, folds and waves; folds give scores, (b)) and §3.17 (rooms and pullbacks).
- ExtractionOfGaussianFlagsPartV §3.18 (cables, wires and twins), §3.19 (glasses; budget 1 and kept pairings, (a)) and §3.20 (costs along a cable, (b); ladders from flag transfers, (d)).
- ExtractionOfGaussianFlagsPartV §3.21 (trays and slices; slices scale d² by 1/share, (b)) and §3.22 (projectors; Follows, (b); packed trays and their projectors, (c)).
- ExtractionOfGaussianFlagsPartV §3.23 (keyed families; invariance under scripted words, (b)).
- ExtractionOfGaussianFlagsPartV §4.24 (the Taylor estimate, (a), and the heat estimate, (c), for x ↦ E max(sξ + x, 0)², with c₃ = 2E|ξ|³), used in 4.13(a).

## References

- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, preprint, December 19, 2026 edition, in the authors' repository openai/math at commit 25d68c0. Machine-written and not refereed. Section 13 (p. 348); Theorem 13.5 (p. 350); Section 13.2 (pp. 352–382) with Sections 13.2.2 (p. 354), 13.2.6 (p. 365), 13.2.7 (p. 371), 13.2.8 (p. 375) and 13.2.9 (p. 379); Definition 13.14 (p. 367).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, folder lean/OAI of openai/math at commit 25d68c0. Machine-written and not refereed. The files under lean/OAI/NumberTheory/EllipticRank/XTR named at each section.
- [Cha06] S. Chatterjee, *A generalization of the Lindeberg principle*, Ann. Probab. 34 (2006), no. 6, 2061–2076; arXiv:math/0508519. Section 1, Theorem 1.1.
