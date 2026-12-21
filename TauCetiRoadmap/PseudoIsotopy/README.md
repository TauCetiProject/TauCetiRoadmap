# Roadmap: pseudo-isotopy and two-parameter Cerf theory

**Summary.** A pseudo-isotopy of a compact smooth manifold M is a diffeomorphism of `M × [0, 1]`
that is the identity on `M × {0}` and preserves the levels near `∂M × [0, 1]`. Its restriction to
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
sequence splits when the first k-invariant of M vanishes. For simply connected M the groups
`Wh₁⁺` and `Wh₂` on either side of `π₀ P(M)` vanish and Cerf's theorem is recovered.

The roadmap builds on [CerfTheory](../CerfTheory/README.md), which supplies triad functions,
generic one-parameter paths, gradient-like fields and handle moves, on the
WhiteheadTorsionAndSCobordism roadmap for the handle chain complex over `ℤ[π]`, the Whitney trick
with fundamental group and handle trading, and on
[AlgebraicKTheory](../AlgebraicKTheory/README.md) for the Steinberg group and `K₂`. It
feeds the KirbyCalculus roadmap, which uses the semi-local lemmas of Layer 2 to simplify Cerf
graphics, and it is the high-dimensional counterpart of the stable four-dimensional
pseudo-isotopy theorem of [FourManifolds](../FourManifolds/README.md).

Layer 1 defines pseudo-isotopies and proves Cerf's functional reduction. Layer 2 builds
two-parameter Cerf theory on compact cornered triads with frozen vertical boundary, `M × [0, 1]`
being the case used here: the codimension-two strata, generic two-parameter families with their
gradient-like fields, and the semi-local lemmas. Layer 3 proves Cerf's pseudo-isotopy theorem.
Layer 4 defines `Wh₂`, `Wh₁⁺` and the first k-invariant and proves the Hatcher–Wagoner–Igusa
exact sequence for `π₀ P(M)`.

## Conventions

1. **Manifolds and function spaces.** As in CerfTheory, Conventions 1–5: manifolds are Mathlib
   types with `ChartedSpace`/`IsManifold` instances, functions carry Tau Ceti's weak Whitney
   topology, and paths of functions are jointly smooth and constant near the ends.
2. **Pseudo-isotopies.** For a compact smooth manifold M of dimension n, `P(M)` is the group of
   smooth diffeomorphisms f of `M × [0, 1]` with `f(x, 0) = (x, 0)` for `x ∈ M` and
   `pr₂ ∘ f = pr₂` on a neighbourhood of `∂M × [0, 1]`, with composition as product and the `C^∞`
   topology, so that `P(M)` acts on the space `𝓕(M)` of Conventions 3. Hatcher–Wagoner
   (Introduction, p. 9) ask `pr₂ ∘ f = pr₂` on `∂M × [0, 1]` only; their group does not act on
   `𝓕(M)`, and §1.1 proves that the inclusion of `P(M)` into it is a weak homotopy equivalence.
   For closed M both are Cerf's group (Introduction, Définition 2, p. 7), the relative
   diffeomorphism group `PseudoIsotopyGroup` of `Suggested.lean`. The group
   `J(M) ⊆ P(M)` of isotopies is the subgroup preserving `pr₂` everywhere.
3. **The function spaces of a pseudo-isotopy problem.** `𝓕(M)` is the space of smooth functions
   `M × [0, 1] → [0, 1]` equal to `pr₂` on a neighbourhood of `∂M × [0, 1]`, with `0` and `1`
   exactly on `M × {0}` and `M × {1}` and no critical points near `M × {0, 1}`; `𝓔(M) ⊆ 𝓕(M)` is
   the subspace of functions without critical points. For a compact cornered triad `(W; V₀, V₁)`
   with frozen vertical boundary `∂_vW ≅ ∂V₀ × [0, 1]` and collar c (CerfTheory §1.3; the vertical
   boundary is empty for a triad without corners), `𝓕(W)` is its function space, the smooth
   `f : W → [0, 1]` with `f⁻¹(0) = V₀`, `f⁻¹(1) = V₁`, equal to the reference function `pr₂` on the
   frozen collar and with no critical points on `∂W`, and `𝓔(W) ⊆ 𝓕(W)` the functions without
   critical points. For `W = M × [0, 1]`, with vertical boundary `∂M × [0, 1]` and the collar
   `c((y, t), s) = (γ(y, s), t)` given by a smooth collar `γ : ∂M × [0, 1) → M`, the frozen collar
   is `γ(∂M × [0, 1/2)) × [0, 1]`, and `𝓕(M × [0, 1])` is the subspace of the functions of `𝓕(M)`
   equal to `pr₂` there, a proper subspace when `∂M` is nonempty. Layer 2 is stated for `𝓕(W)`;
   Layers 1, 3 and 4 work in `𝓕(M)`, which for closed M is `𝓕(M × [0, 1])`, and Layers 3 and 4
   apply Layer 2 to it through the case `W = M × [0, 1]` and the comparison of §1.2.
4. **Graphics.** The graphic of a path `(f_t)` in `𝓕(W)` is the set of `(t, c)` with c a critical
   value of `f_t`, labelled by indices (Cerf, Introduction, §5, p. 11). Two-parameter families are
   smooth maps `[0, 1]² → 𝓕(W)` in the sense of CerfTheory Conventions 5. Gradient-like fields
   for functions in `𝓕(W)` are taken equal, on the frozen collar, to the gradient of `pr₂` for a
   metric that is a product there (the prescribed field of CerfTheory §3.1 in the relative case);
   the collar is then invariant under their flows, so the trajectories through critical points
   avoid it.
