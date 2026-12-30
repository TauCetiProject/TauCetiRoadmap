# Roadmap: normalized links and model functions

**Summary.** Many constructions of birational geometry modify a scheme only inside a closed subset
`Z` and are controlled by the valuations centred in `Z`; this roadmap builds the spaces that carry
them. For a locally Noetherian scheme `X`, a point of `X^ℶ` is a pair `(ζ, p)` of a point `ζ` of `X`,
its centre, and a multiplicative seminorm `p` on `𝒪_{X,ζ}` bounded by `1` and smaller than `1`
exactly on the maximal ideal; its support is the point of `X` given by the prime `{p = 0}` of
`𝒪_{X,ζ}`, and `ℝ_{>0}` acts by `p ↦ p^t`. For `X` of finite type over a trivially valued field,
`X^ℶ` is Thuillier's Berkovich space of `X`. For closed `Z`, the *punctured tube* `T(X, Z)` is the set
of points with centre in `Z` and support outside `Z`, and the *normalized link* `NL(X, Z)` is its
quotient by scaling. Over a complete discrete valuation ring with uniformizer `ϖ`, the Berkovich
generic fibre of a model `𝒳` is the slice `|ϖ| = e⁻¹` of `T(𝒳, 𝒳_k)`, so the trivially and the
discretely valued settings are one.

The headline theorems are these. Let `X` be locally Noetherian and `Z ⊆ X` closed. Then `NL(X, Z)` is
Hausdorff, compact when `X` is Noetherian, homeomorphic to the slice `v(𝔞) = 1` of `T(X, Z)` for every
coherent ideal `𝔞` with zero locus `Z`, and unchanged by every proper morphism that is an isomorphism
over `X ∖ Z`. If moreover `Z` is nowhere dense and `I`, `J` are coherent ideals with `V(I) ⊆ Z`, then
`J` lies in the integral closure of `I` on every affine open exactly when `v(J) ≥ v(I)` on `T(X, Z)`.
If `X` is Noetherian, the rational combinations of the functions `log|𝔟|`, `V(𝔟) ⊆ Z`, are dense in
the continuous functions on every slice, and those of the functions of flag ideals are dense in
`C(X^ℶ, ℝ)`; for a normal integral proper scheme `X` over the fraction field of a complete discrete
valuation ring, of any residue characteristic, the model functions of vertical divisors on its models
are dense in `C(X^an, ℝ)`. If `X` is a Noetherian quasi-excellent `ℚ`-scheme with `X ∖ Z` regular and
dense, and `V(𝔞) = Z`, the slice `v(𝔞) = 1` is the inverse limit, along continuous retractions, of
the dual complexes of the strict normal crossings preimages of `Z` on the log resolutions of `(X, 𝔞)`.
Over a perfect trivially valued field, the punctured tube of a strict normal crossings divisor `D`
contracts onto its skeleton, homeomorphic to `|Δ(D)| × (0, ∞)`, so it and the normalized link have
the homotopy type of the dual complex `|Δ(D)|`; at a normal point of a surface, the normalized link is
the largest Hausdorff quotient of the Zariski–Riemann space.

TropicalAndBerkovichArithmetic supplies the analytification with which `X^ℶ` and generic fibres are
compared, and the analytic spaces in which they live; IntegralClosureOfIdealsAndReductionsPartII
integral closure and its valuative criterion; LocalUniformization the monomial valuations that become
the points of skeleta; ResolutionOfSingularitiesCharacteristicZero the principalizations behind log
resolutions; ConeComplexesAndSubdivisions the cone complexes in which dual complexes live;
ToroidalEmbeddings the étale charts behind the contraction.

The layers below build this in order: Layer 1 the space `X^ℶ` with its centre, support, scaling and
values of ideals; Layer 2 tubes, normalized links, generic fibres of models, links at infinity and
at closed points, the map from the Zariski–Riemann space, and the analytic structure over a trivially
valued field with special formal schemes; Layer 3 divisorial points and integral closure on the
punctured tube; Layer 4 the density theorems; Layer 5 dual complexes, skeleta with their retractions,
log resolutions, the limit theorems and the contraction onto the skeleton with its homotopy types.

## Conventions

- **Seminorms.** A seminorm on a commutative ring `A` is a Mathlib `MulRingSeminorm A`: `p(0) = 0`,
  `p(1) = 1`, `p(ab) = p(a)p(b)`, `p(a + b) ≤ p(a) + p(b)`. For a point `x = (ζ, p)` of `X^ℶ` and a germ
  `f ∈ 𝒪_{X,ζ}`, write `|f|(x) = p(f)` and `v_x(f) = −log |f|(x) ∈ [0, ∞]`, with natural logarithms.
  Prose is additive (`v`), Lean is multiplicative (`p`): `v_x(f) ≥ v_x(g)` is `|f|(x) ≤ |g|(x)`.
- **Centre and support.** `c(x) = ζ`; `s(x)` is the point of `X` (a generization of `ζ`) whose prime
  in `𝒪_{X,ζ}` is the kernel `{p = 0}`. The *trivial point* `σ(ξ)` of `ξ ∈ X` is `(ξ, p)` with `p` the
  trivial absolute value of `κ(ξ)` pulled back to `𝒪_{X,ξ}`.
- **Scaling.** `t ∈ ℝ_{>0}` acts by `x^t = (ζ, p^t)`, so `v_{x^t} = t·v_x`. Witness: on
  `𝔸¹_k = Spec k[u]` let `x_r = (0, r^{ord₀})` for `0 < r < 1`; then `x_r^t = x_{r^t}`,
  `v_{x_r}(u) = −log r`, and `x_{1/e}` is the point with `v(u) = 1`.
- **Ideals.** A *coherent ideal* of a locally Noetherian scheme is a Mathlib ideal sheaf
  `AlgebraicGeometry.Scheme.IdealSheafData` (quasi-coherent, hence coherent); its zero locus `V(𝔟)` is
  its support `AlgebraicGeometry.Scheme.IdealSheafData.support`. For a coherent ideal `𝔟` and
  `x ∈ X^ℶ`, `v_x(𝔟)` is the least `v_x(f)` over the germs of `𝔟` at `c(x)`, attained on any generating
  set, and `log|𝔟| = −v(𝔟)`; Lean records `|𝔟|(x) = exp(−v_x(𝔟))` as `CentredSeminorm.absIdeal` (1.6),
  with `|𝔟|(x) = 0` where `v_x(𝔟) = ∞`. Fractional ideals and divisors:
  `φ_D = log|𝒪(D)|`, so that for `D = div(z)` locally, `φ_D(x) = v_x(z)`; effective divisors have
  `φ_D ≥ 0`.
- **Slices.** For a closed `Z ⊆ X` and a coherent ideal `𝔞` with `V(𝔞) = Z` (as sets), the slice of
  `T(X, Z)` by `𝔞` is `{v(𝔞) = 1}`. Normalized links carry no preferred normalization: each source's
  is a choice of `𝔞` (`𝔪` in BFJ08, `I_N` in BdFFU, `ϖ` over a discrete valuation ring).
- **Trivially valued fields.** `k` is a field with the trivial absolute value. For a `k`-scheme `X`,
  every point of `X^ℶ` is trivial on `k^×` (1.1), so `X^ℶ` sees `k` only through `X`.
- **Discrete valuation rings.** `R` is a complete discrete valuation ring with fraction field `K`,
  residue field `k`, uniformizer `ϖ` and valuation `v_K` onto `ℤ`; `|a| = exp(−v_K(a))`, so
  `|ϖ| = e⁻¹` and `log |ϖ|⁻¹ = 1` (the normalization of MN (1.9.1) and of BFJ16 §1.1). Witness: on
  `𝒳 = Spec R[x, y]/(xy − ϖ)` the monomial point with `v(x) = v(y) = 1/2` has `|x| = |y| = e^{−1/2}`
  and `|ϖ| = e⁻¹`.
- **Models.** An *`R`-model* of a normal integral separated `K`-scheme `X` of finite type is a normal
  flat separated `R`-scheme `𝒳` of finite type with an isomorphism `𝒳_K ≅ X`; models are ordered by
  the existence of a morphism of models (unique when it exists) (MN (2.2.1)). A *projective model*
  is a projective one, and for `X` smooth projective and `k` of characteristic zero these are the models of
  BFJ16 §2.4.
- **Strict normal crossings.** A strict normal crossings divisor is SchemeAndStackFoundations §4.17's,
  realised in Tau Ceti as `AlgebraicGeometry.Scheme.SNCData` with
  `AlgebraicGeometry.Scheme.SNCData.IsTransverse`, on a Noetherian scheme regular along `D`
  (`AlgebraicGeometry.Scheme.IdealSheafData.IsStrictNormalCrossings`): reduced components `D_i`,
  every nonempty intersection `D_J` regular of codimension `|J|`. Intersections may be disconnected;
  their connected components are irreducible because `D_J` is regular. Multiplicities enter only
  through divisors supported on `D`.
- **Dual complexes.** Points of the realization of a dual complex are written `(η, w)`: `η` a
  generic point of a component of some `D_J`, `w ∈ ℝ_{>0}^{J(η)}` with `Σ w_i = 1`, where `J(η)` is the
  set of components through `η`.
- **Topologies.** `X^ℶ` carries the final topology of the inclusions of the pieces `U^ℶ` over affine
  opens `U`; a normalized link carries the quotient topology. Real-valued functions are continuous
  for the usual topology of `ℝ` and `[0, ∞]`.

## Layer 1: The space of centred seminorms

### 1.1 Seminorms bounded by one

For a commutative ring `A`, let `M₁(A)` be the set of seminorms `p` on `A` with `p ≤ 1`, with the
topology of pointwise convergence (the subspace topology of `[0, 1]^A`). Prove (Th Remarque 1.4 (1)
and Proposition 1.9 (1)–(2) with their proofs; dF Lemma 2.8):

- `M₁(A)` is compact and Hausdorff, and empty exactly when `A = 0`;
- a ring map `φ : A → B` induces the continuous map `M₁(B) → M₁(A)`, `p ↦ p ∘ φ`, functorially;
- every `p ∈ M₁(A)` is non-archimedean, `p(a + b) ≤ max(p(a), p(b))`, and for an algebra `A` over a
  field `k`, `p(λ) = 1` for `λ ∈ k^×`;
- the *support* `{p = 0}` and the *centre* `{p < 1}` are prime ideals, the support inside the centre;
  the support is the ideal `kerIdeal p`, defined for every multiplicative seminorm, and it is prime
  because `p(1) = 1` and `ℝ` has no zero divisors (`kerIdeal.isPrime`); reading `p` as a valuation of
  `A` with values in `ℝ_{≥0}`, the centre is Tau Ceti's `Valuation.centerIdeal`;
- `p` induces an absolute value on the fraction field of `A/{p = 0}`, whose completion is the
  completed residue field `H(p)` of TropicalAndBerkovichArithmetic §0.15;
- for a prime `𝔭`, restriction along `A → A_𝔭` is a homeomorphism from `M₁(A_𝔭)` onto the closed
  subset of the `p` whose centre lies in `𝔭`; such a `p` extends by `p(a/s) = p(a)`, because
  `p(s) = 1` for `s ∉ 𝔭`.

Route. Every commutative ring `A` is a normed ring for the trivial norm (`‖a‖ = 1` for `a ≠ 0`), for
which `M₁(A)` is the spectrum of TropicalAndBerkovichArithmetic §0.1 with the topology of its §0.3 and
every ring map is bounded; compactness and Hausdorffness of the first bullet and the pull-back of the
second are §§0.7–0.9 there, applied to this norm, and are in Tau Ceti as `TauCeti.Spectrum` with
`TauCeti.Spectrum.instCompactSpace`, `TauCeti.Spectrum.instT2Space` and `TauCeti.Spectrum.comap`
(directly: `M₁(A)` is closed in `[0, 1]^A`, the seminorm axioms and `p(1) = 1` being closed
conditions). `M₁(A)` is a carrier of its own only because a bare ring carries no norm; the rest of the
section is new. On the zero ring `p(1) = p(0)` is impossible, and a nonzero ring has a maximal ideal
whose trivial absolute value pulls back to a point. Non-archimedean: expand `(a + b)ⁿ`, bound each
binomial coefficient by `1`, take `n`-th roots. A non-archimedean `p ≤ 1` is a valuation into
`ℝ_{≥0}`, so `Valuation.isPrime_centerIdeal` applies with `R = K = A`. *Needs:* Mathlib
`MulRingSeminorm`, `MulRingSeminorm.ext`; Tau Ceti `Valuation.centerIdeal`,
`Valuation.mem_centerIdeal`, `Valuation.isPrime_centerIdeal`, `TauCeti.Spectrum`,
`TauCeti.Spectrum.instCompactSpace`, `TauCeti.Spectrum.instT2Space`, `TauCeti.Spectrum.comap`;
TropicalAndBerkovichArithmetic §§0.1, 0.3, 0.7–0.9, 0.15.

**Checks.**
- `A = k[u]`: the points with centre `(u)` and support `0` are the `x_r` of the Conventions; the
  point with support `(u)` and centre `(u)` is the trivial point `σ(0)`, with `|u| = 0`.
- `A = ℤ`: the `2`-adic seminorm `|·|₂` lies in `M₁(ℤ)`; the archimedean absolute value does not,
  since `|2|_∞ = 2 > 1`. This is where boundedness by `1` forces non-archimedean points.
- The centre is not the support: for `x_r` on `k[u]` the support is `0` and the centre is `(u)`.

### 1.2 The space of a scheme and its topology

Let `X` be a locally Noetherian scheme. Define `X^ℶ`, the type `CentredSeminorm X`, as the set of pairs
`x = (ζ, p)` of a point `ζ ∈ X`, the centre, and a multiplicative seminorm `p` on `𝒪_{X,ζ}` with `p ≤ 1`
and `{p < 1} = 𝔪_ζ`. For an affine open `U`, restriction along `𝒪(U) → 𝒪_{X,ζ}` is a bijection from
the points with `ζ ∈ U` onto `M₁(𝒪(U))` (1.1, last bullet); call this set `U^ℶ` and give it the
topology of pointwise convergence on `𝒪(U)`, that of `M₁(𝒪(U))`. Give `X^ℶ` the final topology of the
inclusions `U^ℶ → X^ℶ` (the topology of `CentredSeminorm X`). Prove:

- for affine opens `V ⊆ U`, `V^ℶ → U^ℶ` is a homeomorphism onto the closed set `{max_i p(f_i) = 1}`,
  for any `f_i ∈ 𝒪(U)` with `V = ⋃ D(f_i)`; so each `U^ℶ` is a closed subspace of `X^ℶ` with its own
  topology, and for `X` quasi-compact the final topology is that of any finite affine cover;
- `X^ℶ` is compact when `X` is quasi-compact, with no Noetherian hypothesis
  (`CentredSeminorm.compactSpace`; the definition and the pieces make sense for every scheme), and
  Hausdorff for every locally Noetherian `X`, separated or not (`CentredSeminorm.t2Space`, proved in
  1.6);
- for a `k`-scheme `X` locally of finite type over a trivially valued field, `X^ℶ` is the underlying
  set of Thuillier's `k`-analytic space and, for `X` of finite type, the pieces `U^ℶ` form a quasinet
  of affinoid domains, so the topologies agree (Th Proposition et Définition 1.3, Remarque 1.4,
  Proposition 1.6; Fa (2.17), (2.21), (2.26));
- for `X` separated of finite type over `k`, `X^ℶ` is Fantini's set of points of `X^an` with a centre
  (Fa (2.26); dF §2.2), proved in 1.7 below.

Route. On a basic open `D(f)` the extension `p(a/fⁿ) = p(a)` holds where `p(f) = 1`, so the coordinate
functions of `V^ℶ` are continuous on each closed set `{p(f_i) = 1}`, which cover the image. Compactness:
finitely many compact pieces, each the compact `M₁(𝒪(U))` (1.1, which holds for every ring).
Hausdorffness is proved in 1.6 from the continuous functions `|𝔟|`, which need only the pieces and
the topology of this section. The analytic structure is stated in 2.7; no other statement of this
roadmap uses it.
*Needs:* 1.1; Mathlib `AlgebraicGeometry.Scheme`, `AlgebraicGeometry.IsLocallyNoetherian`,
`AlgebraicGeometry.IsAffineOpen`.

**Checks.**
- `X = Spec k[u]`: `X^ℶ = M₁(k[u])` contains the `x_r`, the trivial points of the closed points and of
  the generic point, and no point with `|u| > 1`, since `p ≤ 1`; a definition by absolute values on
  residue fields alone would add those points and is the analytification of 1.7 below, not `X^ℶ`.
- The line with doubled origin `X = U₁ ∪ U₂`: `X^ℶ` is two copies of `M₁(k[u])` glued along the closed
  set `{|u| = 1}`; it is Hausdorff (the ideal of the second origin separates a point centred at the
  first origin from its twin), although the two twins have the same absolute value on `k(u)`.
- The line with infinitely many origins `X = ⋃_{n ∈ ℕ} Uₙ`: the trivial point of the generic point has
  no neighbourhood that is a finite union of pieces `Uₙ^ℶ`, because it lies in the closure of
  `⋃_{n > N} (Uₙ^ℶ ∖ {|u| = 1})` for every `N`; so the pieces are no quasinet and the comparison with a
  `k`-analytic space is stated only for `X` of finite type.

### 1.3 Centre and support

The centre of `x = (ζ, p)` is `ζ`; its support `s(x)`, `CentredSeminorm.support`, is the image of the
prime `kerIdeal p` of `𝒪_{X,ζ}` under `Spec 𝒪_{X,ζ} → X` (Mathlib
`AlgebraicGeometry.Scheme.fromSpecStalk`), a generization of `ζ`. Prove, for `X` locally Noetherian
(Th Propositions 1.6, 1.9 (1), (3), proof of Proposition 1.12; Fa (2.21); dF §2.2; BJ §1.1.3):

- `c : X^ℶ → X` is anticontinuous (the preimage of a closed set is open, of an open set closed), and
  `s : X^ℶ → X` is continuous; `c(x)` lies in the closure of `s(x)`;
- for every pair `ζ ∈ {ξ}‾` there is a point with `s = ξ` and `c = ζ`;
- `σ(ξ)` is the only point with `c = s = ξ`, and the points `σ(ξ)` are exactly the points whose
  seminorm takes only the values `0` and `1`.

Route. On `U^ℶ`, `c ∈ V(f₁, …, f_n)` is the open condition `p(f_i) < 1` for all `i`, and `s ∈ D(f)` is
`p(f) > 0`. For `ζ ≠ ξ`, the local ring of the closure of `ξ` at `ζ` is a Noetherian local domain that
is not a field, dominated by a discrete valuation ring of its fraction field
(IntegralClosureOfIdealsAndReductionsPartII §7.1 (c)); `exp(−ord)` pulled back to `𝒪_{X,ζ}` is the
point. *Needs:* 1.2; IntegralClosureOfIdealsAndReductionsPartII §7.1; Mathlib
`AlgebraicGeometry.Scheme.fromSpecStalk`.

**Checks.**
- On `𝔸¹_k`: `c(x_r) = 0` and `s(x_r) =` the generic point; `c⁻¹(0)` is `{x_r} ∪ {σ(0)}`, open, as
  anticontinuity predicts, and `c⁻¹(𝔾_m) = {|u| = 1}` is closed.
- `σ(ξ)` is fixed by scaling (1.5, below), and on `k[u]` the point `x_r` is not: `x_r² = x_{r²} ≠ x_r`.

### 1.4 Functoriality

A morphism `f : Y → X` of locally Noetherian schemes induces `f^ℶ : Y^ℶ → X^ℶ`,
`(ζ, p) ↦ (f(ζ), p ∘ f^♯_ζ)`, where `f^♯_ζ : 𝒪_{X,f(ζ)} → 𝒪_{Y,ζ}` is local; this is
`CentredSeminorm.map f`, defined for every morphism of schemes. Prove that `f^ℶ` is
continuous and functorial, that `c ∘ f^ℶ = f ∘ c` and `s ∘ f^ℶ = f ∘ s`, that for an open immersion it
is a homeomorphism onto the closed set `c⁻¹(U)`, and that for a closed immersion it is a
homeomorphism onto the closed set `s⁻¹(Y)` (Th Proposition et Définition 1.3, Propositions 1.5 (2),
1.10 (3); Fa (2.22), (2.26)). Route: localness of `f^♯_ζ` gives `{p ∘ f^♯ < 1} = 𝔪_{f(ζ)}`; on affine
pieces `f^ℶ` is the map of 1.1. For a closed immersion `Spec A/I → Spec A`, `M₁(A/I)` is the set of
`p ∈ M₁(A)` vanishing on `I`, closed. *Needs:* 1.1–1.3; Mathlib
`AlgebraicGeometry.Scheme.Hom.stalkMap`, `AlgebraicGeometry.IsClosedImmersion`,
`AlgebraicGeometry.IsOpenImmersion`.

**Checks.**
- The inclusion of the origin `Spec k → 𝔸¹_k` maps the one point of `(Spec k)^ℶ` to `σ(0)`, the only
  point with support the origin.
- `u ↦ u²` on `𝔸¹_k` maps `x_r` to `x_{r²}`: `|u|(x_r ∘ f^♯) = |u²|(x_r) = r²`.

### 1.5 The scaling action

Prove: for `x = (ζ, p) ∈ X^ℶ` and `t > 0`, `p^t` is again a seminorm with `p^t ≤ 1` and `{p^t < 1} = 𝔪_ζ`;
`(t, x) ↦ x^t` is a continuous action of `ℝ_{>0}` on `X^ℶ`; it preserves `c` and `s`, commutes with
every `f^ℶ`, fixes exactly the points `σ(ξ)`, and is free on the complement of the fixed points
(Fa (3.1)–(3.5); BJ §§1.1.4–1.1.5). Route: `p^t` satisfies the triangle inequality because `p` is
non-archimedean (1.1); continuity is coordinatewise on each `U^ℶ` (`(s, t) ↦ s^t` is continuous
where `t > 0`), glued by 1.2: the map `⊔_U U^ℶ → X^ℶ` is a quotient map, its product with the locally
compact Hausdorff `ℝ_{>0}` is again one, so a map on `ℝ_{>0} × X^ℶ` continuous on every
`ℝ_{>0} × U^ℶ` is continuous (the pieces need not be locally finite, as on the line with infinitely
many origins of 1.2); if `p^t = p` with `t ≠ 1` then `p` takes only the values `0` and `1`, and 1.3
applies. *Needs:* 1.1–1.4; Mathlib `Real.rpow`, `Real.continuousAt_rpow_of_pos`,
`Topology.IsQuotientMap.continuous_lift_prod_right`.

