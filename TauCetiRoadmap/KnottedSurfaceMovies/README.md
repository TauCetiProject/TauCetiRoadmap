# Roadmap: movies of knotted surfaces relative to the boundary

**Summary.** A surface `Σ` embedded in a product `M × [0, 1]`, where `M` is a 3-manifold, can be
read as a movie: slicing at each time `t` gives a link or tangle `Σ_t` in `M`, and as `t` increases
the slices move by isotopy except at finitely many times, where a small unknotted circle is born,
two strands are joined by a band (a saddle), or a small circle dies. When `M = F × I` is a
thickened surface, projecting each slice to `F` turns the movie into a sequence of diagrams on `F`
changed by Reidemeister moves and by births, saddles and deaths. This roadmap proves the two
standard theorems about such movies, relative to the boundary, in the generality in which link
homology and four-dimensional topology use them: every surface is presented by a movie, and two
movies present isotopic surfaces exactly when they are related by an explicit finite list of
moves.

Throughout, `M` is a compact oriented 3-manifold, possibly with boundary, tangles in `M` end on a
fixed finite set `E ⊂ ∂M` with a fixed collar germ, and surfaces in `M × [0, 1]` are compared by
isotopy fixing a neighbourhood of the whole boundary, so that boundary germs, and hence boundary
framings, are fixed. Tangles and surfaces are unoriented by default, and surfaces may be
non-orientable; every theorem also holds for oriented tangles and oriented surfaces, as the
restriction of the unoriented statement to coherent data. The headline theorems are these.

- *Morse movies in `M × [0, 1]`.* Every tangle cobordism in `M × [0, 1]` rel boundary is isotopic
  rel boundary to the trace of a *Morse movie*: a finite word in paths of tangles in `M` (isotopies
  fixing the collar of `∂M`) and the elementary events birth, saddle along a band, and death (for
  non-orientable `Σ` some bands are attached incoherently). Two Morse movies have isotopic traces if
  and only if they are related by homotopy of paths relative to their endpoints, transport of an
  event along a path, interchange of events with disjoint supports, and cancellation of a birth or
  death against a saddle. The number `#births − #saddles + #deaths` is `χ(Σ) − |E|/2`.
- *Diagrams in thickened surfaces.* For a compact oriented surface `F` and endpoints
  `E ⊂ ∂F × (0, 1)`, two diagrams on `F` present tangles isotopic rel boundary in `F × I` if and
  only if they are related by isotopies of `F` fixing a collar of `∂F` and Reidemeister moves in
  discs of the interior of `F`.
- *The relative movie theorem.* Every tangle cobordism in `(F × I) × [0, 1]` rel boundary is
  presented by a movie of diagrams on `F` rel `E`, and two movies present isotopic cobordisms if and
  only if they are related by the fifteen Carter–Saito movie moves (on unoriented diagrams for
  unoriented, possibly non-orientable, cobordisms, and with all orientations for oriented ones),
  each supported in a disc of the interior of `F`, interchanges of distant events, and the
  planar-isotopy relations, in which a path of diffeomorphisms of `F` fixing the collar counts only
  up to homotopy relative to its endpoints. Equivalently, broken surface diagrams in `F × [0, 1]` of
  isotopic generic cobordisms are related by Roseman's moves in balls and isotopies fixing the
  boundary.
- *Gluing.* Cobordisms and movies glue along boundary arcs and circles of `F`, compatibly with all
  the relations; for discs this is Bar-Natan's canopolis of tangle cobordisms.
- *Specializations.* In the oriented setting, `F` a disc and `E = ∅` recovers the movie theorem for link cobordisms in
  `ℝ³ × [0, 1]`; `F` a disc gives tangle cobordisms in `B³ × [0, 1]`; `E = ∅` gives link
  cobordisms in thickened surfaces; `F` an annulus gives annular link cobordisms.

The [KhovanovHomology](../KhovanovHomology/README.md) roadmap supplies plane diagrams and their
movies, the relative general-position floor, the relative ambient extension and the relative
Reidemeister theorem in `ℝ³`; this roadmap does the two-parameter analysis of movies once, in
discs of an arbitrary compact surface, and KhovanovHomology takes its movie theorem for link
cobordisms in `ℝ³ × [0, 1]` from the specialization to a disc. The CerfTheory roadmap supplies
Cerf's one-parameter theorem on cornered triads, which drives the Morse movie theorem, and the
SurfacesInFourManifolds roadmap the neat surfaces, isotopies rel boundary and Morse position in
products. [GeometricTopology](../GeometricTopology/README.md) supplies collars, gluing, compact
surfaces, isotopy extension and diffeomorphism groups. The GlNLinkHomologyFunctoriality and
AnnularKhovanovHomology roadmaps consume the movie theorems for discs and for arbitrary surfaces.

Layer 1 builds tangles in 3-manifolds rel boundary, the cornered products `M × [0, 1]`, tangle
cobordisms, their category and their gluing. Layer 2 proves the Morse movie theorem in `M × [0, 1]`
for every `M`. Layer 3 builds diagrams on surfaces rel boundary points and proves the relative
Reidemeister theorem in `F × I`. Layer 4 proves the relative movie theorem in `(F × I) × [0, 1]`,
in its movie and Roseman forms, with gluing and the specializations.

## Conventions

1. **Three-manifolds and boundary data.** `M` is a compact oriented smooth 3-manifold, possibly
   with boundary and not necessarily connected, with a fixed collar `c_M : ∂M × [0, 1) → M`
   (GeometricTopology §1.1). *Boundary data* is a finite set `E ⊂ ∂M`, in the oriented setting
   with a sign `±` at each point (outgoing or incoming); `E` may be empty.
2. **Tangles.** A *tangle in `M` rel `E`* is a compact 1-manifold `T` neatly embedded in
   `M` (SurfacesInFourManifolds §1.2, in dimension three), with `∂T = E`, equal on
   the image of `c_M` to the radial product `c_M(E × [0, 1))`. Tangles are compared by *isotopy
   rel boundary*: a `TauCeti.Diffeotopy` of `M` fixing a neighbourhood of `∂M` (equivalently, by
   isotopy extension, a smooth isotopy of tangles fixed on the collar). Components carry finite
   labels when a consumer needs them; every construction here transports labels. An *oriented
   tangle* is a tangle with an orientation of `T` whose signed boundary is `E`.
3. **Products.** `W = M × [0, 1]` has the time coordinate `t`, horizontal faces `M × {0}` and
   `M × {1}` and vertical face `∂M × [0, 1]`, and is the cornered triad of CerfTheory §1.3 with
   `∂₀W = M × {0}`, `∂₁W = M × {1}`, `∂_vW = ∂M × [0, 1]`. It is oriented interval first, by
   `∂_t` followed by an oriented frame of `M`, as in SurfacesInFourManifolds Convention 5 (this is
   `−1` times the orientation with `M` first, since `dim M = 3`).
