# Roadmap: Irregular singularities of linear systems

**Summary.** This roadmap builds the local analytic theory of a linear system
`z^(r+1) Y′ = A(z) Y` at an irregular singular point of Poincaré rank `r ≥ 1`, for `A`
holomorphic at `0` with distinct eigenvalues of `A(0)`: the formal normal form, the sectorial
solutions that realize it, the Stokes matrices that compare them, and the Malgrange–Sibuya
classification by Stokes data. The formal theory is stated over `R⟦X⟧` for a commutative
`ℂ`-algebra `R`, with the differences of the leading eigenvalues units of `R`. The analytic
theory is stated for holomorphic families `A(z, u)` over an open parameter set `U`, with values
in a finite-dimensional local commutative Banach `ℂ`-algebra `B = ℂ ⊕ 𝔪` (`𝔪` nilpotent), so that
families and their finite nilpotent thickenings are covered; a single system is the constant
family with `B = ℂ`.

- Formal theory: gauge transformations and the homological equation `z^(r+1) T′ = A T − T B`;
  the formal block splitting of a system whose leading term has blocks with coprime
  characteristic polynomials;
  the unique formal normal form `diag(Λ₁, …, Λₙ)` with polynomials `Λⱼ` of degree at most `r`
  and the gauge `T` with `T(0) = 1`; the formal fundamental solution `T z^L exp Q`; the formal
  meromorphic classification (`Λ` up to a permutation and integer shifts of the exponents `L`);
  the convergence of `det T`.
- Sectorial theory: flat exponentials, anti-Stokes directions, Stokes arcs, generic arcs and arcs
  that are generic uniformly on a parameter set; local sectorial solutions asymptotic to `T`
  uniformly in the parameter, their gluing along uniformly generic arcs, and the main asymptotic
  existence theorem in this setting with Gevrey bounds of order `1/r`; uniqueness on
  arcs of opening larger than `π/r` and its failure on arcs of opening `π/r`; the identification
  of every asymptotic expansion of a solution with the formal one, and the Gevrey order `1/r` of
  `T`.
- The Stokes phenomenon: Stokes matrices between overlapping sectorial solutions, holomorphic in the
  parameter and unipotent with a prescribed zero pattern; the factorization of the topological
  monodromy into the formal monodromy `exp(2πi L)` and the Stokes matrices of one turn; triviality
  of all Stokes matrices exactly for convergent `T`.
- Classification: two families with the same normal form are equivalent by a gauge `G(z, u)`,
  holomorphic in both variables, with `G(0, u) = 1` and carrying the one family of sectorial
  solutions to the other, exactly when the Stokes matrices of their sectorial solutions on a
  common chain of arcs agree, and every holomorphic family of admissible
  Stokes matrices occurs near every parameter.
- Summability, for a single system with `B = ℂ`: `T` is `r`-summable in every direction that is
  not anti-Stokes, with the sectorial solutions as its sums.

The roadmap is a synthesis of several sources. Loday-Richaud (*Divergent Series, Summability
and Resurgence II*, Chapters 1, 3–5 and 7) supplies the formal invariants, the main asymptotic
existence theorem, the Stokes cocycle, the Malgrange–Sibuya theorems with Sibuya's proof and the
summability of formal solutions; Wasow (*Linear Turning Point Theory*, Chapters 2–3) supplies the
block diagonalization and the integral-equation method for local asymptotic solutions; Sabbah
(*Introduction to Stokes Structures*, Chapter 12) supplies the sectorial lifting of formal
decompositions in the form used for the Riemann–Hilbert correspondence. The parameters and the
coefficient algebra `B` are an adaptation: the routes run the single-system arguments with
constants uniform on a small parameter set and with values in the Banach space of bounded
holomorphic functions of the parameter, and a statement with `B` is decided by its scalar part,
the image under the residue character `B → ℂ`. The layers follow proof
dependency: the formal layer feeds the sectorial layer, whose existence and uniqueness give the
Stokes matrices; the classification layer glues sectorial data; the summability layer combines
the existence theorem with the definitions of BorelSummabilityAndResurgence.

The nearest roadmaps are these. [AsymptoticExpansions](../AsymptoticExpansions/README.md) supplies
the asymptotic-expansion predicate (§1.1), Ritt's theorem on differentiating expansions in sectors
(§1.5) and the Borel–Ritt theorem (§1.6), of which the routes of Layer 2 use the forms with values
in a complete normed space. Its §10.4 owns the existence, uniqueness and Stokes multipliers (DLMF
2.7.17) of the second-order equation with an irregular singularity of rank one at infinity; after
`z ↦ 1/z`, the companion system and a constant conjugation (§1.2) these are the case `n = 2`,
`r = 1` of §§2.5, 2.6 and 3.1 here, which do not restate them.
[BorelSummabilityAndResurgence](../BorelSummabilityAndResurgence/README.md) supplies sectors in
logarithmic coordinates and Gevrey asymptotics (§2.1), the Cauchy–Heine and Ramis–Sibuya theorems
(§2.6) and `k`-summability (§3.1), all with values in a complex normed space, and leaves the
summability of formal solutions of linear systems to this roadmap.
[PainleveEquations](../PainleveEquations/README.md) owns the general Levelt–Turrittin decomposition
over `ℂ((z))` with ramification (§1.1). Its §4.1 states, for its rank-two local types and in
families with finite nilpotent thickenings, sectorial existence, overlap uniqueness, the formal
isotropy, the Stokes classification and the inverse construction, and so duplicates the analytic
core of this roadmap; each roadmap owns its own statements. The results here are stated so that
their case `n = 2`, for a family over a parameter chart with values in a finite nilpotent thickening
`B`, is the generic unramified case of that section, and PainleveEquations is a prospective consumer
(*Downstream consumers*). [PadicDifferentialEquationsAndRigidCohomology][padic] owns the formal
slopes and irregularity over `F((t))` (§RD.6.52a); nothing passes between it and this roadmap.

## How to read the build

Layer 1 is formal algebra over `R⟦X⟧` for a commutative ring `R` and over `ℂ⸨X⸩` (the isotropy
target of §1.3 over Laurent series with coefficients in a commutative `ℂ`-algebra). Layers 2–4 are
complex analysis on sectors, written in the logarithmic coordinate, for holomorphic families with
values in `B`. Layer 5 is prose, for a single system with `B = ℂ`: it combines Layer 2 with the
definition of `k`-summability of BorelSummabilityAndResurgence. `Suggested.lean` states every
headline with a Lean name together with every conclusion attached to it here; it is not an
exhaustive acceptance test, and the prose headlines are targets of the same standing.

## Conventions

- **Systems.** A system of Poincaré rank `r` at `0` is `z^(r+1) Y′ = A(z) Y` with `A` a square
  matrix indexed by a finite type `ι`, holomorphic on a disc `|z| < ρ`. The leading eigenvalues
  are the diagonal entries of `A(0)`, which is assumed diagonal with distinct entries in Layers
  2–4; a diagonalizable `A(0)` with distinct eigenvalues is reduced to this case by a constant
  conjugation (§1.2). Matrix asymptotics and derivatives are entrywise.
- **Coefficients and families.** In Layer 1, `R` is a commutative ring, a `ℂ`-algebra for the
  normal form, and "distinct leading eigenvalues" becomes "the differences `A(0)ᵢᵢ − A(0)ⱼⱼ`,
  `i ≠ j`, are units of `R`"; for `R = ℂ` the two agree. In Layers 2–4, `B` is a
  finite-dimensional local commutative `ℂ`-algebra with a complete norm making it a normed
  algebra (`NormedCommRing`, `NormedAlgebra ℂ B`, `IsLocalRing`, `FiniteDimensional ℂ B`), so
  `B = ℂ ⊕ 𝔪` with `𝔪` its nilpotent maximal ideal, and `χ : B →ₐ[ℂ] ℂ` is the residue character
  with kernel `𝔪`; an element of `B` is a unit exactly when its image under `χ` is nonzero. A family
  is `A : ℂ → P → Matrix ι ι B`, holomorphic in `(z, u)` on `{|z| < ρ} × U` with `U` open in a
  finite-dimensional complex normed space `P`; the leading eigenvalues at `u` are
  `χ(A(0, u)ᵢᵢ)`, assumed pairwise distinct at every `u ∈ U`, and `(T(u), Λ(u))` is the normal
  form at `u` (`IsNormalFormFamily`). A single system is the family over a one-point `U` with
  `B = ℂ` and `χ = id`; Layer 5 is stated only in that case.
- **Gauge transformations.** `T` carries the system with matrix `B` to the one with matrix `A`
  when `z^(r+1) T′ = A T − T B` (`IsFormalGauge` for formal `T`); then `Y = T Y₀` solves the
  `A`-system when `Y₀` solves the `B`-system. A normal form is `diag(Λ₁, …, Λₙ)` with polynomials
  `Λⱼ` of degree at most `r`; its exponent is `L = (Λⱼ)_r` and its exponential part is
  `Q = −∑_{k<r} (Λⱼ)_k z^(k−r) / (r − k)` (`formalExponential`).
- **Logarithmic coordinates.** As in
  [BorelSummabilityAndResurgence](../BorelSummabilityAndResurgence/README.md) §2.1, `z = exp ζ`, the
  sector `a < arg z < b`, `0 < |z| < R` is `logSector a b R = {ζ | Re ζ < log R, a < Im ζ < b}`, so
  that directions are real numbers and sectors of opening larger than `2π` are sets of complex
  numbers. A solution `Y` of the system becomes `W(ζ) = Y(exp ζ)` with
  `dW/dζ = exp(−rζ) A(exp ζ) W`, and the gauge equation for a sectorial solution `F` reads
  `dF/dζ = exp(−rζ) (A(exp ζ) F − F Λ(exp ζ))`, where `Λ(exp ζ)` evaluates the polynomials with
  coefficients in `B` at `exp ζ` (`evalAt`). The term `cₙ zⁿ` is `exp(nζ) cₙ`.
- **Asymptotics on open sectors** hold on every closed proper subsector (Loday-Richaud,
  Definition 1.1.1, p. 2), uniformly in the parameter: `HasSectorialExpansion a b U c f` asks for
  the remainder bounds along the filter `logSubsectorFilter a' b'` of `Re ζ → −∞` with
  `a' ≤ Im ζ ≤ b'`, for all `a < a' ≤ b' < b`, with one constant for all `u ∈ U`. At a single
  parameter it is Tau Ceti's `Asymptotics.HasAsymptoticExpansion` in the scale `exp(nζ)`
  (`hasSectorialExpansion_singleton_iff`).
- **Directions.** With leading eigenvalues `ev`, the direction `α` is anti-Stokes
  (`IsAntiStokes`) when `r α ≡ arg(ev i − ev j) mod 2π` for some `ev i ≠ ev j`: there
  `exp(q_i − q_j) ≈ exp(−(ev i − ev j)/(r z^r))` decays fastest. The Stokes arc of `α` is the
  closed arc of length `π/r` bisected by `α`, on which `exp(q_i − q_j)` is flat in the interior;
  an open arc is generic (`IsGenericArc`) when it contains no Stokes arc (Loday-Richaud,
  Definitions 3.3.5, 3.3.6, pp. 77–78, and 3.3.9, p. 79). For a family the leading eigenvalues
  `ev u` move with `u`, and an arc is uniformly generic on `U` (`IsUniformlyGenericArc`) when a
  slightly larger arc is generic for every `u ∈ U`, or when `ev` is constant on `U` and the arc is
  generic for it. Since the eigenvalues are continuous in `u`, every arc generic for `ev u₀` with a
  margin is uniformly generic on a small enough neighbourhood of `u₀`.
