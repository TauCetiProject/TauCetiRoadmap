# Roadmap: function spaces on domains and boundaries

**Summary.** Build the fractional Sobolev, Besov and Bessel potential spaces of a domain
`Ω ⊆ ℝ^d` and of its boundary, and the trace and extension theorems that connect them with the
spaces on `ℝ^d`. Tau Ceti has the integer-order spaces `W^{k,p}(Ω)`, the first-order trace on a
bounded Lipschitz domain with its kernel `W^{1,p}_0(Ω)`, and a first-order extension operator; the
spaces on `ℝ^d` and the interpolation methods are owned by other roadmaps. This roadmap owns what
lies between: the spaces of fractional order on domains and on boundaries, the exact range of the
trace, universal extension operators, and the spaces of Lions and Magenes that boundary-value
problems with rough data need.

The headline theorems are these.

- **Sobolev–Slobodeckij spaces.** For every `s > 0` and `1 ≤ p < ∞`, the space `W^{s,p}(Ω)` of
  `u ∈ W^{m,p}(Ω)`, `m = ⌊s⌋`, whose `m`-th derivatives have finite Gagliardo energy of order
  `s − m`, is a Banach space. On a bounded Lipschitz domain it is the space of restrictions of
  `W^{s,p}(ℝ^d) = B^s_{p,p}(ℝ^d)` for non-integer `s` (for `s > 1` when `1 < p < ∞`), and for
  `0 < s < 1` it embeds into `L^{dp/(d−sp)}(Ω)` when `sp < d` and compactly into `L^p(Ω)`. On the
  slit disk, `W^{1,p}(Ω) ⊄ W^{s,p}(Ω)` for `1 < p < ∞` and `1/p ≤ s < 1`.
- **Gagliardo's trace theorem.** On a bounded Lipschitz domain the trace maps `W^{1,p}(Ω)` onto
  `W^{1−1/p,p}(∂Ω)` with a bounded linear right inverse for `1 < p < ∞`; it maps `W^{1,1}(Ω)` onto
  `L¹(∂Ω)`, and `W^{1,∞}(Ω)` onto the Lipschitz functions on `∂Ω`. For `1 ≤ p < d` it maps
  `W^{1,p}(Ω)` into `L^{(d−1)p/(d−p)}(∂Ω)`.
- **The compact trace.** For `1 < p < ∞` and every `ε > 0`,
  `‖Tu‖^p_{L^p(∂Ω)} ≤ ε‖∇u‖^p_{L^p(Ω)} + C_ε‖u‖^p_{L^p(Ω)}`, and the trace
  `W^{1,p}(Ω) → L^p(∂Ω)` is compact; at `p = 1` the inequality fails, and for `d ≥ 2` so does
  compactness.
- **Higher-order traces.** On a bounded `C^{k,1}` domain and for `1 < p < ∞`, `m ≤ k + 1`, the
  normal derivatives `(∂_ν^j u|_{∂Ω})_{j<m}` map `W^{m,p}(Ω)` onto
  `∏_{j<m} W^{m−j−1/p,p}(∂Ω)` with a bounded linear right inverse and kernel `W^{m,p}_0(Ω)`.
- **Stein's extension operator.** On a bounded Lipschitz domain one linear operator extends
  `W^{k,p}(Ω)` boundedly into `W^{k,p}(ℝ^d)` for every `k ≥ 0` and `1 ≤ p ≤ ∞` at once.
- **Interpolation.** On bounded Lipschitz domains, `(L^p(Ω), W^{k,p}(Ω))_{θ,q} = B^{θk}_{p,q}(Ω)`
  for `1 ≤ p ≤ ∞` and `[L^p(Ω), W^{k,p}(Ω)]_θ = H^{θk,p}(Ω)` for `1 < p < ∞`; for `1 < p < ∞` the
  intrinsic space `W^{s,p}(Ω)` is the restriction space `B^s_{p,p}(Ω)` for every non-integer
  `s > 0`.
- **Lions–Magenes.** `C_c^∞(Ω)` is dense in `W^{s,p}(Ω)` exactly when `s ≤ 1/p`
  (`1 < p < ∞`, `0 < s < 1`); the space `H^{1/2}_{00}(Ω) = [L²(Ω), H¹₀(Ω)]_{1/2}` is strictly
  smaller than `H^{1/2}(Ω) = H^{1/2}_0(Ω)`; the Dirichlet problem on a bounded `C^{1,1}` domain has
  a unique very weak solution in `L²(Ω)` for boundary data in `H^{−1/2}(∂Ω)`, which lies in
  `H^{1/2}(Ω)` for data in `L²(∂Ω)`.
- **Besov and Bessel spaces on Lipschitz domains.** Rychkov's universal extension operator makes
  the restriction spaces `B^s_{p,q}(Ω)` and `H^{s,p}(Ω)`, `s ∈ ℝ`, retracts of the spaces on `ℝ^d`;
  hence their interpolation, the duality `H^s(Ω)* = H̃^{−s}(Ω)`, and the trace of
  `B^s_{p,q}(Ω)` onto `B^{s−1/p}_{p,q}(∂Ω)` for `1/p < s < 1 + 1/p`.
- **Rough domains.** Jones' extension theorem: on an `(ε, δ)` domain whose components are not too
  small, `W^{k,p}(Ω)` extends to `W^{k,p}(ℝ^d)` for every `k ≥ 1` and `1 ≤ p ≤ ∞`. The outward cusp
  `{(y, x) : 0 < y < 1, |x| < y^β}`, `β > 1`, admits no extension operator on `W^{1,p}` for
  `1 ≤ p < (d − 1)β + 1`.

The roadmap rests on the [PDE](../PDE/README.md) roadmap, for Lipschitz and `C^{1,1}` domains,
the surface measure, the first-order trace, extension and Rellich theorems, and the Besov spaces
and Littlewood–Paley theory of `ℝ^d`; on
[OperatorsOnBochnerSpaces](../OperatorsOnBochnerSpaces/README.md), for the fractional Sobolev space
of order `0 < s < 1` on an open set; on
[PseudodifferentialOperators](../PseudodifferentialOperators/README.md), for the interpolation of
the Bessel scale of `ℝ^d`; and on
[BoundaryIntegralEquationsAndBoundaryElements](../BoundaryIntegralEquationsAndBoundaryElements/README.md),
for the boundary spaces `H^s(∂Ω)`, `0 < s < 1`, their duals, the trace onto `H^{1/2}(∂Ω)` and the
normal. The other suppliers are listed with their contracts at the end.

Layer 1 builds the spaces `W^{s,p}(Ω)` and Layer 2 the spaces `W^{s,p}(∂Ω)` of order `0 < s < 1`.
Layers 3 and 4 prove Gagliardo's trace theorem and the compactness of the trace, and Layer 5 the
trace theorem of higher order on `C^{k,1}` domains. Layer 6 builds Stein's extension operator and
Layer 7 interpolates on Lipschitz domains with it. Layer 8 treats the spaces of Lions and Magenes
and very weak solutions. Layer 9 builds Besov and Bessel potential spaces on Lipschitz domains with
Rychkov's operator, and Layer 10 extends beyond Lipschitz domains with Jones' theorem.

## Conventions

- **Space.** `d ≥ 1` is the dimension, `ℝ^d = ℝ × E` with `E` a real inner product space of
  dimension `d − 1`, as in PDE §1.6: in Lean the ambient space is `Ambient E = WithLp 2 (ℝ × E)`
  (`Ambient`), the space of Tau Ceti's Lipschitz domains and trace. Lebesgue measure is `volume`,
  balls are open, and `|·|` is the Euclidean norm.