**Checks.**
- `x_r^t = x_{r^t}` on `𝔸¹_k` (Conventions), and `(x_r^s)^t = x_r^{st}`.
- For `t > 1` the archimedean `|·|_∞^t` on `ℤ` violates the triangle inequality
  (`|1 + 1|^2 = 4 > 2`); the non-archimedean property of 1.1 is what makes `p^t` a seminorm for all `t`.
- ArakelovGeometryAndAbelianHeightsPartII §7.6 (1) (the power homeomorphism for curves of genus at least
  one and their squares) is, over a trivially valued field, the action restricted to those
  analytifications (`X^ℶ = X^an` for proper `X`, 1.7 below). Over a nontrivially valued field it maps
  the analytification over `|·|` to the one over `|·|^a`, and is no self-map: for `K = ℚ₂` and `a = 2`,
  `|2|` passes from `1/2` to `1/4`.

### 1.6 Values of ideals

For a coherent ideal `𝔟` of `X` and `x ∈ X^ℶ`, `v_x(𝔟) ∈ [0, ∞]` is the least value on the germs of `𝔟`
at `c(x)`. Define `CentredSeminorm.absIdeal 𝔟 x = |𝔟|(x) = exp(−v_x(𝔟)) ∈ [0, 1]` as the largest value
of `p` on the germs at `c(x)` of the sections of `𝔟` over the affine opens containing `c(x)`. Prove,
with `Z = V(𝔟)` (BJ §1.1.3, (1.1), (1.2); JM §1.2, (1.1), Lemma 4.1; Fa Example (3.14)):

- the minimum is attained on any generating set of the germ, and `v_x(0) = ∞`, `v_x(𝒪_X) = 0`;
- `v_x(𝔟) > 0` exactly when `c(x) ∈ Z`, and `v_x(𝔟) = ∞` exactly when `s(x) ∈ Z`;
- `v_x(𝔟𝔟′) = v_x(𝔟) + v_x(𝔟′)` and `v_x(𝔟 + 𝔟′) = min(v_x(𝔟), v_x(𝔟′))`;
- `x ↦ v_x(𝔟)` is continuous into `[0, ∞]`, and `v_{x^t}(𝔟) = t·v_x(𝔟)`;
- the functions `v(𝔟)` separate the points of `X^ℶ`; hence `X^ℶ` is Hausdorff (the clause of 1.2,
  `CentredSeminorm.t2Space`), and for `X` Noetherian its topology is the coarsest making all `v(𝔟)`
  continuous.

Route. On `U^ℶ`, `|𝔟| = max_i |g_i|` for generators `g_i` of `𝔟(U)`, by the ultrametric inequality.
Separation of `x ≠ y`: if `c(x) ≠ c(y)`, exchange them so that `c(x) ∉ {c(y)}‾`; then the ideal of
`{c(y)}‾` has positive value at `y` and value `0` at `x`; if `c(x) = c(y) = ζ` and `|f|(x) < |f|(y)` for
a germ `f`, the coherent extension of the germ `(f) + 𝔪_ζ^N` (the ideal of a scheme-theoretic closure
from an affine neighbourhood) separates them for `N` large, since `v(𝔪_ζ) > 0` at both points. For `X`
Noetherian `X^ℶ` is compact (1.2), so a continuous separating family generates its topology. *Needs:*
1.2–1.5; Mathlib `AlgebraicGeometry.Scheme.IdealSheafData`, `Topology.IsInducing`.

**Checks.**
- `𝔟 = (u)` on `𝔸¹_k`: `v_{x_r}(𝔟) = −log r ∈ (0, ∞)`, `v_{σ(0)}(𝔟) = ∞`, `v_{σ(η)}(𝔟) = 0`.
- `𝔟 = (u², uw)` on `𝔸²_k` at the monomial point `v(u) = 1, v(w) = 2`: `v(𝔟) = min(2, 3) = 2`, attained
  at `u²`, and `v(𝔟·(u)) = 3 = 2 + 1`.
- JM's `Val_X` for `X` integral and separated is `s⁻¹(generic point)` with the subspace topology, and
  their two topologies (JM Lemma 4.1) are both the restriction of the topology of `X^ℶ`.

### 1.7 Schemes over a trivially valued field

Let `X` be a `k`-scheme locally of finite type. Forgetting the centre gives `i_X : X^ℶ → X^an`,
`x ↦ (s(x), the absolute value induced by x on κ(s(x)))`, into the analytification of
TropicalAndBerkovichArithmetic §0.22 over `k` with the trivial absolute value. Prove (Th Proposition
1.10 (1)–(3); dF §2.2):

- `i_X` is continuous and compatible with morphisms, and maps each `U^ℶ` homeomorphically onto the
  affinoid domain `U^an ∩ {|f_j| ≤ 1}`, for generators `f_j` of the `k`-algebra `𝒪(U)`;
- *valuative description:* `i_X` is injective exactly when `X` is separated over `k`; it is bijective
  when `X` is proper over `k`, and, for `X` of finite type over `k`, only then (*as corrected here:* Th
  Proposition 1.10 (2) asserts the converse for every locally algebraic `X`, which an infinite disjoint
  union of points refutes, see the Checks); for `X` separated its image is the set of `x ∈ X^an` for
  which `Spec H(x) → X` extends to `Spec H(x)°`;
- for `X` proper, `i_X` is a homeomorphism `X^ℶ ≅ X^an`; this is the space `X^an` of BJ §1.1, the
  analytification for the trivial absolute value of `k`.

Route. A point of `X^an` with support `ξ` is a valuation ring `H(x)° ∩ κ(ξ)` of `κ(ξ)` containing `k`;
centres on `X` are lifts of `Spec` of that ring, unique by the valuative criterion of separatedness and
existing by that of universal closedness. If `X` is not separated, that criterion gives a valuation ring
`V`, of any height, and two lifts to `X` of one morphism from the spectrum of its fraction field, with
image `ξ`, whose closed points go to distinct specializations `ζ₁ ≠ ζ₂` of `ξ`, neither equal to `ξ`.
The subring of `κ(ξ)` generated by the local rings of `{ξ}‾` at `ζ₁` and `ζ₂` lies in `V`; localized at
its intersection with the maximal ideal of `V`, it is a Noetherian local domain (a localization of a
finitely generated `k`-algebra) that is not a field, and a discrete valuation ring dominating it
(IntegralClosureOfIdealsAndReductionsPartII §7.1 (c)) gives two points of `X^ℶ` with centres `ζ₁` and
`ζ₂`, support `ξ` and the same image under `i_X`. Conversely, let `X` be of finite type and not proper.
If it is not separated, `i_X` is not injective, as just shown. If it is separated, a dense Nagata
compactification `j : X → X̄` over `k` (EtaleCohomologyFoundations §G.2) has a point `ζ ∈ X̄ ∖ X`, which
lies in the closure of one of the finitely many generic points `ξ` of `X`; the point `y` of `X̄^ℶ` with
`s(y) = ξ` and `c(y) = ζ` (1.3) has `i_{X̄}(y)` in the open subset `X^an` of `X̄^an`, and were it the
image of `i_X(x)`, compatibility with `j` and injectivity of `i_{X̄}` would give `j^ℶ(x) = y`, a point
centred in `X`; so `i_X` is not onto. Finiteness of type is used for the finitely many generic points
and for the compactification. For `X` proper, a continuous bijection from the compact `X^ℶ` (1.2) onto
the Hausdorff `X^an` is a homeomorphism. *Needs:* 1.1–1.6; TropicalAndBerkovichArithmetic §§0.15,
0.19, 0.22; IntegralClosureOfIdealsAndReductionsPartII §7.1; EtaleCohomologyFoundations §G.2; Mathlib
`AlgebraicGeometry.IsSeparated.eq_valuativeCriterion`,
`AlgebraicGeometry.UniversallyClosed.eq_valuativeCriterion`,
`AlgebraicGeometry.IsProper.eq_valuativeCriterion`.

**Checks.**
- `X = 𝔸¹_k`: `i_X` is injective with image the closed disc `{|u| ≤ 1}`; the points of `𝔸^{1,an}` with
  `|u| > 1` (for instance `|f| = e^{deg f}`) have no centre, so `i_X` is not onto, as `𝔸¹` is not proper.
- `X = ℙ¹_k`: every point of `ℙ^{1,an}` has a centre; the point `|f| = e^{deg f}` on `k[u]` is centred at
  `∞`.
- The line with doubled origin: `i_X` identifies the two twins of 1.2, so it is not injective.
- `X = ⊔_{n ∈ ℕ} Spec k`, locally of finite type and separated over `k` but not quasi-compact: every
  local ring and residue field is `k`; a seminorm on `k` bounded by `1` is trivial (`p(λ)p(λ⁻¹) = 1` with
  both factors at most `1`), and so is an absolute value on `κ(ξ) = k` extending the trivial one of `k`.
  So `X^ℶ` and `X^an` both have one point per copy and `i_X` is a bijection, indeed a homeomorphism of
  discrete spaces, although `X` is not proper. A criterion "bijective exactly when proper" for every `X`
  locally of finite type is false.

### Examples

The affine line `𝔸¹_k` with its points `x_r`, trivial points and their scaling; the projective line,
where every point has a centre; the line with doubled origin, Hausdorff but not separated; the space
`M₁(ℤ)` of non-archimedean seminorms of `ℤ`, with the `ℓ`-adic points `|·|_ℓ^t` and their limits
`σ((ℓ))`.

### Dependencies

Mathlib `MulRingSeminorm`, `AlgebraicGeometry.Scheme.IdealSheafData`, the valuative criteria; Tau Ceti
`Valuation.centerIdeal`, `TauCeti.Spectrum`; TropicalAndBerkovichArithmetic §§0.1, 0.3, 0.7–0.9,
0.15, 0.19, 0.22; IntegralClosureOfIdealsAndReductionsPartII §7.1; EtaleCohomologyFoundations §G.2.

## Layer 2: Tubes, punctured tubes and normalized links

Throughout, `X` is a locally Noetherian scheme and `Z ⊆ X` a closed subset; `I_Z` denotes any coherent
ideal with `V(I_Z) = Z`.

### 2.1 Tubes and punctured tubes

The *tube* of `Z` is `c⁻¹(Z)` and the *punctured tube* is `T(X, Z) = c⁻¹(Z) ∖ s⁻¹(Z)`, the points with
centre in `Z` and support outside `Z` (`puncturedTube Z`). Prove (Th Proposition 1.5, Définition et
Proposition 1.7, Remarque 1.8, proof of Proposition et Définition 1.3; Fa (2.21)–(2.23), (2.26); BBT
§2.4.2):

- `c⁻¹(Z)` and `T(X, Z)` are open in `X^ℶ` and stable under scaling, and both depend only on an open
  neighbourhood of `Z`: for `U ⊇ Z` open, `T(U, Z) = T(X, Z)` inside `U^ℶ ⊆ X^ℶ`;
- on an affine open `U` with `I_Z(U) = (f₁, …, f_r)`, `T(X, Z) ∩ U^ℶ` is the set where every
  `|f_i| < 1` and some `|f_i| > 0`; `T(X, Z)` is empty when `Z = ∅` and when `Z = X` as sets;
- *the tube sees only the completion:* for a Noetherian ring `A`, an ideal `I` and the `I`-adic
  completion `Â`, restriction along `A → Â` is a homeomorphism from the tube of `V(IÂ)` in
  `(Spec Â)^ℶ` onto the tube of `V(I)` in `(Spec A)^ℶ`, compatible with centres, supports, scaling and
  values of ideals; it restricts to `T(Spec Â, V(IÂ)) ≅ T(Spec A, V(I))`.

Route. Openness: anticontinuity of `c` and continuity of `s` (1.3). Completion: a point `p` with
`max_i p(f_i) = q < 1` satisfies `p ≤ qⁿ` on `Iⁿ`, so it is `I`-adically uniformly continuous and extends
uniquely to `Â`, multiplicatively; on the open sets `{max_i p(f_i) < q}` the extension is a uniform limit
of continuous coordinates, so the inverse is continuous. For `X` locally of finite type over a
trivially valued `k` and `𝔛` the completion of `X` along `Z`, the tube is Thuillier's `𝔛^ℶ` and
`T(X, Z)` his generic fibre `𝔛_η` (Th Proposition 1.5 (1), Définition et Proposition 1.7), and Fantini's
punctured space `𝔛*` (Fa (2.21)–(2.26)); for a Noetherian adic ring `A` with ideal of definition `I`,
the tube of `V(I)` in `(Spec A)^ℶ` is the space `(Spf A)^ℶ` of continuous seminorms bounded by one.
*Needs:* 1.1–1.6; Mathlib `AdicCompletion`.

**Checks.**
- `X = 𝔸¹_k`, `Z = {0}`: `T(X, Z) = {x_r : 0 < r < 1}`, an open interval, and the tube adds `σ(0)`.
- `X = 𝔸²_k`, `Z = {0}`: `T(X, Z)` contains the monomial points `v(u) = a`, `v(w) = b` for all
  `a, b > 0`, and the point with support the line `w = 0` and `v(u) = 1`, `v(w) = ∞`; it does not contain
  `σ(0)`, whose support is `Z`.
- For `A = k[u]` and `I = (u)`, `Â = k[[u]]`, and the point `x_r` extends to `k[[u]]` as
  `|Σ aᵢuⁱ| = r^{min{i : aᵢ ≠ 0}}`, its unique `u`-adically continuous extension; `σ(0)` extends as the
  seminorm vanishing on `u·k[[u]]`, while the trivial point of the generic point of `𝔸¹`, which has
  `|u| = 1`, lies outside the tube and has no continuous extension.

### 2.2 Invariance under modifications outside the centre

Let `f : X′ → X` be proper and an isomorphism over `X ∖ Z`. Prove that `f^ℶ` restricts to a homeomorphism
`T(X′, f⁻¹(Z)) → T(X, Z)` (`exists_homeomorph_puncturedTube_of_isProper`) commuting with scaling, with
`v_{x′}(𝔟·𝒪_{X′}) = v_{f^ℶ(x′)}(𝔟)` for every coherent ideal `𝔟` of `X`; in particular `T(X, Z)` is
unchanged by blowing up a closed subscheme
supported in `Z` (Th Proposition 1.11; BBT Proposition 4.5.1; Fa (2.27), (3.5)). Prove also the
*valuative description* of the points used here: a point of `X^ℶ` is the same as a point `ξ` of `X`, a
real valuation of `κ(ξ)` with valuation ring `V`, and a morphism `Spec V → X` extending the canonical
morphism `Spec κ(ξ) → X` (for `X` Noetherian, a valuative point in the sense of
AdicCoefficientsAndComparisonsPartII §1.3, whose pointed schemes are quasi-compact and
quasi-separated), the centre being the image of the closed point.

Route. Bijectivity: for `x ∈ T(X, Z)`, `s(x)` lies in `X ∖ Z` and lifts uniquely to `X′`; the valuative
criteria of separatedness and universal closedness (Mathlib) lift `Spec V → X` uniquely to `X′`, and the
lift has centre in `f⁻¹(Z)`. Homeomorphism: `(f^ℶ)⁻¹(U^ℶ) = (f⁻¹U)^ℶ` is compact for `U` affine (1.2), so
`f^ℶ` is closed over each `U^ℶ`, hence closed; `T(X′, f⁻¹Z)` is the full preimage of `T(X, Z)`.
*Needs:* 1.2–1.6, 2.1; Mathlib `AlgebraicGeometry.IsSeparated.eq_valuativeCriterion`,
`AlgebraicGeometry.UniversallyClosed.eq_valuativeCriterion`; Tau Ceti
`AlgebraicGeometry.Scheme.IdealSheafData.blowup`; AdicCoefficientsAndComparisonsPartII §1.3.

**Checks.**
- The blow-up `X′ → 𝔸²_k` of the origin, `Z = {0}`: the monomial point `v(u) = 1, v(w) = √2` of
  `T(𝔸², 0)` corresponds to the point of `X′` centred at the origin of the chart `(u, w/u)` with values
  `1` and `√2 − 1`.
- Properness is needed: the open immersion `𝔸² ∖ {(1, 0)} → 𝔸²`, an isomorphism over
  `𝔸² ∖ {w = 0}`, misses the points of `T(𝔸², {w = 0})` centred at `(1, 0)`.
- The morphism must extend `Spec κ(ξ) → X`, not only send the generic point to `ξ`: on `𝔸¹_k` with `ξ`
  the generic point, `V = k[u]_{(u)}` and `|u| = r`, the morphism `Spec V → 𝔸¹` given by `u ↦ u²` yields
  the seminorm with `|u| = r²`, which the canonical morphism with the valuation `|u| = r²` also yields,
  so the weaker condition counts the point `x_{r²}` twice.

### 2.3 Normalized links and their slices

Two points lie in one orbit of the scaling action (`SameOrbit`) when they have the same centre and
`|f|(y) = |f|(x)^t` for one `t > 0` and every germ `f` of a section. Define the *normalized link*
`NL(X, Z) = T(X, Z)/ℝ_{>0}`, the quotient `NormalizedLink X Z` of `T(X, Z)` by this relation, with the
quotient topology, and for a coherent ideal `𝔞` with `V(𝔞) = Z` the *slice*
`S_𝔞 = {x ∈ X^ℶ : v_x(𝔞) = 1}` (`slice 𝔞`, the points with `|𝔞|(x) = e⁻¹`). Prove (Fa (3.4), (3.6),
Remark (3.10), Lemma (3.11), Example (3.14), (3.15); dF Definition 2.4, Lemma 2.6):

- the quotient map is open; `S_𝔞` is a closed subset of `X^ℶ` contained in `T(X, Z)`, and
  `x ↦ x^{1/v_x(𝔞)}` is a continuous retraction of `T(X, Z)` onto `S_𝔞` constant on orbits, so `S_𝔞`
  maps homeomorphically onto `NL(X, Z)` (`exists_homeomorph_slice`);
- `NL(X, Z)` is Hausdorff (`NormalizedLink.t2Space`), and compact when `X` is Noetherian
  (`NormalizedLink.compactSpace`);
- a function on `T(X, Z)` constant on orbits descends; for a coherent ideal `𝔟`,
  the ratio `v(𝔟)/v(𝔞)` is a continuous function `NL(X, Z) → [0, ∞]`, finite when `V(𝔟) ⊆ Z`;
- *partial slices:* for a global function `t` vanishing on `Z` and `0 < r < 1`, the open saturated set
  `{x ∈ T(X, Z) : s(x) ∉ V(t)}` retracts onto `{|t| = r}` and its image in `NL(X, Z)` is homeomorphic to
  `{x ∈ c⁻¹(Z) : |t|(x) = r}`; when `V(t) = Z` this is all of `NL(X, Z)`;
- the centre induces an anticontinuous specialization `NL(X, Z) → Z` whose image is
  `Z ∩ (X ∖ Z)‾`; it is onto when `Z` is nowhere dense;
- `NL(X, Z)` is functorial for morphisms `f` with `f⁻¹(Z′) = Z` and invariant under the modifications
  of 2.2; for `X` separated of finite type over a trivially valued `k` it is Fantini's normalized space
  `T_𝔛` of the completion `𝔛` of `X` along `Z` (Fa (3.6), (3.14)).

Route. Scaling acts by homeomorphisms (1.5), so saturations of open sets are open. `v(𝔞)` is continuous
with values in `(0, ∞)` on `T(X, Z)` (1.6); the retraction and the inverse of `S_𝔞 → NL(X, Z)` come
from it and from the joint continuity of the action (1.5). Compactness: `S_𝔞` is closed in the
compact `X^ℶ` (1.2). The image of the specialization is computed by 1.3. *Needs:* 1.2–1.6, 2.1, 2.2.

**Checks.**
- `NL(𝔸¹_k, 0)` is one point, the orbit of the `x_r`; the slice by `(u)` is `{x_{1/e}}` and the slice by
  `(u²)` is `{x_{e^{−1/2}}}`.
- `NL(𝔸²_k, 0)`: the slice by `𝔪 = (u, w)` contains the monomial points with `min(a, b) = 1`, and the
  slice by `(u, w²)` those with `min(a, 2b) = 1`. The two slices are different sets: `(2, 1)` lies in the
  first, has value `min(2, 2) = 2` on `(u, w²)`, and the homeomorphism rescales it to `(1, 1/2)`, which
  lies in the second and has value `1/2` on `𝔪`. Over `ℂ` this is the valuative tree (Fa (3.13)).
- `Z` not nowhere dense: for `X = Spec k[u, w]/(uw)` and `Z = V(u)`, the image of the specialization is
  the origin alone, the only point of `Z` in the closure of `X ∖ Z = {u ≠ 0}`.
- `Z = X`: `T(X, X) = ∅` and `NL(X, X) = ∅`, compact.

### 2.4 Models over a complete discrete valuation ring

For a locally Noetherian flat `R`-scheme `𝒳` define its *generic fibre* `𝒳̂_η` as the slice of
`T(𝒳, 𝒳_k)` by `(ϖ)`, the points with `|ϖ| = e⁻¹`, and the *reduction map* `red_𝒳` as the centre map
on it. Let `X` be a normal integral separated `K`-scheme of finite type and `𝒳` an `R`-model of `X`.
Prove (MN (1.9.1), (2.2.1), (2.2.2); BFJ16 §§1.1, 2.1, 2.3; Fa (4.6)–(4.8), (4.11)):

- `𝒳̂_η` is closed in `𝒳^ℶ`, compact for `𝒳` quasi-compact, homeomorphic to `NL(𝒳, 𝒳_k)`, and `red_𝒳` is
  anticontinuous with image `𝒳_k` (flatness makes `𝒳_K` dense);
- the map `𝒳̂_η → X^an`, `x ↦ (s(x), the absolute value induced on κ(s(x)))`, into the analytification
  of TropicalAndBerkovichArithmetic §0.22 over `K`, is a continuous injection whose image is the set of
  `x` for which `Spec H(x) → X` extends to `Spec H(x)° → 𝒳`, a compact analytic domain of `X^an`; it is
  a homeomorphism onto `X^an` when `𝒳` is proper over `R`, and `𝒳̂_η = ∅` when `𝒳_k = ∅`;
- for `𝒳` proper, `red_𝒳` is the centre map `c_𝒳` of BFJ16 §2.3, and the points of `𝒳̂_η` with support
  the generic point are the real valuations of `K(X)` extending `v_K` with a centre on `𝒳`;
