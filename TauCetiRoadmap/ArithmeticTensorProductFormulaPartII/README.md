# Roadmap: arithmetic tensor product formula, part II

**Summary.** The programme this roadmap serves ends in three results, which the source collection's formal assemblies reach from named inputs, among them modular prices that later parts of its family are planned to state: every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions); the rank of such a curve equals the order of its L-function at s = 1 (RankAndOrderOfVanishingForRationalEllipticCurves); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TorsorPointsAndPairingIncrementsForTateShafarevichClasses). This roadmap is the second of ten parts, after ArithmeticTensorProductFormula, on the tensor geometry used by a machine-written manuscript on the Riemann hypothesis for elliptic curves over ℚ and by its formal library; the planned later parts are to build their prices, flats and modular prices on it, and it proves none of the three results itself.

It holds what needs neither a flat nor arithmetic: Gaussian scale mixtures ν_t and Λ, prices on a set of sites at a width function and crude prices, the geometry of their pair distances, sector prices of scored tensors, devices in one row variable, and thermal values. Statements about prices quantify over all prices. Its headline theorems:
- Let E be a finite-dimensional real inner product space with standard Gaussian γ_E. For t > 0 let ν_t and Λ be the images, restricted to E ∖ {0}, of γ_E ⊗ ρ_t and γ_E ⊗ ρ_∞ under (g, r) ↦ r·g, where ρ_t is 2/t times the sum over n ≥ 1 of the laws of t·√(2V)/n, V exponential of mean 1, and ρ_∞ is the measure on (0, ∞) with tails ρ_∞((x, ∞)) = √(2π)/x. Then Λ − ν_t is a measure of mass at most 1/t, and ∫ (⟨x, z⟩ − a)⁺ dν_t(z) = −‖x‖·ln(1 − e^(−a/(t‖x‖))) for x ≠ 0 and a > 0. On ℝ³, ν_1 is the Bose measure B_0 and Λ has density 1/(π‖x‖⁴).
- For a crude price P and a nonempty finite set s of sites, the binary bound P(T + U) ≤ max(P(T), P(U)) + c_s alone gives folding, P(Σ_i T_i) ≤ soft_(w_P(s))(P(T_i))_i on layouts supported in s, with equality on block families, at every absolute value, charge and flag.
- Let P be a price for a nonarchimedean absolute value on a set S of sites at a width function W, and σ : E → S a map with W({σ(x), σ(y)}) = ‖x − y‖. For a pair r = (y_r, b_r) in E × ℝ, a finite set F of pairs each of score below b_r or equal to r, and T > 0, the thermal value of P at temperature T at the row r, tapped at F, is ∫ max(0, max_((y,b)∈F) (b − b_r + ⟨y − y_r, k⟩)) dν_T(k). Moreover W(σ(s)) = √(2π)·∫ max_(x∈s) ⟨x, g⟩ dγ_E(g) for every nonempty finite s ⊆ E.
- Thermal values double: |f(2t) − f(t) − W(σ(sites))·ln 2| ≤ c/t for all t > 0, with c explicit in the scores.

ArithmeticTensorProductFormula supplies layouts, prices at a tariff, the Gaussian width, the Bose measure and the determination of a measure by its hinge integrals; PressureLawsAndTaggedPackets the measure Λ; StandardDistributions Gaussian scale mixtures with an s-finite mixing measure and the Laplace law as a Gaussian variance mixture; ArithmeticTensorPricesPartII joint convexity in the placement, the wire laws and dual-test prices; and ArithmeticTensorProductFormulaPartIII the CN inequality for classes of pseudometrics, which Layer 4 applies to prices.

Below, Layer 1 is the measures ν_t and Λ, Layer 2 their relation to the Bose measure, Layer 3 prices and crude prices on a set of sites, Layer 4 the geometry of a price, Layer 5 sector prices, Layer 6 devices, Layer 7 the one-row formula, Layer 8 doubling and Layer 9 the width of a price on a Euclidean flat.

## Conventions

- **Sources and status.**
  - OAI26RHE is the manuscript, and OAI26lib its Lean library, read as text at commit 25d68c0. Library locators are paths under lean/OAI/NumberTheory, followed by declaration names. Manuscript locators are printed numbers and pages.
  - Every section carries a status:
    - *T1*: the route written in the section is complete from Mathlib, Tau Ceti, the cited roadmaps and earlier sections.
    - *T2*: the statement is exact, and the route names the library's main steps in order with what each takes. The detailed proof is the library's, at the files named. A "Route detail" line says what was read.
    - *cited*: the statement and its proof are other roadmaps', at the places named (4.5).
  - The library proves the statements of Layers 1 and 3–9 except the following, which are written here:
    - Layer 2;
    - the relation in 3.2(b) and the corollary 3.5(vi);
    - the added clauses 1.4(g) and 9.2(c);
    - the comparisons.

    The CN clause 4.5(f) is a step of the library's proof of 4.6(c). The library is cited as text, not as a build. No statement here rests on it being free of sorry; each T2 statement is this roadmap's target, with the library's route as a guide.
- **Units.**
  - Logarithms are natural, and prices are in nats.
  - soft_w is as in the Conventions of ArithmeticTensorProductFormula:
    - soft_w(x₁, …, x_m) = w·ln Σ_i e^(x_i/w) for w > 0, and max_i x_i for w = 0;
    - entries −∞ contribute nothing, and the empty family gives −∞;
    - it is the soft maximum of ArithmeticTensorPrices §8.1 with e in place of 2.
- **Values.**
  - ℝ ∪ {−∞} is Mathlib's `WithBot ℝ`. The real value x° of x reads −∞ as 0.
  - [−∞, ∞] is Mathlib's `EReal`, with its addition and multiplication (−∞ + ∞ = −∞, 0·(±∞) = 0). In the charge law (3′) of 3.3, k·ln v(0) is read as −∞ for every real k, as in the library, so that at c = 0 the law agrees with law (1).
  - |X| is the number of elements of a finite set X. Types live in the lowest universe.
- **Spaces.**
  - E is a finite-dimensional real inner product space with its Borel σ-algebra, and γ_E its standard Gaussian measure (Mathlib `ProbabilityTheory.stdGaussian`). Lebesgue measure on E is its volume.
  - Site = ℝ × ℝ² with the Euclidean norm, as in ArithmeticTensorProductFormula.
  - S is a set of sites and K a field. An absolute value is Mathlib's `AbsoluteValue`, and nonarchimedean means `IsNonarchimedean`.
  - A width function on S is a real function W on the finite subsets of S with W ≥ 0 on nonempty sets and W({a}) = 0 (ArithmeticTensorPrices §8.4). W(f(s)) means W of the image set.
- **Prices.**
  - A price on S at W for v, with v nonarchimedean, is a price of ArithmeticTensorProductFormula §2.3 at the tariff (v, flag off, scale 1). 3.2 states its laws in the form used here.
  - Crude prices (3.3) are a wider class at every absolute value.
- **Junk values.** Where the library assigns a conventional value, the statement here carries the honest hypothesis, and the convention appears only as a remark:
  - U_r(F) is Mathlib's `Filter.limUnder`, an arbitrary real when there is no limit; 7.2(a) proves that the limit exists when F is good for r;
  - hc(D, c) is used at c > 0, or at D = 0, where it is 0;
  - the width of a crude price at ∅ is 0 by definition;
  - ρ_t is 0 for t ≤ 0 (2/0 read as 0);
  - D is used on (0, ∞) only.
- **Clause labels.**
  - A citation of the form "§k(x)" in the other parts of the family refers to Layer k here, and to its clause (x) in the section of Layer k that states it.
  - Each layer keeps one series of clause labels across its sections, the letters by which the other parts of the family cite it. Layer 3 has two series: (a)–(c) for its definitions and (i)–(vi) for its statements.
  - The clauses written here take new letters after those: 1.4(g), 4.5(f), 7.5(e) and 9.2(c).
  - 4.5(f) is a general statement whose subject is a layer of another roadmap. It is cited from ArithmeticTensorProductFormulaPartIII §6.1(a), which states it, and its proof is step 2 of the route of ArithmeticTensorPricesPartII §6.2 (Scope and ownership). 7.5(e) is the convexity of U that the route of 7.4(c) uses, stated as a clause of its own.
  - Clause (f) of Layer 6 is stated in two sections: its identities in 6.4, and its subadditivity and bound, which rest on the increment 6.5(g), in 6.8.
- **Implications.** The statements of Layers 4–9 quantify over all prices. The Checks use prices that exist without later parts:
  - the entry size ln max_x v(T(x)) at the zero width function, and cut prices at the trivial absolute value (ArithmeticTensorProductFormula §2.3, Checks);
  - ln 2 times dual-test prices (3.5(vi)), among them one on ℝ² with Euclidean pair distances over every field of characteristic 0 (ArithmeticTensorPricesPartII §8.4(d)).

## Layer 1: the measures ν_t and Λ

This layer defines a family of Gaussian scale mixtures on every finite-dimensional real inner product space E, compares its members with Λ, and computes their half-space masses and hinge integrals.

### 1.1 Gaussian scale mixtures, ν_t and Λ

The definitions are these.
- *Mixtures.* For an s-finite Borel measure ρ on ℝ carried by (0, ∞), M_E(ρ) is the image of γ_E ⊗ ρ under (g, r) ↦ r·g, restricted to E ∖ {0}. Its laws are those of StandardDistributions §11.6, on Gaussian scale mixtures with an s-finite mixing measure:
  - additivity and countable additivity in ρ, and nonnegative multiples;
  - dilations;
  - absolute continuity;
  - tails of positively homogeneous functions.
- *The radial law.* R(u) = √(−2·ln u) for u ∈ (0, 1]. For u uniform on (0, 1], P(R > x) = e^(−x²/2) for x ≥ 0, and R = √(2V) with V = −ln u exponential of mean 1.
- *ρ_t.* For real t, ρ_t = max(2/t, 0)·Σ_(n≥1) (the law of t·R/n), with 2/0 read as 0. So ρ_t = 0 for t ≤ 0. For t > 0 it is s-finite, a countable sum of finite measures, and carried by (0, ∞).
- *ρ_∞.* ρ_∞ is the image of Lebesgue measure on (0, ∞) under r ↦ √(2π)/r. So ρ_∞((x, ∞)) = √(2π)/x for x > 0.
- *The measures.* ν_t = M_E(ρ_t) and Λ = M_E(ρ_∞). So ν_t = 0 for t ≤ 0.

*Λ is the measure of PressureLawsAndTaggedPackets §1.2.* Composing the two images shows that Λ is the image of γ_E ⊗ (Lebesgue measure on (0, ∞)) under (g, r) ↦ (√(2π)/r)·g, restricted to E ∖ {0} (Mathlib `MeasureTheory.Measure.map_map`, `MeasureTheory.Measure.map_prod_map`). That is the measure Λ_E of PressureLawsAndTaggedPackets §1.2. Its σ-finiteness, invariance under linear isometries, scaling and unit half-space masses are cited from there and not proved again.

In Suggested.lean, M_E(ρ), ρ_t, ρ_∞, ν_t and Λ are `gaussianScaleMixture`, `radialMixing`, `inverseMixing`, `nuMeasure` and `lambdaMeasure`; u is uniform on (0, 1] as Lebesgue measure restricted there.

*Needs:* PressureLawsAndTaggedPackets §1.2; StandardDistributions §11.6; Mathlib `ProbabilityTheory.stdGaussian`, `MeasureTheory.Measure.map`, `MeasureTheory.Measure.prod`, `MeasureTheory.Measure.sum`, `MeasureTheory.Measure.map_map`, `MeasureTheory.Measure.map_prod_map`.

Locators: OAI26RHE Definition 3.57 (p. 178), compared below; OAI26lib RankCircuits/Momentum/Defs.lean (intervalLaw, rayleigh, radialLaw, scaleInv, blend, ν, Λ).

*Status:* definition.

*The manuscript's form.* Definition 3.57 of OAI26RHE defines the same ν_t, with √(2V)·G in place of R·G. It defines Λ as 2∫_0^∞ (law of √(2V)·G/s) ds, which is Λ here: its mixing measure has tail 2∫_0^∞ e^(−x²s²/2) ds = √(2π)/x.

**Checks.**

- *The tail of ρ_t.* P(t·R/n > x) = e^(−n²x²/(2t²)). So ρ_t((x, ∞)) = (2/t)·Θ(x/(t√(2π))), with Θ as in 1.2, since π·n²·(x/(t√(2π)))² = n²x²/(2t²). At t = x = 1 this is ≈ 1.506628, below ρ_∞((1, ∞)) = √(2π) ≈ 2.506628.
- *Dimension 0.* If E = {0}, then E ∖ {0} is empty and every measure of this layer is 0.

### 1.2 The theta defect

For x > 0, Θ(x) = Σ_(n≥1) e^(−πn²x²) and D(x) = 1/x − 2Θ(x).

(a) The following hold.
- D(x) = 1 − (2/x)·Θ(1/x) for x > 0.
- D is continuous and antitone on (0, ∞), and 0 ≤ D ≤ 1.
- D(x) → 1 as x → 0⁺, and D(x) → 0 as x → ∞.
- 1 − D(x) ≤ e^(−1/x) for 0 < x ≤ 1/2.

Route.
- *Continuity.* On [x₀, ∞) the terms of Θ are dominated by e^(−πn·x₀²), since n² ≥ n, so the series converges uniformly there.
- *The functional equation.* Mathlib `Real.tsum_exp_neg_mul_int_sq` at a = x² reads 1 + 2Θ(x) = (1/x)·(1 + 2Θ(1/x)). Rearranged, this is the first clause.
- *A bound at large argument.* For y ≥ 2, 2y·Θ(y) ≤ e^(−y). This is proved in the antitone step below. With y = 1/x and the functional equation it gives 1 − D(x) = 2y·Θ(y) ≤ e^(−1/x) for x ≤ 1/2, and hence D(x) → 1 as x → 0⁺.
- *Upper bound and the limit at ∞.* Θ ≥ 0 and the functional equation give D ≤ 1. Θ(x) → 0 and 1/x → 0 give D(x) → 0 as x → ∞.
- *Antitone on (0, 2].* With y = 1/x ≥ 1/2, D(x) = 1 − 2·Σ_n y·e^(−πn²y²). Each map y ↦ y·e^(−πn²y²) is decreasing for y ≥ 1/2, since 2πn²y² ≥ π/2 ≥ 1. As x grows, y falls and the sum grows.
- *Antitone on [2, ∞).* Write D(x) = Σ_(n≥1) (2^(−n)/x − 2e^(−πn²x²)), and put A = πn²x².
  - The n-th term has derivative ≤ 0 as soon as 4x·A·e^(−A) ≤ 2^(−n).
  - Indeed 4x·A·e^(−A) ≤ 2^(−n)·e^(−x) for x ≥ 2, from 4x ≤ e^(1+x), A ≤ e^(A/2) and A/2 ≥ 2x + n + 1.
  - Since 2A ≥ 1, the same bounds summed over n give 2x·Θ(x) ≤ Σ_n 4x·A·e^(−A) ≤ e^(−x), the bound used above.
- *Lower bound.* D ≥ 0 follows from monotonicity and the limit 0 at ∞.

So 1 − D, extended by 0 on (−∞, 0], is a continuous distribution function.

*Needs:* Mathlib `Real.tsum_exp_neg_mul_int_sq`.

Locators: OAI26lib RankCircuits/Momentum/Theta.lean (T, D, D_dual, D_anti, T_large, D_le_one, D_error, D_atTop, D_atZero), RankCircuits/Momentum/Defect.lean (D_nonneg).

*Status:* T1.

ThetaSeries Layer 1 proves Poisson summation over lattices, of which the functional equation is the one-dimensional case at a Gaussian; Mathlib's statement suffices here.

**Checks.**

- *A fixed point.* x = 1 is fixed by x ↦ 1/x, and both sides of the functional equation give D(1) = 1 − 2Θ(1) ≈ 0.913565.
- *The values decrease.* D(1/2) ≈ 0.999986 > D(1) ≈ 0.913565 > D(2) ≈ 0.499993. Here D(2) = 1/2 − 2e^(−4π) − ⋯.
- *The small-x bound.* At x = 1/2, 1 − D(1/2) ≈ 1.39·10^(−5) ≤ e^(−2) ≈ 0.135335.

### 1.3 The defect and the decomposition of Λ

For t > 0:
- δ_t is the image under x ↦ t√(2π)·x of the probability measure on (0, ∞) with distribution function 1 − D (Mathlib `StieltjesFunction.measure`; it exists by (a));
- the defect is ∂_t = (1/t)·M_E(δ_t).

(b) For t > 0:
- Λ = ν_t + ∂_t;
- ∂_t is finite, of mass at most 1/t;
- δ_t((0, x]) ≤ e^(−t√(2π)/x) whenever t√(2π)/x ≥ 2.

Hence ν_t ≤ Λ for every real t.

Route.
- *Tails.* For x > 0 put y = x/(t√(2π)). Then ρ_t((x, ∞)) = (2/t)·Θ(y) (1.1, Checks) and (1/t)·δ_t((x, ∞)) = (1/t)·D(y). Their sum is 1/(t·y) = √(2π)/x = ρ_∞((x, ∞)).
- *Equal tails.* Borel measures on (0, ∞) that are finite on every (x, ∞) and agree there are equal. The rays (x, ∞) form a π-system generating the Borel sets, and the rays (1/m, ∞) cover (0, ∞) with finite mass (Mathlib `MeasureTheory.Measure.ext_of_generateFrom_of_iUnion`). So ρ_∞ = ρ_t + (1/t)·δ_t, and additivity of M_E gives Λ = ν_t + ∂_t.
- *Mass.* M_E of a probability measure has mass at most 1, so ∂_t has mass at most 1/t.
- *The small-ball bound.* δ_t((0, x]) = 1 − D(x/(t√(2π))) ≤ e^(−t√(2π)/x), by (a) at x/(t√(2π)) ≤ 1/2.
- *Comparison.* ν_t ≤ Λ for t > 0 by the decomposition, and ν_t = 0 for t ≤ 0.

In Suggested.lean, (b) is `exists_lambdaMeasure_eq_nuMeasure_add`: for t > 0 some finite measure of mass at most 1/t added to ν_t gives Λ. It does not name ∂_t, whose defect law δ_t is built from a distribution function that (a) shows monotone and right-continuous.

*Needs:* §§1.1 and 1.2; StandardDistributions §11.6; Mathlib `StieltjesFunction.measure`, `MeasureTheory.Measure.ext_of_generateFrom_of_iUnion`.

Locators: OAI26lib RankCircuits/Momentum/Defect.lean (defectCDF, defectLaw, defectLaw_tail, defectLaw_small, radialLaw_tail, defect, Λ_eq, defect_univ_le, ν_of_nonpos, ν_le_Λ).