5. **Algebraic K-theory.** `St(A)` and `K₂(A)` are AlgebraicKTheory §§5.1–5.2's Steinberg group
   and its kernel to `E(A)`; `K₃` is GeneralAlgebraicKTheory's Quillen K-group in degree three.
   Steinberg generators are `x_ij(λ)` with the relations of Hatcher–Wagoner, Introduction, p. 9,
   which agree with AlgebraicKTheory §5.1's.

## Layer 1: pseudo-isotopies and the functional reduction

### 1.1 The pseudo-isotopy group

Define `P(M)` and `J(M)` (Conventions 2) with their topologies, the restriction homomorphism
`P(M) → Diff(M)` to the top, and pseudo-isotopy as a relation on `Diff(M)`. Prove that
`J(M)` is contractible (an isotopy is a path in the diffeomorphism group starting at the identity;
reparametrize it to the constant path), that isotopic diffeomorphisms are pseudo-isotopic, and
that pseudo-isotopy agrees with isotopy on `π₀` exactly when the image of `π₀ P(M)` in
`π₀ Diff(M)` is trivial.

Prove that the inclusion of `P(M)` into Hatcher–Wagoner's group, the diffeomorphisms f of
`M × [0, 1]` with `f(x, 0) = (x, 0)` and `pr₂ ∘ f = pr₂` on `∂M × [0, 1]` (Conventions 2), is a
weak homotopy equivalence, so that the two groups have the same `π₀`. Route: both groups map, by
taking germs along `∂M × [0, 1]`, to contractible spaces of germs: for `P(M)` the germs of
isotopies of a collar of `∂M` starting at the identity; for Hatcher–Wagoner's group germs that
restrict on `∂M × [0, 1]` to an isotopy of `∂M` starting at the identity, these isotopies forming
a contractible space (Hatcher–Wagoner, Chapter I, §1, Remark, p. 19), and the germs equal to the
identity on `∂M × [0, 1]` contracting by rescaling in a collar of `∂M`. Both maps are fibrations
by isotopy extension, with the same fibre, the pseudo-isotopies equal to the identity near
`∂M × [0, 1]`.

Prove that concordance implies isotopy in codimension at least three: if Q is a compact manifold
and N a manifold with `dim N ≥ dim Q + 3`, two embeddings `Q → N` that agree near `∂Q` and are
concordant, that is, joined by an embedding `Q × [0, 1] → N × [0, 1]` that meets `N × {i}` exactly
in the image of `Q × {i}`, restricts there to the two embeddings and is the product near
`∂Q × [0, 1]`, are isotopic rel a neighbourhood of `∂Q` (Hudson, *Concordance, isotopy, and
diffeotopy*, Theorem 2.1 and Addendum 2.1.2, as stated by Muñoz-Echániz, Theorem 3.1, p. 12, for
a compact submanifold meeting the boundary of a compact ambient manifold transversally, to which
this form reduces by cutting N along the boundary of a tubular neighbourhood of the image of a
collar of `∂Q`; recalled in Cerf, Introduction, Remarque 5, p. 9; Hatcher–Wagoner use it in this
relative form, Chapter I, p. 19).
Deduce Hatcher–Wagoner's Lemma 1.1 (Chapter I, §1, p. 18, proved on p. 19): for `dim M ≥ 6`,
`π₀ P(M)` is abelian. Route: fix `3 ≤ k ≤ dim M − 3`, an ordered Morse function f on M and a
regular value c separating the critical points of index less than k from the others; both
`A = f⁻¹(−∞, c]` and `B = f⁻¹[c, ∞)` are built from handles whose cores have codimension at
least three in M, so the concordance theorem, applied handle by handle with isotopy extension,
deforms two pseudo-isotopies F and G within `P(M)` until F is the identity on `A × [0, 1]` and G
the identity on `B × [0, 1]`, and then F and G commute.

*Needs:* CerfTheory §§1.1–1.3, 3.2 and 3.2a (general position of gradient-like fields, ordered
handle decompositions); GeometricTopology §§1.1, 3.1–3.3; Tau Ceti `TauCeti.RelativeDiff`,
`TauCeti.Diff`, `TauCeti.Diffeotopy`.

**Checks.**
- For M a point, `P(M)` is the group of diffeomorphisms of `[0, 1]` fixing `0`, which is convex
  in `C^∞([0, 1], ℝ)` and hence contractible.
- For `M = [0, 1]` and `0 < ε < 4`, `g(x, t) = (x, t + ε x(1 − x) t(1 − t))` is a diffeomorphism
  of the square (its t-derivative is at least `1 − ε/4 > 0`) that is the identity on `M × {0}` and
  preserves levels on `{0, 1} × [0, 1]`, so it lies in Hatcher–Wagoner's group; it preserves levels
  on no neighbourhood of `{0, 1} × [0, 1]`, so it is not in `P(M)`, and `g · pr₂ = pr₂ ∘ g⁻¹`
  differs from `pr₂` at every point with `0 < x < 1` and `0 < t < 1`, so it is not in `𝓕(M)`.

### 1.2 Cerf's functional reduction

Let `P(M)` act on `𝓕(M)` by `g · f = f ∘ g⁻¹`. Prove Cerf's lemma (Introduction, §3, Lemme,
p. 9; Hatcher–Wagoner, Chapter I, §1, p. 17): `𝓔(M)` is the orbit of `pr₂`, the stabilizer of
`pr₂` is `J(M)`, and the orbit map has a continuous section (for `f ∈ 𝓔(M)` flow `M × {0}` along
the normalized gradient of f for a product metric on `M × [0, 1]`, so that the section is the
identity near `∂M × [0, 1]`, where `f = pr₂`), so `P(M) ≅ J(M) × 𝓔(M)` as spaces.
Deduce `π₀ P(M) ≅ π₀ 𝓔(M) ≅ π₁(𝓕(M), 𝓔(M), pr₂)`, using that `𝓕(M)` is convex, hence
contractible. Under these bijections composition in `P(M)` corresponds to stacking: for f and g
equal to `pr₂` near `M × {0, 1}`, `f # g` is `f(x, 2t)/2` for `t ≤ 1/2` and `(1 + g(x, 2t − 1))/2`
for `t ≥ 1/2`, and the same for paths (Hatcher–Wagoner, Chapter I, §1, p. 18).

