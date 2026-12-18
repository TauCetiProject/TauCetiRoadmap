# Roadmap: pseudo-isotopy and two-parameter Cerf theory

**Summary.** A pseudo-isotopy of a compact smooth manifold M is a diffeomorphism of `M × [0, 1]`
that is the identity on `M × {0}` and preserves the levels of `∂M × [0, 1]`. Its restriction to
`M × {1}` is a diffeomorphism of M, and two diffeomorphisms of M are pseudo-isotopic when they
differ by such a restriction. Isotopic diffeomorphisms are pseudo-isotopic; the question is the
converse, which asks for the path components of the group `P(M)` of pseudo-isotopies. Cerf's
functional approach identifies `P(M)`, up to a contractible factor, with the space of functions
`M × [0, 1] → [0, 1]` without critical points and with fixed boundary behaviour, so that
`π₀ P(M)` becomes `π₁` of the pair formed by all such functions and those without critical
points. A loop in that pair is a one-parameter family of functions, and deforming it is
two-parameter Cerf theory: the analysis of the codimension-two singularities of families of
functions (swallowtails, births at a critical level, triple crossings) and of the semi-local
lemmas that move them.

The first main theorem is Cerf's pseudo-isotopy theorem: if V is a closed simply connected smooth
manifold of dimension at least five, then `P(V)` is connected, so pseudo-isotopic diffeomorphisms
of V are isotopic. In particular every orientation-preserving diffeomorphism of the n-disc is
isotopic to the identity for `n ≥ 6`, and `π₀ Diff⁺(Sⁿ⁻¹)` is the group `Γₙ` of twisted spheres.

The second is the theorem of Hatcher and Wagoner, with Igusa's correction. For a compact connected
smooth manifold M of dimension at least six with fundamental group π, there is a natural exact
sequence

`K₃(ℤ[π]) → Wh₁⁺(π; ℤ/2 × π₂ M) → π₀ P(M) → Wh₂(π) → 0`,

where `Wh₂(π)` is Milnor's `K₂(ℤ[π])` modulo the symbols of trivial units and `Wh₁⁺` is a
quotient of the group ring of π with coefficients in `ℤ/2 × π₂ M`. The first map vanishes and the
sequence splits when the first k-invariant of M vanishes. For simply connected M both outer groups
vanish and Cerf's theorem is recovered.

The roadmap builds on [CerfTheory](../CerfTheory/README.md), which supplies triad functions,
generic one-parameter paths, gradient-like fields and handle moves, on the
WhiteheadTorsionAndSCobordism roadmap for the handle chain complex and the s-cobordism theorem,
and on [AlgebraicKTheory](../AlgebraicKTheory/README.md) for the Steinberg group and `K₂`. It
feeds the KirbyCalculus roadmap, which uses the semi-local lemmas of Layer 2 to simplify Cerf
graphics, and it is the high-dimensional counterpart of the stable four-dimensional
pseudo-isotopy theorem of [FourManifolds](../FourManifolds/README.md).

Layer 1 defines pseudo-isotopies and proves Cerf's functional reduction. Layer 2 builds
two-parameter Cerf theory: the codimension-two strata, generic two-parameter families with their
gradient-like fields, and the semi-local lemmas. Layer 3 proves Cerf's pseudo-isotopy theorem.
Layer 4 defines `Wh₂` and `Wh₁⁺` and proves the Hatcher–Wagoner–Igusa computation of `π₀ P(M)`.

## Conventions

1. **Manifolds and function spaces.** As in CerfTheory, Conventions 1–5: manifolds are Mathlib
   types with `ChartedSpace`/`IsManifold` instances, functions carry Tau Ceti's weak Whitney
   topology, and paths of functions are jointly smooth and constant near the ends.
2. **Pseudo-isotopies.** For a compact smooth manifold M of dimension n, `P(M)` is the group of
   smooth diffeomorphisms f of `M × [0, 1]` with `f(x, 0) = (x, 0)` for `x ∈ M` and
   `pr₂ ∘ f = pr₂` on `∂M × [0, 1]` (Hatcher–Wagoner, Introduction, p. 8), with composition as
   product and the `C^∞` topology. For closed M this is Cerf's group (Introduction, Définition 2,
   p. 7), the relative diffeomorphism group `PseudoIsotopyGroup` of `Suggested.lean`. The group
   `J(M) ⊆ P(M)` of isotopies is the subgroup preserving `pr₂` everywhere.