*Status:* T1.

The manuscript obtains Λ as a limit of ν_t as t → ∞ from Riemann sums. The library has instead the comparison ν_t ≤ Λ and the limit from the defect, as here.

**Checks.**

- *The tails add up.* At t = x = 1, ρ_1((1, ∞)) ≈ 1.506628 and δ_1((1, ∞)) = D(1/√(2π)) ≈ 1.000000. The sum ≈ 2.506628 is √(2π) = ρ_∞((1, ∞)).
- *The mass is exact when dim E ≥ 1.* Then r·g ≠ 0 for γ_E ⊗ δ_t-almost every (g, r), since γ_E({0}) = 0 and δ_t is carried by (0, ∞). So ∂_t has mass exactly 1/t. In dimension 0 its mass is 0, which is why (b) states a bound.
- *The small-ball bound.* At t = 1 and x = √(2π)/2, δ_1((0, x]) = 1 − D(1/2) ≈ 1.39·10^(−5) ≤ e^(−2) ≈ 0.135335.

### 1.4 Dilations, tails and densities

(c) For a, t > 0, the image of ν_t under x ↦ a·x is a·ν_(at), and that of Λ is a·Λ.

(d) For s > 0, Λ({‖x‖ > s}) = (√(2π)/s)·∫ ‖g‖ dγ_E(g) < ∞. Λ and every ν_t are σ-finite, have no mass at 0, and are absolutely continuous for Lebesgue measure.

(g) If n = dim E ≥ 1, then Λ has density Γ((n + 1)/2)·π^(−(n−1)/2)·‖x‖^(−(n+1)) for Lebesgue measure on E.

Route.
- (c), ν_t.
  - The image of ρ_t under r ↦ a·r has tails ρ_t((x/a, ∞)) = (2/t)·Θ(x/(at√(2π))) = a·ρ_(at)((x, ∞)), so it is a·ρ_(at) by the equal-tails step of 1.3.
  - The dilation law of M_E (StandardDistributions §11.6(b)) then gives the image of ν_t.
- (c), Λ. By PressureLawsAndTaggedPackets §1.2, Λ(a·U) = Λ(U)/a. So the image measure gives U the mass Λ((1/a)·U) = a·Λ(U).
- (d), the tail formula. Apply the tail formula StandardDistributions §11.6(d) with f = ‖·‖: Λ({‖x‖ > s}) = ∫_(g≠0) ρ_∞((s/‖g‖, ∞)) dγ_E(g) = (√(2π)/s)·∫ ‖g‖ dγ_E. It is finite, since ∫ ‖g‖ dγ_E ≤ (∫ ‖g‖² dγ_E)^(1/2) = √(dim E).
- (d), the rest.
  - E ∖ {0} is the union of the sets {‖x‖ > 1/m}, so Λ is σ-finite with no mass at 0, and so is every ν_t ≤ Λ (1.3(b)).
  - Absolute continuity is StandardDistributions §11.6(c), for every mixing measure carried by (0, ∞).
- (g) A direct computation.
  - Through an orthonormal basis, γ_E is the image of a product of standard real Gaussians (Mathlib `ProbabilityTheory.stdGaussian_eq_map_pi_orthonormalBasis`, `ProbabilityTheory.gaussianReal_of_var_ne_zero`). So it has density (2π)^(−n/2)·e^(−‖g‖²/2).
  - For a Borel set A ⊆ E ∖ {0}, Λ(A) = ∫_0^∞ γ_E({g : (√(2π)/r)·g ∈ A}) dr. Substitute g = (r/√(2π))·x at fixed r (Mathlib `MeasureTheory.Measure.integral_comp_smul`) and exchange the integrals (Mathlib `MeasureTheory.lintegral_prod`). This gives Λ(A) = ∫_A (2π)^(−n)·∫_0^∞ r^n·e^(−r²‖x‖²/(4π)) dr dx.
  - Mathlib `integral_rpow_mul_exp_neg_mul_rpow` at p = 2, q = n and b = ‖x‖²/(4π) evaluates the inner integral as (1/2)·Γ((n + 1)/2)·(4π/‖x‖²)^((n+1)/2). Multiplying by (2π)^(−n) gives the density.

In Suggested.lean, (g) is `lambdaMeasure_eq_withDensity`.

*Needs:* §§1.1, 1.2 and 1.3; PressureLawsAndTaggedPackets §1.2; StandardDistributions §11.6; Mathlib `ProbabilityTheory.stdGaussian_eq_map_pi_orthonormalBasis`, `ProbabilityTheory.gaussianReal_of_var_ne_zero`, `MeasureTheory.Measure.integral_comp_smul`, `MeasureTheory.lintegral_prod`, `integral_rpow_mul_exp_neg_mul_rpow`.

Locators: OAI26lib RankCircuits/Momentum/Defect.lean (map_radialLaw, map_ν), RankCircuits/Momentum/Homogeneous.lean (map_Λ, Λ_tail), RankCircuits/Momentum/Absolute.lean. The library states no density of Λ; (g) is written here.

*Status:* T1.

**Checks.**

- *The site space.* For n = 3, (g) gives the density Γ(2)·π^(−1)·‖x‖^(−4) = 1/(π‖x‖⁴) ≈ 0.318310 at ‖x‖ = 1. Then ∫_(‖x‖>s) dx/(π‖x‖⁴) = ∫_s^∞ 4πr²/(πr⁴) dr = 4/s. This agrees with (d): ∫ ‖g‖ dγ_Site = 2√(2/π) ≈ 1.595769, and √(2π)·2√(2/π) = 4.
- *The line and the plane.*
  - On ℝ the density is 1/x², and Λ({x > a}) = ∫_a^∞ dx/x² = 1/a, the unit half-space mass of PressureLawsAndTaggedPackets §1.2.
  - On ℝ² the density is Γ(3/2)·π^(−1/2)·‖x‖^(−3) = 1/(2‖x‖³). Integrating over the line x₁ = u gives ∫_ℝ dy/(2(u² + y²)^(3/2)) = 1/u², so again Λ({x₁ > a}) = 1/a.
- *Dilation to unit temperature.* (c) at a = 1/t says that the image of ν_t under x ↦ x/t is (1/t)·ν_1. This is the form used in 2.1(b).

### 1.5 Half-spaces and hinges

(e) Let x ∈ E with x ≠ 0, let a, t > 0, and put q = e^(−a/(t‖x‖)). Then:
- ν_t({z : ⟨x, z⟩ > a}) = q/(t(1 − q));
- Λ({z : ⟨x, z⟩ > a}) = ‖x‖/a.

Both measures give the set mass 0 when x = 0.

(f) *Hinge formula.* For x ∈ E and a, t > 0, the function z ↦ (⟨x, z⟩ − a)⁺ is ν_t-integrable. Its integral is ‖x‖·(−ln(1 − e^(−a/(t‖x‖)))), read as 0 at x = 0.

Route.
- (e), ν_t.
  - By countable additivity of M_E, ν_t = (2/t)·Σ_(n≥1) M_E(law of t·R/n).
  - Under M_E(law of t·R/n), ⟨x, z⟩ has the law of ⟨x, (t/n)·√(2V)·G⟩ for G with law γ_E, independent of V.
  - By StandardDistributions §3.11(b), the Laplace law as a Gaussian variance mixture, applied with b = t/n ≠ 0 and x ≠ 0, this is the Laplace law of StandardDistributions §3.1 with location 0 and scale (t/n)·‖x‖ > 0. Its mass above a > 0 is (1/2)·e^(−an/(t‖x‖)) = q^n/2.
  - Summing, ν_t({⟨x, z⟩ > a}) = (2/t)·Σ_(n≥1) q^n/2 = q/(t(1 − q)).
- (e), Λ. Apply PressureLawsAndTaggedPackets §1.2 to the unit vector x/‖x‖ and c = a/‖x‖. At x = 0 the set is empty. The library proves this half from (b) instead, by squeezing between ν_t and ν_t + ∂_t and letting t → ∞. That route is recorded under Checks.
- (f) The layer-cake formula (Mathlib `MeasureTheory.lintegral_comp_eq_lintegral_meas_lt_mul`) writes the integral as ∫_0^∞ ν_t({⟨x, z⟩ > a + u}) du. By (e) the integrand is q(u)/(t(1 − q(u))), with q(u) = e^(−(a+u)/(t‖x‖)). This is minus the derivative of u ↦ −‖x‖·ln(1 − q(u)), which tends to 0 as u → ∞. So the integral is −‖x‖·ln(1 − e^(−a/(t‖x‖))), which is finite.

In Suggested.lean, (f) is `integral_hinge_nuMeasure`.

*Needs:* §1.1; PressureLawsAndTaggedPackets §1.2; StandardDistributions §§3.1, 3.11 and 11.6; Mathlib `MeasureTheory.lintegral_comp_eq_lintegral_meas_lt_mul`.

Locators: OAI26lib RankCircuits/Momentum/Laplace.lean, RankCircuits/Momentum/Tails.lean (ν_halfspace, Λ_halfspace, integral_hinge_ν).

*Status:* T1.

*The manuscript's density.* OAI26RHE prints the density of the image of ν_t on a line through 0 as (2t·sinh(|r|/(2t)))^(−2). It is minus the derivative in a of (e) at ‖x‖ = 1: the derivative of 1/(t(e^(a/t) − 1)) is −e^(a/t)/(t²(e^(a/t) − 1)²) = −(2t·sinh(a/(2t)))^(−2). The library states no density.

**Checks.**

- *Unit values.* At t = a = ‖x‖ = 1, (e) gives 1/(e − 1) ≈ 0.581977 for ν_1 against 1 for Λ, and (f) gives −ln(1 − e^(−1)) ≈ 0.458675.
- *(e) agrees with (b).* Put y = a/(t‖x‖). Then Λ({⟨x, z⟩ > a}) − ν_t({⟨x, z⟩ > a}) = (1/t)·(1/y − 1/(e^y − 1)), which lies in [0, 1/t] because 1/(e^y − 1) ≤ 1/y ≤ 1/(e^y − 1) + 1. At y = t = 1 it is 1 − 0.581977 = 0.418023. Letting t → ∞ in this squeeze is the library's route to the Λ half of (e).
- *On a line.* The density (2t·sinh(|r|/(2t)))^(−2) is at most 1/r², the density of Λ on ℝ (1.4, Checks), since sinh u ≥ u. This is ν_t ≤ Λ on ℝ.

### Examples

On ℝ, Λ has density 1/x² and ν_t has density (2t·sinh(|x|/(2t)))^(−2). On ℝ³, Λ has density 1/(π‖x‖⁴) and ν_1 is the Bose measure (Layer 2). For every E, Λ − ν_t is the defect ∂_t, of mass 1/t when dim E ≥ 1.

### Dependencies

1.1 needs PressureLawsAndTaggedPackets §1.2 and StandardDistributions §11.6. 1.2 needs Mathlib only. 1.3 needs 1.1, 1.2 and StandardDistributions §11.6. 1.4 needs 1.1, 1.2, 1.3, PressureLawsAndTaggedPackets §1.2 and StandardDistributions §11.6. 1.5 needs 1.1, PressureLawsAndTaggedPackets §1.2 and StandardDistributions §§3.1, 3.11 and 11.6.

## Layer 2: the Bose measure in the family ν_t

### 2.1 ν_t, Λ and the Bose measures

On Site, with B_q, F_(q,s), β and β* of ArithmeticTensorProductFormula §9.1, and ν_t, Λ of Layer 1:

(a) ν_1 = B_0.

(b) For t > 0, ν_t = F_(0,1/t), which is Lebesgue measure with density t^(−4)·β(‖x‖/t).

(c) Λ = F_(0,0), which is Lebesgue measure with density 1/(π‖x‖⁴).

(d) For integers q ≥ 1, B_q + ν_(1/q) = ν_1. For integers q ≥ 1 and s > 0, F_(q,s) + ν_(1/(qs)) = ν_(1/s).

(e) For every three-dimensional real inner product space E and linear isometry j of Site onto E, ν_t and Λ of E are the images under j of ν_t and Λ of Site.

No single library statement says this. It is derived here from three library statements:
- the hinge formula 1.5(f);
- the hinge integrals of B_0 and the values of Z_0, ArithmeticTensorProductFormula §9.5(f), (g);
- the determination of B_0 by its hinge integrals, ArithmeticTensorProductFormula §11.5(6).

It also uses the mixtures of 1.1, 1.3(b), 1.4(c), (d), (g) and ArithmeticTensorProductFormula §9.3.

Route.
- (a)
  - ν_1 is s-finite with no mass at 0 (1.4(d)).
  - For u ∈ Site and a > 0, 1.5(f) at t = 1 makes the hinge (⟨u, x⟩ − a)⁺ ν_1-integrable, with integral −‖u‖·ln(1 − e^(−a/‖u‖)), and 0 at u = 0.
  - The B_0-integral of the same hinge is ‖u‖·ln Z_0(a/‖u‖) = −‖u‖·ln(1 − e^(−a/‖u‖)) (ArithmeticTensorProductFormula §9.5(f), (g)).
  - So ArithmeticTensorProductFormula §11.5(6) gives ν_1 = B_0. Integrability in a, which the general determination asks for, is step 2 of the route of §11.5 there.
- (b)
  - By 1.4(c) at a = 1/t, the image of ν_t under x ↦ x/t is (1/t)·ν_1 = (1/t)·B_0.
  - By ArithmeticTensorProductFormula §9.3(b) at s = 1/t, the image of F_(0,1/t) under the same map is (1/t)·B_0.
  - The map is a measurable bijection, so ν_t = F_(0,1/t). Its density is σ_0(1/t, ‖x‖) = t^(−4)·β(‖x‖/t).
- (c) By 1.4(g) at n = 3, Λ has density 1/(π‖x‖⁴) = β*(‖x‖), the density σ_0(0, ·) of F_(0,0).

  A second route, through the limit t → ∞, also works. Let A be a Borel set with A ⊆ {‖x‖ ≥ ε} for some ε > 0. Both masses of A are finite (1.4(d)), and 0 ≤ Λ(A) − ν_t(A) ≤ 1/t by 1.3(b). Moreover ν_t(A) = ∫_A σ_0(1/t, ‖x‖) dx → ∫_A β*(‖x‖) dx as t → ∞ by dominated convergence, from 0 ≤ σ_0 ≤ β*, σ_0(s, ·) → β* as s → 0 (ArithmeticTensorProductFormula §9.3(a)) and ∫_(‖x‖≥ε) β*(‖x‖) dx = 4/ε. So Λ and F_(0,0) agree on A. Both measures are null at 0, so they agree on every Borel set, by increasing exhaustion along the sets {‖x‖ ≥ 1/m}. On all of Site ∖ {0} the restriction is needed: the dominator has ∫_0^∞ 4r^(−2) dr = ∞, and both masses are infinite.
- (d) ArithmeticTensorProductFormula §9.3(c) gives B_q + F_(0,q) = B_0 and F_(q,s) + F_(0,qs) = F_(0,s). By (a) and (b), F_(0,q) = ν_(1/q), F_(0,qs) = ν_(1/(qs)) and F_(0,s) = ν_(1/s).
- (e) j carries γ_Site to γ_E (Mathlib `ProbabilityTheory.stdGaussian_map`). Being linear, it commutes with (g, r) ↦ r·g, so it carries M_Site(ρ) to M_E(ρ) for every ρ.

In Suggested.lean the site space is `Site`, Mathlib's `EuclideanSpace ℝ (Fin 3)`, and β and B_0 are `boseDensity` and `boseMeasure`, restated from ArithmeticTensorProductFormula §9.1 since a roadmap file imports no other roadmap's file; (a) is `nuMeasure_one_eq_boseMeasure`.

*Needs:* §§1.1, 1.3, 1.4 and 1.5; ArithmeticTensorProductFormula §§9.1, 9.3, 9.5 and 11.5; Mathlib `ProbabilityTheory.stdGaussian_map`.

Locators: derived here. The library statements used are at OAI26lib RankCircuits/Momentum/Tails.lean (integral_hinge_ν), HeckeWeil/Prism/KernelAPI.lean (bose_hinge, partition_full), HeckeWeil/Prism/Root/Unique.lean and RankCircuits/Bose/Hinge.lean (determination by hinge integrals), and HeckeWeil/Prism/Pupil/Kernel.lean (the instance behind Layer 9 of ArithmeticTensorProductFormula).

*Status:* T1.

**Checks.**

- *Half-spaces.* For a unit vector e, 1.5(e) at t = 1 gives ν_1({⟨e, z⟩ > a}) = e^(−a)/(1 − e^(−a)). This is the mean occupation m_0(a), the B_0-mass of the same half-space in the route of ArithmeticTensorProductFormula §9.5(f). At a = 1 it is ≈ 0.581977 = Z_0(1) − 1.
- *Below the limit density.* (b) at t = 2 and ‖x‖ = 1 gives the density 2^(−4)·β(1/2) ≈ 0.318229. This is below β*(1) = 1/π ≈ 0.318310, as ν_2 ≤ Λ (1.3(b)) requires.
- *Integrability in a.* ∫_0^∞ −ln(1 − e^(−y)) dy = Σ_(n≥1) 1/n² = π²/6 ≈ 1.644934. So the hinge integrals are integrable in a, as the determination asks.
- *The constant of β.* For a measure on Site with density β(‖x‖), the image under ⟨e, ·⟩ for a unit e has density 2π·∫_(|s|)^∞ β(r)·r dr at s, so its half-space mass m(a) has m″(a) = 2π·a·β(a). For m(a) = 1/(e^a − 1), the half-space mass of ν_1 in the first Check, m″(a) = cosh(a/2)/(4·sinh³(a/2)), which is 2π·a·β(a) for β(a) = cosh(a/2)/(8π·a·sinh³(a/2)); at a = 1 both are ≈ 1.992295. The constant 4π in place of 8π would double the right side.

### Examples

ν_1 = B_0. The hinge integral of B_0 at a = ‖u‖ = 1 is ln Z_0(1) ≈ 0.458675, the value of 1.5(f) at t = 1.

### Dependencies

2.1 needs 1.1, 1.3, 1.4, 1.5 and ArithmeticTensorProductFormula §§9.1, 9.3, 9.5 and 11.5.

## Layer 3: prices and crude prices on a set of sites

This layer states the prices of ArithmeticTensorProductFormula at a nonarchimedean absolute value, on any set of sites, by five laws. It then defines crude prices, which ask only a binary sum bound, and proves folding and the exact direct-sum law for them at every absolute value.

### 3.1 Layouts, labels, wires, pure kernels and block families

