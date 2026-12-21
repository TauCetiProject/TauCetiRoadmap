# Roadmap: annular Khovanov and gl(N) homology, and links in thickened surfaces and in `S¹ × S²`

**Summary.** A link in the thickened annulus `A × I` is a link in `S³` together with an unknotted
axis disjoint from it; its diagrams are link diagrams in the plane with a puncture. Smoothing the
crossings of such a diagram leaves circles of two kinds: *trivial* circles, which bound a disc in
the punctured plane, and *essential* circles, which go once around the puncture. Labelling an
essential circle `1` or `X` gives it an *annular degree* `+1` or `−1`, and a trivial circle has
annular degree `0`. Every merge and split map of the Khovanov complex keeps or lowers the total
annular degree, never raises it. Keeping only the part of the differential that preserves the
annular degree gives the *annular (sutured) Khovanov complex* of Asaeda–Przytycki–Sikora and
Roberts, and its homology `AKh^{h,q,k}(L)` is triply graded. This roadmap constructs this theory
with coefficients in every commutative ring, and four of its relatives: the annular gl(N) homology
of Queffelec–Rose for every `N`, with its `sl_N` action, of which the annular Khovanov theory is
the case `N = 2`; the theory of links in thickened surfaces of Asaeda–Przytycki–Sikora; the
categorical traces through which every annular theory here is a horizontal trace of a foam
2-category; and Rozansky's and Willis's Khovanov homology of links in `S¹ × S²` and
`#^r(S¹ × S²)`.

The headline theorems are these.

- *Invariance and the spectral sequence.* For links in `A × I` presented as annular closures of
  tangle diagrams, `AKh(L; R)` is an invariant of the annular isotopy class. There is a spectral
  sequence from `AKh(L; R)` to `Kh(L; R)`, so over a field `dim AKh(L) ≥ dim Kh(L)`. Its graded
  Euler characteristic, a Laurent polynomial in `q` and a variable `s` recording `k`, is up to
  normalization the image of `L` in the Kauffman bracket skein module of the annulus under the map
  sending the core to `q s + q⁻¹ s⁻¹`.
- *Braid closures.* The closure of the trivial braid on `m` strands has `AKh = V^{⊗m}`, with
  `V = R⟨v₊, v₋⟩` in bidegrees `(q, k) = (1, 1)` and `(−1, −1)`. For every braid word `β` on `m`
  strands with exponent sum `w`, the summand of `AKh` of its closure in annular degree `k = m` is a
  single copy of `R`, in bidegree `(h, q) = (0, m + w)`. Annular closures of conjugate braids have
  isomorphic annular homology.
- *The `sl₂` action and Schur–Weyl duality* (Grigsby–Licata–Wehrli). `AKh(L; R)` carries an action
  of `sl₂` by maps commuting with the differential, for which `k` is the weight grading and which
  preserves the cochain degree and `q − k`. Rotating Temperley–Lieb diagrams around the core
  gives annular cobordisms between concentric circles, and their maps on `V^{⊗n}` are the
  Temperley–Lieb evaluation representation at loop value `2`; over a field of characteristic zero
  their image is exactly the commutant of `sl₂`. Over `ℂ` this action is the case `N = 2` of the
  `sl_N` action below.
- *Annular gl(N) homology* (Queffelec–Rose, Queffelec–Rose–Sartori). For every `N ≥ 1`, the annular
  foam category is the horizontal trace `hTr(NFoam, id)` of the gl(N) foam 2-category, and the
  annular closure of a colored tangle complex is its trace class, invariant under annular moves.
  Over a field of characteristic zero every complex over it is homotopy equivalent to one of
  concentric labelled circles, the vertical trace; over `ℂ`, sending an `a`-labelled circle to
  `Λᵃℂᴺ` gives annular gl(N) homology `AKhR_N`, an invariant of colored annular links carrying an
  action of
  `sl_N`, whose Euler characteristic is the class in the `sl_N` skein module of the annulus and
  which has a spectral sequence to colored gl(N) homology. At `N = 2` and label `1` it is
  `AKh`, `sl₂`-equivariantly.
- *Traces.* The annular Bar-Natan category is the horizontal trace of Bar-Natan's 2-category of
  flat tangles and cobordisms, the rank-two case of the annular foam category; the annular closure
  of a tangle complex is its trace class, and annular homology is the evaluation of that class. The `q`-twisted trace of
  Beliakova–Putyra–Wehrli gives a quantum annular invariant specializing to it at `q = 1`. Over
  `𝔽₂`, the Hochschild homology of the Khovanov–Seidel complex of a braid `σ ∈ B_(m+1)`, over the
  Khovanov–Seidel algebra on `m + 1` vertices, is the next-to-top annular summand
  `AKh(·; k = m − 1)` of the mirror of its closure (Auroux–Grigsby–Wehrli).
- *Derived traces* (Gorsky–Hogancamp–Wedrich). A dg 2-category with strict composition has a
  derived horizontal trace, possibly twisted by a strict automorphism, and derived relative tensor
  products of strict module families. These are dg categories built from cyclic and two-sided
  bar constructions. They are independent of the model, satisfy Fubini for disjoint cuts, and, for
  a strict linear 2-category, have its horizontal trace as `H⁰`. For the Bar-Natan 2-category, the
  derived endomorphisms of the
  closure of the identity on `n` points are the Hochschild chains of the arc algebra `Hⁿ`.
- *Thickened surfaces.* For a compact oriented surface `F`, links in `F × I` have a triply graded
  homology whose third grading takes values in the free abelian group on free homotopy classes of
  essential curves; it is an invariant of isotopy in `F × I`, its graded Euler characteristic is,
  up to normalization, the image of the link's class in Przytycki's skein module of `F × I` (free
  on the multicurves of `F`) under an injective map sending an essential curve of class `γ` to
  `q γ + q⁻¹ γ⁻¹`, and for the annulus it is `AKh`. Cobordisms in `(F × I) × I`, relative to
  `∂F`, are presented by movies of diagrams on `F`, and two movies present isotopic cobordisms
  exactly when they are related by the Carter–Saito movie moves in discs of `F`, distant
  interchanges and homotopies of isotopies of `F`; this is the relative movie theorem of the
  KnottedSurfaceMovies roadmap, recorded here for the surfaces on which the theory lives.
- *Links in `S¹ × S²`* (Rozansky, Willis). If a link `L ⊂ S¹ × S²` meets a sphere `pt × S²` in `2n`
  points, the Khovanov homologies of the closures in `S³` of `T Δ^(2k)`, where `T` is the cut-open
  tangle and `Δ²` the positive full twist on `2n` strands, normalized by the crossings of `T` only,
  stabilize in each bidegree as `k → ∞`. Over `ℚ` the limit is the Hochschild homology of
  Khovanov's bimodule complex of `T` over the arc algebra `Hⁿ`. Up to an overall shift of the
  bigrading the limit depends only on the isotopy class of `L` in `S¹ × S²`, and the same
  construction, with one full-twist site for each `S¹ × S²` summand, gives an invariant of links in
  `#^r(S¹ × S²)`.

[KhovanovHomology](../KhovanovHomology/README.md) supplies the Khovanov complex, the local planar
calculus and open models, the formal surface category, Reidemeister invariance and the plane
geometry; this roadmap is its annular refinement, and every annular statement specializes to it
by forgetting the puncture. [Foams](../Foams/README.md) supplies the gl(N) foam and Bar-Natan
monoidal 2-categories and their planar operations, whose horizontal traces are the annular foam
categories and the annular Bar-Natan category.
[TemperleyLieb](../TemperleyLieb/README.md) and the affine layer of
[TemperleyLiebOperatorAlgebras](../TemperleyLiebOperatorAlgebras/README.md) supply the
Temperley–Lieb evaluation representation and the affine diagrams that the essential-circle
calculus realizes. The KhovanovArcAlgebras roadmap supplies the arc algebras `Hⁿ`, the tangle
bimodules and their Hochschild homology, consumed in the `S¹ × S²` layer and in the derived trace.
The GlNLinkHomologyFunctoriality roadmap supplies the tangle diagrams with labelled components on
which the annular closure is defined, complexes over the foam disk categories, the comparison of
Bar-Natan and gl(2) foams and the view from behind; the EquivariantGlNLinkHomology roadmap supplies
the colored tangle complexes and their Reidemeister equivalences at every rank; the
TwoKacMoodyAlgebras roadmap supplies horizontal traces of linear bicategories, the foamation
2-functor of categorified skew Howe duality and the identification of vertical traces of categorified quantum groups with current algebras; and
the KnottedSurfaceMovies roadmap diagrams on surfaces,
the Reidemeister theorem in `F × I` and the movie theorem for cobordisms in `(F × I) × I`. The LocalizationOfDGCategories roadmap supplies the two-sided
bar constructions from which the derived traces are built.

Layer 1 defines annular diagrams as annular closures of tangle diagrams, with their essential
circles, nesting and moves. Layer 2 relates them to smooth links in a solid torus. Layer 3 builds
the annular filtration, the annular complex and its homology, and proves invariance, the spectral
sequence, the Euler characteristic and the braid computations. Layer 4 constructs the `sl₂` action
and the Schur–Weyl comparison. Layer 5 develops derived horizontal traces, the
annular Bar-Natan category, the quantum annular invariant, the Hochschild comparison for
Khovanov–Seidel complexes, and, for every `N`, the annular foam category, annular gl(N) homology
and its `sl_N` action, with the rank-two theory of Layers 3–4 and §5.3 as the case `N = 2`. Layer 6 treats links in thickened surfaces and records the movie
presentation of cobordisms between them, and Layer 7 links in `S¹ × S²` and `#^r(S¹ × S²)`.

## How to read the build

Layers 1 and 3 are combinatorial and algebraic and need from the geometry only the open models of
KhovanovHomology §1.6. Layer 2 is the geometric comparison; Layer 3 needs it only for the
statement about smooth links in §3.6. Layer 4 needs Layer 3 and TemperleyLieb. Layer 5 needs
Layer 3, TwoKacMoodyAlgebras §0.7, Foams Layers 3–5 and 7, and for §5.6 ZigzagPreprojective Layer 8; its §5.2
needs only §5.1 for the general theory, LocalizationOfDGCategories Layer 6, and, for the
comparison with arc algebras, Foams Layer 5 and KhovanovArcAlgebras Layers 6–7; its §§5.7–5.8 need
§§5.1 and 5.3, Foams §§4.1–4.2 and 5.1, EquivariantGlNLinkHomology Layers 2–3 and
TwoKacMoodyAlgebras §§5.1–5.2 and 6.1–6.2. Layer 6
generalizes Layers 1–3 from the annulus to an arbitrary compact oriented surface; it is placed
after them because its proofs reuse theirs. Its diagrams, Reidemeister theorem and movie theorem (§§6.1, 6.3,
6.4) are those of the KnottedSurfaceMovies roadmap. Layer 7 needs Layers 1–3 and, for its Hochschild
description, the KhovanovArcAlgebras roadmap. Each subsection's *Needs:* line lists its inputs.

## Conventions

1. **Annulus and puncture.** The annulus is `A = {z ∈ ℂ : 1 ≤ |z| ≤ 2}` and its thickening `A × I`
   with `I = [0, 1]`, embedded in `ℝ³` by `(z, t) ↦ (Re z, Im z, t − ½)`; its open interior is the
   open solid torus `V`. Annular diagrams live in `ℝ² ∖ {0}`; the *puncture* is the origin, and the
   axis is the `z`-axis together with the point at infinity.
2. **Annular closure.** For a tangle diagram `T` with `m` endpoints on the bottom and `m` on the top
   of the square `[0, 1]²`, the endpoints at positions `1/(m+1), …, m/(m+1)`, the *annular closure*
   `T̂` places the square to the right of the puncture and joins top endpoint `i` to bottom
   endpoint `i` by a return arc passing to the left of the puncture, the return arcs nested with
   endpoint `1` innermost. This is the braid closure convention of KhovanovHomology §8.7 and of
   Tau Ceti's `TauCeti.BraidWord.closure`, with the puncture added inside the innermost return arc.
   The *seam* is the horizontal ray from the puncture to the left; it meets the return arcs in
   positions `1, …, m`, from the inside out, and nothing else.
