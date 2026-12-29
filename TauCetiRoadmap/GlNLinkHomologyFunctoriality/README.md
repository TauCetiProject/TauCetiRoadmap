# Roadmap: functoriality of colored gl(N) link homology

**Summary.** Khovanov homology is functorial under link cobordisms only up to an overall sign:
a smooth oriented surface `Σ ⊂ ℝ³ × [0, 1]` between two links induces a map of Khovanov
homologies which is well defined up to `±1`. Building link homology from gl(N) webs and foams
instead of plane curves and surfaces removes the sign, at every rank and for every coloring of the
components by fundamental representations. This roadmap proves that colored gl(N) link homology,
for every `N ≥ 2` and with the equivariant coefficients `Λ_N = ℤ[e₁, …, e_N]` of the Foams
roadmap, is an honest functor: first on colored tangles and tangle cobordisms in a ball, then on
colored links and link cobordisms in `ℝ³ × [0, 1]`, and, for links whose components are all
labelled `1`, on links in `S³` and cobordisms in `S³ × [0, 1]`.

The colored tangle diagrams, the complexes over the foam disk categories, the crossing and tangle
complexes, the Reidemeister equivalences and the idempotent colorings of split specializations are
those of the EquivariantGlNLinkHomology roadmap. This roadmap refines them to a strict DG planar
structure, fixes the scalars of the Reidemeister equivalences, proves functoriality following
Ehrig–Tubbenhauer–Wedrich (functoriality up to scalars by a rank-one argument, then the scalars
computed on simple resolutions of a split specialization) and Morrison–Walker–Wedrich (the
sweep-around move), and derives from the cobordism maps the concordance properties of the
filtration invariants of EquivariantGlNLinkHomology. The headline theorems are these.

- *Strict planar structure.* For every `N ≥ 1`, complexes over Foams' rank-`N` disk categories
  form a DG canopolis: each planar diagram acts by a DG multifunctor, a multilinear map of Hom
  complexes, with units, substitution of diagrams and the Koszul interchange law holding as
  equalities; only relabelling of inputs is a specified isomorphism. Reidemeister and movie
  relations hold up to homotopy.
- *Normalized Reidemeister equivalences.* Each Reidemeister equivalence between colored tangle
  complexes has a specified representative over `Λ_N`, the one acting on simple resolutions by a
  specified invertible colored foam (Ehrig–Tubbenhauer–Wedrich, Lemmas 3.18, 3.19 and 3.22).
- *Functoriality in `ℝ³`.* Assigning foams to births, deaths and saddles of any label and the
  normalized equivalences to Reidemeister moves defines a functor from colored tangle diagrams and
  movies, modulo the colored Carter–Saito movie moves, to the bounded homotopy category of the
  foam disk categories over `Λ_N`, compatible with planar gluing (Ehrig–Tubbenhauer–Wedrich,
  Theorem 4.5, and Remark 4.21 over `ℤ`). With the movie theorem of the KnottedSurfaceMovies roadmap
  this is a functor on colored tangle cobordisms in `D² × [0, 1] × [0, 1]` and on colored links in
  `ℝ³` and link cobordisms in `ℝ³ × [0, 1]` up to isotopy rel boundary, to `R`-modules for every ring
  map `Λ_N → R`, with no sign ambiguity. When `R` is graded and `Λ_N → R` homogeneous, the map of
  `Σ` has bidegree `(0, Σ_a a(N − a)χ(Σ_a))`, `Σ_a` the union of the `a`-labelled components; for
  `1`-labelled cobordisms this is `(0, (N − 1)χ(Σ))`.
- *Links in `S³`.* For every `N ≥ 2`, the sweep-around cobordism of a `1`-labelled link induces the
  identity (Morrison–Walker–Wedrich, Theorem 1.1). Hence gl(N) homology of `1`-labelled links is
  a functor on links in oriented 3-manifolds diffeomorphic to `S³` and link cobordisms in oriented
  4-manifolds diffeomorphic to `S³ × [0, 1]`, up to isotopy rel boundary.
- *Rank two.* At `N = 2` the gl(2) homology at `e₁ = e₂ = 0` is isomorphic to ordinary Khovanov
  homology, and the isomorphisms carry the gl(2) cobordism maps to Khovanov's up to sign: the gl(2)
  theory fixes the sign of Khovanov's projective functor. The family specializing `e₁ ↦ 0`,
  `e₂ ↦ −T` has circle algebra `R[T][X]/(X² − T)`, Khovanov's theory at `T = 0` and Lee's at `T = 1`;
  the standard closed surface of odd genus `g` gives `2^g T^((g−1)/2)` and that of even genus `0`.
  Viewing the projection plane from behind is a strict DG involution of the gl(2) planar structure,
  matching the tangle complexes and the movie functor up to explicit sign isomorphisms.
- *Concordance invariants.* For a knot `K` and `P ∈ ℂ[x]` of degree `N ≥ 2` with simple roots, the
  filtration degrees `j_r(K)` of EquivariantGlNLinkHomology satisfy
  `|j_r(K₀) − j_r(K₁)| ≤ 2(N − 1)g` whenever `K₀` and `K₁` cobound a connected genus-`g` surface
  in `S³ × [0, 1]`. For `P = xᴺ − 1` they are the degrees of the unknot shifted by
  `(N − 1)·s_N(K)`, and `s_N` is a homomorphism from the smooth concordance group to
  `(2/(N − 1))ℤ` with `|s_N(K)| ≤ 2g_s(K)`, equal to `2g_s(K)` on knots with a positive diagram
  (Lobb), which gives the Milnor conjecture for every `N`; `s_2` is Rasmussen's `s`. The reduced
  invariants `s̃_{P,α}` and `−2` times the right derivative at `0` of Lewark–Lobb's `ℷ_N(K)` are
  slice-torus invariants (Lewark–Lobb), and Wu's colored invariants satisfy
  `|s_P^{(m)}(K)| ≤ 2m(N − m)g_s(K)`.

The [Foams](../Foams/README.md) roadmap supplies the gl(N) foam monoidal 2-category, its circle
algebras, its disk categories (canopolis) and its Bar-Natan categories; this roadmap is the
link-homology functoriality component of the four-roadmap programme for type A functoriality
described there. The EquivariantGlNLinkHomology roadmap supplies the
universal ring and its specializations, the complexes over the foam disk categories with Gaussian
elimination and homology functors, colored tangle diagrams, the colored complexes, their
invariance, the split specializations and the filtration invariants of knots. The
[KhovanovHomology](../KhovanovHomology/README.md) roadmap supplies the tangle diagram carriers,
the ordinary Khovanov complexes and the category of collared link cobordisms, and the
KnottedSurfaceMovies roadmap the movie presentation and completeness
theorems for tangle cobordisms in a ball and their canopolis structure.
[DiagrammaticCoherence](../DiagrammaticCoherence/README.md) supplies geometric tangles and the
pinned crossing convention, and [GeometricTopology](../GeometricTopology/README.md) collars,
tubular neighbourhoods, isotopy extension, braid closures and the Wirtinger presentation. The
SkeinLasagnaModules roadmap consumes the functor in `S³`, and the AnnularKhovanovHomology roadmap
the complexes, Gaussian elimination and the view from behind, and the EquivariantKhovanovHomology
roadmap the Bar-Natan–foam equivalence and the comparison `s_2 = s`. The rank-two `T`-family is the
sign-fixed gl(2) form of the graded Lee theory `F[t]`, `h = 0`, of the EquivariantKhovanovHomology
roadmap, which owns Lee's theorem on Khovanov's cube and Rasmussen's invariant over every field.

Layer 0 fixes the coefficients and the gl(N) foam input; Layer 1 refines the complexes over the
foam disk categories of EquivariantGlNLinkHomology to a strict DG canopolis. Layer 2 takes colored
tangle diagrams and their complexes from EquivariantGlNLinkHomology, Layer 3 takes the
Reidemeister equivalences, and Layer 4 uses simple resolutions of a split specialization to
normalize them. Layer 5 is the movie functor and the computation of its scalars, Layer 6 its
geometric form for tangles and links in `ℝ³`, and Layer 8 the passage from `ℝ³` to `S³`. Layer 7
is the rank-two layer, and Layer 9 the concordance invariants.

## How to read the build

Layers 0 and 1 are algebraic and depend only on Foams, DGAInfinity's DG vocabulary,
EquivariantGlNLinkHomology Layer 1, Mathlib and Tau Ceti; §1.2 fixes exactly which equalities are
strict, and every later layer uses only those. Layers 2 and 3 consume EquivariantGlNLinkHomology
Layers 2 and 3 and transport them into the DG canopolis of Layer 1. Layers 4 and 5 are the core: the simple resolutions that fix the normalization of the
Reidemeister equivalences, and the movie functor following Bar-Natan's strategy (functoriality up
to a scalar, by a rank-one argument) and Ehrig–Tubbenhauer–Wedrich's (computing the scalar in a
split specialization), which at `N = 2` is Blanchet's. Layer 5 is entirely combinatorial: its source
is a category of diagram movies modulo the movie moves. Layer 6 is the only place where geometric
surfaces enter Layers 0–7: it applies the movie presentation theorems to obtain functors on tangle
cobordisms in `D² × [0, 1] × [0, 1]` and link cobordisms in `ℝ³ × [0, 1]`. Layer 8 needs Layer 6 and
not Layer 7: it proves the sweep-around move by a chain-level argument on almost braid closures and
then extends the functor to abstract 3-balls and 3-spheres. Layer 7 needs Layers 1–6 and, for the
`S³` clause of §7.4, Layer 8; its chain-level comparison (§7.2) needs only §§2.2 and 7.1. Layer 9
needs Layers 6–8 and EquivariantGlNLinkHomology Layers 4–7. Each subsection's *Needs:* line lists
its inputs.

## Conventions

