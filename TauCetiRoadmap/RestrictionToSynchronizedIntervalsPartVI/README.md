# Roadmap: restriction to synchronized intervals, part VI

**Summary.** The programme this part serves ends in three results that the source collection's formal assemblies reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the line Re s = 1 (ZerosOfEllipticLFunctions), the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing), and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). The first two assemblies apply the arrangement theorem of this family and its statement composing the family's stages, both proved in RestrictionToSynchronizedIntervalsPartVIII through RestrictionToSynchronizedIntervalsPartVII, which uses the results stated here; the third assembles a variant from the family's lemmas. This sixth part proves that the bindings of a synchronized cut are kept by the actions the later parts apply, and computes the lengths those parts need.

Throughout, z is rooted plain plates, B = res(bar) is the bar length, s a live slot, p a prime of the menu and U a synchronized cut of the lane wire. The bindings are the double-bar slot binding K₂(U) inside the double-bar slot Y₂(s, p), a free bar of length 2B, and the slot bindings K_m(U) inside the hot slots Y(s, p, m), free bars of length B, one for each lattice mode m. The family of an air α of z satisfying the air page acts on Y₂(s, p) through local families at p. The headline theorems are these.

- *Integral local families keep the double-bar binding.* If a local family a at p has |v(σ(a_(v,σ)))| ≤ 1 entrywise for every embedding v of the station field into ℂ_p and every σ in its Galois group, then the action of a multiplied by the separating power of p maps K₂(U) into itself; no hypothesis on the ramification of p is needed.
- *Local covariance.* For valid modes m and m′ and every local family a at p that flies from m to m′, the hot flight of a maps K_m(U) into K_m′(U).
- *The lens binding.* If the live slots s and t are paired at p (t has the band of s scaled by p^k for some k > 0), the image of K_canon(U) at s under the lens map has dimension mass(U)·res(s.t·ν_t·log p), ν_t the slope of t.
- *The power cost.* For a valid mode m and an exponent e ∈ ℕˢ whose load is moderate at the scale d, the leakage of K_m(U) out of the range of the power p^e acting on Y(s, p, m) is mass(U)·res(fare(p, e)·ν_s).

Two statements are general mathematics in their own right: in a commutative ring with finitely many maximal ideals, none of residue field 𝔽₂, every element is a sum of two units; and suffix saturation: let f map a free bar X of length β to a free bar Y of the same length and mass, with range containing the image of Y under the roll at some time c < β; if U ≤ X and V ≤ Y are free sub-bars of length β and one mass with f(U) ≤ V, then f(U) = V ⊓ range f.

HyperfiniteLengthCategoriesPartIII provides the length categories at a scale with their leakage D(U, V) = dim U − dim(U ⊓ V). RestrictionSpacesOfStationsPartII provides plates, their pages and the air page, and RestrictionSpacesOfStationsPartIII rooted plates, synchronized cuts, spans and the calculus of flights. RestrictionToSynchronizedIntervalsPartV builds the bindings whose stability is proved here, and RestrictionToSynchronizedIntervalsPartVII applies the results of both layers to the rebased trial.

## How to read the build

Layer 1 below proves stability. It begins with the relation maps of a branch family and stability of K₂(U) under cheap branch actions (1.1–1.2), the winding map, a power of p that vanishes at a moderate multiple of n (1.3), and the arithmetic of lifting residues and peeling a branch family into p-adic digits (1.4–1.5). Winding down then gives stability under every integral branch family (1.6), and counting maps and interpolation trees (1.7–1.8) extend it to every local family integral at p (1.9). The composition laws of hot flights (1.10) and the sky (1.11) carry it to the single-bar bindings in every mode. Layer 2 computes lengths: suffix saturation of free bars (2.12), spreads between two synchronized cuts with an exactness criterion (2.13), the joint image of a binding under a lens pairing (2.14), the lens binding (2.15), the power cost (2.16) and the crop gap (2.17).

## Conventions

- **Numbering.** The family cites this part by the short references §1–§17 with clause letters. Section k of that numbering is section L.k here, L being its layer: §§1–11 are 1.1–1.11 and §§12–17 are 2.12–2.17, with every clause letter kept, so §11(d) is 1.11(d) and §16(b) is 2.16(b). One clause has no counterpart in that numbering: 1.4(a′), the general form of 1.4(a). The family's §18, the comparison with the manuscripts, is the section "Comparison with the manuscripts" below.

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §§1–3 | 1.1–1.3 | graph defects and relation maps; double-bar shadows; powers on the double bar |
  | §§4–5 | 1.4–1.5 | units and lifts modulo N; peeling a branch family |
  | §§6–9 | 1.6–1.9 | winding down; counting maps; interpolation trees; cleared actions |
  | §§10–11 | 1.10–1.11 | flight calculus on hot slots; the sky and local covariance |
  | §§12–14 | 2.12–2.14 | suffix saturation; spreads; joints |
  | §§15–17 | 2.15–2.17 | lens strata and the lens binding; ratios and the power cost; the crop gap |
  | — | 1.4(a′) | sums of two units in semilocal rings |
  | §18 | Comparison with the manuscripts | |

- **Citations of the family's suppliers.** RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStationsPartIII and PressureLawsAndTaggedPacketsPartIII are cited at their section ids: the family's short reference §n to one of them is its section L.n, so the hot page, cited by the family as Part II §11, is RestrictionSpacesOfStationsPartII §3.11, and the clause cited as RSS III §12(b)(2) is RestrictionSpacesOfStationsPartIII §2.12(b)(2). Page clauses keep their numbers: "HotPage (19)" is clause (19) of RestrictionSpacesOfStationsPartII §3.11, and SectionPage, ColdPage, FlightPage, HotPage, TrayPage, the mask page, DigitPage, LensPage and AirPage are its §§3.8, 3.9, 3.10, 3.11, 3.12, 3.13, 3.14, 3.15 and 5.19(c). HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII are cited at their section ids in the same way: transfer is HyperfiniteLengthCategories §2.5; the scales are HyperfiniteLengthCategoriesPartII §§1.1 and 1.2, the residue field §2.6, small types §2.7(d), maxima §3.8(e), residue sums §4.12, monotone legal families §4.13(e) and the slack numbers §5.14 of that roadmap; zones, leakage and subobjects are HyperfiniteLengthCategoriesPartIII §§2.6–2.8 and 3.9, and maps, rank–nullity, injectivity and subobjects as objects are its §§3.12, 3.13 and 3.14. The other parts of this family are cited at the ids their sections take, the minor id being the family's number: free bars on products are RestrictionToSynchronizedIntervals §4.11, pencils of maps RestrictionToSynchronizedIntervalsPartIII §1.2, the masks MM RestrictionToSynchronizedIntervalsPartIV §3.7, and the crop form of drips, shares of arcs, bindings, heat, slot bindings and radial families RestrictionToSynchronizedIntervalsPartV §§1.4 and 2.6–2.10. On the lines of needs and in the Dependencies paragraphs, a section of HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII or HyperfiniteLengthCategoriesPartIII is written with the roadmap's name before its number and without a section sign, the name repeated before each number.
- **Standing data.** Unless a statement says otherwise:
  - z is plain plates with Rooted(z) (RestrictionSpacesOfStationsPartIII §2.12(b)), so z satisfies the pages (RestrictionSpacesOfStationsPartII §3.16) and the plus page; B = res(bar) ∈ R = R_G, the residue field at the scale G of z (HyperfiniteLengthCategoriesPartII §2.6); s is a live slot and p a prime of the menu (RestrictionSpacesOfStationsPartII §1.1, RestrictionSpacesOfStations §1.7);
  - U is a cold zone of the lane wire with Sync(z, U) (RestrictionSpacesOfStationsPartIII §2.10);
  - K₂(U) = knot₂(U, s, p) ≤ Y₂(s, p) is the double-bar slot binding and K_m(U) = knot(U, s, p, m) ≤ Y(s, p, m) the slot binding in mode m, with K(U) = K_canon(U) (RestrictionToSynchronizedIntervalsPartV §2.9); they are free bars of lengths 2B and B and mass mass(U)·res μ_s;
  - α is an air of z with AirPage(α) (RestrictionSpacesOfStationsPartII §5.19(c)), and fly₂(s, p, A) : Y₂(s, p) → Y₂(s, p) is its family, for local families A at p. Rooted plates have such an air (RestrictionSpacesOfStationsPartIII §2.12(b)(2)). Every statement of Layer 1 that names fly₂ holds for each such α; the source library fixes one of them by choice, written air(z), and the family's statements are the case α = air(z);
  - a span b = (U₀, U₁) consists of cold zones U₀ ≤ U₁ of the lane wire with Sync(z, U₀) and Sync(z, U₁), and amount(b) = mass(U₁) − mass(U₀) (RestrictionSpacesOfStationsPartIII §2.12(d));
  - maps are maps of a length category (HyperfiniteLengthCategoriesPartIII §3.12), and D(U, V) = dim U − dim(U ⊓ V) is the leakage (HyperfiniteLengthCategoriesPartIII §§2.8 and 3.14(b)).
- **Pages and classes are hypotheses.** Rooted(z) (a class) and the pages are hypotheses wherever they occur, named in each statement that uses them; this part proves none of them.
- **Names.** The objects of the suppliers keep their names: plates and their operations (V(x), V₂(x, p), Vy(x, p), X(s), Y(s, p, m), Y₂(s, p), ev, ey, ey₂, br, ver, ver₂, vx, vy₂, res₂, resY, radY, fly, brY, verY, changeY, powY, tray, pour, Lens, lo, hi, cut, arc), families and their predicates (vert, atPrime, vertical, scalar, powMat, natMat, mask, OK, OkB, OkLocal, IntegralAt, Cheap, CheapB, Pass, Flies, FliesB, FliesV, Sub, Pairing, Seat, Mounts, MM, drip), modes (canon, sep, ratio, twist, shape, shift, flag, valid), bills and sizes (sepBill, gapBill, fare, load, ht, htB, priceB, logSize, diff, rd, dg, kitCost) the scales (u, d, basic, floorWide, slotCap, ledge, n, bar), the unit of the motor (unit), the track, pins, views, zones, hulls and the reductions red₂ (RestrictionSpacesOfStations §5.17, RestrictionSpacesOfStationsPartII §1.4), and the fine length μ_s and slope ν_s of a slot s (RestrictionSpacesOfStations §1.6); restrict, mass and Sync are those of RestrictionSpacesOfStationsPartIII §2.10; SliceOK, share and Slim, bind₂ and bind, heat, knot₂ and knot, and carving and SplitCell are those of RestrictionToSynchronizedIntervalsPartV §§2.6, 2.7, 2.8, 2.9 and 2.10. The names this part introduces, and the family's names they replace where those collide with others, are:

  | Here | Family's name | Why renamed |
  | --- | --- | --- |
  | graph defect defect(f, x, y) | toll | RestrictionSpacesOfStationsPartIII §1.6(d) has a toll(s, p) |
  | relation maps rel, rel₂ | row, row₂ | rows of matrices and rowHt |
  | shadow₂ | shadow | another part of the family has a shadow |
  | φ (a family of endomorphisms, 1.6(b)) | p | p is a prime |
  | treeTable, treeDepth, fanOut (1.8) | table, depth, degree | the depth of a roll; tables of other roadmaps |
  | λ, κ (depth bound and branching of a tree, 1.8) | l, r | slots l, r; the scale r |
  | ω (a weight, 1.8(c)) | w | the lane wire |
  | E (a subobject in 2.13–2.14) | D | the leakage D |
  | spr_b (2.13) | spread_b | other parts of the family have spreads |
  | β (a bar length in 2.12–2.17) | B | B = res(bar) |
  | lens strata, stratum gap (2.15) | lens layers, layer gap | the layers of this roadmap |
  | e (an exponent in 1.5) | d | the scale d |

  The house of an element x of a number field is written logHouse(x) = log⁺ max_σ |σ(x)| (RestrictionSpacesOfStations §1.1), and its internal form home(x) (RestrictionSpacesOfStations §1.5); Mathlib's `NumberField.house` is the maximum itself, not its logarithm. n_K = [K : ℚ]. A kit of a number field K is that of RestrictionSpacesOfStations §1.4, with its cost; its basis is indexed by the embeddings K → ℂ.
- **Orders of magnitude.** x ≲ y and x ≈ y are ≤ₐ and =ₐ at v(sharp), and "moderate at g", "tiny at g", "G-moderate" and "G-small" are those of HyperfiniteLengthCategoriesPartII §§1.1, 1.2 and 2.7(d). For rooted z, G = EjS_17 = sharp (RestrictionSpacesOfStationsPartIII §2.12(b)(5)–(6)), so ≲ and ≲_G agree. "d-moderate" means moderate at the scale d of RestrictionSpacesOfStationsPartII §1.1.
- **Junk values.** x/0 = 0 in R and in ℝˢ; res x = 0 when x is not moderate at G; log 0 = 0; the natural ceiling ⌈x⌉ is 0 for x ≤ 0; in 1.8(a) the root table takes the value 0 at the indices from |W| to 2^λ − 1; the recursion reads these values, and 0 is ok, being x − x for any ok x.
- **Conventions with witnesses.**
  - *The sign of the graph defect.* defect(f, x, y)(u, v) = y(v) − f(x(u)). For X = Y = Z = ℤ/3 and f, x, y the identity, (1, 1) lies in its kernel, the diagonal; the opposite sign y(v) + f(x(u)) would have the antidiagonal as kernel, which does not contain (1, 1).
  - *Winding starts at the identity.* wind₂(s, p, 0) = ver₂(s, p, powMat(p, 0)) = ver₂(s, p, 1) = id (RestrictionToSynchronizedIntervalsPartV §2.9), so winding is a monoid map from (ℕˢ, +) under composition, not a map vanishing at 0.
  - *Counting starts at zero.* count₂(s, p, 0) = 0 and count₂(s, p, 1) = id (1.7(a)), so count₂(i) − count₂(j) = count₂(i − j) for i > j.
  - *The direction of a spread.* spr_b(E) = D(K_m(U₁), E) − D(K_m(U₀), E) is the extra leakage of the larger cut: for the span b = (U, U), spr_b(E) = 0 and amount(b) = 0.
  - *A bigger mode loses length.* For a valid mode m and e ∈ ℕˢ of d-moderate load, dim range powY(s, p, m, e) = unit·(B·res μ_s − res(fare(p, e)·ν_s)) (1.10(d)); at e = 0 this is unit·B·res μ_s = dim Y(s, p, m) (HotPage (1)), and powY(s, p, m, 0) = id.