4. **Tangle cobordisms.** For tangles `T₀`, `T₁` rel `E`, a *tangle cobordism* `Σ : T₀ → T₁` is
   a compact surface with corners, orientable or not, neatly embedded in `W`, with boundary
   `−T₀ × {0} ∪ E × [0, 1] ∪ T₁ × {1}`, equal to `c_M(E × [0, 1)) × [0, 1]` on the collar of the
   vertical face and to the products `T₀ × [0, ε)` and `T₁ × (1 − ε, 1]` near the horizontal
   faces. For oriented tangles `T₀`, `T₁`, an *oriented tangle cobordism* is one with an
   orientation inducing the given ones on the boundary, outward-normal-first, as in
   KhovanovHomology's Conventions: at a regular slice, `(u, v)` is a positive basis of `T Σ` when
   `v` is a positive tangent vector of the slice and `dt(u) > 0`. Two tangle cobordisms are
   *equivalent* when a diffeotopy of `W` fixing a neighbourhood of `∂W` carries one onto the
   other, preserving orientations in the oriented setting. For `∂M = ∅` and oriented `Σ` this is
   SurfacesInFourManifolds §5.1's equivalence rel boundary; in general (`W` with corners, `Σ`
   unoriented) it is this roadmap's own relation, built in §1.2. Since the germ along `∂W` is fixed,
   so are the boundary tangles, their normal framings in `Σ` and the framing of `∂Σ` induced by
   the product structure.
5. **Thickened surfaces.** `F` is a compact oriented smooth surface (GeometricTopology §1.7),
   possibly with boundary, with a fixed collar `c_F : ∂F × [0, 1) → F`. In `M = F × I` the second
   factor is the *depth*, `E ⊂ ∂F × (0, 1)` has pairwise distinct projections to `∂F`, and the
   collar of `M` used near `∂F × I`, away from the corners `∂F × {0, 1}`, is `c_F × id`. For
   `∂F ≠ ∅` these corners are rounded (TangentialBordism §2.1, corner rounding of a product) in a
   neighbourhood disjoint from `E` and its collar, as §4.5 does for `D² × I ≅ B³`, so that Layers 1
   and 2 apply to a 3-manifold with boundary; no tangle or
   cobordism meets the boundary there, so neither the smoothing nor the collar there enters. The
   *projection* `p : F × I → F` forgets the depth, and at a crossing the strand with larger depth
   is over, as in KhovanovHomology §8.1 for `ℝ² × ℝ`.
6. **Movies and time.** Movies are read in increasing `t`. A *local event* happens in a closed
   disc of the interior of `F` (diagrammatic events) or in a closed ball of the interior of `M`
   (Morse events), and is the identity outside it.
7. **The two settings.** Every construction and theorem below is stated for unoriented tangles
   and cobordisms, the cobordisms possibly non-orientable, and holds verbatim for oriented ones,
   where boundary data carry signs, bands are coherent and the relations carry orientations.
   The oriented statements are the unoriented ones restricted to oriented data: an equivalence
   of oriented cobordisms is in particular an unoriented one, and conversely the orientation of
   `Σ` is transported along every diffeotopy, path, event and two-parameter family the proofs
   use, so each intermediate movie and each relation applied is oriented.
8. **Names.** A backticked name without a library prefix is declared in `Suggested.lean`, in the
   namespace `TauCetiRoadmap.KnottedSurfaceMovies`; every other target is described in prose.

## Layer 1: tangles in 3-manifolds and cobordisms in products

### 1.1 Tangles rel boundary and their paths

Construct the carrier of Convention 2: tangles in `M` rel `E`, with parametrizations of their
components up to reparametrization (orientation-preserving reparametrization, and the induced signed
boundary, for oriented tangles), and component labels. Define the space `𝒯(M, E)` of tangles rel `E`
as the quotient of the space of neat embeddings with the prescribed collar germ, in the weak Whitney
`C^∞` topology (GeometricTopology §3.1), by reparametrization. A *path of tangles* is a smooth
isotopy of neat embeddings, constant on the collar; a *homotopy of paths rel endpoints* is a smooth
two-parameter family with the same property, constant in the second parameter at the two ends.
Prove:

- **Isotopy extension.** Every path of tangles is the restriction of a diffeotopy of `M` fixing a
  neighbourhood of `∂M`, and the diffeotopy is unique up to a homotopy of diffeotopies through
  extensions of the same path; the same holds for compact smooth families of paths (Tau Ceti's
  `TauCeti.SmoothIsotopic.smoothAmbientIsotopic` for the absolute case, GeometricTopology §3.3 for
  the relative and family versions).
- **Equivalence.** Isotopy rel boundary of tangles is an equivalence relation, invariant under
  reparametrization, and equals the relation "joined by a path of tangles".
- **Paths.** Concatenation of paths after reparametrization to be stationary near the endpoints
  is associative and unital up to homotopy rel endpoints, and reversal is an inverse up to
  homotopy rel endpoints; the homotopy classes form the fundamental groupoid of `𝒯(M, E)`.
- **Diffeomorphisms act.** A diffeomorphism of `M` that is the identity near `∂M` carries tangles
  rel `E` to tangles rel `E`, paths to paths and homotopies to homotopies, functorially.

*Needs:* GeometricTopology §§1.1, 1.5, 3.1, 3.3; SurfacesInFourManifolds §1.2 (neat embeddings,
in the three-dimensional case); Tau Ceti `TauCeti.SmoothIsotopy`,
`TauCeti.SmoothIsotopic.smoothAmbientIsotopic`, `TauCeti.Diffeotopy`; Mathlib `Diffeomorph`.

**Checks.**
- In `M = D² × I` with `E` two points of `∂D² × {1/2}` (of opposite signs, when oriented), the
  straight arc joining them and the same arc with a trefoil tied in it are both tangles rel `E` and
  are not isotopic rel boundary: closing each with an arc in `∂(D² × I)` gives the unknot and the
  trefoil.

### 1.2 The cornered product and tangle cobordisms

Build `W = M × [0, 1]` as a manifold with corners over `M`'s model times `[0, 1]`, with the face
structure of Convention 3; for `∂M = ∅` it is SurfacesInFourManifolds §1.1's product with an
interval, and for `∂M ≠ ∅` it is the cornered triad of CerfTheory §1.3 with the product collar of
the vertical face. Construct the carrier of Convention 4: tangle cobordisms, with their orientations
in the oriented setting, boundary identifications with `T₀`, `E × [0, 1]` and `T₁`, and product
germs.

SurfacesInFourManifolds §§1.2 and 5.1–5.2 are stated for manifolds over half-space models,
without corners, and §5.1's equivalence rel boundary for oriented submanifolds; its scope excludes
surfaces with tangle boundary in pieces with corners. So for `∂M = ∅` and oriented `Σ` they apply
as stated, and otherwise the following are this roadmap's own targets: neat embeddings of `Σ` in
the cornered `W` (meeting `∂W` exactly in `∂Σ`, and equal to the product germs of Convention 4
near the faces and corners), equivalence rel boundary without orientations, and isotopy extension
rel a neighbourhood of `∂W`. Route: every isotopy rel boundary of tangle cobordisms is constant on
a neighbourhood of `∂W`, corners included, so its moving part is a compact subset of the interior
of `W`; the routes of SurfacesInFourManifolds §§5.1–5.2, which work on that interior, apply
unchanged away from the fixed boundary germ, as §2.3 does for §7.1, and dropping orientations
only drops the orientation clause of §5.1. Prove:

- **Category.** Stacking in the `[0, 1]` factor (rescale to `[0, 1/2]` and `[1/2, 1]` and glue
  along the common slice, CerfTheory §1.3, stacking) is well defined on equivalence classes,
  associative, and has the product cobordisms `T × [0, 1]` as units. This is the category
  `Cob(M, E)`, whose objects are tangles rel `E` (not up to isotopy) and whose morphisms are
  equivalence classes of tangle cobordisms.
