# Roadmap: Stiff stability, differential-algebraic equations and geometric integration

**Summary.** This roadmap builds the stability theory of implicit Runge–Kutta and multistep
methods for stiff problems, the first convergence theory for differential-algebraic equations, and
the structure-preserving side of time integration. Its headline theorems are:

- the Padé approximants to `e^z`, whose explicit form, order condition and normalized uniqueness
  come from [MatrixFunctionsAndMatrixEquations](../MatrixFunctionsAndMatrixEquations/README.md)
  §4.1: their exact degrees, the leading error constant, uniqueness up to the factor `Q(0)`, simple
  zeros and poles, the theorem of Wanner, Hairer and Nørsett that the `(k, j)` approximant is
  A-acceptable exactly for `k ≤ j ≤ k + 2`, and the order-star bound `p ≤ 2 k₁ + 2` for every
  A-acceptable rational approximation;
- the six classical families of fully implicit methods (Gauss, Radau IA and IIA, Lobatto IIIA,
  IIIB and IIIC): their orders, their stability functions as Padé approximants, A-stability and,
  for Radau and Lobatto IIIC, L-stability;
- nonlinear stability, on top of the algebraic and AN-stability theory of
  [NonlinearStabilityOfTimeSteppingSchemes](../NonlinearStabilityOfTimeSteppingSchemes/README.md)
  §§1.1–1.3: B-stability implies AN-stability, AN-stability implies A-stability when `1 − z A`
  is invertible on the closed left half-plane,
  the Burrage–Butcher criterion for small arguments, and for distinct nodes algebraic, B- and
  AN-stability coincide; Gauss, Radau IA, Radau IIA and Lobatto IIIC are algebraically stable
  while Lobatto IIIA and IIIB are not even AN-stable;
- linear constant-coefficient differential-algebraic equations: the Weierstrass form of a regular
  pencil, the invariance of its nilpotency index, the solution formula of the algebraic part, and
  the equality of the differentiation index (through derivative arrays) with the nilpotency index;
- semi-explicit index-one problems: the order `p` of the differential variable and the reduced
  order of the algebraic variable for Runge–Kutta methods according to the value of the stability
  function at infinity, divergence on a test problem when that value exceeds one in modulus and
  the one-step defect has a nonzero leading term, and order `p` for multistep methods with
  `α_k ≠ 0` that are stable at zero and at infinity;
- the exponential Euler method for parabolic problems: order one in the fractional-power norm of
  an analytic semigroup, with a constant that does not depend on the stiffness;
- symplectic Runge–Kutta methods: the Gauss methods satisfy the symplecticity condition,
  irreducible symplectic methods must satisfy it, and no consistent Runge–Kutta method
  conserves the determinant in dimension three or more;
- backward error analysis: the recursion of the modified equation, its form for a method of order
  `p`, the Cauchy estimates of the Taylor coefficients, the Benettin–Giorgilli bounds and the
  exponentially small local error of the optimally truncated modified equation, the modified
  Hamiltonian of a symplectic method and long-time energy conservation;
- splitting methods: the orders of the Lie–Trotter and Strang splittings, the symmetry of Strang
  splitting, and the symmetric Baker–Campbell–Hausdorff formula to third order.