(a) The definitions are these.
- *Layouts.*
  - A layout L of a set X, finite or not, on S is a family of equivalence relations ~_a on X (a ∈ S) that separates and glues, as in ArithmeticTensorProductFormula §2.2(b). The empty set is allowed.
  - Its support is the set of sites where ~_a is not the full relation.
  - For finite X this is §2.2(b) there. For finite nonempty X the support has at most log₂|X| sites, and for X = ∅ it is empty.
  - For infinite X the support may be infinite. Statements that need a finite support say so (5.4(h), 6.3(a)).
  - A layout with finite support is a separating view of ArithmeticTensorProductFormula §3.1(a).
  - Products and atoms are as in §2.2(b) there.
- *Transport.* For f : S → S′, f_*L is the push-forward of ArithmeticTensorProductFormula §3.1(a): the point b sees what every a with f(a) = b sees. It is again a layout. Separation is that of L. To glue a family (x_b)_(b∈S′), glue (x_(f(a)))_(a∈S) in L.
- *Local maps.* A map φ from a layout M of Y to a layout L of X is local if y ~_a y′ implies φ(y) ~_a φ(y′) for every a.
- *Labels and wires.*
  - For nonempty finite s ⊆ S and X, the label Δ_s(X) is the tensor on X^s, in which the point a ∈ s sees the a-th coordinate, equal to 1 on constant tuples and 0 elsewhere.
  - wire_ab(X) is the identity matrix on X × X, with the first index seen at a and the second at b.
- *Pure kernels.* A pure kernel from a layout L of X to a layout M of Y is a function f : X × Y → K of the form c·Π_(a∈s₀) f_a, with s₀ ⊆ S finite, c ∈ K and each f_a seen at a by L × M. Its image of T : X → K is U(y) = Σ_x T(x)·f(x, y). The pure kernels are the local matrices of ArithmeticTensorProductFormula §2.2(b), read as kernels: add factors 1 at the points of the supports outside s₀.
- *Block families.* Tensors T_i on L form a block family on a nonempty finite s if, at every a ∈ s, no two different members are nonzero at elements with the same data at a.

In Suggested.lean, data on a set of sites is a family of equivalence relations on X, one for each site. A layout is such a family satisfying `IsLayout`; products are `prodData`, support in a finite set is `IsSupportedIn`, local maps are `IsLocalMap`, pure kernels are `IsPureKernel` and block families are `IsBlockFamily`. The label Δ_s(2), on the tuples s → {0, 1}, is `labelTensor`, and its layout L_s is `labelData`.

*Needs:* ArithmeticTensorProductFormula §§2.2 and 3.1.

Locators: OAI26lib Transcendence/Tensor/Layout.lean (Layout, atom, prod, map, supp, At, Local, Pure, Res, shared), ExtendedRiemannHypothesis/Price/Defs.lean (IsBlock). The library's layouts are of any type and ask no finiteness of the support.

*Status:* definition.

**Checks.**

- *Infinite support.* X = {0, 1}^ℕ on S = ℕ, with n seeing the n-th coordinate, separates and glues. It is a layout with support ℕ, and not a view of finite support.
- *Merging sites.* For the dense layout {0, 1}² at a and b, and f sending both a and b to c, f_*L = atom_c({0, 1}²): the point c sees both letters.
- *Labels and wires.* For two sites, Δ_({a,b})(X) is wire_ab(X) under X^({a,b}) = X × X, since the constant tuples are the diagonal. For one site, Δ_({a})(X) is the all-ones vector on atom_a(X).

### 3.2 Prices at a width function

(b) Let v be a nonarchimedean absolute value on K and W a width function on S. A price on S at W for v is a price at the tariff (v, flag off, scale 1) on S at W (ArithmeticTensorProductFormula §2.3(c)). Its pair distance is d(a, b) = W({a, b}).

A function P that assigns P(L, T) ∈ ℝ ∪ {−∞} to every layout L of a finite set X on S and every T : X → K is such a price exactly when it satisfies these five laws:
1. P(L, T) = −∞ exactly when T = 0.
2. P(L × M, T ⊗ U) = P(L, T) + P(M, U).
3. P(L, cT) = ln v(c) + P(L, T) for c ∈ K.
4. P(M, U) ≤ P(L, T) whenever U is the image of T under a pure kernel f with v(f(x, y)) ≤ 1 for all x, y.
5. P(L, Σ_i T_i) = soft_(W(s))(P(L, T_i))_i for every nonempty finite s containing the support of L and every finite block family (T_i) on s.

Moreover, P/ln 2 read on dense layouts is a local price for v at W (ArithmeticTensorPrices §8.4), with legs grouped at their sites. Every local price for v at W arises in this way, and dense layouts determine P (ArithmeticTensorProductFormula §2.4(d)).

Route.
- At this tariff, charge(r) = ln r, c_C = 0, and ‖·‖_C is the maximum norm (ArithmeticTensorProductFormula §2.1). So laws (1), (2), (3) and (5) of §2.3(c) there are (1), (2), (3) and (5) here.
- *Law (4) there gives (4).* A pure kernel with entries of absolute value at most 1 is a local matrix of operator norm at most 1, by the ultrametric inequality, and the charge of a number at most 1 is at most 0.
- *(3) and (4) give law (4) there.* Let A ≠ 0 be a local matrix. Write A = μ·⊗_a B_a, dividing each factor by one of its entries of largest absolute value. Then the entries of ⊗_a B_a have absolute value at most 1, and ‖A‖_op = v(μ) (the route of ArithmeticTensorProductFormula §2.4(d)). So P(M, AT) = ln v(μ) + P(M, (⊗_a B_a)T) ≤ charge‖A‖_op + P(L, T). For A = 0 the left side is −∞.
- Law (6) of §2.3(c) follows from the other five (ArithmeticTensorProductFormula §2.4(d)).
- The last paragraph of (b) is the first three clauses of ArithmeticTensorProductFormula §2.4(d).

In Suggested.lean a candidate price is a `PriceFn`, a value in ℝ ∪ {−∞} for every set X, every family of data on X and every tensor on X; the laws constrain it on layouts of finite sets. The soft maximum in nats is `softMax`, and the five laws with the two conditions on W and the condition on v form `IsPrice`.

*Needs:* §3.1; ArithmeticTensorProductFormula §§2.1, 2.3 and 2.4; ArithmeticTensorPrices §§8.1, 8.2, 8.3 and 8.4.

Locators: OAI26lib ExtendedRiemannHypothesis/Price/Defs.lean (soft, IsBlock, FlexPrice, Price). The comparison with ArithmeticTensorProductFormula is written here.

*Status:* definition; the equivalence is T1.

**Checks.**

- *The entry size.* P(L, T) = ln max_x v(T(x)) is a price at the zero width function: laws (1)–(3) are multiplicativity of the maximum, (4) is the ultrametric inequality, and in (5) the members of a block family have disjoint supports. Its pair distance is 0.
- *The ultrametric inequality is needed.* For the usual absolute value on ℚ, the kernel with entries 1 from two points to one point has entries of absolute value 1 but operator norm 2 for the maximum norm. So law (4) of §2.3(c) would not give law (4) here, and (b) is stated for nonarchimedean v only.

### 3.3 Crude prices and their width

(c) Let v be any absolute value on K, k a real number, and choose a flag, on or off. A crude price of charge k on S assigns P(L, T) ∈ ℝ ∪ {−∞} to every layout L of a finite set on S and every T, and satisfies the following laws:
- (1) and (2) of 3.2;
- (3′) P(L, cT) = k·ln v(c) + P(L, T) for c ∈ K, with k·ln v(0) read as −∞ (Conventions);
- (4′) P(M, U) ≤ P(L, T) whenever U is the image of T under a pure kernel f such that, for every x:
  - with the flag on, v(f(x, y)) ≤ 1 for all y;
  - with the flag off, Σ_y v(f(x, y)) ≤ 1;
- (5′) for every nonempty finite s some real c_s has P(L, T + U) ≤ max(P(L, T), P(L, U)) + c_s for all layouts L supported in s and all T, U.

Its width is w_P(s) = P°(L_s, Δ_s(2))/ln 2 for nonempty finite s, where L_s is the layout of the label, and w_P(∅) = 0. Its distance is w_P({a, b}).

Let P be a crude price, s ⊆ S nonempty and finite, and L a layout supported in s.

(i) Some c ≥ 0, depending only on P and s and not on L, has the following property. If m ≥ 1, b ∈ ℝ ∪ {−∞} and P(L, T_i) ≤ b for all i ≤ m, then P(L, T_1 + ⋯ + T_m) ≤ b + c·ln m.

(ii) w_P(s) ≥ 0, and P(Δ_s(X)) = w_P(s)·ln|X| for every nonempty finite X. With the flag on, w_P({a}) = 0.

Route.
- (i)
  - By (5′) and induction on j, a sum of at most 2^j terms of value at most b has value at most b + j·max(c_s, 0): split it into two sums of at most 2^(j−1) terms. The zero tensor has value −∞ ≤ b.
  - For m ≥ 2, the least j with m ≤ 2^j has j·ln 2 ≤ 2·ln m. So c = 2·max(c_s, 0)/ln 2 works.
  - For m = 1 there is nothing to prove.
- (ii) Nonnegativity. The scalar 1 on the one-point layout has value 0, by law (2). Restricting Δ_s(X) to one constant tuple is a pure kernel with entries 0 and 1 and one entry for each x, which meets both column bounds. So P(Δ_s(X)) ≥ 0.
- (ii) Proportionality.
  - If |X|^m ≤ |Y|^n, an injection of X^m into Y^n makes the m-th power of Δ_s(X) the image of the n-th power of Δ_s(Y) under a pure kernel with entries 0 and 1 and at most one nonzero entry for each x. So m·P(Δ_s(X)) ≤ n·P(Δ_s(Y)).
  - These inequalities for all m and n, in both directions, with Y of two elements, give P(Δ_s(X)) = w_P(s)·ln|X|.
- (ii) One site. With the flag on, the kernel from the one-point layout to the all-ones vector of atom_a(2) has entries 1. So w_P({a})·ln 2 ≤ 0.

In Suggested.lean crude prices are `IsCrudePrice`, the charge k·ln r, read as −∞ at r = 0, is `logCharge`, and the width w_P is `crudeWidth`.

*Needs:* §§3.1 and 3.2; Mathlib `AbsoluteValue`.

Locators: OAI26lib RankCircuits/QPrice/Defs.lean (ColumnBound, QPrice, width, dist), RankCircuits/QPrice/Crude.lean (crude), RankCircuits/QPrice/Width.lean (width_nonneg, width_empty, val_shared), RankCircuits/QPrice/Bounds.lean (na_kernel, width_singleton_na).

*Status:* (c) definition; (i) T1; (ii) T2.

Route detail: Defs.lean and the statement crude were read; Width.lean and Bounds.lean are cited at the declarations named in the Locators line.

The manuscript's paragraph on recognising the direct-sum rule (OAI26RHE §3.2.1.2, p. 127) assumes a bound C_S·ln m on sums of m terms. The library assumes only the binary bound (5′) and derives (i).

**Checks.**

- *The ℓ¹ crude price.* For the usual absolute value on ℚ, P(L, T) = ln Σ_x |T(x)| is a crude price of charge 1 with the flag off:
  - laws (1)–(3′) hold since the ℓ¹ norm is multiplicative under ⊗;
  - (4′) is Σ_y |Σ_x T(x)·f(x, y)| ≤ Σ_x |T(x)|·Σ_y |f(x, y)|;
  - (5′) holds with c_s = ln 2.

  Δ_s(2) has two entries 1, so w_P(s) = 1 for every nonempty s, singletons included. Hence the flag-on hypothesis of the last clause of (ii) cannot be dropped. The rest of (ii) holds: P(Δ_s(X)) = ln|X|. (i) holds with c = 1, below the c = 2 of the route.
- *The charge is forced.* If some c ∈ K has 0 < v(c) < 1, then the kernel c times the identity meets both column bounds. So (4′) and (3′) give k·ln v(c) ≤ 0, and k ≥ 0.

### 3.4 Folding and direct sums

(iii) *Folding.* P(L, Σ_i T_i) ≤ soft_(w_P(s))(P(L, T_i))_i for every finite family (T_i).

(iv) *Direct sums.* Equality holds in (iii) for block families on s.

Route (outline).
- *The method of types* (LargeDeviations §6.1). The n-th power of Σ_i T_i is the sum over words of length n. Words with the same letter counts are copies of one word under local bijections.
- *Copies.* A sum of m copies of a tensor R costs at most P(R) + w_P(s)·ln m. Equality holds when the copies form a block family, through the label Δ_s(m) and pushes along local maps (Block.lean).
- *For (iii).* The crude bound (i) over the polynomially many count vectors costs O(ln n).
- *For (iv).* One count vector is cut out by a multiplier with entries 0 and 1 at one site (Block.lean).
- *The limit.* In both cases n·soft_(w_P(s))(P(L, T_i))_i is the soft maximum, over count vectors, of the value of one word plus w_P(s)·ln(number of its words). Divide by n and let n → ∞ (Direct.lean, fold and direct).

In Suggested.lean, (iii) and (iv) are `crudePrice_fold` and `crudePrice_direct`.

*Needs:* §3.3; LargeDeviations §6.1.

Locators: OAI26lib RankCircuits/QPrice/Block.lean (val_copies, val_block_subtype), RankCircuits/QPrice/Direct.lean (fold, direct).

*Status:* T2.

Route detail: the statements fold and direct were read; Block.lean is cited at val_copies and val_block_subtype.

Other roadmaps have three cases of (iii) and (iv) at the trivial absolute value, where every restriction is allowed:
- SpectralPointsOfPlacedTensors §§4.2 and 4.4: functions with a sum constant;
- ArithmeticTensorPricesPartII §9.0, route step 2: profiles on the plane;
- PlanarPricesInPositiveCharacteristic §1.4: dual-test prices.

ArithmeticTensorProductFormulaPartIII §§3.2(i) and 3.3(ii) state the two laws, from a crude bound on s, at every tariff of ArithmeticTensorProductFormula §2.1, for functions that obey every other law of a price at the tariff, the leg-moving law (6) of ArithmeticTensorProductFormula §2.3 included, with folding at the width equal to its shared-bit rate at s plus |s|·c_C. At a nonarchimedean tariff of scale k such a function is, on s, a crude price of charge k with the flag on, its shared-bit rate at s is its width w_P(s), and c_C = 0, so the two give the same laws. With the tariff's flag on they reach functions that are no crude price. The ℓ² size ln‖T‖₂ for the usual absolute value on ℚ rises from 0 to ln √2 under the kernel with entries 1 from the one-point layout to atom_a(2), which meets the flag-on bound. It rises from ln √2 to ln 2 under the kernel with entries 1 from atom_a(2) to the one-point layout, which meets the flag-off bound. Here no law (6) is assumed, and folding holds at w_P(s) itself. 3.5(v) uses (iii) and (iv) at nontrivial v.

**Checks.**

- *The ℓ¹ crude price* (3.3, Checks). There w_P(s) = 1. (iii) reads ‖Σ_i T_i‖₁ ≤ Σ_i ‖T_i‖₁, the triangle inequality. (iv) holds because the members of a block family have disjoint supports, so their ℓ¹ norms add.
- *The entry size* (3.2, Checks) is a crude price of charge 1 with the flag on and w_P = 0. (iii) reads max_x v(Σ_i T_i(x)) ≤ max_i max_x v(T_i(x)), the ultrametric inequality, with soft_0 the maximum.

### 3.5 Crude prices and prices; dual-test prices

(v) Let P be a crude price with the flag on, and v′ a nonarchimedean absolute value with ln v′ = k·ln v on K ∖ {0}. Then P is a price on S at w_P for v′. Conversely, for k ≥ 0:
- a price at W for such a v′ is a crude price of charge k for v with the flag on, with w_P(s) = W(s) for nonempty s;
- if v is nonarchimedean, then c ↦ v(c)^k, read as 0 at c = 0 (also for k = 0), is a nonarchimedean absolute value.

(vi) Let p be a dual-test price on S over K (ArithmeticTensorPricesPartII §8.4). Then (ln 2)·p on nonzero tensors, with −∞ at 0, is a price on S at the width function w_p for the trivial absolute value.

Route.
- (v), from crude prices to prices. Law (3) is (3′). For (4): with the flag on, a pure kernel whose entries have k·ln v ≤ 0 lowers values (Bounds.lean). Law (5) is (iv), and w_P({a}) = 0 is (ii).
- (v), the converse. Laws (2)–(4) read back. (5′) comes from ArithmeticTensorPrices §9.2(a), and w_P = W from ArithmeticTensorPrices §9.2(b). The laws of an absolute value for c ↦ v(c)^k are direct.
- (vi) PlanarPricesInPositiveCharacteristic §1.4 makes p, with −∞ at 0, a local price for the trivial absolute value at w_p. By the dictionary of 3.2(b), ln 2 times it is a price at w_p: soft_w in bits of values F, multiplied by ln 2, is soft_w in nats of the values (ln 2)·F.

*Needs:* §§3.2, 3.3 and 3.4; ArithmeticTensorPrices §9.2; ArithmeticTensorPricesPartII §8.4; PlanarPricesInPositiveCharacteristic §1.4.

Locators: OAI26lib RankCircuits/QPrice/Nonarch.lean (toPrice, ofPrice, ofPrice_width, toUnitPrice, ofUnitPrice, exists_target), RankCircuits/QPrice/Bounds.lean.

*Status:* (v) T2; (vi) T1.

Route detail: the statements of Nonarch.lean were read.

**Checks.**

- *The flag matters in the converse.* The ℓ¹ crude price of 3.3 is not monotone under the kernel with entries 1 from the one-point layout to atom_a(2): its value rises from 0 to ln 2. That kernel meets the flag-on bound but not the flag-off bound.
- *Powers of absolute values.* For the 3-adic absolute value and k = 2, c ↦ |c|₃² is nonarchimedean. For the usual absolute value on ℚ and k = 2, c ↦ |c|² is not an absolute value, since |1 + 1|² = 4 > 2. So the last clause of (v) needs v nonarchimedean.
- *Two sites* (PlanarPricesInPositiveCharacteristic §1.4, Checks). On {a, b} with d_p(a, b) = g > 0, (ln 2)·p of E_ab(2) is g·ln 2. This is the direct-sum value soft_g(0, 0) = g·ln 2 of the block family e₀ ⊗ e₀, e₁ ⊗ e₁.

### Examples

The entry size at the zero width function is a price for every nonarchimedean v. The ℓ¹ size is a crude price of charge 1 with the flag off for the usual absolute value. ln 2 times a dual-test price is a price for the trivial absolute value.

### Dependencies

3.1 needs ArithmeticTensorProductFormula §§2.2 and 3.1. 3.2 needs 3.1, ArithmeticTensorProductFormula §§2.1, 2.3 and 2.4, and ArithmeticTensorPrices §§8.1–8.4. 3.3 needs 3.1 and 3.2. 3.4 needs 3.3 and LargeDeviations §6.1. 3.5 needs 3.2–3.4, ArithmeticTensorPrices §9.2, ArithmeticTensorPricesPartII §8.4 and PlanarPricesInPositiveCharacteristic §1.4.