- a morphism of models `𝒳′ → 𝒳` maps `𝒳̂′_η` into `𝒳̂_η` compatibly with the maps to `X^an`, onto when it
  is proper.

Route. The induced absolute value is `|·|_K` on `K`, since units of `R` have value `1` and `|ϖ| = e⁻¹`.
Injectivity and the image: the valuative description of 2.2 with the valuative criteria for the
separated `𝒳 → Spec R`; properness gives every lift, and a continuous bijection from the compact
`𝒳̂_η` onto the Hausdorff `X^an` is a homeomorphism. The analytic domain: the points of the image
centred in an affine open `Spec B` of `𝒳` form the affinoid domain `{|b_j| ≤ 1}` of the analytification
of `Spec B_K`, for generators `b_j` of the `R`-algebra `B`, and finitely many affine opens cover `𝒳`;
the image is the generic fibre of the formal completion of `𝒳` along `𝒳_k`, a compact analytic domain
(MN (2.2.2)). *Needs:* 1.2–1.6, 2.1–2.3; TropicalAndBerkovichArithmetic §§0.15, 0.19, 0.21, 0.22;
Mathlib `IsDiscreteValuationRing`, `AlgebraicGeometry.IsProper.eq_valuativeCriterion`.

**Checks.**
- `𝒳 = Spec R[x]`: `𝒳̂_η` is the closed unit disc `{|x| ≤ 1}` of `𝔸^{1,an}_K`; its point with
  `|Σ aᵢxⁱ| = max |aᵢ|` is the point `x_E` of the special fibre `E` (3.1, below), and `red_𝒳` sends it
  to the generic point of `𝔸¹_k`.
- `𝒳 = Spec R[x, y]/(xy − ϖ)`: `𝒳̂_η` is the closed annulus `e⁻¹ ≤ |x| ≤ 1`; its points with
  `e⁻¹ < |x| < 1` reduce to the node, matching the edge length
  `v_K(ϖ) = 1` of the node `uv = ϖ` in TropicalAndBerkovichArithmetic, Conventions.
- `X = 𝔸¹_K` with the model `X` itself (empty special fibre): `𝒳̂_η = ∅`, not `X^an`.
- Equal characteristic (Fa (4.8), (4.11)): for `R = k[[t]]` and `0 < r < 1`, the partial slice of 2.3
  at `|t| = r` is the generic fibre for the absolute value `|t| = r`, homeomorphic by scaling to the one
  for `|t| = e⁻¹`.
- The adic form of the second bullet over a nontrivially valued rank-one field is
  AdicSpacesPartIII §R2.8 (*good-reduction-locus*).

### 2.5 Links at infinity and at closed points

Prove (Th proof of Théorème 4.10; BBT §3.3.2; dF Lemmas 2.5, 2.6, Proposition 2.9, Proposition 3.1;
BFJ08 §1.3, Definition 1.3, Remark 1.4):

- *link at infinity:* for `X` proper over a trivially valued field `k` and `U = X ∖ Z`, `i_X` (1.7) maps
  `T(X, Z)` homeomorphically onto `U^an ∖ i_U(U^ℶ)`, which depends only on `U`;
- *closed points:* for a closed point `ζ` of `X` with local ring `(𝒪, 𝔪)`, `NL(X, {ζ})` is homeomorphic to
  the space of semivaluations `ν : 𝒪 → [0, ∞]` with `ν(𝔪) = 1`, with pointwise convergence, and to the
  same space for the completion `𝒪̂`; for an algebra over a field these semivaluations are trivial on
  the field.

Route. At infinity: `x ∈ X^ℶ` has `s(x) ∈ U` exactly when `i_X(x) ∈ U^an`, and `c(x) ∈ U` exactly when
`x ∈ U^ℶ`, compatibly with `i_U` (1.4, 1.7). Closed points: the slice by `𝔪` (2.3) and the completion
statement of 2.1; a semivaluation with `ν(𝔪) = 1` is nonnegative with centre `𝔪` and with `ν(𝔪)` finite.
dF's standing hypotheses (an algebraically closed base field, `X` integral of positive dimension) and
BFJ08's (a smooth closed point in characteristic zero) are not used. *Needs:* 1.7, 2.1–2.3.

**Checks.**
- `X = ℙ¹_k`, `Z = {∞}`: `T(X, Z)` is the set of absolute values `|f| = e^{t·deg f}` on `k[u]`,
  `t > 0` (support the generic point, centre `∞`, `|u| = e^t > 1`); it is `𝔸^{1,an} ∖ {|u| ≤ 1}`, an open
  half-line, and `NL(ℙ¹, ∞)` is a point. The sign matters: `e^{−t·deg}` is not bounded by `1` on
  `𝒪_{ℙ¹,∞}`, since `|1/u| = e^t > 1`.
- BFJ08's `V̂` is the tube `c⁻¹({0})`, which adds to `T(X, {0})` the single point `σ(0)` infinite on
  `𝔪`; their `V` is the slice by `𝔪`.

### 2.6 The map from the Zariski–Riemann space

Let `X` be an integral separated scheme of finite type over an algebraically closed field `k`, of
dimension `d > 0`, with function field `K`, and `x` a closed point with local ring `(𝒪, 𝔪)`. Let
`RZ(X, x)` be the set of valuation rings of `K` containing `k` that dominate `𝒪`, with the Zariski
topology; it is the subset of rings centred at `x` of AdicCoefficientsAndComparisonsPartII §1.7's
`Val_K(X)′`. For `ν ∈ RZ(X, x)` of height `r`, let `ν₁` be the height-one coarsening and `j` the least
index for which the `j`-th coarsening is centred at `x` (LocalFieldsRamificationPartII §§5.1–5.2);
define `π(ν) ∈ NL(X, x)` as the class of `ν₁` when `j = 1`. Otherwise the image of the `j`-th
coarsening in the residue field of the `(j − 1)`-th is the valuation ring of a height-one valuation
`ν̄_{j−1}`, and the `j`-th coarsening is the composite of the `(j − 1)`-th with `ν̄_{j−1}`
(LocalFieldsRamificationPartII §5.1); `ν̄_{j−1}` is the height-one coarsening of the valuation of
height `r − j + 1` that `ν` induces on that residue field, and equals it only when `j = r`. Define
`π(ν)` as the class of the semivaluation of `𝒪` given by `ν̄_{j−1}` on residue classes, infinite exactly
on the elements of `𝒪` in the maximal ideal of the `(j − 1)`-th coarsening (dF §2.3). Prove (dF
Proposition 2.12, Lemma 2.13, §5.1, Proposition 5.1):

- `π` is continuous and surjective, and sends a height-one valuation ring to the class of its valuation;
- for `d = 2` and `𝒪` normal, `π` induces a homeomorphism from the largest Hausdorff quotient `H` of
  `RZ(X, x)` (Mathlib `T2Quotient`) onto `NL(X, x)`: two valuation rings have the same image under `π`
  exactly when no continuous map from `RZ(X, x)` to a Hausdorff space separates them.

Route. Surjectivity by extending a semivaluation with support `𝔮` to a composite of a valuation
dominating `𝒪_𝔮` with the induced valuation of `𝒪/𝔮` (Mathlib `LocalSubring.exists_le_valuationSubring`);
continuity on sub-basic sets `{a < v(f)/v(𝔪) < b}` through the centres on normalized blow-ups of
`𝔪^N + (f)` (dF's argument). The second bullet: `RZ(X, x)` is the fibre over the closed point `x` of the
centre map `Val_K(X)′ → X`, which is continuous for the Zariski topology (dF §2.1), on the quasi-compact
`Val_K(X)′` (AdicCoefficientsAndComparisonsPartII §1.7); so `H` is compact, and a continuous bijection
from it onto the Hausdorff `NL(X, x)` (2.3) is a homeomorphism. For injectivity let `π(ν) = π(ν′)`. If
the support of this class is `0`, then `j = 1` for both, their height-one coarsenings are the valuation
ring `R_v` of the class, and both lie in the closure `{R : R ⊆ R_v}` of `R_v` in `RZ(X, x)`, so no
continuous map to a Hausdorff space separates them. Otherwise the support `𝔮` is neither `0` nor `𝔪`, so
it has height one; heights of valuations dominating `𝒪` are at most `2` (LocalUniformization §0.3), so `ν`
and `ν′` have height two with `j = 2`, and their height-one coarsenings dominate `𝒪_𝔮`, a normal
Noetherian local domain of dimension one, hence a discrete valuation ring (Mathlib
`IsDiscreteValuationRing.TFAE`) and equal to both. The induced height-one valuations of `κ(𝔮)` agree on
`𝒪/𝔮` up to scaling, so they have the same ring, and `ν = ν′` (LocalFieldsRamificationPartII §5.1). The
graphs, cores and dual graphs of dF §§4, 5.2–5.3 are not used. *Needs:* 2.3, 2.5;
AdicCoefficientsAndComparisonsPartII §1.7; LocalFieldsRamificationPartII §§5.1–5.2;
LocalUniformization §0.3; Mathlib `ValuationSubring`,
`LocalSubring.exists_le_valuationSubring`, `AlgebraicGeometry.Scheme.Hom.normalization`, `T2Quotient`,
`IsDiscreteValuationRing.TFAE`; Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.blowup`.

**Checks.**
- `X = 𝔸²_k`, the height-two valuation `ν` with `ν(u) = (1, 0)`, `ν(w) = (0, 1)` lexicographically
  (first `u`-adic, then `w`-adic on `k(w)`): its coarsening `ν₁ = ord_u` is centred at the generic point
  of `u = 0`, not at `x`, so `j = 2` and `π(ν)` is the semivaluation `ord_w` on `𝒪/(u)`, infinite on `u`,
  with value `1` on `𝔪`.
- A height-one `ν` dominating `𝒪`, for instance the monomial valuation with values `(1, √2)`, has
  `j = 1` and `π(ν)` its own class.
- `X = 𝔸³_k` with coordinates `u, w, z`, and `ν` of height three, the composite of `ord_u`, then on
  `k(w, z)` the order `ord_E` at the origin of the `(w, z)`-plane, then on `k(w/z)` the order at
  `w/z = 0`: the first coarsening is centred at the generic point of `u = 0` and the second at `x`, so
  `j = 2 < 3 = r`. The valuation induced on `k(w, z)` has height two and is not real-valued; `ν̄₁` is
  its coarsening `ord_E`, and `π(ν)` is `f ↦ ord_E(f(0, w, z))`, infinite on `u`, with value `1` on `w`,
  `z` and `𝔪`. The last step `ord_{w/z = 0}`, on the residue field of the second coarsening, would give
  instead the semivaluation infinite on all of `𝔪`, the trivial point `σ(x)`, outside `T(X, {x})`.
- Fibres of `π` over a surface point: on `𝔸²_k` at the origin, the lexicographic `ν` of the first Check
  is the only ring over its image, since `𝒪_{(u)}` is the only ring with that coarsening. Over the class
  of `ord_E`, `E` the exceptional curve of the blow-up of the origin, lie the ring of `ord_E` and its
  composites with the places of `k(E) = k(w/u)` at the points of `E`, one for each point; all have
  `j = 1`, all lie in the closure of the ring of `ord_E`, and `H` identifies them.
- Normality is needed: for `char k ≠ 2` and `X = Spec k[u, w, z]/(z² − u²(u + 1))` at the origin, a
  surface with a double line `u = z = 0`, `t = z/u` is integral over `𝒪` (`t² = u + 1`), and the two
  branches give two discrete valuation rings over `𝒪_{(u, z)}` with `t ≡ 1` and `t ≡ −1`. Their composites
  with `ord_w` on `k(w)` have the same image under `π` (support `(u, z)`, value `ord_w` on `𝒪/(u, z)`), but
  lie in the open sets `{R : 1/(t + 1) ∈ R}` and `{R : 1/(t − 1) ∈ R}` respectively, which are disjoint
  in `RZ(X, x)`: a ring in both contains `1/(t² − 1) = 1/u`, while `u ∈ 𝔪`. They also cover `RZ(X, x)`:
  every `R` in it contains `t`, which is integral over `𝒪`, and `(t − 1)(t + 1) = u ∈ 𝔪_R`, so one of
  `t − 1`, `t + 1` lies in `𝔪_R` and the other, differing from it by the unit `2`, is a unit of `R`. So
  both sets are open and closed, the map from `RZ(X, x)` to the discrete two-point space recording which
  one contains `R` is continuous, and it separates the two rings.

### 2.7 Analytic structure over a trivially valued field and special formal schemes

Let `k` be a field with the trivial absolute value. `k`-analytic spaces and their morphisms are those of
TropicalAndBerkovichArithmetic §0.21 over `k`, which allows the trivially valued field, with the completed
residue fields `H(x)` of its §0.15. A *special formal `k`-scheme* (Fa (2.1)–(2.3), (2.5)) is a separated
Noetherian formal scheme `𝔜` over `k` (a `TauCeti.FormalScheme` with `TauCeti.FormalScheme.IsNoetherian`),
locally the formal spectrum of a Noetherian adic `k`-algebra `A` with `A/J` of finite type over `k` for an
ideal of definition `J`; the completion `𝔛` of a separated `k`-scheme `X` of finite type along a closed
subset `Z` is one. For `𝔜 = Spf A`, `𝔜^ℶ` is the set of seminorms on `A` bounded by one and continuous
for the `J`-adic topology, that is the tube of `V(J)` in `(Spec A)^ℶ` (2.1, Route), and these glue to
`𝔜^ℶ` (Fa (2.17)); the *specialization* `sp : 𝔜^ℶ → 𝔜` sends a point to the open prime on which it is
less than one (Fa (2.21)); the *punctured space* is `𝔜* = 𝔜^ℶ ∖ 𝔜₀^ℶ`, with `𝔜₀` the reduced closed
subscheme defined by the largest ideal of definition (Fa (2.23)), and the *normalized space* is
`T_𝔜 = 𝔜*/ℝ_{>0}` with the quotient topology (Fa (3.6)). `𝔜` is *admissible* when `𝒪_𝔜 → sp_*𝒪_{𝔜*}` is
injective (Fa (2.28)). Each statement below refines the topological statement of the section it names,
which stays the general one. Prove, for `X` a `k`-scheme of finite type, `Z ⊆ X` closed and `𝔛` the
completion of `X` along `Z` (Th Proposition et Définition 1.3, Remarque 1.4, Propositions 1.5, 1.6,
Définition et Proposition 1.7, Remarque 1.8, Propositions 1.10 (1)–(3), 1.11; Fa (2.17), (2.21)–(2.23),
(2.26)–(2.28), (3.1)–(3.6), Lemma (3.11), (3.14), (3.15), (4.6)–(4.8), (4.11), Propositions (4.21),
(5.7), proof of (6.4); BBT §2.4.2, Proposition 4.5.1):

- *the space* (1.2, 1.3): `X^ℶ` is the underlying space of a `k`-analytic space in which each piece
  `U^ℶ = M(𝒪(U))`, `U` affine, is an affinoid domain, and the support map `s = ρ_X : X^ℶ → X` is a
  morphism of `k`-locally ringed spaces;
- *morphisms* (1.4): for a morphism `f : Y → X` of `k`-schemes of finite type, `f^ℶ` is a morphism of
  `k`-analytic spaces; for a closed subscheme `Y ⊆ X` it is a closed immersion with image `s⁻¹(Y)`;
- *comparison* (1.7): the map `i_X : X^ℶ → X^an` of 1.7 is a morphism of `k`-analytic spaces and maps
  each `U^ℶ`, `U` affine, isomorphically onto the affinoid domain `U^an ∩ {|f_j| ≤ 1}` of 1.7; it is an
  isomorphism onto an analytic domain of `X^an` exactly when `X` is separated, and onto `X^an` exactly
  when `X` is proper;
- *tubes* (2.1): the tube `c⁻¹(Z)` is the `k`-analytic space `𝔛^ℶ`, and `T(X, Z)`, an open subspace, is
  Thuillier's generic fibre `𝔛_η`, equal to Fantini's `𝔛*`: a `k`-analytic space that depends only on `𝔛`
  and is functorial for adic morphisms of special formal `k`-schemes;
- *invariance* (2.2): for `f : X′ → X` proper and an isomorphism over `X ∖ Z`, the homeomorphism
  `T(X′, f⁻¹(Z)) → T(X, Z)` of 2.2 is an isomorphism of `k`-analytic spaces;
- *special formal schemes* (1.5, 2.3): for every special formal `k`-scheme `𝔜`, `ℝ_{>0}` acts on `𝔜*` by
  `|f|(x^t) = |f|(x)^t`, by homeomorphisms, freely, and equivariantly for adic morphisms; the quotient
  map `𝔜* → T_𝔜` is open, and `T_𝔜` is Hausdorff and compact; `sp` induces an anticontinuous map
  `T_𝔜 → 𝔜`, onto when `𝔜` is admissible; for `X` separated, `𝔛* = T(X, Z)` and `T_𝔛 = NL(X, Z)`;
- *equal characteristic* (2.4): let `𝔜_t` be a special formal `k[[t]]`-scheme (Fa (2.2), with `R = k[[t]]`),
  `𝔜` the same formal scheme over `k`, and `0 < r < 1`. The set `{|t| = r}` of `𝔜^ℶ`, the fibre over `r`
  of `𝔜^ℶ → Spf(k[[t]])^ℶ ≅ [0, 1)`, is a `k((t))`-analytic space for the absolute value with `|t| = r`,
  isomorphic to the Berkovich space `𝔜_t^ℶ` of `𝔜_t` over `k((t))`, and it maps homeomorphically onto the
  open subset of `T_𝔜` where `t` does not vanish; when `𝔜_t` is of finite type over `k[[t]]`, `t` vanishes
  nowhere on `T_𝔜`, so `T_𝔜` is homeomorphic to `𝔜_t^ℶ`.

Route. A `k`-algebra of finite type with the trivial norm is a strict `k`-affinoid algebra, since over a
trivially valued field the Tate algebra of radius one is the polynomial ring
(TropicalAndBerkovichArithmetic §0.17); the pieces `U^ℶ` and the affinoid domains of 1.2's first bullet
glue to Thuillier's space (Th Proposition et Définition 1.3), and `ρ_X` is glued from the maps
`𝒪(U) → 𝒪(U^ℶ)` (Th Proposition 1.6). On affine pieces `f^ℶ` is the map of spectra of a bounded map
(§0.21), and `M(A/I) → M(A)` is a closed immersion of affinoid spaces (Th Proposition 1.5 (2)).
Comparison: `i_X` is the morphism defined by `ρ_X`; on `𝔸^n_k` it maps `M(k[T_1, …, T_n])` isomorphically
onto the polydisc `{|T_i| ≤ 1}`, and a presentation of `𝒪(U)` cuts both sides by the same ideal; the
image of `i_X` is an analytic domain onto which `i_X` is an isomorphism exactly when it is injective, and
1.7 says when it is injective and when it is onto (Th Proposition 1.10 (1), (2) and their proofs). The tube
is the increasing union of the affinoid domains `{max_i |f_i| ≤ r}`, `r < 1`, which by the completion
statement of 2.1 are those of `𝔛^ℶ` (Th Proposition 1.5 (1)); removing the closed subspace `Z^ℶ = s⁻¹(Z)`
gives `𝔛_η` (Th Définition et Proposition 1.7, Remarque 1.8). Invariance: `f^ℶ` is a bijective morphism
on the punctured tubes (2.2), and the preimage of each affinoid domain is a compact analytic domain
mapped isomorphically (Th Proposition 1.11; BBT Proposition 4.5.1; Fa (2.27)). Special formal schemes: as
in 1.5 and 2.3 on each `Spf A`, the slice `{max_i |f_i| = r}` for generators `f_i` of `J` being closed in
the compact `M₁(A)` and contained in `(Spf A)*`, so `T_𝔜` is a finite union of compact images (Fa Lemma
(3.11), Proposition (5.7), proof of (6.4)); surjectivity of the specialization for admissible `𝔜` is Fa
Proposition (4.21). Equal characteristic: on affine `𝔜_t`, both sides are increasing unions of affinoid
domains cut out by `|Y_i| ≤ 1 − ε` (and `ε ≤ |t| ≤ 1 − ε`), whose affinoid algebras correspond by completed
scalar extension along `k{εt⁻¹, (1 − ε)⁻¹t} → H(r)` (TropicalAndBerkovichArithmetic §§0.17, 0.18; Fa Lemma
(4.7)); the scaling action is transitive on `Spf(k[[t]])* ≅ (0, 1)` (Fa (4.8)). *Needs:* 1.2–1.5, 1.7,
2.1–2.4;
TropicalAndBerkovichArithmetic §§0.15, 0.17–0.22; Tau Ceti `TauCeti.FormalScheme`,
`TauCeti.FormalScheme.IsNoetherian`; Mathlib `AdicCompletion`.

**Checks.**
- `𝔜 = Spf k[[u]]`: `𝔜^ℶ ≅ [0, 1)` through `|u|`, the point `|u| = 0` being `𝔜₀^ℶ`; `𝔜* ≅ (0, 1)` is one free
  orbit, `T_𝔜` is a point, `sp` maps it onto the one point of `𝔜`, and `𝔜` is admissible, a nonzero
  `f ∈ k[[u]]` having `|f| = r^{ord f} ≠ 0` at the point `|u| = r` (Fa (2.24)). This is the completion
  Check of 2.1.
- A formal scheme of finite type over `k` has `𝔜₀ = 𝔜` and `𝔜* = ∅` (Fa (2.24)): `T(X, X) = ∅` in 2.1.
- `𝔜_t = Spf k[[t, u]]`, not of finite type over `k[[t]]`: `T_𝔜 = NL(𝔸²_k, 0)` (2.1, 2.3), and `t`
  vanishes at one point of it, the class of `f ↦ ord_u f(0, u)`, with support `(t)`. The class of the
  monomial point with `v(t) = a`, `v(u) = b` goes to the Gauss point of radius `r^{b/a}` of the open unit
  disc `{|u| < 1}` over `k((t))`, which is `𝔜_t^ℶ`.

### Examples

The punctured tube of the origin of `𝔸¹` (an open interval) and of `𝔸²` (whose normalized link over
`ℂ` is the valuative tree); the disc and annulus of 2.4 as generic fibres of `Spec R[x]` and
`Spec R[x, y]/(xy − ϖ)`; the link at infinity of `𝔸¹ ⊆ ℙ¹`, a point; the lexicographic valuation of
2.6 and its image; the surface with a double line, where `π` identifies two separated rings; the
special formal scheme `Spf k[[t, u]]` over `k[[t]]` and its open disc.

### Dependencies

Layer 1; TropicalAndBerkovichArithmetic §§0.15, 0.17–0.22; AdicCoefficientsAndComparisonsPartII §§1.3,
1.7; LocalFieldsRamificationPartII §§5.1–5.2; LocalUniformization §0.3; Mathlib `AdicCompletion`,
`IsDiscreteValuationRing`, `IsDiscreteValuationRing.TFAE`, `ValuationSubring`, `T2Quotient`, the
valuative criteria, `AlgebraicGeometry.Scheme.Hom.normalization`; Tau Ceti
`AlgebraicGeometry.Scheme.IdealSheafData.blowup`, `TauCeti.FormalScheme`,
`TauCeti.FormalScheme.IsNoetherian`.

## Layer 3: Divisorial points, functions of ideals and integral closure

### 3.1 Divisorial points

The sources use three notions; each is defined here and they are compared.

- *Divisorial points of a scheme* (JM §1.3, Remark 3.9; BdFFU §2.1; BFJ08 §1.4, there with `Y` normal).
  For `X` locally Noetherian, `x ∈ X^ℶ` is divisorial when `s(x)` is the generic point of an irreducible
  component `X_α` and `v_x = c·ord_E` for some real `c > 0` and some prime divisor `E` on an integral
  scheme `Y` with a proper birational morphism `Y → (X_α)_red`, `Y` being normal at the generic point
  `ξ_E` of `E`, so that `𝒪_{Y,ξ_E}` is a discrete valuation ring. Normality is asked only at `ξ_E`: when
  the normalization of `X_α` is not finite, no normal `Y` need exist (Checks). The trivial points are
  not divisorial.
- *The set `X^div`* of BJ §§1.1.1, 1.1.3, for `X` proper over a field: the trivial points of the
  irreducible components together with the points `t·ord_E`, `t ∈ ℚ_{>0}`, `E` a prime divisor on a
  normal projective variety birational to a component.
- *Divisorial points of models* (MN (2.4.1), (2.4.10); BFJ16 §2.4). For an `R`-model `𝒳` and an
  irreducible component `E` of `𝒳_k` with generic point `ξ_E` and multiplicity `N_E = ord_E(ϖ)`, `x_E` is
  the unique point of `𝒳̂_η` with `red_𝒳(x_E) = ξ_E`; `v_{x_E} = ord_E/N_E`.

Prove: `𝒪_{𝒳,ξ_E}` is a discrete valuation ring and `x_E` is unique; `x_E` is a divisorial point of `𝒳`
(take `Y = 𝒳`, `c = 1/N_E`); when `X_α` is Nagata (for instance quasi-excellent), `Y` may be taken
normal, which is the definition of the sources; for `X` proper over a field, `X^div` consists of the
trivial points of the components and the divisorial points of `X` with `c ∈ ℚ_{>0}`; and if `X` is
integral and of finite type over a field and `x` is divisorial with centre `ζ`, the valuation ring of
`v_x` is divisorial with respect to `𝒪_{X,ζ}` in the sense of IntegralClosureOfIdealsAndReductionsPartII
§12.7. Route. `ξ_E` has codimension one in the normal `𝒳`; a seminorm `p ≤ 1` on a discrete valuation
ring with centre its maximal ideal has support `0` or the maximal ideal; in the first case it is
`e^{−λ·ord}` for one `λ ∈ (0, ∞)`, in the second the trivial point (`1` on units, `0` on the maximal
ideal). As `ϖ` lies in the maximal ideal of `𝒪_{𝒳,ξ_E}`, `|ϖ| = e⁻¹` excludes the trivial point and
fixes `λ = 1/N_E`. Normal `Y`: `Y` is of finite type over the Nagata `X_α`, hence Nagata, so its
normalization is finite (SchemeAndStackFoundations
§§0.20, 0.21), hence proper and birational over `(X_α)_red`, with local ring `𝒪_{Y,ξ_E}` at the one point
over `ξ_E`, since normalization commutes with localization. For `X^div`: Chow's lemma
(SchemeAndStackFoundations §4.12) and normalization replace a proper `Y` by a normal projective one, on
which the centre of `ord_E` is a prime divisor by the dimension formula
(IntegralClosureOfIdealsAndReductionsPartII §8.1). The residue field of `ord_E` has transcendence degree
`dim X − 1` over the base field and `κ(ζ)` has `dim X − dim 𝒪_{X,ζ}`, which gives the comparison with
§12.7. *Needs:* 1.6, 2.4; IntegralClosureOfIdealsAndReductionsPartII §§8.1, 12.7;
SchemeAndStackFoundations §§0.20, 0.21, 4.12; Mathlib `IsDiscreteValuationRing`; Tau Ceti
`TauCeti.AlgebraicGeometry.IsNormalScheme`,
`TauCeti.AlgebraicGeometry.isFinite_fromNormalization_of_isJapanese`.

**Checks.**
- On `𝔸²_k`, the order of vanishing at the origin is `ord_E` for the exceptional curve of the blow-up:
  divisorial, with residue field `k(w/u)` of transcendence degree `1 = 2 − 1`.
- The monomial point with values `(1, √2)` is not divisorial (value group `ℤ + ℤ√2`), nor is the arc
  valuation `f ↦ ord_s f(s, γ(s))` with `γ` transcendental (residue field `k`, degree `0 ≠ 1`).
- On `𝒳 = Spec R[x, y]/(xy − ϖ)` blown up at the node, the exceptional component `E` has `N_E = 2` and
  `x_E` is the monomial point with `v(x) = v(y) = 1/2`, the midpoint of the annulus' skeleton; a
  normalization `v_{x_E} = ord_E` would give `v(ϖ) = 2`, not a point of `𝒳̂_η`.
- The trivial point of a component lies in `X^div` but is not divisorial in the first sense; in
  dimension zero `X^div = X^an` while there are no divisorial points.
- Normality only at `ξ_E`: let `A` be a one-dimensional Noetherian local domain whose normalization `Ā`
  is not finite over `A` (for instance `A₀[f]`, for the non-Japanese discrete valuation ring `A₀` of
  SchemeAndStackFoundations §0.22 and `f` as there), `F` its fraction field, `π ≠ 0` in its maximal ideal,
  `Y = Spec A[t]` and `η` the closed point `V(πt − 1)`. Then `A[t]/(πt − 1) = A[1/π] = F` and
  `𝒪_{Y,η} = F[t]_{(t − 1/π)}` is a discrete valuation ring, so `exp(−ord_η)` is divisorial (take `Y`
  itself and `E = {η}`); it is the point `Mon(η, 1)` of 5.2 below for `D = {η}`. A definition asking
  for a normal `Y` excludes it: a normal integral `Y′` proper and birational over `Y` would have as
  global sections a finite `A[t]`-algebra integrally closed in `F(t)`, that is `Ā[t]`, which is not
  finite.

### 3.2 Functions of ideals and of vertical fractional ideals

Prove (BJ §2.1, (2.1); BFJ16 §1.1, (2.1); Fa Remark (3.10)):

- for a coherent ideal `𝔟` of a locally Noetherian `X`, `log|𝔟| : X^ℶ → [−∞, 0]` is continuous and
  homogeneous, `log|𝔟|(x^t) = t·log|𝔟|(x)`, with `log|𝔟𝔟′| = log|𝔟| + log|𝔟′|` and
  `log|𝔟 + 𝔟′| = max(log|𝔟|, log|𝔟′|)`; it is finite on all of `T(X, Z)` when `V(𝔟) ⊆ Z`, and it
  descends to `NL(X, Z)` only through a slice or as a ratio (2.3);
- for an `R`-model `𝒳`, a coherent ideal is *vertical* when its zero locus lies in `𝒳_k`, and a
  coherent fractional ideal `𝔞` is vertical when `ϖ^m𝔞` is a vertical ideal for some `m ≥ 0`;
  `log|𝔞| = log|ϖ^m𝔞| + m` is a continuous real-valued function on `𝒳̂_η`, given at `x` by the maximum
  of `log|f|(x)` over the germs of `𝔞` at `red_𝒳(x)`;
- the *vertical blow-up* of a vertical ideal `𝔞` of an integral model `𝒳` is the normalization
  `𝒳′` (Mathlib `AlgebraicGeometry.Scheme.Hom.normalization` along the generic point) of the blow-up of
  `𝒳` along `𝔞` (Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.blowup`); it is a model of `X`, finite
  over the blow-up, `𝔞·𝒪_{𝒳′} = 𝒪_{𝒳′}(D)` for a vertical Cartier divisor `D`, and `log|𝔞| = φ_D` on
  `𝒳̂_η = 𝒳̂′_η` (2.4, the morphism `𝒳′ → 𝒳` being proper).

