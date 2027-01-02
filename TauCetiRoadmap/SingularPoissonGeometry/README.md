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
- *Invariant theory.* For a compact group `K` acting linearly on `V`, the invariant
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
frontier condition and their Poisson compatibility. Tau Ceti already has the reduced Poisson
algebra `C∞(M)^G / I_Z` of a singular reduced space, as a Poisson bracket on an algebra of
functions on `μ⁻¹(O)/G`, together with its restriction to the strata. This roadmap makes the
reduced space a Sikorski differential space, proves that its smooth functions and bracket are that
algebra, and identifies the leaves; it rebuilds neither the strata nor the reduced algebra. It
builds on [LieGroupoidsPoisson](../LieGroupoidsPoisson/README.md), whose §G4.5 gives the leaves of
a smooth Poisson manifold, with which the leaves here agree. It uses
[SmoothBundlesConnections](../SmoothBundlesConnections/README.md) §B1.4 and Tau Ceti's slice
theorem for slices of proper actions; [Orbifolds](../Orbifolds/README.md) §3.1 for the orbit-type
stratification of compact group actions and §§1.4, 2.6 to compare quotients with finite
stabilizers; and [NoncommutativeGeometry](../NoncommutativeGeometry/README.md) §N1.Tensor,
[SpectralManifolds](../SpectralManifolds/README.md) §§3.2, 3.6 and
[LocallyConvexDuality](../LocallyConvexDuality/README.md) §5.2 for the completed tensor products
in the proof of Schwarz's theorem, and [DifferentialGeometry](../DifferentialGeometry/README.md)
§1.6 for Whitney's extension theorem. Tau Ceti's Tarski–Seidenberg theorem over `ℝ`, its Haar
averaging, its Borel lemma and its algebraic Poisson brackets supply further inputs.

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
   a Poisson differential space, with bracket `P : TauCeti.PoissonBracket ℝ C∞(S)` and
   `{f, g} = P f g` (§2.1), the *Hamiltonian derivation* of `f` is `X_f = {·, f} = −P f`; the
   bivector at `x` is `π_x(df_x, dg_x) = {f, g}(x)`, and `π♯ : T*_x S → T_x S` is defined by
   `β(π♯ α) = π_x(α, β)`, so `π♯ df_x = −X_f(x)`. A leaf form satisfies
   `ω_L(π♯α, π♯β) = π(α, β)`, equivalently `ω_L(X_f, X_g) = {f, g}`. These agree with
   LieGroupoidsPoisson's Conventions and §G4.1. The Lie–Poisson bracket on `𝔤*` is the positive
   one, `{ℓ_ξ, ℓ_η} = ℓ_[ξ,η]` (LieGroupoidsPoisson §G4.6A). Momentum maps, fundamental vector
   fields and actions follow HamiltonianReduction's Conventions. Śniatycki uses
   `X_f ⌟ ω = −df`. When his formulas are cited, exactly one datum is reversed: for a fixed
   symplectic form his Hamiltonian field of `f` is `−X_f` here, and for fixed Hamiltonian fields,
   as on the leaves of a given Poisson bracket, his leaf form is `−ω_L`. Reversing both would keep
   the contraction: in the plane with `ω = dx ∧ dy` and `f = y`, `X_y = ∂_x`, and `−∂_x` contracted
   into `−ω` gives `dy`, not `−dy`.
6. **Actions.** `G` is a Lie group acting smoothly and properly (Mathlib `ProperSMul`) on a
   Hausdorff, second-countable manifold without boundary, and `G` is modelled without boundary; `G`
   need not be connected. `K` denotes a compact group. `M_(H)` is the set of points whose stabilizer
   is conjugate to `H`, `M_H` the set whose stabilizer is `H`. An *orbit-type piece* of a reduced
   space is the image of `μ⁻¹(0) ∩ M_(H)`; it is a manifold whose components may have different
   dimensions (Sjamaar–Lerman, Remark 1.3, p. 378, and Remark 2.6, p. 387). A *stratum* is a
   connected component of a piece.
7. **Hilbert maps.** For a compact `K` acting linearly on a finite-dimensional real `V`, a
   *Hilbert basis* is a finite family `σ₁, …, σₖ` of invariant polynomials generating the algebra
   `ℝ[V]^K`, and the *Hilbert map* is `σ = (σ₁, …, σₖ) : V → ℝᵏ`. The statements of §§3.2 and 3.4
   hold for every Hilbert basis, as in `Suggested.lean`; a *homogeneous* Hilbert basis, whose
   members are homogeneous, exists by §3.1 and is required where a statement says so, in the
   degree arguments of §§3.3–3.4. For `ℤ₂` acting on `ℝ` by `−1`, `1 + x²` alone is a Hilbert
   basis that is not homogeneous. Nothing requires the basis to be minimal unless a statement says
   so.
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
  topology (Śniatycki, Theorem 2.1.10, p. 20). The two topologies agree exactly when, for every
  quotient-open `U ⊆ R` and every `y ∈ U`, some `f` with `f ∘ ρ ∈ C∞(S)` has `f(y) = 1` and
  vanishes off `U`. The condition suffices by Śniatycki, Proposition 2.1.11, p. 20. It is
  necessary: if the topologies agree, a neighbourhood `⋂ᵢ fᵢ⁻¹(Iᵢ) ⊆ U` of `y` with `fᵢ` in the
  structure gives `f = G ∘ (f₁, …, fₙ)` for a bump `G` on `ℝⁿ` supported in `∏ᵢ Iᵢ` with
  `G((fᵢ(y))ᵢ) = 1`.
- *Manifolds.* A finite-dimensional Hausdorff smooth manifold (Mathlib `IsManifold`) with its
  `ContMDiff` real functions is a differential space, and a map between two such manifolds is
  smooth in the sense of Conventions 1 exactly when it is `ContMDiff` of class `∞`. Mathlib's
  `IsManifold` admits models with boundary, and this item holds for them too; the later
  assertions about manifolds (§§1.4, 1.5, 2.3, 2.4 and Layers 3–4) are for manifolds without
  boundary (Mathlib `BoundarylessManifold`, or a model with `ModelWithCorners.Boundaryless`), and
  the half-line `[0, ∞)` shows that they fail otherwise (§1.4). The space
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
- Collapse the rationals of `ℝ` to one point and keep the irrationals apart. A function on the
  quotient with smooth pullback is constant on the dense set `ℚ`, hence constant, so the initial
  topology is indiscrete; the complement of the class of an irrational is quotient-open, so the
  criterion fails and the two topologies differ.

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

A *chart* of an open `U ⊆ S` is a topological embedding `e : U → ℝⁿ` such that the germs at
each point of the smooth functions on `U` are exactly the germs of `F ∘ e` with `F` smooth on
`ℝⁿ`; `Suggested.lean` states it as `SikorskiSpace.IsChart`, and a subcartesian space is one
covered by charts.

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

Define integral curves of a derivation `X` of a subcartesian space through `x ∈ S`: continuous
curves `c : J → S` on an interval `J ∋ 0` with `c(0) = x` such that, for every `f ∈ C∞(S)` and
every `t ∈ J`, `f ∘ c` has derivative `(Xf)(c(t))` at `t` within `J` (Mathlib `HasDerivWithinAt`,
which depends only on the values on `J`). At an endpoint of `J` this is a one-sided derivative,
and on `J = {0}` every number is a derivative within `J`, so the constant curve at `x` is an
integral curve; Mathlib's `derivWithin`, which is `0` there, would instead force `Xf(x) = 0`.
Prove:

- through every point there is a unique maximal integral curve; its domain is an interval
  containing `0`, which need not be open and may be `{0}` (Śniatycki, Theorem 3.2.1, p. 32);
- define vector fields (Conventions 4; Śniatycki, Definition 3.2.2, p. 34) and their local flows
  `exp(tX)`, which are local diffeomorphisms;
- on a locally closed subcartesian space, a derivation is a vector field exactly when every
  maximal integral curve has an open domain (Śniatycki, Proposition 3.2.6, p. 35), and the local
  closedness cannot be dropped (Śniatycki, Example 3.2.7, p. 37);
