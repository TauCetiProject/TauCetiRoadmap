# Roadmap: Poisson geometry on singular spaces

**Summary.** Many spaces that carry a Poisson bracket are not manifolds: the quotient of a
symplectic manifold by a proper Hamiltonian action at a singular value of the momentum map, the
orbit space of a non-free action, the half-plane `{u ≥ 0}` with `{v, u} = u`. This roadmap
treats them as *differential spaces in the sense of Sikorski*: a topological space `S` with an
algebra `C∞(S)` of real functions that is closed under composition with smooth functions of
finitely many variables, is local, and whose initial topology is the topology of `S`. A *Poisson
differential space* is one whose algebra carries a Lie bracket acting by derivations. Everything
is phrased through the function algebra: tangent and cotangent spaces are the Zariski spaces
`T*_x S = 𝔪_x / 𝔪_x²` and their duals, vector fields are derivations that have flows, and the
leaves are the orbits of the Hamiltonian vector fields.

The headline theorems are these.

- *Symplectic leaves.* Let `S` be a locally closed subcartesian Poisson differential space whose
  Hamiltonian derivations are vector fields. Then `S` is the disjoint union of its leaves; each
  leaf is a connected immersed submanifold of `S`, in a topology that may be finer than the
  subspace topology, its tangent space at `y` is `π♯(T*_y S)`, it carries a unique symplectic form
  for which its inclusion is Poisson, and every connected immersed integral manifold of `π♯(T*S)`
  is an open subset of a leaf. (Śniatycki, Theorem 3.4.5, for the orbits.)
- *Invariant theory.* For a compact Lie group `K` acting linearly on `V`, the invariant
  polynomials are finitely generated (Hilbert); a Hilbert map `σ : V → ℝᵏ` embeds `V/K` as a
  closed semialgebraic set; and every smooth invariant function is `F ∘ σ` with `F` smooth
  (Schwarz). Consequently the orbit space of a proper action is a locally closed subcartesian
  space, locally diffeomorphic to semialgebraic sets.
- *Singular reduction is Poisson reduction.* For a proper Hamiltonian action of `G` on a
  symplectic manifold `M` with equivariant momentum map `μ`, the reduced space `M₀ = μ⁻¹(0)/G` with
  `C∞(M₀) = C∞(M)^G / I^G`, where `I` is the ideal of functions vanishing on `μ⁻¹(0)`, is a
  locally closed subcartesian Poisson differential space (Arms–Cushman–Gotay). Its leaves are
  exactly the connected components of the orbit-type pieces (Sjamaar–Lerman), and its Casimirs
  are locally constant.

The roadmap builds on [SymplecticGeometry/HamiltonianReduction](../SymplecticGeometry/HamiltonianReduction/README.md),
whose §R3.2 constructs the strata of singular reduced spaces with their descended forms, their
frontier condition and their Poisson compatibility; this roadmap builds the Sikorski function
algebra and its bracket, compares them with those strata and identifies the leaves, and does not
rebuild the strata. It builds on
[LieGroupoidsPoisson](../LieGroupoidsPoisson/README.md), whose §G4.5 gives the leaves of a smooth
Poisson manifold, with which the leaves here agree. It uses
[SmoothBundlesConnections](../SmoothBundlesConnections/README.md) §B1.4 for slices of proper
actions and [Orbifolds](../Orbifolds/README.md) §§1.4, 2.6 to compare quotients with finite stabilizers. Tau Ceti's Tarski–Seidenberg theorem over `ℝ` and
its Haar averaging supply the semialgebraic and invariant-theoretic inputs.

Layer 1 builds differential spaces: constructions, subcartesian spaces, bump functions and
extension, Zariski tangent spaces, integral curves, vector fields and their orbits. Layer 2 builds
Poisson differential spaces, proves that Hamiltonian flows preserve the bracket, and constructs the
leaves. Layer 3 proves Hilbert's and Schwarz's theorems and makes the orbit space of a proper action
a locally closed subcartesian space with its orbit-type stratification. Layer 4 is singular
symplectic reduction as a Poisson differential space, with leaves equal to strata.

## Conventions

1. **Differential spaces.** A *differential structure* on a topological space `S` is a set
   `C∞(S)` of functions `S → ℝ` such that (i) the sets `f⁻¹(I)`, `f ∈ C∞(S)`, `I` an open
   interval, form a subbasis of the topology of `S`; (ii) `F ∘ (f₁, …, fₙ) ∈ C∞(S)` whenever
   `fᵢ ∈ C∞(S)` and `F ∈ C∞(ℝⁿ)`; (iii) a function that agrees near every point with some
   element of `C∞(S)` belongs to `C∞(S)` (Śniatycki, Definition 2.1.1, p. 15). The Lean carrier
   is a class `TauCeti.SikorskiSpace S` over `[TopologicalSpace S]` with the set `smooth` and the
   three laws, (i) stated as equality of the topology with the infimum of the topologies induced
   by the elements of `smooth`. Its smooth functions form a subalgebra
   `TauCeti.SikorskiSpace.smoothAlgebra S : Subalgebra ℝ (S → ℝ)`, written `C∞(S)`. A map
   `φ : S → R` is *smooth* when `f ∘ φ ∈ C∞(S)` for all `f ∈ C∞(R)`
   (`TauCeti.SikorskiSpace.Smooth`); smooth maps are continuous. A *diffeomorphism* is a smooth
   bijection with smooth inverse.
2. **Subcartesian and locally closed.** A differential space is *subcartesian* when it is
   Hausdorff and every point has an open neighbourhood diffeomorphic to a differential subspace
   of some `ℝⁿ` (Śniatycki, Definition 2.1.12, p. 21). It is *locally closed subcartesian* when
   these subsets can be chosen locally closed (Mathlib `IsLocallyClosed`) (Śniatycki, Definition
   3.2.4, p. 34). Throughout, subcartesian spaces are second countable (Śniatycki, Assumption
   2.2.6, p. 24). Śniatycki asserts on p. 24 that subcartesian spaces are locally compact; this
   is false (`ℚ ⊂ ℝ`), so every statement here that uses local compactness assumes local
   closedness, which implies it.
3. **Zariski spaces.** For `x ∈ S` let `𝔪_x ⊂ C∞(S)` be the ideal of functions vanishing at `x`.
   The *Zariski cotangent space* is `T*_x S = 𝔪_x / 𝔪_x²`, Mathlib's `Ideal.Cotangent 𝔪_x` as an
   `ℝ`-vector space, and `df_x` is the class of `f − f(x)`. The *Zariski tangent space* `T_x S` is
   the space of derivations at `x`, `ℝ`-linear `v : C∞(S) → ℝ` with
   `v(fg) = f(x) v(g) + g(x) v(f)`; §1.3 identifies it with `Module.Dual ℝ (T*_x S)`. For `S` an
   open subset of `ℝⁿ` or a manifold both are the usual spaces.
4. **Derivations and vector fields.** A derivation of `S` is a Mathlib
   `Derivation ℝ C∞(S) C∞(S)`. A *vector field* is a derivation whose maximal integral curves
   assemble into a local flow by local diffeomorphisms (Śniatycki, Definition 3.2.2, p. 34). On a
   locally closed subcartesian space this holds exactly when every maximal integral curve has
   an open domain (§1.4).
5. **Signs.** Tau Ceti's conventions are used throughout: on a symplectic manifold
   `ι_{X_f} ω = df` and `{f, g} = ω(X_f, X_g) = df(X_g)`, so `X_g = {·, g}`
   (`TauCeti.SmoothTwoForm.poissonBracket`, `TauCeti.SmoothTwoForm.hamiltonianVectorField`). On
   a Poisson differential space the *Hamiltonian derivation* of `f` is `X_f = {·, f}`; the
   bivector at `x` is `π_x(df_x, dg_x) = {f, g}(x)`, and `π♯ : T*_x S → T_x S` is defined by
   `β(π♯ α) = π_x(α, β)`, so `π♯ df_x = −X_f(x)`. A leaf form satisfies
   `ω_L(π♯α, π♯β) = π(α, β)`, equivalently `ω_L(X_f, X_g) = {f, g}`. These agree with
   LieGroupoidsPoisson's Conventions and §G4.1. The Lie–Poisson bracket on `𝔤*` is the positive
   one, `{ℓ_ξ, ℓ_η} = ℓ_[ξ,η]` (LieGroupoidsPoisson §G4.6A). Momentum maps, fundamental vector
   fields and actions follow HamiltonianReduction's Conventions. Śniatycki uses
   `X_f ⌟ ω = −df`; when his formulas are cited, his `X_f` is `−X_f` here and his symplectic forms
   on leaves are `−ω_L`.