3. **Gradings.**

   | Item | Convention |
   | --- | --- |
   | Cochain and quantum degrees | Those of KhovanovHomology: cochain differential of degree `+1`, `1` of quantum degree `+1`, `X` of quantum degree `−1`, state normalization `|S| − n₋` and `|S| + n₊ − 2n₋` |
   | Annular degree | On an essential circle `1` has `k = +1` and `X` has `k = −1`; on a trivial circle both have `k = 0`; `k` of an enhanced state is the sum over its circles |
   | Names of generators | On essential circles `v₊ = 1`, `v₋ = X`; on trivial circles `w₊ = 1`, `w₋ = X` |
   | Filtration | Increasing in `k`: `F_k` is spanned by enhanced states of annular degree `≤ k`; the Khovanov differential maps `F_k` into `F_k` |
   | Trigrading | `AKh^{h,q,k}`: cochain degree `h`, quantum degree `q`, annular degree `k`. Grigsby–Licata–Wehrli use `j′ = q − k` |
   | `sl₂` | Standard basis `e, f, h` with `[e, f] = h`, `[h, e] = 2e`, `[h, f] = −2f`; on `V`, `e v₋ = v₊`, `f v₊ = v₋`, `h v_± = ± v_±`; `V*` carries the dual action `(xξ)(v) = −ξ(xv)` |
   | Mirror | Exchanging every over- and under-strand (Tau Ceti's `TauCeti.OrientedPDCode.mirror`) |

4. **Nesting and the `V`/`V*` assignment.** In a resolution of an annular diagram the essential
   circles are pairwise disjoint and each separates the puncture from infinity, so they are
   linearly ordered by nesting. Number them `C₁, …, C_r` from the puncture outward. Following
   Grigsby–Licata–Wehrli §4.2.1, `C_i` is assigned `V` if `i` is odd and `V*` if `i` is even, and
   trivial circles are assigned the trivial two-dimensional module `W = R⟨w₊, w₋⟩`. The
   identification of labels on `V*` sends `v₊` to the dual vector of `v₋` and `v₋` to the dual
   vector of `v₊`, so both labels keep their weight.
5. **Coefficients.** The annular complex is constructed over `ℤ` and extended to every
   commutative ring `R`, with the universe conventions of KhovanovHomology, Convention 5. Layer 4's
   Schur–Weyl comparison is over a field of characteristic zero; §5.5 is over a field; §5.6 is over
   `𝔽₂`, the coefficients of Auroux–Grigsby–Wehrli; the Hochschild description of §7.3 is over `ℚ`,
   the coefficients of Rozansky; the annular evaluation of §5.7 is over a field of characteristic
   zero, and the generation of its morphisms by the annular foams `Fᵣ`, `Eᵣ` (§5.7) and all of §5.8
   are over `ℂ`, the coefficients of Queffelec–Rose–Sartori and of TwoKacMoodyAlgebras §§6.1–6.2,
   in each case with every `eᵢ` sent to `0`; every other statement is over every commutative ring
   unless it names a field.
6. **Torus braids.** `Δ²_m` is the positive full twist on `m` strands, the braid word
   `(σ₁σ₂⋯σ_(m−1))^m` in Tau Ceti's `TauCeti.BraidWord m` (`fullTwist m`).
7. **Names.** A backticked name without a library prefix is declared in `Suggested.lean`, in the
   namespace `TauCetiRoadmap.AnnularKhovanovHomology`; every other target is described in prose.
   Suggested homes: `TauCeti/KnotTheory/Annular/` for Layers 1, 3 and 4, `TauCeti/KnotTheory/Surface/`
   for Layer 6, `TauCeti/KnotTheory/SOneSTwo/` for Layer 7, `TauCeti/CategoryTheory/DG/Trace/` for §5.2 and `TauCeti/Algebra/Homology/LowerTriangular/` for §3.1.

## Layer 1: annular diagrams, essential circles and moves

### 1.1 Annular closures of tangle diagrams

A *balanced tangle diagram* on `m` strands is a tangle diagram of GlNLinkHomologyFunctoriality §2.1,
all labels `1`, that is an open model of KhovanovHomology §1.6 in the square, with `m` boundary ports
on the bottom edge and `m` on the top edge in the positions of Convention 2 and no ports on the
vertical edges. Construct the annular closure `T̂` as a closed open model in `ℝ² ∖ {0}` by gluing the
square to the fixed return-arc model of Convention 2, and its underlying planar oriented PD-code
`toPDCode T̂` with crossings numbered as in `T`, using the empty-boundary case of the planar
calculus of KhovanovHomology §1.8; orientations of the return arcs are inherited from `T`. Prove
that `toPDCode T̂` is planar (`TauCeti.PDCode.IsPlanar`). Composition of balanced tangle diagrams
(stacking `T₂` on top of `T₁`) is the planar operation of Foams §7.2 with two inputs; tangles with a
different number of endpoints on bottom and top are composed in the same way, and annular closure
is only applied to balanced composites.

A *colored* balanced tangle diagram of rank `N` is the same with labels in `{1, …, N}` (a colored
tangle diagram of GlNLinkHomologyFunctoriality §2.1) whose top and bottom words of signed labels
agree, so that the return arcs carry labels and orientations; its annular closure is built in the
same way and carries the labels. The annular moves of §1.4 apply verbatim to colored closures, with
the colored local moves of GlNLinkHomologyFunctoriality §3.1 in the square. Only §§5.7–5.8 use
labels other than `1`.

Construct, for every braid word `β : TauCeti.BraidWord m`, its tangle diagram (strands upward,
crossing of the letter `(i, ε)` between positions `i` and `i + 1`, as in the module docstring of
`TauCeti.BraidWord.closure`), and prove that the underlying PD-code of its annular closure is
`TauCeti.BraidWord.closure β`, up to the relabelling of half-edges of a
`TauCeti.PDCode.SmoothingEquiv`; in particular `TauCeti.BraidWord.closure β` is planar
(`isPlanar_closure`).

*Needs:* KhovanovHomology §§1.6, 1.8, 8.7; GlNLinkHomologyFunctoriality §2.1; Foams §7.2; Tau Ceti
`TauCeti.BraidWord`, `TauCeti.BraidWord.closure`, `TauCeti.BraidWord.closure_nil`,
`TauCeti.PDCode.IsPlanar`, `TauCeti.PDCode.SmoothingEquiv`.

**Checks.**
- The closure of the empty word on `m` strands is the unlink of `m` concentric circles around the
  puncture, each counterclockwise, matching `TauCeti.BraidWord.closure_nil` with all orientation
  bits `true`.
- The tangle on two strands consisting of a cap joining the two bottom ports and a cup joining the
  two top ports has an annular closure with one circle, which crosses the seam twice. Its
  underlying PD-code has no crossings and one crossing-free component; the annular structure, not
  the PD-code, records that the circle is trivial.

### 1.2 Annular PD-codes and seam points

An *annular PD-code* is the PD-level record of an annular closure: a planar oriented PD-code `D`
together with its *seam*, the list of the arcs or crossing-free components met by the seam in
positions `1, …, m`. An arc is named by one of its half-edges (`Fin (4 * n)`) up to `D.edgePair`,
and a crossing-free component by its label in `Fin D.crossinglessComponentCount`. The list may
repeat an arc, since one arc of `D` can pass through several return arcs. Define annular PD-codes
as this structure, the map `T ↦ (toPDCode T̂, seam)` from balanced tangle diagrams, and the
predicate *realizable*: being in the image of this map. All later constructions are stated for
realizable annular PD-codes, and the instance for braid words is the annular closure of `β`, whose
seam meets position `p` on the arc leaving the topmost crossing involving `p` (or on the
crossing-free circle at `p`, by `TauCeti.BraidWord.crossinglessPosition`).

Prove that the seam parity is an invariant of an arc: the *seam count* of a half-edge is the number
of occurrences of its arc in the seam, and it is invariant under `D.edgePair`. Prove that the
annular PD-code of an annular closure determines the closure up to planar equivalence in
`ℝ² ∖ {0}` fixing the seam.

*Needs:* §1.1; Tau Ceti `TauCeti.OrientedPDCode`, `TauCeti.PDCode.edgePair`,
`TauCeti.BraidWord.nextCrossing`, `TauCeti.BraidWord.crossingsAt`,
`TauCeti.BraidWord.crossinglessPosition`.

### 1.3 Essential and trivial circles, nesting

For a state `s` and a resolution circle `C : D.ResolvedCircle s` of a realizable annular PD-code,
define its *seam count* as the sum of the seam counts of the arcs it traverses (a crossing-free
circle contributes its own count), and `C` *essential* when the seam count is odd. Prove:

- `C` is essential exactly when the realized circle in the annular closure separates the puncture
  from infinity, by the mod-2 intersection number with the seam ray (a closed curve in the
  punctured plane meets a ray from the puncture an odd number of times, transversally, exactly
  when its winding number around the puncture is odd, and an embedded circle has winding number
  `0` or `±1`);
- the essential circles of a state are linearly ordered by nesting, and the order is computed
  combinatorially: `C` is inside `C′` exactly when the first seam position met by `C` is smaller
  than that of `C′`;
- the number of essential circles of a state has the parity of the number `m` of seam positions,
  for every state, and is at most `m`;
- along a cube edge (a merge or a split, KhovanovHomology §1.5) the essential circles change in
  one of exactly six ways: two trivial circles merge to a trivial one or one splits into two;
  a trivial and an essential circle merge to an essential one or one essential circle splits into
  an essential and a trivial one; two essential circles merge to a trivial one or a trivial one
  splits into two essential ones. In the last two cases the two essential circles are adjacent in
  the nesting order. Two essential circles never merge to an essential one, and an essential circle
  never splits into two essential ones.

Transport essential circles and nesting along `TauCeti.PDCode.SmoothingEquiv.resolvedCircleCongr`
whenever the transport preserves seam counts.

*Needs:* §§1.1–1.2; KhovanovHomology §§1.5, 8.2 (complement regions and nesting); Tau Ceti
`TauCeti.PDCode.ResolvedCircle`, `TauCeti.PDCode.circlesAt`, `TauCeti.PDCode.saddleResolvedCircleMap`,
`TauCeti.PDCode.IsPlanar.card_circlesAt_eq_two_or_card_circlesAt_eq_two`.

**Checks.**
- In the closure of `σ₁` on two strands (an unknot going twice around the puncture), the
  `A`-state has two essential circles and the `B`-state one trivial circle, which meets the seam
  twice. The number of essential circles, `2` and `0`, is even like `m = 2`.
- In any state of the closure of a braid word on `m` strands, there are at most `m` essential
  circles; the state with every crossing smoothed in the oriented way has exactly `m`, each meeting
  the seam once.
- A definition of "essential" by "meets the seam at least once" would call the trivial circle of
  the first Check essential.

### 1.4 Annular moves

Define the *annular moves* on balanced tangle diagrams, with explicit data in the style of
KhovanovHomology §1.3 move words:

- planar equivalence of tangle diagrams fixing the boundary, and the Reidemeister moves of
  GlNLinkHomologyFunctoriality §3.1 inside the square;
- *conjugation*: for tangle diagrams `T₁` from `m` to `m′` endpoints and `T₂` from `m′` to `m`, the
  closures of `T₂ ∘ T₁` and `T₁ ∘ T₂` are related.

Two realizable annular PD-codes are *annularly equivalent* when they are the images of balanced
tangle diagrams related by a finite word of annular moves. Construct the forgetful map from annular
move words to `TauCeti.OrientedPDCode.ReidemeisterEquiv` of the underlying PD-codes. Conjugation
changes the number of seam positions: for `1 ≤ i ≤ m`, let `T₁ : m → m + 2` be the cup at positions
`i + 1, i + 2` and `T₂ : m + 2 → m` the cap at positions `i, i + 1`. Then `T₂ ∘ T₁` is a zigzag,
planar equivalent to the identity on `m` strands, so conjugation relates the closure of the
identity on `m` strands to the closure of `T₁ ∘ T₂` on `m + 2` strands: the same `m` essential
circles, one of which meets the seam three times.

Prove that the closures of `β₁ ++ β₂` and `β₂ ++ β₁` are annularly equivalent for braid words, and
that the Markov stabilization `β ↦ β σ_m` on `m + 1` strands is not an annular move in general: the
closure of the trivial word on one strand and of `σ₁` on two strands have annular homology of
different ranks (§3.8).

*Needs:* §§1.1–1.3; KhovanovHomology §1.3; GlNLinkHomologyFunctoriality §3.1; Tau Ceti
`TauCeti.OrientedPDCode.ReidemeisterEquiv`.

### Examples

- The closures of `σ₁`, `σ₁²` and `σ₁³` on two strands: an unknot, the Hopf link and the trefoil
  as annular links, each meeting the seam twice.
- The tangle of the second Check of §1.1, an inessential unknot drawn across the seam.

### Dependencies

KhovanovHomology Layer 1 and §8.7; GlNLinkHomologyFunctoriality §§2.1, 3.1; Foams §7.2. Tau Ceti:
PD-codes, planarity, resolution circles and their transports, braid words and their closures.

## Layer 2: links in the solid torus

### 2.1 Smooth annular links and their diagrams

An *annular link* is a `TauCeti.SmoothLinkEmbedding` with image in the open solid torus `V` of
Convention 1; annular isotopy is `TauCeti.SmoothLinkEmbedding.SmoothAmbientIsotopic` through a
`TauCeti.Diffeotopy` of `ℝ³` supported in `V`. Construct the smooth realization of the annular
closure of every balanced tangle diagram, by the controlled smoothing of KhovanovHomology §8.1 in
the square and a fixed smooth model of the return arcs, inside `V`, and its comparison with the
geometric braid closure of KhovanovHomology §8.7 for braid words. Prove that every annular link is
annularly isotopic to such a realization: after a small isotopy in `V` the projection to the
punctured plane is generic and transverse to the seam, and cutting along the half-plane over the
seam gives a balanced tangle.

*Needs:* §1.1; KhovanovHomology §§8.1, 8.4, 8.7; Tau Ceti `TauCeti.SmoothLinkEmbedding`,
`TauCeti.SmoothLinkEmbedding.SmoothAmbientIsotopic`, `TauCeti.Diffeotopy`.

### 2.2 The annular Reidemeister theorem

Prove that two annular closures realize annularly isotopic annular links if and only if their
tangle diagrams are related by annular moves (§1.4). For the forward direction apply the relative
general-position floor of KhovanovHomology §8.4 to an isotopy supported in `V`, with the additional
transversality condition to the seam half-plane: generic one-parameter families have finitely many
times at which the projection fails to be generic (giving Reidemeister moves away from the seam)
and finitely many tangencies with the seam half-plane (giving a cup and cap pair, a conjugation
move), and a crossing moving across the seam half-plane is a conjugation by a one-crossing tangle.
Since the support lies in `V`, no strand passes through the axis. For the converse construct a
supported annular isotopy for each move, using the relative ambient extension of KhovanovHomology
§8.5.

Prove Morton's theorem for annular closures of braids: annular closures of braid words on `m`
strands are annularly isotopic if and only if the braids `TauCeti.BraidWord.toBraid` are conjugate
in the braid group. Conjugate braids have annularly equivalent, hence annularly isotopic, closures
by §1.4 and the braid relations. The converse does not follow from the moves alone, since a word of annular moves between
two braid closures may pass through closures of tangles that are not braids. Route: the complement
in `V` of the closure of `β` is the complement of `β` in a cylinder with its ends glued, so its
fundamental group, based near `∂V`, is generated by the free group `F_m` of a punctured meridian
disc, which is the kernel of the map to `π₁(V) = ℤ`, and a loop `t` on `∂V` parallel to the core,
oriented so that conjugation by `t` acts on `F_m` as the monodromy of `β`, its Artin action
(GeometricTopology §4.2.8, Artin.G and Artin.F). An annular isotopy ends in a diffeomorphism that
is the identity near `∂V` and isotopic to the identity in `V`. The isomorphism it induces fixes `t`
and the boundary word of the disc, preserves `F_m`, and sends meridians to meridians, hence each
free generator to a conjugate in `F_m` of a free generator, since conjugation by `t` permutes those
classes. So its restriction to `F_m` is the Artin action of a braid (the image characterization of
Artin.F), and it intertwines the two monodromies, so the two braids are conjugate by the
faithfulness of the Artin action (Artin.F).

*Needs:* §§1.4, 2.1; KhovanovHomology §§8.4–8.6; DiagrammaticCoherence §1.5 (Morse words of tangles
and the effect of changing cut levels); GeometricTopology §4.2 (braids and closures) and §4.2.8
(the Artin action, its image and faithfulness, the monodromy of braid complements); Tau Ceti
`TauCeti.BraidWord.toBraid`, `TauCeti.Diffeotopy`, `TauCeti.isPushout_fundamentalGroupoidOn` (van Kampen
on a set of basepoints, for gluing the ends of the cylinder); Mathlib `FundamentalGroup`.

**Checks.**
- The closures of `σ₁` on two strands and of the empty word on one strand are both unknots in
  `S³`, but are not annularly isotopic: the first meets every meridian disc of `V` in at least two
  points, since its class in `H₁(V) = ℤ` is `2`. Accordingly the two braids lie in different braid
  groups and no conjugation relates them.

### Dependencies

Layer 1; KhovanovHomology Layer 8; DiagrammaticCoherence §1.5; GeometricTopology §§4.2, 4.2.8. Tau
Ceti: smooth links, their ambient isotopy and diffeotopies, braid words and braid groups. Mathlib:
fundamental groups.

## Layer 3: the annular filtration and annular Khovanov homology

### 3.1 Lower-triangular maps of graded objects

This section is reusable homological algebra. For a preadditive category `C` with finite
biproducts, a *lower-triangular map* `f : X → Y` between `ℤ`-graded objects with finite support is
a family of components `f_(k′,k) : X_k → Y_(k′)` vanishing when `k′ > k`. Construct the
*lower-triangular category* of `C`, of finitely supported graded objects and lower-triangular maps,
with composition by matrix multiplication, the *diagonal* functor from it to `GradedObject ℤ C`
keeping the components with `k′ = k`, and the forgetful functor to `C` taking the biproduct of the
components. Prove that the diagonal of a composite is the composite of the diagonals, so that the
diagonal functor is additive. Deduce that chain complexes, chain maps, homotopies and homotopy
equivalences in the lower-triangular category have diagonals which are again chain complexes, chain
maps, homotopies and homotopy equivalences. For a lower-triangular complex define the increasing
filtration by the subcomplexes `F_k = ⊕_(k′ ≤ k)` and identify its associated graded complex with
the diagonal.

*Needs:* Mathlib `CategoryTheory.GradedObject`, `CochainComplex`, `Homotopy`, `HomotopyEquiv`,
`CategoryTheory.Limits.biprod`.

**Checks.**
- The complex `ℤ →(1) ℤ` with source in grading `1` and target in grading `0` is lower-triangular
  and acyclic, but its diagonal has zero differential and homology `ℤ` in two degrees: a
  homotopy equivalence `0 ≃ X` in `C` need not be lower-triangular, and only lower-triangular ones
  pass to diagonals.

### 3.2 The annular degree and the filtered Khovanov complex

For a realizable annular PD-code `D` define the annular degree of an enhanced state
(`TauCeti.PDCode.EnhancedState`) as in the conventions, through the essential circles of §1.3, and
the decomposition of each vertex module `TauCeti.Khovanov.CircleTensor R (D.ResolvedCircle s)`
into annular degrees through the basis `TauCeti.Khovanov.circleBasis`. Prove that every merge and
split map `TauCeti.PDCode.resolutionEdgeMap` is lower-triangular with components of annular
degree `0` and `−2` only, by the six cases of §1.3:

| Edge | Annular-degree-preserving part | Part lowering `k` by 2 |
| --- | --- | --- |
| trivial and trivial to trivial, and its split | the whole map | zero |
| trivial `w` and essential `v` to essential | `w₊ ⊗ v ↦ v`, `w₋ ⊗ v ↦ 0` | `w₋ ⊗ v₊ ↦ v₋` |
| essential to trivial and essential | `v ↦ w₋ ⊗ v` | `v₊ ↦ w₊ ⊗ v₋` |
| two essential to trivial | `v₊ ⊗ v₋, v₋ ⊗ v₊ ↦ w₋`; `v₊ ⊗ v₊, v₋ ⊗ v₋ ↦ 0` | `v₊ ⊗ v₊ ↦ w₊` |
| trivial to two essential | `w₊ ↦ v₊ ⊗ v₋ + v₋ ⊗ v₊`, `w₋ ↦ 0` | `w₋ ↦ v₋ ⊗ v₋` |

Deduce that the normalized complex `TauCeti.OrientedPDCode.khovanovComplex` in each quantum degree
is a complex in the lower-triangular category of `ModuleCat R`, its differential splitting as
`d = d₀ + d₋` with `d₀` of annular degree `0` and `d₋` of annular degree `−2`, and `d₀² = 0`.

*Needs:* §§1.3, 3.1; Tau Ceti `TauCeti.PDCode.EnhancedState`, `TauCeti.Khovanov.CircleTensor`,
`TauCeti.Khovanov.circleBasis`, `TauCeti.PDCode.resolutionEdgeMap`,
`TauCeti.PDCode.resolutionEdgeMap_comp_resolutionEdgeMap_comm`,
`TauCeti.OrientedPDCode.khovanovComplex`.

**Checks.**
- Two essential circles merging send `v₊ ⊗ v₊` (annular degree `2`) to `w₊` (degree `0`) and
  `v₋ ⊗ v₋` to `0`: the edge map is filtered but not homogeneous, and its homogeneous part kills
  `v₊ ⊗ v₊`. A trivial circle splitting into two essential ones sends `w₋` (degree `0`) to
  `v₋ ⊗ v₋` (degree `−2`). No entry of the table raises `k`.

### 3.3 The annular complex and annular Khovanov homology

Define the *annular complex* of `D` over `R`, an object of
`GradedObject (ℤ × ℤ) (CochainComplex (ModuleCat R) ℤ)` indexed by `(q, k)`, as the diagonal of
the lower-triangular complex of §3.2, and *annular Khovanov homology* `AKh^{h,q,k}(D; R)` as its
cohomology in cochain degree `h` (Roberts, §2).
Prove: base change along ring maps (from `TauCeti.PDCode.resolutionCubeBaseChangeIso`), finiteness
of the support in `(h, q, k)`, freeness of the chain modules, the parity statement that `q`, `k` and
the number of components have the parities of Tau Ceti's
`TauCeti.OrientedPDCode.enhancedQuantumDegree_mod_two` and `k ≡ m (mod 2)` for `m` seam positions,
and the comparison with KhovanovHomology for diagrams with empty seam: then every circle is
trivial, `d₋ = 0`, and the annular complex is the Khovanov complex in annular degree `0`.

*Needs:* §§3.1–3.2; Tau Ceti `TauCeti.PDCode.resolutionCubeBaseChangeIso`,
`TauCeti.OrientedPDCode.enhancedQuantumDegree_mod_two`, `TauCeti.OrientedPDCode.khovanovHomology`.

### 3.4 Annular evaluation of local cobordisms

For a disc `Δ` in `ℝ² ∖ {0}` disjoint from the seam and an annular closure whose intersection with
`Δ` is a crossingless diagram, every formal surface presentation of KhovanovHomology §2.5 with
boundary in `Δ`, inserted into the exterior, evaluates through §3.7 of that roadmap to a map of
circle tensors. Prove that this map is lower-triangular for the annular degree, with components of
degree `0` and `−2` only, from the generating templates (identity, birth, death, untwisted saddle):
births and deaths in `Δ` create and remove trivial circles, of annular degree `0`, and saddles in
`Δ` are the merges and splits of §3.2. Extend to formal complexes of diagrams with boundary in `Δ`
(KhovanovHomology §3.6) and their maps and homotopies: every chain map or homotopy between formal
complexes supported in `Δ` evaluates to a lower-triangular map after insertion into an annular
exterior.

*Needs:* §§3.1–3.3; KhovanovHomology §§2.5–2.8, 3.6–3.7.

### 3.5 Invariance under annular moves

Prove that annularly equivalent realizable annular PD-codes (§1.4) have homotopy equivalent annular
complexes, in each `(q, k)`, by equivalences assigned to annular move words (Asaeda–Przytycki–Sikora,
Theorem 6.2, for `F` the annulus). For moves inside the
square, the Reidemeister homotopy equivalences of KhovanovHomology §§4.1–4.5 are evaluations of
local formal maps and homotopies supported in a disc of the square, which avoids the seam; by §3.4
they are lower-triangular, and by §3.1 their diagonals are homotopy equivalences of annular
complexes. Conjugation is an isomorphism of annular PD-codes up to relabelling and a rotation of the
seam, and induces an isomorphism of annular complexes preserving all three gradings. State the
result for braid words: closures of `β₁ ++ β₂` and `β₂ ++ β₁` have isomorphic annular homology.

*Needs:* §§1.4, 3.1–3.4; KhovanovHomology §§4.1–4.5.

### 3.6 Invariance for smooth annular links

Define `AKh(L; R)` for an annular link `L` (§2.1) as the annular homology of any annular closure
realizing it, with the comparison isomorphisms of §3.5 along the move words of §2.2, and prove
independence of the choices up to the isomorphisms assigned to move words (Grigsby–Licata–Wehrli,
Proposition 3).

*Needs:* §§2.2, 3.5.

### 3.7 The spectral sequence to Khovanov homology and the Euler characteristic

The increasing filtration `F_k` of the Khovanov complex in each quantum degree is finite. Apply the
spectral sequence of a filtered complex of SpectralSequencesAndConvergence §5.1 to the decreasing
reindexing `F^p = F_(−p)` (Roberts, Lemma 1, for this spectral sequence). Prove that its first
page is the annular homology, that it converges
strongly to Khovanov homology with the induced filtration (§5.3 of that roadmap, degreewise finite
filtrations), that `d₁ = 0` (the differential has no component of odd annular degree), and that the
pages from the first on are invariants of annular links, by §3.5 and the functoriality of the
spectral sequence in filtered homotopy equivalences. Deduce, over a field, that
`dim AKh^{h,q,*}(L) ≥ dim Kh^{h,q}(L)` for every `(h, q)`.

Define the *annular state sum* of `D`, in `ℤ[q^±, s^±]`, as the sum over enhanced states of
`(−1)^h q^q s^k`, and prove that it is the graded Euler characteristic of `AKh` and of the filtered
Khovanov complex, that at `s = 1` it is Tau Ceti's `TauCeti.OrientedPDCode.enhancedStateSum`, and
the state-sum formula: up to the normalization `(−1)^(n₋) q^(n₊ − 2n₋)`, it is the sum over states of
`(−q)^|S| (q + q⁻¹)^(trivial circles) (q s + q⁻¹ s⁻¹)^(essential circles)`. Writing `q = −A^(−2)`,
this sum is `A^(−n)` times the image of the diagram, with `n` crossings, in the Kauffman bracket
skein module of the annulus, a polynomial ring over `ℤ[A^±]` on the core, under the map sending the
core to `q s + q⁻¹ s⁻¹` (Roberts, §2; Asaeda–Przytycki–Sikora, Theorem 8.1; Przytycki, Theorem 2.3(b),
for the skein module).

*Needs:* §§3.3, 3.5; SpectralSequencesAndConvergence §§5.1, 5.3; Tau Ceti
`TauCeti.OrientedPDCode.enhancedStateSum`, `TauCeti.OrientedPDCode.khovanovEulerChar_eq_enhancedStateSum`;
Mathlib `LaurentPolynomial`.

**Checks.**
- For the closure of `σ₁` on two strands (§3.8) the enhanced states are `v₊ ⊗ v₊`, `v₊ ⊗ v₋`,
  `v₋ ⊗ v₊`, `v₋ ⊗ v₋` at `h = 0` with quantum shift `1`, and `w₊`, `w₋` at `h = 1` with shift `2`,
  so the annular state sum is `q³s² + 2q + q⁻¹s⁻² − q³ − q = q³s² + q + q⁻¹s⁻² − q³`. At `s = 1` it
  is `q + q⁻¹`, the Euler characteristic of Khovanov homology of the unknot. The state-sum formula
  gives the same value, `q((q s + q⁻¹ s⁻¹)² − q(q + q⁻¹))`; weighting an essential circle by
  `s + s⁻¹` instead would give `q s² + q + q s⁻² − q³`, which is `3q − q³` at `s = 1`.

### 3.8 Computations

- *Trivial braids.* For the closure of the empty word on `m` strands, every circle is essential,
  the complex is concentrated in cochain degree `0`, and `AKh ≅ V^{⊗m}` with the gradings of the
  conventions.
- *The unknot going twice around.* For the closure of `σ₁` on two strands, the `A`-state has two
  essential circles in `h = 0` with quantum shift `1`, the `B`-state one trivial circle in `h = 1`
  with shift `2`, and `d₀` sends `v₊ ⊗ v₋` and `v₋ ⊗ v₊` to `w₋` and kills `v₊ ⊗ v₊` and
  `v₋ ⊗ v₋`. Hence `AKh` has rank four: `R` in `(h, q, k) = (0, 3, 2)`, `(0, 1, 0)` (spanned by
  `v₊ ⊗ v₋ − v₋ ⊗ v₊`), `(0, −1, −2)` and `(1, 3, 0)` (spanned by `w₊`). The differential `d₋`
  of the spectral sequence sends the class in `(0, 3, 2)` to the class in `(1, 3, 0)`, leaving
  Khovanov homology of the unknot in `(0, ±1)`.
- *The top annular degree of a braid closure.* For every braid word `β` on `m` strands with exponent
  sum `w`, the annular complex in annular degree `k = m` is the single generator `v₊^{⊗m}` of the
  oriented state, in cochain degree `0` and quantum degree `m + w`, so
  `AKh^{0, m+w, m}(β̂) ≅ R` and `AKh^{h,q,m}(β̂) = 0` otherwise (over `𝔽₂`, Grigsby–Ni,
  Propositions 2.4 and 2.5). The proof uses §1.3: only the oriented state has `m` essential
  circles.
- *Mirror symmetry.* Prove `AKh^{h,q,k}(L̄; 𝕜) ≅ AKh^{−h,−q,−k}(L; 𝕜)` over a field, from the duality of
  the circle tensors and the comparison of the cubes of a code and its mirror
  (`TauCeti.PDCode.mirrorKhovanovBracketIso`), and over `ℤ` the universal coefficient form, as in
  KhovanovHomology §5.4.

*Needs:* §§3.3, 3.7; KhovanovHomology §5.4; Tau Ceti `TauCeti.PDCode.mirrorKhovanovBracketIso`,
`TauCeti.BraidWord.writhe_closure`, `TauCeti.BraidWord.crossingSign_closure`.

**Checks.**
- The unknot of the second item and the closure of the empty word on one strand are both unknots
  in `S³` with Khovanov homology of rank two, but their annular homologies have ranks four and two,
  so they are not annularly isotopic, in agreement with the Check of §2.2.
- In the second item the classes in `k = 2, 0, −2` at `h = 0` all have `q − k = 1`: they form one
  copy of the three-dimensional `sl₂`-module, and the class at `h = 1` has `q − k = 3` and is
  `sl₂`-invariant (§4.2).

### Examples

- The closures of `σ₁²` and `σ₁³` on two strands (the Hopf link and the trefoil around the axis),
  computed from the cube with the table of §3.2.
- Every link with empty seam: annular homology is Khovanov homology in annular degree `0`.

### Dependencies

Layers 1–2. KhovanovHomology Layers 2–5; SpectralSequencesAndConvergence Layer 5. Tau Ceti: circle
tensors, edge maps, the normalized Khovanov complex, its base change and mirror comparison, the
enhanced state sum. Mathlib: graded objects, cochain complexes, homotopies, Laurent polynomials.

## Layer 4: the `sl₂` action and Schur–Weyl duality

### 4.1 The modules `V`, `V*`, `W` and the annular TQFT

Over every commutative ring `R`, construct `V = R²` with the standard action of the integral basis
`e, f, h` of `sl₂` (the matrices `[[0,1],[0,0]]`, `[[0,0],[1,0]]`, `[[1,0],[0,−1]]` acting on the
basis `v₊, v₋`), its dual `V*` with the dual action, and the trivial module `W = R²`. Prove that
the evaluation `V ⊗ V* → R` and `V* ⊗ V → R` and the coevaluation `R → V ⊗ V*` and `R → V* ⊗ V`
are equivariant, and identify, for each state of a realizable annular PD-code, the vertex module
with the tensor product of `V`, `V*` and `W` over its circles in the order and assignment of
Convention 4, preserving `(q − k, k)`. Let `e, f, h` act on the vertex module by the Leibniz rule,
`x · (a ⊗ b) = (x a) ⊗ b + a ⊗ (x b)`; this is unsigned, since all these modules sit in cochain
degree zero of their vertex.

*Needs:* §§1.3, 3.2; Mathlib `TensorProduct`, `Module.Dual`, `LieAlgebra.SpecialLinear.sl`.

### 4.2 Equivariance of the annular differential

Prove that each component of `d₀` along a cube edge is `sl₂`-equivariant after the identification of
§4.1: by the table of §3.2 it is the identity on the essential circles not involved, and on the
involved ones it is one of `w₊ ⊗ v ↦ v`, `v ↦ w₋ ⊗ v`, the evaluation followed by `1 ↦ w₋`, or
`w₊ ↦` coevaluation, each equivariant; merges and splits of adjacent essential circles respect the
alternation because positions further out shift by two. Deduce that `e`, `f`, `h` act on the annular
complex by chain maps, with `e` of degree `(h, q, k) = (0, 2, 2)`, `f` of degree `(0, −2, −2)` and `h`
acting on annular degree `k` by `k`, and that on the total annular homology `⊕ AKh^{h,q,k}` the
three endomorphisms satisfy `[e, f] = h`, `[h, e] = 2e` and `[h, f] = −2f`; they form an
`IsSl2Triple` in the Lie ring of endomorphisms exactly when `h ≠ 0`, that is, when multiplication
by `k` is nonzero on `AKh^{*,*,k}` for some `k`, and over a field of characteristic zero this holds
whenever some annular degree `k ≠ 0` carries nonzero homology. Prove that the action is
compatible with base change, with the
equivalences of §3.5 (which commute with it, since they are diagonals of lower-triangular maps whose
diagonal components are compositions of the equivariant maps of §3.4), and hence an invariant of
annular links (Grigsby–Licata–Wehrli, §4 and Proposition 1).

Over a field of characteristic zero, deduce that `AKh^{h,*,*}` is, for each `h` and each value of
`q − k`, a finite-dimensional `sl₂`-module whose weights are the values of `k`, so that its graded
dimensions are symmetric under `k ↦ −k` and unimodal in `k`. Prove that if an essential arc meets
the diagram in `m` points (for an annular closure, `m` seam positions), the action factors through
the image of `U(sl₂)` in `End(V^{⊗m})` (Grigsby–Licata–Wehrli, Proposition 2).

Over `ℂ` this action is the case `N = 2` of the `sl_N` action on annular
gl(N) homology of §5.8, transported along the `sl₂`-equivariant isomorphism `AKhR₂ ≅ AKh` proved
there. The construction here is integral, which the route of §5.8 is not, and §5.8 uses its edge
computations for the comparison.

*Needs:* §§3.4–3.5, 4.1; Mathlib `IsSl2Triple`, `IsSl2Triple.HasPrimitiveVectorWith`,
`LieModule`.

**Checks.**
- The merge of two adjacent essential circles sends both `v₊ ⊗ v₋` and `v₋ ⊗ v₊` to `w₋`. This is
  not equivariant for `V ⊗ V`, whose invariant is the antisymmetric tensor, but under Convention 4
  the second circle carries `V*` with `v₋ ↦ v₊*` and `v₊ ↦ v₋*`, and the map is the evaluation
  `V ⊗ V* → R` followed by `1 ↦ w₋`.
- Over a field of characteristic zero, in the unknot going twice around (§3.8) the three classes at
  `h = 0` span a copy of the three-dimensional irreducible module: `e` sends the class `v₋ ⊗ v₋`
  in `k = −2` to `v₊ ⊗ v₋ − v₋ ⊗ v₊`, and `e` of that to `−2 v₊ ⊗ v₊`, which is zero over `𝔽₂`.
- Over `𝔽₂` the closure of the empty word on two strands has `AKh = V ⊗ V*` in annular degrees
  `2, 0, −2`, each nonzero, while `h` acts on them by `2, 0, −2`, all zero: so `h = 0`, and `e`,
  `f`, `h` do not form an `IsSl2Triple` although some annular degree `k ≠ 0` carries nonzero
  homology.

### 4.3 Annular cobordisms between concentric circles

Let `Cᵢ` denote `i` concentric essential circles. For a planar Temperley–Lieb diagram from `n` to
`m` points (TemperleyLieb §2.1), drawn in the strip `[1, 2] × [0, 1]` with its points at the radii of
the circles, rotating it around the core gives an embedded surface in `A × [0, 1]` from `Cₙ` to
`C_m`: through strands give annuli, cups and caps give annuli joining two adjacent circles, and
closed loops give tori. Construct its map `AKh(Cₙ) → AKh(C_m)` as a composite of births, deaths and
annular saddles (a cap is a merge of two adjacent essential circles followed by a death, a cup is a
birth followed by a split), and prove that under `AKh(Cᵢ) ≅ (R²)^{⊗i}` (labels `v₊ ↦ e₁`,
`v₋ ↦ e₂`) it is the TemperleyLieb §3.6 evaluation functor at `q = 1`, with cap matrix
`B = [[0, 1], [1, 0]]`, circle value `2`. Prove that these maps are `sl₂`-equivariant and define a
monoidal-in-the-radial-direction functor, which we call the *rotation functor*, from the
Temperley–Lieb category at `δ = 2` to graded `sl₂`-modules.

*Needs:* §§3.4, 4.2; TemperleyLieb §§2.1, 3.1a, 3.6.

**Checks.**
- The rotated cap followed by the rotated cup on two circles is the endomorphism
  `v₊ ⊗ v₋, v₋ ⊗ v₊ ↦ v₊ ⊗ v₋ + v₋ ⊗ v₊`, `v₊ ⊗ v₊, v₋ ⊗ v₋ ↦ 0`, of trace `2`; a rotated
  closed loop is a torus and evaluates to `2`, the loop value.

### 4.4 Schur–Weyl duality

Over a field `𝕜` of characteristic zero prove that the image of `TL_n(𝕜, 2)` under the
rotation functor is exactly the commutant of `sl₂` in `End_𝕜(V^{⊗n})`. The route: the image commutes
with `sl₂` by §4.3; it is faithful by TemperleyLieb §5.6 (at `δ = 2`, with `A ∈ 𝕜(i)`, `A² = −1`, the
quantum integers `[k] = k` being nonzero), so has dimension the Catalan number `C_n`; and the
commutant has dimension `C_n`, by the Clebsch–Gordan decomposition
`V ⊗ V_(r) ≅ V_(r+1) ⊕ V_(r−1)` of `sl₂`-modules, proved here from Mathlib's primitive vectors, and
the ballot-number multiplicities of `V^{⊗n}`. Compare with the general-linear Schur–Weyl theorem of
Tau Ceti (`TauCeti.centralizer_range_tensorPowerRep_eq_range_permTensorActionAlgHom`) through the
sign isomorphism `TL_n(δ) ≅ TL_n(−δ)`, `e_i ↦ −e_i`, of TemperleyLiebOperatorAlgebras §2.1, under
which `e_i` at `δ = −2` acts as `sᵢ − 1` (equivalently, `e_i` at `δ = 2` acts as `1 − sᵢ`). Here
`sᵢ` is the transposition of the factors `i`, `i + 1` transported through the `sl₂`-equivariant
isomorphism `V ≅ V*`, `v₊ ↦ v₋*`, `v₋ ↦ −v₊*`: in the labels of Convention 4 it fixes a basis
tensor whose `i`-th and `(i + 1)`-st labels agree, and otherwise exchanges the two labels and
changes the sign (Grigsby–Licata–Wehrli, Proposition 9, and §9.1, Remark 11 and Proposition 13, for
the classical duality as the case of the `0`-framed unknot).

Prove the affine refinement: the rotation `τ` of TemperleyLiebOperatorAlgebras §4.1 acts on
`AKh(Cₙ)` by the map of the annular isotopy that lifts the outermost circle in the `I`-direction,
carries it over the others and lowers it as the innermost one, so that `τ e_i τ⁻¹ = e_(i+1)`. This
map is the cyclic permutation of the factors composed with the `sl₂`-equivariant isomorphisms
`V ≅ V*` above, and `τ^n` acts by the identity. For even `n ≥ 2`, over `ℂ`, the coefficients of
TemperleyLiebOperatorAlgebras §4.1, `τ` and the image of `TL_n` give a representation of the affine
Temperley–Lieb algebra `ATL_n(2)` of that section, in which an essential circle acts by
`(−1)^(n/2) · 2`. For odd `n ≥ 3` they do not: the identity `τ² e_(n−1) = e₁ e₂ ⋯ e_(n−1)` of
`ATL_n(2)` holds on `AKh(Cₙ)` only up to the sign `−1`, which changing the sign of `τ` does not
remove (Checks).

*Needs:* §4.3; TemperleyLieb §§3.6, 5.6; TemperleyLiebOperatorAlgebras §§2.1, 4.1; SchurWeyl
Layer 8 of [RepresentationTheory](../RepresentationTheory/SchurWeyl/README.md); Tau Ceti
`TauCeti.centralizer_range_tensorPowerRep_eq_range_permTensorActionAlgHom`; Mathlib
`IsSl2Triple.HasPrimitiveVectorWith`.

**Checks.**
- `n = 2`: `TL_2(2)` has dimension `2 = C_2`, and `End_(sl₂)(V ⊗ V) = End_(sl₂)(V_(2) ⊕ V_(0))` has
  dimension `2`. `n = 3`: `C_3 = 5 = 1² + 2²`, from `V^{⊗3} ≅ V_(3) ⊕ V_(1)^{⊕2}`.
- `τ^n` acts by the identity on `AKh(Cₙ)` although `τ^n ≠ 1` in `ATL_n(2)`
  (TemperleyLiebOperatorAlgebras §4.1, Checks): for even `n` the representation is not faithful on
  the winding.
- *Affine, `n = 2`.* `τ` is the map `s₁ = 1 − e₁` above, so `e₁ τ e₁ = e₁² − e₁³ = −2 e₁`. In `ATL_2(2)` the
  product `e₁ τ e₁` is `c e₁`, with `c` the essential circle, so `c` acts by `−2`, not by the loop
  value `2`; and `e₁ e₂ e₁ = c² e₁` acts as `4 e₁`, since `e₂ = τ e₁ τ⁻¹` acts as `e₁`.
- *Affine, `n = 3`.* In `ATL_3(2)`, `τ² e₂ = e₁ e₂`, both being the diagram with a cap on the bottom points
  `2, 3`, a cup on the top points `1, 2` and a strand from bottom `1` to top `3`. On
  `AKh(C₃)`, `τ² e₂` sends the basis tensor with labels `(v₊, v₊, v₋)` to minus the sum of those
  with labels `(v₊, v₋, v₊)` and `(v₋, v₊, v₊)`, while `e₁ e₂` sends it to that sum.
- The images of planar matchings under the evaluation at `q = 1` of §4.3 are `± J_m Φ(D) J_n`, with
  `Φ` the `SL₂`-equivariant evaluation, whose cap sends `v₊ ⊗ v₋` to `1` and `v₋ ⊗ v₊` to `−1`, and
  `J_n` the sign `diag(1, −1)` on the tensor factors in odd positions: every arc of a planar
  matching joins positions of opposite parity, so exactly one end of each cup or cap, and both or
  neither end of each through strand, carries a `J`; so the planar matchings act linearly
  independently, as the dimension count of this section requires.

### Examples

- `AKh` of the closure of the empty word on `n` strands as `V^{⊗n}` with its `sl₂` and `TL_n(2)`
  actions; `n = 2`: `V_(2) ⊕ V_(0)`.
- The unknot going twice around: `V_(2)` in `h = 0` and `V_(0)` in `h = 1`.

### Dependencies

Layer 3; TemperleyLieb Layers 2–3 and 5; TemperleyLiebOperatorAlgebras §§2.1, 4.1; SchurWeyl Layer 8.
Tau Ceti: the general-linear Schur–Weyl centralizer theorem. Mathlib: `sl₂` triples, primitive
vectors and Lie modules.

## Layer 5: traces, the annular Bar-Natan category and Hochschild homology

### 5.1 Horizontal traces of linear bicategories

This layer uses the horizontal trace `hTr(𝒞, Σ)` of an `R`-linear bicategory `𝒞` with an
endobifunctor `Σ` (Beliakova–Putyra–Wehrli, §3 and Definition 3.3), its trace class functors
`[−] : End(a) → hTr(𝒞, Σ)` with their cyclicity morphisms `[G ∘ F] → [Σ(F) ∘ G]`, the class of
`(F, id)` for `F : a → b` and `G : b → Σa`, which are isomorphisms when `F` has a left adjoint
(Beliakova–Putyra–Wehrli, Proposition 3.4, for bicategories with duals), its
functoriality in 2-functors commuting with `Σ`, its extension to additive envelopes and to bounded
complexes, and the twist `Σ_q` of a graded linear bicategory by a unit `q ∈ R`
(Beliakova–Putyra–Wehrli, §3.7, equation (3.30)), all from TwoKacMoodyAlgebras §0.7; "§5.1" below
refers to this material. For complexes in the Bar-Natan and foam 2-categories, the Koszul signs of
the cyclicity chain isomorphisms are those of the conventions of KhovanovHomology §3.6. The
bicategories to which this layer applies the trace are the Bar-Natan 2-categories of Foams §4.2
(§§5.2–5.4) and the gl(N) foam 2-category of Foams §4.1 (§§5.7–5.8), each viewed as a linear
bicategory through Foams Layer 3. In each of them every 1-morphism has a left adjoint (Foams §5.1),
so there every cyclicity morphism is an isomorphism.

*Needs:* TwoKacMoodyAlgebras §0.7; KhovanovHomology §3.6; Foams Layer 3 (semistrict monoidal
2-categories and their linear and graded instances) and §5.1 (adjoints of 1-morphisms).

### 5.2 Derived horizontal traces and relative tensor products

The trace of §5.1 imposes the sliding relation on the nose. Its derived version, following
Gorsky–Hogancamp–Wedrich, adjoins the sliding relation together with all its higher homotopies.
On endomorphisms of the identity this gives Hochschild chains instead of `HH₀`. Throughout, `k` is a
commutative ring and the dg conventions are those of LocalizationOfDGCategories, Conventions 1, 7
and 8.

*Strict dg 2-categories and strict families.* A *strict dg 2-category* `𝒜` over `k` has a set of
objects; for objects `a`, `b`, a small dg category `𝒜(a, b)` (`TauCeti.DGCategory`), whose objects
are the 1-morphisms `a → b` and whose Hom complexes are the 2-morphisms; and composition dg functors
`∘ : 𝒜(b, c) ⊗ 𝒜(a, b) → 𝒜(a, c)` out of the tensor product of dg categories
(`TauCeti.tensorEnrichedCategory`, `TauCeti.dgTensorHom`). Composition is strictly associative and
strictly unital, with identity 1-morphisms `1_a`. In the *internally graded* variant every Hom
complex is a complex of `ℤ`-graded `k`-modules and composition adds internal degrees; Koszul signs
use the cohomological degree only. A *strict endomorphism* `Σ` of `𝒜` is a family of dg functors
`𝒜(a, b) → 𝒜(Σa, Σb)` commuting strictly with composition and identities. A *strict right
family* `M` consists of small dg categories `M(a)` and dg functors `M(b) ⊗ 𝒜(a, b) → M(a)`,
`(m, Z) ↦ m·Z`. A *strict left family* `N` consists of small dg categories `N(a)` and dg functors
`𝒜(a, b) ⊗ N(a) → N(b)`, `(Z, n) ↦ Z·n`. A *strict bimodule family* `P` consists of small dg
categories `P(a, b)` with a left action `𝒜(b, b′) ⊗ P(a, b) → P(a, b′)` and a right action
`P(a, b) ⊗ 𝒜(a′, a) → P(a′, b)`. In each case the actions are strictly associative and unital, and
the two actions of a bimodule family commute strictly. Construct two examples:
- the bimodule family `P_Σ(a, b) = 𝒜(a, Σb)`, with `Z·p = Σ(Z) ∘ p` and `p·Z = p ∘ Z`;
- for a right family `M` and a left family `N`, the bimodule family `(M ⊠ N)(a, b) = M(a) ⊗ N(b)`,
  with `𝒜` acting on `N` on the left and on `M` on the right.

A strict linear bicategory as in §5.1, that is, one whose underlying bicategory is strict in the
sense of Mathlib's `CategoryTheory.Bicategory.Strict`, is a strict dg 2-category concentrated in
cohomological degree `0`. The basic instance is `BN`, the unoriented graded Bar-Natan 2-category
of Foams §4.2 at the dual numbers, whose underlying 2-category is strict by Foams §3.1, with its
internal grading. Every graded strict linear 2-category also carries the strict automorphism `Σ_q`
of §5.1. `BN` also has the *reflection* `ρ`, which reflects the strip of a flat tangle or of a dotted
cobordism in its vertical axis. This is the view from behind of GlNLinkHomologyFunctoriality §7.6
(the reflection `r(x, y) = (−x, y)` on the plane and `r × id` on cobordisms), applied to foams all of
whose facets are `1`-labelled, with orientations forgotten. On such foams the sign
`(−1)^(χ(F₂) − χ(W₂))` of the twisted mirror `m` of §7.6 there is `1`, since they have no
`2`-labelled facets or edges, so `ρ` carries no sign and agrees with `m` on them. Prove that `ρ` is a
strict involution of the underlying 2-category, preserving the internal grading and reversing the
monoidal product. Prove that the closure of a reflected pair of flat tangles is the reflected
closure, so that `ρ` acts on 2-morphism modules through the induced isomorphism of circle tensors,
without signs. For a tangle diagram `T`, let `ρ̃T` be the diagram reflected in the vertical axis with
over- and under-strands exchanged: the `ρ` of GlNLinkHomologyFunctoriality §7.7 on diagrams with all
labels `1`. This is the image of `T` under the rotation `(x, y, z) ↦ (−x, y, −z)` by `π` of `ℝ³`
about that axis, so it keeps crossing signs and `A`-smoothings. Prove that `ρ⟦T⟧ = ⟦ρ̃T⟧` term by
term, with the same shifts, the crossing numbering transported, and no sign. Here the two theories
differ. In GlNLinkHomologyFunctoriality the differential of a crossing of two `1`-labelled strands
is a zip or unzip foam, whose `2`-labelled facet gives `m(zip) = −zip^m` and `m(unzip) = unzip^m`
(§7.6 there, Checks), so its §7.7 needs the comparison isomorphisms `θ_D : m⟦D⟧ → ⟦ρD⟧`, equal on
the term of a cube vertex to `(−1)` to the number of positive crossings resolved by the merge–split
web. In `BN` the differentials are saddles between `1`-labelled flat tangles, and `ρ⟦T⟧ = ⟦ρ̃T⟧`
needs no such isomorphism. This roadmap uses only `ρ` on `BN`; it does not compare `ρ` with `m`
through the Bar-Natan–foam equivalence of GlNLinkHomologyFunctoriality §7.1.

*The derived self-gluing.* For a strict bimodule family `P`, define the dg category `Trᴸ_𝒜(P)` as
follows. Its objects are the pairs `(a, p)` with `p` an object of `P(a, a)`. The Hom complex from
`(a, p)` to `(b, p′)` is the Hochschild complex `C(𝒜(a, b); Q_(p,p′))` of the dg category `𝒜(a, b)`,
with coefficients in the `𝒜(a, b)`-bimodule `Q_(p,p′)(Z, Z′) = P(a, b)(Z·p, p′·Z′)`. This is the
cyclic bar construction of Gorsky–Hogancamp–Wedrich §5.5, with elements `‖c₁‖⋯‖c_r‖f` of bar
degree `r` and cohomological degree `−r + Σ|cᵢ| + |f|`. Equivalently it is the coend of the two-sided
bar resolution `B(𝒜(a, b), 𝒜(a, b), 𝒜(a, b))` of LocalizationOfDGCategories §6.1 against `Q_(p,p′)`.
Composition is defined as follows. On bar chains it is the shuffle product, followed by the
composition functors of `𝒜` applied to each shuffled entry and the identity of the other
1-morphism. On coefficients, `f : Z·p → p′·Z′` followed by `g : W·p′ → p″·W′` is the composite of
`W·f` with `g·Z′`, a map from `(W ∘ Z)·p` to `p″·(W′ ∘ Z′)`. Prove that `Trᴸ_𝒜(P)` is a dg category:
composition is a chain map, associative and strictly unital, the unit of `(a, p)` being `‖1_p` with
`Z = Z′ = 1_a`. This is where strict composition is used: without it the construction is only an
`A∞` category (Gorsky–Hogancamp–Wedrich, Definition 6.16 and Remark 6.17, for one object).

Define the *derived horizontal trace* `hTrᴸ(𝒜, Σ) = Trᴸ_𝒜(P_Σ)`, whose objects are the pairs
`(a, X : a → Σa)`. For one object and `Σ = id` it is the dg trace of Gorsky–Hogancamp–Wedrich,
Definition 6.16, up to their order convention for the monoidal product. Along a strict automorphism,
for instance `Σ_q`, or the reflection `ρ` (with `ρ ∘ ρ = id`, so that twisting by `ρ²` gives back
`hTrᴸ(BN, id)`), it is the *twisted* derived trace. Define the *derived relative tensor product*
`M ⊠ᴸ_𝒜 N = Trᴸ_𝒜(M ⊠ N)`, with objects written `m ⊠_a n`. Prove that its Hom complex from
`m ⊠_a n` to `m′ ⊠_b n′` is isomorphic, naturally in all arguments, to the two-sided bar
construction `B(N(b)(−·n, n′), 𝒜(a, b), M(a)(m, m′·−))` of LocalizationOfDGCategories §6.1.

*Trace classes and traciators.* Construct the dg functor `P(a, a) → Trᴸ_𝒜(P)` sending `p` to
`(a, p)` and `f` to `‖f`, and its extension to twisted complexes (`TauCeti.DGTwistedObject`). A
bounded complex in `𝒜(a, Σa)`, such as a tangle complex, thus has a *derived trace class*, and
homotopy equivalences go to homotopy equivalences. For `F : a → b` and `G : b → Σa`, define the
traciator `w_(F,G) : (a, G ∘ F) → (b, Σ(F) ∘ G)`: the closed degree-zero morphism `‖1` with
`Z = Z′ = F`. Prove that it is natural in `G` and natural in `F` up to the explicit higher
traciators `‖c₁‖⋯‖c_r‖1`. Prove that it is a homotopy equivalence when `F` has a left adjoint `L`
in `𝒜`, with unit `1_b → F ∘ L` and counit `L ∘ F → 1_a` closed of degree zero
(Gorsky–Hogancamp–Wedrich, Lemma 6.21 and Remark 6.22: their product `X ⋆ Y` is the composite
`Y ∘ X`, so their right dual of `X` is this left adjoint).

*Independence of the model.* Prove:
- the normalized complex, the quotient by the chains with an identity entry `cᵢ = 1`, is a
  deformation retract of the Hom complex;
- *generation*: let `𝒜′(a, b) ⊆ 𝒜(a, b)` be a full dg subcategory such that every object of
  `𝒜(a, b)` is homotopy equivalent to a finite one-sided twisted complex
  (`TauCeti.DGTwistedObject.IsOneSided`) of objects of `𝒜′(a, b)`, or is a direct summand of one
  in `H⁰`. Then the inclusion of `C(𝒜′(a, b); Q|_(𝒜′))` into `C(𝒜(a, b); Q)` is the section of a
  deformation retract, for every bimodule `Q`. Route: the inclusion of bar resolutions is a
  deformation retract of bimodules (Gorsky–Hogancamp–Wedrich, Proposition 5.8 and Theorem 5.19,
  for `Q` the diagonal bimodule); apply `− ⊗_(𝒜(a, b)ᵉ) Q`;
- *quasi-equivalence invariance*: a strict dg 2-functor that is a quasi-equivalence on every Hom
  dg category (`CategoryTheory.EnrichedFunctor.IsQuasiEquivalence`), together with compatible
  strict maps of families that are quasi-fully faithful
  (`CategoryTheory.EnrichedFunctor.IsQuasiFullyFaithful`), induces a quasi-fully-faithful dg
  functor of self-gluings when all Hom complexes are homotopically flat. Route: the comparison of
  `B` with the derived tensor product in LocalizationOfDGCategories §6.1;
- *pretriangulated hulls*: replacing each `𝒜(a, b)` by its twisted envelope, with composition of
  twisted complexes by the composite of their underlying sums in lexicographic order, gives a
  strict dg 2-category. The pretriangulated hulls (DGAInfinity §5.4) of the two derived traces are
  quasi-equivalent (Gorsky–Hogancamp–Wedrich, Lemma 6.25).

*Fubini for disjoint cuts.* Let `𝒜` and `ℬ` be strict dg 2-categories and `P` a family of dg
categories `P(a, a′; b, b′)` carrying strict bimodule actions of `𝒜` in the first pair of indices
and of `ℬ` in the second, which commute strictly. Equivalently, `P` is a strict bimodule family over
the product 2-category `𝒜 ⊠ ℬ`, with objects `(a, b)` and Hom dg categories `𝒜(a, a′) ⊗ ℬ(b, b′)`.
Prove:
- `Trᴸ_𝒜(P)` is a strict `ℬ`-bimodule family, acting on coefficients, and symmetrically;
- `Trᴸ_ℬ(Trᴸ_𝒜(P)) ≅ Trᴸ_𝒜(Trᴸ_ℬ(P))` as dg categories, by the isomorphism exchanging the two bar
  chains with the Koszul sign. Both Hom complexes are the total complex of the same bisimplicial
  object, and the two compositions shuffle the `𝒜`-chains and the `ℬ`-chains separately;
- both are quasi-equivalent to `Trᴸ_(𝒜⊠ℬ)(P)`, by the dg functor that is the identity on objects
  and the Eilenberg–Zilber shuffle map on Hom complexes. Prove that it is compatible with
  composition and a quasi-isomorphism on each Hom complex;
- for a right family `M` over `𝒜`, a family `N` with commuting left `𝒜` and right `ℬ` actions, and
  a left family `L` over `ℬ`, `(M ⊠ᴸ_𝒜 N) ⊠ᴸ_ℬ L ≅ M ⊠ᴸ_𝒜 (N ⊠ᴸ_ℬ L)` as dg categories.
In words: gluing along two disjoint boundary pieces, or self-gluing along one and gluing along
another, does not depend on the order of the cuts.

*Relation with the underived trace.* Prove that if `𝒜` and `P` are concentrated in cohomological
degree `0` (for instance `P = P_Σ` for such `𝒜`), then the Hom complexes of `Trᴸ_𝒜(P)` are
concentrated in degrees `≤ 0`. For `𝒜` concentrated in degree `0`, prove that
the dg functor `hTrᴸ(𝒜, Σ) → hTr(𝒜, Σ)` that is the identity on objects, sends `‖f` to the class
of `(Z, f)` and kills bar degree `r ≥ 1` is an isomorphism on `H⁰`. Under it, derived trace classes
and traciators map to the trace classes and cyclicity morphisms of §5.1 (Gorsky–Hogancamp–Wedrich,
Remark 6.18 and Lemma 6.19). The groups `H^(−r)` with `r ≥ 1` are the derived corrections.

*Hochschild chains and the solid torus.* Prove that for `Σ = id`,
`Hom_(hTrᴸ(𝒜, id))((a, 1_a), (b, 1_b)) = C(𝒜(a, b))`, the Hochschild complex of the dg category
`𝒜(a, b)` with coefficients in itself. For `a = b` this is an equality of dg algebras, the product
on `C(𝒜(a, a))` being induced by composition (Gorsky–Hogancamp–Wedrich, Proposition 6.20). For
`𝒜 = BN`, prove:
- the object dualities of Foams §5.1 give isomorphisms of internally graded linear categories
  `BN(m, m′) ≅ BN(0, m + m′)`, by bending the source points. They preserve degrees because the
  closure shifts `δ` of Foams §4.2 agree. `BN(0, m + m′)` has no objects when `m + m′` is odd;
- *(the solid torus)* for `m + m′ = 2n`, the full subcategory of `BN(0, 2n)` on the cup diagrams
  `cup_a`, `a ∈ Bⁿ`, generates in the sense above. This holds by the decomposition
  `w ≅ ⨁ cup_a{s}` of KhovanovArcAlgebras §7.1, allowing internal shifts.
  Its Hochschild complex is the relative normalized complex `C̄` of `Hⁿ` of KhovanovArcAlgebras
  §6.2, through `End(⨁ cup_a) ≅ Hⁿ` (§7.1 there). Hence
  `Hom_(hTrᴸ(BN, id))((m, 1_m), (m′, 1_(m′)))` is homotopy equivalent to the Hochschild chains
  `C(Hⁿ)` as complexes of internally graded modules, and is `0` when `m + m′` is odd. In
  particular, for every `n` and every internal degree `q`, the cohomology of the derived
  endomorphisms of the closure of the identity on `n` points is
  `H^(−r)(End((n, 1_n)))_q ≅ HH_(r,q)(Hⁿ)`, in the bigrading of KhovanovArcAlgebras §6.1. The
  computations of §§6.3–6.4 there apply, and `H⁰` is `HH₀(Hⁿ)`, the endomorphisms of `(n, 1_n)`
  in the underived trace of §5.1;
- *(tangle complexes)* for a balanced tangle diagram `T` on `2n` strands, through the same
  generation, `Hom_(hTrᴸ(BN, id))((0, 1_0), (2n, ⟦T⟧))` is homotopy equivalent to the Hochschild
  chains `C(Hⁿ; 𝒦(T))`. This is the total complex of the Hochschild complexes of the terms of
  Khovanov's bimodule complex `𝒦(T)` (KhovanovArcAlgebras §5.4). The coefficient bimodule
  `(cup_a, cup_b) ↦ BN(0, 2n)(cup_a, ⟦T⟧ ∘ cup_b)` is `𝒦(T)` up to the grading shift of
  KhovanovArcAlgebras §7.1 and the identification of `Hⁿ` with its opposite of §2.4 there. Its
  homology is the `HH(Hⁿ, 𝒦(T))` of §5.5 over a field and of §7.3.

*Needs:* §5.1; LocalizationOfDGCategories Conventions 1, 7–8 and §6.1; DGAInfinity §5.4; Foams
§§3.1, 4.2, 5.1; GlNLinkHomologyFunctoriality §§7.6–7.7; KhovanovArcAlgebras §§2.4, 5.1, 5.4,
6.1–6.4, 7.1; Tau Ceti `TauCeti.DGCategory`,
`TauCeti.tensorEnrichedCategory`, `TauCeti.dgTensorHom`, `TauCeti.DGTwistedObject`,
`TauCeti.DGTwistedObject.IsOneSided`; Mathlib `CategoryTheory.Bicategory.Strict`,
`CategoryTheory.EnrichedFunctor.IsQuasiFullyFaithful`,
`CategoryTheory.EnrichedFunctor.IsQuasiEquivalence`.

**Checks.**
- *One point.* `BN(1, 1)` has the identity strand, with endomorphism algebra the dual numbers
  `R[X]/(X²)` with `deg X = −2`, and every other object is a shifted sum of copies of it. So
  `End((1, 1_1))` in `hTrᴸ(BN, id)` computes `HH(R[X]/(X²))`. Its `H⁰` is `R⟨1, X⟩`, of rank two,
  as in the Check of §5.3. Over `ℤ`, its `H^(−1)` is `ℤ ⊕ ℤ/2` in internal degrees `−2` and `−4`
  (KhovanovArcAlgebras §6.3, Checks), invisible to the underived trace.
- *Twisting.* For the one-object 2-category with the single 1-morphism `𝟙` and `End(𝟙) = R[X]/(X²)`
  (commutative, as Eckmann–Hilton requires), twisted by `Σ_q`, `H⁰(End((⋆, 𝟙)))` is the quotient of
  `R[X]/(X²)` by `(q² − 1)X`, from the relation between the bar-degree-one chain `‖X‖1` and its
  boundary. So the dot class dies when `q² − 1` is a unit and survives at `q = 1`.
- *The degree bound needs `P` in degree `0`.* Let `𝒜` have one object `⋆`, with `𝒜(⋆, ⋆)` the
  one-object category with endomorphisms `k`, and let `P(⋆, ⋆)` be the one-object dg category with
  endomorphisms `k[y]/(y²)`, `|y| = 1`, `d = 0`, both actions trivial. The normalized Hom complex of
  `(⋆, p)` is `k[y]/(y²)` in bar degree `0`, and `‖y` is a cocycle of degree `1` that is not a
  coboundary, so `H¹ ≠ 0` although `𝒜` is concentrated in degree `0`.

### 5.3 The annular Bar-Natan category

Define the annular Bar-Natan category as `hTr(BN, id)` for the unoriented, graded Bar-Natan monoidal
2-category `BN` of Foams §4.2 at the Frobenius algebra of dual numbers (KhovanovHomology §2.1),
regarded as a bicategory whose objects are the numbers of points and whose 1-morphisms are flat
tangles. Construct the annular closure functor: a balanced tangle diagram `T` on `m` strands has the
Bar-Natan formal complex `⟦T⟧` (KhovanovHomology §3.6, compared with Foams through §7.4), an object
of `CochainComplex (End_BN(m))`, and its trace class `[⟦T⟧]`. Prove that annularly equivalent
diagrams have homotopy equivalent trace classes: moves in the square by functoriality of `[−]`, and
conjugation by cyclicity.

Construct the *annular evaluation* functor from `hTr(BN, id)` to the lower-triangular category of
graded modules with an `sl₂` action: an object `(m, X)` goes to the circle tensor of the annular
closure of the flat tangle `X` with the assignment of Convention 4, and a morphism `(Z, φ)` to the
lower-triangular map of the annular cobordism it represents, as in §3.4. Prove that the relations of
`hTr` are respected and that the composite of the diagonal functor with this evaluation, applied to
`[⟦T⟧]`, is the annular complex of §3.3, compatibly with the equivalences of §3.5 and the `sl₂`
action of §4.2 (Queffelec–Rose, Lemma 4.1 and Proposition 4.4, for the annular evaluation of
annular Khovanov homology through traces; Grigsby–Licata–Wehrli, Proposition 1). This is the case
`N = 2`, label `1`, of the annular foam category and evaluation of §§5.7–5.8, by the comparison of
§5.8.

*Needs:* §§3.3–3.5, 4.2, 5.1; Foams §§4.2, 5.1, 7.2–7.4; KhovanovHomology §§2.5–2.8, 3.6–3.7, 4.1–4.5.

**Checks.**
- The object `(1, id)`, one strand closed up, is an essential circle; its evaluation is `V`, of
  rank two. Its endomorphisms in `hTr(BN, id)` are, by the Check of TwoKacMoodyAlgebras §0.7,
  `End_BN(1)(id)` modulo commutators, which is `HH₀(H¹)` for the arc algebra `H¹ = R[X]/(X²)`,
  also of rank two (spanned by the undotted and dotted strip). For two strands the ranks part: the
  evaluation of `(2, id)` is `V ⊗ V*`, of rank four, while by §5.2 the morphisms from the empty
  closure `(0, id)` to `(2, id)` form `HH₀(H¹)`, of rank two, and the endomorphisms of `(2, id)`
  form `HH₀(H²)`, of rank six. So the Hom modules of the trace are not the evaluated modules.

### 5.4 The quantum annular invariant

For a unit `q` of `R`, define the quantum annular invariant of a balanced tangle diagram as the
trace class `[⟦T⟧]` in `hTr(BN, Σ_q)`, and prove its invariance under annular moves by the argument of
§5.3: the Reidemeister equivalences consist of 2-morphisms of degree zero, on which `Σ_q` is the
identity, and conjugation is the twisted cyclicity isomorphism. Prove that at `q = 1` it is the
trace class of §5.3 (Beliakova–Putyra–Wehrli, §§5–6, where the evaluated invariant is quantum
annular homology).

*Needs:* §§5.1, 5.3.

### 5.5 Hochschild homology of complexes of bimodules

For a graded algebra `A` over a field `𝕜` and a bounded complex `M` of graded `A`-bimodules, define
`HH(A, M)` as the homology of the total complex of the double complex whose columns are the
Hochschild complexes `C_•(A, Mʲ)` of HochschildHomologyAndHKR §1.1, with the induced bigrading.
Prove invariance under homotopy equivalence of complexes of bimodules, the comparison with
`Tor^{Aᵉ}` of HochschildHomologyAndHKR §4.5 for bimodules projective on each side, and the trace
property `HH(A, M ⊗_A N) ≅ HH(B, N ⊗_B M)` for complexes of bimodules projective on each side.

*Needs:* HochschildHomologyAndHKR §§1.1, 4.5; Mathlib `HomologicalComplex₂.total`.

### 5.6 The Khovanov–Seidel comparison

Over `𝔽₂`, let `A_m` be the Khovanov–Seidel algebra: the quotient of the zigzag algebra of the path
with vertices `0, …, m` (Tau Ceti `TauCeti.zigzagAlgebra`) by the ideal spanned by the loop
`(0|1|0)` at the end vertex `0`, free of rank `4m + 1` (Khovanov–Seidel, §1b; Auroux–Grigsby–Wehrli,
§4.2). It is not the zigzag algebra of the path with `m` vertices, which has rank `4m − 2`. For
`σ ∈ B_(m+1)` let `M_σ` be the Khovanov–Seidel complex of graded `A_m`-bimodules: the tensor product
over `A_m` of the two-term complexes `P_i ⊗ ᵢP → A_m` and `A_m → P_i ⊗ ᵢP` of its letters
`σ_i^{±1}`, `1 ≤ i ≤ m` (Khovanov–Seidel, §2d). Construct both here. Up to grading conventions these
complexes are the images of `TauCeti.zigzagBraidComplex` and `TauCeti.zigzagBraidInverseComplex` at
the vertices `1, …, m` (ZigzagPreprojective §8.1) under extension of scalars along the quotient map,
which is compatible with their tensor products because the quotient changes no corner `e_i Z e_j`
with `i, j ≥ 1`. Prove the theorem of Auroux–Grigsby–Wehrli: for the mirror `m(σ̂)` of the annular
closure of `σ`, `AKh(m(σ̂); k = m − 1) ≅ HH(A_m, M_σ)[n₋]{(m − 1) + n₊ − 2n₋}` as bigraded vector
spaces, with their shift conventions translated to ours. Follow their proof: identify the annular
complex in annular degree `m − 1` with the complex of "one moving strand" states, and identify that
complex with the Hochschild complex of `M_σ` computed through the projective bimodule resolution of
`A_m`. Deduce that `HH(A_m, M_σ)` is an invariant of the conjugacy class of `σ` and, with §3.8, that
annular homology of the closure in degree `k = m − 1` is a direct summand of `AKh` determined by the
Khovanov–Seidel action.

*Needs:* §§3.3, 3.5, 5.5; ZigzagPreprojective §8.1; Tau Ceti `TauCeti.zigzagAlgebra`,
`TauCeti.zigzagBraidComplex`, `TauCeti.zigzagBraidInverseComplex`; Mathlib `RingQuot`.

**Checks.**
- `m = 1`, `σ` the trivial braid on two strands: the left side is `AKh` of two concentric essential
  circles in `k = 0`, spanned by `v₊ ⊗ v₋` and `v₋ ⊗ v₊` in cochain degree `0`. With `A₁` replaced by
  the zigzag algebra of one vertex, `𝔽₂[x]/(x²)`, and `M = A₁`, both maps of the periodic bimodule
  resolution become `0` after `A₁ ⊗_(A₁ᵉ) −` in characteristic `2`, so `HH_n(A₁, A₁) ≅ A₁` for every
  `n ≥ 0`, of infinite total rank. For the Khovanov–Seidel `A₁`, on the vertices `0, 1`, the
  commutators span the two arrows and the loop `(1|0|1)`, so `HH₀(A₁, A₁)` is spanned by the two
  idempotents, of rank `2`.

### 5.7 Annular foam categories as horizontal traces

Fix `N ≥ 1` and let `NFoam` be the gl(N) foam monoidal 2-category of Foams §4.1, over `Λ_N` and over
every specialization `φ : Λ_N → R` (GlNLinkHomologyFunctoriality §0.3), regarded through its
shifted additive envelopes (GlNLinkHomologyFunctoriality §1.1) as an `R`-linear bicategory whose
objects are the boundary words of signed labels in `{1, …, N}`. Define the *annular gl(N) foam
category* `AFoam_N := hTr(NFoam, id)` of §5.1. Its object `(b, W)` is drawn as the annular closure of
the web `W : b → b`, and a morphism `(Z, φ)` as the annular foam that is `φ` in front and slides `Z`
around the back of `A × [0, 1]` (Queffelec–Rose–Sartori, Proposition 4.2, for the limiting
2-category with labels in `ℕ` and no relation `•ᴺ = 0`; Queffelec–Rose, §5, for `NFoam`). This
picture is how morphisms are drawn, not a second category to be compared.

*Trace classes.* A colored balanced tangle diagram `T` (§1.1) with bottom and top word `b` has the
tangle complex `⟦T⟧` of EquivariantGlNLinkHomology §2.3, a bounded complex over the disk category of
the profile `b b^#`; through the comparison of Foams §7.3 between disk categories and the monoidal
2-category it is a bounded complex in `NFoam(b, b)`. Construct its trace class `[⟦T⟧]` in
`CochainComplex AFoam_N` by §5.1, compatible with scalar change. Prove that annularly equivalent
colored diagrams (§1.4, with the colored local moves of GlNLinkHomologyFunctoriality §3.1) have
homotopy equivalent trace classes: moves in the square by the local equivalences of
EquivariantGlNLinkHomology §3.1 and functoriality of `[−]`, conjugation by cyclicity
(Queffelec–Rose–Sartori, Theorem 3.5, for closures of colored braids). At `N = 1` every crossing
complex is the oriented smoothing (EquivariantGlNLinkHomology §2.2, Checks), so `[⟦T⟧]` is the closure
of the crossingless web.

*Annular evaluation.* Let `AFoam_N^∘` be the full subcategory of `AFoam_N` on the objects
`(b, 1_b)`: concentric essential circles, labelled and oriented by the letters of `b`, a positive
letter `+a` giving a counterclockwise `a`-labelled circle (§1.1, Checks). Prove that a downward
`a`-labelled strand is isomorphic in `NFoam` to an upward `(N − a)`-labelled strand beside a downward
`N`-labelled one, by the merge and split webs through them, so that every object of `AFoam_N^∘` is isomorphic to one whose negative
letters are all `−N`. Over a field
`𝕜` of characteristic zero with `φ(eᵢ) = 0` for all `i`, prove that every bounded complex over
`AFoam_N` is homotopy equivalent to a bounded complex over `AFoam_N^∘`, so that the inclusion
induces an equivalence of bounded homotopy categories (Queffelec–Rose, Proposition 5.1, with the
decategorified algorithm of their Lemma 5.2; Queffelec–Rose–Sartori, Theorem 3.2, for a streamlined
proof in the limiting category). Those proofs are over `ℂ`, but use the coefficients only through
the existence of isomorphisms `X ≅ Y` in `NFoam` between direct sums of shifted webs (Queffelec–Rose, their
equations (5.6) and (5.7) and the categorical forms of the relations (5.4)), rungs slid around the annulus, and
the Gaussian elimination of Queffelec–Rose–Sartori, equations (3.6)–(3.8), valid in any additive
category. Each such isomorphism descends to `ℚ`: by Foams §§2.10 and 4.1 the degree-zero
2-morphism spaces at `φ(eᵢ) = 0` are finite-dimensional over `ℚ` with scalar extensions those over
`ℂ`, and `f : X → Y` is invertible exactly when composing with `f` maps `Hom(Y, X)` onto both
`End(X)` and `End(Y)`, a condition given by nonvanishing minors with rational coefficients in the
coordinates of `f`; a polynomial over `ℚ` nonzero at a complex point is nonzero at a rational one.
Scalar extension from `ℚ` then runs the algorithm over every `𝕜`. Prove that `AFoam_N^∘` is the vertical trace of `NFoam`, embedded in the horizontal trace as the
full subcategory on identity 1-morphisms (Queffelec–Rose–Sartori, §4.4), and that over `ℂ`, between
words of positive letters, its morphisms are generated under the tensor product of nested circles
by the
annular foams `Fᵣ`, `Eᵣ`, which move a `1`-labelled sheet with `r` dots from one circle to the
adjacent one (Queffelec–Rose–Sartori, Theorems 3.2 and 3.6, proved in their §4.4 from the foamation 2-functor of
their Theorem 4.1 and the Beliakova–Habiro–Lauda–Webster identification of the vertical trace of the
categorified quantum group with the current algebra, their Theorem 4.3, both supplied by the
TwoKacMoodyAlgebras roadmap); extend this to words whose negative letters are `−N` by tensoring
with the downward `N`-labelled circles. Write `⟦T̂⟧_∘` for a complex over `AFoam_N^∘` homotopy equivalent
to `[⟦T⟧]`; it is unique up to homotopy equivalence.

*Needs:* §§1.1, 1.4, 5.1; Foams §§2.10, 4.1, 5.1, 7.3; GlNLinkHomologyFunctoriality §§0.3, 1.1–1.3, 3.1;
EquivariantGlNLinkHomology §§2.2–2.3, 3.1; TwoKacMoodyAlgebras §§5.1–5.2 (the nonnegative quotients
of `𝒰(gl_m)`, foamation and its eventual fullness) and §6.2 (the vertical trace of `𝒰(gl_m)`).

**Checks.**
- At `N = 2` every annular web is isomorphic to a direct sum of shifted concentric circles, so
  `AFoam_2^∘ → AFoam_2` is already an equivalence of additive categories (Queffelec–Rose,
  Proposition 4.2). For `N ≥ 3` this is a conjecture (their Conjecture 5.4), and the annular
  evaluation is only an equivalence of homotopy categories.
- The closure of the identity web on the word `(+1)`, one essential `1`-labelled circle, has
  endomorphisms in `AFoam_N^∘` the dotted annuli `1, x, …, x^(N−1)` at `φ(eᵢ) = 0`, of rank `N`: by
  the vertical-trace description, the zeroth Hochschild homology of the commutative algebra
  `End(1_(+1)) = 𝕜[x]/(xᴺ)`, which is the algebra itself.

### 5.8 Annular gl(N) homology and its `sl_N` action

Over `𝕜 = ℂ`, the coefficients of Queffelec–Rose–Sartori and of TwoKacMoodyAlgebras §6.1,
construct the monoidal functor `Υ_N` from the full subcategory of `AFoam_N^∘` on words whose
negative letters are all `−N`, which
is equivalent to `AFoam_N^∘` by §5.7, to `grRep(sl_N)`, sending the circle of a letter `+a` to
`Λᵃ𝕜ᴺ`, the circle of `−N` to the dual of `Λᴺ𝕜ᴺ` (the trivial module), the nesting to the tensor product, `F₀` and `E₀` to the split
`Λᵏ ⊗ Λˡ → Λᵏ⁻¹ ⊗ 𝕜ᴺ ⊗ Λˡ → Λᵏ⁻¹ ⊗ Λˡ⁺¹` and its mirror, and `Fᵣ`, `Eᵣ` with `r ≥ 1` to `0`: the
skew-symmetric functor `Υ^∧_(𝕜ᴺ, 0)` with `T = 0` (Queffelec–Rose–Sartori, Proposition 3.7 and
Remark 3.8; Queffelec–Rose, Lemma 4.1 at `N = 2` and §5 in general, where it is skew Howe duality
at the current-algebra parameter `t = 0`). Prove that it is well defined by the route of
Queffelec–Rose–Sartori §4.4: `𝕜ᵐ ⊗ 𝒱` is a representation of the nonnegative current algebra for
every `(𝒱, T)` (their Lemma 4.4). Define *annular gl(N) homology* `AKhR_N(T̂; 𝕜)` as the homology of
`Υ_N(⟦T̂⟧_∘)` with the normalization shifts of EquivariantGlNLinkHomology §2.3, graded by cochain
degree, quantum degree and `sl_N`-weight (Queffelec–Rose, Definition 5.5; Queffelec–Rose–Sartori,
Theorem 3.9, third item, and §5.4). Prove:

- it is an invariant of colored annular links, and carries an action of `sl_N` by maps preserving
  cochain and quantum degree, for which the third grading is the weight grading (Queffelec–Rose,
  Corollary 5.7, generalizing Grigsby–Licata–Wehrli): the chain modules are `sl_N`-modules and the
  differentials are intertwiners;
- its graded Euler characteristic, in `ℤ[q^±1] ⊗ K₀(Rep(sl_N))`, is the class of the link in the
  `sl_N` skein module of the annulus, computed by the annular web evaluation (Queffelec–Rose,
  Lemma 5.2 and Proposition 5.9);
- for a colored balanced tangle `T`, there is a spectral sequence from `AKhR_N(T̂; 𝕜)` to the colored
  homology `KhR_N` of the closure of `T` in `S³` at `φ(eᵢ) = 0`, from a filtration of the complex
  computing the latter by current-algebra degree (Queffelec–Rose, Theorem 6.2 and Corollary 6.3).

*The rank-two case.* Let `T` be a balanced tangle diagram with all labels `1`. Its trace class in
`hTr(BN^→, id)`, for the oriented Bar-Natan 2-category of Foams §4.2 at the dual numbers, maps under
the orientation-forgetting 2-functor of Foams §4.2 to the trace class of §5.3, and under the
2-functor of GlNLinkHomologyFunctoriality §7.1 (Beliakova–Hogancamp–Putyra–Wehrli, Theorem A) at
`e₁ = e₂ = 0`, by the functoriality of §5.1, to a complex differing from the class `[⟦T⟧]` of §5.7
at `N = 2` only by the signs on cube vertices of GlNLinkHomologyFunctoriality §7.2. Prove that the
annular evaluation of §5.3 and `Υ₂` agree on the images: a `1`-labelled essential circle goes to
`V ≅ 𝕜²` in both, a `2`-labelled one to the trivial module, and the edge maps agree up to sign
(Queffelec–Rose, Proposition 4.4, by the standard comparison of cubes whose edge maps agree up to
sign). Deduce `AKhR₂(T̂; 𝕜) ≅ AKh(T̂; 𝕜)`, `sl₂`-equivariantly, with the quantum grading of `AKhR₂`
equal to `j′ = q − k` and the weight equal to `k`. So the `sl₂` action of §4.2 and the annular
Bar-Natan category of §5.3 are the case `N = 2`; §§4.2 and 5.3 keep their integral constructions,
which the route over `ℂ` does not supply.

*Needs:* §§3.6, 4.2, 5.1, 5.3, 5.7; Foams §4.2; GlNLinkHomologyFunctoriality §§7.1–7.2;
EquivariantGlNLinkHomology §§2.3, 3.2; TwoKacMoodyAlgebras §6.1 (the current algebras and their
action on `ℂᵐ ⊗ 𝒱`); Mathlib
`LieAlgebra.SpecialLinear.sl`, `ExteriorAlgebra`, `LieModule`.

**Checks.**
- The closure of the trivial braid on one strand with label `a`: `AKhR_N = Λᵃ𝕜ᴺ` in cochain and
  quantum degree `0`, of dimension `binom(N, a)`, while `KhR_N` of the `a`-labelled unknot has graded
  rank the quantum binomial `[N choose a]`; at `q = 1` both are `binom(N, a)`. At `N = 2`, `a = 1`,
  this is `V`, with `v₊` in `(q, k) = (1, 1)` and `v₋` in `(−1, −1)`, both with `j′ = 0`.
- At `N = 1`, `Λ⁰` and `Λ¹` of `𝕜¹` are trivial `sl₁ = 0` modules, and `AKhR₁` of a `1`-labelled
  closure with `c` components is `𝕜` in degree `0`, matching gl(1) homology.

### Dependencies

Layers 3–4. Foams Layers 3–5 and 7; KhovanovHomology Layers 2–4; LocalizationOfDGCategories §6.1;
DGAInfinity §5.4; KhovanovArcAlgebras §§2.4, 5.1, 5.4, 6.1–6.4, 7.1; HochschildHomologyAndHKR
§§1.1, 4.5; ZigzagPreprojective §8.1; GlNLinkHomologyFunctoriality §§0.3, 1.1–1.3, 3.1, 7.1–7.2;
EquivariantGlNLinkHomology Layers 2–3; TwoKacMoodyAlgebras §§0.7, 5.1–5.2, 6.1–6.2. Tau Ceti: dg
categories, their tensor
products and twisted complexes, the zigzag algebras and their braid complexes. Mathlib:
bicategories and strict bicategories, preadditive categories, total complexes, special linear Lie
algebras and exterior powers.

## Layer 6: links in thickened surfaces

Throughout, `F` is a compact connected oriented smooth surface, possibly with boundary
(GeometricTopology §1.7), and links live in the interior of `F × I`; in §6.4 tangles also end on
`∂F × I`.

### 6.1 Diagrams on surfaces and their resolution circles

A *diagram on `F`* is a diagram on `F` rel `∅` in the sense of KnottedSurfaceMovies §3.1: a
generic smooth immersion of a finite oriented family of circles into the interior of `F` with
transverse double points carrying over/under data, with its PD-code (the cyclic order at each
crossing given by the orientation of `F`) and its lift to a link in `F × I`. This PD-code need not
be planar: its ribbon surface (the surface of `TauCeti.PDCode.toPermutationTriple`) maps to a
regular neighbourhood of the diagram in `F` (KnottedSurfaceMovies §3.1). Construct the resolution
circles of a state as embedded closed
curves in `F` and compare them with `TauCeti.PDCode.ResolvedCircle` of the PD-code. Classify each
circle as *trivial* (bounding a disc in `F`) or *essential*, and attach to an essential circle its
unoriented free homotopy class: a nontrivial conjugacy class of `π₁(F)` up to inversion. Prove that
the cube edges of a diagram on `F` are of three kinds: merges, splits, and the *one-to-one* edges at
which a single circle is changed into a single circle, which occur exactly when the PD-code is
nonplanar at that crossing (KhovanovHomology §1.5, first Check), and prove the analogue of the
table of §1.3 for merges and splits of essential circles of given classes.

*Needs:* §1.3; KnottedSurfaceMovies §3.1; KhovanovHomology §1.5; GeometricTopology §1.7 (compact surfaces);
AlgebraicTopology Layer 1 (fundamental groups); Tau Ceti `TauCeti.PDCode.toPermutationTriple`,
`TauCeti.PDCode.ResolvedCircle`; Mathlib `FundamentalGroup`, `ConjClasses`.

**Checks.**
- On the torus, two disjoint essential circles of the same class bound an annulus, and a saddle
  between them along the annulus gives one trivial circle; two circles of classes `(1, 0)` and
  `(0, 1)` cannot be disjoint, so the corresponding merge does not occur.
- The one-crossing code with opposite slots joined (KhovanovHomology §1.5) is a diagram on the
  torus: its single cube edge is one-to-one.

### 6.2 The Asaeda–Przytycki–Sikora complex

Let `G(F)` be the free abelian group on the unoriented free homotopy classes of essential curves.
Grade the enhanced states by `(h, q, s)` with `s ∈ G(F)` the sum over essential circles of `±` their
classes, `+` for the label `1` and `−` for `X`. Define the APS differential on the cube of
resolutions: on merges and splits, the component of the Khovanov edge map preserving `s`; on
one-to-one edges, zero; with the cube signs of KhovanovHomology. Prove `d² = 0`, including the faces
with one-to-one edges (Asaeda–Przytycki–Sikora, Theorem 5.1), and that for `F` the annulus this is
the annular complex of §3.3 under `G(A) = ℤ`, and for `F` a disc it is the Khovanov complex.

*Needs:* §§3.2–3.3, 6.1; KhovanovHomology §§3.1–3.3.

**Checks.**
- On the annulus `G(A) = ℤ` generated by the core, and `s = k`: the APS differential is `d₀`.

### 6.3 Invariance and the Euler characteristic

Two generic diagrams on `F` present links isotopic in `F × I` if and only if they are related by
planar isotopy in `F` and Reidemeister moves in discs of `F`: this is the relative Reidemeister
theorem of KnottedSurfaceMovies §3.2 with `E = ∅`. Prove that the APS complexes of related
diagrams are homotopy equivalent, by the local argument of §3.5 (the Reidemeister equivalences are
supported in discs, where all circles created and destroyed are trivial), and define `H(L; R)`
graded by `(h, q, s)` (Asaeda–Przytycki–Sikora, Theorem 6.2). Prove that its graded Euler
characteristic, an element of `ℤ[q^±][G(F)]` with `G(F)` written multiplicatively, is, up to the
normalization of §3.7, the image `φ([L])` of the class of `L` in Przytycki's Kauffman bracket skein
module of `F × I` (Przytycki, Theorem 2.3(b) and Theorem 3.1). That module is free over `ℤ[A^±]` on the multicurves of `F`, the crossingless
diagrams with no trivial component, and not on all multisets of essential classes; `φ` sets
`q = −A^(−2)` and sends an essential curve of class `γ` to `q γ + q⁻¹ γ⁻¹`, and it is injective
because `F` is orientable (Asaeda–Przytycki–Sikora, Theorems 2.1 and 8.1, Corollary 8.2). Prove
that for a link in a disc of `F` the homology is Khovanov homology.

*Needs:* §§3.4–3.5, 6.1–6.2; KnottedSurfaceMovies §3.2; KhovanovHomology §§4.1–4.5; GeometricTopology
§1.7.

### 6.4 Movies of cobordisms in `(F × I) × I`

Tangles in `F × I` relative to boundary points `E ⊂ ∂F × (0, 1)`, diagrams on `F` rel `E`, tangle
cobordisms in `(F × I) × [0, 1]` relative to the boundary and diagram movies on `F` are those of
KnottedSurfaceMovies Layers 1, 3 and 4 for `M = F × I`; for `E = ∅` the tangles are the links of
§6.3 and the diagrams those of §6.1. The relative movie theorem, KnottedSurfaceMovies §4.2, with
its Roseman form (§4.3) and the Euler count `χ(Σ) − |E|/2` of its §2.3, then reads, as a corollary:
every such cobordism is the realization of a movie of diagrams on `F` rel `E`, whose events are
Reidemeister moves, births, deaths and saddles in discs of the interior of `F`, between isotopies
of `F` fixing a collar of `∂F`; and two movies realize equivalent cobordisms if and only if they are
related by the fifteen Carter–Saito movie moves in discs of the interior of `F`, interchanges of
distant events, and the planar-isotopy relations, with paths of diffeomorphisms of `F` fixing the
collar identified up to homotopy rel endpoints (Queffelec–Wedrich, Lemma 4.2, for `E = ∅`). For the
annulus, annular closures of tangle cobordisms in a ball are the gluing functors of
KnottedSurfaceMovies §4.4, and for `F` a disc the theorem is the movie theorem for tangles in a
ball (KnottedSurfaceMovies §4.5).

*Needs:* §§6.1, 6.3; KnottedSurfaceMovies §§2.3, 4.2–4.5.

### Dependencies

Layers 1 and 3. KnottedSurfaceMovies Layers 3–4 and §2.3; KhovanovHomology Layers 1 and 3–4;
GeometricTopology §1.7; AlgebraicTopology Layer 1. Mathlib: fundamental groups and conjugacy classes.

## Layer 7: links in `S¹ × S²` and `#^r(S¹ × S²)`

### 7.1 Links in `S¹ × S²` from annular closures

`S¹ × S²` is the result of `0`-surgery on the axis of Convention 1: the complement of an open
tubular neighbourhood of the axis is a closed solid torus containing `V`, and the surgery glues a
solid torus whose meridian is the `0`-framed longitude of the axis. This surgery on the unknot,
`S³_0(unknot) = S¹ × S²`, is GeometricTopology §5.2, realized by `TauCeti.unknotZeroDehnFilling`:
the exterior of the neighbourhood `TauCeti.unknotSolidTorus` of Tau Ceti's unknot embeds in the
product of Mathlib's `Circle` and unit sphere `S²`, a smooth manifold, as the solid torus over a
closed hemisphere. What this section adds is the smooth inclusion of `V`. Inverse stereographic
projection `ℝ³ ∪ {∞} → S³ ⊆ ℝ⁴ = ℂ²` from `(0, 0, 0, 1)`, with `ℝ³` the first three coordinates,
followed by the exchange of the two coordinates of `ℂ²`, carries the axis onto Tau Ceti's unknot
and the closure of `V` into the interior of its exterior. Prove that the composite of this map
with the exterior embedding of `TauCeti.unknotZeroDehnFilling` is a smooth embedding of `V` into
`S¹ × S²`, so that every annular link gives a link in `S¹ × S²`.

A *sphere move* on a balanced tangle diagram on `m` strands
composes it with the braid word `γ_m = σ₁σ₂⋯σ_(m−1)σ_(m−1)⋯σ₂σ₁`, in which the first strand goes
once around all the others; in `S¹ × S²` the loop of the first strand around the others bounds a
disc through the glued solid torus. Prove that two annular closures present isotopic links in
`S¹ × S²` if and only if their tangle diagrams are related by annular moves (§1.4) and sphere moves
(Rozansky, *A categorification of the stable SU(2) WRT invariant*, Theorems 2.2 and 2.4), extending
§2.2: an isotopy in `S¹ × S²` is made disjoint from the core of the glued solid torus except at
finitely many times, at each of which a strand passes across it, and each passage is a sphere move.

The links of this layer are those meeting a sphere `pt × S²` in an even number `2n` of points, that is,
annular closures with an even number of seam positions; the parity is an isotopy invariant, being
the class in `H₁(S¹ × S²; ℤ/2)`.

*Needs:* §§1.4, 2.2; GeometricTopology §§1.5, 3.3, 5.2; Tau Ceti `TauCeti.unknotZeroDehnFilling`,
`TauCeti.unknotSolidTorus`; Mathlib `Circle`.

**Checks.**
- On two strands `γ₂ = σ₁²`. For `T` the trivial tangle, the closures of `T` and of `T σ₁²` are the
  two-component unlink and the Hopf link in `S³`, which have linking numbers `0` and `1` and so are
  not annularly isotopic; they present isotopic links in `S¹ × S²` (two parallel copies of the core
  `S¹ × pt`).
- The point `(2, 0, 0)` of the closure of `V` goes to `(4, 0, 0, 3)/5`, that is
  `(z, w) = (4/5, 3i/5)`, and after the exchange to `(3i/5, 4/5)`, with `‖z‖ = 3/5 < 4/5 = ‖w‖`:
  inside the exterior `‖z‖ ≤ ‖w‖`. The origin, on the axis, goes to `(0, −i)` and then to
  `(−i, 0)`, on the unknot. Without the exchange the axis would go to the circle `z = 0`, the core
  of the exterior rather than the unknot.

### 7.2 Stabilization along full twists

For a balanced tangle diagram `T` on `2n` strands and `k ≥ 0`, let `L_k(T)` be the planar PD-code of
the annular closure of `T ∘ Δ²_(2n)^k`, with the puncture forgotten (§1.2). Define the projection
`π_k : ⟦L_(k+1)(T)⟧ → ⟦L_k(T)⟧` of unnormalized complexes (Tau Ceti
`TauCeti.PDCode.khovanovBracket`) onto the face of the cube on which every crossing of the last full
twist is `A`-smoothed; this face is the cube of `L_k(T)` with the identity braid in place of the
last full twist, and it is a quotient complex because the differential only adds `B`-smoothings.
Prove Rozansky's stabilization theorem: for every cochain degree `i` there is `K` such that `π_k`
induces isomorphisms on the cohomology in degree `i`, in every quantum degree, for all `k ≥ K`. The
route: the kernel of `π_k` is filtered by the cubes in which some crossing of the last twist is
`B`-smoothed, and Rozansky's estimate (or the Gaussian elimination of GlNLinkHomologyFunctoriality
§1.3 applied to the torus braid, as in Rozansky, *An infinite torus braid yields a categorified
Jones–Wenzl projector*, §§3–4) shows that its cohomology vanishes in degrees below a bound growing
linearly in `k`. The same holds for braid words on any number `m` of strands, with `Δ²_m` in place
of `Δ²_(2n)` (Rozansky, *An infinite torus braid*, §2.2.3); for a braid word `β`, with
`appendFullTwists β k` the word `β Δ²_m^k`, the existence of such isomorphisms, without naming
`π_k`, is `khovanovBracket_homology_appendFullTwists_stable`. Define `khR(T; R)` in each bidegree as
the stable value, with the normalization by the crossings of `T` only: cochain shift `n₋(T)` and
quantum shift `n₊(T) − 2n₋(T)`, the crossings of the twists entering unoriented (`A`-smoothing
first, as the bracket does).

