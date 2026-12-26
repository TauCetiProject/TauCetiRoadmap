# Roadmap: arithmetic tensor product formula

**Summary.** The programme this roadmap serves ends in three results, reached in the source collection's formal assemblies from named inputs, among them modular prices that later parts of its family are planned to state: every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions); the rank of such a curve equals the order of its L-function at s = 1 (RankAndOrderOfVanishing); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). This roadmap, which proves none of them, is the first of ten parts restating the formal library behind the tensor chapter of a machine-written manuscript on the Riemann hypothesis for elliptic curves over ℚ. It builds what needs neither flats nor arithmetic: the Gaussian width of finite point sets; prices of placed tensors at a tariff (an absolute value, an archimedean flag and a scale λ > 0) on any set of sites at any width function; scored prices of views; the volume per row of a matrix with rows at a far hub of the site space ℝ × ℝ²; and the Bose measure on ℝ³ with the taps and masks built on it.

Its headline theorems:
- If S is a nonempty finite set in a real inner product space and V a finite-dimensional subspace containing S, the first intrinsic volume W(S) of the hull of S is √(2π) times the Gaussian mean over V of max over s ∈ S of ⟨g, s⟩; for a unit e orthogonal to S, the first intrinsic volume of S ∪ {J·e} is J + W(S)/2 + o(1) as J → ∞.
- At a nonarchimedean tariff, one whose archimedean flag is off, with absolute value |·| and scale λ, a price read on dense layouts and divided by ln 2 is a local price for |·|^λ of ArithmeticTensorPrices, every local price arises so, and it determines the price.
- Let B_q have density β(‖x‖) − q⁴·β(q‖x‖) on ℝ³, with β(r) = cosh(r/2)/(8πr·sinh³(r/2)). For a > 0, or q ≥ 1 and a ≥ 0, ∫ (⟨u, x⟩ − a)⁺ dB_q = ‖u‖·ln Z_q(a/‖u‖), Z_q the partition function over all occupations n ≥ 0 when q = 0, and over those below q when q ≥ 1. For q ≥ 1, a Borel function positively homogeneous of degree one and bounded on the sphere has B_q-integral √(2π)·ln q times its Gaussian mean. An s-finite measure on ℝ³ with no mass at 0 whose hinge integrals equal those of B_0 is B_0.
- There is an absolute C such that for every nonarchimedean tariff (flag off), every price at it on the site space at the Gaussian width, finite nonempty R, r > 0, a, b ∈ ℝ² and s ∈ ℝ, the volume per row of the switch sending each row to a at score 0 or to b at score −s is within C·r·(‖a‖ + ‖b‖)·ln(2 + ln|R|) of ∫ (r·‖a − b‖·√(ln|R|)·z − s)⁺ dγ(z). Its proof rests on an explicit bound for the Bose density.

Statements about prices on the site space quantify over all of them; their construction is planned for later parts of the family.

SpectralPointsOfPlacedTensors supplies placed tensors and the first intrinsic volume; ArithmeticTensorPrices soft maxima, local prices and archimedean local prices; ArithmeticTensorPricesPartII convexity and translation invariance in the placement; StandardDistributions the chi, spherical and geometric laws behind the Gaussian width and the Bose integrals; MeanWidthAndCauchyFormulas the integrals of homogeneous functions against invariant measures.

Below, Layer 1 is the Gaussian width, Layer 2 tariffs and prices, Layers 3–4 scored prices and their rules, Layers 5–8 generators, volumes, comparison and fees, Layer 9 the Bose measure, Layers 10–11 features, taps, masks and hinge uniqueness, Layer 12 the density bound and Layer 13 the two-wire estimate.

## Conventions

- **Sources and status.**
  - OAI26RHE is the manuscript, and OAI26lib is its Lean library, read as text at commit 25d68c0. Library locators are paths under lean/OAI/NumberTheory, followed by declaration names. Manuscript locators are printed numbers and pages.
  - Every section carries a status:
    - *T1*: the route written in the section is complete from Mathlib, Tau Ceti, the cited roadmaps and earlier sections.
    - *T2*: the statement is exact, and the route names the library's main steps in order. The detailed proof is the library's, at the files named. A "Route detail" line says which proofs beneath the route were read.
  - The library is cited as text, not as a build. Its instances are read as closed terms of their classes:
    - the width, score, comparison, volume, fee and kernel instances take no arguments;
    - the feature, mask and two-wire instances take only the classes of earlier layers: the width, score, feature and kernel classes, and for the two-wire instance also the mask and volume classes.

    No statement here rests on those instances being free of sorry or of extra axioms: each T2 statement is this roadmap's target, with the library's route as a guide.
- **Units.**
  - Logarithms are natural, and prices are in nats. A price in nats is ln 2 times the same price in bits, the unit of ArithmeticTensorPrices, ArithmeticTensorPricesPartII and SpectralPointsOfPlacedTensors.
  - soft_w(x₁, …, x_m) = w·ln Σ_i e^(x_i/w) for w > 0, and max_i x_i for w = 0. Entries −∞ contribute nothing, and the empty family gives −∞. In Suggested.lean this is `soft`, which reads a negative w, a value no width takes, as 0.
  - This is the soft_w of ArithmeticTensorPrices §8.1 with e in place of 2. If x_i = ln 2·y_i, then soft_w(x) = ln 2 times the bit soft maximum of y at the same width w. Sections 2.4, 2.5 and 7.4 apply this conversion.
  - For w > 0 and a nonempty finite real family, soft_w is the Tau Ceti soft maximum `TauCeti.softMaximum` at inverse temperature 1/w. Moreover max_i x_i ≤ soft_w(x) ≤ max_i x_i + w·ln m, by `TauCeti.sup'_le_softMaximum` and `TauCeti.softMaximum_le_sup'_add_log_card_div`.
- **Spaces.**
  - E and F are finite-dimensional real inner product spaces, and K is a field.
  - γ_E is the standard Gaussian measure on E (Mathlib `ProbabilityTheory.stdGaussian`), and γ the standard Gaussian on ℝ (Mathlib `ProbabilityTheory.gaussianReal` with mean 0 and variance 1).
  - Site = ℝ × ℝ², with the Euclidean norm ‖(t, z)‖² = t² + ‖z‖². Here hub(J) = (J, 0) and cloud_r(a) = (0, r·a) for J, r ∈ ℝ and a ∈ ℝ².
  - Suggested.lean writes the site space as `Site`, Mathlib's `EuclideanSpace ℝ (Fin 3)` with coordinate 0 the hub axis, the plane as `Plane`, `EuclideanSpace ℝ (Fin 2)`, and the two maps as `hub` and `cloud`.
- **Values.**
  - ℝ ∪ {−∞} is Mathlib's `WithBot ℝ`. The real value x° of x reads −∞ as 0.
  - |X| is the number of elements of a finite set X.
  - Types live in the lowest universe.
- **Data, layouts and prices in Suggested.lean.**
  - The data of a finite set X on a set ι of sites is a family of equivalence relations on X indexed by ι (Mathlib `Setoid`, with its complete lattice: ⊥ is equality and ⊤ the full relation). Layouts (2.2) and views (3.1) are such families; `IsLayout` says that a family separates and glues.
  - A candidate price, `PriceFn`, assigns a value in `WithBot ℝ` to every type X of the lowest universe, every family of data on it and every T : X → K. The laws of a price, `IsPrice`, constrain it only at layouts of finite types, which are the only arguments the README's prices take.
- **Sites and widths.**
  - A set of sites is any set S. A width function on S is as in ArithmeticTensorPrices §8.4: W(u) ≥ 0 for nonempty finite u ⊆ S, and W({a}) = 0.
  - Prices are defined at every such pair (S, W) (Layer 2). Euclidean prices are the case S = E, W = w, the Gaussian width of Layer 1. Layers 5–13 work on Site at w.
- **Full tariffs.**
  - The routes use fullness (2.1) in one place only: the lower bound of the atom formula 4.1(b). For T ≠ 0 it needs a covector A ≠ 0 with |Σ_x A_x·T_x| = ‖A‖′·‖T‖_C, where ‖·‖′ is the dual norm. A unit covector at an entry of largest absolute value works when the flag is off. The conjugate of T under an isomorphism K ≅ ℂ works when the flag is on.
  - The library states every rule of Layers 4 and 6–8 under this hypothesis, and so does this roadmap.
- **Implications.**
  - The statements of Layers 5–8 other than 7.4, of 10.3(4) and the last clause of 10.4, and of 11.6, 11.7 and 13.1 quantify over all prices at a tariff on Site at w, or over all laws of such prices. This roadmap constructs no such price:
    - at the cold tariff they are to come from flats of dimension 3;
    - at other nonarchimedean tariffs they are to come from thermal families.

    Both constructions are planned for later parts of the family. So these statements are implications about a class whose non-emptiness is to be proved there.
  - Layer 4, 10.3(1)–(3) and the first two clauses of 10.4 are stated at every set of sites and width function, the joint-convexity and translation clauses of 4.4(h) under their norm hypothesis. 7.4, Layer 9, 11.5 and Layer 12 mention no price.
  - The Checks use prices that exist within this roadmap:
    - the entry size at the zero width function (2.3);
    - the cut prices at the cold tariff (2.3);
    - the ℓ² size at an archimedean tariff at the zero width function (2.5).
- **Junk values.** Where the library assigns a conventional value, the statement here carries the honest hypothesis, and the convention appears only as a remark:
  - the volume per row is Mathlib's `Filter.limUnder`, an arbitrary real when there is no limit; 7.1(a) proves that the limit exists for full generators with nonempty rows;
  - Z_q is a Mathlib `tsum`, 0 when the series diverges; 9.1 states where it converges;
  - the library replaces β_q by its positive part; 9.3(a) proves β_q ≥ 0;
  - a supremum in `WithBot ℝ` whose real members are unbounded is −∞; 4.1(a) proves that this does not happen for nonzero tensors.
- **Clause labels.**
  - Clause labels, (a), (b), … and (1), (2), …, run across the sections of a layer, and each is unique within its layer; Layers 10 and 11 label their definitions by letters and their statements by numbers. A clause is cited by its section and label, as 4.4(h). Layer k holds the k-th group of statements, under the labels by which the planned parts of the family cite them.
  - 1.2(c) and 11.5(7) are general statements that the routes need and no roadmap in the tree states. Their sections say where they belong (Scope and ownership).
  - 2.5 reads the archimedean local prices of ArithmeticTensorPrices §8.6, and 7.4(m) reads ArithmeticTensorPrices §8.7 in nats. 9.2(i) is the case on Site of MeanWidthAndCauchyFormulas §3.4, and 11.5(6) the case on Site with μ′ = B_0 of 11.5(7).
  - 4.6(m) states that the supremum defining a scored price is a limit.

## Layer 1: the Gaussian width

This layer defines the Gaussian width of finite subsets of a Euclidean space, identifies it with the first intrinsic volume of the hull, and computes it on the site space.

### 1.1 The Gaussian width

Define the Gaussian width `width` of finite subsets of E: for a nonempty finite S ⊆ E,

w(S) = √(2π)·∫ max_(x∈S) ⟨g, x⟩ dγ_E(g),

and w(∅) = 0. The integrand is integrable, since |max_(x∈S)⟨g, x⟩| ≤ ‖g‖·Σ_(x∈S)‖x‖.

The width w is √(2π) times the Gaussian width of LowRankRandomizedAndTensorApproximation §3.1, carried to E by a linear isometry ι from E onto Euclidean space of dimension n = dim E. Indeed ⟨g, x⟩ = ⟨ι(g), ι(x)⟩, and ι carries γ_E to the standard Gaussian of the target (Mathlib `ProbabilityTheory.stdGaussian_map`), so the value does not depend on ι. It is no second notion of width: Suggested.lean writes it out as `width` only because a roadmap file cannot import another roadmap's.

*Needs:* LowRankRandomizedAndTensorApproximation §3.1; Mathlib `ProbabilityTheory.stdGaussian`, `ProbabilityTheory.stdGaussian_map`, `EuclideanSpace`.

Locators: OAI26RHE Definition 3.4 (p. 114) gives the same formula; OAI26lib HeckeWeil/T/Defs.lean, width.

*Status:* definition.

**Checks.**

- *Normalisation.* For S = {0, e} with ‖e‖ = 1, ∫ max(0, ⟨g, e⟩) dγ_E = 1/√(2π) ≈ 0.398942. So w(S) = 1 = ‖e‖, while the unscaled Gaussian width of S is 0.398942. The factor √(2π) is what makes w equal the first intrinsic volume (1.3).
- *Degenerate.* w({x}) = √(2π)·∫ ⟨g, x⟩ dγ_E = 0, and w(∅) = 0, which is also the value of the unscaled Gaussian width at the empty set (a supremum over the empty set is 0 in ℝ).

### 1.2 The Gaussian formula of the first intrinsic volume

Let H be a real inner product space, S ⊆ H a nonempty finite set, and W(S) its first intrinsic volume, defined as in SpectralPointsOfPlacedTensors §8.1: the Tau Ceti intrinsic volume `TauCeti.intrinsicVolume` of index 1 of the convex hull of S, read in the span of S. Suggested.lean restates that definition as `firstIntrinsicVolume`.

(c) The following hold.
- For every finite-dimensional subspace V ⊇ S, W(S) = √(2π)·∫ max_(s∈S) ⟨g, s⟩ dγ_V(g). If V = 0, then S = {0} and both sides are 0.
- For every unit vector e orthogonal to the span of S, W(S ∪ {J·e}) − J → W(S)/2 as J → ∞.

In Suggested.lean these are `firstIntrinsicVolume_eq_sqrt_two_pi_mul_integral_sup'` and `tendsto_firstIntrinsicVolume_insert_smul_sub`.

Route.
1. Let d = dim V ≥ 1. SpectralPointsOfPlacedTensors §8.1 gives W(S) = c_d·∫ h_S dσ_V. Here h_S(u) = max_(s∈S)⟨s, u⟩, σ_V is the uniform probability on the unit sphere of V, and c_d = d·κ_d/κ_(d−1), where κ_d = π^(d/2)/Γ(d/2 + 1) is the volume of the unit ball of dimension d.
2. Let g have law γ_V. Then g/‖g‖ has law σ_V and is independent of ‖g‖ (StandardDistributions §12.1; Tau Ceti `TauCeti.Probability.stdGaussian_map_sphereDirection_prod_norm`). Since h_S(g) = ‖g‖·h_S(g/‖g‖) for g ≠ 0 and γ_V({0}) = 0, this gives ∫ h_S dγ_V = E‖g‖·∫ h_S dσ_V.
3. E‖g‖ is the mean √2·Γ((d + 1)/2)/Γ(d/2) of the chi law with d degrees of freedom (StandardDistributions §10.4; Tau Ceti `TauCeti.Probability.stdGaussian_map_norm`, `TauCeti.Probability.integral_id_chiMeasure`). Then d·κ_d/κ_(d−1) = 2√π·Γ((d + 1)/2)/Γ(d/2) = √(2π)·E‖g‖, which proves the first statement.
4. For the second statement, take V = span(S) + ℝe, and let J > 0.
   - Write g = g_e·e + g′. Here g_e = ⟨g, e⟩ is standard normal and independent of g′, the projection of g to span(S). Put Y = max_(s∈S)⟨g′, s⟩, so that ⟨g, s⟩ = ⟨g′, s⟩ on S.
   - Then max(J·g_e, Y) = J·g_e + (Y − J·g_e)⁺, and J·g_e has mean 0.
   - The difference (Y − J·g_e)⁺ − J·(−g_e)⁺ is bounded by |Y|. As J → ∞ it tends to Y on {g_e < 0} and to 0 on {g_e > 0}.
   - By dominated convergence (Mathlib `MeasureTheory.tendsto_integral_filter_of_dominated_convergence`) and independence, ∫ max(J·g_e, Y) dγ_V − J·∫ (−g_e)⁺ dγ → E[Y]/2. Moreover √(2π)·∫ (−g_e)⁺ dγ = 1.
   - By the first statement, applied on V to S ∪ {J·e} and to S, W(S ∪ {J·e}) − J → √(2π)·E[Y]/2 = W(S)/2. When S = {0}, Y = 0 and W(S) = 0.

SpectralPointsOfPlacedTensors §8.1 does not use the Gaussian formula. This clause belongs with SpectralPointsOfPlacedTensors Layer 8, after §8.3, and is stated here in that layer's generality: every nonempty finite set in every real inner product space.

*Needs:* SpectralPointsOfPlacedTensors §8.1; StandardDistributions §§10.4 and 12.1; Tau Ceti `TauCeti.Probability.stdGaussian_map_sphereDirection_prod_norm`, `TauCeti.Probability.stdGaussian_map_norm`, `TauCeti.Probability.integral_id_chiMeasure`, `TauCeti.Probability.uniformSphereMeasure`, `TauCeti.intrinsicVolume`; Mathlib `ProbabilityTheory.stdGaussian`, `MeasureTheory.tendsto_integral_filter_of_dominated_convergence`.

Locators: OAI26RHE Definition 3.4 (p. 114); OAI26lib Transcendence/TensorRate/Width.lean and HeckeWeil/T/Width/Hub.lean (the far-point limit on Site).

*Status:* T1.

**Checks.**

- *The constant.* The chi means in dimensions 1, 2 and 3 are √(2/π) ≈ 0.797885, √(π/2) ≈ 1.253314 and 2√(2/π) ≈ 1.595769. Multiplied by √(2π) ≈ 2.506628 they give c₁ = 2, c₂ = π ≈ 3.141593 and c₃ = 4. This agrees with d·κ_d/κ_(d−1) = 1·2/1, 2·π/2, 3·(4π/3)/π.
- *Normalisation against the mean width.* For S = {0, e} in dimension 3, ∫ h_S dσ = E[u₁⁺] = 1/4, since u₁ is uniform on [−1, 1]. So c₃/4 = 1 = W(S). The mean-width normalisation 2·∫ h_S dσ would give 1/2.
- *Far point.* For S = {(0, 0), (1, 0)} ⊆ ℝ² and e = (0, 1), the hull of S ∪ {J·e} is a right triangle with legs 1 and J. Its first intrinsic volume is half its perimeter, (1 + J + √(1 + J²))/2. This is 10.524938 at J = 10, and W − J → 1/2 = W(S)/2.

### 1.3 Laws of the Gaussian width

(a) For every nonempty finite S ⊆ E, w(S) = W(S). Hence:
- w ≥ 0, and w is monotone;
- w({x}) = 0, w({x, y}) = ‖x − y‖ and w({x, y, z}) = (‖x − y‖ + ‖y − z‖ + ‖z − x‖)/2;
- w(r·S) = |r|·w(S) for r ∈ ℝ;
- w(f(S)) = w(S) for every isometry f : E → F;
- w(S) ≤ Σ_(x∈S)‖x‖.

In particular w is a width function on E.

Route.
- If dim E ≥ 1, the first statement of 1.2(c) with V = E gives w = W. If E = 0, then S = {0} and both sides are 0.
- The listed laws are those of SpectralPointsOfPlacedTensors §8.1:
  - An isometry between real inner product spaces is affine (Mathlib `Isometry.affineIsometryOfStrictConvexSpace`), hence an affine isometric embedding.
  - For r < 0, W(r·S) = |r|·W(−S), and W(−S) = W(S) because x ↦ −x is a linear isometry.
- For the last bound, max_(x∈S)⟨g, x⟩ ≤ Σ_(x∈S)⟨g, x⟩⁺, and √(2π)·∫ ⟨g, x⟩⁺ dγ_E = ‖x‖.

*Needs:* §§1.1 and 1.2; SpectralPointsOfPlacedTensors §8.1; Mathlib `Isometry.affineIsometryOfStrictConvexSpace`.

Locators: OAI26lib HeckeWeil/T/WidthAPI.lean, the class WidthRules (width_nonneg, width_mono, width_singleton, width_pair, width_smul, width_isometry, width_le_sum) and the field width_triangle of the class WidthAPI.

*Status:* T1.

**Checks.**

- For the triangle (0, 0), (3, 0), (0, 4), w = (3 + 4 + 5)/2 = 6, and the sum bound gives 7.
- w({x, −x}) = 2‖x‖, which is the sum bound with equality.

### 1.4 The Gaussian width on the site space

(b) On Site:
- w(cloud_r(S)) = |r|·w(S) for every finite S ⊆ ℝ²;
- for nonempty finite S ⊆ ℝ², w({hub(J)} ∪ cloud_r(S)) − J → |r|·w(S)/2 as J → ∞;
- if R ≥ 0 and ‖x‖ ≤ R on a finite S ⊆ Site, then w(S) ≤ 10R, and w(S ∪ {y}) ≤ ‖y‖ + 10R for every y ∈ Site;
- more sharply, under the same hypotheses, w(S) ≤ 4R and w(S ∪ {y}) ≤ ‖y‖ + 4R for every y ∈ Site.

Route.
- cloud_r is r times the linear isometric embedding a ↦ (0, a), so the first clause follows from 1.3.
- The far hub is the second statement of 1.2(c), with e = (1, 0), which is orthogonal to cloud_r(S) ⊆ {0} × ℝ². Then use the first clause.
- For the bounds:
  - max_(x∈S)⟨g, x⟩ ≤ R·‖g‖, and √(2π)·∫ ‖g‖ dγ_Site = √(2π)·2√(2/π) = 4 (StandardDistributions §10.4).
  - max(⟨g, y⟩, max_(x∈S)⟨g, x⟩) ≤ ⟨g, y⟩⁺ + R·‖g‖, and √(2π)·∫ ⟨g, y⟩⁺ dγ_Site = ‖y‖.
  - The bounds with 10 follow from those with 4, since 4R ≤ 10R for R ≥ 0. For S = ∅ they read w(∅) = 0 ≤ 10R and w({y}) = 0 ≤ ‖y‖ + 10R.