6. **Actions.** `G` is a Lie group acting smoothly and properly (Mathlib `ProperSMul`) on a
   Hausdorff, second-countable manifold; `G` need not be connected. `K` denotes a compact group.
   `M_(H)` is the set of points whose stabilizer is conjugate to `H`, `M_H` the set whose
   stabilizer is `H`. An *orbit-type piece* of a reduced space is the image of
   `μ⁻¹(0) ∩ M_(H)`; it is a manifold whose components may have different dimensions
   (Sjamaar–Lerman, Remark 1.3, p. 378, and Remark 2.6, p. 387). A *stratum* is a connected
   component of a piece.
7. **Hilbert maps.** For a compact `K` acting linearly on a finite-dimensional real `V`, a
   *Hilbert basis* is a finite set of homogeneous generators `σ₁, …, σₖ` of the invariant
   polynomials `ℝ[V]^K` and the *Hilbert map* is `σ = (σ₁, …, σₖ) : V → ℝᵏ`. Nothing requires
   the basis to be minimal unless a statement says so.
8. **Names.** New declarations live in namespace `TauCeti`; names given below are suggestions,
   and `Suggested.lean` states the headline theorems that are statable at the pins. The term is
   *momentum map*, in prose and in the names of new declarations (`momentumMap`,
   `IsMomentumMap`); Tau Ceti's existing declarations such as
   `TauCeti.SmoothTwoForm.IsEquivariantMomentMap` are cited under their own names.

## Layer 1: Differential spaces

### 1.1 Differential structures, smooth maps and constructions

Define `TauCeti.SikorskiSpace` (Conventions 1) and its smooth maps, and build the basic theory.

- *Generated structures.* For any set `F` of real functions on a set `S`, there is a smallest
  differential structure containing `F`: the topology is the initial topology of `F`, and
  `C∞(S)` consists of the functions that near every point equal `G ∘ (f₁, …, fₙ)` with
  `fᵢ ∈ F` and `G` smooth (Śniatycki, Theorem 2.1.7, p. 17).
- *Subspaces.* A subset `T ⊆ S` with the subspace topology carries the structure generated by
  the restrictions of `C∞(S)`; its smooth functions are those that locally are restrictions, and
  the inclusion is smooth (Śniatycki, Proposition 2.1.8, p. 18).
- *Products.* `S × R` carries the structure generated by `f ∘ pr₁` and `g ∘ pr₂`; its topology
  is the product topology and the projections are smooth (Śniatycki, Proposition 2.1.9, p. 19).
- *Quotients.* For a surjection `ρ : S → R`, the functions `f` with `f ∘ ρ ∈ C∞(S)` form a
  differential structure on `R` for its own initial topology, which is coarser than the quotient
  topology and equals it under the criterion of Śniatycki, Proposition 2.1.11, p. 20 (Theorem
  2.1.10, p. 20).
- *Manifolds.* A finite-dimensional Hausdorff smooth manifold (Mathlib `IsManifold`) with its
  `ContMDiff` real functions is a differential space, and a map between two such manifolds is
  smooth in the sense of Conventions 1 exactly when it is `ContMDiff` of class `∞`. The space
  `ℝⁿ` with `ContDiff ℝ ∞` functions is the case `M = ℝⁿ`.
- API: smooth maps compose; smooth maps are continuous; `C∞(S)` is closed under composition
  with smooth functions of finitely many variables, hence is an `ℝ`-subalgebra; restrictions to
  open subsets and the universal properties of subspace, product and quotient.

*Needs:* Mathlib `ContDiff`, `ContMDiff`, `IsManifold`, `TopologicalSpace.induced`,
`TopologicalSpace.coinduced`, `Subalgebra`.

**Checks.**
- The structure on `ℝ` generated by `x³` has the standard topology but is not the standard
  structure: the identity from standard `ℝ` to it is smooth, and its inverse is not, because `x`
  is not `G(x³)` near `0` for any smooth `G`.
- On a manifold the generated structure of the coordinate functions of one chart, restricted to
  the chart domain, is the manifold structure there.

### 1.2 Subcartesian spaces, bump functions and extension

Define subcartesian and locally closed subcartesian spaces (Conventions 2) and prove:

- a subset of `ℝⁿ` with the subspace structure is subcartesian; it is locally closed
  subcartesian exactly when it is a locally closed subset; open subsets, products and
  differential subspaces of subcartesian spaces are subcartesian;
- a locally closed subcartesian space is locally compact;
- *bump functions*: for `x` in an open `U ⊆ S` of a subcartesian `S` there is `f ∈ C∞(S)` with
  support in `U` and `f = 1` near `x` (Śniatycki, Lemma 2.2.1, p. 21);
- *partitions of unity* subordinate to any open cover of a locally closed subcartesian space
  (Śniatycki, Theorem 2.2.4, p. 23, with local closedness in place of the false local-compactness
  claim of p. 24);
- *extension from closed sets*: if `S` is locally closed subcartesian and `C ⊆ S` is closed,
  every smooth function on the differential subspace `C` is the restriction of an element of
  `C∞(S)`, so `C∞(C) = C∞(S)/N(C)` with `N(C)` the ideal of functions vanishing on `C`
  (Śniatycki, Corollary 2.2.5, p. 24).

*Needs:* §1.1; Mathlib `IsLocallyClosed`, `exists_contDiff_tsupport_subset`,
`exists_contDiff_support_eq_eq_one_iff`, `SmoothPartitionOfUnity`.

**Checks.**
- `ℚ ⊂ ℝ` is subcartesian and not locally compact.
- On the closed half-line `[0, ∞) ⊂ ℝ` the smooth functions are the restrictions of smooth
  functions on `ℝ`; `√x` is continuous and not smooth.

### 1.3 Derivations and Zariski tangent spaces

Prove:

- the map sending a derivation at `x` to its restriction to `𝔪_x` is a linear isomorphism
  `T_x S ≃ Module.Dual ℝ (T*_x S)`, for every differential space (derivations at `x` kill `𝔪_x²`
  and the constants, and `v(f) = ℓ(df_x)` defines one from a functional `ℓ`);
- the chain rule `D(F ∘ (f₁, …, fₙ)) = Σᵢ (∂ᵢF ∘ f) D(fᵢ)` for derivations `D` of `C∞(S)` and for
  derivations at a point, from Hadamard's lemma for `F` and the locality of derivations
  (Śniatycki, Lemma 3.1.4, p. 26);
- restriction of derivations to open subsets and their local extension (Śniatycki, Proposition
  3.1.5, p. 27);
- for a differential subspace `S ⊆ ℝⁿ`, every derivation of `C∞(S)` extends near each point to a
  smooth vector field on an open subset of `ℝⁿ` (Śniatycki, Theorem 3.1.6, p. 28); for `S`
  locally closed, `T_x S` is the space of `v ∈ T_x ℝⁿ` with `v(h) = 0` for every `h` vanishing on
  `S` near `x` (Śniatycki, Propositions 3.1.7–3.1.8, pp. 29–30), and a vector field on `ℝⁿ` that
  preserves the functions vanishing on `S` restricts to a derivation of `C∞(S)` (Corollary 3.1.9,
  p. 30);
- for subcartesian `S`, `T_x S` is finite-dimensional, its dimension is the smallest `n` such
  that a neighbourhood of `x` is diffeomorphic to a subset of `ℝⁿ` (Śniatycki, Definition 3.3.9
  and Theorem 3.3.10, p. 41), and `dim T*_x S = dim T_x S`.