3. **The function spaces of a pseudo-isotopy problem.** `𝓕(M)` is the space of smooth functions
   `M × [0, 1] → [0, 1]` equal to `pr₂` on a neighbourhood of `∂M × [0, 1]`, with `0` and `1`
   exactly on `M × {0}` and `M × {1}` and no critical points near `M × {0, 1}`; `𝓔(M) ⊆ 𝓕(M)` is
   the subspace of functions without critical points. These are the cornered triad functions of
   CerfTheory §1.3 for the triad `(M × [0, 1]; M × {0}, M × {1})` with frozen vertical boundary.
4. **Graphics.** The graphic of a path `(f_t)` in `𝓕(M)` is the set of `(t, c)` with c a critical
   value of `f_t`, labelled by indices (Cerf, Introduction, §5, p. 11). Two-parameter families are
   smooth maps `[0, 1]² → 𝓕(M)` in the sense of CerfTheory Conventions 5.
5. **Algebraic K-theory.** `St(A)` and `K₂(A)` are AlgebraicKTheory §§5.1–5.2's Steinberg group
   and its kernel to `E(A)`; `K₃` is GeneralAlgebraicKTheory's Quillen K-group in degree three.
   Steinberg generators are `x_ij(λ)` with the relations of Hatcher–Wagoner, Introduction, p. 9,
   which agree with AlgebraicKTheory §5.1's.

## Layer 1: pseudo-isotopies and the functional reduction

### 1.1 The pseudo-isotopy group

Define `P(M)` and `J(M)` (Conventions 2) with their topologies, the restriction homomorphism
`P(M) → Diff(M, ∂M)` to the top, and pseudo-isotopy as a relation on `Diff(M, ∂M)`. Prove that
`J(M)` is contractible (an isotopy is a path in the diffeomorphism group starting at the identity;
reparametrize it to the constant path), that isotopic diffeomorphisms are pseudo-isotopic, and
that pseudo-isotopy agrees with isotopy on `π₀` exactly when the image of `π₀ P(M)` in
`π₀ Diff(M, ∂M)` is trivial. Define the group structure on `π₀ P(M)` by stacking functions
(Hatcher–Wagoner, Chapter I, §1, p. 17) and state their Lemma 1.1 (p. 18): for `dim M ≥ 6`,
`π₀ P(M)` is abelian. Hatcher–Wagoner give no proof there and note that for `dim M ≥ 7` it follows
from the main theorem; this roadmap obtains it from §4.3.

*Needs:* CerfTheory §§1.1–1.3; GeometricTopology §§3.1–3.4; Tau Ceti `TauCeti.RelativeDiff`,
`TauCeti.Diff`, `TauCeti.Diffeotopy`.

**Checks.**
- For M a point, `P(M)` is the group of diffeomorphisms of `[0, 1]` fixing `0`, which is convex
  in `C^∞([0, 1], ℝ)` and hence contractible.

### 1.2 Cerf's functional reduction

Let `P(M)` act on `𝓕(M)` by `g · f = f ∘ g⁻¹`. Prove Cerf's lemma (Introduction, §3, Lemme,
p. 9; Hatcher–Wagoner, Chapter I, §1, p. 17): `𝓔(M)` is the orbit of `pr₂`, the stabilizer of
`pr₂` is `J(M)`, and the orbit map has a continuous section (for `f ∈ 𝓔(M)` flow `M × {0}` along
the normalized gradient of f for a fixed Riemannian metric), so `P(M) ≅ J(M) × 𝓔(M)` as spaces.
Deduce `π₀ P(M) ≅ π₀ 𝓔(M) ≅ π₁(𝓕(M), 𝓔(M), pr₂)`, using that `𝓕(M)` is convex, hence
contractible.

*Needs:* §1.1; CerfTheory §§1.3, 2.6; DifferentialGeometry Layer 3 (flows).

**Checks.**
- For a trivial h-cobordism `M × [0, 1]` the space `𝓔` is nonempty; the s-cobordism theorem
  (WhiteheadTorsionAndSCobordism §5.4) is the statement that `𝓔 ≠ ∅` for an h-cobordism exactly
  when its torsion vanishes, the "zero-parameter" case of the question asked here.

## Layer 2: two-parameter Cerf theory

### 2.1 The strata of codimension two