The library states the bounds with 10 (width_ball, width_insert_ball). The constants of later layers are the library's, derived from 10.

*Needs:* §§1.2 and 1.3; StandardDistributions §10.4.

Locators: OAI26lib HeckeWeil/T/WidthAPI.lean, WidthAPI (width_cloud, width_hub, width_ball, width_insert_ball). The instance is in HeckeWeil/T/Width/Hub.lean, built from Transcendence/TensorRate/Width.lean through HeckeWeil/T/Width/Basic.lean.

*Status:* T1.

**Checks.**

- *Far hub.* For S = {(0, 0), (1, 0)} and r = 1, {hub(J)} ∪ cloud_1(S) is a right triangle with legs J and 1. So w = (1 + J + √(J² + 1))/2 = J + 1/2 + o(1), and 1/2 = |r|·w(S)/2.
- *The constant 4 is optimal.* For finite S filling out the sphere of radius R, w(S) tends to the first intrinsic volume of the ball, c₃·R·∫ 1 dσ = 4R.

### Examples

Two points and a triangle (1.3); the far-hub triangle (1.2, 1.4); the ball bound 4R (1.4).

### Dependencies

1.1 needs LowRankRandomizedAndTensorApproximation §3.1. 1.2 needs SpectralPointsOfPlacedTensors §8.1 and StandardDistributions §§10.4 and 12.1. 1.3 needs 1.1, 1.2 and SpectralPointsOfPlacedTensors §8.1. 1.4 needs 1.2, 1.3 and StandardDistributions §10.4.

## Layer 2: tariffs and prices

This layer defines tariffs, layouts and prices at a tariff on any set of sites at any width function. It then identifies the nonarchimedean prices with the local prices of the tree, and the archimedean prices with archimedean local prices.

### 2.1 Tariffs

(a) A tariff C on K consists of:
- an absolute value |·| on K (Mathlib `AbsoluteValue`);
- a flag "archimedean";
- a scale λ > 0.

When the flag is off, |·| must be nonarchimedean (Mathlib `IsNonarchimedean`). Attached to C:
- c_C = λ/2 if the flag is on, and 0 otherwise;
- charge(r) = λ·ln r for r > 0, and charge(0) = −∞;
- for a finite X and x ∈ K^X, ‖x‖_C = (Σ_i |x_i|²)^(1/2) if the flag is on, and max_i |x_i| otherwise, and 0 when X is empty;
- ‖A‖_op = sup_(x≠0) ‖Ax‖_C/‖x‖_C, and 0 when X is empty.

C is *nonarchimedean* if its flag is off. C is *full* if it is nonarchimedean, or if some ring isomorphism K ≅ ℂ (Mathlib `RingEquiv`) carries |·| to the modulus. The *cold tariff* has the trivial absolute value, the flag off and λ = 1.

In Suggested.lean a tariff is `Tariff`, and c_C, charge, ‖·‖_C and ‖·‖_op are `Tariff.corr`, `Tariff.charge`, `Tariff.vecNorm` and `Tariff.opNorm`. There ‖·‖_op is the supremum of ‖Ax‖_C/‖x‖_C over all x, the term at x = 0 being 0, which is the same value.

*Needs:* Mathlib `AbsoluteValue`, `IsNonarchimedean`, `RingEquiv`, `Matrix.mulVec`.

Locators: OAI26RHE Section 3.10 (pp. 301–302) gives these rules for the trivial valuation; OAI26lib HeckeWeil/T/Defs.lean (Tariff, Tariff.cold, Tariff.c, Tariff.charge, Tariff.F, Tariff.op), HeckeWeil/T/Generator.lean (Tariff.Full).

*Status:* definition.

**Checks.**

- *c_C = λ/2 is forced when the flag is on.* Take K = ℂ with the modulus, one site a, the layout atom_a({1, 2}) of 2.2 and T = e₁ + e₂.
  - The members e₁, e₂ form a block family on {a}, since the data at a tell 1 and 2 apart. Permutation matrices have operator norm 1, so law (4) of 2.3, applied both ways, gives P(e₁) = P(e₂) = p.
  - Law (5) gives P(T) = soft_(c_C)(p, p) = p + c_C·ln 2.
  - The unitary (1/√2)·[[1, 1], [1, −1]] has operator norm 1 for ℓ², as does its inverse, and maps e₁ to T/√2. So laws (4) and (3) give P(T) = p + λ·ln √2 ≈ p + 0.346574·λ.
  - Hence c_C = λ/2. With c_C = 0 the laws would contradict each other, and no price would exist.
- *The cold tariff.* For the trivial absolute value, every entry of Ax has absolute value 0 or 1. So ‖A‖_op = 1 for every A ≠ 0, and local matrices never raise a price at the cold tariff.

### 2.2 Layouts and local matrices

(b) A *layout* L of a finite set X on a set S of sites consists of an equivalence relation ~_a on X for each a ∈ S, the data at a. It must satisfy two conditions:
- it separates: x ~_a y for every a implies x = y;
- it glues: if X is nonempty, then for every family (x_a)_(a∈S) of elements of X some x ∈ X has x ~_a x_a at every a ∈ S.

X = ∅ is allowed: every relation on ∅ is the full relation, and gluing asks nothing, also when S = ∅. The *support* is the set of sites where ~_a is not the full relation. For nonempty X, the two conditions say exactly that the map from X to the product of its classes over the support is a bijection; so the support has at most log₂|X| sites. For X = ∅ the support is empty, and the empty product has one element while X has none: the empty layout is not a product of classes.
- *Products.* L × M on X × Y has (x, y) ~_a (x′, y′) iff x ~_a x′ and y ~_a y′.
- *Atoms.* atom_a(X) has equality at a and the full relation elsewhere.
- *Dense layouts.* The dense layout of a family of finite sets (Y_a)_(a∈u) is the product Π_a Y_a, each coordinate seen at its site.
- *Local matrices.* A local matrix from L (on X) to M (on Y) is c·⊗_(a∈u) A_a. Here c ∈ K is a scalar, u is a finite set containing both supports, and A_a is a matrix from the classes of X at a to those of Y at a.

In Suggested.lean the data at the sites form a family of setoids. A layout is a family satisfying `IsLayout`; products and atoms are `prodData` and `atomData`; a local matrix is a matrix satisfying `IsLocalMatrix`, whose factor at a site reads only the data there; and the dense layout of a placed tensor in coordinates is `coordData`.

*Dictionary with placed tensors.* A pair (L, T) with X nonempty and T : X → K is a placed tensor of SpectralPointsOfPlacedTensors §1.3. It has one leg at each point a of the support, indexed by the classes at a, and it carries T through the gluing bijection. For X = ∅ the only T is the zero function, and (L, T) corresponds to the zero placed tensor with no legs. Under this dictionary:
- products of layouts are tensor products;
- atom_a(X) puts every leg at a;
- local matrices are the scalar multiples of the restrictions ⊗_s A_s of ArithmeticTensorPrices, without the integrality condition.

Conversely, a placed tensor whose legs are grouped at their sites is a layout of the product of the grouped index sets. This roadmap builds no second tensor formalism. Statements about prices of layouts and statements about prices of placed tensors translate into each other through this dictionary.

*Needs:* SpectralPointsOfPlacedTensors §1.3; Mathlib `Setoid`, `Setoid.ker`, `Setoid.comap`, `Matrix`; Tau Ceti `TauCeti.CoordTensor`.

Locators: OAI26lib Transcendence/Tensor/Layout.lean (Layout, atom, prod, Pure).

*Status:* definition.

**Checks.**

- *Gluing is part of the definition.* On X = {00, 01, 10}, let a see the first letter and b the second. The data separate X, but the choice (1, 1) is not realised. So this is a view (3.1) and not a layout. Adding 11 gives the dense layout {0, 1}², the placed tensor with one binary leg at a and one at b.
- atom_a(X) has support {a} when |X| ≥ 2, and empty support when |X| ≤ 1.
- *The empty layout.* X = ∅ on S = ∅ is a layout: separation holds vacuously and gluing asks nothing. The product of its classes over the empty support has one element and X has none, so the bijection is claimed for nonempty X only. Its only tensor is 0, of price −∞ by law (1) of 2.3, as for the zero placed tensor with no legs. Gluing asked of every choice of classes, without the condition X ≠ ∅, would demand a point of ∅ for the empty choice and exclude this layout.
- *Gluing bounds the support.* On X = {0, 1} with S = ℕ and equality at every site, the data separate, but the family with x_a = 0 for even a and x_a = 1 for odd a is glued by no x. So this is not a layout; its support ℕ would be infinite, while a layout of X has at most log₂ 2 = 1 site in its support.

### 2.3 Prices at a tariff

(c) Let C be a tariff on K, S a set of sites and W a width function on S. A *price at C on S at W* assigns a value P(L, T) ∈ ℝ ∪ {−∞} to every layout L of a finite set X on S and every T : X → K, with these laws:
1. P(L, T) = −∞ exactly when T = 0.
2. P(L × M, T ⊗ U) = P(L, T) + P(M, U).
3. P(L, aT) = charge|a| + P(L, T) for a ∈ K.
4. P(M, AT) ≤ P(L, T) + charge‖A‖_op for every local matrix A from L to M.
5. Let u ⊆ S be nonempty and finite and contain the support of L. Let T₁, …, T_m : X → K form a *block family* on u: at every a ∈ u, no two different members are nonzero at elements with the same data at a. Then P(L, Σ_i T_i) = soft_(W(u)+c_C)(P(L, T₁), …, P(L, T_m)).
6. P(atom_b(X′) × L, T) ≤ P(atom_a(X′) × L, T) + W({a, b})·ln|X′| for a, b ∈ S.

*Euclidean prices* are the case S = E, W = w, by 1.3. An *exact price* on E over K is a Euclidean price at the cold tariff that is positively homogeneous and translation invariant:
- P(L dilated by r, T) = r·P(L, T) for r > 0;
- P(L translated by e, T) = P(L, T) for e ∈ E.

The dilated layout has at r·a the data that L has at a, and likewise for translates. Prices at C on S at W carry the topology of pointwise convergence of the real values P°(L, T), and its Borel σ-algebra.

In Suggested.lean a candidate price is a `PriceFn`, block families are `IsBlockFamily`, and the six laws, with the two conditions on W, form `IsPrice`. Law (5) there takes u to contain the support, as here; law (6) moves the leg X′ by replacing the atom at a with the atom at b in a product.

*Needs:* §§1.3, 2.1 and 2.2; ArithmeticTensorPrices §§8.1 and 8.4.

Locators: OAI26RHE Section 3.10 (pp. 301–302); OAI26lib HeckeWeil/T/Defs.lean (IsLocal, Price, ExactPrice, the topology of prices), ExtendedRiemannHypothesis/Price/Defs.lean (soft, IsBlock).

*Status:* definition.

**Checks.**

- *The entry size.* For every nonarchimedean C and every S, P(L, T) = λ·ln max_x |T_x| is a price at C on S at the zero width function.
  - Laws (1)–(3) hold because max|·| is multiplicative under ⊗. Law (4) is ‖AT‖_C ≤ ‖A‖_op·‖T‖_C.
  - In law (5), the members of a block family have disjoint supports: an element where two members are nonzero would have the same data as itself at a point of u. So the entries of the sum are entries of single members, and soft_0 is the maximum.
  - In law (6), both sides carry the same entries.

  It is a price at no width function with W(u) > 0 for some u of two sites. For q ≥ 2 the diagonal Σ_(j<q) ⊗_(a∈u) e_j has entry size 0, while law (5) asks for W(u)·ln q > 0 (ArithmeticTensorPrices §8.4, Checks).
- *Cut prices.* For A ⊆ S and g ≥ 0, ln 2 times the cut price of ArithmeticTensorPrices §8.4 is g·ln of the flattening rank across A. By 2.4 it is a price at the cold tariff on S at the cut width W_A. On S = {a, b} with A = {a}, the wire on q letters (the identity matrix with its row leg at a and its column leg at b) has value g·ln q = W_A({a, b})·ln q. This is the case of equality in law (6).
- *Neither is a Euclidean price on E ≠ 0.* At the Gaussian width, the wire on q ≥ 2 letters between two distinct points a, b must have value ‖a − b‖·ln q > 0. The entry size gives 0, and so does a cut price when a and b lie on the same side of A.

### 2.4 Prices at nonarchimedean tariffs

(d) Let C be nonarchimedean, with absolute value |·| and scale λ. Then v = |·|^λ is a nonarchimedean absolute value with the same valuation ring O, and the following hold. Placed tensors in coordinates are read on their dense layouts, as in 2.2.
- If P is a price at C on S at W, then F = P/ln 2, read on dense layouts, is a local price for v on the set of sites S at W (ArithmeticTensorPrices §8.4).
- Every local price for v on S at W arises so from a price at C on S at W.
- Two prices at C on S at W that agree on dense layouts agree on every layout.
- Law (6) follows from the other five laws (ArithmeticTensorPrices §9.2(c)).
- On ℝ², the exact prices divided by ln 2 are exactly the geometric prices over K (ArithmeticTensorPrices §8.5). Their translation invariance is ArithmeticTensorPricesPartII §1.2(a).

Suggested.lean reads a candidate price on dense layouts in bits as `toBits`, restates the local prices of ArithmeticTensorPrices §§8.1–8.4 as `IsNonzero`, `pad`, `softMaxBits`, `IsIntegralRestriction`, `IsCoordBlockFamily`, `IsFlexiblePrice` and `IsLocalPrice`, and states the first three clauses as `isPrice_iff_isLocalPrice`.

Route.
- *Dense layouts suffice.* Let L be a layout of a nonempty finite X with support u.
  - Choosing a numbering of the classes at each a ∈ u, the gluing bijection carries X onto the index set of a placed tensor on u, and L onto its dense layout.
  - The permutation matrix of this bijection and its inverse are local matrices: the factor at a compares the classes at a. Both have operator norm 1, so law (4), applied both ways, gives P(L, T) = P(dense layout, T read through the bijection).
  - For X = ∅ law (1) gives −∞. This proves the third clause, and reduces the other clauses to dense layouts.
- (⇒)
  - A bijection of index sets that preserves the data at every site changes no price, by the first step. This identifies the product of two dense layouts with the dense layout of the Kronecker product, and the dense layout of a padded tensor with that of the tensor; so invariance under padding holds.
  - Laws (1)–(3) are the first three laws of ArithmeticTensorPrices §8.3 for |·|^λ, since λ·log₂|c| = log₂|c|^λ.
  - An O-restriction is a local matrix with entries in O. By the ultrametric inequality its operator norm is at most 1, so law (4) gives the monotonicity law.
  - Law (5) at c_C = 0 is the exact direct-sum law of ArithmeticTensorPrices §8.4, because e^(P_i/W(u)) = 2^(F_i/W(u)).
- (⇐) Given a local price F, put P(L, T) = ln 2·F of the placed tensor of (L, T) under a numbering of the classes as above, and P = −∞ when X = ∅. Monotonicity under permutations of indices, which are O-restrictions with inverse O-restrictions, makes this independent of the numbering.
  - ArithmeticTensorPrices §8.3 gives laws (1)–(3).
  - For law (4) with A ≠ 0, write A = μ·⊗_a B_a, dividing each factor by one of its entries of largest absolute value. Then each B_a has entries in O and an entry of absolute value 1.
  - So ‖A‖_op = |μ| for the maximum norm: "≤" holds by the ultrametric inequality, and "≥" by testing on the basis vector of the column of a unit entry.
  - Law (3) and monotonicity under the O-restriction ⊗_a B_a then give law (4).
  - Law (5) is the law of ArithmeticTensorPrices §8.4 read back. Law (6) is ArithmeticTensorPrices §9.2(c) for the grouped leg of dimension |X′|; it uses only laws (1)–(5), which proves the fourth clause.
- On ℝ², w = V₁ (1.3), and the cold tariff has the trivial absolute value and λ = 1.
  - An exact price divided by ln 2 is therefore a local price at V₁ that is positively homogeneous, that is, a geometric price.
  - Conversely, ArithmeticTensorPricesPartII §1.2(a) applies to a geometric price, because V₁({a, b}) = ‖a − b‖. So a geometric price is translation invariant, and ln 2 times it is exact.

*Needs:* §§1.3 and 2.3; ArithmeticTensorPrices §§8.3–8.5 and 9.2; ArithmeticTensorPricesPartII §1.2; SpectralPointsOfPlacedTensors §1.3.

Locators: OAI26lib HeckeWeil/T/Defs.lean (IsLocal, Price), ExtendedRiemannHypothesis/Price/Defs.lean. The comparison with ArithmeticTensorPrices is written here.

*Status:* T1.

**Checks.**

- The entry size of 2.3, divided by ln 2, is λ·log₂ max|T_x| = log₂ max|T_x|^λ. This is the entry size of ArithmeticTensorPrices §8.3 for |·|^λ, a local price at width 0 there.
- *Normalising a local matrix.* For |·|₃ and A = 3·diag(1, 3), the factor diag(1, 3) has entries in O and an entry of absolute value 1. So ‖A‖_op = |3|₃ = 1/3, the largest absolute value of an entry of A.
- *The ultrametric inequality is used.* For the usual absolute value on ℚ, the covector (1, 1) has entries of absolute value 1 but max-norm operator norm 2. So the normalisation step fails for archimedean absolute values.
- *The flag, not the absolute value, decides.* Take K = 𝔽₂ with its trivial absolute value, which is nonarchimedean, the flag on, λ = 1 and the zero width function. Then P(T) = ln‖T‖_C = ln √(number of nonzero entries of T) is a price at this tariff: laws (1)–(3) hold because supports multiply under ⊗ and the only scalars are 0 and 1; law (4) is ‖AT‖_C ≤ ‖A‖_op·‖T‖_C; the members of a block family have disjoint supports, so the number of nonzero entries of their sum is the sum of theirs, which is law (5) at width 0 + c_C = 1/2; and moving a leg changes no entry, which is law (6). At one site a with the layout atom_a({1, 2}), P(e₁) = P(e₂) = 0 and P(e₁ + e₂) = ½·ln 2, so P/ln 2 is ½ at e₁ + e₂. A local price for the trivial absolute value at width 0 gives max(0, 0) = 0 there (ArithmeticTensorPrices §8.4). So (d) needs the flag off, not only a nonarchimedean |·|.

### 2.5 Archimedean local prices

Let |·| be an absolute value on K, possibly archimedean, λ > 0 a scale and W a width function on a set S of sites. *Archimedean local prices* at (|·|, λ, W) are those of ArithmeticTensorPrices §8.6: functions F of placed tensors over K with sites in S, valued in ℝ ∪ {−∞}, that are −∞ exactly at 0 and additive under ⊗, move by λ·log₂|c| under scaling by c, are raised by at most λ·log₂‖c·⊗_(s∈u) A_s‖ by a local operator c·⊗_(s∈u) A_s (‖·‖ the operator norm for the norms (Σ_x |T_x|²)^(1/2), log₂ 0 = −∞), take the bit soft maximum at width W(u) + λ/2 on block families on a nonempty finite u, and are raised by at most W({a, b})·log₂ q when a leg of dimension q moves from a to b.

F is read on grouped tensors (SpectralPointsOfPlacedTensors §§1.1 and 1.3): a placed tensor is read as the tensor on a finite set u of sites containing its placement that has, at each s ∈ u, the legs placed at s grouped into one leg, and dimension 1 where no leg is placed. Its value does not depend on u, that is, F does not change when a tensor is padded to a larger finite set. Moving a leg compares two groupings of one tensor whose legs are indexed by u and one extra leg of dimension q, for a, b ∈ u: the last law says that F of the grouping that puts the extra leg at b is at most F of the grouping that puts it at a, plus W({a, b})·log₂ q, the legs indexed by u staying at their sites.

In Suggested.lean the grouping along a map of leg sets is `groupAlong`, the operator norm for the norms (Σ_x |T_x|²)^(1/2) is `l2OpNorm`, and `IsArchLocalPrice` restates the archimedean local prices of ArithmeticTensorPrices §8.6. `groupAlong` numbers the index tuples of a fibre by Mathlib's `Fintype.equivFin`. Another numbering changes a grouped tensor by a permutation of the indices at each site, which no archimedean local price sees: a permutation matrix and its inverse have operator norm 1, or the tensor has no entries.

(e) Let the flag of C be on, with absolute value |·| and scale λ. Placed tensors in coordinates are read on their dense layouts, as in 2.2. Then:
- if P is a price at C on S at W, then F = P/ln 2, read on dense layouts, is an archimedean local price at (|·|, λ, W);
- every archimedean local price at (|·|, λ, W) arises so from a price at C on S at W;
- two prices at C on S at W that agree on dense layouts agree on every layout.

In Suggested.lean this is `isPrice_iff_isArchLocalPrice`.

Route. Unwind the definitions through the dictionary of 2.2:
- e^(P_i/v) = 2^(F_i/v) for F = P/ln 2 at v = W(u) + λ/2;
- λ·ln r = ln 2·λ·log₂ r;
- with the flag on, ‖A‖_op of 2.1 is the operator norm for (Σ_x |T_x|²)^(1/2), and a local matrix between dense layouts on u is c·⊗_(s∈u) A_s, its factors at sites outside u being constants absorbed into c.