- **Traces.** A path of tangles `γ` from `T₀` to `T₁`, made stationary near its ends, has *trace*
  `tr(γ) = ⋃_t γ(t) × {t}`, a tangle cobordism. Traces compose under concatenation; homotopic
  paths rel endpoints have equivalent traces (the trace of the homotopy, read through isotopy
  extension, is the required diffeotopy of `W`). Conversely, a cobordism on which `t` has no
  critical point is the trace of the path of its slices (GeometricTopology §1.3.1, regular bands,
  applied to `t` on the cobordism).
- **Isomorphisms.** A trace is invertible in `Cob(M, E)`, with inverse the trace of the reversed
  path; so isotopic tangles are isomorphic objects.
- **Euler characteristic.** For `Σ : T₀ → T₁`, `χ(Σ) − |E|/2` is additive under stacking and zero
  on traces.

*Needs:* §1.1; SurfacesInFourManifolds §§1.1–1.3, 5.1–5.2; CerfTheory §1.3; GeometricTopology
§§1.1, 1.3, 1.3.1; DifferentialGeometry Layer 2 (orientations).

**Checks.**
- The trace of a path is a product over each component, so it is a disjoint union of discs
  (one for each arc of `T₀`, glued along `E × [0, 1]`) and annuli; its `χ − |E|/2` is
  `|E|/2 − |E|/2 = 0`.

### 1.3 Gluing and embeddings

Let `M = M₁ ∪_S M₂` be glued along compact subsurfaces `S₁ ⊂ ∂M₁`, `S₂ ⊂ ∂M₂` by an
orientation-reversing diffeomorphism `φ : S₁ → S₂` that matches `E₁ ∩ S₁` with `E₂ ∩ S₂` (reversing
signs, in the oriented setting), with collars glued by GeometricTopology §1.3, and with `E` the
remaining boundary points; `E_i` is disjoint from `∂S_i`. When `S_i` is not a union of components
of `∂M_i`, the face gluing has corners along `∂S` (GeometricTopology §1.3, face gluing), which
Convention 1 does not admit: round them by TangentialBordism §2.1's corner rounding, in a collar
of the corner that lies in the image of the collar `c_M` of the rounded `M` (chosen to contain it)
and is disjoint from `E` and its collar. That section makes the rounding independent of
choices up to a diffeomorphism fixed away from the corner collar, which therefore, by Conventions
2 and 4, fixes every tangle and cobordism rel `E`, so the constructions below do not depend on it.
Construct the gluing of tangles and of tangle cobordisms (along the
vertical faces `S_i × [0, 1]`, by CerfTheory §1.3, side by side), prove that it is well defined on
equivalence classes and compatible with stacking (the interchange law), and that it sends traces to
traces. Construct, for an embedding `ι : M ↪ M'` of a codimension-zero submanifold whose complement
carries a tangle `T'` rel `E' ⊔ E`, the *insertion functor* `Cob(M, E) → Cob(M', E')` gluing in
`T' × [0, 1]`.

*Needs:* §§1.1–1.2; GeometricTopology §1.3 (gluing along the boundary, face gluing); CerfTheory
§1.3; TangentialBordism §2.1 (corner rounding).

## Layer 2: Morse movies in `M × [0, 1]`

### 2.1 Elementary Morse events

Define the three *Morse events* on a tangle `T` rel `E`, each with its *support*, a closed ball
`B ⊂ int M` meeting `T` in a standard way:

- a *birth* in a ball `B` disjoint from `T`: add the boundary of a flat disc in `B` (with either
  orientation, in the oriented setting);
- a *death* of a component `C` of `T` bounding an embedded disc `D` with `D ∩ T = C`, supported in
  a ball `B ⊃ D` with `B ∩ T = C`: remove `C`;
- a *saddle* along a *band* `b : [−1, 1] × [−1, 1] → int M`, an embedding with
  `b⁻¹(T) = {−1, 1} × [−1, 1]`: replace `T` by
  `(T ∖ b({±1} × [−1, 1])) ∪ b([−1, 1] × {±1})`, with support a ball containing the band. For an
  oriented tangle the band is *coherent* when the band's orientation induces on
  `b({±1} × [−1, 1])` the opposite of `T`'s orientation; the oriented setting uses coherent
  bands only, and the result is then oriented compatibly.

Construct the *event cobordism* of each, as the standard model in `B × [t₀ − ε, t₀ + ε]` (the
graph of `±(x² + y²)` for births and deaths, and of `t − t₀ = y² − x²` over the band for saddles,
so that the attaching arcs `x = ±1` lie below `t₀` and the arcs `y = ±1` above it) glued to
the product on `(T ∖ B) × [t₀ − ε, t₀ + ε]`. Prove that `t` restricted to it has exactly one
critical point, nondegenerate, of index `0`, `1` or `2`; that the event cobordism depends, up to
equivalence, only on the isotopy class of the ball, disc or band relative to `T`; and that the
event cobordisms are natural: for a diffeotopy `Φ` of `M` fixing a neighbourhood of `∂M`,
`Φ` applied to an event's data gives the event whose cobordism is the conjugate of the original by
`Φ × id`.

*Needs:* §§1.1–1.2; GeometricTopology §1.3.1 (elementary handle steps), §1.5 (tubular
neighbourhoods).

**Checks.**
- A saddle along a band joining two different components of `T` merges them; along a band with
  both ends on one component it splits it or leaves it connected, and in the second case the
  event cobordism contains a Möbius band: the saddle of a half-twisted band on an unknot, followed
  by a death, is a Möbius band, and preceded by a birth it is `ℝP²`, with Euler count
  `1 − 1 + 1 = 1 = χ(ℝP²)`. Coherence excludes the second case, so every oriented Morse event
  cobordism is oriented.

### 2.2 Morse movies and their realization

A *Morse movie* from `T₀` to `T₁` is a finite word whose letters are paths of tangles and Morse
events, each letter starting where the previous one ends. Construct its *realization*, the tangle
cobordism obtained by stacking traces (§1.2) and event cobordisms (§2.1), and prove that
realization is compatible with concatenation of words and with the gluing and insertion of §1.3.
Define the *Morse Euler count* `#births − #saddles + #deaths` (`morseEulerCount`, on the word of
events `MorseEvent`, with `MorseEvent.index` the index `0`, `1` or `2` of the event's critical
point).

*Needs:* §§1.2–1.3, 2.1.

### 2.3 Presentation

Prove: every tangle cobordism `Σ : T₀ → T₁` in `M × [0, 1]` is equivalent to the realization of a
Morse movie. Route: by CerfTheory §1.3 `t|_Σ` is a function on the cornered triad
`(Σ; T₀, T₁; E × [0, 1])`, and by CerfTheory §1.2 (excellent functions are dense in the relative
triad space with frozen region `U` a neighbourhood of `∂Σ`) it is approximated, fixed near `∂Σ`,
by an excellent function `μ`. The maps `(pr_M ∘ Σ, (1 − s) t|_Σ + s μ)` are neat embeddings for `μ`
close enough in `C¹`, and form an isotopy rel boundary to a surface on which `t` is excellent.
This is SurfacesInFourManifolds §7.1's Morse-position statement, which is dimension-free and holds
for every compact neat submanifold of `Y × [0, 1]`, orientable or not; for `∂M = ∅` it applies
with `Y = M` and `k = 1`, and for `∂M ≠ ∅` its route applies unchanged with the perturbation
fixed on the collar of the vertical face, where `Σ` is the product `c_M(E × [0, 1)) × [0, 1]` and
`t` has no critical point. Between
critical values the surface is a trace (§1.2); near each critical point it is an event cobordism
(§2.1), by the Morse lemma and the elementary handle step of GeometricTopology §1.3.1.