*Needs:* §1.2; GlNLinkHomologyFunctoriality §§1.2–1.3; KhovanovHomology §§3.1–3.2, 6.4; Tau Ceti
`TauCeti.PDCode.khovanovBracket`, `TauCeti.BraidWord`.

**Checks.**
- For `T` the trivial tangle on two strands, `L_k(T)` is the closure of `σ₁^(2k)`, the torus link
  `T(2, 2k)`. Its unnormalized bracket has cohomology `R` in quantum degrees `0` and `−2` in cochain
  degree `0` for every `k ≥ 1` (the normalized homology of KhovanovHomology §6.4 in degree `0`,
  shifted by `n₊ = 2k`), so the stable value in degree `0` has rank two, matching `HH₀(H¹) = H¹`
  (§7.3).

### 7.3 The Hochschild description and invariance

Over `ℚ`, prove Rozansky's theorem: `khR(T; ℚ)` is isomorphic, with explicit shifts, to the
Hochschild homology `HH(Hⁿ, 𝒦(T))` of Khovanov's complex of `Hⁿ`-bimodules of `T`
(KhovanovArcAlgebras §5.4), viewing `T` as a tangle from `2n` to `2n` points (Rozansky, *A
categorification of the stable SU(2) WRT invariant*, Theorems 6.3 and 6.8). The route: the stable
complex is the closure of `T` with Rozansky's infinite twist inserted, the infinite twist is a
projective resolution of the identity bimodule (the categorified Jones–Wenzl projector), and closing
up a bimodule complex against a projective resolution of the identity bimodule computes Hochschild
homology (§5.5). Deduce invariance up to an overall shift of the bigrading: `khR` is invariant under
annular moves (conjugation by the trace property of §5.5, moves inside the square by invariance of
`𝒦(T)`), and a sphere move changes it by such a shift (the infinite twist absorbs `γ_(2n)` up to a
shift, while the normalization counts the crossings of `γ_(2n)`). Hence by §7.1 `khR` is an
invariant `Kh(L; ℚ)` of links in `S¹ × S²` meeting a sphere in `2n` points, well defined up to an
overall shift of the bigrading; over every commutative ring this invariance is the case `r = 1` of
§7.4. Prove that for `n = 0` it is Khovanov homology of a link in a ball, and that its graded Euler
characteristic is the stable evaluation of Rozansky, a power series in `q` (Rozansky, §§1, 6).
By the last item of §5.2, `HH(Hⁿ, 𝒦(T))` is the cohomology of the Hom complex from `(0, 1_0)` to
the derived trace class `(2n, ⟦T⟧)` in `hTrᴸ(BN, id)`. So over `ℚ` the stable limit `khR(T; ℚ)` is,
up to the shifts above, the cohomology of that Hom complex.