Define the codimension of a critical point, of a critical value and of a function, and the
strata `𝓕⁰, 𝓕¹, 𝓕²` (Cerf, Chapter I, §3.1, pp. 22–25; Hatcher–Wagoner,
Chapter I, §2, p. 20). Prove the normal forms of critical points of codimension 0, 1, 2 (Morse,
birth–death and swallowtail `−x₁² − ⋯ − x_i² + x_(i+1)² + ⋯ + x_(n−1)² ± x_n⁴`) and the
classification of `𝓕²` into six cases: a swallowtail point; two birth points at distinct levels; a
birth point and a double critical value of two Morse points; a birth point and a Morse point at
the same level; a triple critical value; two double critical values (Cerf, Chapter I, §3.1,
p. 25). Prove that `𝓕⁰ ∪ 𝓕¹ ∪ 𝓕²` is open, that `𝓕²` is a submanifold of codimension two of it,
that on each stratum of codimension at most two the stratum is locally the orbit of
`Diff(M × [0, 1]) × Diff([0, 1])` with locally trivial orbit map (Chapter I, §3.1, property 3°,
p. 24, and the Appendice, §1, Propositions 1 and 1′, to which Cerf refers there), and the local description of the strata of
Morse functions by the symmetric stratification (Chapter I, §3.2, Lemme 1, p. 26).

*Needs:* CerfTheory §§2.1–2.3, 2.5; HeegaardFloer §1.5 (jet transversality through order three,
extended here to order four for the swallowtail); Mathlib `ContDiffAt.implicitFunction`.

**Checks.**
- In one variable, `x⁴ + s x² + t x` is the swallowtail unfolding; its bifurcation set in the
  `(s, t)`-plane is the cusp `8s³ + 27t² = 0`, whose two branches are birth/death curves meeting
  at the swallowtail point `s = t = 0`.
- A function with three Morse points at one level has codimension two (one critical value of
  codimension two), not three: the codimension of a value is the number of points minus one.

### 2.2 Generic two-parameter families

Prove that two-parameter families transverse to the strata of codimension at most two are dense
among families with given generic boundary path, that their singular set in the parameter square
is a union of fold curves (births and deaths) with isolated swallowtail (dovetail) points, curves
of double values with isolated triple points and isolated intersections, and that every generic
path in the square crosses these transversally (Cerf, Chapter I, 2.2, Lemme des chemins
élémentaires, Proposition 1, p. 18, applied to the stratification of §2.1; Hatcher–Wagoner,
Chapter I, §2, the description of generic k-parameter families for `k ≤ 2`, pp. 20–31).

*Needs:* §2.1; CerfTheory §§2.4–2.5.

### 2.3 Gradient-like fields in families

For generic two-parameter families, construct families of gradient-like vector fields and prove
Hatcher–Wagoner's results of Chapter I: the general position of nice gradient-like fields in
families (§§3–4, pp. 32–53; Theorem 3.1 for generic k-parameter families), the codimension-two
handle-slide events, suspension (§5, p. 54), independence of birth and death points (§6, p. 62),
the lemma of independent trajectories (§7, Lemma 7.1, p. 64), and one- and two-parameter ordering
(§8, Propositions 8.1 and 8.2, p. 68): a generic path can be deformed so that critical points of
higher index lie above those of lower index, and similarly for two-parameter families under the
index bounds stated there. Hatcher–Wagoner's Probable Theorem 4.1 of Chapter I is not used.

*Needs:* §§2.1–2.2; CerfTheory §§3.1–3.4.

### 2.4 The semi-local lemmas

Prove Cerf's semi-local lemmas, each a statement that a graphic of one form can be deformed, rel
its ends, into a graphic of another, under stated index and dimension hypotheses: the crossing
lemmas (Chapter II, 4.1, Propositions 3 and 4), uniqueness of births (Chapter III, 1.3,
Corollaire 2) and of deaths with Smale's criterion (Chapter III, 2.4, Proposition 4), the
independent singularities lemma (Chapter IV, §1), the triangle lemma at a triple point
(Chapter IV, 2.2, Proposition 2), the beak lemmas at a birth on a critical level (Chapter IV, 3.3,
Proposition 4), and the swallowtail lemma (Chapter IV, 4.3, Proposition 5), as tabulated in
Cerf's Introduction, §5, pp. 11–12. Prove Hatcher–Wagoner's deformations of the graphic
(Chapter V): cancelling critical points (§1, p. 172), introducing critical
points (§2, p. 180), the two-index reduction (§3, p. 184), the butterfly and the
elliptic umbilic (§4, p. 199) and the elimination of dovetails (§5, p. 206).