- **Domains.** A **bounded Lipschitz domain** is a bounded open set satisfying PDE §1.6's predicate
  (Tau Ceti's `Set.IsLipschitzDomainWith L` with `Bornology.IsBounded`): at every boundary point,
  after a rigid motion, `Ω` is the region above the graph of an `L`-Lipschitz function inside a
  cylinder. It need not be connected. A **`C^{k,1}` domain**, `k ≥ 0`, is one whose chart graph
  functions are `C^k` with `L`-Lipschitz `k`-th derivative (`IsCkOneDomainWith`): PDE §1.6's
  Lipschitz domains for `k = 0`, PDE §9.1's `C^{1,1}` domains for `k = 1`, and
  EllipticSystemsAndElasticity §7.1's `C^{k,1}` domains for `k ≥ 2`. A **special Lipschitz domain**
  is `{(y, x) : y > φ(x)}` with `φ : E → ℝ` Lipschitz. `∂Ω` is the frontier, and for `x ∈ Ω`,
  `d(x) = dist(x, ∂Ω) = dist(x, ℝ^d ∖ Ω)` (in Lean `Metric.infEDist x Ωᶜ`).
- **Surface measure.** `σ` is PDE §1.6's surface measure, Mathlib's normalized Euclidean Hausdorff
  measure `μHE[d − 1]` restricted to `∂Ω` (`boundaryMeasure`, as in
  BoundaryIntegralEquationsAndBoundaryElements). `T` (or `u|_{∂Ω}`) is the trace of PDE §1.6,
  Tau Ceti's `W1p.frontierTrace`, defined for `1 ≤ p < ∞`.
- **Function spaces.** Functions are real-valued. `W^{k,p}(Ω)` is Tau Ceti's `Wkp volume Ω p k` with
  its norm, `W^{k,p}_0(Ω)` the closure of `C_c^∞(Ω)` in it (`Wkp0`), and `H^k_0 = W^{k,2}_0`. For
  `u ∈ W^{m,p}(Ω)`, `∇^m u` is the field of `m`-th weak derivatives (`∇^0 u = u`), in Lean the value
  for `m = 0` and `Wkp.iteratedGradient (m − 1) u` otherwise, with the operator norm of Tau Ceti's
  `IteratedGradient`.
- **Gagliardo energy.** For an open `U ⊆ ℝ^d`, `0 < τ < 1`, `1 ≤ p < ∞` and a field `f` on `U`,
  `[f]^p_{τ,p,U} = ∫_U ∫_U |f(x) − f(y)|^p / |x − y|^{d+τp} dx dy ∈ [0, ∞]`. It is
  OperatorsOnBochnerSpaces §6.3's energy, which Tau Ceti realises from revision `947c3088c0e` on
  as `TauCeti.slobodeckijEnergy (volume.restrict U) τ p f`; `Suggested.lean`, whose pin is older,
  states it through `slobodeckijEnergy`, a definition with the same body.
- **Fractional spaces on domains.** For `s = m + τ`, `m ∈ ℕ`, `0 < τ < 1`, `1 ≤ p < ∞`, `W^{s,p}(Ω)`
  is the space of `u ∈ W^{m,p}(Ω)` with `[∇^m u]_{τ,p,Ω} < ∞`, normed by
  `‖u‖_{W^{s,p}(Ω)} = ‖u‖_{W^{m,p}(Ω)} + [∇^m u]_{τ,p,Ω}`. For integer `s` it is `W^{s,p}(Ω)`.
  `W^{s,p}_0(Ω)` is the closure of `C_c^∞(Ω)` in `W^{s,p}(Ω)`, and `H^s_0(Ω) = W^{s,2}_0(Ω)`.
  `H^s(Ω)`, `s ∈ ℝ`, always denotes the restriction space `H^{s,2}(Ω)` below; on a bounded Lipschitz
  domain it is `W^{s,2}(Ω)` for every `s ≥ 0`, with equivalent norms (§1.2, §6.4, §7.3).
- **Spaces on the boundary.** For `0 < s < 1` and `1 ≤ p < ∞`, `W^{s,p}(∂Ω)` is the space of
  `g ∈ L^p(∂Ω, σ)` with boundary energy
  `[g]^p_{s,p,∂Ω} = ∫_{∂Ω} ∫_{∂Ω} |g(x) − g(y)|^p / |x − y|^{d−1+sp} dσ(x) dσ(y) < ∞`, normed by
  `‖g‖_{L^p(σ)} + [g]_{s,p,∂Ω}`; at `p = 2` it is BoundaryIntegralEquationsAndBoundaryElements'
  `boundarySobolev` with `k = d − 1`. Spaces of order `s ≥ 1` on the boundary are defined only on
  `C^{k,1}` domains, through charts (§5.1). `H^s(∂Ω)` is `W^{s,2}(∂Ω)`, here and in §5.1.
- **Spaces on `ℝ^d`.** `B^s_{p,q}(ℝ^d)` is PDE §7.2's Besov space, `H^{s,p}(ℝ^d)` Mathlib's Bessel
  potential space `BesselPotentialSpace`, and `W^{s,p}(ℝ^d)` the space above with `Ω = ℝ^d`.
  Mathlib's and PDE's spaces consist of complex-valued distributions; their real-valued elements are
  those equal to their complex conjugates, and the real-valued spaces are meant throughout. On
  `ℝ^d`, `W^{k,p} = H^{k,p}` for `1 < p < ∞` (PDE §1.3) and `W^{s,p} = B^s_{p,p}` for non-integer
  `s` (CA-D07).
- **Restriction spaces.** For a space `X(ℝ^d)` continuously embedded in the tempered
  distributions, `X(Ω)` is the quotient `X(ℝ^d)/X_{ℝ^d∖Ω}` by the closed subspace of the `U` with
  `⟨U, φ⟩ = 0` for every `φ ∈ C_c^∞(Ω)`, with the quotient norm `inf ‖U‖_{X(ℝ^d)}`; `U ↦ U|_Ω`
  identifies it with a space of distributions on `Ω`, the restrictions. `B^s_{p,q}(Ω)` and
  `H^{s,p}(Ω)` are always meant in this sense. `H̃^s(Ω)` is the closure of `C_c^∞(Ω)` in
  `H^s(ℝ^d)`.
- **Interpolation.** `(X₀, X₁)_{θ,q}` and `[X₀, X₁]_θ` are the real (K-method) and complex
  interpolation spaces of NoncommutativeIntegration §2.4 and §2.3, for `0 < θ < 1` and `1 ≤ q ≤ ∞`.
- **Exponents.** `p′ = p/(p − 1)` is the dual exponent, `p* = dp/(d − p)` for `p < d`, and
  `p^♯ = (d − 1)p/(d − p)` the trace exponent for `p < d`.
- **Reused letters.** `σ` is the surface measure; `τ` is a fractional order in `(0, 1)`; `θ` is an
  interpolation parameter, except where it is an angle (the slit disk, the circle and the disk); `ν`
  is the outer unit normal (BoundaryIntegralEquationsAndBoundaryElements §1.4); `ψ` is Stein's
  function in Layer 6 and a cutoff elsewhere; `ε` is a small constant, and in Layer 10 also the
  parameter of an `(ε, δ)` domain; `δ` is the regularized distance in Layer 6 and the scale of an
  `(ε, δ)` domain in Layer 10; `β` is the exponent of the cusp in §10.3 and a Robin coefficient in
  §4.3; `N` is the normal field of §5.1, the overlap number of §6.1 and a decay order in §6.2 and
  §6.3; `M` is the maximal function in §9.1, the shift of §7.3 and a constant depending on `L` in
  §10.1; and `κ` is the number of vanishing moments in Layer 9. `E` is the space with `ℝ^d = ℝ × E`,
  and in §1.2 also an extension operator.
- **Constants** depend only on the data listed with them and are quantified before the functions.

## Layer 1: Sobolev–Slobodeckij spaces on open sets

### 1.1 The spaces `W^{s,p}(Ω)`

Define `W^{s,p}(Ω)` for every open `Ω ⊆ ℝ^d`, `s > 0` and `1 ≤ p < ∞` as in the Conventions
(`fractionalSobolevSet`, and `higherFractionalSobolevSet` for `s > 1`). By OperatorsOnBochnerSpaces
§6.3, applied with `X = ℝ` and, for `m ≥ 1`, with `X` the space of `m`-th derivatives (Tau Ceti's
`IteratedGradient`, with its operator norm), the energy depends only on the `L^p` class, it is a
seminorm on the classes of finite energy, and those classes form a Banach space under
`‖f‖_{L^p} + [f]_{τ,p,Ω}`. So `W^{s,p}(Ω)` is a subspace of `W^{m,p}(Ω)` and `‖·‖_{W^{s,p}(Ω)}` is a
norm. For `0 < s < 1` the map `u ↦ u` is an isometric isomorphism from `W^{s,p}(Ω)` onto
OperatorsOnBochnerSpaces §6.3's space, which Tau Ceti realises from revision `947c3088c0e` on as
`TauCeti.FractionalSobolev ℝ ℝ (volume.restrict Ω) s p`; Lean states the space through
`slobodeckijEnergy` (Conventions). Prove:

- **Completeness of every order.** `W^{s,p}(Ω)` is a Banach space: if `(u_n)` is Cauchy in it, then
  `u_n → u` in `W^{m,p}(Ω)` and `∇^m u_n → f` in OperatorsOnBochnerSpaces §6.3's space; both
  convergences hold in `L^p`, so `f = ∇^m u` almost everywhere, `u ∈ W^{s,p}(Ω)` and `u_n → u` in
  `W^{s,p}(Ω)`.
- **Restriction and localization.** For open `U ⊆ Ω`, restriction maps `W^{s,p}(Ω)` into
  `W^{s,p}(U)` with norm at most `1`. For `0 < s < 1`, multiplication by a bounded `K`-Lipschitz
  function `χ` is bounded on `W^{s,p}(Ω)` for every open `Ω`, by
  `|χ(x)f(x) − χ(y)f(y)| ≤ |χ(x)||f(x) − f(y)| + |χ(x) − χ(y)||f(y)|` and
  `∫_{ℝ^d} min(K|h|, 2‖χ‖_∞)^p |h|^{−d−sp} dh < ∞`; for `s > 1` see §1.3.
- **Changes of variables.** For `0 < s < 1`, if `Φ : Ω → Ω′` is bi-Lipschitz with constant `K`,
  then `u ↦ u ∘ Φ` is an isomorphism from `W^{s,p}(Ω′)` onto `W^{s,p}(Ω)` with norm depending only
  on `d, s, p, K`, by the change of variables formula for the Lipschitz maps `Φ` and `Φ⁻¹`, whose
  Jacobians lie between `K^{−d}` and `K^d`.

**Checks.**

- **Scaling.** For `u_λ(x) = u(λx)` on `ℝ^d`, `[u_λ]^p_{τ,p} = λ^{τp−d}[u]^p_{τ,p}`: the exponent
  `d + τp` is the one for which the energy has the scaling of `‖∇^τ u‖^p_p`; with `(d + τ)p` in its
  place the factor would be `λ^{(d+τ)p − 2d}`, and the two agree only for `p = 1`.
- **Jumps.** On `Ω = (0, 1)`, the indicator `u` of `(0, 1/2)` has
  `[u]^p_{s,p} = 2∫_0^{1/2}∫_{1/2}^1 (y − x)^{−1−sp} dy dx`, and the inner integral is
  `((1/2 − x)^{−sp} − (1 − x)^{−sp})/(sp)`, integrable in `x` exactly when `sp < 1`. So
  `u ∈ W^{s,p}(0, 1)` if and only if `s < 1/p`; at `p = 2` the threshold is `s = 1/2`.
- **Constants.** On a bounded `Ω` every constant lies in `W^{s,p}(Ω)` with energy `0`; on `ℝ^d` the
  only constant in `L^p` is `0`.

*Needs:* OperatorsOnBochnerSpaces §6.3; Tau Ceti's `Wkp`, `Wkp.value`, `Wkp.iteratedGradient`,
`Wkp.restrictL`, `IteratedGradient`; Mathlib's change of variables
(`MeasureTheory.lintegral_image_eq_lintegral_abs_det_fderiv_mul`, with Rademacher's theorem for
Lipschitz maps).

### 1.2 Extension of order `0 < s < 1` and the restriction spaces

Prove `exists_extension_slobodeckij`: on a bounded Lipschitz domain, for `0 < s < 1` and
`1 ≤ p < ∞`, there is a bounded linear operator `E : L^p(Ω) → L^p(ℝ^d)` with `(Eu)|_Ω = u` and
`‖Eu‖_{W^{s,p}(ℝ^d)} ≤ C‖u‖_{W^{s,p}(Ω)}` for every `u ∈ W^{s,p}(Ω)`, `C` depending on `d, s, p` and
the chart data (Di Nezza–Palatucci–Valdinoci, Theorem 5.4).

*Route.*
1. A function of `W^{s,p}(Ω)` supported in a compact subset `K` of `Ω` extends by zero to
   `W^{s,p}(ℝ^d)`, with norm depending on `dist(K, ∂Ω)` (their Lemma 5.1).
2. In the half-space `{y > 0}`, even reflection `u(−y, x) = u(y, x)` is bounded from `W^{s,p}` of
   the half-space to `W^{s,p}(ℝ^d)` (their Lemma 5.2), since
   `|(y, x) − (−y′, x′)| ≥ |(y, x) − (y′, x′)|` for `y, y′ > 0`.
3. In a chart, the map `(y, x) ↦ (y − φ(x), x)` is bi-Lipschitz and takes the domain above the
   graph of `φ` to the half-space; §1.1's change of variables carries step 2 to the chart.
4. Glue with §1.1's localization and a smooth partition of unity subordinate to PDE §1.6's charts
   (Tau Ceti's `Set.IsLipschitzDomainWith.exists_contDiff_partitionOfUnity`).

Deduce, for `0 < s < 1`, `1 ≤ p < ∞` and bounded Lipschitz `Ω`:

- `W^{s,p}(Ω)` is the restriction space of `W^{s,p}(ℝ^d)`, with equivalent norms, and so of
  `B^s_{p,p}(ℝ^d)` by CA-D07; at `p = 2` it is the restriction space `H^s(Ω)` of Mathlib's
  `H^{s,2}`, since `B^s_{2,2} = H^{s,2}` on `ℝ^d` (PDE §7.2).
- **Density.** The restrictions to `Ω` of functions in `C_c^∞(ℝ^d)` are dense in `W^{s,p}(Ω)`, as
  `C_c^∞(ℝ^d)` is dense in `W^{s,p}(ℝ^d)` (Di Nezza–Palatucci–Valdinoci, Theorem 2.4, by
  truncation and mollification).

**Checks.**

- The operator acts on all of `L^p(Ω)`: steps 1–4 are cutoffs, reflections and changes of
  variables, each bounded on `L^p`, so `E` is also bounded `L^p(Ω) → L^p(ℝ^d)`.
- Extension by zero is not such an operator: on `Ω = (0, 1)` it takes `u = 1`, of energy `0`, to
  the indicator of `(0, 1)`, of finite energy only for `sp < 1` (§1.1's jump check), while step 2's
  reflection with a cutoff takes it to a smooth function.

*Needs:* §1.1; PDE §1.6 (the charts) and §7.2; ClassicalApproximationSpaces CA-D07; Tau Ceti's
`Set.IsLipschitzDomainWith.exists_contDiff_partitionOfUnity`.

### 1.3 Embeddings and compactness

Prove, for `1 ≤ p < ∞`, and for `0 < s < s′ < 1` except where an item says otherwise:

- **Monotonicity.** On every open `Ω`, `‖u‖_{W^{s,p}(Ω)} ≤ C‖u‖_{W^{s′,p}(Ω)}`, `C` depending on
  `d, s, s′, p` (Di Nezza–Palatucci–Valdinoci, Proposition 2.1): split the energy into
  `|x − y| < 1`, where `|x − y|^{−d−sp} ≤ |x − y|^{−d−s′p}`, and `|x − y| ≥ 1`, where it is at most
  `2^p ∫|u|^p ∫_{|h|≥1}|h|^{−d−sp}`.
- **First order.** On `ℝ^d`, on a half-space and on a bounded Lipschitz domain,
  `W^{1,p}(Ω) ⊆ W^{s,p}(Ω)` with `‖u‖_{W^{s,p}(Ω)} ≤ C‖u‖_{W^{1,p}(Ω)}` (their Proposition 2.2;
  `w1p_value_mem_fractionalSobolevSet` states the bounded Lipschitz case): extend by even reflection
  (Tau Ceti's `W1p.extendByReflectionL`) or by PDE §1.6 and use
  `∫|u(x + h) − u(x)|^p dx ≤ |h|^p‖∇u‖^p_p` on `ℝ^d`.
- **Multipliers of higher order.** On the same three kinds of domain and for `s > 1`,
  multiplication by a smooth function `χ` that is bounded with all its derivatives of order at most
  `m + 1` is bounded on `W^{s,p}(Ω)`: by Leibniz's rule, `∇^m(χu)` is `χ∇^m u` plus terms
  `∇^j χ ⊗ ∇^{m−j}u`, `j ≥ 1`, whose energy the first-order embedding bounds by
  `C‖∇^{m−j}u‖_{W^{1,p}(Ω)}`, and §1.1 treats `χ∇^m u`.
- **The slit disk.** On `Ω = B(0, 1) ∖ ([0, 1) × {0}) ⊆ ℝ²`, for `1 < p < ∞` and `1/p ≤ s < 1`, some
  `u ∈ W^{1,p}(Ω)` is not in `W^{s,p}(Ω)` (`exists_notMem_fractionalSobolevSet_slitDisk`), so the
  first-order embedding needs the Lipschitz hypothesis. Route: take `u = θχ` with the angle
  `θ ∈ (0, 2π)` and a cutoff `χ ∈ C_c^∞(B(0, 1) ∖ {0})` equal to `1` on `[1/8, 3/8] × [−1/8, 1/8]`.
  Then `u ∈ W^{1,p}(Ω)` for every `p ∈ [1, ∞]`, since `|∇θ| = 1/r` is bounded on the support of `χ`,
  while pairs `(x₁, a)`, `(x₂, −b)` in that square on the two sides of the slit, where `u` takes
  values near `0` and near `2π`, contribute at least
  `c∫_0^{1/8}∫_0^{1/8}∫_{|h|<1/8}(h² + (a + b)²)^{−(2+sp)/2} dh da db ≥ c′∫_0^{1/8} r^{−sp} dr` to
  the energy, `h = x₁ − x₂`.
- **Fractional Sobolev inequality.** For `sp < d` and `p*_s = dp/(d − sp)`:
  `‖u‖_{L^{p*_s}(ℝ^d)} ≤ C[u]_{s,p,ℝ^d}` for `u ∈ W^{s,p}(ℝ^d)` (their Theorem 6.5), and on a
  bounded Lipschitz domain `‖u‖_{L^q(Ω)} ≤ C‖u‖_{W^{s,p}(Ω)}` for `1 ≤ q ≤ p*_s` (their
  Theorem 6.7, through §1.2; `eLpNorm_le_slobodeckij` states `q = p*_s`). For `sp = d` the embedding
  holds into every `L^q(Ω)`, `q < ∞`, and for `sp > d` into the Hölder space `C^{0,α}(Ω̄)`,
  `α = s − d/p` (their Theorems 6.10 and 8.2).
- **Compactness.** On a bounded Lipschitz domain the inclusion `W^{s,p}(Ω) → L^q(Ω)` is compact for
  `1 ≤ q < p*_s` (`q < ∞` when `sp ≥ d`) (their Theorem 7.1 and Corollary 7.2;
  `isCompact_closure_slobodeckij_ball` states `q = p`). Route: by §1.2
  reduce to functions on `ℝ^d` supported in a fixed ball; the averaged translation estimate
  `⨍_{|h|<r}‖u(· + h) − u‖^p_p dh ≤ C r^{sp}[u]^p_{s,p}` makes mollification at scale `r` converge
  uniformly on the unit ball of `W^{s,p}`, and the mollified family is bounded and equicontinuous,
  hence totally bounded by the Arzelà–Ascoli theorem; interpolate with the Sobolev inequality for
  `q > p`.

**Checks.**

- **Higher-order multipliers need the domain.** On `Ω = (−1, 0) ∪ (0, 1)` and for `s = 1 + τ`,
  `τp ≥ 1`, the function `u = 1_{(0,1)}` has `u′ = 0`, so `u ∈ W^{s,p}(Ω)`. For `χ ∈ C_c^∞(ℝ)`
  equal to `x` on `[−1, 1]`, `(χu)′ = 1_{(0,1)}` on `Ω` has energy
  `2∫_{−1}^0∫_0^1 (y − x)^{−1−τp} dy dx`, whose inner integral `((−x)^{−τp} − (1 − x)^{−τp})/(τp)`
  is not integrable at `x = 0`; so `χu ∉ W^{s,p}(Ω)`.
- **Sharpness of `p*_s`.** On `ℝ^d`, `u_λ(x) = λ^{(d−sp)/p}u(λx)` has `[u_λ]_{s,p} = [u]_{s,p}` and
  `‖u_λ‖_q = λ^{(d−sp)/p − d/q}‖u‖_q`, bounded in `λ` only for `q = p*_s`.

*Needs:* §1.1, §1.2; PDE §1.6 (the extension operator of `W^{1,p}`); Tau Ceti's
`W1p.extendByReflectionL`; Mathlib's Arzelà–Ascoli theorem
(`BoundedContinuousFunction.arzela_ascoli`).

### Dependencies

PDE §1.6 and §7.2; ClassicalApproximationSpaces CA-D07; OperatorsOnBochnerSpaces §6.3; Tau Ceti's
`Wkp` spaces, restriction, the reflection extension and the partition of unity of a bounded
Lipschitz domain; Mathlib's Lebesgue integral, change of variables and the Arzelà–Ascoli theorem.

## Layer 2: spaces on Lipschitz boundaries

Throughout this layer `Ω` is a bounded Lipschitz domain, `d ≥ 2`, `0 < s < 1` and `1 ≤ p < ∞`. The
boundary `∂Ω` with the Euclidean distance and `σ` is a compact metric measure space of dimension
`d − 1`: `c r^{d−1} ≤ σ(B(x, r) ∩ ∂Ω) ≤ C r^{d−1}` for `x ∈ ∂Ω` and `r ≤ diam Ω`.

### 2.1 The boundary energy and `W^{s,p}(∂Ω)`

Define the boundary energy `[g]^p_{s,p,∂Ω}` and `W^{s,p}(∂Ω)` as in the Conventions
(`boundaryEnergy`, `boundarySobolevSet`). Prove:

- **Banach space.** The energy depends only on the `σ`-class of `g`, satisfies Minkowski's
  inequality (`boundaryEnergy_add_rpow_le`), and `W^{s,p}(∂Ω)` with
  `‖g‖_{W^{s,p}(∂Ω)} = ‖g‖_{L^p(σ)} + [g]_{s,p,∂Ω}` is a Banach space: a Cauchy sequence converges
  in `L^p(σ)`, and by Fatou's lemma along a `σ`-almost everywhere convergent subsequence its limit
  has finite energy and is its limit in `W^{s,p}(∂Ω)`.
- **Agreement at `p = 2`.** `[g]²_{s,2,∂Ω}` is BoundaryIntegralEquationsAndBoundaryElements'
  `slobodeckijEnergy σ (d − 1) s g`, so `W^{s,2}(∂Ω)` is its `boundarySobolev σ (d − 1) s`, with
  norm equivalent to `(‖g‖²_{L²(σ)} + [g]²_{s,2,∂Ω})^{1/2}` since
  `(a + b)/√2 ≤ (a² + b²)^{1/2} ≤ a + b`; in particular `H^{1/2}(∂Ω)` is
  BoundaryIntegralEquationsAndBoundaryElements §1.1's space at `s = 1/2`.
- **Lipschitz functions.** Multiplication by a Lipschitz function `χ` on `∂Ω` is bounded on
  `W^{s,p}(∂Ω)`, with norm at most `C(‖χ‖_∞ + Lip(χ))`; every Lipschitz function on `∂Ω` lies in
  `W^{s,p}(∂Ω)`, since `∫_{∂Ω}|x − y|^{p−(d−1)−sp} dσ(y) < ∞` by the upper bound on `σ`.

**Checks.**

- At a point of a flat piece of `∂Ω` the kernel `|x − y|^{−(d−1)−sp}` has the exponent of
  dimension `d − 1`: on the hyperplane `ℝ^{d−1}` the energy is §1.1's energy of `ℝ^{d−1}`, and with
  the exponent `d + sp` of `ℝ^d` a smooth function with compact support and nonzero gradient on a
  hyperplane piece would have infinite energy for `s ≥ 1 − 1/p`, since `∫_{|h|<1}|h|^{p−d−sp} dh`
  over `ℝ^{d−1}` is finite only for `p − d − sp > −(d − 1)`, that is `s < 1 − 1/p`.
- In dimension `d = 2` with `Ω` the unit disk, `∂Ω` is the circle and `σ` arc length;
  `g = 1_{arc}` for an arc lies in `W^{s,p}(∂Ω)` exactly when `sp < 1`, as for §1.1's jump.

*Needs:* §1.1; PDE §1.6 (the surface measure and its chart formula, Tau Ceti's
`Set.IsLipschitzChartWith.lintegral_frontier_inter_eq`);
BoundaryIntegralEquationsAndBoundaryElements §1.1; Mathlib's Fatou lemma
(`MeasureTheory.lintegral_liminf_le`) and Minkowski's inequality (`MeasureTheory.eLpNorm_add_le`).

### 2.2 Charts

For a chart `(e, φ, a, b)` of PDE §1.6 at a boundary point and a cutoff `χ` supported in its
cylinder, write `g_χ(x) = (χg)(e⁻¹(φ(x), x))` for `x ∈ E = ℝ^{d−1}`. Prove:

- **Chart description.** `g ∈ W^{s,p}(∂Ω)` if and only if `g_χ ∈ W^{s,p}(ℝ^{d−1})` for every chart
  and cutoff of a partition of unity subordinate to PDE §1.6's charts, and `‖g‖_{W^{s,p}(∂Ω)}` is
  equivalent to `Σ_i ‖g_{χ_i}‖_{W^{s,p}(ℝ^{d−1})}` (Grisvard, §1.3.3; Nečas, Chapter 2; at `p = 2`
  Sauter–Schwab, Proposition 2.4.2, cited by BoundaryIntegralEquationsAndBoundaryElements §1.1). The
  equivalence classes of norms do not depend on the charts or the partition.
- **Route.** The graph map `x ↦ e⁻¹(φ(x), x)` is bi-Lipschitz from `E` onto the graph with
  constants `1` and `√(1 + L²)`, and carries Lebesgue measure on `E` to `σ` with density between `1`
  and `√(1 + L²)` (PDE §1.6's chart formula), so the energies are comparable as in §1.1's change of
  variables. For `[χ_i g]`, the pairs with `x ∈ supp χ_i` and `y` outside the `i`-th cylinder are
  at distance at least `dist(supp χ_i, ℝ^d ∖ cylinder_i) > 0` and contribute at most
  `C‖g‖^p_{L^p(σ)}`.
- **Bi-Lipschitz invariance.** If `Φ` is a bi-Lipschitz homeomorphism of `ℝ^d` mapping `Ω` onto a
  bounded Lipschitz domain `Ω′`, then `g ↦ g ∘ Φ` is an isomorphism `W^{s,p}(∂Ω′) → W^{s,p}(∂Ω)`.

**Checks.**

- For the square `(0, 1)²` and `p = 2`, the function `g` equal to `1` on one side and `0` on the
  others is not in `H^{1/2}(∂Ω)`: near a corner, in the chart `γ(t) = |t|` of PDE §1.6, `g_χ` is the
  indicator of a half-line times a cutoff, of infinite energy at order `1/2` in dimension `1`
  (§1.1's jump check). It lies in `W^{s,p}(∂Ω)` for `sp < 1`.

*Needs:* §1.1, §2.1; PDE §1.6 (the charts and the surface measure); Tau Ceti's
`Set.IsLipschitzDomainWith.exists_contDiff_partitionOfUnity`.

### 2.3 Density, embeddings and compactness

Prove:

- **Density.** Restrictions to `∂Ω` of functions in `C_c^∞(ℝ^d)` are dense in `W^{s,p}(∂Ω)`, by
  §2.2 and §1.2 in dimension `d − 1`.
- **Boundary Sobolev inequality.** For `sp < d − 1` and `1/q_s = 1/p − s/(d − 1)`,
  `‖g‖_{L^{q_s}(σ)} ≤ C‖g‖_{W^{s,p}(∂Ω)}` (`eLpNorm_le_boundarySobolev`, which states this case
  only); for `sp = d − 1` the same holds with every `q < ∞` in place of `q_s`; for `sp > d − 1` the
  functions are Hölder continuous of order `s − (d − 1)/p`. By §2.2 and §1.3 in dimension `d − 1`.
- **Compactness.** The inclusion `W^{s,p}(∂Ω) → L^q(σ)` is compact for `1 ≤ q < q_s`, and for every
  `q < ∞` when `sp ≥ d − 1`; `isCompact_closure_boundarySobolev_ball` states `q = p`: the unit ball
  of `W^{s,p}(∂Ω)` has compact closure in `L^p(σ)`.
- **Monotonicity.** `W^{s′,p}(∂Ω) ⊆ W^{s,p}(∂Ω)` for `s < s′ < 1`.

**Checks.**

- In `d = 2`, `p = 2`, `s = 1/2`: `sp = 1 = d − 1`, the borderline case. Put `x₀ = (1, 0)` and let
  `χ` be a cutoff supported in `B(x₀, 1)` and equal to `1` near `x₀`. On the unit disk,
  `U(x) = χ(x) log log(e/|x − x₀|)` has Dirichlet integral at most
  `π∫_0^1 dr/(r log²(e/r)) + C = π + C`, since `|∇ log log(e/r)| = 1/(r log(e/r))` and the disk
  meets the circle `|x − x₀| = r` in an arc of angle `2 arccos(r/2) ≤ π`. So its trace
  `g(θ) = χ(e^{iθ}) log log(e/(2|sin(θ/2)|))` lies in `H^{1/2}` by
  BoundaryIntegralEquationsAndBoundaryElements §1.3, and `g` is unbounded near `θ = 0`: the
  embedding into `L^∞` fails at the borderline, consistent with "every `q < ∞`".

*Needs:* §1.2, §1.3, §2.2; BoundaryIntegralEquationsAndBoundaryElements §1.3 (the check).

### Dependencies

Layer 1; PDE §1.6; BoundaryIntegralEquationsAndBoundaryElements §1.1 and §1.3; Tau Ceti's surface
measure of a bounded Lipschitz domain, its chart formula and the partition of unity; Mathlib's
Euclidean Hausdorff measure, Fatou's lemma and Minkowski's inequality.

## Layer 3: Gagliardo's trace theorem

`Ω` is a bounded Lipschitz domain, `d ≥ 2`, and `T` is PDE §1.6's trace. The trace operator, its
kernel `W^{1,p}_0(Ω)` and its boundedness into `L^p(σ)` are PDE §1.6's; this layer determines its
range.

### 3.1 The range for `1 < p < ∞`

Prove `range_frontierTrace_eq_boundarySobolevSet`: for `1 < p < ∞`,

1. `T` maps `W^{1,p}(Ω)` into `W^{1−1/p,p}(∂Ω)`, with
   `‖Tu‖_{W^{1−1/p,p}(∂Ω)} ≤ C‖u‖_{W^{1,p}(Ω)}` (`frontierTrace_mem_boundarySobolev`);
2. there is a bounded linear operator `R : W^{1−1/p,p}(∂Ω) → W^{1,p}(Ω)` with `T(Rg) = g`
   (`exists_traceLifting`); so `T` is onto `W^{1−1/p,p}(∂Ω)`, and
   `‖g‖_{W^{1−1/p,p}(∂Ω)}` is equivalent to `inf{‖u‖_{W^{1,p}(Ω)} : Tu = g}`
   (Gagliardo 1957, Teorema 1.I; Grisvard, Theorem 1.5.1.3; Nečas, Chapter 2; Leoni, Chapter 18).

At `p = 2` the statement agrees with BoundaryIntegralEquationsAndBoundaryElements §1.3's
`range_frontierTrace_eq_boundarySobolev` through §2.1's identification of the spaces.

*Route.* By §2.2 and a partition of unity subordinate to PDE §1.6's charts, reduce to
`g ∈ W^{1−1/p,p}(ℝ^{d−1})` with compact support and the half-space; the bi-Lipschitz flattening of
§1.2 carries it to the chart (Tau Ceti's `W1p.normalEpigraphEquivL` is the corresponding map on
`W^{1,p}`).
- *Trace estimate.* By the density of restrictions of test functions in `W^{1,p}(Ω)` (Tau Ceti's
  `W1p.denseRange_restrictL_ofTestFunctionₗ_top`), the continuity of `T` into `L^p(σ)` and Fatou's
  lemma, it suffices to bound `[Tu]_{1−1/p,p,∂Ω}` when `u` is the restriction of a test function.
  Localized and flattened, such a `u` becomes a Lipschitz function with compact support on the
  closed half-space, and for almost every pair `x, x′`,
  `|u(0, x) − u(0, x′)| ≤ |u(0, x) − u(r, x̄)| + |u(r, x̄) − u(0, x′)|` with `r = |x − x′|` and
  `x̄ = (x + x′)/2`; integrating `|∇u|` along the two segments and Hardy's inequality
  (HardyHilbertAndCarlemanInequalities §2.2) give `[u(0, ·)]^p_{1−1/p,p} ≤ C‖∇u‖^p_p`.
- *Lifting.* `Rg(y, x) = χ(y)(ρ_y * g)(x)` with a mollifier `ρ ∈ C_c^∞(ℝ^{d−1})`, `∫ρ = 1`,
  `ρ_y = y^{1−d}ρ(·/y)`, and a cutoff `χ` with `χ(0) = 1`. Then
  `‖∂_x Rg(y, ·)‖_p + ‖∂_y Rg(y, ·)‖_p ≤ C y^{−1}ω_p(g, y)` with
  `ω_p(g, y) = sup_{|h|≤y}‖g(· + h) − g‖_p`, using `∫∂ρ = 0`, and
  `∫_0^1 y^{−p}ω_p(g, y)^p dy ≤ C[g]^p_{1−1/p,p}`.

**Checks.**

- **The minimal lifting at `p = 2`.** On the half-plane `{y > 0}`, `u(y, ·) = 𝓕⁻¹(e^{−y⟨ξ⟩}ĝ)` with
  `⟨ξ⟩ = (1 + 4π²ξ²)^{1/2}` minimizes `‖u‖_{W^{1,2}}` among `u` with trace `g`, and
  `‖u‖²_{W^{1,2}} = ∫⟨ξ⟩|ĝ(ξ)|² dξ`, since `∫_0^∞ 2⟨ξ⟩²e^{−2y⟨ξ⟩} dy = ⟨ξ⟩`: the squared `H^{1/2}`
  norm of `g`, of order `1 − 1/2`.
- The exponent `1 − 1/p` tends to `0` as `p → 1` and to `1` as `p → ∞`: the endpoints are §3.2 and
  §3.3, where the trace spaces are `L¹(σ)` and the Lipschitz functions, not limits of the
  fractional spaces.

*Needs:* §1.1, §1.2, §2.1, §2.2; PDE §1.6 (the trace and the charts);
HardyHilbertAndCarlemanInequalities §2.2 (Hardy's inequality); Tau Ceti's `W1p.frontierTrace`,
`W1p.normalEpigraphEquivL`, `W1p.denseRange_restrictL_ofTestFunctionₗ_top` and
`Set.IsLipschitzDomainWith.exists_contDiff_partitionOfUnity`; Mathlib's Fatou lemma
(`MeasureTheory.lintegral_liminf_le`).

### 3.2 The endpoint `p = 1`

Prove `frontierTrace_surjective_one`: `T` maps `W^{1,1}(Ω)` onto `L¹(σ)`, and for every `ε > 0`
each `g ∈ L¹(σ)` is the trace of some `u` with `‖u‖_{W^{1,1}(Ω)} ≤ (C + ε)‖g‖_{L¹(σ)}`, `C`
depending on the chart data (Gagliardo 1957, Teorema 1.II; Leoni, Chapter 18). The lifting is not
linear. The Lean statement is the surjectivity; the bound follows from it by the open mapping
theorem, with some constant in place of `C + ε`.

*Route (Gagliardo).* In the half-space write `g = Σ_k (g_k − g_{k−1})` with smooth `g_k → g` in
`L¹`, `g_{−1} = 0` and `Σ_k‖g_k − g_{k−1}‖_1 ≤ 2‖g‖_1`; put `u(y, x) = Σ_k χ_k(y)(g_k − g_{k−1})(x)`
with cutoffs `χ_k(0) = 1` supported in `[0, t_k]`, the `t_k` chosen so small that
`t_k‖∇(g_k − g_{k−1})‖_1 ≤ 2^{−k}ε‖g‖_1`. Then `‖∂_y u‖_1 ≤ Σ_k‖g_k − g_{k−1}‖_1 sup|χ_k′| t_k`,
which the choice `χ_k(y) = (1 − y/t_k)_+` makes `Σ_k‖g_k − g_{k−1}‖_1`. The `t_k` depend on `g`, so
`g ↦ u` is not linear. No bounded linear right inverse `L¹(σ) → W^{1,1}(Ω)` exists (Peetre 1979);
this roadmap does not prove it (Scope and ownership).

**Checks.**

- The range is all of `L¹(σ)`, so it lies in no `W^{s,1}(∂Ω)`, `s > 0`; and `T` is not compact
  into `L¹(σ)` (§4.2): a bounded linear operator onto a Banach space is open (Mathlib's
  `ContinuousLinearMap.isOpenMap`), so the image of the unit ball contains a ball, which would have
  compact closure, while `L¹(σ)` is infinite-dimensional for `d ≥ 2`.

*Needs:* PDE §1.6 (the trace at `p = 1` and the charts); Mathlib's open mapping theorem
(`ContinuousLinearMap.isOpenMap`).

### 3.3 The endpoint `p = ∞`

By PDE §1.6's extension operator at `p = ∞` and PDE §1.4's Lipschitz representatives on `ℝ^d`,
every `u ∈ W^{1,∞}(Ω)` has a representative that is Lipschitz on `Ω̄` with constant at most
`C‖u‖_{W^{1,∞}(Ω)}`, and PDE §1.6's trace at `p = ∞` is its restriction to `∂Ω`, a Lipschitz
function. Prove the converse, `exists_w1pTop_eqOn_frontier_of_lipschitzOnWith`: every `K`-Lipschitz
`g` on `∂Ω` is the boundary value of `u(x) = inf_{y∈∂Ω}(g(y) + K|x − y|)`, which is `K`-Lipschitz on
`ℝ^d` (McShane 1934; Mathlib's `LipschitzOnWith.extend_real`), so `u|_Ω ∈ W^{1,∞}(Ω)` with
`‖u‖_{W^{1,∞}(Ω)} ≤ ‖g‖_∞ + K diam Ω + K`. Hence the range of the trace at `p = ∞` is the space of
Lipschitz functions on `∂Ω`.

**Checks.**

- On `Ω = (0, 1)²`, `g(x) = |x − x₀|^{1/2}` for a boundary point `x₀` is continuous on `∂Ω` and in
  every `W^{s,p}(∂Ω)` with `s < 1/2 + 1/p`, but is not Lipschitz: it is the trace of `W^{1,p}(Ω)`
  functions for every `p < 4` and of no `W^{1,∞}(Ω)` function.

*Needs:* PDE §1.4 (the Lipschitz representatives), §1.6 (the extension operator at `p = ∞` and the
trace); Tau Ceti's `W1p`; Mathlib's `LipschitzOnWith.extend_real`.

### 3.4 The trace Sobolev inequality

Prove `eLpNorm_frontierTrace_le_traceExponent`: for `1 ≤ p < d` and `p^♯ = (d − 1)p/(d − p)`,
`‖Tu‖_{L^{p^♯}(σ)} ≤ C‖u‖_{W^{1,p}(Ω)}`. For `1 < p < d` it is §3.1 followed by §2.3's boundary
Sobolev inequality with `s = 1 − 1/p`: `1/p − (1 − 1/p)/(d − 1) = (d − p)/((d − 1)p)`. For `p = 1`,
`p^♯ = 1` and it is PDE §1.6's bound. For `p = d` every `q < ∞` is allowed, and for `p > d` the
trace is Hölder continuous by Morrey's embedding.

**Checks.**

- `d = 3`, `p = 2`: `p^♯ = 4`, the exponent of `H^{1/2}(∂Ω) ⊆ L⁴(∂Ω)` on a surface; `d = 2`, `p = 2`
  is the borderline `p = d`, with §2.3's `log log` example.
- On the half-space, `u_λ(y, x) = u(λy, λx)` has `‖u_λ(0, ·)‖_{p^♯} = λ^{−(d−1)/p^♯}‖u(0, ·)‖_{p^♯}`
  and `‖∇u_λ‖_p = λ^{1−d/p}‖∇u‖_p`; the two powers agree exactly for `p^♯ = (d − 1)p/(d − p)`.

*Needs:* §2.3, §3.1; PDE §1.6; Tau Ceti's Morrey embedding (`W1p.morreyRepresentative`).

### Dependencies

Layers 1 and 2; PDE §1.4 and §1.6; HardyHilbertAndCarlemanInequalities §2.2; Tau Ceti's trace, its
kernel, the epigraph charts, the partition of unity, density of smooth functions and Morrey's
embedding; Mathlib's Fatou lemma, open mapping theorem and McShane extension.

## Layer 4: the compact trace

`Ω` is a bounded Lipschitz domain, `T` PDE §1.6's trace. PDE §1.6 owns the bound
`‖Tu‖_{L^p(σ)} ≤ C‖u‖_{W^{1,p}(Ω)}`; this layer sharpens it and proves compactness.

### 4.1 The multiplicative trace inequality

Prove `exists_multiplicative_trace_le`: for `1 ≤ p < ∞` there is `C` such that every
`u ∈ W^{1,p}(Ω)` satisfies `‖Tu‖^p_{L^p(σ)} ≤ C(‖u‖^p_{L^p(Ω)} + ‖u‖^{p−1}_{L^p(Ω)}‖∇u‖_{L^p(Ω)})`
(Grisvard, Theorem 1.5.1.10). Deduce `exists_frontierTrace_le_eps`: for `1 < p < ∞` and every
`ε > 0` there is `C_ε` with `‖Tu‖^p_{L^p(σ)} ≤ ε‖∇u‖^p_{L^p(Ω)} + C_ε‖u‖^p_{L^p(Ω)}`, by Young's
inequality `a^{p−1}b ≤ ((p − 1)/p)η^{−1/(p−1)}a^p + (1/p)η b^p`; at `p = 2` this is
`‖Tu‖² ≤ ε‖∇u‖² + C_ε‖u‖²`.

Prove `not_exists_frontierTrace_le_half_one`: at `p = 1`, on every nonempty `Ω`, no `C` satisfies
`‖Tu‖_{L¹(σ)} ≤ (1/2)‖∇u‖_{L¹(Ω)} + C‖u‖_{L¹(Ω)}` for all `u ∈ W^{1,1}(Ω)`. Route: in a chart, with
`0 ≤ χ ∈ C_c^∞(E)`, not identically zero, with support in the interior of the chart's base,
`u_n(y, x) = χ(x)(1 − n(y − φ(x)))_+` has `Tu_n = χ`, `‖∇u_n‖_{L¹(Ω)} = ∫χ dσ + O(1/n)` (on the
strip `0 < y − φ(x) < 1/n`, of height `1/n`, `|∇u_n| = nχ(1 + |∇φ|²)^{1/2} + O(1)`, and
`(1 + |∇φ|²)^{1/2}` is `σ`'s density in the chart) and `‖u_n‖_{L¹(Ω)} = O(1/n)`.

*Route.* There is a smooth vector field `h` on `ℝ^d` and `κ₀ > 0` with `h · ν ≥ κ₀` `σ`-almost
everywhere on `∂Ω` (Grisvard, Lemma 1.5.1.9: patch the chart directions `−e_y` with a partition of
unity subordinate to PDE §1.6's charts; at a point of differentiability of the graph, `ν` makes an
angle at most `arctan L` with the chart's downward direction). For `u` the restriction of a
function in `C_c^∞(ℝ^d)`, the divergence theorem of GeometricMeasureTheory §6.2 for the `C¹` fields
`(u² + η²)^{p/2}h`, `η ↓ 0`, gives
`κ₀∫_{∂Ω}|u|^p dσ ≤ ∫_Ω (|u|^p |div h| + p|u|^{p−1}|∇u||h|)`, and Hölder's inequality the claim;
such `u` are dense in `W^{1,p}(Ω)` (Tau Ceti's `W1p.denseRange_restrictL_ofTestFunctionₗ_top`).

**Checks.**

- **`p = 1`.** The `ε`-form fails: on `Ω = (0, 1)`, `u_n(x) = (1 − nx)_+` has `u_n(0) = 1`,
  `‖u_n′‖_1 = 1` and `‖u_n‖_1 = 1/(2n)`, so `1 ≤ ε + C_ε/(2n)` fails for `ε < 1` and `n` large. For
  `p > 1` the same family has `‖u_n′‖^p_p = n^{p−1} → ∞`, and the inequality holds along it.
- **Scaling.** On the half-space, `u_λ(y, x) = u(λy, λx)` gives
  `‖u_λ(0, ·)‖^p_p = λ^{1−d}‖u(0, ·)‖^p_p`, `‖u_λ‖^p_p = λ^{−d}‖u‖^p_p` and
  `‖∇u_λ‖^p_p = λ^{p−d}‖∇u‖^p_p`: the right side
  `‖u‖^{p−1}_p‖∇u‖_p` scales as `λ^{1−d}`, the left side's power, so the multiplicative form is
  sharp in its exponents.

*Needs:* PDE §1.6 (the trace, the charts and the surface measure); GeometricMeasureTheory §6.2
(the divergence theorem on bounded Lipschitz domains); Tau Ceti's
`W1p.denseRange_restrictL_ofTestFunctionₗ_top` and
`Set.IsLipschitzDomainWith.exists_contDiff_partitionOfUnity`; Mathlib's Young inequality
(`Real.young_inequality_of_nonneg`).

### 4.2 Compactness

Prove `isCompactOperator_frontierTrace`: for `1 < p < ∞` the trace `W^{1,p}(Ω) → L^p(σ)` is compact,
and so is `W^{1,p}(Ω) → L^q(σ)` for every `q < p^♯` when `p < d` and every `q < ∞` when `p ≥ d` (the
Lean statement is the case `q = p`). Route: if `u_n` is bounded in `W^{1,p}(Ω)`, a subsequence
converges in `L^p(Ω)` by Rellich's theorem (PDE §1.6; Tau Ceti's
`W1p.isCompactOperator_valueL_of_isLipschitzDomainWith`), and §4.1 gives
`‖T(u_n − u_k)‖^p_p ≤ C‖u_n − u_k‖^{p−1}_p‖u_n − u_k‖_{W^{1,p}} → 0`; interpolate with §3.4 for
`q > p`. Equivalently, §3.1 followed by §2.3's compact embedding.

Prove `not_isCompactOperator_frontierTrace_one`: for `d ≥ 2` and nonempty `Ω` the trace
`W^{1,1}(Ω) → L¹(σ)` is not compact (§3.2's check).

**Checks.**

- In dimension `d = 1` the trace `W^{1,1}(a, b) → ℝ²` has finite rank and is compact: the
  hypothesis `d ≥ 2` (Lean's `0 < finrank ℝ E`) is needed, while the failure of §4.1's `ε`-form at
  `p = 1` holds in every dimension.
- **Steklov.** On the unit disk, `u = r^k cos kθ` is harmonic with `∂_ν u = k u` on the circle and
  `‖Tu‖²_{L²} = π`, `‖∇u‖²_{L²} = kπ`, `‖u‖²_{L²} = π/(2k + 2)`: the trace norm stays bounded while
  the `L²(Ω)` norm tends to `0` and `‖∇u‖` grows, consistent with `π ≤ εkπ + C_ε π/(2k + 2)` for
  each `ε` and large `k`, and with compactness: `u/√k` is bounded in `H¹` and its trace tends to
  `0`.

*Needs:* §2.3, §3.1, §3.2, §3.4, §4.1; PDE §1.6 (Rellich's theorem).

### 4.3 Equivalent norms with a boundary term

Prove: on a bounded connected Lipschitz domain, for `1 ≤ p < ∞` and `β ∈ L^∞(σ)` with `β ≥ 0` and
`∫_{∂Ω}β dσ > 0`, `‖u‖^p_{W^{1,p}(Ω)} ≤ C(‖∇u‖^p_{L^p(Ω)} + ∫_{∂Ω}β|Tu|^p dσ)`
(`exists_norm_le_gradient_add_boundary`). Route, by contradiction: a sequence with
`‖u_n‖_{W^{1,p}} = 1` and right side tending to `0` has, by Rellich's theorem, a subsequence
converging in `L^p(Ω)`; as `∇u_n → 0` in `L^p`, it is Cauchy in `W^{1,p}(Ω)` and converges to some
`u` with `∇u = 0`, a constant `c ≠ 0` on the connected `Ω` (Tau Ceti's
`W1p.exists_value_ae_eq_const_of_gradient_eq_zero`); the trace is continuous (PDE §1.6), so
`∫β|c|^p dσ = 0`, a contradiction. The same argument proves PDE §1.8's Poincaré–Friedrichs
inequality for functions vanishing on a boundary part, which is not restated here.

Deduce: for `β ∈ L^∞(σ)` of either sign, `β ≠ 0`, the form
`a_β(u, v) = ∫_Ω ∇u · ∇v + ∫_{∂Ω}β Tu Tv dσ` on `W^{1,2}(Ω)` satisfies
`a_β(u, u) + C‖u‖²_{L²(Ω)} ≥ (1/2)(‖u‖²_{L²(Ω)} + ‖∇u‖²_{L²(Ω)})`, by §4.1 with
`ε = 1/(2‖β‖_∞)`.

**Checks.**

- With `β = 0` the inequality fails: constants have zero right side. With `Ω` disconnected and `β`
  supported on the boundary of one component, the locally constant function equal to `1` on another
  component has zero right side.
- For `β = −b < 0` constant on the unit disk, `u = 1` gives `a_β(1, 1) = −2πb < 0`: the form is not
  coercive without the `L²` term: `−2πb + Cπ ≥ π/2` forces `C ≥ 2b + 1/2`.

*Needs:* §4.1; PDE §1.6 (Rellich's theorem and the trace); Tau Ceti's
`W1p.exists_value_ae_eq_const_of_gradient_eq_zero`.

### Dependencies

Layers 2 and 3; PDE §1.6; GeometricMeasureTheory §6.2; Tau Ceti's trace, density of smooth
functions, the partition of unity, Rellich's theorem and the constancy of functions with zero
gradient; Mathlib's Young inequality.

## Layer 5: higher-order traces on `C^{k,1}` domains

`Ω` is a bounded `C^{k,1}` domain, `k ≥ 1`, `d ≥ 2` and `1 < p < ∞`.

### 5.1 `C^{k,1}` domains and boundary spaces of higher order

Write `IsCkOneDomainWith k Ω L` for PDE §9.1's `C^{1,1}` domains (`k = 1`) and
EllipticSystemsAndElasticity §7.1's `C^{k,1}` domains (`k ≥ 2`), in the chart form of the
Conventions: PDE §1.6's predicate with chart graph functions `φ ∈ C^k` whose `k`-th derivative is
`L`-Lipschitz. Those roadmaps own the classes; `Suggested.lean` restates them to keep the file
self-contained. Prove:

- A `C^{k,1}` domain is Lipschitz (`IsCkOneDomainWith.isLipschitzDomainWith`, a proved Check in
  `Suggested.lean`), and a bounded `C^{k,1}` domain is `C^{j,1}` for `j ≤ k`, with another constant:
  only the values of a graph function on the cylinder matter, so it can be cut off outside.
- The outer unit normal `ν` (BoundaryIntegralEquationsAndBoundaryElements §1.4) is the restriction
  to `∂Ω` of a `C^{k−1,1}` field `N` on a neighbourhood of `∂Ω`: in a chart
  `ν = (−1, ∇φ)/√(1 + |∇φ|²)`, transported by the chart's isometry, glued with a partition of unity
  subordinate to the charts and normalized.
- **Boundary spaces.** For `0 < s < k + 1`, `W^{s,p}(∂Ω)` is the space of `g ∈ L^p(σ)` with
  `g_χ ∈ W^{s,p}(ℝ^{d−1})` for the charts and cutoffs of a `C^{k,1}` partition of unity (§2.2's
  notation), normed by `Σ_i‖g_{χ_i}‖_{W^{s,p}(ℝ^{d−1})}`. It does not depend on the charts, and for
  `0 < s < 1` it is §2.1's space with an equivalent norm (§2.2): the transition maps between
  `C^{k,1}` charts are `C^{k,1}` diffeomorphisms of open sets of `ℝ^{d−1}`, which preserve
  `W^{s,p}` of functions with compact support for `s ≤ k + 1` (§5.3).

**Checks.**

- The square `(0, 1)²` is Lipschitz but not `C^{1,1}`: at a corner every graph function has a
  corner. The disk is `C^{k,1}` for every `k`.
- `Ω = {y > |x|^{3/2}}` near `0`, intersected with a ball, is `C^1` but not `C^{1,1}`: the
  derivative `(3/2)sign(x)|x|^{1/2}` of the graph function is not Lipschitz at `0`.

*Needs:* §2.1, §2.2, §5.3; PDE §1.6 (the charts) and §9.1 (the `C^{1,1}` domains);
EllipticSystemsAndElasticity §7.1 (the `C^{k,1}` domains, `k ≥ 2`);
BoundaryIntegralEquationsAndBoundaryElements §1.4 (the normal); Tau Ceti's
`Set.IsLipschitzDomainWith.exists_contDiff_partitionOfUnity`.

### 5.2 The trace theorem of higher order

For `u ∈ W^{m,p}(Ω)`, `m ≤ k + 1`, and `j < m`, the **`j`-th normal trace** is
`γ_j u = T(∇^j u · N^{⊗j})`, the trace of PDE §1.6 applied to the contraction of `∇^j u` with `j`
copies of `N`, a function in `W^{1,p}` near `∂Ω` since `∇^j u ∈ W^{1,p}(Ω)` and `N` is Lipschitz.
For smooth `u`, `γ_j u = ∂_ν^j u|_{∂Ω}`.

Prove (Grisvard, Theorem 1.5.1.2 and Corollary 1.5.1.6; Nečas, Chapter 2):

- **Range.** `u ↦ (γ_j u)_{j<m}` maps `W^{m,p}(Ω)` onto `∏_{j<m}W^{m−j−1/p,p}(∂Ω)` boundedly, and
  has a bounded linear right inverse.
- **Kernel.** Its kernel is `W^{m,p}_0(Ω)`.
- **Tangential derivatives.** For `j < m` the trace of every derivative `∂^α u`, `|α| = j`, is
  determined by `γ_0 u, …, γ_j u` and lies in `W^{m−j−1/p,p}(∂Ω)`.

*Route.*
1. Reduce by a `C^{k,1}` partition of unity and the flattening `Φ(y, x) = (y − φ(x), x)`, a
   `C^{k,1}` diffeomorphism, to the half-space, using §5.3; `N` becomes the field `−e_y` plus
   lower-order terms.
2. On the half-space, the bound follows from §3.1 applied to `∂_y^j u` and the tangential
   derivatives `∂_x^α ∂_y^j u`, with `W^{1−1/p,p}` replaced by `W^{m−j−1/p,p}` through §1.1's
   definition (`m − j − 1/p = (m − j − 1) + (1 − 1/p)`).
3. Right inverse on the half-space: `u(y, x) = χ(y)Σ_{j<m}(y^j/j!)(ρ_y * g_j)(x)` with a cutoff
   `χ(y) = 1` near `0`, and a mollifier `ρ ∈ C_c^∞(ℝ^{d−1})` with `∫ρ = 1` whose moments
   `∫z^αρ(z) dz`, `1 ≤ |α| < m`, vanish. Since
   `∂_y^l(ρ_y * g)|_{y=0} = (−1)^l∫ρ(z)(z · ∇)^l g dz = 0` for `1 ≤ l < m`, Leibniz' rule gives
   `∂_y^i u|_{y=0} = g_i` for `i < m`. In a chart, `∂_ν^j` is `(−∂_y)^j` plus a combination of lower
   normal derivatives with tangential derivatives and `C^{k−1,1}` coefficients, so the data are
   transformed by a triangular system, solved recursively.
4. Kernel: `γ_0 u = … = γ_{m−1}u = 0` and Hardy's inequality
   `∫_0^∞|v/y|^p dy ≤ (p/(p − 1))^p∫|v′|^p` for `v` absolutely continuous on compact subintervals of
   `(0, ∞)` with `v(y) → 0` as `y → 0⁺` (HardyHilbertAndCarlemanInequalities §2.3) show that `u`
   extended by zero lies in `W^{m,p}` of `ℝ^d`; then approximate by translates into `Ω` and
   mollification (Grisvard, Corollary 1.5.1.6).

**Checks.**

- `m = 1` is §3.1 on a `C^{0,1}` domain. For `m = 2` on the disk, `u = r² cos 2θ = x² − y²` has
  `γ_0 u = cos 2θ` and `γ_1 u = ∂_r u = 2 cos 2θ`.
- The moments matter: for `m = 2` the `j = 0` term `χ(y)(ρ_y * g_0)` has
  `∂_y(ρ_y * g_0)|_{y=0} = −(∫zρ(z) dz) · ∇g_0`, so with a nonnegative mollifier of nonzero first
  moment the lifting of `(g_0, 0)` would not have `γ_1 = 0`.
- The order drops by `1` per normal derivative: `(γ_0, γ_1)` of `H²(Ω)` lie in
  `H^{3/2}(∂Ω) × H^{1/2}(∂Ω)`, the data spaces of second-order and of Neumann problems.
- On a `C^{0,1}` domain with `m = 2` the statement fails: on the square the normal field jumps at
  the corners, and `(γ_0, γ_1) = (0, 1)` on two adjacent sides is incompatible with `u ∈ H²` near
  the corner. With the corner at `0` and the sides on the axes, the data force `∇u = (0, −1)` on
  the bottom side and `∇u = (−1, 0)` on the left one, so the trace of `∂_x u ∈ H¹` jumps from `0`
  to `−1` at the corner, while by §3.1 it lies in `H^{1/2}(∂Ω)`, which contains no such jump (§2.2's
  check).

*Needs:* §1.1, §3.1, §5.1, §5.3; PDE §1.6 (the trace and its kernel);
HardyHilbertAndCarlemanInequalities §2.3 (Hardy's inequality for derivatives); Tau Ceti's `Wkp`,
`Wkp0`.

### 5.3 Changes of variables of higher order

Prove: if `Φ : U → V` is a `C^{m−1,1}` diffeomorphism between open sets of `ℝ^d` with bounded
derivatives of order at most `m`, and of its inverse, then `u ↦ u ∘ Φ` is an isomorphism
`W^{m,p}(V) → W^{m,p}(U)` for `1 ≤ p < ∞`, with Faà di Bruno's formula for the weak derivatives.
For `C^m` maps this is SobolevPolynomialApproximation §2.1 (and Adams–Fournier, Theorem 3.41);
added here are the Lipschitz `(m−1)`-th derivative, whose derivatives of order `m` enter only as
bounded factors, and the fractional orders. For non-integer `s < m`, it is an isomorphism
`W^{s,p}(V) → W^{s,p}(U)` when `U` and `V` are each `ℝ^d`, a half-space or a bounded Lipschitz
domain, and on the functions supported in a fixed compact subset of `V`. On arbitrary open sets it
fails already for `s < 2` (see the checks); for `0 < s < 1` the statement there is §1.1's
bi-Lipschitz change of variables. Route: by Faà di Bruno, `∇^j(u ∘ Φ)`, `j = ⌊s⌋`, is the top term
`(∇^j u ∘ Φ)(DΦ)^{⊗j}` plus terms `(∇^i u ∘ Φ) · B_i`, `1 ≤ i < j`, with `B_i` bounded and built
from derivatives of `Φ` of order at most `j`. The three kinds of set are locally quasiconvex: there
are `δ₀, C > 0` such that points at distance less than `δ₀` are joined in the set by a path of
length at most `C` times their distance (`ℝ^d` and half-spaces are convex; on a bounded Lipschitz
domain take `δ₀` below a Lebesgue number of PDE §1.6's chart cylinders and, in a chart, go up by
`L + 1` times the horizontal distance, across and down). So bounded derivatives of order at most
`j + 1 ≤ m` give `|F(x) − F(y)| ≤ C|x − y|` for `|x − y| < δ₀` when `F` is `Φ`, `(DΦ)^{⊗j}` or a
`B_i`, and the same for `Φ⁻¹` on `V`, while pairs at distance at least `δ₀` contribute at most
`C‖·‖^p_{L^p}` to each energy, as in §1.3's monotonicity. With these local bounds, §1.1's change of
variables and multipliers treat the top term, and §1.3's first-order embedding the others. For
compact supports, extend by zero; only pairs at distance less than `dist(Φ⁻¹(K), ∂U)` need the local
bounds.

**Checks.**

- `m = 1` is the bi-Lipschitz change of variables of `W^{1,p}`; for differentiable `Φ` it is Tau
  Ceti's `W1p.compL`. For `m = 2` and `Φ(x) = x + |x|^{3/2}e₁` near `0`, `Φ` is `C¹` but not
  `C^{1,1}`, and `u ∘ Φ` for linear `u` has second derivatives of size `|x|^{−1/2}`, in `L^p` only
  for `p < 2d`: the `C^{m−1,1}` hypothesis is the one that keeps `W^{m,p}` for every `p`.
- **Lower-order terms need the domain.** On `U = (−1, 0) ∪ (0, 1)` with `Φ(x) = x + x²/4`,
  `V = Φ(U) = (−3/4, 0) ∪ (0, 5/4)`, `m = 3` and `s = 2 + τ`, `τp ≥ 1`: `Φ′ ∈ (1/2, 3/2)`,
  `Φ″ = 1/2`, `Φ‴ = 0`, and `Φ⁻¹(y) = 2√(1 + y) − 2` has bounded derivatives. The function
  `u(y) = y 1_{y>0}` has `u″ = 0` on `V`, so `u ∈ W^{s,p}(V)`, while `(u ∘ Φ)″ = (1/2)1_{(0,1)}` on
  `U` has infinite energy of order `τ` (§1.3's check).
- **On arbitrary open sets even `s < 2` fails.** On `U = (−1, 0) ∪ (0, 1)`, the map `Φ(x) = x` for
  `x < 0` and `x + 2` for `x > 0` has `Φ′ = 1`, but `1_{(2,3)}` lies in `W^{τ,p}(Φ(U))`, whose
  components are at distance `2`, and pulls back to `1_{(0,1)}`, whose energy on `U` is infinite for
  `τp ≥ 1` (§1.3's check). The bi-Lipschitz map `Φ(x) = x` for `x < 0` and `2x` for `x > 0` pulls
  `u(z) = z` back to `x + x1_{(0,1)}`, whose derivative `1 + 1_{(0,1)}` has infinite energy of order
  `τ`, so `u ∘ Φ ∉ W^{1+τ,p}(U)` for `τp ≥ 1`.

*Needs:* §1.1, §1.3; PDE §1.6 (the charts); Tau Ceti's `Wkp` and `W1p.compL`.

### Dependencies

Layers 1–3; PDE §1.6 and §9.1; EllipticSystemsAndElasticity §7.1;
BoundaryIntegralEquationsAndBoundaryElements §1.4; HardyHilbertAndCarlemanInequalities §2.3; Tau
Ceti's `Wkp`, `Wkp0`, the partition of unity and changes of variables in `W1p`.

## Layer 6: Stein's extension operator

PDE §1.6 owns an extension operator `W^{1,p}(Ω) → W^{1,p}(ℝ^d)` for each `1 ≤ p ≤ ∞`. This layer
builds Stein's operator, one linear map that extends `W^{k,p}(Ω)` for every `k` and every `p` at
once (Stein, Chapter VI, §3), which Layers 7–9 need.

### 6.1 Whitney decomposition and the regularized distance

Prove:

- **Whitney decomposition** (Stein, Chapter VI, §1, Theorem 1). Every proper open `U ⊆ ℝ^d` is the
  union of closed dyadic cubes `Q_j` with disjoint interiors and
  `diam Q_j ≤ dist(Q_j, ℝ^d ∖ U) ≤ 4 diam Q_j`; the expanded cubes `Q_j* = (1 + ε₀)Q_j`,
  `0 < ε₀ < 1/4`, have bounded overlap `N(d)`, and there is a smooth partition of unity
  `Σ_jφ_j* = 1` on `U` with `φ_j*` supported in `Q_j*` and `|∂^αφ_j*| ≤ C_α(diam Q_j)^{−|α|}`.
- **Regularized distance** (`exists_regularizedDistance`; Stein, Chapter VI, §2.1, Theorem 2). For
  every nonempty closed `F ⊆ ℝ^d` there is `δ ∈ C^∞(ℝ^d ∖ F)` with
  `c₁ dist(x, F) ≤ δ(x) ≤ c₂ dist(x, F)` and `|∂^αδ(x)| ≤ B_α dist(x, F)^{1−|α|}`, the constants
  depending only on `d` and `α`: `δ = Σ_j diam(Q_j)φ_j*` for the Whitney cubes of `ℝ^d ∖ F`.

**Checks.**

- `F = {0}` in `ℝ`: `dist(x, F) = |x|` is already smooth off `F`, and the bounds hold with
  `δ = |x|`; for `F = {0} ∪ {1}` the distance has a corner at `1/2`, and `δ` must differ from it
  there.
- A cube `Q` of side `ℓ` has `diam Q = √d ℓ`; the bounds `diam ≤ dist ≤ 4 diam` determine the
  scale of the cubes near `F` up to a factor `4`, which is what the bounded overlap needs.

*Needs:* Mathlib's `Metric.infDist`, `ContDiffBump` and `iteratedFDeriv`.

### 6.2 Stein's function `ψ`

Prove `exists_steinFunction` (Stein, Chapter VI, §3.2, Lemma 1): there is a continuous
`ψ : [1, ∞) → ℝ` with `∫_1^∞ψ = 1`, `∫_1^∞λ^kψ(λ) dλ = 0` for every `k ≥ 1`, and
`|ψ(λ)| ≤ C_Nλ^{−N}` for every `N`. Stein's choice is
`ψ(λ) = (e/(πλ)) Im exp(−ω(λ − 1)^{1/4})`, `ω = e^{−iπ/4}`. Route: with `x = t⁴`,
`∫_0^∞x^k e^{−ωx^{1/4}} dx = 4∫_0^∞t^{4k+3}e^{−ωt} dt = 4Γ(4k + 4)ω^{−4k−4}`, the last step by
`∫_0^∞t^{s−1}e^{−zt} dt = Γ(s)z^{−s}` for real `z > 0` and the identity theorem in `Re z > 0`; it is
real because `ω⁴ = −1`. So `∫_1^∞(λ − 1)^k Im e^{−ω(λ−1)^{1/4}} dλ = 0` for every `k ≥ 0`, and
writing `λ^{k−1}` as a polynomial in `λ − 1` gives the moments of order `k ≥ 1`. The zeroth moment
is `(e/π)∫_1^∞λ^{−1}Im e^{−ω(λ−1)^{1/4}} dλ = 1`: the integral is `π/e`, the residue contribution of
`e^{−ωz^{1/4}}/(1 + z)` at `z = −1`, where `ω(−1)^{1/4} = 1` for the principal branch. The decay
comes from `Re(ω(λ − 1)^{1/4}) = (λ − 1)^{1/4}/√2`.

**Checks.**

- Numerically, with the substitution `λ = 1 + t⁴` and 30-digit Gauss–Legendre quadrature on
  `t ∈ [0, 400]`, the moments of order `0, …, 4` of Stein's `ψ` are `1`, `6 · 10^{−30}`,
  `−1 · 10^{−26}`, `1 · 10^{−22}` and `−5 · 10^{−18}`, consistent with `1, 0, 0, 0, 0`. The
  integrand of order `3` reaches `7.5 · 10^8`, so double-precision quadrature leaves errors of order
  `10^{−7}` to `10^{−6}` there, depending on the rule.
- No compactly supported `ψ` works: if `ψ` vanished on `[R, ∞)`, the measure `λψ(λ) dλ` on
  `[1, R]` would annihilate every polynomial, hence by Weierstrass approximation every continuous
  function, so `ψ = 0`, against `∫ψ = 1`. Stein's `ψ` decays faster than every power but is not
  compactly supported.

*Needs:* Mathlib's Gamma integral (`Complex.GammaIntegral`), the identity theorem for analytic
functions (`AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`) and improper integrals
(`MeasureTheory.integral_Ioi_of_hasDerivAt_of_tendsto`).

### 6.3 Special Lipschitz domains

For a special Lipschitz domain `D = {(y, x) : y > φ(x)}`, `φ` `L`-Lipschitz, let `δ*` be `c` times
the regularized distance to `D̄`, with `c ≥ 2√(1 + L²)/c₁` (§6.1's constants), so that
`δ*(y, x) ≥ 2(φ(x) − y)` below the graph: there `dist((y, x), D̄) ≥ (φ(x) − y)/√(1 + L²)`.
**Stein's operator** is `𝔈u(y, x) = ∫_1^∞u(y + λδ*(y, x), x)ψ(λ) dλ` for `y < φ(x)`, and `u` on `D`.
Prove `steinExtension_bounded` (Stein, Chapter VI, §3.2, Theorem 5′): `𝔈` maps `W^{k,p}(D)` into
`W^{k,p}(ℝ^d)` for every `k ≥ 0` and `1 ≤ p ≤ ∞`, with `‖𝔈u‖_{W^{k,p}} ≤ C(d, k, L)‖u‖_{W^{k,p}}`.

*Route.* The points `(y + λδ*, x)` lie in `D` for `λ ≥ 1`. For smooth `u` up to the boundary,
`∂^α𝔈u` is a sum of terms `∫∂^βu(y + λδ*, x)λ^{|γ|}∂^γδ* ⋯ ψ(λ) dλ`; the moment conditions make the
terms that would be singular at the graph cancel to the order needed, and Taylor's formula in the
`y` variable bounds the rest by `δ*^{−j}` times integrals of `∂^βu` over vertical segments. The
substitution `s = y + λδ*` in `λ` turns each term into an integral operator in `y` along vertical
lines, and Schur's test (Tau Ceti's `TauCeti.lintegral_rpow_lintegral_mul_le`) bounds it on every
`L^p`, `1 ≤ p ≤ ∞`, with one constant (the `k = 0` check below). Smooth approximation extends the
bounds: translating `u` upward in `y` and mollifying gives functions smooth up to the graph that
converge in `W^{k,p}(D)` for `p < ∞`, and weak-star for `p = ∞`, with uniform bounds; at `k = 1`
Tau Ceti's `W1p.normalEpigraphExtensionL` and `W1p.denseRange_ofTestFunctionₗ_top` give the same
density.

**Checks.**

- `k = 0`: `|𝔈u(y, x)| ≤ ∫_1^∞|u(y + λδ*, x)||ψ(λ)| dλ`, and the change of variables `s = y + λδ*`
  gives the kernel `|ψ((s − y)/δ*)|/δ*` from depth `t = φ(x) − y` to the height `s − φ(x) ≥ t`
  (since `δ* ≥ 2t`); its integral in `s` is `‖ψ‖_{L¹}`, and in `y` at most
  `C_N∫_0^η t^{N−1}η^{−N} dt = C_N/N` at height `η`, so Schur's test gives `‖𝔈u‖_p ≤ C‖u‖_p` for
  every `p`, with `C` depending on the decay of `ψ` and the bounds on `δ*`.
- For the half-space and `u = 1`, `𝔈u = ∫_1^∞ψ = 1` below the boundary: the zeroth moment is what
  makes constants extend continuously; for `u(y) = y`, `𝔈u = y + δ*∫λψ = y`, the first moment.

*Needs:* §6.1, §6.2; Tau Ceti's `Wkp`, `W1p.normalEpigraphExtensionL`,
`W1p.denseRange_ofTestFunctionₗ_top` and `TauCeti.lintegral_rpow_lintegral_mul_le`.

### 6.4 Bounded Lipschitz domains

Prove `exists_steinExtension`: on a bounded Lipschitz domain there are operators
`𝔈_{k,p} : W^{k,p}(Ω) → W^{k,p}(ℝ^d)`, for `k ≥ 0` and `1 ≤ p ≤ ∞`, bounded and linear, with
`(𝔈_{k,p}u)|_Ω = u`, and **universal** (`IsUniversalExtension`): if `u ∈ W^{k,p}(Ω)` and
`v ∈ W^{l,q}(Ω)` agree almost everywhere on `Ω`, then `𝔈_{k,p}u = 𝔈_{l,q}v` almost everywhere on
`ℝ^d` (Stein, Chapter VI, §3, Theorem 5). Route: glue §6.3 in the charts of PDE §1.6 with a
partition of unity subordinate to them, and `χ_0u` for an interior cutoff `χ_0`.

Deduce:

- **Restriction spaces.** `W^{k,p}(Ω)` is the restriction space of `W^{k,p}(ℝ^d)`, with equivalent
  norms; for `1 < p < ∞` it is the restriction space `H^{k,p}(Ω)` of Mathlib's Bessel potential
  space, by PDE §1.3.
- **Density.** For `1 ≤ p < ∞` restrictions of `C_c^∞(ℝ^d)` are dense in `W^{k,p}(Ω)` for every `k`.
  SobolevPolynomialApproximation §5.2 proves this on domains star-shaped with respect to a ball,
  which a bounded Lipschitz domain need not be.

The compact embedding `W^{k,p}(Ω) → W^{k−1,p}(Ω)`, `1 ≤ p < ∞`, is SobolevPolynomialApproximation
§4.3's, and the Sobolev embeddings of `W^{k,p}(Ω)` are PDE §1.4's; neither is restated here.

**Checks.**

- At `k = 1` the operator is an extension operator of PDE §1.6; universality is what §1.6's
  operators do not provide, since they may depend on `p`.
- The slit disk has no extension operator for `W^{1,p}`, `1 ≤ p ≤ ∞`: an extension
  `U ∈ W^{1,p}(ℝ²)` of §1.3's function `θχ` equals `θχ` almost everywhere on `B(0, 1)` (the slit is
  a null set), whose distributional gradient on `B(0, 1)` has the singular part
  `−2πχ e₂ H¹⌊([0, 1) × {0})`, the jump of `θ` across the slit, and is not a function. For
  `1 < p < ∞` also: the extension would lie in `W^{s,p}(ℝ²)` for `1/p ≤ s < 1` (§1.3's first-order
  embedding), and its restriction would have finite energy on `Ω`.

*Needs:* §1.3 (the checks), §6.3; PDE §1.3 and §1.6 (the charts); Tau Ceti's
`Wkp`, `Wkp.restrictL` and `Set.IsLipschitzDomainWith.exists_contDiff_partitionOfUnity`.

### Dependencies

Layer 1; PDE §1.3 and §1.6; Tau Ceti's `Wkp`, restriction, the epigraph extension, density of smooth
functions, the partition of unity and Schur's test; Mathlib's bump functions, the distance to a set,
the Gamma integral and improper integrals.

## Layer 7: interpolation on Lipschitz domains

`Ω` is a bounded Lipschitz domain. The interpolation methods, the retraction principle and the
identities on `ℝ^d` are PseudodifferentialOperators §5.3's and ClassicalApproximationSpaces'; this
layer transfers them to `Ω` with Stein's operator.

### 7.1 Retraction by Stein's operator

Prove: for `1 ≤ p ≤ ∞`, restriction `ρ : u ↦ u|_Ω` and Stein's operator `𝔈` (§6.4) form a retraction
`ρ𝔈 = id` that is a morphism of every couple `(W^{k₀,p}, W^{k₁,p})`, on `ℝ^d` and on `Ω`, by §6.4's
universality. Hence, by the functoriality of both methods (NoncommutativeIntegration §2.3 and §2.4),
which makes a retract of a couple interpolate to a retract, `ρ` maps
`(W^{k₀,p}(ℝ^d), W^{k₁,p}(ℝ^d))_{θ,q}` onto `(W^{k₀,p}(Ω), W^{k₁,p}(Ω))_{θ,q}` with the quotient
norm equivalent to the interpolation norm, and the same for `[·, ·]_θ`; `𝔈` maps the interpolation
spaces of `Ω` into those of `ℝ^d` (Triebel 1978, §1.2.4).

**Checks.**

- The retraction needs one operator for both endpoints: the first-order operators of PDE §1.6,
  chosen for one `p`, need not map `W^{2,p}(Ω)` into `W^{2,p}(ℝ^d)`, so they give no morphism of
  `(L^p, W^{2,p})`.

*Needs:* §6.4; NoncommutativeIntegration §2.2 (couples), §2.3 and §2.4 (the complex and real methods
and their functoriality).

### 7.2 Real and complex interpolation of `W^{k,p}(Ω)`

Prove, for `0 < θ < 1`, `1 ≤ q ≤ ∞` and integers `0 ≤ k₀ < k₁`, `s = (1 − θ)k₀ + θk₁`:

- **Real method.** `(W^{k₀,p}(Ω), W^{k₁,p}(Ω))_{θ,q} = B^s_{p,q}(Ω)` for `1 < p < ∞`: by §7.1 it
  is the transfer of PseudodifferentialOperators §5.3's `(H^{s₀,p}, H^{s₁,p})_{θ,q} = B^{s_θ}_{p,q}`
  on `ℝ^d`, with PDE §1.3's `W^{k,p} = H^{k,p}`. For `p = 1` and `p = ∞` and `k₀ = 0`,
  `(L^p(Ω), W^{k,p}(Ω))_{θ,q} = B^{θk}_{p,q}(Ω)`, from ClassicalApproximationSpaces CA-D06
  (`(L_p, W^r_p)_{θ,q} = B^{θr}_{p,q}` on `ℝ^d`). In particular
  `(L^p(Ω), W^{1,p}(Ω))_{s,p} = W^{s,p}(Ω)` for `0 < s < 1` and `1 ≤ p < ∞`, with equivalent norms,
  by §1.2.
- **Complex method.** `[W^{k₀,p}(Ω), W^{k₁,p}(Ω)]_θ = H^{s,p}(Ω)` for `1 < p < ∞`: by §7.1 it is the
  transfer of PseudodifferentialOperators §5.3's `[H^{s₀,p}, H^{s₁,p}]_θ = H^{s_θ,p}` on `ℝ^d`, with
  PDE §1.3's `W^{k,p} = H^{k,p}`. At `p = 1` the complex method is not claimed: `H^{1,1} ≠ W^{1,1}`
  on `ℝ^d` (PDE §1.3).
- **Hilbert scale.** For `p = 2` the complex method and the real method with `q = 2` give the
  restriction space `H^s(Ω)`. Stein's operator is bounded `H^s(Ω) → H^s(ℝ^d)` for every
  `s ≥ 0`, by interpolation between integer orders, so §7.1 applies to `(H^{s₀}(Ω), H^{s₁}(Ω))` and
  `[H^{s₀}(Ω), H^{s₁}(Ω)]_θ = H^{s_θ}(Ω)` for all real `0 ≤ s₀ < s₁`.

**Checks.**

- The indicator `u` of the part of `Ω` on one side of a hyperplane through `Ω` has
  `‖u(· + h) − u‖_p ≈ |h|^{1/p}`, so it lies in `(L^p, W^{1,p})_{1/2,∞}(Ω) = B^{1/2}_{p,∞}(Ω)`
  exactly for `p ≤ 2`, and in `[L^p, W^{1,p}]_{1/2}(Ω) = H^{1/2,p}(Ω)` exactly for `1 < p < 2`: at
  `p = 2` it lies in the first space and not in the second.

*Needs:* §1.2, §7.1; ClassicalApproximationSpaces CA-D06; PseudodifferentialOperators §5.3; PDE
§1.3 and §7.2.

### 7.3 Intrinsic norms of every order

Prove, for non-integer `s > 1` and `1 < p < ∞`: the intrinsic space `W^{s,p}(Ω)` of §1.1 is the
restriction space `B^s_{p,p}(Ω)`, with equivalent norms, and Stein's operator maps `W^{s,p}(Ω)`
boundedly into `W^{s,p}(ℝ^d)` (`steinExtension_bounded_fractional`). At `p = 2` this gives
`H^s(Ω) = W^{s,2}(Ω)` with equivalent norms for non-integer `s > 1`, since
`B^s_{2,2} = H^{s,2}` on `ℝ^d` (PDE §7.2); with §1.2 and §6.4, for every `s ≥ 0`.

*Route.* One inclusion is restriction: `U ∈ W^{s,p}(ℝ^d)` has `U|_Ω ∈ W^{s,p}(Ω)` with smaller norm.
For the other, let `m = ⌊s⌋`, `τ = s − m` and `K` the K-functional of `(W^{m,p}(Ω), W^{m+1,p}(Ω))`;
by §7.2 it suffices to prove, for `u ∈ W^{s,p}(Ω)`,
`∫_0^1 (t^{−τ}K(t, u))^p dt/t ≤ C(‖u‖_{W^{m,p}(Ω)} + [∇^m u]_{τ,p,Ω})^p`, since
`K(t, u) ≤ ‖u‖_{W^{m,p}(Ω)}` bounds the part `t ≥ 1`. Localize with §1.3's multipliers. In a chart,
decompose `u = u_t + (u − u_t)` with the **inner mollification**
`u_t(z) = ∫u(z + t(w + M e_y))η(w) dw`, `M > L + 1`, `η ∈ C_c^∞(B(0, 1))`, which only samples `u`
inside `Ω` near the graph (the cone of directions `w + M e_y`, `|w| < 1`, points into the epigraph
of an `L`-Lipschitz function). With the averaged modulus
`ω(f, t)^p = ∫_{|w|<1}‖f(· + t(w + M e_y)) − f‖^p_{L^p} dw`, the norms taken where both terms are
defined: `‖∇^{m+1}u_t‖_p ≤ Ct^{−1}ω(∇^m u, t)` (the derivative falls on `η`, and `∫∇η = 0`) and
`‖∇^m(u − u_t)‖_p ≤ Cω(∇^m u, t)`, so `K(t, u) ≤ C(ω(∇^m u, t) + t‖u‖_{W^{m,p}(Ω)})`. Finally
`∫_0^1 (t^{−τ}ω(f, t))^p dt/t ≤ C[f]^p_{τ,p,Ω}` by the substitution `h = t(w + M e_y)`, for which
`|h| ≈ Mt`.

**Checks.**

- Without the shift `M e_y` the mollification needs `u` outside `Ω` near the boundary; the shifted
  cone stays inside because `y + t(w_y + M) > φ(x + t w_x)` whenever `y > φ(x)` and `M > L + 1`.
- For `s` an integer the identity fails at `p ≠ 2`: `W^{1,p}(ℝ^d) ≠ B^1_{p,p}(ℝ^d)` for `p ≠ 2`, so
  the statement is for non-integer `s` only.

*Needs:* §1.1, §1.2, §1.3, §6.4, §7.2; NoncommutativeIntegration §2.2 (the K-functional);
ClassicalApproximationSpaces CA-D07; PDE §7.2 (`B^s_{2,2} = H^{s,2}`).

### Dependencies

Layers 1 and 6; ClassicalApproximationSpaces CA-D06 and CA-D07; NoncommutativeIntegration §2.2, §2.3
and §2.4; PseudodifferentialOperators §5.3; PDE §1.3 and §7.2.

## Layer 8: the spaces of Lions and Magenes and very weak solutions

`Ω` is a bounded Lipschitz domain, `1 < p < ∞` and `0 < s < 1`, unless stated otherwise;
`d(x) = dist(x, ∂Ω)`.

### 8.1 Hardy's inequality and density of test functions

Prove (Grisvard, §1.4.4 and Theorem 1.4.2.4):

- **Fractional Hardy inequality** (`lintegral_div_dist_rpow_le`). For `sp < 1`,
  `∫_Ω|u|^p d^{−sp} ≤ C‖u‖^p_{W^{s,p}(Ω)}` for every `u ∈ W^{s,p}(Ω)`; for `sp > 1` the same holds
  for every `u ∈ W^{s,p}_0(Ω)` (`lintegral_div_dist_rpow_le_of_one_lt` states it for test
  functions, and Fatou's lemma along an almost everywhere convergent subsequence passes it to the
  closure).
- **Zero extension** (`slobodeckijEnergy_indicator_ne_top_iff`). For `u ∈ W^{s,p}(Ω)`, the extension
  `ũ` of `u` by zero lies in `W^{s,p}(ℝ^d)` if and only if `∫_Ω|u|^p d^{−sp} < ∞`, since
  `[ũ]^p_{s,p,ℝ^d} = [u]^p_{s,p,Ω} + 2∫_Ω|u(x)|^p∫_{ℝ^d∖Ω}|x − y|^{−d−sp} dy dx` and the inner
  integral lies between `c d(x)^{−sp}` and `C d(x)^{−sp}`: the upper bound because `ℝ^d ∖ Ω` lies
  outside `B(x, d(x))`, the lower bound because the complement of a Lipschitz domain contains a
  cone of fixed aperture and height at every boundary point.
- **Density** (`dense_testFunctions_iff`). `C_c^∞(Ω)` is dense in `W^{s,p}(Ω)` if and only if
  `s ≤ 1/p`. For `s < 1/p` combine the two previous items with the density of `C_c^∞(Ω)` in the
  zero-extension space (inward translation in charts and mollification); at `s = 1/p`
  logarithmic cutoffs approximate `1` (Grisvard, Theorem 1.4.2.4). For `s > 1/p`,
  Hardy's inequality on `W^{s,p}_0(Ω)` excludes `u = 1`, since `∫_Ω d^{−sp} = ∞` for `sp ≥ 1`.

So `W^{s,p}_0(Ω) = W^{s,p}(Ω)` exactly for `s ≤ 1/p`, and the zero-extension space
`W̃^{s,p}(Ω) = {u : ũ ∈ W^{s,p}(ℝ^d)}` equals `W^{s,p}(Ω)` for `s < 1/p` and `W^{s,p}_0(Ω)` for
`s > 1/p`, while at `s = 1/p` it is the space `W^{1/p,p}_{00}(Ω)` of Lions and Magenes, strictly
smaller than `W^{1/p,p}(Ω)`.

**Checks.**

- `u = 1` on `Ω = (0, 1)`: `∫_0^1 min(x, 1 − x)^{−sp} dx < ∞` exactly for `sp < 1`, so
  `1 ∈ W̃^{s,p}` exactly for `sp < 1`, matching §1.1's jump check for its zero extension
  `1_{(0,1)}`.
- Linear cutoffs fail at the borderline. On `(0, 1)`, `v_n(x) = (1 − nx)_+ = v(nx)` has
  `[v_n]^p_{s,p,(0,1)} = n^{sp−1}[v]^p_{s,p,(0,n)}`, and `[v]_{s,p,(0,n)}` stays between two
  positive constants; so `min(1, nd) → 1` in `W^{s,p}` for `sp < 1` but not for `sp = 1`, where the
  proof needs logarithmic cutoffs.

*Needs:* §1.1, §1.2; PDE §1.6 (the charts); Mathlib's Fatou lemma
(`MeasureTheory.lintegral_liminf_le`).

### 8.2 `H^{1/2}_{00}` and the interpolation of `H¹₀`

Define `H^{1/2}_{00}(Ω) = {u ∈ H^{1/2}(Ω) : ∫_Ω|u|²/d < ∞}` with the norm
`(‖u‖²_{H^{1/2}(Ω)} + ∫_Ω|u|²/d)^{1/2}` (`halfZeroZeroSet`). Prove (Lions–Magenes I, Chapter 1,
§11):

- `H^{1/2}_{00}(Ω) = H̃^{1/2}(Ω)` is the zero-extension space of §8.1, and is a proper dense
  subspace of `H^{1/2}(Ω) = H^{1/2}_0(Ω)`; the function `1` lies in `H^{1/2}(Ω)` and not in
  `H^{1/2}_{00}(Ω)` (`one_notMem_halfZeroZero`).
- `[L²(Ω), H¹₀(Ω)]_s = (L²(Ω), H¹₀(Ω))_{s,2} = H̃^s(Ω)` for `0 < s < 1`, which is `H^s(Ω)` for
  `s < 1/2`, `H^s_0(Ω)` for `s > 1/2` and `H^{1/2}_{00}(Ω)` for `s = 1/2`.

*Route.* On the half-space `ℝ^d_+`, odd reflection `E_o` maps `L²(ℝ^d_+)` and `H¹₀(ℝ^d_+)` onto the
odd functions of `L²(ℝ^d)` and `H¹(ℝ^d)`, with restriction as inverse, so
`[L²(ℝ^d_+), H¹₀(ℝ^d_+)]_s` is the set of `u` with `E_o u ∈ H^s(ℝ^d)` (the functoriality of the
complex method, NoncommutativeIntegration §2.3, and PseudodifferentialOperators §5.3's
`[L², H¹]_s = H^s` on `ℝ^d`); and `E_o u ∈ H^s(ℝ^d)` if and only if `u ∈ H^s(ℝ^d_+)` and
`∫|u|²y^{−2s} < ∞`, because the cross terms `∫∫|u(y, x) + u(y′, x′)|²/|(y + y′, x − x′)|^{d+2s}`
over `y, y′ > 0` are bounded above and below by the Hardy term plus `[u]²_{s,2}`. Then localize with
PDE §1.6's charts; the bi-Lipschitz flattening preserves `L²` and `H¹₀` (Tau Ceti's
`W1p.normalEpigraphEquivL`), and §8.1 identifies the Hardy condition with `H̃^s(Ω)`.

**Checks.**

- On `Ω = (0, 1)`, `u = 1` has `∫_0^1 dx/min(x, 1 − x) = ∞`, so `1 ∉ H^{1/2}_{00}(0, 1)`, while
  `∫_0^1 min(x, 1 − x)^{−2s} dx < ∞` for `s < 1/2`, so `1 ∈ H̃^s(0, 1)` there.
- `u(x) = χ(x)(log(e/x))^{−1/2}` on `(0, 1)`, `χ` a cutoff near `0`, is the trace of
  `χ(|z|)(log(e/|z|))^{−1/2}` on a half-disk, whose Dirichlet integral `∫(log(e/r))^{−3} dr/r` is
  finite, so `u ∈ H^{1/2}(0, 1)`; it tends to `0` at `0`, but `∫u²/x ≥ c∫_0 dx/(x log(e/x)) = ∞`: an
  `H^{1/2}` function vanishing at the boundary need not lie in `H^{1/2}_{00}`.

*Needs:* §1.2, §8.1; NoncommutativeIntegration §2.3; PseudodifferentialOperators §5.3; PDE §1.6 (the
charts); Tau Ceti's `W1p0` and `W1p.normalEpigraphEquivL`.

### 8.3 Traces vanishing on a boundary part

Let `Γ ⊆ ∂Ω` be a boundary part admissible for PDE §1.8, and `W^{1,2}_Γ(Ω)` its space of functions
vanishing on `Γ` (PDE §1.8's `W^{1,p}_Γ` at `p = 2`). Prove: `T` maps `W^{1,2}_Γ(Ω)` onto
`{g ∈ H^{1/2}(∂Ω) : g = 0 σ-a.e. on Γ}`, with a bounded linear right inverse. Route: PDE §1.8
characterizes `W^{1,2}_Γ(Ω)` as the functions whose trace vanishes on `Γ`, and the right inverse of
§3.1 at `p = 2` maps such `g` into it. The restrictions `g|_{∂Ω∖Γ}` of this space are the space
`H^{1/2}_{00}(∂Ω ∖ Γ)` of Lions and Magenes on the boundary part; this roadmap does not give it an
intrinsic norm.

**Checks.**

- On the square with `Γ` one side, `g` equal to `1` on the opposite side and `0` elsewhere is not in
  `H^{1/2}(∂Ω)` (§2.2's check), so it is not the trace of any `u ∈ W^{1,2}_Γ(Ω)`, while the hat
  function equal to `0` at the ends of the opposite side is.

*Needs:* §2.1, §3.1; PDE §1.8.

### 8.4 Very weak solutions by transposition

Let `Ω` be a bounded `C^{1,1}` domain (PDE §9.1), `X = H²(Ω) ∩ H¹₀(Ω)`, and `H^{−1/2}(∂Ω)` the dual
of BoundaryIntegralEquationsAndBoundaryElements §1.2's trace space, which is `H^{1/2}(∂Ω)` with an
equivalent norm (§3.1 at `p = 2`). For `f ∈ L²(Ω)` and `g ∈ H^{−1/2}(∂Ω)`, `u ∈ L²(Ω)` is a **very
weak solution** of `−Δu = f`, `u = g` on `∂Ω` when `∫_Ω u(−Δφ) = ∫_Ω fφ − ⟨g, ∂_νφ⟩` for every
`φ ∈ X`, with `∂_νφ = γ_1φ ∈ H^{1/2}(∂Ω)` (§5.2, `m = 2`, `k = 1`). Prove
(Lions–Magenes I, Chapter 2):

- **Existence and uniqueness.** There is exactly one very weak solution, and
  `‖u‖_{L²(Ω)} ≤ C(‖f‖_{L²(Ω)} + ‖g‖_{H^{−1/2}(∂Ω)})`. Route: `−Δ : X → L²(Ω)` is an isomorphism
  (PDE §5.7 at `p = 2`, uniqueness by the energy identity in `H¹₀`), so the right side is a bounded
  functional of `−Δφ ∈ L²(Ω)`, represented by a unique `u` (Riesz).
- **Consistency.** If `g ∈ H^{1/2}(∂Ω)`, the weak solution `u ∈ H¹(Ω)` with `Tu = g` (PDE §4.2, with
  a lifting of `g` by §3.1) is the very weak solution, by Green's formula
  `∫_Ω(∇u · ∇φ + uΔφ) = ∫_{∂Ω}Tu ∂_νφ dσ` for `u ∈ H¹(Ω)`, `φ ∈ H²(Ω)` (GeometricMeasureTheory
  §6.2's divergence theorem and density).
- **`L²` data.** If `f = 0` and `g ∈ L²(∂Ω)`, then `u ∈ H^{1/2}(Ω)` with
  `‖u‖_{H^{1/2}(Ω)} ≤ C‖g‖_{L²(∂Ω)}`. Route: interpolate the solution operator between
  `H^{1/2}(∂Ω) → H¹(Ω)` and `H^{−1/2}(∂Ω) → L²(Ω)`, with
  `[H^{−1/2}(∂Ω), H^{1/2}(∂Ω)]_{1/2} = L²(∂Ω)` and `[L²(Ω), H¹(Ω)]_{1/2} = H^{1/2}(Ω)` (§7.2). The
  first is proved here: for a Hilbert space `V` compactly and densely embedded in a Hilbert space
  `H`, an orthonormal basis `e_k` of `H` with `‖v‖²_V = Σλ_k|⟨v, e_k⟩|²` diagonalizes the couple
  (NoncommutativeIntegration §2.3's complex method), and `[V*, V]_{1/2} = H` with equal norms when
  `V*` carries the dual norm of `V`; BoundaryIntegralEquationsAndBoundaryElements §1.2's norms on
  `H^{±1/2}(∂Ω)` are equivalent to these, which suffices. The embedding `H^{1/2}(∂Ω) → L²(∂Ω)` is
  compact by §2.3.

**Checks.**

- **The disk.** For `g = Σ_k a_k e^{ikθ}` the very weak solution is `u = Σ_k a_k r^{|k|}e^{ikθ}`,
  with `‖u‖²_{L²} = 2πΣ_k|a_k|²/(2|k| + 2)`: finite exactly when `Σ_k|a_k|²(1 + |k|)^{−1} < ∞`, that
  is `g ∈ H^{−1/2}`; and `‖∇u‖²_{L²} = 2πΣ_k|k||a_k|²`, the `H^{1/2}` seminorm, for the weak
  solution.
- **A Dirac mass is not allowed.** The Poisson kernel `P(z, ξ) = (1 − |z|²)/|z − ξ|²` of the disk,
  the solution with `g = 2πδ_ξ`, is not in `L²(Ω)`: near `ξ`, `P ≈ 2t/ρ²` at distance `ρ` and depth
  `t ≤ ρ`, and `∫ρ^{−2}ρ dρ` diverges; consistently `δ_ξ ∉ H^{−1/2}`, as `Σ_k(1 + |k|)^{−1} = ∞`.

*Needs:* §2.3, §3.1, §5.2, §7.2; PDE §4.2, §5.7 and §9.1;
BoundaryIntegralEquationsAndBoundaryElements §1.2; GeometricMeasureTheory §6.2;
NoncommutativeIntegration §2.3; Tau Ceti's Lax–Milgram theorem (`IsCoercive.solutionOfFunctional`)
and Mathlib's Riesz representation (`InnerProductSpace.toDual`).

### Dependencies

Layers 1, 2, 3, 5 and 7; PDE §1.6, §1.8, §4.2, §5.7 and §9.1;
BoundaryIntegralEquationsAndBoundaryElements §1.2; GeometricMeasureTheory §6.2;
NoncommutativeIntegration §2.3; PseudodifferentialOperators §5.3; Tau Ceti's `W1p0`, the epigraph
charts and Lax–Milgram; Mathlib's Fatou lemma and Riesz representation.

## Layer 9: Besov and Bessel potential spaces on Lipschitz domains

`Ω` is a bounded Lipschitz domain, `s ∈ ℝ`, and `1 ≤ p, q ≤ ∞` for the Besov spaces and
`1 < p < ∞` for the Bessel potential spaces, unless stated otherwise. `B^s_{p,q}(Ω)` and
`H^{s,p}(Ω)` are the restriction spaces of the Conventions, and `P_j` are PDE §7.1's
Littlewood–Paley blocks.

### 9.1 Local means

Let `C_L = {(y, x) : y < −L|x|}`, an open convex cone, closed under addition. Fix `κ ∈ ℕ` and
`a_0 ∈ C_c^∞(C_L)` with `∫a_0 = 1` and `∫z^αa_0(z) dz = 0` for `1 ≤ |α| ≤ κ`, and put
`a = a_0 − 2^{−d}a_0(·/2)` and `a_j = 2^{jd}a(2^j·)` for `j ≥ 1`. Then
`Σ_{j≤J}a_j = 2^{Jd}a_0(2^J·)` and `a` has vanishing moments of every order `≤ κ`. Prove:

- **Reproducing formula.** There are `b_0, b ∈ C_c^∞(C_L)`, `b` with vanishing moments of every
  order `≤ κ`, such that `F = Σ_{j≥0} b_j * a_j * F` in `𝓢′(ℝ^d)` for every tempered distribution
  `F`, with `b_j = 2^{jd}b(2^j·)`. Route: with `Φ = 𝓕a_0` and `u_j = Φ(2^{−j}·)`, `u_j → 1`, take a
  polynomial `g` with `g(0) = g′(0) = 0` and `g(u) − 1` divisible by `(1 − u)²`, and telescope
  `1 = g(u_0) + Σ_{j≥1}(g(u_j) − g(u_{j−1}))`. Then `g(u_0) = Φ r(Φ)` and
  `g(u_j) − g(u_{j−1}) = (u_j − u_{j−1}) h(u_j, u_{j−1})` with polynomials `r` and `h` without
  constant term and `h(1, 1) = 0`, and `u_j − u_{j−1} = 𝓕a_j`. So `b_0` and `b` are sums of
  convolution powers of `a_0` and of its dilate, supported in `C_L`, and `𝓕b = h(Φ, Φ(2·))` vanishes
  to order `κ + 1` at `0`, because `1 − Φ` does.
- **Analysis.** For `s < κ + 1`, `‖(2^{js}‖a_j * F‖_p)_j‖_{ℓ^q} ≤ C‖F‖_{B^s_{p,q}(ℝ^d)}` and
  `‖(Σ_j 4^{js}|a_j * F|²)^{1/2}‖_p ≤ C‖F‖_{H^{s,p}(ℝ^d)}`.
- **Synthesis.** For `s > −κ − 1` and functions `G_j` with finite right sides,
  `‖Σ_j b_j * G_j‖_{B^s_{p,q}(ℝ^d)} ≤ C‖(2^{js}‖G_j‖_p)_j‖_{ℓ^q}` and
  `‖Σ_j b_j * G_j‖_{H^{s,p}(ℝ^d)} ≤ C‖(Σ_j 4^{js}|G_j|²)^{1/2}‖_p`.

*Route.* Both bounds come from almost orthogonality: `|P_k(b_j * G)| ≤ C2^{−(κ+1)|j−k|}MG`
pointwise, `M` the maximal function, and the same for `a_j * P_kF`; the factor comes from the
vanishing moments when the kernel has the finer scale and from smoothness when it has the coarser
one, and against the weights `2^{(k−j)s}` it stays summable in the stated ranges of `s`. For the
Besov spaces `M` is not needed: the kernels of `P_k b_j` have `L¹` norm at most
`C2^{−(κ+1)|j−k|}`, and Young's inequality in `ℓ^q` concludes. For the Bessel potential spaces,
PDE §2.1's Fefferman–Stein inequality and DispersiveHarmonicAnalysis §1.2's square-function
characterization of `H^{s,p}` conclude.

**Checks.**

- With `g(u) = 3u² − 2u³`: `r(u) = 3u − 2u²` gives `b_0 = 3a_0 − 2a_0 * a_0`, with `∫b_0 = 1`, and
  `h(u, v) = 3(u + v) − 2(u² + uv + v²)`, which vanishes at `(1, 1)`. The simpler `g(u) = u` gives
  `h = 1`, so `b = δ_0`: a reproducing formula, but not with a function supported in the cone.
- `a_j * F` at a point `z` only uses `F` on `z + {(y, x) : y > L|x|}`, which lies above the
  `L`-Lipschitz graph `x ↦ z_y + L|x − z_x|` through `z`: the cone is what makes the analysis local
  to a special Lipschitz domain in §9.2.

*Needs:* PDE §2.1 (the Fefferman–Stein inequality), §7.1 and §7.2; DispersiveHarmonicAnalysis
§1.2.

### 9.2 Rychkov's extension operator

For a special Lipschitz domain `D = {(y, x) : y > φ(x)}`, `φ` `L`-Lipschitz, and a distribution
`f` on `D`, `a_j * f` is a smooth function on `D`, since `z − supp a_j` is a compact subset of `D`
for `z ∈ D`. **Rychkov's operator** is `𝔈f = Σ_{j≥0} b_j * (1_D(a_j * f))`. Prove (Rychkov 1999):

- `(𝔈f)|_D = f`, by §9.1's reproducing formula: on `D`, `b_j * (1_D G)` only uses `G` on `D`.
- `𝔈` maps `B^s_{p,q}(D)` into `B^s_{p,q}(ℝ^d)` and `H^{s,p}(D)` into `H^{s,p}(ℝ^d)` boundedly for
  every `|s| < κ + 1`. Route: for every extension `F` of `f`, `a_j * f = a_j * F` on `D`, so §9.1's
  synthesis and analysis bounds give `‖𝔈f‖ ≤ C‖F‖`; take the infimum over `F`.
- On a bounded Lipschitz domain, `𝔈_Ω f = χ_0 f + Σ_i χ̃_i 𝔈_{D_i}(χ_i f)`, with PDE §1.6's charts
  and a partition of unity `(χ_i)` subordinate to them, the special Lipschitz domains `D_i` of the
  charts, cutoffs `χ̃_i ∈ C_c^∞` of the chart cylinders equal to `1` on `supp χ_i`, and `χ_0 f`
  extended by zero, is one linear operator with `(𝔈_Ω f)|_Ω = f`, bounded
  `B^s_{p,q}(Ω) → B^s_{p,q}(ℝ^d)` and `H^{s,p}(Ω) → H^{s,p}(ℝ^d)` for all `|s| < κ + 1` and all `p`
  and `q` at once. Multiplication by `C_c^∞` functions and rigid motions are bounded on the spaces
  of `ℝ^d` (PseudodifferentialOperators §5.3).

So `B^s_{p,q}(Ω)` and `H^{s,p}(Ω)` are retracts of `B^s_{p,q}(ℝ^d)` and `H^{s,p}(ℝ^d)`, through
restriction and `𝔈_Ω`, compatibly in `s`, `p` and `q`. For `s > 0` their elements are functions in
`L^p(Ω)`, `H^{0,p}(Ω) = L^p(Ω)`, and `H^{k,p}(Ω) = W^{k,p}(Ω)` for `k ∈ ℕ` (§6.4); so for
`1 ≤ k < κ + 1`, `𝔈_Ω` is a second universal extension operator of `W^{k,p}(Ω)`, `1 < p < ∞`,
besides Stein's.

**Checks.**

- `f = 1` on the half-space `D = {y > 0}` (`L = 0`, `p = ∞`): `a_j * 1 = ∫a_j`, which is `1` for
  `j = 0` and `0` for `j ≥ 1`, so `𝔈1 = b_0 * 1_D`, equal to `∫b_0 = 1` on `D` and to `0` far below
  it.
- Zero extension is not such an operator: for a cutoff `χ` with `χ(0) ≠ 0`, `χ1_D ∉ H^s(ℝ^d)` for
  `s ≥ 1/2` (§1.1's jump check), while `𝔈1` is smooth.

*Needs:* §6.4, §9.1; PDE §1.6 (the charts); PseudodifferentialOperators §5.3 (multiplication by
smooth functions and changes of variables on `B^s_{p,q}(ℝ^d)` and `H^{s,p}(ℝ^d)`); Tau Ceti's
`Set.IsLipschitzDomainWith.exists_contDiff_partitionOfUnity`.

### 9.3 Interpolation in the full scale

Prove, for `0 < θ < 1`, real `s₀ ≠ s₁` and `s_θ = (1 − θ)s₀ + θs₁`, with equivalent norms:

- `[H^{s₀,p₀}(Ω), H^{s₁,p₁}(Ω)]_θ = H^{s_θ,p_θ}(Ω)`, `1/p_θ = (1 − θ)/p₀ + θ/p₁`, `1 < p₀, p₁ < ∞`;
- `(H^{s₀,p}(Ω), H^{s₁,p}(Ω))_{θ,q} = B^{s_θ}_{p,q}(Ω)` for `1 < p < ∞`;
- `(B^{s₀}_{p,q₀}(Ω), B^{s₁}_{p,q₁}(Ω))_{θ,q} = B^{s_θ}_{p,q}(Ω)` for `1 ≤ p, q₀, q₁, q ≤ ∞`.

Route: by §9.2's retraction with `κ + 1 > max(|s₀|, |s₁|)`, the identities are the transfers of
those on `ℝ^d`, which are PseudodifferentialOperators §5.3's for the first two and
ClassicalApproximationSpaces CA-B08 for the third, through the functoriality of both methods
(NoncommutativeIntegration §2.3 and §2.4). For `1 < p < ∞` and integers `0 ≤ s₀ < s₁` this is this
roadmap's §7.2 again.

**Checks.**

- For `0 ∈ Ω`, `δ_0` lies in `B^{−d/2}_{2,∞}(Ω) = (H^{−d}(Ω), L²(Ω))_{1/2,∞}` (PDE §7.2's Dirac
  check at `p = 2`) and not in `H^{−d/2}(Ω) = [H^{−d}(Ω), L²(Ω)]_{1/2}`: if `U ∈ H^{−d/2}(ℝ^d)`
  equals `δ_0` on `Ω`, then `χU = δ_0` for a cutoff `χ ∈ C_c^∞(Ω)` equal to `1` near `0`, and
  `∫(1 + |ξ|²)^{−d/2} dξ = ∞`.

*Needs:* §9.2; NoncommutativeIntegration §2.3 and §2.4; PseudodifferentialOperators §5.3;
ClassicalApproximationSpaces CA-B08; PDE §7.2 (the check).

### 9.4 Duality and the spaces `H̃^s`

For `s ∈ ℝ` and a closed `F ⊆ ℝ^d`, let `H^s_F = {U ∈ H^s(ℝ^d) : supp U ⊆ F}`. Prove (McLean,
Chapter 3):

- For every open `Ω ⊆ ℝ^d`, with `H^s(Ω)` the restriction space of the Conventions, the pairing
  extending `(u, v) ↦ ∫_Ω uv` identifies `H^s(Ω)*` with `H̃^{−s}(Ω)` and `H̃^s(Ω)*` with
  `H^{−s}(Ω)`, isometrically. Route: `H^s(Ω)` is the quotient
  `H^s(ℝ^d)/H^s_{ℝ^d∖Ω}`, whose dual is the annihilator of `H^s_{ℝ^d∖Ω}` in `H^{−s}(ℝ^d)`; that is
  `H̃^{−s}(Ω)`, because the annihilator of `C_c^∞(Ω)` in `H^s(ℝ^d)` is `H^s_{ℝ^d∖Ω}`. The second
  identification is the dual statement, and `H^s(ℝ^d)* = H^{−s}(ℝ^d)` is the weighted Plancherel
  pairing.
- On a bounded Lipschitz domain, `H̃^s(Ω) = H^s_{Ω̄}` for every `s`: translate a `U ∈ H^s_{Ω̄}` into
  `Ω` in each chart and mollify.
- On a bounded Lipschitz domain, restriction is an isomorphism of `H̃^s(Ω)` onto `H^s(Ω)` for
  `0 ≤ s < 1/2` and onto `H^s_0(Ω)` for `1/2 < s ≤ 1` (§8.1, §8.2 and Tau Ceti's `W1p0`). So
  `H^{−s}(Ω) = H^s(Ω)*` for `|s| < 1/2` and `H^{−1}(Ω) = H¹₀(Ω)*`.

**Checks.**

- `Ω = (0, 1)`, `s = 1/2`: `H̃^{1/2}(0, 1) = H^{1/2}_{00}(0, 1)` (§8.2), so `H^{−1/2}(0, 1)` is the
  dual of `H^{1/2}_{00}`, strictly larger than `H̃^{−1/2}(0, 1) = H^{1/2}(0, 1)*`. With
  `d(x) = min(x, 1 − x)`, the function `w = (d log(e/d))^{−1}` gives `ℓ(v) = ∫_0^1 vw`, bounded on
  `H^{1/2}_{00}` by Cauchy–Schwarz, since `∫_0^{1/2} dx/(x log(e/x)²) = 1/log(2e)`; but for the
  logarithmic cutoffs `0 ≤ v_n ↑ 1` of §8.1, bounded in `H^{1/2}(0, 1)`,
  `ℓ(v_n) → ∫_0^1 w = ∞`.

*Needs:* §8.1, §8.2; PDE §1.6 (the charts); Tau Ceti's `W1p0`; Mathlib's `BesselPotentialSpace`.

### 9.5 Traces of Besov spaces

For `0 < α < 1`, `1 ≤ p < ∞` and `1 ≤ q ≤ ∞`, the **Besov space** `B^α_{p,q}(∂Ω)` is the space of
`g ∈ L^p(σ)` with finite
`‖g‖_{L^p(σ)} + ‖(2^{να}(2^{ν(d−1)}∫∫_{|x−y|<2^{−ν}}|g(x) − g(y)|^p dσ dσ)^{1/p})_{ν≥0}‖_{ℓ^q}`
(`boundaryBesovENorm`). Prove (Jonsson–Wallin 1984; Jerison–Kenig 1995):

- At `q = p` it is §2.1's `W^{α,p}(∂Ω)` with an equivalent norm (`boundaryBesovENorm_equiv`):
  splitting `|x − y| < 1` into dyadic shells, `Σ_ν 2^{ν(d−1+αp)}∫∫_{|x−y|<2^{−ν}}|g(x) − g(y)|^p` is
  comparable with the part `|x − y| < 1` of `[g]^p_{α,p,∂Ω}`, and the part `|x − y| ≥ 1` is at most
  `2^pσ(∂Ω)‖g‖^p_{L^p(σ)}`.
- **Trace.** For `1/p < s < 1 + 1/p`, the limits `Rf(x) = lim_{r→0}⨍_{B(x,r)∩Ω}f` exist for σ-almost
  every `x` and define a bounded linear operator `R : B^s_{p,q}(Ω) → B^{s−1/p}_{p,q}(∂Ω)` with a
  bounded linear right inverse; on `B^s_{p,q}(Ω) ∩ W^{1,p}(Ω)` it is PDE §1.6's trace.

*Route.* By §9.2 work with `F = 𝔈_Ω f` on `ℝ^d`, whose σ-almost every boundary point is a Lebesgue
point; one-sided averages converge too, since `|B(x, r) ∩ Ω| ≥ c|B(x, r)|`.
- *Restriction.* Split `F = Σ_k P_kF`. A function `G` with frequencies at most `2^{k+1}` is
  `G * Θ_k` for a Schwartz `Θ_k = 2^{kd}Θ(2^k·)`, so Jensen's inequality and `σ(B(x, r)) ≤ Cr^{d−1}`
  give `‖G‖_{L^p(σ)} ≤ C2^{k/p}‖G‖_p`, and the same argument for `sup_{B(x,2^{−k})}|∇G|` bounds the
  differences over `|x − y| < 2^{−ν}`, `ν ≥ k`, with an extra factor `2^{k−ν}`. With `α = s − 1/p`
  the resulting kernels `2^{−(k−ν)α}` for `k ≥ ν` and `2^{−(ν−k)(1−α)}` for `k < ν` are summable
  because `0 < α < 1`, and Young's inequality in `ℓ^q` concludes.
- *Extension.* `ℰg = Σ_jϕ_j⨍_{B(x_j,r_j)∩∂Ω}g dσ` over the Whitney cubes `Q_j` of `ℝ^d ∖ ∂Ω` of
  diameter at most `1`, with §6.1's partition of unity `(ϕ_j)`, `x_j ∈ ∂Ω` nearest to `Q_j` and
  `r_j = diam Q_j`, multiplied by a cutoff equal to `1` near `∂Ω`. It satisfies `Rℰg = g`, and it
  maps `B^α_{p,q}(∂Ω)` into `B^{α+1/p}_{p,q}(ℝ^d)`, by the second-order modulus description of
  `B^{α+1/p}_{p,q}(ℝ^d)` (ClassicalApproximationSpaces CA-D05 with `r = 2`) estimated cube by cube
  from the oscillation of `g` on `B(x_j, Cr_j)`.

**Checks.**

- Scaling on the half-space: `F_λ = F(λ·)` has
  `‖F_λ‖_{Ḃ^s_{p,q}(ℝ^d)} = λ^{s−d/p}‖F‖_{Ḃ^s_{p,q}(ℝ^d)}` for `λ = 2^m` (PDE §7.2's dilation
  check), and the two sides are comparable uniformly in `λ > 0`; the
  homogeneous part of the norm of `g_λ = g(λ·)` on `ℝ^{d−1}` scales as `λ^{α−(d−1)/p}`; the powers
  agree exactly for `α = s − 1/p`.
- `p = q = 2`, `s = 1`: `B^1_{2,2}(Ω) = H¹(Ω)` and `B^{1/2}_{2,2}(∂Ω) = H^{1/2}(∂Ω)`, which is
  §3.1's theorem at `p = 2`.
- Below the range there is no trace: for `1 < p < ∞`, `q = p` and `s < 1/p`, `C_c^∞(Ω)` is dense in
  `B^s_{p,p}(Ω) = W^{s,p}(Ω)` (§1.2, §8.1), so a bounded operator into `L^p(σ)` vanishing on
  `C_c^∞(Ω)` vanishes, and cannot send `1` to `1`.

*Needs:* §1.2, §2.1, §6.1, §8.1, §9.2; PDE §1.6 (the trace and the charts), §7.1 and §7.2;
ClassicalApproximationSpaces CA-D05; §3.1 (the check).

### Dependencies

Layers 1, 2, 3, 6 and 8; PDE §1.6, §2.1, §7.1 and §7.2; DispersiveHarmonicAnalysis §1.2;
NoncommutativeIntegration §2.3 and §2.4; PseudodifferentialOperators §5.3;
ClassicalApproximationSpaces CA-B08 and CA-D05; Tau Ceti's partition of unity of a bounded Lipschitz
domain; Mathlib's Bessel potential spaces.

## Layer 10: extension beyond Lipschitz domains

`d ≥ 2`, `k ≥ 1` and `1 ≤ p ≤ ∞`. Layer 6 extends from Lipschitz domains; this layer extends from
the larger class of Jones' `(ε, δ)` domains and shows by an outward cusp that some geometric
condition is needed.

### 10.1 `(ε, δ)` domains

For `0 < ε ≤ 1` and `0 < δ ≤ ∞`, an open set `Ω` is an **`(ε, δ)` domain** (`IsEpsDeltaDomain`)
if every two points `x, y ∈ Ω` with `|x − y| < δ` are joined by a rectifiable path `γ` in `Ω` of
length at most `|x − y|/ε` whose points satisfy `d(z) ≥ ε|x − z||y − z|/|x − y|` (Jones 1981). In
Lean the path is a Mathlib `Path x y` and its length its `eVariationOn`. Prove:

- **Lipschitz domains** (`Set.IsLipschitzDomainWith.isEpsDeltaDomain`). A bounded Lipschitz domain
  is an `(ε, δ)` domain for some `ε, δ > 0` depending on its chart data: in a chart, join `x` and
  `y` through the points `x + h e_y` and `y + h e_y`, `h = M|x − y|` with `M` depending on `L`,
  which stay in the epigraph at height comparable to `|x − y|`; points far apart relative to the
  chart size are excluded by `δ`.
- **Measure of the boundary.** If the connected components of an `(ε, δ)` domain `Ω` have diameter
  at least `r > 0`, then `|∂Ω| = 0`. For `x ∈ ∂Ω` and small `ρ`, take two points of one component at
  distance `ερ/2`, the first within `ρ/4` of `x`; the point of an admissible path between them
  equidistant from both is the centre of a ball of radius `ε²ρ/8` inside `Ω ∩ B(x, ρ)`. So no point
  of `∂Ω` is a Lebesgue density point of `∂Ω`.

**Checks.**

- The half-space `{y > 0}` is an `(ε, ∞)` domain with `ε = 2/9`: for `r = |x − y|` and `h = r/2`,
  the path `x → x + he_y → y + he_y → y` has length at most `2r ≤ r/ε`; on the vertical pieces
  `d(z) ≥ |x − z|` (or `|y − z|`) and the other factor is at most `3r/2`, which needs `ε ≤ 2/3`;
  on the middle piece `d(z) ≥ r/2` and both factors are at most `3r/2`, which needs
  `ε · (9/4)r ≤ r/2`.
- The slit disk is not an `(ε, δ)` domain for any `ε, δ`: points `x, y` at distance `t` above and
  below the slit at distance `1/2` from its tip have `|x − y| = 2t`, and every path between them
  in `Ω` has length at least `1`, more than `2t/ε` for small `t`.
- The cusp of §10.3 is not one either: for `x = (t, 0)`, `y = (2t, 0)` and a point `z` of an
  admissible path with `|x − z| = |y − z|` (it exists by the intermediate value theorem),
  `|x − z|, |y − z| ≥ t/2`, so `|x − z||y − z|/|x − y| ≥ t/4`; while `z` lies within `t/ε` of `x`,
  so its height is at most `(1 + 1/ε)t` and `d(z) ≤ ((1 + 1/ε)t)^β`. And `εt/4 ≤ ((1 + 1/ε)t)^β`
  fails for `β > 1` and small `t`.

*Needs:* PDE §1.6 (the charts); Mathlib's `Path`, `eVariationOn` and `Metric.infEDist`.

### 10.2 Jones' extension theorem

Prove (`exists_jonesExtension`; Jones 1981): if `Ω` is an `(ε, δ)` domain whose connected components
have diameter at least `r > 0`, then for every `k ≥ 1` there is one linear operator
`Λ_k : W^{k,p}(Ω) → W^{k,p}(ℝ^d)`, the same for every `1 ≤ p ≤ ∞`, with `(Λ_k u)|_Ω = u` and
`‖Λ_k u‖_{W^{k,p}(ℝ^d)} ≤ C‖u‖_{W^{k,p}(Ω)}`, `C` depending on `d, k, p, ε, δ` and `r` and not
otherwise on `Ω`.

*Route.*
1. Take §6.1's Whitney cubes `𝒲_1` of `Ω` and `𝒲_2` of `ℝ^d ∖ Ω̄`. Every cube `Q ∈ 𝒲_2` of side
   below a threshold depending on `ε`, `δ` and `r` has a **reflected cube** `Q* ∈ 𝒲_1` with
   `ℓ(Q) ≤ ℓ(Q*) ≤ 4ℓ(Q)` and `dist(Q, Q*) ≤ Cℓ(Q)`, and touching small cubes `Q_1, Q_2` have
   reflected cubes joined by a chain of at most `C(ε)` cubes of `𝒲_1` of comparable size, from the
   path condition.
2. For a cube `S`, let `π_S u` be the `L²(S)`-orthogonal projection of `u` onto the polynomials of
   degree `< k`; it is bounded on every `L^p(S)`, which is what makes `Λ_k` independent of `p`. The
   Poincaré inequality of order `k`, `‖∂^α(u − π_S u)‖_{L^p(S)} ≤ Cℓ(S)^{k−|α|}‖∇^k u‖_{L^p(S)}` for
   `|α| ≤ k` and `1 ≤ p ≤ ∞`, follows from SobolevPolynomialApproximation §4.1 on `S`, which is
   star-shaped with respect to its inscribed ball with chunkiness `2√d`: with `Qu` that section's
   polynomial of degree `< k`, `u − π_S u = (1 − π_S)(u − Qu)` since `π_S` fixes polynomials, and
   `‖∂^απ_S w‖_{L^p(S)} ≤ Cℓ(S)^{−|α|}‖w‖_{L^p(S)}` by scaling. Along a chain it bounds
   `π_{Q_1*}u − π_{Q_2*}u` on `Q_1`.
3. Put `Λ_k u = u` on `Ω` and `Λ_k u = Σ_Q ϕ_Q π_{Q*}u` on `ℝ^d ∖ Ω̄`, the sum over the small cubes
   of `𝒲_2` with §6.1's partition of unity `(ϕ_Q)`. Since `Σ_Qϕ_Q = 1` near `Ω̄`, `∂^α` of the sum
   only sees the differences of neighbouring polynomials, bounded by step 2. Farther from `Ω̄` the
   sum is cut off, and the factors `ℓ(Q)^{−|α|}` from `∂^αϕ_Q` and the size of `π_{Q*}u` are bounded
   by constants depending on the threshold.
4. `Λ_k u ∈ W^{k,p}(ℝ^d)`: since `|∂Ω| = 0` (§10.1), its derivatives off `∂Ω` determine it, and they
   are its weak derivatives across `∂Ω`, by testing against `C_c^∞(ℝ^d)` and estimating the
   contribution of the thin neighbourhoods of `∂Ω` covered by small Whitney cubes of both sides
   with step 2 (Jones 1981).

**Checks.**

- On the slit disk the slit lies in `∂Ω` but touches no cube of `ℝ² ∖ Ω̄`, so step 3 adds nothing
  near it, and §1.3's function `θχ`, which jumps across the slit, has no weak derivative there:
  step 4 is where the path condition, which the slit disk fails (§10.1), is used.
- `k = 1`, `p = ∞`: `π_S u = ⨍_S u`, the `L²` projection onto constants. On a convex domain every
  `u ∈ W^{1,∞}` is Lipschitz with constant `‖∇u‖_∞`, and Mathlib's `LipschitzOnWith.extend_real`,
  truncated at `±‖u‖_∞`, gives an extension in `W^{1,∞}(ℝ^d)` without any cubes, but one that
  depends nonlinearly on `u`.

*Needs:* §6.1, §10.1; SobolevPolynomialApproximation §4.1 (Bramble–Hilbert); PDE §1.4 (the
Lipschitz representative, in the checks); Tau Ceti's `Wkp`, `Wkp.restrictL` and
`Wkp.iteratedGradientL`.

### 10.3 The outward cusp

For `β > 1`, the **outward cusp** is `Ω_β = {(y, x) : 0 < y < 1, |x| < y^β}` (`cuspSet`). Prove
(`not_exists_extension_cusp`; Maz'ya–Poborchi): for `1 ≤ p < (d − 1)β + 1` there is
`u ∈ W^{1,p}(Ω_β)` that is the restriction of no `U ∈ W^{1,p}(ℝ^d)`; so `Ω_β` admits no extension
operator on `W^{1,p}`, bounded or not. With `D_β = (d − 1)β + 1`, the exponent of the volume of
`Ω_β ∩ {y < t}`, take `u = y^{−γ}`:

- `u ∈ W^{1,p}(Ω_β)` exactly when `(γ + 1)p < D_β`, since the section at height `y` has measure
  `c y^{(d−1)β}` and `|∇u| = γy^{−γ−1}`;
- if `p < d`, an extension would lie in `L^{p*}` (Tau Ceti's Sobolev embedding
  `W1p0.sobolevEmbeddingL` after a cutoff), which fails for `γp* ≥ D_β`; and
  `D_β/p* < D_β/p − 1` because `D_β/p − D_β/p* = D_β/d > 1`;
- if `p = d`, an extension would lie in `L^q` near `0` for every `q < ∞`, by the case `p < d`
  applied to exponents below `d`, which fails for `γ > 0` and `q ≥ D_β/γ`;
- if `d < p < D_β`, an extension would be bounded near `0` by Morrey's embedding, which fails for
  `0 < γ < D_β/p − 1`.

The inward cusp `ℝ^d ∖ Ω̄_β`, intersected with a ball, is not covered by this argument; its
extension problem is not part of this roadmap.

**Checks.**

- `d = 2`, `β = 2`, `p = 2`: `D_β = 3`, and `u = y^{−1/4}` has `∫|∇u|²` over `Ω_2` equal to
  `∫_0^1 (1/16)y^{−5/2}·2y² dy = (1/8)∫_0^1 y^{−1/2} dy = 1/4`, while
  `∫_{Ω_2}|u|^q = ∫_0^1 2y^{2−q/4} dy = ∞` for `q ≥ 12`.
- `β = 1` is a Lipschitz cone, and `D_β = d` leaves no `p` in the range `d < p < D_β` and no `γ` for
  `p < d`: Stein's operator extends there.

*Needs:* Tau Ceti's `Wkp`, `W1p0.sobolevEmbeddingL` and the Morrey embedding
(`W1p.morreyRepresentative`).

### Dependencies

§6.1; PDE §1.4 and §1.6; SobolevPolynomialApproximation §4.1; Tau Ceti's `Wkp`, the Sobolev and
Morrey embeddings; Mathlib's paths, variation, the extended distance to a set and McShane extension.

## Scope and ownership

This roadmap owns: the Sobolev–Slobodeckij spaces `W^{s,p}(Ω)` of every order `s > 0` on open sets,
their completeness, extension of order `0 < s < 1` from bounded Lipschitz domains, their embeddings
and compactness; the boundary spaces `W^{s,p}(∂Ω)`, `0 < s < 1`, `1 ≤ p < ∞`, of bounded Lipschitz
domains, their description in charts, density, embeddings and compactness; Gagliardo's trace
theorem for `1 < p < ∞` with a linear right inverse, the trace onto `L¹(∂Ω)` at `p = 1` with its
nonlinear lifting, the trace onto the Lipschitz functions at `p = ∞`, and the trace Sobolev
inequality; the multiplicative trace inequality, the compactness of the trace and equivalent norms
with a boundary term; the boundary spaces of order `s ≥ 1` on `C^{k,1}` domains, the trace theorem
of higher order with its kernel, and changes of variables of higher order; Whitney's
decomposition, the regularized distance, Stein's function and Stein's universal extension
operator; real and complex interpolation of `W^{k,p}(Ω)` on bounded Lipschitz domains and the
intrinsic norms of every order; the fractional Hardy inequality on Lipschitz domains, the density
of `C_c^∞(Ω)` in `W^{s,p}(Ω)`, the space `H^{1/2}_{00}(Ω)` and the interpolation of `H¹₀(Ω)`,
traces vanishing on a boundary part, and very weak solutions of the Dirichlet problem by
transposition; local means, Rychkov's universal extension operator, the restriction spaces
`B^s_{p,q}(Ω)` and `H^{s,p}(Ω)` of every real order on Lipschitz domains with their interpolation,
duality and the spaces `H̃^s(Ω)`, and the traces of Besov spaces; `(ε, δ)` domains, Jones'
extension theorem and the outward cusp.

- **PDE** owns the integer-order theory on domains: Sobolev spaces on intervals and the
  zero-boundary spaces (§1.1, §1.2), the agreement `W^{k,p} = H^{k,p}` on `ℝ^d` (§1.3), the Sobolev
  embeddings on `ℝ^d` and on bounded Lipschitz domains and the Lipschitz representatives of
  `W^{1,∞}` (§1.4), the Poincaré inequalities (§1.5), and Lipschitz domains with their surface
  measure, first-order trace (also at `p = ∞`), extension operators for `1 ≤ p ≤ ∞` and Rellich
  theorem (§1.6). It also owns functions vanishing on a boundary part (§1.8), the maximal function
  and the Fefferman–Stein inequality (§2.1), the Dirichlet problem with boundary data (§4.2), the
  `W^{2,p}` Dirichlet theorem on `C^{1,1}` domains (§5.7), Littlewood–Paley theory and Besov spaces
  on `ℝ^d` (§7.1, §7.2), and the `C^{1,1}` domains themselves (§9.1). Nothing of these is restated
  here; Layer 3 sharpens §1.6's trace to its exact range, and Layer 6 replaces §1.6's first-order
  extension operators by one operator for every order.
- **SobolevPolynomialApproximation** owns the polynomial side of `W^{k,p}`: composition with `C^k`
  diffeomorphisms (§2.1), the Bramble–Hilbert lemma on domains star-shaped with respect to a ball
  (§4.1), the compact embedding `W^{k+1,p}(Ω) → W^{k,p}(Ω)` on bounded Lipschitz domains (§4.3) and
  the density of functions smooth up to the boundary on star-shaped domains (§5.2). This roadmap's
  §10.2 uses §4.1 on cubes; its §5.3 adds `C^{m−1,1}` maps and fractional orders, and its §6.4
  density on bounded Lipschitz domains.
- **EllipticSystemsAndElasticity** owns, in §7.1, the `C^{k+1,1}` domains for `k ≥ 1`. This
  roadmap's Layer 5 writes them, and PDE §9.1's `C^{1,1}` domains, in the chart form of PDE §1.6
  (`IsCkOneDomainWith`), and owns none of the classes.
- **ClassicalApproximationSpaces** owns the spaces of `ℝ^d` and their interpolation (CA-B08, CA-D05,
  CA-D06, CA-D07), and leaves Besov spaces on domains as restrictions and their traces outside its
  scope; this roadmap's Layers 1, 7 and 9 own them.
- **NoncommutativeIntegration** owns, in §2.2, §2.3 and §2.4, compatible Banach couples, the
  K-functional, and the real and complex interpolation methods with their functoriality, which makes
  them compatible with retractions; this roadmap uses them as they are, as
  ClassicalApproximationSpaces and OperatorsOnBochnerSpaces do. PseudodifferentialOperators' Scope
  and ownership describes its generic couples and methods as the same objects.
- **PseudodifferentialOperators** owns, in §5.3, the interpolation of the Bessel and Besov scales of
  `ℝ^d`, and multiplication and changes of variables on them. Sobolev spaces on closed manifolds are
  its Layer 5's: it patches its local estimates to compact bundles. This roadmap treats domains of
  `ℝ^d` and their boundaries, which are not closed manifolds.
- **OperatorsOnBochnerSpaces** owns, in §6.3, the Gagliardo energy, the fractional Sobolev space of
  order `0 < s < 1` on an open set with its completeness, and on `ℝ^d` the identity
  `(L^p, W^{1,p})_{s,p} = W^{s,p}`; this roadmap's §1.1 builds every order on it, and the identity
  of this roadmap's §7.2 on bounded Lipschitz domains is the domain form of the last.
- **BoundaryIntegralEquationsAndBoundaryElements** owns, in Layer 1, the space `H^s(∂Ω)`,
  `0 < s < 1`, with its dual, the trace onto `H^{1/2}(∂Ω)` and the outer normal; the boundary
  measure is PDE §1.6's. This roadmap's Layers 2 and 3 are the `L^p` forms for `0 < s < 1`, which
  agree with it at `p = 2`.
- **GeometricMeasureTheory** owns, in §6.2, the divergence theorem on bounded Lipschitz domains, and
  in §6.3 the trace of `BV(Ω)` on bounded Lipschitz domains. This roadmap's §3.2 treats
  `W^{1,1}(Ω) ⊂ BV(Ω)` with the Sobolev trace of PDE §1.6, which is the restriction of the `BV`
  trace; neither roadmap consumes the other's trace.
- **DispersiveHarmonicAnalysis** owns, in §1.2, the square-function characterization of
  `H^{s,p}(ℝ^d)`, and leaves Triebel–Lizorkin spaces with `q ≠ 2` outside its scope; so does this
  roadmap.
- **HardyHilbertAndCarlemanInequalities** owns Hardy's inequalities on the half-line (§2.2, §2.3),
  and lists Hardy inequalities with the distance to the boundary of a convex or mean-convex domain
  beyond its scope. The fractional Hardy inequality of this roadmap's §8.1, on Lipschitz domains, is
  owned here.
- **SobolevDifferentialForms** owns Sobolev spaces of differential forms and leaves fractional trace
  spaces of forms outside its scope. This roadmap treats scalar functions only.
- **GalerkinMethodsAndLagrangeFiniteElements** lists interpolation estimates in fractional Sobolev
  spaces beyond its scope, because they need fractional Sobolev spaces on domains; this roadmap's
  Layer 1 builds them.
- Not part of this roadmap: Triebel–Lizorkin spaces with `q ≠ 2`, and spaces with `p < 1` or
  `q < 1`; Sobolev spaces on closed manifolds; tangential trace spaces such as `H^{−1/2}(div_Γ)` on
  Lipschitz boundaries; Orlicz, variable-exponent and weighted Sobolev spaces; Peetre's theorem
  that the trace at `p = 1` has no bounded linear right inverse; the converse of Jones' theorem and
  the characterization of planar extension domains; extension from inward cusps; boundary spaces of
  order `s ≥ 1` on Lipschitz boundaries; traces of `H^{s,p}(Ω)` beyond §3.1 and §9.5; complex
  interpolation of `W^{k,p}(Ω)` at `p = 1` and `p = ∞`; an extension operator bounded on
  `B^s_{p,q}(Ω)` for every real `s` at once; an intrinsic norm on `H^{1/2}_{00}` of a boundary part;
  Robin and other boundary problems with rough data beyond §4.3 and §8.4; and fractal boundaries.

## Exact supplier contracts

### From Mathlib

At the revision `1b1ccf4` pinned by the content repository's `lake-manifest.json`:

- `MeasureTheory.lintegral_liminf_le` (`Mathlib/MeasureTheory/Integral/Lebesgue/Add.lean`) and
  `MeasureTheory.eLpNorm_add_le`
  (`Mathlib/MeasureTheory/Function/LpSeminorm/TriangleInequality.lean`): Fatou's lemma, used in
  §2.1, §3.1 and §8.1, and Minkowski's inequality, used in §2.1.
- `MeasureTheory.lintegral_image_eq_lintegral_abs_det_fderiv_mul`
  (`Mathlib/MeasureTheory/Function/Jacobian.lean`) and Rademacher's theorem
  `LipschitzWith.ae_differentiableAt` (`Mathlib/Analysis/Calculus/Rademacher.lean`): changes of
  variables by bi-Lipschitz maps, used in §1.1 and §2.2.
- `BoundedContinuousFunction.arzela_ascoli`
  (`Mathlib/Topology/ContinuousMap/Bounded/ArzelaAscoli.lean`): used in §1.3.
- `MeasureTheory.Measure.euclideanHausdorffMeasure` with its notation `μHE[d]`
  (`Mathlib/Geometry/Euclidean/Volume/Measure.lean`): the surface measure, used from Layer 2 on.
- `ContinuousLinearMap.isOpenMap` (`Mathlib/Analysis/Normed/Operator/Banach.lean`): the open
  mapping theorem, used in §3.2.
- `LipschitzOnWith.extend_real` (`Mathlib/Topology/MetricSpace/Lipschitz.lean`): McShane's
  extension, used in §3.3 and §10.2.
- `Real.young_inequality_of_nonneg` (`Mathlib/Analysis/MeanInequalities.lean`): used in §4.1.
- `Metric.infDist` and `Metric.infEDist` (`Mathlib/Topology/MetricSpace/HausdorffDistance.lean`):
  the distance to a set, used in §6.1, and the extended distance `d(x)` of the Conventions, used in
  Layer 8 and §10.1.
- `ContDiffBump` (`Mathlib/Analysis/Calculus/BumpFunction/Basic.lean`) and `iteratedFDeriv`
  (`Mathlib/Analysis/Calculus/ContDiff/FTaylorSeries.lean`): bump functions and derivatives, used in
  §6.1.
- `Metric.ediam` (`Mathlib/Topology/EMetricSpace/Diam.lean`): the diameter of the components of an
  `(ε, δ)` domain, used in §10.2.
- `Complex.GammaIntegral` (`Mathlib/Analysis/SpecialFunctions/Gamma/Basic.lean`),
  `AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`
  (`Mathlib/Analysis/Analytic/Uniqueness.lean`) and
  `MeasureTheory.integral_Ioi_of_hasDerivAt_of_tendsto`
  (`Mathlib/MeasureTheory/Integral/IntegralEqImproper.lean`): the moments of Stein's function in
  §6.2.
- `InnerProductSpace.toDual` (`Mathlib/Analysis/InnerProductSpace/Dual.lean`): the Riesz
  representation, used in §8.4.
- `BesselPotentialSpace` (`Mathlib/Analysis/FunctionalSpaces/BesselPotentialSpace.lean`) and
  `TemperedDistribution.MemSobolev` (`Mathlib/Analysis/Distribution/Sobolev.lean`): the spaces
  `H^{s,p}(ℝ^d)`, used in §1.2, §6.4, §7.2, §7.3 and Layer 9.
- `Path` (`Mathlib/Topology/Path.lean`) and `eVariationOn`
  (`Mathlib/Topology/EMetricSpace/BoundedVariation.lean`): paths and their length, used in §10.1.
- Mathlib has no Sobolev spaces on domains, no trace theorem and no extension operator.

### From Tau Ceti

At the revision `2fd255d` pinned by the content repository's `lake-manifest.json` (file paths under
`TauCeti/`):

- `Wkp` with `Wkp.value`, `Wkp.valueL`, `Wkp.iteratedGradient` and `Wkp.iteratedGradientL`
  (`Analysis/Sobolev/Wkp/Basic.lean`), and `TauCeti.IteratedGradient`
  (`Analysis/Calculus/IteratedGradient.lean`): the spaces `W^{k,p}(Ω)` and their derivatives, used
  throughout.
- `Wkp.restrictL` (`Analysis/Sobolev/Wkp/Restriction.lean`): restriction to open subsets, used in
  §1.1, §6.4 and §10.2.
- `W1p` with `W1p.value` and `W1p.gradient` (`Analysis/Sobolev/W1p/Basic.lean`), `Wkp0` with
  `Wkp0.ofTestFunctionₗ` (`Analysis/Sobolev/Wkp/Zero.lean`) and `W1p0`
  (`Analysis/Sobolev/W1p/Zero.lean`): the first-order spaces and the spaces with zero boundary
  values, used in Layers 3, 4 and 8 and in §5.2 and §9.4.
- `Set.IsLipschitzDomainWith` and `Set.IsLipschitzChartWith`, with `Set.isLipschitzDomainWith_iff`
  and `Set.isLipschitzDomainAtWith_iff` (`Analysis/Sobolev/LipschitzDomain/Basic.lean`): PDE §1.6's
  Lipschitz domains and charts, used throughout and in the definition of `IsCkOneDomainWith`.
- `Set.IsLipschitzChartWith.lintegral_frontier_inter_eq`
  (`Analysis/Sobolev/LipschitzDomain/SurfaceMeasure.lean`): the surface measure in a chart, used in
  §2.1 and §2.2.
- `Set.IsLipschitzDomainWith.exists_contDiff_partitionOfUnity`
  (`Analysis/Sobolev/LipschitzDomain/PartitionOfUnity.lean`): a smooth partition of unity
  subordinate to the charts, used in §1.2, §2.2, §3.1, §4.1, §5.1, §6.4 and §9.2.
- `W1p.frontierTrace` (`Analysis/Sobolev/LipschitzDomain/Trace/Frontier.lean`): the trace for
  `1 ≤ p < ∞`, used in Layers 3, 4 and 8 and in §5.2 and §9.5.
- `W1p.normalEpigraphEquivL` (`Analysis/Sobolev/Trace/Epigraph/Basic.lean`): the flattening of a
  Lipschitz epigraph, used in §3.1 and §8.2.
- `W1p.normalEpigraphExtensionL` (`Analysis/Sobolev/Trace/Epigraph/Extension.lean`) and
  `W1p.extendByReflectionL` (`Analysis/Sobolev/Trace/Extension.lean`): first-order extension from a
  Lipschitz epigraph, used in §6.3, and from a half-space, used in §1.3.
- `W1p.denseRange_restrictL_ofTestFunctionₗ_top`
  (`Analysis/Sobolev/LipschitzDomain/GlobalExtension.lean`) and `W1p.denseRange_ofTestFunctionₗ_top`
  (`Analysis/Sobolev/W1p/Density.lean`): density of restrictions of test functions on a bounded
  Lipschitz domain, used in §3.1 and §4.1, and of test functions on the whole space, used in §6.3.
- `W1p.exists_value_ae_eq_const_of_gradient_eq_zero`
  (`Analysis/Sobolev/Poincare/Wirtinger/W1p.lean`): functions with zero gradient on a preconnected
  set are constant, used in §4.3.
- `TauCeti.lintegral_rpow_lintegral_mul_le` (`MeasureTheory/Integral/SchurTest.lean`): Schur's test,
  used in §6.3.
- `W1p.isCompactOperator_valueL_of_isLipschitzDomainWith`
  (`Analysis/Sobolev/LipschitzDomain/RellichKondrachov.lean`): Rellich's theorem, used in §4.2.
- `W1p.compL` (`Analysis/Sobolev/W1p/ChangeOfVariables.lean`): changes of variables, used in §5.3.
- `W1p.morreyRepresentative` (`Analysis/Sobolev/W1p/Morrey.lean`) and `W1p0.sobolevEmbeddingL`
  (`Analysis/Sobolev/Embedding.lean`): Morrey's and Sobolev's embeddings, used in §3.4 and §10.3.
- `IsCoercive.solutionOfFunctional` (`Analysis/InnerProductSpace/LaxMilgram.lean`): the
  Lax–Milgram theorem, used in §8.4.

### From TauCetiRoadmap.PDE

- §1.3 (A3): `W^{k,p}(ℝ^d) = H^{k,p}(ℝ^d)` for `1 < p < ∞`, consumed in §6.4 and §7.2.
- §1.4 (A4): the Lipschitz representatives of `W^{1,∞}`, consumed in §3.3 and §10.2.
- §1.6 (A6): Lipschitz domains, their charts and surface measure, the trace with its kernel (also at
  `p = ∞`, in Tau Ceti `W1p.frontierTraceTop` from revision `a4eec2ff116` on), the extension
  operators of `W^{1,p}` for `1 ≤ p ≤ ∞` and Rellich's theorem, consumed in §1.2, §1.3, §2.1, §2.2,
  §3.1–§3.4, §4.1–§4.3, §5.1–§5.3, §6.4, §8.1, §8.2, §9.2, §9.4, §9.5 and §10.1.
- §1.8 (A8): the space of functions with vanishing trace on a boundary part, consumed in §8.3.
- §2.1 (B8): the Fefferman–Stein inequality, consumed in §9.1.
- §4.2 (D17): the Dirichlet problem with boundary data, consumed in §8.4.
- §5.7 (E26): the `W^{2,p}` Dirichlet theorem on bounded `C^{1,1}` domains, at `p = 2`, consumed in
  §8.4.
- §7.1 (X0.1): the dyadic partition, Bernstein's inequality and the Littlewood–Paley square
  function, consumed in §9.1 and §9.5.
- §7.2 (X0.2): Besov spaces on `ℝ^d` with their embeddings and duality, consumed in §1.2, §7.2,
  §7.3, §9.1, §9.3 and §9.5; in Tau Ceti `TemperedDistribution.MemBesov` from revision
  `8f2d417937d` on.
- §9.1 (X2.1): the bounded `C^{1,1}` domains, consumed in §5.1 and §8.4.

### From TauCetiRoadmap.EllipticSystemsAndElasticity

- §7.1: the bounded `C^{k+1,1}` domains, `k ≥ 1`, consumed in §5.1.

### From TauCetiRoadmap.ClassicalApproximationSpaces

- CA-D07: `W^{s,p}(ℝ^d) = B^s_{p,p}(ℝ^d)` for non-integer `s`, consumed in §1.2 and §7.3.
- CA-D06: `(L_p, W^r_p)_{θ,q} = B^{θr}_{p,q}` on `ℝ^d`, consumed in §7.2.
- CA-D05: the description of `B^s_{p,q}(ℝ^d)` by moduli of smoothness, consumed in §9.5.
- CA-B08: the real interpolation of Besov spaces, consumed in §9.3.

### From TauCetiRoadmap.NoncommutativeIntegration

- §2.2: compatible Banach couples and the K-functional, consumed in §7.1 and §7.3.
- §2.3: the complex method and its functoriality, which makes it compatible with retractions,
  consumed in §7.1, §8.2, §8.4 and §9.3.
- §2.4: the real K-method and its functoriality, consumed in §7.1 and §9.3.

Tau Ceti realises them from revision `f98bd9c3c20` on as `TauCeti.CompatibleCouple`,
`TauCeti.CompatibleCouple.kFunctional`, `TauCeti.CompatibleCouple.ComplexMethodSpace` and
`TauCeti.CompatibleCouple.KMethodSpace`, with the retracts
`TauCeti.CompatibleCouple.ComplexMethodSpace.leftInverse_map` and
`TauCeti.CompatibleCouple.kMethod_eq_map_of_leftInverse`.

### From TauCetiRoadmap.PseudodifferentialOperators

- §5.3: on `ℝ^d`, `[H^{s₀,p₀}, H^{s₁,p₁}]_θ = H^{s_θ,p_θ}` for `1 < p₀, p₁ < ∞`,
  `(H^{s₀,p}, H^{s₁,p})_{θ,q} = B^{s_θ}_{p,q}`, and multiplication by smooth functions and changes
  of variables on `B^s_{p,q}(ℝ^d)` and `H^{s,p}(ℝ^d)`, consumed in §7.2, §8.2, §9.2 and §9.3.

### From TauCetiRoadmap.OperatorsOnBochnerSpaces

- §6.3: the Gagliardo energy and the fractional Sobolev space of order `0 < s < 1` on an open set,
  with the facts that the energy depends only on the class and that the finite-energy classes form
  a Banach space, consumed in §1.1. Tau Ceti realises them from revision `947c3088c0e` on as
  `TauCeti.slobodeckijEnergy`, whose body `Suggested.lean` repeats, and `TauCeti.FractionalSobolev`.

### From TauCetiRoadmap.BoundaryIntegralEquationsAndBoundaryElements

- §1.1: the boundary Sobolev spaces `boundarySobolev σ (d − 1) s`, `0 < s < 1`, among them
  `H^{1/2}(∂Ω)`, consumed in §2.1.
- §1.2: the dual space `H^{−1/2}(∂Ω)`, consumed in §8.4.
- §1.3: the trace onto `H^{1/2}(∂Ω)`, consumed in §2.3.
- §1.4: the outer unit normal, consumed in §5.1.

### From TauCetiRoadmap.GeometricMeasureTheory

- §6.2: the divergence theorem for compactly supported `C¹` fields on bounded Lipschitz domains,
  consumed in §4.1 and §8.4.

### From TauCetiRoadmap.DispersiveHarmonicAnalysis

- §1.2: the Littlewood–Paley characterization
  `‖J^s f‖_p ≈ ‖P_{≤1}f‖_p + ‖(Σ_{N≥2}N^{2s}|P_N f|²)^{1/2}‖_p` of `H^{s,p}(ℝ^d)`, `1 < p < ∞`,
  consumed in §9.1.

### From TauCetiRoadmap.HardyHilbertAndCarlemanInequalities

- §2.2: Hardy's inequality with power weights on the half-line (`hardy_rpow_weight_le`), consumed in
  §3.1.
- §2.3: Hardy's inequality for derivatives (`hardy_deriv_le`): for `p > 1` and `F` absolutely
  continuous on every `[a, b] ⊆ (0, ∞)` with `F(x) → 0` as `x → 0⁺`,
  `∫_0^∞(|F|/x)^p ≤ (p/(p − 1))^p∫_0^∞|F′|^p`, consumed in §5.2.

### From TauCetiRoadmap.SobolevPolynomialApproximation

- §4.1: the Bramble–Hilbert lemma `|u − Q^m u|_{j,p} ≤ C(diam Ω)^{m+1−j}|u|_{m+1,p}`, `1 ≤ p ≤ ∞`,
  on bounded domains star-shaped with respect to a ball, consumed in §10.2.

## References

- R. A. Adams, J. J. F. Fournier, *Sobolev Spaces*, 2nd ed., Pure and Applied Mathematics 140,
  Academic Press, 2003: Theorem 3.41 (§5.3).
- E. Di Nezza, G. Palatucci, E. Valdinoci, *Hitchhiker's guide to the fractional Sobolev spaces*,
  Bull. Sci. Math. 136 (2012), 521–573: Theorem 2.4, Lemmas 5.1 and 5.2 and Theorem 5.4 (§1.2),
  Propositions 2.1 and 2.2, Theorems 6.5, 6.7, 6.10, 7.1 and 8.2 and Corollary 7.2 (§1.3).
- E. Gagliardo, *Caratterizzazioni delle tracce sulla frontiera relative ad alcune classi di
  funzioni in `n` variabili*, Rend. Sem. Mat. Univ. Padova 27 (1957), 284–305: Teorema 1.I
  (§3.1) and Teorema 1.II (§3.2), pp. 289–290.
- P. Grisvard, *Elliptic Problems in Nonsmooth Domains*, Monographs and Studies in Mathematics 24,
  Pitman, 1985: Chapter 1 (§2.2, §3.1, §4.1, §5.2, §8.1).
- D. Jerison, C. E. Kenig, *The inhomogeneous Dirichlet problem in Lipschitz domains*, J. Funct.
  Anal. 130 (1995), 161–219 (§9.5).
- P. W. Jones, *Quasiconformal mappings and extendability of functions in Sobolev spaces*, Acta
  Math. 147 (1981), 71–88 (§10.1, §10.2).
- A. Jonsson, H. Wallin, *Function Spaces on Subsets of `ℝⁿ`*, Mathematical Reports 2, Part 1,
  Harwood Academic Publishers, 1984 (§9.5).
- G. Leoni, *A First Course in Sobolev Spaces*, 2nd ed., Graduate Studies in Mathematics 181,
  American Mathematical Society, 2017: Chapter 18 (§3.1, §3.2).
- J.-L. Lions, E. Magenes, *Non-Homogeneous Boundary Value Problems and Applications, Vol. I*,
  Grundlehren der mathematischen Wissenschaften 181, Springer, 1972: Chapter 1, §11 (§8.2),
  Chapter 2 (§8.4).
- V. G. Maz'ya, S. V. Poborchi, *Differentiable Functions on Bad Domains*, World Scientific, 1997
  (§10.3).
- W. McLean, *Strongly Elliptic Systems and Boundary Integral Equations*, Cambridge University
  Press, 2000: Chapter 3 (§9.4).
- E. J. McShane, *Extension of range of functions*, Bull. Amer. Math. Soc. 40 (1934), 837–842
  (§3.3).
- J. Nečas, *Direct Methods in the Theory of Elliptic Equations*, Springer Monographs in
  Mathematics, Springer, 2012: Chapter 2 (§2.2, §3.1, §5.2).
- J. Peetre, *A counterexample connected with Gagliardo's trace theorem*, Comment. Math. Special
  Issue 2 (1979), 277–282 (§3.2).
- V. S. Rychkov, *On restrictions and extensions of the Besov and Triebel–Lizorkin spaces with
  respect to Lipschitz domains*, J. London Math. Soc. (2) 60 (1999), 237–257 (§9.2).
- S. A. Sauter, C. Schwab, *Boundary Element Methods*, Springer Series in Computational Mathematics
  39, Springer, 2011: Proposition 2.4.2 (§2.2).
- E. M. Stein, *Singular Integrals and Differentiability Properties of Functions*, Princeton
  Mathematical Series 30, Princeton University Press, 1970: Chapter VI (Layer 6).
- H. Triebel, *Interpolation Theory, Function Spaces, Differential Operators*, North-Holland
  Mathematical Library 18, North-Holland, 1978: §1.2.4 (§7.1).