Name the spaces `TauCeti.SikorskiSpace.cotangentSpace x` and `TauCeti.SikorskiSpace.tangentSpace x`.

*Needs:* §1.1, §1.2; Mathlib `Derivation`, `Ideal.Cotangent`, `Module.Dual`, `Module.finrank`;
Tau Ceti `hadamardFactor`, `ContDiff.sub_eq_hadamardFactor_apply`, `ContDiff.contDiff_hadamardFactor`.

**Checks.**
- `dim T*_x ℝⁿ = n` at every point.
- The cross `{xy = 0} ⊂ ℝ²` has `T_0 = ℝ²` and `T_x` one-dimensional elsewhere (Śniatycki,
  Example 3.1.10, p. 30).
- The cusp `{y² = x³}` has `T_0 = ℝ²`: a smooth `h` vanishing on `(t², t³)` has `h_x(0) = h_y(0) = 0`
  by the coefficients of `t²` and `t³`.
- The cone `{uw = v², u ≥ 0, w ≥ 0} ⊂ ℝ³` has `T_0 = ℝ³`, because it contains rays from `0` in
  the three independent directions `(1, 0, 0)`, `(0, 0, 1)` and `(1, 1, 1)`, along which every
  `h` vanishing on the cone has zero derivative at `0`.

### 1.4 Integral curves and vector fields

Define integral curves of a derivation `X` of a subcartesian space: continuous curves `c` on an
interval with `d/dt f(c(t)) = (Xf)(c(t))` for all `f ∈ C∞(S)`. Prove:

- through every point there is a unique maximal integral curve; its domain is an interval
  containing `0`, which need not be open and may be `{0}` (Śniatycki, Theorem 3.2.1, p. 32);
- define vector fields (Conventions 4; Śniatycki, Definition 3.2.2, p. 34) and their local flows
  `exp(tX)`, which are local diffeomorphisms;
- on a locally closed subcartesian space, a derivation is a vector field exactly when every
  maximal integral curve has an open domain (Śniatycki, Proposition 3.2.6, p. 35), and the local
  closedness cannot be dropped (Śniatycki, Example 3.2.7, p. 37);
- on a manifold every derivation of `C∞` is a vector field, with the flow of Mathlib's integral
  curves.

*Needs:* §1.3; Mathlib `IsPicardLindelof`, `ODE_solution_unique`, `IsMIntegralCurve`.

**Checks.**
- `d/dx` on `[0, ∞)` is a derivation and not a vector field: its maximal integral curve through
  `0` has domain `[0, ∞)` (Śniatycki, Example 3.2.3, p. 34). `x d/dx` is a vector field with
  flow `x ↦ eᵗx`.
- `x∂_x` and `y∂_y` restrict to vector fields on the cross `{xy = 0}`; `∂_x` does not restrict
  to a derivation, since it does not preserve the ideal generated by `xy`.

### 1.5 Orbits of families of vector fields and regular points

For a family `𝓕` of vector fields on a subcartesian space define its orbits, the equivalence
classes of points joined by piecewise integral curves of members of `𝓕` (Śniatycki, Definition
3.4.1, p. 45), and local completeness (Definition 3.4.3, p. 46). Call a subset `N ⊆ S` with a
connected manifold structure an *immersed submanifold* of `S` if its smooth functions are exactly
the functions on `N` that agree, near each point of `N` in the manifold topology, with the
restriction of a function in `C∞(S)`; that topology may be finer than the subspace topology, and
`T_y N` is a subspace of `T_y S` through the inclusion, which is injective on tangent spaces
because the structure is locally induced. For a manifold `S` these are the connected injectively
immersed submanifolds. Prove:

- every family extends to a locally complete family with the same orbits (Śniatycki,
  Proposition 3.4.4, p. 46);
- every orbit is an immersed submanifold of `S` (Śniatycki, Theorem 3.4.5, pp. 46–51, whose
  proof notes on p. 50 that the orbit topology may be finer than the subspace topology);
- the orbits of a locally complete family are integral manifolds of the distribution it spans
  (Śniatycki, Corollary 3.4.8, p. 51);
- *maximality*: if `𝓕` is locally complete and `N` is an immersed submanifold of `S` with `T_y N`
  equal to the span of `{X(y) : X ∈ 𝓕}` for all `y ∈ N`, then `N` is an open subset of an orbit,
  in the orbit's topology. (Since the structure of `N` is locally induced, the members of `𝓕`
  restrict near each point to vector fields on `N`, their integral curves in `N` are integral
  curves in `S` by uniqueness, and composites of their flows cover a neighbourhood in `N`.)
- the regular points (Śniatycki, Definition 3.3.11, p. 41), where `dim T_y S` is locally
  constant, form an open dense subset (Theorem 3.3.14, p. 42).

*Needs:* §1.4.

**Checks.**
- On `[0, ∞)` every vector field vanishes at `0`, and the orbits of all vector fields are `{0}`
  and `(0, ∞)`.
- On the torus `ℝ²/ℤ²` the orbit of the single field `∂₁ + √2 ∂₂` is a dense injectively immersed
  line, with the topology of `ℝ`. With the subspace structure instead, a smooth function vanishing
  on it vanishes on the torus, so its Zariski tangent spaces would be two-dimensional.
- On the cross `{xy = 0}` every vector field vanishes at the origin; the orbits of all vector
  fields are the origin and the four open half-axes, and the regular points are the cross
  without the origin.

### Examples

- The orbit-space and reduced-space examples of Layers 3–4 are subsets of `ℝᵏ` cut out by
  polynomial equations and inequalities; §§1.2 and 1.3 compute their smooth functions and Zariski
  tangent spaces directly.

### Dependencies

Mathlib calculus and manifolds, `Derivation`, `Ideal.Cotangent`, ODE existence and uniqueness;
Tau Ceti's Hadamard factor.

## Layer 2: Poisson differential spaces

### 2.1 Poisson structures and Hamiltonian derivations

A *Poisson structure* on a differential space `S` is an `ℝ`-bilinear bracket on `C∞(S)` that is
alternating, satisfies the Jacobi identity and is a derivation in each argument. Install it as
Mathlib `LieRing` and `LieAlgebra ℝ` instances on `C∞(S)` together with the derivation
`{·, f} : Derivation ℝ C∞(S) C∞(S)`, the same pattern that LieGroupoidsPoisson §G4.1 uses for
smooth functions on a manifold; no separate Poisson-algebra class is introduced. Define:

- the Hamiltonian derivation `X_f = {·, f}` (Conventions 5) and the map `f ↦ X_f`, which is a
  Lie algebra antihomomorphism, `X_{{f, g}} = −[X_f, X_g]`;
- the bivector `π_x` on `T*_x S`, well defined because `{𝔪_x², C∞(S)} ⊆ 𝔪_x`, and
  `π♯ : T*_x S → T_x S`; the rank of `π` at `x`;
- Poisson maps (smooth maps pulling brackets back to brackets) and Casimirs (`{f, ·} = 0`);
- locality: `{f, g}` near `x` depends only on `f` and `g` near `x`, for subcartesian `S`.

A symplectic manifold with Tau Ceti's bracket is a Poisson differential space, and its
Hamiltonian derivation of `f` is the derivation of Tau Ceti's Hamiltonian vector field.

*Needs:* §1.3; Mathlib `LieRing`, `LieAlgebra`, `Derivation`; Tau Ceti
`TauCeti.SmoothTwoForm.poissonBracket`, `TauCeti.SmoothTwoForm.hamiltonianVectorField`,
`TauCeti.SmoothTwoForm.IsNondegenerate.poissonBracket_jacobi`,
`TauCeti.SmoothTwoForm.poissonBracket_eq_mvfderiv`.

**Checks.**
- `ℝ²` with `{x, y} = 1`: `X_y(x) = {x, y} = 1` and `X_y(y) = 0`, so `X_y = ∂_x`, and
  `X_x = −∂_y`.