## Layer 4: the geometry of a price

Throughout, K is a field, v a nonarchimedean absolute value on K, W a width function on a set S, and P a price on S at W for v, with pair distance d. The definitions are these.
- *Pull-backs.* For f : S′ → S, the pull-back P∘f assigns to a layout L on S′ the value P(f_*L, T).
- *Extensions.* A price Q on S′ at W′ for v extends P along f : S → S′ if Q(f_*L, T) = P(L, T) for every layout L on S.
- *Fractions.* For a pseudometric d, a point m is at fraction t ∈ [0, 1] between a and b if d(a, m) = t·d(a, b) and d(m, b) = (1 − t)·d(a, b).

### 4.1 Distances, pull-backs, powers and extensions

(a) The following hold.
- d is a pseudometric, and P(wire_ab(X)) = d(a, b)·ln|X| for nonempty finite X.
- P∘f is a price at s ↦ W(f(s)) for v, with distance d(f(a), f(b)).
- For r > 0, r·P is a price at r·W for v^r.
- If Q at W′ extends P along f, then W′(f(s)) = W(s) for nonempty s, and d_Q(f(a), f(b)) = d(a, b).

Route. The first clause is ArithmeticTensorPrices §9.2(b), (d) through 3.2(b). Pull-backs and powers follow from the laws, since v^r is nonarchimedean for r > 0 (Basic.lean). For extensions, W′(f(s)) and W(s) are the values of the same label.

*Needs:* §§3.1 and 3.2; ArithmeticTensorPrices §9.2.

Locators: OAI26lib RankCircuits/PriceGeometry/Basic.lean (d, pull, Extends, scalePow, scale_triv).

*Status:* T2.

**Checks.**

- *Merging all sites.* For f constant with value a, the width s ↦ W(f(s)) of P∘f vanishes on every nonempty finite s, since f(s) = {a}. So its pair distance is 0, and its labels have price W({a})·ln|X| = 0. At ∅ it is W(∅), which a width function leaves free. The pull-back is the entry size: (P∘f)(L, T) = ln max_x v(T(x)) for every T ≠ 0, since f_*L is the atom at a, where every matrix is a local matrix, so laws (3) and (4) compare T in both directions with its largest entry on the one-point layout. So prices that see the geometry change: for the cut price with g = 1 at the trivial absolute value on {a, b} (ArithmeticTensorProductFormula §2.3, Checks), the matrix with rows (1, 1) and (0, 1), first index at a and second at b, has price ln 2 ≈ 0.693147, and its pull-back has price ln 1 = 0. The pull-back is not 0 on all tensors: at the 3-adic absolute value the one-entry tensor 3 has price ln|3|₃ = −ln 3 ≈ −1.098612.
- *Powers.* For the 3-adic absolute value and r = 1/2, v^r is a nonarchimedean absolute value, and (1/2)·P is a price at W/2 for it.

### 4.2 Wire laws

(b) d is Busemann convex and satisfies the crossing inequality, both as in ArithmeticTensorPricesPartII §6.1. Both laws hold also for every function on S × S that is a limit, entry by entry along an ultrafilter, of pair distances of prices on S, where the field, the nonarchimedean absolute value and the width function may change along the limit.

Route (outline).
- *Why the cited proof does not apply.* ArithmeticTensorPricesPartII §6.1 proves the two laws for functions that are monotone under every restriction. A price for a nontrivial v is monotone only under the kernels of law (4), so that proof is not quoted. The library proves the laws for the distance w_P({a, b}) of every crude price, and applies them to P through 3.5(v) at k = 1.
- *The crossing inequality* follows steps 1 and 2 of ArithmeticTensorPricesPartII §6.1, with kernels of integral entries:
  - a cut through an alphabet with entries of absolute value at most 1 costs at most a charge in distances (Cut.lean);
  - for v ≤ 1 on the integers, the crossing factorisations, which have integer entries, together with the sum bound 3.4(iii) for two summands, leave one of two cuts (Crossing.lean).
- *Busemann convexity*, for every crude price, comes from the convexity of a two-leg landscape over grid placements (Landscape.lean), on the plan of step 3 of ArithmeticTensorPricesPartII §6.1 but with other cuts:
  - the wire of a moving leg times an auxiliary wire is the sum of the two summands of the exterior decomposition of a doubled wire, the tool of the route of ArithmeticTensorPricesPartII §1.1 (Slant.lean, Splice.lean);
  - each summand is a cut, with factors of entries 0 and ±1, through an alphabet of controlled size;
  - the sum bound for two summands keeps one of them (Controls.lean);
  - the legs are treated one at a time (Grid.lean), and tensor powers make the loss vanish (Landscape.lean).
- *Limits.* Assembly.lean carries both laws to limits of distances, which 4.6 needs.
  - The pseudometric laws and the crossing inequality are inequalities among finitely many distances, so they pass to every limit.
  - Busemann convexity is not a closed condition: its hypothesis, that a point lies at fraction t between two others, is a pair of equalities, which a limit can satisfy when no member does (Checks).
  - The landscape estimate is robust instead. Let t ∈ (0, 1), and fix bounds on the wire values between the points of the two legs whose combination with weights 1 − t and t at the ends is below a number b. It gives η > 0 such that every price meeting these bounds, with bounded distances and with both legs at fraction t up to η, has wire value at most b between the middle points.
  - Take as bounds the wire values of the limit plus ε/2, and b their combination plus ε. Along the limit the prices eventually qualify, so the limit satisfies the convexity inequality up to ε, for every ε > 0. At t = 0 and t = 1 the triangle inequality suffices (Assembly.lean, knot_convex, convex, laws).

*Needs:* §§3.3, 3.4, 3.5 and 4.1; ArithmeticTensorPricesPartII §§1.1 and 6.1.

Locators: OAI26lib RankCircuits/PriceGeometry (Cut.lean: estimate, val_join; Crossing.lean: finite_cross; Landscape.lean: landscape; Slant.lean: level_bound; Splice.lean: splice; Controls.lean: Controls.split; Grid.lean: bootstrap; Assembly.lean: knot_convex, convex, laws), Transcendence/Tensor/WireGeometry/Defs.lean (Between, WireLaws).

*Status:* T2.

Route detail: the statements of PriceGeometry/Assembly.lean were read; the other files are cited at the declarations named in the Locators line.

**Checks.**

- *Metric midpoints are unique.* If z and z′ are both at fraction t between a and b, Busemann convexity with a = a′ and b = b′ gives d(z, z′) ≤ 0. In the ℓ¹ square {(0, 0), (1, 0), (0, 1), (1, 1)}, the points (1, 0) and (0, 1) are both at fraction 1/2 between (0, 0) and (1, 1), at ℓ¹ distance 2. So no price has these four ℓ¹ distances on four sites.
- *Busemann convexity is not a closed condition.* On four points p, m, p′, m′ in this cyclic order, let d_n (n ≥ 1) give the four sides 1 and the two diagonals d_n(p, p′) = d_n(m, m′) = 2 − 1/n. Every triangle inequality among three distinct points is strict (1 + 1 > 2 − 1/n and 1 + (2 − 1/n) > 1). So a point at fraction t between two points a ≠ b is a with t = 0 or b with t = 1, a point at any fraction between a and a is a, and d_n is Busemann convex. As n → ∞, d_n tends to the ℓ¹ square of the Check above, which is not. By the second sentence of (b), d_n is the distance table of no price for all but finitely many n.

### 4.3 Limits

(e) Let P_i (i in a set ι) be prices on S at widths W_i for v, and u an ultrafilter on ι. Suppose that for all a, b some C has d_i(a, b) ≤ C for u-almost all i. Then some width W and price P at W for v have, along u and for all L, T, a, b and nonempty s:
- P_i(L, T) → P(L, T) in ℝ ∪ {−∞};
- d_i(a, b) → d(a, b);
- W_i(s) → W(s).

Route. Values and widths are bounded above along u through the pair distances (Compact.lean). Values of nonzero tensors are bounded below by the entry bound P_i(L, T) ≥ ln max_x v(T(x)), the same for every i since v is fixed. It follows from law (4), since restricting T to one entry is a pure kernel with entries 0 and 1, and from law (3), since the scalar 1 on the one-point layout has value 0 by laws (1) and (2); it is the entry bound of ArithmeticTensorPrices §9.1 in nats. So the limits exist in compact intervals, and law (1) passes to the limit. Laws (2)–(5) are closed conditions, soft maxima being continuous in the width (Compact.lean).

*Needs:* §§3.2 and 4.1; Mathlib `Ultrafilter`, `Filter.limUnder`.

Locators: OAI26lib RankCircuits/PriceGeometry/Compact.lean (compact).

*Status:* T2.

ArithmeticTensorPricesPartII §8.4(c) states compactness for dual-test prices; (e) is the form for prices at a width function.

**Checks.**

- *The bound is needed.* Let P_0 be a cut price at the trivial absolute value on {a, b} with g = 1 (ArithmeticTensorProductFormula §2.3, Checks), and, for integers i ≥ 1, P_i = i·P_0, a price at i·W_0 for the same absolute value by 4.1(a). Then d_i(a, b) = i. Along a nonprincipal ultrafilter u on the integers i ≥ 1, no C bounds d_i(a, b) for u-almost all i, and P_i(wire_ab(2)) = i·ln 2 tends to +∞, so it has no limit in ℝ ∪ {−∞}. Along the principal ultrafilter at one i the bound holds and every limit is the value at i.

### 4.4 Insertion

(d) Let I be a set, a, b : I → S maps and t : I → [0, 1]. Then there are a width W′ on S ⊔ I and a price Q on S ⊔ I at W′ for v such that Q extends P along the inclusion and each i ∈ I is at fraction t_i between a_i and b_i for d_Q.

Route (outline).
- *One tensor.* Below a flexible price whose values on sums, in all tensor powers, are bounded by soft maxima at a positive width lies a price agreeing with it on one given tensor (Insert.lean, through ExtendedRiemannHypothesis/Price/Envelope and 3.5(v)).
- *All tensors.* Hence, below a flexible price that agrees with P on the layouts transported along a map, lies a price extending P along it. Build it on one tensor, then on finitely many through their product, then on all of them by 4.3(e) (Insert.lean).
- *Convex combinations.* A convex combination of two extensions of P is such a flexible price. So some extension has distances at most the combination of theirs.
- *Adding the points.* The points of I are added one at a time, from the two pull-backs that put the new point at a_i and at b_i; all of them are added by 4.3(e).
- *The fractions.* The bounds d(x, i) ≤ (1 − t_i)·d(x, a_i) + t_i·d(x, b_i) at x = a_i and x = b_i, with the triangle inequality, give the two fractions (Insert.lean).

*Needs:* §§3.5, 4.1 and 4.3; ArithmeticTensorPrices §8.3.

Locators: OAI26lib RankCircuits/PriceGeometry/Insert.lean (insert_many), RankCircuits/PriceGeometry/Assembly.lean (insert_raw, insert_cl).

*Status:* T2.

Route detail: the statements insert_raw and insert_cl of Assembly.lean were read; Insert.lean is cited at insert_many.

ArithmeticTensorPricesPartII §8.4(c) states insertion for dual-test prices.

**Checks.**

- *Fraction 0.* If t_i = 0, the conditions force d_Q(a_i, i) = 0. So i is a copy of a_i: moving a leg between them costs d_Q·ln|X| = 0 (ArithmeticTensorPrices §9.2).

### 4.5 The CN inequality for classes of pseudometrics

This section cites a general fact whose subject is ArithmeticTensorPricesPartII Layer 6, after its §6.2. ArithmeticTensorProductFormulaPartIII states it as its §6.1(a), with that placement, and proves it, for every member of the class, by step 2 of the route of ArithmeticTensorPricesPartII §6.2. It carries the label (f) here, under which 4.6 and the later parts of the family cite it (Scope and ownership).

(f) The CN inequality for classes of pseudometrics, cited from ArithmeticTensorProductFormulaPartIII §6.1(a). It concerns a class 𝒞 of pseudometrics on nonempty finite sets as in ArithmeticTensorPricesPartII §6.2:
- closed;
- stable under pull-backs and positive multiples;
- with insertion of a point at every fraction;
- whose members satisfy the two laws of its §6.1.

For d ∈ 𝒞 a pseudometric on I and o ∈ I at fraction t between x and y, in the sense of this layer (d(x, o) = t·d(x, y) and d(o, y) = (1 − t)·d(x, y), the convention of the cited section), it gives d(o, z)² ≤ (1 − t)·d(x, z)² + t·d(y, z)² − t(1 − t)·d(x, y)² for every z ∈ I. At t = 1/2 this is the CN inequality of CATZeroSpaces §1.1; at a general fraction t it is the inequality of Tau Ceti `TauCeti.IsGeodesicSegment.dist_sq_le` along a geodesic of a CAT(0) space.

Proof: cited. ArithmeticTensorProductFormulaPartIII §6.1 proves it by step 2 of the route of ArithmeticTensorPricesPartII §6.2, which concludes this inequality for every member d with o at fraction t between x and y. That step takes a member e ≤ d of least entry sum that agrees with d on the pairs containing o and on {x, y}. In a realisation of e the segments from o form sectors, which are Euclidean by step 1 there. Two laws of cosines then give the inequality for e, and so for d. No other proof is planned here.

*Needs:* ArithmeticTensorProductFormulaPartIII §6.1; ArithmeticTensorPricesPartII §§6.1 and 6.2; CATZeroSpaces §§1.1 and 6.2; Mathlib `InnerProductSpace.ofNorm`.

Locators: OAI26lib Transcendence/Tensor/WireGeometry/Comparison.lean (Family.cat).

*Status:* cited: the statement from ArithmeticTensorProductFormulaPartIII §6.1(a), its proof from step 2 of the route of ArithmeticTensorPricesPartII §6.2.

**Checks.**

- *Euclidean equality.* In ℝ², o = (1, 0) is at fraction 1/2 between x = (0, 0) and y = (2, 0). For z = (1, 1) both sides equal 1: (1/2)·2 + (1/2)·2 − (1/4)·4 = 1.
- *A tripod.* In the tree with centre o and three legs of length 1 to x, y and z, o is at fraction 1/2 between x and y. The inequality reads 1 ≤ (1/2)·4 + (1/2)·4 − (1/4)·4 = 3.
- *ℓ∞ is excluded.* In ℓ∞ on ℝ², m = (1, 1) is at fraction 1/2 between a = (0, 0) and b = (2, 0). For z = (1, −1) the inequality would read 4 ≤ (1/2)·1 + (1/2)·1 − (1/4)·4 = 0. So the ℓ∞ distance on these four points lies in no such class.

### 4.6 The CN inequality for prices

(c) If m is at fraction t between a and b for d, then d(m, z)² ≤ (1 − t)·d(a, z)² + t·d(b, z)² − t(1 − t)·d(a, b)² for every z ∈ S.

Route. The tables of pair distances of all prices, over all fields, on nonempty finite sets of sites, closed up, form a class as in ArithmeticTensorPricesPartII §6.2:
- it is closed by construction;
- it is stable under pull-backs and positive multiples by 4.1(a), and both pass to limits, being continuous in the table;
- it allows insertion by 4.4(d). For a limit d of tables d_n on a finite set I, with a, b ∈ I and t ∈ [0, 1], extend each d_n by 4.4(d) to a table e_n on I ⊔ {∗} with ∗ at fraction t between a and b. Then e_n(∗, x) ≤ t·d_n(a, b) + d_n(a, x) is bounded in n, so a subsequence of the e_n converges entry by entry. Its limit lies in the class, restricts to d on I and has ∗ at fraction t between a and b, since the two equalities pass to the limit (Assembly.lean, insert_cl);
- its members satisfy the laws by the second sentence of 4.2(b), on limits of tables.

So 4.5(f) applies on the finite set {a, b, m, z}, pulled back along the inclusion.

In the library, 4.2(b), 4.4(d) and (c) are one proposition about all prices at once, proved by its own term. The library's forms of 6.6(j), and of the convexity and extrusion steps of Layer 7 (7.5, 7.3) on which 7.4 rests, take it as a hypothesis, which that term supplies. So no statement of Layers 6–9 carries a hypothesis here.

In Suggested.lean, (c) is `price_dist_sq_le_of_between`.

*Needs:* §§4.1, 4.2, 4.4 and 4.5.

Locators: OAI26RHE §3.3.3 (p. 158), compared below; OAI26lib RankCircuits/PriceGeometry/Interface.lean (Geometry), RankCircuits/PriceGeometry/Assembly.lean (raw, pseudo, laws, insert_cl, family, geometry).

*Status:* T2.

Route detail: Assembly.lean was read; Interface.lean was read at its statement.

OAI26RHE §3.3.3 inserts midpoints and derives the CAT(0) inequality for the wire distances of functionals that are monotone under restrictions over a valuation ring: those of the trivial valuation or of a positive multiple of a finite-place valuation.

**Checks.**

- *No price has the ℓ∞ distances of 4.5's Check.* On four sites with those distances, (c) would fail at m, a, b and z.
- *The plane.* By 3.5(vi) and ArithmeticTensorPricesPartII §8.4(d), there is a price on ℝ² over ℚ, for the trivial absolute value, with d(x, y) = ‖x − y‖. For it, (c) is the CN identity of the plane, with equality.

### Examples

Cut prices at the trivial absolute value have the cut pseudometric. ln 2 times a dual-test price on ℝ² with Euclidean wire pseudometric has the Euclidean distance. The ℓ¹ square and the ℓ∞ configuration are distance tables of no price.

### Dependencies

4.1 needs 3.1, 3.2 and ArithmeticTensorPrices §9.2. 4.2 needs 3.3, 3.4, 3.5, 4.1 and ArithmeticTensorPricesPartII §§1.1 and 6.1. 4.3 needs 3.2 and 4.1. 4.4 needs 3.5, 4.1, 4.3 and ArithmeticTensorPrices §8.3. 4.5 needs ArithmeticTensorProductFormulaPartIII §6.1, ArithmeticTensorPricesPartII §§6.1 and 6.2 and CATZeroSpaces §§1.1 and 6.2. 4.6 needs 4.1, 4.2, 4.4 and 4.5.

## Layer 5: sector prices

Throughout, P is a price on S at W for a nonarchimedean v, with pair distance d.

### 5.1 Histograms, scores, trials and sector prices

