# Roadmap: Cerf theory: one-parameter families of functions, handle moves and π₀ Diff⁺(S³) = 0

**Summary.** Cerf theory studies smooth functions on a compact manifold not one at a time but in
one-parameter families. A Morse function on a compact cobordism gives a handle decomposition,
one handle for each critical point; a different Morse function gives a different decomposition,
and Cerf theory explains how the two are related by following a path of functions from one to the
other. The setting is a compact triad `(W; V₀, V₁)`: a compact smooth manifold W whose boundary is
split into two unions of components V₀ and V₁, with the functions `f : W → [0, 1]` that are `0`
exactly on V₀, `1` exactly on V₁ and have no critical point on the boundary. Relative versions fix
the function near a closed region (a vertical boundary with corners, a frozen collar, a piece
pasted to other pieces).

The first main theorem is Cerf's one-parameter theorem. A function is excellent when it is Morse
with pairwise distinct critical values. Every smooth path of triad functions whose ends are
excellent can be approximated, with the same ends, by a generic path: one that is excellent at all
but finitely many times, where exactly one of two things happens. Either a pair of critical points
of adjacent indices k and k+1 is born or dies at a degenerate critical point of normal form
`x₁³ − x₂² − ⋯ − x_(k+1)² + x_(k+2)² + ⋯ + x_m²`, or two critical values cross with distinct
speeds. On the triad `([−1, 1]; {−1}, {1})` the path
`f_t(x) = 1/2 + (x³ − s x)/(2(1 − s))`, `s = t − 1/2`, has a birth at `t = 1/2`: a minimum and a
maximum appear at `x = ±√(s/3)`.

The second is the handle-move theorem. Any two handle decompositions of a compact triad, relative
to V₀, are related by a finite sequence of isotopies, reorderings of handles attached on disjoint
levels, handle slides, and creations and cancellations of a cancelling pair of handles. It follows
from the first theorem together with the parallel analysis of paths of gradient-like vector fields:
generically the attaching sphere of a handle meets the belt sphere of a lower handle of the same
index only at isolated times, each of which is a single handle slide.

The third is Cerf's theorem: every orientation-preserving diffeomorphism of the three-sphere is
isotopic to the identity, `π₀ Diff⁺(S³) = 0`. Its consequence `Γ₄ = 0`, that every diffeomorphism of
`S³` extends over the four-ball, makes the attachment of a four-handle unique, and with Laudenbach
and Poénaru's theorem on `#ₖ(S¹ × S²)` a closed four-manifold is determined by its handles of
index at most two. The proof here reduces Cerf's theorem to the function lemma: a function without
critical points on `S² × [0, 1]`, equal to the height near the boundary, is joined to the height
through such functions. Its proof analyses the one-parameter family of functions on the level
spheres `S² × {z}` with the tools of the first theorem, following Laudenbach's account of Cerf's
theorem.

This roadmap builds on [MorseTheory](../MorseTheory/README.md), which supplies Hessians, indices,
normal forms and handle attachment for a single Morse function, and on
[GeometricTopology](../GeometricTopology/README.md), which supplies collars, gluing, handles, Morse
functions on triads (§1.3.1), isotopy extension (§3.3) and the statement `TauCeti.CerfTheorem`
(§3.4) whose proof is owned here; Tau Ceti's local stable and unstable graphs at hyperbolic zeros
of vector fields are the local pieces from which §3.2 builds the embedded descending and ascending
discs. The one-parameter theorem is owned here
in one statement for closed manifolds, absolute triads, relative triads with a frozen region and
cornered triads, together with the jet transversality and the parametrized birth–death normal form
behind it (§§2.2, 2.5), and the connected-level-set form on absolute triads (§3.5).
[GaugeQuiltFieldTheory](../GaugeQuiltFieldTheory/README.md) §3.1 (connected Cerf decompositions)
and [HeegaardFloer](../HeegaardFloer/README.md) §1.5 (M.5: continuation and the Morse chain changes
at Cerf events) consume these statements. The ordered handle decomposition of a Morse datum and the
single handle moves are owned here (§3.2a). The handle-move theorem is the general context of
[FourManifolds](../FourManifolds/README.md) §1.4's Kirby moves, which do not consume it, and of
every invariant defined from handle decompositions; Cerf's theorem feeds the
GeometricTopologyPartII roadmap, §8.3.

Layer 1 sets up triads, their function spaces, paths of functions and the relative and cornered
versions. Layer 2 treats the codimension-one singularities, proves Cerf's one-parameter theorem
with the graphic of a generic path, and lifts paths of functions without critical points, or inside
one stratum, to isotopies. Layer 3 adds gradient-like vector fields, Morse–Smale data, ordered
handle decompositions with their single moves and handle slides, and proves the handle-move
theorem. Layer 4 treats level-preserving diffeomorphisms of
products and twists of the three-ball. Layer 5 proves the function lemma and Cerf's theorem. Layer
6 draws the four-dimensional consequences for handles of index three and four.

## Conventions

1. **Manifolds.** Manifolds are real, finite-dimensional, Hausdorff, second countable and
   `C^∞`, as types with Mathlib's `TopologicalSpace`, `ChartedSpace` and `IsManifold` instances;
   compactness is an explicit hypothesis. `m` is the dimension of W. `Sⁿ` is
   `Metric.sphere (0 : EuclideanSpace ℝ (Fin (n+1))) 1` and `Dⁿ` the closed unit ball, as in
   GeometricTopology's conventions.