The three clauses then follow as in the route of 2.4, with permutation matrices in place of O-restrictions:
- *Dense layouts suffice.* The gluing bijection of a layout L of a nonempty X onto the dense layout of its classes, and its inverse, are local permutation matrices of operator norm 1, so law (4), applied both ways, equates the two prices. For X = ∅ law (1) gives −∞. This proves the third clause.
- *(⇒)* Data-preserving bijections of index sets change no price, by the same step. They identify the product of two dense layouts with the dense layout of the Kronecker product, a padded tensor with the tensor, and atom_b(X′) × L, for L the dense layout of a tensor on u ∋ a, b, with the grouping that puts the leg X′ at b. So laws (2), (6) and invariance under padding give the corresponding properties of F, with q = |X′|.
- *(⇐)* Given F, put P(L, T) = ln 2·F of the placed tensor of (L, T), its classes at each site numbered, and P = −∞ when X = ∅. A permutation of the indices at one site changes no value of F, so P does not depend on the numbering, and the laws of F give laws (1)–(6).

ArithmeticTensorPrices §8.3 requires a nonarchimedean absolute value; ArithmeticTensorPrices §8.6 defines archimedean local prices for every absolute value on every field, every scale and every width function on every set of sites. The dictionary (e) is this roadmap's own.

*Needs:* §§2.2 and 2.3; ArithmeticTensorPrices §§8.1, 8.4 and 8.6; SpectralPointsOfPlacedTensors §§1.1 and 1.3; Tau Ceti `TauCeti.CoordTensor`, `Matrix.kroneckerPi`; Mathlib `Fintype.equivFin`.

Locators: OAI26lib HeckeWeil/T/Defs.lean (Tariff.F, Tariff.op, and Price with the flag on). OAI26RHE Section 3.10 works at the trivial valuation; the remark after its Definition 3.151 (p. 304) gives, for the archimedean functional of scale λ, a wire of dimension d from the origin to (J, 0) the value (J + λ/2)·ln d, which is the correction c_C = λ/2 of 2.1.

*Status:* T1.

**Checks.**

- *The ℓ² size.* F(T) = λ·log₂‖T‖₂ is an archimedean local price at (|·|, λ, 0) for every absolute value |·|.
  - ‖T ⊗ U‖₂ = ‖T‖₂·‖U‖₂, and ‖AT‖₂ ≤ ‖A‖·‖T‖₂.
  - Members of a block family have disjoint supports, so ‖Σ T_i‖₂² = Σ ‖T_i‖₂². This is exactly the bit soft maximum at width λ/2.
  - Moving a leg changes nothing.

  So λ·ln‖T‖₂ is a price at every full tariff with the flag on, at the zero width function. For example, take T = (3, 4) at one site as the block family (3, 0), (0, 4). Then soft_(λ/2)(λ·ln 3, λ·ln 4) = (λ/2)·ln(9 + 16) = λ·ln 5 = λ·ln‖T‖₂. At width 0 instead of λ/2 the law would give λ·ln 4.
- With λ/2 replaced by 0, the laws contradict each other (2.1, Checks).

### Examples

The entry size and the cut prices (2.3, 2.4); the ℓ² size (2.5); the forced value c_C = λ/2 (2.1).

### Dependencies

2.1 needs only the libraries. 2.2 needs SpectralPointsOfPlacedTensors §1.3. 2.3 needs 1.3, 2.1, 2.2 and ArithmeticTensorPrices §§8.1 and 8.4. 2.4 needs 1.3, 2.3, ArithmeticTensorPrices §§8.3–8.5 and 9.2, ArithmeticTensorPricesPartII §1.2 and SpectralPointsOfPlacedTensors §1.3. 2.5 needs 2.2, 2.3, ArithmeticTensorPrices §§8.1, 8.4 and 8.6, and SpectralPointsOfPlacedTensors §§1.1 and 1.3.

## Layer 3: views, scores and scored prices

These are the definitions behind scored prices. Throughout, P is a price at a tariff C on a set S of sites at a width function W.

### 3.1 Views

(a) A *view* V of a set X (finite or not) on a set S of points consists of an equivalence relation ~_a on X for each a ∈ S (what a sees). It must be nontrivial for only finitely many a; these form the *support*. V *separates* if x ~_a y for every a implies x = y. The operations are these.
- *Join.* In V ⊔ V′, each point sees what it sees in V and in V′.
- *Products and powers.* V × V′ on X × Y, and V^n on X^n, see coordinatewise.
- *Push-forward.* For f : S → S′, the point b sees in f_*V what every a with f(a) = b sees: x ~_b y iff x ~_a y for all a ∈ f⁻¹(b).
- *Pull-back.* Along a map φ : Z → X, x ~_a y iff φ(x) ~_a φ(y).
- *Atoms.* In atom_a(X), a sees everything and other points see nothing.
- *Copies.* For a finite u, in copies_u every point of u sees everything.

The view of a layout has the same relations and separates. The layouts are the views of finite sets that separate and glue.

In Suggested.lean a view is a family of data as in Conventions, with no finiteness condition on its support; products, powers and push-forwards are `prodData`, `powData` and `mapData`. Its definitions are applied to views of finite support.

*Needs:* §2.2.

Locators: OAI26lib ExtendedRiemannHypothesis/Price/View/Defs.lean (View, Has, Separates, copy, copies, atom, comap, map, prod, pow).

*Status:* definition.

**Checks.**

- The view of {00, 01, 10} in 2.2 separates and is not the view of a layout.
- For the dense layout {0, 1}² at a and b, and f mapping both a and b to c, f_*V = atom_c({0, 1}²): the point c sees both letters.
- copies_∅ sees nothing, so it separates only sets with at most one element.

### 3.2 Scores, boxes and expansions

A *score* for V is a real function on X of the form c + Σ_(a∈u) s_a, with u finite and each s_a constant on the classes of ~_a. Equivalently, the scores are generated from constants and functions seen at one point by addition.

A *box* for V is a set B ⊆ X with this property: x ∈ B whenever, for every a, some y ∈ B has x ~_a y. Intersections of boxes are boxes. Singletons are boxes when V separates. A product of boxes is a box for the product view.

For finite X, write τ(x) = (class of x at a)_(a ∈ supp V). The *expansion* of T : X → K is the tensor T̃ on the dense layout of tuples of classes with T̃(t) = Σ_(τ(x)=t) T(x). For a separating view τ is injective, so T̃ is T placed on τ(X). The unscored price of a view is P(V, T) = P(dense layout, T̃).

In Suggested.lean boxes are `IsBox`. The tuples of classes, `ClassTuple`, run over all sites; their dense layout is `denseData`, the expansion `expand` and the unscored price `viewPrice`. For nonempty X each site outside the support contributes one class, so these tuples correspond to the tuples over the support, with the same data at every site, and the two expansions have the same price by law (4) of 2.3 applied to this bijection and its inverse. For X = ∅ no site has a class, and both expansions are 0, of price −∞ by law (1) of 2.3.

*Needs:* §§2.3 and 3.1.

Locators: OAI26lib HeckeWeil/T/Generator.lean (Score, Box), ExtendedRiemannHypothesis/Price/View/Expansion.lean (expand).

*Status:* definition.

**Checks.**

- *Boxes.* For the view of {00, 01, 10} in 2.2, {00, 01} is a box. {01, 10} is not: 00 shares its first letter with 01 and its second letter with 10.
- *Scores.* On the dense layout {0, 1}², x₁ + x₂ is a score and x₁·x₂ is not. The second difference of x₁·x₂ is 1·1 − 1·0 − 0·1 + 0·0 = 1, while every f(x₁) + g(x₂) has second difference 0.
- *Tuples of the empty set.* Take X = ∅ and one site a. The only relation on ∅ is the full one, so the support is empty, and the tuples of classes over it are one, the empty tuple, while the tuples over all sites are none, since ∅ has no class at a. Both expansions are 0, so the unscored price is −∞ either way. Reading each site outside the support as one class would equate a set of 1 element with a set of 0.

### 3.3 Scored prices, scored norms and tolls

Let V be a view of a finite set X on S, s a score for V (or any real function on X, as 4.1(a) allows) and T : X → K. The *scored price* P(V, s; T) is the supremum of

(1/n)·(P(V^n, 1_B·T^⊗n) + b)

over n ≥ 1, boxes B for V^n, and reals b such that Σ_i s(x_i) = b at every x ∈ B with T^⊗n(x) ≠ 0. The supremum is the least upper bound in ℝ ∪ {−∞} when the real members are bounded above. Mathlib's convention gives −∞ when no member is real or the real members are unbounded; 4.1(a) shows that neither happens for T ≠ 0 and a separating V. P°(V, s; T) is the real value.

For scores s on X and t on Y, and A ∈ K^(Y×X):
- the *scored norm* is the real number ‖x‖_(C,s) = (Σ_i e^(2s(i)/λ)·|x_i|²)^(1/2) if the flag is on, and max_i e^(s(i)/λ)·|x_i| otherwise, and 0 when X is empty; at s = 0 it is ‖x‖_C;
- the *toll* is toll_C(s, t, A) = charge(sup_(x≠0) ‖Ax‖_(C,t)/‖x‖_(C,s)).

Scored prices are defined for prices on any (S, W). Suggested.lean defines the real value P°(V, s; T) as `scoredPriceReal`, the supremum in ℝ of the real members, which is the real value of the supremum in ℝ ∪ {−∞} in every case.

*Needs:* §§2.1, 2.3 and 3.2.

Locators: OAI26RHE Definition 3.149 (p. 302) fixes sectors by letter counts and takes a maximum, where the library takes every box of constant total score; OAI26lib HeckeWeil/T/Generator.lean (vval, score, Fs, toll), HeckeWeil/T/Compare.lean (scoreReal).

*Status:* definition.

**Checks.**

- *The entry size.* For the entry size P at a nonarchimedean C and W = 0, and a separating V, P(V, s; T) = max_(T_x≠0) (λ·ln|T_x| + s(x)).
  - The singleton boxes give "≥".
  - For any n, box B and admissible b, P(V^n, 1_B·T^⊗n) = λ·ln|T^⊗n(y)| at an entry y of B of largest absolute value, and b = Σ_i s(y_i). So each member is a mean over i of λ·ln|T_(y_i)| + s(y_i).

  At the cold tariff with X = {1, 2}, s = (0, 3) and T = (1, 1), the value is 3. With T = (1, 0) it is 0.
- *Scored norms at a nonarchimedean C.* charge‖T‖_(C,s) = max_(T_x≠0) (s(x) + λ·ln|T_x|), the same value.

### Examples

The view {00, 01, 10} (3.1, 3.2); scored prices of the entry size (3.3).

### Dependencies

3.1 needs 2.2. 3.2 needs 2.3 and 3.1. 3.3 needs 2.1, 2.3 and 3.2.

## Layer 4: rules of scored prices

Throughout this layer, K is a field, C a full tariff on K, and P a price at C on a set S of sites at a width function W. X is a finite set with a separating view V on S, s and t are scores for V, and T : X → K.

The library states each rule for Euclidean prices. Its routes use the width only in three ways:
- the direct-sum law (5) at W(u) + c_C;
- the conditions W ≥ 0 and W({a}) = 0;
- the moving-leg law (6).

The joint-convexity and translation clauses of 4.4(h) also use W({x, y}) = ‖x − y‖ on a real normed space, and they carry that hypothesis. Every other rule holds at every (S, W).

### 4.1 Finiteness, constants, atoms and reindexing

(a) P(V, s; T) = −∞ exactly when T = 0, and it is real otherwise. This holds for every real function s on X, the supremum of 3.3 being read for it.

(b) Values at constant scores, atoms and single entries:
- For a constant c, P(V, c; T) = P(V, T) + c, also for the view of a layout.
- P(atom_a(X), s; T) = charge‖T‖_(C,s). For nonarchimedean C, this is the maximum of s(x) + λ·ln|T_x| over x with T_x ≠ 0.
- If T vanishes off x, then P(V, s; T) = λ·ln|T_x| + s(x).

(c) Let x : Z → X and y : Z → Y identify the data of V and of a separating view V′ of Y on S with score t′: x_i ~_a x_j iff y_i ~_a y_j at every a. Suppose the ranges of x and y contain the supports of T and of U : Y → K, s∘x = t′∘y and T∘x = U∘y. Then P(V, s; T) = P(V′, t′; U).

Fullness of C is used in the lower bound of the atom formula (Conventions).

Route. The instance in HeckeWeil/T/Scored.lean takes each rule from one lemma of HeckeWeil/T/Score:
- (a), constant scores and single entries come from Score/Base.lean;
- atoms come from Score/Direct.lean;
- (c) comes from Score/Reindex.lean.

At constant scores and nonarchimedean C, the atom formula is ArithmeticTensorPrices §9.1 at one site, by 2.4.

Route detail: the instance, the statements of these lemmas, and the proofs of Score/Base.lean and Score/Direct.lean were read.

*Needs:* §§2.4 and 3.3; ArithmeticTensorPrices §9.1.

Locators: OAI26RHE Lemma 3.150 (p. 302), for the trivial valuation; OAI26lib HeckeWeil/T/ScoreAPI.lean, ScoreRules and ScoreAPI (score_eq_bot, score_const, score_atom, score_delta, score_congr); instance HeckeWeil/T/Scored.lean.

*Status:* T2.

**Checks.**

- At the cold tariff, P(atom_a({1, 2}), (0, 3); (1, 1)) = max(0, 3) = 3.
- For the ℓ² size of 2.5 at s = 0, P(atom_a({1, 2}), 0; (3, 4)) = λ·ln 5, the ℓ² norm, and not λ·ln 4.

### 4.2 Faces, cuts, products, scalars and shifts

(d) Faces and cuts do not raise the scored price:
- Let w ≥ 0 be a score on the support of T, and keep the entries of T where w = 0 (the face). The result has scored price at most P(V, s; T).
- P(V, s; 1_B·T) ≤ P(V, s; T) for every box B.

(e) Let V′, t′ and U be as in (c).
- P(V × V′, s ⊕ t′; T ⊗ U) = P(V, s; T) + P(V′, t′; U).
- P(V, s; aT) = λ·ln|a| + P(V, s; T).
- P(V, s + c; T) = P(V, s; T) + c.
- If s ≤ t + c on the support of T, then P(V, s; T) ≤ P(V, t; T) + c.

Route.
- Faces, shifts and comparisons of scores come from Score/Margin.lean.
- Products and scalars come from Score/Product.lean.
- Boxes come from Score/Base.lean.

Route detail: the statements of these lemmas and the proofs of Score/Base.lean were read.

*Needs:* §§3.3 and 4.1.

Locators: OAI26lib HeckeWeil/T/ScoreAPI.lean (score_face, score_box, score_tmul, score_smul, score_shift, score_le).

*Status:* T2.

**Checks.**

- For the entry size, the face keeps a subset of the entries, so the maximum of 3.3 can only drop. At X = {1, 2}, s = (0, 3), T = (1, 1) and w = (0, 1), the face has value 0 ≤ 3.
- Shifting the score by c = 2 in the same example gives 5 = 3 + 2.

### 4.3 Sums and copies

(f) Let u ⊆ S be nonempty and finite and contain the support of V, and let T₁, …, T_m : X → K.
- If T₁, …, T_m form a block family on u, then P(V, s; Σ_i T_i) = soft_(W(u)+c_C)(P(V, s; T_i))_i.
- In general, P(V, s; Σ_i T_i) ≤ soft_(W(u)+c_C)(P(V, s; T_i))_i + |u|·c_C·ln m.
- P(copies_u, s; T) = soft_(W(u)+c_C)(λ·ln|T_x| + s(x))_x.

Route. The rules come from Score/Direct.lean. Beneath them:
- The direct-sum law of unscored prices is law (5), read for views through the expansion (Core/Direct.lean, Core/Fold.lean).
- The sum bound of unscored prices, at width W(u) + c_C + |u|·c_C, follows from that law in two steps.
  - The first is erasing tags (Core/Fold.lean).
  - The second is the method of types (Core/Direct.lean, Core/Words.lean; LargeDeviations §6.1). The identity n·soft_v(x) = soft_v over the types of words of length n of (n·⟨type, x⟩ + v·ln(number of words of the type)) is exact, and the number of types is polynomial in n.
- The scored laws apply both in each class of words of the n-th power with given counts of data at each point (Core/Marginal.lean, Score/Margin.lean).

At constant scores and nonarchimedean C, by 2.4:
- these rules are ArithmeticTensorPrices §§8.4 and 9.2(a);
- the formula for copies_u at T = 1 is the label law ArithmeticTensorPrices §9.2(b).

Route detail: the proofs of Score/Direct.lean, Core/Direct.lean and Core/Words.lean were read, together with the statements of the other lemmas.

*Needs:* §§2.4, 3.3 and 4.1; ArithmeticTensorPrices §§8.4 and 9.2; LargeDeviations §6.1; Tau Ceti `TauCeti.softMaximum`, `TauCeti.softMaximum_le_sup'_add_log_card_div`.

Locators: OAI26RHE Lemma 3.150 (p. 302); OAI26lib HeckeWeil/T/ScoreAPI.lean (score_direct, score_sum_le, score_ghz).

*Status:* T2.

**Checks.**

- *Copies.* At a cut price on u = {a, b} with A = {a} and g = 1 (so W(u) = 1), take the cold tariff, X = {1, 2}, s = 0 and T = (1, 1). Then P(copies_u, 0; T) = soft_1(0, 0) = ln 2 ≈ 0.693147. The expansion is the 2 × 2 identity with one leg at a and one at b, of flattening rank 2, which agrees.
- At nonarchimedean C, the extra term |u|·c_C·ln m of the sum bound is 0.

### 4.4 Relocation, convexity and translation

(g) Let V be a separating view of X on any set S′, and f, g : S′ → S. Then

P(g_*V, s; T) ≤ P(f_*V, s; T) + Σ_(a ∈ supp V) W({f(a), g(a)})·ln|X/~_a|.

(h) The real value P° is convex in the score: P°(V, a·s + b·t; T) ≤ a·P°(V, s; T) + b·P°(V, t; T) for a, b ≥ 0 with a + b = 1.

Let C be nonarchimedean, and let S be a real normed space E′ with W({x, y}) = ‖x − y‖ for all x, y ∈ E′. This holds for E′ = E and W = w, by 1.3. Let V be a separating view on any set S′, f, g : S′ → E′, and a, b ≥ 0 with a + b = 1. Then:
- P°((a·f + b·g)_*V, a·s + b·t; T) ≤ a·P°(f_*V, s; T) + b·P°(g_*V, t; T);
- P((f + e)_*V, s; T) = P(f_*V, s; T) for every e ∈ E′, where f + e is c ↦ f(c) + e. For a separating view V on E′ itself and f the identity, this reads P((· + e)_*V, s; T) = P(V, s; T).

Route.
- (g) comes from Score/Flux.lean. It is law (6) through the expansion, moving the data of one point at a time.
- Convexity in the score comes from Score/Map.lean.
- Joint convexity comes from Score/Joint.lean. It passes to the local price of 2.4 and applies ArithmeticTensorPricesPartII §1.1 with the points (a·f + b·g)(c) on the segments, where W's pair values are norms.
- Translation invariance comes from Score/Joint.lean, and follows the route of ArithmeticTensorPricesPartII §1.2(a).
  - For θ ∈ (0, 1], apply the joint clause, with both scores equal to s, to the placement f with weight 1 − θ and to the constant placement at e/θ with weight θ. The combined placement is c ↦ (1 − θ)·f(c) + e.
  - The view collapsed to a point has the atom value charge‖T‖_(C,s). By the single entries of 4.1(b), this value is at most P(f_*V, s; T), so the combination is at most P(f_*V, s; T).
  - Let θ → 0, using (g): moving the placement from (1 − θ)·f + e to f + e costs Σ_a θ‖f(a)‖·ln|X/~_a|. This gives P((f + e)_*V, s; T) ≤ P(f_*V, s; T). Applying it to f + e and −e gives equality.

The pair identity W({x, y}) = ‖x − y‖ is the only property of W beyond those of a width function that these routes use. It is used only in the two nonarchimedean clauses.

Route detail: the statements of these lemmas, and the proofs of Score/Joint.lean as far as their use of the width, were read.

*Needs:* §§1.3, 2.4, 3.3 and 4.1; ArithmeticTensorPrices §9.2; ArithmeticTensorPricesPartII §§1.1 and 1.2.

Locators: OAI26RHE Lemma 3.150 (p. 302); OAI26lib HeckeWeil/T/ScoreAPI.lean (score_move, score_convex, score_joint, score_transl).

*Status:* T2.

**Checks.**

- *Relocation at a cut price.* On S = {a, b} with A = {a} at the cut width (g = 1), the wire on q letters has value ln q when its legs sit at a and b, and 0 when both sit at a. Moving the column leg back from a to b costs W_A({a, b})·ln q = ln q. This is the case of equality in (g).
- *The norm hypothesis is needed for translation.* For the cut price on ℝ² across the half-plane {p₁ < 0}, the wire on 2 letters between (−1, 0) and (1, 0) has value ln 2. Translated by (2, 0), it has value 0 (ArithmeticTensorPricesPartII §1.2, Checks). The cut width has W({a, b}) ≠ ‖a − b‖.

### 4.5 Bounds, local matrices, expansions and homogeneity

(i) For fixed V, s and T, the real values P°(V, s; T) are bounded over all prices P at C on S at W.

(j) Let L and M be layouts of X and Y, s a score for L, t a score for M, and A a local matrix from L to M. Then P(M, t; AT) ≤ P(L, s; T) + toll_C(s, t, A).

(k) Let s be a score of the layout of the expansion of V. Then P(layout, s; T̃) = P(V, s∘τ; T).

(l) Let H be an exact price on E and a ≥ 0. Then H((a·)_*V, a·s; T) = a·H(V, s; T), where −∞ stays −∞.