Let L be a layout of a set X, finite or not, on S. The definitions are these.
- *Histograms.* Tuples x, y ∈ X^I, with I finite, have the same histograms if for every point a some permutation π of I has x_i ~_a y_(π(i)) for all i.
- *Scores.* A score is a real function w on X with Σ_i w(x_i) = Σ_i w(y_i) whenever x and y have the same histograms. Constants, and functions seen at a single point, are scores, and so are their sums.
- *Trials.* A trial consists of:
  - a finite nonempty set I;
  - a finite set A with a layout M on S;
  - words φ : A → X^I such that each map a ↦ φ(a)_i is local.

  Its tensor is T^φ(a) = Π_i T(φ(a)_i). It is flat for w if Σ_i w(φ(a)_i) does not depend on a.
- *The sector price* P^sec(L, w, T) ∈ [−∞, ∞] is the supremum of (P°(M, T^φ) + Σ_i w(φ(a)_i))/|I| over flat trials and over a ∈ A with T^φ(a) ≠ 0. The supremum of the empty set is −∞.

In Suggested.lean trials are `SectorTrial` and the sector price is `sectorPrice`.

*Needs:* §§3.1 and 3.2; Mathlib `EReal`.

Locators: OAI26RHE Definition 3.54 (p. 176), compared below; OAI26lib RankCircuits/ScoreSector/Defs.lean (SameHist, IsScore, Trial, Flat, payoff, sector).

*Status:* definition.

*Comparison.* Definition 3.54 of OAI26RHE prescribes the total degree on each degree leg and takes the supremum over N copies and totals. The library takes all flat trials.

ArithmeticTensorProductFormula §3.3 defines scored prices as a supremum over boxes of views at constant total score, for scores c + Σ_a s_a. These are scores here. The two suprema are built on different objects: flat trials here, boxes there. Neither is used for the other. The library relates them only for prices of its own construction, in a limit over finite truncations (BSD/RADCOM/C02/Flight/Landing.lean). That relation is not restated here.

**Checks.**

- *Same histograms without a permutation.* On X = {0, 1}², with a seeing the first letter and b the second, x = ((0, 0), (1, 1)) and y = ((0, 1), (1, 0)) have the same histograms. So a score has w(0, 0) + w(1, 1) = w(0, 1) + w(1, 0). The product w(x₁, x₂) = x₁·x₂ is not a score, since 1 ≠ 0.

### 5.2 Values, local maps, multipliers and degeneration

Let L be a layout of X and M a layout of Y, T : X → K, U : Y → K, and w, w′ real functions on X and u on Y.

(a) The following hold.
- P^sec(L, w, T) = −∞ exactly when T = 0, and P^sec(L, w, T) < ∞ if X is finite.
- ln v(T(x)) + w(x) ≤ P^sec(L, w, T) whenever T(x) ≠ 0.
- P^sec(L, w + c, T) = P^sec(L, w, T) + c.
- For X finite and T ≠ 0, P^sec(L, c, T) = P°(L, T) + c.
- For a score w and finite X, the tensor c·1_x has sector price ln v(c) + w(x).

(b) If f : Y → X is local, U = T∘f and u = w∘f, then P^sec(M, u, U) ≤ P^sec(L, w, T), with equality when f is a bijection.

(c) *Multipliers and contractions.* Let w be a score.
- Let f : Y → X be local and g : Y → K pure, that is, a product of functions each seen at a single point. Suppose U = (T∘f)·g and u(y) + ln v(g(y)) ≤ w(f(y)) wherever U(y) ≠ 0. Then P^sec(M, u, U) ≤ P^sec(L, w, T).
- More generally, let N be a layout of a finite set Z, f : Y × Z → X local, g pure on Y × Z, and U(y) = Σ_z T(f(y, z))·g(y, z). Suppose u(y) + ln v(g(y, z)) ≤ w(f(y, z)) + c whenever T(f(y, z)) ≠ 0 ≠ g(y, z). Then P^sec(M, u, U) ≤ P^sec(L, w, T) + c.

(d) *Degeneration.*
- If w is a score and w′ ≤ w on the support of T, then P^sec(L, w′, T) ≤ P^sec(L, w, T).
- For any w, let d be a score, and suppose T = 0 where d < 0, U = T where d = 0, and U = 0 where d ≠ 0. Then P^sec(L, w, U) ≤ P^sec(L, w, T).

Route (outline).
- (a), (b) follow from the definition: use the trial with one letter, a ↦ (a), and push trials along local maps (Basic.lean).
- (c), (d)
  - Trials with fixed histograms suffice. A trial of a trial gives this, the inner one found for the trial tensor by the method of types (Slice.lean).
  - On such a trial the product of a pure multiplier along a word is the same on every row. So the trial tensor of U is one scalar times that of T∘f, and law (3) with the score condition gives the first rule.
  - A contraction is first expanded, letter by letter, into a trial of the product layout (Mono.lean).
  - For the degeneration: on such a trial d has the same total on every row, and that total is 0 on a row where the tensor of U is nonzero. So on every row where the tensor of T is nonzero all letters have d = 0, and the two trial tensors agree (Mono.lean).

*Needs:* §§3.2 and 5.1; LargeDeviations §6.1.

Locators: OAI26lib RankCircuits/ScoreSector/Basic.lean (sector_eq_bot, entry_le_sector, sector_add_const, sector_const_score, sector_le_of_pull, sector_equiv), RankCircuits/ScoreSector/Slice.lean (sector_le_of_hist), RankCircuits/ScoreSector/Mono.lean (sector_le_of_pull_mul, sector_le_of_contract, sector_score_mono, sector_le_deg_zero).

*Status:* T2.

Route detail: Defs.lean was read; the other files are cited at the declarations named in the Locators line.

**Checks.**

- *One letter.* Let X = {x} and T(x) = c ≠ 0. Every trial has the constant word (x, …, x), so its tensor is c^|I| times the all-ones tensor on M. That tensor is a product of all-ones vectors seen at single sites, labels at one site of price W({a})·ln n = 0 (3.3(ii) through 3.5(v)). So every payoff is (|I|·ln v(c) + |I|·w(x))/|I|, and P^sec = ln v(c) + w(x), as (a) says.

### 5.3 Products and sums

(e) For scores w and u, P^sec(L × M, w ⊕ u, T ⊗ U) = P^sec(L, w, T) + P^sec(M, u, U). The same holds for finite products, and P^sec(L^n, Σ w, T^⊗n) = n·P^sec(L, w, T).

(f) Let w be a score, L supported in a nonempty finite s, and D_i (i in a finite I) tensors with P^sec(L, w, D_i) ≤ c_i ∈ ℝ ∪ {−∞}. Then:
- P^sec(L, w, Σ_i D_i) ≤ soft_(W(s))(c_i)_i;
- P^sec(L, w, Σ_i D_i) ≤ c + W(s)·ln|I| when all c_i ≤ c ∈ ℝ;
- for finite X, P^sec(L, w, T) ≤ soft_(W(s))(ln v(T(x)) + w(x))_x.

Route (outline).
- (e) For ≥, take products of trials. For ≤, a flat trial of a product is refined into trials with fixed histograms (Slice.lean, Refine.lean) and read on each factor (Product.lean).
- (f) Apply law (5) of 3.2(b) and ArithmeticTensorPrices §9.2(a) on each trial of the sum (Sum.lean).

*Needs:* §§3.2, 5.1 and 5.2; ArithmeticTensorPrices §9.2.

Locators: OAI26lib RankCircuits/ScoreSector/Refine.lean, RankCircuits/ScoreSector/Product.lean, RankCircuits/ScoreSector/Sum.lean.

*Status:* T2.

**Checks.**

- *The last bound of (f) is reached.* For the wire of 5.4 at D = 1 with X = {0, 1} and w = (0, 3), the last bound of (f) is soft_1(0, 3) = ln(1 + e³) ≈ 3.048587, and 5.4(g) shows that it is attained.

### 5.4 Wires and placement

(g) *Wires.* Consider the identity matrix on X × X, X any set, with the first index seen at a and the second at b. Take as score a function w of the first index, and put D = W({a, b}). The sector price is:
- soft_D(w) for finite X;
- sup_x w(x) when D = 0;
- D·ln r when D > 0 and Σ_x e^(w(x)/D) = r ∈ (0, ∞);
- for X = ℕ and w(n) = −c·n with c > 0, D·(−ln(1 − e^(−c/D))), read as 0 when D = 0.

(h) *Placement.* Let N be a layout on a set S′ with finite support; scores are scores for N.
- *Moving legs.* Let w be a score, and f, g : S′ → S maps that agree on the support of N outside a finite s′, on whose points N has finitely many classes. Then P^sec(f_*N, w, T) ≤ P^sec(g_*N, w, T) + Σ_(i∈s′) d(f(i), g(i))·ln(number of classes at i).
- *Combinations.* Let P₁ and P₂ be prices on any sets of sites, at any widths and absolute values. Let a, b ≥ 0, and f, f₁, f₂ placements of S′ such that P°(f_*M, D) ≤ a·P₁°(f₁_*M, D) + b·P₂°(f₂_*M, D) for all layouts M of finite sets on S′ supported in the support of N and all D. Let w be any real function, and w₁, w₂ scores with w ≤ a·w₁ + b·w₂ on the support of T. Then P^sec(f_*N, w, T) ≤ a·P₁^sec(f₁_*N, w₁, T) + b·P₂^sec(f₂_*N, w₂, T).
- *Equality.* If P°(f_*M, D) = a·P₁°(f₁_*M, D) with a > 0, then P^sec(f_*N, a·w₁, T) = a·P₁^sec(f₁_*N, w₁, T).

Route (outline).
- (g) Words of one type in the n-th power are local copies of one word. So the n-th power of the identity costs the soft maximum, over types, of the type's score plus D·ln(number of words) (Wire.lean, LargeDeviations §6.1). The series cases follow by finite subsets and the geometric series (Wire.lean; the countable soft maximum of ArithmeticTensorProductFormula §7.4(m)).
- (h) Use the moving-leg bound of ArithmeticTensorPrices §9.2(c) and the convexity of the price of each trial (Move.lean).

*Needs:* §§5.1, 5.2 and 5.3; ArithmeticTensorPrices §9.2; ArithmeticTensorProductFormula §7.4; LargeDeviations §6.1.

Locators: OAI26lib RankCircuits/ScoreSector/Wire.lean, RankCircuits/ScoreSector/Move.lean, and the list RankCircuits/ScoreSector.lean.

*Status:* T2.

**Checks.**

- *Two letters.* At D = 1 with X = {0, 1} and w = (0, 3), the value is ln(1 + e³) ≈ 3.048587. At D = 0 it is 3.
- *The geometric series.* At D = c = 1, ln Σ_(n≥0) e^(−n) = −ln(1 − e^(−1)) ≈ 0.458675. This equals the hinge integral of 1.5(f) at t = a = ‖x‖ = 1, as 7.4(c) predicts for one tap.

### Examples

A wire with a linear score on ℕ has sector price D·(−ln(1 − e^(−c/D))). A sum of tensors in sector prices folds at W(s), as crude prices fold at w_P(s).

### Dependencies

5.1 needs 3.1 and 3.2. 5.2 needs 3.2, 5.1 and LargeDeviations §6.1. 5.3 needs 3.2, 5.1, 5.2 and ArithmeticTensorPrices §9.2. 5.4 needs 5.1–5.3, ArithmeticTensorPrices §9.2, ArithmeticTensorProductFormula §7.4 and LargeDeviations §6.1.

## Layer 6: devices

Throughout, P is a price on S at W for a nonarchimedean v, with pair distance d, and A is a commutative K-algebra.

### 6.1 Pairs, books and devices

The definitions are these.
- *Pairs and books.*
  - A pair on a set Y is (y, b) ∈ Y × ℝ: its site and its score.
  - p fits q if they have the same site and the score of p is at most that of q.
  - On a real inner product space, the profile of (y, b) is k ↦ b + ⟨y, k⟩.
  - A book is a row pair together with a finite set of pairs of strictly lower score. Its profile is the maximum of the profiles of the row and of these pairs. So a book with no other pairs has the profile of its row.
- *Devices.* A device on S with values in A is a set X of words with a layout on S, a score w on X and values X → A. The basic devices and operations are these.
  - pure(α) has one word, value α and score 0.
  - For s ∈ S, b ∈ ℝ and x ∈ A, the tap tap(s, b, x) has words n ∈ ℕ seen at s, score b·n and value x^n. For a pair p = (s, b), tap(p, x) = tap(s, b, x).
  - D·E has the pairs of words, the product layout, the sum of the scores and the product of the values.
  - D + c adds c to the score, and f(D) applies f to the values.
  - For a finite set F of pairs, bundle(F, x) = Π_(p∈F) tap(p, x).
- *Rows and masks.*
  - For a pair r and a device D with values in A[X], row(r, D) has words (x, e) ∈ X_D × ℕ, with e seen at the site of r. Its score is w(x) − (score of r)·e, and its value is the coefficient of X^e in D(x).
  - The model device is row(r, bundle(F, X)).
  - The mask is mask(r, F, G, z) = row(r, bundle(F, X)·bundle(G, z + X)) for z ∈ A.

*Needs:* §§3.1 and 5.1; Mathlib `Polynomial`.

Locators: OAI26lib RankCircuits/Chip/Book.lean (Pair, Fits, profile, Book), RankCircuits/Bose/Device.lean (Device, map, pure, atom, join, prod, pi, bonus), RankCircuits/Bose/Atom.lean, RankCircuits/Bose/Tap.lean, RankCircuits/Bose/Bundle.lean, RankCircuits/Bose/Row.lean, RankCircuits/Bose/Mask.lean.

*Status:* definition.

### 6.2 Prices of devices, bills and models

The definitions are these.
- *Price.* price(D) is the sector price P^sec of a K-valued device D, read with its layout and score.
- *Readers and bills.* A reader is a device whose values are K-linear maps A → K. bill(R, D) is the price of the device of pairs of words (x, y), with value R(x)(D(y)).
- *Preorder.* D ≤ E if bill(R, D) ≤ bill(R, E) for every reader R, and D ≡ E if both D ≤ E and E ≤ D.
- *Stocks and scalars.* D is a stock if pure(1) ≤ D and D·D ≤ D. D is scalar of price c if bill(R, D) = bill(R, pure(1)) + c for every reader R.
- *Models.* model(r, F) is the price of the model device over K. Enumerate F as p_1, …, p_m, with scores b_i, and let b be the score of r. Then model(r, F) is the sector price of the tensor on ℕ^m × ℕ that is 1 where Σ_i d_i = e and 0 elsewhere, with d_i seen at the site of p_i and e at that of r, and with score Σ_i b_i·d_i − b·e.
- *The hinge cost.* hc(D, c) = D·(−ln(1 − e^(−c/D))) for D > 0, and hc(0, c) = 0.
- *Good sets.* F is good for r if every p ∈ F has lower score than r or is r.

In Suggested.lean, model(r, F) is `modelPrice`, defined directly as the sector price of the tensor above, which avoids the device calculus: the tensor, its data and its score are `modelTensor`, `modelData` and `modelScore`. Good sets are `IsGood`.

*Needs:* §§5.1 and 6.1; Mathlib `EReal`.

Locators: OAI26RHE Definitions 3.55 and 3.56 (p. 177), compared below; OAI26lib RankCircuits/Bose/Device.lean (price, read, bill, Le, Same), RankCircuits/Bose/Stock.lean, RankCircuits/Bose/Unit.lean, RankCircuits/Bose/Model.lean (modelDevice, model, model_index), RankCircuits/Bose/Basic.lean (hingeCost), RankCircuits/Bose/Flat.lean (Good).

*Status:* definition.

*Comparison.* Definitions 3.55 and 3.56 of OAI26RHE, with the tap rules and the paragraph on a universal bound on the increment (p. 178), state the device calculus for several row variables. The library has one row variable, and a mask is the one split z = (−X) + (z + X).

ArithmeticTensorProductFormula Layers 10 and 11 build features, test profiles, taps and masks on Site at the Gaussian width, for its scored prices. The devices here are the same calculus for sector prices on any set of sites. Neither development is used for the other.

**Checks.**

- *One model value.* hc(2, 1) = 2·(−ln(1 − e^(−1/2))) ≈ 1.865504.
- *hc is continuous at D = 0.* For c > 0, D·(−ln(1 − e^(−c/D))) ≈ D·e^(−c/D) → 0 as D → 0, which matches hc(0, c) = 0. It also matches 5.4(g) at D = 0, where sup_n (−c·n) = 0.

### 6.3 Rules of devices

Let D, E be devices, r, q, s pairs, and F, G, H finite sets of pairs.

(a) The following hold.
- ≤ is a preorder and ≡ its equivalence.
- Products are commutative, associative and monotone, with unit pure(1).
- price(D·E) = price(D) + price(E), and price(D + c) = price(D) + c.
- ≤ passes to K-linear images of values and to D + c. For K-valued devices, D ≤ E gives price(D) ≤ price(E).
- D ≤ E if a local f : X_D → X_E and a pure g : X_D → K have D(x) = g(x)·E(f(x)), and w_D(x) + ln v(g(x)) ≤ w_E(f(x)) wherever g(x) ≠ 0. Likewise for finite sums of such terms along a layout with finite support.

(b) The following hold.
- Taps, bundles and their products are stocks.
- For a stock E, D ≤ E and D′ ≤ E give D·D′ ≤ E.
- Images of stocks under K-algebra maps are stocks.
- A K-valued device mapped into A is scalar of its price, and the model device is scalar of price model(r, F).

(c) *Taps.*
- tap(s, a, x) ≤ tap(s, b, x) for a ≤ b.
- tap(s, a + b, xy) ≤ tap(s, a, x)·tap(s, b, y).
- tap(s, b, −x) ≡ tap(s, b, x).
- tap(s, b, x ± y) ≤ tap(s, b, x)·tap(s, b, y).
- tap(s, a, x) ≤ tap(s, ka, x^k)·tap(s, b, x) + |a − b|·k for k ≥ 1.
- f(tap(s, b, x)) ≡ tap(s, b, f(x)) for a multiplicative map f with f(1) = 1 of A into a commutative K-algebra.

(d) *Bundles.*
- bundle(F ∪ G, x) ≡ bundle(F, x)·bundle(G, x), bundle(∅, x) ≡ pure(1), and bundle({p}, x) ≡ tap(p, x).
- bundle(F, x) ≤ bundle(G, x) if every p ∈ F fits some q ∈ G.
- bundle(F, x + y) ≤ bundle(F, x)·bundle(F, y), and bundle(F, −x) ≡ bundle(F, x).

(e) *Rows.*
- D ≤ E gives row(r, D) ≤ row(r, E).
- row(r, D·tap(r, X)) ≡ row(r, D).
- row(r, D(X + z)) ≤ row(r, D)·tap(r, z).
- D ≤ E if there are a bijection e : X_D → X_E, local with w_E∘e = w_D, and a score d on X_D, such that D = 0 where d ≠ 0, E∘e = 0 where d < 0, and D = E∘e where d = 0.