Route. Continuity and the laws: 1.6. Finiteness on `𝒳̂_η`: the support of a point of `𝒳̂_η` lies in
`𝒳_K`, outside `V(ϖ^m𝔞)`. The pulled-back ideal is effective Cartier on the blow-up
(`AlgebraicGeometry.Scheme.IdealSheafData.isEffectiveCartier_comap_blowupToBase`), the blow-up is an
isomorphism over `𝒳_K` where `𝔞 = 𝒪`, and the normalization is finite because `R` is excellent
(SchemeAndStackFoundations §0.21). Only this composite is used; no further theory of normalized
blow-ups is needed. *Needs:* 1.6, 2.2, 2.4; Mathlib `AlgebraicGeometry.Scheme.Hom.normalization`; Tau
Ceti `AlgebraicGeometry.Scheme.IdealSheafData.blowup`,
`AlgebraicGeometry.Scheme.IdealSheafData.isEffectiveCartier_comap_blowupToBase`,
`AlgebraicGeometry.Scheme.IdealSheafData.isProper_blowupToBase`; SchemeAndStackFoundations §0.21.

**Checks.**
- `𝔞 = (x, ϖ)` on `Spec R[x]`: `log|𝔞| = max(log|x|, −1)` on the closed disc, equal to `−1` on
  `|x| ≤ e⁻¹` and to `log|x|` outside; the blow-up of the point `(x, ϖ)` adds a component `E` with
  `N_E = 1`, and `log|𝔞|(x_E) = −1`.
- `ϖ⁻¹𝒪` is a vertical fractional ideal with `log|ϖ⁻¹𝒪| = 1`, the function `φ_{𝒳_k}` of the special
  fibre (BFJ16 §2.5); with the opposite normalization `log|ϖ| = 1` effective divisors would get negative
  functions.

### 3.3 Integral closure on the punctured tube

Let `X` be locally Noetherian, `Z ⊆ X` closed and nowhere dense, and `I`, `J` coherent ideals with
`V(I) ⊆ Z`. Prove: `J(U)` lies in the integral closure `idealIntegralClosure (I(U))` of `I(U)`, the
ideal spanned by the elements integral over `I(U)` (`IsIntegralOverIdeal`, HS Definition 1.1.1), for
every affine open `U` exactly when `v_x(J) ≥ v_x(I)` for every `x ∈ T(X, Z)`
(`le_idealIntegralClosure_iff_forall_mem_puncturedTube`); consequently, if also `V(J) ⊆ Z`, then `I` and
`J` have the
same integral closure on every affine open exactly when `log|I| = log|J|` on `T(X, Z)`. Moreover, if `Z`
is quasi-compact (for instance `X` Noetherian), it suffices to test the finitely many points of `T(X, Z)`
given, up to scaling, by the Rees valuations of the `I(U)` for `U` in a finite affine cover of a
neighbourhood of `Z`. This is the form on the punctured tube of the valuative criterion (HS Theorem
6.8.3, Definition 10.1.1), which IntegralClosureOfIdealsAndReductionsPartII §§7.3, 12.1 state for rings;
no normality, integrality or separatedness of `X` is needed.

Route. (⇒) A point `x` with support `𝔮` and centre in `U` gives a valuation of `Frac(𝒪(U)/𝔮)`,
nonnegative on `𝒪(U)/𝔮`; persistence (IntegralClosureOfIdealsAndReductionsPartII §5.1) and §7.4 give
`v_x(J) ≥ v_x(Ī) = v_x(I)`. (⇐) Use §7.3 (c): for a minimal prime `P` of `𝒪(U)` and a Noetherian
valuation ring `V` between `𝒪(U)/P` and `κ(P)`, if the centre of `V` lies in `V(I)` its valuation,
rescaled, is a point of `T(X, Z)`, because `P ∉ Z` (as `Z` is nowhere dense), so `JV ⊆ IV`; otherwise
`IV = V`; and `κ(P)` itself has `IV = V` because `P ∉ V(I)`. Rees valuations: §12.1 (a) at `n = 1`, with
§12.2 (a) for existence, as `I(U)` lies in no minimal prime; finitely many affine opens cover the
quasi-compact `Z`, every point of `T(X, Z)` is centred in one of them, and `I = 𝒪` off their union, so
the inclusion on the members of the cover gives it on every affine open by localization (§5.2). *Needs:*
1.6, 2.1; IntegralClosureOfIdealsAndReductionsPartII §§5.1, 5.2, 7.3, 7.4, 12.1, 12.2.

**Checks.**
- `X = 𝔸²_k`, `Z = {0}`, `I = (u², w²)`: `J = (uw)` satisfies
  `v(uw) = v(u) + v(w) ≥ 2 min(v(u), v(w)) = v(I)` everywhere, and `uw ∈ Ī`; `J = (u)` fails at the
  monomial point `(1, 1)`, `1 < 2`, and `u ∉ Ī`.
- The nowhere-density of `Z` is needed: on `X = Spec k[u, w]/(uw)` with `Z = V(u)`, `I = (u)` and
  `J = (w)`, every point of `T(X, Z)` has support the line `w = 0`, where `v(w) = ∞ ≥ v(u)`; but
  modulo the minimal prime `(u)` the image of `w` is not in the closure of `0`, so `w ∉ Ī`.
- `Z = ∅` forces `I = 𝒪_X`, and both sides hold for every `J`; `I = 0` with `V(I) ⊆ Z` nowhere dense
  forces `X = ∅`.
- Quasi-compactness of `Z` is needed for a finite test: on `X = ⊔_{n ∈ ℕ} 𝔸²_k` with `Z` the set of the
  origins and `I` its ideal, a finite set `F ⊆ T(X, Z)` has no point centred on some plane `m`; the ideal
  `J` equal to `𝒪` on that plane and to `I` on the others has `v(J) = v(I)` on `F`, while on the plane
  `m` the unit `1` is not in `Ī = 𝔪`.

### Examples

Divisorial points of `𝔸²` (blow-ups of the origin) and non-divisorial ones (irrational monomial, arc
valuations); `x_E` for the exceptional component of the blown-up node; `log|(x, ϖ)|` on the disc;
`(u², w²)` and `(u, w)²`, which have the same integral closure and the same function on
`T(𝔸², 0)`.

### Dependencies

