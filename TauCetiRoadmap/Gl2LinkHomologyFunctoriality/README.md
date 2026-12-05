# Roadmap: gl(2) link homology and its functoriality

**Summary.** Khovanov homology is functorial under link cobordisms only up to an overall sign:
a smooth oriented surface `Σ ⊂ ℝ³ × [0, 1]` between two links induces a map of Khovanov
homologies which is well defined up to `±1`. Building the theory from gl(2) webs and foams
instead of plane curves and surfaces removes the sign. This roadmap constructs that theory, with
the equivariant coefficients `Λ₂ = ℤ[e₁, e₂]` of the Foams roadmap, and proves that it is an honest
functor, first on tangles and tangle cobordisms in a ball, then on links and link cobordisms in
`S³ × [0, 1]`.

To an oriented tangle diagram whose components are labelled `1` or `2` it assigns a bounded
complex of gl(2) webs and foams, by gluing crossing complexes into planar disks. A crossing of two
`1`-labelled strands contributes the two-term complex whose terms are the oriented smoothing and
the web in which the two strands merge into a `2`-labelled edge and split again; the differential
is the zip or unzip foam. The headline theorems are these.

- *Strict planar structure.* Complexes over the foam disk categories form a DG canopolis: each
  planar diagram acts by a DG multifunctor, a multilinear map of Hom complexes, with units,
  substitution of diagrams and the Koszul interchange law holding as equalities; only relabelling of
  inputs is a specified isomorphism. Reidemeister and movie relations hold up to homotopy.
- *View from behind.* Reflecting the projection plane and exchanging over and under at every
  crossing acts on webs, on foams (with a sign `(−1)^(χ(F₂) − χ(W₂))` read off from the `2`-labelled
  facets and edges) and on complexes as a strict DG involution of the planar structure. It matches
  the tangle complexes up to explicit sign isomorphisms and the movie functor up to these
  isomorphisms, with no further sign for `1`-labelled movies.
- *Invariance.* Tangle diagrams related by Reidemeister moves have chain homotopy equivalent
  complexes, by specified equivalences, over `Λ₂` and hence over every commutative ring `R` with a
  ring map `Λ₂ → R`.
- *Functoriality without signs.* Assigning foams to births, deaths and saddles and the specified
  equivalences to Reidemeister moves defines a functor from tangle diagrams and movies, modulo the
  Carter–Saito movie moves, to the bounded homotopy category of the foam disk categories,
  compatible with planar gluing. For links this gives a functor from links in `ℝ³` and link
  cobordisms up to boundary-fixed isotopy to `R`-modules, with no sign ambiguity. When `R` is
  graded and `Λ₂ → R` is homogeneous the modules are bigraded and the map of `Σ` has bidegree
  `(0, χ(Σ))`.
- *Comparison.* For every planar oriented link diagram `D` and every commutative ring `R`, the
  gl(2) homology at `e₁ = e₂ = 0` is isomorphic to ordinary Khovanov homology `Khⁱʲ(D; R)`, and the
  isomorphisms carry the gl(2) cobordism maps to the Khovanov cobordism maps up to sign. The gl(2)
  theory thus fixes the sign of Khovanov's projective functor.
- *Links in `S³`.* The theory satisfies the sweep-around move: the cobordism given by sweeping a
  strand of a link once around the point at infinity induces the identity. Hence link homology
  is a functor on links in oriented 3-manifolds diffeomorphic to `S³` and link cobordisms in
  oriented 4-manifolds diffeomorphic to `S³ × [0, 1]`, up to isotopy rel boundary.
- *Coefficients.* Everything is natural in the coefficient ring. The family that specializes
  `e₁ ↦ 0`, `e₂ ↦ −T` has circle algebra `R[T][X]/(X² − T)`; at `T = 0` it is Khovanov's theory and
  at `T = 1`, when `2` is invertible, Lee's deformation, in which the scalar relating the two
  sides of each movie move can be read off on a single "simple resolution". The standard closed
  surfaces evaluate explicitly: the standard surface of odd genus `g` gives `2^g T^((g−1)/2)`, and
  that of even genus gives `0`.

The [Foams](../Foams/README.md) roadmap supplies the gl(N) foam monoidal 2-category, its circle
algebras, its disk categories (canopolis) and its Bar-Natan categories; this roadmap is the
link-homology component of the four-roadmap programme for type A functoriality described there,
for rank `N = 2`. The
[KhovanovHomology](../KhovanovHomology/README.md) roadmap supplies the tangle diagram carriers,
the ordinary Khovanov complexes it is compared with and the category of collared link cobordisms,
and the KnottedSurfaceMovies roadmap the movie presentation and completeness theorems for tangle
cobordisms in a ball and their canopolis structure. [DiagrammaticCoherence](../DiagrammaticCoherence/README.md)
supplies geometric tangles and the pinned crossing convention, and [GeometricTopology](../GeometricTopology/README.md) collars, tubular
neighbourhoods and isotopy extension. The functor built here is the input of the
SkeinLasagnaModules roadmap, and its complexes and Gaussian elimination are used by the
AnnularKhovanovHomology roadmap. Its `T`-family is the sign-fixed gl(2) form of the graded Lee
theory `F[t]`, `h = 0`, of the EquivariantKhovanovHomology roadmap, which owns Lee's theorem and
Rasmussen's invariant.

Layer 0 fixes the coefficients and the gl(2) foam input; Layer 1 builds the DG canopolis of
complexes over the foam disk categories and the view from behind. Layer 2 defines the tangle
complexes and Layer 3 proves Reidemeister invariance. Layer 4 develops the Lee specialization and
simple resolutions, Layer 5 the movie functor and the computation of its scalars, and Layer 6 its
geometric form for tangles and links in `ℝ³`. Layer 7 compares with ordinary Khovanov homology, and
Layer 8 passes from `ℝ³` to `S³`.

## How to read the build

Layers 0 and 1 are algebraic and depend only on Foams, DGAInfinity's DG vocabulary, Mathlib and Tau
Ceti; §1.2 fixes exactly which equalities are strict, and every later layer uses only those. Layer 2
adds the combinatorial tangle diagrams of KhovanovHomology §1.6 and the planar operations of Foams
§7.2. Layers 3–5 are the core: Reidemeister equivalences with a specified normalization, the Lee
simple resolutions that fix that normalization, and the movie functor following Bar-Natan's strategy
(functoriality up to a scalar, by a rank-one argument) and Blanchet's (computing the scalar in the
Lee specialization). Layer 5 is entirely combinatorial: its source is a category of diagram movies
modulo the movie moves. Layer 6 is the only place where geometric surfaces enter Layers 0–7: it
applies the movie presentation theorems to obtain functors on tangle cobordisms in `D² × [0, 1] ×
[0, 1]` and link cobordisms in `ℝ³ × [0, 1]`. Layer 7 can be built as soon as Layer 2 exists for its
chain-level comparison, and needs Layer 6 for cobordism maps. Layer 8 proves the sweep-around move
by a chain-level argument on almost braid closures and then extends the functor to abstract 3-balls
and 3-spheres. Each subsection's *Needs:* line lists its inputs.

## Conventions