Route.
- (i) comes from Score/Continuous.lean. At every (S, W) it also follows from (g) and 4.1(b): relocating V to a single point a₀ ∈ S changes P(V, s; T), in both directions, by at most Σ_a W({a, a₀})·ln|X/~_a|. At a single point, the scored price is charge‖T‖_(C,s), which does not depend on P.
- (j) comes from Score/Transfer.lean, (k) from Score/Reindex.lean and (l) from Score/Symmetry.lean.

Route detail: the statements of these lemmas were read.

*Needs:* §§2.3, 3.3, 4.1 and 4.4.

Locators: OAI26lib HeckeWeil/T/ScoreAPI.lean (score_bound, score_mv, score_expand, score_hom).

*Status:* T2.

**Checks.**

- *(l) at a = 0.* The view (0·)_*V sits at the origin, so H at score 0 is charge‖T‖ = 0 at the cold tariff for T ≠ 0. This equals 0·H(V, s; T).
- *(i) at the entry size.* Every price that is the entry size gives P(V, s; T) = charge‖T‖_(C,s), independently of the view, as 3.3 computes.

### 4.6 The scored price as a limit

(m) For n ≥ 1, let a_n be the supremum, over boxes B of V^n and admissible b as in 3.3, of P(V^n, 1_B·T^⊗n) + b. Put a_0 = 0. Then:
- a_(n+m) ≥ a_n + a_m;
- for T ≠ 0, every a_n is real and a_n/n → P(V, s; T) as n → ∞;
- for T = 0, every a_n with n ≥ 1 is −∞.

Route.
- *Superadditivity.*
  - If B is a box for V^n and B′ a box for V^m, then B × B′ is a box for V^(n+m) (3.2), and 1_(B×B′)·T^⊗(n+m) = (1_B·T^⊗n) ⊗ (1_(B′)·T^⊗m).
  - Unscored prices of views add under products: this is 4.2(e) at score 0, or law (2) through the expansion.
  - Admissible totals add. So a_(n+m) ≥ a_n + a_m.
- *Finiteness.* Let T ≠ 0.
  - P(V, s; T) is real by 4.1(a), so a_n ≤ n·P(V, s; T).
  - a_1 is real, by a singleton box at a nonzero entry, so a_n ≥ n·a_1.
- *Limit.* Fekete's lemma for the subadditive sequence −a_n, which is bounded below by −P(V, s; T) after division by n (Mathlib `Subadditive.tendsto_lim`; SubadditiveAndMultiplicativeErgodicTheorems §1.1), gives a_n/n → sup_n a_n/n = P(V, s; T).

The manuscript states this limit for the trivial valuation. The library neither states nor uses it.

*Needs:* §§3.3, 4.1 and 4.2; SubadditiveAndMultiplicativeErgodicTheorems §1.1; Mathlib `Subadditive.tendsto_lim`.

Locators: OAI26RHE Lemma 3.150 (p. 302). OAI26lib has no counterpart.

*Status:* T1.

**Checks.**

- *A strict limit.* Take the cut price of 4.3 (W(u) = 1, cold tariff), copies_u on X = {1, 2}, s = (0, 1) and T = (1, 1).
  - Every subset of X^n is a box. The admissible boxes are those inside a set of words with a fixed number k of 2s, so a_n = max_k (ln C(n, k) + k).
  - This gives a₁ = 1, a₂ = 2, a₃ = ln 3 + 2 ≈ 3.098612, a₁₀/10 ≈ 1.180666 and a₁₀₀₀/1000 ≈ 1.309702. The values increase to P(copies_u, s; T) = soft_1(0, 1) = ln(1 + e) ≈ 1.313262, the formula of 4.3(f).
  - Superadditivity is visible in a₃ ≥ a₁ + a₂ = 3.
- *A constant sequence.* For the entry size of 3.3, a_n = n·max_x (λ·ln|T_x| + s(x)), and a_n/n is constant.

### Examples

The cut price on two sites with copies, at the scores 0 and (0, 1) (4.3, 4.6); the entry size (4.1, 4.5).

### Dependencies

4.1 needs 2.4, 3.3 and ArithmeticTensorPrices §9.1. 4.2 needs 3.3 and 4.1. 4.3 needs 2.4, 3.3, 4.1, ArithmeticTensorPrices §§8.4 and 9.2 and LargeDeviations §6.1. 4.4 needs 1.3, 2.4, 3.3, 4.1, ArithmeticTensorPrices §9.2 and ArithmeticTensorPricesPartII §§1.1 and 1.2. 4.5 needs 2.3, 3.3, 4.1 and 4.4. 4.6 needs 3.3, 4.1, 4.2 and SubadditiveAndMultiplicativeErgodicTheorems §1.1.

## Layer 5: generators, the volume per row and laws

This layer works on Site at the Gaussian width. Its objects are generators, their hub prices and volumes per row, and laws of prices.

### 5.1 Generators

(a) A *generator* g over K with finite rows R consists of:
- a finite set X of columns with a separating view on ℝ²;
- a score s for that view;
- a matrix T ∈ K^(R×X).

g is *full* if its rows are linearly independent, *nonzero* if T ≠ 0, and *confined* to a finite s₀ ⊆ ℝ² if the support of its view lies in {0} ∪ s₀.

The operations are:
- g + c, with the score shifted;
- f_*g, with the points moved by f : ℝ² → ℝ²;
- rows taken along a map D → R;
- A·g, for A ∈ K^(D×R);
- g ⊗ h, with rows R × D, columns X × Y, scores added and the Kronecker product;
- new coefficients U, or a new score t;
- the restriction to a set of columns;
- the *collapse*, with scores 0 and all points moved to 0;
- the *identity wire* wire_a, with columns R all seen at a, scores 0 and T the identity.

An *isomorphism* g ≅ h of generators with rows R is a bijection of columns that preserves the data at every point, the scores and the coefficients. The *dense column set* of g is the layout of its view (3.2).

*Needs:* §§3.1 and 3.2.

Locators: OAI26RHE Definition 3.151 (p. 304); OAI26lib HeckeWeil/T/Generator.lean (Gen, Gen.Full, shift, move, left, rows, prod, restrict, wire, place, dense, Extends), HeckeWeil/T/System.lean (collapse), HeckeWeil/T/Compare.lean (Iso).

*Status:* definition.

**Checks.**

- wire_a is full, and the collapse of wire_a is wire_0.
- g ⊗ h is full when g and h are, since the Kronecker product of matrices of full row rank has full row rank.

### 5.2 Tagged sums and concatenations

(a, continued) Let g_i (i ∈ I finite) be generators with rows D_i, and let s₀ ⊆ ℝ² be finite. The *tag points* are {0} ∪ s₀ ∪ ⋃_i supp g_i.

The *tagged sum* Σ_(s₀) g_i has:
- rows ⊔_i D_i and columns ⊔_i X_i;
- the block-diagonal matrix, and the scores of the summands;
- the view in which every tag point sees the summand index and, within summand i, what the view of g_i sees there, while other points see nothing.

For common rows R, the *concatenation* ∥_(s₀) g_i is the same with the matrices side by side.

*Needs:* §5.1.

Locators: OAI26lib HeckeWeil/T/Sum.lean (tags, sumView, sum, concat).

*Status:* definition.

**Checks.**

- Σ_∅ of two copies of wire_0, each with one row, has rows {1, 2}, columns {1, 2}, the identity, and the point 0 seeing the index. It is isomorphic to wire_0 on two rows.

### 5.3 Hub prices and the volume per row

(b) Let P be a price on Site at C, and r ∈ ℝ.
- The *hub price* is hub_P(r, g, J) = P(V_J, s∘pr₂; T) on R × X. Here V_J = atom_(hub J)(R) × (cloud_r)_*(view of g): the rows are seen at hub(J), and the columns at the points cloud_r(a).
- The *volume per row* is v_P(r, g) = lim_(J→∞) (hub°_P(r, g, J) − (J + c_C)·ln|R|) when this limit exists, and 0 when R is empty.
- The *total volume* is t_P(r, g) = |R|·v_P(r, g).

The library takes the limit with Mathlib's `Filter.limUnder`, an arbitrary real when there is no limit. By 7.1(a) the limit exists for full generators with nonempty rows.

In Suggested.lean the view V_J is `hubData`, the real hub price hub°_P(r, g, J) is `hubPrice` and the volume per row is `volumePerRow`; a generator enters through its column view on the plane, its score and its matrix.

*Needs:* §§1.4, 3.3 and 5.1; Mathlib `Filter.limUnder`.

Locators: OAI26RHE Definition 3.151 (p. 304), which puts the rows at (J, 0) and the columns on a line of the plane, with the trivial valuation and J·ln d, the value of a wire of dimension d from the origin to (J, 0), subtracted; the remark after it gives that wire the value (J + λ/2)·ln d for the archimedean functional of scale λ, whence (J + c_C) here; OAI26lib HeckeWeil/T/Generator.lean (Site, hub, cloud, hubPrice, vol, total).

*Status:* definition.

**Checks.**

- *The identity wire.* For every price P at a full tariff and nonempty R, hub_P(r, wire_a, J) = (√(J² + r²‖a‖²) + c_C)·ln|R| for J > 0.
  - The unit diagonal entries form a block family on {hub(J), cloud_r(a)}. Each has value 0, by 4.1(b) for single entries.
  - The Gaussian width of the two points is their distance (1.3).

  So v_P(r, wire_a) = 0. With one row the hub price is 0. At J = 100, r‖a‖ = 1 and |R| = 2, the difference before the limit is ≈ 0.003466. For R empty, wire_a is the zero matrix, its hub price is −∞ by 4.1(a), and v_P(r, wire_a) = 0 by the convention for empty R.
- *Why (J + c_C).* Subtracting J·ln|R| alone would leave c_C·ln|R| = (λ/2)·ln|R| at an archimedean tariff. This is nonzero when |R| ≥ 2: at λ = 1 and two rows it is (ln 2)/2 ≈ 0.346574. With one row it is 0.

### 5.4 Laws, tilings and good laws

(c) A *law* L of prices at C on a set S at W consists of:
- a nonempty support set Σ of prices;
- a linear functional f ↦ ⟨f⟩ on real functions of prices.

The functional must satisfy:
- ⟨a⟩ = a for constants;
- ⟨f⟩ ≤ ⟨h⟩ for bounded f and h with f ≤ h on Σ;
- ⟨f_n⟩ → ⟨f⟩ when f_n → f pointwise and uniformly bounded, each f_n measurable for the σ-algebra generated by the real values P°(L, T).

The scored prices, hub prices, volumes and total volumes of L are the averages of the corresponding real values. δ_P is the law at P. An *exact law* is a law at the cold tariff on E at w with support in the exact prices.

The remaining notions are these.
- *Tiling.* A generator is *tiled* by b : X → I if:
  - each fibre of b realises every choice of the data of its members at the points;
  - b is seen at 0;
  - s is constant on the fibres.

  It is tiled by k if it is tiled by some b into a set of k elements.
- *The unit.* unit_C(r, s₀) = |r|·w({0} ∪ s₀) + (|s₀| + 2)·c_C, with w on ℝ².
- *Good laws.* A law L on Site is *good* if two conditions hold. First, its scored prices of separating views are invariant under translating the view by any e ∈ Site. Second, the strip inequality holds with t = t_L(r, ·), for every r, every full generator g with rows I ⊔ O and every full generator h with rows H ⊔ Q, both confined to s₀, h having as many columns as rows and being tiled by k:

  |H ⊔ Q|·t(g_I) + |I|·t(h) + |H|·(t(g) − t(g_I)) + |O|·t(h_H) − 1000·unit_C(r, s₀)·ln(k + 2)·|I ⊔ O|·|H ⊔ Q| ≤ t(g ⊗ h on the rows (I × (H ⊔ Q)) ⊔ (O × H)).

  Here g_I is g on the rows I.

That every law on Site at a nonarchimedean tariff is good is the strip theorem. It is planned for a later part of the family.

*Needs:* §§1.3, 3.3, 4.5, 5.2 and 5.3.

Locators: OAI26lib HeckeWeil/T/Compare.lean (Tiles, TilesBy, Tiled, Cyl, Law, dirac, Exact, tariffUnit, unit, Good).

*Status:* definition.

**Checks.**

- For r = 1 and s₀ = {(1, 0)}, unit_C(1, s₀) = w({(0, 0), (1, 0)}) + 3c_C = 1 + 3c_C, which is 1 at a nonarchimedean tariff.
- A generator whose view is the view of a layout (2.2) is tiled by 1 exactly when its score is constant. Its only fibre is the whole column set, which glues, and the constant map is seen at 0.

### Examples

The identity wire and its hub price (5.3); tagged sums of wires (5.2); the unit at one tag point (5.4).

### Dependencies

5.1 needs 3.1 and 3.2. 5.2 needs 5.1. 5.3 needs 1.4, 3.3 and 5.1. 5.4 needs 1.3, 3.3, 4.5, 5.2 and 5.3.

## Layer 6: comparison of generators

### 6.1 Tests, obtainability and local steps

Let P be a price on Site at C, r ∈ ℝ, s₁ ⊆ ℝ² finite, V a separating view of a finite Y on Site with score u, A ∈ K^(Y×R), B : Y → K, g a generator with rows R and a ∈ ℝ.

The *test* test_P(s₁; V, u, A, B; g, a) is a scored price on Y × (X ⊔ {∗}):
- the tensor is (y, ∗) ↦ B(y) and (y, x) ↦ (A·T)(y, x);
- the scores are u(y) and u(y) + s(x) + a;
- the view is V × (cloud_r)_*O. At the points of {0} ∪ s₁, O sees whether a column is ∗ and, if it is not, the data of g's view; elsewhere O sees nothing.

For g and h with rows R, *g is obtainable from h at cost c within s₀* if two conditions hold:
- both are confined to s₀;
- test_P(s₁; V, u, A, B; g, a − c) ≤ test_P(s₁; V, u, A, B; h, a) for all P, V, u, A, B, a and all s₁ ⊇ s₀.

A *local step of k summands at cost c* from h to g consists of:
- scores s′ and t′ on the dense column sets of g and h, extending s_g and s_h;
- local matrices A₁, …, A_k from h's dense column set to g's, with toll_C(t′, s′, A_i) ≤ c.

Every row of g's expansion must be (Σ_i A_i) applied to the corresponding row of h's expansion.

*Needs:* §§3.3, 5.1 and 5.2.

Locators: OAI26lib HeckeWeil/T/Compare.lean (In, set, rescore, Iso, opRel, opt, test, Gets), HeckeWeil/T/Sum.lean (Step), HeckeWeil/T/Generator.lean (dense, Extends). The manuscript prints no definition of this comparison and uses clauses of its Lemma 3.150 in context.

*Status:* definition.

**Checks.**

- With A = 0 and B = 0, the tensor of the test is 0, so the test is −∞ for every g, and the defining inequality holds trivially.

### 6.2 Rules of comparison

For every field K, full tariff C, r ∈ ℝ, finite s₀ ⊆ ℝ² and finite R, write g ← h (c) for "g is obtainable from h at cost c within s₀", and u₀ = unit_C(r, s₀).

(1) The preorder and compatibility rules:
- g ← g (0) for g confined to s₀;
- g ← h (c) gives g ← h (d) for d ≥ c, and the same within every s₁ ⊇ s₀;
- g ← h (c) and h ← k (d) give g ← k (c + d);
- g ← h (c) gives g + a ← h + b (c + a − b) for all a, b ∈ ℝ;
- g ← h (c) and g′ ← h′ (d) give g ⊗ g′ ← h ⊗ h′ (c + d), for g′ and h′ with a common set D of rows;
- taking rows along D → R and left multiplication by A preserve g ← h (c).

(2) *Partial bijections.* Let g and h be confined to s₀, let x : Z → X_g and y : Z → X_h, a ∈ K and c ∈ ℝ, and suppose:
- x_i ~_p x_j iff y_i ~_p y_j at every point p;
- λ·ln|a| + s_g(x_i) ≤ s_h(y_i) + c;
- T_g(·, x_i) = a·T_h(·, y_i);
- the range of x contains every column where T_g is nonzero;
- every column j with T_h(·, j) ≠ 0 such that, at every point p, some y_z, which may depend on p, has the data of j at p, lies in the range of y.

Then g ← h (c). Corollaries:
- g ≅ h gives g ← h (0);
- the restriction of g to the columns of a box ← g (0);
- g with coefficients a·T ← g (c) if λ·ln|a| ≤ c;
- g ← h (c) whenever T_g = 0;
- g rescored by t ← g (c) if t ≤ s + c on the support;
- the entries of g where a score w ≥ 0 (on the support) vanishes ← g (0).

(3) For g and h confined to s₀, a local step of k ≥ 1 summands at cost c from h to g gives g ← h (c + u₀·ln k).

(4) Concatenations and sums:
- if g_i ← h_i (c) for all i, then ∥_(s₀) g_i ← ∥_(s₀) h_i (c);
- if h is confined to s₀, I is nonempty, g_i ← h (c) for all i and s₁ ⊆ s₀, then ∥_(s₁) g_i ← h (c + 2u₀·ln|I|);
- g_i ← ∥_(s₁) g (0) if every g_j is confined to s₀ and s₁ ⊆ s₀;
- if g and h are confined to s₀, I is nonempty, T_g = Σ_(i∈I) T_i and (g with coefficients T_i) ← h (c) for all i, then g ← h (c + 2u₀·ln|I|).

With k = 0 or I empty the coefficients of g, or of ∥_(s₁) g_i, vanish, and the comparison holds at cost c by (2).

(5) g ← h (c) gives hub_P(r, g, J) ≤ hub_P(r, h, J) + c for all P and J. If moreover g is full and some price at C exists, then h is full.

Route. The instance in HeckeWeil/T/Comparison.lean takes its rules from lemmas of HeckeWeil/T/Gets:
- (1) and (5) come from Test.lean and Product.lean;
- (2) comes from Atom.lean and Mono.lean;
- (3) comes from Dense.lean and the sum rule;
- (4) comes from Concat.lean and Sum.lean.

Route detail: the instance and these statements were read.

*Needs:* §§4.1–4.5, 5.3, 5.4 and 6.1.

Locators: OAI26lib HeckeWeil/T/GetsAPI.lean (GetsRules, GetsAPI); instance HeckeWeil/T/Comparison.lean.

*Status:* T2.

**Checks.**

- The rescoring corollary of (2) agrees with 4.2(e): lowering the score by at most c lowers every test by at most c.
- In (4), the cost 2u₀·ln|I| vanishes for a single summand.
- *The shift and product rules need the comparison they start from.* Take the cold tariff over ℚ, r = 1, R = {1, 2}, s₀ = ∅, g = wire_a with a ≠ 0 and h = wire_0. The support {a} of g does not lie in {0} ∪ s₀, so g ← h (c) fails for every c by the confinement condition of 6.1, and so do g + 0 ← h + 0 (c) and g ⊗ k ← h ⊗ k (c) for the one-row wire k = wire_0. Without their premise the two rules would assert both.

### Examples

Rescoring, restriction to a box and scalar multiples as partial bijections (6.2(2)).

### Dependencies

6.1 needs 3.3, 5.1 and 5.2. 6.2 needs 4.1–4.5, 5.3, 5.4 and 6.1.

## Layer 7: volume rules

Throughout this layer, K is a field, C a full tariff on K, L a law on Site at C, r ∈ ℝ, R finite, and g and h are generators with rows R. Write v = v_L(r, ·) and t = t_L(r, ·).

### 7.1 The limit, normalisations, determinants, shifts and products

(a) The limit and its normalisations:
- For g full and R nonempty, the averaged hub(r, g, J) − (J + c_C)·ln|R| tends to v(g) and is ≥ v(g) for every J.
- For g full, P ↦ v_P(r, g) is bounded over all prices at C.
- v(g) = 0 for R empty.
- For |R| = 1, v(g) = ⟨P(cloud_r view, s; row)⟩, the averaged scored price of the row at the cloud.
- v(wire_a) = 0.

(b) Isomorphisms, reindexing and determinants:
- g ≅ h gives v(g) = v(h);
- v and t are unchanged by reindexing the rows along a bijection;
- t(A·g) = t(g) + λ·ln|det A| for g full and det A ≠ 0.

(c) Shifts and products, for g and h full with rows R and D:
- v(g + c) = v(g) + c for R nonempty, and t(g + c) = t(g) + |R|·c;
- v(g ⊗ h) = v(g) + v(h) for R and D nonempty, and t(g ⊗ h) = |D|·t(g) + |R|·t(h).

Route. The instance in HeckeWeil/T/Volume.lean takes one lemma of HeckeWeil/T/Volume for each rule.
- (a), for one price (Transport.lean):
  - hub° − (J + c_C)·ln|R| decreases in J. Moving the row leg from hub(J) to hub(J′) costs (J′ − J)·ln|R|, by 4.4(g).
  - It is bounded, uniformly in the price and in J ≥ 0, by comparison in both directions with the identity wire at 0, for which it vanishes (5.3). The comparison moves the columns to the origin (4.4(g)) and applies there a matrix given by full row rank (4.5(j)).
  - So the limit exists, lies below every value and is bounded over the prices.
  - The averaged form uses the law's monotonicity and bounded convergence (Law.lean).
- The other clauses of (a), and (c), come from Law.lean.
- (b) comes from Law.lean and Determinant.lean.
  - It uses Mathlib's induction on diagonal matrices and transvections.
  - A diagonal factor is paid as row scores λ·ln|d_i|.
  - Row scores add their mean to the volume (Mean.lean). This uses the rigidity lemma: a midpoint-convex function bounded above on a group is constant.

Route detail: the instance, the statements of these lemmas, and the proofs of (a) and (b) were read.

*Needs:* §§4.1, 4.4, 4.5, 5.3 and 5.4; Mathlib `Matrix.diagonal_transvection_induction_of_det_ne_zero`.