Route (outline).
- (a), (b) follow from 5.2(a)–(c) and 5.3(e) (Device.lean, Stock.lean, Unit.lean).
- (c) uses multipliers and local maps. tap(x + y) uses the binomial expansion, whose coefficients are integers and so of absolute value at most 1, since v is nonarchimedean (Tap.lean).
- (d) follows from products of taps (Bundle.lean).
- (e)
  - The second rule subtracts the tap index from the row index.
  - The third is the Taylor shift by z, with binomial coefficients (Mathlib `Polynomial.taylor`).
  - The last is 5.2(d) (Row.lean).

*Needs:* §§5.2, 5.3, 6.1 and 6.2; Mathlib `Polynomial.taylor`.

Locators: OAI26lib RankCircuits/Bose/Device.lean, RankCircuits/Bose/Stock.lean (Stock, Stock.prod, Stock.map), RankCircuits/Bose/Unit.lean (Scalar, Le.price), RankCircuits/Bose/Tap.lean (tap_weaken, tap_mul, tap_neg, tap_add, tap_pow_recover, tap_map), RankCircuits/Bose/Bundle.lean (bundle_union, bundle_fit, bundle_add, bundle_neg), RankCircuits/Bose/Row.lean (Le.row, row_tap, row_slide, le_deg).

*Status:* T2.

Route detail: the definitions of Device.lean were read; the other files are cited at the declarations named in the Locators line.

**Checks.**

- *Signs are free.* tap(s, b, −x) ≡ tap(s, b, x) because the value (−x)^n is (−1)^n·x^n, and the multiplier (−1)^n is pure with absolute value 1 at every v.
- *f(1) = 1 is needed in the last tap rule.* Take A = K, f : K → K × K with f(c) = (c, 0), which is multiplicative with f(1) = (1, 0), and x = 0. The word n = 0 of f(tap(s, b, 0)) has value f(1) = (1, 0), and every other word the value (0, 0); the word n = 0 of tap(s, b, f(0)) has value (0, 0)⁰ = (1, 1). For the reader with one word of score 0 and value the second projection, the first bill is the price of the zero tensor, −∞, and the second is at least ln v(1) + 0 = 0 (5.2(a)). With f(1) = 1, f(x^n) = f(x)^n for every n ≥ 0 and the two devices coincide.

### 6.4 Models

(f) The following hold.
- model(r, F) ≥ 0, model(r, ∅) = 0, and model(r, F ∪ {r}) = model(r, F).
- model is monotone in F and under fitting, and unchanged when the same b is added to every score.
- model(r, {p}) = hc(d(site p, site r), score r − score p) if p has lower score than r.

The rest of clause (f), its subadditivity and its bound by hinge costs, rests on the increment 6.5(g) and is stated in 6.8.

Route (outline).
- *Identities.* model(r, ∅) = 0 because the model device of the empty set is equivalent to pure(1), of price 0. Monotonicity in F and under fitting are the bundle rules of 6.3(d) read on rows (6.3(e)), and the model device of F ∪ {r} is that of F by the second row rule. Then model(r, F) ≥ model(r, ∅) = 0. A common shift b of the scores changes the score of the model's tensor by b·(Σ_i d_i − e) = 0 on its support (Basic.lean, model_adjust).
- *One wire.* The model with one tap p has value 1 exactly where the tap index equals the row index. So it is the identity matrix on ℕ at the sites of p and r, with score −(score r − score p)·n, and 5.4(g) gives hc (Basic.lean, model_wire).

*Needs:* §§5.4, 6.2 and 6.3.

Locators: OAI26lib RankCircuits/Bose/Basic.lean (model_empty, model_nonneg, model_wire, model_adjust), RankCircuits/Bose/Model.lean (model_mono, model_fit, model_insert).

*Status:* T2.

Route detail: the statements of Basic.lean were read.

**Checks.**

- *One tap.* model(r, {p}) at distance 2 and score gap 1 is hc(2, 1) ≈ 1.865504. Adding r does not change it.

### 6.5 Increments and masks

(g) *Increment.*
- model(r, H ∪ G) + model(q, F) ≤ model(r, H ∪ F ∪ {q}) + model(q, F ∪ G).
- Universally, bill(R, bundle(G, z)) + model(r, F) ≤ bill(R, bundle(F ∪ {r}, z)) + model(r, F ∪ G) for every reader R and z ∈ A.

(h) *Masks.*
- bill(R, pure(1)) + model(r, F ∪ G) ≤ bill(R, mask(r, F, G, z)).
- bill(R, mask(r, F, G, x + y)) ≤ bill(R, bundle(F ∪ {r}, x)·bundle(G, y)) + model(r, F ∪ G).
- If every p ∈ H ∪ {s} fits some q ∈ F ∪ {r}, then bill(R, mask(r, F, G, z)) + model(s, H) ≤ bill(R, bundle(H ∪ {s}, z)) + model(r, F) + model(s, H ∪ G).

Route (outline).
- (g) Substitute Z + z for the row variable, the Taylor shift of 6.3(e), and keep degree 0 of a second score (5.2(d)). Then bundle(G, z) times the model device of (r, F) is below the mask, and the mask is below bundle(F ∪ {r}, z) times the model device of (r, F ∪ G) (Mask.lean). The model devices are scalar of their models (6.3(b)), which turns these comparisons into the universal inequality. With the reader "row r over bundle(H, X)" it gives the first inequality (Basic.lean, model_increment).
- (h) Mask.lean, with the same scalar rule.

The proofs of (g) and (h) use no clause of 6.4: they rest on the rules of devices alone. The Check below compares with 6.4(f).

*Needs:* §§5.2, 6.2 and 6.3.

Locators: OAI26RHE paragraph on a universal bound on the increment (p. 178), compared under 6.2; OAI26lib RankCircuits/Bose/Mask.lean, RankCircuits/Bose/Basic.lean (model_increment).

*Status:* T2.

**Checks.**

- *Empty sets.* With F = G = H = ∅, the first clause of (g) reads model(r, ∅) + model(q, ∅) ≤ model(r, {q}) + model(q, ∅), that is 0 ≤ model(r, {q}), which is 6.4(f).

### 6.6 Motion

(i) *Extensions and convexity.*
- If Q extends P along f, the models of the transported pairs are equal.
- Let p_i, q_i, m_i (i in a finite I) be pairs and t ∈ [0, 1]. Suppose the site of m_i is at fraction t between those of p_i and q_i, and score(m_i) ≤ (1 − t)·score(p_i) + t·score(q_i). Then model(r, {m_i}) ≤ (1 − t)·model(r, {p_i}) + t·model(r, {q_i}).

(j) *Without the fraction condition.* Suppose instead only that score(m_i) < (1 − t)·score(p_i) + t·score(q_i). Then the inequality of (i) holds up to Σ_i hc(δ_i, (1 − t)·score(p_i) + t·score(q_i) − score(m_i)), for some δ_i ≥ 0 with δ_i² ≤ (1 − t)·d(p_i, m_i)² + t·d(q_i, m_i)² − t(1 − t)·d(p_i, q_i)², distances taken between sites.

Route (outline).
- (i) Apply 5.4(h): its equality clause for an extension, and its convexity clause with a = 1 − t and b = t. The hypothesis of that clause is the joint convexity of a price in the placement, ArithmeticTensorPricesPartII §1.1, through 3.2(b) (Motion.lean).
- (j) Insert the interpolated sites by 4.4(d), and apply (i) to the pairs z_i placed there with score (1 − t)·score(p_i) + t·score(q_i). Attach each m_i to z_i by the attachment step of 6.8, at the cost of one wire (6.4(f)), and bound the length δ_i of that wire by 4.6(c) (Motion.lean, model_approx).

*Needs:* §§3.2, 4.4, 4.6, 5.4, 6.4 and 6.8; ArithmeticTensorPricesPartII §1.1.

Locators: OAI26lib RankCircuits/Bose/Motion.lean.

*Status:* T2.

**Checks.**

- *Fraction 0.* At t = 0 with m_i = p_i, (i) is an equality. In (j) the bound on δ_i reads δ_i² ≤ d(p_i, m_i)², and δ_i = d(p_i, m_i) is allowed.

### 6.7 Thermal values

For σ : Y → S, t > 0 and pairs on Y:
- the billed pair of (y, b) is (σ(y), b/t);
- thermal_P(σ, t, r, F) is the real value of model at the billed pairs.

If F is good for r, the billed pairs are good for the billed row, and thermal_P(σ, t, r, F) equals that model value, which is finite by 6.4(f) and 6.8.

In Suggested.lean billed pairs and thermal values are `billedPair` and `thermalValue`.

*Needs:* §§6.2, 6.4 and 6.8.

Locators: OAI26lib RankCircuits/Bose/Flat.lean (billPair, thermal, Good, Good.image, coe_thermal).

*Status:* definition.

**Checks.**

- *Billing scales scores.* Probes at score −1 at temperature t bill to the same pairs as probes at score −2 at temperature 2t, since −1/t = −2/(2t). This is the identity used in 9.1.

### 6.8 Subadditivity and the bound of models

This section states the rest of clause (f): the part that rests on the increment 6.5(g).

(f), continued. Let r, q be pairs and F, G finite sets of pairs.
- model(r, F ∪ G) ≤ model(r, F) + model(r, G).
- model(r, F ∪ G) ≤ model(r, F) + model(q, G) if q ∈ F.
- If F is good for r, then model(r, F) ≤ Σ_(p∈F) hc(d(site p, site r), score r − score p) < ∞.

Route.
- *Subadditivity.* Take the first inequality of 6.5(g) with its q equal to r, its F empty and its H equal to the F here. It reads model(r, F ∪ G) + model(r, ∅) ≤ model(r, F ∪ {r}) + model(r, G). By 6.4(f), model(r, ∅) = 0 and model(r, F ∪ {r}) = model(r, F). With its q equal to some q ∈ F instead, the same choice gives the second inequality, since F ∪ {q} = F (Basic.lean, model_subadd, model_via).
- *Attachment.* Let H be a finite set of pairs, and p_i, q_i pairs for i in a finite set I, with every q_i in H ∪ {r}. Then model(r, H ∪ {p_i : i ∈ I}) ≤ model(r, H) + Σ_(i∈I) model(q_i, {p_i}). Induction on I, one pair at a time: the second inequality, applied to the set H ∪ {r} ∪ {p_j : j attached at the earlier steps}, which contains q_i, adds p_i at the cost model(q_i, {p_i}), and model(r, · ∪ {r}) = model(r, ·) removes r again (Basic.lean, model_attach_many).
- *The bound.* Apply the attachment with H = ∅, the p_i the members of F and every q_i = r. Then model(r, F) ≤ Σ_(p∈F) model(r, {p}). Each term is the wire value hc(d(site p, site r), score r − score p) of 6.4(f) for p of lower score, and 0 for p = r, which is also hc(0, 0) (Basic.lean, model_bound, model_real).

*Needs:* §§6.4 and 6.5.

Locators: OAI26lib RankCircuits/Bose/Basic.lean (model_subadd, model_via, model_attach_many, model_bound, model_real).

*Status:* T2, as the rest of clause (f); the route above is complete from 6.4 and 6.5.

**Checks.**

- *Two taps.* For two pairs p, p′ at distance D from r and score gap c > 0, the bound gives model(r, {p, p′}) ≤ 2·hc(D, c). At D = 2 and c = 1 this is ≈ 3.731009.
- *The bound is attained by one tap.* For F = {p} good for r, that is p of lower score than r or p = r, the bound is the equality model(r, {p}) = hc(d(site p, site r), score r − score p) of 6.4(f).
- *Goodness is needed for finiteness.* Let p have the score of r, at a site with D = d(site p, site r) > 0. Then F = {p} is not good for r. Shifting both scores to 0 (6.4(f)), model(r, {p}) is the sector price of the identity matrix on ℕ × ℕ at the sites of p and r with score 0. By 5.2(b) it is at least the price of its restriction to N letters, which is D·ln N by 5.4(g), for every N. So model(r, {p}) = ∞.

### Examples

If p has lower score than r, or p = r, model(r, {p}) is the hinge cost hc(d(site p, site r), score r − score p). The increment and mask rules bound the models of unions by models of parts.

### Dependencies

6.1 needs 3.1 and 5.1. 6.2 needs 5.1 and 6.1. 6.3 needs 5.2, 5.3, 6.1 and 6.2. 6.4 needs 5.4, 6.2 and 6.3. 6.5 needs 5.2, 6.2 and 6.3. 6.6 needs 3.2, 4.4, 4.6, 5.4, 6.4, 6.8 and ArithmeticTensorPricesPartII §1.1. 6.7 needs 6.2, 6.4 and 6.8. 6.8 needs 6.4 and 6.5. So the order is: the identities of 6.4, the increment and masks of 6.5, then the subadditivity and bound of 6.8, then motion and thermal values.

## Layer 7: the one-row formula

### 7.1 Gains, airs and heats

The definitions are these.
- *Gain.* For pairs on a real inner product space, gain_(r,F)(k) is the maximum over p ∈ F ∪ {r} of profile_p(k) − profile_r(k). It is continuous and ≥ 0.
- *Airs.* An air on a pseudometric space E consists of:
  - a set ι with an ultrafilter u;
  - for each i, a map σ_i : E → S, a nonarchimedean absolute value v_i on K, a width W_i, and a price P_i at W_i for v_i, with distance d_i.

  These must satisfy d_i(σ_i(x), σ_i(y)) → dist(x, y) along u for all x, y.
- *Heats.* A heat is an air with temperatures t_i → T > 0 along u.
- *U.* U_r(F) is the limit along u of thermal_(P_i)(σ_i, t_i, r, F), Mathlib's `Filter.limUnder`.

In Suggested.lean the gain is `profileGain`.

*Needs:* §§6.1 and 6.7; Mathlib `Ultrafilter`, `Filter.limUnder`.

Locators: OAI26lib RankCircuits/Bose/Flat.lean (Air, Heat, U), RankCircuits/Bose/Profile.lean (linear, excess, gain).

*Status:* definition.

### 7.2 Convergence and the rules of U

(a) Let L be a heat on a pseudometric space E, and F good for r. Then:
- the thermal values converge along u to U_r(F);
- U_r(∅) = 0 and U_r(F ∪ {r}) = U_r(F);
- U_r(F) ≤ U_r(G) for F ⊆ G with G good;
- U_r({p}) = hc(dist(site p, site r), (score r − score p)/T) for p of lower score;
- the increment inequality of 6.5(g) holds for U whenever F ∪ {q} ⊆ H, H ∪ G is good for r, and F ∪ G is good for q.

Route (outline). Thermal values are bounded by sums of hc (6.8). The hinge cost is continuous where it is used, so the one-wire values converge, and the rules pass to the limit (Flat.lean). The attachment step of 6.8 passes to the limit in the same way (Flat.lean, U_attach); 7.3 uses it.

*Needs:* §§6.4, 6.5, 6.8 and 7.1.

Locators: OAI26lib RankCircuits/Bose/Flat.lean (tendsto_thermal, U_empty, U_wire, U_mono, U_insert, U_increment, U_attach).

*Status:* T2.

Route detail: Flat.lean was read.

In particular, (a) holds for every heat on a finite-dimensional real inner product space E, with U_r({p}) = hc(‖site p − site r‖, (score r − score p)/T) for p of lower score. This is the form on finite-dimensional E, a case of (a), since a normed space is a pseudometric space. The library states (a) on every pseudometric space.

**Checks.**

- *A one-wire limit.* For one tap at distance 1 and score gap 1 at T = 1, U_r({p}) = hc(1, 1) ≈ 0.458675.

### 7.3 Extrusion

(b) Let L be a heat on a real normed space E, and F good for r, with r ∈ F. Let u₀ = (y₀, b₀) be a pair with b₀ < 0, and let F + u₀ translate the sites by y₀ and the scores by b₀. Then U_r(F ∪ (F + u₀)) = U_r(F) + hc(‖y₀‖, −b₀/T).

Route (outline). This uses the convexity of U along convex combinations of pairs, 7.5(e).
- *≤.* For t ∈ (0, 1], the shift by 1 is the combination, with weight t, of the shifts by 0 and by 1/t. The attachment step of 6.8, passed to the limit as in the route of (a), gives U_r(F ∪ (F + u₀/t)) ≤ U_r(F) + (1/t)·hc(‖y₀‖, −b₀/T) + Σ_(p∈F) hc(‖p − r‖, (score r − score p)/T), with sites in the norms. Let t → 0.
- *≥.* Seen from the row r + s·u₀ with s = 1 − 1/t ≤ 0, the shift by 0 is the combination, with weight t, of the shifts by 1 and by s. With the wire value of (a), monotonicity and the increment, let t → 0 (Extrusion.lean).

*Needs:* §§6.8, 7.1, 7.2 and 7.5.

Locators: OAI26lib RankCircuits/Bose/Extrusion.lean.

*Status:* T2.

In particular, (b) holds for every heat on a finite-dimensional real inner product space. The library states (b) on every real normed space. If a normed space carries an air, its norm comes from an inner product: the distances of the air are limits of distance tables of prices, to which 4.6's route applies the CN inequality, and the CN inequality at midpoints is the parallelogram law (Mathlib `InnerProductSpace.ofNorm`). So (b) says nothing new beyond real inner product spaces of any dimension.

**Checks.**

- *F = {r}.* Then F + u₀ = {r + u₀}, a pair of lower score, and (b) reads U_r({r, r + u₀}) = 0 + hc(‖y₀‖, −b₀/T). This is the one-wire value of (a).

### 7.4 The one-row formula

(c) Let E be finite-dimensional, L a heat on E, and F good for r. Then gain_(r,F) is ν_T-integrable, and U_r(F) = ∫ gain_(r,F) dν_T.

(d) Hence the following hold, for E finite-dimensional and F good for r.
- For an air with temperatures t_i → T > 0, the thermal values tend to ∫ gain_(r,F) dν_T.
- For one price P at W for v and σ : E → S with d(σ(x), σ(y)) = ‖x − y‖ for all x, y ∈ E, thermal_P(σ, T, r, F) = ∫ gain_(r,F) dν_T.
- If S = E and d(x, y) = ‖x − y‖, then model(r, F) = ∫ gain_(r,F) dν_1.