| Item | Convention |
| --- | --- |
| Rank and labels | gl(N) with `N = 2`. Tangle components are labelled `1` or `2`; webs use labels `0`, `1`, `2`, with `0`-labelled edges erased (Foams §2.2) and webs or foams carrying a label above `2` zero (Foams §2.3, §4.1) |
| Normalization | Foams' unit `σ = 1`, the normalization of Ehrig–Tubbenhauer–Wedrich |
| Equivariant ring | `Λ₂ = ℤ[e₁, e₂]`, `e₁` of foam degree `2`, `e₂` of foam degree `4` (Foams' `Λ_N` at `N = 2`) |
| Coefficients | A commutative ring `R` with a ring map `φ : Λ₂ → R` (Foams' specialized gl(N) instance). The `T`-family is `φ_T : Λ₂ → ℤ[T]`, `e₁ ↦ 0`, `e₂ ↦ −T`, and its scalar extensions `R[T]`; Khovanov is `T = 0`; Lee is `T = 1` over a ring in which `2` is a unit |
| Circle algebras | A `1`-labelled circle has state module `A{−1}` with `A = Λ₂[x]/(x² − e₁x + e₂)`; a `2`-labelled circle has state module `Λ₂` (Foams §2.11 at `N = 2`). Under `φ_T`, `A` becomes `R[T][X]/(X² − T)` |
| Bar-Natan parameters | `A = R[X]/(X² − hX − t)` with `h = e₁`, `t = −e₂`, the convention of Beliakova–Hogancamp–Putyra–Wehrli |
| Foam degree | Foams' internal degree `d`: a dot (the decoration `x`) has degree `2`, a saddle degree `1`, a birth or death degree `−1`; Foams' shift `(M{a})_d = M_(d−a)` |
| Quantum degree | `j := −d`. Thus `x` and `X` lower quantum degree by `2`, `T` has quantum degree `−4`, and the unknot has homology in quantum degrees `±1`, with `1` in degree `+1`, as in KhovanovHomology. The quantum shift `⟨k⟩` of KhovanovHomology (raising quantum degrees by `k`) is Foams' `{−k}` |
| Complexes | Cochain complexes, shape `ComplexShape.up ℤ`, differential of cochain degree `+1` |
| Koszul signs | On a tensor product or a planar insertion with ordered inputs, `d(a ⊗ b) = da ⊗ b + (−1)^|a| a ⊗ db`, the sign of Mathlib's total complex and of KhovanovHomology §3.6. Ehrig–Tubbenhauer–Wedrich (Convention 3.1) use `(−1)^|b| da ⊗ b + a ⊗ db`; the two are identified by `a ⊗ b ↦ (−1)^(|a||b|) a ⊗ b` |
| Reordering | The isomorphism `A ⊗ B ≅ B ⊗ A` is `(−1)^(ab)` times the swap on `Aᵃ ⊗ Bᵇ`; the swap of foam objects is unsigned |
| Crossings | The positive crossing is the one of DiagrammaticCoherence §1.4, with sign `TauCeti.OrientedPDCode.crossingSign` `+1` on PD-codes. At a positive crossing of two `1`-labelled strands the oriented smoothing sits in cochain degree `0` and the merge–split web in degree `1`; at a negative one the merge–split web sits in degree `−1` and the oriented smoothing in degree `0` |
| Crossing shifts | Each differential of a crossing complex is a degree-zero morphism, and the overall shift of the `1`-labelled crossing complexes is the unique one for which the positive and the negative first Reidemeister curls are equivalent to the strand with no shift. The shifts of the other crossing complexes are those of Ehrig–Tubbenhauer–Wedrich (3-2), translated by the dictionary between their `q^m` and Foams' shifts which the `(1,1)` case fixes |
| View from behind | `r(x, y) = (−x, y)` on the disk, fixing the marked point `(0, −1)`; `ρ` on profiles, webs, operations and diagrams (with over and under exchanged); `m` the twisted mirror on foams and complexes (§1.5); `θ` the comparison isomorphisms of §2.4 |
| Composition | `f ≫ g` is first `f`, then `g`, for morphisms, chain maps and movies; in prose `g ∘ f := f ≫ g` |
| Cobordisms | Smooth oriented compact surfaces, collared at the ends; boundary orientation outward normal first, `∂Σ = −L₀ ⊔ L₁`; slices are read as `(time, link)` (KhovanovHomology, Conventions) |
| Bidegrees | Over `Λ₂`, and over `R` when `R` is graded and `φ` homogeneous (§1.4): homology `Khⁱʲ` in cochain degree `i` and quantum degree `j`, and a cobordism map has bidegree `(0, χ(Σ))`, equivalently foam degree `−χ(Σ)` |
| Points at infinity | `S³ ⊂ ℝ⁴` is the unit sphere, with point at infinity `(0, 0, 0, 1)` and the affine chart of KhovanovHomology §7.3 |

- Framings are not part of the data. With the normalization of the crossing shifts above, the
  complexes are invariant under every first Reidemeister move, so the theory is an invariant of
  oriented links and the framed variants used elsewhere differ from it only by a framing-dependent
  shift that this roadmap does not use.
- Names without a library prefix in backticks are declared in `Suggested.lean`, in the namespace
  `TauCetiRoadmap.Gl2LinkHomologyFunctoriality`. Every other target is described in prose.
- Suggested homes: `TauCeti/KnotTheory/Gl2/` for the complexes and functors,
  `TauCeti/CategoryTheory/` for the general complex results,
  `TauCeti/Algebra/Homology/Contraction/` for Gaussian elimination, and
  `TauCeti/Geometry/` for the diffeomorphism results of Layer 8.

## Layer 0: coefficients and the gl(2) foam input

### 0.1 The equivariant ring and its specializations

Take `Λ₂` to be Foams' `Λ_N` at `N = 2` with its weighted grading. Define the specialization
`φ_T : Λ₂ → ℤ[T]`, `e₁ ↦ 0`, `e₂ ↦ −T`, and grade `ℤ[T]` with `T` in foam degree `4`, so that
`φ_T` is homogeneous. Define the Khovanov specialization `Λ₂ → ℤ` (`e₁, e₂ ↦ 0`, equal to `φ_T`
followed by `T ↦ 0`) and the Lee specialization `Λ₂ → ℤ[1/2]` (`e₁ ↦ 0`, `e₂ ↦ −1`, equal to `φ_T`
followed by `T ↦ 1`), and the root presentation: over `ℤ[1/2]` the Lee specialization is
`e₁ ↦ λ₁ + λ₂`, `e₂ ↦ λ₁λ₂` for the ordered pair of roots `(λ₁, λ₂) = (1, −1)`. Fix this order once
and for all; Layer 4 uses it. Prove that each specialization is a ring map compatible with the
stated factorizations, and that `φ_T` and its scalar extensions are homogeneous; the Lee
specialization is not, and its targets are ungraded.

*Needs:* Mathlib `MvPolynomial`, `MvPolynomial.eval₂Hom`, `Polynomial`; Foams §0 (the ring `Λ_N`
and its grading).

**Checks.**
- The circle polynomial `x² − e₁x + e₂` specializes to `x² − T`, to `x²` at `T = 0` and to
  `x² − 1 = (x − 1)(x + 1)` in the Lee specialization. Sending `e₂ ↦ T` instead would give
  `x² + T`, whose Lee value `x² + 1` has no roots in `ℚ`.

### 0.2 The circle algebras and their Frobenius structure

Instantiate the circle algebras of Foams §2.11 at `N = 2` and `σ = 1`. The `1`-labelled circle
state module is `A{−1}`, with `A = Λ₂[x]/(x² − e₁x + e₂)`, trace `ε(1) = 0`, `ε(x) = 1`, dual basis
`(x − e₁, 1)` of `(1, x)` and comultiplication `Δ(1) = 1 ⊗ x + x ⊗ 1 − e₁ (1 ⊗ 1)`,
`Δ(x) = x ⊗ x − e₂ (1 ⊗ 1)`; the opening, closing and saddle foams act by its unit, trace,
multiplication and comultiplication. The `2`-labelled circle state module is `Λ₂`, in degree `0`,
with trace `ε(1) = −1` and comultiplication `Δ(1) = −(1 ⊗ 1)` (Foams' `A_(N,N)` at `N = 2`).
Foams' coefficient change along `φ_T` and its scalar extensions carries `A` to the `T`-family
circle algebra `R[T][X]/(X² − T)`, with `ε(1) = 0`, `ε(X) = 1`, `Δ(1) = 1 ⊗ X + X ⊗ 1` and
`Δ(X) = X ⊗ X + T (1 ⊗ 1)`; at `T = 0` this is the dual-number algebra with Tau Ceti's
`TauCeti.Khovanov.coalgebra` (Foams §§0.8, 1.4).

By Foams §1.3 a closed connected `1`-labelled surface of genus `g` evaluates to `ε(hᵍ(1))`, for the
handle operator `h = m ∘ Δ`. Over `Λ₂`, `h(1) = 2x − e₁` and `(2x − e₁)² = e₁² − 4e₂`, so the value
is `2(e₁² − 4e₂)^((g−1)/2)` for odd `g` and `0` for even `g`; this is the Robert–Wagner value
`(x₁ − x₂)^(g−1) + (x₂ − x₁)^(g−1)` of Foams §1.1, with `(x₁ − x₂)² = e₁² − 4e₂`. Under `φ_T`,
`h(1) = 2X`, `h(X) = 2T`, and the value is `2^g T^((g−1)/2)` for odd `g` and `0` for even `g`.

*Needs:* §0.1; Foams §§0.8, 1.1, 1.3, 1.4, 2.11; Tau Ceti `TauCeti.Khovanov.coalgebra`.

**Checks.**
- The Gram matrix of the trace pairing in the basis `1, X` is `[[0, 1], [1, ε(X²)]] = [[0, 1], [1, 0]]`,
  since `ε(X²) = Tε(1) = 0`; its determinant is `−1`. With `ε(1) = 1`, `ε(X) = 0` the Gram matrix
  would be `[[1, 0], [0, T]]`, not perfect over `ℤ[T]`.
- `(ε ⊗ id)Δ(X) = ε(X)X + Tε(1) = X`. The torus (`g = 1`) evaluates to `2`, the genus-two surface
  to `0` and the genus-three surface to `8T`, of foam degree `4 = 2g − 2 = −χ`.

### 0.3 The gl(2) foam categories and local relations

Instantiate Foams at `N = 2` and `σ = 1`: the gl(N) foam monoidal 2-category `NFoam` of Foams
§4.1 with nonnegative labels, its progressive sub-2-category (§4.3), spatial duality (§5.1) and
the disk categories `Can(b)` with planar insertion (§§7.1–7.3), over `Λ₂` and over every
specialization `φ : Λ₂ → R`. Boundary profiles `b` have labels in `{1, 2}`. Derive from Foams
§§2.6–2.7 and §4.1 the following gl(2) relations, as identities in `Can(b)` for every planar
exterior, with their degrees:

1. neck cutting on a `1`-labelled tube: the identity tube equals the sum of the two cut tubes
   decorated by `x − e₁` and `1` on one side and `1` and `x` on the other;
2. sphere evaluations: a `1`-labelled sphere with `k` dots evaluates to `0, 1, e₁, e₁² − e₂` for
   `k = 0, 1, 2, 3`; an undecorated `2`-labelled sphere evaluates to `−1` (Foams §1.2 at `σ = 1`);
3. dot migration: on a `2`-labelled facet bounded by two `1`-labelled facets along a seam, the
   sum of the dots on the two `1`-facets is `e₁` and their product is `e₂`;
4. digon removal: the web `2 → (1, 1) → 2` is isomorphic to the `2`-strand shifted up and down by
   one in foam degree, and the bigon on a `1`-strand with a `2`-labelled side and a `1`-labelled
   side is isomorphic to the `1`-strand;
5. delooping: a `1`-labelled circle in any web is isomorphic to the web without it shifted by
   `{1}` and by `{−1}`, by the explicit cup and cap foams decorated by `1`, `x − e₁` and `1`, `x`;
   a `2`-labelled circle is isomorphic to the web without it.

Items 1, 2 and 5 are the gl(2) instances of Ehrig–Tubbenhauer–Wedrich, Lemma 2.18 (neck cutting
and spheres), item 3 of their decoration migration relation (2-13), and item 4 of their relations
(2-11) and (2-14) (Examples 2.21–2.22); prove them from Foams' evaluation, not by imposing them.

*Needs:* §§0.1–0.2; Foams §§2.6–2.8, 4.1, 4.3, 5.1, 7.1–7.3.

**Checks.**
- Delooping the unknot web gives `∅{1} ⊕ ∅{−1}`; its state module is free of rank two, in foam
  degrees `−1` and `1`, so quantum degrees `1` and `−1`, matching `A{−1}`.
- Neck cutting says `a = ε(a(x − e₁))·1 + ε(a)·x` for every `a ∈ A`. For `a = x`:
  `ε(x² − e₁x) = ε(−e₂) = 0`, giving `x`. With the dual basis `{x, 1}` instead, the formula
  `ε(ax)·1 + ε(a)·x` sends `x` to `e₁ + x`, since `ε(x²) = ε(e₁x − e₂) = e₁`; it is correct only
  after `e₁ ↦ 0`.

## Layer 1: complexes over the foam disk categories

Every construction of this layer uses only Foams' disk categories, planar insertion and the
coefficient ring. It is stated and proved for Foams' rank-`N` instance for every `N ≥ 1`, with
`Λ_N` and specializations `φ : Λ_N → R` in place of `Λ₂`; the EquivariantGlNLinkHomology roadmap
uses it at every rank, and the rest of this roadmap at `N = 2`.

### 1.1 Shifted additive envelopes and their canopolis

For each profile `b` let `Can(b)⁰` be the degree-zero category of formal shifts of webs (Foams
§4.1 and Layer 3) and `Mat(b)` its finite additive envelope, Mathlib's `CategoryTheory.Mat_`.
Extend planar insertion of Foams §7.2 multilinearly to `Mat(b)`, with shifts adding, and prove the
canopolis laws (identity, substitution, boundary transport, relabelling of inputs by the
unsigned swap) for the extension, using Tau Ceti's monoidal structure on `CategoryTheory.Mat_`.
For a specialization `φ : Λ₂ → R` construct the scalar-change functors `Mat(b)_Λ₂ → Mat(b)_R`,
compatible with insertion and composition. When `R` is a `ℤ[1/2]`-algebra with the Lee
specialization, also form the idempotent completion `CategoryTheory.Idempotents.Karoubi` of
`Mat(b)_R` with the extended insertion; Layer 4 uses it.

*Needs:* Foams §§4.1, 7.1–7.3 and Layer 3; Mathlib `CategoryTheory.Mat_`,
`CategoryTheory.Idempotents.Karoubi`; Tau Ceti `CategoryTheory.Mat_.instMonoidalCategory`,
`CategoryTheory.Idempotents.Karoubi.instMonoidalCategory`.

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

- the Reidemeister equivalences of Layer 3 are homotopy equivalences, with homotopies specified
  in §3.1; the relations among their composites hold up to homotopies that are not specified;
- the movie functor of Layer 5 is defined on `K(b)`, and the movie moves hold in `K(b)` by the
  rank-one argument of §5.3, which supplies no homotopy;
- moving an exterior strand across an input disk of a tangle diagram with inputs is not a planar
  equivalence; for a fixed tangle in the input the comparison is a composite of Reidemeister maps
  through that tangle, natural in the input only in `K(b)` (§5.2), not a DG natural transformation.

Construct the comparison with Ehrig–Tubbenhauer–Wedrich's sign convention by the isomorphism of
the conventions, with the iterated total complexes of Mathlib (`HomologicalComplex₂.total`) through
the reindexing isomorphisms, and with the planar insertion of formal complexes of
KhovanovHomology §3.6, whose totalization sign is the same.

*Needs:* §1.1; Foams §7.2; DGAInfinity §§1.2, 5.2, 5.4; Tau Ceti `TauCeti.DGCategory`,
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

Prove Gaussian elimination in any additive category: if a complex contains a summand
`b₁ → b₂` of its differential which is an isomorphism, the complex is homotopy equivalent to the
complex with `b₁` and `b₂` removed and the remaining differential corrected by the standard formula,
with explicit maps and homotopy, packaged as a Tau Ceti contraction `TauCeti.Contraction` of the
complex onto the eliminated one (Bar-Natan, *Fast Khovanov homology computations*, Lemma 4.2).
Prove its naturality under additive functors and under planar insertion. Combined with delooping
(§0.3) this gives the simplification procedure used in Layers 3–5. Mathlib has no such lemma; Tau
Ceti has the contraction carrier with its homotopy equivalence `TauCeti.Contraction.homotopyEquiv`
and the special three- and four-term cancellations
`TauCeti.Contraction.ThreeTermCancellationData.toContraction` and
`TauCeti.Contraction.FourTermCancellationData.toContraction`, but not the general lemma; state it
beside them.

*Needs:* §1.2; Mathlib `HomotopyEquiv`, `CategoryTheory.Preadditive`; Tau Ceti
`TauCeti.Contraction`, `TauCeti.Contraction.homotopyEquiv`.

**Checks.**
- The complex `ℤ →(1) ℤ → 0` eliminates to the zero complex; `ℤ →(2) ℤ` does not eliminate, since
  `2` is not invertible, and indeed its homology `ℤ/2` is nonzero.

### 1.4 Homology functors

For the empty profile, compose with Foams' state-module functor `W ↦ ⊕_k Hom(∅{k}, W)` (with
`End(id_∅) ≅ Λ₂`, Foams §4.1) to obtain an additive functor from `Mat(∅)` to finitely generated free
graded `Λ₂`-modules, and from `K(∅)` to the homotopy category of bounded complexes of such modules.
For `φ : Λ₂ → R` prove that it commutes with scalar change, using `ModuleCat.extendScalars` and the
freeness of Foams §2.8. When `R` is graded and `φ` is homogeneous, as `φ_T`, its scalar extensions
and the Khovanov specialization are, define the *gl(2) homology* of a closed complex `C` with
coefficients `R`, `Kh_gl2ⁱʲ(C; R)`, as the cohomology in degree `i` of the quantum-degree-`j` part,
where quantum degree is minus foam degree. For an arbitrary `φ`, such as the Lee specialization,
the scalar change carries no grading; define `Kh_gl2ⁱ(C; R)` as the cohomology in degree `i`.

*Needs:* §§1.1–1.2; Foams §§2.1, 2.8, 2.10, 4.1; Mathlib `ModuleCat`, `ModuleCat.extendScalars`,
`HomologicalComplex.homology`.

### 1.5 The view from behind on webs, foams and complexes

Let `r(x, y) = (−x, y)` be the reflection of the unit disk, fixing the marked point `(0, −1)`. Viewing
the projection plane from behind is `r` on the plane, `r × id` on `D² × [0, 1]`, and on diagrams
with crossings (§2.4) also the exchange of over and under. Define its action on each structure:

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
complexes, `m` acts on state modules `Hom(∅{k}, W) → Hom(∅{k}, ρW)`, giving natural isomorphisms
`Kh_gl2ⁱʲ(C; R) ≅ Kh_gl2ⁱʲ(m C; R)` (§1.4).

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

## Layer 2: tangle diagrams and the gl(2) complex

### 2.1 Labelled oriented tangle diagrams

A *tangle diagram* is an open model of KhovanovHomology §1.6 together with an orientation and a
label in `{1, 2}` on each component, compatible at crossings, and a numbering of its crossings. Its
boundary profile is the word of signed labels read from the marked boundary point. Prove that
every tangle diagram is `𝒟(X₁, …, X_k)` for a planar operation `𝒟` of Foams §7.2 and the one-crossing
diagrams `Xᵢ`, the inputs ordered by the crossing numbering, uniquely up to planar equivalence, and
that gluing of diagrams corresponds to substitution of operations. Define the crossing sign by the
convention, and prove that on closed diagrams with all labels `1` it agrees with
`TauCeti.OrientedPDCode.crossingSign` under the disc/band model of KhovanovHomology §1.6, and that every
planar oriented PD-code (`TauCeti.PDCode.IsPlanar`) gives a closed tangle diagram, unique up to planar
equivalence.

*Needs:* KhovanovHomology §§1.6, 1.8; Foams §7.2; DiagrammaticCoherence §1.4 (the positive
crossing); Tau Ceti `TauCeti.OrientedPDCode`, `TauCeti.PDCode.IsPlanar`,
`TauCeti.OrientedPDCode.crossingSign`.

### 2.2 Crossing complexes

For labels `(a, b) ∈ {1, 2}²` (`a` on the overstrand) and each sign, define the crossing complex as
the `N = 2` instance of Ehrig–Tubbenhauer–Wedrich, Definition 3.3: for `0 ≤ k ≤ min(a, b)`, the
ladder web with two rungs labelled `a − b + k` and `k` when `a ≥ b`, and its mirror image, with rungs
labelled `b − a + k` and `k`, when `a < b`, a rung labelled `0` erased, in cochain degree `k`
(positive) or `−k` (negative), with the differentials of their Figure 6, and terms with a label
above `2` deleted. At `N = 2` this gives:

- `(1, 1)`, positive: oriented smoothing in degree `0`, merge–split web in degree `1`, the
  differential the zip foam of Foams §6.1; negative: merge–split web in degree `−1`, oriented
  smoothing in degree `0`, the differential the unzip foam;
- `(2, 1)` and `(1, 2)`: a single ladder web with one `1`-labelled rung, in degree `0`;
- `(2, 2)`: the oriented smoothing in degree `0`.

Fix the shifts by the conventions. Prove that the differentials are degree-zero morphisms and that
the resulting shifts are those of Ehrig–Tubbenhauer–Wedrich (3-2) under the dictionary the `(1,1)`
case fixes.

*Needs:* §§0.3, 1.2, 2.1; Foams §6.1 (zip and unzip).

**Checks.**
- For `(1, 1)` both terms survive (`min(a, b) = 1`); for `(2, 2)` the terms `k = 1, 2` contain a
  `3`- or `4`-labelled edge and vanish, so the complex has a single term. A theory over `gl(3)`
  would keep them.

### 2.3 The tangle complex

For a tangle diagram `D = 𝒟(X₁, …, X_k)` define `⟦D⟧ := 𝒟_*(⟦X₁⟧, …, ⟦X_k⟧)` in `Kom(b)`. Prove
that it does not depend on the presentation (an equality, since the presentation is unique up to
planar equivalence and operations are taken up to planar equivalence), that renumbering crossings
acts by the relabelling isomorphisms of §1.2, and that gluing diagrams gives insertion of complexes,
as an equality by the substitution law of §1.2.
Define `⟦D⟧_R` by scalar change, and for a closed diagram the homology `Kh_gl2(D; R)` of §1.4.
Prove that for a planar oriented PD-code `D`, read as a closed diagram with all labels `1` (§2.1),
the graded Euler characteristic of `Kh_gl2(D; ℤ)` at `e = 0` equals that of ordinary Khovanov
homology: `(q + q⁻¹)` times the Jones polynomial at `t^(1/2) = −q` when `D` has at least one
component (Tau Ceti `TauCeti.OrientedPDCode.khovanovEulerChar_eq_mul_eval₂_jonesPolynomial`), and `1`
for the empty code. Compute both from the cube of resolutions; this is a direct check,
independent of Layer 7.

*Needs:* §§1.2, 1.4, 2.1–2.2; Tau Ceti
`TauCeti.OrientedPDCode.khovanovEulerChar_eq_mul_eval₂_jonesPolynomial`.

**Checks.**
- At `e = 0` the crossingless unknot has `Kh_gl2(−; R) = R` in bidegrees `(0, 1)` and `(0, −1)`;
  over `R[T]` it is the free `R[T]`-module `R[T]{1} ⊕ R[T]{−1}` in quantum degrees, with `T` acting
  by degree `−4`.

### 2.4 The view from behind on tangle diagrams

For a tangle diagram `D` define `ρD` as `r(D)` (§1.5) with orientations, labels and the crossing
numbering kept and over and under exchanged at every crossing. Prove: `ρρD = D`;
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
differentials agree up to the signs of §1.5: `m(zip) = −zip`, `m(unzip) = unzip`. Define the
isomorphism `θ_X : m⟦X⟧ → ⟦ρX⟧` as `+1` on the oriented smoothing and `−1` on the merge–split web
for a positive `(1, 1)` crossing, and the identity for every other crossing complex; in all cases
`θ_X` is `+1` in cochain degree `0`. For `D = 𝒟(X₁, …, X_k)` define

`θ_D := (ρ𝒟)_*(θ_X₁, …, θ_X_k) : m⟦D⟧ = (ρ𝒟)_*(m⟦X₁⟧, …, m⟦X_k⟧) → ⟦ρD⟧`,

using §1.5(2) for the equality. On the term of a cube vertex it is `(−1)` to the number of positive
`(1, 1)` crossings resolved by the merge–split web. Prove that `θ_D` is a closed degree-zero
isomorphism in `Kom(ρb)`, that `θ` of a glued diagram is the insertion of the `θ`'s and commutes with
the relabelling isomorphisms (both equalities), that `θ_(ρD) ∘ m(θ_D) = 1_⟦D⟧`, and that `θ_D` and
`m` commute with scalar change. So the view from behind is a strict involution of the tangle complexes
up to the explicit isomorphisms `θ`. For closed diagrams it gives
`Kh_gl2ⁱʲ(D; R) ≅ Kh_gl2ⁱʲ(ρD; R)`.

*Needs:* §§1.5, 2.1–2.3.

**Checks.**
- *A single crossing.* For a positive `(1, 1)` crossing `X`, `m⟦X⟧` is the oriented smoothing of `ρX`
  followed by `−zip`, while `⟦ρX⟧` uses `+zip`; `θ_X = diag(1, −1)` intertwines them. For a negative
  crossing `m⟦X⟧ = ⟦ρX⟧` on the nose. The target-web sign rule of §1.5 would fix the positive crossing
  and break the negative one, so some sign isomorphism is needed for diagrams with crossings of both
  signs.
- `ρ` keeps the positive crossing positive and moves the `1`-labelled strand from under to over; a
  reflection of the plane without the exchange would give the negative crossing, a diagram of the
  mirror image.
- *The unknot with one crossing.* For the positive curl `U₊`, a `(1, 1)`-tangle, `ρU₊` is again a
  positive curl, with the loop on the other side of the strand. Its complex has the strand with a
  circle in degree `0` and the merge–split web closed into a digon in degree `1`; `θ` is `+1` and `−1`
  on them, and both `m⟦U₊⟧` and `⟦ρU₊⟧` reduce by §3.1 to the strand with no shift.

## Layer 3: Reidemeister invariance

### 3.1 Local Reidemeister equivalences

For every oriented, labelled variant of the first, second and third Reidemeister moves
(Ehrig–Tubbenhauer–Wedrich, Figure 10, all orientations, labels in `{1, 2}` and strand heights),
construct explicit chain maps `f : ⟦D⟧ → ⟦D'⟧`, `g : ⟦D'⟧ → ⟦D⟧` over `Λ₂` and homotopies `gf ≃ id`,
`fg ≃ id`, of degree zero. For moves among `1`-labelled strands build them by delooping and Gaussian
elimination (§§0.3, 1.3), as in Mackaay–Stošić–Vaz, §7, and Blanchet, §3. For moves all of whose
crossings involve a `2`-labelled strand (first and second moves with a `2`-labelled strand, third
moves with at least two) the complexes are single webs (§2.2) and the equivalences are web
isomorphisms built from the relations of §0.3. A third move with exactly one `2`-labelled strand has
two-term complexes on both sides, from the crossing of its two `1`-labelled strands; build its
equivalence as Ehrig–Tubbenhauer–Wedrich do in the proof of their Theorem 3.5: for their type (R3+)
(boundary orientations three outward, then three inward) from the colored third moves of
Queffelec–Rose (proof of Theorem 4.8), and for type (R3−) by the fork slides of Queffelec–Rose
(relation (4.3) and Proposition 4.11), which reduce it to third moves among `1`-labelled strands;
Queffelec–Rose are cited in the numbering of arXiv:1405.5920v1. All maps and homotopies have
integral coefficients in `Λ₂`. Fix the normalization of each equivalence by Layer 4: `f` is the
unique representative of its homotopy class up to sign whose action on the Lee simple resolution
(§4.3) is the identity foam, after the rescaling of Ehrig–Tubbenhauer–Wedrich, Lemmas 3.18–3.19 and
3.22. Before Layer 4, construct the maps; the normalization theorem is §4.4.

*Needs:* §§0.3, 1.2–1.3, 2.3.

**Checks.**
- For the positive `1`-labelled curl, the complex has two terms: the strand with a circle, which
  deloops into the strand shifted by `{1}` and `{−1}`, and the merge–split web closed into a digon,
  which by digon removal is the strand. Gaussian elimination cancels one shifted strand against
  the digon term and leaves the strand with shift `0`; a different overall crossing shift would
  leave a shifted strand, contradicting the convention.

### 3.2 Invariance of tangle and link complexes

Deduce: if two tangle diagrams are related by planar isotopy and Reidemeister moves, their complexes
are homotopy equivalent in `K(b)`, by the composite of the specified equivalences along the move
word (Ehrig–Tubbenhauer–Wedrich, Theorem 3.5 and Remark 3.6, at `N = 2`), over `Λ₂` and after every
scalar change. For planar oriented PD-codes `D`, `D'` with
`TauCeti.OrientedPDCode.ReidemeisterEquiv D D'`, deduce `Kh_gl2ⁱʲ(D; R) ≅ Kh_gl2ⁱʲ(D'; R)` for all
`i`, `j` when `φ` is homogeneous, and
`Kh_gl2ⁱ(D; R) ≅ Kh_gl2ⁱ(D'; R)` for every `φ`, using the planar move relation and the move
dictionary of KhovanovHomology §§4.2–4.3, and define the gl(2) complex of a smooth link in `ℝ³`
through generic representatives as in KhovanovHomology §4.6.

*Needs:* §§2.3, 3.1; KhovanovHomology §§4.2, 4.3, 4.6; Tau Ceti
`TauCeti.OrientedPDCode.ReidemeisterEquiv`; Mathlib `HomotopyEquiv`,
`HomotopyEquiv.toHomologyIso`.

## Layer 4: the Lee specialization and simple resolutions

### 4.1 Idempotent colorings

Work over `R = ℚ`, or any `ℤ[1/2]`-algebra, with the Lee specialization. On a `1`-labelled facet the
decorations split by the idempotents `p₁ = (1 + x)/2` and `p₂ = (1 − x)/2`, corresponding to the roots
`λ₁ = 1`, `λ₂ = −1` (§0.1); a `2`-labelled facet carries the single idempotent `1`, corresponding to
`{λ₁, λ₂}`. Prove the gl(2) case of Ehrig–Tubbenhauer–Wedrich, Lemma 3.10: the decoration algebra of
the identity foam of a web is a product of copies of `R`, indexed by admissible colorings (subsets
of `{λ₁, λ₂}` of the label's size, adding up at every vertex). Define the full subcategory of the
Karoubi envelope (§1.1) on idempotent-colored webs and its shifts (their Definition 3.11), and prove
the splittings of a `1`-labelled strand into its two colorings and of the merge vertex into
colorings with disjoint subsets (their (3-3)).

*Needs:* §§0.2, 0.3, 1.1.

**Checks.**
- `ℤ[X]/(X² − 1)` has no idempotents other than `0` and `1`: `(a + bX)² = a + bX` forces
  `b(2a − 1) = 0`, so `b = 0`. The Lee splitting needs `2` invertible.

### 4.2 Splitting of crossing complexes

Prove the gl(2) case of Ehrig–Tubbenhauer–Wedrich, Lemma 3.13: in the Lee Karoubi category each
crossing complex is isomorphic to a complex with zero differential, a direct sum over colorings
`(A, B)`, `A` of the strand labelled `a` and `B` of the strand labelled `b`, of a colored web in
cochain degree `±(min(a, b) − |A ∩ B|)`, that is `±|B ∖ A|` for `a ≥ b` and `±|A ∖ B|` for `a < b`,
with the sign of the crossing. For `(1, 1)` and equal colorings the summand is the colored oriented
smoothing in degree `0`; for distinct colorings it is the merge–split web, its middle edge colored
`{λ₁, λ₂}`, in degree `±1` (Blanchet, proof of Theorem 4.2). Prove the decompositions of
the diagrams of the Reidemeister moves (their Lemma 3.14) and that every Reidemeister equivalence is
diagonal with invertible entries in these decompositions (their Lemma 3.15).

*Needs:* §§3.1, 4.1.

### 4.3 Simple resolutions

Define the favourite coloring of a tangle diagram: every `1`-labelled strand colored `{λ₁}` and
every `2`-labelled strand `{λ₁, λ₂}`. Prove that the corresponding summand of `⟦D⟧` in the Lee Karoubi
category is a single colored web in cochain degree `0`, the *simple resolution* of `D` (their
Definition 3.16 and Example 3.17), and that it is preserved by planar insertion.

*Needs:* §4.2.

### 4.4 Normalization of the Reidemeister equivalences

Prove the gl(2) cases of Ehrig–Tubbenhauer–Wedrich, Lemmas 3.18 and 3.19: on simple resolutions each
Reidemeister equivalence of §3.1 acts by a unit multiple of an explicit invertible colored foam. Fix
the scalars as in those lemmas (including the factor for first moves increasing the writhe and the
sign `(−1)^(min(a,b)(a−b))` for second moves of both orientations), and prove the integrality
statement of their Lemma 3.22: the rescaled equivalences are defined over `Λ₂`. This completes the
normalization of §3.1.

*Needs:* §§3.1, 4.2–4.3.

**Checks.**
- On a `1`-labelled strand colored `{λ₁}`, the dot acts by `λ₁ = 1` and `x − e₁` by `1`; on the
  coloring `{λ₂}` the dot acts by `−1`. The two colorings of a `1`-labelled circle give the two
  summands of `A ≅ R × R`, of traces `ε(p₁) = 1/2`, `ε(p₂) = −1/2`.

## Layer 5: the movie functor

### 5.1 Diagram movies and movie moves

Define the canopolis `TD*` whose objects are tangle diagrams and whose morphisms are finite movies:
the diagram movies of KnottedSurfaceMovies §4.1 for `F` the disc, with labels, whose Morse events
(birth, death and saddle) involve only `1`-labelled components and whose Reidemeister events are
the moves of §3.1 and their inverses, together with crossing renumberings, with planar insertion by
the gluing of KnottedSurfaceMovies §4.4 and concatenation of crossing orders
(Ehrig–Tubbenhauer–Wedrich, Definitions 4.1–4.2). Define `TD` as the quotient of `TD*` by the movie
relations of KnottedSurfaceMovies §4.1 for the disc, read in Bar-Natan's numbering MM1–MM15 through
the dictionary of KhovanovHomology §7.5, with every orientation, label and strand-height variant
(their Figures 10–12 and Proposition 4.3), and by the relations making renumberings act through
the canonical reorderings. This roadmap adds only the labels and the renumberings; the movies,
the relations and their gluing are KnottedSurfaceMovies'.

*Needs:* §§2.1, 3.1; KnottedSurfaceMovies §§4.1, 4.4 (diagram movies, movie relations, planar
insertion); KhovanovHomology §7.5 (numbering dictionary).

### 5.2 The functor on generating movies

Define `⟦−⟧ : TD* → K` on generators: births, deaths and saddles act by the corresponding cup, cap
and saddle foams applied termwise; Reidemeister moves by the normalized equivalences of §§3.1, 4.4;
planar isotopies by the induced isomorphisms; renumberings by the reordering isomorphisms. Prove
that this is a canopolis functor (compatible with insertion) and that each generator has foam degree
`−χ`.

*Needs:* §§1.2, 3.1, 4.4, 5.1.

### 5.3 Functoriality up to scalars

Prove the gl(2) case of Ehrig–Tubbenhauer–Wedrich, Lemma 4.6, over `Λ₂`: if a tangle diagram is
isotopic, without fixing its boundary, to a pairing (a crossingless tangle with no closed
components), the degree-zero endomorphisms of its complex in `K(b)` form a free `ℤ`-module of rank
one, spanned by the identity. Reduce by invertible planar insertion of boundary crossings to a
pairing (Bar-Natan, *Khovanov's homology for tangles and cobordisms*, Lemmas 8.7–8.9), and compute
the degree-zero endomorphisms of a pairing, a single web in cochain degree `0`, by bending it into
a closed web of circles and delooping: they are `ℤ` times the identity foam (Bar-Natan, Lemma 8.6;
Ehrig–Tubbenhauer–Wedrich, Remark 2.16). Prove likewise that for each non-reversible movie move the
morphisms of foam degree `−χ`, the degree of the maps of the movie (§5.2), between its initial and
final complexes form a free `ℤ`-module of rank one. Deduce their Proposition 4.7: the two sides of
every movie move are integer multiples `a·u`, `b·u` of a common generator, and for reversible moves
they are units.

*Needs:* §§0.3, 1.3, 5.2; Bar-Natan, Lemmas 8.6–8.9.

**Checks.**
- The crossingless unknot is crossingless but not a pairing. It deloops to `∅{1} ⊕ ∅{−1}`, whose
  degree-zero endomorphisms over `Λ₂` are `ℤ ⊕ ℤ` on the diagonal and `ℤe₁` in one off-diagonal
  entry: rank `3`, not `1`.
- MM12 runs from `∅` by a birth and a first move to the one-crossing unknot diagram, whose complex
  is equivalent to `∅{1} ⊕ ∅{−1}`. Its morphisms from `∅` of foam degree `0` are zero, since `Λ₂`
  has no elements of degree `±1`; those of foam degree `−1 = −χ(disk)` form `ℤ`, from the summand
  `∅{−1}`.

### 5.4 Computing the scalars

Prove the gl(2) cases of Ehrig–Tubbenhauer–Wedrich, Lemmas 4.9–4.10 and 4.12–4.20: after scalar change
to the Lee Karoubi category, restricting both sides of each movie move MM6–MM15 to the simple
resolution gives equal nonzero maps. The scalar change `ℤ → ℚ` is injective, so the integers `a`, `b`
of §5.3 are equal (their Remark 4.21). Every reordering isomorphism is the identity on simple
resolutions, since these lie in cochain degree `0` (their Remark 4.11). Deduce the *signed movie
functor*: `⟦−⟧` descends to a canopolis functor `TD → K` over `Λ₂` (their Theorem 4.5 at `N = 2`;
Blanchet, Theorem 5.1, for links), and hence over every `R`.

*Needs:* §§4.3–4.4, 5.3.

**Checks.**
- For MM6 to MM15 the Lee computation must give equal nonzero maps; a computation in which one side
  vanishes on the simple resolution would only show `b·0 = a·0`. Ordinary Khovanov homology fails
  exactly here: the two sides of some movie moves differ by `−1` there (Jacobsson, §4), which no
  rank-one argument can rule out.

### 5.5 The view from behind and the movie functor

Extend `ρ` (§2.4) to movies framewise: births, deaths and saddles go to their reflections,
Reidemeister moves to the moves of §2.4, planar isotopies to their conjugates by `r`, renumberings
to themselves. Prove that the movie moves of §5.1, with all their orientation, label and height
variants, the interchange of distant events and the planar-isotopy relations are carried to relations
of the same lists, so that `ρ` is an involutive canopolis automorphism of `TD*` and of `TD`,
compatible with `ρ` on planar operations.

Prove: for every movie `M : D → D'`,

`⟦ρM⟧ = ε(M) · θ_D' ∘ m⟦M⟧ ∘ θ_D⁻¹`  in `K(ρb)`,

where `ε(M) ∈ {±1}` is multiplicative along words, `ε = 1` on births, deaths, saddles, planar
isotopies, renumberings and Reidemeister moves among `1`-labelled strands, and for a Reidemeister move
`M` with a `2`-labelled strand `ε(M)` is the sign `(−1)^(χ(φ₂) − χ(W₂))` of the twisted mirror on the
normalizing colored foam `φ = φ_M : W → W'` of §4.4 between the simple resolutions. Compute `ε(M)`
for every labelled variant of the moves of §3.1 and record the table.

Prove it on generators. Births, deaths and saddles act termwise by `1`-labelled foams beside
identity sheets, so `m` carries them to the reflected foams with no sign (§1.5), and `θ` is built at
crossings away from the event; the identity holds in `Kom(ρb)` on the nose. Planar isotopies and
renumberings follow from §1.5(2) and §2.4. For a Reidemeister move, both sides are homotopy
equivalences `⟦ρD⟧ → ⟦ρD'⟧` between complexes of tangles isotopic to pairings, so by §5.3 they
differ by a unit of `ℤ`. Find it in the Lee Karoubi category (Layer 4): `m` fixes decorations, so it
preserves idempotent colorings and carries the simple resolution of `D` to that of `ρD`; `θ` is `+1`
there, since simple resolutions lie in cochain degree `0` of every crossing complex; the scalars of
Ehrig–Tubbenhauer–Wedrich, Lemmas 3.18–3.19, depend on the move type, the labels as an unordered
pair (the sign `(−1)^(min(a,b)(a−b))` is symmetric) and the writhe change, all preserved by `ρ`; and
`ρ` carries `φ_M` to `φ_(ρM)` as foams, so `m(φ_M) = ε(M) φ_(ρM)`. For moves among `1`-labelled
strands the simple resolutions are vertex-free `1`-labelled webs colored `{λ₁}` and `φ_M` has no
`2`-labelled facet, so `ε(M) = 1`.

Consequently, for movies all of whose strands are `1`-labelled, in particular every movie presenting a
link cobordism, `⟦ρM⟧ = θ_D' ∘ m⟦M⟧ ∘ θ_D⁻¹` with no sign; on homology the map of `ρM` is the map of
`M` conjugated by the isomorphisms `Kh_gl2(D; R) ≅ Kh_gl2(ρD; R)` of §2.4; and for closed movies
(`D = D' = ∅`) `⟦ρM⟧ = ⟦M⟧` in `Λ₂`, since `m` fixes `End(id_∅)`.

*Needs:* §§2.4, 4.3–4.4, 5.1–5.4.

**Checks.**
- *A saddle.* The saddle movie from the crossingless unknot to the crossingless two-component unlink
  has no crossings, so `θ = 1`, `ε = 1`, and `⟦ρM⟧ = m⟦M⟧` holds in `Kom(∅)` on the nose: in the bases
  `1, x` of §1.5 both act by `Δ(1) = 1 ⊗ x + x ⊗ 1 − e₁(1 ⊗ 1)`, of foam degree `1 = −χ`.
- The torus movie (birth, split, merge, death) gives `2` for `M` and for `ρM`; the zip and unzip signs
  of §1.5 never enter, since no crossings occur.
- *A crossing.* The first move creating a positive curl `U₊` from a strand (§2.4) has `ε = 1`. Here
  `θ` is `−1` on the degree-one term of `⟦ρU₊⟧`, but the normalized map lands, on simple resolutions,
  in the degree-zero term (strand and circle colored `{λ₁}`), where `θ = +1`; so no sign appears.

## Layer 6: geometric functoriality in `ℝ³`

### 6.1 Geometric tangle cobordisms and their movie presentation

Tangle cobordisms are those of KnottedSurfaceMovies Layer 1 for `M = D² × [0, 1]` with boundary
data on `∂D² × (0, 1)`: compact oriented surfaces in `D² × [0, 1] × [0, 1]`, product near
`∂D² × [0, 1] × [0, 1]` and at the two ends, up to isotopy rel boundary, here with component labels
`1` and `2` whose `2`-labelled components are products. These form a subcategory, closed under
stacking and gluing, since equivalence preserves labels and the product condition is a condition on
components. The relative movie presentation theorem for tangles in a ball, KnottedSurfaceMovies
§4.2 with §4.5 (tangles in a ball), restricted to this subcategory, gives: every such cobordism is
the realization of a movie of `TD*`, and two movies realize equivalent cobordisms exactly when they
are equal in `TD`. The geometric tangles of DiagrammaticCoherence §1.1 are compared with these
through KnottedSurfaceMovies §3.1.

*Needs:* §5.1; KnottedSurfaceMovies §§1.2, 3.1, 4.2, 4.4–4.5; DiagrammaticCoherence §1.1.

### 6.2 The functor on tangles, links and cobordisms

Combine §§5.4 and 6.1: the gl(2) complex is a functor from geometric tangles and tangle cobordisms
up to isotopy rel boundary to `K(b)`, compatible with gluing. For links, using the collared link
cobordisms of KhovanovHomology §7.1 in the affine chart (§7.3) and the generic representatives of §4.6,
obtain a functor from links in `ℝ³` and link cobordisms in `ℝ³ × [0, 1]` up to boundary-fixed isotopy
to bounded complexes of graded free `Λ₂`-modules up to homotopy, and to `R`-modules,
`Σ ↦ Kh_gl2(Σ; R)`. When `R` is graded and `φ` is homogeneous (§1.4) the modules are bigraded and
`Kh_gl2(Σ; R)` has bidegree `(0, χ(Σ))`, with the Euler characteristic of KhovanovHomology §7.6.
Prove naturality in the coefficients: for `Λ₂ → R → S` the scalar change commutes with all cobordism
maps; in particular the `T`-family `Kh_gl2(−; R[T])` is a functor to graded `R[T]`-modules and its
specializations at `T = 0` and `T = 1` are the Khovanov and Lee theories.

For a link cobordism `Σ ⊂ ℝ³ × [0, 1]` let `ρΣ` be its image under `τ × id`, where
`τ(x, y, z) = (−x, y, −z)` and diagrams are projections along `z`. Deduce from §5.5 that
`Kh_gl2(ρΣ; R) = (θ ∘ m) ∘ Kh_gl2(Σ; R) ∘ (θ ∘ m)⁻¹` for the isomorphisms
`θ_D ∘ m : Kh_gl2(D; R) → Kh_gl2(ρD; R)` on generic slices, and that a closed surface and its image
under `τ × id` have the same value in `Λ₂`.

Prove monoidality: for split links, `⟦L₁ ⊔ L₂⟧ ≅ ⟦L₁⟧ ⊗_Λ₂ ⟦L₂⟧` with the Koszul convention,
naturally in cobordisms of each factor; over a field the homology is the tensor product.

*Needs:* §§5.5, 6.1; KhovanovHomology §§4.6, 7.1, 7.3, 7.6.

### 6.3 Closed surfaces

For a closed surface `Σ ⊂ ℝ³ × [0, 1]` the map `Kh_gl2(∅) → Kh_gl2(∅)` is an element of `Λ₂` of foam degree
`−χ(Σ)`. Prove: a sphere gives `0`; the standard unknotted torus, through the movie birth, split,
merge, death, gives exactly `2` (not `±2`); the standard closed surface of genus `g` gives the
evaluation of §0.2 under `φ_T`, `2^g T^((g−1)/2)` for odd `g` and `0` for even `g`; and every closed
surface with `χ(Σ) ≠ 0` gives `0` at `T = 0`, by degree.

*Needs:* §§0.2, 6.2.

**Checks.**
- The torus has `χ = 0` and value `ε(m(Δ(1))) = ε(2X) = 2`. The genus-three surface has `χ = −4`
  and value `8T`, of foam degree `4`; at `T = 0` it vanishes, as it must in ordinary Khovanov
  homology, where a map of nonzero quantum degree on `Kh(∅) = ℤ` is zero.

## Layer 7: comparison with Khovanov homology

### 7.1 Bar-Natan categories and gl(2) foams

Construct the equivalence of Beliakova–Hogancamp–Putyra–Wehrli, Theorem B, over `Λ₂` with
`h = e₁`, `t = −e₂`: for each profile `Σ` of signed `1`- and `2`-labelled points, a linear functor
`E_Σ` from the oriented Bar-Natan disk category on the `1`-labelled points (Foams §§4.2, 7.2, with
Frobenius algebra `A`) to `Can(Σ)`, extending flat tangles to webs and surfaces to foams by their
shadings, and prove that it is an equivalence of categories, with explicit inverse `E_Σ^∨` that
forgets `2`-labelled facets and multiplies by the signs of their Proposition 2.9. Prove compatibility
with planar insertion up to the specified natural isomorphisms, with scalar change, and with the
monoidal 2-categorical version (their Theorem A) through Foams §7.3.

*Needs:* §0.3; Foams §§4.2, 7.2–7.3.

### 7.2 The chain-level comparison

Prove their Theorem 4.6: for every oriented tangle diagram with all labels `1`, `E^∨(⟦D⟧)` is
isomorphic to the Bar-Natan formal complex of `D`, by an isomorphism that differs from the termwise
identity only by signs on cube vertices. At `e = 0`, compose with Foams' KH4 functor (§7.4) and the
formal complexes of KhovanovHomology §3.6 and their closed evaluation §3.7: for a planar oriented
PD-code `D` and every commutative ring `R`, construct isomorphisms
`Φ_D : Kh_gl2ⁱʲ(D; R) ≅ Khⁱʲ(D; R) = TauCeti.OrientedPDCode.khovanovHomology`, chain-level isomorphisms of
the normalized complexes, compatible with scalar change. The quantum-degree convention makes `Φ_D`
preserve both degrees.

*Needs:* §§2.3, 7.1; Foams §7.4 (KH4); KhovanovHomology §§3.6–3.7; Tau Ceti
`TauCeti.OrientedPDCode.khovanovComplex`, `TauCeti.OrientedPDCode.khovanovHomology`.

### 7.3 The sign fix

Prove that for every link cobordism `Σ` between diagrams `D₀`, `D₁`,
`Φ_D₁ ∘ Kh_gl2(Σ; R) = ± Kh(Σ; R) ∘ Φ_D₀`, where `Kh(Σ; R)` is any representative of the projective
cobordism map of KhovanovHomology §7.8. Deduce that the gl(2) maps transported through `Φ` give a
sign-coherent choice of Khovanov's cobordism maps, an honest functor lifting the projective one, and
that in characteristic `2` the two agree. The other sign-fixed theories, of Clark–Morrison–Walker
(their Theorems 1.1 and 1.2, with disorientations), Caprau (her Theorem 3, with singular cobordisms)
and Vogel (his Theorems A and B, Khovanov functors of a given weight), are cited for comparison
only and not constructed here.

*Needs:* §§6.2, 7.2; KhovanovHomology §7.8.

**Checks.**
- On the unknot, `Φ` identifies `1 ∈ A{−1}` (foam degree `−1`) with `1 ∈ Kh⁰ʹ¹` and `x` with `X`. The saddle
  from the unknot to the two-component unlink acts by `Δ(1) = 1 ⊗ X + X ⊗ 1` on both sides, of
  quantum degree `−1 = χ`.

## Layer 8: links in `S³`

### 8.1 Links in abstract 3-balls

An *abstract 3-ball* is an oriented smooth 3-manifold `B` diffeomorphic to `ℝ³`, with the diffeomorphism
not chosen. Let `M(B)` be the space of orientation-preserving diffeomorphisms `B → ℝ³`, with the weak
Whitney topology of GeometricTopology §3.1, and `M(B, L)` those for which `L` has a generic projection.
Prove `exists_diffeotopy_final_eq` and deduce that `M(B)` is path connected. Prove the two parts of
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

Define `Kh_gl2(B, L; R)` as the module of flat sections of the bundle over `M(B, L)` with fibre
`Kh_gl2(ϕ(L); R)` and parallel transport given by traces (their Definitions 4.2–4.4, Lemma 4.3), the
map of a cobordism in an abstract `W ≅ ℝ³ × [0, 1]` (their Definition 4.5), and prove its independence of
choices (their Lemma 4.6). Do the same at the chain level, with values in the homotopy category.

*Needs:* §6.2; KnottedSurfaceMovies §1.2 (traces); GeometricTopology §§1.5, 3.1, 3.3; KhovanovHomology §8.4; DifferentialGeometry Layer 2
(orientations); Tau Ceti `TauCeti.Diffeotopy`, `TauCeti.Diffeotopy.final`.

**Checks.**
- The reflection `x ↦ −x` of `ℝ³` has derivative of determinant `−1` and is not the final map of any
  diffeotopy; the hypothesis `0 < det` in `exists_diffeotopy_final_eq` is needed.

### 8.2 The sweep-around move

For a `(1,1)`-tangle `T`, the *sweep-around cobordism* is the trace of the isotopy that carries the open
strand of the left closure of `T` once around the point at infinity to its right closure and back,
read as an isotopy in `ℝ³` (Morrison–Walker–Wedrich, (1.1)). Prove their Theorem 1.1 at `N = 2`: the
sweep-around cobordism induces the identity. Follow their §3: every `(1,1)`-tangle is isotopic to an
almost braid closure (their Lemma 3.1) and the property is invariant under isotopy (their Proposition
3.2); for an almost braid closure compare the front sweep `sw₊` and the back sweep `sw₋`, which are
composites of first, second and third Reidemeister maps, using the splitting of the cochain degree
into internal and external parts, the types of webs, and the filtration properties of their Lemmas
3.9–3.14, Proposition 3.15 and Corollary 3.16, after choosing the third-move representatives as they
do; conclude `sw₊ = sw₋` on the chain level (their Theorem 3.3) and the identity (their Corollary 3.4).
Morrison–Walker–Wedrich describe the second-move maps in the Soergel calculus of Elias–Khovanov; here
state and prove those lemmas directly with the gl(2) foam relations of §0.3, so that no Soergel
calculus is a prerequisite.

*Needs:* §§3.1, 4.4, 6.2; GeometricTopology §4.2 (braid closures).

### 8.3 Links in abstract 3-spheres

An *abstract 3-sphere* is an oriented smooth 3-manifold `S` diffeomorphic to `S³`. For a link `L ⊂ S`,
consider the bundle over `S ∖ L` with fibre `Kh_gl2(S ∖ {p}, L)` at `p` and parallel transport given by
the cobordisms `L × [0, 1]` in the complement of the path `(p_t, t)` (their Definition 4.10). Prove
flatness: contractible loops give the identity by §8.1, meridians by §8.2, and `π₁(S ∖ L)` is generated
by meridians (their Lemma 4.11). Define `Kh_gl2(S, L)` as the flat sections, the map of a cobordism in an
abstract `Y ≅ S³ × [0, 1]` by choosing a path from the incoming to the outgoing boundary in the
complement of `Σ` (their Definition 4.13), and prove independence of the path (their Lemma 4.14). This
proves their Theorem 4.9: gl(2) link homology is a functor on links in abstract 3-spheres and link
cobordisms in abstract `S³ × [0, 1]` up to isotopy rel boundary. Prove the comparisons: for the standard
`S³` and a link avoiding the point at infinity, evaluation at that point identifies `Kh_gl2(S³, L)` with
the homology of §6.2 in the affine chart, compatibly with cobordisms in the affine chart; and the
monoidality of their Proposition 4.15 under boundary connected sum of balls and disjoint union.

That `π₁(S ∖ L)` is generated by meridians is the Wirtinger presentation of GeometricTopology §4.4,
which its §4.4.3 makes a finite presentation of the complement group of every realized oriented link
diagram, one meridian generator per arc; apply it through a diffeomorphism `S ≅ S³`.

*Needs:* §§8.1–8.2; GeometricTopology §§3.3, 4.4 (the Wirtinger presentation, in the form of
§4.4.3).

**Checks.**
- For the unknot in `S³`, `S³ ∖ L` has `π₁ = ℤ` generated by a meridian. A theory that did not satisfy the
  sweep-around move would have nontrivial monodromy around this meridian, and the flat sections would
  be a proper submodule of a fibre.

## Scope and ownership

This roadmap is the link-homology component of the four-roadmap programme for type A functoriality
named in Foams' scope section, at rank `N = 2` with labels `1` and `2`. It owns: the specializations
of Layer 0 and the gl(2) consequences of Foams' relations listed in §0.3; complexes and the homotopy
canopolis over the foam disk categories, Gaussian elimination and the homology functors (Layer 1);
labelled tangle diagrams and their gl(2) complexes (Layer 2); the Reidemeister equivalences and
their normalization (Layers 3–4); the strictness statements of the DG canopolis (§1.2) and the view
from behind on webs, foams, complexes, tangle complexes and movies, with the mirror identity for
gl(2) foam evaluation (§§1.5, 2.4, 5.5, 6.2); the Lee Karoubi category and simple resolutions as
tools for the scalars (Layer 4); the movie functor (Layer 5); the geometric functors on labelled
tangle cobordisms and links in `ℝ³` (Layer 6); the Bar-Natan–foam equivalence and
the comparison with Khovanov homology (Layer 7); and the functor on links in abstract 3-balls and
3-spheres with the sweep-around move (Layer 8).

Outside this roadmap: the reflection of the time direction (Foams' spatial duality), which reverses
composition; gl(N) link homology for `N ≥ 3` and colored theories with labels above `2`, whose
crossing complexes, Reidemeister equivalences and Lee splitting have those of Layers 2–4 here as
their case `N = 2` (the EquivariantGlNLinkHomology roadmap, which uses Layer 1 here at every rank;
sign-fixed functoriality for `N ≥ 3` is not a target there); knotted webs and
foams embedded in four-space; homotopy-coherent refinements of the functor; Lee homology of links,
its spectral sequence, the Rasmussen invariant and the rank-two Frobenius extensions `A_{h,t}` in
general, with their split separable case (the EquivariantKhovanovHomology roadmap, built on
KhovanovHomology's formal complexes, which cites Layers 5, 6 and 8 here only for the boundary of its
projective functor); arc algebras and tangle bimodules (the KhovanovArcAlgebras roadmap); annular
theories (the AnnularKhovanovHomology roadmap); and skein lasagna modules (the SkeinLasagnaModules
roadmap).

**Downstream consumers.**

- The SkeinLasagnaModules roadmap consumes the circle algebras of §0.2 (with the
  `T`-family of §0.1), the simple resolutions of §4.3, the functor, `T`-family and monoidality of
  §6.2, the closed-surface values of §6.3, the comparison with Khovanov homology of §§7.1–7.3, and
  the functor on links in abstract 3-balls and 3-spheres with the sweep-around move and the
  monoidality of §§8.1–8.3.
- The AnnularKhovanovHomology roadmap consumes the complexes, homotopy canopolis and
  Gaussian elimination of §§1.2–1.3, the labelled tangle diagrams of §2.1 and the local
  Reidemeister equivalences of §3.1. Its reflection of the Bar-Natan 2-category (its §5.2) is the
  view from behind of §1.5 on foams whose facets are all `1`-labelled, where the twisted mirror
  carries no sign, and its reflected tangle diagrams are those of §2.4 with all labels `1`; it needs
  no isomorphisms `θ_D`, because its differentials are saddles rather than zip and unzip foams.

**Owned elsewhere and consumed.** Foams owns the gl(N) foam evaluation, state modules, the circle
algebras with their Frobenius structure and coefficient change, the monoidal 2-categories and their
duality, the compiler and the canopolis, the Bar-Natan categories and KH4. KhovanovHomology owns
tangle diagram carriers (§1.6), the ordinary Khovanov complexes and homology, planar insertion of
formal complexes (§3.6), the planar move relation and dictionary (§§4.2–4.3), smooth-link invariance
(§4.6), the collared cobordism category, affine chart, movies and movie presentation theorem
(§§7.1–7.5), the Euler count (§7.6) and the projective functor (§7.8). KnottedSurfaceMovies owns
tangle cobordisms in products, diagram movies on surfaces, the movie relations and their gluing,
and the relative movie presentation and completeness theorems, including the case of tangles in a
ball (its Layers 1–4). DGAInfinity owns DG
categories, their tensor products, shift and additive closures and twisted objects.
DiagrammaticCoherence owns geometric tangles, their generic one-parameter families and the crossing
convention (§§1.1–1.4). GeometricTopology owns collars, tubular neighbourhoods, the topology of
diffeomorphism groups, isotopy extension, braid closures and the Wirtinger presentation.

## Exact supplier contracts

### From Mathlib

- *Algebra.* `MvPolynomial`, `MvPolynomial.eval₂Hom`, `Polynomial`, `ModuleCat`,
  `ModuleCat.extendScalars`.
- *Categories and complexes.* `CategoryTheory.Mat_`, `CategoryTheory.Idempotents.Karoubi`,
  `CategoryTheory.Preadditive`, `CategoryTheory.Quotient`, `CochainComplex`, `ComplexShape.up`,
  `HomologicalComplex₂.total`, `HomologicalComplex.homology`, `Homotopy`, `HomotopyEquiv`,
  `HomotopyEquiv.toHomologyIso`, `HomotopyCategory`, `CochainComplex.mappingCone`, and the monoidal
  structure on homological complexes of `Mathlib/Algebra/Homology/Monoidal.lean`.
- *Geometry.* Smooth diffeomorphisms (`Diffeomorph`), `fderiv`, `ContinuousLinearMap.det`,
  `EuclideanSpace`.

### From Tau Ceti

- `TauCeti.OrientedPDCode`, `TauCeti.PDCode.IsPlanar`, `TauCeti.OrientedPDCode.crossingSign`,
  `TauCeti.OrientedPDCode.ReidemeisterEquiv`, `TauCeti.OrientedPDCode.khovanovComplex`,
  `TauCeti.OrientedPDCode.khovanovHomology` and
  `TauCeti.OrientedPDCode.khovanovEulerChar_eq_mul_eval₂_jonesPolynomial`, for diagrams and the ordinary
  theory.
- `TauCeti.Khovanov.coalgebra`, for the dual-number Frobenius algebra at `T = 0`.
- `TauCeti.Contraction`, `TauCeti.Contraction.homotopyEquiv`,
  `TauCeti.Contraction.ThreeTermCancellationData.toContraction` and
  `TauCeti.Contraction.FourTermCancellationData.toContraction`, the contraction carrier and the
  special cancellations beside which the general Gaussian elimination of §1.3 is stated.
- `CategoryTheory.Mat_.instMonoidalCategory` and
  `CategoryTheory.Idempotents.Karoubi.instMonoidalCategory`, for additive and idempotent completions.
- `TauCeti.Diffeotopy`, `TauCeti.Diffeotopy.final` and `TauCeti.SmoothLinkEmbedding`, for Layer 8.
- `TauCeti.DGCategory`, `TauCeti.DGShiftClosure`, `TauCeti.DGAdditiveClosure`,
  `TauCeti.DGTwistedObject`, `TauCeti.DGTwistedObject.IsOneSided`, `TauCeti.tensorEnrichedCategory`,
  `TauCeti.dgComp_dgTensorHom`, `TauCeti.DGNatTrans`, `TauCeti.DGHomotopyCategory` and
  `CategoryTheory.EnrichedFunctor.mapDGHomotopyCategory`, for the DG canopolis of §1.2.

### From other roadmaps

| Supplier and section | Contract consumed | Used in |
| --- | --- | --- |
| [Foams, §0.1](../Foams/README.md) | Mirror reversal of cyclic orders on webs, extended in §1.5 to prefoams | §1.5 |
| [Foams, §§0.8, 1.1–1.4, 2.1, 2.6–2.8, 2.10–2.11](../Foams/README.md) | Frobenius reconstruction, gl(N) evaluation, Bar-Natan evaluation, ordinary Khovanov specialization, state modules, local relations, planar reduction, freeness, specialization, circle algebras | Layer 0, §§1.4–1.5 |
| [Foams, Layers 3–5, §§6.1, 7.1–7.4](../Foams/README.md) | `NFoam`, formal shifts, Bar-Natan categories, duality, zip and unzip, canopolis, cut equivalences, KH4 | Layers 1, 2, 7 |
| [DGAInfinity, §§1.2, 5.2, 5.4](../DGAInfinity/README.md) | DG categories, functors and natural transformations, tensor products of DG categories, shift and additive closures, one-sided twisted objects, `H⁰` | §1.2 |
| [KhovanovHomology, §§1.6, 1.8, 3.6–3.7](../KhovanovHomology/README.md) | Open models of tangle diagrams, local planar calculus, formal complexes and closed evaluation | Layers 2, 7 |
| [KhovanovHomology, §§4.2–4.3, 4.6](../KhovanovHomology/README.md) | Planar move relation, move dictionary, smooth-link invariance pattern | §3.2 |
| [KhovanovHomology, §§7.1–7.6, 7.8, 8.4–8.6](../KhovanovHomology/README.md) | Collared link cobordisms, affine chart, movies and movie moves, movie presentation, Euler count, projective functor, general position and ambient extension | Layers 5, 6, 7, 8 |
| KnottedSurfaceMovies (TauCetiRoadmap PR 3921), §§1.2, 3.1, 4.1–4.2, 4.4–4.5 | Tangle cobordisms in `D² × I × [0, 1]`, diagram movies and movie relations, planar insertion, the relative movie theorem for tangles in a ball, traces of paths | §§5.1, 6.1, 8.1 |
| [DiagrammaticCoherence, §§1.1, 1.4](../DiagrammaticCoherence/README.md) | Geometric tangles, the positive crossing | §§2.1, 6.1 |
| [GeometricTopology, §§1.5, 3.1, 3.3, 4.2, 4.4](../GeometricTopology/README.md) | Tubular neighbourhoods, topology of `Diff`, isotopy extension, braid closures, Wirtinger presentation | Layer 8 |
| [DifferentialGeometry, Layer 2](../DifferentialGeometry/README.md) | Orientations of manifolds | Layer 8 |

## References

- [Ehrig–Tubbenhauer–Wedrich, *Functoriality of colored link homologies*, Proc. Lond. Math. Soc. 117 (2018), arXiv:1703.06691v2][etw].
- [Morrison–Walker–Wedrich, *Invariants of 4-manifolds from Khovanov–Rozansky link homology*, Geom. Topol. 26 (2022), arXiv:1907.12194v3][mww].
- [Blanchet, *An oriented model for Khovanov homology*, J. Knot Theory Ramifications 19 (2010), arXiv:1405.7246v1][bla]; cited in the arXiv numbering.
- [Beliakova–Hogancamp–Putyra–Wehrli, *On the functoriality of sl(2) tangle homology*, arXiv:1903.12194v2][bhpw].
- [Bar-Natan, *Khovanov's homology for tangles and cobordisms*, Geom. Topol. 9 (2005), arXiv:math/0410495v2][bn].
- [Bar-Natan, *Fast Khovanov homology computations*, J. Knot Theory Ramifications 16 (2007), arXiv:math/0606318][bn-fast].
- [Clark–Morrison–Walker, *Fixing the functoriality of Khovanov homology*, Geom. Topol. 13 (2009), arXiv:math/0701339][cmw].
- [Caprau, *sl(2) tangle homology with a parameter and singular cobordisms*, Algebr. Geom. Topol. 8 (2008), arXiv:0707.3051][cap].
- [Vogel, *Functoriality of Khovanov homology*, J. Knot Theory Ramifications 29 (2020), arXiv:1505.04545][vog].
- [Jacobsson, *An invariant of link cobordisms from Khovanov homology*, Algebr. Geom. Topol. 4 (2004), arXiv:math/0206303][jac].
- [Mackaay–Stošić–Vaz, *sl(N)-link homology (N ≥ 4) using foams and the Kapustin–Li formula*, Geom. Topol. 13 (2009), arXiv:0708.2228][msv].
- [Queffelec–Rose, *The sl_n foam 2-category*, Adv. Math. 302 (2016), arXiv:1405.5920v1][qr]; cited in the arXiv numbering.
- [Robert–Wagner, *A closed formula for the evaluation of foams*, Quantum Topol. 11 (2020), arXiv:1702.04140v3][rw].
- Bondal–Kapranov, *Enhanced triangulated categories*, Math. USSR Sb. 70 (1991), 93–107.
- [Keller, *Deriving DG categories*, Ann. Sci. ÉNS 27 (1994), 63–102][kel].

[etw]: https://arxiv.org/abs/1703.06691v2
[mww]: https://arxiv.org/abs/1907.12194v3
[bla]: https://arxiv.org/abs/1405.7246v1
[bhpw]: https://arxiv.org/abs/1903.12194v2
[bn]: https://arxiv.org/abs/math/0410495v2
[bn-fast]: https://arxiv.org/abs/math/0606318
[cmw]: https://arxiv.org/abs/math/0701339
[cap]: https://arxiv.org/abs/0707.3051
[vog]: https://arxiv.org/abs/1505.04545
[jac]: https://arxiv.org/abs/math/0206303
[msv]: https://arxiv.org/abs/0708.2228
[qr]: https://arxiv.org/abs/1405.5920v1
[rw]: https://arxiv.org/abs/1702.04140v3
[kel]: http://www.numdam.org/item/ASENS_1994_4_27_1_63_0/
