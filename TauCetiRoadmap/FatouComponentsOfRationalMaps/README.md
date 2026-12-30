# Roadmap: Fatou components of rational maps

**Summary.** A rational map `f` of degree at least 2 acts on the Riemann sphere, and the sphere
splits into the Fatou set, the open set on which the iterates of `f` form an equicontinuous
family, and its complement, the Julia set. This roadmap develops the theory of the connected
components of the Fatou set that is proved without quasiconformal maps. Its main objects are
proper holomorphic maps between domains of the sphere, the hyperbolic metric of a domain whose
complement has at least three points, the local normal forms of a holomorphic map at a fixed
point, and the five types of periodic Fatou component.

The headline theorems are these. Throughout, `f` is a rational map of degree `d ≥ 2`.

- **Components map onto components.** The image of a Fatou component `U` is a Fatou component,
  and `f : U → f(U)` is a proper map taking every value the same number of times, at most `d`,
  counted with multiplicity.
- **Iteration on a hyperbolic domain.** Let `g` be a holomorphic map of a domain `U` of the
  sphere into itself, where the complement of `U` has at least three points. Then exactly one of
  four things happens: every orbit converges to an attracting fixed point in `U`; every orbit
  leaves every compact subset of `U`; some iterate of `g` is the identity; or `U` is a disc, a
  punctured disc or a round annulus in a suitable coordinate and `g` is a rotation through an
  irrational angle. If `g` extends holomorphically to a neighbourhood of the closure of `U`,
  then in the second case all orbits converge to one fixed point on the boundary of `U`.
- **The snail lemma.** If a path in the domain of a holomorphic germ converges to a fixed point
  and the germ shifts the path along itself, the multiplier `λ` of the fixed point satisfies
  `|λ| < 1` or `λ = 1`.
- **Normal forms at a fixed point.** A germ with multiplier `λ`, `0 < |λ| ≠ 1`, is conjugate to
  `w ↦ λw` (Koenigs); a germ `a zⁿ + ⋯`, `n ≥ 2`, is conjugate to `w ↦ wⁿ` (Böttcher); a germ
  `z + a zⁿ⁺¹ + ⋯` has `n` attracting and `n` repelling petals that alternate around the fixed
  point and together with it fill a neighbourhood (Leau and Fatou), and on each attracting petal
  it is conjugate to the translation `w ↦ w + 1`.
- **Critical points and the count of cycles.** The immediate basin of every attracting or
  parabolic cycle contains a critical point. So `f` has at most `2d − 2` cycles that are
  attracting or parabolic, at most `4d − 4` indifferent cycles whose multiplier is not `1`, and
  at most `6d − 6` cycles that are not repelling.
- **Classification of periodic components.** A Fatou component `U` with `f^p(U) = U` is of
  exactly one of five types: the immediate basin of an attracting periodic point with nonzero
  multiplier; the immediate basin of a superattracting periodic point; a parabolic basin, all of
  whose points converge under `f^p` to a boundary point at which `f^p` has derivative `1`; a
  Siegel disc, on which `f^p` is conjugate to an irrational rotation of the unit disc; or a
  Herman ring, on which `f^p` is conjugate to an irrational rotation of a round annulus.