Prove that for every smooth collar γ of `∂M` the inclusion `𝓔(M × [0, 1]) ⊆ 𝓔(M)` of
Conventions 3 is a weak homotopy equivalence, so that, both function spaces being convex, the
inclusion of pairs induces bijections `π₀ 𝓔(M × [0, 1]) ≅ π₀ 𝓔(M)` and
`π₁(𝓕(M × [0, 1]), 𝓔(M × [0, 1]), pr₂) ≅ π₁(𝓕(M), 𝓔(M), pr₂)`. Route: let `ρ_s`, `s ∈ [0, 1]`,
be a smooth family of embeddings of `[0, 1)` into itself with `ρ₀ = id`, `ρ_s(r) ≥ r`,
`ρ_s(r) = r` for r near 1 and `ρ₁(0) = 1/2`, and `λ_s` the embedding of M equal to
`γ ∘ (id × ρ_s) ∘ γ⁻¹` on the image of γ and to the identity off it. Replacing f by the function
equal to `f ∘ (λ_s × id)⁻¹` on the image of `λ_s × id` and to `pr₂` off it gives a smooth
function, since f equals `pr₂` near `∂M × [0, 1]`, continuous in f and s; it has the critical
points of f moved by `λ_s × id` and no others, it stays in `𝓕(M × [0, 1])` when f is there, and
at `s = 1` it lies in `𝓕(M × [0, 1])`. This deforms every compact family in `𝓔(M)`, through
`𝓔(M)`, into `𝓔(M × [0, 1])`, keeping in `𝓔(M × [0, 1])` the members already there.

*Needs:* §1.1; CerfTheory §§1.3, 2.6; DifferentialGeometry Layer 3 (flows); GeometricTopology
§1.1 (collars).

**Checks.**
- For a trivial h-cobordism `M × [0, 1]` the space `𝓔` is nonempty; a triad is a product exactly
  when its space of functions without critical points is nonempty (Cerf, Introduction, §3,
  p. 10), so the s-cobordism theorem (WhiteheadTorsionAndSCobordism §5.4) is the statement that,
  for an h-cobordism of dimension at least six, `𝓔 ≠ ∅` exactly when its torsion vanishes, the
  "zero-parameter" case of the question asked here.

## Layer 2: two-parameter Cerf theory

Throughout this layer `(W; V₀, V₁)` is a compact cornered triad of dimension `n + 1` with frozen
vertical boundary, `𝓕(W)` its function space (Conventions 3 and 4); `W = M × [0, 1]`, whose
function space §1.2 compares with `𝓕(M)`, is the case Layers 3 and 4 use, and KirbyCalculus
applies §§2.2–2.4 to surgery traces, which are not products. Cerf states Chapters I–IV for compact
triads without vertical boundary, and Hatcher–Wagoner state Chapter I and Chapter V for functions
on `M × [0, 1]`. The statements below concern the family near its critical points, its critical
values and the trajectories of gradient-like fields between critical points. For a compact family
the critical points lie in a compact subset of the interior of W away from the frozen collar
(CerfTheory §1.2, uniform interior), every perturbation in the proofs can be supported there, and
the trajectories through critical points avoid the collar (Conventions 4), so the proofs of the
sources apply to cornered triads unchanged, except where §2.1 says how the symmetry group is
adapted. Two parts are stated for `W = M × [0, 1]` only, as in the source and as Layers 3 and 4 use
them: Hatcher–Wagoner's suspension (§2.3), which changes the manifold, and their deformations of
Chapter V (§2.4), whose two-index reduction uses that `M × [0, 1]` is an h-cobordism.

### 2.1 The strata of codimension two

Define the codimension of a critical point, of a critical value and of a function, and the strata
`𝓕⁰, 𝓕¹, 𝓕²` (Cerf, Chapter I, §3.1, pp. 22–25; Hatcher–Wagoner, Chapter I, §2, p. 20). Prove the
normal forms of critical points of codimension 0, 1, 2 (Morse, birth–death and swallowtail
`−x₁² − ⋯ − x_i² + x_(i+1)² + ⋯ + x_n² ± x_(n+1)⁴`, in local coordinates of the `(n + 1)`-manifold
W; Hatcher–Wagoner, Chapter I, §2, p. 21, index the same way for `W = M × [0, 1]`, while Cerf's n is
the dimension of the triad) and the classification of `𝓕²` into six cases: a swallowtail point; two
birth points at distinct levels; a birth point and a double critical value of two Morse points; a
birth point and a Morse point at the same level; a triple critical value; two double critical values
(Cerf, Chapter I, §3.1, p. 25). Prove that `𝓕⁰ ∪ 𝓕¹ ∪ 𝓕²` is open, that `𝓕²` is a submanifold of
codimension two of it, that on each stratum of codimension at most two the stratum is locally the
orbit, with locally trivial orbit map, of the group of pairs `(g, φ)`, g a diffeomorphism of W
preserving `V₀` and `V₁` and φ one of `[0, 1]`, with g equal to `id × φ` on the frozen collar,
acting by `f ↦ φ ∘ f ∘ g⁻¹` (Cerf, for a triad without vertical boundary and the group
`Diff(W) × Diff([0, 1])`: Chapter I, §3.1, property 3°, p. 24, and the Appendice, §1, Propositions 1
and 1′, to which Cerf refers there; the condition on the collar is kept by building g from
gradient-like fields of the form of Conventions 4), and the local description of the strata of Morse
functions by the symmetric stratification (Chapter I, §3.2, Lemme 1, p. 26).

