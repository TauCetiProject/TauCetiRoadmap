# Roadmap: pseudodifferential operators on Lie groupoids and the longitudinal index theorem

**Summary.** Build the pseudodifferential calculus of a Lie groupoid and its index theory, and
prove the Connes–Skandalis longitudinal index theorem for foliations, on the Lie groupoids and Lie
algebroids of LieGroupoidsPoisson, the symbol calculus of PseudodifferentialOperators, the
half-density algebras, reduced C*-algebras and holonomy groupoids of FoliationCStarAlgebras, and
the K-theory of OperatorKTheory, TopologicalKTheory and AlgebraicKTheory. Layer Lo1 extends
classical symbols to the dual of a vector bundle and builds the distributions conormal to a closed
submanifold, with their principal symbols, pushforwards, pullbacks and transverse products. Layer
Lo2 defines the pseudodifferential operators of order `m` on a Lie groupoid `G ⇉ M`, whose arrow
manifold need not be Hausdorff, as compactly supported distributions on `G` conormal to the units
(Debord–Skandalis), proves that they form a filtered *-algebra with multiplicative principal
symbols on `A* ∖ 0` that acts on the source fibres as right-invariant families of
pseudodifferential operators (Nistor–Weinstein–Xu), identifies the differential operators with
the enveloping algebra of the Lie algebroid `A`, and constructs parametrices. Layer Lo3 closes the
operators of order `0` in the multiplier algebra of `C*_r(G)`, proves the exact sequence
`0 → C*_r(G) → Ψ*_r(G) → C₀(SA*) → 0`, defines the analytic index
`ind_a : K_j(C₀(A*)) → K_j(C*_r(G))` and Connes's compactly supported index in the algebraic `K₀`
of `C_c^∞(G, Ω^{1/2})`, and proves their naturality and the unit, étale, vector bundle and pair
groupoid cases. Layer Lo4 builds the deformation to the normal cone and the adiabatic groupoid
`G_ad` (Connes's tangent groupoid when `G` is a pair groupoid), proves the C*-exact sequences of
the adiabatic groupoid of a Hausdorff `G`, proves that its deformation index
`(ev₁)_* ∘ (ev₀)_*⁻¹` is the analytic index, and deduces that the analytic index of a product of
Hausdorff Lie groupoids is the external product of the indices of the factors. Layer Lo5
specializes to foliations: longitudinal operators, fibrations and the families index, suspensions
and gauge groupoids of coverings, and flows, whose analytic index is the Connes–Thom isomorphism
up to a universal sign. Layer Lo6 constructs the Connes–Skandalis topological index from an
embedding of the foliated manifold in `ℝ^{2m}`, through a flow box around the normal bundle of the
leaves, and proves `ind_a = ind_t` along Carrillo Rouse's route. [Suggested.lean](Suggested.lean)
states the symbol and conormal pairing headlines of Lo1 and the Hadamard lemma of Lo4.1, and
proves the algebra of the index idempotent of Lo3.3; its docstring records which carriers the
remaining statements lack.

## How to read the build

Lo1 is local analysis on vector bundles and submanifolds; no groupoid appears. Lo2 transfers it to
a Lie groupoid through a Hausdorff tubular neighbourhood of the units and the half densities of
FoliationCStarAlgebras Fo4.1. Lo3 adds the reduced C*-algebra of Fo4.2 and the K-theory of
OperatorKTheory; Lo3.3 is algebraic and needs only Lo2 and AlgebraicKTheory. Lo4.1–Lo4.2 are
differential topology of deformations to the normal cone and need only Lo1 and Lo2.1; Lo4.3 uses
Lo3.4, and Lo4.4 adds to Lo4.3 the spatial tensor products of CStarAlgebras. Lo5 applies Lo2–Lo4
to the holonomy groupoids of FoliationCStarAlgebras Fo2, Fo3 and Fo6. Lo6 combines Lo3.4, Lo4.3
and Lo5.1 with the Thom isomorphisms of TopologicalKTheory T5. Each layer ends with its examples
and its dependencies.

## Conventions

- **Groupoids.** Lie groupoids and their algebroids are those of LieGroupoidsPoisson: `G ⇉ M`
  with `M` Hausdorff, second countable and of dimension `n`; the arrow manifold may be
  non-Hausdorff and the source fibres `G_x = s⁻¹(x)` are Hausdorff; an arrow `g : x → y` has
  `s(g) = x`, `t(g) = y`, and `gh` means "first `h`, then `g`". `A = A(G) = u*(ker ds)` has anchor
  `ρ = dt` and rank `p`; right translation `R_g : G_{t(g)} → G_{s(g)}`, `γ ↦ γg`, and its
  differential identify `A_{t(γ)}` with `T_γ G_{s(γ)}` (LieGroupoidsPoisson §G2.1). `π : A* → M`
  is the dual bundle and `SA* = (A* ∖ 0)/ℝ*₊` its cosphere bundle.
- **Half densities, convolution and C*-algebras.** Those of FoliationCStarAlgebras:
  `Ω^{1/2}_g = |Λ|^{1/2}(A_{t(g)}) ⊗ |Λ|^{1/2}(A_{s(g)})`, so that `Ω^{1/2}|_M = |Λ|(A)`;
  `(f * g)(γ) = ∫_{γ₁γ₂=γ} f(γ₁) g(γ₂)` and `f*(γ) = conj(f(γ⁻¹))`; `C_c^∞(G, Ω^{1/2})` is Fo4.1's
  span of chart-supported sections; `π_x` is Fo4.2's regular representation on the square
  integrable half densities of `G_x`; `C*_r(G)` is Fo4.2's reduced algebra and, for Hausdorff
  `G`, `C*(G)` is Fo4.3's full algebra.
- **Operators.** For complex vector bundles `E₁, E₂` over `M` with Hermitian metrics, the kernel
  `k_P` of an operator `P` from `E₁` to `E₂` is a generalized section of
  `Hom(s*E₁, t*E₂) ⊗ Ω^{1/2}`. `P` acts on the source fibres by left convolution, `P_x ξ = k_P * ξ`
  for compactly supported smooth sections `ξ` of `t*E₁ ⊗ t*|Λ|^{1/2}(A)` over `G_x`, and the family
  is right-invariant: `P_{t(g)}(ξ ∘ R_g) = (P_{s(g)} ξ) ∘ R_g` (Nistor–Weinstein–Xu, Definition 7,
  (10), p. 7). Without bundles, `Ψ^m_c(G) = Ψ^m_c(G; M × ℂ, M × ℂ)`.
- **Symbols and the Fourier convention.** PseudodifferentialOperators' convention `σ(∂_j) = iξ_j`.
  For a real vector bundle `V → X` of rank `p` and a symbol `a` on `V*`, the conormal distribution
  `P_a` is the fibrewise inverse Fourier transform
  `⟨P_a, f⟩ = (2π)^{−p} ∫_X ∫_{V*_x} ∫_{V_x} e^{i⟨u, ξ⟩} a(x, ξ) f(x, u) du dξ dx`,
  with `du` and `dξ` dual Lebesgue measures and the density `dx` carried by the test section; in
  Mathlib's normalization it is `∫_x ∫_ζ a(x, 2πζ) (𝓕⁻ f(x, ·))(ζ)` (`conormalPairing`). For a
  groupoid, the normal coordinate `u` of an arrow near `1_x` is its position in `G_x` relative to
  `1_x`: "target minus source". Witness: on the Lie group `ℝ`, `P_{iξ}` is `f ↦ −f′(0)`, the
  distribution `δ′`, and left convolution with it is `d/du`, whose symbol is `iξ`; the pairing of
  Debord–Skandalis with `f̂(x, ξ) = ∫ e^{−i⟨u, ξ⟩} f(x, u) du` (p. 14) gives `f ↦ f′(0)` and the
  operator `−d/du`. Their formulas are used after this conversion.
- **Orders.** The order of a conormal distribution is the order of its symbol (Debord–Skandalis,
  p. 14), not Hörmander's order `μ` of `I^μ(Y, Z)`, which is `m − (dim Y − 2 codim Z)/4`; the two
  agree for operators on pair groupoids. Witness: the delta distribution of the origin of `ℝ^k`
  has symbol `1` and order `0` here, and Hörmander order `k/4`.
- **Coherent states.** In a chart of `G_x` centred at `1_x`,
  `φ_n(y) = (2n)^{p/4} exp(−nπ|y|² + in⟨y, ξ⟩)`, of norm `1`. Witness: on the group `ℝ`,
  `⟨φ_n, (d/dy) φ_n⟩ = inξ`; the phase `−in⟨y, ξ⟩` of Debord–Skandalis (p. 17) gives `−inξ`.
- **K-theory.** `K_j` of a C*-algebra is OperatorKTheory's (K1.3 for nonunital algebras);
  `K⁰_c(X) = K₀(C₀(X))` is identified with TopologicalKTheory's compactly supported K-theory
  (OperatorKTheory K1.6; TopologicalKTheory T3), and the class `[σ]` of an elliptic symbol is
  TopologicalKTheory T3's relative triple `(π*E₁, π*E₂, σ)`, as in IndexTheory I2.1. The algebraic
  `K₀` of a nonunital complex algebra `J` is AlgebraicKTheory A3.4's reduced group, computed with
  `Unitization ℂ J` through A3.4's comparison isomorphism.
- **Complex structures and Bott classes.** IndexTheory's: on `V ⊕ V*` for a Euclidean real vector
  space `V`, with position `w ∈ V` and covector `η ∈ V*`, `z = η♯ − iw` (its `z = v − ix`), and
  Thom classes are wedge classes `w_E`. `β ∈ K⁰_c(ℝ^{2k})` is a fixed generator: for `k = 1`,
  OperatorKTheory K3.1's class `β` or its negative, and in general a product of `k` such classes
  (OperatorKTheory K3.4). For a C*-algebra `A`, the Bott map `B : K_j(A) → K_j(A ⊗ C₀(ℝ^{2k}))` is
  `B(x) = x ⊠ β`, with OperatorKTheory K3.4's external product; it is an isomorphism by K3.1's
  periodicity and K3.4's compatibility with Bott maps. The same `β` is used in `B` and in the
  product `· ⊠ β` of symbol classes; Lo6's topological index does not depend on the choice.
- **Foliations.** Those of FoliationCStarAlgebras: `M` foliated by `F : TauCeti.Foliation` of rank
  `p`, whose distribution is also written `F`; `Hol = Hol(M,F)` is its holonomy groupoid (Fo2.2),
  with `A(Hol) = F`, and `C*_r(Hol)` is Fo4.2's `C*_r(V,F)`.

## Layer Lo1: symbols on vector bundles and conormal distributions

### 1.1 Symbols on the dual of a vector bundle (Lo1.1)

Let `V → X` be a real vector bundle of rank `p` over a manifold `X` of dimension `q`, and `W` a
finite-dimensional complex vector space. A *symbol of order `m ∈ ℝ`* on `V*` with values in `W` is
a smooth `a : V* → W` with `‖∂_x^α ∂_ξ^β a(x, ξ)‖ ≤ C_{K,α,β} ⟨ξ⟩^{m−|β|}` for `x` in each compact
`K`, in every local trivialization `V|_U ≅ U × ℝ^p` and its dual trivialization of `V*`: the
estimates of PseudodifferentialOperators P2.1, with independent base and fibre dimensions. A
*classical* symbol has PseudodifferentialOperators P2.2's expansion `a ∼ Σ_j a_{m−j}`, each
`a_{m−j}` smooth on `V* ∖ 0` and positively homogeneous of degree `m − j`, with a frequency cutoff
`χ` and remainders `a − Σ_{j<N} χ a_{m−j}` of order `m − N`; `a_m` is its principal symbol. On the
trivial bundle these are `BundleSymbol` and `ClassicalBundleSymbol`, with `HomogeneousBundleSymbol`
and `FrequencyCutoff`, over `CoordinateSpace` with the derivatives `coordinateDeriv` and
`mixedDeriv` of PseudodifferentialOperators. Prove (Debord–Skandalis, pp. 13–14):

- the estimates are invariant under changes of base coordinates and of linear fibre
  trivializations, so `S^m(V*; W)` and `S^m_cl(V*; W)` are well defined; they are stable under
  products (orders add), derivatives, restriction to open sets and pullback along bundle maps that
  are fibrewise isomorphisms, and values in a vector bundle over `X` are handled in local frames;
- Borel summation (PseudodifferentialOperators P2.2's `exists_asymptoticSum`, with `q ≠ p`
  allowed), the limit formula `a_m(x, ξ) = lim_{t→∞} t^{−m} a(x, tξ)` for `ξ ≠ 0`
  (`ClassicalBundleSymbol.tendsto_principal`), and the exact sequence
  `0 → S^{m−1}_cl → S^m_cl → C^∞_m(V* ∖ 0; W) → 0`, where `C^∞_m` denotes the smooth functions
  positively homogeneous of degree `m`;
- the homogeneous model (Debord–Skandalis, Remark 3.1, p. 13, with the exponent stated here):
  `b(x, ξ, t) = t^m a(x, ξ/t)` for `t > 0` and `b(x, ξ, 0) = a_m(x, ξ)`
  (`ClassicalBundleSymbol.homogeneousModel`, smooth by
  `ClassicalBundleSymbol.contDiffOn_homogeneousModel`) defines a bijection from `S^m_cl(V*; W)`
  onto the smooth functions `b` on `(V* × [0, ∞)) ∖ (0_{V*} × {0})` with
  `b(x, λξ, λt) = λ^m b(x, ξ, t)` for `λ > 0`, with inverse `a(x, ξ) = b(x, ξ, 1)`, and the
  classical expansion is the Taylor expansion `b(x, ξ, t) ∼ Σ_j t^j a_{m−j}(x, ξ)` at `t = 0`.

**Checks.**

- *Constants.* `a = 1` has order `0`, `a_0 = 1` and `b = 1`.
- *The exponent.* For `p = 1` and `a(ξ) = χ(ξ)|ξ|`, `a_1 = |ξ|` and `b(ξ, t) = |ξ|` for
  `|ξ| ≥ 2t`; the exponent `t^{−m}` printed in Debord–Skandalis's Remark 3.1 would give `|ξ|/t²`,
  unbounded as `t → 0`.
- *Local bounds.* `xξ` on `ℝ × ℝ` is a symbol of order `1` whose constants grow with the compact
  set `K`, as in PseudodifferentialOperators P2.1.

*Needs:* PseudodifferentialOperators P2.1–P2.2; Mathlib `VectorBundle`, `ContDiff`.

### 1.2 Conormal distributions of a vector bundle (Lo1.2)

For `a ∈ S^m_cl(V*; W)` define `P_a` by the formula of the Conventions; it pairs with the
compactly supported smooth sections of `W*` on `V` multiplied by densities on `X`. Prove
(Debord–Skandalis, p. 14, and the proof of Proposition 3.4, p. 16):

- the integral converges absolutely for compactly supported smooth test sections, the inner
  integral being their fibrewise inverse Fourier transform, and `a ↦ P_a` is linear and injective:
  `a(x, ξ)` is recovered by testing `P_a` fibrewise against `u ↦ e^{−i⟨u, ξ⟩}`, as in
  PseudodifferentialOperators P4.2's symbol recovery;
- the singular support of `P_a` lies in the zero section: off it `P_a` is a smooth section,
  rapidly decreasing along the fibres, and `P_a` is smooth for `a` of order `−∞`;
- for `m < −p`, `P_a` is the continuous section `k(x, u) = (2π)^{−p} ∫ e^{i⟨u, ξ⟩} a(x, ξ) dξ`
  (`exists_continuous_kernel`);
- for a polynomial symbol, `P_{(iξ)^α}` is `f ↦ (−1)^{|α|} ∂_u^α f(x, 0)`, supported on the zero
  section;
- the three Checks below hold for Mathlib's form `conormalPairing` of the pairing (Conventions)
  (`conormalPairing_one`, `conormalPairing_I_mul`, `conormalPairing_inv_one_add_sq`); together they
  pin the Fourier convention against Mathlib's.

**Checks.**

- *Normalization.* `⟨P_1, f⟩ = ∫_X f(x, 0) dx`.
- *Sign.* `P_{iξ}` is `f ↦ −∂_u f(x, 0)`, the witness of the Conventions.
- *A computed kernel.* For `p = 1`, `a = (1 + ξ²)⁻¹` has order `−2 < −1` and `P_a` is the
  continuous function `e^{−|u|}/2`, which is not differentiable at `u = 0`.

*Needs:* Lo1.1; PseudodifferentialOperators P3.1, P4.2; Mathlib `FourierTransformInv` (`𝓕⁻`),
`Real.fourierInv_eq`, `Continuous.fourier_fourierInv_eq`, `SchwartzMap`.

### 1.3 Distributions conormal to a submanifold (Lo1.3)

Let `Z` be a closed embedded submanifold of a Hausdorff manifold `Y`, `N = TY|_Z / TZ` its normal
bundle and `W → Y` a complex vector bundle. A *tubular map* is an open embedding `θ` of an open
neighbourhood of the zero section of `N` into `Y`, equal to the inclusion on `Z`, whose differential
along `Z` induces the identity of `N` (Debord–Skandalis, p. 14); Tau Ceti's
`TauCeti.SmoothEmbedding.exists_diffeomorph_normalBundle_subset` provides one. Define
`I^m_c(Y, Z; W)` as the compactly supported generalized sections of `W` (ComplexKahlerGeometry
K5a's distributions, paired with sections of `W* ⊗ |Λ|_Y`) of the form `θ_*(χ P_a) + κ`, where `a`
is a classical symbol of order `m` on `N*` with values in `W|_Z` (tensored with the density line
of the fibres, as in Debord–Skandalis's remark on densities, p. 12), `χ` is a cutoff supported in
the domain of `θ` and equal to `1` near the zero section, and `κ` is a compactly supported smooth
section. Prove (Debord–Skandalis, pp. 14–16):

- the space and the principal symbol `σ_m(P) ∈ C^∞_m(N* ∖ 0; W|_Z)` do not depend on `θ` or `χ`;
  the sequence `0 → I^{m−1}_c → I^m_c → C^∞_{m,c}(N* ∖ 0; W|_Z) → 0` is exact, the subscript `c`
  meaning compact support in `Z`; `⋂_m I^m_c(Y, Z; W)` is the space of compactly supported smooth
  sections, and elements of order `< −codim Z` are continuous;
- pushforward: for a submersion `μ : Y → Y′` restricting to a diffeomorphism `Z → Y′`, the
  pushforward `μ_* P` of PseudodifferentialOperators 9.2 (layer P8) is smooth for
  `P ∈ I^m_c(Y, Z)`, and in the vector bundle model `μ_* P_a` is `x ↦ a(x, 0)` (p. 15);
- pullback: for a submersion `q : Y″ → Y`, which pulls back every distribution
  (PseudodifferentialOperators 9.2), `q^! P ∈ I^m(Y″, q⁻¹(Z))` with `σ_m(q^! P) = σ_m(P) ∘ q` under
  the identification of the normal bundle of `q⁻¹(Z)` with `q*N` (Proposition 3.3, p. 15);
- transverse products: if `T_yZ₁ + T_yZ₂ = T_yY` at every `y ∈ Z₁ ∩ Z₂`, then
  `N*_yZ₁ ∩ N*_yZ₂ = (T_yZ₁ + T_yZ₂)^⊥ = 0`, so PseudodifferentialOperators 9.2's product
  `Q₁ · Q₂` of `Q_i ∈ I^{m_i}(Y, Z_i)` is defined; if it has compact support and a submersion
  `μ : Y → Y′` restricts to diffeomorphisms `Z_i → Y′`, then
  `μ_*(Q₁ · Q₂) ∈ I^{m₁+m₂}_c(Y′, μ(Z₁ ∩ Z₂))`, with principal symbol the product of the principal
  symbols under the identifications of normal bundles of p. 16.

**Checks.**

- *Codimension zero.* For `Z = Y`, `N = 0` and `I^m_c(Y, Y; W)` is the space of compactly
  supported smooth sections for every `m`; there is no principal symbol.
- *Normal derivatives.* In `ℝ²` with `Z = ℝ × {0}`, `δ_Z : f ↦ ∫ f(x, 0) dx` has order `0` and
  symbol `1`, and `∂_y δ_Z = P_{iη}` has order `1` and symbol `iη`.
- *Transversality matters.* `δ_{ℝ×0} · δ_{0×ℝ} = δ_{(0,0)}`, while `δ_{ℝ×0} · δ_{ℝ×0}` is not
  defined.

*Needs:* Lo1.1–Lo1.2; PseudodifferentialOperators 9.2; ComplexKahlerGeometry K5a; Tau Ceti
tubular neighbourhoods.

### Examples

Delta distributions of submanifolds and their normal derivatives; the kernel `e^{−|u|}/2`; Fourier
multipliers along the fibres of a vector bundle.

### Dependencies

PseudodifferentialOperators P2–P4, 9.2; ComplexKahlerGeometry K5a; Tau Ceti tubular neighbourhoods;
Mathlib's Fourier transform and Schwartz space.

## Layer Lo2: pseudodifferential operators on a Lie groupoid

### 2.1 A Hausdorff tubular neighbourhood of the units (Lo2.1)

Let `G ⇉ M` be a Lie groupoid (LieGroupoidsPoisson §G0.2). An *s-fibre exponential* is a smooth
map `Exp : O → G` on an open neighbourhood `O` of the zero section of `A` with `s(Exp v) = π(v)`,
`Exp(0_x) = 1_x`, and with the differential of `Exp|_{O ∩ A_x}` at `0_x` the identity of
`A_x = T_{1_x} G_x`. Prove:

- s-fibre exponentials exist: for a connection `∇` on `A`, transport it along the right
  translations to the source fibres and take geodesics from `1_x` (Nistor–Weinstein–Xu, p. 24);
  the geodesic spray is a smooth vector field on the vertical bundle `ker ds`, whose integral
  curves exist near the zero section (Mathlib `exists_isMIntegralCurveAt_of_contMDiffAt`);
- after shrinking `O` to a neighbourhood with convex fibres, `Exp` is a diffeomorphism onto an
  open neighbourhood `U` of the units; `U` is Hausdorff even when `G` is not, `U ∩ G_x` is
  `Exp(O ∩ A_x)`, and `Exp` is a tubular map of `M ⊂ U` in the sense of Lo1.3, the normal bundle of
  `M` in `G` being `A` through `ker ds`;
- **definition** (Debord–Skandalis, Definition 3.2, p. 14; Connes 1994, Chapter II, §9, p. 134,
  for foliations): `Ψ^m_c(G; E₁, E₂) = I^m_c(U, M; K) + C_c^∞(G, K)` with
  `K = Hom(s*E₁, t*E₂) ⊗ Ω^{1/2}`, the second summand Fo4.1's chart-supported span with
  coefficients in `Hom(s*E₁, t*E₂)`; the sum is the quotient of the direct sum by the
  antidiagonal copy of `C_c^∞(U, K)`, which lies in both summands (a partition of unity on the
  Hausdorff `U` places its elements in Fo4.1's span), so no distribution on the non-Hausdorff `G`
  is needed; the space does not depend on `Exp` and `U`, and
  `⋂_m Ψ^m_c(G; E₁, E₂) = C_c^∞(G, K)`;
- the principal symbol `σ_m : Ψ^m_c(G; E₁, E₂) → C^∞_{m,c}(A* ∖ 0; Hom(π*E₁, π*E₂))`, read through
  `Ω^{1/2}|_M = |Λ|(A)`, is surjective with kernel `Ψ^{m−1}_c(G; E₁, E₂)`;
- for compact `M`, the identity of `E`, the delta distribution of the units, lies in
  `Ψ⁰_c(G; E, E)` with symbol `1`, and multiplication by `h ∈ C^∞(M; End E)` lies in
  `Ψ⁰_c(G; E, E)` with symbol `h ∘ π`.

**Checks.**

- *Units.* For the unit groupoid (`A = 0`), `U = M` and `Ψ^m_c(G; E₁, E₂)` is the space of
  compactly supported smooth bundle maps for every `m`.
- *Pair groupoids.* For the pair groupoid of a closed `M`, `U` is a neighbourhood of the diagonal
  and `Ψ^m_c` is PseudodifferentialOperators P4.2's class of classical operators of order `m` on
  `M`, through the trivialization of `Ω^{1/2}` by a density on `M`.
- *Non-Hausdorff arrows.* For the holonomy groupoid of the suspension of the flat shift
  (FoliationCStarAlgebras Fo6.4), the units `1_u`, `u < 0`, converge both to `1_0` and to the loop
  arrow at the compact leaf, so that arrow lies outside every Hausdorff `U`; a chart-supported
  function that does not vanish at that arrow lies in `Ψ^{−∞}_c` and is not continuous at `1_0`.

*Needs:* LieGroupoidsPoisson §G0.2, §G2.1; FoliationCStarAlgebras Fo4.1; Lo1.3; Mathlib integral
curves.

### 2.2 Convolution, adjoints and the source fibres (Lo2.2)

Prove (Debord–Skandalis, pp. 15–16; Nistor–Weinstein–Xu, pp. 7–12, and Theorem 7, pp. 24–25):

- `P * f` and `f * P` lie in `C_c^∞(G, Ω^{1/2})`, with coefficients, for `P ∈ Ψ^m_c` and `f` in
  `C_c^∞(G, Ω^{1/2})` (p. 15);
- convolution `Ψ^{m₁}_c(G; E₂, E₃) × Ψ^{m₂}_c(G; E₁, E₂) → Ψ^{m₁+m₂}_c(G; E₁, E₃)`: for kernels
  supported in a neighbourhood `U′` of `M` with `U′U′ ⊆ U`, `P₁ * P₂ = m_*(p₁^! P₁ · p₂^! P₂)` on
  the composable pairs, by Lo1.3, since `p₁⁻¹(M)` and `p₂⁻¹(M)` are transverse in `G^{(2)}` and the
  multiplication restricts to diffeomorphisms of both onto `G` (p. 16); on the smooth parts it is
  Fo4.1's convolution. It is associative, and
  `σ_{m₁+m₂}(P₁ * P₂) = σ_{m₁}(P₁) σ_{m₂}(P₂)` (Nistor–Weinstein–Xu, p. 12);
- the adjoint `P*`, the pullback by inversion followed by the pointwise Hermitian adjoint and
  Fo4.1's conjugation of half densities, maps `Ψ^m_c(G; E₁, E₂)` to `Ψ^m_c(G; E₂, E₁)` with
  `σ_m(P*) = σ_m(P)*`; `Ψ^∞_c(G; E, E) = ⋃_m Ψ^m_c(G; E, E)` is a filtered *-algebra, unital for
  compact `M`, containing `C_c^∞(G, Hom(s*E, t*E) ⊗ Ω^{1/2})` as a two-sided ideal;
- each `P_x` is a properly supported classical pseudodifferential operator of order `m` on the
  Hausdorff manifold `G_x` (PseudodifferentialOperators P4.2), with principal symbol
  `σ_m(P_x)(γ, η) = σ_m(P)(t(γ), η ∘ dR_γ)` for `η ∈ T*_γ G_x`; the family `(P_x)` is
  right-invariant and differentiable (Nistor–Weinstein–Xu, Definitions 6–7, p. 7),
  `(P₁ * P₂)_x = P_{1,x} P_{2,x}`, and `(P*)_x` is the formal adjoint of `P_x` on the half densities
  of `G_x`; conversely every right-invariant differentiable family with compactly supported
  reduced kernel is `(P_x)` for a unique `P` (Theorem 7 (iv), p. 25).

**Checks.**

- *Pair groupoids.* `G_x ≅ M` through `t`, every `P_x` is `P`, and convolution and adjoints are
  PseudodifferentialOperators P4.1's composition and adjoints.
- *Lie groups.* For a Lie group over a point, `Ψ^m_c(G)` consists of the left convolutions by
  compactly supported distributions conormal to `e`, which commute with right translations; on
  `ℝ`, `P_{iξ} * f = f′`.
- *Adjoint symbols.* On the group `ℝ`, `(d/du)* = −d/du`, and `σ_1(−d/du) = −iξ = conj(iξ)`.

*Needs:* Lo1.3, Lo2.1; FoliationCStarAlgebras Fo4.1; PseudodifferentialOperators P4.1–P4.2.

### 2.3 Differential operators, ellipticity and parametrices (Lo2.3)

Prove:

- the elements of `Ψ^m_c(G; E₁, E₂)` supported on the units are the compactly supported
  `G`-differential operators of order at most `m`, the right-invariant families of differential
  operators on the source fibres; without bundles they form the compactly supported part of the
  enveloping algebra `U(A)` of the Lie algebroid, generated by `C_c^∞(M)` and the sections `X` of
  `A` acting as the right-invariant vector fields `X^R` of LieGroupoidsPoisson §G2.1
  (Nistor–Weinstein–Xu, §3, pp. 13–16, with the Poincaré–Birkhoff–Witt Theorem 3, p. 16), and
  `σ_1(X)(x, ξ) = i⟨ξ, X(x)⟩`;
- for compact `M`, `P ∈ Ψ^m_c(G; E₁, E₂)` is *elliptic* if `σ_m(P)` is invertible on `A* ∖ 0`;
  for `p ≥ 1` this forces `rank E₁ = rank E₂`, as in PseudodifferentialOperators P6.1, and an
  elliptic `P` has a parametrix `Q ∈ Ψ^{−m}_c(G; E₂, E₁)`, with `1 − Q * P` and `1 − P * Q` in
  `C_c^∞` (Connes 1994, Chapter II, §9, p. 134, for foliations; in general by Lo1.1's Borel
  summation and Lo2.2's symbol calculus, as in PseudodifferentialOperators P6.1);
- for noncompact `M`, an operator `1 + A₀` with `A₀ ∈ M_n(Ψ⁰_c(G))`, taken in
  `M_n(Unitization ℂ Ψ⁰_c(G))` (by Lo2.2, `Ψ⁰_c(G)` is a *-algebra, without unit), is *elliptic*
  if `1 + σ₀(A₀)` is invertible on `A* ∖ 0`; it then has a parametrix `1 + Q₀` with
  `Q₀ ∈ M_n(Ψ⁰_c(G))` and with `(1 + Q₀) * (1 + A₀) − 1` and `(1 + A₀) * (1 + Q₀) − 1` in
  `M_n(C_c^∞(G, Ω^{1/2}))`; route: the construction of the compact case, with all symbols
  supported over one compact neighbourhood in `M` of `s(K) ∪ t(K)`, `K` the support of `A₀`,
  where Lo1.1's Borel summation is carried out.

**Checks.**

- *First-order symbols.* On the group `ℝ`, `X = ∂_u` has `σ_1(X) = iξ`, matching
  PseudodifferentialOperators.
- *A Laplacian.* On a compact Lie group over a point, with an orthonormal basis `X_j` of `A`,
  `1 − Σ_j X_j²` has `σ_2 = |ξ|²` and is elliptic.
- *Étale groupoids.* If `A = 0`, `A* ∖ 0` is empty and every operator is elliptic; on the point,
  `0 : ℂ → ℂ²` is elliptic with parametrix `0`.
- *Noncompact units.* If `M` is not compact and `p ≥ 1`, each `P ∈ Ψ⁰_c(G)` has `σ₀(P) = 0` over
  the complement of a compact subset of `M`, so no element of `Ψ⁰_c(G)` has an invertible symbol,
  while `1 + P` is elliptic whenever `1 + σ₀(P)` is invertible.

*Needs:* Lo1.1, Lo2.1–Lo2.2; LieGroupoidsPoisson §G2.1; PseudodifferentialOperators P6.1; Mathlib
`Unitization`.

### Examples

Pair groupoids (the classical calculus), Lie groups (convolution operators), vector bundles regarded
as groupoids (Fourier multipliers on the fibres), étale groupoids (no positive orders) and holonomy
groupoids (Lo5).

### Dependencies

Lo1; LieGroupoidsPoisson §G0.2, §G2.1; FoliationCStarAlgebras Fo4.1; PseudodifferentialOperators
P4, P6.

## Layer Lo3: the C*-closure and the analytic index

Over a compact `M` a bundle is the range of a smooth projection `e ∈ M_N(C^∞(M))`, and statements
with bundles follow from those for `M_N(Ψ^m_c(G))`.

### 3.1 Bounded multipliers and the symbol extension (Lo3.1)

Prove (Debord–Skandalis, Proposition 3.4 and Theorem 3.5, pp. 16–17; Connes–Skandalis,
Proposition 4.6, p. 1167, for foliations):

- every `P ∈ Ψ⁰_c(G)` is a bounded two-sided multiplier of `C*_r(G)`, which gives an injective
  *-homomorphism `Ψ⁰_c(G) → M(C*_r(G))` (CStarAlgebras C1.7), and operators of negative order lie
  in `C*_r(G)`; route (pp. 16–17): order `< −p` gives a continuous kernel supported in the
  Hausdorff `U` (Lo1.3), a limit in the reduced norm of elements of `C_c^∞(G, Ω^{1/2})`; order
  `< −p/2` follows from `‖P * f‖² = ‖f* * P* * P * f‖`; negative order by induction on the powers
  `(P* * P)^{2^k}`; order `0` by writing `P* * P + Q* * Q` as a multiplication operator plus an
  operator of negative order, with `σ_0(Q)` a square root built from `σ_0(P)`;
- `Ψ*_r(G)`, the norm closure of `Ψ⁰_c(G)` in `M(C*_r(G))`, contains `C*_r(G)` as an ideal, and
  the principal symbol of order `0`, restricted to `SA*`, extends to a surjection
  `σ : Ψ*_r(G) → C₀(SA*)` with kernel `C*_r(G)`, so that
  `0 → C*_r(G) → Ψ*_r(G) → C₀(SA*) → 0` is exact;
- the symbol is recovered by coherent states: `σ(P)(x, ξ) = lim_n ⟨φ_n, π_x(P) φ_n⟩` with the
  `φ_n` of the Conventions, while `⟨φ_n, π_x(f) φ_n⟩ → 0` for `f ∈ C*_r(G)` (p. 17);
- for Hausdorff `G` the same holds for `C*(G)` (p. 17).

**Checks.**

- *Units of the algebra.* For compact `M`, `1 ∈ C*_r(G)` if and only if `G` is étale: if `p ≥ 1`,
  `σ(1) = 1` on the nonempty `SA*`; if `p = 0`, the units form an open compact set and `1` is its
  indicator.
- *Pair groupoids.* For a closed `M` the sequence is IndexTheory I2.6's
  `0 → K(L²) → closure of Ψ⁰ → C(S*M) → 0`.
- *Coherent states.* For the group `ℝ` and `P = d/du`, `⟨φ_n, P φ_n⟩ = inξ`, so
  `n⁻¹⟨φ_n, P φ_n⟩ → iξ = σ_1(P)(ξ)`; with the phase of Debord–Skandalis it tends to `−iξ`.

*Needs:* Lo2; FoliationCStarAlgebras Fo4.2–Fo4.3; CStarAlgebras C1.3, C1.7.

### 3.2 The analytic index (Lo3.2)

Let `μ : C₀(M) → C₀(SA*)` be the pullback,
`C_μ = {(f, g) ∈ C₀(M) ⊕ C₀(SA* × [0, ∞)) : g(·, 0) = f ∘ π}`, identified with `C₀(A*)` through
`(x, ξ, t) ↦ (x, tξ)` after a metric on `A` identifies `SA*` with the unit sphere bundle
(Debord–Skandalis, p. 17); `ψ : C₀(M) → Ψ*_r(G)` the multiplication operators, so that
`σ ∘ ψ = μ`; `C_ψ = {(P, g) ∈ Ψ*_r(G) ⊕ C₀(SA* × [0, ∞)) : σ(P) = g(·, 0)}`; `e_G(c) = (c, 0)`
for `c ∈ C*_r(G)`; and `ψ̃(f, g) = (ψ(f), g)`. Prove:

- `0 → C*_r(G) → C_ψ → C₀(SA* × [0, ∞)) → 0`, with first map `e_G`, is exact and its quotient is
  contractible, so `(e_G)_*` is an isomorphism (OperatorKTheory K2.3, K3.2);
- **definition** (Debord–Skandalis, Definition 3.6, p. 18):
  `ind_a = (e_G)_*⁻¹ ∘ ψ̃_* : K_j(C₀(A*)) → K_j(C*_r(G))`, `j = 0, 1`, and the same with `C*(G)` for
  Hausdorff `G`; it does not depend on the metric;
- the boundary map `K_{j+1}(C₀(SA*)) → K_j(C*_r(G))` of Lo3.1's extension (OperatorKTheory K3.2)
  is `ind_a` composed with `K_{j+1}(C₀(SA*)) ≅ K_j(C₀(SA* × (0, ∞)))` and extension by zero to
  `A*` (p. 18);
- for compact `M` and elliptic `P ∈ Ψ^m_c(G; E₁, E₂)`, `ind_a(P) = ind_a([σ(P)])`, `[σ(P)]` the
  class of the degree-zero normalization of `σ_m(P)` (IndexTheory I2.1); it is the class of
  Lo3.3's index idempotent built from `P` and a parametrix (Connes–Skandalis, p. 1172), and for
  `m = 0` it is OperatorKTheory K4.2's index of `P : ℰ_{E₁} → ℰ_{E₂}`, an adjointable operator
  invertible modulo compact operators, where `ℰ_E` is the Hilbert `C*_r(G)`-module completion of
  `C_c^∞(G, t*E ⊗ Ω^{1/2})` with `⟨ξ, η⟩ = ξ* * η` (Connes–Skandalis, p. 1167; HilbertModules
  H1–H2), a countably generated module, which is all K4.2 uses; for `E = M × ℂ` it is `C*_r(G)`
  itself, finitely generated and projective only when `G` is étale (Lo3.1, Checks);
- for noncompact `M` and an elliptic `P = 1 + A₀` of Lo2.3, the class `[σ(P)]` of
  `(π*ℂ^n, π*ℂ^n, σ₀(P))` lies in `K⁰_c(A*)`, since `σ₀(P) = 1` over the complement of a compact
  subset of `M`, and `ind_a([σ(P)])` is the class of Lo3.3's index idempotent built from `P` and a
  parametrix `1 + Q₀` (Connes–Skandalis, Proposition 4.6, p. 1167, and p. 1172, for foliations of
  noncompact manifolds);
- `ind_a(P*) = −ind_a(P)`, and the idempotent and module descriptions of `ind_a(P)` depend only on
  `[σ(P)]`.

**Checks.**

- *Units.* For the unit groupoid, `SA*` is empty, `Ψ*_r(G) = C₀(M) = C*_r(G)` and `ind_a` is the
  identity.
- *The point.* For `G = M = pt`, the triple `(ℂ^a, ℂ^b, 0)` has `ind_a = a − b ∈ K₀(ℂ) = ℤ`, as in
  IndexTheory I2.3.
- *Adjoints.* `[σ(P*)] = −[σ(P)]`, so `ind_a(P*) = −ind_a(P)`; on the point `(ℂ^b, ℂ^a, 0)` gives
  `b − a`.

*Needs:* Lo3.1; OperatorKTheory K1.3, K1.6, K2.3, K3.2, K4.2; TopologicalKTheory T3;
HilbertModules H1–H2; IndexTheory I2.1.

### 3.3 The compactly supported index (Lo3.3)

Let `M` be compact, `J = C_c^∞(G, Ω^{1/2})` and `𝒜 = Ψ^∞_c(G)` (Lo2.2), a unital algebra
containing `J` as a two-sided ideal. A bundle `E = e(M × ℂ^N)` induces the finitely generated
projective `𝒜`-module `e𝒜^N`. An elliptic `P` from `E₁` to `E₂` is invertible modulo `J`
(Lo2.3), so it defines a quasi-isomorphism over `J ⊂ 𝒜` (Connes 1994, Chapter II, §9.α,
Definition 1 and Proposition 3, pp. 135–136): an element of AlgebraicKTheory A3.2's relative group
of the base change `Proj(𝒜) → Proj(𝒜/J)`. Prove:

- **excision for `K₀`** (Connes 1994, Proposition 2, p. 136): for every unital complex algebra `𝒜`
  and two-sided ideal `J`, with `ε` the augmentation of `Unitization ℂ J` and `r` its scalar
  inclusion, the map sending a finitely generated projective module `E` over `Unitization ℂ J` to
  the triple `(E, (r ∘ ε)_* E, id)`, followed by the extension of scalars along
  `α : Unitization ℂ J → 𝒜`, `α(a, λ) = a + λ`, is an isomorphism from the reduced `K₀(J)`
  (AlgebraicKTheory A3.4) onto A3.2's relative group; route through A3.3's exact sequence and the
  fibred product `{(a₁, a₂) ∈ 𝒜 × 𝒜 : a₁ − a₂ ∈ J}`;
- **definition**: `Ind_c(P) ∈ K₀(J)` is the class of the quasi-isomorphism of `P`; it does not
  depend on the parametrix, `Ind_c(P + κ) = Ind_c(P)` for `κ` with coefficients in `J`, and
  `Ind_c(P₂ * P₁) = Ind_c(P₁) + Ind_c(P₂)` (p. 136);
- **the index idempotent**: for trivial bundles `E₁ = M × ℂ^a`, `E₂ = M × ℂ^b`, with
  `S₀ = 1_a − Q * P` and `S₁ = 1_b − P * Q`, the block matrix
  `e = [[1_b − S₁², (S₁ + S₁²) P], [S₀ Q, S₀²]]` is idempotent, `e − diag(1_b, 0_a)` has entries in
  `J`, and `Ind_c(P) = [e] − [diag(1_b, 0_a)]` (p. 136); the identities behind the first two
  statements hold in every ring (`indexIdempotent`, `isIdempotentElem_indexIdempotent`,
  `indexIdempotent_sub_mem`);
- **comparison** (Connes 1994, §9.β, p. 137): the inclusion `j : J → C*_r(G)` sends `Ind_c(P)` to
  `ind_a(P)`, through the unital map `Unitization ℂ J → C*_r(G)⁺` and OperatorKTheory K1.4's
  comparison of algebraic and C*-algebraic `K₀` for unital C*-algebras, with K1.3 for the
  nonunital ones;
- **noncompact units**: for noncompact `M`, the last three items hold for an elliptic
  `P = 1 + A₀` of Lo2.3 and a parametrix `Q = 1 + Q₀`, with `a = b = n`, with `𝒜` replaced by
  `Unitization ℂ Ψ⁰_c(G)`, which contains `J` as a two-sided ideal (Lo2.2), and with `ind_a(P)`
  replaced by Lo3.2's `ind_a([σ(P)])`.

**Checks.**

- *Invertible operators.* If `Q * P = 1 = P * Q`, then `e = diag(1, 0)` and `Ind_c(P) = 0`.
- *The point.* For `G = pt`, `J = 𝒜 = ℂ` and any matrix `P : ℂ^a → ℂ^b` with the parametrix
  `Q = 0`: `S₀ = 1_a`, `S₁ = 1_b`, `e = [[0, 2P], [0, 1_a]]` has rank `a`, and `Ind_c(P) = a − b`.
- *The corner coefficient.* For the scalars `P = 1`, `Q = 1/2`, `e = [[3/4, 3/4], [1/4, 1/4]]` is
  idempotent of trace `1`, while `[[3/4, 1/2], [1/4, 1/4]]`, with `S₁P` in the corner, is not: the
  upper left entry of its square is `11/16`.

*Needs:* Lo2.2–Lo2.3, Lo3.2; AlgebraicKTheory A0.3–A0.4, A3.2–A3.4; OperatorKTheory K1.3–K1.4;
Mathlib `Unitization`, `TwoSidedIdeal`, `IsIdempotentElem`, `Matrix.mul_fin_two`.

### 3.4 Naturality and basic examples (Lo3.4)

Prove, for the reduced algebras and, when `G` is Hausdorff, for the full ones:

- **(a) open subgroupoids** (Carrillo Rouse, Proposition 5.12, p. 23, for compactly supported
  indices): for an open subgroupoid `G′ ⊆ G` with units `M′ = G′ ∩ M`, `A(G′) = A|_{M′}`, extension
  by zero of compactly supported operators maps the symbol extension of `G′` to that of `G`, and
  `ind_{a,G}(ext σ) = ι_* ind_{a,G′}(σ)` for `σ ∈ K_j(C₀(A*|_{M′}))`, where `ext` is extension by
  zero and `ι` is Fo4.2's isometric inclusion;
- **(b) products with manifolds**: for a manifold `X` regarded as a unit groupoid,
  `C*_r(G × X) ≅ C*_r(G) ⊗ C₀(X)` (CStarAlgebras C5.1–C5.2), `A(G × X)* = A* × X`, and
  `ind_{a,G×X}(σ ⊠ c) = ind_{a,G}(σ) ⊠ c` for `c ∈ K⁰_c(X)`, the external product of
  OperatorKTheory K3.4; for `X = ℝ^{2k}` and `c = β` this reads
  `ind_{a,G×ℝ^{2k}}(σ ⊠ β) = B(ind_{a,G}(σ))` (Carrillo Rouse, pp. 22–23);
- **(c) closed saturated subsets** (Debord–Skandalis, Theorem 3.7 a), pp. 18–19): for a closed
  `G`-saturated `Z ⊆ M`, let `C*_r(G)_Z` be the completion of `C_c^∞(G, Ω^{1/2})` for
  `sup_{x∈Z} ‖π_x(·)‖`, `r_Z : C*_r(G) → C*_r(G)_Z` the quotient map, and `Ψ*_r(G)_Z` the image of
  `Ψ*_r(G)` under `⊕_{x∈Z} π_x`; then `0 → C*_r(G)_Z → Ψ*_r(G)_Z → C₀(SA*|_Z) → 0` is exact,
  Lo3.2's construction gives `ind_{a,Z} : K_j(C₀(A*|_Z)) → K_j(C*_r(G)_Z)`, and
  `(r_Z)_* ∘ ind_a = ind_{a,Z} ∘ res_Z` with `res_Z` the restriction to `A*|_Z`; the construction is
  transitive for `Z′ ⊆ Z`; for Hausdorff `G`, `C*_r(G)_Z` is OperatorAlgebraDynamics D5's reduced
  algebra of the locally compact groupoid `G_Z = s⁻¹(Z)`; when `Z` is a submanifold and `G_Z` a Lie
  groupoid (LieGroupoidsPoisson §G3.4), `ind_{a,Z} = ind_{a,G_Z}`;
- **(d) vector bundles** (Theorem 3.7 b), p. 19): a vector bundle `V → X` regarded as a groupoid,
  with `s = t` the projection and fibrewise addition, has `A = V`, and `Ω^{1/2}` is canonically the
  bundle of fibre densities; `C*(V) = C*_r(V) ≅ C₀(V*)` through
  `ℱf(x, ξ) = ∫_{V_x} e^{−i⟨u, ξ⟩} f(x, u)` (OperatorAlgebraDynamics D4.Harmonic fibrewise, whose
  transform `f̂(χ) = ∫ f χ` has no conjugation, after identifying `V*_x` with the dual group of
  `V_x` by `ξ ↦ (u ↦ e^{−i⟨u, ξ⟩})`; with D5's disintegration for the full algebra), and
  `ind_{a,V}` is the identity through `ℱ`;
- **(e) pair groupoids**: for a closed `M`, `C*_r(M × M) = K(L²(M))` (Fo4.2), `Ψ*_r(M × M)` is
  IndexTheory I2.6's closure, and `ind_a : K⁰_c(T*M) → K₀(K) = ℤ` is IndexTheory I2.3's analytic
  index;
- **(f) étale groupoids**: if `A = 0`, then `Ψ*_r(G) = C*_r(G)` and `ind_a` is induced by the
  inclusion `C₀(M) → C*_r(G)`.

**Checks.**

- *Fourier sign.* For the group `ℝ`, `ℱ(f′)(ξ) = iξ ℱf(ξ)`; with `e^{+i⟨u, ξ⟩}` in `ℱ`, `ind_{a,ℝ}`
  would be the map induced by `ξ ↦ −ξ`, which is `−1` on `K₁(C₀(ℝ))`.
- *Fibres of a fibration.* For `M ×_B M` and `Z = π⁻¹(b)`, (c) restricts the index to the pair
  groupoid of the fibre, where (e) gives the index of the operator on that fibre.
- *Kronecker transversal.* For the étale groupoid `ℤ ⋉ ℝ/ℤ` of an irrational rotation (Fo6.2), (f)
  sends `[1] ∈ K₀(C(ℝ/ℤ))` to `[1] ∈ K₀(A_θ)`.

*Needs:* Lo3.1–Lo3.2; FoliationCStarAlgebras Fo4.2; LieGroupoidsPoisson §G3.4; CStarAlgebras
C5.1–C5.2; OperatorKTheory K3.1, K3.4; OperatorAlgebraDynamics D4.Harmonic, D5; IndexTheory I2.3,
I2.6.

### Examples

The point and the unit groupoids; the group `ℝ` with its Fourier transform; pair groupoids of
spheres; the transversal groupoid `ℤ ⋉ ℝ/ℤ` of the Kronecker foliation.

### Dependencies

Lo2; FoliationCStarAlgebras Fo4.2–Fo4.3; CStarAlgebras C1.3, C1.7, C5.1–C5.2; HilbertModules
H1–H2; OperatorKTheory K1.3–K1.4, K1.6, K2.3, K3.1, K3.2, K3.4, K4.2; TopologicalKTheory T3;
IndexTheory I2.1, I2.3, I2.6; AlgebraicKTheory A0.3–A0.4, A3.2–A3.4; OperatorAlgebraDynamics
D4.Harmonic, D5.

## Layer Lo4: deformation to the normal cone and the adiabatic groupoid

### 4.1 The deformation to the normal cone (Lo4.1)

For a closed embedded submanifold `Z` of a Hausdorff manifold `Y` with normal bundle `N`, let
`DNC(Y, Z) = (Y × ℝ*) ⊔ (N × {0})` (Debord–Skandalis, §2.3.1, pp. 9–10). Prove:

- there is a unique smooth structure on `DNC(Y, Z)` in which the map to `Y × ℝ`, `(y, λ) ↦ (y, λ)`
  and `(x, ξ, 0) ↦ (x, 0)`, is smooth and, for every smooth `f` vanishing on `Z`, the function
  `f^dnc`, equal to `f(y)/λ` on `Y × ℝ*` and to `df(ξ)` on `N × {0}`, is smooth; it is the structure
  in which, for every tubular map `θ` (Lo1.3), the chart `Θ(x, ξ, λ) = (θ(x, λξ), λ)` for `λ ≠ 0`
  and `Θ(x, ξ, 0) = (x, ξ, 0)`, on `{(x, ξ, λ) : (x, λξ) ∈ dom θ}`, is a diffeomorphism onto an open
  set; the key step is Hadamard's lemma (`contDiff_dncLift`); `DNC(Y, Z)` is a Hausdorff
  second-countable manifold of dimension `dim Y + 1` in which `Y × ℝ*` is open and dense;
- functoriality (Remark 2.10, p. 10): a smooth map of pairs `f : (Y, Z) → (Y′, Z′)` induces the
  smooth map `DNC(f)`, `(y, λ) ↦ (f(y), λ)` and `(x, ξ, 0) ↦ (f(x), [df(ξ)], 0)`, compatibly with
  composition; and `DNC(Y × Y′, Z × Z′)` is the fibre product `DNC(Y, Z) ×_ℝ DNC(Y′, Z′)` of the
  maps to `ℝ`, through the charts `Θ` of products of tubular maps;
- the zooming action `α_t(y, λ) = (y, tλ)`, `α_t(x, ξ, 0) = (x, ξ/t, 0)`, `t > 0`, is a smooth
  action by diffeomorphisms; in a chart, `α_t(Θ(x, ξ, λ)) = Θ(x, ξ/t, tλ)` (pp. 10 and 19).

**Checks.**

- *A point in the line.* For `Y = ℝ` and `Z = {0}`, the chart `(ξ, λ) ↦ (λξ, λ)` identifies
  `DNC(ℝ, 0)` with `ℝ²`; the map to `ℝ × ℝ` has rank `1` at `λ = 0`, so the smooth structure is not
  that of a subspace of `Y × ℝ`.
- *The coordinate function.* For `f(y) = y`, `f^dnc(ξ, λ) = ξ` in the chart, smooth across
  `λ = 0`.
- *Zooming.* `f^dnc ∘ α_t = t⁻¹ f^dnc`.

*Needs:* Lo1.1, Lo1.3; Tau Ceti tubular neighbourhoods.

### 4.2 The adiabatic groupoid (Lo4.2)

For a Lie groupoid `G ⇉ M` let `G_ad = DNC(G, M) = (G × ℝ*) ⊔ (A × {0}) ⇉ M × ℝ`, with
`(g, λ) : (s(g), λ) → (t(g), λ)`, `(v, 0) : (x, 0) → (x, 0)` for `v ∈ A_x`, and
`(v, 0)(w, 0) = (v + w, 0)` (Debord–Skandalis, Corollary 2.11, p. 10; Nistor–Weinstein–Xu,
Example 7, p. 20). When `G` is not Hausdorff, the charts near `A × {0}` are those of an s-fibre
exponential (Lo2.1). Prove:

- `G_ad` is a Lie groupoid (LieGroupoidsPoisson §G0.2), Hausdorff exactly when `G` is; its
  algebroid is the pullback of `A` to `M × ℝ` with anchor `λρ` and bracket `λ[·,·]`
  (Nistor–Weinstein–Xu, p. 17); its restriction to `M × {λ}` is `G` for `λ ≠ 0`, through
  `(g, λ) ↦ g`, with the algebroid identification `v ↦ λv`, and the vector bundle groupoid `A` for
  `λ = 0`; the zooming action is by groupoid automorphisms;
- for the pair groupoid of `M`, the restriction `G_ad^{[0,1]}` of `G_ad` to `M × [0, 1]` is
  Connes's tangent groupoid (Connes 1994, Chapter II, §5, pp. 107–108): `(x_k, y_k, ε_k) → (x, X)`
  if and only if `x_k → x`, `y_k → x` and `(x_k − y_k)/ε_k → X` in a chart, `x_k` being the target;
  it is not the tangent groupoid `TΓ ⇉ TM` of LieGroupoidsPoisson §G6.2;
- for Hausdorff `G`, a positive smooth density `α` on `A` defines through FoliationCStarAlgebras
  Fo4.3 a smooth Haar system on `G_ad`, equal to `α` on the fibres `A_x × {0}` and to `|λ|^{−p}`
  times the Haar system of `α` on `G × {λ}`.

**Checks.**

- *Vector groups.* For `G = ℝ^p` over a point, `(g, λ) ↦ (g/λ, λ)` identifies `G_ad` with the
  trivial bundle of groups `ℝ^p × ℝ`.
- *Contraction.* For a non-abelian Lie group `G` over a point, the restriction of `G_ad` to
  `λ = 0` is the abelian group `A`.
- *The factor `|λ|^{−p}`.* For the pair groupoid of `ℝ` and `α = dv`, the fibre over `(y, λ)` is
  parametrized by `v = (x − y)/λ`, and `dv = dx/|λ|`.

*Needs:* Lo2.1, Lo4.1; LieGroupoidsPoisson §G0.2, §G2.1; FoliationCStarAlgebras Fo4.3.

### 4.3 C*-algebras and the adiabatic index (Lo4.3)

Let `G` be Hausdorff. Prove:

- **restriction sequences** (Debord–Skandalis, p. 9): for a second-countable locally compact
  Hausdorff groupoid `H` with a Haar system (OperatorAlgebraDynamics D5), an open invariant
  `U ⊆ H⁽⁰⁾` and its complement `Z`, extension by zero and restriction give an exact sequence
  `0 → C*(H_U) → C*(H) → C*(H_Z) → 0`; route: a representation of `C*(H)` that vanishes on
  `C*(H_U)` disintegrates (D5) over a quasi-invariant measure carried by `Z`, hence factors
  through `C*(H_Z)`. The sequence of reduced algebras is exact when `C*(H_Z) → C*_r(H_Z)` is
  injective. OperatorAlgebraDynamics D6 has the étale case; this is the case of a general Haar
  system, by D5's disintegration;
- for `H = G_ad^{[0,1]}`: `C*(G × (0, 1]) ≅ C₀((0, 1]) ⊗ C*(G)`, and likewise for the reduced
  algebras, through the factor `|λ|^{−p}` of Lo4.2; these algebras are contractible;
  `C*(A) = C*_r(A) ≅ C₀(A*)` (Lo3.4 (d)); hence
  `0 → C*_r(G × (0, 1]) → C*_r(G_ad^{[0,1]}) → C₀(A*) → 0`, with quotient map `ev₀`, and its full
  analogue are exact, and `(ev₀)_*` is an isomorphism (Connes 1994, Chapter II, §5, Proposition 5,
  p. 108, for tangent groupoids);
- **definition**: `ind_ad = (ev₁)_* ∘ (ev₀)_*⁻¹ : K_j(C₀(A*)) → K_j(C*_r(G))`, with `ev₁` the
  restriction to `M × {1}`, and likewise for `C*(G)`;
- **theorem** (Debord–Skandalis, Theorem 3.7, pp. 18–19; Connes 1994, Chapter II, §5, Lemma 6,
  p. 109, for pair groupoids): `ind_ad = ind_a`. Route: for `x ∈ K_j(C₀(A*))`, apply Lo3.4 (c) to
  the Lie groupoid `G_ad` over `M × ℝ`, its closed saturated subsets
  `M × [0, 1] ⊃ M × {0}, M × {1}` and the class `pr*x ∈ K_j(C₀(A* × [0, 1]))`: Lo3.4 (d) at
  `λ = 0` gives `(ev₀)_* ind_{a,[0,1]}(pr*x) = x`, and Lo4.2's identification at `λ = 1` gives
  `(ev₁)_* ind_{a,[0,1]}(pr*x) = ind_a(x)`.

**Checks.**

- *Units.* For the unit groupoid, `G_ad^{[0,1]} = M × [0, 1]`, `ev₀` and `ev₁` are homotopic, and
  `ind_ad` is the identity, as is `ind_a` (Lo3.4).
- *Vector groups.* For `G = ℝ^p`, under Lo4.2's trivialization both evaluations are the
  isomorphisms `C₀(ℝ^{p*}) ⊗ C[0, 1] → C₀(ℝ^{p*})`, and `ind_ad` is the identity of Lo3.4 (d).
- *The interval is needed.* Over `M × ℝ` instead of `M × [0, 1]` the kernel is
  `C*_r(G) ⊗ C₀(ℝ*)`, whose `K₁` is `K₀(C*_r(G))²`; for the point, `K₁(C₀(ℝ*)) = ℤ²`, and the
  evaluation at `0` is not a K-theory isomorphism.

*Needs:* Lo3.2, Lo3.4, Lo4.2; OperatorAlgebraDynamics D5; FoliationCStarAlgebras Fo4.3;
OperatorKTheory K2.3, K3.2.

### 4.4 Products (Lo4.4)

For Lie groupoids `G ⇉ M` and `H ⇉ N`, `G × H ⇉ M × N` is the product groupoid of
LieGroupoidsPoisson §G0.4. Prove:

- `A(G × H) = A(G) ⊞ A(H)` over `M × N`, so that `A(G × H)* = A(G)* × A(H)*`, and the half
  densities of `G × H` are the external tensor products of those of `G` and `H`; for Hausdorff `G`
  and `H`, `(G × H)_ad = G_ad ×_ℝ H_ad` as Lie groupoids over `M × N × ℝ`, by Lo4.1's products;
- for second-countable locally compact Hausdorff groupoids `H₁` and `H₂` with Haar systems
  (OperatorAlgebraDynamics D5), the regular representation of `H₁ × H₂` at `(x, y)` is
  `π_x ⊗ π_y` on `L²` of `(H₁)_x × (H₂)_y`, and `f₁ ⊗ f₂ ↦ f₁ ⊠ f₂` extends to an isomorphism
  `C*_r(H₁) ⊗ C*_r(H₂) ≅ C*_r(H₁ × H₂)` from the spatial tensor product (CStarAlgebras C5.1);
  route: `C_c(H₁) ⊙ C_c(H₂)` is dense in `C_c(H₁ × H₂)` for the inductive limit topology, the
  sums `⊕_x π_x` and `⊕_y π_y` are faithful, and the spatial norm does not depend on the faithful
  representations;
- **theorem**: for Hausdorff `G` and `H`, `x ∈ K_i(C₀(A(G)*))` and `y ∈ K_j(C₀(A(H)*))`,
  `ind_{a,G×H}(x ⊠ y) = ind_{a,G}(x) ⊠ ind_{a,H}(y)` in `K_{i+j}(C*_r(G × H))`, with
  OperatorKTheory K3.4's external products and the identifications
  `C₀(A(G × H)*) = C₀(A(G)*) ⊗ C₀(A(H)*)` and `C*_r(G × H) = C*_r(G) ⊗ C*_r(H)`, which list the
  factors in the same order. Route: `G_ad × H_ad` is a Lie groupoid over `M × ℝ × N × ℝ`, and
  Lo3.4 (c), with its transitivity, restricts from `M × [0, 1] × N × [0, 1]` to the closed
  saturated diagonal `{λ = μ}`; by the first two items this is a *-homomorphism
  `r_Δ : C*_r(G_ad^{[0,1]}) ⊗ C*_r(H_ad^{[0,1]}) → C*_r((G × H)_ad^{[0,1]})` with
  `ev₀ ∘ r_Δ = ev₀ ⊗ ev₀` and `ev₁ ∘ r_Δ = ev₁ ⊗ ev₁`; the external product is natural, so
  `(ev₀)_*⁻¹(x ⊠ y) = (r_Δ)_*((ev₀)_*⁻¹ x ⊠ (ev₀)_*⁻¹ y)`, and Lo4.3 gives the formula.

**Checks.**

- *Unit groupoids.* For the unit groupoid of a manifold `X` as `H`, `ind_{a,H}` is the identity
  (Lo3.4 (f)), and for `y ∈ K⁰_c(X)` the theorem is Lo3.4 (b) for Hausdorff `G`.
- *Pair groupoids.* For closed `X` and `Y`, the product of the pair groupoids is the pair groupoid
  of `X × Y`, `K(L²(X)) ⊗ K(L²(Y)) = K(L²(X × Y))`, the external product on `K₀(K) = ℤ` is
  multiplication (OperatorKTheory K3.4), and through Lo3.4 (e) the theorem is the multiplicativity
  of the index on closed manifolds. On `S¹ = ℝ/2πℤ`, let `Π₊` be the orthogonal projection onto the
  closed span of the `e^{inθ}`, `n ≥ 0`; `P = e^{−iθ} Π₊ + (1 − Π₊)` sends `e^{inθ}` to
  `e^{i(n−1)θ}` for `n ≥ 0` and fixes it for `n < 0`, so it is onto with kernel spanned by
  `1 − e^{−iθ}`, its symbol class `b` has `ind_a(b) = 1`, and `ind_a(b ⊠ b) = 1` on the torus.
- *Order of the factors.* For the group `ℝ`, `ind_a` is the Fourier identification (Lo3.4 (d)),
  and for `ℝ × ℝ` the theorem holds because the Fourier transform of `ℝ²` is the tensor product of
  those of the factors. For the generator `x` of `K₁(C₀(ℝ))`, `x ⊠ x` generates `K₀(C₀(ℝ²))`, on
  which the flip of the two coordinates acts by `−1` (OperatorKTheory K3.4's graded
  commutativity): listing the factors of `C₀(A(G × H)*)` as `H, G` while keeping
  `C*_r(G) ⊗ C*_r(H)` would change the sign of the formula.

*Needs:* Lo3.4 (b)–(f), Lo4.1–Lo4.3; LieGroupoidsPoisson §G0.4; OperatorAlgebraDynamics D5;
CStarAlgebras C5.1; OperatorKTheory K3.4.

### Examples

Connes's tangent groupoid of a closed manifold; the adiabatic groupoids of `ℝ^p` and of a compact
Lie group; the deformation of a point in a line; the pair groupoid of the torus as the product of
those of two circles.

### Dependencies

Lo1–Lo3; LieGroupoidsPoisson §G0.2, §G0.4, §G2.1, §G6.2; FoliationCStarAlgebras Fo4.3;
OperatorAlgebraDynamics D5; CStarAlgebras C5.1; OperatorKTheory K2.3, K3.2, K3.4; Tau Ceti tubular
neighbourhoods.

## Layer Lo5: foliations

### 5.1 Longitudinal pseudodifferential operators (Lo5.1)

For a foliation `F` of `M`, let `Ψ^m_c(M, F; E₁, E₂) = Ψ^m_c(Hol; E₁, E₂)`, with principal symbols
on `F* ∖ 0`. Prove:

- for `x ∈ M`, `P_x` is a pseudodifferential operator on `G_x`, which `t` maps onto the holonomy
  covering of the leaf through `x` (Fo2.1); for `P` supported in a foliation chart with plaques
  `B^p × {τ}`, `P` is a family, indexed by the transverse coordinate `τ`, of operators on the
  plaques (Connes 1994, Chapter II, §9, p. 134);
- the longitudinal differential operators, the differential operators on `M` that restrict to the
  leaves (hypotheses 1)–2) of p. 134), are exactly Lo2.3's `G`-differential operators for every
  source-connected integration `G` of `F` (Fo3.3), in particular for `Hol`, and longitudinal
  ellipticity is Lo2.3's ellipticity;
- for compact `M` and longitudinally elliptic `D`, `Ind_c(D) ∈ K₀(C_c^∞(Hol, Ω^{1/2}))` (Lo3.3;
  Connes 1994, Proposition 3, p. 136) and `ind_a(D) = j_* Ind_c(D) ∈ K₀(C*_r(Hol))` (§9.β, p. 137;
  Lo3.2–Lo3.3); for noncompact `M`, Lo3.1's sequence is Connes–Skandalis's Proposition 4.6
  (p. 1167), and Lo3.2–Lo3.3 apply to the elliptic `1 + A₀` of Lo2.3.

**Checks.**

- *Points.* For the foliation by points (`p = 0`), `Hol` is the unit groupoid, longitudinal
  operators are bundle maps, and `ind_a` is the identity (Lo3.4).
- *One leaf.* For a connected closed `M` foliated by itself, `Hol` is the pair groupoid (Fo2.2),
  and `ind_a` is IndexTheory's analytic index (Lo3.4 (e)).
- *Two integrations.* For the circles `S¹ × {y}` in `S¹ × ℝ`, `Mon` has source fibres `ℝ` and `Hol`
  has source fibres `S¹` (Fo3.3): for `h ∈ C_c^∞(ℝ)` with `h(y₀) ≠ 0`, `h(y)∂_θ` defines elements
  of `Ψ¹_c(Mon)` and of `Ψ¹_c(Hol)`, acting on the source fibres over `y₀` as `h(y₀)∂_θ` on
  functions on `ℝ` and on `S¹`, and only the second has a nonzero kernel there.

*Needs:* Lo2–Lo3; FoliationCStarAlgebras Fo2.1–Fo2.2, Fo3.3, Fo4.2.

### 5.2 Fibrations (Lo5.2)

For a submersion `π : M → B` of compact manifolds with connected fibres and `F = ker dπ` (Fo6.1),
`Hol = M ×_B M`, and Fo6.1's Morita equivalence gives `M_B : K₀(C*_r(Hol)) ≅ K⁰(B)`
(OperatorKTheory K2.3). Prove (Connes 1994, Chapter II, §9.γ, pp. 137–138; Debord–Skandalis, p. 18,
b)):

- for a longitudinally elliptic `D` of order `0`, a family `(D_b)` of elliptic operators on the
  fibres `M_b`, `M_B(ind_a(D))` is the module index (OperatorKTheory K4.2) of the field of
  operators `D_b` on the continuous field of Hilbert spaces `L²(M_b; E₁)` over `B`
  (HilbertModules H5), the image of `ℰ_{E₁}` under Fo6.1's Morita equivalence;
- if `dim ker D_b` and `dim coker D_b` are constant, `M_B(ind_a(D)) = [ker D] − [coker D]`, the
  difference of the kernel and cokernel bundles.

**Checks.**

- *Products.* For `M = B × P` and `D = 1 ⊗ D_P`, `M_B(ind_a(D)) = ind(D_P) · [B × ℂ]` (Lo3.4 (b),
  (e)).
- *Ranks.* At `b ∈ B` the rank of `M_B(ind_a(D))` is the index of `D_b` (Lo3.4 (c)).

*Needs:* Lo3.4, Lo5.1; FoliationCStarAlgebras Fo6.1; OperatorKTheory K2.3, K4.2; HilbertModules
H5.

### 5.3 Suspensions and coverings (Lo5.3)

For a regular covering `B̂ → B` with deck group `Γ`, the suspension `M_φ` of `φ : Γ → Diff(P)` and
its suspension groupoid `G_φ = (B̂ × B̂ × P)/Γ` (Fo6.3), prove: `ind_{a,G_φ}`, composed with Fo6.3's
Morita equivalence, takes values in `K₀(C₀(P) ⋊_r Γ)`; when `φ` is germ-faithful, `G_φ = Hol` and
this is the analytic index of the suspension foliation. For `P` a point, `G_φ` is the gauge
groupoid `(B̂ × B̂)/Γ` of the covering (LieGroupoidsPoisson §G0.3), `A = TB`, and
`ind_a : K⁰_c(T*B) → K₀(C*_r(Γ))` is the index of elliptic operators on `B` with values in
`C*_r(Γ)` (Debord–Skandalis, p. 18, c)).