*Needs:* §§2.1–2.3; CerfTheory §§3.2a, 3.4; WhiteheadTorsionAndSCobordism §5.2.

**Checks.**
- The dovetail (swallowtail) lemma introduces or removes a cancelling pair along a closed curve in
  the graphic of a one-parameter family: in the graphic it replaces a pair of crossing births and
  deaths by an "eye" and back, without changing the end functions.

## Layer 3: Cerf's pseudo-isotopy theorem

### 3.1 Ordered functions

Prove Cerf's Théorème 1 (Chapter V, 1.1): for a compact triad satisfying the hypotheses of the
h-cobordism theorem in the relevant range, the space of excellent ordered functions (critical
values increasing with the index) is connected; route through the crossing, birth and triangle
lemmas of §2.4.

*Needs:* §2.4; CerfTheory §§2.5, 3.2a.

### 3.2 Functions with two indices

Prove Cerf's Théorème 2 (Chapter V, 2.1): for suitable i the space `𝓖` of ordered functions whose
critical points have indices i and `i + 1` is connected, using the beak and swallowtail lemmas.

*Needs:* §3.1.

### 3.3 The nerve and the algebraic lemma

Build the algebraic complexes of Cerf's Chapter VI from `GL(q, ℤ)`, triangular and symmetric
subgroups, prove the fundamental lemma (Chapter VI, §3) giving generators of the relative `π₁`, and
the covering of the nerve of `𝓖_q` (Chapter VII, §§1–3), identifying each generator with a
codimension-two singularity whose semi-local lemma (§2.4) lifts it.

*Needs:* §§2.4, 3.2; AlgebraicKTheory §§1.1–1.3.

### 3.4 Connectedness of the space of functions without critical points

Prove Cerf's Théorème 3 (Chapter VII, 4.2): `𝓔(V)` is connected, and hence Théorème 0
(Introduction, p. 8; `connectedSpace_pseudoIsotopy`): for V closed, simply connected, of dimension
at least five, `P(V)` is connected. Deduce Corollaire 2 (p. 8): for `n ≥ 6`,
`π₀ Diff⁺(Dⁿ) = 0`, `π₀ Diff⁺(Sⁿ⁻¹) ≅ Γₙ` and `π₀ Diff⁺(Sⁿ)` is an extension of `Γₙ₊₁`, from the
exact sequence `π₀ Diff(Dⁿ) → π₀ Diff(Sⁿ⁻¹) → Γₙ → 0` stated there.

*Needs:* §§1.2, 3.1–3.3.

**Checks.**
- Simple connectivity is needed (Cerf, Introduction, Remarque 6, p. 9, citing Siebenmann's
  counterexamples by a torsion invariant of pseudo-isotopies); in Layer 4 this invariant is the
  class in `Wh₂` or `Wh₁⁺`.

## Layer 4: the Hatcher–Wagoner obstructions

### 4.1 The groups `Wh₂` and `Wh₁⁺`

For a group π define `W(±π) ⊆ St(ℤ[π])`, the subgroup generated by the words
`w_ij(±g) = x_ij(±g) x_ji(∓g⁻¹) x_ij(±g)`, and
`Wh₂(π) = K₂(ℤ[π]) / (K₂(ℤ[π]) ∩ W(±π))` (Hatcher–Wagoner, Introduction, pp. 9–10). For a
`ℤ[π]`-module Γ (in the application `ℤ/2 × π₂ M` with trivial action on `ℤ/2`) define
`Wh₁⁺(π; Γ)` as the free abelian group on `Γ × π` modulo the relations
`a·σ = a^τ · τστ⁻¹` and `b · 1 = 0` (p. 10). Prove functoriality, `Wh₂(1) = 0` from
`K₂(ℤ) = ℤ/2` generated by `w₁₂(1)⁴` (p. 11, from AlgebraicKTheory §5.2) and `Wh₁⁺(1; Γ) = 0`.

*Needs:* AlgebraicKTheory §§5.1–5.2; WhiteheadTorsionAndSCobordism §1.1.

### 4.2 The first obstruction Σ

