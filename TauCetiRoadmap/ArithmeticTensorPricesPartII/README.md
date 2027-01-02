# Roadmap: arithmetic tensor prices, part II

**Summary.** ArithmeticTensorPrices defines flexible, local and geometric prices of placed tensors, and the arithmetic predicates of one price over a number field: the archimedean obstruction, the height inequality, samples and the product formula, but constructs no geometric price. This roadmap studies these prices as functions of the placement, relates the predicates to one another, and proves that geometric prices with all of them exist.

The headline theorems:

- *Implications among the predicates.* Let H be a local price for the trivial absolute value of a number field K at any width function. If H has the archimedean obstruction at fixed rates α, γ > 0 at every nonzero integral tensor, it satisfies the height inequality. A geometric price over K with the height inequality that is at most the upper price over ℂ on nonzero tensors with entries in ℤ satisfies the product formula at the identity of K. The product formula passes to subfields and, by an ultralimit, to one geometric price over every field of characteristic 0 algebraic over ℚ.
- *Wire geometry.* For every price H on a finite set of at least two parties over any field, the wire pseudometric d(a, b) = H(E_ab(2)) is Busemann convex and satisfies a crossing inequality that ℓ¹ distances fail. A class of pseudometrics on finite sets that is closed, stable under pull-back, positive multiples and insertion of a point on a segment, and whose members satisfy these two laws, contains every finite subset of the Euclidean plane once one member violates the four-point condition.
- *Duality and the crossing rule.* On at least two parties, X ⪯₂ Y holds for nonzero tensors with entries 0 and 1 exactly when φ(X) ≤ φ(Y) for every modular functional φ (additive under ⊗ and monotone for ⪯₂). The two-error crossing rule fails, and some modular functional and some spectral point over ℚ on four parties have wire pseudometrics that violate the four-point condition.
- *Existence.* For every number field K, one geometric price over K has together the archimedean obstruction at all rates, the height inequality, the bound by the upper price over K and, on tensors with entries in ℤ, over ℂ, the product formula at the identity, placewise choice and residue recovery. Over every field of characteristic 0 there is a price system on the plane with the Euclidean distance as wire pseudometric and the first intrinsic volume V₁ as shared-bit price, and the crossing tensor has no cheap resolutions.