**Checks.**

- *Trivial covering.* For `B̂ = B`, `Γ = 1`, `C*_r(Γ) = ℂ` and the index is IndexTheory's
  (Lo3.4 (e)).
- *Holonomy versus suspension.* For trivial `φ` and `Γ ≠ 1`, `G_φ ≠ Hol` (Fo6.3): the index of
  `G_φ` lands in `K₀(C₀(P) ⊗ C*_r(Γ))`, that of `Hol = M_φ ×_P M_φ` in `K₀(C₀(P))` (Lo5.2).

*Needs:* Lo5.1–Lo5.2; FoliationCStarAlgebras Fo6.3; LieGroupoidsPoisson §G0.3; OperatorKTheory
K2.3.

### 5.4 Flows (Lo5.4)

Let `α` be a smooth action of `ℝ` on a compact `M` and `M ⋊_α ℝ` its action groupoid
(LieGroupoidsPoisson §G0.3), whose full and reduced algebras are `C(M) ⋊_α ℝ`
(OperatorAlgebraDynamics D5, transformation groupoids, and D2, amenability), with algebroid
`M × ℝ` and `A* = M × ℝ`. Prove:

- if `α` is free, its orbits are the leaves of a rank-one foliation `F_α` and
  `Hol(M, F_α) = M ⋊_α ℝ`: the action groupoid is a source-simply-connected integration of `F_α`,
  hence `Mon` (Fo3.3), and `Mon → Hol` is injective because the leaves are lines;