*Needs:* §§5.2, 5.5, 7.1–7.2; KhovanovArcAlgebras (§2.3 the algebras `Hⁿ`, §§5.1–5.4 tangle bimodules,
their composition and the invariance of tangle complexes, §6.1 bigraded Hochschild homology with
bimodule coefficients); KhovanovHomology §4.5.

**Checks.**
- On two upward strands the sphere move takes the trivial tangle `T` to `T′ = σ₁²`, and
  `T′ Δ^(2k) = T Δ^(2k+2)`, so the two unnormalized stable values agree. But `T′` has two positive
  crossings, so `khR(T′)` is `khR(T)` with the quantum degree raised by `2`: in cochain degree `0`
  it is `R` in quantum degrees `2` and `0`, against `0` and `−2` for `khR(T)` (§7.2, Checks).
  Invariance under sphere moves holds only up to an overall shift.

### 7.4 Links in `#^r(S¹ × S²)`

Present links in `#^r(S¹ × S²)` by planar link diagrams with `r` disjoint *twist sites*: dual paths
meeting arcs of the diagram in `2n₁, …, 2n_r` points, each the seam of an independent `0`-surgered
unknot (the `r`-component unlink of axes). Define the sphere move at each site and the conjugation
moves, and prove, as in §7.1, that they present isotopy of links in `#^r(S¹ × S²)`, constructed by
`0`-surgery on the `r`-component unlink (GeometricTopology §5.2, surgery on links). Insert `Δ²` at
every site simultaneously, prove stabilization in each bidegree along the multi-index
`(k₁, …, k_r)` as all
`k_i → ∞`, and prove invariance, up to an overall shift of the bigrading, under the conjugation
moves and the sphere moves at each site, hence under isotopy of links in `#^r(S¹ × S²)` (Willis,
*Khovanov homology for links in #^r(S²×S¹)*, Theorems 1.1 and 3.9, with the shift of Theorem 3.15;
his Proposition 3.2 lists the moves for his presentation by pairs of attaching spheres). The
argument stays in Bar-Natan's category and works over every commutative ring; for `r = 1` it gives
the invariance of §7.3 over every commutative ring.