- **Junk values.** `Real.log R` for `R ≤ 0` is junk, and every theorem that concludes on a sector
  assumes `0 < R ≤ ρ` (the radius of the disc of holomorphy of `A`) or produces `R > 0`; the
  monodromy theorem, which has no `ρ`, assumes `R > 0` and needs no holomorphy of `A`, since its
  hypotheses give the holomorphy of `W` and of the `F ν`. `π / r` at `r = 0` is `0`; every theorem
  that needs the irregular case assumes `1 ≤ r`. `taylorSeries` of a function not holomorphic at `0`
  is junk; it is used only under holomorphy hypotheses. The inverse `⁻¹` of a singular matrix is
  junk; the monodromy theorem assumes the Stokes matrices invertible. Every family theorem
  concludes only at parameters in its set `U` or in a neighbourhood `V ⊆ U` it produces, so
  values of `A` off `U` are never used.
- **Namespace.** Implementations live in `TauCeti`; `Suggested.lean` states the prototypes in
  `TauCetiRoadmap.IrregularSingularitiesOfLinearSystems`.

## Layer 1: formal theory

### 1.1 Gauge transformations and block splitting

**Definitions.** Over a commutative ring `R`: `formalDeriv T` is the entrywise derivative of a
matrix over `R⟦X⟧`; `IsFormalGauge r A B T` is `X^(r+1) • formalDeriv T = A * T − T * B`;
`leadingBlock A p a` is the block of `A(0)` on the indices labelled `a` by a partition `p`.

- **Formal block splitting** (`existsUnique_formalBlockSplitting`): over a commutative ring `R`,
  let `r ≥ 1`, let `A(0)` be block diagonal for a partition `p`, with pairwise coprime
  characteristic polynomials of the blocks. Then there is exactly one pair `(T, B)` with
  `T(0) = 1`, every coefficient of positive order of `T` block-off-diagonal, `B` block diagonal,
  and `IsFormalGauge r A B T`.
  Adaptation of the formal block diagonalization of Wasow, §2.3, p. 16, to the irregular point
  and to coefficients in `R`, with the homological system of Loday-Richaud, (3.8), p. 76.

*Proof route.* Compare coefficients of `zᵏ`: the term of order `k` of `z^(r+1) T′` is
`(k − r) T_{k−r}`, already known because `r ≥ 1`. The block-diagonal part of the equation gives
`B_k` from `A_k` and earlier terms; the block-off-diagonal part is the Sylvester equation
`A₀ T_k − T_k A₀ = known` on each pair of blocks, uniquely solvable because the blocks'
characteristic polynomials are coprime: from `u p_a + v p_b = 1` and Cayley–Hamilton
(`Matrix.aeval_self_charpoly`), `p_b` of the block `a` is invertible, and so is the Sylvester
operator, over any commutative ring. Uniqueness is the same triangular recursion.

*Needs:* Mathlib's `PowerSeries.derivative`, `Matrix.charpoly`, `Matrix.aeval_self_charpoly`.

**Checks.**
- `formalDeriv` of the diagonal matrix with entries `X²` and `1` has entries `2X` and `0`.
- `formalDeriv (T * T) = formalDeriv T * T + T * formalDeriv T`; negative control: it is not
  `2 • T * formalDeriv T` for `T = [[1, X], [X², 1]]`, where the entry `(0, 0)` is `3X²` against
  `4X²`.
- `formalDeriv` of a constant matrix is `0`.
- `IsFormalGauge r A A 1` holds for every `A`; negative control: `IsFormalGauge r A B 1` fails
  for `A ≠ B`.
- The Euler system `eulerSystem = [[−1, X], [0, 0]]` and its gauge `[[1, Ê], [0, 1]]` with the
  Euler series `eulerSeries` satisfy `IsFormalGauge 1` with `B = diag(−1, 0)`
  (`isFormalGauge_eulerSystem`; entry `(0, 1)` is `X² Ê′ + Ê = X`).
- Composition: if `IsFormalGauge r A B T` and `IsFormalGauge r B C U` then
  `IsFormalGauge r A C (T * U)`.
- `leadingBlock A p a` for one label is `A(0)`; for the identity partition of `Fin 2` it is the
  `1 × 1` block `A(0)ₐₐ`; for `A = [[1, X], [0, 0]]` the two blocks have characteristic
  polynomials `x − 1` and `x`, coprime.
- Negative control for coprimality: `A(0) = 1` on `Fin 2` with two blocks has equal block
  polynomials, and the order-one Sylvester equation of `A = 1 + [[0, X], [X, 0]]` has a zero
  determinant and no solution.
- With one block, the splitting is `T = 1`, `B = A`; with blocks `{0, 1}`, `{2}` of a random
  `3 × 3` system at `r = 1, 2` the recursion has nonzero determinants and zero residual through
  order 7.
- Negative control for `r ≥ 1` (`not_exists_formalBlockSplitting_rank_zero`): at `r = 0` the
  system `[[1, X], [0, 0]]` has no splitting, since the order-one equation of the entry `(0, 1)`
  reads `t₁ = t₁ + 1`; at `r = 1` the same system splits with `T₀₁ = −∑_{n≥1} (n − 1)! zⁿ`.

### 1.2 The formal normal form

**Definition.** `normalFormMatrix Λ` is `diag(Λ₁, …, Λₙ)` as a matrix of power series.

- **Formal normal form** (`existsUnique_formalNormalForm`): over a commutative `ℂ`-algebra `R`,
  for `r ≥ 1` and `A(0)` diagonal with `A(0)ᵢᵢ − A(0)ⱼⱼ` a unit of `R` for `i ≠ j`, there is
  exactly one pair `(T, Λ)` with `T(0) = 1`, `deg Λⱼ ≤ r` and
  `IsFormalGauge r A (normalFormMatrix Λ) T`; then `Λⱼ(0) = A(0)ⱼⱼ`. For `R = ℂ` this is
  Loday-Richaud, Theorem 3.3.1, p. 72, and the homological system (3.8), p. 76, in the unramified
  case with distinct leading eigenvalues; for general `R` it is an adaptation, by the proof route
  below.
- **Diagonalizable leading term** (prose target): if `A(0) = P D P⁻¹` with `D` diagonal with
  distinct entries, `P T`, with `T` the normal-form gauge of `P⁻¹ A P`, is the unique gauge of
  `A` to `diag(Λ)` with constant term `P`.
- **Parameters** (prose target): if the coefficients of `A` are holomorphic functions of `u` in an
  open set `U` with `A(0, u)` diagonal and pairwise distinct `χ(A(0, u)ᵢᵢ)`, the coefficients of
  `T(u)` and `Λ(u)` are holomorphic in `u`: by the recursions of the proof route each is a
  polynomial in the coefficients of `A`, the inverses of the differences and rational numbers.

*Proof route.* Apply §1.1 with the partition into singletons: the characteristic polynomials
`x − A(0)ᵢᵢ` and `x − A(0)ⱼⱼ` are coprime exactly when the difference is a unit, and
`B = diag(b₁, …, bₙ)`. The diagonal gauge `tⱼ = exp(∑_{k>r} (bⱼ)_k z^(k−r)/(k − r))`, which needs
division by integers and so the `ℂ`-algebra structure, satisfies `z^(r+1) tⱼ′ = (bⱼ − Λⱼ) tⱼ` with
`Λⱼ` the truncation of `bⱼ` at degree `r`, so `T · diag(t)` is a gauge to `diag(Λ)`. Uniqueness:
for two solutions, `M = T⁻¹ T′` satisfies `z^(r+1) M′ = diag(Λ) M − M diag(Λ')` with `M(0) = 1`
and `Λ(0) = Λ'(0) = diag A(0)`. Off the diagonal, `z^(r+1) Mᵢⱼ′ = (Λᵢ − Λ'ⱼ) Mᵢⱼ` with
`Λᵢ(0) − Λ'ⱼ(0)` a unit, so the lowest coefficient of `Mᵢⱼ` is `0` and, inductively, all are. On
the diagonal `Mᵢᵢ` is a unit and `z^(r+1) Mᵢᵢ′/Mᵢᵢ = Λᵢ − Λ'ᵢ` has order above `r` and degree at
most `r`, so `Λᵢ = Λ'ᵢ` and `Mᵢᵢ′ = 0`, hence `Mᵢᵢ = 1` since `R` has no additive torsion.

*Needs:* 1.1; Mathlib's `PowerSeries.exp` composition and `Polynomial` coercions.

**Checks.**
- Euler system: `Λ = (−1, 0)`, `T₀₁ = Ê = ∑_{n≥0} (−1)ⁿ n! z^(n+1)` (coefficients
  `0, 1, −1, 2, −6, 24, −120, 720`).
- The diagonal gauge kills the coefficients of order above `r`: for
  `A = diag(2, −1) + z [[1, 2], [3, 4]] + z² [[0, 1], [−1, 0]]` at `r = 1`, the §1.1 splitting has
  `b₀ = 2 + z + 2z² + (5/3)z³ + …` and `b₁ = −1 + 4z − 2z² − 3z³ + …`, so `Λ = (2 + z, −1 + 4z)`,
  and the residual of `z² tⱼ′ = (bⱼ − Λⱼ) tⱼ` is zero through order 7.
- `normalFormMatrix` of a constant family is a constant diagonal matrix; of `(1 + 2X, 0)` it has
  `(0, 0)` entry with coefficients `1, 2, 0, …`.
- Negative control: without the degree bound uniqueness fails. For the system of the previous
  Check, `(T, b)` and `(T diag(t), Λ)`, with `T` the §1.1 splitting, are two different pairs with
  constant term `1`, since `deg bⱼ > 1 = r`; for the Euler system `b = Λ` and they coincide.
- Coefficients in the dual numbers `ℂ[ε]/(ε²)`: for `A = [[1 + ε, X], [0, 0]]` at `r = 1`, whose
  leading difference `1 + ε` is a unit, `Λ = (1 + ε, 0)` and `T₀₁ = −∑_{n≥1} (n − 1)! (1 − nε) zⁿ`
  (coefficients `−1 + ε, −1 + 2ε, −2 + 6ε, −6 + 24ε`); at `ε = 0` it is the series of §1.1.
- Negative control for the unit hypothesis (`not_exists_formalNormalForm_dualNumber`): for
  `A = [[ε, X], [0, 0]]` over the dual numbers the leading difference `ε` is nonzero but not a
  unit, and there is no normal form with `deg Λⱼ ≤ 1`: the order-one equation of the entry
  `(0, 1)` reads `ε t₁ + 1 = 0`.

### 1.3 Laurent solutions and formal classification

**Definition.** `laurentNormalForm Λ` is `diag(Λ₁, …, Λₙ)` over `ℂ⸨X⸩`.

- **Scalar Laurent solutions** (`exists_ne_zero_laurent_solution_iff`): for a polynomial `c` of
  degree at most `r`, `X^(r+1) t′ = c t` has a nonzero Laurent solution exactly when `c = m X^r`
  for an integer `m`.
- **Formal meromorphic classification** (`formallyEquivalent_iff`): two normal forms of degree at
  most `r` are related by an invertible gauge over `ℂ⸨X⸩` exactly when there is a permutation `σ`
  with `Λᵢ − Λ'_{σ i} = mᵢ X^r`, `mᵢ ∈ ℤ`: the polynomial parts of `Q` agree and the exponents
  agree modulo `ℤ`. Loday-Richaud, the paragraph on formal invariants, p. 75.
