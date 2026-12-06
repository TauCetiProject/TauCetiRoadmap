# Roadmap: log Calabi–Yau pairs, their boundaries, and anticanonical pairs of surfaces

**Summary.** In the smooth normal crossing case, a log Calabi–Yau pair is a smooth projective variety
`X` over a field with a reduced normal crossing divisor `D` such that `K_X + D` is trivial; the interior `U = X ∖ D` then carries
a volume form with simple poles along `D`, unique up to a scalar. The roadmap builds the theory
of these pairs in every dimension (logarithmic forms along a normal crossing divisor that need
not be strict, discrepancies, the dual complex of the boundary, tropicalisation, toric models and
the birational description of cluster varieties) and then the theory of surfaces: pairs
`(Y, D)` with `D` a cycle of rational curves and pairs `(S, E)` with `E` a smooth curve of genus
one, with their lattices, periods, Torelli theorems and families. Fields are arbitrary unless a
statement says otherwise.

The headline theorems are these.

- If `(X, D)` and `(X′, D′)` are normal crossing pairs with `X` and `X′` proper and
  `X ∖ D ≅ X′ ∖ D′`, then the global logarithmic `p`-forms of the two pairs are the same subspace
  of the `p`-forms on the common interior, for every `p`.
- If two log Calabi–Yau pairs are crepant birational, the cones over their dual complexes are
  identified by a homeomorphism that is piecewise linear with integral slopes and bijective on
  integral points; in particular having a zero-dimensional stratum does not depend on the
  compactification.
- Over an algebraically closed field, every pair `(Y, D)` with `D` an anticanonical cycle on a
  rational surface becomes, after blowing up nodes of `D`, a blow-up of a toric surface at smooth
  points of its boundary; the lattice `D^⊥` of classes orthogonal to all components of `D` is
  then the kernel of an explicit map `ℤ^m → ℤ²`, with intersection form the negative of an
  explicit ordered form, and an isometry of Picard lattices of two such pairs is induced by an
  isomorphism of pairs exactly when it fixes the boundary classes, preserves a cone, matches the
  classes of the `(−2)`-curves off the boundary and commutes with the period homomorphisms
  `D^⊥ → 𝔾_m`.
- Over a locally noetherian base `T`, families of blow-ups of the plane at `r ≥ 1` distinct
  points of a smooth plane cubic, marked by their Picard lattice and containing a fixed family
  `E → T` of genus-one curves as the cubic, are classified without automorphisms by a section of
  `Pic³_{E/T}` and `r` fibrewise distinct sections of `E`.

The roadmap stands on SchemeAndStackFoundations (normal crossings, blow-ups, the surface
pairing, Riemann–Roch and the Hodge index theorem), on ComplexComparisonPartII and
CrystallineCohomology (logarithmic forms for strict normal crossings, which Layer 1 extends), on
Tau Ceti's algebraic toric varieties, on ClusterAlgebras (torus mutation, realised birationally
in Layer 4) and on NeronModelsAndSemistableAbelianVarietiesPartII (rational surfaces and
rational elliptic surfaces).

Layers 1 to 4 are the theory in all dimensions: logarithmic forms; pairs and discrepancies; the
boundary complex and tropicalisation; blow-ups, toric pairs and cluster varieties. Layer 5
supplies the birational geometry of surfaces and classifies the boundary of a log Calabi–Yau
surface. Layers 6 to 8 develop anticanonical cycle pairs, their toric models, the orthogonal
complement of the boundary, periods and Torelli theorems. They construct all ten multiplicative
surface types with nef anticanonical boundary of square zero. Layers 9 and 10 treat elliptic
pairs and their families. Layer 11 compares the periods of the logarithmic 2-form with the
restriction periods using the singular homology of complex surfaces.

## Conventions

- `k` is a field. A *variety* over `k` is a geometrically integral separated scheme of finite
  type over `k`; a *surface* is a variety of dimension two; a *curve on a surface* is an
  effective Cartier divisor, and an *integral curve* is one that is an integral scheme.
- *Normal crossings* is the étale-local notion of SchemeAndStackFoundations §4.17
  (`IsNormalCrossings`): strict normal crossings after a surjective étale base change. *Strict*
  normal crossings is `IsStrictNormalCrossings` of the same section. A normal crossing divisor
  may have a component that crosses itself: an irreducible nodal curve on a surface is normal
  crossings and not strict.
- A *normal crossing pair* `(X, D)` is a smooth variety `X` with a reduced effective Cartier
  divisor `D` that is normal crossings; `D = ∅` is allowed. Always `U = X ∖ D`, `j : U → X`,
  `n = dim X`, and `ν : D̃ → D` is the normalisation.
- Divisor classes are written additively; `L · M` is the intersection number of
  SchemeAndStackFoundations §5.9 on a smooth projective surface. `K_Y` is the class of `ω_Y`.
  A *`(−1)`-curve* is a curve `C ≅ ℙ¹_k` with `C² = −1`, a *`(−2)`-curve* a curve `C ≅ ℙ¹_k` with
  `C² = −2`.
- A cycle of rational curves has its components numbered cyclically, `D = D_1 + … + D_n`,
  indices modulo `n`, with `D_i` meeting `D_{i+1}`. The numbering fixes the *orientation*. On
  the normalisation of `D_i` the point over `D_{i−1} ∩ D_i` is the *incoming* point and the point
  over `D_i ∩ D_{i+1}` the *outgoing* point (for `n = 1` these are the two points over the node,
  and the orientation is the choice of which is incoming).
- For an oriented cycle `D` over a field over which the nodes and their branches are rational,
  `Pic⁰(D)` is the group of line bundles of degree zero on every component, and it is identified
  with `k^×` by `λ(L) = ∏_i σ_{i+1}(ν_i) / σ_i(ν_i)`, where `σ_i` is a nowhere vanishing section
  of `L` on the normalisation of `D_i` and `ν_i = D_i ∩ D_{i+1}` (§6.1). With a coordinate `z`
  on `D_i` that is `0` at the incoming and `∞` at the outgoing point, and `p, q` in the smooth
  part of `D_i`: `λ(𝒪_D(q − p)) = z(p)/z(q)`.
- The *period point* of a cycle pair is `φ_Y(L) = λ(L|_D)` on `D^⊥`: restriction, with no
  inverse.
- For a cycle pair, write `e(Y ∖ D) = 12 − D² − n` for the Euler characteristic
  with compact support (§6.2).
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

Define a normal crossing pair as in the Conventions. For a normal crossing pair and `m ≥ 1`
define the *scheme of ordered `m`-tuples of branches* `D̃_m`: the complement, in the `m`-fold
fibre product `D̃ ×_X … ×_X D̃`, of all partial diagonals. Prove:

- `D̃ → X` is finite and unramified, so each partial diagonal is open and closed in the fibre
  product and `D̃_m` is an open and closed subscheme of it.
- `D̃_m` is smooth over `k` of pure dimension `n − m`, and empty for `m > n`; `D̃_1 = D̃`.
- The symmetric group `S_m` acts freely on `D̃_m` by permuting the factors, and forgetting a
  factor is a finite unramified morphism `D̃_m → D̃_{m−1}`.
- The formation of `D̃_m` commutes with étale base change on `X` and with extension of `k`.
- If `D = D_1 + … + D_r` is strict, `D̃_m` is the disjoint union, over injective maps
  `a : {1, …, m} → {1, …, r}`, of the intersections `D_{a(1)} ∩ … ∩ D_{a(m)}`.

A *stratum* of `D` of codimension `m` is the image in `X` of a connected component of `D̃_m`,
minus the images of `D̃_{m+1}`; its closure is the image of the component.

**Checks.**
- For `D = V(xy) ⊂ 𝔸²`, `D̃_2` is two points (the two orderings of the two branches at the
  origin), exchanged by `S_2`. For the nodal cubic `V(y² − x²(x + 1))`, `char k ≠ 2`, `D̃` is
  `𝔸¹` and `D̃_2` is again two points exchanged by `S_2`: a definition by intersections of
  distinct irreducible components would give the empty scheme.
- For `D = ∅` every `D̃_m` is empty.

*Needs:* SchemeAndStackFoundations §4.17 (`IsNormalCrossings`, the local equation of a strict
divisor); Mathlib `AlgebraicGeometry.Scheme`, fibre products, unramified morphisms.

### 1.2 Logarithmic forms

For a normal crossing pair define `Ω^p_X(log D) ⊆ j_*Ω^p_U` as the subsheaf of forms `η` such
that, for a local equation `f` of `D`, both `fη` and `f dη` are regular (Deligne, Proposition
(3.1.3) (i), where it is a characterisation; here it is the definition, which is visibly local
for the étale topology and uses no choice of components). Prove:

- In étale coordinates `x_1, …, x_n` in which `D = V(x_1 ⋯ x_r)`, `Ω¹_X(log D)` is free on
  `dx_1/x_1, …, dx_r/x_r, dx_{r+1}, …, dx_n`. The route: write `ω = x_1 ⋯ x_r η`; the
  condition on `dη` says that `dx_i ∧ ω` is divisible by `x_i` for each `i ≤ r`, hence `ω` is
  `dx_i ∧ ω′` modulo `x_i`, which gives the claim outside the crossings; a section of a locally
  free sheaf on a normal scheme extends over a closed set of codimension two. No hypothesis on
  the characteristic is used.
- `Ω^p_X(log D)` is locally free of rank `binom(n, p)` and equals `Λ^p Ω¹_X(log D)` (Deligne,
  (3.1.2), where this is the definition).
- `d` maps `Ω^p_X(log D)` to `Ω^{p+1}_X(log D)`, and the wedge product of logarithmic forms is
  logarithmic; `Ω^•_X(log D)` is the smallest subcomplex of `j_*Ω^•_U` stable under products that
  contains `Ω^•_X` and `df/f` for every local section `f` of `𝒪_X` invertible on `U` (Deligne,
  Proposition (3.1.3) (ii)).
- For an étale morphism `g : X′ → X`, `g^*Ω^p_X(log D) = Ω^p_{X′}(log g^{-1}D)`.
- When `D` is strict, `Ω^•_X(log D)` is the logarithmic de Rham complex of the divisorial log
  structure of CrystallineCohomology CR.5.1, and over `ℂ` its analytification is the complex of
  ComplexComparisonPartII C5.5.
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
  `dx ∧ dy/(xy) = dx/x ∧ dy/y`, in agreement with `ω_X(D)`.
- For the nodal cubic `C ⊂ ℙ²`, `Ω²_{ℙ²}(log C) = ω_{ℙ²}(C) ≅ 𝒪`, although `C` is not strict.
- In characteristic `p`, `d(x^p)/x^p = 0`: the logarithmic differential is additive on
  products, and the freeness statement does not depend on the characteristic.

*Needs:* §1.1; Tau Ceti `FiniteLocallyFreeSheaf.relativeDifferentials`; Mathlib
`KaehlerDifferential`; SchemeAndStackFoundations §4.17; for the comparisons,
CrystallineCohomology CR.5.1, ComplexComparisonPartII C5.5, LogPluricanonicalForms §1.2.

### 1.3 The weight filtration and residues

Define the *weight filtration* `W_m Ω^p_X(log D)`: the subsheaf generated, étale locally, by
products `α ∧ dt_1/t_1 ∧ … ∧ dt_l/t_l` with `α` regular, `l ≤ m` and `t_1, …, t_l` equations of
distinct local branches (Deligne, (3.1.5)). Let `ν_m : D̃_m/S_m → X` be the natural map and
`ε_m` the rank-one local system on `D̃_m/S_m` given by the sign character of `S_m`. Prove:

- `W_0 = Ω^p_X`, `W_p = Ω^p_X(log D)`, `W_m ∧ W_l ⊆ W_{m+l}` and `d W_m ⊆ W_m`.
- The *Poincaré residue* is an isomorphism of complexes
  `Gr^W_m Ω^•_X(log D) ≅ (ν_m)_*(Ω^{•−m}_{D̃_m/S_m} ⊗ ε_m)`, sending
  `α ∧ dt_1/t_1 ∧ … ∧ dt_m/t_m` to the restriction of `α` to the intersection of the branches,
  with the orientation given by the order `1, …, m` (Deligne, (3.1.5.2)).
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
- Two compactifications that are not isomorphic: `U = 𝔾_m²` in `ℙ²` and in `ℙ¹ × ℙ¹`; both
  give `H⁰(Ω¹(log D)) = k dx/x ⊕ k dy/y` and `H⁰(Ω²(log D)) = k dx/x ∧ dy/y` (§4.2).
- Forms with simple poles and no condition on `dη` are not independent of the compactification:
  for `U = 𝔾_m²`, `h⁰(Ω¹_X(D))` is `8` on `ℙ²` (from `0 → Ω¹(3) → 𝒪(2)³ → 𝒪(3) → 0`:
  `18 − 10`) and `6` on `ℙ¹ × ℙ¹` (`Ω¹(D) = 𝒪(0, 2) ⊕ 𝒪(2, 0)`), while
  `h⁰(Ω¹_X(log D)) = 2` on both.