Layers 1–2; IntegralClosureOfIdealsAndReductionsPartII §§5.1, 5.2, 7.3, 7.4, 8.1, 12.1, 12.2, 12.7;
SchemeAndStackFoundations §§0.20, 0.21, 4.12; Mathlib `AlgebraicGeometry.Scheme.Hom.normalization`,
`IsDiscreteValuationRing`; Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.blowup`,
`TauCeti.AlgebraicGeometry.IsNormalScheme`,
`TauCeti.AlgebraicGeometry.isFinite_fromNormalization_of_isJapanese`.

## Layer 4: Piecewise linear functions and model functions

### 4.1 Functions of ideals cosupported in the centre

Let `X` be Noetherian, `Z ⊆ X` closed, `𝔞` coherent with `V(𝔞) = Z`, and `S_𝔞` the compact slice of 2.3.
Let `PL_Z(X)` be the `ℚ`-span of the restrictions to `S_𝔞` of the functions `log|𝔟|`, `𝔟` coherent with
`V(𝔟) ⊆ Z`. Prove: these functions are real-valued and continuous; `PL_Z(X)` is stable under finite
maxima and minima, contains the rational constants and separates points; hence it is dense in
`C(S_𝔞, ℝ)` for uniform convergence (`exists_approx_log_absIdeal`; BFJ08 Proposition 1.15 and its proof,
for `X` smooth at a closed
point `0` of a variety over an algebraically closed field of characteristic zero, `Z = {0}`, `𝔞 = 𝔪`).
Route. `max(log|𝔟| − log|𝔠|, log|𝔟′| − log|𝔠′|) = log|𝔟𝔠′ + 𝔟′𝔠| − log|𝔠𝔠′|`, and `n·log|𝔟| = log|𝔟ⁿ|` clears
rational coefficients; `log|𝔞| = −1` on `S_𝔞`; separation by `𝔟 + 𝔞^N` as in 1.6. The closure of a
`ℚ`-vector sublattice containing `ℚ` and separating points is an `ℝ`-vector sublattice that separates
points strongly, and Mathlib's lattice Stone–Weierstrass theorem applies to it. *Needs:* 1.6, 2.3;
Mathlib `ContinuousMap.sublattice_closure_eq_top`, `Set.SeparatesPointsStrongly`.

**Checks.**
- `X = 𝔸¹_k`, `Z = {0}`: `S_{(u)}` is one point and `PL_Z = ℚ`, dense in `C(point, ℝ) = ℝ`.
- `X = 𝔸²_k`, `𝔞 = 𝔪`: `log|(u)|` restricted to the monomial points `min(a, b) = 1` is `−a`, and
  `max(log|(u)|, log|(w)|) = log|𝔪| = −1` there.
- Without `V(𝔟) ⊆ Z`, `log|𝔟|` can be `−∞` on `S_𝔞`: `𝔟 = (w)` at the point with support the line `w = 0`.

### 4.2 Flag ideals and piecewise linear functions over a trivially valued field

Let `X` be a Noetherian scheme. A *flag ideal* (`FlagIdeal X`) is a family `(𝔞_λ)_{λ ∈ ℤ}` of coherent
ideals, decreasing in `λ`, with `𝔞_λ = 𝒪_X` for `λ ≪ 0` and `𝔞_λ = 0` for `λ ≫ 0`; for `X` over a field
`k` it is the weight decomposition `Σ_λ 𝔞_λ ϖ^{−λ}` of a `𝔾_m`-invariant coherent fractional ideal of
`X × 𝔸¹` trivial on `X × 𝔾_m` (BJ (2.2)), where in this section `ϖ` is the coordinate of
`𝔸¹ = Spec k[ϖ]`, as in BJ, and not the uniformizer of the Conventions. Define
`φ_𝔞 = max_λ (log|𝔞_λ| + λ)` on `X^ℶ`, the terms with `|𝔞_λ| = 0` omitted (`FlagIdeal.eval`, the
logarithm of `max_λ |𝔞_λ|(x)·e^λ > 0`), products `(𝔞𝔞′)_λ = Σ_{μ+ν=λ} 𝔞_μ𝔞′_ν` and sums
`(𝔞 + 𝔞′)_λ = 𝔞_λ + 𝔞′_λ`, and `PL(X)` as the `ℚ`-span of the `φ_𝔞`. Prove (BJ §2.1, (2.3)–(2.6),
Definition 2.1, Theorem 2.2, Lemma 2.3, Example 2.5; (1.3)):

- `φ_𝔞` is continuous and real-valued, `φ_{𝔞𝔞′} = φ_𝔞 + φ_{𝔞′}` and `φ_{𝔞+𝔞′} = max(φ_𝔞, φ_{𝔞′})`;
- `PL(X)` is stable under finite maxima and minima and under `(t·φ)(x) = t·φ(x^{1/t})` for `t ∈ ℚ_{>0}`,
  and contains the rational constants;
- `PL(X)` separates points and is dense in `C(X^ℶ, ℝ)` (`FlagIdeal.exists_approx_eval`, with the
  continuity of the first bullet); for `X` proper over a trivially valued field
  this is BJ Theorem 2.2 on `X^an` (1.7), whose hypotheses `k` algebraically closed and `X` projective
  are not used.

Route. The product formula: `log|Σ_{μ+ν=λ} 𝔞_μ𝔞′_ν| = max_{μ+ν=λ}(log|𝔞_μ| + log|𝔞′_ν|)` by 1.6.
Separation: for a coherent ideal `𝔟` and `m ≥ 1`, the flag ideal `𝔞_λ = 𝒪` (`λ ≤ −m`), `𝔟`
(`−m < λ ≤ 0`), `0` (`λ > 0`) has `φ = max(log|𝔟|, −m)`, and 1.6 separates; density as in 4.1. *Needs:*
1.5, 1.6, 4.1; Mathlib `ContinuousMap.sublattice_closure_eq_top`.

**Checks.**
- `𝔞 = 𝔟 + (ϖ)` (BJ Example 2.5): `φ_𝔞 = max(log|𝔟|, −1)`; on `𝔸¹` with `𝔟 = (u)`,
  `φ_𝔞(x_r) = max(log r, −1)`.
- The constant `1` is `φ_𝔞` for `𝔞_λ = 𝒪` (`λ ≤ 1`), `0` (`λ > 1`); a family that is never `0` would give
  `φ = +∞`, which is why `𝔞_λ = 0` for `λ ≫ 0` is required.
- Scaling: for `φ = max(log|𝔟|, −1)`, `t·φ = max(log|𝔟|, −t)` (BJ (2.6)), with `t = 2` giving
  `max(log|𝔟|, −2)`.

### 4.3 Model functions over a complete discrete valuation ring

Let `X` be a normal integral proper `K`-scheme, so that `X^an = 𝒳̂_η` for every proper model `𝒳` (2.4).
`Div₀(𝒳)` is the group of vertical Cartier divisors of a proper model and `φ_D = log|𝒪_𝒳(D)|`;
`𝒟(X)` (respectively `𝒟(X)_ℤ`) is the set of functions `φ_D` for vertical `ℚ`-divisors (integral
divisors) on proper models (BFJ16 §2.5, Definition 2.1). Prove (BFJ16 Proposition 2.2, Corollaries 2.3,
2.5, Lemma 1.4 (i)):

- proper models exist and are directed, and `φ_D` is unchanged by pull-back along morphisms of models; for a
  normal model, `D` is determined by the values `φ_D(x_E)` at the components `E` of `𝒳_k`
  (`φ_D(x_E) = ord_E(D)/N_E`), and `D` is effective exactly when `φ_D ≥ 0`;
- `𝒟(X)` is a `ℚ`-vector space stable under maxima, containing `ℚ`, separating points, and dense in
  `C(X^an, ℝ)`; the residue characteristic is arbitrary;
- for `X` projective and a projective model `𝒳`, the group generated by the `log|𝔞|`, `𝔞` vertical
  fractional ideals of `𝒳`, is `𝒟(X)_ℤ`;
- the evaluation `ev : X^an → lim_𝒳 Div₀(𝒳)^*_ℝ`, `⟨ev(x), D⟩ = φ_D(x)`, over the proper models, is a
  homeomorphism onto its image (described in 5.6 below);
- the `ϖ`-adic completion of a projective model is an admissible formal model of `X^an`, and `φ_D` is the
  model function of TropicalAndBerkovichArithmetic §6.1 of the completed divisor; so `𝒟(X)` lies in
  that class, whose density over every complete nontrivially valued rank-one field is that roadmap's
  §6.4.

Route. Existence: a Nagata compactification `X ⊆ 𝒳̄` of `X → Spec R` (EtaleCohomologyFoundations §G.2),
the scheme-theoretic closure of `X` in it (flat over `R`, with generic fibre `X` because `X` is proper
over `K`) and its normalization (finite, `R` being excellent) give a proper model; for `X` projective the
normalized closure of `X` in `ℙⁿ_R` gives a projective one. Directedness: the normalization of the
closure of `X` in `𝒳 ×_R 𝒳′` (finite, `R` being excellent). Maxima:
`max(φ_D, φ_{D′}) = log|𝒪(D) + 𝒪(D′)| = φ_{D″}` on the vertical blow-up of `𝒪(D) + 𝒪(D′)` (3.2).
Separation: if the centres differ, let `ζ` be one of them whose closure does not contain the other
and `𝔍` the ideal of that closure, a vertical ideal as `ζ ∈ 𝒳_k`; then `log|𝔍| < 0` at the point
centred at `ζ` and `log|𝔍| = 0` at the other, as in 1.6. Otherwise use
`log|𝔟 + (ϖ^m)| = max(log|f|, −m)` for an extension `𝔟` of a separating germ. Generation for
projective models: a model dominating `𝒳` is dominated by a vertical blow-up `π` of `𝒳`
(SchemeAndStackFoundations §4.12, *modification_domination*, with `𝒳_K` as the open of the admissible
blow-up), which carries a `π`-ample vertical divisor `A`; then
`D = (D + mA) − mA` with both terms `π`-globally generated by vertical ideals `π_*𝒪(D + mA)`, `π_*𝒪(mA)`.
Density: 4.1's lattice argument. Evaluation: a continuous injection of the compact `X^an` into a
Hausdorff space. *Needs:* 2.4, 3.1, 3.2, 4.1; SchemeAndStackFoundations §§0.21, 4.12;
EtaleCohomologyFoundations §G.2; TropicalAndBerkovichArithmetic §§6.1, 6.4 (comparison only); Mathlib
`ContinuousMap.sublattice_closure_eq_top`, `AlgebraicGeometry.Scheme.Hom.normalization`.

**Checks.**
- `φ_{𝒳_k} = 1`, since `𝒪(𝒳_k) = ϖ⁻¹𝒪` and `log|ϖ⁻¹| = 1`. On the blown-up node of 3.1, with special
  fibre `E₁ + E₂ + 2E` (a computation at `ξ_E`, valid on any model, since 3.2 defines `φ_D` there): at
  `x_E`, `φ_E = 1/N_E = 1/2` and `φ_{E₁} = φ_{E₂} = 0` (their local equations are
  units at `ξ_E`), so `φ_{𝒳_k}(x_E) = 0 + 0 + 2·(1/2) = 1`, as it must; the divisor of `x` is `E₁ + E`,
  with value `1/2 = v_{x_E}(x)`.
- Maxima need new models: on `𝒳 = ℙ¹_R` the only vertical divisors are the multiples of the irreducible
  `𝒳_k`, so the functions determined on `𝒳` are the constants; for the ideal `(x, ϖ)` of the point `x = 0`
  of `𝒳_k`, `log|(x, ϖ)|` is `max(log|x|, −1)` on the disc `|x| ≤ 1` and `0` elsewhere, and it is `φ_{−E}` on
  the blow-up at that point, with value `−1` at `x_E` and `0` at the Gauss point.

### 4.4 Density of divisorial points

Prove:

- (complete discrete valuation ring, any residue characteristic) for `X` a normal integral separated
  `K`-scheme of finite type, the divisorial points `x_E` of its `R`-models are dense in `X^an` (MN
  Proposition 2.4.12; BFJ16 Corollary 2.4 for `X` smooth projective in residue characteristic zero);
- (trivially valued field) for `X` proper over a field, `X^div` (3.1) is dense in `X^an`, and equal to
  it in dimension zero (BJ Theorem 2.14).

Route. Over `R`: for `X` proper, a continuous function vanishing on all `x_E` is uniformly within `ε` of
some `φ_D` (4.3), so `ε𝒳_k ± D` is effective and `|φ_D| ≤ ε`; Urysohn then gives density in the compact
Hausdorff `X^an`. For `X` separated, a Nagata compactification (EtaleCohomologyFoundations §G.2),
normalized, gives `X ⊆ X̄` normal proper with `X^an` open in `X̄^an`; a divisorial point `x_E` of a model
`𝒳̄` of `X̄` is the divisorial point of the model `𝒳̄ ∖ (X̄ ∖ X)‾` of `X`, whose closure misses `ξ_E` for
dimension reasons (MN, proof of Proposition 2.4.12). Over a field:
ArakelovGeometryAndAbelianHeightsPartII §2.4 gives density of the points `exp(−t·ord_E)`, `t > 0` real,
for positive-dimensional integral quasi-projective `S`, and the density of the birational points in
`S^an`; for `X` proper, apply it to the members of a finite affine cover of each irreducible component,
whose analytifications cover that component's, use continuity of scaling (1.5) to pass to rational `t`,
and take the union over the closed subsets `X_α^an` (BJ, proof of Lemma 2.15); a zero-dimensional
component contributes its trivial point. These points lie in `X^div`. A nontrivial discrete divisorial
valuation of `k(X_α)` over the base field has residue field of transcendence degree `dim X_α − 1` and a
centre on the proper `X_α`; it is divisorial with respect to the coordinate ring `A` of an affine open
containing that centre (IntegralClosureOfIdealsAndReductionsPartII §12.7, by the dimension formula §8.1);
`A` is excellent, hence Nagata (SchemeAndStackFoundations §0.21), hence locally analytically unramified
(IntegralClosureOfIdealsAndReductionsPartII §11.2 (d)), so the valuation ring is the localization of a
finitely generated `A`-algebra at a height-one prime (§12.7 (a)). The normalized projective closure of
that affine variety then carries a prime divisor `E` with this valuation `ord_E`, normalization changing
nothing at a discrete valuation ring. *Needs:* 1.5, 1.7, 2.4, 3.1, 4.3;
ArakelovGeometryAndAbelianHeightsPartII §2.4; EtaleCohomologyFoundations §G.2;
IntegralClosureOfIdealsAndReductionsPartII §§8.1, 11.2, 12.7; SchemeAndStackFoundations §0.21.

**Checks.**
- `X = Spec K` (dimension zero over `K`): `X^an` is one point, the divisorial point of the model `Spec R`.
- `X = ℙ¹_k` over a trivially valued `k`: the points `t·ord_p`, `t ∈ ℚ_{>0}`, and the trivial point of the
  generic point are dense; the closed trivial points `σ(p)` are limits of `t·ord_p` as `t → ∞`.
- Real versus rational multiples: `X^div` uses `t ∈ ℚ_{>0}`; the closure is the same, since `t ↦ x^t` is
  continuous.

### Examples

`PL_{{0}}(𝔸²)` on the valuative slice; the flag ideals `𝔟 + (ϖ^m)` of 4.2, with `ϖ` the coordinate of
`𝔸¹`; model functions on the disc
`Spec R[x]` and its blow-up at `(x, ϖ)`; divisorial points of `ℙ¹` over a trivially valued field and of the
annulus over `R`.

### Dependencies

Layers 1–3; Mathlib `ContinuousMap.sublattice_closure_eq_top`, `Set.SeparatesPointsStrongly`,
`AlgebraicGeometry.Scheme.Hom.normalization`; SchemeAndStackFoundations §§0.21, 4.12;
ArakelovGeometryAndAbelianHeightsPartII §2.4; EtaleCohomologyFoundations §G.2;
IntegralClosureOfIdealsAndReductionsPartII §§8.1, 11.2, 12.7; TropicalAndBerkovichArithmetic §§6.1, 6.4
(comparison).

## Layer 5: Dual complexes, skeleta, retractions and limit theorems

Throughout, `Y` is a Noetherian scheme and `D = (D_i)_{i ∈ I}` a strict normal crossings divisor on `Y`
(SchemeAndStackFoundations §4.17), `Y` being regular at the points of `Supp D`. A *stratum point* is the
generic point `η` of a connected component of some `D_J`, `J ≠ ∅`; `J(η)` is the set of components through
`η`, and at `η` local equations `z_i` (`i ∈ J(η)`) of the `D_i` form a regular system of parameters of
`𝒪_{Y,η}`.

### 5.1 The dual complex of a strict normal crossings divisor

For a total order on `I`, the *incidence complex* `Δ(D)` is the colimit over the points `x` of `Supp D`,
ordered by specialization, of the standard simplicial sets on the ordered sets `J(x)` (Th Définition et
Proposition 4.4 (1), (3)). Define the *cone complex* `Σ(Y, D)` in the sense of
ConeComplexesAndSubdivisions §1.1: its cells are the stratum points `η`, with cone `ℝ_{≥0}^{J(η)}` and
lattice `ℤ^{J(η)}`, and the generic points of the irreducible components of `Y`, with cone `{0}`; for
`J′ ⊆ J(η)` the face of `η` on `J′` is the unique stratum point of `D_{J′}` generizing `η`, and for
`J′ = ∅` the component of `Y` through `η`. Prove (Th Définition et Proposition 4.4; MN (3.1.2); JM §4.2;
BFJ16 Definition 1.1, §3.1; BFJ08 §1.5):

- the non-degenerate `q`-simplices of `Δ(D)` correspond to the stratum points on `q + 1` components;
- *as corrected here:* the simplicial set `Δ(D)` depends on the order (Th Définition et Proposition 4.4
  (2) prints its independence); its geometric realization `|Δ(D)|` does not, and its points are the
  pairs `(η, w)` of the Conventions;
- `Σ(Y, D)` is a cone complex: every face of a cell comes from exactly one cell; two cells may share
  several faces (components meeting in several strata); `ℓ(w) = Σ_i w_i` is a slicing function
  (ConeComplexesAndSubdivisions §1.3) whose slice `{ℓ = 1}` is homeomorphic to `|Δ(D)|`;
- `Δ(D)` is empty exactly when `Supp D` is (a component `D_i = ∅`, which SchemeAndStackFoundations §4.17
  allows, contributes nothing); when every nonempty `D_J` is irreducible, `|Δ(D)|` is the realization of
  the simplicial complex with vertex set `{i ∈ I : D_i ≠ ∅}` and a face for each `J` with `D_J ≠ ∅` (the
  complexes of BFJ16 Definition 1.1 and BFJ08 §1.5).

Route. Realization commutes with colimits, the geometric simplex on a finite set needs no order, and the
colimit may be taken over the finite set of stratum points, since every point of `Supp D` lies on
exactly one irreducible component of the regular scheme `D_{J(x)}`; this also gives the unique face
generizations. *Needs:* SchemeAndStackFoundations §4.17; ConeComplexesAndSubdivisions §§1.1–1.3;
Mathlib `SSet`, `SimplexCategory`.

**Checks.**
- *Order dependence:* components `D₁, D₂, D₃` with `D₁ ∩ D₃ = ∅` and `D₁ ∩ D₂`, `D₂ ∩ D₃` single points.
  With `1 < 2 < 3` the edges are `1 → 2` and `2 → 3`, and vertex `2` is `d₀` of one and `d₁` of the other;
  with `2 < 1 < 3` the edges are `2 → 1` and `2 → 3` and no vertex is both a `d₀` and a `d₁`. Face maps
  are preserved by isomorphisms of simplicial sets, so the two are not isomorphic; both realizations
  are a segment.
- Two regular curves on a regular surface meeting transversally in two points: `Δ(D)` has two vertices
  and two edges between them, a circle; it is not a simplicial complex, and `Σ(Y, D)` has two quadrants
  sharing both rays (the cone complex of ConeComplexesAndSubdivisions §1.1, Checks).
- `D = V(uw) ⊆ 𝔸²_k`: one edge; with `𝔸²` replaced by the disjoint union of two planes, `Σ` acquires a
  second zero cell and `|Σ|` two components.
- An irreducible nodal curve on a surface is normal crossings but not strict (SchemeAndStackFoundations
  §4.17, Checks): one component passes through the node twice, and the construction above does not
  apply.
- For a proper connected strict normal crossings curve `D` on a regular surface over an algebraically
  closed field, `Δ(D)` is the dual graph of StableReduction §1.4 without its genus labels (no loops, as the
  components are regular).
- For a divisor `D` on a smooth variety `Y` over a field `k` that is strict normal crossings relative to
  `k` (components smooth over `k`), the cells of the dual complex `𝒟(D)` of LogCalabiYauPairs §3.1 are
  the orbits of components of its schemes of ordered branches, one free orbit for each stratum point, so
  `|Δ(D)|` is `𝒟(D)` and `|Σ(Y, D)|` is its cone complex `Σ(D)`; for the triangle `V(xyz) ⊆ ℙ²_k` both
  dual complexes are the boundary of a triangle and both cone complexes are `ℝ²` divided into three
  cones.

### 5.2 Monomial points and the skeleton of a pair

Define the *monomial point map* `Mon : |Σ(Y, D)| → Y^ℶ`: the point of the cell `η` with coordinates
`α ∈ ℝ_{≥0}^{J(η)}` goes to `(η′, e^{−val_{z,α}})`, where `val_{z,α}` is the monomial valuation of
LocalUniformization §1.2 of the regular local ring `𝒪_{Y,η}` in the parameters `z_i` with weights `α`,
read on `𝒪_{Y,η′}` for its centre `η′` (the face on the `i` with `α_i > 0`); a zero cell goes to the trivial
point of its component. The image is the *skeleton* `Sk(Y, D)`. Prove (JM Proposition 3.1, Lemma 4.5,
Remarks 3.8, 3.9; MN Lemma 2.4.4, Proposition 2.4.6, (2.4.8), (2.4.9), Proposition 2.4.11, (3.1.3),
Proposition 3.1.4; BFJ08 §1.4, Lemma 1.6; BdFFU §2.2, (2.2)):

- `Mon` is well defined (independent of the local equations and compatible with faces), continuous,
  injective, equivariant for scaling, and a homeomorphism onto `Sk(Y, D)`, whose inverse reads the cell
  off the centre and the coordinates off the values `v(D_i)`;
- `Mon(η, α)` with `α > 0` has centre `η`, support the generic point of the component, and
  `v(D_i) = α_i` for `i ∈ J(η)`, `0` otherwise; for a coherent ideal `𝔟` with `𝔟 = 𝒪(−Σ b_i D_i)` near
  `η`, `v(𝔟) = Σ b_i α_i`, and in general `α ↦ v_{Mon(η, α)}(𝔟)` is concave and piecewise linear on the
  cone;
- for coefficients `a_i ≥ 1`, `Mon` maps the slice `{Σ a_i α_i = 1}` of `|Σ| ∖ (zero cells)` homeomorphically
  onto `Sk(Y, D) ∩ {v(𝒪(−Σ a_i D_i)) = 1}`, and composed with `w_i = a_i α_i` this is `|Δ(D)| ≅ Sk ∩ S`;
- `Mon(η, α)`, `α ≠ 0`, is a divisorial point (3.1) exactly when `α` is a positive multiple of a
  rational vector; the points of `Sk(Y, D)` are quasi-monomial in the sense of LocalUniformization §2.5.

Route. LocalUniformization §1.2 gives existence, uniqueness, the centre, the independence of the
parameters up to units, the value group `Σ ℤα_i`, and the formula on admissible expansions; continuity in
`α` follows from that formula (JM Proposition 3.1). Inverse: a point of `Sk(Y, D)` is centred at a
stratum point or at the generic point of a component, which lies on one component of `Y` only, so its
cell is determined; near a point centred at `η₀`, the open set `c⁻¹({η₀}‾)` (1.3) meets `Sk(Y, D)` only
in the finitely many cells above `η₀`, on which the values `v(D_i)` are continuous coordinates (1.6).
Concavity: `v(𝔟)` is the minimum over generators of minima of linear forms. Divisoriality: if
`α ∈ t·ℚ_{>0}^r`, blow up the closure of `η`, which is regular along the exceptional divisor with the
parameters `z₁, z₂/z₁, …` (LocalUniformization §2.2): the weights become `(α₁, α₂ − α₁, …)` for a least
`α₁`, and Euclid's algorithm ends at one weight, a multiple of `ord_E` for a prime divisor `E` of an
iterated blow-up of the component of `Y` through `η` that is regular at the generic point of `E`
(MN Proposition 2.4.11); so the point is divisorial in the sense of 3.1, with no finiteness of
normalization. An irrational ratio gives a value group of rational rank at least two (its height is
one), never that of a discrete
valuation. *Needs:* 1.5, 1.6, 3.1, 5.1; LocalUniformization §§1.1, 1.2, 2.2, 2.5;
ConeComplexesAndSubdivisions §§1.2, 1.3.

**Checks.**
- `Y = 𝔸²_k`, `D = V(uw)`: `Mon(1, √2)` is the monomial valuation of LocalUniformization §1.2 with
  `v(u + w) = 1`; `Mon(1, 0) = ord_{u=0}` with centre the generic point of `u = 0`; `Mon(1, 2)` is divisorial:
  blowing up the origin gives weights `(1, 1)` at the point where the exceptional curve meets the strict
  transform of `w = 0`, and a second blow-up gives the single weight `1` on a curve `E′` with
  `ord_{E′}(u) = 1`, `ord_{E′}(w) = 2`.
- A definition of `Mon(η, α)` by the minimum over the positive weights only would give `v(u + w) = 1` at
  `α = (1, 0)` instead of `0` (`u + w` is a unit at the generic point of `u = 0`).
- On `𝒳 = Spec R[x, y]/(xy − ϖ)` with `D = 𝒳_k` and `a = (1, 1)`, the slice is `α₁ + α₂ = 1`, the segment
  of the annulus, with `x_{E₁} = Mon(1, 0)`, `x_{E₂} = Mon(0, 1)` and the midpoint at `|x| = |y| = e^{−1/2}`.
- With `Y` and `D` as in the comparison Check of 5.1 and integral weights `α ∈ ℕ^{J(η)}`, all positive,
  the valuation of the function field given by `Mon(η, α)` is the monomial valuation `v_{c,α}` of
  LogCalabiYauPairs §3.2, with `c` the component of branches over `η` whose `i`-th branch is `D_i`, and a
  zero cell gives the trivial valuation on both sides; on `V(uw) ⊆ 𝔸²_k` with weights `(2, 1)` both give
  `v(u) = 2`, `v(w) = 1` and `v(u + w) = 1`.

### 5.3 The retraction onto the skeleton

Assume moreover that distinct irreducible components of `Y` are disjoint (for instance `Y` normal, or
regular), so that every point of `Y` lies on exactly one of them. Let
`W(Y, D) = {x ∈ Y^ℶ : s(x) ∉ Supp D}`, an open set containing `Sk(Y, D)` and `T(Y, Supp D)`. Define
`ρ_{Y,D}(x)` as the point of the cell `η` with coordinates `(v_x(D_i))_{i ∈ J(c(x))}`, where `η` is the
stratum point of `D_{J(c(x))}` generizing `c(x)` (the generic point of the irreducible component of `Y`
through `c(x)` when `J(c(x)) = ∅`), mapped by `Mon`. Prove (JM §4.3, Lemmas 4.6, 4.7, Corollary 4.8; MN
(3.1.5), Propositions 3.1.6, 3.1.7; BFJ16 Lemma 3.5, Propositions 3.6, 3.12; BFJ08 §1.6, Proposition
1.11; BdFFU §2.2, Proposition 2.4):

- `ρ_{Y,D}` is a continuous retraction of `W(Y, D)` onto `Sk(Y, D)`, equivariant for scaling, with
  `v_{ρ(x)}(D_i) = v_x(D_i)` and `c(x)` in the closure of `c(ρ(x))`; it maps `T(Y, Supp D)` onto
  `Sk(Y, D) ∩ T(Y, Supp D)`;
- `v_{ρ(x)}(f) ≤ v_x(f)` for every germ `f` at `c(x)`, so `v_{ρ(x)}(𝔟) ≤ v_x(𝔟)` for every coherent ideal,
  with equality when `𝔟` is, near `c(x)`, the ideal of a divisor supported on `D`;
- for a morphism `h : Y′ → Y` and a strict normal crossings divisor `D′` on `Y′`, with `Y′` Noetherian,
  regular at the points of `Supp D′` and with disjoint irreducible components, and
  `h⁻¹(Supp D) ⊆ Supp D′`, `h^ℶ` maps `W(Y′, D′)` into `W(Y, D)` and
  `ρ_{Y,D} ∘ h^ℶ ∘ ρ_{Y′,D′} = ρ_{Y,D} ∘ h^ℶ`; if moreover `h` is proper and an isomorphism over
  `Y ∖ Supp D` with `h⁻¹(Supp D) = Supp D′`, then `Sk(Y, D) ⊆ h^ℶ(Sk(Y′, D′))`.

Route. Continuity at `x₀`: the open set `c⁻¹({η₀}‾)` (1.3) contains `x₀`, its points retract into the
finitely many cells above `η₀`, and the coordinates `v(D_i)` are continuous and tend to `0` for
`i ∉ J(η₀)`; when `η₀` is the generic point of a component `Y_α`, the disjointness of the components puts
every point centred in `Y_α ∖ Supp D` in the zero cell of `Y_α`. The inequality: expand `f` at `η` with
coefficients in `𝒪_{Y,c(x)}` (LocalUniformization §1.1, the expansion lemma with `B = 𝒪_{Y,c(x)}`); every
coefficient has `|·| ≤ 1` at `x` and `= 1` at `ρ(x)`, and the monomials have the same values at both (MN,
proof of Proposition 3.1.6). Compatibility: `h^*D_i` is a combination of the `D′_j`, so the equality case
gives the same coordinates, and the centres lie on the same stratum component. The inclusion of skeleta:
admissible expansions at `η` stay admissible in the coordinates of `Y′`, because a monomial `z^{β − β′}`
that is a unit at every point of `Y′` over `η` is a unit at `η` (`Y` is normal there and `h` proper
birational; MN, proof of Proposition 3.1.7). *Needs:* 1.3, 1.6, 2.2, 5.2; LocalUniformization §§1.1, 1.2.

**Checks.**
- `Y = 𝔸²_k`, `D = V(uw)`, and `x` the monomial valuation in the coordinates `(u, w − u)` with weights
  `(1, 2)`: `v_x(u) = 1`, `v_x(w) = 1`, so `ρ(x) = Mon(1, 1)`, the order at the origin, and
  `v_{ρ(x)}(w − u) = 1 < 2 = v_x(w − u)`; on monomials `u^a w^b` both give `a + b`.
- *As corrected here* (BdFFU Proposition 2.4 (b) prints `r_π(ν)(𝔞) ≥ ν(𝔞)`, against its own proof): the
  same example with `𝔞 = (w − u)` gives `1 ≥ 2`, false; the inequality is `≤`, as in JM Corollary 4.8 and
  BFJ16 Proposition 3.12 (ii) (`log|𝔞| ≤ log|𝔞| ∘ p_𝒳`).
- On `𝔸²` with `D = V(uw)`: a point centred at `(1, 1)`, off `Supp D`, retracts to the trivial point of
  `𝔸²`; a point centred at `(1, 0)`, which lies on `V(w)` only, with `v(w) = 2`, retracts to
  `2·ord_{w=0}`, the point of the ray of `V(w)` with coordinate `2`.
- Distinct components of `Y` must be disjoint: let `Y = Spec k[u, w]/(uw)`, the two axes meeting at the
  origin `O`, and `D = V(u − 1)`, the reduced point `(1, 0)`, where `Y` is regular. Let `x_t` have
  support the generic point `η₁` of the axis `w = 0`, centre `O` and `v(u) = t`, and `y_t` the same on
  the axis `u = 0` with `v(w) = t`. The inequality forces `ρ(x_t) = σ(η₁)` (at `σ(η₂)` the germ `u` has
  value `∞ > t`) and `ρ(y_t) = σ(η₂)`, while `x_t` and `y_t` both tend to `σ(O) ∈ W(Y, D)` as `t → ∞`: no
  continuous retraction exists.

### 5.4 Quasi-monomial valuations, skeleta of models and dual complexes of models

Prove that the constructions of the sources are 5.2–5.3 in their settings:

- (JM §§3.1, 4.2–4.3, Definition 3.2, Proposition 3.1, Remarks 3.3, 3.4, Lemmas 4.5–4.7, Corollary 4.8)
  `X` a separated regular connected Noetherian excellent `ℚ`-scheme, `Val_X = s⁻¹(generic point)` (1.6). A
  *log-smooth pair* `(Y, D)` over `X` is a regular `Y` with a reduced strict normal crossings divisor `D`
  and a proper birational `π : Y → X` that is an isomorphism outside `Supp D`; `(Y′, D′) ≽ (Y, D)` when
  there is a morphism `φ : Y′ → Y` over `X` with `φ⁻¹(Supp D) ⊆ Supp D′`. Then `π^ℶ` restricts
  to a homeomorphism `Val_Y → Val_X`, `QM(Y, D) = π^ℶ(Sk(Y, D))`, its cells are the `QM_η(Y, D) ≅ ℝ_{≥0}^r`
  (each closed in `QM(Y, D)`), `QM(X, ∅)` is the trivial valuation, `r_{Y,D} = π^ℶ ∘ ρ_{Y,D} ∘ (π^ℶ)⁻¹`, and
  `r_{Y,D}(v)(𝔞) ≤ v(𝔞)` with equality when `(Y, D)` is a log resolution of `𝔞`; every quasi-monomial
  valuation (LocalUniformization §6.3) lies in some `QM(Y, D)`.
- (MN (2.2.5), (2.4.2), (3.1.2)–(3.1.5), Propositions 3.1.4, 3.1.6, 3.1.7) `X` a connected regular separated
  `K`-scheme of finite type and `𝒳` an *sncd-model* (a regular `R`-model with `𝒳_k` of strict normal crossings
  support, multiplicities `N_i`). With `D = (𝒳_k)_red`: `Sk(𝒳) = Sk(𝒳, D) ∩ 𝒳̂_η`, the map
  `Sk_𝒳 : |Δ(𝒳_k)| → Sk(𝒳)`, `(ξ, w) ↦ Mon(ξ, (w_i/N_i))`, is a homeomorphism, empty when `𝒳_k` is;
  `ρ_𝒳 = ρ_{𝒳,D}` on `𝒳̂_η` satisfies `|f|(x) ≤ |f|(ρ_𝒳(x))` for `f ∈ 𝒪_{𝒳,red(x)}`; for a morphism of
  sncd-models `𝒳′ → 𝒳`, `𝒳̂′_η ⊆ 𝒳̂_η` and `ρ_𝒳 ∘ ρ_{𝒳′} = ρ_𝒳` there, and if it is proper `𝒳̂′_η = 𝒳̂_η` and
  `Sk(𝒳) ⊆ Sk(𝒳′)`. The residue characteristic is arbitrary.
- (BFJ16 Definition 1.1, §§3.1–3.2, Theorem 3.1, Definition 3.4, Lemma 3.5, Propositions 3.6, 3.12) `X`
  normal projective over `K` (regular, as it has a regular model; BFJ16 takes `X` smooth) and `𝒳` a
  *projective SNC model* (projective over `R`, regular, special fibre `Σ b_i E_i` of strict normal
  crossings support with every `E_J` irreducible or empty), so that `X^an = 𝒳̂_η` (2.4). For
  `ev_𝒳 : X^an → Div₀(𝒳)^*_ℝ` (4.3), `⟨ev_𝒳(x), E_i⟩ = v_x(E_i)`; the image is
  `Δ_𝒳 = ⋃_{E_J ≠ ∅} Conv{e_j : j ∈ J}`, `e_j = ev_𝒳(x_{E_j})`, identified with `|Δ(𝒳_k)|` by
  `w_i = b_i⟨·, E_i⟩`; `emb_𝒳 = Mon` on `Δ_𝒳` is the unique continuous section of `ev_𝒳` with
  `c_𝒳(emb_𝒳(s))` the generic point of `E_J` for `s` in the relative interior of the face of `J`; and
  `p_𝒳 = emb_𝒳 ∘ ev_𝒳 = ρ_𝒳`, so `φ_D ∘ p_𝒳 = φ_D` for `D ∈ Div₀(𝒳)_ℝ`, `log|𝔞| ≤ log|𝔞| ∘ p_𝒳` and
  `log|𝔞| ∘ emb_𝒳` is convex and piecewise affine on faces for vertical fractional ideals `𝔞`, and
  `p_𝒴 ∘ p_𝒳 = p_𝒴 = p_𝒳 ∘ p_𝒴` for projective SNC models `𝒳 ≥ 𝒴`. Residue characteristic zero is not
  used.

Route. Each item restates 5.2–5.3 through 2.2 and 2.4: the valuative criteria make `π^ℶ` bijective on
valuations; `Val_Y` is the full preimage of `Val_X`, so the closedness argument of 2.2 gives the
homeomorphism. A regular model has `Div₀(𝒳)` free on the `E_i`, so `ev_𝒳` is the coordinate vector
`(v(E_i))`, and `Σ b_i v(E_i) = v(ϖ) = 1`. Uniqueness of `emb_𝒳`: at a point of the relative interior of a
face with rationally independent coordinates, a point with those values on the `E_i` and centre the
generic point of `E_J` takes pairwise distinct values on the monomials of an admissible expansion, so it is
the monomial point (LocalUniformization §1.2); such points are dense in each face, and two continuous
sections that agree on them agree. Quasi-monomial valuations: in the sense recalled in LocalUniformization
§6.3, `v = val_{y,α}` for coordinates `y = (y₁, …, y_r)` at a point `ξ` of a regular `Y₀` proper and
birational over `X`, and after passing to the generic point of `V(yᵢ : αᵢ > 0)` (LocalUniformization §1.2)
every `αᵢ > 0` and `ξ` is the centre of `v`. The coordinates need not extend to a log-smooth pair, as the
exceptional locus of `Y₀ → X` may meet every neighbourhood of `ξ` outside `V(y₁⋯y_r)` (Checks; JM
Remark 3.4 argues through Remark 3.3, which assumes such an extension). Instead take an affine `W ∋ ξ` with
`yᵢ ∈ 𝒪(W)`, the ideal `𝔡` of the scheme-theoretic closure of `V(y₁⋯y_r) ⊆ W` in `Y₀`, a coherent ideal
`𝔍` of `X` vanishing exactly where `Y₀ → X` is not an isomorphism, and a principalization
`μ : Y → Y₀` of `𝔡·𝔍𝒪_{Y₀}` (ResolutionOfSingularitiesCharacteristicZero §7.7), an isomorphism off its
zero locus. With `D` the reduced support of the principalized ideal, `(Y, D)` is a log-smooth pair over
`X`, and near `μ⁻¹(ξ)` each `μ^*yᵢ` divides a monomial in the local equations of the components of `D`,
which are prime, so it is a unit times such a monomial. For the lift `x` of `v` to `Y`, 5.3 gives
`ρ_{Y,D}(x) ≤ x` on the germs at `c(x)`, with equality on the `μ^*yᵢ`; so `μ^ℶ(ρ_{Y,D}(x))` is a
valuation nonnegative on `𝒪_{Y₀,ξ}` with the values `αᵢ` on the `yᵢ`, the minimality of
LocalUniformization §1.2 gives `v ≤ μ^ℶ(ρ_{Y,D}(x))` there, hence equality, and `ρ_{Y,D}(x) = x` by the
valuative criterion of separatedness: `v ∈ QM(Y, D)`. *Needs:* 1.6, 2.2, 2.4, 3.1, 4.3, 5.2, 5.3;
LocalUniformization §§1.2, 6.3; ResolutionOfSingularitiesCharacteristicZero §7.7.

**Checks.**
- `QM(X, ∅)` is the trivial valuation alone: the only cell is the zero cell of `X`.
- Blow up `ℙ¹_R` at a `k`-rational point of its special fibre, with coordinate `x` vanishing there:
  the result is a projective SNC model of `ℙ¹_K` with special fibre `E₁ + E₂` (`b = (1, 1)`: the strict
  transform `E₁` of `ℙ¹_k` and the exceptional curve `E₂`), and near the point `E₁ ∩ E₂` it is the
  annulus chart `Spec R[x, y]/(xy − ϖ)`, `y = ϖ/x`. There `Δ_𝒳` is the segment `[e₁, e₂]` in
  `Div₀(𝒳)^*_ℝ ≅ ℝ²` cut by `w₁ + w₂ = 1`, and `p_𝒳` sends a point with `|x| = e^{−a}`, `0 < a < 1`,
  centred at the node, to the monomial point with `v(x) = a`, `v(y) = 1 − a`. The annulus model alone,
  with generic fibre `𝔾_{m,K}`, is not proper, and the bullet above does not apply to it.
- An sncd-model whose two components meet in two points is not an SNC model in BFJ16's sense: there `ev_𝒳`
  identifies the two edges of `|Δ(𝒳_k)|`, while `Sk_𝒳` keeps them apart.
- Coordinates need not extend: on the blow-up `Y₀` of `𝔸²_ℚ` at the origin, in the chart with
  coordinates `(u, w′ = w/u)` and exceptional curve `E = {u = 0}`, let `v = val_{y,(1, √2)}` for
  `y = (u + w′, w′)` at the origin `p` of the chart. A log-smooth pair over `𝔸²_ℚ` containing a
  neighbourhood of `p` in `Y₀` as an open subscheme has `E` in its divisor there, since `Y₀ → 𝔸²_ℚ` is
  not an isomorphism along `E`, and `E = {y₁ = y₂}` is not in `V(y₁y₂)`. The route
  principalizes `u·y₁·y₂` near `p`, for instance by blowing up `p`, where the three curves meet, and finds
  `v = Mon(1, √2 − 1)` in the parameters `(y₁, y₂/y₁)` of the new exceptional curve and of the strict
  transform of `V(y₂)`. Equally, `v(u) = v(y₁ − y₂) = 1` and `v(w′) = √2`, so minimality in both
  directions gives `v = val_{(u, w′),(1, √2)}`, a point of `QM(Y₀, E + L)` for `L` the strict transform
  of `{w = 0}`, which is `{w′ = 0}` in the chart.

### 5.5 Log resolutions of a pair

Let `X` be a Noetherian scheme, `Z ⊆ X` closed with `X ∖ Z` regular and dense, and `𝔞` coherent with
`V(𝔞) = Z`. A *log resolution of `(X, 𝔞)`* is a proper `π : Y → X` with `Y` regular, an isomorphism over
`X ∖ Z`, such that `𝔞·𝒪_Y = 𝒪_Y(−Σ a_i D_i)` for a strict normal crossings divisor `D_π = (D_i)` with
`Supp D_π = π⁻¹(Z)`; `π′ ≥ π` when `π′` factors through `π` (then uniquely). The family of the
irreducible components of `π⁻¹(Z)` (reduced) is always such a `D_π`, each regular `D_i` being the
disjoint union of its irreducible components, and it has the same stratum points; `π` is *simple* when,
for this family, every nonempty `D_J` is irreducible, equivalently no two stratum points lie on the same
set of components; then `Δ(D_π)` is a simplicial complex (5.1). Prove (JM Definition 3.2, Remark 3.3;
BFJ08 §§1.1, 1.5; BFJ16 §1.1; BdFFU Definition 2.2; MN Proposition 3.1.9):

- if `X` is a quasi-excellent `ℚ`-scheme, log resolutions of `(X, 𝔞)` exist, any two are dominated by a
  third, and the projective ones are cofinal;
- blowing up the closure of a stratum point `η` of `D_π` gives a log resolution `π′ ≥ π` whose cone complex
  is the star subdivision of `Σ(Y, D_π)` at the barycentre of the cell `η`
  (ConeComplexesAndSubdivisions §3.3; for the cone complex, ToroidalEmbeddings §6.2), with exceptional
  coefficient `a_E = Σ_{i ∈ J(η)} a_i`, and the same skeleton: `Sk(Y′, D_{π′})` maps onto `Sk(Y, D_π)`;
- blowing up the closures of all stratum points, those of largest codimension first, realizes the
  barycentric subdivision (ConeComplexesAndSubdivisions §5.1; ToroidalEmbeddings §6.3) and gives a simple
  log resolution; so simple log resolutions are cofinal: these are BFJ08's simple modifications
  dominating the blow-up of `𝔪`, BdFFU's good resolutions of `N` on which `I_N·𝒪` is invertible (a
  cofinal family of them) with
  `𝔞 = I_N`, and BFJ16's projective SNC models. A good resolution of `N` need not make `I_N·𝒪`
  invertible: for `I_N = xy·(x, y)` on `𝔸²` the identity is one, `N_red = V(xy)` being strict normal
  crossings, while the monomial point with weights `(w₁, w₂)` has `v(I_N) = w₁ + w₂ + min(w₁, w₂)`, not
  the linear `w₁ + w₂` of a log resolution.

Route. Existence and domination: the scheme-theoretic closure of `X ∖ Z` in `Y₁ ×_X Y₂` is reduced,
proper over `X` and an isomorphism over `X ∖ Z`; resolve it by
ResolutionOfSingularitiesCharacteristicZero §7.5 (an isomorphism over the regular locus, which contains
the preimage of `X ∖ Z`), then apply §7.7 to `𝔞·𝒪` (nonzero at every generic point, as `Z` is nowhere
dense), which preserves the regular locus off `V(𝔞)` and makes `𝔞·𝒪` invertible and monomial with strict
normal crossings support; both are projective over their sources. Cofinality of the projective ones:
for a proper log resolution `π : Y → X`, the regular `Y` is the disjoint union of finitely many integral
`Y_α`; as `π⁻¹(Z)` is the support of a Cartier divisor, each `Y_α` meets `π⁻¹(X ∖ Z) ≅ X ∖ Z` in exactly
one connected component `C_α` of the regular `X ∖ Z`, and `α ↦ C_α` is a bijection. The closure `X_α` of
`C_α` (reduced) is an irreducible component of `X` with `X_α ∖ Z = C_α`, as `C_α` is closed in `X ∖ Z`; so
`Y_α → X_α` is a modification, an isomorphism over `X_α ∖ Z`, dominated by an `(X_α ∖ Z)`-admissible
blow-up `X′_α` of the Noetherian integral `X_α` (SchemeAndStackFoundations §4.12,
*modification_domination*), projective over `X`. The disjoint union of the `X′_α` is reduced, projective
over `X`, an isomorphism over `X ∖ Z` (the centres lie in `Z`) and maps to `Y` over `X`; the two steps
applied to it give a projective log resolution factoring through `π`. Chow's lemma alone does not
suffice: its modification need not be an isomorphism over `X ∖ Z` (Checks). Blow-ups of stratum
closures: `(Y, Y ∖ Supp D_π)` is a regular toroidal scheme (ToroidalEmbeddings §2.3) whose cone complex
(its §3.4) is `Σ(Y, D_π)`, the characteristic monoid at `η` being free on the classes of the `z_i` (its
§6.1), and its §§6.2, 6.3 give the cone complexes of the blow-ups; LocalUniformization §2.2 (a monoidal
transform along a prime generated by part of a regular system of parameters is regular, with the
explicit parameters `z₁, z₂/z₁, …`) and MN Proposition 3.1.9 for the strata and the skeleton; `a_E` is
read off those parameters: for `J(η) = {1, …, r}`, on the chart where `E = V(z₁)`,
`∏_{i ≤ r} z_i^{a_i} = z₁^{Σ a_i}·∏_{2 ≤ i ≤ r} (z_i/z₁)^{a_i}` with `ord_E(z₁) = 1` and
`ord_E(z_i/z₁) = 0`; the order of the barycentric subdivision is ConeComplexesAndSubdivisions §5.1's.
*Needs:* 2.2, 5.1–5.3; ResolutionOfSingularitiesCharacteristicZero §§7.5, 7.7; SchemeAndStackFoundations
§§0.21, 4.11, 4.12, 4.17; LocalUniformization §2.2; ConeComplexesAndSubdivisions §§3.3, 5.1;
ToroidalEmbeddings §§2.3, 3.4, 6.1–6.3; Tau Ceti
`AlgebraicGeometry.Scheme.IdealSheafData.blowup`,
`AlgebraicGeometry.Scheme.IdealSheafData.isProper_blowupToBase`.

**Checks.**
- `X = 𝔸²_ℚ`, `𝔞 = 𝔪`: the blow-up of the origin is a simple log resolution with one component `E`,
  `a_E = 1`. The point where `E` meets the strict transform of `w = 0` is not a stratum point of `D_π = E`;
  blowing it up gives a log resolution with a new vertex `E′`, `a_{E′} = ord_{E′}(u) = 1`, joined to `E`:
  the skeleton grows from a point to a segment, ending at `Mon(1, 2)` of 5.2. Blowing up a stratum point
  never changes the skeleton.
- Two components meeting in two points: blowing up both intersection points (the largest cells) gives
  the barycentric subdivision of the circle, four vertices and four edges, now a simplicial complex.
- The density of `X ∖ Z` is needed: for `Z = X` and `𝔞 = 0`, the ideal `𝔞·𝒪_Y = 0` is invertible on no
  nonempty `Y`, so `(X, 0)` has no log resolution unless `X = ∅`.
- Simplicity is read on the irreducible components: for `𝔞 = (u(u − 1))` on `𝔸²_ℚ` the identity is a
  log resolution with the one-member family `D₁ = V(u(u − 1))`, a regular divisor, and with the family
  `(V(u), V(u − 1))`. For the first, `D_{{1}}` is reducible, and blowing up the closures of its stratum
  points, Cartier divisors, changes nothing; for the second, the identity is simple.
- The open over which `π` is an isomorphism is prescribed: on `X = 𝔸³_ℚ` with `𝔞 = (u)`, the blow-up of
  a closed point off `Z = V(u)` is regular, projective and a modification of `X`, and `(u)·𝒪` is the ideal
  of a regular divisor with support the preimage of `Z`; it is no log resolution, not being an
  isomorphism over `X ∖ Z`. The admissible blow-ups of the route are centred in `Z`.

### 5.6 The limit theorem for a pair

Let `X` be a Noetherian quasi-excellent `ℚ`-scheme, `Z ⊆ X` closed with `X ∖ Z` regular and dense, and
`𝔞` coherent with `V(𝔞) = Z`. For a log resolution `π` of `(X, 𝔞)`, let `Sk_π = π^ℶ(Sk(Y_π, D_π)) ∩ T(X, Z)`
and `ρ_π = π^ℶ ∘ ρ_{Y_π, D_π} ∘ (π^ℶ)⁻¹` on `T(X, Z)` (2.2). Prove (BdFFU Theorem 2.3, Proposition 2.4 as
corrected; BFJ08 Theorem 1.13, Lemma 1.10, Propositions 1.11, 1.14; BFJ16 Corollaries 3.2, 3.9, Remark
3.3):

- `ρ_π` is a continuous retraction of `T(X, Z)` onto `Sk_π`, equivariant for scaling, preserving the
  slice `S_𝔞`, and `Sk_π ∩ S_𝔞 ≅ |Δ(D_π)|` through the coordinates `w_i = a_i v(D_i)`; for `π′ ≥ π`,
  `Sk_π ⊆ Sk_{π′}` and `ρ_π ∘ ρ_{π′} = ρ_π`;
- the retractions induce homeomorphisms `T(X, Z) ≅ lim_π Sk_π` and `S_𝔞 ≅ lim_π |Δ(D_π)|`; `ρ_π → id`
  pointwise; `⋃_π Sk_π` is dense in `T(X, Z)`, and so are the divisorial points; the same holds over any
  cofinal family, in particular over simple log resolutions (5.5);
- for a coherent ideal `𝔟` with `V(𝔟) ⊆ Z`, `v(𝔟) ∘ Mon` is concave and piecewise linear on the cells of
  every `Σ(Y_π, D_π)`, linear when `π` also principalizes `𝔟`, and then `v(𝔟) ∘ ρ_π = v(𝔟)`;
- *instances:* (BFJ08) for a closed point `0` of a variety over an algebraically closed field of
  characteristic zero at which it is smooth, after replacing `X` by a smooth affine neighbourhood (2.1),
  `Z = {0}`, `𝔞 = 𝔪`: the normalized valuation space `V` is the inverse limit of the dual complexes of the
  simple modifications above `0` dominating the blow-up of `0`, the quasi-monomial points of `V` are their
  union, and the group generated by the functions `log|𝔟|`, `𝔟` primary to `𝔪`, is the group of the functions
  `g ∘ ρ_π`, for `π` a simple modification and `g` the function on `|Δ(D_π)|` that is affine on each face
  and takes the value `ord_E(D)/ord_E(𝔪)` at the vertex of each exceptional prime `E`, `D` an exceptional
  `ℤ`-divisor of `π`: the colimit of the groups of exceptional `ℤ`-divisors (BFJ08 Definition 1.12,
  Proposition 1.14); (BdFFU) for a normal complex variety and a normalizing subscheme
  `N`, `𝔞 = I_N`: `Val^N_X = S_𝔞 ∩ Val_X` and `r^N_π(ν) → ν`; (BFJ16) for `𝒳` a projective model of a smooth
  projective `X` over `K` with residue characteristic zero, `Z = 𝒳_k`, `𝔞 = (ϖ)`: `X^an ≅ lim Δ_𝒳` over the
  SNC models through `ev`, `p_𝒳 → id` pointwise, and the quasi-monomial points are dense.

Route. Retractions: 5.3 and the equality case for `𝔞`. Injectivity of the limit map: points `x ≠ y` of
`S_𝔞` are separated by some `𝔟 + 𝔞^N` (1.6), cosupported in `Z`; on a log resolution principalizing
`(𝔟 + 𝔞^N)·𝔞` (5.5), `ρ_π` preserves that value. The limit of compact Hausdorff spaces is compact
Hausdorff, `S_𝔞` is compact (2.3), and the image is dense: a compatible family is approximated by the
images of its own coordinates `s_{π₀}`, since `ρ_π(s_{π₀}) = s_π` for `π ≤ π₀` (BFJ16, proof of Corollary
3.2). The cone version follows by scaling. Divisorial density: rational points of the slices (5.2). BFJ08
Proposition 1.14: on a simple modification `π` dominating the blow-up of `𝔪`, a `ℤ`-divisor supported on
`π⁻¹(0)` is a difference of two `π`-globally generated ones, each `𝒪(−D_k) = 𝔟_k·𝒪`, `𝔟_k` primary to `𝔪`
(BFJ08's argument), and by the third bullet the function of `D_k` is `v(𝔟_k) ∘ ρ_π = −log|𝔟_k|`. *Needs:*
1.6, 2.1–2.4, 4.3, 5.1–5.5; ResolutionOfSingularitiesCharacteristicZero §§7.5, 7.7.

**Checks.**
- `X = 𝔸²_ℚ`, `𝔞 = 𝔪`: after one blow-up the slice of the skeleton is the single vertex `ord_E`; after
  blowing up a point of `E` on the strict transform of `w = 0`, it is a segment from `ord_E` to `ord_{E′}`
  with `ord_{E′}(𝔪) = 1`; the monomial valuation `(1, √2)` is approximated by `ρ_π` of it, landing on finer
  and finer segments along the continued fraction of `√2`.
- The retraction does not increase values: at `ν = (1, √2)` and the first blow-up, `ρ_π(ν) = ord_E` with
  `ord_E(w) = 1 ≤ √2 = ν(w)`.
- In dimension one (`X` a regular curve over `ℚ`, `Z` a closed point), every log resolution is the
  identity, the slice is one point, and the limit is that point.

### 5.7 The valuation space of a regular excellent ℚ-scheme

Let `X` be a separated regular connected Noetherian excellent `ℚ`-scheme. Prove (JM Definition 3.2,
Theorem 4.9, Corollary 4.10, Remarks 3.9, 4.11):

- log-smooth pairs over `X` are directed for `≽`, and every pair dominates `(X, ∅)`;
- the retractions `r_{Y,D}` induce a homeomorphism `Val_X ≅ lim_{(Y,D)} QM(Y, D)`;
- quasi-monomial valuations are dense in `Val_X`, and for every `v` and every neighbourhood of `v` there is
  a log-smooth pair `(Y, D)` with `π(Supp D) ⊆ {c(v)}‾` and `r_{Y,D}(v)` in that neighbourhood. *As corrected
  here:* JM Corollary 4.10 also asks the pair to be adapted to `v`, which JM Definition 3.5 defines only for
  quasi-monomial `v` (as `v ∈ QM(Y, D)`); its proof does not use it, and no pair is adapted to a valuation
  that is not quasi-monomial (Checks);
- divisorial valuations are dense in `QM(Y, D)` for `D ≠ ∅`, and in `Val_X` when `dim X ≥ 1`. *As corrected
  here:* JM Remark 4.11 prints the last statement without the dimension hypothesis; for `dim X = 0`,
  `Val_X` is the trivial valuation, which is not divisorial.

Route. Directedness as in 5.5, with the exceptional loci and both divisors principalized together. The
inverse of the limit map sends a compatible family to `𝔞 ↦ sup v_{Y,D}(𝔞)`, attained on a log resolution of
`𝔞` (5.4, equality case); continuity of the inverse because the topology of `Val_X` is generated by the
functions `v(𝔞)` (1.6) and `v(𝔞) = r_{Y,D}(v)(𝔞)` for `(Y, D)` resolving `𝔞`. Pairs over the closure of the
centre (JM, proof of Corollary 4.10): a basic neighbourhood of `v` is cut out by finitely many nonzero
ideals `𝔞_j` (1.6); with `𝔪` the ideal of `{c(v)}‾`, on which `v > 0`, and `n` so large that
`v(𝔞_j + 𝔪ⁿ) = v(𝔞_j)` for every `j`, a log resolution of `∏_j (𝔞_j + 𝔪ⁿ)` (5.5) is a log-smooth pair with
`π(Supp D) ⊆ V(𝔪)` that also resolves each factor, so
`v(𝔞_j) = r_{Y,D}(v)(𝔞_j + 𝔪ⁿ) ≤ r_{Y,D}(v)(𝔞_j) ≤ v(𝔞_j)`. Density of divisorial
valuations: rational points of the cones (5.2), and for `D = ∅` the trivial valuation is the limit of
`t·ord_E` as `t → 0` when `dim X ≥ 1`. *Needs:* 1.5, 1.6, 5.2–5.5; ResolutionOfSingularitiesCharacteristicZero
§§7.5, 7.7.

**Checks.**
- `X = Spec ℚ`: `Val_X` is one point, the trivial valuation; there are no divisorial valuations, so
  density fails exactly in dimension zero.
- `X = Spec ℚ[u]`: `Val_X` is the trivial valuation together with the rays `t·ord_p` at the closed points;
  each `QM(𝔸¹, D)` for `D` a finite set of points is a star of rays, and the limit over `D` is the whole
  space.
- No pair need be adapted to `v`: on `X = 𝔸²_ℚ` the arc valuation `f ↦ ord_s f(s, γ(s))`, `γ ∈ sℚ[[s]]`
  transcendental over `ℚ(s)`, has value group `ℤ` and residue field `ℚ`, so `1 + 0 < 2` and it is not
  quasi-monomial (LocalUniformization §6.3); it lies in no `QM(Y, D)`. The pairs the route builds for it are
  log resolutions of products of ideals `𝔞_j + 𝔪ⁿ`, with divisors over the origin, and their retractions
  converge to it.

### 5.8 The contraction of a punctured tube onto its skeleton

Let `k` be a perfect field with the trivial absolute value, `X` a `k`-scheme of finite type and
`D = (D_i)` a strict normal crossings divisor on `X` (Conventions; a divisor with multiplicities in the
sense of Th Définition 4.1 enters only through the components of its support). `X` is regular at the
points of `Supp D`, so its regular locus `X°`, open as `X` is excellent (SchemeAndStackFoundations
§0.21), is an open neighbourhood of `Supp D` (Th Remarque 4.3), and `T(X, Supp D) = T(X°, Supp D)` (2.1).
Let `𝔞` be the ideal of `Supp D`. Prove (Th Théorème 3.26, Corollaire 3.27, Propositions 3.7, 4.7,
Théorèmes 4.8, 4.10; Fa Remark (3.18); MN (6.1.4)):

- *contraction:* there is a continuous `H : [0, 1] × (X°)^ℶ → (X°)^ℶ` with `H(0, ·)` the identity,
  `H(1, ·)` a retraction onto a closed subset `𝔖`, and `H(t, x) = x` for `x ∈ 𝔖` and every `t`; each
  `H(t, ·)` maps `T(X, Supp D)` into itself, so `H` contracts `T(X, Supp D)` onto `𝔖 ∩ T(X, Supp D)`;
- *the skeleton:* `𝔖 ∩ W(X°, D) = Sk(X°, D)` and `H(1, ·) = ρ_{X°,D}` on `W(X°, D)` (5.2, 5.3); so
  `𝔖 ∩ T(X, Supp D) = Sk(X°, D) ∩ T(X°, Supp D)`, and `x ↦ (x^{1/v_x(𝔞)}, v_x(𝔞))` with 5.2's
  `Sk ∩ S_𝔞 ≅ |Δ(D)|` makes it homeomorphic to `|Δ(D)| × (0, ∞)`;
- *homotopy type:* `T(X, Supp D)` and `NL(X, Supp D)` have the homotopy type of `|Δ(D)|`, with no
  separatedness hypothesis; both are empty when `Supp D` is;
- *modifications* (Th Théorème 4.8): for a closed `Y ⊆ X` and proper morphisms `f_j : X_j → X`,
  `j = 1, 2`, that are isomorphisms over `X ∖ Y`, with `f_j⁻¹(Y)` the support of a strict normal crossings
  divisor `D_j` on `X_j`, the spaces `|Δ(D_1)|` and `|Δ(D_2)|` have the homotopy type of `T(X, Y)`, hence
  of each other (Th asks the closed subscheme `f_j⁻¹(Y)` to be the divisor; only its support enters);
- *compactifications* (Th Théorème 4.10): if `X_1`, `X_2` are regular proper `k`-schemes containing `X` as
  a dense open subscheme, with `X_j ∖ X` the support of a strict normal crossings divisor `D_j`, then
  `|Δ(D_1)|` and `|Δ(D_2)|` are homotopy equivalent.

Route. Over the perfect `k` the regular `X°` is smooth. At a closed point `x` of `Supp D`, local equations
`z_i` of the components through `x`, completed by parameters `z_j` vanishing at `x` and shifted to the
units `z_j + 1`, define an étale `γ : U → 𝔸^d_k` on an open `U ∋ x` under which `U ∖ Supp D` is the
preimage of the torus `𝔾_m^d` (Th, proof of Proposition 4.7); so `X° ∖ Supp D ⊆ X°` is a simple toroidal
embedding over `k` (ToroidalEmbeddings §9.2 and its Checks). On the toric model, `H(t, y)` is the image of
the Gauss point `g(t)` of the polydisc `{|χ^{m_i} − 1| ≤ t}` of the analytic torus, base-changed to
`H(y)`, under the action map (Th Lemme 2.15, Remarque 2.16, Propositions 2.17, 2.19; the Gauss norm is
multiplicative by RestrictedPowerSeries §1.1, and base change is TropicalAndBerkovichArithmetic §§0.17,
0.18, 0.22). Explicitly, writing `f(T_1(1 + X_1), …, T_d(1 + X_d)) = Σ_ν a_ν X^ν` for a function `f` on an
invariant affine open, `|f|(H(t, y)) = max_ν |a_ν|(y) t^{|ν|}`: this is `|f|(y)` at `t = 0`, fixes the
monomial points, and at `t = 1` is the monomial point with the values `|T_i|(y)`, since the Gauss norm of
radius one is unchanged by `X_i = S_i − 1`. The homotopy lifts uniquely along `γ` (Th Lemme 3.19,
Définition 3.21, Proposition 3.23; Proposition 3.7 for the skeleton of a chart), the lifts agree on
overlaps and glue (Th Lemme 3.24, Proposition 3.25, Théorème 3.26); `H` maps `[0, 1] × U^ℶ` into `U^ℶ`
for each chart `γ : U → 𝔸^d_k`, and `H(t, ·)` preserves centres for `t < 1` (Th Remarque 3.22 (1)).
Through `γ`, the formula shows that `H` keeps, for every `t`, the values `|T_i|` of the coordinates of
the chart, since `T_i(1 + X_i)` has the two coefficients `T_i` and `T_i`; as `U ∖ Supp D` is the preimage
of the torus, `T(X, Supp D) ∩ U^ℶ` is the set where `0 < |T_1 ⋯ T_d| < 1` (2.1), so `H` preserves
`T(X, Supp D)` (Th Corollaire 3.27 (2)). It does not preserve supports, although the proof of Th
Corollaire 3.27 (2) says so: on `X = 𝔸¹_k` with `D` the origin, take the chart `γ = u` on `𝔾_{m,k}`,
the parameter `u − 1` at the point `u = 1` shifted to the unit `u`, and `y` the trivial point of `u = 1`;
`u − 1` has the coefficients `u − 1` and `u`, so `|u − 1|(H(t, y)) = t`, and for `0 < t < 1` the support
of `H(t, y)` is the generic point. The skeleton: a monomial point `Mon(η, α)` of a chart maps under `γ^ℶ`
to the toric monomial point with the same weights, admissible expansions at `γ(η)` staying admissible
at `η` (LocalUniformization §1.2), and `γ^ℶ` is injective on the preimage of the toric skeleton (Th
Proposition 3.7); the toric `H(1, ·)` keeps `|T_i|`
for the `i` with `T_i` vanishing at the centre and moves the centre to the stratum point generizing it,
which are the cell and the coordinates of `ρ_{X°,D}` (5.3). Homotopy type: `x ↦ (x^{1/v_x(𝔞)}, v_x(𝔞))`
is also a homeomorphism `T(X, Supp D) ≅ S_𝔞 × (0, ∞)` (1.5, 1.6), and `S_𝔞 ≅ NL(X, Supp D)` (2.3); Fa
Remark (3.18) asks for `X` separated only to identify `NL` with `T_𝔛` (2.7). Modifications:
`T(X_j, f_j⁻¹(Y)) ≅ T(X, Y)` (2.2), and the third bullet applies to the `X_j`, of finite type over `k`.
Compactifications: `T(X_j, Supp D_j)` is the link at infinity of `X ⊆ X_j`, homeomorphic to
`X^an ∖ i_X(X^ℶ)` (2.5), which does not depend on `j`. *Needs:* 1.2–1.7, 2.1–2.3, 2.5, 5.1–5.3;
SchemeAndStackFoundations §§0.21, 4.17; ToroidalEmbeddings §9.2; LocalUniformization §1.2;
RestrictedPowerSeries §1.1; TropicalAndBerkovichArithmetic §§0.15, 0.17, 0.18, 0.21, 0.22.

**Checks.**
- `X = 𝔸²_k`, `D = V(u)`, and `y` the monomial point at `(0, 1)` in the parameters `(u, w − 1)` with
  weights `(1, 1)`. The chart is `γ = (u, w)` on `{w ≠ 0}`, and `w − 1 = T_2 − 1` gives
  `a_0 = T_2 − 1`, `a_{(0,1)} = T_2`, so `|w − 1|(H(t, y)) = max(e^{−1}, t)` and `|u|(H(t, y)) = e^{−1}` for all
  `t`; the centre stays `(0, 1)` for `t < 1`, and `H(1, y) = e^{−ord_u} = ρ(y)`, the vertex of
  `|Δ(D)| × (0, ∞)` at height `1`. `|Δ(D)|` is a point and `T(X, Supp D)` is contractible.
- `X = 𝔾_{m,k}` in `X_1 = ℙ¹_k`, `D_1 = {0} + {∞}`: `|Δ(D_1)|` is two points, and `T(ℙ¹, {0, ∞})` is two
  disjoint open intervals, the points `|u| = r` and `|u⁻¹| = r`, `0 < r < 1`.
- `X = 𝔸²_k` in `ℙ²_k` (boundary a line, `|Δ|` a point) and in `ℙ¹_k × ℙ¹_k` (two lines meeting once, `|Δ|`
  a segment): both are contractible, as Th Théorème 4.10 requires.
- `X = 𝔸²_k`, `Y` the origin: the blow-up of the origin has `|Δ|` a point; blowing up a point of the
  exceptional curve gives two curves meeting once, `|Δ|` a segment; both have the homotopy type of
  `T(𝔸², 0)`, which is contractible.
- `Supp D = ∅`: `T(X, ∅) = ∅` (2.1) and `|Δ(D)| = ∅` (5.1).
- Perfectness enters through the charts: for `a ∈ k ∖ k^p` the divisor `V(t^p − a)` on `𝔸¹_k` is strict
  normal crossings with no étale chart over `k` (ToroidalEmbeddings §9.2, Checks), although there
  `T(𝔸¹, V(t^p − a))` is an open interval and `|Δ|` a point.

### Examples

The order dependence of the incidence complex of a chain of three curves; the circle dual complex of
two curves meeting twice and its barycentric subdivision; the skeleton of the annulus model and its
retraction; the monomial points of `𝔸²` and their divisorial rational points; the limit description of the
valuative slice of `𝔸²` at the origin; Thuillier's contraction of `T(𝔸², V(u))` onto the ray of `ord_u`.

### Dependencies

Layers 1–4; SchemeAndStackFoundations §§0.21, 4.11, 4.12, 4.17; ConeComplexesAndSubdivisions §§1.1–1.3, 3.3,
5.1; ToroidalEmbeddings §§2.3, 3.4, 6.1–6.3, 9.2; LocalUniformization §§1.1, 1.2, 2.2, 2.5, 6.3;
RestrictedPowerSeries §1.1; TropicalAndBerkovichArithmetic §§0.15, 0.17, 0.18, 0.21, 0.22;
ResolutionOfSingularitiesCharacteristicZero §§7.5, 7.7; Mathlib `SSet`, `SimplexCategory`; Tau Ceti
`AlgebraicGeometry.Scheme.IdealSheafData.blowup`.

## Downstream consumers

- Roadmaps on semistable reduction and toroidal models use the dual complexes of strict normal crossings
  divisors on excellent schemes, the skeleta of models over a complete discrete valuation ring and their
  retractions (Layer 5, with 2.4).
- Roadmaps on skeleta of toroidal embeddings and on homotopy types of Berkovich spaces use `X^ℶ`, the
  punctured tube and its invariance with their analytic structure (Layers 1–2, 2.7), the skeleton of a
  pair (5.2–5.3), into which the cone complex of a toroidal embedding maps, and the contraction of a
  punctured tube onto it with the homotopy types of punctured tubes, normalized links and dual
  complexes (5.8).
- Roadmaps that build modifications of a scheme through the valuations centred in a closed subset use
  the normalized link, its compactness and the integral-closure criterion (2.3, 3.3), and the limit
  theorem (5.6).
- Valuative multiplier ideals and log discrepancies (JM §§5–7, BdFFU §§3–5), weight functions and the
  Kontsevich–Soibelman skeleton (MN §§4–6), pluripotential theory over a trivially valued field (BJ
  §§3–4) and non-archimedean Monge–Ampère theory (BFJ16 §§4–8) use the spaces of Layers 1–2, the
  functions of Layer 4 and the retractions of Layer 5.

## Scope and ownership

**Owned here.** The space `X^ℶ` of centred seminorms of a locally Noetherian scheme with its topology,
centre and support maps, functoriality, scaling action and values of ideals (Layer 1); tubes, punctured
tubes, normalized links and their slices, invariance under modifications, generic fibres of models over a
complete discrete valuation ring as slices, links at infinity and at closed points, de Felipe's map
from the Zariski–Riemann space and its Hausdorff quotient at a normal surface point, and the analytic
structure over a trivially valued field with the normalized spaces of special formal schemes (Layer
2); divisorial points in the senses of the sources, functions of
ideals and of vertical fractional ideals, and the integral-closure criterion on the punctured tube (Layer
3); functions of ideals cosupported in the centre, flag ideals and piecewise linear functions, model
functions of algebraic models, and the density theorems (Layer 4); dual complexes and cone complexes of
strict normal crossings divisors on Noetherian schemes, the skeleton of a pair with its retraction, log
resolutions of a pair, the limit theorems, and Thuillier's contraction of the punctured tube of a strict
normal crossings divisor over a perfect field onto its skeleton with the homotopy types it gives (Layer
5). The dual and cone complexes, the monomial points
and the blow-ups of strata are also planned, for normal crossing divisors on smooth varieties over a
field, by LogCalabiYauPairs, and the cone complexes and the blow-ups of strata, for regular schemes with
a strict normal crossings divisor, by ToroidalEmbeddings (both compared below). The carrier is stated
for locally Noetherian schemes because its construction and topology are affine-local and use only
Noetherianity; the trivially valued and discretely valued settings of the sources are its instances
(1.7, 2.4).

**Stated by other roadmaps and imported.** The Berkovich spectrum of a normed ring with its topology,
compactness and pull-back, completed residue fields, affinoid algebras and their scalar extension,
affinoid domains, analytic spaces and analytification: TropicalAndBerkovichArithmetic §§0.1, 0.3,
0.7–0.9, 0.15, 0.17–0.22. Multiplicativity of the Gauss norm: RestrictedPowerSeries §1.1. Valuative points and the space of
valuation rings with a centre: AdicCoefficientsAndComparisonsPartII §§1.3, 1.7. Composites and
coarsening chains of valuations: LocalFieldsRamificationPartII §§5.1–5.2. Integral closure, persistence,
localization, discrete valuation rings over a Noetherian domain, the valuative criterion, values on
ideals, the dimension formula, analytic unramifiedness of Nagata local domains, Rees valuations and
divisorial valuations with respect to a Noetherian domain: IntegralClosureOfIdealsAndReductionsPartII
§§5.1, 5.2, 7.1, 7.3, 7.4, 8.1, 11.2, 12.1, 12.2, 12.7. `Suggested.lean` repeats, with the same bodies,
the two definitions `IsIntegralOverIdeal` and `idealIntegralClosure`, which
IntegralClosureOfIdealsAndReductions declares (its Conventions and §1.1) and
IntegralClosureOfIdealsAndReductionsPartII repeats in its Conventions, to state the criterion of 3.3.
Expansions with unit coefficients, monomial valuations of regular local rings in every residue
characteristic, the height bound of the Abhyankar inequality, monoidal transforms, quasi-monomial
valuations and their characterization on excellent regular `ℚ`-schemes: LocalUniformization §§0.3, 1.1,
1.2, 2.2, 2.5, 6.3. Cone complexes, their supports, slicing functions, star and barycentric subdivisions:
ConeComplexesAndSubdivisions §§1.1–1.3, 3.3, 5.1. The cone complex of a regular scheme with a strict
normal crossings divisor, as a toroidal scheme, and the blow-ups of the closures of its strata as star
and barycentric subdivisions, and toroidal embeddings over a field with étale charts:
ToroidalEmbeddings §§2.3, 3.4, 6.1–6.3, 9.2. Nagata and excellent schemes and
finiteness of normalization, modifications, domination by admissible blow-ups and Chow's lemma, strict
normal crossings divisors: SchemeAndStackFoundations §§0.20, 0.21, 4.11, 4.12, 4.17. Strong resolution and
principalization of Noetherian quasi-excellent `ℚ`-schemes: ResolutionOfSingularitiesCharacteristicZero
§§7.5, 7.7. Density of divisorial points over a trivially valued field for integral quasi-projective
varieties: ArakelovGeometryAndAbelianHeightsPartII §2.4.
Nagata compactification: EtaleCohomologyFoundations §G.2.

**Compared, not imported.** The description of the Berkovich space over `ℂ((t))` as the inverse limit
of the dual complexes of SNC models, within the hybrid analytic spaces of TropicalAndBerkovichArithmetic
§0.23, is the case of 5.6 for those models, through 2.4. The skeleta of semistable vertex sets of curves
over an algebraically closed complete nontrivially valued field and their retractions
(TropicalAndBerkovichArithmetic §§2.1, 2.7, 2.11) are another setting: 5.4 treats strict normal
crossings models over a complete discrete valuation ring, in every dimension. Formal
model functions and their density over every complete nontrivially valued rank-one field
(TropicalAndBerkovichArithmetic §§6.1, 6.4) contain the model functions of algebraic models of 4.3; each
density theorem is proved in its own roadmap and neither is restated. The power homeomorphism for curves
of genus at least one and their squares (ArakelovGeometryAndAbelianHeightsPartII §7.6 (1)) is, over a
trivially valued field, the scaling action of 1.5 there. The dual graph of a nodal curve (StableReduction
§1.4) is the dual complex of 5.1 in their common range. The good-reduction locus of AdicSpacesPartIII
§R2.8 is the adic form of 2.4. LogCalabiYauPairs §§3.1–3.3 plan the dual complex `𝒟(D)`, the cone complex
`Σ(D)`, the monomial valuations `v_{c,w}` and the blow-ups of strata for a normal crossing divisor,
possibly crossing itself, on a smooth variety over a field; for a divisor that is strict relative to the
field these are `|Δ(D)|`, `|Σ(Y, D)|`, `Mon` at integral weights (Checks of 5.1 and 5.2) and the second
bullet of 5.5. They are stated here as well because 5.4–5.6 need them on Noetherian schemes regular along
`D`, such as regular models over a complete discrete valuation ring and log resolutions of
quasi-excellent `ℚ`-schemes, which a roadmap over a field does not reach. ToroidalEmbeddings §§2.3,
3.4 give a regular `Y` with a strict normal crossings divisor `D` the cone complex of the toroidal scheme
`(Y, Y ∖ Supp D)`, which is `Σ(Y, D)`; 5.1 keeps the case of `Y` regular only along `Supp D`, where that
pair is toroidal only when `Y` is regular, and 5.5, whose `Y` is regular, imports the blow-ups of strata
from ToroidalEmbeddings §§6.2, 6.3 (above).
MultiplierIdealsOfPairsAndPointSeparation §9.10a takes the prime divisors over a normal variety in
characteristic zero as discrete valuation rings of its function field, with their discrepancies, and
defines log resolutions of a pair `(X, Δ)` with a `ℚ`-divisor `Δ`; the divisorial points of 3.1 are
points of `X^ℶ` for every locally Noetherian `X`, and the log resolutions of 5.5 principalize an ideal
on a quasi-excellent `ℚ`-scheme. These are different objects, and neither roadmap imports the other's.

**Already in the library.** Multiplicative ring seminorms (Mathlib `MulRingSeminorm`), the lattice
Stone–Weierstrass theorem (Mathlib `ContinuousMap.sublattice_closure_eq_top`), ideal sheaves, relative
normalization and the valuative criteria: Mathlib. Centres of valuations (`Valuation.centerIdeal`),
Berkovich spectra of seminormed rings, strict normal crossings divisors, formal schemes, blow-ups along
ideal sheaves with their exceptional divisors, normal and regular schemes, and finiteness of the
normalization of integral schemes with Japanese rings of sections: Tau Ceti. Normalized blow-ups enter
only as the normalization of a blow-up (3.2); their theory (universal property, Rees algebra
description, contracted ideals) has no owner and is not needed here.

**Outside this roadmap.**

- The skeleton and the contraction of a toric variety and of a toroidal embedding in general (Th §§2.1,
  3.3; 5.8 uses them only on the charts of a strict normal crossings divisor), the incidence complexes of
  normal crossings divisors that are not strict and their homotopy types (Th Définition et Proposition
  4.6, Corollaire 3.30; ACP Remark 6.1.6, Example 6.1.7, Proposition 6.2.6), 5.8 over an imperfect field,
  and the surface theory (Fa §§7–10; dF §§4, 5.2–5.3, Theorem B): a Part II roadmap built on this one,
  under the proposed name NormalizedLinksAndModelFunctionsPartII, which no roadmap states and on which
  nothing here depends; besides this roadmap it needs ToroidalEmbeddings.
- For pairs beyond those treated above: the comparison of slices of punctured tubes with the Berkovich
  spectra of complete Tate rings (DiamondsAndVStacks §D5.13, TropicalAndBerkovichArithmetic §0.28) and with
  the rank-one quotients of adic spaces (AdicSpacesPartIII §R2.3, TropicalAndBerkovichArithmetic §0.31); the
  asymptotic Samuel function on the punctured tube; the description of the functions of 4.1 by divisors on
  log resolutions for general pairs; the limit theorems outside quasi-excellent `ℚ`-schemes: the same
  proposed Part II.
- The structure sheaf of the normalized space (Fa §§4–6, beyond the statements of 2.7) and tubular descent of coherent sheaves (BBT
  Theorem 2.4.8); log discrepancies, weight functions and multiplier ideals (JM §§5–7; BdFFU §§3–5; MN
  §§4–6); test configurations and the interpretation of piecewise linear functions through them (BJ
  §§1.2–1.4, 2.2); the realization of subdivisions of a dual complex by blow-ups (BFJ16 Theorem 3.15):
  roadmaps on these subjects.
- Models of a function field as sets of local rings (EGA1 Chapitre I §8; ZS2 Chapter VI §17) and
  Zariski–Riemann spaces of valuation rings of every height (AdicCoefficientsAndComparisonsPartII Layer
  PA.1; ClassicalAdicEtaleCohomology §2.4); Berkovich spectra of Banach rings and general analytic spaces
  (TropicalAndBerkovichArithmetic Layer 0; AlgebraicModuliForArithmeticGeometry §7.10.2); model metrics,
  measures and local heights over nontrivially valued fields (TropicalAndBerkovichArithmetic Layer 6,
  ArithmeticDynamics).

## Exact supplier contracts

### From Mathlib

- `MulRingSeminorm`, `MulRingSeminorm.ext` (`Analysis/Normed/Unbundled/RingSeminorm.lean`): seminorms
  with `p(0) = 0`, `p(1) = 1`, multiplicativity and the triangle inequality; no non-archimedean axiom (it is
  proved in 1.1 from `p ≤ 1`).
- `ContinuousMap.sublattice_closure_eq_top` (`Topology/ContinuousMap/StoneWeierstrass.lean`): on a compact
  space, a nonempty set of real continuous functions closed under `⊓` and `⊔` and separating points
  strongly (`Set.SeparatesPointsStrongly`) is dense.
- `AlgebraicGeometry.Scheme.IdealSheafData` and its support `AlgebraicGeometry.Scheme.IdealSheafData.support`
  (`AlgebraicGeometry/IdealSheaf/Basic.lean`: compatible ideals of the rings of sections over affine opens,
  that is quasi-coherent ideal sheaves, with the closed set where they vanish);
  `AlgebraicGeometry.Scheme.fromSpecStalk` (`AlgebraicGeometry/Stalk.lean`: the canonical morphism
  `Spec 𝒪_{X,x} → X`); `AlgebraicGeometry.Scheme.Hom.normalization`
  (`AlgebraicGeometry/Normalization.lean`: the relative normalization of a quasi-compact quasi-separated
  morphism, used along the generic point of an integral scheme); `AlgebraicGeometry.Scheme.Hom.stalkMap`;
  `AlgebraicGeometry.IsOpenImmersion`, `AlgebraicGeometry.IsClosedImmersion`,
  `AlgebraicGeometry.IsAffineOpen`, `AlgebraicGeometry.IsLocallyNoetherian`.
- `AlgebraicGeometry.IsSeparated.eq_valuativeCriterion`,
  `AlgebraicGeometry.UniversallyClosed.eq_valuativeCriterion`,
  `AlgebraicGeometry.IsProper.eq_valuativeCriterion` (`AlgebraicGeometry/ValuativeCriterion.lean`): the
  valuative criteria, with uniqueness and existence of lifts of `Spec V → X` for valuation rings `V`.
- `AdicCompletion`, `IsDiscreteValuationRing`, `ValuationSubring`, `LocalSubring.exists_le_valuationSubring`,
  `Real.rpow`, `Topology.IsInducing`, `SSet`, `SimplexCategory`.
- `T2Quotient` (`Topology/Separation/Hausdorff.lean`: the largest Hausdorff quotient of a topological
  space) and `IsDiscreteValuationRing.TFAE` (`RingTheory/DiscreteValuationRing/TFAE.lean`: a Noetherian
  local domain that is not a field is a discrete valuation ring exactly when it is integrally closed with
  a unique nonzero prime, among other conditions), for 2.6.
- `Topology.IsQuotientMap.continuous_lift_prod_right` (`Topology/CompactOpen.lean`: for a quotient map
  `f : X₀ → X` and a locally compact `Y`, a map on `Y × X` is continuous when its composite with
  `id × f` is) and `Real.continuousAt_rpow_of_pos` (`Analysis/SpecialFunctions/Pow/Continuity.lean`:
  `(s, t) ↦ s^t` is continuous at every point with `t > 0`), for the joint continuity of 1.5 above.

### From Tau Ceti

- `Valuation.centerIdeal`, `Valuation.mem_centerIdeal`, `Valuation.isPrime_centerIdeal`
  (`TauCeti/RingTheory/Valuation/Center.lean`): for a valuation `w` on a ring `K` with an algebra map from
  `R` and `w ≤ 1` on `R`, the prime ideal of the `r` with `w(r) < 1`; applied with `R = K = A`.
- `AlgebraicGeometry.Scheme.IdealSheafData.blowup`,
  `AlgebraicGeometry.Scheme.IdealSheafData.isProper_blowupToBase`
  (`TauCeti/AlgebraicGeometry/Blowup/IdealSheaf.lean`) and
  `AlgebraicGeometry.Scheme.IdealSheafData.isEffectiveCartier_comap_blowupToBase`
  (`TauCeti/AlgebraicGeometry/Blowup/EffectiveCartier.lean`): the blow-up along an ideal sheaf, proper
  when the ideal is finitely generated on affine opens, on which the pulled-back ideal is effective
  Cartier.
- `TauCeti.Spectrum`, `TauCeti.Spectrum.instCompactSpace`, `TauCeti.Spectrum.instT2Space`,
  `TauCeti.Spectrum.comap` (`TauCeti/Analysis/Normed/Ring/BerkovichSpectrum.lean`): the Berkovich
  spectrum of a seminormed ring, the multiplicative seminorms bounded by the norm with the topology of
  pointwise convergence, compact and Hausdorff, and contravariant along bounded ring maps; used in 1.1
  for the trivial norm.
- `AlgebraicGeometry.Scheme.SNCData`, `AlgebraicGeometry.Scheme.SNCData.IsTransverse`,
  `AlgebraicGeometry.Scheme.IdealSheafData.IsStrictNormalCrossings`
  (`TauCeti/AlgebraicGeometry/NormalCrossings/Strict.lean`): a finite family of ideal sheaves whose
  nonempty partial intersections are regular of local codimension their number, and the divisor of such
  a family on a scheme regular along it; the strict normal crossings divisors of the Conventions.
- `TauCeti.FormalScheme`, `TauCeti.FormalScheme.IsNoetherian`
  (`TauCeti/AlgebraicGeometry/FormalScheme/Basic.lean`, `TauCeti/AlgebraicGeometry/FormalScheme/Noetherian.lean`):
  locally ringed spaces covered by formal spectra of complete adic rings with finitely generated ideals of
  definition, and the Noetherian ones; the carrier of the special formal schemes of 2.7.
- `TauCeti.AlgebraicGeometry.IsNormalScheme` (`TauCeti/AlgebraicGeometry/Scheme/Normal.lean`).
- `TauCeti.AlgebraicGeometry.IsRegular` (`TauCeti/AlgebraicGeometry/Scheme/Regular/Scheme.lean`): a
  locally Noetherian scheme whose local rings are regular; the regular schemes of 5.3–5.8 above.
- `TauCeti.AlgebraicGeometry.isFinite_fromNormalization_of_isJapanese`
  (`TauCeti/AlgebraicGeometry/Normalization/Finite.lean`): the normalization of an integral scheme whose
  rings of sections over nonempty affine opens are Japanese (for instance Nagata) is finite.

### From TauCetiRoadmap.TropicalAndBerkovichArithmetic

§0.1 (the spectrum of a normed ring as norm-dominated multiplicative seminorms), §0.3 (pointwise
topology), §§0.7–0.9 (compactness, Hausdorffness, pull-back), §0.15 (completed residue fields `H(x)`),
§0.17 (affinoid algebras at arbitrary radii over a possibly trivially valued field, and completed scalar
extension), §0.18 (base change of spectra along a complete valued extension), §0.19 (affinoid domains),
§0.20 (the affinoid structure sheaf), §0.21 (the category of `K`-analytic spaces, trivially valued and
non-strict ones included, with its morphisms), §0.22 (analytification of a scheme locally of finite type
over a complete non-archimedean field, the trivially valued one included, compatible with scalar
extension; Hausdorff and compact for proper `X`, the only case used here, separation being tested on chart
overlaps for `X` locally of finite type). For comparison only: §0.23, §§6.1, 6.4.

### From TauCetiRoadmap.IntegralClosureOfIdealsAndReductionsPartII

§5.1 (persistence `φ(Ī) ⊆ (IS)‾`), §5.2 (localization), §7.1 (a discrete valuation ring between a
Noetherian domain and its fraction field with given nonzero centre), §7.3 (c) (for Noetherian `R`,
`J ⊆ Ī` exactly when `JV ⊆ IV` for every map to a field or a discrete valuation ring), §7.4
(`v(Ī) = v(I)`), §8.1 (the dimension formula), §11.2 (d) (a Nagata Noetherian local domain is
analytically unramified), §12.1 (Rees valuations, (a) at `n = 1`), §12.2 (a) (existence for ideals in no
minimal prime), §12.7 (divisorial valuations with respect to a Noetherian domain; (a): essentially of
finite type over a locally analytically unramified ring).

### From TauCetiRoadmap.LocalUniformization

§0.3 (the Abhyankar inequality; a valuation dominating a Noetherian local domain has height at most its
dimension), §1.1 (expansions with unit coefficients over a subring), §1.2 (existence, uniqueness, centre, value group
and independence of parameters of the monomial valuations `val_{y,α}` of a Noetherian regular local ring,
`α ∈ ℝ_{≥0}^d`, every residue characteristic), §2.2 (monoidal transforms along primes generated by part of
a regular system of parameters are regular), §2.5 (quasi-monomial valuations), §6.3 (quasi-monomial
valuations on excellent regular `ℚ`-schemes).

### From TauCetiRoadmap.ConeComplexesAndSubdivisions

§§1.1–1.2 (cone complexes and their supports), §1.3 (slicing functions), §3.3 (star subdivisions), §5.1
(barycentric subdivisions, cones over chains of cells).

### From TauCetiRoadmap.ToroidalEmbeddings

§2.3 (a regular Noetherian scheme with a strict normal crossings divisor `D`, with the open complement of
`Supp D`, is a toroidal scheme), §3.4 (the cone complex of a toroidal scheme, a finite cone complex whose
zero cells are the generic points), §6.1 (on a regular toroidal scheme, the characteristic monoid at a
point is free on the classes of local equations of the boundary components through it), §6.2 (on a
regular toroidal scheme, the blow-up of the closure of a stratum of codimension at least two is the
modification of the star subdivision at the barycentre of its cone), §6.3 (on a regular toroidal scheme,
blowing up the strict transforms of the closures of the strata, in decreasing codimension, gives the
modification of the barycentric subdivision), §9.2 (toroidal embeddings over a field in Thuillier's
sense, with étale charts to toric varieties; simple ones have Zariski charts; over a perfect field the
complement of a strict normal crossings divisor on a smooth variety is one, by its Checks).

### From TauCetiRoadmap.SchemeAndStackFoundations

§0.20 (*IsNagata.of_finiteType*, *nagata_normalization_finite*: the normalization of an integral
Nagata scheme is finite), §0.21 (excellent schemes, stable under finite type, and Nagata), §4.11
(modifications), §4.12 (*modification_domination*: a modification of a Noetherian integral scheme that
is an isomorphism over a dense open `U` is dominated by a `U`-admissible blow-up; *chow_lemma*), §4.17
(`SNCData`, `IsStrictNormalCrossings`: components, strata regular of the right codimension, local equations
part of a regular system of parameters). For a Check only: §0.22 (a non-Japanese discrete valuation
ring).

### From TauCetiRoadmap.ResolutionOfSingularitiesCharacteristicZero

§7.5 (strong resolution of a generically reduced Noetherian quasi-excellent `ℚ`-scheme by blow-ups in
regular centres, projective, an isomorphism over the regular locus), §7.7 (principalization of a coherent
ideal nonzero at the generic points, by a projective modification with regular source, monomial ideal and
strict normal crossings support, an isomorphism off the zero locus of the ideal on a regular scheme).

### From TauCetiRoadmap.ArakelovGeometryAndAbelianHeightsPartII

§2.4 (density of the points `exp(−t·ord_E)`, `t > 0`, of divisorial valuations, and of the birational points,
in the analytification of a positive-dimensional integral quasi-projective variety over a trivially valued
field). For comparison only: §7.6 (1).

### From TauCetiRoadmap.AdicCoefficientsAndComparisonsPartII

§1.3 (valuative points of pointed schemes, quasi-compact and quasi-separated, and their centres),
§1.7 (the space `Val_K` of valuation rings of a field and its subset `Val_K(X)′` of rings with a centre
on `X`, compact in the constructible topology and so quasi-compact in the Zariski topology).

### From TauCetiRoadmap.RestrictedPowerSeries

§1.1 (the weighted Gauss norm on restricted power series, multiplicative when the coefficient norm is),
for the Gauss points of polydiscs in 5.8.

### From TauCetiRoadmap.LocalFieldsRamificationPartII

§§5.1–5.2 (composite valuations and the coarsening chain of a valuation ring of finite height).

### From TauCetiRoadmap.EtaleCohomologyFoundations

§G.2 (Nagata compactification of a separated morphism of finite type).

## References

- **Th**: Amaury Thuillier, *Géométrie toroïdale et géométrie analytique non archimédienne. Application
  au type d'homotopie de certains schémas formels*, manuscripta mathematica 123 (2007), 381–451.
- **Fa**: Lorenzo Fantini, *Normalized Berkovich spaces and surface singularities*, Transactions of the
  AMS 370 (2018), 7815–7859; arXiv:1412.4676v2, whose paragraph numbering is cited.
- **BBT**: Oren Ben-Bassat and Michael Temkin, *Berkovich spaces and tubular descent*, Advances in
  Mathematics 234 (2013), 217–238; arXiv:1201.4227v3.
- **dF**: Ana Belén de Felipe, *Topology of spaces of valuations and geometry of singularities*,
  Transactions of the AMS 371 (2019), 3593–3626; arXiv:1711.03909v1, whose numbering is cited.
- **BFJ08**: Sébastien Boucksom, Charles Favre and Mattias Jonsson, *Valuations and plurisubharmonic
  singularities*, Publications of the RIMS 44 (2008), 449–494; arXiv:math/0702487v2.
- **JM**: Mattias Jonsson and Mircea Mustaţă, *Valuations and asymptotic invariants for sequences of
  ideals*, Annales de l'Institut Fourier 62 (2012), 2145–2209; arXiv:1011.3699v3.
- **BdFFU**: Sébastien Boucksom, Tommaso de Fernex, Charles Favre and Stefano Urbinati, *Valuation spaces
  and multiplier ideals on singular varieties*, in Recent advances in algebraic geometry, LMS Lecture Note
  Series 417 (2015), 29–51; arXiv:1307.0227v1.
- **BJ**: Sébastien Boucksom and Mattias Jonsson, *Global pluripotential theory over a trivially valued
  field*, Annales de la Faculté des Sciences de Toulouse 31 (2022), 647–836; arXiv:1801.08229v4.
- **BFJ16**: Sébastien Boucksom, Charles Favre and Mattias Jonsson, *Singular semipositive metrics in
  non-Archimedean geometry*, Journal of Algebraic Geometry 25 (2016), 77–139; arXiv:1201.0187v2.
- **MN**: Mircea Mustaţă and Johannes Nicaise, *Weight functions on non-archimedean analytic spaces and
  the Kontsevich–Soibelman skeleton*, Algebraic Geometry 2 (2015), 365–404; arXiv:1212.6328v3.
- **HS**: Irena Swanson and Craig Huneke, *Integral Closure of Ideals, Rings, and Modules*, LMS Lecture
  Note Series 336, Cambridge University Press (2006); the online version, whose numbering is cited.
- **ACP**: Dan Abramovich, Lucia Caporaso and Sam Payne, *The tropicalization of the moduli space of
  curves*, Annales scientifiques de l'ÉNS 48 (2015), 765–809.
- **EGA1**: Alexander Grothendieck and Jean Dieudonné, *Éléments de géométrie algébrique I*, Publications
  mathématiques de l'IHÉS 4 (1960).
- **ZS2**: Oscar Zariski and Pierre Samuel, *Commutative Algebra*, volume II, Van Nostrand (1960).

The arXiv versions listed are the texts read; locators follow their numbering.
