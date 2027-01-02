# Roadmap: elliptic curve environments

**Summary.** The programme this roadmap serves ends in three results that a machine-written source collection (a manuscript on the Birch and Swinnerton-Dyer conjecture and its formal library) reaches from named inputs: for an elliptic curve over ℚ, every zero of its completed L-function lies on the line Re s = 1 (ZerosOfEllipticLFunctions) and its rank equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). All three pass through the collection's presentation of an elliptic curve y² = x³ + ax + b (a, b ∈ ℤ, 4a³ + 27b² ≠ 0) on the real torus, which this roadmap and its Parts II and III (EllipticCurveEnvironmentsPartII, EllipticCurveEnvironmentsPartIII) state; the collection's proof of the arithmetic joint statement of RankAndOrderOfVanishing takes the statement made here that *environments exist* as a hypothesis. This part proves none of the three results.

The roadmap works on T² = (ℝ/ℤ)² and its cover ℝ², with a Hamel projection β of ℝ² onto ℚ² and the phase φ(x, y) = exp(πi·area(βx, βy)); every statement with a route holds for every β. Over *theta data* (τ in the upper half-plane, a scale s ≠ 0 and a gauge, an arbitrary bicharacter of T²) it defines a normalisation σ of Jacobi's θ₁ on ℝ², its translates ψ_z and the spaces S(d, z) of *theta sections* of degree d and label z; then coordinates x, y and a periodic zeta function ζ on T², theta models, metrics at the places of ℂ, bases, adequate fields of division points, environments and jobs. The headline theorems:

- For n ≥ 1, the Weil pairing χ_n of the n-torsion G_n of T² is an alternating nondegenerate bicharacter with values in the n-th roots of unity, χ_n([(i/n, j/n)], [(k/n, l/n)]) = e((jk − il)/n) with e(w) = exp(2πiw); it is the analytic Weil pairing of ℂ/(ℤ + ℤτ).
- *Factorisation.* A nonzero theta section of degree d and label z has d = n ∈ ℕ and equals c·φ(l, ·)²·ψ_(a_1)⋯ψ_(a_n) with c ≠ 0, l ∈ ℤ² and l + a_1 + ⋯ + a_n = z; for d ∈ ℕ, S(d, z) is isomorphic to the classical theta functions of level d on ℂ/(ℤ + ℤτ) with characteristics (d/2 + v(z), d/2 − u(z)).
- *Theta models.* If a, b ∈ ℤ and 4a³ + 27b² ≠ 0, some theta data with trivial gauge fit (a, b), and for theta data that fit (a, b), 0 ↦ O, P ↦ (x(P), y(P)) is a group isomorphism of T² onto the complex points of y² = x³ + ax + b; in a theta model, ζ(g·P) = g(ζ(P)) for every automorphism g of ℂ and every torsion point P.
- *Bases have rank.* In a base of rank r, the seed points have rational coordinates and embed in the rational points of y² = x³ + ax + b, which therefore contain r ℤ-linearly independent points.

The existence of environments is stated exactly, as a proposition, with no route.

SpecialFunctionsTheta supplies Jacobi's θ₁; EllipticFunctionsLiouvilleTheory supplies Weierstrass's ζ and the chord law with a ζ-slope, tangent case included, which the coordinates on T² use; ModularCurvesPartII and ModularForms supply the lattice Weierstrass model, the uniformisation and the analytic Weil pairing; DeligneWeightsAndPurity supplies the extension of embeddings of countable fields, which gives the isomorphisms ℂ ≅ ℂ_p.

Below, Layer 1 states the torus, the phase and the Weil pairing; Layer 2 theta data and theta sections; Layer 3 the coordinates on T² and the theta model; Layer 4 places, metrized theta models, bases, environments and the existence statement.

## Conventions

- **Numbering.** The other parts of the family and the roadmaps that use this one cite its sections as §1–§14 with their clause letters. Here the minor id is that number and the major id the layer: §§1–3 are 1.1–1.3, §§4–7 are 2.4–2.7, §§8–10 are 3.8–3.10 and §§11–14 are 4.11–4.14, so that "§n(x)" in the family's numbering is clause (x) of the section whose minor id is n (§10(d) is 3.10(d)). Clauses this roadmap adds take the next free letter of their section: 1.3(d), 2.7(d), 3.9(e), 3.9(f), 4.11(d), 4.12(a) and 4.14(e). The family's §15, a comparison with the manuscript, is the section "Relation to the manuscript" after Layer 4.
- **Points and the torus.** Points of ℝ² are z = (u, v), with u = u(z), v = v(z), |z| = max(|u|, |v|) and area(z, w) = u(z)v(w) − v(z)u(w) (`planeArea`). T² = (ℝ/ℤ)² is the square of Mathlib's `UnitAddCircle` (`RealTorus`); [z] is the class of z (`torusProj`); |P| for P ∈ T² is the norm of Mathlib's product of circles, the larger of the distances of the two coordinates to ℤ, so |P| ≤ 1/2; P̃ is the lift of P in [−1/2, 1/2)² (`torusLift`, through Mathlib `AddCircle.equivIco`), with |P̃| = |P|.
- **Lattices and Weierstrass functions.** ℍ is the upper half-plane; for τ ∈ ℍ, Λ_τ = ℤτ + ℤ is the lattice of Tau Ceti's period pair `UpperHalfPlane.periodPair` (τ, 1), and ℘_τ, ℘′_τ, g₂(τ), g₃(τ) are Mathlib's `PeriodPair.weierstrassP`, `PeriodPair.derivWeierstrassP`, `PeriodPair.g₂`, `PeriodPair.g₃` for it. Mathlib gives ℘ and ℘′ the value 0 at lattice points. For s ≠ 0, sΛ_τ is the scaled lattice. Tau Ceti's Weierstrass zeta function of a lattice Λ is `PeriodPair.weierstrassZeta`, written ζ_Λ.
- **Exponentials and primes.** e(w) = exp(2πiw). Primes are positive. (ρ/p) is the Legendre symbol.
- **The Hamel projection is a parameter.** Every definition from 1.3(b) on that involves the phase depends on a Hamel projection β (1.3(a)), fixed throughout and suppressed from the notation. Every statement with a route (status T1, and the clauses argued here) holds for every β: the routes use only the two defining properties of β. The existence statement 4.14(d) is a proposition attached to each β; the collection's term at EC/Existence.lean is about the one β the collection fixes by choice, and nothing in this roadmap supports the proposition at another β.
- **Choices as data.** Where the collection chooses an object once (the auxiliary torsion point of a job, the extensions of embeddings in 4.13(d)), this roadmap makes it a datum, or states the property for every admissible choice, so that no statement depends on how the choice was made.
- **Words with other meanings.** σ is the theta function of 2.5, and in 4.13(a) an automorphism of a field K is written h. θ(τ, w) is the theta function of 2.4(a), and θ_p the angle of 4.14(a). ζ is the periodic zeta function on T² (2.5), ζ_Λ Tau Ceti's Weierstrass zeta function. The coordinate functions x, y on T² are distinct from points x, y ∈ ℝ², which appear only in 2.5–2.7. d is the degree of a theta section in Layer 2, d = 3x² + a in 3.9(a), and d = ℓ^k for a job in 4.13. b is the integer coefficient of y² = x³ + ax + b, and the auxiliary torsion point of a job is written b_J. q is the frame bicharacter of 2.5, and Q = e(τ) is the nome in 2.4. A *level* is Γ_n of 4.12, and the main and full levels of 4.13 are numbers N′, N; neither is a level of cardinality. A *place* of ℂ (4.11(a)) is not a place of a number field. The *environment* of 4.13(c) is not the environment of ActivationOfProjectedProducts or of SimultaneousArithmeticRealization. "Perfect" for a bicharacter (1.2) means alternating and nondegenerate.
- **Names.** Theta data, theta section, theta model, metrized theta model, base, seed point, level, adequate field, environment, job and matching are names of the collection's own objects, defined where they first appear; where the manuscript has a name (grid, auxiliary torsion point, test prime), it leads.
- **Lean names.** The backticked names of this roadmap's own (`RealTorus`, `ThetaData.thetaSectionSpace`, `ThetaBase.rank_bound`, …) are the declarations of [Suggested.lean](Suggested.lean), in the namespace `TauCetiRoadmap.EllipticCurveEnvironments`, which states the headline theorems against the pinned Mathlib and Tau Ceti together with the definitions they need; there the Hamel projection is an explicit argument. Every other backticked name is a Mathlib or Tau Ceti declaration.
- **Sources and statuses.** OAI26BSD is the manuscript, cited by printed number and page, and serves only the comparison after Layer 4. OAI26lib is the collection's formal library at commit 25d68c0, cited by path and declaration name in plain type, with EC = lean/OAI/NumberTheory/RankCircuits/EC and TR = lean/OAI/NumberTheory/Transcendence/MixedTate/Elliptic; these are the library's names, not Lean names of this roadmap. Both are machine-written and unrefereed. Each section carries a status. *T1*: the route written is complete from Mathlib, Tau Ceti, the cited sections of other roadmaps and earlier sections; outside 2.4, the clauses marked *argued here* and the formula of 1.3(c), a T1 statement restates a declaration of the files at its locator that the collection's Lean development proves. *T3*: the statement is exact and no route is given; the only proof known to this roadmap is the collection's. A clause *argued here* is proved by the route written in this roadmap and has no counterpart in the collection's Lean.
- **Conventions with witnesses.**
  - *Orientation of area and the phase.* area((1, 0), (0, 1)) = 1, and since β fixes (1, 0) and (0, 1/2) (1.3(a)), φ((1, 0), (0, 1/2)) = exp(πi/2) = i, whatever β.
  - *Order of the arguments of χ_n.* χ₃([(1/3, 0)], [(0, 1/3)]) = e(−1/3) and χ₃([(0, 1/3)], [(1/3, 0)]) = e(1/3); the formula of 1.3(c) with (i, j, k, l) = (1, 0, 0, 1) gives e((0 − 1)/3).
  - *The sign on the period lattice.* ε(1, 0) = ε(0, 1) = ε(1, 1) = −1 and ε(2, 0) = 1; on ℤ², ε(a, b) = (−1)^(a + b + ab).
  - *The normalisation of θ.* θ′(τ, 0) = 1 and θ(τ, w + 1) = −θ(τ, w), while θ₁ itself has θ₁′(0|τ) = 2e(τ/8)∏_(n≥1)(1 − Qⁿ)³ with Q = e(τ), a value that varies with τ.
  - *Slopes.* On y² = x³ + 1 the point (2, 3) has tangent slope (3·2² + 0)/(2·3) = 2, and doubling gives (2² − 2·2, 2(2 − 0) − 3) = (0, 1).
  - *Traces count nonsingular points.* For y² = x³ + 1, tr(5) = 5 + 1 − 6 = 0 and tr(7) = 7 + 1 − 12 = −4; at p = 3, where the reduction (x + 1)³ = y² has the singular point (2, 0), tr(3) = 3 + 1 − 3 = 1, while a count of all projective points would give 0.
  - *Flipped primes.* −1 is not a square modulo 7, so for y² = x³ + 1 and ρ = −1 the prime 7 is flipped and 2√7·cos(θ_7 + π) = 4, the trace modulo 7 of y² = x³ − 1.

## Layer 1: the real torus

The torus T² carries the points of every curve of the later layers, and the Weil pairing of its grids is the pairing the collection uses on torsion points. This layer states the torus and its grids, bicharacters with their orthogonality, and the phase built from a Hamel projection, with the Weil pairing it induces on each grid.

### 1.1 The torus and its grids

(a) The projection z ↦ [z] (`torusProj`) is a surjective, open, continuous homomorphism ℝ² → T² (`RealTorus`), with |[z]| ≤ |z| and equality when |z| ≤ 1/2. [z] = 0 if and only if z ∈ ℤ², and then |z| ≥ 1 unless z = 0.

(b) For n ∈ ℕ the *grid* G_n is the kernel of multiplication by n on T². For n ≥ 1 the map (i, j) ↦ [(i/n, j/n)] is a group isomorphism (ℤ/n)² → G_n, so #G_n = n²; G_n ⊆ G_m when n divides m; and n·|P| ≥ 1 for every nonzero P ∈ G_n.

(c) For n ≥ 1 the point [(1/n, 0)] has order exactly n. T² is infinite, compact, connected and divisible.

(d) For n ∈ ℕ, z/n is scalar division by n when n ≥ 1, and z/0 = 0. For n ≥ 1, n(z/n) = z and (nz)/n = z; for all n, m ∈ ℕ, z/(nm) = (z/m)/n.

Route. (a) [z] = 0 exactly when both coordinates are integers; |[z]| is the larger of the two circle norms (Mathlib `AddCircle.norm_eq`), which equals |z| on [−1/2, 1/2]²; openness of the projection is that of each quotient map (Mathlib `QuotientAddGroup.isOpenMap_coe`). (b) Mathlib `ZMod.toAddCircle` is injective onto the n-torsion of ℝ/ℤ; for P ≠ 0 in G_n, nP̃ ∈ ℤ² ∖ 0, so n|P| = |nP̃| ≥ 1 by (a). (c) 1/n has order n in ℝ/ℤ; points of every finite order make T² infinite; compactness, connectedness and divisibility hold for ℝ/ℤ and pass to its square. (d) Scalar inversion gives the two cancellation laws when n ≠ 0, and the composition law holds for all n, m, zero included.

*Needs:* Mathlib `UnitAddCircle`, `AddCircle.norm_eq`, `AddCircle.equivIco`, `QuotientAddGroup.isOpenMap_coe`, `ZMod.toAddCircle`.

Locators: OAI26lib EC/Torus.lean (Z, Z.frac, Pt, pr, Pt.up, norm_pr, norm_pr_le, pr_eq_zero_iff, one_le_norm, isOpenMap_pr, grid, grid_mono, norm_grid, Grid.ofPair, Grid.card, exists_order).

*Status:* T1.

**Checks.**

- G₁ = {0}, while G₀ = T² is infinite: the finite description of (b) needs n ≥ 1.
- G₂ has the three nonzero points [(1/2, 0)], [(0, 1/2)], [(1/2, 1/2)], each of norm 1/2, so 2|P| = 1 and the bound of (b) is attained.
- For z = (0.7, 0.2), |[z]| = 0.3 < 0.7 = |z|: equality in (a) needs |z| ≤ 1/2.
- z/0 = 0 for every z, so 0·(z/0) = 0 ≠ z when z ≠ 0: the cancellation laws need n ≥ 1, while z/(0·m) = 0 = (z/m)/0 holds.

### 1.2 Bicharacters

Let A be an abelian group and M a commutative group with zero. A *bicharacter* B : A × A → M has nonzero values and is multiplicative in each variable. Then B(0, y) = B(x, 0) = 1, B(nx, y) = B(x, y)ⁿ = B(x, ny) for n ∈ ℤ, and finite sums in either variable go to products. B is *perfect* if B(x, x) = 1 for all x, so that B(x, y) = B(y, x)⁻¹, and x = 0 whenever B(x, y) = 1 for all y. For a finite set I, B^I(x, y) = ∏_(i∈I) B(x_i, y_i) is a bicharacter of A^I, perfect if B is. If A is finite and M is a field, a perfect B satisfies Σ_y B(x, y) = #A·[x = 0], Σ_x B(x, y) = #A·[y = 0] and Σ_t B(x, t)B(t, y) = #A·[x = y].