Prove the geometric realization of the Steinberg group by one-parameter families of handle
decompositions with handles of two adjacent indices (Chapter II, §1, Theorem 1.1, p. 79;
multi-level words, §2, p. 98), the presentations of `Wh₂` and the construction of Σ on paths (Chapter III, §§1–3, pp. 103–125), and construct
`Σ : π₀ P(M) → Wh₂(π₁ M)` (Chapter IV, §1, p. 126), well defined by the three basic relations and
their invariance (Chapter IV, §§2–3, pp. 131–171). Prove that Σ is a surjective homomorphism for
`dim M ≥ 5` (main theorem, p. 11).

*Needs:* §§1.2, 2.3–2.4, 4.1; WhiteheadTorsionAndSCobordism §§5.1–5.3; CerfTheory §3.2a.

### 4.3 The second obstruction and the exact sequence

Identify the kernel of Σ geometrically (Chapter VI, p. 211), construct the second obstruction
from nested eyes in the graphic (Chapter VII, p. 220, and Part II, §2, p. 244), and prove
Igusa's exact sequence for compact connected M of dimension at least six:
`K₃(ℤ[π]) --χ--> Wh₁⁺(π; ℤ/2 × π₂ M) → π₀ P(M) --Σ--> Wh₂(π) → 0`, with `χ = 0` and a splitting
`Θ_σ` depending on a section of the first Postnikov stage when the first k-invariant `k₁ M`
vanishes, the restriction of `Θ_σ` to `ker Σ` being Hatcher–Wagoner's Θ and independent of σ
(Igusa, as restated in Singh, arXiv:2111.15658v3, §1, Introduction). Hatcher–Wagoner's main
theorem (p. 11), that `Σ ⊕ Θ` is an isomorphism for `dim M ≥ 7` (with the note added in proof
lowering this to 6), is the case `k₁ M = 0`; their definition of Θ is valid only in that case
(Singh, §1).

*Needs:* §§4.1–4.2; GeneralAlgebraicKTheory Layer 3 (Quillen K-theory of rings); AlgebraicTopology
§§8.19–8.20 (twisted Eilenberg–MacLane fibrations and Postnikov sections, for the first k-invariant).

### 4.4 Consequences

Prove the product and duality formulae (Chapter VIII, p. 231; Part II, §4, p. 264) and the
comparison of pseudo-isotopy with isotopy through the restriction `P(M) → Diff(M, ∂M)` (Part II,
§5, p. 271). Recover Cerf's theorem in the simply connected case from Layer 4 when
`dim M ≥ 6` (both outer groups vanish), consistently with §3.4.

*Needs:* §§3.4, 4.1–4.3.

**Checks.**
- For `π₁ M = ℤ/2` and `π₂ M = 0`, `Wh₁⁺(ℤ/2; ℤ/2) ≅ ℤ/2`, while `Wh₁⁺(ℤ/2 * ℤ/2; ℤ/2)` is not
  finitely generated (Hatcher–Wagoner, Introduction, p. 12): the second obstruction does not
  behave additively under connected sum.

## Scope and ownership

This roadmap owns the pseudo-isotopy groups and Cerf's functional reduction (Layer 1),
two-parameter Cerf theory on triads with frozen vertical boundary: the codimension-two strata,
generic two-parameter families, gradient-like fields in families with Hatcher–Wagoner's
independence and ordering results, and the semi-local lemmas of Cerf and Hatcher–Wagoner
(Layer 2), Cerf's pseudo-isotopy theorem with its corollaries for discs and spheres (Layer 3), and
the groups `Wh₂`, `Wh₁⁺`, the obstructions Σ and Θ and the Hatcher–Wagoner–Igusa computation of
`π₀ P(M)` (Layer 4).

It does not own: one-parameter Cerf theory, generic paths, gradient-like fields and the
handle-move theorem (CerfTheory); the Whitehead group, the handle chain complex and the
s-cobordism theorem (WhiteheadTorsionAndSCobordism); the Steinberg group and `K₂`
(AlgebraicKTheory) and Quillen's higher K-groups (GeneralAlgebraicKTheory); the stable
four-dimensional pseudo-isotopy theorem and nested-eye families in dimension four
(FourManifolds); the higher homotopy groups of `P(M)`, the stability theorem and Waldhausen's
A-theory, which are outside this roadmap. KirbyCalculus consumes §§2.1–2.4 for its
three-dimensional graphics.