Route (outline).
- *Convexity.* U is convex along convex combinations of pairs, 7.5(e).
- *Monotone in the profile.* U is a monotone function of the homogenised profile (Profile.lean, by separation of convex sets, Mathlib `geometric_hahn_banach_compact_closed`).
- *Hinges.* Profiles homogenised on the unit sphere times [0, ∞) have compact support. Hinges are translation rays of the graph of U, by (b).
- *A positive functional and a measure.* M. Riesz extension (Mathlib `riesz_extension`, packaged in Linearize.lean) gives a positive linear functional. The Riesz–Markov–Kakutani theorem (Mathlib `RealRMK.rieszMeasure`, Linearize.lean) gives a measure, with no mass at slope 0.
- *Central projection.* This gives an s-finite μ on E with no mass at 0, ∫ gain dμ = U_r(F), and hinge integrals ∫ (⟨x, k⟩ − a)⁺ dμ(k) = hc(‖x‖, a/T) (Represent.lean).
- *Identification.* 1.5(f) gives ν_T the same hinge integrals. They are integrable in a: substituting a = T‖x‖·y, ∫_0^∞ hc(‖x‖, a/T) da = T·‖x‖²·∫_0^∞ −ln(1 − e^(−y)) dy = T·‖x‖²·π²/6, which is ≈ 1.644934 at T = ‖x‖ = 1. The determination of a measure by its hinge integrals (ArithmeticTensorProductFormula §11.5(7)) gives μ = ν_T (Formula.lean, Heat.formula).
- (d) Use constant airs (Formula.lean, Air.formula, thermal_formula, model_formula).

In Suggested.lean the second clause of (d), for one price, is `thermalValue_eq_integral_profileGain`.

*Needs:* §§1.4, 1.5, 7.1, 7.2, 7.3 and 7.5; ArithmeticTensorProductFormula §11.5; Mathlib `riesz_extension`, `RealRMK.rieszMeasure`, `geometric_hahn_banach_compact_closed`.

Locators: OAI26RHE paragraphs "One row and one tap" (p. 179) and "A general profile on one row" (p. 180), with Definition 3.59 (p. 180), compared below; OAI26lib RankCircuits/Bose/Profile.lean (gain, U_excess_mono), RankCircuits/Bose/Linearize.lean (linearize, representing), RankCircuits/Bose/Represent.lean (represent), RankCircuits/Bose/Formula.lean (Heat.formula, Air.formula, Air.const, thermal_formula, model_formula, gain_le_iff).

*Status:* T2.

Route detail: Formula.lean and Flat.lean were read; the other files are cited at the declarations named in the Locators line.

*Comparisons.*
- The two paragraphs of OAI26RHE follow the same plan. There the extrusion takes k shifted copies with k → ∞, the representation uses Hahn–Banach on a hemisphere, and uniqueness uses a Laplacian with a second moment. The library works with limits of prices along an ultrafilter, where the manuscript has exact distances in one apartment. The manuscript's several-row basis formula, Definition 3.58 (p. 179), has no library counterpart here.
- On Site at T = 1, the last integral of (d) is ∫ gain_(r,F) dB_0, by 2.1(a). This is the form of the one-row formula behind ArithmeticTensorProductFormula §11.7(5), for features. The library of this part does not use that calculus.

**Checks.**

- *One tap.* For F = {p} with p of lower score, gain_(r,F)(k) = (⟨y_p − y_r, k⟩ − (b_r − b_p))⁺. Its ν_T-integral is hc(‖y_p − y_r‖, (b_r − b_p)/T) by 1.5(f), which is U_r({p}) of 7.2(a).
- *Unit values.* At T = 1, ‖y_p − y_r‖ = 1 and b_r − b_p = 1, both sides are ≈ 0.458675.

### 7.5 Convexity of U

This is the convexity that the routes of 7.3 and 7.4 use. Its inputs are the motion estimate 6.6(j) and the convergence of 7.2(a), not the one-row formula.

(e) Let L be a heat on a real normed space E, r a pair, and F, G, H finite sets of pairs, each good for r. Let t ∈ [0, 1]. Suppose every m ∈ H has some p ∈ F ∪ {r} and q ∈ G ∪ {r} with site m = (1 − t)·site p + t·site q and score m ≤ (1 − t)·score p + t·score q. Then U_r(H) ≤ (1 − t)·U_r(F) + t·U_r(G).

Route (outline).
- *Strict gaps.* Let m_j, p_j, q_j (j in a finite set J) be pairs, the m_j of lower score than r, with the site of m_j the combination of those of p_j and q_j and score m_j < (1 − t)·score p_j + t·score q_j. At each i with t_i > 0, billing keeps the strict inequality, and 6.6(j) for P_i gives the inequality for the thermal values up to Σ_j hc(δ_(i,j), gaps divided by t_i). Along u the bound on δ_(i,j)² tends to (1 − t)·‖p_j − m_j‖² + t·‖q_j − m_j‖² − t(1 − t)·‖p_j − q_j‖² = 0 for these sites. So δ_(i,j) → 0, the error terms tend to 0, and the thermal values converge by 7.2(a) (FlatMix.lean, mix_strict).
- *Equality in the score condition, by a limit.* Suppose only score m_j ≤ (1 − t)·score p_j + t·score q_j. Let g_j > 0 be half the gap from the score of m_j to that of r. For 0 < e < 1, let m_j⁻ be m_j with its score lowered by e·g_j, and m_j⁺ be m_j with its score raised by g_j; the families {m_j⁻} and {m_j⁺} are good for r. All statements here are about the whole families over j ∈ J.
  - The pairs m_j⁻ have strict gaps, so the strict case gives U_r({m_j⁻}) ≤ (1 − t)·U_r({p_j}) + t·U_r({q_j}).
  - The pair m_j has the site of m_j⁻ and m_j⁺, and its score is below (1 − e)·score m_j⁻ + e·score m_j⁺ = score m_j + e²·g_j. So the strict case at the fraction e gives U_r({m_j}) ≤ (1 − e)·U_r({m_j⁻}) + e·U_r({m_j⁺}).
  - Together, U_r({m_j}) ≤ (1 − e)·((1 − t)·U_r({p_j}) + t·U_r({q_j})) + e·U_r({m_j⁺}). Let e → 0 (FlatMix.lean, mix_eq).
- *Any H.* Drop r from H (7.2(a)), choose p_j and q_j for the other members, and enlarge the images of the p_j and q_j to F ∪ {r} and G ∪ {r} by monotonicity (7.2(a); FlatMix.lean, U_mix).

*Needs:* §§6.6, 6.7, 7.1 and 7.2.

Locators: OAI26lib RankCircuits/Bose/FlatMix.lean (U_mix, with the steps mix_strict and mix_eq).

*Status:* T2, the convexity step of the route of 7.4(c).

Route detail: FlatMix.lean was read.

**Checks.**

- *Equality along a ray.* hc(λD, λc) = λ·hc(D, c) for λ > 0. On E = ℝ at T = 1, take r = (0, 0), F = {(1, −1)}, G = {(3, −3)}, t = 1/2 and H = {(2, −2)}. Then U_r(H) = hc(2, 2) ≈ 0.917350, and (1/2)·hc(1, 1) + (1/2)·hc(3, 3) ≈ 0.229338 + 0.688013 = 0.917350: equality.
- *A strict case.* With F = {(−1, −1)}, G = {(1, −1)} and H = {(0, −1)} at t = 1/2, U_r(H) = hc(0, 1) = 0 ≤ hc(1, 1) ≈ 0.458675.
- *The score condition is needed.* With F and G as in the first Check and H = {(2, −1)}, whose score exceeds the combination −2, U_r(H) = hc(2, 1) ≈ 1.865504 > 0.917350.

### Examples

For one tap of lower score than the row the formula is the hinge formula of Layer 1. For S = E with Euclidean pair distances, the model of a book is the ν_1-integral of the excess of its profile over the row.

### Dependencies

7.1 needs 6.1, 6.7 and Mathlib. 7.2 needs 6.4, 6.5, 6.8 and 7.1. 7.3 needs 6.8, 7.1, 7.2 and 7.5. 7.4 needs 1.4, 1.5, 7.1–7.3, 7.5 and ArithmeticTensorProductFormula §11.5. 7.5 needs 6.6, 6.7, 7.1 and 7.2. So the order is: convergence (7.2), convexity (7.5), extrusion (7.3), the formula (7.4).

## Layer 8: doubling

### 8.1 Doubling functions

A function f on (0, ∞) doubles with width w and constant c if |f(2t) − f(t) − w·ln 2| ≤ c/t for all t > 0. Then c ≥ 0, and |f(2^n·t) − f(t) − n·w·ln 2| ≤ 2c/t for all n ≥ 0 and t > 0, since Σ_(j<n) c/(2^j·t) ≤ 2c/t. Differences of doubling functions double, with the difference of the widths and the sum of the constants.

In Suggested.lean this is `IsDoubling`.

*Needs:* Mathlib only.

Locators: OAI26lib RankCircuits/Bose/Doubling.lean (Doubles, Doubles.sub, Doubles.nonneg, Doubles.iter).

*Status:* definition, with T1 consequences.

### 8.2 The doubling estimate

Let Y be a set, r a pair and F a finite set of pairs on Y, good for r. Let b be a lower bound of the scores of F ∪ {r}, and c = max(Σ_(p∈F) (score p − b), Σ_(p∈F) (score r − score p))/2.

The statement: for every set S of sites, field K, width W, nonarchimedean absolute value v, price P on S at W for v, and σ : Y → S, the function t ↦ thermal_P(σ, t, r, F) doubles with width W(σ(sites of F ∪ {r})) and constant c.

Route (outline).
- *Coarse digits.* A model whose row and tap words are pairs (n, bit), with doubled scores, is the fine model at doubled scores times a binary label shared by all its sites, and the prices of the two factors add (6.3(a)). That label has price W(σ(sites))·ln 2 (3.3(ii) through 3.5(v); Digit.lean).
- *Fine ≤ coarse + Σ_(p∈F) (score p − b)/(2t).* Shift the scores by −b, so that all are ≥ 0.
  - Expand in the monic basis X^(n mod 2)·(X(X + 1))^(n div 2). Its jets of order ⌊n/2⌋ at 0 and at −1 have integral coefficients.
  - Read the top coefficient back from the two jets (Digit.lean, JetMove.lean, Jet.lean). This is a case of Hermite interpolation at two nodes, with integral inverse; the library proves it by induction along the basis.
- *Coarse ≤ fine + Σ_(p∈F) (score r − score p)/(2t).* Shift the scores by −score r, so that all are ≤ 0. Encode a slot as a colour times (X(X + 1))^n (Digit.lean, JetMove.lean).
- *The two comparisons* compare devices by the rules of 6.3, and pass from one tensor to the other by keeping degree 0 of a second score, the degeneration 5.2(d) (Digit.lean, thin_le and thick_le).
- *Together.* thermal(2t) and thermal(t) + W(σ(sites))·ln 2 differ by at most c/t (Assembly.lean, doubling). The library's statement asserts that some c exists; its proof gives this c.

*Hermite interpolation used.* For d ≥ 0 take the nodes 0 and −1 with multiplicities m = ⌊d/2⌋ + 1 and n = ⌈d/2⌉, so that m + n = d + 1.
- The jets of 1, X, …, X^d are their Hasse derivatives of order < m at 0 and of order < n at −1. Their matrix has integer entries and determinant (−1)^(mn), by the confluent Vandermonde determinant of ArithmeticInterpolationDeterminants §1.3. So its inverse has integer entries.
- Hence each coefficient of a polynomial of degree at most d over K is an integral combination of these jets.
- Integers have absolute value at most 1 for a nonarchimedean v. The library's jets at −1, the coefficients of p(−(X + 1)), are the Hasse derivatives at −1 up to signs.

In Suggested.lean this is `isDoubling_thermalValue`.

*Needs:* §§3.3, 3.5, 5.2, 6.3, 6.4, 6.7 and 8.1; ArithmeticInterpolationDeterminants §§1.1 and 1.3.

Locators: OAI26lib RankCircuits/Bose/Doubling.lean (sites, Doubling), RankCircuits/Bose/Digit.lean (thin, thick, thick_le, thin_le, thick_eq), RankCircuits/Bose/Jet.lean (reconstruction), RankCircuits/Bose/JetMove.lean, RankCircuits/Bose/Assembly.lean (doubling).

*Status:* T2.

Route detail: Doubling.lean was read, and Assembly.lean at its statements.

No counterpart was found in OAI26RHE; its equation (4.83) (p. 384) obtains a factor ln p from a shell of Λ.

**Checks.**

- *One tap.* F = {p} at distance D > 0 from r, with score gap c₀ > 0 and b = score p, gives c = c₀/2. Here thermal(t) = hc(D, c₀/t), and f(2t) − f(t) − D·ln 2 = D·ln((1 + e^(−y/2))/2) with y = c₀/(tD). Its absolute value is at most D·y/4 = c₀/(4t) ≤ c/t, since (1 + e^(−u))·e^(u/2) ≥ 2.
- *Numerically.* At D = c₀ = t = 1, f(2) − f(1) − ln 2 ≈ 0.932752 − 0.458675 − 0.693147 = −0.219070, within c/t = 1/2.
- *Degenerate sets.* For F = ∅ and for F = {r} the thermal value is 0 for all t (6.4(f)), and the sites are {σ(site r)}, of width 0. So the estimate holds with every c ≥ 0: for F = ∅ the formula gives c = 0, and for F = {r} it gives c = (score r − b)/2.

### Examples

For one tap at distance D > 0 from the row and score gap c₀ > 0 the doubling defect is D·ln(2/(1 + e^(−c₀/(2tD)))), which decays like c₀/(4t).

### Dependencies

8.1 needs Mathlib only. 8.2 needs 3.3, 3.5, 5.2, 6.3, 6.4, 6.7, 8.1 and ArithmeticInterpolationDeterminants §§1.1 and 1.3.

## Layer 9: the width of a price on a Euclidean flat

Throughout, s ⊂ E is nonempty and finite, and w(s) = √(2π)·∫ max_(x∈s) ⟨x, g⟩ dγ_E(g) is the Gaussian width of ArithmeticTensorProductFormula §1.1. It equals the first intrinsic volume of s, written V₁(s) here since W is a width function, of SpectralPointsOfPlacedTensors §8.1 (ArithmeticTensorProductFormula §1.3(a)).

### 9.1 The width along an air

(a) For every air on a finite-dimensional E, over any field, set of sites, widths and absolute values, W_i(σ_i(s)) → w(s) along u.

Route.
- *Probes.* Fix o ∈ s and the row (o, 0). For a > 0 the probes F_a = {(x, −a) : x ∈ s} are good for the row. Their gain is (ρ(k) − a)⁺, where ρ(k) = max_(x∈s) ⟨x − o, k⟩ ≥ 0, and their sites are s.
- *Doubling.* Let f_(a,i)(t) be the thermal value of P_i at (σ_i, t). Billing gives f_(1,i)(t) = f_(2,i)(2t) (6.7, Checks). So 8.2 for F_2 gives |f_(1,i)(t) − f_(2,i)(t) − W_i(σ_i(s))·ln 2| ≤ c/t, with one c for all i.
- *The formula.* By 7.4(d), f_(1,i)(t) − f_(2,i)(t) → ∫ κ(ρ) dν_t for fixed t, where κ(y) = (y − 1)⁺ − (y − 2)⁺ is continuous with values in [0, 1].
- *From ν_t to Λ.* By 1.3(b), ∫ κ(ρ) dν_t is within 1/t of ∫ κ(ρ) dΛ. So W_i(σ_i(s))·ln 2 is eventually within (c + 2)/t of ∫ κ(ρ) dΛ, for every t > 0, and tends to it.
- *The value.* ρ is positively homogeneous of degree 1. So the tail formula StandardDistributions §11.6(d) gives Λ({ρ > a}) = (√(2π)/a)·∫ ρ dγ_E = w(s)/a, since ∫ ⟨o, g⟩ dγ_E = 0. Hence ∫ κ(ρ) dΛ = ∫_0^1 Λ({ρ > 1 + y}) dy = w(s)·ln 2.

*Needs:* §§1.3, 1.4, 3.2, 6.7, 7.4 and 8.2; ArithmeticTensorProductFormula §§1.1 and 1.3; StandardDistributions §11.6.

Locators: OAI26lib RankCircuits/GWidth.lean (gwidth), RankCircuits/Bose/Echo.lean (Echo, echo, defect_bound, pin), RankCircuits/Bose/Width.lean (ridge_tail, integral_cap, Air.width_of_doubling), RankCircuits/Bose/Assembly.lean (Air.width_limit).

*Status:* T1 from Layers 1, 7 and 8.

Route detail: the proof of Air.width_of_doubling in Width.lean was read; Echo.lean is cited at Echo, echo, defect_bound and pin.

**Checks.**

- *The last step.* ∫_0^1 w(s)/(1 + y) dy = w(s)·ln 2 ≈ 0.693147·w(s).
- *The constant c is uniform in i.* The constant of 8.2 depends only on the scores of F_2 and of the row. With b = −2 the two sums are Σ (−2 + 2) = 0 and Σ (0 + 2) = 2|s|, so c = |s|, whatever the price.

### 9.2 The width of a price on a flat

(b) Let E be finite-dimensional, P a price on S at W for v, and σ : E → S with d(σ(x), σ(y)) = ‖x − y‖ for all x, y ∈ E. Then W(σ(s)) = w(s). Nothing is asked of P except its pair distances on σ(E), and v is any nonarchimedean absolute value.

(c) The same holds for every real inner product space E, of any dimension, with the first intrinsic volume V₁(s) in place of w(s): along every air on E, W_i(σ_i(s)) → V₁(s), and W(σ(s)) = V₁(s) in the setting of (b).

Route.
- (b) Apply (a) to the constant air.
- (c) Let V be the span of s, which is finite-dimensional. Restricting σ, or the maps σ_i of the air, to V gives an air on V with the same distances. By (a) and (b) on V, the limit is √(2π)·∫ max_(x∈s) ⟨x, g⟩ dγ_V(g), which is V₁(s) by ArithmeticTensorProductFormula §1.2(c).

In Suggested.lean the Gaussian width w is `gaussianWidth`, restated from ArithmeticTensorProductFormula §1.1, and (b) is `width_image_eq_gaussianWidth`.

*Needs:* §9.1; ArithmeticTensorProductFormula §§1.2 and 1.3; SpectralPointsOfPlacedTensors §8.1.

Locators: OAI26RHE §3.2.1.2, the paragraph on the width on a Euclidean flat (p. 130), compared below; OAI26lib RankCircuits/Bose/Assembly.lean (width_formula). Clause (c) is written here.

*Status:* T1 from Layers 1, 7 and 8.

*Comparisons.*
- OAI26RHE proves the Gaussian width formula on a Euclidean flat otherwise, by submodularity, hull invariance, a triangle bound and an interpolation. The library's statement assumes none of these, and its route passes through Layers 7 and 8.
- SpectralPointsOfPlacedTensors §8.3 characterises V₁ on a convex set by five laws, among them intersecting submodularity and a triangle bound. PlanarPricesInPositiveCharacteristic §5.2 applies it to dual-test prices with Euclidean wires. So for dual-test prices, which are prices for the trivial absolute value by 3.5(vi), those roadmaps give (b) by another route.
- No roadmap states those two laws for prices at a nontrivial absolute value; ArithmeticTensorPricesPartII §1.1 gives only joint convexity. So (b) at nontrivial v is not a corollary of that route, and (b) adds the prices at every nonarchimedean v, from their pair distances alone.

