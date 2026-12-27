# Roadmap: restriction to synchronized intervals, part V: subquotients presented by relations and the bindings of a synchronized cut

**Summary.** The results this roadmap ultimately serves are three statements about arithmetic that the source collection's formal assemblies prove from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the line Re s = 1 (ZerosOfEllipticLFunctions), the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing), and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). The proofs of the first two reach them through RestrictionToSynchronizedIntervalsPartVI (the slot bindings under branch, vertical and local actions), RestrictionToSynchronizedIntervalsPartVII (the rebased trial built on the bindings and the calculus of subquotients) and RestrictionToSynchronizedIntervalsPartVIII (the proofs of the family's arrangement theorem and of its closing statement), and the finiteness proof assembles a variant of that argument from the family's lemmas. This fifth part of eight states none of the family's headlines; it states two calculi.

The first works in a length category C at a scale G, whose dimensions take values in the residue field R_G. A relation r from an object X to an object X′ (a subobject of X × X′) *presents X′ as the subquotient U/L* when it is single-valued, onto X′, with domain U and kernel L. Subobjects, maps, products, rolls and wraps then descend from X to X′ with exact dimensions. The second works on rooted station plates z with a synchronized cut U of the lane wire: the *binding* of U at a prime p of the menu and a width x is the part of the hot window Vy(x, p) that U reaches.

The headline theorems:

- *Descent.* If r presents X′ as U/L, then dim r(D) = dim(D ⊓ U) − dim(D ⊓ L) for every subobject D of X. If moreover a map f : X → Y descends to f′ : X′ → Y′ along r and a relation presenting Y′ as V/K, and f(U) ⊓ K ≤ f(L), then ker f′ is the image of ker f and rank f′ = dim f(U) − dim f(L).
- *Cold balance.* Let the plates have dim V(x) = unit·res x on widths, with evaluations that commute with the cold restrictions and with the inclusions of sections. If, for every G-small legal family (s_i) of pairwise apart live slots, the joint evaluation Π_i ev(s_i, x) is onto at every width x whose residue res x equals the residue sum Σ_i res μ_(s_i) of their fine lengths, then for every such family and every width x its rank is unit·min(res x, Σ_i res μ_(s_i)).
- *Exact balance.* For rooted plain plates, a synchronized cut U, a prime p of the menu, an x with 0 ≤ x ≤ ledge (such an x is a width) and an arc 0 < a ≤ b ≤ a·p, the arc projection arc(p, x, a)(b) of the window maps the binding into itself, onto a subobject of dimension B·mass(U)·res x·res(log(b/a)/log p), where B = res(bar) and mass(U) is the dimension of U on the section of width 1.
- *Slot bindings.* For every live slot s and prime p of the menu, the double-bar slot binding of U is a free bar of length 2B, and the slot binding in every mode a free bar of length B, both of mass mass(U)·res μ_s; along the slots carved from s, the slot bindings in a valid mode form a radial family, and so do the restrictions of U to the cold sections.

HyperfiniteLengthCategoriesPartIII supplies the length categories, their relations and maps; RestrictionSpacesOfStations supplies rolls, free bars, radial views and gauges, RestrictionSpacesOfStationsPartII the plates, their nine pages, drips, mounts and wraps, and RestrictionSpacesOfStationsPartIII synchronized cuts and rooted plates; RestrictionToSynchronizedIntervalsPartIII supplies the rule that telescopes an interval function.

## How to read the build

Below, Layer 1 is the calculus of subquotients presented by relations: descent of subobjects (1.1), of maps (1.2), restriction, push-forward, products and stitches (1.3), ports, rolls and wraps (1.4), and two statements on gauges and cold pages (1.5). Layer 2 is the bindings of a synchronized cut: shares of arcs, recentring and the guards of rebased sheets (2.6), bindings and their freeness (2.7), the exact balance of a binding on arcs (2.8), slot bindings (2.9) and their radial families (2.10). Layer 2 uses Layer 1 through 1.4 (2.9 uses its crop form); inside Layer 2, 2.8 uses 2.6 and 2.7, 2.9 uses 2.7 and 2.8, and 2.10 uses 2.7–2.9.

## Conventions

- **Numbering.** The other parts of the family cite this roadmap by short references §1–§10 with clause letters. Section k of that numbering is section L.k here, L being its layer, and clause letters are kept: §1(c) is 1.1(c), §8(f) is 2.8(f). Three clauses have no counterpart in the short references and carry a primed letter: 1.1(c′) and 1.2(a′) state 1.1(c) and 1.2(a) for every relation, and 1.5(a′) states 1.5(a) for all reduction data. Unlettered paragraphs that the family cites carry a name inside their section.

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §§1–5 | 1.1–1.5 | relations presenting a subquotient; descent of maps; restriction, products, many targets, stitches; ports, rolls and wraps; joins of reductions and the cold balance |
  | §§6–10 | 2.6–2.10 | shares, recentring and guards; bindings; heat and the exact balance; slot bindings; radial families |
  | §7, opening statements | 2.7, Preliminaries | restrict and mass; zones, freeness and monotonicity of onDouble and onMiddle; the wrap proj(x, p); the mount of proj |
  | §7, Definition | 2.7, Definition | bind₂ and bind |
  | §9, opening statements | 2.9, Preliminaries | ver₂ at 1; pours are wraps; the tray at 0; the mount of ey; ey on an arc range; Seat 0, unwind at 0, floorWide wide |
  | §9, Definition | 2.9, Definition | knot₂ and knot |
  | §10, opening paragraph | 2.10, Carving | carving and split cells |
  | — | 1.1(c′), 1.2(a′), 1.5(a′) | the forms for every relation and for all reduction data |

- **Citations of suppliers.** The other parts of the family cite the sections of HyperfiniteLengthCategories, RestrictionSpacesOfStations, their Parts and RestrictionToSynchronizedIntervalsPartIII by short numbers. Each of these roadmaps numbers its sections L.k, k being that short number and L the layer that holds it, and this roadmap cites the ids L.k:

  | Roadmap | Short numbers by which the family cites it | Ids |
  | --- | --- | --- |
  | HyperfiniteLengthCategories | 5, 11 | 2.5, 4.11 |
  | HyperfiniteLengthCategoriesPartII | 1, 2, 6, 7, 12, 14 | 1.1, 1.2, 2.6, 2.7, 4.12, 5.14 |
  | HyperfiniteLengthCategoriesPartIII | 4, 7, 9–14, 15, 17 | 2.4, 2.7, 3.9–3.14, 4.15, 4.17 |
  | HyperfiniteLengthCategoriesPartVI | 14 | 4.14 |
  | RestrictionSpacesOfStations | 5, 6, 8–10, 11, 17, 18 | 1.5, 1.6, 2.8–2.10, 3.11, 5.17, 5.18 |
  | RestrictionSpacesOfStationsPartII | 1, 2, 4, 5, 6, 7, 8–16, 19, 20 | 1.1, 1.2, 1.4, 1.5, 1.6, 2.7, 3.8–3.16, 5.19, 5.20 |
  | RestrictionSpacesOfStationsPartIII | 5, 10, 12 | 1.5, 2.10, 2.12 |
  | RestrictionToSynchronizedIntervalsPartIII | 7 | 1.7 |

  So the cold page, short number 9 of the second part of the station roadmap, is RestrictionSpacesOfStationsPartII §3.9, and Seat, unwind and Mounts are defined in RestrictionSpacesOfStationsPartII §3.12. The Checks of Layer 1 also use HyperfiniteLengthCategoriesPartIII §§2.22 and 3.23 (the algebraic length categories, among them the finite-dimensional vector spaces), and the first Check of 2.10 uses HyperfiniteLengthCategories §4.13 (overspill). On the *Needs:* lines, HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII and HyperfiniteLengthCategoriesPartVI are named without ids, and the Dependencies of each layer list, section by section and with the section sign, the sections of these four roadmaps that each section uses; RestrictionSpacesOfStations and its Parts II and III, and RestrictionToSynchronizedIntervalsPartIII, are cited with their ids on the *Needs:* lines and in the Dependencies alike.