Locators: OAI26RHE Lemma 3.152 (p. 304); OAI26lib HeckeWeil/T/VolAPI.lean, VolRules and VolAPI (vol_limit, vol_le_hub, vol_empty, vol_subsingleton, vol_wire, vol_iso, vol_rows, total_rows, total_left, vol_shift, total_shift, vol_prod, total_prod, vol_bound); instance HeckeWeil/T/Volume.lean.

*Status:* T2.

**Checks.**

- v(wire_a) = 0 is the computation of 5.3.
- *Determinant.* At the 3-adic tariff with λ = 1 and A = diag(1, 3), t(A·wire_0) = t(wire_0) + ln|3|₃ = −ln 3 ≈ −1.098612.

### 7.2 Labels, faces and comparison

(d) Let g be full and confined to s₀, and let l : R → I be seen at 0 on the support: T_ix ≠ 0, T_jy ≠ 0 and x ~_0 y imply l(i) = l(j). Then

|t(g) − Σ_i t(g on the rows l⁻¹(i))| ≤ |R|·10·unit_C(r, s₀)·ln|I|.

(e) Let g be full, a : R → ℝ, and b a score with a(i) ≤ b(x) wherever T_ix ≠ 0. Define U by U_ix = T_ix when a(i) = b(x), and U_ix = 0 otherwise. If g with coefficients U is full, its volume is at most v(g).

(f) If g is obtainable from h at cost c within s₀ (6.1) and g is full, then v(g) ≤ v(h) + c for R nonempty, and t(g) ≤ t(h) + |R|·c.

Route.
- (d) comes from Volume/Partition.lean.
- (e) and (f) come from Law.lean; (f) uses 6.2(5).

Route detail: the statements of these lemmas were read.

*Needs:* §§6.2 and 7.1.

Locators: OAI26lib HeckeWeil/T/VolAPI.lean (total_split, vol_face, vol_gets, total_gets).

*Status:* T2.

**Checks.**

- For |I| = 1 the bound in (d) is 0, and the statement is t(g) = t(g).

### 7.3 Translation, convexity, frames, collapse and homogeneity

(g) For a good law and e ∈ ℝ², v(g moved by + e) = v(g), for g full.

(h) Convexity:
- Let g be full, s and t′ scores of its view, and a, b ≥ 0 with a + b = 1. Then v(g rescored a·s + b·t′) ≤ a·v(g rescored s) + b·v(g rescored t′).
- Let C be nonarchimedean, V a separating view of X on any set S, s and t′ scores for V, T with independent rows, and f, f′ : S → ℝ². Then the generator (V placed by a·f + b·f′, score a·s + b·t′, T) has volume at most a times that of (V placed by f, s, T) plus b times that of (V placed by f′, t′, T).

(i) Let g be confined to s₀ and tiled by k, and let T_ix = 1 for x = e(i) and 0 otherwise, for a bijection e : R → X. Then |t(g) − Σ_i s(e(i))| ≤ |R|·10·unit_C(r, s₀)·ln k.

(j) For g full and R nonempty, v(collapse g) ≤ λ·ln‖T‖_C − c_C·ln|R|. Here T ≠ 0, so ‖T‖_C > 0; for R empty, v(collapse g) = 0 by 7.1(a).

(l) For an exact law, g full and a ≥ 0 with a·s a score: v(g rescored a·s and moved by a·) = a·v(g).

Route.
- (g), (h), (j) and (l) come from Convex.lean. They use the hypothesis on the law, 4.4(h), 4.1(b) at one point, and 4.5(l).
- (i) comes from Frame.lean, using (d) and the statement on row scores.

Route detail: the statements of these lemmas were read.

*Needs:* §§4.1, 4.4, 4.5, 7.1 and 7.2.

Locators: OAI26lib HeckeWeil/T/VolAPI.lean (vol_transl, vol_convex, vol_joint, total_frame, collapse_le, vol_hom).

*Status:* T2.

**Checks.**

- *(j) at the identity wire.* The collapse of wire_0 is wire_0, of volume 0.
  - At a nonarchimedean tariff, ‖I‖_C = 1, and the bound reads 0 ≤ 0.
  - With the flag on, ‖I‖_C = √|R|, and the bound reads 0 ≤ λ·ln √|R| − (λ/2)·ln|R| = 0.

  Both are equalities.

### 7.4 Soft maxima at large width and countable soft maxima

(m) The following hold, in nats.
- Let q be a probability vector on a finite set I, and let c_i(w) → c_i as w → ∞. Then w·ln Σ_i q_i·e^(c_i(w)/w) → Σ_i q_i·c_i.
- Let w > 0, and let (c_i)_(i∈I) be a nonempty countable family of reals with Σ_i e^(c_i/w) = v < ∞. Then v > 0, and the supremum of soft_w over the finite subfamilies is w·ln v. For I = ∅ the only finite subfamily is empty, and the supremum is −∞.
- For a probability vector p on a finite set I, −Σ_i p_i·ln p_i ≤ ln|I|. This is the Gibbs variational formula of OnlineConvexOptimization §3.2 at learning rate η = 0, where the minimum of Σ_i q_i·ln q_i over the probability vectors q on I is −ln|I|.

Route. The first two statements are ArithmeticTensorPrices §8.7, (a) and (b), which state them in bits, read in nats by the conversion of the Conventions: apply ArithmeticTensorPrices §8.7 to the reals c_i(w)/ln 2 and c_i/ln 2, for which 2^((c_i/ln 2)/w) = e^(c_i/w), and multiply by ln 2. On finite subfamilies, soft_w of the c_i is ln 2 times the bit soft maximum of the c_i/ln 2 at the same width w.

*Needs:* ArithmeticTensorPrices §§8.1 and 8.7; OnlineConvexOptimization §3.2.

Locators: OAI26lib HeckeWeil/T/Volume/Gibbs.lean (the expansion in the width and the Gibbs bound), HeckeWeil/Prism/Ghz.lean (the countable soft maximum).

*Status:* T1.

**Checks.**

- *Large width.* For q = (1/2, 1/2) and c = (0, 2), the left side is 1.005000 at w = 100 and 1.000500 at w = 1000, tending to 1 = Σ q_i·c_i. Without the weights q, w·ln(1 + e^(2/w)) ≥ w·ln 2 → ∞.
- *Countable.* For c_i = −i (i ≥ 0) and w = 1, v = 1/(1 − e^(−1)) ≈ 1.581977 and w·ln v ≈ 0.458675. The subfamily {0, …, 9} gives ≈ 0.458630.
- *The empty family.* For I = ∅ and w = 1, v = 0 and the supremum is soft_1 of the empty family, −∞. The real expression w·ln v is undefined there, and Mathlib's convention ln 0 = 0 would give 0; this is why I is nonempty.

### 7.5 Tagged sums

(k) Let g_i be full generators with rows D_i, confined to s₀, with d_i = |D_i| and N = Σ_i d_i. Then

t(Σ_(s₀) g_i) = Σ_i t(g_i) + (|r|·w({0} ∪ s₀)/2)·(N·ln N − Σ_i d_i·ln d_i).

For s₁ ⊆ s₀, |t(Σ_(s₁) g_i) − Σ_i t(g_i)| ≤ N·unit_C(r, s₀)·ln|I|.

Route. This is Sum.lean. It uses:
- the far-hub width J + |r|·w({0} ∪ s₀)/2 + o(1) (1.4);
- the direct-sum law 4.3(f);
- the expansion of 7.4;
- the bound of the entropy by ln|I| (7.4). Note that N·ln N − Σ_i d_i·ln d_i is N times the entropy of (d_i/N).

Route detail: the instance, the statement and the proof of (k) were read.

*Needs:* §§1.4, 4.3, 5.2, 7.1 and 7.4; OnlineConvexOptimization §3.2.

Locators: OAI26RHE Lemma 3.152 with (3.26) (p. 304), where the coefficient is the half span; OAI26lib HeckeWeil/T/VolAPI.lean (total_sum, total_sum_bound).

*Status:* T2.

**Checks.**

- With one summand the correction is N·ln N − N·ln N = 0.
- *Two one-row wires.* Take two copies of wire_0 with one row each and s₀ = {a}. Then d_i = 1, N = 2, and the correction is (|r|·‖a‖/2)·2·ln 2 = |r|·‖a‖·ln 2.
  - Directly: the tagged sum is a wire on the tag points {0, a}. Its hub price is soft over two unit entries at width w({hub(J), (0, 0), cloud_r(a)}) + c_C ≈ J + |r|·‖a‖/2 + c_C (1.4).
  - So its total volume is 2·(|r|·‖a‖/2)·ln 2 = |r|·‖a‖·ln 2, which agrees.
  - The bound N·unit_C·ln|I| = 2·(|r|·‖a‖ + 3c_C)·ln 2 dominates it.

### Examples

Wires, their tagged sums and their determinants (7.1, 7.5); soft maxima at large width (7.4).

### Dependencies

7.1 needs 4.1, 4.4, 4.5, 5.3 and 5.4. 7.2 needs 6.2 and 7.1. 7.3 needs 4.1, 4.4, 4.5, 7.1 and 7.2. 7.4 needs ArithmeticTensorPrices §§8.1 and 8.7 and OnlineConvexOptimization §3.2. 7.5 needs 1.4, 4.3, 5.2, 7.1, 7.4 and OnlineConvexOptimization §3.2.

## Layer 8: fees

### 8.1 Fees of products, wires and concatenations

Let P be a price on Site at C, r ∈ ℝ, g a generator with rows R, J ∈ ℝ and φ : R → ℝ. The *fee* is fee_P(r, g, J, φ) = P°(V_J, φ∘pr₁ + s∘pr₂; T), the real hub price with the row scores φ added.

Let K be a field, C a full tariff, P a price on Site at C, r ∈ ℝ, s₀ ⊆ ℝ² finite and u₀ = unit_C(r, s₀).

(1) For nonzero g and h, fee(g ⊗ h, J, φ ⊕ ψ) = fee(g, J, φ) + fee(h, J, ψ), and fee(g + c, J, φ) = fee(g, J, φ) + c.

(2) Wires and concatenations:
- For J > 0 and R nonempty, fee(wire_0, J, φ) = (J + c_C)·ln Σ_x exp(φ(x)/(J + c_C)). For R empty the fee is 0, the real value of −∞.
- For J > 0, nonempty I, nonzero g_i confined to s₀ and s₁ ⊆ s₀, fee(∥_(s₁) g_i, J, φ) ≤ (J + c_C)·ln Σ_i exp(fee(g_i, J, φ)/(J + c_C)) + 10·u₀·ln|I|.

Route.
- (1) comes from Volume/Band.lean, by 4.2(e).
- (2) comes from Volume/Market.lean.
  - The wire has an exact hub price.
  - For the concatenation, the row-scored hub price of a generator is at most the soft sum, at width J + c_C, of the row-scored hub prices of the classes of a label on its entries, plus u₀·ln of the number of classes (4.3(f)).

Route detail: the statements of these lemmas were read.

*Needs:* §§4.2, 4.3, 5.2, 5.3 and 5.4.

Locators: OAI26lib HeckeWeil/T/FeeAPI.lean (fee_prod, fee_shift, fee_wire, fee_concat); instance HeckeWeil/T/Volume/Partition.lean.

*Status:* T2.

**Checks.**

- At J > 0, φ = 0 and |R| = d ≥ 1, fee(wire_0, J, 0) = (J + c_C)·ln d, the hub price of 5.3 at a = 0.
- *J > 0 is needed in the concatenation bound.* At the cold tariff, take one row, one summand g = wire_0 + 1, φ = 0 and s₀ = s₁ = ∅. By (1) and 4.1(b), fee(g, J, 0) = 1, and so is the fee of the concatenation. At J = 1 the bound reads 1 ≤ ln e + 0 = 1, with equality. At J = 0 the quotient by J + c_C = 0 is undefined, and Mathlib's convention x/0 = 0 would turn the bound into the false 1 ≤ 0.

### 8.2 Fees of partitions

(3) Let g be confined to s₀ and l : R → I be seen at 0 on the support, with g full on each l⁻¹(i). Let q : I → ℝ satisfy q(l(x)) > 0 for every row x and Σ_(x∈R) q(l(x)) = 1. Put φ_J = (J + c_C)·ln q(l(·)) and M = Σ_i q(i)·t_P(r, g on l⁻¹(i)). Then:
- M ≤ fee(g, J, φ_J) + 10·u₀·ln|I| for every J > 0;
- for every ε > 0, fee(g, J, φ_J) ≤ M + 10·u₀·ln|I| + ε for all large J.

Route. This is Partition.lean.
- By the bound of 8.1 and its converse for a label seen at 0 and at the hub (Market.lean), the fee is within u₀·ln|I| of the soft sum over the classes of their hub prices plus (J + c_C)·ln q(i).
- That soft sum is a weighted soft maximum of the differences of 7.1(a).
- It is at least M, by Jensen's inequality (Gibbs.lean) with 7.1(a).
- It tends to M as J → ∞, by the expansion of 7.4 (Share.lean).

Route detail: the statements of these lemmas, and the proofs in Partition.lean and Share.lean, were read.

*Needs:* §§7.1, 7.4 and 8.1.

Locators: OAI26lib HeckeWeil/T/FeeAPI.lean (fee_lower, fee_upper); instance HeckeWeil/T/Volume/Partition.lean.

*Status:* T2.

**Checks.**

- *One class.* For |I| = 1, q = 1/|R|, so φ_J = −(J + c_C)·ln|R| and M = v_P(r, g). By 4.2(e), fee(g, J, φ_J) = hub°_P(r, g, J) − (J + c_C)·ln|R|, and the error term is 0. So (3) is 7.1(a) for one price.

### Examples

The fee of a wire (8.1); one class (8.2).

### Dependencies

8.1 needs 4.2, 4.3, 5.2, 5.3 and 5.4. 8.2 needs 7.1, 7.4 and 8.1.

## Layer 9: the Bose measure

### 9.1 Bose densities, occupations and lenses

The definitions of this layer are these.
- *The Bose density.* For real r ≠ 0, β(r) = cosh(r/2)/(8π·r·sinh³(r/2)), and β(0) = 0. β is even, and β(r) = Σ_(n≥1) n²·e^(−nr)/(2πr) for r > 0.
- *Capped densities.* β_0 = β, and β_q(r) = β(r) − q⁴·β(q·r) for integers q ≥ 1.
- *The Bose measure.* B_q is Lebesgue measure on Site with density β_q(‖x‖). The library takes the positive part of β_q; 9.3(a) shows β_q ≥ 0.
- *The limit density.* β*(r) = 1/(πr⁴), and β*(0) = 0.
- *Occupations.* An occupation n ∈ ℕ is *allowed* if q = 0 or n < q. Then Z_q(a) = Σ_(n allowed) e^(−an).
  - For q ≥ 1 this is a finite sum. For q = 0 it converges exactly when a > 0, to 1/(1 − e^(−a)).
  - The library's `tsum` gives 0 when it diverges.
  - m_q(a) and v_q(a) are the mean and the variance of n under the weights e^(−an)/Z_q(a).
- *Frequency units.*
  - σ_q(s, r) = β*(r) if s = 0, and s⁴·β_q(s·r) otherwise.
  - F_(q,s) is Lebesgue measure on Site with density σ_q(s, ‖x‖).
  - The *lens* Λ_(q,s,τ) is Lebesgue measure on ℝ² with density z ↦ σ_q(s, ‖(−τ, z)‖), the *slice*. The *spectrum* is its image under the second coordinate of ℝ².
  - (q, s, τ) is *in scope* if q = 0, s ≥ 0 and τ > 0, or q > 1, s > 0 and τ ≥ 0.
- *Pairs and PL.* A pair (p, b) ∈ Site × ℝ is the affine function x ↦ ⟨p, x⟩ + b. PL is the lattice of functions on Site generated from pairs by max and min, and likewise on every real inner product space.

In Suggested.lean β, β_q, B_q and Z_q are `boseDensity`, `cappedBoseDensity`, `boseMeasure` and `occupationPartition`.

The library has two more copies of the Bose measure, in its pressure and momentum developments, and the manuscript has a third (Definition 3.57). Their relation to B_0 is planned for ArithmeticTensorProductFormulaPartII. Nothing here uses it.

*Needs:* StandardDistributions §1.3; Mathlib `MeasureTheory.Measure.withDensity`, `tsum`.

Locators: OAI26RHE Definition 3.57 (p. 178); OAI26lib HeckeWeil/Prism/Therm.lean, HeckeWeil/Prism/Kernel.lean (scaled, kernel, flux, slice, lens, spectrum, scope, bose, partition, occVar), HeckeWeil/Prism/PL/Basic.lean, HeckeWeil/Prism/PL/Pair.lean.

*Status:* definition.

**Checks.**

- *The series.* At r = 1, cosh(1/2)/(8π·sinh³(1/2)) ≈ 0.317084, and Σ_n n²·e^(−n)/(2π) ≈ 0.317084.
- *Near 0.* β(r) = 1/(πr⁴) − 1/(240π) + O(r²), so β_q is bounded near 0 for q ≥ 1, with limit (q⁴ − 1)/(240π) at 0. At q = 2 and r = 0.01, β_2(r) ≈ 0.019894, against 15/(240π) ≈ 0.019894.
- Z_0(1) ≈ 1.581977, and Z_3(0) = 3.

### 9.2 Integrals of positively homogeneous functions against invariant measures

(i) Let μ be a Borel measure on Site, invariant under every linear isometry of Site, with ∫ ‖x‖ dμ < ∞, and let f be a Borel function on Site that is positively homogeneous of degree 1 and bounded on the unit sphere. Then

∫ f dμ = (∫ ‖x‖ dμ)·∫ f dσ,

where σ is the uniform probability on the unit sphere of Site (StandardDistributions §12.1).

Route. This is the case V = Site of MeanWidthAndCauchyFormulas §3.4, which states it for every finite-dimensional real inner product space V and pushes the measure ‖x‖·μ to the unit sphere. The measures to which 9.5(h) applies it are invariant: γ_Site is (Mathlib `ProbabilityTheory.stdGaussian_map`), and so is every measure with a density ρ(‖x‖) with respect to Lebesgue measure, since Lebesgue measure is invariant under linear isometries (Mathlib `LinearIsometryEquiv.measurePreserving`) and ‖·‖ is. This covers the B_q of 9.1. The library's route averages over the orthogonal group instead (Pupil/Spin.lean).

*Needs:* MeanWidthAndCauchyFormulas §3.4; StandardDistributions §12.1; Mathlib `ProbabilityTheory.stdGaussian_map`, `LinearIsometryEquiv.measurePreserving`, `MeasureTheory.Measure.withDensity`.

Locators: OAI26lib HeckeWeil/Prism/Pupil/Spin.lean (radial_average, on Site).

*Status:* T1.

**Checks.**

- *Gaussian calibration.* For μ = γ_Site and f = ⟨e, x⟩⁺ with ‖e‖ = 1: ∫ f dγ_Site = 1/√(2π) ≈ 0.398942, ∫ ‖x‖ dγ_Site = 2√(2/π) ≈ 1.595769 and ∫ f dσ = 1/4. Indeed 1.595769/4 ≈ 0.398942.
- *Invariance is needed.* For the point mass at a unit vector e of Site, ∫ ⟨e, x⟩⁺ = 1, while the right side is 1·(1/4).

### 9.3 Positivity, scaling, splitting and integrability

The statements hold for all q, s, τ and r, within the domains they name.

(a) Positivity, monotonicity and continuity:
- 0 ≤ σ_q(s, r) ≤ β*(r);
- σ_0(s, ·) is antitone on (0, ∞), and σ_q(s, ·) is continuous on (0, ∞); the assigned value σ_0(s, 0) = 0 lies outside that domain;
- (s, r) ↦ σ_0(s, r) is continuous on {r > 0}, and σ_0(s, r) → β*(r) as s → 0;
- β_q ≥ 0;
- σ_q(s, ·), the densities of F_(q,s), the slices and β_q(‖·‖) are measurable.

(b) Lebesgue measure on Site is the image of the product of Lebesgue measures on ℝ and ℝ². For s > 0, the image of F_(q,s) under x ↦ s·x is s·B_q.

(c) For q ≥ 1, B_q + F_(0,q) = B_0, and F_(q,s) + F_(0,qs) = F_(0,s) for s > 0.

(d) Integrability:
- 1 + ‖x‖ is B_q-integrable on {‖x‖ ≥ r} for r > 0, and on Site if q ≥ 1;
- every f ∈ PL vanishing near 0 is B_q-integrable, and every f ∈ PL is when q ≥ 1.

Route. The instance in HeckeWeil/Prism/Pupil/Kernel.lean collects the files of HeckeWeil/Prism/Pupil and HeckeWeil/Prism/Kernel. In particular:
- β ≤ β* is t³·cosh t ≤ sinh³ t at t = r/2;
- (b) is a change of variables: F_(q,s) has density s⁴·β_q(s‖x‖), and its image under x ↦ s·x has density s·β_q(‖y‖);
- (c) adds densities.

Route detail: the instance and the statements were read.

*Needs:* §9.1.

Locators: OAI26lib HeckeWeil/Prism/KernelAPI.lean, KernelAPI (scaled_nonneg, scaled_le_starBeta, scaled_anti, scaled_cont, scaled_limit, beta_nonneg, volume_site, flux_scale, bose_split, flux_split, bose_integrableOn, bose_integrable, bose_PL0, bose_PL); instance HeckeWeil/Prism/Pupil/Kernel.lean.

*Status:* T2.

**Checks.**