## Exact supplier contracts

### From Mathlib

`Set.Icc`, `ModelWithCorners.prod`, `modelWithCornersEuclideanHalfSpace`, `ContDiffAt.implicitFunction`,
`ConnectedSpace`, `SimplyConnectedSpace`, `CompactSpace`.

### From Tau Ceti

`TauCeti.RelativeDiff`, `TauCeti.Diff`, `TauCeti.Diffeotopy`, the weak Whitney topology on
diffeomorphism groups (scoped `TauCeti.DiffeomorphWeakWhitney`).

### From TauCetiRoadmap.CerfTheory

§§1.1–1.3 (triad functions, relative and cornered triads), §§2.1–2.6 (birth–death points, the
strata of codimension at most one, generic paths, Cerf's one-parameter theorem, lifting of paths
without critical points), §§3.1–3.4 (gradient-like fields, Morse–Smale data, handle moves and their
effect along generic paths).

### From TauCetiRoadmap.WhiteheadTorsionAndSCobordism

§1.1 (Whitehead groups), §§5.1–5.3 (handle chain complex, Whitney trick with fundamental group,
handle trading), §5.4 (the s-cobordism theorem).

### From TauCetiRoadmap.AlgebraicKTheory

§§1.1–1.3 (elementary matrices), §§5.1–5.2 (Steinberg groups, `K₂`, `K₂(ℤ)`).

### From TauCetiRoadmap.GeneralAlgebraicKTheory

Layer 3 (Quillen K-theory of rings, for `K₃(ℤ[π])`).

### From TauCetiRoadmap.AlgebraicTopology

§§8.19–8.20 (twisted Eilenberg–MacLane fibrations and Postnikov sections of Kan complexes).

### From TauCetiRoadmap.GeometricTopology

§§3.1–3.3 (the diffeomorphism group, smooth families, isotopy extension), §3.4 (Smale's theorem
on the disc and the square).

### From TauCetiRoadmap.HeegaardFloer

§1.5 (jet transversality and the parametrized birth–death normal form), extended in §2.1.

### From TauCetiRoadmap.DifferentialGeometry

Layer 3 (flows of vector fields).

## References

- J. Cerf, [*La stratification naturelle des espaces de fonctions différentiables réelles et le
  théorème de la pseudo-isotopie*](http://www.numdam.org/item/PMIHES_1970__39__5_0/), Publ. Math.
  IHÉS 39 (1970) 5–173, cited in its own pagination (pp. 7–173): Introduction, Définition 2, p. 7,
  Théorème 0 and Corollaire 2, p. 8, Remarque 6 and Lemme, p. 9, §5, pp. 11–12; Chapter I, §2,
  2.2, Proposition 1, p. 18, §3.1, pp. 22–25, and Appendice, §1, §3.2, Lemme 1, p. 26; Chapter II, 4.1; Chapter III, 1.3
  and 2.4; Chapter IV, §§1–4; Chapter V, 1.1 and 2.1; Chapter VI, §3; Chapter VII, §§1–4.
- A. Hatcher and J. Wagoner, [*Pseudo-isotopies of compact
  manifolds*](http://www.numdam.org/item/AST_1973__6__1_0/), Astérisque 6 (1973), cited in its
  own pagination: Introduction, pp. 8–12 (definitions, the groups `Wh₂` and `Wh₁⁺`, the main
  theorem with the note added in proof); Chapter I, §§1–8, pp. 16–78, with Lemma 1.1, p. 18;
  Chapters II–VIII, pp. 79–235; Part II (Hatcher), §§2, 4, 5, pp. 244–275.
- O. Singh, [*Pseudo-isotopies and diffeomorphisms of 4-manifolds*](https://arxiv.org/abs/2111.15658v3),
  arXiv:2111.15658v3, §1 (Introduction): the statement of Igusa's exact sequence, the vanishing
  of χ and the splitting when `k₁ = 0`, and the remark on the range of Hatcher–Wagoner's Θ.
- K. Igusa, *What happens to Hatcher and Wagoner's formula for `π₀ C(M)` when the first Postnikov
  invariant of M is nontrivial?*, in Algebraic K-Theory, Number Theory, Geometry and Analysis,
  Lecture Notes in Math. 1046, Springer (1984): the exact sequence of §4.3, cited through Singh.