- **Length categories.** C is a length category at a scale G (HyperfiniteLengthCategoriesPartIII §2.4) with values in R = R_G, val : R → ℝˢ and res : ℝˢ → R (HyperfiniteLengthCategoriesPartII §2.6). Objects, elements at a precision o, subobjects with ⊓, ⊔, ⊥ and ⊤, dim, hulls, the product X × Y with fst, snd and pair, relations with dom, range, ker, vert, images r(D) and preimages r⁻¹(D′), maps with images f(U), preimages f⁻¹(V), ker, range and rank, injective, surjective and bijective maps, the object of a subobject S with its inclusion inc, quotients, and hyperfinite products Π_i are those of HyperfiniteLengthCategoriesPartIII §§3.9–3.14 and 4.15. leak(U, V) = dim U − dim(U ⊓ V) is the leakage that HyperfiniteLengthCategoriesPartIII §§2.7 and 3.14(b) write D(U, V); here D always denotes a subobject or a zone. Precisions are written o, so that s and t remain free for relations (Layer 1) and slots (Layer 2). "At every precision" quantifies o; "at the finest precision" is o = ⊤, at which an inclusion of subobjects is tested (HyperfiniteLengthCategoriesPartIII §3.9(b)).
- **Rolls, free bars, radial views.** With a rolling action (RestrictionSpacesOfStations §2.8), ρ_d(U) is the image of U under the roll at time d ∈ R, Im_d(X) = ρ_d(⊤) and Ker_d(X) its kernel; Free(U, B, m), read "U is free of bar B and mass m", is RestrictionSpacesOfStations §2.9. A radial view P on [a, b] and its slices slice(P, l, r) = P(r) − P(l) are RestrictionSpacesOfStations §3.11. drip(π, U), Mounts(f, g, π, π′) and wraps of length B are RestrictionSpacesOfStationsPartII §§3.12 and 5.20.
- **Plates.** In Layer 2, z is plain plates (RestrictionSpacesOfStationsPartII §2.7) with Rooted(z) (RestrictionSpacesOfStationsPartIII §2.12(b)); W is the lane wire; U is a cold zone of W with Sync(z, U) (RestrictionSpacesOfStationsPartIII §2.10); s is a live slot; M is the menu of z and p ∈ M; m and m′ are valid modes (RestrictionSpacesOfStationsPartII §1.6); B = res(bar) ∈ R; "for a span b" means a span b = (U₀, U₁) of z (RestrictionSpacesOfStationsPartIII §2.12(d)). These are standing in 2.6(c)–(d) and 2.7–2.10 unless a statement says otherwise. Widths, wide widths, floorWide, ledge, loft, slotCap and the scale d are RestrictionSpacesOfStationsPartII §1.1; x ≲ y and x ≈ y are ≤ₐ and =ₐ at v(sharp) (HyperfiniteLengthCategoriesPartII §1.1); "moderate at g" and "tiny at g" are HyperfiniteLengthCategoriesPartII §1.2. For a slot s (RestrictionSpacesOfStations §1.6), s.a, s.b and s.t are its band and thickness, μ_s its fine length, ν_s its slope, μ_s(l, r) and ν_s(l, r) its fine length and slope on a cell, and s|(l, r) its restriction to a cell (the library's trim).
- **Letters.** In Layer 1, r, s and t are relations, f, g maps and π, ψ the maps of ports. In Layer 2, s and t are slots, m and m′ modes, and roll times are written τ; the mass of a free bar is m only in 2.8, where no mode occurs. The cold restriction X(s) → X(t) is resX(s, t), beside resY and res₂, so that res alone is the residue map; the projection of the film onto the window is proj(x, p) (the library's slice(x, p)), and slice(P, l, r) is always the slice of a radial view. The internal prime p has value num p and logarithm log p (RestrictionSpacesOfStations §1.5); a·p in a band means a·num p.
- **Words with other meanings.** *Relations* here are those of HyperfiniteLengthCategoriesPartIII §3.11 (the library calls them traces); the trace of a flag of HyperfiniteLengthCategoriesPartVI is another object. A *sheet* sheet(X, D, N) (1.3(d)) is an object, not one of the sheets of RestrictionSpacesOfStationsPartII §1.4 nor a rebased sheet, and its *stitch* stitch(U) (1.3(d)) is a relation, not the stitching of a printing into plates of RestrictionSpacesOfStationsPartVI §1.3. *Anchor* (1.3(d)) is not an anchorage of RestrictionToSynchronizedIntervals; *ports* (1.4) are not the ports of RestrictionToSynchronizedIntervalsPartIII; *knots* (2.9) are not the knots of shuttles of RestrictionToSynchronizedIntervalsPartVIII; *capacity* (2.8(d)) is not a split capacity; the guards Near, Hatch, ListB, Board and Sit of 2.6(d) are not the guards of RestrictionSpacesOfStations §1.3; *tight* intervals (2.10) are neither tight strata nor tight sectors of other roadmaps; *reeds* (2.10) are radial families.
- **Pages and classes are hypotheses.** Rooted(z), Sync(z, U) and the page classes SectionPage, ColdPage, HotPage, TrayPage, DigitPage and Pages (RestrictionSpacesOfStationsPartII §§3.8–3.16) are hypotheses wherever they occur, named in each statement or in the standing data. No statement here takes the rendering contract of the family or any other deep term.
- **Statuses.** Each section and clause carries a status. *T1*: the route written is complete from Mathlib, the cited sections and earlier sections, every inequality it uses written out. *T2*: the statement is exact; the route names the steps of the collection's Lean proof in order with what each takes, the side conditions (comparisons of scales, closed in the library by tactics that display no inequality) being the library's. *Definitions*: a part that only defines. Every theorem of 1.1–2.10 other than the clauses 1.1(c′), 1.2(a′) and 1.5(a′) has a declaration with a closed term in the library file its section names and is proved in the collection's Lean development; nothing is built here. The clauses 1.1(c′), 1.2(a′) and 1.5(a′) and the Checks are written here.
- **Junk values.** desc(r, s, f; P) is the zero map when P fails (1.2(d)). s|(l, r) = s unless s.a ≤ l < r ≤ s.b (RestrictionSpacesOfStations §1.6(d)). res x = 0 when x is not moderate at G, and x/0 = 0 in R. In ℝˢ also x/0 = 0, and the internal logarithm has log 0 = 0 (Mathlib's conventions, transferred), so share(p, a, b) = 0 when a = 0 or b = 0 (2.6). The image r(⊥) of a relation is vert r, which is ⊥ exactly for single-valued r.
- **Conventions with witnesses.**
  - *Descent is the image, and the presentation reads (upper, lower).* In the finite-dimensional vector spaces with their dimension (HyperfiniteLengthCategoriesPartIII §§2.22(c) and 3.23), let X = K³ with basis e₁, e₂, e₃, U = ⟨e₁, e₂⟩, L = ⟨e₁⟩, X′ = K and r = {(a e₁ + b e₂, b)}. Then vert r = 0, range r = K, ker r = L and dom r = U, so r presents U/L, and dim X′ = 1 = dim U − dim L. The relation with the roles of U and L exchanged would need dom r = L and ker r = U ⊄ L: no relation has kernel larger than its domain.
  - *The share of an arc.* share(p, a, b) = log(b/a)/log p: at p = 3, share(3, 1, 3) = 1 and share(3, 1, √3) = 1/2, and share(3, √3, 3) = 1/2 = 1 − share(3, 1, √3), as 2.6(a) says for the complementary arc.
  - *Radial views use min.* P(x)∘P(y) = P(min(x, y)) (RestrictionSpacesOfStations §3.11(b)); on the arc [a, a·p], arc(p, x, a)(a) = 0 and arc(p, x, a)(a·p) = id (RestrictionSpacesOfStationsPartII §3.14(3)), so heat(p, x, U′, a, a) = 0 and heat(p, x, U′, a, a·p) = dim U′.
  - *The direction of the leakage.* leak(U, V) measures the part of U outside V: for a line U and V = K², leak(U, V) = 0 and leak(V, U) = 1.
- **Sources.** OAI26TSF (M2) is the manuscript *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields* and OAI26BSD (M1) the manuscript *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, cited by printed number and page; their statements are compared, never used. OAI26lib is the collection's formal library at commit 25d68c0, cited by path and declaration name in plain type, with ER = lean/OAI/NumberTheory/EllipticRank and RC = lean/OAI/NumberTheory/RankCircuits; these are the library's names, not Lean names of this roadmap. All three are machine-written and unrefereed.
- **Formal statements.** The four headline theorems of the Summary (descent, 1.1(c) and 1.2(b); the cold balance, 1.5(b); the exact balance, 2.8(f); the slot bindings, 2.9(c) and 2.10(d)) are about length categories at a scale with dimensions in a residue field, rolling actions and free bars, station plates with their pages, and synchronized cuts of rooted plates. HyperfiniteLengthCategories and its Parts II and III and RestrictionSpacesOfStations and its Parts II and III define these carriers, and neither the pinned Mathlib nor the pinned Tau Ceti has them. The companion Lean file names each headline in its docstring with the carriers it lacks and states nothing in their place.

## Layer 1: Subquotients presented by relations

A relation that is single-valued and onto presents its target as a subquotient U/L of its source. This layer develops the calculus of such presentations inside one length category: the descent of subobjects with its exact dimension formula (1.1), the descent of maps with their images, kernels, ranks and preimages (1.2), restriction, push-forward, products, maps into many targets and the stitches that present the subquotients of a wire (1.3), and the passage of mounts, drips, rolls, free bars and wraps to a presented subquotient (1.4). It ends with two statements used beside the calculus (1.5): when a reduction commutes with a join, and the cold balance, which derives clause (2) of the cold page from weaker hypotheses. Throughout, C is a length category at G with signature kx (HyperfiniteLengthCategoriesPartIII §2.4), and X, X′, Y, Y′, Z, Z′, W, W′ are objects of C.

### 1.1 Relations presenting a subquotient; descent of subobjects

Let r be a relation from X to X′ (HyperfiniteLengthCategoriesPartIII §3.11), and L, U, D, E subobjects of X. For elements x of X and x′ of X′ at a precision o, r *matches* x to x′, written x ~_r x′ or x ~ x′, if pair(x, x′) ∈ r. r is a *partial surjection* if vert r = ⊥ and range r = ⊤: every x is matched to at most one x′, and every x′ is matched. r *presents X′ as the subquotient U/L*, for short *r presents U/L*, if r is a partial surjection with ker r = L and dom r = U. The *descent* of D is its image r(D) = range(r ⊓ (D × ⊤)) (HyperfiniteLengthCategoriesPartIII §3.11(a)), legal in r and D.

**Statement.**

(a) 0 ~ 0; if x ~ x′ and y ~ y′, then x + y ~ x′ + y′, −x ~ −x′ and x − y ~ x′ − y′; x ~ x′ gives x ∈ dom r; x ~ x′ and y ~ x′ give x − y ∈ ker r. If r is a partial surjection: every x′ is matched by some x; x ~ x′ and x ~ y′ give x′ = y′; r presents dom r/ker r; and for x ~ x′ and every subobject D′ of X′, x ∈ r⁻¹(D′) if and only if x′ ∈ D′.

(b) *Criterion.* Suppose that, at the finest precision, x ~ x′ and x ~ y′ give x′ = y′, every x′ is matched by some x, x ~ 0 holds exactly when x ∈ L, and x is matched to some x′ exactly when x ∈ U. Then r presents U/L.

(c) Let r present U/L. Then x ~ 0 if and only if x ∈ L; x ~ x′ gives x ∈ U; every x ∈ U is matched; and for x ~ x′, x ∈ L if and only if x′ = 0, and x′ ∈ r(D) if and only if x ∈ D ⊔ L. D ↦ r(D) is monotone, r(U) = ⊤ and r(U ⊓ D) = r(D). Moreover

    dim r(D) = dim(D ⊓ U) − dim(D ⊓ L),    dim X′ = dim U − dim L,
    dim X′ − dim r(D) = leak(U, D) − leak(L, D),

and if U ⊓ (D ⊔ E) ≤ (U ⊓ D) ⊔ (U ⊓ E), then r(D ⊔ E) = r(D) ⊔ r(E).

(c′) *Every relation.* For every relation r from X to X′ and all subobjects D, E of X,

    dim r(D) + dim(D ⊓ ker r) = dim(D ⊓ dom r) + dim vert r;

in particular dim range r + dim ker r = dim dom r + dim vert r, and r(⊥) = vert r. If dom r ⊓ (D ⊔ E) ≤ (dom r ⊓ D) ⊔ (dom r ⊓ E), in particular if D ≤ dom r, then r(D ⊔ E) = r(D) ⊔ r(E). The dimension formula of (c) is the case vert r = ⊥, and its join clause the case dom r = U.

Route (T1).
- (a) r is a subobject of X × X′, closed under 0, sums and negatives, with the memberships of HyperfiniteLengthCategoriesPartIII §3.11(a), and pair is additive (HyperfiniteLengthCategoriesPartIII §3.10(b)). x ~ x′ is a witness of x ∈ dom r; x − y ~ x′ − x′ = 0 puts x − y in ker r. vert r = ⊥ says that 0 ~ y′ forces y′ = 0, which with subtraction is single-valuedness; range r = ⊤ is surjectivity. If x ∈ r⁻¹(D′), some y′ ∈ D′ has x ~ y′, and y′ = x′; conversely x′ ∈ D′ is a witness.
- (b) Single-valuedness with 0 ~ 0 gives vert r = ⊥; the other hypotheses identify range r, ker r and dom r at the finest precision, hence as subobjects (HyperfiniteLengthCategoriesPartIII §3.9(b)).
- (c) Memberships as in (a): if y ∈ D and y ~ x′ with x ~ x′, then x − y ∈ L, so x ∈ D ⊔ L; conversely x = y + l with y ∈ D and l ∈ L gives y ~ x′. r(U) = ⊤ by surjectivity, every matched x lying in U; r(U ⊓ D) = r(D) for the same reason. Dimension: t = r ⊓ (D × ⊤) has, by its memberships, ker t = D ⊓ L, dom t = D ⊓ U, vert t = vert r = ⊥ (as 0 ∈ D) and range t = r(D), and HyperfiniteLengthCategoriesPartIII §3.11(b) gives dim vert t + dim dom t = dim t = dim ker t + dim range t. D = ⊤ gives dim X′, as r(⊤) = range r = ⊤. The leak form: leak(U, D) − leak(L, D) = dim U − dim(U ⊓ D) − dim L + dim(L ⊓ D) = dim X′ − dim r(D). Joins: r(D) ⊔ r(E) ≤ r(D ⊔ E) by monotonicity; an x ∈ D ⊔ E matched to x′ lies in U ⊓ (D ⊔ E), so x = d + e with d ∈ U ⊓ D and e ∈ U ⊓ E; d ~ d′ for some d′, so e ~ x′ − d′, and x′ = d′ + (x′ − d′) ∈ r(D) ⊔ r(E).
- (c′) The same t = r ⊓ (D × ⊤) has vert t = vert r (as 0 ∈ D), dom t = D ⊓ dom r, ker t = D ⊓ ker r and range t = r(D); HyperfiniteLengthCategoriesPartIII §3.11(b) gives the formula, and D = ⊤ the second one; r(⊥) consists of the y′ with 0 ~ y′, which is vert r. Joins: the route of (c) with dom r in place of U, which uses only that matches add and subtract. If D ≤ dom r, the modular law (HyperfiniteLengthCategoriesPartIII §3.9(b)) gives dom r ⊓ (D ⊔ E) = D ⊔ (dom r ⊓ E) = (dom r ⊓ D) ⊔ (dom r ⊓ E).

*Needs:* the sections of HyperfiniteLengthCategoriesPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib ER/Rebase/Frames.lean (Trace, Match with zero, add, neg, sub, dom, diff; Partial with lift, eq, frame, pull_iff; Frames; Trace.down, mem_down, down_mono; Frames.of_match, Frames.lower, Frames.upper, Frames.post, Frames.lower_iff, Frames.down, Frames.down_iff, Frames.dim_down, Frames.dim); ER/Rebase/ThroughImage.lean (Frames.down_cap, Frames.cost); ER/Rebase/ThroughPre.lean (Frames.down_sup). The library calls a relation a trace, a partial surjection Partial, "presents U/L" Frames and the descent Trace.down. The clause (c′) is written here; its dimension formula is the route of Frames.dim_down without the hypothesis vert r = ⊥.

Comparison. OAI26BSD, in the proof of Theorem 3.80 in §3.7.5 (p. 103), restricts a predicate W to the subquotient between two cuts as ((W ∩ U) + D′)/D′, inside one ambient category; here any object presented by a relation is a subquotient. OAI26TSF Theorem 18.10(3) (p. 490) descends cuts with lengths taken as standard parts of fractions; here descent is exact and lengths stay in R. For modules over a ring, (c) is the second isomorphism theorem ((U ⊓ D) + L)/L ≅ (U ⊓ D)/(L ⊓ D) (Mathlib `LinearMap.quotientInfEquivSupQuotient`), and a single-valued submodule of a product is the graph of a partial linear map (Mathlib `Submodule.toLinearPMap`). In an abelian category, a relation presenting X′ as U/L gives a subquotient presentation of X′ inside X in the sense of SpectralSequencesAndConvergence §1.1 (Tau Ceti `TauCeti.SubquotientPresentation`): as vert r = ⊥, the first projection carries r isomorphically onto U, and the second projection, onto X′, then has kernel L; that section's order isomorphism from the subobjects of X′ onto the interval [L, U], the preimage along the projection, is D′ ↦ r⁻¹(D′). InterpolationAtRetainedPlacesPartIV §0.27 proves the second isomorphism theorem for two zones Y and T of a wire, the identity inducing a bijection from Y/(Y ⊓ T) to (Y ⊔ T)/T. These are comparisons: the length categories of HyperfiniteLengthCategoriesPartIII are not presented as abelian or module categories, and the calculus here is written from HyperfiniteLengthCategoriesPartIII §§3.9–3.14. InternalWeakCurvesPartII plans its portals as spans whose relation is a relation in the sense here.

*Status:* definitions; (a)–(c) T1; (c′) T1, written here.

**Checks.**
- *A computed descent.* For X = k³ over a field k, U = ⟨e₁, e₂⟩, L = ⟨e₁⟩ and r = {(a e₁ + b e₂, b)} presenting k as U/L (Conventions): at D = ⟨e₁ + e₂⟩, D ⊓ U = D and D ⊓ L = 0, so dim r(D) = 1, and indeed r(D) = k; at D = ⟨e₂ + e₃⟩, D ⊓ U = 0, so dim r(D) = 0, and the leak form reads 1 − 0 = (2 − 0) − (1 − 0). The formula dim D − dim(D ⊓ L), which forgets U, would give 1 there.
- *The join clause needs its hypothesis.* In X = k², let r = {(a e₁, a)} present k as ⟨e₁⟩/0. For D = ⟨e₂⟩ and E = ⟨e₁ + e₂⟩, D ⊓ U = E ⊓ U = 0, so r(D) = r(E) = 0, while D ⊔ E = k² and r(D ⊔ E) = r(U) = k. Here U ⊓ (D ⊔ E) = U is not below (U ⊓ D) ⊔ (U ⊓ E) = 0.
- *The vertical term of (c′).* For the full relation r = k × k from k to k, vert r = dom r = ker r = k. At D = ⊥, r(⊥) = k and (c′) reads 1 + 0 = 0 + 1; at D = ⊤ it reads 1 + 1 = 1 + 1. Without the term dim vert r the formula would give dim r(⊥) = 0. The full relation is not single-valued, so it presents nothing.

### 1.2 Descent of maps

Let r be a relation from X to X′, s one from Y to Y′ and t one from Z to Z′, and let f : X → Y and f′ : X′ → Y′ be maps (HyperfiniteLengthCategoriesPartIII §3.12). f *descends to f′ along (r, s)* if r and s are partial surjections and x ~_r x′ gives f(x) ~_s f′(x′) at every precision. f *respects (r, s)* if r and s are partial surjections, f(dom r) ≤ dom s and f(ker r) ≤ ker s.

**Statement.**

(a) Let r, s and t be partial surjections. id descends to id along (r, r), and 0 to 0 along (r, s). If f descends to f′ and to g′ along (r, s), then f′ = g′; so f = 0 gives f′ = 0, and if id descends to f′ along (r, r), then f′ = id. If f descends to f′ and g to g′ along (r, s), then f + g descends to f′ + g′ and f − g to f′ − g′. If f descends to f′ along (r, s) and g : Z → X to g′ along (t, r), then f∘g descends to f′∘g′ along (t, s). If f descends to f′ along (r, s), then f′(r(D)) ≤ s(f(D)) and r(f⁻¹E) ≤ f′⁻¹(s(E)) for every subobject D of X and E of Y.

(a′) *Without partiality.* Say that (f, f′) *keeps matching* along relations r and s if x ~_r x′ gives f(x) ~_s f′(x′) at every precision; f descends to f′ along (r, s) exactly when (f, f′) keeps matching and r and s are partial surjections. (id, id) and (0, 0) keep matching; the pairs that keep matching along (r, s) are closed under sums, negatives and differences; if (f, f′) keeps matching along (r, s) and (g, g′) along (t, r), then (f∘g, f′∘g′) keeps matching along (t, s); and keeping matching gives f′(r(D)) ≤ s(f(D)) and r(f⁻¹E) ≤ f′⁻¹(s(E)). If moreover vert s = ⊥ and D ≤ dom r, then f′(r(D)) = s(f(D)).

(b) Let f descend to f′ along (r, s) and r present U/L. Then f′(r(D)) = s(f(D)) for D ≤ U, and range f′ = s(f(U)). Let also s present V/K. Then f(U) ≤ V and f(L) ≤ K; f(U) = V gives that f′ is surjective; if f(U) ⊓ K ≤ f(L), then ker f′ = r(ker f) and rank f′ = dim f(U) − dim f(L); if f(U) = V ⊓ range f, then range f′ = s(range f); if f(L) = K, then f′⁻¹(s(E)) = r(f⁻¹E) for every subobject E of Y; and if f is injective, dim L = dim K and dim U = dim V, then f′ is bijective.

(c) Let f : X → X descend to f′ along (r, r). If f is injective, f′ is bijective. If f(D) ≤ D for every subobject D of X, then f′(D′) ≤ D′ for every subobject D′ of X′. If f is a projector (RestrictionSpacesOfStations §3.11(a)) and f(D) ≤ D, then f′⁻¹(r(D)) = r(f⁻¹D). If r presents U/L and f is a projector, then rank f′ = dim f(U) − dim f(L).

(d) If r presents U/L, s presents V/K, f(L) ≤ K and f(U) ≤ V, then f respects (r, s). If f respects (r, s), the composite relation s∘graph(f)∘r⁻¹ (HyperfiniteLengthCategoriesPartIII §3.11(a)) is a graph at the finest precision. For a proposition P and a proof that P gives that f respects (r, s), the *descended map* desc(r, s, f; P) : X′ → Y′ is the map with that graph if P holds, and 0 otherwise. desc is legal in all its arguments, and under P the map f descends to desc(r, s, f; P) along (r, s).

Route (T1).
- (a) Uniqueness: lift x′ to some x ~ x′ (1.1(a)); f(x) ~_s f′(x′) and f(x) ~_s g′(x′), so f′(x′) = g′(x′) by single-valuedness of s at the finest precision, and maps that agree there are equal (HyperfiniteLengthCategoriesPartIII §3.12(a)). Sums, differences and composites by 1.1(a). Inclusions: an element f′(x′) with x ∈ D and x ~ x′ is matched by f(x) ∈ f(D); and if x ~ x′ with f(x) ∈ E, then f(x) ~ f′(x′) puts f′(x′) in s(E).
- (a′) The routes of (a) other than uniqueness use only 1.1(a) for arbitrary relations. Equality: an element y′ of s(f(D)) has f(x) ~_s y′ with x ∈ D ≤ dom r, so x ~_r x′ for some x′, f(x) ~_s f′(x′), and y′ = f′(x′) as vert s = ⊥.
- (b) Images: ≤ is (a), ≥ is the equality of (a′) with D ≤ U = dom r; range f′ = f′(r(U)) = s(f(U)) by 1.1(c). f(U) ≤ V and f(L) ≤ K: a matched x has f(x) matched, and x ~ 0 gives f(x) ~ 0. Surjectivity: rank f′ = dim s(V) = dim Y′ (1.1(c)) and HyperfiniteLengthCategoriesPartIII §3.13(a). Kernel: r(ker f) ≤ ker f′ by (a); if f′(x′) = 0 with x ~ x′, then f(x) ∈ f(U) ⊓ K ≤ f(L), so f(x) = f(y) with y ∈ L, and x − y ∈ ker f matches x′. Rank: 1.1(c) for s at D = f(U) gives dim(f(U) ⊓ V) − dim(f(U) ⊓ K) = dim f(U) − dim f(L), as f(U) ≤ V and f(U) ⊓ K = f(L). Range: s(range f) = s(V ⊓ range f) = s(f(U)) by 1.1(c). Preimages: ≥ is (a); if f′(x′) ∈ s(E) and x ~ x′, then f(x) ∈ E ⊔ K = E ⊔ f(L) by 1.1(c), so f(x) = e + f(l) with e ∈ E and l ∈ L, and x − l ∈ f⁻¹E matches x′. Bijectivity: dim f(U) = dim U = dim V with f(U) ≤ V gives f(U) = V, and likewise f(L) = K (HyperfiniteLengthCategoriesPartIII §§3.9(c) and 3.13(a)); so f′ is surjective and ker f′ = r(ker f) = r(⊥) = ⊥.
- (c) r presents dom r/ker r (1.1(a)), and (b) applies with s = r. For injective f, f(dom r) ≤ dom r and f(ker r) ≤ ker r are equalities by dimensions, which gives the hypotheses of the surjectivity and kernel clauses, with r(ker f) = r(⊥) = ⊥. If f(D) ≤ D for all D, then for D′ ≤ X′, f′(D′) = f′(r(r⁻¹D′)) ≤ r(f(r⁻¹D′)) ≤ r(r⁻¹D′) = D′ (1.1(a) and (c)). Projector preimages: ≥ is (a); if f′(x′) ∈ r(D) with x ~ x′, then f(x) ∈ D ⊔ ker r (1.1(c)), f(x) = d + l, and as f∘f = f, f(x − f(l)) = f(d) ∈ D while f(l) ∈ f(ker r) ≤ ker r, so x − f(l) ∈ f⁻¹D matches x′. Projector rank: by (b), as f(U) ⊓ L ≤ range f ⊓ L ≤ f(L) (RestrictionSpacesOfStations §3.11(a)).
- (d) Respecting is the pair of inclusions. The composite relation relates x′ to y′ when some x ~_r x′ has f(x) ~_s y′; every x′ has such a y′ (lift x′; f(x) ∈ f(U) ≤ dom s is matched), and two choices differ by an element matched to 0: x − y ∈ ker r gives f(x − y) ∈ ker s, so y′ − z′ = 0 by single-valuedness of s. A graph gives a map (HyperfiniteLengthCategoriesPartIII §§3.11(d) and 3.12(a)); the definition by cases on P is legal (HyperfiniteLengthCategories §4.11), and the graph's memberships give the descent.

*Needs:* 1.1; RestrictionSpacesOfStations §3.11; and the sections of HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib ER/Rebase/Frames.lean (Sends and DomLower, the definitions of descent and of the pair of inclusions); ER/Rebase/Send.lean (the lemmas of Sends: id, zero, eq, zero_of, add, sub, comp, high, low, down_le, image_down, range, surj, ker, dim_range; Preserves, Preserves.between, Preserves.graph, etch, etch_spec); ER/Rebase/ThroughImage.lean (Sends.range_down, Sends.central); ER/Rebase/ThroughPre.lean (Sends.down_pre, Sends.preimage, Sends.pre_projector, Sends.projector_dim); ER/Rebase/Couple.lean (Sends.bij, Sends.auto, Sends.self). The library's Sends is "descends along", Preserves is "respects" and etch is desc. The clause (a′) is written here.

Comparison. For modules, (b) is the map U/L → V/K induced by f with its kernel and range (Mathlib `Submodule.mapQ`, `Submodule.ker_mapQ`, `Submodule.range_mapQ`). In an abelian category, desc is the induced map of Tau Ceti `TauCeti.SubquotientPresentation.mapInduced`, with its uniqueness and composites (SpectralSequencesAndConvergence §1.2 uses such induced maps for the pages), and the inclusions f(U) ≤ V and f(L) ≤ K of (b) and (d) are its two hypotheses. DimensionModulesAndDefinableSubspaces §§3.4, 4.1 and 4.6 state the Galois connection, modularity and rank–nullity for strict calculi; no section of it is applied here, the length categories of HyperfiniteLengthCategoriesPartIII not being presented as strict calculi.

*Status:* definitions; (a)–(d) T1; (a′) T1, written here.

**Checks.**
- *Images of subobjects outside U.* In X = Y = k², let r = s = {(a e₁, a)} present k as ⟨e₁⟩/0, and let f(e₁) = f(e₂) = e₁. Then f descends to f′ = id of k. For D = ⟨e₂⟩, r(D) = 0, so f′(r(D)) = 0, while f(D) = ⟨e₁⟩ and s(f(D)) = k: the inclusion of (a) is strict, and the equality of (b) needs D ≤ U.
- *The kernel clause needs f(U) ⊓ K ≤ f(L).* Let r = id of k present k/0 and s = k × 0 present the zero object as k/k. Then f = id descends to f′ = 0 : k → 0. Here f(U) ⊓ K = k is not below f(L) = 0, and indeed ker f′ = k while r(ker f) = 0, and rank f′ = 0 while dim f(U) − dim f(L) = 1.
- *Projectors.* Let r present k as k²/⟨e₁⟩ by (a, b) ↦ b. The projector p(a, b) = (0, b) descends to id of k, with rank 1 = dim p(k²) − dim p(⟨e₁⟩) = 1 − 0; the projector q(a, b) = (a, 0) descends to 0, with rank 0 = 1 − 1.
- *The junk value of desc.* If P fails, desc(r, s, f; P) = 0 even when f respects (r, s); so desc agrees with the descended map only under P.

### 1.3 Restriction, push-forward, products, many targets, stitches

Notation of 1.1 and 1.2.

**Statement.**

(a) For subobjects S ≤ X and S′ ≤ X′, the restriction r|(S, S′) = (inc × inc)⁻¹(r) is a relation from the object S to the object S′ (HyperfiniteLengthCategoriesPartIII §3.14(a)), with x ~ x′ there exactly when inc x ~_r inc x′. For maps f : X → Y and f′ : X′ → Y′, the push-forward r(f, f′) = (f × f′)(r) is a relation from Y to Y′, with y ~ y′ exactly when y = f(x) and y′ = f′(x′) for some x ~_r x′. If r presents U/L and r(S) = S′, then r|(S, S′) presents inc⁻¹U/inc⁻¹L. If r presents U/L, r(ker f) = ker f′ and f′ is surjective, then r(f, f′) presents f(U)/f(L).

(b) *Products.* The product relation r × s = (fst × fst)⁻¹(r) ⊓ (snd × snd)⁻¹(s), from X × Y to X′ × Y′, matches coordinatewise. If r presents U/L and s presents V/K, then r × s presents (U × V)/(L × K); products of partial surjections are partial surjections. If f : X → Y descends to f′ along (r, s) and g : X → Z to g′ along (r, t), then ⟨f, g⟩ descends to ⟨f′, g′⟩ along (r, s × t). If f : X → Y descends to f′ along (r, s) and g : Z → Y to g′ along (t, s), then copair(f, g) descends to copair(f′, g′) along (r × t, s).

(c) *Many targets.* Let I be an internal type of the lowest universe, small at G (HyperfiniteLengthCategoriesPartII §2.7), Y and Y′ legal families of objects over I, and K_i ≤ Y_i, f_i : X → Y_i and f′_i : X′ → Y′_i legal families. If r presents U/L, if at the finest precision x ~_r x′ gives, for every i, that f_i(x) ∈ K_i if and only if f′_i(x′) = 0, if Π_i f_i is injective and if dim Π_i K_i = dim L, then Π_i f′_i is injective.

(d) *Stitches.* For zones D ≤ N of the wire of X, sheet(X, D, N) is the object (wire of X, N, D) of HyperfiniteLengthCategoriesPartIII §3.9(a), the subquotient N/D of that wire. For U ≤ X, stitch(U) is the hull in X × sheet(X, D, N) (HyperfiniteLengthCategoriesPartIII §3.9(d)) of the image of the zone of U under the diagonal pin map a ↦ (a, a); it is legal. For a relation r from X to sheet(X, D, N), Anchor(r, L, U) means: zone L = zone U ⊓ D; N = zone U ⊔ D; and, at every precision, x ~_r x′ exactly when x = view_X(a) and x′ = view_sheet(a) for some pin a ∈ zone U.
- If zone L = zone U ⊓ D and N = zone U ⊔ D, then Anchor(stitch(U), L, U).
- Anchor(r, L, U) gives zone U ≤ N, den X ≤ D, that r presents U/L, and zone r(T) = (zone U ⊓ zone T) ⊔ D for every T ≤ X.
- Let also Anchor(s, K, V) hold for a relation s from Y to sheet(Y, F, M), and let w be a wire arrow that descends from X to Y (HyperfiniteLengthCategoriesPartIII §3.10(a)) with w(D) ≤ F and w(U) ≤ V for its map. Then w also descends from sheet(X, D, N) to sheet(Y, F, M), and the map of w on X descends along (r, s) to its map on the sheets.
- *Sector projection.* For a sector σ = (lo ≤ hi) of X (HyperfiniteLengthCategoriesPartVI §4.14), the sector projection is the relation stitch(hi) from X to obj(σ) = sheet(X, zone lo, zone hi). It presents hi/lo, and the image of T ≤ X under it is down(T) of HyperfiniteLengthCategoriesPartVI §4.14: both have the zone (zone hi ⊓ zone T) ⊔ zone lo. For it, 1.1(c) gives back dim obj(σ) = dim hi − dim lo and dim down(T) = dim(T ⊓ hi) − dim(T ⊓ lo) of HyperfiniteLengthCategoriesPartVI §4.14(a).
- *Products.* For zones, (A ⊔ B) × (D ⊔ E) = (A × D) ⊔ (B × E). Anchor(r, L, U) to sheet(X, D, N) and Anchor(s, K, V) to sheet(Y, E, M) give Anchor(r × s, L × K, U × V) to sheet(X × Y, D × E, N × M).

Route (T1).
- (a), (b) The criterion 1.1(b), with the memberships of images and preimages of relations and of products (HyperfiniteLengthCategoriesPartIII §§3.10(b), 3.11, 3.12 and 3.14). For the push-forward: if f(x) = f(z) with x ~ x′ and z ~ z′, then x − z ∈ ker f matches x′ − z′, so x′ − z′ ∈ r(ker f) = ker f′ and f′(x′) = f′(z′); y ~ 0 means y = f(x) with x ~ x′ and x′ ∈ ker f′ = r(ker f), so x′ is matched by some k ∈ ker f, x − k ∈ L and y = f(x − k) ∈ f(L).
- (c) For x ∈ L, x ~ 0, so every f_i(x) ∈ K_i, and (Π f)(L) ≤ Π K (HyperfiniteLengthCategoriesPartIII §4.15(d)); as Π f is injective, dim (Π f)(L) = dim L = dim Π K, so (Π f)(L) = Π K (HyperfiniteLengthCategoriesPartIII §§3.9(c) and 3.13(a)). If (Π f′)(x′) = 0 and x ~ x′, then (Π f)(x) ∈ Π K = (Π f)(L), so x ∈ L by injectivity, and x′ = 0 by 1.1(c).
- (d) By 1.1(b): pins a, b of zone U with equal views in X differ by an element of den X ≤ zone L ≤ D, so their views in the sheet agree; view_sheet(a) = 0 exactly when a ∈ D, and zone U ⊓ D = zone L; every element of the sheet is view(u + d) = view(u) with u ∈ zone U and d ∈ D, as N = zone U ⊔ D. The zone of r(T) by the same memberships. Wire arrows: w(N) = w(zone U ⊔ D) ≤ zone V ⊔ F = M, and the descent along (r, s) by the memberships of Anchor. The sector projection: up(down T) = (T ⊓ hi) ⊔ lo (HyperfiniteLengthCategoriesPartVI §4.14(a)) has the zone of the formula above. Products zonewise (HyperfiniteLengthCategoriesPartIII §3.10(b)).

*Needs:* 1.1; 1.2; and the sections of HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII and HyperfiniteLengthCategoriesPartVI that the Dependencies of this layer list for this section.

Locators: OAI26lib ER/Rebase/SubTrace.lean (Trace.on, Trace.off, on_match, off_match, on_frames, off_frames); ER/Rebase/Couple.lean (couple, Frames.prod, Partial.prod, Sends.pair, Sends.copair); ER/Rebase/Many.lean (Frames.pi_inj); ER/Rebase/Stitch.lean (sheetObj, stitch, Anchor, Anchor.mk_stitch, Anchor.top, Anchor.den, Anchor.post, Anchor.frames, Anchor.down_zone, Anchor.sends_wire, stone, stone_frames); ER/Rebase/Duo.lean (join_pair, Anchor.prod). The library calls the product relation couple and the sector projection stone.

*Status:* definitions; (a)–(d) T1.

**Checks.**
- *Restriction to a line.* Let r present k as k²/⟨e₁⟩ by (a, b) ↦ b. For S = ⟨e₁ + e₂⟩ and S′ = r(S) = k, r|(S, S′) presents S/(S ⊓ ⟨e₁⟩) = S/0, of dimension 1 = dim S′. For S = ⟨e₁⟩, r(S) = 0, and r|(S, 0) presents S/S, of dimension 0.
- *A sector of k³.* For lo = ⟨e₁⟩ ≤ hi = ⟨e₁, e₂⟩, dim obj(σ) = 2 − 1 = 1; down(T) has dimension dim(T ⊓ hi) − dim(T ⊓ lo), which is 1 − 0 = 1 at T = ⟨e₁ + e₂⟩ and 0 − 0 = 0 at T = ⟨e₂ + e₃⟩, the values of the first Check of 1.1.
- *(c) needs dim Π_i K_i = dim L.* Let I be one point, r = id of k present k/0, f = id of k, f′ = 0 and K = k. Then f(x) ∈ K always and f′(x′) = 0 always, f is injective, but dim K = 1 ≠ 0 = dim L, and f′ = 0 is not injective.

### 1.4 Ports, rolls and wraps under descent

Notation of 1.1–1.3. For subobjects S ≤ X and S′ ≤ X′, maps π : S → Y and π′ : S′ → Y′ from the objects S and S′, and a relation s from Y to Y′, π *ports to* π′ along (r, s), written Ported(r, s, π, π′), if r(S) = S′ and π descends to π′ along (r|(S, S′), s).

**Statement.**

(a) Let Ported(r, s, π, π′) and Ported(r₁, s₁, ψ, ψ′), where ψ : T → W with T ≤ Z, r₁ is a relation from Z to Z′ and s₁ one from W to W′. If f : X → Z descends to f′ along (r, r₁), g : Y → W descends to g′ along (s, s₁), and Mounts(f, g, π, ψ) (RestrictionSpacesOfStationsPartII §3.12), then Mounts(f′, g′, π′, ψ′). If Ported(r, s, π, π′), r presents U/L and L ≤ D ≤ U, then drip(π′, r(D)) = s(drip(π, D)) (RestrictionSpacesOfStationsPartII §5.20(a)).

(b) Let C carry a rolling action (RestrictionSpacesOfStations §2.8). Then x ~_r x′ gives ρ_d(x) ~_r ρ_d(x′). Let r present U/L.
- If U ⊓ Im_d(X) = ρ_d(U), then r(Im_d X) = Im_d(X′).
- Free(X, B, k), Free(L, B, m) and Free(U, B, n) give Free(X′, B, n − m).
- Let π be a wrap of length B (RestrictionSpacesOfStationsPartII §5.20(b)), X and U free of bar 2B (of any masses) and r(S) = S′. Then the image of ker π under r|(S, S′) is Im_B(S′). If π′ is also a wrap of length B, then the push-forward of r|(S, S′) along (π, π′) presents Y′ as drip(π, U)/drip(π, L), and π ports to π′ along it.
- If Ported(r, s, π, π′), s presents drip(π, U)/drip(π, L), π is a wrap of length B and X and U are free of bar 2B, then π′ is a wrap of length B.

(c) For every map f : X → Y and U ≤ X, dim f(U) = leak(U, ker f), which is HyperfiniteLengthCategoriesPartIII §3.12(d) at V = ⊥, cited here for the form used below. Let C carry a rolling action, f : X → Y and g : Z → W maps, S ≤ X and T ≤ Y, and π : S → Z and ψ : T → W maps with Mounts(f, g, π, ψ), ψ a wrap of length B. Then dim g(drip(π, U)) = leak(f(S ⊓ U), ρ_B(T)). If moreover X and Y are free of bar 2B, 0 ≤ A ≤ B, S = Im_A(X), T = Im_A(Y) and U is free of bar 2B, then dim g(drip(π, U)) = dim ρ_B(f(U)).

Route (T1).
- (a) Lift an element x′ of S′ to x ∈ S with x ~ x′ (1.1(a) for r|(S, S′), which is onto by r(S) = S′). The mount gives y ∈ T with y = f(x) and ψ(y) = g(π(x)) (RestrictionSpacesOfStationsPartII §5.20(a)); then y ~_(r₁) f′(x′), so f′(x′) lies in the image of T, and descending along r₁|(T, T′) gives ψ(y) ~_(s₁) ψ′(f′(x′)), while ψ(y) = g(π(x)) ~_(s₁) g′(π′(x′)); single-valuedness of s₁ gives ψ′(f′(x′)) = g′(π′(x′)), and the converse criterion of RestrictionSpacesOfStationsPartII §5.20(a) gives the mount. Drips: S′ ⊓ r(D) is the image of S ⊓ D under r|(S, S′), since an element of S′ is matched by some y ∈ S, and it lies in r(D) exactly when y ∈ D ⊔ L = D (1.1(c)); 1.2(b) for π along (r|(S, S′), s), whose source relation presents inc⁻¹U/inc⁻¹L (1.3(a)), gives π′(S′ ⊓ r(D)) = s(π(S ⊓ D)).
- (b) A relation is a subobject of X × X′, every subobject is stable under the rolls, and the rolls of X × X′ act coordinatewise (RestrictionSpacesOfStations §2.8(a), (b) and (e)). Im_d: r(Im_d X) = r(U ⊓ Im_d X) = r(ρ_d U) (1.1(c)), and r(ρ_d U) = ρ_d(r(U)) = Im_d(X′) by the matching of rolls. Freeness: U and L are free in X free, so U ⊓ Im_d(X) = ρ_d(U) and L ⊓ Im_d(X) = ρ_d(L) (RestrictionSpacesOfStations §2.9(a)); by 1.1(c), dim Im_d(X′) = dim ρ_d(U) − dim ρ_d(L) = (B − d⁺)⁺·(n − m) for every d, which is Free(X′, B, n − m). Wraps: ker π = Im_B(S), and (S ⊓ U) ⊓ Im_B(S) = ρ_B(S ⊓ U) (RestrictionSpacesOfStationsPartII §5.20(b)), so the first claim for r|(S, S′), which presents inc⁻¹U/inc⁻¹L (1.3(a)), gives the image Im_B(S′). The push-forward presents its target by 1.3(a), as ker π′ = Im_B(S′) and π′ is onto, and π descends along it by its matching. For the last claim: π′ is onto by 1.2(b), since π(inc⁻¹U) = drip(π, U); Im_B(X′) = r(Im_B X) ≤ r(S) = S′ by the first claim; and ker π′ is the image of ker π = Im_B(S) under r|(S, S′) by 1.2(b), whose hypothesis holds as K = drip(π, L) = π(inc⁻¹L), and that image is Im_B(S′).
- (c) The first claim: D(f(U), ⊥) = D(U, f⁻¹(⊥)) (HyperfiniteLengthCategoriesPartIII §3.12(d)), that is, dim f(U) = dim U − dim(U ⊓ ker f) = leak(U, ker f), which is also rank–nullity (HyperfiniteLengthCategoriesPartIII §3.12(c)). Under the mount, g(drip(π, U)) = g(π(S ⊓ U)) = ψ(f(S ⊓ U)), and ker ψ = Im_B(T) = ρ_B(T), so the first claim for ψ on the object T gives the leak, inclusions being injective (HyperfiniteLengthCategoriesPartIII §3.14(a)). Crops: ρ_B(T) = Im_(A+B)(Y) = Ker_(B−A)(Y), as Y is free of bar 2B (RestrictionSpacesOfStations §§2.8(b) and 2.9(a)); S ⊓ U = ρ_A(U) (RestrictionSpacesOfStations §2.9(a)); f(ρ_A U) = ρ_A(f U) (RestrictionSpacesOfStations §2.8(e)); and leak(ρ_A(f U), Ker_(B−A)) = dim ρ_(B−A)(ρ_A(f U)) = dim ρ_B(f U) (RestrictionSpacesOfStations §2.8(d)).

*Needs:* 1.1; 1.2; 1.3; RestrictionSpacesOfStations §§2.8 and 2.9; RestrictionSpacesOfStationsPartII §§3.12 and 5.20; and the sections of HyperfiniteLengthCategoriesPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib ER/Rebase/Port.lean (Ported, Ported.mount, Ported.drip_down, Match.roll, Frames.roll_down, Frames.free, Frames.drip_ker, Frames.drip_frames, Ported.wrap); ER/Rebase/Half.lean (dim_image_leak, Mounts.dim_drip, dim_crop).

*Status:* definitions; (a)–(c) T1, the first claim of (c) being HyperfiniteLengthCategoriesPartIII §3.12(d).

**Checks.**
- *A free quotient in the classical model.* With ρ_d multiplication by p^d (d ∈ ℕ) and dimension the length, X = (ℤ/p²)² is free of bar 2 and mass 2, L = ℤ/p² ⊕ 0 free of bar 2 and mass 1, U = X, and r the projection onto X/L ≅ ℤ/p² presents U/L; X′ is free of bar 2 and mass 2 − 1 = 1, as (b) says.
- *Freeness of L is needed.* For L = pℤ/p² ⊕ 0, of length 1 with ρ_1(L) = 0, no m gives Free(L, 2, m) (that would need dim L = 2m and dim ρ_1(L) = m); and X/L ≅ ℤ/p ⊕ ℤ/p² has length 3 and Im_1 of length 1, so it is free of bar 2 for no mass.
- *The leak form at a mount.* For f the identity of X = ℤ/p⁴, S = T = Im_1(X) = pX, π = ψ the crop projection of S onto S/p²S, a wrap of length 2, and g the identity of S/p²S: Mounts(f, g, π, ψ) holds, and dim g(drip(π, X)) = 2 = leak(pX, p³X) = 3 − 1; at A = 1, B = 2 the crop form gives dim ρ_2(X) = 2 as well.

### 1.5 Joins of reductions; balance of cold evaluations

**Statement.**

(a) Let C, H and red be the reduction data of a gauge (RestrictionSpacesOfStations §5.17), p a label and A, B zones of one wire of C. If red_p(A ⊓ B) = red_p(A) ⊓ red_p(B), then red_p(A ⊔ B) = red_p(A) ⊔ red_p(B). For cold zones L, U, E, T and hot zones l, u, e, t of one wire with L = U ⊓ E, l = u ⊓ e, red_p(E) = e, red_p(L ⊓ T) = l ⊓ t and red_p(U ⊓ T) = u ⊓ t: red_p((U ⊓ T) ⊔ E) = (u ⊓ t) ⊔ e.

(a′) The two statements of (a) hold for all reduction data (RestrictionSpacesOfStations §5.17(a)) and every p.

(b) Let z be plates, plain or not (RestrictionSpacesOfStationsPartII §2.7), and I an internal type of the lowest universe, small at G (HyperfiniteLengthCategoriesPartII §2.7). Suppose that
- dim V(x) = unit·res x for widths x;
- resX(s, t)∘ev(s, x) = ev(t, x) for live s, t ≤ s and widths x;
- ev(s, y)∘vx(x, y, 1) = ev(s, x) for live s and widths x ≤ y;
- for every width x and every legal family (s_i) over I of live, pairwise apart slots with res x = Σ_i res μ_(s_i), the map Π_i ev(s_i, x) : V(x) → Π_i X(s_i) is surjective.

Then, for every width x and every legal family (s_i) over I of live, pairwise apart slots,

    rank Π_i ev(s_i, x) = unit·min(res x, Σ_i res μ_(s_i)),

Σ being the residue sum (HyperfiniteLengthCategoriesPartII §4.12(b)) and Π_i the map into the product (HyperfiniteLengthCategoriesPartIII §4.15(c)).

Route.
- (a) (T1) red_p(A) ⊔ red_p(B) ≤ red_p(A ⊔ B), as red_p is monotone (RestrictionSpacesOfStations §5.18(a)). For a label, dim red_p(Z) = active(p)·dim Z for every zone Z (RestrictionSpacesOfStations §5.18(a)); with the hypothesis and the modular law in C and in H (HyperfiniteLengthCategoriesPartIII §2.7(d)), dim(red_p A ⊔ red_p B) = dim red_p A + dim red_p B − dim red_p(A ⊓ B) = active(p)·(dim A + dim B − dim(A ⊓ B)) = dim red_p(A ⊔ B), and equality follows (HyperfiniteLengthCategoriesPartIII §2.7(b)). Second claim: (U ⊓ T) ⊓ E = L ⊓ T, so red_p((U ⊓ T) ⊓ E) = l ⊓ t = (u ⊓ t) ⊓ e = red_p(U ⊓ T) ⊓ red_p(E), and the first claim applies to U ⊓ T and E.
- (a′) (T1) The route of (a) uses only the reduction data. For p not a label, red_p = 0 (RestrictionSpacesOfStations §5.17(a)), and both sides are ⊥.
- (b) (T1) Put Σ = Σ_i res μ_(s_i). Σ ≥ 0 and res x ≥ 0, μ_(s_i) and x being widths (RestrictionSpacesOfStationsPartII §1.1(c); HyperfiniteLengthCategoriesPartII §4.12). Three cases.
  - res x = 0: rank ≤ dim V(x) = unit·res x = 0 = unit·min(res x, Σ).
  - 0 < res x and Σ ≤ res x: c = Σ/res x has 0 ≤ c ≤ 1, so 0 ≤ val c ≤ 1 (val is the order-preserving inclusion R ⊆ ℝˢ, HyperfiniteLengthCategoriesPartII §2.6(a)); y = val(c)·x is ≥ 0 and moderate at d, hence a width, with y ≤ x as x ≥ 0, and res y = c·res x = Σ (HyperfiniteLengthCategoriesPartII §2.6(b)). The hypothesis at y and ev(s_i, x)∘vx(y, x, 1) = ev(s_i, y), with maps into a product determined by their components (HyperfiniteLengthCategoriesPartIII §4.15(c)), make Π_i ev(s_i, x) onto Π_i X(s_i), whose dimension Σ_i unit·res μ_(s_i) = unit·Σ (X(s) = V(μ_s); HyperfiniteLengthCategoriesPartIII §4.17(d)) is then its rank.
  - 0 < res x < Σ: c = res x/Σ has 0 < c ≤ 1; t_i is the slot with the band of s_i and thickness val(c)·s_i.t > 0. Then t_i ≤ s_i, t_i is live (RestrictionSpacesOfStationsPartII §1.1(c)), the t_i are pairwise apart (same bands), μ_(t_i) = val(c)·μ_(s_i) (RestrictionSpacesOfStations §1.6) and Σ_i res μ_(t_i) = c·Σ = res x. The hypothesis at (t_i) makes Π_i ev(t_i, x) onto Π_i X(t_i), of dimension unit·res x = dim V(x), hence bijective (HyperfiniteLengthCategoriesPartIII §3.13(a)). As Π_i ev(t_i, x) is the block map of the resX(s_i, t_i) composed with Π_i ev(s_i, x), the map Π_i ev(s_i, x) is injective, of rank dim V(x) = unit·res x.

*Needs:* RestrictionSpacesOfStations §§1.6, 5.17 and 5.18; RestrictionSpacesOfStationsPartII §§1.1, 1.4 and 2.7; and the sections of HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib ER/Rebase/Hem.lean (red_join, red_hem, stated for the library's reduction data QBar at a label); ER/Rebase/Shrink.lean (Plates.cold_balance). The clause (a′) is written here.

Comparison. The conclusion of (b) is clause (2) of the cold page (RestrictionSpacesOfStationsPartII §3.9), here from the section page's clause (2), the cold page's clauses (7) and (8) in the forms above and surjectivity at the critical width only; RestrictionSpacesOfStationsPartIII §1.5(c) and (e) derive injectivity and surjectivity on either side of the critical width from that clause. InterpolationAtRetainedPlacesPartIV §5.22(c) proves the same rank for the lamps of its runs by another route, through injectivity below the critical width.

*Status:* (a), (a′), (b) T1; (a′) written here.

**Checks.**
- *(a) needs its hypothesis.* In the classical model of reduction data with cold zones the subspaces of ℚ², hot objects the ℤ/p^D-modules with ρ_τ multiplication by p^τ and dimension the length, and red_p(V) = (V ∩ ℤ²) ⊗ ℤ/p^D inside (ℤ/p^D)² (free of bar D and mass dim V), take A = ⟨(1, 0)⟩ and B = ⟨(1, p)⟩ with D ≥ 1. Then A ⊓ B = 0, so red_p(A ⊓ B) = 0, while red_p(A) ⊓ red_p(B) = {(b, 0) : b ∈ p^(D−1)ℤ/p^D} has length 1; and red_p(A ⊔ B) = (ℤ/p^D)², of length 2D, while red_p(A) ⊔ red_p(B) = ℤ/p^D ⊕ pℤ/p^D has length 2D − 1. For B = ⟨(0, 1)⟩ the hypothesis holds and both sides are (ℤ/p^D)².
- *No slot.* For I empty the product is the zero object, and (b) reads 0 = unit·min(res x, 0), which holds because res x ≥ 0 for a width. The formula with max in place of min would give unit·res x, which is positive at x = 1 when unit > 0.
- *One slot.* For I a point, (b) reads rank ev(s, x) = unit·min(res x, res μ_s): at x = μ_s this is unit·res μ_s = dim X(s), and at x = 0 it is 0 = dim V(0).

### Examples

The finite-dimensional vector spaces over a field with their dimension (HyperfiniteLengthCategoriesPartIII §2.22(c)): the relation presenting k as ⟨e₁, e₂⟩/⟨e₁⟩ inside k³ and the descents of lines (1.1); the full relation k × k, which presents nothing (1.1); maps of k² that descend to the identity and to 0 (1.2); the sector ⟨e₁⟩ ≤ ⟨e₁, e₂⟩ of k³ (1.3). The finite abelian p-groups with the rolls p^d: the quotient of (ℤ/p²)² by a free line (1.4), the crop projection of ℤ/p⁴ (1.4). Lattices in ℚ² reduced modulo p^D (1.5).

### Dependencies

1.1 uses HyperfiniteLengthCategoriesPartIII §§3.9, 3.10 and 3.11. 1.2 uses 1.1, HyperfiniteLengthCategories §4.11, HyperfiniteLengthCategoriesPartIII §§3.9, 3.11, 3.12 and 3.13 and RestrictionSpacesOfStations §3.11. 1.3 uses 1.1, 1.2, HyperfiniteLengthCategoriesPartII §2.7, HyperfiniteLengthCategoriesPartIII §§3.9, 3.10, 3.11, 3.12, 3.13, 3.14 and 4.15 and HyperfiniteLengthCategoriesPartVI §4.14. 1.4 uses 1.1, 1.2, 1.3, HyperfiniteLengthCategoriesPartIII §§3.12 and 3.14, RestrictionSpacesOfStations §§2.8 and 2.9 and RestrictionSpacesOfStationsPartII §§3.12 and 5.20. 1.5 uses HyperfiniteLengthCategoriesPartII §§2.6, 2.7 and 4.12, HyperfiniteLengthCategoriesPartIII §§2.7, 3.9, 3.12, 3.13, 4.15 and 4.17, RestrictionSpacesOfStations §§1.6, 5.17 and 5.18 and RestrictionSpacesOfStationsPartII §§1.1, 1.4 and 2.7. The Checks use the finite-dimensional vector spaces of HyperfiniteLengthCategoriesPartIII §§2.22 and 3.23 and the classical model of free bars of RestrictionSpacesOfStations §2.9.

## Layer 2: Bindings of a synchronized cut

A synchronized cut U of rooted plain plates z is a cold zone of the lane wire, of height zero, stable under the track and the evaluations, with dimension mass(U)·res x on the section of every width x (RestrictionSpacesOfStationsPartIII §2.10). This layer follows U into the hot sections. It fixes the share of an arc of a prime and the subadditivity rule on arcs (2.6), defines the bindings of U on the double-bar sections and on the windows and proves them free of the expected mass (2.7), computes exactly how a binding meets every arc of a shell (2.8), carries the bindings to the slots (2.9), and shows that the slot bindings along the slots carved from one slot form radial families (2.10). The standing data of the Conventions hold from 2.6(c) on: z is plain plates with Rooted(z), U a cold zone of W with Sync(z, U), s live, p ∈ M, m and m′ valid modes.

### 2.6 Shares of arcs; recentring; guards of the rebased sheets

For an internal prime p (num p and log p > 0, RestrictionSpacesOfStations §1.5(b)) and a, b ∈ ℝˢ, SliceOK(p, a, b) holds if 0 < a ≤ b ≤ a·num p, and then (a, b) is an *arc* of p; the *share* is share(p, a, b) = log(b/a)/log p, with the internal logarithm. Both are legal.

**Statement.**

(a) SliceOK(p, a, c) and a ≤ b ≤ c give SliceOK(p, a, b) and SliceOK(p, b, c); SliceOK(p, a, a·num p) for a > 0. SliceOK(p, a, b) gives SliceOK(p, b, a·num p), SliceOK(p, a·c, b·c) for c > 0, 0 ≤ share(p, a, b) ≤ 1, that share(p, a, b) is moderate at every scale, and res share(p, b, a·num p) = 1 − res share(p, a, b). share(p, a, b) + share(p, b, c) = share(p, a, c) if SliceOK(p, a, c) and b > 0; share(p, a, a·num p) = 1 for a > 0. For a, b > 0 some k ∈ ℤˢ has a·(num p)^k ≤ b ≤ a·(num p)^k·num p. For every slot s, SliceOK(p, s.a, s.b) and s.t·log p·share(p, s.a, s.b) = μ_s; and for 0 < a < b ≤ 2a and x > 0 there is a slot with band (a, b) and thickness x.

(b) *Subadditivity on arcs.* Let g ≤ G be scales with num p moderate at g, f : ℝˢ × ℝˢ → R legal and slope ∈ ℝˢ moderate at G. Suppose f(a, c) ≤ f(a, b) + f(b, c) whenever SliceOK(p, a, c) and a ≤ b ≤ c, and val f(a, b) ≤ₐ slope·share(p, a, b) at v(g) whenever SliceOK(p, a, b) and b ≤ 2a. Then val f(a, b) ≤ₐ slope·share(p, a, b) at v(g) whenever SliceOK(p, a, b). *Residue form:* if num p is moderate at G, slope ∈ R, f(a, c) ≤ f(a, b) + f(b, c) whenever SliceOK(p, a, c) and a ≤ b ≤ c, and f(a, b) ≤ slope·res share(p, a, b) on the arcs with b ≤ 2a, then f(a, b) ≤ slope·res share(p, a, b) on every arc.

(c) Slim x means 0 ≤ x ≤ ledge. loft is moderate at d; Slim x gives that x is a width; num p is moderate at G. *Recentring:* if SliceOK(p, a, b), a < b ≤ 2a and 0 < w ≤ ledge², there are k ∈ ℤˢ and a plus slot s (RestrictionSpacesOfStationsPartII §5.19(a)) with s.a = a·(num p)^k, s.b = b·(num p)^k, s.b ≤ 1/(2·bar), w = s.t·log p and μ_s = w·share(p, a, b).

(d) *Guards.* Near(x, y) means x ≤ y + 1/Ej_30; Hatch(x, y, A) means Slim x, Slim y, OK A and Near(x + ht A, y); ListB(A) means priceB A ≤ ledge; Board(m) means |load(shift m)| ≤ ledge; Sit(j) means |load j| ≤ ledge. Near gives x ≲ y; Hatch(x, y, A) gives Pass(x, y, A); ListB gives CheapB; Board(m) gives that m is valid; Sit(j) gives Seat j. For a span b and its rebased sheets b.sheets (RestrictionSpacesOfStationsPartIII §2.12(e)): a width of b.sheets is Slim, hence a width of z; a wide width of b.sheets is wide for z; ≤ₐ at v(EjS_54) gives Near, hence ≲ for z, and likewise =ₐ at v(EjS_54) gives ≈; Pass, CheapB, validity and Seat for b.sheets give Hatch, ListB, Board and Sit, hence the same for z.

Route.
- (a) (T1) The real identities log(c/a) = log(b/a) + log(c/b) and 0 ≤ log(b/a) ≤ log p on an arc, and the existence of k = ⌊log(b/a)/log p⌋, transfer to the internal logarithm (HyperfiniteLengthCategories §2.5); log(num p) = log p > 0. A share lies in [0, 1], so it is moderate at every scale, and res is additive on moderate elements with res 1 = 1 (HyperfiniteLengthCategoriesPartII §2.6(b)), which gives the complementary share. Slots: μ_s = s.t·log(s.b/s.a) and s.b ≤ 2s.a ≤ num p·s.a (RestrictionSpacesOfStations §§1.5(b) and 1.6); a band with b ≤ 2a and a thickness x > 0 make a slot.
- (b) (T1) On [1, b/a], where b/a − 1 ≤ num p − 1 is moderate at g, put F(x, y) = f(ax, ay) − res(slope·min(1, max(0, share(p, ax, ay)))) ∈ R. Then F(1, y) ≤ F(1, x) + F(x, y) for 1 ≤ x ≤ y ≤ b/a by subadditivity and the additivity of share, the shares there lying in [0, 1]; for y − x ≤ 1 and x ≥ 1, ay ≤ a(x + 1) ≤ 2ax, so val F(x, y) ≤ₐ 0 at v(g) by the hypothesis on short arcs, the residue of a G-moderate element differing from it by an element tiny at G, hence at g ≤ G (HyperfiniteLengthCategoriesPartII §§1.2 and 2.6). The chunk form of RestrictionToSynchronizedIntervalsPartIII §1.7(b) with chunk length 1 gives val F(1, b/a) ≤ₐ 0, which is the claim. The residue form takes g = G: between values of elements of R, ≤ₐ at v(G) is ≤ in R (HyperfiniteLengthCategoriesPartII §2.6), and res(slope·share) = slope·res share for slope ∈ R.
- (c) (T2) loft = v(mid(basic, bigger)) is moderate at bigger, which is d as z is roomy (RestrictionSpacesOfStationsPartIII §2.12(b)(7); RestrictionSpacesOfStationsPartII §1.1), and ledge ≤ loft; num p is moderate at u (RestrictionSpacesOfStationsPartIII §2.12(b)(4)), hence at G. Recentring: (a) gives k with b/a ≤ 2 ≤ num p, and the slot of thickness w/log p (2.6(a)); the size conditions are the library's.
- (d) (T2) d for b.sheets is basic, the rebased sheets not being roomy, and 1 ≺_v(basic) ledge (RestrictionSpacesOfStationsPartII §1.1(b)), so a width of b.sheets is Slim; 1/Ej_54 ≤ 1/Ej_30, and 1/Ej_30 is tiny at EjS_17, which is sharp for z (HyperfiniteLengthCategoriesPartII §5.14; RestrictionSpacesOfStationsPartIII §2.12(b)(5)–(6)); the remaining comparisons with ledge are the library's.

*Needs:* RestrictionSpacesOfStations §§1.5 and 1.6; RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.6, 3.12 and 5.19; RestrictionSpacesOfStationsPartIII §2.12; RestrictionToSynchronizedIntervalsPartIII §1.7; and the sections of HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII that the Dependencies of this layer list for this section.

Locators: OAI26lib RC/VF/Spiral.lean (SliceOK with pos, left, right, shell, compl, mul, share_nonneg, add, share_le; share, share_shell, slide, spiral); RC/VF/ArcSlot.lean (slot_exists, SliceOK.share_mod, slot_slice, slot_share); ER/Rebase/Spiral.lean (spiral_res, Params.Slim, Plates.loft_mod, slim_width, small_num, recenter); ER/Rebase/Hatch.lean (Params.Near, Params.Hatch, Params.ListB, Params.Board, Params.Sit, Plates.near, hatch_pass, listed, valid, seat, and for spans slim, width, wide, near, near_le, near_eq, hatch, pass, listB, cheapB, board, valid, sit, seat); ER/Rebase/Balance.lean (share_compl). The library calls a plus slot Extra.

Comparison. (b) applies the rule of RestrictionToSynchronizedIntervalsPartIII §1.7(b) in its chunk form, with the specialisation written in the route; its classical counterparts are named in 2.10.

*Status:* definitions; (a), (b) T1; (c), (d) T2.

**Checks.**
- *Shares at p = 3.* share(3, 1, 3) = 1, share(3, 1, √3) = 1/2 and share(3, √3, 3) = 1/2 = 1 − share(3, 1, √3); for the arc (1, 2) and the arc (2, 3), share(3, 1, 2) + share(3, 2, 3) = (log 2 + log(3/2))/log 3 = 1 = share(3, 1, 3).
- *The fine length does not depend on p.* For the slot with band (1, 2) and thickness t, s.t·log p·share(p, 1, 2) = t·log 2 = μ_s for every internal prime p.
- *The full shell needs a > 0.* At a = 0 the shell (a, a·num p) is (0, 0), and share(p, 0, 0) = log(0/0)/log p = log 0/log p = 0 by the junk values of the Conventions, not 1; for a < 0 the quotient is num p and the share is 1 again. So share(p, a, a·num p) = 1 is stated for a > 0, where it gives share(3, 1, 3) = 1.
- *(b) needs subadditivity.* At p = 3 and slope = 1/2, f(a, b) = 0 for b ≤ 2a and f(a, b) = 1 for b > 2a satisfies the bound on short arcs, but f(1, 3) = 1 > f(1, 2) + f(2, 3) = 0, and the conclusion fails at the arc (1, 3), where slope·share(3, 1, 3) = 1/2 < 1.

### 2.7 Bindings and their freeness

**Preliminaries.** For sheets, plain or not: restrict(U, x) is monotone in U; mass is monotone and ≥ 0; and restrict(U, x) has the zone U ⊓ v(x) when den ≤ U, in particular for plain sheets. For plates and a subobject U′ of V(x): onDouble(p, U′) has the zone red₂(p, zone U′) and is monotone in U′; onMiddle(p, U′) is monotone in U′; proj(x, p) is a wrap of length B; and for p ∈ M, onDouble(p, U′) is free of bar 2B and mass dim U′, and onMiddle(p, U′) free of bar B and mass dim U′. With SectionPage, Pass(x, y, A), p ∈ M and vx(x, y, A)(U′) ≤ U″ give vy₂(p, x, y, A)(onDouble(p, U′)) ≤ onDouble(p, U″), and Mounts(vy₂(p, x, y, A), vy(p, x, y, A), proj(x, p), proj(y, p)).

**Definition.** For plain plates z, a cold zone U of W, a prime p and x ∈ ℝˢ: the *double-bar binding* is bind₂(U, p, x) = onDouble(p, restrict(U, x)) ≤ V₂(x, p), and the *binding* is bind(U, p, x) = onMiddle(p, restrict(U, x)) = drip(proj(x, p), bind₂(U, p, x)) ≤ Vy(x, p). Both are legal and monotone in U.

**Statement.**

(a) For Sync(z, U), p ∈ M and a width x: bind₂(U, p, x) is free of bar 2B and mass mass(U)·res x, and bind(U, p, x) is free of bar B and of the same mass. For rooted z, Pass(x, y, A) gives vx(x, y, A)(restrict(U, x)) ≤ restrict(U, y), vy₂(p, x, y, A)(bind₂(U, p, x)) ≤ bind₂(U, p, y) and vy(p, x, y, A)(bind(U, p, x)) ≤ bind(U, p, y); and for live s, a width x and μ_s ≲ x, ev(s, x)(restrict(U, x)) = restrict(U, μ_s).

(b) For station parameters, e ∈ ℕˢ and widths x, y with x + fare(p, e) ≲ y: Pass(x, y, powMat(p, e)); with SectionPage, vx(x, y, powMat(p, e)) is injective, and so is vy(p, x, y, powMat(p, e)) for p ∈ M. For widths x, y, w with x + y ≈ w and x ≈ fare(p, e): cut(p, w, x)(bind(U, p, w)) = bind(U, p, x) and bind(U, p, w) ⊓ ker cut(p, w, x) = vy(p, y, w, powMat(p, e))(bind(U, p, y)). For widths x ≲ y: cut(p, y, x)(bind(U, p, y)) = bind(U, p, x).

Route (T2).
- Preliminaries: the hull of RestrictionSpacesOfStationsPartIII §2.10 and the definitions of RestrictionSpacesOfStationsPartII §5.19(b); reductions are monotone (RestrictionSpacesOfStations §5.18(a)) and, at p ∈ M, free of bar 2B and mass the dimension (RestrictionSpacesOfStationsPartII §1.4(c)); proj(x, p) is the crop projection, a wrap of length B ≥ 0 (RestrictionSpacesOfStationsPartII §§1.4(c) and 5.20(b)), and drips of free sub-bars of a bar of length 2B under it are free of bar B (RestrictionSpacesOfStationsPartII §5.20(b)); the descents of vx and vy₂ and the mount of proj are SectionPage (6)–(8) (RestrictionSpacesOfStationsPartII §3.8).
- (a) Freeness: the preliminaries with dim restrict(U, x) = mass(U)·res x (Sync (3)). Carrying: track(A) keeps U (Sync (2)), so vx(x, y, A), the map of track(A), carries restrict(U, x) into restrict(U, y); reductions carry inclusions (RestrictionSpacesOfStations §5.18(a)), and the mount of proj carries drips (RestrictionSpacesOfStationsPartII §5.20(a)). Evaluation: ev(s, x) maps restrict(U, x) into restrict(U, μ_s) (Sync (4)), and onto it, as ev(s, x)∘vx(μ_s, x, 1) = id (RestrictionSpacesOfStationsPartIII §1.5(a)) and vx(μ_s, x, 1) maps restrict(U, μ_s) into restrict(U, x).
- (b) powMat(p, e) = natMat(p^e) with logSize(p^e) = fare(p, e) ≥ ht(powMat(p, e)) (RestrictionSpacesOfStationsPartII §1.2(c)) gives Pass; injectivity of vx is SectionPage (9) at the natural number p^e, and that of vy follows through the mount of proj with crops of free bars (RestrictionSpacesOfStationsPartII §1.5(c)). Cut: cut(p, w, x)∘vy(p, x, w, 1) = id and cut(p, w, x)∘vy(p, y, w, powMat(p, e)) = 0 (DigitPage (1) and (10), RestrictionSpacesOfStationsPartII §3.14) give bind(U, p, x) ≤ cut(p, w, x)(bind(U, p, w)) and vy(p, y, w, powMat(p, e))(bind(U, p, y)) ≤ bind(U, p, w) ⊓ ker cut(p, w, x), through the carrying of (a); rank–nullity with the masses, res w = res x + res y, gives equality in both (HyperfiniteLengthCategoriesPartIII §§3.9(c) and 3.12(c)). The last claim is the first equality of the cut identity at the widths x, max(0, y − x) and y, with e = step(p, x): max(0, y − x) is a width, as 0 ≤ max(0, y − x) ≤ y for x ≥ 0 (RestrictionSpacesOfStationsPartII §1.1); x + max(0, y − x) = max(x, y) ≈ y, as x ≲ y; and x ≈ fare(p, step(p, x)) for the width x and p ∈ M (RestrictionSpacesOfStationsPartII §1.2(d)).

*Needs:* RestrictionSpacesOfStations §§5.17 and 5.18; RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.4, 1.5, 2.7, 3.8, 3.14, 3.16, 5.19 and 5.20; RestrictionSpacesOfStationsPartIII §§1.5, 2.10 and 2.12; and the sections of HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib ER/Rebase/Bind.lean (Sheets.restrict_mono, Sheets.mass_mono, Sheets.mass_nonneg, Sheets.zone_restrict_of, Sheets.zone_restrict, Plates.zone_onDouble, onDouble_mono, free_onDouble, onMiddle_mono, wrap_slice, free_onMiddle, onDouble_vy, mount_slice, bind₂, bind, drip_bind₂, bind₂_mono, bind_mono, Sync.free_bind₂, Sync.free_bind, Sync.vx, Sync.vy₂, Sync.vy, Sync.ev_eq); ER/Rebase/Through.lean (Params.pass_power, Plates.vx_power_inj, Plates.vy_power_inj, Sync.cut_split, Sync.cut).

*Status:* definitions; Preliminaries, (a) and (b) T2.

**Checks.**
- *The zero cut.* ⊥ is synchronized with mass 0 (RestrictionSpacesOfStationsPartIII §2.10, Checks); restrict(⊥, x) = ⊥ for plain plates, and bind₂(⊥, p, x) = onDouble(p, ⊥) = ⊥ and bind(⊥, p, x) = ⊥ (RestrictionSpacesOfStationsPartII §5.19, Checks), free of every bar with mass 0, as (a) says.
- *The full cut.* Let U_max be the synchronized zone of Rooted (3) that contains every cold zone of W. Then restrict(U_max, x) = ⊤ of V(x), so mass(U_max) = dim V(1) = unit (SectionPage (2)), and bind₂(U_max, p, x) is the hull of red₂(p, v(x)), which is V₂(x, p): (a) says that V₂(x, p) is free of bar 2B and mass unit·res x, which is RestrictionSpacesOfStationsPartII §1.4(c) with dim V(x) = unit·res x.
- *The cut identity counts dimensions.* For x + y ≈ w, dim bind(U, p, w) = B·mass(U)·res w = B·mass(U)·res x + B·mass(U)·res y, the dimension of the image bind(U, p, x) plus that of the kernel part, the injective image of bind(U, p, y): rank–nullity for cut(p, w, x) on bind(U, p, w).

### 2.8 Heat: the exact balance of a binding on arcs

**Statement.**

(a) For maps f, g : X → Y of a length category and U ≤ X: dim (f + g)(U) ≤ dim f(U) + dim g(U).

(b) *Twin bound.* Let C carry a rolling action, h, B ∈ R with 0 < h ≤ B, D ≤ T ≤ X with Free(D, B, m) and ρ_B(T) = ⊥, f : X → Y with D ≤ ker f and g : X → Z with g(D) ≤ Ker_(B−h)(Z). Then

    dim f(T)/B + dim g(ρ_(B−h)(T ⊓ ker f))/h ≤ dim T/B − m.

(c) For plates, U′ ≤ Vy(x, p) and a, b ∈ ℝˢ, the *heat* is heat(p, x, U′, a, b) = dim arc(p, x, a)(b)(U′); it is legal. With DigitPage, p ∈ M and a width x: heat(p, x, U′, a, c) ≤ heat(p, x, U′, a, b) + heat(p, x, U′, b, c) if SliceOK(p, a, c) and a ≤ b ≤ c; heat(p, x, U′, a, a) = 0 for a > 0; and dim U′ ≤ heat(p, x, U′, a, b) + heat(p, x, U′, b, a·num p) if SliceOK(p, a, b).

(d) *Capacity.* For a plus slot s and w = s.t·log p a width with w ≤ loft²: there are m ∈ R and D ≤ bind(U, p, w) with Free(D, B, m) and mass(U)·res w − m ≤ mass(U)·res μ_s such that, for every width x ≤ w and every h ∈ ℝˢ with 0 ≤ h ≤ bar and res(x + h·s.b) < res w, (arc(p, x, s.a)(s.b)∘cut(p, w, x))(D) ≤ Im_(res h)(Vy(x, p)). *Second reading:* for widths x, w with x + 1 ≤ w, a > 0, every b ∈ ℝˢ and every τ ∈ R, with f_y = arc(p, y, a)(b)∘cut(p, w, y): heat(p, 1, ρ_τ(bind(U, p, 1)), a, b) ≤ dim f_(x+1)(ρ_τ(bind(U, p, w) ⊓ ker f_x)).

(e) For Slim x, SliceOK(p, a, b), b ≤ 2a and h ∈ ℝˢ with 0 < h ≤ 1 and res h > 0:

    heat(p, x, bind(U, p, x), a, b)/B + heat(p, 1, ρ_(B−res h)(bind(U, p, 1)), a, b)/res h ≤ mass(U)·res(x + 1 + h)·res share(p, a, b).

For Slim x, SliceOK(p, a, b) and h ∈ R with 0 < h < 1, the same left side with h in place of res h is at most mass(U)·(res x + 1 + h)·res share(p, a, b).

(f) *Exact balance.* For Slim x and SliceOK(p, a, b): heat(p, x, bind(U, p, x), a, b) = B·mass(U)·res x·res share(p, a, b). And, for Slim x, a > 0 and every b ∈ ℝˢ, arc(p, x, a)(b)(bind(U, p, x)) ≤ bind(U, p, x).

Route.
- (a) (T1) (f + g)(U) ≤ f(U) ⊔ g(U), as (f + g)(x) = f(x) + g(x); and dim(f(U) ⊔ g(U)) = dim f(U) + dim g(U) − dim(f(U) ⊓ g(U)) ≤ dim f(U) + dim g(U) (HyperfiniteLengthCategoriesPartIII §§3.9(c) and 3.12(b)).
- (b) (T1) Put S = T ⊓ ker f. Then ρ_B(S) = ⊥ and dim S = B·(dim S/B), so the chord (RestrictionSpacesOfStations §2.9(d)) gives dim ρ_(B−h)(S) ≤ h·dim S/B. D ≤ S, and ρ_(B−h)(D) ≤ ρ_(B−h)(S) ⊓ ker g, because g(ρ_(B−h)D) = ρ_(B−h)(g(D)) ≤ ρ_(B−h)(Ker_(B−h)(Z)) = ⊥ (RestrictionSpacesOfStations §2.8(c) and (e)); dim ρ_(B−h)(D) = h·m by Free(D, B, m) (RestrictionSpacesOfStations §2.9). Rank–nullity for g on ρ_(B−h)(S) (HyperfiniteLengthCategoriesPartIII §3.12(c)) gives dim g(ρ_(B−h)S) ≤ h·dim S/B − h·m; dividing by h > 0 and adding dim f(T)/B = (dim T − dim S)/B gives the claim.
- (c) (T1) For 0 < a ≤ b ≤ c ≤ a·num p, arc(p, x, a)(c) = arc(p, x, a)(b) + slice(arc(p, x, a), b, c), and slice(arc(p, x, a), b, c) = arc(p, x, b)(c) (DigitPage (4), RestrictionSpacesOfStationsPartII §3.14); then (a). arc(p, x, a) is a radial view on [a, a·num p] (DigitPage (3)), so arc(p, x, a)(a) = 0 and arc(p, x, a)(a·num p) = id (RestrictionSpacesOfStations §3.11(c)); the last claim is (a) for id = arc(p, x, a)(b) + arc(p, x, b)(a·num p).
- (d) (T2) D = onMiddle(p, E) with E = restrict(U, w) ⊓ ker ev(s, w), free of bar B and mass m = dim E (2.7, Preliminaries); Sync (5) at the plus slot puts ev(s, w)(restrict(U, w)) in restrict(U, μ_s), so m ≥ mass(U)·res w − mass(U)·res μ_s by rank–nullity; the bound on the arcs is AirPage (1) (RestrictionSpacesOfStationsPartII §5.19(c)) for the air of RestrictionSpacesOfStationsPartIII §2.12(b)(2). Second reading: by 2.7(b), vy(p, 1, x + 1, powMat(p, step(p, x)))(bind(U, p, 1)) lies in cut(p, w, x + 1)(bind(U, p, w) ⊓ ker f_x); this vy is injective (2.7(b)), and arcs commute with it along the shift (DigitPage (9)).
- (e) (T2) First claim: if a = b, both heats are 0 by (c), x and 1 being widths, and the right side is 0, as share(p, a, a) = log 1/log p = 0; otherwise a < b ≤ 2a, and recentre at w = x + 1 + h (2.6(c)), take D by (d), and replace (s.a, s.b) by (a, b) in the arcs (DigitPage (5)); bar·s.b ≤ 1/2 puts D in ker f_x (the bound of (d) at h = bar, where Im_B(Vy(x, p)) = ⊥), and the bound at h puts f_(x+1)(D) in Im_(res h)(Vy(x + 1, p)) = Ker_(B−res h)(Vy(x + 1, p)); then (b) with T = bind(U, p, w), free of bar B so that ρ_B(T) = ⊥, with cut(p, w, x)(bind(U, p, w)) = bind(U, p, x) (2.7(b)) and with the second reading gives the claim, as dim T/B − m ≤ mass(U)·res μ_s and μ_s = w·share(p, a, b). Second claim: the residue form of 2.6(b) for the left side as a function of (a, b), subadditive by (c), bounded on the arcs with b ≤ 2a by the first claim at val h.
- (f) (T1) Fix Slim x, an arc (a, b) and c = a·num p, so that (b, c) is an arc whose share has residue 1 − res share(p, a, b) (2.6(a)). For h ∈ R with 0 < h < 1, put T_h = ρ_(B−h)(bind(U, p, 1)). bind(U, p, 1) is free of bar B and mass mass(U)·res 1 = mass(U) (2.7(a)), and 0 ≤ B − h ≤ B, since 1 < bar (RestrictionSpacesOfStationsPartII §1.1(b)) and res is monotone with res 1 = 1 (HyperfiniteLengthCategoriesPartII §2.6(b)); so dim T_h = h·mass(U) (RestrictionSpacesOfStations §2.9(a)). The last claim of (c) at width 1 gives mass(U) = dim T_h/h ≤ heat(p, 1, T_h, a, b)/h + heat(p, 1, T_h, b, c)/h. Add the second claim of (e) at x for the arc (a, b) and at the width 0 for the arc (b, c), and drop the nonnegative term heat(p, 0, bind(U, p, 0), b, c)/B: with σ = res share(p, a, b),

      heat(p, x, bind(U, p, x), a, b)/B + mass(U) ≤ mass(U)·(res x + 1 + h)·σ + mass(U)·(1 + h)·(1 − σ),

  that is, heat(p, x, bind(U, p, x), a, b)/B ≤ mass(U)·res x·σ + h·mass(U) for every 0 < h < 1. In an ordered field, a ≤ b′ + h·m for all 0 < h < 1 with m ≥ 0 gives a ≤ b′ (Mathlib `le_of_forall_pos_le_add`, with h = min(1/2, ε/(m + 1)) for ε > 0); mass(U) ≥ 0 (2.7, Preliminaries), so heat(p, x, bind(U, p, x), a, b) ≤ B·mass(U)·res x·σ on every arc. Applied to the arc (b, c), with the last claim of (c) at x and dim bind(U, p, x) = B·mass(U)·res x (2.7(a), x being a width by 2.6(c)), it gives the reverse inequality: heat(a, b) ≥ B·mass(U)·res x − B·mass(U)·res x·(1 − σ). Stability: for b ≤ a, arc(p, x, a)(b) = 0, and for a·num p ≤ b it is the identity (RestrictionSpacesOfStations §3.11(c)); otherwise P = arc(p, x, a)(b) is a projector with id − P = arc(p, x, b)(c) (DigitPage (4)), and the leak formula of RestrictionSpacesOfStations §3.11(a) gives leak(P(bind), bind) = heat(a, b) + heat(b, c) − dim bind = 0, so P(bind) ≤ bind (HyperfiniteLengthCategoriesPartIII §3.9(c)).

*Needs:* 2.6; 2.7; RestrictionSpacesOfStations §§2.8, 2.9 and 3.11; RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.4, 3.14 and 5.19; RestrictionSpacesOfStationsPartIII §§2.10 and 2.12; Mathlib `le_of_forall_pos_le_add`; and the sections of HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib ER/Rebase/Heat.lean (dim_image_add_le, twin_bound, Plates.heat, heat_add, heat_zero, heat_compl, Sync.capacity, Sync.second_reading); ER/Rebase/Balance.lean (Sync.small_heat, Sync.twin_heat, strip, Sync.heat_bound, Sync.heat_eq, Sync.arc).

Comparison. OAI26TSF, in the proof of Theorem 16.13 (p. 443), §16.4.3 (pp. 452–453), splits a rectangle cut over shell intervals by bounding its projection to each piece by the proportion times the piece and adding; the library bounds together, through the twin bound (b), the heat of the binding at width x divided by B and the heat of ρ_(B−h)(bind(U, p, 1)) at width 1 divided by h, and closes by subadditivity on arcs. For linear maps of vector spaces, (a) is the rank bound Mathlib `LinearMap.rank_add_le` applied to the restrictions to U.

*Status:* definitions; (a)–(c), (f) T1; (d), (e) T2.

**Checks.**
- *(a) in both directions.* For f = id and g = −id of k, (f + g)(k) = 0 and the bound is strict; for f and g the two coordinate projections of k² onto its axes and U = k², f + g = id and 2 = 1 + 1. The reverse inequality fails at g = −f.
- *(b) attained in the classical model.* X = T = ℤ/p² with ρ_d multiplication by p^d and B = 2, so ρ_2(T) = 0. With D = 0 (m = 0), f = 0, g = id and h = 1: 0/2 + dim ρ_1(X)/1 = 1 = 2/2 − 0. With D = X (m = 1), f = 0 and g = 0: 0 + 0 = 2/2 − 1.
- *(f) at the ends of an arc.* At b = a the share is 0 and heat(p, x, bind, a, a) = 0 (c); at b = a·num p the share is 1 and heat = dim bind(U, p, x) = B·mass(U)·res x (2.7(a)). For the full cut, mass = unit and the binding is Vy(x, p), and (f) gives B·unit·res x·res share(p, a, b), the dimension of the range of arc(p, x, a)(b) that DigitPage (6) prescribes, res being multiplicative on moderate elements.
- *The complementary bound of (c) is an equality.* By (f), heat(a, b) + heat(b, a·num p) = B·mass(U)·res x·(σ + 1 − σ) = dim bind(U, p, x).

### 2.9 Slot bindings (knots)

**Preliminaries.** With Pages, live s and p ∈ M: ver₂(s, p, 1) = id; pour(s, p, j, m) is a wrap of length B for Seat j and every mode m; tray(s, p, 0, canon) = Im_(B/2)(Y₂(s, p)); Mounts(ey₂(s, p, x), ey(s, p, x), proj(x, p), pour(s, p, 0, canon)) for widths x; and for the width x = s.t·log p and T ≤ range arc(p, x, s.a)(s.b), dim ey(s, p, x)(T) = dim T. Also Seat 0 holds, unwind(p, 0, m) = m, and floorWide is wide.

**Definition.** The *double-bar slot binding* is knot₂(U, s, p) = ey₂(s, p, floorWide)(bind₂(U, p, floorWide)) ≤ Y₂(s, p), and the *slot binding in mode m* is knot(U, s, p, m) = drip(pour(s, p, 0, m), knot₂(U, s, p)) ≤ Y(s, p, m). Both are legal and monotone in U.

**Statement.**

(a) For widths x: dim ey(s, p, x)(bind(U, p, x)) = dim ρ_B(ey₂(s, p, x)(bind₂(U, p, x))). For x = s.t·log p: dim ey(s, p, x)(arc(p, x, s.a)(s.b)(bind(U, p, x))) = B·mass(U)·res μ_s. For widths x ≲ y: ey₂(s, p, x)(bind₂(U, p, x)) ≤ ey₂(s, p, y)(bind₂(U, p, y)).

(b) For wide x: bind₂(U, p, x) ⊓ ker ey₂(s, p, x) = onDouble(p, restrict(U, x) ⊓ ker ev(s, x)), and ey₂(s, p, x)(bind₂(U, p, x)) is free of bar 2B and mass mass(U)·res μ_s.

(c) knot₂(U, s, p) is free of bar 2B, and knot(U, s, p, m) is free of bar B for every mode m, both of mass mass(U)·res μ_s. ey₂(s, p, x)(bind₂(U, p, x)) = knot₂(U, s, p) for wide x and ≤ knot₂(U, s, p) for widths x; ey(s, p, x)(bind(U, p, x)) ≤ knot(U, s, p, canon) for widths x, with equality if s.t·log p ≲ x; and ey(s, p, x)(arc(p, x, s.a)(s.b)(bind(U, p, x))) = knot(U, s, p, canon) for x = s.t·log p.

(d) For t ≤ s: res₂(s, t, p)(knot₂(U, s, p)) = knot₂(U, t, p) and resY(s, t, p, m)(knot(U, s, p, m)) ≤ knot(U, t, p, m). OK A with ht A moderate at d gives ver₂(s, p, A)(knot₂(U, s, p)) ≤ knot₂(U, s, p). Seat j gives drip(pour(s, p, j, m), knot₂(U, s, p)) = knot(U, s, p, m).

(e) *Prefix split.* Let b be a width, e ∈ ℕˢ with b ≈ fare(p, e), h moderate at G and b + h·s.b ≲ s.t·log p, and put K = knot(U, s, p, canon), D = range powY(s, p, canon, e) and E = Im_(res h)(Y(s, p, canon)). Then K ⊓ (D ⊔ E) ≤ (K ⊓ D) ⊔ (K ⊓ E).

Route (T2).
- Preliminaries: TrayPage (2), (3)–(6), (9) and (13) at j = 0 with powMat(p, 0) = 1, and HotPage (10) with the mass of the arc, DigitPage (6) and (11) (RestrictionSpacesOfStationsPartII §§3.11, 3.12 and 3.14); Seat 0 as load(0) = 0, and floorWide ≥ floorWide.
- (a) The crop form of 1.4(c) for the mount of the preliminaries, the tray at 0 being Im_(B/2); the arc form by the last preliminary and 2.8(f); monotonicity by 2.7(a) and TrayPage (9).
- (b) Put J = ey₂(s, p, x)(bind₂(U, p, x)). Through x₀ = s.t·log p, (a), its monotonicity and 2.8(f) give B·mass(U)·res μ_s ≤ dim ρ_B(J); ρ_(2B)(J) = ⊥, as Y₂(s, p) is free of bar 2B, so the chord (RestrictionSpacesOfStations §2.9(d)) gives 2B·mass(U)·res μ_s ≤ dim J. onDouble(p, restrict(U, x) ⊓ ker ev(s, x)) ≤ bind₂(U, p, x) ⊓ ker ey₂(s, p, x) by TrayPage (2); rank–nullity with ev(s, x)(restrict(U, x)) = restrict(U, μ_s) (2.7(a)) and the masses of 2.7 give equality; J is free by RestrictionSpacesOfStations §2.10(c).
- (c) (b) at floorWide; 1.4(b)–(c) for the pour, a wrap; and equal dimensions (HyperfiniteLengthCategoriesPartIII §3.9(c)).
- (d) TrayPage (10), (11) and (14); ver₂ through ey₂∘vy₂ (TrayPage (9)) at floorWide + ht A.
- (e) If h ≤ 0, then res h ≤ 0 and E = ⊤, and the inclusion is immediate. Otherwise put x = s.t·log p and y = max(0, x − b); then b ≲ x, y is a width and b + y ≈ x. An element of K is ey(s, p, x)(v) for some v ∈ arc(p, x, s.a)(s.b)(bind(U, p, x)), by (c). DigitPage (12) identifies the preimage of D ⊔ E under ey(s, p, x) with the preimage of Im_(res h)(Vy(b, p)) under arc(p, b, s.a)(s.b)∘cut(p, x, b). By DigitPage (7), arc(p, b, s.a)(s.b)∘cut(p, x, b) = cut(p, x, b)∘arc(p, x, s.a)(s.b), and v, lying in the range of the projector arc(p, x, s.a)(s.b) (DigitPage (3); RestrictionSpacesOfStations §3.11), is fixed by it; so cut(p, x, b)(v) lies in Im_(res h)(Vy(b, p)). Put w′ = vy(p, b, x, 1)(cut(p, x, b)(v)): v lies in bind(U, p, x) by 2.8(f), so w′ lies in bind(U, p, x) by 2.7(b) and (a), and ey(s, p, x)(w′) lies in E, as maps carry Im_(res h) into Im_(res h) (RestrictionSpacesOfStations §2.8(e)). Then v − w′ lies in bind(U, p, x) ⊓ ker cut(p, x, b), which 2.7(b) at (b, y) identifies with vy(p, y, x, powMat(p, e))(bind(U, p, y)), so ey(s, p, x)(v − w′) lies in D (HotPage (11)). Both images lie in K, by (c), and they sum to ey(s, p, x)(v).

*Needs:* 1.4; 2.7; 2.8; RestrictionSpacesOfStations §§2.8, 2.9, 2.10 and 3.11; RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.6, 2.7, 3.11, 3.12, 3.14, 3.16, 5.19 and 5.20; RestrictionSpacesOfStationsPartIII §2.10; and the sections of HyperfiniteLengthCategoriesPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib ER/Rebase/Knot.lean (Params.zero_seat, Params.unwind_seat_zero, Params.wide_floor, Plates.double_one, wrap_pour, tray_base, mount_ey, dim_eye_arc, Plates.knot₂, Plates.knot, knot₂_mono, knot_mono, Sync.dim_eye, Sync.dim_eye_arc, ey₂_mono, kernel_eye, free_knot₂, free_knot, ey₂_eq, ey₂, ey, ey_arc, ey_eq, res₂, resY, ver₂_short, drip_pour); ER/Rebase/PrefixSplit.lean (Sync.prefix_split).

Comparison. OAI26TSF §16.4.3 (pp. 452–453) takes the station cut to be the reduction of U, independent of the width, and projects the cut of a tall rectangle onto it; here the slot binding is the image of the double-bar binding at the width floorWide, and (c) shows that every wide width gives the same image.

*Status:* definitions; Preliminaries, (a)–(e) T2.

**Checks.**
- *The full cut.* For U_max (2.7, Checks), knot₂(U_max, s, p) = ey₂(s, p, floorWide)(V₂(floorWide, p)) = Y₂(s, p), as ey₂ is surjective at the wide width floorWide (TrayPage (2)); its mass unit·res μ_s agrees with TrayPage (1).
- *A slot binding fits its slot.* knot(U, s, p, m), free of bar B and mass mass(U)·res μ_s, has dimension B·mass(U)·res μ_s ≤ B·unit·res μ_s = dim Y(s, p, m) (HotPage (1)), since U ≤ U_max and mass is monotone (2.7, Preliminaries).
- *The zero cut.* knot₂(⊥, s, p) = ey₂(⊥) = ⊥ and knot(⊥, s, p, m) = ⊥, of mass 0.

### 2.10 Radial families (reeds)

**Carving.** A slot s *carves* a slot S if S.a ≤ s.a, s.b ≤ S.b and s.t = S.t; SplitCell(c, l, r) holds for slots c, l, r if l.a = c.a, l.b = r.a, r.b = c.b and l.t = r.t = c.t. Carving is reflexive and transitive. If s carves S, then (s.a, s.b) is a cell of S, s ≤ S, μ_S(s.a, s.b) = μ_s, ν_S(s.a, s.b) = ν_s, and S moderate at a scale g gives s moderate at g; s|(l, r) carves s for all l, r, and s|(l.a, l.b) = l when l carves s. SplitCell(c, l, r) gives that l and r carve c, μ_l + μ_r = μ_c and ν_l + ν_r = ν_c; and s.a ≤ x < y < w ≤ s.b gives SplitCell(s|(x, w), s|(x, y), s|(y, w)).

**Statement.**

(a) *Tight intervals.* Let a < b be moderate at G, f : ℝˢ × ℝˢ → R with f(a, ·) legal, and C ∈ R. If f(a, x) + f(x, y) ≤ f(a, y) for a < x < y ≤ b and −f(x, y) ≤ C·res((y − x)²) for a ≤ x < y ≤ b, then 0 ≤ f(a, b).

(b) *Tightening.* Let s be a slot moderate at G, f a legal function from slots to R and δ ≥ 0 in R. If f(l) + f(r) ≤ f(c) whenever c carves s and SplitCell(c, l, r), and δ·res(μ_c/c.b) ≤ f(c) whenever c carves s, then δ·res ν_s ≤ f(s).

(c) *Reeds.* Let s be a slot, X a family of objects indexed by slots, r_t : X(s) → X(t) maps, P_t radial views of X(t), u_t ≤ X(t) subobjects and κ ∈ R. Reed(s, r, P, u, κ) holds if s is moderate at G and, for every slot t carving s: P_t is a radial view on [t.a, t.b]; r_t∘P_s(x) = P_t(x)∘r_t for all x; r_t is surjective; rank slice(P_s, t.a, t.b) = dim X(t); r_t(u_s) ≤ u_t; and dim u_t = κ·res μ_t. If Reed(s, r, P, u, κ), then: P_s is a radial view on [s.a, s.b]; for t carving s, ker r_t = ker slice(P_s, t.a, t.b) and dim r_t(u_s) = dim slice(P_s, t.a, t.b)(u_s); for every cell (x, y) of s, dim slice(P_s, x, y)(u_s) = κ·res μ_s(x, y); P_s(x)(u_s) ≤ u_s for all x; r_t(u_s) = u_t for t carving s; and for SplitCell(s, l, t), ⟨r_l, r_t⟩ is injective and maps u_s onto u_l × u_t.

(d) For rooted z, Sync(z, U) and live s: resX(s, t)(restrict(U, μ_s)) = restrict(U, μ_t) for t ≤ s; Reed(s, resX(s, ·), rad, t ↦ restrict(U, μ_t), mass(U)); for p ∈ M and valid m, Reed(s, resY(s, ·, p, m), radY(·, p, m), t ↦ knot(U, t, p, m), B·mass(U)); and resY(s, t, p, canon)(knot(U, s, p, canon)) = knot(U, t, p, canon) for t ≤ s.

Route.
- Carving (T1): the cells, μ_S(l, r) and ν_S(l, r) with their additivity, and μ = t·ℓ (RestrictionSpacesOfStations §1.6).
- (a) (T1) u(x, y) = −f(x, y) for x < y and 0 otherwise satisfies u(a, y) ≤ u(a, x) + u(x, y) for a ≤ x ≤ y ≤ b, and val u(x, y) ≤ₐ val(C)·(y − x)² at v(G) on [a, b], with b − a moderate at G; the quadratic form of RestrictionToSynchronizedIntervalsPartIII §1.7(b) at g = G gives val u(a, b) ≤ₐ 0, that is, 0 ≤ f(a, b) in R (HyperfiniteLengthCategoriesPartII §2.6).
- (b) (T1) Apply (a) on [s.a, s.b] to F(x, y) = f(s|(x, y)) − δ·res ν(s|(x, y)) with C = δ·res(s.t/s.a³). Superadditivity comes from the split cells of the carving paragraph and the additivity of ν. The quadratic bound: for c carving s, μ_c/c.b ≤ ν_c ≤ μ_c/c.a (RestrictionSpacesOfStations §1.6(b)) and μ_c ≤ (s.t/s.a)(c.b − c.a) (RestrictionSpacesOfStations §1.6(c)), so ν_c − μ_c/c.b ≤ μ_c(c.b − c.a)/(c.a·c.b) ≤ (s.t/s.a³)(c.b − c.a)², as c.a, c.b ≥ s.a; with the lower bound on f(c), −F(x, y) ≤ C·res((y − x)²). At (s.a, s.b), s|(s.a, s.b) = s.
- (c) (T1) r_t∘P_s(t.a) = P_t(t.a)∘r_t = 0 and r_t∘P_s(t.b) = r_t, so r_t = r_t∘slice(P_s, t.a, t.b) and ker slice(P_s, t.a, t.b) ≤ ker r_t; equality by ranks, r_t being onto with rank dim X(t) = rank slice(P_s, t.a, t.b) (rank–nullity, HyperfiniteLengthCategoriesPartIII §3.12(c)); the dimensions of the images of u_s then agree. For a cell (x, y) with x < y, apply this to t = s|(x, y), which carves s: dim slice(P_s, x, y)(u_s) = dim r_t(u_s) ≤ dim u_t = κ·res μ_s(x, y); for x = y the slice is 0. P_s is a radial view on [s.a, s.b], as s carves s. The three slices at s.a ≤ x ≤ y ≤ s.b sum to id (RestrictionSpacesOfStations §3.11(c)), so by 2.8(a) and dim u_s = κ·res μ_s = κ·(res μ_s(s.a, x) + res μ_s(x, y) + res μ_s(y, s.b)) each bound is an equality. Stability: P_s(x) is a projector with id − P_s(x) = slice(P_s, x, s.b), so the leak formula (RestrictionSpacesOfStations §3.11(a)) gives leak(P_s(x)(u_s), u_s) = 0. Images: r_t(u_s) ≤ u_t, of equal dimensions κ·res μ_t, as μ_s(t.a, t.b) = μ_t. Split: ker r_l = ker P_s(l.b) and ker r_t = ker(id − P_s(t.a)) with l.b = t.a, so r_l(x) = r_t(x) = 0 gives x = 0; ⟨r_l, r_t⟩(u_s) ≤ u_l × u_t, and dim(u_l × u_t) = κ·res(μ_l + μ_t) = κ·res μ_s = dim u_s (HyperfiniteLengthCategoriesPartIII §3.10(b)).
- (d) (T2) ColdPage and HotPage (RestrictionSpacesOfStationsPartII §§3.9 and 3.11): rad(s) and radY(s, p, m) are radial views on the cells (ColdPage (10), HotPage (7)) and commute with resX and resY (ColdPage (12), HotPage (8)); resX(s, t) is surjective (RestrictionSpacesOfStationsPartIII §1.5(b)), and resY(s, t, p, m) is surjective when t.t = s.t (HotPage (5)), which carving keeps; the rank of a slice is unit·res μ_s(l, r) (ColdPage (11)) or B·unit·res μ_s(l, r) (HotPage (9)), and dim X(t) = unit·res μ_t (RestrictionSpacesOfStationsPartIII §1.5(d)), dim Y(t, p, m) = B·unit·res μ_t (HotPage (1)). Preservation: resX(s, t)∘ev(s, floorWide) = ev(t, floorWide) (ColdPage (8)) with 2.7(a) at floorWide, beyond μ_s and μ_t (RestrictionSpacesOfStationsPartII §1.1(c)), and 2.9(d) for the hot slots. Dimensions: Sync (3) at μ_t and 2.9(c).

*Needs:* 2.7; 2.8; 2.9; RestrictionSpacesOfStations §§1.6 and 3.11; RestrictionSpacesOfStationsPartII §§1.1, 3.9 and 3.11; RestrictionSpacesOfStationsPartIII §§1.5 and 2.10; RestrictionToSynchronizedIntervalsPartIII §1.7; and the sections of HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib ER/Rebase/Radial.lean (Slot.Carve with cell, t, le, muOn, nuOn, mod, refl, trim, then_sub, trim_eq_self; SplitCell with left, right, mu, nu; tight_interval, split_trim, tighten); ER/Rebase/Reed.lean (Reed with base, ker, dim_image, bound, plus, tight, stable, image, split_inj, split; Sync.res, Sync.cold, Sync.hot, Sync.res_canon).

Comparison. (a) and (b) apply the rule of RestrictionToSynchronizedIntervalsPartIII §1.7(b) in its quadratic form, with the specialisation written in the routes. Classically, the uniqueness clause of the sewing lemma (YoungIntegrationAndRoughPaths §2.1: two additive functions of intervals within K(t − s)^γ′, γ′ > 1, of one germ are equal) is the additive, two-sided counterpart of (a), and Fekete's lemma (SubadditiveAndMultiplicativeErgodicTheorems §1.1) the counterpart for sequences. OAI26TSF §16.4.2 (p. 451) obtains proportionality on masks by permutation invariance and doubling, with block elimination for branch matrices; the library obtains proportionality on every carved slot from one exact total and the subadditivity of slices, which is (c).

*Status:* definitions; carving, (a)–(c) T1; (d) T2.

**Checks.**
- *(a) needs legality.* Let G > ⊥ be a scale and ε = res(1/v(G)). As v(G) is infinite, 1/v(G) is positive, smaller than every standard 1/n and not tiny at G (HyperfiniteLengthCategoriesPartII §1.2, Checks), so 0 < ε < 1/n in R for every standard n ≥ 1. On [0, 1] let φ(t) = 0 when t is tiny at ⊥ (infinitesimal) and φ(t) = ε otherwise, and put f(x, y) = φ(x) − φ(y). Then f(a, x) + f(x, y) = f(a, y), and −f(x, y) ≤ res((y − x)²) for 0 ≤ x < y ≤ 1, so the hypotheses of (a) hold with C = 1: the left side is 0 unless x is infinitesimal and y is not, and then y − x > 2^(−n) for a standard n, so res((y − x)²) ≥ 4^(−n) > ε. Yet f(0, 1) = −ε < 0. The predicate k ↦ f(0, 1/(k + 1)) ≠ 0 on ℕˢ holds at every standard k and at no infinite k, so by overspill (HyperfiniteLengthCategories §4.13(c)) it is not legal; were f(0, ·) legal, so would it be (HyperfiniteLengthCategories §4.11). Legality is what excludes such an f, and the conclusion fails without it.
- *(b) attained.* f(c) = δ·res ν_c satisfies both hypotheses, the first with equality by the additivity of ν and the second as μ_c/c.b ≤ ν_c (RestrictionSpacesOfStations §1.6(b)); the conclusion holds with equality.
- *The rank condition of a reed is what the pages give.* For the cold reed of (d), rank slice(rad(s), t.a, t.b) = unit·res μ_s(t.a, t.b) = unit·res μ_t = dim X(t) for t carving s; for the hot reed, B·unit·res μ_t = dim Y(t, p, m). Carving keeps the thickness: for t ≤ s with t.t < s.t, μ_s(t.a, t.b) = s.t·log(t.b/t.a) exceeds μ_t = t.t·log(t.b/t.a), and when the difference is not tiny at G and unit > 0 the rank condition fails; reeds run over carved slots only.

### Examples

The arcs (1, 3), (1, √3) and (√3, 3) of the prime 3 and their shares (2.6); the zero cut and the full cut of rooted plates, with their bindings ⊥ and V₂(x, p) (2.7) and their slot bindings ⊥ and Y₂(s, p) (2.9); the classical bar ℤ/p² and the twin bound (2.8); an additive function on [0, 1] with values in R_G, G > ⊥, that is not legal (2.10).

### Dependencies

2.6 uses HyperfiniteLengthCategories §2.5, HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6 and 5.14, RestrictionSpacesOfStations §§1.5 and 1.6, RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.6, 3.12 and 5.19, RestrictionSpacesOfStationsPartIII §2.12 and RestrictionToSynchronizedIntervalsPartIII §1.7. 2.7 uses HyperfiniteLengthCategoriesPartII §2.6, HyperfiniteLengthCategoriesPartIII §§3.9, 3.12 and 3.13, RestrictionSpacesOfStations §§5.17 and 5.18, RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.4, 1.5, 2.7, 3.8, 3.14, 3.16, 5.19 and 5.20 and RestrictionSpacesOfStationsPartIII §§1.5, 2.10 and 2.12. 2.8 uses 2.6, 2.7, HyperfiniteLengthCategoriesPartII §2.6, HyperfiniteLengthCategoriesPartIII §§3.9 and 3.12, RestrictionSpacesOfStations §§2.8, 2.9 and 3.11, RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.4, 3.14 and 5.19, RestrictionSpacesOfStationsPartIII §§2.10 and 2.12 and Mathlib `le_of_forall_pos_le_add`. 2.9 uses 1.4, 2.7, 2.8, HyperfiniteLengthCategoriesPartIII §§3.9 and 3.12, RestrictionSpacesOfStations §§2.8, 2.9, 2.10 and 3.11, RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.6, 2.7, 3.11, 3.12, 3.14, 3.16, 5.19 and 5.20 and RestrictionSpacesOfStationsPartIII §2.10. 2.10 uses 2.7, 2.8, 2.9, HyperfiniteLengthCategoriesPartII §2.6, HyperfiniteLengthCategoriesPartIII §§3.9, 3.10 and 3.12, RestrictionSpacesOfStations §§1.6 and 3.11, RestrictionSpacesOfStationsPartII §§1.1, 3.9 and 3.11, RestrictionSpacesOfStationsPartIII §§1.5 and 2.10 and RestrictionToSynchronizedIntervalsPartIII §1.7. Only the Checks use the classical model of free bars (RestrictionSpacesOfStations §2.9), DigitPage (6), the scales of HyperfiniteLengthCategoriesPartII §1.2 and overspill (HyperfiniteLengthCategories §4.13).

## Downstream consumers

- *RestrictionToSynchronizedIntervalsPartVI* (slot bindings kept by branch, vertical and local actions, suffix saturation, spreads, joints and lens bindings) is to use 1.1 (as the place where the restriction of a predicate to a subquotient is compared), 1.4(c), 2.6(a), 2.6(c), 2.7 with (a), 2.8(f), 2.9 with its Preliminaries, Definition, (c) and (d), and 2.10 with (a)–(d).
- *RestrictionToSynchronizedIntervalsPartVII* (the rebased trial, its pages and totality, good cuts, the gain law, mesh sales, nets and the upgrade) is to use 1.1(a)–(c), 1.2 with (a)–(d), 1.3 with (a)–(d), 1.4 with (a) and (b), 1.5(a) and (b), 2.6(a), (c) and (d), 2.7 with its Preliminaries, Definition, (a) and (b), 2.8(f), 2.9 with its Definition and (a)–(e), and 2.10(c) and (d). It is planned to frame the rebased hot objects by the sector projections of 1.3(d), to build the rebased printing by stitches, ports and descended maps, and to derive the cold page of the rebased trial from 1.5(b).
- *InternalWeakCurvesPartII* is to state its portals as spans whose relation is a relation in the sense of 1.1, and to use 1.1(a), 1.1(c′) and 1.2(a′) for every span.
- Through Parts VI and VII, *RestrictionToSynchronizedIntervalsPartVIII* is planned to prove the family's headlines, and through it the results named in the Summary are reached.

## Scope and ownership

**What this roadmap owns.** The calculus of relations presenting a subquotient inside one length category at a scale: matching, partial surjections, presentations, descent of subobjects with its dimension formula for every relation, descent of maps with the descended map desc, restriction and push-forward of relations, products, maps into many targets, sheets of a wire with their stitches and anchors, ports, and the passage of mounts, drips, rolls, free bars and wraps to a presented subquotient (Layer 1, 1.1–1.4); the joins of reductions and the cold balance (1.5); and, for rooted plain plates with a synchronized cut, shares of arcs and subadditivity on arcs, recentring and the guards of rebased sheets, the bindings, heat and the exact balance, slot bindings and their radial families (Layer 2). The two layers keep the family's order, which the dependencies force: Layer 2 uses 1.4 in 2.9.

**What it leaves to others.**
- Relations, maps, images, kernels, quotients and the leakage of a length category are HyperfiniteLengthCategoriesPartIII §§3.9–3.14; sectors, obj(σ) and down with its dimension are HyperfiniteLengthCategoriesPartVI §4.14, of which 1.3(d) shows that the sector projection is a presentation, citing that section for the dimension formula of down rather than deriving it again. The identity dim f(U) = leak(U, ker f) used in 1.4(c) is the case V = ⊥ of HyperfiniteLengthCategoriesPartIII §3.12(d) and is cited there, not stated again.
- Rolls, free bars, radial views and gauges are RestrictionSpacesOfStations §§2.8–2.10, 3.11 and 5.17–5.18; the plates, their nine pages, plus slots, the air page, drips, mounts and wraps are RestrictionSpacesOfStationsPartII; synchronized cuts, rooted plates, spans and rebased sheets are RestrictionSpacesOfStationsPartIII §§2.10 and 2.12. Every page and the class Rooted are hypotheses here; no page is proved.
- The rule that telescopes a function of intervals, in its quadratic and chunk forms, is RestrictionToSynchronizedIntervalsPartIII §1.7(b); 2.6(b) and 2.10(a)–(b) are its specialisations, with the routes written out.
- The family's three headlines are not stated here: the arrangement, which RestrictionToSynchronizedIntervalsPartII plans to state (the family's §14(b) of that Part), and, with it, the soundness of the rolling and the closing statement, which RestrictionToSynchronizedIntervalsPartVIII plans to prove (the family's §§19–21 of that Part), these being the short numbers by which the parts of the family cite each other. Nor is the rendering contract, RestrictionToSynchronizedIntervals §6.17 (the family's §17 of Part I), which is a hypothesis of those headlines; no statement here takes the contract.
- Branch, vertical and local actions on bindings, suffix saturation, spreads, joints and lens bindings, and the rebased trial with its pages, are not treated here; the Parts that plan them are named under Downstream consumers above.
- The manuscripts' module hypotheses and their proof of Theorem 16.13 of OAI26TSF are not followed; the comparisons above say where the routes differ.

**Compared only.** These are not inputs of any route here. Mathlib's second isomorphism theorem and induced maps between quotients of modules (`LinearMap.quotientInfEquivSupQuotient`, `Submodule.mapQ`, `Submodule.ker_mapQ`, `Submodule.range_mapQ`, `Submodule.toLinearPMap`) and its rank bound `LinearMap.rank_add_le` are the module forms of 1.1(c), 1.2(b) and 2.8(a). Tau Ceti's `TauCeti.SubquotientPresentation`, which SpectralSequencesAndConvergence §1.1 plans, is the lengthless form of 1.1 and 1.2 in an abelian category. InterpolationAtRetainedPlacesPartIV §0.27 is the second isomorphism theorem for two zones of a wire, and InterpolationAtRetainedPlacesPartIV §5.22(c) the rank of the joint evaluation of the runs of that roadmap. DimensionModulesAndDefinableSubspaces §§3.4, 4.1 and 4.6 are the corresponding facts for strict calculi. YoungIntegrationAndRoughPaths §2.1 and SubadditiveAndMultiplicativeErgodicTheorems §1.1 are the classical counterparts of the interval rules of 2.10(a)–(b).

**Shared with InternalWeakCurvesPartII.** That roadmap plans its portals as spans whose relation is a relation in the sense of 1.1, with its sending of subobjects as descent, its seeing as matching and its maps of portals as pairs that keep matching (1.2(a′)). The calculus of relations is owned here, at the generality of every relation (1.1(c′), 1.2(a′)); what concerns spans only is left to that roadmap.

## Exact supplier contracts

### From Mathlib

- `le_of_forall_pos_le_add` (Mathlib/Algebra/Order/Monoid/Unbundled/ExistsOfLE.lean, the additive form of `le_of_forall_one_lt_le_mul`): in a densely ordered, linearly ordered additive monoid in which a ≤ b gives some c with b = a + c and addition reflects <, if a ≤ b + ε for every ε > 0 then a ≤ b. Used in 2.8(f), in the residue field R, an ordered field.

### From Tau Ceti

Nothing is consumed. `TauCeti.SubquotientPresentation` (TauCeti/CategoryTheory/Abelian/SubquotientPresentation.lean) is compared in 1.1 and 1.2.

### From TauCetiRoadmap.HyperfiniteLengthCategories

- §2.5: transfer of standard statements to internal objects (the internal logarithm in 2.6(a)).
- §4.11: the closure rules of legality, among them definitions by cases (desc in 1.2(d)).
- §4.13: overspill for legal predicates on ℕˢ (the first Check of 2.10).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartII

- §1.1: ≤ₐ and =ₐ at a value; §1.2: scales, their values v(g), moderate and tiny elements, and tiny at G giving tiny at g ≤ G; for a scale G > ⊥, v(G) is infinite and 1/v(G) is not tiny at G (stated among the Checks of that section; used in the first Check of 2.10).
- §2.6: the residue field R = R_G, val (order-preserving) and res (additive and multiplicative on moderate elements, res 1 = 1, ≤ₐ at v(G) between values being ≤ in R); §2.7: small types and legal residue families.
- §4.12: residue sums over G-small types; §5.14: the sequences Ej_i and scales EjS_i, with 1/Ej_30 tiny at EjS_17.

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartIII

- §2.4 (length categories), §2.7 (rank–nullity, modularity and detection for zones).
- §3.9 (objects, subobjects, dim with modularity and strictness, hulls), §3.10 (descending wire maps, binary products and the dimension of a product), §3.11 (relations with dom, range, ker, vert, images, preimages, composites, graphs, and dim vert R + dim dom R = dim R = dim ker R + dim range R), §3.12 (maps, images, preimages, rank–nullity on every subobject, and D(f(U), V) = D(U, f⁻¹V), whose case V = ⊥ is the first claim of 1.4(c)), §3.13 (injective, surjective and bijective maps and their dimension criteria), §3.14 (subobjects as objects with injective inclusions, quotients, and the leakage of subobjects).
- §2.22 (algebraic length categories, among them the finite-dimensional vector spaces with their dimension) and §3.23 (the calculus of §§3.9–3.14 in every algebraic length category), for the Checks of Layer 1 only.
- §4.15 (hyperfinite products, maps into them and their components), §4.17 (the dimension of a hyperfinite product).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartVI

- §4.14: sectors σ = (lo ≤ hi), obj(σ) = hi/lo, up and down, with up(down T) = (T ⊓ hi) ⊔ lo and the dimension formulas of §4.14(a).

### From TauCetiRoadmap.RestrictionSpacesOfStations

- §1.5 (internal primes, num p ≥ 2, log p > 0), §1.6 (slots, μ and ν with μ/b ≤ ν ≤ μ/a, cells, μ_s(l, r) ≤ (t/a)(r − l), restrictions s|(l, r)).
- §2.8 (rolling actions: rolls preserve subobjects, act coordinatewise on products and commute with maps; the Galois connection and dim ρ_t(U) = dim U − dim(U ⊓ Ker_t)), §2.9 (free bars: dimensions, U ⊓ Im_t = ρ_t(U) for U free in X free, Ker_t = Im_(B′−t) in a bar of length B′, the chord), §2.10 (exactness of free bars, in particular the freeness of an image with a free kernel, (c)).
- §3.11 (projectors with the leak formula and U ⊓ range p ≤ p(U); radial views with their slices).
- §5.17 (reduction data and gauges), §5.18 (monotonicity and dimension of reductions, carrying).

### From TauCetiRoadmap.RestrictionSpacesOfStationsPartII

- §1.1 (widths, live slots, floorWide, ledge, loft and the scale d), §1.2 (mat, OK, ht, priceB, CheapB, Pass, powMat, natMat, fare, logSize, step, with fare(p, step(p, x)) ≈ x for p in the menu and x ≥ 0), §1.4 (motors, sections V, V₂, film, Vy, proj, red₂ and their freeness), §1.5 (crops of free bars), §1.6 (modes, twists, validity, load).
- §2.7 (printings and plates: vx, vy, vy₂, ev, resX, rad, Y, ey, resY, radY, Y₂, ey₂, ver₂, res₂, tray, pour, cut, arc, powY).
- §3.8 (SectionPage), §3.9 (ColdPage), §3.11 (HotPage), §3.12 (Seat, unwind, Mounts and TrayPage), §3.14 (DigitPage), §3.16 (Pages).
- §5.19 (plus slots, onDouble, onMiddle, airs and AirPage), §5.20 (drips, the criterion for mounts, wraps and the freeness of their drips).

### From TauCetiRoadmap.RestrictionSpacesOfStationsPartIII

- §1.5 (evaluation below and above the critical width: ev(s, x)∘vx(μ_s, x, 1) = id for μ_s ≲ x, resX surjective, dim X(s) = unit·res μ_s).
- §2.10 (restrict, mass, Sync with its clauses (1)–(6)), §2.12 (mesh parameters, Rooted with its clauses, spans, amounts and rebased sheets).

### From TauCetiRoadmap.RestrictionToSynchronizedIntervalsPartIII

- §1.7(b): telescoping on an interval. For scales g ≤ G, a ≤ b with b − a moderate at g, and f : ℝˢ × ℝˢ → R with f(a, ·) legal and val f(a, y) ≤ₐ val f(a, x) + val f(x, y) at v(g) for a ≤ x ≤ y ≤ b: if val f(x, y) ≤ₐ C·(y − x)² with C moderate at g (quadratic form), or val f(x, y) ≤ₐ 0 whenever y − x ≤ d with d > 0 and 1/d moderate at g (chunk form), then val f(a, b) ≤ₐ 0.

## References

- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition; machine-written, not refereed. Theorem 16.13 (p. 443) and its proof in §16.4, with §16.4.2 (p. 451); §16.4.3 (pp. 452–453); Theorem 18.10(3) (p. 490).
- [OAI26BSD] OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, OpenAI Math Release preprint, December 19, 2026 edition; machine-written, not refereed. Theorem 3.80 (p. 102) and its proof in §3.7.5 (p. 103).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math at commit 25d68c0, folder lean/OAI/NumberTheory: EllipticRank/Rebase (Frames, ThroughImage, ThroughPre, Send, Couple, SubTrace, Many, Stitch, Duo, Port, Half, Hem, Shrink, Spiral, Hatch, Bind, Through, Heat, Balance, Knot, PrefixSplit, Radial, Reed) and RankCircuits/VF (Spiral, ArcSlot); machine-written, not refereed; consulted as text.