- At r = 1, β(1) ≈ 0.317084 ≤ β*(1) = 1/π ≈ 0.318310.
- *Antitone only on (0, ∞).* σ_0(1, 0) = β(0) = 0, while σ_0(1, 1) = β(1) ≈ 0.317084; and σ_0(1, ·) is even, so it is antitone on no interval around 0. On (0, ∞), β(1) ≈ 0.317084 > β(2) ≈ 0.018914.
- *q = 1.* β_1 = 0, so B_1 = 0, and (c) reads 0 + F_(0,1) = B_0, which holds because F_(0,1) = B_0.

### 9.4 Lenses and spectra

(e) In scope:
- the lens and the spectrum are finite;
- the lens has mass τ^(−2) if s = 0, and s²·v_q(s·τ) otherwise;
- the spectrum has no atoms;
- squares of PL functions on ℝ are integrable for it (bounded ones if s = 0).

For every τ, the spectrum at q = s = 0 has density 1/(2(x² + τ²)^(3/2)).

Route.
- The mass of a slice at height a is ∫_(ℝ²) β_q(√(a² + ‖z‖²)) dz. Polar coordinates in the plane (Mathlib `MeasureTheory.integral_fun_norm_addHaar`) and the substitution r = √(a² + ρ²) turn it into 2π·∫_(|a|)^∞ r·β_q(r) dr. This is v_q(|a|), because v_q has derivative −2πa·β_q(a) and tends to 0 at infinity (Pupil/Occupation.lean, Pupil/Axis.lean).
- The slice computation is the case n = 3 of the radial formula of RadonTransform §6.1: the Radon transform of x ↦ f₀(‖x‖) on ℝ³ at distance |a| from the origin is 2π·∫_(|a|)^∞ r·f₀(r) dr. The polar-coordinate computation above derives this case from Mathlib directly. At q = s = 0 and height τ = 2 both give the lens mass 1/4.
- Scaling by s gives the lens mass.
- The spectrum density at q = s = 0 is ∫ dz₁/(π(τ² + z₁² + x²)²) = 1/(2(x² + τ²)^(3/2)).

Route detail: the statements of these lemmas were read.

*Needs:* §§9.1 and 9.3; Mathlib `MeasureTheory.integral_fun_norm_addHaar`.

Locators: OAI26lib HeckeWeil/Prism/KernelAPI.lean (lens_finite, spectrum_finite, spectrum_integrable, spectrum_star, spectrum_shift, lens_mass).

*Status:* T2.

**Checks.**

- At q = s = 0, the lens mass 2π·∫_0^∞ ρ/(π(τ² + ρ²)²) dρ = 1/τ² agrees with the integral of the spectrum density, ∫ dx/(2(x² + τ²)^(3/2)) = 1/τ².
- *q = 0, s = 1.* The lens mass is v_0(τ) = e^(−τ)/(1 − e^(−τ))² = 1/(4·sinh²(τ/2)), which is ≈ 0.920674 at τ = 1.
- *Boundedness is needed at s = 0.* At q = s = 0 and τ = 1, the PL function f(x) = x gives ∫_(−M)^M x²/(2(x² + 1)^(3/2)) dx = asinh(M) − M/√(1 + M²), ≈ 0.174267 at M = 1 and ≈ 4.298392 at M = 100, which is unbounded in M. The bounded f = 1 gives the finite mass 1.

### 9.5 Hinge integrals and homogeneous integrals

(f) For u ∈ Site and a > 0, or for q ≥ 1 and a ≥ 0: ∫ (⟨u, x⟩ − a)⁺ dB_q(x) = ‖u‖·ln Z_q(a/‖u‖). Both sides are 0 at u = 0.

(g) Z_0(a) = 1/(1 − e^(−a)) for a > 0, and Z_q(0) = q for q ≥ 1.

(h) For q ≥ 1 and every Borel function f on Site that is positively homogeneous of degree 1 and bounded on the unit sphere, ∫ f dB_q = √(2π)·(∫ f dγ_Site)·ln q. Every positively homogeneous f ∈ PL is such a function.

In Suggested.lean (f) and (h) are `integral_hinge_boseMeasure` and `integral_boseMeasure_of_homogeneous`.

Route.
- (f):
  - ln Z_q has derivative −m_q, m_q has derivative −v_q, and v_q has derivative −2πa·β_q(a) (Pupil/Occupation.lean). For q = 0 these are the cumulants of the geometric law (StandardDistributions §1.3). The capped case is the same finite computation.
  - The slice at height a has mass v_q(a) (9.4).
  - The half-space {⟨e, x⟩ > a} has mass m_q(a), in every direction e by a reflection (Pupil/Hinge.lean).
  - The hinge integral is the integral of half-space masses (the layer-cake formula). Finally, (⟨u, x⟩ − a)⁺ = ‖u‖·(⟨u/‖u‖, x⟩ − a/‖u‖)⁺.
- (g) is the geometric series, and the count of the q allowed occupations at a = 0.
- (h):
  - Apply 9.2 to μ = B_q, which has a radial density and a finite first moment for q ≥ 1 by 9.3(d), and to μ = γ_Site, whose first moment is 2√(2/π). Both are invariant under the linear isometries of Site, and f is integrable for both, since |f(x)| ≤ M·‖x‖ with M its bound on the sphere.
  - Calibrate at f = ⟨e, x⟩⁺. By (f) and (g), ∫ f dB_q = ln Z_q(0) = ln q, and ∫ f dσ = 1/4 on the sphere of Site. So ∫ ‖x‖ dB_q = 4·ln q.
  - Then ∫ f dB_q = 4·ln q·∫ f dσ = (4/(2√(2/π)))·ln q·∫ f dγ_Site = √(2π)·ln q·∫ f dγ_Site.

  The library's route of (h) averages over the orthogonal group (Pupil/Spin.lean).

Route detail: the instance and the statements were read, with the proofs of Pupil/Spin.lean. The route of (h) given here is complete from (f), (g), 9.2 and 9.3(d).

*Needs:* §§9.1–9.4; StandardDistributions §§1.3 and 10.4.

Locators: OAI26lib HeckeWeil/Prism/KernelAPI.lean (bose_hinge, partition_full, partition_zero, bose_hom); instance HeckeWeil/Prism/Pupil/Kernel.lean.

*Status:* T2.

**Checks.**

- *Projection.* On a unit direction, B_0 projects to the density Σ_n n·e^(−n|t|) = 1/(4·sinh²(t/2)) off 0. Then ∫_a^∞ (t − a)·Σ_n n·e^(−nt) dt = Σ_n e^(−na)/n = ln Z_0(a), as (f) says. At a = 1 both sides are ≈ 0.458675.
- *(h) at q = 2.* ∫ ‖x‖ dB_2 = 4·ln 2 ≈ 2.772589.
- *A homogeneous function outside PL.* For f(x) = x₁²/‖x‖ (and f(0) = 0), ∫ f dσ = 1/3, so ∫ f dB_2 = (4/3)·ln 2 ≈ 0.924196. On the Gaussian side ∫ f dγ_Site = 2√(2/π)/3 ≈ 0.531923, and √(2π)·0.531923·ln 2 ≈ 0.924196. The radial integral 4π·∫ r³·β_2(r) dr, computed directly, is ≈ 2.772589.
- *The hypothesis a > 0 at q = 0 is needed.* ∫ ⟨e, x⟩⁺ dB_0 = ∞, since β(r)·r³ ~ 1/(πr) near 0. The library's tsum gives Z_0(0) = 0, a junk value.
- *The formula of (g) needs a > 0.* At a = −ln 2 the terms of Z_0(a) are 2ⁿ, so the series diverges and the library's tsum gives Z_0(−ln 2) = 0, while 1/(1 − e^(ln 2)) = −1. At a = ln 2 both sides are 2.

### Examples

The projection of B_0 to a line (9.5); Gaussian calibration (9.2); the lens at q = s = 0 (9.4).

### Dependencies

9.1 needs StandardDistributions §1.3. 9.2 needs MeanWidthAndCauchyFormulas §3.4 and StandardDistributions §12.1. 9.3 needs 9.1. 9.4 needs 9.1 and 9.3. 9.5 needs 9.1–9.4 and StandardDistributions §§1.3 and 10.4.

## Layer 10: features and their prices

Throughout this layer, C is a nonarchimedean tariff on K, and ω(x) = −λ·ln|x| is the valuation in price units.

### 10.1 Features

(a) A *feature* on a set S of points with values in a set A consists of:
- a set X of *words*, possibly infinite, with a separating view on S;
- a score s for that view;
- values X → A.

The operations are:
- F + c, with the score shifted;
- f_*F, for f : S → S′;
- the pull-back along an injection of words;
- the cut to a set of words;
- pure(α), with one word, value α and score 0;
- atom_p(s, φ), whose words are seen entirely at p;
- F·G, on pairs of words, with the product view, scores added and values multiplied; its unit is pure(1), and finite products are defined likewise;
- F with new values or a new score;
- the face of a score w, which keeps the values where w = 0;
- GHZ_u(s), with words I, every point of a finite nonempty u seeing the word, scores s and values 1.

On Site, the *multiplexed sum* F ⊕_t G tagged at a finite set t ⊆ Site lives on X ⊔ Y. In it, the points of supp F ∪ supp G ∪ {0} ∪ t see the side and that side's data.

For a K-valued feature F on S and a price P at C on S at W, the *price* P̂(F) is the supremum, over finite boxes B of the words, of P(view, s; values on B). It is taken in [−∞, ∞] with Mathlib's conventions on `EReal`: −∞ + ∞ = −∞ and 0·∞ = 0.

*Needs:* §§3.1–3.3; Mathlib `EReal`.

Locators: OAI26lib HeckeWeil/Prism/Feature.lean (Feature and its operations, sale, Feat, Quiet), HeckeWeil/Prism/Mux.lean (mux), HeckeWeil/Prism/Ghz.lean (ghz).

*Status:* definition.

**Checks.**

- P̂(pure 1) = λ·ln 1 = 0.
- For a finite set of words, X itself is a box, so the supremum is attained at B = X by 4.2(d).

### 10.2 Matching and routes

(b) F and G *match* along f : I → X_F and g : I → X_G if four conditions hold:
- f(i) ~_p f(j) iff g(i) ~_p g(j) at every point p;
- the ranges contain the words of nonzero value;
- the values agree;
- the scores agree where the value is nonzero.

A *route* from F to G with fee φ at a point p, along f, g and c : I → K, requires:
- f is injective;
- every word x of F of nonzero value such that, at every point b, some f(i), which may depend on b, has the data of x at b, is some f(i);
- f(i) ~_b f(j) implies g(i) ~_b g(j) at every b;
- f(i) ~_p f(j) implies c(i) = c(j);
- for every word y of G, finitely many i have g(i) = y, c(i) ≠ 0 and F(f(i)) ≠ 0, and G(y) = Σ_(g(i)=y) c(i)·F(f(i));
- s_G(g(i)) ≤ s_F(f(i)) + ω(c(i)) + φ whenever c(i) ≠ 0 ≠ F(f(i)).

*Needs:* §10.1.

Locators: OAI26lib HeckeWeil/Prism/FeatureAPI.lean (shade, MatchFeatures, Routes, face, rescore).

*Status:* definition.

**Checks.**

- The identity maps match every feature with itself. The identity route with c = 1 has fee 0.
- *The cover clause is asked point by point.* Take the cut price of 2.3 on S = {a, b} across {a}, with g = 1, at the cold tariff; F with words {0, 1}², a seeing the first letter and b the second, score 0 and values 1; G = F cut to {00, 11}; and the inclusion f, the identity of {00, 11} and c ≡ 1. The word 01 has the data of 00 at a and of 11 at b, so the cover clause asks it to be some f(i), and this is no route. Asked of one f(i) at all points, the clause would hold, since by separation that f(i) is the word itself, and 10.3(2) would fail: every box of a power of F's view is the product of its two projections, so P̂(F) = 0, while the box {00, 11} of G gives P̂(G) ≥ ln 2, the logarithm of the rank of the 2 × 2 identity matrix.

### 10.3 Laws of feature prices

Let P be a price at C on a set S at a width function W. Statements (1)–(3) hold at every (S, W); statement (4) is on Site at w.

(1) Basic values:
- For finitely many words, P̂(F) = P(view, s; values).
- P̂(F) = −∞ exactly when all values vanish, and P̂(pure 1) = 0.
- P̂(F + c) = P̂(F) + c.
- P̂(F·G) = P̂(F) + P̂(G), and likewise for finite products.
- P̂(atom_p(s, φ)) = sup over i with φ(i) ≠ 0 of s(i) − ω(φ(i)).

(2) Matching features have equal prices. Along a route with fee φ, P̂(G) ≤ P̂(F) + φ. Faces (w a score ≥ 0 on the words of nonzero value) and cuts to boxes do not raise P̂.

(3) If the view of F has support in a nonempty finite u ⊆ S and its values are Σ_(i∈I) φ_i over a finite set I, then P̂(F) ≤ sup_i P̂(F with values φ_i) + W(u)·ln|I|.

(4) On Site, let F be a feature on any set S′ of points with score a·s₁ + b·s₂, where s₁ and s₂ are scores, a, b ≥ 0 and a + b = 1. For f, f′ : S′ → Site, P̂((a·f + b·f′)_*F) ≤ a·P̂(f_*(F rescored s₁)) + b·P̂(f′_*(F rescored s₂)).

Route. The instance in HeckeWeil/Prism/Sale/Proof.lean, built from the width rules and Layer 4, takes each law from HeckeWeil/Prism/Sale.
- A finite set of words lies in a finite box. The box it generates consists of the words that share, at every point, a class with some word of the set. By separation, it injects into the finite product, over the finitely many points of the support, of the classes met by the set there (Sale/Basic.lean). So P̂ of a finite feature is its scored price (Sale/Mount.lean).
- The other laws are rules of Layer 4, applied box by box and passed to the supremum (Sale/Mount.lean, Sale/Laws.lean, Sale/Routes.lean):
  - 4.2(e) for products;
  - 4.1(b) for atoms;
  - 4.3(f) for sums;
  - 4.4(h) for chords;
  - 4.5(j) for routes.

Route detail: the instance and the statements of these lemmas were read.

*Needs:* §§4.1–4.5 and 10.2.

Locators: OAI26lib HeckeWeil/Prism/FeatureAPI.lean (SaleRules, SaleAPI); instance HeckeWeil/Prism/Sale/Proof.lean.

*Status:* T2.

**Checks.**

- *Atoms at the cold tariff.* ω = 0 on K^×, so P̂(atom_p(s, φ)) is the supremum, in [−∞, ∞], of the scores at words of nonzero value. It need not be attained: for words n ∈ ℕ with values 1 and scores −1/(n + 1), P̂ = 0, while every word has a negative score.
- *The sum bound is attained.* For GHZ_u(0) on a nonempty finite I with W(u) = 1, P̂ = ln|I| (10.4), which equals sup_i P̂(single word) + W(u)·ln|I| = 0 + ln|I|.
- *A generated box is not a product of classes.* In the view of {00, 01, 10} of 2.2, the box generated by {01, 10} is all three words: 00 shares its first letter with 01 and its second with 10. The classes met give 2·2 = 4 tuples, and 11 is not a word. The map to tuples is injective, not onto.

### 10.4 GHZ features and multiplexed sums

These clauses are derived from 10.3, 4.3 and 7.4.
- P̂(GHZ_u(s)) = soft_(W(u))(s) for finite I.
- For nonempty countable I with W(u) > 0 and Σ_i e^(s_i/W(u)) = v < ∞, P̂(GHZ_u(s)) = W(u)·ln v. For I = ∅ the feature has no words, and P̂(GHZ_u(s)) = −∞ by 10.3(1).
- On Site, let F and G be features seen only in a finite u ∋ 0 with w(u) > 0, and form their multiplexed sum tagged at that same u. Then e^(P̂(F ⊕_u G)/w(u)) = e^(P̂(F)/w(u)) + e^(P̂(G)/w(u)).

Route.
- The finite GHZ value is 4.3(f) for copies_u. The countable one is the supremum over finite boxes, by 7.4 (Prism/Ghz.lean).
- The points that see the side of F ⊕_u G are supp F ∪ supp G ∪ {0} ∪ u = u. So F ⊕_u G is a block family on u, and 4.3(f) applies (Prism/Sale/Mux.lean).

Route detail: the statements were read.

*Needs:* §§4.3, 7.4 and 10.3.

Locators: OAI26lib HeckeWeil/Prism/Ghz.lean, HeckeWeil/Prism/Sale/Mux.lean.

*Status:* T2.

**Checks.**

- For I = {1, 2}, s = (0, 0) and W(u) = 1, P̂(GHZ_u(s)) = ln 2 ≈ 0.693147.
- For s_i = −i (i ∈ ℕ) and W(u) = 1, it is ≈ 0.458675 (7.4).
- *The tag is u.* Take F = G = pure(1), u = {0, e} with ‖e‖ = 1 (so w(u) = 1, by 1.3), at any nonarchimedean tariff. Then F ⊕_u G is GHZ_u(0) on two words, of price ln 2, and e^(ln 2) = 2 = e^0 + e^0. Tagged at ∅ instead, only 0 sees the side: the sum is an atom at 0 with two words of score 0 and value 1, of price 0 by 10.3(1), and e^0 = 1 ≠ 2, although that sum is also seen only in u.

### Examples

GHZ features (10.4); atoms at the cold tariff (10.3).

### Dependencies

10.1 needs 3.1–3.3. 10.2 needs 10.1. 10.3 needs 4.1–4.5 and 10.2. 10.4 needs 4.3, 7.4 and 10.3.

## Layer 11: test profiles, taps, masks and reads

Throughout this layer, P is a price on Site at a nonarchimedean tariff C, and A is a commutative K-algebra.

### 11.1 Test contexts and test profiles

(a) A *test context* is a feature with values K-linear maps A → K.
- The *test profile* prof(G) of a feature G with values in A is the function F ↦ P̂(F applied to G) on test contexts. F applied to G has as words the pairs of words, and as value at (x, y) the value f_x(G(y)).
- Test profiles are ordered pointwise. With prof(G)·prof(G′) = prof(G·G′) and unit prof(pure 1), they form a commutative ordered monoid.
- [c] = prof(pure(1) + c), so that (x·[c])(F) = x(F) + c.
- For a feature F with values linear maps A → B, F∘x is the profile of F applied to a representative of x.
- For an algebra map f : A → B, f_*x is the profile of a representative with values mapped by f.

*Needs:* §10.3.

Locators: OAI26lib HeckeWeil/Prism/Bell.lean (Feature.onF, run, Bell, bell, eval, cash, via, through, send).

*Status:* definition. The monoid structure is the library's (Bell.lean).

**Checks.**

- (x·[c])·[d] = x·[c + d], since P̂ is additive under products and shifts (10.3(1)).

### 11.2 Taps, masks, packets and banks

(b) The objects are these.
- *Taps.* The tap of y ∈ A at a pair p = (p₀, b) has words n ∈ ℕ seen at p₀, score n·b and value yⁿ. tap(y, p) is its test profile.
- *Masks.* A mask m consists of a main pair and branch pairs p_1, …, p_k.
  - m is *good* if the main intercept is strictly below every branch intercept.
  - Its *profile* is the minimum of its k + 1 affine functions.
  - Its words are the d : {∗, 1, …, k} → ℕ. The main point sees |d| = Σ d, and the point of p_i sees d(i).
  - The score of d is |d|·(main intercept) − Σ_i d(i)·(intercept of p_i), and its value is multinomial(d)·y^(d(∗)).
  - N(m) = ∫ (main − profile) dB_0.
  - packet(m, y) is the test profile of this feature shifted by −N(m).
  - The tap mask of p has no branch.
- *Banks.* A bank b is a finite family of masks, good if all of them are.
  - packet(b, y) is the test profile of the product of their shifted features.
  - raise_b(f) = max(f, the profiles of its masks).
  - b is below c if every main intercept is < c.

*Needs:* §§9.1 and 11.1; Mathlib `Nat.multinomial`.

Locators: OAI26RHE Definitions 3.55 and 3.56 (p. 177); OAI26lib HeckeWeil/Prism/Mask.lean (Mask, Good, tap, Data, total, raster, cellScore, raw, profile, normer, play, packet, Bank, raise, Below, tapFeat).

*Status:* definition.

**Checks.**

- For the tap mask of p, the profile is p, N = ∫ (p − p) dB_0 = 0, and the words are the d(∗) ∈ ℕ with score d(∗)·b and value y^(d(∗)). This is the tap defined above.

### 11.3 Muting and reads

(c) x *mutes* y to f if some good mask m of profile f has x·packet(m, y) = x. The relation "x reads y to f" is the least relation that contains muting and is closed under these rules:
- a read to g gives a read to every f ≤ g;
- 0 is read to every f;
- reads of y to f and to g give a read to max(f, g);
- a read of y gives a read of −y to the same f;
- a read of y to f gives a read of a·y to f + c whenever a ≠ 0 implies c ≤ ω(a);
- reads of y and z to f give a read of y + z to f;
- reads of y to f and of z to g give a read of y·z to every k ∈ PL with k(x + x′) ≤ f(x) + g(x′).

*Needs:* §11.2.

Locators: OAI26RHE Definitions 3.60 (p. 181) and 3.61 (p. 182); OAI26lib HeckeWeil/Prism/Mask.lean (Mute, Read), HeckeWeil/Prism/Sensor.lean (ValGE, Infers).

*Status:* definition.

**Checks.**