*Needs:* CerfTheory §§1.2–1.3, 2.1–2.3, 2.5 (with §2.2 the parametrized birth–death normal form
and §2.5 birth–death genericity, the relative jet transversality through order three); Mathlib
`ContDiffAt.implicitFunction`.

**Checks.**
- In one variable, `x⁴ + s x² + t x` is the swallowtail unfolding; its bifurcation set in the
  `(s, t)`-plane is the cusp `8s³ + 27t² = 0`, whose two branches are birth/death curves meeting
  at the swallowtail point `s = t = 0`.
- A function with three Morse points at one level has codimension two (one critical value of
  codimension two), not three: the codimension of a value is the number of points minus one.

### 2.2 Generic two-parameter families

Prove that a two-parameter family in `𝓕(W)` whose restriction to the boundary of the parameter
square is transverse to the strata of partial spatial jets through order four can be made transverse
to them on the whole square by a perturbation fixed near that boundary and on the frozen collar.
Route: as in the route of CerfTheory §2.5's birth–death genericity, which treats order three, cover
the part of `[0, 1]² × W` off a smaller collar of `∂W`, which contains every critical point of the
family (CerfTheory §1.2, uniform interior), by finitely many jet charts with compact pieces and
treat them in turn, each perturbation a polynomial in the chart coordinates multiplied by a bump
function of the space variable and a cutoff of the parameters vanishing near the boundary of the
square; here the polynomials have degree at most four, and in each chart the universal family over
the finite-dimensional space of their coefficients is a submersion onto the partial spatial jets
through order four, so by Sard's theorem (DifferentialGeometry §10.2) almost every small coefficient
vector gives a family transverse to the strata on that chart's compact piece; transversality on the
charts already treated persists under the later, smaller perturbations by openness. These conditions
concern one point at a time; the coincidences of critical values are made transverse in a second
step, as in the generic approximation of CerfTheory §2.5: add `Σ_i a_i β_i(x)`, multiplied by the
same cutoff of the parameters, with `β_i` bump functions equal to `1` near the branches of critical
points over the finitely many pieces of the square and the constants `a_i` small and chosen by
Sard's theorem applied to the map sending a parameter and the `a_i` to the differences of the
critical values at those branches. Deduce that two-parameter families transverse to the strata of
codimension at most two are dense among families with given generic boundary path, that their
singular set in the parameter square is a union of fold curves (births and deaths) with isolated
swallowtail (dovetail) points, curves of double values with isolated triple points and isolated
intersections, and that every generic path in the square crosses these transversally
(Hatcher–Wagoner, Chapter I, §2: local triviality of the stratification through codimension three,
p. 22, approximation of k-parameter families by generic ones for `k ≤ 2`, pp. 27–28, and the
description of generic k-parameter families, pp. 20–31, for functions on `M × [0, 1]`; on a
cornered triad by the same proofs, as explained at the head of this layer).

*Needs:* §2.1; CerfTheory §§1.2, 2.4–2.5 (with §2.5 birth–death genericity, the relative jet
transversality through order three); DifferentialGeometry §10.2 (Sard).

### 2.3 Gradient-like fields in families

For generic two-parameter families in `𝓕(W)`, construct families of gradient-like vector fields of
the form of Conventions 4 and prove Hatcher–Wagoner's results of Chapter I, which they state for
functions on `M × [0, 1]` and which hold on cornered triads by the same proofs: the existence of
nice families of gradient-like fields for generic k-parameter families with `k ≤ 2` (§3,
Theorem 3.1, p. 42), the partial general position used in the later sections, in which, for the
pairs of components of strata of the singular set named where it is applied, the family is deformed
until the stable set of one is transverse to the unstable set of the other (§4, pp. 51–53, by
isotopies of intermediate level surfaces as in the example there), the codimension-two
handle-slide events, suspension for `W = M × [0, 1]` only (§5, p. 54), independence of birth and
death points (§6, p. 62), the lemma of independent trajectories (§7, Lemma 7.1, p. 65), and one- and two-parameter ordering (§8,
Proposition 8.1, p. 68, and Proposition 8.2, p. 70): a generic path can be deformed so that
critical points of higher index lie above those of lower index, and similarly for two-parameter
families under the index bounds stated there. Hatcher–Wagoner's Probable Theorem 4.1 of Chapter I,
general position for all pairs of components at once, is not used.

*Needs:* §§2.1–2.2; CerfTheory §§1.2–1.3, 3.1–3.4.

### 2.4 The semi-local lemmas

Prove Cerf's semi-local lemmas for paths in `𝓕(W)`, each a statement that a graphic of one form can
be deformed, rel its ends, into a graphic of another, under stated index and dimension hypotheses
(Cerf proves them for triads without vertical boundary; they hold on cornered triads by the same
proofs, as explained at the head of this layer): the crossing lemmas (Chapter II, 4.1, Propositions
3 and 4), uniqueness of births (Chapter III, 1.3, Corollaire 2) and of deaths with Smale's criterion
(Chapter III, 2.4, Proposition 4), the independent singularities lemma (Chapter IV, §1), the
triangle lemma at a triple point (Chapter IV, 2.2, Proposition 2), the beak lemmas at a birth on a
critical level (Chapter IV, 3.3, Proposition 4), and the swallowtail lemma (Chapter IV, 4.3,
Proposition 5), as tabulated in Cerf's Introduction, §5, pp. 11–12. For paths in
`𝓕(M × [0, 1])`, prove Hatcher–Wagoner's deformations of the graphic (Chapter V): cancelling
critical points (§1, p. 172), introducing critical points (§2, p. 180), the two-index reduction
(§3, p. 184), the butterfly and the elliptic umbilic (§4, p. 199) and the elimination of dovetails
(§5, p. 206).