The roadmap continues ArithmeticTensorPrices, whose prices, predicates and crossing rule it takes, and SpectralPointsOfPlacedTensors, which supplies placed tensors, prices, price systems and the upper price and whose four-point criterion it decides in characteristic 0. AsymptoticSpectra (Strassen's duality), CATZeroSpaces (the CN inequality and normed CAT(0) spaces, for the metric theorem) and GlobalNumberFields (places and local degrees) supply the rest.

Below, Layers 1 and 2 treat local prices as functions of the placement, residue prices and the implications among the predicates; Layers 3 and 4 placewise choice, residue recovery and means of samples; Layers 5 and 6 the comparison ⪯₂, modular and trajectory functionals, the crossing rule and the wire geometry; Layer 7 grids of triangle labels and a conditional robust two-error bound; Layers 8 and 9 dual-test prices, profiles, the height property and the existence statements.

## Conventions

- **Inherited notation.** Placed tensors, labels Δ_S(q), wires E_ab(q), restriction ≤, ≈, ⊕, ⊗, prices, spectral points, price systems, wire systems, supplies, the upper price UP and widths of sets are those of SpectralPointsOfPlacedTensors (Conventions, 1.1–1.4, 4.1, 5.1, 6.1). Flexible, local and geometric prices, width functions, soft_w, block families, places, n_v, ‖·‖_w, arch, integral tensors, P-closeness, dyadic heights, ⪯₂, modular prices, terms of height C, the two-error crossing rule, block discounts, the archimedean obstruction, the height inequality, samples and the product formula are those of ArithmeticTensorPrices (Conventions, 3.1, 4.1–4.2, 5.1, 7.1, 8.1–8.5, 11.1, 12.1). V₁(S) is the first intrinsic volume of the hull of a finite S in a real inner product space (SpectralPointsOfPlacedTensors §8.1).
- **Units.** Logarithms are to base 2 and prices are in bits, except in 3.1–3.3 and 4.2–4.3, which keep the natural-unit constants of their route. There H_e = (ln 2)·H, logarithms are natural, and a one-sided price is in nats.
- **Rates.** A flexible price for the trivial absolute value of a number field has the obstruction at rates (α, γ) at T if it has the archimedean obstruction of ArithmeticTensorPrices §11.1 at T at rates (α, γ). It has the obstruction at natural rates if it has it at rates (log₂ e, log₂ e) at every nonzero integral T. The obstruction at rates (α, γ) implies the obstruction at rates (α′, γ′) whenever α′ ≥ α and γ′ ≥ γ, since every decomposition admitted at the larger rates is admitted at the smaller ones.
- **Upper prices over ℂ.** UP_ℂ is the upper price of SpectralPointsOfPlacedTensors §6.1 over ℂ, defined, as there, on nonzero tensors. A tensor with entries in ℤ is a tensor over every field, so UP_ℂ(T) is defined for it whatever field T is read over. For a subfield K of ℂ and a tensor T over K, UP_ℂ(T) ≤ UP_K(T), because restrictions over K are restrictions over ℂ.
- **Modular functionals.** These are defined in 5.2. Every modular price of ArithmeticTensorPrices §4.2, restricted to nonzero tensors with entries 0 and 1, is a modular functional. The statements of Layers 5 and 8 about modular objects are stated for modular functionals, because the library's separation and existence steps produce trajectory functionals (5.4), whose restrictions to rays are functionals on 0/1 tensors, and no extension to all rational tensors.
- **Reading the library.** OAI26lib uses natural logarithms. The translations used below are as follows; each is justified where it is used.
  - Its prices are in nats.
  - Its soft maximum at w is the soft_w of ArithmeticTensorPrices §8.1 with e in place of 2.
  - Its flexible and local prices on an arbitrary site type are those of ArithmeticTensorPrices §§8.3–8.4.
  - Its homogeneous plane prices for the trivial absolute value at the Gaussian width √(2π)·E[max_(x∈S)⟨g, x⟩] are the geometric prices of ArithmeticTensorPrices §8.5. That width is V₁(S): for a pair it is ‖a − b‖, and in general it is π times the mean of the support function over the circle.
  - Its upper price TP is UP_ℂ.
  - Its purely archimedean obstruction is the obstruction at natural rates.
  - Its samples and product formula are those of ArithmeticTensorPrices §12.1.
  - Its modular-mode simulations of 0/1 objects are the comparison ⪯₂ (5.2).
  - Its robust bound has integer errors (7.2).
  - Its tropical prices on trajectories are the trajectory functionals of 5.4.
  - Its tensor prices of the folder Transcendence/Schanuel are the dual-test prices of 8.4, in bits, and its profiles are those of 9.0.

  Module paths are under lean/OAI/NumberTheory unless they say otherwise.
- **Junk values.** As in ArithmeticTensorPrices (Conventions): prices of Layers 1–4 and 9 take −∞ exactly at zero tensors, and they are read with the value 0 there where a price or price system of SpectralPointsOfPlacedTensors is meant. Dual-test prices (8.4) and profiles (9.0) take the value 0 at zero tensors.
- **Sources and route detail.** Every statement below has its route written here, except the inputs (a)–(e) of 8.1, which are stated with locators only: their proofs are the assembly steps of the modules HostSimulate, PatchFinish, GrammarStep, PhaseA, PhaseBOutput, DiskPanel, DiskRouting, SeparatorConstruction, SeparatorMeso, SeparatorNumeric and SeparatorTree of Transcendence/Tensor/Diagonal, which ExtendedRiemannHypothesis/Price/TensorHeight.lean combines. Each section has a line "Route detail" after its route: "in full" means that every step is written out here; otherwise the line names the steps written out here and the OAI26lib modules whose theorems carry the remaining steps, each of which the route states. The library is machine-written and unrefereed. ATG, ACT and OAI26 are unrefereed manuscripts, and no statement rests on them. ATG Lemma 5.2 states 5.1, whose route is written here and does not rest on it; every other citation of them is an analogue. FritzVS2 is a lead for 5.2.
- **Formal statements.** The headline statements are stated against the pinned Mathlib and Tau Ceti in the companion Lean file, in the namespace of this roadmap; each declaration is named at its section. The encoding is that of ArithmeticTensorPrices (Conventions, "Formal statements"). A tensor on a finite set S of sites is a coordinate tensor whose parties are the points of S, that is, a placed tensor with its legs grouped at their sites (SpectralPointsOfPlacedTensors §1.3). A function of placed tensors is a family of functions on the tensors on the finite sets of sites, unchanged by padding with sites of dimension 1 (`pad`). Moving the sites of a tensor by a bijection of the set of sites is `moveSites`. A roadmap file cannot import another, so the definitions of ArithmeticTensorPrices and SpectralPointsOfPlacedTensors that the statements use are restated in the Lean file under their names there: `IsNonzero`, `pad`, `softMax`, `IsIntegralRestriction`, `IsBlockFamily`, `IsFlexiblePrice`, `IsLocalPrice`, `archNorm`, `arch`, `HasArchObstruction`, `HeightInequality`, `IsSample`, `IsPClose`, `IsDyadic`, `IsDyadicOfHeight` and `DyadicLE` of ArithmeticTensorPrices, and `label`, `IsPrice`, `HasExactSupply`, `HasShortSupply`, `upperPrice`, `firstIntrinsicVolume`, `PriceSystem`, `PriceSystem.sharedBitPrice` and `HasCheapResolutions` of SpectralPointsOfPlacedTensors. Spectral points are the members of Tau Ceti's `TauCeti.asymptoticSpectrum` for restriction, as there. The plane is `EuclideanSpace ℝ (Fin 2)`, and the parties 1, 2, 3, 4 of Layers 5 and 8 are 0, 1, 2, 3 of `Fin 4`. At a place v the Lean statements use the degree-normalised `TauCeti.GlobalNumberFields.normAbs`, which is |·|_v^(n_v) at finite and infinite places alike; at a finite place n_v is `localWeight` v, a sample at (ι, t, v) has exponent t/n_v there, and a bound |y|_v ≤ 2^(n·a_v) reads `normAbs` v y ≤ 2^(n·β_v) with β_v = n_v·a_v (in the nats of 3.1, |y|_v ≤ e^(a_v) reads `normAbs` v y ≤ e^(β_v)). The statements of 1.2(a), 2.1, 2.2, 2.3(a), 2.4(a) for geometric prices, 3.1, 5.2, 6.1, 6.2(a), 8.1, 8.2(a), 9.1, 9.2(a), 9.3(a), 9.3(b) and 9.3(c) are in the Lean file. Four statements are not, because each places several legs of a tensor at one site, which needs the grouping of legs of SpectralPointsOfPlacedTensors §1.1, and neither Mathlib nor Tau Ceti has it. They are joint convexity (1.1) and subadditivity (1.2(b)), whose placements (1 − t)·x + t·y and x + y may send distinct legs to one point; residue recovery (3.3), through the midpoint placement (x + y)/2 of the midpoint rule, and with it 9.2(b) as a whole, whose other clauses are the Lean statements of 2.1, 2.2, 3.1 and 9.2(a); and the dual-test price on the plane (8.4(d)), whose transaction law transports tensors along maps of sites. The first sentence of 9.2(c) is not restated: it is the conclusion of the Lean statement of 2.4(a), whose hypothesis the Lean statements of 9.2(a), 2.1 and 2.2 give (9.2). The other sections are not restated there.

## Layer 1: Local prices in the placement

### 1.1 Joint convexity

Prove: let F be a local price for a nonarchimedean absolute value v on a field A at a width function W on a set X (ArithmeticTensorPrices §8.4). Let T be a nonzero tensor, t ∈ [0, 1], and x, y, z placements of the legs of T in X. Suppose that W({x_i, z_i}) = t·W({x_i, y_i}) and W({z_i, y_i}) = (1 − t)·W({x_i, y_i}) for every leg i of dimension at least 2. Then F(T; z) ≤ (1 − t)·F(T; x) + t·F(T; y). Locator: OAI26lib, ExtendedRiemannHypothesis/Price/Joint/Split.lean (Price.real_between), with Joint/Coupling.lean, Joint/Cut.lean and Joint/Exterior.lean. Not stated in the Lean file (Conventions, "Formal statements").

*Needs:* ArithmeticTensorPrices §§8.1–8.4, 9.1, 9.2; SpectralPointsOfPlacedTensors §§1.2, 1.4.

Route:

1. *Reduction to one leg.* Separate convexity, one leg at a time, gives joint convexity by an abstract coupling lemma. Bound the four corner values of a pair of moving legs, then iterate over the legs. Only the two displayed identities for W are used, leg by leg.
2. *One moving leg.* Replace T by T^⊗n, which multiplies F by n and keeps the identities for W. Then the folding cost W(S)·log₂ 2 of a sum of two summands is small against n. Route the moving leg through an identity wire to a new leg, the output, and multiply, under ⊗, by a wire of large alphabet with ends x_i and y_i.
3. *Dichotomy.* If the price difference is at least W({x_i, y_i}) times the log-dimension of the leg, the moving-leg bound (ArithmeticTensorPrices §9.2(c)) gives the inequality. Otherwise use the exterior decomposition of the doubled wire into two cut summands. By the sum bound with m = 2 (ArithmeticTensorPrices §9.2(a)) one summand stays expensive, and placing its output along the segment gives one of two shifted affine bounds.
4. Let n → ∞.

Route detail: the steps are written here; the coupling lemma of step 1 and the dichotomy of step 3 are theorems of Joint/Coupling.lean and Joint/Split.lean, with the cut decomposition of Joint/Cut.lean and Joint/Exterior.lean.

API, proved here:

- On a real normed space E with a width function W whose pair value is W({a, b}) = ‖a − b‖, every local price is convex in the placement: the hypothesis holds for z = (1 − t)x + t·y.

**Checks.**

- *Wires.* For a geometric price, F(E_ab(q); z) = ‖z_a − z_b‖·log₂ q, and the inequality is ‖(1 − t)(x_a − x_b) + t(y_a − y_b)‖ ≤ (1 − t)‖x_a − x_b‖ + t‖y_a − y_b‖. For x_a = (0, 0), x_b = (1, 0), y_a = (0, 0), y_b = (0, 1) and t = 1/2 this reads √2/2 ≈ 0.707 ≤ 1.
- *Degenerate.* For t = 0 or t = 1 the hypothesis forces W({x_i, z_i}) = 0 or W({z_i, y_i}) = 0, and the statement is the moving-leg bound with zero cost.

### 1.2 Translation invariance and subadditivity

Prove:

- (a) Let E be a real normed space and W a width function on E with W({a, b}) = ‖a − b‖ for all a, b. Every local price F at W, for a nonarchimedean absolute value, satisfies F(T; x + c) = F(T; x) for every placement x and every c ∈ E. This applies to V₁ on every real inner product space (SpectralPointsOfPlacedTensors §8.1).
- (b) A geometric price H (ArithmeticTensorPrices §8.5) satisfies H(T; x + y) ≤ H(T; x) + H(T; y).

Locator: OAI26lib, ExtendedRiemannHypothesis/Price/Joint/Convex.lean (translation), with ExtendedRiemannHypothesis/Price/Movement.lean (continuous_real_map, the continuity of the price in the placement), proved there for plane prices. Lean: `IsLocalPrice.map_addRight` states (a), with the translation by c as `moveSites` along `Equiv.addRight` c; (b) is not stated there (Conventions, "Formal statements").

*Needs:* 1.1; ArithmeticTensorPrices §§8.5, 9.1, 9.2(c); SpectralPointsOfPlacedTensors §8.1.

Route:

1. *Continuity.* Moving a leg of dimension q from a to b changes F by at most ‖a − b‖·log₂ q in either direction (ArithmeticTensorPrices §9.2(c)). So F(T; ·) is Lipschitz in the placement.
2. *One-sided translation.* For t ∈ (0, 1] put y_i = c/t for every leg. Then (1 − t)x + t·y = (1 − t)x + c. The hypothesis of 1.1 holds: ‖x_i − ((1 − t)x_i + c)‖ = t‖x_i − c/t‖ and ‖(1 − t)x_i + c − c/t‖ = (1 − t)‖x_i − c/t‖. So F(T; (1 − t)x + c) ≤ (1 − t)F(T; x) + t·F(T; y).
3. With all legs at one point, F(T; y) is the entry size e_v(T), and e_v(T) ≤ F(T; x) by the entry bound (ArithmeticTensorPrices §9.1). Hence F(T; (1 − t)x + c) ≤ F(T; x). Let t → 0 by step 1, and apply the result to −c as well.
4. (b) H(T; x + y) = 2·H(T; (x + y)/2) by homogeneity, and 1.1 at t = 1/2 gives at most H(T; x) + H(T; y).

Route detail: in full.

**Checks.**

- *The norm hypothesis is needed.* A cut price on ℝ² across the half-plane A = {p : p₁ < 0} (ArithmeticTensorPrices §8.4) gives E_ab(2) with a = (−1, 0) and b = (1, 0) the value g. Translated by c = (2, 0), it gives the value 0.
- *Subadditivity on a wire.* For E_ab(q) the statement is the triangle inequality ‖(x_a + y_a) − (x_b + y_b)‖ ≤ ‖x_a − x_b‖ + ‖y_a − y_b‖. With x as in 1.1 and y_a = (0, 0), y_b = (0, 1): √2 ≈ 1.414 ≤ 2.

### 1.3 Tangent prices and residue prices

Prove: let v be a nonarchimedean absolute value on a field A and F a local price for v on ℝ² at V₁. Let R be a commutative ring, ι : R → A a ring homomorphism with v(ι(r)) ≤ 1 for all r, and j : R → k a surjection onto a field with j(r) = 0 exactly when v(ι(r)) < 1. Then there is a geometric price J over k with J(j(T); x) ≤ F(ι(T); x) for every tensor T over R and every placement x. J(j(T); x) is the limit of F(ι(T); a·x)/a as a decreases to 0. Locator: OAI26lib, ExtendedRiemannHypothesis/Price/Tangent.lean and Residue.lean.

*Needs:* 1.1; ArithmeticTensorPrices §§8.1, 8.3–8.5, 9.1, 9.2.

Route:

1. *Monotone rate.* Put f(a) = F(ιT; a·x) for a ≥ 0, where 0·x places every leg at the origin. 1.1 with the collapsed placement, a·x and b·x shows that f is convex on [0, ∞). Moreover f(0) = e_v(ιT) ≤ 0, since ιT has v-integral entries. So f(a)/a is nondecreasing, and its limit as a ↓ 0 exists in ℝ ∪ {−∞}.
2. *Values.* If j(T) ≠ 0, some entry of ιT has absolute value 1, so f ≥ e_v(ιT) = 0 and the limit is ≥ 0. If j(T) = 0, then f(0) < 0 and the limit is −∞.
3. *Descent.* If T and T′ have j(T) = j(T′), then j(T − T′) = 0. The sum bound gives f_T′(a) ≤ soft_(a·V₁(S))(f_T(a), f_(T′−T)(a)), and soft_(aw)(c)/a = soft_w(c/a) (ArithmeticTensorPrices §8.1). In the limit the right side tends to soft_w(J, −∞) = J, so the limit depends only on j(T). Define J on tensors over k through lifts.
4. *Laws.* Lift k-matrices to R-matrices; their images under ι have v-integral entries. Lift block families entrywise, with 0 lifted to 0, which keeps supports. Lift nonzero scalars to elements r with v(ι(r)) = 1. Then additivity, invariance under nonzero scaling, monotonicity under restriction, the direct-sum law and positive homogeneity pass to the limit.

Route detail: in full; OAI26lib also proves the descent of step 3 in Tangent.lean (tangent_congr, with tangent_sum for the soft-maximum bound).

**Checks.**

- *Forced values.* Take A = ℚ, v = |·|₃, R = ℤ, k = 𝔽₃, two sites at distance 1 and T = diag(1, 3). ArithmeticTensorPrices §10.2(a) gives f(a) = a·log₂(1 + 3^(−1/a)). The rate f(a)/a is 0.415 at a = 1, 0.152 at a = 1/2 and 0.0177 at a = 1/4. It tends to 0 = J(diag(1, 0)), which is 1·log₂ of the rank 1.
- For T = diag(1, 4), f(a)/a = 1 for every a, and J(diag(1, 1)) = 1 = log₂ 2.
- *The hypothesis on j is needed.* Take R = ℤ, v = |·|₃ and j the reduction onto 𝔽₂, so j(3) = 1 ≠ 0 while v(3) < 1. For the scalar 3 the rate is log₂|3|₃/a = −1.585/a, which tends to −∞ although j(3) ≠ 0.

### Examples

Wires and translated cut prices in ℝ²; the tangent price of diagonal matrices over ℤ at 3.

### Dependencies

1.1 uses ArithmeticTensorPrices §§8.1–8.4, 9.1, 9.2 and SpectralPointsOfPlacedTensors §§1.2, 1.4. 1.2 uses 1.1, ArithmeticTensorPrices §§8.5, 9.1, 9.2 and SpectralPointsOfPlacedTensors §8.1. 1.3 uses 1.1 and ArithmeticTensorPrices §§8.1, 8.3–8.5, 9.1, 9.2.

## Layer 2: The arithmetic predicates of one price

### 2.1 Obstruction implies the height inequality

Prove: let K be a number field, X a set, W a width function on X, H a local price for the trivial absolute value of K at W, and α, γ > 0. If H has the obstruction at rates (α, γ) at every nonzero integral tensor, it satisfies the height inequality (ArithmeticTensorPrices §11.1). In particular a geometric price with the obstruction at natural rates satisfies the height inequality. Locator: OAI26lib, ExtendedRiemannHypothesis/Price/Height/Obstruction.lean (archOnly_height), with Height/Arithmetic.lean and Height/Amp.lean. Lean: `IsLocalPrice.heightInequality_of_hasArchObstruction`, with the obstruction `HasArchObstruction` and the height inequality `HeightInequality` at the bound 0.

*Needs:* ArithmeticTensorPrices §§2.1, 2.3, 2.5, 8.1, 9.1, 9.2(a), 11.1.

Route. Suppose the height inequality fails at T. Then for some finite s, reals a_v and δ > 0 the hypothesis holds for infinitely many n, while Σ_(v∈s) n_v·a_v + arch(T) < 0.

1. *Gluing.* Combine the approximants Z_v at one large n as Z = Σ_v λ_v·Z_v. The scalars λ_v ∈ K come from strong approximation (ArithmeticTensorPrices §2.5). Near v, λ_v is close to 1; at the other places of s, and at the finitely many other finite places where some Z_v has a denominator, it is small enough to cancel the Z_v there. Then H(Z) ≤ n(H(T) − δ) + W(S)·log₂ #s. Also |(T^⊗n − Z)_x|_v ≤ 2^(n·a_v) up to a constant factor at v ∈ s, and T^⊗n − Z is integral at the other finite places. Only the archimedean size of Z is lost. So T′ = T^⊗n and Z have a price gap g = nδ − O(1), finite-place rates n·a_v and archimedean rates n·log₂‖T‖_w, whose weighted mean is negative.
2. *Stability.* If H(Z) ≤ H(T′) − g with g > W(S), then H(T′ − Z) lies within W(S) of H(T′), by the sum bound with m = 2.
3. *Finite-place amplification.* For a threshold θ ∈ (0, 1), expand (T′)^⊗m = ((T′ − Z) + Z)^⊗m. The words with at least θm factors T′ − Z form the new error, and the others the new cheap part. The cheap part has price gap at least m once 2W(S) + 1 ≤ θg. The rates change by at most θ·|rate| per factor, using that T′ is integral. The archimedean size of the cheap part is at most exponential in m.
4. *Rescaling and archimedean amplification.* By small scalars (ArithmeticTensorPrices §2.3), some c ∈ K makes c·((T′)^⊗m − Z′) integral while c·(T′)^⊗m is archimedean-small. That costs a constant depending on K. Then U = c·((T′)^⊗m − Z′) is a nonzero integral tensor. Expand U^⊗k = (c(T′)^⊗m − cZ′)^⊗k and split it again by a second threshold: words with many factors c(T′)^⊗m are archimedean-small, and the rest is cheap. For large n and m the archimedean rate and the price saving per factor exceed α and γ, so U violates the obstruction at rates (α, γ).

Generality. The route uses only invariance under nonzero scaling, additivity under ⊗, monotonicity under restriction and the sum bound at W. So it holds for local prices at any width function on any set of sites. The fixed rates of the library (one nat for each) are absorbed by the amplifications, so any fixed α, γ > 0 work.

Route detail: the assembly and the rate bookkeeping are written here; gluing, stability and the two amplifications are theorems of Height/Arithmetic.lean, Height/Obstruction.lean and Height/Amp.lean.

**Checks.**

- *A scalar at one place.* K = ℚ, T = 3 with its one leg at one site, s = {3}. Every nonzero Z has H(Z) = 0 > n(H(3) − δ) = −nδ, so only Z = 0 qualifies. It needs 3^(−n) ≤ 2^(n·a₃), that is a₃ ≥ −log₂ 3 ≈ −1.585. The conclusion a₃ + arch(3) = a₃ + 1.585 ≥ 0 holds, with equality at the threshold.
- *Natural rates.* log₂ e ≈ 1.443. The library's purely archimedean obstruction asks ‖E‖_w ≤ e^(−n) = 2^(−1.443n) and a saving of one nat, 1.443 bits, per factor.

### 2.2 Height inequality and upper price imply the product formula

Prove: let K be a number field and H a geometric price over K that satisfies the height inequality and H(T) ≤ UP_ℂ(T) for every nonzero placed tensor T with entries in ℤ (Conventions). Then H satisfies the product formula at the identity of K (ArithmeticTensorPrices §12.1). Locator: OAI26lib, ExtendedRiemannHypothesis/Price/Envelope/Close.lean (Envelope.thermalize), with Envelope/Relay.lean, Envelope/Admissible.lean and Envelope/Wire.lean. Lean: `IsGeometricPrice.productFormulaAt`, with geometric prices `IsGeometricPrice`, the upper price `upperPrice`, samples `IsSample` and the product formula `ProductFormulaAt`.

*Needs:* SpectralPointsOfPlacedTensors §§6.1–6.4; ArithmeticTensorPrices §§8.3–8.5, 9.1, 9.2, 11.1, 12.1.

Route:

1. *Admissible prices.* Fix a finite place v and t > 0. A flexible price for |·|_v^t on ℝ² is admissible when it is at most H on |·|_v^t-integral tensors and at least the entry size. The admissible prices form a compact space in the product topology; ArithmeticTensorPrices §9.1 gives the lower bound and H the upper one.
2. *Tight wires.* An admissible price P is tight on wires when P(E_ab(q)) = ‖a − b‖·log₂ q, which is H(E_ab(q)), for all a, b and q. By the height inequality, some admissible price is tight on wires.
3. *Upgrade.* Take a maximal admissible element P that is tight on wires. A relay from a placed tensor A to a placed tensor B at cost r is a nonzero placed tensor R with entries in ℤ and UP_ℂ(R) ≤ r such that B is a restriction of A ⊗ R. Then P(B) ≤ P(A) + P(R) ≤ P(A) + H(R) ≤ P(A) + r, since R is integral; the upper-price hypothesis enters only here, through the relay kernels R. Planar relays show that P is also tight on labels: P(Δ_S(q)) = V₁(S)·log₂ q, the shared-bit law of geometric prices. This makes P a local price at V₁.
4. *The inequality.* Collecting the samples over a finite set s gives the product formula at T.

The library takes K as a subfield of ℂ only to read the hypothesis through an embedding. On tensors with entries in ℤ the embedding plays no role, so it is dropped here.

Open, and not claimed: whether UP_K, or UP over ℚ, can replace UP_ℂ. Both are larger than UP_ℂ on integer tensors, so the hypothesis would become weaker.

API, proved here:

- *Upper price.* Every geometric price H over ℂ satisfies H(T) ≤ UP_ℂ(T) for every nonzero placed tensor T over ℂ in ℝ². Route: let T have legs in S, put p = UP_ℂ(T) and fix ε > 0. A short supply (SpectralPointsOfPlacedTensors §6.1) writes T^⊗n, for large n, as a sum of at most 2^(εn) restrictions of tensors of wire systems of cost at most (p + ε)n. The wire law and additivity under ⊗ give each of these tensors H at most (p + ε)n, restriction keeps the bound, and the sum bound (ArithmeticTensorPrices §9.2(a)) adds at most V₁(S)·εn. So H(T) ≤ p + ε(1 + V₁(S)); let ε → 0.

Route detail: the assembly and the entry of the upper price are written here; steps 1–3 are theorems of Envelope/Admissible.lean, Envelope/Wire.lean and Envelope/Relay.lean. The API is written here in full.

**Checks.**

- *One point.* With all legs at one point, H(T) = 0 for every nonzero T, and samples at (id, t, v) give T the entry size t·log₂ max_x|T_x|_v. For K = ℚ and T = 30, Σ_(p∈{2,3,5}) log₂|30|_p = −log₂ 30 ≈ −4.907 and arch(30) = log₂ 30. So the product formula at T is the product formula for 30.
- *The upper-price bound on a wire.* For E_ab(4) with ‖a − b‖ = 3, the wire itself is a supply of cost 3·log₂ 4 = 6, so UP_ℂ(E_ab(4)) ≤ 6; E_ab(4) has rank 4 between its two legs, so the two-site rule (SpectralPointsOfPlacedTensors §6.4, (R10)) gives UP_ℂ(E_ab(4)) = 3·log₂ 4 = 6. Every geometric price H over ℂ has H(E_ab(4)) = 6 by the wire law, so the bound of the API holds with equality on this wire.

### 2.3 Subfields and residue prices

Prove:

- (a) Let A be a field, X a set, W a width function on X and H any function from placed tensors over A with legs in X to ℝ ∪ {−∞}, for instance a local price for the trivial absolute value of A at W, the setting of ArithmeticTensorPrices §12.1, whose definition of the product formula reads the same for every such H; the route uses no law of H. If H satisfies the product formula at an embedding ι : F → A of a number field, it satisfies it at ι∘κ for every embedding κ : K → F of a number field.
- (b) Let H be a geometric price over A with the product formula at an embedding ι : K → A of a number field. Every surjection ρ of O_K onto a field k admits a geometric price J over k with J(ρ(T); x) ≤ H(ι(T); x) for every tensor T over O_K and every placement x.

Locator: OAI26lib, ExtendedRiemannHypothesis/Price/Descent.lean (ProductFormulaAt.from_subfield) and Residue.lean (ProductFormulaAt.exists_reduction). Lean: `ProductFormulaAt.comp` states (a); (b) is not restated there.

*Needs:* 1.3; ArithmeticTensorPrices §§2.1, 2.2, 12.1; SubspaceTheorem §0.1; GlobalNumberFields Layer 0.

Route:

1. (a) Let T be a nonzero integral tensor over K, s a finite set of finite places of K and t > 0. Let s′ be the set of places of F above s. κ(T) is integral and nonzero, and arch_F(κT) = arch_K(T) in the degree normalisation (ArithmeticTensorPrices §2.2).
2. The product formula at ι gives samples (u_w, P_w) at (ι, t, w), w ∈ s′. Since |·|_w and |·|_v both extend the usual absolute value of ℚ_p and w lies over v, u_w(ικ(x)) = |κ(x)|_w^t = |x|_v^t. So each (u_w, P_w) is a sample at (ικ, t, v).
3. Σ_(w|v) n_w = n_v (ArithmeticTensorPrices §2.2, read at an element x of K with |x|_v ≠ 1). For each v ∈ s keep a w above v with the largest P_w(ικT) − H(ικT). Its term n_v·(P_w − H) is at least Σ_(w|v) n_w·(P_w − H).
4. (b) ker ρ is a maximal ideal 𝔭 of O_K. Applying the product formula at any nonzero T, with s = {𝔭} and t = 1, gives a sample (u, P) at (ι, 1, 𝔭). Then u(ι(r)) = |r|_𝔭 ≤ 1 on O_K, and ρ(r) = 0 exactly when |r|_𝔭 < 1. Apply 1.3 with R = O_K, j = ρ and F = P. For every tensor T over O_K, ι(T) is u-integral, so J(ρT; x) ≤ P(ιT; x) ≤ H(ιT; x).

Route detail: in full.

**Checks.**

- *Weights.* For ℚ ⊂ ℚ(i): above 5 there are two places with n_w = 1/2; above 3 one with n_w = 1; above 2 one (ramified) with n_w = 1. In each case Σ_(w|v) n_w = 1 = n_v.
- *A sample is not tied to T.* The definition of a sample does not mention T, so one application of the product formula supplies the sample of (b) for every T.

### 2.4 Limits over directed systems of fields

Prove:

- (a) Let X be a set and W a width function on X. Suppose every number field K ⊆ ℂ containing i carries a local price for its trivial absolute value at W with the product formula at the identity. Then every field A of characteristic 0 that is algebraic over ℚ carries one local price for its trivial absolute value at W with the product formula at every embedding of a number field into A. If the given prices are geometric, so is the limit. The limit is not claimed to keep the obstruction or the height inequality.
- (b) If ℂ carries a geometric price H, every field A of characteristic 0 carries a geometric price H_A with H_A(T) = H(T) for every tensor T over ℚ.

Locator: OAI26lib, ExtendedRiemannHypothesis/Price/Descent.lean (Price.LocalProductFormula.global) and Limit.lean (price_limit, cold_limit), for (a) with geometric prices; Global.lean (Price.localProductFormula, ColdPrice.exists_pf) combines it with 9.2. (b) is proved here. Lean: `exists_isGeometricPrice_forall_productFormulaAt` states (a) for geometric prices; the form for local prices at any width function and (b) are not restated there.

*Needs:* 2.3(a); ArithmeticTensorPrices §§8.3–8.5, 9.1, 9.3(a), 12.1; AsymptoticSpectra §3.1; Mathlib `Ultrafilter`; Tau Ceti `TauCeti.CoordTensor.tensorRank`.

Route:

1. *Directed system.* For (a), fix an embedding σ : A → ℂ, which exists since A is algebraic over ℚ. The number fields F ⊆ A form a directed set, and 𝒰 is an ultrafilter on it containing every tail {F : F ⊇ F₀}. For each F choose a price H_F over F: the given price for σ(F)(i), restricted to tensors over σ(F) and read on F through σ. By 2.3(a) the given price has the product formula at the embedding into σ(F)(i) of every number field contained in F. Restricting its samples, absolute values and local prices from σ(F)(i) to σ(F) gives samples of H_F with the same inequality at each tensor, so H_F has the product formula at the inclusions of the number fields contained in F.
2. *Compactness.* For a tensor T over A with legs in S, eventually F contains its entries and a tensor-rank decomposition over A. Then 0 ≤ H_F(T) ≤ W(S)·log₂ R_S(T) (ArithmeticTensorPrices §9.3(a)), so H(T) = lim_𝒰 H_F(T) exists in ℝ for T ≠ 0. Put H(0) = −∞.
3. *Laws.* Additivity, invariance under scaling, monotonicity under a restriction (eventually defined over F), the direct-sum law (soft_w is continuous) and homogeneity are conditions on finitely many values, so they pass to the ultralimit.
4. *Samples.* Fix ι : K → A, a nonzero integral T, s and t. For each F take samples (u_(F,v), P_(F,v)) of H_F with the inequality at T. For x ∈ A and F ⊇ ι(K)(x), u_(F,v)(x) takes finitely many values: the restriction of u_(F,v) to the number field ι(K)(x) extends |·|_v^t, so it is the t-th power of one of the finitely many places of ι(K)(x) above v. So u_v = lim_𝒰 u_(F,v) is an absolute value on A extending |·|_v^t. P_(F,v)(T′) lies between the entry size and H_F(cT′) − log₂ u(c) for a c ∈ K making T′ integral, so P_v = lim_𝒰 P_(F,v) exists. It is a local price for u_v at W, and P_v ≤ H on u_v-integral tensors. The inequality at T passes to the limit.
5. (b) Choose for every finitely generated subfield F ⊆ A an embedding σ_F : F → ℂ; one exists because F is countable of finite transcendence degree. Take an ultrafilter on these subfields containing every tail, and put H_A(T) = lim H(σ_F(T)). Steps 2 and 3 apply verbatim, and σ_F fixes ℚ.

Route detail: in full; OAI26lib proves (a) in Descent.lean and Limit.lean.

**Checks.**

- *Bound used for compactness.* The label Δ_S(q) on three points of ℝ² has tensor rank q, so 0 ≤ H_F(Δ_S(q)) ≤ V₁(S)·log₂ q, with equality by ArithmeticTensorPrices §9.2(b).
- *Why only algebraic A in (a).* The samples are absolute values extending |·|_v^t; for transcendental x the values u_(F,v)(x) need not lie in a finite set, and step 4 would need a compactness argument on absolute values that is not made here.

### Examples

The scalar 3 at one place; the scalar 30 under the product formula; ℚ(i) over ℚ.

### Dependencies

2.1 uses ArithmeticTensorPrices §§2.1, 2.3, 2.5, 8.1, 9.1, 9.2(a) and 11.1. 2.2 uses SpectralPointsOfPlacedTensors §§6.1–6.4 and ArithmeticTensorPrices §§8.3–8.5, 9.1, 9.2, 11.1, 12.1. 2.3 uses 1.3, ArithmeticTensorPrices §§2.1, 2.2, 12.1, SubspaceTheorem §0.1 and GlobalNumberFields Layer 0. 2.4 uses 2.3, ArithmeticTensorPrices §§8.3–8.5, 9.1, 9.3(a), 12.1, AsymptoticSpectra §3.1, Mathlib's ultrafilters and Tau Ceti's tensor rank.

## Layer 3: Placewise choice and residue recovery

### 3.1 Placewise choice

Prove, in natural units: let H be a geometric price over a number field K with the obstruction at natural rates. Let T be a tensor over K with index set X and legs at the points of a nonempty finite S ⊂ ℝ². Let ζ, h, p be reals and (a_v) reals indexed by the places of K, almost all zero, with 0 < ζ ≤ 1, ζh ≥ 16, ln #X ≤ ζh/8 and Σ_v n_v·a_v ≤ −ζh/2. Suppose every entry of T has absolute value at most e^(10h) at every infinite place and at most 1 at every finite place. Suppose also that at every place v some tensor Y_v of the format of T has H_e(Y_v) ≤ p and |(T − Y_v)_x|_v ≤ e^(a_v) for all x. Then H_e(T) ≤ p + 300·(V₁(S) + 1)/ζ. Locator: OAI26lib, ABC/HeightPrice/Menu.lean (HeightPrice.menu) and ABC/HeightPrice/Spec.lean (Menu). Lean: `IsGeometricPrice.placewise_choice`, with H = H_e/ln 2 in bits and the rates read as β_v = n_v·a_v (Conventions, "Formal statements").

*Needs:* 2.1; ArithmeticTensorPrices §§2.1–2.5, 9.2, 11.1.

Route: suppose H_e(T) is larger than the bound.

1. Glue the Y_v at the places where a_v ≠ 0 and at the infinite places, by scalars from adelic covering (ArithmeticTensorPrices §2.5).
2. Pass to a tensor power, where the saving is a fixed fraction of h, using ln #X ≤ ζh/8 to pay for the sum bound.
3. Contradict the height inequality (2.1), whose rates are the a_v with mean at most −ζh/2 against the archimedean size 10h of T.

The constants 16, 1/8, 10, 1/2 and 300 are the library's and are kept.

Not claimed: the general form for local prices at any width function. The library proves the statement for geometric prices.

Route detail: the outline is written here; the gluing, power and contradiction steps are theorems of Menu.lean, with the constants of its specification Spec.lean.

**Checks.**

- *Smallest admissible scale.* For ζ = 1 and h = 16: ln #X ≤ 2 allows #X ≤ 7, since e² ≈ 7.389. The rates need Σ_v n_v·a_v ≤ −8, and the conclusion is H_e(T) ≤ p + 300·(V₁(S) + 1).
- *One point.* For S a single point, V₁(S) = 0 and H_e(T) = 0 for T ≠ 0. If some Y_v is nonzero, p ≥ H_e(Y_v) = 0 and the conclusion 0 ≤ p + 300/ζ holds. If every Y_v is zero, then |T_x|_v ≤ e^(a_v) at every place. For a nonzero entry the product formula gives 0 = Σ_v n_v·ln|T_x|_v ≤ Σ_v n_v·a_v ≤ −ζh/2, which is impossible; so that case forces T = 0.

### 3.2 One-sided prices and the midpoint rule

Define, in natural units: a one-sided price over a field k is a set of pairs (T, b) of a placed tensor T over k in ℝ² and a real b, read "T is affordable at b", such that:

- affordability at b implies affordability at every b′ ≥ b;
- the zero tensor is affordable at every budget, and the scalar 1 at budget 0;
- if T is affordable at b and U at c, then T ⊗ U is affordable at b + c;
- a k-restriction of a tensor affordable at b is affordable at b;
- a sum of m tensors of one format with legs in S, each affordable at b, is affordable at b + V₁(S)·ln m;
- the wire E_ab(q) is affordable at ‖a − b‖·ln q.

A one-sided price has the midpoint rule for (w, N) when the following holds for every T with at most N entries. If T is affordable at u in a placement x and at u′ in a placement y, and the legs of T in the placement y lie in a set S with V₁(S) ≤ w, then T is affordable at (u + u′ + V₁(S)·ln 2)/2 in the placement (x + y)/2. The placement x is not restricted. Locator: OAI26lib, ABC/Cost/UpperDefs.lean (UpperPrice, HasMid).

*Needs:* 1.1; ArithmeticTensorPrices §§8.5, 9.1, 9.2; SpectralPointsOfPlacedTensors §§1.2, 1.4.

API, proved here:

- For a geometric price H over k, the set {(T, b) : H_e(T) ≤ b} is a one-sided price: these are the laws of ArithmeticTensorPrices §§9.1–9.2 in nats. By 1.1 at t = 1/2 it has the midpoint rule for every (w, N), even without the term V₁(S)·ln 2.

Route detail: the definitions are those of UpperDefs.lean; the API is written here in full.

**Checks.**

- *Wire budget.* E_ab(q) with ‖a − b‖ = 3 and q = 4 is affordable at 3·ln 4 ≈ 4.159 nats, which is 6 bits.
- *Degenerate.* The set of pairs with T = 0 or b ≥ 0 is a one-sided price, and so is the set of all pairs, since each axiom only asserts affordability. So the axioms bound no budget from below; (recover) of 3.3 does.
- *Non-example.* The set of pairs with T = 0 or b ≥ 1 is not one: the scalar 1 is not affordable at 0.

### 3.3 Residue recovery

Define: a geometric price H over a number field K has residue recovery when the following holds. Take a tensor T over O_K placed in ℝ² with index set X, a real w and an integer D ≥ 0. Then for every large prime p and every ring homomorphism red : O_K → 𝔽_p, some one-sided price over 𝔽_p satisfies:

- (mid) it has the midpoint rule for (w, p^D);
- (reduce) for every tensor U over O_K, H_e(U) ≤ c implies that red(U) is affordable at c;
- (recover) if red(T) ⊗ E_ab(q) is affordable at c, with a, b and the legs of T in a set S where V₁(S) ≤ w and #X·q² ≤ p^D, then H_e(T) + ‖a − b‖·ln q ≤ c + V₁(S)·ln 2 + 1.

Prove: a geometric price with the product formula at the identity of K has residue recovery. Locator: OAI26lib, ABC/Cost/UpperDefs.lean (Recovery), UpperRecovery.lean (recovery_of_productFormulaAt) and UpperLift.lean. Not stated in the Lean file (Conventions, "Formal statements").

*Needs:* 1.1, 3.2; ArithmeticTensorPrices §§8.3, 9.1, 9.2, 12.1, 12.3.

Route:

1. *Close samples.* Write P_e = (ln 2)·P for a sample P read in nats, and put t = max(wD, 1)·[K:ℚ]. The product formula at the scalar 1, with s = {v}, gives a sample at (id, t, v) at every finite place v. If T = 0, any of them serves in steps 2–4, since (recover) holds because H_e(0) = −∞. Let T ≠ 0. By ArithmeticTensorPrices §12.3 at this exponent and a gap of one nat, applied to the one tensor T, all but finitely many finite places v carry a sample P at (id, t, v) with P_e(T) ≥ H_e(T) − 1. At all but finitely many v some entry of T is also a v-adic unit. The wires need no closeness. P is additive under ⊗ (ArithmeticTensorPrices §8.3) and P_e(E_ab(q)) = ‖a − b‖·ln q (ArithmeticTensorPrices §9.2(b)). So P_e(T ⊗ E_ab(q)) ≥ H_e(T) + ‖a − b‖·ln q − 1 for all a, b and q at once. Only finitely many primes lie below the excluded places.
2. *The one-sided price.* Let v be the place of K at the kernel of red, a prime of O_K above p with residue field 𝔽_p; for large p it is not among the finitely many places excluded in step 1. With the sample P at v of step 1, a tensor over 𝔽_p is affordable at c when some lift to O_K, a tensor U over O_K whose reduction under red is the given tensor, has P_e(U) at most c. (reduce) follows since P ≤ H on integral tensors.
3. *Recover.* Let red(T) ⊗ E_ab(q) be affordable at c through a lift U with P_e(U) ≤ c. The reduction is nonzero by step 1, so U has a v-adic unit entry and P_e(U) ≥ 0 by the entry bound (ArithmeticTensorPrices §9.1). The difference T ⊗ E_ab(q) − U lifts 0. Its #X·q² entries lie in the prime of v and have values at most −(t/e(v))·ln p ≤ −wD·ln p under the sample, where e(v) ≤ [K:ℚ] is the ramification index of v. By the sum bound (ArithmeticTensorPrices §9.2(a)) over its entries, it costs at most −wD·ln p + V₁(S)·ln(#X·q²) ≤ 0, because V₁(S) ≤ w and #X·q² ≤ p^D. So the bound #X·q² ≤ p^D bounds the number of entries of a lift, and a lift of 0 is negligible at this exponent. The sum bound with m = 2 gives P_e(T ⊗ E_ab(q)) ≤ max(0, P_e(U)) + V₁(S)·ln 2 ≤ c + V₁(S)·ln 2, and step 1 gives (recover).
4. *Mid.* The midpoint rule comes from the convexity of the sample in the placement (1.1), with the same comparison of lifts.

Route detail: the definitions are those of UpperDefs.lean; steps 1–4 are theorems of UpperRecovery.lean and UpperLift.lean.

**Checks.**

- *Constants.* For w = 2, a segment S of length 2 and q = 2, (recover) reads H_e(T) + ‖a − b‖·ln 2 ≤ c + 2·ln 2 + 1 ≈ c + 2.386.
- *A trivial wire.* With a = b the wire E_aa(q) is a vector at one site, affordable at 0. Then (recover) with q = 1 bounds the budgets of reductions from below: H_e(T) ≤ c + V₁(S)·ln 2 + 1 whenever red(T) is affordable at c, a and the legs of T lie in a set S with V₁(S) ≤ w, and #X ≤ p^D. For D ≥ 1 the size condition holds for every large p; for D = 0 and #X ≥ 2 it fails for every q, and (recover) says nothing.
- *Wires growing with p.* For K = ℚ, #X = 1, w = 2, D = 2 and p = 101, (recover) concerns every q ≤ 101; as p grows, the wires E_ab(q) grow with it, and no finite list of tensors contains them all. The sample is asked to be close at T only. At t = max(wD, 1) = 4, a lift of 0 of the format of T ⊗ E_ab(100), whose 10⁴ ≤ 101² entries lie in 101ℤ, costs at most −4·ln 101 + 2·ln 10⁴ ≈ −18.461 + 18.421 < 0. At t = 1 the same bound is about +13.806, and a lift of 0 is not negligible.

### Examples

A tensor with one leg of each kind at the corners of a triangle under placewise choice; the one-sided price of a geometric price.

### Dependencies

3.1 uses 2.1 and ArithmeticTensorPrices §§2.1–2.5, 9.2, 11.1. 3.2 uses 1.1, ArithmeticTensorPrices §§8.5, 9.1, 9.2 and SpectralPointsOfPlacedTensors §§1.2, 1.4. 3.3 uses 1.1, 3.2 and ArithmeticTensorPrices §§8.3, 9.1, 9.2, 12.1, 12.3.

## Layer 4: Means of samples

### 4.1 A minimax lemma for means

Prove: let 𝒮 be a set of bounded real functions on a set Ω. Suppose 0 ∈ 𝒮, every f, g ∈ 𝒮 admit some h ∈ 𝒮 with h ≤ f + g, and sup f ≥ 0 for every f ∈ 𝒮. Then some mean M on Ω has M(f) ≥ 0 for every f ∈ 𝒮. A mean is a linear functional M on bounded functions with M(f) ≥ 0 for f ≥ 0 and M(1) = 1. Locator: OAI26lib, Beal/Mean/Solve.lean (solve), proved there by applying Mathlib `riesz_extension` to a cone of bounded functions. The route below uses instead the sublinear form of the extension theorem, Mathlib `exists_extension_of_le_sublinear`.

*Needs:* Mathlib `exists_extension_of_le_sublinear`, `LinearPMap`.

Route:

1. *The cone.* Let C be the convex cone generated by 𝒮 in the space B(Ω) of bounded functions. For nonnegative integers m_k, the sum Σ m_k·f_k dominates some element of 𝒮, by iterating the second hypothesis. So sup(Σ m_k·f_k) ≥ 0. Rational and then real coefficients follow by scaling and by approximation in the sup norm, so sup c ≥ 0 for every c ∈ C.
2. *A sublinear functional.* Put p(f) = inf_(c∈C) sup(f + c). Then p(f) ≤ sup f, p is subadditive and positively homogeneous, and p(0) = 0 by step 1, so p is finite.
3. *Extension.* Extend the zero functional on the zero subspace to a linear M ≤ p (`exists_extension_of_le_sublinear`). Then M ≤ sup gives M(f) ≥ 0 for f ≥ 0 and M(1) = 1. For c ∈ C, M(−c) ≤ p(−c) ≤ sup(−c + c) = 0.

Route detail: in full.

**Checks.**

- Ω = {1, 2} and 𝒮 = {n·(1, −1) : n ≥ 0}: the point mass at 1 is such a mean.
- *Non-example.* If 𝒮 also contains (−1, −1), the third hypothesis fails, and indeed no mean gives it a nonnegative value.
- *0 ∈ 𝒮 forces Ω ≠ ∅.* On the empty set the only bounded function is 0, with sup 0 = −∞ < 0, and no mean exists since 1 = 0 there.

### 4.2 Gauss extension

Prove, in natural units: let A be a field of characteristic 0, and B the field of fractions of the polynomial ring over A in variables X_(s,m), s ∈ ℝ, m ∈ ℕ. There are injections m_J : J → ℕ, one for each finite set J, such that the following holds. Let P be a local price on ℝ² at V₁ over A, for an absolute value v whose logarithms on A^× are dense in ℝ. Then P extends to a local price on ℝ² over B for an absolute value extending v with value e^(−s) at X_(s,m). The extension agrees with P on tensors over A and satisfies the coefficient bound. Its absolute value is bounded uniformly in v: for every function f from A to ℝ there is a function g from B to ℝ such that the extended absolute value is at most g on B whenever v ≤ f on A. The coefficient bound says: for a finite set J and reals w_j (j ∈ J), take a placed tensor with legs in a finite S ⊂ ℝ² whose entries are polynomials over A in the variables X_(w_j, m_J(j)), with at most N monomials in all. Then the coefficient tensor of the monomial Π_j X_(w_j, m_J(j))^(d_j) costs at most Σ_j d_j·w_j + V₁(S)·ln N more than the tensor. Locator: OAI26lib, Beal/Gauss/Lift.lean (Good, Extending) and Extend.lean (exists_extending).

*Needs:* 1.1; ArithmeticTensorPrices §§8.1, 8.3, 8.4, 9.2; Mathlib `Polynomial.gaussNorm`, `Polynomial.gaussNorm_mul`, `Polynomial.gaussNorm_isAbsoluteValue`.

Route:

1. *The absolute value.* For a ring with a nonarchimedean absolute value, the Gauss norm of radius c > 0 on the polynomials in one variable is multiplicative and is again a nonarchimedean absolute value (Mathlib `Polynomial.gaussNorm_mul`, `Polynomial.gaussNorm_isAbsoluteValue`). Adjoining the finitely many variables of a polynomial one at a time, with radius e^(−s) at X_(s,m), gives the Gauss norm with weights e^(−s): the largest value of v(coefficient)·Π e^(−s·d) over the monomials. It is multiplicative and extends to B. If v ≤ f on A, the weighted Gauss norm of a polynomial is at most the largest of f(c)·Π e^(−s·d) over its monomials, and at least v(c₀)·Π e^(−s·d₀) ≥ Π e^(−s·d₀)/f(1/c₀) for any one monomial with nonzero coefficient c₀, since v(c₀)·v(1/c₀) = 1. Quotients of these bounds give the function g of the uniform bound.
2. *Approximation.* Density of the value group lets every variable be approximated by elements of A of nearby absolute value.
3. *Price of a polynomial tensor.* Price a tensor with polynomial entries by the soft maximum of its monomial coefficient tensors, shifted by Σ_j d_j·w_j (the library's lift). Check the laws against those of P, and the coefficient bound from the sum bound over at most N monomials.

Not settled: whether characteristic 0 is needed. The hypothesis on v already forces A to be infinite. The library assumes characteristic 0, and the statement keeps that hypothesis.

Route detail: step 1 is written here from Mathlib; steps 2 and 3 are theorems of Extend.lean.

**Checks.**

- *A monomial.* For T = X_(w,m)^d·U with U over A, the coefficient tensor is U. The bound reads P(U) ≤ P(T) + d·w, an equality, since T is U scaled by an element of absolute value e^(−dw).
- *Two monomials.* For T = U + X_(w,m)·U′ with N = 2, the coefficient U costs at most P(T) + V₁(S)·ln 2.

### 4.3 The mean formula

Prove, in natural units: let A be an algebraically closed field of characteristic 0, algebraic over ℚ, with a geometric price H that has the product formula at every embedding of a number field. Let K be a number field and i : K → A an embedding. Then there are:

- a local price P₀ on ℝ² over B (4.2), for an absolute value trivial on A with value e^(−s) at X_(s,m);
- for every finite place v of K and every t > 0, a compact space Ω_(v,t) of local prices on ℝ² over B, for absolute values that equal the t-th power of the v-adic absolute value on K (through i) and take the same values on the variables, together with a mean M_(v,t) on Ω_(v,t).

These satisfy:

- P₀ and every P ∈ Ω_(v,t) satisfy the coefficient bound of 4.2;
- every P ∈ Ω_(v,t) is at most P₀ on tensors over A with algebraic-integer entries, and P₀ is positively homogeneous on those tensors;
- P ↦ P(T) is continuous on Ω_(v,t);
- the mean formula: let T be a nonzero placed tensor over A with algebraic-integer entries, and c(σ), for σ : K → ℂ, reals with Σ_x abs(τ(T_x)) ≤ e^(c(τ∘i)) for every embedding τ : A → ℂ. Then for every finite set V of finite places of K and every t > 0, Σ_(v∈V) n_v·M_(v,t)[P₀(T) − P(T)] ≤ (t/[K:ℚ])·Σ_σ c(σ).

Locator: OAI26lib, Beal/Gauss/Core.lean (Core), ConstantTensors.lean (exists_core) and MeanFormula.lean (core_of_prices). ACT Theorem A.1 (3) (p. 6) is a manuscript analogue with probability measures; it is not used.

*Needs:* 1.1, 2.3(a), 2.4, 4.1, 4.2; ArithmeticTensorPrices §§2.1, 2.2, 8.3, 8.4, 9.1, 9.2, 12.1.

Route:

1. *P₀.* Fix a finite place v₀ of K. For 0 < t ≤ 1 the samples of H at (i, t, v₀) are local prices for absolute values on A whose logarithms on A^× are dense, since A is algebraically closed; so 4.2 extends them to B. Let Ω be the closure, in the product topology, of the set of these Gauss extensions for all such t. It is compact by the bounds of 2.4 and the uniform bound of 4.2, which for t ≤ 1 keep each coordinate in a bounded interval independent of t. For the absolute value u of a sample and x ∈ A with d·x an algebraic integer for a nonzero integer d, u(x) ≤ |d|_(v₀)^(−t) ≤ |d|_(v₀)^(−1). So the uniform bound of 4.2, applied to f(x) = |d_x|_(v₀)^(−1) with d_x a nonzero integer making d_x·x an algebraic integer, bounds the extended absolute values on B independently of t, and with them, through the entry bound and the sum bound (ArithmeticTensorPrices §§9.1, 9.2(a)), the value at every nonzero tensor over B. Each point of Ω is a local price on ℝ² over B, for an absolute value with value e^(−s) at X_(s,m), that satisfies the coefficient bound and is at most H on tensors over A with algebraic-integer entries (the samples are at most H on u-integral tensors, and algebraic integers are u-integral): these are closed conditions, and the absolute values converge as in step 4 of 2.4. For a nonzero tensor T over A with algebraic-integer entries, the loss P ↦ H(T) − P(T) is nonnegative and continuous on Ω, and additive under ⊗. Its zero set Z(T) is closed, and Z(T ⊗ T′) ⊆ Z(T) ∩ Z(T′), so these sets are directed. Each is nonempty. Let t ≤ 1, and let K′ ⊆ A be a number field containing i(K) and the entries of T. The product formula at the inclusion of K′, with s = {w} for a place w of K′ above v₀, gives a sample at (K′ ⊆ A, t, w), which is a sample at (i, t, v₀) as in step 2 of 2.3; at its Gauss extension, n_w times the loss is at most t·arch_(K′)(T). The product formula at i itself speaks only of tensors over K, which is why 4.3 assumes it at every embedding of a number field. So the minimum of the loss, attained on the compact space Ω, is at most t·arch_(K′)(T)/n_w for every t ≤ 1, hence at most 0. By compactness some P₀ ∈ Ω lies in every Z(T), so P₀ = H on tensors over A with algebraic-integer entries. At one site this gives P₀ the absolute value 1 at every nonzero algebraic integer, and every nonzero element of A is an algebraic integer divided by a nonzero integer; so the absolute value of P₀ is trivial on A. Its values at the variables are those of every point of Ω.
2. Ω_(v,t) is the closure of the Gauss extensions of the samples of H at (i, t, v), in the product topology; it is compact by the bounds of 2.4 and the uniform bound of 4.2, as in step 1.
3. For each nonzero T with algebraic-integer entries and every finite V, the product formula at the inclusion of a number field K′ ⊆ A containing i(K) and the entries of T, as in step 1, with s the set of places of K′ above V, gives samples at (i, t, v) for v ∈ V with the averaged inequality, keeping above each v one place of K′ as in step 3 of 2.3. The functions P ↦ P₀(T) − P(T) − (correction) satisfy the hypotheses of 4.1 on Ω_(v,t), with the closure under sums coming from the products of tensors. So one mean M_(v,t) works for all T at once.
4. Embeddings of K into ℂ are averaged through the embeddings τ of A, which gives the factor 1/[K:ℚ].

Route detail: steps 1 and 3 are written here, step 3 against 4.1; steps 2 and 4 are theorems of MeanFormula.lean, which ConstantTensors.lean combines into the statement of Core.lean.

**Checks.**

- *One point.* For T with all legs at one point and entries in K, P₀(T) = 0 and P(T) = t·ln max_x|T_x|_v. The mean formula then says Σ_(v∈V) n_v·t·(−ln max_x|T_x|_v) ≤ (t/[K:ℚ])·Σ_σ c(σ), which is the product formula with c(σ) ≥ ln Σ_x|σ(T_x)|.
- *Units.* In bits the formula reads the same with ln replaced by log₂ in P₀, P and c, since both sides scale by log₂ e.
- *Ω in step 1 is a closure.* For A = ℚ̄, K = ℚ and v₀ = 2, the Gauss extension of a sample at (i, t, 2) gives 2 the absolute value 2^(−t) < 1, while P₀, whose absolute value is trivial on A, gives it 1 = lim_(t→0) 2^(−t). So P₀ is a limit of Gauss extensions and none of them: the set of Gauss extensions is not closed, hence, the product topology being Hausdorff, not compact.

### Examples

Point masses on two points; monomial tensors over B.

### Dependencies

4.1 uses Mathlib's extension theorem. 4.2 uses 1.1, ArithmeticTensorPrices §§8.1, 8.3, 8.4, 9.2, and the Gauss norms of Mathlib. 4.3 uses 1.1, 2.3, 2.4, 4.1, 4.2 and ArithmeticTensorPrices §§2.1, 2.2, 8.3, 8.4, 9.1, 9.2, 12.1.

## Layer 5: The two-error comparison on many parties

### 5.1 Transitivity and compatibility of ⪯₂

Prove: let J be a finite set of at least two parties. ⪯₂ (ArithmeticTensorPrices §4.1) is transitive. If X ⪯₂ Y and X′ ⪯₂ Y′, then X ⊗ X′ ⪯₂ Y ⊗ Y′ and X ⊕ X′ ⪯₂ Y ⊕ Y′. Locator: ATG Lemma 5.2 (p. 12), an unrefereed manuscript, states that ⪯₂ (there ⪯_M) is a semiring preorder, which contains these three statements; the route is written here in full and does not rest on it. OAI26lib, Transcendence/Tensor/Tropical/Trajectory.lean (Tx.trans) and Simulation.lean prove the analogue for its simulations.

*Needs:* ArithmeticTensorPrices §§3.1, 4.1, 4.2, 5.3(c); SpectralPointsOfPlacedTensors §1.4.

Route:

1. *Transitivity.* Let X ⪯₂ Y and Y ⪯₂ Z, and fix ε > 0 and c ≥ 1. From X ⪯₂ Y with ε/2 and c + 1 obtain C, so X^⊗n = Σ_(i≤2^(εn/2)) A_i·Y^⊗n + 2^((c+1)n)G + E. Here the A_i are Kronecker products of dyadic matrices of height Cn. Then choose the integer c′ = ⌈c + 2 + |J|C + log₂ d_Y⌉, with d_Y the number of entries of Y, and from Y ⪯₂ Z with ε/2 and c′ obtain C′. Since ⪯₂ at some ε implies it at every larger ε, assume ε ≤ 2.
2. Substitute: A_i·Y^⊗n = Σ_j A_i B_j·Z^⊗n + A_i(2^(c′n)G′ + E′). The products A_i B_j have dyadic height at most (C + C′)n + n·log₂ d_Y. A_i·2^(c′n)G′ lies in 2^((c′ − |J|C)n)·ℤ[i], since the denominators of A_i are at most 2^(|J|Cn). And Σ_i A_i E′ is at most 2^(εn/2)·d_Y^n·2^(|J|Cn)·2^(−c′n) ≤ 2^(−(c+1)n). Add the two closenesses (ArithmeticTensorPrices §3.1).
3. *Products.* Multiply the two approximations. The cross terms with an error factor are handled as in step 2. The Gaussian-integer parts are bounded by 2^(O(n)), because they are differences of bounded tensors divided by 2^(cn). So choosing the second precision after the first height absorbs them.
4. *Sums.* Up to reordering factors, (X ⊕ X′)^⊗n is the direct sum, over the 2ⁿ words in two letters, of X^⊗k ⊗ X′^⊗(n−k), where k counts the letters X; likewise for Y ⊕ Y′ with the same words. Restrictions by block-diagonal matrices act on each block separately, so it suffices to approximate every block with at most 2^(εn) terms and heights and errors uniform in the word. Let d_X, d_X′ count entries and fix θ > 0 with θ·log₂(d_X·d_X′) ≤ ε/4. For θn ≤ k ≤ (1 − θ)n, apply the two hypotheses at entropy ε/4 and precision ⌈c/θ⌉ + 1, and multiply as in step 3. If Y = 0, then X = 0: by ArithmeticTensorPrices §4.2, X ⪯₂ 0 bounds the flattening rank of X across a nonempty proper subset of J by that of 0, which is 0. Then every block with k ≥ 1 is 0 on both sides, and the block with k = 0 is X′^⊗n against Y′^⊗n, given by X′ ⪯₂ Y′. Symmetrically if Y′ = 0, so let Y ≠ 0 and Y′ ≠ 0. For k < θn, write X^⊗k as the sum of its at most d_X^(θn) ≤ 2^(εn/4) nonzero entries z times basis tensors. Fix a nonzero entry y = 2^a·m of Y with m odd, an integer b with 2^b·X integral, N = cn + kb and an integer u with u·m^k ≡ 1 modulo 2^N. Then z times a basis tensor is, up to an element of 2^(cn)·ℤ, the restriction of Y^⊗k to the index of y^k, moved to the place of z and scaled by z·u·2^(−ak); these matrices have height O(n) (as in ArithmeticTensorPrices §5.3(c)). Multiply by the approximation of X′^⊗(n−k) as in step 3. The words with k > (1 − θ)n are symmetric.

Route detail: in full.

**Checks.**

- *The order of choices matters.* c′ depends on C, which depends on c. With c′ fixed in advance the term Σ_i A_i E′ can exceed 2^(−cn) once C > c′.
- *Restriction is a special case.* If X ≤ Y by dyadic matrices, then X ⪯₂ Y (ArithmeticTensorPrices §4.1), and transitivity with Y ⪯₂ Z composes the matrices.

### 5.2 Modular functionals and duality

Define: a modular functional on J is a real function φ on nonzero tensors on J with entries in {0, 1}, taken up to relabelling of indices, with φ(X ⊗ Y) = φ(X) + φ(Y), and φ(X) ≤ φ(Y) whenever X ⪯₂ Y. Its wire pseudometric is d_φ(a, b) = φ(E_ab(2)) for a ≠ b, with d_φ(a, a) = 0.

Define also the trajectories used in the route below, in 5.4 and in 8.2. Fix a nonempty finite set S of sites and a mode, modular or strict. A trajectory x assigns to every n a nonempty set x(n) of placed tensors over ℂ with legs in S, up to relabelling of indices, with entries 0 and 1 in the modular mode, such that for some k and all large n every tensor of x(n) has at most 2^(kn) entries, all of absolute value at most 2^(kn) and one of absolute value at least 2^(−kn). Products and unions are taken termwise: (x·y)(n) = {T ⊗ U : T ∈ x(n), U ∈ y(n)} and (x ∨ y)(n) = x(n) ∪ y(n). The unit trajectory is n ↦ {⟨1⟩}, and the ray of a tensor T (with entries 0 and 1 in the modular mode) is n ↦ {T^⊗n}. A basket is a finite family of nonzero placed tensors T_i over ℂ with legs in S, its letters (with entries 0 and 1 in the modular mode), with positive weights ω_i; its trajectory, also called the basket, assigns to n the products Π_i T_i^⊗(p_i) over the exponents p_i ≥ 0 with Σ_i ω_i·p_i ≤ n. The transaction preorder sets x ≤ y when for all integers P, d ≥ 1 there is an integer k such that, for all large n, every tensor of x(n) is, entry by entry, (Pn)-close to a sum of at most 2^⌊n/d⌋ restrictions of tensors of y(n) by matrices with entries of absolute value at most 2^(kn). Here (Pn)-close means equal in the strict mode, and within 2^(−Pn) of an element of 2^(Pn)·ℤ[i] in the modular mode.

Define also, for the separation and extension steps of the route below, of 5.4, 8.2 and 8.4: let A be a commutative monoid with a join ∨ (associative, commutative and idempotent) over which the product distributes, (x ∨ y)·z = x·z ∨ y·z. A compatible preorder on A is a preorder ≼ with x ≼ x ∨ y, x·z ≼ y·z whenever x ≼ y, x ∨ y ≼ z whenever x ≼ z and y ≼ z, and 1 ≼ x, for all x, y, z. A power unit is an element u such that every x has x ≼ u^n for some n ≥ 0. For a relation ≼′ on a commutative monoid B with a join, a tropical price is a real function v with v(b) ≤ v(c) whenever b ≼′ c, v(b·c) = v(b) + v(c) and v(b ∨ c) = max(v(b), v(c)). The trajectories of one mode on S, with the termwise products and unions, are such a monoid, the transaction preorder is a compatible preorder on it (route, step 3), and its tropical prices are the trajectory functionals of 5.4.

Prove: d_φ is a pseudometric. For nonzero tensors X, Y on J with entries 0 and 1, X ⪯₂ Y if and only if φ(X) ≤ φ(Y) for every modular functional φ on J. Locator: OAI26lib, Transcendence/Tensor/Tropical/Separation.lean (IsPrice, CancelOrder, BadDirected) and Trajectory.lean (Tx, Stable.compare, stable_ray). FritzVS2 Theorem 2.4 (p. 10) is a published duality of the same shape, for preordered semirings tested against homomorphisms to ℝ₊ and to the tropical reals; it is a lead for step 3. Lean: `dyadicLE_iff_forall_isModularFunctional` states the duality, with ⪯₂ as `DyadicLE`, tensors with entries 0 and 1 as `IsZeroOne` and modular functionals as `IsModularFunctional`; there a modular functional is a real function on all rational tensors on J whose restriction to nonzero tensors with entries 0 and 1 has the two laws, and invariance under relabelling of indices follows from monotonicity, since a relabelling and its inverse are restrictions by permutation matrices.

Prove also, for a compatible preorder ≼ with a power unit u on a monoid A as above:

- (i) *Separation.* If x·c ≼ y·c holds for no c ∈ A, some tropical price v for ≼ has v(u) = 1 and v(y) ≤ v(x). If v(x) ≤ v(y) for every tropical price v for ≼, then for every m ≥ 1 some j ≥ 1 has x^(mj) ≼ y^(mj)·u^j.
- (ii) *Extension principle.* Let some elements x of A be assigned a real p, and some be bounded by a real q, such that 1 is assigned 0; an assigned value is also a bound; values assigned to x and y add to a value assigned to x·y, and bounds of x and y add to a bound of x·y; the larger of bounds of x and y bounds x ∨ y; u has a bound; and p ≤ q whenever x is assigned p, y is bounded by q and x ≼ y. Then some tropical price v for ≼ has v(x) = p whenever x is assigned p, and v(y) ≤ q whenever y is bounded by q.
- (iii) *Extension along a map.* Let B be a commutative monoid with a join, ≼′ a relation on B and v a tropical price for ≼′. Let f : B → A preserve products, 1 and joins and reflect the relations (f(b) ≼ f(c) implies b ≼′ c), and let f(b₀) be a power unit for ≼ for some b₀ ∈ B. Then some tropical price w for ≼ has w(f(b)) = v(b) for every b ∈ B.
- (iv) *Bounded extension along a map.* Let B, ≼′ and v be as in (iii), and f : B → A preserve products and 1. Let r : A → ℝ have r(x·y) = r(x) + r(y) and r(f(b)) = v(b). Let a relation "x moves to b" between A and B satisfy: x ∨ y moves to b ∨ c whenever x moves to b and y moves to c; b ≼′ c whenever f(b) ≼ x and x moves to c; and every x moves to some b with v(b) ≤ r(x). Then some tropical price w for ≼ has w(f(b)) = v(b) for every b ∈ B and w ≤ r on A.

Locator: OAI26lib, Transcendence/Tensor/Tropical/Separation.lean (Compatible.weak_separate, Compatible.iterates, Compatible.extend, Compatible.extend_image, Compatible.extend_move).

*Needs:* 5.1; ArithmeticTensorPrices §§3.1, 4.1, 4.2; SpectralPointsOfPlacedTensors §§1.2, 1.4, 4.1.

Route:

1. *Pseudometric.* φ(⟨1⟩) = 0 by additivity. E_ac(2) ≤ E_ab(2) ⊗ E_bc(2) by a covector with entries 0 and 1, and restriction by such matrices implies ⪯₂ (ArithmeticTensorPrices §4.1). So d_φ satisfies the triangle inequality.
2. *Only if.* This is the definition.
3. *If.* Take J as the set of sites and the modular mode. The transaction preorder is a compatible preorder: it is a preorder compatible with products and unions (5.1), contains termwise inclusion, puts x ∨ y below z when x and y lie below z, and puts the unit trajectory below every trajectory, because a restriction by matrices with entries at most 2^(kn) scales an entry of absolute value at least 2^(−kn) to 1. The ray u of the star at a site a, the product of the wires E_ab(2) over b ∈ J, is a power unit: every trajectory lies below one of its powers. Suppose φ(X) ≤ φ(Y) for every modular functional φ on J. For every trajectory functional v, T ↦ v(ray of T) is a modular functional by step 4, so v(ray X) ≤ v(ray Y), and by (i), for every m ≥ 1, some j ≥ 1 has (ray X)^(mj) ≤ (ray Y)^(mj)·u^j. Rays are stable under sampling: for k ≥ 1 the ray of T and the trajectory n ↦ {T^⊗(k⌊n/k⌋)} lie below each other, since they differ by fewer than k factors T, and a fixed nonzero tensor and ⟨1⟩, as constant trajectories, lie below each other. Reading the comparison of (i) at ⌊n/(mj)⌋ in place of n therefore gives ray X ≤ (ray Y)·z_m, where z_m(n) holds the one tensor σ^⊗(j⌊n/(mj)⌋), σ the star; it has entries 0 and 1, and at most 2^(cn/m) of them, for a constant c depending on J. A trajectory x lies below y as soon as, for every d ≥ 1, x lies below y·z for a trajectory z whose tensors have, for large n, entries 0 and 1 and at most 2^(n/d) entries: such a tensor is a sum of at most 2^(n/d) basis tensors, each a restriction of ⟨1⟩, so the factor costs at most 2^(n/d) more terms. Taking m > c·d for each d gives ray X ≤ ray Y, and X ⪯₂ Y by step 4 (library: Stable.compare, stable_ray, Tx.drop).
4. *Translation.* On such trajectories the library's simulations in modular mode are ⪯₂: they use complex kernels bounded by 2^(kn) and P-closeness with Gaussian-integer multiples. Kernels are rounded to dyadic ones of height (3 + 3|J|)·k (library: Realizes.round_factors). For real X the real part of a complex approximation is a sum of 2^(|J|−1) restrictions by real matrices with the same heights. The real part of a Gaussian-integer multiple of 2^P is an integer multiple. Conversely X ⪯₂ Y gives ray X ≤ ray Y, since dyadic matrices of height Cn have entries of absolute value at most 2^(Cn).
5. (i) *Separation.* Put x ≼_c y when x·c ≼ y·c for some c; by distributivity this is a compatible preorder containing ≼ that allows cancellation. Suppose x ≼_c y fails. Among the compatible preorders containing ≼_c that allow cancellation and do not relate x to y, a maximal one exists by Zorn's lemma, since the union of a chain of them is one of them; it is total, because if neither a nor b lay below the other, the compatible preorder generated by imposing a ≼ b, and the one generated by imposing b ≼ a, would both relate x to y, and a comparison that follows from either imposition already holds in a preorder that allows cancellation. In it u ≤ 1 fails, as otherwise x lies below a power of u, hence below 1 and below y. The slope v(z) = sup{m/n : u^m lies below z^n} is then a tropical price with v(u) = 1, and y lies below x, so v(y) ≤ v(x). For the second part, if x^(2m)·c ≼ y^(2m)·u·c failed for every c, the first part would give v with 2m·v(y) + 1 ≤ 2m·v(x), against the hypothesis. So it holds for some c, and with c ≼ u^k, iterating gives x^(2mi) ≼ y^(2mi)·u^(i+k) for every i; take i = k + 1 and j = 2(k + 1).
6. (ii)–(iv) *Extension.* For (ii), if no assigned value is positive, v = 0 works, since every bound q of some y satisfies 0 ≤ q by consistency with 1 ≼ y. Otherwise extend ≼ as in step 5 to a total compatible preorder allowing cancellation, avoiding every comparison x ≼ y with x assigned p, y bounded by q and q < p: these forbidden comparisons are directed (x·a against y·a ∨ x·b combines two of them), and none holds catalytically, by comparing powers and amortising the bound of u. An assigned element w of positive value d is then a power unit, and the slope normalised by v(w) = d satisfies the assignments and the bounds, by consistency on powers. (iii) is (ii) with x assigned p, and bounded by p, when x = f(b) with v(b) = p; consistency is the reflection of the relations, and f(b₀) is bounded by v(b₀). (iv) is (ii) with the same assignments and with x₁ ∨ … ∨ x_k bounded by max_i r(x_i); if f(b) ≼ y and y is so bounded by q, the moves of the x_i combine to a move of y to some c with v(c) ≤ q, so b ≼′ c and v(b) ≤ q; and u is bounded by r(u).

Not claimed: the same duality against the modular prices of ArithmeticTensorPrices §4.2. Those are prices over ℚ on all rational tensors, and the separating functional of step 3 is defined only on 0/1 tensors. Whether every modular functional extends to a modular price is open. Every modular price restricts to a modular functional, so "only if" holds for them.

Route detail: steps 1–6 are written here; the maximal extension of step 5 is Compatible.exists_total and TotalOrder.normalize, and step 6 is Compatible.extend with its special cases, in Separation.lean; the sampling of step 3 is Stable.compare with stable_ray and Tx.drop in Trajectory.lean, and the rounding of step 4 is Realizes.round_factors in Simulation.lean.

**Checks.**

- *A modular functional.* For a nonempty proper A ⊂ J, log₂ of the flattening rank across A, restricted to 0/1 tensors, is a modular functional (ArithmeticTensorPrices §4.2). It separates I₂ from ⟨1⟩ on two parties: 1 > 0, so I₂ ⋠₂ ⟨1⟩.
- *Wire pseudometric of a cut.* For that functional on J = {1, 2, 3, 4} and A = {1, 2}, d_φ(1, 3) = 1 and d_φ(1, 2) = 0.
- *A one-dimensional instance of (i).* On ℕ with addition as product, max as join and the usual order, u = 1 is a power unit, and the tropical prices are the maps x ↦ λx with λ ≥ 0: additivity gives linearity, monotonicity λ ≥ 0, and these maps preserve max. For x = 3 and y = 2 no c has 3 + c ≤ 2 + c, and λ = 1 gives v(u) = 1 and v(2) ≤ v(3), the direction (i) asserts; no tropical price has v(3) < v(2). For x = 2 and y = 3 every λ ≥ 0 gives 2λ ≤ 3λ, and indeed 2mj ≤ 3mj + j for all m, j ≥ 1.

### 5.3 The crossing rule on four parties

Prove: take parties 1–4 and X_w, Y₁, Y₂ as in SpectralPointsOfPlacedTensors §9.1.

- (a) If every modular functional on four parties has a wire pseudometric satisfying the four-point condition, the two-error crossing rule (ArithmeticTensorPrices §5.1) holds.
- (b) If every spectral point on four parties over ℚ has a wire pseudometric satisfying the four-point condition, the two-error crossing rule holds.

Locator: (a) OAI26lib, Transcendence/Tensor/Tropical/Crossing.lean (assemblyStepBlock, whose first step is the form for trajectory functionals, the last implication of 5.4(e), of which (a) is a consequence by 5.4(a)); (b) elementary, proved here.

*Needs:* 5.1, 5.2; SpectralPointsOfPlacedTensors §§2.2, 4.3, 9.1, 9.2; ArithmeticTensorPrices §§4.1, 4.2, 5.1–5.3; AsymptoticSpectra §§1.2, 3.1.

Route:

1. (b) Given D, fix k with log₂(2(k + 1))/k < 1/(2D), and let Z_k be the direct sum over u + v = k of Y₁^⊗u ⊗ Y₂^⊗v. Under the hypothesis, every spectral point over ℚ gives F(X_k) ≤ F(Z_k) < F(Z_k ⊕ Z_k), as in step 2 of SpectralPointsOfPlacedTensors §9.2. So SpectralPointsOfPlacedTensors §2.2 gives K₀ with X_k^⊗m ≤ K₀·(Z_k ⊕ Z_k)^⊗m over ℚ for every m ≥ 1.
2. Fix m with log₂ K₀/(km) < 1/(2D), and fix the rational matrices of that one restriction; their numerators and denominators are at most 2^(h₀). Its r-th tensor power writes X_(kmr) as an exact rational sum of K₀^r·(2(k + 1))^(mr) ≤ 2^(kmr/D) square terms of load kmr. Their tables are integral after clearing denominators and bounded by 2^(r·h₀), which is linear in w = kmr. For w = kmr + s with s < km, multiply by the exact resolution of X_s. This is the hypothesis of ArithmeticTensorPrices §5.3(c), which gives the rule.
3. (a) Given A and D, fix k and ε > 0 with (k + 1)·2^ε ≤ 2^(k/(2D)), and Z_k as in step 1. For a modular functional φ on four parties with tree-like wire pseudometric d, φ(X_k) = k·(d(1, 3) + d(2, 4)) ≤ max(φ(Y₁^⊗k), φ(Y₂^⊗k)) ≤ φ(Z_k), since each Y_i^⊗k is a restriction of Z_k. So X_k ⪯₂ Z_k by 5.2. Unfold ⪯₂ at ε and c = max(2Ak, 1): for all large m, X_km = X_k^⊗m is (cm)-close to a sum of at most 2^(εm) restrictions of Z_k^⊗m by dyadic matrices of height Cm. Z_k^⊗m is a direct sum of (k + 1)^m blocks Y₁^⊗u ⊗ Y₂^⊗v with u + v = km, and the restriction of one block by four matrices is a square term of load km with those matrices as tables. Clearing their denominators into the exponent gives at most 2^(km/(2D)) terms of height ⌈4C/k⌉ at width km. For w = km + s with s < k, multiply by the exact resolution of X_s; this keeps (cm)-closeness, since X_s has entries 0 and 1, and cm ≥ 2Akm ≥ A(km + s) = Aw. This is the rule of ArithmeticTensorPrices §5.1.

Remark (not a target): the converse of (a), that the rule makes every modular functional on four parties tree-like, has a hypothesis that 8.1 refutes.

Route detail: in full.

**Checks.**

- *The Euclidean square is not tree-like.* For the corners of a unit square in cyclic order, d(1, 3) + d(2, 4) = 2√2 ≈ 2.828, against d(1, 2) + d(3, 4) = d(2, 3) + d(1, 4) = 2.
- *Cut pseudometrics are tree-like.* For A = {1, 2} the three sums are 2, 0 and 2, so the largest is attained twice.

### 5.4 Trajectory functionals

Define: a trajectory functional on a nonempty finite set S of sites, in a mode, is a real function v on the trajectories on S in that mode (5.2) with v(x) ≤ v(y) whenever x ≤ y in the transaction preorder, v(x·y) = v(x) + v(y), and v(x ∨ y) = max(v(x), v(y)). Its wire pseudometric is d_v(a, b) = v(ray of E_ab(2)) for a ≠ b, with d_v(a, a) = 0. Trajectory functionals carry the product topology; a map of finite sets of sites transports trajectories and pulls trajectory functionals back. The star at a site a is the product of the wires E_ab(2) over b ∈ S.

Prove: let S be a nonempty finite set of sites.

- (a) If S has at least two sites, then for a trajectory functional v of the modular mode, φ(T) = v(ray of T) is a modular functional on S (5.2) with d_φ = d_v.
- (b) Every trajectory functional v of the modular mode extends to a trajectory functional w of the strict mode with w = v on the trajectories of the modular mode, so d_w = d_v. For a trajectory functional w of the strict mode, F(T) = w(ray of T) on nonzero placed tensors over ℂ with legs in S is monotone under restriction and additive under ⊗, F(E_ab(q)) = d_w(a, b)·log₂ q, and F(Σ_(i∈I) T_i) ≤ max_i F(T_i) + c·log₂ #I for nonzero T_i of one format with nonzero sum, where c = Σ_(b∈S) d_w(a, b) for any fixed a ∈ S.
- (c) For every real R and a ∈ S, the trajectory functionals of a mode whose value at the ray of the star at a is at most R form a compact set. Hence, for every closed condition C on trajectory functionals, the set of wire pseudometrics d_v of the functionals v satisfying C is closed in ℝ^(S×S).
- (d) For a trajectory functional v, sites a, b ∈ S and t ∈ [0, 1], there is a trajectory functional v′ on S ⊔ {∗} that pulls back to v along the inclusion, with d_v′(a, ∗) = t·d_v(a, b) and d_v′(∗, b) = (1 − t)·d_v(a, b).
- (e) *Comparison.* Call a trajectory x stable when, for every k ≥ 1, x and the trajectory n ↦ x^k(⌊n/k⌋), whose tensors are the products of k tensors of x(⌊n/k⌋), lie below each other. Rays are stable. For stable trajectories x and y of one mode, if v(x) ≤ v(y) for every trajectory functional v of that mode, then x ≤ y. In particular, if S has at least two sites, then for nonzero tensors X, Y on S with entries 0 and 1, if v(ray of X) ≤ v(ray of Y) for every trajectory functional v of the modular mode, then X ⪯₂ Y. Hence, with the parties 1–4 of SpectralPointsOfPlacedTensors §9.1 as sites, if every trajectory functional of the modular mode on these four sites has a wire pseudometric satisfying the four-point condition, the two-error crossing rule (ArithmeticTensorPrices §5.1) holds.

Locator: OAI26lib, Transcendence/Tensor/Tropical/Trajectory.lean (Traj, Tx, ray, IsPrice.extend_strict, IsPrice.site_extend, Stable, Stable.compare, stable_ray, Basket, Basket.price_le), Tropical/Laws.lean (distOf, logPrice, closed_distOf, IsPrice.insert, Tx.ordinary_sum, IsPrice.sum_nonzero), Tropical/Separation.lean (IsPrice, Compatible.isCompact_price, Compatible.extend_image, Compatible.extend_move) and Tropical/Crossing.lean (assemblyStepBlock, whose first step is the last implication of (e)).

*Needs:* 5.1, 5.2, 5.3(a); ArithmeticTensorPrices §§3.1, 4.1, 5.1; SpectralPointsOfPlacedTensors §§1.2, 1.4, 9.1.

Route:

1. (a) Rays multiply, ray(T ⊗ U) = ray(T)·ray(U), so φ is additive. By step 4 of 5.2, X ⪯₂ Y gives ray X ≤ ray Y, so φ is monotone for ⪯₂. d_φ = d_v by the definitions.
2. (b) *Extension.* Apply 5.2(iii) to the map that reads a trajectory of the modular mode in the strict mode. It preserves products, the unit trajectory and unions, and it reflects the preorders, since a strict comparison is a modular one. The ray of the star at a site, read in the strict mode, is a power unit there. So v extends.
3. (b) *The laws of F.* A restriction U of T gives ray U ≤ ray T, with one restriction at each n. Rays multiply. E_ab(q)^⊗n lies between E_ab(2)^⊗⌊n·log₂ q⌋ and E_ab(2)^⊗⌈n·log₂ q⌉ by restrictions, which gives the wire values. *Sums.* Let B be the basket of the T_i with weights 1 (5.2), and σ the star at a of #I-valued wires. The power (Σ_i T_i)^⊗n is the sum of the #I^n words T_(i_1) ⊗ ⋯ ⊗ T_(i_n). The words in which each T_i occurs n_i times are Π_i T_i^⊗(n_i) with its factors permuted, and their sum is one restriction of Π_i T_i^⊗(n_i) ⊗ σ^⊗n by matrices with entries 0 and 1: restricted to its diagonal at a, σ^⊗n carries a word to every leg, and at each site the word selects the permutation of the factors. There are at most (n + 1)^#I such counts (n_i), fewer than 2^⌊n/d⌋ for large n, and Π_i T_i^⊗(n_i) lies in B(n); so ray(Σ_i T_i) ≤ B·ray(σ). The mixed words are needed here (Checks). *Baskets.* Let v be a trajectory functional of either mode, a basket have letters T_i and weights ω_i, and L ≥ 0 be real with v(ray T_i) ≤ ω_i·L for every i; then v of the basket is at most L. Indeed, for k, n ≥ 1 a tensor of the k-th power of the basket at n is Π_i T_i^⊗(p_i) with Σ_i ω_i·p_i ≤ kn. For q_i = ⌊p_i/n⌋ + 1 it is a restriction of (Π_i T_i^⊗(q_i))^⊗n, the at most n surplus factors of each letter being restricted to a nonzero entry and rescaled to 1, and Σ_i ω_i·q_i ≤ k + Σ_i ω_i. Finitely many exponents q satisfy this bound, so the k-th power of the basket lies below the join of the rays of the products Π_i T_i^⊗(q_i), and k·v(basket) ≤ max_q Σ_i q_i·ω_i·L ≤ (k + Σ_i ω_i)·L; let k → ∞. For the sum, take weights 1 and L = max_i F(T_i), which is nonnegative (Checks): F(Σ_i T_i) ≤ w(B) + w(ray σ) ≤ max_i F(T_i) + c·log₂ #I, since w(ray σ) = Σ_(b∈S) d_w(a, b)·log₂ #I by the wire values.
4. (c) Every trajectory lies above the unit trajectory and below some power of the ray of the star at a, so 0 ≤ v(x) ≤ n_x·R for an integer n_x depending only on x. The three laws are closed conditions, and Tychonoff's theorem gives compactness. If d_(v_j) → d with C(v_j), the values at the star, Σ_b d_(v_j)(a, b), are bounded, so a subnet of (v_j) converges to some v with C(v) and d_v = d.
5. (d) Apply 5.2(iv) to the transport of trajectories along the inclusion of S in S ⊔ {∗}, with the ray of the star at a site of S ⊔ {∗} as power unit, the bound r(x) = (1 − t)·v(x moved by ∗ ↦ a) + t·v(x moved by ∗ ↦ b), which is additive and equals v on transported trajectories, and the relation "x moves to y" when every tensor of x(n) is carried to a tensor of y(n) by some map S ⊔ {∗} → S fixing S. Moves combine under unions. If the transport of y lies below x and x moves to y′, carrying the comparison by these maps, which fix S, puts y below y′. And x moves to its image under ∗ ↦ a or under ∗ ↦ b, whichever has the smaller value, which is at most r(x). So v extends to v′ ≤ r on S ⊔ {∗}. On the wires this gives d_v′(a, ∗) ≤ t·d_v(a, b) and d_v′(∗, b) ≤ (1 − t)·d_v(a, b). The triangle inequality, from the restriction of E_a∗(2) ⊗ E_∗b(2) to E_ab(2) as in step 1 of 5.2, gives d_v(a, b) ≤ d_v′(a, ∗) + d_v′(∗, b), so both bounds are equalities.
6. (e) Let x and y be stable, and u the ray of the star at a site, a power unit. By 5.2(i), for every m ≥ 1 some j ≥ 1 has x^(mj) ≤ y^(mj)·u^j. Reading this at ⌊n/(mj)⌋ in place of n, which preserves comparisons and products, and using stability on both sides gives x ≤ y·z_m with z_m as in step 3 of 5.2, and the absorption there gives x ≤ y. Rays are stable as shown there, and ray X ≤ ray Y gives X ⪯₂ Y by step 4 of 5.2. For the crossing rule, let v be a trajectory functional of the modular mode whose wire pseudometric is tree-like. By (a), T ↦ v(ray of T) is a modular functional with that wire pseudometric, so the computation of step 3 of 5.3 gives v(ray of X_k) ≤ v(ray of Z_k). Under the hypothesis this holds for every v, so X_k ⪯₂ Z_k, and the rest of step 3 of 5.3 gives the rule.

Route detail: in full, with 5.2(i), (iii) and (iv) and step 3 of 5.3; OAI26lib proves (a)–(e) in Tropical/Trajectory.lean and Tropical/Laws.lean.

**Checks.**

- *Nonnegativity.* The unit trajectory lies below every trajectory (step 3 of 5.2), and v of it is 0 by additivity, so every trajectory functional is nonnegative.
- *Insertion.* For d_v(a, b) = 2 and t = 1/4, (d) gives d_v′(a, ∗) = 1/2 and d_v′(∗, b) = 3/2, and the triangle inequality 2 ≤ 1/2 + 3/2 is an equality.
- *Sum constant.* On S = {a, b, c} with d_w(a, b) = 1, d_w(a, c) = 2 and d_w(b, c) = 2, the constant of (b) is 3 for the base a, 3 for the base b and 4 for the base c; the smallest may be used.
- *Mixed words.* On S = {a, b, c} let T₁ = Σ_(1≤i≤32) e_i ⊗ e_i ⊗ e_0 and T₂ = Σ_(1≤i≤32) e_(32+i) ⊗ e_0 ⊗ e_i at a, b, c, wires a–b and a–c on disjoint indices at a, and σ = E_ab(2) ⊗ E_ac(2). For even n, (T₁ + T₂)^⊗n restricts to the word M = T₁^⊗(n/2) ⊗ T₂^⊗(n/2), with Q = 2^(2.5n) values of the index at b and Q at c. A sum of N restrictions of T₁^⊗n ⊗ σ^⊗n and T₂^⊗n ⊗ σ^⊗n is A + A′, of flattening rank at most N·2^n across {c} for A and across {b} for A′. If M = A + A′ with N·2^n < Q, a nonzero functional on the c-indices of M kills A and carries M to a tensor of rank Q across {b}, and A′ to one of rank at most N·2^n, which is absurd. So M, and with it (T₁ + T₂)^⊗n, needs N ≥ 2^(1.5n) > 2^⌊n/d⌋ such terms, and ray(T₁ + T₂) does not lie below (ray T₁ ∨ ray T₂)·ray(σ). The comparison with B·ray(σ) of step 3 holds, as M lies in B(n).

### Examples

I₂ against ⟨1⟩ on two parties; cut functionals on four parties; the unit square; insertion on a segment.

### Dependencies

5.1 uses ArithmeticTensorPrices §§3.1, 4.1, 4.2, 5.3(c) and SpectralPointsOfPlacedTensors §1.4. 5.2 uses 5.1, ArithmeticTensorPrices §§3.1, 4.1, 4.2 and SpectralPointsOfPlacedTensors §§1.2, 1.4, 4.1. 5.3 uses 5.1, 5.2, SpectralPointsOfPlacedTensors §§2.2, 4.3, 9.1, 9.2, ArithmeticTensorPrices §§4.1, 4.2, 5.1–5.3 and AsymptoticSpectra §§1.2, 3.1. 5.4 uses 5.1, 5.2, 5.3, ArithmeticTensorPrices §§3.1, 4.1, 5.1 and SpectralPointsOfPlacedTensors §§1.2, 1.4, 9.1.

## Layer 6: Wire geometry of prices

### 6.1 Wire laws

Prove: for every price H on a finite set J of at least two parties over any field (SpectralPointsOfPlacedTensors §4.1), the wire pseudometric d = d_H satisfies:

- *Busemann convexity:* if d(a, z) = t·d(a, b), d(z, b) = (1 − t)·d(a, b), and likewise z′ for a′, b′, with t ∈ [0, 1], then d(z, z′) ≤ (1 − t)·d(a, a′) + t·d(b, b′);
- *the crossing inequality:* for reals t, u > 0 and δ with abs(δ) < t² + u², and parties x, y, z, w, p, p′, m, m′, t·d(x, y) + u·d(z, w) is at most the larger of
  - t·(d(x, p) + d(y, p′)) + u·(d(z, p) + d(w, p′)) + √(t² + u² + δ)·d(p, p′), and
  - t·(d(x, m) + d(y, m′)) + u·(d(w, m) + d(z, m′)) + √(t² + u² − δ)·d(m, m′).

Locator: OAI26lib, Transcendence/Tensor/WireGeometry/Crossing.lean (PriceGeometry.assemblyStep, with shifted, unbalanced and crossing) and WireGeometry/Defs.lean (WireLaws), for prices over ℂ. The shifted crossing factorisations come from lean/OAI/LinearAlgebra/SpectralBooks/Theorem.lean (Fermion.asymptoticFactorizations, over every field). OAI26 inequality (3.4) in Corollary 3.4 (p. 15), for Busemann convexity, and Theorem 4.1 (p. 16), applied as in the proof of Lemma 4.2 (pp. 19–20), for the crossing inequality, are the manuscript form; they are not used. Lean: `IsPrice.isBusemannConvex_and_crossingInequality`, with prices `IsPrice`, the two laws `IsBusemannConvex` and `SatisfiesCrossingInequality`, and the wire E_ab(2) as the label of {a, b} at level 2 (`label`).

*Needs:* SpectralPointsOfPlacedTensors §§1.2, 1.4, 4.1–4.4, 5.1.

Route:

1. *Shifted crossing decomposition.* For t, u, δ as above there are sizes x_n → t, y_n → u, r_n → √(t² + u² + δ) and r′_n → √(t² + u² − δ), in bits per n. For all large n there are wires of x_n·n and y_n·n bits and two cut tensors f, g through alphabets of r_n·n and r′_n·n bits, with E_X ⊗ E_Y = f + g∘rev. Here rev swaps the ends of the second wire. The cut tensors have integer entries, so the identity holds over every field.
2. *Charges.* Price each cut summand by sending its two inner indices to p and p′ (or m and m′). Its charge is the first (or second) displayed bound times n. By the sum bound with m = 2 one summand carries the price of E_X ⊗ E_Y up to the sum constant. Divide by n and let n → ∞.
3. *Busemann convexity.* An unbalanced form of the decomposition, for the n-th power of a given wire and a much larger second wire E_Y, has cuts of at most log₂ #Y + (c + ε)·n and log₂ #Y + (ε − c)·n bits, for any real c, any ε > 0 and all large n. Splitting a moving leg along a segment then gives joint convexity of the two-leg landscape, and Busemann convexity of d.

Generality. Over ℂ in the library. The integral identity is field-independent, and steps 2 and 3 use only the laws of a price, so the statement holds over every field.

API, proved here:

- *Wire-law functions.* Let F be a real function on nonzero placed tensors on a finite set J over a field that is monotone under restriction and additive under ⊗, put d(a, b) = F(E_ab(2)), and suppose F(E_ab(q)) = d(a, b)·log₂ q and F(T + U) ≤ max(F(T), F(U)) + c for a constant c ≥ 0 whenever T, U and T + U are nonzero of one format. Then d satisfies the two laws above. Steps 2 and 3 use only these properties, and OAI26lib states the theorem in this form (WireGeometry/LogPrice.lean, PriceGeometry).

Route detail: step 2 and the API are written here in full; step 3 is outlined here and is a theorem of WireGeometry/Crossing.lean (unbalanced, with Landscape.split, Landscape.couple and Landscape.joint); the decomposition of step 1 is a theorem of WireGeometry/Crossing.lean, and its integral identity, the truncated Laurent crossing identity, of SpectralBooks/Theorem.lean.

**Checks.**

- *ℓ¹ fails.* On x = (0, 0), y = (1, 1), z = (1, 0), w = (0, 1) with the ℓ¹ distance, take t = 1, u = 2, δ = 0, p = m = x, p′ = w and m′ = z. The left side is 2 + 2·2 = 6, and both bounds are 1 + 2 + √5 ≈ 5.236 < 6.
- *Euclidean passes there.* With the Euclidean distance the same choice gives a left side √2 + 2√2 ≈ 4.243 and bounds 3 + √5 ≈ 5.236. A sweep over t, u ∈ {1/2, 1, 2}, δ on a grid of 39 values in (−(t² + u²), t² + u²) and all choices of p, p′, m, m′ among the four corners gives least slack 0.293.

### 6.2 The tensor-free metric theorem

Prove: let 𝒞 be a class of pseudometrics on nonempty finite sets with these properties:

- closed in each space of matrices ℝ^(I×I);
- stable under pull-back along maps of finite sets and under multiplication by positive reals;
- allows a point to be inserted at any fraction t ∈ [0, 1] of a segment: for d on I, a, b ∈ I and t, some member on I ⊔ {∗} restricts to d with d(a, ∗) = t·d(a, b) and d(∗, b) = (1 − t)·d(a, b);
- its members satisfy the two laws of 6.1.

Then:

- (a) if some member violates the four-point condition, every finite subset of ℝ² with the Euclidean distance lies in 𝒞;
- (b) *Kirszbraun-type extension:* fix a set A of marks. Let C be a marked condition: a predicate C(i, d) on pairs of a map i : A → I into a nonempty finite set and a real function d on I × I such that (1) for each i the d with C(i, d) form a closed subset of ℝ^(I×I); (2) for every map g : I → I′ of nonempty finite sets, every i : A → I and every d on I′ × I′, C(g∘i, d) implies C(i, d pulled back along g); (3) C(i, d) implies that d is a member of 𝒞; (4) if C(i, d) holds, then for all a, b ∈ I and t ∈ [0, 1] some d′ on I ⊔ {∗} restricts to d, satisfies C with the marking i followed by the inclusion of I, and has d′(a, ∗) = t·d(a, b) and d′(∗, b) = (1 − t)·d(a, b). Let C(i, d) hold, let f : I → J be an injective map of nonempty finite sets, p a map from J to a finite-dimensional real inner product space E and s ≥ 0, with d(x, y) ≤ s·‖p(f(x)) − p(f(y))‖ for all x, y ∈ I. Then some d′ on J pulls back to d along f, satisfies C(f∘i, d′) (so it is a member) and has d′(x, y) ≤ s·‖p(x) − p(y)‖ for all x, y ∈ J.

Locator: OAI26lib, Transcendence/Tensor/WireGeometry/Kirsz.lean (MetricResults.assemblyStep, extend) and WireGeometry/Comparison.lean (Family.cat, Family.plane). Lean: `IsWireMetricClass.dist_mem` states (a), with the hypotheses on 𝒞 as `IsWireMetricClass` (insertion of a point as the passage from I to `Option I`) and the four-point condition as `IsTreeLike`; it gives the pulled-back distance ‖p(x) − p(y)‖ for every map p of a nonempty finite set into the plane, which contains every finite subset.

*Needs:* 6.1; CATZeroSpaces §§1.1, 2.1, 6.2; Mathlib `InnerProductSpace.ofNorm`, `Ultrafilter`; Tau Ceti `TauCeti.IsCATZeroSpace`, `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace`.

Route:

1. *Realisations and sectors.* Say that the plane lies in 𝒞 when every finite family of points of ℝ² with the Euclidean distance is a member. By insertion at every fraction and closedness, a member e on I is the distance of points x_i (i ∈ I) of a geodesic metric space X each of whose finite families of points, with the distance of X, is a member. A sector at o ∈ X is a pair of geodesic segments from o, to x and to z, such that for every s ∈ [0, 1] the two points at fraction s from o are at distance s·d(x, z). By Busemann convexity the triangle that a sector spans is the image of a triangle of ℝ² carrying the distance N(u − u′) of a seminorm N on ℝ², and the finite families of points of (ℝ², N), rescaled, are members. For a normed space, the crossing inequality at the points ±x, ±y, ±p, ±m forces the parallelogram law (library: Local.shifted, with the norm rigidity of Transcendence/Shared/SpectralBooks/Rigidity.lean; the ℓ¹ norm fails the law, first Check of 6.1), so N comes from an inner product (`InnerProductSpace.ofNorm`; CATZeroSpaces §6.2 is the same characterisation for normed CAT(0) spaces). If N is a norm, the plane lies in 𝒞. If the plane does not lie in 𝒞, the quotient of ℝ² by the null vectors of N has dimension at most 1, and then for o, x, z in a sector at o, d(x, z) < d(o, x) + d(o, z) forces d(x, z)² < d(o, x)² + d(o, z)².
2. *Comparison.* Let o lie at fraction t between x and y in a member d, that is d(o, x) = t·d(x, y) and d(o, y) = (1 − t)·d(x, y). Among the members e ≤ d, entry by entry, with e = d on every pair containing o and on the pair {x, y}, the sum of the entries is least at some e, by closedness. In a realisation of e, move every point to the point at fraction s of a geodesic from o to it, for 0 < s ≤ 1. Busemann convexity makes the new distances at most s·e; at {x, y} they are at least s·e(x, y), since o lies between x and y; so divided by s they form a member below e with the same values on those pairs, which by the choice of e is e. Hence the segments from o to any two points form a sector. The sectors at o through x and z and through y and z are Euclidean by step 1, and the triangle inequality d(x, y) ≤ d(x, q) + d(q, y) at the points q of the segment from o to z turns their two laws of cosines into the CN inequality of CATZeroSpaces §1.1, e(o, z)² ≤ (1 − t)·e(x, z)² + t·e(y, z)² − t(1 − t)·e(x, y)², which then holds for d. If the plane does not lie in 𝒞, this inequality and the last statement of step 1 in the two sectors give d(o, x) + d(o, z) ≤ d(x, z) or d(o, y) + d(o, z) ≤ d(y, z): otherwise both angles at o are acute, and the CN inequality would read d(o, z)² < d(o, z)².
3. *(a)* Let d violate the four-point condition at x, y, z, w: d(x, y) + d(z, w) > max(d(x, z) + d(y, w), d(x, w) + d(y, z)), which forces d(x, y) > 0. Insert o between x and y with d(x, o) = (d(x, y) + d(x, z) − d(y, z))/2, which lies in [0, d(x, y)]. If the plane did not lie in 𝒞, the last statement of step 2 would give d(o, z) ≤ (d(x, z) + d(y, z) − d(x, y))/2 in either case, and d(o, w) ≤ d(x, w) − d(x, o) or d(o, w) ≤ d(y, w) − d(o, y). With d(z, w) ≤ d(z, o) + d(o, w) these give d(x, y) + d(z, w) ≤ d(x, w) + d(y, z), respectively ≤ d(x, z) + d(y, w), against the violation. So the plane lies in 𝒞, which is (a).
4. *(b)* Replacing p by s·p makes s = 1. Add the points of J outside f(I) one at a time; so let J = f(I) ⊔ {j}, with I identified with f(I). A candidate is a pair (x, e) of a point x ∈ E and a function e on (I ⊔ {∗}) × (I ⊔ {∗}) that restricts to d, satisfies C with the marking i followed by the inclusion, and has e(∗, a) ≤ ‖x − p(a)‖ for every a ∈ I. For a₀ ∈ I, the point p(a₀) with the pull-back of d along the map that sends ∗ to a₀ is a candidate, by (2). The candidates with ‖x − p(j)‖ ≤ ‖p(a₀) − p(j)‖ form a compact set, by (1), and by (3), since e ≥ 0 and e(∗, a) is bounded by ‖x − p(a)‖; choose one, (x, e), with ‖x − p(j)‖ least. Call a ∈ I binding when e(∗, a) = ‖x − p(a)‖. For a binding a and λ ∈ [0, 1], insert a point at fraction λ between ∗ and a by (4) and forget ∗ by (2). The CN inequality of step 2, the bound d ≤ ‖p(·) − p(·)‖ on I and the identity ‖(1 − λ)x + λy − z‖² = (1 − λ)‖x − z‖² + λ‖y − z‖² − λ(1 − λ)‖x − y‖² make this a candidate at (1 − λ)x + λ·p(a). So no point of the segment from x to p(a) is nearer to p(j) than x, that is ⟨p(a) − x, p(j) − x⟩ ≤ 0, and moving x towards p(j) does not bring it nearer to p(a). At the points of I that are not binding the inequalities are strict and survive a short move. So, unless x = p(j), a short step from x towards p(j), with the same e, gives a candidate nearer to p(j). Hence x = p(j), and e extends d to I ⊔ {j} with C and the domination.

Generality. The library states (b) with E = ℝ² in its interface, and proves the extension step for every finite-dimensional real inner product space; (b) is stated so.

Route detail: the outline is written here; steps 1–3 are theorems of WireGeometry/Comparison.lean (Family.cat, Family.plane) and step 4 of WireGeometry/Kirsz.lean (insert, extend).

**Checks.**

- *Cut pseudometrics.* The class of cut pseudometrics of a fixed finite set and their pull-backs and positive multiples is closed and tree-like, so (a) has nothing to say about it. It is not stable under insertion, since a point at the middle of a cut segment has no cut position.
- *Kirszbraun in ℝ¹.* d on {a, b} with d(a, b) = 1, dominated by s = 1 times the distance of p(a) = 0 and p(b) = 2. A third point at p(c) = 1 receives d(a, c), d(c, b) ≤ 1 with d(a, c) + d(c, b) ≥ 1, for instance 1/2 and 1/2 by insertion at t = 1/2.

### Examples

The unit square under ℓ¹ and Euclidean distances; insertion at the midpoint of a segment.

### Dependencies

6.1 uses SpectralPointsOfPlacedTensors §§1.2, 1.4, 4.1–4.4 and 5.1. 6.2 uses 6.1, CATZeroSpaces §§1.1, 2.1, 6.2, Mathlib's Jordan–von Neumann theorem and ultrafilters, and Tau Ceti's CAT(0) spaces.

## Layer 7: Grids of triangle labels and the robust two-error bound

### 7.1 Hypergraph tensors and grid routing

Define: a hypergraph tensor in ℝ² is a placed tensor over ℂ that is, up to reindexing, a finite tensor product (possibly empty) of wires E_ab(q) and triangle labels. A triangle label is one q-valued index shared by three points a, b, c of ℝ², which may coincide. The entries of a hypergraph tensor are 0 and 1. Its nominal price is the sum of ‖a − b‖·log₂ q over its wires and of V₁({a, b, c})·log₂ q, half the perimeter, over its triangle labels.

Prove: for every hypergraph tensor Y with index set I and nominal price w, and every ε > 0, there is a wire system 𝒱 in ℝ² with the following property. For all large R there are:

- finite sets U, H with H ≠ ∅ and #U = R·#H;
- maps φ_u (u ∈ U) of ℝ² with ‖φ_u(x) − φ_u(y)‖ = ‖x − y‖/R;
- a relation between I^U and the index set of V^⊗H, where V is the tensor of 𝒱.

These satisfy:

- *price:* the relation's 0/1 tensor has upper price at most (cost(𝒱) − w + ε)·#H, with the legs of the u-th input factor placed by φ_u and those of V^⊗H at the endpoints of the copies of 𝒱;
- *support:* an output index lies in the support of V^⊗H exactly when it is related to an input in the support of Y^⊗U;
- *separation:* no output is related to two distinct inputs that, at every u, either agree or both lie in the support of Y.

Locator: OAI26lib, Transcendence/Tensor/Robust/AmplifierSpec.lean (HasAmplifiers, Amplifier, IsRoute), Robust/Grid.lean (integrate, rigid, cover), Robust/Labels.lean and Robust/Final.lean.

*Needs:* SpectralPointsOfPlacedTensors §§1.2, 1.4, 6.1–6.5; ArithmeticTensorPrices §3.1.

Route:

1. *One label.* Give the triangular lattice integer coordinates (a, b) in which its sides run in the directions (1, 0), (0, 1) and (1, 1), called horizontal, vertical and diagonal. Take the R² upward triangles {(a, b), (a + 1, b), (a + 1, b + 1)} with 0 ≤ a, b < R, one in each unit cell of an R-by-R parallelogram (scaled by 1/R in the plane), and the R² + 2R downward triangles {(a, b), (a, b + 1), (a + 1, b + 1)} that share a side with one of them. The sides of the upward triangles lie on 4R − 1 lattice lines: R horizontal, R vertical and 2R − 1 diagonal. Fix an abelian group G. A configuration gives each upward triangle three values in G, one at each corner, each downward triangle one value, and each of these lines one value at each lattice point of the run of sides it carries, subject to one rule at each side: at each end of the side, the value of the line is the value of the upward triangle at that corner minus the value of the downward triangle across the side; and the upward triangle at the origin has value 0 at the corner (0, 0). The input is the family of values of the upward triangles, the output the values of each line at the two ends of its run. An input is constant when the three values of each upward triangle agree.
2. *Integration.* For a constant input, the rule gives a line the same value at both ends of each side, hence along its whole run: its two outputs agree, and their common value is the line's signal. Conversely, every choice of one signal per line is the family of signals of exactly one configuration with constant input. Uniqueness: two such configurations with the same signals have equal differences across every side, so their difference takes one value on any two triangles that share a side; the graph of the triangles and their shared sides is connected, so the difference is constant, and it vanishes at the origin. Existence: choose a point z of the plane below every horizontal and every diagonal line and to the left of every vertical line, give each triangle the sum of the signals of the horizontal lines that separate it from z minus the sum of the signals of the vertical and diagonal lines that separate it from z, and subtract from every value the value of the upward triangle at the origin. Two triangles that share a side are separated by the line through that side only, and an upward triangle lies above its horizontal side, to the left of its vertical side and below its diagonal side, so the rule holds at every side. The rules are linear in the configuration, so two configurations with the same output whose inputs differ by a constant input have equal inputs (library: integrate, rigid, Valid.sound, Valid.complete, Valid.ker).
3. *Prices.* Let the label have q values, take G of order q, and let P be the perimeter of the label's triangle, so that the nominal price of the label is w = (P/2)·log₂ q. Scaled by 1/R, the grid lies in a disc of radius r about the origin, with r independent of R. The lines of step 1 form four families: horizontal, vertical, and the diagonal lines b − a = c with c ≥ 0 and with c < 0, the last completed by the empty run at c = −R, one lattice point carrying one value (Checks), so that each family has R lines. For each family, 𝒱 has one wire of q letters from −M·e to M·e, where M ≥ r and e is a unit vector along the sides of the family (any unit vector if they have length 0). Match the R lines of each family one to one with the wires of that family in the R copies of 𝒱. Write the run of a line as going from x to x + ℓ·e with ℓ ≥ 0 its length, and join x to −M·e and x + ℓ·e to M·e, on the wire matched with the line, by connector wires of q letters. The relation is realised through pieces whose prices add up: the R² + 2R downward triangles, triangle labels of upper price at most w/R each by the half-perimeter width of SpectralPointsOfPlacedTensors §6.5; the connectors; and the checks of the rule, made at single sites at no cost. Expanding the two squared distances gives ‖x + M·e‖ + ‖M·e − x − ℓ·e‖ ≤ 2M − ℓ + r²/M when x and x + ℓ·e lie in the disc. The runs of the 4R lines add up to R·P, so the connectors cost at most R·(cost(𝒱) − 2w) + 4R·(r²/M)·log₂ q, and with the (R + 2)·w of the downward triangles the total is at most R·(cost(𝒱) − w) + 2w + 4R·(r²/M)·log₂ q. For M ≥ 8r²·log₂ q/ε and R ≥ 4w/ε this is at most (cost(𝒱) − w + ε)·R, the price clause with #H = R.
4. *Products.* Pack single-label grids and wires into one amplifier for Y.

Route detail: the grid combinatorics and the cost estimate of step 3 are written here, with the computation of the Checks; that the pieces of step 3 realise the relation at the sum of their prices is a theorem of Robust/Final.lean (pays_protocol, extract), and the packing of step 4 a theorem of Robust/Labels.lean (Book.combine, Book.sufficient).

**Checks.**

- *The grid system.* The unknowns are one value per up-triangle and per incident down-triangle, minus the pinned origin: R² + (R² + 2R) − 1 = 2R² + 2R − 1. There is one equation per pair (cell, side), 3R² in all. For R = 1, …, 6 the system has 3, 12, 27, 48, 75, 108 equations and 3, 11, 23, 39, 59, 83 unknowns. It has full column rank 3, 11, 23, 39, 59, 83, computed by Gaussian elimination modulo 1000003, which bounds the rank over ℚ from below.
- *Lines.* Each pair (cell, side) lies on exactly one of the 4R − 1 lines of step 1, for every R: R horizontal and R vertical lines carry R sides each, and the diagonal lines b − a = c, |c| < R, carry R − |c| sides each. The line lengths add up to R² + R² + R(R + 1)/2 + R(R − 1)/2 = 3R². Splitting the diagonal lines into the R with c ≥ 0 and the R − 1 with c < 0, and counting one empty run at c = −R, gives the count 4R.
- *Nominal price of one label.* A triangle label of level q on the corners of the unit equilateral triangle has nominal price (3/2)·log₂ q, half its perimeter.

### 7.2 The block obstruction implies a robust two-error bound

Prove: the block obstruction holds in ℝ² if every wire system 𝒱 in ℝ² and every δ > 0 admit an integer p ≥ 0 and η > 0 for which (𝒱, δ, p, η) has no block discount (ArithmeticTensorPrices §7.1). Assume it holds. Take a hypergraph tensor Y with index set I and nominal price w, integers u, v ≥ 0, and reals g > 0 and h ≥ 0 with u·h < v·g. Then for all large n there are no complex tensors Z, D on I^n such that:

- UP_ℂ(Z) ≤ (w − g)n or Z = 0, and UP_ℂ(D) ≤ (w + h)n or D = 0;
- 2^(un)·Z has entries in ℤ, and D has entries in 2^(vn)·ℤ;
- Σ_x abs(Y^⊗n(x) − Z(x) − D(x)) ≤ 2^(−n).

Locator: OAI26lib, Transcendence/Tensor/Robust/BlockSpec.lean (BlockObstruction), Robust/Spec.lean (RobustPrice) and Robust/Final.lean. ATG Theorem 8.1 (p. 27) is a sharper bound conditional on a modular spectral flat; it is not stated.

*Needs:* 7.1; SpectralPointsOfPlacedTensors §6.1; ArithmeticTensorPrices §§3.1, 3.3, 6.1, 6.2, 7.1–7.3.

Route:

1. *Amplify.* Suppose such Z, D exist for infinitely many n. The amplifier of 7.1 routes Y^⊗(nU) to copies of V, and passes a saving on the tiles to the outputs.
2. *Two exponents.* The row and column estimates of tables (ArithmeticTensorPrices §§6.1–6.2) charge the two error exponents linearly, with rates u and v. Since u·h < v·g, the saving survives for both.
3. *Discount.* The table criterion (ArithmeticTensorPrices §7.3) produces a block discount of (𝒱, δ, p, η) for every p and small η, against the block obstruction.

Integrality. The library uses ℤ, which is fixed here. The form with ℤ[i], consistent with P-closeness (ArithmeticTensorPrices §3.1), follows. Replace Z and D by their real parts. These are (Z + Z̄)/2 and (D + D̄)/2; complex conjugation preserves the upper price, and the sum bound of the upper price adds a constant. Apply the statement with g − ε and h + ε for small ε, which keeps u·h < v·g.

Route detail: the outline and the integrality are written here; the statement is that of Robust/Spec.lean and Robust/BlockSpec.lean, and the amplification and table steps are theorems of Robust/Final.lean.

**Checks.**

- *w = 0.* Take the empty product Y = ⟨1⟩. A nonzero Z would need UP_ℂ(Z) ≤ −gn < 0, so Z = 0. The gap condition u·h < v·g with h, u ≥ 0 forces v ≥ 1. So the statement says that 1 is not within 2^(−n) of 2^(vn)·ℤ, which holds since every element of 2^(vn)·ℤ is 0 or at least 2 in absolute value.
- *Matrices at two points.* Let Y = E_ab(q) with ‖a − b‖ = ℓ > 0, so w = ℓ·log₂ q and Y^⊗n is the identity matrix of size N = q^n. ArithmeticTensorPrices §3.3 with b = un, divisibility exponent vn and ε₁ ≤ 2^(−n) gives rank Z ≥ (vn·N − 2^(−n)·log₂ e)/((u + v)n). The cut prices across the lines perpendicular to [a, b], averaged over their position, show UP_ℂ(Z) ≥ ℓ·log₂ rank Z: a wire of a supply crosses a set of such lines of measure at most its length. So UP_ℂ(Z) ≤ (w − g)n forces rank Z ≤ N·2^(−gn/ℓ). For u = v = 1, g = ℓ = 1 and q = 2 the two bounds clash from n = 2 on: at n = 2 they read rank Z ≥ 1.91 and rank Z ≤ 1. At n = 1 they read rank Z ≥ 0.64 and rank Z ≤ 1, which is no contradiction.

### Examples

One triangle label on an equilateral triangle; a single wire.

### Dependencies

7.1 uses SpectralPointsOfPlacedTensors §§1.2, 1.4, 6.1–6.5 and ArithmeticTensorPrices §3.1. 7.2 uses 7.1, SpectralPointsOfPlacedTensors §6.1 and ArithmeticTensorPrices §§3.1, 3.3, 6.1, 6.2, 7.1–7.3.

## Layer 8: Existence on four parties and in the plane

### 8.1 Failure of the two-error crossing rule

Prove: there are integers A ≥ 0 and D ≥ 1 such that, for every integer C ≥ 0, X_w is not (Aw)-close to any sum of at most 2^⌊w/D⌋ terms of height C at width w and load at most w, for infinitely many w. This is the negation of the two-error crossing rule (ArithmeticTensorPrices §5.1). Locator: OAI26lib, Transcendence/Tensor/Diagonal/PatchCrossing.lean and Diagonal/Final.lean (NoCrossing.assemblyStep), assembled in ExtendedRiemannHypothesis/Price/TensorHeight.lean. Lean: `not_crossingRule`, with the rule of ArithmeticTensorPrices §5.1 as `CrossingRule`. There X_w is `crossingTensor` w, which differs from it by a relabelling of the indices at each party, and a square term of widths (u, v) is the restriction of `squareTensor` u v by its four tables.

Define, for the inputs (a)–(e) below. Every constant is a parameter of these definitions, and no statement involves a computation.

- *Scales.* A scale consists of integers T and f with 10^5000 ≤ f < T and T^f < 2^T. Put B(i) = 2^(iT), L = B(10⁶), N = 2^L, n = B(10^1000) and D = N². A processor is a word p ∈ {0, 1}^L, and an input x assigns a bit x(p) to every processor.
- *Derivability.* Fix a set Σ of situations; a bit is a function Σ → {0, 1}. A set of bits is derivable from a set A of bits with width w and cost k when at most k steps bring each of its bits to hand, where the bits at hand are those of A, the two constant bits and the bits added before, and each step adds one bit that is a Boolean function of at most max(4, w) bits at hand. An integer-valued function on Σ is derivable when each of its binary digits, in two's complement, is. A presentation of a finite set Y is an injective map from Y to {0, 1}^I for a finite set I, through which functions on Y are derived from the I coordinate bits; it is fast with width w and cost k when #I ≤ k and the indicator of its image, a bit on {0, 1}^I, is derivable from the coordinate bits with width w and cost k (Diagonal/DSL.lean: Makes, Digits, Codec.Fast).
- *Hosts.* A host F at a scale assigns an integer F(p, β, i, c) to a processor p, a bit β, a pin i ∈ {0, …, D} and cable contents c ∈ {0, 1}^(L×n). A wiring assigns cable contents c_p to every processor such that c_p(j, k) = c_p′(j, n − 1 − k) whenever p′ is the neighbour of p across the coordinate j, so that two neighbours read their common cable from opposite ends. The value of F at an input x is F(x) = Σ_i 2^(−i)·Σ_c Π_p F(p, x(p), i, c_p), the inner sum over the wirings. F is fast when |F| ≤ 1 and F, as an integer function of (p, β, i, c), is derivable with width B(50) and cost B(10^1200) from the bits of its argument: the L bits of p, the bit β, the binary digits of i and the L·n bits of c (Diagonal/Host.lean).
- *Soups.* A soup at a scale has finite sets of rows, coordinates and keys; integer charges q(r, ·) of the rows and q′(p, β, ·) of the processors with their bits on the coordinates; a threshold 0 or 1 at each coordinate; for each row an integer exponent e(r), a weight in {−1, 0, 1} and a key; and a cap. A multiset m of rows is valid at an input x when it has at most cap elements, −D ≤ Σ_(r∈m) e(r) ≤ 0, and at each coordinate Σ_(r∈m) q(r, ·) + Σ_p q′(p, x(p), ·) is at most the threshold. The value S(x) is the sum over the valid m of 2^(Σ e(r)) times the product of the weights. The group sparsity of m is the number of keys that occur among its rows plus, summed over these keys, the number of coordinates at which the rows of m with that key have nonzero total charge. S is small of type A when its cap is at most N·B(10^1000 + 10^20) and every valid multiset has group sparsity at most N·B(10^1000 − 10^900) and at most B(10^950) rows with any one key; it is small of type B when its cap is at most N·B(10^1000 − 10^899). S is fast with width w and cost k when its rows, keys and coordinates have presentations fast with width w and cost k; the key, the weight and the exponent of a row are derivable from the bits of the row, and every exponent has absolute value at most 2^k; the threshold is derivable from the bits of the coordinate; and the charges of a row, and those of a processor with its bit, are a sum of at most k point charges, each at a coordinate whose bits, and of an amount of absolute value at most 2^k whose digits, are derivable from the bits of the row, or from the L bits of the processor and its bit; all derivations with width w and cost k. S is fast of type A when it is fast with width B(1000) and cost B(10^200), and fast of type B when it is fast with width B(30000) and cost B(10^600) (Diagonal/SoupFast.lean: FastData, FastA, FastB).
- *Nearness.* Reals u and u′ are ε-near modulo 2 when |u − u′ − 2z| ≤ ε for some integer z.
- *Patch rule.* A patch is a finite map, given by four darts at each vertex, at the ports 0, 1, 2, 3, and an involution pairing darts into edges (a dart fixed by it is a stub), with a local rule at each vertex: finitely many states, each with a weight in {−1, 0, 1} and a pair of natural numbers on each dart of the vertex. The ports 0, 1, 2, 3 are read in this cyclic order at every vertex. A map is connected when the graph of its vertices and edges is. For distinct stubs s_1, …, s_k, a map is a disk with s_1, …, s_k on the boundary in this order when it satisfies the area identity: for every assignment u of vectors in ℚ² to the darts such that the four vectors at each vertex sum to 0 and u(d′) = −u(d) whenever the involution maps a dart d other than s_1, …, s_k to d′ (so u vanishes on the other stubs), the sum over the vertices v of the signed areas of the closed polygons with edge vectors u(v, 0), u(v, 1), u(v, 2), u(v, 3), in this order, equals the signed area of the closed polygon with edge vectors u(s_1), …, u(s_k), in this order (Diagonal/Disk.lean: Flow, Disk). A map drawn in an oriented disk, with the ports in the positive cyclic order at every vertex and s_1, …, s_k met in the positive order along the boundary circle, satisfies the area identity; the converse is not claimed, and "disk" in this section always means the area identity. A rule is small at width w when it has at most 2^w states and its numbers are below 2^w. The partition function at designated stubs, the legs, is the sum of the products of the weights over the states whose pairs are swapped across every edge, are fixed by the swap on the other stubs and are prescribed on the legs. The patch rule says: for every K there is M > 0 such that for all L, H > 2M and all large w, every patch with at most K vertices and rules small at width w, with s > 0 distinct legs, has partition function Σ_j 2^(e_j)·(partition function of P_j) for at most 2^(2w) connected disk patches P_j with at most 3s vertices and the legs in order on the boundary, with −Lw ≤ e_j ≤ (H + M)w, rules small at width 1000(K + 1)w, and rules small at width 1000w when (−L + M)w < e_j < Hw (Diagonal/PatchSpec.lean, Diagonal/PatchLocal.lean).
- *Kits and cost gates.* A kit on b ≥ 1 terminals over a finite set Δ of coordinates has a finite set of records and a set of keys. Each record r carries either no terminal or a terminal in {0, …, b − 1}, a bit, a weight in {−1, 0, 1}, integer charges χ(r, δ) for δ ∈ Δ, and at each of four ports a socket, an ordered pair of keys. The kit satisfies the assembly condition: whenever at least one record, and at most one record at terminal 0, are placed at the vertices of a map with four darts at each vertex so that the two darts of every edge carry sockets that are reverses of each other and every stub carries a socket with two equal keys, distinct darts carry distinct sockets, and the map is a connected disk in which every terminal lies at exactly one vertex, whose dart at port 0 is a stub, with these stubs on the boundary in the order of the terminals. A configuration of the kit at bits x ∈ {0, 1}^b is a multiset of records whose multiset of sockets is unchanged when every socket is reversed, with exactly one record at terminal 0, in which every record at a terminal i has bit x(i); its cost is the sum of the charge vectors of its records in ℤ^Δ, and its weight the product of their weights. A cost gate on Δ consists of integers g(δ) (slopes) and l(δ) (limits) for δ ∈ Δ and a coordinate τ ∈ Δ; it accepts an integer j and a vector c ∈ ℤ^Δ when c(δ) + g(δ)·j ≤ l(δ) for every δ, and its exponent at (j, c) is j + c(τ). For kits K_1, …, K_m over Δ, bits x_i for the terminals of K_i and an integer j, the bundle value is the sum, over the tuples of configurations c_i of K_i at x_i whose total cost the gate accepts with j, of 2 to the exponent times the product of the weights of the c_i (Diagonal/GrammarKnit.lean: Knit, Kit, Cfg, CostGate, bundleValue; Diagonal/GrammarSocket.lean: Bal; Diagonal/Disk.lean: Panel).
- *Compression.* A slab with b terminals is a patch without legs, with terminals 0, …, b − 1 marked at its vertices, at most one at each vertex, whose map is a connected disk in which every terminal lies at exactly one vertex, whose dart at port 0 is a stub, with these stubs on the boundary in the order of the terminals; each state of a vertex carries a bit. Its value at x ∈ {0, 1}^b is the partition function over the states whose bits at the terminals are x. A compression of a family (S_a) of slabs at a scale, with parameters z and t, consists of a finite set Δ of at most B(1) coordinates, a cost gate on Δ whose slopes have absolute value at most 1 and whose limits have absolute value at most D, and for every a a kit K_a on the terminals of S_a over Δ with at most 2^(B(t+100)) records, at most 2^(B(t+100)) keys and charges of absolute value at most 2^(B(1)), such that the following holds for every finite list a_1, …, a_m of indices, repetitions allowed, whose slabs have at most N·B(z) terminals in all, every choice of bits x_i for the terminals of S_(a_i) and every integer j ≤ 0: 2^j·Π_i S_(a_i)(x_i) is 2^(−N·B(z)·B(1))-near modulo 2 to the bundle value of K_(a_1), …, K_(a_m) at the x_i and j, and every tuple of configurations of these kits at the x_i whose total cost the gate accepts with j has at most N·B(z)·B(1) records in all and exponent in [−D, 0]. The compression property says: for all integers p, z ≥ 0 and t ≥ 100 there is T₀ such that at every scale with T ≥ T₀ every family of slabs, each with at least one terminal, at most B(p) vertices and rules small at width B(t), has a compression (Diagonal/GrammarSpec.lean: Tiny, Compression, HasCompression).

Prove, as the inputs of the route:

- (a) *Host diagonal.* At every scale there is a fast host F such that every soup S that is small and fast of type B has an input x with F(x) = 1 + S(x). Locator: Diagonal/Host.lean (HostDiagonal).
- (b) *Crossing implies patch.* The two-error crossing rule with integer errors in place of Gaussian-integer ones implies the patch rule. Locator: Diagonal/PatchCrossing.lean (CrossingRule) and Diagonal/PatchSpec.lean (CrossingImpliesPatch).
- (c) *Patch implies compression.* The patch rule implies the compression property. Locator: Diagonal/GrammarSpec.lean (PatchImpliesCompression).
- (d) *Phase A.* The compression property implies: there is T₀ such that at every scale with T ≥ T₀ every fast host F has a soup A, small and fast of type A, with F(x) and A(x) 1/4-near modulo 2 at every input x. Locator: Diagonal/Final.lean (PhaseA, CompressionImpliesPhaseA) and Diagonal/PhaseA.lean.
- (e) *Phase B.* The compression property implies: there is T₀ such that at every scale with T ≥ T₀ every soup A that is small and fast of type A has a soup B, small and fast of type B, with A(x) and B(x) 1/4-near modulo 2 at every input x. Locator: Diagonal/SoupFast.lean (PhaseB) and Diagonal/PhaseBOutput.lean.

The proofs of (a)–(e) are the assembly steps that ExtendedRiemannHypothesis/Price/TensorHeight.lean combines (Host.assemblyStep, CrossingImpliesPatch.assemblyStep, PatchImpliesCompression.assemblyStep, CompressionImpliesPhaseA.assemblyStep and Recut.assemblyStep), from the modules HostSimulate, PatchFinish, GrammarStep, PhaseA, PhaseBOutput, DiskPanel, DiskRouting and the four Separator modules (SeparatorConstruction, SeparatorMeso, SeparatorNumeric, SeparatorTree) of the folder Transcendence/Tensor/Diagonal. The locators given with (a)–(e) name the modules that state them.

*Needs:* ArithmeticTensorPrices §§3.1, 5.1–5.3; SpectralPointsOfPlacedTensors §9.1.

Route:

1. *The rule gives compression.* Suppose the crossing rule holds. For the real tensor X_w, closeness with Gaussian-integer errors gives closeness with integer errors by taking real parts (ArithmeticTensorPrices §3.1), so the rule with integer errors holds. By (b) the patch rule holds, and by (c) the compression property.
2. *Two phases.* Scales with arbitrarily large T exist: take f = 10^5000 and T large, so that T^f < 2^T. Take a scale with T beyond the thresholds of (d) and (e), and the host F of (a). By (d) some soup A, small and fast of type A, has F(x) and A(x) 1/4-near modulo 2, and by (e) some soup B, small and fast of type B, has A(x) and B(x) 1/4-near modulo 2, at every input. So F(x) and B(x) are 1/2-near modulo 2 at every input.
3. *Diagonal.* By (a) some input x has F(x) = 1 + B(x). Then |1 − 2z| ≤ 1/2 for an integer z, which is impossible.

Route detail: the assembly from (a)–(e) is written here in full; (a)–(e) are stated here, with locators only, and proved in the modules named above.

**Checks.**

- *Quantifier order.* For each fixed w one term of unbounded height suffices (ArithmeticTensorPrices §5.2(a)), so the bound C must be chosen before w.
- *D = 1 holds.* The exact resolution of SpectralPointsOfPlacedTensors §9.1 has 2^w terms with tables of entries 0 and ±1, so the clause D = 1 of the rule holds with C = 1. The failure needs D ≥ 2.
- *Nearness.* Two 1/4-nearnesses modulo 2 compose to a 1/2-nearness, and 1 is not 1/2-near 0 modulo 2, since |1 − 2z| ≥ 1 for every integer z.

### 8.2 Non-tree modular functionals and the block obstruction

Prove:

- (a) Some modular functional on four parties has a wire pseudometric that violates the four-point condition.
- (b) Every finite S ⊂ ℝ² with at least two points carries a trajectory functional of the modular mode (5.4) whose wire pseudometric is the Euclidean distance. Its restriction to rays is a modular functional with the same wire pseudometric (5.4(a)).
- (c) The block obstruction (7.2) holds in ℝ².

Locator: OAI26lib, Transcendence/Tensor/Tropical/Laws.lean (IsPrice.wireLaws, IsPrice.extend_plane, IsPrice.val_supply, IsPrice.val_tp), Tropical/Trajectory.lean (Basket.stable), Tropical/Crossing.lean (assemblyStepBlock) and Tropical/Block.lean (budget_tx). Lean: `exists_isModularFunctional_not_treeLike` states (a) with the violation at the crossing pairing, d(1, 3) + d(2, 4) > max(d(1, 2) + d(3, 4), d(2, 3) + d(4, 1)). Every violation reduces to this one by relabelling the parties: a violation needs four distinct parties, since d is a pseudometric, and a modular functional moved by a permutation of the parties is again one.

*Needs:* 2.2, 5.2, 5.3(a), 5.4, 6.1, 6.2, 7.2, 8.1; ArithmeticTensorPrices §§7.1–7.3; SpectralPointsOfPlacedTensors §6.1.

Route:

1. (a) Contrapose 5.3(a) with 8.1.
2. (b) Let 𝒞 be the class of the wire pseudometrics d_v of trajectory functionals v of the modular mode on nonempty finite sets of sites (5.4; library: wireFamily). It is closed by 5.4(c), stable under pull-back along maps of finite sets and under multiplication by positive reals, and allows insertion of points by 5.4(d). Its members satisfy the laws of 6.1: extend v to the strict mode by 5.4(b), whose function F is a wire-law function (6.1, API) with the same wire pseudometric. Some member is not tree-like: otherwise every trajectory functional of the modular mode on the four sites of 5.3 would have a tree-like wire pseudometric, and the crossing rule would hold by 5.4(e), against 8.1. So 6.2(a) puts the Euclidean distance on every finite S ⊂ ℝ² in 𝒞: some trajectory functional of the modular mode on S has it as wire pseudometric, and its restriction to rays (5.4(a)) is a modular functional with the same wire pseudometric.
3. (c) Suppose a wire system 𝒱 in ℝ² and δ > 0 have block discounts at every precision and arbitrarily small entropy. Let S be the finite set of the endpoints of 𝒱 in ℝ². If S has fewer than two points, every wire of 𝒱 has length 0, so cost(𝒱) = 0, and the bound δ ≤ cost(𝒱) below already contradicts δ > 0. Otherwise, by (b), some trajectory functional v of the modular mode on S has the Euclidean distance as wire pseudometric, so v(ray of the tensor of 𝒱) = cost(𝒱). Baskets are those of 5.2, and a trajectory functional is at most L ≥ 0 on a basket when it is at most L times the weight on the ray of each letter (step 3 of 5.4; library: Basket.price_le). A block discount of (𝒱, δ, p, η) with p ≥ 1 has δ ≤ cost(𝒱) (library: delta_le): the tensor V of 𝒱 is a product of wires, so V^⊗|H| has an entry equal to 1, which is not (p|H|)-close to 0; so F_1 is nonempty, and a word of F_1 gives 0 ≤ Σ_l π_(f_l) ≤ (cost(𝒱) − δ)·|H|, upper prices being nonnegative by definition (SpectralPointsOfPlacedTensors §6.1). Put P = cost(𝒱) − δ/2, so that P ≥ δ/2 > 0, and let W be the basket of the wires E_ab(2), a ≠ b in S, with weights ‖a − b‖/P; then v(W) ≤ P. The discount's alphabet is a basket of complex tensors whose upper price over ℂ is at most P times their weights. For a trajectory functional w of the strict mode on S, the wire pseudometric is at most s = w(W)/P times the Euclidean distance. Each wire system of a short supply of a tensor on S (SpectralPointsOfPlacedTensors §6.1) has its endpoints in a finite set S′ ⊇ S of points of ℝ², where w is not defined. Apply 6.2(b), with E = ℝ², to the class of the wire pseudometrics of trajectory functionals of the strict mode, which has the properties of 6.2 as in step 2, and to the marked condition, with the points of S as marks, that holds at (i, d) when d is the wire pseudometric of a trajectory functional on I that pulls back to w along i. It has the properties (1)–(4) of 6.2(b): it is closed by 5.4(c), it passes to pull-backs since pulling back along g and then along i is pulling back along g∘i, it implies membership, and it allows insertion of points by 5.4(d). With i the identity of S and f the inclusion of S in S′: w extends to S′ with wire pseudometric at most s times the Euclidean distance (library: IsPrice.extend_plane). The route of the API of 2.2, applied to these extensions with the laws of 5.4(b), then bounds w on rays by s times the upper price over ℂ (library: IsPrice.val_supply, IsPrice.val_tp). Hence w(alphabet) ≤ w(W) for every such w. Basket trajectories are stable (library: Basket.stable), so 5.4(e), in the strict mode, puts the alphabet below W in the transaction preorder (library: budget_tx). The discounts at every precision give modular simulations of the powers of the tensor of 𝒱 that pass through the alphabet, and composing them with this strict comparison puts the ray of the tensor of 𝒱 below W in the modular mode (library: Discount.tx). So cost(𝒱) ≤ v(W) ≤ P = cost(𝒱) − δ/2, a contradiction.
4. *Integer errors.* ArithmeticTensorPrices §7.1 uses Gaussian-integer errors, and the library integer errors. Group the letters of a discount into blocks of r and take as new letters the real parts, the imaginary parts and the negated imaginary parts of the products of the r letters of a block. The real part of a product of m blocks is the sum, over the sets E of an even number of blocks, of (−1)^(#E/2) times the product of the imaginary parts over E and of the real parts elsewhere; each term is one word in the new letters, with one imaginary part negated when #E/2 is odd. So at most 2^(m−1) words replace one, the alphabet grows by a factor 3 per block, and each new letter costs at most the upper price of the block plus the sum constant of the upper price, since complex conjugation preserves the upper price. Per original letter these losses are at most 1/r bits of entropy, (log₂ 3)/r bits of alphabet and a constant divided by r of price, which tend to 0 as r grows; so η and δ change by as little as wanted.

Route detail: the assembly is written here from 5.4, 6.1 and 6.2, with 6.2(b) for the extension in step 3; the comparison steps of (c) are theorems of Tropical/Block.lean.

**Checks.**

- *Three points do not suffice for (a).* Every pseudometric on three points is a tripod metric (SpectralPointsOfPlacedTensors §9.3), so a violation of the four-point condition needs four parties.
- *(b) on the unit square.* The wire pseudometric is the Euclidean square. By 5.3 Checks it violates the four-point condition: 2.828 > 2. So (b) for that S reproves (a).

### 8.3 The robust bound and a multiplicity obstruction

Prove:

- (a) The conclusion of 7.2 holds unconditionally.
- (b) Let Y be a hypergraph tensor with index set I and nominal price w, with legs in a set of width 100 (SpectralPointsOfPlacedTensors §6.1). Take reals B ≥ 100 with #I ≤ 2^B, and 0 < g ≤ d, 1 ≤ d ≤ h, with UP_ℂ(T) ≤ w + h for every nonzero tensor T of the format of Y. Take 0 ≤ θ ≤ 1/2 with 2dθ + 400√θ ≤ g/2. Then for all large n some f : I^n → ℤ has these properties. Its entries have absolute value at most 2^(10⁶·B·(h/g)·n), and Σ_x f(x)·Y^⊗n(x) ≠ 0. For all tensors a, b of the format of Y with algebraic-integer entries the following holds. Suppose every entry has house at most 2^B, a = 0 or UP_ℂ(σa) ≤ w − g, and b = 0 or UP_ℂ(σb) ≤ w + d, for every embedding σ of ℚ̄ into ℂ. Then the polynomial t ↦ Σ_x f(x)·(a + t·b)^⊗n(x) vanishes to order greater than θn at t = 0.

Locator: (a) 7.2 with 8.2(c); (b) OAI26lib, Transcendence/Tensor/Dual/Spec.lean (Multiplicity, Multiplicity.exists_sep) and Dual/Multiplicity.lean.

*Needs:* 7.2, 8.2(c); SpectralPointsOfPlacedTensors §§3.1, 6.1; ArithmeticTensorPrices §§1.1–1.5.

Route:

1. (b) *Dual tests.* Consider the space of integral tests f with entries at most 2^(10⁶·B·(h/g)·n).
2. *Vanishing conditions.* Vanishing of the expansion of (a + t·b)^⊗n to order θn is a set of linear conditions, one for each symmetric coefficient (SpectralPointsOfPlacedTensors §3.1). The robust bound (a) shows that cheap a and b span a subspace of tensors that stays far from Y^⊗n in the two-error sense.
3. *Transference.* Mesh separation and transference (ArithmeticTensorPrices §§1.1–1.5) turn this into a small integral f that annihilates the subspace and pairs nonzero with Y^⊗n.
4. The conditions 100 ≤ B and 2dθ + 400√θ ≤ g/2 pay for the word count and for the symmetric extraction.

Route detail: (a) in full given 7.2 and 8.2(c); for (b) the statement is that of Dual/Spec.lean, and steps 1–4 are theorems of Dual/Multiplicity.lean.

**Checks.**

- *An admissible θ.* For g = d = 1 the condition 2θ + 400√θ ≤ 1/2 holds for θ = 1.5×10⁻⁶: 3×10⁻⁶ + 400×0.0012247 ≈ 0.4899 ≤ 0.5.
- *Size of the test.* For B = 100 and h = g the entry bound is 2^(10⁸·n).

### 8.4 Dual-test prices

Define: fix a field K and a set S of sites. Objects are placed tensors over K with legs in S, up to relabelling of indices, with restriction, ⊗ and the transport of legs along maps of sites as in SpectralPointsOfPlacedTensors §§1.2 and 1.4. An element x of K is c-short when, if K is a number field, x is an algebraic integer with |σ(x)| ≤ 2^c for every embedding σ : K → ℂ; if K is not a number field, every element is c-short. For a set A of objects, a tensor t with index set X is dual-tested by A at precision c and entropy b when some set Q of at most 2^b tensors with index set X, each an object of A in the placement of t, has the following property: every vector f on X with c-short entries and Σ_x f(x)·w(x) = 0 for all w ∈ Q has Σ_x f(x)·t(x) = 0. For a finite set 𝒜 of pairs (ℓ, a) with ℓ ≥ 1, a word of length n over 𝒜 is a product of objects a_i with (ℓ_i, a_i) ∈ 𝒜 and Σ_i ℓ_i = n. An object x is asymptotically spanned by a set U of objects when for every c and every ε > 0 there is a finite set 𝒜 of pairs (ℓ, a), each a a restriction of a product of ℓ elements of U, such that for all large n the tensor x^⊗n is dual-tested by the words of length n over 𝒜 at precision cn and entropy εn. A set U is asymptotically below a set V when for every map f of S to a finite nonempty set, every m ≥ 1, every product x of m transported elements of U and all objects s and z with z a restriction of s ⊗ x, the object z is asymptotically spanned by the products of s with m transported elements of V. A set is live when it contains a nonzero object.

A dual-test price on S over K is a function p ≥ 0 on objects with p(0) = 0, p(x ⊗ y) = p(x) + p(y) for nonzero x and y, p(y) ≤ p(x) when y is a restriction of x, and the transaction law: if {x} is asymptotically below a finite live set V, then p(x) ≤ p(y) for some y ∈ V. Its wire pseudometric is d_p(a, b) = p(E_ab(2)), and its width at a finite family g of sites is w_p(g) = p(Δ_g(2)), the price of the binary label shared by the sites of g. Dual-test prices carry the product topology.

Prove: let K be a field and S a set of sites.

- (a) *Laws.* Every dual-test price p on S over K has p(E_ab(q)) = d_p(a, b)·log₂ q and p(Δ_g(q)) = w_p(g)·log₂ q, d_p(g_i, g_j) ≤ w_p(g) ≤ Σ_i d_p(a, g_i) for every site a, and w_p monotone under inclusion of the sets of sites. For tensors t_j, j in a finite nonempty J, of one placement with legs among the sites of g, p(Σ_j t_j) ≤ p(t_j) + w_p(g)·log₂ #J for some j. A tensor with index set X and legs among the sites of g costs at most w_p(g)·log₂ #X; a tensor with all legs at one site costs 0; and moving the legs of a tensor with index set X from a placement f to a placement f′ adds at most Σ_i d_p(f(i), f′(i))·log₂ #X, the sum over the sites i of its legs. The wire pseudometric d_p satisfies the two laws of 6.1.
- (b) *Separation gives transactions.* Let S be finite and nonempty, and U, V finite live sets of objects. If every dual-test price p on S over K has, for each x ∈ U, some y ∈ V with p(x) ≤ p(y), then U is asymptotically below V.
- (c) *Compactness, insertion and change of field.* For every D : S × S → ℝ the dual-test prices with d_p ≤ D form a compact set. For finite nonempty S and T, a map i : S → T with left inverses f, g : T → S and t ∈ [0, 1], every dual-test price p on S over K extends along i to a dual-test price q on T with q(x) ≤ (1 − t)·p(x moved by f) + t·p(x moved by g) for every object x on T. For a field embedding σ : K → K′, every dual-test price over K has a dual-test price over K′ with the same value at σ(x) for every object x.
- (d) *The plane.* Over every field K of characteristic 0 some dual-test price on ℝ² has the Euclidean distance as wire pseudometric.

Locator: OAI26lib, Transcendence/Schanuel/TensorPrice/Basic.lean (ShortEntry, DualBound, AsymptoticSpan, AsymptoticOrder, IsPrice, Price, Laws), TensorPrice/Extension.lean (stretch_bound, stretch), TensorPrice/Menu.lean (Price.of_tropical, Menu.compare_of_unit), TensorPrice/Composition.lean (AsymptoticOrder.of_iterates), TensorPrice/Labels.lean (coin_unit, AsymptoticOrder.of_prices), TensorPrice/Mask.lean (extend_finite, extend_field, wirelaws) and TensorPrice/Square.lean (Square.buy, Square.nonTree, plane, of_estimates), with Schanuel/Cube/Geodesic.lean (Geometry, family, plane). Not stated in the Lean file (Conventions, "Formal statements").

*Needs:* 5.2, 6.1, 6.2, 8.3(a); ArithmeticTensorPrices §§1.1–1.5, 3.1; SpectralPointsOfPlacedTensors §§1.2, 1.4, 6.1, 8.1.

Route:

1. (a) *Laws.* E_ab(q)^⊗n and Δ_g(q)^⊗n lie between powers of E_ab(2) and Δ_g(2) by restrictions, which gives the wire and label values. E_(g_i g_j)(2) is a restriction of Δ_g(2), and Δ_g(2) a restriction of the product of the wires from a to the sites of g. For sums, Σ_j t_j is asymptotically below the set of the tensors t_j ⊗ Δ_g(#J), the label carrying the choice of summand to every leg, and the transaction law gives the bound. The format bound, colocation and motion come from restrictions of labels, of the unit and of products with wires. On a finite set of sites, p is then a wire-law function (6.1, API) with constant the width of that set, so d_p satisfies the two laws of 6.1 on every finite set of sites, and hence on S.
2. (b) *Separation.* Menus, the finite live sets of objects on S, with products of sets and unions, form a monoid as in 5.2, and the asymptotic order is a compatible preorder on it; a fixed nonzero object, the coin, below whose powers every menu lies, is a power unit u (library: coin_unit). Through p(U) = max_(x∈U) p(x), the dual-test prices are exactly the tropical prices of this preorder (library: Price.of_tropical). Under the hypothesis, the separation lemma 5.2(i) gives, for every m ≥ 1, some j ≥ 1 with U^(mj) asymptotically below V^(mj)·u^j. The factor u^j adds to the n-th powers an object of size exponential in n/m, and as the asymptotic order allows every positive rate of entropy, letting m grow drops it, as for rays in step 3 of 5.2; so U is asymptotically below V (library: Menu.compare_of_unit with AsymptoticOrder.of_iterates; Laws.compare, discharged by AsymptoticOrder.of_prices in the proof of of_estimates in TensorPrice/Square.lean).
3. (c) *Compactness.* The laws are closed conditions in the product topology, and by (a) every value is bounded in terms of D through the format bound. *Insertion.* Apply the extension principle 5.2(ii) to the menus on T, with the coin as power unit: the transport along i of a menu A on S is assigned p(A), and a menu Y on T is bounded by b when (1 − t)·p(y moved by f) + t·p(y moved by g) ≤ b for every y ∈ Y. Assignments and bounds add under products and bounds pass to unions, since p is additive and moving commutes with products. Consistency, p(A) ≤ b whenever the transport of A is asymptotically below a menu Y bounded by b, follows by retracting the comparisons of the powers along f or g, word by word, choosing for each word the retraction of smaller average price (library: stretch_bound, stretch_finite, stretch). *Change of field.* Restrictions in dual tests can be taken by matrices with entries 0 and 1, which are defined over every field. On each finite set of sites, apply 5.2(iii) to the map carrying menus over K to menus over K′ along σ: it preserves products, the unit and unions, reflects the asymptotic orders, and carries the coin to the coin. Compactness glues the finite sets (library: Menu.compatible.extend_image with AsymptoticOrder.unbase, extend_finite, extend_field).
4. (d) *A non-tree price over ℚ.* Take as four sites the corners (0, 0), (3, 0), (3, 4), (0, 4) of a rectangle in ℝ², with sides 3 and 4 and diagonals 5. Suppose every dual-test price on them over ℚ has a tree-like wire pseudometric. Then every such price gives the crossing E_13(2) ⊗ E_24(2) at most the larger of its values at the side pairings E_12(2) ⊗ E_34(2) and E_14(2) ⊗ E_23(2), so the crossing is asymptotically spanned by the side pairings, by (b). The crossing has nominal price 10, and the rectangle has V₁ = 7. For all large n the dual tests of the span give at most 2^(n/8) words of side pairings with integer entries of absolute value at most 2^(4n) and upper price over ℂ at most 8n. Here, as in step 3, the letters may be taken to be restrictions by matrices with entries 0 and 1 of products of ℓ side pairings (library: AsymptoticSpan.mask); such a product has 2^(4ℓ) entries, all 0 or 1, so the letter has integer entries of absolute value at most 2^(4ℓ), and upper price at most 8ℓ, a side pairing costing 6 or 8. Hence the nonzero tensors in their span over ℂ have upper price at most 8n + 7·(n/8) ≤ 9n. The robust bound 8.3(a) with u = 22, v = 400, g = 1 and h = 18, where u·h = 396 < 400 = v·g, keeps that span away from the n-th power of the crossing in the two-error sense. Mesh separation (ArithmeticTensorPrices §§1.1–1.5) then gives a vector f with integer entries of absolute value at most 2^(413n) that annihilates the span and pairs nonzero with the n-th power of the crossing. As f is a dual test, this contradicts the span. So some dual-test price over ℚ on four sites is not tree-like.
5. (d) *The plane.* By (a) and (c), the wire pseudometrics of dual-test prices over ℚ on finite sets of sites form a class as in 6.2: closed by compactness, stable under pull-back and scaling, with insertion of points, and with the laws of 6.1. By step 4 it has a member that is not tree-like, so 6.2(a) gives every finite planar Euclidean configuration, and compactness over the finite subsets of ℝ² gives a dual-test price on ℝ² over ℚ with Euclidean wire pseudometric. For K of characteristic 0, change the field along ℚ → K by (c), which keeps the values on objects over ℚ and so the wire pseudometric.

Route detail: the outline of (a)–(c) and the bookkeeping of (d) are written here; the laws of (a), the separation of (b) and the extensions of (c) are theorems of TensorPrice/Basic.lean, Menu.lean, Composition.lean, Labels.lean, Extension.lean and Mask.lean, through 5.2(i)–(iii), and the steps of (d) are theorems of Square.lean and Cube/Geodesic.lean.

**Checks.**

- *The rectangle is not tree-like.* With the corners numbered 1 to 4 in cyclic order, d(1, 3) + d(2, 4) = 10, d(1, 4) + d(2, 3) = 8 and d(1, 2) + d(3, 4) = 6 for the Euclidean distance, so the largest sum is attained once. The margins of step 4: 8n + 7n/8 = 8.875n ≤ 9n = (10 − 1)n, and 22·18 = 396 < 400·1.
- *Short elements.* Over ℚ, the 0-short elements are −1, 0 and 1, and 1/2 is not c-short for any c. Over ℝ every element is short, so a dual test over ℝ asks about all vectors f.
- *One site.* For g a single site, w_p(g) = 0 by colocation, and the format bound gives price 0 to every tensor with all legs at that site.

### Examples

The square on four parties; a triangle label of width 100; the rectangle with sides 3 and 4.

### Dependencies

8.1 uses ArithmeticTensorPrices §§3.1, 5.1–5.3 and SpectralPointsOfPlacedTensors §9.1. 8.2 uses 2.2, 5.2, 5.3, 5.4, 6.1, 6.2, 7.2, 8.1, ArithmeticTensorPrices §§7.1–7.3 and SpectralPointsOfPlacedTensors §6.1. 8.3 uses 7.2, 8.2, SpectralPointsOfPlacedTensors §§3.1, 6.1 and ArithmeticTensorPrices §§1.1–1.5. 8.4 uses 5.2, 6.1, 6.2, 8.3, ArithmeticTensorPrices §§1.1–1.5, 3.1 and SpectralPointsOfPlacedTensors §§1.2, 1.4, 6.1, 8.1.

## Layer 9: Arithmetic geometric prices

### 9.0 Profiles and the height property

Define:

- *Profiles.* A profile assigns a real ρ(T) ≥ 0 to every placed tensor T over ℂ with legs in ℝ² and a nonempty finite index set, with ρ(0) = 0, ρ(U) ≤ ρ(T) when U is a restriction of T, ρ(T ⊗ U) = ρ(T)·ρ(U), and the weak sum law: for every finite s ⊂ ℝ² some c ≥ 0 has, for all tensors T_j, j in a finite nonempty set J, of one placement with legs in s, ρ(Σ_j T_j) ≤ ρ(T_j)·2^(c·log₂ #J) for some j. Its overhead on a finite s ⊂ ℝ² is log₂ ρ(Δ_s(2)). It is good when its overhead on {a, b} is at most ‖a − b‖ for all a, b ∈ ℝ², and tight when it equals ‖a − b‖. It is conic when log₂ ρ(T placed by a·x + b·y) ≤ a·log₂ ρ(T placed by x) + b·log₂ ρ(T placed by y) for every T, all placements x and y of its sites in ℝ² and all reals a, b ≥ 0, with log₂ 0 = −∞ and 0·(−∞) = 0, so that the inequality holds trivially at T = 0.
- *Prices as profiles.* For a dual-test price p on ℝ² over a field, ρ_p(T) = 2^(p(T)) for T ≠ 0 and ρ_p(0) = 0. For a function H with values in ℝ ∪ {−∞}, 2^H is read with 2^(−∞) = 0.
- *The height property.* Let K ⊆ ℂ be a number field. A function f ≥ 0 on placed tensors over K in ℝ² has the height property over K when the following holds. Let T be a nonzero integral tensor over K placed in ℝ², a_σ reals indexed by the embeddings σ : K → ℂ, and b and δ > 0 reals with Σ_σ (a_σ + b) < 0. Then it is false that, for all large n, both (i) for every σ some E over K has f(T^⊗n − E) ≤ 2^(−nδ)·f(T)^n and ‖σ(E)‖ ≤ 2^(n·a_σ), and (ii) some E over K has f(T^⊗n − E) ≤ 2^(−nδ)·f(T)^n, and 2^(−k)·E is integral at every place above 2 for an integer k with 2^(−k) ≤ 2^(nb). A function on placed tensors over ℂ is read on tensors over K through the inclusion. A function H with values in ℝ ∪ {−∞} has the height property when 2^H has it, and a dual-test price p when ρ_p has it. For a geometric price H over ℂ the property is the one stated in 9.1.
- *Square devices.* Let H be a dual-test price on ℝ² over a field K. For a map g of sets of sites, g_*x is the object x with its legs moved by g, and p∘g is the dual-test price x ↦ p(g_*x). An outline for H consists of a finite nonempty set B, a map b : B → ℝ² with two points of b(B) at distance 1, a neighbourhood U of H∘b in the dual-test prices on B, a real β ≥ 0 and an integer C ≥ 0. A device over B, for a finite nonempty set S of sites, consists of integers N, J ≥ 1, a finite set X of hidden sites, N·J maps t_i : S → X, the tiles, and a nonzero tensor Σ on B ⊔ X with entries 0 and 1, the scaffold. For a placement s : S → ℝ², an object T on S and a finite set L of objects on S, the device is good when:
  - (sparse) Σ has at most 2^(CJ) nonzero entries;
  - (lower) every dual-test price q on B ⊔ X whose restriction to B lies in U has J·(β + H(s_*T) − 1) ≤ q(Σ) + Σ_i q((t_i)_*T);
  - (upper) for every map f of B to a finite set B′ and every dual-test price p on B′ with p∘f ∈ U, some dual-test price q′ on B′ ⊔ X that restricts to p on B′ has, for q = q′∘(f ⊔ id), q(Σ) ≤ J·(β + 1) and reals e_i ≥ 0 with Σ_i e_i ≤ N·J and N·q((t_i)_*W) ≤ H(s_*W) + e_i for every tile and every W ∈ L;
  - (rough) for every map f of B to a set B′ and every dual-test price p on B′, some such q′ has q(Σ) ≤ C·J·w_p(f(B)) and q((t_i)_*W) = 0 for every tile and every W.

  H has square devices when for all S, s, T and L some outline has good devices with arbitrarily large N.

Prove:

- (a) *Prices and profiles.* For a dual-test price p on ℝ² over ℂ, ρ_p is a profile with overhead w_p(s) on every finite s. For a tight conic profile ρ, log₂ ρ is a geometric price over ℂ (ArithmeticTensorPrices §8.5), and log₂ ρ ≤ UP_ℂ.
- (b) *Existence.* For every number field K and every embedding σ : K → ℂ there are a dual-test price H on ℝ² over K whose wire pseudometric is the Euclidean distance and which has square devices, and a tight conic profile ρ with ρ(σ(T)) = 2^(H(T)) for every nonzero placed tensor T over K in ℝ².
- (c) *The height property.* Let K ⊆ ℂ be a number field. A dual-test price H on ℝ² over K whose wire pseudometric is the Euclidean distance and which has square devices has the height property over K. So does every profile ρ with ρ(T) = 2^(H(T)) for every nonzero placed tensor T over K.

Locator: OAI26lib, Transcendence/Tensor/Flat/Profile.lean (Profile, overhead, Good, Tight, direct) and Flat/Upgrade.lean (Profile.Tight.overhead); Transcendence/PeriodRelations/Score/Sectors.lean (Conic); Transcendence/Schanuel/Cube/Basic.lean (Outline, Device, Good, Square, Amplification), Cube/Plane.lean, Cube/Scaffold.lean and Cube/Amplification.lean (of_estimates); Transcendence/Schanuel/TensorHeight/Defect.lean (PriceDefect, fence_of_no_discount), TensorHeight/Comparison.lean (Finance), TensorHeight/Amplification.lean (fence_square), TensorHeight/Plane.lean (fence_plane, height_of_fence) and TensorHeight/Existence.lean; Transcendence/Schanuel/ThermalPrice/Height.lean (Height); ExtendedRiemannHypothesis/Price/HeightProfile.lean.

*Needs:* 2.2, 6.2, 8.4; ArithmeticTensorPrices §§2.1–2.5, 8.1, 8.3–8.5; SpectralPointsOfPlacedTensors §§1.2, 1.4, 6.1, 6.5, 8.1.

Route:

1. (a) *ρ_p is a profile.* Nonnegativity, ρ_p(0) = 0, monotonicity and multiplicativity are laws of a dual-test price, a product with a zero tensor being zero. The weak sum law on s holds with c = w_p(s), by the sum bound of 8.4(a) applied to the nonzero summands, which form a nonempty family of at most #J tensors when the sum is nonzero (a zero sum satisfies the law, as ρ_p(0) = 0), and the overhead on s is log₂ ρ_p(Δ_s(2)) = w_p(s).
2. (a) *log₂ ρ is a geometric price.* Let ρ be tight and conic, and F = log₂ ρ. Tightness gives ρ(E_ab(2)) = 2^‖a − b‖ > 0, so ρ(1) = 1 by multiplicativity, and F ≥ F(1) = 0 on nonzero tensors, since every nonzero tensor restricts to 1. So F is a flexible price for the trivial absolute value: it is −∞ exactly at 0, additive under ⊗, invariant under nonzero scaling (cT and T restrict to each other) and monotone. For a block family on a finite s with overhead o > 0, ρ(Σ_i T_i)^(1/o) = Σ_i ρ(T_i)^(1/o), the exact direct-sum law at width o: the upper bound comes from the weak sum law applied to tensor powers and the lower bound from expanding tensor powers by types of words (library: direct); at overhead 0 the law is the maximum. A tight profile has overhead V₁(s) on every finite s (library: Profile.Tight.overhead). The proof there relays powers of labels by kernels with integer entries, which a good profile prices at most at their upper price; the basic step adds one site to a label and splits off one wire, at the half-perimeter width of three sites (SpectralPointsOfPlacedTensors §6.5), and widths are compared with V₁ in the plane (SpectralPointsOfPlacedTensors §8.1). For the upper bound, adding a point of s that is at least as far from the origin as the points already added does not increase the overhead minus V₁, which is 0 on one point. For the lower bound, such steps add two far opposite points to the label on s, and the label is then restricted to the wire between them; this relays the label on s to a product of wires, whose value tightness fixes, at a cost of their total length minus V₁(s), up to any ε > 0 (library: Cap.ready, Ready.lower, Chain.upper). So F is a local price at V₁. The conic inequality with b = 0 gives F(T; a·x) ≤ a·F(T; x) for a > 0, and applied to 1/a the reverse. So F is a geometric price over ℂ, and F ≤ UP_ℂ by the API of 2.2.
3. (b) *A minimal price.* By 8.4(c) and (d), the dual-test prices on ℝ² over K whose wire pseudometric is the Euclidean distance form a nonempty compact set, and by Zorn's lemma it has a pointwise minimal element H. Dilating the placement by a > 0 and dividing by a maps this set to itself. With insertion (8.4(c)) and colocation (8.4(a)), a minimal element is homogeneous and convex in the placement (library: Cube/Plane.lean, with Cube/Geodesic.lean).
4. (b) *The profile.* Change the field along σ by 8.4(c) and take a minimal element among the dual-test prices over ℂ that extend H in this way; it is again homogeneous and convex, so ρ = ρ_(H_ℂ) is conic: for a homogeneous convex function, the value at a·x + b·y is (a + b) times the value at the convex combination, which is at most a times the value at x plus b times the value at y. On the label Δ_(a,b)(2) = E_ab(2) the overhead is ‖a − b‖, so ρ is tight, and ρ(σ(T)) = 2^(H(T)) for nonzero T.
5. (b) *Square devices.* For s, T and L, a good device is obtained from a challenge on a cubical grid of hidden sites, which is won with motion and colocation (8.4(a)), the chord inequality in a CAT(0) realisation of the Euclidean pseudometric (6.2) and a sparse scaffold with entries 0 and 1 (library: reduction in Cube/Plane.lean, wins in Cube/Amplification.lean, the scaffold of Cube/Scaffold.lean).
6. (c) *A discounted tile.* Suppose the height property fails for H at T, first on a finite set of sites. For large n each local condition, at an embedding σ or at the places above 2, splits T^⊗n into T^⊗n − E and E with the local bounds of (i) and (ii), and Σ_σ (a_σ + b) < 0. With the sum bound of 8.4(a) and the heights and small scalars of ArithmeticTensorPrices §§2.1–2.5, this gives a discounted tile: T^⊗n with the pieces and the shared bit as tests, such that every family of prices bounded by multiples of H on the tests, up to errors, is bounded on the powers of T^⊗n by the same multiples of H(T^⊗n) − 20, up to twice the errors (library: PriceDefect, fence_of_no_discount).
7. (c) *Amplification.* Take square devices for the tile and its pieces. The unit pair of the outline has wire price 1, as d_H is the Euclidean distance, and with U this gives finite menus of objects with a fixed price gap (library: coupons). In a good device with N large, (lower) bounds the scaffold times the placed tiles from below, and (upper) prices each placed tile within the discount; the sparse scaffold costs at most C·J bits, and the errors average at most 1. The discount on N·J tiles then outweighs the scaffold, so the menus are financed at every map of B, which gives a transaction across the gap and a price inequality that contradicts it (library: grid_finance, Finance.tx, Price.pay_tx).
8. (c) *The plane and the profile.* The property on every finite set of sites gives it on ℝ², since a tensor has finitely many sites (library: fence_plane). If ρ(T) = 2^(H(T)) for nonzero T over K, then ρ = ρ_H on tensors over K, so ρ has the property; the library states it with natural logarithms and e in place of 2, which rescales a_σ, b and δ by one positive factor (library: height_of_fence).

Route detail: (a) is written here, with the exact direct-sum law a theorem of Flat/Profile.lean and the overhead identity a theorem of Flat/Upgrade.lean. Steps 3–5 of (b) are theorems of Cube/Plane.lean, Cube/Scaffold.lean and Cube/Amplification.lean. Steps 6–8 of (c) are theorems of TensorHeight/Defect.lean, TensorHeight/Amplification.lean and TensorHeight/Plane.lean.

**Checks.**

- *Overhead on three points.* For the three corners (0, 0), (1, 0), (0, 1) of the unit square, a tight profile has overhead V₁ = (1 + 1 + √2)/2 ≈ 1.707 on them, between the largest pair distance √2 ≈ 1.414 and the sum 2 of the two distances from (0, 0).
- *Conic on a wire.* Let ρ be tight and T = E_ab(2), with placements x and y of a and b such that x(a) − x(b) = (1, 0) and y(a) − y(b) = (0, 1). Then log₂ ρ(T) is the distance of the two legs: 1 at x, 1 at y, and ‖(2, 3)‖ = √13 ≈ 3.606 at 2·x + 3·y, which is at most 2·1 + 3·1 = 5, as the conic inequality requires.
- *Base of the logarithms.* Writing e^(n·a_σ), e^(nb) and e^(−nδ) for the powers of 2 in (i) and (ii) is the same as replacing a_σ, b and δ by (log₂ e)·a_σ, (log₂ e)·b and (log₂ e)·δ. This keeps δ > 0 and Σ_σ (a_σ + b) < 0, so the property in natural units is the same property; a rate of −1 nat is −1.443 bits.

### 9.1 A height obstruction

Prove: for every number field K ⊆ ℂ there is a geometric price H over ℂ with the following property. Let T be a nonzero integral tensor over K placed in ℝ², a_σ reals indexed by the embeddings σ : K → ℂ, and b and δ > 0 reals with Σ_σ (a_σ + b) < 0. Then it is false that, for all large n, both of the following hold:

- for every σ some E over K has H(T^⊗n − E) ≤ n(H(T) − δ) and ‖σ(E)‖ ≤ 2^(n·a_σ);
- some E over K has H(T^⊗n − E) ≤ n(H(T) − δ), and 2^(−k)·E is integral at every place above 2 for an integer k with 2^(−k) ≤ 2^(nb).

Locator: OAI26lib, Transcendence/Schanuel/TensorHeight/Obstruction.lean (HeightObstruction) and Transcendence/Schanuel/ThermalPrice/Height.lean (Height, DyadicNormBound), with Transcendence/Schanuel/TensorPrice and Transcendence/Schanuel/Cube. The assembly is Price.Height.heightObstruction in ExtendedRiemannHypothesis/Price/TensorHeight.lean, and the passage from a profile to a price is ExtendedRiemannHypothesis/Price/HeightProfile.lean. ACT Lemma A.6 (p. 12) is a manuscript estimate of this kind; it is not used. Lean: `exists_isGeometricPrice_hasHeightProperty`, for a number field K with an embedding σ : K → ℂ, with the property as `HasHeightProperty` σ. There 2^(−k)·E is integral at every place above 2 exactly when d·2^(−k)·E is integral for some odd integer d.

*Needs:* 8.4, 9.0; ArithmeticTensorPrices §§2.1, 8.5.

Route:

1. *A profile.* By 9.0(b), with σ the inclusion of K, there are a dual-test price H_K on ℝ² over K with the Euclidean distance as wire pseudometric and with square devices, and a tight conic profile ρ with ρ(T) = 2^(H_K(T)) for every nonzero placed tensor T over K. By 9.0(c), ρ has the height property over K.
2. *The price.* H = log₂ ρ is a geometric price over ℂ by 9.0(a). On tensors over K, 2^H = ρ, so H has the height property over K, which is the property claimed.

Units. The library states the property in natural units. Scaling a_σ, b and δ by one positive factor preserves the condition Σ_σ (a_σ + b) < 0, so the statement in bits is equivalent (third Check of 9.0).

Generality. HeightObstruction is stated in the library for the number fields K ⊆ ℂ that contain i, and the statement for every K follows from that form: the property over L = K(i) gives it over K, for the same H. Let T be a nonzero integral tensor over K, with reals a_σ, b and δ as above, and suppose both conditions hold for all large n. Put a′_ρ = a_(ρ restricted to K) for the embeddings ρ : L → ℂ, and keep b and δ. T is a nonzero integral tensor over L. Each σ has [L : K] extensions ρ, so Σ_ρ (a′_ρ + b) = [L : K]·Σ_σ (a_σ + b) < 0. The tensors E over K that witness the two conditions over K witness them over L: H(T^⊗n − E) is unchanged, ‖ρ(E)‖ = ‖σ(E)‖ for σ the restriction of ρ, and an element of K integral at every place of K above 2 is integral at every place of L above 2. This contradicts the property over L.

Route detail: in full, given 8.4 and 9.0.

**Checks.**

- *One point.* With all legs at one point, H(T^⊗n − E) ≤ −nδ forces E = T^⊗n, since H ≥ 0 on nonzero tensors there. Take T = x, a nonzero algebraic integer. The conditions say log₂|σ(x)| ≤ a_σ for every σ, and x^n ∈ 2^k·O_K at the places above 2 with k ≥ −nb. Then log₂|N(x)| = Σ_σ log₂|σ(x)| ≤ Σ_σ a_σ, while N(x)^n is divisible by 2^(k[K:ℚ]), so log₂|N(x)| ≥ −b·[K:ℚ]. Together Σ_σ (a_σ + b) ≥ 0. That is the product formula for one nonzero entry.
- *Natural units.* e^(n·a) = 2^(n·a·log₂ e), so a rate of −1 nat is −1.443 bits.

### 9.2 Arithmetic geometric prices

Prove:

- (a) For every number field K and every embedding σ : K → ℂ there is a geometric price H over K that has the archimedean obstruction at all rates, and so at natural rates. It also satisfies H(T) ≤ UP_ℂ(σ(T)) for every nonzero placed tensor T over K, hence H ≤ UP_K.
- (b) For every number field K, one geometric price H over K has all of the following together: the obstruction at natural rates, the height inequality, H ≤ UP_K and H ≤ UP_ℂ on nonzero tensors with entries in ℤ, the product formula at the identity, placewise choice (3.1) and residue recovery (3.3).
- (c) Every field A of characteristic 0 algebraic over ℚ carries one geometric price with the product formula at every embedding of a number field into A. For algebraically closed A, the conclusion of 4.3 holds. Neither the obstruction nor the height inequality is claimed for this price.

Locator: OAI26lib, ExtendedRiemannHypothesis/Price/HeightProfile.lean (exists_of_heightObstruction) and Global.lean (Price.localProductFormula, ColdPrice.exists_pf), ABC/HeightPrice/Close.lean (HeightPrice.exists_price) and ABC/Cost/Main.lean (ABC.Cost.prices). ACT Theorem A.1 (p. 6) claims functionals of this kind in a measure form; it is not used. Lean: `exists_isGeometricPrice_hasArchObstruction` states (a). (b) as a whole is not stated, since residue recovery is not (Conventions, "Formal statements"). The first sentence of (c) is not restated, being a composition of stated theorems: for each number field K ⊆ ℂ, `exists_isGeometricPrice_hasArchObstruction` at the inclusion of K, `IsLocalPrice.heightInequality_of_hasArchObstruction` and `IsGeometricPrice.productFormulaAt` give the hypothesis of `exists_isGeometricPrice_forall_productFormulaAt`, whose conclusion it is. The second sentence of (c), the conclusion of 4.3, is not stated, as 4.3 is not.

*Needs:* 2.1, 2.2, 2.4(a), 3.1, 3.3, 4.3, 9.1; ArithmeticTensorPrices §§8.5, 9.2, 11.1.

Route:

1. (a) Let H be the price of 9.1 for the number field σ(K) ⊆ ℂ, read on tensors over K through σ. It is a geometric price over K.
2. *Obstruction.* Suppose the obstruction at rates (α, γ) fails at T: for every n, T^⊗n = E + Z with ‖E‖_w ≤ 2^(−αn) at every infinite place and H(Z) ≤ n(H(T) − γ). Apply 9.1 to σ(T), with a_τ = −α for every embedding τ of σ(K) into ℂ, b = 0 and δ = γ; the norms at the infinite places of K are those at these embeddings. The first condition of 9.1 holds with σ(E), and the second with E = σ(T)^⊗n and k = 0. As Σ_τ(a_τ + b) = −α·[σ(K):ℚ] = −α·[K:ℚ] < 0, this contradicts 9.1.
3. *Upper price.* A geometric price over ℂ is at most UP_ℂ, by the API of 2.2. Then UP_ℂ(σT) ≤ UP_K(T) (Conventions).
4. (b) Take the H of (a) for any embedding. 2.1 gives the height inequality, and 2.2 the product formula, since H ≤ UP_ℂ on integer tensors. 3.1 gives placewise choice, and 3.3 residue recovery.
5. (c) By (b) the hypothesis of 2.4(a) holds with geometric prices; then apply 4.3.

Route detail: in full, given 9.1, 2.1–2.4, 3.1, 3.3 and 4.3.

**Checks.**

- *The W-tensor.* Take V = e₁⊗e₁⊗e₂ + e₁⊗e₂⊗e₁ + e₂⊗e₁⊗e₁ on three points over ℚ. For ε ≠ 0, U_ε = ((e₁ + εe₂)^⊗3 − e₁^⊗3)/ε = V + ε·V′ + ε²·e₂^⊗3, with V′ = e₁⊗e₂⊗e₂ + e₂⊗e₁⊗e₂ + e₂⊗e₂⊗e₁. U_ε is a sum of two simple tensors with independent factors, so U_ε ≈ ⟨2⟩. If H(V) > H(⟨2⟩), choose k with k·(H(V) − H(⟨2⟩)) ≥ log₂ e and test the obstruction at T = V^⊗k with Z = U_ε^⊗kn, of price kn·H(⟨2⟩) ≤ n(H(T) − log₂ e). The Euclidean norm is multiplicative under ⊗, ‖V‖ = √3 and ‖U_ε − V‖ ≤ ε·(√3 + 1). So for ε ≤ 1/4 the error V^⊗kn − U_ε^⊗kn has norm at most kn·ε·(√3 + 1)·2.42^(kn−1) ≤ kn·ε·4^(kn). For a rational ε ≤ e^(−n)·4^(−kn)/(kn) this is at most e^(−n) = 2^(−n·log₂ e). So the obstruction at natural rates forces H(V) ≤ H(⟨2⟩), which is V₁ of the three points.
- *Two notions of upper price.* For T = I₂ at two points at distance 1, UP_ℂ(T) = UP_ℚ(T) = 1 and H(T) = 1, so the bound is attained.

### 9.3 Spectral points with non-tree wire pseudometrics

Prove:

- (a) Some spectral point on four parties over ℚ has a wire pseudometric that violates the four-point condition.
- (b) For every field A of characteristic 0 there is a price system on ℝ² over A (SpectralPointsOfPlacedTensors §5.1) whose wire pseudometric is the Euclidean distance and whose shared-bit price is V₁. On the corners of a unit square it gives a spectral point on four parties over A whose wire pseudometric is half the Euclidean distance. For a subfield of ℂ the restriction of the system over ℂ is such a system.
- (c) For every field A of characteristic 0 the crossing tensor has no cheap resolutions over A (SpectralPointsOfPlacedTensors §9.2).

Locator: elementary from earlier sections. OAI26 Theorem 1.1 (p. 2) claims (b) over every field and on every real Hilbert space, and its Theorem 1.2 (p. 3) claims spectral flats of every dimension over every field. They are unrefereed and not used. OAI26lib (folder lean/OAI/LinearAlgebra/SpectralBooks) proves statements that take a spectral flat as input, and none of them gives the existence of flats over every field. Lean: `exists_spectralPoint_not_treeLike` states (a), with spectral points as the members of `TauCeti.asymptoticSpectrum` for restriction, the wire pseudometric d_F(a, b) = log₂ F(E_ab(2)) of SpectralPointsOfPlacedTensors §9.2 and the violation at the crossing pairing, to which every violation reduces by relabelling the parties as in 8.2; `exists_priceSystem_sharedBitPrice_eq` states the first clause of (b), with `PriceSystem`, `PriceSystem.sharedBitPrice` and V₁ as `firstIntrinsicVolume`, and `not_hasCheapResolutions` states (c), with `HasCheapResolutions`.

*Needs:* 2.4(b), 5.3(b), 8.1, 9.1; SpectralPointsOfPlacedTensors §§2.2, 4.1–4.4, 5.1, 9.2; ArithmeticTensorPrices §9.3.

Route:

1. (a) Contrapose 5.3(b) with 8.1.
2. (b) 9.1 gives a geometric price over ℂ, and 2.4(b) one over A. ArithmeticTensorPrices §9.3(b)–(c) turns it into the price system. On the square, V₁ = 2, so H = 2·log₂ Φ and d_Φ(i, j) = ‖i − j‖/2 (ArithmeticTensorPrices §9.3(d)). For a subfield of ℂ, restrict the geometric price; this is again a geometric price.
3. (c) ArithmeticTensorPrices §9.3(d) over A; over ℚ also from (a) and SpectralPointsOfPlacedTensors §9.2.

Not claimed: (b) and (c) in positive characteristic.

Route detail: in full, given 2.4, 5.3, 8.1 and 9.1.

**Checks.**

- *Half the Euclidean distance.* On the unit square d_Φ(1, 3) + d_Φ(2, 4) = √2 ≈ 1.414 > 1 = d_Φ(1, 2) + d_Φ(3, 4) = d_Φ(2, 3) + d_Φ(1, 4).
- *Shared-bit price.* For the three corners 1, 2, 3 of the unit square, V₁ is half the perimeter of the triangle, (1 + 1 + √2)/2 ≈ 1.707, which is the price of the label Δ_(1,2,3)(2).

### Examples

The scalar case of the height obstruction; the W-tensor on three points; the unit square; a wire under a conic profile.

### Dependencies

9.0 uses 2.2, 6.2, 8.4, ArithmeticTensorPrices §§2.1–2.5, 8.1, 8.3–8.5 and SpectralPointsOfPlacedTensors §§1.2, 1.4, 6.1, 6.5, 8.1. 9.1 uses 8.4, 9.0 and ArithmeticTensorPrices §§2.1, 8.5. 9.2 uses 2.1, 2.2, 2.4, 3.1, 3.3, 4.3, 9.1 and ArithmeticTensorPrices §§8.5, 9.2, 11.1. 9.3 uses 2.4, 5.3, 8.1, 9.1, SpectralPointsOfPlacedTensors §§2.2, 4.1–4.4, 5.1, 9.2 and ArithmeticTensorPrices §9.3.

## Downstream consumers

- *Later roadmaps on one arithmetic price.* They can cite Layers 2–4 and 9.
- *A continuation of SpectralPointsOfPlacedTensors* on insertion of a party, curvature of price spaces and CAT(0) extensions of price systems can cite 6.1 and 6.2 from here instead of restating them.
- *Existing roadmaps that could cite this one*:
  - AsymptoticSpectra next to 1.2 and Layer 3: 5.3(b) and 9.3;
  - SpectralPointsOfPlacedTensors next to 9.2: 9.3(c), which settles which side of its criterion holds over fields of characteristic 0;
  - ArithmeticTensorPrices next to 9.3(d) and Layers 11–12: 9.2, which makes its statements about geometric prices non-vacuous;
  - CATZeroSpaces after 6.2: 6.2;
  - GlobalNumberFields Layer 0: Layer 2 and 9.2, which reduce to the product formula with all legs at one point.

## Scope and ownership

This roadmap owns:

- local prices in the placement and residue prices (Layer 1);
- the implications among the arithmetic predicates of one price, their transport between fields, and the transfer of geometric prices to fields of characteristic 0 (Layer 2);
- placewise choice, one-sided prices, residue recovery and means of samples (Layers 3–4);
- transitivity of ⪯₂, modular functionals with their duality, and the crossing rule on four parties against modular functionals and spectral points (Layer 5);
- the wire laws and the tensor-free metric theorem (Layer 6), which no other roadmap states. SpectralPointsOfPlacedTensors lists convexity of prices along segments, the shifted crossing decomposition and the tensor-free metric theorem as owned by no roadmap, for an extension of its own; they are owned here, and such an extension cites 6.1 and 6.2;
- wires from grids of triangle labels and the robust two-error bound (Layer 7);
- trajectory functionals (5.4), dual-test prices with their laws, separation, compactness and change of field (8.4), and profiles, square devices and the height property (9.0);
- the existence statements of Layers 8 and 9.

Not restated here:

- everything ArithmeticTensorPrices and SpectralPointsOfPlacedTensors own;
- Strassen's duality theorem (AsymptoticSpectra §1.2);
- the CN inequality, Busemann convexity in CAT(0) spaces and the CAT(0) characterisation of inner product spaces (CATZeroSpaces §§1.1, 2.1, 6.2);
- places, local degrees and absolute values above a place (GlobalNumberFields Layer 0, SubspaceTheorem §0.1).

Not in this roadmap, and owned by no roadmap:

- the one-step transfer criterion and the sharp entropy form of the two-error bound (ATG Theorem 8.1 is such a form, conditional);
- point counts of adelic balls;
- archimedean local functionals and pressures of graded arrays;
- tree decompositions under the crossing rule;
- insertion of a party on a segment for the prices and price systems of SpectralPointsOfPlacedTensors (insertion is proved here only for trajectory functionals, 5.4, and dual-test prices, 8.4), and the curvature of price spaces beyond 6.1–6.2, with geodesic and CAT(0) extensions of price systems;
- the extension of modular functionals to modular prices (5.2) and the duality against modular prices;
- the upper-price hypothesis of 2.2 over K or ℚ instead of ℂ;
- Gauss extensions in positive characteristic (4.2) and the general-width form of 3.1;
- geometric prices and the crossing tensor in positive characteristic (9.3).

ArithmeticTensorPrices lists as treated in this roadmap, and each is treated in the section named: wires extracted from grids of triangle labels (7.1); the multiplicity obstruction (8.3(b)); transitivity and duality of ⪯₂ (5.1, 5.2); the crossing rule on four sites (5.3, 5.4(e)); block discounts on more than two points (7.2, 8.2(c)); convexity and translation invariance of geometric prices (1.1, 1.2); the implications among the predicates of its Layers 11 and 12 (2.1, 2.2); residue prices (1.3, 2.3(b)); field change (2.3, 2.4); and dual-test prices (8.4). ArithmeticTensorPrices names the crossing rule against modular prices; here it is stated against modular functionals and spectral points over ℚ (5.3), not against the modular prices of ArithmeticTensorPrices §4.2, because the separating functional of 5.2 is defined only on tensors with entries 0 and 1 and whether every modular functional extends to a modular price is open (5.2). ArithmeticTensorPrices lists tree decompositions under the crossing rule and point counts of adelic balls as owned by no roadmap, as the list above does.

Nearby objects. The four-point condition is that of SpectralPointsOfPlacedTensors §9.2, for the wire pseudometric of four parties. ContinuumRandomTrees §1.3 states it for metric spaces and relates it to real trees. Here it is applied to functions of pairs on a finite set that need not come from a metric space (`IsTreeLike`), and nothing of ContinuumRandomTrees is restated. Means on a set (4.1) are the normalised positive linear functionals on its bounded functions; AmenableGroups §§1.3 and 2.1 treat means on topological and discrete groups, and invariant means, and nothing of AmenableGroups is restated or used here. Busemann convexity of CAT(0) spaces is CATZeroSpaces §2.1, for geodesic segments. 6.1 states the discrete form for a function of pairs, with the points at a fraction of the way given by the values of the function (`IsBusemannConvex`), and 6.2 uses CATZeroSpaces §2.1 itself.

No overlap: ArithmeticTensorPrices proves the archimedean obstruction, the height inequality and the product formula only on matrices, diagonal tensors and cut prices (its 11.2–11.3, 12.2), and constructs no geometric price. Here they are related for every price and realised by one geometric price over every number field.

## Exact supplier contracts

### From Mathlib

- `exists_extension_of_le_sublinear` (`Mathlib/Analysis/Convex/Cone/Extension.lean`) and `LinearPMap` (`Mathlib/LinearAlgebra/LinearPMap.lean`): extension of a partially defined linear functional dominated by a sublinear one, the route of 4.1. `riesz_extension`, in the same file, is the extension of a functional nonnegative on a cone through which OAI26lib proves 4.1 (its Locator); the route does not use it.
- `InnerProductSpace.ofNorm` (`Mathlib/Analysis/InnerProductSpace/OfNorm.lean`): the Jordan–von Neumann theorem (6.2).
- `Ultrafilter` (`Mathlib/Order/Filter/Ultrafilter/Defs.lean`) and limits along it (2.4, 6.2).
- `Polynomial.gaussNorm`, `Polynomial.gaussNorm_mul` and `Polynomial.gaussNorm_isAbsoluteValue` (`Mathlib/RingTheory/Polynomial/GaussNorm.lean`): Gauss norms; for a nonarchimedean absolute value and radius c > 0 the Gauss norm on polynomials in one variable is multiplicative and an absolute value (4.2).
- `AbsoluteValue`, `IsNonarchimedean`, `EuclideanSpace`, `GaussianInt`: the carriers of ArithmeticTensorPrices.
- `Equiv.addRight`, `LinearEquiv.smulOfNeZero`, `NumberField.InfinitePlace`, `IsDedekindDomain.HeightOneSpectrum` and `ringChar`: translations and dilations of the sites, the infinite and the finite places of a number field, and the residue characteristic of a finite place, in the Lean statements (Conventions, "Formal statements").

### From Tau Ceti

- `TauCeti.CoordTensor` and `TauCeti.CoordTensor.restrictLE` (`TauCeti/LinearAlgebra/CoordTensor/Basic.lean`) and `TauCeti.asymptoticSpectrum` (`TauCeti/Algebra/Order/AsymptoticSpectrum/Spectrum.lean`): the tensors, restriction and spectral points of the suppliers (Conventions, "Formal statements"; 9.3(a)).
- `TauCeti.softMaximum` (`TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.lean`): soft maxima, through ArithmeticTensorPrices §8.1.
- `TauCeti.CoordTensor.tensorRank` (`TauCeti/LinearAlgebra/CoordTensor/Basic.lean`): tensor rank (2.4).
- `Matrix.kroneckerPi` (`TauCeti/LinearAlgebra/Matrix/Kronecker/Pi.lean`): the Kronecker product of one matrix per party, through which restrictions act (Conventions, "Formal statements").
- `TauCeti.GlobalNumberFields.Place` and `TauCeti.GlobalNumberFields.normAbs` (`TauCeti/NumberTheory/NumberField/Global/Places/Basic.lean`): the places of a number field, finite and infinite, and the degree-normalised absolute values |·|_v^(n_v) at them (Conventions, "Formal statements").
- `TauCeti.intrinsicVolume` (`TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.lean`): intrinsic volumes, through V₁ of SpectralPointsOfPlacedTensors §8.1.
- `TauCeti.IsCATZeroSpace` (`TauCeti/Topology/MetricSpace/CATZero.lean`) and `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace` (`TauCeti/Topology/MetricSpace/CATZero/Geodesic.lean`): CAT(0) spaces and Busemann convexity (6.2).

### From TauCetiRoadmap.ArithmeticTensorPrices

- 1.1–1.5 transference and mesh separation (8.3, 8.4); 2.1–2.5 places, heights, small scalars and adelic covering (Layer 2, 3.1, 9.0, 9.1); 3.1 and 3.3 P-closeness and ranks under two errors (Layers 5, 7, 8.1, 8.4); 4.1–4.2 ⪯₂ and modular prices (Layer 5); 5.1–5.3 the crossing rule and its odd-inverse device (5.1, 5.3, 8.1); 6.1–6.2 tables and trimming, 7.1–7.3 block discounts (7.2, 8.2); 8.1–8.5 soft maxima, block families, flexible, local and geometric prices; 9.1–9.3 their laws; 10.2 forced values (Checks of 1.3); 11.1 the predicates; 12.1 and 12.3 samples, the product formula and places without a close sample.

### From TauCetiRoadmap.SpectralPointsOfPlacedTensors

- 1.1, 1.3 the grouping of legs and placed tensors (Conventions); 1.2, 1.4 labels, wires and the restriction calculus; 2.2 strict comparison (5.3, 9.3); 3.1 the span lemma (8.3); 4.1–4.4 prices and the normalisation lemma (5.2, 6.1, 9.3); 5.1 price systems (6.1, 9.3); 6.1–6.5 wire systems, the upper price and half-perimeter widths (2.2, Layer 7, 8.2–8.4, 9.0); 8.1 V₁ (1.2, 8.4, 9.0); 9.1–9.3 the crossing tensor, the four-point criterion and three sites (5.3, 8.1, 8.2, 9.3).

### From TauCetiRoadmap.AsymptoticSpectra

- 1.2 the duality theorem (5.3); 3.1 coordinate tensors, restriction and tensor rank (2.4, 5.3).

### From TauCetiRoadmap.CATZeroSpaces

- 1.1 the CN inequality, 2.1 Busemann convexity, 6.2 normed CAT(0) spaces are inner product spaces (6.2).

### From TauCetiRoadmap.GlobalNumberFields

- Layer 0: places and the functoriality of local absolute values under finite extensions, with local degrees (2.3).

### From TauCetiRoadmap.SubspaceTheorem

- 0.1: absolute values above a place of a number field (2.3).

## References

- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI, commit d8a83e9, 2026. Machine-written, unrefereed, Apache-2.0. Module paths per section.
- [ATG] OpenAI, *Arithmetic tensor geometry*, preprint, 11 December 2026. Lemma 5.2 (p. 12), Theorem 8.1 (p. 27). Unrefereed. Lemma 5.2 states 5.1, whose route is written here and does not rest on it; Theorem 8.1 is an analogue only.
- [ACT] OpenAI, *Adelic comparison for tensors and Hodge filtrations*, preprint, 11 December 2026. Theorem A.1 (p. 6), Lemma A.6 (p. 12). Unrefereed; analogues only.
- [OAI26] OpenAI, *Euclidean geometry in the asymptotic spectrum of tensors*, preprint, 24 November 2026. Theorem 1.1 (p. 2), Theorem 1.2 (p. 3), Corollary 3.4 (p. 15), Theorem 4.1 (p. 16), Lemma 4.2 (pp. 19–20). Unrefereed; analogues only.
- [FritzVS2] T. Fritz, *Abstract Vergleichsstellensätze for preordered semifields and semirings II*, arXiv:2112.05949v5. Theorem 2.4 (p. 10). Lead for 5.2.