Prove the Euler count: the Morse Euler count of a movie presenting `Σ` is `χ(Σ) − |E|/2`. Route:
for `∂M = ∅` this is the Euler count of SurfacesInFourManifolds §7.1,
`χ(Σ) − χ(∂₀Σ) = Σ_λ (−1)^λ c_λ`, with `χ(∂₀Σ) = χ(T₀) = 0`. For `∂M ≠ ∅` (this roadmap's
extension) the same handle count applies on the cornered triad: `(Σ; T₀)` is built from a collar of
`T₀` by one handle per critical point, and `χ(T₀)` is the number `|E|/2` of arc components of
`T₀`, since circles contribute `0`.

*Needs:* §§1.2, 2.1–2.2; CerfTheory §§1.2, 1.3; SurfacesInFourManifolds §7.1 (Morse position,
Euler count);
GeometricTopology §1.3.1.

**Checks.**
- *Birth then death* of a circle in `D² × I` with `E = ∅` is a sphere: `1 − 0 + 1 = 2 = χ(S²)`.
- *A single saddle* on two parallel arcs in `D² × I` with four boundary points gives a disc with
  four vertical boundary arcs: `χ − |E|/2 = 1 − 2 = −1`, the Morse count of one saddle. This is
  Bar-Natan's degree `χ(C) − |B|/2` of a cobordism with `|B|` vertical boundary components
  (Bar-Natan, *Khovanov's homology for tangles and cobordisms*, Definition 6.2); the count `χ(Σ)`
  alone would give `1`.

### 2.4 Completeness

Define *Morse movie equivalence* as the equivalence relation on Morse movies, compatible with
concatenation, generated by:

1. *path relations:* a letter that is a path may be replaced by a path homotopic to it rel
   endpoints, two consecutive paths by their concatenation, and a constant path deleted;
2. *transport:* for an event `e` on `T` and a path `γ` from `T` to `T'`, with an extending
   diffeotopy `Φ` (§1.1), the word `e · γ'` equals `γ · Φ_1(e)`, where `γ'` is the path
   `Φ_s(e(T))`; the same with the event after the path;
3. *distant interchange:* two consecutive events with disjoint supports may be performed in the
   other order;
4. *cancellation:* a birth of a component `C`, bounding the birth disc `D`, followed by a saddle
   along a band joining `C` to a different component, where the band meets `D` only in its
   attaching arc on `C` and band and disc meet the rest of `T` only in the band's other attaching
   arc (so that `D` ∪ band is an embedded disc meeting `T ∖ C` only in that arc), equals a path
   (the finger move of the other component across `D` ∪ band); and its mirror in time, a saddle splitting off a component `C` bounding a disc meeting
   `T ∪ band` only in `C`, followed by the death of `C`, equals a path.

Prove: two Morse movies have equivalent realizations if and only if they are Morse movie equivalent.
The "if" direction is §§1.2 and 2.1 (homotopic paths have equivalent traces, naturality of events,
distant events commute up to isotopy, and the cancellation pairs are isotopic rel boundary to traces
by the standard cancellation of a `0`- and `1`-handle or a `1`- and `2`-handle). For "only if", take
an isotopy rel boundary `Σ_s`, `s ∈ [0, 1]`, between the realizations, and the path of triad
functions `t|_{Σ_s}` on the cornered triad. Perturb it, fixed near `s = 0, 1` and near `∂Σ`, to a
generic path in the sense of CerfTheory §2.4 (CerfTheory §2.5, generic approximation), realizing the
perturbation by vertical motion of the surfaces as in §2.3. Away from the finitely many exceptional
`s`, the movies read off `Σ_s` are related by the path relations and transport. At a crossing of two
critical values the two events have disjoint supports (the surface is embedded at the crossing
time), giving distant interchange. At a birth–death point of a cancelling pair of indices `0, 1` or
`1, 2`, the family normal form of CerfTheory §2.2 gives the cancellation relation. This is the
method of Hughes–Kim–Miller (*Isotopies of surfaces in 4-manifolds via banded unlink diagrams*, §4,
for closed surfaces, orientable or not, in closed 4-manifolds, with Theorem 4.1 the case of `S⁴` due
to Swenton and Kearton–Kurlin), carried out here relative to the boundary and without normalizing
the events into levels.

*Needs:* §§1.1–1.3, 2.1–2.3; CerfTheory §§2.2, 2.4–2.5; GeometricTopology §§1.3.1, 3.3.

**Checks.**
- *Cancellation needs the band off the birth disc.* In `D² × I` with `E = ∅` and `T` an unknot
  `K`, a birth of `C` followed by a saddle along a band from `K` to `C` whose core passes through
  the disc of `C` and a disc of `K`, as in the one-band ribbon presentation of the stevedore knot
  `6₁`, ends at `6₁`; since paths preserve isotopy type, the pair is not equivalent to a path, so
  the condition that the band meet `D` only in its attaching arc cannot be dropped.
- *Cancellation needs a different component.* In the torus movie (birth, split saddle, merge
  saddle, death) the first saddle has both ends on the newborn circle. Were the cancellation
  relation allowed for it, the birth followed by that saddle would equal a path; but it changes
  the number of components by `2`, and paths preserve that number.

## Layer 3: diagrams in thickened surfaces

### 3.1 Diagrams on `F` rel `E`

Let `M = F × I` (Convention 5). A *diagram on `F` rel `E`* is a generic smooth immersion into `F` of
a compact 1-manifold (oriented, in the oriented setting), given as finitely many circles and arcs,
with transverse double points carrying over/under data, whose arcs end at the points `p(E)`, are
radial and free of crossings on the collar of `∂F`, and carry at each endpoint the depth of the
corresponding point of `E`; realize it by finite polygonal models in charts, as KhovanovHomology
§§1.6 and 8.1 do for plane diagrams. Construct:

- its *lift*, a tangle in `F × I` rel `E` determined up to isotopy rel boundary through tangles
  projecting to the same diagram;
- its PD-code with boundary ports: crossings, arcs, the cyclic order at each crossing given by the
  orientation of `F`, and boundary ports in the cyclic order of each component of `∂F`; for `F` a
  disc this is a tangle diagram in the sense of KhovanovHomology §1.6, and for `E = ∅` a code that
  need not be planar, whose ribbon surface (Tau Ceti's `TauCeti.PDCode.toPermutationTriple`) maps
  to a regular neighbourhood of the diagram in `F`;
- *planar isotopies*: the action of paths of diffeomorphisms of `F` fixing the collar of `∂F`;
- *Reidemeister events*: first, second and third moves in a closed disc of the interior of `F`,
  with all over/under choices (and all orientations, in the oriented setting), in the normal
  forms of KhovanovHomology §8.6.

*Needs:* §1.1; KhovanovHomology §§1.6, 8.1–8.2, 8.6; GeometricTopology §§1.1, 1.7; Tau Ceti
`TauCeti.OrientedPDCode`, `TauCeti.PDCode.toPermutationTriple`.

**Checks.**
- On the torus the one-crossing code whose opposite slots are joined (KhovanovHomology §1.5,
  first Check) is the PD-code of a diagram on `T²`, and of no diagram on the plane.

### 3.2 The relative Reidemeister theorem

Prove: two diagrams on `F` rel `E` have lifts that are isotopic rel boundary in `F × I` if and only
if they are related by a finite sequence of planar isotopies and Reidemeister events. Prove also
the path form: every path of tangles in `F × I` rel `E` between lifts of diagrams is homotopic rel
endpoints to a path whose projections are diagrams except at finitely many times, at each of which
a single Reidemeister event occurs in a disc of the interior of `F`, between planar isotopies.

Route: the bad strata of the projection (cusps, tangencies, triple points, and their
coincidences) are defined by finitely many jets of `p` at finitely many points of the tangle, so
each lies over a disc of `F`. Cover the compact part of `F` outside the collar by finitely many
coordinate discs, and in each apply the relative finite-jet, transversality and codimension
analysis of KhovanovHomology §8.4 and the one-parameter normal forms of KhovanovHomology §8.6,
whose local models are those of `ℝ² × ℝ`; make the perturbations by the relative ambient extension
of KhovanovHomology §8.5, fixed on the collar of `∂F × I` and on the endpoint germs. Compactness
gives the finite event subdivision. For `F` a disc this is the relative Reidemeister theorem for
tangles in a ball; for `F ⊂ ℝ²` a large disc and `E = ∅` it agrees with KhovanovHomology §8.6.

*Needs:* §3.1; KhovanovHomology §§8.4–8.6; DiagrammaticCoherence §1.3 (generic one-parameter
families relative to endpoint germs); GeometricTopology §§1.7, 3.3.

**Checks.**
- On the annulus with `E = ∅`, the core circle and the core circle with one kink (a first move)
  are related by a Reidemeister event, while the core and a circle that winds twice around the
  annulus are not related by any sequence of moves: their free homotopy classes in `F` differ, and
  planar isotopies and Reidemeister events preserve free homotopy classes of components.

## Layer 4: the relative movie theorem in `(F × I) × [0, 1]`

### 4.1 Diagram movies

A *diagram movie* on `F` rel `E` is a finite word of planar isotopies, Reidemeister events and
diagrammatic Morse events (a birth of a crossing-free circle in an empty disc, the death of a
crossing-free circle bounding an empty disc, and a saddle along a band in a disc meeting the
diagram in two crossing-free arcs), each in a closed disc of the interior of `F`, with explicit
source and target diagrams. A planar-isotopy letter is the path of diagrams `φ_s(D)` that a path
`φ_s` of diffeomorphisms of `F` fixing the collar, with `φ_0 = id`, induces on its source diagram
`D`; two such paths with the same action on `D` give the same letter.
Two events are *distant* when their discs are disjoint, each is the
identity outside its own disc, and the other disc lies in that exterior before and after. Construct
the realization of a diagram movie as a Morse movie (§2.2) of lifts, hence as a tangle cobordism in
`(F × I) × [0, 1]`; diagrammatic Morse events realize the Morse events of §2.1 with supports the
balls over their discs.

Define the *movie relations*:

- the fifteen Carter–Saito movie moves in Jacobsson's numbering (Jacobsson, *An invariant of link
  cobordisms from Khovanov homology*, §3.2), with their time reversals, mirror and crossing
  variants, the additional strand-position variants of moves 6 and 15 and the reductions for move
  7, on unoriented diagrams (with every compatible orientation, in the oriented setting). Each is a
  *local schema*: a pair of explicit finite words in the elementary movie generators in the closed
  unit disc of `ℝ²`, with matching source and target diagrams, boundary points on the circle and
  collars there, transported into a disc of the interior of `F` by an orientation-preserving
  coordinate chart, over every exterior diagram that has no further components in that disc;
- interchanges of distant events;
- the planar-isotopy relations: identity and concatenation of planar isotopies, stationary
  reparametrization, and homotopy of the inducing paths `φ_s` relative to their endpoint
  diffeomorphisms; conjugation of an event by a planar isotopy that transports its disc; and
  shrinking or enlarging the disc of an event through an annulus carrying only unchanged identity
  strands and no new components, with the same supported event and boundary identification.

Export the numbered classification into fifteen types and all variant transports. Construct the
dictionary between Jacobsson's and Bar-Natan's numbering MM1–MM15 and variants, including
Jacobsson's move 7 against Bar-Natan's MM10 for the quadruple-point move (Bar-Natan, *Khovanov's
homology for tangles and cobordisms*, §8.3), and the separate dictionary with the word
presentation of Carter–Rieger–Saito, with its precise generator and relation correspondences.

*Needs:* §§2.1–2.2, 3.1.

### 4.2 The movie theorem

Prove, for every compact oriented `F` and boundary data `E ⊂ ∂F × (0, 1)`:

- *(presentation)* every tangle cobordism in `(F × I) × [0, 1]` rel boundary between lifts of
  diagrams is equivalent to the realization of a diagram movie on `F` rel `E`;
- *(completeness)* two diagram movies have equivalent realizations if and only if they are
  related by a finite sequence of movie relations.

Route. Presentation: by §2.3 the cobordism is the realization of a Morse movie; by the path form of
§3.2 each path is a word of planar isotopies and Reidemeister events; and each Morse event, after
transport (§2.4) along a short path, has a band or disc whose projection is in the normal form of a
diagrammatic Morse event in a disc of `F`. Completeness: by §2.4 the Morse movies underlying the
two diagram movies are related by the Morse relations, and it remains to present each Morse
relation through generic projections. Prove: (a) a homotopy rel endpoints of paths of tangles in
`F × I` is, after generic perturbation, a two-parameter family whose projection has finitely many
codimension-two singular points, each over a disc of `F`, and the movies on the two sides of each
are related by one of the fifteen schemata without Morse events, a distant interchange, or a
planar-isotopy relation; (b) transport of a Morse event past a strand or crossing in its path is a
composite of the schemata involving one Morse event and distant interchanges; (c) the cancellation
relations of §2.4, after the transport of (b) shrinking the embedded disc `D` ∪ band to a
neighbourhood of an arc, project to Jacobsson's move 9 (a birth beside a strand followed by the
saddle joining the new circle to it) and its time reversal, up to planar-isotopy relations; (d) distant
interchange of Morse events projects to distant interchange. The local analysis behind (a) and (b)
is done once, in `ℝ² × ℝ × [0, 1]` over the unit disc, and transported
into the coordinate discs of `F`. Apply the common relative finite-jet, incidence, interpolation,
Sard and Baire floor of KhovanovHomology §8.4 to the two-parameter families of tangles and of
paths here; construct all movie-specific bad strata of the projection and of the time function
(the codimension-two coincidences of the Reidemeister strata of KhovanovHomology §8.6 with each
other, with Morse events and with critical points of the time function on the double-point set)
and verify the distinct-point, coincident-point and fixed-collar hypotheses. Prove compact-set
openness of the embedding and collar conditions, and use the relative extension of KhovanovHomology
§8.5 for the small perturbations, fixed on the collar of `∂F × I × [0, 1]` and on the end collars.
Prove the codimension estimates, the finite determinacy and the coordinate reductions for every
movie normal form; identify the normal forms of codimension two with the fifteen local schemata of
§4.1 and their variants, listing every oriented and time-reversed relation with its boundary
identification; and derive a finite event subdivision from those forms and compactness. The
one-parameter strata are those of §3.2. The global input is the homotopy relation on paths of
diffeomorphisms of `F`, which (a) produces from the two-parameter family of planar isotopies over
the complement of the singular points. For the "if" half of completeness, prove for each schema of
§4.1 and each variant that the realizations of its two sides are equivalent in
`(D² × I) × [0, 1]`, `D²` the closed unit disc of `ℝ²` (the isotopy of surfaces across the normal
form of codimension two identified with it above gives the diffeotopy, by isotopy extension);
transport the equivalence by the chart and extend it by the identity over the exterior, where the
two realizations agree. For the interchanges and the planar-isotopy relations it is the "if" half
of §2.4, applied to the underlying Morse movies.