- on a manifold without boundary every derivation of `C∞` is a vector field, with the flow of
  Mathlib's integral curves, whose domain is open and on which it is jointly smooth (Tau Ceti
  `TauCeti.isOpen_flowDomain`, `TauCeti.contMDiffOn_flowOf`). With boundary this fails: `d/dx` on
  the half-line manifold `[0, ∞)` has maximal integral curve `t ↦ t` through `0`, defined only
  for `t ≥ 0`.

*Needs:* §1.3; Mathlib `HasDerivWithinAt`, `IsPicardLindelof`, `ODE_solution_unique`,
`IsMIntegralCurve`, `BoundarylessManifold`; Tau Ceti `TauCeti.isOpen_flowDomain`,
`TauCeti.contMDiffOn_flowOf`.

**Checks.**
- `d/dx` on `[0, ∞)` is a derivation and not a vector field: its maximal integral curve through
  `0` has domain `[0, ∞)` (Śniatycki, Example 3.2.3, p. 34). `x d/dx` is a vector field with
  flow `x ↦ eᵗx`.
- On the differential subspace `ℚ ⊆ ℝ`, differentiating local smooth extensions is well defined,
  since `ℚ` is dense, and gives a derivation `D` with `D(x) = 1`. Every continuous curve from an
  interval into `ℚ` is constant, so every maximal integral curve of `D` has domain `{0}`.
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
because the structure is locally induced. The manifold structure of `N` is without boundary:
otherwise `[0, ∞)` would be an immersed submanifold of `ℝ` with full tangent spaces, and not open
in the orbit `ℝ` of `∂_x`. For a manifold `S` these are the connected injectively immersed
submanifolds. Prove:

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

A *Poisson structure* on a differential space `S` is a Poisson bracket on the algebra `C∞(S)`:
a term `P : TauCeti.PoissonBracket ℝ C∞(S)`, an alternating biderivation satisfying the Jacobi
identity, with `{f, g} = P f g`. Tau Ceti's `PoissonBracket` is a term rather than a class, so one
space may carry several brackets and local Lie algebra instances can be built from it. Its
derivation `P f` is `{f, ·}`. Define:

- the Hamiltonian derivation `X_f = {·, f} = −P f` (Conventions 5) and the map `f ↦ X_f`, which
  is a Lie algebra antihomomorphism: `TauCeti.PoissonBracket.map_apply`, `P {f, g} = ⁅P f, P g⁆`,
  reads `X_{{f, g}} = −[X_f, X_g]`;
- the bivector `π_x` on `T*_x S`, well defined because `{𝔪_x², C∞(S)} ⊆ 𝔪_x`, and
  `π♯ : T*_x S → T_x S`; the rank of `π` at `x`;
- Poisson maps, the smooth `φ : S → R` whose pullback `C∞(R) → C∞(S)` is a
  `TauCeti.PoissonBracket.IsPoissonHom`, and Casimirs, the `f` with `P f = 0`;
- locality: `{f, g}` near `x` depends only on `f` and `g` near `x`, for subcartesian `S`.

A symplectic manifold with Tau Ceti's bracket is a Poisson differential space, and its
Hamiltonian derivation of `f` is the derivation of Tau Ceti's Hamiltonian vector field.

*Needs:* §1.3; Mathlib `Derivation`; Tau Ceti `TauCeti.PoissonBracket`,
`TauCeti.PoissonBracket.map_apply`, `TauCeti.PoissonBracket.IsPoissonHom`,
`TauCeti.SmoothTwoForm.poissonBracket`, `TauCeti.SmoothTwoForm.hamiltonianVectorField`,
`TauCeti.SmoothTwoForm.IsNondegenerate.poissonBracket_jacobi`,
`TauCeti.SmoothTwoForm.poissonBracket_eq_mvfderiv`.

**Checks.**
- `ℝ²` with `{x, y} = 1`: `X_y(x) = {x, y} = 1` and `X_y(y) = 0`, so `X_y = ∂_x`, and
  `X_x = −∂_y`; in Tau Ceti's convention `P x y = 1` while `X_x(y) = −1`.
- On so(3)* ≅ ℝ³ with the positive Lie–Poisson bracket `{x₁, x₂} = x₃` (cyclically),
  `|x|²` is a Casimir and `π` has rank 2 off the origin and rank 0 at it.

### 2.2 Poisson subspaces and Poisson quotients

Prove:

- if `S` is a locally closed subcartesian Poisson differential space, `C ⊆ S` is closed and the
  ideal `N(C)` of functions vanishing on `C` is a Poisson ideal, then `C` carries a unique Poisson
  structure making the inclusion a Poisson map, `{f|_C, g|_C} = {f, g}|_C`: it is
  `TauCeti.PoissonBracket.quotient` by `N(C)`, transported along `C∞(C) = C∞(S)/N(C)` (§1.2's
  extension from closed sets) with `TauCeti.PoissonBracket.congr`;
- if a group acts on a Poisson differential space by Poisson diffeomorphisms, the quotient
  structure of §1.1 on the orbit space consists of the invariant smooth functions, which are
  closed under the bracket, and the orbit space is a Poisson differential space with Poisson
  projection, its bracket being `TauCeti.PoissonBracket.restrict` to the invariant subalgebra
  (Arms–Cushman–Gotay, equation (2), p. 35).

*Needs:* §1.2, §2.1; Tau Ceti `TauCeti.PoissonBracket.quotient`,
`TauCeti.PoissonBracket.restrict`, `TauCeti.PoissonBracket.congr`.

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

Layer 1; LieGroupoidsPoisson §G4.1, §G4.5 for §2.5 only; Tau Ceti's algebraic Poisson brackets
and its symplectic Poisson bracket for §§2.1–2.2.

## Layer 3: Orbit spaces of proper actions

### 3.1 Hilbert's finiteness theorem for compact groups