- **Formal isotropy** (prose target): let `R` be a commutative `ℂ`-algebra (`ℂ` itself, or the
  algebra `B` of Layers 2–4), `r ≥ 1`, and `Λ = diag(Λ₁, …, Λₙ)` with `Λⱼ ∈ R[X]` and
  `Λᵢ(0) − Λⱼ(0)` a unit of `R` for `i ≠ j`. A matrix `U` of Laurent series over `R` with
  `X^(r+1) U′ = Λ U − U Λ` is constant diagonal. Over `ℂ` the hypothesis is that the `Λⱼ(0)` are
  distinct (Loday-Richaud, Definition 3.5.1, p. 91, and the statement on p. 92 that the
  isotropies are constant diagonal when the `qⱼ` are distinct); over `R` it is an adaptation with
  the same proof. At `r = 0` it fails: with `Λ = (0, 1)` the matrix with `U₀₁ = X⁻¹` and all other
  entries `0` solves `X U′ = Λ U − U Λ`, since `X · (−X⁻²) = (0 − 1) X⁻¹`.

*Proof route.* Scalar: write `t = X^v u` with `u(0) ≠ 0`; then `v X^r + X^(r+1) u′/u = c`, so
the coefficients of `c` below `r` vanish, `c_r = v`, and `u′ = 0` because `deg c ≤ r`.
Classification: the equation is entrywise `X^(r+1) Tᵢⱼ′ = (Λᵢ − Λ'ⱼ) Tᵢⱼ`; an invertible `T`
has a permutation `σ` with `T_{i σ i} ≠ 0` (expand the determinant), and conversely the
permutation matrix times `diag(X^mᵢ)` is a gauge. Isotropy, over `R`: entrywise
`X^(r+1) Uᵢⱼ′ = (Λᵢ − Λⱼ) Uᵢⱼ`. Off the diagonal, if the lowest nonzero coefficient `c` of `Uᵢⱼ`
sits at order `v`, the left side starts at order `v + r > v`, so `(Λᵢ(0) − Λⱼ(0)) c = 0` and
`c = 0` because the difference is a unit: `Uᵢⱼ = 0`. On the diagonal `X^(r+1) Uᵢᵢ′ = 0`, so every
coefficient `k cₖ` with `k ≠ 0` vanishes, and `Uᵢᵢ` is constant because `R` is a `ℂ`-algebra.

*Needs:* Mathlib's `LaurentSeries.derivative`, `HahnSeries.order`, `Matrix.det_apply`.

**Checks.**
- `z^m` solves `X^(r+1) t′ = m X^r t` for `r = 0, 1, 2` and `m = −2, 0, 3` (zero residual).
- `c = X^r / 2` has no nonzero Laurent solution: the lowest order forces `v = 1/2`.
- Negative control for the degree bound (`exists_laurent_solution_X_pow_succ`): `t = exp X`
  solves `X^(r+1) t′ = X^(r+1) t`, while `X^(r+1)` is not an integer multiple of `X^r`.
- `laurentNormalForm (1 + L X)` and `laurentNormalForm (1 + (L + 1) X)` at `r = 1` are related
  by the gauge `X⁻¹` (zero residual for `L = 1/3`); over `ℂ⟦X⟧` they are not, which is the
  negative control for passing to Laurent series.
- `laurentNormalForm` of `(1, 2)` and `(2, 1)` are equivalent by the transposition; at `r = 0`
  those of `(1, 2)` and `(1, 3)` are equivalent (`2 − 3 = −1`), while at `r = 1` those of
  `(1, 2 + X)` and `(1, 3 + X)` are not (the constant terms `2` and `3` differ and no permutation
  matches them).

### 1.4 The formal fundamental solution

- **Formal fundamental solution** (prose target): `Ŷ = T z^L exp Q` with `L = diag((Λⱼ)_r)` and
  `Q = diag(qⱼ)`, `qⱼ = −∑_{k<r} (Λⱼ)_k z^(k−r)/(r − k)`, solves the system formally; in the
  logarithmic coordinate `z^L exp Q` is `formalExponential r Λ ζ` (Loday-Richaud, Theorem 3.3.1,
  p. 72).

*Proof route.* `d/dζ` of the exponent of `formalExponential` is
`L + ∑_{k<r} (Λⱼ)_k exp(−(r−k)ζ) = exp(−rζ) Λⱼ(exp ζ)`; combine with the gauge equation.

*Needs:* 1.2.

### 1.5 The determinant of the gauge

**Definition.** `IsConvergent f`, for a power series over a normed ring: `‖fₙ‖ ≤ C Kⁿ` for some
`C, K > 0`.

- **Convergent determinant** (`isConvergent_det_of_isFormalGauge`): if `A` and `B` have
  convergent entries, `T(0) = 1` and `IsFormalGauge r A B T`, then `det T` is convergent, even
  when `T` diverges.

*Proof route.* Liouville's formula `X^(r+1) (det T)′ = (tr A − tr B) det T` (Jacobi's formula
for the derivation). Since `det T(0) = 1`, `tr A − tr B = X^(r+1) (det T)′/det T` is a
convergent series divisible by `X^(r+1)`, and `det T = exp ∫ (tr A − tr B)/X^(r+1)`.

*Needs:* 1.1; Mathlib's `Matrix.det_apply`, `PowerSeries.exp`.

**Checks.**
- Euler system: `det [[1, Ê], [0, 1]] = 1` while `Ê` diverges.
- For `A = diag(2, −1) + z [[1, 2], [3, 4]] + z² [[0, 1], [−1, 0]]` at `r = 1` with the §1.1
  splitting `(T, B)` (`T₀₁` with coefficients `0, −2/3, −11/9, −43/27, …`),
  `det T = exp ∫ (tr A − tr B)/z²` through order 6 and Liouville's formula holds through order 7.
- `IsConvergent` holds for polynomials and for `exp X` (with `C = K = 1`); negative control: it
  fails for the Euler series, since `n! ≤ C Kⁿ` fails for large `n`.

### Dependencies

Mathlib's power series, Laurent series and characteristic polynomials. §§1.3–1.5 are stated over
`ℂ`, except the isotropy target of §1.3, which is stated over a commutative `ℂ`-algebra; Layers
2–4 use §1.2 over `B`.

## Layer 2: sectorial solutions

### 2.1 Sectors, expansions and flatness

**Definitions.** `logSector a b R` (verbatim local copy from BorelSummabilityAndResurgence §2.1);
`logSubsectorFilter a b`; `HasSectorialExpansion a b U c f`, the expansion uniform in `u ∈ U`
(Conventions).

- **One parameter** (`hasSectorialExpansion_singleton_iff`): for `U = {u}`,
  `HasSectorialExpansion a b {u} c f` holds exactly when, on every closed proper subarc `[a', b']`,
  `f(·, u)` has Tau Ceti's asymptotic expansion `Asymptotics.HasAsymptoticExpansion` with
  coefficients `c(·, u)` along `logSubsectorFilter a' b'` in the scale `exp(nζ)`. Proof route below.
- **Flat exponentials** (`isFlat_cexp_iff`): for `r ≥ 1`, `exp(a z^(−r)) z^μ` is `O(z^N)` for
  every `N` on the closed arc `[φ₁, φ₂]` exactly when `Re(a exp(−i r φ)) < 0` for every `φ` in the
  arc.
- **Open-arc flatness criterion** (prose target): for `r ≥ 1`, a polynomial `q` in `1/z` of
  degree `r` with leading coefficient `a ≠ 0` and `μ ∈ ℂ`, `exp(q(z)) z^μ` is flat on every closed
  subarc of an open arc `(φ₁, φ₂)` exactly when `Re(a exp(−i r φ)) < 0` for every `φ` in the open
  arc, and it is then exponentially flat of order `r` on those subarcs. In particular it is flat
  on no open arc longer than `π/r` (Loday-Richaud, p. 103), since `Re(a exp(−i r φ))` vanishes at
  directions `π/r` apart. This is the form the routes of §§2.4–2.6, 3.1, 3.2 and 4.2 use for
  `exp(q_i − q_j) z^(L_i − L_j)`; the closed-arc form of `isFlat_cexp_iff` does not extend to such
  `q`: at `r = 2`, `exp(i/z² − 1/z)` has modulus `exp(−1/|z|)` at the direction `0`, flat on the
  closed arc `[0, 0]`, although `Re(i) = 0` there.
- **Flatness with coefficients in `B`** (prose target): for `q` a polynomial in `1/z` with
  coefficients in `B` and `μ ∈ B`, `exp(q(z)) z^μ` (that is `exp(q(e^ζ) + μζ)`) is flat on a closed
  subarc exactly when `exp(χ q(z)) z^(χ μ)` is: the quotient is `exp(n(ζ))` with `n` a polynomial in
  `e^(−ζ)` and `ζ` with coefficients in the nilpotent ideal `𝔪`, a polynomial in `e^(−ζ)` and `ζ`
  itself, which a flat exponential absorbs. Hence the open-arc criterion holds with `a` replaced by
  `χ a`. Proof route: expand `exp(n)` as a finite sum.

*Proof route.* One parameter: the product filter with `𝓟 {u}` is the image of the filter in `ζ`, so
the two `O`-statements are the same. Flat exponentials:
`|exp(a e^(−rζ))| = exp(e^(−r Re ζ) Re(a e^(−i r Im ζ)))`; on a compact arc with negative maximum
`−c`, the bound `exp(−c e^(−r x)) ≤ C_N e^(N x)` holds as `x → −∞`; at a direction with `Re = 0` the
modulus along the ray is `|z^μ|`, not flat. Open-arc criterion: the lower terms of `q` are
`O(|z|^(1−r))`, so on a closed subarc where the maximum of `Re(a e^(−irφ))` is `−c < 0`,
`|exp(q) z^μ| ≤ exp(−c |z|^(−r)/2)` for small `|z|`; conversely the zeros of `Re(a e^(−irφ))` are
simple, so a zero in the open arc has directions of positive real part on one side, inside the arc,
where the modulus grows.

*Needs:* Tau Ceti's `Asymptotics.HasAsymptoticExpansion`
(`TauCeti/Analysis/Asymptotics/Expansion/Basic.lean`); Mathlib's `Real.isBigO_exp_comp_exp_comp`.

**Checks.**
- `logSector 0 1 1` contains `−1 + 0.5i` and not `−1 + 1.5i`; `logSector a b R` is empty when
  `b ≤ a`.
- `logSubsectorFilter a b` is `⊥` when `b < a`; for `a ≤ b` it is not `⊥` (it contains the
  points `x + i a` as `x → −∞`).
- `{ζ | Re ζ < c}` belongs to `logSubsectorFilter a b` for every `c`; negative control: the
  bounded set `{ζ | |ζ| < 1}` does not, although it meets the strip, since the filter is the germ
  at `z = 0`.
- `HasSectorialExpansion` of a holomorphic function at `0` holds with its Taylor coefficients on
  every sector; negative control (proper subsectors): `exp(−1/z)` has the zero expansion on
  `(−π/2, π/2)` but not uniformly up to the boundary, where `|exp(−1/z)| = 1`.