- there is `ε ∈ {1, −1}` such that for every compact `M` and every smooth `α`,
  `ind_a ∘ θ_M = ε · t_α : K₁(C(M)) → K₀(C(M) ⋊_α ℝ)`, where
  `θ_M : K₁(C(M)) ≅ K₀(C₀(M × ℝ))` is OperatorKTheory K2.3's suspension isomorphism in the covector
  coordinate and `t_α` is K7.7's Connes–Thom map; in particular `ind_a` is an isomorphism (Connes
  1994, Chapter II, §9.γ, pp. 139–140). Route: the action `(t, (y, s)) ↦ (α_{st}(y), s)` of `ℝ` on
  `M × [0, 1]` deforms `α` to the trivial action; Lo3.4 (c) at `s = 0` and `s = 1` and K7.7's
  naturality for equivariant evaluations reduce the statement to the trivial action, where `ind_a`
  is Lo3.4 (d)'s Fourier identification and `ε` compares it with K7.7's normalization of `t_0`;
- for the Kronecker foliation (Fo6.2),
  `ind_a : K⁰_c(F*) ≅ K¹(T²) ≅ ℤ² → K₀(C(T²) ⋊ ℝ) ≅ K₀(A_θ) ≅ ℤ²` is an isomorphism
  (OperatorKTheory 7.4).