- *The sign of ω.* At the 3-adic tariff with λ = 1, ω(3) = −ln|3|₃ = ln 3 ≈ 1.098612 and ω(1/3) = −ln 3. So a read of y to f gives a read of 3y to f + ln 3 and one of y/3 to f − ln 3.
  - This matches taps. The word n of the tap of 3y at (p₀, b) has value 3ⁿ·yⁿ and score n·b. For every test context F, the identity maps of words with c = 3^(−n) on the words (x, n), and with c = 3ⁿ, are routes of 10.2 at p₀ of fee 0, both ways, between F applied to this tap feature and F applied to that of y at (p₀, b − ln 3): the values of F are linear, and λ·ln|3^(∓n)|₃ = ±n·ln 3 balances the scores. So tap(3y, (p₀, b)) = tap(y, (p₀, b − ln 3)) by 10.3(2), and by 11.6(3) a read of y to (p₀, b − ln 3) gives a read of 3y to (p₀, b).
  - With the opposite sign, ω(x) = λ·ln|x|, the rule would give 3y only the profile f − ln 3. At the cold tariff ω(a) = 0 for every a ≠ 0, and scaling by a nonzero scalar keeps the profile.

### 11.4 Root extraction and the Bose excess

(d) For pairs r_i = (z_i, b_i), with i in a finite set I, the *root extraction* is a feature of K-linear maps A[X_i : i ∈ I] → A. Its words are the d : I → ℕ, with d(i) seen at z_i. The score of d is −Σ_i d(i)·b_i, and its value is "the coefficient of Π_i X_i^(d(i))".

The *Bose excess* of f, g ∈ PL is ex(f, g) = ∫ (f − g)⁺ dB_0.

*Needs:* §§9.1 and 11.1.

Locators: OAI26lib HeckeWeil/Prism/MaskAPI.lean (roots, excess).

*Status:* definition.

**Checks.**

- ex(f, f) = 0.
- For f = ⟨e, x⟩ − a and g = 0 with ‖e‖ = 1 and a > 0, ex(f, g) = ln Z_0(a) (9.5(f)), which is ≈ 0.458675 at a = 1.

### 11.5 Determination of a measure by its hinge integrals

(6) Let μ be an s-finite Borel measure on Site with no mass at 0. Suppose that for all x ∈ Site and a > 0 the hinge k ↦ (⟨x, k⟩ − a)⁺ is μ-integrable, with the same integral as for B_0. Then μ = B_0.

In Suggested.lean this is `eq_boseMeasure_zero_of_integral_hinge_eq`.

Route.
1. *B_0 satisfies the hypotheses.* B_0 is s-finite, as Lebesgue measure with a density, and has no mass at 0. For a > 0 the hinge (⟨x, k⟩ − a)⁺ is a function of PL that vanishes near 0, so it is B_0-integrable (9.3(d)). Its integral is f(x, a) = ‖x‖·ln Z_0(a/‖x‖), and 0 at x = 0 (9.5(f)).
2. *Integrability in a.* By 9.5(g), ln Z_0(b) = −ln(1 − e^(−b)) = Σ_(n≥1) e^(−nb)/n for b > 0. So for x ≠ 0, substituting a = ‖x‖·b, ∫_0^∞ f(x, a) da = ‖x‖²·Σ_n 1/n² = ‖x‖²·π²/6 < ∞.
3. *Determination.* Site is a separable real Hilbert space, and (7) below, applied with μ′ = B_0, gives μ = B_0.

(7) Let H be a separable real Hilbert space, and μ, μ′ s-finite Borel measures on H with μ{0} = μ′{0} = 0. Suppose that for every x ∈ H and a > 0 the hinge k ↦ (⟨x, k⟩ − a)⁺ is integrable for μ and for μ′, with a common integral f(x, a), and that a ↦ f(x, a) is integrable on (0, ∞) for every x. Then μ = μ′. On H = ℝ the hypotheses hold for every measure ν with ν{0} = 0 and ∫ k² dν(k) < ∞, since (x·k − a)⁺ ≤ x²k²/a for a > 0.

In Suggested.lean this is `measure_eq_of_integral_hinge_eq`.

Route of (7).
1. *Projections.* Fix x, and let ρ_x be the image of μ under k ↦ ⟨x, k⟩, restricted to (0, ∞).
   - By the layer-cake formula (Mathlib `MeasureTheory.lintegral_comp_eq_lintegral_meas_lt_mul`), f(x, a) = ∫_a^∞ ρ_x((t, ∞)) dt for a > 0. Since f(x, a) < ∞ and t ↦ ρ_x((t, ∞)) is nonincreasing, ρ_x((t, ∞)) is finite for t > 0; it is right-continuous in t.
   - So ρ_x((t, ∞)) is the right derivative of −f(x, ·) at t > 0. Hence f determines ρ_x on (0, ∞), and with −x in place of x, the image of μ under ⟨x, ·⟩ on ℝ ∖ {0}.
2. *Second moments.* By Tonelli's theorem and ∫_0^∞ (t − a)⁺ da = (t⁺)²/2, ∫_0^∞ f(x, a) da = ∫ (⟨x, k⟩⁺)²/2 dμ(k). With −x in place of x, ∫ ⟨x, k⟩² dμ(k) < ∞ for every x.
3. *A Fourier transform.* Put ψ(y) = ∫ (e^(i⟨y,k⟩) − 1 − i⟨y, k⟩) dμ(k).
   - The integrand is bounded by ⟨y, k⟩²/2, and it vanishes where ⟨y, k⟩ = 0. So ψ(y) depends only on the image of μ under ⟨y, ·⟩ off 0, which step 1 determines.
   - Hence μ and μ′ have the same ψ.
4. *Second differences.* ψ(y) − (ψ(y + z) + ψ(y − z))/2 = ∫ e^(i⟨y,k⟩)·(1 − cos⟨z, k⟩) dμ(k), the constant and linear terms cancelling.
   - This is the characteristic function of μ_z = (1 − cos⟨z, ·⟩)·μ, a finite measure since 1 − cos θ ≤ θ²/2 and step 2 applies.
   - So μ_z = μ′_z for every z (Mathlib `MeasureTheory.Measure.ext_of_charFun`, for finite measures on a complete second-countable real inner product space).
5. *Covering.* Choose a countable dense D₀ ⊆ H, and take z among the rational multiples of elements of D₀.
   - For every k ≠ 0, some d ∈ D₀ has ⟨d, k⟩ > 0, and some rational q > 0 has q·⟨d, k⟩ ∈ (0, 2π). So the open sets {1 − cos⟨z, ·⟩ > 0}, countably many, cover H ∖ {0}.
   - On each of them μ = μ′, by dividing μ_z = μ′_z by the density (Mathlib `MeasureTheory.Measure.withDensity`).
   - Hence μ = μ′ on H ∖ {0}, and both have no mass at 0.

(7) is a general fact of measure theory that the route of (6) needs and no roadmap in the tree states. On the line, step 1 alone gives it, with x = ±1 and with no integrability in a; its substance, steps 2–5, lies in several dimensions. So it does not belong to InfinitelyDivisibleLawsAndTriangularArrays, whose laws and Lévy measures are on ℝ, and it is stated here, on every separable real Hilbert space.

*Needs:* §§9.1, 9.3 and 9.5; Mathlib `MeasureTheory.lintegral_comp_eq_lintegral_meas_lt_mul`, `MeasureTheory.Measure.ext_of_charFun`, `MeasureTheory.Measure.withDensity`.

Locators: OAI26RHE, the paragraph "One row and one tap" after Definition 3.57 (p. 179), which states the determination off zero for the measure of that definition; OAI26lib HeckeWeil/Prism/Root/Unique.lean (unique: the determination of B_0 on Site).

*Status:* T1.

**Checks.**

- *B_0 satisfies the hypotheses.* For ‖x‖ = 1, f(x, a) = ln Z_0(a) by 9.5(f), and ∫_0^∞ ln Z_0(a) da = Σ_n 1/n² = π²/6 ≈ 1.644934. Since ∫_0^∞ (t − a)⁺ da = (t⁺)²/2, this gives ∫ (⟨x, k⟩⁺)² dB_0 = π²/3. This agrees with the projected density of 9.5: ∫_0^∞ t²·Σ_n n·e^(−nt) dt = 2·Σ_n 1/n² = π²/3.
- *No mass at 0 is needed.* μ and μ + δ_0 have the same hinge integrals for a > 0.
- *The line.* On H = ℝ, let ν(dk) = e^(−k)·k⁻¹ dk on (0, ∞), the Lévy measure of the exponential law of mean 1. Then f(−1, a) = 0, and f(1, 1) = ∫_1^∞ (k − 1)·e^(−k)·k⁻¹ dk = e^(−1) − E₁(1) ≈ 0.148496, where E₁(t) = ∫_t^∞ e^(−s)·s⁻¹ ds = ν((t, ∞)) and E₁(1) ≈ 0.219384. This is also ∫_1^∞ ν((t, ∞)) dt, as in step 1, and the right derivative of −f(1, ·) at 1 is ν((1, ∞)) = E₁(1). Moreover ∫_0^∞ f(1, a) da = ∫ k²/2 dν = 1/2, half the variance of the law, as in step 2.
- *Integrability in a on the line.* For ν(dk) = k^(−5/2) dk on (1, ∞), f(1, 1) = ∫_1^∞ (k − 1)·k^(−5/2) dk = 2 − 2/3 = 4/3, but ∫_0^∞ f(1, a) da = ∫ k²/2 dν = ∞. So ν fails the last hypothesis of (7), although on the line step 1 still determines it off 0 from its hinges.

### 11.6 Reads and packets

Let K be a field, C nonarchimedean, P a price on Site at C, A a commutative K-algebra, m a mask, b a bank, x a test profile, y ∈ A and p a pair.

(1) Taps and packets:
- packet(tap mask of p, y) = tap(y, p);
- 1 ≤ tap(y, p), and 1 ≤ packet(m, y) and 1 ≤ packet(b, y) for m and b good;
- packet(m, y) reads y to the profile of m (m good), and tap(y, p) reads y to p.

(2) A read by x persists in x·x′. For an algebra map g : A → B, g_*packet(m, y) = packet(m, g(y)), and a read of y to f by x gives a read of g(y) to f by g_*x.

(3) Let m be good.
- If x reads y to f and the main intercept of m is < f(0), then x·packet(m, y) ≤ x·[ex(profile m, f)].
- If x reads y to the profile of m, then x·packet(m, y) = x.
- For every pair p: if x reads y to p, then x·tap(y, p) = x; and if x·tap(y, p) ≤ x, then x reads y to p.

(4) Let b be good and x read y to f.
- If b is below f(0), then x·packet(b, y) ≤ x·[ex(raise_b f, f)].
- x·packet(b, y) reads y to raise_b(f).
- If x reads y to the profile of every mask of b, then x·packet(b, y) = x.

Route. The instance in HeckeWeil/Prism/Mask/Proof.lean, built from the width rules and Layers 4, 9 and 10, takes:
- (1) and (2) from Mask.lean and Sensor.lean;
- (3) and (4) from HeckeWeil/Prism/Shot. These are the soundness of reads, and the bills of banks in Shot/Bank.lean.

Route detail: read by statements only.

*Needs:* §§9.5, 10.4, 11.3 and 11.4.

Locators: OAI26RHE Definitions 3.55, 3.56, 3.60, 3.61 and the paragraph "Mask comparison" after them (pp. 177–182), stated there for pressures of arrays over many copies, with masks whose clauses are maxima of several pairs; OAI26lib HeckeWeil/Prism/MaskAPI.lean (MaskRules, MaskAPI); instance HeckeWeil/Prism/Mask/Proof.lean.

*Status:* T2.

**Checks.**

- The first clause of (1) is a check of the definitions. The tap mask of p has N = 0, and its feature is the tap at p (11.2).
- *Taps are idempotent.* By (1), tap(y, p) reads y to p. So (3) with x = tap(y, p) gives tap(y, p)·tap(y, p) = tap(y, p).

### 11.7 Root extraction of packets

(5) Let ρ be the root extraction of the pairs (r_i).
- ρ∘(x·tap(X_i, r_i)) = ρ∘x.
- For good banks b_i, each below the intercept of r_i, ρ∘(Π_i packet(b_i, X_i)) = [Σ_i ex(raise_(b_i)(r_i), r_i)].

Route. This comes from HeckeWeil/Prism/Root. Its core is the one-row formula (Root/Scalar.lean): one variable tapped at finitely many pairs a_i under a top pair c costs ∫ (max_i a_i − c) dB_0. Here c is a top pair when two conditions hold: c is one of the a_i, and every a_i other than c has intercept strictly below that of c. Then max_i a_i − c vanishes near 0, so the integral is finite by 9.3(d). That formula rests on:
- one tap (Root/Regular.lean), by the GHZ value of 10.4 and 9.5(f), (g);
- translates of hinges (Root/Extrusion.lean, Root/Box.lean);
- a squeeze between differences of hinge sums (Root/Sandwich.lean). The squeeze uses the extension of positive functionals on cones (Mathlib `riesz_extension`), the Riesz–Markov–Kakutani representation (Mathlib `RealRMK.rieszMeasure`) and the determination of B_0 by its hinge integrals, 11.5 (Root/Unique.lean).

The manuscript's basis formula for one row and several taps is this statement, there with the measure of its Definition 3.57.

Route detail: read by statements only.

*Needs:* §§9.3, 9.5, 10.4, 11.4, 11.5 and 11.6; Mathlib `riesz_extension`, `RealRMK.rieszMeasure`.

Locators: OAI26lib HeckeWeil/Prism/MaskAPI.lean (roots, excess, MaskAPI); HeckeWeil/Prism/Root/Scalar.lean, HeckeWeil/Prism/Root/Unique.lean; instance HeckeWeil/Prism/Mask/Proof.lean.

*Status:* T2.

**Checks.**

- With no banks, the product is 1 and the excess sum is empty: ρ∘1 = [0].
- *One tap mask.* With b_i the tap mask of r_i, packet(b_i, X_i) = tap(X_i, r_i) (11.2), so the first statement at x = 1 gives ρ∘(Π_i tap(X_i, r_i)) = ρ∘1 = [0]. This bank is not below the intercept of r_i, since its main intercept is that intercept, so the second statement does not apply; its right side would still be [0], as raise_(b_i)(r_i) = r_i and ex(r_i, r_i) = 0.
- *Top pairs in the one-row formula.* Let c = (0, 0) and ‖e‖ = 1. For the pairs c and (e, −1), c is a top pair, the integrand is (⟨e, x⟩ − 1)⁺, zero near 0, and the integral is ln Z_0(1) ≈ 0.458675 (9.5(f)). For the pairs c and (e, 0), c has the largest intercept but ties with a different pair; the integrand ⟨e, x⟩⁺ has infinite B_0-integral (9.5, Checks). For the single pair (e, −1), the pair c of larger intercept is not among the pairs; the integrand is −1 at 0 and is not B_0-integrable near 0.

### Examples

The tap mask (11.2); the Bose excess of a hinge (11.4); B_0 and its hinge integrals (11.5).

### Dependencies

11.1 needs 10.3. 11.2 needs 9.1 and 11.1. 11.3 needs 11.2. 11.4 needs 9.1 and 11.1. 11.5 needs 9.1, 9.3 and 9.5. 11.6 needs 9.5, 10.4, 11.3 and 11.4. 11.7 needs 9.3, 9.5, 10.4, 11.4, 11.5 and 11.6.

## Layer 12: the limit of the Bose density

### 12.1 A weighted bound on the Bose density near its Gaussian limit

For an integer d ≥ 1, put:
- L = ln d, D = 2·ln(2 + L), δ = L + D, ν = e^(−D), and ℓ = d·ln(1/(1 − e^(−δ)));
- for p = (p₁, p₂) ∈ ℝ × ℝ², ‖p‖ = max(|p₁|, ‖p₂‖) and x(p) = (−δ − p₁, √δ·p₂) ∈ Site;
- cone(p) = δ·e^(ℓ+δ)·β(‖x(p)‖) and ideal(p) = e^(−(p₁ + ‖p₂‖²/2))/(2π).

For every d ≥ 1 and every p with p₁ ≥ 0,

(1 + ‖p‖)⁵·δ·|cone(p) − ideal(p)| ≤ 32·e²·7!/(2π) ≈ 189666.05.

In Suggested.lean this is `boseDensity_bound`, with ‖x(p)‖ written out as ((δ + p₁)² + δ‖p₂‖²)^(1/2).

Route.
1. With z = e^(−r), cosh(r/2) = e^(r/2)(1 + z)/2 and sinh(r/2) = e^(r/2)(1 − z)/2. So β(r) = e^(−r)·τ(e^(−r))/(2πr), where τ(z) = (1 + z)/(1 − z)³.
2. Let u = ‖x(p)‖ − δ and U = p₁ + ‖p₂‖²/2.
   - From ‖x(p)‖² = (δ + p₁)² + δ‖p₂‖² we get 2δ(U − u) = u² − p₁².
   - Since ‖x(p)‖ ≥ δ + p₁, p₁ ≤ u. So 0 ≤ u ≤ U, and δ(U − u) ≤ u².
   - Moreover ‖p₂‖² ≤ 2u + u²/δ ≤ (1 + u)², so ‖p‖ ≤ 1 + u. This uses δ ≥ 1, from step 3.
3. The constants:
   - D ≥ 2·ln 2 ≥ 1, so δ ≥ 1; and ν = (2 + L)^(−2) ≤ 1/4.
   - δν ≤ 1, since L + 2·ln(2 + L) ≤ 3L + 2 ≤ (2 + L)².
   - d·e^(−δ) = ν, so e^(−δ) ≤ ν.
   - −ln(1 − z) ≤ 2z for 0 ≤ z ≤ 1/2, so 0 ≤ ℓ ≤ 2ν ≤ 1/2.
   - So 1 ≤ e^ℓ ≤ 1/(1 − ℓ) ≤ 1 + 4ν. Here e^(−ℓ) ≥ 1 − ℓ (Mathlib `Real.add_one_le_exp`), and 1/(1 − y) ≤ 1 + 2y for 0 ≤ y ≤ 1/2.
4. For 0 ≤ z ≤ ν:
   - τ(z) ≥ 1. Since τ is convex and τ(1/4) = 80/27 < 3, τ(z) ≤ 1 + 8ν.
   - So 1 ≤ e^ℓ·τ(z) ≤ (1 + 4ν)(1 + 8ν) ≤ 1 + 32ν.
   - Put a = (δ/‖x(p)‖)·e^ℓ·τ(e^(−‖x(p)‖)). By step 1, cone = e^(−u)·a/(2π).
   - Since ‖x(p)‖ = δ + u ≥ δ, e^(−‖x(p)‖) ≤ e^(−δ) ≤ ν. Hence −u ≤ −δu/(δ + u) ≤ δ(a − 1) ≤ 32·δν ≤ 32.
5. 0 ≤ 1 − e^(u−U) ≤ U − u ≤ u²/δ. So δ(a − e^(u−U)) lies in [−u, 32 + u²], and |δ(a − e^(u−U))| ≤ 32(2 + u)².
6. cone − ideal = e^(−u)·(a − e^(u−U))/(2π). By step 2, the left side is at most 32·(2 + u)⁷·e^(−u)/(2π). Since y⁷/7! ≤ e^y at y = 2 + u (Mathlib `Real.pow_div_factorial_le_exp`), this is at most 32·7!·e²/(2π).

*Relation to Laplace's method.* Behind the bound is Laplace's method at a boundary minimum: the phase ‖x‖ on {x₁ ≤ −δ} has normal derivative 1 and tangential Hessian 1/δ. AsymptoticExpansions §5.2 treats Laplace's method at an endpoint in one variable, and AsymptoticExpansions §5.9 treats an interior minimum in several variables. Both give leading terms and expansions for a fixed amplitude. The bound here is pointwise, weighted, and has the rate 1/δ; 13.1 uses it against amplitudes that grow with δ. It does not follow from statements of that kind.

*Needs:* §9.1; Mathlib `Real.add_one_le_exp`, `Real.pow_div_factorial_le_exp`.

Locators: OAI26lib HeckeWeil/Prism/Wire/Radial.lean (radialC, radial, beta_formula, factor_bounds, geometry, adj_error, adj_diff) and HeckeWeil/Prism/Wire/Equation.lean (the constants and their bounds), stated there for d the number of rows of a switch. The manuscript has no counterpart.

*Status:* T1.

**Checks.**

- *Values.* At d = 1 and p = 0 the left side is ≈ 0.651011. At d = 10³ it is ≈ 0.022863 at p = 0, ≈ 0.739185 at p = (1, (1, 0)) and ≈ 9.278506 at p = (0, (3, 0)). On the grid p₁, ‖p₂‖ ∈ {0, 0.1, …, 20} its largest value is ≈ 8.62 at d = 1, ≈ 28.10 at d = 10³ and ≈ 39.10 at d = 10^30, all far below the bound.
- *The hypothesis p₁ ≥ 0 is needed.* At p = (−δ, 0), x(p) = 0, so cone = 0 (because β(0) = 0) and ideal = e^δ/(2π). At d = 10³ (δ ≈ 11.281600) the left side is (1 + δ)⁵·δ·e^δ/(2π) ≈ 3.98·10^10, far above the bound. At d = 1 it is ≈ 68.3, below the bound, so the failure needs large d.

### Examples

The constants at d = 10³ (12.1).

### Dependencies

12.1 needs 9.1.

## Layer 13: the two-wire estimate

### 13.1 The switch and its volume per row

Let R be finite and nonempty, K a field, a, b ∈ ℝ² and s ∈ ℝ. The *switch* is the concatenation within ∅ of wire_a and wire_b + (−s). It has:
- rows R, columns R × {1, 2}, and the matrix (I | I);
- every point of {0} ∪ ({a, b} if |R| ≥ 2) seeing the branch of a column;
- a seeing the row of the columns of branch 1, and b seeing the row of the columns of branch 2;
- scores 0 on branch 1 and −s on branch 2.