*Needs:* §§7.1–7.2; GeometricTopology §§1.4, 5.2 (connected sum, surgery on links).

### Dependencies

Layers 1–3 and §§5.2, 5.5. GlNLinkHomologyFunctoriality Layer 1; KhovanovArcAlgebras §§2.3, 5.1–5.4, 6.1;
GeometricTopology §§1.4–1.5, 3.3, 5.2. Tau Ceti: the unnormalized Khovanov complex, braid words and
`0`-surgery on the unknot.

## Downstream consumers

- The SkeinLasagnaModules roadmap treats one-handles through its own coinvariants (its §5.4) and
  does not consume Layer 7; a comparison of skein lasagna modules of `S¹ × B³` with the `S¹ × S²`
  homology of §§7.3–7.4 is not a target of either roadmap.

## Scope and ownership

**This roadmap owns** annular closures of balanced tangle diagrams, annular PD-codes, essential
circles and nesting, annular moves (Layer 1); smooth links in the solid torus, the annular
Reidemeister theorem and Morton's conjugacy theorem for annular braid closures (Layer 2); the
lower-triangular formalism, the annular filtration of the Khovanov complex, the annular complex and
homology, their invariance, the spectral sequence to Khovanov homology, the annular state sum and the
braid computations (Layer 3); the `sl₂` action, its invariance and the Schur–Weyl and affine
Temperley–Lieb comparisons (Layer 4); strict dg
2-categories and their strict module families, Hochschild complexes of dg categories with bimodule
coefficients, derived and twisted derived horizontal traces and derived relative tensor products,
with their independence of the model, Fubini for disjoint cuts, the comparison with the underived
trace and the arc-algebra and solid-torus comparisons for the Bar-Natan 2-category; the annular
Bar-Natan category, the annular evaluation, the quantum annular trace class, Hochschild homology of complexes of
bimodules, the Khovanov–Seidel algebras `A_m` with their braid complexes, the
Auroux–Grigsby–Wehrli comparison, the annular gl(N) foam categories as horizontal traces of the
foam 2-categories, their annular evaluation, annular gl(N) homology with its `sl_N` action, Euler
characteristic and spectral sequence, and its comparison with annular Khovanov homology at `N = 2`
(Layer 5); the Asaeda–Przytycki–Sikora theory of
links in thickened oriented surfaces, its invariance and Euler characteristic (Layer 6), whose
diagrams, Reidemeister theorem and movie theorem are KnottedSurfaceMovies'; and the Rozansky–Willis
homology of links in `S¹ × S²` and `#^r(S¹ × S²)`, with its presentation by annular closures and sphere
moves, stabilization and Hochschild description (Layer 7).