*Needs:* §1.2; the valuative criterion (Tau Ceti `TauCeti/AlgebraicGeometry/ValuativeCriterion.lean`);
extension of sections of a locally free sheaf over codimension two on a normal scheme
(SchemeAndStackFoundations §4.13, Serre's criterion).

### Examples

`(ℙ¹, {0, ∞})`; `(ℙ², triangle)`; `(ℙ², nodal cubic)`; `(ℙ², smooth cubic)`, where
`Ω²(log E) ≅ 𝒪` and the residue of a generator is a nowhere vanishing 1-form on `E`.

### Dependencies

SchemeAndStackFoundations §4.13, §4.17; CrystallineCohomology CR.5.1; ComplexComparisonPartII
C5.5; LogPluricanonicalForms §1.2; Tau Ceti differentials and the valuative criterion.

## Layer 2: pairs, discrepancies and log Calabi–Yau pairs

### 2.1 Log Calabi–Yau pairs with normal crossings

A *log Calabi–Yau pair* is a normal crossing pair `(X, D)` with `X` projective over `k` and
`ω_X(D) ≅ 𝒪_X` (Hacking–Keel, Definition 2-1, stated there over `ℂ`). A variety `U` is *log
Calabi–Yau* if it is the interior of a log Calabi–Yau pair. Prove:

- `(X, D)` is log Calabi–Yau if and only if `Ω^n_X(log D)` has a nowhere vanishing global
  section `Ω`; then `H⁰(X, Ω^n_X(log D)) = k · Ω` (`X` is proper and geometrically integral, so
  `H⁰(𝒪_X) = k`). `Ω` is the *volume form*.
- `Ω` restricts to a nowhere vanishing `n`-form on `U`, with a pole of order exactly one along
  every component of `D`.
- If `(X′, D′)` is a normal crossing pair with `X′` proper and `X′ ∖ D′ ≅ U`, then `Ω` is a
  section of `Ω^n_{X′}(log D′)` (§1.4): it has at worst a simple pole along every boundary
  divisor of every proper normal crossing compactification, and the line `k · Ω ⊂ H⁰(U, ω_U)`
  depends only on `U`.
- Iterated residue: for a connected component `c` of `D̃_m`, the residue of `Ω` is a nowhere
  vanishing section of `ω_c(log c′)`, where `c′` is the image of `D̃_{m+1}` in `c`; so the
  closure of a stratum of a log Calabi–Yau pair, with the further strata on it, is a log
  Calabi–Yau pair when it is geometrically integral (adjunction).

**Checks.**
- `(ℙ^n, coordinate simplex)` with `Ω = dz_1/z_1 ∧ … ∧ dz_n/z_n`; `(ℙ², smooth cubic)`;
  `(ℙ², nodal cubic)`; a curve of genus one with `D = ∅`; `(ℙ¹, {0, ∞})`.
- `(ℙ¹, {0})` is not log Calabi–Yau (`deg ω(D) = −1`); `(ℙ¹, {0, 1, ∞})` is not (`+1`).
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
point of `c_X(E)`, read as a rational section of `ω_Y^{⊗m}` (de Fernex–Kollár–Xu, Paragraph 6,
in the equivalent form `K_Y + Δ_Y ∼ f^*(K_X + Δ)`; Kollár–Mori, Definition 2.25). Over a field
of characteristic zero this is the discrepancy of MultiplierIdealsOfPairsAndPointSeparation
§9.10a, the coefficient of `E` in `K_Y − f^*(K_X + Δ)`; the definition here makes no hypothesis
on the characteristic and uses no log resolution. Prove:

- Agreement: for `char k = 0`, `a(E; X, Δ)` equals the discrepancy of
  MultiplierIdealsOfPairsAndPointSeparation §9.10a.

- `a(E; X, Δ)` does not depend on `m`, on `s` or on `Y`: it depends only on `ord_E`.
- If `K_X + Δ ∼ 0` with `Ω` a rational `n`-form with divisor `−Δ`, then
  `a(E; X, Δ) = ord_E(Ω)`.
- Monotonicity: `a(E; X, Δ + Γ) = a(E; X, Δ) − ord_E(Γ)` for a `ℚ`-Cartier `Γ`.
- **Blow-up formula.** If `X` is smooth, `Δ = ∑ d_i D_i` with the `D_i` smooth at the generic
  point of a smooth subvariety `Z` of codimension `c ≥ 2`, and `E_Z` is the exceptional divisor
  of the blow-up of `Z`, then `a(E_Z; X, Δ) = c − 1 − ∑_{D_i ⊇ Z} d_i` (Kollár–Mori, Lemma 2.29).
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

- A normal crossing pair `(X, D)` (with `D` reduced) is log canonical. Route for `D` strict:
  along Zariski's sequence the supports stay strict normal crossings at the generic point of
  each centre and the coefficients stay at most one, so the blow-up formula gives `a ≥ −1` at
  every step. Route in general: a divisor over `X` pulls back to divisors over an étale cover
  with the same discrepancy, and étale locally the pair is strict.
- The log canonical centres of a normal crossing pair are exactly the closures of its strata.
  Route: if the centre `Z` of a place with `a = −1` lies in exactly `r` branches and has
  codimension `c > r`, add a smooth divisor `H ⊇ Z` transverse to the branches near the
  generic point of `Z`; `(X, D + H)` is again a normal crossing pair there, and
  `a(E; X, D + H) ≤ −2`, a contradiction.
- A strict normal crossing pair is divisorial log terminal. A normal crossing pair that is not
  strict need not be.

**Checks.**
- `(𝔸², V(xy))`: log canonical, with log canonical centres the two axes and the origin.
- `(𝔸², V(y² − x³))`, the cusp, is not log canonical: after the three blow-ups that resolve
  it, the last exceptional divisor has discrepancy `−2` (multiplicities `2, 3, 6` of the total
  transform against `1, 2, 4` of the canonical divisor: `4 − 6 = −2`).
- The nodal cubic in `ℙ²`: log canonical; the node is a log canonical centre and no
  neighbourhood of it has strict normal crossings, so the pair is not divisorial log terminal.

*Needs:* §2.2; SchemeAndStackFoundations §4.17.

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
- Multiplication by `2` on `𝔾_m` is not birational; `z ↦ 1/z` is crepant
  (`dz/z ↦ −dz/z`), which is why the definition allows a scalar.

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

For `c ∈ B_D(J)` and `w ∈ ℕ^J` with all `w_j > 0`, define the *monomial valuation* `v_{c,w}` of
`k(X)`: at the generic point `ξ` of the component `c`, the completion of the strictly henselian
local ring of `X` at the image of `ξ` is a power series ring in the branch equations
`(t_j)_{j ∈ J}` singled out by `ξ`, over a field, and `v_{c,w}(∑ a_α t^α)` is the minimum of
`∑ w_j α_j` over the `α` with `a_α ≠ 0`. Prove:

- `v_{c,w}` is a well-defined discrete valuation of `k(X)`, with centre the closure of the
  stratum of `c`; `v_{σc, σw} = v_{c,w}` for `σ ∈ S_J`; `v_{c, mw} = m · v_{c,w}`; and
  `v_{c,w}` with `|J| = 1`, `w = 1` is the order of vanishing along the component of `D`.
- Extending by faces (`w_j = 0` means forgetting the branch `j`), `(c, w) ↦ v_{c,w}` is a
  bijection from `Σ(D)(ℤ) ∖ {0}` to the set of valuations `m · v` with `v` a monomial valuation
  with coprime weights and `m ≥ 1`.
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
- The exceptional divisor of the blow-up of a smooth point of `D = V(x) ⊂ 𝔸²` has `a = 0`:
  not a log canonical place, and not monomial at a stratum.
- For a torus `T = N ⊗ 𝔾_m` in a smooth complete toric variety, the places are the
  valuations `z^m ↦ ⟨m, v_0⟩` with `v_0 ∈ N` primitive (§4.2).

*Needs:* §2.2, §2.3, §3.1.

### 3.3 Blow-ups of strata subdivide

A *smooth stratum closure* is a smooth closed subvariety `Z ⊂ X` that is the closure of a
stratum and is, étale locally on `X`, the intersection of `m` branches of `D`. Let
`π : X′ → X` be the blow-up of such a `Z` and `D′ = π^{-1}(D)_red`. A *subdivision map* of cone
complexes is a continuous bijection that maps each cone of the source by an injective
`ℤ`-linear map into a cone of the target and is bijective on integral points. Prove:

- `(X′, D′)` is a normal crossing pair with `X′ ∖ D′ = X ∖ D`, and `K_{X′} + D′ = π^*(K_X + D)`.
- The map `Σ(D′) → Σ(D)` that sends `(c′, w′)` to the point `(c, w)` with
  `v_{c,w} = v_{c′,w′}` is a subdivision map: it is the star subdivision of the cones of the
  components of `D̃_m` lying over `Z` at the ray `(1, …, 1)` (de Fernex–Kollár–Xu, Paragraph 9
  and Remark 10, for strict divisors).
- Hence `nc_to_snc` (SchemeAndStackFoundations §4.17, a composite of such blow-ups) gives a
  subdivision map from the cone complex of a strict normal crossing pair, and
  `dim Σ(D′) = dim Σ(D)`.
- For a strict normal crossing pair, blowing up successively the strict transforms of the
  closures of the strata of dimension `0, 1, …, n − 2` gives a strict normal crossing pair in
  which every intersection of components is connected; its cone complex is the barycentric
  subdivision, a subcomplex of `ℝ_{≥0}^r` for `r` the number of components
  (de Fernex–Kollár–Xu, Remark 10).

**Checks.**
- Blowing up the origin for `V(xy) ⊂ 𝔸²` divides the quadrant by the ray `(1, 1)`.
- Blowing up the node of a nodal cubic turns the loop into a cycle of two edges.
- Blowing up a smooth point of `D` is not a blow-up of a stratum when `n ≥ 2`; with the
  reduced inverse image it adds a vertex and an edge that are not in `Σ(D)`, in agreement with
  the discrepancy `0` of §3.2.

*Needs:* §3.1, §3.2; SchemeAndStackFoundations §4.11 (blow-ups), §4.17.

### 3.4 Tropicalisation, and its independence of the compactification

For a log Calabi–Yau pair `(X, D)` with interior `U` define `U^trop(ℝ) = Σ(D)` and
`U^trop(ℤ) = Σ(D)(ℤ)` (Hacking–Keel, Definition 3-8, where a strict compactification is taken
first; by §3.3 that gives the same space). The pair has *maximal boundary* if `D` has a
zero-dimensional stratum, that is `D̃_n ≠ ∅`, that is `dim Σ(D) = n` (Hacking–Keel,
Definition 2-3). Prove:

**Theorem (independence).** Let `(X, D)` and `(X′, D′)` be log Calabi–Yau pairs and
`g : X ⇢ X′` a crepant birational map (for instance one induced by an isomorphism of
interiors). Then there is a unique homeomorphism `g^trop : Σ(D) → Σ(D′)` with
`v_{g^trop(c, w)} = v_{c,w} ∘ g^*` on integral points. It is positively homogeneous, bijective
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
(ii) Let `Γ` be the normalised closure of the graph of `g`, with projections `p, q`; `p` is
the blow-up of an ideal `𝔟` of `𝒪_X`. For a component `D′_j` of `D′`,
`q^*𝒪(−D′_j) ⊗ 𝔟^N 𝒪_Γ` is generated by its direct image `𝔠_j ⊆ 𝒪_X` for `N` large, so
`v(D′_j) = v(𝔠_j) − N v(𝔟)` for every valuation `v` centred on `X`. (iii) For an ideal `𝔠`
and a component `c ∈ B_D(J)`, `w ↦ v_{c,w}(𝔠)` is the minimum of finitely many linear forms
with coefficients in `ℕ` (the exponents of the monomials occurring in generators, finitely many
minimal ones by Dickson's lemma). So in the coordinates of a cone of `Σ(D′)`,
`w ↦ (v_{c,w}(D′_j))_j` is a difference of two such minima in each coordinate: piecewise
linear with integral slopes on a finite rational subdivision. (iv) The maps for `g` and
`g^{-1}` are continuous, homogeneous and mutually inverse on integral points, hence on
rational points, hence everywhere.

For a torus `T = N ⊗ 𝔾_m`, prove `T^trop(ℤ) = N` and `T^trop(ℝ) = N_ℝ` (Hacking–Keel, Example
3-9), and that for a nonzero rational function `f` on `U`, `(c, w) ↦ v_{c,w}(f)` extends to a
piecewise linear function `f^trop` on `U^trop(ℝ)` with integral slopes.

**Checks.**
- `ℙ²` and `ℙ¹ × ℙ¹` as compactifications of `𝔾_m²`: both cone complexes are `ℝ²`, with three
  and four cones; the identification is the identity of `N_ℝ`, linear on the common
  subdivision with rays `(1,0), (0,1), (−1,0), (0,−1), (−1,−1)`.
- A log Calabi–Yau pair with `D = ∅` (an abelian variety, a K3 surface): `U^trop` is a point.
  A smooth cubic in `ℙ²`: a ray, so not maximal boundary. The triangle and the nodal cubic:
  maximal boundary, `U^trop(ℝ)` homeomorphic to `ℝ²`.
- The Cremona map of `(ℙ², triangle)` has `g^trop = −1` on `N_ℝ`: linear, not the identity.
- The transition map is not linear in general: for the mutation of §4.5 it is
  `w ↦ w − min(0, ⟨m, w⟩) v`.

*Needs:* §2.4, §3.1, §3.2, §3.3; that a projective birational morphism to a variety is the
blow-up of an ideal (SchemeAndStackFoundations §4.11).

### 3.5 Positivity

A log Calabi–Yau variety `U` is *positive* if it has a log Calabi–Yau compactification
`(X, D = ∑ D_i)` with `∑ a_i D_i` ample for some integers `a_i > 0` (Hacking–Keel, Definition
2-4). Prove that a positive `U` is affine (the complement of the support of an ample effective
divisor in a projective scheme).

**Checks.**
- `𝔾_m^n ⊂ ℙ^n` is positive. `ℙ² ∖ (smooth cubic)` is positive.
- A K3 surface (`D = ∅`) is not positive and not affine.
- The interior of a cycle pair with `D` nef and `D² = 0` (Layer 8) is not positive: the
  boundary lattice is negative semidefinite, it stays so under blow-ups and blow-downs of nodes
  (§8.1), and every compactification is of this kind (§5.3, §6.4), so no `∑ a_i D_i` has
  positive square.

*Needs:* §2.1; ampleness (Tau Ceti `TauCeti/AlgebraicGeometry/LineBundle/Ample.lean`).

### Examples

The dual complexes and cone complexes of `(ℙ^n, simplex)`, of the nodal cubic and of a cycle of
`n` rational curves on a surface (a circle with `n` vertices; `Σ` is homeomorphic to `ℝ²` with
`n` cones).

### Dependencies

Layers 1 and 2; SchemeAndStackFoundations §4.11, §4.17.

## Layer 4: blow-ups, toric pairs and cluster varieties

### 4.1 Blow-ups of strata and non-toric blow-ups

Let `(X, D)` be a log Calabi–Yau pair. Prove:

- **Stratum blow-up.** For a smooth stratum closure `Z` of codimension `m` (§3.3), with
  `π : X′ → X` the blow-up, `E` the exceptional divisor and `D′ = π^{-1}(D)_red = π^*D − (m − 1)E`:
  `(X′, D′)` is a log Calabi–Yau pair with the same interior and `π^*Ω` as volume form;
  `Pic(X′) = π^*Pic(X) ⊕ ℤ[E]`, `K_{X′} = π^*K_X + (m − 1)E`; the cone complex is subdivided as
  in §3.3.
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

*Needs:* §2.1, §3.3; SchemeAndStackFoundations §4.11; Tau Ceti
`Scheme.IdealSheafData.blowupToBase`, `Scheme.IdealSheafData.isEffectiveCartier_comap_blowupToBase`.

### 4.2 Toric pairs

Let `N` be a lattice, `M` its dual, `Φ` a complete regular fan in `N_ℝ`, `X_Φ` its toric variety
over `k` (Tau Ceti `TauCeti.Toric.Fan.algebraicRealization`) with torus `T = N ⊗ 𝔾_m`, and
`D = X_Φ ∖ T` with its reduced structure, the *toric boundary*. Prove:

- `(X_Φ, D)` is a strict normal crossing pair; its components `D_ρ` are the closures of the
  codimension-one orbits, indexed by the rays, and `D_{ρ_1} ∩ … ∩ D_{ρ_m}` is nonempty exactly
  when the rays span a cone of `Φ`, and is then irreducible.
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
- `ℙ²`: three rays `(1, 0), (0, 1), (−1, −1)`, `Σ(D) = ℝ²`, three maximal cones: maximal
  boundary.

*Needs:* §1.2, §1.3, §3.1, §3.2; Tau Ceti `TauCeti.Toric.Fan`,
`TauCeti.Toric.Fan.algebraicRealization` and the orbit–cone correspondence of
`TauCeti/Geometry/Toric/Algebraic/`; AnalyticToricGeometryPartII §0.1 (invariant divisors, the
divisor of a character).

### 4.3 Toric models

A *toric model* of a log Calabi–Yau variety `U` is a log Calabi–Yau compactification `(X, D)`
of `U` with a birational morphism `f : (X, D) → (X̄, D̄)` onto a projective toric pair that is a
composite of non-toric blow-ups (§4.1), each centred in the strict transform of the boundary
(Hacking–Keel, Definition 2-7). Prove:

- `f` restricts to an isomorphism `f^{-1}(T) → T`, so a toric model gives an open embedding
  `T ↪ U`; the complement of `T` in `U` is the union of the sets `E_i ∖ D` of §4.1.
- The strict transform of a toric divisor `D̄_ρ` contains an open subset isomorphic to its open
  orbit `T_ρ`, and every centre meets it.
- `B_D ≅ B_{D̄}`: `U^trop(ℝ) = N_ℝ` as a cone complex, and `U` has maximal boundary.

**Checks.**
- `ℙ²` with a line and a transverse conic: blow up one of the two nodes, then the node of the
  new boundary on the exceptional curve and the conic; the strict transform of the tangent
  line to the conic at the first point is a `(−1)`-curve meeting the boundary once, and
  contracting it gives the toric surface `F_2` with its boundary (Hacking–Keel, Example 2-9).
  Here `e(Y ∖ D) = 12 − 9 − 2 = 1` (§6.2), corresponding to one blow-up at a smooth boundary point.
- A toric pair is a toric model of its own torus, with no blow-up.

*Needs:* §4.1, §4.2.

### 4.4 Logarithmic 2-forms: the residue criterion and the centres of a cluster variety

Prove the **residue criterion** (Hacking–Keel, Lemma 3-4): let `(X, D)` be a normal crossing
pair, `Z ⊂ F` as in the non-toric blow-up of §4.1 with `F` the branch containing `Z`,
`π : X̃ → X` the blow-up, `D̃` the strict transform, and `σ ∈ H⁰(X, Ω²_X(log D))`. Then
`π^*σ ∈ H⁰(X̃, Ω²_{X̃}(log D̃))` if and only if the pullback to `Z` of `Res_F(σ)` vanishes as a
section of `Ω¹_Z(log Z′)`. The route: in coordinates `σ = dx_1/x_1 ∧ β + γ` with `γ` regular
along `F`; in both charts of the blow-up `π^*σ` has a simple pole along `E` with residue the
pullback of `β|_Z` under the smooth surjection `E → Z`, and no hypothesis on `k` is used.

A log Calabi–Yau variety `U` of even dimension is a *cluster variety* if it has a toric model
and a 2-form `σ` on `U` with `σ^{n/2}` nowhere vanishing that is logarithmic on one, hence by
§1.4 on every, proper normal crossing compactification (Hacking–Keel, Definition 3-1). Prove:

- `σ^{n/2}` is a nonzero multiple of the volume form.
- For a toric model `f`, `σ = f^*σ̄` for a unique `σ̄ ∈ Λ²M ⊗ k`, and `σ̄` is a nondegenerate
  alternating form on `N ⊗ k`.
- **Centres.** Assume `char k = 0` and `k` algebraically closed. Let `Z` be a centre of the
  toric model, lying in the strict transform of `D̄_ρ` with primitive generator `v`. Then
  `σ̄(v, −) = ν · m` for a primitive `m ∈ v^⊥ ⊂ M` and `ν ∈ k^×`, and `Z ∩ T_ρ` is the
  hypersurface `{z^m = λ}` of the open orbit for some `λ ∈ k^×` (Hacking–Keel, §3.1 and §3.3).
  Route: by the residue criterion the invariant 1-form `σ̄(v, −)`, nonzero because `σ̄` is
  nondegenerate and `v` is primitive, vanishes on the irreducible hypersurface `Z ∩ T_ρ`,
  which is therefore a translate of a subtorus of codimension one.
- Conversely a composite of non-toric blow-ups of a projective toric pair with centres of this
  form, for a nondegenerate `σ̄`, is a toric model of a cluster variety.

**Checks.**
- `X = 𝔸¹_x × 𝔾_m`, `D = V(x)`, `σ = dx/x ∧ dy/y`, `Z` the point `(0, λ)`:
  `Res_F σ = dy/y` restricts to zero on a point, and indeed in the chart `x = x′(y − λ)`,
  `π^*σ = dx′/x′ ∧ dy/y`, logarithmic along the strict transform `x′ = 0` and regular along
  `y = λ`.
- `X = 𝔸¹_x × 𝔾_m²`, `σ = dx/x ∧ dy_1/y_1 + dy_1/y_1 ∧ dy_2/y_2`, `Z = V(x, y_2 − 1)`:
  `Res_F σ = dy_1/y_1` does not vanish on `Z`, and `π^*σ` has a pole along `E`. With
  `Z = V(x, y_1 − 1)` it lifts.
- Characteristic zero is needed for the description of the centres: in characteristic `p`,
  on `𝔾_m²` the form `dy_2/y_2` vanishes on the curve `y_2 = y_1^p + 1`, which is not a
  translate of a subtorus.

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
one interior point of a side, covered by two tori glued by one mutation.

### Dependencies

Layers 1 to 3; Tau Ceti toric varieties and blow-ups; AnalyticToricGeometryPartII §0.1;
ClusterAlgebras §3.3; SchemeAndStackFoundations §4.11.

## Layer 5: surfaces: contraction, minimal rational surfaces, and the boundary of a log Calabi–Yau surface

### 5.1 Contraction of exceptional curves

An *exceptional curve of the first kind* on a noetherian scheme `X` is an effective Cartier
divisor `E ≅ ℙ¹_κ`, `κ` a field, whose normal sheaf has degree `−1`. Prove the **contraction
theorem** (Stacks, Lemma 54.16.9 (0C2N); Liedtke, Theorem 4.2): if `X` is projective over a
noetherian scheme `S` and `E` lies in a fibre, there is a morphism `b : X → X′` with `X′`
projective over `S`, `b(E)` a closed point `x` at which `X′` is regular of dimension two, and
`b` the blow-up of `X′` at `x`; `b` is unique up to unique isomorphism. For a smooth projective
surface `Y` over `k` and a `(−1)`-curve `C`:

- `C` is an exceptional curve of the first kind, the contraction `Y′` is a smooth projective
  surface, `x ∈ Y′(k)`, `Pic(Y) = b^*Pic(Y′) ⊕ ℤ[C]`, `K_Y = b^*K_{Y′} + C`,
  `H^i(Y, 𝒪_Y) = H^i(Y′, 𝒪_{Y′})`.
- Every smooth projective surface maps to one without `(−1)`-curves by finitely many
  contractions (the rank of the Picard group drops by one each time), after extending `k` so
  that the curves contracted are `(−1)`-curves in the sense of the Conventions.

**Checks.**
- The exceptional curve of the blow-up of a `k`-point is contracted back to the point.
- A smooth rational curve with self-intersection `−2` is not an exceptional curve of the first
  kind, and its contraction is singular (an ordinary double point).
- On `ℙ²` blown up at two points the strict transform of the line through them is a
  `(−1)`-curve, and contracting it gives `ℙ¹ × ℙ¹`: `K² = 7 + 1 = 8`.

*Needs:* SchemeAndStackFoundations §4.11, §5.9; Tau Ceti blow-ups;
NeronModelsAndSemistableAbelianVarietiesPartII §4.0 (Picard group and canonical class of a point
blow-up).

### 5.2 Minimal rational surfaces

Let `k` be algebraically closed. The *Hirzebruch surface* is `F_N = ℙ(𝒪 ⊕ 𝒪(N)) → ℙ¹`,
`N ≥ 0`. Prove: `Pic(F_N) = ℤσ_0 ⊕ ℤf` with `σ_0² = −N`, `f² = 0`, `σ_0 · f = 1`,
`K = −2σ_0 − (N + 2)f`, `K² = 8`; `F_N` is a toric surface with boundary self-intersections
`(−N, 0, N, 0)`; an integral curve of class `σ_0 + af` exists exactly for `a = 0` and `a ≥ N`;
`F_1` is the blow-up of `ℙ²` at a point.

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
   `Pic(Y) = ℤA` with `A² = 1` and `K = −3A` (the Picard lattice of a rational surface is
   unimodular of rank `10 − K²`), and a member of `|A|` is integral of arithmetic genus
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
- A K3 surface has `H⁰(ω^{⊗2}) ≠ 0` and no smooth rational curve of nonnegative square; an
  Enriques surface has `H¹(𝒪) = 0` and `H⁰(ω^{⊗2}) ≠ 0`: step 1 uses both vanishings.

*Needs:* §5.1; SchemeAndStackFoundations §5.9, §5.10 (adjunction, Riemann–Roch, Hodge index);
NeronModelsAndSemistableAbelianVarietiesPartII §4.0 (common resolution, factorisation of a
birational morphism into point blow-ups, `H^i(𝒪) = 0`, the Picard lattice of a blow-up), §4.5
(rank and unimodularity of the Picard lattice of a rational surface).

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
   (the Castelnuovo–Zariski criterion, NeronModelsAndSemistableAbelianVarietiesPartII §6.1); and
   if `H¹(Y, 𝒪_Y) = 0` then `D` is connected (from `0 → ω_Y → 𝒪_Y → 𝒪_D → 0`).
3. The pair has maximal boundary if and only if some component of `D` is a cycle of rational
   curves.
4. If `D` has a node, then `H¹(Y, 𝒪_Y) = 0`; hence `Y` is rational and `D` is a single cycle
   (Gross–Hacking–Keel, Mirror symmetry I, Definition 1.1, where rationality is a hypothesis).
   Route: `Y` is birational to `C × ℙ¹` with `g(C) = h¹(𝒪_Y)` (Enriques' ruledness theorem); if
   `g(C) ≥ 1` the map to `C` is a morphism with general fibre `f ≅ ℙ¹`, `f² = 0`,
   `D · f = −K · f = 2`, every rational component of `D` lies in a fibre, a fibre is a tree of
   rational curves and contains no cycle, so the cycle component cannot exist.

Items 1 to 3 use no classification of surfaces. Item 4 is the only statement of this roadmap
that rests on the ruledness theorem, and nothing below uses item 4: cycle pairs are defined in
§6.1 with `H¹(𝒪_Y) = 0`.

**Checks.**
- `E × ℙ¹` with `D = E × {0, ∞}`, `E` of genus one: a log Calabi–Yau pair with two boundary
  components of genus one, `H¹(𝒪) ≠ 0`, not rational, not maximal boundary. So connectedness
  of `D` and rationality both fail without `H¹(𝒪) = 0`, and item 4 needs the node.
- `ℙ²` with a smooth cubic, with a nodal cubic, with a conic and a transverse line, with a
  triangle: `n = 0` (genus one), `1`, `2`, `3`.
- A cuspidal cubic, a conic with a tangent line and three concurrent lines are anticanonical
  and not normal crossings: outside the definition.

*Needs:* §2.1, §3.4; SchemeAndStackFoundations §2.20, §5.10 (adjunction);
NeronModelsAndSemistableAbelianVarietiesPartII §6.1; for item 4, the ruledness theorem in the supplier contracts below.

### Examples

The contraction of the line through two blown-up points; the list of §6.3 as an application of
§5.2.

### Dependencies

Layers 2 and 3; SchemeAndStackFoundations §2.20, §4.11, §5.9, §5.10;
NeronModelsAndSemistableAbelianVarietiesPartII §4.0, §4.5, §6.1.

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
- For `p, q` in the smooth part of `D_i` and `z` a coordinate on `D_i` with `z = 0` at the
  incoming and `z = ∞` at the outgoing point, `λ(𝒪_D(q − p)) = z(p)/z(q)`.
- A line bundle in `Pic⁰(D)` with a nonzero section is trivial.

**Checks.**
- `p` at `z = 1`, `q` at `z = 2`: `λ = 1/2`; with the reversed orientation the coordinate is
  `1/z` and `λ = 2`. This is the value `λ^{-1}` of Friedman's Lemma 1.6 for `q` at `λ`.
- `n = 1`: for the nodal cubic the two points over the node are incoming and outgoing, and
  `Pic⁰ ≅ k^×` as for every `n`; a cuspidal cubic has `Pic⁰ ≅ 𝔾_a` and is not a cycle.
- `𝒪_D(p − p)` is trivial and `λ = 1`.

*Needs:* §5.3; Tau Ceti `TauCeti/RingTheory/Node` (nodes and their branches).

### 6.2 Corner blow-ups, interior blow-ups and the Euler characteristic

For a cycle pair `(Y, D)`: a *corner blow-up* is the blow-up of a node of `D` with the reduced
inverse image as boundary (the stratum blow-up of §4.1); an *interior blow-up* is the blow-up
of a `k`-point of the smooth part of `D` with the strict transform as boundary (the non-toric
blow-up of §4.1). Write `e(U)` for the compactly supported ℓ-adic Euler characteristic
of the geometric interior with `ℓ` invertible in `k`. For a complex pair this agrees with the
compactly supported topological Euler characteristic. Prove:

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
- `K_Y² = D²`. After base change to an algebraic closure, `e(Y) = 2 + rank Pic(Y) = 12 − D²`
  by the blow-up formulas and the minimal rational surfaces in §5.2. Normalising the cycle
  gives `e(D) = 2n − n = n`, including the self-node case. Hence `e(U) = 12 − D² − n`
  and the geometric Picard rank is `10 − D² = e(U) + n − 2`.

**Checks.**
- `(ℙ², triangle)`: `12 − 9 − 3 = 0`. `(ℙ¹ × ℙ¹, square)`: `12 − 8 − 4 = 0`.
  `(ℙ², line + conic)`: `1`. `(ℙ², nodal cubic)`: `2`.
- Corner blow-up of the nodal cubic: squares `(5, −1)`, the two components meeting twice,
  `D² = 5 − 1 + 4 = 8 = 9 − 1` and `e(U) = 12 − 8 − 2 = 2`.
- A cycle with all `D_i² = −2` and `n ≥ 3` has `D² = 0` and `e(U) = 12 − n`.

*Needs:* §4.1, §5.1, §5.2, §6.1; NeronModelsAndSemistableAbelianVarietiesPartII §4.5;
EtaleCohomologyFoundations (compact-support localisation and Euler characteristic).

### 6.3 Minimal pairs

Let `k` be algebraically closed. Prove (Friedman, Theorem 2.4): a cycle pair `(Y, D)` in which
`Y` has no `(−1)`-curve is exactly one of the following, listed with the sequence of
self-intersections and `e(U)`.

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
  a morphism, a composite of point blow-ups, crepant, hence of corner blow-ups.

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

*Needs:* §3.1 to §3.4, §4.2, §6.2.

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
  reduces it to the list of §6.3, where it is checked case by case: for the nodal cubic blow
  up the node and then the two new nodes; the strict transforms of the two tangent lines at
  the node are interior `(−1)`-curves, and contracting them gives squares `(3, 0, −3, 0)`, the
  boundary of `F_3`.

- Over an algebraically closed field `e(U) ≥ 0`, with equality exactly for toric pairs.
  The number `e(U)` counts interior blow-ups in every toric model of every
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

Throughout this layer `(Ȳ, D̄)` is a smooth complete split toric surface over a field `k` with
rays `u_1, …, u_n` numbered counterclockwise (Conventions), and
`π : (Y, D) → (Ȳ, D̄)` is a composite of `m ≥ 0` interior blow-ups, infinitely near centres
allowed. `p_i ∈ D̄` is the image of the `i`-th centre, `j(i)` the index of the component
containing it, `E_i` the total exceptional class, `v_i = u_{j(i)}`, and
`V : ℤ^m → N`, `V(x) = ∑ x_i v_i`.

### 7.1 Divisors on a toric surface

Prove the following integral identities over any field:

- `Pic(Ȳ) = ℤ^n / M`, the boundary divisors modulo the divisors `∑_j ⟨ℓ, u_j⟩ D̄_j` of
  characters; `u_{j−1} + u_{j+1} = c_j u_j` for integers `c_j`, `D̄_j² = −c_j`, and distinct
  components meet transversally in one rational point when adjacent and not at all otherwise.
- The *degree sequence* `0 → Pic(Ȳ) → ℤ^n → N → 0`, `H ↦ (H · D̄_j)_j`,
  `(s_j) ↦ ∑ s_j u_j`, is exact.
- The *area identity*: `H² = ∑_{j<k} s_j s_k det(u_j, u_k)` for `s_j = H · D̄_j`, the sum over
  a linear order obtained by cutting the cyclic order at any place.
- `−K_Ȳ = ∑ D̄_j`.

**Checks.**
- `ℙ²`, `u = (1,0), (0,1), (−1,−1)`, `H` a line, `s = (1, 1, 1)`:
  `det(u_1,u_2) + det(u_1,u_3) + det(u_2,u_3) = 1 − 1 + 1 = 1 = H²`.
- `ℙ¹ × ℙ¹`, `u = (1,0), (0,1), (−1,0), (0,−1)`, `H = 𝒪(a, b)`, `s = (b, a, b, a)`: the sum
  is `ab − ab + ab + ab = 2ab`.
- Cutting the cycle elsewhere changes the sum by `−2 s_1 det(u_1, ∑_{k>1} s_k u_k)`, which is
  `0` because `∑ s_k u_k = 0`; for a vector `s` not in the kernel of `ℤ^n → N` the sum depends
  on the cut.

*Needs:* §4.2; Tau Ceti `TauCeti/Geometry/Toric/Algebraic/`; AnalyticToricGeometryPartII §0.1;
SchemeAndStackFoundations §5.9.

### 7.2 Toric coordinates on the orthogonal complement of the boundary

Put `D^⊥ = {κ ∈ Pic(Y) : κ · D_j = 0 for all j}` and define the *ordered form* on `ℤ^m`, for a
linear order of the indices: `b(e_i, e_l) = det(v_i, v_l)` for `i < l`, `1` for `i = l`, `0`
for `i > l`. For the identification with `D^⊥` over `ℂ`, see Mizuno, Proposition 3.8.
Prove:

- `Pic(Y) = π^*Pic(Ȳ) ⊕ ⊕_i ℤE_i`, with `E_i · E_l = −δ_{il}`, `π^*H · E_i = 0`,
  `π^*H · π^*H′ = H · H′`, `D_j = π^*D̄_j − ∑_{j(i)=j} E_i` and `−K_Y = D`.
- `Φ : D^⊥ → ker V`, `κ ↦ (κ · E_i)_i`, is an isomorphism of groups, with inverse
  `x ↦ π^*H_x − ∑ x_i E_i`, where `H_x ∈ Pic(Ȳ)` is the unique class with
  `H_x · D̄_j = ∑_{j(i)=j} x_i` (it exists by §7.1 because `V(x) = 0`).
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
  `E_1 − E_2`, of square `−2`, and `κ · (E_1 − E_2) = x_1 − x_2 ≠ x_1`: coordinates taken with
  the coordinates use total exceptional classes.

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
- Two composites of corner blow-ups of the same pair have a common one (§6.4), the comparison
  `f_2^* (f_1^*)^{-1}` does not depend on it, and the comparisons of three models satisfy the
  cocycle condition.
- If `B ⊂ X` is a curve disjoint from `C` then `φ([B]) = 1`; in particular `φ(α) = 1` for the
  class `α` of a `(−2)`-curve disjoint from `C` (Friedman, Lemma 4.7; Looijenga, Chapter I,
  Proposition (5.2)).

**Checks.**
- Rationality, anticanonicity and nefness are not used: the statements hold for a nodal cubic
  in any surface containing one.
- The blow-up of a self-node (`n = 1`): the new cycle has two components meeting twice, and
  the same formula holds with the two branches of the node in the role of two components.
- `φ` of the trivial class is `1`; reversing the orientation inverts `φ`.

*Needs:* §6.1, §6.4; SchemeAndStackFoundations §5.9.

### 7.4 The period in toric coordinates

For `j = 1, …, n` let `m_j = det(u_j, −) ∈ M` and `χ_j = z^{m_j}|_{D̄_j}`, the *positive
character* of `D̄_j`: a coordinate on `D̄_j` with a simple zero at the outgoing point
`D̄_j ∩ D̄_{j+1}` and a simple pole at the incoming point. Put `t_i = χ_{j(i)}(p_i) ∈ k^×`.
Prove, with the restriction convention of §6.1 (Gross–Hacking–Keel, Moduli, Lemma 2.1):

- `π|_D : D → D̄` is an isomorphism, and `𝒪_Y(E_i)|_D ≅ 𝒪_{D̄}(p_i)` for every `i`, also for
  repeated centres.
- `φ_Y(Φ^{-1}x) = λ(𝒪_Ȳ(H_x)|_{D̄} ⊗ 𝒪_{D̄}(−∑ x_i p_i))` for `x ∈ ker V`.
- **Product formula.** `φ_Y(Φ^{-1}x) = ∏_i (−1/t_i)^{x_i}`. Route: `𝒪_Ȳ(H)` has the
  generator `z^{μ_j}` on the chart of the cone `(u_j, u_{j+1})`, and on `D̄_j` the two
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

*Needs:* §6.1, §7.1, §7.2, §7.3.

### 7.5 Families with prescribed centres and prescribed periods

Fix the fan, the map `j : {1, …, m} → {1, …, n}` and the order of the blow-ups (a
*combinatorial type*), and let `B = ∏_i (D̄_{j(i)} ∖ nodes) ≅ 𝔾_m^m` with coordinates `t_i`.
Prove (Gross–Hacking–Keel, Moduli, Proposition 2.9 and Construction 5.7; Friedman, Theorem
3.17):

- There is a smooth projective morphism `𝒴 → B` with a relative effective Cartier divisor
  `𝒟 ≅ B × D̄`, obtained from `B × Ȳ` by blowing up successively the tautological sections
  (each on the strict transform of the boundary, so that coinciding centres are allowed); its
  fibre over `t` is the composite of interior blow-ups with centres `t`, and its formation
  commutes with base change.
- `Pic(𝒴) = Pic(Ȳ) ⊕ ℤ^m` restricts isomorphically to the Picard group of every fibre, and
  identifies all the lattices `D^⊥` with `ker V`.
- The period of the fibre over `t` is `x ↦ ∏ (−1/t_i)^{x_i}`: the period map
  `B → Hom(ker V, 𝔾_m)` is a surjective homomorphism of tori followed by a translation, and
  its geometric fibres are the orbits of `T` on geometric points. The subgroup scheme of `T`
  fixing the centres is diagonalizable with character group `N/V(ℤ^m)`, with `T` written in
  the boundary coordinates of §7.4. Every character `ker V → k^×` is the period of a
  `k`-point because `ker V` is a direct summand of `ℤ^m`.
- Two fibres are isomorphic as cycle pairs, compatibly with the classes `E_i` and
  `π^*Pic(Ȳ)`, if and only if their centre tuples belong to the same `T(k)`-orbit. When they exist, the
  isomorphisms form a torsor under `Hom(N/V(ℤ^m), 𝔾_m)(k)`. Over an algebraically closed
  field, equality of periods is equivalent to belonging to the same orbit
  (Gross–Hacking–Keel, Moduli, Proposition 2.6 and Corollary 2.10).
- *Relative corner contraction.* If a boundary component of the fibres has self-intersection
  `−1` and `n ≥ 2`, the corresponding divisor of `𝒴` can be contracted over `B`, giving a family
  of cycle pairs with `n − 1` components of which `𝒴` is the family of corner blow-ups; the
  lattices `D^⊥` and the periods are unchanged (§7.3).

**Checks.**
- `m = 3` points on the three sides of the triangle: `B = 𝔾_m³`, `ker V = ℤ(1,1,1)`, period
  `−1/(t_1 t_2 t_3)`; the fibres of the period map are the orbits of `T = 𝔾_m²`, and the pair
  has a `(−2)`-curve exactly over `t_1 t_2 t_3 = −1`.
- Two centres on components whose rays are linearly independent give `ker V = 0` and one
  geometric orbit. Over the ground field the same holds for rays forming an integral basis
  of `N`. Opposite rays give a rank-one kernel and a nonconstant period.
- The family over the diagonal `t_1 = t_2` of two centres on one component has fibres with an
  infinitely near centre; the class `E_1 − E_2` is effective there and nowhere else.

*Needs:* §5.1, §6.2, §7.2, §7.4; Tau Ceti blow-ups and their base change
(`TauCeti/AlgebraicGeometry/Blowup/BaseChange.lean`).

### 7.6 Cones, the nef cone and the reflection group

Let `k` be algebraically closed and `(Y, D)` a cycle pair. Define (Gross–Hacking–Keel, Moduli,
Definitions 1.4, 1.6, 1.7): `C⁺`, the component of `{x ∈ Pic(Y)_ℝ : x² > 0}` containing the
ample classes; `M̃`, the set of classes `E` with `E² = K_Y · E = −1` and `E · H > 0` for an
ample `H`; `C⁺⁺ ⊆ C⁺`, defined by `x · E ≥ 0` for all `E ∈ M̃`; `C⁺⁺_D ⊆ C⁺⁺`, defined by
`x · D_i ≥ 0` for all `i`; `Δ_Y`, the set of classes of `(−2)`-curves not contained in `D`
(they are disjoint from `D`, since `K · C = 0`); `W_Y`, the group generated by the reflections
`s_α(β) = β + (α · β)α`, `α ∈ Δ_Y`; and
`Φ_Y = {α ∈ D^⊥ : α² = −2, φ_Y(α) = 1, α^⊥ meets the interior of C⁺⁺_D}`. Prove:

- A class `E` with `E² = K · E = −1` is effective if and only if `E · H > 0` for one, hence
  every, ample `H`; so `M̃` does not depend on `H` (Gross–Hacking–Keel, Moduli,
  Lemma 2.13, by Riemann–Roch).
- An integral curve of negative square is a `(−1)`-curve not in `D`, a `(−2)`-curve disjoint
  from `D`, or a component of `D`; the nef cone is the set of `x` in the closure of `C⁺⁺_D`
  with `x · α ≥ 0` for all `α ∈ Δ_Y` (Lemmas 2.14 and 2.15; Friedman, Lemma 4.5 and
  Corollary 4.6).
- `W_Y` fixes the classes `[D_i]` and `K_Y`, preserves `M̃`, `C⁺⁺`, `C⁺⁺_D` and `φ_Y`. Route for
  `M̃`: for `α = [C]` and an ample `A`, the class `H′ = A + ½(A · C)C` is nef and big with
  `H′ · C = 0` and vanishes on no other curve. An effective class in `M̃` has square `−1`,
  so it cannot be supported on `C`. Thus `s_α(E) · H′ = E · H′ > 0`, and Riemann–Roch with
  `H′` nef and big implies that `s_α(E)` is effective.
- The closed set `𝒩 = {x ∈ C⁺⁺_D : x · α ≥ 0 for all α ∈ Δ_Y}` is a fundamental domain for
  `W_Y` acting on `C⁺⁺_D`, and `W_Y` acts simply transitively on its translates
  (Gross–Hacking–Keel, Moduli, Theorem 3.2). Route: an orbit of an integral class reaches `𝒩`
  by minimising the degree against an ample class; simple transitivity is the sign theorem
  for the geometric representation of the Coxeter system `(W_Y, {s_α})`.
- `Φ_Y = W_Y · Δ_Y` (Gross–Hacking–Keel, Moduli, Lemma 3.3 and Proposition 3.4). Route for
  `⊆`: move a class `x` of the interior with `x · α = 0` into `𝒩`; then `x` is nef and big,
  `±α` is effective by Riemann–Roch and `φ_Y(α) = 1`, its components are `(−2)`-curves
  orthogonal to `x`, they span a negative definite lattice of type `ADE`, and the Weyl group
  of such a lattice is transitive on its vectors of square `−2`.

**Checks.**
- `ℙ²` blown up at one point of each side of the triangle, the three points collinear:
  `Δ_Y = {h − E_1 − E_2 − E_3}`, `W_Y` has order two, and the reflection exchanges `E_1` with
  `h − E_2 − E_3`, both in `M̃`. If the points are not collinear, `Δ_Y = ∅`, `W_Y = 1` and
  `Φ_Y = ∅` although the class has square `−2`: its period is not `1`.
- A toric pair: `D^⊥ = 0`, `Δ_Y = ∅`, the nef cone is cut out by the `D_i` alone.
- A class of a `(−1)`-curve has degree `−1` against `K`; its negative has degree `1`.

*Needs:* §6.2, §7.3; SchemeAndStackFoundations §5.10 (Riemann–Roch, Hodge index,
Nakai–Moishezon); RootSystems §§1.1–1.3 and §3.3.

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
  pairs if and only if (1), (2) and (4) hold; `g` is then unique. In both statements isomorphisms
  respect the indicated component labels and the orientation of the cycle.

Route for the global theorem: by §7.3 and §6.5 pass to corner blow-ups so that `Y_1` has a toric
model; by §7.6 `μ` maps the nef cone to the nef cone, hence extremal rays of the cone of
curves to extremal rays, so it maps the classes of the `(−1)`-curves not in `D` and of the
`(−2)`-curves disjoint from `D` to classes of the same kind, and the exceptional chains of the
toric model of `Y_1` to chains on `Y_2` with the same intersections; contracting them gives a
pair with the same boundary self-intersections and `e(U) = 0`, hence toric (§6.5) and
isomorphic to `Ȳ_1`; the two pairs are then fibres of one family of §7.5 with the same period.
Route for the weak theorem: (1), (2), (4) give `μ(Φ_{Y_1}) = Φ_{Y_2}`, so `μ` maps the
chambers of §7.6 to chambers, and a unique `g` makes (3) hold. The proof uses the compactly supported Euler characteristic of §6.2 in arbitrary characteristic.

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
  the product `D × Spec A`, and restriction defines a *period map* from `Def_{(Y,D)}` to the
  formal completion of the torus `Hom(D^⊥, 𝔾_m)` at `φ_Y`. It is an isomorphism of functors.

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

Layers 4 to 6; SchemeAndStackFoundations §4.3 to §4.6, §5.9, §5.10; RootSystems §§1.1–1.3,
§3.3; `TauCeti.IntegralLattice`.

## Layer 8: cycle pairs with `D² = 0`

In this layer `k` is algebraically closed and `(Y, D)` is a cycle pair with `D · D_i = 0` for
all `i`; equivalently `D` is nef and `D² = 0`. Write `δ = [D]`, `K = D^⊥` (the letter `K` is
used for this lattice only in this layer) and `R = K/ℤδ`.

### 8.1 The lattice of a square-zero pair

Prove:

- For `n ≥ 2` every `D_i² = −2`; for `n = 1`, `D² = 0`. `e(U) = 12 − n`, `Pic(Y)` is unimodular
  of rank `10` and signature `(1, 9)`, and `x² ≡ x · δ` modulo `2`.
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

For the lattice calculation use adjunction on each component, the signature and unimodularity
of the Picard lattice of a rational surface, and the characteristic-vector congruence from
Riemann–Roch. Because `K_Y² = 0`, `Y` is nonminimal. Any `(−1)`-curve has intersection one
with `δ`, so `δ` is primitive. A relation among the `[D_i]` is a multiple of the sum by the
boundary Gram matrix. This sum is nonzero by intersection with an ample class.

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

*Needs:* §6.2, §7.2, §7.3; SchemeAndStackFoundations §5.10;
NeronModelsAndSemistableAbelianVarietiesPartII §4.0, §4.5; `TauCeti.IntegralLattice`.

### 8.2 The anticanonical pencil

Prove:

- `φ_Y(δ)` is the class of the normal bundle `𝒪_Y(D)|_D` in `Pic⁰(D) = k^×`.
- `φ_Y(δ) = 1` if and only if `h⁰(𝒪_Y(D)) = 2`; otherwise `h⁰(𝒪_Y(D)) = 1`.
- If `φ_Y(δ) = 1`, the pencil `|D|` has no base point and defines a morphism `f : Y → ℙ¹` with
  connected fibres, whose generic fibre is a smooth curve of genus one, with a section (every
  `(−1)`-curve is one), relatively minimal, and with `D` as a fibre of type `I_n`: a rational
  elliptic surface of NeronModelsAndSemistableAbelianVarietiesPartII §4.4–§4.9. Route: the
  sequence `0 → 𝒪 → 𝒪(D) → 𝒪_D(D) → 0` with `H¹(𝒪_Y) = 0`; a `(−1)`-curve has `C · D = 1`; a
  `(−1)`-curve in a fibre would have `C · K = 0`; `f` is smooth at the smooth points of `D`
  and its critical points on `D` are isolated, so no curve of critical points exists.
- Conversely, a fibre of type `I_n` of a relatively minimal rational elliptic surface with a
  section is the boundary of a cycle pair with `D · D_i = 0` and `φ(δ) = 1`.

**Checks.**
- `ℙ²` blown up at the nine base points of a pencil of cubics containing a nodal cubic:
  `n = 1`, `φ(δ) = 1`. Blown up at nine other points of the nodal cubic: the same lattice,
  `φ(δ) = λ(𝒪_D(3h − ∑ p_i)) ≠ 1` for a general choice, and `h⁰(𝒪(D)) = 1`.
- In the pencil case the Euler number is `12 = n + (12 − n)`: the other singular fibres
  contribute `12 − n`.
- The fibre `D` is not multiple: `δ` is primitive (§8.1).

*Needs:* §6.1, §7.3, §8.1; NeronModelsAndSemistableAbelianVarietiesPartII §2.3, §4.4.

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

For the lattice argument, choose `e ∈ L` with `e · δ = 1` and identify `E` with
`⟨e,δ⟩^⊥`. Write `D_i = D̄_i + d_iδ`, where `∑ d_i = 1`. Identify `M̄` with the negative
`A_{n−1}` lattice (zero for `n = 1`), using `D̄_i = e_i − e_{i+1}` in the zero-sum sublattice of `ℤ^n`.
Here `e_i` are the standard coordinate vectors, unrelated to the chosen `e ∈ L`. A cyclic
permutation comes from its finite Weyl group, so it extends to `E` fixing `R` by the ambient
root reflections. Lift that permutation to `L` fixing `e` and `δ`. Composing the lift with
`T_w` sends `D_i` to `D_{i+k}` precisely when `D̄_j · w = d_{j−k} − d_j` for all `j`.
The map `w ↦ (D̄_j · w)_j` on `M̄` has image the vectors of sum zero and weighted sum zero
modulo `n`, by the two cyclic differences. Thus adjusting `w` by `M̄` enforces these equations
precisely for `k = c(w)`. For the group fixing the boundary componentwise, use the
unimodular gluing of the primitive orthogonal complements `M̄^sat` and `R` in `E`. The
gluing identifies their discriminant groups with opposite forms, so an isometry of `R` extends
fixing `M̄^sat` exactly when it acts trivially on the discriminant group. The lift fixing `e`
and `δ` gives the splitting. Together with `E → R^*` surjective by primitivity, this reduces
the indices and kernels to the cyclic sum calculation.

Apply it to `L = Pic(Y)` for a square-zero cycle pair (hypotheses by §8.1): every element of
`𝒢⁺` preserves `C⁺⁺`; and if `(Y′, D′)` is a second such pair with `n` components,
`m : Pic(Y) → Pic(Y′)` an isometry with `m[D_i] = [D′_i]` and `φ_{Y′} ∘ m = φ_Y ∘ g` on `K` for
some `g ∈ 𝒢⁺`, then there are an isomorphism `f : Y′ → Y` with `f(D′_j) = D_{j + rot(g)}` and
`w ∈ W_Y` with `f^* = m ∘ g^{-1} ∘ w` (by §7.7). In particular two pairs whose periods differ
by `a ↦ a · φ(δ)^λ`, `λ ∈ R^*`, have isomorphic interiors.

**Checks.**
- `n = 9`: `R = 0`, `n/s² = 1`, so `s = 3`: `M̄ ≅ A_8` has index `3` in `E ≅ E_8`.
- `n = 8`: `R` has rank one and `M̄ ≅ A_7`; both `s = 2` (`A_7 ⊂ E_7`, `R = ⟨−2⟩`,
  `n/s² = 2`) and `s = 1` (`A_7` primitive, `R = ⟨−8⟩`) occur, on different surfaces.
- `n = 7`: `s = 1` and `|det R| = 7`; `R` has Gram matrix `[[−2, 1], [1, −4]]` in a suitable
  basis, of determinant `7`.
- `n = 1`: `M = ℤδ`, `M̄ = 0`, `s = 1`, `R = E` is unimodular, `b` is bijective and every
  translation fixes `D_1`: there is no rotation.
- A translation with `λ ∉ b(R)` cannot fix all the `D_i`: for `n = 7` a generator of
  `R^*/b(R) ≅ ℤ/7` rotates the cycle.

*Needs:* §7.6, §7.7, §8.1; `TauCeti.IntegralLattice`, `TauCeti.IntegralLattice.IsUnimodular`.

### 8.4 The ten multiplicative affine boundary types

Construct split families for all ten multiplicative types over every field `k`. For a field
extension of `k` and a tuple of distinct centres rational over that extension, the resulting
cycle is split and the Picard lattice has the same integral description over the extension
and over its algebraic closure. In the table the surface type denotes the boundary type. The
third column gives the positive definite lattice `(R, −·)` obtained from the orthogonal
complement of the boundary by dividing by the primitive null class `δ = [D]`. The index `s`
is that of §8.3. Write `⟨d⟩` for the rank-one lattice generated by a vector of square `d`.
The last column counts vectors of square two in the quotient.

| Boundary type | Components `n` | `(R, −·)` | `s` | Norm-two vectors |
| --- | ---: | --- | ---: | ---: |
| `A₀⁽¹⁾*` (nodal) | 1 | `Q(E₈)` | 1 | 240 |
| `A₁⁽¹⁾` | 2 | `Q(E₇)` | 1 | 126 |
| `A₂⁽¹⁾` | 3 | `Q(E₆)` | 1 | 72 |
| `A₃⁽¹⁾` | 4 | `Q(D₅)` | 1 | 40 |
| `A₄⁽¹⁾` | 5 | `Q(A₄)` | 1 | 20 |
| `A₅⁽¹⁾` | 6 | `Q(A₂) ⊕ Q(A₁)` | 1 | 8 |
| `A₆⁽¹⁾` | 7 | Gram matrix `[[2, −1], [−1, 4]]` | 1 | 2 |
| `A₇⁽¹⁾` | 8 | `⟨8⟩` | 1 | 0 |
| `A₇⁽¹⁾′` | 8 | `⟨2⟩` | 2 | 2 |
| `A₈⁽¹⁾` | 9 | `0` | 3 | 0 |

**Plane models for one and two components.** In `ℙ²` with homogeneous coordinates `[x:y:z]`,
use the nodal cubic `xyz − x³ − y³ = 0` for `n = 1` and the union of the line `z = 0`
with the conic `xy = z²` for `n = 2`. Blow up nine distinct smooth points of the nodal
cubic, or three points on the line and six on the conic away from their intersections.
Take the strict transform of the cubic as boundary in both cases. The node of the irreducible
cubic is split, and its normalisation is parametrised by
`[s:t] ↦ [s²t:st²:s³+t³]`. The line and conic meet at `[1:0:0]` and `[0:1:0]`. Thus the
smooth part of each boundary component is isomorphic to `𝔾_m` over `k`. In the plane blow-up
basis `h, E₁, …, E₉`, the class of the total boundary is `δ = 3h − ∑ Eᵢ`. For two
components the classes are `h − E₁ − E₂ − E₃` and `2h − E₄ − ⋯ − E₉`; both have square
`−2` and their two nodes persist.

Use the unique representative modulo `δ` with `E₉` coefficient zero. For one component,
a basis is `Eᵢ − Eᵢ₊₁` for `1 ≤ i ≤ 7` together with `h − E₁ − E₂ − E₃`. For two components,
use `Eᵢ − Eᵢ₊₁` for `i = 1, 2, 4, 5, 6, 7` together with `h − E₁ − E₄ − E₅`.
To prove these are integral bases, use the degree condition on the cubic, or the two
degree conditions on the line and conic, respectively. Subtract a multiple of the
listed class having `h` coefficient one, then express the remaining coefficient vectors
of sum zero by consecutive differences on each component. Their negative intersection
matrices are the Cartan matrices of `E₈` and `E₇` in the displayed bases up to permutation.

**Toric models for three through nine components.** The rays in the next table are written
clockwise. Let `H` denote the fan in the row with six components, with rays `u₁, …, u₆`
in the indicated order, and read its indices modulo six. In a row using `H`, an entry
`i` in the last column means insert the ray `uᵢ + uᵢ₊₁` between the two indicated rays.
The entries in a row use disjoint adjacent pairs of rays.

| Boundary type | Starting fan | Insertions |
| --- | --- | --- |
| `A₂⁽¹⁾` | `(1,0), (0,−1), (−1,1)` | none |
| `A₃⁽¹⁾` | `(1,0), (0,−1), (−1,0), (0,1)` | none |
| `A₄⁽¹⁾` | `(1,0), (0,−1), (−1,−1), (−1,0), (0,1)` | none |
| `A₅⁽¹⁾` | `(1,0), (0,−1), (−1,−1), (−1,0), (0,1), (1,1)` | none |
| `A₆⁽¹⁾` | `H` | `1` |
| `A₇⁽¹⁾` | `H` | `1, 3` |
| `A₇⁽¹⁾′` | `H` | `1, 4` |
| `A₈⁽¹⁾` | `H` | `1, 3, 5` |

On the smooth complete toric surface of each **resulting** fan, blow up
`rⱼ = D̄ⱼ² + 2` distinct points on the smooth part of the component `D̄ⱼ`. Here the smooth
part of a component excludes the two nodes of the boundary. The first four rows have
multiplicities `(3,3,3)`, `(2,2,2,2)`, `(2,1,1,1,2)` and `(1,1,1,1,1,1)`. In the rows
with insertions the multiplicity is zero on an old ray incident to an insertion and one
on each of the other rays. Thus all resulting multiplicities are nonnegative, their sum
is `m = 12 − n`, and the strict boundary is anticanonical with every component of square
`−2`. Prove these statements for any choice of distinct centres.

For the lattice calculation, repeat each ray `rⱼ` times in clockwise order. Use the resulting
list `v₁, …, vₘ` in §7.2, with `eᵢ` the standard vectors of `ℤᵐ`. The unique representative
of a class in `ker V / ℤ(1,…,1)` with last coordinate zero lies in the integral kernel of
the matrix with columns `v₁, …, vₘ₋₁`. Prove that the following are bases of this kernel
and evaluate the form of §7.2 on them. The last coordinate in the table is always zero.

| Boundary type | Basis for the quotient in toric coordinates |
| --- | --- |
| `A₂⁽¹⁾` | `e₁−e₂, e₂−e₃, e₄−e₅, e₅−e₆, e₇−e₈, e₃+e₆+e₈` |
| `A₃⁽¹⁾` | `e₁−e₂, e₃−e₄, e₅−e₆, e₂+e₆, e₄+e₇` |
| `A₄⁽¹⁾` | `e₃+e₆, e₂+e₅, e₁−e₂, e₂+e₄+e₆` |
| `A₅⁽¹⁾` | `e₂+e₅, e₁+e₄, e₁+e₃+e₅` |
| `A₆⁽¹⁾` | `e₁+e₃+e₄, e₂−e₃+e₄` |
| `A₇⁽¹⁾` | `2e₁+e₂+3e₃` |
| `A₇⁽¹⁾′` | `e₁+e₃` |
| `A₈⁽¹⁾` | empty |

For a basis check, substitute the rays in the two linear equations and eliminate
coordinates over `ℤ`. Equivalently, the vectors lie in the kernel, have the indicated
rank `m − 3`, and the greatest common divisor of their maximal minors is one. On the
first four rows the resulting Gram matrices are the indicated Cartan matrices up to
permutation. On the next three, compute the displayed rank-two or rank-one matrices.
In the last row the two remaining rays are linearly independent. The identity
`∑ vᵢ = 0` identifies the boundary class with `(1,…,1)` by §8.1. In particular there is
one common null class in the six-component case. For seven components the norm form
is `2(a² − ab + 2b²)`, so its norm-two vectors are the two signs of the first basis
vector. The indices `s` follow from `|det R| = n/s²` in §8.3, with determinant one in
rank zero. In particular the two eight-component boundaries have the same intersection
matrix and distinct embeddings in `δ^⊥/ℤδ`.

**Families and completeness.** In each construction, take the indicated ordered centres
as variables in the smooth loci of the fixed boundary components and form the relative
blow-up over the open locus of distinct centres. Prove that `φ(δ)` in the toric models is
`∏ (−1/tᵢ)` in the coordinates of §7.4. In the plane models it is
`λ(𝒪_D(3h − ∑ pᵢ))` on the original cubic, with `pᵢ` the centres. In either case varying
one centre with the others fixed varies `φ(δ)` by a multiplicative coordinate or its inverse.
For an infinite `k` one can choose distinct `k`-rational centres with `φ(δ) ≠ 1`. The geometric
generic fibre over any `k` has `φ(δ)` of infinite order because the period is a nonconstant
function of a centre. In both cases §8.2 gives a unique member of `|−K_Y|`. Over an algebraic
extension of a finite field every rational value of `φ(δ)` is torsion.

Check that the pairs `(n,s)` in the first table exhaust the numerical possibilities of
§8.1 and §8.3. Indeed, `s²` divides `n` and `n ≤ 9`, so the only additional candidates
are `(4,2)` and `(9,1)`. The first would give an even index-two overlattice of the
negative `A₃` lattice, but the order-two class in its discriminant group has square
`−1` modulo `2ℤ`. The second is excluded by the rank-zero complement and
`|det R| = n/s²`. The table uses Sakai's surface-type labels, matched by boundary component
count and, for eight components, by `s` or the squared length of a generator of the quotient.
For the toric and lattice data of all ten types over `ℂ`, see Mizuno, Theorems 3.31–3.32 and
Appendix A. [Sakai][sakai] [Kajiwara–Noumi–Yamada, §3.4 and §8.1][kny] [Mizuno][mizuno].

*Needs:* §6.2, §7.2–§7.5, §8.1–§8.3; RootSystems §3.1, §3.3.

### 8.5 Prescribed periods and the nodal specialisation

Prove:

- **Prescribed periods.** There are a split torus `𝕋` over `k`, a smooth projective morphism
  `𝒴 → 𝕋` with a relative boundary `𝕋 × D`, and a point `t_0`, such that the fibre over `t_0`
  is `(Y, D)`, `Pic(𝒴) → Pic(𝒴_t)` is an isomorphism for every `t`, and every homomorphism
  `a : K → k^×` is the period of some fibre under the resulting identification of the
  lattices. Route: §6.5, the family of §7.5 for the combinatorial type of a toric model of a
  corner blow-up, and the relative corner contractions; `K` is saturated in the Picard
  lattice, so characters extend.
- **Nodal specialisation in characteristic zero.** Let `k` be algebraically closed of
  characteristic zero. For a fibre `(S, F)` with `a(δ) = 1`, let `f : S → ℙ¹` be the
  fibration of §8.2 and `η : R → k^×` its induced period. If the field generated by
  `η(R)` has transcendence degree `9 − n` over `ℚ`, then `f` has exactly `12 − n` singular
  fibres other than `F`, all of type `I_1`. More precisely, with a minimal Weierstrass equation
  `y² = x³ + Ax + B`, `Δ = 4A³ + 27B²`, `J = 4A³/Δ` of degree `d`, `H` the set of zeros of
  `ABΔ`, and `e_P = u_P + v_P + w_P − 1 − min(3u_P, 2v_P)` for the orders `u_P, v_P, w_P` of
  `A, B, Δ` at `P`:
  `trdeg ℚ(η(R)) ≤ |H| − d − 2 = 9 − n − ∑_{P ≠ o} e_P`, where `o` is the point under `F`.
  To reduce the proof to `ℂ`, descend the fibration, the ordered split boundary and line
  bundles representing a basis of `R` to a finitely generated subfield of `k` over `ℚ`.
  Include the finitely many values of `η` on this basis and embed that subfield in `ℂ`.
  The geometric fibre types, the orders `u_P`, `v_P`, `w_P`, and the transcendence degree
  of the period values are preserved under extension to either algebraic closure.
  Over `ℂ`, the fibre `F` supplies a pole of `J`, so `J` is nonconstant. Riemann–Hurwitz
  bounds the number of branch values outside `{0, 1, ∞}` by `|H_0| − d − 2`, where
  `H_0 = J^{-1}{0, 1, ∞}`. Normalise the source by choosing one preimage of each of
  `0, 1, ∞` and placing these points at `0, 1, ∞`. There are finitely many such normalised
  degree-`d` covers with a fixed set of branch values. Indeed, the fundamental group of
  the punctured sphere is finitely generated, so its actions on a set of size `d` form a
  finite set. Such an action determines the unbranched cover up to isomorphism. The
  isomorphism is holomorphic locally over the target and extends over the punctures by
  the local power-map models. The normalisation of the source leaves only finitely many
  choices for each isomorphism class. The coefficients are algebraic over the field of
  the branch values, since automorphisms of `ℂ` fixing those values permute the finite set. Adjoin the source coordinates of `H ∖ H_0`
  and take the algebraic closure inside `ℂ` to obtain a field `k_0` of transcendence degree
  at most `|H| − d − 2`. The zero divisors of `A` and `B` are supported in `H`, and with
  `J/(1−J) = 4A³/(27B²)` they determine `A` and `B` up to rescaling the Weierstrass
  coordinates over `ℂ`. Therefore a model of `(S, F)` with its split cycle exists over `k_0`.
  The geometric Picard lattice of a smooth projective rational surface is invariant under
  extension of algebraically closed fields, by the Picard formula for point blow-ups and
  a common resolution. Thus the chosen period classes and their restrictions are defined
  over `k_0`, so `η(R) ⊂ k_0`. The identities `d = 12 − ∑ min(3u_P, 2v_P)`, `∑ u_P = 4`,
  `∑ v_P = 6`, `∑ w_P = 12`, and `e_o = n − 1` give the equality. Each `e_P ≥ 0`, with
  `e_P = 0` at a zero of `Δ` exactly when `u_P = v_P = 0` and `w_P = 1`, a fibre of
  type `I_1`.

**Checks.**
- `n = 9`: `R = 0`, the hypothesis is empty, and the inequality forces `e_P = 0` for all
  `P ≠ o`: three fibres of type `I_1` besides `I_9`.
- A fibration with a fibre of type `II` (a cusp) besides `I_n` has `u_P, v_P ≥ 1`, `w_P = 2`,
  so `e_P ≥ 1` and the transcendence degree is at most `8 − n`: the cusp is detected although
  the fibre is irreducible.
- Count: `e_o = 0 + 0 + n − 1 − 0 = n − 1`, and
  `∑_{P ∈ H} e_P = 4 + 6 + 12 − |H| − (12 − d) = 22 − |H| − 12 + d`.

*Needs:* §6.5, §7.3, §7.5, §8.1, §8.2; NeronModelsAndSemistableAbelianVarietiesPartII §2.3,
§2.5, §4.10 (Weierstrass equations and fibre types of a rational elliptic surface);
AlgebraicTopology Layer 1 (van Kampen); Mathlib covering-space monodromy and
transcendence degree.

### Examples

The ten models of §8.4, including both eight-component types and the nine-component model.
A Halphen pencil of index one is the case `φ(δ) = 1`.

### Dependencies

Layers 6 and 7; NeronModelsAndSemistableAbelianVarietiesPartII §2.3, §2.5, §4.0, §4.4–§4.10;
RootSystems §3.1, §3.3.

## Layer 9: elliptic pairs, weak del Pezzo surfaces and restriction to nef and big divisors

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
- For a composite of `r ≤ 8` blow-ups of `ℙ²` the following are equivalent: the centres lie on
  the successive strict transforms of a smooth cubic; no centre lies on a `(−2)`-curve of the
  surface on which it is blown up (*almost general position*; Demazure's Définition 1 expresses
  it by a condition on infinitely near centres, no line through four of the points and no
  irreducible conic through seven); the anticanonical system has no fixed component; every
  integral curve `C` has `C · K < 0` or is a `(−2)`-curve (Demazure, III, Définition 1 and
  Théorème 1).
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

*Needs:* §2.1, §5.1, §5.2, §5.3; SchemeAndStackFoundations §5.10 (adjunction, Hodge index,
Nakai–Moishezon).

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
- Numbers of roots: `8, 20, 40, 72, 126, 240` for `r = 3, …, 8`.
- On a surface with a `(−2)`-curve `α`, the marking `μ ∘ s_α` need not be a plane marking: for
  three collinear points the classes `h − e_j − e_k` are not classes of irreducible curves.

*Needs:* §9.1; RootSystems §3.1, §3.3; `TauCeti.IntegralLattice`.

### 9.3 The restriction to the boundary, periods and walls

For an elliptic pair with a plane marking, the *full restriction* is
`ℓ : P_r → Pic(E)`, `x ↦ 𝒪_S(μ(x))|_E`, with `deg ℓ(h) = 3`, `deg ℓ(e_i) = 1`, and the *period*
is `ρ = ℓ|_{R_r} : R_r → Pic⁰(E)`. In terms of the plane model, `ℓ(h)` is the restriction of
`𝒪(1)` and `ℓ(e_i) = 𝒪_E(p_i)` for the centres `p_i`.

Prove the **wall theorem** in the following generality (Looijenga 1982, appendix; Mérindol, §4.6): let `k` be algebraically closed of any characteristic, `S` a
smooth connected projective surface with `χ(𝒪_S) = 1`, and `E = ∑ m_i B_i` an effective
divisor with `𝒪_S(E) ≅ ω_S^{-1}`, `E² > 0` and `E · B_i > 0` for every component (`E` need not
be smooth or reduced). Put `P_E = E^⊥`, `Δ = {α ∈ P_E : α² = −2}` and
`ρ : P_E → Pic(E)`, `α ↦ 𝒪_S(α)|_E`. Then:

- For `α ∈ Δ`: `ρ(α)` is trivial if and only if `α` or `−α` is effective; exactly one of them
  is, and every component of that effective divisor is a `(−2)`-curve disjoint from `E`.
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
  line is the `(−2)`-curve.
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
`C_1, …, C_r`. Construct the projective minimal resolution by surface resolution followed by
contractions over `Z` as in §5.1. Use the resolution theorem for schemes of finite type over a
field from the Stacks Project, Theorem 54.14.5. Prove:

- `π` is an isomorphism over `Z_reg`; `ω_S ≅ 𝒪_S(−E − B)` for a unique `B = ∑ b_i C_i` with
  integers `b_i ≥ 0`; on each connected component of `⋃ C_i` the `b_i` are all zero or all
  positive; `χ(𝒪_E) = 0`.
- For a singular point `p`, all `b_i` over `p` vanish if and only if all curves over `p` are
  `(−2)`-curves, and then `R¹π_*𝒪_S` vanishes at `p`.
- **Dichotomy.** Either `B = 0`: then `E ∈ |−K_S|`, `−K_S` is nef, `K_S² = E²`,
  `h¹(𝒪_S) = h¹(𝒪_Z)`, and an integral curve `C ⊂ S` is contracted by `π` if and only if it is
  disjoint from `E`, if and only if it is a `(−2)`-curve. Or `B ≠ 0`: then `h¹(S, 𝒪_S) ≥ 1`, and
  `Z` is not rational. Route for the second case: `H⁰(𝒪_B) ≠ 0` injects into
  `H¹(𝒪_S(−E − B)) = H¹(ω_S)` because `H⁰(𝒪_S(−E)) = 0`.
- If `H¹(Z, 𝒪_Z) = 0`: `B = 0` if and only if every singular point is of the first kind, if and
  only if `h¹(𝒪_S) = 0`; then `χ(𝒪_S) = 1`, §9.3 applies to `(S, E)`, `Z` is smooth exactly when
  `−K_S` is ample, and the roots with trivial period are the roots in the span of the `C_i`.

For the discrepancy coefficients, choose the canonical divisor on `S` using the rational
top form with divisor `−E` on the regular locus. The exceptional intersection matrix is
negative definite and has nonnegative off-diagonal entries. Adjunction and minimality give
`K_S · C_i ≥ 0`. On each connected block the inverse matrix has nonpositive entries, with
strict negativity within that block. This gives the asserted signs and the zero case. In the
zero case the exceptional configuration consists of smooth rational `(−2)`-curves with
negative definite intersection matrix. Its graph is of type `ADE`. To prove the vanishing,
induct on the multiplicity sum of an effective exceptional cycle `Z′`. Negative definiteness
provides a component `C_i` with `Z′ · C_i < 0`. In the restriction sequence from `Z′` to
`Z′ − C_i` the kernel is `𝒪_{C_i}(−Z′ + C_i)`, of degree at least `−1`. Thus `H¹(𝒪_{Z′}) = 0`.
These cycles give a cofinal system of neighbourhoods of the exceptional fibre, so formal
functions give `R¹π_*𝒪_S = 0` at the singular point.

**Checks.**
- The quadric cone in `ℙ³` (`ω = 𝒪(−2)` on the regular locus) with `E` a smooth intersection
  with a second quadric avoiding the vertex: `S = F_2`, `E ∼ 2σ_0 + 4f`, `B = 0`, the
  contracted curve `σ_0` is a `(−2)`-curve, `E² = 8`.
- The cone in `ℙ³` over a smooth plane cubic (`ω = 𝒪(−1)`) with `E` a hyperplane section
  avoiding the vertex: `S` is a `ℙ¹`-bundle over the cubic, the contracted curve `C` is a
  section of square `−3` with `K_S · C = 3`, so `B = C ≠ 0`, and `h¹(𝒪_S) = 1`.
- A smooth del Pezzo surface with a smooth anticanonical curve: `π` is the identity, `B = 0`,
  no contracted curve.

*Needs:* §5.1, §9.3; SchemeAndStackFoundations §2.20, §4.9 (formal functions), §5.9, §5.10.

### 9.5 The determinant period on the Grothendieck group

Let `k` be algebraically closed, `X` a smooth connected projective surface, and `i : C → X` a
nonempty reduced effective Cartier divisor that is a smooth connected curve or a cycle of
rational curves, with components `C_1, …, C_t`. On `K_0(X)` (SchemeAndStackFoundations §5.7)
let `q_C(x) = (rank x, (deg (det x)|_{C_j})_j)`, `Λ_C = ker q_C`, and
`P_C = {L ∈ Pic(X) : L · C_j = 0 for all j}`. Prove:

- For a perfect complex `F` on `X`, `det(Li^*F) ≅ (det F)|_C`. Hence
  `φ_C : Λ_C → Pic⁰(C)`, `x ↦ det(Li^*x)`, is a homomorphism equal to `x ↦ (det x)|_C`, and
  `φ_C([𝒪_p]) = 𝒪_C` for every closed point `p`, on `C` or not.
- `χ_X(x, y) = −c_1(det x) · c_1(det y)` for `x, y ∈ Λ_C`, where
  `χ_X(x, y) = ∑ (−1)^i dim Ext^i(x, y)`.
- If the right radical of `χ_X` on `K_0(X)` is zero, all closed points have the same class
  `η`, and `0 → ℤη → Λ_C → P_C → 0` (the second map `det`) is split exact, with the splitting
  `s(L) = [L] − [𝒪_X] − (χ(L) − χ(𝒪_X))η`; so `Λ_C/ℤη ≅ P_C` and `φ_C` induces `L ↦ L|_C`.
- For a cycle with `C · C_j = 0` for all `j`: `[𝒪_C] = s(𝒪_X(C))` and
  `φ_C([𝒪_C]) = 𝒪_X(C)|_C`. For an anticanonical cycle `φ_C ∘ s` is the period point of §7.3;
  for a smooth anticanonical curve it is the period of §9.3.

Use functoriality and additivity of the determinant of a perfect complex. The determinant
of a point sheaf is trivial because its support has codimension two. Riemann–Roch for the
Euler pairing of rank-zero classes gives the intersection formula. Every point class pairs
on the right as the rank functional, so all point classes agree when the right radical
vanishes. A rank-zero class with trivial determinant then equals its Euler characteristic
times the point class, by Riemann–Roch and the same vanishing of the right radical. This
also shows that the displayed splitting is additive.

**Checks.**
- `x = [𝒪(A)] − [𝒪]`, `y = [𝒪(B)] − [𝒪]`: Riemann–Roch gives
  `χ(B − A) − χ(B) − χ(−A) + χ(𝒪) = −A · B`.
- A point `p ∈ C`: `Li^*𝒪_p` has two nonzero cohomology sheaves, both `𝒪_p`, and determinant
  `𝒪_C`: a trivial determinant does not mean a zero restriction.
- `ℙ²`: `K_0` has the basis `[𝒪], [𝒪(1)], [𝒪(2)]` with unipotent Euler matrix, the radical is
  zero, and `η = [𝒪] − 2[𝒪(1)] + [𝒪(2)]`.

*Needs:* §6.1, §7.3, §9.3; SchemeAndStackFoundations §5.7, §5.8, §5.10.

### 9.6 The rank and degree kernel for a smooth anticanonical boundary

Let `k` be algebraically closed, `(S, E)` an elliptic pair with a plane marking, `3 ≤ r ≤ 8`,
`n = 9 − r`, infinitely near centres allowed. Let `F_1, …, F_m` be perfect complexes whose
classes form a basis of `K_0(S)` with Euler matrix `χ(F_i, F_j)` upper triangular with ones on
the diagonal (a full exceptional collection gives one). Put `v_i = (rank, deg)(Li^*F_i) ∈ ℤ²`,
`V(x) = ∑ x_i v_i`, `L = ker V` and `b` the ordered form of §7.2 for this order. Prove:

- `m = r + 3 = 12 − n` and `V` is surjective. The coefficient vector `d` of the class `η` of a
  point is primitive, lies in `L`, and spans the radical of `b|_L`; `w ∈ L` has `b(w, w) = 0`
  exactly when `w ∈ ℤd`.
- `(L, b) ≅ (R_r, −·) ⊕ (ℤ, 0)` with `d ↦ (0, 1)`: `b|_L` is positive semidefinite and
  `L/ℤd` is the root lattice of §9.2.
- `x ↦ ⊗ (det Li^*F_i)^{x_i}` is a homomorphism `L → Pic⁰(E)` equal to
  `(α, c) ↦ 𝒪_S(α)|_E`; the vectors of square `2` modulo `ℤd` correspond to the roots, and the
  period is nontrivial on all of them exactly when `−K_S` is ample.

The upper triangular Euler matrix is unimodular. The rank and degree map is onto using
the classes of `𝒪_S` and `𝒪_S(E_i)`. Under the given basis, Riemann–Roch gives the
antisymmetrisation of the Euler pairing as `det(v_i, v_j)`, so its matrix is exactly the
ordered form in §7.2. On the kernel, §9.5 identifies it with the negative intersection
form on `R_r` and a summand generated by the point class.

**Checks.**
- `r = 3`: `m = 6`, `rank L = 4`, `L/ℤd ≅ Q(A_2) ⊕ Q(A_1)`, `8` roots. `r = 8`: `m = 11`,
  `rank L = 9`, `Q(E_8)`, `240` roots.
- The same ranks and root numbers as the cycle side of §8.4 for `n = 6, 5, 4, 3`.
- The sign: `χ(d, d) = 0` and `χ(∑ w_i [F_i]) = 1` distinguishes `d` from `−d`.

*Needs:* §7.2, §9.2, §9.3, §9.5.

### 9.7 Curves disjoint from a nef and big divisor

Let `k` be a field of characteristic zero and `S` a smooth projective surface over `k`.
Let `E` be an effective nef divisor with `E² > 0`, `r_E : Pic(S) → Pic(E)` the restriction,
and `𝒞` a set of integral curves disjoint from the support of `E`. Put `Q_𝒞` for the subgroup
of `Pic(S)` they generate and `Q̃_𝒞` for the set of classes numerically equivalent to a rational
combination of them. Prove:

- `Q_𝒞 ⊆ ker r_E`.
- If `α ∈ Q̃_𝒞` and `𝒪_S(α)|_E` has a nonzero section, then `α ∈ Q_𝒞`. In particular
  `ker r_E ∩ Q̃_𝒞 = Q_𝒞`: `Q_𝒞` is primitive in `ker r_E`, `r_E` embeds `Q̃_𝒞/Q_𝒞` in
  `Pic(E)`, and a numerically trivial class with trivial restriction to `E` is zero.
- In the setting of §9.3 in characteristic zero, write `Q` for the lattice spanned by the
  `(−2)`-curves disjoint from `E`. Then `Q` is the span of the roots with trivial period,
  `ker ρ ∩ Q^sat = Q`, and `ρ` embeds `Q^sat/Q` in the torsion of `Pic(E)`. If `E` is a smooth
  genus-one curve, each finite subgroup of `Q^sat/Q` is generated by at most two elements.
  If `E` is a cycle of rational curves, its restriction has degree zero on each component
  and each finite subgroup is cyclic by §6.1.

Route: for `α ≡ ∑ c_i C_i` choose a log resolution `p : S′ → S` of the support of the
curves in the sum, with centres disjoint from `E`. Put `E′ = p^*E`, `B = ∑ c_i p^*C_i`,
and `α′ = p^*α − ⌈B⌉`. The class `E′ − α′` is the round-up of the nef and big rational
divisor `E′ − p^*α + B ≡ E′`, whose fractional part has strict normal crossings.
Kawamata–Viehweg vanishing and Serre duality give `H¹(S′, 𝒪_{S′}(α′ − E′)) = 0`. Thus the
section on `E′` lifts and defines an effective divisor numerically equivalent to
`−(⌈B⌉ − B)`. Intersecting with an ample divisor shows that both effective divisors are
zero. Push the relation `p^*α ∼ ⌈B⌉` to `S` to get `α ∈ Q_𝒞`.

**Checks.**
- `E² > 0` is needed: on a rational surface with a pencil of curves of genus one having a
  double fibre `2F_0`, let `E` and `E_1` be two smooth fibres and `𝒞 = {E_1}`. Then
  `[F_0] ∈ Q̃_𝒞 ∖ Q_𝒞` (`2[F_0] = [E_1]`), and `𝒪(F_0)|_E` is trivial because `F_0` is
  disjoint from `E`.
- For a weak del Pezzo surface of degree three with exactly one `(−2)`-curve `α`,
  `Q = ℤα = Q^sat` (`α` is primitive: `α² = −2` is not four times an integer).
- A subgroup `(ℤ/2)³` cannot occur in `Q^sat/Q` when `E` is a smooth curve: the 2-torsion of
  an elliptic curve has order four.

*Needs:* §9.3; AlgebraicModuliForArithmeticGeometry §9.10 (`algebraicAdjointVanishing`);
ResolutionOfSingularitiesCharacteristicZero §5.2; SchemeAndStackFoundations §2.20, §5.10.

### Examples

The cubic surface (`r = 6`) with its `27` lines and `72` roots; the degree four del Pezzo
surface as an intersection of two quadrics and its cone degenerations (§9.4).

### Dependencies

Layers 5 and 7; SchemeAndStackFoundations §2.20, §4.13, §5.7–§5.10; RootSystems §3.1, §3.3;
AlgebraicModuliForArithmeticGeometry §9.10; ResolutionOfSingularitiesCharacteristicZero §5.2.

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
- The degree-one Abel map `E(T) → Pic¹_{E/T}(T)`, `p ↦ [𝒪_E(p)]`, is bijective, for every `T`.
- For `T = Spec k` with `k` algebraically closed, a family is an elliptic pair of §9.1 with a
  plane marking whose centres are distinct points of `ℙ²`.

**Checks.**
- `r = 1`, `T` a point: `S` is the blow-up of `ℙ²` at a point `p` of the cubic,
  `ℓ(h) = 𝒪_E(1)`, `ℓ(e_1) = 𝒪_E(p)`.
- Two infinitely near centres are excluded: the class `e_1` would then be represented by a
  reducible curve, and the family statement of §10.2 is not claimed for them.
- Equality of `ℓ` is equality of sections of the Picard sheaf over `T`, which is stronger
  than equality on every fibre when `T` is not reduced.

*Needs:* §9.1, §9.2; Tau Ceti `TauCeti.AlgebraicGeometry.relativePicardPresheaf` and
`TauCeti/AlgebraicGeometry/PicardFunctor/Fppf.lean`; SchemeAndStackFoundations §3.4, §3.7.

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

Route. (i) A line bundle representing `μ(e_i)` fppf locally has `h⁰ = 1`, `h¹ = h² = 0` on
every fibre, so by cohomology and base change its sections define a relative effective Cartier
divisor `ℰ_i`, independent of the representative, with fibres the exceptional curves, and
`ℰ_i ∩ j(E)` is a section `p_i` with `ℓ(e_i) = [𝒪_E(p_i)]`. (ii) A line bundle representing
`μ(h)` has `h⁰ = 3`, `h¹ = h² = 0` on fibres and is generated by its sections; restriction to
`E` is an isomorphism on sections because `H^i(S_t, h − a) = 0` for `i = 0, 1`; so the morphism
it defines identifies with a morphism from `S` to the projective bundle `ℙ` of the rank three
bundle `π_*ℋ`, where `ℋ` represents `H` locally, a bundle over `T` that depends only on
`(E, H)` because twisting `ℋ` by a line bundle from `T` does not change it, and that carries
`E` embedded by `H`. (iii) `S → ℙ` contracts exactly the `ℰ_i` and is the blow-up of the
sections `p_i ⊂ E ⊂ ℙ`. (iv) An automorphism of `ℙ` over an Artinian base that is the identity
on the embedded cubic `E` is the identity (`H⁰(T_{ℙ²}(−3)) = 0`), which gives uniqueness, and
uniqueness gives descent of the local constructions.

**Checks.**
- `r = 0` is the plane with a cubic, `(ℙ(π_*ℋ), E)`, classified by `H` alone; the theorem is
  stated for `r ≥ 1` and its proof covers this case.
- `r ≤ 8` and ampleness of `−K` are not used: for `r = 12` the fibres have `K² = −3` and the
  statement holds.
- Equality of the normal bundle classes `ℓ(a)` alone does not give an isomorphism: translating
  all `p_i` by a point `t` of order `9 − r` and `H` by `3t` keeps `ℓ(a)` (§10.3).
- Over `T = Spec k[ε]/(ε²)` two families with the same closed fibre and different first-order
  positions of `p_1` have different `ℓ(e_1)` and are not isomorphic.

*Needs:* §10.1; StableReduction §2.1 (cohomology and base change);
SchemeAndStackFoundations §4.11 (blow-ups along sections); Tau Ceti `TauCeti/AlgebraicGeometry/Blowup/BaseChange.lean`.

### 10.3 What the periods of degree zero determine

Assume `E → T` has a section `o`, and identify `E ≅ Pic⁰_{E/T}` by `z ↦ [𝒪_E(z − o)]`. Let
`n = 9 − r` and `ρ = ℓ|_{R_r}`. Prove: if two families have
the same `ρ`, there is a unique `t ∈ E(T)` with `ℓ′(h) − ℓ(h) = 3t` and `p′_i = p_i + t` for all
`i`, and a unique isomorphism `S ≅ S′` respecting the markings and inducing the translation by
`t` on `E`. The classes `ℓ(a)` of the normal bundle also agree if and only if `[n]t = 0`.
Requiring the identity on `E` forces `t = 0`.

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
  fibres torsors under `Hom(R_r, ℤ)`, and the pullback of the analytification of `𝒮` along it is
  a smooth projective analytic family whose period at `χ` is `α ↦ [χ(α̃)]`.

Route: for `r ≥ 3` the basis `α_0, α_1, …, α_{r−1}` of §9.2 gives
`p_{i+1} = p_i − ρ(α_i)` and `H = ρ(α_0) + p_1 + p_2 + p_3`; for `r = 1, 2` the bases
`h − 3e_1` and `e_1 − e_2, h − 3e_1`. By §9.3 the fibre over `ρ` has `−K` ample exactly when no
root has trivial period; the complement of `𝖳°` is a finite union of proper closed subgroups.

**Checks.**
- `r = 1`: `Δ_1 = ∅`, `𝖳° = 𝖳 = E`, all surfaces are the blow-up of `ℙ²` at one point, and the
  embedding of `E` varies with `H = 3o + ρ(h − 3e_1)`.
- `r = 2`: `𝖳° = {ρ(e_1 − e_2) ≠ o}`, the condition `p_1 ≠ p_2`.
- `r = 3`: the walls are `p_i = p_j` and `H = p_1 + p_2 + p_3` (collinear points), `8/2 = 4`
  subgroups.
- The fibres over the walls of `𝖳` are not in the family: there the plane construction gives a
  surface with a `(−2)`-curve, or has coinciding centres.

*Needs:* §9.2, §9.3, §10.2, §10.3; ComplexComparisonPartII Layer C0 (analytification) for the
last item.

### Examples

The universal cubic surface with a marked hyperplane section over an open subset of `E⁶`; the
family of degree four del Pezzo surfaces containing a fixed elliptic normal quartic.

### Dependencies

Layer 9; StableReduction §2.1; SchemeAndStackFoundations §2.6, §3.4, §3.7, §4.11; Tau Ceti Picard functors and
blow-ups; ComplexComparisonPartII Layer C0.

## Layer 11: periods of the logarithmic 2-form over the complex numbers

In this layer varieties are over `ℂ`, homology is singular homology with integer coefficients
of the analytic space, and complex manifolds carry their complex orientation.

### 11.1 The topology of the complement of a nodal curve

Let `X` be a smooth projective rational surface, `C ⊂ X` a nonempty reduced nodal curve (smooth
allowed) with components `C_1, …, C_c`, `U = X ∖ C`, `P = Pic(X) = H²(X)`, `B = ∑ ℤ[C_i]`,
`K = B^⊥`, `q_C : P → ℤ^c`, `x ↦ (x · C_i)_i`. Prove:

- `0 → H¹(C) → H_2(U) → K → 0` is exact, the first map being the *tube map* `t` (the circle
  bundle over a cycle in the smooth part of `C`) and the second the map to `H_2(X) = P`;
  `H_2(U)` is free, and `t(H¹(C))` is a primitive subgroup.
- `H_1(U) ≅ coker q_C`.
- `0 → P/B → H²(U) → H_1(C) → 0` is exact, the first map being the first Chern class of the
  restriction and `P/B = Pic(U)`; its image is the set of classes vanishing on all tubes.
- If `B` is primitive of rank `c` in `P`, then `H_1(U) = 0` and `H²(U) = Hom(H_2(U), ℤ)`.

Use Poincaré–Lefschetz duality `H_i(U) ≅ H^{4−i}(X,C)` and the long exact cohomology
sequence of `(X,C)`. The map `H²(X) → H²(C) ≅ ℤ^c` is the component-degree map.
For the cohomology of `U`, use the corresponding relative homology sequence and identify
`H_2(C) → H_2(X)` with the inclusion of the subgroup generated by the fundamental classes
of the components. Under duality the connecting map from `H¹(C)` is represented by tubes;
use the normalisation and small circles at the preimages of nodes to track their
orientations and the gluing relations. The same normalisation calculation gives freeness
of `H¹(C)` and `H_1(C)`; duality and the universal coefficient theorem identify the
annihilator of the tubes. The Picard identification comes from the divisor restriction
sequence for the complement on a smooth surface.

**Checks.**
- `X = ℙ²`, `C` a line: `U = ℂ²`, `K = 0`, `H¹(C) = 0`, `H_2(U) = 0`, `coker q_C = 0`.
- `C` a smooth cubic: `H¹(C) = ℤ²`, `K = 0`, `H_2(U) = ℤ²` (the two tubes), `H_1(U) = ℤ/3`.
- `C` the triangle: `U = (ℂ^×)²`, `H¹(C) = ℤ`, `K = 0`, `H_2(U) = ℤ` generated by the torus
  `|x| = |y| = ε`; `coker q_C = ℤ³/ℤ(1,1,1) = ℤ²` is `H_1(U)`.

*Needs:* AlgebraicTopology §6.4 (Poincaré–Lefschetz duality); ComplexComparisonPartII C6.0–C6.1;
NeronModelsAndSemistableAbelianVarietiesPartII §4.0 (`H^i(𝒪) = 0`, so `Pic(X) = H²(X)`).

### 11.2 The chain formula

Let `X` be a complex manifold of dimension two, `C ⊂ X` closed, `C°` the set of points near
which `C` is a smooth curve, `U = X ∖ C`, and `Ω` a holomorphic 2-form on `U` with at most a
simple pole along `C°`, with residue `ω`, a holomorphic 1-form on `C°`. Let
`𝖯(σ) = ∫_σ Ω` on `H_2(U)`. For a 1-cycle `γ` in `C°` let `τ(γ)` be the class of the circle
bundle of small radius over `γ`, oriented (circle, `γ`). A *divisor transverse to `C`* is a
combination `Z = ∑ m_j (φ_j)_*[A_j]` of compact Riemann surfaces mapped to `X`, meeting `C` only
in `C°`, transversally, in distinct points; `Z · C` is the resulting 0-cycle on `C°`. Prove:

- If `Z · C` has degree zero on every connected component of `C°` and `Γ` is a 1-chain in
  `C°` with `∂Γ = Z · C`, there is a class `Σ_{Z,Γ} ∈ H_2(U)` (remove small discs of the `A_j`
  around the intersection points and add the tube over `Γ`) with image `Z` in `H_2(X)` and
  `𝖯(Σ_{Z,Γ}) = −2πi ∫_Γ ω`.
- `τ(γ)` maps to zero in `H_2(X)` and `𝖯(τ(γ)) = 2πi ∫_γ ω`; and
  `Σ_{Z,Γ′} = Σ_{Z,Γ} + τ(Γ − Γ′)`.

No compactness, connectedness or rationality of `X` and no condition on the singular points of
`C` is used.

**Checks.**
- `X = ℂ²`, `C = {xy = 0}`, `Ω = dx/x ∧ dy/y`, and `γ` the unit circle on the branch
  `{x = 0, y ≠ 0}` with residue `dy/y`: `𝖯(τ(γ)) = (2πi)² = 2πi ∫_γ dy/y`.
- The two formulas are consistent: changing `Γ` by a cycle `γ` changes `−2πi ∫_Γ ω` by
  `−2πi ∫_γ ω = 𝖯(τ(−γ))`.
- For a cuspidal cubic the statement applies with `C°` the complement of the cusp.

*Needs:* DeRhamCohomologyAndDuality Layer 3 (integration of closed forms over chains, Stokes);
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
  `T = {|x| = |y| = ε}` at a node `D_i ∩ D_{i+1}` with `D_i = {y = 0}`, `D_{i+1} = {x = 0}`,
  oriented by `(arg x, arg y)`; `𝖯(T) = (2πi)² c_Ω`; and
  `exp(𝖯(σ)/(2πi c_Ω)) = φ(πσ)` for all `σ ∈ H_2(U)`, where `φ = λ ∘ restriction` is the
  period point of §7.3. Reversing the orientation replaces `c_Ω` by `−c_Ω`. No hypothesis
  `D · D_i = 0` and no anticanonicity is used.
- When `C` is anticanonical, `Ω` is the volume form of §2.1, unique up to a scalar, and
  `c_Ω = 1` (respectively a choice of `ω`) normalises it.

**Checks.**
- `(ℙ², triangle)`, `Ω = dx/x ∧ dy/y`: `K = 0`, `H_2(U) = ℤT`, `𝖯(T) = (2πi)²`, and
  `c_Ω = ±1` according to the orientation.
- Sign: for `Z = E_1 − E_2` on a blow-up at two points `p_1, p_2` of one component (§7.4),
  `Z · D = p_1 − p_2`, `Γ` a path from `p_2` to `p_1`, and
  `exp(−2πi ∫_Γ c_Ω dz/z / (2πi c_Ω)) = z(p_2)/z(p_1) = λ(𝒪_D(p_1 − p_2))`, the period point
  of `E_1 − E_2`.
- `ℙ²` with a smooth cubic: `K = 0` and the statement is `𝖯(H_2(U)) = 2πi Λ_E`.

*Needs:* §2.1, §6.1, §7.3, §9.3, §11.1, §11.2; ComplexComparisonPartII C5.5 (the analytic
logarithmic complex), C5.7.

### Examples

The complement of the triangle; the complement of a smooth cubic; a cubic surface minus a
hyperplane section, with `H_2(U) ≅ ℤ⁸` and the root lattice `E_6` as `K`.

### Dependencies

Layers 1, 2, 6, 7 and 9; AlgebraicTopology §6.4; DeRhamCohomologyAndDuality Layer 3;
ComplexComparisonPartII C5.5, C5.7, C6.0–C6.1.

## Downstream consumers

- Roadmaps on mirror symmetry for log Calabi–Yau surfaces use Layers 6 to 8: cycle pairs,
  corner and interior blow-ups, the Euler characteristic of the interior, toric models, the tropicalisation with its
  integral affine structure, `D^⊥`, the period point with the conventions fixed above, the
  families of §7.5 and §8.5 and the specialisation to an elliptic pencil.
- Roadmaps on `q`-difference equations attached to toric surfaces use §7.2, §7.4 and §8.1 (the
  identification `D^⊥ ≅ ker V` and the product formula `∏ (−1/t_i)^{x_i}`), §8.4, and
  Layers 9 and 10 (marked del Pezzo pairs with an elliptic boundary and their reconstruction
  from the full restriction).
- ClusterAlgebras and ScatteringDiagrams are unchanged; §4.4 and §4.5 give the birational
  description of the cluster varieties whose tori ClusterAlgebras §3.3 glues.

## Scope and ownership

This roadmap owns: logarithmic forms along a normal crossing divisor that need not be strict,
their weight filtration and residues along the normalisation, and the independence of global
logarithmic forms of the compactification (Layer 1); log Calabi–Yau pairs and varieties, the
definition of the discrepancy by valuations over an arbitrary field, the blow-up formula,
Zariski's lemma, the log canonical places and centres of normal crossing pairs, divisorial log
terminal pairs, crepant birational maps (Layer 2); the complex of branches, the dual complex
and cone complex of a normal crossing divisor, monomial valuations, tropicalisation and its
independence, maximal boundary, positivity (Layer 3); non-toric blow-ups, toric pairs as log
Calabi–Yau pairs, toric models, the residue criterion and the birational description of
cluster varieties (Layer 4); the contraction of exceptional curves of the first kind over a
noetherian base, the classification of minimal rational surfaces, and the boundary of a log
Calabi–Yau surface (Layer 5); cycle pairs and everything stated about them in Layers 6 to 8;
elliptic pairs, plane markings, the wall theorem, the dichotomy of §9.4, the determinant
period, the rank and degree kernel, and restriction to nef and big divisors (Layer 9);
families of plane-marked pairs (Layer 10); and the comparison of periods of Layer 11.

It does not own, and imports by name and section:

- strict normal crossings divisors, `IsNormalCrossings`, `nc_to_snc`
  (SchemeAndStackFoundations §4.17); modifications and blow-ups (§4.11); regular schemes and
  Serre's criterion (§4.13); the dualising sheaf (§2.20); Picard groups and Picard stacks
  (§3.4, §3.7); `K_0` (§5.7); the surface pairing (§5.9); adjunction, Riemann–Roch, Noether's
  formula, the Hodge index theorem and Nakai–Moishezon (§5.10); deformation functors
  (§4.3–§4.6);
- the logarithmic de Rham complex of a prelog ring and of a strict normal crossing pair
  (CrystallineCohomology CR.5.1; ComplexComparisonPartII C5.5, C5.7), which §1.2 extends to
  non-strict crossings and compares with; the twisted canonical line `logCanonical` over `ℂ`
  for strict crossings (LogPluricanonicalForms §1.2);
- discrepancies, klt and lc pairs and the non-klt locus over a field of characteristic zero,
  with multiplier ideals and Nadel vanishing (MultiplierIdealsOfPairsAndPointSeparation
  §9.10a–§9.10c); §2.2 states the definition without the hypothesis on the characteristic and
  proves agreement; Kawamata–Viehweg vanishing (AlgebraicModuliForArithmeticGeometry §9.10);
- embedded resolution and strict normal crossing compactifications in characteristic zero
  (ResolutionOfSingularitiesCharacteristicZero §5.2, §6.2), which give the existence of the
  compactifications that the statements of Layers 1 to 3 compare, and enter no proof here
  except §9.7;
- fans and algebraic toric varieties (Tau Ceti `TauCeti/Geometry/Toric/Algebraic/`), invariant
  divisors (AnalyticToricGeometryPartII §0.1); the analytic theory is AnalyticToricGeometry;
- lattice seeds, torus mutation and the gluing of cluster varieties (ClusterAlgebras
  §3.1–§3.4);
- the common resolution of a birational map of surfaces by point blow-ups, the Picard lattice
  and coherent cohomology of blow-ups of rational surfaces, rational elliptic surfaces, and
  the Castelnuovo–Zariski criterion (NeronModelsAndSemistableAbelianVarietiesPartII §4.0,
  §4.4–§4.10, §6.1);
- integral lattices (IntegralLattices), root lattices and Coxeter groups (RootSystems).

Castelnuovo's contraction theorem is stated over `ℂ` in HilbertModularSurfaces §5.1 for its own
use; §5.1 above states it over a noetherian base, and the statement over `ℂ` is its special
case. The pairs of PainleveEquations §5.1 (an anticanonical divisor of additive type with
`Y · Y_i = 0`) are a different class from the pairs of Layers 8 and 9.

Excluded: log structures in general (fine saturated monoids, log smoothness, log curves); the
mixed Hodge structure of the interior and the closedness of global logarithmic forms
(Deligne, Corollaire (3.2.14)); klt and plt pairs and the minimal model programme; the
homotopy type of dual complexes beyond §3.4; weak factorisation; scattering diagrams, theta
functions and mirror families; the realisation of the group of §8.3 as a monodromy group
(Gross–Hacking–Keel, Moduli, Theorem 5.15) and the invariance of roots under parallel
transport in analytic families; the classification of families of plane-marked pairs over a
general complex analytic space (which needs direct images in proper flat analytic families;
§10.4 states the pullback of the analytified algebraic family, which is what the consumers
use); and the analytic comparison between a cycle pair and an elliptic pair with the same
complement. No computational algorithm is planned.

## Exact supplier contracts

### From Mathlib

- `AlgebraicGeometry.Scheme`, `Scheme.IdealSheafData`, `IsProper`, `Smooth`: schemes, closed
  subschemes and the geometric hypotheses of every statement.
- `KaehlerDifferential`: differentials on affine charts (§1.2).
- `Valuation`: valuations of function fields (§2.2, §3.2).

### From Tau Ceti

- `FiniteLocallyFreeSheaf.relativeDifferentials`: the sheaf of differentials of a smooth
  scheme, finite locally free (§1.2).
- `Scheme.IdealSheafData.blowupToBase`,
  `Scheme.IdealSheafData.isEffectiveCartier_comap_blowupToBase`, and the files of
  `TauCeti/AlgebraicGeometry/Blowup/` (exceptional divisor, strict transform, base change, the
  blow-up of a node): blow-ups in Layers 2 to 7 and 10.
- `TauCeti.AlgebraicGeometry.IsModification`: proper birational morphisms (§2.2).
- `TauCeti.AlgebraicGeometry.LineBundleClass`,
  `TauCeti.AlgebraicGeometry.LineBundleClass.intersectionNumber`: line bundle classes and the
  degree of a class on a curve, on which SchemeAndStackFoundations §5.9 is built.
- `TauCeti.AlgebraicGeometry.relativePicardPresheaf` and
  `TauCeti/AlgebraicGeometry/PicardFunctor/`: the relative Picard presheaf and its fppf
  sheafification (Layer 10).
- `TauCeti.SmoothPair.AlgebraicChart`: the étale coordinate presentation of a strict normal
  crossings divisor, through LogPluricanonicalForms §1.1.
- `TauCeti.Toric.Fan`, `TauCeti.Toric.Fan.algebraicRealization` and
  `TauCeti/Geometry/Toric/Algebraic/`: fans, their toric schemes, the dense torus and the
  orbit–cone correspondence (§4.2, Layer 7).
- `TauCeti/RingTheory/Node/`: nodes, their branches and their blow-up (§6.1, §6.2).
- `TauCeti.IntegralLattice`, `TauCeti.IntegralLattice.IsUnimodular`: lattices (Layers 7 to 9).

### From [Scheme and stack foundations][schemes]

§2.6 (coherent cohomology); §2.20 (dualising sheaf, Serre duality); §3.4 and §3.7 (Picard groups and stacks); §4.3–§4.6 (deformation functors);
§4.11 (blow-ups, modifications, strict transforms; a projective birational morphism is a
blow-up); §4.9 (formal functions); §4.13 (regular schemes and Serre's criterion); §4.17
(`IsStrictNormalCrossings`, `IsNormalCrossings`, `nc_to_snc` as a composite of blow-ups of
smooth strata); §5.7 and §5.8 (`K_0`, Riemann–Roch); §5.9 (`Chow.intersectionNumber`); §5.10
(`adjunction`, `surface_riemann_roch`, `hodge_index`, `nakai_moishezon`, numerical
equivalence).

For §5.3, item 4, use the Enriques ruledness theorem as specified in the supplier contract of
[K3 surfaces][k3]. A smooth projective surface `S` over an algebraically closed field with
`h⁰(S, ω_S^{⊗n}) = 0` for every `n > 0` is birational to `C × ℙ¹` for a smooth projective
curve `C`, with `h¹(S, 𝒪_S) = g(C)`.

### From [Stable reduction][stable-reduction] and [étale cohomology foundations][etale]

StableReduction §2.1 supplies flat coherent cohomology and base change in Layer 10.
EtaleCohomologyFoundations supplies compact-support localisation (§F.2.5), finiteness (§F.3),
and Euler characteristics (§F.6) for the calculation in §6.2.

### From [Log pluricanonical forms][log-forms]

§1.1 (strict normal crossings and smooth-pair charts) and §1.2 (`logCanonical` and its
identification with top logarithmic forms, over `ℂ`, strict crossings): compared with in §1.2.

### From [Crystalline cohomology][crystalline]

CR.5.1: logarithmic differentials and residues of a prelog ring; compared with in §1.2.

### From [Complex comparison, part II][complex-comparison]

Layer C0 (analytification); C5.5 and C5.7 (the logarithmic complex of a strict normal crossing
pair and its analytic form; residues on curves); C6.0–C6.1 (the topology of complex algebraic
varieties): §1.2, §10.4, Layer 11.

### From [Multiplier ideals of pairs and point separation][multiplier-ideals]

§9.10a: discrepancies and lc pairs over a field of characteristic zero, their independence of
the model and their invariance under étale morphisms; §2.2 and §2.3 agree with it there.

### From [Algebraic moduli for arithmetic geometry][algebraic-moduli]

§9.10: `algebraicAdjointVanishing`, Kawamata–Viehweg vanishing for a nef and big rational
divisor with strict normal crossing fractional part on a smooth projective variety of
characteristic zero (§9.7).

### From [Resolution of singularities in characteristic zero][resolution]

§5.2 (embedded resolution, §9.7) and §6.2 (strict normal crossing compactifications, for the
existence of the objects of Layers 1 to 3 in characteristic zero).

### From [Analytic toric geometry, part II][toric-geometry]

§0.1: invariant divisors of a toric variety over a field and the divisor of a character
(§4.2, §7.1).

### From [Cluster algebras][clusters]

§3.3: the mutation `μ_k^* z^m = z^m (1 + z^{p₁^*(e_k)})^{−⟨d_k e_k, m⟩}` of the torus
`Spec k[M°]` over a field `k` (§4.5).

### From [Néron models and semistable abelian varieties, part II][neron]

§4.0 (common resolution by point blow-ups and factorisation of birational morphisms; the
Picard group, intersection form and canonical class of a point blow-up; `H^i(𝒪) = 0` for
rational surfaces); §4.4–§4.5 (the canonical class and Picard lattice of a rational elliptic
surface; rank and unimodularity); §2.3, §2.5 and §4.10 (fibre types and Weierstrass equations);
§6.1 (the Castelnuovo–Zariski criterion over an algebraically closed field of any
characteristic).

### From [Root systems][roots]

§§1.1–1.3 (the geometric representation of a Coxeter system and the sign theorem) and §3.1,
§3.3 (finite types, root lattices of types `A`, `D`, `E`): §7.6, §8.4, §9.2.

### From [Integral lattices][lattices]

Lattices, discriminant groups, unimodular and even lattices.

### From [Algebraic topology][topology] and [de Rham cohomology and duality][de-rham]

AlgebraicTopology §6.4 (Poincaré–Lefschetz duality) and DeRhamCohomologyAndDuality Layer 3
(integration of closed forms over chains): Layer 11.

## References

- P. Deligne, *Théorie de Hodge II*, Publ. Math. IHÉS 40 (1971): (3.1.2), Proposition (3.1.3),
  (3.1.5), Théorème (3.2.5), Corollaires (3.2.13), (3.2.14).
- M. Demazure, *Surfaces de Del Pezzo II, III*, Séminaire sur les singularités des surfaces
  1976–1977 (Lecture Notes in Math. 777): II, Théorèmes 1 and 2, Proposition 4; III,
  Définition 1, Théorème 1.
- T. de Fernex, J. Kollár, C. Xu, [*The dual complex of singularities*](https://arxiv.org/abs/1212.1675):
  Paragraphs 6 and 9, Definition 8, Remark 10, Proposition 11.
- R. Friedman, [*On the geometry of anticanonical pairs*](https://arxiv.org/abs/1502.02560v2): Definition 1.1,
  Lemmas 1.2, 1.5, 1.6, 2.2, 2.7, 2.12, Theorem 2.4, Remark 2.5, Lemma 3.2, Corollary 3.3,
  Proposition 3.12, Theorems 3.16, 3.17, Lemmas 4.5, 4.7, Corollary 4.6.
- M. Gross, P. Hacking, S. Keel, [*Mirror symmetry for log Calabi–Yau surfaces I*](https://arxiv.org/abs/1106.4977),
  Publ. Math. IHÉS 122 (2015): Definitions 1.1, 1.2, Proposition 1.3, §1.2, Lemmas 1.6,
  1.8, Example 1.7.
- M. Gross, P. Hacking, S. Keel, [*Moduli of surfaces with an anti-canonical cycle*](https://arxiv.org/abs/1211.6367),
  Compositio Math. 151 (2015): Definitions 1.2, 1.4–1.7, 2.3, Lemmas 1.3, 2.1, 2.13–2.15,
  3.3, Propositions 2.6, 2.9, 3.4, 4.1, Corollary 2.10, Theorems 1.8, 3.2, Construction 5.7,
  Lemma 5.10, Remark 1.10.
- P. Hacking, S. Keel, *Mirror symmetry and cluster algebras*, Proc. ICM 2018, Vol. 2: footnote
  1, Definitions 2-1, 2-3, 2-4, 2-7, 3-1, 3-8, Remark 2-2, Examples 2-5, 2-6, 2-9, 3-3, 3-9,
  3-10, Proposition 2-10, Lemma 3-4, §3.1–§3.4, equation (3-7).
- J. Kollár, S. Mori, *Birational geometry of algebraic varieties* (1998): Definitions 2.25,
  2.34, 2.37, Lemmas 2.29, 2.45.
- J. Kollár, C. Xu, *The dual complex of Calabi–Yau pairs*, Invent. Math. 205 (2016),
  arXiv:1503.08320: Definition 9.
- C. Liedtke, *Algebraic surfaces in positive characteristic*, arXiv:0912.4291v4: Theorems
  4.2, 4.4, 4.5, 4.6.
- E. Looijenga, *Rational surfaces with an anti-canonical cycle*, Ann. of Math. 114 (1981):
  Chapter I, Proposition (5.2), Theorem (5.3).
- E. Looijenga, appendix to I. Naruki, *Cross ratio variety as a moduli space of cubic
  surfaces*, Proc. London Math. Soc. 45 (1982).
- J.-Y. Mérindol, *Les singularités simples elliptiques, leurs déformations, les surfaces de
  del Pezzo et les transformations quadratiques*, Ann. Sci. ÉNS 15 (1982): Proposition 1.7,
  §2.1–§2.3, §4.6.
- The Stacks Project, *Resolution of surfaces*, [Theorem 54.14.5][stacks-resolution] and
  [Lemma 54.16.9][stacks-contraction].
- H. Sakai, *Rational surfaces associated with affine root systems and geometry of the Painlevé
  equations*, Comm. Math. Phys. 220 (2001), 165–229. [Publisher][sakai]
- Y. Mizuno, [*q-Painlevé equations on cluster Poisson varieties via toric geometry*][mizuno],
  Selecta Math. (N.S.) 30 (2024), article 19, Proposition 3.8, Theorems 3.31–3.32 and Appendix A.
- K. Kajiwara, M. Noumi, Y. Yamada, *Geometric aspects of Painlevé equations*, J. Phys. A 50
  (2017), 073001, §3.4 and §8.1. [arXiv][kny]

[schemes]: ../SchemeAndStackFoundations/README.md
[k3]: ../K3Surfaces/README.md
[stable-reduction]: ../StableReduction/README.md
[etale]: ../EtaleCohomologyFoundations/README.md
[log-forms]: ../LogPluricanonicalForms/README.md
[crystalline]: ../CrystallineCohomology/README.md
[complex-comparison]: ../ComplexComparisonPartII/README.md
[multiplier-ideals]: ../RiemannHypothesisForDirichletLFunctions/MultiplierIdealsOfPairsAndPointSeparation/README.md
[algebraic-moduli]: ../AlgebraicModuliForArithmeticGeometry/README.md
[resolution]: ../ResolutionOfSingularitiesCharacteristicZero/README.md
[toric-geometry]: ../AnalyticToricGeometryPartII/README.md
[clusters]: ../ClusterAlgebras/README.md
[neron]: ../NeronModelsAndSemistableAbelianVarietiesPartII/README.md
[roots]: ../RepresentationTheory/RootSystems/README.md
[lattices]: ../IntegralLattices/README.md
[topology]: ../AlgebraicTopology/README.md
[de-rham]: ../DeRhamCohomologyAndDuality/README.md
[stacks-resolution]: https://stacks.math.columbia.edu/tag/0BGJ
[stacks-contraction]: https://stacks.math.columbia.edu/tag/0C2N
[sakai]: https://doi.org/10.1007/s002200100446
[kny]: https://arxiv.org/abs/1509.08186
[mizuno]: https://doi.org/10.1007/s00029-023-00906-2