**Checks.**

- *Rational slope.* For a rational slope on `T²`, the action groupoid has isotropy and
  `Hol = T² ×_{S¹} T²` (Fo6.2): the statement concerns `M ⋊_α ℝ`, with
  `K₀(C(T²) ⋊ ℝ) ≅ K¹(T²) = ℤ²`, while `K₀(C*_r(Hol)) ≅ K⁰(S¹) = ℤ` (Lo5.2).
- *Ranks.* For the Kronecker foliation both sides are `ℤ²`, consistent with an isomorphism.

*Needs:* Lo3.4, Lo5.1; FoliationCStarAlgebras Fo3.3, Fo6.2; LieGroupoidsPoisson §G0.3;
OperatorAlgebraDynamics D2, D5; OperatorKTheory K2.3, 7.4, K7.7.

### Examples

Simple foliations `B × P`; the Kronecker foliations of `T²`; the suspension of `u ↦ 2u`; gauge
groupoids of regular coverings; the horocycle flow of a compact quotient of `SL(2, ℝ)` (Connes
1994, Chapter II, §9.γ, p. 140).

### Dependencies

Lo2–Lo4; FoliationCStarAlgebras Fo2.1–Fo2.2, Fo3.3, Fo4.2, Fo6.1–Fo6.3; OperatorAlgebraDynamics
D2, D5; OperatorKTheory K2.3, K4.2, 7.4, K7.7; HilbertModules H5; LieGroupoidsPoisson §G0.3.