**Outside this roadmap.** The action of the exterior current algebra `sl₂ ⊗ Λ[ξ]` and the symmetric
group actions on cables of Grigsby–Licata–Wehrli (Theorems 1–2 beyond the `sl₂` part); the
`U_q(sl₂)` action on evaluated quantum annular homology through Chen–Khovanov bimodules
(Beliakova–Putyra–Wehrli, Theorem B, §6.3); the other annular theories of
Queffelec–Rose–Sartori (their §5.4): annular HOMFLYPT homology, annular `sl(−N)` homology from
symmetric powers, the `gl(m|n)` theories and the functors `Υ_(𝒱,T)` with `T ≠ 0`; the annular
evaluation of §5.7 over `ℤ` or over `Λ_N`, and the generation statement of §5.7 and annular gl(N)
homology with its `sl_N` action (§5.8) over coefficients other than `ℂ`; Queffelec–Rose's
conjecture that every annular gl(N) web is a direct sum of concentric circles (their
Conjecture 5.4); the `sl_N` analogue of the Schur–Weyl comparison of §4.4 (skew Howe duality for
the circle category); the view from behind (§5.2) on gl(N) foams for `N ≥ 3`; I-bundles over
non-orientable surfaces; links in
`S¹ × S²` meeting a sphere an odd number of times; invariance of the `#^r(S¹ × S²)` homology under
handle slides and other changes of the presentation of `#^r(S¹ × S²)` (Willis proves it for a
handle slide between knotifications of links in `S³`, his Theorem 6.7); functoriality of these
theories under cobordisms,
for which §6.4 supplies the movie presentation; the identification of the derived trace with a
universal homotopy trace-like functor (conjectured by Gorsky–Hogancamp–Wedrich) and the action of
the dg Drinfeld centre on it.
Each of these is a natural roadmap of its own, built on the material here.