| Item | Convention |
| --- | --- |
| Rank and labels | gl(N) with `N ≥ 2` in Layer 0 and from Layer 2 on (Layer 1 at every `N ≥ 1`). Tangle components are labelled in `{1, …, N}`; webs use labels `0, …, N`, with `0`-labelled edges erased (Foams §2.2) and webs or foams carrying a label above `N` zero (Foams §2.3, §4.1). Layer 7 has `N = 2` and labels `1`, `2` |
| Normalization | Foams' unit `σ = 1`, the normalization of Ehrig–Tubbenhauer–Wedrich |
| Equivariant ring | `Λ_N = ℤ[e₁, …, e_N]`, `e_i` of foam degree `2i` (Foams' `Λ_N`) |
| Coefficients | A commutative ring `R` with a ring map `φ : Λ_N → R`, equivalently the monic polynomial `φ(P_N)` of degree `N` (EquivariantGlNLinkHomology §1.1, Conventions 4). The split specialization `sp_Σ` of §0.1 computes scalars |
| Circle algebras | An `a`-labelled circle has state module `A_(a,N){−a(N − a)}` (Foams §2.11); `A_(1,N) = Λ_N[x]/(P_N(x))`, `P_N(x) = Σᵢ (−1)ⁱ eᵢ xᴺ⁻ⁱ`, with trace `ε(xᴺ⁻¹) = 1` and `ε(xⁱ) = 0` for `i < N − 1` (EquivariantGlNLinkHomology, Conventions 3) |
| Foam degree | Foams' internal degree `d`: a dot (the decoration `x`) has degree `2`, `e_i` degree `2i`; an `a`-labelled cup or cap has degree `−a(N − a)` and an `a`-labelled saddle degree `a(N − a)` (Ehrig–Tubbenhauer–Wedrich, Definition 2.12); Foams' shift `(M{a})_d = M_(d−a)` |
| Quantum degree | `j := −d`. Thus `x` has quantum degree `−2` and `e_i` quantum degree `−2i`, as in EquivariantGlNLinkHomology, Conventions 2; at `N = 2` the unknot has homology in quantum degrees `±1`, with `1` in degree `+1`, as in KhovanovHomology. The quantum shift `⟨k⟩` of KhovanovHomology (raising quantum degrees by `k`) is Foams' `{−k}` |
| Complexes | Cochain complexes, shape `ComplexShape.up ℤ`, differential of cochain degree `+1` (EquivariantGlNLinkHomology, Conventions 6) |
| Koszul signs | On a tensor product or a planar insertion with ordered inputs, `d(a ⊗ b) = da ⊗ b + (−1)^|a| a ⊗ db`, the sign of Mathlib's total complex and of KhovanovHomology §3.6. Ehrig–Tubbenhauer–Wedrich (Convention 3.1) use `(−1)^|b| da ⊗ b + a ⊗ db`; the two are identified by `a ⊗ b ↦ (−1)^(|a||b|) a ⊗ b` (EquivariantGlNLinkHomology, Conventions 6) |
| Reordering | The isomorphism `A ⊗ B ≅ B ⊗ A` is `(−1)^(ab)` times the swap on `Aᵃ ⊗ Bᵇ`; the swap of foam objects is unsigned (EquivariantGlNLinkHomology, Conventions 6) |
| Crossings | The positive crossing is the one of DiagrammaticCoherence §1.4, with sign `TauCeti.OrientedPDCode.crossingSign` `+1` on PD-codes. Crossing complexes and their shifts are those of EquivariantGlNLinkHomology §2.2 (Ehrig–Tubbenhauer–Wedrich, Definition 3.3, with the sign of the quantum shift `x` of their (3-2) corrected as there): at a positive crossing of two `1`-labelled strands the oriented smoothing sits in cochain degree `0` and the merge–split web in degree `1`, at a negative one in degrees `0` and `−1`, and the first Reidemeister curls are equivalent to the strand with no shift |
| Composition | `f ≫ g` is first `f`, then `g`, for morphisms, chain maps and movies; in prose `g ∘ f := f ≫ g` |
| Cobordisms | Smooth oriented compact surfaces, collared at the ends, each component carrying a label in `{1, …, N}`; boundary orientation outward normal first, `∂Σ = −L₀ ⊔ L₁`; slices are read as `(time, link)` (KhovanovHomology, Conventions) |
| Bidegrees | Over `Λ_N`, and over `R` when `R` is graded and `φ` homogeneous (§1.4): homology in cochain degree `i` and quantum degree `j`; a cobordism map has bidegree `(0, Σ_a a(N − a)χ(Σ_a))`, equivalently foam degree `−Σ_a a(N − a)χ(Σ_a)` |
| Points at infinity | `S³ ⊂ ℝ⁴` is the unit sphere, with point at infinity `(0, 0, 0, 1)` and the affine chart of KhovanovHomology §7.3 |

- Framings are not part of the data. With the normalization of the crossing shifts above, the
  complexes are invariant under every first Reidemeister move, so the theory is an invariant of
  oriented colored links and the framed variants used elsewhere differ from it only by a
  framing-dependent shift that this roadmap does not use.
- `KhR_N(D; φ)` is the colored gl(N) homology of EquivariantGlNLinkHomology §2.3, the homology
  functor of §1.4 here applied to the tangle complex of a closed diagram; at `N = 2`,
  `Kh_gl2(D; R) := KhR_2(D; φ)`.
- Names without a library prefix in backticks are declared in `Suggested.lean`, in the namespace
  `TauCetiRoadmap.GlNLinkHomologyFunctoriality`. Every other target is described in prose.
- Suggested homes: `TauCeti/KnotTheory/GlN/` for the complexes and functors,
  `TauCeti/CategoryTheory/` for the general complex results,
  `TauCeti/Algebra/Homology/Contraction/` for Gaussian elimination, and
  `TauCeti/Geometry/` for the diffeomorphism results of Layer 8.

## Layer 0: coefficients and the gl(N) foam input

### 0.1 The equivariant ring and the split specialization

Take `Λ_N` to be Foams' equivariant ring with its weighted grading, and its specializations
`φ : Λ_N → R` as in EquivariantGlNLinkHomology §1.1 (ring maps `Λ_N → R` are monic polynomials of
degree `N` over `R`). Fix once and for all an ordered `N`-tuple `Σ = (λ₁, …, λ_N)` of distinct
integers, with `(λ₁, λ₂) = (1, −1)` when `N = 2`, and let `Δ_Σ = ∏_(i<j) (λᵢ − λⱼ)`. The *split
specialization* is `sp_Σ : Λ_N → ℤ[1/Δ_Σ]`, `eᵢ ↦ eᵢ(λ₁, …, λ_N)`, the specialization of
`P_Σ = ∏ᵢ (x − λᵢ)`, which is split separable over `ℤ[1/Δ_Σ]` in the sense of
EquivariantGlNLinkHomology, Conventions 5. The specialization is not homogeneous and its targets
are ungraded. Ehrig–Tubbenhauer–Wedrich use distinct complex numbers and note that `ℚ` suffices
for rational roots (the remark following the statement of their Lemma 2.28); every computation
below needs only that the
differences of roots are units, and `ℤ[1/Δ_Σ] → ℚ` is injective. Layers 4 and 5 use this
specialization and the order of `Σ`.

*Needs:* EquivariantGlNLinkHomology §1.1, Conventions 4–5; Foams §0 (the ring `Λ_N` and its
grading); Mathlib `MvPolynomial.eval₂Hom`, `MvPolynomial.esymm`, `Localization.Away`.

**Checks.**
- At `N = 2`, `sp_Σ` is `e₁ ↦ 0`, `e₂ ↦ −1` over `ℤ[1/2]`, and the circle polynomial becomes
  `x² − 1 = (x − 1)(x + 1)`. The difference of the roots is `2`, so `2` must be inverted.
- At `N = 3` with `Σ = (0, 1, −1)`, `Δ_Σ = (0 − 1)(0 + 1)(1 + 1) = −2`, and `P_Σ = x³ − x`.

### 0.2 The circle algebras and closed surfaces

Instantiate the circle algebras of Foams §2.11 at `σ = 1`: the `a`-labelled circle has state module
`A_(a,N){−a(N − a)}`; `A_(1,N) = Λ_N[x]/(P_N)` with basis `1, x, …, xᴺ⁻¹` and trace `ε(xᴺ⁻¹) = 1`,
`ε(xⁱ) = 0` for `i < N − 1`; the opening, closing and saddle foams act by its unit, trace,
multiplication and comultiplication. Here `N ≥ 2` (Conventions). By Foams §1.3 a closed connected `1`-labelled surface of genus
`g` evaluates to `ε(hᵍ(1))` for the handle operator `h = m ∘ Δ`. Since `A_(1,N)` is free of rank `N`
with a perfect trace pairing, `ε(h(1)) = Σᵢ ε(bᵢ bᵢ^∨) = N` for dual bases `(bᵢ)`, `(bᵢ^∨)`: the
torus evaluates to `N` and the sphere to `ε(1) = 0`. The rank-two values are in §7.4.

*Needs:* §0.1; Foams §§0.8, 1.1, 1.3, 2.11; EquivariantGlNLinkHomology Conventions 3.

**Checks.**
- The torus value `N` has foam degree `0 = −(N − 1)χ(T²)`; the sphere value `0` is forced by degree,
  since it has foam degree `−2(N − 1) < 0` and `Λ_N` vanishes in negative degrees. At `N = 1`,
  outside this layer, `ε(1) = ε(xᴺ⁻¹) = 1` and the sphere has degree `0` and value `1`.

### 0.3 The gl(N) foam categories and local relations

Instantiate Foams at `σ = 1`: the gl(N) foam monoidal 2-category `NFoam` of Foams §4.1 with
nonnegative labels, its progressive sub-2-category (§4.3), spatial duality (§5.1) and the disk
categories `Can(b)` with planar insertion (§§7.1–7.3), over `Λ_N` and over every specialization
`φ : Λ_N → R`. Boundary profiles `b` have labels in `{1, …, N}`. Derive from Foams §§2.6–2.7 and §4.1
the following relations, as identities in `Can(b)` for every planar exterior, with their degrees:

1. neck cutting on an `a`-labelled tube and the sphere relations (Ehrig–Tubbenhauer–Wedrich,
   Lemma 2.18, with the sign `(−1)^(a(a−1)/2)`); for `a = 1` the identity tube is the sum over `i`
   of the cut tubes decorated by `bᵢ^∨` on one side and `bᵢ` on the other, for the basis
   `bᵢ = xⁱ` of `A_(1,N)` and its trace-dual basis, and a `1`-labelled sphere with `k` dots
   evaluates to the complete homogeneous symmetric polynomial `h_(k−N+1)(X₁, …, X_N)` (`0` for
   `k < N − 1`, `1` for `k = N − 1`);
2. dot migration across a seam (their (2-13));
3. digon removal and the relations of Queffelec–Rose (their Proposition 2.20 and relations (2-11),
   (2-14), Examples 2.21–2.22);
4. delooping: an `a`-labelled circle in any web is isomorphic to the web without it, tensored with
   the graded free `Λ_N`-module `A_(a,N){−a(N − a)}`, by explicit cup and cap foams decorated by
   Schur polynomials and their duals; a `1`-labelled circle gives the shifts `{N − 1}, {N − 3}, …,
   {1 − N}`.

Prove them from Foams' evaluation, not by imposing them. These are the relations used by the
rank-one argument of §5.3 and by the sweep-around argument of §8.2.

*Needs:* §§0.1–0.2; Foams §§2.6–2.8, 4.1, 4.3, 5.1, 7.1–7.3.

**Checks.**
- At `N = 2`: a `1`-labelled sphere with `k` dots evaluates to `0, 1, e₁, e₁² − e₂` for
  `k = 0, 1, 2, 3`, an undecorated `2`-labelled sphere to `−1`, and neck cutting reads
  `a = ε(a(x − e₁))·1 + ε(a)·x` for `a ∈ A_(1,2)`. With the dual basis `{x, 1}` instead, the formula
  `ε(ax)·1 + ε(a)·x` sends `x` to `e₁ + x`, since `ε(x²) = ε(e₁x − e₂) = e₁`; it is correct only
  after `e₁ ↦ 0`.
- Delooping the `1`-labelled unknot web gives `∅{N − 1} ⊕ ⋯ ⊕ ∅{1 − N}`, of graded rank the quantum
  integer `[N]`, matching `A_(1,N){−(N − 1)}`.

## Layer 1: complexes over the foam disk categories

Every construction of this layer uses only Foams' disk categories, planar insertion, the
coefficient ring and the complexes of EquivariantGlNLinkHomology §1.5. It is stated and proved for
Foams' rank-`N` instance for every `N ≥ 1`, with `Λ_N` and specializations `φ : Λ_N → R`.
EquivariantGlNLinkHomology §1.5 works with Mathlib's cochain complexes, where planar insertion is
an iterated total complex and its laws hold up to reindexing isomorphisms; this layer builds a DG
model in which they hold as equalities, which Layers 5, 7 and 8 use.

### 1.1 Shifted additive envelopes and their canopolis

For each profile `b`, `Can(b)⁰` is the degree-zero category of formal shifts of webs and `Mat(b)`
its finite additive envelope, Mathlib's `CategoryTheory.Mat_`, with planar insertion extended
multilinearly, its canopolis laws, the scalar-change functors `Mat(b)_Λ_N → Mat(b)_R` and the
idempotent completion `CategoryTheory.Idempotents.Karoubi` of `Mat(b)_R` with the extended
insertion, all as constructed in EquivariantGlNLinkHomology §1.5. Layer 4 here uses the Karoubi
completion for split specializations.

*Needs:* EquivariantGlNLinkHomology §1.5; Foams §§4.1, 7.1–7.3 and Layer 3; Mathlib
`CategoryTheory.Mat_`, `CategoryTheory.Idempotents.Karoubi`.

### 1.2 The dg canopolis of complexes

This section makes planar composition of complexes strict at the level of Hom complexes. Let
`𝒜(b)` be `Can(b)⁰` (§1.1) regarded as a DG category (Tau Ceti `TauCeti.DGCategory`) whose Hom
complexes are concentrated in cochain degree `0` with zero differential. Let `Kom(b)` be the full DG
subcategory of twisted objects (in the sense of Bondal–Kapranov) of the additive closure of the
shift closure,
`TauCeti.DGTwistedObject` over `TauCeti.DGAdditiveClosure (TauCeti.DGShiftClosure 𝒜(b))`, on the
objects whose index type is `Fin n` for some `n`. Concretely, an object is a finite ordered list of
shifted webs `W₁{s₁}[r₁], …, W_n{s_n}[r_n]` (each `Wᵢ{sᵢ}` an object of `Can(b)⁰`, placed in
cochain degree `−rᵢ`) with a twisting matrix `δ` of degree one; since `𝒜(b)` has no morphisms of
nonzero degree, `δ` only has entries from cochain degree `p` to `p + 1`, every twisted object is
one-sided (`TauCeti.DGTwistedObject.IsOneSided`), and `Kom(b)` is a model of the bounded cochain
complexes in `Mat(b)` with summands listed in a chosen order. Its Hom complex `Hom(C, D)` is the
complex of matrices with the twisted differential `D f = d f + δ_D ∘ f − (−1)^|f| f ∘ δ_C` (Keller's
order), and `K(b)` is its homotopy category `TauCeti.DGHomotopyCategory`. Construct the DG functor
from `Kom(b)` to bounded cochain complexes in `Mat(b)` that sums the entries of each cochain degree,
prove that it is an isomorphism on Hom complexes and essentially surjective, and deduce that `K(b)`
is equivalent to Mathlib's `HomotopyCategory` of bounded complexes in `Mat(b)` (DGAInfinity §§1.2,
5.2, 5.4 for the vocabulary).

For a planar operation `𝒟` with inputs `b₁, …, b_k` and output `b` (Foams §7.2), define the DG
multifunctor `𝒟_* : Kom(b₁) × ⋯ × Kom(b_k) → Kom(b)`:

- on objects, `𝒟_*(C₁, …, C_k)` is the list of insertions `𝒟(W_(1,j₁), …, W_(k,j_k))`, with
  quantum shifts and cochain shifts added, indexed by `(j₁, …, j_k)` in lexicographic order, and
  twisting matrix `Σᵢ 𝒟_*(1, …, δ_Cᵢ, …, 1)`;
- on morphisms, for each tuple of objects, a multilinear map of complexes
  `Hom(C₁, D₁) ⊗ ⋯ ⊗ Hom(C_k, D_k) → Hom(𝒟_*(C), 𝒟_*(D))`, `f₁ ⊗ ⋯ ⊗ f_k ↦ 𝒟_*(f₁, …, f_k)`, of
  degree `|f₁| + ⋯ + |f_k|`, defined on entries by the insertion of Foams §7.2 and the Koszul rule of
  the conventions: `𝒟_*(f₁, …, f_k)` acts on the entry `x₁ ⊗ ⋯ ⊗ x_k` with the sign
  `(−1)^(Σ_(p<q) |f_q| |x_p|)`.

Equivalently `𝒟_*` is a DG functor out of the tensor product of DG categories
`TauCeti.tensorEnrichedCategory`. Prove the following as equalities, not merely up to homotopy or
isomorphism.

1. *Chain maps.* `d(𝒟_*(f₁, …, f_k)) = Σᵢ (−1)^(|f₁| + ⋯ + |f_(i−1)|) 𝒟_*(f₁, …, d fᵢ, …, f_k)`, so
   the map on Hom complexes is a chain map for the Koszul-signed tensor product; in particular the
   twisting matrix of `𝒟_*(C)` satisfies the Maurer–Cartan equation.
2. *Units.* `𝒟_*(1, …, 1) = 1`.
3. *Interchange.* In Keller's order,
   `𝒟_*(f₁, …, f_k) ∘ 𝒟_*(g₁, …, g_k) = (−1)^(Σ_(p<q) |f_q| |g_p|) 𝒟_*(f₁ ∘ g₁, …, f_k ∘ g_k)`; for
   `k = 2` this is `(f ⊗ f') ∘ (g ⊗ g') = (−1)^(|f'||g|) (f ∘ g) ⊗ (f' ∘ g')`, the sign of
   `TauCeti.dgComp_dgTensorHom`.
4. *Substitution and identity operations.* For the identity operation `1_b`, `(1_b)_* = id`. For
   `ℰ` substituted into the `i`-th input of `𝒟`, `(𝒟 ∘ᵢ ℰ)_* = 𝒟_* ∘ᵢ ℰ_*` on objects and on Hom
   complexes. This holds on the nose because Foams §7.2 proves the substitution and unit laws as
   equalities of operations and of insertion functors, shifts add associatively, lexicographic order
   on `(j₁, …, j_(i−1), (m₁, …, m_l), j_(i+1), …)` is lexicographic order on the flattened tuple,
   and the Koszul exponent of the substituted operation is the sum of those of the two stages. In
   Lean the index types agree only after the cast along `n₁(n₂n₃) = (n₁n₂)n₃`; the statement is the
   equality after that cast.
5. *Boundary transport and scalar change.* Insertion commutes on the nose with Foams' boundary
   transport (moving the marked points) and with the scalar-change functors of §1.1.

Relabelling the inputs of `𝒟` by a permutation `σ` is not an equality: the lexicographic order
changes. Construct the relabelling isomorphism
`𝒟_*(C₁, …, C_k) ≅ (𝒟σ)_*(C_σ(1), …, C_σ(k))`, the permutation matrix of summands with the sign
`(−1)^(Σ |x_p||x_q|)` over the pairs `p < q` that `σ` inverts (the reordering sign of the
conventions), and prove that it is a closed degree-zero isomorphism, that it is a DG natural
transformation in the graded sense (it commutes with `𝒟_*(f₁, …, f_k)` up to the sign
`(−1)^(Σ |f_p||f_q|)` over the same pairs), and that it satisfies the cocycle and substitution laws
strictly. These are the only comparison isomorphisms in the structure.

Consequences, all strict: a closed degree-zero morphism in one input gives a closed degree-zero
morphism of the output; inserting a homotopy `h` in input `i` together with closed morphisms in the
other inputs gives a homotopy, with the sign `(−1)^(|f₁| + ⋯ + |f_(i−1)|)`; a closed degree-zero
morphism `f : ⟦E⟧ → ⟦E'⟧` between complexes of exterior diagrams gives a DG natural transformation
`𝒟_*(f, −) : 𝒟_*(⟦E⟧, −) → 𝒟_*(⟦E'⟧, −)` (`TauCeti.DGNatTrans`). Passing to `H⁰`
(`CategoryTheory.EnrichedFunctor.mapDGHomotopyCategory`) gives the homotopy canopolis on `K(b)`,
with the same equalities. Prove compatibility with the Karoubi envelope of §1.1 by the same
construction over its additive closure.

The following hold only up to homotopy, and nothing in this roadmap requires more:

- the Reidemeister equivalences of Layer 3 are homotopy equivalences; the relations among their
  composites hold up to homotopies that are not specified;
- the movie functor of Layer 5 is defined on `K(b)`, and the movie moves hold in `K(b)` by the
  rank-one argument of §5.3, which supplies no homotopy;
- moving an exterior strand across an input disk of a tangle diagram with inputs is not a planar
  equivalence; for a fixed tangle in the input the comparison is a composite of Reidemeister maps
  through that tangle, natural in the input only in `K(b)` (§5.2), not a DG natural transformation.

Construct the comparison with Ehrig–Tubbenhauer–Wedrich's sign convention by the isomorphism of
the conventions, with the totalized planar insertion of EquivariantGlNLinkHomology §1.5 (the
iterated total complexes of Mathlib, `HomologicalComplex₂.total`) through the reindexing
isomorphisms, and with the planar insertion of formal complexes of KhovanovHomology §3.6, whose
totalization sign is the same.