## Layer Lo6: the Connes–Skandalis theorem

### 6.1 Products and flow boxes (Lo6.1)

Prove:

- for a foliation `F` of `M` and a manifold `X`, the foliation `F × 0` of `M × X` has holonomy
  groupoid `Hol(M, F) × X`, the product with the unit groupoid of `X`, with
  `C*_r = C*_r(Hol) ⊗ C₀(X)` and the naturality of Lo3.4 (b);
- a *flow box* around a transversal `T` of a foliation `(M′, F′)` (FoliationCStarAlgebras,
  Conventions) is an open `Ω ⊇ T` with a submersion `π_Ω : Ω → T`, `π_Ω|_T = id`, whose fibres are
  contractible plaques, open in the leaves, and are the leaves of `F′|_Ω`; then
  `Hol(Ω, F′|_Ω) = Ω ×_T Ω` (Fo6.1, Fo3.1), an open subgroupoid of `Hol(M′, F′)` (Fo4.1), and
  `e_T = ι_* ∘ M_T⁻¹ : K⁰_c(T) → K₀(C*_r(Hol(M′, F′)))`, with `M_T` Fo6.1's Morita isomorphism
  `K₀(C*_r(Ω ×_T Ω)) ≅ K⁰_c(T)` and `ι` Fo4.2's inclusion (Connes 1994, Chapter II, §8, Lemma 2,
  p. 125, and §9.γ, p. 138); `e_T` does not depend on the flow box.