The movie Euler count `#births − #saddles + #deaths` of any diagram movie presenting `Σ` is
`χ(Σ) − |E|/2`, by §2.3.

The unoriented form is not a separate theorem: the local schemata and the two-parameter analysis
never use an orientation of `Σ`, and the published movie theorem is stated for every closed
surface, with no orientability hypothesis and with unoriented diagrams (Carter–Saito 1993,
as restated in Graham, *Grid movies*, §1 and Theorem 1.7), as is Roseman's theorem (Roseman, §1 and §2, Theorem 1). The
oriented form follows by Convention 7.

*Needs:* §§2.3–2.4, 3.2, 4.1; KhovanovHomology §§8.4–8.6; GeometricTopology §§1.7, 3.1, 3.3.

**Checks.**
- *Loops of planar isotopies are not trivial.* On `F = T²`, let `K` be a knot diagram in a disc
  and `φ_t` the loop of translations of `T²` along a nonseparating curve `γ`, tapered to a
  stationary path near its ends. Its movie has no events and is induced by a closed path of
  diffeomorphisms.
  An arc in its realization joining a point of `K × {0}` to the same point of `K × {1}` maps to the
  class of `γ` in `π₁(T² × I × [0, 1]) = ℤ²` under a fixed identification of the two endpoints, and
  equivalence rel boundary keeps this class, so the realization is not the product `K × [0, 1]`.
  The planar-isotopy relations must therefore use homotopy of paths rel endpoints, not equality of
  endpoints.
