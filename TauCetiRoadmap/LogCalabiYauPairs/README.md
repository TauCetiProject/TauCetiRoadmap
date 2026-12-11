# Roadmap: Log Calabi–Yau pairs

**Summary.** A log Calabi–Yau pair is a smooth projective variety `X` over a field with a reduced
normal crossing divisor `D` such that `K_X + D` is trivial; the interior `U = X ∖ D` then carries
a volume form with simple poles along `D`, unique up to a scalar. The roadmap builds the theory
of these pairs in every dimension (logarithmic forms along a normal crossing divisor that need
not be strict, discrepancies, the dual complex of the boundary, tropicalisation, toric models and
the birational description of cluster varieties) and then the theory of surfaces: pairs
`(Y, D)` with `D` a cycle of rational curves and pairs `(S, E)` with `E` a smooth curve of genus
one, with their lattices, periods, Torelli theorems and families. Fields are arbitrary unless a
statement says otherwise, and normal crossings are taken relative to the base field (étale
coordinates over it), which over a perfect field is the usual notion.

The headline theorems are these.

- If `(X, D)` and `(X′, D′)` are normal crossing pairs with `X` and `X′` proper and
  `X ∖ D ≅ X′ ∖ D′`, then the global logarithmic `p`-forms of the two pairs are the same subspace
  of the `p`-forms on the common interior, for every `p`.
- If two log Calabi–Yau pairs are crepant birational, the cones over their dual complexes are
  identified by a homeomorphism that is piecewise linear with integral slopes and bijective on
  integral points; in particular whether `dim X` branches of the boundary meet at some point
  (for `dim X ≥ 1`: whether the boundary has a zero-dimensional stratum) does not depend on the
  compactification.
- Over an algebraically closed field, every pair `(Y, D)` with `D` an anticanonical cycle on a
  rational surface becomes, after blowing up nodes of `D`, a blow-up of a toric surface at smooth
  points of its boundary; the lattice `D^⊥` of classes orthogonal to all components of `D` is
  then the kernel of an explicit map `ℤ^m → ℤ²`, with intersection form the negative of an
  explicit ordered form, and an isometry of Picard lattices of two such pairs is induced by an
  isomorphism of pairs exactly when it fixes the boundary classes, preserves a cone, matches the
  classes of the `(−2)`-curves off the boundary and commutes with the period homomorphisms
  `D^⊥ → 𝔾_m`; the same holds for an isometry that matches the boundary classes through a
  rotation or a reflection of the cycle, the period being inverted for a reflection.
- Over a locally noetherian base `T`, families of blow-ups of the plane at `r ≥ 1` distinct
  points of a smooth plane cubic, marked by their Picard lattice and containing a fixed family
  `E → T` of genus-one curves as the cubic, are classified without automorphisms by a section of
  `Pic³_{E/T}` and `r` fibrewise distinct sections of `E`.

The roadmap stands on SchemeAndStackFoundations (normal crossings, blow-ups, the surface
pairing, Riemann–Roch and the Hodge index theorem), on ComplexComparisonPartII and
CrystallineCohomology (logarithmic forms for strict normal crossings, which Layer 1 extends), on
ShimuraCompactifications and AnalyticToricGeometryPartII (toric schemes over an arbitrary field
and their invariant divisors), on ClusterAlgebras (torus mutation, realised birationally in
Layer 4) and on NeronModelsAndSemistableAbelianVarietiesPartII (rational surfaces and rational
elliptic surfaces).

Layers 1 to 4 are the theory in all dimensions: logarithmic forms; pairs and discrepancies; the
boundary complex and tropicalisation; blow-ups, toric pairs and cluster varieties. Layer 5
supplies the birational geometry of surfaces and classifies the boundary of a log Calabi–Yau
surface. Layers 6 to 8 treat cycle pairs, toric models, the orthogonal complement of the
boundary, periods and Torelli theorems, and all ten multiplicative types with a nef
anticanonical cycle of square zero. Layers 9 and 10 treat elliptic pairs and their
families. Layer 11 compares, over `ℂ`, the periods of the logarithmic 2-form with the
restriction periods.

## Conventions

- `k` is a field. A *variety* over `k` is a geometrically integral separated scheme of finite
  type over `k`; a *surface* is a variety of dimension two; a *curve on a surface* is an
  effective Cartier divisor, and an *integral curve* is one that is an integral scheme.
- *Normal crossings* are taken relative to `k`. A reduced effective Cartier divisor `D` on a
  smooth variety `X` has *normal crossings* if every point of `X` has an étale neighbourhood
  `X′ → X` with an étale `k`-morphism `(x_1, …, x_n) : X′ → 𝔸ⁿ_k` (*étale coordinates*) in
  which the inverse image of `D` is `V(x_1 ⋯ x_r)` for some `0 ≤ r ≤ n`; it has *strict* normal
  crossings if moreover every irreducible component of `D` is smooth over `k`. On an affine
  chart this is Tau Ceti's `TauCeti.SmoothPair.AlgebraicChart`, and the strict notion is the
  one AlgebraicModuliForArithmeticGeometry §9.10 calls SNC relative to `k`. The absolute notions
  `IsNormalCrossings` and `IsStrictNormalCrossings` of SchemeAndStackFoundations §4.17 ask only
  for regular intersections; §1.1 proves that the relative notion implies the absolute one and
  that the two agree over a perfect field. A normal crossing divisor may have a component that
  crosses itself: an irreducible nodal curve on a surface is normal crossings and not strict.
- A *normal crossing pair* `(X, D)` is a smooth variety `X` with a reduced effective Cartier
  divisor `D` that has normal crossings in this sense; `D = ∅` is allowed. Always `U = X ∖ D`,
  `j : U → X`, `n = dim X`, and `ν : D̃ → D` is the normalisation.
- Divisor classes are written additively; `L · M` is the intersection number of
  SchemeAndStackFoundations §5.9 on a smooth projective surface. `K_Y` is the class of `ω_Y`.
  A *`(−1)`-curve* is a curve `C ≅ ℙ¹_k` with `C² = −1`, a *`(−2)`-curve* a curve `C ≅ ℙ¹_k` with
  `C² = −2`.
- A cycle of rational curves has its components numbered cyclically, `D = D_1 + … + D_n`,
  indices modulo `n`, with `D_i` meeting `D_{i+1}`. An *orientation* is a labelling of the two
  points of the normalisation `D̃_i` of each component that lie over nodes as the *incoming*
  point `a_i` and the *outgoing* point `b_i`, such that every node is the image of `b_i` and
  `a_{i+1}` for exactly one `i`; this node is written `ν_i`. For `n ≥ 3` the numbering determines
  the orientation (`ν_i = D_i ∩ D_{i+1}`). For `n = 2` the two components meet in two nodes and
  the orientation is the choice of which of them is `ν_1`; for `n = 1` the points `a_1, b_1` are
  the two points over the node and the orientation is the choice of which is incoming.
- For an oriented cycle `D` over a field over which the nodes and their branches are rational,
  `Pic⁰(D)` is the group of line bundles of degree zero on every component, and it is identified
  with `k^×` by `λ(L) = ∏_i σ_{i+1}(a_{i+1}) / σ_i(b_i)`, where `σ_i` is a nowhere vanishing
  section of the pullback of `L` to `D̃_i` and the two values in the `i`-th factor lie in the
  fibre of `L` at the node `ν_i` (§6.1). The factors are indexed by the nodes with their two
  branch points, not by pairs of components: for `n = 1` the single factor compares the values
  of one section at the two points `a_1 ≠ b_1`. With a coordinate `z` on `D_i` that is `0` at
  the incoming and `∞` at the outgoing point, and `p, q` two `k`-rational points of the smooth
  part of `D_i`: `λ(𝒪_D(q − p)) = z(p)/z(q)`. (For closed points that are not rational the
  formula is the product of norms of §6.1.)
- The *period point* of a cycle pair is `φ_Y(L) = λ(L|_D)` on `D^⊥`: restriction, with no
  inverse.
- Write `e(U)` for the compactly supported ℓ-adic Euler characteristic of the geometric
  interior of a cycle pair, for `ℓ` invertible in `k`. It is `12 − D² − n` by §6.2.
- In a composite of blow-ups, `E_i` is the class of the *total* transform of the `i`-th
  exceptional curve on the final surface, so that `E_i · E_l = −δ_{il}` also when centres are
  infinitely near.
- A fan of a smooth complete toric surface has its primitive ray generators `u_1, …, u_n ∈ N`
  numbered counterclockwise for a fixed orientation `det` of `N ≅ ℤ²`, so that
  `det(u_j, u_{j+1}) = 1`; the boundary components `D̄_j` are numbered accordingly and this is
  the orientation of the boundary cycle.
- Integral lattices are those of IntegralLattices (`TauCeti.IntegralLattice`); a root lattice
  `Q(X_l)` has roots of square `2`, and a geometric lattice with roots of square `−2` is compared
  with it after reversing the sign of the form.
- Schemes are in universe zero, as in Mathlib's `AlgebraicGeometry.Scheme`.

## Layer 1: logarithmic forms along a normal crossing divisor

### 1.1 Normal crossing pairs and their branches

Define a normal crossing pair as in the Conventions. The strict case is imported:
AlgebraicModuliForArithmeticGeometry §9.10 states, for a reduced divisor with components
`D_1, …, D_r` on a smooth `k`-scheme, that the chart condition is equivalent to every
intersection `D_J = ⋂_{j ∈ J} D_j` being smooth over `k` of codimension `|J|` (or empty), that
it implies `IsStrictNormalCrossings` of SchemeAndStackFoundations §4.17, and that the two agree
over a perfect field. Prove, for a reduced effective Cartier divisor `D` on a smooth variety `X`
over `k`, the extension to crossings that need not be strict:

- `D` has normal crossings if and only if, after a surjective étale base change `X′ → X`, the
  inverse image of `D` is a strict normal crossing divisor in the sense of that section (a sum
  of divisors `D_1, …, D_r` all of whose intersections `D_J` are smooth over `k` of codimension
  `|J|` in `X′`, or empty). Route: the charts of the definition are étale local, and on `X′` the
  imported equivalence applies.
- Normal crossings are preserved by every extension of `k` and by étale base change on `X`, and
  imply `IsNormalCrossings` of SchemeAndStackFoundations §4.17. If `k` is perfect the converse
  holds (by the imported comparison on an étale cover).

For a normal crossing pair and `m ≥ 0` define the *scheme of ordered `m`-tuples of branches*
`D̃_m`: for `m ≥ 1` the complement, in the `m`-fold fibre product `D̃ ×_X … ×_X D̃`, of all
partial diagonals, and `D̃_0 = X` (the empty tuple), with `S_0` the trivial group. For a normal
crossing divisor in a complex manifold these are the normalised loci of `m`-fold
intersections of local branches, with their system of orientations, of Deligne, Théorie de
Hodge II, (3.1.4); the ordered étale model over an arbitrary field is the extension made
here. Prove:

- `D̃ → X` is finite and unramified, so each partial diagonal is open and closed in the fibre
  product and `D̃_m` is an open and closed subscheme of it.
- `D̃_m` is smooth over `k` of pure dimension `n − m`, and empty for `m > n`; `D̃_1 = D̃`.
- The symmetric group `S_m` acts freely on `D̃_m` by permuting the factors, and for `m ≥ 1`
  forgetting a factor is a finite unramified morphism `D̃_m → D̃_{m−1}` (for `m = 1` it is
  `D̃ → X`).
- For `m ≥ 0` the image `D̃_m′ ⊂ D̃_m` of the map `D̃_{m+1} → D̃_m` that forgets the *last* branch
  is a normal crossing divisor on `D̃_m` (the reduced inverse image of the deeper strata), and
  `D̃_{m+1}` is its normalisation; `D̃_0′ = D`. In étale coordinates, on the component
  `V(x_{a(1)}, …, x_{a(m)})` of `D̃_m` it is the divisor of the product of the `x_b` with
  `b ≤ r` not among the `a(i)`.
- The formation of `D̃_m` commutes with étale base change on `X` and with extension of `k`.
- If `D = D_1 + … + D_r` is strict, `D̃_m` is the disjoint union, over injective maps
  `a : {1, …, m} → {1, …, r}`, of the intersections `D_{a(1)} ∩ … ∩ D_{a(m)}`.

A *stratum* of `D` of codimension `m ≥ 1` is the image in `X` of a connected component of
`D̃_m`, minus the images of `D̃_{m+1}`; its closure is the image of the component.

**Checks.**
- For `D = V(xy) ⊂ 𝔸²`, `D̃_2` is two points (the two orderings of the two branches at the
  origin), exchanged by `S_2`. For the nodal cubic `V(y² − x²(x + 1))`, `char k ≠ 2`, `D̃` is
  `𝔸¹` and `D̃_2` is again two points exchanged by `S_2`: a definition by intersections of
  distinct irreducible components would give the empty scheme.
- For `D = ∅`, `D̃_0 = X` and `D̃_m` is empty for every `m ≥ 1`. The convention `D̃_0 = X` is
  what makes the zeroth graded piece of §1.3 equal to `Ω^•_X`: an empty `D̃_0` would give zero.
- Relative and absolute crossings differ over an imperfect field. For `k = 𝔽_p(a)` the divisor
  `V(x^p − a) ⊂ 𝔸¹_k` is a regular point cut out by a uniformiser, so it satisfies
  `IsStrictNormalCrossings`; it is not a normal crossing divisor here: its residue field
  `k(a^{1/p})` is not smooth over `k`, over `k(a^{1/p})` its equation becomes
  `(x − a^{1/p})^p`, which is not reduced, and `d(x^p − a) = 0`, so `d f/f` would be zero for
  its equation `f`. The divisor `V(x)` over the same field is a normal crossing divisor.

*Needs:* AlgebraicModuliForArithmeticGeometry §9.10 (strict normal crossings relative to `k`:
the chart, the equivalence with smooth intersections, the comparison with the absolute notion);
SchemeAndStackFoundations §4.17 (`IsNormalCrossings`, `IsStrictNormalCrossings`, for
the comparison); Tau Ceti `TauCeti.SmoothPair.AlgebraicChart`; Mathlib
`AlgebraicGeometry.Scheme`, `AlgebraicGeometry.Smooth`, fibre products, étale and unramified
morphisms.

### 1.2 Logarithmic forms

For a normal crossing pair define `Ω^p_X(log D) ⊆ j_*Ω^p_U` as the subsheaf of forms `η` such
that, for a local equation `f` of `D`, both `fη` and `f dη` are regular (Deligne, Proposition
(3.1.3) (i), where it is a characterisation; here it is the definition, which is visibly local
for the étale topology and uses no choice of components). Prove:

- **Strict crossings: comparison with the imported complex.** When `D` is strict,
  `Ω^•_X(log D)` is, as a subcomplex of `j_*Ω^•_U`, the complex `logDeRhamComplex X D` of
  AlgebraicModuliForArithmeticGeometry §9.10 (the logarithmic de Rham complex of
  CrystallineCohomology CR.5.1 for the divisorial log structure of `D`), whose degree-one term
  is free on `dx_1/x_1, …, dx_r/x_r, dx_{r+1}, …, dx_n` in a chart and whose degree `p` term is
  the `p`-th exterior power; the freeness, the exterior powers, the differential and the residue
  along a labelled component are that section's and are not proved again. What is proved here
  is the meromorphic characterisation: a section `η` of `j_*Ω^p_U` lies in the imported complex
  if and only if `fη` and `f dη` are regular. Route: write `ω = x_1 ⋯ x_r η`; the condition on
  `dη` says that `dx_i ∧ ω` is divisible by `x_i` for each `i ≤ r`, hence `ω` is `dx_i ∧ ω′`
  modulo `x_i`, which gives the claim outside the crossings; a section of a locally free sheaf
  on a normal scheme extends over a closed set of codimension two (SchemeAndStackFoundations
  §0.6). No hypothesis on the characteristic is used. Over `ℂ` the analytification is the
  complex of ComplexComparisonPartII C5.5.
- **Crossings that need not be strict.** In étale coordinates `x_1, …, x_n` in which
  `D = V(x_1 ⋯ x_r)`, `Ω¹_X(log D)` is free on `dx_1/x_1, …, dx_r/x_r, dx_{r+1}, …, dx_n`: the
  defining condition is étale local, so `Ω^p_X(log D)` is the étale descent of the complex of
  the strict case on an étale cover on which `D` becomes strict.
- `Ω^p_X(log D)` is locally free of rank `binom(n, p)` and equals `Λ^p Ω¹_X(log D)` (Deligne,
  (3.1.2), where this is the definition).
- `d` maps `Ω^p_X(log D)` to `Ω^{p+1}_X(log D)`, and the wedge product of logarithmic forms is
  logarithmic. On the small étale site of `X`, `Ω^•_X(log D)` is the smallest subcomplex of
  `j_*Ω^•_U` stable under products that contains `Ω^•_X` and `df/f` for every section `f` of
  `𝒪` over an étale `X′ → X` that is invertible over `U`; the Zariski sheaf `Ω^•_X(log D)` is
  the restriction of this étale sheaf (Deligne, Proposition (3.1.3) (ii), where the local
  branches are taken in the complex topology). The generation holds Zariski locally when `D` is
  strict, and not in general.
- For an étale morphism `g : X′ → X`, `g^*Ω^p_X(log D) = Ω^p_{X′}(log g^{-1}D)`.
- `Ω^n_X(log D) = ω_X(D)` inside `j_*ω_U`. For `D` strict and `k = ℂ` this is the line
  `logCanonical` of LogPluricanonicalForms §1.2.
- `Ω^p_X(log D)` is contained in `Ω^p_X(D)`, with equality for `p = n`, and
  `Ω^p_X(log ∅) = Ω^p_X`.

**Checks.**
- On `𝔸¹` with `D = {0}`: `dx/x` is logarithmic; `dx/x²` is not (`x · dx/x²` is not regular);
  the function `1/x` is not a logarithmic `0`-form although `x · (1/x)` is regular, because
  `x · d(1/x) = −dx/x` is not regular. A definition asking only that `fη` be regular gives
  `Ω^p_X(D)`, which is too large for `p < n`.
- On `𝔸²` with `D = V(xy)`: `Ω²(log D)` is free on `dx/x ∧ dy/y`, and
  `dx ∧ dy/(xy) = dx/x ∧ dy/y`, in agreement with `ω_X(D)`. On this strict chart the imported
  complex has the same two generators `dx/x, dy/y` in degree one, and its residue along `x = 0`
  sends `dx/x ∧ dy/y` to `dy/y`, the value of §1.3.
- For the nodal cubic `C ⊂ ℙ²`, `Ω²_{ℙ²}(log C) = ω_{ℙ²}(C) ≅ 𝒪`, although `C` is not strict.
- In characteristic `p`, `d(x^p)/x^p = 0`: the logarithmic differential is additive on
  products, and the freeness statement does not depend on the characteristic.
- Generation is étale local. At the node of an irreducible nodal cubic `C ⊂ ℙ²` the local ring
  is factorial and `C` has a prime local equation `f`, so the functions invertible off `C` in a
  Zariski neighbourhood are units times powers of `f`. In an étale chart `f = uxy`, and in the
  fibre of `Ω¹(log C)` at the node, with basis `dx/x, dy/y` modulo regular forms, `df/f` has
  coordinates `(1, 1)` and regular forms have `(0, 0)`: the Zariski-generated subcomplex does
  not contain `dx/x`, of coordinates `(1, 0)`.

*Needs:* §1.1; Tau Ceti `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.relativeDifferentials`; Mathlib
`KaehlerDifferential`; SchemeAndStackFoundations §0.6 (extension over codimension two), §4.17;
AlgebraicModuliForArithmeticGeometry §9.10 (`logDeRhamComplex` for strict crossings relative to
`k`) with CrystallineCohomology CR.5.1; for the comparisons, ComplexComparisonPartII C5.5,
LogPluricanonicalForms §1.2.

### 1.3 The weight filtration and residues

Define the *weight filtration* `W_m Ω^p_X(log D)`: the subsheaf generated, étale locally, by
products `α ∧ dt_1/t_1 ∧ … ∧ dt_l/t_l` with `α` regular, `l ≤ m` and `t_1, …, t_l` equations of
distinct local branches (Deligne, (3.1.5)). For `m ≥ 0` let `ν_m : D̃_m/S_m → X` be the natural
map and `ε_m` the rank-one local system on `D̃_m/S_m` given by the sign character of `S_m`; for
`m = 0` these are the identity of `X` and the trivial local system. Prove:

- `W_0 = Ω^p_X`, `W_p = Ω^p_X(log D)`, `W_m ∧ W_l ⊆ W_{m+l}` and `d W_m ⊆ W_m`.
- The *Poincaré residue* is an isomorphism of complexes
  `Gr^W_m Ω^•_X(log D) ≅ (ν_m)_*(Ω^{•−m}_{D̃_m/S_m} ⊗ ε_m)` for every `m ≥ 0`, sending
  `α ∧ dt_1/t_1 ∧ … ∧ dt_m/t_m` to the restriction of `α` to the intersection of the branches,
  with the orientation given by the order `1, …, m` (Deligne, (3.1.5.2)); for `m = 0` it is the
  identity of `W_0 = Ω^•_X`. Here `Ω^{•−m}` is the de Rham complex reindexed by `m` with its
  ordinary differential `d`, not the shifted complex with differential `(−1)^m d`: the residue
  takes the coefficient *before* the logarithmic factors, and with this order it commutes with
  `d` without a sign.
- In particular there is an exact sequence
  `0 → Ω^p_X → W_1 Ω^p_X(log D) → ν_*Ω^{p−1}_{D̃} → 0`.
- The *residue along the normalisation* is the map
  `Res : Ω^p_X(log D) → ν_*Ω^{p−1}_{D̃}(log D̃′)`, where `D̃′ ⊂ D̃` is the image of `D̃_2` (the
  inverse image of the singular locus of `D`), a normal crossing divisor on `D̃`. Its kernel is
  `Ω^p_X`; it commutes with `d` up to the sign `(−1)`; and for a branch `F` of `D` and a
  logarithmic form `dt/t ∧ β + γ` with `t` an equation of `F` and `β, γ` free of `dt/t`,
  `Res_F = β|_F`.

**Checks.**
- On `𝔸²`, `D = V(xy)`, `η = g · dx/x ∧ dy/y`: the residue along `x = 0` is `g(0, y) dy/y` and
  along `y = 0` it is `−g(x, 0) dx/x`. The two have opposite residues at the origin, so `Res` is
  not surjective onto the direct sum over the two branches: an exact sequence ending in
  `→ ν_*Ω^{p−1}_{D̃}(log D̃′) → 0` is false, and the statement above claims only the kernel.
- `Res(dx/x) = 1` on `{x = 0}`; with the convention `dt/t ∧ β ↦ β|_F` the residue of
  `dy/y ∧ dx/x` along `x = 0` is `−dy/y`.
- The two conventions differ by the sign `(−1)^{p−1}` on a logarithmic `p`-form: they agree
  for odd `p` and differ for even `p`, that is, when the residue has odd degree. For `η = y · dx/x` on `𝔸²` with
  `D = V(x)`: `dη = dy ∧ dx/x`, the coefficient-first residue of `dη` is `dy = d(y)`, the
  differential of the residue of `η`; the residue `Res` along the normalisation, which takes the
  logarithmic factor first, gives `−dy`.
- `D = ∅`, `m = 0`, `p = 0`: `Gr^W_0 Ω⁰_X = 𝒪_X`, the direct image of `𝒪` under `ν_0 = id`.

*Needs:* §1.1, §1.2.

### 1.4 Pullback, and independence of the compactification

Prove **pullback**: if `(X′, D′)` and `(X, D)` are normal crossing pairs and `f : X′ → X` is a
morphism with `f^{-1}(D) ⊆ D′` as sets, then `f^*` maps `Ω^p_X(log D)` into
`Ω^p_{X′}(log D′)`. The route: étale locally a branch equation `t` of `D` pulls back to a
function whose zero locus lies in `D′`, hence to a unit times a monomial in the branch
equations of `D′` (a regular local ring is factorial), so `f^*(dt/t)` is logarithmic.

Prove **independence of the compactification**: let `(X, D)` and `(X′, D′)` be normal crossing
pairs and `φ : X′ ∖ D′ → X ∖ D` an isomorphism. If `X` is proper then `φ^*` maps
`H⁰(X, Ω^p_X(log D))` into `H⁰(X′, Ω^p_{X′}(log D′))`, for every `p`. If `X` and `X′` are both
proper the two spaces are equal as subspaces of `H⁰(U, Ω^p_U)` (Hacking–Keel, Remark 2-2;
Deligne, Théorème (3.2.5) (ii), is the Hodge-theoretic statement over `ℂ`). The route, valid
over every field: since `X` is proper and `X′` is normal, `φ` extends to a morphism
`φ̄ : V′ → X` on an open `V′ ⊆ X′` whose complement has codimension at least two; the open
`φ̄^{-1}(U)` contains `U′`, and on it `φ^{-1} ∘ φ̄` agrees with the inclusion into `X′` on the
dense open `U′`, hence everywhere because `X′` is separated, so `φ̄^{-1}(D) = D′ ∩ V′`;
pullback gives a section over `V′`, and a section of the locally free sheaf
`Ω^p_{X′}(log D′)` extends over codimension two.

**Checks.**
- `U = 𝔾_m`: every compactification is `ℙ¹` with `D = {0, ∞}`, and
  `H⁰(Ω¹(log D)) = k · dz/z`, `H⁰(Ω⁰(log D)) = k`.
- Properness of `X` is needed: for `X = 𝔾_m` with `D = ∅` and `X′ = ℙ¹`, the form `z dz` is in
  `H⁰(X, Ω¹_X)` and is not logarithmic at `∞` (`z = 1/w` gives `−dw/w³`).
- The extension step: the functions regular on `𝔸²` minus the origin are the polynomials
  `k[x, y]` (depth two at the origin); on `𝔸¹` minus the origin `1/x` does not extend, so
  codimension two is needed.
- Two compactifications that are not isomorphic: `U = 𝔾_m²` in `ℙ²` and in `ℙ¹ × ℙ¹`; both
  give `H⁰(Ω¹(log D)) = k dx/x ⊕ k dy/y` and `H⁰(Ω²(log D)) = k dx/x ∧ dy/y` (§4.2).
- Forms with simple poles and no condition on `dη` are not independent of the compactification:
  for `U = 𝔾_m²`, `h⁰(Ω¹_X(D))` is `8` on `ℙ²` (from `0 → Ω¹(3) → 𝒪(2)³ → 𝒪(3) → 0`:
  `18 − 10`) and `6` on `ℙ¹ × ℙ¹` (`Ω¹(D) = 𝒪(0, 2) ⊕ 𝒪(2, 0)`), while
  `h⁰(Ω¹_X(log D)) = 2` on both.

*Needs:* §1.2; the valuative criterion (Mathlib `AlgebraicGeometry.IsProper.eq_valuativeCriterion`,
with the lifting lemmas of Tau Ceti `TauCeti/AlgebraicGeometry/ValuativeCriterion.lean`);
extension of sections of a locally free sheaf over codimension two on a normal scheme
(SchemeAndStackFoundations §0.6, the extension of reflexive sheaves across codimension two,
with Serre's criterion of §4.13).

### Examples

`(ℙ¹, {0, ∞})`; `(ℙ², triangle)`; `(ℙ², nodal cubic)`; `(ℙ², smooth cubic)`, where
`Ω²(log E) ≅ 𝒪` and the residue of a generator is a nowhere vanishing 1-form on `E`.

### Dependencies

SchemeAndStackFoundations §0.6, §4.13, §4.17; AlgebraicModuliForArithmeticGeometry §9.10;
CrystallineCohomology CR.5.1; ComplexComparisonPartII C5.5; LogPluricanonicalForms §1.2; Tau
Ceti differentials and the valuative criterion.

## Layer 2: pairs, discrepancies and log Calabi–Yau pairs

### 2.1 Log Calabi–Yau pairs with normal crossings

A *log Calabi–Yau pair* is a normal crossing pair `(X, D)` with `X` projective over `k` and
`ω_X(D) ≅ 𝒪_X` (Hacking–Keel, Definition 2-1, stated there over `ℂ`). A variety `U` is *log
Calabi–Yau* if it is the interior of a log Calabi–Yau pair. Prove:

- A normal crossing pair `(X, D)` with `X` projective is log Calabi–Yau if and only if
  `Ω^n_X(log D)` has a nowhere vanishing global section `Ω`; then
  `H⁰(X, Ω^n_X(log D)) = k · Ω` (`X` is proper and geometrically integral, so `H⁰(𝒪_X) = k`).
  `Ω` is the *volume form*. Projectivity is part of the definition and does not follow from the
  existence of `Ω`.
- `Ω` restricts to a nowhere vanishing `n`-form on `U`, with a pole of order exactly one along
  every component of `D`.
- If `(X′, D′)` is a normal crossing pair with `X′` proper and `X′ ∖ D′ ≅ U`, then `Ω` is a
  section of `Ω^n_{X′}(log D′)` (§1.4): it has at worst a simple pole along every boundary
  divisor of every proper normal crossing compactification, and the line `k · Ω ⊂ H⁰(U, ω_U)`
  depends only on `U`.
- Iterated residue (adjunction): for a connected component `c` of `D̃_m`, `m ≥ 1`, let
  `c′ = c ∩ D̃_m′` be the image in `c` of `D̃_{m+1}` under forgetting the last branch (§1.1), the
  reduced inverse image of the deeper strata. The iterated residue of `Ω` along the ordered
  branches of `c` is a nowhere vanishing section of `ω_c(c′) = Ω^{n−m}_c(log c′)`. So `(c, c′)`
  is a log Calabi–Yau pair whenever `c` is geometrically integral (`c` is smooth, and projective
  because it is finite over `X`). The statement is about the smooth scheme `c` of ordered
  branches, not about its image in `X`, the closure of a stratum, which may be singular.

**Checks.**
- `(ℙ^n, coordinate simplex)` with `Ω = dz_1/z_1 ∧ … ∧ dz_n/z_n`; `(ℙ², smooth cubic)`;
  `(ℙ², nodal cubic)`; a curve of genus one with `D = ∅`; `(ℙ¹, {0, ∞})`.
- `(ℙ¹, {0})` is not log Calabi–Yau (`deg ω(D) = −1`); `(ℙ¹, {0, 1, ∞})` is not (`+1`).
- `(𝔸¹, ∅)`: `dx` is a nowhere vanishing section of `Ω¹(log ∅)`, and
  `H⁰(Ω¹) = k[x] dx` is not one-dimensional; the pair is not log Calabi–Yau because `𝔸¹` is not
  projective. The complete toric varieties of §4.2 that are not projective are a second
  example.
- The nodal cubic `C ⊂ ℙ²`, `m = 1`: `c = D̃ ≅ ℙ¹`, `c′` is the two points over the node,
  `deg ω_c(c′) = −2 + 2 = 0`, and `(ℙ¹, two points)` is a log Calabi–Yau pair. The image of `c`
  is the cubic itself, which is singular and is not the variety of a normal crossing pair.
- `(ℙ², line + conic)` is log Calabi–Yau, and the compactification `(ℙ², line)` of a different
  interior is not: the definition is a property of the pair, and "log Calabi–Yau variety" quantifies
  over compactifications.
- In `(ℙ², triangle)` blow up a smooth point of `D` with exceptional curve `E`. With the
  reduced inverse image `D′ = π^*D` as boundary, `K + D′ = π^*(K + D) + E = E` is not trivial;
  with the strict transform `π^*D − E` it is (§4.1).

*Needs:* §1.2, §1.3, §1.4.

### 2.2 Divisorial valuations and discrepancies

Let `X` be a normal variety. A *divisor over `X`* is a prime divisor `E` on a normal variety `Y`
with a proper birational morphism `Y → X`; two such are identified when they define the same
valuation `ord_E` of `k(X)`; the *centre* `c_X(E)` is the closure of the image of `E`. Let `Δ`
be a Weil divisor with rational coefficients such that `K_X + Δ` is `ℚ`-Cartier: for some
`m ≥ 1` the reflexive sheaf `(ω_X^{⊗m}(mΔ))^{∨∨}` is invertible. Define the *discrepancy*
`a(E; X, Δ) = (1/m) · ord_E(s)`, where `s` is a local generator of that sheaf at the generic
point of `c_X(E)`, read as a rational section of `ω_Y^{⊗m}` (Kollár–Mori, Definition 2.25;
de Fernex–Kollár–Xu, Paragraph 6, over an algebraically closed field of characteristic zero,
in the equivalent form: the log pullback `Δ_Y` is the `ℚ`-divisor determined by the two
conditions `K_Y + Δ_Y ∼_ℚ f^*(K_X + Δ)` and `f_*Δ_Y = Δ` together, and the discrepancy is the
negative of the coefficient of `E` in `Δ_Y`; the linear equivalence alone does not determine
`Δ_Y`, Check below). Over a field
of characteristic zero this is the discrepancy of MultiplierIdealsOfPairsAndPointSeparation
§9.10a, the coefficient of `E` in `K_Y − f^*(K_X + Δ)`; the definition here makes no hypothesis
on the characteristic and uses no log resolution. Prove:

- Agreement: for `char k = 0`, `a(E; X, Δ)` equals the discrepancy of
  MultiplierIdealsOfPairsAndPointSeparation §9.10a.

- `a(E; X, Δ)` does not depend on `m`, on `s` or on `Y`: it depends only on `ord_E`.
- If `K_X + Δ ∼ 0` with `Ω` a rational `n`-form with divisor `−Δ`, then
  `a(E; X, Δ) = ord_E(Ω)`.
- Monotonicity: `a(E; X, Δ + Γ) = a(E; X, Δ) − ord_E(Γ)` for a `ℚ`-Cartier `Γ`.
- **Blow-up formula.** Let `Z ⊂ X` be an integral closed subscheme of codimension `c ≥ 2` with
  generic point `ξ`, assume that the local ring `𝒪_{X,ξ}` is regular, with maximal ideal `𝔪_ξ`,
  and let `E_Z` be the component of the exceptional divisor of the blow-up of `Z` that
  dominates `Z`. For `Δ = ∑ d_i D_i`,
  `a(E_Z; X, Δ) = c − 1 − ∑_i d_i · mult_ξ(D_i)`, where `mult_ξ(D_i)` is the `𝔪_ξ`-adic order of
  a local equation of `D_i` (zero if `D_i ∌ ξ`). In particular, if every `D_i` through `ξ` is
  regular at `ξ`, `a(E_Z; X, Δ) = c − 1 − ∑_{D_i ⊇ Z} d_i` (Kollár–Mori, Lemma 2.29, for smooth
  centres). Route: over a neighbourhood of `ξ` the blow-up of a regular scheme along a regular
  centre has `ω = π^*ω_X((c − 1)E_Z)`, and `ord_{E_Z}` is the `𝔪_ξ`-adic order. Neither `Z` nor
  the `D_i` need be smooth over `k`.
- **Zariski's lemma.** For a divisor `E` over a variety `X`, put `X_0 = X`, let `Z_i` be the
  centre of `E` on `X_i` and `X_{i+1}` the blow-up of `X_i` along `Z_i`. Then for some `i` the
  centre `Z_i` is a divisor, and `ord_E` is its valuation (Kollár–Mori, Lemma 2.45).

**Checks.**
- Blowing up a point of a smooth surface with `Δ = 0`: `a = 1` (`K_Y = π^*K_X + E`).
- Blowing up the origin of `𝔸²` with `Δ = V(xy)`: `a = 2 − 1 − 2 = −1`. With `Δ = V(x)`:
  `a = 0`. With `Δ = 2V(x)`: `a = −1`, and blowing up again the point where the strict
  transform meets the exceptional curve gives `2 − 1 − 2 − 1 = −2 < −1`.
- For `E` already a prime divisor on `X` not in the support of `Δ`, `a = 0`; for `E = D_i`,
  `a = −d_i`.
- The pushforward condition in the log pullback. For `Y = X = ℙ¹`, `f = id` and `Δ = 0`, both
  `Δ_Y = 0` and `Δ_Y = [0] − [∞]` satisfy `K_Y + Δ_Y ∼ f^*(K_X + Δ)`; only the first has
  `f_*Δ_Y = Δ`. The definition by a local generator gives `a([0]; ℙ¹, 0) = 0`, the negative of
  the coefficient of `[0]` in the first, not of the coefficient `1` in the second.

*Needs:* SchemeAndStackFoundations §2.20 (`ω_X`); Tau Ceti `TauCeti/AlgebraicGeometry/WeilDivisor`,
`TauCeti/AlgebraicGeometry/Blowup`; Mathlib `Valuation`; for the agreement,
MultiplierIdealsOfPairsAndPointSeparation §9.10a.

### 2.3 Log canonical pairs, their places and centres

A pair `(X, Δ)` as in §2.2 with `Δ` effective is *log canonical* if `a(E; X, Δ) ≥ −1` for every
divisor `E` over `X` (in characteristic zero, the lc pairs of
MultiplierIdealsOfPairsAndPointSeparation §9.10a); a *log canonical place* is an `E` with `a = −1`, and a *log canonical
centre* is the centre of one. It is *divisorial log terminal* if moreover no log canonical
centre lies in the complement of the largest open set on which `X` is smooth and `Δ` has strict
normal crossing support (de Fernex–Kollár–Xu, Paragraph 6; Kollár–Mori, Definitions 2.34 and
2.37). Prove:

- **The local estimate.** Let `R` be a regular local ring of dimension `c ≥ 1`, a local ring
  of a normal variety `X` at a point `ξ`, let `t_1, …, t_c` be a regular system of parameters
  and `Δ = V(t_1) + … + V(t_r)` near `ξ`, `0 ≤ r ≤ c`. Then every divisor `E` over `X` with
  centre the closure of `ξ` has `a(E; X, Δ) ≥ −1`, and if `a(E; X, Δ) = −1` then `r = c`.
  Route: induction along Zariski's sequence. If `c = 1`, `E` is the divisor `ξ` and
  `a = −r`. If `c ≥ 2`, blow up the closure of `ξ`, with exceptional divisor `E_1` and strict
  transform `Δ̃`; by the blow-up formula `K + Δ̃ + (r + 1 − c)E_1` is the pullback of `K + Δ`, so
  `a(E; X, Δ) = a(E; X_1, Δ̃ + E_1) + (c − r) · ord_E(E_1)`, with `ord_E(E_1) ≥ 1`. At the centre
  of `E` on `X_1` the local ring is regular and `Δ̃ + E_1` is again given by part of a regular
  system of parameters (in the chart `t_i = t_j t_i′` the parameters are `t_j` and the `t_i′`),
  so the induction applies to the first term. No smoothness over `k` of the centres is used,
  only regularity.
- A normal crossing pair `(X, D)` (with `D` reduced) is log canonical, and its log canonical
  centres are exactly the closures of its strata. Route: a divisor over `X` pulls back to
  divisors over an étale cover with the same discrepancy and centres of the same codimension,
  and étale locally `D = V(x_1 ⋯ x_r)` in étale coordinates. At the generic point `ξ` of the
  centre `Z` of a divisor `E`, the coordinates vanishing at `ξ` are part of a regular system
  of parameters of `𝒪_{X,ξ}`; the local estimate gives `a ≥ −1`, and `a = −1` only if the
  number of branches through `ξ` equals the codimension of `Z`, that is, `Z` is a component of
  an intersection of branches. Conversely let `Z` be the closure of a stratum of codimension
  `m`. If `m = 1`, `Z` is an irreducible component of `D`, a prime divisor on `X` itself, with
  `a(Z; X, D) = −1` (§2.2): no blow-up is involved, the blow-up of a Cartier divisor being an
  isomorphism with no exceptional divisor. If `m ≥ 2`, the local ring at the generic point `ξ`
  of `Z` is regular and exactly `m` branches pass through `ξ`, each regular there, so the
  blow-up formula of §2.2 gives the divisor `E_Z` dominating `Z` the discrepancy
  `m − 1 − m = −1`; only the generic point of `Z` is used, and `Z` may be singular.
- A strict normal crossing pair is divisorial log terminal. A normal crossing pair that is not
  strict need not be.

**Checks.**
- `(𝔸², V(xy))`: log canonical, with log canonical centres the two axes and the origin.
- Codimension one: on `(ℙ¹, {0, ∞})` the stratum closure `{0}` is a log canonical centre
  because the prime divisor `{0}` of `ℙ¹` has `ord_0(dz/z) = −1`. The blow-up of `{0}` is the
  identity of `ℙ¹` and has no exceptional divisor, so an argument through "the exceptional
  divisor of the blow-up of the stratum" produces no place here.
- `(𝔸², V(y² − x³))`, the cusp, is not log canonical: after the three blow-ups that resolve
  it, the last exceptional divisor has discrepancy `−2` (multiplicities `2, 3, 6` of the total
  transform against `1, 2, 4` of the canonical divisor: `4 − 6 = −2`).
- The nodal cubic in `ℙ²`: log canonical; the node is a log canonical centre and no
  neighbourhood of it has strict normal crossings, so the pair is not divisorial log terminal.
- A centre that is not smooth over `k`: for `k = 𝔽_p(a)`, `X = 𝔸²_k`, `D = V(x)` and
  `Z = V(x, y^p − a)`, a closed point with residue field `k(a^{1/p})`, the local ring at `Z` is
  regular with parameters `x, y^p − a`, one branch passes through `Z` and the exceptional
  divisor of the blow-up of `Z` has discrepancy `2 − 1 − 1 = 0`: `Z` is not a log canonical
  centre. No divisor through `Z` is transverse to `D` relative to `k` (`d(y^p − a) = 0`), so an
  argument that adds such a divisor is not available; the local estimate uses only regular
  parameters.

*Needs:* §1.1 (branches and strata), §2.2; SchemeAndStackFoundations §4.13 (regular local
rings), §4.17 (for the comparison with the absolute notion).

### 2.4 Log Calabi–Yau pairs in general, and crepant birational maps

A *log Calabi–Yau pair in the general sense* is a log canonical pair `(X, D)` with `X` a normal
projective variety, `D` a reduced Weil divisor, and a rational `n`-form `Ω` on `X` whose divisor
is `−D` (so `K_X + D ∼ 0`). Its two named classes are the normal crossing pairs of §2.1 and the
`ℚ`-factorial divisorial log terminal pairs (Hacking–Keel, footnote 1). Prove that a pair of
§2.1 is a log Calabi–Yau pair in the general sense (by §2.3), and that the class of
divisorial log terminal pairs does not contain all pairs of §2.1 (the nodal cubic).

A birational map `g : X_1 ⇢ X_2` between log Calabi–Yau pairs in the general sense is
*crepant* (*volume preserving*) if `g^*Ω_2 ∈ k^× · Ω_1`. Prove:

- `g` is crepant if and only if `a(E; X_1, D_1) = a(E; X_2, D_2)` for every divisorial
  valuation of the common function field (by `a = ord_E(Ω)`); this is the notion of
  Kollár–Xu, Definition 9, for these pairs.
- Crepant birational maps are closed under composition and inverse; an isomorphism of the
  interiors of two normal crossing log Calabi–Yau pairs is crepant (§2.1).
- Crepant birational pairs have the same log canonical places.

**Checks.**
- The standard Cremona map `(x, y) ↦ (1/x, 1/y)` of `(ℙ², triangle)` is crepant: it sends
  `dx/x ∧ dy/y` to itself.
- The blow-up of a point of `U` in `(ℙ², triangle)`, with the strict transform as boundary,
  is not a log Calabi–Yau pair (`K + D = E ≠ 0`): the exceptional curve has discrepancy `1`
  for the triangle, so no log Calabi–Yau boundary on the blow-up makes the blow-down crepant.
- The squaring map `z ↦ z²` on `𝔾_m` is not birational: it has degree two on function fields
  over every field, purely inseparable in characteristic two. The inversion `z ↦ 1/z` is
  crepant (`dz/z ↦ −dz/z`), which is why the definition allows a scalar.

*Needs:* §2.1, §2.2, §2.3.

### Examples

The discrepancies of the three blow-ups of the cusp; the log canonical places of
`(𝔸², V(xy))` are the monomial valuations with coprime weights (§3.2).

### Dependencies

Layer 1; SchemeAndStackFoundations §2.20, §4.17; MultiplierIdealsOfPairsAndPointSeparation
§9.10a; Tau Ceti blow-ups and Weil divisors.

## Layer 3: the boundary complex and tropicalisation

### 3.1 The complex of branches, the dual complex and its cone

Let `𝖨` be the category of finite sets and injections. For a normal crossing pair define the
*complex of branches* `B_D : 𝖨^op → FinSet`, `B_D(J) = π_0(D̃_J)`, where `D̃_J` is the scheme of
`J`-indexed tuples of pairwise distinct branches through a common point (`D̃_J ≅ D̃_m` for
`|J| = m`, `D̃_∅ = X`), with the maps induced by forgetting branches. Define

- the *dual complex* `𝒟(D)`: the coend of `J ↦ B_D(J) × Δ^J` over nonempty `J`, where `Δ^J` is
  the simplex with vertex set `J`;
- the *cone complex* `Σ(D)`: the coend of `J ↦ B_D(J) × ℝ_{≥0}^J` over all `J`, with its
  *integral points* `Σ(D)(ℤ)`, the coend of `J ↦ B_D(J) × ℕ^J`.

So `𝒟(D)` has one cell for each `S_J`-orbit of components of `D̃_J`, a simplex `Δ^J` modulo the
stabiliser of the component, and `Σ(D)` is the cone over `𝒟(D)` (the cone over the empty complex
is a point). Prove:

- Every point of `Σ(D)` is represented by a pair `(c, w)` with `c ∈ B_D(J)` and
  `w ∈ ℝ_{>0}^J`, unique up to the action of `S_J`; the *dimension* of `Σ(D)` is the largest
  `m` with `D̃_m ≠ ∅`, and `dim 𝒟(D) = dim Σ(D) − 1`.
- If `D` is strict with components `D_1, …, D_r` and every intersection
  `D_{i_1} ∩ … ∩ D_{i_m}` is connected, `𝒟(D)` is the simplicial complex on `{1, …, r}` whose
  simplices are the sets of components with nonempty intersection (Hacking–Keel, Definition
  3-8); for `D` strict without the connectedness condition it is the regular cell complex of
  de Fernex–Kollár–Xu, Definition 8.
- For `dim X ≤ 2` over an algebraically closed field the stabilisers are trivial and `𝒟(D)` is
  a graph, possibly with loops and multiple edges.
- `B_D`, hence `𝒟(D)` and `Σ(D)`, is functorial for étale morphisms and for extensions of `k`
  (a component may split).

**Checks.**
- The triangle in `ℙ²`: `𝒟` is the boundary of a triangle; `Σ` is `ℝ²` divided into three
  cones.
- The nodal cubic: one vertex and one loop, a circle. A cycle of two rational curves: two
  vertices joined by two edges, a circle. The simplicial complex on the set of components gives
  a point and a segment: wrong in both cases.
- `D` smooth and connected: a point. `D = ∅`: `𝒟 = ∅` and `Σ` is a point.
- A stabiliser occurs in dimension three: a surface in a threefold with a double curve along
  which the two branches are exchanged by monodromy gives a connected `D̃_2` on which `S_2` acts,
  and the cell is a segment folded at its midpoint.

*Needs:* §1.1; Mathlib coends or explicit quotients of finite disjoint unions of standard
simplices.

### 3.2 Monomial valuations and the log canonical places

For a nonempty finite set `J`, `c ∈ B_D(J)` and `w ∈ ℕ^J` with all `w_j > 0`, define the
*monomial valuation* `v_{c,w}` of
`k(X)`: at the generic point `ξ` of the component `c`, the completion of the strictly henselian
local ring of `X` at the image of `ξ` is a power series ring in the branch equations
`(t_j)_{j ∈ J}` singled out by `ξ`, over a field, and `v_{c,w}(∑ a_α t^α)` is the minimum of
`∑ w_j α_j` over the `α` with `a_α ≠ 0`. The empty set is excluded: for `J = ∅` the same
recipe gives the *trivial valuation* `v_0` (zero on every nonzero function, with value group
`{0}`), which is not a discrete valuation; it is attached to the vertex `0` of `Σ(D)` and is
named separately. Prove:

- `v_{c,w}` is a well-defined discrete valuation of `k(X)`, with centre the closure of the
  stratum of `c`; `v_{σc, σw} = v_{c,w}` for `σ ∈ S_J`; `v_{c, mw} = m · v_{c,w}`; and
  `v_{c,w}` with `|J| = 1`, `w = 1` is the order of vanishing along the component of `D`.
- Extending by faces (`w_j = 0` means forgetting the branch `j`), `(c, w) ↦ v_{c,w}` is a
  bijection from `Σ(D)(ℤ) ∖ {0}` to the set of valuations `m · v` with `v` a monomial valuation
  with coprime weights and `m ≥ 1`; each has value group `gcd(w_j) · ℤ ≠ 0`. The vertex
  corresponds to `v_0`, so that `Σ(D)(ℤ)` is in bijection with these valuations together with
  the trivial one.
- **Log canonical places.** For a normal crossing pair, the log canonical places are exactly
  the `v_{c,w}` with `w` primitive (`gcd(w_j) = 1`). Hence for a log Calabi–Yau pair with
  volume form `Ω`, the divisorial valuations `v` of `k(U)` with `v(Ω) < 0` are exactly these,
  each with `v(Ω) = −1`, and `Σ(D)(ℤ) ∖ {0}` is in bijection with the pairs `(v, m)` of such a
  valuation and a positive integer (Hacking–Keel, §3.4; Kollár–Mori, Lemmas 2.29 and 2.45).
  Route: by §2.3 every centre along Zariski's sequence is a stratum of the reduced inverse
  image; the blow-up of a stratum with branch equations `t_1, …, t_c` has charts
  `t_1 = t_1′, t_j = t_1′ t_j′`, a unimodular monomial substitution, so the last exceptional
  divisor is monomial with primitive weights. Conversely a primitive `w` is the ray of a
  subdivision of the cone `ℝ_{≥0}^J` into unimodular cones obtained by successive insertion of
  sums of two adjacent generators, each realised by a blow-up of a stratum.

**Checks.**
- `(𝔸², V(xy))`, weights `(1, 1)`: the exceptional curve of the blow-up of the origin,
  discrepancy `−1`. Weights `(2, 1)`, that is `v(x) = 2`, `v(y) = 1`: the exceptional curve
  of the second blow-up, at the point where the first exceptional curve meets the strict
  transform of `x = 0` (in the chart `x = x′y′`, `y = y′` the valuation has weights `(1, 1)`);
  its discrepancy is `2 − 1 − 2 = −1`. Weights `(2, 2)` give twice the first valuation: not a
  place.
- The empty branch set: for `J = ∅` the unique weight tuple satisfies "all `w_j > 0`"
  vacuously, the local ring is the function field and the minimum is `0` on every nonzero
  function. Its value group is `{0}`, while that of `v_{c,w}` for `J ≠ ∅` is `gcd(w_j) · ℤ`
  (`ℤ` for weights `(1, 1)`, `2ℤ` for `(2, 2)`): a definition admitting `J = ∅` would call the
  trivial valuation discrete.
- The exceptional divisor of the blow-up of a smooth point of `D = V(x) ⊂ 𝔸²` has `a = 0`:
  not a log canonical place, and not monomial at a stratum.
- For a torus `T = N ⊗ 𝔾_m` in a smooth complete toric variety, the places are the
  valuations `z^m ↦ ⟨m, v_0⟩` with `v_0 ∈ N` primitive (§4.2).

*Needs:* §2.2, §2.3, §3.1.

### 3.3 Blow-ups of strata subdivide

A *smooth stratum closure* is a connected closed subscheme `Z ⊂ X`, smooth over `k`, that is
the closure of a stratum and is, étale locally on `X`, the intersection of `m` branches of `D`.
It is integral, and it need not be a variety in the sense of the Conventions: it may be
connected over `k` and split into several components after an extension of `k`. Let
`π : X′ → X` be the blow-up of such a `Z` and `D′ = π^{-1}(D)_red`. A *subdivision map* of cone
complexes is a continuous bijection that maps each cone of the source by an injective
`ℤ`-linear map into a cone of the target and is bijective on integral points. Prove:

- `(X′, D′)` is a normal crossing pair with `X′ ∖ D′ = X ∖ D`, and `K_{X′} + D′ = π^*(K_X + D)`.
- The map `Σ(D′) → Σ(D)` that sends `(c′, w′)` to the point `(c, w)` with
  `v_{c,w} = v_{c′,w′}` is a subdivision map: it is the star subdivision of the cones of the
  components of `D̃_m` lying over `Z` at the ray `(1, …, 1)` (de Fernex–Kollár–Xu, Paragraph 9
  and Remark 10, for strict divisors).
- **Removing self-crossings.** For a connected component `c` of `D̃` let `s(c)` be the largest
  `s` such that some point of `D̃_s` has all its `s` branches in `c`; `D` is strict exactly when
  `s(c) = 1` for every `c`. If `s = s(c) ≥ 2`, the image `Z_c ⊂ X` of the part of `D̃_s` with
  all branches in `c` is a closed subscheme smooth over `k`, each connected component of which
  is a smooth stratum closure of codimension `s` (connected over `k`, not necessarily
  geometrically connected): in étale coordinates around a point at which
  `t` branches belong to `c`, it is empty if `t < s` and is `V(x_1, …, x_s)` if `t = s`. After
  blowing up `Z_c`, the strict transform of `c` has `s ≤ s(c) − 1` (the strict transforms of
  `s` branches through the centre have no common point), the new components are smooth, and
  `s` does not increase on the other components. Hence finitely many blow-ups of smooth
  stratum closures (induction on `∑_c (s(c) − 1)`) give a strict normal crossing pair
  `(X′, D′)` with `X′ ∖ D′ = X ∖ D`, the composite `Σ(D′) → Σ(D)` is a subdivision map, and
  `dim Σ(D′) = dim Σ(D)`. This is the form of `nc_to_snc` (SchemeAndStackFoundations §4.17)
  used here: it holds for crossings relative to `k` and names its centres.
- For a strict normal crossing pair, blowing up successively the strict transforms of the
  closures of the strata of dimension `0, 1, …, n − 2` gives a strict normal crossing pair in
  which every intersection of components is connected; its cone complex is the barycentric
  subdivision, a subcomplex of `ℝ_{≥0}^r` for `r` the number of components
  (de Fernex–Kollár–Xu, Remark 10).

**Checks.**
- Blowing up the origin for `V(xy) ⊂ 𝔸²` divides the quadrant by the ray `(1, 1)`.
- Blowing up the node of a nodal cubic turns the loop into a cycle of two edges, inserting the
  ray `(1, 1)`; here `s(c) = 2` for the single component `c = D̃` and `Z_c` is the node. The
  closure of the stratum of codimension one is the cubic itself, which is singular: the
  centres cannot be arbitrary closures of strata.
- A centre that splits. Over `ℝ` let `D = V(y² − (x² + 1)²(x + 2)) ⊂ 𝔸²`. Its normalisation
  is the affine line with coordinate `t = y/(x² + 1)`, `t² = x + 2`, which is connected. Over
  `ℂ` the points `(i, 0)` and `(−i, 0)` are ordinary nodes (there `x + 2` is a nonzero square
  and `x² + 1` has a simple zero), so `D` is a normal crossing divisor, `s(c) = 2` for its one
  component, and `Z_c` is the closed point `V(x² + 1, y) ≅ Spec ℂ` of `𝔸²_ℝ`: smooth over `ℝ`
  and connected, with two points after extension to `ℂ`, hence not geometrically integral. A
  definition of the centres as subvarieties would exclude it, and the removal of self-crossings
  needs it. Its blow-up has one exceptional prime divisor over `ℝ` and two over `ℂ`.
- Blowing up a smooth point of `D` is not a blow-up of a stratum when `n ≥ 2`; with the
  reduced inverse image it adds a vertex and an edge that are not in `Σ(D)`, in agreement with
  the discrepancy `0` of §3.2.

*Needs:* §1.1, §3.1, §3.2; SchemeAndStackFoundations §4.11 (blow-ups and strict transforms);
Tau Ceti `TauCeti/AlgebraicGeometry/Blowup/`.

### 3.4 Tropicalisation, and its independence of the compactification

For a log Calabi–Yau pair `(X, D)` with interior `U` define `U^trop(ℝ) = Σ(D)` and
`U^trop(ℤ) = Σ(D)(ℤ)` (Hacking–Keel, Definition 3-8, where a strict compactification is taken
first; by §3.3 that gives the same space). The pair has *maximal boundary* if `D̃_n ≠ ∅`, that
is `dim Σ(D) = n`: some point of `X` lies on `n = dim X` branches (Hacking–Keel,
Definition 2-3). For `n ≥ 1` this says that `D` has a zero-dimensional stratum. For `n = 0`
the pair is `(Spec k, ∅)`, `D̃_0 = X ≠ ∅`, and it has maximal boundary although `D` has no
stratum at all (strata have codimension at least one, §1.1). Prove:

**Theorem (independence).** Let `(X, D)` and `(X′, D′)` be log Calabi–Yau pairs and
`g : X ⇢ X′` a crepant birational map (for instance one induced by an isomorphism of
interiors). Then there is a unique positively homogeneous homeomorphism
`g^trop : Σ(D) → Σ(D′)` (homogeneous: `g^trop(c, tw) = t · g^trop(c, w)` for every real `t > 0`,
the scaling being that of the cone coordinates) with
`v_{g^trop(c, w)} = v_{c,w} ∘ g^*` on nonzero integral points and `g^trop(0) = 0` (the vertex
carries the trivial valuation, §3.2). Homogeneity is part of what is characterised: the values
on integral points fix a homogeneous map on every point with rational coordinates, and
continuity fixes it everywhere, whereas a homeomorphism is not determined by its values on
integral points alone (Check below). The map is bijective
on integral points, and piecewise linear with integral slopes: there are subdivisions of
`Σ(D)` and `Σ(D′)` into rational polyhedral cones on which `g^trop` and its inverse are
restrictions of `ℤ`-linear maps. Moreover `(g′ ∘ g)^trop = g′^trop ∘ g^trop`. Consequently
`dim Σ(D) = dim Σ(D′)`, and maximal boundary is a property of `U`, and of the crepant
birational class (Hacking–Keel, Definitions 2-3 and 3-8; de Fernex–Kollár–Xu, Proposition 11,
proves the piecewise linear homeomorphism of dual complexes for crepant birational divisorial
log terminal pairs in characteristic zero through weak factorisation).

The route uses no factorisation theorem. (o) By §3.3 one may assume `D` and `D′` strict with
all intersections of components connected, so that a point of `Σ(D′)` is determined by its
coordinates `(v(D′_j))_j`. (i) By §2.4 and §3.2 both integral point sets
are the set of pairs (log canonical place, multiplicity), which defines the bijection.
(ii) For a component `D′_j` of `D′` choose a very ample invertible sheaf `ℳ` on the projective
variety `X′` such that `ℳ(−D′_j)` is generated by its global sections, bases `(s_i)` of
`H⁰(ℳ(−D′_j)) ⊆ H⁰(ℳ)` and `(t_l)` of `H⁰(ℳ)`, and put `f_i = g^*(s_i/t_0)`,
`h_l = g^*(t_l/t_0)`, rational functions on `X`. A valuation `v` of the function field has a
centre on the proper variety `X′`; near it the `s_i` generate `ℳ(−D′_j)` and the `t_l` generate
`ℳ`, so `v(D′_j) = min_i v(f_i) − min_l v(h_l)`. (iii) For a nonzero rational function `f` on
`X` and a component `c ∈ B_D(J)`, write `f = a/b` with `a, b` in the local ring at the generic
point of the stratum of `c`; `w ↦ v_{c,w}(a)` is the minimum of finitely many linear forms
with coefficients in `ℕ` (the exponents of the monomials occurring in the expansion of `a`,
finitely many minimal ones by Dickson's lemma). So in the coordinates of a cone of `Σ(D′)`,
`w ↦ (v_{c,w}(D′_j))_j` is, in each coordinate, a combination with coefficients `±1` of such
minima (take a common denominator for the `f_i` and for the `h_l`): piecewise linear with
integral slopes on a finite rational subdivision. (iv) The maps for `g` and
`g^{-1}` are continuous, homogeneous and mutually inverse on integral points, hence on
rational points, hence everywhere.

For a torus `T = N ⊗ 𝔾_m`, prove `T^trop(ℤ) = N` and `T^trop(ℝ) = N_ℝ` (Hacking–Keel, Example
3-9), and that for a nonzero rational function `f` on `U`, `(c, w) ↦ v_{c,w}(f)` extends to a
piecewise linear function `f^trop` on `U^trop(ℝ)` with integral slopes.

**Checks.**
- `ℙ²` and `ℙ¹ × ℙ¹` as compactifications of `𝔾_m²`: both cone complexes are `ℝ²`, with three
  and four cones; the identification is the identity of `N_ℝ`, linear on the common
  subdivision with rays `(1,0), (0,1), (−1,0), (0,−1), (−1,−1)`.
- Dimension zero: `(Spec k, ∅)`, the toric pair of the torus of rank zero, has `Σ` a point of
  dimension `0 = n`, so it has maximal boundary, in agreement with §4.2; the test "`D` has a
  zero-dimensional stratum" would say that it has not.
- A log Calabi–Yau pair with `D = ∅` and `n ≥ 1` (an abelian variety, a K3 surface): `U^trop`
  is a point, of dimension `0 < n`: not maximal boundary.
  A smooth cubic in `ℙ²`: a ray, so not maximal boundary. The triangle and the nodal cubic:
  maximal boundary, `U^trop(ℝ)` homeomorphic to `ℝ²`.
- The Cremona map of `(ℙ², triangle)` has `g^trop = −1` on `N_ℝ`: linear, not the identity.
- Homogeneity is needed for uniqueness. For `(ℙ¹, {0, ∞})` and `g = id`, `Σ = ℝ` with integral
  points `ℤ`. The map `x ↦ x + sin(2πx)/(4π)` has derivative `1 + cos(2πx)/2 ≥ 1/2`, so it is an
  increasing homeomorphism of `ℝ`; it fixes every integer, hence satisfies the condition on
  integral points and at the vertex, and it sends `1/4` to `1/4 + 1/(4π)`. It is not homogeneous
  (it fixes `1` and moves `1/4`), and the identity is the only homogeneous candidate.
- The transition map is not linear in general: for the mutation of §4.5 it is
  `w ↦ w − min(0, ⟨m, w⟩) v`.

*Needs:* §2.1, §2.4, §3.1, §3.2, §3.3; very ample sheaves and generation by global sections on
a projective variety (Tau Ceti `TauCeti/AlgebraicGeometry/LineBundle/Ample.lean`); the
valuative criterion (Mathlib `AlgebraicGeometry.IsProper.eq_valuativeCriterion`).

### 3.5 Positivity

A log Calabi–Yau variety `U` is *positive* if it has a log Calabi–Yau compactification
`(X, D = ∑ D_i)` with `∑ a_i D_i` ample for some integers `a_i > 0` (Hacking–Keel, Definition
2-4). Prove that a positive `U` is affine (the complement of the support of an ample effective
divisor in a projective scheme).

**Checks.**
- `𝔾_m^n ⊂ ℙ^n` is positive. `ℙ² ∖ (smooth cubic)` is positive.
- A K3 surface (`D = ∅`) is not positive and not affine.
- The interior `U` of a cycle pair `(Y, D)` with `D` nef and `D² = 0` (Layer 8) is not
  positive. The inputs are these. Let `(X, D′)` be a log Calabi–Yau compactification of `U`
  and extend scalars to an algebraic closure. Then `H¹(𝒪_X) = H¹(𝒪_Y) = 0` (a birational
  invariant of smooth projective surfaces, by the common resolution of
  NeronModelsAndSemistableAbelianVarietiesPartII §4.0), the pair has maximal boundary (§3.4),
  so `D′` is connected and is a cycle of rational curves (§5.3, items 2 and 3), and the two
  cycle pairs have a common composite of corner blow-ups (§6.4). The boundary form of `D` is
  `−∑ (t_i − t_{i+1})²`, negative semidefinite (§8.1); a corner blow-up adds to the boundary
  lattice an orthogonal class of square `−1` (in the coordinates of total transforms), and a
  corner blow-down passes to a sublattice; so the boundary lattice of `D′` is negative
  semidefinite and no `∑ a_i D′_i` has positive square, while an ample class has.

*Needs:* §2.1; ampleness (Tau Ceti `TauCeti/AlgebraicGeometry/LineBundle/Ample.lean`).

### Examples

The dual complexes and cone complexes of `(ℙ^n, simplex)`, of the nodal cubic and of a cycle of
`n` rational curves on a surface (a circle with `n` vertices; `Σ` is homeomorphic to `ℝ²` with
`n` cones).

### Dependencies

Layers 1 and 2; SchemeAndStackFoundations §4.11; Tau Ceti blow-ups and ample line bundles.

## Layer 4: blow-ups, toric pairs and cluster varieties

### 4.1 Blow-ups of strata and non-toric blow-ups

Let `(X, D)` be a log Calabi–Yau pair. Prove:

- **Stratum blow-up.** For a smooth stratum closure `Z` of codimension `m ≥ 2` (§3.3), with
  `π : X′ → X` the blow-up, `E` the exceptional divisor and `D′ = π^{-1}(D)_red = π^*D − (m − 1)E`:
  `(X′, D′)` is a log Calabi–Yau pair with the same interior and `π^*Ω` as volume form;
  `Pic(X′) = π^*Pic(X) ⊕ ℤ[E]`, `K_{X′} = π^*K_X + (m − 1)E`; the cone complex is subdivided as
  in §3.3. Here `Z` is connected and smooth over `k`, so `E`, a projective bundle over `Z`, is a
  prime divisor: there is one exceptional generator for each connected component of the centre.
  After an extension `k′` of `k` over which `Z` splits into `e` components, the Picard group of
  `X′_{k′}` gains `e` summands. For `m = 1` the centre is a Cartier divisor, `π` is an
  isomorphism (Tau Ceti
  `Scheme.IdealSheafData.isIso_blowupToBase_iff`), and nothing changes: the Picard group gains
  no summand.
- **Non-toric blow-up.** Let `Z ⊂ X` be a smooth closed subvariety of codimension two such
  that étale locally on `X` there are coordinates with `D = V(x_1 ⋯ x_r)` and
  `Z = V(x_1, x_{r+1})`, `r < n` (so `Z` lies in one branch of `D` and is transverse to the
  others). With `π : X̃ → X` the blow-up, `E` the exceptional divisor and
  `D̃ = π^*D − E` the strict transform: `(X̃, D̃)` is a log Calabi–Yau pair
  (`K_{X̃} = π^*K_X + E`) with volume form `π^*Ω` (Hacking–Keel, Example 2-6);
  `Pic(X̃) = π^*Pic(X) ⊕ ℤ[E]`; the complex of branches does not change, `B_{D̃} ≅ B_D`; and the
  interior does change: `X̃ ∖ D̃` is the union of `U` and `E ∖ D̃`, an `𝔸¹`-bundle over `Z ∖ Z′`,
  where `Z′` is the trace on `Z` of the other branches.

**Checks.**
- `(ℙ², triangle)`, blow-up of a vertex: the triangle becomes a square,
  `K′ + D′ = π^*(K + D) = 0`, and the interior is still `𝔾_m²`.
- `(ℙ², triangle)`, blow-up of a point of one side that is not a vertex: `D̃` is again a
  triangle with self-intersections `(0, 1, 1)`, and the interior is `𝔾_m²` together with an
  affine line; its `ℓ`-adic Euler characteristic is `1`, not `0`.
- Blowing up a point of `U`: `K + D̃ = E`, not a log Calabi–Yau pair (the centre is in no
  branch).
- `(ℙ¹, {0, ∞})` and the stratum `{0}`, of codimension `m = 1`: the blow-up is the identity and
  the Picard rank stays `1`; the direct sum formula of the case `m ≥ 2` would give `2`. For a
  vertex of the triangle (`m = 2`) the rank goes from `1` to `2`.
- A centre that splits (§3.3): blowing up the closed point `V(x² + 1, y)` of a real surface
  adds one exceptional prime divisor, a projective line over `ℂ`, and one generator of the
  Picard group over `ℝ`; over `ℂ` the centre is two points and two generators are added.

*Needs:* §2.1, §3.3; SchemeAndStackFoundations §4.11; Tau Ceti
`Scheme.IdealSheafData.blowupToBase`, `Scheme.IdealSheafData.isEffectiveCartier_comap_blowupToBase`,
`Scheme.IdealSheafData.isIso_blowupToBase_iff`.

### 4.2 Toric pairs

Let `N` be a lattice, `M` its dual, `Φ` a complete regular fan in `N_ℝ`, and `X_Φ` its toric
variety over `k`: the scheme `X_{Φ,k}` of ShimuraCompactifications §0.16
(`TauCeti.Toric.Fan.finiteFanScheme` with coefficient ring `k`), glued from the charts
`Spec k[σ^∨ ∩ M]`, with torus `T = N ⊗ 𝔾_m`, and `D = X_Φ ∖ T` with its reduced structure, the
*toric boundary* (ShimuraCompactifications §0.18). It is smooth over `k` because `Φ` is regular,
proper because `Φ` is complete (§0.17 there), and geometrically integral with prime invariant
divisors by the finite-fan and ray-point declarations listed below. Tau Ceti's
`TauCeti.Toric.Fan.algebraicRealization` has complex coefficients (its charts are monoid
algebras over `ℂ`); it is the case `k = ℂ`, by `finiteFanScheme_complex` of
ShimuraCompactifications §0.16, and is not the carrier over a general field. Prove:

- `(X_Φ, D)` is a strict normal crossing pair; its components `D_ρ` are the closures of the
  codimension-one orbits, indexed by the rays, and `D_{ρ_1} ∩ … ∩ D_{ρ_m}` is nonempty exactly
  when the rays span a cone of `Φ`, and is then irreducible. Route, over every field: on the
  chart of a cone `σ` the regular coordinates of ShimuraCompactifications §0.10 identify the
  chart with `Spec k[x_1, …, x_r, y_1^{±1}, …, y_{n−r}^{±1}]`, the `x_i` indexed by the rays of
  `σ`; `D_ρ` meets the chart exactly when `ρ` is a ray of `σ`, where it is `V(x_ρ)`; and by
  §0.12 there the intersection of the components indexed by a set `J` of rays of `σ` is
  `V(x_j : j ∈ J)`, smooth, irreducible and nonempty. A point of `D_{ρ_1} ∩ … ∩ D_{ρ_m}` lies in
  some chart, so the `ρ_i` are rays of one regular cone and span a face of it; and the
  intersection is covered by its irreducible traces on the charts of the cones containing that
  face `τ`, each of which contains its trace on the chart of `τ` (the gluing along faces of
  §0.16), so it is irreducible.
- `m ⊗ 1 ↦ d(z^m)/z^m` is an isomorphism `M ⊗_ℤ 𝒪_X ≅ Ω¹_X(log D)`; hence
  `Ω^p_X(log D) ≅ Λ^p M ⊗ 𝒪_X` and `H⁰(X_Φ, Ω^p(log D)) = Λ^p M ⊗_ℤ k`
  (Hacking–Keel, §3.1).
- If `X_Φ` is projective, `(X_Φ, D)` is a log Calabi–Yau pair with maximal boundary and volume
  form `dz_1/z_1 ∧ … ∧ dz_n/z_n` for a basis of characters (Hacking–Keel, Example 2-5).
- The cone complex `Σ(D)` is `N_ℝ` with the fan `Φ`, its integral points are `N`, and the
  monomial valuation of a point `w ∈ N ∖ 0` is `z^m ↦ ⟨m, w⟩`; the dual complex is the link of
  the origin in `Φ`. In particular `T^trop(ℤ) = N` (Hacking–Keel, Example 3-9).
- The residue of `σ ∈ Λ^p M ⊗ k` along `D_ρ`, with primitive generator `v`, is the contraction
  `ι_v σ ∈ Λ^{p−1}(v^⊥) ⊗ k`, where `v^⊥ ⊂ M` is the character lattice of the open orbit of
  `D_ρ`.

**Checks.**
- `ℙ¹`: `H⁰(Ω¹(log{0, ∞})) = k · dz/z`, and the residues at `0` and `∞` are `1` and `−1`
  (`v = ±1`).
- In characteristic `p`, `d(z^{pm})/z^{pm} = 0`, and `pm ⊗ 1 = 0` in `M ⊗ 𝒪_X`: the map is well
  defined and is an isomorphism in every characteristic.
- A complete regular fan that is not projective gives a proper normal crossing pair with
  `ω(D) ≅ 𝒪` that is not a log Calabi–Yau pair in the sense of §2.1; the statements on forms
  and on the cone complex hold for it.
- The coefficient field matters for the carrier: for the ray `ℝ_{≥0}` and `k = 𝔽₂` the chart
  is `Spec 𝔽₂[t]`, of characteristic two, while the chart of the complex realisation is
  `Spec ℂ[t]`. On `ℙ¹` over `𝔽₂` the residues `1` and `−1` of `dz/z` coincide, and are still
  the pairings of `dz/z` with the two ray generators `±1`.
- `ℙ²`: three rays `(1, 0), (0, 1), (−1, −1)`, `Σ(D) = ℝ²`, three maximal cones: maximal
  boundary.
- Intersections over a field that is not `ℂ`: on the chart `Spec 𝔽₂[x, y]` of the first
  quadrant the two ray divisors meet in `Spec 𝔽₂[x, y]/(x, y) = Spec 𝔽₂`, the closed orbit of
  the two-dimensional cone. The opposite boundary divisors of the square fan (`ℙ¹ × ℙ¹`), of
  rays `(1, 0)` and `(−1, 0)`, lie in no common chart and are disjoint.
- The torus of rank zero (`N = 0`, the fan `{0}`): `X_Φ = Spec k`, `D = ∅`, and the pair has
  maximal boundary in the sense of §3.4 (`D̃_0 ≠ ∅`).

*Needs:* §1.2, §1.3, §3.1, §3.2; Tau Ceti `TauCeti.Toric.Fan`; ShimuraCompactifications §0.10
(regular coordinates on a chart), §0.12 (the ideals of intersections of boundary components),
§0.16 (the toric scheme over `k` and its gluing along faces), §0.17 (properness), §0.18 (the
boundary in regular charts); Tau Ceti `TauCeti.Toric.Fan.geometricallyIntegral_finiteFanSchemeToSpec`
and `TauCeti.Toric.Fan.rayGenericPoint`; AnalyticToricGeometryPartII §0.1 (the divisor of a
character); for `k = ℂ`, Tau Ceti
`TauCeti.Toric.Fan.algebraicRealization`.

### 4.3 Toric models

A *toric model* of a log Calabi–Yau variety `U` is a log Calabi–Yau compactification `(X, D)`
of `U` with a birational morphism `f : (X, D) → (X̄, D̄)` onto a projective toric pair that is a
composite of non-toric blow-ups (§4.1), each centred in the strict transform of the boundary
(Hacking–Keel, Definition 2-7). Prove:

- `f` restricts to an isomorphism `f^{-1}(T) → T`, so a toric model gives an open embedding
  `T ↪ U`; the complement of `T` in `U` is the union of the sets `E_i ∖ D` of §4.1.
- The strict transform of a toric divisor `D̄_ρ` maps isomorphically to `D̄_ρ` over its open
  orbit `T_ρ`, so it contains an open subset identified with `T_ρ`. In dimension two every
  centre is a point of such an open subset. In dimension at least three a centre need not meet
  it: a later centre may lie entirely over a deeper toric stratum (Check below), and no
  statement about a centre is drawn from its trace on `T_ρ` unless the centre is assumed to
  meet `T_ρ`.
- `B_D ≅ B_{D̄}`: `U^trop(ℝ) = N_ℝ` as a cone complex, and `U` has maximal boundary.

**Checks.**
- `(ℙ², L + C)` with `L` a line of class `h` and `C` a transverse conic of class `2h` meeting
  `L` in two `k`-rational points. Let
  `E_1, E_2` be the total exceptional classes of two corner blow-ups, the first at a
  `k`-rational point of
  `L ∩ C` and the second at the point where the first exceptional curve meets the strict
  transform of `C` (a `k`-rational point again). The boundary classes are `h − E_1`, `2h − E_1 − E_2`, `E_2`, `E_1 − E_2`,
  of squares `0, 2, −1, −2`. The class `τ = h − E_1 − E_2` has `τ² = −1` and meets them in
  `0, 0, 1, 0`; it is the class of an interior `(−1)`-curve (the strict transform of the
  tangent line to `C` at the first centre). Contracting it raises the square of `E_2` to `0`,
  and the squares `(0, 2, 0, −2)` are those of the boundary of `F_2` (Hacking–Keel,
  Example 2-9, over `ℂ`). `e(U) = 12 − 9 − 2 = 1` (§6.2), corresponding to one blow-up at a smooth boundary point.
  Rationality of the centre is used: over `ℝ`, the conic `X² + Y² = Z²` meets the line `Z = 0`
  transversally in one closed point of degree two, and the exceptional curve of its blow-up has
  square `−2` and the strict transform of the line square `1 − 2 = −1`, not `0` (the
  degree-two centre of §4.1).
- A toric pair is a toric model of its own torus, with no blow-up.
- A centre that misses the open orbit. In `(ℙ¹)³` with coordinates `x, y, z` and the toric
  boundary, blow up first `Z_1 = {x = 0, z = 1}`, with exceptional divisor `E_1`. The strict
  transform of `D_y = {y = 0}` is `D_y` blown up at the point `(x, z) = (0, 1)`, with
  exceptional curve `F = E_1 ∩ D̃_y ≅ ℙ¹`. In the chart `x = (z − 1)u` the boundary near `F` is
  `V(uy)` and `F = V(y, z − 1)`, so `F` lies in the single branch `y = 0` and is transverse to
  the other branch: it is an admissible second centre. Its image in `D_y` is the point
  `(0, 1)`, which lies in `D_x ∩ D_y`, outside the open orbit of `D_y`, so `F` does not meet
  the open subset `T_ρ` of `D̃_y`.

*Needs:* §4.1, §4.2.

### 4.4 Logarithmic 2-forms: the residue criterion and the centres of a cluster variety

Prove the **residue criterion** (Hacking–Keel, Lemma 3-4): let `(X, D)` be a normal crossing
pair, `Z ⊂ F` as in the non-toric blow-up of §4.1 with `F` the branch containing `Z`,
`π : X̃ → X` the blow-up, `D̃` the strict transform, and `σ ∈ H⁰(X, Ω²_X(log D))`. Then
`π^*σ ∈ H⁰(X̃, Ω²_{X̃}(log D̃))` if and only if the pullback to `Z` of `Res_F(σ)` vanishes as a
section of `Ω¹_Z(log Z′)`. The route: in coordinates `σ = dx_1/x_1 ∧ β + γ` with `γ` regular
along `F`; in both charts of the blow-up `π^*σ` has a simple pole along `E` with residue the
pullback of `β|_Z` under the smooth surjection `E → Z`, and no hypothesis on `k` is used.

For a locally free sheaf `ℰ` of even rank `n`, the *Pfaffian* is the map `Pf : Λ²ℰ → Λⁿℰ`,
`Pf(∑_{i<j} a_{ij} e_i ∧ e_j) = pf(a) · e_1 ∧ … ∧ e_n` in a local basis; a section `σ` of
`Λ²ℰ` is *nondegenerate* at a point if the alternating form it defines on the dual of the fibre
is nondegenerate, equivalently `Pf(σ)` does not vanish there, and `σ^{n/2} = (n/2)! · Pf(σ)`.

A log Calabi–Yau variety `U` of even dimension is a *cluster variety* if it has a toric model
and a 2-form `σ` on `U`, nondegenerate at every point of `U`, that is logarithmic on one, hence
by §1.4 on every, proper normal crossing compactification (Hacking–Keel, Definition 3-1, over
`ℂ`, where nondegeneracy is the same as `σ^{n/2}` being nowhere zero). Prove:

- `Pf(σ)` is a nonzero multiple of the volume form, and `σ^{n/2} = (n/2)! · Pf(σ)`; so
  `σ^{n/2}` is nowhere vanishing when `char k = 0` or `char k > n/2`, and is zero otherwise.
- For a toric model `f`, `σ = f^*σ̄` for a unique `σ̄ ∈ Λ²M ⊗ k`, and `σ̄` is a nondegenerate
  alternating form on `N ⊗ k`.
- **Centres.** Assume `char k = 0` and `k` algebraically closed. Let `Z` be a centre of the
  toric model, lying in the strict transform of `D̄_ρ` with primitive generator `v`, and assume
  that `Z` meets the open subset `T_ρ` of that strict transform (§4.3; automatic in dimension
  two). Then `σ̄(v, −) = ν · m` for a primitive `m ∈ v^⊥ ⊂ M` and `ν ∈ k^×`, and `Z ∩ T_ρ` is
  the hypersurface `{z^m = λ}` of the open orbit for some `λ ∈ k^×` (Hacking–Keel, §3.1 and
  §3.3). Route: `Z ∩ T_ρ` is then a nonempty open subset of `Z`, an irreducible hypersurface
  of `T_ρ`, near whose generic point the earlier blow-ups are isomorphisms on the strict
  transform of `D̄_ρ`; by the residue criterion the invariant 1-form `σ̄(v, −)`, nonzero because
  `σ̄` is nondegenerate and `v` is primitive, vanishes on it, and it is therefore a translate of
  a subtorus of codimension one. Nothing is claimed about a centre that does not meet `T_ρ`.
- Conversely, over any field, let `σ̄ ∈ Λ²M ⊗ k` be nondegenerate and let `f` be a composite of
  non-toric blow-ups of a projective toric pair such that every centre, lying in the strict
  transform of some `D̄_ρ`, meets `T_ρ`, and does so in a hypersurface `{z^m = λ}` with
  `σ̄(v, −) ∈ k^× · m`. Then `f^*σ̄` is
  logarithmic (residue criterion) and nondegenerate on the interior (`Pf(f^*σ̄)` is a nonzero
  multiple of the volume form), so `f` is a toric model of a cluster variety.

**Checks.**
- `X = 𝔸¹_x × 𝔾_m`, `D = V(x)`, `σ = dx/x ∧ dy/y`, `Z` the point `(0, λ)`:
  `Res_F σ = dy/y` restricts to zero on a point, and indeed in the chart `x = x′(y − λ)`,
  `π^*σ = dx′/x′ ∧ dy/y`, logarithmic along the strict transform `x′ = 0` and regular along
  `y = λ`.
- `X = 𝔸¹_x × 𝔾_m²`, `σ = dx/x ∧ dy_1/y_1 + dy_1/y_1 ∧ dy_2/y_2`, `Z = V(x, y_2 − 1)`:
  `Res_F σ = dy_1/y_1` does not vanish on `Z`, and `π^*σ` has a pole along `E`. With
  `Z = V(x, y_1 − 1)` it lifts.
- The hypothesis that a centre meets the open orbit is used. In dimension four, with
  `σ̄ = dlog x ∧ dlog z + dlog y ∧ dlog w` on `(ℙ¹)⁴`, the first centre `{x = 0, z = 1}` is of
  the stated form (`σ̄(v_x, −) = dlog z`), and `F = E_1 ∩ D̃_y` is an admissible second centre
  that does not meet the open orbit of `D_y`, as in §4.3. The residue of the pulled back form
  along `D̃_y` is `dlog w`, which does not vanish on `F` (a `ℙ¹`-bundle over the curve
  `{x = y = 0, z = 1}` with coordinate `w`), so the form does not lift over the blow-up of `F`;
  the description by a hypersurface `{z^m = λ}` of `T_ρ` has no meaning for `F`.
- Characteristic zero is needed for the description of the centres: in characteristic `p`,
  on `𝔾_m²` the form `dy_2/y_2` vanishes on the curve `y_2 = y_1^p + 1`, which is not a
  translate of a subtorus.
- Nondegeneracy is not the nonvanishing of a wedge power: on the split torus of dimension four
  in characteristic two, `σ = dlog x_1 ∧ dlog x_2 + dlog x_3 ∧ dlog x_4` has alternating matrix
  of determinant `1` and `Pf(σ) = dlog x_1 ∧ dlog x_2 ∧ dlog x_3 ∧ dlog x_4`, while
  `σ² = 2 Pf(σ) = 0`. The torus with this form is a cluster variety (the toric model with no
  blow-up); a definition by `σ^{n/2}` would exclude it.

*Needs:* §1.3, §1.4, §4.1, §4.2, §4.3.

### 4.5 Elementary transformations and mutation

Let `v ∈ N` and `m ∈ v^⊥ ⊂ M` be primitive and `c ∈ k^×`. Let `P` be the toric variety of the
fan `{0, ℝ_{≥0}v, ℝ_{≥0}(−v)}`, a `ℙ¹`-bundle over the torus `(N/ℤv) ⊗ 𝔾_m`, with boundary
`D_v + D_{−v}`; let `H ⊂ P` be the closure of `{1 + c z^m = 0}`, `Z = D_v ∩ H`,
`Z′ = D_{−v} ∩ H`. Prove (Hacking–Keel, §3.2):

- The blow-up `X` of `P` along `Z`, with the strict transform of the boundary, contains the
  strict transform `H′` of `H` as a `ℙ¹`-bundle over `Z` that can be contracted, and the
  contraction `X → P′` is the blow-up of a second copy `P′` of `P` along `Z′`.
- The induced birational map `μ : T ⇢ T′` of the two tori is
  `μ^*(z^{m′}) = z^{m′} (1 + c z^m)^{−⟨m′, v⟩}` for `m′ ∈ M` (Hacking–Keel, equation (3-7)), and
  the interior `U` of `X` is `T ∪ T′ ∪ W` with `W` closed of codimension two.
- After a translation of `T` that carries `c` to `1`, `μ` is the mutation of the torus
  `Spec k[M°]` of ClusterAlgebras §3.3 for a lattice seed with `M° = M`, `d_k e_k = v` and
  `p₁^*(e_k) = m`.
- `μ^trop : N_ℝ → N_ℝ` (§3.4) is `w ↦ w − min(0, ⟨m, w⟩) v` (Hacking–Keel, Example 3-10).

**Checks.**
- `N = ℤ²`, `v = e_1`, `m = e_2^*`: `μ(z_1, z_2) = (z_1/(1 + c z_2), z_2)`.
- Tropically `w = (0, −1)` goes to `(1, −1)`: the valuation with `w(z_1) = 0`, `w(z_2) = −1`
  takes the value `0 − (−1) = 1` on `z_1/(1 + c z_2)`. The opposite sign in the formula would
  give `(−1, −1)`. On the half-plane `⟨m, w⟩ ≥ 0` the map is the identity.
- `μ` preserves `dz_1/z_1 ∧ dz_2/z_2`:
  `d log(z_1/(1 + c z_2)) ∧ d log z_2 = d log z_1 ∧ d log z_2`; it is crepant, as §2.4 requires
  of an isomorphism of interiors.

*Needs:* §3.4, §4.1, §4.2; ClusterAlgebras §3.3.

### Examples

The toric model of `ℙ²` minus a line and a conic; the interior of `(ℙ², triangle)` blown up at
one interior point of a side: two tori glued by one mutation cover it except for one reduced
point. With `x` a local equation of the side and `h = 1 + c z_2` vanishing at the centre, the
chart `h = x s` of the blow-up has the exceptional curve `x = 0` and the strict transform
`s = 0` of the line `h = 0`; the first torus is the complement of `x = 0`, the second the
complement of `s = 0`, and the point `x = s = 0` (the set `W` of §4.5, here `Spec k`) lies in
the interior and in neither.

### Dependencies

Layers 1 to 3; Tau Ceti fans and blow-ups; ShimuraCompactifications §0.10, §0.12,
§0.16–§0.18; AnalyticToricGeometryPartII §0.1; ClusterAlgebras §3.3;
SchemeAndStackFoundations §4.11.

## Layer 5: surfaces: contraction, minimal rational surfaces, and the boundary of a log Calabi–Yau surface

### 5.1 Contraction of exceptional curves

An *exceptional curve of the first kind* on a noetherian scheme `X` is an effective Cartier
divisor `E ≅ ℙ¹_κ`, `κ` a field, whose normal sheaf has degree `−1`. The **contraction
theorem** is `globalExceptionalContraction` of EllipticKTheory §6.5 (Stacks, Lemma 54.16.9
(0C2N); Liedtke, Theorem 4.2, for smooth surfaces): if `X` is projective over a noetherian
scheme `S` and `E` lies in a fibre, there is a morphism `b : X → X′` with `X′` projective over
`S`, `b(E)` a closed point `x` at which `X′` is regular of dimension two, `b` the blow-up of
`X′` at `x` and an isomorphism away from `E`. It is imported, not proved again. Prove that `b`
is unique up to unique isomorphism (`X′` is the topological quotient of `X` by `E` with the
structure sheaf `b_*𝒪_X`, because `𝒪_{X′} = b_*𝒪_X` for the blow-up of a regular point), and,
for a smooth projective surface `Y` over `k` and a `(−1)`-curve `C`:

- `C` is an exceptional curve of the first kind, the contraction `Y′` is a smooth projective
  surface, `x ∈ Y′(k)`, `Pic(Y) = b^*Pic(Y′) ⊕ ℤ[C]`, `K_Y = b^*K_{Y′} + C`,
  `H^i(Y, 𝒪_Y) = H^i(Y′, 𝒪_{Y′})`.
- Every smooth projective surface maps to one without `(−1)`-curves by finitely many
  contractions over an algebraic closure of `k`. The Picard number drops by one at each
  contraction.

**Checks.**
- The exceptional curve of the blow-up of a `k`-point is contracted back to the point.
- A smooth rational curve with self-intersection `−2` is not an exceptional curve of the first
  kind, and its contraction is singular (an ordinary double point).
- On `ℙ²` blown up at two points the strict transform of the line through them is a
  `(−1)`-curve, and contracting it gives `ℙ¹ × ℙ¹`: `K² = 7 + 1 = 8`.
- The imported theorem and the surface case agree on the arithmetic example of the supplier:
  the exceptional `ℙ¹_{𝔽₂}` of the blow-up of `Spec ℤ[t]` at `(2, t)` is contracted back to
  that regular point.

*Needs:* EllipticKTheory §6.5 (`globalExceptionalContraction`); SchemeAndStackFoundations
§4.11, §5.9, §5.10 (finiteness of the Picard number); Tau Ceti blow-ups;
NeronModelsAndSemistableAbelianVarietiesPartII §4.0 (Picard group and canonical class of a point
blow-up).

### 5.2 Minimal rational surfaces

Let `k` be algebraically closed. Prove the **Picard lattice of a rational surface**: for a
smooth projective rational surface `Y` over `k`, `Pic(Y)` is a free abelian group of finite
rank on which the intersection form is unimodular of signature `(1, rank − 1)`, and
`rank Pic(Y) + K_Y² = 10`. Route: by the common resolution of
NeronModelsAndSemistableAbelianVarietiesPartII §4.0 there is a surface `Z` that is a composite
of point blow-ups of both `Y` and `ℙ²`; each point blow-up adds an orthogonal summand generated
by a class of square `−1`, raises the rank by one and lowers `K²` by one (the Picard and
intersection comparison of §4.0); `ℙ²` has rank `1`, form `(1)` and `K² = 9`; and
`Pic(Z) = Pic(Y) ⊕ ⟨−1⟩^a` makes `Pic(Y)` free, nondegenerate and of discriminant `±1`. No
fibration is used: the statement is needed in §8.1 before the anticanonical pencil of §8.2 is
constructed, and holds for the surfaces of §8.2 that carry no such pencil.

The *Hirzebruch surface* is `F_N = ℙ(𝒪 ⊕ 𝒪(N)) → ℙ¹`,
`N ≥ 0`. Prove: `Pic(F_N) = ℤσ_0 ⊕ ℤf` with `σ_0² = −N`, `f² = 0`, `σ_0 · f = 1`,
`K = −2σ_0 − (N + 2)f`, `K² = 8`; `F_N` is a toric surface with boundary self-intersections
`(−N, 0, N, 0)`; an integral curve of class `σ_0 + af` exists if and only if `a = 0` or `a ≥ N`.
`F_1` is the blow-up of `ℙ²` at a `k`-rational point: this identification is GroebnerGeometry
§6.2 (the relative Proj of the symmetric algebra of `𝒪 ⊕ 𝒪(1)` over `ℙ¹`, which is the bundle
above for `N = 1`, identified with the blow-up of a point of the plane) and is imported; under
it `σ_0` is the exceptional curve `E` and `f = h − E` is the class of the strict transform of a
line through the centre.

Prove the **classification** (Liedtke, Theorem 4.5 (2)): a smooth projective rational surface
over `k` without `(−1)`-curves is isomorphic to `ℙ²` or to `F_N` with `N ≠ 1`. The route has two
steps, for a surface `Y` without `(−1)`-curves with `H¹(𝒪_Y) = 0` and `H⁰(ω_Y^{⊗2}) = 0`.

1. *A smooth rational curve `C` with `C² ≥ 0` exists.* If `G` is a nonzero effective divisor
   with `|K + G| = ∅`, every component `C` of `G` has `h⁰(ω_C) = h⁰(K + C) = 0`, so is a smooth
   rational curve, with `C² = −2 − K · C`; if moreover `K · G < 0`, some component has
   `K · C < 0`, hence `C² ≥ 0` because `C² = −1` is excluded. Such a `G` exists: Riemann–Roch
   gives `h⁰(−K) ≥ 1 + K²`. For a very ample `H`: if `K² < 0`, some `aH + bK` with `a, b > 0`
   has positive square, positive degree and negative intersection with `K`, a multiple is
   effective, and adding `K` as long as the class stays effective gives `G`; if `K² = 0`, `−K`
   is effective and nonzero, `K · H < 0`, and `G ∈ |H + nK|` with `n` maximal works; if `K² > 0`
   and some member of `|−K|` is reducible or not reduced, a suitable component is the curve
   sought; if `K² > 0` and all members of `|−K|` are integral, `−K` is nef, and for `G ∈ |H + nK|`
   with `n` maximal either a component has `K · C < 0` or the Hodge index theorem forces
   `G = 0`; if this happens for every very ample `H` then `Pic(Y) ⊗ ℚ = ℚK`, so
   `Pic(Y) = ℤA` with `A² = 1` and `K = −3A` (by the Picard lattice of a rational surface,
   above: unimodular of rank `10 − K²`), and a member of `|A|` is integral of arithmetic genus
   `1 + ½(A² + K · A) = 0`, with `h⁰(A) ≥ 1 + ½(1 + 3) = 3`.
2. *From the curve to the surface.* Take `C` with `m = C²` minimal. Then `h⁰(𝒪(C)) = m + 2`
   and `|C|` has no base point. If `m ≥ 2` a member singular at a general point exists, its
   components are smooth rational, and one of them has `K · C_i < 0` and `0 ≤ C_i² < m` (if
   `C_i² ≥ m` the residual divisor `Γ` satisfies `C_i · Γ = Γ² = 0` and `Γ · C = 0`, so `Γ = 0`
   by the Hodge index theorem): a contradiction. If `m = 1`, `|C|` is a birational morphism to
   `ℙ²`, a composite of point blow-ups, hence an isomorphism. If `m = 0`, `|C|` is a morphism
   to `ℙ¹` all of whose fibres are integral (a component of a reducible fibre with `K · C_i < 0`
   would be a `(−1)`-curve), hence a `ℙ¹`-bundle, which is `F_N`; `N ≠ 1`.

**Checks.**
- `ℙ²`: lines, `m = 1`. `ℙ¹ × ℙ¹ = F_0`: `m = 0` for both rulings. `F_2`: `m = 0` for the
  fibre; the section `σ_0 + 2f` has square `2`, and the minimal `m` is `0`.
- `F_1` contains the `(−1)`-curve `σ_0`: excluded by the hypothesis, not by the argument.
  Under the imported identification with the blow-up of the plane, `E² = −1`,
  `(h − E)² = 1 − 1 = 0` and `E · (h − E) = 1`: the values of `σ_0², f², σ_0 · f` for `N = 1`.
- A K3 surface has `H⁰(ω^{⊗2}) ≠ 0` and no smooth rational curve of nonnegative square; a
  classical Enriques surface (`h¹(𝒪) = p_g = 0`: every Enriques surface when `char k ≠ 2`) has
  `H¹(𝒪) = 0` and `h⁰(ω^{⊗2}) = 1`: step 1 uses both vanishings. In characteristic two the
  non-classical Enriques surfaces have `h¹(𝒪) = p_g = 1` (Liedtke, Definition 7.5) and fail
  the first hypothesis as well.
- The Picard lattice: `ℙ²` has `1 + 9 = 10`, its blow-up at a point `2 + 8 = 10`, `F_N` has
  `2 + 8 = 10`. For `ℙ²` blown up at nine points of a nodal cubic that are not the base points
  of a pencil, `h⁰(𝒪(D)) = 1`, so `|D|` is not a pencil, and the lattice is still unimodular
  of rank `10`. The surface may still carry a genus-one fibration: if the nine points are
  chosen so that the normal bundle `𝒪_D(D)` has order two in `Pic⁰(D) = k^×` (`char k ≠ 2`;
  eight general points and the ninth prescribed by §6.1), then `h⁰(𝒪(D)) = 1` and
  `h⁰(𝒪(2D)) = 2` (from `0 → 𝒪(D) → 𝒪(2D) → 𝒪_D(2D) ≅ 𝒪_D → 0` with `H¹(𝒪(D)) = 0`), and
  `|2D|` is a pencil of curves of arithmetic genus one with the double fibre `2D`, a Halphen
  pencil of index two. Rank and determinant are the same in both cases, `10` and `−1`.

*Needs:* §5.1; SchemeAndStackFoundations §5.9, §5.10 (adjunction, Riemann–Roch, Hodge index);
NeronModelsAndSemistableAbelianVarietiesPartII §4.0 (common resolution, factorisation of a
birational morphism into point blow-ups, `H^i(𝒪) = 0`, the Picard lattice of a blow-up);
GroebnerGeometry §6.2 (`F_1` as the blow-up of the plane at a point);
`TauCeti.IntegralLattice.IsUnimodular`.

### 5.3 The boundary of a log Calabi–Yau surface

Let `(Y, D)` be a log Calabi–Yau pair of dimension two over an algebraically closed field,
`D ≠ ∅`. Prove:

1. Every connected component of `D` is a smooth curve of genus one or a *cycle of `n ≥ 1`
   rational curves*: an irreducible rational curve with one node (`n = 1`), two smooth rational
   curves meeting transversally in two points (`n = 2`), or `n ≥ 3` smooth rational curves
   `D_1, …, D_n` with `D_i · D_{i+1} = 1` and no other intersections. Route: `ω_D ≅ 𝒪_D` by
   adjunction, and on the normalisation of a component of genus `g` with `b` points over nodes
   `2g − 2 + b = 0`.
2. `H⁰(Y, ω_Y^{⊗m}) = 0` for every `m ≥ 1`; `Y` is rational if and only if `H¹(Y, 𝒪_Y) = 0`
   (the Castelnuovo–Zariski criterion, Liedtke, Theorem 4.6;
   NeronModelsAndSemistableAbelianVarietiesPartII §6.1); and
   if `H¹(Y, 𝒪_Y) = 0` then `D` is connected (from `0 → ω_Y → 𝒪_Y → 𝒪_D → 0`).
3. The pair has maximal boundary if and only if some component of `D` is a cycle of rational
   curves.
4. If `D` has a node, then `H¹(Y, 𝒪_Y) = 0`; hence `Y` is rational and `D` is a single cycle
   (Gross–Hacking–Keel, Mirror symmetry I, Definition 1.1, where rationality is a hypothesis).
   Route: `Y` is birational to `C × ℙ¹` by Enriques' ruledness theorem
   (NeronModelsAndSemistableAbelianVarietiesPartII §6.4; Liedtke, Theorem 4.4). Suppose
   `g(C) ≥ 1`. Take a common resolution with projections `a : W → Y` and
   `b : W → C × ℙ¹`, and write `p : C × ℙ¹ → C`. The composite `p ∘ b`
   is constant on the connected fibres of `a`: their exceptional components are rational,
   and Lüroth's theorem excludes a nonconstant map from a rational curve to `C`.
   The reduced image of the resolution in
   `Y × C` therefore projects properly and quasi-finitely to `Y`. The projection is finite
   and birational, so it is an isomorphism by normality. This gives a morphism
   `f : Y → C` satisfying `f ∘ a = p ∘ b`. It is flat since it is dominant,
   `Y` is integral and `C` is a nonsingular curve. The closed fibres are effective
   Cartier divisors.

   Both `a` and `b` are composites of point blowups. Their structure-sheaf
   pushforwards are the respective structure sheaves and their higher direct images
   vanish by the point-blowup comparison of NeronModelsAndSemistableAbelianVarietiesPartII
   §4.0. Leray for the two composites over `C` therefore gives
   `R¹f_*𝒪_Y ≅ R¹p_*𝒪_{C × ℙ¹} = 0`, using the projective-line cohomology on affine
   opens of `C` for the last equality. For each fibre
   `F`, coherent cohomology commutes with base change in degree one, the top
   degree of the fibres, by the finite projective complex of JacobianChallenge
   §C.2 and vanishing above degree one on the fibres. Hence `H¹(F, 𝒪_F) = 0`.
   By item 1 a connected component `Z` of `D` with a node is a cycle of rational
   curves and `h¹(Z, 𝒪_Z) = 1` by adjunction and duality. Its components map to
   points by Lüroth's theorem on their normalisations. Since `Z` is reduced and
   connected, it is a closed subscheme of a single fibre `F`. The restriction
   `H¹(F, 𝒪_F) → H¹(Z, 𝒪_Z)` is surjective by vanishing of the second cohomology
   of the ideal of `Z` in the one-dimensional scheme `F`. This contradiction
   forces `g(C) = 0`. Over the algebraically closed field, `C ≅ ℙ¹` by the
   genus-zero curve criterion. Thus `Y` is rational and has `H¹(Y, 𝒪_Y) = 0` by §4.0 of
   NeronModelsAndSemistableAbelianVarietiesPartII.

Only item 4 uses Enriques' ruledness theorem. The definition of cycle pairs in §6.1
imposes `H¹(𝒪_Y) = 0` directly.

**Checks.**
- `E × ℙ¹` with `D = E × {0, ∞}`, `E` of genus one: a log Calabi–Yau pair with two boundary
  components of genus one, `H¹(𝒪) ≠ 0`, not rational, not maximal boundary. So connectedness
  of `D` and rationality both fail without `H¹(𝒪) = 0`, and item 4 needs the node.
- `ℙ²` with a smooth cubic, with a nodal cubic, with a conic and a transverse line, with a
  triangle: `n = 0` (genus one), `1`, `2`, `3`.
- A cuspidal cubic, a conic with a tangent line and three concurrent lines are anticanonical
  and not normal crossings: outside the definition.

*Needs:* §2.1, §3.4; SchemeAndStackFoundations §2.20, §5.10 (adjunction);
NeronModelsAndSemistableAbelianVarietiesPartII §6.1. For item 4, use NeronModelsAndSemistableAbelianVarietiesPartII §§4.0 and 6.4
(common resolution and ruledness), SchemeAndStackFoundations §§2.2,
2.5–2.6 and 3.2 (Leray, vanishing, coherent projective-space cohomology and genus-zero curves),
JacobianChallenge §C.2 (cohomology and base change), AlgebraicCurves §3.5 and §12E
(the genus of a curve with rational function field), and Mathlib
`RatFunc.Luroth.eq_adjoin_generator` and `RatFunc.Luroth.transcendental_generator`.

### Examples

The contraction of the line through two blown-up points; the list of §6.3 as an application of
§5.2.

### Dependencies

Layers 2 and 3; EllipticKTheory §6.5; SchemeAndStackFoundations §§2.2, 2.5–2.6, 2.20,
3.2, 4.9, 4.11 and 5.9–5.10; NeronModelsAndSemistableAbelianVarietiesPartII §§4.0, 6.1 and 6.4;
GroebnerGeometry §6.2; JacobianChallenge §C.2; AlgebraicCurves §3.5 and §12E;
`RatFunc.Luroth.eq_adjoin_generator` and `RatFunc.Luroth.transcendental_generator`.

## Layer 6: cycle pairs

### 6.1 Cycle pairs, orientation and the Picard group of a cycle

A *split cycle of rational curves* over `k` is a reduced connected nodal curve whose
normalisation is a disjoint union of `n ≥ 1` copies of `ℙ¹_k`, whose nodes and their branches
are `k`-rational, and whose dual graph is a cycle. A *cycle pair* (Looijenga pair) over `k` is a
log Calabi–Yau pair `(Y, D)` of dimension two with `H¹(Y, 𝒪_Y) = 0` and `D` a split cycle of
rational curves with a cyclic numbering of its components (for `n ≤ 2`, an orientation as in
the Conventions) (Gross–Hacking–Keel, Mirror symmetry I, Definition 1.1; Friedman, §1). By §5.3
`Y` is geometrically rational. Prove:

- The multidegree sequence `0 → Pic⁰(D) → Pic(D) → ℤ^n → 0` is exact.
- `λ : Pic⁰(D) → k^×` of the Conventions is a well-defined isomorphism of groups, natural for
  isomorphisms of oriented cycles and for extension of `k`; reversing the orientation replaces
  `λ` by `λ^{-1}` (Gross–Hacking–Keel, Moduli, Lemma 2.1 (1); Friedman, Lemma 1.6). Route: a
  change of the trivialisations `σ_i` by constants `c_i` multiplies the `i`-th ratio by
  `c_{i+1}/c_i`, and the ratios classify the gluing.
- For `k`-rational points `p, q` of the smooth part of `D_i` and `z` a coordinate on `D_i` with
  `z = 0` at the incoming and `z = ∞` at the outgoing point, `λ(𝒪_D(q − p)) = z(p)/z(q)`.
  Route: on `D̃_i` the section `σ_i = (z − z(p))/(z − z(q))` trivialises the pullback, with
  value `z(p)/z(q)` at `a_i` and `1` at `b_i`, and `σ_j = 1` for `j ≠ i`.
- More generally let `A = ∑_p m_p [p]` be a divisor supported at closed points of the smooth
  part of `D`, with `∑_{p ∈ D_i} m_p [κ(p) : k] = 0` for every `i` (so that `𝒪_D(A)` lies in
  `Pic⁰(D)`), and let `z_i` be the coordinate of `D_i` as above. Then
  `λ(𝒪_D(A)) = ∏_p Norm_{κ(p)/k}(z_{i(p)}(p))^{−m_p}`, where `i(p)` is the component through
  `p` and `z_{i(p)}(p) ∈ κ(p)^×` is the value at `p`. Route: with `P_p ∈ k[z_i]` the monic
  minimal polynomial of `z_i(p)`, of degree `[κ(p) : k]`, the function
  `σ_i = ∏_{p ∈ D_i} P_p^{−m_p}` has divisor `−A` on `D̃_i`, value `1` at `b_i` (degree zero,
  monic factors) and value `∏ P_p(0)^{−m_p}` at `a_i`; and
  `P_p(0) = (−1)^{[κ(p) : k]} Norm(z_i(p))`, the signs cancelling because the degree is zero.
  Without the degree condition on each component `λ` is not defined on `𝒪_D(A)`.
- A line bundle in `Pic⁰(D)` with a nonzero section is trivial.

In the formula for `λ` the `i`-th factor belongs to the node `ν_i` with its two branch points
`b_i ∈ D̃_i` and `a_{i+1} ∈ D̃_{i+1}`; for `n ≤ 2` the pair of components `(D_i, D_{i+1})` does
not determine a node, and the branch points are part of the data of the orientation.

**Checks.**
- Over a field of characteristic different from two (so that `z = 2` is not the incoming
  point): `p` at `z = 1`, `q` at `z = 2` give `λ = 1/2`; with the reversed orientation the
  coordinate is `1/z` and `λ = 2`. This is the value `λ^{-1}` of Friedman's Lemma 1.6 for `q`
  at `λ`.
- `n = 2`: for a unit `u ∈ k^×` glue the trivial bundles on `D̃_1` and `D̃_2` so that
  `σ_2(a_2) = u σ_1(b_1)` at `ν_1` and `σ_1(a_1) = σ_2(b_2)` at `ν_2`; then `λ = u · 1 = u`, and
  for the other orientation, which exchanges the roles of `a_i` and `b_i`, `λ = 1/u`. Over `ℚ`
  with `u = 2` the two values are `2` and `1/2`, which differ. The gluing constant must be a
  unit: in characteristic two multiplication by `2` is zero on the fibre at the node and
  identifies nothing. A formula that evaluates at "the point
  `D_1 ∩ D_2`" has no meaning here (there are two such points), and one that uses the same
  node for both factors gives `(σ_2/σ_1)(σ_1/σ_2) = 1` for every line bundle.
- `n = 1`: for the nodal cubic the two points over the node are incoming and outgoing, and
  `Pic⁰ ≅ k^×` as for every `n`; a cuspidal cubic has `Pic⁰ ≅ 𝔾_a` and is not a cycle.
- `𝒪_D(p − p)` is trivial and `λ = 1`.
- Points that are not rational, over `ℝ`: for `q = V(z² + 1)` and `p = V(z² + 4)` on one
  component, both of degree two, `σ = (z² + 4)/(z² + 1)` has the values `4` at the incoming and
  `1` at the outgoing point, and the norms are `1` and `4`: `λ(𝒪_D(q − p)) = 1^{−1} · 4 = 4`.
  For `q = V(z² + 1)` and `p` the rational point `z = 1` the divisor `q − p` has degree `1` on
  its component, `𝒪_D(q − p)` is not in `Pic⁰(D)` and no value is assigned; the expression
  `z(p)/z(q)` would not even lie in `k`.

*Needs:* §5.3; Tau Ceti `TauCeti/RingTheory/Node` (nodes and their branches).

### 6.2 Corner blow-ups, interior blow-ups and the Euler characteristic

For a cycle pair `(Y, D)`: a *corner blow-up* is the blow-up of a node of `D` with the reduced
inverse image as boundary (the stratum blow-up of §4.1); an *interior blow-up* is the blow-up
of a `k`-point of the smooth part of `D` with the strict transform as boundary (the non-toric
blow-up of §4.1). Prove:

- Both operations give cycle pairs, with the induced orientation. A corner blow-up at
  `D_i ∩ D_{i+1}` inserts a component of square `−1` between them, lowers `D_i²` and `D_{i+1}²`
  by one (for `n = 1` it lowers `D_1²` by four), leaves the interior unchanged and leaves `e(U)`
  unchanged. An interior blow-up at a point of `D_i` lowers `D_i²` by one and raises `e(U)` by one
  (Friedman, Lemma 2.2).
- A `(−1)`-curve `C ⊄ D` meets `D` transversally in one smooth point (`C · D = −K · C = 1`),
  and its contraction is a cycle pair of which `(Y, D)` is an interior blow-up. A component
  `D_i` that is a `(−1)`-curve can be contracted when `n ≥ 2`, and `(Y, D)` is a corner blow-up
  of the result.
- Corner blow-ups and interior blow-ups at distinct centres commute.
- `K_Y² = D²`. After base change to an algebraic closure, §5.2 and the effect of a point
  blow-up give `e(Y) = 2 + rank Pic(Y) = 12 − D²`. The normalisation of `D` has `n`
  projective lines and identifies two points per node, so `e(D) = 2n − n = n`. Additivity
  gives `e(U) = 12 − D² − n` and the geometric Picard rank is `e(U) + n − 2`.

**Checks.**
- `(ℙ², triangle)`: `12 − 9 − 3 = 0`. `(ℙ¹ × ℙ¹, square)`: `12 − 8 − 4 = 0`.
  `(ℙ², line + conic)`: `1`. `(ℙ², nodal cubic)`: `2`.
- Corner blow-up of the nodal cubic: squares `(5, −1)`, the two components meeting twice,
  `D² = 5 − 1 + 4 = 8 = 9 − 1` and `e(U) = 12 − 8 − 2 = 2`.
- A cycle with all `D_i² = −2` and `n ≥ 3` has `D² = 0` and `e(U) = 12 − n`.

*Needs:* §4.1, §5.1, §5.2 (the Picard lattice of a rational surface), §6.1;
EtaleCohomologyFoundations §§F.2.5, F.4.5 (compact supports and additivity), §F.6 (Euler
characteristics of a point and a projective line), and §F.7 (blow-up formula).

### 6.3 Minimal pairs

Let `k` be algebraically closed. Prove (Friedman, Theorem 2.4): a cycle pair `(Y, D)` in which
`Y` has no `(−1)`-curve is exactly one of the following, listed with the sequence of
self-intersections and the Euler characteristic of the interior.

- `Y = ℙ²`: three lines in general position, `(1, 1, 1)`, `e(U) = 0`; a line and a transverse
  conic, `(1, 4)`, `e(U) = 1`; an irreducible nodal cubic, `(9)`, `e(U) = 2`.
- `Y = F_N`, `N ≠ 1`, `D ⊇ σ_0`: `σ_0 + f_1 + σ + f_2` with `σ ∼ σ_0 + Nf`,
  `(−N, 0, N, 0)`, `e(U) = 0`; `σ_0 + σ′ + f` with `σ′ ∼ σ_0 + (N + 1)f`, `(−N, N + 2, 0)`,
  `e(U) = 1`; `σ_0 + σ″` with `σ″ ∼ σ_0 + (N + 2)f` meeting `σ_0` transversally in two points,
  `(−N, N + 4)`, `e(U) = 2`.
- `Y = F_0` or `F_2`: an irreducible nodal curve in `|−K|`, `(8)`, `e(U) = 3`; or two sections of
  square `2` meeting transversally in two points, `(2, 2)`, `e(U) = 2`.

The toric ones are the triangle and `σ_0 + f_1 + σ + f_2`. Route: §5.2, then on `F_N` the
equation `D · f = 2` and the requirement that every component meet the rest of `D` in exactly
two points leave these cases, by the existence criterion for integral curves of class
`σ_0 + af`.

**Checks.**
- Each line of the list has `D² = K²` (`9` on `ℙ²`, `8` on `F_N`): for instance
  `(−N) + (N + 2) + 0 + 2 · 3 = 8` and `(−N) + (N + 4) + 2 · 2 = 8`.
- `F_0` with a fibre of each ruling and a curve of class `(1, 1)` is the case
  `(−N, N + 2, 0)` with `N = 0`; `F_0` with curves of classes `(1, 0)` and `(1, 2)` is
  `(−N, N + 4)` with `N = 0`, and it is different from two curves of class `(1, 1)`.
- An irreducible nodal anticanonical curve on `F_N` needs `σ_0 · (−K) = 2 − N ≥ 0`, so
  `N ≤ 2`.
- `F_1` with self-intersections `(0, 4)` is a cycle pair that is not in the list: `F_1` is
  not minimal (Friedman, Remark 2.5).

*Needs:* §5.2, §6.1, §6.2.

### 6.4 The tropicalisation of a cycle pair

For a cycle pair, `Σ(D)` (§3.1) consists of rays `ρ_i = ℝ_{≥0}v_i` and cones `σ_{i,i+1}` spanned
by `v_i, v_{i+1}`, glued cyclically, and is homeomorphic to `ℝ²`. For `n ≥ 3` define an
*integral affine structure* on `Σ(D) ∖ {0}` by the charts `ψ_i` on `σ_{i−1,i} ∪ σ_{i,i+1}`,
linear on each cone, with `ψ_i(v_{i−1}) = (1, 0)`, `ψ_i(v_i) = (0, 1)`,
`ψ_i(v_{i+1}) = (−1, −D_i²)` (Gross–Hacking–Keel, Mirror symmetry I, §1.2, (1.1)). Prove:

- The transition maps are in `GL_2(ℤ)`; for a toric pair the charts glue to the identification
  `Σ(D) = N_ℝ` of §4.2, because `u_{i−1} + u_{i+1} = −D̄_i² u_i` (Gross–Hacking–Keel, Mirror
  symmetry I, Example 1.7).
- **Corner blow-ups are refinements.** A composite of corner blow-ups `(Ỹ, D̃) → (Y, D)`
  induces a subdivision map `Σ(D̃) → Σ(D)` (§3.3) that is an isomorphism of integral affine
  manifolds away from the origin, and this is a bijection between composites of corner
  blow-ups up to isomorphism over `Y` and subdivisions of `Σ(D)` into cones integrally
  isomorphic to the standard quadrant (Gross–Hacking–Keel, Mirror symmetry I, Lemma 1.6). The
  integral affine structure for `n ≤ 2` is the one of any corner blow-up with at least three
  components. Route: every unimodular subdivision of a unimodular cone is obtained by
  successive insertion of the sum of two adjacent generators.
- **Common corner blow-ups.** If `(Y_1, D_1)` and `(Y_2, D_2)` are cycle pairs and
  `Y_1 ∖ D_1 ≅ Y_2 ∖ D_2`, there is a cycle pair that is a composite of corner blow-ups of
  both, compatibly with the isomorphism. Route: the components of `D_2` are log canonical
  places of `(Y_1, D_1)` (§2.4), hence monomial at nodes (§3.2); after the corresponding
  corner blow-ups of `Y_1` the birational map to `Y_2` contracts no divisor of `Y_2`, so it is
  a morphism, a composite of point blow-ups (after extension to an algebraic closure, by
  NeronModelsAndSemistableAbelianVarietiesPartII §4.0), crepant, hence of blow-ups of nodes;
  the nodes of a split cycle are rational, so the factorisation is defined over `k`.

**Checks.**
- Witness of the chart: `(1, 0) + (−1, −D_i²) = −D_i² · (0, 1)`, the relation
  `u_{i−1} + u_{i+1} = −D̄_i² u_i` of a toric surface, and `det(ψ_i(v_{i−1}), ψ_i(v_i)) = 1`: the
  numbering is counterclockwise.
- `ℙ²`: all `D_i² = 1`, `ψ_i(v_{i+1}) = (−1, −1)`, the fan of `ℙ²`.
- `ℙ²` blown up at an interior point of `D_1`, squares `(0, 1, 1)`: starting from
  `v_3 = (1, 0)`, `v_1 = (0, 1)` the charts give `v_2 = (−1, 0)`, then `v_3′ = (1, −1)` and
  `v_1′ = (0, 1)`. The monodromy sends `(v_3, v_1)` to `(v_3 − v_1, v_1)`, a nontrivial shear:
  the structure does not extend, and `e(U) = 1`.
- A corner blow-up between `v_i` and `v_{i+1}` inserts `v_i + v_{i+1}`, and the new component
  has square `−1`: `ψ(v_i) + ψ(v_{i+1}) = 1 · ψ(v_i + v_{i+1})`.

*Needs:* §3.1 to §3.4, §4.2, §6.2; NeronModelsAndSemistableAbelianVarietiesPartII §4.0
(factorisation of a birational morphism into point blow-ups).

### 6.5 Toric models of cycle pairs

A *toric model* of a cycle pair `(Y, D)` is a birational morphism `π : (Y, D) → (Ȳ, D̄)` onto a
smooth projective toric surface with its boundary that restricts to an isomorphism `D → D̄`
(Gross–Hacking–Keel, Mirror symmetry I, Definition 1.2 (2)). Prove:

- A toric model is a composite of interior blow-ups, infinitely near centres allowed, and
  conversely (Gross–Hacking–Keel, Moduli, Definitions 1.2 and 2.3); it is a toric model of
  the interior in the sense of §4.3.
- **Existence.** Over an algebraically closed field every cycle pair has a composite of corner
  blow-ups that has a toric model (Gross–Hacking–Keel, Mirror symmetry I, Proposition 1.3;
  Moduli, Lemma 1.3; Friedman, Lemma 2.12; Hacking–Keel, Proposition 2-10). Route: the
  statement passes from the contraction of an interior `(−1)`-curve to the pair (§6.2,
  commutation) and between a pair and a corner blow-up (§6.4, common corner blow-ups), which
  reduces it to the list of §6.3, where it is checked case by case. For `(ℙ², nodal cubic)`:
  let `E_0` be the total exceptional class of the corner blow-up at the node and `E_+`, `E_−`
  those of the corner blow-ups at the two nodes it creates. The boundary classes
  `3h − 2E_0 − E_+ − E_−`, `E_+`, `E_0 − E_+ − E_−`, `E_−` have squares `(3, −1, −3, −1)`. The
  classes `h − E_0 − E_+` and `h − E_0 − E_−` have square `−1` and mutual product `1 − 1 = 0`,
  each meets the boundary only in `E_+`, respectively `E_−`, once, and they are the classes of
  disjoint interior `(−1)`-curves (the strict transforms of the lines tangent to the two
  branches at the node). Contracting them gives squares `(3, 0, −3, 0)`, the boundary of `F_3`.

- **Euler characteristic.** Over an algebraically closed field `e(U) ≥ 0`, with equality exactly for
  toric pairs, and `e(U)` is the number of interior blow-ups in every toric model of every
  composite of corner blow-ups (Friedman, Lemma 2.7).
- Over an algebraically closed field, the interior of a cycle pair is a cluster variety in the
  sense of §4.4, with `σ` the volume form (Hacking–Keel, Example 3-3).
- **The toric criterion.** Over an algebraically closed field, the integral affine structure of
  §6.4 extends over the origin if and only if the pair is toric (Gross–Hacking–Keel, Mirror
  symmetry I, Lemma 1.8). Route: an interior blow-up on `D_i` changes the developing map by
  the shear `m ↦ m + ⟨n_i, m⟩ v_i`, with `n_i` primitive, vanishing on `v_i` and positive on
  the next cone.

**Checks.**
- `(ℙ², nodal cubic)`: after three corner blow-ups the squares are `(3, −1, −3, −1)`, there are
  `e(U) = 2` interior blow-ups, and `12 − (3 − 1 − 3 − 1 + 8) − 4 = 2`.
- A toric model need not exist before corner blow-ups: `(ℙ², nodal cubic)` has `n = 1`, and a
  smooth complete toric surface has at least three boundary components.
- For `(ℙ², line + conic)` see §4.3.

*Needs:* §4.4, §5.1, §5.2, §6.2, §6.3, §6.4; NeronModelsAndSemistableAbelianVarietiesPartII
§4.0 (factorisation of a birational morphism).

### Examples

The cycle pairs `(ℙ², triangle)`, `(ℙ², line + conic)`, `(ℙ², nodal cubic)` with their corner
blow-ups and toric models; the degree five del Pezzo surface with a pentagon of `(−1)`-curves,
`e(U) = 12 − 5 − 5 = 2`.

### Dependencies

Layers 3 to 5.

## Layer 7: the orthogonal complement of the boundary, periods and Torelli theorems

Throughout this layer `(Ȳ, D̄)` is a smooth complete split toric surface over a field `k` (the
toric scheme of §4.2 for a complete regular fan in a lattice `N` of rank two) with
rays `u_1, …, u_n` numbered counterclockwise (Conventions), and
`π : (Y, D) → (Ȳ, D̄)` is a composite of `m ≥ 0` interior blow-ups, infinitely near centres
allowed. `p_i ∈ D̄` is the image of the `i`-th centre, `j(i)` the index of the component
containing it, `E_i` the total exceptional class, `v_i = u_{j(i)}`, and
`V : ℤ^m → N`, `V(x) = ∑ x_i v_i`.

### 7.1 Divisors on a toric surface

The presentation `Pic(Ȳ) = ℤ^n / M`, the boundary divisors modulo the divisors
`∑_j ⟨ℓ, u_j⟩ D̄_j` of characters, is AnalyticToricGeometryPartII §0.6 (with §0.1 for the
divisor of a character); it is imported, over every field, and identifies the Picard groups for
all coefficient fields. Prove the following over any field and with integer coefficients:

- `u_{j−1} + u_{j+1} = c_j u_j` for integers `c_j`, `D̄_j² = −c_j`, and distinct
  components meet transversally in one rational point when adjacent and not at all otherwise.
- The *degree sequence* `0 → Pic(Ȳ) → ℤ^n → N → 0`, `H ↦ (H · D̄_j)_j`,
  `(s_j) ↦ ∑ s_j u_j`, is exact.
- The *area identity*: `H² = ∑_{j<k} s_j s_k det(u_j, u_k)` for `s_j = H · D̄_j`, the sum over
  a linear order obtained by cutting the cyclic order at any place. Route (for classes of any
  sign, with indices modulo `n`): write `H = ∑ a_j D̄_j` and put
  `z_j = a_{j+1} u_j − a_j u_{j+1} ∈ N`. The first item gives
  `s_j = a_{j−1} + a_{j+1} − c_j a_j`, hence `z_j − z_{j−1} = s_j u_j` and
  `det(z_{j−1}, u_j) = a_j det(u_{j−1}, u_j) = a_j`. For the cut `1, …, n`,
  `∑_{j<k} s_j u_j = z_{k−1} − z_0`, so the sum is
  `∑_k s_k det(z_{k−1} − z_0, u_k) = ∑_k s_k a_k − det(z_0, ∑_k s_k u_k) = ∑_k s_k a_k = H²`,
  the last determinant vanishing by the degree sequence. Listing the components in the
  opposite (clockwise) cyclic order replaces every `det(u_j, u_k)` by `det(u_k, u_j)` and the
  sum by `−H²`.
- `−K_Ȳ = ∑ D̄_j`.

**Checks.**
- `ℙ²`, `u = (1,0), (0,1), (−1,−1)`, `H` a line, `s = (1, 1, 1)`:
  `det(u_1,u_2) + det(u_1,u_3) + det(u_2,u_3) = 1 − 1 + 1 = 1 = H²`. In the route, `H = D̄_1`
  has `a = (1, 0, 0)`, `z_0 = z_3 = u_3`, `z_1 = −u_2`, `z_2 = 0`, and `∑ s_k a_k = s_1 = 1`.
  In the clockwise order `(u_3, u_2, u_1)` the sum is `−1 + 1 − 1 = −1`: a sign mistake here
  would turn the form of §7.2 into its negative.
- `ℙ¹ × ℙ¹`, `u = (1,0), (0,1), (−1,0), (0,−1)`, `H = 𝒪(a, b)`, `s = (b, a, b, a)`: the sum
  is `ab − ab + ab + ab = 2ab`.
- Moving the first index to the end changes the sum by `−2 s_1 det(u_1, ∑_k s_k u_k)`, which is
  `0` when `∑ s_k u_k = 0`: this is the compatibility that makes the sum independent of the
  cut. On the triangle, `s = (1, 1, 0)` has `∑ s_k u_k = u_1 + u_2 ≠ 0`, and the cuts
  `(u_1, u_2, u_3)` and `(u_2, u_3, u_1)` give `det(u_1, u_2) = 1` and `det(u_2, u_1) = −1`.
  The condition is sufficient and not necessary: `s = (1, 0, 0)` has `∑ s_k u_k = u_1 ≠ 0` and
  every cut gives `0`.
- The presentation on the triangle: `ℤ³` modulo `(1, 0, −1)` and `(0, 1, −1)`, free of rank
  one, the same group as the imported one.

*Needs:* §4.2; AnalyticToricGeometryPartII §0.1, §0.6; ShimuraCompactifications §0.16, §0.18;
SchemeAndStackFoundations §5.9.

### 7.2 Toric coordinates on the orthogonal complement of the boundary

Put `D^⊥ = {κ ∈ Pic(Y) : κ · D_j = 0 for all j}` and define the *ordered form* on `ℤ^m`, for a
linear order of the indices: `b(e_i, e_l) = det(v_i, v_l)` for `i < l`, `1` for `i = l`, `0`
for `i > l`. Prove:

- `Pic(Y) = π^*Pic(Ȳ) ⊕ ⊕_i ℤE_i`, with `E_i · E_l = −δ_{il}`, `π^*H · E_i = 0`,
  `π^*H · π^*H′ = H · H′`, `D_j = π^*D̄_j − ∑_{j(i)=j} E_i` and `−K_Y = D`.
- `Φ : D^⊥ → ker V`, `κ ↦ (κ · E_i)_i`, is an isomorphism of groups, with inverse
  `x ↦ π^*H_x − ∑ x_i E_i`, where `H_x ∈ Pic(Ȳ)` is the unique class with
  `H_x · D̄_j = ∑_{j(i)=j} x_i` (it exists by §7.1 because `V(x) = 0`). For the isomorphism over `ℂ`, see
  Mizuno, Proposition 3.8.
- Order the indices so that the components appear in clockwise order `u_n, u_{n−1}, …, u_1`
  (cut anywhere, any order inside a block). Then `b(Φκ, Φλ) = −κ · λ` for `κ, λ ∈ D^⊥`. Route:
  `b(x, x) = ∑ x_i² − H_x² = −(π^*H_x − ∑ x_i E_i)²` by the area identity, the sign of the sum
  being reversed by the clockwise order, and `b` is symmetric on `ker V` by the next item.
- For every finite sequence `v_1, …, v_m` in `N` and every order,
  `b(x, y) − b(y, x) = det(Vx, Vy)`; if the `v_i` span `N ⊗ ℚ`, the skew matrix
  `ε_{il} = det(v_i, v_l)` has rank two, `ker ε = ker V`, and `ker V` is a saturated sublattice
  of rank `m − 2`.
- `rank D^⊥ = e(U) − 2` when the `v_i` span `N ⊗ ℚ`, and `D^⊥` is a saturated sublattice of
  `Pic(Y)`.

**Checks.**
- `m = 0` (a toric pair): `D^⊥ = 0`, because `Pic(Ȳ) → ℤ^n` is injective. `m = 1`:
  `ker V = 0`.
- Two points on the same component: `ker V = ℤ(1, −1)`, `Φ^{-1}(1, −1) = E_2 − E_1` of square
  `−2`, and `b = 1 + 1 + 0 = 2`.
- `ℙ²` with one point blown up on each side, `x = (1, 1, 1)`, `κ = h − E_1 − E_2 − E_3`,
  `κ² = −2`. In the clockwise order `(u_3, u_2, u_1)`,
  `b(x, x) = 3 + det(u_3,u_2) + det(u_3,u_1) + det(u_2,u_1) = 3 − 1 + 1 − 1 = 2 = −κ²`. In the
  counterclockwise order the value is `3 + 1 − 1 + 1 = 4`: the order is part of the statement.
- A sequence on a line (`v_i = ±u`) has `ε = 0` while `ker V` has rank `m − 1`: the spanning
  hypothesis is needed for `ker ε = ker V`.
- With infinitely near centres, the strict transform of the first exceptional curve is
  `E_1 − E_2`, of square `−2`. For `x = (1, −1)`, `κ = Φ^{-1}(x) = E_2 − E_1` has
  `κ · E_1 = 1 = x_1` and `κ · (E_1 − E_2) = x_1 − x_2 = 2`: coordinates taken with strict
  transforms give different coordinates from the total exceptional classes. (For a class with `x_2 = 0`, the zero class for
  instance, the two coordinates coincide.)

*Needs:* §5.1, §6.2, §7.1; NeronModelsAndSemistableAbelianVarietiesPartII §4.0;
`TauCeti.IntegralLattice`.

### 7.3 The period point and its invariance under corner blow-ups

Let `X` be a smooth projective surface over `k` and `C ⊂ X` an oriented split cycle of rational
curves (no further hypothesis). Put `C^⊥ = {L : L · C_j = 0 for all j}` and define the *period
point* `φ_{(X,C)} : C^⊥ → k^×`, `L ↦ λ(L|_C)` (Gross–Hacking–Keel, Moduli, Definition 1.5,
(1.1)). Prove:

- `φ` is a homomorphism, natural for isomorphisms of oriented pairs.
- For a composite `f : (X′, C′) → (X, C)` of blow-ups of nodes with reduced inverse images,
  `f^*` is an isometric isomorphism `C^⊥ → C′^⊥` of groups (over `ℤ`), the restriction
  `f|_{C′}^* : Pic⁰(C) → Pic⁰(C′)` is an isomorphism compatible with `λ`, and
  `φ_{(X′,C′)}(f^*L) = φ_{(X,C)}(L)`. Route: `Pic(X′) = f^*Pic(X) ⊕ ℤF` for one blow-up, and
  a class `f^*L + tF` orthogonal to the new boundary has `t = 0`; on the cycle, the blow-up
  inserts a `ℙ¹` at a node and the product of the two new gluing ratios is the old one.
- **Common refinement, with no hypothesis on the pair.** Two composites
  `f_1 : X_1 → X`, `f_2 : X_2 → X` of blow-ups of nodes have a common one: a surface `X_3` with
  morphisms `g_i : X_3 → X_i`, each a composite of blow-ups of nodes, and
  `f_1 ∘ g_1 = f_2 ∘ g_2`. The refinement theorem of §6.4 is stated for cycle pairs and is not
  what is used: `(X, C)` need not be anticanonical (Check below). The argument is local at
  the nodes and uses only that `(X, C)` is a normal crossing pair. (i) By §3.3 each `f_i`
  induces at every node `ν` a subdivision of the quadrant `ℝ²_{≥0}` of weights at `ν` (§3.2)
  into cones spanned by integral vectors of determinant one, whose rays other than the two
  axes are the weights of the monomial valuations of the exceptional curves over `ν`.
  (ii) Two such subdivisions `Σ_1, Σ_2` of the quadrant have a common refinement by the union
  of their rays, and inserting further rays gives a subdivision `Σ_3` refining both, with all
  cones of determinant one. (iii) A subdivision with cones of determinant one that refines
  another one is obtained from it by successively inserting the sum of two adjacent
  generators (inside each cone of the coarser subdivision, the generator of the finer one of
  least coordinate sum is the sum of the two generators of the cone; induct), and inserting
  the sum of adjacent generators is the blow-up of the corresponding node (§3.3). So `Σ_3`,
  taken at every node, defines `X_3 → X_1` and `X_3 → X_2`. (iv) The two composites
  `X_3 → X` have the same exceptional valuations, so the birational map between them over `X`
  contracts no curve in either direction and is an isomorphism (§5.1, with the common
  resolution of a birational map of surfaces by point blow-ups and the factorisation of its
  two projections, NeronModelsAndSemistableAbelianVarietiesPartII §4.0, applied over an
  algebraic closure of `k`; whether a rational map is a morphism is not changed by the
  extension); the same argument
  shows that a composite of blow-ups of nodes is determined up to a unique isomorphism over
  `X` by its subdivisions. Consequently the comparison `f_2^* (f_1^*)^{-1}` computed on a
  common model does not depend on the model, and the comparisons of three models satisfy the
  cocycle condition (compare all three on a common refinement of the three).
- If `B ⊂ X` is a curve disjoint from `C` then `φ([B]) = 1`; in particular `φ(α) = 1` for the
  class `α` of a `(−2)`-curve disjoint from `C` (Friedman, Lemma 4.7; Looijenga, Chapter I,
  Proposition (5.2)).

**Checks.**
- Rationality, anticanonicity and nefness are not used: the statements hold for a nodal cubic
  in any surface containing one.
- The blow-up of a self-node (`n = 1`): the new cycle has two components meeting twice, and
  the same formula holds with the two branches of the node in the role of two components.
- `φ` of the trivial class is `1`; reversing the orientation inverts `φ`.
- A pair outside the domain of §6.4. Blow up a point of `ℙ²` off a nodal cubic `C`. The
  strict transform is still an oriented split nodal cycle, and `K_X + C = E` for the
  exceptional curve `E`, of degree `E² = −1` on `E`: the pair is not a cycle pair, and the
  common refinement and the invariance of the period hold for it.
- A common refinement. At one node let `f_1` create the ray `(2, 1)` and `f_2` the ray
  `(1, 2)`: the subdivisions are `(1,0), (2,1), (1,1), (0,1)` and `(1,0), (1,1), (1,2), (0,1)`.
  Their union `(1,0), (2,1), (1,1), (1,2), (0,1)` has adjacent determinants
  `1, 2 − 1, 2 − 1, 1`, all equal to `1`, and is obtained from the first by inserting
  `(1,2) = (1,1) + (0,1)` and from the second by inserting `(2,1) = (1,0) + (1,1)`: one more
  corner blow-up of each model.

*Needs:* §3.2, §3.3 (monomial valuations and the subdivision induced by a blow-up of a node,
for any normal crossing pair), §5.1, §6.1; SchemeAndStackFoundations §5.9;
NeronModelsAndSemistableAbelianVarietiesPartII §4.0 (common resolution and factorisation of
birational morphisms, for the uniqueness in the common refinement).

### 7.4 The period in toric coordinates

For `j = 1, …, n` let `m_j = det(u_j, −) ∈ M` and `χ_j = z^{m_j}|_{D̄_j}`, the *positive
character* of `D̄_j`: a coordinate on `D̄_j` with a simple zero at the outgoing point
`D̄_j ∩ D̄_{j+1}` and a simple pole at the incoming point. Put `t_i = χ_{j(i)}(p_i) ∈ k^×`.
Prove, with the restriction convention of §6.1 (Gross–Hacking–Keel, Moduli, Lemma 2.1):

- `π|_D : D → D̄` is an isomorphism, and `𝒪_Y(E_i)|_D ≅ 𝒪_{D̄}(p_i)` for every `i`, also for
  repeated centres.
- `φ_Y(Φ^{-1}x) = λ(𝒪_Ȳ(H_x)|_{D̄} ⊗ 𝒪_{D̄}(−∑ x_i p_i))` for `x ∈ ker V`.
- **Product formula.** `φ_Y(Φ^{-1}x) = ∏_i (−1/t_i)^{x_i}`. Route: `𝒪_Ȳ(H)` has the
  generator `z^{μ_j}` on the chart of the cone `(u_j, u_{j+1})` (the character frames of
  AnalyticToricGeometryPartII §0.5), and on `D̄_j` the two
  generators differ by `χ_j^{s_j}`, `s_j = H · D̄_j`; a nowhere vanishing section of the
  restriction to `D̄_j` is `c_j ∏_{j(i)=j} (1 − χ_j/t_i)^{x_i}` in the frame at the outgoing
  point, with value `c_j` there and `c_j ∏ (−1/t_i)^{x_i}` in the frame at the incoming point
  (the degrees cancel because `∑_{j(i)=j} x_i = s_j`); the product of the ratios over the
  nodes is the formula.
- If the pair is also a corner blow-up `f` of a cycle pair `(Y_0, D_0)`, these formulas
  compute the form and the period of `D_0^⊥` through `Φ ∘ f^*`.

**Checks.**
- *Three collinear points.* `Ȳ = ℙ²` with `u = (1,0), (0,1), (−1,−1)`, so
  `D̄_1 = {X_1 = 0}`, `D̄_2 = {X_2 = 0}`, `D̄_3 = {X_0 = 0}` and
  `χ_1 = X_2/X_0`, `χ_2 = X_0/X_1`, `χ_3 = X_1/X_2`. Blow up the three points where the line
  `αX_0 + βX_1 + γX_2 = 0` meets the sides: `t = (−α/γ, −β/α, −γ/β)` and
  `∏ (−1/t_i) = (γ/α)(α/β)(β/γ) = 1`, as it must be, since `h − E_1 − E_2 − E_3` is the class
  of the strict transform of the line, a `(−2)`-curve disjoint from `D` (§7.3). Without the
  sign the product is `−1`.
- *Two points on one component.* `x = (−1, 1)` is `Φ(E_1 − E_2)` and the period is
  `t_1/t_2`, in agreement with `λ(𝒪_D(p_1 − p_2)) = z(p_2)/z(p_1)` for `z = 1/χ_j`; it is `1`
  exactly when the centres coincide, when `E_1 − E_2` is a `(−2)`-curve.
- The formula is invariant under the torus: `τ ∈ T` multiplies `t_i` by `τ^{m_{j(i)}}`, and
  `∏ τ^{−x_i m_{j(i)}} = τ^{−det(Vx, −)} = 1`.
- With the coordinate `z_j = 1/χ_j` that vanishes at the incoming point the formula reads
  `∏ (−z_{j(i)}(p_i))^{x_i}`.

*Needs:* §6.1, §7.1, §7.2, §7.3; AnalyticToricGeometryPartII §0.5 (character frames of an
invariant line bundle).

### 7.5 Families with prescribed centres and prescribed periods

Fix the fan, the map `j : {1, …, m} → {1, …, n}` and the order of the blow-ups (a
*combinatorial type*), and let `B = ∏_i (D̄_{j(i)} ∖ nodes) ≅ 𝔾_m^m` with coordinates `t_i`.
Prove (Gross–Hacking–Keel, Moduli, Proposition 2.9 and Construction 5.7; Friedman, Theorem
3.17):

- **Blow-up of a section.** Let `T` be a scheme, `S → T` smooth and separated of relative
  dimension two and `p : T → S` a section; since `S → T` is separated, `p` is a closed
  immersion, with ideal `ℐ_p`. Then the blow-up `Bl_p S` is smooth over `T`, its
  exceptional divisor is a `ℙ¹`-bundle over `T`, and for every morphism `T′ → T`, flat or not,
  `Bl_p S ×_T T′ = Bl_{p′}(S ×_T T′)` for the pulled back section `p′`. Route: locally
  `ℐ_p = (x, y)` for relative étale coordinates, the quotients `𝒪_S/ℐ_p^N` are free over `𝒪_T`
  on the monomials of degree `< N`, so `ℐ_p^N ⊗ 𝒪_{T′} = ℐ_{p′}^N` and the Rees algebra
  commutes with base change; the charts are `𝒪_S[v]/(y − xv)` and `𝒪_S[u]/(x − uy)`. The
  comparison of Tau Ceti (`TauCeti/AlgebraicGeometry/Blowup/BaseChange.lean`) assumes a flat
  base change and does not cover the passage to a closed fibre.
- There is a smooth projective morphism `𝒴 → B` with a relative effective Cartier divisor
  `𝒟 ≅ B × D̄`, obtained from `B × Ȳ` by blowing up successively the tautological sections
  (each on the strict transform of the boundary, so that coinciding centres are allowed); its
  fibre over `t` is the composite of interior blow-ups with centres `t`, and its formation
  commutes with every base change (blow-up of a section).
- `Pic(𝒴) = Pic(Ȳ) ⊕ ℤ^m` restricts isomorphically to the Picard group of every fibre, and
  identifies all the lattices `D^⊥` with `ker V`.
- The period of the fibre over `t` is `x ↦ ∏ (−1/t_i)^{x_i}`. The torus `T = Hom(M, 𝔾_m)` acts
  on `B = Hom(ℤ^m, 𝔾_m)` through the homomorphism `T → B` dual to `e_i ↦ m_{j(i)}`, that is, to
  `V` followed by the isomorphism `N ≅ M`, `u ↦ det(u, −)`. Its image is the torus
  `T_V = Hom(V(ℤ^m), 𝔾_m) ⊆ B` and its kernel is the diagonalisable group scheme
  `Δ_V = Hom(N/V(ℤ^m), 𝔾_m)`, the stabiliser of every point of `B`; `Δ_V` is not reduced when
  `char k` divides the order of the torsion of `N/V(ℤ^m)`. The period map
  `B → Hom(ker V, 𝔾_m)` is a surjective homomorphism of tori with kernel `T_V`, followed by a
  translation; so its fibres are the orbits of `T_V`, which are the orbits of `T` over an
  algebraically closed field. Every character `ker V → k^×` is the period of a fibre over a
  `k`-point, and the `k`-points with a given period form a torsor under
  `T_V(k) = Hom(V(ℤ^m), k^×)` (the sequence `0 → ker V → ℤ^m → V(ℤ^m) → 0` splits).
- **Marked isomorphisms.** Two fibres over `t, t′ ∈ B(k)` are isomorphic as cycle pairs,
  compatibly with the classes `E_i` and `π^*Pic(Ȳ)`, if and only if `t′ = τ · t` for some
  `τ ∈ T(k)`, and the isomorphisms then form a torsor under `Δ_V(k) = Hom(N/V(ℤ^m), k^×)`
  (Gross–Hacking–Keel, Moduli, Proposition 2.6 and Corollary 2.10, over `ℂ`). Route: a marked
  isomorphism commutes with the contractions defined by `π^*H` for `H` very ample on `Ȳ`, so
  it descends to an automorphism of `Ȳ` that preserves every boundary component and carries
  the `i`-th centre to the `i`-th centre; such an automorphism is the action of an element of
  `T(k)`, because it induces on the cocharacter lattice a linear map fixing every ray.
- **Rational orbits.** The `T(k)`-orbits in a `T_V(k)`-orbit are a torsor under the cokernel of
  `T(k) → T_V(k)`, which is `Ext¹_ℤ(N/V(ℤ^m), k^×)`: the product of the groups
  `k^×/(k^×)^d` over the elementary divisors `d > 1` of `V`. So two fibres over `k`-points with
  the same period are isomorphic over a finite extension of `k`, and are isomorphic over `k`
  for all `t, t′` exactly when this group vanishes: for instance when `k` is algebraically
  closed (of any characteristic, `k^×` being divisible), or when `V(ℤ^m)` is saturated in `N`.
- **Relative contraction.** Let `T` be a noetherian scheme, `g : 𝒲 → T` smooth and projective
  of relative dimension two, and `F ⊂ 𝒲` a relative effective Cartier divisor that is a
  `ℙ¹`-bundle over `T` and has self-intersection `−1` in every fibre. Then there are a smooth
  projective `g′ : 𝒲′ → T` of relative dimension two, a section `q` of `g′` and a `T`-morphism
  `b : 𝒲 → 𝒲′` that identifies `𝒲` with the blow-up of `q` and `F` with its exceptional
  divisor; `(𝒲′, q, b)` is unique up to unique isomorphism and its formation commutes with
  every base change. The contraction theorem of §5.1 does not give this: it contracts a curve
  contained in one fibre, and `F` has dimension `dim T + 1` and dominates `T`. Route, Zariski
  locally on `T` (the results glue by uniqueness): take `H` relatively very ample, let
  `a = H · F_t > 0`, locally constant, and `L = H + aF`. For `N` large and `0 ≤ l ≤ Na` the
  sheaf `H^N(lF)` has vanishing higher cohomology on every fibre and is generated by its
  sections on every fibre: this holds for `l = 0` by relative Serre vanishing, and the step
  from `l − 1` to `l` is the sequence `0 → H^N((l − 1)F) → H^N(lF) → H^N(lF)|_F → 0`, whose
  third term is `𝒪_{ℙ¹}(Na − l)` on a fibre, of nonnegative degree. So `g_*L^N` is locally free
  and commutes with every base change (JacobianChallenge §C.2), `L^N` is generated relative to
  `T`, and `L` has degree `0` on `F_t` and positive degree on every other curve of a fibre
  (`H · C > 0`, `F · C ≥ 0`). Fix such an `N`, let `T = Spec R`, and put
  `A = R ⊕ ⊕_{k ≥ 1} A_k` with `A_k = H⁰(𝒲, L^{kN})`, a graded `R`-algebra whose pieces are
  finite projective `R`-modules, and `𝒲′ = Proj A` (the relative Proj of
  SchemeAndStackFoundations §0.3 and StableReduction §2.5). Four properties of `𝒲′` are
  needed, and cohomology and base change alone gives none of them. *Finite generation and
  projectivity:* the sections of `L^N` define a `T`-morphism `φ : 𝒲 → ℙ(A_1)` with
  `φ^*𝒪(1) = L^N`; let `𝒲 → 𝒲″ → ℙ(A_1)` be its Stein factorisation, `c : 𝒲 → 𝒲″` with
  `c_*𝒪_𝒲 = 𝒪_{𝒲″}` and `𝒲″` finite over `ℙ(A_1)`, and `M` the pullback of `𝒪(1)` to `𝒲″`,
  ample, with `c^*M = L^N`. By the projection formula `A_k = H⁰(𝒲″, M^k)`, so `A` is, in
  positive degrees, the module of twisted sections of the coherent sheaf `φ_*𝒪_𝒲` on
  `ℙ(A_1)`, which is finitely generated over `Sym_R A_1`; hence `A` is a finitely generated
  `R`-algebra, and `Proj A = 𝒲″` is projective over `T`, with `b = c`. *Flatness:* `𝒲′` is
  covered by the affine opens `D_+(s)`, `s ∈ A_k`, `k ≥ 1`, whose rings
  `A_{(s)} = colim_j A_{jk}` (transition maps multiplication by `s`) are filtered colimits of
  flat `R`-modules, hence flat. *Base change:* for every `R → R′`, flat or not,
  `A ⊗_R R′` is the algebra of the base-changed family, piece by piece (cohomology and base
  change for `L^{kN}`), and `Proj(A ⊗_R R′) = Proj(A) ×_R R′` with no flatness or finiteness
  hypothesis (SchemeAndStackFoundations §0.3; StableReduction §2.5); so the formation of
  `𝒲′` commutes with every base change, and its fibre at `t` is
  `Proj ⊕_k H⁰(𝒲_t, L_t^{kN})`. *Fibres:* on a fibre `L_t` is the pullback of
  an ample class from the contraction of `F_t` (§5.1: `Pic(𝒲_t) = b_t^*Pic ⊕ ℤF_t` and
  `L_t · F_t = 0`; ampleness by Nakai–Moishezon), and `b_{t*}𝒪 = 𝒪`, so the section ring of
  `L_t^N` is that of the ample class and `𝒲′_t` is that contraction. So `𝒲′` is projective
  and flat over `T` with smooth fibres, hence smooth. *The section:* that `b` maps each fibre of
  `g_F : F → T` to a point does not suffice, because the factorisation must hold on the scheme
  `F`, nilpotents of `T` included. It is the rigidity of contractions
  (AlgebraicModuliForArithmeticGeometryPartII §3.2) applied over `T` to the contraction
  `g_F : F → T` and the `T`-morphism `b|_F : F → 𝒲′`: `g_F` is proper with
  `g_{F*}𝒪_F = 𝒪_T` (a `ℙ¹`-bundle), `𝒲′` is proper over `T`, and the only integral curves in
  the fibres of `g_F` are the lines `F_t`, which `b` maps to points because `b^*M = L^N` has
  degree zero on them and `M` is ample. So there is a unique `T`-morphism `q : T → 𝒲′`, a
  section of `g′`, with `b|_F = q ∘ g_F` as morphisms of schemes. (A direct route: `L^N|_F` is
  the pullback of the line bundle `𝒩 = g_{F*}(L^N|_F)` of `T`, so the surjection
  `A_1 ⊗ 𝒪_F → L^N|_F` defining `φ|_F` is the pullback of a surjection `A_1 ⊗ 𝒪_T → 𝒩`, a
  section `ψ` of `ℙ(A_1)`; and a `T`-morphism from `F` to the finite `T`-scheme
  `𝒲″ ×_{ℙ(A_1), ψ} T = Spec 𝒜` is an algebra map `𝒜 → g_{F*}𝒪_F = 𝒪_T`, that is, a section
  followed by `g_F`.) *The blow-up:* since `F` lies in `b^{-1}(q(T))` as a scheme, the image
  `𝒥` of `b^*ℐ_q → 𝒪_𝒲` is contained in `𝒪(−F)`. The formation of `ℐ_q` and of `𝒪(−F)`
  commutes with restriction to a fibre (`q(T)` and `F` are flat over `T`), and on the fibre
  over `t` the map `b_t^*ℐ_{q(t)} → 𝒪(−F_t)` is surjective (§5.1: `b_t` is the blow-up of
  `q(t)`); so the cokernel of `b^*ℐ_q → 𝒪(−F)`, a coherent sheaf with proper support, vanishes
  on every fibre, hence vanishes (Nakayama), and `𝒥 = 𝒪(−F)` is invertible. The universal
  property of the blow-up then gives a `T`-morphism from `𝒲` to the blow-up of `q` (blow-up of
  a section, above), which is an isomorphism because it is one on every fibre and both sides
  are flat and proper over `T`.
- *Relative corner contraction.* If a boundary component of the fibres has self-intersection
  `−1` and `n ≥ 2`, the corresponding divisor of `𝒴`, isomorphic to `B × ℙ¹`, is contracted
  over `B` by the relative contraction, giving a family of cycle pairs with `n − 1` components
  of which `𝒴` is the family of corner blow-ups; the lattices `D^⊥` and the periods are
  unchanged (§7.3).

**Checks.**
- `m = 3` points on the three sides of the triangle: `B = 𝔾_m³`, `ker V = ℤ(1,1,1)`, period
  `−1/(t_1 t_2 t_3)`; the fibres of the period map are the orbits of `T = 𝔾_m²`, and the pair
  has a `(−2)`-curve exactly over `t_1 t_2 t_3 = −1`.
- `m = 1`, or `m = 2` with centres on two adjacent components: `ker V = 0`, `V(ℤ^m)` is
  saturated, one `T(k)`-orbit, all fibres isomorphic over every field.
- Two centres on distinct components can carry a period: on the square `ℙ¹ × ℙ¹` with centres
  on the opposite components of rays `(1, 0)` and `(−1, 0)`, `V(x, y) = (x − y, 0)`,
  `ker V = ℤ(1, 1)` and the period is `1/(t_1 t_2)`; over `ℚ` the centres `(1, 1)` and `(1, 2)`
  give periods `1` and `1/2`, a nontrivial family.
- Geometric and rational orbits differ. On the Hirzebruch surface with rays
  `(1, 0), (0, 1), (−1, 2), (0, −1)` over `ℝ`, blow up one point on the first and one on the
  third component: `V` has determinant `2`, `ker V = 0`, so all periods agree, and
  `τ = (a, b) ∈ T(ℝ)` multiplies `(t_1, t_3)` by `(b, a^{-2} b^{-1})`, whose product `a^{-2}` is
  positive. The centres `(1, 1)` and `(1, −1)` are in one orbit over `ℂ` and in different
  orbits over `ℝ`, and `Ext¹(ℤ/2, ℝ^×) = ℝ^×/ℝ^{×2}` has order two.
- The family over the diagonal `t_1 = t_2` of two centres on one component has fibres with an
  infinitely near centre; the class `E_1 − E_2` is effective there and nowhere else.
- Blow-up of a section over the dual numbers `A = k[ε]/(ε²)`: for the section with ideal
  `(x, y)` of `𝔸²_A` the two charts are `A[x, v]` and `A[u, y]`, and modulo `ε` they are
  `k[x, v]` and `k[u, y]`, the charts of the blow-up of the closed fibre; `A → k` is not flat.
- Separatedness is needed for the section to have an ideal. Over `T = 𝔸¹_t` glue two copies
  of `𝔸²_T` along the inverse image of `t ≠ 0`: a smooth morphism of relative dimension two
  that is not separated. The zero section of the first copy is not closed: its closure
  contains the origin of the second copy over `t = 0`. All sections used in §7.5 and §10.2 are
  sections of separated morphisms.
- Relative contraction on a product: `ℙ²_B` blown up at a constant vertex of the triangle,
  `B = 𝔾_m`. The exceptional divisor `F = B × ℙ¹` has dimension two and lies in no fibre. With
  `h` the pullback of a line, `H = 2h − F` is relatively ample, `H · F_t = 1`, and
  `L = H + F = 2h` is the pullback of `𝒪(2)` from `ℙ²_B`, of degree zero on `F_t`: its sections
  contract all of `F` onto the constant section. Here `A_k` is the module of forms of degree
  `2kN` in three variables with coefficients in the base ring, free of rank
  `(2kN + 1)(2kN + 2)/2`, and `Proj A` is `ℙ²` over the base (a Veronese subring of the
  polynomial ring); after the non-flat base change from the dual numbers to their residue
  field the pieces are the forms over the field and `Proj` is the plane over the field. The
  identification of the fibre uses the graded algebra, not only the ranks of the `A_k`.
- The section is determined on the scheme `F`, not by the images of points. Over
  `A = k[ε]/(ε²)` the sections `(x, y) = (0, 0)` and `(ε, 0)` of `𝔸²_A` have the same image on
  the closed fibre and the different ideals `(x, y)` and `(x − ε, y)`. If `𝒲` is the blow-up
  of the second, the factorisation of `b|_F` returns the section `(ε, 0)`: `b^*(x − ε)` and
  `b^*y` vanish on `F`, while `b^*x` restricts to `ε ≠ 0` on `F`.

*Needs:* §5.1, §6.2, §7.2, §7.4; Tau Ceti blow-ups
(`TauCeti/AlgebraicGeometry/Blowup/`); Mathlib `AlgebraicGeometry.Smooth`; for the relative
contraction, JacobianChallenge §C.2 (cohomology and base change), SchemeAndStackFoundations
§0.3 and StableReduction §2.5 (the relative Proj of a graded quasi-coherent algebra, its
affine charts, its arbitrary base change and its Veronese subalgebras), and
SchemeAndStackFoundations §2.6 (relative Serre vanishing, finiteness of the module of
twisted sections of a coherent sheaf on a projective space), §4.9 (Stein factorisation),
§5.10 (Nakai–Moishezon), and AlgebraicModuliForArithmeticGeometryPartII §3.2 (rigidity: the
factorisation of `b|_F` through a section).

### 7.6 Cones, the nef cone and the reflection group

Let `k` be algebraically closed and `(Y, D)` a cycle pair. Define (Gross–Hacking–Keel, Moduli,
Definitions 1.4 and 1.7): `C⁺`, the component of `{x ∈ Pic(Y)_ℝ : x² > 0}` containing the
ample classes; `M̃`, the set of classes `E` with `E² = K_Y · E = −1` and `E · H > 0` for an
ample `H`; `C⁺⁺ ⊆ C⁺`, defined by `x · E ≥ 0` for all `E ∈ M̃`; `C⁺⁺_D ⊆ C⁺⁺`, defined by
`x · D_i ≥ 0` for all `i`; `Δ_Y`, the set of classes of `(−2)`-curves not contained in `D`
(they are disjoint from `D`, since `K · C = 0`); `W_Y`, the group generated by the reflections
`s_α(β) = β + (α · β)α`, `α ∈ Δ_Y`.

Use the square and hyperplane criterion of Gross–Hacking–Keel, Moduli, Theorem 3.1,
and impose trivial period as in Lemma 3.3 and Proposition 3.4 to define the roots of
the given pair. Definition 1.6 of that source uses deformation to define the ambient root set.
Here the set attached to `(Y, D)` is
`Φ_Y = {α ∈ D^⊥ : α² = −2, φ_Y(α) = 1, α^⊥ meets the interior of C⁺⁺_D}`. Prove:

- For a class `E` with `E² = K · E = −1` the following are equivalent: `E` is effective;
  `E · H > 0` for some nef class `H`; `E · H > 0` for every ample class `H`. So `M̃` does not
  depend on the ample class `H` (Gross–Hacking–Keel, Moduli, Lemma 2.13). Route:
  `χ(𝒪(E)) = 1`, so `E` or `K − E` is effective, and `(K − E) · H = −D · H − E · H < 0` when
  `H` is nef with `E · H > 0`. An effective `E` can have `E · H = 0` for a nef and big `H`, so
  positivity against every nef and big class is not a criterion.
- An integral curve of negative square is a `(−1)`-curve not in `D`, a `(−2)`-curve disjoint
  from `D`, or a component of `D`; the nef cone is the set of `x` in the closure of `C⁺⁺_D`
  with `x · α ≥ 0` for all `α ∈ Δ_Y` (Lemmas 2.14 and 2.15; Friedman, Lemma 4.5 and
  Corollary 4.6).
- `W_Y` fixes the classes `[D_i]` and `K_Y`, preserves `M̃`, `C⁺⁺`, `C⁺⁺_D` and `φ_Y`. Route for
  `M̃`: for `α = [C]` and an ample `A`, the class `H′ = A + ½(A · C)C` is nef and big with
  `H′ · C = 0` and vanishes on no other curve. For `E ∈ M̃`, `s_α(E) · H′ = E · H′ ≥ 0`, with
  equality only if the effective class `E` is a multiple of `C`, which is impossible because
  `K · C = 0` and `K · E = −1`. So `s_α(E) · H′ > 0` for the nef class `H′`, and `s_α(E)` is
  effective by the criterion above.
- The closed set `𝒩 = {x ∈ C⁺⁺_D : x · α ≥ 0 for all α ∈ Δ_Y}` is a fundamental domain for
  `W_Y` acting on `C⁺⁺_D`, and `W_Y` acts simply transitively on its translates
  (Gross–Hacking–Keel, Moduli, Theorem 3.2). Route: an orbit of an integral class reaches `𝒩`
  by minimising the degree against an ample class; simple transitivity is the sign theorem
  for the geometric representation of the Coxeter system `(W_Y, {s_α})`.
- `Φ_Y = W_Y · Δ_Y` (Gross–Hacking–Keel, Moduli, Lemma 3.3 and Proposition 3.4). Route for
  `⊆`: let `α ∈ Φ_Y` and `x` in the interior of `C⁺⁺_D` with `x · α = 0`. Since `W_Y`
  preserves `D^⊥`, the form, `φ_Y`, the classes `[D_i]` and `C⁺⁺_D`, one may replace `(α, x)`
  by `(wα, wx)` for the `w ∈ W_Y` with `wx ∈ 𝒩`; then `x` is nef and big, and `x · D_i > 0` for
  every `i`, so `x · D > 0`. *One of `α`, `−α` is effective* (Gross–Hacking–Keel, Moduli,
  Lemma 3.3). Riemann–Roch alone does not give this, since
  `χ(𝒪(±α)) = 1 + ½(α² ∓ α · K_Y) = 0` (as `α · K_Y = −α · D = 0`); the argument uses the
  period. First `h⁰(𝒪(α − D)) = 0`, because an effective divisor of that class would have
  degree `x · (α − D) = −x · D < 0` against the nef class `x`. Suppose `h⁰(𝒪(α)) = 0`. As
  `φ_Y(α) = 1`, the restriction `𝒪(α)|_D` is trivial, and the cohomology sequence of
  `0 → 𝒪(α − D) → 𝒪(α) → 𝒪_D → 0` embeds `H⁰(𝒪_D) = k` into `H¹(𝒪(α − D))`. By Serre duality
  with `K_Y = −D`, `h¹(𝒪(−α)) = h¹(𝒪(α − D)) > 0` and `h²(𝒪(−α)) = h⁰(𝒪(α − D)) = 0`, so
  `h⁰(𝒪(−α)) = χ(𝒪(−α)) + h¹(𝒪(−α)) = h¹(𝒪(−α)) > 0`. So `±α` is the class of a nonzero
  effective divisor `A` with `x · A = 0`; its components are orthogonal to the nef and big
  class `x`, hence of negative square, they are not components of `D` (`x · D_i > 0`) and not
  `(−1)`-curves (`x · E > 0` for `E ∈ M̃` in the interior), so they are `(−2)`-curves
  disjoint from `D`, and they span a negative definite even lattice. The support of the
  effective divisor `A` of class `±α` is connected: if `A = A_1 + A_2` with `A_1, A_2` nonzero
  effective and of disjoint supports, then `A_1 · A_2 = 0` and each `A_i² ≤ −2`, so
  `A² ≤ −4`, against `A² = −2`. The curves of a connected support form an irreducible root
  system of type `A`, `D` or `E`. After reversing the form, `±α` has square two, so it is a
  root by `TauCeti.DynkinType.norm_rootLattice_eq_two_iff`. The Weyl group of an irreducible
  simply laced system acts transitively on its roots (RootSystems §§4.1–4.2, by reflection
  to the highest root and by changing the sign of a root by its reflection). Thus `α` lies in
  the orbit of a component class under the subgroup of `W_Y` generated by these curves.

**Checks.**
- `ℙ²` blown up at one point of each side of the triangle, the three points collinear:
  `Δ_Y = {h − E_1 − E_2 − E_3}`, `W_Y` has order two, and the reflection exchanges `E_1` with
  `h − E_2 − E_3`, both in `M̃`. If the points are not collinear, `Δ_Y = ∅`, `W_Y = 1` and
  `Φ_Y = ∅` although the class has square `−2`: its period is not `1`. For
  `α = h − E_1 − E_2 − E_3` both `χ(𝒪(α))` and `χ(𝒪(−α))` are `1 + ½(−2) = 0` in the collinear
  and in the noncollinear case, so Riemann–Roch does not separate them: in the collinear case
  `𝒪(α)|_D` is trivial and the section `1` of `𝒪_D` drives the argument (and `α` is the class
  of the line); in the noncollinear case the restriction is a nontrivial bundle of degree zero
  on every component, with no nonzero section, and neither `α` nor `−α` is effective
  (`(−α) · h = −1`, and no line passes through the three points).
- A toric pair: `D^⊥ = 0`, `Δ_Y = ∅`, the nef cone is cut out by the `D_i` alone.
- Connected support is what gives one orbit: in the negative definite lattice `A_1 ⊕ A_1`
  with simple roots `a, b` the vectors of square `−2` are `±a, ±b`, in two orbits `{a, −a}` and
  `{b, −b}` of the Weyl group; an effective class supported on both disjoint curves, such as
  `a + b`, has square `−4`, so it is not a class of square `−2`.
- `−E` for `E ∈ M̃` has square `−1` and `K · (−E) = +1`: it is excluded by the degree against
  `K`, before any positivity condition. The condition `E · H > 0` matters for classes such as
  `K − E` on a pair with `K² = −2`: then `(K − E)² = K² + 2 − 1 = −1`,
  `K · (K − E) = K² + 1 = −1`, and `(K − E) · H = −D · H − E · H < 0`, so `K − E` is not
  effective and not in `M̃`.
- Which positivity: blow up a smooth point of a side of the triangle, with exceptional curve
  `E` and `h` the pullback of a line. `E` is effective, `E · h = 0` for the nef and big class
  `h`, and `E · (2h − E) = 1` for the ample class `2h − E`. So `E ∈ M̃` is detected by some nef
  class and by every ample class, and not by every nef and big class.

*Needs:* §6.2, §7.3; SchemeAndStackFoundations §2.20 (Serre duality on a smooth projective
surface) and §5.10 (Riemann–Roch, Hodge index, Nakai–Moishezon); RootSystems §§1.1–1.3,
§3.1 and §§4.1–4.2; `TauCeti.DynkinType.norm_rootLattice_eq_two_iff`.

### 7.7 The Torelli theorems

Let `k` be algebraically closed, of any characteristic, let `(Y_1, D)` and `(Y_2, D)` be cycle
pairs with the same number `n` of boundary components, and let `μ : Pic(Y_1) → Pic(Y_2)` be an
isometry. Prove (Gross–Hacking–Keel, Moduli, Theorem 1.8, stated there over `ℂ`; Looijenga,
Chapter I, Theorem (5.3), for negative definite boundaries with `n ≤ 5`):

- **Global Torelli.** `μ = f^*` for an isomorphism of oriented pairs `f : (Y_2, D) → (Y_1, D)`
  if and only if (1) `μ([D_i]) = [D_i]` for all `i`, (2) `μ(C⁺⁺) = C⁺⁺`, (3)
  `μ(Δ_{Y_1}) = Δ_{Y_2}`, (4) `φ_{Y_2} ∘ μ = φ_{Y_1}` on `D^⊥`. The isomorphisms `f` with
  `f^* = μ` form a torsor under `Hom(N′, 𝔾_m)(k)`, `N′` the cokernel of
  `Pic(Y_1) → ℤ^n`, `L ↦ (L · D_i)_i`.
- **Weak Torelli.** There is `g ∈ W_{Y_1}` with `μ ∘ g = f^*` for an isomorphism of oriented
  pairs if and only if (1), (2) and (4) hold; `g` is then unique.

**The dihedral form.** The two theorems above are the case of the identity of the following
statements, in which the boundary cycles are matched only up to the symmetries of a cycle. The
*dihedral group* of the cycle with `n` components is the set of pairs `δ = (c, ε)` with
`c ∈ ℤ/n` and `ε ∈ {1, −1}`, acting on indices by `δ(i) = εi + c`, with the product
`(c, ε)(c′, ε′) = (c + εc′, εε′)` (the composition of these affine maps; the pairs, not the
maps of indices, are the elements); it has `2n` elements for every `n ≥ 1`. The elements with `ε = 1` are the
*rotations*, the others the *reflections*. For an oriented cycle pair `(Y, D)` define the
oriented cycle pair `(Y, D)^δ` on the same surface with the same boundary divisor: for
`ε = 1`, `D^δ_i = D_{i+c}`, `a^δ_i = a_{i+c}`, `b^δ_i = b_{i+c}`, so that `ν^δ_i = ν_{i+c}`; for
`ε = −1`, `D^δ_i = D_{c−i}`, `a^δ_i = b_{c−i}`, `b^δ_i = a_{c−i}`, so that the node of `b^δ_i`
and `a^δ_{i+1}` is `ν^δ_i = ν_{c−i−1}`. For `n ≤ 2` the group does not act faithfully on the
components (for `n = 1` the reflection exchanges the two branch points of the one component;
for `n = 2` the reflection `(0, −1)` fixes both components and exchanges the two nodes), and
for `n ≤ 4` distinct components can have the same class (the three sides of the triangle in
`ℙ²`; two opposite sides of the toric square `ℙ¹ × ℙ¹`), so `δ` is part of the data and is not
read off from the classes. For `n ≥ 5` the classes are pairwise distinct: for two components
there is a third meeting exactly one of them (in the pentagon of Layer 6, `D_1 · D_4 = 0` and
`D_3 · D_4 = 1`). An isomorphism of surfaces `f : Y_2 → Y_1` *induces `δ`* if it is an
isomorphism of oriented pairs `(Y_2, D) → (Y_1, D)^δ`: `f(D_{2,i}) = D_{1,δ(i)}`, compatibly
with incoming and outgoing points as relabelled. Prove:

- The pairs `(Y, D)` and `(Y, D)^δ` have the same `Pic(Y)`, `D^⊥`, `C⁺⁺`, `Δ_Y`, `Φ_Y` and
  `W_Y`, and `φ_{(Y, D)^δ} = φ_Y^ε` on `D^⊥`: a rotation leaves the period unchanged and a
  reflection inverts it. Route: the identification `λ : Pic⁰(D) → k^×` of §6.1 is a product
  over the nodes of the ratios (value at the incoming point of the next component)/(value at
  the outgoing point); a rotation permutes the factors, and a reflection exchanges numerator
  and denominator in every factor.
- **Global Torelli, dihedral form.** For `δ = (c, ε)`: `μ = f^*` for an isomorphism
  `f : Y_2 → Y_1` inducing `δ` if and only if (1_δ) `μ([D_{1,δ(i)}]) = [D_{2,i}]` for all `i`,
  (2) `μ(C⁺⁺) = C⁺⁺`, (3) `μ(Δ_{Y_1}) = Δ_{Y_2}`, (4_δ) `φ_{Y_2} ∘ μ = φ_{Y_1}^ε` on `D^⊥`. The
  isomorphisms inducing `δ` with `f^* = μ` form a torsor under `Hom(N′, 𝔾_m)(k)`. Such an `f`
  preserves the orientations of the two boundary cycles exactly when `δ` is a rotation.
- **Weak Torelli, dihedral form.** For `δ = (c, ε)` there is `g ∈ W_{Y_1}` with `μ ∘ g = f^*`
  for an isomorphism `f` inducing `δ` if and only if (1_δ), (2) and (4_δ) hold; `g` is then
  unique.

Route: apply the two theorems above to the oriented pairs `(Y_1, D)^δ` and `(Y_2, D)`. An
isomorphism of oriented pairs between them is by definition an `f` inducing `δ`; condition (1)
for them is (1_δ); conditions (2) and (3) are unchanged, and (4) is (4_δ), by the first item;
the group `N′` of `(Y_1, D)^δ` is that of `(Y_1, D)` with the coordinates of `ℤ^n` permuted.
The isometries of §8.3 that rotate the cycle are the case `ε = 1` of this form.

Route for the global theorem. The four conditions are unchanged by simultaneous corner
blow-ups of both pairs (§7.3), so by §6.5 one may fix an ordered toric contraction
`π_1 : Y_1 → Ȳ_1` and read it as lattice data in `Pic(Y_1)`: the total exceptional classes
`E_1, …, E_Q` and the classes of the irreducible components of the contracted curves. Transfer
these data to `Pic(Y_2)` by `μ`. Conditions (1), (2) and (3) say, through the description of
the nef cone and of the negative curves in §7.6, that `μ` matches the classes of interior
`(−1)`-curves and of `(−2)`-curves disjoint from the boundary on the two surfaces (the cone of
curves is dual to the nef cone, and its extremal rays of negative square are spanned by the
integral curves of negative square); so the
transferred classes are classes of curves on `Y_2`, forming a configuration with the same
intersection numbers. This configuration is contracted from its `(−1)` ends by §5.1, in the
order given by `π_1`. The pair so obtained has `e(U) = 0`, so it is toric (§6.5), and its
boundary squares are those of `Ȳ_1`, so its fan is the fan of `Ȳ_1` by the recurrence
`u_{j−1} + u_{j+1} = c_j u_j` of §7.1. Now `Y_1` and `Y_2` are two fibres of the family of
§7.5 for one combinatorial type, with the same period by (4), and the marked-isomorphism
statement of §7.5 gives `f` over `k`. The map `T(k) → T_V(k)` used there is surjective because
`k^×` is divisible, also when the map has an inseparable part. The isomorphism descends
through the corner blow-ups by §6.4. The toric criterion used in the contraction argument
uses the compactly supported ℓ-adic Euler characteristic of §6.2.

For the weak theorem, conditions (1), (2) and (4) identify the sets `Φ_{Y_i}` as defined in
§7.6 by the lattice, cone and period. The equality `Φ_Y = W_Y · Δ_Y` in that section uses
the restriction to `D`, Riemann–Roch and Serre duality over `k`. Hence `μ` carries Weyl
chambers to Weyl chambers, and simple transitivity gives the unique `g` for which (3) holds.

**Checks.**
- Toric pairs with `μ = id`: `N′ = N` and the torsor is the torus `T(k)`, the automorphisms of
  a toric pair acting trivially on the Picard group.
- `ℙ²` blown up at one point on each side, collinear and not collinear: the isometry matching
  `h, E_1, E_2, E_3` satisfies (1) and (2) and fails (4) (periods `1` and `≠ 1`); the surfaces
  are not isomorphic as pairs, one having a `(−2)`-curve.
- Condition (3) is needed: on the collinear surface the reflection in
  `h − E_1 − E_2 − E_3` satisfies (1), (2), (4) and maps `Δ_Y` to `−Δ_Y`; it is not induced by
  an automorphism (it does not preserve effectivity), and the weak theorem returns `g` equal
  to the reflection and `f` the identity.
- Condition (2) cannot be replaced by `μ(C⁺) = C⁺` in general (Gross–Hacking–Keel, Moduli,
  Remark 1.10).
- A reflection inverts the period. With the coordinate `z` of the Conventions on `D_i` (`0`
  at the incoming and `∞` at the outgoing point), `λ(𝒪_D(q − p)) = z(p)/z(q)`; for the reversed
  orientation the coordinate is `1/z` and the value is `z(q)/z(p)`, the inverse.
- The dihedral form on a blow-up of the triangle. On `ℙ²` with the triangle `xyz = 0` blow up
  `p_1 = (0 : 1 : −a)`, `p_2 = (−b : 0 : 1)`, `p_3 = (1 : −c : 0)`, `a, b, c ∈ k^×`; the points
  are collinear exactly when `abc = 1` (the determinant of the three coordinate vectors is
  `1 − abc`). In the chart of §7.4 with `(X_0, X_1, X_2) = (x, y, z)` the positive characters
  take the values `−1/a`, `−1/b`, `−1/c` at `p_1`, `p_2`, `p_3` (on `x = 0`, `y = 0`, `z = 0`
  they are `y/z`, `z/x`, `x/y`), so the period of `α = h − E_1 − E_2 − E_3` is `t = abc`. The
  exchange `x ↔ y` of
  the plane maps the triangle to itself, exchanging two sides and fixing the third (a
  reflection `δ`), and maps the three points to the points with parameters
  `(a′, b′, c′) = (1/b, 1/a, 1/c)`, of product `1/(abc)`. So it is an isomorphism from the
  surface `Y_t` to a surface `Y_{1/t}` inducing a reflection; its pullback `μ` exchanges `E_1`
  and `E_2`, fixes `h`, `E_3` and `α`, and (4_δ) holds as `1/t = t^{-1}`. Read without the
  inversion, (4) would ask `1/t = t`, which fails for `t ≠ ±1` although the isomorphism
  exists.
- `δ` is not determined by `μ`. On `ℙ¹ × ℙ¹` with the toric boundary, opposite components have
  equal classes and `D^⊥ = 0`. The identity isometry satisfies (1_δ), (2), (3), (4_δ) for the
  identity, for the rotation by two and for the two reflections fixing a pair of opposite
  components, and for no other `δ` (a rotation by one would need a fibre class of one ruling
  to equal one of the other); the corresponding isomorphisms are the torus elements,
  `(x, y) ↦ (1/x, 1/y)`, and `(x, y) ↦ (1/x, y)`, `(x, y) ↦ (x, 1/y)` composed with torus
  elements, all acting trivially on the Picard group.
- `n = 1`: the dihedral group has two elements and both act trivially on the one class
  `[D_1]`; conditions (1_δ) coincide, and (4_δ) distinguishes them unless the period has values
  in `{±1}`.

*Needs:* §6.2, §6.5, §7.2 to §7.6.

### 7.8 The local period theorem

Let `k` be algebraically closed of characteristic zero and `(Y, D)` a cycle pair. Let
`T_Y(−log D)` be the dual of `Ω¹_Y(log D)` and `Def_{(Y,D)}` the functor, on local Artinian
`k`-algebras `A` with residue field `k`, of deformations of `Y` over `A` together with a
relative Cartier divisor restricting to `D` that is étale locally the product of `D` with
`Spec A`. Prove (Friedman, Lemma 3.2, Corollary 3.3, Theorems 3.16 and 3.17;
Gross–Hacking–Keel, Moduli, Proposition 4.1):

- Contraction with the volume form is an isomorphism `T_Y(−log D) ≅ Ω¹_Y(log D)`;
  `H²(Y, T_Y(−log D)) = 0`, and `dim H¹(Y, T_Y(−log D)) = rank D^⊥ = e(U) − 2 + s`, where `s` is
  the rank of the kernel of `ℤ^n → Pic(Y)`, `e_i ↦ [D_i]`, and
  `dim H⁰(Y, Ω¹_Y(log D)) = s`.
- `Def_{(Y,D)}` is smooth with tangent space `H¹(Y, T_Y(−log D))`.
- Line bundles on `Y` extend uniquely over a deformation, the boundary of a deformation is
  isomorphic to the product `D × Spec A`, and restriction defines a *period map* from
  `Def_{(Y,D)}` to the formal completion of the torus `Hom(D^⊥, 𝔾_m)` at `φ_Y`: the gluing
  isomorphism `λ : Pic⁰(D × Spec A) → A^×` is natural for automorphisms of `D × Spec A` that
  restrict to the identity of `D`, so the map does not depend on the identification of the
  boundary with the product. It is an isomorphism of functors.

Route: the residue sequence `0 → Ω¹_Y → Ω¹_Y(log D) → ν_*𝒪_{D̃} → 0` and
`Pic(Y) ⊗ k ≅ H¹(Ω¹_Y)` give the dimensions; an interior blow-up at `p` gives
`0 → π_*T_{Ỹ}(−log D̃) → T_Y(−log D) → k_p → 0`, so by induction from a toric pair, where
`H¹(T(−log D)) = H¹(𝒪 ⊗ N) = 0`, the family of §7.5 has a surjective Kodaira–Spencer map at
every point, with kernel the tangent space of the torus orbit; its period map is a smooth
surjection with the same kernel; and corner blow-ups change neither the functor nor `D^⊥`.

**Checks.**
- A toric pair: `s = 2`, `H⁰(Ω¹(log D)) = M ⊗ k`, `e(U) = 0`, `D^⊥ = 0`: rigid.
- `ℙ²` with three points on the sides: `e(U) = 3`, `s = 0`, one parameter, the period
  `−1/(t_1 t_2 t_3)`.
- `(ℙ², nodal cubic)`: `s = 0`, `e(U) = 2`, `D^⊥ = 0`: rigid, all nodal cubics being
  projectively equivalent. In characteristic `3` the class `[D] = 3h` vanishes in
  `Pic ⊗ k`, the dimension count gives `1`, and the statement fails: the hypothesis on the
  characteristic is used.

*Needs:* §1.2, §1.3, §2.1, §6.5, §7.3, §7.5; SchemeAndStackFoundations §4.3 to §4.6
(deformation functors, smoothness, deformations of smooth schemes and line bundles).

### Examples

The triangle blown up at one point on each side (the family over `𝔾_m³`, its period, its wall);
the degree five del Pezzo surface with its pentagon, `D^⊥` of rank `0`.

### Dependencies

Layers 3 to 6; AnalyticToricGeometryPartII §0.1, §0.5, §0.6; ShimuraCompactifications §0.16,
§0.18; SchemeAndStackFoundations §0.3, §2.6, §2.20, §4.3 to §4.6, §4.9, §5.9, §5.10;
StableReduction §2.5; JacobianChallenge §C.2; AlgebraicModuliForArithmeticGeometryPartII §3.2;
NeronModelsAndSemistableAbelianVarietiesPartII §4.0;
RootSystems §§1.1–1.3, §3.1, §§4.1–4.2; `TauCeti.IntegralLattice`;
`TauCeti.DynkinType.norm_rootLattice_eq_two_iff`.

## Layer 8: cycle pairs with `D² = 0`

In this layer `k` is algebraically closed, except in §8.3 (a statement about lattices) and in
the geometric statement of §8.4 (any field with enough rational points), and `(Y, D)` is a
cycle pair with `D · D_i = 0` for
all `i`; equivalently `D` is nef and `D² = 0`. Write `δ = [D]`, `K = D^⊥` (the letter `K` is
used for this lattice only in this layer) and `R = K/ℤδ`.

### 8.1 The lattice of a square-zero pair

Prove:

- For `n ≥ 2` every `D_i² = −2`; for `n = 1`, `D² = 0`. `e(U) = 12 − n`, `Pic(Y)` is unimodular
  of rank `10` and signature `(1, 9)` (§5.2, the Picard lattice of a rational surface, with
  `K_Y² = D² = 0`; no fibration on `Y` is used), and `x² ≡ x · δ` modulo `2`.
- The classes `[D_i]` are linearly independent, the boundary form is `−∑ (t_i − t_{i+1})²`
  with kernel `ℤ(1, …, 1)`, `δ` is primitive, `1 ≤ n ≤ 9`, `K` has rank `10 − n` with radical
  `ℤδ`, and `R` is negative definite and even of rank `9 − n`.
- For a composite `f` of corner blow-ups, `δ′ = f^*δ = ∑ w_j C′_j` with positive integers
  `w_j`: weight `1` on the old components, and the sum of the weights of the two branches on a
  component inserted at a node. `δ′` generates the radical of `C′^⊥` and the kernel of the
  boundary form of `C′`; it differs from the class of the reduced boundary `C′` as soon as
  `f` is not an isomorphism. `R`, its form and `φ(δ)` do not depend on the corner model.
- In the coordinates of §7.2 for a toric model of a corner blow-up, `Φ(δ′) = d` with
  `d_i = w_{j(i)}`, and the radical of `(ker V, b)` is `ℤd`; if `(Y, D)` itself has a toric
  model, `d = (1, …, 1)`.

**Checks.**
- The blow-up of the node of an irreducible nodal `D` with `D² = 0`: boundary matrix
  `[[−4, 2], [2, −1]]` with kernel `ℤ(1, 2)`; the null root is `B + 2F`, the reduced boundary
  is `B + F`, and `(B + F) · F = 1 ≠ 0`.
- The blow-up of one of the two nodes for `n = 2`: `[[−3, 1, 1], [1, −3, 1], [1, 1, −1]]` with
  kernel `ℤ(1, 1, 2)`.
- `n = 9`: `R = 0` and `K = ℤδ`. `n = 10` is impossible: nine independent classes modulo `δ`
  do not fit in the negative definite lattice `δ^⊥/δ` of rank `8`.
- The triangle with three points blown up on each side: `m = 9 = 12 − 3`, `d = (1, …, 1)`,
  `V(d) = 3(u_1 + u_2 + u_3) = 0`.

*Needs:* §5.2 (the Picard lattice of a rational surface), §6.2, §7.2, §7.3;
SchemeAndStackFoundations §5.10; NeronModelsAndSemistableAbelianVarietiesPartII §4.0;
`TauCeti.IntegralLattice`.

### 8.2 The anticanonical pencil

Prove:

- `φ_Y(δ)` is the class of the normal bundle `𝒪_Y(D)|_D` in `Pic⁰(D) = k^×`.
- `φ_Y(δ) = 1` if and only if `h⁰(𝒪_Y(D)) = 2`; otherwise `h⁰(𝒪_Y(D)) = 1`.
- If `φ_Y(δ) = 1`, the pencil `|D|` has no base point and defines a morphism `f : Y → ℙ¹` with
  connected fibres, whose generic fibre is a smooth curve of genus one, with a section (every
  `(−1)`-curve is one), relatively minimal, and with `D` as a fibre of type `I_n`: a rational
  elliptic surface of NeronModelsAndSemistableAbelianVarietiesPartII §4.4–§4.9. Route: the
  sequence `0 → 𝒪 → 𝒪(D) → 𝒪_D(D) → 0` with `H¹(𝒪_Y) = 0`; a `(−1)`-curve has `C · D = 1`; a
  `(−1)`-curve in a fibre would have `C · K = 0`. Smoothness of the generic fibre, in every
  characteristic: `D` is the reduced fibre over a point `o`, so `f` is smooth at the smooth
  points of `D`; at a node, in étale coordinates `u, v` with `D = V(uv)`, a local parameter
  `s` at `o` pulls back to `f^*s = ε uv` with `ε` a unit, and `d(f^*s) = ε(v du + u dv) + uv dε`
  has coefficients generating the ideal `(u, v)`. So the critical locus of `f` meets `D`
  exactly in the nodes, and each node is an isolated point of the critical locus in the
  surface `Y`, not only in the fibre. A curve of critical points dominating `ℙ¹` would be
  proper over `ℙ¹`, would meet `D`, necessarily at a node, and would contradict this; so the
  critical locus lies in finitely many fibres. Isolated critical points on the special fibre
  alone would not suffice.
- Conversely, a fibre of type `I_n` of a relatively minimal rational elliptic surface with a
  section is the boundary of a cycle pair with `D · D_i = 0` and `φ(δ) = 1`.

**Checks.**
- `ℙ²` blown up at the nine base points of a pencil of cubics containing a nodal cubic:
  `n = 1`, `φ(δ) = 1`. Blown up at nine other points of the nodal cubic: the same lattice,
  `φ(δ) = λ(𝒪_D(3h − ∑ p_i)) ≠ 1` for a general choice, and `h⁰(𝒪(D)) = 1`.
- In the pencil case the discriminant of the minimal Weierstrass cubic
  (NeronModelsAndSemistableAbelianVarietiesPartII §4.13–§4.14) has degree `12` and order `n`
  at `o`, so the other singular fibres carry `12 − n` of it. The order at a fibre is its Euler
  number plus the wild part `δ` of the conductor, which vanishes for multiplicative fibres and
  in characteristic different from `2` and `3` (Liedtke, §5.3, Ogg's formula, pp. 24–25);
  there the other
  fibres have Euler numbers summing to `12 − n`. In characteristic two this fails: Model 1 of
  §6.1 of that roadmap has a split fibre `I_4` and one other singular fibre, of type `I_1^*`,
  with discriminant orders `4` and `8`; the fibre `I_1^*` has six components and Euler number
  `7 = 8 − δ` with `δ = 1`, not `12 − 4 = 8`.
- Why the node calculation is made in the surface: in characteristic `p > 2` the map
  `(x, y) ↦ x² + y^p` has critical locus `{x = 0}`, which meets the fibre over `0` only at the
  origin and dominates the base; its fibre over `0` is not nodal.
- The fibre `D` is not multiple: `δ` is primitive (§8.1).

*Needs:* §6.1, §7.3, §8.1; NeronModelsAndSemistableAbelianVarietiesPartII §2.3, §4.4; for the
Checks, §4.13–§4.14 and §6.1 there.

### 8.3 Isometries preserving the cycle up to rotation

This is a statement about lattices. Let `L` be a unimodular lattice of finite rank, `n ≥ 1`,
and `D_i ∈ L` (`i ∈ ℤ/n`) with `D_i · D_j = −2[i = j] + [j = i + 1] + [j = i − 1]` (so
`D_1² = 0` for `n = 1` and `D_1 · D_2 = 2` for `n = 2`). Put `δ = ∑ D_i` and assume `δ`
primitive and `x²` even for all `x ⊥ δ`. Let `M = ∑ ℤD_i`, `K = M^⊥`, `E = δ^⊥/ℤδ`,
`M̄ = M/ℤδ`, `R = K/ℤδ`, `s` the index of `M̄` in its saturation in `E`, `R^* = Hom(R, ℤ)`,
`b : R → R^*`, `b(η)(κ) = −κ · η`, and `c : E → ℤ/n`, `c(w) = ∑ i (D_i · w)`. Let `𝒢⁺` be the
group of isometries `g` of `L` with `g(D_i) = D_{i+k}` for some `k = rot(g)`, `𝒯 ⊆ 𝒢⁺` the
subgroup acting trivially on `R`, and for `g ∈ 𝒯` let `Λ(g) ∈ R^*` be defined by
`g(κ) = κ + Λ(g)(κ̄) δ` on `K`. For `w ∈ E` with a lift `w̃` let
`T_w(x) = x + (x · δ) w̃ − (x · w̃ + ½(x · δ) w̃²) δ` (the Eichler transformation). Prove:

- The `D_i` are independent, `M̄` is negative definite of rank `n − 1`, `E` is even
  unimodular, `R` is the orthogonal complement of `M̄` in `E`, `b` is injective and `s`
  divides `n`.
- `g ↦ (Λ(g), rot(g))` is an injective homomorphism `𝒯 → R^* × ℤ/n` with the same image as
  `w ↦ (−(w · −)|_R, c(w))` on `E`, whose kernel is `M̄`; hence `𝒯 ≅ δ^⊥/M` is abelian and
  `Λ(𝒯) = R^*`: every translation `κ ↦ κ + λ(κ̄)δ` of `K`, `λ ∈ R^*`, extends to an isometry
  of `L` preserving the cycle up to rotation.
- The elements of `𝒯` fixing every `D_i` are the `T_η`, `η ∈ R`, with `Λ(T_η) = b(η)`; `rot`
  induces an isomorphism `R^*/b(R) ≅ (sℤ/nℤ)/((n/s)ℤ/nℤ)`; so `s²` divides `n` and
  `[R^* : b(R)] = n/s²`.
- The elements of `𝒢⁺` acting trivially on `K` form a cyclic group of order `s`.
- `1 → 𝒯 → 𝒢⁺ → Õ(R) → 1` is split exact, `Õ(R)` being the isometries of `R` acting trivially
  on `R^*/b(R)`; the isometries fixing every `D_i` are `{T_η} ⋊ σ(Õ(R))`, and
  `rot(𝒢⁺) = sℤ/nℤ`.
- For a homomorphism `a : K → A` to an abelian group and `g ∈ 𝒯`,
  `(a ∘ g)(κ) = a(κ) · a(δ)^{Λ(g)(κ̄)}`.

Choose `e ∈ L` with `e · δ = 1`. Its span with `δ` is unimodular, so its orthogonal
complement identifies with `E`. Write `D_i = D̄_i + d_iδ` in this splitting, with
`∑ d_i = 1`. The finite lattice `M̄` is the negative of the zero-sum sublattice of
`ℤ^n`, where `D̄_i` corresponds to the difference of the `i`-th and `(i+1)`-st
coordinate vectors. A cyclic permutation of these coordinates is a product of the
reflections in the differences, so it extends to `E` fixing `R`. Lift it to an
isometry fixing `e` and `δ`. Composing the lift with `T_w` sends `D_i` to `D_{i+k}`
precisely when `D̄_j · w = d_{j−k} − d_j` for every `j`. These equations can be solved
within the coset `w + M̄` precisely when `c(w) = k`: the image of
`M̄ → ℤ^n, u ↦ (D̄_j · u)_j` is the set of vectors of sum zero whose weighted sum
vanishes modulo `n`. This image description follows by taking a cyclic difference
and choosing its constant of summation so that the primitive has sum zero.

An isometry of `L` fixing `δ` and acting trivially on `E` is an Eichler transformation:
write its image of `e` in the splitting and use the preserved pairings with `e`, `δ`
and `E` to recover the displayed formula. Thus the relevant isometries are parametrised
by `E/M̄`. The projection to `R^*` is surjective because `R` is primitive in the unimodular
`E`. The kernel of this projection is `M̄^sat/M̄`, and its rotations form the subgroup
of order `s`. The image of `E → M̄^*` has index `s`, by the primitivity of `M̄^sat` and
`[M̄^sat : M̄] = s`. The weighted sum identifies the quotient of `M̄^*` by the image of
`M̄` with `ℤ/n`, so `c(E) = sℤ/nℤ`. The kernel of the rotation consists of the
transformations parametrised by `R`, so taking the quotient of the rotation image by
the subgroup of order `s` gives `R^*/b(R)`. For the splitting, glue the
primitive orthogonal sublattices `M̄^sat` and `R` inside the unimodular `E` using
their opposite discriminant forms. An isometry of `R` extends fixing
`M̄^sat` pointwise exactly when it acts trivially on the discriminant group.
Lift this extension by fixing `e` and `δ`.

Apply it to `L = Pic(Y)` for a square-zero cycle pair (hypotheses by §8.1): every element of
`𝒢⁺` preserves `C⁺⁺`; and if `(Y′, D′)` is a second such pair with `n` components,
`m : Pic(Y) → Pic(Y′)` an isometry with `m[D_i] = [D′_i]` and `φ_{Y′} ∘ m = φ_Y ∘ g` on `K` for
some `g ∈ 𝒢⁺`, then there are an isomorphism `f : Y′ → Y` with `f(D′_j) = D_{j + rot(g)}` and
`w ∈ W_Y` with `f^* = m ∘ g^{-1} ∘ w` (by the weak Torelli theorem of §7.7 in its dihedral
form, for the rotation by `rot(g)`). In particular two pairs whose periods differ
by `a ↦ a · φ(δ)^λ`, `λ ∈ R^*`, have isomorphic interiors.

**Checks.**
- `n = 9`: `R = 0`, `n/s² = 1`, so `s = 3`: `M̄ ≅ A_8` has index `3` in `E ≅ E_8`.
- `n = 8`: `R` has rank one and `M̄ ≅ A_7`; both `s = 2` (`A_7 ⊂ E_7`, `R = ⟨−2⟩`,
  `n/s² = 2`) and `s = 1` (`A_7` primitive, `R = ⟨−8⟩`) occur, on different surfaces.
- `n = 7`: `s = 1` and `|det R| = 7`; `R` has Gram matrix `[[−2, 1], [1, −4]]` in a suitable
  basis, of determinant `7`.
- `n = 1`: `M = ℤδ`, `M̄ = 0`, `s = 1`, `R = E` is unimodular, `b` is bijective and every
  translation fixes `D_1`: there is no rotation.
- The stabiliser of the components is larger than its translations. For `n = 1` take
  `L = U ⊕ U` (two hyperbolic planes) and `D_1 = δ` a primitive isotropic basis vector of the
  first summand: `R` is the second summand, `R^*/b(R) = 0` and `Õ(R) = O(U)`. The isometry
  `id ⊕ (−id)` fixes `D_1` and acts by `−1` on `R`, while every `T_η` acts trivially on `R`: it
  lies in `σ(Õ(R))`, not in `𝒯`.
- A translation with `λ ∉ b(R)` cannot fix all the `D_i`: for `n = 7` a generator of
  `R^*/b(R) ≅ ℤ/7` rotates the cycle.

*Needs:* §7.6, §7.7, §8.1; `TauCeti.IntegralLattice`, `TauCeti.IntegralLattice.IsUnimodular`.

### 8.4 The ten multiplicative affine boundary types

For each of the ten types construct a toric model of the open surface, and a compactification
whose reduced anticanonical cycle is nef of square zero. Use the fans and multiplicities of the
classified representatives (Mizuno, Theorems 3.31 and 3.32, Appendix A). The coordinate change
`(x,y) ↦ (y,x)` from the drawings preserves the ray labels and gives the clockwise order of §7.2.
The labels below describe the boundary type after the corner contractions. Mizuno's
appendix indexes the same rows by the orthogonal symmetry types, from `E₈⁽¹⁾` to `E₀⁽¹⁾`.

**The toric model.** Write `S = ((1,0),(0,−1),(−1,0),(0,1))` for the fan of
`ℙ¹ × ℙ¹`. In each row take the smooth complete toric surface `Ȳ` of the listed
fan. On the open orbit of its `j`-th boundary component choose `r_j` pairwise
distinct rational points, with the counts in the last column. Blow up these points
and take the strict transform `D′` of the toric boundary. By §6.2 this is an
anticanonical cycle and `(Y′,D′) → (Ȳ,D̄)` is a toric model of the open surface
`U = Y′ ∖ D′`. Over every field the parameter space is the open subset of the
product of the split boundary tori where the specified points are distinct.

| Boundary type | Primitive rays in clockwise order | Smooth centres on each ray |
| --- | --- | --- |
| `A₀⁽¹⁾*` | `S` | `(6,1,3,1)` |
| `A₁⁽¹⁾` | `S` | `(4,1,2,3)` |
| `A₂⁽¹⁾` | `S` | `(3,1,3,2)` |
| `A₃⁽¹⁾` | `S` | `(2,2,2,2)` |
| `A₄⁽¹⁾` | `(1,0), (1,−1), (0,−1), (−1,0), (0,1)` | `(1,1,1,2,2)` |
| `A₅⁽¹⁾` | `(1,0), (1,−1), (0,−1), (−1,0), (−1,1), (0,1)` | `(1,1,1,1,1,1)` |
| `A₆⁽¹⁾` | `(2,−1), (1,−1), (0,−1), (−1,0), (−1,1), (0,1), (1,0)` | `(1,0,1,1,1,1,0)` |
| `A₇⁽¹⁾` | `(2,−1), (1,−1), (0,−1), (−1,−1), (−1,0), (−1,1), (0,1), (1,0)` | `(1,0,0,1,0,1,1,0)` |
| `A₇⁽¹⁾′` | `(2,−1), (1,−1), (0,−1), (−1,0), (−2,1), (−1,1), (0,1), (1,0)` | `(1,0,1,0,1,0,1,0)` |
| `A₈⁽¹⁾` | `(2,−1), (1,−1), (0,−1), (−1,−1), (−1,0), (−1,1), (−1,2), (0,1), (1,0)` | `(1,0,0,1,0,0,1,0,0)` |

**The square-zero boundary.** Use the component labels of the fan for the strict transforms
`D′_j`. In the first three rows the following corner contractions give a pair `(Y,D)`
with the same open surface. The weight vector is taken in the original four-component
boundary, so `f^*D = ∑ w_j D′_j` for the resulting morphism `f : Y′ → Y`.

| Boundary type | Initial self-intersections | Components contracted, in order | Weights w |
| --- | --- | --- | --- |
| `A₀⁽¹⁾*` | `(−6,−1,−3,−1)` | `2, 4, 3` | `(1,3,2,3)` |
| `A₁⁽¹⁾` | `(−4,−1,−2,−3)` | `2, 3` | `(1,3,2,1)` |
| `A₂⁽¹⁾` | `(−3,−1,−3,−2)` | `2` | `(1,2,1,1)` |

For `A₀⁽¹⁾*`, contracting the disjoint curves `D′₂` and `D′₄` leaves
two components of square `−4` and `−1` meeting transversally at two points.
Contracting the latter identifies these points on the former to create the node
and raises its square by four. For `A₁⁽¹⁾`, the first contraction gives a
triangle of squares `(−3,−1,−3)` in the order of the surviving labels. The
second gives two components of square `−2` meeting at two nodes. For
`A₂⁽¹⁾`, the two neighbours of the contracted curve increase their squares
by one, giving a triangle of `(−2)`-curves. The weights follow by reversing
the contractions and using the pullback formula at a node in §8.1. In the seven
remaining rows every strict boundary component already has square `−2`.
Use the identity for `f` and use weight one on every component. Thus in every
row the map from the toric model to the square-zero pair is a composite of
corner contractions, and the inclusion of the dense torus in its open surface
comes from the displayed fan.

**Integral lattices.** Let `n` count the components after the contractions and put
`δ = [D]`. Repeat the primitive rays `r_j` times in the clockwise order to obtain
`v_1,…,v_m` with `m=12−n`, and let `e_i` be the corresponding coordinate
vectors. Under §7.2 the class `f^*δ` corresponds to the vector `d` with coordinate
`w_j` at each centre on component `j`. By §§7.3 and 8.1, the quotient
`R=D^⊥/ℤδ` with its form reversed is `ker V/ℤd` with the form `b`. In
particular, the two summands in the six-component row share one null direction before
taking the quotient.

| Boundary type | Components of D | Lattice with reversed form | Saturation index | Vectors of square two |
| --- | ---: | --- | ---: | ---: |
| `A₀⁽¹⁾*` | 1 | `Q(E₈)` | 1 | 240 |
| `A₁⁽¹⁾` | 2 | `Q(E₇)` | 1 | 126 |
| `A₂⁽¹⁾` | 3 | `Q(E₆)` | 1 | 72 |
| `A₃⁽¹⁾` | 4 | `Q(D₅)` | 1 | 40 |
| `A₄⁽¹⁾` | 5 | `Q(A₄)` | 1 | 20 |
| `A₅⁽¹⁾` | 6 | `Q(A₂) ⊕ Q(A₁)` | 1 | 8 |
| `A₆⁽¹⁾` | 7 | `[[2, −1], [−1, 4]]` | 1 | 2 |
| `A₇⁽¹⁾` | 8 | `⟨8⟩` | 1 | 0 |
| `A₇⁽¹⁾′` | 8 | `⟨2⟩` | 2 | 2 |
| `A₈⁽¹⁾` | 9 | `zero lattice` | 3 | 0 |

Here `⟨a⟩` denotes a rank-one lattice generated by a vector of square `a`. The
saturation index is the one in §8.3. To verify the table, take the unique representative
of each quotient class with first coordinate zero, since `d₁=1`. In the equations
`Vx=0`, eliminate the two coordinates in the middle column of the next table.
Their rays generate the subgroup spanned by the remaining rays, as is checked by
the determinants of the ray pairs. Thus the other coordinates are free over
`ℤ`. The displayed vectors are in the kernel, and their matrices in these free
coordinates have determinant of absolute value one. In the last row there are no
free coordinates.

| Boundary type | Eliminated indices | Basis modulo the null class |
| --- | --- | --- |
| `A₀⁽¹⁾*` | `(2,7)` | `e_2 + e_10, e_3 − e_4, e_4 − e_5, e_5 − e_6, e_7 + e_11, e_8 − e_9, e_9 − e_10, −e_2 + e_6` |
| `A₁⁽¹⁾` | `(2,5)` | `e_2 + e_7, e_3 − e_4, e_5 + e_10, e_6 − e_7, e_8 − e_9, e_9 − e_10, −e_2 + e_4` |
| `A₂⁽¹⁾` | `(2,4)` | `e_2 + e_7, e_4 + e_9, e_5 − e_6, e_6 − e_7, e_8 − e_9, −e_2 + e_3` |
| `A₃⁽¹⁾` | `(2,3)` | `e_2 + e_6, e_3 + e_8, e_5 − e_6, e_7 − e_8, −e_3 + e_4` |
| `A₄⁽¹⁾` | `(2,3)` | `e_2 + e_5 + e_7, e_3 + e_7, e_4 − e_5, e_6 − e_7` |
| `A₅⁽¹⁾` | `(2,3)` | `e_2 + e_4 + e_6, e_2 + e_5, e_3 + e_6` |
| `A₆⁽¹⁾` | `(2,3)` | `e_2 + e_5, −e_3 + e_4 − e_5` |
| `A₇⁽¹⁾` | `(2,4)` | `e_2 − e_3 + 2e_4` |
| `A₇⁽¹⁾′` | `(2,3)` | `e_2 + e_4` |
| `A₈⁽¹⁾` | `(2,3)` | empty |

In the first six rows the Gram matrices have diagonal entries two. The off-diagonal
entries are zero except at the indicated pairs and their transposes. The norm-two counts
for these root lattices follow from `TauCeti.DynkinType.representationNumber_rootLattice_two`.
In the orthogonal sum `Q(A₂) ⊕ Q(A₁)` the counts add because the smallest positive square
in each summand is two. In the remaining rows the same Gram matrix computation gives
the stated rank-two and rank-one matrices and the zero lattice, for which the counts follow
directly. The determinant formula in §8.3 gives the saturation indices.

| Boundary type | Pairs of basis vectors with off-diagonal entry −1 |
| --- | --- |
| `A₀⁽¹⁾*` | `(1,5), (1,7), (1,8), (2,3), (3,4), (4,8), (6,7)` |
| `A₁⁽¹⁾` | `(1,3), (1,4), (1,7), (2,7), (3,6), (5,6)` |
| `A₂⁽¹⁾` | `(1,2), (1,4), (1,6), (2,5), (3,4)` |
| `A₃⁽¹⁾` | `(1,2), (1,3), (2,4), (2,5)` |
| `A₄⁽¹⁾` | `(1,3), (1,4), (2,4)` |
| `A₅⁽¹⁾` | `(2,3)` |

The ten pairs of component count and saturation index exhaust the numerical
possibilities in §§8.1 and 8.3. The index squared divides `n≤9`. For `n=4`
an index-two even overlattice of negative `A₃` is excluded by the square
`−1 mod 2ℤ` of the class of order two in its discriminant group. At `n=9`
the rank-zero complement has determinant one, so the index is three.
These indices distinguish the two eight-component boundary types in the classification
of generalized Halphen surfaces (Sakai, §4).

**Periods in the families.** Use the marked centres as variables in each row.
In the coordinates of §7.4 the period of the null class is
`φ(δ)=∏_i (−1/t_i)^{d_i}`, by corner invariance in §7.3. Each row has a centre
with exponent one, so varying that centre with the others fixed varies the period
by a multiplicative coordinate. Over every infinite field there are distinct
rational centres with `φ(δ)≠1`. Over any ground field the period at the
geometric generic point has infinite order. The restriction sequence in §8.2
gives a unique anticanonical member in these cases. Values over algebraic extensions
of finite fields are torsion.

*Needs:* §4.3, §5.1, §6.2, §6.5, §7.2–§7.5, §8.1–§8.3;
`TauCeti.DynkinType.representationNumber_rootLattice_two`.

### 8.5 Prescribed periods and the nodal specialisation

Prove:

- **Prescribed periods.** There are a split torus `𝕋` over `k`, a smooth projective morphism
  `𝒴 → 𝕋` with a relative boundary `𝕋 × D`, and a point `t_0`, such that the fibre over `t_0`
  is `(Y, D)`, `Pic(𝒴) → Pic(𝒴_t)` is an isomorphism for every `t`, and every homomorphism
  `a : K → k^×` is the period of some fibre under the resulting identification of the
  lattices. Route: §6.5, the family of §7.5 for the combinatorial type of a toric model of a
  corner blow-up, and the relative corner contractions; `K` is saturated in the Picard
  lattice, so characters extend.
- **Nodal specialisation.** Let `k` be algebraically closed of characteristic zero, and let
  `(S, F)` be a fibre with `a(δ) = 1`, with its fibration `f : S → ℙ¹` (§8.2) and the induced
  `η : R → k^×`. If the field generated by
  `η(R)` has transcendence degree `9 − n` over `ℚ`, then `f` has exactly `12 − n` singular
  fibres other than `F`, all of type `I_1`. More precisely, choose a zero section. The global
  Weierstrass cubic of NeronModelsAndSemistableAbelianVarietiesPartII §4.13–§4.14 has
  coefficients `a_i ∈ H⁰(ℙ¹, 𝒪(i))`; in characteristic zero, completing the square and the
  cube brings it to the *short form* `y² = x³ + Ax + B` with `A ∈ H⁰(𝒪(4))`, `B ∈ H⁰(𝒪(6))`,
  unique up to `(A, B) ↦ (c⁴A, c⁶B)`, `c ∈ k^×`, and to coordinate changes of `ℙ¹`. Prove that
  it is *minimal* at every point `P` (not both `u_P ≥ 4` and `v_P ≥ 6`, for the orders
  `u_P, v_P, w_P` of `A`, `B` and `Δ = 4A³ + 27B²` at `P`): otherwise `A` and `B` are a fourth
  and a sixth power of a linear form times constants, `Δ` is a twelfth power, and the fibration
  has no fibre of type `I_n`. At `o`, the point under `F`, the fibre is multiplicative:
  `u_o = v_o = 0`, `w_o = n ≥ 1` (§2.3 and §2.5 there). So `J = 4A³/Δ` has a pole at `o`, is not
  constant, and is a finite morphism `ℙ¹ → ℙ¹` of degree `d ≥ 1`. Let `H` be the set of zeros
  of `ABΔ` (a finite set containing `o`) and, for `P ∈ H`,
  `e_P = u_P + v_P + w_P − 1 − min(3u_P, 2v_P)`. Then
  `trdeg ℚ(η(R)) ≤ |H| − d − 2 = 9 − n − ∑_{P ∈ H ∖ {o}} e_P`.
  For the proof, descend the fibration, the oriented boundary, line bundles lifting a
  basis of `R`, and their period values to a finitely generated field over `ℚ`. Embed this
  field in `ℂ`. The geometric fibre types, orders and transcendence degrees in the
  statement are preserved by extension to algebraically closed fields. Work over `ℂ` for
  the following four steps. (a) *Branch count.* Riemann–Hurwitz for `J`
  (SchemeAndStackFoundations §3.2, `scheme_riemann_hurwitz`; characteristic zero, so tame) bounds the number `b` of
  branch values outside `{0, 1, ∞}` by `|H_0| − d − 2`, `H_0 = J^{-1}{0, 1, ∞} ⊆ H`. (b)
  *Finiteness of covers.* For a finite set `Σ ⊂ ℙ¹(ℂ)` and `d ≥ 1` there are finitely many
  isomorphism classes, over the target, of connected finite covers of `ℙ¹` of degree `d`
  unramified outside `Σ` (ComplexComparisonPartII C6.2, `riemannExistence`: they correspond to
  transitive actions on `d` letters of the finitely generated fundamental group of the
  punctured sphere). Normalise the coordinate of the source of `J` so that one chosen point
  over each of `0, 1, ∞` is `0, 1, ∞`, and let `k_0 ⊂ ℂ` be the algebraic closure of the field
  generated by the `b` branch values and by the coordinates of the points of `H ∖ H_0`; its
  transcendence degree is at most `b + |H ∖ H_0| ≤ |H| − d − 2`. The conjugates of the
  normalised `J` under `Aut(ℂ/k_0)` are again normalised covers with the same branch values, so
  they are finitely many, and `J ∈ k_0(t)`. (c) *Descent of the surface.* What is fixed is the
  normalised function `J`, the points of `H` and the orders `u_P, v_P`. All zeros of `A` and
  `B` are then `k_0`-rational, so `A = a_0A_0`, `B = b_0B_0` with `A_0, B_0` forms over `k_0`
  with the same zeros and multiplicities; `B²/A³ = (4/27)(1/J − 1)` gives `b_0²/a_0³ ∈ k_0^×`,
  and a rescaling `(A, B) ↦ (c⁴A, c⁶B)` puts the equation over `k_0`. The minimal resolution of
  the Weierstrass surface over `k_0`, with the fibre over the pole `o` of `J` and a choice of
  branches at its nodes, is a model of `(S, F)` with its split oriented cycle. (d) *The period.*
  `λ` is defined over `k_0` (§6.1), so `η` commutes with `Aut(ℂ/k_0)`; `η(R)` is countable, and
  a number transcendental over the countable algebraically closed field `k_0` has an
  uncountable orbit; so `η(R) ⊂ k_0`. Finally `d = 12 − ∑ min(3u_P, 2v_P)`, `∑ u_P = 4`,
  `∑ v_P = 6`, `∑ w_P = 12` (sums over `P ∈ H`, the orders being zero elsewhere), `e_o = n − 1`
  give the equality. For `P ∈ H`, `e_P ≥ 0` (`w_P ≥ min(3u_P, 2v_P)` and
  `u_P + v_P + w_P ≥ 1`), with `e_P = 0` at a zero of `Δ` exactly when `u_P = v_P = 0`,
  `w_P = 1`, a fibre of type `I_1`. Outside `H` the expression would be `−1`; such points do
  not enter the sum.

**Checks.**
- `n = 9`: `R = 0`, the hypothesis is empty, and the inequality forces `e_P = 0` for all
  `P ∈ H ∖ {o}`: three fibres of type `I_1` besides `I_9`.
- A fibration with a fibre of type `II` (a cusp) besides `I_n` has `u_P, v_P ≥ 1`, `w_P = 2`,
  so `e_P ≥ 1` and the transcendence degree is at most `8 − n`: the cusp is detected although
  the fibre is irreducible.
- Count: `e_o = 0 + 0 + n − 1 − 0 = n − 1`, and
  `∑_{P ∈ H} e_P = 4 + 6 + 12 − |H| − (12 − d) = 22 − |H| − 12 + d`.
- The degree-bounded tuples of NeronModelsAndSemistableAbelianVarietiesPartII §4.10 alone do
  not give the equation: the zero tuple
  has `Δ = 0` and defines no elliptic surface. The cubic of §4.13–§4.14 is the equation of the
  given surface, and its multiplicative fibre `F` gives `J` a pole of order `n ≥ 1`.
- `y² = x³ − 3t⁴x + 2t⁶ + t²`: `Δ = 27t⁴(4t⁴ + 1)` has order `4` at `∞`, where `A` is a unit, a
  fibre `I_4`; at `0`, `(u, v, w) = (4, 2, 4)`, minimal because `v < 6`, and `e_0 = 5`; the
  other points of `H` are the simple zeros of `4t⁴ + 1` and of `2t⁴ + 1`, with `e_P = 0`.
  `J = −4t⁸/(4t⁴ + 1)` has degree `8`, `|H| = 10`, and both sides of the bound are `0`:
  `10 − 8 − 2 = 9 − 4 − 5`. The domain of the sum matters: at `t = 1`, `A = −3`, `B = 3`,
  `Δ = 135`, so `(u, v, w) = (0, 0, 0)`, the point is not in `H`, and the expression for `e`
  would be `−1`; a sum over all `P ≠ o` would contain infinitely many terms `−1`.

*Needs:* §6.1, §6.5, §7.3, §7.5, §8.1, §8.2; NeronModelsAndSemistableAbelianVarietiesPartII
§2.3, §2.5 (fibre types and minimal equations), §4.13–§4.14 (the global Weierstrass cubic with
coefficients in `H⁰(𝒪(i))`); SchemeAndStackFoundations §3.2 (`scheme_riemann_hurwitz`);
ComplexComparisonPartII C6.0, C6.2 (`riemannExistence`, finiteness of covers with given
branch locus); Mathlib transcendence degree.

### Examples

The ten models of §8.4, including both eight-component types; the Halphen pencil of
index one as the case `φ(δ) = 1`.

### Dependencies

Layers 5 to 7; NeronModelsAndSemistableAbelianVarietiesPartII §2.3, §2.5, §4.0, §4.4–§4.9,
§4.13–§4.14, §6.1; SchemeAndStackFoundations §3.2; ComplexComparisonPartII C6.0, C6.2;
`TauCeti.DynkinType.representationNumber_rootLattice_two`.

## Layer 9: elliptic pairs and weak del Pezzo surfaces

Fix the lattice `P_r = ℤh ⊕ ℤe_1 ⊕ … ⊕ ℤe_r` with `h² = 1`, `e_i² = −1` and the other products
zero, `a = 3h − ∑ e_i`, `R_r = a^⊥`, `Δ_r = {α ∈ R_r : α² = −2}` (the *roots*), and `W_r` the
group generated by the reflections in the roots.

### 9.1 Elliptic pairs and their surfaces

An *elliptic pair* over `k` is a log Calabi–Yau pair `(S, E)` of dimension two with
`H¹(S, 𝒪_S) = 0` and `E` a smooth geometrically connected curve of genus one; its *degree* is
`E² = K_S²`. By §5.3 `S` is geometrically rational. Let `k` be algebraically closed. Prove:

- A `(−1)`-curve meets `E` transversally in one point, and its contraction is an elliptic pair
  of degree one more; an integral curve `C ≠ E` with `C² < 0` is a `(−1)`-curve or a
  `(−2)`-curve disjoint from `E`.
- If `E² ≥ 1` then `−K_S` is nef and big, and `S` is isomorphic to `ℙ¹ × ℙ¹`, to `F_2`, or to a
  composite of `r = 9 − E² ≤ 8` blow-ups of `ℙ²` at points of the successive strict transforms
  of a smooth cubic. Route: contract `(−1)`-curves down to a surface without any (§5.1, §5.2);
  it is `ℙ²`, or `F_N` with `σ_0 · E = 2 − N ≥ 0`, so `N ∈ {0, 2}`; and a blow-up of `F_0` or
  `F_2` at a point of `E` is a blow-up of `ℙ²` at two points.
- For a composite `S` of `r ≤ 8` blow-ups of `ℙ²`, over an algebraically closed field of any
  characteristic, the following are equivalent: no centre lies on a `(−2)`-curve of the
  surface on which it is blown up (*almost general position*; Demazure's Définition 1 expresses
  it by a condition on infinitely near centres, no line through four of the points and no
  irreducible conic through seven); the anticanonical system has no fixed component; every
  integral curve `C` has `C · K < 0` or is a `(−2)`-curve (Demazure, III, Définition 1 and
  Théorème 1, for these three conditions).
- **Smooth anticanonical curves.** If the centres lie on the successive strict transforms of a
  smooth cubic, they are in almost general position, in every characteristic (the strict
  transform `E` is anticanonical, irreducible with `E² ≥ 1`, hence nef; a `(−2)`-curve is
  disjoint from `E`, and every centre lies on `E`). Conversely a surface `S` in almost general
  position is the surface of an elliptic pair if and only if `|−K_S|` has a smooth member, and
  then the centres lie on the successive strict transforms of its image, a smooth cubic. A
  smooth member exists when `char k = 0` or `char k ≥ 5`. Route, valid in both cases: add
  `8 − r` centres so that the eight are still in almost general position (Demazure, III, §4);
  for `r = 8` the anticanonical system is a pencil without fixed component, with a single base
  point at which two of its members meet transversally (Demazure, III, Proposition 2, in every
  characteristic). All but finitely many members are integral, and special members need not
  be: a member `A = ∑ m_i A_i` has `1 = −K · A = ∑ m_i (−K · A_i)` with every term nonnegative
  (`−K` is nef), so exactly one component has `−K · A_i = 1`, with multiplicity one, and the
  others are `(−2)`-curves; these have classes of square `−2` in the negative definite lattice
  `K^⊥`, so there are finitely many, and each lies in one member. A member containing a
  `(−2)`-curve may be reducible or non-reduced (Check below). Blowing up the base point gives
  a fibration over `ℙ¹` from a smooth surface, with a section (the exceptional curve). Its
  generic fibre `X_η` is proper of dimension one over the function field `K` of `ℙ¹`, regular
  (its local rings are local rings of the smooth surface) and of arithmetic genus one
  (`A² + K · A = 0` on the blown-up surface), and it is geometrically integral: the section
  passes through points at which the fibration is smooth (the differential of the fibration
  is split by that of the section), so the smooth locus of `X_η` is a nonempty, hence dense,
  open subset with a `K`-rational point; it is connected, so geometrically connected, and
  smooth, so geometrically irreducible and geometrically reduced; and `X_η`, a regular curve,
  has no embedded points, so it is geometrically reduced everywhere. These four properties
  (proper, geometrically integral, regular, of dimension one and genus one) are exactly the
  hypotheses of `regularGenusOne_char_two_or_three`. A regular curve of this kind that is not
  smooth exists only in characteristics two and three
  (NeronModelsAndSemistableAbelianVarietiesPartII §4.16, `regularGenusOne_char_two_or_three`:
  by Tate's theorem on genus change `(p − 1)/2` divides the genus drop `1` of the cusp;
  Liedtke, Theorem 5.1 and Corollary 5.2); so for `p = 0` or `p ≥ 5` the general
  member is smooth, also at the base point, and its image in the surface with `r` centres is a
  smooth anticanonical curve (the contracted curves meet it once, transversally). In
  characteristics two and three a smooth member need not exist (the Check below, in
  characteristic three): there its existence is a hypothesis, and the criterion above stays
  the statement. Demazure's exposé III deduces smoothness from Bertini's theorem, which is
  valid in characteristic zero; exposé IV, §0, corrects this in print (in general the member
  is integral, and smooth at the centres).
- For a composite of `r ≤ 8` blow-ups of `ℙ²`, `−K` is ample if and only if the centres are
  distinct points of `ℙ²`, no three on a line, no six on a conic, and no cubic passes through
  eight of them with a singular point at one of them, if and only if no class `α` with
  `α² = −2`, `α · K = 0` is effective (Demazure, II, Théorème 1). An elliptic pair with `E² ≥ 1`
  has `−K_S` ample if and only if `S` contains no `(−2)`-curve (§9.3).

**Checks.**
- `ℙ²` with a smooth cubic: degree `9`. `ℙ¹ × ℙ¹` with a smooth curve of class `(2, 2)`:
  degree `8`. `F_2` with a smooth member of `|2σ_0 + 4f|`, disjoint from `σ_0`: degree `8`, and
  `σ_0` is a `(−2)`-curve, so `−K` is nef and big and not ample.
- `F_N` with `N ≥ 3` carries no elliptic pair: `σ_0 · (−K) = 2 − N < 0` forces `σ_0` into every
  anticanonical curve.
- Three collinear points on the cubic: almost general position, and the line gives a
  `(−2)`-curve. Four collinear points cannot lie on a smooth cubic.
- Nine points on a smooth cubic give an elliptic pair of degree `0`: `−K` is nef and not big.
  The bound `r ≤ 8` is the condition `E² ≥ 1`.
- The range of characteristics: `(p − 1)/2` is `2, 3, 5` for `p = 5, 7, 11` and does not divide
  `1`; it is `1` for `p = 3`, where a cuspidal generic fibre is allowed and occurs (next
  Check).
- No smooth anticanonical curve in characteristic three. The pencil spanned by `Y²Z − X³` and
  `Z³` has the single base point `[0 : 1 : 0]`, of multiplicity nine, and near it the base
  ideal is `(u, x⁹)` for `x = X/Y`, `z = Z/Y`, `u = z − x³`. Blow up the first eight of the
  successive base points. Cubics restricted to the branch `z = x³` modulo `x⁸` realise all of
  `1, x, …, x⁷`, so the conditions are independent and `|−K_S|` is exactly the pencil
  (`10 − 8 = 2`). Its members are the curves `y² = x³ + t`, each integral with a cusp at
  `x³ = −t`, `y = 0`, and one special member, supported on `Z = 0` and not reduced: the line
  `Z = 0` is the tangent to the branch `z = x³` and passes through the first three centres, so
  its strict transform is a `(−2)`-curve (`1 − 3 = −2`) and occurs in that member with
  multiplicity three. The generic member `y² = x³ + t` over `k(t)` is regular, geometrically
  integral and not smooth: it acquires the cusp after adjoining a cube root of `t`. So the
  pencil has non-integral special members while its generic member is geometrically integral,
  and the supplier's theorem applies to it and permits it, the characteristic being three.
  The surface is
  in almost general position (two general members share no component and meet only in the
  remaining base point, so `−K_S` is nef, and no centre lies on a `(−2)`-curve) and carries no
  elliptic pair.

*Needs:* §2.1, §5.1, §5.2, §5.3; SchemeAndStackFoundations §5.10 (adjunction, Hodge index,
Nakai–Moishezon); for smooth members in characteristic at least five,
NeronModelsAndSemistableAbelianVarietiesPartII §4.16 (a proper, geometrically integral,
regular curve of arithmetic genus one over a field is smooth unless the characteristic is two
or three).

### 9.2 Plane markings

A *plane marking* of an elliptic pair `(S, E)` is an isometry `μ : P_r → Pic(S)` for which there
is a composite `S → ℙ²` of `r` point blow-ups with `μ(h)` the class of the pullback of a line
and `μ(e_i)` the total exceptional classes; then `μ(a) = [E] = −K_S`. Prove, for `1 ≤ r ≤ 8`:

- `R_r` is negative definite of rank `r`; `Δ_r` is finite; for `r ≥ 3` a basis of `R_r` is
  `α_0 = h − e_1 − e_2 − e_3`, `α_j = e_j − e_{j+1}` (`1 ≤ j ≤ r − 1`), and `(R_r, −·)` is the root
  lattice of type `A_2 + A_1, A_4, D_5, E_6, E_7, E_8` for `r = 3, …, 8`; for `r = 2`,
  `Δ_2 = {±(e_1 − e_2)}`; `Δ_1 = ∅`.
- `W_r` is the group of isometries of `P_r` fixing `a` for `3 ≤ r ≤ 8`, and it acts
  transitively on the sequences `(ε_1, …, ε_r)` with `ε_i² = −1`, `ε_i · a = 1`,
  `ε_i · ε_j = 0` (Demazure, II, Théorème 2 and Proposition 4; Mérindol, Proposition 1.7).
- Any two plane markings of the same pair differ by an element of `W_r`; if `−K_S` is ample,
  every `μ ∘ w`, `w ∈ W_r`, is a plane marking.

**Checks.**
- `r = 2`: the classes with `ε² = −1`, `ε · a = 1` are `e_1`, `e_2`, `h − e_1 − e_2`; the
  orthogonal pairs are `(e_1, e_2)` and `(e_2, e_1)`, one orbit of `W_2 = S_2`.
- `r = 3`: the quadratic transformation `e_i ↦ h − e_j − e_k`, `h ↦ 2h − e_1 − e_2 − e_3` is
  the reflection in `α_0`, and fixes `a`: `3(2h − ∑e) − (3h − 2∑e) = 3h − ∑e`.
- Numbers of roots: `8, 20, 40, 72, 126, 240` for `r = 3, …, 8`, from
  `TauCeti.DynkinType.representationNumber_rootLattice_two` and additivity for the orthogonal
  sum at `r = 3`.
- On a surface with a `(−2)`-curve `α`, the marking `μ ∘ s_α` need not be a plane marking: for
  three collinear points the classes `h − e_j − e_k` are not classes of irreducible curves.

*Needs:* §9.1; `TauCeti.IntegralLattice`, `TauCeti.DynkinType.norm_rootLattice_eq_two_iff`
and `TauCeti.DynkinType.representationNumber_rootLattice_two`.

### 9.3 The restriction to the boundary, periods and walls

For an elliptic pair with a plane marking, the *full restriction* is
`ℓ : P_r → Pic(E)`, `x ↦ 𝒪_S(μ(x))|_E`, with `deg ℓ(h) = 3`, `deg ℓ(e_i) = 1`, and the *period*
is `ρ = ℓ|_{R_r} : R_r → Pic⁰(E)`. In terms of the plane model, `ℓ(h)` is the restriction of
`𝒪(1)` and `ℓ(e_i) = 𝒪_E(p_i)` for the centres `p_i`.

Prove the **wall theorem** (Looijenga 1982, appendix; Mérindol, Théorème 4.5 (1)). Let `k` be
algebraically closed of any characteristic, `S` a smooth connected projective surface with
`χ(𝒪_S) = 1`, and `E = ∑ m_i B_i` an effective
divisor with `𝒪_S(E) ≅ ω_S^{-1}`, `E² > 0` and `E · B_i > 0` for every component (`E` need not
be smooth or reduced). Put `P_E = E^⊥`, `Δ = {α ∈ P_E : α² = −2}` and
`ρ : P_E → Pic(E)`, `α ↦ 𝒪_S(α)|_E`. Then:

- For `α ∈ Δ`: `ρ(α)` is trivial if and only if `α` or `−α` is effective. When `ρ(α)` is
  trivial, exactly one of them is, and every component of that effective divisor is a
  `(−2)`-curve disjoint from `E`. When `ρ(α)` is not trivial, neither `α` nor `−α` is
  effective.
  Route: if `h⁰(α) = 0`, the section `1` of `𝒪_E` maps to a nonzero class in
  `H¹(𝒪_S(α − E))`, dual to `H¹(𝒪_S(−α))`, and `χ(−α) = 1 + ½(α² + α · K) = 0` with
  `h²(−α) = h⁰(α − E) = 0` gives `h⁰(−α) ≥ 1`; conversely a component `C` of an effective
  divisor orthogonal to `E` has `C · E = 0`, is disjoint from `E`, has `C² < 0` by the Hodge
  index theorem and `C · K = 0`.
- The complete integral curves in `S ∖ E` are the `(−2)`-curves disjoint from `E`, and the
  roots with trivial period are the roots in the lattice they span.
- The following are equivalent: no root has trivial period; `S ∖ E` contains no complete
  curve; `−K_S` is ample.

**Checks.**
- Three points `p_1, p_2, p_3` of a smooth cubic and `α = h − e_1 − e_2 − e_3`:
  `ρ(α) = 𝒪_E(1)(−p_1 − p_2 − p_3)` is trivial exactly when the points are collinear, when the
  line is the `(−2)`-curve. For three distinct points that are not collinear `ρ(α)` has degree
  zero and is not trivial, and neither sign is effective: `α` is not, because no line passes
  through the three points, and `−α` is not, because `(−α) · h = −1` for the nef class `h`. So
  "exactly one of `±α` is effective" holds on the wall only.
- `α = e_1 − e_2`: `ρ(α) = 𝒪_E(p_1 − p_2)`, trivial exactly when `p_2` is infinitely near
  `p_1`.
- `χ(α) = 1 + ½(−2 − 0) = 0` for a root: Riemann–Roch alone gives no section, the restriction
  sequence does.
- Both signs cannot be effective: `α + (−α) = 0` would be a nonzero effective divisor of
  degree zero against an ample class.
- `E² > 0` is needed for the description of the components: on a rational elliptic surface
  with `E` a smooth fibre and `Θ` a `(−2)`-curve in a reducible fibre, `α = [Θ] + [E]` is an
  effective root (`α² = −2`, `α · E = 0`) with trivial restriction to `E`, and `E` itself is a
  component of the effective divisor.

*Needs:* §9.1, §9.2; SchemeAndStackFoundations §2.20 (Serre duality), §5.10.

### 9.4 Normal surfaces with an ample anticanonical curve in the smooth locus

Let `k` be algebraically closed, `Z` a normal projective surface, and `E ⊂ Z` a nonzero
effective Cartier divisor with support in the regular locus such that `𝒪_Z(E)` is ample and
`ω_{Z_reg} ≅ 𝒪(−E)|_{Z_reg}`. Let `π : S → Z` be the minimal resolution (a birational morphism
from a smooth projective surface contracting no `(−1)`-curve), with contracted curves
`C_1, …, C_r`. Prove:

- `π` is an isomorphism over `Z_reg`; `ω_S ≅ 𝒪_S(−E − B)` for a unique `B = ∑ b_i C_i` with
  integers `b_i ≥ 0`; on each connected component of `⋃ C_i` the `b_i` are all zero or all
  positive; `χ(𝒪_E) = 0`.
- For a singular point `p`, all `b_i` over `p` vanish if and only if all curves over `p` are
  `(−2)`-curves, and then `R¹π_*𝒪_S` vanishes at `p`. Route for the vanishing; the genus of
  the single curves does not suffice, the thickenings of the fibre matter. Let `W = ∑ w_i C_i`
  be a nonzero effective divisor supported on the curves over `p`. Their intersection matrix
  is negative definite (AlgebraicModuliForArithmeticGeometryPartII §4.5), so
  `∑ w_i (W · C_i) = W² < 0` and some `C_i` in the support of `W` has `W · C_i < 0`. In
  `0 → 𝒪_{C_i}(−(W − C_i)) → 𝒪_W → 𝒪_{W − C_i} → 0` the kernel is a line bundle on
  `C_i ≅ ℙ¹` of degree `−W · C_i + C_i² = −W · C_i − 2 ≥ −1`, with vanishing `H¹`; by induction
  on `∑ w_i` (the case `W = C_i` being `H¹(𝒪_{ℙ¹}) = 0`), `H¹(W, 𝒪_W) = 0`. Every infinitesimal
  fibre `S_n = S ×_Z Spec 𝒪_{Z,p}/𝔪^n` is a closed subscheme of such a `W` (its ideal contains a
  power of the ideal `𝒪(−∑ C_i)` of the reduced fibre), and the kernel of `𝒪_W → 𝒪_{S_n}` has
  support of dimension at most one and no `H²`; so `H¹(𝒪_{S_n}) = 0` for all `n`. By the
  theorem on formal functions (SchemeAndStackFoundations §4.9) the completion of the stalk of
  `R¹π_*𝒪_S` at `p` is zero, and the stalk, a finite module over `𝒪_{Z,p}`, is zero.
- **Dichotomy.** Either `B = 0`: then `E ∈ |−K_S|`, `−K_S` is nef, `K_S² = E²`,
  `h¹(𝒪_S) = h¹(𝒪_Z)`, and an integral curve `C ⊂ S` is contracted by `π` if and only if it is
  disjoint from `E`, if and only if it is a `(−2)`-curve. Or `B ≠ 0`: then `h¹(S, 𝒪_S) ≥ 1`, and
  `Z` is not rational. Route for the second case: `H⁰(𝒪_B) ≠ 0` injects into
  `H¹(𝒪_S(−E − B)) = H¹(ω_S)` because `H⁰(𝒪_S(−E)) = 0`.
- If `H¹(Z, 𝒪_Z) = 0`: `B = 0` if and only if every singular point is of `(−2)` type (all
  curves over it are `(−2)`-curves; the crepant case), if and
  only if `h¹(𝒪_S) = 0`; then `χ(𝒪_S) = 1`, §9.3 applies to `(S, E)`, `Z` is smooth exactly when
  `−K_S` is ample, and the roots with trivial period are the roots in the span of the `C_i`.

For the sign of `B`, represent the canonical class by the divisor of the rational
top form with divisor `−E` on the regular locus. Then `K_S + E` is supported on the
exceptional curves. Adjunction and minimality give `K_S · C_i ≥ 0` for each of them.
Each connected block of the exceptional intersection matrix is negative definite with
nonnegative off-diagonal entries. Its inverse has strictly negative entries on that
block, giving coefficients of `−(K_S + E)` that are either all zero or all positive.
Adjunction gives `χ(𝒪_E) = −E · (E + K_S)/2 = 0` because `E` misses the exceptional
curves.

**Checks.**
- The quadric cone in `ℙ³` (`ω = 𝒪(−2)` on the regular locus) with `E` a smooth intersection
  with a second quadric avoiding the vertex: `S = F_2`, `E ∼ 2σ_0 + 4f`, `B = 0`, the
  contracted curve `σ_0` is a `(−2)`-curve, `E² = 8`.
- The cone in `ℙ³` over a smooth plane cubic (`ω = 𝒪(−1)`) with `E` a hyperplane section
  avoiding the vertex: `S` is a `ℙ¹`-bundle over the cubic, the contracted curve `C` is a
  section of square `−3` with `K_S · C = 3`, so `B = C ≠ 0`, and `h¹(𝒪_S) = 1`.
- The vanishing on thickenings. For two `(−2)`-curves meeting in one point and
  `W = C_1 + C_2`: `W² = −2`, `W · C_1 = −1`, and removing `C_1` has kernel `𝒪_{C_1}(−C_2)` of
  degree `−1`, with no `H¹`. For `W = 2C` over the vertex of the quadric cone: `W · C = −4`
  and the kernel `𝒪_C(−C)` has degree `2`. On the cubic cone the same sequence for `W = C` is
  `H¹(𝒪_C) ≠ 0` for the curve `C` of genus one: the argument uses that the curves are rational
  of square `−2`.
- A smooth del Pezzo surface with a smooth anticanonical curve: `π` is the identity, `B = 0`,
  no contracted curve.

*Needs:* §5.1 (contraction of `(−1)`-curves, to pass from a resolution to the minimal one),
§9.3; EllipticKTheory §6.2 (`excellentSurfaceResolution`: a projective resolution of an
excellent surface that is an isomorphism over the regular locus); SchemeAndStackFoundations
§2.20, §4.9 (the theorem on formal functions), §4.13 (normal and regular schemes), §5.9,
§5.10; AlgebraicModuliForArithmeticGeometryPartII §4.5 (negative definiteness of the
contracted curves).

### 9.5 The determinant period on the Grothendieck group

Let `k` be algebraically closed, `X` a smooth connected projective surface, and `i : C → X` a
nonempty reduced effective Cartier divisor that is a smooth connected curve or a cycle of
rational curves, with components `C_1, …, C_t`. On `K_0(X)` (SchemeAndStackFoundations §5.7)
let `q_C(x) = (rank x, (deg (det x)|_{C_j})_j)`, `Λ_C = ker q_C`, and
`P_C = {L ∈ Pic(X) : L · C_j = 0 for all j}`. Prove:

- For a perfect complex `F` on `X`, `det(Li^*F) ≅ (det F)|_C`. This is not a new determinant
  comparison: on the smooth projective surface `X` a perfect complex is a bounded complex of
  finite locally free sheaves (the resolution property and `Chow.K0.toG0_bijective` of
  SchemeAndStackFoundations §5.7), `Li^*` is the termwise pullback, the determinant is the
  alternating tensor product of the determinants of the terms (`Chow.K0.det`), and on each term the
  comparison is Tau Ceti's `FiniteLocallyFreeSheaf.pullbackDeterminantIso`, which holds for
  every morphism of schemes with no flatness hypothesis (for a term of locally constant rank,
  `FiniteLocallyFreeSheaf.pullbackDetIso` of AlgebraicVectorBundles §3.2). Hence
  `φ_C : Λ_C → Pic⁰(C)`, `x ↦ det(Li^*x)`, is a homomorphism equal to `x ↦ (det x)|_C`, and
  `φ_C([𝒪_p]) = 𝒪_C` for every closed point `p`, on `C` or not.
- `χ_X(x, y) = −c_1(det x) · c_1(det y)` for `x, y ∈ Λ_C`, where
  `χ_X(x, y) = ∑ (−1)^i dim Ext^i(x, y)`.
- If the right radical of `χ_X` on `K_0(X)` is zero, all closed points have the same class
  `η`, and `0 → ℤη → Λ_C → P_C → 0` (the second map `det`) is split exact, with the splitting
  `s(L) = [L] − [𝒪_X] − (χ(L) − χ(𝒪_X))η`; so `Λ_C/ℤη ≅ P_C` and `φ_C` induces `L ↦ L|_C`.
- For a cycle with `C · C_j = 0` for all `j`, with no hypothesis on the radical:
  `det [𝒪_C] = 𝒪_X(C)` (from `0 → 𝒪_X(−C) → 𝒪_X → 𝒪_C → 0`), `[𝒪_C] ∈ Λ_C`, and
  `φ_C([𝒪_C]) = 𝒪_X(C)|_C`. If moreover the right radical of `χ_X` is zero, so that `s` is
  defined, then `[𝒪_C] = s(𝒪_X(C))` (the two differ by a multiple of `η`, and both have Euler
  characteristic `0`).
- If the right radical of `χ_X` is zero: for an anticanonical cycle `φ_C ∘ s` is the period
  point of §7.3, and for a smooth anticanonical curve it is the period of §9.3. The splitting
  `s`, and every statement that uses it, carries this hypothesis.

For the splitting, use Riemann–Roch in the Euler pairing. Every point class pairs
on the right as the rank functional. With zero right radical these classes all
equal `η`. Every rank-zero class with trivial determinant equals its Euler
characteristic times `η`, since the difference has zero pairing against every class
by Riemann–Roch. The displayed splitting has the prescribed determinant and Euler
characteristic zero, which also proves its additivity.

**Checks.**
- `x = [𝒪(A)] − [𝒪]`, `y = [𝒪(B)] − [𝒪]`: Riemann–Roch gives
  `χ(B − A) − χ(B) − χ(−A) + χ(𝒪) = −A · B`.
- A point `p ∈ C`: `Li^*𝒪_p` has two nonzero cohomology sheaves, both `𝒪_p`, and determinant
  `𝒪_C`: a trivial determinant does not mean a zero restriction.
- `ℙ²`: `K_0` has the basis `[𝒪], [𝒪(1)], [𝒪(2)]` with unipotent Euler matrix, the radical is
  zero, and `η = [𝒪] − 2[𝒪(1)] + [𝒪(2)]`.
- The termwise determinant: for the complex `𝒪 → 𝒪(H)` in degrees `0` and `1`, the determinant
  is `𝒪 ⊗ 𝒪(H)^{-1} = 𝒪(−H)`, the dual being on the term of odd degree, and both sides of the
  comparison are `𝒪_C(−H)`.
- The radical can be nonzero, and then `s` is not defined: on a smooth projective surface
  `X → B` fibred over a curve of genus one with a section and with a fibre that is a cycle
  `C` (a base change of a rational elliptic surface along a double cover of `ℙ¹` by an
  elliptic curve, unramified over the singular fibres), the pullback `M` of a nontrivial line
  bundle of degree zero on `B` is nontrivial, and `[M] − [𝒪_X]` has rank zero and numerically
  trivial determinant, so it lies in the right radical by Riemann–Roch. Here `C · C_j = 0`
  and `φ_C([𝒪_C]) = 𝒪_X(C)|_C` still holds.

*Needs:* §6.1, §7.3, §9.3; SchemeAndStackFoundations §5.7 (`K_0`, `Chow.K0.det`, the resolution
property), §5.8, §5.10; Tau Ceti `FiniteLocallyFreeSheaf.pullbackDeterminantIso`;
AlgebraicVectorBundles §3.2 (`FiniteLocallyFreeSheaf.pullbackDetIso`).

### 9.6 The rank and degree kernel for a smooth anticanonical boundary

Let `k` be algebraically closed, `(S, E)` an elliptic pair with a plane marking, `3 ≤ r ≤ 8`,
`n = 9 − r`, infinitely near centres allowed. Let `F_1, …, F_m` be perfect complexes whose
classes form a basis of `K_0(S)` with Euler matrix `χ(F_i, F_j)` upper triangular with ones on
the diagonal (a full exceptional collection gives one). Put `v_i = (rank, deg)(Li^*F_i) ∈ ℤ²`,
`V(x) = ∑ x_i v_i`, `L = ker V` and `b` the ordered form of §7.2 for this order. Prove:

- **The skew-Euler comparison.** For perfect complexes `F, G` on `S`,
  `χ_E(Li^*F, Li^*G) = χ_S(F, G) − χ_S(G, F) = det(v(F), v(G))`, where
  `v = (rank, deg) ∘ Li^*`. This holds on all of `K_0(S)`, not only in rank zero. Route: since
  `ω_S ≅ 𝒪_S(−E)`, tensoring `0 → 𝒪_S(−E) → 𝒪_S → i_*𝒪_E → 0` with `G` gives an exact triangle
  `G ⊗ ω_S → G → i_*Li^*G`; applying `χ_S(F, −)` and the adjunction
  `Ext^•_S(F, i_*Li^*G) = Ext^•_E(Li^*F, Li^*G)` gives
  `χ_E(Li^*F, Li^*G) = χ_S(F, G) − χ_S(F, G ⊗ ω_S)`, and Serre duality on the surface gives
  `χ_S(F, G ⊗ ω_S) = χ_S(G, F)` (the degrees `i` and `2 − i` have the same parity). On the
  curve `E` of genus one, Riemann–Roch gives
  `χ_E(A, B) = rank A · deg B − rank B · deg A` for perfect complexes `A, B`.
- **The ordered form is the Euler form.** `b(x, y) = χ_S(∑ x_i [F_i], ∑ y_i [F_i])` for all
  `x, y ∈ ℤ^m`: for `i < l` the comparison gives
  `det(v_i, v_l) = χ(F_i, F_l) − χ(F_l, F_i) = χ(F_i, F_l)`, because the Euler matrix is upper
  triangular; the diagonal entries of both matrices are `1`; and below the diagonal both
  vanish. With §9.5, `b(x, y) = −c_1(det x) · c_1(det y)` on `L ⊆ Λ_E`, which is what
  identifies `b|_L` in the items below.

- `m = r + 3 = 12 − n` and `V` is surjective. The coefficient vector `d` of the class `η` of a
  point is primitive, lies in `L`, and spans the radical of `b|_L`; `w ∈ L` has `b(w, w) = 0`
  exactly when `w ∈ ℤd`.
- `(L, b) ≅ (R_r, −·) ⊕ (ℤ, 0)` with `d ↦ (0, 1)`: `b|_L` is positive semidefinite and
  `L/ℤd` is the root lattice of §9.2.
- `x ↦ ⊗ (det Li^*F_i)^{x_i}` is a homomorphism `L → Pic⁰(E)` equal to
  `(α, c) ↦ 𝒪_S(α)|_E`; the vectors of square `2` modulo `ℤd` correspond to the roots, and the
  period is nontrivial on all of them exactly when `−K_S` is ample.

**Checks.**
- `r = 3`: `m = 6`, `rank L = 4`, `L/ℤd ≅ Q(A_2) ⊕ Q(A_1)`, `8` roots. `r = 8`: `m = 11`,
  `rank L = 9`, `Q(E_8)`, `240` roots.
- The same ranks and root numbers as the cycle side of §8.4 for `n = 6, 5, 4, 3`.
- The skew-Euler comparison on classes of nonzero rank: for `F = 𝒪`, `G = 𝒪(h)` on a plane
  blow-up, `χ_S(F, G) = h⁰(𝒪_{ℙ²}(1)) = 3` and `χ_S(G, F) = χ(𝒪(−h)) = 0`, while
  `v(F) = (1, 0)`, `v(G) = (1, 3)` and `det = 3`. The rank-zero identity of §9.5 says nothing
  about this pair.
- The sign: `χ(∑ d_i [F_i]) = χ(𝒪_p) = 1` for the coefficient vector `d` of the class of a
  point, and `χ(∑ (−d_i) [F_i]) = −1`, while `χ(d, d) = χ(−d, −d) = 0`: the Euler
  characteristic distinguishes `d` from `−d`, and the radical form does not.

*Needs:* §7.2, §9.2, §9.3, §9.5; SchemeAndStackFoundations §2.20 (Serre duality on a smooth
projective surface) and §5.8 (Riemann–Roch on the curve `E`).

### Examples

The cubic surface (`r = 6`) with its `27` lines and `72` roots; the degree four del Pezzo
surface as an intersection of two quadrics and its cone degenerations (§9.4).

### Dependencies

Layers 5 and 7; EllipticKTheory §6.2; SchemeAndStackFoundations §2.20, §4.9, §4.13,
§5.7–§5.10; AlgebraicModuliForArithmeticGeometryPartII §4.5; AlgebraicVectorBundles §3.2;
NeronModelsAndSemistableAbelianVarietiesPartII §4.16;
`TauCeti.DynkinType.norm_rootLattice_eq_two_iff` and
`TauCeti.DynkinType.representationNumber_rootLattice_two`.

## Layer 10: families of plane-marked elliptic pairs

### 10.1 Families and their full restriction

Let `T` be a locally noetherian scheme and `π : E → T` a smooth proper morphism whose geometric
fibres are connected curves of genus one; no section, no reducedness of `T` and no hypothesis
on the characteristic are assumed. Fix `r ≥ 1`. A *family of plane-marked pairs* over `T` is a
smooth proper morphism `f : S → T`, a closed immersion `j : E → S` over `T` that is a relative
effective Cartier divisor, and a homomorphism `μ : P_r → Pic_{S/T}(T)` to the fppf relative
Picard sheaf, such that on every geometric fibre there is an isomorphism of `S_t` with the
blow-up of `ℙ²` at `r` distinct points under which `μ(h)`, `μ(e_i)` are the class of a line and
the exceptional curves in order and `j(E_t)` is the strict transform of a smooth cubic through
the points. A blow-down morphism, exceptional divisors and projectivity of `f` are not part of
the data. An *isomorphism* of families is an isomorphism of `S` over `T` that is the identity
on `E` and respects `μ`. The *full restriction* is `ℓ_S = j^* ∘ μ : P_r → Pic_{E/T}(T)`, with
`ℓ_S(h)` of degree three and `ℓ_S(e_i)` of degree one on the fibres. Prove:

- The definition is stable under base change `T′ → T`, and `ℓ` commutes with it.
- The degree-one Abel map `E(T) → Pic¹_{E/T}(T)`, `p ↦ [𝒪_E(p)]`, is bijective, for every `T`:
  the morphism of fppf sheaves `a_1 : E → Pic¹_{E/T}` defined by the diagonal divisor is an
  isomorphism. The projective case is imported, not proved here: for `E → T` projective over a
  noetherian base, `a_1` is the section-free Abel map of JacobianChallengePartII §2.1, with
  its compatibility with arbitrary base change; for a class `α` of degree one the morphism
  `i_α : E → J`, `P ↦ a_1(P) − α`, to the Jacobian of §0.3 there is a closed immersion and, in
  genus one, an isomorphism `E ≅ J`, in every characteristic (§2.4 there; over a field,
  `a_1` is an isomorphism of torsors also when the curve has no rational point, §2.1 there).
  When `E → T` has a section `o`, the class `α = [𝒪_E(o)]` is of degree one,
  `i_α(P) = a_1(P) − a_1(o)`, and `a_1` is the composite of the isomorphism `i_α` with the
  translation `J → Pic¹_{E/T}` by `α`, hence an isomorphism. What is proved here is the
  extension from a projective family with a section to a smooth proper `E → T` over a locally
  noetherian base, by fppf descent:
  being an isomorphism of sheaves is fppf local on `T`; the smooth surjection `E → T` is an
  fppf cover over which `E` acquires the diagonal section `o`; with a section, `𝒪(3o)` is
  relatively very ample, so `E` is projective Zariski locally on the base, the imported
  statement applies there with `α = [𝒪(o)]`, and `a_1` commutes with the base change.
- For `T = Spec k` with `k` algebraically closed, a family is an elliptic pair of §9.1 with a
  plane marking whose centres are distinct points of `ℙ²`.

**Checks.**
- `r = 1`, `T` a point: `S` is the blow-up of `ℙ²` at a point `p` of the cubic,
  `ℓ(h) = 𝒪_E(1)`, `ℓ(e_1) = 𝒪_E(p)`.
- Two infinitely near centres are excluded: the class `e_1` would then be represented by a
  reducible curve, and the family statement of §10.2 is not claimed for them.
- Equality of `ℓ` is equality of sections of the Picard sheaf over `T`, which is stronger
  than equality on every fibre when `T` is not reduced.
- The pointed form: for an elliptic curve `(E, o)` over a field, `a_1(o) = [𝒪_E(o)]` and
  `i_α(P) = a_1(P) − a_1(o) = [𝒪_E(P − o)]`, which is `P` under `J(E) ≅ E`; the same formula
  holds for sections over the dual numbers, where it is the identity on tangent displacements.
- The Abel map over the dual numbers `A = k[ε]/(ε²)`: two sections of `E_A` with the same
  closed point and first-order difference `ε ≠ 0` have the same class on the closed fibre and
  different images under `a_1`, which is injective on `A`-points; a statement on fibres alone
  would not see this, so the isomorphism is needed at the level of sheaves.

*Needs:* §9.1, §9.2; Tau Ceti `TauCeti.AlgebraicGeometry.relativePicardPresheaf` and its fppf
sheafification `TauCeti.AlgebraicGeometry.relativePicardFppfSheaf`; SchemeAndStackFoundations
§3.4, §3.7; JacobianChallengePartII §0.3 (the Jacobian and `Pic¹`), §2.1 (the section-free
Abel map and its base change), §2.4 (the degree-one Abel map is a closed immersion, and an
isomorphism in genus one).

### 10.2 Reconstruction and uniqueness

Prove (Mérindol, §2.1–§2.3; Looijenga 1982, appendix):

- **Comparison.** Two families of plane-marked pairs over `T` are isomorphic if and only if
  their full restrictions are equal. The isomorphism is unique and commutes with base change;
  in particular a family has no nontrivial automorphism, also over a non-reduced base.
- **Reconstruction.** For every `H ∈ Pic³_{E/T}(T)` and every `r`-tuple of sections
  `p_1, …, p_r ∈ E(T)` that are pairwise distinct on every geometric fibre, there is a family,
  unique up to unique isomorphism, with `ℓ(h) = H` and `ℓ(e_i) = [𝒪_E(p_i)]`; it is projective
  over `T` Zariski locally on `T`, and `μ(a) = [j(E)]`.
- **Classification.** `(S, j, μ) ↦ (ℓ(h), p_1, …, p_r)` is an equivalence from the groupoid of
  families of plane-marked pairs over `T` to the set of such data, compatible with base
  change.

Route. Cohomology and base change is used in the form of JacobianChallenge §C.2: for a proper
flat morphism to an affine noetherian base `Spec A` and a locally free sheaf, a bounded complex
of finite projective `A`-modules computes the cohomology after every base change `A → B`, flat
or not; when the higher cohomology of the fibres vanishes, the direct image is locally free
and commutes with every base change, in particular with `k[ε]/(ε²) → k`. (i) A line bundle
representing `μ(e_i)` fppf locally has `h⁰ = 1`, `h¹ = h² = 0` on
every fibre, so by cohomology and base change its sections define a relative effective Cartier
divisor `ℰ_i`, independent of the representative, with fibres the exceptional curves, and
`ℰ_i ∩ j(E)` is a section `p_i` with `ℓ(e_i) = [𝒪_E(p_i)]`. (ii) A line bundle representing
`μ(h)` has `h⁰ = 3`, `h¹ = h² = 0` on fibres and is generated by its sections; restriction to
`E` is an isomorphism on sections because `H^i(S_t, h − a) = 0` for `i = 0, 1`; so the morphism
it defines identifies with a morphism from `S` to the projective bundle `ℙ` of the rank three
bundle `π_*ℋ`, where `ℋ` represents `H` locally, a bundle over `T` that depends only on
`(E, H)` because twisting `ℋ` by a line bundle from `T` does not change it, and that carries
`E` embedded by `H`. (iii) The morphism `c : S → ℙ` so defined is the blow-up of the sections
`p_i ⊂ E ⊂ ℙ`. That it is so on every fibre does not identify the centre over a non-reduced
base; the steps are these. *The image of `ℰ_i`.* The morphism `g_i : ℰ_i → T` is smooth and
proper with fibres `ℙ¹`, so `g_{i*}𝒪 = 𝒪_T` after every base change, and the representative
`ℳ` of `μ(h)` has degree `h · e_i = 0` on its fibres; by cohomology and base change `ℳ|_{ℰ_i}`
is the pullback of the line bundle `g_{i*}(ℳ|_{ℰ_i})` of `T`. So the surjection from the
pullback of `π_*ℋ` onto `ℳ|_{ℰ_i}` that defines `c|_{ℰ_i}` is the pullback of a surjection on
`T` (adjunction, and `g_i` is faithfully flat), and `c|_{ℰ_i} = s_i ∘ g_i` for a section `s_i`
of `ℙ`, as morphisms of schemes. Composing with the section `ℰ_i ∩ j(E)` of `g_i`, on which
`c` is the embedding of `E`, gives `s_i = p_i`. *The ideal.* Let `Z ⊂ ℙ` be the union of the
sections `p_i(T)`, pairwise disjoint and flat over `T`, so that the formation of `ℐ_Z`
commutes with every base change. The `ℰ_i` are pairwise disjoint and lie in `c^{-1}(Z)` as
schemes, so `c^*ℐ_Z → 𝒪_S` has image in `𝒪_S(−∑ ℰ_i)`; on every geometric fibre `c_t` is the
blow-up of the `r` points and `c_t^*ℐ_{Z_t} → 𝒪(−∑ ℰ_{i,t})` is surjective; hence the
cokernel of `c^*ℐ_Z → 𝒪_S(−∑ ℰ_i)` vanishes on the fibres and so vanishes (Nakayama), and
the inverse image ideal of `Z` is the invertible ideal `𝒪_S(−∑ ℰ_i)`. *The isomorphism.* The
universal property of the blow-up gives a morphism `S → Bl_Z ℙ` over `ℙ`; both sides are
proper and flat over `T` (§7.5 for the blow-up of the sections) and the morphism is an
isomorphism on every geometric fibre, so it is finite, its map of structure sheaves is
surjective (Nakayama) and the kernel of that map vanishes on the fibres because the target
is flat over `T`, hence vanishes. The blow-up of a section of a smooth family of surfaces
commutes with every base change (§7.5), which is what makes the reconstruction compatible
with base change and gives the fibres over non-reduced bases. (iv) An automorphism of `ℙ` over an Artinian base that is the identity
on the embedded cubic `E` is the identity (`H⁰(T_{ℙ²}(−3)) = 0`), which gives uniqueness, and
uniqueness gives descent of the local constructions.

**Checks.**
- `r = 0` is a plane bundle with a cubic, classified by `H` alone: the family is `(ℙ, E)`,
  where `ℙ` is obtained by fppf descent from the bundles `ℙ(π_*ℋ)` for local representatives
  `ℋ` of `H`, and it need not be the projectivisation of a vector bundle on `T` when `E → T`
  has no section. For `r ≥ 1` the section `p_1` rigidifies a representative of `H`, and `ℙ` is
  the projectivisation of `π_*ℋ` for the rigidified `ℋ`. The theorem is stated for `r ≥ 1`, and
  its proof covers `r = 0` in this twisted form.
- `r ≤ 8` and ampleness of `−K` are not used: for `r = 12` the fibres have `K² = −3` and the
  statement holds.
- Equality of the normal bundle classes `ℓ(a)` alone does not give an isomorphism: translating
  all `p_i` by a point `t` of order `9 − r` and `H` by `3t` keeps `ℓ(a)` (§10.3).
- Over `T = Spec k[ε]/(ε²)` two families with the same closed fibre and different first-order
  positions of `p_1` have different `ℓ(e_1)` and are not isomorphic. In step (iii), with
  local coordinates `x, y` of `ℙ` at the centre, the two centres have the ideals `(x, y)` and
  `(x − ε, y)`, equal modulo `ε`; the factorisation of `c|_{ℰ_1}` through a section of `ℙ`
  returns the second one for the second family (`c^*(x − ε)` and `c^*y` vanish on `ℰ_1`,
  `c^*x` restricts to `ε`), which the blow-downs of the fibres do not see.

*Needs:* §7.5 (blow-up of a section and arbitrary base change), §10.1; JacobianChallenge §C.2
(the finite projective complex, cohomology and base change); SchemeAndStackFoundations §2.6
(coherent cohomology), §4.11 (blow-ups); Tau Ceti `TauCeti/AlgebraicGeometry/Blowup/`.

### 10.3 What the periods of degree zero determine

Assume `E → T` has a section `o`, and identify `E ≅ Pic⁰_{E/T}` by `z ↦ [𝒪_E(z − o)]`. Let
`n = 9 − r` and `ρ = ℓ|_{R_r}`. If two families have
the same `ρ`, there is a unique `t ∈ E(T)` with `ℓ′(h) − ℓ(h) = 3t` and `p′_i = p_i + t` for all
`i`, and a unique isomorphism `S ≅ S′` respecting the markings and inducing the translation by
`t` on `E`. The classes `ℓ(a)` of the normal bundle also agree if and only if `[n]t = 0`.
Requiring the identity on `E` forces `t = 0`. Set `t = p′_1 − p_1`. Equality of
the restrictions on `e_i − e_1` and `h − 3e_1` gives the displayed equalities of
the marked data. Translations on the genus-one curve carry the degree-three line
bundle and the marked sections to the corresponding data for the second family,
so §10.2 gives the isomorphism. Evaluating the difference on `a = 3h − ∑ e_i`
gives `[9−r]t`.

**Checks.**
- `r = 1`: `R_1 = ℤ(h − 3e_1)`, `ρ(h − 3e_1) = H − 3p_1`, and `t = p′_1 − p_1`.
- `ℓ(a) = 3H − ∑ p_i` changes by `9t − rt = nt`.
- `r = 9`: `n = 0` and fixing the normal bundle removes no translation.

*Needs:* §10.2.

### 10.4 The family of marked del Pezzo pairs over the space of periods

Let `(E, o)` be an elliptic curve over a field `k`, `1 ≤ r ≤ 8`, `n = 9 − r`,
`𝖳 = Hom(R_r, E)`, an abelian variety isomorphic to `E^r`, and
`𝖳° = {ρ : ρ(α) ≠ o for all α ∈ Δ_r}`. Prove:

- `𝖳°` is open and nonempty.
- There is a family of plane-marked pairs `(𝒮, j, μ)` over `𝖳°` with boundary `E × 𝖳°`, whose
  geometric fibres are del Pezzo surfaces of degree `n`, with `𝒮 → 𝖳°` projective, and with
  tautological periods: `j_ρ^*𝒪(μ(α)) = ρ(α)` for all `α ∈ R_r`.
- It is the family of §10.2 for the unique data `(H, p_1, …, p_r)` with `p_1 = o` and these
  periods; over every local Artinian `k`-algebra a lift of the period determines a unique lift
  of the normalised data.
- For `k = ℂ`, `E = ℂ^×/q^ℤ` with `0 < |q| < 1`, and an exact sequence
  `0 → ℤδ → K → R_r → 0` of lattices: the map
  `{χ ∈ Hom(K, ℂ^×) : χ(δ) = q} → 𝖳(ℂ)`, `χ ↦ (α ↦ [χ(α̃)])`, is a holomorphic covering with
  fibres torsors under `Hom(R_r, ℤ)`. The family `𝒮` lives over `𝖳°` only: the pullback of its
  analytification along the restriction of the covering to the inverse image of `𝖳°(ℂ)`, the
  open set of the `χ` with `χ(α̃) ∉ q^ℤ` for every root `α`, is a smooth projective analytic
  family whose period at `χ` is `α ↦ [χ(α̃)]`.

Route: for `r ≥ 3` the basis `α_0, α_1, …, α_{r−1}` of §9.2 gives
`p_{i+1} = p_i − ρ(α_i)` and `H = ρ(α_0) + p_1 + p_2 + p_3`; for `r = 1, 2` the bases
`h − 3e_1` and `e_1 − e_2, h − 3e_1`. By §9.3 the fibre over `ρ` has `−K` ample exactly when no
root has trivial period; the complement of `𝖳°` is a finite union of proper closed subgroups.

**Comparison over analytic bases.** The uniqueness of §10.2 holds for analytic pullbacks of
algebraic families, over every complex analytic space, reduced or not, for every `r ≥ 1` (no
ampleness is used). Let `B_0` be a scheme locally of finite type over `ℂ` and `E → B_0` a
smooth projective morphism with geometric fibres connected curves of genus one, so that
`𝒫 = Pic³_{E/B_0} ×_{B_0} (Pic¹_{E/B_0})^r` is a scheme, separated and locally of finite type
over `B_0` (JacobianChallengePartII §0.3). For `i = 1, 2` let `b_i : B_i → B_0` be a morphism
of schemes locally of finite type over `ℂ` and `(S_i, j_i, μ_i)` a family of plane-marked
pairs over `B_i` with boundary `E ×_{B_0} B_i`; its full restriction is a morphism
`ℓ_i : B_i → 𝒫` over `B_0` (the values of `ℓ_{S_i}` on `h, e_1, …, e_r`). Let `T` be a complex
analytic space and `u_i : T → B_i^an` holomorphic maps with
`b_1^an ∘ u_1 = b_2^an ∘ u_2 = w`. The *pullback families* are the analytic spaces
`𝒮_i = T ×_{B_i^an} S_i^an` over `T`; both contain `ℰ = T ×_{B_0^an} E^an` as a closed subspace,
and for a point `t ∈ T` the fibre of `𝒮_i` is the analytification of the fibre of `S_i` at
`u_i(t)`, whose Picard group carries the marking `μ_i` (line bundles on it are algebraic,
ComplexComparisonPartII C1.9). An *isomorphism of pullback families* is an isomorphism of
analytic spaces `𝒮_1 → 𝒮_2` over `T` that restricts to the identity of `ℰ` and whose pullback
matches the markings on the fibre at every point of `T`. Prove:

- There is an isomorphism of pullback families `𝒮_1 → 𝒮_2` if and only if
  `ℓ_1^an ∘ u_1 = ℓ_2^an ∘ u_2` as holomorphic maps `T → 𝒫^an` (the two pullback families have
  the same full restriction); equality at the points of `T` does not suffice when `T` is not
  reduced. The isomorphism is then unique.
- The isomorphism commutes with every analytic base change `T′ → T`; in particular a pullback
  family has no automorphism other than the identity, also over a non-reduced `T`.

Route. *Existence.* Let `Z ⊆ B_1 ×_{B_0} B_2` be the equaliser of `ℓ_1 ∘ pr_1` and
`ℓ_2 ∘ pr_2`, a closed subscheme because `𝒫 → B_0` is separated. Over `Z` the two families
have equal full restrictions, so §10.2 gives a unique isomorphism `Θ` between their pullbacks
to `Z`, the identity on the boundary and respecting the markings. Analytification preserves
fibre products and closed subschemes with their full ring sheaves, hence equalisers
(ComplexComparisonPartII §C-1.1), so `(u_1, u_2)` is a holomorphic map `T → Z^an`, and the
pullback of `Θ^an` along it is an isomorphism of pullback
families; its formation commutes with base change in `T`. *Uniqueness.* It suffices that an
automorphism `F` of a pullback family `𝒮 = T ×_{B^an} S^an` is the identity. For a point `t`
and `m ≥ 1` let `A = 𝒪_{T,t}/𝔪_t^m`, a local Artinian `ℂ`-algebra; the holomorphic map from
the analytic space of `Spec A` to `B^an` is the analytification of a morphism `Spec A → B`,
and the restriction of `𝒮` is the analytification of the family `S_A` over `Spec A`, a proper
scheme over `ℂ`. By the algebraicity of holomorphic maps between proper complex schemes with
nilpotents (ComplexComparisonPartII C4.4), `F` restricts to the analytification of an
automorphism `F_A` of `S_A` over `A`, the identity on `E_A`. It respects the marking on the
closed fibre, hence the marking `μ_A`, because `Pic(S_A) → Pic(S_t)` is injective
(`H¹(S_t, 𝒪) = 0`). By §10.2 over the Artinian base `Spec A`, `F_A` is the identity. So `F` is
the identity on points, and for a point `s` of `𝒮` over `t` the endomorphism `F^♯ − id` of the
noetherian local ring `𝒪_{𝒮,s}` has image in `⋂_m 𝔪_t^m 𝒪_{𝒮,s} = 0` (Krull's intersection
theorem). *Necessity.* Let `F : 𝒮_1 → 𝒮_2` be an isomorphism of pullback families. Two
holomorphic maps from `T` to an analytic space are equal as soon as their restrictions to
every `Specan 𝒪_{T,t}/𝔪_t^m` are equal (the two homomorphisms into the noetherian local ring
`𝒪_{T,t}` agree modulo every power of `𝔪_t`; Krull). Over `A = 𝒪_{T,t}/𝔪_t^m` the restriction
of `F` is, as in the proof of uniqueness, the analytification of an isomorphism
`S_{1,A} → S_{2,A}` of families of plane-marked pairs over `Spec A`, the identity on `E_A` and
compatible with the markings; an isomorphism of families pulls `j_2^* ∘ μ_2` back to
`j_1^* ∘ μ_1`, so `ℓ_1 ∘ u_1` and `ℓ_2 ∘ u_2` agree on `Spec A`. No analytic relative Picard
sheaf is used: the equality of full restrictions is an equality of holomorphic maps to the
analytification of the algebraic Picard scheme.

**Comparison with an identification of the boundaries.** The boundaries of two families need
not be pulled back from one algebraic family, and an identification of them over `T` need
not be the identity: it may vary holomorphically with the point of `T`. For a family of
plane-marked pairs with `r ≥ 1` over a base `B` with boundary `E → B`, its *marked points* are
the sections `σ = (h, p_1, …, p_r)` of `E → B` with `[𝒪_E(p_i)] = ℓ(e_i)` and
`[𝒪_E(h)] = ℓ(h) − 2ℓ(e_1)`, which exist and are unique by the Abel bijection of §10.1; they
determine `ℓ`, and `(H, L_1, …, L_r) ↦ (a_1^{-1}(H − 2L_1), a_1^{-1}(L_1), …, a_1^{-1}(L_r))` is
an isomorphism from `𝒫` to the `(r + 1)`-fold fibre power of `E`. For `k = 1, 2` let `B_k` be a
scheme locally of finite type over `ℂ`, `E_k → B_k` smooth and projective with geometric
fibres connected curves of genus one, and `(S_k, j_k, μ_k)` a family of plane-marked pairs
over `B_k` with boundary `E_k` and marked points `σ_k`. Let `T` be a complex analytic space,
`u_k : T → B_k^an` holomorphic, `ℰ_k = T ×_{B_k^an} E_k^an`, `𝒮_k = T ×_{B_k^an} S_k^an`, and
`σ_k^T` the `r + 1` holomorphic sections of `ℰ_k → T` pulled back from `σ_k`. Let
`ψ : ℰ_1 → ℰ_2` be an isomorphism of analytic spaces over `T`. An *isomorphism of pullback
families over `ψ`* is an isomorphism of analytic spaces `𝒮_1 → 𝒮_2` over `T` that restricts to
`ψ` on the boundaries and whose pullback matches the markings on the fibre at every point.
Prove:

- There is an isomorphism of pullback families over `ψ` if and only if `ψ ∘ σ_1^T = σ_2^T`
  (equality of `r + 1` holomorphic sections of `ℰ_2 → T`). It is then unique, and it commutes
  with every analytic base change `T′ → T`.
- If `E_1` and `E_2` are pulled back from one `E → B_0` and `ψ` is the identity, the condition
  is `ℓ_1^an ∘ u_1 = ℓ_2^an ∘ u_2`, and this is the comparison above.
- *Holomorphic sections of a pulled back line bundle.* Let `X → B` be smooth and projective
  over a scheme locally of finite type over `ℂ`, `ℋ` a line bundle on `X` with `H¹ = 0` on
  every fibre, `V` the locally free direct image of `ℋ`, and `u : T → B^an` holomorphic. Then
  every holomorphic section of the pullback of `ℋ^an` over the inverse image of an open
  `T′ ⊆ T` is, uniquely, a section of `u^*V^an` over `T′`.

Route. *Sections.* Over `A = 𝒪_{T,t}/𝔪_t^m` the pullback is the analytification of the proper
scheme `X_A` with the line bundle `ℋ_A`, whose holomorphic sections are algebraic
(ComplexComparisonPartII C1.9) and form `V ⊗ A` (cohomology and base change, JacobianChallenge
§C.2). Let `s_1, …, s_d` be a frame of `V` near `u(t)`. Uniqueness: if `∑ a_i s_i = 0` with
`a_i` holomorphic, the `a_i` vanish in every `A`, hence vanish (Krull). Existence: choose
points `x_1, …, x_d` of the fibre at `t` at which the evaluations of `s_1, …, s_d` are
independent, and holomorphic sections of the smooth map `T ×_{B^an} X^an → T` through them,
near `t`; the matrix `(s_i(x_j))` is invertible near `t`, so for a holomorphic section `s`
there are holomorphic `a_i` with `s − ∑ a_i s_i` vanishing along all `x_j`; over every `A` at
every nearby point this difference is a combination of the `s_i` vanishing along the `x_j`,
hence zero, so it is zero (Krull). *Uniqueness* of the isomorphism over `ψ`: two of them differ by
an automorphism of `𝒮_1` that is the identity on `ℰ_1`, which is the identity by the
comparison above. *Necessity.* Over `A` the maps `ψ` and the isomorphism are analytifications
of isomorphisms `ψ_A : E_{1,A} → E_{2,A}` and `S_{1,A} → S_{2,A}` over `A`
(ComplexComparisonPartII C4.4); so `(S_{2,A}, j_2 ∘ ψ_A, μ_2)` is a family of plane-marked
pairs with boundary `E_{1,A}` isomorphic to `(S_{1,A}, j_1, μ_1)`, their full restrictions are
equal (§10.2), that is `ψ_A^*𝒪(x) ≅ 𝒪(ψ_A^{-1} ∘ x)` for the marked points `x` of the second
family, and by the Abel bijection `ψ_A ∘ σ_{1,A} = σ_{2,A}`; Krull gives the equality over
`T`. *Existence*, locally on `T` (the local isomorphisms glue by uniqueness). On `E_k` let
`ℋ_k = 𝒪(h_k + 2p_{k,1})`, of degree three with class `ℓ_k(h)`, and `V_k` its direct image, of
rank three; `E_k` is embedded in `ℙ(V_k)` by the sections of `ℋ_k`. Since `ψ` carries the
sections `h_1^T, p_{1,1}^T` to `h_2^T, p_{2,1}^T`, it carries the ideal of one divisor to that
of the other: `ψ^*ℋ_2^T ≅ ℋ_1^T`. By the item on sections, pulling sections back by `ψ` is a
holomorphic isomorphism `u_2^*V_2^an → u_1^*V_1^an`, that is, a holomorphic map `g` from `T`
to the analytification of the scheme `G` of linear isomorphisms between the pullbacks of
`V_2` and `V_1` to `B_1 × B_2`; let `γ` be the induced isomorphism of the two plane bundles
over `G`. Over every `A` the restriction of `g` is the algebraic pullback of sections by
`ψ_A`, and since the curves are embedded by these sections, `γ` restricts there to `ψ_A` on
the embedded curves. Let `G′ ⊆ G` be the closed subscheme
over which `γ(E_1) = E_2`: the equaliser of the two morphisms from `G` to the Hilbert scheme
of `ℙ(V_2)` given by `γ(E_1)` and `E_2`, closed because the Hilbert scheme is separated
(SchemeAndStackFoundations §4.14). The two composites `T → Hilb^an` agree over every `A`,
by the last sentence, so they are equal (Krull) and `g` maps to
`G′^an` (ComplexComparisonPartII §C-1.1). Over `G′` the restriction `β` of `γ` is an algebraic
isomorphism of the two curves; its pullback along `g` and `ψ` agree over every `A`, hence are
equal. So `(S_1, j_1, μ_1)` and `(S_2, j_2 ∘ β, μ_2)`, pulled back to `G′`, are two families
with the boundary `E_1 ×_{B_1} G′`; their marked points are `σ_1` and `β^{-1} ∘ σ_2`, whose
pullbacks to `T` agree by hypothesis, so their full restrictions agree as holomorphic maps on
`T`; and the comparison above, with `B_0 = B_1 = B_2 = G′`, gives the isomorphism. The
representability of holomorphic isomorphisms between pullbacks of arbitrary projective flat
families by the analytification of an Isom scheme is not used and not claimed.

**Checks.**
- `r = 1`: `Δ_1 = ∅`, `𝖳° = 𝖳 = E`, all surfaces are the blow-up of `ℙ²` at one point, and the
  embedding of `E` varies with `H = 3o + ρ(h − 3e_1)`.
- `r = 2`: `𝖳° = {ρ(e_1 − e_2) ≠ o}`, the condition `p_1 ≠ p_2`.
- `r = 3`: the walls are `p_i = p_j` and `H = p_1 + p_2 + p_3` (collinear points), `8/2 = 4`
  subgroups.
- The analytic comparison over the double point `T = Specan ℂ[ε]/(ε²)`, `r = 1`,
  `B_1 = B_2 = Pic³_E × E` with the universal family and a constant curve `E`: two holomorphic
  maps `u_1, u_2` with the same closed point `(H, p)` and tangent vectors `(0, v_1)`, `(0, v_2)`
  give pullback families with the same closed fibre; they are isomorphic exactly when
  `v_1 = v_2`, since `ℓ(e_1) ∘ u_i` is the point `p` with tangent vector `v_i`. A comparison
  of fibres alone would identify them for all `v_1, v_2`, and so would the condition
  `ℓ_1(u_1(t)) = ℓ_2(u_2(t))` at the one point `t` of `T`: with a local parameter `z` at `p`,
  `u_1^*z = 0` and `u_2^*z = ε` have the same value `0` at the point and differ by `ε`. The
  equaliser of the two functions `0` and `ε` on `T` is the reduced point, cut out by `(ε)`.
- A varying identification of the boundaries. `T` a disc, `r = 1`, a constant curve `E` with
  origin, `t : T → E` a nonconstant holomorphic map, the first family with data `(H, p)`
  constant and the second with `(H + 3t, p + t)`; `ψ` the translation by `t` on `T × E`. The
  marked points are `(h, p)` with `[h] = H − 2p`, and `(h + t, p + t)`, since
  `H + 3t − 2(p + t) = (H − 2p) + t`: `ψ ∘ σ_1^T = σ_2^T`, and the families are isomorphic
  over `ψ`. They are not isomorphic over the identity of `T × E`: `ℓ(e_1)` is `p` for one and
  `p + t` for the other. The class `H − 3p` of degree zero is the same for both (§10.3).
- Uniqueness needs the marking and the boundary only through §10.2: for the pullback of one
  family along `u_1 = u_2` the theorem returns the identity, and for `r = 1` over a point the
  only automorphism of the blown-up plane fixing the cubic pointwise is the identity
  (`H⁰(T_{ℙ²}(−3)) = 0` and the cubic spans the plane).
- The fibres over the walls of `𝖳` are not in the family: there the plane construction gives a
  surface with a `(−2)`-curve, or has coinciding centres. For `r = 2`, a `χ` with `χ(δ) = q`
  that is trivial on a lift of `e_1 − e_2` maps to a point with `ρ(e_1 − e_2) = o`, that is
  `p_1 = p_2`: it is in the domain of the covering and not in the domain of the pulled back
  family.

*Needs:* §9.2, §9.3, §10.2, §10.3; ComplexComparisonPartII Layer C0 (analytification) for the
last item of the first list; for the comparison over analytic bases, §10.1, §10.2,
JacobianChallengePartII §0.3 (the Picard scheme of a projective family of curves),
ComplexComparisonPartII §C-1.1 (analytification of schemes locally of finite type, with
nilpotents, its universal property, its fibre products and closed subschemes, and the local
product structure of the analytification of a smooth morphism), C1.9 (line bundles on a
proper complex scheme and their sections are algebraic) and C4.4 (holomorphic maps between
proper complex schemes are algebraic); for the comparison with an identification of the
boundaries also JacobianChallenge §C.2 and SchemeAndStackFoundations §4.14 (the Hilbert
scheme of a projective bundle is separated).

### Examples

The universal cubic surface with a marked hyperplane section over an open subset of `E⁶`; the
family of degree four del Pezzo surfaces containing a fixed elliptic normal quartic.

### Dependencies

Layers 7 and 9; JacobianChallenge §C.2; JacobianChallengePartII §0.3, §2.1, §2.4;
SchemeAndStackFoundations §2.6, §3.4, §3.7, §4.11, §4.14; Tau Ceti Picard functors and
blow-ups; ComplexComparisonPartII Layer C0, §C-1.1, C1.9, C4.4.

## Layer 11: periods of the logarithmic 2-form over the complex numbers

In §§11.1–11.3 varieties are over `ℂ`, homology is singular homology with integer coefficients
of the analytic space, and complex manifolds carry their complex orientation. Section 11.4
is algebraic and works over any field of characteristic zero.

### 11.1 The topology of the complement of a nodal curve

Let `X` be a smooth projective rational surface, `C ⊂ X` a nonempty reduced nodal curve (smooth
allowed) with components `C_1, …, C_c`, `U = X ∖ C`, `P = Pic(X) = H²(X)`, `B = ∑ ℤ[C_i]`,
`K = B^⊥`, `q_C : P → ℤ^c`, `x ↦ (x · C_i)_i`. Prove:

- `0 → H¹(C) → H_2(U) → K → 0` is exact, the second map being the map to `H_2(X) = P` and the
  first the *tube map* `t`, defined as the connecting map `H_3(X, U) → H_2(U)` composed with
  the duality isomorphism `H¹(C) ≅ H_3(X, U)`. Its relation to circle bundles is through the
  smooth locus `C°` of `C`, an oriented surface that is not compact when `C` has nodes, and
  not through `H_1(C)`: let `e : H_1(C°) → H¹(C)` be Poincaré duality `H_1(C°) ≅ H¹_c(C°)` on
  `C°` followed by extension by zero `H¹_c(C°) → H¹(C)`. Then `t(e(γ)) = τ(γ)`, the class of
  the circle bundle of small radius over a 1-cycle `γ` in `C°`, oriented (circle, `γ`) as in
  §11.2; the sign of the duality isomorphism is fixed by this equation. The map `e` is
  surjective (its cokernel lies in `H¹` of the finite set of nodes) and does not factor
  through `H_1(C)`: a small loop in one branch around a node bounds a disc in `C`, and its
  tube is the small torus `{|x| = |y| = ε}` at the node; the loops in the two branches,
  each counterclockwise, have opposite images under `e` and give the torus with its two
  orientations. `H_2(U)` is free, and `t(H¹(C))` is a primitive subgroup.
- `H_1(U) ≅ coker q_C`.
- `0 → P/B → H²(U) → H_1(C) → 0` is exact, the first map being the first Chern class of the
  restriction and `P/B = Pic(U)`; its image is the set of classes vanishing on all tubes.
- If `B` is primitive of rank `c` in `P`, then `H_1(U) = 0` and `H²(U) = Hom(H_2(U), ℤ)`.

Route. (a) `Pic(X) = H²(X, ℤ)`: algebraic and analytic line bundles agree (ComplexComparisonPartII
C1.9); the holomorphic exponential sequence and the identification of holomorphic line bundle
classes with `H¹(𝒪^×)` are those of ComplexKahlerGeometry §4.5 (K4.P), and give
`H¹(𝒪) → Pic → H²(X, ℤ) → H²(𝒪)`; ComplexComparisonPartII C5.4 identifies the connecting map
with the integral first Chern class and C1.9's analytic Picard group with the group of K4.P;
and both ends vanish for a rational surface
(NeronModelsAndSemistableAbelianVarietiesPartII §4.0); the vanishing alone does not give the
group, which has rank one for the plane and two for its blow-up. `H_1(X) = H_3(X) = 0` and
`H_2(X)` is free and unimodular, by the common resolution with `ℙ²` and the homology of a point
blow-up. (b) The compact nodal curve `C` has a closed regular neighbourhood `𝒩` in `X` that
retracts onto it; excision and Poincaré–Lefschetz duality for `(𝒩, ∂𝒩)` (AlgebraicTopology
§6.4) give `H_i(X, U) ≅ H^{4−i}(C)`, and under this isomorphism `H_2(X) → H_2(X, U) ≅ H²(C) = ℤ^c`
is `q_C`. (c) The long exact sequence of `(X, U)`,
`0 = H_3(X) → H_3(X, U) → H_2(U) → H_2(X) → H_2(X, U) → H_1(U) → H_1(X) = 0`, gives the first
two statements; the same sequence in cohomology, with `H^i(X, U) ≅ H_{4−i}(C)`, gives the
third.

**Checks.**
- `X = ℙ²`, `C` a line: `U = ℂ²`, `K = 0`, `H¹(C) = 0`, `H_2(U) = 0`, `coker q_C = 0`.
- `C` a smooth cubic: `H¹(C) = ℤ²`, `K = 0`, `H_2(U) = ℤ²` (the two tubes), `H_1(U) = ℤ/3`.
- `C` the triangle: `U = (ℂ^×)²`, `H¹(C) = ℤ`, `K = 0`, `H_2(U) = ℤ` generated by the torus
  `|x| = |y| = ε`; `coker q_C = ℤ³/ℤ(1,1,1) = ℤ²` is `H_1(U)`. The generator of `H¹(C)` pairs
  to `1` with the cycle of the graph, which passes through the nodes. It is `e(γ)` for `γ` a
  small loop around a node in one side: `C°` is three copies of `ℂ^×`, `H¹_c(C°) = ℤ³`, the
  three nodes map to the differences of adjacent generators, and the quotient `H¹(C) = ℤ` is
  generated by the image of each loop. The class of `γ` in `H_1(C)` is zero (it bounds a disc
  in its side), so a tube map defined on `H_1(C)` would send the node torus, a generator of
  `H_2(U)`, to zero.
- The maps `q_C` in the three examples: multiplication by `1` (line), by `3` (cubic), and
  `1 ↦ (1, 1, 1)` (triangle), with cokernels `0`, `ℤ/3`, `ℤ²`.
- The normalisation of the two suppliers agrees: for `𝒪(1)` on `ℙ¹` the connecting class of
  the exponential sequence pairs to `1` with the complex orientation, as does the Chern class
  of C5.4 (`c_1(𝒪(−1))` pairs to `−1`).

*Needs:* AlgebraicTopology §6.4 (Poincaré–Lefschetz duality, excision); ComplexComparisonPartII
C1.9 (algebraic and analytic line bundles), C5.4 (the connecting map of the exponential
sequence is the integral first Chern class), C6.0–C6.1 (the topology of complex algebraic
varieties, regular neighbourhoods); ComplexKahlerGeometry §4.5 (K4.P: the holomorphic
exponential sequence and `Pic_hol ≅ H¹(𝒪^×)`);
NeronModelsAndSemistableAbelianVarietiesPartII §4.0 (common resolution, `H^i(𝒪) = 0`).

### 11.2 The chain formula

Let `X` be a complex manifold of dimension two, `C ⊂ X` closed, `C°` the set of points near
which `C` is a smooth curve, `U = X ∖ C`, and `Ω` a holomorphic 2-form on `U` with at most a
simple pole along `C°`, with residue `ω`, a holomorphic 1-form on `C°`. Let
`𝖯(σ) = ∫_σ Ω` on `H_2(U)`. For a 1-cycle `γ` in `C°` let `τ(γ)` be the class of the circle
bundle of small radius over `γ`, oriented (circle, `γ`). A *divisor transverse to `C`* is a
combination `Z = ∑ m_j (φ_j)_*[A_j]` with integers `m_j`, compact Riemann surfaces `A_j` and
*holomorphic* maps `φ_j : A_j → X` such that every `φ_j^{-1}(C)` is finite and maps into `C°`,
`φ_j` is transverse to `C°` at each of its points, and the map from the disjoint union of the
sets `φ_j^{-1}(C)` to `C°` is injective; `Z · C` is the resulting 0-cycle on `C°`. Prove:

- If `Z · C` has degree zero on every connected component of `C°` and `Γ` is a 1-chain in
  `C°` with `∂Γ = Z · C`, there is a class `Σ_{Z,Γ} ∈ H_2(U)` with image `Z` in `H_2(X)` and
  `𝖯(Σ_{Z,Γ}) = −2πi ∫_Γ ω`: remove small discs of the `A_j` around the intersection points and
  *subtract* the tube over `Γ`, oriented (circle, `Γ`). For a path `Γ` from `p` to `q`, with
  `s_p, s_q` the positively oriented normal circles, the punctured chain of `q − p` has boundary
  `s_p − s_q`, and so has the circle-first tube; the difference is a cycle, and the normal
  circles at the punctures match. (Adding the tube would give boundary `2(s_p − s_q)`.) The
  integral of `Ω` over the punctured holomorphic curves vanishes, and the tube contributes
  `−2πi ∫_Γ ω`.
- `τ(γ)` maps to zero in `H_2(X)` and `𝖯(τ(γ)) = 2πi ∫_γ ω`; and
  `Σ_{Z,Γ′} = Σ_{Z,Γ} + τ(Γ − Γ′)`.

No compactness, connectedness or rationality of `X` and no condition on the singular points of
`C` is used.

**Checks.**
- `X = ℂ²`, `C = V(xy)`, `U` the complement of both axes, `Ω = dx/x ∧ dy/y`. On the component
  `{x = 0, y ≠ 0}` of `C°` the residue is `ω = dy/y`, and for `γ` the unit circle in it the two
  logarithmic integrals over the tube are both `2πi`: `𝖯(τ(γ)) = (2πi)² = 2πi ∫_γ dy/y`. With
  `C = {x = 0}` alone the point `(1, 0)` would lie in `U`, where `Ω` has a pole.
- The two formulas are consistent: changing `Γ` by a cycle `γ` changes `−2πi ∫_Γ ω` by
  `−2πi ∫_γ ω = 𝖯(τ(−γ))`.
- For a cuspidal cubic the statement applies with `C°` the complement of the cusp.
- Holomorphy of the maps is used. Let `X = (ℂ/(ℤ + iℤ))²`, `C = ∅`, `Ω = dz_1 ∧ dz_2`, and map a
  real two-torus (the underlying surface of a compact Riemann surface) once onto the subtorus
  of real coordinates `(x_1, x_2)`. Transversality holds vacuously, `Γ = 0` and `U = X`, and
  the integral of `Ω` over this class is `∫ dx_1 ∧ dx_2 = ±1`, not `−2πi ∫_Γ ω = 0`: the map is
  not holomorphic, and the vanishing of `Ω` on the punctured curves fails.

*Needs:* DifferentialGeometry §8.4 (integration over smooth chains and Stokes' theorem for
chains); DeRhamCohomologyAndDuality Layer 3 (integration of closed forms over chains);
§1.3 for the residue.

### 11.3 Periods of the volume form are restriction periods

Let `X` be a smooth projective rational surface, `C` a reduced nodal curve, and
`Ω ∈ H⁰(X, Ω²_X(log C))` nonzero; use the sequence of §11.1, with `π : H_2(U) → K`. Prove (Friedman, Proposition 3.12; Gross–Hacking–Keel, Moduli, the remark after Definition 1.5):

- **Elliptic boundary.** If `C = E` is smooth of genus one, `ω = Res_E Ω` is a nowhere
  vanishing 1-form with period lattice `Λ_E`, `AJ : Pic⁰(E) → ℂ/Λ_E` is
  `𝒪_E(𝔡) ↦ ∫_Γ ω` for `∂Γ = 𝔡`, and: `ker π` is generated by the tubes over a basis of
  `H_1(E)`, `𝖯(ker π) = 2πi Λ_E`, and
  `𝖯(σ) ≡ −2πi · AJ(𝒪_X(πσ)|_E)` modulo `2πi Λ_E` for all `σ ∈ H_2(U)`.
- **Cycle boundary.** If `C = D` is an oriented cycle of `n ≥ 1` rational curves, with `z_i`
  the coordinate on `D_i` that is `0` at the incoming and `∞` at the outgoing point, there is a
  constant `c_Ω ≠ 0` with `ω|_{D_i} = c_Ω dz_i/z_i` for all `i`; `ker π = ℤT` for the torus
  `T = {|x| = |y| = ε}` at a node `ν_i` (joining the outgoing point of `D_i` to the incoming
  point of `D_{i+1}`) with local branches `D_i = {y = 0}`, `D_{i+1} = {x = 0}`,
  oriented by `(arg x, arg y)`; `𝖯(T) = (2πi)² c_Ω`; and
  `exp(𝖯(σ)/(2πi c_Ω)) = φ(πσ)` for all `σ ∈ H_2(U)`, where `φ = λ ∘ restriction` is the
  period point of §7.3. Reversing the orientation replaces `c_Ω` by `−c_Ω`. No hypothesis
  `D · D_i = 0` and no anticanonicity is used.
- When `C` is anticanonical, `Ω` is the volume form of §2.1, unique up to a scalar, and
  `c_Ω = 1` (respectively a choice of `ω`) normalises it.

Route, for an arbitrary `σ ∈ H_2(U)`; the chain formula of §11.2 applies only to a transverse
divisor, and the steps that reach every class are these. (i) *A transverse representative of
the class `κ = πσ ∈ K`.* Let `L = 𝒪_X(κ)` and `H` very ample; for `m` large `L(mH)` and `mH`
are very ample, and by Bertini's theorem general members `A_1 ∈ |L(mH)|` and `A_2 ∈ |mH|` are
smooth irreducible curves that avoid the nodes of `C`, meet `C°` transversally, and meet `C`
in disjoint sets of points. So `Z = A_1 − A_2` is a divisor transverse to `C` in the sense of
§11.2, of class `κ`, and `𝒪_X(κ)|_C ≅ 𝒪_C(Z · C)`. (ii) *Degree zero.* The connected
components of `C°` are the components `C_i` with the nodes removed, and `Z · C` has degree
`κ · C_i = 0` on each, because `κ ∈ K`; so a 1-chain `Γ` in `C°` with `∂Γ = Z · C` exists, and
§11.2 gives `Σ_{Z,Γ} ∈ H_2(U)` with `π(Σ_{Z,Γ}) = κ` and `𝖯(Σ_{Z,Γ}) = −2πi ∫_Γ ω`. (iii) *The
lift is `σ` up to tubes.* `σ − Σ_{Z,Γ}` lies in `ker π`, which by §11.1 is the tube subgroup
`t(H¹(C))`: generated by the tubes over a basis of `H_1(E)` for an elliptic boundary, and by
the torus `T` at a node for a cycle. (iv) *Evaluate.* For `C = E`:
`∫_Γ ω ≡ AJ(𝒪_E(Z · E)) = AJ(𝒪_X(κ)|_E)` modulo `Λ_E`, and `𝖯` of a tube over `γ` is
`2πi ∫_γ ω ∈ 2πi Λ_E`, which gives the congruence. For `C = D`: with
`Z · D = ∑_p n_p p`, `exp(−∫_Γ ω / c_Ω) = ∏_p z(p)^{−n_p} = λ(𝒪_D(Z · D)) = φ(κ)` by the
formula of the Conventions, and `𝖯(T)/(2πi c_Ω) = 2πi` has exponential `1`, so the value does
not depend on the multiple of `T`, nor on `Γ`, nor on the choice of `A_1, A_2`.

**Checks.**
- `(ℙ², triangle)`, `Ω = dx/x ∧ dy/y`: `K = 0`, `H_2(U) = ℤT`, `𝖯(T) = (2πi)²`, and
  `c_Ω = ±1` according to the orientation.
- Sign: for `Z = E_1 − E_2` on a blow-up at two points `p_1, p_2` of one component (§7.4),
  `Z · D = p_1 − p_2`, `Γ` a path from `p_2` to `p_1`, and
  `exp(−2πi ∫_Γ c_Ω dz/z / (2πi c_Ω)) = z(p_2)/z(p_1) = λ(𝒪_D(p_1 − p_2))`, the period point
  of `E_1 − E_2`. With `z(p_1) = 2`, `z(p_2) = 1` the value is `1/2`; replacing the lift by its
  sum with the node torus `T` adds `(2πi)² c_Ω` to `𝖯`, hence `2πi` to the exponent, and
  leaves `1/2` unchanged. In the elliptic case the same change of lift by a tube adds an
  element of `2πi Λ_E`.
- Every class is reached: the class `κ = 0` is represented by `A_1 − A_2` with `A_1, A_2`
  two general members of `|mH|`; `Z · C` is then a principal divisor on each `C_i`, the lift
  `Σ_{Z,Γ}` is a combination of tubes, and the formula returns `φ(0) = 1`, respectively
  `𝖯 ∈ 2πi Λ_E`.
- `ℙ²` with a smooth cubic: `K = 0` and the statement is `𝖯(H_2(U)) = 2πi Λ_E`.

*Needs:* §2.1, §6.1, §7.3, §9.3, §11.1, §11.2; SchemeAndStackFoundations §4.13 (Bertini's
theorem, for the transverse representative); ComplexComparisonPartII C5.5 (the analytic
logarithmic complex), C5.7.

### 11.4 Curves disjoint from a nef and big boundary

Let `S` be a smooth connected projective surface over a field of characteristic zero and
let `E` be an effective nef divisor with `E² > 0`. Write `r_E : Pic(S) → Pic(E)` for the
restriction and let `𝒞` be a set of integral curves disjoint from the support of `E`.
Let `Q_𝒞` be the subgroup of `Pic(S)` they generate and `Q̃_𝒞` the set of classes numerically
equivalent to a rational combination of them. Prove:

- `Q_𝒞 ⊆ ker r_E`.
- If `α ∈ Q̃_𝒞` and `𝒪_S(α)|_E` has a nonzero section, then `α ∈ Q_𝒞`. In particular
  `ker r_E ∩ Q̃_𝒞 = Q_𝒞`: `Q_𝒞` is primitive in `ker r_E`, `r_E` embeds `Q̃_𝒞/Q_𝒞` in
  `Pic(E)`, and a numerically trivial class with trivial restriction to `E` is zero.
- In the setting of §9.3 in characteristic zero, with `Q` the lattice spanned by the `(−2)`-curves disjoint
  from `E`: `Q` is the span of the roots with trivial period, `ker ρ ∩ Q^sat = Q`, and `ρ`
  embeds `Q^sat/Q` in the torsion of `Pic(E)`; so every finite subgroup of `Q^sat/Q` is
  generated by two elements if `E` is a smooth curve, and is cyclic if `E` is a cycle of
  rational curves.

Route, for `α ≡ ∑ c_i C_i` with distinct `C_i ∈ 𝒞` and `𝒪_S(α)|_E` having a nonzero section.
The order of the steps matters: one resolves first and rounds on the resolution, because
pullback and rounding do not commute.

1. *Resolution.* Let `f : S′ → S` be a composite of blow-ups of closed points of
   `Y = ⋃ C_i` such that the reduced inverse image of `Y` has strict normal crossings, with
   components `C′_1, …, C′_u` (ResolutionOfSingularitiesCharacteristicZero §5.2). All centres
   lie over `Y`, which is disjoint from `E`, so `E′ = f^*E` is `E`, still effective, nef and of
   positive square, and disjoint from every `C′_j`. Pullback preserves numerical equivalence
   and each `f^*C_i` is a nonnegative integral combination of the `C′_j`, so
   `f^*α ≡ ∑ c′_j C′_j` with rational `c′_j`; and `𝒪_{S′}(f^*α)|_{E′}` has a nonzero section.
2. *Rounding on `S′`.* Put `b_j = ⌈c′_j⌉`, `δ_j = b_j − c′_j ∈ [0, 1)` and
   `α′ = f^*α − ∑ b_j C′_j ≡ −∑ δ_j C′_j`. Since each `𝒪(C′_j)|_{E′}` is trivial,
   `𝒪_{S′}(α′)|_{E′}` has a nonzero section.
3. *Vanishing on `S′`.* `E′ − α′` is the round-up of the `ℚ`-divisor
   `E′ − α′ − ∑ δ_j C′_j ≡ E′`, which is nef and big and whose fractional part is supported on
   the strict normal crossing divisor `∑ C′_j`; so `H¹(S′, 𝒪_{S′}(α′ − E′)) = 0` by
   Kawamata–Viehweg vanishing and Serre duality. The section
   on `E′` lifts to a nonzero section of `𝒪_{S′}(α′)`, with divisor `G ≥ 0`,
   `G ≡ −∑ δ_j C′_j`. Then `G + ∑ δ_j C′_j` is an effective `ℚ`-divisor numerically equivalent
   to zero, so it is zero (its degree against an ample class vanishes): `G = 0`, all
   `δ_j = 0`, and `f^*α = ∑ b_j C′_j` in `Pic(S′)`, with integers `b_j`.
4. *Descent to `S`.* Let `V ⊂ S` be the complement of the finite set of images of the centres;
   `f` is an isomorphism over `V`. The `C′_j` not contracted by `f` are the strict transforms
   of the `C_i`, one `C′_{j(i)}` for each `i`. Restricting the relation of step 3 to
   `f^{-1}(V) ≅ V` gives `α|_V = ∑ b_{j(i)} [C_i ∩ V]` in `Pic(V)`, and restriction
   `Pic(S) → Pic(V)` is injective because `S` is smooth and `S ∖ V` has codimension two. So
   `α = ∑ b_{j(i)} C_i ∈ Q_𝒞`: exactly the original generators occur.

**Checks.**
- `E² > 0` is needed: on a rational surface with a pencil of curves of genus one having a
  double fibre `2F_0`, let `E` and `E_1` be two smooth fibres and `𝒞 = {E_1}`. Then
  `[F_0] ∈ Q̃_𝒞 ∖ Q_𝒞` (`2[F_0] = [E_1]`), and `𝒪(F_0)|_E` is trivial because `F_0` is
  disjoint from `E`.
- Round upstairs, not downstairs. Let two curves `C_1, C_2` with coefficients `2/5` meet
  transversally at a point that is blown up, with exceptional curve `F`. The pullback of
  `(2/5)(C_1 + C_2)` has coefficient `4/5` on `F`, with round-up `1`; the pullback of the
  round-up `C_1 + C_2` has coefficient `2` on `F`. A class shown integral after rounding on `S`
  is therefore not the one to which vanishing applies on the resolution.
- For a weak del Pezzo surface of degree three with exactly one `(−2)`-curve `α`,
  `Q = ℤα = Q^sat` (`α` is primitive: `α² = −2` is not four times an integer).
- A subgroup `(ℤ/2)³` cannot occur in `Q^sat/Q` when `E` is a smooth curve: the 2-torsion of
  an elliptic curve has order four.

*Needs:* §9.3; AlgebraicModuliForArithmeticGeometry §9.10 (`algebraicAdjointVanishing`);
ResolutionOfSingularitiesCharacteristicZero §5.2; SchemeAndStackFoundations §2.20, §5.10.

### Examples

The complement of the triangle; the complement of a smooth cubic; a cubic surface minus a
hyperplane section, with `H_2(U) ≅ ℤ⁸` and the root lattice `E_6` as `K`.

### Dependencies

Layers 1, 2, 6, 7 and 9; AlgebraicTopology §6.4; DifferentialGeometry §8.4;
DeRhamCohomologyAndDuality Layer 3; ComplexComparisonPartII C1.9, C5.4, C5.5, C5.7, C6.0–C6.1;
ComplexKahlerGeometry §4.5; AlgebraicModuliForArithmeticGeometry §9.10;
SchemeAndStackFoundations §4.13.

## Downstream consumers

- Roadmaps on mirror symmetry for log Calabi–Yau surfaces can cite Layers 6 to 8: cycle pairs,
  corner and interior blow-ups, the Euler characteristic of the interior, toric models, the
  tropicalisation with its integral affine structure, `D^⊥`, the period point with the conventions fixed above, the
  dihedral form of the Torelli theorems (§7.7), the families of §7.5 and §8.5 and the
  specialisation to an elliptic pencil. The interface is the orientation of the cycle by
  incoming and outgoing branch points, the period by restriction with no inverse,
  the Euler characteristic `12 − D² − n`, the total exceptional classes `E_i`, and the affine chart of §6.4.
- Roadmaps on `q`-difference equations attached to toric surfaces use §7.2, §7.4 and §8.1 (the
  identification `D^⊥ ≅ ker V` and the product formula `∏ (−1/t_i)^{x_i}`), §8.4, and
  Layers 9 and 10 (marked del Pezzo pairs with an elliptic boundary, their reconstruction
  from the full restriction, and the unique comparison of analytic pullbacks in §10.4, with
  the identity or with a given holomorphic identification of the boundaries).
- ClusterAlgebras and ScatteringDiagrams are unchanged; §4.4 and §4.5 give the birational
  description of the cluster varieties whose tori ClusterAlgebras §3.3 glues.

## Scope and ownership

This roadmap owns: normal crossings relative to a field that need not be strict (the étale
local extension of the strict notion, which is imported) and the schemes of ordered branches;
logarithmic forms along a normal crossing divisor that need not be strict (their definition by
poles, its agreement with the imported complex in the strict case, and the étale descent),
their weight filtration and residues along the normalisation, and the independence of global
logarithmic forms of the compactification (Layer 1); log Calabi–Yau pairs and varieties, the
definition of the discrepancy by valuations over an arbitrary field, the blow-up formula,
Zariski's lemma, the log canonical places and centres of normal crossing pairs, divisorial log
terminal pairs, crepant birational maps (Layer 2); the complex of branches, the dual complex
and cone complex of a normal crossing divisor, monomial valuations, the removal of
self-crossings by blow-ups of smooth stratum closures, tropicalisation and its
independence, maximal boundary, positivity (Layer 3); non-toric blow-ups, toric pairs as log
Calabi–Yau pairs, toric models, the residue criterion and the birational description of
cluster varieties (Layer 4); the uniqueness of the contraction of an exceptional curve of the
first kind and its consequences for smooth surfaces, the Picard lattice of a rational surface,
the classification of minimal rational surfaces, and the boundary of a log
Calabi–Yau surface (Layer 5); cycle pairs and everything stated about them in Layers 6 to 8,
including the blow-up of a section of a smooth family of surfaces under arbitrary base change
and the contraction of a family of exceptional curves over a noetherian base (§7.5);
elliptic pairs, plane markings, the wall theorem, the dichotomy of §9.4, the determinant
period and the rank and degree kernel (Layer 9); families of plane-marked pairs (Layer 10); and the
comparison of periods of Layer 11.

It does not own, and imports by name and section:

- the absolute notions `IsStrictNormalCrossings`, `IsNormalCrossings` and `nc_to_snc`
  (SchemeAndStackFoundations §4.17), with which §1.1 and §3.3 compare the notions relative to
  a field; modifications and blow-ups (§4.11); regular schemes and
  Serre's criterion (§4.13); the dualising sheaf (§2.20); Picard groups and Picard stacks
  (§3.4, §3.7); `K_0` (§5.7); the surface pairing (§5.9); adjunction, Riemann–Roch, Noether's
  formula, the Hodge index theorem and Nakai–Moishezon (§5.10); deformation functors (§4.3–§4.6);
- the contraction of an exceptional curve of the first kind over a noetherian base and the
  resolution of an excellent surface (EllipticKTheory §6.5 `globalExceptionalContraction`, §6.2
  `excellentSurfaceResolution`);
- cohomology and base change through a finite projective complex (JacobianChallenge §C.2);
  the relative Proj of a graded quasi-coherent algebra and its arbitrary base change
  (SchemeAndStackFoundations §0.3, StableReduction §2.5), used in §7.5; the identification of
  `F_1` with the blow-up of the plane at a point (GroebnerGeometry §6.2);
- strict normal crossings relative to a field (the chart, the equivalence with smooth
  intersections, the comparison with the absolute notion over a perfect field) and the
  logarithmic de Rham complex `logDeRhamComplex` of such a divisor, with its local basis,
  exterior powers, differential and residue along a labelled component
  (AlgebraicModuliForArithmeticGeometry §9.10, built on the complex of a prelog ring of
  CrystallineCohomology CR.5.1), and its analytic form (ComplexComparisonPartII C5.5, C5.7);
  §1.1 and §1.2 extend these to non-strict crossings and characterise the complex by poles;
  the twisted canonical line `logCanonical` over `ℂ`
  for strict crossings (LogPluricanonicalForms §1.2);
- discrepancies, klt and lc pairs and the non-klt locus over a field of characteristic zero,
  with multiplier ideals and Nadel vanishing (MultiplierIdealsOfPairsAndPointSeparation
  §9.10a–§9.10c); §2.2 states the definition without the hypothesis on the characteristic and
  proves agreement; Kawamata–Viehweg vanishing (AlgebraicModuliForArithmeticGeometry §9.10);
- embedded resolution and strict normal crossing compactifications in characteristic zero
  (ResolutionOfSingularitiesCharacteristicZero §5.2, §6.2), which give the existence of the
  compactifications that the statements of Layers 1 to 3 compare, and enter no proof here
  except §11.4;
- fans (Tau Ceti `TauCeti.Toric.Fan`), toric schemes over an arbitrary coefficient ring, their
  regular coordinates, the ideals of their boundary intersections, their properness and their
  boundary (ShimuraCompactifications §0.10, §0.12, §0.16–§0.18), prime invariant divisors
  (Tau Ceti `TauCeti.Toric.Fan.rayGenericPoint`), character
  frames of invariant line bundles and the presentation of the class group over a field
  (AnalyticToricGeometryPartII §0.1, §0.5, §0.6; the orbit–cone correspondence of §0.7 there
  is a statement about complex analytic orbits and is not used: §4.2 derives the intersections
  of boundary components over a field from the regular charts);
  the complex toric varieties of Tau Ceti (`TauCeti/Geometry/Toric/Algebraic/`) are the case
  `k = ℂ`, and the analytic theory is AnalyticToricGeometry;
- lattice seeds, torus mutation and the gluing of cluster varieties (ClusterAlgebras
  §3.1–§3.4);
- the common resolution of a birational map of surfaces by point blow-ups, the Picard group
  and coherent cohomology of a point blow-up, rational elliptic surfaces and their global
  Weierstrass cubic, the restriction of regular non-smooth curves of genus one to
  characteristics two and three, the Castelnuovo–Zariski criterion and Enriques' ruledness theorem
  (NeronModelsAndSemistableAbelianVarietiesPartII §4.0, §4.4–§4.9, §4.13–§4.14, §4.16,
  §6.1 and §6.4); the
  Picard lattice of a rational elliptic surface is §4.5 there, and §5.2 above states the rank
  and unimodularity for every rational surface, with no fibration;
- Riemann's existence theorem (ComplexComparisonPartII C6.2), GAGA for line bundles (C1.9),
  the holomorphic exponential sequence with `Pic_hol ≅ H¹(𝒪^×)` (ComplexKahlerGeometry §4.5,
  K4.P) and the identification of its connecting map with the integral Chern class
  (ComplexComparisonPartII C5.4); Stokes' theorem for chains (DifferentialGeometry §8.4);
- the section-free degree-one Abel map of a smooth projective family of curves, its base
  change, its being a closed immersion and, in genus one, an isomorphism
  (JacobianChallengePartII §2.1, §2.4, with the Picard scheme of §0.3), which §10.1 extends
  to smooth proper families by descent; the pullback of the determinant of a finite locally free sheaf (Tau Ceti
  `FiniteLocallyFreeSheaf.pullbackDeterminantIso`; AlgebraicVectorBundles §3.2), which §9.5
  applies termwise;
- integral lattices (IntegralLattices), root lattices and Coxeter groups (RootSystems).

Castelnuovo's contraction theorem is stated over `ℂ` in HilbertModularSurfaces §5.1 for its own
use; the statement over a noetherian base is EllipticKTheory §6.5, which §5.1 above imports,
and the statement over `ℂ` is its special case. The pairs of PainleveEquations §5.1 (an anticanonical divisor of additive type with
`Y · Y_i = 0`) are a different class from the pairs of Layers 8 and 9.

Excluded: log structures in general (fine saturated monoids, log smoothness, log curves); the
mixed Hodge structure of the interior and the closedness of global logarithmic forms
(Deligne, Corollaire (3.2.14)); klt and plt pairs and the minimal model programme; the
homotopy type of dual complexes beyond §3.4; weak factorisation; scattering diagrams, theta
functions and mirror families; the realisation of the group of §8.3 as a monodromy group
(Gross–Hacking–Keel, Moduli, Theorem 5.15) and the invariance of roots under parallel
transport in analytic families; the classification of families of plane-marked pairs over a
general complex analytic space (which needs direct images in proper flat analytic families;
§10.4 states the pullback of the analytified algebraic family and the unique comparison of
analytic pullbacks of algebraic families with equal full restriction, also over a given
holomorphic identification of their genus-one boundaries, which is what the consumers use;
the representability of holomorphic isomorphisms between pullbacks of arbitrary projective
flat families by an analytified Isom scheme is not stated here); and the analytic comparison between a cycle pair and an elliptic pair with the same
complement. No computational algorithm is planned.

### Lean interfaces

The headline statements require interfaces beyond those in the pinned libraries.

- Independence of logarithmic forms (§1.4) requires the sheaf `Ω^p_X(log D)` for a normal
  crossing divisor that need not be strict, with its restriction to `X ∖ D` (§§1.1–1.2).
  Tau Ceti supplies the local chart and ordinary relative differentials.
- Crepant invariance of tropicalisation (§3.4) requires the integral cone complex `Σ(D)`
  of branches in §3.1, and the crepant birational maps of §2.4.
- The toric model, lattice and Torelli assertions (§§6.5, 7.2, 7.7) require oriented cycle pairs
  (§6.1), their toric models and their period homomorphisms (§7.3). The integral lattice alone
  does not record these geometric data.
- The classification over a base (§§10.1–10.2) requires the family of plane-marked blow-ups
  with fixed genus-one boundary, its base change and its full restriction. The relative Picard
  presheaf and its sheafification supply the Picard functor used in the restriction.

The lattice conclusions of §8.3 can already be prototyped using `TauCeti.IntegralLattice`. In the signature
below, `M` is the span of the cycle classes and `s` is the order of the torsion subgroup of
`L/M`. Indeed, every element of the saturation of `M` in `L` is orthogonal to `δ`, since
`M ⊆ δ^⊥`. Taking the quotient by `ℤδ ⊆ M` identifies this torsion subgroup with the
saturation of `M̄` modulo `M̄` in `E`.

```lean
import Mathlib.Algebra.Module.Torsion.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.Quotient.Basic
import TauCeti.LinearAlgebra.IntegralLattice.Unimodular

open TauCeti
open scoped BigOperators

namespace TauCetiRoadmap.LogCalabiYauPairs

theorem cycle_classes_independent_and_saturation_index_sq_dvd
    {V : Type*} [AddCommGroup V] [Module ℚ V]
    (L : IntegralLattice V) (hL : L.IsUnimodular)
    (n : ℕ) [NeZero n] (D : ZMod n → L)
    (hD : ∀ i j, L (D i) (D j) = (-2 : ℚ) * (if i = j then 1 else 0)
      + (if j = i + 1 then 1 else 0) + (if j = i - 1 then 1 else 0))
    (hprim : ∀ (k : ℤ) (y : L), (∑ i, D i) = k • y → IsUnit k) :
    let M := Submodule.span ℤ (Set.range D)
    let s := Nat.card (Submodule.torsion ℤ (L ⧸ M))
    LinearIndependent ℤ D ∧ s ^ 2 ∣ n := by
  sorry

end TauCetiRoadmap.LogCalabiYauPairs
```

## Exact supplier contracts

### From Mathlib

- `AlgebraicGeometry.Scheme`, `AlgebraicGeometry.Scheme.IdealSheafData`,
  `AlgebraicGeometry.IsProper`, `AlgebraicGeometry.Smooth`: schemes, closed subschemes and the
  geometric hypotheses of every statement. `IsProper` includes separatedness, universal
  closedness and local finite type.
- `AlgebraicGeometry.IsProper.eq_valuativeCriterion`: the valuative criterion of properness
  (§1.4, §3.4).
- `KaehlerDifferential`: differentials on affine charts (§1.2).
- `Valuation`: valuations of function fields (§2.2, §3.2); its values are multiplicative, and
  the discrete normalisation `ord_E` is fixed in §2.2.
- `RatFunc.Luroth.eq_adjoin_generator` and `RatFunc.Luroth.transcendental_generator`:
  an intermediate field of the rational function field in one variable is generated by
  a single element, which is transcendental when the intermediate field differs from
  the constant field (§5.3).

### From Tau Ceti

- `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.relativeDifferentials`: the sheaf of
  differentials of a smooth scheme, finite locally free (§1.2).
- `Scheme.IdealSheafData.blowupToBase`,
  `Scheme.IdealSheafData.isEffectiveCartier_comap_blowupToBase`,
  `Scheme.IdealSheafData.isIso_blowupToBase_iff` (the blow-up is an isomorphism exactly when
  the ideal is effective Cartier; §4.1), and the files of
  `TauCeti/AlgebraicGeometry/Blowup/` (exceptional divisor, strict transform, the
  blow-up of a node): blow-ups in Layers 2 to 7 and 10. The base change comparison of
  `TauCeti/AlgebraicGeometry/Blowup/BaseChange.lean` is for flat base change; the non-flat case
  needed in §7.5 and §10.2 is the blow-up of a section, proved in §7.5.
- `TauCeti/AlgebraicGeometry/ValuativeCriterion.lean`: lifting lemmas for the valuative
  criterion (§1.4).
- `TauCeti/AlgebraicGeometry/LineBundle/Ample.lean`: ample line bundles (§3.4, §3.5).
- `TauCeti.AlgebraicGeometry.IsModification`: proper birational morphisms (§2.2).
- `TauCeti.AlgebraicGeometry.LineBundleClass`,
  `TauCeti.AlgebraicGeometry.LineBundleClass.intersectionNumber`: line bundle classes and the
  degree of a class on a curve, on which SchemeAndStackFoundations §5.9 is built.
- `TauCeti.AlgebraicGeometry.relativePicardPresheaf` and
  `TauCeti.AlgebraicGeometry.relativePicardFppfSheaf`: the relative Picard presheaf and its
  fppf sheafification, a sheaf on the over-site with no representability asserted (Layer 10).
- `TauCeti.SmoothPair.AlgebraicChart`: an étale coordinate map over the ground field with the
  boundary ideal generated by a product of distinct coordinates; the affine carrier of normal
  crossings relative to `k` (Conventions, §1.1), also used by LogPluricanonicalForms §1.1.
- `TauCeti.Toric.Fan`: fans (§4.2, Layer 7). `TauCeti.Toric.Fan.algebraicRealization` and
  `TauCeti/Geometry/Toric/Algebraic/`: the toric scheme of a fan with complex coefficients
  (its affine charts are monoid algebras over `ℂ`), used only as the case `k = ℂ` of §4.2.
- `TauCeti.Toric.Fan.geometricallyIntegral_finiteFanSchemeToSpec` and
  `TauCeti.Toric.Fan.isNormalScheme_finiteFanScheme` give geometric integrality and
  normality of the toric variety over a field. `TauCeti.Toric.Fan.rayGenericPoint` and
  `TauCeti.Toric.Fan.rayGenericPoint_injective` give the distinct codimension-one
  generic points of the boundary divisors (§4.2, §7.1).
- `TauCeti/RingTheory/Node/`: nodes, their branches and their blow-up (§6.1, §6.2).
- `TauCeti.IntegralLattice`, `TauCeti.IntegralLattice.IsUnimodular`: lattices (Layers 7 to 9).
- `TauCeti.DynkinType.norm_rootLattice_eq_two_iff` and
  `TauCeti.DynkinType.representationNumber_rootLattice_two`
  (`TauCeti/LinearAlgebra/IntegralLattice/RootLattice/Roots.lean`): identification of vectors
  of square two with roots and their counts for finite irreducible simply laced root
  lattices (§7.6, §8.4, §9.2).
- `FiniteLocallyFreeSheaf.pullbackDeterminantIso`
  (`TauCeti/AlgebraicGeometry/VectorBundle/Determinant/Pullback.lean`): for every morphism of
  schemes `f` and every rank `r`, `f^*(det E) ≅ det(f^*E)` naturally in the finite locally
  free sheaf `E` of rank `r`; no flatness is assumed (§9.5).

### From TauCetiRoadmap.SchemeAndStackFoundations

§0.3 (`Proj`, its base change with no flatness or finiteness hypothesis, and the relative
Proj of a graded quasi-coherent algebra; §7.5); §0.6 (reflexive sheaves and extension across
codimension two; §1.2, §1.4); §§2.2 and 2.5 (Leray and vanishing above the dimension
for quasi-coherent cohomology; §5.3); §2.6 (coherent cohomology, relative Serre vanishing); §2.20 (dualising sheaf,
Serre duality; §7.6, §9.6); §3.2 (`scheme_riemann_hurwitz`; §8.5); §3.4 and §3.7 (Picard
groups and stacks); §4.3–§4.6 (deformation
functors); §4.9 (Stein factorisation, §5.3 and §7.5; the theorem on formal functions, §9.4);
§4.11 (blow-ups, modifications, strict transforms); §4.13 (regular schemes, Serre's
criterion, and `bertini_smoothness`, used in §11.3); §4.14 (`hilbert_quot_schemes`: the
Hilbert scheme of a projective bundle, separated; §10.4); §4.17 (`IsStrictNormalCrossings`,
`IsNormalCrossings`, `nc_to_snc`: the absolute
notions, defined by regular intersections, which the notions of §1.1 imply and with which they
agree over a perfect field); §5.7 and §5.8 (`K_0`, `Chow.K0.det`, the resolution property and
`Chow.K0.toG0_bijective`, Riemann–Roch); §5.9 (`Chow.intersectionNumber`); §5.10
(`adjunction`, `surface_riemann_roch`, `hodge_index`, `nakai_moishezon`, numerical
equivalence).

### From TauCetiRoadmap.EtaleCohomologyFoundations

For §6.2, use compactly supported cohomology and its localization sequence (§F.2.5), with
their rational ℓ-adic realization and finite-dimensional bounded cohomology (§F.4.5), on
the geometric base change and with `ℓ ≠ char(k)`. Taking alternating dimensions in the
localization sequence gives `e(X) = e(U) + e(Z)` for an open subscheme `U` and its closed
complement `Z`. The proper smooth Euler characteristic formula of §F.6 gives `e(point) = 1`
and `e(ℙ¹) = 2` from the degrees of the top Chern classes. The point case of the blow-up
formula in §F.7 gives the change in `e(Y)` under a geometric point blow-up.

### From TauCetiRoadmap.StableReduction

§2.5: the relative `Proj` of a graded quasi-coherent algebra, finitely generated or not, with
its affine charts, its compatibility with arbitrary base change and with Veronese
subalgebras. §7.5 uses it for the relative contraction, with non-flat base changes.

### From TauCetiRoadmap.GroebnerGeometry

§6.2: the surface `F_1`, the relative Proj over `ℙ¹` of the symmetric algebra of `𝒪 ⊕ 𝒪(1)`,
is the blow-up of the plane at a point. §5.2 imports this identification and states the
Hirzebruch surfaces `F_N` and their intersection numbers for every `N`.

### From TauCetiRoadmap.EllipticKTheory

§6.5, `globalExceptionalContraction`: for a projective morphism of finite type to a noetherian
base and an exceptional curve of the first kind in a fibre, the contraction exists, is
projective over the base, is the blow-up of a regular point of dimension two and is an
isomorphism away from the curve (§5.1). §6.2, `excellentSurfaceResolution`: an integral
excellent noetherian scheme of dimension two has a projective birational morphism from a
regular scheme that is an isomorphism over the regular locus (§9.4).

### From TauCetiRoadmap.AlgebraicCurves

§3.5 and §12E give the genus of a smooth projective curve with rational function
field, using the rational function field at divisor level and the comparison of
the divisor and coherent-cohomological genera (§5.3).

### From TauCetiRoadmap.JacobianChallenge

§C.2: for a proper morphism to a locally noetherian base and a coherent sheaf flat over the
base, a bounded complex of finite projective modules computes the cohomology after every base
change, with semicontinuity and cohomology and base change (§5.3, the ruled surface
fibres; §7.5, the relative contraction; §10.2; §10.4).

### From TauCetiRoadmap.JacobianChallengePartII

§0.3 (the relative Picard scheme of a smooth projective family of curves over a noetherian
base, its degree pieces and its base change); §2.1 (the section-free Abel map
`a_1 : X → Pic¹_{X/S}`, `x ↦ [𝒪(Γ_x)]`, compatible with arbitrary base change); §2.4 (the
degree-one Abel map `i_α` is a closed immersion, and in genus one an isomorphism onto the
Jacobian, in every characteristic). Its standing hypothesis is a smooth projective
family; §10.1 imports the genus-one isomorphism and extends it to smooth proper
families by descent; §10.4 uses the Picard scheme of §0.3 as the target of the full
restriction.

### From TauCetiRoadmap.AlgebraicVectorBundles

§3.2: `FiniteLocallyFreeSheaf.pullbackDetIso`, the pullback comparison of the determinant of a
finite locally free sheaf of locally constant rank (§9.5).

### From TauCetiRoadmap.ShimuraCompactifications

§0.10 (`TauCeti.Toric.Relative.regularCoordinateIso`: the chart of a regular cone is
`Spec R[x_1, …, x_r, y_1^{±1}, …, y_{n−r}^{±1}]`); §0.12
(`TauCeti.Toric.Relative.boundaryCoordinateIso`: in these coordinates the intersection of the
boundary components indexed by `J` has ideal `(x_j : j ∈ J)`); §0.16
(`TauCeti.Toric.Fan.finiteFanScheme`: the toric scheme of a finite fan over every commutative
ring, its charts, their gluing along faces, torus action and coefficient change, and its
agreement with the complex realisation); §0.17 (properness for a complete fan); §0.18 (the
boundary in regular charts): §4.2 and Layer 7. Use §§0.7 and 0.16 for coefficient change
on the stratum ideals and the finite-fan scheme.

### From TauCetiRoadmap.LogPluricanonicalForms

§1.1 (strict normal crossings and smooth-pair charts) and §1.2 (`logCanonical` and its
identification with top logarithmic forms, over `ℂ`, strict crossings): compared with in §1.2.

### From TauCetiRoadmap.CrystallineCohomology

CR.5.1: logarithmic differentials and residues of a prelog ring; compared with in §1.2.

### From TauCetiRoadmap.ComplexComparisonPartII

Layer C0 (analytification); §C-1.1 (analytification of complex schemes locally of finite
type, nilpotents included: its universal property, its compatibility with fibre products and
with closed subschemes carrying their full ring sheaf, and the local product form of a
smooth morphism); C1.9 (coherent GAGA, for line
bundles on a proper complex scheme); C4.4 (a holomorphic map between the analytifications of
proper complex schemes, nilpotents allowed, is the analytification of a unique morphism);
C5.4 (the connecting map of the exponential sequence of ComplexKahlerGeometry K4.P is the
integral first Chern class); C5.5 and C5.7 (the logarithmic complex of
a strict normal crossing pair and its analytic form; residues on curves); C6.0–C6.1 (the
topology of complex algebraic varieties); C6.2 (`riemannExistence`): §1.2, §8.5, §10.4,
Layer 11.

### From TauCetiRoadmap.ComplexKahlerGeometry

§4.5 (K4.P): on every complex manifold, the holomorphic exponential sequence
`0 → ℤ → 𝒪 → 𝒪^× → 0` with `u ↦ exp(2πiu)` and the identification of the group of holomorphic
line bundle classes with `H¹(𝒪^×)` (§11.1).

### From TauCetiRoadmap.MultiplierIdealsOfPairsAndPointSeparation

§9.10a: discrepancies and lc pairs over a field of characteristic zero, their independence of
the model and their invariance under étale morphisms; §2.2 and §2.3 agree with it there.

### From TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry

§9.10: strict normal crossings relative to a field (the étale chart, its equivalence with
smoothness of all intersections of components, the implication to the absolute notion and the
agreement over a perfect field) and `logDeRhamComplex X D` for such a divisor on a smooth
scheme of finite type over a regular noetherian ring, in particular over a field of any
characteristic: the complex of CrystallineCohomology CR.5.1 for the divisorial log structure,
free in degree one on `dx_i/x_i` and `dx_j` in a chart, with exterior powers, differential and
residues (§1.1, §1.2); `algebraicAdjointVanishing`, Kawamata–Viehweg vanishing for a nef and
big rational divisor with strict normal crossing fractional part on a smooth projective
variety of characteristic zero (§11.4).

### From TauCetiRoadmap.AlgebraicModuliForArithmeticGeometryPartII

§3.1 and §3.2 (contractions, and rigidity: over a noetherian base, a morphism to a proper
scheme that maps every integral curve in a fibre of a contraction to a point factors uniquely
through the contraction): the section of the relative contraction of §7.5. §4.5 (the
components of a one-dimensional fibre of a proper birational morphism from a regular surface
onto a normal surface have a negative definite intersection matrix): §9.4.

### From TauCetiRoadmap.ResolutionOfSingularitiesCharacteristicZero

§5.2 (embedded resolution, §11.4) and §6.2 (strict normal crossing compactifications, for the
existence of the objects of Layers 1 to 3 in characteristic zero).

### From TauCetiRoadmap.AnalyticToricGeometryPartII

§0.1: invariant divisors of a toric variety over a field and the divisor of a character
(§4.2, §7.1); §0.5: the character generators of an invariant line bundle on the charts of a
regular fan (§7.4); §0.6: the presentation `M → ℤ^{rays} → Cl → 0` of the class group, equal to
the Picard group for a regular fan and free for a complete regular fan, over every field
(§7.1).

### From TauCetiRoadmap.ClusterAlgebras

§3.3: the mutation `μ_k^* z^m = z^m (1 + z^{p₁^*(e_k)})^{−⟨d_k e_k, m⟩}` of the torus
`Spec C[M°]` (§4.5).

### From TauCetiRoadmap.NeronModelsAndSemistableAbelianVarietiesPartII

§4.0 (common resolution by point blow-ups and factorisation of birational morphisms; the
Picard group, intersection form and canonical class of a point blow-up; `H^i(𝒪) = 0` for
rational surfaces), from which §5.2 derives the Picard lattice of every rational surface;
§4.4–§4.9 (rational elliptic surfaces, the target of §8.2); §2.3 and §2.5 (fibre types and
minimal equations); §4.13–§4.14 (the global Weierstrass cubic of a rational elliptic surface,
with coefficients sections of `𝒪(i)`; §8.5); §4.16 (`regularGenusOne_char_two_or_three`: a
proper, geometrically integral, regular curve of dimension one and arithmetic genus one over
a field that is not smooth exists only in characteristics two and three; §9.1 verifies these
hypotheses for the generic member of the anticanonical pencil); §6.1 (the Castelnuovo–Zariski criterion over an
algebraically closed field of any characteristic; its table of models is quoted in a Check
of §8.2); §6.4 (Enriques' ruledness theorem and the irregularity of a birationally ruled
surface, used in §5.3, item 4).

### From TauCetiRoadmap.RootSystems

For §7.6, use §§1.1–1.3 for the geometric representation and sign theorem, §3.1 for the
classification of finite root systems, and §§4.1–4.2 for reflection orbits and the ascent
to the highest root in a finite irreducible simply laced root system.

### From TauCetiRoadmap.IntegralLattices

Lattices, discriminant groups, unimodular and even lattices.

### From TauCetiRoadmap.AlgebraicTopology and TauCetiRoadmap.DeRhamCohomologyAndDuality

AlgebraicTopology §6.4 (Poincaré–Lefschetz duality) and DeRhamCohomologyAndDuality Layer 3
(integration of closed forms over chains): Layer 11.

### From TauCetiRoadmap.DifferentialGeometry

§8.4: integration over smooth chains and Stokes' theorem for chains (§11.2).

## References

- P. Deligne, *Théorie de Hodge II*, Publ. Math. IHÉS 40 (1971): (3.1.2), Proposition (3.1.3),
  (3.1.4), (3.1.5), (3.1.5.2), Théorème (3.2.5), Corollaire (3.2.14).
- M. Demazure, *Surfaces de Del Pezzo II, III*, Séminaire sur les singularités des surfaces
  1976–1977 (Lecture Notes in Math. 777): II, Théorèmes 1 and 2, Proposition 4; III,
  Définition 1, Théorème 1, Proposition 2, §4; IV, §0 (the correction to III in positive
  characteristic).
- T. de Fernex, J. Kollár, C. Xu, *The dual complex of singularities*, arXiv:1212.1675:
  Paragraphs 6 and 9, Definition 8, Remark 10, Proposition 11.
- R. Friedman, *On the geometry of anticanonical pairs*, arXiv:1502.02560v2: Definition 1.1,
  Lemmas 1.6, 2.2, 2.7, 2.12, Theorem 2.4, Remark 2.5, Lemma 3.2, Corollary 3.3,
  Proposition 3.12, Theorems 3.16, 3.17, Lemmas 4.5, 4.7, Corollary 4.6.
- M. Gross, P. Hacking, S. Keel, *Mirror symmetry for log Calabi–Yau surfaces I*, Publ. Math.
  IHÉS 122 (2015), arXiv:1106.4977: Definitions 1.1, 1.2, Proposition 1.3, §1.2, Lemmas 1.6,
  1.8, Example 1.7.
- M. Gross, P. Hacking, S. Keel, *Moduli of surfaces with an anti-canonical cycle*, Compositio
  Math. 151 (2015), arXiv:1211.6367: Definitions 1.2, 1.4–1.7, 2.3, Lemmas 1.3, 2.1, 2.13–2.15,
  3.3, Propositions 2.6, 2.9, 3.4, 4.1, Corollary 2.10, Theorems 1.8, 3.1, 3.2, Construction 5.7,
  Remark 1.10.
- P. Hacking, S. Keel, *Mirror symmetry and cluster algebras*, Proc. ICM 2018, Vol. 2: footnote
  1, Definitions 2-1, 2-3, 2-4, 2-7, 3-1, 3-8, Remark 2-2, Examples 2-5, 2-6, 2-9, 3-3, 3-9,
  3-10, Proposition 2-10, Lemma 3-4, §3.1–§3.4, equation (3-7).
  The [author's copy](https://paulhacking.github.io/icm.pdf) uses dots in these item numbers
  (for example, Definition 2.1 and equation (3.7)).
- J. Kollár, S. Mori, *Birational geometry of algebraic varieties* (1998): Definitions 2.25,
  2.34, 2.37, Lemmas 2.29, 2.45.
- J. Kollár, C. Xu, *The dual complex of Calabi–Yau pairs*, Invent. Math. 205 (2016),
  arXiv:1503.08320: Definition 9.
- C. Liedtke, *Algebraic surfaces in positive characteristic*, arXiv:0912.4291v4: Theorems
  4.2, 4.4, 4.5, 4.6, Theorem 5.1, Corollary 5.2, §5.3 (Ogg's formula), Definition 7.5.
- E. Looijenga, *Rational surfaces with an anti-canonical cycle*, Ann. of Math. 114 (1981):
  Chapter I, Proposition (5.2), Theorem (5.3).
- E. Looijenga, appendix to I. Naruki, *Cross ratio variety as a moduli space of cubic
  surfaces*, Proc. London Math. Soc. 45 (1982).
- J.-Y. Mérindol, *Les singularités simples elliptiques, leurs déformations, les surfaces de
  del Pezzo et les transformations quadratiques*, Ann. Sci. ÉNS 15 (1982): Proposition 1.7,
  §2.1–§2.3, Théorème 4.5 (1).
- Y. Mizuno, *q-Painlevé equations on cluster Poisson varieties via toric geometry*, Selecta Math.
  (N.S.) 30 (2024), article 19, arXiv:2008.11219: Proposition 3.8, Theorems 3.31 and 3.32,
  Appendix A.
- H. Sakai, *Rational surfaces associated with affine root systems and geometry of the Painlevé
  equations*, Comm. Math. Phys. 220 (2001), 165–229: §4.
- The Stacks project, *Resolution of surfaces*, Section 54.16, Lemma 54.16.9 (0C2N).