**Checks.**

- *Points.* For `p = 0`, `Ω = T` is open in `M′`, `Hol(Ω) = Ω`, and `e_T` is extension by zero
  `K⁰_c(T) → K⁰_c(M′)`.
- *Horizontal lines.* For the horizontal lines of `ℝ²` and `T = {0} × (0, 1)`, `Ω = ℝ × (0, 1)`,
  `C*_r(Ω ×_T Ω) = C₀(0, 1) ⊗ K(L²(ℝ))`, and `e_T` is induced by the inclusion of this ideal
  (Fo5.1, Checks).

*Needs:* Lo3.4; FoliationCStarAlgebras Fo3.1, Fo4.1–Fo4.2, Fo6.1; OperatorKTheory K2.3.

### 6.2 The Thom groupoid (Lo6.2)

Let `N → T` be a real vector bundle of rank `p` with a Euclidean metric over a manifold `T`, and
`H = N ×_T N ⇉ N` the groupoid of the submersion `N → T` (Fo6.1). Its algebroid is the vertical
bundle, and `A(H)*` is the total space of `N ⊕ N*` over `T`, a complex vector bundle `N ⊗ ℂ`
through `z = η♯ − iw` (Conventions). Let `Θ_N : K⁰_c(T) → K⁰_c(A(H)*)` be multiplication by the
wedge Thom class of `N ⊗ ℂ` (TopologicalKTheory T5; IndexTheory, Conventions) and
`M_T : K₀(C*_r(H)) ≅ K⁰_c(T)` Fo6.1's Morita isomorphism. Prove (Carrillo Rouse, Proposition 6.1,
p. 25; Debord–Lescure–Nistor, Theorem 6.2):