In Suggested.lean branches 1 and 2 are 0 and 1 of `Fin 2`; the tag points, the view, the scores and the matrix are `switchTags`, `switchData`, `switchScore` and `switchMatrix`, and the estimate below is `exists_abs_volumePerRow_switch_sub_le`.

There is C ≥ 0 with the following property. For every finite nonempty R, field K, nonarchimedean tariff on K, price P on Site at it, r > 0, a, b ∈ ℝ² and s ∈ ℝ, with L = ln|R|,

|v_P(r, switch) − ∫ (r·‖a − b‖·√L·z − s)⁺ dγ(z)| ≤ C·r·(‖a‖ + ‖b‖)·ln(2 + L).

One may take C = 2·(26 + 2ρ + 2μ). Here ρ = 32·e²·7!/(2π)·∫_(p₁>0) (1 + ‖p‖)^(−4) dp over ℝ × ℝ², with ‖p‖ as in 12.1, and μ = ∫ ‖z‖ dγ_(ℝ²) = √(π/2). The integral equals π, since the region {p₁ ∈ (0, m], ‖p₂‖ ≤ m} has volume πm³ and 3π·∫_0^∞ m²(1 + m)^(−4) dm = π. So ρ = 16·e²·7! ≈ 595853.48 and C ≈ 2383470.95.

*The manuscript states* (Proposition 3.154) a sharper estimate for its own switch. It has the trivial valuation, d rows at (J, 0), destinations (0, y₁) and (0, y₂) of the plane, and no tag at the origin. Its error is C·|y₁ − y₂| with C absolute, and it states that this order is sharp uniformly in d. The estimate here is weaker:
- ‖a‖ + ‖b‖ replaces ‖a − b‖, because the origin is always a tag point;
- there is a factor ln(2 + ln d);
- there is no sharpness clause.

It holds at every nonarchimedean tariff and every scale λ. The manuscript's statement is not a target of this roadmap.

Route. The library's steps, in order, with W = w({0, cloud_r(a), cloud_r(b)}), D, ν, δ and ℓ as in 12.1 at d = |R|, B = W·δ and b₀ = W·D:
1. At a = b = 0 the switch has volume (−s)⁺ (Wire/Studio.lean). This uses the atom, GHZ and product rules of Layer 10.
2. *The occupation packet* (Wire/Packets.lean).
   - Its words are n : {1, 2} × R → ℕ. The row totals are seen at the hub, each branch's half at its destination, and the values are 1.
   - It is the root extraction, one variable per row, of a product of taps. So by 11.6(1) and 11.7(5) its price P̂ is exactly |R|·ex(c_θ, h_J), where c_θ is the maximum of the two tap pairs at the setting θ = (a, b) and h_J is the hub pair (Wire/Price.lean).
3. A combined feature multiplexes the occupation words of load ≠ 1 at a = b = 0 with the shifted switch, tagged at a finite set u that contains 0 and the hub and in which both are seen. So e^(P̂/w(u)) adds, by 10.4 (Wire/Packets.lean).
4. The combined feature and the occupation packet bound each other up to a GHZ message of cost ≤ 6Wν (Wire/Packets.lean, by the stamp rule of Prism/Sale/Soft.lean; Wire/Equation.lean).
5. For large J, the switch side of two settings is bounded by the occupation side; the common rest cancels (Wire/Equation.lean).
6. *The limit J → ∞* (Wire/Focus.lean, Wire/Range.lean).
   - ∫ (−x₁ − δ)⁺ dB_0 = ln(1/(1 − e^(−δ))), by 9.5(f) and (g).
   - Dominated convergence, J/w → 1 (1.4) and the first-order expansion of e^(·/w) then give, for two settings θ and θ′, v(θ) − v(θ′) + 2(B − b₀) ≤ e^(ℓ+δ)·∫_(x₁<−δ) (c_θ − c_θ′ + 2B) dB_0 + 12·e^ℓ·W.
7. *Recentring* (Wire/Recenter.lean). In the coordinates of 12.1, with Jacobian δ and Mathlib `integrable_one_add_norm` for the weight (1 + ‖p‖)^(−4), 12.1 replaces the density by the ideal one at cost 2W·ρ.
8. *The Gaussian integral* (Wire/Ideal.lean).
   - At x(p), c_θ is max(√δ·⟨r·a, p₂⟩, √δ·⟨r·b, p₂⟩ − s). Its mean over a standard Gaussian p₂ is ∫ (r·‖a − b‖·σ·z − s)⁺ dγ at σ = √δ.
   - This mean is (W·μ)-Lipschitz in σ, and |√δ − √L| ≤ D.
9. *Conclusion* (Wire/Conclusion.lean). Comparing with a = b = 0 in both directions, the error is at most (26 + 2ρ + 2μ)·W·D. Here W ≤ r·(‖a‖ + ‖b‖) (1.3) and D = 2·ln(2 + L).

Route detail: the statements of these lemmas, and the proofs of Wire/Conclusion.lean and Wire/Radial.lean, were read. The manuscript's route is different: it uses scored exterior powers of a tensor of three equal columns, a logistic law, and the logistic vector as a normal scale mixture.

*Needs:* §§1.3, 1.4, 4.1–4.5, 5.2, 5.3, 7.1, 9.5, 10.3, 10.4, 11.6, 11.7 and 12.1; Mathlib `ProbabilityTheory.stdGaussian`, `ProbabilityTheory.gaussianReal`, `integrable_one_add_norm`.

Locators: OAI26RHE Definition 3.153 and Proposition 3.154 (p. 305); OAI26lib HeckeWeil/Prism/Wire.lean (WireAPI, field vol_sub_call); instance HeckeWeil/Prism/Wire/Conclusion.lean (wireAPI, C = 2·universal), with readingC in Wire/Recenter.lean and moment in Wire/Ideal.lean. The arguments of the instance are the instances of Layers 1, 4, 7 and 9–11.

*Status:* T2.

**Checks.**

- *a = b = 0.* Both sides are (−s)⁺, and the bound is 0.
- *One row.* For |R| = 1, L = 0, so the Gaussian term is (−s)⁺. Only the point 0 sees the branch, so by 7.1(a) and 4.1(b) the volume is charge‖(1, 1)‖ at the scores (0, −s), which is max(0, −s) = (−s)⁺. The error is exactly 0.

### Examples

The switch at a = b = 0 and with one row (13.1).

### Dependencies

13.1 needs 1.3, 1.4, 4.1–4.5, 5.2, 5.3, 7.1, 9.5, 10.3, 10.4, 11.6, 11.7 and 12.1.

## Worked examples

- *The entry size.* At a nonarchimedean tariff and the zero width function:
  - the entry size is a price (2.3);
  - its scored price is max(λ·ln|T_x| + s(x)) for every separating view (3.3);
  - the sequence of 4.6 is a_n = n·max(λ·ln|T_x| + s(x));
  - relocation costs nothing (4.4).
- *A cut price on two sites.* At the cold tariff with g = 1:
  - the wire on q letters costs ln q (2.3);
  - copies at scores (0, 1) have scored price ln(1 + e), approached by a_n/n = max_k (ln C(n, k) + k)/n from below (4.6).
- *The ℓ² size.* At a full tariff with the flag on, at the zero width function, λ·ln‖T‖₂ is a price. It shows that c_C = λ/2 is the only possible correction (2.1, 2.5).
- *The Bose measure.* Some values:
  - ∫ (⟨e, x⟩ − 1)⁺ dB_0 = ln Z_0(1) ≈ 0.458675;
  - ∫ ‖x‖ dB_2 = 4·ln 2;
  - ∫_0^∞ ln Z_0(a) da = π²/6 (9.5, 11.5).

## Downstream consumers

A planned part cites a clause of this roadmap by the section that states it and its label, as ArithmeticTensorProductFormula §5.4(c) for the laws of 5.4, and not by the number of its layer with the label, since a layer's number is no section's. Labels are unique within a layer (Conventions), so the clause (x) of Layer k is in the one section of Layer k that carries the label (x).

- *ArithmeticTensorProductFormulaPartII* uses:
  - the Gaussian width (Layer 1);
  - layouts and nonarchimedean prices (2.2, 2.4), and prices on sets of sites (2.3);
  - the countable soft maximum (7.4);
  - the Bose measure (9.1, 9.3, 9.5);
  - the determination of B_0 by its hinge integrals (11.5(6)); for other measures, 11.5(7).

  Its prices on sets of sites are the nonarchimedean prices of 2.3–2.4, and it is planned to relate its measures ν_t, and the measure Λ of PressureLawsAndTaggedPackets §1.2, to B_0.
- *ArithmeticTensorProductFormulaPartIV* uses 2.2, 2.3 and 3.1. *ArithmeticTensorProductFormulaPartV* uses 1.3, 2.1, 2.3, 3.1 and 4.1.
- *ArithmeticTensorProductFormulaPartVIII* uses 3.1.
- *ArithmeticTensorProductFormulaPartIX* uses Layers 1–8, especially 4.4(h), the good laws and tilings of 5.4, and 7.1. Its strip theorem is planned to prove that every law on Site at a nonarchimedean tariff is good.
- *ArithmeticTensorProductFormulaPartX* uses Layer 1.
- Parts III, VI and VII use this vocabulary through Parts IV and V.
- The planned *PressureLawsAndTaggedPacketsPartII, PartIII and PartIV* are to use the Gaussian width of Layer 1, and Part IV also its Gaussian formula, 1.2(c).
- Roadmaps on Gaussian widths or intrinsic volumes may cite 1.2. A continuation of ArithmeticTensorPrices with archimedean places may cite the dictionary 2.5(e).

## Scope and ownership

This roadmap owns:
- the Gaussian width of finite point sets, normalised by the factor √(2π), and its laws (Layer 1);
- tariffs, layouts, and prices at a tariff on any set of sites at any width function, with their dictionaries to local and archimedean local prices (Layer 2);
- views, scores, boxes and scored prices with their rules (Layers 3 and 4);
- generators, the volume per row, laws, comparisons and fees (Layers 5–8);
- the Bose measure (Layer 9);
- features, test profiles, taps, masks and reads (Layers 10 and 11);
- the bound on the Bose density (Layer 12);
- the two-wire estimate (Layer 13).

One of its sections states a general fact whose subject is a layer of another roadmap: the Gaussian formula of the first intrinsic volume, 1.2(c). No roadmap in the tree states it, and the routes here need it. Its subject is SpectralPointsOfPlacedTensors Layer 8, after §8.3, and it is stated above in that layer's generality. Another, 11.5(7), the determination of an s-finite measure with no mass at 0 on a separable real Hilbert space by its hinge integrals, is a general fact of measure theory that no roadmap in the tree states. Its substance lies in several dimensions, beyond InfinitelyDivisibleLawsAndTriangularArrays, whose laws are on the line, so it is stated above on every separable real Hilbert space.

This roadmap adds three sections to the layers of other roadmaps, and cites them:
- archimedean local prices, ArithmeticTensorPrices §8.6, read in 2.5 (the dictionary 2.5(e) is this roadmap's own);
- soft maxima at large width and over countable families, ArithmeticTensorPrices §8.7, read in nats in 7.4(m);
- integrals of positively homogeneous functions against invariant measures, MeanWidthAndCauchyFormulas §3.4, whose case on Site is 9.2(i).

It leaves:
- placed tensors and the first intrinsic volume of finite point sets to SpectralPointsOfPlacedTensors §§1.3 and 8.1;
- soft maxima, flexible, local, geometric and archimedean local prices and their laws to ArithmeticTensorPrices §§8.1–8.7 and 9.1–9.2;
- integrals of homogeneous functions against invariant measures to MeanWidthAndCauchyFormulas §3.4;
- joint convexity and translation invariance of local prices in the placement to ArithmeticTensorPricesPartII §§1.1 and 1.2;
- the unnormalised Gaussian width of sets in coordinates to LowRankRandomizedAndTensorApproximation §3.1;
- the chi law, the uniform sphere and the polar decomposition of the Gaussian to StandardDistributions §§10.4 and 12.1, and the geometric law to StandardDistributions §1.3;
- the method of types to LargeDeviations §6.1, the Gibbs variational formula to OnlineConvexOptimization §3.2, and Fekete's lemma to SubadditiveAndMultiplicativeErgodicTheorems §1.1.

The rest is planned for the later parts of the family. ArithmeticTensorProductFormulaPartII is planned to own:
- the measures ν_t on every Euclidean space, and the relation of ν_t and of the measure Λ of PressureLawsAndTaggedPackets §1.2 to B_0;
- crude prices, folding at every absolute value, the geometry of the pair distance, sector prices, devices, the one-row formula on a Euclidean flat, doubling, and widths on a flat.

Its sector prices and devices are to restate a second development of the library that parallels Layers 3, 4, 10 and 11 here. Its one-row formula is to share the core of the route of 11.7. It is to relate its forms to the general objects of this roadmap, and to cite 2.3 and 11.5 instead of restating them. Parts III–X are planned to own:
- flats over ℚ, anchors and thermal families;
- the four classes of the induction and their instances;
- the press and the speed theorem;
- the diagonal step and the induction;
- reduction and the strip theorem;
- modular comparison, modular prices of site sets and of scenes, the Euclidean base and stars.

The family's two theorems are planned to be stated there: the arithmetic tensor product formula (manuscript Theorem 3.5, p. 114) and the Euclidean product formula (Theorem 3.27, p. 125). PressureLawsAndTaggedPackets owns scenes, frames, apartments and the packet calculus; nothing here uses them.

The weighted type-class values of GaussianModelsFromPlanarPrices, which its continuation GaussianModelsFromPlanarPricesPartII evaluates at encoded tensors, are a supremum over tensor powers cut to sets of constant total weight, like the scored price of 3.3. They are built on another object: leg valuations of a normal form, with type classes in place of boxes of views. Neither notion is built from the other.

*Status of the statements.* The manuscript and its library are machine-written and unrefereed, and the library was not built (Conventions). The statements listed under Implications in the Conventions are implications about all prices at a tariff on Site at the Gaussian width, or all laws of them. Such prices are not constructed here; their construction, and with it the non-emptiness of that class, is planned for later parts. Layer 4 and the statements of Layer 10 at a general width apply to the prices that exist at other widths, which the Checks use; 7.4, Layer 9, 11.5 and Layer 12 mention no price.

*Lean statements.* Suggested.lean states, with sorry proofs, the headline theorems 1.2(c), 2.4(d) (its first three clauses), 2.5(e), 9.5(f) and (h), 11.5(6) and (7), 12.1 and 13.1, with the definitions they need: the Gaussian width, tariffs, layouts, local matrices, prices as a structure of Prop-valued laws, the grouping of legs and the ℓ² operator norm, archimedean local prices, views, scored prices, the volume per row, the Bose measure and the switch. It restates the first intrinsic volume of SpectralPointsOfPlacedTensors §8.1, the grouping of legs of SpectralPointsOfPlacedTensors §1.1 (with its own numbering of index tuples, which no price sees) and the local prices of ArithmeticTensorPrices §§8.1–8.4 and the archimedean local prices of ArithmeticTensorPrices §8.6, since a roadmap file imports no other roadmap's file.

## Exact supplier contracts

### From Mathlib

- `ProbabilityTheory.stdGaussian`, `ProbabilityTheory.stdGaussian_map` (images under linear isometry equivalences) and `ProbabilityTheory.gaussianReal` (1.1, 1.2, 9.2, 13.1).
- `MeasureTheory.tendsto_integral_filter_of_dominated_convergence` (1.2).
- `Isometry.affineIsometryOfStrictConvexSpace`: isometries of strictly convex spaces are affine (1.3).
- `AbsoluteValue`, `IsNonarchimedean`, `RingEquiv`, `Matrix`, `Matrix.mulVec`, `EuclideanSpace`, `WithBot` (Conventions, Layers 1 and 2).
- `Fintype.equivFin`: the numbering of the index tuples of a fibre in the grouping of legs (2.5).
- `Setoid`, with its complete lattice, `Setoid.ker` and `Setoid.comap`: data, layouts and views (Conventions, 2.2, 3.1).
- `stdOrthonormalBasis` and `convexHull`: W read in the span of S (1.2).
- `LinearIsometryEquiv` and `LinearIsometryEquiv.measurePreserving`: the invariance hypothesis of 9.2, and Lebesgue measure is invariant under linear isometries (9.2).
- `Subadditive.tendsto_lim`, Fekete's lemma (4.6).
- `Filter.limUnder`, `EReal`, `tsum`, `MeasureTheory.Measure.withDensity`, `MeasureTheory.Measure.map`, `Nat.multinomial` (Layers 5, 9, 10 and 11).
- `Matrix.diagonal_transvection_induction_of_det_ne_zero` (7.1).
- `MeasureTheory.integral_fun_norm_addHaar`, polar coordinates (9.4).
- `MeasureTheory.lintegral_comp_eq_lintegral_meas_lt_mul`, the layer-cake formula, `MeasureTheory.Measure.ext_of_charFun`, for finite measures on a complete second-countable real inner product space, and `MeasureTheory.Measure.withDensity` (11.5).
- `riesz_extension` and `RealRMK.rieszMeasure` (11.7).
- `Real.add_one_le_exp` and `Real.pow_div_factorial_le_exp` (12.1).
- `integrable_one_add_norm`: (1 + ‖x‖)^(−r) is integrable for r greater than the dimension (13.1).

### From Tau Ceti

- `TauCeti.softMaximum`, `TauCeti.sup'_le_softMaximum` and `TauCeti.softMaximum_le_sup'_add_log_card_div`: the soft maximum and its two bounds (Conventions).
- `TauCeti.intrinsicVolume`: the intrinsic volumes through which SpectralPointsOfPlacedTensors §8.1 defines W (1.2, 1.3).
- `TauCeti.Probability.stdGaussian_map_sphereDirection_prod_norm`, `TauCeti.Probability.stdGaussian_map_norm`, `TauCeti.Probability.integral_id_chiMeasure` and `TauCeti.Probability.uniformSphereMeasure`: the polar decomposition of the standard Gaussian, its norm law, the chi mean and the uniform law on the sphere (1.2).
- `TauCeti.CoordTensor` and `Matrix.kroneckerPi`: tensors in coordinates on a finite set of sites, their Kronecker product, and the Kronecker product of a family of matrices, in which ArithmeticTensorPrices states local prices (2.2, 2.4, 2.5).

### From TauCetiRoadmap.SpectralPointsOfPlacedTensors

- §1.1: grouping of legs along a map of party types, with padding as the case of an injective map (2.5).
- §1.3: placed tensors, their products and restrictions (2.2, 2.4, 2.5).
- §8.1: W of a nonempty finite point set, its laws and its integral formula W = c_d·∫ h_S dσ (1.2, 1.3).

### From TauCetiRoadmap.ArithmeticTensorPrices

- §8.1: soft maxima in bits (2.3, 2.5, 7.4).
- §8.3: flexible prices (2.4).
- §8.4: width functions, local prices and cut prices (2.3, 2.4, 2.5, 4.3).
- §8.5: geometric prices (2.4).
- §8.6: archimedean local prices at an absolute value, a scale and a width function, and their laws (2.5).
- §8.7: soft maxima at large width and over countable families, in bits (7.4).
- §9.1: simple tensors and the entry bound (4.1).
- §9.2: the sum bound, labels and wires, moving a leg, and consequences for W (2.4, 4.3, 4.4).

### From TauCetiRoadmap.ArithmeticTensorPricesPartII

- §1.1: joint convexity of local prices in the placement (4.4).
- §1.2: translation invariance of local prices on a real normed space with W({a, b}) = ‖a − b‖ (2.4, 4.4).

### From TauCetiRoadmap.LowRankRandomizedAndTensorApproximation

- §3.1: the Gaussian width of a set in `EuclideanSpace ℝ (Fin n)` (1.1).

### From TauCetiRoadmap.StandardDistributions

- §1.3: the geometric law and its cumulants (9.1, 9.5).
- §10.4: the chi law and its mean (1.2, 1.4, 9.5).
- §12.1: the uniform law on the sphere and the polar decomposition of the standard Gaussian (1.2, 9.2).

### From TauCetiRoadmap.LargeDeviations

- §6.1: the method of types on finite alphabets (4.3).

### From TauCetiRoadmap.OnlineConvexOptimization

- §3.2: the Gibbs variational formula on a finite set (7.4, 7.5).

### From TauCetiRoadmap.SubadditiveAndMultiplicativeErgodicTheorems

- §1.1: Fekete's lemma (4.6).

### From TauCetiRoadmap.MeanWidthAndCauchyFormulas

- §3.4: the integral of a positively homogeneous function against a measure invariant under the linear isometries of a finite-dimensional real inner product space (9.2).

## References

- [OAI26RHE] OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, OpenAI Math Release preprint, December 19, 2026 edition, repository openai/math. It is machine-written and not refereed. Cited by printed number:
  - Definition 3.4 and Theorem 3.5 (p. 114);
  - Theorem 3.27 (p. 125);
  - Definitions 3.55 and 3.56 (p. 177), 3.57 (p. 178) with the paragraph "One row and one tap" after it (p. 179), 3.60 (p. 181), and 3.61 with the paragraph "Mask comparison" (p. 182);
  - Section 3.10 (pp. 301–302), with Definition 3.149 and Lemma 3.150 (p. 302);
  - Definition 3.151, Lemma 3.152 and (3.26) (p. 304);
  - Section 3.11, with Definition 3.153 and Proposition 3.154 (p. 305).
- [OAI26lib] OpenAI, the formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI/NumberTheory (Lean 4 with Mathlib), commit 25d68c0. It is machine-written and unrefereed, and was consulted as text. It is cited by path and declaration name at each section, chiefly in the folders HeckeWeil/T, HeckeWeil/Prism, ExtendedRiemannHypothesis/Price, Transcendence/Tensor and Transcendence/TensorRate.