Let `K` be a compact group acting continuously and linearly on a finite-dimensional real vector
space `V`. Prove that the algebra `ℝ[V]^K` of invariant polynomials is finitely generated, by
homogeneous elements (Pflaum, Theorem 4.4.2 and its proof, pp. 162–163). Route: the Haar average
on each finite-dimensional space of homogeneous polynomials of degree `d` is a projection onto
the invariants (Tau Ceti `ContRepresentation.haarAverageMap`), and the resulting Reynolds
operator `R : ℝ[V] → ℝ[V]^K` preserves each space of homogeneous polynomials of degree `d` and
is `ℝ[V]^K`-linear. It can lower the degree of an inhomogeneous polynomial: for `ℤ₂` acting on
`ℝ` by `−1`, `R(1 + x) = 1`. The ideal of `ℝ[V]`
generated by the *homogeneous* invariants of positive degree is generated by finitely many of them,
`p₁, …, p_k` (Hilbert's basis theorem). A homogeneous invariant `p` of degree `d > 0` lies in this
ideal, `p = Σ rⱼ pⱼ`; replacing each `rⱼ` by its homogeneous component of degree `d − deg pⱼ`, and
by `0` when `deg pⱼ > d`, keeps the identity, and applying `R` gives `p = Σ R(rⱼ) pⱼ` with each
`R(rⱼ)` a homogeneous invariant of degree `d − deg pⱼ < d`. Induction on the degree finishes;
constants are treated separately. Homogeneity matters: for `ℤ₂` acting on `ℝ` by `−1`, `x²` and
`1 + x²` are invariants of positive degree whose difference is `1`, so the ideal generated by all
invariants of positive degree is `ℝ[x]`. Homogeneous invariants of positive degree vanish at `0`
and cannot generate it, so the argument needs the ideal generated by the homogeneous ones, which is
proper.

In `Suggested.lean` invariance of a polynomial is `IsInvariantPoly` and the theorem is
`exists_finset_isHomogeneous_generators_of_isInvariantPoly`.

*Needs:* Mathlib `MvPolynomial.isNoetherianRing`, `MvPolynomial.IsHomogeneous`,
`MvPolynomial.homogeneousComponent`, `Algebra.adjoin`; Tau Ceti `ContRepresentation.haarAverageMap`,
`ContRepresentation.isProj_haarAverageMap`, `TauCeti.haarProb`.

**Checks.**
- `ℤ₂` acting on `ℝ²` by `−1`: `x², xy, y²` is a minimal Hilbert basis, with the single relation
  `(x²)(y²) = (xy)²`.
- For finite `K` the theorem is Noether's, at the pin as
  `Representation.exists_finset_adjoin_eq_symmetricAlgebraInvariants` for the symmetric algebra,
  applied to the contragredient representation on `V*`; the route above must agree with it.
- The circle acting on `ℂ²` with weights `(1, −1)`: `|z₁|², |z₂|², Re(z₁z₂), Im(z₁z₂)`, with the
  relation `Re(z₁z₂)² + Im(z₁z₂)² = |z₁|²|z₂|²`.
- The circle acting on `T*ℝ³ = ℝ³ × ℝ³` by simultaneous rotation about the third axis:
  `x₃, y₃, |y|², x₁y₁ + x₂y₂, x₁² + x₂², x₁y₂ − x₂y₁` (Arms–Cushman–Gotay, p. 44).

### 3.2 The Hilbert map

For a Hilbert map `σ : V → ℝᵏ` of a compact `K` (Conventions 7), for any Hilbert basis, homogeneous
or not, prove:

- `σ` separates `K`-orbits (an averaged uniform polynomial approximation of a continuous function
  separating two disjoint orbits is an invariant polynomial separating them);
- `σ` is proper, since `|v|²` for a `K`-invariant inner product is a polynomial in `σ`;
- the induced map `V/K → ℝᵏ` is a homeomorphism onto the closed set `σ(V)` (Pflaum, Theorem 4.4.3,
  last assertion, p. 163; Sjamaar–Lerman, Example 6.4, p. 406);
- `σ(V)` and the image of every semialgebraic `K`-invariant subset of `V` are semialgebraic
  (Tarski–Seidenberg, Tau Ceti `TauCeti.IsSemialgebraic.image_eval` with the instance
  `TauCeti.HasSemialgebraicProjections ℝ`).

The first three items are `hilbertMap_eq_iff`, `isProperMap_hilbertMap` and
`isClosedEmbedding_hilbertMap_quotient` of `Suggested.lean`, for the orbit relation of
`linearAction ρ`. Two Hilbert bases are polynomial in each other, so separation, properness and
the embedding transport between them; Michor, Lemma 3.2(1)–(3), pp. 11–12, proves all three for
any finite generating system.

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
   function in `C∞(ℝᵏ)`. Route, by induction on `k`, starting from the constants for `k = 0`:
   write the series as `Σₘ tᵐ Φₘ(x)` with `t` the last coordinate and `Φₘ` a series in
   `x ∈ ℝᵏ⁻¹`, realize each `m! Φₘ` by a smooth `aₘ` on `ℝᵏ⁻¹` by induction, and apply Tau Ceti's
   Borel lemma with parameters, `TauCeti.exists_contMDiff_iteratedDeriv_fst_eq`, with parameter
   manifold `ℝᵏ⁻¹` and support bound `1`, to obtain `f` with `∂ₜᵐ f(0, x) = aₘ(x)` for all `m` and
   `x`; differentiating in `x` gives all mixed derivatives at `0`. The Taylor-series API describes
   the derivatives of given functions and does not replace this step: the series `Σ m! tᵐ` has
   radius of convergence `0`.
2. *Formal Schwarz*: for a homogeneous Hilbert basis `σ`, let `σ'` be its members of positive
   degree; they still generate
   `ℝ[V]^K`, since the others are constants. The Taylor series at `0` of every `f ∈ C∞(V)^K` is
   `Φ ∘ σ'` for a formal power series `Φ` in the coordinates of `σ'`, because each homogeneous
   part is an invariant polynomial (§3.1) and each member of `σ'` vanishes at `0` (Michor,
   Corollary 2.10, p. 10); with (1) there is `F₀ ∈ C∞(ℝᵏ)`, independent of the coordinates of the
   constant members, such that `f − F₀ ∘ σ` is flat at `0`.
3. *Density*: smooth functions on `V` are limits, uniformly with all derivatives on compact sets,
   of polynomials; averaging over `K` shows that `σ*C∞(ℝᵏ) ⊇ ℝ[V]^K` is dense in `C∞(V)^K` for the
   topology of uniform convergence of all derivatives on compact sets (Field, Remark 6.6.3,
   p. 217; Michor, 3.7(3), p. 16). This is the topology `ContMDiffMap.weakWhitneyTopology` of
   Tau Ceti, which is complete.
4. *Whitney jets on compact sets*: for compact `A ⊆ ℝⁿ`, every Whitney jet of infinite order on
   `A` is the family of restrictions to `A` of the partial derivatives of a function in `C∞(ℝⁿ)`
   (Michor, 3.4, pp. 13–14, after Tougeron, pp. 68–78). A Whitney jet is a family `(F_α)` of
   continuous functions on `A`, indexed by multi-indices, such that for all `m` and all
   `|α| ≤ m` the remainders `F_α(y) − Σ_{|β| ≤ m − |α|} F_{α+β}(x) (y − x)^β / β!` are
   `o(|y − x|^{m − |α|})` as `|y − x| → 0`, uniformly for `x, y ∈ A`. For `A = {0}` this is (1).
   This is the case `U = ℝⁿ`, `E = ℝ`, `A` compact of Whitney's extension theorem,
   DifferentialGeometry §1.6: for compact `A`, uniformity on the compact subsets of `A` is
   uniformity on `A`. Nothing is proved here beyond that specialization.

*Needs:* §3.1, §3.2; DifferentialGeometry §1.6; Mathlib `ContDiff`, `iteratedFDeriv`,
`HasFTaylorSeriesUpToOn`; Tau Ceti
`ContRepresentation.haarAverageMap`, `TauCeti.exists_contMDiff_iteratedDeriv_fst_eq`,
`ContMDiffMap.weakWhitneyTopology`, `ContMDiffMap.completeSpace_weakWhitney`.

**Checks.**
- `ℤ₂` on `ℝ`: the Taylor series of an even smooth function has only even powers, and is a
  formal power series in `x²`; for the Hilbert basis `(1, x²)`, `σ' = (x²)`.

### 3.4 Schwarz's theorem

For `K`, `V` and a Hilbert map `σ` as in §3.2, prove that every `K`-invariant smooth function on
`V`, or on a `K`-invariant open subset `U ⊆ V`, is `F ∘ σ` for some smooth `F` on `ℝᵏ`, respectively
on an open neighbourhood of `σ(U)` (Schwarz 1975; statement as in Field, Theorem 6.6.1, p. 217,
and Pflaum, Theorem 4.4.3, p. 163), for every Hilbert basis. Both forms are headlines of
`Suggested.lean`, `exists_contDiff_eq_comp_hilbertMap` and `exists_contDiffOn_eq_comp_hilbertMap`.
The second follows from the first by localization. For each orbit `K·x ⊆ U` take a smooth
invariant cutoff `χ` supported in `U` and equal to `1` on an invariant open neighbourhood `U_x`
of `K·x` (a bump averaged over `K`, using compactness of the orbit), and apply the global theorem
to `χf`, extended by `0`, to get `F_x`. By §3.2, `σ(U_x)` is open in `σ(V)`; choose open
`W_x ⊆ ℝᵏ` with `W_x ∩ σ(V) = σ(U_x)`, and glue the `F_x` with a partition of unity on
`W = ⋃ W_x` subordinate to the `W_x`; on `σ(U)` every `F_x` that is used equals `f ∘ σ⁻¹`, since
`σ` separates orbits. The lift need not extend to `ℝᵏ`: for the sign action on `ℝ ∖ {0}`, the
invariant `1/x²` is `1/t` on `t > 0`, with no continuous extension to `t = 0`.

The proof is Schwarz's as presented in Michor, *Isometric actions of Lie groups and invariants*,
Chapter 3, pp. 11–33, after Poénaru; every step below is a target here, with the locator of its
statement and proof there.

*Reduction to a compact Lie group.* The group `K` is any compact group acting continuously through
`ρ : K → GL(V)`. Its image `ρ(K)` is compact, hence closed in `GL(V)`, hence an embedded Lie
subgroup (Cartan's theorem, Tau Ceti `TauCeti.Lie.isEmbeddedLieSubgroup_of_isClosed`), acting
smoothly by matrices. The orbits, invariant polynomials, smooth invariants and fixed vectors of `K`
and of `ρ(K)` coincide, so it suffices to treat a compact Lie group `K ⊆ O(V)` for a `K`-invariant
inner product, and the conclusion holds for the original `K`. The reduction is needed because the
slice theorem concerns Lie groups: the product of countably many copies of `ℤ/2`, acting on `ℝ`
through its first factor, is compact, totally disconnected and not discrete, so it is not a Lie
group.

Route:

1. *Reductions.* By §3.3(3), `σ*C∞(ℝᵏ)` is dense in `C∞(V)^K`, so the claim is that it is closed
   (Michor, 3.7(3), p. 16). The statement does not depend on the Hilbert basis, since any two are
   polynomial in each other: a lift for one composed with the change of generators is a lift for
   the other, and for the open version the domain of the lift is replaced by its inverse image
   under the change of generators. So the generators may be taken homogeneous of positive degree
   (3.7(4), p. 16), as in the rest of the route. By §3.3(2) and Borel's lemma it suffices to show
   that every invariant function flat at `0` is `F ∘ σ` with `F` flat at `0` (Lemma 3.11,
   pp. 17–18).
2. *Fixed vectors as parameters* (Lemma 3.10, p. 17). Write `V = E ⊕ W` with `E = V^K` and
   `W = E^⊥`, whose only fixed vector is `0`; the coordinates of `E` with a Hilbert basis `σ_W` of
   `W` form a Hilbert basis of `V`. If `σ_W*` maps `C∞(ℝᵐ)` onto `C∞(W)^K`, then `(id_E, σ_W)*`
   maps `C∞(E × ℝᵐ)` onto `C∞(E × W)^K`. This is the step that needs joint smoothness in the
   parameters: solving for each `u ∈ E` separately gives no regularity in `u`. For the reflection
   `(u, w) ↦ (u, −w)` of `ℝ × ℝ`, with `σ_W = w²`, the zero function is `F_u ∘ σ_W` for
   `F_u(t) = 1_{u > 0} exp(−1/t²)` when `t < 0` and `F_u(t) = 0` when `t ≥ 0`, smooth in `t` for
   each `u` and discontinuous in `u`. It uses three functional-analytic inputs, all
   targets here, with `C∞(X)` the Fréchet space of the topology of §3.3(3):
   (a) for open `X ⊆ ℝᵃ` and `Y ⊆ ℝᵇ`, `C∞(X) ⊗̂_π C∞(Y) ≅ C∞(X × Y)` canonically (Trèves,
   Theorem 51.6, (51.4)), and the same with the closed subspace `C∞(ℝ; 0)` of functions flat at
   `0` as the first factor and the functions flat along `0 × Y` as the result;
   (b) the completed projective tensor product of two continuous linear surjections of Fréchet
   spaces is surjective (Trèves, Proposition 43.9, with the open mapping theorem);
   (c) the Haar average `f ↦ ∫_K f ∘ g dg` is a continuous projection of `C∞(Y)` onto `C∞(Y)^K`,
   and `id ⊗̂` of it projects `C∞(X) ⊗̂_π C∞(Y)` onto `C∞(X) ⊗̂_π C∞(Y)^K`, which (a) identifies
   with `C∞(X × Y)^K`.
   The completed tensor product, its `map` of continuous linear maps and its Fréchet completeness
   are NoncommutativeGeometry §N1.Tensor's. The proof of (a) identifies both sides with the
   injective tensor product, which needs that `C∞(X)` is nuclear (Trèves, Theorem 51.5 and its
   Corollary), proved here with SpectralManifolds §3.6's nuclear Fréchet interface and its
   closed-subspace criterion, and Grothendieck's theorem that the projective and injective
   topologies agree when one factor is nuclear (LocallyConvexDuality §5.2). The open mapping
   theorem in (b) is SpectralManifolds §3.2's. SpectralManifolds §10.6 proves (a) only for the
   compact manifolds of geometric triples, so (a) for open subsets of Euclidean spaces is proved
   here.
3. *Polar coordinates* (3.12–3.14, pp. 18–24). With `φ(t, θ) = tθ` on `ℝ × S^{n−1}`, invariant
   functions on `V` flat at `0` correspond to functions on `ℝ × S^{n−1}` flat along `0 × S^{n−1}`
   and invariant under `K` and under `(t, θ) ↦ (−t, −θ)` (3.12–3.13). With `dᵢ = deg σᵢ`,
   `B(t, y) = (t², (t^{dᵢ} yᵢ)ᵢ)` and `A(t, y) = (−t, ((−1)^{dᵢ} yᵢ)ᵢ)`, every `A`-invariant
   function on `ℝ × ℝᵏ` flat along `0 × ℝᵏ` agrees on `ℝ × σ(S^{n−1})` with `H ∘ B` for some `H`
   flat at `0` (Lemma 3.14). Its proof uses Whitney's extension theorem for Whitney jets of
   infinite order on a compact set, the equivalence on a 1-regular compact set of the Whitney jet
   norms with the sup norms of the derivatives (3.4–3.5, pp. 13–15, after Tougeron), and the
   multivariate Faà di Bruno formula (3.6, pp. 15–16; Mathlib `HasFTaylorSeriesUpToOn.comp`).
   Whitney's extension theorem is DifferentialGeometry §1.6, in the compact scalar case of
   §3.3(4). Two steps of the source's proof need repair. In the
   proof that `L = B([−1, 1] × Δ)` is 1-regular (p. 22), the rescaled coordinates `s^{−dᵢ/2} y'ᵢ`
   are undefined when `t' = 0`; there `y' = 0`, and the segment from `(t, y')` to `(t', y')` lies
   on the axis `ℝ × {0}`, which meets `L` in `[0, 1] × {0}`. The final `H` of p. 24, defined
   piecewise as the Whitney extension on `B([−1, 1] × σ(S^{n−1}))` and as `h ∘ B⁻¹` outside, is not
   smooth as stated; instead put `H' = χ H + (1 − χ) h ∘ β₀`, where `β₀(t, y) = (t^{1/2},
   (t^{−dᵢ/2} yᵢ)ᵢ)` for `t > 0` and `χ` is a smooth function of the first coordinate, `1` for
   `t ≤ 1/2` and `0` for `t ≥ 1`. On `B(ℝ × σ(S^{n−1}))` with `1/2 ≤ t ≤ 1` both `H` and `h ∘ β₀`
   have the prescribed values, so `B*H' = h` on `ℝ × σ(S^{n−1})`, and `H'` is flat at `0`.
4. *Induction on the group* (3.15–3.21, pp. 25–32). Order compact Lie groups by dimension and then
   by number of components, and assume the theorem for all smaller groups and all their
   representations, and that `V^K = 0`. *Key lemma* (3.15, p. 25): `σ*C∞(ℝᵏ ∖ {0})` is
   `C∞(V ∖ {0})^K`. At `p ≠ 0` the stabilizer `K_p` is a proper closed subgroup, hence smaller.
   Take a linear slice `S` at `p` (SmoothBundlesConnections §B1.4; Tau Ceti
   `TauCeti.exists_isLinearSlice_of_finiteDimensional`): a `K_p`-invariant open neighbourhood of
   `p` in the affine space `p + N`, where `N` is the normal space to the orbit with its
   representation of `K_p`, identified with `N` by `p ↦ 0`. The restriction of `f` to `S` is defined
   only on the slice, not on all of `N`: shrink `S` to a smaller ball about `p` and multiply by a
   `K_p`-invariant cutoff that is `1` near `p` and supported in `S`, which gives a `K_p`-invariant
   smooth function on `N` agreeing with `f` near `p`. By induction it is `α ∘ τ` for a *minimal*
   homogeneous Hilbert basis `τ = (τ₁, …, τₛ)` of `N` (pp. 27–28).
   *Re-expression* (Lemma 3.20, pp. 30–31, for the slice invariants `τ` on `N` and with all outer
   germs taken at `ν(p)`, not at `0`): the germs at `p` of the components of `τ` are smooth
   functions of the germs at `p` of the restriction `ν` of `σ` to the slice. Write
   `ν − ν(p) = A(τ)` with `A : ℝˢ → ℝᵏ` polynomial. *Glaeser's lemma* (3.19, p. 29): the image of
   `C∞(ℝᵏ)` under `F ↦ Taylor series at p of F ∘ ν` is closed in the formal power series at `p`,
   for the topology of coefficientwise convergence. Prove it algebraically, not by the duality of
   the source: by §3.3(1) the Taylor series of `F` at `ν(p)` is arbitrary, and by the Faà di Bruno
   formula the map is formal substitution of the centred series of `ν − ν(p)`, each output
   coefficient being a finite linear combination `⟨r_β, a⟩` of the input coefficients `a`. A series
   `j` in the closure satisfies every finite linear relation `Σ λ_β r_β = 0` in the form
   `Σ λ_β j_β = 0`, since the image of the map to finitely many output coefficients is a subspace
   of a finite-dimensional space, hence closed. So `r_β ↦ j_β` is a well-defined linear functional
   on the span of the rows; extend it to all finitely supported rows (Mathlib
   `LinearMap.exists_extend`), and its values on the basis vectors are input coefficients `a` with
   substitution `j`, realized by §3.3(1). Glaeser's lemma, with the density of `ν*C∞(ℝᵏ)` in the
   `K_p`-invariant functions on a compact slice (§3.3(3) on the tube `K·S`, whose invariant
   functions are the `K_p`-invariant functions on `S`) and the continuity of the Taylor map,
   writes each `τᵢ` formally as a power series `Lᵢ + O(2)` in `ν − ν(p)`; minimality of `τ`, in the
   form of Lemma 3.18 (p. 28: a homogeneous generating system is minimal exactly when it is a basis
   of `ℝ[N]₊^{K_p} / (ℝ[N]₊^{K_p})²`), gives `DL(0) ∘ DA(0) = id` on `ℝˢ`, so `A` is an immersion at
   `0`, and the inverse function theorem (Mathlib `HasStrictFDerivAt.toOpenPartialHomeomorph`)
   gives it a smooth local left inverse near `0`, not a local inverse, which expresses `τ` through
   `ν`. *Gluing* (p. 28): the set `σ(K·S)` is open in `σ(V ∖ {0})` but in general not in `ℝᵏ`;
   take open sets `Uₚ ⊆ ℝᵏ ∖ {0}` with `Uₚ ∩ σ(V) = σ(K·S)` and the local solutions on them, and
   glue with a partition of unity on `ℝᵏ ∖ {0}` subordinate to the `Uₚ` and to the complement of
   the closed set `σ(V)`, using that `σ` is proper and separates orbits.
   *Corollary 3.16* (pp. 25–26) applies (a)–(c) to `C∞(S^{n−1})`, which is not an open subset of a
   Euclidean space; pass through open sets instead. For `h` on `ℝ × S^{n−1}`, flat along
   `0 × S^{n−1}` and `K`-invariant, pull back along `(t, x) ↦ (t, x/|x|)` to `ℝ × (V ∖ {0})`. By
   the key lemma and (a)–(c), with `X = ℝ` carrying the flat factor `C∞(ℝ; 0)` and `Y` the open
   sets `V ∖ {0}` and `ℝᵏ ∖ {0}`, the pullback is `H ∘ (id × σ)` with `H` on `ℝ × (ℝᵏ ∖ {0})`
   flat along `0 × (ℝᵏ ∖ {0})`. Since `V^K = 0`, `σ(S^{n−1})` is a compact set not containing `0`;
   multiply `H` by a cutoff in the `ℝᵏ` variable that is `1` near `σ(S^{n−1})` and supported away
   from `0`, restrict to `ℝ × σ(S^{n−1})`, and for the `A`-invariant form (b) average over `A`.
   Flatness is preserved throughout. This, the polar coordinates of step 3, and Lemma 3.21
   (p. 32) then show that every invariant function flat at `0` is `F ∘ σ`
   with `F` flat at `0`, which by steps 1–2 proves the theorem for `K` (p. 32).

*Needs:* §1.2, §3.2, §3.3; DifferentialGeometry §1.6; SmoothBundlesConnections §B1.4;
NoncommutativeGeometry §N1.Tensor; SpectralManifolds §3.2, §3.6; LocallyConvexDuality §5.2; Mathlib
`HasStrictFDerivAt.toOpenPartialHomeomorph`, `HasFTaylorSeriesUpToOn.comp`,
`LinearMap.exists_extend`; Tau Ceti `TauCeti.Lie.isEmbeddedLieSubgroup_of_isClosed`,
`TauCeti.exists_isLinearSlice_of_finiteDimensional`, `ContMDiffMap.weakWhitneyTopology`,
`ContRepresentation.haarAverageMap`.

**Checks.**
- `ℤ₂` on `ℝ`: every even smooth function is `F(x²)` with `F` smooth (Whitney's theorem), at the
  pin with parameters as `ContDiff.exists_contDiff_apply_sq_eq`.
- The torus `(S¹)ⁿ` acting on `ℂⁿ` coordinatewise: every invariant smooth function is a smooth
  function of `(|z₁|², …, |zₙ|²)`, at the pin as `ContDiff.exists_contDiff_apply_norm_sq_eq`.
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

Items (1)–(3), with `M/G` Hausdorff and second countable, are the headline
`exists_sikorskiSpace_orbitRel_quotient` of `Suggested.lean`, stated with a chart predicate that
compares germs of smooth functions on both sides; a topological embedding onto a semialgebraic set
does not suffice. The action must be smooth, not only continuous and proper.

*Needs:* §1.1, §1.2, §3.2, §3.4; SmoothBundlesConnections §B1.4; Mathlib `ProperSMul`,
`MulAction.orbitRel.Quotient`; Tau Ceti `TauCeti.exists_isLinearSlice_of_finiteDimensional`,
`TauCeti.BalancedProduct.exists_partialDiffeomorph_smul_of_eventually`,
`TauCeti.IsSemialgebraic`.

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
- Smoothness of the action cannot be dropped. The involution `(x, y) ↦ (x, |x| − y)` of `ℝ²` is a
  continuous proper action of `ℤ₂`. For an invariant smooth `f`, the one-sided `x`-derivatives of
  `f(x, |x| − y)` at `x = 0` are `f_x(0, −y) ± f_y(0, −y)`, so `f_y(0, ·) = 0` and `f` takes the
  same value on the distinct orbits of `(0, 0)` and `(0, 1)`: the invariant smooth functions do not
  separate orbits.

### 3.6 The orbit-type stratification

For a compact Lie group acting smoothly on a manifold without boundary, Orbifolds §3.1 proves that
the orbit-type strata of the orbit space are smooth manifolds forming a locally finite
stratification with the frontier condition, for arbitrary stabilizers; that is consumed here, not
rebuilt. Prove for a proper action:

- `M_H` and `M_(H)` are embedded submanifolds, `M_(H)/G` is a manifold and a differential subspace
  of `M/G` whose induced structure is its manifold structure, and the decomposition of `M/G` into
  the connected components of the `M_(H)/G` is a locally finite stratification satisfying the
  frontier condition, locally trivial (Śniatycki, Theorem 4.3.5, p. 74, and Proposition 4.3.7,
  p. 77; Sjamaar–Lerman, Examples 1.2 and 1.4, pp. 378–379). The stratification statements are
  deduced from the compact case: near `ρ(x)` the tube `G ×_H B`, with `H = G_x` compact acting
  on the slice, identifies `M/G` with `B/H`, and the orbit types of `M/G` with the `G`-conjugacy
  classes of the stabilizers in `B`, each a finite union of `H`-orbit types, to which Orbifolds
  §3.1 applies; only finitely many orbit types meet each compact set (Tau Ceti
  `ProperSMul.exists_finite_forall_exists_stabilizer_smul_mem_of_isCompact`). What is proved here
  is this passage to proper actions, the induced differential structures and local triviality;
- for connected `G`, the strata are the orbits of the family of all vector fields on `M/G`, and the
  orbit-type stratification is the minimal one (Śniatycki, Theorem 4.3.9, p. 79, and Theorem
  4.3.10, p. 80).

*Needs:* §1.5, §3.5; Orbifolds §3.1; SmoothBundlesConnections §B1.4; Tau Ceti
`ProperSMul.exists_finite_forall_exists_stabilizer_smul_mem_of_isCompact`.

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
§B1.4 and Tau Ceti's slice theorem for slices; NoncommutativeGeometry §N1.Tensor,
SpectralManifolds §§3.2, 3.6 and LocallyConvexDuality §5.2 for §3.4; DifferentialGeometry §1.6
for §§3.3–3.4; Orbifolds §3.1 for §3.6
and §§1.4, 2.6 for §3.7; Tau Ceti's semialgebraic projection theorem, Haar averaging, Borel lemma
and closed-subgroup theorem.

## Layer 4: Singular symplectic reduction as Poisson reduction

Throughout, `(M, ω)` is a symplectic manifold (Tau Ceti `TauCeti.SmoothTwoForm`, closed and
nondegenerate), `G` acts properly by symplectomorphisms with equivariant momentum map `μ`
(Tau Ceti's `TauCeti.SmoothTwoForm.IsEquivariantMomentMap`), `Z = μ⁻¹(0)`, `ρ : M → M/G` is the
orbit map and `M₀ = Z/G`. The differential structure of §4.1 and its smooth functions use less:
a smooth proper action and an equivariant momentum map for a smooth two-form, nondegenerate or not,
so that `Z` is closed and invariant. Every bracket, from the Lie quotient in §4.1 on, uses the full
hypotheses.

### 4.1 The reduced differential space

Tau Ceti already has the reduced algebra at every value `c`, with no properness assumption. Let
`Z_c = μ⁻¹(G·c)` be the preimage of the coadjoint orbit of `c`, Tau Ceti's
`orbitPreimageSubMulAction c`, and `Z_c/G` its Mathlib `MulAction.orbitRel.Quotient` with the
quotient topology. Then `TauCeti.SmoothTwoForm.IsEquivariantMomentMap.reducedSmoothFunctions c` is
the algebra of functions on `Z_c/G` induced by smooth invariant functions on `M`; its members are
continuous (`continuous_of_mem_reducedSmoothFunctions`), and, for `ω` symplectic and preserved by
`G`, `levelVanishingLieIdealQuotientEquiv` identifies it with `C∞(M)^G / I_{Z_c}^G`, where
`I_{Z_c}^G` is the ideal of invariant functions vanishing on `Z_c` (Arms–Cushman–Gotay, (3)–(5),
p. 35; Sjamaar–Lerman, Example 1.11, p. 380). At `c = 0`, `Z_0 = Z` and `Z_0/G = M₀`. This section
makes `M₀` a differential space and proves that its smooth functions are that algebra at `c = 0`.

Prove that `ρ(Z)` is closed in `M/G` and that `Z/G → ρ(Z)` is a homeomorphism, and give `M₀` the
differential-subspace structure of `ρ(Z) ⊆ M/G` (§1.1). Prove that a function on `Z/G` is smooth for
this structure exactly when it lies in `reducedSmoothFunctions 0`, and that the identification
respects products. One direction is the definition of the subspace structure. For the other, a
function that near each point is induced by a smooth invariant function is induced by a single one:
if the invariant `Fᵢ` induces `f` on `ρ(Uᵢ ∩ Z)` and `(hᵢ)` is an invariant partition of unity
subordinate to the invariant open cover `(Uᵢ)` (§§1.2, 3.5), then `Σ hᵢFᵢ` induces `f`, each local
lift weighted once by its `hᵢ` (as in the proof of Arms–Cushman–Gotay, Proposition 2, pp. 39–40). So
the local definition of §1.1 agrees with the global one of Arms–Cushman–Gotay, Appendix, p. 49,
where a function on a subvariety is smooth when it is the restriction of a single smooth function.
Conclude that `M₀` is a locally closed subcartesian space (§§1.2, 3.5). None of this uses
nondegeneracy or closedness of `ω`: for the trivial group acting on `ℝ²` with `ω = 0` and `μ = 0`,
`M₀` is the plane with its standard structure. With `M₀` Hausdorff and second countable, this is the
headline `exists_sikorskiSpace_reducedSmoothFunctions` of `Suggested.lean`, stated in that
generality: a Sikorski structure on `Z/G` whose smooth functions are exactly
`reducedSmoothFunctions 0`, are exactly the functions locally induced by smooth invariant functions,
and admit locally closed charts. For `ω` symplectic and preserved by `G`, the orbit space `M/G` with
the bracket of invariant functions is a Poisson differential space (§2.2, quotients). Preservation
is needed: `ℤ₂` acting on `(ℝ², dx ∧ dy)` by `(x, y) ↦ (x, −y)` is proper with the equivariant
momentum map `μ = 0`, yet for the invariant functions `x` and `y²` the bracket `±2y` is not
invariant.

*Needs:* §1.2, §2.2, §3.5; Tau Ceti
`TauCeti.SmoothTwoForm.IsEquivariantMomentMap.reducedSmoothFunctions`,
`TauCeti.SmoothTwoForm.IsEquivariantMomentMap.mem_reducedSmoothFunctions_iff`,
`TauCeti.SmoothTwoForm.IsEquivariantMomentMap.continuous_of_mem_reducedSmoothFunctions`,
`TauCeti.SmoothTwoForm.IsEquivariantMomentMap.levelVanishingLieIdealQuotientEquiv`.

### 4.2 The reduced Poisson bracket

Tau Ceti already has the bracket. For `M` without boundary and `G` preserving `ω`, the invariant
functions vanishing on `Z` form a Lie ideal of the invariant Poisson Lie algebra
(`TauCeti.SmoothTwoForm.IsMomentMap.levelVanishingLieIdeal`), because the bracket of an invariant
function with a function vanishing on `Z` vanishes on `Z` by Noether's theorem
(`TauCeti.SmoothTwoForm.IsMomentMap.poissonBracket_eq_zero_of_smul_invariant_of_eqOn_zero`, for any
set of values; Arms–Cushman–Gotay, Theorem 1, p. 35; Śniatycki, Lemma 6.6.2, p. 132). The reduced
bracket `{f, g}₀ ∘ ρ = {F, G}|_Z`, for any invariant lifts `F, G`, is
`TauCeti.SmoothTwoForm.IsEquivariantMomentMap.reducedPoissonBracket` (`reducedPoissonBracket_mk`), a
Poisson bracket on the reduced algebra
(`reducedSmoothFunctionsPoissonBracket`, a `TauCeti.PoissonBracket`), and
`levelVanishingLieIdealQuotientEquiv_lie` identifies it with the bracket of `C∞(M)^G / I_Z^G`.

Prove, through §4.1's identification, that `M₀` with this bracket is a Poisson differential space
and a Poisson subspace of `M/G` (§2.2): the ideal of functions on `M/G` vanishing on `ρ(Z)` is a
Poisson ideal, the inclusion `ρ(Z) → M/G` is a Poisson map, and the bracket is local (§2.1).

*Needs:* §2.2, §4.1; Tau Ceti `TauCeti.SmoothTwoForm.IsMomentMap.levelVanishingLieIdeal`,
`TauCeti.SmoothTwoForm.IsMomentMap.poissonBracket_eq_zero_of_smul_invariant_of_eqOn_zero`,
`TauCeti.SmoothTwoForm.IsEquivariantMomentMap.reducedPoissonBracket_mk`,
`TauCeti.SmoothTwoForm.IsEquivariantMomentMap.reducedSmoothFunctionsPoissonBracket`,
`TauCeti.SmoothTwoForm.IsEquivariantMomentMap.levelVanishingLieIdealQuotientEquiv_lie`.

### 4.3 Comparison with the strata of HamiltonianReduction

HamiltonianReduction §R3.2 owns the orbit-type pieces `(M₀)_(H) = (Z ∩ M_(H))/G` at `O = {0}`,
their descended symplectic forms `ω_(H)` with the pullback identity `π_(H)* ω_(H) = ι* ω` on
`Z_(H) = Z ∩ M_(H)` (Sjamaar–Lerman, Theorem 2.1, p. 381), and their Poisson compatibility. Tau
Ceti already proves that compatibility for the reduced algebra, on the manifold models `P/W` of
the pieces. Here `P = orbitTypeLevelSubMulAction K d c` is the fixed-stabilizer model: the points
of `μ⁻¹(c)` with stabilizer exactly `K` and `K`-fixed tangent space of dimension `d`, acted on by
`N_{G_c}(K)`, and `W` is the induced Weyl group. The stratum maps are
`j = TauCeti.SmoothTwoForm.IsEquivariantMomentMap.orbitTypeStratumMap`:
`F ∘ j` is smooth for `F` in
`reducedSmoothFunctions` (`contMDiff_comp_orbitTypeStratumMap`), and
`{F₁, F₂}₀ ∘ j = {F₁ ∘ j, F₂ ∘ j}_η` for every nondegenerate two-form `η` on `P/W` whose pullback
to `P` is the restriction of `ω`, when the tangent spaces of `P` are `ker dμ ∩ (TM)^K`
(`reducedPoissonBracket_comp_orbitTypeStratumMap`; Sjamaar–Lerman, Proposition 3.1 and its proof,
p. 388). For σ-compact `G` and `M` they are assembled in
`TauCeti.SmoothTwoForm.IsEquivariantMomentMap.isStratifiedSymplecticSpace_orbitType`: with the
orbit-type decomposition, the reduced algebra and the reduced bracket, the reduced space is a
stratified symplectic space in the sense of `TauCeti.IsStratifiedSymplecticSpace`, which leaves out
paracompactness and the condition on links. This section reads these through §4.1 for the
differential space `M₀`. Prove:

1. restriction maps `C∞(M₀)` into the smooth functions of each piece, by §4.1 and
   `contMDiff_comp_orbitTypeStratumMap`;
2. restriction is a Poisson map, `{f, g}₀|_(M₀)_(H) = {f|, g|}_{ω_(H)}`, by §4.1 and
   `reducedPoissonBracket_comp_orbitTypeStratumMap` at `c = 0`, for each `K` and `d`. Its
   hypotheses concern `P`, before quotienting. The range of the tangent map of `P → M` is
   `ker dμ ∩ (TM)^K` by
   `TauCeti.SmoothTwoForm.IsEquivariantMomentMap.exists_isSmoothEmbedding_coe_orbitTypeLevelSubMulAction_of_sigmaCompactSpace`,
   for boundaryless models of `G` and `M` and σ-compact `M`, which holds because a second
   countable manifold is locally compact. The pullback identity on `P` is §R3.2's
   `π_(H)* ω_(H) = ι* ω` on `Z_(H)`, restricted to `P ⊆ Z_(H)`. The intersection
   `ker dμ ∩ (TM)^K` is not the tangent space of a piece of `M₀`, nor in general of `Z_(H)`: for
   circle translations on `T*S¹` with `μ = p`, `K` is trivial and the intersection is the tangent
   line of the zero section, while the piece is a point; for `SO(3)` on `T*S²`, at a point of the
   zero section with stabilizer `K ≅ SO(2)`, the `K`-fixed part of `ker dμ` is `0`, while `Z_(K)`
   contains the whole zero section;
3. every smooth function on a piece agrees near a given point with the restriction of an element
   of `C∞(M₀)`: extend its pullback from the embedded submanifold `Z_(H)` in a tube
   `G ×_H B`, average over the compact `H`, and cut off (Sjamaar–Lerman, p. 387); hence the
   Hamiltonian vector fields of `C∞(M₀)` span the tangent spaces of the pieces.

*Needs:* §4.1, §4.2; HamiltonianReduction §R3.2; SmoothBundlesConnections §B1.4; Tau Ceti
`TauCeti.SmoothTwoForm.IsEquivariantMomentMap.orbitTypeStratumMap`,
`TauCeti.SmoothTwoForm.IsEquivariantMomentMap.contMDiff_comp_orbitTypeStratumMap`,
`TauCeti.SmoothTwoForm.IsEquivariantMomentMap.reducedPoissonBracket_comp_orbitTypeStratumMap`,
`TauCeti.SmoothTwoForm.IsEquivariantMomentMap.isStratifiedSymplecticSpace_orbitType`,
`TauCeti.SmoothTwoForm.IsEquivariantMomentMap.orbitTypeLevelSubMulAction`,
`TauCeti.SmoothTwoForm.IsEquivariantMomentMap.exists_isSmoothEmbedding_coe_orbitTypeLevelSubMulAction_of_sigmaCompactSpace`,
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
  p. 41, using that `Z` is locally path connected, Corollary 2, p. 41). This needs no flow and no
  stratum carrier, and is stated in `Suggested.lean` for the pinned reduced algebra and bracket
  (`isLocallyConstant_of_reducedSmoothFunctionsPoissonBracket_eq_zero`); the bracket is taken on
  the subalgebra `reducedSmoothFunctions 0`, since off it the unbundled `reducedPoissonBracket` is
  `0`;
- for compact `G`, every connected component of `M₀` contains a unique open stratum, and it is
  connected and dense in that component (Sjamaar–Lerman, Remark 5.10, pp. 404–405, under their
  standing assumption, p. 375, that `M` is connected). For disconnected `M` this follows from the
  connected case: if `G_i ⊆ G` is the stabilizer of a connected component `M_i` of `M`, then
  `(Z ∩ G·M_i)/G = (Z ∩ M_i)/G_i`, a reduced space of `M_i`;
- for compact `G`, connected `M`, proper `μ` and `Z ≠ ∅`, the reduced space `M₀` is connected, and
  it has a unique open piece, which is connected and dense (Sjamaar–Lerman, Theorem 5.9, p. 403).
  Connectedness of `M₀` is Kirwan's theorem (Sjamaar–Lerman, Remark 5.8, p. 403), at the pin for
  compact connected groups as
  `TauCeti.IsRootPlaneDecomposition.isPreconnected_preimage_coe_chamberMap_singleton`. Apply it to
  the identity component `G⁰`, which has the same Lie algebra and momentum map: its chamber map is
  proper, since the `G⁰`-saturation of a compact subset of the closed chamber is compact and `μ` is
  proper, and its fibre over `0` is `Z`; then `Z/G` is a continuous image of the connected `Z`.
  Without the hypotheses the conclusion can fail: for the trivial group on two points, or for
  `μ = 1` on a point with trivial `S¹` action, where `Z` is empty. It need not fail for
  disconnected `M`: for `ℤ/2` exchanging two points with `μ = 0`, the reduced space is a point. The
  componentwise statement above holds in general.

*Needs:* §4.4; HamiltonianReduction §R3.1, §R3.2; Tau Ceti
`TauCeti.IsRootPlaneDecomposition.isPreconnected_preimage_coe_chamberMap_singleton`.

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
  its leaves are the connected components of the coadjoint orbits of the identity component `G⁰`
  (§2.5). For `O(2)` the full coadjoint orbit of `1` is `{−1, 1}`, while the Lie algebra is abelian
  and the leaves are points.

## Scope and ownership

This roadmap owns Sikorski differential spaces and their subcartesian theory (Layer 1; see
Śniatycki, Chapters 2–4, for background), Poisson differential spaces with their leaves (Layer 2),
Hilbert's finiteness theorem for compact groups, Hilbert maps and Schwarz's theorem, the
differential structure of the orbit space of a proper action and the passage of its orbit-type
stratification from compact to proper actions (Layer 3), and the singular symplectic quotient as a
differential space, with its identification with the pinned reduced Poisson algebra and of its
leaves (Layer 4).

- **HamiltonianReduction.** §R3.2 owns singular reduction: the orbit-type pieces and strata of
  `μ⁻¹(O)/G`, their descended forms, their frontier condition and Poisson compatibility and their
  stratified charts; §R3.1 owns the local normal form. This roadmap consumes them at `O = {0}`
  and does not rebuild them. Tau Ceti already has the reduced Poisson algebra `C∞(M)^G / I_Z^G`
  with its bracket and its restriction to the strata, which this roadmap does not rebuild either.
  What it adds is the Sikorski differential space `M₀` with its subcartesian structure, built from
  the invariant theory of Layer 3, the proof that its smooth functions and bracket are the pinned
  ones (§§4.1–4.2), §4.3's reading of §R3.2's strata through it, and the leaves (§4.4). Reduced
  spaces at a
  nonzero locally closed coadjoint orbit `O` are reduced spaces at zero of `M × O⁻` by
  §R3.0b's shifting, and the statements of Layer 4 apply to them in that form.
- **LieGroupoidsPoisson** owns Poisson bivectors, the Schouten bracket, linear Poisson structures
  and the leaves of smooth Poisson manifolds (§§G4.1–G4.6); §2.5 only compares.
- **FormalConnectionsOpers §7.1** defines algebraic Poisson brackets on `k`-algebras with their
  cotangent Lie–Rinehart algebroids; this roadmap uses neither, and takes its algebraic brackets
  from Tau Ceti's `TauCeti.PoissonBracket`.
- **Orbifolds** owns presentations, the coarse diffeology of quotients with finite stabilizers,
  and the orbit-type stratification of the orbit space of a compact Lie group action (§3.1);
  §3.6 passes from it to proper actions and §3.7 compares. Mathlib owns diffeology.
- **NoncommutativeGeometry §N1.Tensor** owns completed projective tensor products,
  **SpectralManifolds §3.6** nuclear Fréchet spaces and §3.2 the open mapping theorem, and
  **LocallyConvexDuality §5.2** the agreement of the projective and injective tensor products
  with a nuclear factor. **DifferentialGeometry §1.6** owns Whitney's extension theorem; §3.3(4)
  uses its compact, scalar-valued case. §3.4 proves the nuclearity of `C∞(X)` and the identification
  `C∞(X) ⊗̂_π C∞(Y) ≅ C∞(X × Y)` for open subsets of Euclidean spaces, which SpectralManifolds
  §10.6 gives only for the manifolds of geometric triples.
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
- Calculus, further: `HasStrictFDerivAt.toOpenPartialHomeomorph`, `HasFTaylorSeriesUpToOn.comp`.
- Algebra: `Subalgebra`, `Derivation`, `Ideal.Cotangent`, `Module.Dual`, `Module.finrank`,
  `MvPolynomial.isNoetherianRing`, `MvPolynomial.IsHomogeneous`,
  `MvPolynomial.homogeneousComponent`, `Algebra.adjoin`.
- Actions and diffeology: `ProperSMul`, `MulAction.orbitRel.Quotient`, `DiffeologicalSpace`,
  `Diffeology.DSmooth`.

### From Tau Ceti

- Hadamard's lemma: `hadamardFactor`, `ContDiff.sub_eq_hadamardFactor_apply`,
  `ContDiff.contDiff_hadamardFactor`.
- Algebraic Poisson brackets: `TauCeti.PoissonBracket`, `TauCeti.PoissonBracket.map_apply`,
  `TauCeti.PoissonBracket.IsPoissonHom`, `TauCeti.PoissonBracket.quotient`,
  `TauCeti.PoissonBracket.restrict`, `TauCeti.PoissonBracket.congr`.
- Singular reduction, in namespace `TauCeti.SmoothTwoForm.IsEquivariantMomentMap`:
  `reducedSmoothFunctions`, `mem_reducedSmoothFunctions_iff`,
  `continuous_of_mem_reducedSmoothFunctions`, `reducedPoissonBracket`, `reducedPoissonBracket_mk`,
  `reducedSmoothFunctionsPoissonBracket`, `levelVanishingLieIdealQuotientEquiv`,
  `levelVanishingLieIdealQuotientEquiv_lie`, `orbitTypeStratumMap`,
  `contMDiff_comp_orbitTypeStratumMap`, `reducedPoissonBracket_comp_orbitTypeStratumMap`,
  `isStratifiedSymplecticSpace_orbitType`; and `TauCeti.IsStratifiedSymplecticSpace`,
  `TauCeti.SmoothTwoForm.IsMomentMap.levelVanishingLieIdeal`,
  `TauCeti.SmoothTwoForm.IsMomentMap.poissonBracket_eq_zero_of_smul_invariant_of_eqOn_zero`.
- Kirwan's theorem:
  `TauCeti.IsRootPlaneDecomposition.isPreconnected_preimage_coe_chamberMap_singleton`.
- Proper actions and Lie groups: `TauCeti.exists_isLinearSlice_of_finiteDimensional`,
  `TauCeti.BalancedProduct.exists_partialDiffeomorph_smul_of_eventually`,
  `ProperSMul.exists_finite_forall_exists_stabilizer_smul_mem_of_isCompact`,
  `TauCeti.Lie.isEmbeddedLieSubgroup_of_isClosed`.
- Smooth functions: `TauCeti.exists_contMDiff_iteratedDeriv_fst_eq`,
  `ContMDiffMap.weakWhitneyTopology`, `ContMDiffMap.completeSpace_weakWhitney`, and for Checks
  `ContDiff.exists_contDiff_apply_sq_eq`, `ContDiff.exists_contDiff_apply_norm_sq_eq`,
  `Representation.exists_finset_adjoin_eq_symmetricAlgebraInvariants`.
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
- §3.1: for a compact Lie group acting smoothly on a manifold without boundary, the orbit-type
  strata of the orbit space are smooth manifolds forming a locally finite stratification with the
  frontier condition, with arbitrary stabilizers.

### From NoncommutativeGeometry

- §N1.Tensor: the completed projective tensor product of Hausdorff locally convex spaces over
  `ℝ`, its `map` of continuous linear maps and its Fréchet completeness for Fréchet factors.

### From SpectralManifolds

- §3.2: the open mapping theorem for F-spaces, in particular for Fréchet spaces over `ℝ`.
- §3.6: the nuclear Fréchet interface over `ℝ`, independence of the seminorm family, and the
  closed-subspace criterion for nuclearity.

### From DifferentialGeometry

- §1.6: Whitney's extension theorem: for `U ⊆ ℝⁿ` open, `A ⊆ U` relatively closed and `E` a
  finite-dimensional real vector space, every `E`-valued Whitney jet of infinite order on `A`,
  with remainders uniform on compact subsets of `A`, is the jet of a smooth map `U → E`.

### From LocallyConvexDuality

- §5.2: Grothendieck's theorem: for `E` nuclear and `F` Hausdorff locally convex, the projective
  and injective topologies agree on `E ⊗ F`, and `E ⊗̂π F → E ⊗̂ε F` is an isomorphism.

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
- P. W. Michor, *Isometric actions of Lie groups and invariants*, lecture notes, University of
  Vienna, 1997, draft of 2005, https://www.mat.univie.ac.at/~michor/tgbook.pdf. Chapter 3
  (pp. 11–33): Schwarz's theorem, after V. Poénaru, *Singularités C∞ en présence de symétrie*,
  Lecture Notes in Math. 510, Springer, 1976.
- F. Trèves, *Topological Vector Spaces, Distributions and Kernels*, Academic Press, 1967.
  Proposition 43.9, Theorem 51.5 with its Corollary, and Theorem 51.6.
- J.-C. Tougeron, *Idéaux de fonctions différentiables*, Springer, 1972. pp. 68–78.
- R. Sikorski, *Wstęp do geometrii różniczkowej*, PWN, Warsaw, 1972.