- **Thom lemma**: `M_T ∘ ind_{a,H} ∘ Θ_N = id`;
- route: for `T` a point, `H` is the pair groupoid of `ℝ^p`, an open subgroupoid of the pair
  groupoid of `S^p`, and through Lo3.4 (a), (e) the lemma is IndexTheory's normalization
  `ind_a(w_{ℝ^p ⊗ ℂ}) = 1` (I5.3–I5.4, with I2.5's excision); for trivial `N` it follows by
  Lo3.4 (b); in general, `ind_{a,H}` is the deformation index of `H_ad` (Lo4.3), and the family over
  `T` of the `O(p)`-invariant harmonic oscillators on `L²(N_t; Λ(N_t ⊗ ℂ))`, whose kernels are the
  lines of the Gaussians `e^{−|w|²/2}·1`, represents the identity (Debord–Lescure–Nistor, proof of
  Theorem 6.2).

**Checks.**

- *The conjugate structure.* With `z̄ = η♯ + iw` in place of `z` the composite is multiplication
  by `(−1)^p [Λ^p N ⊗ ℂ]`, the determinant twist of IndexTheory's Conventions, which is `(−1)^p`
  when `N` is orientable; for `p = 1` over a point, conjugation acts by `−1` on `K⁰_c(ℂ)`, while for
  the tautological line bundle `L` over `ℝP²` the composite is `−[L ⊗ ℂ] ≠ −1` in `K⁰(ℝP²)`.
- *Rank zero.* For `p = 0`, `H = T`, and `Θ_N` and `M_T` are identities.

*Needs:* Lo3.4, Lo4.3, Lo6.1; FoliationCStarAlgebras Fo6.1; TopologicalKTheory T5; IndexTheory,
Conventions, I2.5, I5.3–I5.4.

### 6.3 The topological index (Lo6.3)

Let `M` be compact with a foliation `F` of rank `p`. Choose a smooth embedding `i : M → ℝ^{2m}`
(Mathlib `exists_embedding_euclidean_of_compact`, followed by a linear inclusion), a Euclidean
metric on `F`, `ν_x = di(F_x)^⊥ ⊆ ℝ^{2m}`, `M′ = M × ℝ^{2m}` with the foliation `F′ = F × 0`, and
`φ(x, ξ) = (x, i(x) + ξ)` on `ν` (Connes 1994, Chapter II, §9.γ, p. 138; Connes–Skandalis,
Theorem 4.14, p. 1172). Prove:

- `φ` is transverse to `F′` along the zero section, because `ℝ^{2m} = di(F_x) ⊕ ν_x`; for small
  `ε > 0`, `φ` restricted to `ν_ε = {|ξ| < ε}` is an embedding onto a transversal `T` of `F′`, and
  `P(x, ξ, w) = (exp_x(w), i(x) + ξ)`, with `exp` the exponential map of the leafwise metric, is a
  diffeomorphism from `{|ξ| < ε, w ∈ F_x, |w| < ε}` onto a flow box `Ω ⊇ T` (Lo6.1) with plaques
  `P(x, ξ, ·)`; the plaque bundle `N` over `T`, with fibre `F_x` at `φ(x, ξ)`, gives
  `Hol(Ω, F′|_Ω) ≅ N ×_T N` (Lo6.2);
- `A(Hol(Ω))* = F′*|_Ω` is open in `A(Hol(M′))* = F* × ℝ^{2m}`, and with `𝔢` the extension by zero,
  `𝔢 ∘ Θ_N : K⁰_c(T) → K⁰_c(F* × ℝ^{2m})` is an isomorphism, equal to `m_* ∘ Θ_ν`, where
  `K⁰_c(T) = K⁰_c(ν)` through `φ` and a radial rescaling, `Θ_ν : K⁰_c(ν) → K⁰_c(ν ⊕ F ⊕ F*)` is the
  Thom isomorphism of `F ⊗ ℂ` (with `z = η♯ − iw`) on the total space of `ν`, and
  `m(x, ξ, w, η) = (x, η, ξ − di_x(w))` is a diffeomorphism from the total space of
  `ν ⊕ F ⊕ F*` onto `F* × ℝ^{2m}`; route: the shear `(y, t) ↦ (y, t − i(y))` of `M′`, isotopic to
  the identity, followed by the linearization of `P` along the zero section, an isotopy of open
  embeddings as in Lo4.1;
- **definition**: `Φ = (𝔢 ∘ Θ_N)⁻¹ ∘ (· ⊠ β) : K⁰_c(F*) → K⁰_c(T)` and
  `ind_t = B⁻¹ ∘ e_T ∘ Φ : K⁰_c(F*) → K₀(C*_r(Hol))`, where `B` is the Bott isomorphism
  `x ↦ x ⊠ β` of the Conventions, `K₀(C*_r(Hol)) → K₀(C*_r(Hol) ⊗ C₀(ℝ^{2m})) = K₀(C*_r(Hol(M′)))`
  (Lo6.1), with the same generator `β` as in `· ⊠ β`; by the previous item,
  `Φ = Θ_ν⁻¹ ∘ m_*⁻¹ ∘ (· ⊠ β)`.

**Checks.**

- *A point.* For `M` a point, `F = 0` and `T` is a ball in `ℝ^{2m}`; `Φ(1) = β`, `e_T` is extension
  by zero, and `ind_t(1) = B⁻¹(β) = 1`.
- *Rank zero.* For `F = 0`, `m` is the identity of `M × ℝ^{2m}`, `Φ(σ) = σ ⊠ β` and `ind_t` is the
  identity, as is `ind_a` (Lo3.4 (f)).
- *Independence of `β`.* Replacing `β` by `−β` multiplies `B` and `Φ` by `−1` and leaves `ind_t`
  unchanged.

*Needs:* Lo4.1, Lo6.1–Lo6.2; OperatorKTheory K3.1, K3.4; TopologicalKTheory T4–T5; Mathlib
`exists_embedding_euclidean_of_compact`.

### 6.4 The longitudinal index theorem (Lo6.4)

Prove (Connes–Skandalis, Theorem 4.14, p. 1172; Connes 1994, Chapter II, §9.γ, Theorem 6,
pp. 138–139): for a compact foliated `M`, `ind_a = ind_t` on `K⁰_c(F*)`; in particular `ind_t`
does not depend on `i`, `ε` and the metrics, and `ind_a(D) = ind_t([σ(D)])` for every
longitudinally elliptic `D`. Route (Carrillo Rouse, Theorem 6.4, pp. 26–27, at the level of
C*-algebras), for `σ ∈ K⁰_c(F*)`:

- `B(ind_a(σ)) = ind_{a,Hol(M′)}(σ ⊠ β)` by Lo3.4 (b) and Lo6.1;
- `σ ⊠ β = 𝔢(Θ_N(Φσ))` by the definition of `Φ`;
- `ind_{a,Hol(M′)}(𝔢(Θ_N(Φσ))) = ι_* ind_{a,Hol(Ω)}(Θ_N(Φσ))` by Lo3.4 (a);
- `ind_{a,Hol(Ω)}(Θ_N(Φσ)) = M_T⁻¹(Φσ)` by Lo6.2, and `ι_* ∘ M_T⁻¹ = e_T` (Lo6.1), so
  `B(ind_a(σ)) = e_T(Φσ)` and `ind_a(σ) = ind_t(σ)`.

**Checks.**

- *One leaf.* For a connected `M` foliated by itself, `Hol` is the pair groupoid, and with
  Lo3.4 (e) and IndexTheory I5.5 the theorem identifies `ind_t` with IndexTheory I3.3's topological
  index.
- *Flows.* For the Kronecker foliation `ind_t` is an isomorphism `ℤ² → ℤ²` (Lo5.4).
- *Rank zero and points.* Lo6.3's checks give `ind_t = ind_a = id` for `F = 0`.

*Needs:* Lo3.4, Lo5.1, Lo6.1–Lo6.3.

### Examples

The point; foliations by points; a closed manifold foliated by itself; the Kronecker foliations;
simple foliations.

### Dependencies

Lo3–Lo5; FoliationCStarAlgebras Fo3.1, Fo4.1–Fo4.2, Fo6.1; OperatorKTheory K3.1, K3.4;
TopologicalKTheory T4–T5; IndexTheory, Conventions, I2.5, I3.3, I5.3–I5.5.

## Downstream consumers

None of the following supplies anything to this roadmap beyond the supplier contracts; they are the
roadmaps whose objects reappear here, and which can consume it.

- FoliationCStarAlgebras: the traces of transverse measures of Fo7 pair with `ind_a(D)`; the
  measured index theorem is outside both roadmaps.
- NoncommutativeGeometry: the cyclic pairings with algebraic `K₀` of N2 apply to the compactly
  supported index `Ind_c(D)` of Lo3.3.
- IndexTheory: Lo3.4 (e) and Lo6.4 with `F = TM` recover its analytic and topological indices.
- OperatorKTheory: K7.7's Connes–Thom maps are analytic indices of action groupoids (Lo5.4).
- PseudodifferentialOperators: its classical operators are the source-fibre operators of Lo2.2.

## Scope and ownership

This roadmap owns, in six layers cited as Lo1–Lo6 (subsection `k.n` of layer Lo`k` is Lo`k.n`):

- Lo1: classical symbols on the dual of a vector bundle with their homogeneous model; conormal
  distributions of vector bundles and of closed submanifolds, with principal symbols, and the
  conormal classes and principal symbols of their pushforwards, pullbacks and transverse products.
- Lo2: s-fibre exponentials and Hausdorff tubular neighbourhoods of the units; the classes
  `Ψ^m_c(G; E₁, E₂)` of a Lie groupoid whose arrows need not be Hausdorff, with convolution,
  adjoints and principal symbols; the identification with right-invariant families; `G`-differential
  operators and `U(A)`; ellipticity and parametrices, in the unitization of `Ψ⁰_c(G)` when `M` is
  not compact.
- Lo3: the multiplier realization and the symbol extension of `C*_r(G)`, and of `C*(G)` for
  Hausdorff `G`; the analytic index with its mapping-cone and module descriptions; excision for
  `K₀` of an ideal and the compactly supported index, for compact and noncompact `M`; naturality
  for open subgroupoids, products with manifolds, closed saturated subsets, vector bundles, pair and
  étale groupoids.
- Lo4: deformations to the normal cone with the zooming action and their products; adiabatic
  groupoids and their Haar systems; the restriction sequences of locally compact Hausdorff
  groupoids with Haar systems, beyond OperatorAlgebraDynamics D6's étale case; the adiabatic index
  of a Hausdorff Lie groupoid; the reduced algebras of products of locally compact groupoids, and
  the multiplicativity of the analytic index for products of Hausdorff Lie groupoids.
- Lo5: longitudinal operators, and the indices of fibrations, suspensions, gauge groupoids of
  coverings and flows.
- Lo6: products and flow boxes, the Thom groupoid lemma, the Connes–Skandalis topological index and
  the longitudinal index theorem.

It leaves the following to the named owners and consumes them by section.

- **LieGroupoidsPoisson** owns Lie groupoids whose arrows need not be Hausdorff (§G0.2), unit,
  pair, action and gauge groupoids (§G0.3), product groupoids (§G0.4), Lie algebroids with the
  right-invariant bracket (§G2.1), restriction to submanifolds (§G3.4), and the tangent groupoid
  `TΓ ⇉ TM` (§G6.2), which is not Connes's tangent groupoid.
- **FoliationCStarAlgebras** owns holonomy groupoids (Fo2), foliation groupoids and monodromy
  groupoids (Fo3), half-density algebras, regular representations, reduced and full algebras and
  Haar systems of Lie groupoids (Fo4), transversal modules (Fo5), and simple foliations, Kronecker
  foliations and suspensions, among them that of the flat shift (Fo6).
- **PseudodifferentialOperators** owns symbols and classical expansions on `ℝⁿ` (P2), oscillatory
  integrals and kernels (P3), the calculus on manifolds with symbol recovery (P4), parametrices
  (P6), and the pullback, products and proper pushforward of distributions (9.2, in layer P8).
- **OperatorAlgebraDynamics** owns crossed products by `ℝ` and amenability (D2), the Fourier
  isomorphism of abelian group C*-algebras (D4.Harmonic), Haar systems, full and reduced
  algebras, disintegration and transformation groupoids of locally compact Hausdorff groupoids
  (D5), and the restriction sequences of étale groupoids (D6).
- **CStarAlgebras** owns ideals and quotients (C1.3), multiplier algebras (C1.7) and tensor
  products (C5.1–C5.2); **HilbertModules** owns Hilbert modules and their operators (H1–H2) and
  continuous fields of Hilbert spaces (H5).
- **OperatorKTheory** owns `K_j` of C*-algebras and its comparison with algebraic `K₀` (K1–K2),
  Bott periodicity, six-term sequences and external products (K3.1, K3.2, K3.4), the module index
  (K4.2), the K-theory of the rotation algebras (7.4) and the Connes–Thom isomorphism (K7.7).
- **TopologicalKTheory** owns compactly supported K-theory and relative triples (T3), Bott
  periodicity (T4) and Thom isomorphisms (T5). **IndexTheory** owns symbol classes, the analytic and
  topological indices of closed manifolds, excision and the Bott normalization (I2.1, I2.3, I2.5,
  I2.6, I3.3, I5.3–I5.5), and the conventions for complex structures and wedge classes.
  **AlgebraicKTheory** owns `K₀` of rings, idempotents, relative groups and the reduced groups of
  unitizations (A0.3–A0.4, A3.2–A3.4).
- **ComplexKahlerGeometry** owns distributions and density bundles on manifolds (K5a), and Tau
  Ceti owns tubular neighbourhoods.

Outside this roadmap: the measured index theorem and the cyclic-cohomological index formulas for
foliations; Hilsum–Skandalis maps, geometric K-homology and the Baum–Connes assembly map for
foliations; vanishing for positive leafwise scalar curvature and leafwise homotopy invariance of the
signature (Connes 1994, Chapter II, §9.β, Propositions 4–5); Sobolev scales, unbounded realizations
and complex powers on groupoids; the C*-algebras of adiabatic groupoids of non-Hausdorff Lie
groupoids; deformation and blowup groupoids `DNC(G, H)` for subgroupoids `H` other than the units,
b-calculi and manifolds with corners; Fourier integral operators, Boutet de Monvel's calculus and
filtered calculi; the zooming-action characterizations of conormal distributions
(Debord–Skandalis, Theorems 3.9–3.10); the Euler class formula of Connes–Skandalis (4.17); and index
theorems with leafwise immersions in place of embeddings.

## Exact supplier contracts

### From Mathlib

At Mathlib `1b1ccf4b088b32fa3f23f2de1127433254a81e1e`:

- `FourierTransformInv` with the notation `𝓕⁻` (`Mathlib/Analysis/Fourier/Notation.lean`),
  `Real.fourierInv_eq` (`Mathlib/Analysis/Fourier/FourierTransform.lean`),
  `Continuous.fourier_fourierInv_eq` and `MeasureTheory.Integrable.fourierInv_fourier_eq`
  (`Mathlib/Analysis/Fourier/Inversion.lean`); `SchwartzMap`; `EuclideanSpace` and
  `EuclideanSpace.single`.
- `ContDiff`, `ContDiffOn`, `fderiv`, `HasCompactSupport`, `VectorBundle`.
- `exists_embedding_euclidean_of_compact` (`Mathlib/Geometry/Manifold/WhitneyEmbedding.lean`) and
  `exists_isMIntegralCurveAt_of_contMDiffAt`
  (`Mathlib/Geometry/Manifold/IntegralCurve/ExistUnique.lean`).
- `TwoSidedIdeal`, `IsIdempotentElem`, `Matrix` with `Matrix.mul_fin_two`
  (`Mathlib/LinearAlgebra/Matrix/Notation.lean`), and `Unitization`.

### From Tau Ceti

At Tau Ceti `2fd255d997f47c0b5d834ee416c7015d55444ce5`:

- `TauCeti.SmoothEmbedding`, `TauCeti.SmoothEmbedding.NormalSpace` and
  `TauCeti.SmoothEmbedding.exists_diffeomorph_normalBundle_subset`
  (`TauCeti/Geometry/Manifold/TubularNeighborhood/Existence.lean`).
- `TauCeti.Foliation`, through FoliationCStarAlgebras, and `TauCeti.SplitK0`, through
  AlgebraicKTheory.

### From TauCetiRoadmap.FoliationCStarAlgebras

Conventions (arrows, transversals, half densities and convolution); Fo2.1–Fo2.2 (the holonomy
groupoid as a Lie groupoid with algebroid `F`, holonomy coverings, the pair groupoid of a manifold
foliated by itself); Fo3.1 (foliation groupoids and the plaque restrictions `U ×_T U`), Fo3.3
(`Mon`, `Hol` and the morphisms between integrations); Fo4.1 (the chart-supported half-density
algebra and open subgroupoids), Fo4.2 (regular representations, `C*_r`, isometric inclusions),
Fo4.3 (Haar systems from densities and full algebras); Fo5.1 (Checks for the horizontal lines);
Fo6.1 (submersions with connected fibres, `Hol = M ×_B M` and the Morita equivalence with `C₀(B)`),
Fo6.2 (the Kronecker foliations, `C(T²) ⋊ ℝ ≅ K ⊗ A_θ`, the transversal groupoid `ℤ ⋉ ℝ/ℤ` and
rational slopes), Fo6.3 (suspension groupoids over regular coverings, germ-faithfulness, the Morita
equivalence with `C₀(P) ⋊_r Γ`), Fo6.4 (the suspension of the flat shift and its non-Hausdorff
holonomy groupoid).

### From TauCetiRoadmap.LieGroupoidsPoisson

§G0.2 (Lie groupoids with locally Hausdorff arrow manifolds and Hausdorff source fibres), §G0.3
(unit, pair, action and gauge groupoids), §G0.4 (product groupoids), §G2.1 (`A = u*(ker ds)`,
anchor `dt`, right-invariant fields), §G3.4 (restriction to submanifolds), §G6.2 (named only to
distinguish its tangent groupoid).

### From TauCetiRoadmap.PseudodifferentialOperators

P2.1–P2.2 (symbols, classical expansions, `exists_asymptoticSum`, principal symbols), P3.1
(oscillatory integrals, kernels and the Fourier convention), P4.1–P4.2 (composition, adjoints,
global classes and symbol recovery), P6.1 (ellipticity and parametrices), 9.2 in layer P8
(pullback by submersions, products under the wave front condition, proper pushforward of
densities).

### From TauCetiRoadmap.OperatorAlgebraDynamics

D2 (reduced crossed products and amenability of `ℝ`), D4.Harmonic (`C*(G) ≅ C₀(Ĝ)` for abelian
`G`, with no conjugation in the transform), D5 (Haar systems, full and reduced algebras,
disintegration, transformation groupoids), D6 (named only for the étale case of Lo4.3's
restriction sequences).

### From TauCetiRoadmap.CStarAlgebras

C1.3 (ideals and quotients), C1.7 (multiplier algebras), C5.1–C5.2 (spatial tensor products,
whose norm does not depend on the faithful representations, and `C₀(X) ⊗ A`).

### From TauCetiRoadmap.HilbertModules

H1–H2 (Hilbert modules, adjointable and compact operators), H5 (continuous fields of Hilbert
spaces).

### From TauCetiRoadmap.OperatorKTheory

K1.3 (`K₀` of nonunital algebras), K1.4 (comparison with algebraic `K₀`), K1.6 (commutative
algebras and vector bundles), K2.2–K2.3 (stability, Morita invariance, suspension and cone
sequences), K3.1 (the Bott map, periodicity and the class `β`), K3.2 (six-term sequences), K3.4
(external products, natural, graded commutative and compatible with Bott maps), K4.2 (the module
index), 7.4 (`K₀(A_θ)`), K7.7 (the Connes–Thom isomorphism).

### From TauCetiRoadmap.TopologicalKTheory

T3 (relative triples and compact supports), T4 (Bott periodicity), T5 (Koszul classes and Thom
isomorphisms).

### From TauCetiRoadmap.IndexTheory

Conventions (`z = v − ix`, wedge classes `w_E`); I2.1 (symbol classes), I2.3 (the analytic index),
I2.5 (excision), I2.6 (the closure of the order-zero algebra), I3.3 (the topological index),
I5.3–I5.5 (the Bott normalization and the Atiyah–Singer theorem).

### From TauCetiRoadmap.AlgebraicKTheory

A0.3 (`K₀` of rings), A0.4 (idempotents), A3.2 (the relative triple group), A3.3 (its boundary and
exact sequences), A3.4 (reduced groups of unitizations and the comparison of `Unitization ℤ` with
`Unitization ℂ`).

### From TauCetiRoadmap.ComplexKahlerGeometry

K5a (densities, bundle tests and distributions on manifolds).

## References

- P. Carrillo Rouse, *Compactly supported analytic indices for Lie groupoids*, J. K-Theory 4
  (2009); arXiv:0803.2060v1, to whose page numbers the locators above refer.
- A. Connes, *Noncommutative Geometry*, Academic Press, 1994; the author's version at
  <https://alainconnes.org/wp-content/uploads/book94bigpdf.pdf>, Chapter II, §5 (pp. 107–110), §8
  (p. 125) and §9 (pp. 134–140) of that file.
- A. Connes, G. Skandalis, *The longitudinal index theorem for foliations*, Publ. Res. Inst. Math.
  Sci. 20 (1984), no. 6, 1139–1183, doi:10.2977/prims/1195180375 (free access at J-STAGE).
- C. Debord, J.-M. Lescure, V. Nistor, *Groupoids and an index theorem for conical
  pseudo-manifolds*, J. reine angew. Math. 628 (2009), 1–35; arXiv:math/0609438v2, §6.1 and
  Theorem 6.2.
- C. Debord, G. Skandalis, *Lie groupoids, pseudodifferential calculus and index theory*, in
  Advances in Noncommutative Geometry, Springer, 2019, doi:10.1007/978-3-030-29597-4_4;
  arXiv:1907.05258v1, to whose page numbers the locators above refer.
- V. Nistor, A. Weinstein, P. Xu, *Pseudodifferential operators on differential groupoids*,
  Pacific J. Math. 189 (1999), 117–152; arXiv:funct-an/9702004, to whose page numbers the locators
  above refer.