*Needs:* §1.1; EquivariantGlNLinkHomology §1.5; Foams §7.2; DGAInfinity §§1.2, 5.2, 5.4; Tau Ceti `TauCeti.DGCategory`,
`TauCeti.DGShiftClosure`, `TauCeti.DGAdditiveClosure`, `TauCeti.DGTwistedObject`,
`TauCeti.DGTwistedObject.IsOneSided`, `TauCeti.tensorEnrichedCategory`,
`TauCeti.dgComp_dgTensorHom`, `TauCeti.DGNatTrans`, `TauCeti.DGHomotopyCategory`,
`CategoryTheory.EnrichedFunctor.mapDGHomotopyCategory`; Mathlib `CochainComplex`,
`HomotopyCategory`, `HomologicalComplex₂.total`.

**Checks.**
- Inserting two complexes concentrated in degrees `1` and `1` side by side and swapping the inputs
  multiplies the inserted object by `(−1)^(1·1) = −1`; with both in degree `0` the swap is the
  identity.
- For degree-one endomorphisms `δ₁`, `δ₂` of two inputs, interchange gives
  `(δ₁ ⊗ 1) ∘ (1 ⊗ δ₂) = δ₁ ⊗ δ₂` and `(1 ⊗ δ₂) ∘ (δ₁ ⊗ 1) = −δ₁ ⊗ δ₂`, so
  `(δ₁ ⊗ 1 + 1 ⊗ δ₂)² = δ₁² ⊗ 1 + 1 ⊗ δ₂²` and the total twisting matrix squares to zero. Without
  the Koszul sign the cross terms would add to `2 δ₁ ⊗ δ₂`.

### 1.3 Gaussian elimination and simplification

Gaussian elimination in any additive category, packaged as a Tau Ceti contraction
`TauCeti.Contraction` (Bar-Natan, *Fast Khovanov homology computations*, Lemma 4.2), is
EquivariantGlNLinkHomology §1.5, with its naturality under additive functors and under totalized
planar insertion. Transport it to `Kom(b)` through the comparison of §1.2, and prove its naturality
under the DG multifunctors `𝒟_*` of §1.2: inserting the contraction data of one input, with the
identity in the others, gives contraction data of the output, as an equality. Combined with
delooping (§0.3) this gives the simplification procedure used in Layers 5 and 8 here.

*Needs:* §1.2; EquivariantGlNLinkHomology §1.5; Mathlib `HomotopyEquiv`,
`CategoryTheory.Preadditive`; Tau Ceti `TauCeti.Contraction`,
`TauCeti.Contraction.homotopyEquiv`.

**Checks.**
- The complex `ℤ →(1) ℤ → 0` eliminates to the zero complex; `ℤ →(2) ℤ` does not eliminate, since
  `2` is not invertible, and indeed its homology `ℤ/2` is nonzero.

### 1.4 Homology functors

Compose the comparison of §1.2 with the homology functors of EquivariantGlNLinkHomology §1.5
(Foams' state-module functor on `Mat(∅)`, scalar change, and the bigraded homology when `R` is
graded and `φ` homogeneous) to obtain the homology functor on `K(∅)`, to the homotopy category of
bounded complexes of finitely generated free graded `Λ_N`-modules and to `R`-modules, compatible with
scalar change. For an arbitrary `φ`, such as the split specialization `sp_Σ`, the scalar change
carries no grading, and the homology in degree `i` is the cohomology in degree `i`.

*Needs:* §§1.1–1.2; EquivariantGlNLinkHomology §1.5; Foams §§2.1, 2.8, 2.10, 4.1; Mathlib
`ModuleCat`, `ModuleCat.extendScalars`, `HomologicalComplex.homology`.

## Layer 2: colored tangle diagrams and their complexes

### 2.1 Colored oriented tangle diagrams

Colored tangle diagrams of rank `N` are those of EquivariantGlNLinkHomology §2.1: open models of
KhovanovHomology §1.6 with an orientation and a label in `{1, …, N}` on each component and a
numbering of crossings, with boundary profile the word of signed labels read from the marked
boundary point, presented as `𝒟(X₁, …, X_k)` by a planar operation of Foams §7.2 and one-crossing
diagrams uniquely up to planar equivalence, with gluing as substitution of operations, crossing
signs agreeing with `TauCeti.OrientedPDCode.crossingSign` on `1`-labelled closed diagrams, and a
closed colored tangle diagram for every planar oriented PD-code with labelled components. Layers 5
and 6 use the presentation and the substitution law; Layer 8 uses the comparison with PD-codes.

*Needs:* EquivariantGlNLinkHomology §2.1; KhovanovHomology §1.6; Foams §7.2; Tau Ceti
`TauCeti.OrientedPDCode`, `TauCeti.OrientedPDCode.Component`, `TauCeti.PDCode.IsPlanar`,
`TauCeti.OrientedPDCode.crossingSign`.

### 2.2 Crossing complexes and tangle complexes

The crossing complexes are those of EquivariantGlNLinkHomology §2.2 (Ehrig–Tubbenhauer–Wedrich,
Definition 3.3, with the differentials of their Figure 6 and the shifts of the conventions), placed
in `Kom(b)` with their summands in a fixed order. Define the DG tangle complex of
`D = 𝒟(X₁, …, X_k)` as `⟦D⟧ := 𝒟_*(⟦X₁⟧, …, ⟦X_k⟧)` in `Kom(b)`, with `⟦D⟧_φ` by scalar change,
and prove that the comparison of §1.2 carries it to the tangle complex of EquivariantGlNLinkHomology
§2.3, compatibly with the reindexing isomorphisms, so that `KhR_N(D; φ)` is the colored homology
of EquivariantGlNLinkHomology §2.3. In the DG model: independence of the presentation is an
equality, by the substitution law of §1.2; renumbering acts by the relabelling isomorphisms of
§1.2; gluing of diagrams is insertion of complexes, an equality; and scalar change commutes with
insertion. Every term of a crossing complex in cochain degree `0` is the ladder web with a
`0`-labelled rung, on which Layer 4 builds simple resolutions.

*Needs:* §§1.2, 1.4, 2.1; EquivariantGlNLinkHomology §§2.2–2.3.

**Checks.**
- At `N = 2`: for `(1, 1)` both terms survive (`min(a, b) = 1`); for `(2, 1)` and `(1, 2)` the complex
  is a single ladder web with one `1`-labelled rung in degree `0`; for `(2, 2)` the terms `k = 1, 2`
  contain a `3`- or `4`-labelled edge and vanish, so the complex is the oriented smoothing. At
  `N = 3` the `(2, 2)` complex keeps the term `k = 1`.

## Layer 3: Reidemeister invariance

### 3.1 Local Reidemeister equivalences

For every oriented, colored variant of the first, second and third Reidemeister moves
(Ehrig–Tubbenhauer–Wedrich, Figure 10, all orientations, labels in `{1, …, N}` and strand heights),
EquivariantGlNLinkHomology §3.1 constructs mutually inverse homotopy equivalences
`f : ⟦D⟧ → ⟦D'⟧`, `g : ⟦D'⟧ → ⟦D⟧` over `Λ_N`, of degree zero, with integral coefficients
(Ehrig–Tubbenhauer–Wedrich, Theorem 3.5 and Remark 3.6), compatible with specialization, which
the comparison of §1.2 transports to `Kom(b)`. This roadmap uses those homotopy classes and fixes in each a representative: §4.4 rescales `f` and `g` by
the units that make them act on simple resolutions by the specified foams of
Ehrig–Tubbenhauer–Wedrich, Lemmas 3.18 and 3.19, and proves that the result is still integral (their
Lemma 3.22). Henceforth *the* Reidemeister equivalences are these normalized ones; at the chain
level, §8.2 chooses representatives within their homotopy classes.

*Needs:* §2.2; EquivariantGlNLinkHomology §3.1.

### 3.2 Invariance of tangle and link complexes

Colored tangle diagrams related by planar isotopy and Reidemeister moves have homotopy equivalent
complexes, by the composite of the normalized equivalences along the move word, over `Λ_N` and after
every scalar change (EquivariantGlNLinkHomology §3.2). For colored link diagrams the homology
`KhR_N(D; φ)` is therefore an invariant, bigraded when `φ` is homogeneous, and the colored complex
of a smooth colored link in `ℝ³` is defined through generic representatives as in KhovanovHomology
§4.6 (EquivariantGlNLinkHomology §3.2). Layer 5 makes the composite independent of the move word.

*Needs:* §3.1; EquivariantGlNLinkHomology §3.2; KhovanovHomology §4.6.

## Layer 4: split specializations and simple resolutions

Throughout this layer the coefficients are the split specialization `sp_Σ` of §0.1, or any
`ℤ[1/Δ_Σ]`-algebra, and the category is the Karoubi envelope of §1.1.

### 4.1 Idempotent colorings