- On so(3)* ≅ ℝ³ with the positive Lie–Poisson bracket `{x₁, x₂} = x₃` (cyclically),
  `|x|²` is a Casimir and `π` has rank 2 off the origin and rank 0 at it.

### 2.2 Poisson subspaces and Poisson quotients

Prove:

- if `S` is a locally closed subcartesian Poisson differential space, `C ⊆ S` is closed and the
  ideal `N(C)` of functions vanishing on `C` is a Poisson ideal, then `C` carries a unique Poisson
  structure making the inclusion a Poisson map, `{f|_C, g|_C} = {f, g}|_C` (well defined by
  §1.2's extension from closed sets);
- if a group acts on a Poisson differential space by Poisson diffeomorphisms, the quotient
  structure of §1.1 on the orbit space consists of the invariant smooth functions, which are
  closed under the bracket, and the orbit space is a Poisson differential space with Poisson
  projection (Arms–Cushman–Gotay, equation (2), p. 35).

*Needs:* §1.2, §2.1.

**Checks.**
- In `ℝ²` with `{x, y} = 1` the line `{x = 0}` is not a Poisson subspace: `{x, y} = 1` does not
  vanish on it.
- In `ℝ²` with `{v, u} = u` the line `{u = 0}` is a Poisson subspace with zero bracket, since
  `{f, u} = u ∂_v f`.

### 2.3 Hamiltonian flows preserve the bracket

Let `S` be a locally closed subcartesian Poisson differential space whose Hamiltonian
derivations are vector fields. Prove that the local flow `φ_t` of every `X_f` is Poisson,
`{g ∘ φ_t, h ∘ φ_t} = {g, h} ∘ φ_t` where defined, that `(φ_t)_* X_g = X_{g ∘ φ_{−t}}` locally,
and that the family of Hamiltonian vector fields is locally complete (§1.5).

Route. Near `x` embed `S` as a locally closed `S ⊆ ℝⁿ` with coordinates `qᵢ`. Choose smooth
`πᵢⱼ = −πⱼᵢ` on an open set of `ℝⁿ` extending `{qᵢ, qⱼ}` (§1.2) and put `Π = Σ πᵢⱼ ∂ᵢ ⊗ ∂ⱼ`.
By the chain rule (§1.3), `{F|_S, G|_S} = Π(dF, dG)|_S`. The vector field
`Y_F = Σ πᵢⱼ ∂ᵢ(·) ∂ⱼF` satisfies `(Y_F H)|_S = {H|_S, F|_S}`, so it preserves the functions
vanishing on `S`, and by uniqueness of integral curves (§1.4) the flow of `X_f` is the flow of
`Y_F` restricted to `S`. For all `G, H` the Jacobi identity on `S` gives
`(L_{Y_F} Π)(dG, dH) = 0` at points of `S`; since the flow stays in `S`, `d/dt φ_t*Π = φ_t*(L_{Y_F} Π)`
vanishes at points of `S`, so `φ_t` preserves `Π` along `S`, which is the claim. Local
completeness follows with bump functions (§1.2).

*Needs:* §1.4, §1.5, §2.1.

### 2.4 Symplectic leaves

Under the hypotheses of §2.3, define the *leaves* of `S` as the orbits (§1.5) of the family of
Hamiltonian vector fields. Prove:

1. the leaves partition `S`; each leaf `L` is an immersed submanifold of `S` (§1.5) with
   `T_y L = π♯(T*_y S)`; in particular `rank π` is constant along `L` and equals `dim L`;
2. `L` carries a unique symplectic form `ω_L` with `ω_L(π♯α, π♯β) = π(α, β)`, closed by the Jacobi
   identity, and the inclusion of `(L, ω_L)` is a Poisson map;
3. every immersed submanifold `N` of `S` with `T_y N = π♯(T*_y S)` for all `y ∈ N` is an open
   subset of a leaf, in the leaf's topology (§1.5), so the leaf through `x` is the maximal
   connected immersed integral manifold of `π♯(T*S)` through `x`;
4. leaves are invariant under every Hamiltonian flow, and Casimirs are constant on leaves.

*Needs:* §1.5, §2.3.

**Checks.**
- The closed half-plane `H = {u ≥ 0}` with `{v, u} = u`: `X_f = u ∂_u f ∂_v − u ∂_v f ∂_u` vanishes
  on `{u = 0}` and its flow keeps `u > 0`, so the hypotheses hold; the leaves are the open
  half-plane and the single points `(0, v)`.
- On `ℝ³/ℤ³` the constant bivector `π = (∂₁ + √2 ∂₂) ∧ ∂₃` has rank 2 everywhere; its leaves are
  dense immersed cylinders, two-dimensional in their own topology.
- so(3)*: the leaves are the spheres `|x| = r > 0` and the origin; on the sphere of radius `r`,
  `ω_L` is `1/r` times the area form oriented by the outward normal, since at `(0, 0, r)` one has
  `X_{x₁} = −r∂₂`, `X_{x₂} = r∂₁` and `ω_L(X_{x₁}, X_{x₂}) = {x₁, x₂} = r`.

### 2.5 Poisson manifolds

For a Poisson manifold `(P, π)` in the sense of LieGroupoidsPoisson §G4.1, prove that `C∞(P)` with
`{f, g} = π(df, dg)` is a locally closed subcartesian Poisson differential space whose Hamiltonian
derivations are vector fields, that its Zariski spaces are the tangent and cotangent spaces of `P`,
and that its leaves, as immersed submanifolds with their forms, are the symplectic leaves of
LieGroupoidsPoisson §G4.5. For a symplectic manifold the leaves are the connected components.

*Needs:* §2.4; LieGroupoidsPoisson §G4.1, §G4.5.

**Checks.**
- For `𝔤*` with the Lie–Poisson structure the leaves are the coadjoint orbits of the identity
  component `G⁰` of any Lie group `G` with Lie algebra `𝔤` (LieGroupoidsPoisson §G4.6B).

### Examples

- The cone of the Worked examples with the bracket of `sl(2, ℝ)*` (all three presentations
  there) has two leaves, the vertex and the rest.

### Dependencies

Layer 1; LieGroupoidsPoisson §G4.1, §G4.5 for §2.5 only; Tau Ceti's symplectic Poisson bracket
for §2.1.

## Layer 3: Orbit spaces of proper actions

### 3.1 Hilbert's finiteness theorem for compact groups

Let `K` be a compact group acting continuously and linearly on a finite-dimensional real vector
space `V`. Prove that the algebra `ℝ[V]^K` of invariant polynomials is finitely generated, by
homogeneous elements (Pflaum, Theorem 4.4.2 and its proof, pp. 162–163). Route: the Haar average
on each finite-dimensional space of homogeneous polynomials of degree `d` is a projection onto
the invariants (Tau Ceti `ContRepresentation.haarAverageMap`), and the resulting Reynolds
operator `R : ℝ[V] → ℝ[V]^K` is `ℝ[V]^K`-linear; the ideal of `ℝ[V]` generated by the invariants of
positive degree is generated by finitely many homogeneous invariants `p₁, …, p_k` (Hilbert's
basis theorem); applying `R` to `p = Σ rⱼ pⱼ` writes every homogeneous invariant `p` as
`Σ R(rⱼ) pⱼ` with `deg R(rⱼ) < deg p`, and induction on the degree finishes.

*Needs:* Mathlib `MvPolynomial.isNoetherianRing`, `MvPolynomial.IsHomogeneous`,
`Algebra.adjoin`; Tau Ceti `ContRepresentation.haarAverageMap`,
`ContRepresentation.isProj_haarAverageMap`, `TauCeti.haarProb`.

**Checks.**
- `ℤ₂` acting on `ℝ²` by `−1`: `x², xy, y²` is a minimal Hilbert basis, with the single relation
  `(x²)(y²) = (xy)²`.
- The circle acting on `ℂ²` with weights `(1, −1)`: `|z₁|², |z₂|², Re(z₁z₂), Im(z₁z₂)`, with the
  relation `Re(z₁z₂)² + Im(z₁z₂)² = |z₁|²|z₂|²`.
- The circle acting on `T*ℝ³ = ℝ³ × ℝ³` by simultaneous rotation about the third axis:
  `x₃, y₃, |y|², x₁y₁ + x₂y₂, x₁² + x₂², x₁y₂ − x₂y₁` (Arms–Cushman–Gotay, p. 44).

### 3.2 The Hilbert map

For a Hilbert map `σ : V → ℝᵏ` of a compact `K` (Conventions 7), prove:

- `σ` separates `K`-orbits (an averaged uniform polynomial approximation of a continuous function
  separating two disjoint orbits is an invariant polynomial separating them);
- `σ` is proper, since `|v|²` for a `K`-invariant inner product is a polynomial in `σ`;
- the induced map `V/K → ℝᵏ` is a homeomorphism onto the closed set `σ(V)` (Pflaum, Theorem 4.4.3,
  last assertion, p. 163; Sjamaar–Lerman, Example 6.4, p. 406);
- `σ(V)` and the image of every semialgebraic `K`-invariant subset of `V` are semialgebraic
  (Tarski–Seidenberg, Tau Ceti `TauCeti.IsSemialgebraic.image_eval` with the instance
  `TauCeti.HasSemialgebraicProjections ℝ`).

*Needs:* §3.1; Mathlib `ContinuousMap.subalgebra_topologicalClosure_eq_top_of_separatesPoints`;
Tau Ceti `TauCeti.IsSemialgebraic`, `TauCeti.IsSemialgebraic.image_eval`,
`TauCeti.HasSemialgebraicProjections`, `ContRepresentation.haarAverageMap`.

**Checks.**
- `ℤ₂` on `ℝ`: `σ = x²`, `σ(ℝ) = [0, ∞)`.
- `ℤ₂` on `ℝ²` with `σ = (x², xy, y²)`: `σ(ℝ²) = {uw = v², u ≥ 0, w ≥ 0}`; given such `(u, v, w)`
  take `x = √u` and `y = ±√w` with the sign of `v`.
- Weights `(1, −1)` with `σ = (|z₁|², |z₂|², Re(z₁z₂), Im(z₁z₂))`:
  `σ(ℂ²) = {(a, b, X, Y) : X² + Y² = ab, a ≥ 0, b ≥ 0}`.

### 3.3 Formal invariants and density

For `K`, `V` and `σ` as in §3.2, prove:

1. *Borel's lemma*: every formal power series in `k` variables is the Taylor series at `0` of a
   function in `C∞(ℝᵏ)`.
2. *Formal Schwarz*: let `σ'` be the members of `σ` of positive degree; they still generate
   `ℝ[V]^K`, since the others are constants. The Taylor series at `0` of every `f ∈ C∞(V)^K` is
   `Φ ∘ σ'` for a formal power series `Φ` in the coordinates of `σ'`, because each homogeneous
   part is an invariant polynomial (§3.1) and each member of `σ'` vanishes at `0`; with (1) there
   is `F₀ ∈ C∞(ℝᵏ)`, independent of the coordinates of the constant members, such that
   `f − F₀ ∘ σ` is flat at `0`.
3. *Density*: smooth functions on `V` are limits, uniformly with all derivatives on compact sets,
   of polynomials; averaging over `K` shows that `σ*C∞(ℝᵏ) ⊇ ℝ[V]^K` is dense in `C∞(V)^K` for the
   topology of uniform convergence of all derivatives on compact sets (Field, Remark 6.6.3,
   p. 217).

*Needs:* §3.1, §3.2; Mathlib `ContDiff`, `iteratedFDeriv`, `HasFTaylorSeriesUpToOn`; Tau Ceti
`ContRepresentation.haarAverageMap`.

**Checks.**
- `ℤ₂` on `ℝ`: the Taylor series of an even smooth function has only even powers, and is a
  formal power series in `x²`; for the Hilbert basis `(1, x²)`, `σ' = (x²)`.

### 3.4 Schwarz's theorem

For `K`, `V` and a Hilbert map `σ` as in §3.2, prove that every `K`-invariant smooth function on
`V`, or on a `K`-invariant open subset `U ⊆ V`, is `F ∘ σ` for some smooth `F` on `ℝᵏ`, respectively
on an open neighbourhood of `σ(U)` (Schwarz 1975; statement as in Field, Theorem 6.6.1, p. 217,
and Pflaum, Theorem 4.4.3, p. 163). By §3.3 it is equivalent to show that `σ*C∞(ℝᵏ)` is closed
in `C∞(V)` (Field, Remark 6.6.3, pp. 217–218). Route, by induction on `d(K, V) = dim V − dim V^K`
for a `K`-invariant inner product:

- the statement does not depend on the Hilbert basis, since any two are polynomial in each other;
  for `V = V^K ⊕ W` with `W = (V^K)^⊥`, the coordinates of `V^K` together with a Hilbert basis
  `σ_W` of `W` form one; if `d = 0` the action is trivial and the coordinates are among them;
- near a point `x = p + w` with `p ∈ V^K` and `0 ≠ w ∈ W`: the stabilizer `K_x = K_w` fixes `w`,
  and `w` and `V^K` lie in the normal space `N_x` of the orbit `K·x`, so
  `d(K_x, N_x) ≤ dim V − dim V^K − 1`. This holds also when `K·x` is zero-dimensional, where
  `N_x = V`. The slice theorem (SmoothBundlesConnections §B1.4) and the inductive hypothesis write
  `f` near `K·x` as a smooth function of a Hilbert map of `(K_x, N_x)`, which Schwarz then
  re-expresses near `x` as a smooth function of `σ`;
- near `V^K`: it suffices to treat `W`, where `W^K = 0`, with smooth dependence on parameters in
  `V^K`. That follows from the parameter-free case, because `σ_W*` is then a continuous linear
  surjection of Fréchet spaces and stays surjective after the completed tensor product with the
  nuclear space `C∞(V^K)`. For `W` the only fixed point is `0`, where §3.3(2) reduces `f` to a
  function flat at `0`, which Schwarz treats using the previous step on `W ∖ {0}`;
- the local solutions are glued with partitions of unity on `ℝᵏ`, using properness of `σ`.

*Needs:* §1.2, §3.2, §3.3; SmoothBundlesConnections §B1.4.

**Checks.**
- `ℤ₂` on `ℝ`: every even smooth function is `F(x²)` with `F` smooth (Whitney's theorem).
- `O(n)` on `ℝⁿ` for `n ≥ 1`, or `SO(n)` for `n ≥ 2`: every invariant smooth function is `F(|x|²)`
  with `F` smooth on `ℝ`. For `SO(1)`, which is trivial, `f(x) = x` is invariant but not of this
  form.
- The structure on `ℂ ≅ ℝ²` generated by a single real invariant is not the orbit-space
  structure for `ℤ₂`: the `ℤ₂`-invariant `xy` is not a smooth function of `x² + y²`, so a Hilbert
  basis cannot be shortened to `|z|²`.

### 3.5 The orbit space as a locally closed subcartesian space

Let `G` act properly on `M` (Conventions 6), with orbit map `ρ : M → M/G` onto Mathlib's
`MulAction.orbitRel.Quotient G M`. Prove:

1. the quotient differential structure (§1.1) is `C∞(M/G) = {f : f ∘ ρ ∈ C∞(M)} ≅ C∞(M)^G`, and
   its topology is the quotient topology (Śniatycki, (4.9) and Proposition 4.3.1, p. 68);
2. `M/G` is locally closed subcartesian: at `ρ(x)`, with stabilizer `H = G_x` acting on a slice
   `V` (SmoothBundlesConnections §B1.4) and a ball `B ⊆ V`, the neighbourhood `ρ(G·B)` is
   diffeomorphic to `B/H` (Śniatycki, Lemma 4.3.3, p. 71), and a Hilbert map `σ` of `(H, V)` maps
   `B/H` diffeomorphically onto `σ(B) = σ(V) ∩ {P < r²}`, where `|v|² = P(σ(v))`, a relatively
   open subset of a closed semialgebraic set (Śniatycki, Theorem 4.3.4, pp. 72–73; §§3.2, 3.4);
3. every point of `M/G` has a neighbourhood diffeomorphic to a semialgebraic subset of some `ℝᵏ`;
4. `C∞(M/G)` separates points and admits partitions of unity (§1.2).

*Needs:* §1.1, §1.2, §3.2, §3.4; SmoothBundlesConnections §B1.4; Mathlib `ProperSMul`,
`MulAction.orbitRel.Quotient`.

**Checks.**
- `O(n)` acting on `ℝⁿ` for `n ≥ 1`, or `SO(n)` for `n ≥ 2`: `ℝⁿ/G` is diffeomorphic to
  `[0, ∞) ⊂ ℝ` through `|x|²`.
- `SO(2)` acting on `S²` by rotation about an axis: `S²/SO(2)` is diffeomorphic to `[−1, 1] ⊂ ℝ`
  through the height function.
- A finite group `Γ` acting linearly on `V` gives a manifold `V/Γ` near the image of `0` only if
  `Γ` acts trivially: for `Γ` acting nontrivially on `W = (V^Γ)^⊥` with `W^Γ = 0`, either the
  Zariski dimension at `0` exceeds `dim W`, or a minimal Hilbert basis has `dim W` elements and
  then `σ(W)` lies in the half-space `σ₁ ≥ 0` of the invariant `σ₁ = |w|²` with `σ(0)` on its
  boundary. In particular `ℂ/ℤ₂` is homeomorphic to `ℝ²` but is not diffeomorphic to it.

### 3.6 The orbit-type stratification

Prove for a proper action:

- `M_H` and `M_(H)` are embedded submanifolds, `M_(H)/G` is a manifold and a differential subspace
  of `M/G` whose induced structure is its manifold structure, and the decomposition of `M/G` into
  the connected components of the `M_(H)/G` is a locally finite stratification satisfying the
  frontier condition, locally trivial (Śniatycki, Theorem 4.3.5, p. 74, and Proposition 4.3.7,
  p. 77; Sjamaar–Lerman, Examples 1.2 and 1.4, pp. 378–379);
- for connected `G`, the strata are the orbits of the family of all vector fields on `M/G`, and the
  orbit-type stratification is the minimal one (Śniatycki, Theorem 4.3.9, p. 79, and Theorem
  4.3.10, p. 80).

*Needs:* §1.5, §3.5; SmoothBundlesConnections §B1.4.

**Checks.**
- `SO(2)` on `S²`: the strata of `[−1, 1]` are the two endpoints and `(−1, 1)`, and every vector
  field on `[−1, 1]` vanishes at the endpoints.
- `ℤ₂` on `ℝ²` by `−1`: the strata of the cone are the vertex and the rest.

### 3.7 Comparison with diffeology and orbifolds

Prove:

- for any smooth action of a Lie group on a manifold, a function `M/G → ℝ` lies in `C∞(M/G)`
  exactly when it is `DSmooth` for the quotient diffeology of the manifold diffeology, through
  Tau Ceti `TauCeti.Diffeology.dSmooth_quotient_lift_iff` and `TauCeti.dSmooth_iff_contMDiff`;
- for a proper action with finite stabilizers, `C∞(M/G)` is the algebra of functions on the
  coarse space whose pullbacks to the object manifold of the étale presentation of Orbifolds §1.4
  are smooth, and these are the real functions that are smooth for the coarse diffeology of
  Orbifolds §2.6.

*Needs:* §3.5; Orbifolds §1.4, §2.6; Mathlib `DiffeologicalSpace`, `Diffeology.DSmooth`; Tau Ceti
`TauCeti.manifoldDiffeology`, `TauCeti.dSmooth_iff_contMDiff`,
`TauCeti.Diffeology.dSmooth_quotient_lift_iff`, `TauCeti.Diffeology.isSubduction_quotient_mk`.

**Checks.**
- `ℤ₂` on `ℝ`: the smooth real functions on `ℝ/ℤ₂` for both structures are the smooth even
  functions, that is the functions `F(x²)` (§3.4).

### Examples

- The cone `ℂ/ℤ₂`, the half-line `ℝⁿ/O(n)` and `S²/SO(2)` (Checks of §§3.4–3.6) are the standard
  tests: each is computed through a Hilbert map and compared with the stratification.

### Dependencies

Layers 1–2 (§1.2 for gluing and partitions of unity, §1.5 for §3.6); SmoothBundlesConnections
§B1.4 for slices; Orbifolds §§1.4, 2.6 for §3.7; Tau Ceti's semialgebraic projection theorem and
Haar averaging.

## Layer 4: Singular symplectic reduction as Poisson reduction

Throughout, `(M, ω)` is a symplectic manifold (Tau Ceti `TauCeti.SmoothTwoForm`, closed and
nondegenerate), `G` acts properly by symplectomorphisms with equivariant momentum map `μ`
(Tau Ceti's `TauCeti.SmoothTwoForm.IsEquivariantMomentMap`), `Z = μ⁻¹(0)`, `ρ : M → M/G` is the
orbit map and `M₀ = Z/G`.

### 4.1 The reduced differential space

Prove that `ρ(Z)` is closed in `M/G` and `Z/G → ρ(Z)` is a homeomorphism, and give `M₀` the
differential-subspace structure of `ρ(Z) ⊆ M/G`. Prove that
`C∞(M₀) = {f : f ∘ ρ|_Z = F|_Z for some F ∈ C∞(M)^G} ≅ C∞(M)^G / I_Z^G`, where `I_Z^G` is the ideal
of invariant functions vanishing on `Z` (Arms–Cushman–Gotay, (3)–(5), p. 35, and Appendix, p. 49;
Sjamaar–Lerman, Example 1.11, p. 380), and that `M₀` is a locally closed subcartesian space
(§§1.2, 3.5). The orbit space `M/G` with the bracket of invariant functions is a Poisson
differential space (§2.2, quotients).

*Needs:* §1.2, §2.2, §3.5; Tau Ceti `TauCeti.SmoothTwoForm.IsEquivariantMomentMap`,
`TauCeti.SmoothTwoForm.poissonBracket`.

### 4.2 The reduced Poisson bracket

Prove that `I_Z^G` is a Poisson ideal of `C∞(M)^G`: for invariant `F` the Hamiltonian vector field
`X_F` preserves `μ` (Noether), hence is tangent to `Z`, so `{H, F} = dH(X_F)` vanishes on `Z` when
`H` does (Arms–Cushman–Gotay, Theorem 1, p. 35; Śniatycki, Lemma 6.6.2, p. 132). Conclude that
`M₀` is a Poisson subspace of `M/G` (§2.2), with `{f, g}₀ ∘ ρ = {F, G}|_Z` for invariant lifts
`F, G`.

*Needs:* §2.2, §4.1; Tau Ceti `TauCeti.SmoothTwoForm.hamiltonianVectorField`.

### 4.3 Comparison with the strata of HamiltonianReduction

HamiltonianReduction §R3.2 owns the orbit-type pieces `(M₀)_(H) = (Z ∩ M_(H))/G` at `O = {0}`,
their descended symplectic forms `ω_(H)` with the pullback identity `π_(H)* ω_(H) = ι* ω` on
`Z_(H) = Z ∩ M_(H)` (Sjamaar–Lerman, Theorem 2.1, p. 381), and their Poisson compatibility. This
section compares them with the differential space `M₀` of §4.1 and the bracket of §4.2. Prove:

1. restriction maps `C∞(M₀)` into the smooth functions of each piece;
2. restriction is a Poisson map, `{f, g}₀|_(M₀)_(H) = {f|, g|}_{ω_(H)}`: this is §R3.2's Poisson
   compatibility read through (1) for the algebra of §§4.1–4.2, where for an invariant lift `F`,
   `X_F` is tangent to `Z_(H)` and `π_(H)`-related to the Hamiltonian vector field of
   `f|_(M₀)_(H)` for `ω_(H)` (Sjamaar–Lerman, Proposition 3.1 and its proof, p. 388);
3. every smooth function on a piece agrees near a given point with the restriction of an element
   of `C∞(M₀)`: extend its pullback from the embedded submanifold `Z_(H)` in a tube
   `G ×_H B`, average over the compact `H`, and cut off (Sjamaar–Lerman, p. 387); hence the
   Hamiltonian vector fields of `C∞(M₀)` span the tangent spaces of the pieces.

*Needs:* §4.1, §4.2; HamiltonianReduction §R3.2; SmoothBundlesConnections §B1.4; Tau Ceti
`TauCeti.haarAverage`.

### 4.4 The leaves are the strata

Prove:

1. every Hamiltonian derivation `X_f` of `M₀` is a vector field: its flow is the flow of `X_F` for
   an invariant lift `F`, restricted to `Z` and descended, and its integral curves are unique
   because `C∞(M₀)` separates points (Sjamaar–Lerman, pp. 388–389);
2. the leaves of `M₀` (§2.4) are exactly the strata, the connected components of the pieces
   `(M₀)_(H)`, and the leaf form is `ω_(H)` (Sjamaar–Lerman, Lemma 3.2 and Proposition 3.3, p. 390;
   Śniatycki, Theorem 6.3.4, pp. 120–122);
3. consequently each piece, with its induced differential structure, is the manifold of
   HamiltonianReduction §R3.2, and the decomposition into strata is determined by the Poisson
   algebra `C∞(M₀)`. The grouping of strata into pieces is not: `ℤ₂` acting on three points,
   fixing one, and the trivial `ℤ₂` action on two points both have reduced algebra `ℝ × ℝ` with
   zero bracket, but two pieces and one piece respectively.

*Needs:* §2.4, §4.3.

**Checks.**
- Weights `(1, −1)` on `ℂ²` (HamiltonianReduction §R3.2's Check): `M₀` is the cone of the Worked
  examples with leaves the vertex and the rest, matching the strata origin and `ℂ ∖ {0}`.

### 4.5 Global structure of the reduced space

Prove:

- for proper `G`, the Casimirs of `C∞(M₀)` are locally constant (Arms–Cushman–Gotay, Theorem 2,
  p. 41, using that `Z` is locally path connected, Corollary 2, p. 41);
- for compact `G`, every connected component of `M₀` contains a unique open stratum, and it is
  connected and dense in that component (Sjamaar–Lerman, Remark 5.10, pp. 404–405, under their
  standing assumption, p. 375, that `M` is connected). For disconnected `M` this follows from the
  connected case: if `G_i ⊆ G` is the stabilizer of a connected component `M_i` of `M`, then
  `(Z ∩ G·M_i)/G = (Z ∩ M_i)/G_i`, a reduced space of `M_i`;
- for compact `G`, connected `M`, proper `μ` and `Z ≠ ∅`, the reduced space `M₀` is connected, and
  it has a unique open piece, which is connected and dense (Sjamaar–Lerman, Theorem 5.9, p. 403,
  with the connectedness of `M₀` from Kirwan's theorem, Remark 5.8, p. 403); for disconnected `M`
  or empty `Z` the conclusion fails, as for the trivial group on two points or for `μ = 1` on a
  point with trivial `S¹` action, and the componentwise statement above is what remains.

*Needs:* §4.4; HamiltonianReduction §R3.1, §R3.2.

**Checks.**
- In the spherical pendulum at zero angular momentum (Worked examples) the open stratum is the
  complement of the two cone points, and it is connected.

### 4.6 Smooth points of the reduced space

Call `x ∈ M₀` a *smooth point* if some open neighbourhood `U` of `x` is a symplectic manifold: a
manifold whose manifold structure is the one induced from `M₀`, with the bracket of `C∞(U)` equal
to the bracket of a symplectic form. Prove that `x` is a smooth point exactly when the stratum
through `x` is a neighbourhood of `x`.

Route. If the stratum contains a neighbourhood of `x`, some open neighbourhood `U` of `x` in `M₀`
lies in it; by §4.4(3), `U` with its induced structure is an open subset of the manifold of its
piece, and by §§4.3(2) and 4.4(2) its bracket is that of the leaf form `ω_(H)`. Conversely, let `U`
be as above. Every `f ∈ C∞(U)` agrees near each point with a function in `C∞(M₀)` (bump functions,
§1.2), so the integral curves of `X_f` in `U` are piecewise integral curves of Hamiltonian vector
fields of `M₀`. Hence the leaf of `M₀` through `x` contains the connected component of `x` in `U`,
which is the leaf of `U` through `x` (§2.5), and by §4.4 it lies in the stratum through `x`. In
particular a point at which `dim T*_x M₀` exceeds the dimension of its stratum is not smooth, since
at a smooth point both equal `dim U`.

*Needs:* §1.2, §2.4, §2.5, §4.3, §4.4.

**Checks.**
- At the vertex of the cone (weights `(1, −1)`) the stratum is a point, so the vertex is not a
  smooth point; consistently, `dim T* = 3` there.

### Examples

- The worked examples below give each layer-4 statement in coordinates: the cone in three
  presentations and the spherical pendulum.

### Dependencies

Layers 2–3; HamiltonianReduction §§R3.1, R3.2 for the pieces and forms; SmoothBundlesConnections
§B1.4 for tubes; Tau Ceti's momentum maps and symplectic Poisson bracket.

## Worked examples

The brackets below use Conventions 5 with `ω = Σ dqᵢ ∧ dpᵢ`, so `{qᵢ, pⱼ} = δᵢⱼ`.

- **The cone `ℂ/ℤ₂`.** `ℤ₂` acts on `T*ℝ = ℝ²` by `(x, p) ↦ (−x, −p)`. With `u = x²`, `v = xp`,
  `w = p²`, the orbit space is `{uw = v², u ≥ 0, w ≥ 0} ⊂ ℝ³` (§3.2), homeomorphic to `ℝ²` and not
  a manifold as a differential space (§3.5), with `T_0 = ℝ³` (§1.3). The bracket is
  `{u, v} = 2u`, `{u, w} = 4v`, `{v, w} = 2w`, a copy of `sl(2, ℝ)*`; `uw − v²` is a Casimir. The
  leaves are the vertex and its complement (§2.4).
- **The same cone as a radial reduction.** `O(n)` acting diagonally on `T*ℝⁿ`, `n ≥ 2`, with
  `e = |q|²/2`, `f = |p|²/2`, `h = q·p`: the zero level of the angular momentum reduces to
  `{4ef = h², e ≥ 0, f ≥ 0}` with `{e, f} = h`, `{h, e} = −2e`, `{h, f} = 2f`.
- **The circle with weights `(1, −1)`.** On `ℂ²` with `μ = −½(|z₁|² − |z₂|²)`, put
  `s = ½(|z₁|² + |z₂|²)`, `X = Re(z₁z₂)`, `Y = Im(z₁z₂)`. These Poisson-commute with `μ`, and
  `{X, Y} = 2s`, `{s, X} = −2Y`, `{s, Y} = 2X`. On the zero level `|z₁| = |z₂|`, so
  `M₀ = {s² = X² + Y², s ≥ 0}`, the cone again, with strata the vertex (the fixed point) and the
  rest (HamiltonianReduction §R3.2's Check; §§4.4, 4.6).
- **The spherical pendulum.** The circle acting on `T*ℝ³` by rotation about the third axis has
  angular momentum `ℓ = x₁y₂ − x₂y₁`; it preserves `T*S²`. With `σ₁ = x₃`, `σ₂ = y₃`, `σ₃ = |y|²`,
  the reduced space at `ℓ = 0` is `{(1 − σ₁²)σ₃ = σ₂², |σ₁| ≤ 1, σ₃ ≥ 0} ⊂ ℝ³`, homeomorphic to
  `ℝ²` (Arms–Cushman–Gotay, pp. 45–46). On `T*S²/S¹` the bracket is `{σ₁, σ₂} = 1 − σ₁²`,
  `{σ₁, σ₃} = 2σ₂`, `{σ₂, σ₃} = −2σ₁σ₃` (Arms–Cushman–Gotay, Table 2, p. 47), and
  `(1 − σ₁²)σ₃ − σ₂²` is a Casimir. The strata are the two cone points `(±1, 0, 0)`, coming from
  the poles with zero momentum, and their complement. Inside the open stratum, `{|σ₁| < 1}` is
  `T*(−1, 1)` with conjugate momentum `σ₂/(1 − σ₁²)`. At the cone points
  `dim T* = 3` and `π = 0` (§4.6).
- **Linear Poisson structures.** `𝔤*` with the positive Lie–Poisson bracket is a Poisson manifold;
  its leaves are the coadjoint orbits (§2.5).

## Scope and ownership

This roadmap owns Sikorski differential spaces and their subcartesian theory (Layer 1, following
Śniatycki, Chapters 2–4), Poisson differential spaces with their leaves (Layer 2), Hilbert's
finiteness theorem for compact groups, Hilbert maps and Schwarz's theorem, the differential
structure of the orbit space of a proper action and its orbit-type stratification (Layer 3), the
reduced Poisson algebra of a singular symplectic quotient and the identification of its leaves
(Layer 4).

- **HamiltonianReduction.** §R3.2 owns singular reduction: the orbit-type pieces and strata of
  `μ⁻¹(O)/G`, their descended forms, their frontier condition and Poisson compatibility and their
  stratified charts; §R3.1 owns the local normal form. This roadmap consumes them at `O = {0}`
  and does not rebuild them. What it adds is the Sikorski differential space `C∞(M)^G / I_Z^G`
  with its subcartesian structure and bracket (§§4.1–4.2), built from the invariant theory of
  Layer 3, and §4.3 compares it with §R3.2's strata, citing their compatibility. Reduced spaces at a
  nonzero locally closed coadjoint orbit `O` are reduced spaces at zero of `M × O⁻` by
  §R3.0b's shifting, and the statements of Layer 4 apply to them in that form.
- **LieGroupoidsPoisson** owns Poisson bivectors, the Schouten bracket, linear Poisson structures
  and the leaves of smooth Poisson manifolds (§§G4.1–G4.6); §2.5 only compares.
- **FormalConnectionsOpers §7.1** defines algebraic Poisson brackets on `k`-algebras with their
  cotangent Lie–Rinehart algebroids; this roadmap uses neither.
- **Orbifolds** owns presentations and the coarse diffeology of quotients with finite
  stabilizers; §3.7 compares. Mathlib owns diffeology.
- Not targets here: `C∞`-rings and `C∞`-schemes beyond the remark that `C∞(S)` is a `C∞`-ring,
  derived differential geometry, Whitney stratifications and the conical structure of reduced
  spaces (Sjamaar–Lerman, §6), Mather's continuous linear splitting of `σ*`, the symplectic
  leaves of the full orbit space `M/G` (Arms–Cushman–Gotay, p. 42), singular cotangent bundle
  reduction, and quantization of singular spaces.

## Exact supplier contracts

### From Mathlib

- Calculus and manifolds: `ContDiff`, `iteratedFDeriv`, `HasFTaylorSeriesUpToOn`, `ContMDiff`,
  `IsManifold`, `exists_contDiff_tsupport_subset`, `exists_contDiff_support_eq_eq_one_iff`,
  `SmoothPartitionOfUnity`, `IsMIntegralCurve`, `IsPicardLindelof`, `ODE_solution_unique`.
- Topology: `IsLocallyClosed`, `TopologicalSpace.induced`, `TopologicalSpace.coinduced`,
  `ContinuousMap.subalgebra_topologicalClosure_eq_top_of_separatesPoints`.
- Algebra: `Subalgebra`, `Derivation`, `Ideal.Cotangent`, `Module.Dual`, `Module.finrank`,
  `LieRing`, `LieAlgebra`, `MvPolynomial.isNoetherianRing`, `MvPolynomial.IsHomogeneous`,
  `Algebra.adjoin`.
- Actions and diffeology: `ProperSMul`, `MulAction.orbitRel.Quotient`, `DiffeologicalSpace`,
  `Diffeology.DSmooth`.

### From Tau Ceti

- Hadamard's lemma: `hadamardFactor`, `ContDiff.sub_eq_hadamardFactor_apply`,
  `ContDiff.contDiff_hadamardFactor`.
- Symplectic geometry: `TauCeti.SmoothTwoForm`, `TauCeti.SmoothTwoForm.poissonBracket`,
  `TauCeti.SmoothTwoForm.poissonBracket_eq_mvfderiv`,
  `TauCeti.SmoothTwoForm.IsNondegenerate.poissonBracket_jacobi`,
  `TauCeti.SmoothTwoForm.hamiltonianVectorField`, `TauCeti.SmoothTwoForm.IsEquivariantMomentMap`.
- Averaging: `TauCeti.haarProb`, `TauCeti.haarAverage`, `ContRepresentation.haarAverageMap`,
  `ContRepresentation.isProj_haarAverageMap`.
- Semialgebraic geometry over `ℝ`: `TauCeti.IsSemialgebraic`,
  `TauCeti.HasSemialgebraicProjections` with its instance for `ℝ`,
  `TauCeti.IsSemialgebraic.image_eval`.
- Diffeology: `TauCeti.manifoldDiffeology`, `TauCeti.dSmooth_iff_contMDiff`,
  `TauCeti.Diffeology.dSmooth_quotient_lift_iff`, `TauCeti.Diffeology.isSubduction_quotient_mk`.

### From SymplecticGeometry/HamiltonianReduction

- §R3.1: the local normal form of a proper Hamiltonian action near an orbit in the zero level.
- §R3.2: at `O = {0}`, the orbit-type pieces `(Z ∩ M_(H))/G` as manifolds, the submanifolds
  `Z ∩ M_(H)` of `M`, the descended forms `ω_(H)` with `π_(H)* ω_(H) = ι* ω`, local finiteness,
  the frontier condition and the Poisson compatibility of the pieces.

### From LieGroupoidsPoisson

- §G4.1: Poisson bivectors on manifolds, the bracket `{f, g} = π(df, dg)` and its sign conventions.
- §G4.5: the symplectic leaves of a Poisson manifold with their forms.
- §G4.6A: the positive Lie–Poisson structure (Conventions).
- §G4.6B: the leaves of `𝔤*` are the coadjoint orbits of `G⁰`, cited by a Check only.

### From SmoothBundlesConnections

- §B1.4: compactness of stabilizers of proper actions, the slice and tube theorem
  `G ×_H B ≅` invariant neighbourhood of an orbit, and averaging over a compact stabilizer.

### From Orbifolds

- §1.4: the étale presentation of `M/G` for a proper action with finite stabilizers.
- §2.6: the coarse diffeology of a presentation.

## References

- J. Śniatycki, *Differential Geometry of Singular Spaces and Reduction of Symmetry*, Cambridge
  University Press, 2013. Chapters 2–4 (pp. 15–80) and 6 (pp. 109–149).
- R. Sjamaar and E. Lerman, *Stratified symplectic spaces and reduction*, Ann. of Math. 134
  (1991), 375–422.
- J. M. Arms, R. H. Cushman and M. J. Gotay, *A universal reduction procedure for Hamiltonian
  group actions*, in *The Geometry of Hamiltonian Systems* (T. Ratiu, ed.), MSRI Publ. 22,
  Springer, 1991, 33–51.
- M. J. Pflaum, *Analytic and Geometric Study of Stratified Spaces*, Lecture Notes in Math. 1768,
  Springer, 2001. §4.4 (pp. 162–164).
- M. Field, *Dynamics and Symmetry*, Imperial College Press, 2007. §6.6.3 (pp. 217–218).
- G. W. Schwarz, *Smooth functions invariant under the action of a compact Lie group*, Topology
  14 (1975), 63–68.
- J. N. Mather, *Differentiable invariants*, Topology 16 (1977), 145–155.
- R. Sikorski, *Wstęp do geometrii różniczkowej*, PWN, Warsaw, 1972.