2. **Triads.** A compact triad `(W; V₀, V₁)` is a compact manifold W over the half-space model
   `𝓡∂ m` (Mathlib's `modelWithCornersEuclideanHalfSpace m`) with two disjoint closed sets
   `V₀, V₁` whose union is `(𝓡∂ m).boundary W`; each is a union of boundary components and either
   may be empty. This is GeometricTopology §1.3.1's triad.
3. **Function spaces.** Functions are elements of `C^∞⟮I, W; 𝓘(ℝ), ℝ⟯` with Tau Ceti's weak
   Whitney topology `ContMDiffMap.manifoldWeakWhitneyTopology` (the scoped instance of
   `TauCeti.ManifoldWeakWhitney`); on a compact W it equals the strong topology
   (`ContMDiffMap.manifoldStrongWhitneyTopology_eq_manifoldWeakWhitneyTopology`). The critical set
   is `TauCeti.criticalPoints I f`, the zero set of `mvfderiv I f`; at a boundary or corner point
   this is the derivative within the model range, so a triad function has no critical point on the
   boundary when its derivative there is nonzero.
4. **Triad functions and excellence.** A triad function is a smooth `f : W → ℝ` with range in
   `[0, 1]`, `f⁻¹(0) = V₀`, `f⁻¹(1) = V₁` and no critical point on `∂W` (`IsTriadFunction` in
   `Suggested.lean`); GeometricTopology §1.3.1's condition "no critical point on a neighbourhood of
   `∂W`" is equivalent, since the critical set of a `C¹` function is closed. A function is
   excellent when it is Morse on the interior (`TauCeti.IsMorseOn I f (I.interior W)`, as in
   GeometricTopology §1.3.1) and injective on its critical set. `TauCeti.IsMorse` on all of W is
   not used: at a boundary point it reads the unconstrained derivative of the chart expression,
   which carries no meaning there.
5. **Paths and families.** A path of functions is a jointly smooth `F : ℝ × W → ℝ`, an element of
   `C^∞⟮𝓘(ℝ).prod I, ℝ × W; 𝓘(ℝ), ℝ⟯`, constant in `t` for `t ≤ 0` and for `t ≥ 1`; `f_t` is
   `F(t, ·)` and the ends are `f₀`, `f₁`. Paths carry the weak Whitney topology of that space.
   The flat ends make concatenation (`F(2t)` then `G(2t − 1)`) and reversal (`F(1 − t)`) paths
   again. Tau Ceti's `TauCeti.Diffeotopy` is parametrized by `unitInterval`; a path restricts to
   `unitInterval × W` for comparison. A `P`-family, for a manifold P, is a smooth
   `F : P × W → ℝ`.
6. **Hessian and index.** As in MorseTheory: the Hessian is `d²f` with no factor `1/2`, the index
   of a nondegenerate critical point is the negative inertia index `TauCeti.manifoldMorseIndex`, and
   a normalized Morse chart has `f = f(p) − Σ_(i≤λ) y_i² + Σ_(i>λ) y_i²`.
7. **Birth–death points.** A birth–death point of `f` is a critical point whose Hessian has a
   one-dimensional kernel spanned by `v`, with `D³f(v, v, v) ≠ 0` (`IsBirthDeathPoint`, read in the
   preferred extended chart). Its index `k` is the negative inertia index of its Hessian,
   `0 ≤ k ≤ m − 1`. Its normal form is
   `f = f(p) + x₁³ − Σ_(i=2)^(k+1) x_i² + Σ_(i=k+2)^m x_i²`. In a family the normal form is
   `f_t = c(t) + x₁³ + σ(t) x₁ + Q_k(x₂, …, x_m)` with `σ(t₀) = 0`, `σ′(t₀) ≠ 0`. When
   `σ(t) < 0` there are two critical points `x₁ = ±√(−σ/3)`: the one at `+√(−σ/3)` has index `k`
   and the lower value, the one at `−√(−σ/3)` index `k + 1` and the higher value. A birth is
   `σ′(t₀) < 0` (the pair exists after `t₀`), a death `σ′(t₀) > 0`. HeegaardFloer M.5, which
   consumes §2.2, writes the same fold as `x₁³/3 ± (t − t₀) x₁ − Σ x_j²/2 + Σ x_j²/2`; the two
   agree after a change of the parameter making σ linear (possible since `σ′(t₀) ≠ 0`), positive
   rescalings of `x₁` and of the quadratic coordinates (by `√2`), and the subtraction of `c(t)`.
8. **Gradient-like vector fields.** Vector fields point upward. A gradient-like vector field for a
   function f is a smooth vector field ξ with `df(ξ) > 0` off the critical set and equal, on a
   neighbourhood of the critical set, to the gradient of f for some smooth Riemannian metric
   (a convention that survives births and deaths). It is Milnor-normalized when near each
   nondegenerate critical point there is a normalized Morse chart in which
   `ξ = (−y₁, …, −y_λ, y_(λ+1), …, y_m)` (Milnor, *Lectures on the h-cobordism theorem*, §3);
   that ξ is the gradient of f for the metric `2Σ dy_i²`. In the coordinates `z = √2·y`,
   `f = f(p) + ½ Σ w_i z_i²` with `w_i = ∓1`, and `−ξ` reads `z ↦ (−w_i z_i)`: on the interior,
   `−ξ` is a Tau Ceti `TauCeti.IsAdaptedPseudoGradient` of f (after MorseTheory §1.1's model
   transport). On a triad, `df(ξ) > 0` on `∂W` makes ξ point inward along V₀ and outward along V₁.
9. **Spheres of a critical point.** For a gradient-like ξ and a nondegenerate critical point p
   of index λ at level c, the descending disc is the set of points whose forward ξ-trajectory tends
   to p, and the ascending disc the set whose backward trajectory does. For regular values
   `a < c < b` with no critical value in `[a, c)` or `(c, b]`, the attaching sphere `S⁻(p)` is the
   descending disc intersected with `f⁻¹(a)`, a sphere of dimension `λ − 1`, and the belt sphere
   `S⁺(p)` is the ascending disc intersected with `f⁻¹(b)`, of dimension `m − λ − 1`. These are
   Milnor's left-hand and right-hand spheres (*h-cobordism*, §4).
10. **Handle decompositions.** A Morse datum on a triad is a pair `(f, ξ)` of an excellent triad
    function and a gradient-like field. Its handle decomposition is the ordered handle
    decomposition of §3.2a: a collar of V₀ followed by one handle per critical point in order of
    critical value, with indices, attaching embeddings and cores, built by GeometricTopology
    §1.3.1's elementary handle step. An abstract handle decomposition of a triad is a sequence of
    GeometricTopology §1.3 handle attachments to a collar `V₀ × [0, 1]`, in a given order, with a
    diffeomorphism of the result onto W that is the identity on V₀. Two decompositions are
    isotopic when a diffeomorphism of W isotopic to the identity through diffeomorphisms equal to
    the identity on V₀ carries the handles of one onto the handles of the other, preserving order,
    indices and cores.

## Layer 1: triads, function spaces and paths

### 1.1 Triad functions and excellent functions

Define `IsTriadFunction` and `IsExcellent` as in `Suggested.lean` and the triad function space
`ℱ(W; V₀, V₁) ⊆ C^∞(W)` with the subspace topology. Prove:

- **Closed critical set.** For a `C¹` function the critical set is closed; a triad function has
  no critical point on some neighbourhood of `∂W`, and its critical set is a compact subset of the
  interior.
- **Openness.** `ℱ(W; V₀, V₁)` is open in the closed subspace of functions equal to `0` on V₀ and
  `1` on V₁. Route: near V₀ the inward derivative of a triad function is positive, so a `C¹`-close
  function vanishing on V₀ is positive on a collar minus V₀; away from collars of V₀ and V₁ the
  values lie in a compact subinterval of `(0, 1)`.
- **Convexity.** `ℱ(W; V₀, V₁)` is convex: for triad functions f, g and `0 ≤ s ≤ 1`,
  `(1 − s)f + sg` takes values in `[0, 1]`, vanishes exactly where both vanish, equals `1` exactly
  where both do, and at a boundary point its derivative is positive on inward (along V₀) or
  outward (along V₁) vectors. Hence any two triad functions are joined by the straight segment,
  reparametrized by a smooth nondecreasing `ρ : ℝ → [0, 1]` equal to `0` on `(−∞, 1/3]` and `1`
  on `[2/3, ∞)` to make a path.
- **Existence.** `ℱ(W; V₀, V₁)` contains an excellent function (GeometricTopology §1.3.1,
  existence).
- **Finiteness.** An excellent triad function has finitely many critical points (Tau Ceti's
  `TauCeti.IsMorse.finite_criticalPoints_inter` on the compact critical set, read in the
  boundaryless interior).

*Needs:* GeometricTopology §1.1 (collars, the boundaryless interior) and §1.3.1 (triads, existence
of Morse functions); MorseTheory §1.1 (model transport); Tau Ceti `TauCeti.criticalPoints`,
`TauCeti.IsMorse`, `TauCeti.IsMorse.finite_criticalPoints_inter`,
`ContMDiffMap.manifoldWeakWhitneyTopology`.

**Checks.**
- On the triad `([0, 1]; {0}, {1})`, `f(x) = x` is excellent with no critical point, and the
  segment from it to `g(x) = (eˣ − 1)/(e − 1)` stays among triad functions; `x²` is not a triad
  function, its derivative vanishing at the boundary point `0`.
- On `Dᵐ` with `(V₀, V₁) = (∅, S^(m−1))`, `(1 + |x|²)/2` is excellent with one critical point, of
  index `0`; `|x|²` is not a triad function, since `|x|²⁻¹(0) = {0} ≠ ∅ = V₀`.
- On two copies of `[−1, 1]` with V₀ the two left ends, the same function with an interior
  maximum and minimum on both copies is Morse and not excellent, its critical values repeating;
  adding a small constant times a bump near one critical point makes it excellent.
- With both boundary circles of the annulus in V₁, every triad function is `1` on the boundary,
  so it has an interior minimum: the partition of the boundary is part of the data.

### 1.2 Relative triads and frozen regions

A relative triad is `(W; V₀, V₁; U, f₀)`: a compact manifold W over a finite-dimensional model with
corners I (half-space, Mathlib's `modelWithCornersEuclideanQuadrant`, or a product of these), two
disjoint closed sets V₀, V₁, an open set `U ⊆ W` with `I.boundary W ⊆ V₀ ∪ V₁ ∪ U`, and a smooth
`f₀ : W → ℝ` with no critical point on the closure of U. Its function space
`ℱ(W; V₀, V₁; U, f₀)` consists of the smooth f with range in `[0, 1]`, `f⁻¹(0) = V₀`,
`f⁻¹(1) = V₁`, `f = f₀` on U and no critical point on `I.boundary W`, when it contains f₀. The
absolute triad is the case `U = ∅`; the region U is frozen.

- `ℱ(W; V₀, V₁; U, f₀)` is convex (as in §1.1) and contains f₀.
- **Excellent functions are open and dense** in `ℱ(W; V₀, V₁; U, f₀)`, openness taken inside that
  space (`isOpen_and_dense_excellent_rel`, stated over the half-space model `𝓡∂ m` with
  `I.boundary W = V₀ ∪ V₁`); it cannot be
  taken in all of `C^∞(W)`, since on `([0, 1]; {0}, {1})` the functions `x + ε` converge to the
  excellent `x` and none of them is a triad function. With `U = ∅` this is the absolute statement
  (Cerf, *La stratification naturelle*, Chapter I, §3.1, p. 24, description of the excellent
  stratum), consumed by GaugeQuiltFieldTheory §3.1. Route: openness from Tau Ceti's
  `TauCeti.isOpen_setOf_isMorseOn` on a compact neighbourhood K of the critical set in the
  interior minus the closure of U, the absence of critical points off K for nearby functions in the
  space (§1.1, openness), and Tau Ceti's continuation
  `TauCeti.IsManifoldNondegenerateCriticalPoint.exists_contMDiffAt_criticalPoint_continuation`
  for the separation of critical values; density from
  `ContMDiffMap.exists_isMorseOn_hasCompactSupport_sub_compl` on K followed by bump perturbations
  near individual critical points, each adding a small constant near one critical point and too
  small in `C¹` to create critical points, every perturbation supported in a compact subset of the
  interior minus the closure of U.
- **Uniform interior.** For a path F of functions in a relative triad space there is a compact
  `K ⊆ W` disjoint from `I.boundary W` and from the closure of U containing every critical point of
  every `f_t`. Route: compactness of `[0, 1] × (∂W ∪ closure U)` and closedness of the set of
  `(t, x)` with `x` critical for `f_t`. All perturbations of paths in Layers 2 and 3 are supported
  in `ℝ × K`.
- The examples used later are relative triads: the absolute triad with a fixed collar germ
  (U a collar neighbourhood of `∂W`, f₀ the collar coordinate there), `S² × [0, 1]` with U a
  neighbourhood of `S² × {0, 1}` and f₀ the height (§5.1), and the cornered triads of §1.3.

*Needs:* §1.1; MorseTheory §1.3 (persistence and continuation); Tau Ceti
`TauCeti.isOpen_setOf_isMorseOn`,
`TauCeti.IsManifoldNondegenerateCriticalPoint.exists_contMDiffAt_criticalPoint_continuation`,
`ContMDiffMap.exists_isMorseOn_hasCompactSupport_sub_compl`; DifferentialGeometry §5.5b only for
the cornered instances of §1.3.

**Checks.**
- On `S² × [0, 1]` with f₀ the height and U a neighbourhood of `S² × {0, 1}`, a function equal to
  the height on U has no critical point in U, and the triad space is a convex open subset of the
  affine subspace of functions equal to the height on U: the remaining conditions say `0 < f < 1`
  off U.
- If `f₀` has a critical point in U, the space is empty of functions with no critical point on U,
  so the hypothesis on `f₀` is necessary.

### 1.3 Cornered triads, stacking and cutting

A cornered triad is a cobordism between compact manifolds with boundary: a compact manifold W with
corners carrying DifferentialGeometry §5.5b's face structure, whose boundary faces are grouped
into three unions `∂₀W`, `∂₁W`, `∂_vW`, with `∂_vW ∩ ∂_iW` the corners, together with a
diffeomorphism `∂_vW ≅ ∂(∂₀W) × [0, 1]` carrying `∂_vW ∩ ∂_iW` to `∂(∂₀W) × {i}` and an inward
collar `c : ∂_vW × [0, 1) → W` of the vertical face. Its function space is the relative triad
space with `V_i = ∂_iW`, U the image of `c` restricted to `∂_vW × [0, 1/2)`, and f₀ any smooth
function equal on the image of c to the projection `pr₂ : ∂_vW → [0, 1]` extended constantly
along c. Prove:

- **Stacking.** For triads `(W; V₀, V₁)`, `(W′; V₀′, V₁′)`, a diffeomorphism `φ : V₁ ≃ V₀′` and
  triad functions f, f′ that are collar coordinates near V₁ and V₀′ (`f∘c = 1 − s`,
  `f′∘c′ = s` on collars), the glued manifold `W ∪_φ W′` (GeometricTopology §1.3) with
  `V₀, V₁′` is a triad, and `f/2` on W and `(1 + f′)/2` on W′ glue to a smooth triad function. If
  f, f′ are excellent, so is the glued function; if `F`, `F′` are generic paths (§2.4) fixed on
  those collars, the glued path is generic, critical values on the two pieces lying in `(0, 1/2)`
  and `(1/2, 1)`.
- **Collar normalization.** Every triad function equals the collar coordinate on some collar of
  V₀ and of V₁ (GeometricTopology §1.3.1, regular bands: `f⁻¹[0, ε]` is diffeomorphic to
  `V₀ × [0, ε]` carrying f to the second coordinate).
- **Cutting.** For a regular value a of a triad function f, `f⁻¹[0, a]` and `f⁻¹[a, 1]` are
  triads with the rescaled restrictions `f/a` and `(f − a)/(1 − a)`, and stacking them along the
  identity of `f⁻¹(a)` recovers W and f up to a diffeomorphism that is the identity off a collar
  of `f⁻¹(a)`.
- **Side by side.** Two cornered triads glued along vertical faces by a diffeomorphism
  compatible with the product structures (GeometricTopology §1.3, face gluing) form a cornered
  triad, and their reference functions glue.

*Needs:* §1.2; §2.4 (forward, for the clause on generic paths in stacking only); GeometricTopology
§1.1, §1.3 (gluing, face gluing) and §1.3.1 (regular bands); DifferentialGeometry §5.5b (face
structures).

**Checks.**
- `Dᵏ × [0, 1]` with `∂₀ = Dᵏ × {0}`, `∂₁ = Dᵏ × {1}` and `∂_v = S^(k−1) × [0, 1]` is a cornered
  triad with reference function the second coordinate.
- Stacking `([0, 1]; {0}, {1})` with itself along the point gives `[0, 2]`, with glued function
  `x/2`, in the rescaled coordinate.

## Layer 2: the codimension-one strata and Cerf's one-parameter theorem

### 2.1 Birth–death points of a single function

Define `IsBirthDeathPoint` as in `Suggested.lean`. Prove:

- **Chart independence.** At a critical point the kernel of the Hessian transforms by the
  derivative of the chart transition, and `D³f(v, v, v)` for v in the kernel is unchanged, the
  correction term `3D²f(τ″(v, v), τ′v)` vanishing because `τ′v` lies in the kernel of the symmetric
  form `D²f`. So the predicate and the index of §Conventions 7 do not depend on the chart.
- **Normal form.** At a birth–death point of index k there is a chart in which
  `f = f(p) + x₁³ − Σ_(i=2)^(k+1) x_i² + Σ_(i=k+2)^m x_i²`. Route: split `E = ℝv ⊕ E′` with E′ a
  complement of the kernel; by the implicit function theorem the equation `∂_(x′) f = 0` has a
  smooth solution `x′ = s(x₁)`; Tau Ceti's `TauCeti.exists_parametric_morse_normal_form` with
  parameter `x₁` brings f to `r(x₁) + ½ H_(x₁)(x′, x′)` with H the vertical Hessian; diagonalize
  `H_(x₁)` smoothly near `x₁ = 0` by Gram–Schmidt for the indefinite form; the reduced function r
  has `r(0) = f(p)`, `r′(0) = r″(0) = 0`, `r‴(0) ≠ 0`, so `r − f(p) = x₁³ h(x₁)` with `h(0) ≠ 0`
  (Hadamard's lemma) and `x₁ ↦ x₁ h(x₁)^(1/3)` is the new coordinate, after `x₁ ↦ −x₁` if
  `r‴(0) < 0`.
- **Reduced function.** In such a chart every function g that is `C³`-close to f on a
  neighbourhood of p has a reduced function `r_g(x₁) = g(x₁, s_g(x₁))`, where `x′ = s_g(x₁)`
  solves `∂_(x′) g = 0`. The critical points of g near p are those of `r_g`, a critical point is
  degenerate exactly when `r_g″` vanishes there (the Hessian is `r_g″ ⊕ ∂²_(x′) g` up to a Schur
  complement), and `r_g‴ > 0` near 0. Let `z(g)` be the unique zero of `r_g″` near 0 and
  `δ(g) = r_g′(z(g))`. Then g has no critical point near p if `δ(g) > 0`, one, a birth–death point
  of index k, if `δ(g) = 0`, and two nondegenerate ones, of indices k and k+1, if `δ(g) < 0`.

*Needs:* Tau Ceti `TauCeti.exists_parametric_morse_normal_form`; Mathlib's implicit function
theorem (`ContDiffAt.implicitFunction`) and `iteratedFDeriv`; MorseTheory §1.2 (Hessian,
index).

**Checks.**
- `x³` on ℝ is a birth–death point of index 0; `x³ − y²` on ℝ² one of index 1, with Hessian
  `diag(0, −2)`, kernel spanned by `e₁` and `D³f(e₁, e₁, e₁) = 6`.
- `x⁴` on ℝ has a one-dimensional kernel and vanishing third derivative: it is not a birth–death
  point (it is the cusp of §5.1).
- `x³ + y³` on ℝ² has zero Hessian, a two-dimensional kernel: not a birth–death point.
- For `g = x³ + σx`, `r_g = g`, `z(g) = 0` and `δ(g) = σ`: two critical points exactly when
  `σ < 0`.

### 2.2 Paths through a birth–death point

A path F passes transversally through the birth–death point p of `f_(t₀)` when, for a nonzero
kernel vector v, `∂_t (d f_t)(v) ≠ 0` at `(t₀, p)` (`IsTransverseBirthDeath`); this is chart
independent by §2.1's argument. Prove:

- **Family normal form.** Near `(t₀, p)` there are a chart `(t, x) ↦ (t, φ_t(x))` preserving t
  and smooth `c, σ` with `σ(t₀) = 0`, `σ′(t₀) ≠ 0` and
  `f_t ∘ φ_t⁻¹ = c(t) + x₁³ + σ(t) x₁ + Q_k(x′)`. The transversality condition is `σ′(t₀) ≠ 0`,
  equivalently `(d/dt) δ(f_t) ≠ 0` at `t₀` for the δ of §2.1. Route: read F in the preferred
  extended chart at the interior point p (MorseTheory §1.1, model transport). Tau Ceti's
  `TauCeti.exists_birthDeathPotential_chart` gives, for every r, a chart of class `C^(r+1)`
  preserving t and functions σ, c of class `C^(r+1)` with
  `f_t = y³/3 − σ(t) y + c(t) − Σ_(i<k) z_i² + Σ_(i≥k) z_i²`, `σ(t₀) = 0`, `σ′(t₀) ≠ 0`, where k
  is the index of §Conventions 7; the form above follows by the positive rescaling
  `y = 3^(1/3) x₁`, with `−3^(1/3) σ` in place of σ. Its proof (the splitting lemma, the
  one-variable normal form through Whitney's theorem on even functions,
  `Function.Even.exists_contDiff_apply_sq_eq`, and the inverse function theorem) loses about half
  of the derivatives (a family of class `C^(2r+15)` gives a chart of class `C^(r+1)`), through the
  finite-order form of Whitney's theorem, which takes an even function of class `C^(2r)` to a
  function of `x²` of class `C^r`. The smooth chart is a target here, by the same construction
  with the smooth form of Whitney's theorem: the function E with `e(x) = E(x²)` is determined on
  `[0, ∞)`, where it is smooth up to `0` because it is `C^r` there for every r, and is extended
  across `0` by the half-space Seeley extension (ComplexKahlerGeometry K5a). Laudenbach, *A proof of
  Reidemeister–Singer's theorem by Cerf's methods*, §2 (the paragraph before Definition 2.3),
  derives the normal form from Whitney's normal form of cusps. The statement is local and applies at
  every interior point, so on closed manifolds as well.
- **Local picture.** The set of `(t, x)` near `(t₀, p)` with x critical for `f_t` is a smooth
  curve, along which t has a nondegenerate critical point at `(t₀, p)`; its two branches carry the
  critical points of indices k and k+1, with values `c(t) ∓ (2/3)(−σ/3)^(1/2)(−σ)` and difference
  `(4/(3√3))(−σ)^(3/2)`.

*Needs:* §2.1; MorseTheory §1.1; Tau Ceti `TauCeti.exists_birthDeathPotential_chart`,
`Function.Even.exists_contDiff_apply_sq_eq`; ComplexKahlerGeometry K5a (the half-space Seeley
extension).

**Checks.**
- For `σ = −3` the critical points of `x³ − 3x` are `x = 1` (index 0, value −2) and `x = −1`
  (index 1, value 2): the lower index has the lower value, as §Conventions 7 says.
- The path `f_t = x³ − (t − t₀)² x` meets the birth–death point at `t₀` with `∂_t(df)(e₁) = 0`:
  it is not transverse, and it has two critical points on both sides of `t₀`.

### 2.3 Crossings and the strata of codimension at most one

Within a relative triad space define the strata: `ℱ⁰` the excellent functions; `ℱ¹_α` the
birth–death functions, with exactly one degenerate critical point, which is a birth–death point,
the other critical points nondegenerate and all critical values pairwise distinct; `ℱ¹_β` the
crossing functions, Morse, with exactly one pair of distinct critical points sharing a value and
all other values distinct; `ℱ¹ = ℱ¹_α ∪ ℱ¹_β` and `ℱ^(≤1) = ℱ⁰ ∪ ℱ¹`. The local defining functions
below say that `ℱ¹` is a submanifold of codimension one of `ℱ^(≤1)`, in the sense that §§2.4, 2.5
and 3.3 use, for absolute and relative triads alike. Prove the following. Cerf, *La stratification
naturelle*, Chapter I, §3.1, properties 1° and 2°, p. 24,
covers the absolute case (a closed manifold or an absolute triad); the relative form is this
roadmap's, by the stated routes.

- `ℱ^(≤1)` is open.
- **Local defining functions.** Each `f ∈ ℱ¹` has a neighbourhood `𝒱` in `ℱ^(≤1)` and a
  continuous `δ : 𝒱 → ℝ` with `𝒱 ∩ ℱ¹ = δ⁻¹(0)`, such that `δ ∘ F` is smooth for every smooth
  finite-dimensional family F in `𝒱`. For `f ∈ ℱ¹_β` with crossing pair p, q, `δ(g) = g(p_g) − g(q_g)`
  with `p_g`, `q_g` the continuations (MorseTheory §1.3), and `𝒱 ∩ ℱ¹_α = ∅`. For `f ∈ ℱ¹_α`,
  δ is §2.1's, and `𝒱 ∩ ℱ¹_β = ∅`.
- **Transversality.** A path F with `f_(t₀) ∈ ℱ¹` crosses `ℱ¹` transversally at `t₀`, meaning
  `(δ ∘ F)′(t₀) ≠ 0`, exactly when: at a crossing the two critical values have distinct speeds,
  `∂_t F(t₀, p) ≠ ∂_t F(t₀, q)` (the speed of a critical value is `∂_t F` at the critical point,
  the spatial derivative vanishing there); at a birth–death point the condition of §2.2 holds.

*Needs:* §§1.2, 2.1, 2.2; MorseTheory §1.3 (persistence and continuation of nondegenerate critical
points).

**Checks.**
- On two copies of `[−1, 1]`, let `f_t` be a fixed h with critical values `a < b` on the first
  copy and `h + 2t(b − a)` on the second. At `t = 1/2` the minimum value of the second copy equals
  the maximum value b of the first; the speeds are `2(b − a)` and `0`, so the crossing is
  transverse. (Rescaling into `[0, 1]` is omitted.)
- A function with three critical points on one value lies in neither `ℱ¹_α` nor `ℱ¹_β`.

### 2.4 Generic paths and the graphic

Define `IsGenericPath` as in `Suggested.lean`: finitely many non-excellent times in `[0, 1]`;
every critical point nondegenerate or a transversally crossed birth–death point; at most one
degenerate critical point at a time, and then distinct critical values; and at each time at most
one pair of distinct critical points sharing a value, both nondegenerate, crossing with distinct
speeds. So every `f_t` lies in `ℱ^(≤1)` and the path meets `ℱ¹` transversally at finitely many
times. Prove the graphic theorem:

- **Critical locus.** `Σ_F = {(t, x) | x is a critical point of f_t}` is a closed smooth
  one-dimensional submanifold of `ℝ × W`, contained in `ℝ × K` for the K of §1.2, and equal to
  `(−∞, ε) × Crit(f₀)` and `(1 − ε, ∞) × Crit(f₁)` near the ends. Route: `Σ_F` is the zero set of
  the vertical differential `(t, x) ↦ d_x f_t`, a section of the pulled-back cotangent bundle, and
  zero is a regular value: at nondegenerate points the vertical Hessian is invertible, at
  birth–death points `IsTransverseBirthDeath` supplies the missing direction.
- **Folds.** The projection `Σ_F → ℝ` is a local diffeomorphism except at the birth–death points,
  where it has a nondegenerate fold; the index is constant on each component of `Σ_F` minus the
  birth–death points, and the two branches at a birth–death point of index k have indices k and
  k+1.
- **Graphic.** The graphic `{(t, f_t(x)) | (t, x) ∈ Σ_F}` is the image of `Σ_F` under
  `(t, x) ↦ (t, F(t, x))`, an immersion away from the birth–death points with semicubical cusps
  there, whose self-intersections in `(0, 1) × ℝ` are exactly the crossings, each transverse.
- Between consecutive non-excellent times the critical points are smooth functions of t with
  constant index (continuation).

*Needs:* §§2.1–2.3; Mathlib's implicit function theorem and `IsManifold` submanifold charts;
MorseTheory §1.3.

**Checks.**
- On the triad `([−1, 1]; {−1}, {1})`, let `s : ℝ → [−1/2, 1/2]` be smooth, constant near the
  ends, with `s(t) = t − 1/2` near `t = 1/2` and `s(t) ≠ 0` for `t ≠ 1/2`. Then
  `f_t(x) = 1/2 + (x³ − s(t) x)/(2(1 − s(t)))` is a generic path of triad functions: `f_t(±1)`
  is `1` and `0`, the derivative `(3x² − s)/(2(1 − s))` is positive at `±1`, and there is one birth,
  at `t = 1/2`, of a minimum at `x = √(s/3)` and a maximum at `x = −√(s/3)`. Its critical locus
  is the parabola `t = 1/2 + 3x²` near the birth point.
- With `s(t) = (t − 1/2)²` in place of `t − 1/2`, the path touches the birth–death stratum at
  `t = 1/2` without crossing it: not generic.

### 2.5 Cerf's one-parameter theorem

This section owns the one-parameter theorem in all the settings of Layer 1: closed manifolds,
absolute triads, relative triads with a frozen region and cornered triads, with fixed ends. With
`U = ∅` it is the absolute theorem in the weak Whitney topology with fixed ends. Prove:

- **Birth–death genericity.** Let F be a path in a relative triad space whose ends are Morse on the
  interior. Every neighbourhood of F contains a path G in that space, equal to F on
  `((−∞, ε] ∪ [1 − ε, ∞)) × W` for some `ε > 0` and on `ℝ × U`, whose degenerate critical points
  are isolated in `ℝ × W`, each a birth–death point of its `g_t` crossed transversally
  (`IsTransverseBirthDeath`); no condition is put on critical values. Route: by §1.2 work in
  `ℝ × K`; near `t = 0` and `t = 1` every `f_t` is Morse on K by Tau Ceti's
  `TauCeti.isOpen_setOf_isMorseOn`, the path being constant for `t ≤ 0` and `t ≥ 1`. Cover
  `[0, 1] × K` by finitely many jet charts `ℝ × B_j` with compact pieces `K_j` and treat them in
  turn. In a chart, Tau Ceti's relative genericity
  `TauCeti.exists_eqOn_zero_and_norm_lt_hasBirthDeathCriticalPointsOn_sub_mul_cubicPerturbation`
  gives cubic polynomial perturbations of arbitrarily small norm, switched on by a cutoff of t
  supported in `(0, 1)`, after which the family has only birth–death degeneracies on `K_j`
  (`TauCeti.HasBirthDeathCriticalPointsOn`: transverse at every critical point, with
  `D_x³ f_t(v, v, v) ≠ 0` along the kernel); multiply the perturbation by a bump function of x
  equal to `1` near `K_j` and supported in `B_j`. The property persists on the charts already
  treated under the later, smaller perturbations
  (`TauCeti.HasBirthDeathCriticalPointsOn.exists_pos_forall_hasBirthDeathCriticalPointsOn`). On
  each `K_j` the degenerate critical points are then finite
  (`TauCeti.HasBirthDeathCriticalPointsOn.finite_setOf_fderiv_eq_zero_and_not_isNondegenerateCriticalPoint`),
  and each is a transversally crossed birth–death point (§2.2 and
  `TauCeti.surjective_fderiv_fderiv_iff`).
- **Generic approximation** (`exists_isGenericPath_mem_nhds`, stated over the half-space model
  `𝓡∂ m` with `I.boundary W = V₀ ∪ V₁`). Let F be a path of triad functions
  with excellent ends. Every neighbourhood of F contains a generic path G of triad functions with
  `G = F` for `t ≤ 0` and for `t ≥ 1`, and `G = F` on `ℝ × U` in the relative case. Cerf, *La
  stratification naturelle*, Chapter I, §3.1, property 2°, p. 24, gives the absolute statement:
  density of good paths in the `C⁰` topology on paths, with free ends; the fixed ends, the frozen
  region and the weak Whitney topology on `ℝ × W` are this roadmap's strengthening. Route: apply
  birth–death genericity, with perturbations supported in `(0, 1) × K`, so that every degenerate
  critical point is an isolated, transversally crossed birth–death point; then make the value
  coincidences transverse by adding `Σ_i a_i(t) β_i(x)`, with `β_i`
  bump functions equal to `1` near the critical branches of the finitely many relevant pieces of
  `Σ_F` and the `a_i` small, chosen by Sard's theorem (DifferentialGeometry §10.2) applied to the
  map `(t, a) ↦ (values of f_t + Σ a_i β_i at the branches)`; this excludes the codimension-two
  coincidences (three equal values, two pairs at one time, a coincidence at a birth–death time).
  Near `t = 0` and `t = 1` every `f_t` is excellent by openness, and the perturbations vanish
  there.
- **Openness.** Generic paths with given ends form an open subset of the paths with those ends.
  Route: transverse crossings of `ℱ¹` persist (the δ of §2.3), and compactness of `[0, 1]`
  excludes new ones nearby.
- **Joining.** Any two excellent functions of a relative triad space are joined by a generic path
  fixed on U: approximate the straight segment of §1.2.
- **Closed manifolds.** Let X be a closed manifold (compact, without boundary). Then X is the
  absolute triad `(X; ∅, ∅)`, and its boundaryless interior (GeometricTopology §1.1) is X with its
  structure over the Euclidean model. A path F of arbitrary smooth functions on X, constant in t
  outside `(0, 1)`, takes values in `(−A, A)` for some `A > 0`; the paths with values in `(−A, A)`
  form an open set, which `G ↦ (G + A)/(2A)` carries homeomorphically onto the paths of triad
  functions of `(X; ∅, ∅)` (values in `(0, 1)`). This affine change of values preserves Morse, excellent and birth–death
  points, transversality and genericity of paths. So birth–death genericity, generic
  approximation, openness and joining hold for paths of smooth functions on X with fixed ends,
  in the weak Whitney topology. This is the form on closed manifolds of Cerf, *La stratification
  naturelle*, Chapter I, §3.1, properties 1° and 2°, p. 24, and of Laudenbach, *A proof of
  Reidemeister–Singer's theorem by Cerf's methods*, §1.2 (Genericity I) and §2.

*Needs:* §§1.2, 2.2, 2.3, 2.4; Tau Ceti `TauCeti.isOpen_setOf_isMorseOn`,
`TauCeti.HasBirthDeathCriticalPointsOn`,
`TauCeti.exists_eqOn_zero_and_norm_lt_hasBirthDeathCriticalPointsOn_sub_mul_cubicPerturbation`,
`TauCeti.HasBirthDeathCriticalPointsOn.exists_pos_forall_hasBirthDeathCriticalPointsOn`,
`TauCeti.HasBirthDeathCriticalPointsOn.finite_setOf_fderiv_eq_zero_and_not_isNondegenerateCriticalPoint`,
`TauCeti.surjective_fderiv_fderiv_iff`; GeometricTopology §1.1
(the boundaryless interior); DifferentialGeometry §10.2 (Sard).

**Checks.**
- The path of the first Check of §2.4 is already generic, and the theorem returns paths near it
  with one birth near `t = 1/2`.
- Joining `x` to itself on `([0, 1]; {0}, {1})`, the constant path is generic with no exceptional
  time.

### 2.6 Lifting paths of functions without critical points

Let `(W; V₀, V₁; U, f₀)` be a relative triad with `I.boundary W ⊆ U` and F a path in its function
space with no `f_t` having a critical point. Prove that there is a diffeotopy `Φ` of W
(`TauCeti.Diffeotopy`), with every `Φ_t` the identity on U, such that `f_t ∘ Φ_t = f₀`. Route:
choose a Riemannian metric and put `X_t = −(∂_t f_t) grad f_t / |grad f_t|²`, a smooth
time-dependent field vanishing on U and supported in a compact subset of the interior; its flow
(DifferentialGeometry Layer 3, on the boundaryless interior) satisfies
`(d/dt) f_t(Φ_t x) = ∂_t f_t + df_t(X_t) = 0`. As a consequence, the map
`Diff(W rel U) → {critical-point-free f in the space}`, `φ ↦ f₀ ∘ φ`, has the path-lifting
property for paths.

*Needs:* §1.2; DifferentialGeometry Layer 3 (flows of compactly supported time-dependent fields);
Tau Ceti `TauCeti.Diffeotopy`.

**Checks.**
- On `[0, 1]` relative to neighbourhoods of the ends, `f_t(x) = x + t·b(x)` with b supported
  inside and `|b′| < 1` lifts to `Φ_t = (x ↦ x + t b(x))⁻¹`.

### 2.7 Paths inside one stratum

Prove Cerf's isotopy lemma for excellent paths, on a triad with `I.boundary W = V₀ ∪ V₁` (with or
without a frozen region) and on a cornered triad: if every `f_t`, `t ∈ [0, 1]`, is excellent, there
are a diffeotopy `Φ` of W (`TauCeti.Diffeotopy`), every `Φ_t` the identity on `V₀ ∪ V₁`, and a
smooth family `h_t` of diffeomorphisms of `[0, 1]` fixing `0` and `1`, with
`f_t = h_t ∘ f₀ ∘ Φ_t⁻¹`. For an absolute triad this is Cerf's description of the excellent
stratum, with `Φ_t` continuous in t and only preserving V₀ and V₁ (Cerf, *La stratification
naturelle*, Chapter I, §3.1, property 3°, p. 24: near an excellent function the stratum is its
orbit under `Diff(W; V₀, V₁) × Diff([0, 1]; 0, 1)`, and the orbit map is a locally trivial
fibration). In any relative triad space, when `h_t` can be chosen equal to the identity on
`f₀(U)`, for instance when the critical values of `f_t` do not depend on t, the same holds with
every `Φ_t` the identity on U as well. No `Φ_t` need be the identity near V₀ (Checks). Route:
choose `h_t` carrying the critical values of f₀ to those of `f_t` (continuation, §2.4); move the
critical points of `h_t⁻¹ ∘ f_t` back to those of f₀ by a diffeotopy supported in the interior
minus the closure of U (GeometricTopology §3.3, isotopy extension of finitely many points); make
the functions agree near the critical points by a family of Morse charts (Tau Ceti's
`TauCeti.exists_parametric_morse_chart`); then lift the remaining path `k_t` by the field
`X_t = −(∂_t k_t) grad k_t / |grad k_t|²` of §2.6. It vanishes wherever `∂_t k_t` does: on
`V₀ ∪ V₁`, where `k_t` is `0` or `1`, near the critical points, and on U when `h_t` is the identity
on `f₀(U)`. On a cornered triad the metric is taken to be a product on the collar c; on U, where
`k_t` depends only on the coordinate of `[0, 1]`, the field is then a field of the vertical face
extended constantly along c. In each case the flow of `X_t` exists by the flow statement below, and
composed with the diffeotopies above it gives Φ.

Prove the flow statement that this last step uses (DifferentialGeometry Layer 3's flows are on
boundaryless manifolds). Let W be a manifold over `𝓡∂ m` and X a smooth time-dependent vector
field on W that vanishes, at every time, on `∂W` and outside a fixed compact set. Then X generates
a diffeotopy Φ of W: `Φ₀ = id`, `∂_t Φ_t(x) = X_t(Φ_t(x))`, and every `Φ_t` is the identity at
each point where X vanishes at all times, so on `∂W`. On a cornered triad, a field that vanishes on
`∂₀W ∪ ∂₁W` at every time and equals, on U, a time-dependent field of the vertical face extended
constantly along c generates a diffeotopy in the same sense, every `Φ_t` the identity on
`∂₀W ∪ ∂₁W` and wherever the field vanishes at all times. Route: glue the outer collar
`∂W × (−1, 0]` to W along `∂W` (GeometricTopology §§1.1, 1.3), a boundaryless manifold; extend X
across `∂W` in the collar coordinates by the half-space Seeley extension (ComplexKahlerGeometry
K5a) and cut it off to a compact support. The extension still vanishes on `∂W`, so its flow (Tau
Ceti `TauCeti.timeDependentFlowDiffeotopy`, complete by
`TauCeti.isCompleteVectorField_timeDependentSuspensionField`) fixes `∂W` pointwise, no flow line
starting off `∂W` meets it, and the flow carries W onto itself; restrict it to W. On a cornered
triad, first glue the outer collar `∂_vW × (−1, 0]` along the vertical face (GeometricTopology
§1.3, face gluing). A face gluing gives in general a manifold with corners; this one has no
corner points and carries a structure over `𝓡∂ m`, since its seam bicollar, built from c,
identifies a neighbourhood of the seam with `∂_vW × (−1, 1)`, a manifold with boundary because
`∂_vW ≅ ∂(∂₀W) × [0, 1]` has no corners: at a corner point the quadrant
`[0, ∞) × [0, ∞) × ℝ^(m−2)` of W, whose second factor is the coordinate of c, becomes the
half-space `[0, ∞) × (−1, ∞) × ℝ^(m−2)`. Extend X there by the
same field of the face times a cutoff in the collar coordinate, `1` near `0` and `0` near `−1`.
The extended field vanishes on the new boundary, the field of the face vanishing on the corners,
and does not change the collar coordinate along its flow; so the first case applies, and its flow
carries W onto itself.

*Needs:* §§2.4, 2.6; GeometricTopology §§1.1, 1.3, 3.3; DifferentialGeometry Layer 3 (3.5,
time-dependent flows); ComplexKahlerGeometry K5a (the half-space Seeley extension); Tau Ceti
`TauCeti.exists_parametric_morse_chart`, `TauCeti.Diffeotopy`,
`TauCeti.timeDependentFlowDiffeotopy`, `TauCeti.isCompleteVectorField_timeDependentSuspensionField`.

**Checks.**
- For `f_t = f₀ ∘ R_t⁻¹` with `R_t` a rotation path of `S² × [0, 1]` equal to the identity on the
  boundary levels, `h_t = id` and `Φ = R` work.
- On the annulus `[0, 1] × S¹` with `V₀ = {0} × S¹` and `V₁ = {1} × S¹`, the path
  `f_t = r + (t/4)·r(1 − r)·cos θ` has `∂_r f_t ≥ 3/4`, so every `f_t` is an excellent triad
  function, without critical points. If `Φ₁` were the identity on a neighbourhood N of V₀, then
  `f₁ = h₁(r)` on N; but `f₁` depends on θ at every small `r > 0`. So `Φ_t` fixes V₀ pointwise and
  not a neighbourhood of it.
- On `[0, 1]` the field `x(1 − x)∂_x` vanishes on the boundary, and its flow
  `Φ_t(x) = x eᵗ/(1 − x + x eᵗ)` is smooth in `(t, x)` and fixes `0` and `1`. The field `∂_x`, which
  does not vanish there, carries `1` to `1 + t ∉ [0, 1]` for `t > 0`, so the flow statement needs
  its boundary hypothesis.

## Layer 3: gradient-like fields, handle slides and the handle-move theorem

### 3.1 Gradient-like vector fields on triads

Define gradient-like and Milnor-normalized fields as in §Conventions 8. Prove:

- Every Morse function on a (relative) triad has a Milnor-normalized gradient-like field, equal to
  a prescribed `ξ₀` with `df₀(ξ₀) > 0` on U in the relative case (Milnor, *h-cobordism*, §3).
- For fixed f the gradient-like fields form a path-connected set, and so do the Milnor-normalized
  ones. Route: away from critical points the condition `df(ξ) > 0` is convex; near a critical point
  two Milnor-normalized fields differ by their Morse charts, whose negative spaces are joined
  through the contractible space of maximal negative-definite subspaces of the Hessian
  (MorseTheory §2.3).
- **Families.** For a generic path F there is a smooth family `ξ_t` with `ξ_t` gradient-like for
  `f_t` at every t; near a birth–death point it is the gradient of `f_t` for a smooth family of
  metrics, Euclidean in the coordinates of §2.2.
- **Comparison.** On the interior, `−ξ` for a Milnor-normalized ξ is a
  `TauCeti.IsAdaptedPseudoGradient` of f, with the weights `∓1` of §Conventions 8.

*Needs:* §§1.2, 2.2, 2.4; MorseTheory §§1.1, 1.3, 2.2–2.3; Tau Ceti
`TauCeti.IsAdaptedPseudoGradient`; Mathlib `SmoothPartitionOfUnity`.

**Checks.**
- For `f = x` on `[0, 1]`, `ξ = ∂_x` is gradient-like and `−∂_x` is not.
- For `f = −u² + v²` near 0, `ξ = (−u, v)` is Milnor-normalized; `(−2u, 2v)`, the Euclidean
  gradient, is gradient-like but not Milnor-normalized, its linearization at 0 having eigenvalues
  `±2`, which no change of chart alters; `(u, −v)` has `df(ξ) < 0` and is not gradient-like.

### 3.2 Attaching spheres, belt spheres and Morse–Smale data

For a Morse datum `(f, ξ)` the descending and ascending discs of a critical point are the
stable and unstable sets of the hyperbolic zero p of ξ, and the attaching and belt spheres are as in
§Conventions 9. Prove that they are embedded discs and spheres. Route: near p, in a chart, the
confined forward and backward solutions form local graphs of the dimensions of the stable and
unstable spaces of the linearization A of ξ at p (Tau Ceti
`ContinuousLinearMap.exists_localStableGraph_of_contDiffAt` and
`ContinuousLinearMap.exists_localUnstableGraph_of_contDiffAt`). These take an exponential
dichotomy of A: near p, ξ is the gradient of f for a metric g (§Conventions 8), so A is the
Hessian `d²f(p)` made an endomorphism by `g_p`, self-adjoint for `g_p` and invertible, with no
eigenvalue on the imaginary axis, and Tau Ceti's
`ContinuousLinearMap.exists_projection_exponential_bounds_of_charpoly` gives an idempotent P
commuting with A, with exponential bounds for `exp(tA)` on the range of P for `t ≥ 0` and on its
kernel for `t ≤ 0`. Along nonconstant trajectories f is strictly monotone, so the descending disc
cut at a regular level `a` below `f(p)` is the backward flow image of the local stable graph's
intersection with a level near `f(p)`, a sphere, and the flow between regular levels
is a diffeomorphism (GeometricTopology §1.3.1, regular bands). For a Milnor-normalized field the
local graphs are the coordinate planes of the Morse chart. For a smooth family of fields `ξ_t` the
local graphs depend smoothly on t (`ContinuousLinearMap.exists_localStableGraph_contDiffAt_prod`,
`ContinuousLinearMap.exists_localUnstableGraph_contDiffAt_prod`), and for `C¹`-close fields their
compact pieces are `C¹`-close
(`ContinuousLinearMap.exists_localStableGraph_tendstoUniformlyOn_fderiv`,
`ContinuousLinearMap.exists_localUnstableGraph_tendstoUniformlyOn_fderiv`); so the attaching and
belt spheres in a fixed regular level move by smooth isotopies in families and by `C¹`-small
moves under perturbation. The datum is Morse–Smale when for all critical
points p, q with `f(p) < f(q)` and every regular value a between them, the image of `S⁺(p)` in
`f⁻¹(a)` under the ξ-flow is transverse to the image of `S⁻(q)` there. Prove:

- The condition is independent of the level a, the flow between regular levels being a
  diffeomorphism (GeometricTopology §1.3.1, regular bands).
- **Density.** For fixed f, Morse–Smale gradient-like fields are dense, by changing ξ in thin
  bands below each critical level so as to isotope attaching spheres (Milnor, *h-cobordism*,
  §§4–5; transversality of embeddings, Hirsch, *Differential Topology*, Chapter 3).
- **Dimension count.** If `(f, ξ)` is Morse–Smale, `f(p) < f(q)` and `ind q ≤ ind p`, no
  ξ-trajectory runs from p to q, since `dim S⁺(p) + dim S⁻(q) < m − 1`.

*Needs:* §3.1; Tau Ceti `ContinuousLinearMap.exists_localStableGraph_of_contDiffAt`,
`ContinuousLinearMap.exists_localUnstableGraph_of_contDiffAt`,
`ContinuousLinearMap.exists_projection_exponential_bounds_of_charpoly`,
`ContinuousLinearMap.exists_localStableGraph_contDiffAt_prod`,
`ContinuousLinearMap.exists_localUnstableGraph_contDiffAt_prod`,
`ContinuousLinearMap.exists_localStableGraph_tendstoUniformlyOn_fderiv`,
`ContinuousLinearMap.exists_localUnstableGraph_tendstoUniformlyOn_fderiv`; DifferentialGeometry
Layer 3 (flows); GeometricTopology §1.3.1.

**Checks.**
- For the height of the upright torus the two index-one points are joined by two trajectories.
  A regular level between them is two circles; each of the two zero-dimensional spheres has one
  point on each circle, and the two spheres coincide: not Morse–Smale. A small tilt
  of the torus makes the height Morse–Smale.
- On a level of dimension one, two zero-dimensional spheres are transverse exactly when they are
  disjoint.

### 3.2a Ordered handle decompositions and single handle moves

Define the ordered handle decomposition of a Morse datum `(f, ξ)` on a (relative) triad, with
critical points `p₁, …, p_r` in order of increasing value and regular values
`0 = a₀ < a₁ < ⋯ < a_r = 1` separating them: the collar `f⁻¹[0, a₀ + ε]` of V₀ (GeometricTopology
§1.3.1, regular bands), and for each i the handle of `p_i`, attached to `f⁻¹[0, a_(i−1)]` along
`f⁻¹(a_(i−1))` with index `ind p_i`, attaching embedding the ξ-flow image of a tubular
neighbourhood of `S⁻(p_i)` and core the descending disc of `p_i` cut at `a_(i−1)`, so that
`f⁻¹[0, a_i]` is diffeomorphic to `f⁻¹[0, a_(i−1)]` with that handle attached (GeometricTopology
§1.3.1's elementary handle step; Milnor, *h-cobordism*, Theorem 3.13, p. 31). The result is an
abstract handle decomposition (§Conventions 10), whose isotopy class does not depend on the
choice of the `a_i` and of the tubular neighbourhoods. Prove the three single moves:

- **Reordering.** If the ascending disc of p and the descending disc of q are disjoint, where
  `f(p) < f(q)` are consecutive critical values, then for any values `a < b` in the open interval
  between the neighbouring critical values (or 0 and 1) there is a Morse function g with the same
  ξ as gradient-like field, agreeing with f near `∂W` (and on U), equal to f plus a constant near
  p and near q, with `g(p) = b` and `g(q) = a` (Milnor, *h-cobordism*, Theorem 4.1, p. 37,
  Preliminary Rearrangement Theorem). The two ordered decompositions differ by exchanging the
  handles of p and q, attached along disjoint regions of one level.
- **Creation and cancellation.** If p and q have indices k and `k + 1`, consecutive values, and the
  belt sphere `S⁺(p)` meets the attaching sphere `S⁻(q)` transversally in a single point of a
  middle level, then ξ can be changed near the unique trajectory from p to q, and f near the
  union of the closures of the two discs between them, to a datum with no critical points there,
  agreeing with the old one near the levels outside (Milnor, *h-cobordism*, Theorem 5.4, p. 48).
  The decomposition loses the cancelling pair; read backwards, the move creates one.
- **Handle slide.** If p and q have the same index λ, consecutive values `f(p) < f(q)`, and a path
  `ξ_s` of gradient-like fields for f, constant near the critical points, moves the attaching
  sphere `S⁻(q)` in a level `f⁻¹(a)` between them across `S⁺(p)` once, the intersection at the
  crossing time being a single point at which the family is transverse (as at a slide time of
  §3.3), then, carried by the flow of `−ξ_s` to a regular level below `f(p)`, the attaching sphere
  of q at the end is the band sum of the one at the start with a parallel copy of the attaching
  sphere of p (Milnor, *h-cobordism*, Theorem 7.6, the Basis Theorem, and its construction,
  pp. 92–97). This band-sum operation is the handle slide of q
  over p; on the algebraic intersection numbers of the λ-handles with the belt spheres it adds
  `±` the row of p to the row of q.

*Needs:* §§3.1, 3.2; §3.3 (forward, for the transversality condition at a slide time only);
GeometricTopology §1.3 (handle attachment along isotopic attaching maps)
and §1.3.1 (regular bands, the elementary handle step); GeometricTopology §3.3 (isotopy
extension); Milnor, *h-cobordism*, Theorems 3.13, 4.1, 5.4 and 7.6.

**Checks.**
- On `S²` relative to the empty set, the height of the round sphere gives one 0-handle and one
  2-handle; for a bent sphere with a saddle and two maxima, one of the maxima and the saddle form a
  cancelling pair, the belt sphere of the saddle's 1-handle, two points, meeting the attaching
  circle of that 2-handle in one point.
- For the height of the upright torus, the ascending disc of the lower saddle meets the
  descending disc of the upper saddle along two trajectories, so the reordering hypothesis fails
  for that pair.

### 3.3 Generic paths of Morse data

A path of Morse data is a generic path F with a smooth family `ξ_t` as in §3.1. It is generic when,
for nondegenerate critical points p, q of `f_t` with `f_t(p) < f_t(q)`, no `ξ_t`-trajectory runs
from p to q if `ind q < ind p`, at any time, or if `ind q = ind p`, except at finitely many slide
times, all distinct from the non-excellent times, and:

- at each such slide time exactly one pair of critical points p, q, of the same index with
  `f(p) < f(q)`, has non-transverse spheres, meeting in one point of a middle level, and the
  one-parameter family of spheres is transverse at that point (the intersection is crossed with
  nonzero normal speed): a single ξ-trajectory from p to q, a handle slide of the handle of q over
  that of p;
- at a birth time the born pair, of indices k and k+1, is joined by exactly one trajectory, along
  which the attaching sphere of the upper point meets the belt sphere of the lower point
  transversally in one point; dually at a death time;
- at a crossing time there is no trajectory between the two critical points of equal value.

Pairs with `ind q > ind p` are not constrained: in a level their spheres have dimensions adding up
to at least `m − 1`, and in a one-parameter family they fail to be transverse at isolated times,
which in general persist under perturbation (Checks).

Prove that generic paths of Morse data with Morse–Smale ends are dense among paths of Morse data
with those ends. This is a one-parameter statement and a theorem: for the functions, Cerf, *La
stratification naturelle*, Chapter I, §3.1, properties 1° and 2°, p. 24 (proved in Cerf, *Γ₄ = 0*,
pp. 29–35, as cited there), with a direct proof from Thom's jet transversality in Laudenbach, *A
proof of Reidemeister–Singer's theorem by Cerf's methods*, §1.2 and §2; for the spheres in a
level, Cerf, *La stratification naturelle*, Chapter I, §4.1, pp. 27–28 (embeddings of an
`(i − 1)`-manifold missing a codimension-`i` submanifold are open and dense, those meeting it once
transversally form a codimension-one submanifold, and good paths are dense), with Chapter II,
§§1–3, relating crossing paths to descending discs; for the pairs `(f_t, ξ_t)`, Laudenbach, *op.
cit.*, §1.5 (Genericity II). No layer of this roadmap uses two-parameter families of Morse data
(see Scope and ownership). Route: parametric transversality of the
families of spheres in levels (Hirsch, Chapter 3); for spheres in an `(m − 1)`-dimensional level,
`dim S⁺(p) + dim S⁻(q) = m − 2 − (ind p − ind q)`, so in a one-parameter family intersections
occur at isolated times when `ind p = ind q` and never when `ind q < ind p`, while for
`ind q > ind p` tangencies occur at isolated times, across which the attaching sphere of q moves
by an isotopy of the level; at a birth the local model of §2.2 with its
Euclidean metric gives the single trajectory; at a crossing no trajectory exists since f increases
strictly along trajectories, and for t near the crossing time the trajectories between the two
points would need energy bounded below while their values differ by little.

*Needs:* §§3.1–3.2 (with the parameter dependence of the spheres), 2.4.

**Checks.**
- In dimension two, with p, q saddles (index one) and the level a circle, the belt sphere of p and
  the attaching sphere of q are pairs of points; rotating the circle passes one point of the
  first through one point of the second at isolated times, each a slide.
- On `S² × [0, 1]` (`m = 3`), let p of index 1 lie below q of index 2, a cancelling pair whose belt
  circle and attaching circle meet once in the middle level, a torus. A finger move of the
  attaching circle across the belt circle, made by changing ξ below q, joins a datum with one
  transverse intersection point to one with three; every nearby path of data has a time at which
  the two circles are tangent, which is why pairs of indices 1 and 2 are left unconstrained.

### 3.4 Effect of each event on the handle decomposition

Prove, for a generic path of Morse data:

- **No event.** On an interval of times without non-excellent or slide times, the handle
  decompositions of `(f_t, ξ_t)` are isotopic (§Conventions 10). Route: §2.7, whose `Φ_t` is the
  identity on V₀ as §Conventions 10 asks, together with a path of gradient-like fields for a fixed
  function (§3.1), which carries attaching embeddings by isotopies; isotopic attaching maps give
  diffeomorphic attachments (GeometricTopology §1.3).
- **Crossing.** Across a crossing time the decomposition changes by reordering two handles
  attached on disjoint levels, the descending disc of the upper point missing the ascending disc
  of the lower one (§3.2a, reordering).
- **Birth or death.** Across a birth (death) time the decomposition gains (loses) a cancelling
  pair of handles of indices k and k+1 (§3.2a, creation and cancellation).
- **Slide.** Across a slide time the attaching sphere of q moves across the belt sphere of p, and
  the decomposition changes by a handle slide of q over p (§3.2a).

*Needs:* §§2.7, 3.1, 3.2, 3.2a, 3.3; GeometricTopology §1.3.

**Checks.**
- For the path of §2.4's first Check, the handle decomposition of `[−1, 1]` relative to `{−1}` is
  empty (a collar) before `t = 1/2` and gains a cancelling pair of a 0-handle and a 1-handle
  after it.

### 3.5 The handle-move theorem

Prove:

- **Realization.** Every abstract handle decomposition of a (relative, cornered) triad is
  isotopic to the decomposition of a Morse datum. Route: on each handle `D^λ × D^(m−λ)` take
  `−|u|² + |v|²` shifted and rescaled to its level interval, smoothed at the corners with the
  collars of the handle attachment (GeometricTopology §1.3), with the coordinate gradient as field;
  between handles use the product structure of the collars.
- **Handle-move theorem.** Any two handle decompositions of a compact triad, relative to V₀, are
  related by a finite sequence of isotopies, reorderings of handles attached on disjoint levels,
  handle slides, and creations and cancellations of cancelling pairs (Gompf and Stipsicz, *4-Manifolds and Kirby Calculus*, §4.2,
  Theorem 4.2.12, stated there for decompositions ordered by increasing index, where
  reorderings are isotopies within levels). The same holds for cornered triads, with handles away
  from the vertical boundary. Route:
  realization, then a generic path of Morse data between the two data (§§2.5, 3.3), then §3.4 at
  each event.
- **Indefinite form.** If W is connected, V₀ and V₁ are nonempty, `m ≥ 2`, and the
  two decompositions have no handles of index `0` or `m`, the sequence can be chosen through
  decompositions with no handles of index `0` or `m` (Gay and Kirby, *Indefinite Morse
  2-functions*, Theorem 4.5, under their §4 data (1), with indefinite and ordered as in their
  Definitions 2.11 and 2.12; its hypothesis `m ≥ 3` concerns only the clause on standardness at
  given heights, which is not used here).
  Route: deform each Morse function, without local extrema, to an ordered one by Milnor's
  rearrangement (*h-cobordism*, §4), which keeps the indices, then join the two by Gay and Kirby's
  ordered indefinite generic homotopy.
- **Connected level sets.** If W is connected, `m ≥ 3`, and V₀, V₁ are nonempty (an absolute
  triad), any two excellent triad functions whose level sets are all connected are joined by a
  generic path along which every function has connected level sets (Gay and Kirby, *Indefinite
  Morse 2-functions*, Theorem 1.4, the case of maps to `[0, 1]`). Connected level sets exclude
  local extrema: for `m ≥ 2` a small sphere around a local minimum or maximum is a whole component
  of the nearby levels, and the level also meets the frontier of the part containing V₀; so these
  functions are indefinite in Gay and Kirby's sense (Definition 2.11). A generic path of §2.5
  between two such functions need not keep the level sets connected. Route, Gay and Kirby's for
  this case: deform each function, keeping its level sets connected, to an ordered one, whose
  critical values increase with the index (Lemma 4.10, Definition 2.12), then join the two ordered
  functions by an ordered indefinite generic homotopy (Theorem 4.5), whose level sets are connected
  because V₀ and V₁, the levels `0` and `1`, are connected and `m ≥ 3` (Lemma 2.13 and the remark
  before Theorem 4.5).

*Needs:* §§2.5, 3.2a, 3.3, 3.4; GeometricTopology §1.3; Milnor, *h-cobordism*, §4; Gay and Kirby,
Definitions 2.11 and 2.12, Lemmas 2.13 and 4.10 and Theorems 1.4 and 4.5.

**Checks.**
- On `S²` relative to the empty set, the decomposition from the height (one 0-handle, one
  2-handle) and the one from the height of a bent sphere with two maxima and a saddle (one 0-handle,
  one 1-handle, two 2-handles) are related by one cancellation of a 1-handle against a 2-handle.
- In the indefinite form the hypothesis `V₀ ≠ ∅` is what makes the statement non-empty: if
  `V₀ = ∅`, every decomposition of a nonempty W has a handle of index `0`, so no decomposition
  meets the premise and the statement holds vacuously.

## Layer 4: level-preserving diffeomorphisms and twists of the three-ball

### 4.1 Level-preserving diffeomorphisms of products

For a closed manifold Σ, `W = Σ × [0, 1]`, U a neighbourhood of `Σ × {0, 1}` and f₀ the height,
prove that the diffeomorphisms of W equal to the identity on U and preserving the height are
exactly the maps `(x, z) ↦ (ψ_z(x), z)` for smooth families `ψ : ℝ → Diff(Σ)` equal to the identity
near `(−∞, 0]` and `[1, ∞)` restricted to `[0, 1]`, and that isotopies of such maps through such
maps are smooth two-parameter families of the `ψ`.

*Needs:* GeometricTopology §3.2 (smooth families `Diffeomorph.ofSmoothFamily`).

**Checks.**
- For `Σ = S¹` and `ψ_z` the rotation by `2πρ(z)`, ρ as in §1.1, the map is the Dehn twist of the
  annulus, level-preserving and the identity near the boundary.

### 4.2 Rotation twists and the three-ball

Identify `S² × [1/2, 1]` with the shell `1/2 ≤ |x| ≤ 1` in `D³` by `(x, z) ↦ z·x`. Prove:

- **Twists extend and die.** For a smooth loop `γ : ℝ → SO(3)`, equal to the identity near
  `(−∞, 1/2]` and `[1, ∞)`, the twist `x ↦ γ(|x|)·x` of `D³` is joined to the identity in
  `TauCeti.DiscDiff 3` through diffeomorphisms equal to the identity near `∂D³`. Route: the
  isotopy `x ↦ γ(ρ_s(|x|))·x`, `s ∈ [0, 1]`, with `ρ_s(r)` jointly smooth in `(s, r)`, a smoothing
  of `max(r, s)` that is nondecreasing in r, with `ρ_s(r) ≥ r`, `ρ_s(1) = 1`, `ρ_0(r) = r` and
  `ρ_1 ≡ 1`. Since γ is the identity near `[1, ∞)` and `ρ_s(r) ≥ r`, each map is the identity near
  `∂D³`; since γ is the identity near `(−∞, 1/2]`, for s near 0 the map is the identity near the
  centre, and for s bounded away from 0 it is the linear map `γ(ρ_s(0))` near the centre; so every
  map is smooth at the centre.
- **Smale for loops, smoothly.** Every smooth loop `ψ : ℝ → Diff⁺(S²)`, equal to the identity near
  the ends, is homotopic, through a jointly smooth two-parameter family equal to the identity near
  the ends, to a smooth loop in `SO(3)`. Route: GeometricTopology §3.4's Smale theorem
  (`Diff⁺(S²)` deformation retracts onto `SO(3)`) gives a continuous homotopy; smooth it by
  mollifying the `ℝ³`-valued maps in the parameters and renormalizing radially onto `S²`, which
  stays among diffeomorphisms for `C¹`-small changes (Hirsch, Chapter 2, openness of
  diffeomorphisms of a compact manifold), and restore the ends with a cutoff in the parameters.
- **Corollary.** Every diffeomorphism of `D³` that is the identity near `∂D³` and near the centre
  and preserves `|x|` on the shell is joined to the identity in `TauCeti.DiscDiff 3`.

*Needs:* §4.1; GeometricTopology §3.4 (Smale's theorem for `Diff(S²)`), §3.2; Tau Ceti
`TauCeti.DiscDiff`, `TauCeti.Diffeotopy`.

**Checks.**
- The loop γ generating `π₁(SO(3)) = ℤ/2` gives a twist of `S² × [0, 1]` that is not isotopic to
  the identity relative to the boundary of `S² × [0, 1]`, while its extension to `D³` is, by the
  isotopy above: the linear core is what makes the difference.
- With a loop in `Diff⁺(S²)` that is not linear, the coning isotopy above is not smooth at the
  centre; the passage to `SO(3)` is needed.

## Layer 5: the function lemma and Cerf's theorem

### 5.1 The function lemma

**Function lemma** (`exists_path_height`). On `S² × ℝ` (`SphereTimesLine`), a smooth function ℓ without critical
points, equal to the height `(x, z) ↦ z` outside `S² × [0, 1]`, is joined to the height by a path
of such functions, all equal to the height outside `S² × [0, 1]`. Equivalently, by §2.6, ℓ is the
height composed with a diffeomorphism isotopic to the identity relative to the complement of
`S² × [0, 1]`. This is the form in which Cerf proves `Γ₄ = 0` (Cerf,
*Sur les difféomorphismes de la sphère de dimension trois (Γ₄ = 0)*); the route below follows
Laudenbach's proof of the pair form (Laudenbach, *About the diffeomorphisms of the 3-sphere and a
famous theorem of Cerf (Γ₄ = 0)*, arXiv:2306.12837v1, statement (A′), numbering of that version),
which treats the pair `(f, ℓ) = (height, ℓ)` through the contact locus of ℓ with the levels of f.

- **Contact locus.** The contact locus `C(f, ℓ)` is the set of points where `dℓ` and `df` are
  parallel, the critical points of the restrictions `ℓ_z = ℓ|S² × {z}`, that is §2.4's critical
  locus of the path `z ↦ ℓ_z` of functions on `S²`. It splits into `C₊` and `C₋` by the sign of
  `∂ℓ/∂z`, which is nonzero there since `dℓ ≠ 0`.
- **Moser step** (Laudenbach, §1.2 and Lemma 1.3). If `C₋ = ∅`, the straight segment
  `(1 − s)·height + s·ℓ` has no critical points: at a point where `dℓ = c·dz` with `c > 0` the
  segment's derivative is `((1 − s) + s c) dz ≠ 0`, and elsewhere `dz` and `dℓ` are independent.
  So the lemma reduces to joining ℓ, through functions without critical points, to one with no
  negative contacts.
- **Boundary normalization** (Laudenbach, §1.4, assumption (1.1)). Tilt the levels near the
  boundary so that near `S² × {0, 1}` the restriction of f to each ℓ-level has exactly one maximum
  and one minimum, both positive contacts.
- **Genericity** (Laudenbach, §2, Lemma 2.3 and the normal form (2.3)). After a perturbation of ℓ
  that keeps `dℓ ≠ 0` (an open condition), the path `z ↦ ℓ_z` is generic in the sense of §2.4 and
  satisfies the excellence conditions (E1)–(E3); near an inflection (birth–death) contact,
  `f = z`, `ℓ = x³ ± y² + λ(z)x + μ(z)`, the family normal form of §2.2 with `m = 2`. Saddle
  contacts are classified as of type λ, Y or X (§1.5).
- **Elementary isotopies** (Laudenbach, §3). Cancellation of a simple loop of contacts by an
  isotopy supported near a ball (Definition 3.2, Proposition 3.3), using the contractibility of the
  diffeomorphisms of `D²` fixing a neighbourhood of `S¹` (Smale, consumed from GeometricTopology
  §3.4); the saddle-centre-saddle and min-saddle-min bypasses through the explicit unfolding of the
  cusp `x⁴` with fold discriminant `4λ³ + 27μ² = 0` (Definitions 3.4 and 3.7, Propositions 3.6 and
  3.8); isotopies along ascending saturated sets (Definitions 3.9–3.10, Lemma 3.11); and the
  elimination of all X-saddles in pairs (Lemma 3.13, Proposition 3.14).
- **Dehn modifications** (Laudenbach, §4). The Dehn modification along an annulus (Definitions
  4.1 and 4.3), its well-definedness up to isotopy and its compatibility with isotopy
  (Proposition 4.4), weak isotopy (Definition 4.5), and the pushing of all Y-saddles above all
  λ-saddles (Proposition 4.6).
- **Complexity induction** (Laudenbach, §5). With λ-saddles below `f = 1/2` and Y-saddles above,
  basins and co-basins (Definitions 5.2 and 5.3), the lower complexity `κ⁻ = (μ, ν)` in
  lexicographic order and its mirror `κ⁺` (§5.4), Lemmas 5.5 and 5.6, and the strict decrease of
  `κ⁻` by an isotopy in `{0 < f < 1/2}` while `μ > 0` (Proposition 5.7). When both complexities
  vanish there are no negative contacts and the Moser step concludes.
- **Pair form to function form.** With `ρ_s(x, z) = (x, r_s(z))` and
  `r_s(z) = (1 − s)z + s(z + 1)/3`, `s ∈ [0, 1]`, affine maps carrying `[0, 1]` into itself, the
  functions `r_s ∘ ℓ ∘ ρ_s⁻¹` join ℓ, through functions of the lemma, to one equal to the height
  outside `S² × [1/3, 2/3]`; so ℓ may be taken equal to the height near `S² × {0, 1}`.
  Laudenbach's conclusion is then an isotopy ψ
  with `ψ*dℓ = dz` relative to `S² × {0}`; Cerf's fibration theorems (Cerf, *Γ₄ = 0*, Appendice)
  and §2.6 make it relative to a neighbourhood of the boundary, and then `ℓ ∘ ψ_t` is the required
  path.

*Needs:* §§2.2, 2.4–2.6; GeometricTopology §3.4 (Smale's disc theorem), §3.3; Mathlib's
`HasStrictFDerivAt` and `iteratedFDeriv`; Laudenbach (arXiv:2306.12837), §§1–5.

**Checks.**
- `ℓ(x, z) = z + ε b(z) h(x)`, with h the height of `S²`, b supported in `(0, 1)` and ε small, has
  contacts only where `dh = 0` or `b = 0`, all positive: the segment to the height works directly.
- If ℓ has a negative contact q, `dℓ_q = −c·dz_q` with `c > 0`, the segment
  `(1 − s)·height + s·ℓ` has a critical point at q for `s = 1/(1 + c)`: the reduction to
  `C₋ = ∅` is necessary.

### 5.2 Reductions

Prove:

- **Boundary straightening.** Every element of `TauCeti.DiscDiff 3` is joined in
  `TauCeti.DiscDiff 3` to one equal to the identity on a neighbourhood of `∂D³`. Route: `g ∘ c` is
  a second collar of `∂D³` for a collar c; the uniqueness of collars as a diffeotopy relative to
  the boundary (GeometricTopology §1.1) gives `Φ` with `Φ₁ ∘ c = g ∘ c` near `∂D³`, and
  `Φ_t⁻¹ ∘ g` is the path.
- **Centre straightening.** An element equal to the identity near `∂D³` is joined, through such
  elements, to one also equal to the identity on a ball about the centre (GeometricTopology §3.3,
  the disc theorem with compact support; its derivative has positive determinant, the map being
  the identity near the boundary of the connected `D³`).
- **Shell.** For such an element g, `ℓ = |·| ∘ g` restricted to the shell `ε ≤ |x| ≤ 1` is, in
  the coordinates `S² × [ε, 1]`, a function without critical points equal to the height near the
  boundary. If ℓ is joined to the height by a path of such functions (§5.1), §2.6 gives a
  diffeotopy Ψ relative to a neighbourhood of the boundary with `ℓ ∘ Ψ₁ = height`, so `g ∘ Ψ₁`
  preserves `|x|`, and §4.2 joins it to the identity.
- **`π₀ Diff(D³, ∂) = 0`** (`pathConnectedSpace_discDiff_three`): the three steps, with §5.1.
  The last two give the stronger statement that a diffeomorphism of `D³` equal to the identity
  near `∂D³` is joined to the identity through such diffeomorphisms.
- **From the ball to the sphere.** Given `f ∈ Diff(S³)`, choose an orthogonal A with `A ∘ f`
  orientation-preserving (GeometricTopology §3.1, the degree); by homogeneity and the disc theorem
  (GeometricTopology §3.3) `A ∘ f` is isotopic to a diffeomorphism equal to the identity on a
  closed round cap B about the north pole. For a smaller concentric closed cap `B′` inside the
  interior of B, the complement of the interior of `B′` is a three-ball, identified with `D³`
  explicitly by stereographic projection from the north pole followed by a dilation, which carries
  the complementary cap to a round ball; the restriction to it is the identity on the shell
  between `∂B′` and `∂B`, a neighbourhood of its boundary, and is joined to the identity through
  such diffeomorphisms by the stronger statement above; these extend by the identity on `B′`.
  Hence `f` is joined to `A⁻¹`.

*Needs:* §§2.6, 4.2, 5.1; GeometricTopology §§1.1, 3.1, 3.3; Tau Ceti `TauCeti.DiscDiff`,
`TauCeti.Diffeotopy.toPath`, `TauCeti.SmoothEmbedding.exists_diffeotopy_eqOn_of_det_chartAt_mul_pos`.

**Checks.**
- The reflection `(x₀, x₁, x₂, x₃) ↦ (x₀, x₁, x₂, −x₃)` of `S³` has degree −1; the route takes
  `A` to be that reflection, and `A ∘ f` is the identity.

### 5.3 Cerf's theorem

Prove `TauCeti.CerfTheorem` (`cerfTheorem`): every diffeomorphism of `S³` is joined in the weak
Whitney topology to one induced by an orthogonal transformation (Cerf, *Γ₄ = 0*,
main theorem, as stated in the introduction of Laudenbach, arXiv:2306.12837v1),
from §5.2. With it, GeometricTopology §3.4's derived statements hold: `π₀ Diff⁺(S³) = 0`, that
`Diff(S³)` has two path components (Tau Ceti's
`TauCeti.cerfTheorem_iff_natCard_zerothHomotopy_eq_two`), and `Γ₄ = 0`, every diffeomorphism of
`S³` extending over `D⁴` (Cerf, *Γ₄ = 0*; Laudenbach, introduction). The stronger Smale conjecture `Diff(S³) ≃ O(4)`
(Hatcher, *A proof of the Smale conjecture*) is stated in GeometricTopology §3.4 and is not
proved here; this route does not use it.

*Needs:* §5.2; Tau Ceti `TauCeti.CerfTheorem`, `TauCeti.joined_orthogonalToDiffSphere_iff`,
`TauCeti.orthogonalToDiffSphere`.

**Checks.**
- The antipodal map of `S³` is `−I ∈ SO(4)`, joined to the identity; the reflection is not
  (`TauCeti.not_pathConnectedSpace_diff_sphere`), so `π₀ Diff(S³)` has exactly two elements.
- In dimension six the analogous statement fails, `π₀ Diff⁺(S⁶) ≅ Θ₇ ≅ ℤ/28`; the
  three-dimensionality enters through the function lemma, whose level sets are surfaces.

## Layer 6: handles of index three and four in dimension four

### 6.1 Four-handles

Prove: for a compact smooth 4-manifold X, a boundary component `Y ⊆ ∂X` and diffeomorphisms
`h, h′ : S³ ≃ Y`, the manifolds `X ∪_h D⁴` and `X ∪_(h′) D⁴` (GeometricTopology §1.3) are
diffeomorphic by a diffeomorphism equal to the identity on X outside a collar of Y. Route:
`h′⁻¹ ∘ h` extends over `D⁴` (`Γ₄ = 0` for diffeomorphisms of either degree, GeometricTopology
§3.4 from §5.3), and gluing is natural for diffeomorphisms of pairs (GeometricTopology §1.3).
Consequently the 4-handles of a handle decomposition of a closed 4-manifold are determined by the
handles of lower index: two closed 4-manifolds with diffeomorphic unions of handles of index at
most three, by a diffeomorphism of those unions, are diffeomorphic.

*Needs:* §5.3; GeometricTopology §1.3, §3.4.

**Checks.**
- In dimension seven the analogue fails: gluing two copies of `D⁷` by a diffeomorphism of `S⁶`
  of nonzero class in `Γ₇ ≅ ℤ/28` gives a homotopy sphere not diffeomorphic to `S⁷`.

### 6.2 Diffeomorphisms of `#ₖ(S¹ × S²)` and three-handles

Let `M_k = #ₖ(S¹ × S²)` (GeometricTopology §1.4, with `M₀ = S³`) and `H_k = ♮ₖ(S¹ × D³)` the
boundary connected sum, with `∂H_k = M_k`. Prove:

- **Twists.** For an embedded sphere `S ⊂ M_k` with a product neighbourhood `S × [0, 1]`, the
  sphere twist along S is the twist of §4.2 on that neighbourhood. A sphere twist along
  `{pt} × S²` in one summand extends over `H_k`, as `(θ, y) ↦ (θ, γ(θ)·y)` on `S¹ × D³` for the
  loop γ of `SO(3)`.
- **Nielsen moves extend.** For a free basis of `π₁(M_k) = F_k` given by the cores of the
  summands, each elementary Nielsen automorphism (AutomorphismsOfFreeGroups §1.2) is induced by a
  diffeomorphism of `M_k` that extends over `H_k`: permutations of summands, reversal of one
  summand by `(θ, x) ↦ (θ̄, r(x))`, r a reflection of `S²`, and the slide of one summand's
  1-handle over another's.
- **Laudenbach's theorem.** An orientation-preserving diffeomorphism of `M_k` inducing the
  identity on `π₁` (up to inner automorphisms) is isotopic to a product of sphere twists (Laudenbach, *Sur les 2-sphères d'une
  variété de dimension 3*, Ann. of Math. 97 (1973); *Topologie de la dimension trois: homotopie et
  isotopie*, Astérisque 12 (1974), Chapter III, §4). Route, Laudenbach's: an essential sphere system of `M_k`
  (GeometricTopology §8.2's sphere systems and §8.1's sphere theorem) is homotopic to its image,
  homotopic sphere systems in `M_k` are isotopic, and after the isotopy the diffeomorphism
  preserves the system and the complementary punctured three-spheres, where it is a product of
  sphere twists by Cerf's theorem (§5.3) on each piece and §4.2.
- **Laudenbach–Poénaru theorem.** Every diffeomorphism of `M_k` extends to a diffeomorphism of
  `H_k` (Laudenbach and Poénaru, *A note on 4-dimensional handlebodies*, Bull. Soc. Math. France
  100 (1972), established in §2, the proof of Theorem A, with Lemmas 1–3, pp. 338–342). Route:
  an orientation-reversing diffeomorphism is first composed with the mirror
  `(θ, x) ↦ (θ, r(x))` in every summand, the summing discs centred on points fixed by it; the
  mirror reverses orientation, acts trivially on `π₁`, and extends as `(θ, y) ↦ (θ, r(y))` over
  each `S¹ × D³`. Then compose with extendable Nielsen moves (Nielsen's generation theorem,
  AutomorphismsOfFreeGroups §1.4), keeping orientation, to act trivially on `π₁`, and conclude by
  Laudenbach's theorem and the extension of sphere twists.
- **Three-handles.** Consequently, if a compact 4-manifold X has a boundary component
  diffeomorphic to `M_k`, all ways of closing it by k 3-handles and one 4-handle give
  diffeomorphic closed manifolds, by diffeomorphisms equal to the identity on X outside a collar;
  so a closed 4-manifold is determined by the union of its handles of index at most two (Laudenbach
  and Poénaru, Theorem A′; Gompf and Stipsicz).

*Needs:* §§4.2, 5.3, 6.1; GeometricTopology §§1.3, 1.4, 3.3, 8.1, 8.2; AutomorphismsOfFreeGroups
§§1.2, 1.4.

**Checks.**
- For `k = 0`, `M₀ = S³`, `H₀ = D⁴`, and the Laudenbach–Poénaru theorem is `Γ₄ = 0`; the
  reflection of `S³` acts trivially on `π₁` and is not isotopic to the identity
  (`TauCeti.joined_orthogonalToDiffSphere_iff`), so the orientation hypothesis of Laudenbach's
  theorem is needed.
- For `k = 1`, the mirror `(θ, x) ↦ (θ, r(x))` of `S¹ × S²` is the identity on `π₁ = ℤ` and
  reverses orientation, so it is not a product of sphere twists.
- For `k = 1`, the diffeomorphism `(θ, x) ↦ (θ, γ(θ)·x)` of `S¹ × S²` induces the identity on
  `π₁ = ℤ`, is not isotopic to the identity (Gluck, *The embedding of two-spheres in the
  four-sphere*), and extends over `S¹ × D³`.

### 6.3 Homotopic sphere systems of `#ₖ(S¹ × S²)` are isotopic

Let `M_k` be as in §6.2. Prove: if `(S_i)_{i ∈ I}` and `(S′_i)_{i ∈ I}` are systems of pairwise
disjoint embedded spheres of `M_k`, indexed by the same finite set, in each of which no member
bounds a ball and no two members are parallel (cobound an embedded `S² × [0, 1]`), and `S_i` is
homotopic to `S′_i` for every `i`, for some parametrizations, then one diffeotopy of `M_k` carries
`S_i` onto `S′_i` for every `i` (Laudenbach, *Topologie de la dimension trois: homotopie et
isotopie*, Astérisque 12 (1974), Théorème III.1.3, and for systems Lemme V.4.2). This is the step
of §6.2's route that homotopic sphere systems of `M_k` are isotopic. Route, Laudenbach's proof of
Théorème III.1.3 (Astérisque 12 only sketches, in §III.3.3, the case (H1) of its Proposition
III.3.1, and refers for the details to Laudenbach, *Sur les 2-sphères d'une variété de dimension
3*, Ann. of Math. 97 (1973)). Its standing hypothesis, that every compact contractible 3-dimensional
submanifold is a ball, holds in `M_k`: such a submanifold lifts homeomorphically to the universal
cover, which embeds in `S³` as a union of punctured 3-spheres glued along boundary spheres in the
pattern of a tree, and there its boundary, a sphere, bounds a ball on each side by Alexander's
theorem (GeometricTopology §8.1). A sphere that can be homotoped off a sphere `S` not bounding a
ball can then be isotoped off `S`, the circles of intersection being removed one at a time by
moves read off in the universal cover from the tree dual to the lifts of `S`; two disjoint
homotopic spheres neither of which bounds a ball are parallel; so homotopic spheres are isotopic.
For systems, place the members one at a time and continue in the complement of those already
placed, Lemme V.4.2 keeping the remaining homotopies in that complement.

*Needs:* GeometricTopology §§1.4, 3.3, 8.1, 8.2; Tau Ceti `TauCeti.UniversalCover`,
`TauCeti.UniversalCover.isCoveringMap`; Mathlib `IsCoveringMap.existsUnique_continuousMap_lifts`.

## Downstream consumers

FourManifolds §1.4 realizes handle slides and blow-ups on framed links without consuming this
roadmap; the handle-move theorem (§3.5) and Layer 6 are the general facts behind the completeness
of such moves for 2-handlebodies built from handle decompositions. The GeometricTopologyPartII roadmap consumes Cerf's theorem
`π₀ Diff⁺(S³) = 0` and `Γ₄ = 0` (§5.3) in its §8.3, to pass from isotopy classes of homeomorphisms
of Haken manifolds to diffeotopy classes. CombinatorialHeegaardFloer §5.5 builds the Cerf moves of
pointed Heegaard diagrams that its Reidemeister–Singer theorem needs; the handle-move theorem
(§3.5) is the general statement of which those moves are the three-dimensional case, and the
Heegaard-diagram moves stay there.
GeometricTopology §3.4's `Γ₄ = 0` and its comparison with the classical form become theorems once
§5.3 discharges `TauCeti.CerfTheorem`. GaugeQuiltFieldTheory §3.1 consumes the one-parameter
theorem on absolute triads (§§1.2, 2.3, 2.5) and the connected-level-set form (§3.5) for its
connected Cerf decompositions. HeegaardFloer §1.5 (M.5) consumes the one-parameter theorem on closed
manifolds, birth–death genericity (§2.5) and the family normal form (§2.2) for its Morse chain
changes at Cerf events. MorseNovikov §6.1 consumes the family normal form (§2.2), §2.5's
birth–death genericity on closed manifolds, for exact families `α_t = df_t`, and the chart step
of the route of §2.5's birth–death genericity (Tau Ceti's relative cubic-perturbation genericity
with its persistence), applied to the local exact potentials of a closed one-form.
SphereSystemsInThreeManifolds uses §4.2, §5.3 and §§6.2–6.3 (twists of product neighbourhoods,
Cerf's theorem, sphere twists, the realization of Nielsen moves and Laudenbach's theorem, and the
isotopy of homotopic sphere systems of `M_k`) in its Layers 4 and 5.

## Scope and ownership

This roadmap owns one-parameter Cerf theory on closed manifolds, absolute triads, relative triads
and cornered triads: the triad function spaces and paths, with openness and density of excellent
functions (Layer 1), the birth–death and crossing strata, the family normal form at a birth–death
point, relative jet transversality through order three and birth–death genericity, their
local defining functions, generic paths and the graphic, generic approximation and joining, the lifting of paths of
critical-point-free functions to isotopies and Cerf's isotopy lemma, with the flows on manifolds
with boundary that it uses (Layer 2), gradient-like fields on triads, the descending and
ascending discs of a gradient-like field and its attaching and belt spheres, with their embedding
and their dependence on the field, Morse–Smale data, generic paths of Morse data, the
event-by-event comparison of handle decompositions, the ordered handle decomposition of a Morse datum with its single moves
(reordering, creation and cancellation, handle slide), and the handle-move theorem with its
realization and indefinite forms and the connected-level-set form (Layer 3),
the level-preserving product and twist statements of Layer 4, the function lemma and the proof of `TauCeti.CerfTheorem` (Layer 5), and the uniqueness of
4-handles and 3-handles in dimension four, with Laudenbach's theorem and the Laudenbach–Poénaru
theorem (Layer 6).

It does not own: connected Cerf decompositions of decorated bordisms and their moves
(GaugeQuiltFieldTheory §3.1); continuation maps and the Morse chain changes at births, deaths and
handle slides (HeegaardFloer M.5); the local stable and unstable graphs at hyperbolic zeros (Tau
Ceti); the moves of pointed Heegaard diagrams and the Reidemeister–Singer theorem
(CombinatorialHeegaardFloer §5.5); the two-parameter nested-eye Cerf families of stable
pseudo-isotopy (FourManifolds); single Morse functions, Hessians, normal forms and handle attachment
(MorseTheory); collars, gluing, handle attachment, Morse functions on triads, isotopy extension,
the diffeomorphism-group topology, Smale's theorems for `S²` and `D²`, and the statements of
Cerf's theorem, `Γ₄ = 0` and the Smale conjecture (GeometricTopology); the stable and unstable
manifolds of hyperbolic zeros of general `C^k` vector fields, with their injectively immersed
parametrizations, and the λ-lemma (HeegaardFloer §1.0a, M.0a), Morse homology and continuation
maps (HeegaardFloer Lane M), none of which is used here; the framed-link Kirby moves (FourManifolds §1.4). GeometricTopology §3.4
assigns the proof of the Smale conjecture, by Hatcher's route, to "GeometricTopology, Part II";
the GeometricTopologyPartII roadmap lists Hatcher's proof as outside its scope, and
it is not a target here either. GeometricTopology §3.4 names Part II for Cerf's theorem as well,
and the proof here, by Cerf's route, discharges it without the Smale conjecture. Morse words of planar diagrams are DiagrammaticCoherence §1.5's.

Two-parameter Cerf theory (swallowtails, the pseudo-isotopy theorem in dimension at least six,
Hatcher–Wagoner's obstruction) and the completeness of Kirby calculus for surgery presentations of
three-manifolds (Kirby's theorem) are outside this roadmap; Kirby's theorem needs, besides §3.5
and Layer 6, the oriented bordism group in dimension four, which no layer here supplies.

## Exact supplier contracts

### From Mathlib

`ModelWithCorners`, `modelWithCornersEuclideanHalfSpace` (`𝓡∂ m`),
`modelWithCornersEuclideanQuadrant`, `ModelWithCorners.boundary`, `ModelWithCorners.interior`,
`ContMDiffMap` (`C^∞⟮I, M; J, N⟯`), `mvfderiv`, `extChartAt`, `fderiv`, `iteratedFDeriv`,
`LinearMap.ker`, `Module.finrank`, `ContDiffAt.implicitFunction`,
`SmoothPartitionOfUnity`, `Matrix.orthogonalGroup`, `Metric.sphere`, `Metric.closedBall`,
`Joined`, `PathConnectedSpace`, `ZerothHomotopy`, the product model `ModelWithCorners.prod` and the
manifold structure on `Set.Icc (0 : ℝ) 1`.
`IsCoveringMap.existsUnique_continuousMap_lifts` (a map from a simply connected, locally
path-connected space lifts uniquely through a covering map, §6.3).

### From Tau Ceti

`TauCeti.criticalPoints`, `TauCeti.IsMorse`, `TauCeti.IsMorseOn`,
`TauCeti.IsManifoldNondegenerateCriticalPoint`, `TauCeti.manifoldMorseIndex`,
`TauCeti.isOpen_setOf_isMorseOn`, `TauCeti.IsMorse.finite_criticalPoints_inter`,
`TauCeti.IsManifoldNondegenerateCriticalPoint.exists_contMDiffAt_criticalPoint_continuation`,
`ContMDiffMap.exists_isMorseOn_hasCompactSupport_sub_compl`,
`TauCeti.exists_parametric_morse_normal_form`, `TauCeti.exists_parametric_morse_chart`,
`TauCeti.IsAdaptedPseudoGradient`, `ContMDiffMap.manifoldWeakWhitneyTopology` (scoped
`TauCeti.ManifoldWeakWhitney`),
`ContMDiffMap.manifoldStrongWhitneyTopology_eq_manifoldWeakWhitneyTopology`, `TauCeti.Diff`,
`TauCeti.RelativeDiff`, `TauCeti.DiscDiff`, `TauCeti.Diffeotopy`, `TauCeti.Diffeotopy.toPath`,
`TauCeti.timeDependentFlowDiffeotopy`, `TauCeti.isCompleteVectorField_timeDependentSuspensionField`,
`TauCeti.SmoothEmbedding.exists_diffeotopy_eqOn_of_det_chartAt_mul_pos`,
`TauCeti.orthogonalToDiffSphere`, `TauCeti.joined_orthogonalToDiffSphere_iff`,
`TauCeti.not_pathConnectedSpace_diff_sphere`, `TauCeti.CerfTheorem`,
`TauCeti.cerfTheorem_iff_natCard_zerothHomotopy_eq_two`, `TauCeti.SmaleConjecture.cerfTheorem`,
`ContinuousLinearMap.exists_localStableGraph_of_contDiffAt`,
`ContinuousLinearMap.exists_localUnstableGraph_of_contDiffAt`,
`ContinuousLinearMap.exists_localStableGraph_contDiffAt_prod`,
`ContinuousLinearMap.exists_localUnstableGraph_contDiffAt_prod`,
`ContinuousLinearMap.exists_localStableGraph_tendstoUniformlyOn_fderiv`,
`ContinuousLinearMap.exists_localUnstableGraph_tendstoUniformlyOn_fderiv` (local stable and unstable
graphs at a zero of a vector field whose linearization has an exponential dichotomy, with smooth
and `C¹` dependence on the field, §3.2),
`ContinuousLinearMap.exists_projection_exponential_bounds_of_charpoly` (an operator on a
finite-dimensional real normed space whose characteristic polynomial has no root on the imaginary
axis has an exponential dichotomy, given by an idempotent commuting with it, §3.2),
`TauCeti.exists_birthDeathPotential_chart`,
`Function.Even.exists_contDiff_apply_sq_eq` (the family normal form at a birth–death point, §2.2),
`TauCeti.HasBirthDeathCriticalPointsOn`,
`TauCeti.exists_eqOn_zero_and_norm_lt_hasBirthDeathCriticalPointsOn_sub_mul_cubicPerturbation`,
`TauCeti.HasBirthDeathCriticalPointsOn.exists_pos_forall_hasBirthDeathCriticalPointsOn`,
`TauCeti.HasBirthDeathCriticalPointsOn.finite_setOf_fderiv_eq_zero_and_not_isNondegenerateCriticalPoint`,
`TauCeti.surjective_fderiv_fderiv_iff` (relative birth–death genericity in a chart, §2.5).
`TauCeti.UniversalCover` and `TauCeti.UniversalCover.isCoveringMap` (the universal cover, whose
projection is a covering map when the space is locally path-connected and semilocally simply
connected, §6.3).

### From TauCetiRoadmap.MorseTheory

§1.1 (model transport to a boundaryless vector-space model), §1.2 (critical Hessian and index),
§1.3 (normal forms, persistence and continuation of nondegenerate critical points), §2.2 (adapted
pseudo-gradients and their flows) and §2.3 (the contractible space of maximal negative-definite
subspaces of a Hessian).

### From TauCetiRoadmap.GeometricTopology

§1.1 (smooth collars, their uniqueness as a diffeotopy, the boundaryless interior), §1.3
(gluing, face gluing, handle attachment along isotopic
attaching maps), §1.3.1 (Morse functions on triads: existence, regular bands, the elementary
handle step), §1.4 (connected sum), §3.1 (the topology of `Diff`, `Diff⁺` and the degree), §3.2
(smooth families), §3.3 (isotopy extension, homogeneity, the disc theorem), §3.4 (Smale's theorems
for `S²` and `D²`, the statements `TauCeti.CerfTheorem`, `Γ₄ = 0` and the Smale conjecture), §8.1
(the sphere theorem and Alexander's theorem) and §8.2 (prime decomposition and sphere systems).

### From TauCetiRoadmap.DifferentialGeometry

Layer 3 (flows of time-dependent compactly supported vector fields on boundaryless manifolds),
§10.2 (Sard's theorem) and §5.5b (face structures, for cornered triads).

### From TauCetiRoadmap.ComplexKahlerGeometry

K5a (§5.4), the half-space Seeley extension, a step of its extension of smooth functions across a
smooth boundary: a function on the closed half-space that is smooth up to the boundary (Mathlib's
`ContDiffOn ℝ ∞` there) is the restriction of a smooth function on the whole space. §2.7 applies
it in collar coordinates to extend a vector field across the boundary; §2.2 applies it to the
function of `x²` in the smooth form of Whitney's theorem on even functions.

### From TauCetiRoadmap.AutomorphismsOfFreeGroups

§1.2 (elementary Nielsen automorphisms) and §1.4 (Nielsen's generation theorem), for §6.2.

## References

- J. Cerf, [*La stratification naturelle des espaces de fonctions différentiables réelles et le
  théorème de la pseudo-isotopie*](http://www.numdam.org/item/PMIHES_1970__39__5_0/), Publ. Math.
  IHÉS 39 (1970) 5–173: Chapter I, §3.1, properties 1° and 2°, p. 24, for §§2.3, 2.5 and 3.3, and
  property 3°, p. 24, for §2.7; Chapter I, §4.1, pp. 27–28 (stratification of embeddings by a
  codimension-`i` submanifold), and Chapter II, §§1–3 (crossing paths and descending discs), for
  §3.3.
- F. Laudenbach, [*A proof of Reidemeister–Singer's theorem by Cerf's
  methods*](https://arxiv.org/abs/1202.1130), Ann. Fac. Sci. Toulouse Math. (6) 23 (2014) 197–221:
  §1.2 and §2 (genericity of one-parameter paths of functions, via Thom transversality, for §§2.5
  and 3.3; the paragraph before Definition 2.3, the normal form of a path at a cubic critical
  point, for §2.2) and §1.5 (Genericity II, paths of functions with pseudo-gradients: isolated
  handle slides), for §3.3.
- J. Cerf, *Sur les difféomorphismes de la sphère de dimension trois (Γ₄ = 0)*, Lecture Notes in
  Math. 53, Springer (1968): the main theorem and `Γ₄ = 0` (§5.3), as restated by Laudenbach;
  Appendice (fibration theorems, §5.1), as cited by Laudenbach.
- F. Laudenbach, [*About the diffeomorphisms of the 3-sphere and a famous theorem of Cerf
  (Γ₄ = 0)*](https://arxiv.org/abs/2306.12837), arXiv:2306.12837v1 (2023), also published as a
  chapter, DOI 10.1007/978-3-031-81414-3_9 (2025): statement (A′), §§1–5, for §5.1; numbering
  refers to the arXiv version.
- F. Laudenbach, *Sur les 2-sphères d'une variété de dimension 3*, Ann. of Math. 97 (1973) 57–81;
  *Topologie de la dimension trois: homotopie et isotopie*, Astérisque 12 (1974), Chapter III, §4,
  for §6.2. Théorème III.1.3, Proposition III.3.1 with §III.3.3, and Lemme V.4.2 of the latter,
  and the former for the details of the case (H1) of that proposition, for §6.3.
- F. Laudenbach and V. Poénaru, [*A note on 4-dimensional
  handlebodies*](http://www.numdam.org/item/BSMF_1972__100__337_0/), Bull. Soc. Math. France 100
  (1972) 337–344: Theorems A and A′, and §2 (Lemmas 1–3 and the proof of Theorem A, pp. 338–342),
  for §6.2.
- J. Milnor, *Lectures on the h-cobordism theorem*, Princeton (1965): §3 (gradient-like vector
  fields; Conventions 8, §3.1), Theorem 3.13, p. 31 (elementary handle step, §3.2a), §4 and
  Theorem 4.1, p. 37 (rearrangement; §§3.2a and 3.5), §§4–5 (Morse–Smale modification, §3.2),
  Theorem 5.4, p. 48 (cancellation, §3.2a) and Theorem 7.6, pp. 92–97 (Basis Theorem, handle
  slides, §3.2a).
- D. Gay and R. Kirby, [*Indefinite Morse 2-functions; broken fibrations and
  generalizations*](https://arxiv.org/abs/1102.0750), Geom. Topol. 19 (2015) 2465–2534:
  Definitions 2.11 and 2.12 and Theorem 4.5, for §3.5's indefinite form; Theorem 1.4 (maps to
  `[0, 1]`), Lemmas 2.13 and 4.10 and the remark before Theorem 4.5, for §3.5's connected-level-set
  form; numbering refers to arXiv:1102.0750v5.
- H. Whitney, *Differentiable even functions*, Duke Math. J. 10 (1943) 159–160: the theorem that
  an even smooth function of x is a smooth function of `x²`, as cited by Tau Ceti's
  `Function.Even.exists_contDiff_apply_sq_eq`, for §2.2.
- R. Gompf and A. Stipsicz, *4-Manifolds and Kirby Calculus*, Graduate Studies in Math. 20, AMS
  (1999): §4.2 (Theorem 4.2.12) for §3.5, and the uniqueness of 3- and 4-handles for §6.2.
- A. Hatcher and J. Wagoner, *Pseudo-isotopies of compact manifolds*, Astérisque 6 (1973): the
  two-parameter theory named under Scope and ownership, not used by any layer.
- M. Hirsch, *Differential Topology*, Springer (1976): Chapter 2 (openness of diffeomorphisms of
  a compact manifold, for §4.2), Chapter 3 (transversality, for §§3.2–3.3).
- H. Gluck, *The embedding of two-spheres in the four-sphere*, Trans. Amer. Math. Soc. 104 (1962)
  308–333, for the twist of `S¹ × S²` in §6.2's Checks.
- S. Smale, *Diffeomorphisms of the 2-sphere*, Proc. Amer. Math. Soc. 10 (1959) 621–626: the
  theorem that the diffeomorphisms of `D²` fixing the boundary form a contractible space, consumed
  through GeometricTopology §3.4 (§5.1).
- A. Hatcher, *A proof of the Smale conjecture, Diff(S³) ≃ O(4)*, Ann. of Math. 117 (1983)
  553–607: the main theorem, `Diff(S³) ≃ O(4)`, named in §5.3 for the stronger statement only.