Route. Each B(x, ·) is a homomorphism A → M^×, trivial only for x = 0, and a nontrivial one sums to 0 (Mathlib `AddChar.sum_eq_ite`); B(x, t)B(t, y) = B(x − y, t) by alternation; B(x + y, x + y) = 1 gives B(x, y)B(y, x) = 1.

*Needs:* Mathlib `AddChar`, `AddChar.sum_eq_ite`, `Finset.prod`.

Locators: OAI26lib EC/Bichar.lean (Bichar, Bichar.zsmul_left, Bichar.sum_left, Bichar.Perfect, Bichar.Perfect.swap, Bichar.pi, Bichar.Perfect.pi, Bichar.Perfect.sum_row, Bichar.Perfect.sum_col, Bichar.Perfect.orthogonal). EC/Monomial.lean is a proof tactic for identities between monomials and states nothing of this roadmap.

*Status:* T1.

**Checks.**

- For A = {0}, each orthogonality sum has the single term 1 = #A.
- On A = (ℤ/2)², B((a, b), (c, d)) = (−1)^(ad − bc) is perfect, and Σ_y B((1, 0), y) = Σ_(c,d)(−1)^d = 0.
- On A = ℤ/3 with ω = e(1/3), B(x, y) = ω^(xy) is nondegenerate but B(1, 1) = ω ≠ 1, and Σ_t B(1, t)B(t, 1) = Σ_t ω^(2t) = 0 ≠ 3 = #A·[1 = 1]: the third relation needs alternation. The trivial bicharacter of ℤ/2 is alternating and degenerate, and Σ_y B(1, y) = 2 ≠ 0: the first relation needs nondegeneracy.

### 1.3 Hamel projections, the phase and the Weil pairing on grids

(a) A *Hamel projection* (`HamelProjection`) is an additive map β : ℝ² → ℝ² with β(l) = l for l ∈ ℤ² and, for each z, nβ(z) ∈ ℤ² for some n ≥ 1. One exists: β(u, v) = (f(u), f(v)) for a ℚ-linear f : ℝ → ℚ with f(1) = 1. For every Hamel projection, β(z) = z whenever [z] lies in some G_n with n ≥ 1, and β∘β = β.

(b) The *phase* φ(x, y) = exp(πi·area(βx, βy)) (`hamelPhase`) is an alternating bicharacter of ℝ² into ℂ, unchanged when x or y is replaced by its image under β, with values roots of unity. φ(l, l′)² = 1 for l, l′ ∈ ℤ², and if φ(x, l)² = 1 for all l ∈ ℤ², then [βx] = 0.

(c) For n ≥ 1 the *Weil pairing* of G_n (called the Fourier pairing in the other parts of this family) is χ_n(P, Q) = φ(Q̃, P̃)^(2n) (`gridPairing`). It is a perfect bicharacter of G_n (1.2) with values n-th roots of unity; χ_n(P, Q) = φ(w, z)^(2n) for any lifts z of P and w of Q; and χ_n([(i/n, j/n)], [(k/n, l/n)]) = e((jk − il)/n). The first and the last of these statements, the bicharacter written out as values in the n-th roots of unity, alternation, multiplicativity in each variable and nondegeneracy, are `gridPairing_perfect`.

(d) *Comparison with the analytic Weil pairing* (argued here). Fix τ ∈ ℍ and put c(u, v) = u + vτ. For n ≥ 1 and P, Q ∈ G_n, χ_n(P, Q) = e_n(c(P̃), c(Q̃)), where e_n is the analytic Weil pairing of ℂ/Λ_τ of ModularCurvesPartII §1.5 for the positively oriented basis (1, τ): Tau Ceti's Weil pairing e_n(S, T) = τ_S^*g_T/g_T (`TauCeti.Isogeny.weilPairing`) of the Weierstrass curve y² = x³ − (g₂(τ)/4)x − g₃(τ)/4 of Λ_τ (`PeriodPair.weierstrassCurve`), read on (1/n)Λ_τ/Λ_τ through the uniformisation w ↦ (℘_τ(w), ℘′_τ(w)/2), with Λ_τ ↦ O (`PeriodPair.weierstrassPoint`). In this form, with S and T the n-torsion points of that curve that are the images of c(P̃) and c(Q̃), the clause is `gridPairing_eq_weilPairing`; an n-torsion point with the image of c(P̃) exists exactly when P ∈ G_n.

Route. (a) The ℚ-vector space ℝ has a ℚ-linear functional with f(1) = 1 (Mathlib `Module.Projective.exists_dual_eq_one`); f is the identity on ℤ, and nβ(z) ∈ ℤ² for n the product of the denominators of f(u) and f(v). If nz ∈ ℤ², then nβ(z) = β(nz) = nz and ℝ² is torsion-free; β(z) lies over a torsion point, so β fixes it. (b) area is bilinear and alternating, and some positive multiple of β(x) is integral, so area(βx, βy) ∈ ℚ and φ is a root of unity; for l = (a, b), l′ = (c, d) ∈ ℤ², area(l, l′) = ad − bc ∈ ℤ; for the converse, test l = (0, 1) and (−1, 0). (c) Moving the lift z of P by l ∈ ℤ² multiplies φ(w, z)^(2n) by φ(nw, l)², which is 1 by (b) since nw ∈ ℤ²; likewise for w. Nondegeneracy: if χ_n(P, ·) = 1, testing Q = [l/n] for l ∈ ℤ² gives φ(P̃, l)² = 1, so [βP̃] = [P̃] = 0 by (b) and (a). The formula: β fixes these lifts and area((k/n, l/n), (i/n, j/n)) = (kj − li)/n². (d) [(i/n, j/n)] corresponds to (i + jτ)/n ∈ (1/n)Λ_τ/Λ_τ, whose image under `PeriodPair.weierstrassPoint` is the n-torsion point of the curve attached to it (Tau Ceti `PeriodPair.nsmul_weierstrassPoint_eq_zero_iff`: n kills the image of w exactly when nw ∈ Λ_τ, and c(z) ∈ Λ_τ exactly when z ∈ ℤ²); ModularCurvesPartII §1.5 gives e_n((a + bτ)/n, (c + dτ)/n) = e(−(ad − bc)/n), which at (a, b, c, d) = (i, j, k, l) is e((jk − il)/n), the formula of (c).

*Needs:* §§1.1 and 1.2; Mathlib `Module.Projective.exists_dual_eq_one`, `Complex.exp`; ModularCurvesPartII §1.5, Tau Ceti `UpperHalfPlane.periodPair`, `PeriodPair.weierstrassCurve`, `PeriodPair.weierstrassPoint`, `PeriodPair.nsmul_weierstrassPoint_eq_zero_iff`, `TauCeti.Isogeny.weilPairing` and Mathlib `Complex.isAlgClosed`, `Submodule.torsionBy`, `rootsOfUnity` (for clause (d) only).

Locators: OAI26lib EC/Phase.lean (Hamel, hamel_exists, bar, bar_grid, bar_bar, turn, Z.area, phase, phase_self, phase_swap, phase_bar_left, phase_sq_period, bar_period_of_phase, phase_tors, Grid.chi, Grid.chi_eq, Grid.chi_pow, Grid.perfect). Clause (d) is written here; the formula of (c) is computed here from the definitions.

*Status:* T1; (d) argued here.

**Checks.**

- χ₁ = 1, and χ₃([(1/3, 0)], [(0, 1/3)]) = e(−1/3) = exp(−2πi/3), while ModularCurvesPartII §1.5 gives e₃(1/3, τ/3) = ζ₃⁻¹: the two conventions agree.
- Without the Hamel projection, exp(πi·area((√2, 0), (0, 1))) = exp(πi√2) is not a root of unity: the projection is what makes the phase take root-of-unity values. With it, φ((√2, 0), (0, 1)) = exp(πi·u(β(√2, 0))), a root of unity since u(β(√2, 0)) is rational; for the projection β(u, v) = (f(u), f(v)) of (a) this is exp(πi·f(√2)).
- Exchanging the arguments of χ_n inverts it: χ_n(Q, P) = χ_n(P, Q)⁻¹, so the reversed definition φ(P̃, Q̃)^(2n) is a different pairing, the inverse one.

### Examples

The grid G₃ ≅ (ℤ/3)² with its nine points [(i/3, j/3)] and the pairing χ₃ given by e((jk − il)/3) (1.1, 1.3); the perfect bicharacter (−1)^(ad − bc) on (ℤ/2)² (1.2); the value φ((1, 0), (0, 1/2)) = i (1.3).

### Dependencies

1.1 needs Mathlib only. 1.2 needs Mathlib only. 1.3 needs §§1.1 and 1.2 and Mathlib; its clause (d) needs ModularCurvesPartII §1.5 and the Tau Ceti declarations of the lattice curve, its uniformisation and its Weil pairing.

## Layer 2: theta functions, theta data and theta sections

The collection presents an elliptic curve through theta functions on ℝ²: a normalisation of Jacobi's θ₁ transported by a chart, multiplied by a frame that involves the scale, the gauge and the phase. This layer states the facts about θ₁ and the Weierstrass functions it uses, as specialisations of results the library and other roadmaps state; theta data and theta sections; their calculus; and division and factorisation, with the comparison of theta sections with Tau Ceti's theta functions.

### 2.4 The theta and Weierstrass functions used

(a) For τ ∈ ℍ and w ∈ ℂ let Q = e(τ), P(q, a) = ∏_(n≥0)(1 − aqⁿ), and θ(τ, w) = e(−w/2)·P(Q, e(w))·P(Q, e(τ − w))/(−2πi·P(Q, Q)²). Then θ(τ, w) = θ₁(πw|τ)/(π·θ₁′(0|τ)) (`normalizedTheta`, which takes this quotient as its definition), with θ₁ Tau Ceti's `TauCeti.jacobiThetaOne` (the θ₁ of SpecialFunctionsTheta). Hence θ(τ, ·) is entire and odd; θ(τ, w + 1) = −θ(τ, w); θ(τ, w + τ) = −e(−τ/2 − w)θ(τ, w); θ(τ, w) = 0 if and only if w ∈ Λ_τ, the zeros being simple; and θ′(τ, 0) = 1. The logarithmic derivative L(τ, w) = θ′(τ, w)/θ(τ, w) (`thetaLogDeriv`), given the value 0 where θ(τ, w) = 0, is odd, and for w ∉ Λ_τ, L(τ, w + 1) = L(τ, w) and L(τ, w + τ) = L(τ, w) − 2πi.

(b) For a lattice Λ, u ↦ (℘(u), ℘′(u)/2) is a bijection from (ℂ/Λ) ∖ 0 onto the solutions of Y² = X³ − (g₂/4)X − g₃/4 and, with 0 ↦ the point at infinity, a group isomorphism onto its points, and g₂³ − 27g₃² ≠ 0. Hence, for u, u′ ∉ Λ: ℘(u) = ℘(u′) if and only if u − u′ ∈ Λ or u + u′ ∈ Λ; ℘′(u) = 0 if and only if 2u ∈ Λ; and ℘″ = 6℘² − g₂/2 off Λ. For s ∈ ℂ with s ≠ 0: ℘_(sΛ)(su) = s⁻²℘_Λ(u), ℘′_(sΛ)(su) = s⁻³℘′_Λ(u), g₂(sΛ) = s⁻⁴g₂(Λ) and g₃(sΛ) = s⁻⁶g₃(Λ).

(c) *The chord law with a ζ-slope.* For τ ∈ ℍ and w, w′ ∈ ℂ with w, w′, w + w′ ∉ Λ_τ, put m = 2(L(τ, w + w′) − L(τ, w) − L(τ, w′)). Then, for the lattice Λ_τ: ℘′(w) − ℘′(w′) = m(℘(w) − ℘(w′)); ℘(w + w′) = m²/4 − ℘(w) − ℘(w′); ℘′(w + w′) = m(℘(w) − ℘(w + w′)) − ℘′(w); and 6℘(w)² − g₂/2 = 2(℘(w) − ℘(w + w′))(℘(w) − ℘(w′)) + m℘′(w). In particular m is the slope of the chord through (℘(w), ℘′(w)) and (℘(w′), ℘′(w′)) when ℘(w) ≠ ℘(w′), and of the tangent when w − w′ ∈ Λ_τ.

(d) *Lattices with given invariants.* For p, q ∈ ℂ with p³ − 27q² ≠ 0 there are τ ∈ ℍ and s ∈ ℂ, s ≠ 0, with g₂(sΛ_τ) = p and g₃(sΛ_τ) = q.