**Owned elsewhere and consumed.**

- [KhovanovHomology](../KhovanovHomology/README.md) owns the Khovanov complex, open models and the
  planar calculus (§§1.6, 1.8), the formal surface category and its evaluation (§§2.5–2.8, 3.6–3.7),
  Reidemeister invariance (Layer 4), mirror duality (§5.4), the `T(2, m)` computations (§6.4), link
  cobordisms and the movie theorem in `ℝ³ × [0, 1]` (Layer 7) and the plane geometry (Layer 8). Every annular statement here specializes to it.
- [GlNLinkHomologyFunctoriality](../GlNLinkHomologyFunctoriality/README.md)
  owns labelled tangle diagrams (§2.1), their Reidemeister moves (§3.1), the gl(N) foam input and
  the dg canopolis of complexes over the foam disk categories with Gaussian elimination (§§0.3,
  1.1–1.3), the comparison of Bar-Natan and gl(2) foams (§§7.1–7.2) and the view from behind
  (§§7.6–7.7). The sign-fixed functoriality of link homology is its; annular functoriality is
  outside this roadmap.
- The EquivariantGlNLinkHomology roadmap owns the colored crossing and tangle complexes over `Λ_N`
  (§§2.2–2.3) and their Reidemeister equivalences (§§3.1–3.2), whose annular closures §5.7 takes.
- The TwoKacMoodyAlgebras roadmap owns horizontal traces of linear bicategories, with their trace
  classes, their extension to complexes and the twist `Σ_q` (its §0.7), consumed in §5.1, and the
  categorified quantum groups `𝒰(gl_m)` (its §5.1), the foamation 2-functor `𝒰(gl_m) → NFoam` of
  categorified skew Howe duality (its §5.2) and the identification of the vertical trace of
  `𝒰(gl_m)` with the current algebra (Beliakova–Habiro–Lauda–Webster; its §§6.1–6.2); §5.7
  consumes them to describe the vertical trace of `NFoam`, and §5.8 the action of the current
  algebra on `ℂᵐ ⊗ 𝒱`.
- [Foams](../Foams/README.md) owns the gl(N) foam monoidal 2-category (§4.1), the Bar-Natan
  monoidal 2-categories with the orientation-forgetting 2-functor (§4.2), semistrict
  2-categorical structure with strict underlying 2-category (Layer 3), spatial duality (§5.1) and
  the canopolis and planar operations (Layer 7).
- [LocalizationOfDGCategories](../LocalizationOfDGCategories/README.md) owns
  the two-sided bar constructions of dg categories and their comparison with derived tensor
  products (§6.1); [DGAInfinity](../DGAInfinity/README.md) owns twisted complexes and the
  pretriangulated envelope (§5.4). The cyclic bar construction, the derived traces built from it and
  their generation and Fubini statements are owned here (§5.2).
- [TemperleyLieb](../TemperleyLieb/README.md) owns the diagram category, its evaluation representation
  (§3.6) and its faithfulness (§5.6); [TemperleyLiebOperatorAlgebras](../TemperleyLiebOperatorAlgebras/README.md)
  owns the sign isomorphism (§2.1) and the affine Temperley–Lieb algebras (§4.1).
- [SpectralSequencesAndConvergence](../SpectralSequencesAndConvergence/README.md) owns spectral
  sequences of filtered complexes and their convergence (Layer 5).
- [HochschildHomologyAndHKR](../HochschildHomologyAndHKR/README.md) owns Hochschild complexes of
  algebras with bimodule coefficients (§1.1) and the Tor comparison (§4.5).
- [ZigzagPreprojective](../ZigzagPreprojective/README.md) owns zigzag algebras and their braid
  complexes (§8.1). The Khovanov–Seidel algebra `A_m`, the quotient of the zigzag algebra of a path
  by the loop at an end vertex, and its braid complexes are owned here (§5.6).
- [KhovanovArcAlgebras](../KhovanovArcAlgebras/README.md) owns the arc
  algebras `Hⁿ` and their opposites (§§2.3–2.4), Khovanov's tangle bimodules and the invariance of
  tangle complexes (§§5.1–5.4), bigraded Hochschild homology of graded algebras with bimodule
  coefficients, its relative normalization and its low-degree computations (§§6.1–6.4), and the
  comparison of `Hⁿ` with the Bar-Natan 2-category (§7.1).
- The KnottedSurfaceMovies roadmap owns tangles in 3-manifolds relative to boundary points,
  cobordisms in products with an interval, diagrams on surfaces rel boundary points, the relative
  Reidemeister theorem in `F × I`, the Morse and diagrammatic movie theorems relative to the
  boundary and their gluing (Layers 1–4).
- [GeometricTopology](../GeometricTopology/README.md) owns connected sum, tubular
  neighbourhoods, compact surfaces and isotopy extension (§§1.4–1.5, 1.7, 3.3), braid closures
  (§4.2), the Artin action of braids on free groups (§4.2.8) and Dehn surgery on knots and links,
  with `S³_0(unknot) = S¹ × S²` (§5.2);
  [DiagrammaticCoherence](../DiagrammaticCoherence/README.md) owns Morse words of tangles
  (§1.5).

## Exact supplier contracts

### From Mathlib