- **Sources and status.** OAI26TSF (M2) is the manuscript *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields* and OAI26BSD (M1) the manuscript *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, cited by printed number and page and compared, never used. OAI26lib is the collection's formal library at commit 25d68c0, cited by path and declaration name in plain type, with ER = lean/OAI/NumberTheory/EllipticRank and RC = lean/OAI/NumberTheory/RankCircuits; these are the library's names, not names of this roadmap. All three are machine-written and unrefereed. Every theorem of 1.1–2.17 other than 1.4(a′) has a declaration with a closed proof term at its Locator, and none of the files named contains `sorry` or an axiom; nothing is built here. The library states the clauses that name fly₂ for its chosen air air(z); their form for every air α with AirPage(α) is this roadmap's, by the same routes, which use the air only through AirPage(α). *Status T1*: the route written is complete from Mathlib, the cited sections and earlier sections, every inequality it uses written out (the library closes them by tactics that display none). Structures and predicates are definitions.
- **Formal statements.** The companion Lean file states 1.4(a′) against the pinned Mathlib, as `exists_isUnit_add_eq_of_semilocal`: a commutative ring with finitely many maximal ideals (Mathlib's `Finite (MaximalSpectrum R)`) none of whose residue fields has two elements has every element a sum of two units. Statement 1.4(a), which follows from it, is stated in this README only. The four binding headlines (1.9(d), 1.11(d), 2.15(e) and 2.16(d)) and suffix saturation (2.12(b)) are about plates, internal types, scales and length categories with a rolling action, which neither Mathlib nor Tau Ceti has at the pins; the module docstring names them as not statable there. Statements 1.4(b)–(c), 1.8(a) and the first sentence of 1.9(c) concern number fields, finite sets and abelian groups and are statable against Mathlib; they are steps towards the headlines and are stated in this README only.

## Layer 1: branch, vertical and local actions keep the slot bindings

The double-bar slot binding K₂(U) is kept by cheap branch actions that fly canonically (1.1), by every integral branch family and integral vertical matrix (1.6), and by every local family integral at p (1.9); the single-bar slot bindings K_m(U) are covariant under every permitted flight (1.11). The arithmetic inputs are lifts of residues with bounded house (1.4), the peeling of a branch family into p-adic digits (1.5), interpolation trees (1.8) and approximation at p (1.9(c)).

### 1.1 Graph defects, relation maps and cheap branch actions

Let f : Z → Z, x : X → Z and y : Y → Z be maps of a length category.

**Statement.**

(a) The *graph defect* is defect(f, x, y) = copair(−f∘x, y) : X × Y → Z, the map (u, v) ↦ y(v) − f(x(u)). Its kernel is (x × y)⁻¹(graph f), and defect(f, x, y)(U × V) = f(x(U)) ⊔ y(V) for subobjects U ≤ X and V ≤ Y. The routes below also use the codimension of a kernel, dim U − dim(U ⊓ ker x) = dim x(U) for every map x and every subobject U of its source, which is rank–nullity on U as HyperfiniteLengthCategoriesPartIII §3.12(c) states it.

(b) For plates z (plain or not), a slot s, widths x and y and a branch family A, the *relation map* is rel(s, x, y, A) = defect(br(s, A), ev(s, x), ev(s, y)) : V(x) × V(y) → X(s); the zone of its kernel is MM(s, x, y, A) (RestrictionSpacesOfStationsPartII §3.13). For rooted z, an air α of z with AirPage(α) and an internal prime p, the *double-bar relation map* is rel₂(s, p, x, y, A) = defect(fly₂(s, p, atPrime(p, A)), ey₂(s, p, x), ey₂(s, p, y)) : V₂(x, p) × V₂(y, p) → Y₂(s, p), fly₂ being the family of α.

(c) Standing data. For a width x, a wide y and CheapB A: rel(s, x, y, A)(restrict(U, x) × restrict(U, y)) = restrict(U, μ_s).

(d) Standing data. Let x and y be wide, A CheapB with FliesB(s, p, canon, canon, A), T = restrict(U, x) × restrict(U, y) and T₂ = bind₂(U, p, x) × bind₂(U, p, y). Then red₂(p, zone(T ⊓ ker rel(s, x, y, A))) = zone(T₂ ⊓ ker rel₂(s, p, x, y, A)), and fly₂(s, p, atPrime(p, A))(K₂(U)) ≤ K₂(U). The second claim does not involve x and y: taking x = y = floorWide, it holds for every CheapB A with FliesB(s, p, canon, canon, A).

The family's form of (b) and (d) is the case α = air(z) of the standing data.

*Route (T1).*
- (a) Membership in kernels and images (HyperfiniteLengthCategoriesPartIII §3.12(b)): defect(f, x, y)(u, v) = 0 exactly when (x(u), y(v)) lies in the graph of f, and the image of U × V consists of the y(v) − f(x(u)), which form f(x(U)) ⊔ y(V), subobjects being closed under sums and negatives.
- (b) The membership rule for MM (RestrictionToSynchronizedIntervalsPartIV §3.7(a)): a pin (a₁, a₂) lies in MM(s, x, y, A) exactly when a₁ ∈ v(x), a₂ ∈ v(y) and br(s, A)(ev(s, x)(view a₁)) = ev(s, y)(view a₂), which by (a) is membership in the kernel of rel(s, x, y, A).
- (c) By (a) the image is br(s, A)(ev(s, x)(restrict(U, x))) ⊔ ev(s, y)(restrict(U, y)). The second term is restrict(U, μ_s) (RestrictionToSynchronizedIntervalsPartV §2.7(a), since μ_s < floorWide ≤ y by RestrictionSpacesOfStationsPartII §1.1(c)); the first lies in restrict(U, μ_s) by Sync (4) and then Sync (6).
- (d) Reduction of a product is the product of the reductions (RestrictionSpacesOfStations §5.18(c)), and the zone of onDouble(p, W) is red₂(p, zone W) (RestrictionToSynchronizedIntervalsPartV §2.7), so red₂(p, zone T) = zone T₂. *Inclusion.* The reduction of zone(T ⊓ ker rel) lies in zone T₂ and in red₂(p, MM(s, x, y, A)), whose image under ey₂(s, p, x) × ey₂(s, p, y) lies in the graph of fly₂(s, p, atPrime(p, A)) (AirPage (9)); by (a) it lies in the zone of ker rel₂. *Dimensions.* By (a) and RestrictionToSynchronizedIntervalsPartV §2.9(c) (ey₂(s, p, x)(bind₂(U, p, x)) = K₂(U) for wide x), rel₂(T₂) = fly₂(s, p, atPrime(p, A))(K₂(U)) ⊔ K₂(U), which contains K₂(U). red₂(p, W) is free of length 2B and mass dim W (RestrictionSpacesOfStations §5.17(a)), so

      dim T₂ − dim red₂(p, zone(T ⊓ ker rel)) = 2B·(dim T − dim(T ⊓ ker rel)) = 2B·dim rel(T) = 2B·mass(U)·res μ_s

  by rank–nullity on T (HyperfiniteLengthCategoriesPartIII §3.12(c)), (c) and Sync (3); this is dim K₂(U), a free bar of length 2B and mass mass(U)·res μ_s (RestrictionToSynchronizedIntervalsPartV §2.9(c)). Rank–nullity for rel₂ on T₂ gives dim(T₂ ⊓ ker rel₂) = dim T₂ − dim rel₂(T₂) ≤ dim T₂ − dim K₂(U), so the inclusion of zones is an equality (HyperfiniteLengthCategoriesPartIII §§2.6 and 2.7). Then dim rel₂(T₂) = dim K₂(U), so rel₂(T₂) = K₂(U) (HyperfiniteLengthCategoriesPartIII §3.9(c)), and fly₂(s, p, atPrime(p, A)) maps K₂(U) into K₂(U). floorWide is wide (RestrictionSpacesOfStationsPartII §1.1).

Locator: OAI26lib ER/Rebase/Toll.lean (codim_ker, toll, toll_ker, toll_image, row, row_ker, row₂, Sync.row, row_sync, fly₂_branch). The library fixes one air by choice (air, breeze); the statements here take any air α with AirPage(α).

*Needs:* RestrictionSpacesOfStations §§5.17 and 5.18; RestrictionSpacesOfStationsPartII §§1.1, 3.13 and 5.19; RestrictionSpacesOfStationsPartIII §§1.4, 2.10 and 2.12; HyperfiniteLengthCategoriesPartIII 2.6, HyperfiniteLengthCategoriesPartIII 2.7, HyperfiniteLengthCategoriesPartIII 2.8, HyperfiniteLengthCategoriesPartIII 3.9 and HyperfiniteLengthCategoriesPartIII 3.12; RestrictionToSynchronizedIntervalsPartIV §3.7; RestrictionToSynchronizedIntervalsPartV §§2.7 and 2.9.

*Status:* definitions; (a), (c) and (d) T1.

**Checks.**
- *The zero family.* br(s, 0) = 0 (RestrictionSpacesOfStationsPartIII §1.4(a)), so rel(s, x, y, 0)(u, v) = ev(s, y)(v), whose kernel zone is v(x) × (zone of ker ev(s, y)): this is MM(s, x, y, 0) as RestrictionToSynchronizedIntervalsPartIV §3.7(b) computes it. And fly₂(s, p, atPrime(p, 0)) = 0 (AirPage (3) applied to 0 = 0 + 0), so (d) holds at A = 0 with image ⊥.
- *(c) needs a wide y.* 0 is a width, and restrict(U, 0) has dimension mass(U)·res 0 = 0 (Sync (3)), so it is ⊥ for plain plates; at x = y = 0 the image is ⊥, while restrict(U, μ_s) has dimension mass(U)·res μ_s, which is positive when mass(U) > 0 and μ_s is not tiny at G.

### 1.2 Double-bar shadows

Let z be plates (plain or not), s a slot, p an internal prime, x, y, x′ and y′ widths, A a branch family and P ∈ mat.

**Definition.** shadow₂(s, p, x, y, A) = (ey₂(s, p, x) × ey₂(s, p, y))(H), where H is the hull of red₂(p, MM(s, x, y, A)) in V₂(x, p) × V₂(y, p) (HyperfiniteLengthCategoriesPartIII §3.9(d)); it is a subobject of Y₂(s, p) × Y₂(s, p).

**Statement.** Let z satisfy ColdPage and SectionPage, s be live, and assume Pass(x, x′, 1), Pass(y, y′, P) and CheapB A. Then (track(1) × track(P))(MM(s, x, y, A)) ≤ MM(s, x′, y′, vert(P)·A). If z satisfies TrayPage too and p is in the menu, then (u, v) ∈ shadow₂(s, p, x, y, A) gives (ver₂(s, p, 1)u, ver₂(s, p, P)v) ∈ shadow₂(s, p, x′, y′, vert(P)·A).

*Route (T1).* First claim, on pins (membership in MM by RestrictionToSynchronizedIntervalsPartIV §3.7(a)): for (u, v) with br(s, A)(ev(s, x)u) = ev(s, y)v, the pushes are vx(x, x′, 1)u and vx(y, y′, P)v (RestrictionSpacesOfStationsPartIII §1.3(a)); ev(s, x′)∘vx(x, x′, 1) = ver(s, 1)∘ev(s, x) = ev(s, x) and ev(s, y′)∘vx(y, y′, P) = ver(s, P)∘ev(s, y) (ColdPage (7); ver(s, 1) = id by RestrictionSpacesOfStationsPartIII §1.4(a)); and ver(s, P)∘br(s, A) = br(s, vert(P)·A) (ColdPage (5); Pass gives Cheap P, so CheapB(vert P), RestrictionSpacesOfStationsPartII §1.2(c)). Second claim: lift (u, v) to a pin of red₂(p, MM(s, x, y, A)), carry it by the reduction of track(1) × track(P) (reductions carry arrows, RestrictionSpacesOfStations §5.17(a)) into red₂(p, MM(s, x′, y′, vert(P)·A)), vy₂ acting on views as the track (RestrictionSpacesOfStationsPartIII §1.3(a)), and use ey₂(s, p, x′)∘vy₂(p, x, x′, 1) = ver₂(s, p, 1)∘ey₂(s, p, x) and the same identity at (y, y′, P) (TrayPage (9)).

Locator: OAI26lib ER/Rebase/Shadow.lean (shadow, MM_push, shadow_push).

*Needs:* RestrictionSpacesOfStations §5.17; RestrictionSpacesOfStationsPartII §§1.2, 3.8, 3.9, 3.12 and 3.13; RestrictionSpacesOfStationsPartIII §§1.3 and 1.4; HyperfiniteLengthCategoriesPartIII 3.9; RestrictionToSynchronizedIntervalsPartIV §3.7.

*Status:* definition; T1.

### 1.3 Powers on the double bar

For e ∈ ℕˢ the *winding map* is wind₂(s, p, e) = ver₂(s, p, powMat(p, e)) : Y₂(s, p) → Y₂(s, p), legal in its arguments.

**Statement.**

(a) Standing data (the route uses FlightPage only). For every slot s and every local family A at p with OkLocal A: Flies(s, p, canon, canon, vertical(p, powMat(p, sepBill(s, p)))·A).

(b) Standing data. For OK A ∈ mat, fly₂(s, p, vertical(p, A)) = ver₂(s, p, A); hence fly₂(s, p, vertical(p, powMat(p, e))) = wind₂(s, p, e), wind₂(s, p, 0) = id and wind₂(s, p, e + e′) = wind₂(s, p, e)∘wind₂(s, p, e′) for e, e′ ∈ ℕˢ.

(c) Standing data. If e ∈ ℕˢ has bar² ≤ fare(p, e), then wind₂(s, p, e + e) = 0.

(d) Standing data. Some G-moderate k ∈ ℕˢ has wind₂(s, p, k·n) = 0.

*Route (T1).*
- (a) FlightPage (7) gives Flies(s, p, canon, sep, A) (shapes 0 ≤ 1, sep separated, shifts 0 ≤ 0); FlightPage (9) gives FliesV(s, p, sep, twist(sep, sepBill(s, p)), powMat(p, sepBill(s, p))); FlightPage (4) composes the two; FlightPage (11) and RestrictionSpacesOfStationsPartIII §1.6(a) carry the target mode twist(sep, sepBill(s, p)) to canon.
- (b) AirPage (8), since vertical(p, A) = atPrime(p, vert A) and powMat(p, e) is OK (RestrictionSpacesOfStationsPartII §1.2(c)). powMat(p, 0) = 1 and ver₂(s, p, 1) = id (RestrictionToSynchronizedIntervalsPartV §2.9). powMat(p, e + e′) = powMat(p, e)·powMat(p, e′), vertical is multiplicative (RestrictionSpacesOfStationsPartIII §1.2(a)), and AirPage (4) applies, as FliesV(s, p, canon, canon, powMat(p, e)) holds for e ∈ ℕˢ (RestrictionSpacesOfStationsPartIII §1.6(a)).
- (c) HotPage (19) at m = canon (flag 1) and h = bar asks bar·s.b ≲ fare(p, e) − s.t·log p. Here s.b and s.t are at most slotCap (s live); log p is moderate at u (RestrictionSpacesOfStations §1.7(c)); 1 ≺_v(basic) bar (RestrictionSpacesOfStationsPartII §1.1(b)), while slotCap and log p lie below a standard power of v(basic); so slotCap·(bar + log p) ≤ bar²/2, and

      fare(p, e) − s.t·log p − bar·s.b ≥ bar² − slotCap·(log p + bar) ≥ bar²/2 > 0;

  bar is G-moderate (RestrictionSpacesOfStationsPartII §1.4). Hence range powY(s, p, canon, e) ≤ Im_B(Y(s, p, canon)) = ⊥, Y(s, p, canon) being free of length B (HotPage (1); RestrictionSpacesOfStations §2.9(a)). TrayPage (12) gives Mounts(wind₂(s, p, e), powY(s, p, canon, e), pour(s, p, 0, canon), pour(s, p, 0, canon)), the tray being Im_(B/2)(Y₂(s, p)); the crop form of RestrictionToSynchronizedIntervalsPartV §1.4(c), at the time B/2 and the subobject ⊤, Y₂(s, p) being free of length 2B (TrayPage (1)), gives dim ρ_B(range wind₂(s, p, e)) = rank powY(s, p, canon, e) = 0, pour being onto (TrayPage (4)). So range wind₂(s, p, e) ≤ Ker_B(Y₂(s, p)) = Im_B(Y₂(s, p)) (RestrictionSpacesOfStations §2.9(a)), and range wind₂(s, p, e + e) = wind₂(s, p, e)(range wind₂(s, p, e)) ≤ wind₂(s, p, e)(Im_B Y₂(s, p)) = ρ_B(range wind₂(s, p, e)) = ⊥ (RestrictionSpacesOfStations §2.8(e)).
- (d) Take k ∈ ℕˢ with bar³ ≤ k ≤ bar³ + 1 (the internal ceiling); k and 2k are G-moderate, as bar is. fare(p, k·n) = k·log p ≥ bar³/2 ≥ bar², by log p ≥ 1/2 (RestrictionSpacesOfStations §1.5(b)) and bar ≥ 2 (1 ≺_v(u) bar, RestrictionSpacesOfStations §1.7(c)); apply (c) at e = k·n, as 2k·n = e + e.

Locator: OAI26lib ER/Rebase/Wind.lean (wind₂, flies_cleared, air_vertical, air_power, wind₂_zero, wind₂_add, wind₂_deep, exists_stop).

*Needs:* RestrictionSpacesOfStations §§1.5, 1.7, 2.8 and 2.9; RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.4, 3.10, 3.11, 3.12 and 5.19; RestrictionSpacesOfStationsPartIII §§1.2, 1.6 and 2.12; RestrictionToSynchronizedIntervalsPartV §§1.4 and 2.9.

*Status:* definition; T1.

**Checks.**
- *No vanishing without a large fare.* At e = 0 the hypothesis bar² ≤ fare(p, 0) = 0 of (c) fails, bar being positive, and indeed wind₂(s, p, 0 + 0) = id by (b), which is not 0 as soon as Y₂(s, p) ≠ ⊥ (its dimension is 2B·unit·res μ_s, TrayPage (1)): the vanishing needs a fare of order bar².

### 1.4 Units and lifts modulo N

**Statement.**

(a) In a finite commutative ring R in which 2 is a unit, every element is a sum of two units.

(a′) In a commutative ring R with finitely many maximal ideals, none of whose residue fields has exactly two elements, every element is a sum of two units (`exists_isUnit_add_eq_of_semilocal`). For semilocal rings, Vaserstein lists the absence of a factor ring with two elements and the condition that every element is a sum of two units among equivalent conditions (Vas90, Introduction, p. 158); for a commutative ring a factor ring with two elements is a residue field 𝔽₂. Statement (a) follows: a finite ring is Artinian (Mathlib `isArtinian_of_finite`) and so has finitely many maximal ideals (Mathlib's instance `Finite (MaximalSpectrum R)` for Artinian rings), and a residue field in which 2 is a unit has characteristic other than 2, hence more than two elements.

(b) Let K be a number field and N ≥ 1 an integer. Then O_K/N·O_K is finite, by Mathlib's `Ideal.finiteQuotientOfFreeOfNeBot`, O_K being a domain, free of rank n_K over ℤ, and N·O_K being nonzero. For a kit of K of cost C₀ and a ∈ O_K/N·O_K there is b ∈ O_K with class a and logHouse(b) ≤ log n_K + C₀ + log N. If x ≡ y modulo N·O_K, then x − y = N·t with t ∈ O_K.

(c) For a kit of K of cost C₀, a prime p, i, j ∈ ℕ and x ∈ O_K, there are a, b ∈ O_K with logHouse(a) ≤ log n_K + C₀ + (i + j)·log p and x = a + p^i·(p^j·b).

*Route (T1).*
- (a) R is finite, so some i < j have (a − 1)^i = (a − 1)^j (Mathlib `Finite.exists_ne_map_eq_of_infinite`). Put u = 2(a − 1)^(j−i) − 1. If u(a − u) were not a unit, it would lie in a maximal ideal I (Mathlib `exists_max_ideal_of_mem_nonunits`), and R/I is a field in which 2 ≠ 0. If a ≡ 1 modulo I, then (a − 1)^(j−i) ≡ 0, u ≡ −1 and a − u ≡ 2, whose product −2 is not 0 in R/I. Otherwise a − 1 is invertible modulo I, so the factor (a − 1)^i cancels, (a − 1)^(j−i) ≡ 1, u ≡ 1 and a − u ≡ a − 1 ≢ 0. Either way u(a − u) ∉ I, a contradiction; so u and a − u are units, with sum a.
- (a′) Let m_1, …, m_r be the maximal ideals. Each residue field R/m_l has at least three elements, so it contains an element u_l outside {0, a mod m_l}. Distinct maximal ideals are comaximal (Mathlib `Ideal.IsMaximal.coprime_of_ne`, `Ideal.isCoprime_iff_sup_eq`), so the Chinese remainder theorem (Mathlib `Ideal.quotientInfToPiQuotient_surj`) gives u ∈ R with u ≡ u_l modulo m_l for every l. Then u and a − u lie in no maximal ideal, so both are units (Mathlib `exists_max_ideal_of_mem_nonunits`). If R has no maximal ideal, R = 0 and a = 0 + 0 with 0 a unit.
- (b) Lift a to x ∈ O_K with coordinates c_τ in the basis (b_τ) of the kit, write c_τ = N·q_τ + r_τ with 0 ≤ r_τ < N, and put b = x − N·Σ_τ q_τ·b_τ: it has class a and coordinates r_τ, so |σ(b)| ≤ n_K·e^(C₀)·N for every σ (RestrictionSpacesOfStations §1.4(a)), and logHouse(b) ≤ log(n_K·e^(C₀)·N), this bound being ≥ 0 (RestrictionSpacesOfStations §1.1(a)). The last claim is the definition of the congruence.
- (c) (b) with N = p^(i+j) and a the class of x gives a; then x − a ∈ p^(i+j)·O_K, so x − a = p^i·(p^j·b) with b ∈ O_K.

Classification: (a), (a′) and (b) are elementary; (a′) is the commutative case of the criterion of Vas90 (Introduction, p. 158), and (b) is an integral basis with bounded coordinate changes (RestrictionSpacesOfStations §1.4). Locator: OAI26lib RC/SQ/Units.lean (two_units, Trunc, finite_trunc, trunc_lift, Agrees, agrees_quo) and ER/Rebase/SplitKit.lean (trunc_entry); the formal library has no counterpart of (a′).

*Needs:* RestrictionSpacesOfStations §§1.1 and 1.4; Mathlib `Finite.exists_ne_map_eq_of_infinite`, `exists_max_ideal_of_mem_nonunits`, `isArtinian_of_finite`, `Ideal.IsMaximal.coprime_of_ne`, `Ideal.isCoprime_iff_sup_eq`, `Ideal.quotientInfToPiQuotient_surj` and `Ideal.finiteQuotientOfFreeOfNeBot`.

*Status:* T1.

**Checks.**
- *An odd modulus.* In ℤ/45, 2 is a unit; for a = 1 the route has a − 1 = 0, (a − 1)^1 = (a − 1)^2, u = −1 and a − u = 2, two units with sum 1; the route's u and a − u are units for each of the 45 residues a (computed).
- *Two must be a unit in (a).* In ℤ/4 the units are 1 and 3, with sums 0 and 2, so 1 is not a sum of two units. Among the rings ℤ/N with N < 80, every element is a sum of two units exactly when N is odd (computed).
- *(a′) reaches beyond (a).* In 𝔽₄ = 𝔽₂(ω), 2 = 0, so (a) does not apply, while 0 = 1 + 1, 1 = ω + ω² and ω = 1 + ω², as (a′) says: the one residue field has four elements. In ℤ/3 × ℤ/5 × ℤ/9 every element is a sum of two units (computed), as both (a) and (a′) say.
- *Finitely many maximal ideals are needed in (a′).* In 𝔽₃[X] every residue field has at least three elements, but the units are the nonzero constants, so X is not a sum of two units.
- *The residue field 𝔽₂ is excluded.* In 𝔽₂ the only unit is 1 and 1 + 1 = 0, so 1 is not a sum of two units.
- *The finite quotient needs a domain.* ℤ × ℤ is free of rank 2 over ℤ and its ideal ℤ × 0 is nonzero, yet the quotient is ℤ, which is infinite; the first claim of (b) uses that O_K is a domain.
- *A computed lift.* For K = ℚ with the kit (1) of cost 0 (RestrictionSpacesOfStations §1.4, Checks) and N = 10, the class of 37 lifts to b = 7, and logHouse(7) = log 7 ≤ log 1 + 0 + log 10.

### 1.5 Peeling a branch family

Let z be station parameters, p an internal prime and e ∈ ℕˢ. Put fieldCost = log dg + kitCost, peelCost(p, e) = (log |L|ₕ + fieldCost + (n + e)·log p)/n, and liftPow(p, e, A) = vert(powMat(p, e))·A for branch families A. Peels(p, e, A, A′) means: A′ = liftPow(p, e, F) for some F with OkB F, and A = C + liftPow(p, n, A′) for some C with OkB C and htB C ≤ peelCost(p, e).

**Statement.**

(a) OkB A gives OkB liftPow(p, e, A). For OkB A there is A′ with Peels(p, e, A, A′). For OkB A there is an internal sequence f : ℕˢ → branch families with f(0) = A and Peels(p, e, f(i), f(i + 1)) for every i.

(b) For rooted z, p in the menu, load(e) d-moderate, OkB A and htB A ≤ peelCost(p, e): CheapB A.

*Route (T1).*
- (a) OK matrices are closed under products (RestrictionSpacesOfStationsPartII §1.2(c)). Peeling: apply 1.4(c), transferred (HyperfiniteLengthCategories §2.5) to the internal station field and its internal kit, to every entry of every A_σ, with exponents n and e: A_σ = C_σ + p^n·p^e·F_σ entrywise, every entry of C having home at most c₀ = log dg + kitCost + (n + e)·log p. So every row sum Σ_j |τ((C_σ)_ij)| is at most |L|ₕ·e^(c₀), rowHt(C_σ) ≤ log |L|ₕ + c₀, and htB C = max_σ rowHt(C_σ)/n ≤ peelCost(p, e) (RestrictionSpacesOfStations §1.1(a); RestrictionSpacesOfStationsPartII §1.2(b)). The sequence: transfer of recursion with a choice of A′ at each step, dependent choice on the internal type of OkB families.
- (b) 0 ≤ priceB A ≤ htB A ≤ peelCost(p, e) (RestrictionSpacesOfStationsPartII §1.2(c)), and

      peelCost(p, e) = log |L|ₕ/n + (log dg + kitCost)/n + log p + load(e)·log p,

  a sum of four terms ≥ 0 (|L|ₕ ≥ 1, dg ≥ 1, kitCost ≥ 0 and n > 0: RestrictionSpacesOfStations §§1.5(a) and 1.7(c)), each moderate at d: log |L|ₕ/n < 1, as log |L|ₕ ≺_v(EjS_54) n (RestrictionSpacesOfStationsPartIII §2.12(b)(10); HyperfiniteLengthCategoriesPartII §1.1(b)); (log dg + kitCost)/n ≤ log dg + kitCost (n ≥ 1), which is moderate at u by the fits (RestrictionSpacesOfStations §1.7(d)) and so at d (u < d, RestrictionSpacesOfStationsPartII §1.1(b)); log p is moderate at u (RestrictionSpacesOfStations §1.7(c)); load(e) is moderate at d by hypothesis, and so is its product with log p. Hence priceB A is moderate at d, which is CheapB A (RestrictionSpacesOfStationsPartII §1.2(b)).

Locator: OAI26lib ER/Rebase/SplitKit.lean (fieldCost, peelCost, liftPow, ok_liftPow, Peels, peel_step, peel_chain, cheap_peel).

*Needs:* §1.4; RestrictionSpacesOfStations §§1.1, 1.5 and 1.7; RestrictionSpacesOfStationsPartII §§1.1 and 1.2; RestrictionSpacesOfStationsPartIII §2.12; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategoriesPartII 1.1.

*Status:* definitions; T1.

**Checks.**
- *The zero family peels to itself.* C = 0 and F = 0 give Peels(p, e, 0, 0), since htB 0 = 0 ≤ peelCost(p, e), every term of peelCost(p, e) being ≥ 0; a cost allowed to be negative would make the zero family unpeelable.

### 1.6 Winding down; the global branch action

**Statement.**

(a) For subobjects V ≤ W ⊔ U of an object Y: D(V, U) ≤ D(W, U).

(b) *Winding down.* Let k ∈ ℕˢ be G-moderate, U ≤ X and V ≤ Y subobjects, g : Y → Y a map with g(V) ≤ V, φ : ℕˢ → End(Y) legal with φ(0) = id, φ(i + 1) = φ(i)∘g and φ(k) = 0, and f : ℕˢ → (maps X → Y) legal such that for every i some t : X → Y with t(U) ≤ V has f(i) = t + g∘f(i + 1). Then f(0)(U) ≤ V.

(c) Standing data. The *global branch action* of a branch family A is branch₂(s, p, A) = fly₂(s, p, atPrime(p, A)). For OkB A with FliesB(s, p, canon, canon, A): branch₂(s, p, A)(K₂(U)) ≤ K₂(U). For OK A ∈ mat: ver₂(s, p, A)(K₂(U)) ≤ K₂(U).

*Route (T1).*
- (a) D(V, U) ≤ D(W ⊔ U, U) = D(W, U) (HyperfiniteLengthCategoriesPartIII §2.8(a)–(b), for subobjects by HyperfiniteLengthCategoriesPartIII §3.14(b)).
- (b) First, φ(i)(V) ≤ V for moderate i: the family i ↦ D(φ(i)(V), V) is legal, vanishes at 0 and does not increase, as φ(i + 1)(V) = φ(i)(g(V)) ≤ φ(i)(V); HyperfiniteLengthCategoriesPartII §4.13(e) on [0, i] gives D(φ(i)(V), V) = 0. Next, for i < k and x ∈ U, φ(i)(f(i)(x)) = φ(i)(t(x)) + φ(i + 1)(f(i + 1)(x)) with φ(i)(t(x)) ∈ V, so φ(i)f(i)(U) ≤ φ(i + 1)f(i + 1)(U) ⊔ V and (a) gives D(φ(i)f(i)(U), V) ≤ D(φ(i + 1)f(i + 1)(U), V). HyperfiniteLengthCategoriesPartII §4.13(e) on [0, k] gives D(f(0)(U), V) ≤ D(φ(k)f(k)(U), V) = D(⊥, V) = 0.
- (c) Take k from 1.3(d) and, by 1.5(a), a peeling sequence (A_i) with exponent e = sepBill(s, p) and A_0 = A. *Each A_i flies.* For i ≥ 1, A_i = vert(powMat(p, sepBill(s, p)))·F with OkB F, and atPrime(p, A_i) = vertical(p, powMat(p, sepBill(s, p)))·atPrime(p, F) flies from canon to canon by 1.3(a), since OkB F gives OkLocal(atPrime(p, F)) (RestrictionSpacesOfStationsPartIII §1.2(a)); FliesB(A_0) is the hypothesis. Apply (b) with this k, X = Y = Y₂(s, p), U = V = K₂(U), g = wind₂(s, p, n), φ(i) = wind₂(s, p, i·n) (1.3(b), (d)) and f(i) = branch₂(s, p, A_i). The map g keeps K₂(U) by RestrictionToSynchronizedIntervalsPartV §2.9(d), powMat(p, n) being OK with ht ≤ fare(p, n) = log p (RestrictionSpacesOfStationsPartII §1.2(c)), which is moderate at u. *The digit.* A_i = C + vert(powMat(p, n))·A_(i+1) with OkB C and htB C ≤ peelCost(p, sepBill(s, p)). C = A_i − vert(powMat(p, n))·A_(i+1) flies, by FliesB(A_i), FliesV(s, p, canon, canon, powMat(p, n)), FliesB(A_(i+1)) and closure under products, sums and negatives (RestrictionSpacesOfStationsPartIII §1.6(a), (c)). C is CheapB by 1.5(b), load(sepBill(s, p)) being d-moderate: by RestrictionSpacesOfStationsPartIII §1.6(d), load(sepBill(s, p)) = fare(p, sepBill(s, p))/log p ≤ 2(s.t + 1/n)(diff(p)/log p + 1), where s.t is moderate at d (s live, RestrictionSpacesOfStationsPartII §1.1(c)), diff(p) ≤ rd is moderate at u (RestrictionSpacesOfStationsPartIII §1.2(d)) and log p ≥ 1/2 (RestrictionSpacesOfStations §1.5(b)). So t = branch₂(s, p, C) keeps K₂(U) by 1.1(d), and AirPage (3)–(4) give branch₂(s, p, A_i) = t + wind₂(s, p, n)∘branch₂(s, p, A_(i+1)). Then (b) gives branch₂(s, p, A)(K₂(U)) ≤ K₂(U). For OK A: ver₂(s, p, A) = branch₂(s, p, vert A) by 1.3(b), OkB(vert A) holds (RestrictionSpacesOfStationsPartII §1.2(c)), and FliesB(s, p, canon, canon, vert A), which is FliesV(s, p, canon, canon, A), follows from IntegralAt(p, A) (RestrictionSpacesOfStationsPartIII §1.6(a)).

Locator: OAI26lib ER/Rebase/Global.lean (leak_pad, winddown, branch₂, Sync.branch₂, Sync.ver₂). RestrictionToSynchronizedIntervalsPartV §2.9(d) states the stability under ver₂(s, p, A) for OK A of height moderate at d; (c) drops the bound on the height.

*Needs:* §§1.1, 1.3 and 1.5; RestrictionSpacesOfStations §1.5; RestrictionSpacesOfStationsPartII §§1.1, 1.2, 3.10 and 5.19; RestrictionSpacesOfStationsPartIII §§1.2, 1.6, 2.10 and 2.12; HyperfiniteLengthCategoriesPartII 4.13; HyperfiniteLengthCategoriesPartIII 2.8, HyperfiniteLengthCategoriesPartIII 2.22 and HyperfiniteLengthCategoriesPartIII 3.14; RestrictionToSynchronizedIntervalsPartV §2.9.

*Status:* definition; T1.

**Checks.**
- *Winding down needs g(V) ≤ V.* In finite-dimensional vector spaces (HyperfiniteLengthCategoriesPartIII §2.22(c)), with ℕ in place of ℕˢ: that model has no hypernaturals and no legal families, so this tests the algebra of (b) and is not an instance of it. Take X = K, Y = K² with basis e₁, e₂, U = X, V = K·e₁, g(e₁) = e₂ and g(e₂) = 0, so φ(i) = g^i has φ(2) = 0 at k = 2; let f(1) map 1 to e₁, f(0) = g∘f(1) and f(i) = 0 for i ≥ 2. Every f(i) is t + g∘f(i + 1) with t(U) ≤ V (t = f(1) at i = 1, t = 0 otherwise), yet f(0)(U) = K·e₂ ⊄ V; here g(V) = K·e₂ ⊄ V. When g(V) ≤ V, f(0) = t₀ + g∘t₁ + … + g^(k−1)∘t_(k−1) maps U into V.

### 1.7 Counting maps

Rooted z. For every slot s, internal prime p, mode m and internal predicate f on the embeddings at p, Flies(s, p, m, m, mask(f)); and for i ∈ ℕˢ, Flies(s, p, canon, canon, vertical(p, natMat(i))). The *counting map* is count₂(s, p, i) = fly₂(s, p, vertical(p, natMat(i))) : Y₂(s, p) → Y₂(s, p), legal.

**Statement.** In (a) and (b) the standing data hold.

(a) count₂(s, p, 1) = id and count₂(s, p, i + j) = count₂(s, p, i) + count₂(s, p, j); for G-moderate i, count₂(s, p, i)(W) ≤ W for every subobject W of Y₂(s, p).

(b) For G-moderate i > 0, count₂(s, p, i) is injective; for distinct G-moderate i, j ∈ ℕˢ, count₂(s, p, i) − count₂(s, p, j) is injective.

*Route (T1).* mask(f) is OkLocal (its entries are 0 and 1) and coherent (it depends on the embedding only), so FlightPage (8) applies; natMat(i) is OK (RestrictionSpacesOfStationsPartII §1.2(c)), so FliesV holds for it (RestrictionSpacesOfStationsPartIII §1.6(a)).
- (a) natMat(1) = 1 and AirPage (2); natMat is additive and AirPage (3); so count₂(s, p, 0) = 0. The family k ↦ D(count₂(s, p, k)(W), W) is legal and count₂(s, p, k + 1)(W) ≤ count₂(s, p, k)(W) ⊔ W, so 1.6(a) and HyperfiniteLengthCategoriesPartII §4.13(e) give D(count₂(s, p, i)(W), W) ≤ D(count₂(s, p, 0)(W), W) = 0.
- (b) logSize(i) = log i/n ≤ i/n is tiny at v(sharp), as i is at most a standard power of v(G) = v(sharp) and n exceeds every standard power of v(sharp) (RestrictionSpacesOfStationsPartIII §2.12(b)(6), (8) and (9)); since ht(natMat(i)) ≤ logSize(i) (RestrictionSpacesOfStationsPartII §1.2(c)) and floorWide is wide (RestrictionSpacesOfStationsPartII §1.1), Pass(floorWide, floorWide, natMat(i)) holds. RestrictionSpacesOfStationsPartIII §1.3(e) makes vx and then vy₂(p, floorWide, floorWide, natMat(i)) injective, hence bijective (HyperfiniteLengthCategoriesPartIII §3.13(a)); ey₂(s, p, floorWide) is onto (TrayPage (2)) and ey₂∘vy₂ = ver₂(s, p, natMat(i))∘ey₂ (TrayPage (9)), with ver₂(s, p, natMat(i)) = count₂(s, p, i) (1.3(b)); so count₂(s, p, i) is onto an object of its own dimension, hence bijective. Differences: count₂(s, p, i) − count₂(s, p, j) = ±count₂(s, p, |i − j|) by (a).

Locator: OAI26lib ER/Rebase/Count.lean (flies_mask, count₂, flies_nat, count₂_one, count₂_add, count₂_stable, count₂_inj, count₂_sub_inj).

*Needs:* §§1.3 and 1.6; RestrictionSpacesOfStationsPartII §§1.1, 1.2, 3.10, 3.12 and 5.19; RestrictionSpacesOfStationsPartIII §§1.3, 1.6 and 2.12; HyperfiniteLengthCategoriesPartII 4.13; HyperfiniteLengthCategoriesPartIII 3.13.

*Status:* definition; T1.

**Checks.**
- *Moderation is needed in (b).* natMat(p^e) = powMat(p, e) for e ∈ ℕˢ (RestrictionSpacesOfStationsPartII §1.2(c)), so count₂(s, p, p^e) = wind₂(s, p, e) by 1.3(b); for the k of 1.3(d), count₂(s, p, p^(k·n)) = wind₂(s, p, k·n) = 0, which is not injective when Y₂(s, p) ≠ ⊥. The integer p^(k·n) is not G-moderate, its logarithm k·n·log p exceeding every standard power of v(G).

### 1.8 Interpolation trees and the tree bound

**Statement.**

(a) Let λ, κ ∈ ℕ. Card(λ, κ) is the set of nodes (d, c) with d ≤ λ and c < κ^d, the node (d, c) having level d. Let X be an additive commutative group with a predicate ok closed under x − y and x + k·y (k ∈ ℕ), W a finite nonempty set with |W| ≤ 2^λ, and g : W → X with ok values. There is f : Card(λ, κ) → (W → X) with f(i₀) = g for some node i₀ such that every node i satisfies one of: f(i) is constant with an ok value; or there are b, m : W → X with ok values, f(i)(w) ∈ {b(w), b(w) + m(w)} for every w, and j : [κ] → Card(λ, κ) with level(j(t)) = level(i) + 1 and f(j(t)) = b + t·m for every t.

(b) For station parameters z, an internal prime p, λ, κ ∈ ℕˢ with |embeddings at p|ₕ ≤ 2^λ, and a local family g at p with OkB(g(v)) for every embedding v (written OKs g; it gives OkLocal g): there is an internal f : Leaf(λ, κ) → local families at p, Leaf(λ, κ) being the internal Card(λ, κ), with f(i₀) = g for some i₀, such that for every node i either f(i) = atPrime(p, x) with OkB x, or f(i) = g₀ + mask(σ)·g₁ with OKs g₀, OKs g₁ and σ an internal predicate on the embeddings, together with an internal j : [κ] → Leaf(λ, κ) with level(j(t)) = level(i) + 1 and f(j(t)) = g₀ + vertical(p, natMat(t))·g₁. For κ > 0, |Leaf(λ, κ)|ₕ ≤ (λ + 1)·κ^λ.

(c) *Tree bound.* Let I be testable, J small at G, and ω, f : I → R_G legal with 0 < ω(i) and ω(i) + 1 < res|J|ₕ, such that for every i either f(i) ≤ 0 or some internal c : J → I has ω(c(t)) = ω(i) + 1 for all t and (res|J|ₕ − 1)·f(i) ≤ Σ_t f(c(t)). Then f ≤ 0.

(d) treeDepth = SlackN_4, fanOut = SlackN_3, Nodes = Leaf(treeDepth, fanOut) and Fork = [fanOut]. Then fanOut > 0, Nodes is testable and 0 ≤ level ≤ SlackN_4. For rooted z: |embeddings at p|ₕ ≤ 2^treeDepth, fanOut is G-moderate and Fork is G-small; and a legal f : Nodes → R_G such that every node i has f(i) ≤ 0 or an internal c : Fork → Nodes raising the level by 1 with (res|Fork|ₕ − 1)·f(i) ≤ Σ_t f(c(t)) satisfies f ≤ 0.

*Route.*
- (a) T1. Number W by a bijection ix : W → [|W|]; put root(i) = g(ix⁻¹(i)) for i < |W| and root(i) = 0 for |W| ≤ i < 2^λ (0 is ok, being x − x); treeTable(0, c, i) = root(i) and treeTable(d + 1, c, i) = x + (c mod κ)·(treeTable(d, ⌊c/κ⌋, 2i + 1) − x) with x = treeTable(d, ⌊c/κ⌋, 2i), ok by induction; f(d, c)(w) = treeTable(d, c, ⌊ix(w)/2^d⌋), so f(0, 0) = g. For d < λ, with k(w) = ⌊ix(w)/2^(d+1)⌋: b(w) = treeTable(d, c, 2k(w)), m(w) = treeTable(d, c, 2k(w) + 1) − b(w), ⌊ix(w)/2^d⌋ ∈ {2k(w), 2k(w) + 1}, and j(t) = (d + 1, t + κ·c), as ⌊(t + κc)/κ⌋ = c and (t + κc) mod κ = t. At d = λ, ix(w) < 2^λ and f(λ, c) is the constant treeTable(λ, c, 0).
- (b) T1. Transfer (HyperfiniteLengthCategories §2.5) of (a) with W the embeddings at p, X the branch families and ok the integrality of all entries; σ(w) holds when f(i)(w) ≠ g₀(w); integral entries lie in the closed unit ball at every embedding, which gives OkLocal; and Σ_(d≤λ) κ^d ≤ (λ + 1)·κ^λ for κ ≥ 1.
- (c) T1. If f(x) > 0 for some x, let i maximise ω·f (HyperfiniteLengthCategoriesPartII §3.8(e)); then f(i) > 0. With N = res|J|ₕ and c from the step, (ω(i) + 1)(N − 1)f(i) ≤ Σ_t ω(c(t))f(c(t)) ≤ N·ω(i)f(i) (residue sums, HyperfiniteLengthCategoriesPartII §4.12), so N ≤ ω(i) + 1, a contradiction.
- (d) T1 (SlackN_i is the hypernatural with value Slack_i). fanOut = Slack_3 > 0 and 0 ≤ level ≤ treeDepth (HyperfiniteLengthCategoriesPartII §5.14(d); (a)). *Testability:* |Nodes|ₕ ≤ (Slack_4 + 1)·Slack_3^(Slack_4) by (b), and Slack_3^(Slack_4) = exp(Slack_4·log Slack_3) < exp(Slack_3²) < exp(Slack_2) = Cloud_2, as Slack_4 < Slack_3, log Slack_3 < Slack_3 and Slack_3² < Slack_2 (1 ≺_(Slack_4) Slack_3 and 1 ≺_(Slack_3) Slack_2: HyperfiniteLengthCategoriesPartII §§1.1(a) and 5.14(d)); Slack_4 + 1 < Cloud_2, so |Nodes|ₕ < Cloud_2² < H, Cloud_2 being below the horizon (HyperfiniteLengthCategoriesPartII §§1.2(a) and 5.14(d)), and Nodes is testable (HyperfiniteLengthCategoriesPartII §1.2(e)). *Room:* the station field has dg embeddings into ℂ_p (Mathlib `NumberField.Embeddings.card`, transferred; ℂ_p is algebraically closed of characteristic 0); log dg is moderate at u (the fits, RestrictionSpacesOfStations §1.7(d)), so log dg < bar (1 ≺_v(u) bar, RestrictionSpacesOfStations §1.7(c)); bar ≤ Slack_600000000^j for a standard j (RestrictionSpacesOfStationsPartIII §2.12(a) and (b)(1); v(SlackS_i) is equivalent to Slack_i, HyperfiniteLengthCategoriesPartII §1.2(b)) and Slack_600000000^(j+1) < Slack_4 (HyperfiniteLengthCategoriesPartII §5.14(d)), so log dg < Slack_4/2 ≤ treeDepth·log 2 (log 2 ≥ 1/2, HyperfiniteLengthCategoriesPartII §5.14(a)) and dg ≤ 2^treeDepth. *Moderation:* G = EjS_17 (RestrictionSpacesOfStationsPartIII §2.12(b)(5)) and Slack_3 ≤ Slack_0 = Q_K = Ej_0 ≤ Ej_17 (HyperfiniteLengthCategoriesPartII §5.14(d)–(e)), so fanOut is G-moderate and Fork = [fanOut] is G-small (HyperfiniteLengthCategoriesPartII §2.7(d)). *The bound of (c):* ω = res(level) + 1 > 0, and ω(i) + 1 = res(level(i) + 2) ≤ res(Slack_4 + 2) < res(Slack_3) = res|Fork|ₕ, since Slack_3 − Slack_4 − 2 ≥ 1 (Slack_3 > Slack_4²) is moderate and not tiny (HyperfiniteLengthCategoriesPartII §2.6); then (c) with I = Nodes and J = Fork.

Classification: (a) is interpolation along a binary tree of affine pencils, and (c) a maximum principle on a graded tree; both are elementary. Locator: OAI26lib ER/Rebase/Arbor.lean (Card, table, grow, Leaf, level, size_leaf, OKs, OKs.okLocal, Params.grow) and ER/Rebase/TreeZero.lean (tree_zero, depth, degree, Nodes, Fork, degree_pos, room, modest, small, level_bounds, Arbor.zero).

*Needs:* RestrictionSpacesOfStations §§1.5 and 1.7; RestrictionSpacesOfStationsPartII §1.2; RestrictionSpacesOfStationsPartIII §2.12; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 1.2, HyperfiniteLengthCategoriesPartII 2.6, HyperfiniteLengthCategoriesPartII 2.7, HyperfiniteLengthCategoriesPartII 3.8, HyperfiniteLengthCategoriesPartII 4.12 and HyperfiniteLengthCategoriesPartII 5.14; Mathlib `NumberField.Embeddings.card`.

*Status:* definitions; (a)–(d) T1.

**Checks.**
- *A two-point tree.* W = {w₁, w₂} with ix(w₁) = 0 and ix(w₂) = 1, λ = 1, κ = 2 and g = (x₁, x₂): the root (0, 0) has b = (x₁, x₁), m = (x₂ − x₁, x₂ − x₁) and σ the indicator of w₂, and its children (1, 0) and (1, 1) are the constants x₁ and x₁ + 1·(x₂ − x₁) = x₂. The route's tree was checked node by node for every λ ≤ 3, every |W| ≤ 2^λ and κ ≤ 3, with random integer data.
- *Node count.* Card(2, 3) has 1 + 3 + 9 = 13 nodes, at most (2 + 1)·3² = 27.
- *A lower bound on |J| is needed in (c).* For I = {i₀, i₁} with ω(i₀) = 1 and ω(i₁) = 2, J = [1] (so res|J|ₕ = 1, below ω(i₀) + 1), f(i₀) = 1 with c(0) = i₁, and f(i₁) = 0: the step at i₀ reads 0·1 ≤ 0 and f(i₁) ≤ 0, yet f(i₀) > 0.

### 1.9 Cleared actions; approximation at p

For a local family a at p, the *cleared action* is cleared(s, p, a) = fly₂(s, p, vertical(p, powMat(p, sepBill(s, p)))·a) : Y₂(s, p) → Y₂(s, p), legal.

**Statement.**

(a) Standing data. For OkLocal a and a′ and Flies(s, p, canon, canon, c): cleared(s, p, a + c·a′) = cleared(s, p, a) + fly₂(s, p, c)∘cleared(s, p, a′).

(b) Standing data. For OkB a: cleared(s, p, atPrime(p, a))(K₂(U)) ≤ K₂(U). For OKs g: cleared(s, p, g)(K₂(U)) ≤ K₂(U).

(c) For a number field K, a prime p, an embedding v : K → ℂ_p, x ∈ K with |v(x)| ≤ 1 and e ∈ ℕ: x = y + p^e·z with y ∈ O_K and |v(z)| ≤ 1. For station parameters z, OkLocal a and e ∈ ℕˢ: a = a₀ + vertical(p, powMat(p, e))·a₁ with OKs a₀ and OkLocal a₁.

(d) Standing data. For OkLocal g: cleared(s, p, g)(K₂(U)) ≤ K₂(U).

*Route (T1).*
- (a) vertical(p, powMat(p, e)) commutes with every local family at p (RestrictionSpacesOfStationsPartIII §1.2(a)); then AirPage (3)–(4), with 1.3(a) for a and a′ and FlightPage (4) for the product.
- (b) First: cleared(s, p, atPrime(p, a)) = branch₂(s, p, vert(powMat(p, sepBill(s, p)))·a), whose family is OkB and flies from canon to canon (1.3(a)); then 1.6(c). Second: 1.8(b) with λ = treeDepth and κ = fanOut (1.8(d)) gives a tree f with f(i₀) = g. Put F(j) = D(cleared(s, p, f(j))(K₂(U)), K₂(U)), a legal family; 1.8(d) gives F ≤ 0, so F(i₀) = 0, which is cleared(s, p, g)(K₂(U)) ≤ K₂(U) (HyperfiniteLengthCategoriesPartIII §3.9(c)), once every node satisfies the step. At f(j) = atPrime(p, x), F(j) = 0 by the first claim. At f(j) = g₀ + mask(σ)·g₁, with children g₀ + vertical(p, natMat(t))·g₁: by (a), mask(σ) and natMat(t) flying (1.7), cleared(s, p, f(j)) = Φ₀ + fly₂(s, p, mask σ)∘Φ₁ and cleared(s, p, f(c(t))) = Φ₀ + count₂(s, p, t)∘Φ₁, with Φ₀ = cleared(s, p, g₀) and Φ₁ = cleared(s, p, g₁). RestrictionToSynchronizedIntervalsPartIII §1.2(d) with S = X = K₂(U), over I = Fork, for the pencil P_t = Φ₀ + count₂(s, p, t)∘Φ₁ (count₂(s, p, t) keeps every subobject and the differences are injective, 1.7, t < fanOut being G-moderate), with its z = fly₂(s, p, mask σ) and n = 0 (fly₂(s, p, mask σ) keeps every subobject, AirPage (6)), gives (res|Fork|ₕ − 1)·F(j) ≤ Σ_t F(c(t)).
- (c) PressureLawsAndTaggedPacketsPartIII §3.6(c), second sentence, with every radius equal to |p^e| = p^(−e): some y ∈ O_K has |v(y) − v(x)| < p^(−e); put z = (x − y)/p^e. The family form follows by transfer (HyperfiniteLengthCategories §2.5), entry by entry at the embeddings v∘σ.
- (d) 1.3(d) gives k with wind₂(s, p, k·n) = 0; (c) at e = k·n gives g = a₀ + vertical(p, powMat(p, k·n))·a₁, and by (a) and 1.3(b), cleared(s, p, g) = cleared(s, p, a₀) + wind₂(s, p, k·n)∘cleared(s, p, a₁) = cleared(s, p, a₀); then (b).

Classification: (c) is the integral form of weak approximation, cited at PressureLawsAndTaggedPacketsPartIII §3.6(c) with the specialisation written above. Locator: OAI26lib ER/Rebase/Worlds.lean (cleared, cleared_line, Sync.cleared_branch, Sync.cleared_worlds) and ER/Rebase/Approx.lean (approximate_digit, Params.approximate, Sync.cleared).

*Needs:* §§1.3, 1.6, 1.7 and 1.8; RestrictionSpacesOfStationsPartII §§3.10 and 5.19; RestrictionSpacesOfStationsPartIII §§1.2, 1.6, 2.10 and 2.12; PressureLawsAndTaggedPacketsPartIII §3.6; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategoriesPartIII 3.9; RestrictionToSynchronizedIntervalsPartIII §1.2.

*Status:* definition; T1.

**Checks.**
- *A 3-adic approximation.* K = ℚ, p = 3, v the inclusion, x = 1/2 (|1/2|_3 = 1) and e = 1: x = 2 + 3·(−1/2) with |−1/2|_3 = 1, as (c) asks. Rounding x in the real sense does not work: 1/2 = 1 + 3·(−1/6) with |−1/6|_3 = 3 > 1.

### 1.10 Flight calculus on hot slots

Let z be plates (plain or not) with HotPage, s live, p in the menu and m, m′, m″ valid modes; FlightPage where said.

**Statement.**

(a) changeY(s, p, m, m) = id. Sub(s, p, m′, m″) and Flies(s, p, m, m′, A) give changeY(s, p, m′, m″)∘fly(s, p, m, m′, A) = fly(s, p, m, m″, A); Flies(s, p, m′, m″, A) and Sub(s, p, m, m′) give fly(s, p, m′, m″, A)∘changeY(s, p, m, m′) = fly(s, p, m, m″, A); hence Sub(s, p, m, m′) and Sub(s, p, m′, m″) give changeY(s, p, m′, m″)∘changeY(s, p, m, m′) = changeY(s, p, m, m″). With FlightPage: fly(s, p, m, m′, 0) = 0, and Flies(s, p, m, m′, A) gives fly(s, p, m, m′, −A) = −fly(s, p, m, m′, A).

(b) brY(s, p, m, m, 1) = verY(s, p, m, m, 1) = id. Under FliesB (respectively FliesV), brY (respectively verY) is additive, multiplicative from m to m′ to m″, and commutes with radY(s, p, ·)(a) and with resY(s, t, p, ·) for t ≤ s; with FlightPage it vanishes at 0 and is odd.

(c) With FlightPage and e, e′ ∈ ℕˢ: powY(s, p, m′, e)∘fly(s, p, m, m′, A) = fly(s, p, m, m′, A)∘powY(s, p, m, e) for Flies(s, p, m, m′, A); powY commutes with radY and with resY; powY(s, p, m, 0) = id; and powY(s, p, m, e + e′) = powY(s, p, m, e)∘powY(s, p, m, e′).

(d) With FlightPage: verY(s, p, m, twist(m, e), powMat(p, e)) is bijective for e ∈ ℤˢ with twist(m, e) valid; Sub(s, p, twist(m, e), m) for e ∈ ℕˢ, for every s, p and m; for e ∈ ℕˢ with twist(m, e) valid, range powY(s, p, m, e) = range changeY(s, p, twist(m, e), m); and if load(e) is d-moderate, dim range powY(s, p, m, e) = unit·(B·res μ_s − res(fare(p, e)·ν_s)).

*Route (T1).* (a)–(c): HotPage (12)–(16), FlightPage (1)–(4) and (9), and RestrictionSpacesOfStationsPartIII §1.6(a), with atPrime and vertical additive and multiplicative and powMat(p, e) central (RestrictionSpacesOfStationsPartIII §1.2(a)), changeY being fly(·, 1) (RestrictionSpacesOfStationsPartII §2.7); fly(s, p, m, m′, 0) = 0 from fly(0) = fly(0 + 0). (d): verY(s, p, twist(m, e), m, powMat(p, −e)) is a two-sided inverse, by FliesV in both directions (FlightPage (9) and RestrictionSpacesOfStationsPartIII §1.6(b)), HotPage (14) and (12), and powMat(p, e)·powMat(p, −e) = 1 (RestrictionSpacesOfStationsPartII §1.2(c)). Sub: FlightPage (10). Range: powY(s, p, m, e) = changeY(s, p, twist(m, e), m)∘verY(s, p, m, twist(m, e), powMat(p, e)) by (a), the second factor being onto. Dimension: HotPage (23) for Sub(s, p, twist(m, e), m), with HotPage (22), cost(s, p, twist(m, e)) = cost(s, p, m) − unit·res(fare(p, e)·ν_s), twist(m, e) being valid (RestrictionSpacesOfStationsPartII §1.6(b)).

Locator: OAI26lib RC/Rectangle/Fly.lean (changeY_self, changeY_fly, fly_changeY, changeY_comp, fly_zero, fly_neg, the laws of brY and verY, powY_fly, radY_powY, resY_powY, powY_zero, powY_add, verY_twist, sub_twist, range_powY, dim_powY). The first clause of (a) is HotPage (12) read through the definition of changeY.

*Needs:* RestrictionSpacesOfStationsPartII §§1.2, 1.6, 2.7, 3.10 and 3.11; RestrictionSpacesOfStationsPartIII §§1.2 and 1.6.

*Status:* T1.

**Checks.**
- *The identity power.* At e = 0, powY(s, p, m, 0) = id, twist(m, 0) = m and range changeY(s, p, m, m) = Y(s, p, m), of dimension B·unit·res μ_s (HotPage (1)), which is the formula of (d) at fare(p, 0) = 0.
- *The sign in (d).* For e with res(fare(p, e)·ν_s) > 0 and unit > 0, the range has dimension below dim Y(s, p, m) = B·unit·res μ_s; with + in place of − the formula would exceed the dimension of the target of powY.

### 1.11 The sky; local covariance of the slot bindings

For live s, p in the menu and valid modes m, m′, liftBill(s, p, m, m′) = sepBill(s, p) + gapBill(s, p, m′, m) ∈ ℕˢ. For rooted z and s, p as in the standing data, a local family a at p is in the *sky*, Sky(s, p, a), if Flies(s, p, canon, canon, a) and fly₂(s, p, a)(K₂(U)) ≤ K₂(U) for every U with Sync(z, U).

**Statement.** Seat(liftBill(s, p, m, m′)) for live s, p in the menu and valid m, m′.

(a) OkLocal a gives Sky(s, p, vertical(p, powMat(p, sepBill(s, p)))·a); Sky(s, p, vertical(p, powMat(p, e))) for e ∈ ℕˢ; Sky(s, p, a) and t ≤ s give Sky(t, p, a); and Flies(s, p, m, m′, a) gives Sky(s, p, vertical(p, powMat(p, liftBill(s, p, m, m′)))·a).

(b) With Sync(z, U), valid m and m′, Flies(s, p, m, m′, a) and Sky(s, p, a): fly(s, p, m, m′, a)(K_m(U)) ≤ K_m′(U).

(c) With Sync(z, U) and valid m and twist(m, e) (e ∈ ℕˢ): verY(s, p, m, twist(m, e), powMat(p, e))(K_m(U)) = K_twist(m,e)(U).

(d) *Local covariance.* Sync(z, U), valid m and m′ and Flies(s, p, m, m′, a) give fly(s, p, m, m′, a)(K_m(U)) ≤ K_m′(U).

*Route (T1).*
- Seat: load is additive (RestrictionSpacesOfStationsPartII §1.6(b)); load(sepBill(s, p)) is d-moderate (the route of 1.6(c)), and so is load(gapBill(s, p, m′, m)) (RestrictionSpacesOfStationsPartIII §1.6(e)).
- (a) The first claim: 1.3(a) and 1.9(d). Powers: FliesV (RestrictionSpacesOfStationsPartIII §1.6(a)), 1.3(b) and 1.6(c). Restriction: FlightPage (5); K₂(U) at t is res₂(s, t, p) of K₂(U) at s (RestrictionToSynchronizedIntervalsPartV §2.9(d)); AirPage (5). Lift: with g = gapBill(s, p, m′, m), FlightPage (9) and (4) give Flies(s, p, m, twist(m′, g), vertical(p, powMat(p, g))·a); RestrictionSpacesOfStationsPartIII §1.6(f) gives Sub(s, p, twist(m′, g), m), so vertical(p, powMat(p, g))·a flies from m to m and is OkLocal by FlightPage (6); then the first claim, powMat(p, ·) being additive in the exponent.
- (b) AirPage (7) at Seat 0 (RestrictionToSynchronizedIntervalsPartV §2.9): Mounts(fly₂(s, p, a), fly(s, p, m, m′, a), pour(s, p, 0, m), pour(s, p, 0, m′)); K_m(U) = drip(pour(s, p, 0, m), K₂(U)) (RestrictionToSynchronizedIntervalsPartV §2.9), and mounts carry drips (RestrictionSpacesOfStationsPartII §5.20(a)).
- (c) ≤ by (b) and the second claim of (a), the power flying from m to twist(m, e) (FlightPage (9)). Equality: the map is bijective (1.10(d)), and both sides are free of length B and mass mass(U)·res μ_s (RestrictionToSynchronizedIntervalsPartV §2.9(c)), so they have the same dimension (HyperfiniteLengthCategoriesPartIII §§3.13(a) and 3.9(c)).
- (d) Put e = liftBill(s, p, m, m′); twist(m′, e) is valid, e being a Seat (RestrictionSpacesOfStationsPartII §1.6(b)). Sky(s, p, vertical(p, powMat(p, e))·a) holds by (a), and this family flies from m to twist(m′, e) (FlightPage (9) and (4)). (b) and HotPage (14) give verY(s, p, m′, twist(m′, e), powMat(p, e))(fly(s, p, m, m′, a)(K_m(U))) ≤ K_twist(m′,e)(U), which is the image of K_m′(U) under the same bijection by (c); so fly(s, p, m, m′, a)(K_m(U)) ≤ K_m′(U) (HyperfiniteLengthCategoriesPartIII §3.13(c)).

Locator: OAI26lib ER/Rebase/Sky.lean (liftBill, seat_liftBill, Sky, sky_cleared, sky_pow, sky_res, climb, Sync.fly_sky, Sync.twist_pow, Sync.fly).

*Needs:* §§1.3, 1.6, 1.9 and 1.10; RestrictionSpacesOfStationsPartII §§1.2, 1.6, 3.10, 3.11, 5.19 and 5.20; RestrictionSpacesOfStationsPartIII §§1.6, 2.10 and 2.12; HyperfiniteLengthCategoriesPartIII 3.9 and HyperfiniteLengthCategoriesPartIII 3.13; RestrictionToSynchronizedIntervalsPartV §2.9.

*Status:* definitions; T1.

**Checks.**
- *Twisting by zero.* (c) at e = 0 reads verY(s, p, m, m, 1)(K_m(U)) = K_m(U), consistent with verY(s, p, m, m, 1) = id (1.10(b)). The lift of (d) is a positive power even for m′ = m: gapBill(s, p, m, m) = step(p, toll(s, p)) ≥ 0 (RestrictionSpacesOfStationsPartIII §1.6(e)), and liftBill(s, p, m, m) ≥ sepBill(s, p) = 2·ord(s)·⌈diff(p)/log p⌉ (RestrictionSpacesOfStationsPartII §3.10), which is positive when diff(p) > 0 and s.t > 0.

### Examples

- The rings ℤ/45, ℤ/4, 𝔽₄, ℤ/3 × ℤ/5 × ℤ/9, 𝔽₃[X] and 𝔽₂ for the sums of two units of 1.4(a) and (a′), and the lift of 37 modulo 10 over ℚ (1.4, Checks).
- The two-point interpolation tree (1.8, Checks) and the 3-adic approximation of 1/2 (1.9, Checks).
- The vanishing count₂(s, p, p^(k·n)) = wind₂(s, p, k·n) = 0 at a non-moderate argument (1.7, Checks).
- The winding-down example in K² that shows the hypothesis g(V) ≤ V (1.6, Checks).

### Dependencies

1.1 needs RestrictionSpacesOfStations §§5.17 and 5.18; RestrictionSpacesOfStationsPartII §§1.1, 3.13 and 5.19; RestrictionSpacesOfStationsPartIII §§1.4, 2.10 and 2.12; HyperfiniteLengthCategoriesPartIII 2.6, HyperfiniteLengthCategoriesPartIII 2.7, HyperfiniteLengthCategoriesPartIII 2.8, HyperfiniteLengthCategoriesPartIII 3.9 and HyperfiniteLengthCategoriesPartIII 3.12; RestrictionToSynchronizedIntervalsPartIV §3.7; RestrictionToSynchronizedIntervalsPartV §§2.7 and 2.9.
1.2 needs RestrictionSpacesOfStations §5.17; RestrictionSpacesOfStationsPartII §§1.2, 3.8, 3.9, 3.12 and 3.13; RestrictionSpacesOfStationsPartIII §§1.3 and 1.4; HyperfiniteLengthCategoriesPartIII 3.9; RestrictionToSynchronizedIntervalsPartIV §3.7.
1.3 needs RestrictionSpacesOfStations §§1.5, 1.7, 2.8 and 2.9; RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.4, 3.10, 3.11, 3.12 and 5.19; RestrictionSpacesOfStationsPartIII §§1.2, 1.6 and 2.12; RestrictionToSynchronizedIntervalsPartV §§1.4 and 2.9.
1.4 needs RestrictionSpacesOfStations §§1.1 and 1.4, and the Mathlib declarations of its Needs line.
1.5 needs 1.4; RestrictionSpacesOfStations §§1.1, 1.5 and 1.7; RestrictionSpacesOfStationsPartII §§1.1 and 1.2; RestrictionSpacesOfStationsPartIII §2.12; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategoriesPartII 1.1.
1.6 needs 1.1, 1.3 and 1.5; RestrictionSpacesOfStations §1.5; RestrictionSpacesOfStationsPartII §§1.1, 1.2, 3.10 and 5.19; RestrictionSpacesOfStationsPartIII §§1.2, 1.6, 2.10 and 2.12; HyperfiniteLengthCategoriesPartII 4.13; HyperfiniteLengthCategoriesPartIII 2.8, HyperfiniteLengthCategoriesPartIII 2.22 and HyperfiniteLengthCategoriesPartIII 3.14; RestrictionToSynchronizedIntervalsPartV §2.9.
1.7 needs 1.3 and 1.6; RestrictionSpacesOfStationsPartII §§1.1, 1.2, 3.10, 3.12 and 5.19; RestrictionSpacesOfStationsPartIII §§1.3, 1.6 and 2.12; HyperfiniteLengthCategoriesPartII 4.13; HyperfiniteLengthCategoriesPartIII 3.13.
1.8 needs RestrictionSpacesOfStations §§1.5 and 1.7; RestrictionSpacesOfStationsPartII §1.2; RestrictionSpacesOfStationsPartIII §2.12; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 1.2, HyperfiniteLengthCategoriesPartII 2.6, HyperfiniteLengthCategoriesPartII 2.7, HyperfiniteLengthCategoriesPartII 3.8, HyperfiniteLengthCategoriesPartII 4.12 and HyperfiniteLengthCategoriesPartII 5.14; and Mathlib `NumberField.Embeddings.card`.
1.9 needs 1.3, 1.6, 1.7 and 1.8; RestrictionSpacesOfStationsPartII §§3.10 and 5.19; RestrictionSpacesOfStationsPartIII §§1.2, 1.6, 2.10 and 2.12; PressureLawsAndTaggedPacketsPartIII §3.6; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategoriesPartIII 3.9; RestrictionToSynchronizedIntervalsPartIII §1.2.
1.10 needs RestrictionSpacesOfStationsPartII §§1.2, 1.6, 2.7, 3.10 and 3.11; RestrictionSpacesOfStationsPartIII §§1.2 and 1.6.
1.11 needs 1.3, 1.6, 1.9 and 1.10; RestrictionSpacesOfStationsPartII §§1.2, 1.6, 3.10, 3.11, 5.19 and 5.20; RestrictionSpacesOfStationsPartIII §§1.6, 2.10 and 2.12; HyperfiniteLengthCategoriesPartIII 3.9 and HyperfiniteLengthCategoriesPartIII 3.13; RestrictionToSynchronizedIntervalsPartV §2.9.

## Layer 2: saturation, spreads, joints, lenses and power costs

Lengths of bindings. Suffix saturation (2.12) and the spread inequality (2.13(a)) hold in every length category with a rolling action; with the exactness criterion (2.13(d)) they give the joint image (2.14), the length of the lens binding (2.15(e)), the power cost (2.16(d)) and the wind gap (2.17(b)).

### 2.12 Suffix saturation of free bars

Let C be a length category with a rolling action (RestrictionSpacesOfStations §2.8), f : X → Y a map, U ≤ X and V ≤ Y subobjects, and β, k, m, c ∈ R_G. depth_X(t) = dim Ker_t(X) is the depth of RestrictionSpacesOfStations §2.9.

**Statement.**

(a) D(ker f, Im_t(X)) = D(Ker_t(Y), range f) + depth_X(t) − depth_Y(t) for every t ∈ R_G. If X and Y are free of length β and mass k and Im_c(Y) ≤ range f, then ker f ≤ Im_(β−c)(X).

(b) If moreover U and V are free of length β and mass m and f(U) ≤ V, then: f⁻¹(V) ≤ U ⊔ Im_(β−c)(X); for every Q ≤ X with Im_(β−c)(X) ≤ Q, D(V, f(Q)) = D(V, range f) + D(U, Q) (*tiling*); and if c < β, then f(U) = V ⊓ range f and f⁻¹(V) = ker f ⊔ U (*saturation*).

*Route (T1).*
- (a) Both sides equal depth_X(t) − dim(range f ⊓ Ker_t(Y)), by rank–nullity on X and on Im_t(X) (HyperfiniteLengthCategoriesPartIII §3.12(c)), f(Im_t X) = ρ_t(range f) (RestrictionSpacesOfStations §2.8(e)), dim Im_t(X) = dim X − depth_X(t) and depth_Y(t) = dim Ker_t(Y) (RestrictionSpacesOfStations §§2.8(d) and 2.9). For free bars depth_X = depth_Y (RestrictionSpacesOfStations §2.9(a)), and Ker_(β−c)(Y) = Im_c(Y) ≤ range f, so D(ker f, Im_(β−c)(X)) = 0.
- (b) *Preimage.* f induces X/U → Y/V, both free of length β and mass k − m (RestrictionSpacesOfStations §2.10(d)), and the image of Im_c(Y) in Y/V is Im_c(Y/V) (RestrictionSpacesOfStations §2.8(e)); apply (a) to the induced map and take the preimage of Im_(β−c)(X/U) under the projection, which is U ⊔ Im_(β−c)(X). *Tiling.* f(Q) = range f ⊓ f(Q), so D(V, f(Q)) = D(V, range f) + D(V ⊓ range f, f(Q)) (HyperfiniteLengthCategoriesPartIII §2.8(b)); V ⊓ range f = f(f⁻¹V), and D(f(f⁻¹V), f(Q)) = D(f⁻¹V, ker f ⊔ Q) = D(f⁻¹V, Q) (HyperfiniteLengthCategoriesPartIII §3.12(b), (d); ker f ≤ Q by (a)); f⁻¹(V) ⊔ Q = U ⊔ Q by the preimage claim, so D(f⁻¹V, Q) = dim(U ⊔ Q) − dim Q = D(U, Q). *Saturation.* f(U) ≤ V ⊓ range f is clear. For the converse use Nakayama (RestrictionSpacesOfStations §2.9(c)) with s = β − c > 0: ρ_β(V) = ⊥, and every y = f(a) ∈ V lies in ρ_s(V ⊓ range f) ⊔ f(U). Indeed a = u + w with u ∈ U and w = ρ_s(r) ∈ Im_s(X) by the preimage claim; f(w) ∈ V ⊓ Im_s(Y) = ρ_s(V) (RestrictionSpacesOfStations §2.9(a)), say f(w) = ρ_s(t) with t ∈ V; and t − f(r) ∈ Ker_s(Y) = Im_c(Y) ≤ range f, so t ∈ V ⊓ range f. Then f⁻¹(f(U)) = ker f ⊔ U (HyperfiniteLengthCategoriesPartIII §3.12(b)).

Classification: for modules of type (β^k) over a truncated discrete valuation ring (the classical half of RestrictionSpacesOfStations §2.9), a map whose image contains π^c·Y has kernel in π^(β−c)·X; the form with times in R_G and with sub-bars is the collection's. Locator: OAI26lib RC/HX/BarSaturation.lean (suffix_index, ker_suffix, proj_rollIm, preimage_suffix, saturation, saturated_preimage, tiling).

*Needs:* RestrictionSpacesOfStations §§2.8, 2.9 and 2.10; HyperfiniteLengthCategoriesPartIII 2.8, HyperfiniteLengthCategoriesPartIII 3.12 and HyperfiniteLengthCategoriesPartIII 3.14.

*Status:* T1.

**Checks.**
- *The integer-time model.* Finite abelian 2-groups, with multiplication by 2^t at the integer times t in place of ρ_t and the length (log₂ of the order) as dim, are the classical model of the Classification: modules over ℤ/2^β, a subgroup isomorphic to (ℤ/2^β)^m standing for a free bar of length β and mass m. They carry no rolling action at every time of R_G (no additive endomorphism of ℤ/4 squares to multiplication by 2, as ρ_(1/2)∘ρ_(1/2) = ρ_1 would ask), so they test the formulas at integer times and are not instances of the statement. In this model the identity of (a) holds for every homomorphism ℤ/4 ⊕ ℤ/2 → ℤ/4, ℤ/4 → ℤ/4 ⊕ ℤ/2, ℤ/4 ⊕ ℤ/2 → ℤ/2 ⊕ ℤ/2 and ℤ/8 → ℤ/4 ⊕ ℤ/2, at t = 0, …, 3 (160 cases); on X = Y = (ℤ/4)², over all 256 endomorphisms f, the kernel claim holds for all 526 pairs (f, c) with 2^c·Y ≤ range f, and for subgroups U, V ≅ (ℤ/4)^m with f(U) ≤ V the preimage claim (5156 cases), tiling (22196 cases) and saturation at c < 2 (2340 cases) hold (computed).
- *Saturation needs c < β.* In the integer-time model on X = Y = (ℤ/4)², let f be the projection onto the second factor, U the first factor and V the second, each ≅ ℤ/4. Then f(U) = 0 ≤ V and 2²·Y = 0 ≤ range f, so c = 2 = β meets the other hypotheses at integer times, but V ⊓ range f = V ≠ 0 = f(U); over all endomorphisms, 252 of the 2816 cases at c = 2 have f(U) ≠ V ⊓ range f (computed).
- *Saturation needs sub-bars of length β.* In the integer-time model on X = Y = ℤ/4 (β = 2, mass 1), let f be multiplication by 2 and c = 1, so that 2·Y = range f and c < β, and let U = V = 2ℤ/4 ≅ ℤ/2, the analogue of a free bar of length 1 and mass 1. Then f(U) = 0 ≤ V, but V ⊓ range f = 2ℤ/4 ≠ 0, and f⁻¹(V) = ℤ/4 lies neither in U ⊔ 2·X = 2ℤ/4 nor in ker f ⊔ U = 2ℤ/4. On X = Y = (ℤ/4)², over all 256 endomorphisms, c ∈ {0, 1} and U, V ≅ (ℤ/2)^m of the same m ≥ 1 with f(U) ≤ V and 2^c·Y ≤ range f, f(U) ≠ V ⊓ range f in 348 of the 1260 cases (computed).

### 2.13 Spreads between synchronized cuts

**Statement.**

(a) For subobjects U ≤ V, Q and R of an object X with V ⊓ Q ≤ R: D(V, R) − D(U, R) ≤ D(V, Q) − D(U, Q). With a rolling action, if X, U and V are free of length β and masses k, u and v with u ≤ v, δ ≤ β and V ⊓ Q ≤ Im_δ(X): δ·(v − u) ≤ D(V, Q) − D(U, Q).

(b) For plain plates z: restrict(⊥, x) = ⊥ for every x, mass(⊥) = 0 and Sync(z, ⊥). For a span b = (U₀, U₁) of z, amount(b) ≥ 0; and for every slot s, prime p, mode m and E ≤ Y(s, p, m), the *spread* across b is spr_b(E) = D(knot(U₁, s, p, m), E) − D(knot(U₀, s, p, m), E), legal.

(c) For rooted z, a span b, live s, p in the menu, valid m, SplitCell(s, s₁, s₂) (RestrictionToSynchronizedIntervalsPartV §2.10) and subobjects E, E₁, E₂ of Y(s, p, m), Y(s₁, p, m), Y(s₂, p, m) with resY(s, s₁, p, m)(E) ≤ E₁ and resY(s, s₂, p, m)(E) ≤ E₂: spr_b(E₁) + spr_b(E₂) ≤ spr_b(E), each spread taken at its own slot.

(d) *Exactness criterion.* For rooted z, Sync(z, U), any s, p and m, E ≤ Y(s, p, m) and k ∈ R_G with D(⊤, E) = unit·k and amount(b)·k ≤ spr_b(E) for every span b: D(K_m(U), E) = mass(U)·k.

*Route (T1).*
- (a) For T ≤ V, D(T, Q) = D(T, R ⊓ Q) (as T ⊓ Q ≤ V ⊓ Q ≤ R) = D(T, R) + D(T ⊓ R, Q) (HyperfiniteLengthCategoriesPartIII §2.8(b)); subtract the cases T = V and T = U, using D(U ⊓ R, Q) ≤ D(V ⊓ R, Q). Rolls: take R = Im_δ(X); D(W, Im_δ X) = min(δ⁺, β)·w for W free of length β and mass w in X (RestrictionSpacesOfStations §2.9(a)), and δ ≤ min(δ⁺, β), v − u ≥ 0.
- (b) For plain sheets restrict(U, x) has zone U ⊓ v(x) (RestrictionToSynchronizedIntervalsPartV §2.7), so restrict(⊥, x) = ⊥ and mass(⊥) = 0; the six clauses of Sync hold for ⊥, its height being 0 and maps sending ⊥ to ⊥ (RestrictionSpacesOfStationsPartIII §2.10); mass is monotone (RestrictionToSynchronizedIntervalsPartV §2.7), so amount(b) ≥ 0.
- (c) Write K^(r)(U) = knot(U, r, p, m) for a slot r. D(K^(s₁)(U), E₁) + D(K^(s₂)(U), E₂) = D(K^(s₁)(U) × K^(s₂)(U), E₁ × E₂) (HyperfiniteLengthCategoriesPartIII §2.8(c)) = D(⟨resY(s, s₁, p, m), resY(s, s₂, p, m)⟩(K^(s)(U)), E₁ × E₂) (RestrictionToSynchronizedIntervalsPartV §2.10(c)–(d): the pair maps K^(s)(U) onto the product) = D(K^(s)(U), P) with P = ⟨resY(s, s₁, p, m), resY(s, s₂, p, m)⟩⁻¹(E₁ × E₂) (HyperfiniteLengthCategoriesPartIII §3.12(d)), for both cuts U₀ and U₁. Then (a) with U = K^(s)(U₀) ≤ V = K^(s)(U₁), R = P, which contains E, and Q = E.
- (d) RestrictionSpacesOfStationsPartIII §2.12(b)(3) gives V with Sync(z, V) containing every cold zone; restrict(V, 1) = ⊤ and mass(V) = unit (SectionPage (2)). The spans (⊥, U) and (U, V) give mass(U)·k ≤ D(K_m(U), E) − D(K_m(⊥), E) ≤ D(K_m(U), E) and (unit − mass(U))·k ≤ D(K_m(V), E) − D(K_m(U), E) ≤ unit·k − D(K_m(U), E).

Locator: OAI26lib ER/Rebase/Spread.lean (spread_anti, spread_roll, restrict_bot, mass_bottom, empty_sync, Span.spread, amount_nonneg, split_spread, Sync.exact_if_spread). The Checks of RestrictionSpacesOfStationsPartIII §2.10 and §2.12 compute the first and last facts of (b).

*Needs:* RestrictionSpacesOfStations §2.9; RestrictionSpacesOfStationsPartII §§3.8 and 3.11; RestrictionSpacesOfStationsPartIII §§2.10 and 2.12; HyperfiniteLengthCategoriesPartIII 2.8 and HyperfiniteLengthCategoriesPartIII 3.12; RestrictionToSynchronizedIntervalsPartV §§2.7, 2.9 and 2.10.

*Status:* definition; T1.

**Checks.**
- *The hypothesis V ⊓ Q ≤ R is needed in (a).* For X = K a line, U = ⊥, V = Q = X and R = ⊥: D(V, R) − D(U, R) = 1 while D(V, Q) − D(U, Q) = 0. In the lattice of subspaces of 𝔽₂³, with the dimension as dim, the first inequality holds for all 8641 quadruples U ≤ V, Q, R with V ⊓ Q ≤ R, and fails for 3214 of the other 8255 (computed). The rolled form holds at the integer times δ = 0, 1, 2 for all 621 choices in (ℤ/4)² of U ≤ V ≅ (ℤ/4)^u, (ℤ/4)^v and Q with V ⊓ Q ≤ 2^δ·X (the integer-time model of 2.12, Checks; computed).
- *The criterion at the largest cut.* For live s, p in the menu and a valid mode m, and the cut V of RestrictionSpacesOfStationsPartIII §2.12(b)(3), mass(V) = unit, so K_m(V) is a free bar of length B and mass unit·res μ_s, of dimension dim Y(s, p, m) (HotPage (1)); hence K_m(V) = ⊤ and the conclusion of (d), D(⊤, E) = unit·k, is its hypothesis. At U = ⊥ the conclusion reads 0 = mass(⊥)·k.

### 2.14 Joints

Write K_s(U) = knot(U, s, p, canon) and ℓ_s = log(s.b/s.a), so that μ_s = s.t·ℓ_s (RestrictionSpacesOfStations §1.6).

**Statement.**

(a) With a rolling action: for a projector P of X and U free of length β and mass k with P(U) ≤ U and dim P(U) = β·m, P(U) is free of length β and mass m. For f : X → Y, E ≤ X free of length β and mass k, Y free of length β and mass k, U ≤ E and V ≤ Y both free of length β and mass m, c < β, Im_c(Y) ≤ f(E) and f(U) ≤ V: f(U) = V ⊓ f(E).

(b) Pairing(s, t, p, k) gives t.b/t.a = s.b/s.a and ℓ_s = ℓ_t, and, for rooted z, Im_(B/2)(Y(s, p, canon) × Y(t, p, canon)) ≤ ker copair(lo(s, t, p), −hi(s, t, p)).

(c) Standing data; Slim x and SliceOK(p, a, b) (RestrictionToSynchronizedIntervalsPartV §2.6): arc(p, x, a)(b)(bind(U, p, x)) is free of length B and mass mass(U)·res(x·share(p, a, b)).

(d) *Joint image.* Standing data; Pairing(s, t, p, k) and x = (s.t + t.t)·log p: ⟨ey(s, p, x), ey(t, p, x)⟩(arc(p, x, s.a)(s.b)(bind(U, p, x))) = (K_s(U) × K_t(U)) ⊓ ker copair(lo(s, t, p), −hi(s, t, p)).

*Route (T1).*
- (a) U = P(U) ⊔ (1 − P)(U) and P(U) ⊓ (1 − P)(U) = ⊥ (RestrictionSpacesOfStations §3.11(a)); then RestrictionSpacesOfStations §2.10(e). Second claim: 2.12(b) for f∘inc_E, with E as an object (RestrictionSpacesOfStations §2.10(d)), the inclusion being injective.
- (b) t.a = p^k·s.a and t.b = p^k·s.b (RestrictionSpacesOfStationsPartII §2.7). lo is onto (LensPage (1)), so Im_(B/2)(Lens(s, t, p)) = lo(Im_(B/2) Y(s, p, canon)) ≤ lo(Im_c Y(s, p, canon)) = ⊥ for c = res((t.t + s.t)·log p/t.a) ≤ B/2 (LensPage (6); RestrictionSpacesOfStations §2.8(d)): (t.t + s.t)·log p/t.a ≤ 2·slotCap²·log p, which is below bar/2 (1 ≺_v(basic) bar, RestrictionSpacesOfStationsPartII §1.1(b)); and copair(lo, −hi) maps the B/2-image of the product onto ρ_(B/2) of its range, which lies in Im_(B/2)(Lens(s, t, p)) (RestrictionSpacesOfStations §2.8(e)).
- (c) arc(p, x, a)(b) is a projector (DigitPage (3); RestrictionSpacesOfStations §3.11(c)) keeping bind(U, p, x) (RestrictionToSynchronizedIntervalsPartV §2.8(f)); bind(U, p, x) is free of length B and mass mass(U)·res x (RestrictionToSynchronizedIntervalsPartV §§2.6(c) and 2.7(a)); its image has dimension B·mass(U)·res x·res share(p, a, b) = B·mass(U)·res(x·share(p, a, b)) (RestrictionToSynchronizedIntervalsPartV §2.8(f); share is moderate, RestrictionToSynchronizedIntervalsPartV §2.6(a)); then (a).
- (d) x ≤ 2·slotCap·log p is Slim (RestrictionToSynchronizedIntervalsPartV §2.6(c); 2·slotCap·log p ≤ ledge by RestrictionSpacesOfStationsPartII §1.1(b)). Apply (a) with f = ⟨ey(s, p, x), ey(t, p, x)⟩ and E = range arc(p, x, s.a)(s.b), free of length B and mass unit·res(x·share(p, s.a, s.b)) (DigitPage (6)); f(E) = ker copair(lo, −hi) (LensPage (5)); Y(s, p, canon) × Y(t, p, canon) is free of length B and mass unit·(res μ_s + res μ_t) (HotPage (1), RestrictionToSynchronizedIntervals §4.11(b)), where x·share(p, s.a, s.b) = μ_s + μ_t, the shares at s and t agreeing by (b) and s.t·log p·share(p, s.a, s.b) = μ_s (RestrictionToSynchronizedIntervalsPartV §2.6(a)); take for U the arc image of bind(U, p, x), free by (c), and V = K_s(U) × K_t(U), free of length B and mass mass(U)·(res μ_s + res μ_t) (RestrictionToSynchronizedIntervalsPartV §2.9(c), RestrictionToSynchronizedIntervals §4.11(b)); c = B/2 by (b); and f maps the first into the second by RestrictionToSynchronizedIntervalsPartV §§2.8(f) and 2.9(c).

Locator: OAI26lib ER/Rebase/Joint.lean (free_projected, sub_saturation, Pairing.ratioBands, Pairing.bands, half_joint, Sync.arc_free, Sync.joint).

*Needs:* §2.12; RestrictionSpacesOfStations §§1.6, 2.8, 2.9, 2.10 and 3.11; RestrictionSpacesOfStationsPartII §§1.1, 2.7, 3.11, 3.14 and 3.15; RestrictionSpacesOfStationsPartIII §§2.10 and 2.12; RestrictionToSynchronizedIntervals §4.11; RestrictionToSynchronizedIntervalsPartV §§2.6, 2.7, 2.8 and 2.9.

*Status:* T1.

**Checks.**
- *A pairing at 2.* With 2 in the menu, the slots with bands (1, 2) and (2, 4) and thickness 1 satisfy Pairing(s, t, 2, 1) (RestrictionSpacesOfStationsPartII §2.7, Checks), with s.b/s.a = t.b/t.a = 2 and ℓ_s = ℓ_t = log 2.
- *The projector claim needs P(U) ≤ U.* In the integer-time model of 2.12, Checks, on (ℤ/4)², the subgroup U generated by (1, 2) is ≅ ℤ/4 (the analogue of a free bar of length 2 and mass 1), and the projection P onto the second factor maps it onto the subgroup generated by (0, 2), of length 1 = 2·(1/2); that subgroup does not behave as a free bar of length 2 and mass 1/2, its image under multiplication by 2 being 0 rather than of length (2 − 1)·(1/2) = 1/2. Here P(U) ⊄ U. With P(U) ≤ U the claim holds for all 112 pairs of an idempotent endomorphism P of (ℤ/4)² and a subgroup U ≅ (ℤ/4)^k with P(U) ≤ U and dim P(U) even (computed).

### 2.15 Lens strata, slopes and the lens binding

Standing data; Pairing(s, t, p, k). For a span b, the *angle* is angle_b(s, t, p) = spr_b(ker lo(s, t, p)), in the mode canon; the *lens binding* is glaze(U, s, t, p) = lo(s, t, p)(K_s(U)), legal and monotone in U.

**Statement.**

(a) For s′ ≤ s and t′ ≤ t with Pairing(s′, t′, p, k): resY(s, s′, p, canon)(ker lo(s, t, p)) ≤ ker lo(s′, t′, p). For s′ ≤ s with Pairing(s′, t, p, k): resY(s, s′, p, canon)(K_s(U) ⊓ ker lo(s, t, p)) = K_s′(U) ⊓ ker lo(s′, t, p), and D(K_s(U), ker lo(s, t, p)) − D(K_s′(U), ker lo(s′, t, p)) = D(K_s(U) ⊓ ker resY(s, s′, p, canon), ker lo(s, t, p)); if s′ has the band of s, the *lens stratum* K_s(U) ⊓ ker resY(s, s′, p, canon) is free of length B and mass mass(U)·res((s.t − s′.t)·ℓ_t).

(b) *Stratum gap.* For s′ ≤ s with the band of s and Pairing(s′, t, p, k): amount(b)·res((t.t − (s.t − s′.t))·log p/t.b)·res((s.t − s′.t)·ℓ_t) ≤ angle_b(s, t, p) − angle_b(s′, t, p).

(c) For G-moderate a ≤ a′, a legal f : ℝˢ → R_G and γ, C ∈ R_G with γ·res(y − x) − C·res((y − x)²) ≤ f(y) − f(x) whenever a ≤ x < y ≤ a′: γ·res(a′ − a) ≤ f(a′) − f(a).

(d) amount(b)·res(s.t·log p·μ_t/t.b) ≤ angle_b(s, t, p), and amount(b)·res(s.t·ν_t·log p) ≤ angle_b(s, t, p).

(e) hi(s, t, p)(K_t(U)) = glaze(U, s, t, p), and dim glaze(U, s, t, p) = mass(U)·res(s.t·ν_t·log p).

*Route (T1).*
- (a) First claim: LensPage (11). Second, ≤: resY(s, s′, p, canon)(K_s(U)) = K_s′(U) (RestrictionToSynchronizedIntervalsPartV §2.10(d)) and the first claim at (s′, t). ≥: for y ∈ K_s′(U) ⊓ ker lo(s′, t, p), (y, 0) lies in (K_s′(U) × K_t(U)) ⊓ ker copair(lo(s′, t, p), −hi(s′, t, p)), so by 2.14(d) at (s′, t), with x = (s′.t + t.t)·log p, (y, 0) = (ey(s′, p, x)a, ey(t, p, x)a) for some a in the arc image of bind(U, p, x); then ey(s, p, x)a ∈ K_s(U) (RestrictionToSynchronizedIntervalsPartV §2.9(c)), lo(s, t, p)(ey(s, p, x)a) = hi(s, t, p)(ey(t, p, x)a) = 0 (LensPage (4)), and resY(s, s′, p, canon)(ey(s, p, x)a) = y (HotPage (6)). The leak identity: rank–nullity for resY(s, s′, p, canon) on K_s(U) and on K_s(U) ⊓ ker lo(s, t, p), with the images just found (HyperfiniteLengthCategoriesPartIII §3.12(c)). Freeness: RestrictionSpacesOfStations §2.10(c), third clause (K_s(U), of mass mass(U)·res μ_s, maps onto K_s′(U), of mass mass(U)·res μ_s′), with μ_s − μ_s′ = (s.t − s′.t)·ℓ_s and ℓ_s = ℓ_t (2.14(b)).
- (b) By the leak identity at both cuts, the difference of angles is D(V′, ker lo(s, t, p)) − D(U′, ker lo(s, t, p)), with U′ ≤ V′ the lens strata of U₀ and U₁. Apply 2.13(a) with X = Y(s, p, canon) (free of length B, HotPage (1)), the masses of (a) (mass(U₀) ≤ mass(U₁)), δ = res((t.t − (s.t − s′.t))·log p/t.b), which is at most B (its argument is at most slotCap²·log p, below bar), and V′ ⊓ ker lo(s, t, p) ≤ Im_δ(Y(s, p, canon)) (LensPage (10)).
- (c) Trivial if a = a′. Otherwise apply RestrictionToSynchronizedIntervalsPartV §2.10(a) to F(x, y) = f(y) − f(x) − γ·res(c(y) − c(x)), c clamping to [a, a′]: F(a, x) + F(x, y) = F(a, y), and −F(x, y) ≤ C·res((y − x)²) on [a, a′].
- (d) First: let a₀ = min(s.t, 1/n), so res(s.t − a₀) = res(s.t), 1/n being tiny; let g(x) be the slot with the band of s and thickness max(a₀, x), so that Pairing(g(x), t, p, k) for x ≤ s.t. Apply (c) to x ↦ angle_b(g(x), t, p) on [a₀, s.t] with γ = amount(b)·res(log p·μ_t/t.b) and C = amount(b)·res(ℓ_t·log p/t.b), the step being (b), since (t.t − δ)·(log p/t.b)·δ·ℓ_t = δ·log p·μ_t/t.b − δ²·ℓ_t·log p/t.b; and angle_b(g(a₀), t, p) ≥ 0, as K(U₀) ≤ K(U₁). Second: RestrictionToSynchronizedIntervalsPartV §2.10(b) on the slot t, with F(m) = angle_b(f(m), m, p) for m carving t, where f(m) is the slot of thickness s.t and band (m.a/p^k, m.b/p^k), so that Pairing(f(m), m, p, k) and f(t) = s; γ = amount(b)·res(s.t·log p) ≥ 0; superadditivity by 2.13(c) with the first claim of (a); and the lower bound γ·res(μ_m/m.b) ≤ F(m) by the first claim of (d).
- (e) K_s(U) = ey(s, p, floorWide)(bind(U, p, floorWide)), and likewise at t (RestrictionToSynchronizedIntervalsPartV §2.9(c), as s.t·log p < floorWide); with LensPage (4) this gives the first claim. Length: dim lo(s, t, p)(K_s(U)) = D(K_s(U), ker lo(s, t, p)) (HyperfiniteLengthCategoriesPartIII §3.12(c)); apply 2.13(d) with E = ker lo(s, t, p) and k = res(s.t·ν_t·log p), where D(⊤, ker lo) = rank lo = dim Lens(s, t, p) = unit·k (LensPage (1) and (3)) and the bound on spreads is (d).

Locator: OAI26lib ER/Rebase/Layer.lean (res_lo_ker, Sync.res_lo, Sync.layer, Sync.free_layer, Span.angle, Span.layer_gap), ER/Rebase/Slope.lean (slope_interval, Span.low_slope) and ER/Rebase/Glaze.lean (Span.angle_bound, glaze, glaze_mono, Sync.hi, Sync.dim_glaze).

*Needs:* §§2.13 and 2.14; RestrictionSpacesOfStations §§1.6, 2.8, 2.9 and 2.10; RestrictionSpacesOfStationsPartII §§1.1, 3.11 and 3.15; RestrictionSpacesOfStationsPartIII §§2.10 and 2.12; HyperfiniteLengthCategoriesPartIII 2.8 and HyperfiniteLengthCategoriesPartIII 3.12; RestrictionToSynchronizedIntervalsPartV §§2.9 and 2.10.

*Status:* definitions; T1.

**Checks.**
- *Linear slack does not suffice in (c).* For C > 0, f(x) = (γ − C)·res x satisfies f(y) − f(x) ≥ γ·res(y − x) − C·res(y − x) for all x < y in [a, a′], yet f(a′) − f(a) = (γ − C)·res(a′ − a) < γ·res(a′ − a) when res(a′ − a) > 0: (c) uses that the error is quadratic in y − x.
- *The lens binding of the largest cut.* For the cut V of RestrictionSpacesOfStationsPartIII §2.12(b)(3), K_s(V) = Y(s, p, canon) (2.13, Checks), so glaze(V, s, t, p) = range lo(s, t, p) = Lens(s, t, p), and (e) gives dim Lens(s, t, p) = unit·res(s.t·ν_t·log p), which is LensPage (3).

### 2.16 Ratios and the power cost

**Statement.**

(a) *Tilt.* With a rolling action: let X and Y be free of length β and mass k, U ≤ X and V ≤ Y free of length β and mass m, and f : X → X, g : Y → Y and h : X → Y maps with g∘h = h∘f, h(U) ≤ V, g(V) ≤ V, Im_(β/2)(X) ≤ range f, Im_(β/2)(Y) ≤ range g and Im_(β/2)(Y) ≤ range h. Then D(V, range g) = D(U, range f).

(b) Standing data, valid m and m′. Seat e gives Im_(B/2)(Y(s, p, m)) ≤ range powY(s, p, m, e); for t ≤ s, resY(s, t, p, m)(range powY(s, p, m, e)) ≤ range powY(t, p, m, e); and Sub(s, p, m, m′) gives Im_(B/2)(Y(s, p, m′)) ≤ range changeY(s, p, m, m′).

(c) For a span b, live s, p in the menu, a valid ratio mode m (shape 2) and Seat e: amount(b)·res(fare(p, e)·ν_s) ≤ spr_b(range powY(s, p, m, e)).

(d) *Power cost.* Standing data, valid m and Seat e: D(K_m(U), range powY(s, p, m, e)) = mass(U)·res(fare(p, e)·ν_s).

*Route (T1).*
- (a) Tiling (2.12(b) with c = β/2), for g with Q = range h and for h with Q = range f: D(V, g(range h)) = D(V, range g) + D(V, range h) and D(V, h(range f)) = D(V, range h) + D(U, range f); and g(range h) = h(range f), as g∘h = h∘f.
- (b) HotPage (20) at the element bar/2 asks fare(p, e) + s.t·log p·flag(m) ≲ (bar/2)·s.a, which holds, since fare(p, e) = load(e)·log p is d-moderate, s.t·log p ≤ slotCap·log p, and (bar/2)·s.a ≥ bar/(2·slotCap) exceeds every standard power of v(d) (1 ≺_v(d) bar, RestrictionSpacesOfStationsPartII §1.1(b)). Restriction: 1.10(c). Change of mode: g = gapBill(s, p, m′, m) is a Seat (RestrictionSpacesOfStationsPartIII §1.6(e)); apply the first claim at m′, with FliesV(s, p, m′, m, powMat(p, g)) (FlightPage (9) and RestrictionSpacesOfStationsPartIII §1.6(f)) and powY(s, p, m′, g) = changeY(s, p, m, m′)∘verY(s, p, m′, m, powMat(p, g)) (1.10(a)).
- (c) Apply RestrictionToSynchronizedIntervalsPartV §2.10(b) on s to F(t) = spr_b(range powY(t, p, m, e)) with γ = amount(b)·res fare(p, e) ≥ 0. Superadditivity: 2.13(c) with the restriction claim of (b). Lower bound: for t carving s, HotPage (19) at h = fare(p, e)/t.b (flag(m) = 0 for a ratio mode) gives range powY(t, p, m, e) ≤ Im_(res h)(Y(t, p, m)), and 2.13(a), with Y(t, p, m) free of length B (HotPage (1)), the slot bindings at t free of length B and masses mass(U_i)·res μ_t (RestrictionToSynchronizedIntervalsPartV §2.9(c)), and res h ≤ B (h ≤ load(e)·log p·slotCap is d-moderate), gives γ·res(μ_t/t.b) ≤ F(t).
- (d) m₀ = twist(ratio, gapBill(s, p, ratio, m)) is valid and Sub(s, p, m₀, m) holds (RestrictionSpacesOfStationsPartIII §1.6(e)–(f)). Apply (a) with X = Y(s, p, m₀), Y = Y(s, p, m), U = K_m₀(U), V = K_m(U), f = powY(s, p, m₀, e), g = powY(s, p, m, e) and h = changeY(s, p, m₀, m): g∘h = h∘f (1.10(c)); h and g keep the bindings (1.11(d)); the three half-bar conditions hold by (b). Then 2.13(d) on Y(s, p, m₀) with E = range powY(s, p, m₀, e) and k = res(fare(p, e)·ν_s): D(⊤, E) = dim Y(s, p, m₀) − rank powY(s, p, m₀, e) = unit·k (HyperfiniteLengthCategoriesPartIII §3.14(b), HotPage (1), 1.10(d)), and the bound on spreads is (c) at m₀, which has shape 2, twists keeping the shape (RestrictionSpacesOfStationsPartII §1.6(b)).

Locator: OAI26lib ER/Rebase/Ratio.lean (tilt, pow_half, res_pow, change_half, Span.ratio_bound, Sync.pow_cost).

*Needs:* §§1.10, 1.11, 2.12 and 2.13; RestrictionSpacesOfStationsPartII §§1.1, 1.6, 3.10 and 3.11; RestrictionSpacesOfStationsPartIII §§1.6, 2.10 and 2.12; HyperfiniteLengthCategoriesPartIII 3.14; RestrictionToSynchronizedIntervalsPartV §§2.9 and 2.10.

*Status:* T1.

**Checks.**
- *The tilt needs Im_(β/2)(Y) ≤ range h.* In the integer-time model of 2.12, Checks, on (ℤ/4)² with β = 2 (so β/2 = 1 is an integer time), take f = id, g = 2·id, h = 0 and U = V ≅ ℤ/4: g∘h = h∘f, h(U) ≤ V, g(V) ≤ V, 2·X ≤ range f and 2·Y = range g, but 2·Y ⊄ range h = 0; and D(V, range g) = 1 ≠ 0 = D(U, range f). With all three half-bar conditions the identity holds in all 194832 cases of endomorphisms f, g, h of (ℤ/4)² and subgroups U, V ≅ (ℤ/4)^m meeting the hypotheses (computed).
- *The power cost at e = 0 and at the largest cut.* At e = 0, powY(s, p, m, 0) = id and both sides of (d) are 0. For the cut V of RestrictionSpacesOfStationsPartIII §2.12(b)(3), K_m(V) = Y(s, p, m) (2.13, Checks) and (d) reads dim Y(s, p, m) − rank powY(s, p, m, e) = unit·res(fare(p, e)·ν_s), which is 1.10(d).

### 2.17 The crop gap

**Statement.**

(a) With a rolling action: let f : X → X, g : Y → Y and π : S → Y be maps with S = Im_δ(X) and Mounts(f, g, π, π), X free of length β and mass k, U ≤ X free of length β and mass m, and L ≤ U. Then D(drip(π, U), range g) − D(drip(π, L), range g) ≤ D(U, L ⊔ range f).

(b) For a span b = (U₀, U₁), live s, p in the menu and Seat e: res(fare(p, e)·ν_s)·amount(b) ≤ D(K₂(U₁), K₂(U₀) ⊔ range wind₂(s, p, e)), where K₂(U_i) = knot₂(U_i, s, p).

*Route (T1).*
- (a) S ⊓ ρ_δ(U) = S ⊓ U, as U ⊓ Im_δ(X) = ρ_δ(U) (RestrictionSpacesOfStations §2.9(a)). If a ∈ S and a = ρ_δ(x + f(y)) with x ∈ L, the mount lifts ρ_δ(y) to an element t of S with t = f(ρ_δ y) and π(t) = g(π(ρ_δ y)) (RestrictionSpacesOfStationsPartII §5.20(a)), and a = ρ_δ(x) + t with ρ_δ(x) ∈ S ⊓ L, so π(a) ∈ drip(π, L) ⊔ range g. Hence D(U, L ⊔ range f) ≥ D(ρ_δ U, ρ_δ(L ⊔ range f)) (RestrictionSpacesOfStations §2.8(c)) ≥ D(drip(π, U), drip(π, L) ⊔ range g) (HyperfiniteLengthCategoriesPartIII §3.14(b), through the inclusion of S and π), and D(A, A′ ⊔ C) = D(A, C) − D(A′, C) for A′ ≤ A, as D(P, Q) = dim(P ⊔ Q) − dim Q by modularity (HyperfiniteLengthCategoriesPartIII §2.7).
- (b) TrayPage (12) gives Mounts(wind₂(s, p, e), powY(s, p, canon, e), pour(s, p, 0, canon), pour(s, p, 0, canon)), the tray being Im_(B/2)(Y₂(s, p)); K(U_i) = drip(pour(s, p, 0, canon), K₂(U_i)) (RestrictionToSynchronizedIntervalsPartV §2.9); by 2.16(d) at m = canon, the left side is D(K(U₁), range powY(s, p, canon, e)) − D(K(U₀), range powY(s, p, canon, e)); apply (a) with X = Y₂(s, p) and U = K₂(U₁) free of length 2B (TrayPage (1), RestrictionToSynchronizedIntervalsPartV §2.9(c)), δ = B/2 and L = K₂(U₀).

Locator: OAI26lib ER/Rebase/CropGap.lean (crop_gap, Span.wind_gap).

*Needs:* §§1.3 and 2.16; RestrictionSpacesOfStations §§2.8 and 2.9; RestrictionSpacesOfStationsPartII §§3.12 and 5.20; RestrictionSpacesOfStationsPartIII §§2.10 and 2.12; HyperfiniteLengthCategoriesPartIII 2.7, HyperfiniteLengthCategoriesPartIII 3.9 and HyperfiniteLengthCategoriesPartIII 3.14; RestrictionToSynchronizedIntervalsPartV §2.9.

*Status:* T1.

**Checks.**
- *The crop gap in the integer-time model* of 2.12, Checks. For X = (ℤ/8)² (the analogue of a free bar of length 3 and mass 2), S = 2^δ·X with δ = 1 and 2, π the projection S → S/2S and g the map induced on S/2S by an endomorphism f, the inequality of (a) holds for 300 seeded endomorphisms f, every subgroup U ≅ (ℤ/8)^m (m = 0, 1, 2) and every L ≤ U: 51600 cases (computed).
- *The wind gap at e = 0.* Both sides of (b) vanish: fare(p, 0) = 0, and wind₂(s, p, 0) = id has range Y₂(s, p), so D(K₂(U₁), K₂(U₀) ⊔ Y₂(s, p)) = 0.

### Examples

- The finite abelian 2-groups ℤ/4 ⊕ ℤ/2, (ℤ/4)² and (ℤ/8)² with multiplication by 2^t at the integer times t, the integer-time model of a length category with a rolling action (2.12, Checks), for suffix saturation, the spread inequality, the tilt and the crop gap, with their negative controls: saturation at c = β and with sub-bars shorter than β (2.12, Checks), the spread without V ⊓ Q ≤ R (2.13, Checks), a non-free projected bar (2.14, Checks) and the tilt with h = 0 (2.16, Checks).
- The largest cut, at which the exactness criterion, the lens binding and the power cost reduce to the hot and lens pages (2.13, 2.15 and 2.16, Checks).

### Dependencies

2.12 needs RestrictionSpacesOfStations §§2.8, 2.9 and 2.10; HyperfiniteLengthCategoriesPartIII 2.8, HyperfiniteLengthCategoriesPartIII 3.12 and HyperfiniteLengthCategoriesPartIII 3.14.
2.13 needs RestrictionSpacesOfStations §2.9; RestrictionSpacesOfStationsPartII §§3.8 and 3.11; RestrictionSpacesOfStationsPartIII §§2.10 and 2.12; HyperfiniteLengthCategoriesPartIII 2.8 and HyperfiniteLengthCategoriesPartIII 3.12; RestrictionToSynchronizedIntervalsPartV §§2.7, 2.9 and 2.10.
2.14 needs 2.12; RestrictionSpacesOfStations §§1.6, 2.8, 2.9, 2.10 and 3.11; RestrictionSpacesOfStationsPartII §§1.1, 2.7, 3.11, 3.14 and 3.15; RestrictionSpacesOfStationsPartIII §§2.10 and 2.12; RestrictionToSynchronizedIntervals §4.11; RestrictionToSynchronizedIntervalsPartV §§2.6, 2.7, 2.8 and 2.9.
2.15 needs 2.13 and 2.14; RestrictionSpacesOfStations §§1.6, 2.8, 2.9 and 2.10; RestrictionSpacesOfStationsPartII §§1.1, 3.11 and 3.15; RestrictionSpacesOfStationsPartIII §§2.10 and 2.12; HyperfiniteLengthCategoriesPartIII 2.8 and HyperfiniteLengthCategoriesPartIII 3.12; RestrictionToSynchronizedIntervalsPartV §§2.9 and 2.10.
2.16 needs 1.10, 1.11, 2.12 and 2.13; RestrictionSpacesOfStationsPartII §§1.1, 1.6, 3.10 and 3.11; RestrictionSpacesOfStationsPartIII §§1.6, 2.10 and 2.12; HyperfiniteLengthCategoriesPartIII 3.14; RestrictionToSynchronizedIntervalsPartV §§2.9 and 2.10.
2.17 needs 1.3 and 2.16; RestrictionSpacesOfStations §§2.8 and 2.9; RestrictionSpacesOfStationsPartII §§3.12 and 5.20; RestrictionSpacesOfStationsPartIII §§2.10 and 2.12; HyperfiniteLengthCategoriesPartIII 2.7, HyperfiniteLengthCategoriesPartIII 3.9 and HyperfiniteLengthCategoriesPartIII 3.14; RestrictionToSynchronizedIntervalsPartV §2.9.

## Comparison with the manuscripts

The counterpart of this part is the proof of Theorem 16.13 "Slicing" of M2 (OAI26TSF, p. 443), given in its §16.4 (from p. 451); the manuscript states the theorem. The comparisons are these.

1. *Layer 1 up to 1.9.* M2 §16.4.3 (pp. 452–453) lifts basis matrices modulo the digit precision and takes local vertical matrices at unramified primes (p. 453). Here the double-bar slot binding is kept through relation maps, peeled digits wound down by a vanishing power, interpolation over the embeddings and approximation at p, with no hypothesis that p is unramified.
2. *1.11.* M2 §16.4.2 (pp. 451–452), where twists and their inverses preserve the cuts (p. 452), becomes covariance under every permitted flight.
3. *2.12–2.15.* M2 §16.4.4 (p. 453), on the lengths of products and common quotients, becomes suffix saturation, the joint image and the length of the lens binding.
4. *2.16–2.17.* M2 §16.4.5 (p. 455), the cokernel of a power on a station subband, is computed on the cut.
5. *1.8–1.9.* In its proof of Theorem 17.15 "Matrix invariance, Dense" (§17.3.2, p. 467), M2 obtains invariance under scalars by putting q + 1 grid values in place of one variable of a multiaffine polynomial at a time, losing a factor (q + 1)/q for each variable (pp. 468–469); the manuscript states this. Here the tree bound of 1.8(c), with res|Fork|ₕ children against the weight res|Fork|ₕ − 1, is applied in 1.9(b) to the pencils Φ₀ + count₂(s, p, t)∘Φ₁ over masks of embeddings, and gives invariance under local families.

M2 §18 (from p. 476) and M1 §3.7 (OAI26BSD, from p. 86) bound the degree increments of cuts on a common interval, by minimax over distributions on a mesh of slots and, in M1, by optimization along increasing paths; no statement of this part concerns the degree of a cut. The restriction of a predicate to a subquotient in the proof of Theorem 3.80 of M1 (p. 102; §3.7.5, from p. 103) is compared in RestrictionToSynchronizedIntervalsPartV §1.1.

## Downstream consumers

- RestrictionToSynchronizedIntervalsPartVII uses 1.1, 1.1(c) and 1.1(d) (graph defects and relation maps), 1.2 (shadows), 1.3 (the winding maps wind₂), 1.6 (branch₂ and ver₂), 1.10 and 1.10(d) (Sub at twists, the ranges of powY and changeY, bijectivity of verY), 1.11, 1.11(c) and 1.11(d) (the sky, liftBill, the twisted slot bindings and local covariance), 2.12(b) (saturation), 2.13 and 2.13(b) (spreads and the zero cut), 2.14, 2.14(c) and 2.14(d) (joints, freeness of arc images and the joint image), 2.15, 2.15(a) and 2.15(e) (glaze, the restriction identity and the dimension of glaze), 2.16, 2.16(b) and 2.16(d) (the half-power inclusion and the power cost), and 2.17(b) (the wind gap). It cites these sections directly and writes relation maps, shadows and spreads under the family's names of the table of the Conventions (row and row₂, shadow, spread_b). Its statements that name fly₂ hold, as here, for every air α of z with AirPage(α), the one that Rooted(z) provides among them.
- RestrictionToSynchronizedIntervalsPartVIII uses this part through RestrictionToSynchronizedIntervalsPartVII, for the family's headlines.

## Scope and ownership

This part owns the two layers above: stability of the double-bar slot binding under branch, vertical and local actions and covariance of the slot bindings under flights (1.1–1.11), and the lengths of bindings (2.12–2.17). It owns the general statements of 1.4(a′) (sums of two units in semilocal rings), 1.6(a)–(b) (winding down), 1.8(a) and (c) (interpolation trees and the tree bound), 2.12 (suffix saturation and tiling), 2.13(a), 2.14(a), 2.15(c), 2.16(a) and 2.17(a), each stated for every length category (with a rolling action where needed) and every bar length, and the flight calculus of 1.10 for all plates with the hot page. Statements 1.4(a)–(c), 1.4(a′), 1.8(a) and the first sentence of 1.9(c) are about commutative rings, number fields and abelian groups; 1.4(b)–(c), 1.8(a) and 1.9(c) are stated here beside the peeling and the interpolation of local families that apply them.

Left to named roadmaps:
- length categories at a scale, zones, leakage, maps, rank–nullity and subobjects as objects: HyperfiniteLengthCategoriesPartIII; scales, residue fields, small and testable types, maxima, residue sums, monotone legal families and the slack numbers: HyperfiniteLengthCategoriesPartII; transfer: HyperfiniteLengthCategories;
- sizes, kits, station fields, station parameters, rolls, free bars, projectors and reductions: RestrictionSpacesOfStations; plates, the pages, MM, Seat, Mounts, the air page, drips and mounts: RestrictionSpacesOfStationsPartII; integrality at a prime, section maps, branch actions, the calculus of the flight predicate and gap bills, synchronized cuts, rooted plates and spans: RestrictionSpacesOfStationsPartIII; integral weak approximation: PressureLawsAndTaggedPacketsPartIII §3.6(c);
- free bars on products: RestrictionToSynchronizedIntervals §4.11; pencils of maps in leakage form: RestrictionToSynchronizedIntervalsPartIII §1.2; membership in MM: RestrictionToSynchronizedIntervalsPartIV §3.7; the crop form of drips, shares of arcs, bindings, heat, slot bindings and radial families: RestrictionToSynchronizedIntervalsPartV §§1.4 and 2.6–2.10;
- the rebased trial, its pages and totality, good cuts, the gain law, mesh sales and the upgrade: RestrictionToSynchronizedIntervalsPartVII; transfer along a chute, the station built from an answer and the proofs of the family's three headlines: RestrictionToSynchronizedIntervalsPartVIII. This part states none of the headlines and does not use the rendering contract.

The pages, Rooted(z) and the existence of an air with its page are hypotheses wherever they occur. Two facts that 1.1(a) and 1.4(b) name are cited, not stated here: the codimension of a kernel, dim U − dim(U ⊓ ker x) = dim x(U), which is rank–nullity on a subobject as HyperfiniteLengthCategoriesPartIII §3.12(c) states it, and the finiteness of O_K/N·O_K, which is Mathlib's `Ideal.finiteQuotientOfFreeOfNeBot` applied to the domain O_K. Two clauses repeat facts that suppliers record in other forms and are kept because the family cites them here: the zero cut of 2.13(b), which the Checks of RestrictionSpacesOfStationsPartIII §2.10 compute, and changeY(s, p, m, m) = id in 1.10(a), which is HotPage (12) read through the definition of changeY. The kernel statement for modules of type (β^k) over a truncated discrete valuation ring is the classical half of 2.12, a comparison here; the same model, at integer times, gives the Checks of 2.12. 1.6(c) drops the bound on the height of OK matrices in RestrictionToSynchronizedIntervalsPartV §2.9(d).

## Exact supplier contracts

### From Mathlib

- `Finite.exists_ne_map_eq_of_infinite` (Mathlib/Data/Fintype/Pigeonhole.lean): a map from ℕ to a finite type takes some value twice (1.4(a)).
- `exists_max_ideal_of_mem_nonunits` (Mathlib/RingTheory/Ideal/Nonunits.lean): a nonunit of a commutative semiring lies in a maximal ideal (1.4(a), (a′)).
- `isArtinian_of_finite` and the instance `Finite (MaximalSpectrum R)` for Artinian commutative rings (Mathlib/RingTheory/Artinian/Module.lean): a finite ring has finitely many maximal ideals (1.4(a′) gives (a)).
- `Ideal.IsMaximal.coprime_of_ne` (Mathlib/RingTheory/Ideal/Maximal.lean), `Ideal.isCoprime_iff_sup_eq` (Mathlib/RingTheory/Ideal/Operations.lean) and `Ideal.quotientInfToPiQuotient_surj` (Mathlib/RingTheory/Ideal/Quotient/Operations.lean): distinct maximal ideals are comaximal, and the Chinese remainder map onto the product of the quotients by pairwise coprime ideals is surjective (1.4(a′)).
- `Ideal.finiteQuotientOfFreeOfNeBot` (Mathlib/LinearAlgebra/FreeModule/IdealQuotient.lean): for a commutative integral domain free and finite as a ℤ-module, the quotient by a nonzero ideal is finite (1.4(b), applied to O_K).
- `NumberField.Embeddings.card` (Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean): a number field K has [K : ℚ] ring maps into an algebraically closed field of characteristic 0 (1.8(d), transferred).
- `NumberField.house` (Mathlib/NumberTheory/NumberField/House.lean): the house as the maximum of the absolute values of the conjugates, of which logHouse is the log⁺ (Conventions).

### From Tau Ceti

Nothing is consumed from Tau Ceti.

### From TauCetiRoadmap.HyperfiniteLengthCategories

- HyperfiniteLengthCategories §2.5 (transfer and the quotation): the internal forms of 1.4(c) in 1.5(a), of 1.8(a) in 1.8(b) and of 1.9(c).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartII

- HyperfiniteLengthCategoriesPartII §§1.1 and 1.2 (orders of magnitude, scales, the horizon, testability 1.2(e)); §2.6 (R_G, val, res); §2.7(d) (small types); §3.8(e) (a legal family on a nonempty testable type attains its maximum); §4.12 (residue sums); §4.13(e) (a legal family on ℕˢ that increases on [0, n], n moderate, has f(0) ≤ f(n), and one that does not increase there has f(n) ≤ f(0)); §5.14(a), (d), (e) (exponential gaps, Slack_i, SlackN_i, Cloud_i, Ej_j and Q_K).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartIII

- HyperfiniteLengthCategoriesPartIII §§2.6–2.8 (zones, length, rank–nullity and modularity for zones, the leakage rules 2.8(a)–(c)); §2.22(c) (finite-dimensional vector spaces, for a Check); §3.9 (objects, subobjects, hulls 3.9(d), D = 0 exactly when ≤ and equality from dimension 3.9(c)); §3.12 (maps, images, preimages, kernels, D(f(U), V) = D(U, f⁻¹V), rank–nullity on every subobject); §3.13 (injective, surjective and bijective maps); §3.14 (subobjects as objects, quotients, leakage of subobjects).

### From TauCetiRoadmap.RestrictionSpacesOfStations

- §1.1 (logHouse, rowHt and their bounds), §1.4 (kits and the coordinate bounds 1.4(a)), §1.5 (internal station fields, home, dg, kitCost, rd, internal primes with log p ≥ 1/2), §1.6 (slots, bands, μ and ν), §1.7 (station parameters, the scales u < r < h < G ≤ sharp, n, bar, the menu, the fits 1.7(c)–(d)); §2.8 (rolls, Im_t, Ker_t, 2.8(c)–(e)), §2.9 (depth, free bars, Nakayama 2.9(c)), §2.10 (exactness of free bars, 2.10(c)–(e)); §3.11 (projectors, 3.11(a), (c)); §5.17 (reductions red₂, free of length 2B and mass dim, carrying arrows), §5.18 (reduction of products, 5.18(c)).

### From TauCetiRoadmap.RestrictionSpacesOfStationsPartII

- §1.1 (widths, wide widths, live slots, the scales basic, d, floorWide, slotCap, ledge, with 1.1(b)–(c)), §1.2 (mat, branch and local families, vert, atPrime, vertical, scalar, powMat, natMat, fare, load, logSize, ht, htB, priceB, OK, OkB, OkLocal, Cheap, CheapB, Pass, IntegralAt, step), §1.4 (motors; bar G-moderate), §1.6 (modes, twists, shapes, shifts, flags, validity); §2.7 (printings and the derived operations fly, brY, verY, changeY, powY, mask, Pairing); §3.10 (sepBill(s, p) = 2·ord(s)·⌈diff(p)/log p⌉); the pages §§3.8–3.15, by clause: SectionPage (2), ColdPage (5) and (7), FlightPage (1)–(11), HotPage (1), (6), (12)–(16), (19), (20), (22) and (23), TrayPage (1), (2), (4), (9) and (12), MM of §3.13, DigitPage (3) and (6), LensPage (1), (3)–(6), (10) and (11); §3.16 (Pages); §5.19 (air and AirPage (2)–(9)); §5.20 (drips and mounts, 5.20(a)).

### From TauCetiRoadmap.RestrictionSpacesOfStationsPartIII

- §1.2 (integrality at a prime: 1.2(a) and diff(p) ≤ rd of 1.2(d)), §1.3 (section maps, 1.3(a) and (e)), §1.4 (branch actions, 1.4(a)), §1.6 (the flight predicate, 1.6(a)–(f), the bound on fare(p, sepBill(s, p)) of 1.6(d), the toll and gapBill); §2.10 (restrict, mass, Sync), §2.12 (mesh parameters, Rooted(z) with its clauses (1)–(10), spans and amount).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIII

- §3.6(c), second sentence: for an embedding v : K → ℂ_p, x ∈ K with |v(x)| ≤ 1 and radii r_w > 0, some y ∈ O_K has |w(y) − w(x)| < r_w at every embedding w inducing the absolute value of v and |w(y)| < r_w at every other (1.9(c)).

### From TauCetiRoadmap.RestrictionToSynchronizedIntervals

- RestrictionToSynchronizedIntervals §4.11(b): products of free bars of one length are free, with the sum of the masses (2.14(d)).

### From TauCetiRoadmap.RestrictionToSynchronizedIntervalsPartIII

- RestrictionToSynchronizedIntervalsPartIII §1.2(d): the pencil inequality in leakage form at an inner point, with the hypotheses of 1.2(c) on the pencil (1.9(b)).

### From TauCetiRoadmap.RestrictionToSynchronizedIntervalsPartIV

- RestrictionToSynchronizedIntervalsPartIV §3.7(a)–(b): membership of pins in MM and the value of MM at the zero family (1.1(b), 1.2).

### From TauCetiRoadmap.RestrictionToSynchronizedIntervalsPartV

- RestrictionToSynchronizedIntervalsPartV §1.4(c) (drips under mounts, crop form); §2.6 (SliceOK, share, Slim, 2.6(a), (c)); §2.7 (restrict and mass monotone, the zone of onDouble, bind₂ and bind, 2.7(a)); §2.8(f) (exact balance: heat on arcs, arcs keep bindings); §2.9 (ver₂(s, p, 1) = id, the trays and pours, Seat 0, knot₂ and knot with 2.9(c)–(d)); §2.10 (carving, SplitCell, 2.10(a) tight intervals, 2.10(b) tightening, 2.10(c)–(d) reeds).

## References

- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition (not peer reviewed), repository openai/math at commit 25d68c0: Theorem 16.13 "Slicing" (p. 443) and §16.4 with §§16.4.2–16.4.5 (pp. 451–455); §17.3.2 and Theorem 17.15 "Matrix invariance, Dense" (p. 467) with pp. 468–469; §18 (from p. 476).
- [OAI26BSD] OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, OpenAI Math Release preprint, December 19, 2026 edition (not peer reviewed), same repository: §3.7 (from p. 86), Theorem 3.80 (p. 102) and §3.7.5 (from p. 103).
- [Vas90] L. N. Vaserstein, *On normal subgroups of GL₂ over rings with many units*, Compositio Mathematica 74 (1990), no. 2, 157–164: Introduction, p. 158.
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math at commit 25d68c0, folder lean/OAI/NumberTheory: EllipticRank/Rebase/{Toll, Shadow, Wind, SplitKit, Global, Count, Arbor, TreeZero, Worlds, Approx, Sky, Spread, Joint, Layer, Slope, Glaze, Ratio, CropGap}.lean and RankCircuits/{SQ/Units, Rectangle/Fly, HX/BarSaturation}.lean (machine-written, unrefereed; consulted as text).