Route. (a) Specialisation of SpecialFunctionsTheta. With q₀ = exp(iπτ), so that Q = q₀², and q₀^(1/4) = exp(iπτ/4), the sine product of θ₁ (SpecialFunctionsTheta §4.2; Tau Ceti `TauCeti.jacobiThetaOne_eq_mul_sin_mul_tprod_cos`) gives θ₁(z|τ) = 2q₀^(1/4)·sin z·∏_(n≥1)(1 − Qⁿ)(1 − 2Qⁿcos 2z + Q²ⁿ), so θ₁′(0|τ) = 2q₀^(1/4)∏(1 − Qⁿ)³ ≠ 0 (Tau Ceti `TauCeti.deriv_jacobiThetaOne_zero_ne_zero`). Since e(−w/2) − e(w/2) = −2i·sin πw and (1 − Qⁿe(w))(1 − Qⁿe(−w)) = 1 − 2Qⁿcos 2πw + Q²ⁿ, both sides equal (sin πw/π)∏_(n≥1)(1 − 2Qⁿcos 2πw + Q²ⁿ)/(1 − Qⁿ)². Parity from SpecialFunctionsTheta §1.2 (`TauCeti.jacobiThetaOne_neg`); the translations from SpecialFunctionsTheta §1.3 at (m, n) = (1, 0) and (0, 1) (`TauCeti.jacobiThetaOne_add_lattice`), where q₀⁻¹e^(−2iπw) = e(−τ/2 − w); zeros and their simplicity from SpecialFunctionsTheta §4.2 (`TauCeti.jacobiThetaOne_eq_zero_iff`, `TauCeti.deriv_jacobiThetaOne_ne_zero_of_eq_zero`); the laws of L by differentiating these. (b) The uniformisation (ModularForms §10D; ModularCurvesPartII §1.1; Tau Ceti `PeriodPair.weierstrassPointEquiv`, `PeriodPair.weierstrassCurve_Δ_ne_zero`); equal values and zeros of ℘′ (Tau Ceti `PeriodPair.weierstrassP_eq_weierstrassP_iff`, `PeriodPair.derivWeierstrassP_eq_zero_iff`); the second derivative from Mathlib's ℘′² = 4℘³ − g₂℘ − g₃ (`PeriodPair.derivWeierstrassP_sq`; Tau Ceti `PeriodPair.deriv_derivWeierstrassP`); homogeneity (ModularCurvesPartII §1.3; Tau Ceti `PeriodPair.weierstrassP_smul`, `PeriodPair.derivWeierstrassP_smul`, `PeriodPair.g₂_smul`, `PeriodPair.g₃_smul`). (c) With ζ_Λ Tau Ceti's Weierstrass zeta function of Λ_τ, D = L − ζ_Λ off Λ_τ extends to an entire function, both having simple poles of residue 1 exactly on Λ_τ: L by (a), and ζ_Λ (EllipticFunctionsLiouvilleTheory §3.1) because ζ_Λ(w) − 1/w is the locally uniform sum of the terms of the lattice points l ≠ 0, each analytic near 0 (Tau Ceti `PeriodPair.hasSumLocallyUniformly_weierstrassZeta`), which `PeriodPair.weierstrassZeta_add_coe` carries to every lattice point. For λ ∈ Λ_τ, D(w + λ) − D(w) does not depend on w ((a) and ζ_Λ(w + λ) = ζ_Λ(w) + η(λ), Tau Ceti `PeriodPair.weierstrassZeta_add_coe`), so D′ is entire and periodic, hence constant (EllipticFunctionsLiouvilleTheory §2.1); D is odd (L by (a), ζ_Λ by Tau Ceti `PeriodPair.weierstrassZeta_neg`, the oddness that SpecialFunctionsLame §5.1 uses in its route), so D(w) = αw and L(w + w′) − L(w) − L(w′) = ζ_Λ(w + w′) − ζ_Λ(w) − ζ_Λ(w′). The chord law with ζ-slope of EllipticFunctionsLiouvilleTheory §4.5 then gives the four identities. (d) Tau Ceti `PeriodPair.exists_g₂_g₃_eq` gives a lattice Λ with (g₂, g₃)(Λ) = (p, q), and Tau Ceti `PeriodPair.exists_lattice_eq_smul_periodPair` gives c ∈ ℂˣ and τ ∈ ℍ with Λ = cΛ_τ, so s = c works, g₂ and g₃ depending only on the lattice. (A second route: Y² = X³ − (p/4)X − q/4 has discriminant p³ − 27q² ≠ 0, so it is isomorphic to E_(Λ_τ) for some τ (ModularForms §10D); an isomorphism of Weierstrass curves with a₁ = a₂ = a₃ = 0 over ℂ is a change of variables with r = s = t = 0, by Mathlib's change-of-variable formulas (`WeierstrassCurve.VariableChange`), 2 and 3 being units, so (p, q) = (u⁴g₂(τ), u⁶g₃(τ)) and s = u⁻¹ works by (b).)

*Needs:* SpecialFunctionsTheta §§1.1, 1.2, 1.3, 4.1 and 4.2; EllipticFunctionsLiouvilleTheory §§2.1, 3.1, 4.3 and 4.5; ModularForms §10D; ModularCurvesPartII §§1.1 and 1.3; Tau Ceti `TauCeti.jacobiThetaOne`, `TauCeti.jacobiThetaOne_neg`, `TauCeti.jacobiThetaOne_add_lattice`, `TauCeti.jacobiThetaOne_eq_mul_sin_mul_tprod_cos`, `TauCeti.jacobiThetaOne_eq_zero_iff`, `TauCeti.deriv_jacobiThetaOne_zero_ne_zero`, `TauCeti.deriv_jacobiThetaOne_ne_zero_of_eq_zero`, `UpperHalfPlane.periodPair`, `PeriodPair.weierstrassPointEquiv`, `PeriodPair.weierstrassCurve_Δ_ne_zero`, `PeriodPair.weierstrassP_eq_weierstrassP_iff`, `PeriodPair.derivWeierstrassP_eq_zero_iff`, `PeriodPair.deriv_derivWeierstrassP`, `PeriodPair.weierstrassP_smul`, `PeriodPair.derivWeierstrassP_smul`, `PeriodPair.g₂_smul`, `PeriodPair.g₃_smul`, `PeriodPair.weierstrassZeta_add_coe`, `PeriodPair.hasSumLocallyUniformly_weierstrassZeta`, `PeriodPair.weierstrassZeta_neg`, `PeriodPair.exists_g₂_g₃_eq`, `PeriodPair.exists_lattice_eq_smul_periodPair`; Mathlib `PeriodPair.derivWeierstrassP_sq`, `WeierstrassCurve.VariableChange`.

Locators: OAI26lib TR/Theta.lean, TR/Weierstrass.lean, TR/Fay.lean (the chord law and its scaling) and TR/Upper.lean, which prove these facts in the collection's notation; they are known mathematics, cited at their homes above.

*Status:* (a), (b) and (d) T1 from the cited sections and declarations; (c) T1, given EllipticFunctionsLiouvilleTheory §4.5, whose route is written there.

**Checks.**

- θ(τ, ·) has derivative 1 at 0, while θ₁(π·|τ) has derivative πθ₁′(0|τ): the division by πθ₁′(0|τ) is the normalisation.
- At w′ = w with 2w ∉ Λ_τ, the fourth identity gives m = ℘″(w)/℘′(w), the slope dY/dX = (6X² − g₂/2)/Y of Y² = 4X³ − g₂X − g₃ at (℘(w), ℘′(w)); a slope without the factor 2 would give half of it. The tangent specialisation needs 2w ∉ Λ_τ, as w + w′ = 2w must avoid Λ_τ.
- (p, q) = (3, 1) has p³ − 27q² = 0, and Y² = X³ − (3/4)X − 1/4 = (X − 1)(X + 1/2)² is singular: (d) needs the discriminant to be nonzero.

### 2.5 Theta data and theta sections

*Theta data* T (`ThetaData`) are τ ∈ ℍ, s ∈ ℂ with s ≠ 0, and a *gauge* γ, a bicharacter of T² into ℂ (1.2; `TorusBichar`); nothing links γ to τ or s. Write c(z) = v(z)τ + u(z) (`periodCoord`), an ℝ-linear bijection ℝ² → ℂ with inverse w ↦ (Re w − (Im w/Im τ)·Re τ, Im w/Im τ) (`periodCoordInv`) and with c(z) ∈ Λ_τ if and only if [z] = 0, and κ(z) = s·c(z), the *chart*. For x, y ∈ ℝ² define

- the frame bicharacters q(x, y) = exp(πi(v(x)c(y) − area(βx, y)))·γ([x], [y]) (`ThetaData.gaugedFrame`), λ(x, y) = e(v(x)c(y)) and Φ(x, y) = q(x, y)q(y, x)/λ(x, y) (`ThetaData.symFrame`), all bicharacters of ℝ² into ℂ;
- the *theta function* σ(x) = s·θ(τ, c(x))·q(x, x) (`ThetaData.thetaSigma`) and its translates ψ_z(x) = σ(x + z)φ(z, x) (`ThetaData.thetaTranslate`);
- for P ∈ T², the coordinates x(P) = ℘_τ(c(P̃))/s² (`ThetaData.xCoord`) and y(P) = ℘′_τ(c(P̃))/(2s³) (`ThetaData.yCoord`) and the periodic zeta function ζ(P) = (L(τ, c(P̃)) + 2πi·v(P̃))/s (`ThetaData.periodicZeta`), so that x(0) = y(0) = ζ(0) = 0;
- ε(z) = exp(πi(u² + uv + v²)), the multiplier μ(l, x) = ε(l)φ(l, x) (`latticeMultiplier`), and lead(x) = ε(x) if [x] = 0, σ(x) otherwise.

For d ∈ ℤ, f : ℝ² → ℂ has a *multiplier of degree d* if f(l + x) = μ(l, x)^d·f(x) for all l ∈ ℤ² and x ∈ ℝ². For z ∈ ℝ², the *change of frame* is C_(d,z)(x, y) = (q(y, y)Φ(x, y))^d·Φ(z, y)φ(z, y) (`ThetaData.frameChange`); the *local expression* of f at x is t ↦ f(x + κ⁻¹t)/C_(d,z)(x, κ⁻¹t) for t ∈ ℂ; f is *holomorphic at x for (d, z)* if its local expression is analytic at t = 0, and D_(d,z)f(x) is its derivative there. A *theta section of degree d and label z* is an f with a multiplier of degree d that is holomorphic at every point for (d, z); they form a ℂ-subspace S(d, z) of the functions ℝ² → ℂ (`ThetaData.thetaSectionSpace`). f is *regular on A ⊆ ℝ² for (d, z)* if f·h = g on A for some k ∈ ℤ, w ∈ ℝ², g ∈ S(d + k, z + w) and h ∈ S(k, w) with h nonzero on A.

API.

- *Frames on the lattice.* For l ∈ ℤ² and y ∈ ℝ², Φ(l, y) = φ(l, y): γ([l], ·) = γ(·, [l]) = 1, β(l) = l and v(l)c(y) − v(y)c(l) = −area(l, y).
- *The square of the frame.* q(x + y, x + y) = q(x, x)q(y, y)λ(x, y)Φ(x, y) for all x, y, and q(l, l) = exp(πi·v(l)c(l)) for l ∈ ℤ².
- *The archimedean size of σ.* |σ(x)| = |s|·|θ(τ, c(x))|·exp(−πv(x)²·Im τ)·|γ([x], [x])|, as v(x)c(x) has imaginary part v(x)²·Im τ and area is real: the periodic norm of θ times |s| and the gauge.
- *Changes of frame are nonzero* and C_(0,0) = 1; the local expression of f at x takes the value f(x) at t = 0.
- *Regularity is a weakening of membership:* every member of S(d, z) is regular on every set, with (k, w, h) = (0, 0, 1).

*Needs:* §§1.1, 1.2, 1.3 and 2.4; Mathlib `UpperHalfPlane`, `PeriodPair.weierstrassP`, `PeriodPair.derivWeierstrassP`, `AnalyticAt`, `deriv`; Tau Ceti `UpperHalfPlane.periodPair`.

Locators: OAI26lib EC/Theta.lean (Theta, Theta.coord, Theta.chart, Theta.coord_lat, Theta.q, Theta.lin, Theta.frame, Theta.frame_period, Theta.sigma, Theta.psi, Theta.x, Theta.y, Theta.zeta, eps, mult, Period, Theta.lead, Theta.changeAt, Theta.trace, Theta.Hol, Theta.Sec, Theta.Regular) and EC/Section.lean (Theta.space); EC/Sigma.lean (Theta.q_quad_add, Theta.q_quad_period).

*Status:* T1 (definitions; the API by the computations given).

**Checks.**

- ε(1, 0) = ε(0, 1) = ε(1, 1) = −1, so ε(a, b) = (−1)^(a + b + ab) on ℤ²: the sign in the quasi-periodicity of the lattice sigma function of ModularCurvesPartII §1.4a. A sign (−1)^(a + b) would give ε(1, 1) = 1.
- x(0) = y(0) = ζ(0) = 0 are the values Mathlib's ℘ and ℘′ and the convention for L give at the lattice; they carry no meaning, and the laws of 3.8 exclude P = 0.
- For the trivial gauge and x = (0, 1), q(x, x) = exp(πiτ), so |q(x, x)| = exp(−π·Im τ) < 1: q is not unitary, and the factor exp(−πv(x)²·Im τ) in the size of σ comes from it.

### 2.6 The calculus of theta sections

(a) If f has a multiplier of degree d and [x] = [y], then f(x) = μ(x − y, y)^d·f(y), so f(x) = 0 if and only if f(y) = 0. Two multipliers of degree d give degree d for their sum; multipliers of degrees d and e give degree d + e for products and d − e for quotients; x ↦ f(x + u)φ(du, x) has degree d for every u ∈ ℝ²; and x ↦ f(nx) has degree n²d for n ∈ ℤ.

(b) Constants lie in S(0, 0), 0 in every S(d, z), and φ(l, ·)² in S(0, l) for l ∈ ℤ². For f ∈ S(d, z) and g ∈ S(e, w): fg ∈ S(d + e, z + w); f/g ∈ S(d − e, z − w) if g has no zero; x ↦ f(x + u)φ(du, x) lies in S(d, z + du); x ↦ f(nx) lies in S(n²d, nz) for n ∈ ℤ, in particular x ↦ f(−x) lies in S(d, −z); f·φ(w − z, ·)² ∈ S(d, w) if [w] = [z]; fⁿ ∈ S(nd, nz) for n ∈ ℕ; finite sums stay in S(d, z), and finite products add degrees and labels. Conversely, if f has a multiplier of degree d, n ≥ 1 and x ↦ f(nx) lies in S(n²d, nz), then f ∈ S(d, z).

(c) σ(−x) = −σ(x); σ(x) = 0 if and only if [x] = 0; σ(l + x) = μ(l, x)σ(x) for l ∈ ℤ²; σ ∈ S(1, 0) and ψ_z ∈ S(1, z); ψ_z(x) = 0 if and only if [x] + [z] = 0; ψ_0 = σ and ψ_z(0) = σ(z); D_(1,0)σ(l) = ε(l) for l ∈ ℤ², so D_(1,0)σ(0) = 1, and D_(1,z)ψ_z(x) = ε(x + z)φ(z, x) when [x + z] = 0; ψ_z(x) = ψ_x(z)φ(z, x)²; ψ_z(x + y)φ(y, x) = ψ_(z+y)(x)φ(z, y); for l ∈ ℤ², ψ_(l+z)(x) = μ(l, z)ψ_z(x)φ(l, x)² and ψ_z(l + x) = μ(l, x)ψ_z(x); lead has no zero, lead(0) = 1 and lead(l + x) = μ(l, x)lead(x); every x has a punctured neighbourhood on which ψ_z has no zero.

Route. (a) Bicharacter laws, with ε(l + k) = ε(l)ε(k)φ(l, k) for l = (a, b), k = (c, d) ∈ ℤ² (the exponents differ by 2(ac + bc + bd)), ε(nl) = ε(l)^(n²) and μ(nl, nx) = μ(l, x)^(n²). (b) The changes of frame satisfy C_(d+e,z+w) = C_(d,z)C_(e,w), C_(d,z+du)(x, y) = C_(d,z)(x + u, y)φ(du, y), C_(n²d,nz)(x, y) = C_(d,z)(nx, ny), C_(0,0) = 1 and C_(0,l)(x, y) = φ(l, y)² for l ∈ ℤ² (by Φ(l, ·) = φ(l, ·)), and κ⁻¹(nt) = nκ⁻¹(t). So local expressions of sums, products and quotients are sums, products and quotients; that of the translate at x is that of f at x + u times φ(du, x); that of the pull-back at x is that of f at nx composed with t ↦ nt; that of φ(l, ·)² is constant. Analyticity is kept (with a nonzero denominator for quotients). For the converse, the local expression of f at x is that of x ↦ f(nx) at x/n composed with t ↦ t/n. (c) The l with σ(l + x) = μ(l, x)σ(x) for all x form a subgroup, by (a) and oddness; for l = (1, 0) and (0, 1), expand q(l + x, l + x) = q(l, l)q(x, x)λ(l, x)Φ(l, x) with q(l, l) = exp(πi·v(l)c(l)) and Φ(l, x) = φ(l, x), and use θ(w + 1) = −θ(w), θ(w + τ) = −e(−τ/2 − w)θ(w) (2.4(a)) and ε(1, 0) = ε(0, 1) = −1. The local expression of σ at x is t ↦ s·θ(τ, c(x) + t/s)·q(x, x)·e(v(x)t/s), analytic, with derivative 1 at x = 0 as θ′(τ, 0) = 1, and ε(l) at l by the multiplier. ψ_z is the translate of σ by z. The relations of ψ and lead are bicharacter identities. The zeros of ψ_z lie over one point of T², a discrete set in ℝ² (1.1(a)).

*Needs:* §§1.1–1.3, 2.4 and 2.5; Mathlib `AnalyticAt`, `HasDerivAt`.

Locators: OAI26lib EC/Section.lean (eps_add, eps_zsmul, mult_zsmul, Period.congr, Period.add, Period.mul, Period.div, Period.translate, Period.pull, Theta.trace_mul, Theta.trace_translate, Theta.trace_pull, Theta.sec_const, Theta.sec_phase_sq, Theta.Sec.mul, Theta.Sec.div, Theta.Sec.translate, Theta.Sec.pull, Theta.Sec.flip, Theta.Sec.relabel, Theta.Sec.pow, Theta.Sec.sum, Theta.Sec.prod, Theta.sec_of_pull) and EC/Sigma.lean (Theta.sigma_neg, Theta.sigma_eq_zero, Theta.sigma_period, Theta.sec_sigma, Theta.sec_psi, Theta.psi_eq_zero, Theta.deriv_trace_sigma_zero, Theta.deriv_trace_sigma_period, Theta.deriv_trace_psi_period, Theta.psi_swap, Theta.psi_add, Theta.psi_period_left, Theta.psi_period, Theta.lead_ne, Theta.lead_zero, Theta.lead_period, Theta.eventually_psi_ne).

*Status:* T1, given 2.4(a).

**Checks.**

- Pulling back by −1 keeps the degree and negates the label: f ∈ S(d, z) gives f(−·) ∈ S(d, −z), since (−1)²d = d.
- D_(1,0)σ(0) = 1 fixes the scale of σ: the function 2σ also lies in S(1, 0) and has the same zeros, but derivative 2 at 0.
- Pulling back by 2 multiplies the degree by 4: σ(2·) lies in S(4, 0), and it vanishes exactly over G₂, a set of four points.

### 2.7 Division and factorisation

(a) *Division.* If f ∈ S(d, z), g ∈ S(e, w), and at every zero x of g, f(x) = 0 and D_(e,w)g(x) ≠ 0, then f = gh for some h ∈ S(d − e, z − w). If f ∈ S(d, z) and f(−a) = 0, then f = ψ_a·h with h ∈ S(d − 1, z − a). *Local gluing:* if for every x there is g ∈ S(e, w), with e and w depending on x, such that g(x) ≠ 0 and fg ∈ S(d + e, z + w), then f ∈ S(d, z). *Gluing:* for g_i ∈ S(e_i, w_i) without common zero and f_i ∈ S(d + e_i, z + w_i) with f_i·g_j = f_j·g_i for all i, j, some h ∈ S(d, z) has f_i = h·g_i for all i.

(b) For f ∈ S(d, z): if d = 0 and z = 0, f is constant; if d < 0, f = 0; if d > 0, f has a zero; if f vanishes over each point of a finite set of more than d points of T², f = 0; if d = 1 and z = 0, f is odd; if d = 1, then f(−z) = 0 and f = c·ψ_z for some c ∈ ℂ; if d = 0 and [z] ≠ 0, f = 0; if d = 0, f(x) = f(0)·φ(z, x)²; if d = n ≥ 1, f = c·∏_(i<n) ψ_(a_i) with Σ_i a_i = z. *Factorisation* (`ThetaData.exists_factorization`): a nonzero f ∈ S(d, z) has d = n ∈ ℕ and f = c·φ(l, ·)²·∏_(i<n) ψ_(a_i) with c ≠ 0, l ∈ ℤ² and l + Σ_i a_i = z. Two members of S(d, z) that agree at a point over each of more than d points of T² are equal.

(c) A property holds *generically* if it holds outside the preimage in ℝ² of a finite subset of T². A nonzero theta section is generically nonzero, and two members of S(d, z) that are generically equal are equal.

(d) *Comparison with Tau Ceti's theta functions* (argued here; `ThetaData.linearEquiv_thetaSections`). For d ∈ ℕ and z ∈ ℝ², the map f ↦ g with g(w) = f(c⁻¹w)/C_(d,z)(0, c⁻¹w) is a ℂ-linear bijection of S(d, z) onto Tau Ceti's `TauCeti.thetaSections` d τ α β, the space of entire g with g(w + 1) = e(α)g(w) and g(w + τ) = e(β − dτ/2 − dw)g(w), for α = d/2 + v(z) and β = d/2 − u(z).

Route. (a) h = f/g off the zeros of g, and D_(d,z)f/D_(e,w)g at them; its multiplier comes from 2.6(a), D_(d,z)f having a multiplier of degree d (the local expression at l + x is μ(l, x)^d times that at x); h is holomorphic where g ≠ 0, and at a zero its local expression is the quotient of the difference quotients at 0 of those of f and g, analytic with nonzero denominator (Mathlib `dslope`, `Complex.differentiableOn_dslope`). ψ_a vanishes exactly over [−a], with nonzero derivative (2.6(c)), and f vanishes over [−a] by its multiplier. Local gluing: at each x choose g with g(x) ≠ 0; its multiplier makes g(l + x) nonzero too, and cancelling it from the multiplier laws of fg and g gives the law for f; near x the local expression of g is nonzero, and the quotient of the local expressions of fg and g is analytic. Gluing: h = f_i/g_i where g_i ≠ 0, independent of i by compatibility, then local gluing. (b) For d = 0 = z the multiplier and the change of frame are trivial, so f∘κ⁻¹ is entire with every vector of sΛ_τ as a period, hence constant (EllipticFunctionsLiouvilleTheory §2.1). For d < 0, g = f·ψ_(−z)·σ^(−d−1) ∈ S(0, 0) is constant and g(z) = 0, so f vanishes on a punctured neighbourhood of each point, and everywhere by continuity of its local expression. d > 0 without zero: 1/f ∈ S(−d, −z) would be 0. Many zeros: divide by ψ at one of them and descend to negative degree. Oddness: f(−·) + f ∈ S(1, 0) vanishes over the three nonzero points of G₂ (there [−y] = [y], and σ(−y) = −σ(y) ≠ 0 forces μ(−2y, y) = −1, so f(−y) = −f(y)), so it is 0 as 3 > 1. d = 1: the translate by −z lies in S(1, 0), its oddness gives f(−z) = 0, and the quotient by ψ_z lies in S(0, 0). d = 0, [z] ≠ 0: f·ψ_(−x−z) ∈ S(1, −x) vanishes at x while ψ_(−x−z)(x) ≠ 0. d = 0, [z] = 0: f/φ(z, ·)² ∈ S(0, 0). d = n: induction on n with a zero from d > 0. Agreement: the difference has many zeros. (c) The factorisation, ψ_a vanishing over one point only; then holomorphy at each point. (d) t ↦ g(t/s) is the local expression of f at 0; at κ(x) + t it is the local expression at x divided by q(x, x)^d·Φ(z, x)φ(z, x)·e(d·v(x)t/s), an analytic function without zeros in t (from C_(d,z)(0, x + y)/C_(d,z)(x, y) = (q(x, x)λ(x, y))^d·Φ(z, x)φ(z, x)), so g is entire if and only if f is holomorphic at every point for (d, z). For l ∈ ℤ², Φ(z, l)φ(z, l) = e(−area(l, z)) and q(y + l, y + l) = q(y, y)q(l, l)λ(l, y)φ(l, y), so f(l + ·) = μ(l, ·)^d·f if and only if g(w + c(l)) = (ε(l)/q(l, l))^d·e(area(l, z) − d·v(l)w)·g(w) for all w. At l = (1, 0) this is g(w + 1) = (−1)^d·e(v(z))·g(w) = e(α)g(w), and at l = (0, 1) it is g(w + τ) = (−e(−τ/2))^d·e(−u(z) − dw)·g(w) = e(β − dτ/2 − dw)g(w); the l with the law for f form a subgroup (2.6, route of (a)), so the two laws give all l.

*Needs:* §§1.1, 2.5 and 2.6; EllipticFunctionsLiouvilleTheory §2.1; Mathlib `dslope`, `Complex.differentiableOn_dslope`; Tau Ceti `TauCeti.thetaSections` (for clause (d) only).

Compare: the product formula through the Weierstrass sigma function of EllipticFunctionsLiouvilleTheory §3.2, and the theta functions of order N with characteristics in {0, 1} of SpecialFunctionsTheta §1.5, which are the case d = N, α, β ∈ {0, 1/2} + ℤ of the target space of (d).

Locators: OAI26lib EC/Division.lean (Theta.diff, Theta.diff_period, ana_dslope, Theta.Sec.divide, Theta.Sec.divide_psi, Theta.sec_local, Theta.sec_glue) and EC/Factor.lean (Theta.Sec.entire, Theta.Sec.constant, Theta.Sec.zero_of_negative, Theta.Sec.exists_zero, Theta.Sec.zero_of_many, Theta.Sec.odd, Theta.Sec.zero_of_one, Theta.Sec.factor_one, Theta.Sec.zero_of_nonperiod, Theta.Sec.phase_of_zero, Theta.Sec.factor_pos, Theta.Sec.factor, Theta.Sec.ext_finset, generic, Theta.Sec.generic_ne, Theta.Sec.ext_generic). Clause (d) is written here.

*Status:* T1; (d) argued here.

**Checks.**

- For d < 0 the empty zero set already forces f = 0, so S(d, z) = 0; a nonzero section of degree 0 needs [z] = 0.
- (d) at d = 0, z = 0 gives α = β = 0, and Tau Ceti's level-0 theta functions with integral characteristics are the constants, as (b) says of S(0, 0); at d = 0 with [z] ≠ 0, α = v(z) and β = −u(z) are not both integers, and Tau Ceti's space is 0, as (b) says.
- (d) at d = 1, z = 0 sends σ to w ↦ s·θ(τ, w), which satisfies g(w + 1) = −g(w) = e(1/2)g(w) and g(w + τ) = −e(−τ/2 − w)g(w) = e(1/2 − τ/2 − w)g(w): α = β = 1/2.
- (d) at d = 1, z = (0, 1/4): the image g of ψ_z satisfies g(w + 1) = (−1)·e(area((1, 0), z))·g(w) = e(3/4)g(w), so α = 3/4. The plausible variant α = d/2 − v(z) gives 1/4, which differs from 3/4 modulo ℤ; the sign of d/2 does not matter, d being an integer.

### Examples

σ ∈ S(1, 0) with D_(1,0)σ(0) = 1 and σ(−x) = −σ(x) (2.6); ψ_a·ψ_b ∈ S(2, a + b), whose zeros lie over [−a] and [−b] (2.6, 2.7); σ(2·) ∈ S(4, 0), vanishing exactly over G₂ (2.6); the identification of S(1, 0) with the multiples of w ↦ s·θ(τ, w) (2.7(d)).

### Dependencies

2.4 needs SpecialFunctionsTheta §§1.1–1.3, 4.1 and 4.2, EllipticFunctionsLiouvilleTheory §§2.1, 3.1, 4.3 and 4.5, ModularForms §10D, ModularCurvesPartII §§1.1 and 1.3, and the Tau Ceti and Mathlib declarations named there. 2.5 needs §§1.1–1.3 and 2.4. 2.6 needs §§1.1–1.3, 2.4 and 2.5. 2.7 needs §§1.1, 2.5 and 2.6 and EllipticFunctionsLiouvilleTheory §2.1; its clause (d) needs Tau Ceti's theta functions.

## Layer 3: the Weierstrass coordinates and the theta model

The coordinates x, y on T² are the Weierstrass functions read through the chart, and the theta model of a short integral curve is theta data whose coordinates satisfy its equation, with the action of the automorphisms of ℂ. This layer states the chord law on T² with the slope given by the periodic zeta function, curves given by coordinates over any field and their comparison with Mathlib's point group, and the theta model.

### 3.8 Coordinates and the chord law on T²

For theta data T let Λ_T = sΛ_τ, A = −g₂(Λ_T)/4 and B = −g₃(Λ_T)/4.

(a) κ(u) ∈ Λ_T if and only if [u] = 0; for every u ∈ ℝ², x([u]) = ℘_(Λ_T)(κ(u)) = ℘_τ(c(u))/s² and y([u]) = ℘′_(Λ_T)(κ(u))/2 = ℘′_τ(c(u))/(2s³).

(b) x(−P) = x(P) and y(−P) = −y(P); y(P)² = x(P)³ + A·x(P) + B for P ≠ 0; for P, Q ≠ 0, x(P) = x(Q) if and only if P = ±Q, and P = Q if also y(P) = y(Q); y(P) = 0 if and only if 2P = 0; every (x, y) ∈ ℂ² with y² = x³ + Ax + B is (x(P), y(P)) for some P ≠ 0; for [u] ≠ 0, t ↦ x([u + κ⁻¹t]) and t ↦ y([u + κ⁻¹t]) have derivatives 2y([u]) and 3x([u])² + A at t = 0.

(c) For [u] ≠ 0, D_(1,0)σ(u) = σ(u)·ζ([u]), and ζ([u]) = (L(τ, c(u)) + 2πi·v(u))/s for every such lift u; ζ is odd.

(d) The *slope* of P, Q ∈ T² is m(P, Q) = ζ(P + Q) − ζ(P) − ζ(Q). m is symmetric, m(−P, −Q) = −m(P, Q), and m = 0 when P, Q or P + Q is 0. For P, Q, P + Q ≠ 0: y(P) − y(Q) = m·(x(P) − x(Q)); 3x(P)² + A = m·2y(P) if x(P) = x(Q); x(P + Q) = m² − x(P) − x(Q); y(P + Q) = m·(x(P) − x(P + Q)) − y(P); and m = (3x(P)² + A)/(2y(P)) if x(P) = x(Q), m = (y(P) − y(Q))/(x(P) − x(Q)) otherwise.

Route. (a) Homogeneity (2.4(b)); periodicity of ℘ and ℘′ moves P̃ to any lift, both being 0 on the lattice. (b) 2.4(b) carried by κ, with A and B by homogeneity; the derivatives from ℘′ and ℘″ = 6℘² − g₂/2. (c) Differentiate the local expression of σ (2.6(c)) with θ′ = Lθ off Λ_τ; any two lifts differ by l ∈ ℤ², and L(w + 1) = L(w), L(w + τ) = L(w) − 2πi compensate the change of v; L is odd. (d) For lifts u, w of P, Q, 2m(P, Q) = 2(L(c(u + w)) − L(c(u)) − L(c(w)))/s, the terms 2πi·v cancelling by additivity; apply 2.4(c) at (c(u), c(w)) and scale by s, the identities being homogeneous of weight 2 in x, 3 in y, 1 in m and 4 in g₂. The formula for m: the chord identity if x(P) ≠ x(Q); if x(P) = x(Q), then P = Q (as P + Q ≠ 0) and 2y(P) ≠ 0.

*Needs:* §§2.4, 2.5, 2.6 and 2.7.

Locators: OAI26lib EC/Coord.lean (Theta.pair, Theta.A, Theta.B, Theta.chart_lat, Theta.x_chart, Theta.y_chart, Theta.x_neg, Theta.y_neg, Theta.y_sq, Theta.x_eq_iff, Theta.y_eq_zero, Theta.xy_inj, Theta.xy_surj, Theta.deriv_x, Theta.deriv_y, Theta.diff_sigma, Theta.zeta_coord, Theta.zeta_neg, Theta.slope, Theta.ChordData, Theta.chord, Theta.slope_swap, Theta.slope_neg, Theta.slope_of_sum, Theta.slope_formula).

*Status:* T1, given 2.4.

**Checks.**

- P + Q = 0 gives m(P, Q) = ζ(0) − ζ(P) − ζ(−P) = 0 by oddness, and is excluded from the chord formulas: there the chord is vertical.
- At a point P with 2P = 0, ζ(P) = ζ(−P) = −ζ(P), so ζ vanishes on G₂; the tangent formula is not used there, as P + P = 0.

### 3.9 Curves given by coordinates

(a) For integers a, b and a field F, (a, b) is *smooth over F* if −16(4a³ + 27b²) ≠ 0 in F; then 2 ≠ 0 and 4a³ + 27b² ≠ 0 in F; in characteristic 0 smoothness is 4a³ + 27b² ≠ 0; and it does not change under field extension. A pair (x, y) ∈ F² *lies on* (a, b) if y² = x³ + ax + b; on a smooth (a, b), 3x² + a ≠ 0 or 2y ≠ 0 there, since −16(4a³ + 27b²) = d²·16((3x)² − 4d) + (2y)²·4(−4(3x)³ − 27y² + 18(3x)d) on the curve, with d = 3x² + a. An element m ∈ F is a *chord slope* for (x, y), (u, v) if m(x − u) = y − v and m(y + v) = x² + xu + u² + a; a *chord with sum* (X, Y) adds X = m² − x − u and Y = m(x − X) − y.

(b) For (x, y), (u, v) on (a, b): if x ≠ u, every m with m(x − u) = y − v is a chord slope; every m with m·2y = 3x² + a is a chord slope for (x, y), (x, y); on a smooth (a, b) a chord slope forces x ≠ u or y + v ≠ 0, and it is unique; a chord satisfies xu + uX + Xx = a − 2m(y − mx) and xuX = (y − mx)² − b.

(c) For (a, b) smooth over F and an abelian group G, a *curve of type (a, b) over F on G* (so called in the other parts of this family) is a group isomorphism π of G onto Mathlib's points over F of the Weierstrass curve y² = x³ + ax + b (`shortWeierstrass`). By (e) it is the same as the collection's datum: maps x, y : G → F with x(0) = y(0) = 0, (x(P), y(P)) on (a, b) for P ≠ 0, every point on (a, b) equal to (x(P), y(P)) for some P ≠ 0, (x, y) injective on G ∖ 0, x(−P) = x(P) and y(−P) = −y(P), and, for P, Q, P + Q ≠ 0, a chord for (x(P), y(P)), (x(Q), y(Q)) with sum (x(P + Q), y(P + Q)). Then P = Q if and only if (P = 0 if and only if Q = 0) and the coordinates agree; a chord for nonzero P, Q with sum (X, Y) forces P + Q ≠ 0 and (x(P + Q), y(P + Q)) = (X, Y); x(P) = x(Q) if and only if P = ±Q, for P, Q ≠ 0; and y(P) = 0 if and only if 2P = 0.

(d) Let π_G be a curve of type (a, b) over F on G and π_H one over K on H, for the same (a, b), and j : F → K a ring homomorphism. Through π_G and π_H, Tau Ceti's `WeierstrassCurve.Affine.Point.mapAlongHom` (with `WeierstrassCurve.Affine.Point.mapAlongHom_injective`) gives an injective homomorphism f : G → H with f(P) = 0 if and only if P = 0, x(f(P)) = j(x(P)) and y(f(P)) = j(y(P)), and f is the only map with these properties; P ∈ H lies in the image of f if and only if x(P), y(P) ∈ j(F).

(e) *Comparison with Mathlib's point group* (argued here). Maps x, y : G → F with the conditions listed in (c) give a group isomorphism π of G onto Mathlib's points of the Weierstrass curve with a₄ = a, a₆ = b over F, by 0 ↦ 0 and P ↦ (x(P), y(P)). Conversely, for such a π, the coordinates x, y of π(P) for P ≠ 0, with x(0) = y(0) = 0, satisfy the conditions of (c). In both directions the points on a smooth (a, b) are Mathlib's nonsingular points.

(f) *General coefficients.* (a)–(e) hold verbatim for a, b ∈ F instead of integers, with the curve over K in (d) of type (j(a), j(b)); the statements above are the case of integers through ℤ → F.

Route. (a)–(b) Polynomial identities; uniqueness: m(x − u) = y − v determines m if x ≠ u, m(y + v) = x² + xu + u² + a determines it if y + v ≠ 0, and x = u, y + v = 0 contradicts smoothness (then y = v = 0 and 3x² + a = m(y + v) = 0). (c) From (b), (e) and injectivity. (d) The cited homomorphism, with j injective (F is a field) and the curve over K the image under j of the curve over F, a and b being integers; uniqueness by (c); the image: a pair of F that j carries onto (a, b) lies on (a, b), j being injective. (e) Bijectivity by (c); Mathlib's negative of (x, y) is (x, −y); for P + Q ≠ 0, Mathlib's sum has coordinates m² − x − u and m(x − X) − y with Mathlib's slope m (`WeierstrassCurve.Affine.slope`), which is (y − v)/(x − u) if x ≠ u and (3x² + a)/(2y) if x = u, y = v: the chord slope of (b). The converse by the same formulas. (f) No step uses that a, b are integers beyond their images in F; in (d), the image under j of the curve with coefficients (a, b) is the curve with coefficients (j(a), j(b)).

*Needs:* Mathlib `WeierstrassCurve`, `WeierstrassCurve.map`, `WeierstrassCurve.Affine.Point`, `WeierstrassCurve.Affine.slope`, `WeierstrassCurve.Affine.Point.add_some`; Tau Ceti `WeierstrassCurve.Affine.Point.mapAlongHom`, `WeierstrassCurve.Affine.Point.mapAlongHom_injective`.

Locators: OAI26lib EC/Curve.lean (discriminant, Smooth, smooth_char_zero, Smooth.two, Smooth.disc, Smooth.map_iff, On, On.discriminant_expansion, On.smooth, Slope, Chord, Slope.of_ne, Slope.self, Slope.nonvertical, Slope.unique, Chord.pair, Chord.prod, Curve, Curve.ext, Curve.add_of_chord, Curve.x_eq_iff, Curve.y_eq_zero, Curve.exists_map, Curve.map, Curve.map_injective, Curve.mem_range). Clauses (e) and (f) are written here; the collection's Curve is the datum of (c), and its map is defined by a choice that (d) replaces by the cited homomorphism.

*Status:* T1; (e) and (f) argued here.

**Checks.**

- Smoothness excludes characteristic 2, where −16(4a³ + 27b²) = 0; in characteristic 3 it reads −16a³ ≠ 0, so it requires a ≠ 0: y² = x³ + 1 is not smooth over 𝔽₃.
- On y² = x³ + 1 over ℚ, P = (2, 3) has tangent slope m = 2, the chord gives 2P = (0, 1) with xu + uX + Xx = 4 = a − 2m(y − mx) and xuX = 0 = (y − mx)² − b; then the chord of (2, 3) and (0, 1) has slope 1 and sum 3P = (−1, 0), a point with y = 0, so 6P = 0: P has order 6, in agreement with Mathlib's group law.
- At (u, v) = (x, y) with y ≠ 0 the first condition m(x − u) = y − v reads 0 = 0, and the second, m·2y = 3x² + a, fixes the tangent slope: a definition with the first condition alone would admit every m there.

### 3.10 The theta model of a short integral curve

(a) Theta data T *fit* (a, b) ∈ ℤ² (`ThetaData.FitsCurve`) if A = a and B = b, that is, g₂(Λ_T) = −4a and g₃(Λ_T) = −4b, or equivalently g₂(τ) = −4a·s⁴ and g₃(τ) = −4b·s⁶ (2.4(b)). Then −16(4a³ + 27b²) = g₂(Λ_T)³ − 27g₃(Λ_T)² ≠ 0, and x, y satisfy the conditions of 3.9(c) for (a, b) on T² over ℂ, with the chord slopes m(P, Q) of 3.8(d), so that 0 ↦ 0, P ↦ (x(P), y(P)) is the isomorphism π of 3.9(c) from T² onto the points over ℂ of y² = x³ + ax + b (`ThetaData.FitsCurve.exists_addEquiv_point`). For every automorphism g of ℂ, the map of T² to itself along g (3.9(d)) is bijective.

(b) If 4a³ + 27b² ≠ 0, some theta data with trivial gauge (γ = 1) fit (a, b) (`exists_thetaData_fitsCurve`).

(c) A *theta model* (`ThetaModel`) is: theta data T; integers a, b with g₂(τ) = −4a·s⁴, g₃(τ) = −4b·s⁶ and 4a³ + 27b² ≠ 0; and, for each automorphism g of ℂ, an additive bijection P ↦ g·P of T² with x(g·P) = g(x(P)) and y(g·P) = g(y(P)). Every theta model fits its (a, b), and theta data that fit (a, b) give a theta model with g·P the map of (a).

(d) In a theta model: g·P is the map of (a) along g; 1·P = P, (gh)·P = g·(h·P), and g⁻¹ acts by the inverse; g·P = h·P if g and h agree on x(P) and y(P); m(g·P, g·Q) = g(m(P, Q)); and ζ(g·P) = g(ζ(P)) for every torsion point P (`ThetaModel.periodicZeta_act`).

Route. (a) 3.8 with A = a and B = b; the discriminant by 2.4(b); bijectivity from 3.9(d) with j = g, onto because g is. (b) 2.4(d) with p = −4a and q = −4b, where p³ − 27q² = −16(4a³ + 27b²) ≠ 0. (c) g₂(Λ_T) = s⁻⁴g₂(τ) and g₃(Λ_T) = s⁻⁶g₃(τ) (2.4(b)). (d) Points are determined by their coordinates (3.9(c)); for P, Q, P + Q ≠ 0, g carries the chord of (P, Q) with slope m(P, Q) to a chord for g·P, g·Q with sum the coordinates of g·(P + Q), and chord slopes are unique (3.9(b)); if P, Q or P + Q is 0, both sides are 0. For ζ: Q ↦ ζ(g·Q) − g(ζ(Q)) is additive on T² by the law of m, so it vanishes on torsion points, ℂ being torsion-free.

*Needs:* §§2.4, 3.8 and 3.9.

Locators: OAI26lib EC/Model.lean (Fits, Fits.g2, Fits.g3, Fits.smooth, Fits.on, Fits.chord, Fits.curve, Fits.bijective, Fits.model, exists_fits, Model.fits, Model.curve, Model.auto_eq_map, Model.auto_one, Model.auto_mul, Model.auto_inv, Model.auto_congr, Model.auto_slope, Model.auto_zeta) and EC/Atlas.lean (Model).

*Status:* T1, given 2.4.

**Checks.**

- Substituting g₂ = −4a and g₃ = −4b gives g₂³ − 27g₃² = −64a³ − 432b² = −16(4a³ + 27b²).
- (a, b) = (0, 1): theta data fitting y² = x³ + 1 have g₂(Λ_T) = 0, a lattice with j-invariant 0, and g₃(Λ_T) = −4.
- At a 2-torsion point P, ζ(P) = 0 (3.8, Checks) and g·P is again 2-torsion, so ζ(g·P) = 0 = g(ζ(P)), as (d) requires.

### Examples

y² = x³ + 1 with its point (2, 3) of order 6 (3.9); theta data with trivial gauge fitting (0, 1), whose T² is the group of complex points of y² = x³ + 1 (3.10); complex conjugation acting on T² through the coordinates (3.10(d)).

### Dependencies

3.8 needs §§2.4–2.7. 3.9 needs Mathlib's Weierstrass point group and Tau Ceti's transport of points along ring homomorphisms. 3.10 needs §§2.4, 3.8 and 3.9.

## Layer 4: environments

An environment is the arithmetic datum the collection's assemblies start from: a theta model with metrics at every place of ℂ, seed points with a Euclidean height, an auxiliary prime, a radicand, bad primes, a constant, and fields of division points. This layer states places, traces and metrized theta models; bases with their levels and their rank; adequate fields, environments and jobs; and the angles, matching and the existence statement.

### 4.11 Places, traces and metrized theta models

(a) A *place* of ℂ (`ComplexPlace`) is either an automorphism g of ℂ, with absolute value z ↦ |g(z)| (*archimedean*), or, for a prime p, a field isomorphism g : ℂ → ℂ_p, with absolute value z ↦ ‖g(z)‖ (*over p*) (`ComplexPlace.absVal`), where ℂ_p is Mathlib's `PadicComplex` with its norm extending that of ℚ_p, so ‖p‖ = 1/p. Field isomorphisms ℂ ≅ ℂ_p exist for every prime p; no p-adic uniformisation enters.

(b) For a Weierstrass curve W over ℤ and a prime p, tr_W(p) = p + 1 − #W_p, where #W_p is the number of nonsingular points of the projective reduction of W over ℤ/p, the identity included, as in Mathlib's point type `WeierstrassCurve.Affine.Point` of the reduction. At a nonsingular reduction this is the full projective point count. For a theta model, tr(p) is that of y² = x³ + ax + b, and p is *good* (`ThetaModel.IsGoodPrime`) if p ≥ 5 and p does not divide 4a³ + 27b².

(c) A *metrized theta model* (`MetrizedThetaModel`) is a theta model with functions δ_w, N_w : T² → ℝ for every place w and a natural number C_geo ≥ 1 such that: |σ(z)|_w = δ_w([z])·exp(N_w([z])) for all z ∈ ℝ² and all w; N_w(P + Q) + N_w(P − Q) = 2N_w(P) + 2N_w(Q); |a| + |b| ≤ C_geo; δ_w(P)²·max(1, |x(P)|_w) ∈ [1/C_geo, C_geo] for P ≠ 0 at every place; δ_g(P) ≤ C_geo·|g·P| and |g·P| ≤ C_geo·δ_g(P) at every archimedean place g, with |·| the norm of T² (1.1); and at a place g over p, for P ≠ 0, if p is good or ‖g(x(P))‖ > 1, then δ_g(P)²·max(1, ‖g(x(P))‖) = 1.

(d) *Consistency* (argued here). The first law of (c) does not depend on the lift z of [z]: two lifts differ by l ∈ ℤ², σ(l + z) = μ(l, z)σ(z), and μ(l, z) is a root of unity, of absolute value 1 at every place. Every metrized theta model has N_w(0) = 0, N_w(−P) = N_w(P) and N_w(2P) = 4N_w(P), and δ_w(0) = 0.

Route. (a) ℂ_p is separable, the algebraic numbers being a countable dense subset (Tau Ceti `PadicComplex.separableSpace`), hence second countable (Mathlib `UniformSpace.secondCountable_of_separable`), so #ℂ_p ≤ 𝔠 (Tau Ceti `TauCeti.mk_le_continuum_of_secondCountableTopology`); as a complete nontrivially normed field it has #ℂ_p ≥ 𝔠 (Mathlib `continuum_le_cardinal_of_nontriviallyNormedField`); so #ℂ_p = 𝔠 = #ℂ (Mathlib `Cardinal.mk_complex`); ℂ_p is algebraically closed of characteristic 0 (Mathlib `PadicComplex.isAlgClosed`), so the identity of ℚ extends to an isomorphism ℂ ≅ ℂ_p (DeligneWeightsAndPurity §0.5(ii); Tau Ceti `TauCeti.IsAlgClosed.exists_ringEquiv_extend`). (b) Definitions. (d) μ(l, z) = ε(l)φ(l, z) with ε(l) = ±1 for l ∈ ℤ² and φ(l, z) a root of unity (1.3(b), 2.5); an absolute value of a root of unity is 1. The quadratic law at P = Q = 0 gives 2N_w(0) = 4N_w(0); at P = 0 it gives N_w(Q) + N_w(−Q) = 2N_w(Q); at Q = P it gives N_w(2P) + N_w(0) = 4N_w(P). σ(0) = 0 and exp(N_w(0)) ≠ 0 give δ_w(0) = 0.

*Needs:* §§1.1, 1.3, 2.5, 2.6 and 3.10; DeligneWeightsAndPurity §0.5; Tau Ceti `TauCeti.IsAlgClosed.exists_ringEquiv_extend`, `PadicComplex.separableSpace`, `TauCeti.mk_le_continuum_of_secondCountableTopology`; Mathlib `PadicComplex`, `PadicComplex.isAlgClosed`, `PadicComplex.norm_extends'`, `UniformSpace.secondCountable_of_separable`, `continuum_le_cardinal_of_nontriviallyNormedField`, `Cardinal.mk_complex`, `AbsoluteValue`, `NormedField.toAbsoluteValue`, `WeierstrassCurve.map`, `WeierstrassCurve.Affine.Point`, `Nat.card`.

Compare: −log δ_w plays the part of the manuscript's local depth (Relation to the manuscript, below); the nearest objects of the library are the canonical point metrics and local Néron functions of HeightsRationalPointsAndObstructions §§0.23–0.24. δ_w and N_w are only asked to satisfy the laws of (c), and no identification with those is made here.

Locators: OAI26lib EC/Atlas.lean (World, World.v, shortCurve, curveTrace, Model.Good, Model.tr, Geo) and RankCircuits/Place.lean (Cp, FinEmb); EC/Extend.lean (mk_Cp, extend_pair_Cp) proves the existence clause of (a) in the collection's notation. Clause (d) is written here.

*Status:* T1 (definitions; the existence clause of (a) and clause (d) by the routes given).

**Checks.**

- The quadratic law at P = Q = 0 gives N_w(0) = 0, and then Q = P gives N_w(2P) = 4N_w(P): N_w behaves like a quadratic form, and a function with N_w(2P) = 2N_w(P) cannot satisfy the law unless it vanishes.
- For y² = x³ + 1, tr(5) = 0 and tr(7) = −4 at the good primes 5 and 7; at the bad prime 3, tr(3) = 1, while Tau Ceti's `WeierstrassCurve.frobeniusTrace` of the reduction, which counts the singular point, is 0.
- At a place g over p, ‖g(p)‖ = 1/p and ‖g(n)‖ = 1 for integers n prime to p, whatever the isomorphism g: g is the identity on ℚ.

### 4.12 Bases, levels and heights

A *base* (`ThetaBase`) is a metrized theta model with:

- a natural number r ≥ 1, a torsion-free subgroup Γ ⊆ T² of *seed points* with g·P = P for every P ∈ Γ and every automorphism g of ℂ, and an additive map ν : T² → ℝ^r (Euclidean space) with N_g(P) = |ν(P)|² at every archimedean place g and N_w(P) = 0 at every place w over a prime, for P ∈ Γ;
- an auxiliary prime ℓ ≥ 11, good for the model, with δ_g(P) < 1 for every place g over ℓ and every P ∈ Γ;
- a radicand ρ ∈ ℤ ∖ 0 with ℓ ∤ ρ, and √ρ ∈ ℂ with (√ρ)² = ρ;
- a finite set 𝔅 of bad primes containing ℓ, every prime p ∉ 𝔅 being good, at least 11 and prime to ρ;
- a natural number C ≥ 100 with r + C_geo + #𝔅 + |ρ| ≤ C, p ≤ C for p ∈ 𝔅, every v ∈ ℝ^r within distance C of ν(Γ), and δ_g(P) ≥ 1/C for every place g over a prime in 𝔅 and every nonzero torsion point P.

The *level* of n ∈ ℕ is Γ_n = {P ∈ T² : nP ∈ Γ}; the *height* of P is |ν(P)|².

(a) *The rank bound* (argued here; `ThetaBase.rank_bound`). In a base, for P ∈ Γ ∖ 0, x(P) and y(P) are rational, and the map sending 0 to the point at infinity and each nonzero P ∈ Γ to (x(P), y(P)) is an injective group homomorphism of Γ into Mathlib's points over ℚ of y² = x³ + ax + b. That group contains r ℤ-linearly independent points.

Route. (a) For P ∈ Γ ∖ 0 and every automorphism g of ℂ, g(x(P)) = x(g·P) = x(P), so x(P) ∈ ℚ, the fixed field of the automorphisms of ℂ being ℚ (Tau Ceti `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed`, ℚ being perfect); likewise y(P). By 3.9(d) with j : ℚ → ℂ, applied to Mathlib's points over ℚ (a curve of type (a, b) over ℚ on itself) and to T² (3.10(a)), Γ lies in the image of an injective homomorphism from the rational points, which gives the embedding. ν(Γ) is a subgroup of ℝ^r within distance C of every vector, so it spans ℝ^r: a unit vector e orthogonal to its span would put (C + 1)e at distance at least C + 1 from it. A spanning set contains a basis ν(P₁), …, ν(P_r), and the P_i are then ℤ-linearly independent in Γ, ν being additive.

*Needs:* §§3.9, 3.10 and 4.11; Tau Ceti `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed`; Mathlib `EuclideanSpace`, `LinearIndependent`, `Submodule.span`.

Compare: a base does not ask that |ν|² be the Néron–Tate height of HeightsRationalPointsAndObstructions §0.19; it asks only that it be the archimedean N on Γ.

Locators: OAI26lib EC/Atlas.lean (Base, Base.level, Base.height). Clause (a) is written here.

*Status:* T1 (definition; (a) argued here).

**Checks.**

- C-density rules out containment of ν(Γ) in a proper linear subspace, whose orthogonal complement contains vectors arbitrarily far from it; in particular Γ ≠ 0, so the model's curve has a rational point of infinite order.
- The level Γ_0 is all of T² (0·P = 0 ∈ Γ), while Γ_1 = Γ: levels grow with divisibility, and Γ_n ⊇ G_n.
- A base with r = 2 needs two independent seed points: if Γ is cyclic, ν(Γ) lies on a line in ℝ², and points of ℝ² far from that line violate C-density.

### 4.13 Adequate fields, environments and jobs

(a) A field K of characteristic 0 is *unramified at a prime p* in the collection's sense if, for every ring homomorphism e : K → ℂ_p, the only automorphism h of K with ‖e(h(x)) − e(x)‖ < 1 for all x with ‖e(x)‖ ≤ 1 is the identity. *For Galois fields* (argued here): if K is a number field Galois over ℚ, then for each e the automorphisms h with this property form the inertia group of the prime 𝔓_e = {x ∈ O_K : ‖e(x)‖ < 1}, every prime of O_K above p is some 𝔓_e, and so K is unramified at p in the collection's sense if and only if p is unramified in K.

(b) For a base, k ∈ ℕ and d = ℓ^k, the *full level* of k is 32d^32. A subfield S ⊆ ℂ is *adequate for k* if: S is a number field, Galois over ℚ; S is unramified at every prime outside 𝔅; [S : ℚ] divides C·ℓ^(kC); and S contains every z with z^(d^(256+ℓ)) = 1, √ρ, x(P) and y(P) for P in the level of the full level, σ(z) for [z] in it, and φ(z, w) for [z], [w] in it.

(c) An *environment* is a base with a subfield S_k ⊆ ℂ for each k ∈ ℕ, adequate for k whenever k ≥ C. A *job* of an environment is a natural number k ≥ C together with an *auxiliary torsion point* b_J, a point of T² of order exactly d⁸ for d = ℓ^k (one exists by 1.1(c)). With it come: the *main* and *full levels* N′ = 32d⁴ and N = 32d^32, and the groups main = Γ_(N′) and full = Γ_N; the *test primes*, the p ∉ 𝔅 with p ≤ d; the field K = S_k with its inclusion ι : K → ℂ, the map ℂ → K equal to ι⁻¹ on S_k and to 0 off it, and the group Gal(K/ℚ).

(d) For a base, n, m ∈ ℕ, P ∈ T² and an automorphism g of ℂ: points of G_n (n ≥ 1) are torsion; g·P ∈ G_n if and only if P ∈ G_n; Γ ⊆ Γ_n and G_n ⊆ Γ_n; nP ∈ Γ_m if and only if P ∈ Γ_(mn); Γ_n ⊆ Γ_m if n divides m; a torsion point of Γ_n is in G_n; g·P ∈ Γ (resp. Γ_n) if and only if P ∈ Γ (resp. Γ_n); g·P − P ∈ G_n for P ∈ Γ_n; for n ≥ 1, ν vanishes on G_n and ν(g·P) = ν(P) for P ∈ Γ_n; ℓ ≤ C, r ≤ C, C_geo ≤ C and C ≥ 1; ℓ is odd; and p ∉ 𝔅 implies p ≠ ℓ. For a job: k ≥ 100; ℓ ≤ k < d; d is odd and d ≥ 100; ℓ | d | N′ | N; main ⊆ full, both stable under the automorphisms of ℂ; p ∉ 𝔅 is prime to N; b_J ∈ G_(d⁸) ⊆ G_N, so b_J ∈ full; n·b_J ∉ main for every integer n with 1 ≤ |n| ≤ d³, so b_J ∉ main and b_J ≠ 0. Fields: x(P), y(P) ∈ S_k for P ∈ full; √ρ ∈ S_k; σ(z), φ(z, w) and ψ_z(w) lie in S_k for [z], [w] ∈ full; ι⁻¹ and ι are mutually inverse on S_k; K is countable; each embedding e : K → ℂ extends to an automorphism of ℂ and equals ι∘h for some h ∈ Gal(K/ℚ); each ring homomorphism e : K → ℂ_p extends to an isomorphism ℂ ≅ ℂ_p; for every family (act(h))_(h ∈ Gal(K/ℚ)) of automorphisms of ℂ with act(h)∘ι = ι∘h, act(1) is the identity and act(hh′) = act(h)∘act(h′) on S_k; S_k is stable under the automorphisms of ℂ; z ∈ S_k if every automorphism of ℂ fixing S_k pointwise fixes z; such automorphisms fix every P ∈ full; act(1)·P = P and act(hh′)·P = act(h)·(act(h′)·P) for P ∈ full; χ_n has values in S_k when n divides N; ζ(P) ∈ S_k for torsion P ∈ full, and m(P, Q) ∈ S_k for P, Q ∈ full; K contains the square root φ((1, 0), (0, 1/2)) = i of −1 and is totally complex.

Route. (a) For K finite Galois over ℚ, the valuation ring {x : ‖e(x)‖ ≤ 1} of K is the localisation of O_K at 𝔓_e; an h with the property maps it into itself (the ultrametric inequality), hence onto it as h has finite order, and acts trivially on its residue field; conversely an element of the inertia group does so. Every prime above p is some 𝔓_e, as K embeds in ℂ_p through each completion; and the inertia groups are trivial exactly when p is unramified (Mathlib `Ideal.card_inertia_eq_ramificationIdxIn`). (d) Levels: Γ is torsion-free and fixed by every g; for nP ∈ Γ, n(g·P − P) = g·(nP) − nP = 0; ℝ^r is torsion-free. Numbers: ℓ ∈ 𝔅 gives ℓ ≤ C; 1 ≤ r ≤ C; ℓ ≥ 11 is odd; k ≥ C ≥ 100 and C ≥ ℓ; k < 2^k ≤ ℓ^k = d; N = 2⁵ℓ^(32k), and p ∉ 𝔅 has p ≥ 11 and p ≠ ℓ; if n·b_J ∈ main with 1 ≤ n ≤ d³, then n·b_J is a torsion point of Γ_(N′), so N′n·b_J = 0 and d⁸ | N′n, while 0 < N′n = 32d⁴n ≤ 32d⁷ < d⁸ as d ≥ 100 > 32; for negative n use −n. Fields: adequacy for k (k ≥ C); ψ_z(w) = σ(w + z)φ(z, w) with [w + z] ∈ full; K is algebraic over ℚ, hence countable; extensions of embeddings: #ℂ = #ℂ_p = 𝔠 (as in the route of 4.11(a)) and the extension of embeddings (DeligneWeightsAndPurity §0.5(ii); Tau Ceti `TauCeti.IsAlgClosed.exists_ringEquiv_extend`); fixed fields: Tau Ceti `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed` over S_k; embeddings of a Galois K into ℂ differ by Gal(K/ℚ) (Mathlib `Normal.algHomEquivAut`); an automorphism fixing S_k fixes x(P) and y(P), hence P (3.10(d)); ζ and m by 3.10(d); χ_n(P, Q) = φ(Q̃, P̃)^(2n) with [P̃], [Q̃] ∈ G_n ⊆ full; φ((1, 0), (0, 1/2))² = φ((1, 0), (0, 1)) = exp(πi) = −1 with [(0, 1/2)] ∈ G₂ ⊆ full, and a real embedding cannot send it to a square root of −1.

*Needs:* §§1.1, 1.3, 2.6, 3.9, 3.10, 4.11 and 4.12; DeligneWeightsAndPurity §0.5; Tau Ceti `TauCeti.IsAlgClosed.exists_ringEquiv_extend`, `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed`, `PadicComplex.separableSpace`, `TauCeti.mk_le_continuum_of_secondCountableTopology`; Mathlib `UniformSpace.secondCountable_of_separable`, `continuum_le_cardinal_of_nontriviallyNormedField`, `Cardinal.mk_complex`, `NumberField`, `IsGalois`, `Normal.algHomEquivAut`, `Ideal.card_inertia_eq_ramificationIdxIn`, `Module.finrank`, `NumberField.IsTotallyComplex`, `addOrderOf`.

Locators: OAI26lib EC/Atlas.lean (fullLevel, UnramifiedAt, Adequate, Env, Job, Job.d, Job.mainN, Job.fullN, Job.main, Job.full, Job.Test, Job.b, Job.b_order, Job.K, Job.incl, Job.read, Job.Gal) and EC/Job.lean (its lemmas, from torsion_of_grid to the instance IsTotallyComplex); EC/Extend.lean (extend_pair, extend_pair_Cp, exists_of_fixed) proves the extensions and fixed fields in the collection's notation. The collection fixes the auxiliary torsion point and the extensions by choice; here the first is a datum of the job and the second are quantified. The clause of (a) for Galois fields is written here.

*Status:* T1; the clause of (a) for Galois fields argued here.

**Checks.**

- 4 ≤ 32 and 8 ≤ 32 give N′ | N and d⁸ | N; 32d⁷ < d⁸ because 32 < 100 ≤ d.
- For K = ℚ(i), the conjugation h lies in the inertia group of the prime above 2 (at x = i, e(h(i)) − e(i) = −2e(i) has norm 1/2 under any e : K → ℂ₂), so K is not unramified at 2 in the collection's sense, and 2 ramifies in ℚ(i); under e : K → ℂ₅ the same difference has norm 1, so h fails the condition, and 5 is unramified in ℚ(i).
- For K = ℚ(∛2), which is not Galois, Aut(K/ℚ) = 1, so K is unramified at 3 in the collection's sense although 3 ramifies in K: the clause of (a) needs the Galois hypothesis.

### 4.14 Angles, matching and the existence statement

(a) For a theta model and a prime p, θ_p = arccos(tr(p)/(2√p)), with Mathlib's `Real.arccos` (equal to π below −1 and to 0 above 1). For a base, p is *flipped* if ρ is not a square in ℤ/p (0 counts as a square); the *angle* α_p is θ_p + π if p is flipped and θ_p otherwise; the base is *untwisted* if ρ = 1.

(b) A base E *matches* a Weierstrass curve W over ℤ with r ∈ ℕ if r = 0 or (r is the rank r_E of E and E is untwisted), and 2√p·cos α_p = tr_W(p) for every prime p ∉ 𝔅.

(c) W is *admissible* if a₁ = a₂ = a₃ = 0 and Δ(W) ≠ 0, with Mathlib's discriminant `WeierstrassCurve.Δ`, here −16(4a₄³ + 27a₆²).

(d) *The existence statement*, for the Hamel projection β fixed throughout: for every admissible W, every r ∈ ℕ and every ℤ-linearly independent family P₁, …, P_r of points of W over ℚ (Mathlib's points of the base change of W to ℚ, the point at infinity included), some environment (4.13(c)) matches W with r. It is stated as a proposition attached to β, and no route is given.

(e) *Traces at the good primes* (argued here). For p ∉ 𝔅, p is good for the base's model, so |tr(p)| ≤ 2√p and 2√p·cos θ_p = tr(p). Matching therefore says: r = 0 or (r = r_E and ρ = 1), and tr_W(p) = (ρ/p)·tr(p) for every p ∉ 𝔅, with (ρ/p) = ±1 as p is odd and prime to ρ; in particular tr_W(p) = tr(p) for p ∉ 𝔅 when r ≥ 1. In standard terms, for p ∉ 𝔅, tr(p) is the Frobenius trace modulo p of y² = x³ + ax + b, θ_p its Frobenius angle, and (ρ/p)·tr(p) the Frobenius trace modulo p of the quadratic twist by ρ, y² = x³ + ρ²ax + ρ³b.

Route. (e) A good p has p ≥ 5 and p ∤ 4a³ + 27b², so the reduction of y² = x³ + ax + b is elliptic and tr(p) is Tau Ceti's Frobenius trace of the reduction (`WeierstrassCurve.frobeniusTrace_eq_card_point`); the Hasse bound (EllipticCurves Layer 3; Tau Ceti `WeierstrassCurve.abs_frobeniusTrace_le_two_mul_sqrt_card`, `WeierstrassCurve.hasse_bound`) gives |tr(p)| ≤ 2√p, so cos θ_p = tr(p)/(2√p) (Mathlib `Real.cos_arccos`). If p is flipped, (ρ/p) = −1 and cos α_p = −cos θ_p; otherwise (ρ/p) = 1, ρ being prime to p. The twist: Tau Ceti `WeierstrassCurve.frobeniusTrace_quadraticTwistOf_zero_neg_div_four` at d = ρ, whose twist of y² = x³ + ax + b has a₄ = ρ²a and a₆ = ρ³b; compare Tau Ceti `WeierstrassCurve.frobeniusAngle` for curves over ℚ.

*Needs:* §§4.11, 4.12 and 4.13; EllipticCurves Layer 3; Tau Ceti `WeierstrassCurve.frobeniusTrace_eq_card_point`, `WeierstrassCurve.abs_frobeniusTrace_le_two_mul_sqrt_card`, `WeierstrassCurve.hasse_bound`, `WeierstrassCurve.frobeniusTrace_quadraticTwistOf_zero_neg_div_four`; Mathlib `Real.arccos`, `Real.cos_arccos`, `quadraticChar`, `WeierstrassCurve.Δ`, `WeierstrassCurve.map`, `LinearIndependent`.

The last step of the collection's proof of the arithmetic joint statement of RankAndOrderOfVanishing §5.3, which gives its rank and zero statements, takes the existence statement as a hypothesis (OAI26lib RankCircuits/Analytic/HW.lean, arithmetic_of_window); the collection supplies it by a closed term (OAI26lib EC/Existence.lean, existence, a locator only). The base's own curve y² = x³ + ax + b need not be W: matching asks only for the traces of (e), and that curve has rank at least r_E ≥ 1 over ℚ (4.12(a)).

Locators: OAI26lib EC/Atlas.lean (Model.θ, Base.flip, Base.angle, Base.Untwisted, Base.Matches, Admissible, Existence). Clause (e) is written here.

*Status:* (a)–(c) T1 (definitions); (e) argued here, given EllipticCurves Layer 3; (d) T3.

**Checks.**

- For r = 0 the independent family is empty and matching imposes no untwistedness, while r_E is still positive by the definition of a base.
- For y² = x³ + 1 and ρ = −1: −1 is not a square modulo 7, so 7 is flipped, θ_7 = arccos(−2/√7), and 2√7·cos α_7 = 4, which is the trace modulo 7 of the twist y² = x³ − 1 (affine points (1, 0), (2, 0), (4, 0) and the point at infinity): (−1/7)·(−4) = 4, the relation of (e). Its argument uses only that p is good and prime to ρ, which 7 is here, although 7 lies in 𝔅, every prime outside 𝔅 being at least 11.
- With a₁ = a₂ = a₃ = 0, Mathlib's b₂ = 0, b₄ = 2a₄, b₆ = 4a₆ and b₈ = −a₄², so Δ = −8b₄³ − 27b₆² = −16(4a₄³ + 27a₆²); for y² = x³ + 1 it is −432.
- At p = 5 for y² = x³ + 1, tr(5) = 0 and θ_5 = π/2: the angle is defined by arccos, not by a branch of the argument, so θ_p ∈ [0, π].

### Examples

The relation tr_W(p) = (ρ/p)·tr(p) at the good primes of a base (4.14(e)); the computation of N′, N and the order d⁸ of an auxiliary torsion point for ℓ = 11 and k = C (4.13); the field ℚ(i), unramified at 5 and not at 2 in the collection's sense (4.13(a)).

### Dependencies

4.11 needs §§1.1, 1.3, 2.5, 2.6 and 3.10, DeligneWeightsAndPurity §0.5, and the Tau Ceti and Mathlib declarations named there, among them those giving #ℂ_p = 𝔠. 4.12 needs §§3.9, 3.10 and 4.11 and Tau Ceti's fixed fields. 4.13 needs §§1.1, 1.3, 2.6, 3.9, 3.10, 4.11 and 4.12, DeligneWeightsAndPurity §0.5, and the Tau Ceti and Mathlib declarations named there. 4.14 needs §§4.11–4.13 and EllipticCurves Layer 3.

## Relation to the manuscript

OAI26BSD §3.2, "Evaluating sections on a translated torsion grid" (p. 24), fixes an elliptic curve over a number field with an algebraic parameter at the origin, rigidifies the line bundle of the origin by the leading coefficient of its canonical section σ, and the manuscript states Theorem 3.7, "Elliptic transfer" (pp. 25–26): for the grid E[d], an auxiliary torsion point b, the jet evaluations of Definition 3.4 and the transfer of Definition 3.5 (p. 25), it bounds the denominators and archimedean norms of the transfer matrix and its inverse, bounds sections away from the grid, localises the transfer at infinity up to errors of small relative rank and small operator norm, and for one jet order gives the action of the transfer on the characters of the grid (Definition 3.6, p. 25) by an eigenvalue formula in four values of σ. The jet evaluations, transfer operators and estimates of Definitions 3.4–3.5 and Theorem 3.7 are outside this roadmap. The differences, one each:

1. The manuscript rigidifies σ algebraically; here σ is an explicit function on ℝ², built from θ, the gauge and the phase (2.5–2.6), with D_(1,0)σ(0) = 1 in the chart κ.
2. The manuscript's characters of the grid come from the trivialised Poincaré fibre (Definition 3.6, p. 25); here the Weil pairing χ_n is defined by the phase (1.3).
3. The manuscript constructs the canonical metric after Definition 3.8 (§3.3.1.1, p. 31) and defines the local depth and the canonical height (Definition 3.9, p. 32); here δ_w and N_w are data subject to the laws of 4.11(c).
4. Definition 3.10 (p. 32) takes a power of two and a product of powers of 5 and 7 for the levels of the division points and the auxiliary torsion; here d = ℓ^k for one prime ℓ ≥ 11, the main and full levels are 32d⁴ and 32d^32, and the auxiliary torsion point has order ℓ^(8k).
5. Lemma 3.11 (p. 32) bounds the degree of the common field by a power of the level, bounds its root discriminant and an integral basis, and allows ramification in a fixed set containing 2, 3, 5 and 7; adequacy (4.13(b)) asks instead that the degree divide C·ℓ^(kC), unramifiedness outside 𝔅, and the listed memberships.
6. §3.3.1.5 (display (3.5), p. 36) approximates an orthonormal family for the Néron–Tate pairing by division points of lifts of a basis of the rational points modulo torsion; here seed points and ν with C-dense image take its place (4.12).
7. Definition 3.15 (p. 37) calls test primes the primes outside the exceptional set at which the number of points of the reduction is below both auxiliary prime powers; here test primes are the p ∉ 𝔅 with p ≤ d.
8. The radicand, the angles and the matching of 4.14 have no counterpart in §§3.2–3.3 of the manuscript.

## Downstream consumers

The family cites this roadmap in its own numbering, §n being the section with minor id n (Conventions).

- EllipticCurveEnvironmentsPartII, the next part of this family: it uses 1.1–4.11 throughout (the torus, the phase, theta data, S(d, z), slopes, theta models, places and metrized theta models), states the addition law and the theta sections of a theta model, the dimension of S(d, z), discs, good primes, quadratic functions and estimates, and constructs a metrized theta model over every theta model, the datum 4.11(c) posits.
- EllipticCurveEnvironmentsPartIII: it uses 1.1 and 2.5–4.14 and takes the existence statement 4.14(d) as a hypothesis for its environments for every elliptic curve over ℚ.
- LocalDifferentsThroughEmbeddings: its worlds are the places of 4.11(a), and it uses the clause of 4.13(a) for Galois fields.
- EllipticCurveTorsorPoints and its Parts III, IV and V: they use 1.1, 1.3, 2.5–2.7, 3.9(c), 3.10(a)–(d) and 4.11, in particular 4.11(c).
- ArcsAndDiscsOnAmbientAbelianVarieties: it uses the places of 4.11(a).
- PreparationAtComplexPlaces and its Part II: they use 1.1, in particular 1.1(b), 3.10, in particular 3.10(c), and 4.11.
- RestrictionToSynchronizedIntervalsPartII: it uses 1.1(b), 4.12 and 4.13, with 4.13(a)–(d).

## Scope and ownership

This roadmap owns the collection's presentation of a short integral elliptic curve on the real torus: the torus with its grids and division (1.1); bicharacters with their orthogonality (1.2); Hamel projections, the phase and the Weil pairing of the grids with its comparison to the analytic Weil pairing (1.3); theta data, the frame bicharacters, σ, ψ_z, the coordinates and ζ on T², multipliers, changes of frame, local expressions, theta sections and regularity (2.5); their calculus (2.6); division, gluing, factorisation and the comparison with Tau Ceti's theta functions (2.7); the coordinates and the chord law on T² (3.8); curves given by coordinates over a field, with their comparison with Mathlib's point group (3.9); theta models with the action of the automorphisms of ℂ (3.10); places of ℂ, traces, metrized theta models (4.11); bases, levels, heights and the rank bound (4.12); the collection's unramifiedness, adequate fields, environments and jobs (4.13); angles, matching, admissible curves and the existence statement (4.14). The statements of 2.4 are specialisations of results owned elsewhere, stated here in the normalisation the later sections use.

Stated by other roadmaps and cited: Jacobi's θ₁ with its series, parity, quasi-periodicity, products and zeros (SpecialFunctionsTheta §§1.1–1.3, 4.1 and 4.2); Liouville's first theorem, Weierstrass's ζ with its quasi-periods, and the addition theorems of ℘ and ℘′ (EllipticFunctionsLiouvilleTheory §§2.1, 3.1 and 4.3); the chord law with ζ-slope at every pair z, w with z, w, z + w outside the lattice, the tangent case z − w ∈ Λ and the identity for ℘″ included (EllipticFunctionsLiouvilleTheory §4.5); the uniformisation of complex elliptic curves (ModularForms §10D); the lattice Weierstrass model, homotheties and the analytic Weil pairing (ModularCurvesPartII §§1.1, 1.3 and 1.5); the Hasse bound (EllipticCurves Layer 3); the extension of embeddings into ℂ (DeligneWeightsAndPurity §0.5).

Already in the library and cited, not restated: Mathlib's circle `UnitAddCircle` with its norm, additive characters and their orthogonality, linear functionals over ℚ, the algebraic closedness of ℂ, torsion submodules and roots of unity, `PeriodPair` with ℘, ℘′, g₂, g₃ and the Weierstrass differential equation, `WeierstrassCurve` with its point group, base change, discriminant and changes of variables, `PadicComplex`, second countability of separable uniform spaces, the lower bound 𝔠 for the cardinality of a complete nontrivially normed field, `Real.arccos`, inertia groups and Galois embeddings; Tau Ceti's θ₁ and its laws, the period pair (τ, 1) of a point of ℍ, the uniformisation `PeriodPair.weierstrassPointEquiv`, the Weierstrass curve of a lattice with its point map and the torsion of that map, the Weil pairing `TauCeti.Isogeny.weilPairing` of an elliptic curve over a separably closed field, equal values of ℘ and zeros of ℘′, homogeneity, Weierstrass's ζ with its principal part at 0, its oddness and quasi-periods, the addition theorems of ζ, ℘ and ℘′ off the tangent case, lattices with given invariants and the homothety of every lattice to some Λ_τ, theta functions with characteristics `TauCeti.thetaSections`, transport of points along ring homomorphisms, the separability of ℂ_p, the upper bound 𝔠 for the cardinality of a second-countable T₀ space, isomorphisms of algebraically closed fields extending embeddings, fixed fields of automorphism groups, the Frobenius trace and the Hasse bound, and the trace of a quadratic twist.

Compared, not used as prerequisites: the product formula through the sigma function (EllipticFunctionsLiouvilleTheory §3.2) and theta functions of order N with characteristics (SpecialFunctionsTheta §1.5), compared in 2.7; the sign of the lattice sigma function (ModularCurvesPartII §1.4a), compared in a Check of 2.5; the oddness of ζ in the route of SpecialFunctionsLame §5.1, cited in the route of 2.4(c) beside the Tau Ceti declaration that states it; the Néron–Tate height, canonical point metrics and local Néron functions (HeightsRationalPointsAndObstructions §§0.19, 0.23 and 0.24), compared in 4.11 and 4.12.

This roadmap does not treat: the proof of the existence statement 4.14(d), or the arithmetic and analytic constructions the collection makes from an environment; the general theory of theta functions on complex tori; places of number fields, heights and product formulas; the jet evaluations, transfer operators and estimates of the manuscript's §3.2.

## Exact supplier contracts

### From Mathlib

- `UnitAddCircle`, `AddCircle.norm_eq`, `AddCircle.equivIco`, `QuotientAddGroup.isOpenMap_coe`, `ZMod.toAddCircle` (1.1): the circle ℝ/ℤ with its norm, the lift to [−1/2, 1/2), openness of quotient maps, and the embedding of ℤ/n into the circle.
- `AddChar`, `AddChar.sum_eq_ite`, `Finset.prod` (1.2): additive characters, and the sum of a character over a finite group into a domain is #A or 0.
- `Module.Projective.exists_dual_eq_one`, `Complex.exp` (1.3): a linear functional over ℚ taking the value 1 at a given nonzero vector.
- `Complex.isAlgClosed`, `Submodule.torsionBy`, `rootsOfUnity` (1.3(d)): ℂ is algebraically closed, hence separably closed, as Tau Ceti's Weil pairing requires; the n-torsion of an abelian group; the n-th roots of unity of a field.
- `PeriodPair.weierstrassP`, `PeriodPair.derivWeierstrassP`, `PeriodPair.g₂`, `PeriodPair.g₃`, `PeriodPair.weierstrassP_coe`, `PeriodPair.derivWeierstrassP_coe`, `PeriodPair.derivWeierstrassP_sq`, `UpperHalfPlane` (2.4, 2.5, 3.8): ℘ and ℘′ of a period pair, with value 0 at lattice points, and ℘′² = 4℘³ − g₂℘ − g₃ off the lattice.
- `WeierstrassCurve.VariableChange` (2.4(d), second route): changes of Weierstrass coordinates.
- `AnalyticAt`, `HasDerivAt`, `dslope`, `Complex.differentiableOn_dslope` (2.6, 2.7): analyticity and the analytic extension of a difference quotient.
- `WeierstrassCurve`, `WeierstrassCurve.map`, `WeierstrassCurve.Affine.Point`, `WeierstrassCurve.Affine.slope`, `WeierstrassCurve.Affine.Point.add_some`, `WeierstrassCurve.Δ` (3.9, 4.11, 4.14): Weierstrass curves, base change, the point group with the zero point and the nonsingular affine points, the slope and the sum formula, and the discriminant.
- `PadicComplex`, `PadicComplex.isAlgClosed`, `PadicComplex.norm_extends'`, `Cardinal.mk_complex`, `AbsoluteValue`, `NormedField.toAbsoluteValue`, `Nat.card` (4.11): ℂ_p, algebraically closed, with its norm extending that of ℚ_p; #ℂ = 𝔠; absolute values; cardinalities.
- `UniformSpace.secondCountable_of_separable` (Mathlib/Topology/UniformSpace/Cauchy.lean), `continuum_le_cardinal_of_nontriviallyNormedField` (Mathlib/Topology/Algebra/Module/Cardinality.lean) (4.11(a), 4.13(d)): a separable uniform space with countably generated uniformity is second countable; a complete nontrivially normed field has at least 𝔠 elements. With Tau Ceti `PadicComplex.separableSpace` and `TauCeti.mk_le_continuum_of_secondCountableTopology` they give #ℂ_p = 𝔠.
- `EuclideanSpace`, `LinearIndependent`, `Submodule.span` (4.12): Euclidean space and linear independence.
- `NumberField`, `IsGalois`, `Normal.algHomEquivAut`, `Ideal.card_inertia_eq_ramificationIdxIn`, `Module.finrank`, `NumberField.IsTotallyComplex`, `addOrderOf` (4.13): number fields, Galois extensions, embeddings of a normal extension as automorphisms, the order of inertia groups as ramification index, degrees, totally complex fields and orders of elements.
- `Real.arccos`, `Real.cos_arccos`, `quadraticChar` (4.14): the clamped arccosine, cos(arccos x) = x on [−1, 1], and the quadratic character.

### From Tau Ceti

- `TauCeti/Analysis/SpecialFunctions/JacobiTheta/`: `TauCeti.jacobiThetaOne`, `TauCeti.jacobiThetaOne_neg`, `TauCeti.jacobiThetaOne_add_lattice`, `TauCeti.jacobiThetaOne_eq_mul_sin_mul_tprod_cos`, `TauCeti.jacobiThetaOne_eq_zero_iff`, `TauCeti.deriv_jacobiThetaOne_zero_ne_zero`, `TauCeti.deriv_jacobiThetaOne_ne_zero_of_eq_zero` (2.4(a)): θ₁(z|τ), odd in z, quasi-periodic on πℤ + πτℤ with θ₁(z + (m + nτ)π) = (−1)^(m+n)e^(−πiτn²)e^(−2inz)θ₁(z), equal to 2q₀^(1/4)∏(1 − Qⁿ)·sin z·∏(1 − 2Qⁿcos 2z + Q²ⁿ) for Im τ > 0, vanishing exactly at (m + nτ)π, with simple zeros and θ₁′(0|τ) ≠ 0.
- `TauCeti/Analysis/Complex/UpperHalfPlane/PeriodPair.lean`: `UpperHalfPlane.periodPair` (1.3(d), 2.4, 2.5: the period pair (τ, 1) of τ ∈ ℍ, with lattice ℤτ + ℤ), `PeriodPair.weierstrassP_smul`, `PeriodPair.derivWeierstrassP_smul`, `PeriodPair.g₂_smul`, `PeriodPair.g₃_smul` (homogeneity under c ∈ ℂˣ) (2.4(b)), `PeriodPair.exists_lattice_eq_smul_periodPair` (every lattice is c(ℤτ + ℤ) for some c ∈ ℂˣ and τ ∈ ℍ) (2.4(d)).
- `TauCeti/Analysis/SpecialFunctions/Elliptic/`: `PeriodPair.weierstrassPointEquiv` (ℂ/Λ ≃+ E_Λ(ℂ) through z ↦ (℘(z), ℘′(z)/2)), `PeriodPair.weierstrassCurve_Δ_ne_zero`, `PeriodPair.weierstrassP_eq_weierstrassP_iff` (for z, w ∉ Λ, ℘(z) = ℘(w) iff z − w ∈ Λ or z + w ∈ Λ), `PeriodPair.derivWeierstrassP_eq_zero_iff` (℘′(z) = 0 iff 2z ∈ Λ), `PeriodPair.deriv_derivWeierstrassP` (℘″ = 6℘² − g₂/2 off Λ), `PeriodPair.weierstrassZeta_add_coe`, `PeriodPair.hasSumLocallyUniformly_weierstrassZeta` (ζ is the locally uniform sum over l ∈ Λ of 1/(z − l) + 1/l + z/l², the term of l = 0 being 1/z), `PeriodPair.weierstrassZeta_neg`, `PeriodPair.exists_g₂_g₃_eq` (for a³ − 27b² ≠ 0 a period pair with g₂ = a and g₃ = b) (2.4).
- `TauCeti/Analysis/SpecialFunctions/Elliptic/Uniformization.lean`, `TauCeti/Analysis/SpecialFunctions/Elliptic/Torsion.lean`: `PeriodPair.weierstrassCurve` (the curve y² = x³ − (g₂/4)x − g₃/4 of a lattice Λ, with its instance that it is elliptic), `PeriodPair.weierstrassPoint` (z ↦ (℘(z), ℘′(z)/2) for z ∉ Λ and z ↦ O for z ∈ Λ), `PeriodPair.nsmul_weierstrassPoint_eq_zero_iff` (n kills the point of z exactly when nz ∈ Λ) (1.3(d)).
- `TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/MulByInt/WeilPairing/Basic.lean`: `TauCeti.Isogeny.weilPairing` (1.3(d)): for an elliptic curve W over a separably closed field F and N ≥ 1 with N ≠ 0 in F, the pairing e_N(S, T) = τ_S^*g_T/g_T on the N-torsion of the point group, where g_T has divisor [N]^*(T) − [N]^*(O) and τ_S is the translation X ↦ X + S, additive in each variable, with values in the N-th roots of unity of F.
- `TauCeti/Analysis/Complex/Theta/Sections.lean`: `TauCeti.thetaSections` (2.7(d)): for k ∈ ℕ, τ ∈ ℂ and real α, β, the entire s with s(z + 1) = e(α)s(z) and s(z + τ) = e(β − kτ/2 − kz)s(z).
- `TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Point/MapAlong.lean`: `WeierstrassCurve.Affine.Point.mapAlongHom`, `WeierstrassCurve.Affine.Point.mapAlongHom_injective` (3.9(d)): for an injective ring homomorphism of fields f, the point group homomorphism W(F) → (W.map f)(K), injective.
- `TauCeti/FieldTheory/IsAlgClosed/Embedding.lean`: `TauCeti.IsAlgClosed.exists_ringEquiv_extend` (4.11, 4.13): for a countable commutative ring K, uncountable algebraically closed fields E, L of equal cardinality and injective f : K → E, g : K → L, an isomorphism E ≅ L carrying f to g.
- `TauCeti/FieldTheory/IsAlgClosed/Automorphism.lean`: `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed` (4.12, 4.13): for an algebraically closed Ω over a perfect field K, the elements fixed by every K-automorphism of Ω are those of K.
- `TauCeti/NumberTheory/Padics/Complex/Basic.lean`: `PadicComplex.separableSpace` (4.11(a), 4.13(d)): ℂ_p is separable, the algebraic numbers being a countable dense subset.
- `TauCeti/Topology/Bases.lean`: `TauCeti.mk_le_continuum_of_secondCountableTopology` (4.11(a), 4.13(d)): a second-countable T₀ space has at most 𝔠 points.
- `TauCeti/AlgebraicGeometry/EllipticCurve/`: `WeierstrassCurve.frobeniusTrace_eq_card_point` (PointCount.lean: on an elliptic model over a finite field the trace is q + 1 minus the number of Mathlib points), `WeierstrassCurve.abs_frobeniusTrace_le_two_mul_sqrt_card` and `WeierstrassCurve.hasse_bound` (HasseBound.lean), `WeierstrassCurve.frobeniusTrace_quadraticTwistOf_zero_neg_div_four` (CharacterSum.lean: in odd characteristic the twist with a₄ ↦ d²a₄, a₆ ↦ d³a₆ has trace χ(d)·a_q), `WeierstrassCurve.frobeniusAngle` (FrobeniusAngle.lean, compared) (4.11, 4.14). Tau Ceti's `WeierstrassCurve.frobeniusTrace` counts every projective point of the reduction, the singular one included, and agrees with tr_W(p) at a nonsingular reduction only.

### From TauCetiRoadmap.SpecialFunctionsTheta

- §§1.1–1.3 and 4.1–4.2 (2.4(a)): θ₁, its series, holomorphy, parity, quasi-periodicity, the triple product, the products, the zeros and their simplicity, and the theta constants, implemented by the Tau Ceti declarations above.
- §1.5 (compared in 2.7): theta functions of order N with characteristics in {0, 1}.

### From TauCetiRoadmap.SpecialFunctionsLame

- §5.1 (named in the route of 2.4(c), not a prerequisite): its route uses the oddness of Tau Ceti's ζ, `PeriodPair.weierstrassZeta_neg`, which is the prerequisite of 2.4.

### From TauCetiRoadmap.EllipticFunctionsLiouvilleTheory

- §2.1 (2.4(c), 2.7(b)): an entire function with every lattice vector as a period is constant.
- §3.1 (2.4(c)): Weierstrass's ζ with ζ′ = −℘ off Λ and ζ(z + l) = ζ(z) + η(l). Its simple poles of residue 1 on Λ, which §3.1 uses in its route, are taken from Tau Ceti `PeriodPair.hasSumLocallyUniformly_weierstrassZeta` and `PeriodPair.weierstrassZeta_add_coe`.
- §4.3 (2.4(c)): the addition theorems of ℘ and ℘′ for z, w ∉ Λ with ℘(z) ≠ ℘(w).
- §4.5 (2.4(c)): the chord law with ζ-slope. For a lattice Λ and z, w ∈ ℂ with z, w, z + w ∉ Λ, with m = 2(ζ(z + w) − ζ(z) − ζ(w)) for Tau Ceti's ζ: ℘′(z) − ℘′(w) = m(℘(z) − ℘(w)), ℘(z + w) = m²/4 − ℘(z) − ℘(w), ℘′(z + w) = m(℘(z) − ℘(z + w)) − ℘′(z) and ℘″(z) = 2(℘(z) − ℘(z + w))(℘(z) − ℘(w)) + m℘′(z); so m is the slope of the chord when ℘(z) ≠ ℘(w) and of the tangent when z − w ∈ Λ. Used at the lattice Λ_τ, with L in place of ζ_Λ by the route of 2.4(c).
- §3.2 (compared in 2.7): the product formula through σ.

### From TauCetiRoadmap.ModularForms

- §10D (2.4(b), (d)): the uniformisation of complex elliptic curves, every elliptic curve over ℂ being E_(Λ_τ) for some τ ∈ ℍ, implemented for the lattice model by Tau Ceti `PeriodPair.weierstrassPointEquiv` and `PeriodPair.exists_g₂_g₃_eq`.

### From TauCetiRoadmap.ModularCurvesPartII

- §1.1 (2.4(b)): the normalised lattice Weierstrass model with Δ = g₂³ − 27g₃² ≠ 0.
- §1.3 (2.4(b)): homotheties of lattices and the homogeneity of ℘, ℘′, g₂, g₃.
- §1.5 (1.3(d)): for Λ = ℤω₁ + ℤω₂ with Im(ω₂/ω₁) > 0 and N ≥ 1, e_N((aω₁ + bω₂)/N, (cω₁ + dω₂)/N) = exp(−2πi(ad − bc)/N), where e_N is Tau Ceti's Weil pairing of the lattice curve, evaluated at the N-torsion points that the uniformisation attaches to the two arguments.
- §1.4a (compared in a Check of 2.5): σ(z + aω₁ + bω₂) = (−1)^(a+b+ab)exp(η(aω₁ + bω₂)(z + (aω₁ + bω₂)/2))σ(z).

### From TauCetiRoadmap.EllipticCurves

- Layer 3 (4.14(e)): the Hasse bound |a_q| ≤ 2√q for an elliptic curve over 𝔽_q, implemented by Tau Ceti `WeierstrassCurve.hasse_bound` and `WeierstrassCurve.abs_frobeniusTrace_le_two_mul_sqrt_card`.

### From TauCetiRoadmap.DeligneWeightsAndPurity

- §0.5 (4.11, 4.13): (ii) for an algebraically closed field E of characteristic 0 with #E = 𝔠, an embedding of a countable subfield into ℂ extends to an isomorphism E ≅ ℂ; used at E = ℂ and at E = ℂ_p, whose cardinality 𝔠 comes from the Mathlib and Tau Ceti declarations listed above.

## References

- [OAI26BSD] OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, OpenAI Math Release preprint, December 19, 2026 edition, repository openai/math (folder preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026, file paper.pdf); machine-written, not refereed. Cited by printed number and page: §3.2 (p. 24); Definitions 3.4–3.6 (p. 25) and Theorem 3.7 (pp. 25–26); §3.3.1.1 and Definition 3.8 (p. 31); Definitions 3.9–3.10 and Lemma 3.11 (p. 32); §3.3.1.5 with display (3.5) (p. 36); Definition 3.15 (p. 37).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI, commit 25d68c0; machine-written, not refereed. Cited by path and declaration name: NumberTheory/RankCircuits/EC (Torus, Bichar, Monomial, Phase, Theta, Section, Sigma, Division, Factor, Coord, Curve, Model, Atlas, Job, Extend, Existence), NumberTheory/RankCircuits/Place.lean, NumberTheory/RankCircuits/Analytic/HW.lean, and NumberTheory/Transcendence/MixedTate/Elliptic (Theta, Weierstrass, Fay, Upper).