- *Events stay off the collar.* For `F` the annulus and `E` two points over the outer boundary
  joined by an arc, a saddle between that arc and an essential circle is a legal event in the
  interior of `F`; the same saddle performed inside the collar is not, since there the surface is
  the product `E × [0, 1]`.

### 4.3 The Roseman form

For a tangle cobordism `Σ` in `(F × I) × [0, 1]`, let `π = p × id : (F × I) × [0, 1] → F × [0, 1]`.
Call `Σ` *diagrammatically generic* when `π|_Σ` is, away from the collar, a generic map of a
surface into a 3-manifold (an immersion with transverse double curves and triple points, except at
isolated branch points), and *movie generic* when moreover `t` is a Morse function on `Σ` and on
the double curves, with pairwise distinct critical values, distinct from the times of branch and
triple points. Construct the *broken surface diagram*: the image `π(Σ)` with the lower sheet
broken along each double curve (Carter–Saito, *Knotted surfaces and their diagrams*, Chapter 1).
Prove:

- every tangle cobordism is equivalent to a movie-generic one, and the slices of a movie-generic
  cobordism at non-critical times are diagrams, so that it is the realization of a diagram movie
  whose events are read off at the critical times;
- *(Roseman form)* broken surface diagrams of equivalent diagrammatically generic cobordisms are
  related by isotopies of `F × [0, 1]` fixing the collar of `∂F × [0, 1]` and the end collars, and
  by Roseman's seven moves (Roseman, *Reidemeister-type moves for surfaces in four-dimensional
  space*, Theorem 1, moves (a)–(g)), each in a ball of the interior of `F × (0, 1)`;
- the two forms agree: slicing a movie-generic cobordism by `t` sends each Roseman move, with each
  generic position of the time function, to a composite of movie relations of §4.1.

Roseman's Theorem 1 treats closed surfaces in `ℝ⁴`, orientable or not, with no boundary conditions;
the relative form here follows from the same localization as §4.2, since each move is defined by
finitely many jets over a ball, and Carter–Saito obtain the movie moves by slicing Roseman's moves
(*Reidemeister moves for surface isotopies and their interpretation as moves to movies*, main
theorem, restated as Graham, *Grid movies*, Theorem 1.7).

*Needs:* §§4.1–4.2; KhovanovHomology §§8.4–8.5.

### 4.4 Gluing and planar insertion

Let `F = F₁ ∪ F₂` be glued along arcs or circles of their boundaries (GeometricTopology §1.3), with
boundary data matching on the glued parts. Gluing along an arc creates corners at its two ends
(the Check of GeometricTopology §1.3); round them by TangentialBordism §2.1 in a collar of the
corner disjoint from `p(E)` and its collar, so that `F` satisfies Convention 5, and the result is
independent of the rounding as in §1.3. Prove that the gluing of §1.3, applied to
`F_i × I`, sends diagram movies on `F₁` and `F₂` to a diagram movie on `F`, that every movie
relation on either factor is a movie relation on `F`, and that gluing commutes with realization.
Two consequences are used downstream.