*Needs:* §§2.1–2.3; CerfTheory §§1.3, 3.2a, 3.4; the WhiteheadTorsionAndSCobordism roadmap §§5.1–5.3.

**Checks.**
- The swallowtail lemma deforms, rel its ends, a graphic in which a birth and a death of
  different pairs are joined through a crossing (the swallowtail picture of Cerf's table,
  Introduction, §5, p. 12) into a single arc with no birth or death. It does not remove an eye, a
  birth followed by the death of the same pair: that is what uniqueness of deaths (Chapter III,
  2.4, Proposition 4) removes, under its hypotheses.

## Layer 3: Cerf's pseudo-isotopy theorem

### 3.1 Ordered functions

An excellent function is ordered when no two of its critical points form an inversion, a pair in
which the point of higher index has the smaller critical value; an arbitrary triad function is
ordered when every excellent function close enough to it is ordered, so the ordered functions form
an open set `𝒪` (Cerf, Chapter V, 1.1, Définitions 1 and 2, p. 95). Prove Cerf's Théorème 1
(Chapter V, 1.1, p. 96): for every compact triad, with no further hypothesis, `𝒪` is
path-connected; equivalently (Théorème 1′), any two excellent ordered functions are joined by a
good path, one meeting the codimension-one strata transversally at finitely many times, through
ordered functions of codimension at most one. Route: by induction on the number of inversions,
through the crossing, birth and triangle lemmas of §2.4.

*Needs:* §2.4; CerfTheory §§2.5, 3.2a.

### 3.2 Functions with two indices

Let V be a closed connected manifold of dimension `n − 1` and `W = V × [0, 1]`. For
`0 ≤ i ≤ n − 1` let `𝓖_i` be the union over `q ≥ 0` of the ordered Morse functions with q
critical points of index i and q of index `i + 1`, and of the codimension-one strata between
consecutive q, whose functions have one birth point of index i with the q critical points of
index i below its level and the q of index `i + 1` above it (Cerf, Chapter V, 2.1, p. 100).
Prove Cerf's Théorème 2 (Chapter V, 2.1, p. 100): if `n ≥ 6`, V is simply connected and
`2 ≤ i ≤ n − 3`, then `𝓖_i` is path-connected, using the beak and swallowtail lemmas.

*Needs:* §§2.4, 3.1.

### 3.3 The nerve and the algebraic lemma

Build the algebraic complexes of Cerf's Chapter VI from `GL(q, ℤ)`, triangular and symmetric
subgroups, prove the fundamental lemma (Chapter VI, §3) giving generators of the relative `π₁`, and
the covering of the nerve of `𝓖_(i,q)`, the part of `𝓖_i` (§3.2) formed by the ordered Morse
functions with q critical points of each of the indices i and `i + 1` (Chapter VII, §§1–3),
identifying each generator with a codimension-two singularity whose semi-local lemma (§2.4) lifts
it.

*Needs:* §§2.4, 3.2; AlgebraicKTheory §§1.1–1.3.

### 3.4 Connectedness of the space of functions without critical points

Prove Cerf's Théorème 3 (Chapter VII, 4.2): `𝓔(V)` is connected, and hence Théorème 0
(Introduction, p. 8; `connectedSpace_pseudoIsotopy`): for V closed, simply connected, of dimension
at least five, `P(V)` is connected. Deduce Corollaire 2 (p. 8): for `n ≥ 6`,
`π₀ Diff⁺(Dⁿ) = 0` (`natCard_zerothHomotopy_diff_closedBall`, in the form that `Diff(Dⁿ)` has
exactly two path components, those of the identity and of a reflection),
`π₀ Diff⁺(Sⁿ⁻¹) ≅ Γₙ`, and `π₁ Diff⁺(Sⁿ⁻¹)` is an extension of `Γₙ₊₁`, that is, maps onto it.
Here `Γₙ` is the cokernel of the restriction `π₀ Diff⁺(Dⁿ) → π₀ Diff⁺(Sⁿ⁻¹)`. The first clause
holds because an orientation-preserving diffeomorphism of `Dⁿ` is isotopic to one that is the
identity on the ball of radius `1/2`, whose restriction to the remaining annulus is a
pseudo-isotopy of `Sⁿ⁻¹`; the other two follow from the first, in dimensions n and `n + 1`, and
the exact sequence `π₁ Diff⁺(Sⁿ⁻¹) → π₀ Diff⁺(Sⁿ) → π₀ Diff⁺(Dⁿ) → π₀ Diff⁺(Sⁿ⁻¹) → Γₙ → 0`
stated there.

*Needs:* §§1.2, 3.1–3.3; GeometricTopology §§1.1 and 3.3 (collars, isotopy extension and the disc
theorem).

**Checks.**
- Simple connectivity is needed (Cerf, Introduction, Remarque 6, p. 9, citing Siebenmann's
  counterexamples by a torsion invariant of pseudo-isotopies). Hatcher–Wagoner (Introduction,
  p. 12) relate these examples to pseudo-isotopies of manifolds `N × S¹` and to the summand
  `Wh(π₁ N)`, the Whitehead group, of `Wh₂(π₁ N × ℤ)`, the target of Σ for `N × S¹`.

## Layer 4: the Hatcher–Wagoner obstructions

### 4.1 The groups `Wh₂` and `Wh₁⁺`