- *Algebra.* `TensorProduct`, `Module.Dual`, `LieAlgebra.SpecialLinear.sl`, `ExteriorAlgebra`, `IsSl2Triple`,
  `IsSl2Triple.HasPrimitiveVectorWith`, `LieModule`, `LaurentPolynomial`, `ConjClasses`.
- *Categories and complexes.* `CategoryTheory.GradedObject`, `CategoryTheory.Bicategory`,
  `CategoryTheory.Bicategory.Strict`, `CategoryTheory.EnrichedFunctor.IsQuasiFullyFaithful`,
  `CategoryTheory.EnrichedFunctor.IsQuasiEquivalence`, `CategoryTheory.Preadditive`, `CategoryTheory.Limits.biprod`, `CochainComplex`, `ComplexShape.up`,
  `HomologicalComplex.homology`, `HomologicalComplex₂.total`, `Homotopy`, `HomotopyEquiv`,
  `ModuleCat`.
- *Topology.* `FundamentalGroup`, `Circle`.

### From Tau Ceti

- *PD-codes and braids.* `TauCeti.PDCode`, `TauCeti.OrientedPDCode`, `TauCeti.PDCode.IsPlanar`,
  `TauCeti.PDCode.edgePair`, `TauCeti.PDCode.toPermutationTriple`, `TauCeti.PDCode.SmoothingEquiv`,
  `TauCeti.OrientedPDCode.mirror`, `TauCeti.OrientedPDCode.ReidemeisterEquiv`,
  `TauCeti.OrientedPDCode.writhe`, `TauCeti.BraidWord`, `TauCeti.BraidWord.toBraid`,
  `TauCeti.BraidWord.closure`, `TauCeti.BraidWord.closure_nil`, `TauCeti.BraidWord.crossingsAt`,
  `TauCeti.BraidWord.nextCrossing`, `TauCeti.BraidWord.crossinglessPosition`,
  `TauCeti.BraidWord.crossingSign_closure`, `TauCeti.BraidWord.writhe_closure`.
- *Circles and the Khovanov complex.* `TauCeti.PDCode.ResolvedCircle`, `TauCeti.PDCode.circlesAt`,
  `TauCeti.PDCode.saddleResolvedCircleMap`,
  `TauCeti.PDCode.IsPlanar.card_circlesAt_eq_two_or_card_circlesAt_eq_two`,
  `TauCeti.PDCode.EnhancedState`, `TauCeti.Khovanov.CircleTensor`, `TauCeti.Khovanov.circleBasis`,
  `TauCeti.PDCode.resolutionEdgeMap`, `TauCeti.PDCode.resolutionEdgeMap_comp_resolutionEdgeMap_comm`,
  `TauCeti.PDCode.resolutionCubeBaseChangeIso`, `TauCeti.PDCode.mirrorKhovanovBracketIso`,
  `TauCeti.PDCode.khovanovBracket`, `TauCeti.OrientedPDCode.khovanovComplex`,
  `TauCeti.OrientedPDCode.khovanovHomology`, `TauCeti.OrientedPDCode.enhancedQuantumDegree_mod_two`,
  `TauCeti.OrientedPDCode.enhancedStateSum`,
  `TauCeti.OrientedPDCode.khovanovEulerChar_eq_enhancedStateSum`.
- *Smooth links.* `TauCeti.SmoothLinkEmbedding`, `TauCeti.SmoothLinkEmbedding.SmoothAmbientIsotopic`,
  `TauCeti.Diffeotopy`.
- *Surgery.* `TauCeti.unknotSolidTorus`, `TauCeti.unknotZeroDehnFilling` (`S¹ × S²` as the
  `0`-surgery on the unknot), consumed in §7.1.
- *Representation theory.* `TauCeti.centralizer_range_tensorPowerRep_eq_range_permTensorActionAlgHom`,
  `TauCeti.zigzagAlgebra`, `TauCeti.zigzagBraidComplex`, `TauCeti.zigzagBraidInverseComplex`.
- *DG categories.* `TauCeti.DGCategory`, `TauCeti.tensorEnrichedCategory`, `TauCeti.dgTensorHom`,
  `TauCeti.DGTwistedObject`, `TauCeti.DGTwistedObject.IsOneSided`.

### From TauCetiRoadmap.KhovanovHomology

§§1.3, 1.5–1.6, 1.8 (move words, merges and splits, open models, the planar calculus), §§2.1, 2.5–2.8
(the Frobenius algebra and the formal surface category), §§3.1–3.3, 3.6–3.7 (cubes, formal complexes and
closed evaluation), §§4.1–4.5 (Reidemeister invariance), §5.4 (mirror), §6.4 (torus links `T(2, m)`) and
§§8.1–8.2, 8.4–8.7 (plane realizations, nesting, general position, ambient extension, the Reidemeister
theorem, braid closures), consumed in Layers 1–3, 6 and 7.

### From TauCetiRoadmap.GlNLinkHomologyFunctoriality

§2.1 (colored oriented tangle diagrams), §3.1 (local Reidemeister moves) and §§1.2–1.3 (the dg
canopolis of complexes over the foam disk categories, Gaussian elimination), consumed in §§1.1,
1.4 and 7.2; §0.3 (the gl(N) foam categories over `Λ_N` and its specializations, delooping) and
§1.1 (shifted additive envelopes), consumed in §5.7; §7.1 (the 2-functor from the oriented
Bar-Natan 2-category to gl(2) foams, Beliakova–Hogancamp–Putyra–Wehrli, Theorem A) and §7.2 (the
chain-level comparison up to vertex signs), consumed in §5.8; §7.6 (the
view from behind `r(x, y) = (−x, y)` and the twisted mirror `m`, whose sign is trivial on
`1`-labelled foams) and §7.7 (the view from behind on tangle diagrams and the isomorphisms `θ_D`),
consumed in §5.2 to identify the reflection `ρ` of `BN` and to record where the two sign
conventions differ. Its §7.8 (the view from behind on movies) is not consumed: this roadmap does
not treat annular cobordism maps.

### From the EquivariantGlNLinkHomology roadmap

§2.2 (crossing complexes over `Λ_N`, the `N = 1` Check), §2.3 (tangle complexes, their gluing and
normalization shifts, colored gl(N) homology) and §§3.1–3.2 (colored local Reidemeister
equivalences over `Λ_N` and invariance), consumed in §§5.7–5.8.

### From the TwoKacMoodyAlgebras roadmap

§0.7 (the horizontal trace `hTr(𝒞, Σ)` of a linear bicategory, its trace class functors and
cyclicity morphisms, functoriality, extension to additive envelopes and bounded complexes, the
twist `Σ_q` and the comparison with vertical traces), consumed in §5.1 and through it in Layer 5.
§5.1 (the 2-categories `𝒰(gl_m)` and their nonnegative quotients), §5.2 (the foamation 2-functors
to `NFoam` for every `m` and their eventual fullness, Queffelec–Rose–Sartori, Theorem 4.1, after
Lauda–Queffelec–Rose and Queffelec–Rose) and §6.2 (over `ℂ`, the isomorphism between the
idempotented current algebra and the vertical trace of `𝒰(gl_m)`, Queffelec–Rose–Sartori,
Theorem 4.3, after Beliakova–Habiro–Lauda–Webster), consumed in §5.7; §6.1 (the action of the
nonnegative current algebra on `ℂᵐ ⊗ 𝒱`, Queffelec–Rose–Sartori, Lemma 4.4), consumed in §5.8.

### From TauCetiRoadmap.KnottedSurfaceMovies

The KnottedSurfaceMovies roadmap: §3.1 (diagrams on surfaces rel
boundary points, their PD-codes and lifts), consumed in §6.1; §3.2 (the relative Reidemeister
theorem in `F × I`), consumed in §6.3; §2.3 (the Morse Euler count), §§4.1–4.3 (diagram movies,
movie relations, the relative movie theorem and its Roseman form), §4.4 (gluing and closures) and
§4.5 (specializations), consumed in §6.4.

### From TauCetiRoadmap.Foams

Layer 3 (semistrict monoidal 2-categories and their linear and graded instances, with strict
underlying 2-category), §4.1 (the gl(N) foam monoidal 2-category `NFoam`, consumed in §5.7), §4.2
(the oriented and unoriented Bar-Natan monoidal 2-categories and the orientation-forgetting
2-functor, consumed in §§5.2–5.4 and 5.8), §5.1 (object duals and adjoints of 1-morphisms,
consumed in §5.2 for bending and in §§5.1, 5.3 and 5.7 for the invertibility of cyclicity
morphisms),
§§7.2–7.4 (planar operations, disk categories and their comparison with the monoidal 2-category and
with the formal surface calculus), consumed in §§1.1, 5.1–5.4 and 5.7.

### From TauCetiRoadmap.TemperleyLieb and TauCetiRoadmap.TemperleyLiebOperatorAlgebras

TemperleyLieb §§2.1, 3.1a, 3.6, 5.6 (the diagram category, its universal property, the evaluation
representation and its faithfulness); TemperleyLiebOperatorAlgebras §2.1 (the sign isomorphism) and §4.1
(affine diagrams and `ATL_n(δ)`), consumed in §§4.3–4.4.

### From other roadmaps

- SpectralSequencesAndConvergence §§5.1, 5.3, consumed in §3.7.
- HochschildHomologyAndHKR §§1.1, 4.5, consumed in §5.5.
- ZigzagPreprojective §8.1, consumed in §5.6.
- RepresentationTheory/SchurWeyl Layer 8, consumed in §4.4.
- DiagrammaticCoherence §1.5, consumed in §2.2.
- GeometricTopology §§1.4–1.5, 1.7, 3.3, 4.2, 4.2.8, 5.2, consumed in Layers 2, 6 and 7.
- AlgebraicTopology Layer 1, consumed in §6.1.
- KhovanovArcAlgebras §2.3 (the arc algebras `Hⁿ`), §§5.1–5.4 (Khovanov's
  tangle bimodules, composition, tangle complexes and their invariance) and §6.1 (bigraded
  Hochschild homology with bimodule coefficients), consumed in §7.3; §2.4 (the opposite algebra),
  §§6.1–6.4 (bigraded Hochschild homology, the relative normalized complex `C̄` and its quotient
  quasi-isomorphism, the dual numbers, arc algebras in low internal degree) and §7.1
  (`End(⨁ cup_a) ≅ Hⁿ` and the decomposition of crossingless 1-morphisms into shifted cups),
  consumed in §5.2.
- LocalizationOfDGCategories Conventions 1, 7–8 (dg conventions, internal
  gradings, homotopical flatness) and §6.1 (the two-sided bar construction `B(M, C, N)`, the bar
  resolution, the comparison with the derived tensor product for homotopically flat categories),
  consumed in §5.2.
- DGAInfinity §5.4 (the pretriangulated envelope), consumed in §5.2.

## References

Locators of works with an arXiv link follow the numbering of the arXiv version named in the entry,
against which they were checked.

- M. M. Asaeda, J. H. Przytycki, A. S. Sikora,
  [Categorification of the Kauffman bracket skein module of I-bundles over surfaces](https://arxiv.org/abs/math/0409414),
  Algebr. Geom. Topol. 4 (2004), 1177–1210 (arXiv:math/0409414v2): Theorem 2.1 (the skein module and its basis of
  multicurves), Theorem 5.1 (`d² = 0`), Theorem 6.2 (invariance), Theorem 8.1 and Corollary 8.2 (the
  Euler characteristic).
- L. P. Roberts, [On knot Floer homology in double branched covers](https://arxiv.org/abs/0706.0741),
  Geom. Topol. 17 (2013) (arXiv:0706.0741v2): §2 (the sutured annular complex and the image of the core), Lemma 1 (the
  spectral sequence to Khovanov homology).
- J. E. Grigsby, A. M. Licata, S. M. Wehrli,
  [Annular Khovanov homology and knotted Schur–Weyl representations](https://arxiv.org/abs/1505.04386),
  Compos. Math. 154 (2018) (arXiv:1505.04386v1): §4.2.1 (the `V`/`V*` assignment), Propositions 1–3 and 9, §9.1 with
  Remark 11 and Proposition 13 (classical Schur–Weyl duality).
- D. Auroux, J. E. Grigsby, S. M. Wehrli,
  [Sutured Khovanov homology, Hochschild homology, and the Ozsváth–Szabó spectral sequence](https://arxiv.org/abs/1303.1986),
  Trans. Amer. Math. Soc. 367 (2015) (arXiv:1303.1986v1): §4.2 (the algebras `A_m` and their bimodules), Theorem 5.1.
- A. Beliakova, K. Putyra, S. M. Wehrli,
  [Quantum link homology via trace functor I](https://arxiv.org/abs/1605.03523), Invent. Math. 215
  (2019) (arXiv:1605.03523v2): §3 with Definition 3.3 (horizontal traces of endobicategories), §3.7, equation (3.30) (the twist `Σ_q`),
  Theorem B and §6.3 (quantum annular homology).
- H. Queffelec, D. E. V. Rose,
  [Sutured annular Khovanov–Rozansky homology](https://arxiv.org/abs/1506.08188), Trans. Amer.
  Math. Soc. 370 (2018) (arXiv:1506.08188v1): §3.2 (horizontal traces), Lemma 4.1, Propositions 4.2 and 4.4 and
  Corollary 4.5 (the annular `sl₂` theory through traces), §5 with Proposition 5.1, Lemma 5.2,
  Conjecture 5.4, Definition 5.5, Corollary 5.7 and Proposition 5.9 (annular `sl_N` homology, its
  `sl_N` action and Euler characteristic), Theorem 6.2 and Corollary 6.3 (the spectral sequence).
- H. Queffelec, D. E. V. Rose, A. Sartori,
  [Annular evaluation and link homology](https://arxiv.org/abs/1802.04131)
  (arXiv:1802.04131v1): Theorem 3.2 (annular
  evaluation), Theorems 3.5–3.6, Proposition 3.7, Remark 3.8 and Theorem 3.9 (annular invariants and
  the functors `Υ_(𝒱,T)`), §4.3 (horizontal and vertical traces), §4.4 with Proposition 4.2,
  Theorem 4.3 and Lemma 4.4 (traces of foam categories), Theorem 4.1 (foamation), §5.4 (the other
  annular theories).
- L. Rozansky,
  [A categorification of the stable SU(2) Witten–Reshetikhin–Turaev invariant of links in S²×S¹](https://arxiv.org/abs/1011.1958)
  (arXiv:1011.1958v1):
  Theorems 2.2 and 2.4 (links in `S² × S¹` as closures of tangles), Theorems 6.3 and 6.8 (the stable
  limit and the Hochschild description, over `ℚ`).
- L. Rozansky,
  [An infinite torus braid yields a categorified Jones–Wenzl projector](https://arxiv.org/abs/1005.3266),
  Fund. Math. 225 (2014) (arXiv:1005.3266v1): §2.2.3 (stabilization of torus braid complexes on any number of strands),
  §§3–4 (the infinite twist).
- M. Willis, [Khovanov homology for links in #^r(S²×S¹)](https://arxiv.org/abs/1812.06584), Michigan
  Math. J. 70 (2021) (arXiv:1812.06584v2): Proposition 3.2 (the moves), Theorems 1.1, 3.9 and 3.15
  (invariance up to overall grading shifts), Theorem 6.7 (a handle slide for knotifications).
- J. E. Grigsby, Y. Ni, [Sutured Khovanov homology distinguishes braids from other tangles](https://arxiv.org/abs/1305.2183),
  Math. Res. Lett. 21 (2014) (arXiv:1305.2183v2): Propositions 2.4–2.5 (the top annular grading).
- H. R. Morton, *Threading knot diagrams*, Math. Proc. Cambridge Philos. Soc. 99 (1986): closed braids
  in the solid torus.
- J. H. Przytycki, [Fundamentals of Kauffman bracket skein modules](https://arxiv.org/abs/math/9809113),
  Kobe J. Math. 16 (1999) (arXiv:math/9809113v1): Theorem 2.3(b) and Theorem 3.1 (the skein module of `F × I` is free on
  the multicurves of `F`).
- M. Khovanov, P. Seidel, [Quivers, Floer cohomology, and braid group actions](https://arxiv.org/abs/math/0006056),
  J. Amer. Math. Soc. 15 (2002) (arXiv:math/0006056v2): §1b (the algebras `A_m`), §2d (the braid complexes).
- A. Beliakova, M. Hogancamp, K. K. Putyra, S. M. Wehrli,
  [On the functoriality of sl(2) tangle homology](https://arxiv.org/abs/1903.12194), Algebr. Geom.
  Topol. 23 (2023) (arXiv:1903.12194v2): Theorem A (the 2-functor `E : BN × ℤ → Foam`, orienting
  flat tangles and surfaces canonically, is an equivalence of bicategories onto gl(2) foams).
- E. Gorsky, M. Hogancamp, P. Wedrich,
  [Derived traces of Soergel categories](https://arxiv.org/abs/2002.06110), Int. Math. Res. Not.
  IMRN (2022) (arXiv:2002.06110v2): §5.5 with Definition 5.15 (the cyclic bar complex), Definition 5.5, Propositions 5.6
  and 5.8 and Theorem 5.19 (generation), §6.4 with Definition 6.16 and Remark 6.17 (the dg
  horizontal trace of a strict monoidal dg category), Remark 6.18 and Lemma 6.19 (relation with the
  underived trace), Proposition 6.20 (Hochschild chains), Lemma 6.21 and Remark 6.22 (traciators),
  Lemma 6.25 (pretriangulated hulls).
- H. Queffelec, P. Wedrich,
  [Khovanov homology and categorification of skein modules](https://arxiv.org/abs/1806.03416),
  Quantum Topol. 12 (2021) (arXiv:1806.03416v1): Definition 4.1 and Lemma 4.2 (movies of link cobordisms in
  `S × [0, 1]²` and their movie moves supported over discs).