- *Canopolis of tangle cobordisms.* For discs, planar arc diagrams (a disc with holes, carrying a
  crossingless tangle) act on tangle diagrams in discs and on diagram movies, and the categories
  of tangle cobordisms in `D² × I × [0, 1]` with boundary data `B ⊂ ∂D² × {1/2}` form a canopolis
  in the sense of Foams §7.1 over the planar algebra of tangle diagrams, with signed boundary
  points in the oriented setting and unsigned ones in the unoriented setting, as Foams Layer 7
  does for its oriented and unoriented Bar-Natan instances: planar insertion and stacking
  commute. This is
  Bar-Natan's canopolis `Cob⁴` of four-dimensional cobordisms between tangle diagrams modulo
  isotopy (Bar-Natan, *Khovanov's homology for tangles and cobordisms*, §8.2).
- *Closures.* Gluing a disc with boundary data `E` into an annulus along an arc (and, more
  generally, into any `F`) gives functors from tangle cobordisms in a ball to cobordisms in
  `F × I × [0, 1]`; for the annulus this is the annular closure.

*Needs:* §§1.3, 4.1–4.2; GeometricTopology §1.3; TangentialBordism §2.1 (corner rounding);
Foams §7.1 (canopolis structures).

### 4.5 Specializations

Prove the following identifications of categories, each compatible with movies and their
relations.

- *Links in `ℝ³`.* In the oriented setting, for `F` a closed disc of radius `R` in `ℝ²`, `J` a
  compact interval and `E = ∅`, inclusion, after the affine rescaling `J ≅ I` of the depth,
  identifies the category of oriented cobordisms in `Cob(F × I, ∅)` with the oriented link
  cobordisms in `ℝ³ × [0, 1]` (KhovanovHomology §7.3) contained in `int(F × J) × [0, 1]`, and
  every link cobordism in `ℝ³ × [0, 1]` and every isotopy between two of them is contained in
  `int(F × J) × [0, 1]` for some such disc and interval (compactness, of the surfaces of the
  isotopy together). The identification keeps component labels and orientations, and sends a
  boundary link with its parametrization to its class up to reparametrization; morphism sets do
  not change, since equivalences fix a neighbourhood of the boundary pointwise. Construct the
  comparison of the movies of plane diagrams of KhovanovHomology §7.4 with diagram movies on `F`
  for every `R` with the disc of radius `R` containing the diagrams: planar isotopies, the three
  Reidemeister events and births, saddles and deaths in their changing discs go to the letters of
  §4.1, compatibly with source and target diagrams, composition, enlarging `R`, and realization
  (KhovanovHomology §7.4 against §4.1). Transport the movie relations of §4.1 on the disc, with
  the homotopy relation on inducing paths reduced as in the Check below (the inducing paths being
  paths of diffeomorphisms of the disc fixing its collar), to the movies of KhovanovHomology §7.4;
  §4.2 then becomes the presentation and completeness theorem for those
  movies and relations, which KhovanovHomology §7.5 states.
- *Tangles in a ball.* For `F = D²`, `Cob(D² × I, E)` is the category of tangle cobordisms in
  `B³ × [0, 1]` up to isotopy rel boundary: a corner smoothing `D² × I ≅ B³`, fixed near `E`,
  carries tangles in `D² × I` rel `E` to tangles in `B³` with endpoints on the equator. In the
  oriented setting, the theorem of §4.2 is then the movie theorem for tangle cobordisms used by Bar-Natan (§8.3, the
  movie moves of Types I–III) and by Ehrig–Tubbenhauer–Wedrich (§4.1, Definitions 4.1–4.2 and
  Proposition 4.3).
- *Links in thickened surfaces.* In the oriented setting, for `E = ∅`, §4.2 is the movie theorem
  for oriented link cobordisms in
  `F × [0, 1]²` (Queffelec–Wedrich, *Khovanov homology and categorification of skein modules*,
  Definition 4.1 and Lemma 4.2), with the planar-isotopy relations made explicit.

*Needs:* §§4.2, 4.4; KhovanovHomology §§7.1, 7.3–7.4.

**Checks.**
- For `F` a disc, the group of diffeomorphisms of `F` fixing its collar is contractible (Smale,
  *Diffeomorphisms of the 2-sphere*, Theorem B), so any two paths of diffeomorphisms of `F` fixing
  its collar with the same endpoint diffeomorphisms are homotopic rel endpoints and the homotopy
  relation of §4.1 reduces to equality of endpoint diffeomorphisms. On the torus it does not
  (§4.2, first Check): the loop of translations along a nonseparating curve is not homotopic to
  the constant loop. Equal endpoint diagrams are not enough, even on the disc: for `D` two
  crossing-free circles side by side, the loop of diagrams revolving them once about each other is
  induced by a path from the identity to the full twist `τ` about a curve enclosing both, every
  path with the same action ends in the component of `τ` in the stabilizer of `D`, and that
  stabilizer has the braid group `B₂ ≅ ℤ` as its group of components, with `τ = σ² ≠ 1`. So the
  homotopy relation does not identify this loop with the constant path, although the two
  realizations are equivalent (in `D² × I` the revolution is null-homotopic, one circle passing
  over the other) and §4.2 relates them through other movie relations.

## Downstream consumers

- The GlNLinkHomologyFunctoriality roadmap consumes §§3.1–3.2 and 4.1–4.5 for `F` a disc: its
  diagram movies are those of §4.1, its relations those of §4.1 in Bar-Natan's numbering, its
  geometric tangle cobordisms those of §4.5, and its canopolis structure that of §4.4.
- The AnnularKhovanovHomology roadmap consumes §§3.1–3.2 and 4.1–4.4 for arbitrary `F`: diagrams
  on surfaces, the Reidemeister theorem in `F × I`, and the movie theorem in `(F × I) × [0, 1]`
  relative to `∂F`, with the annular closure of §4.4.
- KhovanovHomology §7.5 states the case of §4.5's first bullet, the movie theorem for link
  cobordisms in `ℝ³ × [0, 1]`, for its projective functor, and KhovanovHomology §7.6 takes the
  movie normal forms of §4.2 for its movie-handle cell model. SurfacesInFourManifolds §7.1's
  corollary on link cobordisms in `S³ × [0, 1]` is the Euler-count half of §2.3 for `M = S³` and
  `E = ∅`; this roadmap consumes from that section its Morse-position statement and its Euler
  count, and builds the event-by-event description that §7.1 leaves downstream.
- Unoriented Bar-Natan theory, whose algebraic side is the Foams roadmap's unoriented Bar-Natan
  monoidal 2-category (its §4.2), consumes the unoriented form of §§4.1–4.2 on the subcategory of
  `Cob(F × I, E)` generated by orientable cobordisms, the domain of Foams §0.4, in which every
  non-orientable component has even crosscap number: a functor on it is defined on diagram movies
  and checked on the unoriented movie relations. Saddles along incoherent bands that produce a
  Möbius band, and the `ℝP²` of the §2.1 Check, lie outside that domain.

## Scope and ownership

This roadmap owns, in both the unoriented setting (with non-orientable surfaces) and the oriented
one: tangles in compact oriented 3-manifolds rel boundary points, their spaces and
paths (§1.1); tangle cobordisms in cornered products `M × [0, 1]`, with their neat embeddings,
equivalence rel boundary in the unoriented setting and isotopy extension rel boundary for
`∂M ≠ ∅`, their category, traces, gluing and insertion (§§1.2–1.3); Morse events, Morse movies,
their presentation and completeness theorems and the Euler count relative to the boundary
(Layer 2); diagrams on compact oriented surfaces rel boundary points and the relative
Reidemeister theorem in `F × I` (Layer 3); and the relative movie theorem in `(F × I) × [0, 1]`
in its movie and Roseman forms, with the fifteen Carter–Saito schemata in Jacobsson's numbering,
their dictionaries with Bar-Natan's numbering and with Carter–Rieger–Saito's word presentation, and
the two-parameter codimension analysis, finite determinacy and normal forms of movies, its gluing
and its specializations, the movie theorem for link cobordisms in `ℝ³ × [0, 1]` included (Layer 4).

Owned elsewhere and consumed: plane diagrams, their movies and the link-cobordism category of
`ℝ³ × [0, 1]`, the relative general-position floor, the relative ambient extension and the one-parameter
normal forms (KhovanovHomology §§1.5–1.6, 7.1, 7.3–7.4, 8.1–8.2, 8.4–8.6); Cerf's one-parameter
theory on cornered triads (CerfTheory Layers 1–2); neat surfaces, isotopy rel boundary and Morse
position in products `Y × [0, 1]` (SurfacesInFourManifolds Layers 1 and 5 and the Morse-position
statement and Euler count of §7.1); generic one-parameter families of diagrams with coupons
(DiagrammaticCoherence §1.3); collars, gluing, compact surfaces, diffeomorphism groups and isotopy
extension (GeometricTopology Layers 1 and 3); corner rounding (TangentialBordism §2.1); the
canopolis structure (Foams §7.1).

Outside this roadmap: link homology and its functoriality (KhovanovHomology,
GlNLinkHomologyFunctoriality, AnnularKhovanovHomology); surfaces in 4-manifolds that are not
products with an interval, banded unlink diagrams in Kirby diagrams and the classification of
knotted surfaces; framed, decorated or foam-valued surfaces (knotted foams and their movie moves);
immersed surfaces; and diagrammatic presentations of tangles in
3-manifolds that are not thickened surfaces, which Layer 2 treats without diagrams.

## Exact supplier contracts

### From Mathlib

- `Diffeomorph`, `ModelWithCorners`, `modelWithCornersEuclideanHalfSpace`, `EuclideanSpace`,
  `FundamentalGroupoid`.

### From Tau Ceti

- `TauCeti.Diffeotopy`, `TauCeti.Diffeotopy.final`, `TauCeti.SmoothIsotopy`,
  `TauCeti.SmoothIsotopic.smoothAmbientIsotopic`, for paths of tangles and isotopy extension.
- `TauCeti.OrientedPDCode`, `TauCeti.PDCode.toPermutationTriple`, for PD-codes of diagrams on
  surfaces.

### From TauCetiRoadmap.KhovanovHomology

[KhovanovHomology](../KhovanovHomology/README.md) §§1.5–1.6 (open models of tangle diagrams), §7.1
(collared link cobordisms), §7.3 (the affine chart), §7.4 (local events and movies of plane
diagrams, and their realization), §8.1 (plane realizations and the crossing convention), §8.2
(complement regions and orientation), §8.4 (relative general position), §8.5 (relative ambient
extension) and §8.6 (the relative labelled Reidemeister theorem and its normal forms). Used in
Layers 3 and 4. KhovanovHomology §7.5 consumes §4.5 in return, and KhovanovHomology §7.6 the movie
normal forms of §4.2; none of the sections listed here needs either.

### From TauCetiRoadmap.CerfTheory

The CerfTheory roadmap: §1.1 (excellent triad functions), §1.2 (relative triads with a frozen
region, density of excellent functions), §1.3
(cornered triads, stacking, side-by-side gluing), §2.2 (paths through a birth–death point, family
normal form), §2.4 (generic paths) and §2.5 (Cerf's one-parameter theorem, relative form).
Used in §§1.2, 2.3, 2.4.

### From TauCetiRoadmap.SurfacesInFourManifolds

The SurfacesInFourManifolds roadmap: Convention 5 (interval-first product orientation), §1.1
(products with an
interval), §1.2 (neat embeddings), §1.3 (compatible collars), §5.1 (isotopy and ambient isotopy rel
boundary), §5.2 (isotopy extension) and §7.1 (the dimension-free Morse-position statement for
compact neat submanifolds of `Y × [0, 1]`, and its Euler count). Used in Layers 1–2. §§1.2 and
5.1–5.2 are used as stated for `∂M = ∅` and oriented cobordisms; the cornered and unoriented cases
are this roadmap's own (§1.2).

### From TauCetiRoadmap.GeometricTopology

[GeometricTopology](../GeometricTopology/README.md) §1.1 (collars), §1.3 (gluing along the
boundary) with §1.3.1 (Morse functions on manifolds with boundary, elementary handle steps), §1.5
(tubular neighbourhoods), §1.7 (compact smooth surfaces), §3.1 (the topology of `Diff(M)`) and §3.3
(isotopy extension). Used throughout.

### From TauCetiRoadmap.TangentialBordism

[TangentialBordism](../TangentialBordism/README.md) §2.1 (corner rounding of products and of
gluings along part of a boundary, independent of choices up to a diffeomorphism fixed away from a
collar of the corner). Used in Convention 5, §§1.3 and 4.4.

### From TauCetiRoadmap.Foams

[Foams](../Foams/README.md) §7.1 (canopolis structures). Used in §4.4.

### From TauCetiRoadmap.DiagrammaticCoherence

[DiagrammaticCoherence](../DiagrammaticCoherence/README.md) §1.3 (jets and generic one-parameter
families relative to fixed germs). Used in §3.2.

### From TauCetiRoadmap.DifferentialGeometry

[DifferentialGeometry](../DifferentialGeometry/README.md) Layer 2 (orientations). Used in §1.2.

## References

- J. S. Carter, M. Saito,
  [Reidemeister moves for surface isotopies and their interpretation as moves to movies](https://doi.org/10.1142/S0218216593000167),
  J. Knot Theory Ramifications 2 (1993), 251–284: the movie moves, obtained by slicing Roseman's
  moves (restated as Theorem 1.7 of Graham below, for knotted surfaces, embeddings in `ℝ⁴` of an
  arbitrary closed surface).
- J. S. Carter, M. Saito, *Knotted surfaces and their diagrams*, Math. Surveys Monogr. 55, Amer.
  Math. Soc. (1998): Chapter 1 (broken surface diagrams), Chapter 2 (Roseman moves and movie
  moves).
- J. S. Carter, J. H. Rieger, M. Saito,
  [A combinatorial description of knotted surfaces and their isotopies](https://doi.org/10.1006/aima.1997.1618),
  Adv. Math. 127 (1997), 1–51: the word presentation of knotted surfaces and their isotopies
  (Theorems 3.5.4 and 3.5.5, as cited in Baez–Langford, *Higher-dimensional algebra IV:
  2-tangles*, Adv. Math. 180 (2003), 705–764, §3.3).
- M. Graham, [Grid movies](https://arxiv.org/abs/1303.1831), arXiv 1303.1831: §1 (knotted
  surfaces are embeddings in `ℝ⁴` of a possibly disconnected closed surface), Theorem 1.7 (the
  movie move theorem of Carter–Saito 1993).
- D. Roseman,
  [Reidemeister-type moves for surfaces in four-dimensional space](https://doi.org/10.4064/-42-1-347-380),
  in Knot theory (Warsaw, 1995), Banach Center Publ. 42 (1998), 347–380: §1 (closed manifolds,
  orientable or not), §2, Theorem 1 (the seven moves (a)–(g) for isotopies of a closed
  2-manifold in `ℝ⁴`).
- M. Jacobsson, [An invariant of link cobordisms from Khovanov homology](https://arxiv.org/abs/math/0206303),
  Algebr. Geom. Topol. 4 (2004), 1211–1251: §3.2 (the numbered movie moves; move 9 is the
  cancellation of a birth against a saddle).
- D. Bar-Natan, [Khovanov's homology for tangles and cobordisms](https://arxiv.org/abs/math/0410495),
  Geom. Topol. 9 (2005), 1443–1499: Definition 6.2 (the degree `χ(C) − |B|/2`), §8.2 (the
  canopolis `Cob⁴` of tangle cobordisms in `D × (−ε, ε) × [0, 1]`), §8.3 (the movie moves MM1–MM15,
  Types I–III).
- H. Queffelec, P. Wedrich,
  [Khovanov homology and categorification of skein modules](https://arxiv.org/abs/1806.03416),
  Quantum Topol. 12 (2021) (locators to arXiv v1): Definition 4.1 and Lemma 4.2 (movies of link cobordisms in
  `Σ × [0, 1]²` and movie moves supported over discs).
- M. Ehrig, D. Tubbenhauer, P. Wedrich,
  [Functoriality of colored link homologies](https://arxiv.org/abs/1703.06691),
  Proc. Lond. Math. Soc. 117 (2018), 996–1040 (locators to arXiv v2): §4.1, Definitions 4.1–4.2 and Proposition 4.3 (the canopolis
  of tangle diagrams and movies, and its movie moves).
- M. Hughes, S. Kim, M. Miller,
  [Isotopies of surfaces in 4-manifolds via banded unlink diagrams](https://arxiv.org/abs/1804.09169),
  Geom. Topol. 24 (2020), 1519–1569: §4, Theorems 4.1 and 4.3, and the proof of Theorem 4.3 through generic surfaces and
  their isotopies (Lemmas 4.9–4.14).
- S. Smale, Diffeomorphisms of the 2-sphere, Proc. Amer. Math. Soc. 10 (1959), 621–626:
  Theorem B and Theorem 4 (diffeomorphisms of the disc equal to the identity near the boundary
  form a contractible space).
- F. J. Swenton, On a calculus for 2-knots and surfaces in 4-space, J. Knot Theory Ramifications
  10 (2001), 1133–1141.
- C. Kearton, V. Kurlin, All 2-dimensional links in 4-space live inside a universal 3-dimensional
  polyhedron, Algebr. Geom. Topol. 8 (2008), 1223–1247.