For a group π define `W(±π) ⊆ St(ℤ[π])`, the subgroup generated by the words
`w_ij(±g) = x_ij(±g) x_ji(∓g⁻¹) x_ij(±g)`, and
`Wh₂(π) = K₂(ℤ[π]) / (K₂(ℤ[π]) ∩ W(±π))` (Hatcher–Wagoner, Introduction, pp. 9–10). For a
`ℤ[π]`-module Γ (in the application `ℤ/2 × π₂ M` with trivial action on `ℤ/2`) define
`Wh₁⁺(π; Γ)` as the quotient of the group `Γ[π] = ⊕_{σ ∈ π} Γ` of finitely supported functions
`π → Γ` (that is, `Γ ⊗ ℤ[π]`, whose elements are finite sums `Σ aᵢσᵢ`) by the subgroup generated
by `a·σ − a^τ · τστ⁻¹` and `b · 1` for `a, b ∈ Γ` and `σ, τ ∈ π` (p. 10); this is the group
Hatcher–Wagoner and Singh write `Wh₁(π₁ M; ℤ/2 × π₂ M)`. Prove functoriality, `Wh₂(1) = 0` from
`K₂(ℤ) = ℤ/2` generated by `w₁₂(1)⁴` (p. 11; K2SymbolsBrauer §12.10 proves that `K₂(ℤ)` is cyclic
of order two generated by `{−1, −1}`, and §6.12 that `{−1, −1} = w₁₂(1)⁴` over ℤ) and
`Wh₁⁺(1; Γ) = 0`.

*Needs:* AlgebraicKTheory §§5.1–5.2; K2SymbolsBrauer §§6.12, 12.10.

### 4.2 The first obstruction Σ

Prove the geometric realization of the Steinberg group by one-parameter families of handle
decompositions with handles of a single index (Chapter II, §1, Theorem 1.1, p. 80;
multi-level words, §2, p. 98), the presentations of `Wh₂` and the construction of Σ on paths (Chapter III, §§1–3, pp. 103–125), and construct
`Σ : π₀ P(M) → Wh₂(π₁ M)` (Chapter IV, §1, p. 126), well defined by the three basic relations and
their invariance (Chapter IV, §§2–3, pp. 131–171). Prove that Σ is a surjective homomorphism for
`dim M ≥ 5` (main theorem, p. 11).

*Needs:* §§1.2, 2.3–2.4, 4.1; CerfTheory §3.2a; the WhiteheadTorsionAndSCobordism roadmap §§5.1–5.3.

### 4.3 The second obstruction and the exact sequence

Identify the kernel of Σ geometrically (Chapter VI, p. 211) and construct the second obstruction
from nested eyes in the graphic (Chapter VII, p. 220, and Part II, §2, p. 244). Construct the
realisation map `ρ : Wh₁⁺(π; ℤ/2 × π₂ M) → π₀ P(M)`: for `3 ≤ i ≤ n − 2` and x in
`(ℤ/2 × π₂ M)[π]` there is a one-parameter family in `𝓕(M)` starting at `pr₂` whose graphic is a
single eye of indices i and `i + 1` and whose circles of `(i + 1)/i` intersection have total
invariant x (Chapter VII, Proposition 5, p. 227; Singh, §8, p. 33); its end lies in `𝓔(M)`, and
ρ sends the class of x to the element of `π₀ 𝓔(M) ≅ π₀ P(M)` (§1.2) that this end represents.
Prove Igusa's exact sequence for compact connected M of dimension `n ≥ 6`:
`K₃(ℤ[π]) --χ--> Wh₁⁺(π; ℤ/2 × π₂ M) --ρ--> π₀ P(M) --Σ--> Wh₂(π) → 0`. It includes that the
element realised by x depends only on the class of x in `Wh₁⁺`, that ρ is a homomorphism and that
its image is `ker Σ`. Here χ is Igusa's homomorphism of 1984, natural in M, and constructing it,
with both its components, is part of this target; the 1984 construction is cited here through
Singh, §1, p. 3, and Igusa's later papers. The component of χ in `Wh₁⁺(π; ℤ/2)` is induced by
Igusa's generalized Grassmann invariant `K₃(ℤ[π]) → H₀(π; ℤ/2[π])`, defined on pictures for the
Steinberg group of `ℤ[π]` (Igusa, *Generalized Grassmann invariant – redrawn*, §3, p. 12). The
component in `Wh₁⁺(π; π₂ M)` is the composite of the map `K₃(ℤ[π]) → H₃(GL(ℤ[π]))`, a map to
`H₀(π; π₂ M[π])` given on chains by a 3-cocycle representing the first k-invariant
`k₁ M ∈ H³(π; π₂ M)` of §4.5, and the projection to `Wh₁⁺(π; π₂ M)` (Igusa, *Second obstruction to
pseudoisotopy in dimension 3*, Theorem 3.1, p. 6); it passes through the cap product with `k₁ M`
(Igusa, *Second obstruction to pseudoisotopy I*, §2, p. 14). When `k₁ M` vanishes, `χ = 0` and the
sequence splits by a homomorphism `Θ_σ : π₀ P(M) → Wh₁⁺(π; ℤ/2 × π₂ M)` depending on a section σ
of the second Postnikov stage of M over the first (§4.5), the restriction of `Θ_σ` to `ker Σ` being
Hatcher–Wagoner's Θ and independent of σ (Igusa, as restated in Singh, arXiv:2111.15658v3, §1,
p. 3). Hatcher–Wagoner's main theorem (p. 11), that `Σ ⊕ Θ` is an isomorphism for `dim M ≥ 7`
(with the note added in proof lowering this to 6), is the case `k₁ M = 0`; their definition of Θ
is valid only in that case (Singh, §8, p. 33).

*Needs:* §§4.1–4.2, 4.5; GeneralAlgebraicKTheory Layer 3 (Quillen K-theory of rings).

### 4.4 Consequences

Prove the product and duality formulae (Chapter VIII, p. 231; Part II, §4, p. 264) and the
comparison of pseudo-isotopy with isotopy through the restriction `P(M) → Diff(M)` (Part II,
§5, p. 271). Recover Cerf's theorem in the simply connected case from Layer 4 when
`dim M ≥ 6` (the groups `Wh₁⁺(1; ℤ/2 × π₂ M)` and `Wh₂(1)` on either side of `π₀ P(M)` vanish
by §4.1), consistently with §3.4.