- Uniformity in the parameter: `exp(u z)` has the expansion `∑ uⁿ zⁿ/n!` uniformly on the bounded
  set `U = {|u| < 1}`; negative control: `z/(z + u)` has an expansion on `(−π/2, π/2)` at every
  `u` of the disc `U = {|u − 1| < 1}`, but not uniformly, since at `u = |z| ∈ U` the remainder
  after `N = 1` terms is `z/(z + u) = 1/2`, not `O(|z|)`.
- `exp(ε/z)` over the dual numbers is `1 + ε/z`, flat on no arc, as `exp(χ(ε)/z) = 1` is not;
  `exp((−1 + ε)/z) = exp(−1/z)(1 + ε/z)` is flat on closed subarcs of `(−π/2, π/2)`, as
  `exp(−1/z)` is.
- Flatness at `φ = π` of `exp(1/z) z^(0.3 + 0.2i)`: ratio to `|z|^20` is `1.1·10⁻²²` at
  `Re ζ = −5`; at `φ = π/2` the ratio to `|z|` grows (`24.2`, `801` at `Re ζ = −5, −10`).
- Negative control for `r ≥ 1`: at `r = 0`, `exp(a + μζ)` with `a = −1`, `μ = 0.3 + 0.2i` is not
  flat (its ratio to `|z|` is `215` at `Re ζ = −10`), although the
  right side holds.

### 2.2 Anti-Stokes directions and generic arcs

**Definitions.** `IsAntiStokes r ev α`; `IsGenericArc r ev a b`;
`IsUniformlyGenericArc r ev U a b` for leading eigenvalues `ev u` depending on `u ∈ U`
(Conventions).

- **Short arcs are generic** (prose target): every open arc of length at most `π/r` is generic
  (Loday-Richaud, proof of Corollary 3.4.2 (iii), p. 88).
- **Arcs between anti-Stokes directions** (prose target): if `α < α⁺` are consecutive
  anti-Stokes directions then `(α − π/(2r), α⁺ + π/(2r))` is generic, of opening larger than
  `π/r`; every generic arc has length at most `2π/r` when `n ≥ 2`.

*Proof route.* An open arc of length `≤ π/r` cannot contain a closed arc of length `π/r`. For
the second, a Stokes arc inside `(α − π/(2r), α⁺ + π/(2r))` would be bisected by an anti-Stokes
direction strictly between `α` and `α⁺`. The anti-Stokes directions of the pairs `(i, j)` and
`(j, i)` alternate with spacing `π/r`.

*Needs:* 2.1.

**Checks.**
- Euler system (`ev = (−1, 0)`, `r = 1`): the anti-Stokes directions are `kπ`, `k ∈ ℤ`.
- `r = 2`, `ev = (1, 0)`: the pair `(0, 1)` gives `α = kπ` and the pair `(1, 0)` gives
  `α = π/2 + kπ`, alternating with spacing `π/2 = π/r`.
- `(−π/2, 3π/2)` is generic; negative control: `(−π/2 − 0.01, 3π/2)` is not, since it contains
  the Stokes arc `[−π/2, π/2]` of `0`.
- Every open arc of length `π` is generic for the Euler system (140 centres tested).
- With `ev` constant there is no anti-Stokes direction and every arc is generic; this is why the
  existence theorem assumes distinct leading eigenvalues.
- For a constant family, `IsUniformlyGenericArc r (fun _ => ev) U a b` is `IsGenericArc r ev a b`
  for nonempty `U`, through its second alternative.
- Leading eigenvalues `(0, 1 + u/2)` on `U = {|u| < 1}`, `r = 1`: the arc `(−π/6, 7π/6)` of
  opening `4π/3` is uniformly generic with margin `ε = 10⁻³` (`isUniformlyGenericArc_noCollision`;
  `10⁵` sampled parameters), since the anti-Stokes directions stay within `π/6` of `0` and `π`.
- Negative control, colliding eigenvalues (`not_isUniformlyGenericArc_collision`): for
  `(0, u)` on the same `U`, which collide at `u = 0`, the same arc is not uniformly generic: at
  `u = −i/2` the anti-Stokes direction `π/2` has its Stokes arc `[0, π]` inside it, and as `u`
  turns around `0` every direction is anti-Stokes.

### 2.3 Local existence

**Definitions.** `taylorSeries f`, `taylorMatrix A` for `B`-valued functions; `evalAt Λ z`, the
value of a polynomial with coefficients in `B` at `z ∈ ℂ`; `IsNormalFormFamily r ρ U χ A T Λ`, the
standing hypotheses of Layers 2–4 (`r ≥ 1`, `ρ > 0`, `U` open, `A` holomorphic in `(z, u)` on
`{|z| < ρ} × U`, `A(0, u)` diagonal with pairwise distinct `χ(A(0, u)ᵢᵢ)`, and `(T(u), Λ(u))` the
normal form of §1.2 of the Taylor series of `A(·, u)` at each `u ∈ U`);
`IsSectorialSolution r U A Λ T a b R F`: `F` is holomorphic in `(ζ, u)` on
`logSector a b R × U`, solves the gauge equation at each `u ∈ U`, and
`HasSectorialExpansion a b U` holds with the entries of `T`.

- **Local existence** (`exists_local_sectorialSolution`): under `IsNormalFormFamily`, for every
  `u₀ ∈ U` and every direction `θ` there are `δ > 0`, a neighbourhood `V ⊆ U` of `u₀` and `R > 0`
  with a family of sectorial solutions over `V` on `logSector (θ − δ) (θ + δ) R`. Adaptation of
  Wasow, Definitions 3.3-1 and 3.3-2 and Theorem 3.3-1 with its proof, pp. 42–44, from the parameter
  `ε → 0` on a compact accessible domain to the variable `z → 0` on a narrow sector; Sabbah, Theorem
  12.5, p. 181, states the local lifting at each direction (statement only), and Loday-Richaud,
  Corollary 3.4.5 (i), p. 90, states it for systems through Theorem 3.4.1, whose proof is not used
  here; the parameters and the algebra `B` are a further adaptation, by the proof route below.
- **Actual fundamental solution** (prose target): for a sectorial solution `F`,
  `F(ζ, u) formalExponential r Λ(u) ζ` solves `dW/dζ = exp(−rζ) A(exp ζ, u) W` on the sector, and
  `F(ζ, u)` is invertible at every point of the sector.

*Proof route.* Shrink `U` to a ball `V` about `u₀` with compact closure in `U`, on which the
coefficients `Tₙ(u)` are bounded holomorphic functions (§1.2, parameters), and let
`E = 𝒪_b(V, Matrix ι ι B)` be the Banach space of bounded holomorphic functions on `V` with the
sup norm. Borel–Ritt with coefficients in the complete space `E` (AsymptoticExpansions §1.6, after
`z ↦ 1/z`) gives `G` holomorphic on a sector of opening less than `2π` about `θ` with
expansion `T`, uniformly in `u ∈ V`; Ritt's theorem with values in `E` (AsymptoticExpansions §1.5;
Tau Ceti's `Asymptotics.isBigO_deriv_of_isBigO_sector`, `TauCeti/Analysis/Asymptotics/Ritt.lean`)
differentiates the expansion, so by §1.2 the defect
`K = z^(r+1) G′ − A G + G Λ` has the zero expansion, and `G` is invertible for small `|z|`. Put
`F = G (1 + H)`; then `z^(r+1) H′ = Λ H − H Λ − G⁻¹ K (1 + H)`, a linear equation for each column
of `H` separately, which variation of parameters turns into Wasow's vector integral equation
(3.3-5)/(3.3-8): entry `(j, k)` is an integral ending at `z` of `exp(q_jk(z) − q_jk(t))` times
the entry `j` of the flat inhomogeneity, along a path `γ_jk` on which `Re q_jk` does not increase
(progressive, Definition 3.3-1), `q_jk = q_j − q_k + (L_j − L_k) log z`. Accessibility
(Definition 3.3-2) is the step to adapt: for `δ < π/(4r)` and `R` small the leading term
`−(ev j − ev k)/(r z^r)` dominates `q_jk` and its derivative, and with
`g(φ) = Re((ev j − ev k) e^(−irφ))` the paths are: if `g > 0` on the closed arc, the segment
from the outer arc of the sector inward along the ray of `z`; if `g < 0` on it, the segment from
the vertex outward to `z`; otherwise `g` has exactly one zero in the arc and none of `g′` (their
zeros are `π/(2r)` apart), and the path is the ray from the vertex along the edge where `g < 0`
followed by the arc `|t| = |z|`, on which `Re q_jk` decreases. The paths have
bounded length, the kernel is bounded on them, and the integrand is `O(|t|^N)` for every `N`, so
for small `R` the operator is a contraction in the sup norm (Wasow (3.3-12)–(3.3-13)); its fixed
point `H` is flat, because on the parts of a path with `|t| ≥ 2^(1/r) |z|` the kernel is at most
`exp(−c |z|^(−r))` and on the rest the integrand is `O(|z|^N)`. With parameters: the paths
depend on `ev j − ev k` only through the sign pattern of `g` on the closed arc, which is locally
constant in `u` once `δ` is small for `u₀` and `V` is shrunk; the kernel bounds, the contraction
constant and the flatness constants are then uniform in `u ∈ V`, the integrand is holomorphic in
`u`, and the fixed point is holomorphic in `(ζ, u)` as a uniform limit of holomorphic iterates.
With coefficients in `B`, `exp(q_jk)` is `exp(χ q_jk)` times a polynomial in `1/z` and `log z`
with nilpotent coefficients (§2.1, flatness with coefficients in `B`), which only changes the
constants. Fundamental solution: by
Liouville's formula `det(F E)` solves a scalar linear equation, so it vanishes nowhere on the
connected sector unless it vanishes identically, and `F → 1`.

*Needs:* 1.2, 1.4, 2.1; AsymptoticExpansions §§1.5, 1.6 (with values in a complete normed
space); Tau Ceti's Ritt theorem; Mathlib's interval integrals and the contraction mapping
theorem.

**Checks.**
- `taylorSeries exp` has coefficients `1/n!`; `taylorSeries` of a polynomial is the polynomial.
- `taylorMatrix` of a constant matrix is that matrix; of `z ↦ [[1, z], [0, 0]]` it is
  `eulerSystem` with the sign of the `(0, 0)` entry changed.
- Negative control (junk): `taylorSeries` of `z ↦ ‖z‖` is `0`, since `deriv` of a function that is
  not complex differentiable is `0`; the theorems assume `A` holomorphic.
- `IsSectorialSolution` with `T = 1`, `A = Λ` diagonal constant: `F = 1` works on every sector;
  negative control: `F = 2` solves the gauge equation but has the wrong expansion.
- Euler system: the Borel sum `f(z) = ∫₀^∞ e^(−ξ/z)/(1 + ξ) dξ` solves `z² f′ + f = z` (residual
  `6.6·10⁻³⁶` at `z = 0.1 e^(0.4i)`), so `[[1, f], [0, 1]]` is a sectorial solution on
  `(−3π/2, 3π/2)`; the Laplace integral along the ray of angle `θ′ ≠ π` (mod `2π`) gives a local
  solution about every direction within `π/2` of `θ′`.
- `evalAt (C b) z = b`, `evalAt X z = z • 1`, and for `B = ℂ` `evalAt Λ z` is `Λ.eval z`.
- `IsNormalFormFamily` for a constant family with `B = ℂ` is the conjunction of the hypotheses on a
  single system: `A` holomorphic on the disc, `A(0)` diagonal with distinct entries, `(T, Λ)` the
  normal form.