- **Wandering components.** If a Fatou component `U` is wandering, every limit of iterates of
  `f` on `U` is a constant in the Julia set, and for all large `n` the component `f^n(U)` is
  simply connected and is mapped bijectively onto `f^(n+1)(U)` (Baker's lemma).

The [ArithmeticDynamics](../ArithmeticDynamics/README.md) roadmap supplies the Fatou and Julia
sets with their invariance, the definition of Fatou components and of periodic, eventually
periodic and wandering components, the density of repelling periodic points in the Julia set and
the normality of families omitting three values. The
[ConformalMappingPartII](../ConformalMappingPartII/README.md) roadmap supplies the holomorphic
universal covering of a plane domain omitting two points by the unit disc. The Tau Ceti library
supplies the sphere `OnePoint ℂ` as a complex manifold with its Möbius action, local
multiplicities and degrees of holomorphic maps between Riemann surfaces, rational functions as
the holomorphic self-maps of the sphere, the Poincaré distance of the unit disc with the
Schwarz–Pick lemma, and the Riemann mapping theorem. The
[QuasiconformalDeformationsOfRationalMaps](../QuasiconformalDeformationsOfRationalMaps/README.md)
roadmap proves that wandering components do not exist, starting from Baker's lemma, and
combines that with the classification here.

Layer 0 treats holomorphic maps between domains of the sphere: the dictionary between the
descriptions of a rational map, and proper maps. Layer 1 builds the hyperbolic metric of a
domain. Layer 2 classifies the iteration of a holomorphic self-map of a hyperbolic domain and
proves the snail lemma. Layer 3 treats the components of the Fatou set of a rational map,
including wandering components. Layer 4 is the local theory at periodic points and the count of
nonrepelling cycles. Layer 5 classifies the periodic components.

## Conventions

- **The sphere.** The Riemann sphere is Mathlib's `OnePoint ℂ` with Tau Ceti's complex structure
  (`OnePoint.instChartedSpace`, `OnePoint.instIsManifold`): the charts are `OnePoint.affineChart`,
  the coordinate `z` on `ℂ`, and `OnePoint.invChart`, the coordinate `1/z` at `∞`. A *Möbius map*
  is the action of an element of `GL (Fin 2) ℂ` on `OnePoint ℂ`. A *domain* of the sphere is a
  nonempty connected open subset. *Holomorphic* on an open set `U` means
  `MDifferentiableOn 𝓘(ℂ) 𝓘(ℂ) g U`; for a map between open subsets of `ℂ` this is
  `DifferentiableOn ℂ`.
- **Uniformity.** Uniform notions on the sphere refer to the unique uniformity compatible with
  its topology, Mathlib's `uniformSpaceOfCompactR1`. No metric on the sphere is fixed: "the
  sets `A_n` shrink to points" means that for every entourage `V` of this uniformity,
  `A_n ×ˢ A_n ⊆ V` for all large `n`, and "uniformly" means uniformly for this uniformity.
- **Rational maps.** A *rational map* is a holomorphic map `f : OnePoint ℂ → OnePoint ℂ`, and
  its *degree* is `TauCeti.RiemannSurface.degree f`, the number of preimages of a point counted
  with local multiplicity. §0.1 identifies these with the rational maps `RationalMap ℂ` of
  ArithmeticDynamics §0.18 and with the elements of `RatFunc ℂ`. Iterates are `f^[n]`
  (`Nat.iterate`), with `f^[0] = id`.
- **Multiplicity.** The *local degree* of a holomorphic map `g` at a point `z` is
  `TauCeti.RiemannSurface.localMultiplicity g z`. It is `0` exactly when `g` is constant near
  `z`, and otherwise it is the order of vanishing of `g − g(z)` at `z` in charts. A *critical
  point* of a nonconstant `g` is a point of local degree at least 2.
- **Fatou and Julia sets.** For a rational map `f`, the Fatou set `F(f)` is the
  `classicalFatou f` of ArithmeticDynamics §2.18 for the uniformity above, and the Julia set
  `J(f)` is its complement. A *Fatou component* is a connected component of `F(f)`, a set
  `connectedComponentIn (classicalFatou f) x` with `x ∈ F(f)`, as in ArithmeticDynamics §2.28a,
  whose predicates *periodic*, *eventually periodic* and *wandering* are used unchanged.
- **Fixed points and multipliers.** For a holomorphic map `g` defined near a fixed point `z₀`, the
  *multiplier* is the derivative of `g` at `z₀` in any chart centred at `z₀`; it does not depend on
  the chart. For a rational map it is the multiplier of ArithmeticDynamics §0.33, and the multiplier
  of a cycle is that of ArithmeticDynamics §2.14. *Attracting*, *superattracting*, *indifferent* and
  *repelling* are the classes of ArithmeticDynamics §2.23a for the usual absolute value of `ℂ`. A
  fixed point or cycle is *parabolic* when its multiplier is a root of unity and no iterate of the
  map is the identity near it, and *irrationally indifferent* when its multiplier has modulus 1 and
  is not a root of unity.
- **The disc.** `𝔻` is `Metric.ball (0 : ℂ) 1`. Its hyperbolic distance is Tau Ceti's
  `TauCeti.hyperbolicDist`, `d(z, w) = artanh |(z − w)/(1 − w̄ z)|`, with length element
  `|dz|/(1 − |z|²)`, of curvature `−4`. All hyperbolic distances in this roadmap have this
  normalization.
- **Simply connected.** A domain is simply connected when it satisfies Mathlib's
  `IsSimplyConnected`.
- **Homes.** `TauCeti/Analysis/Complex/RiemannSurface/ProperMap.lean` for §0.2,
  `TauCeti/Analysis/Complex/Conformal/Hyperbolic/Domain/` for Layers 1 and 2,
  `TauCeti/Dynamics/RationalMap/Sphere.lean` for §0.1, `TauCeti/Dynamics/Holomorphic/Local/` for
  Layer 4 and `TauCeti/Dynamics/RationalMap/FatouComponent/` for Layers 3 and 5.

## Layer 0: holomorphic maps between domains of the sphere

### 0.1 Rational maps as holomorphic self-maps of the sphere

Three descriptions of a rational map are in use: a holomorphic self-map of `OnePoint ℂ`; an element
`F` of the monoid `RationalMap ℂ` of ArithmeticDynamics §0.18, acting on `ℙ ℂ (Fin 2 → ℂ)` by `toEnd
F` (ArithmeticDynamics §0.19); and an element of `RatFunc ℂ`. Define the *sphere map* of `F :
RationalMap ℂ` as `e.symm ∘ toEnd F ∘ e`, where `e` is Mathlib's `OnePoint.equivProjectivization ℂ`.
Prove the dictionary.

- The sphere map of `F` is holomorphic, and its degree in the sense of
  `TauCeti.RiemannSurface.degree` is the degree of `F`. The sphere map of a product is the
  composite of the sphere maps, and the sphere map of the class of a `γ ∈ GL (Fin 2) ℂ` in the
  units of `RationalMap ℂ` (ArithmeticDynamics §0.21) is the Möbius map of `γ`.
- Every holomorphic map `OnePoint ℂ → OnePoint ℂ` is the sphere map of exactly one
  `F : RationalMap ℂ`. For a map that is not the constant `∞` this is Tau Ceti's
  `TauCeti.RiemannSurface.MeromorphicFunction.ratFuncEquiv` composed with the map `toRatFunc` of
  ArithmeticDynamics §0.18, which is injective on maps of positive degree.
- **The formula.** Let `P, Q : ℂ[X]` be coprime with `Q ≠ 0`, and `F` the class of the
  homogeneous pair of degree `max (deg P) (deg Q)` that they define. The sphere map of `F` sends
  `z ∈ ℂ` with `Q(z) ≠ 0` to `P(z)/Q(z)`, sends a root of `Q` to `∞`, and sends `∞` to `∞` if
  `deg P > deg Q`, to `0` if `deg P < deg Q`, and to the quotient of the leading coefficients if
  the degrees are equal. Its degree is `max (deg P) (deg Q)`. It is the only continuous map
  `g : OnePoint ℂ → OnePoint ℂ` with `g z = P(z)/Q(z)` whenever `Q(z) ≠ 0`.
- For a rational map `f` of positive degree, the local degree of `f` at `z` is the number `e_f(z)`
  of ArithmeticDynamics §2.23a, and `z` occurs in the multiset `criticalPoints` of
  ArithmeticDynamics §0.31 with multiplicity `e_f(z) − 1`. A rational map of degree `d ≥ 1` has
  `2d − 2` critical points counted with multiplicity, `∑_z (e_f(z) − 1) = 2d − 2`: this is Tau
  Ceti's `TauCeti.RiemannSurface.FiniteHolomorphicMap.ramificationDegree_eq_two_mul_degree_sub_two`
  applied to `TauCeti.RiemannSurface.FiniteHolomorphicMap.ofMDifferentiable`. The multiplier of
  ArithmeticDynamics §0.33 at a fixed point is the chart derivative of the Conventions.
- The Fatou set of `F` on `ℙ ℂ (Fin 2 → ℂ)` in the sense of ArithmeticDynamics §2.18 is the image
  under `e` of the Fatou set of its sphere map, and the Fatou components and the predicates of
  ArithmeticDynamics §2.28a correspond: `e` is a homeomorphism of compact Hausdorff spaces, hence a
  uniform equivalence for the compatible uniformities.

*Needs:* ArithmeticDynamics §§0.18, 0.19, 0.21, 0.31, 0.33, 2.18, 2.23a, 2.28a; Mathlib
`OnePoint.equivProjectivization`, `uniformSpaceOfCompactR1`, `RatFunc`; Tau Ceti
`TauCeti.RiemannSurface.degree`, `TauCeti.RiemannSurface.localMultiplicity`,
`TauCeti.RiemannSurface.MeromorphicFunction.ratFuncEquiv`,
`TauCeti.RiemannSurface.FiniteHolomorphicMap.sphereRatFunc`,
`TauCeti.RiemannSurface.FiniteHolomorphicMap.ramificationDegree_eq_two_mul_degree_sub_two`,
`TauCeti.RiemannSurface.FiniteHolomorphicMap.ofMDifferentiable`,
`Matrix.GeneralLinearGroup.contMDiff_smul_coe`.

**Checks.**

- `P = X²`, `Q = 1`: the sphere map is `z ↦ z²` with `∞ ↦ ∞`, of degree 2, with critical points
  `0` and `∞`, each of local degree 2: `2d − 2 = 2`.
- `P = 1`, `Q = X²`: the sphere map sends `0` to `∞` and `∞` to `0`, and both are critical. A
  test for critical points by the vanishing of the derivative on `ℂ` alone finds neither.
- `P = X²`, `Q = X` are not coprime; the formula applied to them would send the root `0` of `Q`
  to `∞`, while the identity map, the sphere map of the reduced pair `P = X`, `Q = 1`, sends `0`
  to `0`.
- The constant map `∞` is the sphere map of the class of `P = 1`, `Q = 0` in `RationalMap ℂ`,
  of degree `0`; it has no image in `RatFunc ℂ`, which is why the formula assumes `Q ≠ 0`.

### 0.2 Proper holomorphic maps between domains

Let `U`, `V` be domains of the sphere and `g` a nonconstant holomorphic map on `U` with
`g(U) ⊆ V`. The map `g : U → V` is *proper* when the restriction `U → V` is Mathlib's
`IsProperMap`: it is continuous, and preimages of compact subsets of `V` are compact. Prove the
following (Milnor, *Introductory Lectures*, Appendix E, for the notion; the statements are those
of Tau Ceti's degree theory for proper maps, specialized to domains).

- **Degree.** A proper holomorphic `g : U → V` is surjective and has finite fibres, and the
  number `∑_{g(z) = w} localMultiplicity g z` is the same for every `w ∈ V`. This number is the
  *degree* of `g : U → V`; it is positive. This is Tau Ceti's
  `TauCeti.RiemannSurface.isLocallyConstant_fiberMultiplicitySum_of_isProperMap` on the
  connected `V`. When `U` is not the whole sphere, a constant map `U → V` is never proper, so
  the hypothesis that `g` is nonconstant matters only for `U = OnePoint ℂ`.
- **Boundary criterion.** A holomorphic `g : U → V` is proper if and only if for every sequence
  `z_n` in `U` that eventually leaves every compact subset of `U`, the sequence `g(z_n)`
  eventually leaves every compact subset of `V`.
- **Composition.** A composite of proper maps is proper and degrees multiply. A proper map of
  degree 1 is a biholomorphism `U → V`.
- **Restriction.** If `g : U → V` is proper of degree `n`, `V′ ⊆ V` is a domain and `U′` is a
  connected component of `g⁻¹(V′)`, then `g : U′ → V′` is proper, and the degrees of `g` on the
  components of `g⁻¹(V′)` add up to `n`; in particular there are at most `n` components.
- **Unbranched maps.** A proper holomorphic `g : U → V` without critical points is a covering
  map (Mathlib's `IsCoveringMap` on the restriction) with fibres of `deg g` points. If moreover
  `V` is simply connected, `g` is a biholomorphism `U → V`. If `g : U → V` is a covering map and
  `γ` is a loop in `U` whose image `g ∘ γ` is null-homotopic in `V`, then `γ` is null-homotopic
  in `U`.
- **Rational maps.** For a rational map `f` of degree `d ≥ 1`, a domain `V` and a connected
  component `U` of `f⁻¹(V)`, the map `f : U → V` is proper of degree at most `d`, and
  `f⁻¹(V)` has at most `d` components.

*Needs:* Mathlib `IsProperMap`, `IsCoveringMap`, `IsCoveringMap.injective_path_homotopic_map`,
`IsSimplyConnected`; Tau Ceti `TauCeti.RiemannSurface.localMultiplicity`,
`TauCeti.RiemannSurface.fiberMultiplicitySum`,
`TauCeti.RiemannSurface.isLocallyConstant_fiberMultiplicitySum_of_isProperMap`,
`TauCeti.RiemannSurface.isOpenMap_of_forall_not_eventuallyConst`,
`TauCeti.RiemannSurface.localMultiplicity_eq_one_iff_isLocalDiffeomorphAt`.

**Checks.**

- `z ↦ z²` from `𝔻` to `𝔻` is proper of degree 2: the fibre over `0` is the single point `0`
  of local degree 2. Counting points of the fibre without multiplicity gives `1` there and `2`
  elsewhere.
- `U = V = OnePoint ℂ` and `g` the constant `0`: `g` is proper, since `U` is compact, but it is
  not surjective and every fibre sum is `0`. The degree item needs `g` nonconstant.
- `z ↦ z²` from `𝔻 ∖ {0}` to itself is proper without critical points, a covering of degree 2
  that is not injective: the target is not simply connected.
- The inclusion of `𝔻` into `ℂ` is holomorphic, injective and not proper, and it is not
  surjective. The exponential map `ℂ → ℂ ∖ {0}` is a covering map and is not proper: its fibres
  are infinite.
- `z ↦ z²` on the sphere, `V = {|z| > 4}` together with `∞`: `f⁻¹(V) = {|z| > 2} ∪ {∞}` is one
  component, mapped properly with degree 2. For `V` the disc of radius `1/2` about `1`,
  `f⁻¹(V)` has two components, each mapped with degree 1.

### Dependencies

§0.1 uses ArithmeticDynamics Layers 0 and 2 and Tau Ceti's rational functions on the sphere.
§0.2 uses Tau Ceti's local multiplicity and degree theory.

## Layer 1: the hyperbolic metric of a domain

### 1.1 Hyperbolic domains and their universal coverings

A domain `U` of the sphere is *hyperbolic* when its complement has at least three points. Prove:

- **Existence.** For a hyperbolic domain `U` and `a ∈ U` there is a holomorphic map
  `π : 𝔻 → U` with `π(0) = a` that is a covering map onto `U`. Construction: a Möbius map `m`
  carries a point of the complement to `∞`, so `m(U) ⊆ ℂ` is a connected open set omitting two
  points, and ConformalMappingPartII §1.1 gives a pointed cover `F` of `m(U)` at `m(a)`
  (Tau Ceti's structure `TauCeti.PointedCover`); take `π = m⁻¹ ∘ F`.
- **Uniqueness.** Two such coverings `π`, `π′` with the same base point satisfy
  `π′(z) = π(ζ z)` for a unique `ζ` of modulus 1; for arbitrary base points,
  `π′ = π ∘ A` for a holomorphic automorphism `A` of `𝔻`.
- **Lifting.** Let `π : 𝔻 → U` be such a covering, `W` a simply connected domain of the sphere
  or of `ℂ` and `g : W → U` holomorphic. For `w₀ ∈ W` and `z₀` with `π(z₀) = g(w₀)` there is
  exactly one holomorphic `g̃ : W → 𝔻` with `π ∘ g̃ = g` and `g̃(w₀) = z₀`. A holomorphic map
  `g : U → U′` between hyperbolic domains with coverings `π`, `π′` lifts to a holomorphic
  `G : 𝔻 → 𝔻` with `π′ ∘ G = g ∘ π`, unique once `G(0)` is chosen in the fibre.
- **Deck group.** The holomorphic automorphisms `A` of `𝔻` with `π ∘ A = π` form the deck group
  `Γ_π`. For `π = m⁻¹ ∘ F` as in the construction it is the deck group of the pointed cover `F`,
  which ConformalMappingPartII §1.6 describes: it acts freely, and `π(z) = π(z′)` exactly when
  `z′ = A z` for some `A ∈ Γ_π`. Prove that `U` is simply connected if and only if `Γ_π` is
  trivial, and that `π` is then a biholomorphism.
- A domain of the sphere whose complement has at most two points is the sphere, or is carried
  by a Möbius map onto `ℂ` or `ℂ ∖ {0}`; it is not hyperbolic. Every
  holomorphic map from `ℂ` to a hyperbolic domain is constant (Liouville, after lifting to `𝔻`).

*Needs:* ConformalMappingPartII §§1.1, 1.2, 1.6; Tau Ceti `TauCeti.PointedCover`,
`TauCeti.PointedCover.isCoveringMap_coverMap`,
`TauCeti.PointedCover.existsUnique_eqOn_comp_const_mul`,
`TauCeti.PointedCover.exists_differentiableOn_lift`, `OnePoint.instContMDiffConstSMul`; Mathlib
`IsCoveringMap`, `Differentiable.apply_eq_apply_of_bounded`.

**Checks.**

- `𝔻` is hyperbolic with `π = id` and trivial deck group.
- `𝔻 ∖ {0}` is hyperbolic. With the upper half-plane in place of `𝔻`, `π(w) = exp(i w)` is a
  universal covering, with deck group generated by `w ↦ w + 2π`.
- `ℂ ∖ {0}` has a two-point complement in the sphere and is not hyperbolic: `exp` is a
  nonconstant holomorphic map from `ℂ` onto it. A definition asking only that the complement in
  `ℂ` be nonempty would accept it.

### 1.2 The hyperbolic distance and the Schwarz–Pick lemma

For a hyperbolic domain `U` with covering `π : 𝔻 → U`, define the **hyperbolic distance**

    d_U(z, w) = inf { hyperbolicDist a b : π(a) = z, π(b) = w }.

Prove (Milnor, *Dynamics in One Complex Variable: Introductory Lectures*, §2, Lemma 2.2 and the
discussion before it):

- `d_U` does not depend on `π`, the infimum is attained, and for a fixed `a` with `π(a) = z` it
  equals `min { hyperbolicDist a b : π(b) = w }`. It is a metric inducing the topology of `U`,
  for which `U` is complete and closed balls are compact. For `U = 𝔻` it is
  `TauCeti.hyperbolicDist`.
- `π : 𝔻 → U` is a local isometry: every point of `𝔻` has a neighbourhood on which
  `d_U(π a, π b) = hyperbolicDist a b`.
- **Density.** For a hyperbolic domain `Ω ⊆ ℂ` the distance `d_Ω` is the length distance of
  the conformal metric `ρ_Ω(z)|dz|` with `ρ_Ω(z) = 1/R(Ω, z)`, where `R` is the conformal
  radius of ConformalMappingPartII §1.3: `d_Ω(z, w)` is the infimum of `∫ ρ_Ω(γ(t)) |γ′(t)| dt`
  over piecewise `C¹` paths in `Ω` from `z` to `w`, and `d_Ω(z, w)/|z − w| → ρ_Ω(z)` as
  `w → z`.
- **Schwarz–Pick.** A holomorphic map `g : U → U′` between hyperbolic domains satisfies
  `d_{U′}(g z, g w) ≤ d_U(z, w)` for all `z`, `w`. Exactly one of the following holds: `g` is a
  covering map, and then every lift `G : 𝔻 → 𝔻` of `g` is an automorphism of `𝔻` and `g` is a
  local isometry; or `g` is a *strict contraction*, `d_{U′}(g z, g w) < d_U(z, w)` for all
  `z ≠ w`, and then for every compact `K ⊆ U` there is `c < 1` with
  `d_{U′}(g z, g w) ≤ c · d_U(z, w)` for `z, w ∈ K`.
- **Inclusions.** If `U ⊆ U′` are hyperbolic domains, then `d_{U′} ≤ d_U` on `U`, strictly at
  distinct points when `U ≠ U′`.

Route for Schwarz–Pick: lift `g` to `G : 𝔻 → 𝔻` and apply Tau Ceti's Schwarz–Pick lemma in
`𝔻`, whose equality case makes `G` an automorphism; if `G` is an automorphism then
`g ∘ π = π′ ∘ G` is a covering, so `g` is one. The uniform constant on a compact set comes from
the continuity of the ratio `|G′(a)|(1 − |a|²)/(1 − |G(a)|²) < 1` on a compact set of lifts.

*Needs:* §1.1; ConformalMappingPartII §§1.3, 1.4, 1.5; Tau Ceti `TauCeti.hyperbolicDist`,
`TauCeti.pseudoHyperbolicExpr_map_le_unitDisc`, `TauCeti.norm_deriv_div_one_sub_norm_sq_le`,
the Poincaré metric space `TauCeti.PoincareDisc.instMetricSpace`.

**Checks.**

- For `U = D(0, 2)`, `π(z) = 2z` and `d_U(0, 1) = artanh(1/2)`; the density at `0` is `1/2`,
  the reciprocal of the conformal radius `2`.
- `g(z) = z²` on `𝔻` is a strict contraction, with `g′(0) = 0`, and it is not a covering.
- `g(z) = z²` from `𝔻 ∖ {0}` to itself is a covering and a local isometry that is not
  injective: `d(g z, g(−z)) = 0 < d(z, −z)`. So a covering preserves the distance only locally,
  and the two alternatives are "covering" and "strict contraction", not "isometry" and "strict
  contraction".
- The inclusion `𝔻 ∖ {0} ⊆ 𝔻` strictly decreases distances, and `d_{𝔻∖{0}}(z, w)` is
  unbounded as `w → 0` while `d_𝔻(z, w)` stays bounded: the puncture is at infinite distance.

### 1.3 Hyperbolic balls near the boundary and normal families

Prove, for a hyperbolic domain `U` of the sphere (Milnor, *Introductory Lectures*, Lemma 2.4 and
Theorem 2.5 with Remark 2.6):

- **Shrinking of balls.** For every `r > 0` and every entourage `V` of the sphere there is a
  compact `K ⊆ U` such that for every `z ∈ U ∖ K` the closed ball
  `{w : d_U(z, w) ≤ r}` satisfies `B ×ˢ B ⊆ V`. In words: hyperbolic balls of fixed radius
  shrink to points as their centre tends to the boundary of `U`.
- **Normality.** Let `W` be a domain of the sphere and `g_n : W → U` holomorphic maps into a
  hyperbolic domain `U`. Then some subsequence converges uniformly on compact subsets of `W`,
  for the uniformity of the sphere, to a holomorphic map `h : W → OnePoint ℂ`, and either
  `h(W) ⊆ U`, or `h` is a constant in the boundary of `U`. If `W = U` and the `g_n` are
  iterates of one holomorphic map `g : U → U`, a limit `h` with `h(U) ⊆ U` commutes with `g`.

Route: the family omits three points, so it is normal by ArithmeticDynamics §2.8. If a limit
`h` takes a value in `U` at `w₀` and a value outside `U`, the Schwarz–Pick inequality bounds
`d_U(g_n w₀, g_n w)` on compact sets, so `g_n(w)` stays in a compact subset of `U` for `w` near
`w₀`; hence `h⁻¹(U)` is open and closed in `W`. If `h(W)` avoids `U`, shrinking of balls makes
`h` locally constant.

*Needs:* §§1.1, 1.2; ArithmeticDynamics §2.8; Mathlib `TendstoLocallyUniformlyOn`,
`uniformSpaceOfCompactR1`.

**Checks.**

- `U = 𝔻`: the ball of hyperbolic radius `r` about `z` is a Euclidean disc of diameter
  `2 tanh(r)(1 − |z|²)/(1 − tanh²(r)|z|²)`, hence at most `sinh(2r)(1 − |z|²)`, which tends to
  `0` as `|z| → 1`. For `z = 1/2` and `tanh r = 1/2` it meets `ℝ` in `[0, 4/5]`, of length `0.8`,
  more than `2 tanh(r)(1 − |z|²) = 0.75`.
- `g_n(z) = z/(n + 1)` on `𝔻` converges to the constant `0 ∈ 𝔻`: a constant limit may lie in
  `U`. `g_n(z) = (z + 1 − 1/n)/(1 + (1 − 1/n) z)` converges to the constant `1` in the
  boundary.

### Dependencies

Layer 1 uses ConformalMappingPartII §§1.1 to 1.6, ArithmeticDynamics §2.8 and Tau Ceti's
Poincaré disc.

## Layer 2: iteration on a hyperbolic domain

### 2.1 The classification of holomorphic self-maps

Let `U` be a hyperbolic domain of the sphere and `g : U → U` holomorphic. Prove
(Milnor, *Introductory Lectures*, Theorem 4.3 with Lemmas 4.5 and 4.6) that exactly one of the
following holds.

- **(a) Attracting.** There is `z₀ ∈ U` with `g(z₀) = z₀` whose multiplier has modulus less
  than 1, and `g^[n](z) → z₀` for every `z ∈ U`, uniformly on compact subsets of `U`.
- **(b) Escape.** For every `z ∈ U` and every compact `K ⊆ U`, `g^[n](z) ∉ K` for all large
  `n`.
- **(c) Finite order.** `g` is a biholomorphism of `U` and `g^[q] = id` on `U` for some
  `q ≥ 1`.
- **(d) Rotation.** There are a set `S`, equal to `𝔻`, to `𝔻 ∖ {0}` or to an annulus
  `{1 < |w| < r}` with `r > 1`, a biholomorphism `h : U → S` and a real number `t` that is not
  rational, such that `h(g(z)) = exp(2πi t) · h(z)` for all `z ∈ U`.

Prove also the lemmas from which this follows.

- **Fixed points of disc automorphisms.** A holomorphic automorphism of `𝔻` other than the
  identity extends to a Möbius map and has either exactly one fixed point in `𝔻` (*elliptic*;
  it is then conjugate in the automorphism group to a rotation `z ↦ u z`), or no fixed point in
  `𝔻` and exactly one on the unit circle (*parabolic*), or no fixed point in `𝔻` and exactly
  two on the unit circle (*hyperbolic*). Two automorphisms other than the identity that commute
  have the same fixed points in the closed disc.
- If `g` is a strict contraction for `d_U` and some orbit has an accumulation point in `U`, then
  (a) holds.
- If `g` is a covering map `U → U` and some orbit has an accumulation point in `U`, then some
  sequence of iterates `g^[m_i]`, `m_i → ∞`, converges to the identity uniformly on compact
  subsets of `U`, `g` is a biholomorphism of `U`, and (c) or (d) holds.

Route. If (b) fails, some orbit `z_n` has a subsequence `z_{n(i)}` converging in `U`; by §1.3 a
subsequence of `g^[n(i+1) − n(i)]` converges to a holomorphic `h : U → U` with a fixed point.
In the strictly contracting case `h` is a contraction with at most one fixed point, `g`
commutes with `h` and so fixes that point, and the uniform contraction constant of §1.2 on a
hyperbolic ball about it gives (a). In the covering case lift to `𝔻`: a lift `H` of `h` is an
automorphism with a fixed point, hence a rotation, whose powers accumulate at the identity; so
iterates of `g` accumulate at the identity and `g` is injective. Then the closure of the lifts
of the iterates of `g`, in the automorphism group of `𝔻`, normalizes the deck group `Γ_π`. If
`g` has infinite order this closure contains a one-parameter group commuting with `Γ_π`, which
forces `Γ_π` to be trivial or cyclic: trivial gives `𝔻`, a cyclic group generated by a
parabolic element gives `𝔻 ∖ {0}`, and one generated by a hyperbolic element gives an annulus.

*Needs:* §§1.1, 1.2, 1.3; Tau Ceti
`TauCeti.exists_forall_unitDisc_eq_unitDiscStandardAutomorphismEquiv`,
`TauCeti.pseudoHyperbolicExpr_map_le_unitDisc`.

**Checks.**

- `g(z) = z²` on `𝔻`: case (a) with `z₀ = 0` and multiplier `0`.
- `g(z) = (z + 1/2)/(1 + z/2)` on `𝔻`: case (b); every orbit converges to the boundary point
  `1`, and `g` is an automorphism, so (b) is not confined to strict contractions.
- `g(z) = −z` on `𝔻`: case (c) with `q = 2`; it has a fixed point with multiplier of modulus
  1, which is not attracting.
- `g(z) = exp(2πi √2) z` on `{1 < |z| < 2}`: case (d), with no fixed point.
- `g(z) = z²` on `𝔻 ∖ {0}`: a covering of degree 2 with no accumulating orbit, case (b). The
  hypothesis on accumulation in the second lemma is needed.

### 2.2 Escaping orbits converge to a boundary fixed point

Let `U` be a hyperbolic domain of the sphere and `g` a holomorphic map defined on an open set
`N` containing the closure of `U`, with `g(U) ⊆ U`. Prove (Milnor, *Introductory Lectures*,
Addendum 4.4): if case (b) of §2.1 holds for `g : U → U`, there is a point `ẑ` in the boundary
of `U` with `g(ẑ) = ẑ` such that `g^[n](z) → ẑ` for every `z ∈ U`, uniformly on compact
subsets of `U`.

Route: `d_U(z_n, z_{n+1}) ≤ d_U(z₀, z₁)`, so by shrinking of balls (§1.3) every accumulation
point of an orbit is a fixed point of `g` in the boundary. The set of accumulation points of
the path obtained by joining `z_n` to `z_{n+1}` by images of one hyperbolic segment is
connected. The fixed points of `g` in the component of `N` containing the closure of `U` are
isolated, since `g` is not the identity there, so finitely many lie in the compact boundary;
a connected subset of a finite set is a point. Uniformity on compact sets again uses §1.3.

*Needs:* §§1.2, 1.3, 2.1; Mathlib `AnalyticOnNhd.eqOn_of_preconnected_of_frequently_eq`.

**Checks.**

- `g(z) = (z + 1/2)/(1 + z/2)` on `𝔻` has the two boundary fixed points `±1`; all orbits
  converge to `1`, not to `−1`.
- For `U = 𝔻` and `g(z) = z²` the hypothesis of case (b) fails; orbits converge to the interior
  point `0`.

### 2.3 The snail lemma

Let `g` be holomorphic on an open set `W ⊆ ℂ` containing `0`, with `g(0) = 0` and multiplier
`λ = g′(0)`. Let `p : [0, ∞) → W ∖ {0}` be continuous with `p(t) → 0` as `t → ∞` and
`g(p(t)) = p(t + 1)` for all `t ≥ 0`. Prove (Milnor, *Introductory Lectures*, Lemma 13.2) that
`|λ| < 1` or `λ = 1`. Prove its consequence (Corollary 13.3): if instead `p(t) → 0` and
`g(p(t)) = p(t − 1)` for `t ≥ 1`, then `|λ| > 1` or `λ = 1`.

Route: the orbit `p(n)` converges to `0` without reaching it, so `|λ| ≤ 1`. If `|λ| = 1` and
`λ ≠ 1`, pass to the coordinate `Z = log z`, in which `g` is `Z ↦ Z + ic + o(1)` with
`exp(ic) = λ`, `c ≠ 0`; the lifted path together with a horizontal half-line bounds a region
that `g` maps into itself and whose image under `exp`, with `0` added, is a hyperbolic open set
mapped into itself with all orbits tending to `0`. By §2.1 the fixed point `0` is attracting, a
contradiction.

*Needs:* §§1.2, 2.1; Mathlib `Complex.exp`, `Complex.log`.

**Checks.**

- `g(z) = z/2`, `p(t) = 2^(−t)`: `|λ| < 1`.
- `g(z) = z/(1 + z)`, `p(t) = 1/(1 + t)`: `g(p(t)) = 1/(2 + t) = p(t + 1)` and `λ = 1`.
- For `g(z) = −z` no such path exists: `g(p(t)) = p(t + 1)` gives `p(t + 2) = p(t)`, which
  contradicts `p(t) → 0` with `p(t) ≠ 0`. This is the conclusion for `λ = −1`.

### Dependencies

Layer 2 uses Layer 1 and Tau Ceti's classification of disc automorphisms.

## Layer 3: the components of the Fatou set

Throughout this layer `f` is a rational map of degree `d ≥ 2`, `F = F(f)` and `J = J(f)`. By
ArithmeticDynamics §2.47 the Julia set is nonempty and perfect, so it is infinite and every
Fatou component is a hyperbolic domain.

### 3.1 Images and preimages of components

Prove (Milnor, *Introductory Lectures*, §13, opening; Zakeri, *Sullivan's proof of Fatou's no
wandering domain conjecture*, §1):

- **Images.** For a Fatou component `U`, the set `f(U)` is a Fatou component, and
  `f : U → f(U)` is proper of degree at most `d`. Hence the component `U_n` of
  ArithmeticDynamics §2.28a that contains `f^[n](U)` is equal to `f^[n](U)`, and `U` is
  periodic if and only if `f^[p](U) = U` for some `p ≥ 1`, eventually periodic if and only if
  `f^[m + p](U) = f^[m](U)` for some `m ≥ 0` and `p ≥ 1`.
- **Preimages.** For a Fatou component `V`, the set `f⁻¹(V)` is the union of at least one and
  at most `d` Fatou components, each mapped properly onto `V`, with degrees adding up to `d`.
- **Critical points.** For a Fatou component `U` let `δ(U) = ∑_{z ∈ U} (e_f(z) − 1)`. Then
  `∑_U δ(U) ≤ 2d − 2`, so at most `2d − 2` components contain a critical point. If `U` is
  wandering, the components `f^[n](U)`, `n ≥ 0`, are pairwise distinct, so there is `n₀` such
  that `f^[n](U)` contains no critical point for `n ≥ n₀`; for such `n` the map
  `f : f^[n](U) → f^[n+1](U)` is a covering map.
- **Iterates.** The Fatou components of `f^[m]`, `m ≥ 1`, are those of `f`. A component `U`
  with `f^[p](U) = U` is invariant under the rational map `f^[p]` of degree `d^p`.
- **Boundaries.** The boundary of every Fatou component is contained in `J`, and the boundary
  of a component `U` with `f⁻¹(U) = U` is all of `J`.

Route for images: `f(U)` is connected, open and contained in `F`, hence in one component `U′`;
it is closed in `U′`, since a limit `w ∈ U′` of points `f(z_n)` with `z_n → z` has
`z ∈ f⁻¹(F) = F` and `z` in the closure of `U`, and a component of `F` is closed in `F`.
Properness follows from §0.2 because `U` is a component of `f⁻¹(f(U))`.

*Needs:* §§0.1, 0.2; ArithmeticDynamics §§2.18, 2.28, 2.28a, 2.47; Mathlib
`connectedComponentIn`, `IsPreconnected.subset_connectedComponentIn`; Tau Ceti
`TauCeti.RiemannSurface.FiniteHolomorphicMap.ramificationDegree_eq_two_mul_degree_sub_two`,
`TauCeti.RiemannSurface.FiniteHolomorphicMap.ofMDifferentiable`.

**Checks.**

- `f(z) = z²`: the components are `{|z| < 1}` and `{|z| > 1} ∪ {∞}`, each mapped onto itself
  with degree 2 and each containing one critical point: `δ = 1 + 1 = 2d − 2`.
- `f(z) = z² − 1`: the component of `0` and the component of `−1` are exchanged, with degrees
  2 and 1, and the component of `∞` is fixed; `f⁻¹` of the component of `0` consists of the
  component of `−1` and the component of `1`, each of degree 1, with total `2 = d`.
- For a map on the sphere that is only continuous, the image of a Fatou component need not be
  open; the statement uses that a nonconstant holomorphic map is open.

### 3.2 Limit functions on a wandering component

Let `U` be a wandering Fatou component of `f`. Prove (Zakeri, §2, first paragraph of the proof of
Baker's lemma, for the constancy of the limits; that the constant lies in `J` is shown by the route
below):

- If a subsequence `f^[n_j]`, `n_j → ∞`, converges uniformly on compact subsets of `U`, the
  limit is a constant, and the constant belongs to `J`.
- For every compact `K ⊆ U` the sets `f^[n](K)` shrink to points as `n → ∞`.

Route: a nonconstant limit `g` takes the value `g(z₀)` at an isolated point, so by Hurwitz's
theorem `f^[n_j]` takes the value `g(z₀)` near `z₀` for all large `j`; then `g(z₀)` lies in
`f^[n_j](U)` for two different `j`, contradicting the disjointness of the components
`f^[n](U)`. A constant limit `c ∈ F` would put `f^[n_j](z₀)` in the component of `c` for all
large `j`, again contradicting disjointness. The second item follows from the normality of the
iterates on `U` and the first item.

*Needs:* §3.1; ArithmeticDynamics §§2.18, 2.28a; Tau Ceti `TauCeti.hurwitz`.

**Checks.**

- The statement is about wandering components only: on the periodic component `𝔻` of
  `z ↦ z²` the limit is the constant `0`, which lies in `F`.
- A constant limit need not be a fixed point: the limit points of the orbit of `U` form a set
  that the statement does not describe further.
- The second item fails for a compact set that is not contained in one component: for
  `z ↦ z²` and `K` the segment `[1/2, 2]`, the sets `f^[n](K)` contain both points near `0` and
  points near `∞`.

### 3.3 Baker's lemma

Let `U` be a wandering Fatou component of `f`. Prove (McMullen and Sullivan, *Quasiconformal
homeomorphisms and dynamics III*, Lemma 6.11; Zakeri, §2; McMullen, *Riemann Surfaces, Dynamics
and Geometry*, Lemma 5.34): there is `N` such that for every `n ≥ N` the component
`f^[n](U)` is simply connected and `f` maps it bijectively onto `f^[n+1](U)`. Consequently
`f^[k]` is injective on `f^[n](U)` for all `k ≥ 0` and `n ≥ N`.

Route. By §3.1 take `n₀` with no critical point in `f^[n](U)` for `n ≥ n₀`, and replace `U` by
`f^[n₀](U)`, so that every `f^[n] : U → U_n = f^[n](U)` is a covering map. Conjugate by a
Möbius map so that `∞ ∈ U`. Let `γ` be a loop in `U` and `γ_n = f^[n] ∘ γ`; by §3.2 the sets
`γ_n` shrink to points, and they lie in `ℂ ∖ D` for a fixed neighbourhood `D ⊆ U` of `∞`.
Let `B_n` be the union of the bounded components of `ℂ ∖ γ_n`. Then `B_n ∪ γ_n` shrinks to
points and stays outside a smaller neighbourhood of `∞`. For large `n` the set `B_n` contains
no pole of `f`: the poles lie in `f⁻¹(U)`, an open subset of `F` that meets no `U_n`,
`n ≥ 0`. So `f(B_n)` is a bounded open set with boundary in `γ_{n+1}`, hence
`f(B_n) ⊆ B_{n+1} ∪ γ_{n+1}`. All forward images of `B_n` then avoid a neighbourhood of `∞`,
so the iterates are normal on `B_n` and `B_n ⊆ F`. Each component of `B_n` has its boundary in
`γ_n ⊆ U_n`, so `B_n ∪ γ_n ⊆ U_n`: the loop `γ_n` lies in a simply connected subset of `U_n`
and is null-homotopic there. By the lifting property of coverings (§0.2), `γ` is
null-homotopic in `U`. So `U` is simply connected, and so is every `U_n`; a covering of a
simply connected domain is bijective.

*Needs:* §§0.2, 3.1, 3.2; ArithmeticDynamics §§2.8, 2.28a; Tau Ceti
`TauCeti.isSimplyConnected_iff_filledHull_subset`.

**Checks.**

- The conclusion is vacuous for `z ↦ z²`, which has no wandering component.
- For transcendental entire functions the injectivity fails. Herman's example
  `f₁(z) = z − 1 + e^(−z) + 2πi` (Bergweiler, *Iteration of meromorphic functions*, §4.5) has
  the wandering components `U_k`, the immediate basins of the superattracting fixed points
  `2πik` of `z − 1 + e^(−z)`, with `f₁(U_k) ⊆ U_(k+1)`. Since `f₁′(z) = 1 − e^(−z)` vanishes
  at `2πik`, every `U_k` contains a critical point of `f₁`, and `f₁` is injective on none of
  them. The step that fails is the first one: `f₁` has infinitely many critical points.

### Dependencies

Layer 3 uses Layer 0 and ArithmeticDynamics §§2.8, 2.18, 2.28, 2.28a, 2.47.

## Layer 4: the local theory at periodic points

In §§4.1 to 4.4, `g` is a holomorphic map defined on an open neighbourhood of `0` in `ℂ` with
`g(0) = 0` and multiplier `λ = g′(0)`. A *local coordinate* at `0` is a holomorphic map `φ`
defined near `0` with `φ(0) = 0` and `φ′(0) ≠ 0`. Statements at a fixed point of a rational
map, including a fixed point at `∞`, are obtained in a chart.

### 4.1 Koenigs linearization

Prove (Milnor, *Introductory Lectures*, Theorem 6.1, Remark 6.2 and Corollaries 6.4 and 6.5):

- If `0 < |λ| < 1` or `|λ| > 1`, there is a local coordinate `φ` with
  `φ(g(z)) = λ φ(z)` for all `z` near `0`, and any two such coordinates differ by a nonzero
  constant factor. For `0 < |λ| < 1` the coordinate with `φ′(0) = 1` is the limit of
  `g^[n](z)/λⁿ`, uniformly near `0`.
- **Global extension.** Let `f` be a rational map with an attracting fixed point `ẑ` of
  multiplier `λ ≠ 0` and *basin* `A = {z : f^[n](z) → ẑ}`. The Koenigs coordinate extends
  uniquely to a holomorphic `φ : A → ℂ` with `φ ∘ f = λ φ`; it is surjective, and its critical
  points are the `z ∈ A` such that `f^[k](z)` is a critical point of `f` for some `k ≥ 0`.
- **Parameters.** For a family `g_t(z)` holomorphic in `(t, z)`, `t` in an open subset of `ℂ`,
  with `g_t(0) = 0` and `0 < |g_t′(0)| < 1`, the coordinates `φ_t` normalized by `φ_t′(0) = 1`
  are holomorphic in `(t, z)` on a neighbourhood of each `(t₀, 0)`.

*Needs:* Mathlib `TendstoLocallyUniformlyOn.differentiableOn`, `HasStrictDerivAt.to_localInverse`;
ArithmeticDynamics §2.23a.

**Checks.**

- `g(z) = λ z` has `φ = id`.
- `g(z) = z/(2 − z)`: `φ(z) = z/(1 − z)` satisfies `φ(g(z)) = φ(z)/2`.
- For `λ = 0` the limit of `g^[n](z)/λⁿ` is undefined, and for `g(z) = z²` no local coordinate
  conjugates `g` to a linear map: `g` is not injective near `0`.

### 4.2 Böttcher coordinates

Prove (Milnor, *Introductory Lectures*, Theorem 6.7): if `g(z) = a zⁿ + a_{n+1} z^(n+1) + ⋯`
with `n ≥ 2` and `a ≠ 0`, there is a local coordinate `φ` with `φ(g(z)) = φ(z)ⁿ` near `0`, and
any two such coordinates differ by a factor that is an `(n − 1)`-st root of unity. For a
rational map `f` with a superattracting fixed point `ẑ`, the function `|φ|` extends uniquely
to a continuous function on the basin of `ẑ` with `|φ(f(z))| = |φ(z)|ⁿ`: the extension is
`|φ(z)| = |φ(f^[k](z))|^(n^(−k))` for any `k` such that `f^[k](z)` lies in a neighbourhood of `ẑ`
mapped into itself by `f` on which `φ` is defined, and the functional equation makes this
independent of `k`.

For the polynomial `z^d + c` and the fixed point `∞`, the coordinate normalized by
`φ(z)/z → 1` is the Böttcher coordinate `φ_c` of ArithmeticDynamics §3.18, which is consumed
and not constructed again; this section supplies the local theorem at an arbitrary
superattracting fixed point of an arbitrary holomorphic germ.

*Needs:* Mathlib `TendstoLocallyUniformlyOn.differentiableOn`, `Complex.exp`, `Complex.log`;
ArithmeticDynamics §§2.23a, 3.18.

**Checks.**

- `g(z) = zⁿ` has `φ = id`, and `φ(z) = ζ z` with `ζ^(n−1) = 1` also conjugates `g` to
  `w ↦ wⁿ`: `(ζ z)ⁿ = ζ · ζ^(n−1) zⁿ = ζ zⁿ`.
- `g(z) = 2 z²`: `φ(z) = 2z` gives `φ(g(z)) = 4 z² = φ(z)²`.
- The coordinate itself need not extend to the basin: for `z² + c` with `c` outside the
  Mandelbrot set the extension of `φ_c` breaks down at the critical point (ArithmeticDynamics
  §3.18), while `|φ_c|` extends.

### 4.3 The Leau–Fatou flower

Let `g(z) = z + a z^(n+1) + ⋯` with `n ≥ 1` and `a ≠ 0`, and let `N` be an open neighbourhood
of `0` on which `g` is injective, with `N′ = g(N)`. An **attracting petal** for `g` at `0` is a
connected open set `P` with compact closure contained in `N ∩ N′` such that
`g(closure P) ⊆ P ∪ {0}` and `⋂_k g^[k](closure P) = {0}`. A **repelling petal** is an
attracting petal for the inverse of `g : N → N′`. Prove (Milnor, *Introductory Lectures*,
Theorem 7.2, Corollary 7.3, Lemma 7.6):

- **The flower theorem.** There are `n` pairwise disjoint attracting petals `P_1, …, P_n` and
  `n` pairwise disjoint repelling petals `P′_1, …, P′_n` whose union with `{0}` is a
  neighbourhood `N₀` of `0`, and they alternate: `P_i` meets only `P′_i` and `P′_{i−1}`, with
  `P′_0 = P′_n`.
- **Directions.** The petals can be chosen so that `P_i` contains, near `0`, a sector about the
  ray `{v : n a vⁿ ∈ ℝ, n a vⁿ < 0}` of the `i`-th attracting direction, and `P′_i` a sector
  about a ray with `n a vⁿ > 0`.
- On the closure of an attracting petal the iterates `g^[k]` converge uniformly to `0`. An
  orbit `z, g(z), …` that stays in the domain of `g`, converges to `0` and never equals `0`
  eventually lies in one of the attracting petals.
- No periodic orbit of `g` other than `{0}` is contained in `N₀`.
- If the multiplier of a germ `g₁` at `0` is a primitive `q`-th root of unity and
  `g₁^[q] ≠ id`, then `g₁^[q](z) = z + a z^(n+1) + ⋯` with `n` a multiple of `q`, and `g₁`
  permutes the `n` attracting directions in cycles of length `q`.

*Needs:* Mathlib `HasStrictDerivAt.to_localInverse`, `analyticOrderAt`.

**Checks.**

- `g(z) = z/(1 + z) = z − z² + ⋯`: `n = 1`, `a = −1`; the attracting direction is the positive
  real axis (`−v < 0`), and `g^[k](x) = x/(1 + kx) → 0` for `x > 0`. The disc
  `{|z − r| < r}`, small `r`, is an attracting petal: in the coordinate `w = 1/z` the map is
  `w ↦ w + 1` and the disc is the half-plane `Re w > 1/(2r)`.
- `g(z) = z + z³`: `n = 2`, with two attracting directions along the imaginary axis and two
  repelling directions along the real axis.
- `g₁(z) = −z + z²`: `g₁^[2](z) = z − 2z³ + ⋯`, so `q = 2` and `n = 2`, a multiple of `q`.

### 4.4 Fatou coordinates

Let `P` be an attracting petal of `g(z) = z + a z^(n+1) + ⋯` that contains a sector
`{z : 0 < |z| < ε, |arg(z/v)| < δ}`, with `ε, δ > 0`, about a vector `v` in an attracting
direction (`n a vⁿ < 0`), as the petals of §4.3 can be chosen. Prove (Milnor, *Introductory
Lectures*, Theorem 7.7, Lemma 7.8 and Corollary 7.9):

- There is an injective holomorphic `α : P → ℂ` with `α(g(z)) = α(z) + 1` for all `z ∈ P`, and
  any two such maps differ by an additive constant: the quotient of `P` by `z ∼ g(z)` is the
  cylinder `ℂ/ℤ`. In every attracting direction there is such a petal whose image `α(P)`
  contains a right half-plane `{Re w > c}`.
- For a rational map `f` with a fixed point at which `f(z) = z + a (z − z₀)^(n+1) + ⋯` in a
  chart, and the *basin of the petal* `Ω = {z : f^[k](z) ∈ P for some k}`, the map `α` extends
  uniquely to a holomorphic `α : Ω → ℂ` with `α ∘ f = α + 1`; it is surjective.

*Needs:* §4.3; Mathlib `TendstoLocallyUniformlyOn.differentiableOn`.

**Checks.**

- `g(z) = z/(1 + z)`, `P = {|z − r| < r}` with small `r > 0`: `α(z) = 1/z` satisfies
  `α(g(z)) = α(z) + 1` and maps `P` onto the half-plane `Re w > 1/(2r)`. The sector
  `{0 < |z| < r, |arg z| < π/4}` is also an attracting petal about the attracting direction `1`,
  and `α` maps it onto `{|w| > 1/r, |arg w| < π/4}`, which contains no right half-plane: the
  half-plane needs a suitable petal.
- The sector hypothesis is needed. For the same `g` and `W = {u + iv : u > R, |v| < 1 − 1/u}`
  with `R` large, `P = {1/w : w ∈ W}` is an attracting petal, since `1 − 1/u < 1 − 1/(u + 1)`
  puts the closure of `W` translated by `1` inside `W`, and it contains no sector at `0`. Here
  `α = 1/z` maps `P` into the strip `|Im w| < 1`; `α + 10⁻⁴ sin(2πα)` is a second injective
  solution, not `α` plus a constant (on the convex `W` the derivative of `w + 10⁻⁴ sin(2πw)`
  has positive real part); and the extension of `α` to the basin of `P` takes values in the strip,
  so it is not surjective.
- `α` is unique only up to a constant: `1/z + 5` also satisfies the equation.
- Without injectivity uniqueness fails: `1/z + sin(2π/z)` satisfies the same equation on the
  petal.

### 4.5 Basins and critical points

Let `f` be a rational map of degree `d ≥ 2`. For an attracting cycle `O` of period `m`, the
*basin* is the set of points whose orbit converges to `O` and the **immediate basin** is the
union of the Fatou components that meet `O`. For a parabolic cycle `O` of period `m` with
multiplier a primitive `q`-th root of unity, each point of `O` is a fixed point of `f^[qm]` with
multiplier `1` and has attracting petals (§4.3); the **immediate basin** of `O` is the union of
the Fatou components that contain an attracting petal at a point of `O`. Prove (Milnor,
*Introductory Lectures*, Theorem 3.3, Lemma 3.4, Theorem 6.6, Corollary 7.10, Lemmas 10.2 and
10.3):

- The basin of an attracting cycle is open and contained in `F`, its boundary is contained in
  `J`, and it is a union of Fatou components. Every repelling cycle and every parabolic cycle
  is contained in `J`. The basin of an attracting petal as in §4.4 is a union of Fatou
  components, and the parabolic point is in the boundary of each of its petals' components.
- The immediate basin of an attracting cycle has exactly `m` components, permuted cyclically,
  and each is a periodic Fatou component of period `m`. The immediate basin of a parabolic
  cycle with `n` attracting petals at each point has `nm` components, each periodic of period
  dividing `qm`.
- **Critical points.** The immediate basin of every attracting cycle contains a critical point
  of `f`, and so does the immediate basin of every parabolic cycle. More precisely, for a
  parabolic cycle every Fatou component `U` that contains an attracting petal at a point of `O`
  contains a critical point of `f^[qm]`, so one of the components `U, f(U), …, f^[qm−1](U)`
  contains a critical point of `f`. For an attracting fixed point with multiplier `λ ≠ 0` there
  is a largest disc `D(0, r)` to which the inverse of the Koenigs coordinate extends
  holomorphically, and the boundary of its image contains a critical point of `f`.

Route for critical points: a local inverse of the Koenigs coordinate, or of the Fatou
coordinate on a right half-plane, is continued along radii, or along horizontal lines to the
left; if no critical point obstructs the continuation it defines a nonconstant holomorphic map
from `ℂ` into the Fatou component of the fixed point or of the petal, which is hyperbolic,
contradicting §1.1. The case of a cycle follows from the case of a fixed point of an iterate and
the chain rule.

*Needs:* §§1.1, 3.1, 4.1, 4.3, 4.4; ArithmeticDynamics §§2.14, 2.18, 2.23a, 2.28, 2.47.

**Checks.**

- `z ↦ z²`: the attracting fixed points `0` and `∞` are critical; their immediate basins are
  the two Fatou components.
- `z ↦ z² + 1/4` has the parabolic fixed point `1/2` with multiplier `1` and one petal; the
  critical point `0` lies in its immediate basin and its orbit increases to `1/2`.
- `z ↦ z² − 1`: the attracting cycle `{0, −1}` has period 2 and its immediate basin has two
  components; the critical point `0` is on the cycle.
- `z ↦ z + z³` has the parabolic fixed point `0` with two petals, along `iℝ₊` and `−iℝ₊`. They
  lie in two different components, each mapped into itself: complex conjugation exchanges them,
  a component containing both would meet `ℝ`, and every real `x ≠ 0` has `|x + x³| > |x|` and
  escapes to `∞`. The critical points `±i/√3` lie one in each, so the per-component statement is
  stronger than one critical point for the whole immediate basin.
- A Möbius map such as `z ↦ z/2` has an attracting fixed point whose basin `ℂ` contains no
  critical point: the hypothesis `d ≥ 2` is needed, and the basin `ℂ` is not hyperbolic.

### 4.6 The number of nonrepelling cycles

Let `f` be a rational map of degree `d ≥ 2`. Prove (Milnor, *Introductory Lectures*, Theorem
10.1 and Lemmas 10.4 and 10.6):

- `f` has at most `2d − 2` cycles that are attracting or parabolic. A polynomial of degree
  `d ≥ 2` has at most `d − 1` such cycles in `ℂ`.
- `f` has at most `4d − 4` indifferent cycles whose multiplier is not `1`.
- Hence `f` has at most `6d − 6` cycles that are not repelling.

Route: immediate basins of distinct attracting or parabolic cycles are disjoint and each
contains a critical point (§4.5), and there are at most `2d − 2` critical points (Tau Ceti's
`TauCeti.RiemannSurface.FiniteHolomorphicMap.ramificationDegree_eq_two_mul_degree_sub_two`). For
the second item write `f = P/Q` and perturb in the family
`f_t = ((1 − t) P + t X^d)/((1 − t) Q + t)`: each indifferent cycle with multiplier other than
`1` continues holomorphically in `t` near `0` by the implicit function theorem, with multiplier
`λ_j(t)`; this function is not constant, because it continues along a path to `t = 1`, where
`f_1 = z^d` has no indifferent cycle. So for a suitable small `t` at least half of these cycles
are attracting for `f_t`, and the first item applies to `f_t`.

*Needs:* §§0.1, 4.5; ArithmeticDynamics §§2.14, 2.23a; Mathlib
`AnalyticOnNhd.eqOn_of_preconnected_of_frequently_eq`; Tau Ceti
`TauCeti.RiemannSurface.FiniteHolomorphicMap.ramificationDegree_eq_two_mul_degree_sub_two`,
`TauCeti.RiemannSurface.FiniteHolomorphicMap.ofMDifferentiable`.

**Checks.**

- `z ↦ z²` has exactly `2 = 2d − 2` attracting cycles, the fixed points `0` and `∞`.
- `z ↦ z² + 1/4` has the parabolic fixed point `1/2` and the attracting fixed point `∞`:
  two cycles, again `2d − 2`.
- The bound `6d − 6` is not sharp; the sharp bound `2d − 2` for all nonrepelling cycles is
  Shishikura's theorem, which is not part of this roadmap.

### 4.7 Irrationally indifferent points

Let `f` be a rational map of degree `d ≥ 2` and `z₀` a fixed point with multiplier
`λ = exp(2πi t)`, `t` irrational. The point `z₀` is a **Siegel point** if there is a local
coordinate `φ` at `z₀` with `φ ∘ f = λ φ`, and a **Cremer point** otherwise. Prove (Milnor,
*Introductory Lectures*, Lemma 8.1):

- `z₀` is a Siegel point if and only if `z₀ ∈ F`, and a Cremer point if and only if `z₀ ∈ J`.
- If `z₀` is a Siegel point and `U` is the Fatou component containing it, there is a
  biholomorphism `h : U → 𝔻` with `h(z₀) = 0` and `h(f(z)) = λ h(z)` for all `z ∈ U`.

Route: if `z₀ ∈ F`, the component `U` of `z₀` is mapped into itself with a fixed point that is
not attracting, so by §2.1 the map `f : U → U` is of finite order or a rotation; finite order
is excluded because `λ` is not a root of unity, and `𝔻 ∖ {0}` and the annulus are excluded
because the rotation of `S` has no fixed point there. The converse is the normality of the
iterates of a rotation.

*Needs:* §§2.1, 3.1; ArithmeticDynamics §§2.18, 2.23a.

**Checks.**

- The definition applies to periodic points through the iterate: a point of period `p` is a
  Siegel point when it is one for `f^[p]`.
- For `f(z) = λ z + z²` with `λ = exp(2πi t)` and `t` rational the fixed point `0` is
  parabolic and belongs to `J` (§4.5); it is neither a Siegel point nor a Cremer point, since
  those are defined for irrational `t` only.

### Dependencies

Layer 4 uses Layers 0 to 3 and ArithmeticDynamics §§2.14, 2.18, 2.23a, 2.28, 2.47, 3.18.

## Layer 5: periodic components

Throughout this layer `f` is a rational map of degree `d ≥ 2`, `U` is a Fatou component and
`p ≥ 1` is an integer with `f^[p](U) = U`. Write `g = f^[p]`, a rational map of degree `d^p`.

### 5.1 The five types

Define five predicates on the pair `(U, p)` (Milnor, *Introductory Lectures*, Theorem 13.1 and
the description of periodic components after its proof; Lemma 8.1 and the definition after it for
Siegel discs; the definition opening §12 for Herman rings).

- **Attracting.** There is `x₀ ∈ U` with `g(x₀) = x₀`, multiplier `λ` with `0 < |λ| < 1`, and
  `g^[n](z) → x₀` for every `z ∈ U`.
- **Superattracting.** The same with `λ = 0`.
- **Parabolic.** There is `x₀` in the boundary of `U` with `g(x₀) = x₀` and multiplier `1`,
  and `g^[n](z) → x₀` for every `z ∈ U`.
- **Siegel disc.** There are a biholomorphism `h : U → 𝔻` and an irrational `t` with
  `h(g(z)) = exp(2πi t) h(z)` for all `z ∈ U`.
- **Herman ring.** There are `r > 1`, a biholomorphism `h : U → {1 < |w| < r}` and an
  irrational `t` with `h(g(z)) = exp(2πi t) h(z)` for all `z ∈ U`.

Prove the basic API.

- The five predicates are pairwise exclusive.
- If `(U, p)` has one of the types, then `(U, kp)` has the same type for every `k ≥ 1`, with
  multiplier `λ^k` in the first case and rotation number `k t` in the last two; and
  `(f(U), p)` has the same type as `(U, p)`.
- If `m` is a Möbius map, the type of `(m(U), p)` for `m ∘ f ∘ m⁻¹` is the type of `(U, p)`
  for `f`.
- `(U, p)` is attracting or superattracting if and only if `U` is a component of the immediate
  basin of an attracting cycle (§4.5) whose period divides `p`. `(U, p)` is parabolic if and
  only if `U` is a component of the immediate basin of a parabolic cycle and `g` fixes the
  point of the cycle in the boundary of `U` with multiplier `1`.
- In the last two types `g : U → U` is bijective, `U` contains no critical point of `g`, and
  the closure of every orbit of `g` in `U` is `h⁻¹` of a circle `|w| = c`; in the Siegel case
  `h⁻¹(0)` is a Siegel point of `g` (§4.7).

*Needs:* §§3.1, 4.5, 4.7; ArithmeticDynamics §§2.23a, 2.28a.

**Checks.**

- `z ↦ z²`, `U = 𝔻`, `p = 1`: superattracting. `z ↦ z² + 1/4` and the component containing
  `0`: parabolic with `x₀ = 1/2`. `z ↦ z² − 1` and the component of `0`: superattracting with
  `p = 2`; with `p = 1` the hypothesis `f(U) = U` fails.
- The Blaschke product `z ↦ z (z − 1/2)/(1 − z/2)` maps `𝔻` to itself with the fixed point
  `0` of multiplier `−1/2`: `(𝔻, 1)` is attracting with `0 < |λ| < 1`.
- For a Siegel disc `(U, p)` with rotation number `t`, the pair `(U, 2p)` is a Siegel disc with
  rotation number `2t`, again irrational. For a Siegel disc the rotation number is determined
  modulo integers: two choices of `h` differ by an automorphism `A` of `𝔻` with
  `A(exp(2πi t) w) = exp(2πi t′) A(w)` for their rotation numbers `t`, `t′`; so `A(0)` is fixed
  by the rotation by `t′`, hence `A(0) = 0`, `A` is a rotation and `t′ − t` is an integer. For a
  Herman ring it is
  determined only up to sign and integers: `h` and `r/h` both map `U` onto `{1 < |w| < r}` and
  conjugate `g` to the rotations by `t` and `−t`.

### 5.2 The classification

Prove (Milnor, *Introductory Lectures*, Theorem 13.1 and the discussion after its proof;
McMullen, *Riemann Surfaces, Dynamics and Geometry*, Theorem 5.20): for every Fatou component
`U` and every `p ≥ 1` with `f^[p](U) = U`, exactly one of the five predicates of §5.1 holds for
`(U, p)`.

Route. `U` is a hyperbolic domain and `g = f^[p]` maps it into itself, so one of the four cases of
§2.1 holds. Case (a) is the attracting or superattracting type. Case (c) is impossible: if `g^[q] =
id` on `U`, then the rational map `g^[q]` of degree `d^(pq) ≥ 2` is the identity on the sphere by
the identity theorem. In case (d) the set `S` is not `𝔻 ∖ {0}`: the map `h⁻¹ : 𝔻 ∖ {0} → U` omits
three points of `J`, so it extends to a holomorphic map `ψ : 𝔻 → OnePoint ℂ` with `g ∘ ψ = ψ ∘ (w ↦
exp(2πi t) w)`. The open set `ψ(𝔻) = U ∪ {ψ(0)}` is mapped into itself by `g` and omits all but at
most one point of the infinite set `J`, so the iterates of `g` are normal on it (ArithmeticDynamics
§2.8) and `ψ(0) ∈ F`. Since `ψ(0)` is in the closure of `U`, it is in `U`, so `ψ(0) = ψ(w)` for some
`w ≠ 0`; as `ψ` is open near `0` and near `w`, the map `h⁻¹` is not injective, a contradiction. So
(d) gives a Siegel disc or a Herman ring. In case (b), by §2.2 all orbits converge to a fixed point
`x₀` of `g` in the boundary of `U`, so `x₀ ∈ J`. Join `z₀ ∈ U` to `g(z₀)` by a path in `U` and
extend it by `p(t + 1) = g(p(t))`; the snail lemma (§2.3) gives `|λ| < 1` or `λ = 1` for the
multiplier of `x₀`, and `|λ| < 1` is excluded because attracting points lie in `F` (§4.5). So `λ =
1`, the parabolic type.

*Needs:* §§2.1, 2.2, 2.3, 3.1, 4.5, 5.1; ArithmeticDynamics §§2.8, 2.28, 2.47; Mathlib
`AnalyticOnNhd.eqOn_of_preconnected_of_frequently_eq`.

**Checks.**

- For `z ↦ z²` both components are superattracting; for `z ↦ z² + 1/4` the bounded component is
  parabolic and the component of `∞` is superattracting.
- A Möbius rotation `z ↦ exp(2πi t) z` has Fatou set the whole sphere, which is not
  hyperbolic, and fits none of the five types: the hypothesis `d ≥ 2` is used through the
  infinitude of `J`.
- A rational map whose Julia set is the whole sphere, such as the Lattès map
  `(z² + 1)²/(4z(z² − 1))`, has no Fatou component, and the theorem says nothing about it.

### 5.3 Rotation domains and the critical orbits

Let `(U, p)` be a Siegel disc or a Herman ring. Prove (Milnor, *Introductory Lectures*,
Corollary 11.4 and Lemma 12.7):

- Every point of the boundary of `U` belongs to the closure of the forward orbit
  `{f^[n](c) : n ≥ 0}` of some critical point `c` of `f`.
- The boundary of a Herman ring has exactly two connected components, and each is infinite.
  The boundary of a Siegel disc is connected and infinite.

Route for the first item: if a disc `D` about a boundary point `z₀` met no critical orbit,
every branch of `g^[−n]` would be defined on `D`; these branches omit the three points of a
cycle outside `D`, so they form a normal family, and the branches that carry `D ∩ U` into `U`
are rotations in the coordinate `h`. A limit of these branches is injective or constant on `D`
(Hurwitz); it is a rotation on `D ∩ U`, hence injective, and so its inverse, a limit of
iterates of `g`, is defined near `z₀`. Then the iterates of `g` are normal near `z₀ ∈ J`, a
contradiction.

*Needs:* §§3.1, 5.1; ArithmeticDynamics §§2.8, 2.18, 2.35, 2.47; Tau Ceti `TauCeti.hurwitz_injOn`.

**Checks.**

- The statement gives no critical point inside `U`, in agreement with §5.1; the critical orbit
  accumulates on the boundary from outside `U`.
- For the attracting type the corresponding statement is §4.5: a critical point lies in the
  immediate basin itself.

### 5.4 Finiteness of the cycles of components that are not Herman rings

A *cycle of components* is a set `{U, f(U), …, f^[p−1](U)}` with `f^[p](U) = U`. Prove:

- The number of cycles of components of attracting, superattracting or parabolic type is at
  most `2d − 2`.
- The number of cycles of Siegel discs is at most `4d − 4`.

Route: distinct cycles of components of the first three types contain critical points in
disjoint sets of components (§4.5), and each cycle of Siegel discs contains an irrationally
indifferent cycle, to which §4.6 applies. The number of cycles of Herman rings is bounded in
QuasiconformalDeformationsOfRationalMaps, by a different method.

*Needs:* §§4.5, 4.6, 5.1, 5.2.

**Checks.**

- `z ↦ z²` has two cycles of components, both superattracting, equal to `2d − 2`.
- A Siegel disc of period `p` contains exactly one point of its indifferent cycle, so the
  count is of cycles, not of components.

### Dependencies

Layer 5 uses Layers 2, 3 and 4 and ArithmeticDynamics §§2.8, 2.18, 2.28, 2.35, 2.47.

## Scope and ownership

This roadmap owns:

- the dictionary between holomorphic self-maps of `OnePoint ℂ`, the rational maps of
  ArithmeticDynamics and rational functions, with the explicit formula for coprime polynomials
  (§0.1);
- proper holomorphic maps between domains of the sphere, their degree and the unbranched case
  (§0.2);
- the hyperbolic distance of a domain of the sphere whose complement has at least three
  points, the Schwarz–Pick lemma with its dichotomy between coverings and strict contractions,
  the shrinking of hyperbolic balls at the boundary, and the normality of maps into a hyperbolic
  domain with the description of limits (Layer 1);
- the classification of the iteration of a holomorphic self-map of a hyperbolic domain, the
  boundary fixed point of an escaping map, and the snail lemma (Layer 2);
- every theorem about the components of the Fatou set of a rational map of degree at least 2
  that is proved without quasiconformal maps: images and preimages of components, limit
  functions on wandering components, Baker's lemma, basins and their critical points, the count
  of nonrepelling cycles, the Siegel and Cremer alternative, the five types of periodic
  component and their classification, and the boundary of rotation domains (Layers 3 to 5);
- the Koenigs, Böttcher and Leau–Fatou normal forms and Fatou coordinates of a holomorphic germ
  at a fixed point (§§4.1 to 4.4).

The following belong elsewhere.

- ArithmeticDynamics §§2.18, 2.28 and 2.28a own the Fatou set, its invariance, its components
  and the predicates periodic, eventually periodic and wandering; §§2.35 and 2.47 own the
  density of repelling cycles and the blowing-up property; §2.8 owns the normality of families
  omitting three values; §§2.14 and 2.23a own multipliers of cycles and their classes; §3.18
  owns the Böttcher coordinate of `z^d + c` at `∞` and external rays. None of these is stated
  again here.
- ConformalMappingPartII §§1.1 to 1.6 own the holomorphic universal covering of a plane domain
  omitting two points, its uniqueness and lifting property, the conformal radius and the deck
  group of the covering. Layer 1 transports them to domains of the sphere and builds the
  distance; it does not construct a covering.
- The Poincaré distance of the unit disc, the Schwarz–Pick lemma in the disc and the
  classification of disc automorphisms are in Tau Ceti. Julia's lemma, the Julia–Wolff–
  Carathéodory theorem and the Denjoy–Wolff theorem for self-maps of the disc are not used: the
  boundary fixed point of §2.2 is obtained from the extension of the map across the boundary.
- The count of the critical points of a rational map of degree `d ≥ 1`, `2d − 2` with
  multiplicity, is in Tau Ceti:
  `TauCeti.RiemannSurface.FiniteHolomorphicMap.ramificationDegree_eq_two_mul_degree_sub_two`
  applied to `TauCeti.RiemannSurface.FiniteHolomorphicMap.ofMDifferentiable`.
- The nonexistence of wandering components, the bound on the number of cycles of Herman rings
  and every statement proved by quasiconformal deformation belong to
  QuasiconformalDeformationsOfRationalMaps.
- The following are not part of this roadmap: the Riemann–Hurwitz formula for proper maps of
  domains of finite connectivity and the connectivity of Fatou components; the theorems of
  Siegel, Brjuno, Yoccoz and Herman on the existence of Siegel discs and Herman rings, and the
  existence of Cremer points; Shishikura's sharp bound `2d − 2` on nonrepelling cycles; the
  postcritical set, hyperbolic and subhyperbolic rational maps and expanding metrics; the
  holomorphic fixed point formula; local connectivity of Julia sets and prime ends;
  transcendental entire and meromorphic functions, for which ArithmeticDynamics §2.28a defines
  the components.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Topology/Compactification/OnePoint/Basic.lean`: `OnePoint`.
  `Mathlib/Topology/Compactification/OnePoint/ProjectiveLine.lean`:
  `OnePoint.equivProjectivization`.
- `Mathlib/Topology/UniformSpace/OfCompactT2.lean`: `uniformSpaceOfCompactR1`.
  `Mathlib/Topology/UniformSpace/Equicontinuity.lean`: `UniformEquicontinuousOn`.
- `Mathlib/Topology/Connected/Basic.lean`: `connectedComponentIn`,
  `IsPreconnected.subset_connectedComponentIn`.
- `Mathlib/Topology/Maps/Proper/Basic.lean`: `IsProperMap`.
  `Mathlib/Topology/Covering/Basic.lean`: `IsCoveringMap`.
  `Mathlib/Topology/Homotopy/Lifting.lean`: `IsCoveringMap.injective_path_homotopic_map`.
  `Mathlib/AlgebraicTopology/FundamentalGroupoid/SimplyConnected.lean`: `IsSimplyConnected`.
- `Mathlib/Geometry/Manifold/MFDeriv/Defs.lean`: `MDifferentiable`, `MDifferentiableOn`.
- `Mathlib/Analysis/Analytic/Order.lean`: `analyticOrderAt`.
  `Mathlib/Analysis/Analytic/IsolatedZeros.lean`:
  `AnalyticOnNhd.eqOn_of_preconnected_of_frequently_eq`.
- `Mathlib/Analysis/Complex/LocallyUniformLimit.lean`:
  `TendstoLocallyUniformlyOn.differentiableOn`.
- `Mathlib/Analysis/Complex/Liouville.lean`: `Differentiable.apply_eq_apply_of_bounded`.
- `Mathlib/FieldTheory/RatFunc/Defs.lean`: `RatFunc`.

### From Tau Ceti

All paths are relative to the Tau Ceti repository.

- `TauCeti/Geometry/Manifold/Instances/OnePoint/Basic.lean`: `OnePoint.affineChart`,
  `OnePoint.invChart`, `OnePoint.instChartedSpace`, `OnePoint.instIsManifold`.
  `TauCeti/Geometry/Manifold/Instances/OnePoint/Moebius.lean`:
  `Matrix.GeneralLinearGroup.contMDiff_smul_coe`, `OnePoint.instContMDiffConstSMul`.
- `TauCeti/Analysis/Complex/RiemannSurface/LocalMultiplicity.lean`:
  `TauCeti.RiemannSurface.localMultiplicity`,
  `TauCeti.RiemannSurface.localMultiplicity_eq_one_iff_isLocalDiffeomorphAt`.
  `TauCeti/Analysis/Complex/RiemannSurface/Degree.lean`: `TauCeti.RiemannSurface.degree`,
  `TauCeti.RiemannSurface.fiberMultiplicitySum`,
  `TauCeti.RiemannSurface.isLocallyConstant_fiberMultiplicitySum_of_isProperMap`,
  `TauCeti.RiemannSurface.FiniteHolomorphicMap.ofMDifferentiable`, a holomorphic map of a compact
  connected Riemann surface taking two values as a finite holomorphic map.
  `TauCeti/Analysis/Complex/RiemannSurface/Ramification.lean`:
  `TauCeti.RiemannSurface.ramificationDegree`, the sum of `localMultiplicity f z − 1` over all `z`.
  `TauCeti/Analysis/Complex/RiemannSurface/Differential/Canonical/Degree.lean`:
  `TauCeti.RiemannSurface.FiniteHolomorphicMap.ramificationDegree_eq_two_mul_degree_sub_two`, a
  finite holomorphic self-map of the sphere has ramification degree `2 deg f − 2`.
  `TauCeti/Analysis/Complex/RiemannSurface/OpenMapping.lean`:
  `TauCeti.RiemannSurface.isOpenMap_of_forall_not_eventuallyConst`.
- `TauCeti/Analysis/Complex/RiemannSurface/RationalFunction.lean`:
  `TauCeti.RiemannSurface.MeromorphicFunction.ratFuncEquiv`.
  `TauCeti/Analysis/Complex/RiemannSurface/RationalFunction/Branch.lean`:
  `TauCeti.RiemannSurface.FiniteHolomorphicMap.sphereRatFunc`, with the local multiplicities of
  a rational function at finite points, poles and `∞`.
- `TauCeti/Analysis/Complex/Conformal/PointedCover.lean`: `TauCeti.PointedCover`,
  `TauCeti.PointedCover.isCoveringMap_coverMap`,
  `TauCeti.PointedCover.existsUnique_eqOn_comp_const_mul`,
  `TauCeti.PointedCover.exists_differentiableOn_lift`.
- `TauCeti/Analysis/Complex/Conformal/Hyperbolic/Distance.lean`: `TauCeti.hyperbolicDist`.
  `TauCeti/Analysis/Complex/Conformal/SchwarzPick/Basic.lean`:
  `TauCeti.pseudoHyperbolicExpr_map_le_unitDisc`.
  `TauCeti/Analysis/Complex/Conformal/SchwarzPick/Derivative.lean`:
  `TauCeti.norm_deriv_div_one_sub_norm_sq_le`.
  `TauCeti/Analysis/Complex/Conformal/Poincare/MetricSpace.lean`:
  `TauCeti.PoincareDisc.instMetricSpace`.
  `TauCeti/Analysis/Complex/Conformal/UnitDisc/Automorphism/Classification.lean`:
  `TauCeti.exists_forall_unitDisc_eq_unitDiscStandardAutomorphismEquiv`, every holomorphic
  automorphism of `𝔻` is `z ↦ u (z − a)/(1 − ā z)` with `|u| = 1` and `|a| < 1`.
- `TauCeti/Analysis/Complex/Conformal/Hurwitz.lean`: `TauCeti.hurwitz`, `TauCeti.hurwitz_injOn`.
  `TauCeti/Analysis/Complex/Conformal/SimplyConnected.lean`:
  `TauCeti.isSimplyConnected_iff_filledHull_subset`.
  `TauCeti/Analysis/Complex/Conformal/RiemannMapping/Existence.lean`: `TauCeti.riemannMapping`.

### From TauCetiRoadmap.ArithmeticDynamics

- §0.18: the monoid `RationalMap ℂ`, its degree and `toRatFunc`. §0.19: the action `toEnd` on
  `ℙ ℂ (Fin 2 → ℂ)`. §0.21: Möbius maps as the units. §0.31: `criticalPoints`. §0.33: the
  multiplier at a fixed point.
- §2.8: a family of holomorphic maps from a plane domain to the sphere omitting three fixed points
  is normal for the uniformity of the sphere, and limits are holomorphic maps to the sphere.
- §2.14: the multiplier of a cycle. §2.23a: attracting, superattracting, indifferent and
  repelling cycles, and the number `e_f`.
- §2.18: `classicalFatou`, `classicalJulia`, openness, and the normal-family form on the sphere.
  §2.28: complete invariance, invariance under iterates and under Möbius conjugation.
- §2.28a: Fatou components, the components `U_n`, periodic, eventually periodic and wandering
  components and their dichotomy.
- §2.35: the closure of the repelling periodic points is the Julia set. §2.47: the Julia set is
  nonempty and perfect, and an open set meeting it is eventually mapped over every compact set
  that avoids the exceptional points.
- §3.18: the Böttcher coordinate of `z^d + c` at `∞`.

### From TauCetiRoadmap.ConformalMappingPartII

- §1.1: for a connected open `Ω ⊆ ℂ` omitting two points and `a ∈ Ω`, a pointed cover
  `PointedCover Ω a` exists. §1.2: its uniqueness up to rotation and the lifting of holomorphic
  maps of the disc. §1.3: the conformal radius `R(Ω, a) = |F′(0)|`. §1.4: `|φ′(0)| ≤ R(Ω, a)`
  for holomorphic `φ : 𝔻 → Ω` with `φ(0) = a`, with equality exactly for coverings. §1.5:
  monotonicity of the conformal radius. §1.6: the deck transformations of a pointed cover are
  holomorphic automorphisms of `𝔻` acting freely, with quotient `Ω`.

## References

- I. N. Baker, J. Kotus and Lü Yinian, *Iterates of meromorphic functions IV: Critically finite
  functions*, Results Math. 22 (1992), 651–656 (cited by McMullen and Sullivan as a source of
  Baker's lemma).
- W. Bergweiler, *Iteration of meromorphic functions*, Bull. Amer. Math. Soc. (N.S.) 29
  (1993), 151–188, [arXiv:math/9310226](https://arxiv.org/abs/math/9310226): §4.5 (Herman's
  entire functions with wandering domains).
- C. T. McMullen, *Riemann Surfaces, Dynamics and Geometry*, course notes, Harvard University,
  on the author's web page: §5.5, Theorem 5.20 (classification of periodic components); §5.11,
  Lemma 5.34 (Baker's lemma).
- C. T. McMullen and D. P. Sullivan, *Quasiconformal homeomorphisms and dynamics III: The
  Teichmüller space of a holomorphic dynamical system*, Adv. Math. 135 (1998), 351–395: §6.3,
  Lemma 6.11.
- J. Milnor, *Dynamics in One Complex Variable: Introductory Lectures*, Stony Brook IMS
  preprint 1990/5, [arXiv:math/9201272](https://arxiv.org/abs/math/9201272). Locators in this
  roadmap refer to this version: §2 (Lemmas 2.2 and 2.4, Theorem 2.5, Remark 2.6); §3
  (Theorem 3.3, Lemma 3.4); §4 (Theorem 4.3, Addendum 4.4, Lemmas 4.5 and 4.6); §6 (Theorem 6.1,
  Remark 6.2, Corollaries 6.4 and 6.5, Theorems 6.6 and 6.7); §7 (Theorem 7.2, Corollary 7.3,
  Lemma 7.6, Theorem 7.7, Lemma 7.8, Corollaries 7.9 and 7.10); §8 (Lemma 8.1 and the definition
  after it); §10 (Theorem 10.1, Lemmas 10.2 to 10.6); §11 (Corollary 11.4); §12 (the definition
  at its opening, Lemma 12.7); §13 (Theorem 13.1 and the discussion after its proof, Lemma 13.2,
  Corollary 13.3); Appendix E. The third edition (Annals of Mathematics Studies 160, Princeton
  University Press, 2006) has the same statements under a different numbering.
- S. Zakeri, *Sullivan's proof of Fatou's no wandering domain conjecture*, notes, 2002,
  [zakerimath.com/notes/wander.pdf](https://zakerimath.com/notes/wander.pdf): §1 (set up), §2
  (Baker's lemma and the limit functions).

### Existing formalizations

- [no-wandering-domains](https://github.com/will1491/no-wandering-domains) by Ziang Li and
  Yusheng Luo (described in *Formalization of Sullivan's No Wandering Domains Theorem in Lean*,
  [arXiv:2609.16027](https://arxiv.org/abs/2609.16027)), on Lean and Mathlib `v4.33.0` with
  the RMT4 and Carleson projects as dependencies, without `sorry` or added axioms, contains
  Lean proofs of the Montel–Carathéodory theorem for the sphere
  (`montel_caratheodory_sphere`), of the perfectness of the Julia set and the density of
  repelling periodic points in it, and of the reduction of a wandering component to one on
  which every iterate is injective (`exists_wandering_injective_package`, by an argument with
  loops and winding numbers in the manner of Baker's lemma). Its sphere is `OnePoint ℂ`, a
  rational map is a map of the form `toSphereMap` of a pair of polynomials with nonzero
  denominator, and its Fatou set is the set of points with a neighbourhood on which every
  sequence of iterates has a subsequence converging locally uniformly for the spherical
  metric. Coordinate with its authors before integrating code, as required by the repository's
  contribution rules; it is not a dependency of these targets.
- [lean-CKMA](https://github.com/bjbraams/lean-CKMA) by Bastiaan Braams (Apache-2.0; read at
  commit `830a650`, on Lean `v4.36.0`) proves the local statements of §§4.1 and 4.2 without
  `sorry`: in `CKMA/Dynamics/Complex/Linearization/Koenigs.lean` the Koenigs coordinate at an
  attracting and at a repelling fixed point and its uniqueness once normalized
  (`CKMA.exists_koenigsCoordinate_of_norm_lt_one`, `CKMA.exists_koenigsCoordinate_of_norm_gt_one`,
  `CKMA.koenigsCoordinate_eventuallyEq_of_analyticAt`), and in
  `CKMA/Dynamics/Complex/Linearization/Boettcher.lean` the Böttcher coordinate at a
  superattracting fixed point and its uniqueness up to an `(n − 1)`-st root of unity
  (`CKMA.exists_boettcherCoordinate_of_analyticAt`, `CKMA.boettcherCoordinate_eq_mul_unity`).
  Coordinate with its author before integrating code; it is not a dependency of these targets.