*Needs:* §§3.4, 4.1–4.3.

**Checks.**
- For `π₁ M = ℤ/2` and `π₂ M = 0`, `Wh₁⁺(ℤ/2; ℤ/2) ≅ ℤ/2`, while `Wh₁⁺(ℤ/2 * ℤ/2; ℤ/2)` is not
  finitely generated (Hatcher–Wagoner, Introduction, p. 12): the second obstruction does not
  behave additively under connected sum.

### 4.5 The first k-invariant

Let M be a connected manifold with fundamental group π, `K = Sing M` its singular Kan complex and
`q : P₂K → P₁K` the map of Postnikov sections of AlgebraicTopology §8.20, so that `|P₁K|` is a
`K(π, 1)` and `|P₂K|` has the homotopy groups of M in degrees one and two and no others. Replace
the realization of q by its mapping-path fibration (AlgebraicTopology §5.5), a Serre fibration
whose fibre is simply connected, with `π₂` isomorphic to `π₂ M` and no higher homotopy; its fibre
transport makes `π₂ M` the local system on `|P₁K|` given by the action of π. Define the first
k-invariant `k₁ M ∈ H³(π; π₂ M)`, written for `H³(|P₁K|; π₂ M)` with these local coefficients, as
the first obstruction to a section of this fibration (AlgebraicTopology §8.9; Singh, §2.4,
Definition 2.11, pp. 11–12). Prove that it does not depend on the choices made, and that it
vanishes exactly when the fibration has a section, that is, when the realization of q has a
section up to homotopy: the fibre has no homotopy above degree two, so the obstructions in higher
degrees have zero coefficients. These sections are the σ of §4.3.

*Needs:* AlgebraicTopology §§5.5, 8.9 and 8.20.

**Checks.**
- For `M = ℝP² × D⁴`, of dimension six, π is `ℤ/2` acting on `π₂ M ≅ ℤ` by `−1` (the antipodal
  map of `S²` has degree `−1`), `H³(ℤ/2; ℤ⁻) ≅ ℤ/2`, and `k₁ M` is its nonzero element: a section
  would make `H³(|P₁K|; ℤ/2) = H³(ℝP^∞; ℤ/2) ≠ 0` inject into `H³(|P₂K|; ℤ/2)`, which injects into
  `H³(M; ℤ/2) = 0` because `M → |P₂K|` is 3-connected (an isomorphism on `π₁` and `π₂`, with no
  `π₃` in the target). A definition that ignored the action would land in `H³(ℤ/2; ℤ) = 0`.

## Scope and ownership

This roadmap owns the pseudo-isotopy groups and their comparison with Hatcher–Wagoner's, the
codimension-three concordance theorem with Hatcher–Wagoner's Lemma 1.1, and Cerf's functional
reduction (Layer 1), two-parameter Cerf theory on compact cornered triads with frozen vertical
boundary: the codimension-two strata, generic two-parameter families, gradient-like fields in
families with Hatcher–Wagoner's independence and ordering results, and the semi-local lemmas of Cerf
and Hatcher–Wagoner (Layer 2), Cerf's pseudo-isotopy theorem with its corollaries for discs and
spheres (Layer 3), and the groups `Wh₂`, `Wh₁⁺`, the obstructions Σ and Θ, the realisation map ρ,
the first k-invariant and the Hatcher–Wagoner–Igusa exact sequence for `π₀ P(M)` (Layer 4).

It does not own: one-parameter Cerf theory, the parametrized birth–death normal form, relative
jet transversality through order three, generic paths, gradient-like fields and the
handle-move theorem (CerfTheory); the Whitehead group, Whitehead torsion, the s-cobordism
theorem and the handle theory of h-cobordisms with fundamental group, namely the handle chain
complex over `ℤ[π]`, the Whitney trick with fundamental group and handle trading
(WhiteheadTorsionAndSCobordism); the Steinberg group and `K₂`
(AlgebraicKTheory), the computation `K₂(ℤ) = ℤ/2` (K2SymbolsBrauer) and Quillen's higher
K-groups (GeneralAlgebraicKTheory); the stable
four-dimensional pseudo-isotopy theorem and nested-eye families in dimension four
(FourManifolds); the higher homotopy groups of `P(M)`, the stability theorem and Waldhausen's
A-theory, which are outside this roadmap. KirbyCalculus consumes §§2.2–2.4 on the cornered
triads of surgery traces.

## Exact supplier contracts

### From Mathlib

`Set.Icc`, `ModelWithCorners.prod`, `modelWithCornersEuclideanHalfSpace`, `ContDiffAt.implicitFunction`,
`ConnectedSpace`, `SimplyConnectedSpace`, `CompactSpace`, `Metric.closedBall`, `ZerothHomotopy`,
`Nat.card`.

### From Tau Ceti

`TauCeti.RelativeDiff`, `TauCeti.Diff`, `TauCeti.Diffeotopy`, the weak Whitney topology on
diffeomorphism groups (scoped `TauCeti.DiffeomorphWeakWhitney`), the closed unit ball as a
manifold with boundary (`TauCeti.instIsManifoldClosedBall`).

### From TauCetiRoadmap.CerfTheory

§§1.1–1.3 (triad functions, relative and cornered triads), §§2.1–2.6 (birth–death points, the
parametrized birth–death normal form of §2.2, the strata of codimension at most one, generic paths,
relative jet transversality through order three and birth–death genericity of §2.5, Cerf's one-parameter theorem, lifting of paths
without critical points), §§3.1–3.4 (gradient-like fields, Morse–Smale data, handle moves and their
effect along generic paths).

### From TauCetiRoadmap.WhiteheadTorsionAndSCobordism