Apply EquivariantGlNLinkHomology §5.1 to `P_Σ`, which is split separable: the decoration algebra of
the identity foam of a web is a product of copies of the coefficient ring, indexed by admissible
colorings (subsets of `Σ` of the label's size on each edge, disjoint and adding up at every vertex),
with the idempotents of EquivariantGlNLinkHomology §1.3 (Ehrig–Tubbenhauer–Wedrich, Lemmas 2.28 and
3.10); idempotent-colored webs and their shifts form a full subcategory (their Definition 3.11), and
an `a`-labelled strand splits into its `binom(N, a)` colorings and a merge vertex into colorings with
disjoint subsets (their (3-3)).

*Needs:* §§0.1, 1.1; EquivariantGlNLinkHomology §§1.3, 5.1.

**Checks.**
- `ℤ[X]/(X² − 1)` has no idempotents other than `0` and `1`: `(a + bX)² = a + bX` forces
  `b(2a − 1) = 0`, so `b = 0`. The splitting at `N = 2` needs `2 = λ₁ − λ₂` invertible.

### 4.2 Splitting of complexes

By the split separable case of EquivariantGlNLinkHomology §5.2 each crossing complex is isomorphic
in the Karoubi category to a complex with zero differential, a direct sum over colorings `(A, B)` of
a colored web in cochain degree `±(min(a, b) − |A ∩ B|)` (Ehrig–Tubbenhauer–Wedrich, Lemma 3.13);
the complexes of the diagrams of the Reidemeister moves decompose accordingly (their Lemma 3.14),
and the Reidemeister equivalences of §3.1 are diagonal with invertible colored foams as entries
(their Lemma 3.15). Of EquivariantGlNLinkHomology §5.2, Layers 4 and 5 use only these
distinct-root statements: the crossing calculation that a positive crossing with strands colored
`A`, `B` contributes the colored web of its ladder term `k = min(a, b) − |A ∩ B|` and nothing else,
in cochain degree `k` (`−k` at a negative crossing), the splitting of tangle complexes, and the diagonality of the
Reidemeister equivalences. Neither its tensor decomposition for repeated roots nor the split
deformation theorem of its §5.3 enters: the scalar detection of Ehrig–Tubbenhauer–Wedrich,
Lemmas 4.9–4.10 (§5.4), needs only the split specialization `sp_Σ` and a simple resolution on
which the maps are nonzero.

*Needs:* §§3.1, 4.1; EquivariantGlNLinkHomology §5.2 (the split separable case).

### 4.3 Simple resolutions

Define the favourite coloring of a colored tangle diagram: every `a`-labelled strand colored
`{λ₁, …, λ_a}`, for the order of `Σ` fixed in §0.1. Prove that the corresponding summand of `⟦D⟧` in
the Karoubi category is a single colored web in cochain degree `0`, the *simple resolution* of `D`
(Ehrig–Tubbenhauer–Wedrich, Definition 3.16 and Example 3.17): at each crossing the colors of the
two strands are nested, so `|B ∖ A|` or `|A ∖ B|` vanishes. Prove that simple resolutions are
preserved by planar insertion and do not change when the sign of a crossing is changed, up to
quantum shifts (their Remark 4.11).

The crossing complexes here are those of §2.2, with the shifts of Ehrig–Tubbenhauer–Wedrich,
Definition 3.3, as corrected in EquivariantGlNLinkHomology §2.2: the normalization in which the complexes are invariant under first Reidemeister
moves (their Remark 3.8), in which the favourite summand of every crossing complex lies in cochain
degree `0`. The movie calculation of §5.4 uses this normalization and not the alternative of their
Remark 3.8, which shifts under first moves and is invariant under fork slides. Since every crossing
factor of a simple resolution lies in cochain degree `0`, the identification
`a ⊗ b ↦ (−1)^(|a||b|) a ⊗ b` of their Koszul convention (their Convention 3.1) with that of the
Conventions (§1.2) acts on simple resolutions by `+1`; the restriction of a chain map to simple
resolutions is the same in both conventions, and the foams of their Lemmas 3.18–3.19 and the
computations of their Lemmas 4.12–4.20 apply with no change of sign.

EquivariantGlNLinkHomology §3.3 also defines the fork-compatible normalization, in which the
positive `(a, b)` crossing complex is the one used here shifted by cochain degree `−min(a, b)` and
by a quantum shift, the negative one inversely. This roadmap does not use it. A comparison goes
through the isomorphism of EquivariantGlNLinkHomology §3.3 between the two complexes of a diagram,
built from the per-crossing shifts in the order of the crossing numbering: a chain map of this
roadmap is transported by conjugating with these isomorphisms for fixed numberings of source and
target, and its scalars on simple resolutions are those computed here, not recomputed in the other
normalization. Recomputing them there would need reordering signs: the simple resolution of a
positive `(a, b)` crossing lies in cochain degree `−min(a, b)` in that normalization, so Remark 4.11's
argument that reorderings act by the identity holds when every such degree is even, and fails as
soon as two are odd.

*Needs:* §§1.2, 2.2, 4.2; EquivariantGlNLinkHomology §3.3.

**Checks.**
- At `N = 2` the favourite coloring is `{λ₁} = {1}` on `1`-labelled strands and `{1, −1}` on
  `2`-labelled strands; at a `(1, 1)` crossing both strands are colored `{1}`, and the summand is the
  colored oriented smoothing in degree `0`.
- *Odd summands.* At `N = 2` number the two crossings of the positive Hopf link diagram. On the
  summand coloring the two components `{λ₁}` and `{λ₂}`, both crossing factors are merge–split webs
  in cochain degree `1`, so renumbering the crossings acts there by `(−1)^(1·1) = −1`, and so does
  the identification of Koszul conventions. On the simple resolution, where both components are
  colored `{λ₁}` and both crossing factors lie in cochain degree `0`, each acts by `+1`. Reorderings
  act trivially on simple resolutions, not on every summand of the splitting.
- *Selected summands made odd.* In the fork-compatible normalization of EquivariantGlNLinkHomology
  §3.3 the simple resolution of each positive `(1, 1)` crossing, the oriented smoothing, lies in
  cochain degree `−1`. Interchanging the two crossing factors of the positive Hopf link acts on its
  simple resolution by `(−1)^((−1)(−1)) = −1` there and by `+1` here. So the comparison
  isomorphisms do not commute with renumbering: on the simple resolution, renumbering and then
  comparing differs by `−1` from comparing and then renumbering, and a transported map depends on
  the numberings fixed.

### 4.4 Normalization of the Reidemeister equivalences

Prove Ehrig–Tubbenhauer–Wedrich, Lemmas 3.18 and 3.19: on simple resolutions each Reidemeister
equivalence of §3.1 acts by a unit multiple of an explicit invertible colored foam (their Figure 7
foams for the first and second moves, the foams `F₃^±`, `G₃^±` for third moves, with the
treatment of type (R3−) at the end of their §3.3). Fix the scalars as in those lemmas: the factor
`r(A)` for first moves increasing the writhe, and the sign `(−1)^(min(a,b)(a−b))`, depending on
which strand is pushed over, for second moves with parallel and with opposite orientations. Prove
their Lemma 3.22: the rescaled equivalences `f`, `g` are defined over `Λ_N`, being `±` the integral
equivalences `f′ = z₁f`, `g′ = z₂g` of EquivariantGlNLinkHomology §3.1, since `z₁z₂ = 1` on a
non-contractible complex. Their proof (p. 27) infers `z₁, z₂ ∈ ℤ` from the integrality of the foams
of `f` and `g` on simple resolutions; a priori they are nonzero scalars over the split
specialization, and for writhe-increasing first moves, where the rescaled map acts on simple
resolutions by `r(A)F₁` with `r(A)` not a unit of `ℤ`, integrality of `z₁` and `z₂` does not
follow from the integrality of the foams. Prove `z₁, z₂ ∈ ℤ` for every move;
this step is part of the target, and §5.4 depends on it. One route is direct: restrict the integral
equivalences `f′`, `g′` of EquivariantGlNLinkHomology §3.1, which that section builds move by
move, to the simple resolutions of the two sides, and compare them for each move with the foams
and scalars of their Lemmas 3.18–3.19; this gives `z₁` and `z₂` explicitly. This completes the
normalization of §3.1.

*Needs:* §§3.1, 4.2–4.3.

**Checks.**
- At `N = 2` on a `1`-labelled strand colored `{λ₁}`, the dot acts by `λ₁ = 1` and `x − e₁` by `1`; on
  the coloring `{λ₂}` the dot acts by `−1`. The two colorings of a `1`-labelled circle give the two
  summands of `A ≅ R × R`, of traces `ε(p₁) = 1/2`, `ε(p₂) = −1/2` for `p₁ = (1 + x)/2`,
  `p₂ = (1 − x)/2`.

## Layer 5: the movie functor

### 5.1 Colored diagram movies and movie moves

Define the canopolis `TD*` whose objects are colored tangle diagrams and whose morphisms are finite
movies: the diagram movies of KnottedSurfaceMovies §4.1 for `F` the disc, with labels, whose Morse
events (birth, death and saddle) carry a label in `{1, …, N}` and whose Reidemeister events are the
colored moves of §3.1 and their inverses, together with crossing renumberings, with planar insertion
by the gluing of KnottedSurfaceMovies §4.4 and concatenation of crossing orders
(Ehrig–Tubbenhauer–Wedrich, Definitions 4.1–4.2 and Figure 9). Define `TD` as the quotient of `TD*`
by the movie relations of KnottedSurfaceMovies §4.1 for the disc, read in Bar-Natan's numbering
MM1–MM15 through the dictionary of KhovanovHomology §7.5, with every orientation, label and
strand-height variant (their Figures 10–12 and Proposition 4.3), and by the relations making
renumberings act through the canonical reorderings. This roadmap adds only the labels and the
renumberings; the movies, the relations and their gluing are KnottedSurfaceMovies'.

*Needs:* §§2.1, 3.1; KnottedSurfaceMovies §§4.1, 4.4 (diagram movies, movie relations, planar
insertion); KhovanovHomology §7.5 (numbering dictionary).

### 5.2 The functor on generating movies

Define `⟦−⟧ : TD* → K` on generators: births, deaths and saddles of label `a` act by the
corresponding `a`-labelled cup, cap and saddle foams (Foams §6.1) applied termwise; Reidemeister
moves by the normalized equivalences of §§3.1, 4.4; planar isotopies by the induced isomorphisms;
renumberings by the reordering isomorphisms. Prove that this is a canopolis functor (compatible
with insertion), natural under specialization, and that each generator has foam degree
`−Σ_a a(N − a)χ` (Ehrig–Tubbenhauer–Wedrich, Definition 2.12 and Remark 2.16): an `a`-labelled cup
or cap has foam degree `−a(N − a)`, a saddle `a(N − a)`, and Reidemeister maps degree `0`.

*Needs:* §§1.2, 3.1, 4.4, 5.1; Foams §6.1.

**Checks.**
- The saddle splitting the `1`-labelled unknot (`χ = −1`) at `P = xᴺ` sends `1`, of quantum degree
  `N − 1`, to `Σ_(i+j=N−1) xⁱ ⊗ xʲ`, of quantum degree `(N − 1 − 2i) + (N − 1 − 2j) = 0`: degree
  `−(N − 1) = (N − 1)χ`.
- The standard torus (`χ = 0`): `mΔ(1) = Σ_(i+j=N−1) xⁱxʲ = N·xᴺ⁻¹` at `P = xᴺ` and
  `ε(N·xᴺ⁻¹) = N`, the value of §0.2.

### 5.3 Functoriality up to scalars

Prove Ehrig–Tubbenhauer–Wedrich, Lemma 4.6, over `Λ_N`: if a colored tangle diagram is isotopic,
without fixing its boundary, to a pairing (a crossingless tangle with no closed components), the
degree-zero endomorphisms of its complex in `K(b)` form a free `ℤ`-module of rank one, spanned by the
identity. Reduce by invertible planar insertion of boundary crossings to a pairing (Bar-Natan,
*Khovanov's homology for tangles and cobordisms*, Lemmas 8.7–8.9), and compute the degree-zero
endomorphisms of a pairing, a single web in cochain degree `0`, by bending it into a closed web of
circles and delooping (§0.3): they are `ℤ` times the identity foam (Bar-Natan, Lemma 8.6;
Ehrig–Tubbenhauer–Wedrich, Remark 2.16, whose first bullet is stated for every vertex-free web but
holds for those without closed components, such as pairings: a circle at `N = 2` has a
three-dimensional space), since `Λ_N` vanishes in negative foam degree and is `ℤ` in
degree `0`. Prove likewise that for each non-reversible movie move the morphisms of foam degree
`−Σ_a a(N − a)χ`, the degree of the maps of the movie (§5.2), between its initial and final complexes
form a free `ℤ`-module of rank one (the morphism spaces between frames differing by a Morse move,
their Remark 2.16). Deduce their Proposition 4.7 over `ℤ` (their Remark 4.8): the two sides of every
movie move are integer multiples `a·u`, `b·u` of a common generator, and for reversible moves they
are `±1` times the identity. In particular a colored link cobordism up to boundary-fixed isotopy
induces a map of `KhR_N` well defined up to sign.

*Needs:* §§0.3, 1.3, 5.2; Bar-Natan, Lemmas 8.6–8.9.

**Checks.**
- The crossingless `1`-labelled unknot at `N = 2` is crossingless but not a pairing. It deloops to
  `∅{1} ⊕ ∅{−1}`, whose degree-zero endomorphisms over `Λ₂` are `ℤ ⊕ ℤ` on the diagonal and `ℤe₁` in
  one off-diagonal entry: rank `3`, not `1`.
- MM12 runs from `∅` by a birth and a first move to the one-crossing unknot diagram, whose complex
  is equivalent to the unknot. At `N = 2` its morphisms from `∅` of foam degree `0` are zero, since
  `Λ₂` has no elements of degree `±1`; those of foam degree `−1 = −χ(disk)` form `ℤ`, from the
  summand `∅{−1}`.

### 5.4 Computing the scalars

Prove Ehrig–Tubbenhauer–Wedrich, Lemmas 4.9–4.10 and 4.12–4.20: after scalar change along `sp_Σ` to
the Karoubi category of Layer 4, restricting both sides of each movie move MM6–MM10 and MM12–MM15
to the simple resolution gives equal nonzero maps, for every label, orientation and height
variant. The two sides of MM11 are isotopic foams, so it holds without computation (they skip it
for this reason, p. 37, before their Lemma 4.17). Every
reordering isomorphism is the identity on simple resolutions, since these lie in cochain degree `0`
(their Remark 4.11). The scalar change `ℤ → ℤ[1/Δ_Σ]` is injective, so the integers `a`, `b` of §5.3
are equal (their Remark 4.21, which uses the integrality of Lemma 3.22, §4.4 here). Deduce the
*movie functor*: `⟦−⟧` descends to a canopolis functor `TD → K` over `Λ_N` (their Theorem 4.5; at
`N = 2` and for links, Blanchet, Theorem 5.1), and hence over every `φ : Λ_N → R`.

*Needs:* §§4.3–4.4, 5.3.

**Checks.**
- For MM6–MM10 and MM12–MM15 the computation on simple resolutions must give equal nonzero maps; a computation
  in which one side vanishes on the simple resolution would only show `b·0 = a·0`. Ordinary
  Khovanov homology fails exactly here: the two sides of some movie moves differ by `−1` there
  (Jacobsson, Lemma 5.2 and Table 1), which no rank-one argument can rule out.

## Layer 6: geometric functoriality in `ℝ³`

### 6.1 Geometric colored tangle cobordisms and their movie presentation

Colored tangle cobordisms are those of KnottedSurfaceMovies Layer 1 for `M = D² × [0, 1]` with
boundary data on `∂D² × (0, 1)`: compact oriented surfaces in `D² × [0, 1] × [0, 1]`, product near
`∂D² × [0, 1] × [0, 1]` and at the two ends, up to isotopy rel boundary, with a label in
`{1, …, N}` on each component. Isotopy preserves the labels, and stacking and gluing are defined on
labelled surfaces since labels match along the glued boundary. The relative movie presentation
theorem for tangles in a ball, KnottedSurfaceMovies §4.2 with §4.5 (tangles in a ball), with labels
carried along, gives: every colored cobordism is the realization of a movie of `TD*`, and two movies
realize equivalent cobordisms exactly when they are equal in `TD` (Ehrig–Tubbenhauer–Wedrich,
Proposition 4.3, which reduces to Carter–Saito by forgetting colors). The geometric tangles of
DiagrammaticCoherence §1.1 are compared with these through KnottedSurfaceMovies §3.1.

*Needs:* §5.1; KnottedSurfaceMovies §§1.2, 3.1, 4.2, 4.4–4.5; DiagrammaticCoherence §1.1.

### 6.2 The functor on tangles, links and cobordisms

Combine §§5.4 and 6.1: the colored gl(N) complex is a functor from colored geometric tangles and
tangle cobordisms up to isotopy rel boundary to `K(b)`, compatible with gluing. For colored links,
using the collared link cobordisms of KhovanovHomology §7.1 in the affine chart (§7.3) and the
generic representatives of §4.6, obtain a functor from colored links in `ℝ³` and colored link
cobordisms in `ℝ³ × [0, 1]` up to boundary-fixed isotopy to bounded complexes of graded free
`Λ_N`-modules up to homotopy, and to `R`-modules, `Σ ↦ KhR_N(Σ; φ)`. When `φ` is homogeneous the
modules are bigraded and `KhR_N(Σ; φ)` has bidegree `(0, Σ_a a(N − a)χ(Σ_a))`; for `1`-labelled
cobordisms `(0, (N − 1)χ(Σ))`, with the Euler characteristic of KhovanovHomology §7.6. Prove
naturality in the coefficients: for `Λ_N → R → S` the scalar change commutes with all cobordism
maps.

Prove monoidality: for split colored links, `⟦L₁ ⊔ L₂⟧ ≅ ⟦L₁⟧ ⊗_Λ_N ⟦L₂⟧` with the Koszul
convention, naturally in cobordisms of each factor; over a field the homology is the tensor product.

*Needs:* §§5.4, 6.1; KhovanovHomology §§4.6, 7.1, 7.3, 7.6.

### 6.3 Closed surfaces

For a closed colored surface `Σ ⊂ ℝ³ × [0, 1]` the map `KhR_N(∅) → KhR_N(∅)` is an element of `Λ_N` of
foam degree `−Σ_a a(N − a)χ(Σ_a)`. Prove that it is the evaluation (Foams §1.2) of the foam of any
movie of `Σ`, and deduce: a `1`-labelled sphere gives `0`; the standard unknotted `1`-labelled torus,
through the movie birth, split, merge, death, gives exactly `N` (not `±N`); the standard
`1`-labelled closed surface of genus `g` gives `ε(hᵍ(1))` (§0.2); and a closed surface of nonzero
degree gives `0` after every homogeneous specialization to a ring concentrated in degree `0`, in
particular at `P = xᴺ`.

*Needs:* §§0.2, 6.2; Foams §§1.2–1.3.

## Layer 7: the rank-two theory

Throughout this layer `N = 2` and labels lie in `{1, 2}`.

### 7.1 Bar-Natan categories and gl(2) foams

Construct the equivalence of Beliakova–Hogancamp–Putyra–Wehrli, Theorem B, over `Λ₂` with
`h = e₁`, `t = −e₂`: for each profile `Σ` of signed `1`- and `2`-labelled points, a linear functor
`E_Σ` from the oriented Bar-Natan disk category on the `1`-labelled points (Foams §§4.2, 7.2, with
Frobenius algebra `A = Λ₂[x]/(x² − e₁x + e₂)`) to `Can(Σ)`, extending flat tangles to webs and
surfaces to foams by their shadings, and prove that it is an equivalence of categories, with
explicit inverse `E_Σ^∨` that forgets `2`-labelled facets and multiplies by the signs of their
Proposition 2.9. Prove compatibility with planar insertion up to the specified natural
isomorphisms, with scalar change, and with the monoidal 2-categorical version (their Theorem A)
through Foams §7.3.

*Needs:* §0.3; Foams §§4.2, 7.2–7.3.

### 7.2 The chain-level comparison

Prove their Theorem 4.6: for every oriented tangle diagram with all labels `1`, `E^∨(⟦D⟧)` is
isomorphic to the Bar-Natan formal complex of `D`, by an isomorphism that differs from the termwise
identity only by signs on cube vertices. At `e = 0`, compose with Foams' KH4 functor (§7.4) and the
formal complexes of KhovanovHomology §3.6 and their closed evaluation §3.7: for a planar oriented
PD-code `D` and every commutative ring `R`, construct isomorphisms
`Φ_D : Kh_gl2ⁱʲ(D; R) ≅ Khⁱʲ(D; R) = TauCeti.OrientedPDCode.khovanovHomology`, chain-level isomorphisms of
the normalized complexes, compatible with scalar change. The quantum-degree convention makes `Φ_D`
preserve both degrees. Prove also, directly from the cube of resolutions, that the graded Euler
characteristic of `Kh_gl2(D; ℤ)` at `e = 0` is `(q + q⁻¹)` times the Jones polynomial at
`t^(1/2) = −q` when `D` has at least one component (Tau Ceti
`TauCeti.OrientedPDCode.khovanovEulerChar_eq_mul_eval₂_jonesPolynomial`), and `1` for the empty code.

*Needs:* §§2.2, 7.1; Foams §7.4 (KH4); KhovanovHomology §§3.6–3.7; Tau Ceti
`TauCeti.OrientedPDCode.khovanovComplex`, `TauCeti.OrientedPDCode.khovanovHomology`,
`TauCeti.OrientedPDCode.khovanovEulerChar_eq_mul_eval₂_jonesPolynomial`.

**Checks.**
- At `e = 0` the crossingless unknot has `Kh_gl2(−; R) = R` in bidegrees `(0, 1)` and `(0, −1)`.

### 7.3 The sign fix

Prove that for every link cobordism `Σ` between `1`-labelled diagrams `D₀`, `D₁`,
`Φ_D₁ ∘ Kh_gl2(Σ; R) = ± Kh(Σ; R) ∘ Φ_D₀`, where `Kh(Σ; R)` is any representative of the projective
cobordism map of KhovanovHomology §7.8. Deduce that the gl(2) maps transported through `Φ` give a
sign-coherent choice of Khovanov's cobordism maps, an honest functor lifting the projective one, and
that in characteristic `2` the two agree. The other sign-fixed theories, of Clark–Morrison–Walker
(their Theorems 1.1 and 1.2, with disorientations), Caprau (her Theorem 3, with singular cobordisms)
and Vogel (his Theorems A and B, Khovanov functors of a given weight), are cited for comparison
only and not constructed here.

*Needs:* §§6.2, 7.2; KhovanovHomology §7.8.

**Checks.**
- On the unknot, `Φ` identifies `1 ∈ A{−1}` (foam degree `−1`) with `1 ∈ Kh⁰ʹ¹` and `x` with `X`.
  The saddle from the unknot to the two-component unlink acts by `Δ(1) = 1 ⊗ X + X ⊗ 1` on both
  sides, of quantum degree `−1 = χ`.

### 7.4 The `T`-family and the Lee specialization

Define the specialization `φ_T : Λ₂ → ℤ[T]`, `e₁ ↦ 0`, `e₂ ↦ −T`, and grade `ℤ[T]` with `T` in foam
degree `4`, so that `φ_T` is homogeneous. The Khovanov specialization `Λ₂ → ℤ` (`e₁, e₂ ↦ 0`) is
`φ_T` followed by `T ↦ 0`, and the split specialization `sp_Σ` of §0.1 (`e₁ ↦ 0`, `e₂ ↦ −1` over
`ℤ[1/2]`, roots `(1, −1)`) is `φ_T` followed by `T ↦ 1`: Lee's deformation. Prove these
factorizations.

The `1`-labelled circle algebra at `N = 2` is `A = Λ₂[x]/(x² − e₁x + e₂)`, with trace `ε(1) = 0`,
`ε(x) = 1`, dual basis `(x − e₁, 1)` of `(1, x)` and comultiplication
`Δ(1) = 1 ⊗ x + x ⊗ 1 − e₁ (1 ⊗ 1)`, `Δ(x) = x ⊗ x − e₂ (1 ⊗ 1)`; the `2`-labelled circle state module
is `Λ₂`, in degree `0`, with trace `ε(1) = −1` and comultiplication `Δ(1) = −(1 ⊗ 1)` (Foams'
`A_(N,N)` at `N = 2`). Foams' coefficient change along `φ_T` and its scalar extensions carries `A`
to `R[T][X]/(X² − T)`, with `ε(1) = 0`, `ε(X) = 1`, `Δ(1) = 1 ⊗ X + X ⊗ 1` and
`Δ(X) = X ⊗ X + T (1 ⊗ 1)`; at `T = 0` this is the dual-number algebra with Tau Ceti's
`TauCeti.Khovanov.coalgebra` (Foams §§0.8, 1.4). Over `Λ₂`, `h(1) = 2x − e₁` and
`(2x − e₁)² = e₁² − 4e₂`, so the genus-`g` value of §0.2 is `2(e₁² − 4e₂)^((g−1)/2)` for odd `g` and
`0` for even `g`, the Robert–Wagner value `(x₁ − x₂)^(g−1) + (x₂ − x₁)^(g−1)` of Foams §1.1; under
`φ_T`, `h(1) = 2X`, `h(X) = 2T`, and the value is `2^g T^((g−1)/2)` for odd `g` and `0` for even `g`.

By §6.2 the `T`-family `Kh_gl2(−; R[T])` is a functor to graded `R[T]`-modules on links and link
cobordisms in `ℝ³`, and in `S³` by Layer 8; its specializations at `T = 0` and `T = 1` are the
Khovanov and Lee theories.

*Needs:* §§0.1–0.2, 6.2, Layer 8 (for links in `S³`); Foams §§0.8, 1.1, 1.3, 1.4, 2.11; Tau Ceti `TauCeti.Khovanov.coalgebra`;
Mathlib `Polynomial`.

**Checks.**
- The circle polynomial `x² − e₁x + e₂` specializes to `x² − T`, to `x²` at `T = 0` and to
  `x² − 1 = (x − 1)(x + 1)` at `T = 1`. Sending `e₂ ↦ T` instead would give `x² + T`, whose value
  `x² + 1` at `T = 1` has no roots in `ℚ`.
- The Gram matrix of the trace pairing in the basis `1, X` is `[[0, 1], [1, ε(X²)]] = [[0, 1], [1, 0]]`,
  since `ε(X²) = Tε(1) = 0`; its determinant is `−1`. With `ε(1) = 1`, `ε(X) = 0` the Gram matrix
  would be `[[1, 0], [0, T]]`, not perfect over `ℤ[T]`.
- `(ε ⊗ id)Δ(X) = ε(X)X + Tε(1) = X`. The torus (`g = 1`) evaluates to `2 = N`, the genus-two
  surface to `0` and the genus-three surface to `8T`, of foam degree `4 = 2g − 2 = −χ`.
- At `e = 0` the crossingless unknot over `R[T]` has homology the free `R[T]`-module
  `R[T]{1} ⊕ R[T]{−1}` in quantum degrees, with `T` acting by degree `−4`.

### 7.5 Closed surfaces at rank two

For a closed `1`-labelled surface `Σ ⊂ ℝ³ × [0, 1]` deduce from §§6.3 and 7.4: a sphere gives `0`; the
standard unknotted torus gives exactly `2`; the standard closed surface of genus `g` gives
`2^g T^((g−1)/2)` for odd `g` and `0` for even `g` in the `T`-family; and every closed surface with
`χ(Σ) ≠ 0` gives `0` at `T = 0`, by degree.

*Needs:* §§6.3, 7.4.

**Checks.**
- The torus has `χ = 0` and value `ε(m(Δ(1))) = ε(2X) = 2`. The genus-three surface has `χ = −4`
  and value `8T`, of foam degree `4`; at `T = 0` it vanishes, as it must in ordinary Khovanov
  homology, where a map of nonzero quantum degree on `Kh(∅) = ℤ` is zero.

### 7.6 The view from behind on webs, foams and complexes

Let `r(x, y) = (−x, y)` be the reflection of the unit disk, fixing the marked point `(0, −1)`. Viewing
the projection plane from behind is `r` on the plane, `r × id` on `D² × [0, 1]`, and on diagrams
with crossings (§7.7) also the exchange of over and under. Define its action on each structure:

- *Profiles:* `ρb` is the word `b` read backwards, with the same signs and labels: `r` reverses the
  boundary circle and fixes the marked point.
- *Webs:* `ρW := r(W)`, with edge orientations and labels pushed forward; on Foams' abstract webs
  this is the mirror reversal `W^m` of cyclic orders of Foams §0.1. It is a planar web with
  profile `ρb`.
- *Planar operations:* `ρ𝒟 := r(𝒟)`, with the numbering of inputs kept; its `i`-th input has profile
  `ρbᵢ`.
- *Foams:* for a foam `F : W → W'` in `D² × [0, 1]`, `F^m := (r × id)(F) : ρW → ρW'`, with facet
  orientations, labels and decorations pushed forward; on Foams' abstract prefoams this reverses
  the cyclic order of the facets around every seam. Extend Foams' mirror reversal from webs to
  prefoams accordingly.

Prove the *mirror identity* for closed gl(2) foams: `ev(F^m) = (−1)^(c(F)) ev(F)`, where `c(F)` is
the number of seam circles of `F`, for the Robert–Wagner evaluation of Foams §1.1 and for the
unit-normalized evaluation of Foams §1.2. In Robert–Wagner's formula (their Definition 2.12) the
monochrome and bichrome surfaces, the denominators, the decorations and `χ_lin` do not depend on
cyclic orders; each binding circle of a bichrome surface changes from positive to negative or back.
At `N = 2` with labels in `{1, 2}` every seam is of type `(1, 1, 2)`, there are no singular
vertices, and for every coloring each seam circle is a binding circle of the unique bichrome surface
`F₁₂(c)`; so `θ⁺₁₂` changes to `c(F) − θ⁺₁₂` for every coloring.

Let `F₂` be the union of the closures of the `2`-labelled facets of `F` (a compact oriented surface,
since each seam bounds exactly one `2`-labelled facet) and `W₂` the union of the closed `2`-labelled
edges of a web `W`, so that `χ(W₂)` is the number of `2`-labelled interval edges. Define the
*twisted mirror*

`m(F) := (−1)^(χ(F₂) − χ(W₂)) F^m`  for `F : W → W'`.

Prove: `χ(F₂) ≡ c(F) (mod 2)` for closed `F` (a compact orientable surface has Euler characteristic
congruent to its number of boundary circles), so `ev(m(F)) = ev(F)`; the exponent is additive under
vertical composition (`χ((G ∘ F)₂) = χ(F₂) + χ(G₂) − χ(W'₂)`) and under planar insertion, and vanishes
on identity foams; and it is invariant under `F ↦ F^m`. Deduce that `m` preserves negligible foams
(a closing test of `m(F)` is the twisted mirror of a closing test of `F`), hence defines a linear,
degree-preserving functor `m : Can(b) → Can(ρb)` on Foams' closure state spaces, over `Λ₂` and after
every scalar change, with:

1. `m ∘ m = id` (equality of functors, `ρρb = b`);
2. `m ∘ 𝒟_* = (ρ𝒟)_* ∘ (m × ⋯ × m)` for every planar operation, an equality of multifunctors;
3. `m` fixes decorations, hence `End(id_∅) = Λ₂` pointwise, and commutes with Foams' formal shifts.

Extend `m` termwise to `Mat(b)`, to the Karoubi envelope, and to `Kom(b)` (it preserves cochain
degrees, so it commutes with Koszul signs), obtaining a strict DG involution `m : Kom(b) → Kom(ρb)`:
an isomorphism of Hom complexes for every pair of objects, with `m ∘ m = id`,
`m ∘ 𝒟_* = (ρ𝒟)_* ∘ (m, …, m)` as DG multifunctors, `m` carrying relabelling isomorphisms of `𝒟` to
those of `ρ𝒟`, and `m` commuting with scalar change. It descends to `K(b) → K(ρb)`. For closed
complexes, `m` acts on state modules `Hom(∅{k}, W) → Hom(∅{k}, ρW)`, giving natural isomorphisms of
the homology of §1.4 for `C` and `m C`.

The sign rule uses the source web; using the target web instead, `(−1)^(χ(F₂) − χ(W'₂))`, gives the
functor conjugate to `m` by the natural isomorphism `(−1)^(χ(W₂))`, and nothing below depends on the
choice. The view from behind is a covariant involution: it reverses neither composition nor
cochain degree. It differs from the mirror image of a link (reflection of `ℝ³`, which changes crossing
signs) and from Foams' spatial duality §5.1 (reflection of the time direction, which reverses
composition).

*Needs:* §§0.3, 1.1–1.2, 1.4; Foams §§0.1, 1.1–1.2, 2.1, 7.2.

**Checks.**
- The theta foam (two `1`-labelled disks and one `2`-labelled disk glued along one seam circle) with
  one dot on a `1`-labelled disk evaluates to a unit `u ∈ {±1}`: in Robert–Wagner's formula the two
  colorings contribute `(−1)^(3 + θ⁺(c)) X₁ / (X₁ − X₂)` and `(−1)^(3 + θ⁺(c')) X₂ / (X₁ − X₂)`,
  where `3 = Σᵢ i χ(Fᵢ(c))/2` for both colorings (both monochrome surfaces are spheres), and exactly
  one of `θ⁺(c)`, `θ⁺(c')` is `1`. Its mirror exchanges them and evaluates to `−u`. The twisted
  mirror has exponent `χ(disk) = 1` and evaluates to `u`. Without a dot both contributions cancel
  and the value is `0`.
- *Saddles.* A saddle, cup or cap foam on `1`-labelled facets, placed beside identity sheets on any
  web, has `F₂ = W₂ × [0, 1]`, so `m(F) = F^m` with no sign. The zip foam from the oriented
  smoothing to the merge–split web has `F₂` a disk and source with no `2`-labelled edge: `m(zip) =
  −zip^m`. The unzip foam has `F₂` a disk and source with one `2`-labelled interval: `m(unzip) =
  unzip^m`. Their composite `unzip ∘ zip` has `F₂` a disk and source without `2`-labelled edges,
  exponent `1`, matching `(−1)·(+1)`.
- *Unknot.* The counterclockwise crossingless `1`-labelled circle goes to the clockwise one. `m`
  carries the cup and the cup with a dot to the cup and the cup with a dot, identifying both state
  modules with `A{−1}` by the identity in the basis `1, x`; the trace `ε(x) = 1` is preserved
  because a dotted sphere has no seams. The undecorated `2`-labelled sphere also has no seams and
  keeps its value `−1`.

### 7.7 The view from behind on tangle diagrams

For a colored tangle diagram `D` define `ρD` as `r(D)` (§7.6) with orientations, labels and the
crossing numbering kept and over and under exchanged at every crossing. Prove: `ρρD = D`;
`ρ(𝒟(X₁, …, X_k)) = (ρ𝒟)(ρX₁, …, ρX_k)`; `ρ` preserves the sign of every crossing (`r` reverses it
and the exchange reverses it again) and turns a crossing with labels `(a, b)`, `a` on the overstrand,
into one with labels `(b, a)`; and `ρD` is a diagram of the image of the tangle under the rotation
`(x, y, z) ↦ (−x, y, −z)` by `π` about an axis in the projection plane, which preserves orientation.
Hence `ρ` carries each Reidemeister move of §3.1 to a move of the same type and the same crossing
signs, with strand heights reversed, and each first move to a first move of the same writhe.

Compare `m⟦X⟧` and `⟦ρX⟧` for each one-crossing diagram `X` (§2.2). They have the same terms: for
`(1, 1)` the oriented smoothing and the merge–split web of `ρX`; for `(2, 1)` and `(1, 2)` the
ladder web of `ρX`, because Ehrig–Tubbenhauer–Wedrich define the ladder for `a < b` as the mirror
image of the ladder for `a ≥ b`; for `(2, 2)` the oriented smoothing. Prove that the crossing shifts
of the conventions assign the same shift to `(a, b)` and `(b, a)` crossings of the same sign. The
differentials agree up to the signs of §7.6: `m(zip) = −zip`, `m(unzip) = unzip`. Define the
isomorphism `θ_X : m⟦X⟧ → ⟦ρX⟧` as `+1` on the oriented smoothing and `−1` on the merge–split web
for a positive `(1, 1)` crossing, and the identity for every other crossing complex; in all cases
`θ_X` is `+1` in cochain degree `0`. For `D = 𝒟(X₁, …, X_k)` define

`θ_D := (ρ𝒟)_*(θ_X₁, …, θ_X_k) : m⟦D⟧ = (ρ𝒟)_*(m⟦X₁⟧, …, m⟦X_k⟧) → ⟦ρD⟧`,

using §7.6(2) for the equality. On the term of a cube vertex it is `(−1)` to the number of positive
`(1, 1)` crossings resolved by the merge–split web. Prove that `θ_D` is a closed degree-zero
isomorphism in `Kom(ρb)`, that `θ` of a glued diagram is the insertion of the `θ`'s and commutes with
the relabelling isomorphisms (both equalities), that `θ_(ρD) ∘ m(θ_D) = 1_⟦D⟧`, and that `θ_D` and
`m` commute with scalar change. So the view from behind is a strict involution of the tangle complexes
up to the explicit isomorphisms `θ`. For closed diagrams it gives
`Kh_gl2ⁱʲ(D; R) ≅ Kh_gl2ⁱʲ(ρD; R)`.

*Needs:* §§2.1–2.2, 7.6.

**Checks.**
- *A single crossing.* For a positive `(1, 1)` crossing `X`, `m⟦X⟧` is the oriented smoothing of `ρX`
  followed by `−zip`, while `⟦ρX⟧` uses `+zip`; `θ_X = diag(1, −1)` intertwines them. For a negative
  crossing `m⟦X⟧ = ⟦ρX⟧` on the nose. The target-web sign rule of §7.6 would fix the positive crossing
  and break the negative one, so some sign isomorphism is needed for diagrams with crossings of both
  signs.
- `ρ` keeps the positive crossing positive and moves the `1`-labelled strand from under to over; a
  reflection of the plane without the exchange would give the negative crossing, a diagram of the
  mirror image.
- *The unknot with one crossing.* For the positive curl `U₊`, a `(1, 1)`-tangle, `ρU₊` is again a
  positive curl, with the loop on the other side of the strand. Its complex has the strand with a
  circle in degree `0` and the merge–split web closed into a digon in degree `1`; `θ` is `+1` and `−1`
  on them, and both `m⟦U₊⟧` and `⟦ρU₊⟧` reduce by §3.1 to the strand with no shift.

### 7.8 The view from behind on movies and link cobordisms

Extend `ρ` (§7.7) to movies framewise: births, deaths and saddles go to their reflections,
Reidemeister moves to the moves of §7.7, planar isotopies to their conjugates by `r`, renumberings
to themselves. Prove that the movie moves of §5.1, with all their orientation, label and height
variants, the interchange of distant events and the planar-isotopy relations are carried to relations
of the same lists, so that `ρ` is an involutive canopolis automorphism of `TD*` and of `TD`,
compatible with `ρ` on planar operations.

Prove: for every movie `M : D → D'`,

`⟦ρM⟧ = ε(M) · θ_D' ∘ m⟦M⟧ ∘ θ_D⁻¹`  in `K(ρb)`,

where `ε(M) ∈ {±1}` is multiplicative along words, `ε = 1` on `1`-labelled births, deaths and
saddles, planar isotopies, renumberings and Reidemeister moves among `1`-labelled strands, `ε = −1`
on `2`-labelled births, deaths and saddles, and for a Reidemeister move `M` with a `2`-labelled
strand `ε(M)` is the sign `(−1)^(χ(φ₂) − χ(W₂))` of the twisted mirror on the normalizing colored
foam `φ = φ_M : W → W'` of §4.4 between the simple resolutions. Compute `ε(M)` for every labelled
variant of the moves of §3.1 and record the table.

Prove it on generators. Births, deaths and saddles act termwise by foams beside identity sheets,
so `m` carries them to the reflected foams with the sign of §7.6, which is `1` for `1`-labelled
events and `−1` for each `2`-labelled birth, death or saddle (the `2`-labelled part gains a disk or a
saddle, changing `χ(F₂)` by `±1`), and `θ` is built at crossings away from the event; the identity
holds in `Kom(ρb)` on the nose. Planar isotopies and renumberings follow from §7.6(2) and §7.7. For a
Reidemeister move, both sides are homotopy equivalences `⟦ρD⟧ → ⟦ρD'⟧` between complexes of tangles
isotopic to pairings, so by §5.3 they differ by a unit of `ℤ`; find it after `sp_Σ`
(Layer 4): `m` fixes decorations, so it preserves idempotent colorings and carries the simple
resolution of `D` to that of `ρD`; `θ` is `+1` there, since simple resolutions lie in cochain degree
`0` of every crossing complex; the scalars of Ehrig–Tubbenhauer–Wedrich, Lemmas 3.18–3.19, depend
on the move type, the labels as an unordered pair (the sign `(−1)^(min(a,b)(a−b))` is symmetric) and
the writhe change, all preserved by `ρ`; and `ρ` carries `φ_M` to `φ_(ρM)` as foams, so
`m(φ_M) = ε(M) φ_(ρM)`. For moves among `1`-labelled strands the simple resolutions are vertex-free
`1`-labelled webs colored `{λ₁}` and `φ_M` has no `2`-labelled facet, so `ε(M) = 1`.

Consequently, for movies all of whose strands are `1`-labelled, in particular every movie presenting
a `1`-labelled link cobordism, `⟦ρM⟧ = θ_D' ∘ m⟦M⟧ ∘ θ_D⁻¹` with no sign; on homology the map of `ρM`
is the map of `M` conjugated by the isomorphisms `Kh_gl2(D; R) ≅ Kh_gl2(ρD; R)` of §7.7; and for
closed movies (`D = D' = ∅`) `⟦ρM⟧ = ⟦M⟧` in `Λ₂`, since `m` fixes `End(id_∅)`.

For a `1`-labelled link cobordism `Σ ⊂ ℝ³ × [0, 1]` let `ρΣ` be its image under `τ × id`, where
`τ(x, y, z) = (−x, y, −z)` and diagrams are projections along `z`. Deduce that
`Kh_gl2(ρΣ; R) = (θ ∘ m) ∘ Kh_gl2(Σ; R) ∘ (θ ∘ m)⁻¹` for the isomorphisms
`θ_D ∘ m : Kh_gl2(D; R) → Kh_gl2(ρD; R)` on generic slices, and that a closed surface and its image
under `τ × id` have the same value in `Λ₂`.

*Needs:* §§4.3–4.4, 5.1–5.4, 6.2, 7.7.

**Checks.**
- *A saddle.* The saddle movie from the crossingless unknot to the crossingless two-component unlink
  has no crossings, so `θ = 1`, `ε = 1`, and `⟦ρM⟧ = m⟦M⟧` holds in `Kom(∅)` on the nose: in the bases
  `1, x` of §7.6 both act by `Δ(1) = 1 ⊗ x + x ⊗ 1 − e₁(1 ⊗ 1)`, of foam degree `1 = −χ`.
- The torus movie (birth, split, merge, death) gives `2` for `M` and for `ρM`; the zip and unzip signs
  of §7.6 never enter, since no crossings occur.
- *A crossing.* The first move creating a positive curl `U₊` from a strand (§7.7) has `ε = 1`. Here
  `θ` is `−1` on the degree-one term of `⟦ρU₊⟧`, but the normalized map lands, on simple resolutions,
  in the degree-zero term (strand and circle colored `{λ₁}`), where `θ = +1`; so no sign appears.

## Layer 8: links in `S³`

Throughout this layer `N ≥ 2` and every link and cobordism component is labelled `1`.

### 8.1 Links in abstract 3-balls

An *abstract 3-ball* is an oriented smooth 3-manifold `B` diffeomorphic to `ℝ³`, with the diffeomorphism
not chosen. Let `M(B)` be the space of orientation-preserving diffeomorphisms `B → ℝ³`, with the weak
Whitney topology of GeometricTopology §3.1, and `M(B, L)` those for which `L` has a generic projection.
Prove that every orientation-preserving diffeomorphism of `ℝ³` is the time-one map of a smooth
diffeotopy (`exists_diffeotopy_final_eq`), and deduce that `M(B)` is path connected. Prove the two parts of
Morrison–Walker–Wedrich, Lemma 4.1, in the form needed here: a path in `M(B)` between points of
`M(B, L)` has a trace link cobordism in `ℝ³ × [0, 1]`, and homotopic paths rel endpoints give traces
isotopic rel boundary. Both parts are the trace statements of KnottedSurfaceMovies §1.2 applied to
the path of links `ϕ_t(L)` (made stationary near its ends, inside a large ball containing it), so
the citation of Carter–Rieger–Saito is replaced by those statements and the functor of §6.2,
which already respects every isotopy. Prove their Lemma 4.7: a diffeomorphism of `ℝ³ × [0, 1]` that is the
identity near `ℝ³ × {0, 1}` sends every link cobordism to one isotopic to it rel boundary. Follow
their proof (straighten an arc `p × [0, 1]` disjoint from `Σ` by general position of arcs in a
4-manifold, cancel the tangent loop in `SO(3)` by a local twist realizing its inverse class, which
needs no computation of `π₁(SO(3))`, and push `Σ` into the region where the diffeomorphism is the
identity), using GeometricTopology §§1.5, 3.3 and the general-position floor of KhovanovHomology §8.4.
Lemma 4.7 and the constructions of this section do not use the labels, and hold for colored links
and cobordisms as well.

Define `KhR_N(B, L; φ)` as the module of flat sections of the bundle over `M(B, L)` with fibre
`KhR_N(ϕ(L); φ)` and parallel transport given by traces (their Definitions 4.2–4.4, Lemma 4.3), the
map of a cobordism in an abstract `W ≅ ℝ³ × [0, 1]` (their Definition 4.5), and prove its independence of
choices (their Lemma 4.6). Do the same at the chain level, with values in the homotopy category.

*Needs:* §6.2; KnottedSurfaceMovies §1.2 (traces); GeometricTopology §§1.5, 3.1, 3.3; KhovanovHomology §8.4; DifferentialGeometry Layer 2
(orientations); Tau Ceti `TauCeti.Diffeotopy`, `TauCeti.Diffeotopy.final`.

**Checks.**
- The reflection `x ↦ −x` of `ℝ³` has derivative of determinant `−1` and is not the final map of any
  diffeotopy; the hypothesis `0 < det` in `exists_diffeotopy_final_eq` is needed.

### 8.2 The sweep-around move

For a `1`-labelled `(1,1)`-tangle `T`, the *sweep-around cobordism* is the trace of the isotopy that
carries the open strand of the left closure of `T` once around the point at infinity to its right
closure and back, read as an isotopy in `ℝ³` (Morrison–Walker–Wedrich, (1.1)). Prove their Theorem 1.1
for every `N ≥ 2` over `Λ_N` (their Remark 2.4 for the equivariant theory): the sweep-around cobordism
induces the identity. Follow their §3: every `(1,1)`-tangle is isotopic to an almost braid closure
(their Lemma 3.1) and the property is invariant under isotopy (their Proposition 3.2); for an almost
braid closure compare the front sweep `sw₊` and the back sweep `sw₋`, which are composites of first,
second and third Reidemeister maps, using the splitting of the cochain degree into internal and
external parts (their Definition 3.5), the types of webs, and the filtration properties of their
Lemmas 3.9–3.14, Proposition 3.15 and Corollary 3.16, after choosing the third-move representatives
as they do; conclude `sw₊ = sw₋` on the chain level (their Theorem 3.3) and the identity (their
Corollary 3.4). Morrison–Walker–Wedrich describe the second-move maps in the Soergel calculus of
Elias–Khovanov; here state and prove those lemmas directly with the gl(N) foam relations of §0.3, so
that no Soergel calculus is a prerequisite.

*Needs:* §§0.3, 1.3, 3.1, 4.4, 6.2; GeometricTopology §4.2 (braid closures).

### 8.3 Links in abstract 3-spheres

An *abstract 3-sphere* is an oriented smooth 3-manifold `S` diffeomorphic to `S³`. For a link `L ⊂ S`,
consider the bundle over `S ∖ L` with fibre `KhR_N(S ∖ {p}, L)` at `p` and parallel transport given by
the cobordisms `L × [0, 1]` in the complement of the path `(p_t, t)` (their Definition 4.10). Prove
flatness: contractible loops give the identity by §8.1, meridians by §8.2, and `π₁(S ∖ L)` is generated
by meridians (their Lemma 4.11). Define `KhR_N(S, L)` as the flat sections, the map of a cobordism in an
abstract `Y ≅ S³ × [0, 1]` by choosing a path from the incoming to the outgoing boundary in the
complement of `Σ` (their Definition 4.13), and prove independence of the path (their Lemma 4.14). This
proves their Theorem 4.9: gl(N) link homology of `1`-labelled links is a functor on links in abstract
3-spheres and link cobordisms in abstract `S³ × [0, 1]` up to isotopy rel boundary. Prove the
comparisons: for the standard `S³` and a link avoiding the point at infinity, evaluation at that point
identifies `KhR_N(S³, L)` with the homology of §6.2 in the affine chart, compatibly with cobordisms in
the affine chart; and the monoidality of their Proposition 4.15 under boundary connected sum of balls
and disjoint union.

That `π₁(S ∖ L)` is generated by meridians is the Wirtinger presentation of GeometricTopology §4.4,
which its §4.4.3 makes a finite presentation of the complement group of every realized oriented link
diagram, one meridian generator per arc; apply it through a diffeomorphism `S ≅ S³`.

*Needs:* §§8.1–8.2; GeometricTopology §§3.3, 4.4 (the Wirtinger presentation, in the form of
§4.4.3).

**Checks.**
- For the unknot in `S³`, `S³ ∖ L` has `π₁ = ℤ` generated by a meridian. A theory that did not satisfy the
  sweep-around move would have nontrivial monodromy around this meridian, and the flat sections would
  be a proper submodule of a fibre.

## Layer 9: concordance invariants

Throughout this layer coefficients are `ℂ`, `N ≥ 2`, and knots carry the label `1`. Knots in `S³`
and their filtration degrees are those of EquivariantGlNLinkHomology (its Conventions 7 and Layer
7), and the map of a knot cobordism in `S³ × [0, 1]` is that of §8.3, which for cobordisms in the
affine chart is the map of §6.2. A *slice-torus invariant* is a homomorphism `ν` from the smooth
concordance group to `ℝ` with `ν(K) ≤ 2g_s(K)` for all `K` and `ν(T(p, q)) = (p − 1)(q − 1)` for
coprime `p, q ≥ 1` (Lewark, *Rasmussen's spectral sequences and the sl_N-concordance invariants*,
Definition in §1, normalized as there). In this normalization Rasmussen's `s` and `2τ` are
slice-torus invariants. Lewark–Lobb normalize by `g_s` instead of `2g_s` and compute the homology
of the mirror (EquivariantGlNLinkHomology, Conventions 8); every invariant below is stated in this
roadmap's convention, except Lewark–Lobb's function `ℷ_N`, which §9.5 keeps in theirs.

### 9.1 Cobordism maps on split specializations

For `P` split separable and `1`-labelled links, prove that the map of a movie of a cobordism `Σ`
each of whose components meets the source link sends the generator `[v_c]` of the generalized Lee
theorem (EquivariantGlNLinkHomology §5.3) to a unit multiple of `[v_{c'}]`, `c'` the coloring of
the target induced by `Σ`, and kills `[v_c]` when `c` is not constant on the components of `Σ`: a
split of a circle colored `λ` gives `∏_{μ≠λ}(λ − μ)` times the tensor of two `λ`-colored circles,
a merge of circles colored `λ ≠ μ` gives `0`, and a death of a `λ`-colored circle gives
`∏_{μ≠λ}(λ − μ)⁻¹` (Lobb, *A slice genus lower bound from sl(n) Khovanov–Rozansky homology*, §3,
the Morse moves; Lewark–Lobb, *Upsilon-like concordance invariants from sl_n knot cohomology*,
Proposition 4.9, for connected cobordisms between knots), from the Frobenius identities of
EquivariantGlNLinkHomology §5.4 and the behaviour of Reidemeister maps there. Prove that for a
constant coefficient system the movie maps are filtered of degree `(N − 1)χ` for the quantum
filtration of EquivariantGlNLinkHomology §6.1, being base changes of maps of that quantum degree.

*Needs:* §§5.4, 6.2; EquivariantGlNLinkHomology §§5.3–5.4, 6.1.

### 9.2 Slice-genus bounds for the filtration degrees

For `P` with simple roots, prove that for connected cobordisms of genus `g` between knots
`|j_r(K₀) − j_r(K₁)| ≤ 2(N − 1)g` for `1 ≤ r ≤ N`, from the filtered cobordism maps of degree
`(N − 1)χ = −2(N − 1)g` and §9.1, and hence that `|j_r(K) − (2r − N − 1)| ≤ 2(N − 1)g_s(K)`
(Lewark–Lobb, *New quantum obstructions to sliceness*, Theorem 1.1, in the mirror convention
there; Lobb, *A slice genus lower bound*, Theorem 1.1). Prove that the filtration degrees do not
depend on the orientation of the knot, `j_r(K^r) = j_r(K)` for the reverse `K^r`, by refining the
reversal isomorphism of EquivariantGlNLinkHomology §4.1 to a filtered isomorphism for the quantum
filtration of its §6.1 (Wu, *Generic deformations*, Corollary 1.5, which states the isomorphism as
filtered in the matrix factorization model). Hence the first bound holds for every connected
orientable genus-`g` surface in `S³ × [0, 1]` bounded by the two knots, whatever orientations it
induces on them: with the orientation whose incoming end is `K₀`, it is a cobordism from `K₀` to
`K₁` or to `K₁^r`. This is the bound that `TauCeti.cobordismDistance`, which sees only the images
of the knots, measures.

*Needs:* §§8.3, 9.1; EquivariantGlNLinkHomology §§4.1, 6.1, 7.1; KhovanovHomology §§7.1, 7.5;
GeometricTopology Layer 6.1; Tau Ceti `TauCeti.KnotCobordism`, `TauCeti.cobordismDistance`,
`TauCeti.sliceGenus`.

### 9.3 The invariants `s_N`

For `P = xᴺ − 1`, prove that the filtered homology of every knot is that of the unknot shifted by
an even integer, written `(N − 1)·s_N(K)`: `j_r(K) = (N − 1)s_N(K) + 2r − N − 1` (Lobb, *A note on
Gornik's perturbation of Khovanov–Rozansky homology*, Theorem 1.3, whose proof bounds
`j_N − j_1` by the saddle cobordism from `K ⊔ U` to `K` (its Propositions 2.9 and 2.10)). Prove
that `s_N` is a homomorphism from the smooth concordance group to `(2/(N − 1))ℤ` (Lobb, Theorem
1.7, with the value group of Lewark's normalization), a slice-torus invariant:
`|s_N(K)| ≤ 2g_s(K)` (Lobb, Corollary 1.4) and `s_N(K) = n − O + 1 = 2g_s(K)` for a knot with a
positive diagram of `n` crossings and `O` Seifert circles (Lobb, Corollary 1.4; Lobb, *A slice
genus lower bound*, §5.4). The normalization is Lewark's, `s_N = s'_N/(1 − N)` with `s'_N` the
shift in the matrix factorization convention (Lewark, Proposition 2.6). Deduce, with
GeometricTopology §4.11's braid presentation of `T(p, q)`, `s_N(T(p, q)) = (p − 1)(q − 1)` and,
with the upper bound from the Seifert surface of the positive braid closure (GeometricTopology
§4.3), the Milnor conjecture `g_s(T(p, q)) = (p − 1)(q − 1)/2` for coprime `p, q ≥ 2`. The
deduction uses only the *slice-torus bounds* of a real-valued knot invariant `ν`: `ν` vanishes on
the unknot, `|ν(K₀) − ν(K₁)| ≤ 2g` whenever `K₀` and `K₁` cobound a connected orientable genus-`g`
surface in `S³ × [0, 1]`, whatever orientations it induces on them, and `ν(T(p, q)) = (p − 1)(q − 1)`
for coprime `p, q ≥ 1` (`IsSliceTorusBound`). The product annulus joins a knot `K` to its reverse,
so these bounds include `ν(K^r) = ν(K)`. Prove the Milnor conjecture for every `ν` with these
bounds (`sliceGenus_torusKnot_of_isSliceTorusBound`) and apply it to `s_N`, which has them (the
cobordism bound by §9.2 and the formula for `j_r`, the torus-knot values above), a proof for every
`N ≥ 2`; the proof through `τ` (CombinatorialHeegaardFloer §§3.7, 3.10) is another route in the
library. Deduce from Lewark's slice-torus theory: for
quasi-positive knots `s_N = 2g_s` (Lewark, Proposition 5.6), the sharper slice-Bennequin
inequality (Lewark, Theorem 5), and for alternating knots `s_N` equals Rasmussen's invariant,
determined by the signature (Lewark, Corollary 5.9).

*Needs:* §9.2; EquivariantGlNLinkHomology §§4.2, 7.1; GeometricTopology §§4.3, 4.11, Layer 6.1;
Tau Ceti `TauCeti.torusKnot`, `TauCeti.unknot`, `TauCeti.BraidWord.closure`,
`TauCeti.OrientedPDCode.seifertState`.

**Checks.**
- The right-handed trefoil, a positive diagram with `n = 3`, `O = 2`: `s_N = 2`, so the filtration
  degrees are those of the unknot shifted by `2(N − 1)`; at `N = 2` they are `1` and `3`, that is
  `s − 1` and `s + 1` with Rasmussen's `s = 2` (§9.4). The genus-one cobordism from the trefoil to
  the unknot moves every `j_r` by exactly `2(N − 1)`, so the bound of §9.2 is attained.

### 9.4 The rank-two case

Let `s(K)` be Rasmussen's invariant over `ℚ`: one more than the least filtration degree of a
nonzero class in the two-dimensional `H⁰` of Khovanov's cube of resolutions with Lee's Frobenius
algebra `ℚ[X]/(X² − 1)`, filtered by quantum degree (Rasmussen, *Khovanov homology and the slice
genus*, §3), that is, of the Bar-Natan complex of §7.2 with `e₁ ↦ 0`, `e₂ ↦ −1`, evaluated by
Foams §1.3. Prove `s_2 = s`: the chain-level comparison of the gl(2) foam complex with Khovanov's
Bar-Natan complex (§§7.1–7.2), base changed along the Lee specialization `e₁ ↦ 0`, `e₂ ↦ −1`
(§7.4), is an isomorphism of complexes preserving both degrees, hence a filtered isomorphism
between `⟦K⟧` at `P = x² − 1` over `ℚ` and Lee's complex. Deduce that for every separable
quadratic `P` over `ℂ` the filtration degrees of EquivariantGlNLinkHomology §7.1 are `s − 1` and
`s + 1` (Lewark–Lobb, *New quantum obstructions*, Theorem 1.2, which states `j₁ = 2s − 1`,
`j₂ = 2s + 1` in its normalization and attributes the result to Mackaay–Turner–Vaz), since over `ℂ`
every separable quadratic is an affine change of variable of `x² − 1` (EquivariantGlNLinkHomology
§§1.2, 1.4, 6.3). The sources of this layer work over `ℂ`; Rasmussen's invariant over fields of
positive characteristic is not a target here.

*Needs:* §§7.1–7.2, 7.4, 9.3; EquivariantGlNLinkHomology §§1.2, 1.4, 6.3, 7.1; Foams §1.3.

### 9.5 Reduced, colored and sloped invariants, and the equivariant summand

- *Reduced invariants.* For `P` with simple roots and a root `α`, prove that the reduced invariant
  `s̃_{P,α}` of EquivariantGlNLinkHomology §7.2 is a slice-torus invariant (Lewark–Lobb, *New
  quantum obstructions*, Theorem 2.8), equal to `s_N` on quasi-positive, quasi-negative and
  homogeneous knots (their Theorem 2.18), and that `s̃_{xᴺ − x, 0}` takes even integer values
  (their Theorem 2.22: integer values in their normalization, which is `−1/2` times this one).
  Prove that the averaged invariant `(j_1 + ⋯ + j_N)/(2N(N − 1))` is a quasi-homomorphism (their
  Proposition 2.15).
- *Colored invariants.* For Wu's invariant `s_P^{(m)}` of EquivariantGlNLinkHomology §7.2, prove
  `|s_P^{(m)}(K)| ≤ 2m(N − m)g_s(K)` (Wu, *Generic deformations of the colored sl(N)-homology for
  links*, Theorem 1.17), the symmetries `s_P^{(m)} = s_P^{(N−m)}`, invariance under reversal and
  sign change under mirror (Wu, Corollary 1.15), vanishing on amphicheiral knots (Wu, Corollary
  1.16) and the Bennequin bound (Wu, Theorem 1.18).
- *The invariant `ℷ_N`.* `ℷ_N` of EquivariantGlNLinkHomology §7.2 is Lewark–Lobb's function
  `ℷ_N(K) : [0, 1] → ℝ` as they define it, with no change of normalization. Prove that it is a
  quasi-homomorphism, `|ℷ_N(K₁ # K₂)(t) − ℷ_N(K₁)(t) − ℷ_N(K₂)(t)| ≤ 2t` (Lewark–Lobb,
  *Upsilon-like concordance invariants*, Theorem 1.4); that `−2` times its right derivative at `0`
  is a slice-torus invariant in the sense of this layer (their Theorem 1.5, which states that the
  derivative itself is one for their Definition 1.1: `|μ(K)| ≤ g_s(K)` and
  `μ(T(p, q)) = −(p − 1)(q − 1)/2`); the genus bounds `|ℷ_N(K)(t)| ≤ t·g_s(K)` and
  `|ℷ_N(K₀)(t) − ℷ_N(K₁)(t)| ≤ t·g` for a connected genus-`g` cobordism from `K₀` to `K₁`, for
  `0 < t ≤ 1` (their Theorem 1.7 and Proposition 1.8); and `ℷ_2(K)(t) = −s(K)t/2` for Rasmussen's
  `s` of §9.4 (their Proposition 1.9).
- *The equivariant invariant.* For the `U(N)`-equivariant theory over `ℂ ⊗ Λ_N`, prove that the
  complex of a knot is the direct sum of an acyclic complex and finitely many indecomposable
  non-acyclic summands, link invariants, exactly one of Euler characteristic `1`, the summand
  `S_N(K)` (Lewark–Lobb, *Upsilon-like concordance invariants*, Proposition 5.2 and Definition
  5.3), and that a connected genus-`g` cobordism induces a nonzero map of degree `Ng` between
  these summands, an isomorphism for `g = 0`, with `S_N(K # K')` a summand of
  `S_N(K) ⊗ S_N(K')` (their Theorem 5.5, in their grading). Every invariant of this layer for
  `1`-labelled knots is determined by `S_N(K)`.

*Needs:* §§9.1–9.4; EquivariantGlNLinkHomology §§4.1–4.2, 5.3–5.4, 6.1–6.3, Layer 7.

**Checks.**
- The right-handed trefoil `T(2, 3)` at `N = 2`: `s = 2`, so `ℷ_2(T(2, 3))(t) = −t` and its right
  derivative at `0` is `−1`; `−2` times it is `2 = (2 − 1)(3 − 1) = s_2(T(2, 3))`, the value a
  slice-torus invariant of this layer takes, whereas the derivative itself is `−1`. The genus bound
  is sharp there: `|ℷ_2(T(2, 3))(t)| = t = t·g_s(T(2, 3))`.

### Examples

- The unknot, the trefoils (`s_N = ±2`), the figure-eight knot (`s_N = 0`, alternating with
  signature `0`), `T(2, 5)` (`s_N = 4`), `T(3, 4)` (`s_N = 6`), and the knot `12n₃₄₀` with
  `s_2 = 0` and `s_3 = 1` (Lewark, Example 6.5), on which `s_3` is not an even integer.

### Dependencies

Layers 6–8. EquivariantGlNLinkHomology Conventions 7–8, §§1.2, 1.4, 4.1–4.2, 5.3–5.4, 6.1–6.3,
Layer 7. KhovanovHomology §§7.1, 7.5. GeometricTopology §§4.3, 4.11, Layer 6.1. Foams §1.3. Tau
Ceti: knot cobordisms, cobordism distance, slice genus, torus knots, the unknot, braid closures,
Seifert states.

## Scope and ownership

This roadmap is the functoriality component of the four-roadmap programme for type A
functoriality named in Foams' scope section, for every rank `N` and every coloring by labels in
`{1, …, N}`. It owns: the split specialization fixed for scalar computations and the consequences
of Foams' relations listed in §0.3 (Layer 0); the strict DG and homotopy canopolis of complexes
over the foam disk categories at every rank, with its comparison to the totalized complexes of
EquivariantGlNLinkHomology and the naturality of Gaussian elimination under its multifunctors
(Layer 1); the DG model of the colored tangle complexes (§2.2); the normalization of the Reidemeister equivalences by simple
resolutions and its integrality (§§3.1, 4.3–4.4); the colored movie category and the movie functor,
functoriality up to scalars and the computation of the scalars (Layer 5); the geometric functors on
colored tangle cobordisms and links in `ℝ³`, with bidegrees, naturality in the coefficients,
monoidality and closed-surface values (Layer 6); the rank-two layer: the Bar-Natan–foam equivalence,
the comparison with Khovanov homology and its sign fix, the `T`-family with its Khovanov and Lee
specializations, the rank-two closed-surface values, and the view from behind on webs, foams,
complexes, tangle complexes, movies and link cobordisms, with the mirror identity for gl(2) foam
evaluation (Layer 7); the functor on `1`-labelled links in abstract 3-balls and 3-spheres with the
sweep-around move at every rank (Layer 8); and the concordance properties of the filtration
invariants of EquivariantGlNLinkHomology: the behaviour of the Lee generators under cobordisms, the
slice-genus bounds of the `j_r`, Lobb's `s_N` with the positive-knot theorem and the Milnor
conjecture, the comparison `s_2 = s` over `ℚ`, the slice-torus and genus bounds of the reduced,
colored and `ℷ_N` invariants, and the equivariant summand `S_N` (Layer 9).

Outside this roadmap, with the reason:

- *The sweep-around move and functoriality in `S³` for colored links.* Morrison–Walker–Wedrich
  prove the sweep-around move for `1`-labelled links: their crossing complexes (2.3) and the
  almost-braid-closure argument of their §3 treat `1`-labelled crossings only, and the colored case
  is not proved in the literature cited here. Layer 8 is therefore stated for `1`-labelled links;
  §8.1 holds for colored links, and a colored sweep-around theorem would extend §8.3 verbatim.
- The complexes over the foam disk categories with totalized insertion, Gaussian elimination and
  homology functors, colored tangle diagrams, the colored complexes, their invariance, Euler
  characteristics, symmetries and reduced theories, the split deformation theory, spectral
  sequences and the definitions of the filtration invariants of knots (the
  EquivariantGlNLinkHomology roadmap, Layers 1–7, which Layers 0–4 and 9 here consume).
- The reflection of the time direction (Foams' spatial duality), which reverses composition; a
  view from behind for `N ≥ 3`, where seams of other types make the sign of the mirror identity
  depend on more than the seam circles; knotted webs and foams embedded in four-space;
  homotopy-coherent refinements of the functor; Lee homology of links, its spectral sequence, the
  Rasmussen invariant and the rank-two Frobenius extensions `A_{h,t}` in general, with their split
  separable case, and Rasmussen's invariant over every field (the EquivariantKhovanovHomology
  roadmap, built on KhovanovHomology's formal complexes);
  arc algebras and tangle bimodules (the KhovanovArcAlgebras roadmap); annular theories (the
  AnnularKhovanovHomology roadmap); and skein lasagna modules (the SkeinLasagnaModules roadmap).

**Downstream consumers.**

- The EquivariantKhovanovHomology roadmap consumes the equivalence of Bar-Natan's category with
  the gl(2) foam category of §7.1, for its splitting of complexes, the invariants `s_N` and the
  comparison `s_2 = s` over `ℚ` of §§9.3–9.4, for its comparison of `s^ℚ` with `s_2`, and the
  deduction of the Milnor conjecture from the slice-torus bounds of §9.3, which it applies to
  Rasmussen's invariant over every field.
- The KhovanovArcAlgebras roadmap consumes the equivalence of Bar-Natan's category with the gl(2)
  foam category of §7.1, for its comparison of gl(2) web algebras with Khovanov's arc algebra, and
  the chain-level comparison of §7.2, for its tangle bimodules on gl(2) tangle complexes.
- The SkeinLasagnaModules roadmap consumes, at every `N`, the circle algebra and closed-surface
  values of §§0.2 and 6.3, the functor and monoidality of §6.2, the functor on links in abstract
  3-balls and 3-spheres with the sweep-around move and the monoidality of §§8.1–8.3 (its instance
  of an abstract functorial link homology), and the filtered movie maps of §9.1 for constant
  coefficient systems, whose argument it uses over every ring concentrated in degree `0`; at
  `N = 2` it also consumes the simple resolutions of §4.3, the comparison with Khovanov homology of
  §§7.1–7.3, and the circle algebra, `T`-family and closed-surface values of §§7.4–7.5.
- The TensorProductAlgebrasAndKnotHomology roadmap consumes the foam relations of §0.3 and the
  colored tangle complexes of Layer 2, for its comparison of Webster's knot homology with colored
  gl(N) homology.
- The AnnularKhovanovHomology roadmap consumes the relations of §0.3, the envelopes, complexes,
  homotopy canopolis and Gaussian elimination of §§1.1–1.3, the tangle diagrams of §2.1, the local
  Reidemeister equivalences of §3.1, and the Bar-Natan–foam equivalence and chain-level comparison
  of §§7.1–7.2. Its reflection of the Bar-Natan 2-category (its §5.2) is the view from behind of §7.6 on
  foams whose facets are all `1`-labelled, where the twisted mirror carries no sign, and its
  reflected tangle diagrams are those of §7.7 with all labels `1`; it needs no isomorphisms `θ_D`,
  because its differentials are saddles rather than zip and unzip foams.

**Owned elsewhere and consumed.** Foams owns the gl(N) foam evaluation, state modules, the circle
algebras with their Frobenius structure and coefficient change, the monoidal 2-categories and their
duality, the compiler and the canopolis, the Bar-Natan categories and KH4. EquivariantGlNLinkHomology
owns the universal ring and its specializations, the split decompositions of circle algebras, the
additive envelopes, complexes with totalized planar insertion, Gaussian elimination and homology
functors, colored tangle diagrams, the crossing complexes, colored tangle complexes and their
homology, the Reidemeister equivalences up to homotopy, symmetries and reduced homology, idempotent
colorings and the splitting of complexes in split specializations, the generalized Lee theorem,
the quantum filtration and spectral sequences, and the filtration invariants of knots as knot
invariants.
KhovanovHomology owns tangle diagram carriers (§1.6), the ordinary Khovanov complexes and homology,
planar insertion of formal complexes (§3.6), smooth-link invariance (§4.6), the collared cobordism
category, affine chart, movies and movie presentation theorem (§§7.1–7.5), the Euler count (§7.6)
and the projective functor (§7.8). KnottedSurfaceMovies owns tangle cobordisms in products, diagram
movies on surfaces, the movie relations and their gluing, and the relative movie presentation and
completeness theorems, including the case of tangles in a ball (its Layers 1–4). DGAInfinity owns DG
categories, their tensor products, shift and additive closures and twisted objects.
DiagrammaticCoherence owns geometric tangles, their generic one-parameter families and the crossing
convention (§§1.1–1.4). GeometricTopology owns collars, tubular neighbourhoods, the topology of
diffeomorphism groups, isotopy extension, braid closures, the Wirtinger presentation, the
concordance group and slice genus, Seifert's algorithm and torus knots. CombinatorialHeegaardFloer
owns `τ` and its proof of the Milnor conjecture, a second route beside §9.3.

## Exact supplier contracts

### From Mathlib

- *Algebra.* `MvPolynomial`, `MvPolynomial.eval₂Hom`, `MvPolynomial.esymm`, `Polynomial`,
  `Localization.Away`, `ModuleCat`, `ModuleCat.extendScalars`.
- *Categories and complexes.* `CategoryTheory.Mat_`, `CategoryTheory.Idempotents.Karoubi`,
  `CategoryTheory.Preadditive`, `CategoryTheory.Quotient`, `CochainComplex`, `ComplexShape.up`,
  `HomologicalComplex₂.total`, `HomologicalComplex.homology`, `Homotopy`, `HomotopyEquiv`,
  `HomotopyEquiv.toHomologyIso`, `HomotopyCategory`, `CochainComplex.mappingCone`, and the monoidal
  structure on homological complexes of `Mathlib/Algebra/Homology/Monoidal.lean`.
- *Geometry.* Smooth diffeomorphisms (`Diffeomorph`), `fderiv`, `ContinuousLinearMap.det`,
  `EuclideanSpace`.

### From Tau Ceti

- `TauCeti.OrientedPDCode`, `TauCeti.OrientedPDCode.Component`, `TauCeti.PDCode.IsPlanar`,
  `TauCeti.OrientedPDCode.crossingSign`, `TauCeti.OrientedPDCode.khovanovComplex`,
  `TauCeti.OrientedPDCode.khovanovHomology` and
  `TauCeti.OrientedPDCode.khovanovEulerChar_eq_mul_eval₂_jonesPolynomial`, for diagrams and the ordinary
  theory.
- `TauCeti.Khovanov.coalgebra`, for the dual-number Frobenius algebra at `T = 0`.
- `TauCeti.Contraction` and `TauCeti.Contraction.homotopyEquiv`, the contraction carrier in which
  §1.3 transports the Gaussian elimination of EquivariantGlNLinkHomology §1.5 to `Kom(b)`.
- `TauCeti.Diffeotopy`, `TauCeti.Diffeotopy.final` and `TauCeti.SmoothLinkEmbedding`, for Layer 8.
- `TauCeti.SmoothCircleEmbedding`, `TauCeti.finrank_euclideanSpace_fin_succ_fact`,
  `TauCeti.KnotCobordism`, `TauCeti.cobordismDistance`, `TauCeti.sliceGenus`, `TauCeti.torusKnot`,
  `TauCeti.unknot`, `TauCeti.BraidWord.closure` and `TauCeti.OrientedPDCode.seifertState`, for
  Layer 9.
- `TauCeti.DGCategory`, `TauCeti.DGShiftClosure`, `TauCeti.DGAdditiveClosure`,
  `TauCeti.DGTwistedObject`, `TauCeti.DGTwistedObject.IsOneSided`, `TauCeti.tensorEnrichedCategory`,
  `TauCeti.dgComp_dgTensorHom`, `TauCeti.DGNatTrans`, `TauCeti.DGHomotopyCategory` and
  `CategoryTheory.EnrichedFunctor.mapDGHomotopyCategory`, for the DG canopolis of §1.2.

### From other roadmaps

| Supplier and section | Contract consumed | Used in |
| --- | --- | --- |
| [Foams, §0.1](../Foams/README.md) | Mirror reversal of cyclic orders on webs, extended in §7.6 to prefoams | §7.6 |
| [Foams, §§0.8, 1.1–1.4, 2.1, 2.6–2.8, 2.10–2.11](../Foams/README.md) | Frobenius reconstruction, gl(N) evaluation, Bar-Natan evaluation, ordinary Khovanov specialization, state modules, local relations, planar reduction, freeness, specialization, circle algebras | Layer 0, §§1.4, 6.3, 7.4, 7.6, 9.4 |
| [Foams, Layers 3–5, §§6.1, 7.1–7.4](../Foams/README.md) | `NFoam`, formal shifts, Bar-Natan categories, duality, elementary foams, canopolis, cut equivalences, KH4 | Layers 1, 5, 7 |
| EquivariantGlNLinkHomology, Conventions 2–6, §§1.1, 1.3 | The universal ring, specializations as monic polynomials, grading, Koszul and reordering conventions, split separable polynomials and the split decomposition of circle algebras | Conventions, Layer 0, §4.1 |
| EquivariantGlNLinkHomology, §1.5 | Additive envelopes and their Karoubi completion with planar insertion and scalar change, complexes with totalized insertion, Gaussian elimination, homology functors | Layer 1 |
| EquivariantGlNLinkHomology, §§2.1–2.3, 3.1–3.2 | Colored tangle diagrams, crossing complexes, colored tangle complexes and homology `KhR_N`, integral Reidemeister equivalences up to homotopy, invariance | Layers 2–3 |
| EquivariantGlNLinkHomology, §3.3 | The fork-compatible normalization of crossing complexes and its comparison isomorphism with the normalization of §2.2 | §4.3 |
| EquivariantGlNLinkHomology, §§5.1–5.2 | Idempotent colorings, splitting of crossing and tangle complexes, diagonality of Reidemeister equivalences, for split separable polynomials | Layer 4 |
| EquivariantGlNLinkHomology, Conventions 7–8, §§1.2, 1.4, 4.1–4.2, 5.3–5.4, 6.1–6.3, Layer 7 | Knots in `S³`, normalizations, changes of variable, the rank-two layer, reversal, mirror and reduced homology, the generalized Lee theorem and its generators, the quantum filtration, spectral sequences, generic deformations, the filtration invariants `j_r`, `s̃_{P,α}`, `s_P^{(m)}`, and `ℷ_N` in Lewark–Lobb's normalization | Layer 9 |
| [DGAInfinity, §§1.2, 5.2, 5.4](../DGAInfinity/README.md) | DG categories, functors and natural transformations, tensor products of DG categories, shift and additive closures, one-sided twisted objects, `H⁰` | §1.2 |
| [KhovanovHomology, §§1.6, 1.8, 3.6–3.7](../KhovanovHomology/README.md) | Open models of tangle diagrams, local planar calculus, formal complexes and closed evaluation | Layers 2, 7 |
| [KhovanovHomology, §4.6](../KhovanovHomology/README.md) | Smooth-link invariance pattern | §§3.2, 6.2 |
| [KhovanovHomology, §§7.1–7.6, 7.8, 8.4](../KhovanovHomology/README.md) | Collared link cobordisms, affine chart, movies and movie moves, movie presentation, Euler count, projective functor, general position | Layers 5, 6, 7, 8, 9 |
| KnottedSurfaceMovies, §§1.2, 3.1, 4.1–4.2, 4.4–4.5 | Tangle cobordisms in `D² × I × [0, 1]`, diagram movies and movie relations, planar insertion, the relative movie theorem for tangles in a ball, traces of paths | §§5.1, 6.1, 8.1 |
| [DiagrammaticCoherence, §§1.1, 1.4](../DiagrammaticCoherence/README.md) | Geometric tangles, the positive crossing | §§2.1, 6.1 |
| [GeometricTopology, §§1.5, 3.1, 3.3, 4.2, 4.4](../GeometricTopology/README.md) | Tubular neighbourhoods, topology of `Diff`, isotopy extension, braid closures, Wirtinger presentation | Layer 8 |
| [GeometricTopology, §§4.3, 4.11, Layer 6.1](../GeometricTopology/README.md) | Seifert's algorithm, the braid presentation of `T(p, q)`, the concordance group and slice genus | Layer 9 |
| [DifferentialGeometry, Layer 2](../DifferentialGeometry/README.md) | Orientations of manifolds | Layer 8 |

## References

- [Ehrig–Tubbenhauer–Wedrich, *Functoriality of colored link homologies*, Proc. Lond. Math. Soc. 117 (2018), arXiv:1703.06691v2][etw].
- [Morrison–Walker–Wedrich, *Invariants of 4-manifolds from Khovanov–Rozansky link homology*, Geom. Topol. 26 (2022), arXiv:1907.12194v3][mww]; cited in the numbering of arXiv v3, which differs from v5 and the journal version (for example v3 Remark 2.4 and Corollary 3.16 are v5 Remark 2.2 and Corollary 3.14).
- [Blanchet, *An oriented model for Khovanov homology*, J. Knot Theory Ramifications 19 (2010), arXiv:1405.7246v1][bla]; cited in the arXiv numbering.
- [Beliakova–Hogancamp–Putyra–Wehrli, *On the functoriality of sl(2) tangle homology*, Algebr. Geom. Topol. 23 (2023), arXiv:1903.12194v2][bhpw]; cited in the arXiv v2 numbering.
- [Bar-Natan, *Khovanov's homology for tangles and cobordisms*, Geom. Topol. 9 (2005), arXiv:math/0410495v2][bn].
- [Bar-Natan, *Fast Khovanov homology computations*, J. Knot Theory Ramifications 16 (2007), arXiv:math/0606318v1][bn-fast].
- [Clark–Morrison–Walker, *Fixing the functoriality of Khovanov homology*, Geom. Topol. 13 (2009), arXiv:math/0701339v2][cmw].
- [Caprau, *sl(2) tangle homology with a parameter and singular cobordisms*, Algebr. Geom. Topol. 8 (2008), arXiv:0707.3051v2][cap].
- [Vogel, *Functoriality of Khovanov homology*, J. Knot Theory Ramifications 29 (2020), arXiv:1505.04545v3][vog].
- [Jacobsson, *An invariant of link cobordisms from Khovanov homology*, Algebr. Geom. Topol. 4 (2004), arXiv:math/0206303v2][jac].
- [Robert–Wagner, *A closed formula for the evaluation of foams*, Quantum Topol. 11 (2020), arXiv:1702.04140v3][rw].
- [Lobb, *A slice genus lower bound from sl(n) Khovanov–Rozansky homology*, Adv. Math. 222 (2009), arXiv:math/0702393v2][lobb-sg]; cited for Theorem 1.1, §3 and §5.4.
- [Lobb, *A note on Gornik's perturbation of Khovanov–Rozansky homology*, Algebr. Geom. Topol. 12 (2012), arXiv:1012.2802v2][lobb-note]; cited for Theorems 1.3, 1.7, Corollary 1.4, Propositions 2.9, 2.10.
- [Lewark, *Rasmussen's spectral sequences and the sl_N-concordance invariants*, Adv. Math. 260 (2014), arXiv:1310.3100v3][lew]; cited for the Definition of slice-torus invariants in §1, Theorem 5, Propositions 2.6, 5.6, Corollary 5.9, Example 6.5.
- [Lewark–Lobb, *New quantum obstructions to sliceness*, Proc. Lond. Math. Soc. 112 (2016), arXiv:1501.07138v2][ll-nqo]; cited for Theorems 1.1, 1.2, 2.8, 2.18, 2.22, Proposition 2.15.
- [Lewark–Lobb, *Upsilon-like concordance invariants from sl_n knot cohomology*, Geom. Topol. 23 (2019), arXiv:1707.00891v2][ll-ups]; cited for Theorems 1.4, 1.5, 1.7, 5.5, Propositions 1.8, 1.9, 4.9, 5.2, Definitions 1.1, 5.3.
- [Wu, *Generic deformations of the colored sl(N)-homology for links*, Algebr. Geom. Topol. 11 (2011), arXiv:1011.2254v2][wu]; cited for Theorems 1.17, 1.18, Corollaries 1.5, 1.15, 1.16.
- [Rasmussen, *Khovanov homology and the slice genus*, Invent. Math. 182 (2010), arXiv:math/0402131][ras]; cited for §3.
- [Mackaay–Turner–Vaz, *A remark on Rasmussen's invariant of knots*, J. Knot Theory Ramifications 16 (2007), arXiv:math/0509692v2][mtv]; the erratum added to v2 withdraws the proof of its Theorem 4.2 (equality of Rasmussen invariants over `ℚ` and over `𝔽_p`); this roadmap uses only the characteristic-zero statement, through Lewark–Lobb, Theorem 1.2.
- Bondal–Kapranov, *Enhanced triangulated categories*, Math. USSR Sb. 70 (1991), 93–107.
- [Keller, *Deriving DG categories*, Ann. Sci. ÉNS 27 (1994), 63–102][kel].

[etw]: https://arxiv.org/abs/1703.06691v2
[mww]: https://arxiv.org/abs/1907.12194v3
[bla]: https://arxiv.org/abs/1405.7246v1
[bhpw]: https://arxiv.org/abs/1903.12194v2
[bn]: https://arxiv.org/abs/math/0410495v2
[bn-fast]: https://arxiv.org/abs/math/0606318v1
[cmw]: https://arxiv.org/abs/math/0701339v2
[cap]: https://arxiv.org/abs/0707.3051v2
[vog]: https://arxiv.org/abs/1505.04545v3
[jac]: https://arxiv.org/abs/math/0206303v2
[rw]: https://arxiv.org/abs/1702.04140v3
[kel]: http://www.numdam.org/item/ASENS_1994_4_27_1_63_0/
[lobb-sg]: https://arxiv.org/abs/math/0702393v2
[lobb-note]: https://arxiv.org/abs/1012.2802v2
[lew]: https://arxiv.org/abs/1310.3100v3
[ll-nqo]: https://arxiv.org/abs/1501.07138v2
[ll-ups]: https://arxiv.org/abs/1707.00891v2
[wu]: https://arxiv.org/abs/1011.2254v2
[ras]: https://arxiv.org/abs/math/0402131
[mtv]: https://arxiv.org/abs/math/0509692v2