The roadmap builds on [OneStepMethodsForODEs](../OneStepMethodsForODEs/README.md), whose Butcher
tableaux, stability function, A- and L-stability, contractivity of the implicit Euler and midpoint
rules, Cooper's theorem and symplecticity criterion it takes over unchanged; on the sibling roadmap
RungeKuttaOrderTheoryAndBSeries, which supplies rooted trees, the order theorem, the simplifying
assumptions and the Gauss, Radau IIA and Lobatto IIIA collocation methods; on
[LinearMultistepMethods](../LinearMultistepMethods/README.md), which supplies multistep methods and
the root condition; on [ExponentialIntegrators](../ExponentialIntegrators/README.md), which supplies
the exponential Euler method and mild solutions in the non-parabolic setting; on the roadmap
[MatrixFunctionsAndMatrixEquations](../MatrixFunctionsAndMatrixEquations/README.md), which supplies
the Padé polynomials of `e^z`; and on
[NonlinearStabilityOfTimeSteppingSchemes](../NonlinearStabilityOfTimeSteppingSchemes/README.md),
which supplies algebraic stability, the AN-stability function and their equivalence for distinct
nodes. The leapfrog map of
[LangevinAndHamiltonianMonteCarlo](../LangevinAndHamiltonianMonteCarlo/README.md) is recovered as a
Strang splitting. The material is a synthesis of Hairer–Wanner, Hairer–Lubich–Wanner,
Kunkel–Mehrmann and Hochbruck–Ostermann (see [References](#references)). Headlines that restate a
source result cite a theorem, definition, section or equation number with its printed page;
corollaries and adaptations carry a proof route.

`Suggested.lean` states the headlines that carry a Lean name, each with every conclusion the
README attaches to it, and the definitions they need; it is not an exhaustive acceptance test, and
the bullets without a Lean name are targets of the same standing, stated in prose.

Suggested home: `TauCeti/Analysis/ODE/Stiff/` for Layers 1–3 and 5, `TauCeti/Analysis/ODE/DAE/`
for Layer 4, `TauCeti/Analysis/Semigroups/Analytic/` for Layer 6 and
`TauCeti/Analysis/ODE/Geometric/` for Layers 7–9.

## How to read the build

Layer 1 is complex analysis of rational approximations to `e^z` and uses only the Padé
polynomials of MatrixFunctionsAndMatrixEquations §4.1. Layer 2
attaches Padé approximants to the six implicit families; it uses Layer 1, the stability function
of OneStepMethodsForODEs §5 and the order theory of RungeKuttaOrderTheoryAndBSeries §§4–6.
Layer 3 is the nonlinear stability theory; it uses
[NonlinearStabilityOfTimeSteppingSchemes](../NonlinearStabilityOfTimeSteppingSchemes/README.md)
§§1.1–1.3 and Layer 2 only for its examples. Layer 4 is linear algebra of matrix pencils and is
independent of Layers 1–3. Layer 5 combines the order
theory, the value of the stability function at infinity and the implicit function theorem for
index-one problems; its multistep part uses LinearMultistepMethods §§1–3. Layer 6 is semigroup
theory and uses the exponential Euler step of ExponentialIntegrators §3. Layers 7–9 are geometric
integration: Layer 7 uses trees (RungeKuttaOrderTheoryAndBSeries §§2–3) and the symplectic
criterion of OneStepMethodsForODEs §6.3, Layer 8 is analytic and uses Layer 7 only for the
modified Hamiltonian, and Layer 9 uses Tau Ceti flows of Lipschitz fields and the
Baker–Campbell–Hausdorff series of RepresentationTheory/LieGroups §3.3.

Each numbered target lists its *Needs* and, where useful, **Checks**: sanity tests that a wrong
convention or a dropped hypothesis would fail.

## Conventions

These are fixed for every target. A statement that departs from them is a different target.

- **Namespace.** The implementation is in the namespace `TauCeti`. `Suggested.lean` states the
  prototypes in `TauCetiRoadmap.StiffStabilityDAEsAndGeometricIntegration`.
- **Tableaux and linear stability.** `ButcherTableau`, `ButcherTableau.IsStage`,
  `ButcherTableau.stages`, `ButcherTableau.increment`, `meshNode` and `oneStepSeq` are those of
  OneStepMethodsForODEs §§1.1, 1.2, 2.1; `ButcherTableau.stabilityFunction`,
  `ButcherTableau.stabilityRegion`, `ButcherTableau.IsAStable` and `ButcherTableau.IsLStable`
  are those of OneStepMethodsForODEs §§5.1–5.2, where A-stability includes the invertibility of
  `1 − z A` on the closed left half-plane. `Suggested.lean` carries them as local copies.
- **Trees and order.** `OrderedTree`, `ButcherTree`, `OrderedTree.stageWeight`,
  `ButcherTableau.TreeConditions`, `ButcherTableau.HasAutonomousOrder`,
  `ButcherTableau.SimplifyingC`, `collocationTableau`, `gaussNodePoly`, `radauIIANodePoly` and
  `lobattoIIIANodePoly` are those of RungeKuttaOrderTheoryAndBSeries §§2.1, 3.3, 4.1, 4.2, 5.1,
  6.1 and 6.5, unchanged; trees are unordered. A method "of nodes `P`" is the tableau built on an
  injective enumeration of `s` roots of `P`.
- **Polynomial stability function.** `ButcherTableau.stabNum` and `ButcherTableau.stabDen` are
  `det (1 − X A + X 𝟙 bᵀ)` and `det (1 − X A)` in `ℂ[X]`; by OneStepMethodsForODEs §5.1 their
  quotient is the stability function wherever `det (1 − z A) ≠ 0`. `padeNum` and `padeDen` are
  those of MatrixFunctionsAndMatrixEquations §4.1, carried as local copies. A rational function
  `P / Q`
  is `IsAAcceptable` when `Q` has no zero and `‖P / Q‖ ≤ 1` on `Re z ≤ 0`. Padé approximants are
  normalized by `Q(0) = 1`, and the `(k, j)` approximant has numerator degree `k` (HW's
  convention, the transpose of some other texts).
- **Simplifying assumptions.** `B(p)`, `C(η)`, `D(ζ)` are indexed from zero as in
  RungeKuttaOrderTheoryAndBSeries (Conventions).
- **Nonlinear stability.** `ButcherTableau.IsBStable` quantifies over every real inner product
  space, every field with `⟪f t u − f t v, u − v⟫ ≤ 0` for all `t`, every `h ≥ 0` and every pair
  of stage vectors. `ButcherTableau.algStabMatrix`, `ButcherTableau.IsAlgebraicallyStable`,
  `ButcherTableau.anStabilityFunction` and `ButcherTableau.IsANStable` are those of
  NonlinearStabilityOfTimeSteppingSchemes §§1.1–1.2, carried as local copies; AN-stability asks
  `‖K(Z)‖ ≤ 1` only where `1 − A Z` is invertible, so that the matrix inverse is never the junk
  value.
- **Linear DAEs.** Hairer–Wanner's notation `B u' + A u = d`; the pencil is regular when
  `det (λ B + A) ≠ 0` for some real `λ`. Kunkel–Mehrmann write `E x' = A x + f`; the
  translation is `E = B`, and their `A` is the `−A` of this roadmap. The block splitting is an
  equivalence `Fin r ⊕ Fin q ≃ Fin n` with `Matrix.reindex` and `Matrix.fromBlocks`. The
  nilpotency index is Mathlib's `nilpotencyClass`, which is `0` for the empty block.
- **Index-one problems.** `y' = f (y, z)`, `0 = g (y, z)` with `f`, `g` smooth on products of
  finite-dimensional spaces, solutions on `[a, b]` along which the partial derivative of `g` in
  `z` is invertible. Every
  `A⁻¹` comes with `IsUnit (det A)`. The numerical solutions considered are those whose stages
  stay within a fixed distance `ρ` of the solution; their existence is a separate target (5.1).
- **Multistep stability at zero and at infinity.** A multistep method is `LinearMultistepMethod`
  of LinearMultistepMethods §1.1. Its region of absolute stability (§5.2 there) excludes the
  value `μ = α_k / β_k` at which `ρ − μ σ` drops degree. This roadmap fixes the convention for the
  ends of the scale: the method is *stable at `0`* when `ρ` satisfies `RootCondition`, and *stable
  at `∞`* when `β_k ≠ 0` and `σ` satisfies the root condition, written as the `RootCondition` of
  the method with `α` and `β` exchanged. A method with `β_k = 0` is never stable at `∞` (its
  `σ` has a root at infinity), matching Hairer–Wanner's stability domain.
- **Semigroups.** `TauCeti.Semigroups.StronglyContinuousSemigroup` with
  `TauCeti.Semigroups.StronglyContinuousSemigroup.realOperator`; the semigroup `S t` stands for
  `e^{−t A}`, so the generator is `−A`, the opposite of the sign of ExponentialIntegrators.
  Exponential stability is `TauCeti.Semigroups.StronglyContinuousSemigroup.HasGrowthBound` with
  rate `−δ`, `δ > 0`. Fractional powers are `negFracPow` (a Bochner integral, convergent under
  exponential stability) and `fracNorm`, valued in `ℝ≥0∞` and `⊤` off the domain.
- **Modified equations.** The Lie derivative is `lieDeriv`, `(D g) y = g' y (u y)` with
  `fderiv`; `lieWord` iterates it along a word of indices; the recursion `modAux` runs over
  Mathlib's `Composition`. The Taylor coefficients `d_j` of a method are given data in the
  analytic theorems (8.2 produces them for Runge–Kutta methods). Complex analyticity is
  `DifferentiableOn ℂ` on closed balls of a complex Banach space.
- **Flows.** Exact flows are `TauCeti.flowOfLipschitz` of globally Lipschitz fields; Hamiltonian
  fields are `TauCeti.SymplecticForm.hamiltonianVectorField`.
- **Matrices.** No norm on matrices is used. The one place a matrix-valued unknown is needed
  (7.2) uses the Pi type `Fin n → Fin n → ℝ` with its sup norm, through `Matrix.of`.

## Layer 1: Padé approximants and order stars

### 1.1 The Padé table of the exponential

- `padeNum k j` is `∑_{m ≤ k} k! (j + k − m)! / ((j + k)! m! (k − m)!) z^m` and `padeDen k j` is
  `padeNum j k` at `−z`: the polynomials of MatrixFunctionsAndMatrixEquations §4.1, which owns
  them with the order condition (`Q e^z − P` vanishes to order `k + j + 1`) and uniqueness under
  `Q(0) = 1`, in the same convention (HW, Theorem IV.3.11 and (3.30), pp. 48–49).
  `expPadeErrorConst k j` is `(−1)^j k! j! / ((j + k)! (j + k + 1)!)` (HW, (3.30), p. 49).
- **Theorem** (`expPade_degrees_and_error`): the numerator has degree exactly `k`, the
  denominator degree exactly `j` and value `1` at `0`, and
  `P(z) − e^z Q(z) + C z^{k+j+1} = O(z^{k+j+2})` with `C` the error constant (HW,
  Theorem IV.3.11, pp. 48–49; this is (3.30) multiplied by `Q`). It adds to the order condition of
  MatrixFunctionsAndMatrixEquations §4.1 the exact degrees and the leading term, which that
  section records only in a Check.
- **Theorem** (`eq_smul_expPade_of_isBigO`): if `deg P ≤ k`, `deg Q ≤ j` and
  `P − e^z Q = O(z^{k+j+1})`, then `P` and `Q` are the Padé pair multiplied by `Q(0)` (HW,
  p. 49). It drops the normalization `Q(0) = 1` of the uniqueness theorem of
  MatrixFunctionsAndMatrixEquations §4.1, by the same route: the cross product of `(P, Q)` with
  the Padé pair has degree at most `k + j` and vanishes to order `k + j + 1`, so it is zero, and
  the two Padé polynomials are coprime.

**Checks.**

- `(1, 1)`: `(1 + z/2) / (1 − z/2)`; `(0, 1)`: `1 / (1 − z)`; `(1, 2)`:
  `(1 + z/3) / (1 − 2z/3 + z²/6)`; `(0, 2)`: `1 / (1 − z + z²/2)`.
- The error identity holds with the stated constant for all `k, j ≤ 4`, and fails with the sign
  `(−1)^k` in place of `(−1)^j` at `(k, j) = (0, 1)`.
- Uniqueness needs the scaling by `Q(0)`: `(2 P, 2 Q)` satisfies the hypotheses.

*Needs:* MatrixFunctionsAndMatrixEquations §4.1; Mathlib `Complex.exp` and its power series.

### 1.2 Zeros, poles and order stars

- **Theorem** (`squarefree_expPade`): the zeros of `padeNum k j` and of `padeDen k j` are
  simple (HW, Theorem IV.4.12, p. 58). Route: an approximation with `k₀` distinct zeros and `j₀`
  distinct poles has order at most `k₀ + j₀` (HW, Theorem IV.4.11, p. 57, by Euler's formula for
  the cell decomposition of the sphere given by the order star; part of this target), and the
  Padé order is `k + j`.
- **Theorem** (`le_two_mul_card_add_two_of_isAAcceptable`): if `P / Q` is A-acceptable and
  `P − e^z Q = O(z^{p+1})`, then `p ≤ 2 k₁ + 2`, where `k₁` is the number of distinct zeros of `P`
  with negative real part (HW, Theorem IV.4.6, p. 56). The proof is the order-star argument:
  the sectors of the order star at the origin (HW, Lemma IV.4.3, p. 52), the unboundedness of
  the sectors meeting the left half-plane, and the zero counting in bounded fingers (HW,
  Lemma IV.4.5, p. 54), which needs the argument principle for rational functions on a bounded
  region; that principle is part of this target.
- The I-stability bound `p ≤ 2 j₁` with `j₁` the number of poles in the right half-plane,
  A-stability when `p ≥ 2 j − 1` and `|R(∞)| ≤ 1`, and A-stability when `p ≥ 2 j − 2`,
  `|R(∞)| ≤ 1` and the coefficients of the denominator alternate in sign (HW, Theorems IV.4.7,
  IV.4.8 and IV.4.9, the last after Crouzeix and Ruamps, p. 56), are targets of the same
  standing, through the same lemmas.

**Checks.**

- The numerator and denominator are squarefree for all `k, j < 7` and coprime for all
  `k, j < 8`.
- For `k ≤ 6` and `j ∈ {k, k + 1, k + 2}` all `k` zeros of `padeNum k j` lie in the open left
  half-plane, so the bound reads `k + j ≤ 2k + 2`, which is sharp at `j = k + 2`.
- The bound fails without A-acceptability: `1 / (1 − z + z²/2 − z³/6)` has order `3` and no
  zeros.

*Needs:* 1.1; Mathlib `Polynomial.roots`, `Squarefree`, the maximum modulus principle, Cauchy's
integral formula for the argument principle.

### 1.3 The Ehle conjecture

- **Theorem** (`expPade_isAAcceptable_iff`): the `(k, j)` Padé approximant is A-acceptable if and
  only if `k ≤ j ≤ k + 2` (HW, Theorem IV.4.12, p. 58, after Wanner, Hairer and Nørsett 1978).
  Route (HW, p. 58): for `j < k` the approximant is unbounded on the negative reals; for
  `j > k + 2`, 1.2 with `k₁ ≤ k` and `p = k + j`; for `k ≤ j ≤ k + 2`, the third bound of 1.2
  (HW, Theorem IV.4.9), since `p = k + j ≥ 2 j − 2`, `|R(∞)| ≤ 1` because `j ≥ k`, and
  `padeDen k j` is `padeNum j k` at `−z`, whose coefficients are positive.

**Checks.**

- By a dense sampling of the imaginary axis and the poles for `k ≤ 5`, `j ≤ 8`: the
  A-acceptable entries are exactly `k ≤ j ≤ k + 2`.
- `(0, 3)` is not A-acceptable although its poles lie in the right half-plane (real parts
  `0.70` and `1.60`): `|R(iy)|` reaches `1.061` near `y = ±1.414`. `(0, 5)` has poles with real
  part `−0.240`.
- `(2, 1)` fails at infinity: `|R(−x)| → ∞` as `x → ∞`.

*Needs:* 1.1, 1.2; the maximum modulus principle.

## Layer 2: the implicit Runge–Kutta families

### 2.1 Radau IA, Lobatto IIIB and Lobatto IIIC

- `radauIANodePoly s` is `D^(s−1)(X^s (X − 1)^(s−1))` (HW, (IV.5.1), p. 72).
- `dualCollocationTableau c` has the collocation weights and `a_ij = b_j ∫_{c_j}^1 ℓ_i / b_i`,
  which is `D(s)`; on the Radau left nodes it is Radau IA and on the Lobatto nodes it is
  Lobatto IIIB (HW, p. 73 and p. 75). `lobattoIIICTableau c` has the collocation weights,
  `aᵢ₁ = b₁` and the other entries of each row fixed by `C(s − 1)` (HW, (IV.5.5), p. 75).
- **Theorem** (`radauIA_hasAutonomousOrder`): for `s ≥ 1` the Radau IA method has order exactly
  `2s − 1` (HW, Theorem IV.5.3, p. 73).
- **Theorem** (`lobattoIIIB_hasAutonomousOrder`): for `s ≥ 2` the Lobatto IIIB method has order
  exactly `2s − 2` (HW, Theorem IV.5.5, p. 75).
- **Theorem** (`lobattoIIIC_hasAutonomousOrder`): for `s ≥ 2` the Lobatto IIIC method has order
  exactly `2s − 2` (HW, Theorem IV.5.5, p. 75).
  Route: the simplifying assumptions of HW Table 5.13, p. 77, and RungeKuttaOrderTheoryAndBSeries
  §5.1; the upper bounds from `B(2s)` (Radau) or `B(2s − 1)` (Lobatto) failing.

**Checks.**

- `s = 1` Radau IA is `c = 0`, `A = 1`, `b = 1`; `s = 2` Lobatto IIIC is
  `A = (1/2, −1/2; 1/2, 1/2)`.
- Maximal orders (tree conditions through order seven): Radau IA `1, 3, 5, 7` for
  `s = 1, …, 4`; Lobatto IIIB and IIIC `2, 4, 6` for `s = 2, 3, 4`.

*Needs:* RungeKuttaOrderTheoryAndBSeries §§4.2, 5.1, 6.1, 6.5; Mathlib `Lagrange.basis`.

### 2.2 Stability functions as Padé approximants

- `ButcherTableau.stabNum` and `ButcherTableau.stabDen` as in the Conventions. Their degrees are
  at most `s` and their quotient is the stability function (OneStepMethodsForODEs §5.1, the
  formula of HW, Proposition IV.3.2, p. 41).

*Needs:* OneStepMethodsForODEs §5.1.

### 2.3 The six families

- **Theorem** (`gauss_stability`): the Gauss methods have the `(s, s)` Padé approximant as
  stability function and are A-stable (HW, Theorem IV.5.2, p. 72).
- **Theorem** (`radauIA_stability`), (`radauIIA_stability`): for `s ≥ 1` the Radau IA and IIA
  methods have the `(s − 1, s)` approximant and are L-stable (HW, Theorem IV.5.3, p. 73, for the
  approximant and A-stability; L-stability by HW, Definition IV.3.7, p. 44, since the numerator
  degree is smaller).
- **Theorem** (`lobattoIIIA_stability`), (`lobattoIIIB_stability`): for `s ≥ 2` the Lobatto
  IIIA and IIIB methods have the `(s − 1, s − 1)` approximant and are A-stable (HW,
  Theorem IV.5.5, p. 75).
- **Theorem** (`lobattoIIIC_stability`): for `s ≥ 2` the Lobatto IIIC methods have the
  `(s − 2, s)` approximant and are L-stable (HW, Theorem IV.5.5, p. 75, and Definition IV.3.7,
  p. 44).
  Route for all six: the order and the degree bounds of 2.2 make the quotient an approximant of
  order `k + j` with `stabDen` of value `1` at `0`, hence the Padé pair by the uniqueness under
  `Q(0) = 1` of MatrixFunctionsAndMatrixEquations §4.1. The degrees drop below `s` where a row or
  column vanishes: the last row of `A − 𝟙 bᵀ` (Radau IIA, Lobatto IIIA and IIIC) or its first column
  (Radau IA, Lobatto IIIB and IIIC) lowers the numerator by one each, the two together by two
  (Lobatto IIIC), as in the conditions (3.13)–(3.14) of HW, Proposition IV.3.8, p. 45; the first
  row of `A` (Lobatto IIIA) or its last column (Lobatto IIIB) lowers the denominator by one.
  A-acceptability by 1.3 gives A-stability, the invertibility of `1 − z A` coming from `stabDen`
  having no zero on `Re z ≤ 0`.

**Checks.**

- For every family and `s ≤ 4` the polynomials `stabNum` and `stabDen` equal the stated Padé
  pairs to 25 digits.
- Radau IA with `s = 2` has `A = (1/4, −1/4; 1/4, 5/12)` and `A − 𝟙 bᵀ = (0, −1; 0, −1/3)`:
  neither the first row of `A` nor the last row of `A − 𝟙 bᵀ` vanishes, and the numerator degree
  `1` comes from the vanishing first column.
- The Gauss methods are not L-stable: `|R(−x)| → 1`. Lobatto IIIA for `s = 2` (the trapezoidal
  rule) has `A` singular, yet `stabDen = 1 − z/2` has no zero on `Re z ≤ 0`, so A-stability in
  the sense of OneStepMethodsForODEs holds.

*Needs:* 1.1, 1.3, 2.1, 2.2; MatrixFunctionsAndMatrixEquations §4.1; OneStepMethodsForODEs §5.2;
RungeKuttaOrderTheoryAndBSeries §6.5; Mathlib `Polynomial.shiftedLegendre`.

## Layer 3: nonlinear stability

### 3.1 Algebraic stability and B-stability

- `ButcherTableau.algStabMatrix` is `M = (b_i a_ij + b_j a_ji − b_i b_j)`, and
  `ButcherTableau.IsAlgebraicallyStable` is `b_i ≥ 0` with `M` positive semidefinite
  (`Matrix.PosSemidef`) (HW, Theorem IV.12.4 and Definition IV.12.5, p. 182): the definitions of
  [NonlinearStabilityOfTimeSteppingSchemes](../NonlinearStabilityOfTimeSteppingSchemes/README.md)
  §1.1, which owns them together with the contractivity of an algebraically stable method on
  dissipative fields in a real inner product space (HW, Theorem IV.12.4, p. 182, after
  Burrage–Butcher and Crouzeix).
- `ButcherTableau.IsBStable` is HW, Definition IV.12.2, p. 181: contractivity on dissipative
  fields in every real inner product space. Algebraic stability implies B-stability by
  NonlinearStabilityOfTimeSteppingSchemes §1.1 applied in each space; this is a consequence, not
  a separate target.

**Checks.**

- OneStepMethodsForODEs §6.1 (contractivity of the implicit Euler and midpoint rules for
  `μ = 0`) is the case `s = 1`, `M = (1)` and `M = (0)`.
- The trapezoidal rule has `M = diag (−1/4, 1/4)`: it is not algebraically stable.

*Needs:* NonlinearStabilityOfTimeSteppingSchemes §1.1; OneStepMethodsForODEs §§2.1, 6.1; Mathlib
`Matrix.PosSemidef`.

### 3.2 AN-stability and the equivalence for distinct nodes

- `ButcherTableau.anStabilityFunction` is `K(Z) = 1 + bᵀ Z (1 − A Z)⁻¹ 𝟙` for `Z = diag z`, and
  `ButcherTableau.IsANStable` is HW, Definition IV.12.10, p. 185, with the invertibility of
  `1 − A Z` made explicit: the definitions of NonlinearStabilityOfTimeSteppingSchemes §1.2, which
  owns them together with "algebraic stability implies AN-stability" and its converse for
  distinct nodes; its §1.3 owns the equivalence of algebraic stability with contractivity on `ℂ`
  for distinct nodes.
- **Theorem** (`ButcherTableau.isANStable_of_isBStable`): B-stability implies AN-stability, for
  any nodes (HW, Theorem IV.12.11, p. 185). Route: the non-autonomous scalar equation
  `y' = λ(t) y` on `ℂ` as a real inner product space, with `λ(t + c_j h) = z_j / h`, well
  defined because `z_j = z_l` at equal nodes; this is the route of
  NonlinearStabilityOfTimeSteppingSchemes §1.3, which states it for distinct nodes only.
- **Theorem** (`ButcherTableau.isAStable_of_isANStable`): AN-stability implies A-stability when
  `1 − z A` is invertible on `Re z ≤ 0` (HW, Theorem IV.12.11 and (12.16), p. 185). The
  invertibility hypothesis is needed for OneStepMethodsForODEs' A-stability (Check).
- **Theorem** (`ButcherTableau.isAlgebraicallyStable_of_anStabilityFunction_le`): if
  `‖K(Z)‖ ≤ 1` for all `Z` with `Re z_j ≤ 0` and `|z_j| ≤ ε`, the method is algebraically stable
  (HW, Theorem IV.12.13, p. 186, Burrage and Butcher). The hypothesis ranges over all small `Z`,
  with no condition at equal nodes, so no condition on the nodes is needed.
- **Theorem** (`ButcherTableau.isAlgebraicallyStable_tfae`): for distinct nodes, algebraic
  stability, B-stability and AN-stability are equivalent (HW, Corollary IV.12.14, p. 186).
  Route: algebraic stability gives B-stability (3.1), B-stability gives AN-stability (above), and
  AN-stability gives algebraic stability for distinct nodes
  (NonlinearStabilityOfTimeSteppingSchemes §1.2).

**Checks.**

- The trapezoidal rule has `K(z₁, z₂) = (1 + z₁/2) / (1 − z₂/2)`; with `z₂ = 0` and `z₁ = −5` it
  gives `−1.5`, of modulus `1.5`, and `1 − A Z` has determinant `1`, so the invertibility clause
  does not exclude the counterexample.
- `A = (1, 0; 0, −1)`, `b = (1, 0)`, `c = (0, 1)`: B-stable and AN-stable (the second stage does
  not enter the step) but not A-stable in the sense of OneStepMethodsForODEs, because
  `det (1 − z A)` vanishes at `z = −1` (OneStepMethodsForODEs §5.2, Check); this is why
  `ButcherTableau.isAStable_of_isANStable` carries the determinant hypothesis. The same method
  is the last Check of NonlinearStabilityOfTimeSteppingSchemes §1.2.

*Needs:* 3.1; NonlinearStabilityOfTimeSteppingSchemes §§1.2–1.3; OneStepMethodsForODEs §5.2.

### 3.3 Reducibility

- `ButcherTableau.IsDJReducible` is HW, Definition IV.12.15, p. 187.
- **Theorem** (`ButcherTableau.pos_b_of_isAlgebraicallyStable`): a DJ-irreducible algebraically
  stable method has `b_i > 0` for all `i` (HW, Theorem IV.12.16, p. 187).
- The equivalence of B-stability and algebraic stability for S-irreducible methods (HW,
  Theorem IV.12.18, p. 188, Hundsdorfer and Spijker) is outside the roadmap (Beyond).

**Checks.**

- The method of the second Check of 3.2 is DJ-reducible with `S = {1}` (zero-based) and has
  `b₁ = 0`; dropping the irreducibility hypothesis makes the theorem false.

*Needs:* 3.1.

### 3.4 The families

- **Theorem** (`gauss_isAlgebraicallyStable`), (`radauIA_isAlgebraicallyStable`),
  (`radauIIA_isAlgebraicallyStable`), (`lobattoIIIC_isAlgebraicallyStable`): the Gauss, Radau IA,
  Radau IIA and Lobatto IIIC methods are algebraically stable (HW, Theorem IV.12.9, p. 184).
- **Theorem** (`not_isANStable_lobattoIIIA_and_IIIB`): for `s ≥ 2` the Lobatto IIIA and IIIB
  methods are not AN-stable (HW, Theorem IV.12.12, p. 185, Scherer).

**Checks.**

- Eigenvalues of `M`: Gauss `0` (all `s ≤ 4`); Radau IA and IIA `{1/8, 0}` for `s = 2`,
  `{1/18, 0, 0}` for `s = 3`, `{1/32, 0, 0, 0}` for `s = 4`; Lobatto IIIC `{1/2, 0}`, `{1/6, 0, 0}`,
  `{1/12, 0, 0, 0}`; Lobatto IIIA and IIIB `±1/4` for `s = 2`, `±0.0481` and `0` for `s = 3`.
- All weights of these families are positive (smallest `1/16` for Radau, `s = 4`).

*Needs:* 2.1, 3.1, 3.2; RungeKuttaOrderTheoryAndBSeries §§6.1, 6.5.

## Layer 4: linear constant-coefficient DAEs

### 4.1 The Weierstrass form

- `WeierstrassForm B A` bundles invertible `P`, `Q`, a splitting `n = r + q`, a block `C` and a
  nilpotent `N` with `P B Q = diag (1, N)` and `P A Q = diag (C, 1)`.
- **Theorem** (`nonempty_weierstrassForm`): a regular pencil has a Weierstrass form (HW,
  Theorem VII.1.1, pp. 452–453; Kunkel–Mehrmann, Theorem 2.1.7, p. 16).
- **Theorem** (`WeierstrassForm.q_eq_and_nilpotencyClass_eq`): the size of the nilpotent block
  and the nilpotency index of `N` do not depend on the form (HW, p. 454, which refers to an
  exercise; Kunkel–Mehrmann, Lemma 2.1.10 and Definition 2.1.9, p. 18). Route: two forms differ
  by block-diagonal transformations with `P₂₂ N Q₂₂ = N'` and `P₂₂ Q₂₂ = 1`, so `N` and `N'` are
  similar.

**Checks.**

- `B = 1` (an ODE) has `q = 0` and nilpotency index `0`; `B = 0` with `A` invertible (a purely
  algebraic system, `n ≥ 1`) has `r = 0`, `N = 0` and nilpotency index `1`.
- The pencil `B = A = (1, 0; 0, 0)` is singular (`det (λ B + A) = 0` for all `λ`) and has no
  Weierstrass form.

*Needs:* Mathlib `Matrix.fromBlocks`, `Matrix.reindex`, `nilpotencyClass`.

### 4.2 The algebraic part

- **Theorem** (`forall_mulVec_deriv_add_eq_iff`): if `N^ν = 0`, a `C¹` curve `w` solves
  `N w' + w = δ` for `δ` of class `C^ν` if and only if `w = ∑_{i<ν} (−N)^i δ^(i)` (HW,
  (VII.1.6)–(1.7) and the text after them, pp. 453–454; Kunkel–Mehrmann, Lemma 2.1.8, p. 17,
  in the sign convention `N x' = x + f`).

**Checks.**

- `N = (0, 1; 0, 0)`: `w₂ = δ₂`, `w₁ = δ₁ − δ₂'`; with `(+N)^i` the first component would read
  `δ₁ + δ₂'`, which is wrong.

*Needs:* Mathlib `iteratedDeriv`.

### 4.3 The differentiation index

- `inflatedMatrix B A ℓ` and `inflatedRhsMatrix A ℓ` are the derivative-array matrices `M_ℓ`
  (block diagonal `B`, block subdiagonal `A`) and `N_ℓ` (first block `−A`) of Kunkel–Mehrmann
  (3.2.1), p. 114, in Hairer–Wanner's sign; `IsOneFull` is Kunkel–Mehrmann, Definition 3.3.7,
  p. 133, and `diffIndex` is the least `ℓ` in `diffIndexSet`, the levels at which `M_ℓ` is
  1-full and `(M_ℓ, N_ℓ)` has full row rank `(ℓ + 1) n` (Kunkel–Mehrmann, Definition 3.3.9,
  p. 135; the constant-rank condition is automatic for constant coefficients). The rank uses
  `Matrix.fromCols` and `Matrix.rank`. For a regular pencil the rank condition holds at every
  level: in Weierstrass form the identity blocks of `B` on the diagonal, of `A` on the
  subdiagonal and of `A` in `N_ℓ` give full row rank (checked on the pencils of the Check below
  for `ℓ ≤ 4`).
- **Theorem** (`diffIndex_eq_nilpotencyClass`): for a regular pencil the set of admissible levels
  is nonempty and the differentiation index equals the nilpotency index of every Weierstrass form
  (HW, Definition VII.1.2 and the remark after (1.12), p. 455). Route: invariance under
  equivalence (Kunkel–Mehrmann, Theorem 3.3.10, p. 135) reduces to the Weierstrass form, where
  the derivative array of one Jordan block of size `m` determines `w'` at level `m` and not
  before.

**Checks.**

- With random invertible `P`, `Q` and nilpotent blocks of sizes `{1}, {2}, {3}, {1, 3}, {2, 2}`:
  differentiation index `1, 2, 3, 3, 2`, equal to the largest block; `B = 1` gives `0`.

*Needs:* 4.1; Mathlib `Matrix.fromCols`, `Matrix.rank`.

## Layer 5: semi-explicit index-one problems

### 5.1 Runge–Kutta methods

- `ButcherTableau.stabilityAtInfinity` is `R(∞) = 1 − bᵀ A⁻¹ 𝟙`; `ButcherTableau.IsDAEStage`,
  `ButcherTableau.daeStepY` and `ButcherTableau.daeStepZ` are the direct approach of HW,
  (VI.1.11), p. 375: stages `Y_i = y + h ∑ a_ij f (Y_j, Z_j)`, `0 = g (Y_i, Z_i)`, and
  `z₁ = R(∞) z₀ + bᵀ A⁻¹ Z`. `ButcherTableau.IsStifflyAccurate` asks one row of `A` to equal `bᵀ`.
- **Theorem** (`exists_norm_daeRK_error_le`): for invertible `A`, `c = A 𝟙`, the tree conditions
  of order `p` and `C(q)`, the global errors are `O(h^p)` in `y` and `O(h^r)` in `z`, with
  `r = p` for stiffly accurate methods, `r = min (p, q + 1)` if `−1 ≤ R(∞) < 1` and
  `r = min (p − 1, q)` if `R(∞) = 1` (HW, Theorem VI.1.1 (a)–(c), p. 380).
- The existence of the numerical solution within `ρ` of the solution for `h ≤ h₀`, by the
  implicit function theorem applied to the stage equations at `h = 0`, is a target of the same
  standing (HW, p. 375).

**Checks.**

- On `y' = z`, `0 = z − e^{−y}`, `y(0) = 0` (solution `log (1 + t)`, `1 / (1 + t)`),
  observed orders at `t = 1`: Gauss `s = 1, 2, 3`: `y` `2, 4, 6`, `z` `2, 2, 4`
  (`R(∞) = −1, 1, −1`);
  Radau IA `s = 2, 3`: `y` `3, 5`, `z` `2, 3`; Radau IIA `s = 2` and Lobatto IIIC `s = 3`
  (stiffly accurate): `y` = `z` = `3` and `4`.
- The order of `z` for Gauss `s = 2` is `min (p − 1, q) = 2`, not `min (p, q + 1) = 3`: the case
  split on `R(∞)` cannot be merged.

*Needs:* RungeKuttaOrderTheoryAndBSeries §§4.1, 5.1; Mathlib's implicit function theorem.

### 5.2 Divergence

- `ButcherTableau.daeTestZ` is the `z`-recursion of the direct approach on `y' = 1`,
  `0 = z − e^y`.
- **Theorem** (`tendsto_daeTestZ_of_one_lt`): for `∑ b_i = 1`, on this problem the exact stages
  make the method the recursion `daeTestZ`, and if `|R(∞)| > 1` and
  the one-step defect `d(h) = ∑_i (bᵀ A⁻¹)_i e^{h (A 𝟙)_i} + R(∞) − e^h` has a nonzero
  leading term, the error at `t = 1` with `h = 1/N` tends to infinity (HW, Theorem VI.1.1 (d),
  p. 380, which gives no example; the leading-term hypothesis makes the divergence a statement
  about one problem). `A` is invertible without a separate hypothesis: in `Suggested.lean` a
  singular `A` has the inverse `0`, so `R(∞) = 1`.

**Checks.**

- The θ-method `A = θ`, `b = 1` with `θ = 1/4` has `R(∞) = −3` and `d(h) = −3h²/8 + O(h³)`;
  errors at `t = 1`: `56`, `8.2·10⁵`, `7.2·10¹⁴` for `N = 10, 20, 40`. For `θ = 0.4`,
  `R(∞) = −1.5`, the error is `0.066` at `N = 10` and `830` at `N = 40`.

*Needs:* 5.1.

### 5.3 Multistep methods

- **Theorem** (`exists_norm_daeMultistep_error_le`): a multistep method of order `p` with
  `α_k ≠ 0`, stable at `0` and at `∞` in the sense of the Conventions, applied as
  `∑ α_j Y_{n+j} = h ∑ β_j f (Y_{n+j}, Z_{n+j})`, `∑ β_j g (Y_{n+j}, Z_{n+j}) = 0`, has global
  errors in `y` and `z` bounded by a constant times the starting error plus `h^p` (HW,
  Theorem VI.2.1 and (2.2), p. 382). The hypothesis `β_k ≠ 0` is part of stability at `∞`.

**Checks.**

- With the backward differentiation formulas `k = 1, …, 4` on the problem of 5.1 with
  exact starting values: observed orders `0.99, 1.98, 2.96, 3.92` in both components.
- The explicit Euler method (`β_k = 0`) is excluded: its `z`-equation `g (Y_n, Z_n) = 0` leaves
  `Z_{n+1}` undetermined.

*Needs:* LinearMultistepMethods §§1.1, 1.2, 2.1, 2.2, 3.2; Mathlib's implicit function theorem.

## Layer 6: the exponential Euler method for parabolic problems

### 6.1 Fractional powers and smoothing

- `negFracPow S γ x` is `Γ(γ)⁻¹ ∫_0^∞ t^{γ−1} S(t) x dt` (`Real.Gamma`) and the identity at
  `γ = 0`; `fracNorm S α v` is the norm of the preimage of `v`, `⊤` off the domain;
  `IsAnalyticBound S K` is `‖A S(t) x‖ ≤ K / t ‖x‖` (Hochbruck–Ostermann, Assumption 2.9 and
  (2.27), p. 222: the case `γ = 1` of (2.27), taken as the hypothesis).
- **Theorem** (`exists_fracNorm_realOperator_le`): for an exponentially stable semigroup with the
  analytic bound, `‖A^γ S(t)‖ ≤ C t^{−γ}` for every `γ ≥ 0` (Hochbruck–Ostermann, (2.27),
  p. 222, citing Pazy). Route: the semigroup law for integer `γ`, the moment inequality between
  integers.

**Checks.**

- `X = ℝ`, `S t = e^{−λ t}`: `negFracPow S γ x = λ^{−γ} x`, `fracNorm S α v = λ^α |v|`, and the
  bound holds with `C = sup_x x^γ e^{−x}`; for the diagonal operator `λ_k = k²` on `ℓ²` the
  constant is the same for every truncation.

*Needs:* Tau Ceti `TauCeti.Semigroups.StronglyContinuousSemigroup.HasGrowthBound`; Mathlib
`Real.Gamma`, Bochner integrals on `Set.Ioi 0`.

### 6.2 Convergence

- **Theorem** (`exists_fracNorm_expEuler_error_le`): for `0 ≤ α < 1`, `0 < β ≤ 1`, a mild
  solution `u` of `u' + A u = g (t, u)` on `[0, T]` and `g` locally Lipschitz from `D(A^α)` to `X`
  in a strip of radius `R` around `u`, with `f(t) = g (t, u t)` differentiable, the exponential
  Euler method (the step of ExponentialIntegrators §3.1 with `U t r = S (t − r)`) satisfies
  `‖u_n − u(t_n)‖_V ≤ C h sup_{t ≤ t_n} ‖A^{β−1} f'(t)‖_V` for `n h ≤ T` and `h ≤ h₀`; `C` does
  not depend on the sup bound, `h₀` does (Hochbruck–Ostermann, Theorem 2.14, p. 224, with
  Lemma 2.13, p. 223). The restriction `h ≤ h₀` keeps the numerical solution in the strip and is
  implicit in the source.
- The defect estimate of Lemma 2.13 (p. 223) is a target of the same standing.

**Checks.**

- On `u' + A u = sin t · φ`, `A = diag (k²)`, `φ = (1, 1, …)`, `u(0) = 0`, in
  `D(A^{1/2})` at `t = 1`: errors `3.9·10⁻²`, `1.9·10⁻²`, `9.0·10⁻³` for `h = 0.1, 0.05, 0.025`
  with `10` modes, and `4.3·10⁻²`, `2.0·10⁻²`, `9.7·10⁻³` with `10⁴` modes: order one uniformly
  in the stiffness, where the non-parabolic bound of ExponentialIntegrators §3.3 would grow with
  the number of modes in the `V`-norm.

*Needs:* 6.1; ExponentialIntegrators §§1.1, 3.1, 3.2; OneStepMethodsForODEs §§1.1–1.2.

## Layer 7: symplectic Runge–Kutta methods and polynomial invariants

### 7.1 Necessity of the symplecticity condition

- `ButcherTableau.IsIrreducible` asks the stage-weight vectors `OrderedTree.stageWeight` of all
  trees to span `ℝ^s`; by Hairer's lemma this is irreducibility in the sense of equivalent stages
  (HLW, Definition VI.7.8, p. 220, and Lemma VI.7.9, p. 221). `ButcherTableau.IsSymplectic` asks
  the conclusion of OneStepMethodsForODEs §6.3 for every smooth Hamiltonian with Lipschitz
  vector field and every small step.
- **Theorem** (`gauss_algStabMatrix_eq_zero`): the Gauss methods satisfy `M = 0`. Route: with
  `W = (c_i^q)`, `C(s)` and `B(2s)` give `Wᵀ M W = 0`, and `W` is invertible.
- By OneStepMethodsForODEs §6.3 the Gauss methods are therefore symplectic (HLW,
  Theorem VI.4.2, p. 192); this is a consequence, not a separate target.
- **Theorem** (`ButcherTableau.algStabMatrix_eq_zero_of_isSymplectic`): an irreducible symplectic
  method has `M = 0` (HLW, Theorem VI.7.10, p. 222). Route: `Φᵀ M Φ = 0` for the matrix `Φ` of
  stage weights, from polynomial Hamiltonians cut off outside a ball, and the full rank of `Φ`.
- The equivalence of the span condition with the absence of equivalent stages (HLW,
  Lemma VI.7.9, p. 221) is a target of the same standing.

**Checks.**

- The two-stage method with `aᵢ₁ = αᵢ`, `aᵢ₂ = 1/2 − αᵢ`, `b = (1/2, 1/2)` reproduces the
  implicit midpoint rule for all `α`, hence is symplectic, but satisfies `M = 0` only for
  `α₁ = α₂ = 1/4` (HLW, p. 220); its two rows of stage weights coincide, so it is not irreducible.
- Gauss `M = 0` for `s ≤ 4` (all eigenvalues of modulus less than `10⁻⁴⁰` at 40 digits).

*Needs:* 3.1; RungeKuttaOrderTheoryAndBSeries §§2.1, 3.3, 5.1, 6.5; OneStepMethodsForODEs
§§2.3, 6.3; Tau Ceti `TauCeti.SymplecticForm`, `TauCeti.SymplecticForm.hamiltonianVectorField`.

### 7.2 The determinant

- **Theorem** (`ButcherTableau.exists_det_step_ne`): for `n ≥ 3` and `∑ b_i = 1` there is a
  trace-free `A₀` and a step of the method on `Y' = A₀ Y` that changes `det Y` (HLW,
  Theorem IV.3.3, p. 106, with Lemmas IV.3.1–3.2, pp. 105–106). The consistency hypothesis is
  needed and is implicit in the source (Check).

**Checks.**

- `b = 0` gives the identity step, which conserves every invariant.
- For `n = 2` the theorem fails: the implicit midpoint rule conserves `det Y` for trace-free
  `A₀`, since `det R(hA₀) = R(hλ) R(−hλ) = 1`.

*Needs:* OneStepMethodsForODEs §§2.1, 2.3; Mathlib `Matrix.of`.

## Layer 8: backward error analysis

### 8.1 The modified equation

- `lieDeriv`, `lieWord`, `modAux` and `modifiedCoeff` as in the Conventions: the recursion
  `f_j = d_j − ∑_{i≥2} (1/i!) ∑_{k₁+⋯+k_i = j} D_{k₁} ⋯ D_{k_{i−1}} f_{k_i}` (HLW, Lemma IX.7.3,
  p. 362, and (IX.1.3), p. 338). `flowCoeff f j` is the coefficient `(1/j!) D^{j−1} f` of the
  exact flow.
- **Theorem** (`modifiedCoeff_eq_zero_of_eq_flowCoeff`): if `d_1 = f` and `d_j` agrees with the
  exact flow for `2 ≤ j ≤ p`, `p ≥ 1`, then `f_j = 0` for `2 ≤ j ≤ p` and
  `f_{p+1} = d_{p+1} − (1/(p+1)!) D^p f` (HLW, Theorem IX.1.2, p. 340).

**Checks.**

- The explicit Euler method on `y' = y²` (`d_1 = y²`, `d_j = 0`) gives
  `f_2, …, f_6 = −y³, 3y⁴/2, −8y⁵/3, 31y⁶/6, −157y⁷/15`, and the implicit midpoint rule gives
  `0, y⁴/4, 0, y⁶/8, 0` (HLW, (IX.1.6)–(1.7), p. 339).
- The hypothesis `p ≥ 1` is needed: for `p = 0` the second conclusion would read
  `f_1 = d_1 − f = 0`.

*Needs:* Mathlib `Composition`.

### 8.2 Cauchy estimates for Runge–Kutta methods

- **Theorem** (`exists_rk_taylorCoeff_bound`): if `f` is holomorphic and bounded by `M` on
  `B_{2R}(y₀)`, `∑ |b_i| ≤ μ` and `∑_j |a_ij| ≤ κ`, then for complex `h` with
  `|h| 2κM/R < 1` and `y ∈ B_R(y₀)` the stage equations have a unique solution in the
  `R/2`-balls, the step is the convergent series `y + ∑ h^j d_j(y)` with `d_j` holomorphic on
  `B_R(y₀)`, and `‖d_j(y)‖ ≤ μ M (2κM/R)^{j−1}` (HLW, Theorem IX.7.2 with (7.4)–(7.5), p. 361).

**Checks.**

- The explicit Euler method (`κ = 0`, `μ = 1`) has `d_1 = f`, `d_j = 0`: the bound is `M` for
  `j = 1` and `0` after.

*Needs:* OneStepMethodsForODEs §2.1; Cauchy estimates for holomorphic functions on Banach spaces.

### 8.3 Bounds of the modified coefficients

- `bwdEta κ μ` is `η = 2 max (κ, μ / (2 ln 2 − 1))`.
- **Theorem** (`norm_modifiedCoeff_le`): under the bounds of 8.2, with `d_1 = f` on `B_R(y₀)`,
  `‖f_j(y)‖ ≤ ln 2 · η M (η M j / R)^{j−1}` on `B_{R/2}(y₀)` (HLW, Theorem IX.7.5 and (7.8),
  p. 363, with the Cauchy estimate of Lemma IX.7.4, p. 362).

**Checks.**

- `κ = μ = 1` (implicit Euler, trapezoidal rule) gives `η = 5.177`; Gauss `s = 1` has
  `κ = 1/2`, still `η = 5.177`.

*Needs:* 8.1, 8.2.

### 8.4 Exponentially small local errors

- `bwdH0` is `h₀ = R / (e η M)`, `bwdGamma` is `γ = e (2 + 1.65 η + μ)`, and
  `truncatedModifiedField d h N` is `f_1 + h f_2 + ⋯ + h^{N−1} f_N`.
- **Theorem** (`exists_truncatedFlow_norm_sub_le`): under the hypotheses of 8.3 (with
  `d_1 = f`), if moreover `μ ≥ 1`, `0 < h ≤ h₀/4` and `N = ⌊h₀/h⌋`, the solution of the truncated
  modified equation from `y₀` stays in `B_{R/2}(y₀)` up to time `h` and differs from the step by
  at most `h γ M e^{−h₀/h}` (HLW, Theorem IX.7.6 with (7.12)–(7.13), p. 365). The hypothesis
  `μ ≥ 1` is used in the proof (p. 366, through `η ≥ 5`) and holds for consistent methods; the
  theorem statement of the source leaves it implicit.

**Checks.**

- `κ = μ = 1` gives `γ = e (2 + 1.65 · 5.177 + 1) = 31.38`, matching the bound `γ ≤ 31.4` of HLW
  p. 365.

*Needs:* 8.3; existence and uniqueness for analytic differential equations, the maximum principle.

### 8.5 Modified Hamiltonians and energy

- `ButcherTableau.rkTaylorCoeff` is `d_j(y) = (1/j!) ∂_h^j Φ_h(y)` at `h = 0`, through
  `iteratedDeriv`.
- **Theorem** (`ButcherTableau.exists_modifiedHamiltonian`): for a symplectic method and a smooth
  Hamiltonian with Lipschitz vector field on a finite-dimensional symplectic space, every
  coefficient `f_j` of the modified equation is the Hamiltonian vector field of a smooth `H_j`
  (HLW, Theorem IX.3.1, p. 343). On a vector space the integrability lemma applies globally.
- **Theorem** (`norm_modifiedEnergy_sub_le`): if the hypotheses of 8.4, with `d_1 = f`, hold
  around every point of a set `K`, a function `H̃` holomorphic and `Λ`-Lipschitz on the
  `R/2`-balls around `K` is a first integral of the truncated modified field and is within
  `c h^p` of `H` on `K`, then along every numerical orbit in `K` the drift of `H̃` after `n` steps
  is at most `n h γ M Λ e^{−h₀/h}`, and for `n h ≤ e^{h₀/(2h)}` the drift of `H̃` is at most
  `γ M Λ e^{−h₀/(2h)}` and that of `H` at most `2 c h^p + γ M Λ e^{−h₀/(2h)}`. This is the
  analytic core of HLW, Theorem IX.8.1 and its proof, pp. 366–367, with `H̃` as data. Route: 8.4
  at every point of the orbit and a telescoping sum.
- Long-time energy conservation for symplectic Runge–Kutta methods (HLW, Theorem IX.8.1, p. 367,
  after Benettin and Giorgilli) is a target of the same standing: for a symplectic method of
  order `p` with `∑ bᵢ = 1`, a Hamiltonian `H` on a finite-dimensional symplectic space whose
  vector field extends holomorphically, with bound `M`, to the complex `2R`-balls around a
  compact set `K`, and a numerical orbit in `K` with `0 < h ≤ h₀/4`, there are constants `c` and
  `Λ`, independent of `h` and `n`, such that the drift of `H` is at most
  `2 c h^p + γ M Λ e^{−h₀/(2h)}` for `n h ≤ e^{h₀/(2h)}`. Route: the first theorem of 8.5 gives
  the `H_j`, so the truncated modified field is the Hamiltonian field of
  `H̃ = H + h^p H_{p+1} + ⋯ + h^{N−1} H_N` and conserves it; the bounds of 8.3, through the
  Hamiltonian vector field, give `Λ` and `c` uniformly in `h` and `N` (HLW, proof of
  Theorem IX.8.1, p. 367); then the second theorem of 8.5.

**Checks.**

- The Benettin–Giorgilli estimate needs the conservation hypothesis: the explicit Euler method on
  the harmonic oscillator multiplies `p² + q²` by `1 + h²` per step.

*Needs:* 7.1, 8.1, 8.3, 8.4; OneStepMethodsForODEs §§2.3, 6.3; Mathlib `iteratedDeriv`.

## Layer 9: splitting methods

### 9.1 Lie–Trotter and Strang

- `strangStep` is `φ^{[1]}_{t/2} ∘ φ^{[2]}_t ∘ φ^{[1]}_{t/2}` with flows `TauCeti.flowOfLipschitz`.
- **Theorem** (`lieTrotter_sub_flow_isBigO`): for globally Lipschitz fields the Lie–Trotter
  splitting `φ^{[2]}_t ∘ φ^{[1]}_t` has local error `O(t²)` (HLW, (II.5.2), p. 47). Route: by
  Grönwall, a `K`-Lipschitz field has `‖φ_t y − y − t f(y)‖ ≤ K ‖f(y)‖ t² e^{K|t|} / 2`, so both
  sides are `y + t (f₁ + f₂)(y) + O(t²)`; no smoothness is needed.
- **Theorem** (`strangStep_sub_flow_isBigO`): for globally Lipschitz `C²` fields the Strang
  splitting has local error `O(t³)` (HLW, (II.5.3), p. 47, and p. 48). Route: a `C²` field has
  `φ_t y = y + t f + (t²/2) f′ f + O(t³)` locally uniformly in `y`, and the `t²` terms of the
  composition add up to `(1/2) (f₁ + f₂)′ (f₁ + f₂)`.
- `strangStep_neg_strangStep` (symmetry, `Φ_{−t} ∘ Φ_t = id`) is a proved sanity check: it is
  `Flow.map_add` three times.
- The composition of Hamiltonian flows is symplectic, by the chain rule and
  `TauCeti.SymplecticForm.apply_fderiv_hamiltonianFlow`; this is a Check, not a target.

**Checks.**

- Pendulum `f₁ = (0, −sin q)`, `f₂ = (p, 0)` on `(q, p)` from `(1, 0.3)`: local errors
  `4.2·10⁻³`, `1.1·10⁻³`, `2.7·10⁻⁴` (Lie–Trotter `φ^{[2]}_t ∘ φ^{[1]}_t`, ratio `4`; the other
  order gives `4.3·10⁻³` at `t = 0.1`) and `4.8·10⁻⁵`, `6.3·10⁻⁶`, `8.0·10⁻⁷`
  (Strang, ratio `8`) for `t = 0.1, 0.05, 0.025`.
- With `f₁` the kick `(0, −g q)` and `f₂` the drift `(p, 0)`, the Strang step is the leapfrog map
  of LangevinAndHamiltonianMonteCarlo §2.1: at `g = sin`, `t = 0.3` and `(q, p) = (1, 0.3)`
  both give `(1.05213381, 0.04350691)`.

*Needs:* Tau Ceti `TauCeti.flowOfLipschitz`, `TauCeti.hasDerivAt_flowOfLipschitz`,
`TauCeti.contDiff_flowOfLipschitz_apply`, `TauCeti.SymplecticForm.apply_fderiv_hamiltonianFlow`;
Mathlib `LipschitzWith.add`, `Flow.map_add`.

### 9.2 The symmetric BCH formula

- **Theorem** (`exp_strang_sub_exp_isBigO`): in a complete normed real algebra,
  `e^{tA/2} e^{tB} e^{tA/2} = exp (t (A + B) + t³ D) + O(t⁵)` with
  `D = −[A, [A, B]]/24 + [B, [B, A]]/12` (HLW, (III.4.14)–(4.15), pp. 86–87), with
  `NormedSpace.exp`. Route: for small `t` apply the product identity of the
  Baker–Campbell–Hausdorff series of RepresentationTheory/LieGroups §3.3 twice; the Dynkin terms
  of degree at most four give `t (A + B) + t³ D` (the degree-two and degree-four terms cancel by
  the symmetry of the product), and the tail of the absolutely convergent series is `O(t⁵)`.
- The fifth-order term `S₅` of (4.15) is outside the roadmap (Beyond).

**Checks.**

- `A = (0, 1; 0, 0)`, `B = (0, 0; 1, 0)`: `D = (0, 1/12; −1/6, 0)`, and the Frobenius norms of
  the residual are `3.44·10⁻⁷`, `1.07·10⁻⁸`, `3.36·10⁻¹⁰` for `t = 0.1, 0.05, 0.025`
  (ratio `32`); with the sign of `D` flipped `3.73·10⁻⁴`, `4.66·10⁻⁵`, `5.82·10⁻⁶` (ratio `8`);
  without `D`, `1.87·10⁻⁴`, `2.33·10⁻⁵`, `2.91·10⁻⁶` (ratio `8`).

*Needs:* RepresentationTheory/LieGroups §3.3; Mathlib `NormedSpace.exp`.

## Downstream consumers

Stiff integrators and their step-size control (Radau IIA codes, Rosenbrock and W-methods) use
Layers 1–3 and 5. Index-one and higher-index DAE solvers, including projection methods and the
spatial semi-discretizations of incompressible flow, use Layers 4–5. Error analysis of
exponential integrators and of splitting methods for parabolic and Schrödinger equations uses
Layers 6 and 9. Long-time simulation of Hamiltonian systems (molecular dynamics, celestial
mechanics, Hamiltonian Monte Carlo) uses Layers 7–9.

## Scope and ownership

This roadmap owns:

- the exact degrees and the error constant of the Padé table of `e^z`, its uniqueness up to the
  factor `Q(0)`, simple zeros and poles, order stars and the Ehle conjecture;
- the Radau IA, Lobatto IIIB and IIIC tableaux and their orders, and the stability functions,
  A- and L-stability of all six classical implicit families;
- B-stability and DJ-reducibility, the implications from B- to AN- and from AN- to A-stability,
  the Burrage–Butcher criterion, the three-way equivalence for distinct nodes, positivity of the
  weights of DJ-irreducible algebraically stable methods, and the algebraic and AN-stability of
  the families;
- the Weierstrass form, nilpotency index, solution formula and differentiation index of linear
  constant-coefficient DAEs;
- convergence and divergence of Runge–Kutta methods and convergence of multistep methods for
  semi-explicit index-one problems, and the convention for stability at `0` and `∞`;
- negative fractional powers and the analytic smoothing bound of an exponentially stable
  semigroup, and the parabolic convergence of the exponential Euler method;
- the necessity of the symplecticity condition for irreducible methods, `M = 0` for Gauss, and
  the determinant no-go theorem;
- the modified equation, its order form, the Cauchy and Benettin–Giorgilli bounds, the
  exponentially small local error, modified Hamiltonians and long-time energy conservation;
- the Lie–Trotter and Strang splittings and the third-order symmetric BCH formula.

Boundaries:

- [MatrixFunctionsAndMatrixEquations](../MatrixFunctionsAndMatrixEquations/README.md)
  §4.1 owns the Padé polynomials of `e^z`,
  their order condition and their uniqueness under `Q(0) = 1`; 1.1 consumes them and adds the
  exact degrees, the leading term and uniqueness without the normalization.
- [NonlinearStabilityOfTimeSteppingSchemes](../NonlinearStabilityOfTimeSteppingSchemes/README.md)
  §§1.1–1.3 owns the algebraic
  stability matrix, algebraic stability, the AN-stability function, AN-stability, the
  contractivity of algebraically stable methods, the equivalence of algebraic and AN-stability
  for distinct nodes and BN-stability on `ℂ`; Layer 3 consumes them.
- OneStepMethodsForODEs owns the stability function with its determinant quotient, the
  stability region, A- and L-stability, contractivity of the implicit Euler and midpoint rules,
  Cooper's theorem and the sufficiency of `M = 0` for symplecticity (§§5–6). This roadmap
  consumes them.
- RungeKuttaOrderTheoryAndBSeries owns trees, B-series, the order theorem,
  simplifying assumptions, collocation and the orders of Gauss, Radau IIA and Lobatto IIIA. Its
  exclusions (stability functions, Padé, algebraic stability, modified equations) are taken up
  here, with the Padé polynomials and algebraic stability from the two owners above.
- [LinearMultistepMethods](../LinearMultistepMethods/README.md) owns multistep methods, the root
  condition, zero-stability, Dahlquist's barriers, the region of absolute stability and
  A-stability of BDF2. This roadmap owns only their use for DAEs and the convention at `0` and
  `∞`.
- [ExponentialIntegrators](../ExponentialIntegrators/README.md) owns evolution families, mild
  solutions, φ-functions and the non-parabolic convergence of exponential Euler and of a
  second-order exponential Runge–Kutta method; it excludes analytic semigroups and fractional
  powers, which are owned here.
- [LangevinAndHamiltonianMonteCarlo](../LangevinAndHamiltonianMonteCarlo/README.md) §2 owns the
  leapfrog map, its symplecticity and its modified energy on quadratic potentials; it is used
  here only as a Check.
- [RepresentationTheory/LieGroups](../RepresentationTheory/LieGroups/README.md) §3.3 owns the
  Baker–Campbell–Hausdorff series in a complete normed algebra (convergence, the product identity,
  the cubic remainder); 9.2 consumes it and owns only the symmetric third-order formula with its
  `O(t⁵)` remainder.
- [QuantumOptimization](../QuantumOptimization/README.md) §5.2 owns the first-order product bound
  for two Hermitian matrices; 9.1 is about flows of nonlinear vector fields and uses nothing from
  it.
- [SymplecticGeometry](../SymplecticGeometry/README.md) and Tau Ceti own symplectic forms,
  Hamiltonian vector fields and flows.

Not part of this roadmap: B-convergence and order reduction for stiff nonlinear problems;
Rosenbrock and W-methods; A(α)-stability, G-stability and the optimality of the trapezoidal rule;
higher-index DAE methods and the variable-coefficient strangeness index; partitioned and
additive methods; the S-irreducible equivalence theorem; composition methods of higher order.

## Exact supplier contracts

### From OneStepMethodsForODEs

- §§1.1–1.2: `meshNode`, `oneStepSeq`, copied verbatim (through RungeKuttaOrderTheoryAndBSeries).
- §2.1: `ButcherTableau`, `ButcherTableau.IsStage`, `ButcherTableau.stages`,
  `ButcherTableau.increment`, copied verbatim; §2.3: unique solvability of the stage equations
  for `|h| L α < 1` (used in 7.1 and 8.5).
- §5.1: `ButcherTableau.stabilityFunction`, copied verbatim, and the determinant quotient
  (used in 2.2–2.3). §5.2: `ButcherTableau.stabilityRegion`, `ButcherTableau.IsAStable`,
  `ButcherTableau.IsLStable`, copied verbatim, and its Check of a reducible method (used in 3.2).
- §6.1: contractivity of the implicit Euler and midpoint rules (a Check of 3.1); §6.2: Cooper's
  theorem; §6.3: `M = 0` implies symplecticity (used in 7.1 and 8.5).

### From RungeKuttaOrderTheoryAndBSeries

- §2.1: `OrderedTree`, `OrderedTree.order`, `OrderedTree.density`, `OrderedTree.Swap`,
  `ButcherTree`, `ButcherTree.out`, `ButcherTree.order`, `ButcherTree.density`, copied verbatim.
- §3.3: `OrderedTree.stageWeight`, `OrderedTree.weight`, `ButcherTree.weight`, copied verbatim.
- §4.1–4.2: `ButcherTableau.TreeConditions`, `ButcherTableau.HasAutonomousOrder`, copied
  verbatim, and Butcher's theorem (used in 2.1, 5.1).
- §5.1: `ButcherTableau.SimplifyingC`, copied verbatim, and the simplifying-assumptions theorem
  (used in 2.1).
- §§6.1, 6.5: `collocationTableau`, `gaussNodePoly`, `radauIIANodePoly`, `lobattoIIIANodePoly`,
  copied verbatim, and the orders of the Gauss, Radau IIA and Lobatto IIIA methods (used in 2.3).

### From [MatrixFunctionsAndMatrixEquations](../MatrixFunctionsAndMatrixEquations/README.md)

- §4.1: `padeNum`, `padeDen`, copied verbatim; the order condition and the uniqueness under
  `Q(0) = 1` (used in the routes of 1.1 and 2.3).

### From NonlinearStabilityOfTimeSteppingSchemes

- §1.1: `ButcherTableau.algStabMatrix`, `ButcherTableau.IsAlgebraicallyStable`, copied verbatim;
  the contractivity of algebraically stable methods on dissipative fields in a real inner
  product space (3.1, and the route of the three-way equivalence in 3.2).
- §1.2: `ButcherTableau.anStabilityFunction`, `ButcherTableau.IsANStable`, copied verbatim;
  AN-stability implies algebraic stability for distinct nodes (used in 3.2).
- §1.3: BN-stability on `ℂ` and its equivalence with algebraic stability for distinct nodes,
  whose route 3.2 extends to B-stability implies AN-stability for any nodes.

### From LinearMultistepMethods

- §1.1: `LinearMultistepMethod`, `LinearMultistepMethod.rho`; §1.2:
  `LinearMultistepMethod.OrderConditions`; §2.1: `LinearMultistepMethod.RootCondition`; all
  copied verbatim. §§2.2, 3.2: discrete stability and the convergence rate (used in 5.3).

### From ExponentialIntegrators

- §1.1: `IsMildSolutionOn`; §3.1: `expEulerStep`, `expEulerIncrement`; copied verbatim. §3.2:
  the defect bound (compared in 6.2); §3.3: the non-parabolic global error (compared in a Check
  of 6.2).

### From RepresentationTheory/LieGroups

- §3.3: the Baker–Campbell–Hausdorff series in a complete normed algebra, its absolute
  convergence on an explicit neighbourhood and the product identity `exp x · exp y = exp B(x, y)`
  (used in 9.2).

### From Tau Ceti

- `TauCeti.Semigroups.StronglyContinuousSemigroup`,
  `TauCeti.Semigroups.StronglyContinuousSemigroup.realOperator`,
  `TauCeti.Semigroups.StronglyContinuousSemigroup.HasGrowthBound`
  (`TauCeti/Analysis/Semigroups/`).
- `TauCeti.flowOfLipschitz`, `TauCeti.hasDerivAt_flowOfLipschitz`,
  `TauCeti.contDiff_flowOfLipschitz_apply` (`TauCeti/Dynamics/Flow/OfLipschitz.lean`).
- `TauCeti.SymplecticForm`, `TauCeti.SymplecticForm.hamiltonianVectorField`,
  `TauCeti.SymplecticForm.apply_fderiv_hamiltonianFlow` (`TauCeti/Geometry/Symplectic/`), used in
  7.1, 8.5 and a Check of 9.1.

### From Mathlib

- `Polynomial.roots`, `Squarefree`, `Complex.exp`, `Lagrange.basis`,
  `Polynomial.shiftedLegendre`.
- `Matrix.PosSemidef`, `Matrix.fromBlocks`, `Matrix.reindex`, `Matrix.fromCols`, `Matrix.rank`,
  `Matrix.of`, `nilpotencyClass`.
- `Real.Gamma`, `NormedSpace.exp`, `iteratedDeriv`, `Composition`, `LipschitzWith.add`,
  `Flow.map_add`.

## Beyond this roadmap

- B-convergence and order reduction of implicit Runge–Kutta methods for stiff nonlinear problems
  with one-sided Lipschitz constants (HW, Section IV.15, from p. 225), and the convergence of
  Radau IIA for singular perturbation problems (HW, Chapter VI).
- The equivalence of B-stability and algebraic stability for S-irreducible methods (HW,
  Theorem IV.12.18, p. 188).
- The strangeness index and the variable-coefficient theory of Kunkel–Mehrmann, Chapters 3–4,
  and Runge–Kutta methods for index-two and index-three problems (HW, Chapter VII).
- Higher-order composition and splitting methods, and the fifth-order term `S₅` of the symmetric
  BCH formula (HLW, (III.4.15), p. 87).

## Prior formalization

[lean-NASC](https://github.com/bjbraams/lean-NASC) (Apache-2.0), by the author of this roadmap,
at commit 609a366, proves the following without `sorry`, in its own predicates, in
`NASC/StiffAndGeometric.lean`:
- §3.1: the contractivity of a step with nonnegative weights and positive semidefinite `M`, for
  any two stage vectors of a dissipative field on a real inner product space
  (NASC.RungeKuttaTableau.norm_update_sub_le_of_algebraicStability), the theorem of
  NonlinearStabilityOfTimeSteppingSchemes §1.1 that 3.1 consumes.
- §4.1: the Weierstrass decomposition of a regular pencil over any field
  (NASC.exists_weierstrassDecomposition).
- §9.2: the symmetric BCH formula to third order in a complete normed real algebra
  (NASC.strang_exp_sub_corrected_exp_isBigO).

Its Padé A-stability statement (1.3) has an admitted proof. Its first modified-field correction
(the uniqueness of a second Taylor coefficient) and its energy bound (which takes the
exponentially small defect of each step as a hypothesis) are not credited; 8.1 and 8.5 state the
recursion of the modified equation and derive the energy bound from the local error of 8.4.

## References

The locators refer to these editions; page numbers are printed page numbers.

- E. Hairer, C. Lubich and G. Wanner, *Geometric Numerical Integration*, 2nd ed., Springer Series
  in Computational Mathematics 31, Springer, 2006 (cited as HLW).
- E. Hairer and G. Wanner, *Solving Ordinary Differential Equations II: Stiff and
  Differential-Algebraic Problems*, 2nd ed., Springer Series in Computational Mathematics 14,
  Springer, 1996 (cited as HW).
- M. Hochbruck and A. Ostermann, Exponential integrators, *Acta Numerica* 19 (2010), 209–286
  (cited as Hochbruck–Ostermann).
- P. Kunkel and V. Mehrmann, *Differential-Algebraic Equations: Analysis and Numerical
  Solution*, 2nd ed., EMS Textbooks in Mathematics, EMS Press, 2024 (cited as Kunkel–Mehrmann;
  numbers and pages are those of this edition, which numbers by chapter, section and item).