**Checks.**

- *Two points.* For s = {x, y}, (b) reads W({σ(x), σ(y)}) = ‖x − y‖, which is the hypothesis.
- *Three points on a line.* w({0, 1, 2}) = √(2π)·∫ max(0, g, 2g) dγ(g) = √(2π)·2·∫ g⁺ dγ = 2 = W. So any price with Euclidean distances on a line has W = 2 on these three sites.
- *A triangle.* On ℝ², the price of 4.6's Check (ln 2 times a dual-test price with Euclidean wires) has W(s) = (‖x − y‖ + ‖y − z‖ + ‖z − x‖)/2 for s = {x, y, z}, by (b) and ArithmeticTensorProductFormula §1.3(a).

### Examples

At every nonarchimedean v, a price whose pair distances are Euclidean on a flat has the Gaussian width there: half the perimeter for a triangle, the length for a segment.

### Dependencies

9.1 needs 1.3, 1.4, 3.2, 6.7, 7.4, 8.2, ArithmeticTensorProductFormula §§1.1 and 1.3, and StandardDistributions §11.6. 9.2 needs 9.1, ArithmeticTensorProductFormula §§1.2 and 1.3, and SpectralPointsOfPlacedTensors §8.1.

## Worked examples

- *One tap, through the layers.* Let p be a pair at distance D from r with score gap c > 0. Then:
  - the wire of 5.4(g) has sector price hc(D, c);
  - model(r, {p}) = hc(D, c) (6.4(f));
  - at temperature T the thermal value is hc(D, c/T), and so is U_r({p}) (7.2(a));
  - on a flat it equals the hinge integral of ν_T (1.5(f), 7.4(c));
  - it doubles with width D and constant c/2 (8.2).

  At D = c = T = 1 every one of these is ≈ 0.458675.
- *The Bose measure.* ν_1 = B_0 on Site (2.1(a)). Its half-space mass at a = 1 is ≈ 0.581977, against 1 for Λ.
- *A segment.* On ℝ with Euclidean pair distances, W({0, 1, 2}) = 2 (9.2(b)).

## Downstream consumers

A citation of the form §k(x) in the later parts of the family refers to Layer k here, and to its clause (x) in the section of Layer k that states it. The consumers below are planned.

- *ArithmeticTensorProductFormulaPartV* and *ArithmeticTensorProductFormulaPartVI* are to use the CN clause of Layer 4: 4.5(f), which Part V is to extend to classes on sets of any size, and 4.6(c).
- *ArithmeticTensorProductFormulaPartX* is to use:
  - 3.1(a), 3.2(b), 3.3(c), 3.5(v) and (vi);
  - 4.1(a), 4.2(b), 4.6(c), 4.4(d) and 4.3(e);
  - 6.5(g);
  - Layers 8 and 9.
- Parts IV and VII–IX are to use this roadmap through these parts.
- *PressureLawsAndTaggedPacketsPartII* is to use:
  - Layer 1;
  - Layer 3, for crude prices of charge k with a flag, their width and their distance;
  - 4.2(b), 4.6(c) and 4.4(d);
  - Layers 5, 6 and 7;
  - 9.1(a).
- *PressureLawsAndTaggedPacketsPartIV* is to use Layer 1, for Λ on every Euclidean space and its density 1.4(g). The measure Λ itself is PressureLawsAndTaggedPackets §1.2, so that citation is served by §1.2 there together with Layer 1 here.
- Continuations of ArithmeticTensorPrices at nontrivial absolute values may cite Layers 3 and 4.

ArithmeticTensorProductFormulaPartIII comes before this roadmap and cites none of its sections: 4.5 cites its §6.1(a), and its §§3.2(i) and 3.3(ii), the direct-sum law and folding at every tariff, are compared with 3.4 above.

## Scope and ownership

This roadmap owns:
- the measures ν_t, the theta defect, the defect law δ_t and the defect ∂_t, the decomposition Λ = ν_t + ∂_t, the tail formula, the density of Λ, half-space masses and hinge integrals of ν_t (Layer 1);
- the relation of ν_t and Λ to the Bose measures (Layer 2);
- crude prices, their width, the logarithmic sum bound, folding, the exact direct-sum law and the passage between crude prices and prices, at every absolute value (Layer 3);
- the geometry of the pair distance of a price at every nonarchimedean absolute value: wire laws, limits, insertion and the CN inequality for prices (4.1–4.4 and 4.6);
- sector prices of scored tensors (Layer 5);
- pairs, books, devices, taps, bundles, rows, masks, models and thermal values (Layer 6);
- airs, heats and the one-row formula (Layer 7);
- doubling (Layer 8);
- the width of a price on a Euclidean flat (Layer 9).

One of its sections cites a general fact whose subject is a layer of another roadmap: the CN inequality for classes of pseudometrics, 4.5(f). As a statement it belongs in ArithmeticTensorPricesPartII Layer 6, after §6.2, whose route proves it in step 2 for every member of a class as in that section. ArithmeticTensorProductFormulaPartIII, which comes before this roadmap, states it as its §6.1(a), in that layer's generality and with that placement. 4.5 cites it from there under the label (f), for 4.6 and the later parts of the family, and plans no statement or proof of its own.

Two general facts of probability that Layers 1 and 9 use belong to StandardDistributions, which states them in its own generality:
- §11.6, Gaussian scale mixtures with an s-finite mixing measure. The scale mixtures of its §11.1 have a probability as mixing law, while ρ_∞ has infinite mass, since ρ_∞((x, ∞)) = √(2π)/x.
- §3.11, the Laplace law as a Gaussian variance mixture. Its §3.1 has the Laplace law, and Tau Ceti has it as a difference of exponentials, but neither has this representation.

It cites, and does not restate:
- layouts, views, tariffs and prices at a tariff, the dictionary with local prices, the Gaussian width and its Gaussian formula, the Bose measures with their scaling, splitting, integrability and hinge integrals, the countable soft maximum, the determination of B_0 by its hinge integrals, and the determination of an s-finite measure with no mass at 0 on a separable real Hilbert space by its hinge integrals: ArithmeticTensorProductFormula §§1.1–1.3, 2.1–2.4, 3.1, 7.4, 9.1, 9.3, 9.5 and 11.5;
- the measure Λ_E, with its σ-finiteness, isometry invariance, scaling and unit half-space masses: PressureLawsAndTaggedPackets §1.2;
- soft maxima, block families, flexible and local prices, and the sum bound, labels, wires and moving legs: ArithmeticTensorPrices §§8.1–8.4 and 9.2;
- joint convexity in the placement, the wire laws, the tensor-free metric theorem and dual-test prices: ArithmeticTensorPricesPartII §§1.1, 6.1, 6.2 and 8.4;
- the CN inequality for every member of a class of pseudometrics as in ArithmeticTensorPricesPartII §6.2: ArithmeticTensorProductFormulaPartIII §6.1(a), proved by step 2 of the route of ArithmeticTensorPricesPartII §6.2, and cited in 4.5;
- dual-test prices as local prices: PlanarPricesInPositiveCharacteristic §1.4;
- the Laplace law: StandardDistributions §3.1;
- the method of types: LargeDeviations §6.1;
- the CN inequality: CATZeroSpaces §§1.1 and 6.2;
- Hermite interpolation and the confluent Vandermonde determinant: ArithmeticInterpolationDeterminants §§1.1 and 1.3;
- the first intrinsic volume: SpectralPointsOfPlacedTensors §8.1.

*Relations to ArithmeticTensorProductFormula.*
- Prices here are its prices at the tariff (v, flag off, 1) (3.2), and its §2.3 and §11.5 are cited, not restated.
- The sector prices and devices here (5.1, 6.2) restate a second development of the library that parallels its Layers 3, 4, 10 and 11.
- 7.4(d) on Site at T = 1 is the integral ∫ gain dB_0 of its §11.7(5) (7.4).
- These relations are remarks; no statement of either roadmap is derived from the other's parallel objects.

*Cases in other roadmaps.*
- The cases of 3.4(iii), (iv) at the trivial absolute value are SpectralPointsOfPlacedTensors §§4.2 and 4.4, ArithmeticTensorPricesPartII §9.0 and PlanarPricesInPositiveCharacteristic §1.4.
- The same two laws at every tariff, for functions that obey every other law of a price there, are ArithmeticTensorProductFormulaPartIII §§3.2(i) and 3.3(ii). At nonarchimedean tariffs these functions are crude prices with the flag on and the laws agree; elsewhere the two statements assume different laws (3.4).
- The case of 9.2(b) for dual-test prices is SpectralPointsOfPlacedTensors §8.3 with PlanarPricesInPositiveCharacteristic §5.2.

These citations are comparisons, not needs.

Flats, anchors and thermal families are outside this roadmap: ArithmeticTensorProductFormulaPartIII owns them (its Layers 1, 2, 4–7 and 14). The existence of flats over ℚ in dimension at least 3, the classes of the induction, the press, speed, the diagonal step, reduction, modular prices and stars are outside it too, and the planned Parts IV–X of the family are to own them (Downstream consumers). The packet calculus is outside it as well, and the planned later parts of PressureLawsAndTaggedPackets are to own it.

*Status of the statements.* The manuscript and its library are machine-written and unrefereed, and the library is cited as text, not as a build (Conventions). Every statement of Layers 4–9 is an implication about all prices, or all airs. The Checks use prices that exist without later parts.

## Exact supplier contracts

### From Mathlib

- `ProbabilityTheory.stdGaussian`, `ProbabilityTheory.stdGaussian_map` (images under linear isometry equivalences), `ProbabilityTheory.stdGaussian_eq_map_pi_orthonormalBasis` and `ProbabilityTheory.gaussianReal_of_var_ne_zero`: the standard Gaussian and its density (1.1, 1.4, 2.1).
- `MeasureTheory.Measure.map`, `MeasureTheory.Measure.prod`, `MeasureTheory.Measure.sum`, `MeasureTheory.Measure.map_map` and `MeasureTheory.Measure.map_prod_map`: mixtures (1.1).
- `Real.tsum_exp_neg_mul_int_sq`: the functional equation of Θ (1.2).
- `StieltjesFunction.measure` and `MeasureTheory.Measure.ext_of_generateFrom_of_iUnion`: the defect law, and measures determined by their tails (1.3).
- `MeasureTheory.Measure.integral_comp_smul`, `MeasureTheory.lintegral_prod` and `integral_rpow_mul_exp_neg_mul_rpow`: the density of Λ (1.4).
- `MeasureTheory.lintegral_comp_eq_lintegral_meas_lt_mul`: the layer-cake formula (1.5).
- `AbsoluteValue`, `IsNonarchimedean`, `WithBot`, `EReal` (Layers 3–6).
- `Polynomial` and `Polynomial.taylor`: rows and the Taylor shift (6.1, 6.3).
- `Ultrafilter` and `Filter.limUnder`: limits of prices and airs (4.3, 7.1).
- `InnerProductSpace.ofNorm`: the parallelogram law (4.5, 7.3).
- `riesz_extension`, `RealRMK.rieszMeasure` and `geometric_hahn_banach_compact_closed` (7.4).

### From Tau Ceti

- `TauCeti.softMaximum`: soft maxima at positive width (Conventions, through ArithmeticTensorProductFormula).
- `TauCeti.IsGeodesicSegment.dist_sq_le`: the CN inequality along a geodesic of a CAT(0) space, the form of CATZeroSpaces §1.1 used in 4.5.
- `TauCeti.Probability.laplaceMeasure` and `TauCeti.Probability.charFun_laplaceMeasure`: the Laplace law and its characteristic function at positive scale; at scale b ≤ 0 the law is the zero measure (`TauCeti.Probability.laplaceMeasure_of_nonpos`), through StandardDistributions §§3.1 and 3.11 (1.5).

### From TauCetiRoadmap.ArithmeticTensorProductFormula

- §1.1: the Gaussian width w (Layer 9).
- §1.2(c): the Gaussian formula of the first intrinsic volume in every real inner product space (9.2(c)).
- §1.3(a): w = W (Layer 9).
- §2.1: tariffs, charge and operator norms (3.2).
- §2.2(b): layouts, products, atoms, supports and local matrices (3.1).
- §2.3(c): prices at a tariff on any set of sites at any width function (3.2).
- §2.4(d): the dictionary with local prices, and law (6) as a consequence (3.2).
- §3.1(a): views and the push-forward (3.1).
- §7.4(m): the countable soft maximum in nats (5.4).
- §§9.1 and 9.3(a)–(d): β, β_q, B_q, β*, σ_q, F_(q,s) and Z_q, with positivity, scaling, splitting and integrability (2.1).
- §9.5(f), (g): hinge integrals of B_q and the values of Z_q (2.1).
- §11.5(6): the determination of B_0 by its hinge integrals (2.1).
- §11.5(7): the determination of an s-finite measure with no mass at 0 on a separable real Hilbert space by its hinge integrals, when they are integrable in a (7.4). Its case μ′ = B_0 is §11.5(6).
- §11.7(5): the one-row formula for features, for comparison only (7.4).

### From TauCetiRoadmap.PressureLawsAndTaggedPackets

- §1.2: the measure Λ_E on every finite-dimensional real inner product space; σ-finite, invariant under linear isometries, with Λ(t·U) = Λ(U)/t and Λ({⟨x, ·⟩ > c}) = 1/c for unit x (1.1, 1.4, 1.5).

### From TauCetiRoadmap.ArithmeticTensorPrices

- §8.1: soft maxima in bits (3.2).
- §8.2: block families (3.2).
- §8.3: flexible prices (3.2, 4.4).
- §8.4: width functions and local prices (3.2).
- §9.2: the sum bound, labels and wires, moving a leg, and consequences for W (3.5, 4.1, 5.3, 5.4).

### From TauCetiRoadmap.ArithmeticTensorPricesPartII

- §1.1: joint convexity of local prices in the placement (6.6); step 3 of its route, the exterior decomposition of a doubled wire into two cut summands, which the route of 4.2 takes as its tool (4.2).
- §6.1: Busemann convexity and the crossing inequality (4.2, 4.5).
- §6.2: classes of pseudometrics and the tensor-free metric theorem. Step 2 of its route, with the Euclidean sectors of step 1, proves the CN inequality for every member, which ArithmeticTensorProductFormulaPartIII §6.1(a) states, 4.5(f) cites and 4.6 applies (4.5).
- §8.4: dual-test prices; their insertion and compactness for comparison (3.5, 4.3, 4.4).

### From TauCetiRoadmap.SpectralPointsOfPlacedTensors

- §8.1: the first intrinsic volume V₁ of a finite point set (Layer 9).

### From TauCetiRoadmap.PlanarPricesInPositiveCharacteristic

- §1.4: dual-test prices as local prices for the trivial absolute value at the width w_p (3.5(vi)).

### From TauCetiRoadmap.ArithmeticTensorProductFormulaPartIII

- §6.1(a): the CN inequality d(o, z)² ≤ (1 − t)·d(x, z)² + t·d(y, z)² − t(1 − t)·d(x, y)² for every member d of a class of pseudometrics on nonempty finite sets as in ArithmeticTensorPricesPartII §6.2, with o at fraction t ∈ [0, 1] between x and y, in the convention of Layer 4 (4.5(f), applied in 4.6).
- §§3.2(i) and 3.3(ii): the direct-sum law and folding at every tariff, for comparison only (3.4).

### From TauCetiRoadmap.StandardDistributions

- §3.1: the Laplace law and its characteristic function (1.5).
- §3.11: the Laplace law as a Gaussian variance mixture. For V exponential of mean 1 and G with law γ_E, independent, b ≠ 0 and x ∈ E with x ≠ 0, ⟨x, b·√(2V)·G⟩ has the Laplace law of location 0 and scale |b|·‖x‖ (its clause (b)); at b = 0 or x = 0 the variable is 0 (its clause (c)). Used with b = t/n in 1.5(e).
- §11.6: Gaussian scale mixtures with an s-finite mixing measure. For an s-finite Borel measure ρ on ℝ with ρ((−∞, 0]) = 0, M_E(ρ) is the image of γ_E ⊗ ρ under (g, r) ↦ r·g, restricted to E ∖ {0}; it is additive and countably additive in ρ and commutes with nonnegative multiples (a), its image under x ↦ a·x for a ≠ 0 is M_E of the image of ρ under r ↦ |a|·r (b), it is absolutely continuous for Lebesgue measure (c), and M_E(ρ)({f > a}) = ∫_({f>0}) ρ((a/f(g), ∞)) dγ_E(g) for a Borel f ≥ 0 positively homogeneous of degree 1 and a > 0 (d). Used in 1.1, 1.3, 1.4, 1.5 and 9.1.

### From TauCetiRoadmap.LargeDeviations

- §6.1: the method of types on finite alphabets (3.4, 5.2, 5.4).

### From TauCetiRoadmap.CATZeroSpaces

- §1.1: the CN inequality (4.5, 4.6).
- §6.2: normed CAT(0) spaces are inner product spaces, the characterisation used in step 1 of ArithmeticTensorPricesPartII §6.2 (4.5).

### From TauCetiRoadmap.ArithmeticInterpolationDeterminants

- §1.1: Hermite interpolation with multiplicities (8.2).
- §1.3: the confluent Vandermonde determinant ∏_(i<j) (a_j − a_i)^(m_i·m_j) over every commutative ring (8.2).

## References

- [OAI26RHE] OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, OpenAI Math Release preprint, December 19, 2026 edition, repository openai/math. It is machine-written and not refereed. Cited by printed number:
  - §3.2.1.2, the paragraphs on recognising the direct-sum rule (p. 127) and on the width on a Euclidean flat (p. 130);
  - §3.3.3 (p. 158);
  - Definition 3.54 (p. 176), Definitions 3.55 and 3.56 (p. 177), Definition 3.57 and the paragraph on a universal bound on the increment (p. 178), Definition 3.58 and the paragraph "One row and one tap" (p. 179), Definition 3.59 and the paragraph "A general profile on one row" (p. 180);
  - equation (4.83) (p. 384).
- [OAI26lib] OpenAI, the formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI/NumberTheory (Lean 4 with Mathlib), commit 25d68c0. It is machine-written and unrefereed, and was consulted as text. It is cited by path and declaration name at each section, chiefly in the folders RankCircuits/Momentum, RankCircuits/QPrice, RankCircuits/PriceGeometry, RankCircuits/ScoreSector, RankCircuits/Chip and RankCircuits/Bose, with ExtendedRiemannHypothesis/Price, Transcendence/Tensor and HeckeWeil/Prism.