§§5.1–5.3 (the handle chain complex over `ℤ[π]`, the Whitney trick with fundamental group, handle
trading, on triads and cornered triads), §5.4 (the s-cobordism theorem, in a Check of §1.2).

### From TauCetiRoadmap.AlgebraicKTheory

§§1.1–1.3 (elementary matrices), §§5.1–5.2 (Steinberg groups, `K₂`).

### From TauCetiRoadmap.K2SymbolsBrauer

§6.12 (finite-rank Steinberg symbols, with `{−1, −1} = w₁₂(1)⁴` over ℤ), §12.10 (`K₂(ℤ)` is
cyclic of order two, generated by `{−1, −1}`).

### From TauCetiRoadmap.GeneralAlgebraicKTheory

Layer 3 (Quillen K-theory of rings, for `K₃(ℤ[π])`).

### From TauCetiRoadmap.AlgebraicTopology

§5.5 (mapping-path fibrations and fibre transport), §8.9 (obstructions to sections with local
coefficients), §8.20 (Postnikov sections of Kan complexes).

### From TauCetiRoadmap.GeometricTopology

§1.1 (collars), §§3.1–3.3 (the diffeomorphism group, smooth families, isotopy extension and the disc
theorem).

### From TauCetiRoadmap.DifferentialGeometry

Layer 3 (flows of vector fields), §10.2 (Sard's theorem).

## References

- J. Cerf, [*La stratification naturelle des espaces de fonctions différentiables réelles et le
  théorème de la pseudo-isotopie*](http://www.numdam.org/item/PMIHES_1970__39__5_0/), Publ. Math.
  IHÉS 39 (1970) 5–173, cited in its own pagination (pp. 7–173): Introduction, Définition 2, p. 7,
  Théorème 0 and Corollaire 2, p. 8, Remarques 5 and 6 and Lemme, p. 9, §3, p. 10, §5,
  pp. 11–12; Chapter I,
  §3.1, pp. 22–25, and Appendice, §1, §3.2, Lemme 1, p. 26; Chapter II, 4.1; Chapter III, 1.3
  and 2.4; Chapter IV, §§1–4; Chapter V, 1.1 (Définitions 1 and 2, p. 95, Théorèmes 1 and 1′,
  p. 96) and 2.1 (Théorème 2, p. 100); Chapter VI, §3; Chapter VII, §§1–4.
- A. Hatcher and J. Wagoner, [*Pseudo-isotopies of compact
  manifolds*](http://www.numdam.org/item/AST_1973__6__1_0/), Astérisque 6 (1973), cited in its
  own pagination: Introduction, pp. 9–12 (definitions, the groups `Wh₂` and `Wh₁⁺`, the main
  theorem with the note added in proof); Chapter I, §§1–8, pp. 16–78, with Lemma 1.1, p. 18,
  proved on p. 19, the Remark on p. 19 and the normal forms of §2, p. 21; Chapters II–VIII,
  pp. 79–235, with Chapter II, §1, Theorem 1.1, p. 80, and §2, p. 98, and Chapter VII,
  Proposition 5, p. 227; Part II (Hatcher), §§2, 4,
  5, pp. 244–275.
- O. Singh, [*Pseudo-isotopies and diffeomorphisms of 4-manifolds*](https://arxiv.org/abs/2111.15658v3),
  arXiv:2111.15658v3, §1 (Introduction, p. 3): the statement of Igusa's exact sequence, the
  vanishing of χ and the splitting when `k₁ = 0`; §2.4, Definition 2.11, pp. 11–12: Postnikov
  towers and the first k-invariant; §8, p. 33: the realisation of the generators of
  `Wh₁⁺` and the remark that Hatcher–Wagoner's definition of Θ is valid only when `k₁ = 0`.
- K. Igusa, *What happens to Hatcher and Wagoner's formula for `π₀ C(M)` when the first Postnikov
  invariant of M is nontrivial?*, in Algebraic K-Theory, Number Theory, Geometry and Analysis,
  Lecture Notes in Math. 1046, Springer (1984), pp. 104–172: the exact sequence of §4.3 and the
  homomorphism χ, cited through Singh and through Igusa's papers below.
- K. Igusa, [*Second obstruction to pseudoisotopy I*](https://arxiv.org/abs/2110.09659v1),
  arXiv:2110.09659v1, Introduction, p. 2 (the exact sequence with χ) and §2, p. 14 (the component
  of χ in `Wh₁⁺(π; π₂ M)` through the cap product with `k₁`).
- K. Igusa,
  [*Second obstruction to pseudoisotopy in dimension 3*](https://arxiv.org/abs/2112.08293v1),
  arXiv:2112.08293v1, Theorem 3.1, p. 6: the component of χ in `Wh₁⁺(π; π₂ M)` on chains, through
  the 3-cocycle representing `k₁`.
- K. Igusa, [*Generalized Grassmann invariant – redrawn*](https://arxiv.org/abs/2502.19147v2),
  arXiv:2502.19147v2, §3, p. 12: the generalized Grassmann invariant
  `K₃(ℤ[π]) → H₀(π; ℤ/2[π])`, which induces the component of χ in `Wh₁⁺(π; ℤ/2)`.
- J. F. P. Hudson, *Concordance, isotopy, and diffeotopy*, Ann. of Math. (2) 91 (1970), 425–448:
  Theorem 2.1 and Addendum 2.1.2, the smooth concordance theorem in codimension at least three,
  cited through Muñoz-Echániz below.
- S. Muñoz-Echániz, [*A Weiss–Williams theorem for spaces of embeddings and the homotopy type of
  spaces of long knots*](https://arxiv.org/abs/2311.05541v3), arXiv:2311.05541v3, Theorem 3.1,
  p. 12: Hudson's theorem for a compact submanifold meeting the boundary transversally.