- Family Euler system `A(z, u) = [[−u, z], [0, 0]]` on `U = {|u − 1| < 1/2}`: `Λ(u) = (−u, 0)`,
  `T₀₁(u) = ∑_{n≥1} (−1)^(n−1) (n − 1)! u⁻ⁿ zⁿ` (recursion checked through `n = 8` at
  `u = 1.2 + 0.3i`), with sums `∫₀^(∞ e^(iθ′)) e^(−ξ/z)/(u + ξ) dξ` along rays avoiding `−u`.
- Negative controls for `IsNormalFormFamily`: the dual-number system `[[ε, z], [0, 0]]` fails
  the distinctness hypothesis, since `χ(ε) = χ(0)`; the family `[[u, z], [0, 0]]` fails it on any
  `U` containing `0`.

### 2.4 Gluing on a generic arc

- **Gluing** (`exists_sectorialSolution_of_chain`): with the hypotheses of §2.3, let `F ν` be
  families of sectorial solutions over `U` on `logSector (a ν) (b ν) R`, `ν ≤ m`, with `0 < R ≤ ρ`,
  on arcs whose ends increase and whose consecutive members overlap, and let the union `(a 0, b m)`
  be uniformly generic on `U` for the leading eigenvalues `χ(A(0, u)ᵢᵢ)`. Then every `u₀ ∈ U` has a
  neighbourhood `V ⊆ U` with one family of sectorial solutions over `V` on
  `logSector (a 0) (b m) R`. Adaptation of Loday-Richaud, Lemma 3.5.13, p. 104, with its proof, pp.
  104–105, and the moving of factors along a covering that follows it, p. 105, in the single-level
  case; the remark after the proof of Lemma 3.4.3, p. 89, states the conclusion ("any generic arc is
  convenient").

*Proof route.* Induction on `m`; a sub-arc of a generic arc is generic, so it suffices to glue
`G` on `(a 0, b (m−1))` to `F m` on `(a m, b m)` across the overlap `O = (a m, b (m−1))`. There
`G E` and `F m E` are fundamental solutions (§2.3), so `(G E)⁻¹ F m E` is a constant `C`
(`Convex.is_const_of_fderivWithin_eq_zero`). Its entries `C_ij exp(q_i − q_j)` are asymptotic to
`δ_ij` on `O`, so `C_ii = 1` and `C_ij ≠ 0` only when `exp(q_i − q_j)` is flat on `O` (§2.1,
open-arc criterion),
that is, when `O` lies in an open arc of length `π/r` whose closure is the Stokes arc of an
anti-Stokes direction `α` of the pair. Since `(a 0, b m)` is generic that closure is not inside
it, so the open arc contains `(a 0, b (m−1))` or `(a m, b m)`. Order the indices so that `C` is
upper triangular and peel off the superdiagonals one after another (proof of Lemma 3.5.13,
pp. 104–105; inverting first reverses the order of the factors): `C = C_L C_R` with unipotent
`C_L`, `C_R` whose off-diagonal entries are supported on pairs flat on `(a 0, b (m−1))`,
respectively on `(a m, b m)`. Then `G E C_L E⁻¹` and `F m E C_R⁻¹ E⁻¹` are still sectorial
solutions (the factors solve `z^(r+1) U′ = Λ U − U Λ` and are asymptotic to `1` on their arcs),
they agree on `O`, and they glue; a closed subarc of `(a 0, b m)` splits at a direction of `O`
into closed subarcs of the two arcs. With parameters, `C(u)` is holomorphic in `u` (a product of
holomorphic matrices), and its zero pattern at each `u` is decided by the scalar parts `χ(ev)`
(§2.1, flatness with coefficients in `B`). Take the margin `ε` of uniform genericity and `V` so
small that the anti-Stokes directions move by less than `ε/2` on `V`; then the side, `C_L` or
`C_R`, to which a pair goes can be fixed at `u₀`, an entry vanishes at the parameters where its
pair is not flat on `O`, and where it does not vanish the exponential decays on closed subarcs
of its side with constants independent of `u`. The peeling uses only ring operations, so `C_L`,
`C_R` are holomorphic in `u` and the glued family is uniform on `V`. For the second alternative
of `IsUniformlyGenericArc` the anti-Stokes directions do not move.

*Needs:* 1.4, 2.1, 2.2, 2.3; Mathlib's `Convex.is_const_of_fderivWithin_eq_zero`.

**Checks.**
- Euler system: the Laplace sums at angles `0.3` and `π − 0.3`, sectorial on
  `(0.3 − π/2, 0.3 + π/2)` and `(π/2 − 0.3, 3π/2 − 0.3)`, agree on the overlap (difference below
  `10⁻⁵⁰` at `z = 0.1 e^(iπ/2)`), so `C = 1` and they glue to the sum on
  the generic arc `(0.3 − π/2, 3π/2 − 0.3)`.
- Negative control for genericity: the sums at angles `π ∓ 0.3`, on `(π/2 − 0.3, 3π/2 − 0.3)` and
  `(π/2 + 0.3, 3π/2 + 0.3)`, do not glue, and no sectorial solution exists on the union
  `(π/2 − 0.3, 3π/2 + 0.3)`, which contains the Stokes arc `[π/2, 3π/2]`. A solution `g` there
  would differ from each of the two sums in the entry `(0, 1)` by `c e^(1/z)`, `c′ e^(1/z)`; the
  exponential grows at directions below `π/2` and above `3π/2`, which lie in the respective arcs,
  so `c = c′ = 0` and the two sums would agree on `(π/2 + 0.3, 3π/2 − 0.3)`, against their jump
  `−2πi e^(1/z)` (BorelSummabilityAndResurgence §4.3; `S₀₁ = −2πi` in §3.1).

### 2.5 The main asymptotic existence theorem

- **Main asymptotic existence theorem** (`exists_sectorialSolution`): with the hypotheses of §2.3,
  for every arc `(a, b)` uniformly generic on `U` and every `u₀ ∈ U` there are a neighbourhood
  `V ⊆ U` of `u₀`, `R > 0` and a family of sectorial solutions `F` over `V` on `logSector a b R`
  with, on every proper subsector, the Gevrey bound of order `1/r`
  `‖F(·, u) − ∑_{n<N} Tₙ(u) zⁿ‖ ≤ C Kᴺ (N!)^(1/r) |z|ᴺ` entrywise for all `N` and all `u ∈ V`, the
  form of BorelSummabilityAndResurgence §2.1. Adaptation: the existence part is Loday-Richaud,
  Corollary 3.4.5, p. 90, with the remark on p. 89 that any generic arc is convenient; the Gevrey
  part is the argument by which Loday-Richaud derives the Maillet–Ramis theorem from the
  Ramis–Sibuya theorem, p. 142, carried over to systems.

*Proof route.* Existence: cover the closure of `(a, b)` by finitely many local sectors (§2.3)
forming a chain and glue (§2.4). Gevrey bound: by compactness of the circle of directions, finitely
many local solutions of §2.3 and their translates `ζ ↦ F′(ζ − 2πik)`, which are sectorial on the
arcs turned by `2πk`, cover every direction; choose `R` below all their radii and the radius of the
glued solution. Cover a proper closed subarc of `(a, b)` by finitely many open subarcs `I` of
opening less than `2π`, and complete `F` on each `I` by local solutions to a cyclic chain of `p ≥ 2`
arcs of opening less than `2π` turning once, all of radius at least `R`. Consecutive differences are
`F_j E (C_j − 1) E⁻¹` with `C_j` as in §2.4: a factor bounded on proper subsectors times
exponentials `exp(q_i − q_j) z^(L_i − L_j)` with `Re((ev i − ev j) e^(−irφ)) > 0` on the overlap,
hence `≥ c > 0` on its closed subarcs, so they are exponentially flat of order `r` on proper
subsectors (§2.1, open-arc criterion); the same holds across the wrap, where the last solution meets
the first one turned by `2π`. BorelSummabilityAndResurgence §2.6 (the Ramis–Sibuya theorem with
`k = r` and `ρ = R`, entrywise with values in the complete space `𝒪_b(V, B)`, which makes the
constants uniform in `u ∈ V`) gives a Gevrey series to which `F` is Gevrey asymptotic of
order `1/r` on `I`; it is `T` because Poincaré coefficients are unique. Finitely many subarcs `I`
give the bound on the proper subsector.

*Needs:* 2.1–2.4; BorelSummabilityAndResurgence §§2.1, 2.6.

**Checks.**
- Gevrey bound for the Euler sum on `|arg z| ≤ π/2 + 1`: the remainder after `N` terms is at
  most `0.389 · 3ᴺ N! |z|ᴺ` for `N < 15`, `|z| ∈ {0.05, 0.1, 0.2}`.
- `(−π/2, 3π/2)` is a generic arc of the Euler system on which the Borel sum is the sectorial
  solution; `(π/2 − 0.3, 3π/2 + 0.3)` is not generic and carries none (§2.4).
- Family Euler system on `U = {|u − 1| < 1/2}` (§2.3): the anti-Stokes directions `arg u` and
  `arg(−u)` stay within `π/6` of `0` and `π`, so `(−π/4, 5π/4)` is uniformly generic with margin
  `π/12`, and the Laplace sums in the directions of that arc form one family of sectorial
  solutions on it.

### 2.6 Uniqueness

- **Uniqueness on wide sectors** (`sectorialSolution_unique`): for `0 < R ≤ ρ` and any set
  `V ⊆ U` of parameters (a single point allowed), two families of sectorial solutions over `V` on
  `logSector a b R` with `b − a > π/r` coincide at every `u ∈ V`.
  Loday-Richaud, p. 103 (no exponential of order `r` is flat on an arc larger than `π/r`).
- **Non-uniqueness on arcs of opening `π/r`** (prose Check): for the Euler system,
  `[[1, f + c exp(1/z)], [0, 1]]` is a sectorial solution on `(π/2, 3π/2)` for every `c`.

*Proof route.* By the computation in the route of §2.4, `F₁⁻¹ F₂ = E C E⁻¹` with `C` constant;
entry `(i, j)` is `C_ij exp(q_i − q_j) z^(L_i − L_j)`, asymptotic to `δ_ij`. Off the diagonal it
would be flat on an open arc longer than `π/r`, so `C_ij = 0` by the open-arc criterion of
§2.1, applied at each `u` with the scalar parts (§2.1, flatness with coefficients in `B`); on the
diagonal `C_ii = 1`. The argument is pointwise in `u` and uses neither the openness of `V` nor the
holomorphy in `u`.

*Needs:* 2.1, 2.3, 2.4.

**Checks.**
- `|exp(1/z)|/|z|^10` at `|z| = 0.001` and `arg z = π/2 + 0.3, π, 3π/2 − 0.3` is
  `4.5·10⁻⁹⁹, 5.1·10⁻⁴⁰⁵, 4.5·10⁻⁹⁹`: flat on closed subarcs of `(π/2, 3π/2)`, so uniqueness fails
  at opening exactly `π`.

### 2.7 Expansions of solutions are formal solutions

- **Formal side of a sectorial solution** (`sectorialExpansion_eq_formalNormalForm`): for
  `0 < R ≤ ρ`, a family of solutions of the gauge equation on `logSector a b R` with `a < b` and an
  asymptotic expansion `c(u)`, uniform in `u ∈ U`, whose constant term is `1` has `c(u) = T(u)` at
  every `u ∈ U`. Loday-Richaud, Proposition 1.1.9, p. 11 (the Taylor map is a morphism of
  differential algebras).

*Proof route.* At each `u`, by `hasSectorialExpansion_singleton_iff` the expansion is Tau Ceti's;
differentiate it termwise (AsymptoticExpansions §1.5, Ritt's theorem, in the logarithmic
coordinate), so `c(u)` solves the formal gauge equation over `B`; uniqueness in §1.2 over `B`,
whose leading differences are units because their residues are nonzero.

*Needs:* 1.2, 2.1; AsymptoticExpansions §1.5 and Tau Ceti's Ritt theorem.

**Checks.**
- Negative control for `c 0 = 1`: `F = 0` solves the gauge equation with expansion `0`; and for
  constant diagonal `D`, `F D` has expansion `T D`.

### 2.8 The Gevrey order of the formal gauge

- **Gevrey order `1/r`** (`norm_coeff_formalNormalForm_le`): with the hypotheses of §2.3, at every
  `u ∈ U` the normal-form gauge satisfies `‖Tₙ(u)‖ ≤ C Kⁿ (n!)^(1/r)` entrywise. Adaptation:
  Loday-Richaud, Theorem 4.2.7 (Maillet–Ramis), p. 129, is the scalar analogue, and its derivation
  from the Ramis–Sibuya theorem on p. 142 is the route.

*Proof route.* Apply the existence part of §2.5 at `u` to the arc `(0, π/(2r))`: with a margin
`ε < π/(4r)` it stays shorter than `π/r`, so it is generic for every parameter (§2.2) and
uniformly generic on `U`. Use the
Gevrey part on a proper subsector: each entry of `F` is Gevrey asymptotic of order `1/r` to the
entry of `T` in the sense of BorelSummabilityAndResurgence §2.1, and its theorem that the
series of a Gevrey asymptotic function is Gevrey (Loday-Richaud, Proposition 1.2.10, p. 17)
gives the bound; take the
maximum of the constants over the finitely many entries and make them positive.

*Needs:* 2.2, 2.5; BorelSummabilityAndResurgence §2.1.

**Checks.**
- Euler series, `r = 1`: `|Ê_n| = (n − 1)! ≤ n!`.
- Rank two, `A = [[1, z], [0, 0]]`: `z³ f′ = f + z` gives `|f_{2k+1}| = (2k)!/(2ᵏ k!)`, and
  `|fₙ| / (n!)^(1/2)` is `0.150, 0.0916, 0.0553, 0.0420` at `n = 11, 21, 41, 59`.
- Negative control (order `1/r` is sharp): for the same series
  `log(|fₙ| / (10ⁿ (n!)^(1/3)))` is `−1324, −55051, 2.17·10⁶` at
  `n = 10³ + 1, 10⁵ + 1, 10⁷ + 1`, so no estimate of order `1/3` holds.

### Dependencies

Layer 1; BorelSummabilityAndResurgence §§2.1, 2.6; AsymptoticExpansions §§1.5, 1.6; Tau Ceti's
asymptotic expansions and Ritt theorem.

## Layer 3: the Stokes phenomenon

### 3.1 Stokes matrices

**Definitions.** `formalExponential r Λ ζ` (§1.4), with values in `B` through the exponential
of the Banach algebra; `IsStokesMatrix r U Λ a₁ b₁ a₂ b₂ R F₁ F₂ S`: `F₂ E = F₁ E S` on the common
part of the two sectors at every `u ∈ U`.

- **Stokes matrices** (`existsUnique_stokesMatrix`): for `0 < R ≤ ρ` and families of sectorial
  solutions `F₁`, `F₂` over `U` on overlapping sectors of radius `R` there is exactly one family
  `S(u)`, `u ∈ U`, with `IsStokesMatrix`; it is holomorphic in `u`, and at every `u` it has unit
  diagonal, `det S = 1`, and `S_ij ≠ 0` for `i ≠ j` only if `Re((ev i − ev j) e^(−i r φ)) > 0` at
  every direction `φ` of the overlap, with `ev = χ(A(0, u)ᵢᵢ)`. Loday-Richaud, (3.15)–(3.16), p. 99,
  Proposition 3.5.8, p. 100, and Theorem 3.5.14 with the remark after it, p. 106. "Stokes matrix" is
  meant here in the wide sense of that remark (any two overlapping sectorial solutions);
  Loday-Richaud reserves the term for the matrices attached to anti-Stokes directions, which are
  those of §3.2.

*Proof route.* The computation in the route of §2.4. `F₁ E` and `F₂ E` are fundamental solutions on
the convex overlap (§2.3), so `(F₁ E)⁻¹ F₂ E` has zero derivative and is constant
(`Convex.is_const_of_fderivWithin_eq_zero`). The entries of `E S E⁻¹ = F₁⁻¹ F₂` are asymptotic to
`δ_ij`; the open-arc criterion of §2.1 gives the zero pattern, and the unit diagonal follows.
Ordering the indices by `Re(ev i e^(−i r φ))` at one direction of the overlap makes `S`
unitriangular, so `det S = 1` (`Matrix.BlockTriangular.det`). Holomorphy in `u`:
`S = E⁻¹ F₁⁻¹ F₂ E` at one fixed `ζ` of the overlap, a product of functions holomorphic in `u`.

*Needs:* 1.4, 2.1, 2.3.

**Checks.**
- Euler system, anti-Stokes direction `π`: with `F₁` the sum below `π` and `F₂` the sum above,
  `S₀₁ = −2πi` to 30 digits, from the Borel sums at angles `π ∓ 0.3` at `z = 0.1 e^(iπ)`; the zero
  pattern allows `S₀₁` there because `Re(−e^(−iφ)) = −cos φ > 0` near `π`.
- Euler system, direction `0`: the sums at angles `±0.3` agree to `3·10⁻⁵⁶`, so the Stokes matrix
  there is `1`; negative control: the pattern forbids `S₁₀ ≠ 0` near `π`.
- `IsStokesMatrix` holds with `S = 1` for `F₁ = F₂`; for `F₂ = 2 F₁` with `F₁` invertible it holds
  only for `S = 2`, whose diagonal is not `1`, so the unit diagonal comes from the common
  expansion; it holds for every `S` when the sectors are disjoint, which is why the theorem
  assumes overlap.
- Family Euler system on `U = {|u − 1| < 1/2}` (§2.3): across `arg(−u)`, `S₀₁(u) = −2πi` for every
  `u`, a constant and so holomorphic family (to 39 digits at `u = 1, 1.2 + 0.3i, 0.7 − 0.2i`, from
  the Laplace sums at angles `arg(−u) ± 0.3` at `z = 0.1 e^(i arg(−u))`), while the direction
  where the jump occurs moves with `u`.
- `formalExponential 1 (−1, 0) ζ = diag(exp(e^(−ζ)), 1)`, i.e. `diag(exp(1/z), 1)`;
  `formalExponential 0 Λ ζ = diag(exp(Λⱼ(0) ζ)) = z^L`; negative control:
  `formalExponential r Λ (ζ + 2πi) = formalExponential r Λ ζ · exp(2πi L)`, not
  `formalExponential r Λ ζ`, when `L ∉ ℤⁿ`; over the dual numbers,
  `formalExponential 0 (ε) ζ = 1 + ε ζ`, i.e. `z^ε = 1 + ε log z`.

### 3.2 Stokes matrices of anti-Stokes directions

- **Stokes matrix of a direction** (prose target): for consecutive anti-Stokes directions
  `α⁻ < α < α⁺`, the unique sectorial solutions on `(α⁻ − π/(2r), α + π/(2r))` and
  `(α − π/(2r), α⁺ + π/(2r))` (§§2.2, 2.5, 2.6) have a Stokes matrix `S_α` (§3.1) whose off-diagonal
  entries are supported on the pairs with anti-Stokes direction `α`; this is the Stokes matrix of
  Loday-Richaud, Theorem 3.5.14, p. 106, in the single-level case. Rotation:
  `S_{α+2π} = e^(−2πiL) S_α e^(2πiL)`.

*Proof route.* The two arcs overlap in `(α − π/(2r), α + π/(2r))`, on which, by the open-arc
criterion of §2.1, only pairs with anti-Stokes direction `α` are flat. Rotation: `ζ ↦ F(ζ − 2πi)` is
a sectorial solution on the arc turned by `2π`, and `E(ζ) = E(ζ − 2πi) e^(2πiL)`.

*Needs:* 2.2, 2.5, 2.6, 3.1.

### 3.3 Monodromy

**Definition.** `IsArcChain m a b`: arcs `(a ν, b ν)` with increasing ends, consecutive overlaps,
and `(a m, b m)` the first arc turned by `2π`.

- **Monodromy factorization** (`monodromy_eq_mul_inv_prod_stokes`): at every `u ∈ U`, on a chain of
  arcs with solutions `F ν` of the gauge equation, `F m(ζ) = F 0(ζ − 2πi)`, and invertible Stokes
  matrices `S ν` between consecutive ones, a solution `W` of the system on `Re ζ < log R` equal to
  `F₀ E` on the first sector satisfies `W(ζ + 2πi) = W(ζ) e^(2πiL) (S₀ ⋯ S_{m−1})⁻¹`. Adaptation:
  proof route below.
- **Topological monodromy** (prose target): the monodromy of the system around `0` is conjugate to
  `e^(2πiL) (S₀ ⋯ S_{m−1})⁻¹`, so its trace and eigenvalues are those of this product.

*Proof route.* Set `W_ν = W S₀ ⋯ S_{ν−1}`. By induction `W_ν = F_ν E` on sector `ν`: both sides
solve the linear system there and agree on the overlap with sector `ν − 1`, hence everywhere by
the identity theorem (`AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`). On sector `m`,
`F_m(ζ) E(ζ) = F₀(ζ − 2πi) E(ζ − 2πi) e^(2πiL) = W(ζ − 2πi) e^(2πiL)`; extend from sector `m` to
the half-plane by the identity theorem.

*Needs:* 1.4, 3.1.

**Checks.**
- Euler system, `L = 0`, one turn from `0` with `S = 1` at `0` and `S = [[1, −2πi], [0, 1]]` at
  `π`: the predicted monodromy of `W = [[exp(1/z), f], [0, 1]]` is `[[1, 2πi], [0, 1]]`, and the
  continuation `f(ζ + 2πi) = f(ζ) + 2πi exp(1/z)` (from `f = e^(1/z) E₁(1/z)`) agrees to
  `1.7·10⁻⁴⁵`.
- `IsArcChain 2` holds for `a = (−π/2, π/2, 3π/2)`, `b = (3π/2, 5π/2, 7π/2)`; negative control: it
  fails for `m = 0`, since `a 0 = a 0 + 2π` is false; it fails when consecutive arcs do not
  overlap (`a 1 ≥ b 0`).
- Trivial Stokes data: for a convergent `T` all `S ν = 1` and the monodromy is `e^(2πiL)`.

### 3.4 Triviality of the Stokes phenomenon

- **Stokes matrices are trivial exactly for convergent `T`**
  (`sectorialSolutions_agree_iff_isConvergent`): families of sectorial solutions over subsets of `U`
  on sectors of radius `R ∈ (0, ρ]` and opening larger than `π/r` agree on all overlaps if and only
  if every entry of `T(u)` converges for every `u ∈ U`. Loday-Richaud, Theorem 3.5.5, p. 96, and
  Theorem 3.5.6, p. 97 (the class of a convergent gauge is trivial).

*Proof route.* At each `u` separately, using families over a small ball about `u`, which exist
by §2.5. If `T` converges, its sum is holomorphic on a disc and a sectorial solution on
every sector of radius `R ≤ ρ` (the gauge equation holds as an identity of convergent series and
extends by the identity theorem), and §2.6 gives agreement. Conversely, by §§2.2, 2.5 sectorial
solutions exist on arcs of opening larger than
`π/r` covering a turn; agreement glues them to a `2πi`-periodic function of `ζ`, i.e. a
holomorphic function on a punctured disc, bounded, hence holomorphic at `0`
(`Complex.differentiableOn_update_limUnder_of_bddAbove`), with Taylor series `T` by §2.7.

*Needs:* 2.2, 2.5–2.7.

**Checks.**
- Euler system: `Ê` diverges and the Stokes matrix at `π` is not `1` (§3.1).
- Diagonal constant `A = Λ`: `T = 1` converges and every sectorial solution is `1`.

### Dependencies

Layers 1–2; Mathlib's identity theorem, removable singularities and block-triangular
determinants.

## Layer 4: the Malgrange–Sibuya classification

### 4.1 Classification by Stokes matrices

- **Equal Stokes matrices iff equivalence by a gauge with `G(0) = 1`**
  (`stokesMatrices_eq_iff_exists_gauge`): two families with the same normal forms `Λ(u)` and
  families of sectorial solutions `F`, `F'` over `U` on the same chain of arcs, each closing up
  after one turn, have equal Stokes matrices at every `u ∈ U` exactly when a gauge `G(z, u)`
  holomorphic on `{|z| < R} × U` with `G(0, u) = 1` and `z^(r+1) ∂_z G = A′ G − G A` carries `F` to
  `F'`. Loday-Richaud, Theorem 3.5.6 (Malgrange–Sibuya classification), p. 97, injectivity part; the
  parameters are an adaptation by the proof route below.

*Proof route.* If the Stokes matrices agree, `F'_ν F_ν⁻¹` agree on overlaps (the factors
`E S E⁻¹` cancel) and glue along the chain to a `2πi`-periodic function, bounded near `0`,
holomorphic at `0` by removable singularities, with value `1` at `0`. With parameters the glued
`G` is holomorphic in `(z, u)` off `z = 0` and bounded near `{0} × U` uniformly on compact sets
of `U`, by the uniform expansions; the Cauchy integral over a circle `|z| = R/2` then extends it
holomorphically in both variables. Conversely, `G F_ν` has the Stokes matrices of `F`, and §3.1
uniqueness gives `S' = S`.

*Needs:* 2.3, 3.1, 3.3.

**Checks.**
- `A' = A`, `F' = F`: `G = 1`.
- Negative control (different Stokes matrices): the Euler system and the diagonal system
  `diag(−1, 0)` have the same `Λ` and Stokes matrices `[[1, −2πi], [0, 1]]` and `1` at `π`; no `G`
  with `G(0) = 1` relates them, since `G = [[1, Ê], [0, 1]]` would diverge.

### 4.2 Realization of Stokes data

- **Every admissible Stokes datum occurs** (`exists_system_of_stokesData`): for `Λ(u)` of degree at
  most `r`, with coefficients holomorphic in `u ∈ U` and pairwise distinct `χ(Λⱼ(u)(0))`, a chain of
  arcs each of opening less than `2π`, and matrices `S ν (u)` holomorphic in `u` with unit diagonal
  and the zero pattern of §3.1 on the overlaps, every `u₀ ∈ U` has an open neighbourhood `V ⊆ U`
  with a family `A` holomorphic on `{|z| < R} × V`, `A(0, u) = diag(Λⱼ(u)(0))`, normal form
  `(T(u), Λ(u))`, and families of sectorial solutions on the chain closing up after one turn whose
  Stokes matrices are the given ones. Loday-Richaud, Theorem 3.5.6, surjectivity part, pp. 97–98,
  with Sibuya's proof of Theorem 3.5.5, §3.5.4, pp. 107–113; the parameters are an adaptation by the
  proof route below.

*Proof route.* The arcs, of opening less than `2π`, are arcs of the circle of directions and the
chain is a covering of it. The matrices `E S_ν E⁻¹` are flat isotropies on the overlaps (§2.1,
open-arc criterion), a 1-cocycle of germs tangent to `1`. Sibuya's successive approximations by
Cauchy–Heine integrals (BorelSummabilityAndResurgence §2.6; Loday-Richaud (3.18)–(3.26), pp.
108–113) split it as `F_ν⁻¹ F_{ν+1}` with `F_ν` asymptotic to a common series; then
`A = (z^(r+1) F_ν′ + F_ν Λ) F_ν⁻¹` glues to a bounded holomorphic function on a punctured disc,
holomorphic at `0`, and the common expansion is its normal-form gauge by §§2.7, 1.2. The
Cauchy–Heine integrals are taken over overlaps, which have opening less than `2π` as
BorelSummabilityAndResurgence requires. With parameters: shrink to a ball `V` about `u₀` on which
the zero pattern of the data is admissible with a uniform margin, as in §2.4, and run Sibuya's
approximations with values in the complete space `𝒪_b(V, Matrix ι ι B)`; the Cauchy–Heine
integrals and the contraction are uniform, and the limits are holomorphic in `u`.

*Needs:* 1.2, 2.1, 2.7, 3.1; BorelSummabilityAndResurgence §2.6.

**Checks.**
- All `S ν = 1`: `A = diag(Λ)`, `T = 1`, `F = 1`, for every family `Λ(u)`.
- Euler data `S = [[1, −2πi], [0, 1]]` at `π` and `1` at `0` with `Λ = (−1, 0)` is realized by the
  Euler system (§3.1).
- Negative control for the zero pattern: `S₁₀ ≠ 0` at the overlap about `π` of the Euler arcs
  would need `exp(−1/z)` flat there, which it is not; no system realizes it.

### Dependencies

Layers 1–3; BorelSummabilityAndResurgence §2.6.

## Layer 5: summability of formal solutions

### 5.1 `r`-summability of the normal-form gauge

- **Single level** (prose target): for a single system with `B = ℂ` and the hypotheses of §2.3,
  every entry of `T` is `r`-summable in every direction `θ` that is not anti-Stokes, in the sense of
  BorelSummabilityAndResurgence §3.1 on the closed arc `[θ − π/(2r), θ + π/(2r)]`, whose length
  `π/r` meets its width condition `π/k ≤ β − α` with `k = r`, with sum the sectorial solution of
  §2.5 on a generic arc containing it. Loday-Richaud, Theorem 5.2.5, p. 142, and
  Corollary 5.2.7, p. 144, in the unramified case with distinct leading eigenvalues (all
  determining polynomials `q_i − q_j` of degree `r`).

*Proof route.* If `θ` is not anti-Stokes, the closed arc `[θ − π/(2r), θ + π/(2r)]` contains no
Stokes arc, and neither does a slightly larger open arc (finitely many anti-Stokes directions per
turn); §2.5 gives a sectorial solution there whose Gevrey bound of order `1/r` is, entrywise and
with the holomorphy of §2.3, the Gevrey asymptotics of order `1/k` of
BorelSummabilityAndResurgence §2.1 on an open
sector containing the closed arc, which is the definition of a `k`-sum with `k = r`.

*Needs:* 2.2, 2.5; BorelSummabilityAndResurgence §§2.1, 3.1, 4.4 (Check).

**Checks.**
- Euler series: `1`-summable in every direction except `π` (Loday-Richaud, Comments 5.2.6,
  p. 143, and BorelSummabilityAndResurgence §4.4), matching the anti-Stokes directions `kπ` of
  the Euler system, where direction `0` is anti-Stokes only for the pair `(1, 0)`, whose entry of
  `T` vanishes.

## Downstream consumers

- [PainleveEquations](../PainleveEquations/README.md) §4.1 (prospective consumer): its sectorial
  existence, overlap uniqueness, formal isotropy, Stokes classification and inverse construction
  in families at a generic unramified pole are the case `n = 2` of §§1.3, 2.3–2.6 and 4.1–4.2 here,
  for a family over a time or exponent chart `U` with values in a finite nilpotent thickening `B`;
  the totally ramified poles of that section are outside this roadmap. PainleveEquations owns its
  statements and does not consume this roadmap.
- AsymptoticExpansions §10.4 (existence, uniqueness and the Stokes multipliers of DLMF 2.7.17 for
  the second-order equation of rank one at infinity) is, after `z ↦ 1/z`, the companion system
  and a constant conjugation, the case `n = 2`, `r = 1`, `U` a point and `B = ℂ` of §§2.5, 2.6
  and 3.1 here; it owns its statements and does not consume this roadmap.
- The special-function roadmaps whose functions have irregular singular points (Bessel,
  confluent hypergeometric, Airy, parabolic cylinder at `∞`) can read their Stokes multipliers as
  Stokes matrices of §3.1.

## Scope and ownership

The roadmap is complete when every target above is a theorem of the `TauCeti` namespace with the
hypotheses stated here, every owned definition has the API its Checks name, and every statement
in `Suggested.lean` is proved.

Owned here:

- formal gauge transformations `formalDeriv`, `IsFormalGauge`, `leadingBlock`, the block
  splitting over a commutative ring, `normalFormMatrix`, the normal form over a commutative
  `ℂ`-algebra and its dependence on parameters, `laurentNormalForm`, scalar Laurent solutions,
  the formal classification and isotropy, the formal fundamental solution, and `IsConvergent` with
  the determinant theorem (Layer 1);
- `logSubsectorFilter`, `HasSectorialExpansion` (uniform in a parameter), flat exponentials,
  `IsAntiStokes`, `IsGenericArc`, `IsUniformlyGenericArc`, `taylorSeries`, `taylorMatrix`,
  `evalAt`, `IsNormalFormFamily`, `IsSectorialSolution`, local existence, gluing, the main
  asymptotic existence theorem, uniqueness, the formal side of sectorial solutions and the Gevrey
  order of `T`, all for families with values in `B` (Layer 2);
- `formalExponential`, `IsStokesMatrix`, `IsArcChain`, Stokes matrices and their holomorphy in
  the parameter, the monodromy factorization and the triviality criterion (Layer 3);
- the Malgrange–Sibuya classification and realization in families (Layer 4);
- the `r`-summability of the normal-form gauge (Layer 5, prose). The multi-level
  multisummability of formal solutions (Loday-Richaud, Theorem 7.3.5) is not a target: its route
  rests on the general main asymptotic existence theorem, listed in *Beyond this roadmap*; the
  single-level case, the only one in this roadmap's setting, is §5.1.

**Not owned here.**

- [PainleveEquations](../PainleveEquations/README.md) §1.1 owns the characteristic-zero
  Levelt–Turrittin decomposition over `ℂ((z))` with ramification, refinement and descent; this
  roadmap does not restate it. Its §1.2 here is owned for what the general decomposition does not
  give: a gauge with coefficients in `ℂ⟦X⟧` and constant term `1`, normal-form entries that are
  polynomials of degree at most `r`, and uniqueness of the pair `(T, Λ)`, all of which Layers 2–4
  use. PainleveEquations §4.1 owns its own statements of sectorial existence, overlap uniqueness,
  the formal isotropy, the Stokes classification and the inverse construction in families with
  lattices and flags for its rank-two local types, including finite nilpotent thickenings and the
  totally ramified poles. At a generic unramified pole these duplicate the case `n = 2` of
  §§1.3, 2.3–2.6 and 4.1–4.2 here; this roadmap owns general `n`, families and coefficients in `B`.
- [PadicDifferentialEquationsAndRigidCohomology][padic] §RD.6.52a owns formal slopes, normal forms
  with finite ramification and the irregularity over `F((t))`; Newton polygons and the
  irregularity are not restated here.
- [FormalConnectionsOpers](../FormalConnectionsOpers/README.md) §6.2 owns the cyclic-vector
  theorem; the passage between scalar equations and systems is not restated.
- [AsymptoticExpansions](../AsymptoticExpansions/README.md) owns Poincaré expansions (§1.1),
  Ritt's theorem (§1.5), the Borel–Ritt theorem (§1.6), including its form for coefficients in a
  complete normed space, and the second-order
  rank-one theory at infinity (§10.4): existence and uniqueness of the recessive solutions on
  sectors and their Stokes multipliers (DLMF 2.7.17). After `z ↦ 1/z`, the companion system and a
  constant conjugation, these are the case `n = 2`, `r = 1` of §§2.5, 2.6 and 3.1 here, which do
  not restate them.
- [BorelSummabilityAndResurgence](../BorelSummabilityAndResurgence/README.md) owns Gevrey
  asymptotics, the Gevrey Borel–Ritt, Cauchy–Heine and Ramis–Sibuya theorems, `k`-summability, the
  Stokes jump of Laplace integrals, multisummability and its cochain characterization; this roadmap
  consumes them in prose, apart from the verbatim local copy of its sector `logSector`.
- [ComplexComparisonPartII](../ComplexComparisonPartII/README.md) C5.6 owns regular singular
  connections; the regular singular case `r = 0` is not treated here.

## Exact supplier contracts

### From Mathlib

- `PowerSeries.derivative` (`Mathlib/RingTheory/PowerSeries/Derivative.lean`) and
  `LaurentSeries.derivative` (`Mathlib/RingTheory/LaurentSeries.lean`): the derivatives of §§1.1,
  1.3.
- `Matrix.aeval_self_charpoly` (`Mathlib/LinearAlgebra/Matrix/Charpoly/Basic.lean`):
  Cayley–Hamilton, for the Sylvester equation of §1.1.
- `HahnSeries.order` (`Mathlib/RingTheory/HahnSeries/Basic.lean`): the lowest order of §1.3.
- `Real.isBigO_exp_comp_exp_comp` (`Mathlib/Analysis/SpecialFunctions/Exp.lean`): comparison of
  exponentials, §2.1.
- `Convex.is_const_of_fderivWithin_eq_zero` (`Mathlib/Analysis/Calculus/MeanValue.lean`):
  constancy of the Stokes matrix, §3.1.
- `Matrix.BlockTriangular.det` (`Mathlib/LinearAlgebra/Matrix/Block.lean`): `det S = 1`, §3.1.
- `AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`
  (`Mathlib/Analysis/Analytic/Uniqueness.lean`): the identity theorem, §3.3.
- `Complex.differentiableOn_update_limUnder_of_bddAbove`
  (`Mathlib/Analysis/Complex/RemovableSingularity.lean`): removable singularities, §§3.4, 4.1,
  4.2.

### From Tau Ceti

- `Asymptotics.HasAsymptoticExpansion` (`TauCeti/Analysis/Asymptotics/Expansion/Basic.lean`):
  `∀ N, f − ∑_{n<N} φₙ • aₙ = O(φ_N)` along a filter, with values in a normed space; used in
  `hasSectorialExpansion_singleton_iff` (§2.1) and through it in §2.7.
- `Asymptotics.isBigO_deriv_of_isBigO_sector` (`TauCeti/Analysis/Asymptotics/Ritt.lean`): Ritt's
  theorem with values in a complex normed space, a holomorphic `f = O(|z|^ν)` on
  `{R < |z|, |arg z| < θ}` having `f′ = O(|z|^(ν−1))` on the closed subsectors `|arg z| ≤ θ′`,
  `θ′ < θ`; consumed in §§2.3 and 2.7 after `z ↦ 1/z`, with values in `𝒪_b(V, Matrix ι ι B)` in
  §2.3. It is the theorem of AsymptoticExpansions §1.5, with values in a normed space.
- `Asymptotics.exists_hasAsymptoticExpansion_sector`
  (`TauCeti/Analysis/Asymptotics/BorelRitt.lean`): the Borel–Ritt theorem for complex
  coefficients; it is the case `E = ℂ` of the form of AsymptoticExpansions §1.6 consumed in §2.3,
  and suffices for a single system with `B = ℂ`, entrywise.

### From other roadmaps

- [AsymptoticExpansions](../AsymptoticExpansions/README.md): §1.5 (Ritt's theorem, above);
  §1.6 (Borel–Ritt for coefficients `a : ℕ → E` in a complete normed space `E`: for `0 < θ < π`
  there is `f`, holomorphic on `{1 < |z|, |arg z| < θ}`, with the Poincaré expansion `∑ aₙ z⁻ⁿ` on
  `|arg z| ≤ θ` as `z → ∞`), consumed in §2.3 after `z ↦ 1/z` with
  `E = 𝒪_b(V, Matrix ι ι B)`, which makes the expansion uniform and holomorphic in the parameter.
- [BorelSummabilityAndResurgence](../BorelSummabilityAndResurgence/README.md):
  - §2.1: the sector `logSector α β ρ` (verbatim local copy), Gevrey asymptotics of order `s` on
    `logSector α β ρ` (holomorphy and, on every proper subsector, a bound
    `C A^N (N!)^s exp(N Re ζ)` for the remainder after `N` terms) and the theorem that for
    `α < β` and `ρ > 0` the series of a Gevrey asymptotic function is Gevrey of order `s`;
    consumed in §§2.5, 2.8 and 5.1.
  - §2.6: Cauchy–Heine (`ϕ` flat on a sector of opening less than `2π`), consumed in §4.2; and
    Ramis–Sibuya (in a complete space, `k > 0`, `ρ > 0`, `p ≥ 2` sectors of opening less than `2π`
    forming a cyclic chain turning once, each function holomorphic on its sector and bounded on
    its proper subsectors, consecutive differences and the difference across the wrap
    exponentially flat of order `k` on the overlaps; conclusion: one Gevrey series of order
    `1/k` to which every function is Gevrey asymptotic of order `1/k`), consumed in §2.5 with
    `k = r` with values in `𝒪_b(V, B)`.
  - §3.1: `k`-sums on a closed arc `[α, β]` with `π/k ≤ β − α` (Gevrey asymptotic of order `1/k`
    on some `logSector α′ β′ ρ` with `α′ < α`, `β′ > β`, `ρ > 0`), consumed in §5.1 with `k = r`.
  - §4.3: the jump of Laplace integrals across a simple pole, consumed in the Check of §2.4.
  - §4.4: the `1`-summability of the Euler series, consumed in the Check of §5.1.

## Beyond this roadmap

- **The general main asymptotic existence theorem**: surjectivity of a differential operator on
  flat and exponentially flat germs, with several levels and ramification (Loday-Richaud,
  Theorem 3.4.1, p. 87, whose proof refers to Malgrange, *Sur le théorème de Maillet*); with it,
  the multi-level Stokes cocycle theorem and the multisummability of formal solutions of linear
  equations and systems with several levels (Loday-Richaud, Definition 7.3.4 and Theorem 7.3.5,
  pp. 210–211, whose induction on the levels applies Lemma 3.4.3, resting on Theorem 3.4.1, at
  each level, with the cochain characterization of multisums of BorelSummabilityAndResurgence
  §5.3); entries of solutions of systems reduce to scalar equations as in the proof of
  Corollary 3.4.5, p. 90.
- **Repeated leading eigenvalues**: rank reduction (Moser), the true Poincaré rank and the Katz
  invariant, and shearing transformations, which lead to ramified normal forms.
- **Newton polygons of operators**: slopes and levels, additivity under composition and the
  symmetry between `0` and `∞` (Loday-Richaud, §3.3.3, whose proof of additivity refers to
  Delabaere–Mitschi–Ramis).
- **Irregularity and index theorems** of Malgrange and Ramis (Loday-Richaud, Chapter 4).
- **Stokes-filtered local systems and the Riemann–Hilbert–Birkhoff correspondence** (Sabbah,
  Chapters 2 and 5) in every rank; PainleveEquations §4.1 owns its rank-two form. With it, the
  differential Galois group generated by formal monodromy, exponential torus and Stokes matrices
  (Ramis's density theorem).
- **Isomonodromy**: isomonodromic deformations and their Schlesinger-type equations in every rank,
  and families in which leading eigenvalues collide; holomorphic dependence on parameters away
  from collisions is Layers 2–4 here.

## Prior formalization

- **[lean-CKMA](https://github.com/bjbraams/lean-CKMA)** (the author's project, Apache 2.0,
  commit f2c08ab; design ideas and provenance): its synopsis file SYNOPSIS50.md lists the material
  as entries 50.31 (Levelt–Turrittin formal structure), 50.32 (sectorial realization), 50.33
  (Stokes matrices) and 50.34 (monodromy factorization), and 50.52 (multisummability of linear
  systems); none of it is formalized there. Coverage here: 50.31 in the unramified
  distinct-eigenvalue case (Layer 1; the general case is PainleveEquations §1.1), 50.32
  (§§2.3–2.8), 50.33 (§§3.1–3.2), 50.34 (§3.3), 50.52 (single level §5.1; the
  multi-level case is in *Beyond this roadmap*).

[padic]: ../PadicDifferentialEquationsAndRigidCohomology/README.md

## References

- M. Loday-Richaud, *Divergent Series, Summability and Resurgence II: Simple and Multiple
  Summability*, Lecture Notes in Mathematics 2154, Springer, 2016. Used: Definition 1.1.1, p. 2;
  Proposition 1.1.9, p. 11; Proposition 1.2.10, p. 17; Theorem 3.3.1, p. 72; formal invariants,
  p. 75; (3.8), p. 76; Definitions 3.3.5–3.3.6, pp. 77–78; Definition 3.3.9, p. 79;
  Theorem 3.4.1 and Corollary 3.4.2, pp. 87–88; Lemma 3.4.3 and the remark after its proof,
  pp. 88–89; Corollary 3.4.5, p. 90; Definition 3.5.1, p. 91; isotropies, p. 92; Theorem 3.5.5,
  p. 96; Theorem 3.5.6, pp. 97–98; (3.15)–(3.16), p. 99; Proposition 3.5.8, p. 100; flatness on
  arcs, p. 103; Lemma 3.5.13 with its proof and the moving of factors, pp. 104–105;
  Theorem 3.5.14, p. 106; §3.5.4, pp. 107–113; Theorem 4.2.7, p. 129; the Maillet–Ramis theorem
  from the Ramis–Sibuya theorem and Theorem 5.2.5, p. 142; Comments 5.2.6, p. 143;
  Corollary 5.2.7, p. 144; Definition 7.3.4 and Theorem 7.3.5, pp. 210–211.
- C. Sabbah, *Introduction to Stokes Structures*, Lecture Notes in Mathematics 2060, Springer,
  2013. Used: Theorem 12.5, p. 181.
- W. Wasow, *Linear Turning Point Theory*, Applied Mathematical Sciences 54, Springer, 1985.
  Used: §2.3, p. 16; (3.3-5)–(3.3-8), Definitions 3.3-1, 3.3-2 and Theorem 3.3-1 with its proof,
  pp. 42–44.
